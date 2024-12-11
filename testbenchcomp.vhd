library ieee;
use ieee.std_logic_1164.all;

entity testbenchcomp is
    -- Não é necessário definir portas em um testbench
end testbenchcomp;

architecture tb_comp of testbenchcomp is
    -- Sinal de instância do componente a ser testado
    signal Code : std_logic_vector(9 downto 0);
    signal UserTry : std_logic_vector(9 downto 0);
    signal OutputAcertos : std_logic_vector(9 downto 0);

    -- Instância do componente a ser testado
    component comp is
        port (
            Code : in std_logic_vector(9 downto 0);
            UserTry : in std_logic_vector(9 downto 0);
            OutputAcertos : out std_logic_vector(9 downto 0)
        );
    end component;

begin
    -- Instanciando o DUT (Device Under Test)
    DUT : comp port map (
        Code => Code,
        UserTry => UserTry,
        OutputAcertos => OutputAcertos
    );

    -- Processo para gerar estímulos (entradas)
    stimulus_process : process
    begin
        -- Teste 1: Código e tentativa são iguais
        Code <= "0000001111";   -- Código de exemplo
        UserTry <= "0000001111"; -- Tentativa igual ao código
        wait for 10 ns;

        -- Teste 2: Código e tentativa são diferentes
        Code <= "1100101010";   -- Código de exemplo
        UserTry <= "0011101010"; -- Tentativa diferente
        wait for 10 ns;

        -- Teste 3: Outro conjunto de valores
        Code <= "1111111111";   -- Código de exemplo
        UserTry <= "0000000000"; -- Tentativa completamente diferente
        wait for 10 ns;

        -- Teste 4: Código com alguns bits iguais e outros diferentes
        Code <= "1010101010";   -- Código de exemplo
        UserTry <= "1110001111"; -- Tentativa com alguns bits iguais e outros diferentes
        wait for 10 ns;

        -- Teste 5: Código e tentativa com alguns bits iguais
        Code <= "1010101010";   -- Código de exemplo
        UserTry <= "1000101000"; -- Tentativa com alguns bits iguais
        wait for 10 ns;

        -- Fim da simulação
        wait;
    end process;

end tb_comp;
