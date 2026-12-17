LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY tb_MainDecoder IS
END tb_MainDecoder;

ARCHITECTURE Behavioral OF tb_MainDecoder IS
    COMPONENT MainDecoder
        PORT (
            opcode   : IN  STD_LOGIC_VECTOR(5 DOWNTO 0);
            funct    : IN  STD_LOGIC_VECTOR(5 DOWNTO 0);
            RegDst   : OUT STD_LOGIC;
            Jump     : OUT STD_LOGIC;
            Branch   : OUT STD_LOGIC;
            MemRead  : OUT STD_LOGIC;
            MemtoReg : OUT STD_LOGIC;
            ALUOp    : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
            MemWrite : OUT STD_LOGIC;
            ALUSrc   : OUT STD_LOGIC;
            RegWrite : OUT STD_LOGIC
        );
    END COMPONENT;

    SIGNAL opcode   : STD_LOGIC_VECTOR(5 DOWNTO 0) := (OTHERS => '0');
    SIGNAL funct    : STD_LOGIC_VECTOR(5 DOWNTO 0) := (OTHERS => '0');
    SIGNAL RegDst, Jump, Branch, MemRead, MemtoReg, MemWrite, ALUSrc, RegWrite : STD_LOGIC;
    SIGNAL ALUOp    : STD_LOGIC_VECTOR(1 DOWNTO 0);

    
    PROCEDURE check (
        SIGNAL op_s : OUT STD_LOGIC_VECTOR(5 DOWNTO 0);
        op   : IN STD_LOGIC_VECTOR(5 DOWNTO 0);
        name : IN STRING;
        e_regdst, e_jump, e_branch, e_memread, e_memtoreg : IN STD_LOGIC;
        e_aluop : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
        e_memwrite, e_alusrc, e_regwrite : IN STD_LOGIC;
        SIGNAL a_regdst, a_jump, a_branch, a_memread, a_memtoreg : IN STD_LOGIC;
        SIGNAL a_aluop : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
        SIGNAL a_memwrite, a_alusrc, a_regwrite : IN STD_LOGIC) IS
    BEGIN
        op_s <= op;
        WAIT FOR 10 ns;
        ASSERT a_regdst = e_regdst   REPORT name & ": RegDst wrong"   SEVERITY ERROR;
        ASSERT a_jump = e_jump       REPORT name & ": Jump wrong"     SEVERITY ERROR;
        ASSERT a_branch = e_branch   REPORT name & ": Branch wrong"   SEVERITY ERROR;
        ASSERT a_memread = e_memread REPORT name & ": MemRead wrong"  SEVERITY ERROR;
        ASSERT a_memtoreg = e_memtoreg REPORT name & ": MemtoReg wrong" SEVERITY ERROR;
        ASSERT a_aluop = e_aluop     REPORT name & ": ALUOp wrong"    SEVERITY ERROR;
        ASSERT a_memwrite = e_memwrite REPORT name & ": MemWrite wrong" SEVERITY ERROR;
        ASSERT a_alusrc = e_alusrc   REPORT name & ": ALUSrc wrong"   SEVERITY ERROR;
        ASSERT a_regwrite = e_regwrite REPORT name & ": RegWrite wrong" SEVERITY ERROR;
    END PROCEDURE;
BEGIN
    UUT: MainDecoder
        PORT MAP (
            opcode => opcode,funct => funct, RegDst => RegDst, Jump => Jump, Branch => Branch,
            MemRead => MemRead, MemtoReg => MemtoReg, ALUOp => ALUOp,
            MemWrite => MemWrite, ALUSrc => ALUSrc, RegWrite => RegWrite
        );

    stim_proc: PROCESS
    BEGIN
        --     opcode    name      RegDst Jump Brnch MemRd MtoR ALUOp MemWr ALUSrc RegWr
        check(opcode, "000000", "R-type", '1','0','0','0','0',"10",'0','0','1', RegDst,Jump,Branch,MemRead,MemtoReg,ALUOp,MemWrite,ALUSrc,RegWrite);
        check(opcode, "100011", "lw",     '0','0','0','1','1',"00",'0','1','1', RegDst,Jump,Branch,MemRead,MemtoReg,ALUOp,MemWrite,ALUSrc,RegWrite);
        check(opcode, "101011", "sw",     '0','0','0','0','0',"00",'1','1','0', RegDst,Jump,Branch,MemRead,MemtoReg,ALUOp,MemWrite,ALUSrc,RegWrite);
        check(opcode, "000100", "beq",    '0','0','1','0','0',"01",'0','0','0', RegDst,Jump,Branch,MemRead,MemtoReg,ALUOp,MemWrite,ALUSrc,RegWrite);
        check(opcode, "001000", "addi",   '0','0','0','0','0',"00",'0','1','1', RegDst,Jump,Branch,MemRead,MemtoReg,ALUOp,MemWrite,ALUSrc,RegWrite);
        check(opcode, "000010", "j",      '0','1','0','0','0',"00",'0','0','0', RegDst,Jump,Branch,MemRead,MemtoReg,ALUOp,MemWrite,ALUSrc,RegWrite);
        -- unknown opcode: everything must be 0 (no accidental write)
        check(opcode, "111111", "unknown",'0','0','0','0','0',"00",'0','0','0', RegDst,Jump,Branch,MemRead,MemtoReg,ALUOp,MemWrite,ALUSrc,RegWrite);
        funct <= "100001";
        check(opcode, "000000", "lwr", '1','0','0','1','1',"00",'0','0','1', RegDst,Jump,Branch,MemRead,MemtoReg,ALUOp,MemWrite,ALUSrc,RegWrite);
        funct <= "000000";
        REPORT "tb_MainDecoder finished" SEVERITY NOTE;
        WAIT;
    END PROCESS;
END Behavioral;
