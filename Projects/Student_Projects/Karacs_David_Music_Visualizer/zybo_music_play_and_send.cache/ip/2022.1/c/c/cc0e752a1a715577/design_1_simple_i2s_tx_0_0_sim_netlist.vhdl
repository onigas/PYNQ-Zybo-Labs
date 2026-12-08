-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2022.1 (win64) Build 3526262 Mon Apr 18 15:48:16 MDT 2022
-- Date        : Wed Dec  2 23:08:29 2026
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
    s_axis_tvalid : in STD_LOGIC;
    mclk : in STD_LOGIC;
    aclk : in STD_LOGIC;
    s_axis_tdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    aresetn : in STD_LOGIC
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_simple_i2s_tx;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_simple_i2s_tx is
  signal \bit_cnt[6]_i_2_n_0\ : STD_LOGIC;
  signal \bit_cnt[7]_i_2_n_0\ : STD_LOGIC;
  signal \bit_cnt[7]_i_3_n_0\ : STD_LOGIC;
  signal \bit_cnt_reg_n_0_[0]\ : STD_LOGIC;
  signal \bit_cnt_reg_n_0_[2]\ : STD_LOGIC;
  signal \bit_cnt_reg_n_0_[3]\ : STD_LOGIC;
  signal \bit_cnt_reg_n_0_[4]\ : STD_LOGIC;
  signal \bit_cnt_reg_n_0_[5]\ : STD_LOGIC;
  signal \bit_cnt_reg_n_0_[6]\ : STD_LOGIC;
  signal \bit_cnt_reg_n_0_[7]\ : STD_LOGIC;
  signal buf_valid_aclk : STD_LOGIC;
  signal buf_valid_aclk_i_1_n_0 : STD_LOGIC;
  signal latched_sample : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \^lrclk\ : STD_LOGIC;
  signal lrclk_i_1_n_0 : STD_LOGIC;
  signal p_0_in : STD_LOGIC;
  signal \p_0_in__0\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal p_1_in : STD_LOGIC;
  signal req_sync_aclk : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal \req_sync_aclk[2]_i_1_n_0\ : STD_LOGIC;
  signal sample_buf_aclk : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \sample_buf_aclk[31]_i_1_n_0\ : STD_LOGIC;
  signal sample_req_mclk : STD_LOGIC;
  signal sample_req_mclk_i_1_n_0 : STD_LOGIC;
  signal sample_req_mclk_i_3_n_0 : STD_LOGIC;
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
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \bit_cnt[1]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \bit_cnt[2]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \bit_cnt[3]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \bit_cnt[4]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \bit_cnt[6]_i_2\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of buf_valid_aclk_i_1 : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of lrclk_i_1 : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of s_axis_tready_INST_0 : label is "soft_lutpair1";
begin
  lrclk <= \^lrclk\;
  sdata <= \^sdata\;
bclk_reg: unisim.vcomponents.FDRE
     port map (
      C => mclk,
      CE => '1',
      D => p_0_in,
      Q => bclk,
      R => '0'
    );
\bit_cnt[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \bit_cnt_reg_n_0_[0]\,
      O => \p_0_in__0\(0)
    );
\bit_cnt[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => p_0_in,
      I1 => \bit_cnt_reg_n_0_[0]\,
      O => \p_0_in__0\(1)
    );
\bit_cnt[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"6A"
    )
        port map (
      I0 => \bit_cnt_reg_n_0_[2]\,
      I1 => p_0_in,
      I2 => \bit_cnt_reg_n_0_[0]\,
      O => \p_0_in__0\(2)
    );
\bit_cnt[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6AAA"
    )
        port map (
      I0 => \bit_cnt_reg_n_0_[3]\,
      I1 => p_0_in,
      I2 => \bit_cnt_reg_n_0_[0]\,
      I3 => \bit_cnt_reg_n_0_[2]\,
      O => \p_0_in__0\(3)
    );
\bit_cnt[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"6AAAAAAA"
    )
        port map (
      I0 => \bit_cnt_reg_n_0_[4]\,
      I1 => \bit_cnt_reg_n_0_[2]\,
      I2 => \bit_cnt_reg_n_0_[0]\,
      I3 => p_0_in,
      I4 => \bit_cnt_reg_n_0_[3]\,
      O => \p_0_in__0\(4)
    );
