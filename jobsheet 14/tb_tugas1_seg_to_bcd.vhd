library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
library work;
use work.bcd7seg_pkg.all;

entity tb_tugas1_seg_to_bcd is
end tb_tugas1_seg_to_bcd;

architecture Sim of tb_tugas1_seg_to_bcd is
    signal bcd_asal    : STD_LOGIC_VECTOR(3 downto 0) := "0000";
    signal pola_segmen : STD_LOGIC_VECTOR(6 downto 0);
    signal bcd_kembali : STD_LOGIC_VECTOR(3 downto 0);
begin
    pola_segmen <= bcd_to_seg(bcd_asal);
    bcd_kembali <= seg_to_bcd(pola_segmen);

    stim_proc: process
    begin
        for i in 0 to 9 loop
            bcd_asal <= std_logic_vector(to_unsigned(i, 4));
            wait for 20 ns;
            assert (bcd_kembali = bcd_asal)
                report "GAGAL seg_to_bcd pada digit " & integer'image(i)
                severity error;
        end loop;
        assert false report "TUGAS 1 seg_to_bcd BERHASIL DIVERIFIKASI!" severity note;
        wait;
    end process;
end Sim;