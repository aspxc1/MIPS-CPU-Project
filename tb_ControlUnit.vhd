LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY tb_ControlUnit IS
END tb_ControlUnit;

ARCHITECTURE sim OF tb_ControlUnit IS
    SIGNAL instr  : STD_LOGIC_VECTOR(31 DOWNTO 0) := (OTHERS => '0');
    SIGNAL opcode : STD_LOGIC_VECTOR(5 DOWNTO 0);
    SIGNAL funct  : STD_LOGIC_VECTOR(5 DOWNTO 0);
    SIGNAL RegDst, Jump, Branch, MemRead : STD_LOGIC;
    SIGNAL MemtoReg, MemWrite, ALUSrc, RegWrite : STD_LOGIC;
    SIGNAL ALUOperation : STD_LOGIC_VECTOR(3 DOWNTO 0);
BEGIN
    opcode <= instr(31 DOWNTO 26);
    funct  <= instr(5 DOWNTO 0);

    uut: ENTITY work.ControlUnit
        PORT MAP (opcode => opcode, funct => funct, RegDst => RegDst, Jump => Jump,
                  Branch => Branch, MemRead => MemRead, MemtoReg => MemtoReg,
                  MemWrite => MemWrite, ALUSrc => ALUSrc, RegWrite => RegWrite,
                  ALUOperation => ALUOperation);

    stimulus: PROCESS

        PROCEDURE check (
            i : STD_LOGIC_VECTOR(31 DOWNTO 0);
            exp_ctrl : STD_LOGIC_VECTOR(7 DOWNTO 0);
            mask : STD_LOGIC_VECTOR(7 DOWNTO 0);
            exp_alu : STD_LOGIC_VECTOR(3 DOWNTO 0);
            alu_mask : STD_LOGIC_VECTOR(3 DOWNTO 0);
            name : STRING) IS
            VARIABLE ctrl : STD_LOGIC_VECTOR(7 DOWNTO 0);
        BEGIN
            instr <= i;
            WAIT FOR 10 ns;
            ctrl := RegDst & Jump & Branch & MemRead & MemtoReg & MemWrite & ALUSrc & RegWrite;
            ASSERT (ctrl AND mask) = (exp_ctrl AND mask)
                REPORT name & ": wrong control signals" SEVERITY ERROR;
            ASSERT (ALUOperation AND alu_mask) = (exp_alu AND alu_mask)
                REPORT name & ": wrong aluoperation" SEVERITY ERROR;
        END PROCEDURE;
    BEGIN
        -- R-type (opcode 000000): or / and / add / sub / slt / nor
        check(x"00e22025", "10000001", "11111111", "0001", "1111", "or");
        check(x"00642824", "10000001", "11111111", "0000", "1111", "and");
        check(x"00a42820", "10000001", "11111111", "0010", "1111", "add");
        check(x"00e23822", "10000001", "11111111", "0110", "1111", "sub");
        check(x"0064202a", "10000001", "11111111", "0111", "1111", "slt");
        check(x"00e2" & "0000000000100111", "10000001", "11111111", "1100", "1111", "nor");
        -- I-type and J
        check(x"20020005", "00000011", "11111111", "0010", "1111", "addi");
        check(x"8c020050", "00011011", "11111111", "0010", "1111", "lw");
        check(x"ac670044", "00000110", "01110111", "0010", "1111", "sw");
        check(x"10a7000a", "00100000", "01110111", "0110", "1111", "beq");
        check(x"08000011", "01000000", "01111111", "0000", "0000", "j");

        REPORT "tb_ControlUnit finished" SEVERITY NOTE;
        WAIT;
    END PROCESS;
END sim;