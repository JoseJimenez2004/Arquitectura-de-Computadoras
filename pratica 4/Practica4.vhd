library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Practica4 is
    Port ( 
        X      : in STD_LOGIC_VECTOR(3 downto 0);
        Y      : in STD_LOGIC_VECTOR(3 downto 0);
        SEL    : in STD_LOGIC_VECTOR(2 downto 0);
        R      : out STD_LOGIC_VECTOR(3 downto 0);
        Z_flag : out STD_LOGIC;
        N_flag : out STD_LOGIC;
        C_flag : out STD_LOGIC;
        V_flag : out STD_LOGIC
    );
end Practica4;

architecture Behavioral of Practica4 is
    signal result_temp     : STD_LOGIC_VECTOR(4 downto 0) := (others => '0');
    signal result_temp_neg : STD_LOGIC_VECTOR(4 downto 0) := (others => '0');

    signal x_unsigned, y_unsigned : unsigned(4 downto 0);
    signal x_signed, y_signed     : signed(4 downto 0);
    signal r_signed               : signed(4 downto 0);
begin

    x_unsigned <= unsigned('0' & X);
    y_unsigned <= unsigned('0' & Y);
    x_signed   <= signed('0' & X);
    y_signed   <= signed('0' & Y);

    process(X, Y, SEL)
    begin
        -- Reset temp results
        result_temp     <= (others => '0');
        result_temp_neg <= (others => '0');

        case SEL is
            when "000" =>
                result_temp <= std_logic_vector(x_unsigned);
            when "001" =>
                result_temp <= std_logic_vector(x_unsigned + 1);
            when "010" =>
                result_temp <= std_logic_vector(x_unsigned + y_unsigned);
            when "011" =>
                result_temp <= std_logic_vector(x_unsigned + y_unsigned + 1);
            when "100" =>
                result_temp_neg <= std_logic_vector(x_signed - y_signed - 1);
            when "101" =>
                result_temp_neg <= std_logic_vector(x_signed - y_signed);
            when "110" =>
                result_temp_neg <= std_logic_vector(x_signed - 1);
            when "111" =>
                result_temp <= std_logic_vector(x_unsigned);  -- NOP
            when others =>
                result_temp <= (others => '0');
        end case;
    end process;

    process(result_temp, result_temp_neg, SEL, x_signed, y_signed)
    begin
        if result_temp /= "00000" then
            R <= result_temp(3 downto 0);
            if result_temp(3 downto 0) = "0000" then
					 Z_flag <= '1';
				else
					 Z_flag <= '0';
				end if;

            N_flag <= '0';  -- No aplica en sin signo
            C_flag <= result_temp(4);

            r_signed <= signed(result_temp);
            if (SEL = "010" or SEL = "011") then
                if (x_signed(4) = y_signed(4)) and (x_signed(4) /= r_signed(4)) then
                    V_flag <= '1';
                else
                    V_flag <= '0';
                end if;
            else
                V_flag <= '0';
            end if;

        elsif result_temp_neg /= "00000" then
            R <= result_temp_neg(3 downto 0);
            if result_temp_neg(3 downto 0) = "0000" then
					 Z_flag <= '1';
				else
					 Z_flag <= '0';
				end if;

            N_flag <= result_temp_neg(4);
            C_flag <= '0';  -- opcional, no aplica en restas con signo

            r_signed <= signed(result_temp_neg);
            if (SEL = "100" or SEL = "101" or SEL = "110") then
                if (x_signed(4) /= y_signed(4)) and (x_signed(4) /= r_signed(4)) then
                    V_flag <= '1';
                else
                    V_flag <= '0';
                end if;
            else
                V_flag <= '0';
            end if;

        else
            R      <= (others => '0');
            Z_flag <= '1';
            N_flag <= '0';
            C_flag <= '0';
            V_flag <= '0';
        end if;
    end process;

end Behavioral;