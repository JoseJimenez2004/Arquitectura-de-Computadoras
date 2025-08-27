LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY alu IS
    PORT(
        op1 : IN std_logic_vector(1 DOWNTO 0); -- Entrada 1 de 2 bits
        op2 : IN std_logic_vector(1 DOWNTO 0); -- Entrada 2 de 2 bits
        proceso : IN std_logic_vector(1 DOWNTO 0); -- Señal de selección de operación
        res : OUT std_logic_vector(1 DOWNTO 0) -- Salida de 2 bits
    );
END alu;

ARCHITECTURE synth OF alu IS
    SIGNAL a, b : UNSIGNED(op1'RANGE);
    SIGNAL c : UNSIGNED(res'RANGE);
BEGIN
    PROCESS (a, b, proceso)
    BEGIN
        CASE proceso IS
            WHEN "00" => c <= RESIZE((a xor "00"), c'RANGE);
            WHEN "01" => c <= RESIZE((a xor b), c'RANGE);
            WHEN "10" => c <= RESIZE((a xor (not b)), c'RANGE);
            WHEN "11" => c <= RESIZE((a OR "11"), c'RANGE);
            WHEN OTHERS => null;
        END CASE;
    END PROCESS;

    a <= UNSIGNED(op1);
    b <= UNSIGNED(op2);
    res <= std_logic_vector(c);
END synth;