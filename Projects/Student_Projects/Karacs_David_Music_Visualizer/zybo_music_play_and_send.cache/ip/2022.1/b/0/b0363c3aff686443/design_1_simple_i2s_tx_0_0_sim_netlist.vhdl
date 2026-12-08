-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2022.1 (win64) Build 3526262 Mon Apr 18 15:48:16 MDT 2022
-- Date        : Thu Dec  3 09:03:38 2026
-- Host        : DESKTOP-L4444N9 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ design_1_simple_i2s_tx_0_0_sim_netlist.vhdl
-- Design      : design_1_simple_i2s_tx_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z010clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_simple_i2s_tx is
  port (
    bclk : out STD_LOGIC;
    s_axis_tready : out STD_LOGIC;
    sdata : out STD_LOGIC;
    lrclk : out STD_LOGIC;
    mclk : in STD_LOGIC;
    aclk : in STD_LOGIC;
    s_axis_tdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axis_tvalid : in STD_LOGIC;
    aresetn : in STD_LOGIC
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_simple_i2s_tx;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_simple_i2s_tx is
  signal \bit_cnt[6]_i_2_n_0\ : STD_LOGIC;
  signal \bit_cnt[7]_i_2_n_0\ : STD_LOGIC;
  signal \bit_cnt[7]_i_3_n_0\ : STD_LOGIC;
  signal bit_cnt_reg : STD_LOGIC_VECTOR ( 6 downto 0 );
  signal \bit_cnt_reg__0\ : STD_LOGIC_VECTOR ( 7 downto 1 );
  signal holding_reg : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \^lrclk\ : STD_LOGIC;
  signal lrclk_i_1_n_0 : STD_LOGIC;
  signal p_0_in : STD_LOGIC;
  signal \p_0_in__0\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal p_1_in : STD_LOGIC;
  signal rd_sync_aclk : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal rd_toggle_mclk : STD_LOGIC;
  signal rd_toggle_mclk_i_1_n_0 : STD_LOGIC;
  signal \^sdata\ : STD_LOGIC;
  signal sdata_i_10_n_0 : STD_LOGIC;
  signal sdata_i_11_n_0 : STD_LOGIC;
  signal sdata_i_12_n_0 : STD_LOGIC;
  signal sdata_i_13_n_0 : STD_LOGIC;
  signal sdata_i_14_n_0 : STD_LOGIC;
  signal sdata_i_15_n_0 : STD_LOGIC;
  signal sdata_i_16_n_0 : STD_LOGIC;
  signal sdata_i_17_n_0 : STD_LOGIC;
  signal sdata_i_1_n_0 : STD_LOGIC;
  signal sdata_i_2_n_0 : STD_LOGIC;
  signal sdata_i_3_n_0 : STD_LOGIC;
  signal sdata_i_4_n_0 : STD_LOGIC;
  signal sdata_i_7_n_0 : STD_LOGIC;
  signal sdata_reg_i_5_n_0 : STD_LOGIC;
  signal sdata_reg_i_6_n_0 : STD_LOGIC;
  signal sdata_reg_i_8_n_0 : STD_LOGIC;
  signal sdata_reg_i_9_n_0 : STD_LOGIC;
  signal shift_sample : STD_LOGIC;
  signal shift_sample0 : STD_LOGIC;
  signal \shift_sample[31]_i_3_n_0\ : STD_LOGIC;
  signal \shift_sample_reg_n_0_[0]\ : STD_LOGIC;
  signal \shift_sample_reg_n_0_[10]\ : STD_LOGIC;
  signal \shift_sample_reg_n_0_[11]\ : STD_LOGIC;
  signal \shift_sample_reg_n_0_[12]\ : STD_LOGIC;
  signal \shift_sample_reg_n_0_[13]\ : STD_LOGIC;
  signal \shift_sample_reg_n_0_[14]\ : STD_LOGIC;
  signal \shift_sample_reg_n_0_[15]\ : STD_LOGIC;
  signal \shift_sample_reg_n_0_[16]\ : STD_LOGIC;
  signal \shift_sample_reg_n_0_[17]\ : STD_LOGIC;
  signal \shift_sample_reg_n_0_[18]\ : STD_LOGIC;
  signal \shift_sample_reg_n_0_[19]\ : STD_LOGIC;
  signal \shift_sample_reg_n_0_[1]\ : STD_LOGIC;
  signal \shift_sample_reg_n_0_[20]\ : STD_LOGIC;
  signal \shift_sample_reg_n_0_[21]\ : STD_LOGIC;
  signal \shift_sample_reg_n_0_[22]\ : STD_LOGIC;
  signal \shift_sample_reg_n_0_[23]\ : STD_LOGIC;
  signal \shift_sample_reg_n_0_[24]\ : STD_LOGIC;
  signal \shift_sample_reg_n_0_[25]\ : STD_LOGIC;
  signal \shift_sample_reg_n_0_[26]\ : STD_LOGIC;
  signal \shift_sample_reg_n_0_[27]\ : STD_LOGIC;
  signal \shift_sample_reg_n_0_[28]\ : STD_LOGIC;
  signal \shift_sample_reg_n_0_[29]\ : STD_LOGIC;
  signal \shift_sample_reg_n_0_[2]\ : STD_LOGIC;
  signal \shift_sample_reg_n_0_[30]\ : STD_LOGIC;
  signal \shift_sample_reg_n_0_[31]\ : STD_LOGIC;
  signal \shift_sample_reg_n_0_[3]\ : STD_LOGIC;
  signal \shift_sample_reg_n_0_[4]\ : STD_LOGIC;
  signal \shift_sample_reg_n_0_[5]\ : STD_LOGIC;
  signal \shift_sample_reg_n_0_[6]\ : STD_LOGIC;
  signal \shift_sample_reg_n_0_[7]\ : STD_LOGIC;
  signal \shift_sample_reg_n_0_[8]\ : STD_LOGIC;
  signal \shift_sample_reg_n_0_[9]\ : STD_LOGIC;
  signal \wr_sync_mclk_reg[1]_srl2_n_0\ : STD_LOGIC;
  signal wr_toggle_aclk : STD_LOGIC;
  signal wr_toggle_aclk0 : STD_LOGIC;
  signal wr_toggle_aclk_i_1_n_0 : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \bit_cnt[1]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \bit_cnt[2]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \bit_cnt[3]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \bit_cnt[4]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \bit_cnt[6]_i_2\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of lrclk_i_1 : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of s_axis_tready_INST_0 : label is "soft_lutpair2";
  attribute srl_bus_name : string;
  attribute srl_bus_name of \wr_sync_mclk_reg[1]_srl2\ : label is "\inst/wr_sync_mclk_reg ";
  attribute srl_name : string;
  attribute srl_name of \wr_sync_mclk_reg[1]_srl2\ : label is "\inst/wr_sync_mclk_reg[1]_srl2 ";
  attribute SOFT_HLUTNM of wr_toggle_aclk_i_3 : label is "soft_lutpair2";
begin
  lrclk <= \^lrclk\;
  sdata <= \^sdata\;
bclk_reg: unisim.vcomponents.FDRE
     port map (
      C => mclk,
      CE => '1',
      D => \bit_cnt_reg__0\(1),
      Q => bclk,
      R => '0'
    );
\bit_cnt[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => bit_cnt_reg(0),
      O => \p_0_in__0\(0)
    );
\bit_cnt[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \bit_cnt_reg__0\(1),
      I1 => bit_cnt_reg(0),
      O => \p_0_in__0\(1)
    );
\bit_cnt[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"6A"
    )
        port map (
      I0 => bit_cnt_reg(2),
      I1 => \bit_cnt_reg__0\(1),
      I2 => bit_cnt_reg(0),
      O => \p_0_in__0\(2)
    );
\bit_cnt[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6AAA"
    )
        port map (
      I0 => bit_cnt_reg(3),
      I1 => \bit_cnt_reg__0\(1),
      I2 => bit_cnt_reg(0),
      I3 => bit_cnt_reg(2),
      O => \p_0_in__0\(3)
    );
\bit_cnt[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"6AAAAAAA"
    )
        port map (
      I0 => bit_cnt_reg(4),
      I1 => bit_cnt_reg(2),
      I2 => bit_cnt_reg(0),
      I3 => \bit_cnt_reg__0\(1),
      I4 => bit_cnt_reg(3),
      O => \p_0_in__0\(4)
    );
\bit_cnt[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6AAAAAAAAAAAAAAA"
    )
        port map (
      I0 => bit_cnt_reg(5),
      I1 => bit_cnt_reg(3),
      I2 => \bit_cnt_reg__0\(1),
      I3 => bit_cnt_reg(0),
      I4 => bit_cnt_reg(2),
      I5 => bit_cnt_reg(4),
      O => \p_0_in__0\(5)
    );
\bit_cnt[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6AAAAAAAAAAAAAAA"
    )
        port map (
      I0 => bit_cnt_reg(6),
      I1 => bit_cnt_reg(4),
      I2 => bit_cnt_reg(2),
      I3 => \bit_cnt[6]_i_2_n_0\,
      I4 => bit_cnt_reg(3),
      I5 => bit_cnt_reg(5),
      O => \p_0_in__0\(6)
    );
\bit_cnt[6]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => bit_cnt_reg(0),
      I1 => \bit_cnt_reg__0\(1),
      O => \bit_cnt[6]_i_2_n_0\
    );