\bit_cnt[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6AAAAAAAAAAAAAAA"
    )
        port map (
      I0 => \bit_cnt_reg_n_0_[5]\,
      I1 => \bit_cnt_reg_n_0_[3]\,
      I2 => p_0_in,
      I3 => \bit_cnt_reg_n_0_[0]\,
      I4 => \bit_cnt_reg_n_0_[2]\,
      I5 => \bit_cnt_reg_n_0_[4]\,
      O => \p_0_in__0\(5)
    );
\bit_cnt[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6AAAAAAAAAAAAAAA"
    )
        port map (
      I0 => \bit_cnt_reg_n_0_[6]\,
      I1 => \bit_cnt_reg_n_0_[4]\,
      I2 => \bit_cnt_reg_n_0_[2]\,
      I3 => \bit_cnt[6]_i_2_n_0\,
      I4 => \bit_cnt_reg_n_0_[3]\,
      I5 => \bit_cnt_reg_n_0_[5]\,
      O => \p_0_in__0\(6)
    );
\bit_cnt[6]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \bit_cnt_reg_n_0_[0]\,
      I1 => p_0_in,
      O => \bit_cnt[6]_i_2_n_0\
    );
\bit_cnt[7]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B8CC"
    )
        port map (
      I0 => \bit_cnt[7]_i_2_n_0\,
      I1 => \bit_cnt_reg_n_0_[7]\,
      I2 => \bit_cnt[7]_i_3_n_0\,
      I3 => \bit_cnt_reg_n_0_[6]\,
      O => \p_0_in__0\(7)
    );
\bit_cnt[7]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFFFFFFFFFF"
    )
        port map (
      I0 => \bit_cnt_reg_n_0_[4]\,
      I1 => \bit_cnt_reg_n_0_[2]\,
      I2 => p_0_in,
      I3 => \bit_cnt_reg_n_0_[0]\,
      I4 => \bit_cnt_reg_n_0_[3]\,
      I5 => \bit_cnt_reg_n_0_[5]\,
      O => \bit_cnt[7]_i_2_n_0\
    );
\bit_cnt[7]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => \bit_cnt_reg_n_0_[4]\,
      I1 => \bit_cnt_reg_n_0_[2]\,
      I2 => \bit_cnt_reg_n_0_[0]\,
      I3 => p_0_in,
      I4 => \bit_cnt_reg_n_0_[3]\,
      I5 => \bit_cnt_reg_n_0_[5]\,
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
      Q => \bit_cnt_reg_n_0_[0]\,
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
      Q => p_0_in,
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
      Q => \bit_cnt_reg_n_0_[2]\,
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
      Q => \bit_cnt_reg_n_0_[3]\,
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
      Q => \bit_cnt_reg_n_0_[4]\,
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
      Q => \bit_cnt_reg_n_0_[5]\,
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
      Q => \bit_cnt_reg_n_0_[6]\,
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
      Q => \bit_cnt_reg_n_0_[7]\,
      R => '0'
    );
buf_valid_aclk_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"E44E"
    )
        port map (
      I0 => buf_valid_aclk,
      I1 => s_axis_tvalid,
      I2 => req_sync_aclk(2),
      I3 => req_sync_aclk(1),
      O => buf_valid_aclk_i_1_n_0
    );
buf_valid_aclk_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => buf_valid_aclk_i_1_n_0,
      Q => buf_valid_aclk,
      R => \req_sync_aclk[2]_i_1_n_0\
    );
\latched_sample_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => sample_req_mclk_i_1_n_0,
      D => sample_buf_aclk(0),
      Q => latched_sample(0),
      R => '0'
    );
\latched_sample_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => sample_req_mclk_i_1_n_0,
      D => sample_buf_aclk(10),
      Q => latched_sample(10),
      R => '0'
    );
\latched_sample_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => sample_req_mclk_i_1_n_0,
      D => sample_buf_aclk(11),
      Q => latched_sample(11),
      R => '0'
    );
