LIBRARY IEEE;
use IEEE.std_logic_1164.all;
USE IEEE.NUMERIC_STD.ALL;
ENTITY Alu IS
     PORT (
          data1 ,data2: in std_logic_vector(31 downTo 0);
          aluop: in std_logic_vector(3 downTo 0);
          dataout: out std_logic_vector(31 downTo 0);
          zflag: out std_Logic
     );
END Alu;
ARCHITECTURE Behavioral OF Alu IS
 signal A, B,s : std_logic_vector(31 downTo 0);
 signal result: std_logic_vector(31 downTo 0);
 signal cin : signed(31 downTo 0);
 signal overflow : std_logic;
BEGIN
     
     A<= not data1 when aluop(3) ='1' else data1;
     B<= not data2 when aluop(2) ='1' else data2;
     cin <= (0=> aluop(2), others => '0');
     s <= std_logic_vector(signed(A) + signed(B) + cin);

     overflow <= (A(31) xnor B(31)) and (A(31) xor s(31));

     
     result <=  A and B when aluop(1 downTo 0) ="00" else
                A or B when aluop(1 downTo 0) ="01" else
                s when aluop(1 downTo 0) = "10" else
                (0 => s(31) xor overflow, others => '0');
                
     dataout <= result;
     zflag <= '1' when result = (31 downTo 0 => '0') else '0';
END Behavioral;
