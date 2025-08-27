library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity BORRAR is
    Port (
        a   : in  STD_LOGIC_VECTOR(1 downto 0);
        b   : in  STD_LOGIC_VECTOR(1 downto 0);
        sel : in  STD_LOGIC_VECTOR(1 downto 0);
        y   : out STD_LOGIC_VECTOR(1 downto 0)
    );
end BORRAR;

architecture Behavioral of BORRAR is
begin
    process(a, b, sel)
    begin
        case sel is
            when "00" => y <= a XOR "00";  -- a XOR 0
            when "01" => y <= a XOR b;     -- a XOR b
            when "10" => y <= a XOR (not b); -- a XOR (NOT b)
            when "11" => y <= not a ;   -- a OR "11"
            when others => y <= "00";      -- Default case
        end case;
    end process;
end Behavioral;
