library ieee;
use ieee.std_logic_1164.all;

entity comp is
port(
	Code, UserTry: in std_logic_vector(9 downto 0);
	OutputAcertos: out std_logic_vector(9 downto 0));
	
end comp;

architecture rtl of comp is
signal outAcertos: std_logic_vector(9 downto 0):= "0000000000";
begin
    

    OutputAcertos <= Code and UserTry;


end rtl;