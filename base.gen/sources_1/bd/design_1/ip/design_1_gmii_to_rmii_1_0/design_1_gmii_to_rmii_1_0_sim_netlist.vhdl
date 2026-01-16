-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
-- Date        : Fri Jan 16 16:22:36 2026
-- Host        : gvl610 running 64-bit Ubuntu 25.10
-- Command     : write_vhdl -force -mode funcsim
--               /home/gvl610/dev/fpga/base/base.gen/sources_1/bd/design_1/ip/design_1_gmii_to_rmii_1_0/design_1_gmii_to_rmii_1_0_sim_netlist.vhdl
-- Design      : design_1_gmii_to_rmii_1_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_gmii_to_rmii_1_0_gmii_to_rmii is
  port (
    cMacRxd : out STD_LOGIC_VECTOR ( 7 downto 0 );
    cMacRxDv : out STD_LOGIC;
    cMacRxEr : out STD_LOGIC;
    cMacCrs : out STD_LOGIC;
    cMacCol : out STD_LOGIC;
    cMacTxClk : out STD_LOGIC;
    cMacRxClk : out STD_LOGIC;
    cPhyTxd : out STD_LOGIC_VECTOR ( 1 downto 0 );
    cPhyTxEn : out STD_LOGIC;
    cMacTxd : in STD_LOGIC_VECTOR ( 7 downto 0 );
    cMacTxEn : in STD_LOGIC;
    aPhyCrsDv : in STD_LOGIC;
    cMacTxEr : in STD_LOGIC;
    Clk : in STD_LOGIC;
    cPhyRxd : in STD_LOGIC_VECTOR ( 1 downto 0 );
    cPhyRxEr : in STD_LOGIC;
    aSpeedIs100 : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_gmii_to_rmii_1_0_gmii_to_rmii : entity is "gmii_to_rmii";
end design_1_gmii_to_rmii_1_0_gmii_to_rmii;

architecture STRUCTURE of design_1_gmii_to_rmii_1_0_gmii_to_rmii is
  signal \^aphycrsdv\ : STD_LOGIC;
  attribute DONT_TOUCH : boolean;
  attribute DONT_TOUCH of aPhyCrsDv : signal is std.standard.true;
  signal cMacCol_reg0 : STD_LOGIC;
  signal cMacRxDv0 : STD_LOGIC;
  signal cMacRxEr_i_1_n_0 : STD_LOGIC;
  signal \^cmacrxd\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  attribute DONT_TOUCH of \^cmacrxd\ : signal is std.standard.true;
  signal \cMacRxd[3]_i_1_n_0\ : STD_LOGIC;
  signal \cPhyTxd[0]_i_1_n_0\ : STD_LOGIC;
  signal \cPhyTxd[1]_i_1_n_0\ : STD_LOGIC;
  signal \clk_div_counter[3]_i_1_n_0\ : STD_LOGIC;
  signal clk_div_counter_reg : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal crs_dv_latched : STD_LOGIC;
  signal mac_clk_int : STD_LOGIC;
  signal mac_clk_int_i_1_n_0 : STD_LOGIC;
  signal p_0_in : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal rmii_cycle_low : STD_LOGIC;
  signal rmii_cycle_low_reg_n_0 : STD_LOGIC;
  signal rx_er_latched : STD_LOGIC;
  signal rxd_lower_latched : STD_LOGIC_VECTOR ( 1 downto 0 );
  attribute BOX_TYPE : string;
  attribute BOX_TYPE of RxClk_bufg : label is "PRIMITIVE";
  attribute BOX_TYPE of TxClk_bufg : label is "PRIMITIVE";
  attribute DONT_TOUCH of cMacCol_reg : label is std.standard.true;
  attribute KEEP : string;
  attribute KEEP of cMacCol_reg : label is "yes";
  attribute DONT_TOUCH of cMacRxDv_reg : label is std.standard.true;
  attribute KEEP of cMacRxDv_reg : label is "yes";
  attribute DONT_TOUCH of cMacRxEr_reg : label is std.standard.true;
  attribute KEEP of cMacRxEr_reg : label is "yes";
  attribute DONT_TOUCH of \cMacRxd_reg[0]\ : label is std.standard.true;
  attribute KEEP of \cMacRxd_reg[0]\ : label is "yes";
  attribute DONT_TOUCH of \cMacRxd_reg[1]\ : label is std.standard.true;
  attribute KEEP of \cMacRxd_reg[1]\ : label is "yes";
  attribute DONT_TOUCH of \cMacRxd_reg[2]\ : label is std.standard.true;
  attribute KEEP of \cMacRxd_reg[2]\ : label is "yes";
  attribute DONT_TOUCH of \cMacRxd_reg[3]\ : label is std.standard.true;
  attribute KEEP of \cMacRxd_reg[3]\ : label is "yes";
  attribute DONT_TOUCH of \cMacRxd_reg[4]\ : label is std.standard.true;
  attribute KEEP of \cMacRxd_reg[4]\ : label is "yes";
  attribute DONT_TOUCH of \cMacRxd_reg[5]\ : label is std.standard.true;
  attribute KEEP of \cMacRxd_reg[5]\ : label is "yes";
  attribute DONT_TOUCH of \cMacRxd_reg[6]\ : label is std.standard.true;
  attribute KEEP of \cMacRxd_reg[6]\ : label is "yes";
  attribute DONT_TOUCH of \cMacRxd_reg[7]\ : label is std.standard.true;
  attribute KEEP of \cMacRxd_reg[7]\ : label is "yes";
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \clk_div_counter[0]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \clk_div_counter[1]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \clk_div_counter[2]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \clk_div_counter[3]_i_2\ : label is "soft_lutpair0";
begin
  \^aphycrsdv\ <= aPhyCrsDv;
  cMacCrs <= \^aphycrsdv\;
  cMacRxd(7 downto 0) <= \^cmacrxd\(7 downto 0);
RxClk_bufg: unisim.vcomponents.BUFG
     port map (
      I => mac_clk_int,
      O => cMacRxClk
    );
TxClk_bufg: unisim.vcomponents.BUFG
     port map (
      I => mac_clk_int,
      O => cMacTxClk
    );
cMacCol_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => cMacTxEn,
      I1 => \^aphycrsdv\,
      O => cMacCol_reg0
    );
