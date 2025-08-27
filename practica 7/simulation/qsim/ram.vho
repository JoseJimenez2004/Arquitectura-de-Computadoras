-- Copyright (C) 2017  Intel Corporation. All rights reserved.
-- Your use of Intel Corporation's design tools, logic functions 
-- and other software and tools, and its AMPP partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Intel Program License 
-- Subscription Agreement, the Intel Quartus Prime License Agreement,
-- the Intel FPGA IP License Agreement, or other applicable license
-- agreement, including, without limitation, that your use is for
-- the sole purpose of programming logic devices manufactured by
-- Intel and sold by Intel or its authorized distributors.  Please
-- refer to the applicable agreement for further details.

-- VENDOR "Altera"
-- PROGRAM "Quartus Prime"
-- VERSION "Version 17.1.0 Build 590 10/25/2017 SJ Lite Edition"

-- DATE "06/24/2025 07:33:11"

-- 
-- Device: Altera 5M240ZT100C5 Package TQFP100
-- 

-- 
-- This VHDL file should be used for ModelSim-Altera (VHDL) only
-- 

LIBRARY IEEE;
LIBRARY MAXV;
USE IEEE.STD_LOGIC_1164.ALL;
USE MAXV.MAXV_COMPONENTS.ALL;

ENTITY 	ram IS
    PORT (
	H : IN std_logic;
	A : IN std_logic_vector(1 DOWNTO 0);
	RW : IN std_logic;
	D : BUFFER std_logic_vector(3 DOWNTO 0);
	LEDS : BUFFER std_logic_vector(3 DOWNTO 0)
	);
END ram;

-- Design Ports Information


ARCHITECTURE structure OF ram IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_H : std_logic;
SIGNAL ww_A : std_logic_vector(1 DOWNTO 0);
SIGNAL ww_RW : std_logic;
SIGNAL ww_D : std_logic_vector(3 DOWNTO 0);
SIGNAL ww_LEDS : std_logic_vector(3 DOWNTO 0);
SIGNAL \D[0]~0\ : std_logic;
SIGNAL \D[1]~1\ : std_logic;
SIGNAL \D[2]~2\ : std_logic;
SIGNAL \D[3]~3\ : std_logic;
SIGNAL \RW~combout\ : std_logic;
SIGNAL \H~combout\ : std_logic;
SIGNAL \D[3]~4_combout\ : std_logic;
SIGNAL \LEDS[0]$latch~combout\ : std_logic;
SIGNAL \LEDS[1]$latch~combout\ : std_logic;
SIGNAL \LEDS[2]$latch~combout\ : std_logic;
SIGNAL \LEDS[3]$latch~combout\ : std_logic;
SIGNAL \Mux10~0_combout\ : std_logic;
SIGNAL \Mux10~2_combout\ : std_logic;
SIGNAL \Mux10~1_combout\ : std_logic;
SIGNAL \CB0[0]~0_combout\ : std_logic;
SIGNAL \Mux3~0_combout\ : std_logic;
SIGNAL \Mux3~1_combout\ : std_logic;
SIGNAL \Mux2~0_combout\ : std_logic;
SIGNAL \Mux2~1_combout\ : std_logic;
SIGNAL \Mux1~0_combout\ : std_logic;
SIGNAL \Mux1~1_combout\ : std_logic;
SIGNAL \Mux0~0_combout\ : std_logic;
SIGNAL \Mux0~1_combout\ : std_logic;
SIGNAL \A~combout\ : std_logic_vector(1 DOWNTO 0);
SIGNAL CB2 : std_logic_vector(3 DOWNTO 0);
SIGNAL CB1 : std_logic_vector(3 DOWNTO 0);
SIGNAL CB0 : std_logic_vector(3 DOWNTO 0);
SIGNAL CB3 : std_logic_vector(3 DOWNTO 0);

BEGIN

ww_H <= H;
ww_A <= A;
ww_RW <= RW;
D <= ww_D;
LEDS <= ww_LEDS;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

-- Location: PIN_28,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
\D[0]~I\ : maxv_io
-- pragma translate_off
GENERIC MAP (
	operation_mode => "bidir")
