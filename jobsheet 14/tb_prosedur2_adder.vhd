library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_prosedur2_adder is
end tb_prosedur2_adder;

architecture Sim of tb_prosedur2_adder is
    -- Sinyal N = 4
    signal a4, b4, sum4 : STD_LOGIC_VECTOR(3 downto 0) := (others => '0');
    signal cin4, cout4  : STD_LOGIC := '0';

    -- Sinyal N = 8
    signal a8, b8, sum8 : STD_LOGIC_VECTOR(7 downto 0) := (others => '0');
    signal cin8, cout8  : STD_LOGIC := '0';

    -- Sinyal N = 16
    signal a16, b16, sum16 : STD_LOGIC_VECTOR(15 downto 0) := (others => '0');
    signal cin16, cout16   : STD_LOGIC := '0';
begin
    UUT_4: entity work.ripple_adder_n
        generic map (N => 4)
        port map (a => a4, b => b4, cin => cin4, sum => sum4, cout => cout4);

    UUT_8: entity work.ripple_adder_n
        generic map (N => 8)
        port map (a => a8, b => b8, cin => cin8, sum => sum8, cout => cout8);

    UUT_16: entity work.ripple_adder_n
        generic map (N => 16)
        port map (a => a16, b => b16, cin => cin16, sum => sum16, cout => cout16);

    stim_proc: process
    begin
        -- Uji Kasus 1: Penjumlahan normal tanpa overflow
        a4 <= "0101"; b4 <= "0011"; cin4 <= '0';         -- 5 + 3 = 8
        a8 <= x"19";  b8 <= x"27";  cin8 <= '1';         -- 25 + 39 + 1 = 65 (0x41)
        a16 <= x"03E8"; b16 <= x"07D0"; cin16 <= '0';    -- 1000 + 2000 = 3000 (0x0BB8)
        wait for 20 ns;

        assert (cout4 & sum4 = "01000")
            report "ERROR N=4 Kasus 1" severity error;
        assert (cout8 & sum8 = '0' & x"41")
            report "ERROR N=8 Kasus 1" severity error;
        assert (cout16 & sum16 = '0' & x"0BB8")
            report "ERROR N=16 Kasus 1" severity error;

        -- Uji Kasus 2: Penjumlahan maksimum menghasilkan carry-out (cout = '1')
        a4 <= "1111"; b4 <= "0001"; cin4 <= '0';         -- 15 + 1 = 16 (cout=1, sum=0)
        a8 <= x"FF";  b8 <= x"01";  cin8 <= '0';         -- 255 + 1 = 256 (cout=1, sum=0x00)
        a16 <= x"FFFF"; b16 <= x"0001"; cin16 <= '0';    -- 65535 + 1 = 65536 (cout=1, sum=0x0000)
        wait for 20 ns;

        assert (cout4 & sum4 = "10000")
            report "ERROR N=4 Kasus 2" severity error;
        assert (cout8 & sum8 = '1' & x"00")
            report "ERROR N=8 Kasus 2" severity error;
        assert (cout16 & sum16 = '1' & x"0000")
            report "ERROR N=16 Kasus 2" severity error;

        assert false report "SELURUH ASSERTION N=4, N=8, N=16 BERHASIL!" severity note;
        wait;
    end process;
end Sim;