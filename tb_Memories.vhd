library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_Memories is
end tb_Memories;

architecture Behavioral of tb_Memories is

    constant clk_period : time := 100 ns;

    signal clk : std_logic := '0';


    signal read_address : std_logic_vector(31 downto 0) := (others => '0');
    signal instruction  : std_logic_vector(31 downto 0);

   
    signal address      : std_logic_vector(31 downto 0) := (others => '0');
    signal mem_write    : std_logic := '0';
    signal mem_read     : std_logic := '0';
    signal write_data   : std_logic_vector(31 downto 0) := (others => '0');
    signal read_data    : std_logic_vector(31 downto 0);


begin

   
    uut_instr: entity work.InstructionMemory
        port map (
            read_address => read_address,
            instruction  => instruction
        );

    uut_data: entity work.DataMemory
        port map (
            address    => address,
            mem_write  => mem_write,
            mem_read   => mem_read,
            clk        => clk,
            write_data => write_data,
            read_data  => read_data
        );

    clk_process: process
    begin
        for i in 1 to 8 loop
            clk <= '0';
            wait for clk_period / 2;
            clk <= '1';
            wait for clk_period / 2;
        end loop;
        wait;
    end process;

    stim_proc: process
    begin

        -- Normal instruction read
        read_address <= x"00000000";
        wait for clk_period;
        read_address <= x"00000004";
        wait for clk_period;
    

        -- Test for Z on mem_read off when reading data
        address  <= x"00000054";
        mem_read <= '0';
        wait for clk_period;

        -- Read deafult value
        mem_read <= '1';
        wait for clk_period;

        -- Normal write
        mem_write <= '1';
        write_data <= x"00000007";
        wait for clk_period; -- period includes the rising edge anyways

        -- Write with mem_write off
        mem_write <= '0';
        write_data <= x"00000009";
        wait for clk_period;

        -- Read same modified address to check for successful write
        mem_read <= '1';
        wait for clk_period;

        mem_read <= '0';
        wait;

    end process;

end Behavioral;