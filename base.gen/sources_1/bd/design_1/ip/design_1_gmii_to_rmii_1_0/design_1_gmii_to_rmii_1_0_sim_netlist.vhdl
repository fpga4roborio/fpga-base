-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
-- Date        : Fri Jan 16 20:50:48 2026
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
    cMacTxEn : in STD_LOGIC;
    cMacTxEr : in STD_LOGIC;
    cMacTxd : in STD_LOGIC_VECTOR ( 7 downto 0 );
    Clk : in STD_LOGIC;
    aPhyCrsDv : in STD_LOGIC;
    cPhyRxd : in STD_LOGIC_VECTOR ( 1 downto 0 );
    cPhyRxEr : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_gmii_to_rmii_1_0_gmii_to_rmii : entity is "gmii_to_rmii";
end design_1_gmii_to_rmii_1_0_gmii_to_rmii;

architecture STRUCTURE of design_1_gmii_to_rmii_1_0_gmii_to_rmii is
  signal action : STD_LOGIC;
  signal action0_n_0 : STD_LOGIC;
  signal \^cmaccrs\ : STD_LOGIC;
  attribute DONT_TOUCH : boolean;
  attribute DONT_TOUCH of cMacCrs : signal is std.standard.true;
  signal \^cmacrxdv\ : STD_LOGIC;
  attribute DONT_TOUCH of cMacRxDv : signal is std.standard.true;
  signal cMacRxDv_i_1_n_0 : STD_LOGIC;
  signal \^cmacrxer\ : STD_LOGIC;
  attribute DONT_TOUCH of cMacRxEr : signal is std.standard.true;
  signal cMacRxEr_i_1_n_0 : STD_LOGIC;
  signal \^cmacrxd\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  attribute DONT_TOUCH of \^cmacrxd\ : signal is std.standard.true;
  signal \cMacRxd[0]_i_1_n_0\ : STD_LOGIC;
  signal \cMacRxd[1]_i_1_n_0\ : STD_LOGIC;
  signal \cMacRxd[2]_i_1_n_0\ : STD_LOGIC;
  signal \cMacRxd[3]_i_1_n_0\ : STD_LOGIC;
  signal \cMacRxd[4]_i_1_n_0\ : STD_LOGIC;
  signal \cMacRxd[5]_i_1_n_0\ : STD_LOGIC;
  signal \cMacRxd[6]_i_1_n_0\ : STD_LOGIC;
  signal \cMacRxd[7]_i_1_n_0\ : STD_LOGIC;
  signal \cnt_action[0]_i_1_n_0\ : STD_LOGIC;
  signal \cnt_action[1]_i_1_n_0\ : STD_LOGIC;
  signal \cnt_action[2]_i_1_n_0\ : STD_LOGIC;
  signal \cnt_action[3]_i_1_n_0\ : STD_LOGIC;
  signal cnt_action_reg : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal mac_mii_rxc_reg : STD_LOGIC;
  signal mac_mii_rxc_reg_i_1_n_0 : STD_LOGIC;
  signal mac_mii_txc_reg : STD_LOGIC;
  signal mac_mii_txc_reg_i_1_n_0 : STD_LOGIC;
  signal mode_speed_r : STD_LOGIC;
  signal p_0_in : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal p_1_in : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \por_counter[4]_i_1_n_0\ : STD_LOGIC;
  signal por_counter_reg : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal rmii_crsdv_r : STD_LOGIC;
  signal rmii_rxer_r : STD_LOGIC;
  signal rmii_rxer_rr : STD_LOGIC;
  signal \rmii_txd_int[0]_i_1_n_0\ : STD_LOGIC;
  signal \rmii_txd_int[1]_i_1_n_0\ : STD_LOGIC;
  signal \rmii_txd_int_reg_n_0_[0]\ : STD_LOGIC;
  signal \rmii_txd_int_reg_n_0_[1]\ : STD_LOGIC;
  signal \rmii_txd_r[0]_i_1_n_0\ : STD_LOGIC;
  signal \rmii_txd_r[1]_i_1_n_0\ : STD_LOGIC;
  signal \rmii_txd_r_reg_n_0_[0]\ : STD_LOGIC;
  signal \rmii_txd_r_reg_n_0_[1]\ : STD_LOGIC;
  signal rmii_txen_int : STD_LOGIC;
  signal rmii_txen_int_i_1_n_0 : STD_LOGIC;
  signal rstn : STD_LOGIC;
  signal rstn_async : STD_LOGIC;
  signal rstn_async_inv_i_1_n_0 : STD_LOGIC;
  signal rstn_inv_i_1_n_0 : STD_LOGIC;
  signal rstn_shift : STD_LOGIC_VECTOR ( 7 to 7 );
  signal \rstn_shift[1]_i_1_n_0\ : STD_LOGIC;
  signal \rstn_shift[2]_i_1_n_0\ : STD_LOGIC;
  signal \rstn_shift[3]_i_1_n_0\ : STD_LOGIC;
  signal \rstn_shift[4]_i_1_n_0\ : STD_LOGIC;
  signal \rstn_shift[5]_i_1_n_0\ : STD_LOGIC;
  signal \rstn_shift[6]_i_1_n_0\ : STD_LOGIC;
  signal \rstn_shift[7]_i_1_n_0\ : STD_LOGIC;
  signal \rstn_shift_reg_n_0_[0]\ : STD_LOGIC;
  signal \rstn_shift_reg_n_0_[1]\ : STD_LOGIC;
  signal \rstn_shift_reg_n_0_[2]\ : STD_LOGIC;
  signal \rstn_shift_reg_n_0_[3]\ : STD_LOGIC;
  signal \rstn_shift_reg_n_0_[4]\ : STD_LOGIC;
  signal \rstn_shift_reg_n_0_[5]\ : STD_LOGIC;
  signal \rstn_shift_reg_n_0_[6]\ : STD_LOGIC;
  signal \rx_busy1__1\ : STD_LOGIC;
  signal rx_busy_i_1_n_0 : STD_LOGIC;
  signal rx_busy_reg_n_0 : STD_LOGIC;
  signal rx_crs_i_1_n_0 : STD_LOGIC;
  signal rx_crs_i_2_n_0 : STD_LOGIC;
  signal rx_crs_i_3_n_0 : STD_LOGIC;
  signal \rx_data[0]_i_1_n_0\ : STD_LOGIC;
  signal \rx_data[1]_i_1_n_0\ : STD_LOGIC;
  signal \rx_data[2]_i_1_n_0\ : STD_LOGIC;
  signal \rx_data[3]_i_1_n_0\ : STD_LOGIC;
  signal rx_data_r : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \rx_data_reg_n_0_[0]\ : STD_LOGIC;
  signal \rx_data_reg_n_0_[1]\ : STD_LOGIC;
  signal \rx_data_reg_n_0_[2]\ : STD_LOGIC;
  signal \rx_data_reg_n_0_[3]\ : STD_LOGIC;
  signal rx_ena_i_1_n_0 : STD_LOGIC;
  signal rx_ena_r : STD_LOGIC;
  signal rx_ena_reg_n_0 : STD_LOGIC;
  signal \rx_err0__0\ : STD_LOGIC;
  signal rx_err_i_1_n_0 : STD_LOGIC;
  signal rx_err_i_3_n_0 : STD_LOGIC;
  signal rx_err_r : STD_LOGIC;
  signal rx_err_reg_n_0 : STD_LOGIC;
  signal sel : STD_LOGIC;
  attribute BOX_TYPE : string;
  attribute BOX_TYPE of RxClk_bufg : label is "PRIMITIVE";
  attribute BOX_TYPE of TxClk_bufg : label is "PRIMITIVE";
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of action0 : label is "soft_lutpair1";
  attribute DONT_TOUCH of cMacRxDv_reg : label is std.standard.true;
  attribute KEEP : string;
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
  attribute SOFT_HLUTNM of \cnt_action[0]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \cnt_action[2]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \cnt_action[3]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \por_counter[0]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \por_counter[1]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \por_counter[2]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \por_counter[3]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \por_counter[4]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of rstn_async_inv_i_1 : label is "soft_lutpair2";
  attribute inverted : string;
  attribute inverted of rstn_async_reg_inv : label is "yes";
  attribute inverted of rstn_reg_inv : label is "yes";
  attribute SOFT_HLUTNM of \rstn_shift[1]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \rstn_shift[2]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \rstn_shift[3]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \rstn_shift[4]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \rstn_shift[5]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \rstn_shift[6]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of rx_crs_i_3 : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \rx_data[3]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of rx_ena_i_1 : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of rx_ena_i_2 : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of rx_err_i_2 : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of rx_err_i_3 : label is "soft_lutpair3";
