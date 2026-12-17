library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;


entity InstructionMemory is
    port (
        read_address : in STD_LOGIC_VECTOR(31 downto 0);
        instruction : out STD_LOGIC_VECTOR(31 downto 0)
    );
end InstructionMemory;


architecture Behavioral of InstructionMemory is

    type instruction_array is array (0 to 63) of
        std_logic_vector(31 downto 0);
        
    constant instructions : instruction_array := (
        0  => x"20020005", -- main: addi $2, $0, 5
        1  => x"2003000c", -- addi $3, $0, 12
        2  => x"2067fff7", -- addi $7, $3, -9
        3  => x"00e22025", -- or   $4, $7, $2
        4  => x"00642824", -- and  $5, $3, $4
        5  => x"00a42820", -- add  $5, $5, $4
        6  => x"10a7000a", -- beq  $5, $7, end
        7  => x"0064202a", -- slt  $4, $3, $4
        8  => x"10800001", -- beq  $4, $0, around
        9  => x"20050000", -- addi $5, $0, 0
        10 => x"00e2202a", -- around: slt  $4, $7, $2
        11 => x"00853820", -- add  $7, $4, $5
        12 => x"00e23822", -- sub  $7, $7, $2
        13 => x"ac670044", -- sw   $7, 68($3)
        14 => x"8c020050", -- lw   $2, 80($0)
        15 => x"08000011", -- j    end
        16 => x"20020001", -- addi $2, $0, 1
        17 => x"ac020054", -- end: sw   $2, 84($0)
        -- extra instructions for lwr
        18 => x"ac07000c", -- sw   $7, 12($0)    Mem[12] = 7
        19 => x"00854021", -- lwr  $8, $4, $5
        20 => x"ac080010", -- sw   $8, 16($0), expect 7 at Mem[16] if lwr works
        others => (others => '0')
    );
    begin

    instruction <= instructions(to_integer(unsigned( read_address(7 downto 2) )));
end Behavioral;