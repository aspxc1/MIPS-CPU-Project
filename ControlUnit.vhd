LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE work.My_Package.ALL;

ENTITY ControlUnit IS
    PORT (
        opcode       : IN  STD_LOGIC_VECTOR(5 DOWNTO 0);
        funct        : IN  STD_LOGIC_VECTOR(5 DOWNTO 0);
        RegDst       : OUT STD_LOGIC;
        Jump         : OUT STD_LOGIC;
        Branch       : OUT STD_LOGIC;
        MemRead      : OUT STD_LOGIC;
        MemtoReg     : OUT STD_LOGIC;
        MemWrite     : OUT STD_LOGIC;
        ALUSrc       : OUT STD_LOGIC;
        RegWrite     : OUT STD_LOGIC;
        ALUOperation : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
    );
END ControlUnit;

ARCHITECTURE Behavioral OF ControlUnit IS
    SIGNAL ALUOp_s : STD_LOGIC_VECTOR(1 DOWNTO 0);
BEGIN
    md: MainDecoder
        PORT MAP (
            opcode   => opcode,
            funct    => funct,
            RegDst   => RegDst,
            Jump     => Jump,
            Branch   => Branch,
            MemRead  => MemRead,
            MemtoReg => MemtoReg,
            ALUOp    => ALUOp_s,
            MemWrite => MemWrite,
            ALUSrc   => ALUSrc,
            RegWrite => RegWrite
        );

    ac: ALUControl
        PORT MAP (
            ALUOp        => ALUOp_s,
            funct        => funct,
            ALUOperation => ALUOperation
        );
END Behavioral;