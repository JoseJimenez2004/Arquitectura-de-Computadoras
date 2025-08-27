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

-- DATE "04/04/2025 06:50:27"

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

ENTITY 	Practica3 IS
    PORT (
	clk : IN std_logic;
	reset : IN std_logic;
	btn_carga : IN std_logic;
	btn_suma : IN std_logic;
	btn_negar : IN std_logic;
	btn_mostrar_resta : IN std_logic;
	btn_corrimiento : IN std_logic;
	valor_a : IN std_logic_vector(3 DOWNTO 0);
	valor_b : IN std_logic_vector(3 DOWNTO 0);
	resultado : BUFFER std_logic_vector(3 DOWNTO 0);
	flag_overflow : BUFFER std_logic;
	flag_suma : BUFFER std_logic;
	flag_resta : BUFFER std_logic;
	flag_negar : BUFFER std_logic;
	flag_corrimiento : BUFFER std_logic
	);
END Practica3;

-- Design Ports Information
-- resultado[0]	=>  Location: PIN_95,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- resultado[1]	=>  Location: PIN_96,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- resultado[2]	=>  Location: PIN_97,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- resultado[3]	=>  Location: PIN_98,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- flag_overflow	=>  Location: PIN_100,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- flag_suma	=>  Location: PIN_85,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- flag_resta	=>  Location: PIN_82,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- flag_negar	=>  Location: PIN_90,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- flag_corrimiento	=>  Location: PIN_91,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- clk	=>  Location: PIN_12,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- btn_mostrar_resta	=>  Location: PIN_86,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- btn_corrimiento	=>  Location: PIN_84,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- btn_negar	=>  Location: PIN_87,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- btn_suma	=>  Location: PIN_88,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- reset	=>  Location: PIN_37,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- btn_carga	=>  Location: PIN_51,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- valor_a[0]	=>  Location: PIN_29,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- valor_a[1]	=>  Location: PIN_28,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- valor_a[2]	=>  Location: PIN_27,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- valor_a[3]	=>  Location: PIN_26,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- valor_b[0]	=>  Location: PIN_35,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- valor_b[1]	=>  Location: PIN_34,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- valor_b[2]	=>  Location: PIN_33,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- valor_b[3]	=>  Location: PIN_30,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default


ARCHITECTURE structure OF Practica3 IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_clk : std_logic;
SIGNAL ww_reset : std_logic;
SIGNAL ww_btn_carga : std_logic;
SIGNAL ww_btn_suma : std_logic;
SIGNAL ww_btn_negar : std_logic;
SIGNAL ww_btn_mostrar_resta : std_logic;
SIGNAL ww_btn_corrimiento : std_logic;
SIGNAL ww_valor_a : std_logic_vector(3 DOWNTO 0);
SIGNAL ww_valor_b : std_logic_vector(3 DOWNTO 0);
SIGNAL ww_resultado : std_logic_vector(3 DOWNTO 0);
SIGNAL ww_flag_overflow : std_logic;
SIGNAL ww_flag_suma : std_logic;
SIGNAL ww_flag_resta : std_logic;
SIGNAL ww_flag_negar : std_logic;
SIGNAL ww_flag_corrimiento : std_logic;
SIGNAL \clk~combout\ : std_logic;
SIGNAL \btn_negar~combout\ : std_logic;
SIGNAL \btn_suma~combout\ : std_logic;
SIGNAL \btn_mostrar_resta~combout\ : std_logic;
SIGNAL \reg_resultado[1]~2_combout\ : std_logic;
SIGNAL \temp_resta[0]~2_combout\ : std_logic;
SIGNAL \reset~combout\ : std_logic;
SIGNAL \btn_carga~combout\ : std_logic;
SIGNAL \temp_resta[0]~11_combout\ : std_logic;
SIGNAL \temp_resta[0]~1\ : std_logic;
SIGNAL \temp_resta[0]~1COUT1_18\ : std_logic;
SIGNAL \temp_resta[1]~4\ : std_logic;
SIGNAL \temp_resta[1]~4COUT1_20\ : std_logic;
SIGNAL \temp_resta[2]~6\ : std_logic;
SIGNAL \temp_resta[2]~6COUT1_22\ : std_logic;
SIGNAL \temp_suma[0]~10_combout\ : std_logic;
SIGNAL \btn_corrimiento~combout\ : std_logic;
SIGNAL \reg_resultado~0_combout\ : std_logic;
SIGNAL \reg_resultado~1_combout\ : std_logic;
SIGNAL \temp_suma[0]~1\ : std_logic;
SIGNAL \temp_suma[0]~1COUT1_17\ : std_logic;
SIGNAL \reg_resultado~3_combout\ : std_logic;
SIGNAL \reg_resultado[1]~5_combout\ : std_logic;
SIGNAL \temp_suma[1]~3\ : std_logic;
SIGNAL \temp_suma[1]~3COUT1_19\ : std_logic;
SIGNAL \Add1~0\ : std_logic;
SIGNAL \reg_resultado~6_combout\ : std_logic;
SIGNAL \temp_suma[2]~5\ : std_logic;
SIGNAL \temp_suma[2]~5COUT1_21\ : std_logic;
SIGNAL \reg_resultado~8\ : std_logic;
SIGNAL \Add1~1\ : std_logic;
SIGNAL \temp_suma[3]~7\ : std_logic;
SIGNAL \temp_suma[3]~7COUT1_23\ : std_logic;
SIGNAL \temp_resta[3]~8\ : std_logic;
SIGNAL \temp_resta[3]~8COUT1_24\ : std_logic;
SIGNAL \flag_overflow~0_combout\ : std_logic;
SIGNAL \flag_overflow~reg0_regout\ : std_logic;
SIGNAL \flag_suma~reg0_regout\ : std_logic;
SIGNAL \flag_resta~reg0_regout\ : std_logic;
SIGNAL \flag_negar~reg0_regout\ : std_logic;
SIGNAL \flag_corrimiento~reg0_regout\ : std_logic;
SIGNAL \valor_b~combout\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \valor_a~combout\ : std_logic_vector(3 DOWNTO 0);
SIGNAL temp_suma : std_logic_vector(4 DOWNTO 0);
SIGNAL temp_resta : std_logic_vector(4 DOWNTO 0);
SIGNAL reg_resultado : std_logic_vector(3 DOWNTO 0);
SIGNAL reg_b : std_logic_vector(3 DOWNTO 0);
SIGNAL reg_a : std_logic_vector(3 DOWNTO 0);

