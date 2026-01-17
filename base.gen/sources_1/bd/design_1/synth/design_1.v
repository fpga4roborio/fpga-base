//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
//Date        : Fri Jan 16 20:58:17 2026
//Host        : gvl610 running 64-bit Ubuntu 25.10
//Command     : generate_target design_1.bd
//Design      : design_1
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "design_1,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=design_1,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=7,numReposBlks=7,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=1,numPkgbdBlks=0,bdsource=USER,da_ps7_cnt=1,synth_mode=Hierarchical}" *) (* HW_HANDOFF = "design_1.hwdef" *) 
module design_1
   (DDR_addr,
    DDR_ba,
    DDR_cas_n,
    DDR_ck_n,
    DDR_ck_p,
    DDR_cke,
    DDR_cs_n,
    DDR_dm,
    DDR_dq,
    DDR_dqs_n,
    DDR_dqs_p,
    DDR_odt,
    DDR_ras_n,
    DDR_reset_n,
    DDR_we_n,
    EthIrq_n,
    EthRmiiCrsDv,
    EthRmiiMdc,
    EthRmiiMdio,
    EthRmiiRefClk,
    EthRmiiRxEr,
    EthRmiiRxd,
    EthRmiiTxEn,
    EthRmiiTxd,
    FIXED_IO_ddr_vrn,
    FIXED_IO_ddr_vrp,
    FIXED_IO_mio,
    FIXED_IO_ps_clk,
    FIXED_IO_ps_porb,
    FIXED_IO_ps_srstb,
    system_reset_n);
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR ADDR" *) (* X_INTERFACE_MODE = "Master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DDR, AXI_ARBITRATION_SCHEME TDM, BURST_LENGTH 8, CAN_DEBUG false, CAS_LATENCY 11, CAS_WRITE_LATENCY 11, CS_ENABLED true, DATA_MASK_ENABLED true, DATA_WIDTH 8, MEMORY_TYPE COMPONENTS, MEM_ADDR_MAP ROW_COLUMN_BANK, SLOT Single, TIMEPERIOD_PS 1250" *) inout [14:0]DDR_addr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR BA" *) inout [2:0]DDR_ba;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR CAS_N" *) inout DDR_cas_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR CK_N" *) inout DDR_ck_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR CK_P" *) inout DDR_ck_p;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR CKE" *) inout DDR_cke;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR CS_N" *) inout DDR_cs_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR DM" *) inout [3:0]DDR_dm;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR DQ" *) inout [31:0]DDR_dq;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR DQS_N" *) inout [3:0]DDR_dqs_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR DQS_P" *) inout [3:0]DDR_dqs_p;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR ODT" *) inout DDR_odt;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR RAS_N" *) inout DDR_ras_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR RESET_N" *) inout DDR_reset_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR WE_N" *) inout DDR_we_n;
  (* X_INTERFACE_INFO = "xilinx.com:signal:interrupt:1.0 INTR.ETHIRQ_N INTERRUPT" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME INTR.ETHIRQ_N, PortWidth 1, SENSITIVITY LEVEL_LOW" *) input EthIrq_n;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.ETHRMIICRSDV DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.ETHRMIICRSDV, LAYERED_METADATA undef" *) input EthRmiiCrsDv;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.ETHRMIIMDC DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.ETHRMIIMDC, LAYERED_METADATA undef" *) output EthRmiiMdc;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.ETHRMIIMDIO DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.ETHRMIIMDIO, LAYERED_METADATA undef" *) inout EthRmiiMdio;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.ETHRMIIREFCLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.ETHRMIIREFCLK, CLK_DOMAIN design_1_EthRmiiRefClk, FREQ_HZ 50000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input EthRmiiRefClk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.ETHRMIIRXER DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.ETHRMIIRXER, LAYERED_METADATA undef" *) input EthRmiiRxEr;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.ETHRMIIRXD DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.ETHRMIIRXD, LAYERED_METADATA undef" *) input [1:0]EthRmiiRxd;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.ETHRMIITXEN DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.ETHRMIITXEN, LAYERED_METADATA undef" *) output EthRmiiTxEn;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.ETHRMIITXD DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.ETHRMIITXD, LAYERED_METADATA undef" *) output [1:0]EthRmiiTxd;
  (* X_INTERFACE_INFO = "xilinx.com:display_processing_system7:fixedio:1.0 FIXED_IO DDR_VRN" *) (* X_INTERFACE_MODE = "Master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME FIXED_IO, CAN_DEBUG false" *) inout FIXED_IO_ddr_vrn;
  (* X_INTERFACE_INFO = "xilinx.com:display_processing_system7:fixedio:1.0 FIXED_IO DDR_VRP" *) inout FIXED_IO_ddr_vrp;
  (* X_INTERFACE_INFO = "xilinx.com:display_processing_system7:fixedio:1.0 FIXED_IO MIO" *) inout [53:0]FIXED_IO_mio;
  (* X_INTERFACE_INFO = "xilinx.com:display_processing_system7:fixedio:1.0 FIXED_IO PS_CLK" *) inout FIXED_IO_ps_clk;
  (* X_INTERFACE_INFO = "xilinx.com:display_processing_system7:fixedio:1.0 FIXED_IO PS_PORB" *) inout FIXED_IO_ps_porb;
  (* X_INTERFACE_INFO = "xilinx.com:display_processing_system7:fixedio:1.0 FIXED_IO PS_SRSTB" *) inout FIXED_IO_ps_srstb;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.SYSTEM_RESET_N DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.SYSTEM_RESET_N, LAYERED_METADATA undef" *) output [0:0]system_reset_n;

  wire [14:0]DDR_addr;
  wire [2:0]DDR_ba;
  wire DDR_cas_n;
  wire DDR_ck_n;
  wire DDR_ck_p;
  wire DDR_cke;
  wire DDR_cs_n;
  wire [3:0]DDR_dm;
  wire [31:0]DDR_dq;
  wire [3:0]DDR_dqs_n;
  wire [3:0]DDR_dqs_p;
  wire DDR_odt;
  wire DDR_ras_n;
  wire DDR_reset_n;
  wire DDR_we_n;
  wire EthIrq_n;
  wire EthRmiiCrsDv;
  wire EthRmiiMdc;
  wire EthRmiiMdio;
  wire EthRmiiRefClk;
  wire EthRmiiRxEr;
  wire [1:0]EthRmiiRxd;
  wire EthRmiiTxEn;
  wire [1:0]EthRmiiTxd;
  wire FIXED_IO_ddr_vrn;
  wire FIXED_IO_ddr_vrp;
  wire [53:0]FIXED_IO_mio;
  wire FIXED_IO_ps_clk;
  wire FIXED_IO_ps_porb;
  wire FIXED_IO_ps_srstb;
  wire gmii_to_rmii_1_cMacCol;
  wire gmii_to_rmii_1_cMacCrs;
  wire gmii_to_rmii_1_cMacRxClk;
  wire gmii_to_rmii_1_cMacRxDv;
  wire gmii_to_rmii_1_cMacRxEr;
  wire [7:0]gmii_to_rmii_1_cMacRxd;
  wire gmii_to_rmii_1_cMacTxClk;
  wire [0:0]ilconstant_1_dout;
  wire [0:0]ilvector_logic_0_Res;
  wire [7:0]processing_system7_0_ENET0_GMII_TXD;
  wire [0:0]processing_system7_0_ENET0_GMII_TX_EN;
  wire [0:0]processing_system7_0_ENET0_GMII_TX_ER;
  wire processing_system7_0_ENET0_MDIO_O;
  wire processing_system7_0_ENET0_MDIO_T;
  wire processing_system7_0_FCLK_CLK0;
  wire [0:0]system_reset_n;
  wire [0:0]util_ds_buf_0_BUFG_O;
  wire [0:0]util_ds_buf_1_IOBUF_IO_O;

  design_1_gmii_to_rmii_1_0 gmii_to_rmii_1
       (.Clk(util_ds_buf_0_BUFG_O),
        .aPhyCrsDv(EthRmiiCrsDv),
        .aSpeedIs100(ilconstant_1_dout),
        .cMacCol(gmii_to_rmii_1_cMacCol),
        .cMacCrs(gmii_to_rmii_1_cMacCrs),
        .cMacRxClk(gmii_to_rmii_1_cMacRxClk),
        .cMacRxDv(gmii_to_rmii_1_cMacRxDv),
        .cMacRxEr(gmii_to_rmii_1_cMacRxEr),
        .cMacRxd(gmii_to_rmii_1_cMacRxd),
        .cMacTxClk(gmii_to_rmii_1_cMacTxClk),
        .cMacTxEn(processing_system7_0_ENET0_GMII_TX_EN),
        .cMacTxEr(processing_system7_0_ENET0_GMII_TX_ER),
        .cMacTxd(processing_system7_0_ENET0_GMII_TXD),
        .cPhyRxEr(EthRmiiRxEr),
        .cPhyRxd(EthRmiiRxd),
        .cPhyTxEn(EthRmiiTxEn),
        .cPhyTxd(EthRmiiTxd));
  assign system_reset_n = 1'h1;
  assign ilconstant_1_dout = 1'h1;
  assign ilvector_logic_0_Res = ~ EthIrq_n;
  design_1_processing_system7_0_0 processing_system7_0
       (.DDR_Addr(DDR_addr),
        .DDR_BankAddr(DDR_ba),
        .DDR_CAS_n(DDR_cas_n),
        .DDR_CKE(DDR_cke),
        .DDR_CS_n(DDR_cs_n),
        .DDR_Clk(DDR_ck_p),
        .DDR_Clk_n(DDR_ck_n),
        .DDR_DM(DDR_dm),
        .DDR_DQ(DDR_dq),
        .DDR_DQS(DDR_dqs_p),
        .DDR_DQS_n(DDR_dqs_n),
        .DDR_DRSTB(DDR_reset_n),
        .DDR_ODT(DDR_odt),
        .DDR_RAS_n(DDR_ras_n),
        .DDR_VRN(FIXED_IO_ddr_vrn),
        .DDR_VRP(FIXED_IO_ddr_vrp),
        .DDR_WEB(DDR_we_n),
        .ENET0_EXT_INTIN(1'b0),
        .ENET0_GMII_COL(gmii_to_rmii_1_cMacCol),
        .ENET0_GMII_CRS(gmii_to_rmii_1_cMacCrs),
        .ENET0_GMII_RXD(gmii_to_rmii_1_cMacRxd),
        .ENET0_GMII_RX_CLK(gmii_to_rmii_1_cMacRxClk),
        .ENET0_GMII_RX_DV(gmii_to_rmii_1_cMacRxDv),
        .ENET0_GMII_RX_ER(gmii_to_rmii_1_cMacRxEr),
        .ENET0_GMII_TXD(processing_system7_0_ENET0_GMII_TXD),
        .ENET0_GMII_TX_CLK(gmii_to_rmii_1_cMacTxClk),
        .ENET0_GMII_TX_EN(processing_system7_0_ENET0_GMII_TX_EN),
        .ENET0_GMII_TX_ER(processing_system7_0_ENET0_GMII_TX_ER),
        .ENET0_MDIO_I(util_ds_buf_1_IOBUF_IO_O),
        .ENET0_MDIO_MDC(EthRmiiMdc),
        .ENET0_MDIO_O(processing_system7_0_ENET0_MDIO_O),
        .ENET0_MDIO_T(processing_system7_0_ENET0_MDIO_T),
        .FCLK_CLK0(processing_system7_0_FCLK_CLK0),
        .IRQ_F2P(ilvector_logic_0_Res),
        .MIO(FIXED_IO_mio),
        .M_AXI_GP0_ACLK(processing_system7_0_FCLK_CLK0),
        .M_AXI_GP0_ARREADY(1'b0),
        .M_AXI_GP0_AWREADY(1'b0),
        .M_AXI_GP0_BID({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .M_AXI_GP0_BRESP({1'b0,1'b0}),
        .M_AXI_GP0_BVALID(1'b0),
        .M_AXI_GP0_RDATA({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .M_AXI_GP0_RID({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .M_AXI_GP0_RLAST(1'b0),
        .M_AXI_GP0_RRESP({1'b0,1'b0}),
        .M_AXI_GP0_RVALID(1'b0),
        .M_AXI_GP0_WREADY(1'b0),
        .PS_CLK(FIXED_IO_ps_clk),
        .PS_PORB(FIXED_IO_ps_porb),
        .PS_SRSTB(FIXED_IO_ps_srstb));
  design_1_util_ds_buf_0_0 util_ds_buf_0
       (.BUFG_I(EthRmiiRefClk),
        .BUFG_O(util_ds_buf_0_BUFG_O));
  design_1_util_ds_buf_1_0 util_ds_buf_1
       (.IOBUF_IO_I(processing_system7_0_ENET0_MDIO_O),
        .IOBUF_IO_IO(EthRmiiMdio),
        .IOBUF_IO_O(util_ds_buf_1_IOBUF_IO_O),
        .IOBUF_IO_T(processing_system7_0_ENET0_MDIO_T));
endmodule
