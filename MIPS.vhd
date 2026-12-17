library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use work.My_Package.all;

entity MIPS is
    port (
        clk, reset      : in  std_logic;
        instruction_in  : in  std_logic_vector(31 downto 0);
        dmem_read_data  : in  std_logic_vector(31 downto 0);
        pc_out          : out std_logic_vector(31 downto 0);
        MemWrite        : out std_logic;
        MemRead         : out std_logic;
        alu_result_out  : out std_logic_vector(31 downto 0);
        dmem_write_data : out std_logic_vector(31 downto 0)
    );
end entity MIPS;

architecture Behavioral of MIPS is
    -- MemRead / MemWrite go straight to the output ports, so no internal signal is needed
    signal RegDst_wire       : std_logic;
    signal Jump_wire         : std_logic;
    signal Branch_wire       : std_logic;
    signal MemtoReg_wire     : std_logic;
    signal ALUSrc_wire       : std_logic;
    signal RegWrite_wire     : std_logic;
    signal ALUOperation_wire : std_logic_vector(3 downto 0);
begin

    ctrl: ControlUnit
        port map (
            opcode       => instruction_in(31 downto 26),
            funct        => instruction_in(5 downto 0),
            RegDst       => RegDst_wire,
            Jump         => Jump_wire,
            Branch       => Branch_wire,
            MemRead      => MemRead,
            MemtoReg     => MemtoReg_wire,
            MemWrite     => MemWrite,
            ALUSrc       => ALUSrc_wire,
            RegWrite     => RegWrite_wire,
            ALUOperation => ALUOperation_wire
        );

    dp: datapath
        port map (
            clk             => clk,
            reset           => reset,
            RegDst          => RegDst_wire,
            Jump            => Jump_wire,
            Branch          => Branch_wire,
            MemtoReg        => MemtoReg_wire,
            ALUSrc          => ALUSrc_wire,
            RegWrite        => RegWrite_wire,
            ALUOperation    => ALUOperation_wire,
            instruction_in  => instruction_in,
            dmem_read_data  => dmem_read_data,
            pc_out          => pc_out,
            alu_result_out  => alu_result_out,
            dmem_write_data => dmem_write_data
        );

end architecture Behavioral;
