library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity algorithm_tb is
end entity algorithm_tb;

architecture behavior of algorithm_tb is
    -- Component Declaration for the Unit Under Test (UUT)
    component CORDIC_algorithm
        generic (
            ITERATIONS : integer;
            vector_width : integer
        );
        port (
            index : in integer range 0 to ITERATIONS-1;
            x_in : in signed(vector_width-1 downto 0);
            y_in : in signed(vector_width-1 downto 0);
            z_in : in signed(vector_width-1 downto 0);
            lookup_angle : in signed(vector_width-1 downto 0);

            x_out : out signed(vector_width-1 downto 0);
            y_out : out signed(vector_width-1 downto 0);
            z_out : out signed(vector_width-1 downto 0)
        );
    end component;

    -- Constants
    constant ITERATIONS : integer := 12;
    constant vector_width : integer := 32;
    -- Signals for connecting to the UUT
    signal index : integer range 0 to ITERATIONS-1;
    signal x_in : signed(vector_width-1 downto 0);
    signal y_in : signed(vector_width-1 downto 0);
    signal z_in : signed(vector_width-1 downto 0);
    signal lookup_angle : signed(vector_width-1 downto 0);
    signal x_out : signed(vector_width-1 downto 0);
    signal y_out : signed(vector_width-1 downto 0);
    signal z_out : signed(vector_width-1 downto 0);

begin
    -- Instantiate the Unit Under Test (UUT)
    uut: CORDIC_algorithm
        generic map (
            ITERATIONS => ITERATIONS,
            vector_width => vector_width
        )
        port map (
            index => index,
            x_in => x_in,
            y_in => y_in,
            z_in => z_in,
            lookup_angle => lookup_angle,

            x_out => x_out,
            y_out => y_out,
            z_out => z_out
        );

    -- Stimulus process
    stim_proc: process
    begin
        -- Test case 0
        index <= 0;
        x_in <= x"00000100";  -- Example input
        y_in <= x"00000000";
        z_in <= x"00011800";
        lookup_angle <= to_signed(46080, vector_width);
        wait for 10 ns;
        ASSERT (x_out = x"00000100") REPORT "Test case 0 failed for x_out" SEVERITY error;
        ASSERT (y_out = x"00000100") REPORT "Test case 0 failed for y_out" SEVERITY error;
        ASSERT(z_out = x"00006400") REPORT "Test case 0 failed for z_out" SEVERITY error;
        -- Test case 1
        report "Passed test case 0";
        index <= 1;
        x_in <= x"00000100";  -- Example input
        y_in <= x"00000100";
        z_in <= x"00006400";  -- Example z_in value (negative angle)
        lookup_angle <= to_signed(27202, vector_width);  -- Example lookup_angle value
        wait for 10 ns;

        ASSERT (x_out = x"00000080") REPORT "Test case 1 failed for x_out" SEVERITY error;
        ASSERT (y_out = x"00000180") REPORT "Test case 1 failed for y_out" SEVERITY error;
        ASSERT (z_out = x"FFFFF9BE") REPORT "Test case 1 failed for z_out" SEVERITY error; 
        report "Passed test case 1";
        -- Test case 2
        index <= 2;
        x_in <= x"00000080";
        y_in <= x"00000180";
        z_in <= x"FFFFF9BE";
        lookup_angle <= to_signed(14373, vector_width);
        wait for 10 ns;
        ASSERT (x_out = x"000000e0") REPORT "Test case 2 failed for x_out" SEVERITY error;
        ASSERT (y_out = x"00000160") REPORT "Test case 2 failed for y_out" SEVERITY error;
        ASSERT (z_out = x"000031E3") REPORT "Test case 2 failed for z_out" SEVERITY error; 
        report "Passed test case 2";
        -- Add more test cases as needed
        -- Test case 3
        index <= 3;
        x_in <= x"000000e0";
        y_in <= x"00000160";
        z_in <= x"000031E3";
        lookup_angle <= to_signed(7296, vector_width);

        wait for 10 ns;
        ASSERT (x_out = x"000000b4") REPORT "Test case 3 failed for x_out" SEVERITY error;
        ASSERT (y_out = x"0000017c") REPORT "Test case 3 failed for y_out" SEVERITY error;
        ASSERT (z_out = x"00001563") REPORT "Test case 3 failed for z_out" SEVERITY error;
        report "Passed test case 3";

        --test case 4
        index <= 0;
        x_in <= x"00000100";  -- Example input
        y_in <= x"00000000";
        z_in <= x"FFFEE800";  -- -70 degrees
        lookup_angle <= to_signed(46080, vector_width);
        wait for 10 ns;
        ASSERT (x_out = x"00000100") REPORT "Test case 4 failed for x_out" SEVERITY error;
        ASSERT (y_out = x"00000100") REPORT "Test case 4 failed for y_out" SEVERITY error;
        ASSERT(z_out = x"FFFF6400") REPORT "Test case 4 failed for z_out" SEVERITY error;
        wait;
    end process;

end architecture behavior;
