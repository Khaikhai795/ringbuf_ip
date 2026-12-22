-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
-- Date        : Fri Dec 18 16:17:38 2026
-- Host        : MSI running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Users/PC/Downloads/KTHP_TKHTN/02_Vivado_SoC_MicroBlaze_XSA/ringbuf_soc.gen/sources_1/bd/design_1/ip/design_1_ringbuf_ip_0_0/design_1_ringbuf_ip_0_0_sim_netlist.vhdl
-- Design      : design_1_ringbuf_ip_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7a35ticsg324-1L
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_ringbuf_ip_0_0_ringbuf_core is
  port (
    led_out : out STD_LOGIC_VECTOR ( 3 downto 0 );
    D : out STD_LOGIC_VECTOR ( 31 downto 0 );
    E : out STD_LOGIC_VECTOR ( 0 to 0 );
    SR : out STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_aclk : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 7 downto 0 );
    \axi_rdata_reg[31]\ : in STD_LOGIC_VECTOR ( 31 downto 0 );
    \ovf_cnt_reg_reg[15]_0\ : in STD_LOGIC;
    s_axi_aresetn : in STD_LOGIC;
    \ovf_cnt_reg_reg[0]_0\ : in STD_LOGIC;
    \ovf_cnt_reg_reg[0]_1\ : in STD_LOGIC;
    p_0_in_0 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    p_4_in : in STD_LOGIC_VECTOR ( 1 downto 0 );
    \axi_rdata_reg[0]\ : in STD_LOGIC;
    s_axi_arvalid : in STD_LOGIC;
    \axi_rdata_reg[0]_0\ : in STD_LOGIC;
    sw_in : in STD_LOGIC_VECTOR ( 3 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_ringbuf_ip_0_0_ringbuf_core : entity is "ringbuf_core";
end design_1_ringbuf_ip_0_0_ringbuf_core;

architecture STRUCTURE of design_1_ringbuf_ip_0_0_ringbuf_core is
  signal \^e\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \^sr\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \axi_rdata[0]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[0]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[0]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[10]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[11]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[12]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[13]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[14]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[15]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[16]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[17]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[18]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[19]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[1]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[1]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[20]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[21]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[22]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[23]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[24]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[25]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[26]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[27]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[2]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[2]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[2]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[3]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[3]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[4]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[5]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[6]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[7]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[8]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[8]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[9]_i_2_n_0\ : STD_LOGIC;
  signal count_reg : STD_LOGIC;
  signal \count_reg[0]_i_1_n_0\ : STD_LOGIC;
  signal \count_reg[4]_i_2_n_0\ : STD_LOGIC;
  signal \count_reg[4]_i_3_n_0\ : STD_LOGIC;
  signal \count_reg[4]_i_4_n_0\ : STD_LOGIC;
  signal \count_reg[4]_i_5_n_0\ : STD_LOGIC;
  signal \count_reg[4]_i_6_n_0\ : STD_LOGIC;
  signal \count_reg[4]_i_7_n_0\ : STD_LOGIC;
  signal \count_reg[4]_i_8_n_0\ : STD_LOGIC;
  signal \count_reg[8]_i_4_n_0\ : STD_LOGIC;
  signal \count_reg[8]_i_5_n_0\ : STD_LOGIC;
  signal \count_reg[8]_i_6_n_0\ : STD_LOGIC;
  signal \count_reg[8]_i_7_n_0\ : STD_LOGIC;
  signal \count_reg[8]_i_8_n_0\ : STD_LOGIC;
  signal \count_reg[8]_i_9_n_0\ : STD_LOGIC;
  signal count_reg_reg : STD_LOGIC_VECTOR ( 8 downto 0 );
  signal \count_reg_reg[4]_i_1_n_0\ : STD_LOGIC;
  signal \count_reg_reg[4]_i_1_n_1\ : STD_LOGIC;
  signal \count_reg_reg[4]_i_1_n_2\ : STD_LOGIC;
  signal \count_reg_reg[4]_i_1_n_3\ : STD_LOGIC;
  signal \count_reg_reg[4]_i_1_n_4\ : STD_LOGIC;
  signal \count_reg_reg[4]_i_1_n_5\ : STD_LOGIC;
  signal \count_reg_reg[4]_i_1_n_6\ : STD_LOGIC;
  signal \count_reg_reg[4]_i_1_n_7\ : STD_LOGIC;
  signal \count_reg_reg[8]_i_3_n_1\ : STD_LOGIC;
  signal \count_reg_reg[8]_i_3_n_2\ : STD_LOGIC;
  signal \count_reg_reg[8]_i_3_n_3\ : STD_LOGIC;
  signal \count_reg_reg[8]_i_3_n_4\ : STD_LOGIC;
  signal \count_reg_reg[8]_i_3_n_5\ : STD_LOGIC;
  signal \count_reg_reg[8]_i_3_n_6\ : STD_LOGIC;
  signal \count_reg_reg[8]_i_3_n_7\ : STD_LOGIC;
  signal do_write2 : STD_LOGIC;
  signal \do_write2_inferred__0/i__carry__0_n_0\ : STD_LOGIC;
  signal \do_write2_inferred__0/i__carry__0_n_1\ : STD_LOGIC;
  signal \do_write2_inferred__0/i__carry__0_n_2\ : STD_LOGIC;
  signal \do_write2_inferred__0/i__carry__0_n_3\ : STD_LOGIC;
  signal \do_write2_inferred__0/i__carry__1_n_0\ : STD_LOGIC;
  signal \do_write2_inferred__0/i__carry__1_n_1\ : STD_LOGIC;
  signal \do_write2_inferred__0/i__carry__1_n_2\ : STD_LOGIC;
  signal \do_write2_inferred__0/i__carry__1_n_3\ : STD_LOGIC;
  signal \do_write2_inferred__0/i__carry__2_n_1\ : STD_LOGIC;
  signal \do_write2_inferred__0/i__carry__2_n_2\ : STD_LOGIC;
  signal \do_write2_inferred__0/i__carry__2_n_3\ : STD_LOGIC;
  signal \do_write2_inferred__0/i__carry_n_0\ : STD_LOGIC;
  signal \do_write2_inferred__0/i__carry_n_1\ : STD_LOGIC;
  signal \do_write2_inferred__0/i__carry_n_2\ : STD_LOGIC;
  signal \do_write2_inferred__0/i__carry_n_3\ : STD_LOGIC;
  signal eff_period : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \i__carry__0_i_1_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_2_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_3_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_4_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_5_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_6_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_7_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_8_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_1_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_2_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_3_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_4_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_5_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_6_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_7_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_8_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_1_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_2_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_3_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_4_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_5_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_6_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_7_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_8_n_0\ : STD_LOGIC;
  signal \i__carry_i_1_n_0\ : STD_LOGIC;
  signal \i__carry_i_2_n_0\ : STD_LOGIC;
  signal \i__carry_i_3_n_0\ : STD_LOGIC;
  signal \i__carry_i_4_n_0\ : STD_LOGIC;
  signal \i__carry_i_5_n_0\ : STD_LOGIC;
  signal \i__carry_i_6_n_0\ : STD_LOGIC;
  signal \i__carry_i_7_n_0\ : STD_LOGIC;
  signal \i__carry_i_8_n_0\ : STD_LOGIC;
  signal \^led_out\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \led_out[1]_INST_0_i_1_n_0\ : STD_LOGIC;
  signal \led_out[2]_INST_0_i_1_n_0\ : STD_LOGIC;
  signal \led_out[2]_INST_0_i_2_n_0\ : STD_LOGIC;
  signal mem_reg_r1_0_63_0_2_i_1_n_0 : STD_LOGIC;
  signal mem_reg_r1_0_63_0_2_i_2_n_0 : STD_LOGIC;
  signal mem_reg_r1_0_63_0_2_n_0 : STD_LOGIC;
  signal mem_reg_r1_0_63_0_2_n_1 : STD_LOGIC;
  signal mem_reg_r1_0_63_0_2_n_2 : STD_LOGIC;
  signal mem_reg_r1_0_63_3_5_n_0 : STD_LOGIC;
  signal mem_reg_r1_128_191_0_2_i_1_n_0 : STD_LOGIC;
  signal mem_reg_r1_128_191_0_2_n_0 : STD_LOGIC;
  signal mem_reg_r1_128_191_0_2_n_1 : STD_LOGIC;
  signal mem_reg_r1_128_191_0_2_n_2 : STD_LOGIC;
  signal mem_reg_r1_128_191_3_5_n_0 : STD_LOGIC;
  signal mem_reg_r1_192_255_0_2_i_1_n_0 : STD_LOGIC;
  signal mem_reg_r1_192_255_0_2_n_0 : STD_LOGIC;
  signal mem_reg_r1_192_255_0_2_n_1 : STD_LOGIC;
  signal mem_reg_r1_192_255_0_2_n_2 : STD_LOGIC;
  signal mem_reg_r1_192_255_3_5_n_0 : STD_LOGIC;
  signal mem_reg_r1_64_127_0_2_i_1_n_0 : STD_LOGIC;
  signal mem_reg_r1_64_127_0_2_n_0 : STD_LOGIC;
  signal mem_reg_r1_64_127_0_2_n_1 : STD_LOGIC;
  signal mem_reg_r1_64_127_0_2_n_2 : STD_LOGIC;
  signal mem_reg_r1_64_127_3_5_n_0 : STD_LOGIC;
  signal mem_reg_r2_0_63_0_2_n_0 : STD_LOGIC;
  signal mem_reg_r2_0_63_0_2_n_1 : STD_LOGIC;
  signal mem_reg_r2_0_63_0_2_n_2 : STD_LOGIC;
  signal mem_reg_r2_0_63_3_5_n_0 : STD_LOGIC;
  signal mem_reg_r2_128_191_0_2_n_0 : STD_LOGIC;
  signal mem_reg_r2_128_191_0_2_n_1 : STD_LOGIC;
  signal mem_reg_r2_128_191_0_2_n_2 : STD_LOGIC;
  signal mem_reg_r2_128_191_3_5_n_0 : STD_LOGIC;
  signal mem_reg_r2_192_255_0_2_n_0 : STD_LOGIC;
  signal mem_reg_r2_192_255_0_2_n_1 : STD_LOGIC;
  signal mem_reg_r2_192_255_0_2_n_2 : STD_LOGIC;
  signal mem_reg_r2_192_255_3_5_n_0 : STD_LOGIC;
  signal mem_reg_r2_64_127_0_2_n_0 : STD_LOGIC;
  signal mem_reg_r2_64_127_0_2_n_1 : STD_LOGIC;
  signal mem_reg_r2_64_127_0_2_n_2 : STD_LOGIC;
  signal mem_reg_r2_64_127_3_5_n_0 : STD_LOGIC;
  signal minusOp : STD_LOGIC_VECTOR ( 31 downto 1 );
  signal \minusOp_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \minusOp_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \minusOp_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \minusOp_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \minusOp_carry__0_n_0\ : STD_LOGIC;
  signal \minusOp_carry__0_n_1\ : STD_LOGIC;
  signal \minusOp_carry__0_n_2\ : STD_LOGIC;
  signal \minusOp_carry__0_n_3\ : STD_LOGIC;
  signal \minusOp_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \minusOp_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \minusOp_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \minusOp_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \minusOp_carry__1_n_0\ : STD_LOGIC;
  signal \minusOp_carry__1_n_1\ : STD_LOGIC;
  signal \minusOp_carry__1_n_2\ : STD_LOGIC;
  signal \minusOp_carry__1_n_3\ : STD_LOGIC;
  signal \minusOp_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \minusOp_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \minusOp_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \minusOp_carry__2_i_4_n_0\ : STD_LOGIC;
  signal \minusOp_carry__2_n_0\ : STD_LOGIC;
  signal \minusOp_carry__2_n_1\ : STD_LOGIC;
  signal \minusOp_carry__2_n_2\ : STD_LOGIC;
  signal \minusOp_carry__2_n_3\ : STD_LOGIC;
  signal \minusOp_carry__3_i_1_n_0\ : STD_LOGIC;
  signal \minusOp_carry__3_i_2_n_0\ : STD_LOGIC;
  signal \minusOp_carry__3_i_3_n_0\ : STD_LOGIC;
  signal \minusOp_carry__3_i_4_n_0\ : STD_LOGIC;
  signal \minusOp_carry__3_n_0\ : STD_LOGIC;
  signal \minusOp_carry__3_n_1\ : STD_LOGIC;
  signal \minusOp_carry__3_n_2\ : STD_LOGIC;
  signal \minusOp_carry__3_n_3\ : STD_LOGIC;
  signal \minusOp_carry__4_i_1_n_0\ : STD_LOGIC;
  signal \minusOp_carry__4_i_2_n_0\ : STD_LOGIC;
  signal \minusOp_carry__4_i_3_n_0\ : STD_LOGIC;
  signal \minusOp_carry__4_i_4_n_0\ : STD_LOGIC;
  signal \minusOp_carry__4_n_0\ : STD_LOGIC;
  signal \minusOp_carry__4_n_1\ : STD_LOGIC;
  signal \minusOp_carry__4_n_2\ : STD_LOGIC;
  signal \minusOp_carry__4_n_3\ : STD_LOGIC;
  signal \minusOp_carry__5_i_1_n_0\ : STD_LOGIC;
  signal \minusOp_carry__5_i_2_n_0\ : STD_LOGIC;
  signal \minusOp_carry__5_i_3_n_0\ : STD_LOGIC;
  signal \minusOp_carry__5_i_4_n_0\ : STD_LOGIC;
  signal \minusOp_carry__5_n_0\ : STD_LOGIC;
  signal \minusOp_carry__5_n_1\ : STD_LOGIC;
  signal \minusOp_carry__5_n_2\ : STD_LOGIC;
  signal \minusOp_carry__5_n_3\ : STD_LOGIC;
  signal \minusOp_carry__6_i_1_n_0\ : STD_LOGIC;
  signal \minusOp_carry__6_i_2_n_0\ : STD_LOGIC;
  signal \minusOp_carry__6_i_3_n_0\ : STD_LOGIC;
  signal \minusOp_carry__6_n_2\ : STD_LOGIC;
  signal \minusOp_carry__6_n_3\ : STD_LOGIC;
  signal minusOp_carry_i_10_n_0 : STD_LOGIC;
  signal minusOp_carry_i_11_n_0 : STD_LOGIC;
  signal minusOp_carry_i_12_n_0 : STD_LOGIC;
  signal minusOp_carry_i_13_n_0 : STD_LOGIC;
  signal minusOp_carry_i_14_n_0 : STD_LOGIC;
  signal minusOp_carry_i_15_n_0 : STD_LOGIC;
  signal minusOp_carry_i_2_n_0 : STD_LOGIC;
  signal minusOp_carry_i_3_n_0 : STD_LOGIC;
  signal minusOp_carry_i_4_n_0 : STD_LOGIC;
  signal minusOp_carry_i_5_n_0 : STD_LOGIC;
  signal minusOp_carry_i_6_n_0 : STD_LOGIC;
  signal minusOp_carry_i_7_n_0 : STD_LOGIC;
  signal minusOp_carry_i_8_n_0 : STD_LOGIC;
  signal minusOp_carry_i_9_n_0 : STD_LOGIC;
  signal minusOp_carry_n_0 : STD_LOGIC;
  signal minusOp_carry_n_1 : STD_LOGIC;
  signal minusOp_carry_n_2 : STD_LOGIC;
  signal minusOp_carry_n_3 : STD_LOGIC;
  signal overflow_reg_i_1_n_0 : STD_LOGIC;
  signal overflow_reg_i_2_n_0 : STD_LOGIC;
  signal overflow_reg_i_3_n_0 : STD_LOGIC;
  signal overflow_reg_i_4_n_0 : STD_LOGIC;
  signal overflow_reg_i_5_n_0 : STD_LOGIC;
  signal ovf_cnt_reg : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal \ovf_cnt_reg[0]_i_1_n_0\ : STD_LOGIC;
  signal \ovf_cnt_reg[0]_i_2_n_0\ : STD_LOGIC;
  signal \ovf_cnt_reg[0]_i_3_n_0\ : STD_LOGIC;
  signal \ovf_cnt_reg[0]_i_4_n_0\ : STD_LOGIC;
  signal \ovf_cnt_reg[10]_i_1_n_0\ : STD_LOGIC;
  signal \ovf_cnt_reg[11]_i_1_n_0\ : STD_LOGIC;
  signal \ovf_cnt_reg[12]_i_1_n_0\ : STD_LOGIC;
  signal \ovf_cnt_reg[13]_i_1_n_0\ : STD_LOGIC;
  signal \ovf_cnt_reg[14]_i_1_n_0\ : STD_LOGIC;
  signal \ovf_cnt_reg[15]_i_1_n_0\ : STD_LOGIC;
  signal \ovf_cnt_reg[15]_i_2_n_0\ : STD_LOGIC;
  signal \ovf_cnt_reg[15]_i_3_n_0\ : STD_LOGIC;
  signal \ovf_cnt_reg[15]_i_4_n_0\ : STD_LOGIC;
  signal \ovf_cnt_reg[15]_i_5_n_0\ : STD_LOGIC;
  signal \ovf_cnt_reg[15]_i_6_n_0\ : STD_LOGIC;
  signal \ovf_cnt_reg[15]_i_7_n_0\ : STD_LOGIC;
  signal \ovf_cnt_reg[1]_i_1_n_0\ : STD_LOGIC;
  signal \ovf_cnt_reg[2]_i_1_n_0\ : STD_LOGIC;
  signal \ovf_cnt_reg[3]_i_1_n_0\ : STD_LOGIC;
  signal \ovf_cnt_reg[4]_i_1_n_0\ : STD_LOGIC;
  signal \ovf_cnt_reg[5]_i_1_n_0\ : STD_LOGIC;
  signal \ovf_cnt_reg[6]_i_1_n_0\ : STD_LOGIC;
  signal \ovf_cnt_reg[7]_i_1_n_0\ : STD_LOGIC;
  signal \ovf_cnt_reg[8]_i_1_n_0\ : STD_LOGIC;
  signal \ovf_cnt_reg[9]_i_1_n_0\ : STD_LOGIC;
  signal peek_data : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal plusOp : STD_LOGIC_VECTOR ( 15 downto 1 );
  signal \plusOp__0\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \plusOp__1\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \plusOp_carry__0_n_0\ : STD_LOGIC;
  signal \plusOp_carry__0_n_1\ : STD_LOGIC;
  signal \plusOp_carry__0_n_2\ : STD_LOGIC;
  signal \plusOp_carry__0_n_3\ : STD_LOGIC;
  signal \plusOp_carry__1_n_0\ : STD_LOGIC;
  signal \plusOp_carry__1_n_1\ : STD_LOGIC;
  signal \plusOp_carry__1_n_2\ : STD_LOGIC;
  signal \plusOp_carry__1_n_3\ : STD_LOGIC;
  signal \plusOp_carry__2_n_2\ : STD_LOGIC;
  signal \plusOp_carry__2_n_3\ : STD_LOGIC;
  signal plusOp_carry_n_0 : STD_LOGIC;
  signal plusOp_carry_n_1 : STD_LOGIC;
  signal plusOp_carry_n_2 : STD_LOGIC;
  signal plusOp_carry_n_3 : STD_LOGIC;
  signal pop_data0 : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \rd_ptr_reg[7]_i_1_n_0\ : STD_LOGIC;
  signal \rd_ptr_reg[7]_i_3_n_0\ : STD_LOGIC;
  signal rd_ptr_reg_reg : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal sw_sync1 : STD_LOGIC_VECTOR ( 3 downto 0 );
  attribute async_reg : string;
  attribute async_reg of sw_sync1 : signal is "true";
  signal sw_sync2 : STD_LOGIC_VECTOR ( 3 downto 0 );
  attribute async_reg of sw_sync2 : signal is "true";
  signal \tick_cnt[0]_i_1_n_0\ : STD_LOGIC;
  signal \tick_cnt[0]_i_3_n_0\ : STD_LOGIC;
  signal tick_cnt_reg : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \tick_cnt_reg[0]_i_2_n_0\ : STD_LOGIC;
  signal \tick_cnt_reg[0]_i_2_n_1\ : STD_LOGIC;
  signal \tick_cnt_reg[0]_i_2_n_2\ : STD_LOGIC;
  signal \tick_cnt_reg[0]_i_2_n_3\ : STD_LOGIC;
  signal \tick_cnt_reg[0]_i_2_n_4\ : STD_LOGIC;
  signal \tick_cnt_reg[0]_i_2_n_5\ : STD_LOGIC;
  signal \tick_cnt_reg[0]_i_2_n_6\ : STD_LOGIC;
  signal \tick_cnt_reg[0]_i_2_n_7\ : STD_LOGIC;
  signal \tick_cnt_reg[12]_i_1_n_0\ : STD_LOGIC;
  signal \tick_cnt_reg[12]_i_1_n_1\ : STD_LOGIC;
  signal \tick_cnt_reg[12]_i_1_n_2\ : STD_LOGIC;
  signal \tick_cnt_reg[12]_i_1_n_3\ : STD_LOGIC;
  signal \tick_cnt_reg[12]_i_1_n_4\ : STD_LOGIC;
  signal \tick_cnt_reg[12]_i_1_n_5\ : STD_LOGIC;
  signal \tick_cnt_reg[12]_i_1_n_6\ : STD_LOGIC;
  signal \tick_cnt_reg[12]_i_1_n_7\ : STD_LOGIC;
  signal \tick_cnt_reg[16]_i_1_n_0\ : STD_LOGIC;
  signal \tick_cnt_reg[16]_i_1_n_1\ : STD_LOGIC;
  signal \tick_cnt_reg[16]_i_1_n_2\ : STD_LOGIC;
  signal \tick_cnt_reg[16]_i_1_n_3\ : STD_LOGIC;
  signal \tick_cnt_reg[16]_i_1_n_4\ : STD_LOGIC;
  signal \tick_cnt_reg[16]_i_1_n_5\ : STD_LOGIC;
  signal \tick_cnt_reg[16]_i_1_n_6\ : STD_LOGIC;
  signal \tick_cnt_reg[16]_i_1_n_7\ : STD_LOGIC;
  signal \tick_cnt_reg[20]_i_1_n_0\ : STD_LOGIC;
  signal \tick_cnt_reg[20]_i_1_n_1\ : STD_LOGIC;
  signal \tick_cnt_reg[20]_i_1_n_2\ : STD_LOGIC;
  signal \tick_cnt_reg[20]_i_1_n_3\ : STD_LOGIC;
  signal \tick_cnt_reg[20]_i_1_n_4\ : STD_LOGIC;
  signal \tick_cnt_reg[20]_i_1_n_5\ : STD_LOGIC;
  signal \tick_cnt_reg[20]_i_1_n_6\ : STD_LOGIC;
  signal \tick_cnt_reg[20]_i_1_n_7\ : STD_LOGIC;
  signal \tick_cnt_reg[24]_i_1_n_0\ : STD_LOGIC;
  signal \tick_cnt_reg[24]_i_1_n_1\ : STD_LOGIC;
  signal \tick_cnt_reg[24]_i_1_n_2\ : STD_LOGIC;
  signal \tick_cnt_reg[24]_i_1_n_3\ : STD_LOGIC;
  signal \tick_cnt_reg[24]_i_1_n_4\ : STD_LOGIC;
  signal \tick_cnt_reg[24]_i_1_n_5\ : STD_LOGIC;
  signal \tick_cnt_reg[24]_i_1_n_6\ : STD_LOGIC;
  signal \tick_cnt_reg[24]_i_1_n_7\ : STD_LOGIC;
  signal \tick_cnt_reg[28]_i_1_n_1\ : STD_LOGIC;
  signal \tick_cnt_reg[28]_i_1_n_2\ : STD_LOGIC;
  signal \tick_cnt_reg[28]_i_1_n_3\ : STD_LOGIC;
  signal \tick_cnt_reg[28]_i_1_n_4\ : STD_LOGIC;
  signal \tick_cnt_reg[28]_i_1_n_5\ : STD_LOGIC;
  signal \tick_cnt_reg[28]_i_1_n_6\ : STD_LOGIC;
  signal \tick_cnt_reg[28]_i_1_n_7\ : STD_LOGIC;
  signal \tick_cnt_reg[4]_i_1_n_0\ : STD_LOGIC;
  signal \tick_cnt_reg[4]_i_1_n_1\ : STD_LOGIC;
  signal \tick_cnt_reg[4]_i_1_n_2\ : STD_LOGIC;
  signal \tick_cnt_reg[4]_i_1_n_3\ : STD_LOGIC;
  signal \tick_cnt_reg[4]_i_1_n_4\ : STD_LOGIC;
  signal \tick_cnt_reg[4]_i_1_n_5\ : STD_LOGIC;
  signal \tick_cnt_reg[4]_i_1_n_6\ : STD_LOGIC;
  signal \tick_cnt_reg[4]_i_1_n_7\ : STD_LOGIC;
  signal \tick_cnt_reg[8]_i_1_n_0\ : STD_LOGIC;
  signal \tick_cnt_reg[8]_i_1_n_1\ : STD_LOGIC;
  signal \tick_cnt_reg[8]_i_1_n_2\ : STD_LOGIC;
  signal \tick_cnt_reg[8]_i_1_n_3\ : STD_LOGIC;
  signal \tick_cnt_reg[8]_i_1_n_4\ : STD_LOGIC;
  signal \tick_cnt_reg[8]_i_1_n_5\ : STD_LOGIC;
  signal \tick_cnt_reg[8]_i_1_n_6\ : STD_LOGIC;
  signal \tick_cnt_reg[8]_i_1_n_7\ : STD_LOGIC;
  signal total_samples_reg : STD_LOGIC;
  signal \total_samples_reg[0]_i_2_n_0\ : STD_LOGIC;
  signal total_samples_reg_reg : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \total_samples_reg_reg[0]_i_1_n_0\ : STD_LOGIC;
  signal \total_samples_reg_reg[0]_i_1_n_1\ : STD_LOGIC;
  signal \total_samples_reg_reg[0]_i_1_n_2\ : STD_LOGIC;
  signal \total_samples_reg_reg[0]_i_1_n_3\ : STD_LOGIC;
  signal \total_samples_reg_reg[0]_i_1_n_4\ : STD_LOGIC;
  signal \total_samples_reg_reg[0]_i_1_n_5\ : STD_LOGIC;
  signal \total_samples_reg_reg[0]_i_1_n_6\ : STD_LOGIC;
  signal \total_samples_reg_reg[0]_i_1_n_7\ : STD_LOGIC;
  signal \total_samples_reg_reg[12]_i_1_n_0\ : STD_LOGIC;
  signal \total_samples_reg_reg[12]_i_1_n_1\ : STD_LOGIC;
  signal \total_samples_reg_reg[12]_i_1_n_2\ : STD_LOGIC;
  signal \total_samples_reg_reg[12]_i_1_n_3\ : STD_LOGIC;
  signal \total_samples_reg_reg[12]_i_1_n_4\ : STD_LOGIC;
  signal \total_samples_reg_reg[12]_i_1_n_5\ : STD_LOGIC;
  signal \total_samples_reg_reg[12]_i_1_n_6\ : STD_LOGIC;
  signal \total_samples_reg_reg[12]_i_1_n_7\ : STD_LOGIC;
  signal \total_samples_reg_reg[16]_i_1_n_0\ : STD_LOGIC;
  signal \total_samples_reg_reg[16]_i_1_n_1\ : STD_LOGIC;
  signal \total_samples_reg_reg[16]_i_1_n_2\ : STD_LOGIC;
  signal \total_samples_reg_reg[16]_i_1_n_3\ : STD_LOGIC;
  signal \total_samples_reg_reg[16]_i_1_n_4\ : STD_LOGIC;
  signal \total_samples_reg_reg[16]_i_1_n_5\ : STD_LOGIC;
  signal \total_samples_reg_reg[16]_i_1_n_6\ : STD_LOGIC;
  signal \total_samples_reg_reg[16]_i_1_n_7\ : STD_LOGIC;
  signal \total_samples_reg_reg[20]_i_1_n_0\ : STD_LOGIC;
  signal \total_samples_reg_reg[20]_i_1_n_1\ : STD_LOGIC;
  signal \total_samples_reg_reg[20]_i_1_n_2\ : STD_LOGIC;
  signal \total_samples_reg_reg[20]_i_1_n_3\ : STD_LOGIC;
  signal \total_samples_reg_reg[20]_i_1_n_4\ : STD_LOGIC;
  signal \total_samples_reg_reg[20]_i_1_n_5\ : STD_LOGIC;
  signal \total_samples_reg_reg[20]_i_1_n_6\ : STD_LOGIC;
  signal \total_samples_reg_reg[20]_i_1_n_7\ : STD_LOGIC;
  signal \total_samples_reg_reg[24]_i_1_n_0\ : STD_LOGIC;
  signal \total_samples_reg_reg[24]_i_1_n_1\ : STD_LOGIC;
  signal \total_samples_reg_reg[24]_i_1_n_2\ : STD_LOGIC;
  signal \total_samples_reg_reg[24]_i_1_n_3\ : STD_LOGIC;
  signal \total_samples_reg_reg[24]_i_1_n_4\ : STD_LOGIC;
  signal \total_samples_reg_reg[24]_i_1_n_5\ : STD_LOGIC;
  signal \total_samples_reg_reg[24]_i_1_n_6\ : STD_LOGIC;
  signal \total_samples_reg_reg[24]_i_1_n_7\ : STD_LOGIC;
  signal \total_samples_reg_reg[28]_i_1_n_1\ : STD_LOGIC;
  signal \total_samples_reg_reg[28]_i_1_n_2\ : STD_LOGIC;
  signal \total_samples_reg_reg[28]_i_1_n_3\ : STD_LOGIC;
  signal \total_samples_reg_reg[28]_i_1_n_4\ : STD_LOGIC;
  signal \total_samples_reg_reg[28]_i_1_n_5\ : STD_LOGIC;
  signal \total_samples_reg_reg[28]_i_1_n_6\ : STD_LOGIC;
  signal \total_samples_reg_reg[28]_i_1_n_7\ : STD_LOGIC;
  signal \total_samples_reg_reg[4]_i_1_n_0\ : STD_LOGIC;
  signal \total_samples_reg_reg[4]_i_1_n_1\ : STD_LOGIC;
  signal \total_samples_reg_reg[4]_i_1_n_2\ : STD_LOGIC;
  signal \total_samples_reg_reg[4]_i_1_n_3\ : STD_LOGIC;
  signal \total_samples_reg_reg[4]_i_1_n_4\ : STD_LOGIC;
  signal \total_samples_reg_reg[4]_i_1_n_5\ : STD_LOGIC;
  signal \total_samples_reg_reg[4]_i_1_n_6\ : STD_LOGIC;
  signal \total_samples_reg_reg[4]_i_1_n_7\ : STD_LOGIC;
  signal \total_samples_reg_reg[8]_i_1_n_0\ : STD_LOGIC;
  signal \total_samples_reg_reg[8]_i_1_n_1\ : STD_LOGIC;
  signal \total_samples_reg_reg[8]_i_1_n_2\ : STD_LOGIC;
  signal \total_samples_reg_reg[8]_i_1_n_3\ : STD_LOGIC;
  signal \total_samples_reg_reg[8]_i_1_n_4\ : STD_LOGIC;
  signal \total_samples_reg_reg[8]_i_1_n_5\ : STD_LOGIC;
  signal \total_samples_reg_reg[8]_i_1_n_6\ : STD_LOGIC;
  signal \total_samples_reg_reg[8]_i_1_n_7\ : STD_LOGIC;
  signal wr_ptr_reg0 : STD_LOGIC;
  signal \wr_ptr_reg[7]_i_3_n_0\ : STD_LOGIC;
  signal wr_ptr_reg_reg : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \NLW_count_reg_reg[8]_i_3_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_do_write2_inferred__0/i__carry_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_do_write2_inferred__0/i__carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_do_write2_inferred__0/i__carry__1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_do_write2_inferred__0/i__carry__2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_mem_reg_r1_0_63_0_2_DOD_UNCONNECTED : STD_LOGIC;
  signal NLW_mem_reg_r1_0_63_3_5_SPO_UNCONNECTED : STD_LOGIC;
  signal NLW_mem_reg_r1_128_191_0_2_DOD_UNCONNECTED : STD_LOGIC;
  signal NLW_mem_reg_r1_128_191_3_5_SPO_UNCONNECTED : STD_LOGIC;
  signal NLW_mem_reg_r1_192_255_0_2_DOD_UNCONNECTED : STD_LOGIC;
  signal NLW_mem_reg_r1_192_255_3_5_SPO_UNCONNECTED : STD_LOGIC;
  signal NLW_mem_reg_r1_64_127_0_2_DOD_UNCONNECTED : STD_LOGIC;
  signal NLW_mem_reg_r1_64_127_3_5_SPO_UNCONNECTED : STD_LOGIC;
  signal NLW_mem_reg_r2_0_63_0_2_DOD_UNCONNECTED : STD_LOGIC;
  signal NLW_mem_reg_r2_0_63_3_5_SPO_UNCONNECTED : STD_LOGIC;
  signal NLW_mem_reg_r2_128_191_0_2_DOD_UNCONNECTED : STD_LOGIC;
  signal NLW_mem_reg_r2_128_191_3_5_SPO_UNCONNECTED : STD_LOGIC;
  signal NLW_mem_reg_r2_192_255_0_2_DOD_UNCONNECTED : STD_LOGIC;
  signal NLW_mem_reg_r2_192_255_3_5_SPO_UNCONNECTED : STD_LOGIC;
  signal NLW_mem_reg_r2_64_127_0_2_DOD_UNCONNECTED : STD_LOGIC;
  signal NLW_mem_reg_r2_64_127_3_5_SPO_UNCONNECTED : STD_LOGIC;
  signal \NLW_minusOp_carry__6_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_minusOp_carry__6_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_plusOp_carry__2_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_plusOp_carry__2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_tick_cnt_reg[28]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_total_samples_reg_reg[28]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \axi_rdata[0]_i_4\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \axi_rdata[14]_i_2\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \axi_rdata[16]_i_2\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \axi_rdata[1]_i_3\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \axi_rdata[2]_i_4\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \axi_rdata[9]_i_2\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \count_reg[4]_i_8\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \count_reg[8]_i_4\ : label is "soft_lutpair2";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \count_reg_reg[4]_i_1\ : label is 35;
  attribute METHODOLOGY_DRC_VIOS : string;
  attribute METHODOLOGY_DRC_VIOS of \count_reg_reg[4]_i_1\ : label is "{SYNTH-8 {cell *THIS*}}";
  attribute ADDER_THRESHOLD of \count_reg_reg[8]_i_3\ : label is 35;
  attribute METHODOLOGY_DRC_VIOS of \count_reg_reg[8]_i_3\ : label is "{SYNTH-8 {cell *THIS*}}";
  attribute COMPARATOR_THRESHOLD : integer;
  attribute COMPARATOR_THRESHOLD of \do_write2_inferred__0/i__carry\ : label is 11;
  attribute METHODOLOGY_DRC_VIOS of \do_write2_inferred__0/i__carry\ : label is "{SYNTH-8 {cell *THIS*}}";
  attribute COMPARATOR_THRESHOLD of \do_write2_inferred__0/i__carry__0\ : label is 11;
  attribute METHODOLOGY_DRC_VIOS of \do_write2_inferred__0/i__carry__0\ : label is "{SYNTH-8 {cell *THIS*}}";
  attribute COMPARATOR_THRESHOLD of \do_write2_inferred__0/i__carry__1\ : label is 11;
  attribute METHODOLOGY_DRC_VIOS of \do_write2_inferred__0/i__carry__1\ : label is "{SYNTH-8 {cell *THIS*}}";
  attribute COMPARATOR_THRESHOLD of \do_write2_inferred__0/i__carry__2\ : label is 11;
  attribute METHODOLOGY_DRC_VIOS of \do_write2_inferred__0/i__carry__2\ : label is "{SYNTH-8 {cell *THIS*}}";
  attribute SOFT_HLUTNM of \led_out[0]_INST_0\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \led_out[1]_INST_0_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \led_out[2]_INST_0\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \led_out[2]_INST_0_i_1\ : label is "soft_lutpair3";
  attribute METHODOLOGY_DRC_VIOS of mem_reg_r1_0_63_0_2 : label is "";
  attribute RTL_RAM_BITS : integer;
  attribute RTL_RAM_BITS of mem_reg_r1_0_63_0_2 : label is 2048;
  attribute RTL_RAM_NAME : string;
  attribute RTL_RAM_NAME of mem_reg_r1_0_63_0_2 : label is "U0/ringbuf_ip_v1_0_S_AXI_inst/u_ringbuf_core/mem_reg_r1_0_63_0_2";
  attribute RTL_RAM_TYPE : string;
  attribute RTL_RAM_TYPE of mem_reg_r1_0_63_0_2 : label is "RAM_SDP";
  attribute ram_addr_begin : integer;
  attribute ram_addr_begin of mem_reg_r1_0_63_0_2 : label is 0;
  attribute ram_addr_end : integer;
  attribute ram_addr_end of mem_reg_r1_0_63_0_2 : label is 63;
  attribute ram_offset : integer;
  attribute ram_offset of mem_reg_r1_0_63_0_2 : label is 0;
  attribute ram_slice_begin : integer;
  attribute ram_slice_begin of mem_reg_r1_0_63_0_2 : label is 0;
  attribute ram_slice_end : integer;
  attribute ram_slice_end of mem_reg_r1_0_63_0_2 : label is 2;
  attribute METHODOLOGY_DRC_VIOS of mem_reg_r1_0_63_3_5 : label is "";
  attribute RTL_RAM_BITS of mem_reg_r1_0_63_3_5 : label is 2048;
  attribute RTL_RAM_NAME of mem_reg_r1_0_63_3_5 : label is "U0/ringbuf_ip_v1_0_S_AXI_inst/u_ringbuf_core/mem_reg_r1_0_63_3_5";
  attribute RTL_RAM_TYPE of mem_reg_r1_0_63_3_5 : label is "RAM_SDP";
  attribute ram_addr_begin of mem_reg_r1_0_63_3_5 : label is 0;
  attribute ram_addr_end of mem_reg_r1_0_63_3_5 : label is 63;
  attribute ram_offset of mem_reg_r1_0_63_3_5 : label is 0;
  attribute ram_slice_begin of mem_reg_r1_0_63_3_5 : label is 3;
  attribute ram_slice_end of mem_reg_r1_0_63_3_5 : label is 5;
  attribute METHODOLOGY_DRC_VIOS of mem_reg_r1_128_191_0_2 : label is "";
  attribute RTL_RAM_BITS of mem_reg_r1_128_191_0_2 : label is 2048;
  attribute RTL_RAM_NAME of mem_reg_r1_128_191_0_2 : label is "U0/ringbuf_ip_v1_0_S_AXI_inst/u_ringbuf_core/mem_reg_r1_128_191_0_2";
  attribute RTL_RAM_TYPE of mem_reg_r1_128_191_0_2 : label is "RAM_SDP";
  attribute ram_addr_begin of mem_reg_r1_128_191_0_2 : label is 128;
  attribute ram_addr_end of mem_reg_r1_128_191_0_2 : label is 191;
  attribute ram_offset of mem_reg_r1_128_191_0_2 : label is 0;
  attribute ram_slice_begin of mem_reg_r1_128_191_0_2 : label is 0;
  attribute ram_slice_end of mem_reg_r1_128_191_0_2 : label is 2;
  attribute METHODOLOGY_DRC_VIOS of mem_reg_r1_128_191_3_5 : label is "";
  attribute RTL_RAM_BITS of mem_reg_r1_128_191_3_5 : label is 2048;
  attribute RTL_RAM_NAME of mem_reg_r1_128_191_3_5 : label is "U0/ringbuf_ip_v1_0_S_AXI_inst/u_ringbuf_core/mem_reg_r1_128_191_3_5";
  attribute RTL_RAM_TYPE of mem_reg_r1_128_191_3_5 : label is "RAM_SDP";
  attribute ram_addr_begin of mem_reg_r1_128_191_3_5 : label is 128;
  attribute ram_addr_end of mem_reg_r1_128_191_3_5 : label is 191;
  attribute ram_offset of mem_reg_r1_128_191_3_5 : label is 0;
  attribute ram_slice_begin of mem_reg_r1_128_191_3_5 : label is 3;
  attribute ram_slice_end of mem_reg_r1_128_191_3_5 : label is 5;
  attribute METHODOLOGY_DRC_VIOS of mem_reg_r1_192_255_0_2 : label is "";
  attribute RTL_RAM_BITS of mem_reg_r1_192_255_0_2 : label is 2048;
  attribute RTL_RAM_NAME of mem_reg_r1_192_255_0_2 : label is "U0/ringbuf_ip_v1_0_S_AXI_inst/u_ringbuf_core/mem_reg_r1_192_255_0_2";
  attribute RTL_RAM_TYPE of mem_reg_r1_192_255_0_2 : label is "RAM_SDP";
  attribute ram_addr_begin of mem_reg_r1_192_255_0_2 : label is 192;
  attribute ram_addr_end of mem_reg_r1_192_255_0_2 : label is 255;
  attribute ram_offset of mem_reg_r1_192_255_0_2 : label is 0;
  attribute ram_slice_begin of mem_reg_r1_192_255_0_2 : label is 0;
  attribute ram_slice_end of mem_reg_r1_192_255_0_2 : label is 2;
  attribute METHODOLOGY_DRC_VIOS of mem_reg_r1_192_255_3_5 : label is "";
  attribute RTL_RAM_BITS of mem_reg_r1_192_255_3_5 : label is 2048;
  attribute RTL_RAM_NAME of mem_reg_r1_192_255_3_5 : label is "U0/ringbuf_ip_v1_0_S_AXI_inst/u_ringbuf_core/mem_reg_r1_192_255_3_5";
  attribute RTL_RAM_TYPE of mem_reg_r1_192_255_3_5 : label is "RAM_SDP";
  attribute ram_addr_begin of mem_reg_r1_192_255_3_5 : label is 192;
  attribute ram_addr_end of mem_reg_r1_192_255_3_5 : label is 255;
  attribute ram_offset of mem_reg_r1_192_255_3_5 : label is 0;
  attribute ram_slice_begin of mem_reg_r1_192_255_3_5 : label is 3;
  attribute ram_slice_end of mem_reg_r1_192_255_3_5 : label is 5;
  attribute METHODOLOGY_DRC_VIOS of mem_reg_r1_64_127_0_2 : label is "";
  attribute RTL_RAM_BITS of mem_reg_r1_64_127_0_2 : label is 2048;
  attribute RTL_RAM_NAME of mem_reg_r1_64_127_0_2 : label is "U0/ringbuf_ip_v1_0_S_AXI_inst/u_ringbuf_core/mem_reg_r1_64_127_0_2";
  attribute RTL_RAM_TYPE of mem_reg_r1_64_127_0_2 : label is "RAM_SDP";
  attribute ram_addr_begin of mem_reg_r1_64_127_0_2 : label is 64;
  attribute ram_addr_end of mem_reg_r1_64_127_0_2 : label is 127;
  attribute ram_offset of mem_reg_r1_64_127_0_2 : label is 0;
  attribute ram_slice_begin of mem_reg_r1_64_127_0_2 : label is 0;
  attribute ram_slice_end of mem_reg_r1_64_127_0_2 : label is 2;
  attribute METHODOLOGY_DRC_VIOS of mem_reg_r1_64_127_3_5 : label is "";
  attribute RTL_RAM_BITS of mem_reg_r1_64_127_3_5 : label is 2048;
  attribute RTL_RAM_NAME of mem_reg_r1_64_127_3_5 : label is "U0/ringbuf_ip_v1_0_S_AXI_inst/u_ringbuf_core/mem_reg_r1_64_127_3_5";
  attribute RTL_RAM_TYPE of mem_reg_r1_64_127_3_5 : label is "RAM_SDP";
  attribute ram_addr_begin of mem_reg_r1_64_127_3_5 : label is 64;
  attribute ram_addr_end of mem_reg_r1_64_127_3_5 : label is 127;
  attribute ram_offset of mem_reg_r1_64_127_3_5 : label is 0;
  attribute ram_slice_begin of mem_reg_r1_64_127_3_5 : label is 3;
  attribute ram_slice_end of mem_reg_r1_64_127_3_5 : label is 5;
  attribute METHODOLOGY_DRC_VIOS of mem_reg_r2_0_63_0_2 : label is "";
  attribute RTL_RAM_BITS of mem_reg_r2_0_63_0_2 : label is 2048;
  attribute RTL_RAM_NAME of mem_reg_r2_0_63_0_2 : label is "U0/ringbuf_ip_v1_0_S_AXI_inst/u_ringbuf_core/mem_reg_r2_0_63_0_2";
  attribute RTL_RAM_TYPE of mem_reg_r2_0_63_0_2 : label is "RAM_SDP";
  attribute ram_addr_begin of mem_reg_r2_0_63_0_2 : label is 0;
  attribute ram_addr_end of mem_reg_r2_0_63_0_2 : label is 63;
  attribute ram_offset of mem_reg_r2_0_63_0_2 : label is 0;
  attribute ram_slice_begin of mem_reg_r2_0_63_0_2 : label is 0;
  attribute ram_slice_end of mem_reg_r2_0_63_0_2 : label is 2;
  attribute METHODOLOGY_DRC_VIOS of mem_reg_r2_0_63_3_5 : label is "";
  attribute RTL_RAM_BITS of mem_reg_r2_0_63_3_5 : label is 2048;
  attribute RTL_RAM_NAME of mem_reg_r2_0_63_3_5 : label is "U0/ringbuf_ip_v1_0_S_AXI_inst/u_ringbuf_core/mem_reg_r2_0_63_3_5";
  attribute RTL_RAM_TYPE of mem_reg_r2_0_63_3_5 : label is "RAM_SDP";
  attribute ram_addr_begin of mem_reg_r2_0_63_3_5 : label is 0;
  attribute ram_addr_end of mem_reg_r2_0_63_3_5 : label is 63;
  attribute ram_offset of mem_reg_r2_0_63_3_5 : label is 0;
  attribute ram_slice_begin of mem_reg_r2_0_63_3_5 : label is 3;
  attribute ram_slice_end of mem_reg_r2_0_63_3_5 : label is 5;
  attribute METHODOLOGY_DRC_VIOS of mem_reg_r2_128_191_0_2 : label is "";
  attribute RTL_RAM_BITS of mem_reg_r2_128_191_0_2 : label is 2048;
  attribute RTL_RAM_NAME of mem_reg_r2_128_191_0_2 : label is "U0/ringbuf_ip_v1_0_S_AXI_inst/u_ringbuf_core/mem_reg_r2_128_191_0_2";
  attribute RTL_RAM_TYPE of mem_reg_r2_128_191_0_2 : label is "RAM_SDP";
  attribute ram_addr_begin of mem_reg_r2_128_191_0_2 : label is 128;
  attribute ram_addr_end of mem_reg_r2_128_191_0_2 : label is 191;
  attribute ram_offset of mem_reg_r2_128_191_0_2 : label is 0;
  attribute ram_slice_begin of mem_reg_r2_128_191_0_2 : label is 0;
  attribute ram_slice_end of mem_reg_r2_128_191_0_2 : label is 2;
  attribute METHODOLOGY_DRC_VIOS of mem_reg_r2_128_191_3_5 : label is "";
  attribute RTL_RAM_BITS of mem_reg_r2_128_191_3_5 : label is 2048;
  attribute RTL_RAM_NAME of mem_reg_r2_128_191_3_5 : label is "U0/ringbuf_ip_v1_0_S_AXI_inst/u_ringbuf_core/mem_reg_r2_128_191_3_5";
  attribute RTL_RAM_TYPE of mem_reg_r2_128_191_3_5 : label is "RAM_SDP";
  attribute ram_addr_begin of mem_reg_r2_128_191_3_5 : label is 128;
  attribute ram_addr_end of mem_reg_r2_128_191_3_5 : label is 191;
  attribute ram_offset of mem_reg_r2_128_191_3_5 : label is 0;
  attribute ram_slice_begin of mem_reg_r2_128_191_3_5 : label is 3;
  attribute ram_slice_end of mem_reg_r2_128_191_3_5 : label is 5;
  attribute METHODOLOGY_DRC_VIOS of mem_reg_r2_192_255_0_2 : label is "";
  attribute RTL_RAM_BITS of mem_reg_r2_192_255_0_2 : label is 2048;
  attribute RTL_RAM_NAME of mem_reg_r2_192_255_0_2 : label is "U0/ringbuf_ip_v1_0_S_AXI_inst/u_ringbuf_core/mem_reg_r2_192_255_0_2";
  attribute RTL_RAM_TYPE of mem_reg_r2_192_255_0_2 : label is "RAM_SDP";
  attribute ram_addr_begin of mem_reg_r2_192_255_0_2 : label is 192;
  attribute ram_addr_end of mem_reg_r2_192_255_0_2 : label is 255;
  attribute ram_offset of mem_reg_r2_192_255_0_2 : label is 0;
  attribute ram_slice_begin of mem_reg_r2_192_255_0_2 : label is 0;
  attribute ram_slice_end of mem_reg_r2_192_255_0_2 : label is 2;
  attribute METHODOLOGY_DRC_VIOS of mem_reg_r2_192_255_3_5 : label is "";
  attribute RTL_RAM_BITS of mem_reg_r2_192_255_3_5 : label is 2048;
  attribute RTL_RAM_NAME of mem_reg_r2_192_255_3_5 : label is "U0/ringbuf_ip_v1_0_S_AXI_inst/u_ringbuf_core/mem_reg_r2_192_255_3_5";
  attribute RTL_RAM_TYPE of mem_reg_r2_192_255_3_5 : label is "RAM_SDP";
  attribute ram_addr_begin of mem_reg_r2_192_255_3_5 : label is 192;
  attribute ram_addr_end of mem_reg_r2_192_255_3_5 : label is 255;
  attribute ram_offset of mem_reg_r2_192_255_3_5 : label is 0;
  attribute ram_slice_begin of mem_reg_r2_192_255_3_5 : label is 3;
  attribute ram_slice_end of mem_reg_r2_192_255_3_5 : label is 5;
  attribute METHODOLOGY_DRC_VIOS of mem_reg_r2_64_127_0_2 : label is "";
  attribute RTL_RAM_BITS of mem_reg_r2_64_127_0_2 : label is 2048;
  attribute RTL_RAM_NAME of mem_reg_r2_64_127_0_2 : label is "U0/ringbuf_ip_v1_0_S_AXI_inst/u_ringbuf_core/mem_reg_r2_64_127_0_2";
  attribute RTL_RAM_TYPE of mem_reg_r2_64_127_0_2 : label is "RAM_SDP";
  attribute ram_addr_begin of mem_reg_r2_64_127_0_2 : label is 64;
  attribute ram_addr_end of mem_reg_r2_64_127_0_2 : label is 127;
  attribute ram_offset of mem_reg_r2_64_127_0_2 : label is 0;
  attribute ram_slice_begin of mem_reg_r2_64_127_0_2 : label is 0;
  attribute ram_slice_end of mem_reg_r2_64_127_0_2 : label is 2;
  attribute METHODOLOGY_DRC_VIOS of mem_reg_r2_64_127_3_5 : label is "";
  attribute RTL_RAM_BITS of mem_reg_r2_64_127_3_5 : label is 2048;
  attribute RTL_RAM_NAME of mem_reg_r2_64_127_3_5 : label is "U0/ringbuf_ip_v1_0_S_AXI_inst/u_ringbuf_core/mem_reg_r2_64_127_3_5";
  attribute RTL_RAM_TYPE of mem_reg_r2_64_127_3_5 : label is "RAM_SDP";
  attribute ram_addr_begin of mem_reg_r2_64_127_3_5 : label is 64;
  attribute ram_addr_end of mem_reg_r2_64_127_3_5 : label is 127;
  attribute ram_offset of mem_reg_r2_64_127_3_5 : label is 0;
  attribute ram_slice_begin of mem_reg_r2_64_127_3_5 : label is 3;
  attribute ram_slice_end of mem_reg_r2_64_127_3_5 : label is 5;
  attribute ADDER_THRESHOLD of minusOp_carry : label is 35;
  attribute METHODOLOGY_DRC_VIOS of minusOp_carry : label is "{SYNTH-8 {cell *THIS*}}";
  attribute ADDER_THRESHOLD of \minusOp_carry__0\ : label is 35;
  attribute METHODOLOGY_DRC_VIOS of \minusOp_carry__0\ : label is "{SYNTH-8 {cell *THIS*}}";
  attribute ADDER_THRESHOLD of \minusOp_carry__1\ : label is 35;
  attribute METHODOLOGY_DRC_VIOS of \minusOp_carry__1\ : label is "{SYNTH-8 {cell *THIS*}}";
  attribute ADDER_THRESHOLD of \minusOp_carry__2\ : label is 35;
  attribute METHODOLOGY_DRC_VIOS of \minusOp_carry__2\ : label is "{SYNTH-8 {cell *THIS*}}";
  attribute ADDER_THRESHOLD of \minusOp_carry__3\ : label is 35;
  attribute METHODOLOGY_DRC_VIOS of \minusOp_carry__3\ : label is "{SYNTH-8 {cell *THIS*}}";
  attribute ADDER_THRESHOLD of \minusOp_carry__4\ : label is 35;
  attribute METHODOLOGY_DRC_VIOS of \minusOp_carry__4\ : label is "{SYNTH-8 {cell *THIS*}}";
  attribute ADDER_THRESHOLD of \minusOp_carry__5\ : label is 35;
  attribute METHODOLOGY_DRC_VIOS of \minusOp_carry__5\ : label is "{SYNTH-8 {cell *THIS*}}";
  attribute ADDER_THRESHOLD of \minusOp_carry__6\ : label is 35;
  attribute METHODOLOGY_DRC_VIOS of \minusOp_carry__6\ : label is "{SYNTH-8 {cell *THIS*}}";
  attribute SOFT_HLUTNM of overflow_reg_i_1 : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of overflow_reg_i_5 : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \ovf_cnt_reg[0]_i_4\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \ovf_cnt_reg[10]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \ovf_cnt_reg[11]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \ovf_cnt_reg[12]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \ovf_cnt_reg[13]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \ovf_cnt_reg[14]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \ovf_cnt_reg[1]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \ovf_cnt_reg[2]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \ovf_cnt_reg[3]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \ovf_cnt_reg[4]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \ovf_cnt_reg[5]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \ovf_cnt_reg[6]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \ovf_cnt_reg[7]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \ovf_cnt_reg[8]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \ovf_cnt_reg[9]_i_1\ : label is "soft_lutpair12";
  attribute ADDER_THRESHOLD of plusOp_carry : label is 35;
  attribute METHODOLOGY_DRC_VIOS of plusOp_carry : label is "{SYNTH-8 {cell *THIS*}}";
  attribute ADDER_THRESHOLD of \plusOp_carry__0\ : label is 35;
  attribute METHODOLOGY_DRC_VIOS of \plusOp_carry__0\ : label is "{SYNTH-8 {cell *THIS*}}";
  attribute ADDER_THRESHOLD of \plusOp_carry__1\ : label is 35;
  attribute METHODOLOGY_DRC_VIOS of \plusOp_carry__1\ : label is "{SYNTH-8 {cell *THIS*}}";
  attribute ADDER_THRESHOLD of \plusOp_carry__2\ : label is 35;
  attribute METHODOLOGY_DRC_VIOS of \plusOp_carry__2\ : label is "{SYNTH-8 {cell *THIS*}}";
  attribute SOFT_HLUTNM of \rd_ptr_reg[0]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \rd_ptr_reg[1]_i_1\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \rd_ptr_reg[2]_i_1\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \rd_ptr_reg[3]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \rd_ptr_reg[4]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \rd_ptr_reg[6]_i_1\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \rd_ptr_reg[7]_i_2\ : label is "soft_lutpair20";
  attribute ASYNC_REG_boolean : boolean;
  attribute ASYNC_REG_boolean of \sw_sync1_reg[0]\ : label is std.standard.true;
  attribute KEEP : string;
  attribute KEEP of \sw_sync1_reg[0]\ : label is "yes";
  attribute ASYNC_REG_boolean of \sw_sync1_reg[1]\ : label is std.standard.true;
  attribute KEEP of \sw_sync1_reg[1]\ : label is "yes";
  attribute ASYNC_REG_boolean of \sw_sync1_reg[2]\ : label is std.standard.true;
  attribute KEEP of \sw_sync1_reg[2]\ : label is "yes";
  attribute ASYNC_REG_boolean of \sw_sync1_reg[3]\ : label is std.standard.true;
  attribute KEEP of \sw_sync1_reg[3]\ : label is "yes";
  attribute ASYNC_REG_boolean of \sw_sync2_reg[0]\ : label is std.standard.true;
  attribute KEEP of \sw_sync2_reg[0]\ : label is "yes";
  attribute ASYNC_REG_boolean of \sw_sync2_reg[1]\ : label is std.standard.true;
  attribute KEEP of \sw_sync2_reg[1]\ : label is "yes";
  attribute ASYNC_REG_boolean of \sw_sync2_reg[2]\ : label is std.standard.true;
  attribute KEEP of \sw_sync2_reg[2]\ : label is "yes";
  attribute ASYNC_REG_boolean of \sw_sync2_reg[3]\ : label is std.standard.true;
  attribute KEEP of \sw_sync2_reg[3]\ : label is "yes";
  attribute ADDER_THRESHOLD of \tick_cnt_reg[0]_i_2\ : label is 11;
  attribute METHODOLOGY_DRC_VIOS of \tick_cnt_reg[0]_i_2\ : label is "{SYNTH-8 {cell *THIS*}}";
  attribute ADDER_THRESHOLD of \tick_cnt_reg[12]_i_1\ : label is 11;
  attribute METHODOLOGY_DRC_VIOS of \tick_cnt_reg[12]_i_1\ : label is "{SYNTH-8 {cell *THIS*}}";
  attribute ADDER_THRESHOLD of \tick_cnt_reg[16]_i_1\ : label is 11;
  attribute METHODOLOGY_DRC_VIOS of \tick_cnt_reg[16]_i_1\ : label is "{SYNTH-8 {cell *THIS*}}";
  attribute ADDER_THRESHOLD of \tick_cnt_reg[20]_i_1\ : label is 11;
  attribute METHODOLOGY_DRC_VIOS of \tick_cnt_reg[20]_i_1\ : label is "{SYNTH-8 {cell *THIS*}}";
  attribute ADDER_THRESHOLD of \tick_cnt_reg[24]_i_1\ : label is 11;
  attribute METHODOLOGY_DRC_VIOS of \tick_cnt_reg[24]_i_1\ : label is "{SYNTH-8 {cell *THIS*}}";
  attribute ADDER_THRESHOLD of \tick_cnt_reg[28]_i_1\ : label is 11;
  attribute METHODOLOGY_DRC_VIOS of \tick_cnt_reg[28]_i_1\ : label is "{SYNTH-8 {cell *THIS*}}";
  attribute ADDER_THRESHOLD of \tick_cnt_reg[4]_i_1\ : label is 11;
  attribute METHODOLOGY_DRC_VIOS of \tick_cnt_reg[4]_i_1\ : label is "{SYNTH-8 {cell *THIS*}}";
  attribute ADDER_THRESHOLD of \tick_cnt_reg[8]_i_1\ : label is 11;
  attribute METHODOLOGY_DRC_VIOS of \tick_cnt_reg[8]_i_1\ : label is "{SYNTH-8 {cell *THIS*}}";
  attribute ADDER_THRESHOLD of \total_samples_reg_reg[0]_i_1\ : label is 11;
  attribute METHODOLOGY_DRC_VIOS of \total_samples_reg_reg[0]_i_1\ : label is "{SYNTH-8 {cell *THIS*}}";
  attribute ADDER_THRESHOLD of \total_samples_reg_reg[12]_i_1\ : label is 11;
  attribute METHODOLOGY_DRC_VIOS of \total_samples_reg_reg[12]_i_1\ : label is "{SYNTH-8 {cell *THIS*}}";
  attribute ADDER_THRESHOLD of \total_samples_reg_reg[16]_i_1\ : label is 11;
  attribute METHODOLOGY_DRC_VIOS of \total_samples_reg_reg[16]_i_1\ : label is "{SYNTH-8 {cell *THIS*}}";
  attribute ADDER_THRESHOLD of \total_samples_reg_reg[20]_i_1\ : label is 11;
  attribute METHODOLOGY_DRC_VIOS of \total_samples_reg_reg[20]_i_1\ : label is "{SYNTH-8 {cell *THIS*}}";
  attribute ADDER_THRESHOLD of \total_samples_reg_reg[24]_i_1\ : label is 11;
  attribute METHODOLOGY_DRC_VIOS of \total_samples_reg_reg[24]_i_1\ : label is "{SYNTH-8 {cell *THIS*}}";
  attribute ADDER_THRESHOLD of \total_samples_reg_reg[28]_i_1\ : label is 11;
  attribute METHODOLOGY_DRC_VIOS of \total_samples_reg_reg[28]_i_1\ : label is "{SYNTH-8 {cell *THIS*}}";
  attribute ADDER_THRESHOLD of \total_samples_reg_reg[4]_i_1\ : label is 11;
  attribute METHODOLOGY_DRC_VIOS of \total_samples_reg_reg[4]_i_1\ : label is "{SYNTH-8 {cell *THIS*}}";
  attribute ADDER_THRESHOLD of \total_samples_reg_reg[8]_i_1\ : label is 11;
  attribute METHODOLOGY_DRC_VIOS of \total_samples_reg_reg[8]_i_1\ : label is "{SYNTH-8 {cell *THIS*}}";
  attribute SOFT_HLUTNM of \wr_ptr_reg[0]_i_1\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \wr_ptr_reg[1]_i_1\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \wr_ptr_reg[2]_i_1\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \wr_ptr_reg[3]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \wr_ptr_reg[4]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \wr_ptr_reg[6]_i_1\ : label is "soft_lutpair15";
begin
  E(0) <= \^e\(0);
  SR(0) <= \^sr\(0);
  led_out(3 downto 0) <= \^led_out\(3 downto 0);
axi_awready_i_1: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => s_axi_aresetn,
      O => \^sr\(0)
    );
