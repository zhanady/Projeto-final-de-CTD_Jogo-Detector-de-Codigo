library ieee;
use ieee.std_logic_1164.all;
entity reg10 is port (
	CLK, EN, RST: in std_logic;	
	D: in std_logic_vector(9 downto 0);
	Q: out std_logic_vector(9 downto 0));
end reg10;
architecture behv of reg10 is
begin
	process(CLK, RST)
	begin
	    if(RST = '1') then
	        Q <= "0000000000";
		elsif (CLK'event and CLK = '1') then
            if (EN = '1') then 
                Q <= D;
            end if;
		end if;
	end process;
end behv;
