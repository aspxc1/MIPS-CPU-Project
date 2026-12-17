library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use work.My_Package.all;

entity tb_MIPS is
end entity tb_MIPS;

architecture Behavioral of tb_MIPS is
    signal clk          : std_logic := '0';
    signal reset           : std_logic := '0';
    signal instruction_in  : std_logic_vector(31 downto 0) := (others => '0');
    signal dmem_read_data  : std_logic_vector(31 downto 0) := (others => '0');
    signal pc_out          : std_logic_vector(31 downto 0);
    signal MemWrite      : std_logic;
    signal MemRead        : std_logic;
    signal alu_result_out  : std_logic_vector(31 downto 0);
    signal dmem_write_data : std_logic_vector(31 downto 0);

    constant clk_period : time := 10 ns;
begin

    UUT: MIPS
        port map (
            clk             => clk,
            reset           => reset,
            instruction_in  => instruction_in,
            dmem_read_data  => dmem_read_data,
            pc_out          => pc_out,
            MemWrite        => MemWrite,
            MemRead         => MemRead,
            alu_result_out  => alu_result_out,
            dmem_write_data => dmem_write_data
        );

    clk_process: process
    begin
        for i in 1 to 10 loop
            clk <= '0';
            wait for clk_period / 2;
            clk <= '1';
            wait for clk_period / 2;
        end loop;
        wait;
    end process;

    stim_proc: process
    begin
        -- 1. Reset processor
        reset <= '1';
        wait for clk_period;
        reset <= '0';

        -- 2. Execute: addi $2, $0, 5 (0x20020005)
        instruction_in <= x"20020005";
        wait for clk_period;
        assert alu_result_out = x"00000005" report "MIPS addi $2 failed" severity error;
        assert MemWrite = '0'               report "MemWrite should be 0 during addi" severity error;
        assert MemRead = '0' report "MemRead should be 0 during addi" severity error;

        -- 3. Execute: addi $3, $0, 12 (0x2003000c)
        instruction_in <= x"2003000c";
        wait for clk_period;
        assert alu_result_out = x"0000000c" report "MIPS addi $3 failed" severity error;

        -- 4. Execute: sw $2, 80($3) (0xac620050) -> address = 12 + 80 = 92 (0x5C), write_data = 5
        instruction_in <= x"ac620050";
        wait for 2 ns; -- Check combinational outputs before clock edge
        assert MemWrite = '1'               report "MemWrite should be 1 during sw" severity error;
        assert alu_result_out = x"0000005c" report "sw address calculation wrong" severity error;
        assert dmem_write_data = x"00000005" report "sw write data wrong" severity error;
        assert MemRead = '0' report "MemRead should be 0 during sw" severity error;
        wait for clk_period - 2 ns;

        -- 5. Execute: lw $4, 80($0) (0x8c040050) with simulated memory returning 99 (0x63)
        instruction_in <= x"8c040050";
        dmem_read_data <= x"00000063";
        wait for clk_period;
        assert MemWrite = '0'               report "MemWrite should be 0 during lw" severity error;
        assert MemRead = '1' report "MemRead should be 1 during lw" severity error;
        assert alu_result_out = x"00000050" report "lw address calculation wrong" severity error;

        -- 6. Verify $4 received 99 from Data Memory using: add $5, $4, $0 (0x00802820)
        instruction_in <= x"00802820";
        wait for clk_period;
        assert alu_result_out = x"00000063" report "lw did not write memory data into $4" severity error;

        report "tb_MIPS finished successfully!" severity note;
        wait;
    end process;

end architecture Behavioral;