\axi_rdata[0]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => count_reg_reg(0),
      I1 => \led_out[1]_INST_0_i_1_n_0\,
      I2 => p_0_in_0(1),
      I3 => \axi_rdata_reg[31]\(0),
      I4 => p_0_in_0(0),
      I5 => p_4_in(0),
      O => \axi_rdata[0]_i_2_n_0\
    );
\axi_rdata[0]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B888B888B8BBB888"
    )
        port map (
      I0 => \axi_rdata[0]_i_4_n_0\,
      I1 => p_0_in_0(1),
      I2 => Q(0),
      I3 => p_0_in_0(0),
      I4 => pop_data0(0),
      I5 => \led_out[1]_INST_0_i_1_n_0\,
      O => \axi_rdata[0]_i_3_n_0\
    );
\axi_rdata[0]_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => total_samples_reg_reg(0),
      I1 => p_0_in_0(0),
      I2 => peek_data(0),
      O => \axi_rdata[0]_i_4_n_0\
    );
\axi_rdata[0]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => mem_reg_r1_192_255_0_2_n_0,
      I1 => mem_reg_r1_128_191_0_2_n_0,
      I2 => rd_ptr_reg_reg(7),
      I3 => mem_reg_r1_64_127_0_2_n_0,
      I4 => rd_ptr_reg_reg(6),
      I5 => mem_reg_r1_0_63_0_2_n_0,
      O => pop_data0(0)
    );