-- pragma translate_on
PORT MAP (
	datain => \Mux3~1_combout\,
	oe => \D[3]~4_combout\,
	padio => ww_D(0),
	combout => \D[0]~0\);

-- Location: PIN_29,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
\D[1]~I\ : maxv_io
-- pragma translate_off
GENERIC MAP (
	operation_mode => "bidir")
-- pragma translate_on
PORT MAP (
	datain => \Mux2~1_combout\,
	oe => \D[3]~4_combout\,
	padio => ww_D(1),
	combout => \D[1]~1\);

-- Location: PIN_30,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
\D[2]~I\ : maxv_io
-- pragma translate_off
GENERIC MAP (
	operation_mode => "bidir")
-- pragma translate_on
PORT MAP (
	datain => \Mux1~1_combout\,
	oe => \D[3]~4_combout\,
	padio => ww_D(2),
	combout => \D[2]~2\);

-- Location: PIN_33,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
\D[3]~I\ : maxv_io
-- pragma translate_off
GENERIC MAP (
	operation_mode => "bidir")
-- pragma translate_on
PORT MAP (
	datain => \Mux0~1_combout\,
	oe => \D[3]~4_combout\,
	padio => ww_D(3),
	combout => \D[3]~3\);

-- Location: PIN_27,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\RW~I\ : maxv_io
-- pragma translate_off
GENERIC MAP (
	operation_mode => "input")
-- pragma translate_on
PORT MAP (
	oe => GND,
	padio => ww_RW,
	combout => \RW~combout\);

-- Location: PIN_26,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\H~I\ : maxv_io
-- pragma translate_off
GENERIC MAP (
	operation_mode => "input")
-- pragma translate_on
PORT MAP (
	oe => GND,
	padio => ww_H,
	combout => \H~combout\);

