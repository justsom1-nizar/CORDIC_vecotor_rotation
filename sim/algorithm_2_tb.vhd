library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity algorithm_2_tb is
end entity algorithm_2_tb;

architecture testbench of algorithm_2_tb is
    constant ITERATIONS : integer := 16;
    constant CLK_PERIOD : time := 10 ns;

    signal clk : std_logic := '0';
    signal index : integer range 0 to ITERATIONS-1 := 0;
    signal x_in : signed(15 downto 0) := (others => '0');
    signal y_in : signed(15 downto 0) := (others => '0');
    signal z_in : signed(15 downto 0) := (others => '0');
    signal x_out : signed(15 downto 0);
    signal y_out : signed(15 downto 0);
    signal z_out : signed(15 downto 0);

    signal lookup_angle_0 : signed(15 downto 0) := to_signed(46080, 16);
    signal lookup_angle_1 : signed(15 downto 0) := to_signed(27202, 16);
    signal lookup_angle_2 : signed(15 downto 0) := to_signed(14373, 16);
    signal lookup_angle_3 : signed(15 downto 0) := to_signed(7296, 16);
    signal lookup_angle_4 : signed(15 downto 0) := to_signed(3662, 16);
    signal lookup_angle_5 : signed(15 downto 0) := to_signed(1832, 16);
    signal lookup_angle_6 : signed(15 downto 0) := to_signed(916, 16);
    signal lookup_angle_7 : signed(15 downto 0) := to_signed(458, 16);
    signal lookup_angle_8 : signed(15 downto 0) := to_signed(229, 16);
    signal lookup_angle_9 : signed(15 downto 0) := to_signed(114, 16);
    signal lookup_angle_10 : signed(15 downto 0) := to_signed(57, 16);
    signal lookup_angle_11 : signed(15 downto 0) := to_signed(28, 16);
    component CORDIC_algorithm_2
        generic (
            ITERATIONS : integer
        );
        port (
            clk : in std_logic;
            index : in integer range 0 to ITERATIONS-1;
            x_in : in signed(15 downto 0);
            y_in : in signed(15 downto 0);
            z_in : in signed(15 downto 0);
            lookup_angle_0 : in signed(15 downto 0);
            lookup_angle_1 : in signed(15 downto 0);
            x_out : out signed(15 downto 0);
            y_out : out signed(15 downto 0);
            z_out : out signed(15 downto 0)
        );
    end component;

begin
    dut: CORDIC_algorithm_2
        generic map (
            ITERATIONS => ITERATIONS
        )
        port map (
            clk => clk,
            index => index,
            x_in => x_in,
            y_in => y_in,
            z_in => z_in,
            lookup_angle_0 => lookup_angle_0,
            lookup_angle_1 => lookup_angle_1,
            x_out => x_out,
            y_out => y_out,
            z_out => z_out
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
        wait for CLK_PERIOD;
        x_in <= x"0100";  -- Example input
        y_in <= x"0000";
        z_in <= x"1800";

        lookup_angle_0 <= lookup_angle_0;
        lookup_angle_1 <= lookup_angle_1;
        index <= 0;

        wait for CLK_PERIOD*2;

        
        ASSERT (x_out = x"0080") REPORT "Test case 1 failed for x_out" SEVERITY error;
        ASSERT (y_out = x"0180") REPORT "Test case 1 failed for y_out" SEVERITY error;
        ASSERT (z_out = x"F9BE") REPORT "Test case 1 failed for z_out" SEVERITY error; 
        report "Passed test case 1";

        wait;
    end process;
end architecture testbench;