library IEEE;
use IEEE.Std_Logic_1164.all;

entity dec7seg is
port (
	G: in std_logic_vector(3 downto 0);
	S: out std_logic_vector(6 downto 0)
);
end dec7seg;

architecture Dec_arch of dec7seg is
begin
S <= "1000000" when G = "0000" else -- 0  
    "1111001" when G = "0001" else -- 1  
    "0100100" when G = "0010" else -- 2  
    "0110000" when G = "0011" else -- 3  
    "0011001" when G = "0100" else -- 4  
    "1010010" when G = "0101" else -- 5  
    "0000010" when G = "0110" else -- 6  
    "1111000" when G = "0111" else -- 7  
    "0000000" when G = "1000" else -- 8  
    "0010000" when G = "1001" else -- 9  
    "0001000" when G = "1010" else -- A (10)  
    "0000011" when G = "1011" else -- B (11)  
    "1000110" when G = "1100" else -- C (12)  
    "0100001" when G = "1101" else -- D (13)  
    "0000110" when G = "1110" else -- E (14)  
    "0001110" when G = "1111" else -- F (15)

    

     "1111111"; -- Entrada inválida
end Dec_arch;