-- Location: LC_X2_Y3_N4
\D[3]~4\ : maxv_lcell
-- Equation(s):
-- \D[3]~4_combout\ = (((\RW~combout\ & \H~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "f000",
	operation_mode => "normal",
	output_mode => "comb_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	datac => \RW~combout\,
	datad => \H~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	combout => \D[3]~4_combout\);

-- Location: LC_X2_Y4_N4
\LEDS[0]$latch\ : maxv_lcell
-- Equation(s):
-- \LEDS[0]$latch~combout\ = ((GLOBAL(\D[3]~4_combout\) & (\D[0]~0\)) # (!GLOBAL(\D[3]~4_combout\) & ((\LEDS[0]$latch~combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "aaf0",
	operation_mode => "normal",
	output_mode => "comb_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	dataa => \D[0]~0\,
	datac => \LEDS[0]$latch~combout\,
	datad => \D[3]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	combout => \LEDS[0]$latch~combout\);

-- Location: LC_X5_Y2_N2
\LEDS[1]$latch\ : maxv_lcell
-- Equation(s):
-- \LEDS[1]$latch~combout\ = ((GLOBAL(\D[3]~4_combout\) & (\D[1]~1\)) # (!GLOBAL(\D[3]~4_combout\) & ((\LEDS[1]$latch~combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "aaf0",
	operation_mode => "normal",
	output_mode => "comb_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	dataa => \D[1]~1\,
	datac => \LEDS[1]$latch~combout\,
	datad => \D[3]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	combout => \LEDS[1]$latch~combout\);

-- Location: LC_X5_Y3_N1
\LEDS[2]$latch\ : maxv_lcell
-- Equation(s):
-- \LEDS[2]$latch~combout\ = ((GLOBAL(\D[3]~4_combout\) & (\D[2]~2\)) # (!GLOBAL(\D[3]~4_combout\) & ((\LEDS[2]$latch~combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "aaf0",
	operation_mode => "normal",
	output_mode => "comb_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	dataa => \D[2]~2\,
	datac => \LEDS[2]$latch~combout\,
	datad => \D[3]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	combout => \LEDS[2]$latch~combout\);

-- Location: LC_X2_Y1_N2
\LEDS[3]$latch\ : maxv_lcell
-- Equation(s):
-- \LEDS[3]$latch~combout\ = ((GLOBAL(\D[3]~4_combout\) & (\D[3]~3\)) # (!GLOBAL(\D[3]~4_combout\) & ((\LEDS[3]$latch~combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "aaf0",
	operation_mode => "normal",
	output_mode => "comb_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	dataa => \D[3]~3\,
	datac => \LEDS[3]$latch~combout\,
	datad => \D[3]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	combout => \LEDS[3]$latch~combout\);

-- Location: PIN_37,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\A[1]~I\ : maxv_io
-- pragma translate_off
GENERIC MAP (
	operation_mode => "input")
-- pragma translate_on
PORT MAP (
	oe => GND,
	padio => ww_A(1),
	combout => \A~combout\(1));

-- Location: PIN_36,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\A[0]~I\ : maxv_io
-- pragma translate_off
GENERIC MAP (
	operation_mode => "input")
-- pragma translate_on
PORT MAP (
	oe => GND,
	padio => ww_A(0),
	combout => \A~combout\(0));

-- Location: LC_X2_Y3_N2
\Mux10~0\ : maxv_lcell
-- Equation(s):
-- \Mux10~0_combout\ = (\A~combout\(1) & (!\A~combout\(0) & (!\RW~combout\ & \H~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0200",
	operation_mode => "normal",
	output_mode => "comb_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	dataa => \A~combout\(1),
	datab => \A~combout\(0),
	datac => \RW~combout\,
	datad => \H~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	combout => \Mux10~0_combout\);

-- Location: LC_X6_Y3_N9
\CB2[0]\ : maxv_lcell
-- Equation(s):
-- CB2(0) = ((GLOBAL(\Mux10~0_combout\) & (\D[0]~0\)) # (!GLOBAL(\Mux10~0_combout\) & ((CB2(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "ccf0",
	operation_mode => "normal",
	output_mode => "comb_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	datab => \D[0]~0\,
	datac => CB2(0),
	datad => \Mux10~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	combout => CB2(0));

-- Location: LC_X5_Y3_N2
\Mux10~2\ : maxv_lcell
-- Equation(s):
-- \Mux10~2_combout\ = (\A~combout\(0) & (\A~combout\(1) & (!\RW~combout\ & \H~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0800",
	operation_mode => "normal",
	output_mode => "comb_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	dataa => \A~combout\(0),
	datab => \A~combout\(1),
	datac => \RW~combout\,
	datad => \H~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	combout => \Mux10~2_combout\);

-- Location: LC_X5_Y3_N0
\CB3[0]\ : maxv_lcell
-- Equation(s):
-- CB3(0) = ((\Mux10~2_combout\ & (\D[0]~0\)) # (!\Mux10~2_combout\ & ((CB3(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "aaf0",
	operation_mode => "normal",
	output_mode => "comb_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	dataa => \D[0]~0\,
	datac => CB3(0),
	datad => \Mux10~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	combout => CB3(0));

-- Location: LC_X5_Y3_N9
\Mux10~1\ : maxv_lcell
-- Equation(s):
-- \Mux10~1_combout\ = (\A~combout\(0) & (!\A~combout\(1) & (!\RW~combout\ & \H~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0200",
	operation_mode => "normal",
	output_mode => "comb_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	dataa => \A~combout\(0),
	datab => \A~combout\(1),
	datac => \RW~combout\,
	datad => \H~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	combout => \Mux10~1_combout\);

-- Location: LC_X6_Y2_N3
\CB1[0]\ : maxv_lcell
-- Equation(s):
-- CB1(0) = ((GLOBAL(\Mux10~1_combout\) & (\D[0]~0\)) # (!GLOBAL(\Mux10~1_combout\) & ((CB1(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "cfc0",
	operation_mode => "normal",
	output_mode => "comb_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	datab => \D[0]~0\,
	datac => \Mux10~1_combout\,
	datad => CB1(0),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	combout => CB1(0));

-- Location: LC_X2_Y3_N8
\CB0[0]~0\ : maxv_lcell
-- Equation(s):
-- \CB0[0]~0_combout\ = (!\A~combout\(1) & (!\A~combout\(0) & (!\RW~combout\ & \H~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100",
	operation_mode => "normal",
	output_mode => "comb_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	dataa => \A~combout\(1),
	datab => \A~combout\(0),
	datac => \RW~combout\,
	datad => \H~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	combout => \CB0[0]~0_combout\);

-- Location: LC_X5_Y3_N4
\CB0[0]\ : maxv_lcell
-- Equation(s):
-- CB0(0) = ((GLOBAL(\CB0[0]~0_combout\) & (\D[0]~0\)) # (!GLOBAL(\CB0[0]~0_combout\) & ((CB0(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "afa0",
	operation_mode => "normal",
	output_mode => "comb_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	dataa => \D[0]~0\,
	datac => \CB0[0]~0_combout\,
	datad => CB0(0),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	combout => CB0(0));

-- Location: LC_X5_Y3_N6
\Mux3~0\ : maxv_lcell
-- Equation(s):
-- \Mux3~0_combout\ = (\A~combout\(0) & ((CB1(0)) # ((\A~combout\(1))))) # (!\A~combout\(0) & (((CB0(0) & !\A~combout\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "aad8",
	operation_mode => "normal",
	output_mode => "comb_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	dataa => \A~combout\(0),
	datab => CB1(0),
	datac => CB0(0),
	datad => \A~combout\(1),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	combout => \Mux3~0_combout\);

-- Location: LC_X5_Y3_N7
\Mux3~1\ : maxv_lcell
-- Equation(s):
-- \Mux3~1_combout\ = (\Mux3~0_combout\ & (((CB3(0)) # (!\A~combout\(1))))) # (!\Mux3~0_combout\ & (CB2(0) & ((\A~combout\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "caf0",
	operation_mode => "normal",
	output_mode => "comb_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	dataa => CB2(0),
	datab => CB3(0),
	datac => \Mux3~0_combout\,
	datad => \A~combout\(1),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	combout => \Mux3~1_combout\);

-- Location: LC_X5_Y3_N5
\CB3[1]\ : maxv_lcell
-- Equation(s):
-- CB3(1) = ((\Mux10~2_combout\ & (\D[1]~1\)) # (!\Mux10~2_combout\ & ((CB3(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "aaf0",
	operation_mode => "normal",
	output_mode => "comb_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	dataa => \D[1]~1\,
	datac => CB3(1),
	datad => \Mux10~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	combout => CB3(1));

-- Location: LC_X5_Y1_N2
\CB0[1]\ : maxv_lcell
-- Equation(s):
-- CB0(1) = ((GLOBAL(\CB0[0]~0_combout\) & (\D[1]~1\)) # (!GLOBAL(\CB0[0]~0_combout\) & ((CB0(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "aaf0",
	operation_mode => "normal",
	output_mode => "comb_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	dataa => \D[1]~1\,
	datac => CB0(1),
	datad => \CB0[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	combout => CB0(1));

-- Location: LC_X6_Y3_N1
\CB2[1]\ : maxv_lcell
-- Equation(s):
-- CB2(1) = ((GLOBAL(\Mux10~0_combout\) & (\D[1]~1\)) # (!GLOBAL(\Mux10~0_combout\) & ((CB2(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "aaf0",
	operation_mode => "normal",
	output_mode => "comb_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	dataa => \D[1]~1\,
	datac => CB2(1),
	datad => \Mux10~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	combout => CB2(1));

-- Location: LC_X6_Y3_N4
\Mux2~0\ : maxv_lcell
-- Equation(s):
-- \Mux2~0_combout\ = (\A~combout\(1) & ((\A~combout\(0)) # ((CB2(1))))) # (!\A~combout\(1) & (!\A~combout\(0) & (CB0(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "ba98",
	operation_mode => "normal",
	output_mode => "comb_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	dataa => \A~combout\(1),
	datab => \A~combout\(0),
	datac => CB0(1),
	datad => CB2(1),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	combout => \Mux2~0_combout\);

-- Location: LC_X6_Y3_N2
\CB1[1]\ : maxv_lcell
-- Equation(s):
-- CB1(1) = ((GLOBAL(\Mux10~1_combout\) & (\D[1]~1\)) # (!GLOBAL(\Mux10~1_combout\) & ((CB1(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "afa0",
	operation_mode => "normal",
	output_mode => "comb_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	dataa => \D[1]~1\,
	datac => \Mux10~1_combout\,
	datad => CB1(1),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	combout => CB1(1));

-- Location: LC_X6_Y3_N3
\Mux2~1\ : maxv_lcell
-- Equation(s):
-- \Mux2~1_combout\ = (\A~combout\(0) & ((\Mux2~0_combout\ & (CB3(1))) # (!\Mux2~0_combout\ & ((CB1(1)))))) # (!\A~combout\(0) & (((\Mux2~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "dad0",
	operation_mode => "normal",
	output_mode => "comb_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	dataa => \A~combout\(0),
	datab => CB3(1),
	datac => \Mux2~0_combout\,
	datad => CB1(1),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	combout => \Mux2~1_combout\);

-- Location: LC_X6_Y3_N6
\CB3[2]\ : maxv_lcell
-- Equation(s):
-- CB3(2) = ((\Mux10~2_combout\ & (\D[2]~2\)) # (!\Mux10~2_combout\ & ((CB3(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "ccf0",
	operation_mode => "normal",
	output_mode => "comb_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	datab => \D[2]~2\,
	datac => CB3(2),
	datad => \Mux10~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	combout => CB3(2));

-- Location: LC_X6_Y2_N2
\CB0[2]\ : maxv_lcell
-- Equation(s):
-- CB0(2) = ((GLOBAL(\CB0[0]~0_combout\) & (\D[2]~2\)) # (!GLOBAL(\CB0[0]~0_combout\) & ((CB0(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "aaf0",
	operation_mode => "normal",
	output_mode => "comb_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	dataa => \D[2]~2\,
	datac => CB0(2),
	datad => \CB0[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	combout => CB0(2));

-- Location: LC_X2_Y3_N3
\CB1[2]\ : maxv_lcell
-- Equation(s):
-- CB1(2) = ((GLOBAL(\Mux10~1_combout\) & (\D[2]~2\)) # (!GLOBAL(\Mux10~1_combout\) & ((CB1(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "cfc0",
	operation_mode => "normal",
	output_mode => "comb_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	datab => \D[2]~2\,
	datac => \Mux10~1_combout\,
	datad => CB1(2),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	combout => CB1(2));

-- Location: LC_X6_Y3_N0
\Mux1~0\ : maxv_lcell
-- Equation(s):
-- \Mux1~0_combout\ = (\A~combout\(1) & (((\A~combout\(0))))) # (!\A~combout\(1) & ((\A~combout\(0) & ((CB1(2)))) # (!\A~combout\(0) & (CB0(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "f4a4",
	operation_mode => "normal",
	output_mode => "comb_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	dataa => \A~combout\(1),
	datab => CB0(2),
	datac => \A~combout\(0),
	datad => CB1(2),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	combout => \Mux1~0_combout\);

-- Location: LC_X6_Y3_N7
\CB2[2]\ : maxv_lcell
-- Equation(s):
-- CB2(2) = ((GLOBAL(\Mux10~0_combout\) & (\D[2]~2\)) # (!GLOBAL(\Mux10~0_combout\) & ((CB2(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "ccf0",
	operation_mode => "normal",
	output_mode => "comb_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	datab => \D[2]~2\,
	datac => CB2(2),
	datad => \Mux10~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	combout => CB2(2));

-- Location: LC_X6_Y3_N8
\Mux1~1\ : maxv_lcell
-- Equation(s):
-- \Mux1~1_combout\ = (\Mux1~0_combout\ & ((CB3(2)) # ((!\A~combout\(1))))) # (!\Mux1~0_combout\ & (((CB2(2) & \A~combout\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "b8cc",
	operation_mode => "normal",
	output_mode => "comb_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	dataa => CB3(2),
	datab => \Mux1~0_combout\,
	datac => CB2(2),
	datad => \A~combout\(1),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	combout => \Mux1~1_combout\);

-- Location: LC_X6_Y3_N5
\CB3[3]\ : maxv_lcell
-- Equation(s):
-- CB3(3) = ((\Mux10~2_combout\ & (\D[3]~3\)) # (!\Mux10~2_combout\ & ((CB3(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "ccf0",
	operation_mode => "normal",
	output_mode => "comb_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	datab => \D[3]~3\,
	datac => CB3(3),
	datad => \Mux10~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	combout => CB3(3));

-- Location: LC_X3_Y1_N2
\CB0[3]\ : maxv_lcell
-- Equation(s):
-- CB0(3) = ((GLOBAL(\CB0[0]~0_combout\) & (\D[3]~3\)) # (!GLOBAL(\CB0[0]~0_combout\) & ((CB0(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "ccf0",
	operation_mode => "normal",
	output_mode => "comb_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	datab => \D[3]~3\,
	datac => CB0(3),
	datad => \CB0[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	combout => CB0(3));

-- Location: LC_X2_Y3_N7
\CB2[3]\ : maxv_lcell
-- Equation(s):
-- CB2(3) = ((GLOBAL(\Mux10~0_combout\) & (\D[3]~3\)) # (!GLOBAL(\Mux10~0_combout\) & ((CB2(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "ccf0",
	operation_mode => "normal",
	output_mode => "comb_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	datab => \D[3]~3\,
	datac => CB2(3),
	datad => \Mux10~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	combout => CB2(3));

-- Location: LC_X2_Y3_N6
\Mux0~0\ : maxv_lcell
-- Equation(s):
-- \Mux0~0_combout\ = (\A~combout\(1) & (((CB2(3)) # (\A~combout\(0))))) # (!\A~combout\(1) & (CB0(3) & ((!\A~combout\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "aae4",
	operation_mode => "normal",
	output_mode => "comb_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	dataa => \A~combout\(1),
	datab => CB0(3),
	datac => CB2(3),
	datad => \A~combout\(0),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	combout => \Mux0~0_combout\);

-- Location: LC_X2_Y3_N9
\CB1[3]\ : maxv_lcell
-- Equation(s):
-- CB1(3) = ((GLOBAL(\Mux10~1_combout\) & (\D[3]~3\)) # (!GLOBAL(\Mux10~1_combout\) & ((CB1(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "cfc0",
	operation_mode => "normal",
	output_mode => "comb_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	datab => \D[3]~3\,
	datac => \Mux10~1_combout\,
	datad => CB1(3),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	combout => CB1(3));

-- Location: LC_X2_Y3_N5
\Mux0~1\ : maxv_lcell
-- Equation(s):
-- \Mux0~1_combout\ = (\A~combout\(0) & ((\Mux0~0_combout\ & (CB3(3))) # (!\Mux0~0_combout\ & ((CB1(3)))))) # (!\A~combout\(0) & (((\Mux0~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "dad0",
	operation_mode => "normal",
	output_mode => "comb_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	dataa => \A~combout\(0),
	datab => CB3(3),
	datac => \Mux0~0_combout\,
	datad => CB1(3),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	combout => \Mux0~1_combout\);

-- Location: PIN_100,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
\LEDS[0]~I\ : maxv_io
-- pragma translate_off
GENERIC MAP (
	operation_mode => "output")
-- pragma translate_on
PORT MAP (
	datain => \LEDS[0]$latch~combout\,
	oe => VCC,
	padio => ww_LEDS(0));

-- Location: PIN_99,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
\LEDS[1]~I\ : maxv_io
-- pragma translate_off
GENERIC MAP (
	operation_mode => "output")
-- pragma translate_on
PORT MAP (
	datain => \LEDS[1]$latch~combout\,
	oe => VCC,
	padio => ww_LEDS(1));

-- Location: PIN_98,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
\LEDS[2]~I\ : maxv_io
-- pragma translate_off
GENERIC MAP (
	operation_mode => "output")
-- pragma translate_on
PORT MAP (
	datain => \LEDS[2]$latch~combout\,
	oe => VCC,
	padio => ww_LEDS(2));

-- Location: PIN_97,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
\LEDS[3]~I\ : maxv_io
-- pragma translate_off
GENERIC MAP (
	operation_mode => "output")
-- pragma translate_on
PORT MAP (
	datain => \LEDS[3]$latch~combout\,
	oe => VCC,
	padio => ww_LEDS(3));
END structure;