begin
  cMacCrs <= \^cmaccrs\;
  cMacRxDv <= \^cmacrxdv\;
  cMacRxEr <= \^cmacrxer\;
  cMacRxd(7 downto 0) <= \^cmacrxd\(7 downto 0);
RxClk_bufg: unisim.vcomponents.BUFG
     port map (
      I => mac_mii_rxc_reg,
      O => cMacRxClk
    );
TxClk_bufg: unisim.vcomponents.BUFG
     port map (
      I => mac_mii_txc_reg,
      O => cMacTxClk
    );
action0: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0001"
    )
        port map (
      I0 => cnt_action_reg(2),
      I1 => cnt_action_reg(3),
      I2 => cnt_action_reg(1),
      I3 => cnt_action_reg(0),
      O => action0_n_0
    );
action_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => '1',
      CLR => rstn,
      D => action0_n_0,
      Q => action
    );
cMacCol_inferred_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^cmaccrs\,
      I1 => cMacTxEn,
      O => cMacCol
    );
cMacRxDv_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EFE0"
    )
        port map (
      I0 => rx_ena_reg_n_0,
      I1 => rx_ena_r,
      I2 => mac_mii_rxc_reg,
      I3 => \^cmacrxdv\,
      O => cMacRxDv_i_1_n_0
    );
