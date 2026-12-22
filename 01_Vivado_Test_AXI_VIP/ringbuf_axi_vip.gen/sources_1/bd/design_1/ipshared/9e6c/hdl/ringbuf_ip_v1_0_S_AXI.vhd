library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

--------------------------------------------------------------------------------
-- Entity: ringbuf_ip_v1_0_S_AXI
-- Description:
--   Xilinx Vivado AXI4-Lite Slave interface (Lab 8 pattern) wrapping ringbuf_core.
--   Register Map (C_S_AXI_DATA_WIDTH = 32, C_S_AXI_ADDR_WIDTH = 5, 8 regs):
--     0x00 CTRL          (R/W, reset 0x0000_0004):
--                          [0] EN, [1] CLEAR (W1P), [2] OVERWRITE_EN,
--                          [3] CLR_OVF (W1P), [4] SOFT_TRIG (W1P)
--     0x04 PERIOD        (R/W, reset DEFAULT_PERIOD)
--     0x08 STATUS        (RO):
--                          [0] EMPTY, [1] FULL, [2] OVERFLOW, [3] RUNNING,
--                          [15:8] WR_PTR, [23:16] RD_PTR, [31:24] SW_LIVE
--     0x0C COUNT         (RO): [8:0] COUNT, [31:16] OVF_CNT
--     0x10 POP_DATA      (RO side-effect): [7:0] DATA, [8] VALID
--     0x14 PEEK_IDX      (R/W): [7:0] PEEK_IDX
--     0x18 PEEK_DATA     (RO): [7:0] DATA, [15:8] PEEK_IDX echo
--     0x1C TOTAL_SAMPLES (RO): [31:0] TOTAL_SAMPLES
--------------------------------------------------------------------------------
entity ringbuf_ip_v1_0_S_AXI is
    generic (
        SW_WIDTH           : integer range 1 to 8 := 4;
        DEFAULT_PERIOD     : natural              := 10000000;
        C_S_AXI_DATA_WIDTH : integer              := 32;
        C_S_AXI_ADDR_WIDTH : integer              := 5
    );
    port (
        -- User ports
        sw_in         : in  std_logic_vector(SW_WIDTH-1 downto 0);
        led_out       : out std_logic_vector(3 downto 0);

        -- Global Clock and Reset
        S_AXI_ACLK    : in  std_logic;
        S_AXI_ARESETN : in  std_logic;

        -- Write Address Channel
        S_AXI_AWADDR  : in  std_logic_vector(C_S_AXI_ADDR_WIDTH-1 downto 0);
        S_AXI_AWPROT  : in  std_logic_vector(2 downto 0);
        S_AXI_AWVALID : in  std_logic;
        S_AXI_AWREADY : out std_logic;

        -- Write Data Channel
        S_AXI_WDATA   : in  std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0);
        S_AXI_WSTRB   : in  std_logic_vector((C_S_AXI_DATA_WIDTH/8)-1 downto 0);
        S_AXI_WVALID  : in  std_logic;
        S_AXI_WREADY  : out std_logic;

        -- Write Response Channel
        S_AXI_BRESP   : out std_logic_vector(1 downto 0);
        S_AXI_BVALID  : out std_logic;
        S_AXI_BREADY  : in  std_logic;

        -- Read Address Channel
        S_AXI_ARADDR  : in  std_logic_vector(C_S_AXI_ADDR_WIDTH-1 downto 0);
        S_AXI_ARPROT  : in  std_logic_vector(2 downto 0);
        S_AXI_ARVALID : in  std_logic;
        S_AXI_ARREADY : out std_logic;

        -- Read Data Channel
        S_AXI_RDATA   : out std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0);
        S_AXI_RRESP   : out std_logic_vector(1 downto 0);
        S_AXI_RVALID  : out std_logic;
        S_AXI_RREADY  : in  std_logic
    );
end entity ringbuf_ip_v1_0_S_AXI;

