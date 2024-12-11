library ieee;
use ieee.std_logic_1164.all;
entity reg8 is port (
	CLK, EN, RST: in std_logic;	
	D: in std_logic_vector(7 downto 0);
	Q: out std_logic_vector(7 downto 0));
end reg8;
architecture behv of reg8 is
begin
	process(CLK, RST)
	begin
	    if(RST = '1') then
	        Q <= "00000000";
		elsif (CLK'event and CLK = '1') then
            if (EN = '1') then 
                Q <= D;
            end if;
		end if;
	end process;
end behv;
