library ieee;
use ieee.std_logic_1164.all;

entity MUX2 is
    generic (
        width : natural := 32
    );
    port (
        d0 : in  std_logic_vector(width - 1 downto 0);
        d1 : in  std_logic_vector(width - 1 downto 0);
        s  : in  std_logic;
        y  : out std_logic_vector(width - 1 downto 0)
    );
end entity MUX2;

architecture Behavioral of MUX2 is
begin
    y <= d1 when s = '1' else d0;
end architecture Behavioral;
