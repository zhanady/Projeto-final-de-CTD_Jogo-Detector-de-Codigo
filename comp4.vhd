library ieee;
use ieee.std_logic_1164.all;

entity comp4 is
    port(
        outsoma: in std_logic_vector(3 downto 0);
        swerro: out std_logic
    );
end comp4;

architecture rtl of comp4 is
begin

    swerro <= '0' when outsoma = "0100"
            else '1';
    --process(outsoma)
    --begin
        --if (outsoma(0) = '1') and (outsoma(1) = '1') and (outsoma(2) = '1') and (outsoma(3) = '1') then
          --  swerro <= '0';
        --else
          --  swerro <= '1';
        --end if;
    --end process;
end rtl;
