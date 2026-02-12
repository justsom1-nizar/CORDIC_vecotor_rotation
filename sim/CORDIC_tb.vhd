library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity CORDIC_tb is
end entity CORDIC_tb;

architecture testbench of CORDIC_tb is
    constant CLK_PERIOD : time := 10 ns;
    constant VECTOR_WIDTH : integer := 32;
    signal clk : std_logic := '0';
    signal rst : std_logic := '1';
    signal angle : std_logic_vector(VECTOR_WIDTH-1 downto 0) := (others => '0');
    signal x_in : std_logic_vector(VECTOR_WIDTH-1 downto 0) := (others => '0');
    signal y_in : std_logic_vector(VECTOR_WIDTH-1 downto 0) := (others => '0');
    signal x_out : std_logic_vector(VECTOR_WIDTH-1 downto 0);
    signal y_out : std_logic_vector(VECTOR_WIDTH-1 downto 0);

    component CORDIC
        generic (
            vector_width : integer := VECTOR_WIDTH
        );
        port (
            clk : in std_logic;
            rst : in std_logic;
            angle : in std_logic_vector(vector_width-1 downto 0);
            x_in : in std_logic_vector(vector_width-1 downto 0);
            y_in : in std_logic_vector(vector_width-1 downto 0);
            x_out : out std_logic_vector(vector_width-1 downto 0);
            y_out : out std_logic_vector(vector_width-1 downto 0)
        );
    end component;

begin
    dut: CORDIC
        port map (
            clk => clk,
            rst => rst,
            angle => angle,
            x_in => x_in,
            y_in => y_in,
            x_out => x_out,
            y_out => y_out
        );

    clk_process : process
    begin
        clk <= '0';
        wait for CLK_PERIOD / 2;
        clk <= '1';
        wait for CLK_PERIOD / 2;
    end process;

    stim_process : process
    begin
        rst <= '1';
        wait for CLK_PERIOD;
        rst <= '0';
        
        -- Test case 1: x=1, y=0, rotate by 70 degrees
        x_in <= x"00000100";
        y_in <= x"00000000";
        angle<= x"00011800";  -- 70*1024 degrees
        
        wait for CLK_PERIOD * 13;
        ASSERT (x_out = x"00000093") REPORT "Test case 1 failed for x_out" SEVERITY error;
        ASSERT (y_out = x"0000018A") REPORT "Test case 1 failed for y_out" SEVERITY error;
        report "Test case 1 completed";
        
            -- Test case 2: x=1, y=0, rotate by -70 degrees
        
        x_in <= x"00000100";
        y_in <= x"00000000";
        angle<= x"FFFEE800";  -- -70*1024 degrees
        
        wait for CLK_PERIOD * 13;
        ASSERT (x_out = x"0000008d") REPORT "Test case 2 failed for x_out" SEVERITY error;
        ASSERT (y_out = x"fffffe76") REPORT "Test case 2 failed for y_out" SEVERITY error;
        report "Test case 2 completed";

        wait;
    end process;

end architecture testbench;