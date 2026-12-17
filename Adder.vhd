
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Adder is
    generic (width : natural := 32);
    port (
        a, b : in  std_logic_vector(width - 1 downto 0);
        y    : out std_logic_vector(width - 1 downto 0)
    );
end Adder;

architecture Behavioral of Adder is
begin

    y <= std_logic_vector(unsigned(a) + unsigned(b));

end Behavioral;
