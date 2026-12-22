// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Fri Dec 18 16:17:38 2026
// Host        : MSI running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/PC/Downloads/KTHP_TKHTN/02_Vivado_SoC_MicroBlaze_XSA/ringbuf_soc.gen/sources_1/bd/design_1/ip/design_1_ringbuf_ip_0_0/design_1_ringbuf_ip_0_0_sim_netlist.v
// Design      : design_1_ringbuf_ip_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a35ticsg324-1L
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_1_ringbuf_ip_0_0,ringbuf_ip_v1_0,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* ip_definition_source = "package_project" *) 
(* x_core_info = "ringbuf_ip_v1_0,Vivado 2022.2" *) 
(* NotValidForBitStream *)
module design_1_ringbuf_ip_0_0
   (sw_in,
    led_out,
    s_axi_aclk,
    s_axi_aresetn,
    s_axi_awaddr,
    s_axi_awprot,
    s_axi_awvalid,
    s_axi_awready,
    s_axi_wdata,
    s_axi_wstrb,
    s_axi_wvalid,
    s_axi_wready,
    s_axi_bresp,
    s_axi_bvalid,
    s_axi_bready,
    s_axi_araddr,
    s_axi_arprot,
    s_axi_arvalid,
    s_axi_arready,
    s_axi_rdata,
    s_axi_rresp,
    s_axi_rvalid,
    s_axi_rready);
  input [3:0]sw_in;
  output [3:0]led_out;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 s_axi_aclk CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME s_axi_aclk, ASSOCIATED_BUSIF S_AXI, ASSOCIATED_RESET s_axi_aresetn, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0" *) input s_axi_aclk;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 s_axi_aresetn RST" *) (* x_interface_parameter = "XIL_INTERFACENAME s_axi_aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input s_axi_aresetn;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S_AXI AWADDR" *) (* x_interface_parameter = "XIL_INTERFACENAME S_AXI, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 100000000, ID_WIDTH 0, ADDR_WIDTH 5, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 1, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *) input [4:0]s_axi_awaddr;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S_AXI AWPROT" *) input [2:0]s_axi_awprot;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S_AXI AWVALID" *) input s_axi_awvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S_AXI AWREADY" *) output s_axi_awready;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S_AXI WDATA" *) input [31:0]s_axi_wdata;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S_AXI WSTRB" *) input [3:0]s_axi_wstrb;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S_AXI WVALID" *) input s_axi_wvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S_AXI WREADY" *) output s_axi_wready;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S_AXI BRESP" *) output [1:0]s_axi_bresp;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S_AXI BVALID" *) output s_axi_bvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S_AXI BREADY" *) input s_axi_bready;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S_AXI ARADDR" *) input [4:0]s_axi_araddr;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S_AXI ARPROT" *) input [2:0]s_axi_arprot;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S_AXI ARVALID" *) input s_axi_arvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S_AXI ARREADY" *) output s_axi_arready;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S_AXI RDATA" *) output [31:0]s_axi_rdata;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S_AXI RRESP" *) output [1:0]s_axi_rresp;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S_AXI RVALID" *) output s_axi_rvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S_AXI RREADY" *) input s_axi_rready;

  wire \<const0> ;
  wire [3:0]led_out;
  wire s_axi_aclk;
  wire [4:0]s_axi_araddr;
  wire s_axi_aresetn;
  wire s_axi_arready;
  wire s_axi_arvalid;
  wire [4:0]s_axi_awaddr;
  wire s_axi_awready;
  wire s_axi_awvalid;
  wire s_axi_bready;
  wire s_axi_bvalid;
  wire [31:0]s_axi_rdata;
  wire s_axi_rready;
  wire s_axi_rvalid;
  wire [31:0]s_axi_wdata;
  wire s_axi_wready;
  wire [3:0]s_axi_wstrb;
  wire s_axi_wvalid;
  wire [3:0]sw_in;

  assign s_axi_bresp[1] = \<const0> ;
  assign s_axi_bresp[0] = \<const0> ;
  assign s_axi_rresp[1] = \<const0> ;
  assign s_axi_rresp[0] = \<const0> ;
  GND GND
       (.G(\<const0> ));
  design_1_ringbuf_ip_0_0_ringbuf_ip_v1_0 U0
       (.S_AXI_ARREADY(s_axi_arready),
        .S_AXI_AWREADY(s_axi_awready),
        .S_AXI_WREADY(s_axi_wready),
        .axi_rvalid_reg(s_axi_rvalid),
        .led_out(led_out),
        .s_axi_aclk(s_axi_aclk),
        .s_axi_araddr(s_axi_araddr[4:2]),
        .s_axi_aresetn(s_axi_aresetn),
        .s_axi_arvalid(s_axi_arvalid),
        .s_axi_awaddr(s_axi_awaddr[4:2]),
        .s_axi_awvalid(s_axi_awvalid),
        .s_axi_bready(s_axi_bready),
        .s_axi_bvalid(s_axi_bvalid),
        .s_axi_rdata(s_axi_rdata),
        .s_axi_rready(s_axi_rready),
        .s_axi_wdata(s_axi_wdata),
        .s_axi_wstrb(s_axi_wstrb),
        .s_axi_wvalid(s_axi_wvalid),
        .sw_in(sw_in));
endmodule

