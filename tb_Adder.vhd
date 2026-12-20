library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_Adder is
end tb_Adder;

architecture Behavioral of tb_Adder is
    signal a, b : std_logic_vector(31 downto 0) := (others => '0');
    signal y : std_logic_vector(31 downto 0);
begin

    uut: entity work.Adder
    generic map (width => 32)
    port map (
        a => a,
        b => b,
        y => y
    );

    stim_proc: process
    begin
        a <= x"00000003"; b <= x"00000005";
        wait for 10 ns;
        a <= x"0000000C"; b <= x"00000004";
        wait for 10 ns;
        
        wait;
    end process;

end architecture Behavioral;