\latched_sample_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => sample_req_mclk_i_1_n_0,
      D => sample_buf_aclk(12),
      Q => latched_sample(12),
      R => '0'
    );
\latched_sample_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => sample_req_mclk_i_1_n_0,
      D => sample_buf_aclk(13),
      Q => latched_sample(13),
      R => '0'
    );
\latched_sample_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => sample_req_mclk_i_1_n_0,
      D => sample_buf_aclk(14),
      Q => latched_sample(14),
      R => '0'
    );
\latched_sample_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => sample_req_mclk_i_1_n_0,
      D => sample_buf_aclk(15),
      Q => latched_sample(15),
      R => '0'
    );
\latched_sample_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => sample_req_mclk_i_1_n_0,
      D => sample_buf_aclk(16),
      Q => latched_sample(16),
      R => '0'
    );
\latched_sample_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => sample_req_mclk_i_1_n_0,
      D => sample_buf_aclk(17),
      Q => latched_sample(17),
      R => '0'
    );
\latched_sample_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => sample_req_mclk_i_1_n_0,
      D => sample_buf_aclk(18),
      Q => latched_sample(18),
      R => '0'
    );
\latched_sample_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => sample_req_mclk_i_1_n_0,
      D => sample_buf_aclk(19),
      Q => latched_sample(19),
      R => '0'
    );
\latched_sample_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => sample_req_mclk_i_1_n_0,
      D => sample_buf_aclk(1),
      Q => latched_sample(1),
      R => '0'
    );
\latched_sample_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => sample_req_mclk_i_1_n_0,
      D => sample_buf_aclk(20),
      Q => latched_sample(20),
      R => '0'
    );
\latched_sample_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => sample_req_mclk_i_1_n_0,
      D => sample_buf_aclk(21),
      Q => latched_sample(21),
      R => '0'
    );
\latched_sample_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => sample_req_mclk_i_1_n_0,
      D => sample_buf_aclk(22),
      Q => latched_sample(22),
      R => '0'
    );
\latched_sample_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => sample_req_mclk_i_1_n_0,
      D => sample_buf_aclk(23),
      Q => latched_sample(23),
      R => '0'
    );
\latched_sample_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => sample_req_mclk_i_1_n_0,
      D => sample_buf_aclk(24),
      Q => latched_sample(24),
      R => '0'
    );
\latched_sample_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => sample_req_mclk_i_1_n_0,
      D => sample_buf_aclk(25),
      Q => latched_sample(25),
      R => '0'
    );
\latched_sample_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => sample_req_mclk_i_1_n_0,
      D => sample_buf_aclk(26),
      Q => latched_sample(26),
      R => '0'
    );
\latched_sample_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => sample_req_mclk_i_1_n_0,
      D => sample_buf_aclk(27),
      Q => latched_sample(27),
      R => '0'
    );
\latched_sample_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => sample_req_mclk_i_1_n_0,
      D => sample_buf_aclk(28),
      Q => latched_sample(28),
      R => '0'
    );
\latched_sample_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => sample_req_mclk_i_1_n_0,
      D => sample_buf_aclk(29),
      Q => latched_sample(29),
      R => '0'
    );
\latched_sample_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => sample_req_mclk_i_1_n_0,
      D => sample_buf_aclk(2),
      Q => latched_sample(2),
      R => '0'
    );
\latched_sample_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => sample_req_mclk_i_1_n_0,
      D => sample_buf_aclk(30),
      Q => latched_sample(30),
      R => '0'
    );
\latched_sample_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => sample_req_mclk_i_1_n_0,
      D => sample_buf_aclk(31),
      Q => latched_sample(31),
      R => '0'
    );
\latched_sample_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => sample_req_mclk_i_1_n_0,
      D => sample_buf_aclk(3),
      Q => latched_sample(3),
      R => '0'
    );
\latched_sample_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => sample_req_mclk_i_1_n_0,
      D => sample_buf_aclk(4),
      Q => latched_sample(4),
      R => '0'
    );
