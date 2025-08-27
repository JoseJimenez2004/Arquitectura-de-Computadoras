LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;

ENTITY ram IS
  PORT (
    RESET  : IN    STD_LOGIC;
    H      : IN    STD_LOGIC;
    SW_OR  : IN    STD_LOGIC;
    RW     : IN    STD_LOGIC;
    A      : IN    STD_LOGIC_VECTOR(1 DOWNTO 0);
    R0      : IN    STD_LOGIC_VECTOR(2 DOWNTO 0);
    R1      : IN    STD_LOGIC_VECTOR(2 DOWNTO 0);  -- corregido: de y → Y
    C      : IN    STD_LOGIC_VECTOR(1 DOWNTO 0);
    LEDS_OP   : OUT   STD_LOGIC_VECTOR(2 DOWNTO 0);
    LEDS_RAM   : OUT   STD_LOGIC_VECTOR(2 DOWNTO 0)
  );
END ENTITY ram;

ARCHITECTURE MEM_RAM OF ram IS
  SIGNAL CB0 : STD_LOGIC_VECTOR(2 DOWNTO 0);
  SIGNAL CB1 : STD_LOGIC_VECTOR(2 DOWNTO 0);
  SIGNAL CB2 : STD_LOGIC_VECTOR(2 DOWNTO 0);
  SIGNAL CB3 : STD_LOGIC_VECTOR(2 DOWNTO 0);
  
  SIGNAL D : STD_LOGIC_VECTOR(2 DOWNTO 0);

BEGIN

  PROCESS(RESET, H, SW_OR, C, RW, A)
  BEGIN
    IF (RESET = '1') THEN
      CB0  <= "000";
      CB1  <= "000";
      CB2  <= "000";
      CB3  <= "000";
      D    <= (others => 'Z');
      LEDS_OP <= (others => '0');
      LEDS_RAM <= (others => '0');

    ELSIF (H = '0') THEN  -- H habilita la memoria (activo en bajo)

      -- Modo especial: puntos de control
      IF (SW_OR = '1') THEN
        -- Operación según C
        CASE C IS
          WHEN "00"    => D <= R0 OR R1; 	LEDS_OP <= R0 OR R1;
          WHEN "01"    => D <= R0; 			LEDS_OP <= R0;
          WHEN "10"    => D <= R1;  		LEDS_OP <= R1;
          WHEN OTHERS  => D <= NOT R0; 	LEDS_OP <= NOT R0;
        END CASE;

      -- Modo normal: lectura / escritura
      ELSE
        IF (RW = '1') THEN  -- Lectura
          CASE A IS
            WHEN "00"    => LEDS_RAM <= CB0;
            WHEN "01"    => LEDS_RAM <= CB1;
            WHEN "10"    => LEDS_RAM <= CB2;
            WHEN OTHERS  => LEDS_RAM <= CB3;
          END CASE;
        ELSE  -- Escritura
          CASE A IS
            WHEN "00"    => CB0 <= D;
            WHEN "01"    => CB1 <= D;
            WHEN "10"    => CB2 <= D;
            WHEN OTHERS  => CB3 <= D;
          END CASE;
          D <= (others => 'Z');
        END IF;
      END IF;

    ELSE  -- Si H está deshabilitado
      D <= (others => 'Z');
    END IF;
  END PROCESS;

END ARCHITECTURE MEM_RAM;