BEGIN

ww_clk <= clk;
ww_reset <= reset;
ww_btn_carga <= btn_carga;
ww_btn_suma <= btn_suma;
ww_btn_negar <= btn_negar;
ww_btn_mostrar_resta <= btn_mostrar_resta;
ww_btn_corrimiento <= btn_corrimiento;
ww_valor_a <= valor_a;
ww_valor_b <= valor_b;
resultado <= ww_resultado;
flag_overflow <= ww_flag_overflow;
flag_suma <= ww_flag_suma;
flag_resta <= ww_flag_resta;
flag_negar <= ww_flag_negar;
flag_corrimiento <= ww_flag_corrimiento;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

-- Location: PIN_12,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\clk~I\ : maxv_io
-- pragma translate_off
GENERIC MAP (
	operation_mode => "input")
-- pragma translate_on
PORT MAP (
	oe => GND,
	padio => ww_clk,
	combout => \clk~combout\);

-- Location: PIN_87,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\btn_negar~I\ : maxv_io
-- pragma translate_off
GENERIC MAP (
	operation_mode => "input")
-- pragma translate_on
PORT MAP (
	oe => GND,
	padio => ww_btn_negar,
	combout => \btn_negar~combout\);

-- Location: PIN_88,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\btn_suma~I\ : maxv_io
-- pragma translate_off
GENERIC MAP (
	operation_mode => "input")
-- pragma translate_on
PORT MAP (
	oe => GND,
	padio => ww_btn_suma,
	combout => \btn_suma~combout\);

-- Location: PIN_86,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\btn_mostrar_resta~I\ : maxv_io
-- pragma translate_off
GENERIC MAP (
	operation_mode => "input")
-- pragma translate_on
PORT MAP (
	oe => GND,
	padio => ww_btn_mostrar_resta,
	combout => \btn_mostrar_resta~combout\);

-- Location: LC_X4_Y4_N8
\reg_resultado[1]~2\ : maxv_lcell
-- Equation(s):
-- \reg_resultado[1]~2_combout\ = (\btn_suma~combout\) # ((!\btn_negar~combout\ & ((\btn_mostrar_resta~combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "ddcc",
	operation_mode => "normal",
	output_mode => "comb_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	dataa => \btn_negar~combout\,
	datab => \btn_suma~combout\,
	datad => \btn_mostrar_resta~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	combout => \reg_resultado[1]~2_combout\);

