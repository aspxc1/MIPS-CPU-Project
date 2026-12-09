library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity DataMemory is
    port (
        address : in  std_logic_vector(31 downto 0);
        mem_write : in  std_logic;
        mem_read : in  std_logic;
        clk : in  std_logic;
        write_data : in  std_logic_vector(31 downto 0);
        read_data : out std_logic_vector(31 downto 0)
    );
end DataMemory;

architecture Behavioral of DataMemory is

    type data_array is array (0 to 63) of
        std_logic_vector(31 downto 0);
        
    signal data : data_array := (
        others => (others => '0')
    );
begin


    process(clk)
    begin
        if rising_edge(clk) then
            if mem_write = '1' then
                data(to_integer(unsigned( address(7 downto 2)))) <= write_data;
            end if;
        end if;
    end process;

    read_data <= data(to_integer(unsigned( address(7 downto 2)))) when mem_read = '1' else (others => 'Z');

end Behavioral;