cMacRxDv_reg: unisim.vcomponents.FDCE
     port map (
      C => Clk,
      CE => action,
      CLR => rstn,
      D => cMacRxDv_i_1_n_0,
      Q => \^cmacrxdv\
    );
cMacRxEr_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B888FFFFB8880000"
    )
        port map (
      I0 => rx_err_reg_n_0,
      I1 => rx_ena_reg_n_0,
      I2 => rx_err_r,
      I3 => rx_ena_r,
      I4 => mac_mii_rxc_reg,
      I5 => \^cmacrxer\,
      O => cMacRxEr_i_1_n_0
    );
cMacRxEr_reg: unisim.vcomponents.FDCE
     port map (
      C => Clk,
      CE => action,
      CLR => rstn,
      D => cMacRxEr_i_1_n_0,
      Q => \^cmacrxer\
    );
\cMacRxd[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B888FFFFB8880000"
    )
        port map (
      I0 => \rx_data_reg_n_0_[0]\,
      I1 => rx_ena_reg_n_0,
      I2 => rx_ena_r,
      I3 => rx_data_r(0),
      I4 => mac_mii_rxc_reg,
      I5 => \^cmacrxd\(0),
      O => \cMacRxd[0]_i_1_n_0\
    );
\cMacRxd[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B888FFFFB8880000"
    )
        port map (
      I0 => \rx_data_reg_n_0_[1]\,
      I1 => rx_ena_reg_n_0,
      I2 => rx_ena_r,
      I3 => rx_data_r(1),
      I4 => mac_mii_rxc_reg,
      I5 => \^cmacrxd\(1),
      O => \cMacRxd[1]_i_1_n_0\
    );
\cMacRxd[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B888FFFFB8880000"
    )
        port map (
      I0 => \rx_data_reg_n_0_[2]\,
      I1 => rx_ena_reg_n_0,
      I2 => rx_ena_r,
      I3 => rx_data_r(2),
      I4 => mac_mii_rxc_reg,
      I5 => \^cmacrxd\(2),
      O => \cMacRxd[2]_i_1_n_0\
    );
\cMacRxd[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B888FFFFB8880000"
    )
        port map (
      I0 => \rx_data_reg_n_0_[3]\,
      I1 => rx_ena_reg_n_0,
      I2 => rx_ena_r,
      I3 => rx_data_r(3),
      I4 => mac_mii_rxc_reg,
      I5 => \^cmacrxd\(3),
      O => \cMacRxd[3]_i_1_n_0\
    );
