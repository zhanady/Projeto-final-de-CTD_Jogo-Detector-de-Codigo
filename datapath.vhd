-- Datapath, fazendo a conexao entre cada componente

library ieee;
use ieee.std_logic_1164.all;
use IEEE.std_logic_arith.all;
use ieee.std_logic_unsigned.all;

entity datapath is
port (
-- Entradas de dados
SW: in std_logic_vector(9 downto 0);
CLOCK_50, CLK_1Hz: in std_logic;
-- Sinais de controle
R1, R2, E1, E2, E3, E4, E5: in std_logic;
-- Sinais de status
sw_erro, end_game, end_time, end_round: out std_logic;
-- Saidas de dados
HEX0, HEX1, HEX2, HEX3, HEX4, HEX5: out std_logic_vector(6 downto 0);
LEDR: out std_logic_vector(9 downto 0)
);
end datapath;

architecture arc of datapath is
--============================================================--
--                      COMPONENTS                            --
--============================================================--
-------------------DIVISOR DE FREQUENCIA------------------------

component Div_Freq is
	port ( clk: in std_logic;
			reset: in std_logic;
			CLK_1Hz: out std_logic
		);
end component;

------------------------CONTADORES------------------------------


component counter_round is
port(R: in std_logic;
	 E: in std_logic;
	 clock: in std_logic;
	 end_round: out std_logic;
     X: out std_logic_vector(3 downto 0)
);
end component;

component counter_time is
port( R: in std_logic;
	  E: in std_logic;
	  Level_time: in std_logic_vector(3 downto 0); --TEMPO ESCOLHIDO PELO JOGADOR INICIO DO JOGO
	  clock: in std_logic;
	  ended: out std_logic;
	  count: out std_logic_vector(3 downto 0)
    );
end component;

-------------------ELEMENTOS DE MEMORIA-------------------------

component reg4 is 
port(
    CLK, EN, RST: in std_logic;
    D: in std_logic_vector(3 downto 0);
    Q: out std_logic_vector(3 downto 0)
    );
end component;

component reg8 is 
port (
	CLK, EN, RST: in std_logic;
	D: in std_logic_vector(7 downto 0);
	Q: out std_logic_vector(7 downto 0)
);
end component;

component reg10 is 
port(
	CLK, EN, RST: in std_logic;
	D: in std_logic_vector(9 downto 0);
	Q: out std_logic_vector(9 downto 0)
    );
end component;


component ROM is
port(
    address : in std_logic_vector(3 downto 0);
    data : out std_logic_vector(9 downto 0) 
    );
end component;

---------------------MULTIPLEXADORES----------------------------

component mux4bits is
port(
    sel: in std_logic;
	x, y: in std_logic_vector(3 downto 0);
	saida: out std_logic_vector(3 downto 0)
    );
end component;

component mux7bits is
port (sel: in std_logic;
		x, y: in std_logic_vector(6 downto 0);
		saida: out std_logic_vector(6 downto 0)
);
end component;

component mux8bits is
port(
    sel: in std_logic;
	x, y: in std_logic_vector(7 downto 0);
	saida: out std_logic_vector(7 downto 0)
    );
end component;

component mux10bits is
port(
    sel: in std_logic;
	x, y: in std_logic_vector(9 downto 0);
	saida: out std_logic_vector(9 downto 0)
    );
end component;

----------------------DECODIFICADOR-----------------------------

component dec7seg is
port(
    G: in std_logic_vector(3 downto 0);
    S: out std_logic_vector(6 downto 0)
    );
end component;

-------------------COMPARADORES E SOMA--------------------------

component comp is
port (
    Code: in std_logic_vector(9 downto 0);
    UserTry: in std_logic_vector(9 downto 0);
    OutputAcertos: out std_logic_vector(9 downto 0)
    );
end component;

component comp4 is
port(
    outsoma: in std_logic_vector(3 downto 0);
    swerro: out std_logic
    );
end component;

component soma is
port(
    X: in std_logic_vector(9 downto 0);
    Y: out std_logic_vector(3 downto 0)
    );
end component;

--============================================================--
--                      SIGNALS                               --
--============================================================--

signal selMux23, selMux45, end_game_interno, end_round_interno, clk_1, enableRegFinal, enableintermed, R1XorR2, E1orE2, notEndGame_interno: std_logic; --1 bit
signal Round, Level_time, Level_code, SaidaCountT, SomaDigitada, SomaSelDig, CounterTMux, sig4bitsTo_dec7seg: std_logic_vector(3 downto 0); -- 4 bits
signal decMuxCode, decMuxRound, muxMux2, muxMux3, decMux4, Tempo, t, r, n, sig7bitsTo_muxHex4, sig7bitsTo_NextMux, signalToMuxE1, secsignalToMuxHex2, signalToMuxHex2: std_logic_vector(6 downto 0); -- 7 bits
signal SomaSelDig_estendido, SeqLevel, RegFinal, valorfin_vector, MuxSelDig, saidaReg1, SW70: std_logic_vector(7 downto 0); -- 8 bits
signal N_unsigned: unsigned(3 downto 0);
signal Code, SeqDigitada, ComparaSelDig, SelecionadaROM, EntradaLEDS: std_logic_vector(9 downto 0); -- 10 bits