\latched_sample_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => sample_req_mclk_i_1_n_0,
      D => sample_buf_aclk(5),
      Q => latched_sample(5),
      R => '0'
    );
\latched_sample_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => sample_req_mclk_i_1_n_0,
      D => sample_buf_aclk(6),
      Q => latched_sample(6),
      R => '0'
    );
\latched_sample_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => sample_req_mclk_i_1_n_0,
      D => sample_buf_aclk(7),
      Q => latched_sample(7),
      R => '0'
    );
\latched_sample_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => sample_req_mclk_i_1_n_0,
      D => sample_buf_aclk(8),
      Q => latched_sample(8),
      R => '0'
    );
\latched_sample_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => sample_req_mclk_i_1_n_0,
      D => sample_buf_aclk(9),
      Q => latched_sample(9),
      R => '0'
    );
lrclk_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE02"
    )
        port map (
      I0 => \bit_cnt_reg_n_0_[7]\,
      I1 => \bit_cnt_reg_n_0_[0]\,
      I2 => p_0_in,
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
\req_sync_aclk[2]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => aresetn,
      O => \req_sync_aclk[2]_i_1_n_0\
    );
\req_sync_aclk_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => sample_req_mclk,
      Q => req_sync_aclk(0),
      R => \req_sync_aclk[2]_i_1_n_0\
    );
\req_sync_aclk_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => req_sync_aclk(0),
      Q => req_sync_aclk(1),
      R => \req_sync_aclk[2]_i_1_n_0\
    );
\req_sync_aclk_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => '1',
      D => req_sync_aclk(1),
      Q => req_sync_aclk(2),
      R => \req_sync_aclk[2]_i_1_n_0\
    );
s_axis_tready_INST_0: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => buf_valid_aclk,
      O => s_axis_tready
    );
\sample_buf_aclk[31]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => s_axis_tvalid,
      I1 => buf_valid_aclk,
      O => \sample_buf_aclk[31]_i_1_n_0\
    );
\sample_buf_aclk_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => \sample_buf_aclk[31]_i_1_n_0\,
      D => s_axis_tdata(0),
      Q => sample_buf_aclk(0),
      R => \req_sync_aclk[2]_i_1_n_0\
    );
\sample_buf_aclk_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => \sample_buf_aclk[31]_i_1_n_0\,
      D => s_axis_tdata(10),
      Q => sample_buf_aclk(10),
      R => \req_sync_aclk[2]_i_1_n_0\
    );
\sample_buf_aclk_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => \sample_buf_aclk[31]_i_1_n_0\,
      D => s_axis_tdata(11),
      Q => sample_buf_aclk(11),
      R => \req_sync_aclk[2]_i_1_n_0\
    );
\sample_buf_aclk_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => \sample_buf_aclk[31]_i_1_n_0\,
      D => s_axis_tdata(12),
      Q => sample_buf_aclk(12),
      R => \req_sync_aclk[2]_i_1_n_0\
    );
\sample_buf_aclk_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => \sample_buf_aclk[31]_i_1_n_0\,
      D => s_axis_tdata(13),
      Q => sample_buf_aclk(13),
      R => \req_sync_aclk[2]_i_1_n_0\
    );
\sample_buf_aclk_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => \sample_buf_aclk[31]_i_1_n_0\,
      D => s_axis_tdata(14),
      Q => sample_buf_aclk(14),
      R => \req_sync_aclk[2]_i_1_n_0\
    );
\sample_buf_aclk_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => \sample_buf_aclk[31]_i_1_n_0\,
      D => s_axis_tdata(15),
      Q => sample_buf_aclk(15),
      R => \req_sync_aclk[2]_i_1_n_0\
    );
\sample_buf_aclk_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => \sample_buf_aclk[31]_i_1_n_0\,
      D => s_axis_tdata(16),
      Q => sample_buf_aclk(16),
      R => \req_sync_aclk[2]_i_1_n_0\
    );
\sample_buf_aclk_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => \sample_buf_aclk[31]_i_1_n_0\,
      D => s_axis_tdata(17),
      Q => sample_buf_aclk(17),
      R => \req_sync_aclk[2]_i_1_n_0\
    );
