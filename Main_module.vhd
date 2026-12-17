library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use work.My_Package.all;

entity Main_module is
    port (
        CLK, RST           : in  std_logic;
        Writedata, dataadr : out std_logic_vector(31 downto 0);
        memwrite           : out std_logic
    );
end entity Main_module;

architecture Behavioral of Main_module is
    signal pc_wire          : std_logic_vector(31 downto 0);
    signal instruction_wire : std_logic_vector(31 downto 0);
    signal alu_address_wire : std_logic_vector(31 downto 0);
    signal dmem_write_wire  : std_logic_vector(31 downto 0);
    signal dmem_read_wire   : std_logic_vector(31 downto 0);
    signal mem_write_enable : std_logic;
    signal mem_read_enable  : std_logic;
begin

    inst_mem: InstructionMemory
        port map (
            read_address => pc_wire,
            instruction  => instruction_wire
        );

    cpu: MIPS
        port map (
            clk             => CLK,
            reset           => RST,
            instruction_in  => instruction_wire,
            dmem_read_data  => dmem_read_wire,
            pc_out          => pc_wire,
            MemWrite        => mem_write_enable,
            MemRead         => mem_read_enable,
            alu_result_out  => alu_address_wire,
            dmem_write_data => dmem_write_wire
        );

    data_mem: DataMemory
        port map (
            address    => alu_address_wire,
            mem_write  => mem_write_enable,
            mem_read   => mem_read_enable,
            clk        => CLK,
            write_data => dmem_write_wire,
            read_data  => dmem_read_wire
        );

    Writedata <= dmem_write_wire;
    dataadr   <= alu_address_wire;
    memwrite  <= mem_write_enable;

end architecture Behavioral;