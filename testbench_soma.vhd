library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.std_logic_unsigned.all;

entity testbench_soma is
end testbench_soma;

architecture tb of testbench_soma is
    signal X : std_logic_vector(9 downto 0);  -- Entrada de 10 bits
    signal Y : std_logic_vector(3 downto 0);  -- Saída de 4 bits (contagem de '1')
    
    -- Instância do componente soma
    component soma is
        port (X: in std_logic_vector(9 downto 0);
              Y: out std_logic_vector(3 downto 0));
    end component;
    
begin
    -- Instanciando o DUT (Device Under Test)
    DUT : soma port map (X => X, Y => Y);

    -- Bloco de geração de estímulos para o sinal X
    stim_proc: process
    begin
        -- Teste 1: Nenhum '1' na entrada
        X <= "0000000000";  -- Contagem esperada: 0
        wait for 10 ns;
        
        -- Teste 2: Um '1' na entrada
        X <= "0000000001";  -- Contagem esperada: 1
        wait for 10 ns;

        -- Teste 3: Quatro '1's na entrada
        X <= "0000001111";  -- Contagem esperada: 4
        wait for 10 ns;

        -- Teste 4: Cinco '1's na entrada
        X <= "0111000000";  -- Contagem esperada: 5
        wait for 10 ns;

        -- Teste 5: Todos os '1's na entrada
        X <= "1111000000";  -- Contagem esperada: 10
        wait for 10 ns;

        -- Teste 6: Aleatório
        X <= "0101010100";  -- Contagem esperada: 5
        wait for 10 ns;

        -- Teste 7: Outro valor aleatório
        X <= "1001010010";  -- Contagem esperada: 5
        wait for 10 ns;

        -- Fim do teste
        wait;
    end process stim_proc;
    
end tb;
