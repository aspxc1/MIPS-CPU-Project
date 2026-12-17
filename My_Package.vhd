library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

package My_Package is

    component flopr is
        generic (width : natural := 32);
        port (
            clk   : in  std_logic;
            reset : in  std_logic;
            d     : in  std_logic_vector(width - 1 downto 0);
            q     : out std_logic_vector(width - 1 downto 0)
        );
    end component;

    component MUX2 is
        generic (width : natural := 32);
        port (
            d0 : in  std_logic_vector(width - 1 downto 0);
            d1 : in  std_logic_vector(width - 1 downto 0);
            s  : in  std_logic;
            y  : out std_logic_vector(width - 1 downto 0)
        );
    end component;

    component Sl2 is
        generic (width : natural := 32);
        port (
            a : in  std_logic_vector(width - 1 downto 0);
            y : out std_logic_vector(width - 1 downto 0)
        );
    end component;

    component Signext is
        port (
            a : in  std_logic_vector(15 downto 0);
            y : out std_logic_vector(31 downto 0)
        );
    end component;

    component Alu is
        port (
            data1   : in  std_logic_vector(31 downto 0);
            data2   : in  std_logic_vector(31 downto 0);
            aluop   : in  std_logic_vector(3 downto 0);
            dataout : out std_logic_vector(31 downto 0);
            zflag   : out std_logic
        );
    end component;

    component RegisterFile is
        port (
            read_sel1  : in  std_logic_vector(4 downto 0);
            read_sel2  : in  std_logic_vector(4 downto 0);
            write_sel  : in  std_logic_vector(4 downto 0);
            write_ena  : in  std_logic;
            clk        : in  std_logic;
            write_data : in  std_logic_vector(31 downto 0);
            data1      : out std_logic_vector(31 downto 0);
            data2      : out std_logic_vector(31 downto 0)
        );
    end component;

    component Adder is
        generic (width : natural := 32);
        port (
            a, b : in  std_logic_vector(width - 1 downto 0);
            y    : out std_logic_vector(width - 1 downto 0)
        );
    end component;

    component MainDecoder is
        port (
            opcode   : in  std_logic_vector(5 downto 0);
            funct    : in  std_logic_vector(5 downto 0);
            RegDst   : out std_logic;
            Jump     : out std_logic;
            Branch   : out std_logic;
            MemRead  : out std_logic;
            MemtoReg : out std_logic;
            ALUOp    : out std_logic_vector(1 downto 0);
            MemWrite : out std_logic;
            ALUSrc   : out std_logic;
            RegWrite : out std_logic
        );
    end component;

    component ALUControl is
        port (
            ALUOp        : in  std_logic_vector(1 downto 0);
            funct        : in  std_logic_vector(5 downto 0);
            ALUOperation : out std_logic_vector(3 downto 0)
        );
    end component;

    component ControlUnit is
        port (
            opcode       : in  std_logic_vector(5 downto 0);
            funct        : in  std_logic_vector(5 downto 0);
            RegDst       : out std_logic;
            Jump         : out std_logic;
            Branch       : out std_logic;
            MemRead      : out std_logic;
            MemtoReg     : out std_logic;
            MemWrite     : out std_logic;
            ALUSrc       : out std_logic;
            RegWrite     : out std_logic;
            ALUOperation : out std_logic_vector(3 downto 0)
        );
    end component;

    component InstructionMemory is
        port (
            read_address : in  std_logic_vector(31 downto 0);
            instruction  : out std_logic_vector(31 downto 0)
        );
    end component;

    component DataMemory is
        port (
            address    : in  std_logic_vector(31 downto 0);
            mem_write  : in  std_logic;
            mem_read   : in  std_logic;
            clk        : in  std_logic;
            write_data : in  std_logic_vector(31 downto 0);
            read_data  : out std_logic_vector(31 downto 0)
        );
    end component;

component datapath is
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
    end component;

    component MIPS is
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
    end component;

end package My_Package;