\cMacRxd[4]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \^cmacrxd\(4),
      I1 => mac_mii_rxc_reg,
      O => \cMacRxd[4]_i_1_n_0\
    );
\cMacRxd[5]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \^cmacrxd\(5),
      I1 => mac_mii_rxc_reg,
      O => \cMacRxd[5]_i_1_n_0\
    );
\cMacRxd[6]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \^cmacrxd\(6),
      I1 => mac_mii_rxc_reg,
      O => \cMacRxd[6]_i_1_n_0\
    );
\cMacRxd[7]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \^cmacrxd\(7),
      I1 => mac_mii_rxc_reg,
      O => \cMacRxd[7]_i_1_n_0\
    );
\cMacRxd_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => Clk,
      CE => action,
      CLR => rstn,
      D => \cMacRxd[0]_i_1_n_0\,
      Q => \^cmacrxd\(0)
    );
\cMacRxd_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => Clk,
      CE => action,
      CLR => rstn,
      D => \cMacRxd[1]_i_1_n_0\,
      Q => \^cmacrxd\(1)
    );
\cMacRxd_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => Clk,
      CE => action,
      CLR => rstn,
      D => \cMacRxd[2]_i_1_n_0\,
      Q => \^cmacrxd\(2)
    );
\cMacRxd_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => Clk,
      CE => action,
      CLR => rstn,
      D => \cMacRxd[3]_i_1_n_0\,
      Q => \^cmacrxd\(3)
    );
\cMacRxd_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => Clk,
      CE => action,
      CLR => rstn,
      D => \cMacRxd[4]_i_1_n_0\,
      Q => \^cmacrxd\(4)
    );
\cMacRxd_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => Clk,
      CE => action,
      CLR => rstn,
      D => \cMacRxd[5]_i_1_n_0\,
      Q => \^cmacrxd\(5)
    );
\cMacRxd_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => Clk,
      CE => action,
      CLR => rstn,
      D => \cMacRxd[6]_i_1_n_0\,
      Q => \^cmacrxd\(6)
    );
\cMacRxd_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => Clk,
      CE => action,
      CLR => rstn,
      D => \cMacRxd[7]_i_1_n_0\,
      Q => \^cmacrxd\(7)
    );
cPhyTxEn_reg: unisim.vcomponents.FDCE
     port map (
      C => Clk,
      CE => '1',
      CLR => rstn,
      D => rmii_txen_int,
      Q => cPhyTxEn
    );
\cPhyTxd_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => Clk,
      CE => '1',
      CLR => rstn,
      D => \rmii_txd_int_reg_n_0_[0]\,
      Q => cPhyTxd(0)
    );
\cPhyTxd_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => Clk,
      CE => '1',
      CLR => rstn,
      D => \rmii_txd_int_reg_n_0_[1]\,
      Q => cPhyTxd(1)
    );
\cnt_action[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000155"
    )
        port map (
      I0 => cnt_action_reg(0),
      I1 => cnt_action_reg(1),
      I2 => cnt_action_reg(2),
      I3 => cnt_action_reg(3),
      I4 => mode_speed_r,
      O => \cnt_action[0]_i_1_n_0\
    );
\cnt_action[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0006"
    )
        port map (
      I0 => cnt_action_reg(0),
      I1 => cnt_action_reg(1),
      I2 => cnt_action_reg(3),
      I3 => mode_speed_r,
      O => \cnt_action[1]_i_1_n_0\
    );
\cnt_action[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000078"
    )
        port map (
      I0 => cnt_action_reg(0),
      I1 => cnt_action_reg(1),
      I2 => cnt_action_reg(2),
      I3 => cnt_action_reg(3),
      I4 => mode_speed_r,
      O => \cnt_action[2]_i_1_n_0\
    );
\cnt_action[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000180"
    )
        port map (
      I0 => cnt_action_reg(0),
      I1 => cnt_action_reg(1),
      I2 => cnt_action_reg(2),
      I3 => cnt_action_reg(3),
      I4 => mode_speed_r,
      O => \cnt_action[3]_i_1_n_0\
    );
\cnt_action_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => '1',
      CLR => rstn,
      D => \cnt_action[0]_i_1_n_0\,
      Q => cnt_action_reg(0)
    );