architecture arch_imp of ringbuf_ip_v1_0_S_AXI is

    -- AXI4-Lite internal signals
    signal axi_awaddr  : std_logic_vector(C_S_AXI_ADDR_WIDTH-1 downto 0) := (others => '0');
    signal axi_awready : std_logic := '0';
    signal axi_wready  : std_logic := '0';
    signal axi_bresp   : std_logic_vector(1 downto 0) := (others => '0');
    signal axi_bvalid  : std_logic := '0';
    signal axi_araddr  : std_logic_vector(C_S_AXI_ADDR_WIDTH-1 downto 0) := (others => '0');
    signal axi_arready : std_logic := '0';
    signal axi_rdata   : std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0) := (others => '0');
    signal axi_rresp   : std_logic_vector(1 downto 0) := (others => '0');
    signal axi_rvalid  : std_logic := '0';
    signal aw_en       : std_logic := '1';

    -- Address decoding constants (32-bit data => ADDR_LSB = 2, 8 regs => 3 address bits)
    constant ADDR_LSB          : integer := (C_S_AXI_DATA_WIDTH / 32) + 1;
    constant OPT_MEM_ADDR_BITS : integer := 2;

    -- Slave register read/write enables
    signal slv_reg_rden : std_logic;
    signal slv_reg_wren : std_logic;
    signal reg_data_out : std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0);

    -- Software-writable registers and 1-cycle W1P pulse registers
    signal ctrl_en_reg           : std_logic := '0';
    signal ctrl_overwrite_en_reg : std_logic := '1';
    signal clear_pulse_reg       : std_logic := '0';
    signal clr_ovf_pulse_reg     : std_logic := '0';
    signal soft_trig_pulse_reg   : std_logic := '0';
    signal period_reg            : std_logic_vector(31 downto 0) := std_logic_vector(to_unsigned(DEFAULT_PERIOD, 32));
    signal peek_idx_reg          : std_logic_vector(7 downto 0)  := (others => '0');

    -- Signals connected to ringbuf_core
    signal pop_en_sig        : std_logic;
    signal pop_data_sig      : std_logic_vector(7 downto 0);
    signal pop_valid_sig     : std_logic;
    signal peek_data_sig     : std_logic_vector(7 downto 0);
    signal wr_ptr_sig        : std_logic_vector(7 downto 0);
    signal rd_ptr_sig        : std_logic_vector(7 downto 0);
    signal count_sig         : std_logic_vector(8 downto 0);
    signal ovf_cnt_sig       : std_logic_vector(15 downto 0);
    signal total_samples_sig : std_logic_vector(31 downto 0);
    signal sw_live_sig       : std_logic_vector(7 downto 0);
    signal empty_sig         : std_logic;
    signal full_sig          : std_logic;
    signal overflow_sig      : std_logic;
    signal running_sig       : std_logic;

