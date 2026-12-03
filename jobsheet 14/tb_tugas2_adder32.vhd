library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_tugas2_adder32 is
end tb_tugas2_adder32;

architecture Sim of tb_tugas2_adder32 is
    signal a32, b32, sum32 : STD_LOGIC_VECTOR(31 downto 0) := (others => '0');
    signal cin32, cout32   : STD_LOGIC := '0';
begin
    UUT_32: entity work.ripple_adder_n
        generic map (N => 32)
        port map (a => a32, b => b32, cin => cin32, sum => sum32, cout => cout32);

    stim_proc: process
    begin
        a32 <= x"12345678"; b32 <= x"11111111"; cin32 <= '0';
        wait for 20 ns;
        assert (cout32 & sum32 = '0' & x"23456789")
            report "ERROR N=32 Kasus 1" severity error;

        a32 <= x"FFFFFFFF"; b32 <= x"00000001"; cin32 <= '0';
        wait for 20 ns;
        assert (cout32 & sum32 = '1' & x"00000000")
            report "ERROR N=32 Kasus 2" severity error;

        assert false report "TUGAS 2 SIMULASI N=32 BERHASIL!" severity note;
        wait;
    end process;
end Sim;