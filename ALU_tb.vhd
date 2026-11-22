library IEEE;
use IEEE.STD_LOGIC_1164.all; 
use IEEE.NUMERIC_STD.all;

entity alu_tb is
end entity alu_tb;

architecture tb of alu_tb is
    signal data1 : std_logic_vector(31 downto 0);
    signal data2 : std_logic_vector(31 downto 0);
    signal aluop : std_logic_vector(3 downto 0);
    signal dataout: std_logic_vector(31 downto 0);
    signal zflag: std_logic;
begin

    uut: entity work.alu
    port map( data1 => data1, data2 => data2, aluop => aluop, dataout => dataout, zflag => zflag);

    stim_proc: process 
    begin
        data1 <= x"0000000A"; data2 <= x"00000008";
        aluop <= "0000"; wait for 100 ns; --AND
        aluop <= "0001"; wait for 100 ns; --OR
        data2 <= x"0000000A";
        aluop <= "0010"; wait for 100 ns; --ADD
        aluop <= "0110"; wait for 100 ns; --SUB + Zflag
        aluop <= "1100"; wait for 100 ns; -- NOR
        aluop <= "0111"; wait for 100 ns; --SLT, 0
        data2 <= x"0000000C";
        aluop <= "0111"; wait for 100 ns; --SLT, 1
        wait;
    end process;

end tb;

