library IEEE;
use IEEE.std_logic_1164.all;

entity dec_acarreo is 
port(
    ent : in std_logic;
    sal : out std_logic_vector(6 downto 0)
);
end entity;

architecture implementacion of dec_acarreo is
begin
    process(ent)
    begin
        if ent = '1' then  
            sal <= "0110000"; 
        else 
            sal <= "0000000";
        end if;
    end process;
end architecture;