(* ORIG_REF_NAME = "ringbuf_core" *) 
module design_1_ringbuf_ip_0_0_ringbuf_core
   (led_out,
    D,
    E,
    SR,
    s_axi_aclk,
    Q,
    \axi_rdata_reg[31] ,
    \ovf_cnt_reg_reg[15]_0 ,
    s_axi_aresetn,
    \ovf_cnt_reg_reg[0]_0 ,
    \ovf_cnt_reg_reg[0]_1 ,
    p_0_in_0,
    p_4_in,
    \axi_rdata_reg[0] ,
    s_axi_arvalid,
    \axi_rdata_reg[0]_0 ,
    sw_in);
  output [3:0]led_out;
  output [31:0]D;
  output [0:0]E;
  output [0:0]SR;
  input s_axi_aclk;
  input [7:0]Q;
  input [31:0]\axi_rdata_reg[31] ;
  input \ovf_cnt_reg_reg[15]_0 ;
  input s_axi_aresetn;
  input \ovf_cnt_reg_reg[0]_0 ;
  input \ovf_cnt_reg_reg[0]_1 ;
  input [2:0]p_0_in_0;
  input [1:0]p_4_in;
  input \axi_rdata_reg[0] ;
  input s_axi_arvalid;
  input \axi_rdata_reg[0]_0 ;
  input [3:0]sw_in;

  wire [31:0]D;
  wire [0:0]E;
  wire [7:0]Q;
  wire [0:0]SR;
  wire \axi_rdata[0]_i_2_n_0 ;
  wire \axi_rdata[0]_i_3_n_0 ;
  wire \axi_rdata[0]_i_4_n_0 ;
  wire \axi_rdata[10]_i_2_n_0 ;
  wire \axi_rdata[11]_i_2_n_0 ;
  wire \axi_rdata[12]_i_2_n_0 ;
  wire \axi_rdata[13]_i_2_n_0 ;
  wire \axi_rdata[14]_i_2_n_0 ;
  wire \axi_rdata[15]_i_2_n_0 ;
  wire \axi_rdata[16]_i_2_n_0 ;
  wire \axi_rdata[17]_i_2_n_0 ;
  wire \axi_rdata[18]_i_2_n_0 ;
  wire \axi_rdata[19]_i_2_n_0 ;
  wire \axi_rdata[1]_i_2_n_0 ;
  wire \axi_rdata[1]_i_3_n_0 ;
  wire \axi_rdata[20]_i_2_n_0 ;
  wire \axi_rdata[21]_i_2_n_0 ;
  wire \axi_rdata[22]_i_2_n_0 ;
  wire \axi_rdata[23]_i_2_n_0 ;
  wire \axi_rdata[24]_i_2_n_0 ;
  wire \axi_rdata[25]_i_2_n_0 ;
  wire \axi_rdata[26]_i_2_n_0 ;
  wire \axi_rdata[27]_i_2_n_0 ;
  wire \axi_rdata[2]_i_2_n_0 ;
  wire \axi_rdata[2]_i_3_n_0 ;
  wire \axi_rdata[2]_i_4_n_0 ;
  wire \axi_rdata[3]_i_2_n_0 ;
  wire \axi_rdata[3]_i_3_n_0 ;
  wire \axi_rdata[4]_i_2_n_0 ;
  wire \axi_rdata[5]_i_2_n_0 ;
  wire \axi_rdata[6]_i_2_n_0 ;
  wire \axi_rdata[7]_i_2_n_0 ;
  wire \axi_rdata[8]_i_2_n_0 ;
  wire \axi_rdata[8]_i_3_n_0 ;
  wire \axi_rdata[9]_i_2_n_0 ;
  wire \axi_rdata_reg[0] ;
  wire \axi_rdata_reg[0]_0 ;
  wire [31:0]\axi_rdata_reg[31] ;
  wire count_reg;
  wire \count_reg[0]_i_1_n_0 ;
  wire \count_reg[4]_i_2_n_0 ;
  wire \count_reg[4]_i_3_n_0 ;
  wire \count_reg[4]_i_4_n_0 ;
  wire \count_reg[4]_i_5_n_0 ;
  wire \count_reg[4]_i_6_n_0 ;
  wire \count_reg[4]_i_7_n_0 ;
  wire \count_reg[4]_i_8_n_0 ;
  wire \count_reg[8]_i_4_n_0 ;
  wire \count_reg[8]_i_5_n_0 ;
  wire \count_reg[8]_i_6_n_0 ;
  wire \count_reg[8]_i_7_n_0 ;
  wire \count_reg[8]_i_8_n_0 ;
  wire \count_reg[8]_i_9_n_0 ;
  wire [8:0]count_reg_reg;
  wire \count_reg_reg[4]_i_1_n_0 ;
  wire \count_reg_reg[4]_i_1_n_1 ;
  wire \count_reg_reg[4]_i_1_n_2 ;
  wire \count_reg_reg[4]_i_1_n_3 ;
  wire \count_reg_reg[4]_i_1_n_4 ;
  wire \count_reg_reg[4]_i_1_n_5 ;
  wire \count_reg_reg[4]_i_1_n_6 ;
  wire \count_reg_reg[4]_i_1_n_7 ;
  wire \count_reg_reg[8]_i_3_n_1 ;
  wire \count_reg_reg[8]_i_3_n_2 ;
  wire \count_reg_reg[8]_i_3_n_3 ;
  wire \count_reg_reg[8]_i_3_n_4 ;
  wire \count_reg_reg[8]_i_3_n_5 ;
  wire \count_reg_reg[8]_i_3_n_6 ;
  wire \count_reg_reg[8]_i_3_n_7 ;
  wire do_write2;
  wire \do_write2_inferred__0/i__carry__0_n_0 ;
  wire \do_write2_inferred__0/i__carry__0_n_1 ;
  wire \do_write2_inferred__0/i__carry__0_n_2 ;
  wire \do_write2_inferred__0/i__carry__0_n_3 ;
  wire \do_write2_inferred__0/i__carry__1_n_0 ;
  wire \do_write2_inferred__0/i__carry__1_n_1 ;
  wire \do_write2_inferred__0/i__carry__1_n_2 ;
  wire \do_write2_inferred__0/i__carry__1_n_3 ;
  wire \do_write2_inferred__0/i__carry__2_n_1 ;
  wire \do_write2_inferred__0/i__carry__2_n_2 ;
  wire \do_write2_inferred__0/i__carry__2_n_3 ;
  wire \do_write2_inferred__0/i__carry_n_0 ;
  wire \do_write2_inferred__0/i__carry_n_1 ;
  wire \do_write2_inferred__0/i__carry_n_2 ;
  wire \do_write2_inferred__0/i__carry_n_3 ;
  wire [0:0]eff_period;
  wire i__carry__0_i_1_n_0;
  wire i__carry__0_i_2_n_0;
  wire i__carry__0_i_3_n_0;
  wire i__carry__0_i_4_n_0;
  wire i__carry__0_i_5_n_0;
  wire i__carry__0_i_6_n_0;
  wire i__carry__0_i_7_n_0;
  wire i__carry__0_i_8_n_0;
  wire i__carry__1_i_1_n_0;
  wire i__carry__1_i_2_n_0;
  wire i__carry__1_i_3_n_0;
  wire i__carry__1_i_4_n_0;
  wire i__carry__1_i_5_n_0;
  wire i__carry__1_i_6_n_0;
  wire i__carry__1_i_7_n_0;
  wire i__carry__1_i_8_n_0;
  wire i__carry__2_i_1_n_0;
  wire i__carry__2_i_2_n_0;
  wire i__carry__2_i_3_n_0;
  wire i__carry__2_i_4_n_0;
  wire i__carry__2_i_5_n_0;
  wire i__carry__2_i_6_n_0;
  wire i__carry__2_i_7_n_0;
  wire i__carry__2_i_8_n_0;
  wire i__carry_i_1_n_0;
  wire i__carry_i_2_n_0;
  wire i__carry_i_3_n_0;
  wire i__carry_i_4_n_0;
  wire i__carry_i_5_n_0;
  wire i__carry_i_6_n_0;
  wire i__carry_i_7_n_0;
  wire i__carry_i_8_n_0;
  wire [3:0]led_out;
  wire \led_out[1]_INST_0_i_1_n_0 ;
  wire \led_out[2]_INST_0_i_1_n_0 ;
  wire \led_out[2]_INST_0_i_2_n_0 ;
  wire mem_reg_r1_0_63_0_2_i_1_n_0;
  wire mem_reg_r1_0_63_0_2_i_2_n_0;
  wire mem_reg_r1_0_63_0_2_n_0;
  wire mem_reg_r1_0_63_0_2_n_1;
  wire mem_reg_r1_0_63_0_2_n_2;
  wire mem_reg_r1_0_63_3_5_n_0;
  wire mem_reg_r1_128_191_0_2_i_1_n_0;
  wire mem_reg_r1_128_191_0_2_n_0;
  wire mem_reg_r1_128_191_0_2_n_1;
  wire mem_reg_r1_128_191_0_2_n_2;
  wire mem_reg_r1_128_191_3_5_n_0;
  wire mem_reg_r1_192_255_0_2_i_1_n_0;
  wire mem_reg_r1_192_255_0_2_n_0;
  wire mem_reg_r1_192_255_0_2_n_1;
  wire mem_reg_r1_192_255_0_2_n_2;
  wire mem_reg_r1_192_255_3_5_n_0;
  wire mem_reg_r1_64_127_0_2_i_1_n_0;
  wire mem_reg_r1_64_127_0_2_n_0;
  wire mem_reg_r1_64_127_0_2_n_1;
  wire mem_reg_r1_64_127_0_2_n_2;
  wire mem_reg_r1_64_127_3_5_n_0;
  wire mem_reg_r2_0_63_0_2_n_0;
  wire mem_reg_r2_0_63_0_2_n_1;
  wire mem_reg_r2_0_63_0_2_n_2;
  wire mem_reg_r2_0_63_3_5_n_0;
  wire mem_reg_r2_128_191_0_2_n_0;
  wire mem_reg_r2_128_191_0_2_n_1;
  wire mem_reg_r2_128_191_0_2_n_2;
  wire mem_reg_r2_128_191_3_5_n_0;
  wire mem_reg_r2_192_255_0_2_n_0;
  wire mem_reg_r2_192_255_0_2_n_1;
  wire mem_reg_r2_192_255_0_2_n_2;
  wire mem_reg_r2_192_255_3_5_n_0;
  wire mem_reg_r2_64_127_0_2_n_0;
  wire mem_reg_r2_64_127_0_2_n_1;
  wire mem_reg_r2_64_127_0_2_n_2;
  wire mem_reg_r2_64_127_3_5_n_0;
  wire [31:1]minusOp;
  wire minusOp_carry__0_i_1_n_0;
  wire minusOp_carry__0_i_2_n_0;
  wire minusOp_carry__0_i_3_n_0;
  wire minusOp_carry__0_i_4_n_0;
  wire minusOp_carry__0_n_0;
  wire minusOp_carry__0_n_1;
  wire minusOp_carry__0_n_2;
  wire minusOp_carry__0_n_3;
  wire minusOp_carry__1_i_1_n_0;
  wire minusOp_carry__1_i_2_n_0;
  wire minusOp_carry__1_i_3_n_0;
  wire minusOp_carry__1_i_4_n_0;
  wire minusOp_carry__1_n_0;
  wire minusOp_carry__1_n_1;
  wire minusOp_carry__1_n_2;
  wire minusOp_carry__1_n_3;
  wire minusOp_carry__2_i_1_n_0;
  wire minusOp_carry__2_i_2_n_0;
  wire minusOp_carry__2_i_3_n_0;
  wire minusOp_carry__2_i_4_n_0;
  wire minusOp_carry__2_n_0;
  wire minusOp_carry__2_n_1;
  wire minusOp_carry__2_n_2;
  wire minusOp_carry__2_n_3;
  wire minusOp_carry__3_i_1_n_0;
  wire minusOp_carry__3_i_2_n_0;
  wire minusOp_carry__3_i_3_n_0;
  wire minusOp_carry__3_i_4_n_0;
  wire minusOp_carry__3_n_0;
  wire minusOp_carry__3_n_1;
  wire minusOp_carry__3_n_2;
  wire minusOp_carry__3_n_3;
  wire minusOp_carry__4_i_1_n_0;
  wire minusOp_carry__4_i_2_n_0;
  wire minusOp_carry__4_i_3_n_0;
  wire minusOp_carry__4_i_4_n_0;
  wire minusOp_carry__4_n_0;
  wire minusOp_carry__4_n_1;
  wire minusOp_carry__4_n_2;
  wire minusOp_carry__4_n_3;
  wire minusOp_carry__5_i_1_n_0;
  wire minusOp_carry__5_i_2_n_0;
  wire minusOp_carry__5_i_3_n_0;
  wire minusOp_carry__5_i_4_n_0;
  wire minusOp_carry__5_n_0;
  wire minusOp_carry__5_n_1;
  wire minusOp_carry__5_n_2;
  wire minusOp_carry__5_n_3;
  wire minusOp_carry__6_i_1_n_0;
  wire minusOp_carry__6_i_2_n_0;
  wire minusOp_carry__6_i_3_n_0;
  wire minusOp_carry__6_n_2;
  wire minusOp_carry__6_n_3;
  wire minusOp_carry_i_10_n_0;
  wire minusOp_carry_i_11_n_0;
  wire minusOp_carry_i_12_n_0;
  wire minusOp_carry_i_13_n_0;
  wire minusOp_carry_i_14_n_0;
  wire minusOp_carry_i_15_n_0;
  wire minusOp_carry_i_2_n_0;
  wire minusOp_carry_i_3_n_0;
  wire minusOp_carry_i_4_n_0;
  wire minusOp_carry_i_5_n_0;
  wire minusOp_carry_i_6_n_0;
  wire minusOp_carry_i_7_n_0;
  wire minusOp_carry_i_8_n_0;
  wire minusOp_carry_i_9_n_0;
  wire minusOp_carry_n_0;
  wire minusOp_carry_n_1;
  wire minusOp_carry_n_2;
  wire minusOp_carry_n_3;
  wire overflow_reg_i_1_n_0;
  wire overflow_reg_i_2_n_0;
  wire overflow_reg_i_3_n_0;
  wire overflow_reg_i_4_n_0;
  wire overflow_reg_i_5_n_0;
  wire [15:0]ovf_cnt_reg;
  wire \ovf_cnt_reg[0]_i_1_n_0 ;
  wire \ovf_cnt_reg[0]_i_2_n_0 ;
  wire \ovf_cnt_reg[0]_i_3_n_0 ;
  wire \ovf_cnt_reg[0]_i_4_n_0 ;
  wire \ovf_cnt_reg[10]_i_1_n_0 ;
  wire \ovf_cnt_reg[11]_i_1_n_0 ;
  wire \ovf_cnt_reg[12]_i_1_n_0 ;
  wire \ovf_cnt_reg[13]_i_1_n_0 ;
  wire \ovf_cnt_reg[14]_i_1_n_0 ;
  wire \ovf_cnt_reg[15]_i_1_n_0 ;
  wire \ovf_cnt_reg[15]_i_2_n_0 ;
  wire \ovf_cnt_reg[15]_i_3_n_0 ;
  wire \ovf_cnt_reg[15]_i_4_n_0 ;
  wire \ovf_cnt_reg[15]_i_5_n_0 ;
  wire \ovf_cnt_reg[15]_i_6_n_0 ;
  wire \ovf_cnt_reg[15]_i_7_n_0 ;
  wire \ovf_cnt_reg[1]_i_1_n_0 ;
  wire \ovf_cnt_reg[2]_i_1_n_0 ;
  wire \ovf_cnt_reg[3]_i_1_n_0 ;
  wire \ovf_cnt_reg[4]_i_1_n_0 ;
  wire \ovf_cnt_reg[5]_i_1_n_0 ;
  wire \ovf_cnt_reg[6]_i_1_n_0 ;
  wire \ovf_cnt_reg[7]_i_1_n_0 ;
  wire \ovf_cnt_reg[8]_i_1_n_0 ;
  wire \ovf_cnt_reg[9]_i_1_n_0 ;
  wire \ovf_cnt_reg_reg[0]_0 ;
  wire \ovf_cnt_reg_reg[0]_1 ;
  wire \ovf_cnt_reg_reg[15]_0 ;
  wire [2:0]p_0_in_0;
  wire [1:0]p_4_in;
  wire [3:0]peek_data;
  wire [15:1]plusOp;
  wire [7:0]plusOp__0;
  wire [7:0]plusOp__1;
  wire plusOp_carry__0_n_0;
  wire plusOp_carry__0_n_1;
  wire plusOp_carry__0_n_2;
  wire plusOp_carry__0_n_3;
  wire plusOp_carry__1_n_0;
  wire plusOp_carry__1_n_1;
  wire plusOp_carry__1_n_2;
  wire plusOp_carry__1_n_3;
  wire plusOp_carry__2_n_2;
  wire plusOp_carry__2_n_3;
  wire plusOp_carry_n_0;
  wire plusOp_carry_n_1;
  wire plusOp_carry_n_2;
  wire plusOp_carry_n_3;
  wire [3:0]pop_data0;
  wire \rd_ptr_reg[7]_i_1_n_0 ;
  wire \rd_ptr_reg[7]_i_3_n_0 ;
  wire [7:0]rd_ptr_reg_reg;
  wire s_axi_aclk;
  wire s_axi_aresetn;
  wire s_axi_arvalid;
  wire [3:0]sw_in;
  (* async_reg = "true" *) wire [3:0]sw_sync1;
  (* async_reg = "true" *) wire [3:0]sw_sync2;
  wire \tick_cnt[0]_i_1_n_0 ;
  wire \tick_cnt[0]_i_3_n_0 ;
  wire [31:0]tick_cnt_reg;
  wire \tick_cnt_reg[0]_i_2_n_0 ;
  wire \tick_cnt_reg[0]_i_2_n_1 ;
  wire \tick_cnt_reg[0]_i_2_n_2 ;
  wire \tick_cnt_reg[0]_i_2_n_3 ;
  wire \tick_cnt_reg[0]_i_2_n_4 ;
  wire \tick_cnt_reg[0]_i_2_n_5 ;
  wire \tick_cnt_reg[0]_i_2_n_6 ;
  wire \tick_cnt_reg[0]_i_2_n_7 ;
  wire \tick_cnt_reg[12]_i_1_n_0 ;
  wire \tick_cnt_reg[12]_i_1_n_1 ;
  wire \tick_cnt_reg[12]_i_1_n_2 ;
  wire \tick_cnt_reg[12]_i_1_n_3 ;
  wire \tick_cnt_reg[12]_i_1_n_4 ;
  wire \tick_cnt_reg[12]_i_1_n_5 ;
  wire \tick_cnt_reg[12]_i_1_n_6 ;
  wire \tick_cnt_reg[12]_i_1_n_7 ;
  wire \tick_cnt_reg[16]_i_1_n_0 ;
  wire \tick_cnt_reg[16]_i_1_n_1 ;
  wire \tick_cnt_reg[16]_i_1_n_2 ;
  wire \tick_cnt_reg[16]_i_1_n_3 ;
  wire \tick_cnt_reg[16]_i_1_n_4 ;
  wire \tick_cnt_reg[16]_i_1_n_5 ;
  wire \tick_cnt_reg[16]_i_1_n_6 ;
  wire \tick_cnt_reg[16]_i_1_n_7 ;
  wire \tick_cnt_reg[20]_i_1_n_0 ;
  wire \tick_cnt_reg[20]_i_1_n_1 ;
  wire \tick_cnt_reg[20]_i_1_n_2 ;
  wire \tick_cnt_reg[20]_i_1_n_3 ;
  wire \tick_cnt_reg[20]_i_1_n_4 ;
  wire \tick_cnt_reg[20]_i_1_n_5 ;
  wire \tick_cnt_reg[20]_i_1_n_6 ;
  wire \tick_cnt_reg[20]_i_1_n_7 ;
  wire \tick_cnt_reg[24]_i_1_n_0 ;
  wire \tick_cnt_reg[24]_i_1_n_1 ;
  wire \tick_cnt_reg[24]_i_1_n_2 ;
  wire \tick_cnt_reg[24]_i_1_n_3 ;
  wire \tick_cnt_reg[24]_i_1_n_4 ;
  wire \tick_cnt_reg[24]_i_1_n_5 ;
  wire \tick_cnt_reg[24]_i_1_n_6 ;
  wire \tick_cnt_reg[24]_i_1_n_7 ;
  wire \tick_cnt_reg[28]_i_1_n_1 ;
  wire \tick_cnt_reg[28]_i_1_n_2 ;
  wire \tick_cnt_reg[28]_i_1_n_3 ;
  wire \tick_cnt_reg[28]_i_1_n_4 ;
  wire \tick_cnt_reg[28]_i_1_n_5 ;
  wire \tick_cnt_reg[28]_i_1_n_6 ;
  wire \tick_cnt_reg[28]_i_1_n_7 ;
  wire \tick_cnt_reg[4]_i_1_n_0 ;
  wire \tick_cnt_reg[4]_i_1_n_1 ;
  wire \tick_cnt_reg[4]_i_1_n_2 ;
  wire \tick_cnt_reg[4]_i_1_n_3 ;
  wire \tick_cnt_reg[4]_i_1_n_4 ;
  wire \tick_cnt_reg[4]_i_1_n_5 ;
  wire \tick_cnt_reg[4]_i_1_n_6 ;
  wire \tick_cnt_reg[4]_i_1_n_7 ;
  wire \tick_cnt_reg[8]_i_1_n_0 ;
  wire \tick_cnt_reg[8]_i_1_n_1 ;
  wire \tick_cnt_reg[8]_i_1_n_2 ;
  wire \tick_cnt_reg[8]_i_1_n_3 ;
  wire \tick_cnt_reg[8]_i_1_n_4 ;
  wire \tick_cnt_reg[8]_i_1_n_5 ;
  wire \tick_cnt_reg[8]_i_1_n_6 ;
  wire \tick_cnt_reg[8]_i_1_n_7 ;
  wire total_samples_reg;
  wire \total_samples_reg[0]_i_2_n_0 ;
  wire [31:0]total_samples_reg_reg;
  wire \total_samples_reg_reg[0]_i_1_n_0 ;
  wire \total_samples_reg_reg[0]_i_1_n_1 ;
  wire \total_samples_reg_reg[0]_i_1_n_2 ;
  wire \total_samples_reg_reg[0]_i_1_n_3 ;
  wire \total_samples_reg_reg[0]_i_1_n_4 ;
  wire \total_samples_reg_reg[0]_i_1_n_5 ;
  wire \total_samples_reg_reg[0]_i_1_n_6 ;
  wire \total_samples_reg_reg[0]_i_1_n_7 ;
  wire \total_samples_reg_reg[12]_i_1_n_0 ;
  wire \total_samples_reg_reg[12]_i_1_n_1 ;
  wire \total_samples_reg_reg[12]_i_1_n_2 ;
  wire \total_samples_reg_reg[12]_i_1_n_3 ;
  wire \total_samples_reg_reg[12]_i_1_n_4 ;
  wire \total_samples_reg_reg[12]_i_1_n_5 ;
  wire \total_samples_reg_reg[12]_i_1_n_6 ;
  wire \total_samples_reg_reg[12]_i_1_n_7 ;
  wire \total_samples_reg_reg[16]_i_1_n_0 ;
  wire \total_samples_reg_reg[16]_i_1_n_1 ;
  wire \total_samples_reg_reg[16]_i_1_n_2 ;
  wire \total_samples_reg_reg[16]_i_1_n_3 ;
  wire \total_samples_reg_reg[16]_i_1_n_4 ;
  wire \total_samples_reg_reg[16]_i_1_n_5 ;
  wire \total_samples_reg_reg[16]_i_1_n_6 ;
  wire \total_samples_reg_reg[16]_i_1_n_7 ;
  wire \total_samples_reg_reg[20]_i_1_n_0 ;
  wire \total_samples_reg_reg[20]_i_1_n_1 ;
  wire \total_samples_reg_reg[20]_i_1_n_2 ;
  wire \total_samples_reg_reg[20]_i_1_n_3 ;
  wire \total_samples_reg_reg[20]_i_1_n_4 ;
  wire \total_samples_reg_reg[20]_i_1_n_5 ;
  wire \total_samples_reg_reg[20]_i_1_n_6 ;
  wire \total_samples_reg_reg[20]_i_1_n_7 ;
  wire \total_samples_reg_reg[24]_i_1_n_0 ;
  wire \total_samples_reg_reg[24]_i_1_n_1 ;
  wire \total_samples_reg_reg[24]_i_1_n_2 ;
  wire \total_samples_reg_reg[24]_i_1_n_3 ;
  wire \total_samples_reg_reg[24]_i_1_n_4 ;
  wire \total_samples_reg_reg[24]_i_1_n_5 ;
  wire \total_samples_reg_reg[24]_i_1_n_6 ;
  wire \total_samples_reg_reg[24]_i_1_n_7 ;
  wire \total_samples_reg_reg[28]_i_1_n_1 ;
  wire \total_samples_reg_reg[28]_i_1_n_2 ;
  wire \total_samples_reg_reg[28]_i_1_n_3 ;
  wire \total_samples_reg_reg[28]_i_1_n_4 ;
  wire \total_samples_reg_reg[28]_i_1_n_5 ;
  wire \total_samples_reg_reg[28]_i_1_n_6 ;
  wire \total_samples_reg_reg[28]_i_1_n_7 ;
  wire \total_samples_reg_reg[4]_i_1_n_0 ;
  wire \total_samples_reg_reg[4]_i_1_n_1 ;
  wire \total_samples_reg_reg[4]_i_1_n_2 ;
  wire \total_samples_reg_reg[4]_i_1_n_3 ;
  wire \total_samples_reg_reg[4]_i_1_n_4 ;
  wire \total_samples_reg_reg[4]_i_1_n_5 ;
  wire \total_samples_reg_reg[4]_i_1_n_6 ;
  wire \total_samples_reg_reg[4]_i_1_n_7 ;
  wire \total_samples_reg_reg[8]_i_1_n_0 ;
  wire \total_samples_reg_reg[8]_i_1_n_1 ;
  wire \total_samples_reg_reg[8]_i_1_n_2 ;
  wire \total_samples_reg_reg[8]_i_1_n_3 ;
  wire \total_samples_reg_reg[8]_i_1_n_4 ;
  wire \total_samples_reg_reg[8]_i_1_n_5 ;
  wire \total_samples_reg_reg[8]_i_1_n_6 ;
  wire \total_samples_reg_reg[8]_i_1_n_7 ;
  wire wr_ptr_reg0;
  wire \wr_ptr_reg[7]_i_3_n_0 ;
  wire [7:0]wr_ptr_reg_reg;
  wire [3:3]\NLW_count_reg_reg[8]_i_3_CO_UNCONNECTED ;
  wire [3:0]\NLW_do_write2_inferred__0/i__carry_O_UNCONNECTED ;
  wire [3:0]\NLW_do_write2_inferred__0/i__carry__0_O_UNCONNECTED ;
  wire [3:0]\NLW_do_write2_inferred__0/i__carry__1_O_UNCONNECTED ;
  wire [3:0]\NLW_do_write2_inferred__0/i__carry__2_O_UNCONNECTED ;
  wire NLW_mem_reg_r1_0_63_0_2_DOD_UNCONNECTED;
  wire NLW_mem_reg_r1_0_63_3_5_SPO_UNCONNECTED;
  wire NLW_mem_reg_r1_128_191_0_2_DOD_UNCONNECTED;
  wire NLW_mem_reg_r1_128_191_3_5_SPO_UNCONNECTED;
  wire NLW_mem_reg_r1_192_255_0_2_DOD_UNCONNECTED;
  wire NLW_mem_reg_r1_192_255_3_5_SPO_UNCONNECTED;
  wire NLW_mem_reg_r1_64_127_0_2_DOD_UNCONNECTED;
  wire NLW_mem_reg_r1_64_127_3_5_SPO_UNCONNECTED;
  wire NLW_mem_reg_r2_0_63_0_2_DOD_UNCONNECTED;
  wire NLW_mem_reg_r2_0_63_3_5_SPO_UNCONNECTED;
  wire NLW_mem_reg_r2_128_191_0_2_DOD_UNCONNECTED;
  wire NLW_mem_reg_r2_128_191_3_5_SPO_UNCONNECTED;
  wire NLW_mem_reg_r2_192_255_0_2_DOD_UNCONNECTED;
  wire NLW_mem_reg_r2_192_255_3_5_SPO_UNCONNECTED;
  wire NLW_mem_reg_r2_64_127_0_2_DOD_UNCONNECTED;
  wire NLW_mem_reg_r2_64_127_3_5_SPO_UNCONNECTED;
  wire [3:2]NLW_minusOp_carry__6_CO_UNCONNECTED;
  wire [3:3]NLW_minusOp_carry__6_O_UNCONNECTED;
  wire [3:2]NLW_plusOp_carry__2_CO_UNCONNECTED;
  wire [3:3]NLW_plusOp_carry__2_O_UNCONNECTED;
  wire [3:3]\NLW_tick_cnt_reg[28]_i_1_CO_UNCONNECTED ;
  wire [3:3]\NLW_total_samples_reg_reg[28]_i_1_CO_UNCONNECTED ;

  LUT1 #(
    .INIT(2'h1)) 
    axi_awready_i_1
       (.I0(s_axi_aresetn),
        .O(SR));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[0]_i_2 
       (.I0(count_reg_reg[0]),
        .I1(\led_out[1]_INST_0_i_1_n_0 ),
        .I2(p_0_in_0[1]),
        .I3(\axi_rdata_reg[31] [0]),
        .I4(p_0_in_0[0]),
        .I5(p_4_in[0]),
        .O(\axi_rdata[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hB888B888B8BBB888)) 
    \axi_rdata[0]_i_3 
       (.I0(\axi_rdata[0]_i_4_n_0 ),
        .I1(p_0_in_0[1]),
        .I2(Q[0]),
        .I3(p_0_in_0[0]),
        .I4(pop_data0[0]),
        .I5(\led_out[1]_INST_0_i_1_n_0 ),
        .O(\axi_rdata[0]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \axi_rdata[0]_i_4 
       (.I0(total_samples_reg_reg[0]),
        .I1(p_0_in_0[0]),
        .I2(peek_data[0]),
        .O(\axi_rdata[0]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[0]_i_5 
       (.I0(mem_reg_r1_192_255_0_2_n_0),
        .I1(mem_reg_r1_128_191_0_2_n_0),
        .I2(rd_ptr_reg_reg[7]),
        .I3(mem_reg_r1_64_127_0_2_n_0),
        .I4(rd_ptr_reg_reg[6]),
        .I5(mem_reg_r1_0_63_0_2_n_0),
        .O(pop_data0[0]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[0]_i_6 
       (.I0(mem_reg_r2_192_255_0_2_n_0),
        .I1(mem_reg_r2_128_191_0_2_n_0),
        .I2(Q[7]),
        .I3(mem_reg_r2_64_127_0_2_n_0),
        .I4(Q[6]),
        .I5(mem_reg_r2_0_63_0_2_n_0),
        .O(peek_data[0]));
  LUT6 #(
    .INIT(64'hE200FFFFE2000000)) 
    \axi_rdata[10]_i_1 
       (.I0(Q[2]),
        .I1(p_0_in_0[0]),
        .I2(total_samples_reg_reg[10]),
        .I3(p_0_in_0[1]),
        .I4(p_0_in_0[2]),
        .I5(\axi_rdata[10]_i_2_n_0 ),
        .O(D[10]));
  LUT4 #(
    .INIT(16'h3808)) 
    \axi_rdata[10]_i_2 
       (.I0(wr_ptr_reg_reg[2]),
        .I1(p_0_in_0[1]),
        .I2(p_0_in_0[0]),
        .I3(\axi_rdata_reg[31] [10]),
        .O(\axi_rdata[10]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hE200FFFFE2000000)) 
    \axi_rdata[11]_i_1 
       (.I0(Q[3]),
        .I1(p_0_in_0[0]),
        .I2(total_samples_reg_reg[11]),
        .I3(p_0_in_0[1]),
        .I4(p_0_in_0[2]),
        .I5(\axi_rdata[11]_i_2_n_0 ),
        .O(D[11]));
  LUT4 #(
    .INIT(16'h3808)) 
    \axi_rdata[11]_i_2 
       (.I0(wr_ptr_reg_reg[3]),
        .I1(p_0_in_0[1]),
        .I2(p_0_in_0[0]),
        .I3(\axi_rdata_reg[31] [11]),
        .O(\axi_rdata[11]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hE200FFFFE2000000)) 
    \axi_rdata[12]_i_1 
       (.I0(Q[4]),
        .I1(p_0_in_0[0]),
        .I2(total_samples_reg_reg[12]),
        .I3(p_0_in_0[1]),
        .I4(p_0_in_0[2]),
        .I5(\axi_rdata[12]_i_2_n_0 ),
        .O(D[12]));
  LUT4 #(
    .INIT(16'h3808)) 
    \axi_rdata[12]_i_2 
       (.I0(wr_ptr_reg_reg[4]),
        .I1(p_0_in_0[1]),
        .I2(p_0_in_0[0]),
        .I3(\axi_rdata_reg[31] [12]),
        .O(\axi_rdata[12]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hE200FFFFE2000000)) 
    \axi_rdata[13]_i_1 
       (.I0(Q[5]),
        .I1(p_0_in_0[0]),
        .I2(total_samples_reg_reg[13]),
        .I3(p_0_in_0[1]),
        .I4(p_0_in_0[2]),
        .I5(\axi_rdata[13]_i_2_n_0 ),
        .O(D[13]));
  LUT4 #(
    .INIT(16'h3808)) 
    \axi_rdata[13]_i_2 
       (.I0(wr_ptr_reg_reg[5]),
        .I1(p_0_in_0[1]),
        .I2(p_0_in_0[0]),
        .I3(\axi_rdata_reg[31] [13]),
        .O(\axi_rdata[13]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hE200FFFFE2000000)) 
    \axi_rdata[14]_i_1 
       (.I0(Q[6]),
        .I1(p_0_in_0[0]),
        .I2(total_samples_reg_reg[14]),
        .I3(p_0_in_0[1]),
        .I4(p_0_in_0[2]),
        .I5(\axi_rdata[14]_i_2_n_0 ),
        .O(D[14]));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT4 #(
    .INIT(16'h3808)) 
    \axi_rdata[14]_i_2 
       (.I0(wr_ptr_reg_reg[6]),
        .I1(p_0_in_0[1]),
        .I2(p_0_in_0[0]),
        .I3(\axi_rdata_reg[31] [14]),
        .O(\axi_rdata[14]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hE200FFFFE2000000)) 
    \axi_rdata[15]_i_1 
       (.I0(Q[7]),
        .I1(p_0_in_0[0]),
        .I2(total_samples_reg_reg[15]),
        .I3(p_0_in_0[1]),
        .I4(p_0_in_0[2]),
        .I5(\axi_rdata[15]_i_2_n_0 ),
        .O(D[15]));
  LUT4 #(
    .INIT(16'h3808)) 
    \axi_rdata[15]_i_2 
       (.I0(wr_ptr_reg_reg[7]),
        .I1(p_0_in_0[1]),
        .I2(p_0_in_0[0]),
        .I3(\axi_rdata_reg[31] [15]),
        .O(\axi_rdata[15]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h80FF8000)) 
    \axi_rdata[16]_i_1 
       (.I0(p_0_in_0[1]),
        .I1(total_samples_reg_reg[16]),
        .I2(p_0_in_0[0]),
        .I3(p_0_in_0[2]),
        .I4(\axi_rdata[16]_i_2_n_0 ),
        .O(D[16]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    \axi_rdata[16]_i_2 
       (.I0(ovf_cnt_reg[0]),
        .I1(rd_ptr_reg_reg[0]),
        .I2(p_0_in_0[1]),
        .I3(p_0_in_0[0]),
        .I4(\axi_rdata_reg[31] [16]),
        .O(\axi_rdata[16]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h80FF8000)) 
    \axi_rdata[17]_i_1 
       (.I0(p_0_in_0[1]),
        .I1(total_samples_reg_reg[17]),
        .I2(p_0_in_0[0]),
        .I3(p_0_in_0[2]),
        .I4(\axi_rdata[17]_i_2_n_0 ),
        .O(D[17]));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    \axi_rdata[17]_i_2 
       (.I0(ovf_cnt_reg[1]),
        .I1(rd_ptr_reg_reg[1]),
        .I2(p_0_in_0[1]),
        .I3(p_0_in_0[0]),
        .I4(\axi_rdata_reg[31] [17]),
        .O(\axi_rdata[17]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h80FF8000)) 
    \axi_rdata[18]_i_1 
       (.I0(p_0_in_0[1]),
        .I1(total_samples_reg_reg[18]),
        .I2(p_0_in_0[0]),
        .I3(p_0_in_0[2]),
        .I4(\axi_rdata[18]_i_2_n_0 ),
        .O(D[18]));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    \axi_rdata[18]_i_2 
       (.I0(ovf_cnt_reg[2]),
        .I1(rd_ptr_reg_reg[2]),
        .I2(p_0_in_0[1]),
        .I3(p_0_in_0[0]),
        .I4(\axi_rdata_reg[31] [18]),
        .O(\axi_rdata[18]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h80FF8000)) 
    \axi_rdata[19]_i_1 
       (.I0(p_0_in_0[1]),
        .I1(total_samples_reg_reg[19]),
        .I2(p_0_in_0[0]),
        .I3(p_0_in_0[2]),
        .I4(\axi_rdata[19]_i_2_n_0 ),
        .O(D[19]));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    \axi_rdata[19]_i_2 
       (.I0(ovf_cnt_reg[3]),
        .I1(rd_ptr_reg_reg[3]),
        .I2(p_0_in_0[1]),
        .I3(p_0_in_0[0]),
        .I4(\axi_rdata_reg[31] [19]),
        .O(\axi_rdata[19]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFF40FFFFFF400000)) 
    \axi_rdata[1]_i_1 
       (.I0(p_0_in_0[1]),
        .I1(p_0_in_0[0]),
        .I2(Q[1]),
        .I3(\axi_rdata[1]_i_2_n_0 ),
        .I4(p_0_in_0[2]),
        .I5(\axi_rdata[1]_i_3_n_0 ),
        .O(D[1]));
  LUT6 #(
    .INIT(64'hF000F4F4F0000404)) 
    \axi_rdata[1]_i_2 
       (.I0(\led_out[1]_INST_0_i_1_n_0 ),
        .I1(pop_data0[1]),
        .I2(p_0_in_0[1]),
        .I3(total_samples_reg_reg[1]),
        .I4(p_0_in_0[0]),
        .I5(peek_data[1]),
        .O(\axi_rdata[1]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'hAF30A030)) 
    \axi_rdata[1]_i_3 
       (.I0(count_reg_reg[1]),
        .I1(\led_out[2]_INST_0_i_1_n_0 ),
        .I2(p_0_in_0[1]),
        .I3(p_0_in_0[0]),
        .I4(\axi_rdata_reg[31] [1]),
        .O(\axi_rdata[1]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[1]_i_4 
       (.I0(mem_reg_r1_192_255_0_2_n_1),
        .I1(mem_reg_r1_128_191_0_2_n_1),
        .I2(rd_ptr_reg_reg[7]),
        .I3(mem_reg_r1_64_127_0_2_n_1),
        .I4(rd_ptr_reg_reg[6]),
        .I5(mem_reg_r1_0_63_0_2_n_1),
        .O(pop_data0[1]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[1]_i_5 
       (.I0(mem_reg_r2_192_255_0_2_n_1),
        .I1(mem_reg_r2_128_191_0_2_n_1),
        .I2(Q[7]),
        .I3(mem_reg_r2_64_127_0_2_n_1),
        .I4(Q[6]),
        .I5(mem_reg_r2_0_63_0_2_n_1),
        .O(peek_data[1]));
  LUT5 #(
    .INIT(32'h80FF8000)) 
    \axi_rdata[20]_i_1 
       (.I0(p_0_in_0[1]),
        .I1(total_samples_reg_reg[20]),
        .I2(p_0_in_0[0]),
        .I3(p_0_in_0[2]),
        .I4(\axi_rdata[20]_i_2_n_0 ),
        .O(D[20]));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    \axi_rdata[20]_i_2 
       (.I0(ovf_cnt_reg[4]),
        .I1(rd_ptr_reg_reg[4]),
        .I2(p_0_in_0[1]),
        .I3(p_0_in_0[0]),
        .I4(\axi_rdata_reg[31] [20]),
        .O(\axi_rdata[20]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h80FF8000)) 
    \axi_rdata[21]_i_1 
       (.I0(p_0_in_0[1]),
        .I1(total_samples_reg_reg[21]),
        .I2(p_0_in_0[0]),
        .I3(p_0_in_0[2]),
        .I4(\axi_rdata[21]_i_2_n_0 ),
        .O(D[21]));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    \axi_rdata[21]_i_2 
       (.I0(ovf_cnt_reg[5]),
        .I1(rd_ptr_reg_reg[5]),
        .I2(p_0_in_0[1]),
        .I3(p_0_in_0[0]),
        .I4(\axi_rdata_reg[31] [21]),
        .O(\axi_rdata[21]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h80FF8000)) 
    \axi_rdata[22]_i_1 
       (.I0(p_0_in_0[1]),
        .I1(total_samples_reg_reg[22]),
        .I2(p_0_in_0[0]),
        .I3(p_0_in_0[2]),
        .I4(\axi_rdata[22]_i_2_n_0 ),
        .O(D[22]));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    \axi_rdata[22]_i_2 
       (.I0(ovf_cnt_reg[6]),
        .I1(rd_ptr_reg_reg[6]),
        .I2(p_0_in_0[1]),
        .I3(p_0_in_0[0]),
        .I4(\axi_rdata_reg[31] [22]),
        .O(\axi_rdata[22]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h80FF8000)) 
    \axi_rdata[23]_i_1 
       (.I0(p_0_in_0[1]),
        .I1(total_samples_reg_reg[23]),
        .I2(p_0_in_0[0]),
        .I3(p_0_in_0[2]),
        .I4(\axi_rdata[23]_i_2_n_0 ),
        .O(D[23]));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    \axi_rdata[23]_i_2 
       (.I0(ovf_cnt_reg[7]),
        .I1(rd_ptr_reg_reg[7]),
        .I2(p_0_in_0[1]),
        .I3(p_0_in_0[0]),
        .I4(\axi_rdata_reg[31] [23]),
        .O(\axi_rdata[23]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h80FF8000)) 
    \axi_rdata[24]_i_1 
       (.I0(p_0_in_0[1]),
        .I1(total_samples_reg_reg[24]),
        .I2(p_0_in_0[0]),
        .I3(p_0_in_0[2]),
        .I4(\axi_rdata[24]_i_2_n_0 ),
        .O(D[24]));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    \axi_rdata[24]_i_2 
       (.I0(ovf_cnt_reg[8]),
        .I1(sw_sync2[0]),
        .I2(p_0_in_0[1]),
        .I3(p_0_in_0[0]),
        .I4(\axi_rdata_reg[31] [24]),
        .O(\axi_rdata[24]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h80FF8000)) 
    \axi_rdata[25]_i_1 
       (.I0(p_0_in_0[1]),
        .I1(total_samples_reg_reg[25]),
        .I2(p_0_in_0[0]),
        .I3(p_0_in_0[2]),
        .I4(\axi_rdata[25]_i_2_n_0 ),
        .O(D[25]));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    \axi_rdata[25]_i_2 
       (.I0(ovf_cnt_reg[9]),
        .I1(sw_sync2[1]),
        .I2(p_0_in_0[1]),
        .I3(p_0_in_0[0]),
        .I4(\axi_rdata_reg[31] [25]),
        .O(\axi_rdata[25]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h80FF8000)) 
    \axi_rdata[26]_i_1 
       (.I0(p_0_in_0[1]),
        .I1(total_samples_reg_reg[26]),
        .I2(p_0_in_0[0]),
        .I3(p_0_in_0[2]),
        .I4(\axi_rdata[26]_i_2_n_0 ),
        .O(D[26]));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    \axi_rdata[26]_i_2 
       (.I0(ovf_cnt_reg[10]),
        .I1(sw_sync2[2]),
        .I2(p_0_in_0[1]),
        .I3(p_0_in_0[0]),
        .I4(\axi_rdata_reg[31] [26]),
        .O(\axi_rdata[26]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h80FF8000)) 
    \axi_rdata[27]_i_1 
       (.I0(p_0_in_0[1]),
        .I1(total_samples_reg_reg[27]),
        .I2(p_0_in_0[0]),
        .I3(p_0_in_0[2]),
        .I4(\axi_rdata[27]_i_2_n_0 ),
        .O(D[27]));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    \axi_rdata[27]_i_2 
       (.I0(ovf_cnt_reg[11]),
        .I1(sw_sync2[3]),
        .I2(p_0_in_0[1]),
        .I3(p_0_in_0[0]),
        .I4(\axi_rdata_reg[31] [27]),
        .O(\axi_rdata[27]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hC0C00000F000A0A0)) 
    \axi_rdata[28]_i_1 
       (.I0(\axi_rdata_reg[31] [28]),
        .I1(total_samples_reg_reg[28]),
        .I2(p_0_in_0[0]),
        .I3(ovf_cnt_reg[12]),
        .I4(p_0_in_0[1]),
        .I5(p_0_in_0[2]),
        .O(D[28]));
  LUT6 #(
    .INIT(64'hF000AC000000AC00)) 
    \axi_rdata[29]_i_1 
       (.I0(ovf_cnt_reg[13]),
        .I1(\axi_rdata_reg[31] [29]),
        .I2(p_0_in_0[1]),
        .I3(p_0_in_0[0]),
        .I4(p_0_in_0[2]),
        .I5(total_samples_reg_reg[29]),
        .O(D[29]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[2]_i_2 
       (.I0(count_reg_reg[2]),
        .I1(led_out[3]),
        .I2(p_0_in_0[1]),
        .I3(\axi_rdata_reg[31] [2]),
        .I4(p_0_in_0[0]),
        .I5(p_4_in[1]),
        .O(\axi_rdata[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hB888B888B8BBB888)) 
    \axi_rdata[2]_i_3 
       (.I0(\axi_rdata[2]_i_4_n_0 ),
        .I1(p_0_in_0[1]),
        .I2(Q[2]),
        .I3(p_0_in_0[0]),
        .I4(pop_data0[2]),
        .I5(\led_out[1]_INST_0_i_1_n_0 ),
        .O(\axi_rdata[2]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \axi_rdata[2]_i_4 
       (.I0(total_samples_reg_reg[2]),
        .I1(p_0_in_0[0]),
        .I2(peek_data[2]),
        .O(\axi_rdata[2]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[2]_i_5 
       (.I0(mem_reg_r1_192_255_0_2_n_2),
        .I1(mem_reg_r1_128_191_0_2_n_2),
        .I2(rd_ptr_reg_reg[7]),
        .I3(mem_reg_r1_64_127_0_2_n_2),
        .I4(rd_ptr_reg_reg[6]),
        .I5(mem_reg_r1_0_63_0_2_n_2),
        .O(pop_data0[2]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[2]_i_6 
       (.I0(mem_reg_r2_192_255_0_2_n_2),
        .I1(mem_reg_r2_128_191_0_2_n_2),
        .I2(Q[7]),
        .I3(mem_reg_r2_64_127_0_2_n_2),
        .I4(Q[6]),
        .I5(mem_reg_r2_0_63_0_2_n_2),
        .O(peek_data[2]));
  LUT6 #(
    .INIT(64'hC0C00000F000A0A0)) 
    \axi_rdata[30]_i_1 
       (.I0(\axi_rdata_reg[31] [30]),
        .I1(total_samples_reg_reg[30]),
        .I2(p_0_in_0[0]),
        .I3(ovf_cnt_reg[14]),
        .I4(p_0_in_0[1]),
        .I5(p_0_in_0[2]),
        .O(D[30]));
  LUT3 #(
    .INIT(8'h08)) 
    \axi_rdata[31]_i_1 
       (.I0(\axi_rdata_reg[0]_0 ),
        .I1(s_axi_arvalid),
        .I2(\axi_rdata_reg[0] ),
        .O(E));
  LUT6 #(
    .INIT(64'hC0C00000F000A0A0)) 
    \axi_rdata[31]_i_2 
       (.I0(\axi_rdata_reg[31] [31]),
        .I1(total_samples_reg_reg[31]),
        .I2(p_0_in_0[0]),
        .I3(ovf_cnt_reg[15]),
        .I4(p_0_in_0[1]),
        .I5(p_0_in_0[2]),
        .O(D[31]));
  LUT6 #(
    .INIT(64'h40FFFFFF40FF0000)) 
    \axi_rdata[3]_i_1 
       (.I0(p_0_in_0[1]),
        .I1(p_0_in_0[0]),
        .I2(Q[3]),
        .I3(\axi_rdata[3]_i_2_n_0 ),
        .I4(p_0_in_0[2]),
        .I5(\axi_rdata[3]_i_3_n_0 ),
        .O(D[3]));
  LUT6 #(
    .INIT(64'h0FFF0D0D0FFFFDFD)) 
    \axi_rdata[3]_i_2 
       (.I0(pop_data0[3]),
        .I1(\led_out[1]_INST_0_i_1_n_0 ),
        .I2(p_0_in_0[1]),
        .I3(total_samples_reg_reg[3]),
        .I4(p_0_in_0[0]),
        .I5(peek_data[3]),
        .O(\axi_rdata[3]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hAF30A030)) 
    \axi_rdata[3]_i_3 
       (.I0(count_reg_reg[3]),
        .I1(overflow_reg_i_4_n_0),
        .I2(p_0_in_0[1]),
        .I3(p_0_in_0[0]),
        .I4(\axi_rdata_reg[31] [3]),
        .O(\axi_rdata[3]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[3]_i_4 
       (.I0(mem_reg_r1_192_255_3_5_n_0),
        .I1(mem_reg_r1_128_191_3_5_n_0),
        .I2(rd_ptr_reg_reg[7]),
        .I3(mem_reg_r1_64_127_3_5_n_0),
        .I4(rd_ptr_reg_reg[6]),
        .I5(mem_reg_r1_0_63_3_5_n_0),
        .O(pop_data0[3]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[3]_i_5 
       (.I0(mem_reg_r2_192_255_3_5_n_0),
        .I1(mem_reg_r2_128_191_3_5_n_0),
        .I2(Q[7]),
        .I3(mem_reg_r2_64_127_3_5_n_0),
        .I4(Q[6]),
        .I5(mem_reg_r2_0_63_3_5_n_0),
        .O(peek_data[3]));
  LUT6 #(
    .INIT(64'hB080FFFFB0800000)) 
    \axi_rdata[4]_i_1 
       (.I0(total_samples_reg_reg[4]),
        .I1(p_0_in_0[1]),
        .I2(p_0_in_0[0]),
        .I3(Q[4]),
        .I4(p_0_in_0[2]),
        .I5(\axi_rdata[4]_i_2_n_0 ),
        .O(D[4]));
  LUT4 #(
    .INIT(16'hB080)) 
    \axi_rdata[4]_i_2 
       (.I0(count_reg_reg[4]),
        .I1(p_0_in_0[1]),
        .I2(p_0_in_0[0]),
        .I3(\axi_rdata_reg[31] [4]),
        .O(\axi_rdata[4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hB080FFFFB0800000)) 
    \axi_rdata[5]_i_1 
       (.I0(total_samples_reg_reg[5]),
        .I1(p_0_in_0[1]),
        .I2(p_0_in_0[0]),
        .I3(Q[5]),
        .I4(p_0_in_0[2]),
        .I5(\axi_rdata[5]_i_2_n_0 ),
        .O(D[5]));
  LUT4 #(
    .INIT(16'hB080)) 
    \axi_rdata[5]_i_2 
       (.I0(count_reg_reg[5]),
        .I1(p_0_in_0[1]),
        .I2(p_0_in_0[0]),
        .I3(\axi_rdata_reg[31] [5]),
        .O(\axi_rdata[5]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hB080FFFFB0800000)) 
    \axi_rdata[6]_i_1 
       (.I0(total_samples_reg_reg[6]),
        .I1(p_0_in_0[1]),
        .I2(p_0_in_0[0]),
        .I3(Q[6]),
        .I4(p_0_in_0[2]),
        .I5(\axi_rdata[6]_i_2_n_0 ),
        .O(D[6]));
  LUT4 #(
    .INIT(16'hB080)) 
    \axi_rdata[6]_i_2 
       (.I0(count_reg_reg[6]),
        .I1(p_0_in_0[1]),
        .I2(p_0_in_0[0]),
        .I3(\axi_rdata_reg[31] [6]),
        .O(\axi_rdata[6]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hB080FFFFB0800000)) 
    \axi_rdata[7]_i_1 
       (.I0(total_samples_reg_reg[7]),
        .I1(p_0_in_0[1]),
        .I2(p_0_in_0[0]),
        .I3(Q[7]),
        .I4(p_0_in_0[2]),
        .I5(\axi_rdata[7]_i_2_n_0 ),
        .O(D[7]));
  LUT4 #(
    .INIT(16'hB080)) 
    \axi_rdata[7]_i_2 
       (.I0(count_reg_reg[7]),
        .I1(p_0_in_0[1]),
        .I2(p_0_in_0[0]),
        .I3(\axi_rdata_reg[31] [7]),
        .O(\axi_rdata[7]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    \axi_rdata[8]_i_2 
       (.I0(count_reg_reg[8]),
        .I1(wr_ptr_reg_reg[0]),
        .I2(p_0_in_0[1]),
        .I3(p_0_in_0[0]),
        .I4(\axi_rdata_reg[31] [8]),
        .O(\axi_rdata[8]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hAC00AC0F)) 
    \axi_rdata[8]_i_3 
       (.I0(total_samples_reg_reg[8]),
        .I1(Q[0]),
        .I2(p_0_in_0[0]),
        .I3(p_0_in_0[1]),
        .I4(\led_out[1]_INST_0_i_1_n_0 ),
        .O(\axi_rdata[8]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hE200FFFFE2000000)) 
    \axi_rdata[9]_i_1 
       (.I0(Q[1]),
        .I1(p_0_in_0[0]),
        .I2(total_samples_reg_reg[9]),
        .I3(p_0_in_0[1]),
        .I4(p_0_in_0[2]),
        .I5(\axi_rdata[9]_i_2_n_0 ),
        .O(D[9]));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT4 #(
    .INIT(16'h3808)) 
    \axi_rdata[9]_i_2 
       (.I0(wr_ptr_reg_reg[1]),
        .I1(p_0_in_0[1]),
        .I2(p_0_in_0[0]),
        .I3(\axi_rdata_reg[31] [9]),
        .O(\axi_rdata[9]_i_2_n_0 ));
  MUXF7 \axi_rdata_reg[0]_i_1 
       (.I0(\axi_rdata[0]_i_2_n_0 ),
        .I1(\axi_rdata[0]_i_3_n_0 ),
        .O(D[0]),
        .S(p_0_in_0[2]));
  MUXF7 \axi_rdata_reg[2]_i_1 
       (.I0(\axi_rdata[2]_i_2_n_0 ),
        .I1(\axi_rdata[2]_i_3_n_0 ),
        .O(D[2]),
        .S(p_0_in_0[2]));
  MUXF7 \axi_rdata_reg[8]_i_1 
       (.I0(\axi_rdata[8]_i_2_n_0 ),
        .I1(\axi_rdata[8]_i_3_n_0 ),
        .O(D[8]),
        .S(p_0_in_0[2]));
  LUT1 #(
    .INIT(2'h1)) 
    \count_reg[0]_i_1 
       (.I0(count_reg_reg[0]),
        .O(\count_reg[0]_i_1_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \count_reg[4]_i_2 
       (.I0(count_reg_reg[1]),
        .O(\count_reg[4]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \count_reg[4]_i_3 
       (.I0(count_reg_reg[3]),
        .I1(count_reg_reg[4]),
        .O(\count_reg[4]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \count_reg[4]_i_4 
       (.I0(count_reg_reg[2]),
        .I1(count_reg_reg[3]),
        .O(\count_reg[4]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \count_reg[4]_i_5 
       (.I0(count_reg_reg[1]),
        .I1(count_reg_reg[2]),
        .O(\count_reg[4]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \count_reg[4]_i_6 
       (.I0(count_reg_reg[1]),
        .I1(\count_reg[4]_i_7_n_0 ),
        .O(\count_reg[4]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hF0F3F3F375777777)) 
    \count_reg[4]_i_7 
       (.I0(\led_out[1]_INST_0_i_1_n_0 ),
        .I1(\ovf_cnt_reg_reg[15]_0 ),
        .I2(\count_reg[4]_i_8_n_0 ),
        .I3(p_4_in[0]),
        .I4(do_write2),
        .I5(\count_reg[8]_i_5_n_0 ),
        .O(\count_reg[4]_i_7_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'h00000100)) 
    \count_reg[4]_i_8 
       (.I0(p_4_in[1]),
        .I1(count_reg_reg[4]),
        .I2(count_reg_reg[1]),
        .I3(count_reg_reg[8]),
        .I4(\led_out[2]_INST_0_i_2_n_0 ),
        .O(\count_reg[4]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'hB)) 
    \count_reg[8]_i_1 
       (.I0(\ovf_cnt_reg_reg[0]_0 ),
        .I1(s_axi_aresetn),
        .O(wr_ptr_reg0));
  LUT4 #(
    .INIT(16'hC091)) 
    \count_reg[8]_i_2 
       (.I0(\led_out[1]_INST_0_i_1_n_0 ),
        .I1(\count_reg[8]_i_4_n_0 ),
        .I2(\led_out[2]_INST_0_i_1_n_0 ),
        .I3(\count_reg[8]_i_5_n_0 ),
        .O(count_reg));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'hFEAAAAAA)) 
    \count_reg[8]_i_4 
       (.I0(\ovf_cnt_reg_reg[15]_0 ),
        .I1(\led_out[2]_INST_0_i_1_n_0 ),
        .I2(p_4_in[1]),
        .I3(p_4_in[0]),
        .I4(do_write2),
        .O(\count_reg[8]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFBFFFFFFFFF)) 
    \count_reg[8]_i_5 
       (.I0(\axi_rdata_reg[0] ),
        .I1(s_axi_arvalid),
        .I2(\axi_rdata_reg[0]_0 ),
        .I3(p_0_in_0[0]),
        .I4(p_0_in_0[1]),
        .I5(p_0_in_0[2]),
        .O(\count_reg[8]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \count_reg[8]_i_6 
       (.I0(count_reg_reg[7]),
        .I1(count_reg_reg[8]),
        .O(\count_reg[8]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \count_reg[8]_i_7 
       (.I0(count_reg_reg[6]),
        .I1(count_reg_reg[7]),
        .O(\count_reg[8]_i_7_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \count_reg[8]_i_8 
       (.I0(count_reg_reg[5]),
        .I1(count_reg_reg[6]),
        .O(\count_reg[8]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \count_reg[8]_i_9 
       (.I0(count_reg_reg[4]),
        .I1(count_reg_reg[5]),
        .O(\count_reg[8]_i_9_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg_reg[0] 
       (.C(s_axi_aclk),
        .CE(count_reg),
        .D(\count_reg[0]_i_1_n_0 ),
        .Q(count_reg_reg[0]),
        .R(wr_ptr_reg0));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg_reg[1] 
       (.C(s_axi_aclk),
        .CE(count_reg),
        .D(\count_reg_reg[4]_i_1_n_7 ),
        .Q(count_reg_reg[1]),
        .R(wr_ptr_reg0));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg_reg[2] 
       (.C(s_axi_aclk),
        .CE(count_reg),
        .D(\count_reg_reg[4]_i_1_n_6 ),
        .Q(count_reg_reg[2]),
        .R(wr_ptr_reg0));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg_reg[3] 
       (.C(s_axi_aclk),
        .CE(count_reg),
        .D(\count_reg_reg[4]_i_1_n_5 ),
        .Q(count_reg_reg[3]),
        .R(wr_ptr_reg0));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg_reg[4] 
       (.C(s_axi_aclk),
        .CE(count_reg),
        .D(\count_reg_reg[4]_i_1_n_4 ),
        .Q(count_reg_reg[4]),
        .R(wr_ptr_reg0));
  (* ADDER_THRESHOLD = "35" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \count_reg_reg[4]_i_1 
       (.CI(1'b0),
        .CO({\count_reg_reg[4]_i_1_n_0 ,\count_reg_reg[4]_i_1_n_1 ,\count_reg_reg[4]_i_1_n_2 ,\count_reg_reg[4]_i_1_n_3 }),
        .CYINIT(count_reg_reg[0]),
        .DI({count_reg_reg[3:1],\count_reg[4]_i_2_n_0 }),
        .O({\count_reg_reg[4]_i_1_n_4 ,\count_reg_reg[4]_i_1_n_5 ,\count_reg_reg[4]_i_1_n_6 ,\count_reg_reg[4]_i_1_n_7 }),
        .S({\count_reg[4]_i_3_n_0 ,\count_reg[4]_i_4_n_0 ,\count_reg[4]_i_5_n_0 ,\count_reg[4]_i_6_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg_reg[5] 
       (.C(s_axi_aclk),
        .CE(count_reg),
        .D(\count_reg_reg[8]_i_3_n_7 ),
        .Q(count_reg_reg[5]),
        .R(wr_ptr_reg0));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg_reg[6] 
       (.C(s_axi_aclk),
        .CE(count_reg),
        .D(\count_reg_reg[8]_i_3_n_6 ),
        .Q(count_reg_reg[6]),
        .R(wr_ptr_reg0));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg_reg[7] 
       (.C(s_axi_aclk),
        .CE(count_reg),
        .D(\count_reg_reg[8]_i_3_n_5 ),
        .Q(count_reg_reg[7]),
        .R(wr_ptr_reg0));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg_reg[8] 
       (.C(s_axi_aclk),
        .CE(count_reg),
        .D(\count_reg_reg[8]_i_3_n_4 ),
        .Q(count_reg_reg[8]),
        .R(wr_ptr_reg0));
  (* ADDER_THRESHOLD = "35" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \count_reg_reg[8]_i_3 
       (.CI(\count_reg_reg[4]_i_1_n_0 ),
        .CO({\NLW_count_reg_reg[8]_i_3_CO_UNCONNECTED [3],\count_reg_reg[8]_i_3_n_1 ,\count_reg_reg[8]_i_3_n_2 ,\count_reg_reg[8]_i_3_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,count_reg_reg[6:4]}),
        .O({\count_reg_reg[8]_i_3_n_4 ,\count_reg_reg[8]_i_3_n_5 ,\count_reg_reg[8]_i_3_n_6 ,\count_reg_reg[8]_i_3_n_7 }),
        .S({\count_reg[8]_i_6_n_0 ,\count_reg[8]_i_7_n_0 ,\count_reg[8]_i_8_n_0 ,\count_reg[8]_i_9_n_0 }));
  (* COMPARATOR_THRESHOLD = "11" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \do_write2_inferred__0/i__carry 
       (.CI(1'b0),
        .CO({\do_write2_inferred__0/i__carry_n_0 ,\do_write2_inferred__0/i__carry_n_1 ,\do_write2_inferred__0/i__carry_n_2 ,\do_write2_inferred__0/i__carry_n_3 }),
        .CYINIT(1'b1),
        .DI({i__carry_i_1_n_0,i__carry_i_2_n_0,i__carry_i_3_n_0,i__carry_i_4_n_0}),
        .O(\NLW_do_write2_inferred__0/i__carry_O_UNCONNECTED [3:0]),
        .S({i__carry_i_5_n_0,i__carry_i_6_n_0,i__carry_i_7_n_0,i__carry_i_8_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \do_write2_inferred__0/i__carry__0 
       (.CI(\do_write2_inferred__0/i__carry_n_0 ),
        .CO({\do_write2_inferred__0/i__carry__0_n_0 ,\do_write2_inferred__0/i__carry__0_n_1 ,\do_write2_inferred__0/i__carry__0_n_2 ,\do_write2_inferred__0/i__carry__0_n_3 }),
        .CYINIT(1'b0),
        .DI({i__carry__0_i_1_n_0,i__carry__0_i_2_n_0,i__carry__0_i_3_n_0,i__carry__0_i_4_n_0}),
        .O(\NLW_do_write2_inferred__0/i__carry__0_O_UNCONNECTED [3:0]),
        .S({i__carry__0_i_5_n_0,i__carry__0_i_6_n_0,i__carry__0_i_7_n_0,i__carry__0_i_8_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \do_write2_inferred__0/i__carry__1 
       (.CI(\do_write2_inferred__0/i__carry__0_n_0 ),
        .CO({\do_write2_inferred__0/i__carry__1_n_0 ,\do_write2_inferred__0/i__carry__1_n_1 ,\do_write2_inferred__0/i__carry__1_n_2 ,\do_write2_inferred__0/i__carry__1_n_3 }),
        .CYINIT(1'b0),
        .DI({i__carry__1_i_1_n_0,i__carry__1_i_2_n_0,i__carry__1_i_3_n_0,i__carry__1_i_4_n_0}),
        .O(\NLW_do_write2_inferred__0/i__carry__1_O_UNCONNECTED [3:0]),
        .S({i__carry__1_i_5_n_0,i__carry__1_i_6_n_0,i__carry__1_i_7_n_0,i__carry__1_i_8_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \do_write2_inferred__0/i__carry__2 
       (.CI(\do_write2_inferred__0/i__carry__1_n_0 ),
        .CO({do_write2,\do_write2_inferred__0/i__carry__2_n_1 ,\do_write2_inferred__0/i__carry__2_n_2 ,\do_write2_inferred__0/i__carry__2_n_3 }),
        .CYINIT(1'b0),
        .DI({i__carry__2_i_1_n_0,i__carry__2_i_2_n_0,i__carry__2_i_3_n_0,i__carry__2_i_4_n_0}),
        .O(\NLW_do_write2_inferred__0/i__carry__2_O_UNCONNECTED [3:0]),
        .S({i__carry__2_i_5_n_0,i__carry__2_i_6_n_0,i__carry__2_i_7_n_0,i__carry__2_i_8_n_0}));
  LUT4 #(
    .INIT(16'h22B2)) 
    i__carry__0_i_1
       (.I0(tick_cnt_reg[15]),
        .I1(minusOp[15]),
        .I2(tick_cnt_reg[14]),
        .I3(minusOp[14]),
        .O(i__carry__0_i_1_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    i__carry__0_i_2
       (.I0(tick_cnt_reg[13]),
        .I1(minusOp[13]),
        .I2(tick_cnt_reg[12]),
        .I3(minusOp[12]),
        .O(i__carry__0_i_2_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    i__carry__0_i_3
       (.I0(tick_cnt_reg[11]),
        .I1(minusOp[11]),
        .I2(tick_cnt_reg[10]),
        .I3(minusOp[10]),
        .O(i__carry__0_i_3_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    i__carry__0_i_4
       (.I0(tick_cnt_reg[9]),
        .I1(minusOp[9]),
        .I2(tick_cnt_reg[8]),
        .I3(minusOp[8]),
        .O(i__carry__0_i_4_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    i__carry__0_i_5
       (.I0(minusOp[15]),
        .I1(tick_cnt_reg[15]),
        .I2(minusOp[14]),
        .I3(tick_cnt_reg[14]),
        .O(i__carry__0_i_5_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    i__carry__0_i_6
       (.I0(minusOp[13]),
        .I1(tick_cnt_reg[13]),
        .I2(minusOp[12]),
        .I3(tick_cnt_reg[12]),
        .O(i__carry__0_i_6_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    i__carry__0_i_7
       (.I0(minusOp[11]),
        .I1(tick_cnt_reg[11]),
        .I2(minusOp[10]),
        .I3(tick_cnt_reg[10]),
        .O(i__carry__0_i_7_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    i__carry__0_i_8
       (.I0(minusOp[9]),
        .I1(tick_cnt_reg[9]),
        .I2(minusOp[8]),
        .I3(tick_cnt_reg[8]),
        .O(i__carry__0_i_8_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    i__carry__1_i_1
       (.I0(tick_cnt_reg[23]),
        .I1(minusOp[23]),
        .I2(tick_cnt_reg[22]),
        .I3(minusOp[22]),
        .O(i__carry__1_i_1_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    i__carry__1_i_2
       (.I0(tick_cnt_reg[21]),
        .I1(minusOp[21]),
        .I2(tick_cnt_reg[20]),
        .I3(minusOp[20]),
        .O(i__carry__1_i_2_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    i__carry__1_i_3
       (.I0(tick_cnt_reg[19]),
        .I1(minusOp[19]),
        .I2(tick_cnt_reg[18]),
        .I3(minusOp[18]),
        .O(i__carry__1_i_3_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    i__carry__1_i_4
       (.I0(tick_cnt_reg[17]),
        .I1(minusOp[17]),
        .I2(tick_cnt_reg[16]),
        .I3(minusOp[16]),
        .O(i__carry__1_i_4_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    i__carry__1_i_5
       (.I0(minusOp[23]),
        .I1(tick_cnt_reg[23]),
        .I2(minusOp[22]),
        .I3(tick_cnt_reg[22]),
        .O(i__carry__1_i_5_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    i__carry__1_i_6
       (.I0(minusOp[21]),
        .I1(tick_cnt_reg[21]),
        .I2(minusOp[20]),
        .I3(tick_cnt_reg[20]),
        .O(i__carry__1_i_6_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    i__carry__1_i_7
       (.I0(minusOp[19]),
        .I1(tick_cnt_reg[19]),
        .I2(minusOp[18]),
        .I3(tick_cnt_reg[18]),
        .O(i__carry__1_i_7_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    i__carry__1_i_8
       (.I0(minusOp[17]),
        .I1(tick_cnt_reg[17]),
        .I2(minusOp[16]),
        .I3(tick_cnt_reg[16]),
        .O(i__carry__1_i_8_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    i__carry__2_i_1
       (.I0(tick_cnt_reg[31]),
        .I1(minusOp[31]),
        .I2(tick_cnt_reg[30]),
        .I3(minusOp[30]),
        .O(i__carry__2_i_1_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    i__carry__2_i_2
       (.I0(tick_cnt_reg[29]),
        .I1(minusOp[29]),
        .I2(tick_cnt_reg[28]),
        .I3(minusOp[28]),
        .O(i__carry__2_i_2_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    i__carry__2_i_3
       (.I0(tick_cnt_reg[27]),
        .I1(minusOp[27]),
        .I2(tick_cnt_reg[26]),
        .I3(minusOp[26]),
        .O(i__carry__2_i_3_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    i__carry__2_i_4
       (.I0(tick_cnt_reg[25]),
        .I1(minusOp[25]),
        .I2(tick_cnt_reg[24]),
        .I3(minusOp[24]),
        .O(i__carry__2_i_4_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    i__carry__2_i_5
       (.I0(minusOp[31]),
        .I1(tick_cnt_reg[31]),
        .I2(minusOp[30]),
        .I3(tick_cnt_reg[30]),
        .O(i__carry__2_i_5_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    i__carry__2_i_6
       (.I0(minusOp[29]),
        .I1(tick_cnt_reg[29]),
        .I2(minusOp[28]),
        .I3(tick_cnt_reg[28]),
        .O(i__carry__2_i_6_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    i__carry__2_i_7
       (.I0(minusOp[27]),
        .I1(tick_cnt_reg[27]),
        .I2(minusOp[26]),
        .I3(tick_cnt_reg[26]),
        .O(i__carry__2_i_7_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    i__carry__2_i_8
       (.I0(minusOp[25]),
        .I1(tick_cnt_reg[25]),
        .I2(minusOp[24]),
        .I3(tick_cnt_reg[24]),
        .O(i__carry__2_i_8_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    i__carry_i_1
       (.I0(tick_cnt_reg[7]),
        .I1(minusOp[7]),
        .I2(tick_cnt_reg[6]),
        .I3(minusOp[6]),
        .O(i__carry_i_1_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    i__carry_i_2
       (.I0(tick_cnt_reg[5]),
        .I1(minusOp[5]),
        .I2(tick_cnt_reg[4]),
        .I3(minusOp[4]),
        .O(i__carry_i_2_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    i__carry_i_3
       (.I0(tick_cnt_reg[3]),
        .I1(minusOp[3]),
        .I2(tick_cnt_reg[2]),
        .I3(minusOp[2]),
        .O(i__carry_i_3_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    i__carry_i_4
       (.I0(tick_cnt_reg[0]),
        .I1(minusOp_carry_i_6_n_0),
        .I2(minusOp[1]),
        .I3(tick_cnt_reg[1]),
        .O(i__carry_i_4_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    i__carry_i_5
       (.I0(minusOp[7]),
        .I1(tick_cnt_reg[7]),
        .I2(minusOp[6]),
        .I3(tick_cnt_reg[6]),
        .O(i__carry_i_5_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    i__carry_i_6
       (.I0(minusOp[5]),
        .I1(tick_cnt_reg[5]),
        .I2(minusOp[4]),
        .I3(tick_cnt_reg[4]),
        .O(i__carry_i_6_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    i__carry_i_7
       (.I0(minusOp[3]),
        .I1(tick_cnt_reg[3]),
        .I2(minusOp[2]),
        .I3(tick_cnt_reg[2]),
        .O(i__carry_i_7_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    i__carry_i_8
       (.I0(minusOp[1]),
        .I1(tick_cnt_reg[1]),
        .I2(minusOp_carry_i_6_n_0),
        .I3(tick_cnt_reg[0]),
        .O(i__carry_i_8_n_0));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'hA8)) 
    \led_out[0]_INST_0 
       (.I0(p_4_in[0]),
        .I1(p_4_in[1]),
        .I2(\led_out[2]_INST_0_i_1_n_0 ),
        .O(led_out[0]));
  LUT1 #(
    .INIT(2'h1)) 
    \led_out[1]_INST_0 
       (.I0(\led_out[1]_INST_0_i_1_n_0 ),
        .O(led_out[1]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'h0001)) 
    \led_out[1]_INST_0_i_1 
       (.I0(\led_out[2]_INST_0_i_2_n_0 ),
        .I1(count_reg_reg[1]),
        .I2(count_reg_reg[4]),
        .I3(count_reg_reg[8]),
        .O(\led_out[1]_INST_0_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \led_out[2]_INST_0 
       (.I0(\led_out[2]_INST_0_i_1_n_0 ),
        .O(led_out[2]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'hFFFB)) 
    \led_out[2]_INST_0_i_1 
       (.I0(\led_out[2]_INST_0_i_2_n_0 ),
        .I1(count_reg_reg[8]),
        .I2(count_reg_reg[1]),
        .I3(count_reg_reg[4]),
        .O(\led_out[2]_INST_0_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \led_out[2]_INST_0_i_2 
       (.I0(count_reg_reg[7]),
        .I1(count_reg_reg[0]),
        .I2(count_reg_reg[5]),
        .I3(count_reg_reg[6]),
        .I4(count_reg_reg[3]),
        .I5(count_reg_reg[2]),
        .O(\led_out[2]_INST_0_i_2_n_0 ));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "U0/ringbuf_ip_v1_0_S_AXI_inst/u_ringbuf_core/mem_reg_r1_0_63_0_2" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "2" *) 
  RAM64M #(
    .INIT_A(64'h0000000000000000),
    .INIT_B(64'h0000000000000000),
    .INIT_C(64'h0000000000000000),
    .INIT_D(64'h0000000000000000)) 
    mem_reg_r1_0_63_0_2
       (.ADDRA(rd_ptr_reg_reg[5:0]),
        .ADDRB(rd_ptr_reg_reg[5:0]),
        .ADDRC(rd_ptr_reg_reg[5:0]),
        .ADDRD(wr_ptr_reg_reg[5:0]),
        .DIA(sw_sync2[0]),
        .DIB(sw_sync2[1]),
        .DIC(sw_sync2[2]),
        .DID(1'b0),
        .DOA(mem_reg_r1_0_63_0_2_n_0),
        .DOB(mem_reg_r1_0_63_0_2_n_1),
        .DOC(mem_reg_r1_0_63_0_2_n_2),
        .DOD(NLW_mem_reg_r1_0_63_0_2_DOD_UNCONNECTED),
        .WCLK(s_axi_aclk),
        .WE(mem_reg_r1_0_63_0_2_i_1_n_0));
  LUT5 #(
    .INIT(32'h00000004)) 
    mem_reg_r1_0_63_0_2_i_1
       (.I0(mem_reg_r1_0_63_0_2_i_2_n_0),
        .I1(s_axi_aresetn),
        .I2(\ovf_cnt_reg_reg[0]_0 ),
        .I3(wr_ptr_reg_reg[6]),
        .I4(wr_ptr_reg_reg[7]),
        .O(mem_reg_r1_0_63_0_2_i_1_n_0));
  LUT6 #(
    .INIT(64'h000000AA3F3F3FFF)) 
    mem_reg_r1_0_63_0_2_i_2
       (.I0(\count_reg[8]_i_5_n_0 ),
        .I1(do_write2),
        .I2(p_4_in[0]),
        .I3(p_4_in[1]),
        .I4(\led_out[2]_INST_0_i_1_n_0 ),
        .I5(\ovf_cnt_reg_reg[15]_0 ),
        .O(mem_reg_r1_0_63_0_2_i_2_n_0));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "U0/ringbuf_ip_v1_0_S_AXI_inst/u_ringbuf_core/mem_reg_r1_0_63_3_5" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "3" *) 
  (* ram_slice_end = "5" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r1_0_63_3_5
       (.A0(wr_ptr_reg_reg[0]),
        .A1(wr_ptr_reg_reg[1]),
        .A2(wr_ptr_reg_reg[2]),
        .A3(wr_ptr_reg_reg[3]),
        .A4(wr_ptr_reg_reg[4]),
        .A5(wr_ptr_reg_reg[5]),
        .D(sw_sync2[3]),
        .DPO(mem_reg_r1_0_63_3_5_n_0),
        .DPRA0(rd_ptr_reg_reg[0]),
        .DPRA1(rd_ptr_reg_reg[1]),
        .DPRA2(rd_ptr_reg_reg[2]),
        .DPRA3(rd_ptr_reg_reg[3]),
        .DPRA4(rd_ptr_reg_reg[4]),
        .DPRA5(rd_ptr_reg_reg[5]),
        .SPO(NLW_mem_reg_r1_0_63_3_5_SPO_UNCONNECTED),
        .WCLK(s_axi_aclk),
        .WE(mem_reg_r1_0_63_0_2_i_1_n_0));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "U0/ringbuf_ip_v1_0_S_AXI_inst/u_ringbuf_core/mem_reg_r1_128_191_0_2" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "128" *) 
  (* ram_addr_end = "191" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "2" *) 
  RAM64M #(
    .INIT_A(64'h0000000000000000),
    .INIT_B(64'h0000000000000000),
    .INIT_C(64'h0000000000000000),
    .INIT_D(64'h0000000000000000)) 
    mem_reg_r1_128_191_0_2
       (.ADDRA(rd_ptr_reg_reg[5:0]),
        .ADDRB(rd_ptr_reg_reg[5:0]),
        .ADDRC(rd_ptr_reg_reg[5:0]),
        .ADDRD(wr_ptr_reg_reg[5:0]),
        .DIA(sw_sync2[0]),
        .DIB(sw_sync2[1]),
        .DIC(sw_sync2[2]),
        .DID(1'b0),
        .DOA(mem_reg_r1_128_191_0_2_n_0),
        .DOB(mem_reg_r1_128_191_0_2_n_1),
        .DOC(mem_reg_r1_128_191_0_2_n_2),
        .DOD(NLW_mem_reg_r1_128_191_0_2_DOD_UNCONNECTED),
        .WCLK(s_axi_aclk),
        .WE(mem_reg_r1_128_191_0_2_i_1_n_0));
  LUT5 #(
    .INIT(32'h00000400)) 
    mem_reg_r1_128_191_0_2_i_1
       (.I0(wr_ptr_reg_reg[6]),
        .I1(wr_ptr_reg_reg[7]),
        .I2(\ovf_cnt_reg_reg[0]_0 ),
        .I3(s_axi_aresetn),
        .I4(mem_reg_r1_0_63_0_2_i_2_n_0),
        .O(mem_reg_r1_128_191_0_2_i_1_n_0));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "U0/ringbuf_ip_v1_0_S_AXI_inst/u_ringbuf_core/mem_reg_r1_128_191_3_5" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "128" *) 
  (* ram_addr_end = "191" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "3" *) 
  (* ram_slice_end = "5" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r1_128_191_3_5
       (.A0(wr_ptr_reg_reg[0]),
        .A1(wr_ptr_reg_reg[1]),
        .A2(wr_ptr_reg_reg[2]),
        .A3(wr_ptr_reg_reg[3]),
        .A4(wr_ptr_reg_reg[4]),
        .A5(wr_ptr_reg_reg[5]),
        .D(sw_sync2[3]),
        .DPO(mem_reg_r1_128_191_3_5_n_0),
        .DPRA0(rd_ptr_reg_reg[0]),
        .DPRA1(rd_ptr_reg_reg[1]),
        .DPRA2(rd_ptr_reg_reg[2]),
        .DPRA3(rd_ptr_reg_reg[3]),
        .DPRA4(rd_ptr_reg_reg[4]),
        .DPRA5(rd_ptr_reg_reg[5]),
        .SPO(NLW_mem_reg_r1_128_191_3_5_SPO_UNCONNECTED),
        .WCLK(s_axi_aclk),
        .WE(mem_reg_r1_128_191_0_2_i_1_n_0));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "U0/ringbuf_ip_v1_0_S_AXI_inst/u_ringbuf_core/mem_reg_r1_192_255_0_2" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "192" *) 
  (* ram_addr_end = "255" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "2" *) 
  RAM64M #(
    .INIT_A(64'h0000000000000000),
    .INIT_B(64'h0000000000000000),
    .INIT_C(64'h0000000000000000),
    .INIT_D(64'h0000000000000000)) 
    mem_reg_r1_192_255_0_2
       (.ADDRA(rd_ptr_reg_reg[5:0]),
        .ADDRB(rd_ptr_reg_reg[5:0]),
        .ADDRC(rd_ptr_reg_reg[5:0]),
        .ADDRD(wr_ptr_reg_reg[5:0]),
        .DIA(sw_sync2[0]),
        .DIB(sw_sync2[1]),
        .DIC(sw_sync2[2]),
        .DID(1'b0),
        .DOA(mem_reg_r1_192_255_0_2_n_0),
        .DOB(mem_reg_r1_192_255_0_2_n_1),
        .DOC(mem_reg_r1_192_255_0_2_n_2),
        .DOD(NLW_mem_reg_r1_192_255_0_2_DOD_UNCONNECTED),
        .WCLK(s_axi_aclk),
        .WE(mem_reg_r1_192_255_0_2_i_1_n_0));
  LUT5 #(
    .INIT(32'h04000000)) 
    mem_reg_r1_192_255_0_2_i_1
       (.I0(mem_reg_r1_0_63_0_2_i_2_n_0),
        .I1(s_axi_aresetn),
        .I2(\ovf_cnt_reg_reg[0]_0 ),
        .I3(wr_ptr_reg_reg[6]),
        .I4(wr_ptr_reg_reg[7]),
        .O(mem_reg_r1_192_255_0_2_i_1_n_0));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "U0/ringbuf_ip_v1_0_S_AXI_inst/u_ringbuf_core/mem_reg_r1_192_255_3_5" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "192" *) 
  (* ram_addr_end = "255" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "3" *) 
  (* ram_slice_end = "5" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r1_192_255_3_5
       (.A0(wr_ptr_reg_reg[0]),
        .A1(wr_ptr_reg_reg[1]),
        .A2(wr_ptr_reg_reg[2]),
        .A3(wr_ptr_reg_reg[3]),
        .A4(wr_ptr_reg_reg[4]),
        .A5(wr_ptr_reg_reg[5]),
        .D(sw_sync2[3]),
        .DPO(mem_reg_r1_192_255_3_5_n_0),
        .DPRA0(rd_ptr_reg_reg[0]),
        .DPRA1(rd_ptr_reg_reg[1]),
        .DPRA2(rd_ptr_reg_reg[2]),
        .DPRA3(rd_ptr_reg_reg[3]),
        .DPRA4(rd_ptr_reg_reg[4]),
        .DPRA5(rd_ptr_reg_reg[5]),
        .SPO(NLW_mem_reg_r1_192_255_3_5_SPO_UNCONNECTED),
        .WCLK(s_axi_aclk),
        .WE(mem_reg_r1_192_255_0_2_i_1_n_0));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "U0/ringbuf_ip_v1_0_S_AXI_inst/u_ringbuf_core/mem_reg_r1_64_127_0_2" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "64" *) 
  (* ram_addr_end = "127" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "2" *) 
  RAM64M #(
    .INIT_A(64'h0000000000000000),
    .INIT_B(64'h0000000000000000),
    .INIT_C(64'h0000000000000000),
    .INIT_D(64'h0000000000000000)) 
    mem_reg_r1_64_127_0_2
       (.ADDRA(rd_ptr_reg_reg[5:0]),
        .ADDRB(rd_ptr_reg_reg[5:0]),
        .ADDRC(rd_ptr_reg_reg[5:0]),
        .ADDRD(wr_ptr_reg_reg[5:0]),
        .DIA(sw_sync2[0]),
        .DIB(sw_sync2[1]),
        .DIC(sw_sync2[2]),
        .DID(1'b0),
        .DOA(mem_reg_r1_64_127_0_2_n_0),
        .DOB(mem_reg_r1_64_127_0_2_n_1),
        .DOC(mem_reg_r1_64_127_0_2_n_2),
        .DOD(NLW_mem_reg_r1_64_127_0_2_DOD_UNCONNECTED),
        .WCLK(s_axi_aclk),
        .WE(mem_reg_r1_64_127_0_2_i_1_n_0));
  LUT5 #(
    .INIT(32'h00000400)) 
    mem_reg_r1_64_127_0_2_i_1
       (.I0(wr_ptr_reg_reg[7]),
        .I1(wr_ptr_reg_reg[6]),
        .I2(\ovf_cnt_reg_reg[0]_0 ),
        .I3(s_axi_aresetn),
        .I4(mem_reg_r1_0_63_0_2_i_2_n_0),
        .O(mem_reg_r1_64_127_0_2_i_1_n_0));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "U0/ringbuf_ip_v1_0_S_AXI_inst/u_ringbuf_core/mem_reg_r1_64_127_3_5" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "64" *) 
  (* ram_addr_end = "127" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "3" *) 
  (* ram_slice_end = "5" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r1_64_127_3_5
       (.A0(wr_ptr_reg_reg[0]),
        .A1(wr_ptr_reg_reg[1]),
        .A2(wr_ptr_reg_reg[2]),
        .A3(wr_ptr_reg_reg[3]),
        .A4(wr_ptr_reg_reg[4]),
        .A5(wr_ptr_reg_reg[5]),
        .D(sw_sync2[3]),
        .DPO(mem_reg_r1_64_127_3_5_n_0),
        .DPRA0(rd_ptr_reg_reg[0]),
        .DPRA1(rd_ptr_reg_reg[1]),
        .DPRA2(rd_ptr_reg_reg[2]),
        .DPRA3(rd_ptr_reg_reg[3]),
        .DPRA4(rd_ptr_reg_reg[4]),
        .DPRA5(rd_ptr_reg_reg[5]),
        .SPO(NLW_mem_reg_r1_64_127_3_5_SPO_UNCONNECTED),
        .WCLK(s_axi_aclk),
        .WE(mem_reg_r1_64_127_0_2_i_1_n_0));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "U0/ringbuf_ip_v1_0_S_AXI_inst/u_ringbuf_core/mem_reg_r2_0_63_0_2" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "2" *) 
  RAM64M #(
    .INIT_A(64'h0000000000000000),
    .INIT_B(64'h0000000000000000),
    .INIT_C(64'h0000000000000000),
    .INIT_D(64'h0000000000000000)) 
    mem_reg_r2_0_63_0_2
       (.ADDRA(Q[5:0]),
        .ADDRB(Q[5:0]),
        .ADDRC(Q[5:0]),
        .ADDRD(wr_ptr_reg_reg[5:0]),
        .DIA(sw_sync2[0]),
        .DIB(sw_sync2[1]),
        .DIC(sw_sync2[2]),
        .DID(1'b0),
        .DOA(mem_reg_r2_0_63_0_2_n_0),
        .DOB(mem_reg_r2_0_63_0_2_n_1),
        .DOC(mem_reg_r2_0_63_0_2_n_2),
        .DOD(NLW_mem_reg_r2_0_63_0_2_DOD_UNCONNECTED),
        .WCLK(s_axi_aclk),
        .WE(mem_reg_r1_0_63_0_2_i_1_n_0));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "U0/ringbuf_ip_v1_0_S_AXI_inst/u_ringbuf_core/mem_reg_r2_0_63_3_5" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "3" *) 
  (* ram_slice_end = "5" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r2_0_63_3_5
       (.A0(wr_ptr_reg_reg[0]),
        .A1(wr_ptr_reg_reg[1]),
        .A2(wr_ptr_reg_reg[2]),
        .A3(wr_ptr_reg_reg[3]),
        .A4(wr_ptr_reg_reg[4]),
        .A5(wr_ptr_reg_reg[5]),
        .D(sw_sync2[3]),
        .DPO(mem_reg_r2_0_63_3_5_n_0),
        .DPRA0(Q[0]),
        .DPRA1(Q[1]),
        .DPRA2(Q[2]),
        .DPRA3(Q[3]),
        .DPRA4(Q[4]),
        .DPRA5(Q[5]),
        .SPO(NLW_mem_reg_r2_0_63_3_5_SPO_UNCONNECTED),
        .WCLK(s_axi_aclk),
        .WE(mem_reg_r1_0_63_0_2_i_1_n_0));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "U0/ringbuf_ip_v1_0_S_AXI_inst/u_ringbuf_core/mem_reg_r2_128_191_0_2" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "128" *) 
  (* ram_addr_end = "191" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "2" *) 
  RAM64M #(
    .INIT_A(64'h0000000000000000),
    .INIT_B(64'h0000000000000000),
    .INIT_C(64'h0000000000000000),
    .INIT_D(64'h0000000000000000)) 
    mem_reg_r2_128_191_0_2
       (.ADDRA(Q[5:0]),
        .ADDRB(Q[5:0]),
        .ADDRC(Q[5:0]),
        .ADDRD(wr_ptr_reg_reg[5:0]),
        .DIA(sw_sync2[0]),
        .DIB(sw_sync2[1]),
        .DIC(sw_sync2[2]),
        .DID(1'b0),
        .DOA(mem_reg_r2_128_191_0_2_n_0),
        .DOB(mem_reg_r2_128_191_0_2_n_1),
        .DOC(mem_reg_r2_128_191_0_2_n_2),
        .DOD(NLW_mem_reg_r2_128_191_0_2_DOD_UNCONNECTED),
        .WCLK(s_axi_aclk),
        .WE(mem_reg_r1_128_191_0_2_i_1_n_0));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "U0/ringbuf_ip_v1_0_S_AXI_inst/u_ringbuf_core/mem_reg_r2_128_191_3_5" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "128" *) 
  (* ram_addr_end = "191" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "3" *) 
  (* ram_slice_end = "5" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r2_128_191_3_5
       (.A0(wr_ptr_reg_reg[0]),
        .A1(wr_ptr_reg_reg[1]),
        .A2(wr_ptr_reg_reg[2]),
        .A3(wr_ptr_reg_reg[3]),
        .A4(wr_ptr_reg_reg[4]),
        .A5(wr_ptr_reg_reg[5]),
        .D(sw_sync2[3]),
        .DPO(mem_reg_r2_128_191_3_5_n_0),
        .DPRA0(Q[0]),
        .DPRA1(Q[1]),
        .DPRA2(Q[2]),
        .DPRA3(Q[3]),
        .DPRA4(Q[4]),
        .DPRA5(Q[5]),
        .SPO(NLW_mem_reg_r2_128_191_3_5_SPO_UNCONNECTED),
        .WCLK(s_axi_aclk),
        .WE(mem_reg_r1_128_191_0_2_i_1_n_0));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "U0/ringbuf_ip_v1_0_S_AXI_inst/u_ringbuf_core/mem_reg_r2_192_255_0_2" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "192" *) 
  (* ram_addr_end = "255" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "2" *) 
  RAM64M #(
    .INIT_A(64'h0000000000000000),
    .INIT_B(64'h0000000000000000),
    .INIT_C(64'h0000000000000000),
    .INIT_D(64'h0000000000000000)) 
    mem_reg_r2_192_255_0_2
       (.ADDRA(Q[5:0]),
        .ADDRB(Q[5:0]),
        .ADDRC(Q[5:0]),
        .ADDRD(wr_ptr_reg_reg[5:0]),
        .DIA(sw_sync2[0]),
        .DIB(sw_sync2[1]),
        .DIC(sw_sync2[2]),
        .DID(1'b0),
        .DOA(mem_reg_r2_192_255_0_2_n_0),
        .DOB(mem_reg_r2_192_255_0_2_n_1),
        .DOC(mem_reg_r2_192_255_0_2_n_2),
        .DOD(NLW_mem_reg_r2_192_255_0_2_DOD_UNCONNECTED),
        .WCLK(s_axi_aclk),
        .WE(mem_reg_r1_192_255_0_2_i_1_n_0));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "U0/ringbuf_ip_v1_0_S_AXI_inst/u_ringbuf_core/mem_reg_r2_192_255_3_5" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "192" *) 
  (* ram_addr_end = "255" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "3" *) 
  (* ram_slice_end = "5" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r2_192_255_3_5
       (.A0(wr_ptr_reg_reg[0]),
        .A1(wr_ptr_reg_reg[1]),
        .A2(wr_ptr_reg_reg[2]),
        .A3(wr_ptr_reg_reg[3]),
        .A4(wr_ptr_reg_reg[4]),
        .A5(wr_ptr_reg_reg[5]),
        .D(sw_sync2[3]),
        .DPO(mem_reg_r2_192_255_3_5_n_0),
        .DPRA0(Q[0]),
        .DPRA1(Q[1]),
        .DPRA2(Q[2]),
        .DPRA3(Q[3]),
        .DPRA4(Q[4]),
        .DPRA5(Q[5]),
        .SPO(NLW_mem_reg_r2_192_255_3_5_SPO_UNCONNECTED),
        .WCLK(s_axi_aclk),
        .WE(mem_reg_r1_192_255_0_2_i_1_n_0));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "U0/ringbuf_ip_v1_0_S_AXI_inst/u_ringbuf_core/mem_reg_r2_64_127_0_2" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "64" *) 
  (* ram_addr_end = "127" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "2" *) 
  RAM64M #(
    .INIT_A(64'h0000000000000000),
    .INIT_B(64'h0000000000000000),
    .INIT_C(64'h0000000000000000),
    .INIT_D(64'h0000000000000000)) 
    mem_reg_r2_64_127_0_2
       (.ADDRA(Q[5:0]),
        .ADDRB(Q[5:0]),
        .ADDRC(Q[5:0]),
        .ADDRD(wr_ptr_reg_reg[5:0]),
        .DIA(sw_sync2[0]),
        .DIB(sw_sync2[1]),
        .DIC(sw_sync2[2]),
        .DID(1'b0),
        .DOA(mem_reg_r2_64_127_0_2_n_0),
        .DOB(mem_reg_r2_64_127_0_2_n_1),
        .DOC(mem_reg_r2_64_127_0_2_n_2),
        .DOD(NLW_mem_reg_r2_64_127_0_2_DOD_UNCONNECTED),
        .WCLK(s_axi_aclk),
        .WE(mem_reg_r1_64_127_0_2_i_1_n_0));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "U0/ringbuf_ip_v1_0_S_AXI_inst/u_ringbuf_core/mem_reg_r2_64_127_3_5" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "64" *) 
  (* ram_addr_end = "127" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "3" *) 
  (* ram_slice_end = "5" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r2_64_127_3_5
       (.A0(wr_ptr_reg_reg[0]),
        .A1(wr_ptr_reg_reg[1]),
        .A2(wr_ptr_reg_reg[2]),
        .A3(wr_ptr_reg_reg[3]),
        .A4(wr_ptr_reg_reg[4]),
        .A5(wr_ptr_reg_reg[5]),
        .D(sw_sync2[3]),
        .DPO(mem_reg_r2_64_127_3_5_n_0),
        .DPRA0(Q[0]),
        .DPRA1(Q[1]),
        .DPRA2(Q[2]),
        .DPRA3(Q[3]),
        .DPRA4(Q[4]),
        .DPRA5(Q[5]),
        .SPO(NLW_mem_reg_r2_64_127_3_5_SPO_UNCONNECTED),
        .WCLK(s_axi_aclk),
        .WE(mem_reg_r1_64_127_0_2_i_1_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 minusOp_carry
       (.CI(1'b0),
        .CO({minusOp_carry_n_0,minusOp_carry_n_1,minusOp_carry_n_2,minusOp_carry_n_3}),
        .CYINIT(eff_period),
        .DI(\axi_rdata_reg[31] [4:1]),
        .O(minusOp[4:1]),
        .S({minusOp_carry_i_2_n_0,minusOp_carry_i_3_n_0,minusOp_carry_i_4_n_0,minusOp_carry_i_5_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 minusOp_carry__0
       (.CI(minusOp_carry_n_0),
        .CO({minusOp_carry__0_n_0,minusOp_carry__0_n_1,minusOp_carry__0_n_2,minusOp_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI(\axi_rdata_reg[31] [8:5]),
        .O(minusOp[8:5]),
        .S({minusOp_carry__0_i_1_n_0,minusOp_carry__0_i_2_n_0,minusOp_carry__0_i_3_n_0,minusOp_carry__0_i_4_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry__0_i_1
       (.I0(\axi_rdata_reg[31] [8]),
        .O(minusOp_carry__0_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry__0_i_2
       (.I0(\axi_rdata_reg[31] [7]),
        .O(minusOp_carry__0_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry__0_i_3
       (.I0(\axi_rdata_reg[31] [6]),
        .O(minusOp_carry__0_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry__0_i_4
       (.I0(\axi_rdata_reg[31] [5]),
        .O(minusOp_carry__0_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 minusOp_carry__1
       (.CI(minusOp_carry__0_n_0),
        .CO({minusOp_carry__1_n_0,minusOp_carry__1_n_1,minusOp_carry__1_n_2,minusOp_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI(\axi_rdata_reg[31] [12:9]),
        .O(minusOp[12:9]),
        .S({minusOp_carry__1_i_1_n_0,minusOp_carry__1_i_2_n_0,minusOp_carry__1_i_3_n_0,minusOp_carry__1_i_4_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry__1_i_1
       (.I0(\axi_rdata_reg[31] [12]),
        .O(minusOp_carry__1_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry__1_i_2
       (.I0(\axi_rdata_reg[31] [11]),
        .O(minusOp_carry__1_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry__1_i_3
       (.I0(\axi_rdata_reg[31] [10]),
        .O(minusOp_carry__1_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry__1_i_4
       (.I0(\axi_rdata_reg[31] [9]),
        .O(minusOp_carry__1_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 minusOp_carry__2
       (.CI(minusOp_carry__1_n_0),
        .CO({minusOp_carry__2_n_0,minusOp_carry__2_n_1,minusOp_carry__2_n_2,minusOp_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI(\axi_rdata_reg[31] [16:13]),
        .O(minusOp[16:13]),
        .S({minusOp_carry__2_i_1_n_0,minusOp_carry__2_i_2_n_0,minusOp_carry__2_i_3_n_0,minusOp_carry__2_i_4_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry__2_i_1
       (.I0(\axi_rdata_reg[31] [16]),
        .O(minusOp_carry__2_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry__2_i_2
       (.I0(\axi_rdata_reg[31] [15]),
        .O(minusOp_carry__2_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry__2_i_3
       (.I0(\axi_rdata_reg[31] [14]),
        .O(minusOp_carry__2_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry__2_i_4
       (.I0(\axi_rdata_reg[31] [13]),
        .O(minusOp_carry__2_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 minusOp_carry__3
       (.CI(minusOp_carry__2_n_0),
        .CO({minusOp_carry__3_n_0,minusOp_carry__3_n_1,minusOp_carry__3_n_2,minusOp_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI(\axi_rdata_reg[31] [20:17]),
        .O(minusOp[20:17]),
        .S({minusOp_carry__3_i_1_n_0,minusOp_carry__3_i_2_n_0,minusOp_carry__3_i_3_n_0,minusOp_carry__3_i_4_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry__3_i_1
       (.I0(\axi_rdata_reg[31] [20]),
        .O(minusOp_carry__3_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry__3_i_2
       (.I0(\axi_rdata_reg[31] [19]),
        .O(minusOp_carry__3_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry__3_i_3
       (.I0(\axi_rdata_reg[31] [18]),
        .O(minusOp_carry__3_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry__3_i_4
       (.I0(\axi_rdata_reg[31] [17]),
        .O(minusOp_carry__3_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 minusOp_carry__4
       (.CI(minusOp_carry__3_n_0),
        .CO({minusOp_carry__4_n_0,minusOp_carry__4_n_1,minusOp_carry__4_n_2,minusOp_carry__4_n_3}),
        .CYINIT(1'b0),
        .DI(\axi_rdata_reg[31] [24:21]),
        .O(minusOp[24:21]),
        .S({minusOp_carry__4_i_1_n_0,minusOp_carry__4_i_2_n_0,minusOp_carry__4_i_3_n_0,minusOp_carry__4_i_4_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry__4_i_1
       (.I0(\axi_rdata_reg[31] [24]),
        .O(minusOp_carry__4_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry__4_i_2
       (.I0(\axi_rdata_reg[31] [23]),
        .O(minusOp_carry__4_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry__4_i_3
       (.I0(\axi_rdata_reg[31] [22]),
        .O(minusOp_carry__4_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry__4_i_4
       (.I0(\axi_rdata_reg[31] [21]),
        .O(minusOp_carry__4_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 minusOp_carry__5
       (.CI(minusOp_carry__4_n_0),
        .CO({minusOp_carry__5_n_0,minusOp_carry__5_n_1,minusOp_carry__5_n_2,minusOp_carry__5_n_3}),
        .CYINIT(1'b0),
        .DI(\axi_rdata_reg[31] [28:25]),
        .O(minusOp[28:25]),
        .S({minusOp_carry__5_i_1_n_0,minusOp_carry__5_i_2_n_0,minusOp_carry__5_i_3_n_0,minusOp_carry__5_i_4_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry__5_i_1
       (.I0(\axi_rdata_reg[31] [28]),
        .O(minusOp_carry__5_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry__5_i_2
       (.I0(\axi_rdata_reg[31] [27]),
        .O(minusOp_carry__5_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry__5_i_3
       (.I0(\axi_rdata_reg[31] [26]),
        .O(minusOp_carry__5_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry__5_i_4
       (.I0(\axi_rdata_reg[31] [25]),
        .O(minusOp_carry__5_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 minusOp_carry__6
       (.CI(minusOp_carry__5_n_0),
        .CO({NLW_minusOp_carry__6_CO_UNCONNECTED[3:2],minusOp_carry__6_n_2,minusOp_carry__6_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,\axi_rdata_reg[31] [30:29]}),
        .O({NLW_minusOp_carry__6_O_UNCONNECTED[3],minusOp[31:29]}),
        .S({1'b0,minusOp_carry__6_i_1_n_0,minusOp_carry__6_i_2_n_0,minusOp_carry__6_i_3_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry__6_i_1
       (.I0(\axi_rdata_reg[31] [31]),
        .O(minusOp_carry__6_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry__6_i_2
       (.I0(\axi_rdata_reg[31] [30]),
        .O(minusOp_carry__6_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry__6_i_3
       (.I0(\axi_rdata_reg[31] [29]),
        .O(minusOp_carry__6_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry_i_1
       (.I0(minusOp_carry_i_6_n_0),
        .O(eff_period));
  LUT5 #(
    .INIT(32'h00000001)) 
    minusOp_carry_i_10
       (.I0(\axi_rdata_reg[31] [5]),
        .I1(\axi_rdata_reg[31] [19]),
        .I2(\axi_rdata_reg[31] [11]),
        .I3(minusOp_carry_i_14_n_0),
        .I4(minusOp_carry_i_15_n_0),
        .O(minusOp_carry_i_10_n_0));
  LUT4 #(
    .INIT(16'h4F44)) 
    minusOp_carry_i_11
       (.I0(\axi_rdata_reg[31] [22]),
        .I1(\axi_rdata_reg[31] [21]),
        .I2(\axi_rdata_reg[31] [4]),
        .I3(\axi_rdata_reg[31] [3]),
        .O(minusOp_carry_i_11_n_0));
  LUT4 #(
    .INIT(16'hFFFE)) 
    minusOp_carry_i_12
       (.I0(\axi_rdata_reg[31] [12]),
        .I1(\axi_rdata_reg[31] [13]),
        .I2(\axi_rdata_reg[31] [10]),
        .I3(\axi_rdata_reg[31] [4]),
        .O(minusOp_carry_i_12_n_0));
  LUT4 #(
    .INIT(16'hFFFE)) 
    minusOp_carry_i_13
       (.I0(\axi_rdata_reg[31] [25]),
        .I1(\axi_rdata_reg[31] [22]),
        .I2(\axi_rdata_reg[31] [29]),
        .I3(\axi_rdata_reg[31] [31]),
        .O(minusOp_carry_i_13_n_0));
  LUT4 #(
    .INIT(16'hFFFE)) 
    minusOp_carry_i_14
       (.I0(\axi_rdata_reg[31] [16]),
        .I1(\axi_rdata_reg[31] [8]),
        .I2(\axi_rdata_reg[31] [26]),
        .I3(\axi_rdata_reg[31] [18]),
        .O(minusOp_carry_i_14_n_0));
  LUT4 #(
    .INIT(16'hFFFE)) 
    minusOp_carry_i_15
       (.I0(\axi_rdata_reg[31] [23]),
        .I1(\axi_rdata_reg[31] [14]),
        .I2(\axi_rdata_reg[31] [27]),
        .I3(\axi_rdata_reg[31] [17]),
        .O(minusOp_carry_i_15_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry_i_2
       (.I0(\axi_rdata_reg[31] [4]),
        .O(minusOp_carry_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry_i_3
       (.I0(\axi_rdata_reg[31] [3]),
        .O(minusOp_carry_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry_i_4
       (.I0(\axi_rdata_reg[31] [2]),
        .O(minusOp_carry_i_4_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    minusOp_carry_i_5
       (.I0(\axi_rdata_reg[31] [1]),
        .O(minusOp_carry_i_5_n_0));
  LUT5 #(
    .INIT(32'h55545555)) 
    minusOp_carry_i_6
       (.I0(\axi_rdata_reg[31] [0]),
        .I1(minusOp_carry_i_7_n_0),
        .I2(minusOp_carry_i_8_n_0),
        .I3(minusOp_carry_i_9_n_0),
        .I4(minusOp_carry_i_10_n_0),
        .O(minusOp_carry_i_6_n_0));
  LUT5 #(
    .INIT(32'hFFFF22F2)) 
    minusOp_carry_i_7
       (.I0(\axi_rdata_reg[31] [15]),
        .I1(\axi_rdata_reg[31] [16]),
        .I2(\axi_rdata_reg[31] [24]),
        .I3(\axi_rdata_reg[31] [25]),
        .I4(minusOp_carry_i_11_n_0),
        .O(minusOp_carry_i_7_n_0));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    minusOp_carry_i_8
       (.I0(\axi_rdata_reg[31] [30]),
        .I1(\axi_rdata_reg[31] [28]),
        .I2(\axi_rdata_reg[31] [9]),
        .I3(\axi_rdata_reg[31] [20]),
        .I4(minusOp_carry_i_12_n_0),
        .O(minusOp_carry_i_8_n_0));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    minusOp_carry_i_9
       (.I0(\axi_rdata_reg[31] [7]),
        .I1(\axi_rdata_reg[31] [6]),
        .I2(\axi_rdata_reg[31] [2]),
        .I3(\axi_rdata_reg[31] [1]),
        .I4(minusOp_carry_i_13_n_0),
        .O(minusOp_carry_i_9_n_0));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT5 #(
    .INIT(32'h080C0808)) 
    overflow_reg_i_1
       (.I0(overflow_reg_i_2_n_0),
        .I1(s_axi_aresetn),
        .I2(\ovf_cnt_reg_reg[0]_0 ),
        .I3(\ovf_cnt_reg_reg[0]_1 ),
        .I4(led_out[3]),
        .O(overflow_reg_i_1_n_0));
  LUT6 #(
    .INIT(64'h0000000011110010)) 
    overflow_reg_i_2
       (.I0(\led_out[2]_INST_0_i_1_n_0 ),
        .I1(overflow_reg_i_3_n_0),
        .I2(do_write2),
        .I3(overflow_reg_i_4_n_0),
        .I4(\ovf_cnt_reg_reg[15]_0 ),
        .I5(overflow_reg_i_5_n_0),
        .O(overflow_reg_i_2_n_0));
  LUT6 #(
    .INIT(64'h0000000400000000)) 
    overflow_reg_i_3
       (.I0(\led_out[2]_INST_0_i_2_n_0 ),
        .I1(count_reg_reg[8]),
        .I2(count_reg_reg[1]),
        .I3(count_reg_reg[4]),
        .I4(p_4_in[1]),
        .I5(\count_reg[8]_i_5_n_0 ),
        .O(overflow_reg_i_3_n_0));
  LUT6 #(
    .INIT(64'h00000004FFFFFFFF)) 
    overflow_reg_i_4
       (.I0(\led_out[2]_INST_0_i_2_n_0 ),
        .I1(count_reg_reg[8]),
        .I2(count_reg_reg[1]),
        .I3(count_reg_reg[4]),
        .I4(p_4_in[1]),
        .I5(p_4_in[0]),
        .O(overflow_reg_i_4_n_0));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h0000FFFE)) 
    overflow_reg_i_5
       (.I0(count_reg_reg[8]),
        .I1(count_reg_reg[4]),
        .I2(count_reg_reg[1]),
        .I3(\led_out[2]_INST_0_i_2_n_0 ),
        .I4(\count_reg[8]_i_5_n_0 ),
        .O(overflow_reg_i_5_n_0));
  FDRE #(
    .INIT(1'b0)) 
    overflow_reg_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(overflow_reg_i_1_n_0),
        .Q(led_out[3]),
        .R(1'b0));
  LUT6 #(
    .INIT(64'hFFFF201000003000)) 
    \ovf_cnt_reg[0]_i_1 
       (.I0(\ovf_cnt_reg_reg[0]_1 ),
        .I1(\ovf_cnt_reg_reg[0]_0 ),
        .I2(s_axi_aresetn),
        .I3(overflow_reg_i_2_n_0),
        .I4(\ovf_cnt_reg[0]_i_2_n_0 ),
        .I5(ovf_cnt_reg[0]),
        .O(\ovf_cnt_reg[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000040000000)) 
    \ovf_cnt_reg[0]_i_2 
       (.I0(\ovf_cnt_reg[15]_i_7_n_0 ),
        .I1(ovf_cnt_reg[13]),
        .I2(ovf_cnt_reg[8]),
        .I3(ovf_cnt_reg[7]),
        .I4(ovf_cnt_reg[12]),
        .I5(\ovf_cnt_reg[0]_i_3_n_0 ),
        .O(\ovf_cnt_reg[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hEFFFFFFFFFFFFFFF)) 
    \ovf_cnt_reg[0]_i_3 
       (.I0(\ovf_cnt_reg[0]_i_4_n_0 ),
        .I1(\ovf_cnt_reg[15]_i_6_n_0 ),
        .I2(ovf_cnt_reg[3]),
        .I3(ovf_cnt_reg[14]),
        .I4(ovf_cnt_reg[5]),
        .I5(ovf_cnt_reg[2]),
        .O(\ovf_cnt_reg[0]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'hEF)) 
    \ovf_cnt_reg[0]_i_4 
       (.I0(\ovf_cnt_reg_reg[0]_1 ),
        .I1(\ovf_cnt_reg_reg[0]_0 ),
        .I2(s_axi_aresetn),
        .O(\ovf_cnt_reg[0]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT4 #(
    .INIT(16'h0008)) 
    \ovf_cnt_reg[10]_i_1 
       (.I0(plusOp[10]),
        .I1(s_axi_aresetn),
        .I2(\ovf_cnt_reg_reg[0]_0 ),
        .I3(\ovf_cnt_reg_reg[0]_1 ),
        .O(\ovf_cnt_reg[10]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT4 #(
    .INIT(16'h0008)) 
    \ovf_cnt_reg[11]_i_1 
       (.I0(plusOp[11]),
        .I1(s_axi_aresetn),
        .I2(\ovf_cnt_reg_reg[0]_0 ),
        .I3(\ovf_cnt_reg_reg[0]_1 ),
        .O(\ovf_cnt_reg[11]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT4 #(
    .INIT(16'h0008)) 
    \ovf_cnt_reg[12]_i_1 
       (.I0(plusOp[12]),
        .I1(s_axi_aresetn),
        .I2(\ovf_cnt_reg_reg[0]_0 ),
        .I3(\ovf_cnt_reg_reg[0]_1 ),
        .O(\ovf_cnt_reg[12]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT4 #(
    .INIT(16'h0008)) 
    \ovf_cnt_reg[13]_i_1 
       (.I0(plusOp[13]),
        .I1(s_axi_aresetn),
        .I2(\ovf_cnt_reg_reg[0]_0 ),
        .I3(\ovf_cnt_reg_reg[0]_1 ),
        .O(\ovf_cnt_reg[13]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT4 #(
    .INIT(16'h0008)) 
    \ovf_cnt_reg[14]_i_1 
       (.I0(plusOp[14]),
        .I1(s_axi_aresetn),
        .I2(\ovf_cnt_reg_reg[0]_0 ),
        .I3(\ovf_cnt_reg_reg[0]_1 ),
        .O(\ovf_cnt_reg[14]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h00EF)) 
    \ovf_cnt_reg[15]_i_1 
       (.I0(\ovf_cnt_reg_reg[0]_1 ),
        .I1(\ovf_cnt_reg_reg[0]_0 ),
        .I2(s_axi_aresetn),
        .I3(overflow_reg_i_2_n_0),
        .O(\ovf_cnt_reg[15]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFBFFF3FFFBFFFB)) 
    \ovf_cnt_reg[15]_i_2 
       (.I0(overflow_reg_i_2_n_0),
        .I1(s_axi_aresetn),
        .I2(\ovf_cnt_reg_reg[0]_0 ),
        .I3(\ovf_cnt_reg_reg[0]_1 ),
        .I4(\ovf_cnt_reg[15]_i_4_n_0 ),
        .I5(\ovf_cnt_reg[15]_i_5_n_0 ),
        .O(\ovf_cnt_reg[15]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h0008)) 
    \ovf_cnt_reg[15]_i_3 
       (.I0(plusOp[15]),
        .I1(s_axi_aresetn),
        .I2(\ovf_cnt_reg_reg[0]_0 ),
        .I3(\ovf_cnt_reg_reg[0]_1 ),
        .O(\ovf_cnt_reg[15]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hFFFF7FFF)) 
    \ovf_cnt_reg[15]_i_4 
       (.I0(ovf_cnt_reg[2]),
        .I1(ovf_cnt_reg[5]),
        .I2(ovf_cnt_reg[14]),
        .I3(ovf_cnt_reg[3]),
        .I4(\ovf_cnt_reg[15]_i_6_n_0 ),
        .O(\ovf_cnt_reg[15]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'h00008000)) 
    \ovf_cnt_reg[15]_i_5 
       (.I0(ovf_cnt_reg[12]),
        .I1(ovf_cnt_reg[7]),
        .I2(ovf_cnt_reg[8]),
        .I3(ovf_cnt_reg[13]),
        .I4(\ovf_cnt_reg[15]_i_7_n_0 ),
        .O(\ovf_cnt_reg[15]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h7FFF)) 
    \ovf_cnt_reg[15]_i_6 
       (.I0(ovf_cnt_reg[15]),
        .I1(ovf_cnt_reg[11]),
        .I2(ovf_cnt_reg[4]),
        .I3(ovf_cnt_reg[1]),
        .O(\ovf_cnt_reg[15]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h7FFF)) 
    \ovf_cnt_reg[15]_i_7 
       (.I0(ovf_cnt_reg[10]),
        .I1(ovf_cnt_reg[0]),
        .I2(ovf_cnt_reg[6]),
        .I3(ovf_cnt_reg[9]),
        .O(\ovf_cnt_reg[15]_i_7_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT4 #(
    .INIT(16'h0008)) 
    \ovf_cnt_reg[1]_i_1 
       (.I0(plusOp[1]),
        .I1(s_axi_aresetn),
        .I2(\ovf_cnt_reg_reg[0]_0 ),
        .I3(\ovf_cnt_reg_reg[0]_1 ),
        .O(\ovf_cnt_reg[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT4 #(
    .INIT(16'h0008)) 
    \ovf_cnt_reg[2]_i_1 
       (.I0(plusOp[2]),
        .I1(s_axi_aresetn),
        .I2(\ovf_cnt_reg_reg[0]_0 ),
        .I3(\ovf_cnt_reg_reg[0]_1 ),
        .O(\ovf_cnt_reg[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT4 #(
    .INIT(16'h0008)) 
    \ovf_cnt_reg[3]_i_1 
       (.I0(plusOp[3]),
        .I1(s_axi_aresetn),
        .I2(\ovf_cnt_reg_reg[0]_0 ),
        .I3(\ovf_cnt_reg_reg[0]_1 ),
        .O(\ovf_cnt_reg[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT4 #(
    .INIT(16'h0008)) 
    \ovf_cnt_reg[4]_i_1 
       (.I0(plusOp[4]),
        .I1(s_axi_aresetn),
        .I2(\ovf_cnt_reg_reg[0]_0 ),
        .I3(\ovf_cnt_reg_reg[0]_1 ),
        .O(\ovf_cnt_reg[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT4 #(
    .INIT(16'h0008)) 
    \ovf_cnt_reg[5]_i_1 
       (.I0(plusOp[5]),
        .I1(s_axi_aresetn),
        .I2(\ovf_cnt_reg_reg[0]_0 ),
        .I3(\ovf_cnt_reg_reg[0]_1 ),
        .O(\ovf_cnt_reg[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT4 #(
    .INIT(16'h0008)) 
    \ovf_cnt_reg[6]_i_1 
       (.I0(plusOp[6]),
        .I1(s_axi_aresetn),
        .I2(\ovf_cnt_reg_reg[0]_0 ),
        .I3(\ovf_cnt_reg_reg[0]_1 ),
        .O(\ovf_cnt_reg[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT4 #(
    .INIT(16'h0008)) 
    \ovf_cnt_reg[7]_i_1 
       (.I0(plusOp[7]),
        .I1(s_axi_aresetn),
        .I2(\ovf_cnt_reg_reg[0]_0 ),
        .I3(\ovf_cnt_reg_reg[0]_1 ),
        .O(\ovf_cnt_reg[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT4 #(
    .INIT(16'h0008)) 
    \ovf_cnt_reg[8]_i_1 
       (.I0(plusOp[8]),
        .I1(s_axi_aresetn),
        .I2(\ovf_cnt_reg_reg[0]_0 ),
        .I3(\ovf_cnt_reg_reg[0]_1 ),
        .O(\ovf_cnt_reg[8]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT4 #(
    .INIT(16'h0008)) 
    \ovf_cnt_reg[9]_i_1 
       (.I0(plusOp[9]),
        .I1(s_axi_aresetn),
        .I2(\ovf_cnt_reg_reg[0]_0 ),
        .I3(\ovf_cnt_reg_reg[0]_1 ),
        .O(\ovf_cnt_reg[9]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \ovf_cnt_reg_reg[0] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\ovf_cnt_reg[0]_i_1_n_0 ),
        .Q(ovf_cnt_reg[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \ovf_cnt_reg_reg[10] 
       (.C(s_axi_aclk),
        .CE(\ovf_cnt_reg[15]_i_2_n_0 ),
        .D(\ovf_cnt_reg[10]_i_1_n_0 ),
        .Q(ovf_cnt_reg[10]),
        .R(\ovf_cnt_reg[15]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \ovf_cnt_reg_reg[11] 
       (.C(s_axi_aclk),
        .CE(\ovf_cnt_reg[15]_i_2_n_0 ),
        .D(\ovf_cnt_reg[11]_i_1_n_0 ),
        .Q(ovf_cnt_reg[11]),
        .R(\ovf_cnt_reg[15]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \ovf_cnt_reg_reg[12] 
       (.C(s_axi_aclk),
        .CE(\ovf_cnt_reg[15]_i_2_n_0 ),
        .D(\ovf_cnt_reg[12]_i_1_n_0 ),
        .Q(ovf_cnt_reg[12]),
        .R(\ovf_cnt_reg[15]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \ovf_cnt_reg_reg[13] 
       (.C(s_axi_aclk),
        .CE(\ovf_cnt_reg[15]_i_2_n_0 ),
        .D(\ovf_cnt_reg[13]_i_1_n_0 ),
        .Q(ovf_cnt_reg[13]),
        .R(\ovf_cnt_reg[15]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \ovf_cnt_reg_reg[14] 
       (.C(s_axi_aclk),
        .CE(\ovf_cnt_reg[15]_i_2_n_0 ),
        .D(\ovf_cnt_reg[14]_i_1_n_0 ),
        .Q(ovf_cnt_reg[14]),
        .R(\ovf_cnt_reg[15]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \ovf_cnt_reg_reg[15] 
       (.C(s_axi_aclk),
        .CE(\ovf_cnt_reg[15]_i_2_n_0 ),
        .D(\ovf_cnt_reg[15]_i_3_n_0 ),
        .Q(ovf_cnt_reg[15]),
        .R(\ovf_cnt_reg[15]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \ovf_cnt_reg_reg[1] 
       (.C(s_axi_aclk),
        .CE(\ovf_cnt_reg[15]_i_2_n_0 ),
        .D(\ovf_cnt_reg[1]_i_1_n_0 ),
        .Q(ovf_cnt_reg[1]),
        .R(\ovf_cnt_reg[15]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \ovf_cnt_reg_reg[2] 
       (.C(s_axi_aclk),
        .CE(\ovf_cnt_reg[15]_i_2_n_0 ),
        .D(\ovf_cnt_reg[2]_i_1_n_0 ),
        .Q(ovf_cnt_reg[2]),
        .R(\ovf_cnt_reg[15]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \ovf_cnt_reg_reg[3] 
       (.C(s_axi_aclk),
        .CE(\ovf_cnt_reg[15]_i_2_n_0 ),
        .D(\ovf_cnt_reg[3]_i_1_n_0 ),
        .Q(ovf_cnt_reg[3]),
        .R(\ovf_cnt_reg[15]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \ovf_cnt_reg_reg[4] 
       (.C(s_axi_aclk),
        .CE(\ovf_cnt_reg[15]_i_2_n_0 ),
        .D(\ovf_cnt_reg[4]_i_1_n_0 ),
        .Q(ovf_cnt_reg[4]),
        .R(\ovf_cnt_reg[15]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \ovf_cnt_reg_reg[5] 
       (.C(s_axi_aclk),
        .CE(\ovf_cnt_reg[15]_i_2_n_0 ),
        .D(\ovf_cnt_reg[5]_i_1_n_0 ),
        .Q(ovf_cnt_reg[5]),
        .R(\ovf_cnt_reg[15]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \ovf_cnt_reg_reg[6] 
       (.C(s_axi_aclk),
        .CE(\ovf_cnt_reg[15]_i_2_n_0 ),
        .D(\ovf_cnt_reg[6]_i_1_n_0 ),
        .Q(ovf_cnt_reg[6]),
        .R(\ovf_cnt_reg[15]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \ovf_cnt_reg_reg[7] 
       (.C(s_axi_aclk),
        .CE(\ovf_cnt_reg[15]_i_2_n_0 ),
        .D(\ovf_cnt_reg[7]_i_1_n_0 ),
        .Q(ovf_cnt_reg[7]),
        .R(\ovf_cnt_reg[15]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \ovf_cnt_reg_reg[8] 
       (.C(s_axi_aclk),
        .CE(\ovf_cnt_reg[15]_i_2_n_0 ),
        .D(\ovf_cnt_reg[8]_i_1_n_0 ),
        .Q(ovf_cnt_reg[8]),
        .R(\ovf_cnt_reg[15]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \ovf_cnt_reg_reg[9] 
       (.C(s_axi_aclk),
        .CE(\ovf_cnt_reg[15]_i_2_n_0 ),
        .D(\ovf_cnt_reg[9]_i_1_n_0 ),
        .Q(ovf_cnt_reg[9]),
        .R(\ovf_cnt_reg[15]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 plusOp_carry
       (.CI(1'b0),
        .CO({plusOp_carry_n_0,plusOp_carry_n_1,plusOp_carry_n_2,plusOp_carry_n_3}),
        .CYINIT(ovf_cnt_reg[0]),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(plusOp[4:1]),
        .S(ovf_cnt_reg[4:1]));
  (* ADDER_THRESHOLD = "35" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 plusOp_carry__0
       (.CI(plusOp_carry_n_0),
        .CO({plusOp_carry__0_n_0,plusOp_carry__0_n_1,plusOp_carry__0_n_2,plusOp_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(plusOp[8:5]),
        .S(ovf_cnt_reg[8:5]));
  (* ADDER_THRESHOLD = "35" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 plusOp_carry__1
       (.CI(plusOp_carry__0_n_0),
        .CO({plusOp_carry__1_n_0,plusOp_carry__1_n_1,plusOp_carry__1_n_2,plusOp_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(plusOp[12:9]),
        .S(ovf_cnt_reg[12:9]));
  (* ADDER_THRESHOLD = "35" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 plusOp_carry__2
       (.CI(plusOp_carry__1_n_0),
        .CO({NLW_plusOp_carry__2_CO_UNCONNECTED[3:2],plusOp_carry__2_n_2,plusOp_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({NLW_plusOp_carry__2_O_UNCONNECTED[3],plusOp[15:13]}),
        .S({1'b0,ovf_cnt_reg[15:13]}));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \rd_ptr_reg[0]_i_1 
       (.I0(rd_ptr_reg_reg[0]),
        .O(plusOp__1[0]));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \rd_ptr_reg[1]_i_1 
       (.I0(rd_ptr_reg_reg[0]),
        .I1(rd_ptr_reg_reg[1]),
        .O(plusOp__1[1]));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \rd_ptr_reg[2]_i_1 
       (.I0(rd_ptr_reg_reg[2]),
        .I1(rd_ptr_reg_reg[1]),
        .I2(rd_ptr_reg_reg[0]),
        .O(plusOp__1[2]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \rd_ptr_reg[3]_i_1 
       (.I0(rd_ptr_reg_reg[3]),
        .I1(rd_ptr_reg_reg[0]),
        .I2(rd_ptr_reg_reg[1]),
        .I3(rd_ptr_reg_reg[2]),
        .O(plusOp__1[3]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \rd_ptr_reg[4]_i_1 
       (.I0(rd_ptr_reg_reg[4]),
        .I1(rd_ptr_reg_reg[2]),
        .I2(rd_ptr_reg_reg[1]),
        .I3(rd_ptr_reg_reg[0]),
        .I4(rd_ptr_reg_reg[3]),
        .O(plusOp__1[4]));
  LUT6 #(
    .INIT(64'h6AAAAAAAAAAAAAAA)) 
    \rd_ptr_reg[5]_i_1 
       (.I0(rd_ptr_reg_reg[5]),
        .I1(rd_ptr_reg_reg[3]),
        .I2(rd_ptr_reg_reg[0]),
        .I3(rd_ptr_reg_reg[1]),
        .I4(rd_ptr_reg_reg[2]),
        .I5(rd_ptr_reg_reg[4]),
        .O(plusOp__1[5]));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \rd_ptr_reg[6]_i_1 
       (.I0(rd_ptr_reg_reg[6]),
        .I1(\rd_ptr_reg[7]_i_3_n_0 ),
        .O(plusOp__1[6]));
  LUT6 #(
    .INIT(64'hFFFFFFFF00000200)) 
    \rd_ptr_reg[7]_i_1 
       (.I0(E),
        .I1(p_0_in_0[0]),
        .I2(p_0_in_0[1]),
        .I3(p_0_in_0[2]),
        .I4(\led_out[1]_INST_0_i_1_n_0 ),
        .I5(overflow_reg_i_2_n_0),
        .O(\rd_ptr_reg[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \rd_ptr_reg[7]_i_2 
       (.I0(rd_ptr_reg_reg[7]),
        .I1(\rd_ptr_reg[7]_i_3_n_0 ),
        .I2(rd_ptr_reg_reg[6]),
        .O(plusOp__1[7]));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \rd_ptr_reg[7]_i_3 
       (.I0(rd_ptr_reg_reg[5]),
        .I1(rd_ptr_reg_reg[3]),
        .I2(rd_ptr_reg_reg[0]),
        .I3(rd_ptr_reg_reg[1]),
        .I4(rd_ptr_reg_reg[2]),
        .I5(rd_ptr_reg_reg[4]),
        .O(\rd_ptr_reg[7]_i_3_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rd_ptr_reg_reg[0] 
       (.C(s_axi_aclk),
        .CE(\rd_ptr_reg[7]_i_1_n_0 ),
        .D(plusOp__1[0]),
        .Q(rd_ptr_reg_reg[0]),
        .R(wr_ptr_reg0));
  FDRE #(
    .INIT(1'b0)) 
    \rd_ptr_reg_reg[1] 
       (.C(s_axi_aclk),
        .CE(\rd_ptr_reg[7]_i_1_n_0 ),
        .D(plusOp__1[1]),
        .Q(rd_ptr_reg_reg[1]),
        .R(wr_ptr_reg0));
  FDRE #(
    .INIT(1'b0)) 
    \rd_ptr_reg_reg[2] 
       (.C(s_axi_aclk),
        .CE(\rd_ptr_reg[7]_i_1_n_0 ),
        .D(plusOp__1[2]),
        .Q(rd_ptr_reg_reg[2]),
        .R(wr_ptr_reg0));
  FDRE #(
    .INIT(1'b0)) 
    \rd_ptr_reg_reg[3] 
       (.C(s_axi_aclk),
        .CE(\rd_ptr_reg[7]_i_1_n_0 ),
        .D(plusOp__1[3]),
        .Q(rd_ptr_reg_reg[3]),
        .R(wr_ptr_reg0));
  FDRE #(
    .INIT(1'b0)) 
    \rd_ptr_reg_reg[4] 
       (.C(s_axi_aclk),
        .CE(\rd_ptr_reg[7]_i_1_n_0 ),
        .D(plusOp__1[4]),
        .Q(rd_ptr_reg_reg[4]),
        .R(wr_ptr_reg0));
  FDRE #(
    .INIT(1'b0)) 
    \rd_ptr_reg_reg[5] 
       (.C(s_axi_aclk),
        .CE(\rd_ptr_reg[7]_i_1_n_0 ),
        .D(plusOp__1[5]),
        .Q(rd_ptr_reg_reg[5]),
        .R(wr_ptr_reg0));
  FDRE #(
    .INIT(1'b0)) 
    \rd_ptr_reg_reg[6] 
       (.C(s_axi_aclk),
        .CE(\rd_ptr_reg[7]_i_1_n_0 ),
        .D(plusOp__1[6]),
        .Q(rd_ptr_reg_reg[6]),
        .R(wr_ptr_reg0));
  FDRE #(
    .INIT(1'b0)) 
    \rd_ptr_reg_reg[7] 
       (.C(s_axi_aclk),
        .CE(\rd_ptr_reg[7]_i_1_n_0 ),
        .D(plusOp__1[7]),
        .Q(rd_ptr_reg_reg[7]),
        .R(wr_ptr_reg0));
  (* ASYNC_REG *) 
  (* KEEP = "yes" *) 
  FDRE #(
    .INIT(1'b0)) 
    \sw_sync1_reg[0] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(sw_in[0]),
        .Q(sw_sync1[0]),
        .R(SR));
  (* ASYNC_REG *) 
  (* KEEP = "yes" *) 
  FDRE #(
    .INIT(1'b0)) 
    \sw_sync1_reg[1] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(sw_in[1]),
        .Q(sw_sync1[1]),
        .R(SR));
  (* ASYNC_REG *) 
  (* KEEP = "yes" *) 
  FDRE #(
    .INIT(1'b0)) 
    \sw_sync1_reg[2] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(sw_in[2]),
        .Q(sw_sync1[2]),
        .R(SR));
  (* ASYNC_REG *) 
  (* KEEP = "yes" *) 
  FDRE #(
    .INIT(1'b0)) 
    \sw_sync1_reg[3] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(sw_in[3]),
        .Q(sw_sync1[3]),
        .R(SR));
  (* ASYNC_REG *) 
  (* KEEP = "yes" *) 
  FDRE #(
    .INIT(1'b0)) 
    \sw_sync2_reg[0] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(sw_sync1[0]),
        .Q(sw_sync2[0]),
        .R(SR));
  (* ASYNC_REG *) 
  (* KEEP = "yes" *) 
  FDRE #(
    .INIT(1'b0)) 
    \sw_sync2_reg[1] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(sw_sync1[1]),
        .Q(sw_sync2[1]),
        .R(SR));
  (* ASYNC_REG *) 
  (* KEEP = "yes" *) 
  FDRE #(
    .INIT(1'b0)) 
    \sw_sync2_reg[2] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(sw_sync1[2]),
        .Q(sw_sync2[2]),
        .R(SR));
  (* ASYNC_REG *) 
  (* KEEP = "yes" *) 
  FDRE #(
    .INIT(1'b0)) 
    \sw_sync2_reg[3] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(sw_sync1[3]),
        .Q(sw_sync2[3]),
        .R(SR));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFF57FF)) 
    \tick_cnt[0]_i_1 
       (.I0(p_4_in[0]),
        .I1(p_4_in[1]),
        .I2(\led_out[2]_INST_0_i_1_n_0 ),
        .I3(s_axi_aresetn),
        .I4(\ovf_cnt_reg_reg[0]_0 ),
        .I5(do_write2),
        .O(\tick_cnt[0]_i_1_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \tick_cnt[0]_i_3 
       (.I0(tick_cnt_reg[0]),
        .O(\tick_cnt[0]_i_3_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tick_cnt_reg[0] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\tick_cnt_reg[0]_i_2_n_7 ),
        .Q(tick_cnt_reg[0]),
        .R(\tick_cnt[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \tick_cnt_reg[0]_i_2 
       (.CI(1'b0),
        .CO({\tick_cnt_reg[0]_i_2_n_0 ,\tick_cnt_reg[0]_i_2_n_1 ,\tick_cnt_reg[0]_i_2_n_2 ,\tick_cnt_reg[0]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b1}),
        .O({\tick_cnt_reg[0]_i_2_n_4 ,\tick_cnt_reg[0]_i_2_n_5 ,\tick_cnt_reg[0]_i_2_n_6 ,\tick_cnt_reg[0]_i_2_n_7 }),
        .S({tick_cnt_reg[3:1],\tick_cnt[0]_i_3_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \tick_cnt_reg[10] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\tick_cnt_reg[8]_i_1_n_5 ),
        .Q(tick_cnt_reg[10]),
        .R(\tick_cnt[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tick_cnt_reg[11] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\tick_cnt_reg[8]_i_1_n_4 ),
        .Q(tick_cnt_reg[11]),
        .R(\tick_cnt[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tick_cnt_reg[12] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\tick_cnt_reg[12]_i_1_n_7 ),
        .Q(tick_cnt_reg[12]),
        .R(\tick_cnt[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \tick_cnt_reg[12]_i_1 
       (.CI(\tick_cnt_reg[8]_i_1_n_0 ),
        .CO({\tick_cnt_reg[12]_i_1_n_0 ,\tick_cnt_reg[12]_i_1_n_1 ,\tick_cnt_reg[12]_i_1_n_2 ,\tick_cnt_reg[12]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\tick_cnt_reg[12]_i_1_n_4 ,\tick_cnt_reg[12]_i_1_n_5 ,\tick_cnt_reg[12]_i_1_n_6 ,\tick_cnt_reg[12]_i_1_n_7 }),
        .S(tick_cnt_reg[15:12]));
  FDRE #(
    .INIT(1'b0)) 
    \tick_cnt_reg[13] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\tick_cnt_reg[12]_i_1_n_6 ),
        .Q(tick_cnt_reg[13]),
        .R(\tick_cnt[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tick_cnt_reg[14] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\tick_cnt_reg[12]_i_1_n_5 ),
        .Q(tick_cnt_reg[14]),
        .R(\tick_cnt[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tick_cnt_reg[15] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\tick_cnt_reg[12]_i_1_n_4 ),
        .Q(tick_cnt_reg[15]),
        .R(\tick_cnt[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tick_cnt_reg[16] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\tick_cnt_reg[16]_i_1_n_7 ),
        .Q(tick_cnt_reg[16]),
        .R(\tick_cnt[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \tick_cnt_reg[16]_i_1 
       (.CI(\tick_cnt_reg[12]_i_1_n_0 ),
        .CO({\tick_cnt_reg[16]_i_1_n_0 ,\tick_cnt_reg[16]_i_1_n_1 ,\tick_cnt_reg[16]_i_1_n_2 ,\tick_cnt_reg[16]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\tick_cnt_reg[16]_i_1_n_4 ,\tick_cnt_reg[16]_i_1_n_5 ,\tick_cnt_reg[16]_i_1_n_6 ,\tick_cnt_reg[16]_i_1_n_7 }),
        .S(tick_cnt_reg[19:16]));
  FDRE #(
    .INIT(1'b0)) 
    \tick_cnt_reg[17] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\tick_cnt_reg[16]_i_1_n_6 ),
        .Q(tick_cnt_reg[17]),
        .R(\tick_cnt[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tick_cnt_reg[18] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\tick_cnt_reg[16]_i_1_n_5 ),
        .Q(tick_cnt_reg[18]),
        .R(\tick_cnt[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tick_cnt_reg[19] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\tick_cnt_reg[16]_i_1_n_4 ),
        .Q(tick_cnt_reg[19]),
        .R(\tick_cnt[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tick_cnt_reg[1] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\tick_cnt_reg[0]_i_2_n_6 ),
        .Q(tick_cnt_reg[1]),
        .R(\tick_cnt[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tick_cnt_reg[20] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\tick_cnt_reg[20]_i_1_n_7 ),
        .Q(tick_cnt_reg[20]),
        .R(\tick_cnt[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \tick_cnt_reg[20]_i_1 
       (.CI(\tick_cnt_reg[16]_i_1_n_0 ),
        .CO({\tick_cnt_reg[20]_i_1_n_0 ,\tick_cnt_reg[20]_i_1_n_1 ,\tick_cnt_reg[20]_i_1_n_2 ,\tick_cnt_reg[20]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\tick_cnt_reg[20]_i_1_n_4 ,\tick_cnt_reg[20]_i_1_n_5 ,\tick_cnt_reg[20]_i_1_n_6 ,\tick_cnt_reg[20]_i_1_n_7 }),
        .S(tick_cnt_reg[23:20]));
  FDRE #(
    .INIT(1'b0)) 
    \tick_cnt_reg[21] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\tick_cnt_reg[20]_i_1_n_6 ),
        .Q(tick_cnt_reg[21]),
        .R(\tick_cnt[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tick_cnt_reg[22] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\tick_cnt_reg[20]_i_1_n_5 ),
        .Q(tick_cnt_reg[22]),
        .R(\tick_cnt[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tick_cnt_reg[23] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\tick_cnt_reg[20]_i_1_n_4 ),
        .Q(tick_cnt_reg[23]),
        .R(\tick_cnt[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tick_cnt_reg[24] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\tick_cnt_reg[24]_i_1_n_7 ),
        .Q(tick_cnt_reg[24]),
        .R(\tick_cnt[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \tick_cnt_reg[24]_i_1 
       (.CI(\tick_cnt_reg[20]_i_1_n_0 ),
        .CO({\tick_cnt_reg[24]_i_1_n_0 ,\tick_cnt_reg[24]_i_1_n_1 ,\tick_cnt_reg[24]_i_1_n_2 ,\tick_cnt_reg[24]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\tick_cnt_reg[24]_i_1_n_4 ,\tick_cnt_reg[24]_i_1_n_5 ,\tick_cnt_reg[24]_i_1_n_6 ,\tick_cnt_reg[24]_i_1_n_7 }),
        .S(tick_cnt_reg[27:24]));
  FDRE #(
    .INIT(1'b0)) 
    \tick_cnt_reg[25] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\tick_cnt_reg[24]_i_1_n_6 ),
        .Q(tick_cnt_reg[25]),
        .R(\tick_cnt[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tick_cnt_reg[26] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\tick_cnt_reg[24]_i_1_n_5 ),
        .Q(tick_cnt_reg[26]),
        .R(\tick_cnt[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tick_cnt_reg[27] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\tick_cnt_reg[24]_i_1_n_4 ),
        .Q(tick_cnt_reg[27]),
        .R(\tick_cnt[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tick_cnt_reg[28] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\tick_cnt_reg[28]_i_1_n_7 ),
        .Q(tick_cnt_reg[28]),
        .R(\tick_cnt[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \tick_cnt_reg[28]_i_1 
       (.CI(\tick_cnt_reg[24]_i_1_n_0 ),
        .CO({\NLW_tick_cnt_reg[28]_i_1_CO_UNCONNECTED [3],\tick_cnt_reg[28]_i_1_n_1 ,\tick_cnt_reg[28]_i_1_n_2 ,\tick_cnt_reg[28]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\tick_cnt_reg[28]_i_1_n_4 ,\tick_cnt_reg[28]_i_1_n_5 ,\tick_cnt_reg[28]_i_1_n_6 ,\tick_cnt_reg[28]_i_1_n_7 }),
        .S(tick_cnt_reg[31:28]));
  FDRE #(
    .INIT(1'b0)) 
    \tick_cnt_reg[29] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\tick_cnt_reg[28]_i_1_n_6 ),
        .Q(tick_cnt_reg[29]),
        .R(\tick_cnt[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tick_cnt_reg[2] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\tick_cnt_reg[0]_i_2_n_5 ),
        .Q(tick_cnt_reg[2]),
        .R(\tick_cnt[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tick_cnt_reg[30] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\tick_cnt_reg[28]_i_1_n_5 ),
        .Q(tick_cnt_reg[30]),
        .R(\tick_cnt[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tick_cnt_reg[31] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\tick_cnt_reg[28]_i_1_n_4 ),
        .Q(tick_cnt_reg[31]),
        .R(\tick_cnt[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tick_cnt_reg[3] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\tick_cnt_reg[0]_i_2_n_4 ),
        .Q(tick_cnt_reg[3]),
        .R(\tick_cnt[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tick_cnt_reg[4] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\tick_cnt_reg[4]_i_1_n_7 ),
        .Q(tick_cnt_reg[4]),
        .R(\tick_cnt[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \tick_cnt_reg[4]_i_1 
       (.CI(\tick_cnt_reg[0]_i_2_n_0 ),
        .CO({\tick_cnt_reg[4]_i_1_n_0 ,\tick_cnt_reg[4]_i_1_n_1 ,\tick_cnt_reg[4]_i_1_n_2 ,\tick_cnt_reg[4]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\tick_cnt_reg[4]_i_1_n_4 ,\tick_cnt_reg[4]_i_1_n_5 ,\tick_cnt_reg[4]_i_1_n_6 ,\tick_cnt_reg[4]_i_1_n_7 }),
        .S(tick_cnt_reg[7:4]));
  FDRE #(
    .INIT(1'b0)) 
    \tick_cnt_reg[5] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\tick_cnt_reg[4]_i_1_n_6 ),
        .Q(tick_cnt_reg[5]),
        .R(\tick_cnt[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tick_cnt_reg[6] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\tick_cnt_reg[4]_i_1_n_5 ),
        .Q(tick_cnt_reg[6]),
        .R(\tick_cnt[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tick_cnt_reg[7] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\tick_cnt_reg[4]_i_1_n_4 ),
        .Q(tick_cnt_reg[7]),
        .R(\tick_cnt[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tick_cnt_reg[8] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\tick_cnt_reg[8]_i_1_n_7 ),
        .Q(tick_cnt_reg[8]),
        .R(\tick_cnt[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \tick_cnt_reg[8]_i_1 
       (.CI(\tick_cnt_reg[4]_i_1_n_0 ),
        .CO({\tick_cnt_reg[8]_i_1_n_0 ,\tick_cnt_reg[8]_i_1_n_1 ,\tick_cnt_reg[8]_i_1_n_2 ,\tick_cnt_reg[8]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\tick_cnt_reg[8]_i_1_n_4 ,\tick_cnt_reg[8]_i_1_n_5 ,\tick_cnt_reg[8]_i_1_n_6 ,\tick_cnt_reg[8]_i_1_n_7 }),
        .S(tick_cnt_reg[11:8]));
  FDRE #(
    .INIT(1'b0)) 
    \tick_cnt_reg[9] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\tick_cnt_reg[8]_i_1_n_6 ),
        .Q(tick_cnt_reg[9]),
        .R(\tick_cnt[0]_i_1_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \total_samples_reg[0]_i_2 
       (.I0(total_samples_reg_reg[0]),
        .O(\total_samples_reg[0]_i_2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \total_samples_reg_reg[0] 
       (.C(s_axi_aclk),
        .CE(total_samples_reg),
        .D(\total_samples_reg_reg[0]_i_1_n_7 ),
        .Q(total_samples_reg_reg[0]),
        .R(wr_ptr_reg0));
  (* ADDER_THRESHOLD = "11" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \total_samples_reg_reg[0]_i_1 
       (.CI(1'b0),
        .CO({\total_samples_reg_reg[0]_i_1_n_0 ,\total_samples_reg_reg[0]_i_1_n_1 ,\total_samples_reg_reg[0]_i_1_n_2 ,\total_samples_reg_reg[0]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b1}),
        .O({\total_samples_reg_reg[0]_i_1_n_4 ,\total_samples_reg_reg[0]_i_1_n_5 ,\total_samples_reg_reg[0]_i_1_n_6 ,\total_samples_reg_reg[0]_i_1_n_7 }),
        .S({total_samples_reg_reg[3:1],\total_samples_reg[0]_i_2_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \total_samples_reg_reg[10] 
       (.C(s_axi_aclk),
        .CE(total_samples_reg),
        .D(\total_samples_reg_reg[8]_i_1_n_5 ),
        .Q(total_samples_reg_reg[10]),
        .R(wr_ptr_reg0));
  FDRE #(
    .INIT(1'b0)) 
    \total_samples_reg_reg[11] 
       (.C(s_axi_aclk),
        .CE(total_samples_reg),
        .D(\total_samples_reg_reg[8]_i_1_n_4 ),
        .Q(total_samples_reg_reg[11]),
        .R(wr_ptr_reg0));
  FDRE #(
    .INIT(1'b0)) 
    \total_samples_reg_reg[12] 
       (.C(s_axi_aclk),
        .CE(total_samples_reg),
        .D(\total_samples_reg_reg[12]_i_1_n_7 ),
        .Q(total_samples_reg_reg[12]),
        .R(wr_ptr_reg0));
  (* ADDER_THRESHOLD = "11" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \total_samples_reg_reg[12]_i_1 
       (.CI(\total_samples_reg_reg[8]_i_1_n_0 ),
        .CO({\total_samples_reg_reg[12]_i_1_n_0 ,\total_samples_reg_reg[12]_i_1_n_1 ,\total_samples_reg_reg[12]_i_1_n_2 ,\total_samples_reg_reg[12]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\total_samples_reg_reg[12]_i_1_n_4 ,\total_samples_reg_reg[12]_i_1_n_5 ,\total_samples_reg_reg[12]_i_1_n_6 ,\total_samples_reg_reg[12]_i_1_n_7 }),
        .S(total_samples_reg_reg[15:12]));
  FDRE #(
    .INIT(1'b0)) 
    \total_samples_reg_reg[13] 
       (.C(s_axi_aclk),
        .CE(total_samples_reg),
        .D(\total_samples_reg_reg[12]_i_1_n_6 ),
        .Q(total_samples_reg_reg[13]),
        .R(wr_ptr_reg0));
  FDRE #(
    .INIT(1'b0)) 
    \total_samples_reg_reg[14] 
       (.C(s_axi_aclk),
        .CE(total_samples_reg),
        .D(\total_samples_reg_reg[12]_i_1_n_5 ),
        .Q(total_samples_reg_reg[14]),
        .R(wr_ptr_reg0));
  FDRE #(
    .INIT(1'b0)) 
    \total_samples_reg_reg[15] 
       (.C(s_axi_aclk),
        .CE(total_samples_reg),
        .D(\total_samples_reg_reg[12]_i_1_n_4 ),
        .Q(total_samples_reg_reg[15]),
        .R(wr_ptr_reg0));
  FDRE #(
    .INIT(1'b0)) 
    \total_samples_reg_reg[16] 
       (.C(s_axi_aclk),
        .CE(total_samples_reg),
        .D(\total_samples_reg_reg[16]_i_1_n_7 ),
        .Q(total_samples_reg_reg[16]),
        .R(wr_ptr_reg0));
  (* ADDER_THRESHOLD = "11" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \total_samples_reg_reg[16]_i_1 
       (.CI(\total_samples_reg_reg[12]_i_1_n_0 ),
        .CO({\total_samples_reg_reg[16]_i_1_n_0 ,\total_samples_reg_reg[16]_i_1_n_1 ,\total_samples_reg_reg[16]_i_1_n_2 ,\total_samples_reg_reg[16]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\total_samples_reg_reg[16]_i_1_n_4 ,\total_samples_reg_reg[16]_i_1_n_5 ,\total_samples_reg_reg[16]_i_1_n_6 ,\total_samples_reg_reg[16]_i_1_n_7 }),
        .S(total_samples_reg_reg[19:16]));
  FDRE #(
    .INIT(1'b0)) 
    \total_samples_reg_reg[17] 
       (.C(s_axi_aclk),
        .CE(total_samples_reg),
        .D(\total_samples_reg_reg[16]_i_1_n_6 ),
        .Q(total_samples_reg_reg[17]),
        .R(wr_ptr_reg0));
  FDRE #(
    .INIT(1'b0)) 
    \total_samples_reg_reg[18] 
       (.C(s_axi_aclk),
        .CE(total_samples_reg),
        .D(\total_samples_reg_reg[16]_i_1_n_5 ),
        .Q(total_samples_reg_reg[18]),
        .R(wr_ptr_reg0));
  FDRE #(
    .INIT(1'b0)) 
    \total_samples_reg_reg[19] 
       (.C(s_axi_aclk),
        .CE(total_samples_reg),
        .D(\total_samples_reg_reg[16]_i_1_n_4 ),
        .Q(total_samples_reg_reg[19]),
        .R(wr_ptr_reg0));
  FDRE #(
    .INIT(1'b0)) 
    \total_samples_reg_reg[1] 
       (.C(s_axi_aclk),
        .CE(total_samples_reg),
        .D(\total_samples_reg_reg[0]_i_1_n_6 ),
        .Q(total_samples_reg_reg[1]),
        .R(wr_ptr_reg0));
  FDRE #(
    .INIT(1'b0)) 
    \total_samples_reg_reg[20] 
       (.C(s_axi_aclk),
        .CE(total_samples_reg),
        .D(\total_samples_reg_reg[20]_i_1_n_7 ),
        .Q(total_samples_reg_reg[20]),
        .R(wr_ptr_reg0));
  (* ADDER_THRESHOLD = "11" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \total_samples_reg_reg[20]_i_1 
       (.CI(\total_samples_reg_reg[16]_i_1_n_0 ),
        .CO({\total_samples_reg_reg[20]_i_1_n_0 ,\total_samples_reg_reg[20]_i_1_n_1 ,\total_samples_reg_reg[20]_i_1_n_2 ,\total_samples_reg_reg[20]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\total_samples_reg_reg[20]_i_1_n_4 ,\total_samples_reg_reg[20]_i_1_n_5 ,\total_samples_reg_reg[20]_i_1_n_6 ,\total_samples_reg_reg[20]_i_1_n_7 }),
        .S(total_samples_reg_reg[23:20]));
  FDRE #(
    .INIT(1'b0)) 
    \total_samples_reg_reg[21] 
       (.C(s_axi_aclk),
        .CE(total_samples_reg),
        .D(\total_samples_reg_reg[20]_i_1_n_6 ),
        .Q(total_samples_reg_reg[21]),
        .R(wr_ptr_reg0));
  FDRE #(
    .INIT(1'b0)) 
    \total_samples_reg_reg[22] 
       (.C(s_axi_aclk),
        .CE(total_samples_reg),
        .D(\total_samples_reg_reg[20]_i_1_n_5 ),
        .Q(total_samples_reg_reg[22]),
        .R(wr_ptr_reg0));
  FDRE #(
    .INIT(1'b0)) 
    \total_samples_reg_reg[23] 
       (.C(s_axi_aclk),
        .CE(total_samples_reg),
        .D(\total_samples_reg_reg[20]_i_1_n_4 ),
        .Q(total_samples_reg_reg[23]),
        .R(wr_ptr_reg0));
  FDRE #(
    .INIT(1'b0)) 
    \total_samples_reg_reg[24] 
       (.C(s_axi_aclk),
        .CE(total_samples_reg),
        .D(\total_samples_reg_reg[24]_i_1_n_7 ),
        .Q(total_samples_reg_reg[24]),
        .R(wr_ptr_reg0));
  (* ADDER_THRESHOLD = "11" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \total_samples_reg_reg[24]_i_1 
       (.CI(\total_samples_reg_reg[20]_i_1_n_0 ),
        .CO({\total_samples_reg_reg[24]_i_1_n_0 ,\total_samples_reg_reg[24]_i_1_n_1 ,\total_samples_reg_reg[24]_i_1_n_2 ,\total_samples_reg_reg[24]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\total_samples_reg_reg[24]_i_1_n_4 ,\total_samples_reg_reg[24]_i_1_n_5 ,\total_samples_reg_reg[24]_i_1_n_6 ,\total_samples_reg_reg[24]_i_1_n_7 }),
        .S(total_samples_reg_reg[27:24]));
  FDRE #(
    .INIT(1'b0)) 
    \total_samples_reg_reg[25] 
       (.C(s_axi_aclk),
        .CE(total_samples_reg),
        .D(\total_samples_reg_reg[24]_i_1_n_6 ),
        .Q(total_samples_reg_reg[25]),
        .R(wr_ptr_reg0));
  FDRE #(
    .INIT(1'b0)) 
    \total_samples_reg_reg[26] 
       (.C(s_axi_aclk),
        .CE(total_samples_reg),
        .D(\total_samples_reg_reg[24]_i_1_n_5 ),
        .Q(total_samples_reg_reg[26]),
        .R(wr_ptr_reg0));
  FDRE #(
    .INIT(1'b0)) 
    \total_samples_reg_reg[27] 
       (.C(s_axi_aclk),
        .CE(total_samples_reg),
        .D(\total_samples_reg_reg[24]_i_1_n_4 ),
        .Q(total_samples_reg_reg[27]),
        .R(wr_ptr_reg0));
  FDRE #(
    .INIT(1'b0)) 
    \total_samples_reg_reg[28] 
       (.C(s_axi_aclk),
        .CE(total_samples_reg),
        .D(\total_samples_reg_reg[28]_i_1_n_7 ),
        .Q(total_samples_reg_reg[28]),
        .R(wr_ptr_reg0));
  (* ADDER_THRESHOLD = "11" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \total_samples_reg_reg[28]_i_1 
       (.CI(\total_samples_reg_reg[24]_i_1_n_0 ),
        .CO({\NLW_total_samples_reg_reg[28]_i_1_CO_UNCONNECTED [3],\total_samples_reg_reg[28]_i_1_n_1 ,\total_samples_reg_reg[28]_i_1_n_2 ,\total_samples_reg_reg[28]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\total_samples_reg_reg[28]_i_1_n_4 ,\total_samples_reg_reg[28]_i_1_n_5 ,\total_samples_reg_reg[28]_i_1_n_6 ,\total_samples_reg_reg[28]_i_1_n_7 }),
        .S(total_samples_reg_reg[31:28]));
  FDRE #(
    .INIT(1'b0)) 
    \total_samples_reg_reg[29] 
       (.C(s_axi_aclk),
        .CE(total_samples_reg),
        .D(\total_samples_reg_reg[28]_i_1_n_6 ),
        .Q(total_samples_reg_reg[29]),
        .R(wr_ptr_reg0));
  FDRE #(
    .INIT(1'b0)) 
    \total_samples_reg_reg[2] 
       (.C(s_axi_aclk),
        .CE(total_samples_reg),
        .D(\total_samples_reg_reg[0]_i_1_n_5 ),
        .Q(total_samples_reg_reg[2]),
        .R(wr_ptr_reg0));
  FDRE #(
    .INIT(1'b0)) 
    \total_samples_reg_reg[30] 
       (.C(s_axi_aclk),
        .CE(total_samples_reg),
        .D(\total_samples_reg_reg[28]_i_1_n_5 ),
        .Q(total_samples_reg_reg[30]),
        .R(wr_ptr_reg0));
  FDRE #(
    .INIT(1'b0)) 
    \total_samples_reg_reg[31] 
       (.C(s_axi_aclk),
        .CE(total_samples_reg),
        .D(\total_samples_reg_reg[28]_i_1_n_4 ),
        .Q(total_samples_reg_reg[31]),
        .R(wr_ptr_reg0));
  FDRE #(
    .INIT(1'b0)) 
    \total_samples_reg_reg[3] 
       (.C(s_axi_aclk),
        .CE(total_samples_reg),
        .D(\total_samples_reg_reg[0]_i_1_n_4 ),
        .Q(total_samples_reg_reg[3]),
        .R(wr_ptr_reg0));
  FDRE #(
    .INIT(1'b0)) 
    \total_samples_reg_reg[4] 
       (.C(s_axi_aclk),
        .CE(total_samples_reg),
        .D(\total_samples_reg_reg[4]_i_1_n_7 ),
        .Q(total_samples_reg_reg[4]),
        .R(wr_ptr_reg0));
  (* ADDER_THRESHOLD = "11" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \total_samples_reg_reg[4]_i_1 
       (.CI(\total_samples_reg_reg[0]_i_1_n_0 ),
        .CO({\total_samples_reg_reg[4]_i_1_n_0 ,\total_samples_reg_reg[4]_i_1_n_1 ,\total_samples_reg_reg[4]_i_1_n_2 ,\total_samples_reg_reg[4]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\total_samples_reg_reg[4]_i_1_n_4 ,\total_samples_reg_reg[4]_i_1_n_5 ,\total_samples_reg_reg[4]_i_1_n_6 ,\total_samples_reg_reg[4]_i_1_n_7 }),
        .S(total_samples_reg_reg[7:4]));
  FDRE #(
    .INIT(1'b0)) 
    \total_samples_reg_reg[5] 
       (.C(s_axi_aclk),
        .CE(total_samples_reg),
        .D(\total_samples_reg_reg[4]_i_1_n_6 ),
        .Q(total_samples_reg_reg[5]),
        .R(wr_ptr_reg0));
  FDRE #(
    .INIT(1'b0)) 
    \total_samples_reg_reg[6] 
       (.C(s_axi_aclk),
        .CE(total_samples_reg),
        .D(\total_samples_reg_reg[4]_i_1_n_5 ),
        .Q(total_samples_reg_reg[6]),
        .R(wr_ptr_reg0));
  FDRE #(
    .INIT(1'b0)) 
    \total_samples_reg_reg[7] 
       (.C(s_axi_aclk),
        .CE(total_samples_reg),
        .D(\total_samples_reg_reg[4]_i_1_n_4 ),
        .Q(total_samples_reg_reg[7]),
        .R(wr_ptr_reg0));
  FDRE #(
    .INIT(1'b0)) 
    \total_samples_reg_reg[8] 
       (.C(s_axi_aclk),
        .CE(total_samples_reg),
        .D(\total_samples_reg_reg[8]_i_1_n_7 ),
        .Q(total_samples_reg_reg[8]),
        .R(wr_ptr_reg0));
  (* ADDER_THRESHOLD = "11" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \total_samples_reg_reg[8]_i_1 
       (.CI(\total_samples_reg_reg[4]_i_1_n_0 ),
        .CO({\total_samples_reg_reg[8]_i_1_n_0 ,\total_samples_reg_reg[8]_i_1_n_1 ,\total_samples_reg_reg[8]_i_1_n_2 ,\total_samples_reg_reg[8]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\total_samples_reg_reg[8]_i_1_n_4 ,\total_samples_reg_reg[8]_i_1_n_5 ,\total_samples_reg_reg[8]_i_1_n_6 ,\total_samples_reg_reg[8]_i_1_n_7 }),
        .S(total_samples_reg_reg[11:8]));
  FDRE #(
    .INIT(1'b0)) 
    \total_samples_reg_reg[9] 
       (.C(s_axi_aclk),
        .CE(total_samples_reg),
        .D(\total_samples_reg_reg[8]_i_1_n_6 ),
        .Q(total_samples_reg_reg[9]),
        .R(wr_ptr_reg0));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \wr_ptr_reg[0]_i_1 
       (.I0(wr_ptr_reg_reg[0]),
        .O(plusOp__0[0]));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \wr_ptr_reg[1]_i_1 
       (.I0(wr_ptr_reg_reg[0]),
        .I1(wr_ptr_reg_reg[1]),
        .O(plusOp__0[1]));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \wr_ptr_reg[2]_i_1 
       (.I0(wr_ptr_reg_reg[2]),
        .I1(wr_ptr_reg_reg[1]),
        .I2(wr_ptr_reg_reg[0]),
        .O(plusOp__0[2]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \wr_ptr_reg[3]_i_1 
       (.I0(wr_ptr_reg_reg[3]),
        .I1(wr_ptr_reg_reg[0]),
        .I2(wr_ptr_reg_reg[1]),
        .I3(wr_ptr_reg_reg[2]),
        .O(plusOp__0[3]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \wr_ptr_reg[4]_i_1 
       (.I0(wr_ptr_reg_reg[4]),
        .I1(wr_ptr_reg_reg[2]),
        .I2(wr_ptr_reg_reg[1]),
        .I3(wr_ptr_reg_reg[0]),
        .I4(wr_ptr_reg_reg[3]),
        .O(plusOp__0[4]));
  LUT6 #(
    .INIT(64'h6AAAAAAAAAAAAAAA)) 
    \wr_ptr_reg[5]_i_1 
       (.I0(wr_ptr_reg_reg[5]),
        .I1(wr_ptr_reg_reg[3]),
        .I2(wr_ptr_reg_reg[0]),
        .I3(wr_ptr_reg_reg[1]),
        .I4(wr_ptr_reg_reg[2]),
        .I5(wr_ptr_reg_reg[4]),
        .O(plusOp__0[5]));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \wr_ptr_reg[6]_i_1 
       (.I0(wr_ptr_reg_reg[6]),
        .I1(\wr_ptr_reg[7]_i_3_n_0 ),
        .O(plusOp__0[6]));
  LUT1 #(
    .INIT(2'h1)) 
    \wr_ptr_reg[7]_i_1 
       (.I0(mem_reg_r1_0_63_0_2_i_2_n_0),
        .O(total_samples_reg));
  LUT3 #(
    .INIT(8'h6A)) 
    \wr_ptr_reg[7]_i_2 
       (.I0(wr_ptr_reg_reg[7]),
        .I1(\wr_ptr_reg[7]_i_3_n_0 ),
        .I2(wr_ptr_reg_reg[6]),
        .O(plusOp__0[7]));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \wr_ptr_reg[7]_i_3 
       (.I0(wr_ptr_reg_reg[5]),
        .I1(wr_ptr_reg_reg[3]),
        .I2(wr_ptr_reg_reg[0]),
        .I3(wr_ptr_reg_reg[1]),
        .I4(wr_ptr_reg_reg[2]),
        .I5(wr_ptr_reg_reg[4]),
        .O(\wr_ptr_reg[7]_i_3_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \wr_ptr_reg_reg[0] 
       (.C(s_axi_aclk),
        .CE(total_samples_reg),
        .D(plusOp__0[0]),
        .Q(wr_ptr_reg_reg[0]),
        .R(wr_ptr_reg0));
  FDRE #(
    .INIT(1'b0)) 
    \wr_ptr_reg_reg[1] 
       (.C(s_axi_aclk),
        .CE(total_samples_reg),
        .D(plusOp__0[1]),
        .Q(wr_ptr_reg_reg[1]),
        .R(wr_ptr_reg0));
  FDRE #(
    .INIT(1'b0)) 
    \wr_ptr_reg_reg[2] 
       (.C(s_axi_aclk),
        .CE(total_samples_reg),
        .D(plusOp__0[2]),
        .Q(wr_ptr_reg_reg[2]),
        .R(wr_ptr_reg0));
  FDRE #(
    .INIT(1'b0)) 
    \wr_ptr_reg_reg[3] 
       (.C(s_axi_aclk),
        .CE(total_samples_reg),
        .D(plusOp__0[3]),
        .Q(wr_ptr_reg_reg[3]),
        .R(wr_ptr_reg0));
  FDRE #(
    .INIT(1'b0)) 
    \wr_ptr_reg_reg[4] 
       (.C(s_axi_aclk),
        .CE(total_samples_reg),
        .D(plusOp__0[4]),
        .Q(wr_ptr_reg_reg[4]),
        .R(wr_ptr_reg0));
  FDRE #(
    .INIT(1'b0)) 
    \wr_ptr_reg_reg[5] 
       (.C(s_axi_aclk),
        .CE(total_samples_reg),
        .D(plusOp__0[5]),
        .Q(wr_ptr_reg_reg[5]),
        .R(wr_ptr_reg0));
  FDRE #(
    .INIT(1'b0)) 
    \wr_ptr_reg_reg[6] 
       (.C(s_axi_aclk),
        .CE(total_samples_reg),
        .D(plusOp__0[6]),
        .Q(wr_ptr_reg_reg[6]),
        .R(wr_ptr_reg0));
  FDRE #(
    .INIT(1'b0)) 
    \wr_ptr_reg_reg[7] 
       (.C(s_axi_aclk),
        .CE(total_samples_reg),
        .D(plusOp__0[7]),
        .Q(wr_ptr_reg_reg[7]),
        .R(wr_ptr_reg0));
endmodule

(* ORIG_REF_NAME = "ringbuf_ip_v1_0" *) 
module design_1_ringbuf_ip_0_0_ringbuf_ip_v1_0
   (S_AXI_AWREADY,
    S_AXI_WREADY,
    S_AXI_ARREADY,
    axi_rvalid_reg,
    s_axi_rdata,
    led_out,
    s_axi_bvalid,
    s_axi_aclk,
    s_axi_aresetn,
    s_axi_awaddr,
    s_axi_awvalid,
    s_axi_wvalid,
    s_axi_wdata,
    sw_in,
    s_axi_araddr,
    s_axi_arvalid,
    s_axi_wstrb,
    s_axi_bready,
    s_axi_rready);
  output S_AXI_AWREADY;
  output S_AXI_WREADY;
  output S_AXI_ARREADY;
  output axi_rvalid_reg;
  output [31:0]s_axi_rdata;
  output [3:0]led_out;
  output s_axi_bvalid;
  input s_axi_aclk;
  input s_axi_aresetn;
  input [2:0]s_axi_awaddr;
  input s_axi_awvalid;
  input s_axi_wvalid;
  input [31:0]s_axi_wdata;
  input [3:0]sw_in;
  input [2:0]s_axi_araddr;
  input s_axi_arvalid;
  input [3:0]s_axi_wstrb;
  input s_axi_bready;
  input s_axi_rready;

  wire S_AXI_ARREADY;
  wire S_AXI_AWREADY;
  wire S_AXI_WREADY;
  wire axi_rvalid_reg;
  wire [3:0]led_out;
  wire s_axi_aclk;
  wire [2:0]s_axi_araddr;
  wire s_axi_aresetn;
  wire s_axi_arvalid;
  wire [2:0]s_axi_awaddr;
  wire s_axi_awvalid;
  wire s_axi_bready;
  wire s_axi_bvalid;
  wire [31:0]s_axi_rdata;
  wire s_axi_rready;
  wire [31:0]s_axi_wdata;
  wire [3:0]s_axi_wstrb;
  wire s_axi_wvalid;
  wire [3:0]sw_in;

  design_1_ringbuf_ip_0_0_ringbuf_ip_v1_0_S_AXI ringbuf_ip_v1_0_S_AXI_inst
       (.S_AXI_ARREADY(S_AXI_ARREADY),
        .S_AXI_AWREADY(S_AXI_AWREADY),
        .S_AXI_WREADY(S_AXI_WREADY),
        .axi_rvalid_reg_0(axi_rvalid_reg),
        .led_out(led_out),
        .s_axi_aclk(s_axi_aclk),
        .s_axi_araddr(s_axi_araddr),
        .s_axi_aresetn(s_axi_aresetn),
        .s_axi_arvalid(s_axi_arvalid),
        .s_axi_awaddr(s_axi_awaddr),
        .s_axi_awvalid(s_axi_awvalid),
        .s_axi_bready(s_axi_bready),
        .s_axi_bvalid(s_axi_bvalid),
        .s_axi_rdata(s_axi_rdata),
        .s_axi_rready(s_axi_rready),
        .s_axi_wdata(s_axi_wdata),
        .s_axi_wstrb(s_axi_wstrb),
        .s_axi_wvalid(s_axi_wvalid),
        .sw_in(sw_in));
endmodule

(* ORIG_REF_NAME = "ringbuf_ip_v1_0_S_AXI" *) 
module design_1_ringbuf_ip_0_0_ringbuf_ip_v1_0_S_AXI
   (S_AXI_AWREADY,
    S_AXI_WREADY,
    S_AXI_ARREADY,
    axi_rvalid_reg_0,
    s_axi_rdata,
    led_out,
    s_axi_bvalid,
    s_axi_aclk,
    s_axi_aresetn,
    s_axi_awaddr,
    s_axi_awvalid,
    s_axi_wvalid,
    s_axi_wdata,
    sw_in,
    s_axi_araddr,
    s_axi_arvalid,
    s_axi_wstrb,
    s_axi_bready,
    s_axi_rready);
  output S_AXI_AWREADY;
  output S_AXI_WREADY;
  output S_AXI_ARREADY;
  output axi_rvalid_reg_0;
  output [31:0]s_axi_rdata;
  output [3:0]led_out;
  output s_axi_bvalid;
  input s_axi_aclk;
  input s_axi_aresetn;
  input [2:0]s_axi_awaddr;
  input s_axi_awvalid;
  input s_axi_wvalid;
  input [31:0]s_axi_wdata;
  input [3:0]sw_in;
  input [2:0]s_axi_araddr;
  input s_axi_arvalid;
  input [3:0]s_axi_wstrb;
  input s_axi_bready;
  input s_axi_rready;

  wire S_AXI_ARREADY;
  wire S_AXI_AWREADY;
  wire S_AXI_WREADY;
  wire aw_en_i_1_n_0;
  wire aw_en_reg_n_0;
  wire \axi_araddr[2]_i_1_n_0 ;
  wire \axi_araddr[3]_i_1_n_0 ;
  wire \axi_araddr[4]_i_1_n_0 ;
  wire axi_arready0;
  wire [4:2]axi_awaddr;
  wire \axi_awaddr[2]_i_1_n_0 ;
  wire \axi_awaddr[3]_i_1_n_0 ;
  wire \axi_awaddr[4]_i_1_n_0 ;
  wire axi_awready0;
  wire axi_bvalid_i_1_n_0;
  wire axi_rvalid_i_1_n_0;
  wire axi_rvalid_reg_0;
  wire axi_wready0;
  wire clear_pulse_reg_i_1_n_0;
  wire clear_pulse_reg_reg_n_0;
  wire clr_ovf_pulse_reg_i_1_n_0;
  wire clr_ovf_pulse_reg_reg_n_0;
  wire ctrl_en_reg_i_1_n_0;
  wire ctrl_en_reg_i_2_n_0;
  wire ctrl_overwrite_en_reg_i_1_n_0;
  wire [3:0]led_out;
  wire p_0_in;
  wire [2:0]p_0_in_0;
  wire [2:0]p_4_in;
  wire p_9_in;
  wire [7:0]peek_idx;
  wire peek_idx_reg;
  wire [31:0]period_reg;
  wire \period_reg[15]_i_1_n_0 ;
  wire \period_reg[23]_i_1_n_0 ;
  wire \period_reg[31]_i_1_n_0 ;
  wire \period_reg[31]_i_2_n_0 ;
  wire \period_reg[7]_i_1_n_0 ;
  wire [31:0]reg_data_out;
  wire s_axi_aclk;
  wire [2:0]s_axi_araddr;
  wire s_axi_aresetn;
  wire s_axi_arvalid;
  wire [2:0]s_axi_awaddr;
  wire s_axi_awvalid;
  wire s_axi_bready;
  wire s_axi_bvalid;
  wire [31:0]s_axi_rdata;
  wire s_axi_rready;
  wire [31:0]s_axi_wdata;
  wire [3:0]s_axi_wstrb;
  wire s_axi_wvalid;
  wire soft_trig_pulse_reg;
  wire soft_trig_pulse_reg_i_1_n_0;
  wire soft_trig_pulse_reg_reg_n_0;
  wire [3:0]sw_in;

  LUT6 #(
    .INIT(64'hFFFF88880FFF8888)) 
    aw_en_i_1
       (.I0(s_axi_bvalid),
        .I1(s_axi_bready),
        .I2(s_axi_wvalid),
        .I3(s_axi_awvalid),
        .I4(aw_en_reg_n_0),
        .I5(S_AXI_AWREADY),
        .O(aw_en_i_1_n_0));
  FDSE #(
    .INIT(1'b1)) 
    aw_en_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(aw_en_i_1_n_0),
        .Q(aw_en_reg_n_0),
        .S(p_0_in));
  LUT5 #(
    .INIT(32'hFFEF0020)) 
    \axi_araddr[2]_i_1 
       (.I0(s_axi_araddr[0]),
        .I1(S_AXI_ARREADY),
        .I2(s_axi_arvalid),
        .I3(axi_rvalid_reg_0),
        .I4(p_0_in_0[0]),
        .O(\axi_araddr[2]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFFEF0020)) 
    \axi_araddr[3]_i_1 
       (.I0(s_axi_araddr[1]),
        .I1(S_AXI_ARREADY),
        .I2(s_axi_arvalid),
        .I3(axi_rvalid_reg_0),
        .I4(p_0_in_0[1]),
        .O(\axi_araddr[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT5 #(
    .INIT(32'hFFEF0020)) 
    \axi_araddr[4]_i_1 
       (.I0(s_axi_araddr[2]),
        .I1(S_AXI_ARREADY),
        .I2(s_axi_arvalid),
        .I3(axi_rvalid_reg_0),
        .I4(p_0_in_0[2]),
        .O(\axi_araddr[4]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \axi_araddr_reg[2] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\axi_araddr[2]_i_1_n_0 ),
        .Q(p_0_in_0[0]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \axi_araddr_reg[3] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\axi_araddr[3]_i_1_n_0 ),
        .Q(p_0_in_0[1]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \axi_araddr_reg[4] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\axi_araddr[4]_i_1_n_0 ),
        .Q(p_0_in_0[2]),
        .R(p_0_in));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT3 #(
    .INIT(8'h04)) 
    axi_arready_i_1
       (.I0(S_AXI_ARREADY),
        .I1(s_axi_arvalid),
        .I2(axi_rvalid_reg_0),
        .O(axi_arready0));
  FDRE #(
    .INIT(1'b0)) 
    axi_arready_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(axi_arready0),
        .Q(S_AXI_ARREADY),
        .R(p_0_in));
  LUT6 #(
    .INIT(64'hEFFFFFFF20000000)) 
    \axi_awaddr[2]_i_1 
       (.I0(s_axi_awaddr[0]),
        .I1(S_AXI_AWREADY),
        .I2(aw_en_reg_n_0),
        .I3(s_axi_awvalid),
        .I4(s_axi_wvalid),
        .I5(axi_awaddr[2]),
        .O(\axi_awaddr[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hEFFFFFFF20000000)) 
    \axi_awaddr[3]_i_1 
       (.I0(s_axi_awaddr[1]),
        .I1(S_AXI_AWREADY),
        .I2(aw_en_reg_n_0),
        .I3(s_axi_awvalid),
        .I4(s_axi_wvalid),
        .I5(axi_awaddr[3]),
        .O(\axi_awaddr[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hEFFFFFFF20000000)) 
    \axi_awaddr[4]_i_1 
       (.I0(s_axi_awaddr[2]),
        .I1(S_AXI_AWREADY),
        .I2(aw_en_reg_n_0),
        .I3(s_axi_awvalid),
        .I4(s_axi_wvalid),
        .I5(axi_awaddr[4]),
        .O(\axi_awaddr[4]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \axi_awaddr_reg[2] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\axi_awaddr[2]_i_1_n_0 ),
        .Q(axi_awaddr[2]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \axi_awaddr_reg[3] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\axi_awaddr[3]_i_1_n_0 ),
        .Q(axi_awaddr[3]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \axi_awaddr_reg[4] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\axi_awaddr[4]_i_1_n_0 ),
        .Q(axi_awaddr[4]),
        .R(p_0_in));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT4 #(
    .INIT(16'h4000)) 
    axi_awready_i_2
       (.I0(S_AXI_AWREADY),
        .I1(aw_en_reg_n_0),
        .I2(s_axi_awvalid),
        .I3(s_axi_wvalid),
        .O(axi_awready0));
  FDRE #(
    .INIT(1'b0)) 
    axi_awready_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(axi_awready0),
        .Q(S_AXI_AWREADY),
        .R(p_0_in));
  LUT6 #(
    .INIT(64'h7444444444444444)) 
    axi_bvalid_i_1
       (.I0(s_axi_bready),
        .I1(s_axi_bvalid),
        .I2(S_AXI_AWREADY),
        .I3(S_AXI_WREADY),
        .I4(s_axi_wvalid),
        .I5(s_axi_awvalid),
        .O(axi_bvalid_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    axi_bvalid_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(axi_bvalid_i_1_n_0),
        .Q(s_axi_bvalid),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[0] 
       (.C(s_axi_aclk),
        .CE(p_9_in),
        .D(reg_data_out[0]),
        .Q(s_axi_rdata[0]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[10] 
       (.C(s_axi_aclk),
        .CE(p_9_in),
        .D(reg_data_out[10]),
        .Q(s_axi_rdata[10]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[11] 
       (.C(s_axi_aclk),
        .CE(p_9_in),
        .D(reg_data_out[11]),
        .Q(s_axi_rdata[11]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[12] 
       (.C(s_axi_aclk),
        .CE(p_9_in),
        .D(reg_data_out[12]),
        .Q(s_axi_rdata[12]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[13] 
       (.C(s_axi_aclk),
        .CE(p_9_in),
        .D(reg_data_out[13]),
        .Q(s_axi_rdata[13]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[14] 
       (.C(s_axi_aclk),
        .CE(p_9_in),
        .D(reg_data_out[14]),
        .Q(s_axi_rdata[14]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[15] 
       (.C(s_axi_aclk),
        .CE(p_9_in),
        .D(reg_data_out[15]),
        .Q(s_axi_rdata[15]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[16] 
       (.C(s_axi_aclk),
        .CE(p_9_in),
        .D(reg_data_out[16]),
        .Q(s_axi_rdata[16]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[17] 
       (.C(s_axi_aclk),
        .CE(p_9_in),
        .D(reg_data_out[17]),
        .Q(s_axi_rdata[17]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[18] 
       (.C(s_axi_aclk),
        .CE(p_9_in),
        .D(reg_data_out[18]),
        .Q(s_axi_rdata[18]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[19] 
       (.C(s_axi_aclk),
        .CE(p_9_in),
        .D(reg_data_out[19]),
        .Q(s_axi_rdata[19]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[1] 
       (.C(s_axi_aclk),
        .CE(p_9_in),
        .D(reg_data_out[1]),
        .Q(s_axi_rdata[1]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[20] 
       (.C(s_axi_aclk),
        .CE(p_9_in),
        .D(reg_data_out[20]),
        .Q(s_axi_rdata[20]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[21] 
       (.C(s_axi_aclk),
        .CE(p_9_in),
        .D(reg_data_out[21]),
        .Q(s_axi_rdata[21]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[22] 
       (.C(s_axi_aclk),
        .CE(p_9_in),
        .D(reg_data_out[22]),
        .Q(s_axi_rdata[22]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[23] 
       (.C(s_axi_aclk),
        .CE(p_9_in),
        .D(reg_data_out[23]),
        .Q(s_axi_rdata[23]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[24] 
       (.C(s_axi_aclk),
        .CE(p_9_in),
        .D(reg_data_out[24]),
        .Q(s_axi_rdata[24]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[25] 
       (.C(s_axi_aclk),
        .CE(p_9_in),
        .D(reg_data_out[25]),
        .Q(s_axi_rdata[25]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[26] 
       (.C(s_axi_aclk),
        .CE(p_9_in),
        .D(reg_data_out[26]),
        .Q(s_axi_rdata[26]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[27] 
       (.C(s_axi_aclk),
        .CE(p_9_in),
        .D(reg_data_out[27]),
        .Q(s_axi_rdata[27]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[28] 
       (.C(s_axi_aclk),
        .CE(p_9_in),
        .D(reg_data_out[28]),
        .Q(s_axi_rdata[28]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[29] 
       (.C(s_axi_aclk),
        .CE(p_9_in),
        .D(reg_data_out[29]),
        .Q(s_axi_rdata[29]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[2] 
       (.C(s_axi_aclk),
        .CE(p_9_in),
        .D(reg_data_out[2]),
        .Q(s_axi_rdata[2]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[30] 
       (.C(s_axi_aclk),
        .CE(p_9_in),
        .D(reg_data_out[30]),
        .Q(s_axi_rdata[30]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[31] 
       (.C(s_axi_aclk),
        .CE(p_9_in),
        .D(reg_data_out[31]),
        .Q(s_axi_rdata[31]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[3] 
       (.C(s_axi_aclk),
        .CE(p_9_in),
        .D(reg_data_out[3]),
        .Q(s_axi_rdata[3]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[4] 
       (.C(s_axi_aclk),
        .CE(p_9_in),
        .D(reg_data_out[4]),
        .Q(s_axi_rdata[4]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[5] 
       (.C(s_axi_aclk),
        .CE(p_9_in),
        .D(reg_data_out[5]),
        .Q(s_axi_rdata[5]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[6] 
       (.C(s_axi_aclk),
        .CE(p_9_in),
        .D(reg_data_out[6]),
        .Q(s_axi_rdata[6]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[7] 
       (.C(s_axi_aclk),
        .CE(p_9_in),
        .D(reg_data_out[7]),
        .Q(s_axi_rdata[7]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[8] 
       (.C(s_axi_aclk),
        .CE(p_9_in),
        .D(reg_data_out[8]),
        .Q(s_axi_rdata[8]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[9] 
       (.C(s_axi_aclk),
        .CE(p_9_in),
        .D(reg_data_out[9]),
        .Q(s_axi_rdata[9]),
        .R(p_0_in));
  LUT4 #(
    .INIT(16'h0F88)) 
    axi_rvalid_i_1
       (.I0(s_axi_arvalid),
        .I1(S_AXI_ARREADY),
        .I2(s_axi_rready),
        .I3(axi_rvalid_reg_0),
        .O(axi_rvalid_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    axi_rvalid_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(axi_rvalid_i_1_n_0),
        .Q(axi_rvalid_reg_0),
        .R(p_0_in));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT4 #(
    .INIT(16'h4000)) 
    axi_wready_i_1
       (.I0(S_AXI_WREADY),
        .I1(aw_en_reg_n_0),
        .I2(s_axi_awvalid),
        .I3(s_axi_wvalid),
        .O(axi_wready0));
  FDRE #(
    .INIT(1'b0)) 
    axi_wready_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(axi_wready0),
        .Q(S_AXI_WREADY),
        .R(p_0_in));
  LUT6 #(
    .INIT(64'h0000000000100000)) 
    clear_pulse_reg_i_1
       (.I0(axi_awaddr[3]),
        .I1(axi_awaddr[4]),
        .I2(s_axi_wstrb[0]),
        .I3(axi_awaddr[2]),
        .I4(s_axi_wdata[1]),
        .I5(soft_trig_pulse_reg),
        .O(clear_pulse_reg_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    clear_pulse_reg_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(clear_pulse_reg_i_1_n_0),
        .Q(clear_pulse_reg_reg_n_0),
        .R(1'b0));
  LUT6 #(
    .INIT(64'h0000000000100000)) 
    clr_ovf_pulse_reg_i_1
       (.I0(axi_awaddr[3]),
        .I1(axi_awaddr[4]),
        .I2(s_axi_wstrb[0]),
        .I3(axi_awaddr[2]),
        .I4(s_axi_wdata[3]),
        .I5(soft_trig_pulse_reg),
        .O(clr_ovf_pulse_reg_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT5 #(
    .INIT(32'h7FFFFFFF)) 
    clr_ovf_pulse_reg_i_2
       (.I0(s_axi_aresetn),
        .I1(s_axi_awvalid),
        .I2(s_axi_wvalid),
        .I3(S_AXI_WREADY),
        .I4(S_AXI_AWREADY),
        .O(soft_trig_pulse_reg));
  FDRE #(
    .INIT(1'b0)) 
    clr_ovf_pulse_reg_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(clr_ovf_pulse_reg_i_1_n_0),
        .Q(clr_ovf_pulse_reg_reg_n_0),
        .R(1'b0));
  LUT4 #(
    .INIT(16'hFB08)) 
    ctrl_en_reg_i_1
       (.I0(s_axi_wdata[0]),
        .I1(\period_reg[31]_i_2_n_0 ),
        .I2(ctrl_en_reg_i_2_n_0),
        .I3(p_4_in[0]),
        .O(ctrl_en_reg_i_1_n_0));
  LUT4 #(
    .INIT(16'hFFEF)) 
    ctrl_en_reg_i_2
       (.I0(axi_awaddr[3]),
        .I1(axi_awaddr[4]),
        .I2(s_axi_wstrb[0]),
        .I3(axi_awaddr[2]),
        .O(ctrl_en_reg_i_2_n_0));
  FDRE #(
    .INIT(1'b0)) 
    ctrl_en_reg_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(ctrl_en_reg_i_1_n_0),
        .Q(p_4_in[0]),
        .R(p_0_in));
  LUT4 #(
    .INIT(16'hFB08)) 
    ctrl_overwrite_en_reg_i_1
       (.I0(s_axi_wdata[2]),
        .I1(\period_reg[31]_i_2_n_0 ),
        .I2(ctrl_en_reg_i_2_n_0),
        .I3(p_4_in[2]),
        .O(ctrl_overwrite_en_reg_i_1_n_0));
  FDSE #(
    .INIT(1'b1)) 
    ctrl_overwrite_en_reg_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(ctrl_overwrite_en_reg_i_1_n_0),
        .Q(p_4_in[2]),
        .S(p_0_in));
  LUT5 #(
    .INIT(32'h40000000)) 
    \peek_idx_reg[7]_i_1 
       (.I0(axi_awaddr[3]),
        .I1(s_axi_wstrb[0]),
        .I2(axi_awaddr[4]),
        .I3(\period_reg[31]_i_2_n_0 ),
        .I4(axi_awaddr[2]),
        .O(peek_idx_reg));
  FDRE #(
    .INIT(1'b0)) 
    \peek_idx_reg_reg[0] 
       (.C(s_axi_aclk),
        .CE(peek_idx_reg),
        .D(s_axi_wdata[0]),
        .Q(peek_idx[0]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \peek_idx_reg_reg[1] 
       (.C(s_axi_aclk),
        .CE(peek_idx_reg),
        .D(s_axi_wdata[1]),
        .Q(peek_idx[1]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \peek_idx_reg_reg[2] 
       (.C(s_axi_aclk),
        .CE(peek_idx_reg),
        .D(s_axi_wdata[2]),
        .Q(peek_idx[2]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \peek_idx_reg_reg[3] 
       (.C(s_axi_aclk),
        .CE(peek_idx_reg),
        .D(s_axi_wdata[3]),
        .Q(peek_idx[3]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \peek_idx_reg_reg[4] 
       (.C(s_axi_aclk),
        .CE(peek_idx_reg),
        .D(s_axi_wdata[4]),
        .Q(peek_idx[4]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \peek_idx_reg_reg[5] 
       (.C(s_axi_aclk),
        .CE(peek_idx_reg),
        .D(s_axi_wdata[5]),
        .Q(peek_idx[5]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \peek_idx_reg_reg[6] 
       (.C(s_axi_aclk),
        .CE(peek_idx_reg),
        .D(s_axi_wdata[6]),
        .Q(peek_idx[6]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \peek_idx_reg_reg[7] 
       (.C(s_axi_aclk),
        .CE(peek_idx_reg),
        .D(s_axi_wdata[7]),
        .Q(peek_idx[7]),
        .R(p_0_in));
  LUT5 #(
    .INIT(32'h00000080)) 
    \period_reg[15]_i_1 
       (.I0(s_axi_wstrb[1]),
        .I1(axi_awaddr[2]),
        .I2(\period_reg[31]_i_2_n_0 ),
        .I3(axi_awaddr[4]),
        .I4(axi_awaddr[3]),
        .O(\period_reg[15]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000080)) 
    \period_reg[23]_i_1 
       (.I0(s_axi_wstrb[2]),
        .I1(axi_awaddr[2]),
        .I2(\period_reg[31]_i_2_n_0 ),
        .I3(axi_awaddr[4]),
        .I4(axi_awaddr[3]),
        .O(\period_reg[23]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000080)) 
    \period_reg[31]_i_1 
       (.I0(s_axi_wstrb[3]),
        .I1(axi_awaddr[2]),
        .I2(\period_reg[31]_i_2_n_0 ),
        .I3(axi_awaddr[4]),
        .I4(axi_awaddr[3]),
        .O(\period_reg[31]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \period_reg[31]_i_2 
       (.I0(S_AXI_AWREADY),
        .I1(S_AXI_WREADY),
        .I2(s_axi_wvalid),
        .I3(s_axi_awvalid),
        .O(\period_reg[31]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h00000080)) 
    \period_reg[7]_i_1 
       (.I0(s_axi_wstrb[0]),
        .I1(axi_awaddr[2]),
        .I2(\period_reg[31]_i_2_n_0 ),
        .I3(axi_awaddr[4]),
        .I4(axi_awaddr[3]),
        .O(\period_reg[7]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \period_reg_reg[0] 
       (.C(s_axi_aclk),
        .CE(\period_reg[7]_i_1_n_0 ),
        .D(s_axi_wdata[0]),
        .Q(period_reg[0]),
        .R(p_0_in));
  FDSE #(
    .INIT(1'b1)) 
    \period_reg_reg[10] 
       (.C(s_axi_aclk),
        .CE(\period_reg[15]_i_1_n_0 ),
        .D(s_axi_wdata[10]),
        .Q(period_reg[10]),
        .S(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \period_reg_reg[11] 
       (.C(s_axi_aclk),
        .CE(\period_reg[15]_i_1_n_0 ),
        .D(s_axi_wdata[11]),
        .Q(period_reg[11]),
        .R(p_0_in));
  FDSE #(
    .INIT(1'b1)) 
    \period_reg_reg[12] 
       (.C(s_axi_aclk),
        .CE(\period_reg[15]_i_1_n_0 ),
        .D(s_axi_wdata[12]),
        .Q(period_reg[12]),
        .S(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \period_reg_reg[13] 
       (.C(s_axi_aclk),
        .CE(\period_reg[15]_i_1_n_0 ),
        .D(s_axi_wdata[13]),
        .Q(period_reg[13]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \period_reg_reg[14] 
       (.C(s_axi_aclk),
        .CE(\period_reg[15]_i_1_n_0 ),
        .D(s_axi_wdata[14]),
        .Q(period_reg[14]),
        .R(p_0_in));
  FDSE #(
    .INIT(1'b1)) 
    \period_reg_reg[15] 
       (.C(s_axi_aclk),
        .CE(\period_reg[15]_i_1_n_0 ),
        .D(s_axi_wdata[15]),
        .Q(period_reg[15]),
        .S(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \period_reg_reg[16] 
       (.C(s_axi_aclk),
        .CE(\period_reg[23]_i_1_n_0 ),
        .D(s_axi_wdata[16]),
        .Q(period_reg[16]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \period_reg_reg[17] 
       (.C(s_axi_aclk),
        .CE(\period_reg[23]_i_1_n_0 ),
        .D(s_axi_wdata[17]),
        .Q(period_reg[17]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \period_reg_reg[18] 
       (.C(s_axi_aclk),
        .CE(\period_reg[23]_i_1_n_0 ),
        .D(s_axi_wdata[18]),
        .Q(period_reg[18]),
        .R(p_0_in));
  FDSE #(
    .INIT(1'b1)) 
    \period_reg_reg[19] 
       (.C(s_axi_aclk),
        .CE(\period_reg[23]_i_1_n_0 ),
        .D(s_axi_wdata[19]),
        .Q(period_reg[19]),
        .S(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \period_reg_reg[1] 
       (.C(s_axi_aclk),
        .CE(\period_reg[7]_i_1_n_0 ),
        .D(s_axi_wdata[1]),
        .Q(period_reg[1]),
        .R(p_0_in));
  FDSE #(
    .INIT(1'b1)) 
    \period_reg_reg[20] 
       (.C(s_axi_aclk),
        .CE(\period_reg[23]_i_1_n_0 ),
        .D(s_axi_wdata[20]),
        .Q(period_reg[20]),
        .S(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \period_reg_reg[21] 
       (.C(s_axi_aclk),
        .CE(\period_reg[23]_i_1_n_0 ),
        .D(s_axi_wdata[21]),
        .Q(period_reg[21]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \period_reg_reg[22] 
       (.C(s_axi_aclk),
        .CE(\period_reg[23]_i_1_n_0 ),
        .D(s_axi_wdata[22]),
        .Q(period_reg[22]),
        .R(p_0_in));
  FDSE #(
    .INIT(1'b1)) 
    \period_reg_reg[23] 
       (.C(s_axi_aclk),
        .CE(\period_reg[23]_i_1_n_0 ),
        .D(s_axi_wdata[23]),
        .Q(period_reg[23]),
        .S(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \period_reg_reg[24] 
       (.C(s_axi_aclk),
        .CE(\period_reg[31]_i_1_n_0 ),
        .D(s_axi_wdata[24]),
        .Q(period_reg[24]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \period_reg_reg[25] 
       (.C(s_axi_aclk),
        .CE(\period_reg[31]_i_1_n_0 ),
        .D(s_axi_wdata[25]),
        .Q(period_reg[25]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \period_reg_reg[26] 
       (.C(s_axi_aclk),
        .CE(\period_reg[31]_i_1_n_0 ),
        .D(s_axi_wdata[26]),
        .Q(period_reg[26]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \period_reg_reg[27] 
       (.C(s_axi_aclk),
        .CE(\period_reg[31]_i_1_n_0 ),
        .D(s_axi_wdata[27]),
        .Q(period_reg[27]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \period_reg_reg[28] 
       (.C(s_axi_aclk),
        .CE(\period_reg[31]_i_1_n_0 ),
        .D(s_axi_wdata[28]),
        .Q(period_reg[28]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \period_reg_reg[29] 
       (.C(s_axi_aclk),
        .CE(\period_reg[31]_i_1_n_0 ),
        .D(s_axi_wdata[29]),
        .Q(period_reg[29]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \period_reg_reg[2] 
       (.C(s_axi_aclk),
        .CE(\period_reg[7]_i_1_n_0 ),
        .D(s_axi_wdata[2]),
        .Q(period_reg[2]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \period_reg_reg[30] 
       (.C(s_axi_aclk),
        .CE(\period_reg[31]_i_1_n_0 ),
        .D(s_axi_wdata[30]),
        .Q(period_reg[30]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \period_reg_reg[31] 
       (.C(s_axi_aclk),
        .CE(\period_reg[31]_i_1_n_0 ),
        .D(s_axi_wdata[31]),
        .Q(period_reg[31]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \period_reg_reg[3] 
       (.C(s_axi_aclk),
        .CE(\period_reg[7]_i_1_n_0 ),
        .D(s_axi_wdata[3]),
        .Q(period_reg[3]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \period_reg_reg[4] 
       (.C(s_axi_aclk),
        .CE(\period_reg[7]_i_1_n_0 ),
        .D(s_axi_wdata[4]),
        .Q(period_reg[4]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \period_reg_reg[5] 
       (.C(s_axi_aclk),
        .CE(\period_reg[7]_i_1_n_0 ),
        .D(s_axi_wdata[5]),
        .Q(period_reg[5]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \period_reg_reg[6] 
       (.C(s_axi_aclk),
        .CE(\period_reg[7]_i_1_n_0 ),
        .D(s_axi_wdata[6]),
        .Q(period_reg[6]),
        .R(p_0_in));
  FDSE #(
    .INIT(1'b1)) 
    \period_reg_reg[7] 
       (.C(s_axi_aclk),
        .CE(\period_reg[7]_i_1_n_0 ),
        .D(s_axi_wdata[7]),
        .Q(period_reg[7]),
        .S(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \period_reg_reg[8] 
       (.C(s_axi_aclk),
        .CE(\period_reg[15]_i_1_n_0 ),
        .D(s_axi_wdata[8]),
        .Q(period_reg[8]),
        .R(p_0_in));
  FDSE #(
    .INIT(1'b1)) 
    \period_reg_reg[9] 
       (.C(s_axi_aclk),
        .CE(\period_reg[15]_i_1_n_0 ),
        .D(s_axi_wdata[9]),
        .Q(period_reg[9]),
        .S(p_0_in));
  LUT6 #(
    .INIT(64'h0000000000100000)) 
    soft_trig_pulse_reg_i_1
       (.I0(axi_awaddr[3]),
        .I1(axi_awaddr[4]),
        .I2(s_axi_wstrb[0]),
        .I3(axi_awaddr[2]),
        .I4(s_axi_wdata[4]),
        .I5(soft_trig_pulse_reg),
        .O(soft_trig_pulse_reg_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    soft_trig_pulse_reg_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(soft_trig_pulse_reg_i_1_n_0),
        .Q(soft_trig_pulse_reg_reg_n_0),
        .R(1'b0));
  design_1_ringbuf_ip_0_0_ringbuf_core u_ringbuf_core
       (.D(reg_data_out),
        .E(p_9_in),
        .Q(peek_idx),
        .SR(p_0_in),
        .\axi_rdata_reg[0] (axi_rvalid_reg_0),
        .\axi_rdata_reg[0]_0 (S_AXI_ARREADY),
        .\axi_rdata_reg[31] (period_reg),
        .led_out(led_out),
        .\ovf_cnt_reg_reg[0]_0 (clear_pulse_reg_reg_n_0),
        .\ovf_cnt_reg_reg[0]_1 (clr_ovf_pulse_reg_reg_n_0),
        .\ovf_cnt_reg_reg[15]_0 (soft_trig_pulse_reg_reg_n_0),
        .p_0_in_0(p_0_in_0),
        .p_4_in({p_4_in[2],p_4_in[0]}),
        .s_axi_aclk(s_axi_aclk),
        .s_axi_aresetn(s_axi_aresetn),
        .s_axi_arvalid(s_axi_arvalid),
        .sw_in(sw_in));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
