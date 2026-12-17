LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY ALUControl IS
    PORT (
        ALUOp   : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
        funct   : IN STD_LOGIC_VECTOR(5 DOWNTO 0);
        ALUOperation   : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
    );
END ALUControl;

ARCHITECTURE Behavioral OF ALUControl IS
BEGIN
    PROCESS (ALUOp, funct)
    BEGIN
        IF ALUOp = "00" THEN
            ALUOperation <= "0010";
        ELSIF ALUOp = "01" THEN
            ALUOperation <= "0110";
        ELSE
            CASE funct IS
                WHEN "100100" => ALUOperation <= "0000"; -- AND
                WHEN "100101" => ALUOperation <= "0001"; -- OR
                WHEN "100000" => ALUOperation <= "0010"; -- ADD
                WHEN "100010" => ALUOperation <= "0110"; -- SUB
                WHEN "100111" => ALUOperation <= "1100"; -- NOR
                WHEN "101010" => ALUOperation <= "0111"; -- SLT
                WHEN OTHERS   => ALUOperation <= "0000";
            END CASE;
        END IF;
    END PROCESS;
END Behavioral;
        