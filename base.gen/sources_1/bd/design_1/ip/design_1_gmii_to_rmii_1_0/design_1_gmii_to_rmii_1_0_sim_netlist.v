// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
// Date        : Fri Jan 16 16:22:36 2026
// Host        : gvl610 running 64-bit Ubuntu 25.10
// Command     : write_verilog -force -mode funcsim
//               /home/gvl610/dev/fpga/base/base.gen/sources_1/bd/design_1/ip/design_1_gmii_to_rmii_1_0/design_1_gmii_to_rmii_1_0_sim_netlist.v
// Design      : design_1_gmii_to_rmii_1_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_1_gmii_to_rmii_1_0,gmii_to_rmii,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "gmii_to_rmii,Vivado 2025.2" *) 
(* NotValidForBitStream *)
module design_1_gmii_to_rmii_1_0
   (Clk,
    aSpeedIs100,
    aPhyCrsDv,
    cPhyRxd,
    cPhyRxEr,
    cPhyTxd,
    cPhyTxEn,
    cMacTxd,
    cMacTxEn,
    cMacTxEr,
    cMacRxd,
    cMacRxDv,
    cMacRxEr,
    cMacCrs,
    cMacCol,
    cMacTxClk,
    cMacRxClk);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 Clk CLK" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME Clk, FREQ_HZ 50000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_EthRmiiRefClk, INSERT_VIP 0" *) input Clk;
  input aSpeedIs100;
  input aPhyCrsDv;
  input [1:0]cPhyRxd;
  input cPhyRxEr;
  output [1:0]cPhyTxd;
  output cPhyTxEn;
  (* dont_touch = "true" *) input [7:0]cMacTxd;
  (* dont_touch = "true" *) input cMacTxEn;
  (* dont_touch = "true" *) input cMacTxEr;
  output [7:0]cMacRxd;
  output cMacRxDv;
  output cMacRxEr;
  output cMacCrs;
  output cMacCol;
  output cMacTxClk;
  output cMacRxClk;

  wire Clk;
  wire aPhyCrsDv;
  wire aSpeedIs100;
  wire cMacCol;
  wire cMacCrs;
  wire cMacRxClk;
  wire cMacRxDv;
  wire cMacRxEr;
  wire [7:0]cMacRxd;
  wire cMacTxClk;
  wire cMacTxEn;
  wire cMacTxEr;
  wire [7:0]cMacTxd;
  wire cPhyRxEr;
  wire [1:0]cPhyRxd;
  wire cPhyTxEn;
  wire [1:0]cPhyTxd;

  design_1_gmii_to_rmii_1_0_gmii_to_rmii inst
       (.Clk(Clk),
        .aPhyCrsDv(aPhyCrsDv),
        .aSpeedIs100(aSpeedIs100),
        .cMacCol(cMacCol),
        .cMacCrs(cMacCrs),
        .cMacRxClk(cMacRxClk),
        .cMacRxDv(cMacRxDv),
        .cMacRxEr(cMacRxEr),
        .cMacRxd(cMacRxd),
        .cMacTxClk(cMacTxClk),
        .cMacTxEn(cMacTxEn),
        .cMacTxEr(cMacTxEr),
        .cMacTxd(cMacTxd),
        .cPhyRxEr(cPhyRxEr),
        .cPhyRxd(cPhyRxd),
        .cPhyTxEn(cPhyTxEn),
        .cPhyTxd(cPhyTxd));
endmodule

