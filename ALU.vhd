library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all; 

entity ALU is 
port(
    A        : in std_logic_vector(3 downto 0);
    B        : in std_logic_vector(3 downto 0);
    Res      : out std_logic_vector(4 downto 0);
    selector : in std_logic_vector(1 downto 0)
);
end entity;

architecture logica of ALU is  
begin
    process(A,B,selector)
    begin
        case selector is
            when "00" => Res <= std_logic_vector( unsigned("0" & A) + unsigned("0" & B) );
            when "01" => Res <= std_logic_vector( unsigned("0" & A) - unsigned("0" & B) ); 
            when "10" => Res <= "0" & (A and B);
            when "11" => Res <= "0" & (A or B);
            when others => Res <= "00000";
        end case;
    end process;
end architecture;