\axi_rdata[0]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => mem_reg_r2_192_255_0_2_n_0,
      I1 => mem_reg_r2_128_191_0_2_n_0,
      I2 => Q(7),
      I3 => mem_reg_r2_64_127_0_2_n_0,
      I4 => Q(6),
      I5 => mem_reg_r2_0_63_0_2_n_0,
      O => peek_data(0)
    );
\axi_rdata[10]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E200FFFFE2000000"
    )
        port map (
      I0 => Q(2),
      I1 => p_0_in_0(0),
      I2 => total_samples_reg_reg(10),
      I3 => p_0_in_0(1),
      I4 => p_0_in_0(2),
      I5 => \axi_rdata[10]_i_2_n_0\,
      O => D(10)
    );
\axi_rdata[10]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"3808"
    )
        port map (
      I0 => wr_ptr_reg_reg(2),
      I1 => p_0_in_0(1),
      I2 => p_0_in_0(0),
      I3 => \axi_rdata_reg[31]\(10),
      O => \axi_rdata[10]_i_2_n_0\
    );
\axi_rdata[11]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E200FFFFE2000000"
    )
        port map (
      I0 => Q(3),
      I1 => p_0_in_0(0),
      I2 => total_samples_reg_reg(11),
      I3 => p_0_in_0(1),
      I4 => p_0_in_0(2),
      I5 => \axi_rdata[11]_i_2_n_0\,
      O => D(11)
    );
\axi_rdata[11]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"3808"
    )
        port map (
      I0 => wr_ptr_reg_reg(3),
      I1 => p_0_in_0(1),
      I2 => p_0_in_0(0),
      I3 => \axi_rdata_reg[31]\(11),
      O => \axi_rdata[11]_i_2_n_0\
    );
\axi_rdata[12]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E200FFFFE2000000"
    )
        port map (
      I0 => Q(4),
      I1 => p_0_in_0(0),
      I2 => total_samples_reg_reg(12),
      I3 => p_0_in_0(1),
      I4 => p_0_in_0(2),
      I5 => \axi_rdata[12]_i_2_n_0\,
      O => D(12)
    );
\axi_rdata[12]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"3808"
    )
        port map (
      I0 => wr_ptr_reg_reg(4),
      I1 => p_0_in_0(1),
      I2 => p_0_in_0(0),
      I3 => \axi_rdata_reg[31]\(12),
      O => \axi_rdata[12]_i_2_n_0\
    );
\axi_rdata[13]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E200FFFFE2000000"
    )
        port map (
      I0 => Q(5),
      I1 => p_0_in_0(0),
      I2 => total_samples_reg_reg(13),
      I3 => p_0_in_0(1),
      I4 => p_0_in_0(2),
      I5 => \axi_rdata[13]_i_2_n_0\,
      O => D(13)
    );
\axi_rdata[13]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"3808"
    )
        port map (
      I0 => wr_ptr_reg_reg(5),
      I1 => p_0_in_0(1),
      I2 => p_0_in_0(0),
      I3 => \axi_rdata_reg[31]\(13),
      O => \axi_rdata[13]_i_2_n_0\
    );
\axi_rdata[14]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E200FFFFE2000000"
    )
        port map (
      I0 => Q(6),
      I1 => p_0_in_0(0),
      I2 => total_samples_reg_reg(14),
      I3 => p_0_in_0(1),
      I4 => p_0_in_0(2),
      I5 => \axi_rdata[14]_i_2_n_0\,
      O => D(14)
    );
\axi_rdata[14]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"3808"
    )
        port map (
      I0 => wr_ptr_reg_reg(6),
      I1 => p_0_in_0(1),
      I2 => p_0_in_0(0),
      I3 => \axi_rdata_reg[31]\(14),
      O => \axi_rdata[14]_i_2_n_0\
    );
\axi_rdata[15]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E200FFFFE2000000"
    )
        port map (
      I0 => Q(7),
      I1 => p_0_in_0(0),
      I2 => total_samples_reg_reg(15),
      I3 => p_0_in_0(1),
      I4 => p_0_in_0(2),
      I5 => \axi_rdata[15]_i_2_n_0\,
      O => D(15)
    );
\axi_rdata[15]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"3808"
    )
        port map (
      I0 => wr_ptr_reg_reg(7),
      I1 => p_0_in_0(1),
      I2 => p_0_in_0(0),
      I3 => \axi_rdata_reg[31]\(15),
      O => \axi_rdata[15]_i_2_n_0\
    );
\axi_rdata[16]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80FF8000"
    )
        port map (
      I0 => p_0_in_0(1),
      I1 => total_samples_reg_reg(16),
      I2 => p_0_in_0(0),
      I3 => p_0_in_0(2),
      I4 => \axi_rdata[16]_i_2_n_0\,
      O => D(16)
    );
\axi_rdata[16]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AFC0A0C0"
    )
        port map (
      I0 => ovf_cnt_reg(0),
      I1 => rd_ptr_reg_reg(0),
      I2 => p_0_in_0(1),
      I3 => p_0_in_0(0),
      I4 => \axi_rdata_reg[31]\(16),
      O => \axi_rdata[16]_i_2_n_0\
    );
\axi_rdata[17]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80FF8000"
    )
        port map (
      I0 => p_0_in_0(1),
      I1 => total_samples_reg_reg(17),
      I2 => p_0_in_0(0),
      I3 => p_0_in_0(2),
      I4 => \axi_rdata[17]_i_2_n_0\,
      O => D(17)
    );
\axi_rdata[17]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AFC0A0C0"
    )
        port map (
      I0 => ovf_cnt_reg(1),
      I1 => rd_ptr_reg_reg(1),
      I2 => p_0_in_0(1),
      I3 => p_0_in_0(0),
      I4 => \axi_rdata_reg[31]\(17),
      O => \axi_rdata[17]_i_2_n_0\
    );
\axi_rdata[18]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80FF8000"
    )
        port map (
      I0 => p_0_in_0(1),
      I1 => total_samples_reg_reg(18),
      I2 => p_0_in_0(0),
      I3 => p_0_in_0(2),
      I4 => \axi_rdata[18]_i_2_n_0\,
      O => D(18)
    );
\axi_rdata[18]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AFC0A0C0"
    )
        port map (
      I0 => ovf_cnt_reg(2),
      I1 => rd_ptr_reg_reg(2),
      I2 => p_0_in_0(1),
      I3 => p_0_in_0(0),
      I4 => \axi_rdata_reg[31]\(18),
      O => \axi_rdata[18]_i_2_n_0\
    );
\axi_rdata[19]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80FF8000"
    )
        port map (
      I0 => p_0_in_0(1),
      I1 => total_samples_reg_reg(19),
      I2 => p_0_in_0(0),
      I3 => p_0_in_0(2),
      I4 => \axi_rdata[19]_i_2_n_0\,
      O => D(19)
    );
\axi_rdata[19]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AFC0A0C0"
    )
        port map (
      I0 => ovf_cnt_reg(3),
      I1 => rd_ptr_reg_reg(3),
      I2 => p_0_in_0(1),
      I3 => p_0_in_0(0),
      I4 => \axi_rdata_reg[31]\(19),
      O => \axi_rdata[19]_i_2_n_0\
    );
\axi_rdata[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FF40FFFFFF400000"
    )
        port map (
      I0 => p_0_in_0(1),
      I1 => p_0_in_0(0),
      I2 => Q(1),
      I3 => \axi_rdata[1]_i_2_n_0\,
      I4 => p_0_in_0(2),
      I5 => \axi_rdata[1]_i_3_n_0\,
      O => D(1)
    );
\axi_rdata[1]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F000F4F4F0000404"
    )
        port map (
      I0 => \led_out[1]_INST_0_i_1_n_0\,
      I1 => pop_data0(1),
      I2 => p_0_in_0(1),
      I3 => total_samples_reg_reg(1),
      I4 => p_0_in_0(0),
      I5 => peek_data(1),
      O => \axi_rdata[1]_i_2_n_0\
    );
\axi_rdata[1]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AF30A030"
    )
        port map (
      I0 => count_reg_reg(1),
      I1 => \led_out[2]_INST_0_i_1_n_0\,
      I2 => p_0_in_0(1),
      I3 => p_0_in_0(0),
      I4 => \axi_rdata_reg[31]\(1),
      O => \axi_rdata[1]_i_3_n_0\
    );
\axi_rdata[1]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => mem_reg_r1_192_255_0_2_n_1,
      I1 => mem_reg_r1_128_191_0_2_n_1,
      I2 => rd_ptr_reg_reg(7),
      I3 => mem_reg_r1_64_127_0_2_n_1,
      I4 => rd_ptr_reg_reg(6),
      I5 => mem_reg_r1_0_63_0_2_n_1,
      O => pop_data0(1)
    );
\axi_rdata[1]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => mem_reg_r2_192_255_0_2_n_1,
      I1 => mem_reg_r2_128_191_0_2_n_1,
      I2 => Q(7),
      I3 => mem_reg_r2_64_127_0_2_n_1,
      I4 => Q(6),
      I5 => mem_reg_r2_0_63_0_2_n_1,
      O => peek_data(1)
    );
\axi_rdata[20]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80FF8000"
    )
        port map (
      I0 => p_0_in_0(1),
      I1 => total_samples_reg_reg(20),
      I2 => p_0_in_0(0),
      I3 => p_0_in_0(2),
      I4 => \axi_rdata[20]_i_2_n_0\,
      O => D(20)
    );
\axi_rdata[20]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AFC0A0C0"
    )
        port map (
      I0 => ovf_cnt_reg(4),
      I1 => rd_ptr_reg_reg(4),
      I2 => p_0_in_0(1),
      I3 => p_0_in_0(0),
      I4 => \axi_rdata_reg[31]\(20),
      O => \axi_rdata[20]_i_2_n_0\
    );
\axi_rdata[21]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80FF8000"
    )
        port map (
      I0 => p_0_in_0(1),
      I1 => total_samples_reg_reg(21),
      I2 => p_0_in_0(0),
      I3 => p_0_in_0(2),
      I4 => \axi_rdata[21]_i_2_n_0\,
      O => D(21)
    );
\axi_rdata[21]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AFC0A0C0"
    )
        port map (
      I0 => ovf_cnt_reg(5),
      I1 => rd_ptr_reg_reg(5),
      I2 => p_0_in_0(1),
      I3 => p_0_in_0(0),
      I4 => \axi_rdata_reg[31]\(21),
      O => \axi_rdata[21]_i_2_n_0\
    );
\axi_rdata[22]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80FF8000"
    )
        port map (
      I0 => p_0_in_0(1),
      I1 => total_samples_reg_reg(22),
      I2 => p_0_in_0(0),
      I3 => p_0_in_0(2),
      I4 => \axi_rdata[22]_i_2_n_0\,
      O => D(22)
    );
\axi_rdata[22]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AFC0A0C0"
    )
        port map (
      I0 => ovf_cnt_reg(6),
      I1 => rd_ptr_reg_reg(6),
      I2 => p_0_in_0(1),
      I3 => p_0_in_0(0),
      I4 => \axi_rdata_reg[31]\(22),
      O => \axi_rdata[22]_i_2_n_0\
    );
\axi_rdata[23]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80FF8000"
    )
        port map (
      I0 => p_0_in_0(1),
      I1 => total_samples_reg_reg(23),
      I2 => p_0_in_0(0),
      I3 => p_0_in_0(2),
      I4 => \axi_rdata[23]_i_2_n_0\,
      O => D(23)
    );
\axi_rdata[23]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AFC0A0C0"
    )
        port map (
      I0 => ovf_cnt_reg(7),
      I1 => rd_ptr_reg_reg(7),
      I2 => p_0_in_0(1),
      I3 => p_0_in_0(0),
      I4 => \axi_rdata_reg[31]\(23),
      O => \axi_rdata[23]_i_2_n_0\
    );
\axi_rdata[24]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80FF8000"
    )
        port map (
      I0 => p_0_in_0(1),
      I1 => total_samples_reg_reg(24),
      I2 => p_0_in_0(0),
      I3 => p_0_in_0(2),
      I4 => \axi_rdata[24]_i_2_n_0\,
      O => D(24)
    );
\axi_rdata[24]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AFC0A0C0"
    )
        port map (
      I0 => ovf_cnt_reg(8),
      I1 => sw_sync2(0),
      I2 => p_0_in_0(1),
      I3 => p_0_in_0(0),
      I4 => \axi_rdata_reg[31]\(24),
      O => \axi_rdata[24]_i_2_n_0\
    );
\axi_rdata[25]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80FF8000"
    )
        port map (
      I0 => p_0_in_0(1),
      I1 => total_samples_reg_reg(25),
      I2 => p_0_in_0(0),
      I3 => p_0_in_0(2),
      I4 => \axi_rdata[25]_i_2_n_0\,
      O => D(25)
    );
\axi_rdata[25]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AFC0A0C0"
    )
        port map (
      I0 => ovf_cnt_reg(9),
      I1 => sw_sync2(1),
      I2 => p_0_in_0(1),
      I3 => p_0_in_0(0),
      I4 => \axi_rdata_reg[31]\(25),
      O => \axi_rdata[25]_i_2_n_0\
    );
\axi_rdata[26]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80FF8000"
    )
        port map (
      I0 => p_0_in_0(1),
      I1 => total_samples_reg_reg(26),
      I2 => p_0_in_0(0),
      I3 => p_0_in_0(2),
      I4 => \axi_rdata[26]_i_2_n_0\,
      O => D(26)
    );
\axi_rdata[26]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AFC0A0C0"
    )
        port map (
      I0 => ovf_cnt_reg(10),
      I1 => sw_sync2(2),
      I2 => p_0_in_0(1),
      I3 => p_0_in_0(0),
      I4 => \axi_rdata_reg[31]\(26),
      O => \axi_rdata[26]_i_2_n_0\
    );
\axi_rdata[27]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80FF8000"
    )
        port map (
      I0 => p_0_in_0(1),
      I1 => total_samples_reg_reg(27),
      I2 => p_0_in_0(0),
      I3 => p_0_in_0(2),
      I4 => \axi_rdata[27]_i_2_n_0\,
      O => D(27)
    );
\axi_rdata[27]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AFC0A0C0"
    )
        port map (
      I0 => ovf_cnt_reg(11),
      I1 => sw_sync2(3),
      I2 => p_0_in_0(1),
      I3 => p_0_in_0(0),
      I4 => \axi_rdata_reg[31]\(27),
      O => \axi_rdata[27]_i_2_n_0\
    );
\axi_rdata[28]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"C0C00000F000A0A0"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(28),
      I1 => total_samples_reg_reg(28),
      I2 => p_0_in_0(0),
      I3 => ovf_cnt_reg(12),
      I4 => p_0_in_0(1),
      I5 => p_0_in_0(2),
      O => D(28)
    );
\axi_rdata[29]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F000AC000000AC00"
    )
        port map (
      I0 => ovf_cnt_reg(13),
      I1 => \axi_rdata_reg[31]\(29),
      I2 => p_0_in_0(1),
      I3 => p_0_in_0(0),
      I4 => p_0_in_0(2),
      I5 => total_samples_reg_reg(29),
      O => D(29)
    );
\axi_rdata[2]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => count_reg_reg(2),
      I1 => \^led_out\(3),
      I2 => p_0_in_0(1),
      I3 => \axi_rdata_reg[31]\(2),
      I4 => p_0_in_0(0),
      I5 => p_4_in(1),
      O => \axi_rdata[2]_i_2_n_0\
    );
\axi_rdata[2]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B888B888B8BBB888"
    )
        port map (
      I0 => \axi_rdata[2]_i_4_n_0\,
      I1 => p_0_in_0(1),
      I2 => Q(2),
      I3 => p_0_in_0(0),
      I4 => pop_data0(2),
      I5 => \led_out[1]_INST_0_i_1_n_0\,
      O => \axi_rdata[2]_i_3_n_0\
    );
\axi_rdata[2]_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => total_samples_reg_reg(2),
      I1 => p_0_in_0(0),
      I2 => peek_data(2),
      O => \axi_rdata[2]_i_4_n_0\
    );
\axi_rdata[2]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => mem_reg_r1_192_255_0_2_n_2,
      I1 => mem_reg_r1_128_191_0_2_n_2,
      I2 => rd_ptr_reg_reg(7),
      I3 => mem_reg_r1_64_127_0_2_n_2,
      I4 => rd_ptr_reg_reg(6),
      I5 => mem_reg_r1_0_63_0_2_n_2,
      O => pop_data0(2)
    );
\axi_rdata[2]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => mem_reg_r2_192_255_0_2_n_2,
      I1 => mem_reg_r2_128_191_0_2_n_2,
      I2 => Q(7),
      I3 => mem_reg_r2_64_127_0_2_n_2,
      I4 => Q(6),
      I5 => mem_reg_r2_0_63_0_2_n_2,
      O => peek_data(2)
    );
\axi_rdata[30]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"C0C00000F000A0A0"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(30),
      I1 => total_samples_reg_reg(30),
      I2 => p_0_in_0(0),
      I3 => ovf_cnt_reg(14),
      I4 => p_0_in_0(1),
      I5 => p_0_in_0(2),
      O => D(30)
    );
\axi_rdata[31]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"08"
    )
        port map (
      I0 => \axi_rdata_reg[0]_0\,
      I1 => s_axi_arvalid,
      I2 => \axi_rdata_reg[0]\,
      O => \^e\(0)
    );
\axi_rdata[31]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"C0C00000F000A0A0"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(31),
      I1 => total_samples_reg_reg(31),
      I2 => p_0_in_0(0),
      I3 => ovf_cnt_reg(15),
      I4 => p_0_in_0(1),
      I5 => p_0_in_0(2),
      O => D(31)
    );
\axi_rdata[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"40FFFFFF40FF0000"
    )
        port map (
      I0 => p_0_in_0(1),
      I1 => p_0_in_0(0),
      I2 => Q(3),
      I3 => \axi_rdata[3]_i_2_n_0\,
      I4 => p_0_in_0(2),
      I5 => \axi_rdata[3]_i_3_n_0\,
      O => D(3)
    );
\axi_rdata[3]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0FFF0D0D0FFFFDFD"
    )
        port map (
      I0 => pop_data0(3),
      I1 => \led_out[1]_INST_0_i_1_n_0\,
      I2 => p_0_in_0(1),
      I3 => total_samples_reg_reg(3),
      I4 => p_0_in_0(0),
      I5 => peek_data(3),
      O => \axi_rdata[3]_i_2_n_0\
    );
\axi_rdata[3]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AF30A030"
    )
        port map (
      I0 => count_reg_reg(3),
      I1 => overflow_reg_i_4_n_0,
      I2 => p_0_in_0(1),
      I3 => p_0_in_0(0),
      I4 => \axi_rdata_reg[31]\(3),
      O => \axi_rdata[3]_i_3_n_0\
    );
\axi_rdata[3]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => mem_reg_r1_192_255_3_5_n_0,
      I1 => mem_reg_r1_128_191_3_5_n_0,
      I2 => rd_ptr_reg_reg(7),
      I3 => mem_reg_r1_64_127_3_5_n_0,
      I4 => rd_ptr_reg_reg(6),
      I5 => mem_reg_r1_0_63_3_5_n_0,
      O => pop_data0(3)
    );
\axi_rdata[3]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => mem_reg_r2_192_255_3_5_n_0,
      I1 => mem_reg_r2_128_191_3_5_n_0,
      I2 => Q(7),
      I3 => mem_reg_r2_64_127_3_5_n_0,
      I4 => Q(6),
      I5 => mem_reg_r2_0_63_3_5_n_0,
      O => peek_data(3)
    );
\axi_rdata[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B080FFFFB0800000"
    )
        port map (
      I0 => total_samples_reg_reg(4),
      I1 => p_0_in_0(1),
      I2 => p_0_in_0(0),
      I3 => Q(4),
      I4 => p_0_in_0(2),
      I5 => \axi_rdata[4]_i_2_n_0\,
      O => D(4)
    );
\axi_rdata[4]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B080"
    )
        port map (
      I0 => count_reg_reg(4),
      I1 => p_0_in_0(1),
      I2 => p_0_in_0(0),
      I3 => \axi_rdata_reg[31]\(4),
      O => \axi_rdata[4]_i_2_n_0\
    );
\axi_rdata[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B080FFFFB0800000"
    )
        port map (
      I0 => total_samples_reg_reg(5),
      I1 => p_0_in_0(1),
      I2 => p_0_in_0(0),
      I3 => Q(5),
      I4 => p_0_in_0(2),
      I5 => \axi_rdata[5]_i_2_n_0\,
      O => D(5)
    );
\axi_rdata[5]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B080"
    )
        port map (
      I0 => count_reg_reg(5),
      I1 => p_0_in_0(1),
      I2 => p_0_in_0(0),
      I3 => \axi_rdata_reg[31]\(5),
      O => \axi_rdata[5]_i_2_n_0\
    );