\sample_buf_aclk_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => \sample_buf_aclk[31]_i_1_n_0\,
      D => s_axis_tdata(18),
      Q => sample_buf_aclk(18),
      R => \req_sync_aclk[2]_i_1_n_0\
    );
\sample_buf_aclk_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => \sample_buf_aclk[31]_i_1_n_0\,
      D => s_axis_tdata(19),
      Q => sample_buf_aclk(19),
      R => \req_sync_aclk[2]_i_1_n_0\
    );
\sample_buf_aclk_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => \sample_buf_aclk[31]_i_1_n_0\,
      D => s_axis_tdata(1),
      Q => sample_buf_aclk(1),
      R => \req_sync_aclk[2]_i_1_n_0\
    );
\sample_buf_aclk_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => \sample_buf_aclk[31]_i_1_n_0\,
      D => s_axis_tdata(20),
      Q => sample_buf_aclk(20),
      R => \req_sync_aclk[2]_i_1_n_0\
    );
\sample_buf_aclk_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => \sample_buf_aclk[31]_i_1_n_0\,
      D => s_axis_tdata(21),
      Q => sample_buf_aclk(21),
      R => \req_sync_aclk[2]_i_1_n_0\
    );
\sample_buf_aclk_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => \sample_buf_aclk[31]_i_1_n_0\,
      D => s_axis_tdata(22),
      Q => sample_buf_aclk(22),
      R => \req_sync_aclk[2]_i_1_n_0\
    );
\sample_buf_aclk_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => \sample_buf_aclk[31]_i_1_n_0\,
      D => s_axis_tdata(23),
      Q => sample_buf_aclk(23),
      R => \req_sync_aclk[2]_i_1_n_0\
    );
\sample_buf_aclk_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => \sample_buf_aclk[31]_i_1_n_0\,
      D => s_axis_tdata(24),
      Q => sample_buf_aclk(24),
      R => \req_sync_aclk[2]_i_1_n_0\
    );
\sample_buf_aclk_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => \sample_buf_aclk[31]_i_1_n_0\,
      D => s_axis_tdata(25),
      Q => sample_buf_aclk(25),
      R => \req_sync_aclk[2]_i_1_n_0\
    );
\sample_buf_aclk_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => \sample_buf_aclk[31]_i_1_n_0\,
      D => s_axis_tdata(26),
      Q => sample_buf_aclk(26),
      R => \req_sync_aclk[2]_i_1_n_0\
    );
\sample_buf_aclk_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => \sample_buf_aclk[31]_i_1_n_0\,
      D => s_axis_tdata(27),
      Q => sample_buf_aclk(27),
      R => \req_sync_aclk[2]_i_1_n_0\
    );
\sample_buf_aclk_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => \sample_buf_aclk[31]_i_1_n_0\,
      D => s_axis_tdata(28),
      Q => sample_buf_aclk(28),
      R => \req_sync_aclk[2]_i_1_n_0\
    );
\sample_buf_aclk_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => \sample_buf_aclk[31]_i_1_n_0\,
      D => s_axis_tdata(29),
      Q => sample_buf_aclk(29),
      R => \req_sync_aclk[2]_i_1_n_0\
    );
\sample_buf_aclk_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => \sample_buf_aclk[31]_i_1_n_0\,
      D => s_axis_tdata(2),
      Q => sample_buf_aclk(2),
      R => \req_sync_aclk[2]_i_1_n_0\
    );
\sample_buf_aclk_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => \sample_buf_aclk[31]_i_1_n_0\,
      D => s_axis_tdata(30),
      Q => sample_buf_aclk(30),
      R => \req_sync_aclk[2]_i_1_n_0\
    );
\sample_buf_aclk_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => \sample_buf_aclk[31]_i_1_n_0\,
      D => s_axis_tdata(31),
      Q => sample_buf_aclk(31),
      R => \req_sync_aclk[2]_i_1_n_0\
    );
