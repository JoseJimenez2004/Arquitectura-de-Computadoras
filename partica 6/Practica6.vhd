library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Practica6 is
    Port (
        Entrada : in STD_LOGIC;
        RW      : in STD_LOGIC; -- 0: escritura, 1: lectura
        Selector: in STD_LOGIC;
        Salida  : out STD_LOGIC
    );
end Practica6;

architecture Behavioral of Practica6 is
    signal Q : STD_LOGIC := '0'; -- Almacena el bit
begin
    process(Entrada, RW, Selector)
    begin
        if (Selector = '1') then
            if (RW = '0') then -- Escritura
                Q <= Entrada;
            end if;
        end if;

        -- Salida habilitada solo si RW=1 (lectura) y Selector=1
        if (RW = '1' and Selector = '1') then
            Salida <= Q;
        else
            Salida <= 'Z'; -- Alta impedancia si no se está leyendo
        end if;
    end process;
end Behavioral;