\axi_rdata[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B080FFFFB0800000"
    )
        port map (
      I0 => total_samples_reg_reg(6),
      I1 => p_0_in_0(1),
      I2 => p_0_in_0(0),
      I3 => Q(6),
      I4 => p_0_in_0(2),
      I5 => \axi_rdata[6]_i_2_n_0\,
      O => D(6)
    );
\axi_rdata[6]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B080"
    )
        port map (
      I0 => count_reg_reg(6),
      I1 => p_0_in_0(1),
      I2 => p_0_in_0(0),
      I3 => \axi_rdata_reg[31]\(6),
      O => \axi_rdata[6]_i_2_n_0\
    );
\axi_rdata[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B080FFFFB0800000"
    )
        port map (
      I0 => total_samples_reg_reg(7),
      I1 => p_0_in_0(1),
      I2 => p_0_in_0(0),
      I3 => Q(7),
      I4 => p_0_in_0(2),
      I5 => \axi_rdata[7]_i_2_n_0\,
      O => D(7)
    );
\axi_rdata[7]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B080"
    )
        port map (
      I0 => count_reg_reg(7),
      I1 => p_0_in_0(1),
      I2 => p_0_in_0(0),
      I3 => \axi_rdata_reg[31]\(7),
      O => \axi_rdata[7]_i_2_n_0\
    );
\axi_rdata[8]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AFC0A0C0"
    )
        port map (
      I0 => count_reg_reg(8),
      I1 => wr_ptr_reg_reg(0),
      I2 => p_0_in_0(1),
      I3 => p_0_in_0(0),
      I4 => \axi_rdata_reg[31]\(8),
      O => \axi_rdata[8]_i_2_n_0\
    );
\axi_rdata[8]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AC00AC0F"
    )
        port map (
      I0 => total_samples_reg_reg(8),
      I1 => Q(0),
      I2 => p_0_in_0(0),
      I3 => p_0_in_0(1),
      I4 => \led_out[1]_INST_0_i_1_n_0\,
      O => \axi_rdata[8]_i_3_n_0\
    );
\axi_rdata[9]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E200FFFFE2000000"
    )
        port map (
      I0 => Q(1),
      I1 => p_0_in_0(0),
      I2 => total_samples_reg_reg(9),
      I3 => p_0_in_0(1),
      I4 => p_0_in_0(2),
      I5 => \axi_rdata[9]_i_2_n_0\,
      O => D(9)
    );
\axi_rdata[9]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"3808"
    )
        port map (
      I0 => wr_ptr_reg_reg(1),
      I1 => p_0_in_0(1),
      I2 => p_0_in_0(0),
      I3 => \axi_rdata_reg[31]\(9),
      O => \axi_rdata[9]_i_2_n_0\
    );
\axi_rdata_reg[0]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \axi_rdata[0]_i_2_n_0\,
      I1 => \axi_rdata[0]_i_3_n_0\,
      O => D(0),
      S => p_0_in_0(2)
    );
\axi_rdata_reg[2]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \axi_rdata[2]_i_2_n_0\,
      I1 => \axi_rdata[2]_i_3_n_0\,
      O => D(2),
      S => p_0_in_0(2)
    );
\axi_rdata_reg[8]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \axi_rdata[8]_i_2_n_0\,
      I1 => \axi_rdata[8]_i_3_n_0\,
      O => D(8),
      S => p_0_in_0(2)
    );
\count_reg[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => count_reg_reg(0),
      O => \count_reg[0]_i_1_n_0\
    );
\count_reg[4]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => count_reg_reg(1),
      O => \count_reg[4]_i_2_n_0\
    );
\count_reg[4]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => count_reg_reg(3),
      I1 => count_reg_reg(4),
      O => \count_reg[4]_i_3_n_0\
    );
\count_reg[4]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => count_reg_reg(2),
      I1 => count_reg_reg(3),
      O => \count_reg[4]_i_4_n_0\
    );
\count_reg[4]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => count_reg_reg(1),
      I1 => count_reg_reg(2),
      O => \count_reg[4]_i_5_n_0\
    );
\count_reg[4]_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => count_reg_reg(1),
      I1 => \count_reg[4]_i_7_n_0\,
      O => \count_reg[4]_i_6_n_0\
    );
\count_reg[4]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0F3F3F375777777"
    )
        port map (
      I0 => \led_out[1]_INST_0_i_1_n_0\,
      I1 => \ovf_cnt_reg_reg[15]_0\,
      I2 => \count_reg[4]_i_8_n_0\,
      I3 => p_4_in(0),
      I4 => do_write2,
      I5 => \count_reg[8]_i_5_n_0\,
      O => \count_reg[4]_i_7_n_0\
    );
\count_reg[4]_i_8\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000100"
    )
        port map (
      I0 => p_4_in(1),
      I1 => count_reg_reg(4),
      I2 => count_reg_reg(1),
      I3 => count_reg_reg(8),
      I4 => \led_out[2]_INST_0_i_2_n_0\,
      O => \count_reg[4]_i_8_n_0\
    );
\count_reg[8]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => \ovf_cnt_reg_reg[0]_0\,
      I1 => s_axi_aresetn,
      O => wr_ptr_reg0
    );
\count_reg[8]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"C091"
    )
        port map (
      I0 => \led_out[1]_INST_0_i_1_n_0\,
      I1 => \count_reg[8]_i_4_n_0\,
      I2 => \led_out[2]_INST_0_i_1_n_0\,
      I3 => \count_reg[8]_i_5_n_0\,
      O => count_reg
    );
\count_reg[8]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FEAAAAAA"
    )
        port map (
      I0 => \ovf_cnt_reg_reg[15]_0\,
      I1 => \led_out[2]_INST_0_i_1_n_0\,
      I2 => p_4_in(1),
      I3 => p_4_in(0),
      I4 => do_write2,
      O => \count_reg[8]_i_4_n_0\
    );
\count_reg[8]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFBFFFFFFFFF"
    )
        port map (
      I0 => \axi_rdata_reg[0]\,
      I1 => s_axi_arvalid,
      I2 => \axi_rdata_reg[0]_0\,
      I3 => p_0_in_0(0),
      I4 => p_0_in_0(1),
      I5 => p_0_in_0(2),
      O => \count_reg[8]_i_5_n_0\
    );
\count_reg[8]_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => count_reg_reg(7),
      I1 => count_reg_reg(8),
      O => \count_reg[8]_i_6_n_0\
    );
\count_reg[8]_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => count_reg_reg(6),
      I1 => count_reg_reg(7),
      O => \count_reg[8]_i_7_n_0\
    );
\count_reg[8]_i_8\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => count_reg_reg(5),
      I1 => count_reg_reg(6),
      O => \count_reg[8]_i_8_n_0\
    );
\count_reg[8]_i_9\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => count_reg_reg(4),
      I1 => count_reg_reg(5),
      O => \count_reg[8]_i_9_n_0\
    );
\count_reg_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => count_reg,
      D => \count_reg[0]_i_1_n_0\,
      Q => count_reg_reg(0),
      R => wr_ptr_reg0
    );
\count_reg_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => count_reg,
      D => \count_reg_reg[4]_i_1_n_7\,
      Q => count_reg_reg(1),
      R => wr_ptr_reg0
    );
\count_reg_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => count_reg,
      D => \count_reg_reg[4]_i_1_n_6\,
      Q => count_reg_reg(2),
      R => wr_ptr_reg0
    );
\count_reg_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => count_reg,
      D => \count_reg_reg[4]_i_1_n_5\,
      Q => count_reg_reg(3),
      R => wr_ptr_reg0
    );
\count_reg_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => count_reg,
      D => \count_reg_reg[4]_i_1_n_4\,
      Q => count_reg_reg(4),
      R => wr_ptr_reg0
    );
\count_reg_reg[4]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \count_reg_reg[4]_i_1_n_0\,
      CO(2) => \count_reg_reg[4]_i_1_n_1\,
      CO(1) => \count_reg_reg[4]_i_1_n_2\,
      CO(0) => \count_reg_reg[4]_i_1_n_3\,
      CYINIT => count_reg_reg(0),
      DI(3 downto 1) => count_reg_reg(3 downto 1),
      DI(0) => \count_reg[4]_i_2_n_0\,
      O(3) => \count_reg_reg[4]_i_1_n_4\,
      O(2) => \count_reg_reg[4]_i_1_n_5\,
      O(1) => \count_reg_reg[4]_i_1_n_6\,
      O(0) => \count_reg_reg[4]_i_1_n_7\,
      S(3) => \count_reg[4]_i_3_n_0\,
      S(2) => \count_reg[4]_i_4_n_0\,
      S(1) => \count_reg[4]_i_5_n_0\,
      S(0) => \count_reg[4]_i_6_n_0\
    );
\count_reg_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => count_reg,
      D => \count_reg_reg[8]_i_3_n_7\,
      Q => count_reg_reg(5),
      R => wr_ptr_reg0
    );
\count_reg_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => count_reg,
      D => \count_reg_reg[8]_i_3_n_6\,
      Q => count_reg_reg(6),
      R => wr_ptr_reg0
    );
\count_reg_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => count_reg,
      D => \count_reg_reg[8]_i_3_n_5\,
      Q => count_reg_reg(7),
      R => wr_ptr_reg0
    );
\count_reg_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => count_reg,
      D => \count_reg_reg[8]_i_3_n_4\,
      Q => count_reg_reg(8),
      R => wr_ptr_reg0
    );
\count_reg_reg[8]_i_3\: unisim.vcomponents.CARRY4
     port map (
      CI => \count_reg_reg[4]_i_1_n_0\,
      CO(3) => \NLW_count_reg_reg[8]_i_3_CO_UNCONNECTED\(3),
      CO(2) => \count_reg_reg[8]_i_3_n_1\,
      CO(1) => \count_reg_reg[8]_i_3_n_2\,
      CO(0) => \count_reg_reg[8]_i_3_n_3\,
      CYINIT => '0',
      DI(3) => '0',
      DI(2 downto 0) => count_reg_reg(6 downto 4),
      O(3) => \count_reg_reg[8]_i_3_n_4\,
      O(2) => \count_reg_reg[8]_i_3_n_5\,
      O(1) => \count_reg_reg[8]_i_3_n_6\,
      O(0) => \count_reg_reg[8]_i_3_n_7\,
      S(3) => \count_reg[8]_i_6_n_0\,
      S(2) => \count_reg[8]_i_7_n_0\,
      S(1) => \count_reg[8]_i_8_n_0\,
      S(0) => \count_reg[8]_i_9_n_0\
    );
\do_write2_inferred__0/i__carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \do_write2_inferred__0/i__carry_n_0\,
      CO(2) => \do_write2_inferred__0/i__carry_n_1\,
      CO(1) => \do_write2_inferred__0/i__carry_n_2\,
      CO(0) => \do_write2_inferred__0/i__carry_n_3\,
      CYINIT => '1',
      DI(3) => \i__carry_i_1_n_0\,
      DI(2) => \i__carry_i_2_n_0\,
      DI(1) => \i__carry_i_3_n_0\,
      DI(0) => \i__carry_i_4_n_0\,
      O(3 downto 0) => \NLW_do_write2_inferred__0/i__carry_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry_i_5_n_0\,
      S(2) => \i__carry_i_6_n_0\,
      S(1) => \i__carry_i_7_n_0\,
      S(0) => \i__carry_i_8_n_0\
    );
\do_write2_inferred__0/i__carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \do_write2_inferred__0/i__carry_n_0\,
      CO(3) => \do_write2_inferred__0/i__carry__0_n_0\,
      CO(2) => \do_write2_inferred__0/i__carry__0_n_1\,
      CO(1) => \do_write2_inferred__0/i__carry__0_n_2\,
      CO(0) => \do_write2_inferred__0/i__carry__0_n_3\,
      CYINIT => '0',
      DI(3) => \i__carry__0_i_1_n_0\,
      DI(2) => \i__carry__0_i_2_n_0\,
      DI(1) => \i__carry__0_i_3_n_0\,
      DI(0) => \i__carry__0_i_4_n_0\,
      O(3 downto 0) => \NLW_do_write2_inferred__0/i__carry__0_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry__0_i_5_n_0\,
      S(2) => \i__carry__0_i_6_n_0\,
      S(1) => \i__carry__0_i_7_n_0\,
      S(0) => \i__carry__0_i_8_n_0\
    );
\do_write2_inferred__0/i__carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \do_write2_inferred__0/i__carry__0_n_0\,
      CO(3) => \do_write2_inferred__0/i__carry__1_n_0\,
      CO(2) => \do_write2_inferred__0/i__carry__1_n_1\,
      CO(1) => \do_write2_inferred__0/i__carry__1_n_2\,
      CO(0) => \do_write2_inferred__0/i__carry__1_n_3\,
      CYINIT => '0',
      DI(3) => \i__carry__1_i_1_n_0\,
      DI(2) => \i__carry__1_i_2_n_0\,
      DI(1) => \i__carry__1_i_3_n_0\,
      DI(0) => \i__carry__1_i_4_n_0\,
      O(3 downto 0) => \NLW_do_write2_inferred__0/i__carry__1_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry__1_i_5_n_0\,
      S(2) => \i__carry__1_i_6_n_0\,
      S(1) => \i__carry__1_i_7_n_0\,
      S(0) => \i__carry__1_i_8_n_0\
    );
\do_write2_inferred__0/i__carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \do_write2_inferred__0/i__carry__1_n_0\,
      CO(3) => do_write2,
      CO(2) => \do_write2_inferred__0/i__carry__2_n_1\,
      CO(1) => \do_write2_inferred__0/i__carry__2_n_2\,
      CO(0) => \do_write2_inferred__0/i__carry__2_n_3\,
      CYINIT => '0',
      DI(3) => \i__carry__2_i_1_n_0\,
      DI(2) => \i__carry__2_i_2_n_0\,
      DI(1) => \i__carry__2_i_3_n_0\,
      DI(0) => \i__carry__2_i_4_n_0\,
      O(3 downto 0) => \NLW_do_write2_inferred__0/i__carry__2_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry__2_i_5_n_0\,
      S(2) => \i__carry__2_i_6_n_0\,
      S(1) => \i__carry__2_i_7_n_0\,
      S(0) => \i__carry__2_i_8_n_0\
    );
\i__carry__0_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => tick_cnt_reg(15),
      I1 => minusOp(15),
      I2 => tick_cnt_reg(14),
      I3 => minusOp(14),
      O => \i__carry__0_i_1_n_0\
    );
\i__carry__0_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => tick_cnt_reg(13),
      I1 => minusOp(13),
      I2 => tick_cnt_reg(12),
      I3 => minusOp(12),
      O => \i__carry__0_i_2_n_0\
    );
\i__carry__0_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => tick_cnt_reg(11),
      I1 => minusOp(11),
      I2 => tick_cnt_reg(10),
      I3 => minusOp(10),
      O => \i__carry__0_i_3_n_0\
    );
\i__carry__0_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => tick_cnt_reg(9),
      I1 => minusOp(9),
      I2 => tick_cnt_reg(8),
      I3 => minusOp(8),
      O => \i__carry__0_i_4_n_0\
    );
\i__carry__0_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => minusOp(15),
      I1 => tick_cnt_reg(15),
      I2 => minusOp(14),
      I3 => tick_cnt_reg(14),
      O => \i__carry__0_i_5_n_0\
    );
\i__carry__0_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => minusOp(13),
      I1 => tick_cnt_reg(13),
      I2 => minusOp(12),
      I3 => tick_cnt_reg(12),
      O => \i__carry__0_i_6_n_0\
    );
\i__carry__0_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => minusOp(11),
      I1 => tick_cnt_reg(11),
      I2 => minusOp(10),
      I3 => tick_cnt_reg(10),
      O => \i__carry__0_i_7_n_0\
    );
\i__carry__0_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => minusOp(9),
      I1 => tick_cnt_reg(9),
      I2 => minusOp(8),
      I3 => tick_cnt_reg(8),
      O => \i__carry__0_i_8_n_0\
    );
\i__carry__1_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => tick_cnt_reg(23),
      I1 => minusOp(23),
      I2 => tick_cnt_reg(22),
      I3 => minusOp(22),
      O => \i__carry__1_i_1_n_0\
    );
\i__carry__1_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => tick_cnt_reg(21),
      I1 => minusOp(21),
      I2 => tick_cnt_reg(20),
      I3 => minusOp(20),
      O => \i__carry__1_i_2_n_0\
    );
\i__carry__1_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => tick_cnt_reg(19),
      I1 => minusOp(19),
      I2 => tick_cnt_reg(18),
      I3 => minusOp(18),
      O => \i__carry__1_i_3_n_0\
    );
\i__carry__1_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => tick_cnt_reg(17),
      I1 => minusOp(17),
      I2 => tick_cnt_reg(16),
      I3 => minusOp(16),
      O => \i__carry__1_i_4_n_0\
    );
\i__carry__1_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => minusOp(23),
      I1 => tick_cnt_reg(23),
      I2 => minusOp(22),
      I3 => tick_cnt_reg(22),
      O => \i__carry__1_i_5_n_0\
    );
\i__carry__1_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => minusOp(21),
      I1 => tick_cnt_reg(21),
      I2 => minusOp(20),
      I3 => tick_cnt_reg(20),
      O => \i__carry__1_i_6_n_0\
    );
\i__carry__1_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => minusOp(19),
      I1 => tick_cnt_reg(19),
      I2 => minusOp(18),
      I3 => tick_cnt_reg(18),
      O => \i__carry__1_i_7_n_0\
    );
\i__carry__1_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => minusOp(17),
      I1 => tick_cnt_reg(17),
      I2 => minusOp(16),
      I3 => tick_cnt_reg(16),
      O => \i__carry__1_i_8_n_0\
    );
\i__carry__2_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => tick_cnt_reg(31),
      I1 => minusOp(31),
      I2 => tick_cnt_reg(30),
      I3 => minusOp(30),
      O => \i__carry__2_i_1_n_0\
    );
\i__carry__2_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => tick_cnt_reg(29),
      I1 => minusOp(29),
      I2 => tick_cnt_reg(28),
      I3 => minusOp(28),
      O => \i__carry__2_i_2_n_0\
    );
\i__carry__2_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => tick_cnt_reg(27),
      I1 => minusOp(27),
      I2 => tick_cnt_reg(26),
      I3 => minusOp(26),
      O => \i__carry__2_i_3_n_0\
    );
\i__carry__2_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => tick_cnt_reg(25),
      I1 => minusOp(25),
      I2 => tick_cnt_reg(24),
      I3 => minusOp(24),
      O => \i__carry__2_i_4_n_0\
    );
\i__carry__2_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => minusOp(31),
      I1 => tick_cnt_reg(31),
      I2 => minusOp(30),
      I3 => tick_cnt_reg(30),
      O => \i__carry__2_i_5_n_0\
    );
\i__carry__2_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => minusOp(29),
      I1 => tick_cnt_reg(29),
      I2 => minusOp(28),
      I3 => tick_cnt_reg(28),
      O => \i__carry__2_i_6_n_0\
    );
\i__carry__2_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => minusOp(27),
      I1 => tick_cnt_reg(27),
      I2 => minusOp(26),
      I3 => tick_cnt_reg(26),
      O => \i__carry__2_i_7_n_0\
    );
\i__carry__2_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => minusOp(25),
      I1 => tick_cnt_reg(25),
      I2 => minusOp(24),
      I3 => tick_cnt_reg(24),
      O => \i__carry__2_i_8_n_0\
    );
\i__carry_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => tick_cnt_reg(7),
      I1 => minusOp(7),
      I2 => tick_cnt_reg(6),
      I3 => minusOp(6),
      O => \i__carry_i_1_n_0\
    );
\i__carry_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => tick_cnt_reg(5),
      I1 => minusOp(5),
      I2 => tick_cnt_reg(4),
      I3 => minusOp(4),
      O => \i__carry_i_2_n_0\
    );
\i__carry_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => tick_cnt_reg(3),
      I1 => minusOp(3),
      I2 => tick_cnt_reg(2),
      I3 => minusOp(2),
      O => \i__carry_i_3_n_0\
    );
\i__carry_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => tick_cnt_reg(0),
      I1 => minusOp_carry_i_6_n_0,
      I2 => minusOp(1),
      I3 => tick_cnt_reg(1),
      O => \i__carry_i_4_n_0\
    );
\i__carry_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => minusOp(7),
      I1 => tick_cnt_reg(7),
      I2 => minusOp(6),
      I3 => tick_cnt_reg(6),
      O => \i__carry_i_5_n_0\
    );
\i__carry_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => minusOp(5),
      I1 => tick_cnt_reg(5),
      I2 => minusOp(4),
      I3 => tick_cnt_reg(4),
      O => \i__carry_i_6_n_0\
    );
\i__carry_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => minusOp(3),
      I1 => tick_cnt_reg(3),
      I2 => minusOp(2),
      I3 => tick_cnt_reg(2),
      O => \i__carry_i_7_n_0\
    );
\i__carry_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => minusOp(1),
      I1 => tick_cnt_reg(1),
      I2 => minusOp_carry_i_6_n_0,
      I3 => tick_cnt_reg(0),
      O => \i__carry_i_8_n_0\
    );
\led_out[0]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"A8"
    )
        port map (
      I0 => p_4_in(0),
      I1 => p_4_in(1),
      I2 => \led_out[2]_INST_0_i_1_n_0\,
      O => \^led_out\(0)
    );
\led_out[1]_INST_0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \led_out[1]_INST_0_i_1_n_0\,
      O => \^led_out\(1)
    );
\led_out[1]_INST_0_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0001"
    )
        port map (
      I0 => \led_out[2]_INST_0_i_2_n_0\,
      I1 => count_reg_reg(1),
      I2 => count_reg_reg(4),
      I3 => count_reg_reg(8),
      O => \led_out[1]_INST_0_i_1_n_0\
    );
\led_out[2]_INST_0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \led_out[2]_INST_0_i_1_n_0\,
      O => \^led_out\(2)
    );
\led_out[2]_INST_0_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFB"
    )
        port map (
      I0 => \led_out[2]_INST_0_i_2_n_0\,
      I1 => count_reg_reg(8),
      I2 => count_reg_reg(1),
      I3 => count_reg_reg(4),
      O => \led_out[2]_INST_0_i_1_n_0\
    );
\led_out[2]_INST_0_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFFFE"
    )
        port map (
      I0 => count_reg_reg(7),
      I1 => count_reg_reg(0),
      I2 => count_reg_reg(5),
      I3 => count_reg_reg(6),
      I4 => count_reg_reg(3),
      I5 => count_reg_reg(2),
      O => \led_out[2]_INST_0_i_2_n_0\
    );
mem_reg_r1_0_63_0_2: unisim.vcomponents.RAM64M
    generic map(
      INIT_A => X"0000000000000000",
      INIT_B => X"0000000000000000",
      INIT_C => X"0000000000000000",
      INIT_D => X"0000000000000000"
    )
        port map (
      ADDRA(5 downto 0) => rd_ptr_reg_reg(5 downto 0),
      ADDRB(5 downto 0) => rd_ptr_reg_reg(5 downto 0),
      ADDRC(5 downto 0) => rd_ptr_reg_reg(5 downto 0),
      ADDRD(5 downto 0) => wr_ptr_reg_reg(5 downto 0),
      DIA => sw_sync2(0),
      DIB => sw_sync2(1),
      DIC => sw_sync2(2),
      DID => '0',
      DOA => mem_reg_r1_0_63_0_2_n_0,
      DOB => mem_reg_r1_0_63_0_2_n_1,
      DOC => mem_reg_r1_0_63_0_2_n_2,
      DOD => NLW_mem_reg_r1_0_63_0_2_DOD_UNCONNECTED,
      WCLK => s_axi_aclk,
      WE => mem_reg_r1_0_63_0_2_i_1_n_0
    );
mem_reg_r1_0_63_0_2_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000004"
    )
        port map (
      I0 => mem_reg_r1_0_63_0_2_i_2_n_0,
      I1 => s_axi_aresetn,
      I2 => \ovf_cnt_reg_reg[0]_0\,
      I3 => wr_ptr_reg_reg(6),
      I4 => wr_ptr_reg_reg(7),
      O => mem_reg_r1_0_63_0_2_i_1_n_0
    );
mem_reg_r1_0_63_0_2_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"000000AA3F3F3FFF"
    )
        port map (
      I0 => \count_reg[8]_i_5_n_0\,
      I1 => do_write2,
      I2 => p_4_in(0),
      I3 => p_4_in(1),
      I4 => \led_out[2]_INST_0_i_1_n_0\,
      I5 => \ovf_cnt_reg_reg[15]_0\,
      O => mem_reg_r1_0_63_0_2_i_2_n_0
    );
mem_reg_r1_0_63_3_5: unisim.vcomponents.RAM64X1D
    generic map(
      INIT => X"0000000000000000"
    )
        port map (
      A0 => wr_ptr_reg_reg(0),
      A1 => wr_ptr_reg_reg(1),
      A2 => wr_ptr_reg_reg(2),
      A3 => wr_ptr_reg_reg(3),
      A4 => wr_ptr_reg_reg(4),
      A5 => wr_ptr_reg_reg(5),
      D => sw_sync2(3),
      DPO => mem_reg_r1_0_63_3_5_n_0,
      DPRA0 => rd_ptr_reg_reg(0),
      DPRA1 => rd_ptr_reg_reg(1),
      DPRA2 => rd_ptr_reg_reg(2),
      DPRA3 => rd_ptr_reg_reg(3),
      DPRA4 => rd_ptr_reg_reg(4),
      DPRA5 => rd_ptr_reg_reg(5),
      SPO => NLW_mem_reg_r1_0_63_3_5_SPO_UNCONNECTED,
      WCLK => s_axi_aclk,
      WE => mem_reg_r1_0_63_0_2_i_1_n_0
    );
mem_reg_r1_128_191_0_2: unisim.vcomponents.RAM64M
    generic map(
      INIT_A => X"0000000000000000",
      INIT_B => X"0000000000000000",
      INIT_C => X"0000000000000000",
      INIT_D => X"0000000000000000"
    )
        port map (
      ADDRA(5 downto 0) => rd_ptr_reg_reg(5 downto 0),
      ADDRB(5 downto 0) => rd_ptr_reg_reg(5 downto 0),
      ADDRC(5 downto 0) => rd_ptr_reg_reg(5 downto 0),
      ADDRD(5 downto 0) => wr_ptr_reg_reg(5 downto 0),
      DIA => sw_sync2(0),
      DIB => sw_sync2(1),
      DIC => sw_sync2(2),
      DID => '0',
      DOA => mem_reg_r1_128_191_0_2_n_0,
      DOB => mem_reg_r1_128_191_0_2_n_1,
      DOC => mem_reg_r1_128_191_0_2_n_2,
      DOD => NLW_mem_reg_r1_128_191_0_2_DOD_UNCONNECTED,
      WCLK => s_axi_aclk,
      WE => mem_reg_r1_128_191_0_2_i_1_n_0
    );
mem_reg_r1_128_191_0_2_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000400"
    )
        port map (
      I0 => wr_ptr_reg_reg(6),
      I1 => wr_ptr_reg_reg(7),
      I2 => \ovf_cnt_reg_reg[0]_0\,
      I3 => s_axi_aresetn,
      I4 => mem_reg_r1_0_63_0_2_i_2_n_0,
      O => mem_reg_r1_128_191_0_2_i_1_n_0
    );
mem_reg_r1_128_191_3_5: unisim.vcomponents.RAM64X1D
    generic map(
      INIT => X"0000000000000000"
    )
        port map (
      A0 => wr_ptr_reg_reg(0),
      A1 => wr_ptr_reg_reg(1),
      A2 => wr_ptr_reg_reg(2),
      A3 => wr_ptr_reg_reg(3),
      A4 => wr_ptr_reg_reg(4),
      A5 => wr_ptr_reg_reg(5),
      D => sw_sync2(3),
      DPO => mem_reg_r1_128_191_3_5_n_0,
      DPRA0 => rd_ptr_reg_reg(0),
      DPRA1 => rd_ptr_reg_reg(1),
      DPRA2 => rd_ptr_reg_reg(2),
      DPRA3 => rd_ptr_reg_reg(3),
      DPRA4 => rd_ptr_reg_reg(4),
      DPRA5 => rd_ptr_reg_reg(5),
      SPO => NLW_mem_reg_r1_128_191_3_5_SPO_UNCONNECTED,
      WCLK => s_axi_aclk,
      WE => mem_reg_r1_128_191_0_2_i_1_n_0
    );