\bit_cnt[7]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B8CC"
    )
        port map (
      I0 => \bit_cnt[7]_i_2_n_0\,
      I1 => \bit_cnt_reg__0\(7),
      I2 => \bit_cnt[7]_i_3_n_0\,
      I3 => bit_cnt_reg(6),
      O => \p_0_in__0\(7)
    );
\bit_cnt[7]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFFFFFFFFFF"
    )
        port map (
      I0 => bit_cnt_reg(4),
      I1 => bit_cnt_reg(2),
      I2 => \bit_cnt_reg__0\(1),
      I3 => bit_cnt_reg(0),
      I4 => bit_cnt_reg(3),
      I5 => bit_cnt_reg(5),
      O => \bit_cnt[7]_i_2_n_0\
    );
\bit_cnt[7]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => bit_cnt_reg(4),
      I1 => bit_cnt_reg(2),
      I2 => bit_cnt_reg(0),
      I3 => \bit_cnt_reg__0\(1),
      I4 => bit_cnt_reg(3),
      I5 => bit_cnt_reg(5),
      O => \bit_cnt[7]_i_3_n_0\
    );
\bit_cnt_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => '1',
      D => \p_0_in__0\(0),
      Q => bit_cnt_reg(0),
      R => '0'
    );
\bit_cnt_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => '1',
      D => \p_0_in__0\(1),
      Q => \bit_cnt_reg__0\(1),
      R => '0'
    );