\cnt_action_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => '1',
      CLR => rstn,
      D => \cnt_action[1]_i_1_n_0\,
      Q => cnt_action_reg(1)
    );
\cnt_action_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => '1',
      CLR => rstn,
      D => \cnt_action[2]_i_1_n_0\,
      Q => cnt_action_reg(2)
    );
\cnt_action_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => '1',
      CLR => rstn,
      D => \cnt_action[3]_i_1_n_0\,
      Q => cnt_action_reg(3)
    );
mac_mii_rxc_reg_i_1: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => mac_mii_rxc_reg,
      O => mac_mii_rxc_reg_i_1_n_0
    );
mac_mii_rxc_reg_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => action,
      CLR => rstn,
      D => mac_mii_rxc_reg_i_1_n_0,
      Q => mac_mii_rxc_reg
    );
mac_mii_txc_reg_i_1: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => mac_mii_txc_reg,
      O => mac_mii_txc_reg_i_1_n_0
    );
mac_mii_txc_reg_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => action,
      CLR => rstn,
      D => mac_mii_txc_reg_i_1_n_0,
      Q => mac_mii_txc_reg
    );
mode_speed_r_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => '1',
      CLR => rstn_async,
      D => '1',
      Q => mode_speed_r
    );
\por_counter0_inferred__0/i_\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFFFFFF"
    )
        port map (
      I0 => por_counter_reg(3),
      I1 => por_counter_reg(4),
      I2 => por_counter_reg(1),
      I3 => por_counter_reg(2),
      I4 => por_counter_reg(0),
      O => sel
    );
\por_counter[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => por_counter_reg(0),
      O => p_0_in(0)
    );
\por_counter[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => por_counter_reg(0),
      I1 => por_counter_reg(1),
      O => p_0_in(1)
    );
\por_counter[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => por_counter_reg(0),
      I1 => por_counter_reg(1),
      I2 => por_counter_reg(2),
      O => p_0_in(2)
    );
\por_counter[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7F80"
    )
        port map (
      I0 => por_counter_reg(1),
      I1 => por_counter_reg(0),
      I2 => por_counter_reg(2),
      I3 => por_counter_reg(3),
      O => p_0_in(3)
    );
\por_counter[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"ECCCCCCC"
    )
        port map (
      I0 => por_counter_reg(3),
      I1 => por_counter_reg(4),
      I2 => por_counter_reg(1),
      I3 => por_counter_reg(2),
      I4 => por_counter_reg(0),
      O => \por_counter[4]_i_1_n_0\
    );
\por_counter_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => sel,
      D => p_0_in(0),
      Q => por_counter_reg(0),
      R => '0'
    );
\por_counter_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => sel,
      D => p_0_in(1),
      Q => por_counter_reg(1),
      R => '0'
    );
\por_counter_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => sel,
      D => p_0_in(2),
      Q => por_counter_reg(2),
      R => '0'
    );
\por_counter_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => sel,
      D => p_0_in(3),
      Q => por_counter_reg(3),
      R => '0'
    );
\por_counter_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => '1',
      D => \por_counter[4]_i_1_n_0\,
      Q => por_counter_reg(4),
      R => '0'
    );
rmii_crsdv_r_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => '1',
      CLR => rstn,
      D => aPhyCrsDv,
      Q => rmii_crsdv_r
    );
\rmii_rxd_r_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => '1',
      CLR => rstn,
      D => cPhyRxd(0),
      Q => p_1_in(2)
    );
\rmii_rxd_r_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => '1',
      CLR => rstn,
      D => cPhyRxd(1),
      Q => p_1_in(3)
    );
\rmii_rxd_rr_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => action,
      CLR => rstn,
      D => p_1_in(2),
      Q => p_1_in(0)
    );
\rmii_rxd_rr_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => action,
      CLR => rstn,
      D => p_1_in(3),
      Q => p_1_in(1)
    );
rmii_rxer_r_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => '1',
      CLR => rstn,
      D => cPhyRxEr,
      Q => rmii_rxer_r
    );
rmii_rxer_rr_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => action,
      CLR => rstn,
      D => rmii_rxer_r,
      Q => rmii_rxer_rr
    );
