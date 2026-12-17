library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use work.My_Package.all;

entity datapath is
    port (
        clk, reset      : in  std_logic;
        RegDst          : in  std_logic;
        Jump            : in  std_logic;
        Branch          : in  std_logic;
        MemtoReg        : in  std_logic;
        ALUSrc          : in  std_logic;
        RegWrite        : in  std_logic;
        ALUOperation    : in  std_logic_vector(3 downto 0);
        instruction_in  : in  std_logic_vector(31 downto 0);
        dmem_read_data  : in  std_logic_vector(31 downto 0);
        pc_out          : out std_logic_vector(31 downto 0);
        alu_result_out  : out std_logic_vector(31 downto 0);
        dmem_write_data : out std_logic_vector(31 downto 0)
    );
end entity datapath;

architecture Behavioral of datapath is
    signal current_pc        : std_logic_vector(31 downto 0);
    signal next_pc           : std_logic_vector(31 downto 0);
    signal pc_plus_4         : std_logic_vector(31 downto 0);

    signal dest_reg_num      : std_logic_vector(4 downto 0);
    signal reg_data_1        : std_logic_vector(31 downto 0);
    signal reg_data_2        : std_logic_vector(31 downto 0);
    signal extended_imm      : std_logic_vector(31 downto 0);

    signal alu_second_input  : std_logic_vector(31 downto 0);
    signal alu_output        : std_logic_vector(31 downto 0);
    signal alu_zero_flag     : std_logic;

    signal data_to_write_reg : std_logic_vector(31 downto 0);

    signal shifted_imm       : std_logic_vector(31 downto 0);
    signal branch_target     : std_logic_vector(31 downto 0);
    signal take_branch       : std_logic;
    signal after_branch_mux  : std_logic_vector(31 downto 0);
    signal jump_offset_28bit : std_logic_vector(27 downto 0);
    signal jump_imm28        : std_logic_vector(27 downto 0);
    signal jump_target       : std_logic_vector(31 downto 0);
    constant FOUR            : std_logic_vector(31 downto 0) := x"00000004";
begin

    pc_register: flopr
        generic map (width => 32)
        port map (
            clk   => clk,
            reset => reset,
            d     => next_pc,
            q     => current_pc
        );

    add_4_to_pc: Adder
        generic map (width => 32)
        port map (
            a => current_pc,
            b => FOUR,
            y => pc_plus_4
        );

    dest_reg_mux: MUX2
        generic map (width => 5)
        port map (
            d0 => instruction_in(20 downto 16), -- rt (for lw, addi)
            d1 => instruction_in(15 downto 11), -- rd (for R-type)
            s  => RegDst,
            y  => dest_reg_num
        );

    reg_file: RegisterFile
        port map (
            read_sel1  => instruction_in(25 downto 21), -- rs
            read_sel2  => instruction_in(20 downto 16), -- rt
            write_sel  => dest_reg_num,
            write_ena  => RegWrite,
            clk        => clk,
            write_data => data_to_write_reg,
            data1      => reg_data_1,
            data2      => reg_data_2
        );

    sign_ext: Signext
        port map (
            a => instruction_in(15 downto 0),
            y => extended_imm
        );

    alu_src_mux: MUX2
        generic map (width => 32)
        port map (
            d0 => reg_data_2,
            d1 => extended_imm,
            s  => ALUSrc,
            y  => alu_second_input
        );

    main_alu: Alu
        port map (
            data1   => reg_data_1,
            data2   => alu_second_input,
            aluop   => ALUOperation,
            dataout => alu_output,
            zflag   => alu_zero_flag
        );

    mem_to_reg_mux: MUX2
        generic map (width => 32)
        port map (
            d0 => alu_output,
            d1 => dmem_read_data,
            s  => MemtoReg,
            y  => data_to_write_reg
        );

    shift_imm: Sl2
        generic map (width => 32)
        port map (
            a => extended_imm,
            y => shifted_imm
        );

    add_branch: Adder
        generic map (width => 32)
        port map (
            a => pc_plus_4,
            b => shifted_imm,
            y => branch_target
        );

    take_branch <= Branch and alu_zero_flag;

    branch_mux: MUX2
        generic map (width => 32)
        port map (
            d0 => pc_plus_4,
            d1 => branch_target,
            s  => take_branch,
            y  => after_branch_mux
        );

    jump_imm28  <= "00" & instruction_in(25 downto 0);
    jump_target <= pc_plus_4(31 downto 28) & jump_offset_28bit;

    shift_jump: Sl2
        generic map (width => 28)
        port map (
            a => jump_imm28,
            y => jump_offset_28bit
        );

    jump_mux: MUX2
        generic map (width => 32)
        port map (
            d0 => after_branch_mux,
            d1 => jump_target,
            s  => Jump,
            y  => next_pc
        );

    pc_out          <= current_pc;
    alu_result_out  <= alu_output;
    dmem_write_data <= reg_data_2;

end architecture Behavioral;