cMacCol_reg: unisim.vcomponents.FDRE
     port map (
      C => Clk,
      CE => '1',
      D => cMacCol_reg0,
      Q => cMacCol,
      R => '0'
    );
cMacRxDv_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^aphycrsdv\,
      I1 => crs_dv_latched,
      O => cMacRxDv0
    );
cMacRxDv_reg: unisim.vcomponents.FDRE
     port map (
      C => Clk,
      CE => \cMacRxd[3]_i_1_n_0\,
      D => cMacRxDv0,
      Q => cMacRxDv,
      R => '0'
    );
cMacRxEr_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => cPhyRxEr,
      I1 => rx_er_latched,
      O => cMacRxEr_i_1_n_0
    );
cMacRxEr_reg: unisim.vcomponents.FDRE
     port map (
      C => Clk,
      CE => \cMacRxd[3]_i_1_n_0\,
      D => cMacRxEr_i_1_n_0,
      Q => cMacRxEr,
      R => '0'
    );
\cMacRxd[3]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => rmii_cycle_low_reg_n_0,
      O => \cMacRxd[3]_i_1_n_0\
    );
\cMacRxd_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => Clk,
      CE => \cMacRxd[3]_i_1_n_0\,
      D => rxd_lower_latched(0),
      Q => \^cmacrxd\(0),
      R => '0'
    );
\cMacRxd_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => Clk,
      CE => \cMacRxd[3]_i_1_n_0\,
      D => rxd_lower_latched(1),
      Q => \^cmacrxd\(1),
      R => '0'
    );