begin

    -- I/O Connections assignments
    S_AXI_AWREADY <= axi_awready;
    S_AXI_WREADY  <= axi_wready;
    S_AXI_BRESP   <= axi_bresp;
    S_AXI_BVALID  <= axi_bvalid;
    S_AXI_ARREADY <= axi_arready;
    S_AXI_RDATA   <= axi_rdata;
    S_AXI_RRESP   <= axi_rresp;
    S_AXI_RVALID  <= axi_rvalid;

    ----------------------------------------------------------------------------
    -- Implement axi_awready generation
    ----------------------------------------------------------------------------
    p_axi_awready : process(S_AXI_ACLK)
    begin
        if rising_edge(S_AXI_ACLK) then
            if S_AXI_ARESETN = '0' then
                axi_awready <= '0';
                aw_en       <= '1';
            else
                if (axi_awready = '0' and S_AXI_AWVALID = '1' and S_AXI_WVALID = '1' and aw_en = '1') then
                    axi_awready <= '1';
                    aw_en       <= '0';
                elsif (S_AXI_BREADY = '1' and axi_bvalid = '1') then
                    aw_en       <= '1';
                    axi_awready <= '0';
                else
                    axi_awready <= '0';
                end if;
            end if;
        end if;
    end process p_axi_awready;

    ----------------------------------------------------------------------------
    -- Implement axi_awaddr latching
    ----------------------------------------------------------------------------
    p_axi_awaddr : process(S_AXI_ACLK)
    begin
        if rising_edge(S_AXI_ACLK) then
            if S_AXI_ARESETN = '0' then
                axi_awaddr <= (others => '0');
            else
                if (axi_awready = '0' and S_AXI_AWVALID = '1' and S_AXI_WVALID = '1' and aw_en = '1') then
                    axi_awaddr <= S_AXI_AWADDR;
                end if;
            end if;
        end if;
    end process p_axi_awaddr;

    ----------------------------------------------------------------------------
    -- Implement axi_wready generation
    ----------------------------------------------------------------------------
    p_axi_wready : process(S_AXI_ACLK)
    begin
        if rising_edge(S_AXI_ACLK) then
            if S_AXI_ARESETN = '0' then
                axi_wready <= '0';
            else
                if (axi_wready = '0' and S_AXI_WVALID = '1' and S_AXI_AWVALID = '1' and aw_en = '1') then
                    axi_wready <= '1';
                else
                    axi_wready <= '0';
                end if;
            end if;
        end if;
    end process p_axi_wready;

    ----------------------------------------------------------------------------
    -- Memory-mapped slave register write logic
    ----------------------------------------------------------------------------
    slv_reg_wren <= axi_wready and S_AXI_WVALID and axi_awready and S_AXI_AWVALID;

    p_slv_reg_write : process(S_AXI_ACLK)
        variable loc_addr : std_logic_vector(OPT_MEM_ADDR_BITS downto 0);
    begin
        if rising_edge(S_AXI_ACLK) then
            if S_AXI_ARESETN = '0' then
                ctrl_en_reg           <= '0';
                ctrl_overwrite_en_reg <= '1';
                clear_pulse_reg       <= '0';
                clr_ovf_pulse_reg     <= '0';
                soft_trig_pulse_reg   <= '0';
                period_reg            <= std_logic_vector(to_unsigned(DEFAULT_PERIOD, 32));
                peek_idx_reg          <= (others => '0');
            else
                -- Self-clearing W1P pulses default low every clock cycle
                clear_pulse_reg     <= '0';
                clr_ovf_pulse_reg   <= '0';
                soft_trig_pulse_reg <= '0';

                loc_addr := axi_awaddr(ADDR_LSB + OPT_MEM_ADDR_BITS downto ADDR_LSB);

                if slv_reg_wren = '1' then
                    case loc_addr is
                        when "000" =>  -- 0x00 CTRL
                            if S_AXI_WSTRB(0) = '1' then
                                ctrl_en_reg           <= S_AXI_WDATA(0);
                                clear_pulse_reg       <= S_AXI_WDATA(1);
                                ctrl_overwrite_en_reg <= S_AXI_WDATA(2);
                                clr_ovf_pulse_reg     <= S_AXI_WDATA(3);
                                soft_trig_pulse_reg   <= S_AXI_WDATA(4);
                            end if;

                        when "001" =>  -- 0x04 PERIOD
                            for byte_index in 0 to (C_S_AXI_DATA_WIDTH/8 - 1) loop
                                if S_AXI_WSTRB(byte_index) = '1' then
                                    period_reg(byte_index*8 + 7 downto byte_index*8) <=
                                        S_AXI_WDATA(byte_index*8 + 7 downto byte_index*8);
                                end if;
                            end loop;

                        when "101" =>  -- 0x14 PEEK_IDX
                            if S_AXI_WSTRB(0) = '1' then
                                peek_idx_reg <= S_AXI_WDATA(7 downto 0);
                            end if;

                        when others =>
                            -- RO registers (0x08, 0x0C, 0x10, 0x18, 0x1C): ignore writes
                            null;
                    end case;
                end if;
            end if;
        end if;
    end process p_slv_reg_write;

    ----------------------------------------------------------------------------
    -- Implement write response logic generation
    ----------------------------------------------------------------------------
    p_axi_bresp : process(S_AXI_ACLK)
    begin
        if rising_edge(S_AXI_ACLK) then
            if S_AXI_ARESETN = '0' then
                axi_bvalid <= '0';
                axi_bresp  <= "00";
            else
                if (axi_awready = '1' and S_AXI_AWVALID = '1' and
                    axi_wready = '1' and S_AXI_WVALID = '1' and axi_bvalid = '0') then
                    axi_bvalid <= '1';
                    axi_bresp  <= "00"; -- OKAY
                elsif (S_AXI_BREADY = '1' and axi_bvalid = '1') then
                    axi_bvalid <= '0';
                end if;
            end if;
        end if;
    end process p_axi_bresp;

    ----------------------------------------------------------------------------
    -- Implement axi_arready generation and read address latching
    -- Gated by (axi_rvalid = '0') so a new AR is never accepted while a previous
    -- R transaction is stalled by S_AXI_RREADY = '0'.
    ----------------------------------------------------------------------------
    p_axi_arready : process(S_AXI_ACLK)
    begin
        if rising_edge(S_AXI_ACLK) then
            if S_AXI_ARESETN = '0' then
                axi_arready <= '0';
                axi_araddr  <= (others => '0');
            else
                if (axi_arready = '0' and S_AXI_ARVALID = '1' and axi_rvalid = '0') then
                    axi_arready <= '1';
                    axi_araddr  <= S_AXI_ARADDR;
                else
                    axi_arready <= '0';
                end if;
            end if;
        end if;
    end process p_axi_arready;

    ----------------------------------------------------------------------------
    -- Implement axi_rvalid generation
    ----------------------------------------------------------------------------
    p_axi_rvalid : process(S_AXI_ACLK)
    begin
        if rising_edge(S_AXI_ACLK) then
            if S_AXI_ARESETN = '0' then
                axi_rvalid <= '0';
                axi_rresp  <= "00";
            else
                if (axi_arready = '1' and S_AXI_ARVALID = '1' and axi_rvalid = '0') then
                    axi_rvalid <= '1';
                    axi_rresp  <= "00"; -- OKAY
                elsif (axi_rvalid = '1' and S_AXI_RREADY = '1') then
                    axi_rvalid <= '0';
                end if;
            end if;
        end if;
    end process p_axi_rvalid;

    ----------------------------------------------------------------------------
    -- Memory-mapped slave register read logic and single-cycle POP strobe
    ----------------------------------------------------------------------------
    slv_reg_rden <= axi_arready and S_AXI_ARVALID and (not axi_rvalid);

    -- Fire pop_en strictly ONCE on the AR handshake when reading 0x10 (POP_DATA),
    -- never repeatedly while waiting for S_AXI_RREADY.
    pop_en_sig <= '1' when (slv_reg_rden = '1' and
                            axi_araddr(ADDR_LSB + OPT_MEM_ADDR_BITS downto ADDR_LSB) = "100")
                  else '0';

    p_reg_read_mux : process(
        axi_araddr, ctrl_en_reg, ctrl_overwrite_en_reg, period_reg,
        empty_sig, full_sig, overflow_sig, running_sig,
        wr_ptr_sig, rd_ptr_sig, sw_live_sig,
        count_sig, ovf_cnt_sig,
        pop_valid_sig, pop_data_sig,
        peek_idx_reg, peek_data_sig,
        total_samples_sig
    )
        variable loc_addr : std_logic_vector(OPT_MEM_ADDR_BITS downto 0);
    begin
        loc_addr := axi_araddr(ADDR_LSB + OPT_MEM_ADDR_BITS downto ADDR_LSB);
        case loc_addr is
            when "000" =>  -- 0x00 CTRL (W1P bits always read back 0)
                reg_data_out <= (31 downto 3 => '0') & ctrl_overwrite_en_reg & '0' & ctrl_en_reg;

            when "001" =>  -- 0x04 PERIOD
                reg_data_out <= period_reg;

            when "010" =>  -- 0x08 STATUS
                reg_data_out <= sw_live_sig & rd_ptr_sig & wr_ptr_sig &
                                "0000" & running_sig & overflow_sig & full_sig & empty_sig;

            when "011" =>  -- 0x0C COUNT
                reg_data_out <= ovf_cnt_sig & "0000000" & count_sig;

            when "100" =>  -- 0x10 POP_DATA
                reg_data_out <= (31 downto 9 => '0') & pop_valid_sig & pop_data_sig;

            when "101" =>  -- 0x14 PEEK_IDX
                reg_data_out <= (31 downto 8 => '0') & peek_idx_reg;

            when "110" =>  -- 0x18 PEEK_DATA (with PEEK_IDX echo in [15:8])
                reg_data_out <= (31 downto 16 => '0') & peek_idx_reg & peek_data_sig;

            when "111" =>  -- 0x1C TOTAL_SAMPLES
                reg_data_out <= total_samples_sig;

            when others =>
                reg_data_out <= (others => '0');
        end case;
    end process p_reg_read_mux;

    -- Latch register read data on the same rising edge that pop_en_sig pulses
    p_axi_rdata : process(S_AXI_ACLK)
    begin
        if rising_edge(S_AXI_ACLK) then
            if S_AXI_ARESETN = '0' then
                axi_rdata <= (others => '0');
            else
                if slv_reg_rden = '1' then
                    axi_rdata <= reg_data_out;
                end if;
            end if;
        end if;
    end process p_axi_rdata;

    ----------------------------------------------------------------------------
    -- Core 256-Byte Ring Buffer Instance
    ----------------------------------------------------------------------------
    u_ringbuf_core : entity work.ringbuf_core
        generic map (
            SW_WIDTH       => SW_WIDTH,
            DEFAULT_PERIOD => DEFAULT_PERIOD
        )
        port map (
            clk               => S_AXI_ACLK,
            rst_n             => S_AXI_ARESETN,
            sw_in             => sw_in,
            en                => ctrl_en_reg,
            clear_pulse       => clear_pulse_reg,
            overwrite_en      => ctrl_overwrite_en_reg,
            clr_ovf_pulse     => clr_ovf_pulse_reg,
            soft_trig_pulse   => soft_trig_pulse_reg,
            period_cycles     => period_reg,
            pop_en            => pop_en_sig,
            pop_data          => pop_data_sig,
            pop_valid         => pop_valid_sig,
            peek_idx          => peek_idx_reg,
            peek_data         => peek_data_sig,
            wr_ptr_out        => wr_ptr_sig,
            rd_ptr_out        => rd_ptr_sig,
            count_out         => count_sig,
            ovf_cnt_out       => ovf_cnt_sig,
            total_samples_out => total_samples_sig,
            sw_live_out       => sw_live_sig,
            empty_out         => empty_sig,
            full_out          => full_sig,
            overflow_out      => overflow_sig,
            running_out       => running_sig,
            led_out           => led_out
        );

end architecture arch_imp;
