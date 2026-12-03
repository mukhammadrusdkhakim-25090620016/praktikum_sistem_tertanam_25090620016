library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library work;
use work.bcd7seg_pkg.all;

entity top_prosedur3 is
    Port (
        clk       : in  STD_LOGIC;
        rst_async : in  STD_LOGIC;
        sw        : in  STD_LOGIC_VECTOR(15 downto 0);
        led       : out STD_LOGIC_VECTOR(8 downto 0);
        seg       : out STD_LOGIC_VECTOR(6 downto 0);
        an        : out STD_LOGIC_VECTOR(3 downto 0)
    );
end top_prosedur3;

architecture Behavioral of top_prosedur3 is
    signal rst_sync1, rst_sync2 : STD_LOGIC := '0';
    signal reg_a, reg_b         : STD_LOGIC_VECTOR(7 downto 0) := (others => '0');
    signal sum_w                : STD_LOGIC_VECTOR(7 downto 0);
    signal cout_w               : STD_LOGIC;
begin
    -- 2-FF Synchronizer untuk tombol reset asinkron
    process(clk)
    begin
        if rising_edge(clk) then
            rst_sync1 <= rst_async;
            rst_sync2 <= rst_sync1;
        end if;
    end process;

    -- Register input & output tersinkronisasi clock
    process(clk)
    begin
        if rising_edge(clk) then
            if rst_sync2 = '1' then
                reg_a <= (others => '0');
                reg_b <= (others => '0');
                led   <= (others => '0');
                seg   <= "1111111";
            else
                reg_a <= sw(7 downto 0);
                reg_b <= sw(15 downto 8);
                led   <= cout_w & sum_w;
                seg   <= bcd_to_seg(sum_w(3 downto 0));
            end if;
        end if;
    end process;

    an <= "1110";

    U_ADDER8: entity work.ripple_adder_n
        generic map (N => 8)
        port map (
            a    => reg_a,
            b    => reg_b,
            cin  => '0',
            sum  => sum_w,
            cout => cout_w
        );
end Behavioral;