\bit_cnt_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => '1',
      D => \p_0_in__0\(2),
      Q => bit_cnt_reg(2),
      R => '0'
    );
\bit_cnt_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => '1',
      D => \p_0_in__0\(3),
      Q => bit_cnt_reg(3),
      R => '0'
    );
\bit_cnt_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => '1',
      D => \p_0_in__0\(4),
      Q => bit_cnt_reg(4),
      R => '0'
    );
\bit_cnt_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => '1',
      D => \p_0_in__0\(5),
      Q => bit_cnt_reg(5),
      R => '0'
    );
\bit_cnt_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => '1',
      D => \p_0_in__0\(6),
      Q => bit_cnt_reg(6),
      R => '0'
    );
\bit_cnt_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => '1',
      D => \p_0_in__0\(7),
      Q => \bit_cnt_reg__0\(7),
      R => '0'
    );
\holding_reg_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => wr_toggle_aclk0,
      D => s_axis_tdata(0),
      Q => holding_reg(0),
      R => wr_toggle_aclk_i_1_n_0
    );
\holding_reg_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => wr_toggle_aclk0,
      D => s_axis_tdata(10),
      Q => holding_reg(10),
      R => wr_toggle_aclk_i_1_n_0
    );
\holding_reg_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => wr_toggle_aclk0,
      D => s_axis_tdata(11),
      Q => holding_reg(11),
      R => wr_toggle_aclk_i_1_n_0
    );
\holding_reg_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => wr_toggle_aclk0,
      D => s_axis_tdata(12),
      Q => holding_reg(12),
      R => wr_toggle_aclk_i_1_n_0
    );
\holding_reg_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => wr_toggle_aclk0,
      D => s_axis_tdata(13),
      Q => holding_reg(13),
      R => wr_toggle_aclk_i_1_n_0
    );
\holding_reg_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => wr_toggle_aclk0,
      D => s_axis_tdata(14),
      Q => holding_reg(14),
      R => wr_toggle_aclk_i_1_n_0
    );
\holding_reg_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => wr_toggle_aclk0,
      D => s_axis_tdata(15),
      Q => holding_reg(15),
      R => wr_toggle_aclk_i_1_n_0
    );
