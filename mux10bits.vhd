library ieee;
use ieee.std_logic_1164.all;

entity mux10bits is
port(    sel: in std_logic;
	x, y: in std_logic_vector(9 downto 0);
	saida: out std_logic_vector(9 downto 0)

	);
end mux10bits;

architecture rtl of mux10bits is 
begin
    saida <= x when sel = '1' else    
             Y  when sel = '0';
end rtl;