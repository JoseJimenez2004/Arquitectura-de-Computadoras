LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;

ENTITY ram IS
    PORT (
        H     : IN STD_LOGIC;
        A     : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
        RW    : IN STD_LOGIC;
        D     : INOUT STD_LOGIC_VECTOR(3 DOWNTO 0);
        LEDS  : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
    );
END ENTITY ram;

ARCHITECTURE MEM_RAM OF ram IS
    SIGNAL CB0 : STD_LOGIC_VECTOR(3 DOWNTO 0);
    SIGNAL CB1 : STD_LOGIC_VECTOR(3 DOWNTO 0);
    SIGNAL CB2 : STD_LOGIC_VECTOR(3 DOWNTO 0);
    SIGNAL CB3 : STD_LOGIC_VECTOR(3 DOWNTO 0);
BEGIN

    PROCESS(H, A, RW)
    BEGIN
        IF (H = '1') THEN
            IF (RW = '1') THEN  -- Lectura
                CASE A IS
                    WHEN "00" => D <= CB0;
                    WHEN "01" => D <= CB1;
                    WHEN "10" => D <= CB2;
                    WHEN OTHERS => D <= CB3;
                END CASE;
                LEDS <= D;
            ELSE  -- Escritura
                CASE A IS
                    WHEN "00" => CB0 <= D;
                    WHEN "01" => CB1 <= D;
                    WHEN "10" => CB2 <= D;
                    WHEN OTHERS => CB3 <= D;
                END CASE;
                D <= (others => 'Z');
            END IF;
        ELSE
            D <= (others => 'Z');
        END IF;
    END PROCESS;

END ARCHITECTURE MEM_RAM;