\holding_reg_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => wr_toggle_aclk0,
      D => s_axis_tdata(16),
      Q => holding_reg(16),
      R => wr_toggle_aclk_i_1_n_0
    );
\holding_reg_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => wr_toggle_aclk0,
      D => s_axis_tdata(17),
      Q => holding_reg(17),
      R => wr_toggle_aclk_i_1_n_0
    );
\holding_reg_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => wr_toggle_aclk0,
      D => s_axis_tdata(18),
      Q => holding_reg(18),
      R => wr_toggle_aclk_i_1_n_0
    );
\holding_reg_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => wr_toggle_aclk0,
      D => s_axis_tdata(19),
      Q => holding_reg(19),
      R => wr_toggle_aclk_i_1_n_0
    );
\holding_reg_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => wr_toggle_aclk0,
      D => s_axis_tdata(1),
      Q => holding_reg(1),
      R => wr_toggle_aclk_i_1_n_0
    );
\holding_reg_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => wr_toggle_aclk0,
      D => s_axis_tdata(20),
      Q => holding_reg(20),
      R => wr_toggle_aclk_i_1_n_0
    );
\holding_reg_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => wr_toggle_aclk0,
      D => s_axis_tdata(21),
      Q => holding_reg(21),
      R => wr_toggle_aclk_i_1_n_0
    );
\holding_reg_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => wr_toggle_aclk0,
      D => s_axis_tdata(22),
      Q => holding_reg(22),
      R => wr_toggle_aclk_i_1_n_0
    );
\holding_reg_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => wr_toggle_aclk0,
      D => s_axis_tdata(23),
      Q => holding_reg(23),
      R => wr_toggle_aclk_i_1_n_0
    );
\holding_reg_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => wr_toggle_aclk0,
      D => s_axis_tdata(24),
      Q => holding_reg(24),
      R => wr_toggle_aclk_i_1_n_0
    );
\holding_reg_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => wr_toggle_aclk0,
      D => s_axis_tdata(25),
      Q => holding_reg(25),
      R => wr_toggle_aclk_i_1_n_0
    );
\holding_reg_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => wr_toggle_aclk0,
      D => s_axis_tdata(26),
      Q => holding_reg(26),
      R => wr_toggle_aclk_i_1_n_0
    );
\holding_reg_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => wr_toggle_aclk0,
      D => s_axis_tdata(27),
      Q => holding_reg(27),
      R => wr_toggle_aclk_i_1_n_0
    );
\holding_reg_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => wr_toggle_aclk0,
      D => s_axis_tdata(28),
      Q => holding_reg(28),
      R => wr_toggle_aclk_i_1_n_0
    );
\holding_reg_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => wr_toggle_aclk0,
      D => s_axis_tdata(29),
      Q => holding_reg(29),
      R => wr_toggle_aclk_i_1_n_0
    );
\holding_reg_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => wr_toggle_aclk0,
      D => s_axis_tdata(2),
      Q => holding_reg(2),
      R => wr_toggle_aclk_i_1_n_0
    );
\holding_reg_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => wr_toggle_aclk0,
      D => s_axis_tdata(30),
      Q => holding_reg(30),
      R => wr_toggle_aclk_i_1_n_0
    );
\holding_reg_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => wr_toggle_aclk0,
      D => s_axis_tdata(31),
      Q => holding_reg(31),
      R => wr_toggle_aclk_i_1_n_0
    );
\holding_reg_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => wr_toggle_aclk0,
      D => s_axis_tdata(3),
      Q => holding_reg(3),
      R => wr_toggle_aclk_i_1_n_0
    );
\holding_reg_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => wr_toggle_aclk0,
      D => s_axis_tdata(4),
      Q => holding_reg(4),
      R => wr_toggle_aclk_i_1_n_0
    );
\holding_reg_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => wr_toggle_aclk0,
      D => s_axis_tdata(5),
      Q => holding_reg(5),
      R => wr_toggle_aclk_i_1_n_0
    );
\holding_reg_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => wr_toggle_aclk0,
      D => s_axis_tdata(6),
      Q => holding_reg(6),
      R => wr_toggle_aclk_i_1_n_0
    );
\holding_reg_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => wr_toggle_aclk0,
      D => s_axis_tdata(7),
      Q => holding_reg(7),
      R => wr_toggle_aclk_i_1_n_0
    );
\holding_reg_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => wr_toggle_aclk0,
      D => s_axis_tdata(8),
      Q => holding_reg(8),
      R => wr_toggle_aclk_i_1_n_0
    );
