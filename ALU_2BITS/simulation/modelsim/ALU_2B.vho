-- Copyright (C) 1991-2013 Altera Corporation
-- Your use of Altera Corporation's design tools, logic functions 
-- and other software and tools, and its AMPP partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Altera Program License 
-- Subscription Agreement, Altera MegaCore Function License 
-- Agreement, or other applicable license agreement, including, 
-- without limitation, that your use is for the sole purpose of 
-- programming logic devices manufactured by Altera and sold by 
-- Altera or its authorized distributors.  Please refer to the 
-- applicable agreement for further details.

-- VENDOR "Altera"
-- PROGRAM "Quartus II 64-Bit"
-- VERSION "Version 13.1.0 Build 162 10/23/2013 SJ Web Edition"

-- DATE "03/18/2025 07:19:50"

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

ENTITY 	ALU_2B IS
    PORT (
	Z2 : IN std_logic;
	Z1 : IN std_logic;
	Z0 : IN std_logic;
	B0 : IN std_logic;
	B1 : IN std_logic;
	C0 : IN std_logic;
	A0 : IN std_logic;
	A1 : IN std_logic;
	r0 : BUFFER std_logic;
	r1 : BUFFER std_logic;
	C2 : BUFFER std_logic
	);
END ALU_2B;

-- Design Ports Information
-- r0	=>  Location: PIN_99,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- r1	=>  Location: PIN_98,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- C2	=>  Location: PIN_100,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- B0	=>  Location: PIN_28,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- Z1	=>  Location: PIN_34,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- Z0	=>  Location: PIN_33,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- A0	=>  Location: PIN_26,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- B1	=>  Location: PIN_29,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- A1	=>  Location: PIN_27,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- C0	=>  Location: PIN_30,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- Z2	=>  Location: PIN_35,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default


ARCHITECTURE structure OF ALU_2B IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_Z2 : std_logic;
SIGNAL ww_Z1 : std_logic;
SIGNAL ww_Z0 : std_logic;
SIGNAL ww_B0 : std_logic;
SIGNAL ww_B1 : std_logic;
SIGNAL ww_C0 : std_logic;
SIGNAL ww_A0 : std_logic;
SIGNAL ww_A1 : std_logic;
SIGNAL ww_r0 : std_logic;
SIGNAL ww_r1 : std_logic;
SIGNAL ww_C2 : std_logic;
SIGNAL \A0~combout\ : std_logic;
SIGNAL \Z0~combout\ : std_logic;
SIGNAL \B0~combout\ : std_logic;
SIGNAL \Z1~combout\ : std_logic;
SIGNAL \r0~0_combout\ : std_logic;
SIGNAL \A1~combout\ : std_logic;
SIGNAL \B1~combout\ : std_logic;
SIGNAL \r1~0_combout\ : std_logic;
SIGNAL \Z2~combout\ : std_logic;
SIGNAL \Yi1~0_combout\ : std_logic;
SIGNAL \Yi0~0_combout\ : std_logic;
SIGNAL \C0~combout\ : std_logic;
SIGNAL \Ci0~0_combout\ : std_logic;
SIGNAL \Ci1~0_combout\ : std_logic;

BEGIN

ww_Z2 <= Z2;
ww_Z1 <= Z1;
ww_Z0 <= Z0;
ww_B0 <= B0;
ww_B1 <= B1;
ww_C0 <= C0;
ww_A0 <= A0;
ww_A1 <= A1;
r0 <= ww_r0;
r1 <= ww_r1;
C2 <= ww_C2;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

-- Location: PIN_26,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\A0~I\ : maxv_io
-- pragma translate_off
GENERIC MAP (
	operation_mode => "input")
-- pragma translate_on
PORT MAP (
	oe => GND,
	padio => ww_A0,
	combout => \A0~combout\);

-- Location: PIN_33,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\Z0~I\ : maxv_io
-- pragma translate_off
GENERIC MAP (
	operation_mode => "input")
-- pragma translate_on
PORT MAP (
	oe => GND,
	padio => ww_Z0,
	combout => \Z0~combout\);

-- Location: PIN_28,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\B0~I\ : maxv_io
-- pragma translate_off
GENERIC MAP (
	operation_mode => "input")
-- pragma translate_on
PORT MAP (
	oe => GND,
	padio => ww_B0,
	combout => \B0~combout\);

-- Location: PIN_34,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\Z1~I\ : maxv_io
-- pragma translate_off
GENERIC MAP (
	operation_mode => "input")
-- pragma translate_on
PORT MAP (
	oe => GND,
	padio => ww_Z1,
	combout => \Z1~combout\);