begin
DIV: Div_Freq port map (CLOCK_50, R2, clk_1); -- Para teste no emulador, comentar essa linha e usar o CLK_1Hz

------------------------CONTADORES------------------------------
CountTime: counter_time port map(R => R1, E => E2, Level_time => Level_time, clock => CLK_1Hz, ended => end_time, count => SaidaCountT );
CounterRound: counter_round port map (R => R2 , E => E3, clock => CLOCK_50, end_round => end_round, x => Round   );

-------------------ELEMENTOS DE MEMORIA-------------------------
registrador8: reg8 port map( CLK => CLOCK_50, EN => E1, RST => R2 , D => SW70 , Q => saidaReg1 );
SW70 <= SW(7 downto 0);

Level_code <= saidaReg1(3 downto 0);
Level_time <= saidaReg1(7 downto 4);


romcirc: rom port map( address => Level_code, data => SelecionadaROM);

Code <= SelecionadaROM;

registrador10: reg10 port map( CLK => CLOCK_50, EN => E2, RST => R2,  D => SW(9 downto 0),  Q => SeqDigitada); 
registrador82: reg8 port map( CLK => CLOCK_50, EN => enableintermed, RST => R2, D => MuxSelDig, Q => RegFinal );

---------------------MULTIPLEXADORES----------------------------
-- X =1 ;;; Y = 0
multiplexador8bits: mux8bits port map( sel => E5, X => valorfin_vector, y => SomaSelDig_estendido, saida => MuxSelDig );
valorfin_vector <= "000" &  (notEndGame_interno) & (not Round);


SomaSelDig_estendido <= "1010" & SomaDigitada;
multiplexador10bits: mux10bits port map( sel => E5, X => Code, Y => "0000000000", saida => LEDR );

--criar signal sig4bitsTo_dec7seg (4 bits)
muxHex4_4bits: mux4bits port map(sel => E2, x => SaidaCountT, y => Level_time, saida => sig4bitsTo_dec7seg );

--something is  signal that connects dec7seg to mux, e HEX4 is the light
muxHex4_7bits: mux7bits port map (sel => E1orE2, x => sig7bitsTo_muxHex4, y => "1111111", saida => HEX4 );

-- 
t<= "0000111";
muxHex5_7bits: mux7bits port map(sel => E1orE2, x => t, y => "1111111", saida => HEX5 );
--Conecta ao Mux2:1
--
n<= "0101011";
muxHex3_7bits: mux7bits port map (sel => E1, x => n, y => "1111111", saida => sig7bitsTo_NextMux );

r<= "0101111";
muxHex3_7bits2: mux7bits port map (sel => R1XorR2, x => r, y => sig7bitsTo_NextMux, saida => HEX3 );

muxHex2_7bits: mux7bits port map (sel => E1, x => signalToMuxE1, y => "1111111", saida => secsignalToMuxHex2 );

secmuxHex2_7bits: mux7bits port map (sel => R1XorR2, x => signalToMuxHex2, y => secsignalToMuxHex2, saida => HEX2);

-------------------COMPARADORES E SOMA--------------------------
comparador:   comp port map( Code => SeqDigitada, UserTry => SelecionadaROM, OutputAcertos => ComparaSelDig);
somador:      soma port map( x => ComparaSelDig, y => SomaDigitada ); -- eh o soma que vai pro endgame
somador2:     soma port map( x => SeqDigitada, y => SomaSelDig ); -- eh o soma que vai pro swerro

comparador4:  comp4 port map( outsoma => SomaSelDig, swerro => sw_erro );
comparador42: comp4 port map( outsoma => SomaDigitada, swerro => end_game_interno );


notEndGame_interno <= not end_game_interno;
end_game <= notEndGame_interno;

---------------------DECODIFICADORES----------------------------
decodificador: dec7seg port map( G => RegFinal(7 downto 4), S => HEX1 );
decodificador2: dec7seg port map( G => RegFinal(3 downto 0), S => HEX0 );

--criar signal sig4bitsTo_muxHex4 (4 bits)
dec_HEX4: dec7seg port map(G => sig4bitsTo_dec7seg, S => sig7bitsTo_muxHex4 );

--
dec_HEX2Round: dec7seg port map (G => Round, S => signalToMuxHex2 );

dec_HEX2Level_code: dec7seg port map (G => Level_code, S => signalToMuxE1 );

--------------------ATRIBUICOES DIRETAS---------------------
enableintermed <= E5 or E4;
R1XorR2 <= R1 xor R2;
E1orE2 <= E1 or E2;
end arc;

--ESTÁ ATUALIZADO duplamente triplamente quadruplamente quintuplamente sexamente HEPTAMENTE ... ok!
--AMSTERDAM IS ...
