library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_sayici is
end tb_sayici;

architecture Behavioral of tb_sayici is

    component sayici
        Generic (
            MAX_COUNT : integer := 50_000_000
        );
        Port (
            clk : in  STD_LOGIC;
            rst : in  STD_LOGIC;
            seg : out STD_LOGIC_VECTOR (6 downto 0);
            an  : out STD_LOGIC_VECTOR (7 downto 0)
        );
    end component;

    signal clk : STD_LOGIC := '0';
    signal rst : STD_LOGIC := '0';
    signal seg : STD_LOGIC_VECTOR (6 downto 0);
    signal an  : STD_LOGIC_VECTOR (7 downto 0);

    constant CLK_PERIOD : time := 10 ns;

begin

    -- Simülasyonun hızlı akması için MAX_COUNT değerini 5 yapıyoruz
    uut: sayici
        Generic map (
            MAX_COUNT => 5
        )
        Port map (
            clk => clk,
            rst => rst,
            seg => seg,
            an  => an
        );

    -- 100 MHz saat üretimi
    clk_process : process
    begin
        clk <= '0';
        wait for CLK_PERIOD / 2;
        clk <= '1';
        wait for CLK_PERIOD / 2;
    end process;

    -- Uyarı (Stimulus) senaryosu
    stim_proc: process
    begin
        -- Başlangıçta reset uygula
        rst <= '1';
        wait for 30 ns;
        rst <= '0';

        -- 0'dan 9'a sayıp tekrar 0'a dönmesini izle
        wait for 1200 ns;

        -- Ara reset testi
        rst <= '1';
        wait for 30 ns;
        rst <= '0';

        wait for 400 ns;
        wait;
    end process;

end Behavioral;
