library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_ALUControl is
end tb_ALUControl;

architecture Behavioral of tb_ALUControl is
    signal ALUOp : STD_LOGIC_VECTOR(1 DOWNTO 0);
    signal funct : STD_LOGIC_VECTOR(5 downto 0);
    signal ALUOperation : STD_LOGIC_VECTOR(3 DOWNTO 0);

begin

    uut: entity work.ALUControl
    port map (
        ALUOp => ALUOp,
        funct => funct,
        ALUOperation => ALUOperation
    );

    stim_proc: process
    begin
        ALUOp <= "00";
        funct <= "100010"; -- ALUOperation should be 0010 regardless of funct
        wait for 10 ns;
        funct <= "100001"; -- Still 0010
        wait for 10 ns;

        ALUOp <= "01";  -- ALUOperation should be 0110
        wait for 10 ns;

        ALUOp <= "10";
        funct <= "100100"; -- AND, 0000
        wait for 10 ns;
        funct <= "100101"; -- OR, 0001
        wait for 10 ns;
        wait;
    end process;
end architecture Behavioral;