\rmii_txd_int[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20FF2000"
    )
        port map (
      I0 => cMacTxEn,
      I1 => cMacTxEr,
      I2 => cMacTxd(0),
      I3 => mac_mii_txc_reg,
      I4 => \rmii_txd_r_reg_n_0_[0]\,
      O => \rmii_txd_int[0]_i_1_n_0\
    );
\rmii_txd_int[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"A8FFA800"
    )
        port map (
      I0 => cMacTxEn,
      I1 => cMacTxd(1),
      I2 => cMacTxEr,
      I3 => mac_mii_txc_reg,
      I4 => \rmii_txd_r_reg_n_0_[1]\,
      O => \rmii_txd_int[1]_i_1_n_0\
    );
\rmii_txd_int_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => action,
      CLR => rstn,
      D => \rmii_txd_int[0]_i_1_n_0\,
      Q => \rmii_txd_int_reg_n_0_[0]\
    );
\rmii_txd_int_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => action,
      CLR => rstn,
      D => \rmii_txd_int[1]_i_1_n_0\,
      Q => \rmii_txd_int_reg_n_0_[1]\
    );
\rmii_txd_r[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"20FFFFFF20000000"
    )
        port map (
      I0 => cMacTxEn,
      I1 => cMacTxEr,
      I2 => cMacTxd(2),
      I3 => action,
      I4 => mac_mii_txc_reg,
      I5 => \rmii_txd_r_reg_n_0_[0]\,
      O => \rmii_txd_r[0]_i_1_n_0\
    );
\rmii_txd_r[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"A8FFFFFFA8000000"
    )
        port map (
      I0 => cMacTxEn,
      I1 => cMacTxd(3),
      I2 => cMacTxEr,
      I3 => action,
      I4 => mac_mii_txc_reg,
      I5 => \rmii_txd_r_reg_n_0_[1]\,
      O => \rmii_txd_r[1]_i_1_n_0\
    );
\rmii_txd_r_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => '1',
      CLR => rstn,
      D => \rmii_txd_r[0]_i_1_n_0\,
      Q => \rmii_txd_r_reg_n_0_[0]\
    );
\rmii_txd_r_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => '1',
      CLR => rstn,
      D => \rmii_txd_r[1]_i_1_n_0\,
      Q => \rmii_txd_r_reg_n_0_[1]\
    );
rmii_txen_int_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"BF80"
    )
        port map (
      I0 => cMacTxEn,
      I1 => mac_mii_txc_reg,
      I2 => action,
      I3 => rmii_txen_int,
      O => rmii_txen_int_i_1_n_0
    );
rmii_txen_int_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => '1',
      CLR => rstn,
      D => rmii_txen_int_i_1_n_0,
      Q => rmii_txen_int
    );
rstn_async_inv_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFFFFFF"
    )
        port map (
      I0 => por_counter_reg(0),
      I1 => por_counter_reg(2),
      I2 => por_counter_reg(1),
      I3 => por_counter_reg(4),
      I4 => por_counter_reg(3),
      O => rstn_async_inv_i_1_n_0
    );
rstn_async_reg_inv: unisim.vcomponents.FDRE
    generic map(
      INIT => '1'
    )
        port map (
      C => Clk,
      CE => '1',
      D => rstn_async_inv_i_1_n_0,
      Q => rstn_async,
      R => '0'
    );
rstn_inv_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => rstn_shift(7),
      I1 => mode_speed_r,
      O => rstn_inv_i_1_n_0
    );
rstn_reg_inv: unisim.vcomponents.FDPE
    generic map(
      INIT => '1'
    )
        port map (
      C => Clk,
      CE => '1',
      D => rstn_inv_i_1_n_0,
      PRE => rstn_async,
      Q => rstn
    );
\rstn_shift[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \rstn_shift_reg_n_0_[0]\,
      I1 => mode_speed_r,
      O => \rstn_shift[1]_i_1_n_0\
    );
\rstn_shift[2]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \rstn_shift_reg_n_0_[1]\,
      I1 => mode_speed_r,
      O => \rstn_shift[2]_i_1_n_0\
    );
\rstn_shift[3]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \rstn_shift_reg_n_0_[2]\,
      I1 => mode_speed_r,
      O => \rstn_shift[3]_i_1_n_0\
    );
