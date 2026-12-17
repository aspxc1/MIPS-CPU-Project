LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

-- Supported: R-type(000000), lw(100011), sw(101011), beq(000100), addi(001000), j(000010)
ENTITY MainDecoder IS
    PORT (
        opcode   : IN  STD_LOGIC_VECTOR(5 DOWNTO 0);
        funct     : IN STD_LOGIC_VECTOR(5 DOWNTO 0);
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
END MainDecoder;

ARCHITECTURE Behavioral OF MainDecoder IS
    -- controls = RegDst & Jump & Branch & MemRead & MemtoReg & ALUOp(2) & MemWrite & ALUSrc & RegWrite
    SIGNAL controls : STD_LOGIC_VECTOR(9 DOWNTO 0);
BEGIN

controls <= "1001100001"     WHEN opcode = "000000" AND funct = "100001" ELSE          -- lwr
            "1000010001"     WHEN opcode = "000000" ELSE                           -- R-type
            "0001100011"     WHEN opcode = "100011" ELSE                           -- lw
            "0000000110"     WHEN opcode = "101011" ELSE                           -- sw
            "0010001000"     WHEN opcode = "000100" ELSE                           -- beq
            "0000000011"     WHEN opcode = "001000" ELSE                           -- addi
            "0100000000"     WHEN opcode = "000010" ELSE                           -- j
            "0000000000";                                                          -- unknown, leave as deafult

    RegDst   <= controls(9);
    Jump     <= controls(8);
    Branch   <= controls(7);
    MemRead  <= controls(6);
    MemtoReg <= controls(5);
    ALUOp    <= controls(4 DOWNTO 3);
    MemWrite <= controls(2);
    ALUSrc   <= controls(1);
    RegWrite <= controls(0);
END Behavioral;
