library ieee;
use ieee.std_logic_1164.all;

entity mux7bits is
port(sel: in std_logic;
	x, y: in std_logic_vector(6 downto 0);
	saida: out std_logic_vector(6 downto 0)

	);
end mux7bits;

architecture rtl of mux7bits is 
begin
    saida <= x when sel = '1' else    
             Y  when sel = '0';
end rtl;