\rstn_shift[4]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \rstn_shift_reg_n_0_[3]\,
      I1 => mode_speed_r,
      O => \rstn_shift[4]_i_1_n_0\
    );
\rstn_shift[5]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \rstn_shift_reg_n_0_[4]\,
      I1 => mode_speed_r,
      O => \rstn_shift[5]_i_1_n_0\
    );
\rstn_shift[6]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \rstn_shift_reg_n_0_[5]\,
      I1 => mode_speed_r,
      O => \rstn_shift[6]_i_1_n_0\
    );
\rstn_shift[7]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \rstn_shift_reg_n_0_[6]\,
      I1 => mode_speed_r,
      O => \rstn_shift[7]_i_1_n_0\
    );
\rstn_shift_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => '1',
      CLR => rstn_async,
      D => mode_speed_r,
      Q => \rstn_shift_reg_n_0_[0]\
    );
\rstn_shift_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => '1',
      CLR => rstn_async,
      D => \rstn_shift[1]_i_1_n_0\,
      Q => \rstn_shift_reg_n_0_[1]\
    );
\rstn_shift_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => '1',
      CLR => rstn_async,
      D => \rstn_shift[2]_i_1_n_0\,
      Q => \rstn_shift_reg_n_0_[2]\
    );
\rstn_shift_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => '1',
      CLR => rstn_async,
      D => \rstn_shift[3]_i_1_n_0\,
      Q => \rstn_shift_reg_n_0_[3]\
    );
\rstn_shift_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => '1',
      CLR => rstn_async,
      D => \rstn_shift[4]_i_1_n_0\,
      Q => \rstn_shift_reg_n_0_[4]\
    );
\rstn_shift_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => '1',
      CLR => rstn_async,
      D => \rstn_shift[5]_i_1_n_0\,
      Q => \rstn_shift_reg_n_0_[5]\
    );
\rstn_shift_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => '1',
      CLR => rstn_async,
      D => \rstn_shift[6]_i_1_n_0\,
      Q => \rstn_shift_reg_n_0_[6]\
    );
\rstn_shift_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => '1',
      CLR => rstn_async,
      D => \rstn_shift[7]_i_1_n_0\,
      Q => rstn_shift(7)
    );
rx_busy_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FF20F520"
    )
        port map (
      I0 => action,
      I1 => \rx_busy1__1\,
      I2 => rmii_crsdv_r,
      I3 => rx_busy_reg_n_0,
      I4 => rx_ena_reg_n_0,
      O => rx_busy_i_1_n_0
    );
rx_busy_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => '1',
      CLR => rstn,
      D => rx_busy_i_1_n_0,
      Q => rx_busy_reg_n_0
    );
rx_crs_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"ABFBFFFFA8080000"
    )
        port map (
      I0 => rx_crs_i_2_n_0,
      I1 => rx_crs_i_3_n_0,
      I2 => rx_busy_reg_n_0,
      I3 => rx_ena_reg_n_0,
      I4 => action,
      I5 => \^cmaccrs\,
      O => rx_crs_i_1_n_0
    );
rx_crs_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AB00"
    )
        port map (
      I0 => rx_busy_reg_n_0,
      I1 => p_1_in(0),
      I2 => p_1_in(1),
      I3 => rmii_crsdv_r,
      O => rx_crs_i_2_n_0
    );
rx_crs_i_3: unisim.vcomponents.LUT5
    generic map(
      INIT => X"111FFFFF"
    )
        port map (
      I0 => p_1_in(2),
      I1 => p_1_in(3),
      I2 => p_1_in(1),
      I3 => p_1_in(0),
      I4 => rmii_crsdv_r,
      O => rx_crs_i_3_n_0
    );
rx_crs_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => '1',
      CLR => rstn,
      D => rx_crs_i_1_n_0,
      Q => \^cmaccrs\
    );
\rx_data[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"40700000"
    )
        port map (
      I0 => rx_ena_reg_n_0,
      I1 => rx_busy_reg_n_0,
      I2 => rmii_crsdv_r,
      I3 => \rx_busy1__1\,
      I4 => p_1_in(0),
      O => \rx_data[0]_i_1_n_0\
    );
