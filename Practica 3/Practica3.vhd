library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Practica3 is
    Port ( 
        clk, reset : in STD_LOGIC;
        btn_carga, btn_suma, btn_negar, btn_mostrar_resta, btn_corrimiento : in STD_LOGIC;
        valor_a, valor_b : in STD_LOGIC_VECTOR(3 downto 0);
        resultado : out STD_LOGIC_VECTOR(3 downto 0); -- 4 bits para la suma
        flag_overflow, flag_suma, flag_resta, flag_negar, flag_corrimiento : out STD_LOGIC
    );
end Practica3;

architecture Behavioral of Practica3 is
    signal reg_a, reg_b : STD_LOGIC_VECTOR(3 downto 0) := (others => '0');
    signal reg_resultado : STD_LOGIC_VECTOR(3 downto 0) := (others => '0');
    signal temp_suma, temp_resta : UNSIGNED(4 downto 0); -- 5 bits para detectar desbordamiento
begin
    process(clk, reset)
    begin
        if reset = '1' then
            reg_a <= (others => '0');
            reg_b <= (others => '0');
            reg_resultado <= (others => '0');
            flag_overflow <= '0';
            flag_suma <= '0';
            flag_resta <= '0';
            flag_negar <= '0';
            flag_corrimiento <= '0';
        elsif rising_edge(clk) then
            -- Se limpian las banderas en cada ciclo de reloj
            flag_overflow <= '0';
            flag_suma <= '0';
            flag_resta <= '0';
            flag_negar <= '0';
            flag_corrimiento <= '0';

            if btn_carga = '1' then
                reg_a <= valor_a;
                reg_b <= valor_b;

            elsif btn_suma = '1' then
                temp_suma <= ("0" & UNSIGNED(reg_a)) + ("0" & UNSIGNED(reg_b)); -- Se extiende con '0' para evitar signo
                reg_resultado <= STD_LOGIC_VECTOR(temp_suma(3 downto 0)); -- Solo los 4 bits menos significativos
                flag_overflow <= temp_suma(4); -- Detecta si hubo desbordamiento
                flag_suma <= '1';

            elsif btn_negar = '1' then
                reg_resultado <= STD_LOGIC_VECTOR(-SIGNED(reg_a)); -- Complemento a dos
                flag_negar <= '1';

            elsif btn_mostrar_resta = '1' then
                temp_resta <= ("0" & UNSIGNED(reg_a)) - ("0" & UNSIGNED(reg_b));
                reg_resultado <= STD_LOGIC_VECTOR(temp_resta(3 downto 0)); -- Solo los 4 bits menos significativos
                flag_overflow <= temp_resta(4); -- Detecta si hubo desbordamiento
                flag_resta <= '1';

            elsif btn_corrimiento = '1' then
                reg_resultado <= reg_a(2 downto 0) & '0'; -- Corrimiento a la izquierda (multiplicación por 2)
                flag_corrimiento <= '1';
            end if;
        end if;
    end process;

    resultado <= reg_resultado;
end Behavioral;