(* ORIG_REF_NAME = "gmii_to_rmii" *) 
module design_1_gmii_to_rmii_1_0_gmii_to_rmii
   (cMacRxd,
    cMacRxDv,
    cMacRxEr,
    cMacCrs,
    cMacCol,
    cMacTxClk,
    cMacRxClk,
    cPhyTxd,
    cPhyTxEn,
    cMacTxd,
    cMacTxEn,
    aPhyCrsDv,
    cMacTxEr,
    Clk,
    cPhyRxd,
    cPhyRxEr,
    aSpeedIs100);
  output [7:0]cMacRxd;
  output cMacRxDv;
  output cMacRxEr;
  output cMacCrs;
  output cMacCol;
  output cMacTxClk;
  output cMacRxClk;
  output [1:0]cPhyTxd;
  output cPhyTxEn;
  input [7:0]cMacTxd;
  input cMacTxEn;
  input aPhyCrsDv;
  input cMacTxEr;
  input Clk;
  input [1:0]cPhyRxd;
  input cPhyRxEr;
  input aSpeedIs100;

  wire Clk;
  (* DONT_TOUCH *) wire aPhyCrsDv;
  wire aSpeedIs100;
  (* DONT_TOUCH *) wire cMacCol;
  wire cMacCol_reg0;
  (* DONT_TOUCH *) wire cMacRxClk;
  (* DONT_TOUCH *) wire cMacRxDv;
  wire cMacRxDv0;
  (* DONT_TOUCH *) wire cMacRxEr;
  wire cMacRxEr_i_1_n_0;
  (* DONT_TOUCH *) wire [7:0]cMacRxd;
  wire \cMacRxd[3]_i_1_n_0 ;
  (* DONT_TOUCH *) wire cMacTxClk;
  (* DONT_TOUCH *) wire cMacTxEn;
  (* DONT_TOUCH *) wire cMacTxEr;
  (* DONT_TOUCH *) wire [7:0]cMacTxd;
  wire cPhyRxEr;
  wire [1:0]cPhyRxd;
  wire cPhyTxEn;
  wire [1:0]cPhyTxd;
  wire \cPhyTxd[0]_i_1_n_0 ;
  wire \cPhyTxd[1]_i_1_n_0 ;
  wire \clk_div_counter[3]_i_1_n_0 ;
  wire [3:0]clk_div_counter_reg;
  wire crs_dv_latched;
  wire mac_clk_int;
  wire mac_clk_int_i_1_n_0;
  wire [3:0]p_0_in;
  wire rmii_cycle_low;
  wire rmii_cycle_low_reg_n_0;
  wire rx_er_latched;
  wire [1:0]rxd_lower_latched;

  assign cMacCrs = aPhyCrsDv;
  (* BOX_TYPE = "PRIMITIVE" *) 
  BUFG RxClk_bufg
       (.I(mac_clk_int),
        .O(cMacRxClk));
  (* BOX_TYPE = "PRIMITIVE" *) 
  BUFG TxClk_bufg
       (.I(mac_clk_int),
        .O(cMacTxClk));
  LUT2 #(
    .INIT(4'h8)) 
    cMacCol_i_1
       (.I0(cMacTxEn),
        .I1(aPhyCrsDv),
        .O(cMacCol_reg0));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDRE cMacCol_reg
       (.C(Clk),
        .CE(1'b1),
        .D(cMacCol_reg0),
        .Q(cMacCol),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h8)) 
    cMacRxDv_i_1
       (.I0(aPhyCrsDv),
        .I1(crs_dv_latched),
        .O(cMacRxDv0));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDRE cMacRxDv_reg
       (.C(Clk),
        .CE(\cMacRxd[3]_i_1_n_0 ),
        .D(cMacRxDv0),
        .Q(cMacRxDv),
        .R(1'b0));
  LUT2 #(
    .INIT(4'hE)) 
    cMacRxEr_i_1
       (.I0(cPhyRxEr),
        .I1(rx_er_latched),
        .O(cMacRxEr_i_1_n_0));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDRE cMacRxEr_reg
       (.C(Clk),
        .CE(\cMacRxd[3]_i_1_n_0 ),
        .D(cMacRxEr_i_1_n_0),
        .Q(cMacRxEr),
        .R(1'b0));
  LUT1 #(
    .INIT(2'h1)) 
    \cMacRxd[3]_i_1 
       (.I0(rmii_cycle_low_reg_n_0),
        .O(\cMacRxd[3]_i_1_n_0 ));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDRE \cMacRxd_reg[0] 
       (.C(Clk),
        .CE(\cMacRxd[3]_i_1_n_0 ),
        .D(rxd_lower_latched[0]),
        .Q(cMacRxd[0]),
        .R(1'b0));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDRE \cMacRxd_reg[1] 
       (.C(Clk),
        .CE(\cMacRxd[3]_i_1_n_0 ),
        .D(rxd_lower_latched[1]),
        .Q(cMacRxd[1]),
        .R(1'b0));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDRE \cMacRxd_reg[2] 
       (.C(Clk),
        .CE(\cMacRxd[3]_i_1_n_0 ),
        .D(cPhyRxd[0]),
        .Q(cMacRxd[2]),
        .R(1'b0));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDRE \cMacRxd_reg[3] 
       (.C(Clk),
        .CE(\cMacRxd[3]_i_1_n_0 ),
        .D(cPhyRxd[1]),
        .Q(cMacRxd[3]),
        .R(1'b0));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDRE \cMacRxd_reg[4] 
       (.C(Clk),
        .CE(1'b1),
        .D(cMacRxd[4]),
        .Q(cMacRxd[4]),
        .R(\cMacRxd[3]_i_1_n_0 ));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDRE \cMacRxd_reg[5] 
       (.C(Clk),
        .CE(1'b1),
        .D(cMacRxd[5]),
        .Q(cMacRxd[5]),
        .R(\cMacRxd[3]_i_1_n_0 ));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDRE \cMacRxd_reg[6] 
       (.C(Clk),
        .CE(1'b1),
        .D(cMacRxd[6]),
        .Q(cMacRxd[6]),
        .R(\cMacRxd[3]_i_1_n_0 ));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDRE \cMacRxd_reg[7] 
       (.C(Clk),
        .CE(1'b1),
        .D(cMacRxd[7]),
        .Q(cMacRxd[7]),
        .R(\cMacRxd[3]_i_1_n_0 ));
  FDRE cPhyTxEn_reg
       (.C(Clk),
        .CE(1'b1),
        .D(cMacTxEn),
        .Q(cPhyTxEn),
        .R(1'b0));
  LUT3 #(
    .INIT(8'hB8)) 
    \cPhyTxd[0]_i_1 
       (.I0(cMacTxd[0]),
        .I1(rmii_cycle_low_reg_n_0),
        .I2(cMacTxd[2]),
        .O(\cPhyTxd[0]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \cPhyTxd[1]_i_1 
       (.I0(cMacTxd[1]),
        .I1(rmii_cycle_low_reg_n_0),
        .I2(cMacTxd[3]),
        .O(\cPhyTxd[1]_i_1_n_0 ));
  FDRE \cPhyTxd_reg[0] 
       (.C(Clk),
        .CE(1'b1),
        .D(\cPhyTxd[0]_i_1_n_0 ),
        .Q(cPhyTxd[0]),
        .R(1'b0));
  FDRE \cPhyTxd_reg[1] 
       (.C(Clk),
        .CE(1'b1),
        .D(\cPhyTxd[1]_i_1_n_0 ),
        .Q(cPhyTxd[1]),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \clk_div_counter[0]_i_1 
       (.I0(clk_div_counter_reg[0]),
        .O(p_0_in[0]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \clk_div_counter[1]_i_1 
       (.I0(clk_div_counter_reg[0]),
        .I1(clk_div_counter_reg[1]),
        .O(p_0_in[1]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \clk_div_counter[2]_i_1 
       (.I0(clk_div_counter_reg[0]),
        .I1(clk_div_counter_reg[1]),
        .I2(clk_div_counter_reg[2]),
        .O(p_0_in[2]));
  LUT5 #(
    .INIT(32'hEEEEEEE8)) 
    \clk_div_counter[3]_i_1 
       (.I0(aSpeedIs100),
        .I1(clk_div_counter_reg[3]),
        .I2(clk_div_counter_reg[2]),
        .I3(clk_div_counter_reg[0]),
        .I4(clk_div_counter_reg[1]),
        .O(\clk_div_counter[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \clk_div_counter[3]_i_2 
       (.I0(clk_div_counter_reg[1]),
        .I1(clk_div_counter_reg[0]),
        .I2(clk_div_counter_reg[2]),
        .I3(clk_div_counter_reg[3]),
        .O(p_0_in[3]));
  FDRE #(
    .INIT(1'b0)) 
    \clk_div_counter_reg[0] 
       (.C(Clk),
        .CE(1'b1),
        .D(p_0_in[0]),
        .Q(clk_div_counter_reg[0]),
        .R(\clk_div_counter[3]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \clk_div_counter_reg[1] 
       (.C(Clk),
        .CE(1'b1),
        .D(p_0_in[1]),
        .Q(clk_div_counter_reg[1]),
        .R(\clk_div_counter[3]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \clk_div_counter_reg[2] 
       (.C(Clk),
        .CE(1'b1),
        .D(p_0_in[2]),
        .Q(clk_div_counter_reg[2]),
        .R(\clk_div_counter[3]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \clk_div_counter_reg[3] 
       (.C(Clk),
        .CE(1'b1),
        .D(p_0_in[3]),
        .Q(clk_div_counter_reg[3]),
        .R(\clk_div_counter[3]_i_1_n_0 ));
  FDRE crs_dv_latched_reg
       (.C(Clk),
        .CE(rmii_cycle_low_reg_n_0),
        .D(aPhyCrsDv),
        .Q(crs_dv_latched),
        .R(1'b0));
  LUT6 #(
    .INIT(64'h00005557FFFFAAA8)) 
    mac_clk_int_i_1
       (.I0(clk_div_counter_reg[3]),
        .I1(clk_div_counter_reg[2]),
        .I2(clk_div_counter_reg[0]),
        .I3(clk_div_counter_reg[1]),
        .I4(aSpeedIs100),
        .I5(mac_clk_int),
        .O(mac_clk_int_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    mac_clk_int_reg
       (.C(Clk),
        .CE(1'b1),
        .D(mac_clk_int_i_1_n_0),
        .Q(mac_clk_int),
        .R(1'b0));
  LUT1 #(
    .INIT(2'h1)) 
    rmii_cycle_low_i_1
       (.I0(mac_clk_int),
        .O(rmii_cycle_low));
  FDRE #(
    .INIT(1'b0)) 
    rmii_cycle_low_reg
       (.C(Clk),
        .CE(1'b1),
        .D(rmii_cycle_low),
        .Q(rmii_cycle_low_reg_n_0),
        .R(1'b0));
  FDRE rx_er_latched_reg
       (.C(Clk),
        .CE(rmii_cycle_low_reg_n_0),
        .D(cPhyRxEr),
        .Q(rx_er_latched),
        .R(1'b0));
  FDRE \rxd_lower_latched_reg[0] 
       (.C(Clk),
        .CE(rmii_cycle_low_reg_n_0),
        .D(cPhyRxd[0]),
        .Q(rxd_lower_latched[0]),
        .R(1'b0));
  FDRE \rxd_lower_latched_reg[1] 
       (.C(Clk),
        .CE(rmii_cycle_low_reg_n_0),
        .D(cPhyRxd[1]),
        .Q(rxd_lower_latched[1]),
        .R(1'b0));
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