\rx_data[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"40700000"
    )
        port map (
      I0 => rx_ena_reg_n_0,
      I1 => rx_busy_reg_n_0,
      I2 => rmii_crsdv_r,
      I3 => \rx_busy1__1\,
      I4 => p_1_in(1),
      O => \rx_data[1]_i_1_n_0\
    );
\rx_data[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"40700000"
    )
        port map (
      I0 => rx_ena_reg_n_0,
      I1 => rx_busy_reg_n_0,
      I2 => rmii_crsdv_r,
      I3 => \rx_busy1__1\,
      I4 => p_1_in(2),
      O => \rx_data[2]_i_1_n_0\
    );
\rx_data[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"40700000"
    )
        port map (
      I0 => rx_ena_reg_n_0,
      I1 => rx_busy_reg_n_0,
      I2 => rmii_crsdv_r,
      I3 => \rx_busy1__1\,
      I4 => p_1_in(3),
      O => \rx_data[3]_i_1_n_0\
    );
\rx_data_r_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => action,
      CLR => rstn,
      D => \rx_data_reg_n_0_[0]\,
      Q => rx_data_r(0)
    );
\rx_data_r_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => action,
      CLR => rstn,
      D => \rx_data_reg_n_0_[1]\,
      Q => rx_data_r(1)
    );
\rx_data_r_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => action,
      CLR => rstn,
      D => \rx_data_reg_n_0_[2]\,
      Q => rx_data_r(2)
    );
\rx_data_r_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => action,
      CLR => rstn,
      D => \rx_data_reg_n_0_[3]\,
      Q => rx_data_r(3)
    );
\rx_data_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => action,
      CLR => rstn,
      D => \rx_data[0]_i_1_n_0\,
      Q => \rx_data_reg_n_0_[0]\
    );
\rx_data_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => action,
      CLR => rstn,
      D => \rx_data[1]_i_1_n_0\,
      Q => \rx_data_reg_n_0_[1]\
    );
\rx_data_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => action,
      CLR => rstn,
      D => \rx_data[2]_i_1_n_0\,
      Q => \rx_data_reg_n_0_[2]\
    );
\rx_data_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => action,
      CLR => rstn,
      D => \rx_data[3]_i_1_n_0\,
      Q => \rx_data_reg_n_0_[3]\
    );
rx_ena_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4070"
    )
        port map (
      I0 => rx_ena_reg_n_0,
      I1 => rx_busy_reg_n_0,
      I2 => rmii_crsdv_r,
      I3 => \rx_busy1__1\,
      O => rx_ena_i_1_n_0
    );
rx_ena_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"111F"
    )
        port map (
      I0 => p_1_in(0),
      I1 => p_1_in(1),
      I2 => p_1_in(3),
      I3 => p_1_in(2),
      O => \rx_busy1__1\
    );
rx_ena_r_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => action,
      CLR => rstn,
      D => rx_ena_reg_n_0,
      Q => rx_ena_r
    );
rx_ena_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => action,
      CLR => rstn,
      D => rx_ena_i_1_n_0,
      Q => rx_ena_reg_n_0
    );
rx_err_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4000400040FF4000"
    )
        port map (
      I0 => rx_ena_reg_n_0,
      I1 => rmii_crsdv_r,
      I2 => \rx_err0__0\,
      I3 => rx_busy_reg_n_0,
      I4 => rx_err_i_3_n_0,
      I5 => \rx_busy1__1\,
      O => rx_err_i_1_n_0
    );
rx_err_i_2: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => rmii_rxer_r,
      I1 => rmii_rxer_rr,
      O => \rx_err0__0\
    );
rx_err_i_3: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFF20000"
    )
        port map (
      I0 => p_1_in(1),
      I1 => p_1_in(0),
      I2 => rmii_rxer_r,
      I3 => rmii_rxer_rr,
      I4 => rmii_crsdv_r,
      O => rx_err_i_3_n_0
    );
rx_err_r_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => action,
      CLR => rstn,
      D => rx_err_reg_n_0,
      Q => rx_err_r
    );
rx_err_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => Clk,
      CE => action,
      CLR => rstn,
      D => rx_err_i_1_n_0,
      Q => rx_err_reg_n_0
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