-- Location: LC_X2_Y1_N4
\r0~0\ : maxv_lcell
-- Equation(s):
-- \r0~0_combout\ = \A0~combout\ $ (((\B0~combout\ & (\Z0~combout\)) # (!\B0~combout\ & ((\Z1~combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "656a",
	operation_mode => "normal",
	output_mode => "comb_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	dataa => \A0~combout\,
	datab => \Z0~combout\,
	datac => \B0~combout\,
	datad => \Z1~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	combout => \r0~0_combout\);

-- Location: PIN_27,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\A1~I\ : maxv_io
-- pragma translate_off
GENERIC MAP (
	operation_mode => "input")
-- pragma translate_on
PORT MAP (
	oe => GND,
	padio => ww_A1,
	combout => \A1~combout\);

-- Location: PIN_29,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\B1~I\ : maxv_io
-- pragma translate_off
GENERIC MAP (
	operation_mode => "input")
-- pragma translate_on
PORT MAP (
	oe => GND,
	padio => ww_B1,
	combout => \B1~combout\);

-- Location: LC_X2_Y1_N2
\r1~0\ : maxv_lcell
-- Equation(s):
-- \r1~0_combout\ = \A1~combout\ $ (((\B1~combout\ & ((\Z0~combout\))) # (!\B1~combout\ & (\Z1~combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "36c6",
	operation_mode => "normal",
	output_mode => "comb_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Z1~combout\,
	datab => \A1~combout\,
	datac => \B1~combout\,
	datad => \Z0~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	combout => \r1~0_combout\);

-- Location: PIN_35,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\Z2~I\ : maxv_io
-- pragma translate_off
GENERIC MAP (
	operation_mode => "input")
-- pragma translate_on
PORT MAP (
	oe => GND,
	padio => ww_Z2,
	combout => \Z2~combout\);

-- Location: LC_X2_Y1_N9
\Yi1~0\ : maxv_lcell
-- Equation(s):
-- \Yi1~0_combout\ = ((\B1~combout\ & ((\Z0~combout\))) # (!\B1~combout\ & (\Z1~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "fa0a",
	operation_mode => "normal",
	output_mode => "comb_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Z1~combout\,
	datac => \B1~combout\,
	datad => \Z0~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	combout => \Yi1~0_combout\);

-- Location: LC_X2_Y1_N6
\Yi0~0\ : maxv_lcell
-- Equation(s):
-- \Yi0~0_combout\ = ((\B0~combout\ & ((\Z0~combout\))) # (!\B0~combout\ & (\Z1~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "fa0a",
	operation_mode => "normal",
	output_mode => "comb_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Z1~combout\,
	datac => \B0~combout\,
	datad => \Z0~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	combout => \Yi0~0_combout\);

-- Location: PIN_30,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\C0~I\ : maxv_io
-- pragma translate_off
GENERIC MAP (
	operation_mode => "input")
-- pragma translate_on
PORT MAP (
	oe => GND,
	padio => ww_C0,
	combout => \C0~combout\);

-- Location: LC_X2_Y1_N8
\Ci0~0\ : maxv_lcell
-- Equation(s):
-- \Ci0~0_combout\ = (\A0~combout\ & ((\Yi0~0_combout\) # ((\Z2~combout\ & \C0~combout\)))) # (!\A0~combout\ & (\Yi0~0_combout\ & (\Z2~combout\ & \C0~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "e888",
	operation_mode => "normal",
	output_mode => "comb_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	dataa => \A0~combout\,
	datab => \Yi0~0_combout\,
	datac => \Z2~combout\,
	datad => \C0~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	combout => \Ci0~0_combout\);

-- Location: LC_X2_Y1_N5
\Ci1~0\ : maxv_lcell
-- Equation(s):
-- \Ci1~0_combout\ = (\Yi1~0_combout\ & ((\A1~combout\) # ((\Z2~combout\ & \Ci0~0_combout\)))) # (!\Yi1~0_combout\ & (\Z2~combout\ & (\A1~combout\ & \Ci0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "e8c0",
	operation_mode => "normal",
	output_mode => "comb_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Z2~combout\,
	datab => \Yi1~0_combout\,
	datac => \A1~combout\,
	datad => \Ci0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	combout => \Ci1~0_combout\);

-- Location: PIN_99,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
\r0~I\ : maxv_io
-- pragma translate_off
GENERIC MAP (
	operation_mode => "output")
-- pragma translate_on
PORT MAP (
	datain => \r0~0_combout\,
	oe => VCC,
	padio => ww_r0);

-- Location: PIN_98,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
\r1~I\ : maxv_io
-- pragma translate_off
GENERIC MAP (
	operation_mode => "output")
-- pragma translate_on
PORT MAP (
	datain => \r1~0_combout\,
	oe => VCC,
	padio => ww_r1);

-- Location: PIN_100,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
\C2~I\ : maxv_io
-- pragma translate_off
GENERIC MAP (
	operation_mode => "output")
-- pragma translate_on
PORT MAP (
	datain => \Ci1~0_combout\,
	oe => VCC,
	padio => ww_C2);
END structure;