-- Location: LC_X5_Y4_N7
\temp_resta[0]~2\ : maxv_lcell
-- Equation(s):
-- \temp_resta[0]~2_combout\ = (((!\btn_negar~combout\ & !\btn_suma~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "000f",
	operation_mode => "normal",
	output_mode => "comb_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	datac => \btn_negar~combout\,
	datad => \btn_suma~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	combout => \temp_resta[0]~2_combout\);

-- Location: PIN_27,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\valor_a[2]~I\ : maxv_io
-- pragma translate_off
GENERIC MAP (
	operation_mode => "input")
-- pragma translate_on
PORT MAP (
	oe => GND,
	padio => ww_valor_a(2),
	combout => \valor_a~combout\(2));

-- Location: PIN_26,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\valor_a[3]~I\ : maxv_io
-- pragma translate_off
GENERIC MAP (
	operation_mode => "input")
-- pragma translate_on
PORT MAP (
	oe => GND,
	padio => ww_valor_a(3),
	combout => \valor_a~combout\(3));

-- Location: PIN_37,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\reset~I\ : maxv_io
-- pragma translate_off
GENERIC MAP (
	operation_mode => "input")
-- pragma translate_on
PORT MAP (
	oe => GND,
	padio => ww_reset,
	combout => \reset~combout\);

-- Location: PIN_51,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\btn_carga~I\ : maxv_io
-- pragma translate_off
GENERIC MAP (
	operation_mode => "input")
-- pragma translate_on
PORT MAP (
	oe => GND,
	padio => ww_btn_carga,
	combout => \btn_carga~combout\);

-- Location: LC_X2_Y4_N9
\reg_a[3]\ : maxv_lcell
-- Equation(s):
-- reg_a(3) = DFFEAS(GND, GLOBAL(\clk~combout\), !GLOBAL(\reset~combout\), , \btn_carga~combout\, \valor_a~combout\(3), , , VCC)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000",
	operation_mode => "normal",
	output_mode => "reg_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "on")
-- pragma translate_on
PORT MAP (
	clk => \clk~combout\,
	datac => \valor_a~combout\(3),
	aclr => \reset~combout\,
	sload => VCC,
	ena => \btn_carga~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => reg_a(3));

-- Location: PIN_30,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\valor_b[3]~I\ : maxv_io
-- pragma translate_off
GENERIC MAP (
	operation_mode => "input")
-- pragma translate_on
PORT MAP (
	oe => GND,
	padio => ww_valor_b(3),
	combout => \valor_b~combout\(3));

-- Location: LC_X3_Y4_N9
\reg_b[3]\ : maxv_lcell
-- Equation(s):
-- reg_b(3) = DFFEAS(GND, GLOBAL(\clk~combout\), !GLOBAL(\reset~combout\), , \btn_carga~combout\, \valor_b~combout\(3), , , VCC)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000",
	operation_mode => "normal",
	output_mode => "reg_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "on")
-- pragma translate_on
PORT MAP (
	clk => \clk~combout\,
	datac => \valor_b~combout\(3),
	aclr => \reset~combout\,
	sload => VCC,
	ena => \btn_carga~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => reg_b(3));

-- Location: LC_X5_Y4_N8
\temp_resta[0]~11\ : maxv_lcell
-- Equation(s):
-- \temp_resta[0]~11_combout\ = (\btn_mostrar_resta~combout\ & (!\reset~combout\ & (\temp_resta[0]~2_combout\ & !\btn_carga~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0020",
	operation_mode => "normal",
	output_mode => "comb_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	dataa => \btn_mostrar_resta~combout\,
	datab => \reset~combout\,
	datac => \temp_resta[0]~2_combout\,
	datad => \btn_carga~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	combout => \temp_resta[0]~11_combout\);

-- Location: PIN_33,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\valor_b[2]~I\ : maxv_io
-- pragma translate_off
GENERIC MAP (
	operation_mode => "input")
-- pragma translate_on
PORT MAP (
	oe => GND,
	padio => ww_valor_b(2),
	combout => \valor_b~combout\(2));

-- Location: LC_X2_Y4_N6
\reg_b[2]\ : maxv_lcell
-- Equation(s):
-- reg_b(2) = DFFEAS(GND, GLOBAL(\clk~combout\), !GLOBAL(\reset~combout\), , \btn_carga~combout\, \valor_b~combout\(2), , , VCC)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000",
	operation_mode => "normal",
	output_mode => "reg_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "on")
-- pragma translate_on
PORT MAP (
	clk => \clk~combout\,
	datac => \valor_b~combout\(2),
	aclr => \reset~combout\,
	sload => VCC,
	ena => \btn_carga~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => reg_b(2));

-- Location: PIN_34,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\valor_b[1]~I\ : maxv_io
-- pragma translate_off
GENERIC MAP (
	operation_mode => "input")
-- pragma translate_on
PORT MAP (
	oe => GND,
	padio => ww_valor_b(1),
	combout => \valor_b~combout\(1));

-- Location: LC_X2_Y4_N7
\reg_b[1]\ : maxv_lcell
-- Equation(s):
-- reg_b(1) = DFFEAS((((\valor_b~combout\(1)))), GLOBAL(\clk~combout\), !GLOBAL(\reset~combout\), , \btn_carga~combout\, , , , )

-- pragma translate_off
GENERIC MAP (
	lut_mask => "ff00",
	operation_mode => "normal",
	output_mode => "reg_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	clk => \clk~combout\,
	datad => \valor_b~combout\(1),
	aclr => \reset~combout\,
	ena => \btn_carga~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => reg_b(1));

-- Location: PIN_35,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\valor_b[0]~I\ : maxv_io
-- pragma translate_off
GENERIC MAP (
	operation_mode => "input")
-- pragma translate_on
PORT MAP (
	oe => GND,
	padio => ww_valor_b(0),
	combout => \valor_b~combout\(0));

-- Location: LC_X3_Y4_N8
\reg_b[0]\ : maxv_lcell
-- Equation(s):
-- reg_b(0) = DFFEAS(GND, GLOBAL(\clk~combout\), !GLOBAL(\reset~combout\), , \btn_carga~combout\, \valor_b~combout\(0), , , VCC)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000",
	operation_mode => "normal",
	output_mode => "reg_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "on")
-- pragma translate_on
PORT MAP (
	clk => \clk~combout\,
	datac => \valor_b~combout\(0),
	aclr => \reset~combout\,
	sload => VCC,
	ena => \btn_carga~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => reg_b(0));

-- Location: LC_X3_Y4_N0
\temp_resta[0]\ : maxv_lcell
-- Equation(s):
-- temp_resta(0) = DFFEAS(reg_b(0) $ ((reg_a(0))), GLOBAL(\clk~combout\), VCC, , \temp_resta[0]~11_combout\, , , , )
-- \temp_resta[0]~1\ = CARRY(((reg_a(0))) # (!reg_b(0)))
-- \temp_resta[0]~1COUT1_18\ = CARRY(((reg_a(0))) # (!reg_b(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "66dd",
	operation_mode => "arithmetic",
	output_mode => "reg_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	clk => \clk~combout\,
	dataa => reg_b(0),
	datab => reg_a(0),
	aclr => GND,
	ena => \temp_resta[0]~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => temp_resta(0),
	cout0 => \temp_resta[0]~1\,
	cout1 => \temp_resta[0]~1COUT1_18\);

-- Location: LC_X3_Y4_N1
\temp_resta[1]\ : maxv_lcell
-- Equation(s):
-- temp_resta(1) = DFFEAS(reg_a(1) $ (reg_b(1) $ ((!\temp_resta[0]~1\))), GLOBAL(\clk~combout\), VCC, , \temp_resta[0]~11_combout\, , , , )
-- \temp_resta[1]~4\ = CARRY((reg_a(1) & (reg_b(1) & !\temp_resta[0]~1\)) # (!reg_a(1) & ((reg_b(1)) # (!\temp_resta[0]~1\))))
-- \temp_resta[1]~4COUT1_20\ = CARRY((reg_a(1) & (reg_b(1) & !\temp_resta[0]~1COUT1_18\)) # (!reg_a(1) & ((reg_b(1)) # (!\temp_resta[0]~1COUT1_18\))))

-- pragma translate_off
GENERIC MAP (
	cin0_used => "true",
	cin1_used => "true",
	lut_mask => "694d",
	operation_mode => "arithmetic",
	output_mode => "reg_only",
	register_cascade_mode => "off",
	sum_lutc_input => "cin",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	clk => \clk~combout\,
	dataa => reg_a(1),
	datab => reg_b(1),
	aclr => GND,
	ena => \temp_resta[0]~11_combout\,
	cin0 => \temp_resta[0]~1\,
	cin1 => \temp_resta[0]~1COUT1_18\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => temp_resta(1),
	cout0 => \temp_resta[1]~4\,
	cout1 => \temp_resta[1]~4COUT1_20\);

-- Location: LC_X3_Y4_N2
\temp_resta[2]\ : maxv_lcell
-- Equation(s):
-- temp_resta(2) = DFFEAS(reg_a(2) $ (reg_b(2) $ ((\temp_resta[1]~4\))), GLOBAL(\clk~combout\), VCC, , \temp_resta[0]~11_combout\, , , , )
-- \temp_resta[2]~6\ = CARRY((reg_a(2) & ((!\temp_resta[1]~4\) # (!reg_b(2)))) # (!reg_a(2) & (!reg_b(2) & !\temp_resta[1]~4\)))
-- \temp_resta[2]~6COUT1_22\ = CARRY((reg_a(2) & ((!\temp_resta[1]~4COUT1_20\) # (!reg_b(2)))) # (!reg_a(2) & (!reg_b(2) & !\temp_resta[1]~4COUT1_20\)))

-- pragma translate_off
GENERIC MAP (
	cin0_used => "true",
	cin1_used => "true",
	lut_mask => "962b",
	operation_mode => "arithmetic",
	output_mode => "reg_only",
	register_cascade_mode => "off",
	sum_lutc_input => "cin",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	clk => \clk~combout\,
	dataa => reg_a(2),
	datab => reg_b(2),
	aclr => GND,
	ena => \temp_resta[0]~11_combout\,
	cin0 => \temp_resta[1]~4\,
	cin1 => \temp_resta[1]~4COUT1_20\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => temp_resta(2),
	cout0 => \temp_resta[2]~6\,
	cout1 => \temp_resta[2]~6COUT1_22\);

-- Location: LC_X3_Y4_N3
\temp_resta[3]\ : maxv_lcell
-- Equation(s):
-- temp_resta(3) = DFFEAS(reg_a(3) $ (reg_b(3) $ ((!\temp_resta[2]~6\))), GLOBAL(\clk~combout\), VCC, , \temp_resta[0]~11_combout\, , , , )
-- \temp_resta[3]~8\ = CARRY((reg_a(3) & (reg_b(3) & !\temp_resta[2]~6\)) # (!reg_a(3) & ((reg_b(3)) # (!\temp_resta[2]~6\))))
-- \temp_resta[3]~8COUT1_24\ = CARRY((reg_a(3) & (reg_b(3) & !\temp_resta[2]~6COUT1_22\)) # (!reg_a(3) & ((reg_b(3)) # (!\temp_resta[2]~6COUT1_22\))))

-- pragma translate_off
GENERIC MAP (
	cin0_used => "true",
	cin1_used => "true",
	lut_mask => "694d",
	operation_mode => "arithmetic",
	output_mode => "reg_only",
	register_cascade_mode => "off",
	sum_lutc_input => "cin",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	clk => \clk~combout\,
	dataa => reg_a(3),
	datab => reg_b(3),
	aclr => GND,
	ena => \temp_resta[0]~11_combout\,
	cin0 => \temp_resta[2]~6\,
	cin1 => \temp_resta[2]~6COUT1_22\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => temp_resta(3),
	cout0 => \temp_resta[3]~8\,
	cout1 => \temp_resta[3]~8COUT1_24\);

-- Location: LC_X3_Y4_N6
\reg_a[2]\ : maxv_lcell
-- Equation(s):
-- \reg_resultado~8\ = (\reg_resultado[1]~2_combout\ & (((temp_resta(3))) # (!\temp_resta[0]~2_combout\))) # (!\reg_resultado[1]~2_combout\ & (\temp_resta[0]~2_combout\ & (reg_a[2])))
-- reg_a(2) = DFFEAS(\reg_resultado~8\, GLOBAL(\clk~combout\), !GLOBAL(\reset~combout\), , \btn_carga~combout\, \valor_a~combout\(2), , , VCC)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "ea62",
	operation_mode => "normal",
	output_mode => "reg_and_comb",
	register_cascade_mode => "off",
	sum_lutc_input => "qfbk",
	synch_mode => "on")
-- pragma translate_on
PORT MAP (
	clk => \clk~combout\,
	dataa => \reg_resultado[1]~2_combout\,
	datab => \temp_resta[0]~2_combout\,
	datac => \valor_a~combout\(2),
	datad => temp_resta(3),
	aclr => \reset~combout\,
	sload => VCC,
	ena => \btn_carga~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	combout => \reg_resultado~8\,
	regout => reg_a(2));

-- Location: PIN_28,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\valor_a[1]~I\ : maxv_io
-- pragma translate_off
GENERIC MAP (
	operation_mode => "input")
-- pragma translate_on
PORT MAP (
	oe => GND,
	padio => ww_valor_a(1),
	combout => \valor_a~combout\(1));

-- Location: LC_X3_Y4_N5
\reg_a[1]\ : maxv_lcell
-- Equation(s):
-- \Add1~1\ = reg_a(3) $ (((reg_a(2)) # ((reg_a(0)) # (reg_a[1]))))
-- reg_a(1) = DFFEAS(\Add1~1\, GLOBAL(\clk~combout\), !GLOBAL(\reset~combout\), , \btn_carga~combout\, \valor_a~combout\(1), , , VCC)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "01fe",
	operation_mode => "normal",
	output_mode => "reg_and_comb",
	register_cascade_mode => "off",
	sum_lutc_input => "qfbk",
	synch_mode => "on")
-- pragma translate_on
PORT MAP (
	clk => \clk~combout\,
	dataa => reg_a(2),
	datab => reg_a(0),
	datac => \valor_a~combout\(1),
	datad => reg_a(3),
	aclr => \reset~combout\,
	sload => VCC,
	ena => \btn_carga~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	combout => \Add1~1\,
	regout => reg_a(1));

-- Location: PIN_29,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\valor_a[0]~I\ : maxv_io
-- pragma translate_off
GENERIC MAP (
	operation_mode => "input")
-- pragma translate_on
PORT MAP (
	oe => GND,
	padio => ww_valor_a(0),
	combout => \valor_a~combout\(0));

-- Location: LC_X3_Y4_N7
\reg_a[0]\ : maxv_lcell
-- Equation(s):
-- \Add1~0\ = (reg_a(2) $ (((reg_a(1)) # (reg_a[0]))))
-- reg_a(0) = DFFEAS(\Add1~0\, GLOBAL(\clk~combout\), !GLOBAL(\reset~combout\), , \btn_carga~combout\, \valor_a~combout\(0), , , VCC)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "05fa",
	operation_mode => "normal",
	output_mode => "reg_and_comb",
	register_cascade_mode => "off",
	sum_lutc_input => "qfbk",
	synch_mode => "on")
-- pragma translate_on
PORT MAP (
	clk => \clk~combout\,
	dataa => reg_a(1),
	datac => \valor_a~combout\(0),
	datad => reg_a(2),
	aclr => \reset~combout\,
	sload => VCC,
	ena => \btn_carga~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	combout => \Add1~0\,
	regout => reg_a(0));

-- Location: LC_X5_Y4_N6
\temp_suma[0]~10\ : maxv_lcell
-- Equation(s):
-- \temp_suma[0]~10_combout\ = (\btn_suma~combout\ & (!\reset~combout\ & ((!\btn_carga~combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0022",
	operation_mode => "normal",
	output_mode => "comb_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	dataa => \btn_suma~combout\,
	datab => \reset~combout\,
	datad => \btn_carga~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	combout => \temp_suma[0]~10_combout\);

-- Location: LC_X2_Y4_N0
\temp_suma[0]\ : maxv_lcell
-- Equation(s):
-- temp_suma(0) = DFFEAS(reg_a(0) $ ((reg_b(0))), GLOBAL(\clk~combout\), VCC, , \temp_suma[0]~10_combout\, , , , )
-- \temp_suma[0]~1\ = CARRY((reg_a(0) & (reg_b(0))))
-- \temp_suma[0]~1COUT1_17\ = CARRY((reg_a(0) & (reg_b(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "6688",
	operation_mode => "arithmetic",
	output_mode => "reg_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	clk => \clk~combout\,
	dataa => reg_a(0),
	datab => reg_b(0),
	aclr => GND,
	ena => \temp_suma[0]~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => temp_suma(0),
	cout0 => \temp_suma[0]~1\,
	cout1 => \temp_suma[0]~1COUT1_17\);

-- Location: PIN_84,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\btn_corrimiento~I\ : maxv_io
-- pragma translate_off
GENERIC MAP (
	operation_mode => "input")
-- pragma translate_on
PORT MAP (
	oe => GND,
	padio => ww_btn_corrimiento,
	combout => \btn_corrimiento~combout\);

-- Location: LC_X4_Y4_N5
\reg_resultado~0\ : maxv_lcell
-- Equation(s):
-- \reg_resultado~0_combout\ = (\btn_mostrar_resta~combout\ & (((temp_resta(0))))) # (!\btn_mostrar_resta~combout\ & (!\btn_corrimiento~combout\ & (reg_resultado(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "ba10",
	operation_mode => "normal",
	output_mode => "comb_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	dataa => \btn_mostrar_resta~combout\,
	datab => \btn_corrimiento~combout\,
	datac => reg_resultado(0),
	datad => temp_resta(0),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	combout => \reg_resultado~0_combout\);

-- Location: LC_X4_Y4_N6
\reg_resultado~1\ : maxv_lcell
-- Equation(s):
-- \reg_resultado~1_combout\ = (\btn_negar~combout\ & (((reg_a(0))))) # (!\btn_negar~combout\ & (((\reg_resultado~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "f5a0",
	operation_mode => "normal",
	output_mode => "comb_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	dataa => \btn_negar~combout\,
	datac => reg_a(0),
	datad => \reg_resultado~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	combout => \reg_resultado~1_combout\);

-- Location: LC_X4_Y4_N7
\reg_resultado[0]\ : maxv_lcell
-- Equation(s):
-- reg_resultado(0) = DFFEAS((\btn_suma~combout\ & (temp_suma(0))) # (!\btn_suma~combout\ & (((\reg_resultado~1_combout\)))), GLOBAL(\clk~combout\), !GLOBAL(\reset~combout\), , , reg_resultado(0), , , \btn_carga~combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "bb88",
	operation_mode => "normal",
	output_mode => "reg_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "on")
-- pragma translate_on
PORT MAP (
	clk => \clk~combout\,
	dataa => temp_suma(0),
	datab => \btn_suma~combout\,
	datac => reg_resultado(0),
	datad => \reg_resultado~1_combout\,
	aclr => \reset~combout\,
	sload => \btn_carga~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => reg_resultado(0));

-- Location: LC_X2_Y4_N1
\temp_suma[1]\ : maxv_lcell
-- Equation(s):
-- temp_suma(1) = DFFEAS(reg_b(1) $ (reg_a(1) $ ((\temp_suma[0]~1\))), GLOBAL(\clk~combout\), VCC, , \temp_suma[0]~10_combout\, , , , )
-- \temp_suma[1]~3\ = CARRY((reg_b(1) & (!reg_a(1) & !\temp_suma[0]~1\)) # (!reg_b(1) & ((!\temp_suma[0]~1\) # (!reg_a(1)))))
-- \temp_suma[1]~3COUT1_19\ = CARRY((reg_b(1) & (!reg_a(1) & !\temp_suma[0]~1COUT1_17\)) # (!reg_b(1) & ((!\temp_suma[0]~1COUT1_17\) # (!reg_a(1)))))

-- pragma translate_off
GENERIC MAP (
	cin0_used => "true",
	cin1_used => "true",
	lut_mask => "9617",
	operation_mode => "arithmetic",
	output_mode => "reg_only",
	register_cascade_mode => "off",
	sum_lutc_input => "cin",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	clk => \clk~combout\,
	dataa => reg_b(1),
	datab => reg_a(1),
	aclr => GND,
	ena => \temp_suma[0]~10_combout\,
	cin0 => \temp_suma[0]~1\,
	cin1 => \temp_suma[0]~1COUT1_17\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => temp_suma(1),
	cout0 => \temp_suma[1]~3\,
	cout1 => \temp_suma[1]~3COUT1_19\);

-- Location: LC_X4_Y4_N0
\reg_resultado~3\ : maxv_lcell
-- Equation(s):
-- \reg_resultado~3_combout\ = (\reg_resultado[1]~2_combout\ & ((\temp_resta[0]~2_combout\ & (temp_resta(1))) # (!\temp_resta[0]~2_combout\ & ((temp_suma(1)))))) # (!\reg_resultado[1]~2_combout\ & (\temp_resta[0]~2_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "e6c4",
	operation_mode => "normal",
	output_mode => "comb_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	dataa => \reg_resultado[1]~2_combout\,
	datab => \temp_resta[0]~2_combout\,
	datac => temp_resta(1),
	datad => temp_suma(1),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	combout => \reg_resultado~3_combout\);

-- Location: LC_X4_Y4_N9
\reg_resultado[1]~5\ : maxv_lcell
-- Equation(s):
-- \reg_resultado[1]~5_combout\ = (!\btn_carga~combout\ & ((\btn_mostrar_resta~combout\) # ((\btn_corrimiento~combout\) # (!\temp_resta[0]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "3233",
	operation_mode => "normal",
	output_mode => "comb_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	dataa => \btn_mostrar_resta~combout\,
	datab => \btn_carga~combout\,
	datac => \btn_corrimiento~combout\,
	datad => \temp_resta[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	combout => \reg_resultado[1]~5_combout\);

-- Location: LC_X4_Y4_N1
\reg_resultado[1]\ : maxv_lcell
-- Equation(s):
-- reg_resultado(1) = DFFEAS((\reg_resultado[1]~2_combout\ & (((\reg_resultado~3_combout\)))) # (!\reg_resultado[1]~2_combout\ & (reg_a(0) $ (((reg_a(1) & !\reg_resultado~3_combout\))))), GLOBAL(\clk~combout\), !GLOBAL(\reset~combout\), , 
-- \reg_resultado[1]~5_combout\, , , , )

-- pragma translate_off
GENERIC MAP (
	lut_mask => "ee14",
	operation_mode => "normal",
	output_mode => "reg_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	clk => \clk~combout\,
	dataa => \reg_resultado[1]~2_combout\,
	datab => reg_a(0),
	datac => reg_a(1),
	datad => \reg_resultado~3_combout\,
	aclr => \reset~combout\,
	ena => \reg_resultado[1]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => reg_resultado(1));

-- Location: LC_X2_Y4_N2
\temp_suma[2]\ : maxv_lcell
-- Equation(s):
-- temp_suma(2) = DFFEAS(reg_a(2) $ (reg_b(2) $ ((!\temp_suma[1]~3\))), GLOBAL(\clk~combout\), VCC, , \temp_suma[0]~10_combout\, , , , )
-- \temp_suma[2]~5\ = CARRY((reg_a(2) & ((reg_b(2)) # (!\temp_suma[1]~3\))) # (!reg_a(2) & (reg_b(2) & !\temp_suma[1]~3\)))
-- \temp_suma[2]~5COUT1_21\ = CARRY((reg_a(2) & ((reg_b(2)) # (!\temp_suma[1]~3COUT1_19\))) # (!reg_a(2) & (reg_b(2) & !\temp_suma[1]~3COUT1_19\)))

-- pragma translate_off
GENERIC MAP (
	cin0_used => "true",
	cin1_used => "true",
	lut_mask => "698e",
	operation_mode => "arithmetic",
	output_mode => "reg_only",
	register_cascade_mode => "off",
	sum_lutc_input => "cin",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	clk => \clk~combout\,
	dataa => reg_a(2),
	datab => reg_b(2),
	aclr => GND,
	ena => \temp_suma[0]~10_combout\,
	cin0 => \temp_suma[1]~3\,
	cin1 => \temp_suma[1]~3COUT1_19\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => temp_suma(2),
	cout0 => \temp_suma[2]~5\,
	cout1 => \temp_suma[2]~5COUT1_21\);

-- Location: LC_X4_Y4_N2
\reg_resultado~6\ : maxv_lcell
-- Equation(s):
-- \reg_resultado~6_combout\ = (\reg_resultado[1]~2_combout\ & (!\temp_resta[0]~2_combout\)) # (!\reg_resultado[1]~2_combout\ & ((\temp_resta[0]~2_combout\ & (reg_a(1))) # (!\temp_resta[0]~2_combout\ & ((\Add1~0\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "7362",
	operation_mode => "normal",
	output_mode => "comb_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	dataa => \reg_resultado[1]~2_combout\,
	datab => \temp_resta[0]~2_combout\,
	datac => reg_a(1),
	datad => \Add1~0\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	combout => \reg_resultado~6_combout\);

-- Location: LC_X4_Y4_N3
\reg_resultado[2]\ : maxv_lcell
-- Equation(s):
-- reg_resultado(2) = DFFEAS((\reg_resultado[1]~2_combout\ & ((\reg_resultado~6_combout\ & ((temp_suma(2)))) # (!\reg_resultado~6_combout\ & (temp_resta(2))))) # (!\reg_resultado[1]~2_combout\ & (((\reg_resultado~6_combout\)))), GLOBAL(\clk~combout\), 
-- !GLOBAL(\reset~combout\), , \reg_resultado[1]~5_combout\, , , , )

-- pragma translate_off
GENERIC MAP (
	lut_mask => "f588",
	operation_mode => "normal",
	output_mode => "reg_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	clk => \clk~combout\,
	dataa => \reg_resultado[1]~2_combout\,
	datab => temp_resta(2),
	datac => temp_suma(2),
	datad => \reg_resultado~6_combout\,
	aclr => \reset~combout\,
	ena => \reg_resultado[1]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => reg_resultado(2));

-- Location: LC_X2_Y4_N3
\temp_suma[3]\ : maxv_lcell
-- Equation(s):
-- temp_suma(3) = DFFEAS(reg_a(3) $ (reg_b(3) $ ((\temp_suma[2]~5\))), GLOBAL(\clk~combout\), VCC, , \temp_suma[0]~10_combout\, , , , )
-- \temp_suma[3]~7\ = CARRY((reg_a(3) & (!reg_b(3) & !\temp_suma[2]~5\)) # (!reg_a(3) & ((!\temp_suma[2]~5\) # (!reg_b(3)))))
-- \temp_suma[3]~7COUT1_23\ = CARRY((reg_a(3) & (!reg_b(3) & !\temp_suma[2]~5COUT1_21\)) # (!reg_a(3) & ((!\temp_suma[2]~5COUT1_21\) # (!reg_b(3)))))

-- pragma translate_off
GENERIC MAP (
	cin0_used => "true",
	cin1_used => "true",
	lut_mask => "9617",
	operation_mode => "arithmetic",
	output_mode => "reg_only",
	register_cascade_mode => "off",
	sum_lutc_input => "cin",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	clk => \clk~combout\,
	dataa => reg_a(3),
	datab => reg_b(3),
	aclr => GND,
	ena => \temp_suma[0]~10_combout\,
	cin0 => \temp_suma[2]~5\,
	cin1 => \temp_suma[2]~5COUT1_21\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => temp_suma(3),
	cout0 => \temp_suma[3]~7\,
	cout1 => \temp_suma[3]~7COUT1_23\);

-- Location: LC_X4_Y4_N4
\reg_resultado[3]\ : maxv_lcell
-- Equation(s):
-- reg_resultado(3) = DFFEAS((\temp_resta[0]~2_combout\ & (((\reg_resultado~8\)))) # (!\temp_resta[0]~2_combout\ & ((\reg_resultado~8\ & (temp_suma(3))) # (!\reg_resultado~8\ & ((\Add1~1\))))), GLOBAL(\clk~combout\), !GLOBAL(\reset~combout\), , 
-- \reg_resultado[1]~5_combout\, , , , )

-- pragma translate_off
GENERIC MAP (
	lut_mask => "e3e0",
	operation_mode => "normal",
	output_mode => "reg_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	clk => \clk~combout\,
	dataa => temp_suma(3),
	datab => \temp_resta[0]~2_combout\,
	datac => \reg_resultado~8\,
	datad => \Add1~1\,
	aclr => \reset~combout\,
	ena => \reg_resultado[1]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => reg_resultado(3));

-- Location: LC_X2_Y4_N4
\temp_suma[4]\ : maxv_lcell
-- Equation(s):
-- temp_suma(4) = DFFEAS((((!\temp_suma[3]~7\))), GLOBAL(\clk~combout\), VCC, , \temp_suma[0]~10_combout\, , , , )

-- pragma translate_off
GENERIC MAP (
	cin0_used => "true",
	cin1_used => "true",
	lut_mask => "0f0f",
	operation_mode => "normal",
	output_mode => "reg_only",
	register_cascade_mode => "off",
	sum_lutc_input => "cin",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	clk => \clk~combout\,
	aclr => GND,
	ena => \temp_suma[0]~10_combout\,
	cin0 => \temp_suma[3]~7\,
	cin1 => \temp_suma[3]~7COUT1_23\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => temp_suma(4));

-- Location: LC_X3_Y4_N4
\temp_resta[4]\ : maxv_lcell
-- Equation(s):
-- temp_resta(4) = DFFEAS((((\temp_resta[3]~8\))), GLOBAL(\clk~combout\), VCC, , \temp_resta[0]~11_combout\, , , , )

-- pragma translate_off
GENERIC MAP (
	cin0_used => "true",
	cin1_used => "true",
	lut_mask => "f0f0",
	operation_mode => "normal",
	output_mode => "reg_only",
	register_cascade_mode => "off",
	sum_lutc_input => "cin",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	clk => \clk~combout\,
	aclr => GND,
	ena => \temp_resta[0]~11_combout\,
	cin0 => \temp_resta[3]~8\,
	cin1 => \temp_resta[3]~8COUT1_24\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => temp_resta(4));

-- Location: LC_X5_Y4_N1
\flag_overflow~0\ : maxv_lcell
-- Equation(s):
-- \flag_overflow~0_combout\ = (((\btn_mostrar_resta~combout\ & temp_resta(4))))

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
	datac => \btn_mostrar_resta~combout\,
	datad => temp_resta(4),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	combout => \flag_overflow~0_combout\);

-- Location: LC_X5_Y4_N2
\flag_overflow~reg0\ : maxv_lcell
-- Equation(s):
-- \flag_overflow~reg0_regout\ = DFFEAS((\btn_suma~combout\ & (temp_suma(4))) # (!\btn_suma~combout\ & (((!\btn_negar~combout\ & \flag_overflow~0_combout\)))), GLOBAL(\clk~combout\), !GLOBAL(\reset~combout\), , , , , \btn_carga~combout\, )

-- pragma translate_off
GENERIC MAP (
	lut_mask => "8b88",
	operation_mode => "normal",
	output_mode => "reg_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "on")
-- pragma translate_on
PORT MAP (
	clk => \clk~combout\,
	dataa => temp_suma(4),
	datab => \btn_suma~combout\,
	datac => \btn_negar~combout\,
	datad => \flag_overflow~0_combout\,
	aclr => \reset~combout\,
	sclr => \btn_carga~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \flag_overflow~reg0_regout\);

-- Location: LC_X5_Y4_N3
\flag_suma~reg0\ : maxv_lcell
-- Equation(s):
-- \flag_suma~reg0_regout\ = DFFEAS(((\btn_suma~combout\ & ((!\btn_carga~combout\)))), GLOBAL(\clk~combout\), !GLOBAL(\reset~combout\), , , , , , )

-- pragma translate_off
GENERIC MAP (
	lut_mask => "00cc",
	operation_mode => "normal",
	output_mode => "reg_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "off")
-- pragma translate_on
PORT MAP (
	clk => \clk~combout\,
	datab => \btn_suma~combout\,
	datad => \btn_carga~combout\,
	aclr => \reset~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \flag_suma~reg0_regout\);

-- Location: LC_X5_Y4_N5
\flag_resta~reg0\ : maxv_lcell
-- Equation(s):
-- \flag_resta~reg0_regout\ = DFFEAS(((!\btn_negar~combout\ & (\btn_mostrar_resta~combout\ & !\btn_suma~combout\))), GLOBAL(\clk~combout\), !GLOBAL(\reset~combout\), , , , , \btn_carga~combout\, )

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0030",
	operation_mode => "normal",
	output_mode => "reg_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "on")
-- pragma translate_on
PORT MAP (
	clk => \clk~combout\,
	datab => \btn_negar~combout\,
	datac => \btn_mostrar_resta~combout\,
	datad => \btn_suma~combout\,
	aclr => \reset~combout\,
	sclr => \btn_carga~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \flag_resta~reg0_regout\);

-- Location: LC_X5_Y4_N4
\flag_negar~reg0\ : maxv_lcell
-- Equation(s):
-- \flag_negar~reg0_regout\ = DFFEAS((((\btn_negar~combout\ & !\btn_suma~combout\))), GLOBAL(\clk~combout\), !GLOBAL(\reset~combout\), , , , , \btn_carga~combout\, )

-- pragma translate_off
GENERIC MAP (
	lut_mask => "00f0",
	operation_mode => "normal",
	output_mode => "reg_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "on")
-- pragma translate_on
PORT MAP (
	clk => \clk~combout\,
	datac => \btn_negar~combout\,
	datad => \btn_suma~combout\,
	aclr => \reset~combout\,
	sclr => \btn_carga~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \flag_negar~reg0_regout\);

-- Location: LC_X5_Y4_N0
\flag_corrimiento~reg0\ : maxv_lcell
-- Equation(s):
-- \flag_corrimiento~reg0_regout\ = DFFEAS((!\btn_mostrar_resta~combout\ & (!\btn_negar~combout\ & (\btn_corrimiento~combout\ & !\btn_suma~combout\))), GLOBAL(\clk~combout\), !GLOBAL(\reset~combout\), , , , , \btn_carga~combout\, )

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010",
	operation_mode => "normal",
	output_mode => "reg_only",
	register_cascade_mode => "off",
	sum_lutc_input => "datac",
	synch_mode => "on")
-- pragma translate_on
PORT MAP (
	clk => \clk~combout\,
	dataa => \btn_mostrar_resta~combout\,
	datab => \btn_negar~combout\,
	datac => \btn_corrimiento~combout\,
	datad => \btn_suma~combout\,
	aclr => \reset~combout\,
	sclr => \btn_carga~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \flag_corrimiento~reg0_regout\);

-- Location: PIN_95,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
\resultado[0]~I\ : maxv_io
-- pragma translate_off
GENERIC MAP (
	operation_mode => "output")
-- pragma translate_on
PORT MAP (
	datain => reg_resultado(0),
	oe => VCC,
	padio => ww_resultado(0));

-- Location: PIN_96,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
\resultado[1]~I\ : maxv_io
-- pragma translate_off
GENERIC MAP (
	operation_mode => "output")
-- pragma translate_on
PORT MAP (
	datain => reg_resultado(1),
	oe => VCC,
	padio => ww_resultado(1));

-- Location: PIN_97,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
\resultado[2]~I\ : maxv_io
-- pragma translate_off
GENERIC MAP (
	operation_mode => "output")
-- pragma translate_on
PORT MAP (
	datain => reg_resultado(2),
	oe => VCC,
	padio => ww_resultado(2));

-- Location: PIN_98,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
\resultado[3]~I\ : maxv_io
-- pragma translate_off
GENERIC MAP (
	operation_mode => "output")
-- pragma translate_on
PORT MAP (
	datain => reg_resultado(3),
	oe => VCC,
	padio => ww_resultado(3));

-- Location: PIN_100,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
\flag_overflow~I\ : maxv_io
-- pragma translate_off
GENERIC MAP (
	operation_mode => "output")
-- pragma translate_on
PORT MAP (
	datain => \flag_overflow~reg0_regout\,
	oe => VCC,
	padio => ww_flag_overflow);

-- Location: PIN_85,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
\flag_suma~I\ : maxv_io
-- pragma translate_off
GENERIC MAP (
	operation_mode => "output")
-- pragma translate_on
PORT MAP (
	datain => \flag_suma~reg0_regout\,
	oe => VCC,
	padio => ww_flag_suma);

-- Location: PIN_82,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
\flag_resta~I\ : maxv_io
-- pragma translate_off
GENERIC MAP (
	operation_mode => "output")
-- pragma translate_on
PORT MAP (
	datain => \flag_resta~reg0_regout\,
	oe => VCC,
	padio => ww_flag_resta);

-- Location: PIN_90,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
\flag_negar~I\ : maxv_io
-- pragma translate_off
GENERIC MAP (
	operation_mode => "output")
-- pragma translate_on
PORT MAP (
	datain => \flag_negar~reg0_regout\,
	oe => VCC,
	padio => ww_flag_negar);

-- Location: PIN_91,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
\flag_corrimiento~I\ : maxv_io
-- pragma translate_off
GENERIC MAP (
	operation_mode => "output")
-- pragma translate_on
PORT MAP (
	datain => \flag_corrimiento~reg0_regout\,
	oe => VCC,
	padio => ww_flag_corrimiento);
END structure;


