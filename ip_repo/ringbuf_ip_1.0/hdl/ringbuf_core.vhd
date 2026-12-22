library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

--------------------------------------------------------------------------------
-- Entity: ringbuf_core
-- Description:
--   256-byte circular buffer continuously sampling asynchronous switch inputs
--   through a 2-FF synchronizer at a programmable clock-cycle period.
--   - Supports continuous overwrite mode (overwrite_en = '1') and freeze-on-full
--     mode (overwrite_en = '0').
--   - Clamps period_cycles = 0 internally to 1 clock cycle to prevent underflow.
--   - Distributed RAM (LUTRAM) storage provides combinational/zero-wait pop_data
--     and peek_data for single-cycle AXI4-Lite read latching.
--   - Safely handles simultaneous write + pop_en at count = 0, 1..255, and 256
--     (at count = 256, pop reads old mem(rd_ptr), write replaces same slot,
--     both pointers advance, count stays 256, and NO overflow is triggered).
--------------------------------------------------------------------------------
entity ringbuf_core is
    generic (
        SW_WIDTH       : integer range 1 to 8 := 4;
        DEFAULT_PERIOD : natural              := 10000000
    );
    port (
        clk               : in  std_logic;
        rst_n             : in  std_logic;
        sw_in             : in  std_logic_vector(SW_WIDTH-1 downto 0);
        en                : in  std_logic;
        clear_pulse       : in  std_logic;
        overwrite_en      : in  std_logic;
        clr_ovf_pulse     : in  std_logic;
        soft_trig_pulse   : in  std_logic;
        period_cycles     : in  std_logic_vector(31 downto 0);
        pop_en            : in  std_logic;
        pop_data          : out std_logic_vector(7 downto 0);
        pop_valid         : out std_logic;
        peek_idx          : in  std_logic_vector(7 downto 0);
        peek_data         : out std_logic_vector(7 downto 0);
        wr_ptr_out        : out std_logic_vector(7 downto 0);
        rd_ptr_out        : out std_logic_vector(7 downto 0);
        count_out         : out std_logic_vector(8 downto 0);
        ovf_cnt_out       : out std_logic_vector(15 downto 0);
        total_samples_out : out std_logic_vector(31 downto 0);
        sw_live_out       : out std_logic_vector(7 downto 0);
        empty_out         : out std_logic;
        full_out          : out std_logic;
        overflow_out      : out std_logic;
        running_out       : out std_logic;
        led_out           : out std_logic_vector(3 downto 0)
    );
end entity ringbuf_core;

architecture rtl of ringbuf_core is

    -- 2-FF synchronizer for asynchronous switch inputs
    signal sw_sync1    : std_logic_vector(SW_WIDTH-1 downto 0) := (others => '0');
    signal sw_sync2    : std_logic_vector(SW_WIDTH-1 downto 0) := (others => '0');
    signal sample_byte : std_logic_vector(7 downto 0);

    attribute ASYNC_REG : string;
    attribute ASYNC_REG of sw_sync1 : signal is "TRUE";
    attribute ASYNC_REG of sw_sync2 : signal is "TRUE";

    -- 256 x 8-bit circular buffer memory (inferred as distributed RAM / LUTRAM)
    type mem_array_t is array (0 to 255) of std_logic_vector(7 downto 0);
    signal mem : mem_array_t := (others => (others => '0'));

    attribute ram_style : string;
    attribute ram_style of mem : signal is "distributed";

    -- Buffer pointers, counters, and status registers
    signal wr_ptr_reg        : unsigned(7 downto 0)  := (others => '0');
    signal rd_ptr_reg        : unsigned(7 downto 0)  := (others => '0');
    signal count_reg         : unsigned(8 downto 0)  := (others => '0');
    signal ovf_cnt_reg       : unsigned(15 downto 0) := (others => '0');
    signal total_samples_reg : unsigned(31 downto 0) := (others => '0');
    signal overflow_reg      : std_logic             := '0';

    -- Period divider counter
    signal tick_cnt   : unsigned(31 downto 0) := (others => '0');
    signal eff_period : unsigned(31 downto 0);

    -- Combinational status and control flags
    signal empty_sig   : std_logic;
    signal full_sig    : std_logic;
    signal running_sig : std_logic;
    signal auto_tick   : std_logic;
    signal can_write   : std_logic;
    signal do_write    : std_logic;
    signal do_pop      : std_logic;