mem_reg_r1_192_255_0_2: unisim.vcomponents.RAM64M
    generic map(
      INIT_A => X"0000000000000000",
      INIT_B => X"0000000000000000",
      INIT_C => X"0000000000000000",
      INIT_D => X"0000000000000000"
    )
        port map (
      ADDRA(5 downto 0) => rd_ptr_reg_reg(5 downto 0),
      ADDRB(5 downto 0) => rd_ptr_reg_reg(5 downto 0),
      ADDRC(5 downto 0) => rd_ptr_reg_reg(5 downto 0),
      ADDRD(5 downto 0) => wr_ptr_reg_reg(5 downto 0),
      DIA => sw_sync2(0),
      DIB => sw_sync2(1),
      DIC => sw_sync2(2),
      DID => '0',
      DOA => mem_reg_r1_192_255_0_2_n_0,
      DOB => mem_reg_r1_192_255_0_2_n_1,
      DOC => mem_reg_r1_192_255_0_2_n_2,
      DOD => NLW_mem_reg_r1_192_255_0_2_DOD_UNCONNECTED,
      WCLK => s_axi_aclk,
      WE => mem_reg_r1_192_255_0_2_i_1_n_0
    );
mem_reg_r1_192_255_0_2_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"04000000"
    )
        port map (
      I0 => mem_reg_r1_0_63_0_2_i_2_n_0,
      I1 => s_axi_aresetn,
      I2 => \ovf_cnt_reg_reg[0]_0\,
      I3 => wr_ptr_reg_reg(6),
      I4 => wr_ptr_reg_reg(7),
      O => mem_reg_r1_192_255_0_2_i_1_n_0
    );
mem_reg_r1_192_255_3_5: unisim.vcomponents.RAM64X1D
    generic map(
      INIT => X"0000000000000000"
    )
        port map (
      A0 => wr_ptr_reg_reg(0),
      A1 => wr_ptr_reg_reg(1),
      A2 => wr_ptr_reg_reg(2),
      A3 => wr_ptr_reg_reg(3),
      A4 => wr_ptr_reg_reg(4),
      A5 => wr_ptr_reg_reg(5),
      D => sw_sync2(3),
      DPO => mem_reg_r1_192_255_3_5_n_0,
      DPRA0 => rd_ptr_reg_reg(0),
      DPRA1 => rd_ptr_reg_reg(1),
      DPRA2 => rd_ptr_reg_reg(2),
      DPRA3 => rd_ptr_reg_reg(3),
      DPRA4 => rd_ptr_reg_reg(4),
      DPRA5 => rd_ptr_reg_reg(5),
      SPO => NLW_mem_reg_r1_192_255_3_5_SPO_UNCONNECTED,
      WCLK => s_axi_aclk,
      WE => mem_reg_r1_192_255_0_2_i_1_n_0
    );
mem_reg_r1_64_127_0_2: unisim.vcomponents.RAM64M
    generic map(
      INIT_A => X"0000000000000000",
      INIT_B => X"0000000000000000",
      INIT_C => X"0000000000000000",
      INIT_D => X"0000000000000000"
    )
        port map (
      ADDRA(5 downto 0) => rd_ptr_reg_reg(5 downto 0),
      ADDRB(5 downto 0) => rd_ptr_reg_reg(5 downto 0),
      ADDRC(5 downto 0) => rd_ptr_reg_reg(5 downto 0),
      ADDRD(5 downto 0) => wr_ptr_reg_reg(5 downto 0),
      DIA => sw_sync2(0),
      DIB => sw_sync2(1),
      DIC => sw_sync2(2),
      DID => '0',
      DOA => mem_reg_r1_64_127_0_2_n_0,
      DOB => mem_reg_r1_64_127_0_2_n_1,
      DOC => mem_reg_r1_64_127_0_2_n_2,
      DOD => NLW_mem_reg_r1_64_127_0_2_DOD_UNCONNECTED,
      WCLK => s_axi_aclk,
      WE => mem_reg_r1_64_127_0_2_i_1_n_0
    );
mem_reg_r1_64_127_0_2_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000400"
    )
        port map (
      I0 => wr_ptr_reg_reg(7),
      I1 => wr_ptr_reg_reg(6),
      I2 => \ovf_cnt_reg_reg[0]_0\,
      I3 => s_axi_aresetn,
      I4 => mem_reg_r1_0_63_0_2_i_2_n_0,
      O => mem_reg_r1_64_127_0_2_i_1_n_0
    );
mem_reg_r1_64_127_3_5: unisim.vcomponents.RAM64X1D
    generic map(
      INIT => X"0000000000000000"
    )
        port map (
      A0 => wr_ptr_reg_reg(0),
      A1 => wr_ptr_reg_reg(1),
      A2 => wr_ptr_reg_reg(2),
      A3 => wr_ptr_reg_reg(3),
      A4 => wr_ptr_reg_reg(4),
      A5 => wr_ptr_reg_reg(5),
      D => sw_sync2(3),
      DPO => mem_reg_r1_64_127_3_5_n_0,
      DPRA0 => rd_ptr_reg_reg(0),
      DPRA1 => rd_ptr_reg_reg(1),
      DPRA2 => rd_ptr_reg_reg(2),
      DPRA3 => rd_ptr_reg_reg(3),
      DPRA4 => rd_ptr_reg_reg(4),
      DPRA5 => rd_ptr_reg_reg(5),
      SPO => NLW_mem_reg_r1_64_127_3_5_SPO_UNCONNECTED,
      WCLK => s_axi_aclk,
      WE => mem_reg_r1_64_127_0_2_i_1_n_0
    );
mem_reg_r2_0_63_0_2: unisim.vcomponents.RAM64M
    generic map(
      INIT_A => X"0000000000000000",
      INIT_B => X"0000000000000000",
      INIT_C => X"0000000000000000",
      INIT_D => X"0000000000000000"
    )
        port map (
      ADDRA(5 downto 0) => Q(5 downto 0),
      ADDRB(5 downto 0) => Q(5 downto 0),
      ADDRC(5 downto 0) => Q(5 downto 0),
      ADDRD(5 downto 0) => wr_ptr_reg_reg(5 downto 0),
      DIA => sw_sync2(0),
      DIB => sw_sync2(1),
      DIC => sw_sync2(2),
      DID => '0',
      DOA => mem_reg_r2_0_63_0_2_n_0,
      DOB => mem_reg_r2_0_63_0_2_n_1,
      DOC => mem_reg_r2_0_63_0_2_n_2,
      DOD => NLW_mem_reg_r2_0_63_0_2_DOD_UNCONNECTED,
      WCLK => s_axi_aclk,
      WE => mem_reg_r1_0_63_0_2_i_1_n_0
    );
mem_reg_r2_0_63_3_5: unisim.vcomponents.RAM64X1D
    generic map(
      INIT => X"0000000000000000"
    )
        port map (
      A0 => wr_ptr_reg_reg(0),
      A1 => wr_ptr_reg_reg(1),
      A2 => wr_ptr_reg_reg(2),
      A3 => wr_ptr_reg_reg(3),
      A4 => wr_ptr_reg_reg(4),
      A5 => wr_ptr_reg_reg(5),
      D => sw_sync2(3),
      DPO => mem_reg_r2_0_63_3_5_n_0,
      DPRA0 => Q(0),
      DPRA1 => Q(1),
      DPRA2 => Q(2),
      DPRA3 => Q(3),
      DPRA4 => Q(4),
      DPRA5 => Q(5),
      SPO => NLW_mem_reg_r2_0_63_3_5_SPO_UNCONNECTED,
      WCLK => s_axi_aclk,
      WE => mem_reg_r1_0_63_0_2_i_1_n_0
    );
mem_reg_r2_128_191_0_2: unisim.vcomponents.RAM64M
    generic map(
      INIT_A => X"0000000000000000",
      INIT_B => X"0000000000000000",
      INIT_C => X"0000000000000000",
      INIT_D => X"0000000000000000"
    )
        port map (
      ADDRA(5 downto 0) => Q(5 downto 0),
      ADDRB(5 downto 0) => Q(5 downto 0),
      ADDRC(5 downto 0) => Q(5 downto 0),
      ADDRD(5 downto 0) => wr_ptr_reg_reg(5 downto 0),
      DIA => sw_sync2(0),
      DIB => sw_sync2(1),
      DIC => sw_sync2(2),
      DID => '0',
      DOA => mem_reg_r2_128_191_0_2_n_0,
      DOB => mem_reg_r2_128_191_0_2_n_1,
      DOC => mem_reg_r2_128_191_0_2_n_2,
      DOD => NLW_mem_reg_r2_128_191_0_2_DOD_UNCONNECTED,
      WCLK => s_axi_aclk,
      WE => mem_reg_r1_128_191_0_2_i_1_n_0
    );
mem_reg_r2_128_191_3_5: unisim.vcomponents.RAM64X1D
    generic map(
      INIT => X"0000000000000000"
    )
        port map (
      A0 => wr_ptr_reg_reg(0),
      A1 => wr_ptr_reg_reg(1),
      A2 => wr_ptr_reg_reg(2),
      A3 => wr_ptr_reg_reg(3),
      A4 => wr_ptr_reg_reg(4),
      A5 => wr_ptr_reg_reg(5),
      D => sw_sync2(3),
      DPO => mem_reg_r2_128_191_3_5_n_0,
      DPRA0 => Q(0),
      DPRA1 => Q(1),
      DPRA2 => Q(2),
      DPRA3 => Q(3),
      DPRA4 => Q(4),
      DPRA5 => Q(5),
      SPO => NLW_mem_reg_r2_128_191_3_5_SPO_UNCONNECTED,
      WCLK => s_axi_aclk,
      WE => mem_reg_r1_128_191_0_2_i_1_n_0
    );
mem_reg_r2_192_255_0_2: unisim.vcomponents.RAM64M
    generic map(
      INIT_A => X"0000000000000000",
      INIT_B => X"0000000000000000",
      INIT_C => X"0000000000000000",
      INIT_D => X"0000000000000000"
    )
        port map (
      ADDRA(5 downto 0) => Q(5 downto 0),
      ADDRB(5 downto 0) => Q(5 downto 0),
      ADDRC(5 downto 0) => Q(5 downto 0),
      ADDRD(5 downto 0) => wr_ptr_reg_reg(5 downto 0),
      DIA => sw_sync2(0),
      DIB => sw_sync2(1),
      DIC => sw_sync2(2),
      DID => '0',
      DOA => mem_reg_r2_192_255_0_2_n_0,
      DOB => mem_reg_r2_192_255_0_2_n_1,
      DOC => mem_reg_r2_192_255_0_2_n_2,
      DOD => NLW_mem_reg_r2_192_255_0_2_DOD_UNCONNECTED,
      WCLK => s_axi_aclk,
      WE => mem_reg_r1_192_255_0_2_i_1_n_0
    );
mem_reg_r2_192_255_3_5: unisim.vcomponents.RAM64X1D
    generic map(
      INIT => X"0000000000000000"
    )
        port map (
      A0 => wr_ptr_reg_reg(0),
      A1 => wr_ptr_reg_reg(1),
      A2 => wr_ptr_reg_reg(2),
      A3 => wr_ptr_reg_reg(3),
      A4 => wr_ptr_reg_reg(4),
      A5 => wr_ptr_reg_reg(5),
      D => sw_sync2(3),
      DPO => mem_reg_r2_192_255_3_5_n_0,
      DPRA0 => Q(0),
      DPRA1 => Q(1),
      DPRA2 => Q(2),
      DPRA3 => Q(3),
      DPRA4 => Q(4),
      DPRA5 => Q(5),
      SPO => NLW_mem_reg_r2_192_255_3_5_SPO_UNCONNECTED,
      WCLK => s_axi_aclk,
      WE => mem_reg_r1_192_255_0_2_i_1_n_0
    );
mem_reg_r2_64_127_0_2: unisim.vcomponents.RAM64M
    generic map(
      INIT_A => X"0000000000000000",
      INIT_B => X"0000000000000000",
      INIT_C => X"0000000000000000",
      INIT_D => X"0000000000000000"
    )
        port map (
      ADDRA(5 downto 0) => Q(5 downto 0),
      ADDRB(5 downto 0) => Q(5 downto 0),
      ADDRC(5 downto 0) => Q(5 downto 0),
      ADDRD(5 downto 0) => wr_ptr_reg_reg(5 downto 0),
      DIA => sw_sync2(0),
      DIB => sw_sync2(1),
      DIC => sw_sync2(2),
      DID => '0',
      DOA => mem_reg_r2_64_127_0_2_n_0,
      DOB => mem_reg_r2_64_127_0_2_n_1,
      DOC => mem_reg_r2_64_127_0_2_n_2,
      DOD => NLW_mem_reg_r2_64_127_0_2_DOD_UNCONNECTED,
      WCLK => s_axi_aclk,
      WE => mem_reg_r1_64_127_0_2_i_1_n_0
    );
mem_reg_r2_64_127_3_5: unisim.vcomponents.RAM64X1D
    generic map(
      INIT => X"0000000000000000"
    )
        port map (
      A0 => wr_ptr_reg_reg(0),
      A1 => wr_ptr_reg_reg(1),
      A2 => wr_ptr_reg_reg(2),
      A3 => wr_ptr_reg_reg(3),
      A4 => wr_ptr_reg_reg(4),
      A5 => wr_ptr_reg_reg(5),
      D => sw_sync2(3),
      DPO => mem_reg_r2_64_127_3_5_n_0,
      DPRA0 => Q(0),
      DPRA1 => Q(1),
      DPRA2 => Q(2),
      DPRA3 => Q(3),
      DPRA4 => Q(4),
      DPRA5 => Q(5),
      SPO => NLW_mem_reg_r2_64_127_3_5_SPO_UNCONNECTED,
      WCLK => s_axi_aclk,
      WE => mem_reg_r1_64_127_0_2_i_1_n_0
    );
minusOp_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => minusOp_carry_n_0,
      CO(2) => minusOp_carry_n_1,
      CO(1) => minusOp_carry_n_2,
      CO(0) => minusOp_carry_n_3,
      CYINIT => eff_period(0),
      DI(3 downto 0) => \axi_rdata_reg[31]\(4 downto 1),
      O(3 downto 0) => minusOp(4 downto 1),
      S(3) => minusOp_carry_i_2_n_0,
      S(2) => minusOp_carry_i_3_n_0,
      S(1) => minusOp_carry_i_4_n_0,
      S(0) => minusOp_carry_i_5_n_0
    );
\minusOp_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => minusOp_carry_n_0,
      CO(3) => \minusOp_carry__0_n_0\,
      CO(2) => \minusOp_carry__0_n_1\,
      CO(1) => \minusOp_carry__0_n_2\,
      CO(0) => \minusOp_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \axi_rdata_reg[31]\(8 downto 5),
      O(3 downto 0) => minusOp(8 downto 5),
      S(3) => \minusOp_carry__0_i_1_n_0\,
      S(2) => \minusOp_carry__0_i_2_n_0\,
      S(1) => \minusOp_carry__0_i_3_n_0\,
      S(0) => \minusOp_carry__0_i_4_n_0\
    );
\minusOp_carry__0_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(8),
      O => \minusOp_carry__0_i_1_n_0\
    );
\minusOp_carry__0_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(7),
      O => \minusOp_carry__0_i_2_n_0\
    );
\minusOp_carry__0_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(6),
      O => \minusOp_carry__0_i_3_n_0\
    );
\minusOp_carry__0_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(5),
      O => \minusOp_carry__0_i_4_n_0\
    );
\minusOp_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \minusOp_carry__0_n_0\,
      CO(3) => \minusOp_carry__1_n_0\,
      CO(2) => \minusOp_carry__1_n_1\,
      CO(1) => \minusOp_carry__1_n_2\,
      CO(0) => \minusOp_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \axi_rdata_reg[31]\(12 downto 9),
      O(3 downto 0) => minusOp(12 downto 9),
      S(3) => \minusOp_carry__1_i_1_n_0\,
      S(2) => \minusOp_carry__1_i_2_n_0\,
      S(1) => \minusOp_carry__1_i_3_n_0\,
      S(0) => \minusOp_carry__1_i_4_n_0\
    );
\minusOp_carry__1_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(12),
      O => \minusOp_carry__1_i_1_n_0\
    );
\minusOp_carry__1_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(11),
      O => \minusOp_carry__1_i_2_n_0\
    );
\minusOp_carry__1_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(10),
      O => \minusOp_carry__1_i_3_n_0\
    );
\minusOp_carry__1_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(9),
      O => \minusOp_carry__1_i_4_n_0\
    );
\minusOp_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \minusOp_carry__1_n_0\,
      CO(3) => \minusOp_carry__2_n_0\,
      CO(2) => \minusOp_carry__2_n_1\,
      CO(1) => \minusOp_carry__2_n_2\,
      CO(0) => \minusOp_carry__2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \axi_rdata_reg[31]\(16 downto 13),
      O(3 downto 0) => minusOp(16 downto 13),
      S(3) => \minusOp_carry__2_i_1_n_0\,
      S(2) => \minusOp_carry__2_i_2_n_0\,
      S(1) => \minusOp_carry__2_i_3_n_0\,
      S(0) => \minusOp_carry__2_i_4_n_0\
    );
\minusOp_carry__2_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(16),
      O => \minusOp_carry__2_i_1_n_0\
    );
\minusOp_carry__2_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(15),
      O => \minusOp_carry__2_i_2_n_0\
    );
\minusOp_carry__2_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(14),
      O => \minusOp_carry__2_i_3_n_0\
    );
\minusOp_carry__2_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(13),
      O => \minusOp_carry__2_i_4_n_0\
    );
\minusOp_carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \minusOp_carry__2_n_0\,
      CO(3) => \minusOp_carry__3_n_0\,
      CO(2) => \minusOp_carry__3_n_1\,
      CO(1) => \minusOp_carry__3_n_2\,
      CO(0) => \minusOp_carry__3_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \axi_rdata_reg[31]\(20 downto 17),
      O(3 downto 0) => minusOp(20 downto 17),
      S(3) => \minusOp_carry__3_i_1_n_0\,
      S(2) => \minusOp_carry__3_i_2_n_0\,
      S(1) => \minusOp_carry__3_i_3_n_0\,
      S(0) => \minusOp_carry__3_i_4_n_0\
    );
\minusOp_carry__3_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(20),
      O => \minusOp_carry__3_i_1_n_0\
    );
\minusOp_carry__3_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(19),
      O => \minusOp_carry__3_i_2_n_0\
    );
\minusOp_carry__3_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(18),
      O => \minusOp_carry__3_i_3_n_0\
    );
\minusOp_carry__3_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(17),
      O => \minusOp_carry__3_i_4_n_0\
    );
\minusOp_carry__4\: unisim.vcomponents.CARRY4
     port map (
      CI => \minusOp_carry__3_n_0\,
      CO(3) => \minusOp_carry__4_n_0\,
      CO(2) => \minusOp_carry__4_n_1\,
      CO(1) => \minusOp_carry__4_n_2\,
      CO(0) => \minusOp_carry__4_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \axi_rdata_reg[31]\(24 downto 21),
      O(3 downto 0) => minusOp(24 downto 21),
      S(3) => \minusOp_carry__4_i_1_n_0\,
      S(2) => \minusOp_carry__4_i_2_n_0\,
      S(1) => \minusOp_carry__4_i_3_n_0\,
      S(0) => \minusOp_carry__4_i_4_n_0\
    );
\minusOp_carry__4_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(24),
      O => \minusOp_carry__4_i_1_n_0\
    );
\minusOp_carry__4_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(23),
      O => \minusOp_carry__4_i_2_n_0\
    );
\minusOp_carry__4_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(22),
      O => \minusOp_carry__4_i_3_n_0\
    );
\minusOp_carry__4_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(21),
      O => \minusOp_carry__4_i_4_n_0\
    );
\minusOp_carry__5\: unisim.vcomponents.CARRY4
     port map (
      CI => \minusOp_carry__4_n_0\,
      CO(3) => \minusOp_carry__5_n_0\,
      CO(2) => \minusOp_carry__5_n_1\,
      CO(1) => \minusOp_carry__5_n_2\,
      CO(0) => \minusOp_carry__5_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \axi_rdata_reg[31]\(28 downto 25),
      O(3 downto 0) => minusOp(28 downto 25),
      S(3) => \minusOp_carry__5_i_1_n_0\,
      S(2) => \minusOp_carry__5_i_2_n_0\,
      S(1) => \minusOp_carry__5_i_3_n_0\,
      S(0) => \minusOp_carry__5_i_4_n_0\
    );
\minusOp_carry__5_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(28),
      O => \minusOp_carry__5_i_1_n_0\
    );
\minusOp_carry__5_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(27),
      O => \minusOp_carry__5_i_2_n_0\
    );
\minusOp_carry__5_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(26),
      O => \minusOp_carry__5_i_3_n_0\
    );
\minusOp_carry__5_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(25),
      O => \minusOp_carry__5_i_4_n_0\
    );
\minusOp_carry__6\: unisim.vcomponents.CARRY4
     port map (
      CI => \minusOp_carry__5_n_0\,
      CO(3 downto 2) => \NLW_minusOp_carry__6_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \minusOp_carry__6_n_2\,
      CO(0) => \minusOp_carry__6_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1 downto 0) => \axi_rdata_reg[31]\(30 downto 29),
      O(3) => \NLW_minusOp_carry__6_O_UNCONNECTED\(3),
      O(2 downto 0) => minusOp(31 downto 29),
      S(3) => '0',
      S(2) => \minusOp_carry__6_i_1_n_0\,
      S(1) => \minusOp_carry__6_i_2_n_0\,
      S(0) => \minusOp_carry__6_i_3_n_0\
    );
\minusOp_carry__6_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(31),
      O => \minusOp_carry__6_i_1_n_0\
    );
\minusOp_carry__6_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(30),
      O => \minusOp_carry__6_i_2_n_0\
    );
\minusOp_carry__6_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(29),
      O => \minusOp_carry__6_i_3_n_0\
    );
minusOp_carry_i_1: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => minusOp_carry_i_6_n_0,
      O => eff_period(0)
    );
minusOp_carry_i_10: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000001"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(5),
      I1 => \axi_rdata_reg[31]\(19),
      I2 => \axi_rdata_reg[31]\(11),
      I3 => minusOp_carry_i_14_n_0,
      I4 => minusOp_carry_i_15_n_0,
      O => minusOp_carry_i_10_n_0
    );
minusOp_carry_i_11: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4F44"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(22),
      I1 => \axi_rdata_reg[31]\(21),
      I2 => \axi_rdata_reg[31]\(4),
      I3 => \axi_rdata_reg[31]\(3),
      O => minusOp_carry_i_11_n_0
    );
minusOp_carry_i_12: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(12),
      I1 => \axi_rdata_reg[31]\(13),
      I2 => \axi_rdata_reg[31]\(10),
      I3 => \axi_rdata_reg[31]\(4),
      O => minusOp_carry_i_12_n_0
    );
minusOp_carry_i_13: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(25),
      I1 => \axi_rdata_reg[31]\(22),
      I2 => \axi_rdata_reg[31]\(29),
      I3 => \axi_rdata_reg[31]\(31),
      O => minusOp_carry_i_13_n_0
    );
minusOp_carry_i_14: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(16),
      I1 => \axi_rdata_reg[31]\(8),
      I2 => \axi_rdata_reg[31]\(26),
      I3 => \axi_rdata_reg[31]\(18),
      O => minusOp_carry_i_14_n_0
    );
minusOp_carry_i_15: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(23),
      I1 => \axi_rdata_reg[31]\(14),
      I2 => \axi_rdata_reg[31]\(27),
      I3 => \axi_rdata_reg[31]\(17),
      O => minusOp_carry_i_15_n_0
    );
minusOp_carry_i_2: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(4),
      O => minusOp_carry_i_2_n_0
    );
minusOp_carry_i_3: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(3),
      O => minusOp_carry_i_3_n_0
    );
minusOp_carry_i_4: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(2),
      O => minusOp_carry_i_4_n_0
    );
minusOp_carry_i_5: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(1),
      O => minusOp_carry_i_5_n_0
    );
minusOp_carry_i_6: unisim.vcomponents.LUT5
    generic map(
      INIT => X"55545555"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(0),
      I1 => minusOp_carry_i_7_n_0,
      I2 => minusOp_carry_i_8_n_0,
      I3 => minusOp_carry_i_9_n_0,
      I4 => minusOp_carry_i_10_n_0,
      O => minusOp_carry_i_6_n_0
    );
minusOp_carry_i_7: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFF22F2"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(15),
      I1 => \axi_rdata_reg[31]\(16),
      I2 => \axi_rdata_reg[31]\(24),
      I3 => \axi_rdata_reg[31]\(25),
      I4 => minusOp_carry_i_11_n_0,
      O => minusOp_carry_i_7_n_0
    );
minusOp_carry_i_8: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFE"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(30),
      I1 => \axi_rdata_reg[31]\(28),
      I2 => \axi_rdata_reg[31]\(9),
      I3 => \axi_rdata_reg[31]\(20),
      I4 => minusOp_carry_i_12_n_0,
      O => minusOp_carry_i_8_n_0
    );
minusOp_carry_i_9: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFE"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(7),
      I1 => \axi_rdata_reg[31]\(6),
      I2 => \axi_rdata_reg[31]\(2),
      I3 => \axi_rdata_reg[31]\(1),
      I4 => minusOp_carry_i_13_n_0,
      O => minusOp_carry_i_9_n_0
    );
overflow_reg_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"080C0808"
    )
        port map (
      I0 => overflow_reg_i_2_n_0,
      I1 => s_axi_aresetn,
      I2 => \ovf_cnt_reg_reg[0]_0\,
      I3 => \ovf_cnt_reg_reg[0]_1\,
      I4 => \^led_out\(3),
      O => overflow_reg_i_1_n_0
    );
overflow_reg_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000011110010"
    )
        port map (
      I0 => \led_out[2]_INST_0_i_1_n_0\,
      I1 => overflow_reg_i_3_n_0,
      I2 => do_write2,
      I3 => overflow_reg_i_4_n_0,
      I4 => \ovf_cnt_reg_reg[15]_0\,
      I5 => overflow_reg_i_5_n_0,
      O => overflow_reg_i_2_n_0
    );
overflow_reg_i_3: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000400000000"
    )
        port map (
      I0 => \led_out[2]_INST_0_i_2_n_0\,
      I1 => count_reg_reg(8),
      I2 => count_reg_reg(1),
      I3 => count_reg_reg(4),
      I4 => p_4_in(1),
      I5 => \count_reg[8]_i_5_n_0\,
      O => overflow_reg_i_3_n_0
    );
overflow_reg_i_4: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000004FFFFFFFF"
    )
        port map (
      I0 => \led_out[2]_INST_0_i_2_n_0\,
      I1 => count_reg_reg(8),
      I2 => count_reg_reg(1),
      I3 => count_reg_reg(4),
      I4 => p_4_in(1),
      I5 => p_4_in(0),
      O => overflow_reg_i_4_n_0
    );
overflow_reg_i_5: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0000FFFE"
    )
        port map (
      I0 => count_reg_reg(8),
      I1 => count_reg_reg(4),
      I2 => count_reg_reg(1),
      I3 => \led_out[2]_INST_0_i_2_n_0\,
      I4 => \count_reg[8]_i_5_n_0\,
      O => overflow_reg_i_5_n_0
    );
overflow_reg_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => overflow_reg_i_1_n_0,
      Q => \^led_out\(3),
      R => '0'
    );
\ovf_cnt_reg[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFF201000003000"
    )
        port map (
      I0 => \ovf_cnt_reg_reg[0]_1\,
      I1 => \ovf_cnt_reg_reg[0]_0\,
      I2 => s_axi_aresetn,
      I3 => overflow_reg_i_2_n_0,
      I4 => \ovf_cnt_reg[0]_i_2_n_0\,
      I5 => ovf_cnt_reg(0),
      O => \ovf_cnt_reg[0]_i_1_n_0\
    );
