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

-- DATE "05/06/2025 07:16:55"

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

ENTITY 	Practica6 IS
    PORT (
	Entrada : IN std_logic;
	RW : IN std_logic;
	Selector : IN std_logic;
	Salida : BUFFER std_logic
	);
END Practica6;

-- Design Ports Information


ARCHITECTURE structure OF Practica6 IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_Entrada : std_logic;
SIGNAL ww_RW : std_logic;
SIGNAL ww_Selector : std_logic;
SIGNAL ww_Salida : std_logic;
SIGNAL \Entrada~combout\ : std_logic;
SIGNAL \RW~combout\ : std_logic;
SIGNAL \Selector~combout\ : std_logic;
SIGNAL \Q~0_combout\ : std_logic;
SIGNAL \Q~combout\ : std_logic;
SIGNAL \process_0~0_combout\ : std_logic;

BEGIN

ww_Entrada <= Entrada;
ww_RW <= RW;
ww_Selector <= Selector;
Salida <= ww_Salida;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

-- Location: PIN_26,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\Entrada~I\ : maxv_io
-- pragma translate_off
GENERIC MAP (
	operation_mode => "input")
-- pragma translate_on
PORT MAP (
	oe => GND,
	padio => ww_Entrada,
	combout => \Entrada~combout\);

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

-- Location: PIN_28,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\Selector~I\ : maxv_io
-- pragma translate_off
GENERIC MAP (
	operation_mode => "input")
-- pragma translate_on
PORT MAP (
	oe => GND,
	padio => ww_Selector,
	combout => \Selector~combout\);

-- Location: LC_X2_Y2_N5
\Q~0\ : maxv_lcell
-- Equation(s):
-- \Q~0_combout\ = (((!\RW~combout\ & \Selector~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0f00",
	operation_mode => "normal",
	output_mode => "comb_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	datac => \RW~combout\,
	datad => \Selector~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	combout => \Q~0_combout\);

-- Location: LC_X2_Y2_N6
Q : maxv_lcell
-- Equation(s):
-- \Q~combout\ = ((\Q~0_combout\ & (\Entrada~combout\)) # (!\Q~0_combout\ & ((\Q~combout\))))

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
	dataa => \Entrada~combout\,
	datac => \Q~combout\,
	datad => \Q~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	combout => \Q~combout\);

-- Location: LC_X3_Y1_N2
\process_0~0\ : maxv_lcell
-- Equation(s):
-- \process_0~0_combout\ = (((\RW~combout\ & \Selector~combout\)))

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
	datad => \Selector~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	combout => \process_0~0_combout\);

-- Location: PIN_100,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
\Salida~I\ : maxv_io
-- pragma translate_off
GENERIC MAP (
	operation_mode => "output")
-- pragma translate_on
PORT MAP (
	datain => \Q~combout\,
	oe => \process_0~0_combout\,
	padio => ww_Salida);
END structure;