\holding_reg_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => wr_toggle_aclk0,
      D => s_axis_tdata(9),
      Q => holding_reg(9),
      R => wr_toggle_aclk_i_1_n_0
    );
lrclk_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE02"
    )
        port map (
      I0 => \bit_cnt_reg__0\(7),
      I1 => bit_cnt_reg(0),
      I2 => \bit_cnt_reg__0\(1),
      I3 => \^lrclk\,
      O => lrclk_i_1_n_0
    );
lrclk_reg: unisim.vcomponents.FDRE
     port map (
      C => mclk,
      CE => '1',
      D => lrclk_i_1_n_0,
      Q => \^lrclk\,
      R => '0'
    );
\rd_sync_aclk_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => rd_toggle_mclk,
      Q => rd_sync_aclk(0),
      R => wr_toggle_aclk_i_1_n_0
    );
\rd_sync_aclk_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => rd_sync_aclk(0),
      Q => rd_sync_aclk(1),
      R => wr_toggle_aclk_i_1_n_0
    );
\rd_sync_aclk_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => rd_sync_aclk(1),
      Q => rd_sync_aclk(2),
      R => wr_toggle_aclk_i_1_n_0
    );
rd_toggle_mclk_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFB0400"
    )
        port map (
      I0 => bit_cnt_reg(6),
      I1 => \shift_sample[31]_i_3_n_0\,
      I2 => \bit_cnt_reg__0\(7),
      I3 => p_0_in,
      I4 => rd_toggle_mclk,
      O => rd_toggle_mclk_i_1_n_0
    );
rd_toggle_mclk_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => '1',
      D => rd_toggle_mclk_i_1_n_0,
      Q => rd_toggle_mclk,
      R => '0'
    );
s_axis_tready_INST_0: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => rd_sync_aclk(2),
      I1 => wr_toggle_aclk,
      O => s_axis_tready
    );
sdata_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFB8000000B8"
    )
        port map (
      I0 => sdata_i_2_n_0,
      I1 => \bit_cnt_reg__0\(7),
      I2 => sdata_i_3_n_0,
      I3 => bit_cnt_reg(0),
      I4 => \bit_cnt_reg__0\(1),
      I5 => \^sdata\,
      O => sdata_i_1_n_0
    );
sdata_i_10: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \shift_sample_reg_n_0_[21]\,
      I1 => \shift_sample_reg_n_0_[22]\,
      I2 => bit_cnt_reg(3),
      I3 => \shift_sample_reg_n_0_[23]\,
      I4 => bit_cnt_reg(2),
      I5 => \shift_sample_reg_n_0_[24]\,
      O => sdata_i_10_n_0
    );
sdata_i_11: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \shift_sample_reg_n_0_[17]\,
      I1 => \shift_sample_reg_n_0_[18]\,
      I2 => bit_cnt_reg(3),
      I3 => \shift_sample_reg_n_0_[19]\,
      I4 => bit_cnt_reg(2),
      I5 => \shift_sample_reg_n_0_[20]\,
      O => sdata_i_11_n_0
    );
sdata_i_12: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AFA0C0C0"
    )
        port map (
      I0 => \shift_sample_reg_n_0_[29]\,
      I1 => \shift_sample_reg_n_0_[30]\,
      I2 => bit_cnt_reg(3),
      I3 => \shift_sample_reg_n_0_[31]\,
      I4 => bit_cnt_reg(2),
      O => sdata_i_12_n_0
    );
sdata_i_13: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \shift_sample_reg_n_0_[25]\,
      I1 => \shift_sample_reg_n_0_[26]\,
      I2 => bit_cnt_reg(3),
      I3 => \shift_sample_reg_n_0_[27]\,
      I4 => bit_cnt_reg(2),
      I5 => \shift_sample_reg_n_0_[28]\,
      O => sdata_i_13_n_0
    );
sdata_i_14: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \shift_sample_reg_n_0_[5]\,
      I1 => \shift_sample_reg_n_0_[6]\,
      I2 => bit_cnt_reg(3),
      I3 => \shift_sample_reg_n_0_[7]\,
      I4 => bit_cnt_reg(2),
      I5 => \shift_sample_reg_n_0_[8]\,
      O => sdata_i_14_n_0
    );