\ovf_cnt_reg[0]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000040000000"
    )
        port map (
      I0 => \ovf_cnt_reg[15]_i_7_n_0\,
      I1 => ovf_cnt_reg(13),
      I2 => ovf_cnt_reg(8),
      I3 => ovf_cnt_reg(7),
      I4 => ovf_cnt_reg(12),
      I5 => \ovf_cnt_reg[0]_i_3_n_0\,
      O => \ovf_cnt_reg[0]_i_2_n_0\
    );
\ovf_cnt_reg[0]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EFFFFFFFFFFFFFFF"
    )
        port map (
      I0 => \ovf_cnt_reg[0]_i_4_n_0\,
      I1 => \ovf_cnt_reg[15]_i_6_n_0\,
      I2 => ovf_cnt_reg(3),
      I3 => ovf_cnt_reg(14),
      I4 => ovf_cnt_reg(5),
      I5 => ovf_cnt_reg(2),
      O => \ovf_cnt_reg[0]_i_3_n_0\
    );
\ovf_cnt_reg[0]_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"EF"
    )
        port map (
      I0 => \ovf_cnt_reg_reg[0]_1\,
      I1 => \ovf_cnt_reg_reg[0]_0\,
      I2 => s_axi_aresetn,
      O => \ovf_cnt_reg[0]_i_4_n_0\
    );
\ovf_cnt_reg[10]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0008"
    )
        port map (
      I0 => plusOp(10),
      I1 => s_axi_aresetn,
      I2 => \ovf_cnt_reg_reg[0]_0\,
      I3 => \ovf_cnt_reg_reg[0]_1\,
      O => \ovf_cnt_reg[10]_i_1_n_0\
    );
\ovf_cnt_reg[11]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0008"
    )
        port map (
      I0 => plusOp(11),
      I1 => s_axi_aresetn,
      I2 => \ovf_cnt_reg_reg[0]_0\,
      I3 => \ovf_cnt_reg_reg[0]_1\,
      O => \ovf_cnt_reg[11]_i_1_n_0\
    );
\ovf_cnt_reg[12]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0008"
    )
        port map (
      I0 => plusOp(12),
      I1 => s_axi_aresetn,
      I2 => \ovf_cnt_reg_reg[0]_0\,
      I3 => \ovf_cnt_reg_reg[0]_1\,
      O => \ovf_cnt_reg[12]_i_1_n_0\
    );
\ovf_cnt_reg[13]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0008"
    )
        port map (
      I0 => plusOp(13),
      I1 => s_axi_aresetn,
      I2 => \ovf_cnt_reg_reg[0]_0\,
      I3 => \ovf_cnt_reg_reg[0]_1\,
      O => \ovf_cnt_reg[13]_i_1_n_0\
    );
\ovf_cnt_reg[14]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0008"
    )
        port map (
      I0 => plusOp(14),
      I1 => s_axi_aresetn,
      I2 => \ovf_cnt_reg_reg[0]_0\,
      I3 => \ovf_cnt_reg_reg[0]_1\,
      O => \ovf_cnt_reg[14]_i_1_n_0\
    );
\ovf_cnt_reg[15]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"00EF"
    )
        port map (
      I0 => \ovf_cnt_reg_reg[0]_1\,
      I1 => \ovf_cnt_reg_reg[0]_0\,
      I2 => s_axi_aresetn,
      I3 => overflow_reg_i_2_n_0,
      O => \ovf_cnt_reg[15]_i_1_n_0\
    );
\ovf_cnt_reg[15]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFBFFF3FFFBFFFB"
    )
        port map (
      I0 => overflow_reg_i_2_n_0,
      I1 => s_axi_aresetn,
      I2 => \ovf_cnt_reg_reg[0]_0\,
      I3 => \ovf_cnt_reg_reg[0]_1\,
      I4 => \ovf_cnt_reg[15]_i_4_n_0\,
      I5 => \ovf_cnt_reg[15]_i_5_n_0\,
      O => \ovf_cnt_reg[15]_i_2_n_0\
    );
\ovf_cnt_reg[15]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0008"
    )
        port map (
      I0 => plusOp(15),
      I1 => s_axi_aresetn,
      I2 => \ovf_cnt_reg_reg[0]_0\,
      I3 => \ovf_cnt_reg_reg[0]_1\,
      O => \ovf_cnt_reg[15]_i_3_n_0\
    );
\ovf_cnt_reg[15]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFF7FFF"
    )
        port map (
      I0 => ovf_cnt_reg(2),
      I1 => ovf_cnt_reg(5),
      I2 => ovf_cnt_reg(14),
      I3 => ovf_cnt_reg(3),
      I4 => \ovf_cnt_reg[15]_i_6_n_0\,
      O => \ovf_cnt_reg[15]_i_4_n_0\
    );
\ovf_cnt_reg[15]_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00008000"
    )
        port map (
      I0 => ovf_cnt_reg(12),
      I1 => ovf_cnt_reg(7),
      I2 => ovf_cnt_reg(8),
      I3 => ovf_cnt_reg(13),
      I4 => \ovf_cnt_reg[15]_i_7_n_0\,
      O => \ovf_cnt_reg[15]_i_5_n_0\
    );
\ovf_cnt_reg[15]_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => ovf_cnt_reg(15),
      I1 => ovf_cnt_reg(11),
      I2 => ovf_cnt_reg(4),
      I3 => ovf_cnt_reg(1),
      O => \ovf_cnt_reg[15]_i_6_n_0\
    );
\ovf_cnt_reg[15]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => ovf_cnt_reg(10),
      I1 => ovf_cnt_reg(0),
      I2 => ovf_cnt_reg(6),
      I3 => ovf_cnt_reg(9),
      O => \ovf_cnt_reg[15]_i_7_n_0\
    );
\ovf_cnt_reg[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0008"
    )
        port map (
      I0 => plusOp(1),
      I1 => s_axi_aresetn,
      I2 => \ovf_cnt_reg_reg[0]_0\,
      I3 => \ovf_cnt_reg_reg[0]_1\,
      O => \ovf_cnt_reg[1]_i_1_n_0\
    );
\ovf_cnt_reg[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0008"
    )
        port map (
      I0 => plusOp(2),
      I1 => s_axi_aresetn,
      I2 => \ovf_cnt_reg_reg[0]_0\,
      I3 => \ovf_cnt_reg_reg[0]_1\,
      O => \ovf_cnt_reg[2]_i_1_n_0\
    );
\ovf_cnt_reg[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0008"
    )
        port map (
      I0 => plusOp(3),
      I1 => s_axi_aresetn,
      I2 => \ovf_cnt_reg_reg[0]_0\,
      I3 => \ovf_cnt_reg_reg[0]_1\,
      O => \ovf_cnt_reg[3]_i_1_n_0\
    );
\ovf_cnt_reg[4]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0008"
    )
        port map (
      I0 => plusOp(4),
      I1 => s_axi_aresetn,
      I2 => \ovf_cnt_reg_reg[0]_0\,
      I3 => \ovf_cnt_reg_reg[0]_1\,
      O => \ovf_cnt_reg[4]_i_1_n_0\
    );
\ovf_cnt_reg[5]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0008"
    )
        port map (
      I0 => plusOp(5),
      I1 => s_axi_aresetn,
      I2 => \ovf_cnt_reg_reg[0]_0\,
      I3 => \ovf_cnt_reg_reg[0]_1\,
      O => \ovf_cnt_reg[5]_i_1_n_0\
    );
\ovf_cnt_reg[6]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0008"
    )
        port map (
      I0 => plusOp(6),
      I1 => s_axi_aresetn,
      I2 => \ovf_cnt_reg_reg[0]_0\,
      I3 => \ovf_cnt_reg_reg[0]_1\,
      O => \ovf_cnt_reg[6]_i_1_n_0\
    );
\ovf_cnt_reg[7]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0008"
    )
        port map (
      I0 => plusOp(7),
      I1 => s_axi_aresetn,
      I2 => \ovf_cnt_reg_reg[0]_0\,
      I3 => \ovf_cnt_reg_reg[0]_1\,
      O => \ovf_cnt_reg[7]_i_1_n_0\
    );
\ovf_cnt_reg[8]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0008"
    )
        port map (
      I0 => plusOp(8),
      I1 => s_axi_aresetn,
      I2 => \ovf_cnt_reg_reg[0]_0\,
      I3 => \ovf_cnt_reg_reg[0]_1\,
      O => \ovf_cnt_reg[8]_i_1_n_0\
    );
\ovf_cnt_reg[9]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0008"
    )
        port map (
      I0 => plusOp(9),
      I1 => s_axi_aresetn,
      I2 => \ovf_cnt_reg_reg[0]_0\,
      I3 => \ovf_cnt_reg_reg[0]_1\,
      O => \ovf_cnt_reg[9]_i_1_n_0\
    );
\ovf_cnt_reg_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \ovf_cnt_reg[0]_i_1_n_0\,
      Q => ovf_cnt_reg(0),
      R => '0'
    );
\ovf_cnt_reg_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \ovf_cnt_reg[15]_i_2_n_0\,
      D => \ovf_cnt_reg[10]_i_1_n_0\,
      Q => ovf_cnt_reg(10),
      R => \ovf_cnt_reg[15]_i_1_n_0\
    );
\ovf_cnt_reg_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \ovf_cnt_reg[15]_i_2_n_0\,
      D => \ovf_cnt_reg[11]_i_1_n_0\,
      Q => ovf_cnt_reg(11),
      R => \ovf_cnt_reg[15]_i_1_n_0\
    );
\ovf_cnt_reg_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \ovf_cnt_reg[15]_i_2_n_0\,
      D => \ovf_cnt_reg[12]_i_1_n_0\,
      Q => ovf_cnt_reg(12),
      R => \ovf_cnt_reg[15]_i_1_n_0\
    );
\ovf_cnt_reg_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \ovf_cnt_reg[15]_i_2_n_0\,
      D => \ovf_cnt_reg[13]_i_1_n_0\,
      Q => ovf_cnt_reg(13),
      R => \ovf_cnt_reg[15]_i_1_n_0\
    );
\ovf_cnt_reg_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \ovf_cnt_reg[15]_i_2_n_0\,
      D => \ovf_cnt_reg[14]_i_1_n_0\,
      Q => ovf_cnt_reg(14),
      R => \ovf_cnt_reg[15]_i_1_n_0\
    );
\ovf_cnt_reg_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \ovf_cnt_reg[15]_i_2_n_0\,
      D => \ovf_cnt_reg[15]_i_3_n_0\,
      Q => ovf_cnt_reg(15),
      R => \ovf_cnt_reg[15]_i_1_n_0\
    );
\ovf_cnt_reg_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \ovf_cnt_reg[15]_i_2_n_0\,
      D => \ovf_cnt_reg[1]_i_1_n_0\,
      Q => ovf_cnt_reg(1),
      R => \ovf_cnt_reg[15]_i_1_n_0\
    );
\ovf_cnt_reg_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \ovf_cnt_reg[15]_i_2_n_0\,
      D => \ovf_cnt_reg[2]_i_1_n_0\,
      Q => ovf_cnt_reg(2),
      R => \ovf_cnt_reg[15]_i_1_n_0\
    );
\ovf_cnt_reg_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \ovf_cnt_reg[15]_i_2_n_0\,
      D => \ovf_cnt_reg[3]_i_1_n_0\,
      Q => ovf_cnt_reg(3),
      R => \ovf_cnt_reg[15]_i_1_n_0\
    );
\ovf_cnt_reg_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \ovf_cnt_reg[15]_i_2_n_0\,
      D => \ovf_cnt_reg[4]_i_1_n_0\,
      Q => ovf_cnt_reg(4),
      R => \ovf_cnt_reg[15]_i_1_n_0\
    );
\ovf_cnt_reg_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \ovf_cnt_reg[15]_i_2_n_0\,
      D => \ovf_cnt_reg[5]_i_1_n_0\,
      Q => ovf_cnt_reg(5),
      R => \ovf_cnt_reg[15]_i_1_n_0\
    );
\ovf_cnt_reg_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \ovf_cnt_reg[15]_i_2_n_0\,
      D => \ovf_cnt_reg[6]_i_1_n_0\,
      Q => ovf_cnt_reg(6),
      R => \ovf_cnt_reg[15]_i_1_n_0\
    );
\ovf_cnt_reg_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \ovf_cnt_reg[15]_i_2_n_0\,
      D => \ovf_cnt_reg[7]_i_1_n_0\,
      Q => ovf_cnt_reg(7),
      R => \ovf_cnt_reg[15]_i_1_n_0\
    );
\ovf_cnt_reg_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \ovf_cnt_reg[15]_i_2_n_0\,
      D => \ovf_cnt_reg[8]_i_1_n_0\,
      Q => ovf_cnt_reg(8),
      R => \ovf_cnt_reg[15]_i_1_n_0\
    );
\ovf_cnt_reg_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \ovf_cnt_reg[15]_i_2_n_0\,
      D => \ovf_cnt_reg[9]_i_1_n_0\,
      Q => ovf_cnt_reg(9),
      R => \ovf_cnt_reg[15]_i_1_n_0\
    );
plusOp_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => plusOp_carry_n_0,
      CO(2) => plusOp_carry_n_1,
      CO(1) => plusOp_carry_n_2,
      CO(0) => plusOp_carry_n_3,
      CYINIT => ovf_cnt_reg(0),
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => plusOp(4 downto 1),
      S(3 downto 0) => ovf_cnt_reg(4 downto 1)
    );
\plusOp_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => plusOp_carry_n_0,
      CO(3) => \plusOp_carry__0_n_0\,
      CO(2) => \plusOp_carry__0_n_1\,
      CO(1) => \plusOp_carry__0_n_2\,
      CO(0) => \plusOp_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => plusOp(8 downto 5),
      S(3 downto 0) => ovf_cnt_reg(8 downto 5)
    );
\plusOp_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \plusOp_carry__0_n_0\,
      CO(3) => \plusOp_carry__1_n_0\,
      CO(2) => \plusOp_carry__1_n_1\,
      CO(1) => \plusOp_carry__1_n_2\,
      CO(0) => \plusOp_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => plusOp(12 downto 9),
      S(3 downto 0) => ovf_cnt_reg(12 downto 9)
    );
\plusOp_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \plusOp_carry__1_n_0\,
      CO(3 downto 2) => \NLW_plusOp_carry__2_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \plusOp_carry__2_n_2\,
      CO(0) => \plusOp_carry__2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \NLW_plusOp_carry__2_O_UNCONNECTED\(3),
      O(2 downto 0) => plusOp(15 downto 13),
      S(3) => '0',
      S(2 downto 0) => ovf_cnt_reg(15 downto 13)
    );
\rd_ptr_reg[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => rd_ptr_reg_reg(0),
      O => \plusOp__1\(0)
    );
\rd_ptr_reg[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => rd_ptr_reg_reg(0),
      I1 => rd_ptr_reg_reg(1),
      O => \plusOp__1\(1)
    );
\rd_ptr_reg[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"6A"
    )
        port map (
      I0 => rd_ptr_reg_reg(2),
      I1 => rd_ptr_reg_reg(1),
      I2 => rd_ptr_reg_reg(0),
      O => \plusOp__1\(2)
    );
\rd_ptr_reg[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6AAA"
    )
        port map (
      I0 => rd_ptr_reg_reg(3),
      I1 => rd_ptr_reg_reg(0),
      I2 => rd_ptr_reg_reg(1),
      I3 => rd_ptr_reg_reg(2),
      O => \plusOp__1\(3)
    );
\rd_ptr_reg[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"6AAAAAAA"
    )
        port map (
      I0 => rd_ptr_reg_reg(4),
      I1 => rd_ptr_reg_reg(2),
      I2 => rd_ptr_reg_reg(1),
      I3 => rd_ptr_reg_reg(0),
      I4 => rd_ptr_reg_reg(3),
      O => \plusOp__1\(4)
    );
\rd_ptr_reg[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6AAAAAAAAAAAAAAA"
    )
        port map (
      I0 => rd_ptr_reg_reg(5),
      I1 => rd_ptr_reg_reg(3),
      I2 => rd_ptr_reg_reg(0),
      I3 => rd_ptr_reg_reg(1),
      I4 => rd_ptr_reg_reg(2),
      I5 => rd_ptr_reg_reg(4),
      O => \plusOp__1\(5)
    );
\rd_ptr_reg[6]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => rd_ptr_reg_reg(6),
      I1 => \rd_ptr_reg[7]_i_3_n_0\,
      O => \plusOp__1\(6)
    );
\rd_ptr_reg[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFF00000200"
    )
        port map (
      I0 => \^e\(0),
      I1 => p_0_in_0(0),
      I2 => p_0_in_0(1),
      I3 => p_0_in_0(2),
      I4 => \led_out[1]_INST_0_i_1_n_0\,
      I5 => overflow_reg_i_2_n_0,
      O => \rd_ptr_reg[7]_i_1_n_0\
    );
\rd_ptr_reg[7]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"6A"
    )
        port map (
      I0 => rd_ptr_reg_reg(7),
      I1 => \rd_ptr_reg[7]_i_3_n_0\,
      I2 => rd_ptr_reg_reg(6),
      O => \plusOp__1\(7)
    );
\rd_ptr_reg[7]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => rd_ptr_reg_reg(5),
      I1 => rd_ptr_reg_reg(3),
      I2 => rd_ptr_reg_reg(0),
      I3 => rd_ptr_reg_reg(1),
      I4 => rd_ptr_reg_reg(2),
      I5 => rd_ptr_reg_reg(4),
      O => \rd_ptr_reg[7]_i_3_n_0\
    );
\rd_ptr_reg_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rd_ptr_reg[7]_i_1_n_0\,
      D => \plusOp__1\(0),
      Q => rd_ptr_reg_reg(0),
      R => wr_ptr_reg0
    );
\rd_ptr_reg_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rd_ptr_reg[7]_i_1_n_0\,
      D => \plusOp__1\(1),
      Q => rd_ptr_reg_reg(1),
      R => wr_ptr_reg0
    );
\rd_ptr_reg_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rd_ptr_reg[7]_i_1_n_0\,
      D => \plusOp__1\(2),
      Q => rd_ptr_reg_reg(2),
      R => wr_ptr_reg0
    );
\rd_ptr_reg_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rd_ptr_reg[7]_i_1_n_0\,
      D => \plusOp__1\(3),
      Q => rd_ptr_reg_reg(3),
      R => wr_ptr_reg0
    );
\rd_ptr_reg_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rd_ptr_reg[7]_i_1_n_0\,
      D => \plusOp__1\(4),
      Q => rd_ptr_reg_reg(4),
      R => wr_ptr_reg0
    );
\rd_ptr_reg_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rd_ptr_reg[7]_i_1_n_0\,
      D => \plusOp__1\(5),
      Q => rd_ptr_reg_reg(5),
      R => wr_ptr_reg0
    );
\rd_ptr_reg_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rd_ptr_reg[7]_i_1_n_0\,
      D => \plusOp__1\(6),
      Q => rd_ptr_reg_reg(6),
      R => wr_ptr_reg0
    );
\rd_ptr_reg_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \rd_ptr_reg[7]_i_1_n_0\,
      D => \plusOp__1\(7),
      Q => rd_ptr_reg_reg(7),
      R => wr_ptr_reg0
    );
\sw_sync1_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => sw_in(0),
      Q => sw_sync1(0),
      R => \^sr\(0)
    );
\sw_sync1_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => sw_in(1),
      Q => sw_sync1(1),
      R => \^sr\(0)
    );
\sw_sync1_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => sw_in(2),
      Q => sw_sync1(2),
      R => \^sr\(0)
    );
\sw_sync1_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => sw_in(3),
      Q => sw_sync1(3),
      R => \^sr\(0)
    );
\sw_sync2_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => sw_sync1(0),
      Q => sw_sync2(0),
      R => \^sr\(0)
    );
\sw_sync2_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => sw_sync1(1),
      Q => sw_sync2(1),
      R => \^sr\(0)
    );
\sw_sync2_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => sw_sync1(2),
      Q => sw_sync2(2),
      R => \^sr\(0)
    );
\sw_sync2_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => sw_sync1(3),
      Q => sw_sync2(3),
      R => \^sr\(0)
    );
\tick_cnt[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFF57FF"
    )
        port map (
      I0 => p_4_in(0),
      I1 => p_4_in(1),
      I2 => \led_out[2]_INST_0_i_1_n_0\,
      I3 => s_axi_aresetn,
      I4 => \ovf_cnt_reg_reg[0]_0\,
      I5 => do_write2,
      O => \tick_cnt[0]_i_1_n_0\
    );
\tick_cnt[0]_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => tick_cnt_reg(0),
      O => \tick_cnt[0]_i_3_n_0\
    );
\tick_cnt_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \tick_cnt_reg[0]_i_2_n_7\,
      Q => tick_cnt_reg(0),
      R => \tick_cnt[0]_i_1_n_0\
    );
\tick_cnt_reg[0]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \tick_cnt_reg[0]_i_2_n_0\,
      CO(2) => \tick_cnt_reg[0]_i_2_n_1\,
      CO(1) => \tick_cnt_reg[0]_i_2_n_2\,
      CO(0) => \tick_cnt_reg[0]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0001",
      O(3) => \tick_cnt_reg[0]_i_2_n_4\,
      O(2) => \tick_cnt_reg[0]_i_2_n_5\,
      O(1) => \tick_cnt_reg[0]_i_2_n_6\,
      O(0) => \tick_cnt_reg[0]_i_2_n_7\,
      S(3 downto 1) => tick_cnt_reg(3 downto 1),
      S(0) => \tick_cnt[0]_i_3_n_0\
    );
\tick_cnt_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \tick_cnt_reg[8]_i_1_n_5\,
      Q => tick_cnt_reg(10),
      R => \tick_cnt[0]_i_1_n_0\
    );
\tick_cnt_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \tick_cnt_reg[8]_i_1_n_4\,
      Q => tick_cnt_reg(11),
      R => \tick_cnt[0]_i_1_n_0\
    );
\tick_cnt_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \tick_cnt_reg[12]_i_1_n_7\,
      Q => tick_cnt_reg(12),
      R => \tick_cnt[0]_i_1_n_0\
    );
\tick_cnt_reg[12]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \tick_cnt_reg[8]_i_1_n_0\,
      CO(3) => \tick_cnt_reg[12]_i_1_n_0\,
      CO(2) => \tick_cnt_reg[12]_i_1_n_1\,
      CO(1) => \tick_cnt_reg[12]_i_1_n_2\,
      CO(0) => \tick_cnt_reg[12]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \tick_cnt_reg[12]_i_1_n_4\,
      O(2) => \tick_cnt_reg[12]_i_1_n_5\,
      O(1) => \tick_cnt_reg[12]_i_1_n_6\,
      O(0) => \tick_cnt_reg[12]_i_1_n_7\,
      S(3 downto 0) => tick_cnt_reg(15 downto 12)
    );
\tick_cnt_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \tick_cnt_reg[12]_i_1_n_6\,
      Q => tick_cnt_reg(13),
      R => \tick_cnt[0]_i_1_n_0\
    );
\tick_cnt_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \tick_cnt_reg[12]_i_1_n_5\,
      Q => tick_cnt_reg(14),
      R => \tick_cnt[0]_i_1_n_0\
    );
\tick_cnt_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \tick_cnt_reg[12]_i_1_n_4\,
      Q => tick_cnt_reg(15),
      R => \tick_cnt[0]_i_1_n_0\
    );
\tick_cnt_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \tick_cnt_reg[16]_i_1_n_7\,
      Q => tick_cnt_reg(16),
      R => \tick_cnt[0]_i_1_n_0\
    );
\tick_cnt_reg[16]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \tick_cnt_reg[12]_i_1_n_0\,
      CO(3) => \tick_cnt_reg[16]_i_1_n_0\,
      CO(2) => \tick_cnt_reg[16]_i_1_n_1\,
      CO(1) => \tick_cnt_reg[16]_i_1_n_2\,
      CO(0) => \tick_cnt_reg[16]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \tick_cnt_reg[16]_i_1_n_4\,
      O(2) => \tick_cnt_reg[16]_i_1_n_5\,
      O(1) => \tick_cnt_reg[16]_i_1_n_6\,
      O(0) => \tick_cnt_reg[16]_i_1_n_7\,
      S(3 downto 0) => tick_cnt_reg(19 downto 16)
    );
\tick_cnt_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \tick_cnt_reg[16]_i_1_n_6\,
      Q => tick_cnt_reg(17),
      R => \tick_cnt[0]_i_1_n_0\
    );
\tick_cnt_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \tick_cnt_reg[16]_i_1_n_5\,
      Q => tick_cnt_reg(18),
      R => \tick_cnt[0]_i_1_n_0\
    );
\tick_cnt_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \tick_cnt_reg[16]_i_1_n_4\,
      Q => tick_cnt_reg(19),
      R => \tick_cnt[0]_i_1_n_0\
    );
\tick_cnt_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \tick_cnt_reg[0]_i_2_n_6\,
      Q => tick_cnt_reg(1),
      R => \tick_cnt[0]_i_1_n_0\
    );
\tick_cnt_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \tick_cnt_reg[20]_i_1_n_7\,
      Q => tick_cnt_reg(20),
      R => \tick_cnt[0]_i_1_n_0\
    );
\tick_cnt_reg[20]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \tick_cnt_reg[16]_i_1_n_0\,
      CO(3) => \tick_cnt_reg[20]_i_1_n_0\,
      CO(2) => \tick_cnt_reg[20]_i_1_n_1\,
      CO(1) => \tick_cnt_reg[20]_i_1_n_2\,
      CO(0) => \tick_cnt_reg[20]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \tick_cnt_reg[20]_i_1_n_4\,
      O(2) => \tick_cnt_reg[20]_i_1_n_5\,
      O(1) => \tick_cnt_reg[20]_i_1_n_6\,
      O(0) => \tick_cnt_reg[20]_i_1_n_7\,
      S(3 downto 0) => tick_cnt_reg(23 downto 20)
    );
\tick_cnt_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \tick_cnt_reg[20]_i_1_n_6\,
      Q => tick_cnt_reg(21),
      R => \tick_cnt[0]_i_1_n_0\
    );
\tick_cnt_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \tick_cnt_reg[20]_i_1_n_5\,
      Q => tick_cnt_reg(22),
      R => \tick_cnt[0]_i_1_n_0\
    );
\tick_cnt_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \tick_cnt_reg[20]_i_1_n_4\,
      Q => tick_cnt_reg(23),
      R => \tick_cnt[0]_i_1_n_0\
    );
\tick_cnt_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \tick_cnt_reg[24]_i_1_n_7\,
      Q => tick_cnt_reg(24),
      R => \tick_cnt[0]_i_1_n_0\
    );
\tick_cnt_reg[24]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \tick_cnt_reg[20]_i_1_n_0\,
      CO(3) => \tick_cnt_reg[24]_i_1_n_0\,
      CO(2) => \tick_cnt_reg[24]_i_1_n_1\,
      CO(1) => \tick_cnt_reg[24]_i_1_n_2\,
      CO(0) => \tick_cnt_reg[24]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \tick_cnt_reg[24]_i_1_n_4\,
      O(2) => \tick_cnt_reg[24]_i_1_n_5\,
      O(1) => \tick_cnt_reg[24]_i_1_n_6\,
      O(0) => \tick_cnt_reg[24]_i_1_n_7\,
      S(3 downto 0) => tick_cnt_reg(27 downto 24)
    );
\tick_cnt_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \tick_cnt_reg[24]_i_1_n_6\,
      Q => tick_cnt_reg(25),
      R => \tick_cnt[0]_i_1_n_0\
    );
\tick_cnt_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \tick_cnt_reg[24]_i_1_n_5\,
      Q => tick_cnt_reg(26),
      R => \tick_cnt[0]_i_1_n_0\
    );
\tick_cnt_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \tick_cnt_reg[24]_i_1_n_4\,
      Q => tick_cnt_reg(27),
      R => \tick_cnt[0]_i_1_n_0\
    );
\tick_cnt_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \tick_cnt_reg[28]_i_1_n_7\,
      Q => tick_cnt_reg(28),
      R => \tick_cnt[0]_i_1_n_0\
    );
