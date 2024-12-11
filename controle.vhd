library ieee;
use ieee.std_logic_1164.all;

entity controle is
	port (
		BTN1, BTN0, clock_50: in std_logic; -- Entradas principais
		sw_erro, end_game, end_time, end_round: in std_logic; -- Sinais de status
		R1, R2, E1, E2, E3, E4, E5: out std_logic -- Sinais de controle
	);
end entity;

architecture arc of controle is
	-- Definição dos estados
	type State is (Init, Setup, Play, Count_Round, Check, Waits, Result);
	signal EA, PE: State := INIT; -- Estado Atual (EA) e Próximo Estado (PE)

begin
    P1: process(clock_50, BTN1)
    begin
        case EA is
            when Init =>
                R1<='1';
                R2<='1';
                E1<='0';
                E2<='0';
                E3<='0';
                E4<='0';
                E5<='0';
                if BTN1='0' then
                    PE <= Setup;
                else
                    PE<= Init;
                end if;
            when Setup =>
                R1<='0';
                R2<='0';
                E1<='1';
                E2<='0';
                E3<='0';
                E4<='0';
                E5<='0';
               
                if BTN1='0' then
                    PE <= Play;
                else
                    PE<= Setup;
                end if;
            when Play =>
                R1<='0';
                R2<='0';
                E1<='0';
                E2<='1';
                E3<='0';
                E4<='0';
                E5<='0';
                if BTN1='0' then
                    PE <= Count_Round;
                elsif (end_time = '1') then
                    PE <= Result;
                else
                    PE<= Play;
                end if;
            when Count_Round =>
                
                R1<='0';
                R2<='0';
                E1<='0';
                E2<='0';
                E3<='1';
                E4<='0';
                E5<='0';
                
                PE <= Check;
                
            when Check =>
                R1<='0';
                R2<='0';
                E1<='0';
                E2<='0';
                E3<='0';
                E4<='1';
                E5<='0';
            
                if (sw_erro = '1' or end_round = '1' or end_game = '1') then
                    PE<= Result;
                else
                    PE<= Waits;
                end if;
            when Waits =>
                R1<='1';
                R2<='0';
                E1<='0';
                E2<='0';
                E3<='0';
                E4<='0';
                E5<='0';
            
                if BTN1='0' then
                    PE <= Play;
                else
                    PE<= Waits;
                 
                end if;
            when Result =>
                R1<='0';
                R2<='0';
                E1<='0';
                E2<='0';
                E3<='0';
                E4<='0';
                E5<='1';
            
                
                if BTN1='0' then
                    PE <= Init;
                else
                    PE<= Result;
                end if;
        end case;
    end process;
    
    
    P2: process(clock_50, BTN0)
    begin
        if BTN0='0' then
            EA <= Init;
        elsif rising_edge(clock_50) then
            EA <= PE;
        end if;
    end process;
	
end architecture;