sdata_i_15: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \shift_sample_reg_n_0_[1]\,
      I1 => \shift_sample_reg_n_0_[2]\,
      I2 => bit_cnt_reg(3),
      I3 => \shift_sample_reg_n_0_[3]\,
      I4 => bit_cnt_reg(2),
      I5 => \shift_sample_reg_n_0_[4]\,
      O => sdata_i_15_n_0
    );
sdata_i_16: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AFA0C0C0"
    )
        port map (
      I0 => \shift_sample_reg_n_0_[13]\,
      I1 => \shift_sample_reg_n_0_[14]\,
      I2 => bit_cnt_reg(3),
      I3 => \shift_sample_reg_n_0_[15]\,
      I4 => bit_cnt_reg(2),
      O => sdata_i_16_n_0
    );
sdata_i_17: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \shift_sample_reg_n_0_[9]\,
      I1 => \shift_sample_reg_n_0_[10]\,
      I2 => bit_cnt_reg(3),
      I3 => \shift_sample_reg_n_0_[11]\,
      I4 => bit_cnt_reg(2),
      I5 => \shift_sample_reg_n_0_[12]\,
      O => sdata_i_17_n_0
    );
sdata_i_2: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8BBB888"
    )
        port map (
      I0 => sdata_i_4_n_0,
      I1 => bit_cnt_reg(6),
      I2 => sdata_reg_i_5_n_0,
      I3 => bit_cnt_reg(5),
      I4 => sdata_reg_i_6_n_0,
      O => sdata_i_2_n_0
    );
sdata_i_3: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8BBB888"
    )
        port map (
      I0 => sdata_i_7_n_0,
      I1 => bit_cnt_reg(6),
      I2 => sdata_reg_i_8_n_0,
      I3 => bit_cnt_reg(5),
      I4 => sdata_reg_i_9_n_0,
      O => sdata_i_3_n_0
    );
sdata_i_4: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000010"
    )
        port map (
      I0 => bit_cnt_reg(4),
      I1 => bit_cnt_reg(2),
      I2 => \shift_sample_reg_n_0_[16]\,
      I3 => bit_cnt_reg(3),
      I4 => bit_cnt_reg(5),
      O => sdata_i_4_n_0
    );
sdata_i_7: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000010"
    )
        port map (
      I0 => bit_cnt_reg(4),
      I1 => bit_cnt_reg(2),
      I2 => \shift_sample_reg_n_0_[0]\,
      I3 => bit_cnt_reg(3),
      I4 => bit_cnt_reg(5),
      O => sdata_i_7_n_0
    );
sdata_reg: unisim.vcomponents.FDRE
     port map (
      C => mclk,
      CE => '1',
      D => sdata_i_1_n_0,
      Q => \^sdata\,
      R => '0'
    );
sdata_reg_i_5: unisim.vcomponents.MUXF7
     port map (
      I0 => sdata_i_10_n_0,
      I1 => sdata_i_11_n_0,
      O => sdata_reg_i_5_n_0,
      S => bit_cnt_reg(4)
    );
sdata_reg_i_6: unisim.vcomponents.MUXF7
     port map (
      I0 => sdata_i_12_n_0,
      I1 => sdata_i_13_n_0,
      O => sdata_reg_i_6_n_0,
      S => bit_cnt_reg(4)
    );
sdata_reg_i_8: unisim.vcomponents.MUXF7
     port map (
      I0 => sdata_i_14_n_0,
      I1 => sdata_i_15_n_0,
      O => sdata_reg_i_8_n_0,
      S => bit_cnt_reg(4)
    );
sdata_reg_i_9: unisim.vcomponents.MUXF7
     port map (
      I0 => sdata_i_16_n_0,
      I1 => sdata_i_17_n_0,
      O => sdata_reg_i_9_n_0,
      S => bit_cnt_reg(4)
    );
\shift_sample[31]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"04000004"
    )
        port map (
      I0 => bit_cnt_reg(6),
      I1 => \shift_sample[31]_i_3_n_0\,
      I2 => \bit_cnt_reg__0\(7),
      I3 => p_0_in,
      I4 => rd_toggle_mclk,
      O => shift_sample
    );
\shift_sample[31]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"04"
    )
        port map (
      I0 => bit_cnt_reg(6),
      I1 => \shift_sample[31]_i_3_n_0\,
      I2 => \bit_cnt_reg__0\(7),
      O => shift_sample0
    );
