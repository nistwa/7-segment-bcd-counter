library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity sayici is
    Generic (
        MAX_COUNT : integer := 50_000_000
    );
    Port (
        clk : in  STD_LOGIC;
        rst : in  STD_LOGIC;
        seg : out STD_LOGIC_VECTOR (6 downto 0);
        an  : out STD_LOGIC_VECTOR (7 downto 0)
    );
end sayici;

architecture Behavioral of sayici is
    signal clk_div_cnt : integer range 0 to MAX_COUNT := 0;
    signal slow_clk    : STD_LOGIC := '0';
    signal bcd         : unsigned(3 downto 0) := (others => '0');
begin

    -- 555 Timer Eşdeğeri (100 MHz -> 1 Hz)
    process(clk, rst)
    begin
        if rst = '1' then
            clk_div_cnt <= 0;
            slow_clk    <= '0';
        elsif rising_edge(clk) then
            if clk_div_cnt = MAX_COUNT - 1 then
                clk_div_cnt <= 0;
                slow_clk    <= not slow_clk;
            else
                clk_div_cnt <= clk_div_cnt + 1;
            end if;
        end if;
    end process;

    -- 74LS90 Eşdeğeri (0-9 BCD Sayıcı)
    process(slow_clk, rst)
    begin
        if rst = '1' then
            bcd <= (others => '0');
        elsif rising_edge(slow_clk) then
            if bcd = 9 then
                bcd <= (others => '0');
            else
                bcd <= bcd + 1;
            end if;
        end if;
    end process;

    -- 74LS47 Eşdeğeri (Ortak Anot 7-Segment Decoder)
    process(bcd)
    begin
        case to_integer(bcd) is
            when 0      => seg <= "1000000";
            when 1      => seg <= "1111001";
            when 2      => seg <= "0100100";
            when 3      => seg <= "0110000";
            when 4      => seg <= "0011001";
            when 5      => seg <= "0010010";
            when 6      => seg <= "0000010";
            when 7      => seg <= "1111000";
            when 8      => seg <= "0000000";
            when 9      => seg <= "0010000";
            when others => seg <= "1111111";
        end case;
    end process;

    an <= "11111110";

end Behavioral;
