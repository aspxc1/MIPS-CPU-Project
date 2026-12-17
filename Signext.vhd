library ieee;
use ieee.std_logic_1164.all;

entity Signext is
    port (
        a : in  std_logic_vector(15 downto 0);
        y : out std_logic_vector(31 downto 0)
    );
end entity Signext;

architecture Behavioral of Signext is
begin
    y <= (15 downto 0 => a(15)) & a;
end architecture Behavioral;