\shift_sample[31]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000001"
    )
        port map (
      I0 => bit_cnt_reg(4),
      I1 => bit_cnt_reg(2),
      I2 => bit_cnt_reg(0),
      I3 => \bit_cnt_reg__0\(1),
      I4 => bit_cnt_reg(3),
      I5 => bit_cnt_reg(5),
      O => \shift_sample[31]_i_3_n_0\
    );
\shift_sample_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => shift_sample0,
      D => holding_reg(0),
      Q => \shift_sample_reg_n_0_[0]\,
      R => shift_sample
    );
\shift_sample_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => shift_sample0,
      D => holding_reg(10),
      Q => \shift_sample_reg_n_0_[10]\,
      R => shift_sample
    );
\shift_sample_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => shift_sample0,
      D => holding_reg(11),
      Q => \shift_sample_reg_n_0_[11]\,
      R => shift_sample
    );
\shift_sample_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => shift_sample0,
      D => holding_reg(12),
      Q => \shift_sample_reg_n_0_[12]\,
      R => shift_sample
    );
\shift_sample_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => shift_sample0,
      D => holding_reg(13),
      Q => \shift_sample_reg_n_0_[13]\,
      R => shift_sample
    );
\shift_sample_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => shift_sample0,
      D => holding_reg(14),
      Q => \shift_sample_reg_n_0_[14]\,
      R => shift_sample
    );
\shift_sample_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => shift_sample0,
      D => holding_reg(15),
      Q => \shift_sample_reg_n_0_[15]\,
      R => shift_sample
    );
\shift_sample_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => shift_sample0,
      D => holding_reg(16),
      Q => \shift_sample_reg_n_0_[16]\,
      R => shift_sample
    );
\shift_sample_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => shift_sample0,
      D => holding_reg(17),
      Q => \shift_sample_reg_n_0_[17]\,
      R => shift_sample
    );
\shift_sample_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => shift_sample0,
      D => holding_reg(18),
      Q => \shift_sample_reg_n_0_[18]\,
      R => shift_sample
    );
\shift_sample_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => shift_sample0,
      D => holding_reg(19),
      Q => \shift_sample_reg_n_0_[19]\,
      R => shift_sample
    );
\shift_sample_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => shift_sample0,
      D => holding_reg(1),
      Q => \shift_sample_reg_n_0_[1]\,
      R => shift_sample
    );
\shift_sample_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => shift_sample0,
      D => holding_reg(20),
      Q => \shift_sample_reg_n_0_[20]\,
      R => shift_sample
    );
\shift_sample_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => shift_sample0,
      D => holding_reg(21),
      Q => \shift_sample_reg_n_0_[21]\,
      R => shift_sample
    );
\shift_sample_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => shift_sample0,
      D => holding_reg(22),
      Q => \shift_sample_reg_n_0_[22]\,
      R => shift_sample
    );
\shift_sample_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => shift_sample0,
      D => holding_reg(23),
      Q => \shift_sample_reg_n_0_[23]\,
      R => shift_sample
    );
\shift_sample_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => shift_sample0,
      D => holding_reg(24),
      Q => \shift_sample_reg_n_0_[24]\,
      R => shift_sample
    );
\shift_sample_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => shift_sample0,
      D => holding_reg(25),
      Q => \shift_sample_reg_n_0_[25]\,
      R => shift_sample
    );
\shift_sample_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => shift_sample0,
      D => holding_reg(26),
      Q => \shift_sample_reg_n_0_[26]\,
      R => shift_sample
    );
\shift_sample_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => shift_sample0,
      D => holding_reg(27),
      Q => \shift_sample_reg_n_0_[27]\,
      R => shift_sample
    );
\shift_sample_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => shift_sample0,
      D => holding_reg(28),
      Q => \shift_sample_reg_n_0_[28]\,
      R => shift_sample
    );
\shift_sample_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => shift_sample0,
      D => holding_reg(29),
      Q => \shift_sample_reg_n_0_[29]\,
      R => shift_sample
    );
\shift_sample_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => shift_sample0,
      D => holding_reg(2),
      Q => \shift_sample_reg_n_0_[2]\,
      R => shift_sample
    );
\shift_sample_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => shift_sample0,
      D => holding_reg(30),
      Q => \shift_sample_reg_n_0_[30]\,
      R => shift_sample
    );
\shift_sample_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => shift_sample0,
      D => holding_reg(31),
      Q => \shift_sample_reg_n_0_[31]\,
      R => shift_sample
    );
