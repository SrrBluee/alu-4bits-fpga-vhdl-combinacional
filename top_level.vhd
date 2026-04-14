library IEEE;
use IEEE.std_logic_1164.all;

entity top_level is
port(
    A_dips         : in std_logic_vector(3 downto 0);
    B_dips         : in std_logic_vector(3 downto 0);
    SelectALU_dips : in std_logic_vector(1 downto 0);
    
    Disp_1         : out std_logic_vector(6 downto 0);
    Disp_2         : out std_logic_vector(6 downto 0)
);
end entity;

architecture estructural of top_level is

    component ALU is 
    port(
        A        : in std_logic_vector(3 downto 0);
        B        : in std_logic_vector(3 downto 0);
        Res      : out std_logic_vector(4 downto 0);
        selector : in std_logic_vector(1 downto 0)
    );
    end component;

    component dec_hex is
    port(
        entrada_binaria  : in std_logic_vector(3 downto 0); 
        salida_segmentos : out std_logic_vector(6 downto 0) 
    );
    end component;
    
    component dec_acarreo is
    port(
        ent : in std_logic;
        sal : out std_logic_vector(6 downto 0)
    );
    end component;


    signal cable_interno_res : std_logic_vector(4 downto 0);

begin

    Organo_Matematica : ALU 
    port map (
        A        => A_dips,         
        B        => B_dips,         
        selector => SelectALU_dips,  
        Res      => cable_interno_res 
    decodificador_principal : dec_hex
    port map ( 
        entrada_binaria  => cable_interno_res(3 downto 0), 
    );
    
    decodificador_secundario : dec_acarreo
    port map(
        ent => cable_interno_res(4),               
        sal => Disp_2
    );

end architecture;
