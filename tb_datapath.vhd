library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_datapath is
end entity tb_datapath;

architecture sim of tb_datapath is

    signal clk             : std_logic := '0';
    signal reset           : std_logic := '1';
    signal RegDst          : std_logic := '0';
    signal Jump            : std_logic := '0';
    signal Branch          : std_logic := '0';
    signal MemtoReg        : std_logic := '0';
    signal ALUSrc          : std_logic := '0';
    signal RegWrite        : std_logic := '0';
    signal ALUOperation    : std_logic_vector(3 downto 0)  := (others => '0');
    signal instruction_in  : std_logic_vector(31 downto 0) := (others => '0');
    signal dmem_read_data  : std_logic_vector(31 downto 0) := (others => '0');
    signal pc_out          : std_logic_vector(31 downto 0);
    signal alu_result_out  : std_logic_vector(31 downto 0);
    signal dmem_write_data : std_logic_vector(31 downto 0);

begin

    uut : entity work.datapath
        port map (
            clk             => clk,
            reset           => reset,
            RegDst          => RegDst,
            Jump            => Jump,
            Branch          => Branch,
            MemtoReg        => MemtoReg,
            ALUSrc          => ALUSrc,
            RegWrite        => RegWrite,
            ALUOperation    => ALUOperation,
            instruction_in  => instruction_in,
            dmem_read_data  => dmem_read_data,
            pc_out          => pc_out,
            alu_result_out  => alu_result_out,
            dmem_write_data => dmem_write_data
        );

    -- clock: 25 cycles of 10 ns
    clk_process : process
    begin
        for i in 0 to 24 loop
            clk <= '0';
            wait for 5 ns;
            clk <= '1';
            wait for 5 ns;
        end loop;
        wait;
    end process;

    -- stimulus: every instruction stays for one clock cycle (10 ns)
    stim_process : process
    begin
        -- reset
        reset <= '1';
        wait for 10 ns;
        reset <= '0';

        -- addi $2,$0,5
        instruction_in <= x"20020005";
        RegDst <= '0'; Jump <= '0'; Branch <= '0'; MemtoReg <= '0'; ALUSrc <= '1'; RegWrite <= '1';
        ALUOperation <= "0010"; dmem_read_data <= x"00000000";
        wait for 10 ns;

        -- addi $3,$0,12
        instruction_in <= x"2003000c";
        RegDst <= '0'; Jump <= '0'; Branch <= '0'; MemtoReg <= '0'; ALUSrc <= '1'; RegWrite <= '1';
        ALUOperation <= "0010"; dmem_read_data <= x"00000000";
        wait for 10 ns;

        -- addi $7,$3,-9
        instruction_in <= x"2067fff7";
        RegDst <= '0'; Jump <= '0'; Branch <= '0'; MemtoReg <= '0'; ALUSrc <= '1'; RegWrite <= '1';
        ALUOperation <= "0010"; dmem_read_data <= x"00000000";
        wait for 10 ns;

        -- or $4,$7,$2
        instruction_in <= x"00e22025";
        RegDst <= '1'; Jump <= '0'; Branch <= '0'; MemtoReg <= '0'; ALUSrc <= '0'; RegWrite <= '1';
        ALUOperation <= "0001"; dmem_read_data <= x"00000000";
        wait for 10 ns;

        -- and $5,$3,$4
        instruction_in <= x"00642824";
        RegDst <= '1'; Jump <= '0'; Branch <= '0'; MemtoReg <= '0'; ALUSrc <= '0'; RegWrite <= '1';
        ALUOperation <= "0000"; dmem_read_data <= x"00000000";
        wait for 10 ns;

        -- add $5,$5,$4
        instruction_in <= x"00a42820";
        RegDst <= '1'; Jump <= '0'; Branch <= '0'; MemtoReg <= '0'; ALUSrc <= '0'; RegWrite <= '1';
        ALUOperation <= "0010"; dmem_read_data <= x"00000000";
        wait for 10 ns;

        -- beq $5,$7,end   (not taken)
        instruction_in <= x"10a7000a";
        RegDst <= '0'; Jump <= '0'; Branch <= '1'; MemtoReg <= '0'; ALUSrc <= '0'; RegWrite <= '0';
        ALUOperation <= "0110"; dmem_read_data <= x"00000000";
        wait for 10 ns;

        -- slt $4,$3,$4
        instruction_in <= x"0064202a";
        RegDst <= '1'; Jump <= '0'; Branch <= '0'; MemtoReg <= '0'; ALUSrc <= '0'; RegWrite <= '1';
        ALUOperation <= "0111"; dmem_read_data <= x"00000000";
        wait for 10 ns;

        -- beq $4,$0,around   (taken)
        instruction_in <= x"10800001";
        RegDst <= '0'; Jump <= '0'; Branch <= '1'; MemtoReg <= '0'; ALUSrc <= '0'; RegWrite <= '0';
        ALUOperation <= "0110"; dmem_read_data <= x"00000000";
        wait for 10 ns;

        -- slt $4,$7,$2
        instruction_in <= x"00e2202a";
        RegDst <= '1'; Jump <= '0'; Branch <= '0'; MemtoReg <= '0'; ALUSrc <= '0'; RegWrite <= '1';
        ALUOperation <= "0111"; dmem_read_data <= x"00000000";
        wait for 10 ns;

        -- add $7,$4,$5
        instruction_in <= x"00853820";
        RegDst <= '1'; Jump <= '0'; Branch <= '0'; MemtoReg <= '0'; ALUSrc <= '0'; RegWrite <= '1';
        ALUOperation <= "0010"; dmem_read_data <= x"00000000";
        wait for 10 ns;

        -- sub $7,$7,$2
        instruction_in <= x"00e23822";
        RegDst <= '1'; Jump <= '0'; Branch <= '0'; MemtoReg <= '0'; ALUSrc <= '0'; RegWrite <= '1';
        ALUOperation <= "0110"; dmem_read_data <= x"00000000";
        wait for 10 ns;

        -- sw $7,68($3)
        instruction_in <= x"ac670044";
        RegDst <= '0'; Jump <= '0'; Branch <= '0'; MemtoReg <= '0'; ALUSrc <= '1'; RegWrite <= '0';
        ALUOperation <= "0010"; dmem_read_data <= x"00000000";
        wait for 10 ns;

        -- lw $2,80($0)
        instruction_in <= x"8c020050";
        RegDst <= '0'; Jump <= '0'; Branch <= '0'; MemtoReg <= '1'; ALUSrc <= '1'; RegWrite <= '1';
        ALUOperation <= "0010"; dmem_read_data <= x"00000007";
        wait for 10 ns;

        -- j end
        instruction_in <= x"08000011";
        RegDst <= '0'; Jump <= '1'; Branch <= '0'; MemtoReg <= '0'; ALUSrc <= '0'; RegWrite <= '0';
        ALUOperation <= "0010"; dmem_read_data <= x"00000000";
        wait for 10 ns;

        -- sw $2,84($0)
        instruction_in <= x"ac020054";
        RegDst <= '0'; Jump <= '0'; Branch <= '0'; MemtoReg <= '0'; ALUSrc <= '1'; RegWrite <= '0';
        ALUOperation <= "0010"; dmem_read_data <= x"00000000";
        wait for 10 ns;

        -- sw $7,12($0)
        instruction_in <= x"ac07000c";
        RegDst <= '0'; Jump <= '0'; Branch <= '0'; MemtoReg <= '0'; ALUSrc <= '1'; RegWrite <= '0';
        ALUOperation <= "0010"; dmem_read_data <= x"00000000";
        wait for 10 ns;

        -- lwr $8,$4,$5
        instruction_in <= x"00854021";
        RegDst <= '1'; Jump <= '0'; Branch <= '0'; MemtoReg <= '1'; ALUSrc <= '0'; RegWrite <= '1';
        ALUOperation <= "0010"; dmem_read_data <= x"00000007";
        wait for 10 ns;

        -- sw $8,16($0)
        instruction_in <= x"ac080010";
        RegDst <= '0'; Jump <= '0'; Branch <= '0'; MemtoReg <= '0'; ALUSrc <= '1'; RegWrite <= '0';
        ALUOperation <= "0010"; dmem_read_data <= x"00000000";
        wait for 10 ns;

        wait;
    end process;

end architecture sim;
