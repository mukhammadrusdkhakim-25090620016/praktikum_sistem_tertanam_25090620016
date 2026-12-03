library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_prosedur1_bcd is
end tb_prosedur1_bcd;

architecture Sim of tb_prosedur1_bcd is
    signal digit_value : STD_LOGIC_VECTOR(3 downto 0) := "0000";
    signal seg         : STD_LOGIC_VECTOR(6 downto 0);
    signal an          : STD_LOGIC_VECTOR(3 downto 0);
begin
    UUT: entity work.seven_seg_driver
        port map (
            digit_value => digit_value,
            seg         => seg,
            an          => an
        );

    stim_proc: process
    begin
        for i in 0 to 10 loop
            digit_value <= std_logic_vector(to_unsigned(i, 4));
            wait for 20 ns;
        end loop;
        wait;
    end process;
end Sim;