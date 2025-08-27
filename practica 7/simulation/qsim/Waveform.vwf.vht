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

-- *****************************************************************************
-- This file contains a Vhdl test bench with test vectors .The test vectors     
-- are exported from a vector file in the Quartus Waveform Editor and apply to  
-- the top level entity of the current Quartus project .The user can use this   
-- testbench to simulate his design using a third-party simulation tool .       
-- *****************************************************************************
-- Generated on "06/24/2025 07:29:47"
                                                             
-- Vhdl Test Bench(with test vectors) for design  :          ram
-- 
-- Simulation tool : 3rd Party
-- 

LIBRARY ieee;                                               
USE ieee.std_logic_1164.all;                                

ENTITY ram_vhd_vec_tst IS
END ram_vhd_vec_tst;
ARCHITECTURE ram_arch OF ram_vhd_vec_tst IS
-- constants                                                 
-- signals                                                   
SIGNAL A : STD_LOGIC_VECTOR(1 DOWNTO 0);
SIGNAL D : STD_LOGIC_VECTOR(3 DOWNTO 0);
SIGNAL H : STD_LOGIC;
SIGNAL LEDS : STD_LOGIC_VECTOR(3 DOWNTO 0);
SIGNAL RW : STD_LOGIC;
COMPONENT ram
	PORT (
	A : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
	D : BUFFER STD_LOGIC_VECTOR(3 DOWNTO 0);
	H : IN STD_LOGIC;
	LEDS : BUFFER STD_LOGIC_VECTOR(3 DOWNTO 0);
	RW : IN STD_LOGIC
	);
END COMPONENT;
BEGIN
	i1 : ram
	PORT MAP (
-- list connections between master ports and signals
	A => A,
	D => D,
	H => H,
	LEDS => LEDS,
	RW => RW
	);
-- A[1]
t_prcs_A_1: PROCESS
BEGIN
	A(1) <= '1';
WAIT;
END PROCESS t_prcs_A_1;
-- A[0]
t_prcs_A_0: PROCESS
BEGIN
	A(0) <= '1';
WAIT;
END PROCESS t_prcs_A_0;
-- D[3]
t_prcs_D_3: PROCESS
BEGIN
	D(3) <= '0';
WAIT;
END PROCESS t_prcs_D_3;
-- D[2]
t_prcs_D_2: PROCESS
BEGIN
	D(2) <= '0';
WAIT;
END PROCESS t_prcs_D_2;
-- D[1]
t_prcs_D_1: PROCESS
BEGIN
	D(1) <= '0';
WAIT;
END PROCESS t_prcs_D_1;
-- D[0]
t_prcs_D_0: PROCESS
BEGIN
	D(0) <= '0';
WAIT;
END PROCESS t_prcs_D_0;

-- H
t_prcs_H: PROCESS
BEGIN
	H <= '1';
WAIT;
END PROCESS t_prcs_H;

-- RW
t_prcs_RW: PROCESS
BEGIN
	RW <= '1';
WAIT;
END PROCESS t_prcs_RW;
END ram_arch;