\cMacRxd_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => Clk,
      CE => \cMacRxd[3]_i_1_n_0\,
      D => cPhyRxd(0),
      Q => \^cmacrxd\(2),
      R => '0'
    );
\cMacRxd_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => Clk,
      CE => \cMacRxd[3]_i_1_n_0\,
      D => cPhyRxd(1),
      Q => \^cmacrxd\(3),
      R => '0'
    );
\cMacRxd_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => Clk,
      CE => '1',
      D => \^cmacrxd\(4),
      Q => \^cmacrxd\(4),
      R => \cMacRxd[3]_i_1_n_0\
    );
\cMacRxd_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => Clk,
      CE => '1',
      D => \^cmacrxd\(5),
      Q => \^cmacrxd\(5),
      R => \cMacRxd[3]_i_1_n_0\
    );
\cMacRxd_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => Clk,
      CE => '1',
      D => \^cmacrxd\(6),
      Q => \^cmacrxd\(6),
      R => \cMacRxd[3]_i_1_n_0\
    );
\cMacRxd_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => Clk,
      CE => '1',
      D => \^cmacrxd\(7),
      Q => \^cmacrxd\(7),
      R => \cMacRxd[3]_i_1_n_0\
    );
cPhyTxEn_reg: unisim.vcomponents.FDRE
     port map (
      C => Clk,
      CE => '1',
      D => cMacTxEn,
      Q => cPhyTxEn,
      R => '0'
    );
\cPhyTxd[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => cMacTxd(0),
      I1 => rmii_cycle_low_reg_n_0,
      I2 => cMacTxd(2),
      O => \cPhyTxd[0]_i_1_n_0\
    );
\cPhyTxd[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => cMacTxd(1),
      I1 => rmii_cycle_low_reg_n_0,
      I2 => cMacTxd(3),
      O => \cPhyTxd[1]_i_1_n_0\
    );
\cPhyTxd_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => Clk,
      CE => '1',
      D => \cPhyTxd[0]_i_1_n_0\,
      Q => cPhyTxd(0),
      R => '0'
    );
\cPhyTxd_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => Clk,
      CE => '1',
      D => \cPhyTxd[1]_i_1_n_0\,
      Q => cPhyTxd(1),
      R => '0'
    );
\clk_div_counter[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => clk_div_counter_reg(0),
      O => p_0_in(0)
    );
\clk_div_counter[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => clk_div_counter_reg(0),
      I1 => clk_div_counter_reg(1),
      O => p_0_in(1)
    );
\clk_div_counter[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => clk_div_counter_reg(0),
      I1 => clk_div_counter_reg(1),
      I2 => clk_div_counter_reg(2),
      O => p_0_in(2)
    );
\clk_div_counter[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EEEEEEE8"
    )
        port map (
      I0 => aSpeedIs100,
      I1 => clk_div_counter_reg(3),
      I2 => clk_div_counter_reg(2),
      I3 => clk_div_counter_reg(0),
      I4 => clk_div_counter_reg(1),
      O => \clk_div_counter[3]_i_1_n_0\
    );
\clk_div_counter[3]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7F80"
    )
        port map (
      I0 => clk_div_counter_reg(1),
      I1 => clk_div_counter_reg(0),
      I2 => clk_div_counter_reg(2),
      I3 => clk_div_counter_reg(3),
      O => p_0_in(3)
    );
\clk_div_counter_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => '1',
      D => p_0_in(0),
      Q => clk_div_counter_reg(0),
      R => \clk_div_counter[3]_i_1_n_0\
    );
\clk_div_counter_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => '1',
      D => p_0_in(1),
      Q => clk_div_counter_reg(1),
      R => \clk_div_counter[3]_i_1_n_0\
    );
\clk_div_counter_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => '1',
      D => p_0_in(2),
      Q => clk_div_counter_reg(2),
      R => \clk_div_counter[3]_i_1_n_0\
    );
\clk_div_counter_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => '1',
      D => p_0_in(3),
      Q => clk_div_counter_reg(3),
      R => \clk_div_counter[3]_i_1_n_0\
    );
