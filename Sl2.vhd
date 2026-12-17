library ieee;
use ieee.std_logic_1164.all;

entity Sl2 is
    generic (
        width : natural := 32
    );
    port (
        a : in  std_logic_vector(width - 1 downto 0);
        y : out std_logic_vector(width - 1 downto 0)
    );
end entity Sl2;

architecture Behavioral of Sl2 is
begin
    y <= a(width - 3 downto 0) & "00";
end architecture Behavioral;
