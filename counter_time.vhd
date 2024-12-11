library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity counter_time is
port( R: in std_logic;
	  E: in std_logic;
	  Level_time: in std_logic_vector(3 downto 0); --TEMPO ESCOLHIDO PELO JOGADOR INICIO DO JOGO
	  clock: in std_logic;
	  ended: out std_logic;
	  count: out std_logic_vector(3 downto 0)
    );
end counter_time;

architecture circuito of counter_time is
signal valor: std_logic_vector(3 downto 0):= Level_time;
begin
    P1: process(clock, R)
    begin
        if R='1' then
            valor <= "0000";
            ended <= '0';
        elsif clock'event and clock= '1' then
			if E='1' then
                if valor = Level_time then -- Até chegar ao tempo escolhido pelo jogador
                    ended <= '1';
                else valor <= valor + 1;
                end if;
            end if;
        end if;
    end process;
    count <= valor;
end circuito;