crs_dv_latched_reg: unisim.vcomponents.FDRE
     port map (
      C => Clk,
      CE => rmii_cycle_low_reg_n_0,
      D => \^aphycrsdv\,
      Q => crs_dv_latched,
      R => '0'
    );
mac_clk_int_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00005557FFFFAAA8"
    )
        port map (
      I0 => clk_div_counter_reg(3),
      I1 => clk_div_counter_reg(2),
      I2 => clk_div_counter_reg(0),
      I3 => clk_div_counter_reg(1),
      I4 => aSpeedIs100,
      I5 => mac_clk_int,
      O => mac_clk_int_i_1_n_0
    );
mac_clk_int_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => '1',
      D => mac_clk_int_i_1_n_0,
      Q => mac_clk_int,
      R => '0'
    );
rmii_cycle_low_i_1: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => mac_clk_int,
      O => rmii_cycle_low
    );
rmii_cycle_low_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => '1',
      D => rmii_cycle_low,
      Q => rmii_cycle_low_reg_n_0,
      R => '0'
    );
rx_er_latched_reg: unisim.vcomponents.FDRE
     port map (
      C => Clk,
      CE => rmii_cycle_low_reg_n_0,
      D => cPhyRxEr,
      Q => rx_er_latched,
      R => '0'
    );
\rxd_lower_latched_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => Clk,
      CE => rmii_cycle_low_reg_n_0,
      D => cPhyRxd(0),
      Q => rxd_lower_latched(0),
      R => '0'
    );
\rxd_lower_latched_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => Clk,
      CE => rmii_cycle_low_reg_n_0,
      D => cPhyRxd(1),
      Q => rxd_lower_latched(1),
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_gmii_to_rmii_1_0 is
  port (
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
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of design_1_gmii_to_rmii_1_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_1_gmii_to_rmii_1_0 : entity is "design_1_gmii_to_rmii_1_0,gmii_to_rmii,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of design_1_gmii_to_rmii_1_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of design_1_gmii_to_rmii_1_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of design_1_gmii_to_rmii_1_0 : entity is "gmii_to_rmii,Vivado 2025.2";
end design_1_gmii_to_rmii_1_0;

architecture STRUCTURE of design_1_gmii_to_rmii_1_0 is
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of Clk : signal is "xilinx.com:signal:clock:1.0 Clk CLK";
  attribute X_INTERFACE_MODE : string;
  attribute X_INTERFACE_MODE of Clk : signal is "slave";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of Clk : signal is "XIL_INTERFACENAME Clk, FREQ_HZ 50000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_EthRmiiRefClk, INSERT_VIP 0";
  attribute dont_touch : string;
  attribute dont_touch of cMacTxEn : signal is "true";
  attribute dont_touch of cMacTxEr : signal is "true";
  attribute dont_touch of cMacTxd : signal is "true";
begin
inst: entity work.design_1_gmii_to_rmii_1_0_gmii_to_rmii
     port map (
      Clk => Clk,
      aPhyCrsDv => aPhyCrsDv,
      aSpeedIs100 => aSpeedIs100,
      cMacCol => cMacCol,
      cMacCrs => cMacCrs,
      cMacRxClk => cMacRxClk,
      cMacRxDv => cMacRxDv,
      cMacRxEr => cMacRxEr,
      cMacRxd(7 downto 0) => cMacRxd(7 downto 0),
      cMacTxClk => cMacTxClk,
      cMacTxEn => cMacTxEn,
      cMacTxEr => cMacTxEr,
      cMacTxd(7 downto 0) => cMacTxd(7 downto 0),
      cPhyRxEr => cPhyRxEr,
      cPhyRxd(1 downto 0) => cPhyRxd(1 downto 0),
      cPhyTxEn => cPhyTxEn,
      cPhyTxd(1 downto 0) => cPhyTxd(1 downto 0)
    );
end STRUCTURE;
