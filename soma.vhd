library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.std_logic_unsigned.all;

entity soma is
    port (
        X: in std_logic_vector(9 downto 0);
        Y: out std_logic_vector(3 downto 0)
    );
end soma;

architecture c22 of soma is
    signal somado: std_logic_vector(3 downto 0) := "0000";
begin
    Y <= ("000" & X(0)) + ("000" & X(1)) + ("000" & X(2)) + ("000" & X(3)) + ("000" & X(4)) + ("000" & X(5)) + ("000" & X(6)) + ("000" & X(7)) + ("000" & X(8)) + ("000" & X(9));
    -- Atribui o valor de `somado` à saída
end c22;