\sample_buf_aclk_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => \sample_buf_aclk[31]_i_1_n_0\,
      D => s_axis_tdata(3),
      Q => sample_buf_aclk(3),
      R => \req_sync_aclk[2]_i_1_n_0\
    );
\sample_buf_aclk_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => \sample_buf_aclk[31]_i_1_n_0\,
      D => s_axis_tdata(4),
      Q => sample_buf_aclk(4),
      R => \req_sync_aclk[2]_i_1_n_0\
    );
\sample_buf_aclk_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => \sample_buf_aclk[31]_i_1_n_0\,
      D => s_axis_tdata(5),
      Q => sample_buf_aclk(5),
      R => \req_sync_aclk[2]_i_1_n_0\
    );
\sample_buf_aclk_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => \sample_buf_aclk[31]_i_1_n_0\,
      D => s_axis_tdata(6),
      Q => sample_buf_aclk(6),
      R => \req_sync_aclk[2]_i_1_n_0\
    );
\sample_buf_aclk_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => \sample_buf_aclk[31]_i_1_n_0\,
      D => s_axis_tdata(7),
      Q => sample_buf_aclk(7),
      R => \req_sync_aclk[2]_i_1_n_0\
    );
\sample_buf_aclk_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => \sample_buf_aclk[31]_i_1_n_0\,
      D => s_axis_tdata(8),
      Q => sample_buf_aclk(8),
      R => \req_sync_aclk[2]_i_1_n_0\
    );
\sample_buf_aclk_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => \sample_buf_aclk[31]_i_1_n_0\,
      D => s_axis_tdata(9),
      Q => sample_buf_aclk(9),
      R => \req_sync_aclk[2]_i_1_n_0\
    );
sample_req_mclk_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"04"
    )
        port map (
      I0 => \bit_cnt_reg_n_0_[6]\,
      I1 => sample_req_mclk_i_3_n_0,
      I2 => \bit_cnt_reg_n_0_[7]\,
      O => sample_req_mclk_i_1_n_0
    );
sample_req_mclk_i_2: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => sample_req_mclk,
      O => p_1_in
    );
sample_req_mclk_i_3: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000001"
    )
        port map (
      I0 => \bit_cnt_reg_n_0_[4]\,
      I1 => \bit_cnt_reg_n_0_[2]\,
      I2 => \bit_cnt_reg_n_0_[0]\,
      I3 => p_0_in,
      I4 => \bit_cnt_reg_n_0_[3]\,
      I5 => \bit_cnt_reg_n_0_[5]\,
      O => sample_req_mclk_i_3_n_0
    );
sample_req_mclk_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => mclk,
      CE => sample_req_mclk_i_1_n_0,
      D => p_1_in,
      Q => sample_req_mclk,
      R => '0'
    );
sdata_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFB8000000B8"
    )
        port map (
      I0 => sdata_i_2_n_0,
      I1 => \bit_cnt_reg_n_0_[7]\,
      I2 => sdata_i_3_n_0,
      I3 => \bit_cnt_reg_n_0_[0]\,
      I4 => p_0_in,
      I5 => \^sdata\,
      O => sdata_i_1_n_0
    );
sdata_i_10: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => latched_sample(21),
      I1 => latched_sample(22),
      I2 => \bit_cnt_reg_n_0_[3]\,
      I3 => latched_sample(23),
      I4 => \bit_cnt_reg_n_0_[2]\,
      I5 => latched_sample(24),
      O => sdata_i_10_n_0
    );
sdata_i_11: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => latched_sample(17),
      I1 => latched_sample(18),
      I2 => \bit_cnt_reg_n_0_[3]\,
      I3 => latched_sample(19),
      I4 => \bit_cnt_reg_n_0_[2]\,
      I5 => latched_sample(20),
      O => sdata_i_11_n_0
    );
sdata_i_12: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AFA0C0C0"
    )
        port map (
      I0 => latched_sample(29),
      I1 => latched_sample(30),
      I2 => \bit_cnt_reg_n_0_[3]\,
      I3 => latched_sample(31),
      I4 => \bit_cnt_reg_n_0_[2]\,
      O => sdata_i_12_n_0
    );
