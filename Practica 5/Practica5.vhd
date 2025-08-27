library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Practica5 is
    port(
        clk: in std_logic;
        rs: in std_logic_vector(3 downto 0);
        rt: in std_logic_vector(3 downto 0);
        f1: in std_logic;
        f2: in std_logic;
        f3: in std_logic;
        salida: out std_logic;
        rd: out std_logic_vector(3 downto 0);
        display: out std_logic_vector(6 downto 0);
        X: out std_logic;
        Y: out std_logic
    );
end Practica5;

architecture behavioral of Practica5 is
    constant FUNCT_ADD : std_logic_vector(3 downto 0) := "0001";
    constant FUNCT_SUB : std_logic_vector(3 downto 0) := "0010";

    signal contador: integer range 0 to 50000000 := 0;
    signal clk_aux: std_logic := '0';
    signal rd_temp: std_logic_vector(3 downto 0) := "0000";
    signal funct: std_logic_vector(3 downto 0) := "0000";
    signal op: std_logic_vector(3 downto 0) := "0010";

    signal contador_display: integer range 0 to 5 := 0;
    signal valor_display: std_logic_vector(3 downto 0) := "0000";
    signal salida_display: std_logic_vector(6 downto 0) := "0111111";
begin
    -- Divisor de frecuencia para generar clk_aux más lento (~1 Hz)
    divisor_frecuencia: process(clk) 
    begin
        if rising_edge(clk) then
            if (contador = 50000000) then
                clk_aux <= not clk_aux;
                contador <= 0;
            else
                contador <= contador + 1;
            end if;
        end if;    
    end process;

    salida <= clk_aux;  -- Salida del reloj dividido (para depuración)
    X <= '1';  -- Activación constante (puedes ajustar según tu circuito)
    Y <= '1';

    -- Proceso de operaciones aritméticas (suma/resta)
    operaciones: process(clk_aux)
    begin
        if rising_edge(clk_aux) then
            if f1 = '1' and f2 = '0' then
                rd_temp <= std_logic_vector(unsigned(rs) + unsigned(rt));
                funct <= FUNCT_SUB;
				elsif f2 = '1' and f1 = '0' then
                rd_temp <= std_logic_vector(unsigned(rs) - unsigned(rt));
                funct <= FUNCT_ADD;
                
            end if;
        end if;
    end process;

    rd <= rd_temp;

    -- Control del contador del display, se incrementa solo cuando f3 está activo
    display_control: process(clk_aux)
    begin
        if rising_edge(clk_aux) then
            if f3 = '1' then
                if contador_display = 5 then
                    contador_display <= 0;
                else
                    contador_display <= contador_display + 1;
                end if;
            end if;
        end if;
    end process;

    -- Mux para seleccionar qué valor mostrar en el display
    Asignacion_display: process(contador_display, rs, rt, rd_temp, funct, op)
    begin
        case contador_display is
            when 0 => valor_display <= funct;
            when 1 => valor_display <= "0000"; -- shamt no utilizado
            when 2 => valor_display <= rd_temp;
            when 3 => valor_display <= rt;
            when 4 => valor_display <= rs;
            when 5 => valor_display <= "0000";
            when others => valor_display <= "0000";
        end case;
    end process;

    -- Codificación a display de 7 segmentos
    Mostrar_Display: process(valor_display)
    begin
        case valor_display is
            when "0000" => salida_display <= "0111111"; -- 0
            when "0001" => salida_display <= "0000110"; -- 1
            when "0010" => salida_display <= "1011011"; -- 2
            when "0011" => salida_display <= "1001111"; -- 3
            when "0100" => salida_display <= "1100110"; -- 4
            when "0101" => salida_display <= "1101101"; -- 5
            when "0110" => salida_display <= "1111101"; -- 6
            when "0111" => salida_display <= "0000111"; -- 7
            when "1000" => salida_display <= "1111111"; -- 8
            when "1001" => salida_display <= "1101111"; -- 9
            when "1010" => salida_display <= "1110111"; -- A
            when "1011" => salida_display <= "1111100"; -- B
            when "1100" => salida_display <= "0111001"; -- C
            when "1101" => salida_display <= "1011110"; -- D
            when "1110" => salida_display <= "1111001"; -- E
            when "1111" => salida_display <= "1110001"; -- F
            when others => salida_display <= "0111111";
        end case;
    end process;

    display <= salida_display;

end behavioral;