\tick_cnt_reg[28]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \tick_cnt_reg[24]_i_1_n_0\,
      CO(3) => \NLW_tick_cnt_reg[28]_i_1_CO_UNCONNECTED\(3),
      CO(2) => \tick_cnt_reg[28]_i_1_n_1\,
      CO(1) => \tick_cnt_reg[28]_i_1_n_2\,
      CO(0) => \tick_cnt_reg[28]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \tick_cnt_reg[28]_i_1_n_4\,
      O(2) => \tick_cnt_reg[28]_i_1_n_5\,
      O(1) => \tick_cnt_reg[28]_i_1_n_6\,
      O(0) => \tick_cnt_reg[28]_i_1_n_7\,
      S(3 downto 0) => tick_cnt_reg(31 downto 28)
    );
\tick_cnt_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \tick_cnt_reg[28]_i_1_n_6\,
      Q => tick_cnt_reg(29),
      R => \tick_cnt[0]_i_1_n_0\
    );
\tick_cnt_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \tick_cnt_reg[0]_i_2_n_5\,
      Q => tick_cnt_reg(2),
      R => \tick_cnt[0]_i_1_n_0\
    );
\tick_cnt_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \tick_cnt_reg[28]_i_1_n_5\,
      Q => tick_cnt_reg(30),
      R => \tick_cnt[0]_i_1_n_0\
    );
\tick_cnt_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \tick_cnt_reg[28]_i_1_n_4\,
      Q => tick_cnt_reg(31),
      R => \tick_cnt[0]_i_1_n_0\
    );
\tick_cnt_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \tick_cnt_reg[0]_i_2_n_4\,
      Q => tick_cnt_reg(3),
      R => \tick_cnt[0]_i_1_n_0\
    );
\tick_cnt_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \tick_cnt_reg[4]_i_1_n_7\,
      Q => tick_cnt_reg(4),
      R => \tick_cnt[0]_i_1_n_0\
    );
\tick_cnt_reg[4]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \tick_cnt_reg[0]_i_2_n_0\,
      CO(3) => \tick_cnt_reg[4]_i_1_n_0\,
      CO(2) => \tick_cnt_reg[4]_i_1_n_1\,
      CO(1) => \tick_cnt_reg[4]_i_1_n_2\,
      CO(0) => \tick_cnt_reg[4]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \tick_cnt_reg[4]_i_1_n_4\,
      O(2) => \tick_cnt_reg[4]_i_1_n_5\,
      O(1) => \tick_cnt_reg[4]_i_1_n_6\,
      O(0) => \tick_cnt_reg[4]_i_1_n_7\,
      S(3 downto 0) => tick_cnt_reg(7 downto 4)
    );
\tick_cnt_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \tick_cnt_reg[4]_i_1_n_6\,
      Q => tick_cnt_reg(5),
      R => \tick_cnt[0]_i_1_n_0\
    );
\tick_cnt_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \tick_cnt_reg[4]_i_1_n_5\,
      Q => tick_cnt_reg(6),
      R => \tick_cnt[0]_i_1_n_0\
    );
\tick_cnt_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \tick_cnt_reg[4]_i_1_n_4\,
      Q => tick_cnt_reg(7),
      R => \tick_cnt[0]_i_1_n_0\
    );
\tick_cnt_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \tick_cnt_reg[8]_i_1_n_7\,
      Q => tick_cnt_reg(8),
      R => \tick_cnt[0]_i_1_n_0\
    );
\tick_cnt_reg[8]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \tick_cnt_reg[4]_i_1_n_0\,
      CO(3) => \tick_cnt_reg[8]_i_1_n_0\,
      CO(2) => \tick_cnt_reg[8]_i_1_n_1\,
      CO(1) => \tick_cnt_reg[8]_i_1_n_2\,
      CO(0) => \tick_cnt_reg[8]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \tick_cnt_reg[8]_i_1_n_4\,
      O(2) => \tick_cnt_reg[8]_i_1_n_5\,
      O(1) => \tick_cnt_reg[8]_i_1_n_6\,
      O(0) => \tick_cnt_reg[8]_i_1_n_7\,
      S(3 downto 0) => tick_cnt_reg(11 downto 8)
    );
\tick_cnt_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \tick_cnt_reg[8]_i_1_n_6\,
      Q => tick_cnt_reg(9),
      R => \tick_cnt[0]_i_1_n_0\
    );
\total_samples_reg[0]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => total_samples_reg_reg(0),
      O => \total_samples_reg[0]_i_2_n_0\
    );
\total_samples_reg_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_samples_reg,
      D => \total_samples_reg_reg[0]_i_1_n_7\,
      Q => total_samples_reg_reg(0),
      R => wr_ptr_reg0
    );
\total_samples_reg_reg[0]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \total_samples_reg_reg[0]_i_1_n_0\,
      CO(2) => \total_samples_reg_reg[0]_i_1_n_1\,
      CO(1) => \total_samples_reg_reg[0]_i_1_n_2\,
      CO(0) => \total_samples_reg_reg[0]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0001",
      O(3) => \total_samples_reg_reg[0]_i_1_n_4\,
      O(2) => \total_samples_reg_reg[0]_i_1_n_5\,
      O(1) => \total_samples_reg_reg[0]_i_1_n_6\,
      O(0) => \total_samples_reg_reg[0]_i_1_n_7\,
      S(3 downto 1) => total_samples_reg_reg(3 downto 1),
      S(0) => \total_samples_reg[0]_i_2_n_0\
    );
\total_samples_reg_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_samples_reg,
      D => \total_samples_reg_reg[8]_i_1_n_5\,
      Q => total_samples_reg_reg(10),
      R => wr_ptr_reg0
    );
\total_samples_reg_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_samples_reg,
      D => \total_samples_reg_reg[8]_i_1_n_4\,
      Q => total_samples_reg_reg(11),
      R => wr_ptr_reg0
    );
\total_samples_reg_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_samples_reg,
      D => \total_samples_reg_reg[12]_i_1_n_7\,
      Q => total_samples_reg_reg(12),
      R => wr_ptr_reg0
    );
\total_samples_reg_reg[12]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \total_samples_reg_reg[8]_i_1_n_0\,
      CO(3) => \total_samples_reg_reg[12]_i_1_n_0\,
      CO(2) => \total_samples_reg_reg[12]_i_1_n_1\,
      CO(1) => \total_samples_reg_reg[12]_i_1_n_2\,
      CO(0) => \total_samples_reg_reg[12]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \total_samples_reg_reg[12]_i_1_n_4\,
      O(2) => \total_samples_reg_reg[12]_i_1_n_5\,
      O(1) => \total_samples_reg_reg[12]_i_1_n_6\,
      O(0) => \total_samples_reg_reg[12]_i_1_n_7\,
      S(3 downto 0) => total_samples_reg_reg(15 downto 12)
    );
\total_samples_reg_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_samples_reg,
      D => \total_samples_reg_reg[12]_i_1_n_6\,
      Q => total_samples_reg_reg(13),
      R => wr_ptr_reg0
    );
\total_samples_reg_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_samples_reg,
      D => \total_samples_reg_reg[12]_i_1_n_5\,
      Q => total_samples_reg_reg(14),
      R => wr_ptr_reg0
    );
\total_samples_reg_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_samples_reg,
      D => \total_samples_reg_reg[12]_i_1_n_4\,
      Q => total_samples_reg_reg(15),
      R => wr_ptr_reg0
    );
\total_samples_reg_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_samples_reg,
      D => \total_samples_reg_reg[16]_i_1_n_7\,
      Q => total_samples_reg_reg(16),
      R => wr_ptr_reg0
    );
\total_samples_reg_reg[16]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \total_samples_reg_reg[12]_i_1_n_0\,
      CO(3) => \total_samples_reg_reg[16]_i_1_n_0\,
      CO(2) => \total_samples_reg_reg[16]_i_1_n_1\,
      CO(1) => \total_samples_reg_reg[16]_i_1_n_2\,
      CO(0) => \total_samples_reg_reg[16]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \total_samples_reg_reg[16]_i_1_n_4\,
      O(2) => \total_samples_reg_reg[16]_i_1_n_5\,
      O(1) => \total_samples_reg_reg[16]_i_1_n_6\,
      O(0) => \total_samples_reg_reg[16]_i_1_n_7\,
      S(3 downto 0) => total_samples_reg_reg(19 downto 16)
    );
\total_samples_reg_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_samples_reg,
      D => \total_samples_reg_reg[16]_i_1_n_6\,
      Q => total_samples_reg_reg(17),
      R => wr_ptr_reg0
    );
\total_samples_reg_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_samples_reg,
      D => \total_samples_reg_reg[16]_i_1_n_5\,
      Q => total_samples_reg_reg(18),
      R => wr_ptr_reg0
    );
\total_samples_reg_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_samples_reg,
      D => \total_samples_reg_reg[16]_i_1_n_4\,
      Q => total_samples_reg_reg(19),
      R => wr_ptr_reg0
    );
\total_samples_reg_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_samples_reg,
      D => \total_samples_reg_reg[0]_i_1_n_6\,
      Q => total_samples_reg_reg(1),
      R => wr_ptr_reg0
    );
\total_samples_reg_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_samples_reg,
      D => \total_samples_reg_reg[20]_i_1_n_7\,
      Q => total_samples_reg_reg(20),
      R => wr_ptr_reg0
    );
\total_samples_reg_reg[20]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \total_samples_reg_reg[16]_i_1_n_0\,
      CO(3) => \total_samples_reg_reg[20]_i_1_n_0\,
      CO(2) => \total_samples_reg_reg[20]_i_1_n_1\,
      CO(1) => \total_samples_reg_reg[20]_i_1_n_2\,
      CO(0) => \total_samples_reg_reg[20]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \total_samples_reg_reg[20]_i_1_n_4\,
      O(2) => \total_samples_reg_reg[20]_i_1_n_5\,
      O(1) => \total_samples_reg_reg[20]_i_1_n_6\,
      O(0) => \total_samples_reg_reg[20]_i_1_n_7\,
      S(3 downto 0) => total_samples_reg_reg(23 downto 20)
    );
\total_samples_reg_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_samples_reg,
      D => \total_samples_reg_reg[20]_i_1_n_6\,
      Q => total_samples_reg_reg(21),
      R => wr_ptr_reg0
    );
\total_samples_reg_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_samples_reg,
      D => \total_samples_reg_reg[20]_i_1_n_5\,
      Q => total_samples_reg_reg(22),
      R => wr_ptr_reg0
    );
\total_samples_reg_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_samples_reg,
      D => \total_samples_reg_reg[20]_i_1_n_4\,
      Q => total_samples_reg_reg(23),
      R => wr_ptr_reg0
    );
\total_samples_reg_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_samples_reg,
      D => \total_samples_reg_reg[24]_i_1_n_7\,
      Q => total_samples_reg_reg(24),
      R => wr_ptr_reg0
    );
\total_samples_reg_reg[24]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \total_samples_reg_reg[20]_i_1_n_0\,
      CO(3) => \total_samples_reg_reg[24]_i_1_n_0\,
      CO(2) => \total_samples_reg_reg[24]_i_1_n_1\,
      CO(1) => \total_samples_reg_reg[24]_i_1_n_2\,
      CO(0) => \total_samples_reg_reg[24]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \total_samples_reg_reg[24]_i_1_n_4\,
      O(2) => \total_samples_reg_reg[24]_i_1_n_5\,
      O(1) => \total_samples_reg_reg[24]_i_1_n_6\,
      O(0) => \total_samples_reg_reg[24]_i_1_n_7\,
      S(3 downto 0) => total_samples_reg_reg(27 downto 24)
    );
\total_samples_reg_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_samples_reg,
      D => \total_samples_reg_reg[24]_i_1_n_6\,
      Q => total_samples_reg_reg(25),
      R => wr_ptr_reg0
    );
\total_samples_reg_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_samples_reg,
      D => \total_samples_reg_reg[24]_i_1_n_5\,
      Q => total_samples_reg_reg(26),
      R => wr_ptr_reg0
    );
\total_samples_reg_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_samples_reg,
      D => \total_samples_reg_reg[24]_i_1_n_4\,
      Q => total_samples_reg_reg(27),
      R => wr_ptr_reg0
    );
\total_samples_reg_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_samples_reg,
      D => \total_samples_reg_reg[28]_i_1_n_7\,
      Q => total_samples_reg_reg(28),
      R => wr_ptr_reg0
    );
\total_samples_reg_reg[28]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \total_samples_reg_reg[24]_i_1_n_0\,
      CO(3) => \NLW_total_samples_reg_reg[28]_i_1_CO_UNCONNECTED\(3),
      CO(2) => \total_samples_reg_reg[28]_i_1_n_1\,
      CO(1) => \total_samples_reg_reg[28]_i_1_n_2\,
      CO(0) => \total_samples_reg_reg[28]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \total_samples_reg_reg[28]_i_1_n_4\,
      O(2) => \total_samples_reg_reg[28]_i_1_n_5\,
      O(1) => \total_samples_reg_reg[28]_i_1_n_6\,
      O(0) => \total_samples_reg_reg[28]_i_1_n_7\,
      S(3 downto 0) => total_samples_reg_reg(31 downto 28)
    );
\total_samples_reg_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_samples_reg,
      D => \total_samples_reg_reg[28]_i_1_n_6\,
      Q => total_samples_reg_reg(29),
      R => wr_ptr_reg0
    );
\total_samples_reg_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_samples_reg,
      D => \total_samples_reg_reg[0]_i_1_n_5\,
      Q => total_samples_reg_reg(2),
      R => wr_ptr_reg0
    );
\total_samples_reg_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_samples_reg,
      D => \total_samples_reg_reg[28]_i_1_n_5\,
      Q => total_samples_reg_reg(30),
      R => wr_ptr_reg0
    );
\total_samples_reg_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_samples_reg,
      D => \total_samples_reg_reg[28]_i_1_n_4\,
      Q => total_samples_reg_reg(31),
      R => wr_ptr_reg0
    );
\total_samples_reg_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_samples_reg,
      D => \total_samples_reg_reg[0]_i_1_n_4\,
      Q => total_samples_reg_reg(3),
      R => wr_ptr_reg0
    );
\total_samples_reg_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_samples_reg,
      D => \total_samples_reg_reg[4]_i_1_n_7\,
      Q => total_samples_reg_reg(4),
      R => wr_ptr_reg0
    );
\total_samples_reg_reg[4]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \total_samples_reg_reg[0]_i_1_n_0\,
      CO(3) => \total_samples_reg_reg[4]_i_1_n_0\,
      CO(2) => \total_samples_reg_reg[4]_i_1_n_1\,
      CO(1) => \total_samples_reg_reg[4]_i_1_n_2\,
      CO(0) => \total_samples_reg_reg[4]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \total_samples_reg_reg[4]_i_1_n_4\,
      O(2) => \total_samples_reg_reg[4]_i_1_n_5\,
      O(1) => \total_samples_reg_reg[4]_i_1_n_6\,
      O(0) => \total_samples_reg_reg[4]_i_1_n_7\,
      S(3 downto 0) => total_samples_reg_reg(7 downto 4)
    );
\total_samples_reg_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_samples_reg,
      D => \total_samples_reg_reg[4]_i_1_n_6\,
      Q => total_samples_reg_reg(5),
      R => wr_ptr_reg0
    );
\total_samples_reg_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_samples_reg,
      D => \total_samples_reg_reg[4]_i_1_n_5\,
      Q => total_samples_reg_reg(6),
      R => wr_ptr_reg0
    );
\total_samples_reg_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_samples_reg,
      D => \total_samples_reg_reg[4]_i_1_n_4\,
      Q => total_samples_reg_reg(7),
      R => wr_ptr_reg0
    );
\total_samples_reg_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_samples_reg,
      D => \total_samples_reg_reg[8]_i_1_n_7\,
      Q => total_samples_reg_reg(8),
      R => wr_ptr_reg0
    );
\total_samples_reg_reg[8]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \total_samples_reg_reg[4]_i_1_n_0\,
      CO(3) => \total_samples_reg_reg[8]_i_1_n_0\,
      CO(2) => \total_samples_reg_reg[8]_i_1_n_1\,
      CO(1) => \total_samples_reg_reg[8]_i_1_n_2\,
      CO(0) => \total_samples_reg_reg[8]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \total_samples_reg_reg[8]_i_1_n_4\,
      O(2) => \total_samples_reg_reg[8]_i_1_n_5\,
      O(1) => \total_samples_reg_reg[8]_i_1_n_6\,
      O(0) => \total_samples_reg_reg[8]_i_1_n_7\,
      S(3 downto 0) => total_samples_reg_reg(11 downto 8)
    );
\total_samples_reg_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_samples_reg,
      D => \total_samples_reg_reg[8]_i_1_n_6\,
      Q => total_samples_reg_reg(9),
      R => wr_ptr_reg0
    );
\wr_ptr_reg[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => wr_ptr_reg_reg(0),
      O => \plusOp__0\(0)
    );
\wr_ptr_reg[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => wr_ptr_reg_reg(0),
      I1 => wr_ptr_reg_reg(1),
      O => \plusOp__0\(1)
    );
\wr_ptr_reg[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"6A"
    )
        port map (
      I0 => wr_ptr_reg_reg(2),
      I1 => wr_ptr_reg_reg(1),
      I2 => wr_ptr_reg_reg(0),
      O => \plusOp__0\(2)
    );
\wr_ptr_reg[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6AAA"
    )
        port map (
      I0 => wr_ptr_reg_reg(3),
      I1 => wr_ptr_reg_reg(0),
      I2 => wr_ptr_reg_reg(1),
      I3 => wr_ptr_reg_reg(2),
      O => \plusOp__0\(3)
    );
\wr_ptr_reg[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"6AAAAAAA"
    )
        port map (
      I0 => wr_ptr_reg_reg(4),
      I1 => wr_ptr_reg_reg(2),
      I2 => wr_ptr_reg_reg(1),
      I3 => wr_ptr_reg_reg(0),
      I4 => wr_ptr_reg_reg(3),
      O => \plusOp__0\(4)
    );
\wr_ptr_reg[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6AAAAAAAAAAAAAAA"
    )
        port map (
      I0 => wr_ptr_reg_reg(5),
      I1 => wr_ptr_reg_reg(3),
      I2 => wr_ptr_reg_reg(0),
      I3 => wr_ptr_reg_reg(1),
      I4 => wr_ptr_reg_reg(2),
      I5 => wr_ptr_reg_reg(4),
      O => \plusOp__0\(5)
    );
\wr_ptr_reg[6]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => wr_ptr_reg_reg(6),
      I1 => \wr_ptr_reg[7]_i_3_n_0\,
      O => \plusOp__0\(6)
    );
\wr_ptr_reg[7]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => mem_reg_r1_0_63_0_2_i_2_n_0,
      O => total_samples_reg
    );
\wr_ptr_reg[7]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"6A"
    )
        port map (
      I0 => wr_ptr_reg_reg(7),
      I1 => \wr_ptr_reg[7]_i_3_n_0\,
      I2 => wr_ptr_reg_reg(6),
      O => \plusOp__0\(7)
    );
\wr_ptr_reg[7]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => wr_ptr_reg_reg(5),
      I1 => wr_ptr_reg_reg(3),
      I2 => wr_ptr_reg_reg(0),
      I3 => wr_ptr_reg_reg(1),
      I4 => wr_ptr_reg_reg(2),
      I5 => wr_ptr_reg_reg(4),
      O => \wr_ptr_reg[7]_i_3_n_0\
    );
\wr_ptr_reg_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_samples_reg,
      D => \plusOp__0\(0),
      Q => wr_ptr_reg_reg(0),
      R => wr_ptr_reg0
    );
\wr_ptr_reg_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_samples_reg,
      D => \plusOp__0\(1),
      Q => wr_ptr_reg_reg(1),
      R => wr_ptr_reg0
    );
\wr_ptr_reg_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_samples_reg,
      D => \plusOp__0\(2),
      Q => wr_ptr_reg_reg(2),
      R => wr_ptr_reg0
    );
\wr_ptr_reg_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_samples_reg,
      D => \plusOp__0\(3),
      Q => wr_ptr_reg_reg(3),
      R => wr_ptr_reg0
    );
\wr_ptr_reg_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_samples_reg,
      D => \plusOp__0\(4),
      Q => wr_ptr_reg_reg(4),
      R => wr_ptr_reg0
    );
\wr_ptr_reg_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_samples_reg,
      D => \plusOp__0\(5),
      Q => wr_ptr_reg_reg(5),
      R => wr_ptr_reg0
    );
\wr_ptr_reg_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_samples_reg,
      D => \plusOp__0\(6),
      Q => wr_ptr_reg_reg(6),
      R => wr_ptr_reg0
    );
\wr_ptr_reg_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => total_samples_reg,
      D => \plusOp__0\(7),
      Q => wr_ptr_reg_reg(7),
      R => wr_ptr_reg0
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_ringbuf_ip_0_0_ringbuf_ip_v1_0_S_AXI is
  port (
    S_AXI_AWREADY : out STD_LOGIC;
    S_AXI_WREADY : out STD_LOGIC;
    S_AXI_ARREADY : out STD_LOGIC;
    axi_rvalid_reg_0 : out STD_LOGIC;
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    led_out : out STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_aclk : in STD_LOGIC;
    s_axi_aresetn : in STD_LOGIC;
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_wvalid : in STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    sw_in : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_araddr : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arvalid : in STD_LOGIC;
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_bready : in STD_LOGIC;
    s_axi_rready : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_ringbuf_ip_0_0_ringbuf_ip_v1_0_S_AXI : entity is "ringbuf_ip_v1_0_S_AXI";
end design_1_ringbuf_ip_0_0_ringbuf_ip_v1_0_S_AXI;

architecture STRUCTURE of design_1_ringbuf_ip_0_0_ringbuf_ip_v1_0_S_AXI is
  signal \^s_axi_arready\ : STD_LOGIC;
  signal \^s_axi_awready\ : STD_LOGIC;
  signal \^s_axi_wready\ : STD_LOGIC;
  signal aw_en_i_1_n_0 : STD_LOGIC;
  signal aw_en_reg_n_0 : STD_LOGIC;
  signal \axi_araddr[2]_i_1_n_0\ : STD_LOGIC;
  signal \axi_araddr[3]_i_1_n_0\ : STD_LOGIC;
  signal \axi_araddr[4]_i_1_n_0\ : STD_LOGIC;
  signal axi_arready0 : STD_LOGIC;
  signal axi_awaddr : STD_LOGIC_VECTOR ( 4 downto 2 );
  signal \axi_awaddr[2]_i_1_n_0\ : STD_LOGIC;
  signal \axi_awaddr[3]_i_1_n_0\ : STD_LOGIC;
  signal \axi_awaddr[4]_i_1_n_0\ : STD_LOGIC;
  signal axi_awready0 : STD_LOGIC;
  signal axi_bvalid_i_1_n_0 : STD_LOGIC;
  signal axi_rvalid_i_1_n_0 : STD_LOGIC;
  signal \^axi_rvalid_reg_0\ : STD_LOGIC;
  signal axi_wready0 : STD_LOGIC;
  signal clear_pulse_reg_i_1_n_0 : STD_LOGIC;
  signal clear_pulse_reg_reg_n_0 : STD_LOGIC;
  signal clr_ovf_pulse_reg_i_1_n_0 : STD_LOGIC;
  signal clr_ovf_pulse_reg_reg_n_0 : STD_LOGIC;
  signal ctrl_en_reg_i_1_n_0 : STD_LOGIC;
  signal ctrl_en_reg_i_2_n_0 : STD_LOGIC;
  signal ctrl_overwrite_en_reg_i_1_n_0 : STD_LOGIC;
  signal p_0_in : STD_LOGIC;
  signal p_0_in_0 : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal p_4_in : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal p_9_in : STD_LOGIC;
  signal peek_idx : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal peek_idx_reg : STD_LOGIC;
  signal period_reg : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \period_reg[15]_i_1_n_0\ : STD_LOGIC;
  signal \period_reg[23]_i_1_n_0\ : STD_LOGIC;
  signal \period_reg[31]_i_1_n_0\ : STD_LOGIC;
  signal \period_reg[31]_i_2_n_0\ : STD_LOGIC;
  signal \period_reg[7]_i_1_n_0\ : STD_LOGIC;
  signal reg_data_out : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \^s_axi_bvalid\ : STD_LOGIC;
  signal soft_trig_pulse_reg : STD_LOGIC;
  signal soft_trig_pulse_reg_i_1_n_0 : STD_LOGIC;
  signal soft_trig_pulse_reg_reg_n_0 : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \axi_araddr[4]_i_1\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of axi_arready_i_1 : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of axi_awready_i_2 : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of axi_wready_i_1 : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of clr_ovf_pulse_reg_i_2 : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \period_reg[31]_i_2\ : label is "soft_lutpair22";
begin
  S_AXI_ARREADY <= \^s_axi_arready\;
  S_AXI_AWREADY <= \^s_axi_awready\;
  S_AXI_WREADY <= \^s_axi_wready\;
  axi_rvalid_reg_0 <= \^axi_rvalid_reg_0\;
  s_axi_bvalid <= \^s_axi_bvalid\;
aw_en_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFF88880FFF8888"
    )
        port map (
      I0 => \^s_axi_bvalid\,
      I1 => s_axi_bready,
      I2 => s_axi_wvalid,
      I3 => s_axi_awvalid,
      I4 => aw_en_reg_n_0,
      I5 => \^s_axi_awready\,
      O => aw_en_i_1_n_0
    );
aw_en_reg: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => aw_en_i_1_n_0,
      Q => aw_en_reg_n_0,
      S => p_0_in
    );
\axi_araddr[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFEF0020"
    )
        port map (
      I0 => s_axi_araddr(0),
      I1 => \^s_axi_arready\,
      I2 => s_axi_arvalid,
      I3 => \^axi_rvalid_reg_0\,
      I4 => p_0_in_0(0),
      O => \axi_araddr[2]_i_1_n_0\
    );
\axi_araddr[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFEF0020"
    )
        port map (
      I0 => s_axi_araddr(1),
      I1 => \^s_axi_arready\,
      I2 => s_axi_arvalid,
      I3 => \^axi_rvalid_reg_0\,
      I4 => p_0_in_0(1),
      O => \axi_araddr[3]_i_1_n_0\
    );
\axi_araddr[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFEF0020"
    )
        port map (
      I0 => s_axi_araddr(2),
      I1 => \^s_axi_arready\,
      I2 => s_axi_arvalid,
      I3 => \^axi_rvalid_reg_0\,
      I4 => p_0_in_0(2),
      O => \axi_araddr[4]_i_1_n_0\
    );
\axi_araddr_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \axi_araddr[2]_i_1_n_0\,
      Q => p_0_in_0(0),
      R => p_0_in
    );
\axi_araddr_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \axi_araddr[3]_i_1_n_0\,
      Q => p_0_in_0(1),
      R => p_0_in
    );
\axi_araddr_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \axi_araddr[4]_i_1_n_0\,
      Q => p_0_in_0(2),
      R => p_0_in
    );
axi_arready_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"04"
    )
        port map (
      I0 => \^s_axi_arready\,
      I1 => s_axi_arvalid,
      I2 => \^axi_rvalid_reg_0\,
      O => axi_arready0
    );
axi_arready_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => axi_arready0,
      Q => \^s_axi_arready\,
      R => p_0_in
    );
\axi_awaddr[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EFFFFFFF20000000"
    )
        port map (
      I0 => s_axi_awaddr(0),
      I1 => \^s_axi_awready\,
      I2 => aw_en_reg_n_0,
      I3 => s_axi_awvalid,
      I4 => s_axi_wvalid,
      I5 => axi_awaddr(2),
      O => \axi_awaddr[2]_i_1_n_0\
    );
\axi_awaddr[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EFFFFFFF20000000"
    )
        port map (
      I0 => s_axi_awaddr(1),
      I1 => \^s_axi_awready\,
      I2 => aw_en_reg_n_0,
      I3 => s_axi_awvalid,
      I4 => s_axi_wvalid,
      I5 => axi_awaddr(3),
      O => \axi_awaddr[3]_i_1_n_0\
    );
\axi_awaddr[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EFFFFFFF20000000"
    )
        port map (
      I0 => s_axi_awaddr(2),
      I1 => \^s_axi_awready\,
      I2 => aw_en_reg_n_0,
      I3 => s_axi_awvalid,
      I4 => s_axi_wvalid,
      I5 => axi_awaddr(4),
      O => \axi_awaddr[4]_i_1_n_0\
    );
