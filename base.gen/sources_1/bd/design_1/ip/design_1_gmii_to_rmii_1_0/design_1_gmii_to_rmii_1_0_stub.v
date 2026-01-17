// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
// Date        : Fri Jan 16 20:50:48 2026
// Host        : gvl610 running 64-bit Ubuntu 25.10
// Command     : write_verilog -force -mode synth_stub
//               /home/gvl610/dev/fpga/base/base.gen/sources_1/bd/design_1/ip/design_1_gmii_to_rmii_1_0/design_1_gmii_to_rmii_1_0_stub.v
// Design      : design_1_gmii_to_rmii_1_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* CHECK_LICENSE_TYPE = "design_1_gmii_to_rmii_1_0,gmii_to_rmii,{}" *) (* CORE_GENERATION_INFO = "design_1_gmii_to_rmii_1_0,gmii_to_rmii,{x_ipProduct=Vivado 2025.2,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=gmii_to_rmii,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) 
(* IP_DEFINITION_SOURCE = "module_ref" *) (* X_CORE_INFO = "gmii_to_rmii,Vivado 2025.2" *) 
module design_1_gmii_to_rmii_1_0(Clk, aSpeedIs100, aPhyCrsDv, cPhyRxd, cPhyRxEr, 
  cPhyTxd, cPhyTxEn, cMacTxd, cMacTxEn, cMacTxEr, cMacRxd, cMacRxDv, cMacRxEr, cMacCrs, cMacCol, 
  cMacTxClk, cMacRxClk)
/* synthesis syn_black_box black_box_pad_pin="aSpeedIs100,aPhyCrsDv,cPhyRxd[1:0],cPhyRxEr,cPhyTxd[1:0],cPhyTxEn,cMacTxd[7:0],cMacTxEn,cMacTxEr,cMacRxd[7:0],cMacRxDv,cMacRxEr,cMacCrs,cMacCol" */
/* synthesis syn_force_seq_prim="Clk" */
/* synthesis syn_force_seq_prim="cMacTxClk" */
/* synthesis syn_force_seq_prim="cMacRxClk" */;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 Clk CLK" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME Clk, FREQ_HZ 50000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_EthRmiiRefClk, INSERT_VIP 0" *) input Clk /* synthesis syn_isclock = 1 */;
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
  output cMacTxClk /* synthesis syn_isclock = 1 */;
  output cMacRxClk /* synthesis syn_isclock = 1 */;
endmodule
