// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
// Date        : Fri Jan 16 20:50:48 2026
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
    cMacTxEn,
    cMacTxEr,
    cMacTxd,
    Clk,
    aPhyCrsDv,
    cPhyRxd,
    cPhyRxEr);
  output [7:0]cMacRxd;
  output cMacRxDv;
  output cMacRxEr;
  output cMacCrs;
  output cMacCol;
  output cMacTxClk;
  output cMacRxClk;
  output [1:0]cPhyTxd;
  output cPhyTxEn;
  input cMacTxEn;
  input cMacTxEr;
  input [7:0]cMacTxd;
  input Clk;
  input aPhyCrsDv;
  input [1:0]cPhyRxd;
  input cPhyRxEr;

  wire Clk;
  wire aPhyCrsDv;
  wire action;
  wire action0_n_0;
  (* DONT_TOUCH *) wire cMacCol;
  (* DONT_TOUCH *) wire cMacCrs;
  (* DONT_TOUCH *) wire cMacRxClk;
  (* DONT_TOUCH *) wire cMacRxDv;
  wire cMacRxDv_i_1_n_0;
  (* DONT_TOUCH *) wire cMacRxEr;
  wire cMacRxEr_i_1_n_0;
  (* DONT_TOUCH *) wire [7:0]cMacRxd;
  wire \cMacRxd[0]_i_1_n_0 ;
  wire \cMacRxd[1]_i_1_n_0 ;
  wire \cMacRxd[2]_i_1_n_0 ;
  wire \cMacRxd[3]_i_1_n_0 ;
  wire \cMacRxd[4]_i_1_n_0 ;
  wire \cMacRxd[5]_i_1_n_0 ;
  wire \cMacRxd[6]_i_1_n_0 ;
  wire \cMacRxd[7]_i_1_n_0 ;
  (* DONT_TOUCH *) wire cMacTxClk;
  (* DONT_TOUCH *) wire cMacTxEn;
  (* DONT_TOUCH *) wire cMacTxEr;
  (* DONT_TOUCH *) wire [7:0]cMacTxd;
  wire cPhyRxEr;
  wire [1:0]cPhyRxd;
  wire cPhyTxEn;
  wire [1:0]cPhyTxd;
  wire \cnt_action[0]_i_1_n_0 ;
  wire \cnt_action[1]_i_1_n_0 ;
  wire \cnt_action[2]_i_1_n_0 ;
  wire \cnt_action[3]_i_1_n_0 ;
  wire [3:0]cnt_action_reg;
  wire mac_mii_rxc_reg;
  wire mac_mii_rxc_reg_i_1_n_0;
  wire mac_mii_txc_reg;
  wire mac_mii_txc_reg_i_1_n_0;
  wire mode_speed_r;
  wire [3:0]p_0_in;
  wire [3:0]p_1_in;
  wire \por_counter[4]_i_1_n_0 ;
  wire [4:0]por_counter_reg;
  wire rmii_crsdv_r;
  wire rmii_rxer_r;
  wire rmii_rxer_rr;
  wire \rmii_txd_int[0]_i_1_n_0 ;
  wire \rmii_txd_int[1]_i_1_n_0 ;
  wire \rmii_txd_int_reg_n_0_[0] ;
  wire \rmii_txd_int_reg_n_0_[1] ;
  wire \rmii_txd_r[0]_i_1_n_0 ;
  wire \rmii_txd_r[1]_i_1_n_0 ;
  wire \rmii_txd_r_reg_n_0_[0] ;
  wire \rmii_txd_r_reg_n_0_[1] ;
  wire rmii_txen_int;
  wire rmii_txen_int_i_1_n_0;
  wire rstn;
  wire rstn_async;
  wire rstn_async_inv_i_1_n_0;
  wire rstn_inv_i_1_n_0;
  wire [7:7]rstn_shift;
  wire \rstn_shift[1]_i_1_n_0 ;
  wire \rstn_shift[2]_i_1_n_0 ;
  wire \rstn_shift[3]_i_1_n_0 ;
  wire \rstn_shift[4]_i_1_n_0 ;
  wire \rstn_shift[5]_i_1_n_0 ;
  wire \rstn_shift[6]_i_1_n_0 ;
  wire \rstn_shift[7]_i_1_n_0 ;
  wire \rstn_shift_reg_n_0_[0] ;
  wire \rstn_shift_reg_n_0_[1] ;
  wire \rstn_shift_reg_n_0_[2] ;
  wire \rstn_shift_reg_n_0_[3] ;
  wire \rstn_shift_reg_n_0_[4] ;
  wire \rstn_shift_reg_n_0_[5] ;
  wire \rstn_shift_reg_n_0_[6] ;
  wire rx_busy1__1;
  wire rx_busy_i_1_n_0;
  wire rx_busy_reg_n_0;
  wire rx_crs_i_1_n_0;
  wire rx_crs_i_2_n_0;
  wire rx_crs_i_3_n_0;
  wire \rx_data[0]_i_1_n_0 ;
  wire \rx_data[1]_i_1_n_0 ;
  wire \rx_data[2]_i_1_n_0 ;
  wire \rx_data[3]_i_1_n_0 ;
  wire [3:0]rx_data_r;
  wire \rx_data_reg_n_0_[0] ;
  wire \rx_data_reg_n_0_[1] ;
  wire \rx_data_reg_n_0_[2] ;
  wire \rx_data_reg_n_0_[3] ;
  wire rx_ena_i_1_n_0;
  wire rx_ena_r;
  wire rx_ena_reg_n_0;
  wire rx_err0__0;
  wire rx_err_i_1_n_0;
  wire rx_err_i_3_n_0;
  wire rx_err_r;
  wire rx_err_reg_n_0;
  wire sel;

  (* BOX_TYPE = "PRIMITIVE" *) 
  BUFG RxClk_bufg
       (.I(mac_mii_rxc_reg),
        .O(cMacRxClk));
  (* BOX_TYPE = "PRIMITIVE" *) 
  BUFG TxClk_bufg
       (.I(mac_mii_txc_reg),
        .O(cMacTxClk));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'h0001)) 
    action0
       (.I0(cnt_action_reg[2]),
        .I1(cnt_action_reg[3]),
        .I2(cnt_action_reg[1]),
        .I3(cnt_action_reg[0]),
        .O(action0_n_0));
  FDCE #(
    .INIT(1'b0)) 
    action_reg
       (.C(Clk),
        .CE(1'b1),
        .CLR(rstn),
        .D(action0_n_0),
        .Q(action));
  LUT2 #(
    .INIT(4'h8)) 
    cMacCol_inferred_i_1
       (.I0(cMacCrs),
        .I1(cMacTxEn),
        .O(cMacCol));
  LUT4 #(
    .INIT(16'hEFE0)) 
    cMacRxDv_i_1
       (.I0(rx_ena_reg_n_0),
        .I1(rx_ena_r),
        .I2(mac_mii_rxc_reg),
        .I3(cMacRxDv),
        .O(cMacRxDv_i_1_n_0));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE cMacRxDv_reg
       (.C(Clk),
        .CE(action),
        .CLR(rstn),
        .D(cMacRxDv_i_1_n_0),
        .Q(cMacRxDv));
  LUT6 #(
    .INIT(64'hB888FFFFB8880000)) 
    cMacRxEr_i_1
       (.I0(rx_err_reg_n_0),
        .I1(rx_ena_reg_n_0),
        .I2(rx_err_r),
        .I3(rx_ena_r),
        .I4(mac_mii_rxc_reg),
        .I5(cMacRxEr),
        .O(cMacRxEr_i_1_n_0));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE cMacRxEr_reg
       (.C(Clk),
        .CE(action),
        .CLR(rstn),
        .D(cMacRxEr_i_1_n_0),
        .Q(cMacRxEr));
  LUT6 #(
    .INIT(64'hB888FFFFB8880000)) 
    \cMacRxd[0]_i_1 
       (.I0(\rx_data_reg_n_0_[0] ),
        .I1(rx_ena_reg_n_0),
        .I2(rx_ena_r),
        .I3(rx_data_r[0]),
        .I4(mac_mii_rxc_reg),
        .I5(cMacRxd[0]),
        .O(\cMacRxd[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hB888FFFFB8880000)) 
    \cMacRxd[1]_i_1 
       (.I0(\rx_data_reg_n_0_[1] ),
        .I1(rx_ena_reg_n_0),
        .I2(rx_ena_r),
        .I3(rx_data_r[1]),
        .I4(mac_mii_rxc_reg),
        .I5(cMacRxd[1]),
        .O(\cMacRxd[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hB888FFFFB8880000)) 
    \cMacRxd[2]_i_1 
       (.I0(\rx_data_reg_n_0_[2] ),
        .I1(rx_ena_reg_n_0),
        .I2(rx_ena_r),
        .I3(rx_data_r[2]),
        .I4(mac_mii_rxc_reg),
        .I5(cMacRxd[2]),
        .O(\cMacRxd[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hB888FFFFB8880000)) 
    \cMacRxd[3]_i_1 
       (.I0(\rx_data_reg_n_0_[3] ),
        .I1(rx_ena_reg_n_0),
        .I2(rx_ena_r),
        .I3(rx_data_r[3]),
        .I4(mac_mii_rxc_reg),
        .I5(cMacRxd[3]),
        .O(\cMacRxd[3]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \cMacRxd[4]_i_1 
       (.I0(cMacRxd[4]),
        .I1(mac_mii_rxc_reg),
        .O(\cMacRxd[4]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \cMacRxd[5]_i_1 
       (.I0(cMacRxd[5]),
        .I1(mac_mii_rxc_reg),
        .O(\cMacRxd[5]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \cMacRxd[6]_i_1 
       (.I0(cMacRxd[6]),
        .I1(mac_mii_rxc_reg),
        .O(\cMacRxd[6]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \cMacRxd[7]_i_1 
       (.I0(cMacRxd[7]),
        .I1(mac_mii_rxc_reg),
        .O(\cMacRxd[7]_i_1_n_0 ));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \cMacRxd_reg[0] 
       (.C(Clk),
        .CE(action),
        .CLR(rstn),
        .D(\cMacRxd[0]_i_1_n_0 ),
        .Q(cMacRxd[0]));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \cMacRxd_reg[1] 
       (.C(Clk),
        .CE(action),
        .CLR(rstn),
        .D(\cMacRxd[1]_i_1_n_0 ),
        .Q(cMacRxd[1]));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \cMacRxd_reg[2] 
       (.C(Clk),
        .CE(action),
        .CLR(rstn),
        .D(\cMacRxd[2]_i_1_n_0 ),
        .Q(cMacRxd[2]));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \cMacRxd_reg[3] 
       (.C(Clk),
        .CE(action),
        .CLR(rstn),
        .D(\cMacRxd[3]_i_1_n_0 ),
        .Q(cMacRxd[3]));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \cMacRxd_reg[4] 
       (.C(Clk),
        .CE(action),
        .CLR(rstn),
        .D(\cMacRxd[4]_i_1_n_0 ),
        .Q(cMacRxd[4]));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \cMacRxd_reg[5] 
       (.C(Clk),
        .CE(action),
        .CLR(rstn),
        .D(\cMacRxd[5]_i_1_n_0 ),
        .Q(cMacRxd[5]));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \cMacRxd_reg[6] 
       (.C(Clk),
        .CE(action),
        .CLR(rstn),
        .D(\cMacRxd[6]_i_1_n_0 ),
        .Q(cMacRxd[6]));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \cMacRxd_reg[7] 
       (.C(Clk),
        .CE(action),
        .CLR(rstn),
        .D(\cMacRxd[7]_i_1_n_0 ),
        .Q(cMacRxd[7]));
  FDCE cPhyTxEn_reg
       (.C(Clk),
        .CE(1'b1),
        .CLR(rstn),
        .D(rmii_txen_int),
        .Q(cPhyTxEn));
  FDCE \cPhyTxd_reg[0] 
       (.C(Clk),
        .CE(1'b1),
        .CLR(rstn),
        .D(\rmii_txd_int_reg_n_0_[0] ),
        .Q(cPhyTxd[0]));
  FDCE \cPhyTxd_reg[1] 
       (.C(Clk),
        .CE(1'b1),
        .CLR(rstn),
        .D(\rmii_txd_int_reg_n_0_[1] ),
        .Q(cPhyTxd[1]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h00000155)) 
    \cnt_action[0]_i_1 
       (.I0(cnt_action_reg[0]),
        .I1(cnt_action_reg[1]),
        .I2(cnt_action_reg[2]),
        .I3(cnt_action_reg[3]),
        .I4(mode_speed_r),
        .O(\cnt_action[0]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h0006)) 
    \cnt_action[1]_i_1 
       (.I0(cnt_action_reg[0]),
        .I1(cnt_action_reg[1]),
        .I2(cnt_action_reg[3]),
        .I3(mode_speed_r),
        .O(\cnt_action[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h00000078)) 
    \cnt_action[2]_i_1 
       (.I0(cnt_action_reg[0]),
        .I1(cnt_action_reg[1]),
        .I2(cnt_action_reg[2]),
        .I3(cnt_action_reg[3]),
        .I4(mode_speed_r),
        .O(\cnt_action[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h00000180)) 
    \cnt_action[3]_i_1 
       (.I0(cnt_action_reg[0]),
        .I1(cnt_action_reg[1]),
        .I2(cnt_action_reg[2]),
        .I3(cnt_action_reg[3]),
        .I4(mode_speed_r),
        .O(\cnt_action[3]_i_1_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \cnt_action_reg[0] 
       (.C(Clk),
        .CE(1'b1),
        .CLR(rstn),
        .D(\cnt_action[0]_i_1_n_0 ),
        .Q(cnt_action_reg[0]));
  FDCE #(
    .INIT(1'b0)) 
    \cnt_action_reg[1] 
       (.C(Clk),
        .CE(1'b1),
        .CLR(rstn),
        .D(\cnt_action[1]_i_1_n_0 ),
        .Q(cnt_action_reg[1]));
  FDCE #(
    .INIT(1'b0)) 
    \cnt_action_reg[2] 
       (.C(Clk),
        .CE(1'b1),
        .CLR(rstn),
        .D(\cnt_action[2]_i_1_n_0 ),
        .Q(cnt_action_reg[2]));
  FDCE #(
    .INIT(1'b0)) 
    \cnt_action_reg[3] 
       (.C(Clk),
        .CE(1'b1),
        .CLR(rstn),
        .D(\cnt_action[3]_i_1_n_0 ),
        .Q(cnt_action_reg[3]));
  LUT1 #(
    .INIT(2'h1)) 
    mac_mii_rxc_reg_i_1
       (.I0(mac_mii_rxc_reg),
        .O(mac_mii_rxc_reg_i_1_n_0));
  FDCE #(
    .INIT(1'b0)) 
    mac_mii_rxc_reg_reg
       (.C(Clk),
        .CE(action),
        .CLR(rstn),
        .D(mac_mii_rxc_reg_i_1_n_0),
        .Q(mac_mii_rxc_reg));
  LUT1 #(
    .INIT(2'h1)) 
    mac_mii_txc_reg_i_1
       (.I0(mac_mii_txc_reg),
        .O(mac_mii_txc_reg_i_1_n_0));
  FDCE #(
    .INIT(1'b0)) 
    mac_mii_txc_reg_reg
       (.C(Clk),
        .CE(action),
        .CLR(rstn),
        .D(mac_mii_txc_reg_i_1_n_0),
        .Q(mac_mii_txc_reg));
  FDCE #(
    .INIT(1'b0)) 
    mode_speed_r_reg
       (.C(Clk),
        .CE(1'b1),
        .CLR(rstn_async),
        .D(1'b1),
        .Q(mode_speed_r));
  LUT5 #(
    .INIT(32'h7FFFFFFF)) 
    \por_counter0_inferred__0/i_ 
       (.I0(por_counter_reg[3]),
        .I1(por_counter_reg[4]),
        .I2(por_counter_reg[1]),
        .I3(por_counter_reg[2]),
        .I4(por_counter_reg[0]),
        .O(sel));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \por_counter[0]_i_1 
       (.I0(por_counter_reg[0]),
        .O(p_0_in[0]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \por_counter[1]_i_1 
       (.I0(por_counter_reg[0]),
        .I1(por_counter_reg[1]),
        .O(p_0_in[1]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \por_counter[2]_i_1 
       (.I0(por_counter_reg[0]),
        .I1(por_counter_reg[1]),
        .I2(por_counter_reg[2]),
        .O(p_0_in[2]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \por_counter[3]_i_1 
       (.I0(por_counter_reg[1]),
        .I1(por_counter_reg[0]),
        .I2(por_counter_reg[2]),
        .I3(por_counter_reg[3]),
        .O(p_0_in[3]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'hECCCCCCC)) 
    \por_counter[4]_i_1 
       (.I0(por_counter_reg[3]),
        .I1(por_counter_reg[4]),
        .I2(por_counter_reg[1]),
        .I3(por_counter_reg[2]),
        .I4(por_counter_reg[0]),
        .O(\por_counter[4]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \por_counter_reg[0] 
       (.C(Clk),
        .CE(sel),
        .D(p_0_in[0]),
        .Q(por_counter_reg[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \por_counter_reg[1] 
       (.C(Clk),
        .CE(sel),
        .D(p_0_in[1]),
        .Q(por_counter_reg[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \por_counter_reg[2] 
       (.C(Clk),
        .CE(sel),
        .D(p_0_in[2]),
        .Q(por_counter_reg[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \por_counter_reg[3] 
       (.C(Clk),
        .CE(sel),
        .D(p_0_in[3]),
        .Q(por_counter_reg[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \por_counter_reg[4] 
       (.C(Clk),
        .CE(1'b1),
        .D(\por_counter[4]_i_1_n_0 ),
        .Q(por_counter_reg[4]),
        .R(1'b0));
  FDCE #(
    .INIT(1'b0)) 
    rmii_crsdv_r_reg
       (.C(Clk),
        .CE(1'b1),
        .CLR(rstn),
        .D(aPhyCrsDv),
        .Q(rmii_crsdv_r));
  FDCE #(
    .INIT(1'b0)) 
    \rmii_rxd_r_reg[0] 
       (.C(Clk),
        .CE(1'b1),
        .CLR(rstn),
        .D(cPhyRxd[0]),
        .Q(p_1_in[2]));
  FDCE #(
    .INIT(1'b0)) 
    \rmii_rxd_r_reg[1] 
       (.C(Clk),
        .CE(1'b1),
        .CLR(rstn),
        .D(cPhyRxd[1]),
        .Q(p_1_in[3]));
  FDCE #(
    .INIT(1'b0)) 
    \rmii_rxd_rr_reg[0] 
       (.C(Clk),
        .CE(action),
        .CLR(rstn),
        .D(p_1_in[2]),
        .Q(p_1_in[0]));
  FDCE #(
    .INIT(1'b0)) 
    \rmii_rxd_rr_reg[1] 
       (.C(Clk),
        .CE(action),
        .CLR(rstn),
        .D(p_1_in[3]),
        .Q(p_1_in[1]));
  FDCE #(
    .INIT(1'b0)) 
    rmii_rxer_r_reg
       (.C(Clk),
        .CE(1'b1),
        .CLR(rstn),
        .D(cPhyRxEr),
        .Q(rmii_rxer_r));
  FDCE #(
    .INIT(1'b0)) 
    rmii_rxer_rr_reg
       (.C(Clk),
        .CE(action),
        .CLR(rstn),
        .D(rmii_rxer_r),
        .Q(rmii_rxer_rr));
  LUT5 #(
    .INIT(32'h20FF2000)) 
    \rmii_txd_int[0]_i_1 
       (.I0(cMacTxEn),
        .I1(cMacTxEr),
        .I2(cMacTxd[0]),
        .I3(mac_mii_txc_reg),
        .I4(\rmii_txd_r_reg_n_0_[0] ),
        .O(\rmii_txd_int[0]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hA8FFA800)) 
    \rmii_txd_int[1]_i_1 
       (.I0(cMacTxEn),
        .I1(cMacTxd[1]),
        .I2(cMacTxEr),
        .I3(mac_mii_txc_reg),
        .I4(\rmii_txd_r_reg_n_0_[1] ),
        .O(\rmii_txd_int[1]_i_1_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \rmii_txd_int_reg[0] 
       (.C(Clk),
        .CE(action),
        .CLR(rstn),
        .D(\rmii_txd_int[0]_i_1_n_0 ),
        .Q(\rmii_txd_int_reg_n_0_[0] ));
  FDCE #(
    .INIT(1'b0)) 
    \rmii_txd_int_reg[1] 
       (.C(Clk),
        .CE(action),
        .CLR(rstn),
        .D(\rmii_txd_int[1]_i_1_n_0 ),
        .Q(\rmii_txd_int_reg_n_0_[1] ));
  LUT6 #(
    .INIT(64'h20FFFFFF20000000)) 
    \rmii_txd_r[0]_i_1 
       (.I0(cMacTxEn),
        .I1(cMacTxEr),
        .I2(cMacTxd[2]),
        .I3(action),
        .I4(mac_mii_txc_reg),
        .I5(\rmii_txd_r_reg_n_0_[0] ),
        .O(\rmii_txd_r[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hA8FFFFFFA8000000)) 
    \rmii_txd_r[1]_i_1 
       (.I0(cMacTxEn),
        .I1(cMacTxd[3]),
        .I2(cMacTxEr),
        .I3(action),
        .I4(mac_mii_txc_reg),
        .I5(\rmii_txd_r_reg_n_0_[1] ),
        .O(\rmii_txd_r[1]_i_1_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \rmii_txd_r_reg[0] 
       (.C(Clk),
        .CE(1'b1),
        .CLR(rstn),
        .D(\rmii_txd_r[0]_i_1_n_0 ),
        .Q(\rmii_txd_r_reg_n_0_[0] ));
  FDCE #(
    .INIT(1'b0)) 
    \rmii_txd_r_reg[1] 
       (.C(Clk),
        .CE(1'b1),
        .CLR(rstn),
        .D(\rmii_txd_r[1]_i_1_n_0 ),
        .Q(\rmii_txd_r_reg_n_0_[1] ));
  LUT4 #(
    .INIT(16'hBF80)) 
    rmii_txen_int_i_1
       (.I0(cMacTxEn),
        .I1(mac_mii_txc_reg),
        .I2(action),
        .I3(rmii_txen_int),
        .O(rmii_txen_int_i_1_n_0));
  FDCE #(
    .INIT(1'b0)) 
    rmii_txen_int_reg
       (.C(Clk),
        .CE(1'b1),
        .CLR(rstn),
        .D(rmii_txen_int_i_1_n_0),
        .Q(rmii_txen_int));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'h7FFFFFFF)) 
    rstn_async_inv_i_1
       (.I0(por_counter_reg[0]),
        .I1(por_counter_reg[2]),
        .I2(por_counter_reg[1]),
        .I3(por_counter_reg[4]),
        .I4(por_counter_reg[3]),
        .O(rstn_async_inv_i_1_n_0));
  (* inverted = "yes" *) 
  FDRE #(
    .INIT(1'b1)) 
    rstn_async_reg_inv
       (.C(Clk),
        .CE(1'b1),
        .D(rstn_async_inv_i_1_n_0),
        .Q(rstn_async),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h7)) 
    rstn_inv_i_1
       (.I0(rstn_shift),
        .I1(mode_speed_r),
        .O(rstn_inv_i_1_n_0));
  (* inverted = "yes" *) 
  FDPE #(
    .INIT(1'b1)) 
    rstn_reg_inv
       (.C(Clk),
        .CE(1'b1),
        .D(rstn_inv_i_1_n_0),
        .PRE(rstn_async),
        .Q(rstn));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \rstn_shift[1]_i_1 
       (.I0(\rstn_shift_reg_n_0_[0] ),
        .I1(mode_speed_r),
        .O(\rstn_shift[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \rstn_shift[2]_i_1 
       (.I0(\rstn_shift_reg_n_0_[1] ),
        .I1(mode_speed_r),
        .O(\rstn_shift[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \rstn_shift[3]_i_1 
       (.I0(\rstn_shift_reg_n_0_[2] ),
        .I1(mode_speed_r),
        .O(\rstn_shift[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \rstn_shift[4]_i_1 
       (.I0(\rstn_shift_reg_n_0_[3] ),
        .I1(mode_speed_r),
        .O(\rstn_shift[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \rstn_shift[5]_i_1 
       (.I0(\rstn_shift_reg_n_0_[4] ),
        .I1(mode_speed_r),
        .O(\rstn_shift[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \rstn_shift[6]_i_1 
       (.I0(\rstn_shift_reg_n_0_[5] ),
        .I1(mode_speed_r),
        .O(\rstn_shift[6]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \rstn_shift[7]_i_1 
       (.I0(\rstn_shift_reg_n_0_[6] ),
        .I1(mode_speed_r),
        .O(\rstn_shift[7]_i_1_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \rstn_shift_reg[0] 
       (.C(Clk),
        .CE(1'b1),
        .CLR(rstn_async),
        .D(mode_speed_r),
        .Q(\rstn_shift_reg_n_0_[0] ));
  FDCE #(
    .INIT(1'b0)) 
    \rstn_shift_reg[1] 
       (.C(Clk),
        .CE(1'b1),
        .CLR(rstn_async),
        .D(\rstn_shift[1]_i_1_n_0 ),
        .Q(\rstn_shift_reg_n_0_[1] ));
  FDCE #(
    .INIT(1'b0)) 
    \rstn_shift_reg[2] 
       (.C(Clk),
        .CE(1'b1),
        .CLR(rstn_async),
        .D(\rstn_shift[2]_i_1_n_0 ),
        .Q(\rstn_shift_reg_n_0_[2] ));
  FDCE #(
    .INIT(1'b0)) 
    \rstn_shift_reg[3] 
       (.C(Clk),
        .CE(1'b1),
        .CLR(rstn_async),
        .D(\rstn_shift[3]_i_1_n_0 ),
        .Q(\rstn_shift_reg_n_0_[3] ));
  FDCE #(
    .INIT(1'b0)) 
    \rstn_shift_reg[4] 
       (.C(Clk),
        .CE(1'b1),
        .CLR(rstn_async),
        .D(\rstn_shift[4]_i_1_n_0 ),
        .Q(\rstn_shift_reg_n_0_[4] ));
  FDCE #(
    .INIT(1'b0)) 
    \rstn_shift_reg[5] 
       (.C(Clk),
        .CE(1'b1),
        .CLR(rstn_async),
        .D(\rstn_shift[5]_i_1_n_0 ),
        .Q(\rstn_shift_reg_n_0_[5] ));
  FDCE #(
    .INIT(1'b0)) 
    \rstn_shift_reg[6] 
       (.C(Clk),
        .CE(1'b1),
        .CLR(rstn_async),
        .D(\rstn_shift[6]_i_1_n_0 ),
        .Q(\rstn_shift_reg_n_0_[6] ));
  FDCE #(
    .INIT(1'b0)) 
    \rstn_shift_reg[7] 
       (.C(Clk),
        .CE(1'b1),
        .CLR(rstn_async),
        .D(\rstn_shift[7]_i_1_n_0 ),
        .Q(rstn_shift));
  LUT5 #(
    .INIT(32'hFF20F520)) 
    rx_busy_i_1
       (.I0(action),
        .I1(rx_busy1__1),
        .I2(rmii_crsdv_r),
        .I3(rx_busy_reg_n_0),
        .I4(rx_ena_reg_n_0),
        .O(rx_busy_i_1_n_0));
  FDCE #(
    .INIT(1'b0)) 
    rx_busy_reg
       (.C(Clk),
        .CE(1'b1),
        .CLR(rstn),
        .D(rx_busy_i_1_n_0),
        .Q(rx_busy_reg_n_0));
  LUT6 #(
    .INIT(64'hABFBFFFFA8080000)) 
    rx_crs_i_1
       (.I0(rx_crs_i_2_n_0),
        .I1(rx_crs_i_3_n_0),
        .I2(rx_busy_reg_n_0),
        .I3(rx_ena_reg_n_0),
        .I4(action),
        .I5(cMacCrs),
        .O(rx_crs_i_1_n_0));
  LUT4 #(
    .INIT(16'hAB00)) 
    rx_crs_i_2
       (.I0(rx_busy_reg_n_0),
        .I1(p_1_in[0]),
        .I2(p_1_in[1]),
        .I3(rmii_crsdv_r),
        .O(rx_crs_i_2_n_0));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'h111FFFFF)) 
    rx_crs_i_3
       (.I0(p_1_in[2]),
        .I1(p_1_in[3]),
        .I2(p_1_in[1]),
        .I3(p_1_in[0]),
        .I4(rmii_crsdv_r),
        .O(rx_crs_i_3_n_0));
  FDCE #(
    .INIT(1'b0)) 
    rx_crs_reg
       (.C(Clk),
        .CE(1'b1),
        .CLR(rstn),
        .D(rx_crs_i_1_n_0),
        .Q(cMacCrs));
  LUT5 #(
    .INIT(32'h40700000)) 
    \rx_data[0]_i_1 
       (.I0(rx_ena_reg_n_0),
        .I1(rx_busy_reg_n_0),
        .I2(rmii_crsdv_r),
        .I3(rx_busy1__1),
        .I4(p_1_in[0]),
        .O(\rx_data[0]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h40700000)) 
    \rx_data[1]_i_1 
       (.I0(rx_ena_reg_n_0),
        .I1(rx_busy_reg_n_0),
        .I2(rmii_crsdv_r),
        .I3(rx_busy1__1),
        .I4(p_1_in[1]),
        .O(\rx_data[1]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h40700000)) 
    \rx_data[2]_i_1 
       (.I0(rx_ena_reg_n_0),
        .I1(rx_busy_reg_n_0),
        .I2(rmii_crsdv_r),
        .I3(rx_busy1__1),
        .I4(p_1_in[2]),
        .O(\rx_data[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT5 #(
    .INIT(32'h40700000)) 
    \rx_data[3]_i_1 
       (.I0(rx_ena_reg_n_0),
        .I1(rx_busy_reg_n_0),
        .I2(rmii_crsdv_r),
        .I3(rx_busy1__1),
        .I4(p_1_in[3]),
        .O(\rx_data[3]_i_1_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \rx_data_r_reg[0] 
       (.C(Clk),
        .CE(action),
        .CLR(rstn),
        .D(\rx_data_reg_n_0_[0] ),
        .Q(rx_data_r[0]));
  FDCE #(
    .INIT(1'b0)) 
    \rx_data_r_reg[1] 
       (.C(Clk),
        .CE(action),
        .CLR(rstn),
        .D(\rx_data_reg_n_0_[1] ),
        .Q(rx_data_r[1]));
  FDCE #(
    .INIT(1'b0)) 
    \rx_data_r_reg[2] 
       (.C(Clk),
        .CE(action),
        .CLR(rstn),
        .D(\rx_data_reg_n_0_[2] ),
        .Q(rx_data_r[2]));
  FDCE #(
    .INIT(1'b0)) 
    \rx_data_r_reg[3] 
       (.C(Clk),
        .CE(action),
        .CLR(rstn),
        .D(\rx_data_reg_n_0_[3] ),
        .Q(rx_data_r[3]));
  FDCE #(
    .INIT(1'b0)) 
    \rx_data_reg[0] 
       (.C(Clk),
        .CE(action),
        .CLR(rstn),
        .D(\rx_data[0]_i_1_n_0 ),
        .Q(\rx_data_reg_n_0_[0] ));
  FDCE #(
    .INIT(1'b0)) 
    \rx_data_reg[1] 
       (.C(Clk),
        .CE(action),
        .CLR(rstn),
        .D(\rx_data[1]_i_1_n_0 ),
        .Q(\rx_data_reg_n_0_[1] ));
  FDCE #(
    .INIT(1'b0)) 
    \rx_data_reg[2] 
       (.C(Clk),
        .CE(action),
        .CLR(rstn),
        .D(\rx_data[2]_i_1_n_0 ),
        .Q(\rx_data_reg_n_0_[2] ));
  FDCE #(
    .INIT(1'b0)) 
    \rx_data_reg[3] 
       (.C(Clk),
        .CE(action),
        .CLR(rstn),
        .D(\rx_data[3]_i_1_n_0 ),
        .Q(\rx_data_reg_n_0_[3] ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'h4070)) 
    rx_ena_i_1
       (.I0(rx_ena_reg_n_0),
        .I1(rx_busy_reg_n_0),
        .I2(rmii_crsdv_r),
        .I3(rx_busy1__1),
        .O(rx_ena_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'h111F)) 
    rx_ena_i_2
       (.I0(p_1_in[0]),
        .I1(p_1_in[1]),
        .I2(p_1_in[3]),
        .I3(p_1_in[2]),
        .O(rx_busy1__1));
  FDCE #(
    .INIT(1'b0)) 
    rx_ena_r_reg
       (.C(Clk),
        .CE(action),
        .CLR(rstn),
        .D(rx_ena_reg_n_0),
        .Q(rx_ena_r));
  FDCE #(
    .INIT(1'b0)) 
    rx_ena_reg
       (.C(Clk),
        .CE(action),
        .CLR(rstn),
        .D(rx_ena_i_1_n_0),
        .Q(rx_ena_reg_n_0));
  LUT6 #(
    .INIT(64'h4000400040FF4000)) 
    rx_err_i_1
       (.I0(rx_ena_reg_n_0),
        .I1(rmii_crsdv_r),
        .I2(rx_err0__0),
        .I3(rx_busy_reg_n_0),
        .I4(rx_err_i_3_n_0),
        .I5(rx_busy1__1),
        .O(rx_err_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT2 #(
    .INIT(4'hE)) 
    rx_err_i_2
       (.I0(rmii_rxer_r),
        .I1(rmii_rxer_rr),
        .O(rx_err0__0));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'hFFF20000)) 
    rx_err_i_3
       (.I0(p_1_in[1]),
        .I1(p_1_in[0]),
        .I2(rmii_rxer_r),
        .I3(rmii_rxer_rr),
        .I4(rmii_crsdv_r),
        .O(rx_err_i_3_n_0));
  FDCE #(
    .INIT(1'b0)) 
    rx_err_r_reg
       (.C(Clk),
        .CE(action),
        .CLR(rstn),
        .D(rx_err_reg_n_0),
        .Q(rx_err_r));
  FDCE #(
    .INIT(1'b0)) 
    rx_err_reg
       (.C(Clk),
        .CE(action),
        .CLR(rstn),
        .D(rx_err_i_1_n_0),
        .Q(rx_err_reg_n_0));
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