begin

    ----------------------------------------------------------------------------
    -- 2-FF Synchronizer for sw_in
    ----------------------------------------------------------------------------
    p_sw_sync : process(clk)
    begin
        if rising_edge(clk) then
            if rst_n = '0' then
                sw_sync1 <= (others => '0');
                sw_sync2 <= (others => '0');
            else
                sw_sync1 <= sw_in;
                sw_sync2 <= sw_sync1;
            end if;
        end if;
    end process p_sw_sync;

    -- Zero-extend synchronized switch value to 8 bits
    p_sw_ext : process(sw_sync2)
    begin
        sample_byte <= (others => '0');
        sample_byte(SW_WIDTH-1 downto 0) <= sw_sync2;
    end process p_sw_ext;

    ----------------------------------------------------------------------------
    -- Combinational Status, Clamped Period, and Write/Pop Qualification
    ----------------------------------------------------------------------------
    empty_sig   <= '1' when (count_reg = to_unsigned(0, 9))   else '0';
    full_sig    <= '1' when (count_reg = to_unsigned(256, 9)) else '0';
    running_sig <= '1' when (en = '1' and (overwrite_en = '1' or full_sig = '0')) else '0';

    -- Clamp period_cycles = 0 to 1 cycle so (eff_period - 1) never underflows
    eff_period <= to_unsigned(1, 32) when (unsigned(period_cycles) = to_unsigned(0, 32))
                  else unsigned(period_cycles);

    auto_tick <= '1' when (running_sig = '1' and tick_cnt >= (eff_period - 1)) else '0';

    -- A write is allowed when buffer is not full, overwrite mode is enabled,
    -- or a simultaneous pop frees the oldest slot on this exact cycle.
    can_write <= '1' when (full_sig = '0' or overwrite_en = '1' or pop_en = '1') else '0';
    do_write  <= (auto_tick or soft_trig_pulse) and can_write;
    do_pop    <= '1' when (pop_en = '1' and empty_sig = '0') else '0';

    ----------------------------------------------------------------------------
    -- Distributed RAM Synchronous Write (no reset on array for LUTRAM inference)
    ----------------------------------------------------------------------------
    p_mem_write : process(clk)
    begin
        if rising_edge(clk) then
            if (rst_n = '1' and clear_pulse = '0' and do_write = '1') then
                mem(to_integer(wr_ptr_reg)) <= sample_byte;
            end if;
        end if;
    end process p_mem_write;

    -- Combinational / zero-wait reads for AXI4-Lite latching
    pop_valid <= not empty_sig;
    pop_data  <= mem(to_integer(rd_ptr_reg)) when (empty_sig = '0') else (others => '0');
    peek_data <= mem(to_integer(unsigned(peek_idx)));

    ----------------------------------------------------------------------------
    -- Main Synchronous State Machine (Timer, Pointers, Count, Overflow, Totals)
    ----------------------------------------------------------------------------
    p_core_state : process(clk)
    begin
        if rising_edge(clk) then
            if (rst_n = '0' or clear_pulse = '1') then
                wr_ptr_reg        <= (others => '0');
                rd_ptr_reg        <= (others => '0');
                count_reg         <= (others => '0');
                ovf_cnt_reg       <= (others => '0');
                total_samples_reg <= (others => '0');
                overflow_reg      <= '0';
                tick_cnt          <= (others => '0');
            else
                -- Sample period timer
                if running_sig = '1' then
                    if tick_cnt >= (eff_period - 1) then
                        tick_cnt <= (others => '0');
                    else
                        tick_cnt <= tick_cnt + 1;
                    end if;
                else
                    tick_cnt <= (others => '0');
                end if;

                -- Buffer pointer, count, total_samples, and overflow updates
                if (do_write = '1' and do_pop = '1') then
                    -- Simultaneous write + valid pop (covers 1 <= count <= 255 and count = 256):
                    -- Pop consumes old mem(rd_ptr); write stores new sample at mem(wr_ptr).
                    -- Both pointers advance, count is unchanged, NO overflow triggered.
                    wr_ptr_reg        <= wr_ptr_reg + 1;
                    rd_ptr_reg        <= rd_ptr_reg + 1;
                    total_samples_reg <= total_samples_reg + 1;

                    if clr_ovf_pulse = '1' then
                        overflow_reg <= '0';
                        ovf_cnt_reg  <= (others => '0');
                    end if;

                elsif (do_write = '1' and do_pop = '0') then
                    -- Write without pop (includes simultaneous write + empty pop_en at count = 0)
                    wr_ptr_reg        <= wr_ptr_reg + 1;
                    total_samples_reg <= total_samples_reg + 1;

                    if full_sig = '1' then
                        -- Full overwrite (overwrite_en = '1'): advance rd_ptr, flag overflow
                        rd_ptr_reg   <= rd_ptr_reg + 1;
                        overflow_reg <= '1';
                        if clr_ovf_pulse = '1' then
                            ovf_cnt_reg <= to_unsigned(1, 16);
                        elsif ovf_cnt_reg /= x"FFFF" then
                            ovf_cnt_reg <= ovf_cnt_reg + 1;
                        end if;
                    else
                        -- Normal write into available slot
                        count_reg <= count_reg + 1;
                        if clr_ovf_pulse = '1' then
                            overflow_reg <= '0';
                            ovf_cnt_reg  <= (others => '0');
                        end if;
                    end if;

                elsif (do_write = '0' and do_pop = '1') then
                    -- Pop without write (count > 0)
                    rd_ptr_reg <= rd_ptr_reg + 1;
                    count_reg  <= count_reg - 1;

                    if clr_ovf_pulse = '1' then
                        overflow_reg <= '0';
                        ovf_cnt_reg  <= (others => '0');
                    end if;

                else
                    -- Neither write nor pop (includes empty pop_en or halted-on-full)
                    if clr_ovf_pulse = '1' then
                        overflow_reg <= '0';
                        ovf_cnt_reg  <= (others => '0');
                    end if;
                end if;
            end if;
        end if;
    end process p_core_state;

    ----------------------------------------------------------------------------
    -- Output Port Assignments
    ----------------------------------------------------------------------------
    wr_ptr_out        <= std_logic_vector(wr_ptr_reg);
    rd_ptr_out        <= std_logic_vector(rd_ptr_reg);
    count_out         <= std_logic_vector(count_reg);
    ovf_cnt_out       <= std_logic_vector(ovf_cnt_reg);
    total_samples_out <= std_logic_vector(total_samples_reg);
    sw_live_out       <= sample_byte;
    empty_out         <= empty_sig;
    full_out          <= full_sig;
    overflow_out      <= overflow_reg;
    running_out       <= running_sig;
    led_out           <= overflow_reg & full_sig & (not empty_sig) & running_sig;

end architecture rtl;