sdata_i_13: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => latched_sample(25),
      I1 => latched_sample(26),
      I2 => \bit_cnt_reg_n_0_[3]\,
      I3 => latched_sample(27),
      I4 => \bit_cnt_reg_n_0_[2]\,
      I5 => latched_sample(28),
      O => sdata_i_13_n_0
    );
sdata_i_14: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => latched_sample(5),
      I1 => latched_sample(6),
      I2 => \bit_cnt_reg_n_0_[3]\,
      I3 => latched_sample(7),
      I4 => \bit_cnt_reg_n_0_[2]\,
      I5 => latched_sample(8),
      O => sdata_i_14_n_0
    );
sdata_i_15: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => latched_sample(1),
      I1 => latched_sample(2),
      I2 => \bit_cnt_reg_n_0_[3]\,
      I3 => latched_sample(3),
      I4 => \bit_cnt_reg_n_0_[2]\,
      I5 => latched_sample(4),
      O => sdata_i_15_n_0
    );
sdata_i_16: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AFA0C0C0"
    )
        port map (
      I0 => latched_sample(13),
      I1 => latched_sample(14),
      I2 => \bit_cnt_reg_n_0_[3]\,
      I3 => latched_sample(15),
      I4 => \bit_cnt_reg_n_0_[2]\,
      O => sdata_i_16_n_0
    );
sdata_i_17: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => latched_sample(9),
      I1 => latched_sample(10),
      I2 => \bit_cnt_reg_n_0_[3]\,
      I3 => latched_sample(11),
      I4 => \bit_cnt_reg_n_0_[2]\,
      I5 => latched_sample(12),
      O => sdata_i_17_n_0
    );
sdata_i_2: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8BBB888"
    )
        port map (
      I0 => sdata_i_4_n_0,
      I1 => \bit_cnt_reg_n_0_[6]\,
      I2 => sdata_reg_i_5_n_0,
      I3 => \bit_cnt_reg_n_0_[5]\,
      I4 => sdata_reg_i_6_n_0,
      O => sdata_i_2_n_0
    );
sdata_i_3: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8BBB888"
    )
        port map (
      I0 => sdata_i_7_n_0,
      I1 => \bit_cnt_reg_n_0_[6]\,
      I2 => sdata_reg_i_8_n_0,
      I3 => \bit_cnt_reg_n_0_[5]\,
      I4 => sdata_reg_i_9_n_0,
      O => sdata_i_3_n_0
    );
sdata_i_4: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000010"
    )
        port map (
      I0 => \bit_cnt_reg_n_0_[4]\,
      I1 => \bit_cnt_reg_n_0_[2]\,
      I2 => latched_sample(16),
      I3 => \bit_cnt_reg_n_0_[3]\,
      I4 => \bit_cnt_reg_n_0_[5]\,
      O => sdata_i_4_n_0
    );
sdata_i_7: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000010"
    )
        port map (
      I0 => \bit_cnt_reg_n_0_[4]\,
      I1 => \bit_cnt_reg_n_0_[2]\,
      I2 => latched_sample(0),
      I3 => \bit_cnt_reg_n_0_[3]\,
      I4 => \bit_cnt_reg_n_0_[5]\,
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
      S => \bit_cnt_reg_n_0_[4]\
    );
sdata_reg_i_6: unisim.vcomponents.MUXF7
     port map (
      I0 => sdata_i_12_n_0,
      I1 => sdata_i_13_n_0,
      O => sdata_reg_i_6_n_0,
      S => \bit_cnt_reg_n_0_[4]\
    );
sdata_reg_i_8: unisim.vcomponents.MUXF7
     port map (
      I0 => sdata_i_14_n_0,
      I1 => sdata_i_15_n_0,
      O => sdata_reg_i_8_n_0,
      S => \bit_cnt_reg_n_0_[4]\
    );
sdata_reg_i_9: unisim.vcomponents.MUXF7
     port map (
      I0 => sdata_i_16_n_0,
      I1 => sdata_i_17_n_0,
      O => sdata_reg_i_9_n_0,
      S => \bit_cnt_reg_n_0_[4]\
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