\axi_awaddr_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \axi_awaddr[2]_i_1_n_0\,
      Q => axi_awaddr(2),
      R => p_0_in
    );
\axi_awaddr_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \axi_awaddr[3]_i_1_n_0\,
      Q => axi_awaddr(3),
      R => p_0_in
    );
\axi_awaddr_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => \axi_awaddr[4]_i_1_n_0\,
      Q => axi_awaddr(4),
      R => p_0_in
    );
axi_awready_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4000"
    )
        port map (
      I0 => \^s_axi_awready\,
      I1 => aw_en_reg_n_0,
      I2 => s_axi_awvalid,
      I3 => s_axi_wvalid,
      O => axi_awready0
    );
axi_awready_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => axi_awready0,
      Q => \^s_axi_awready\,
      R => p_0_in
    );
axi_bvalid_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7444444444444444"
    )
        port map (
      I0 => s_axi_bready,
      I1 => \^s_axi_bvalid\,
      I2 => \^s_axi_awready\,
      I3 => \^s_axi_wready\,
      I4 => s_axi_wvalid,
      I5 => s_axi_awvalid,
      O => axi_bvalid_i_1_n_0
    );
axi_bvalid_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => axi_bvalid_i_1_n_0,
      Q => \^s_axi_bvalid\,
      R => p_0_in
    );
\axi_rdata_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => p_9_in,
      D => reg_data_out(0),
      Q => s_axi_rdata(0),
      R => p_0_in
    );
\axi_rdata_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => p_9_in,
      D => reg_data_out(10),
      Q => s_axi_rdata(10),
      R => p_0_in
    );
\axi_rdata_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => p_9_in,
      D => reg_data_out(11),
      Q => s_axi_rdata(11),
      R => p_0_in
    );
\axi_rdata_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => p_9_in,
      D => reg_data_out(12),
      Q => s_axi_rdata(12),
      R => p_0_in
    );
\axi_rdata_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => p_9_in,
      D => reg_data_out(13),
      Q => s_axi_rdata(13),
      R => p_0_in
    );
\axi_rdata_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => p_9_in,
      D => reg_data_out(14),
      Q => s_axi_rdata(14),
      R => p_0_in
    );
\axi_rdata_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => p_9_in,
      D => reg_data_out(15),
      Q => s_axi_rdata(15),
      R => p_0_in
    );
\axi_rdata_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => p_9_in,
      D => reg_data_out(16),
      Q => s_axi_rdata(16),
      R => p_0_in
    );
\axi_rdata_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => p_9_in,
      D => reg_data_out(17),
      Q => s_axi_rdata(17),
      R => p_0_in
    );
\axi_rdata_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => p_9_in,
      D => reg_data_out(18),
      Q => s_axi_rdata(18),
      R => p_0_in
    );
\axi_rdata_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => p_9_in,
      D => reg_data_out(19),
      Q => s_axi_rdata(19),
      R => p_0_in
    );
\axi_rdata_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => p_9_in,
      D => reg_data_out(1),
      Q => s_axi_rdata(1),
      R => p_0_in
    );
\axi_rdata_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => p_9_in,
      D => reg_data_out(20),
      Q => s_axi_rdata(20),
      R => p_0_in
    );
\axi_rdata_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => p_9_in,
      D => reg_data_out(21),
      Q => s_axi_rdata(21),
      R => p_0_in
    );
\axi_rdata_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => p_9_in,
      D => reg_data_out(22),
      Q => s_axi_rdata(22),
      R => p_0_in
    );
\axi_rdata_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => p_9_in,
      D => reg_data_out(23),
      Q => s_axi_rdata(23),
      R => p_0_in
    );
\axi_rdata_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => p_9_in,
      D => reg_data_out(24),
      Q => s_axi_rdata(24),
      R => p_0_in
    );
\axi_rdata_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => p_9_in,
      D => reg_data_out(25),
      Q => s_axi_rdata(25),
      R => p_0_in
    );
\axi_rdata_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => p_9_in,
      D => reg_data_out(26),
      Q => s_axi_rdata(26),
      R => p_0_in
    );
\axi_rdata_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => p_9_in,
      D => reg_data_out(27),
      Q => s_axi_rdata(27),
      R => p_0_in
    );
\axi_rdata_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => p_9_in,
      D => reg_data_out(28),
      Q => s_axi_rdata(28),
      R => p_0_in
    );
\axi_rdata_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => p_9_in,
      D => reg_data_out(29),
      Q => s_axi_rdata(29),
      R => p_0_in
    );
\axi_rdata_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => p_9_in,
      D => reg_data_out(2),
      Q => s_axi_rdata(2),
      R => p_0_in
    );
\axi_rdata_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => p_9_in,
      D => reg_data_out(30),
      Q => s_axi_rdata(30),
      R => p_0_in
    );
\axi_rdata_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => p_9_in,
      D => reg_data_out(31),
      Q => s_axi_rdata(31),
      R => p_0_in
    );
\axi_rdata_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => p_9_in,
      D => reg_data_out(3),
      Q => s_axi_rdata(3),
      R => p_0_in
    );
\axi_rdata_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => p_9_in,
      D => reg_data_out(4),
      Q => s_axi_rdata(4),
      R => p_0_in
    );
\axi_rdata_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => p_9_in,
      D => reg_data_out(5),
      Q => s_axi_rdata(5),
      R => p_0_in
    );
\axi_rdata_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => p_9_in,
      D => reg_data_out(6),
      Q => s_axi_rdata(6),
      R => p_0_in
    );
\axi_rdata_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => p_9_in,
      D => reg_data_out(7),
      Q => s_axi_rdata(7),
      R => p_0_in
    );
\axi_rdata_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => p_9_in,
      D => reg_data_out(8),
      Q => s_axi_rdata(8),
      R => p_0_in
    );
\axi_rdata_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => p_9_in,
      D => reg_data_out(9),
      Q => s_axi_rdata(9),
      R => p_0_in
    );
axi_rvalid_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0F88"
    )
        port map (
      I0 => s_axi_arvalid,
      I1 => \^s_axi_arready\,
      I2 => s_axi_rready,
      I3 => \^axi_rvalid_reg_0\,
      O => axi_rvalid_i_1_n_0
    );
axi_rvalid_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => axi_rvalid_i_1_n_0,
      Q => \^axi_rvalid_reg_0\,
      R => p_0_in
    );
axi_wready_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4000"
    )
        port map (
      I0 => \^s_axi_wready\,
      I1 => aw_en_reg_n_0,
      I2 => s_axi_awvalid,
      I3 => s_axi_wvalid,
      O => axi_wready0
    );
axi_wready_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => axi_wready0,
      Q => \^s_axi_wready\,
      R => p_0_in
    );
clear_pulse_reg_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000100000"
    )
        port map (
      I0 => axi_awaddr(3),
      I1 => axi_awaddr(4),
      I2 => s_axi_wstrb(0),
      I3 => axi_awaddr(2),
      I4 => s_axi_wdata(1),
      I5 => soft_trig_pulse_reg,
      O => clear_pulse_reg_i_1_n_0
    );
clear_pulse_reg_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => clear_pulse_reg_i_1_n_0,
      Q => clear_pulse_reg_reg_n_0,
      R => '0'
    );
clr_ovf_pulse_reg_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000100000"
    )
        port map (
      I0 => axi_awaddr(3),
      I1 => axi_awaddr(4),
      I2 => s_axi_wstrb(0),
      I3 => axi_awaddr(2),
      I4 => s_axi_wdata(3),
      I5 => soft_trig_pulse_reg,
      O => clr_ovf_pulse_reg_i_1_n_0
    );
clr_ovf_pulse_reg_i_2: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFFFFFF"
    )
        port map (
      I0 => s_axi_aresetn,
      I1 => s_axi_awvalid,
      I2 => s_axi_wvalid,
      I3 => \^s_axi_wready\,
      I4 => \^s_axi_awready\,
      O => soft_trig_pulse_reg
    );
clr_ovf_pulse_reg_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => clr_ovf_pulse_reg_i_1_n_0,
      Q => clr_ovf_pulse_reg_reg_n_0,
      R => '0'
    );
ctrl_en_reg_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FB08"
    )
        port map (
      I0 => s_axi_wdata(0),
      I1 => \period_reg[31]_i_2_n_0\,
      I2 => ctrl_en_reg_i_2_n_0,
      I3 => p_4_in(0),
      O => ctrl_en_reg_i_1_n_0
    );
ctrl_en_reg_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFEF"
    )
        port map (
      I0 => axi_awaddr(3),
      I1 => axi_awaddr(4),
      I2 => s_axi_wstrb(0),
      I3 => axi_awaddr(2),
      O => ctrl_en_reg_i_2_n_0
    );
ctrl_en_reg_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => ctrl_en_reg_i_1_n_0,
      Q => p_4_in(0),
      R => p_0_in
    );
ctrl_overwrite_en_reg_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FB08"
    )
        port map (
      I0 => s_axi_wdata(2),
      I1 => \period_reg[31]_i_2_n_0\,
      I2 => ctrl_en_reg_i_2_n_0,
      I3 => p_4_in(2),
      O => ctrl_overwrite_en_reg_i_1_n_0
    );
ctrl_overwrite_en_reg_reg: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => ctrl_overwrite_en_reg_i_1_n_0,
      Q => p_4_in(2),
      S => p_0_in
    );
\peek_idx_reg[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"40000000"
    )
        port map (
      I0 => axi_awaddr(3),
      I1 => s_axi_wstrb(0),
      I2 => axi_awaddr(4),
      I3 => \period_reg[31]_i_2_n_0\,
      I4 => axi_awaddr(2),
      O => peek_idx_reg
    );
\peek_idx_reg_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => peek_idx_reg,
      D => s_axi_wdata(0),
      Q => peek_idx(0),
      R => p_0_in
    );
\peek_idx_reg_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => peek_idx_reg,
      D => s_axi_wdata(1),
      Q => peek_idx(1),
      R => p_0_in
    );
\peek_idx_reg_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => peek_idx_reg,
      D => s_axi_wdata(2),
      Q => peek_idx(2),
      R => p_0_in
    );
\peek_idx_reg_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => peek_idx_reg,
      D => s_axi_wdata(3),
      Q => peek_idx(3),
      R => p_0_in
    );
\peek_idx_reg_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => peek_idx_reg,
      D => s_axi_wdata(4),
      Q => peek_idx(4),
      R => p_0_in
    );
\peek_idx_reg_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => peek_idx_reg,
      D => s_axi_wdata(5),
      Q => peek_idx(5),
      R => p_0_in
    );
\peek_idx_reg_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => peek_idx_reg,
      D => s_axi_wdata(6),
      Q => peek_idx(6),
      R => p_0_in
    );
\peek_idx_reg_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => peek_idx_reg,
      D => s_axi_wdata(7),
      Q => peek_idx(7),
      R => p_0_in
    );
\period_reg[15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000080"
    )
        port map (
      I0 => s_axi_wstrb(1),
      I1 => axi_awaddr(2),
      I2 => \period_reg[31]_i_2_n_0\,
      I3 => axi_awaddr(4),
      I4 => axi_awaddr(3),
      O => \period_reg[15]_i_1_n_0\
    );
\period_reg[23]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000080"
    )
        port map (
      I0 => s_axi_wstrb(2),
      I1 => axi_awaddr(2),
      I2 => \period_reg[31]_i_2_n_0\,
      I3 => axi_awaddr(4),
      I4 => axi_awaddr(3),
      O => \period_reg[23]_i_1_n_0\
    );
\period_reg[31]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000080"
    )
        port map (
      I0 => s_axi_wstrb(3),
      I1 => axi_awaddr(2),
      I2 => \period_reg[31]_i_2_n_0\,
      I3 => axi_awaddr(4),
      I4 => axi_awaddr(3),
      O => \period_reg[31]_i_1_n_0\
    );
\period_reg[31]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => \^s_axi_awready\,
      I1 => \^s_axi_wready\,
      I2 => s_axi_wvalid,
      I3 => s_axi_awvalid,
      O => \period_reg[31]_i_2_n_0\
    );
\period_reg[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000080"
    )
        port map (
      I0 => s_axi_wstrb(0),
      I1 => axi_awaddr(2),
      I2 => \period_reg[31]_i_2_n_0\,
      I3 => axi_awaddr(4),
      I4 => axi_awaddr(3),
      O => \period_reg[7]_i_1_n_0\
    );
\period_reg_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \period_reg[7]_i_1_n_0\,
      D => s_axi_wdata(0),
      Q => period_reg(0),
      R => p_0_in
    );
\period_reg_reg[10]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => s_axi_aclk,
      CE => \period_reg[15]_i_1_n_0\,
      D => s_axi_wdata(10),
      Q => period_reg(10),
      S => p_0_in
    );
\period_reg_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \period_reg[15]_i_1_n_0\,
      D => s_axi_wdata(11),
      Q => period_reg(11),
      R => p_0_in
    );
\period_reg_reg[12]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => s_axi_aclk,
      CE => \period_reg[15]_i_1_n_0\,
      D => s_axi_wdata(12),
      Q => period_reg(12),
      S => p_0_in
    );
\period_reg_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \period_reg[15]_i_1_n_0\,
      D => s_axi_wdata(13),
      Q => period_reg(13),
      R => p_0_in
    );
\period_reg_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \period_reg[15]_i_1_n_0\,
      D => s_axi_wdata(14),
      Q => period_reg(14),
      R => p_0_in
    );
\period_reg_reg[15]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => s_axi_aclk,
      CE => \period_reg[15]_i_1_n_0\,
      D => s_axi_wdata(15),
      Q => period_reg(15),
      S => p_0_in
    );
\period_reg_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \period_reg[23]_i_1_n_0\,
      D => s_axi_wdata(16),
      Q => period_reg(16),
      R => p_0_in
    );
\period_reg_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \period_reg[23]_i_1_n_0\,
      D => s_axi_wdata(17),
      Q => period_reg(17),
      R => p_0_in
    );
\period_reg_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \period_reg[23]_i_1_n_0\,
      D => s_axi_wdata(18),
      Q => period_reg(18),
      R => p_0_in
    );
\period_reg_reg[19]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => s_axi_aclk,
      CE => \period_reg[23]_i_1_n_0\,
      D => s_axi_wdata(19),
      Q => period_reg(19),
      S => p_0_in
    );
\period_reg_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \period_reg[7]_i_1_n_0\,
      D => s_axi_wdata(1),
      Q => period_reg(1),
      R => p_0_in
    );
\period_reg_reg[20]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => s_axi_aclk,
      CE => \period_reg[23]_i_1_n_0\,
      D => s_axi_wdata(20),
      Q => period_reg(20),
      S => p_0_in
    );
\period_reg_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \period_reg[23]_i_1_n_0\,
      D => s_axi_wdata(21),
      Q => period_reg(21),
      R => p_0_in
    );
\period_reg_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \period_reg[23]_i_1_n_0\,
      D => s_axi_wdata(22),
      Q => period_reg(22),
      R => p_0_in
    );
\period_reg_reg[23]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => s_axi_aclk,
      CE => \period_reg[23]_i_1_n_0\,
      D => s_axi_wdata(23),
      Q => period_reg(23),
      S => p_0_in
    );
\period_reg_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \period_reg[31]_i_1_n_0\,
      D => s_axi_wdata(24),
      Q => period_reg(24),
      R => p_0_in
    );
\period_reg_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \period_reg[31]_i_1_n_0\,
      D => s_axi_wdata(25),
      Q => period_reg(25),
      R => p_0_in
    );
\period_reg_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \period_reg[31]_i_1_n_0\,
      D => s_axi_wdata(26),
      Q => period_reg(26),
      R => p_0_in
    );
\period_reg_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \period_reg[31]_i_1_n_0\,
      D => s_axi_wdata(27),
      Q => period_reg(27),
      R => p_0_in
    );
\period_reg_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \period_reg[31]_i_1_n_0\,
      D => s_axi_wdata(28),
      Q => period_reg(28),
      R => p_0_in
    );
\period_reg_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \period_reg[31]_i_1_n_0\,
      D => s_axi_wdata(29),
      Q => period_reg(29),
      R => p_0_in
    );
\period_reg_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \period_reg[7]_i_1_n_0\,
      D => s_axi_wdata(2),
      Q => period_reg(2),
      R => p_0_in
    );
\period_reg_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \period_reg[31]_i_1_n_0\,
      D => s_axi_wdata(30),
      Q => period_reg(30),
      R => p_0_in
    );
\period_reg_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \period_reg[31]_i_1_n_0\,
      D => s_axi_wdata(31),
      Q => period_reg(31),
      R => p_0_in
    );
\period_reg_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \period_reg[7]_i_1_n_0\,
      D => s_axi_wdata(3),
      Q => period_reg(3),
      R => p_0_in
    );
\period_reg_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \period_reg[7]_i_1_n_0\,
      D => s_axi_wdata(4),
      Q => period_reg(4),
      R => p_0_in
    );
\period_reg_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \period_reg[7]_i_1_n_0\,
      D => s_axi_wdata(5),
      Q => period_reg(5),
      R => p_0_in
    );
\period_reg_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \period_reg[7]_i_1_n_0\,
      D => s_axi_wdata(6),
      Q => period_reg(6),
      R => p_0_in
    );
\period_reg_reg[7]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => s_axi_aclk,
      CE => \period_reg[7]_i_1_n_0\,
      D => s_axi_wdata(7),
      Q => period_reg(7),
      S => p_0_in
    );
\period_reg_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => \period_reg[15]_i_1_n_0\,
      D => s_axi_wdata(8),
      Q => period_reg(8),
      R => p_0_in
    );
\period_reg_reg[9]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => s_axi_aclk,
      CE => \period_reg[15]_i_1_n_0\,
      D => s_axi_wdata(9),
      Q => period_reg(9),
      S => p_0_in
    );
soft_trig_pulse_reg_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000100000"
    )
        port map (
      I0 => axi_awaddr(3),
      I1 => axi_awaddr(4),
      I2 => s_axi_wstrb(0),
      I3 => axi_awaddr(2),
      I4 => s_axi_wdata(4),
      I5 => soft_trig_pulse_reg,
      O => soft_trig_pulse_reg_i_1_n_0
    );
soft_trig_pulse_reg_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s_axi_aclk,
      CE => '1',
      D => soft_trig_pulse_reg_i_1_n_0,
      Q => soft_trig_pulse_reg_reg_n_0,
      R => '0'
    );
u_ringbuf_core: entity work.design_1_ringbuf_ip_0_0_ringbuf_core
     port map (
      D(31 downto 0) => reg_data_out(31 downto 0),
      E(0) => p_9_in,
      Q(7 downto 0) => peek_idx(7 downto 0),
      SR(0) => p_0_in,
      \axi_rdata_reg[0]\ => \^axi_rvalid_reg_0\,
      \axi_rdata_reg[0]_0\ => \^s_axi_arready\,
      \axi_rdata_reg[31]\(31 downto 0) => period_reg(31 downto 0),
      led_out(3 downto 0) => led_out(3 downto 0),
      \ovf_cnt_reg_reg[0]_0\ => clear_pulse_reg_reg_n_0,
      \ovf_cnt_reg_reg[0]_1\ => clr_ovf_pulse_reg_reg_n_0,
      \ovf_cnt_reg_reg[15]_0\ => soft_trig_pulse_reg_reg_n_0,
      p_0_in_0(2 downto 0) => p_0_in_0(2 downto 0),
      p_4_in(1) => p_4_in(2),
      p_4_in(0) => p_4_in(0),
      s_axi_aclk => s_axi_aclk,
      s_axi_aresetn => s_axi_aresetn,
      s_axi_arvalid => s_axi_arvalid,
      sw_in(3 downto 0) => sw_in(3 downto 0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_ringbuf_ip_0_0_ringbuf_ip_v1_0 is
  port (
    S_AXI_AWREADY : out STD_LOGIC;
    S_AXI_WREADY : out STD_LOGIC;
    S_AXI_ARREADY : out STD_LOGIC;
    axi_rvalid_reg : out STD_LOGIC;
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    led_out : out STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_aclk : in STD_LOGIC;
    s_axi_aresetn : in STD_LOGIC;
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_wvalid : in STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    sw_in : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_araddr : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arvalid : in STD_LOGIC;
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_bready : in STD_LOGIC;
    s_axi_rready : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_ringbuf_ip_0_0_ringbuf_ip_v1_0 : entity is "ringbuf_ip_v1_0";
end design_1_ringbuf_ip_0_0_ringbuf_ip_v1_0;

architecture STRUCTURE of design_1_ringbuf_ip_0_0_ringbuf_ip_v1_0 is
begin
ringbuf_ip_v1_0_S_AXI_inst: entity work.design_1_ringbuf_ip_0_0_ringbuf_ip_v1_0_S_AXI
     port map (
      S_AXI_ARREADY => S_AXI_ARREADY,
      S_AXI_AWREADY => S_AXI_AWREADY,
      S_AXI_WREADY => S_AXI_WREADY,
      axi_rvalid_reg_0 => axi_rvalid_reg,
      led_out(3 downto 0) => led_out(3 downto 0),
      s_axi_aclk => s_axi_aclk,
      s_axi_araddr(2 downto 0) => s_axi_araddr(2 downto 0),
      s_axi_aresetn => s_axi_aresetn,
      s_axi_arvalid => s_axi_arvalid,
      s_axi_awaddr(2 downto 0) => s_axi_awaddr(2 downto 0),
      s_axi_awvalid => s_axi_awvalid,
      s_axi_bready => s_axi_bready,
      s_axi_bvalid => s_axi_bvalid,
      s_axi_rdata(31 downto 0) => s_axi_rdata(31 downto 0),
      s_axi_rready => s_axi_rready,
      s_axi_wdata(31 downto 0) => s_axi_wdata(31 downto 0),
      s_axi_wstrb(3 downto 0) => s_axi_wstrb(3 downto 0),
      s_axi_wvalid => s_axi_wvalid,
      sw_in(3 downto 0) => sw_in(3 downto 0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_ringbuf_ip_0_0 is
  port (
    sw_in : in STD_LOGIC_VECTOR ( 3 downto 0 );
    led_out : out STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_aclk : in STD_LOGIC;
    s_axi_aresetn : in STD_LOGIC;
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 4 downto 0 );
    s_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_awready : out STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_wvalid : in STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    s_axi_araddr : in STD_LOGIC_VECTOR ( 4 downto 0 );
    s_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arvalid : in STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rvalid : out STD_LOGIC;
    s_axi_rready : in STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of design_1_ringbuf_ip_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_1_ringbuf_ip_0_0 : entity is "design_1_ringbuf_ip_0_0,ringbuf_ip_v1_0,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of design_1_ringbuf_ip_0_0 : entity is "yes";
  attribute ip_definition_source : string;
  attribute ip_definition_source of design_1_ringbuf_ip_0_0 : entity is "package_project";
  attribute x_core_info : string;
  attribute x_core_info of design_1_ringbuf_ip_0_0 : entity is "ringbuf_ip_v1_0,Vivado 2022.2";
end design_1_ringbuf_ip_0_0;

architecture STRUCTURE of design_1_ringbuf_ip_0_0 is
  signal \<const0>\ : STD_LOGIC;
  attribute x_interface_info : string;
  attribute x_interface_info of s_axi_aclk : signal is "xilinx.com:signal:clock:1.0 s_axi_aclk CLK";
  attribute x_interface_parameter : string;
  attribute x_interface_parameter of s_axi_aclk : signal is "XIL_INTERFACENAME s_axi_aclk, ASSOCIATED_BUSIF S_AXI, ASSOCIATED_RESET s_axi_aresetn, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0";
  attribute x_interface_info of s_axi_aresetn : signal is "xilinx.com:signal:reset:1.0 s_axi_aresetn RST";
  attribute x_interface_parameter of s_axi_aresetn : signal is "XIL_INTERFACENAME s_axi_aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute x_interface_info of s_axi_arready : signal is "xilinx.com:interface:aximm:1.0 S_AXI ARREADY";
  attribute x_interface_info of s_axi_arvalid : signal is "xilinx.com:interface:aximm:1.0 S_AXI ARVALID";
  attribute x_interface_info of s_axi_awready : signal is "xilinx.com:interface:aximm:1.0 S_AXI AWREADY";
  attribute x_interface_info of s_axi_awvalid : signal is "xilinx.com:interface:aximm:1.0 S_AXI AWVALID";
  attribute x_interface_info of s_axi_bready : signal is "xilinx.com:interface:aximm:1.0 S_AXI BREADY";
  attribute x_interface_info of s_axi_bvalid : signal is "xilinx.com:interface:aximm:1.0 S_AXI BVALID";
  attribute x_interface_info of s_axi_rready : signal is "xilinx.com:interface:aximm:1.0 S_AXI RREADY";
  attribute x_interface_info of s_axi_rvalid : signal is "xilinx.com:interface:aximm:1.0 S_AXI RVALID";
  attribute x_interface_info of s_axi_wready : signal is "xilinx.com:interface:aximm:1.0 S_AXI WREADY";
  attribute x_interface_info of s_axi_wvalid : signal is "xilinx.com:interface:aximm:1.0 S_AXI WVALID";
  attribute x_interface_info of s_axi_araddr : signal is "xilinx.com:interface:aximm:1.0 S_AXI ARADDR";
  attribute x_interface_info of s_axi_arprot : signal is "xilinx.com:interface:aximm:1.0 S_AXI ARPROT";
  attribute x_interface_info of s_axi_awaddr : signal is "xilinx.com:interface:aximm:1.0 S_AXI AWADDR";
  attribute x_interface_parameter of s_axi_awaddr : signal is "XIL_INTERFACENAME S_AXI, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 100000000, ID_WIDTH 0, ADDR_WIDTH 5, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 1, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0";
  attribute x_interface_info of s_axi_awprot : signal is "xilinx.com:interface:aximm:1.0 S_AXI AWPROT";
  attribute x_interface_info of s_axi_bresp : signal is "xilinx.com:interface:aximm:1.0 S_AXI BRESP";
  attribute x_interface_info of s_axi_rdata : signal is "xilinx.com:interface:aximm:1.0 S_AXI RDATA";
  attribute x_interface_info of s_axi_rresp : signal is "xilinx.com:interface:aximm:1.0 S_AXI RRESP";
  attribute x_interface_info of s_axi_wdata : signal is "xilinx.com:interface:aximm:1.0 S_AXI WDATA";
  attribute x_interface_info of s_axi_wstrb : signal is "xilinx.com:interface:aximm:1.0 S_AXI WSTRB";
begin
  s_axi_bresp(1) <= \<const0>\;
  s_axi_bresp(0) <= \<const0>\;
  s_axi_rresp(1) <= \<const0>\;
  s_axi_rresp(0) <= \<const0>\;
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
U0: entity work.design_1_ringbuf_ip_0_0_ringbuf_ip_v1_0
     port map (
      S_AXI_ARREADY => s_axi_arready,
      S_AXI_AWREADY => s_axi_awready,
      S_AXI_WREADY => s_axi_wready,
      axi_rvalid_reg => s_axi_rvalid,
      led_out(3 downto 0) => led_out(3 downto 0),
      s_axi_aclk => s_axi_aclk,
      s_axi_araddr(2 downto 0) => s_axi_araddr(4 downto 2),
      s_axi_aresetn => s_axi_aresetn,
      s_axi_arvalid => s_axi_arvalid,
      s_axi_awaddr(2 downto 0) => s_axi_awaddr(4 downto 2),
      s_axi_awvalid => s_axi_awvalid,
      s_axi_bready => s_axi_bready,
      s_axi_bvalid => s_axi_bvalid,
      s_axi_rdata(31 downto 0) => s_axi_rdata(31 downto 0),
      s_axi_rready => s_axi_rready,
      s_axi_wdata(31 downto 0) => s_axi_wdata(31 downto 0),
      s_axi_wstrb(3 downto 0) => s_axi_wstrb(3 downto 0),
      s_axi_wvalid => s_axi_wvalid,
      sw_in(3 downto 0) => sw_in(3 downto 0)
    );
end STRUCTURE;
