library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use work.My_Package.all;

entity tb_Main_module is
end entity tb_Main_module;

architecture Behavioral of tb_Main_module is
    signal CLK       : std_logic := '0';
    signal RST       : std_logic := '0';
    signal Writedata : std_logic_vector(31 downto 0);
    signal dataadr   : std_logic_vector(31 downto 0);
    signal memwrite  : std_logic;
    signal sim_done  : boolean := false;

    constant clk_period : time := 10 ns;
begin

    UUT: entity work.Main_module
        port map (
            CLK       => CLK,
            RST       => RST,
            Writedata => Writedata,
            dataadr   => dataadr,
            memwrite  => memwrite
        );

    clk_process: process
    begin
        while not sim_done loop
            CLK <= '0';
            wait for clk_period / 2;
            CLK <= '1';
            wait for clk_period / 2;
        end loop;
        wait;
    end process;

    stim_proc: process
    begin
        RST <= '1';
        wait for clk_period * 2;
        RST <= '0';

        -- Wait for all 20 instructions to execute 
        wait for clk_period * 21;

        sim_done <= true;
        wait;
    end process;

end architecture Behavioral;