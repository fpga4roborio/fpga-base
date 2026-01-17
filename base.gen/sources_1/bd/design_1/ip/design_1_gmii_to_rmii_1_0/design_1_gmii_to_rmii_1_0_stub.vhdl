-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
-- Date        : Fri Jan 16 20:50:48 2026
-- Host        : gvl610 running 64-bit Ubuntu 25.10
-- Command     : write_vhdl -force -mode synth_stub
--               /home/gvl610/dev/fpga/base/base.gen/sources_1/bd/design_1/ip/design_1_gmii_to_rmii_1_0/design_1_gmii_to_rmii_1_0_stub.vhdl
-- Design      : design_1_gmii_to_rmii_1_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity design_1_gmii_to_rmii_1_0 is
  Port ( 
    Clk : in STD_LOGIC;
    aSpeedIs100 : in STD_LOGIC;
    aPhyCrsDv : in STD_LOGIC;
    cPhyRxd : in STD_LOGIC_VECTOR ( 1 downto 0 );
    cPhyRxEr : in STD_LOGIC;
    cPhyTxd : out STD_LOGIC_VECTOR ( 1 downto 0 );
    cPhyTxEn : out STD_LOGIC;
    cMacTxd : in STD_LOGIC_VECTOR ( 7 downto 0 );
    cMacTxEn : in STD_LOGIC;
    cMacTxEr : in STD_LOGIC;
    cMacRxd : out STD_LOGIC_VECTOR ( 7 downto 0 );
    cMacRxDv : out STD_LOGIC;
    cMacRxEr : out STD_LOGIC;
    cMacCrs : out STD_LOGIC;
    cMacCol : out STD_LOGIC;
    cMacTxClk : out STD_LOGIC;
    cMacRxClk : out STD_LOGIC
  );

  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_1_gmii_to_rmii_1_0 : entity is "design_1_gmii_to_rmii_1_0,gmii_to_rmii,{}";
  attribute CORE_GENERATION_INFO : string;
  attribute CORE_GENERATION_INFO of design_1_gmii_to_rmii_1_0 : entity is "design_1_gmii_to_rmii_1_0,gmii_to_rmii,{x_ipProduct=Vivado 2025.2,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=gmii_to_rmii,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of design_1_gmii_to_rmii_1_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of design_1_gmii_to_rmii_1_0 : entity is "module_ref";
end design_1_gmii_to_rmii_1_0;

architecture stub of design_1_gmii_to_rmii_1_0 is
  attribute syn_black_box : boolean;
  attribute black_box_pad_pin : string;
  attribute syn_black_box of stub : architecture is true;
  attribute black_box_pad_pin of stub : architecture is "Clk,aSpeedIs100,aPhyCrsDv,cPhyRxd[1:0],cPhyRxEr,cPhyTxd[1:0],cPhyTxEn,cMacTxd[7:0],cMacTxEn,cMacTxEr,cMacRxd[7:0],cMacRxDv,cMacRxEr,cMacCrs,cMacCol,cMacTxClk,cMacRxClk";
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of Clk : signal is "xilinx.com:signal:clock:1.0 Clk CLK";
  attribute X_INTERFACE_MODE : string;
  attribute X_INTERFACE_MODE of Clk : signal is "slave";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of Clk : signal is "XIL_INTERFACENAME Clk, FREQ_HZ 50000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_EthRmiiRefClk, INSERT_VIP 0";
  attribute dont_touch : string;
  attribute dont_touch of cMacTxd : signal is "true";
  attribute dont_touch of cMacTxEn : signal is "true";
  attribute dont_touch of cMacTxEr : signal is "true";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of stub : architecture is "gmii_to_rmii,Vivado 2025.2";
begin
end;
