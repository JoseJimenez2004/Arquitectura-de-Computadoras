LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.STD_LOGIC_ARITH.ALL;
USE IEEE.STD_LOGIC_UNSIGNED.ALL;

ENTITY Practica2 IS
    PORT (
        r1 : IN STD_LOGIC_VECTOR (3 DOWNTO 0);  -- Minuendo
        r0 : IN STD_LOGIC_VECTOR (3 DOWNTO 0);  -- Sustraendo
        r2 : OUT STD_LOGIC_VECTOR (3 DOWNTO 0)  -- Resultado de la resta
    );
END Practica2;

ARCHITECTURE resta OF Practica2 IS
BEGIN
    PROCESS (r1, r0)
    BEGIN
        -- Realiza la resta directamente usando operadores aritméticos
        r2 <= r1 - r0;
    END PROCESS;
END resta;
