library IEEE;
use IEEE.std_logic_1164.all;

entity dec_hex is 
port(
    entrada_binaria  : in std_logic_vector(3 downto 0); 
    salida_segmentos : out std_logic_vector(6 downto 0) 
);
end entity dec_hex; 

architecture comportamiento of dec_hex is
begin
    process(entrada_binaria)
    begin
        case entrada_binaria is
            when "0000" => salida_segmentos <= "0111111";
            when "0001" => salida_segmentos <= "0000110";
            when "0010" => salida_segmentos <= "1011011";
            when "0011" => salida_segmentos <= "1001111";
            when "0100" => salida_segmentos <= "1100110";
            when "0101" => salida_segmentos <= "1101101";
            when "0110" => salida_segmentos <= "1111101";
            when "0111" => salida_segmentos <= "1000111";
            when "1000" => salida_segmentos <= "1111111";
            when "1001" => salida_segmentos <= "1100111";
            when "1010" => salida_segmentos <= "1110111";
            when "1011" => salida_segmentos <= "1111100";
            when "1100" => salida_segmentos <= "0111001";
            when "1101" => salida_segmentos <= "1011110";
            when "1110" => salida_segmentos <= "1111001";
            when "1111" => salida_segmentos <= "1110001";
            when others => salida_segmentos <= "0000000";
        end case;
    end process;
end architecture;