\shift_sample_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => shift_sample0,
      D => holding_reg(3),
      Q => \shift_sample_reg_n_0_[3]\,
      R => shift_sample
    );
\shift_sample_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => shift_sample0,
      D => holding_reg(4),
      Q => \shift_sample_reg_n_0_[4]\,
      R => shift_sample
    );
\shift_sample_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => shift_sample0,
      D => holding_reg(5),
      Q => \shift_sample_reg_n_0_[5]\,
      R => shift_sample
    );
\shift_sample_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => shift_sample0,
      D => holding_reg(6),
      Q => \shift_sample_reg_n_0_[6]\,
      R => shift_sample
    );
\shift_sample_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => shift_sample0,
      D => holding_reg(7),
      Q => \shift_sample_reg_n_0_[7]\,
      R => shift_sample
    );
\shift_sample_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => shift_sample0,
      D => holding_reg(8),
      Q => \shift_sample_reg_n_0_[8]\,
      R => shift_sample
    );
\shift_sample_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => shift_sample0,
      D => holding_reg(9),
      Q => \shift_sample_reg_n_0_[9]\,
      R => shift_sample
    );
\wr_sync_mclk_reg[1]_srl2\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '1',
      A1 => '0',
      A2 => '0',
      A3 => '0',
      CE => '1',
      CLK => mclk,
      D => wr_toggle_aclk,
      Q => \wr_sync_mclk_reg[1]_srl2_n_0\
    );
\wr_sync_mclk_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => '1',
      D => \wr_sync_mclk_reg[1]_srl2_n_0\,
      Q => p_0_in,
      R => '0'
    );
wr_toggle_aclk_i_1: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => aresetn,
      O => wr_toggle_aclk_i_1_n_0
    );
wr_toggle_aclk_i_2: unisim.vcomponents.LUT3
    generic map(
      INIT => X"82"
    )
        port map (
      I0 => s_axis_tvalid,
      I1 => wr_toggle_aclk,
      I2 => rd_sync_aclk(2),
      O => wr_toggle_aclk0
    );
wr_toggle_aclk_i_3: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => wr_toggle_aclk,
      O => p_1_in
    );
wr_toggle_aclk_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => wr_toggle_aclk0,
      D => p_1_in,
      Q => wr_toggle_aclk,
      R => wr_toggle_aclk_i_1_n_0
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  port (
    aclk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    mclk : in STD_LOGIC;
    s_axis_tdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axis_tvalid : in STD_LOGIC;
    s_axis_tready : out STD_LOGIC;
    s_axis_tlast : in STD_LOGIC;
    bclk : out STD_LOGIC;
    lrclk : out STD_LOGIC;
    sdata : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "design_1_simple_i2s_tx_0_0,simple_i2s_tx,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "simple_i2s_tx,Vivado 2022.1";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of aclk : signal is "xilinx.com:signal:clock:1.0 aclk CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of aclk : signal is "XIL_INTERFACENAME aclk, ASSOCIATED_BUSIF s_axis, ASSOCIATED_RESET aresetn, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of aresetn : signal is "xilinx.com:signal:reset:1.0 aresetn RST";
  attribute X_INTERFACE_PARAMETER of aresetn : signal is "XIL_INTERFACENAME aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s_axis_tlast : signal is "xilinx.com:interface:axis:1.0 s_axis TLAST";
  attribute X_INTERFACE_PARAMETER of s_axis_tlast : signal is "XIL_INTERFACENAME s_axis, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 1, FREQ_HZ 100000000, PHASE 0.0, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s_axis_tready : signal is "xilinx.com:interface:axis:1.0 s_axis TREADY";
  attribute X_INTERFACE_INFO of s_axis_tvalid : signal is "xilinx.com:interface:axis:1.0 s_axis TVALID";
  attribute X_INTERFACE_INFO of s_axis_tdata : signal is "xilinx.com:interface:axis:1.0 s_axis TDATA";
begin
inst: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_simple_i2s_tx
     port map (
      aclk => aclk,
      aresetn => aresetn,
      bclk => bclk,
      lrclk => lrclk,
      mclk => mclk,
      s_axis_tdata(31 downto 0) => s_axis_tdata(31 downto 0),
      s_axis_tready => s_axis_tready,
      s_axis_tvalid => s_axis_tvalid,
      sdata => sdata
    );
end STRUCTURE;
