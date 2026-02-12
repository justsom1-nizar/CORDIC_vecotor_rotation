library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity CORDIC_algorithm_2 is
    generic (
        ITERATIONS : integer;
        vector_width : integer
    );
    port (
        clk : in std_logic;  -- Clock signal for pipelining
        index : in integer range 0 to ITERATIONS-1;
        x_in : in signed(vector_width-1 downto 0);
        y_in : in signed(vector_width-1 downto 0);
        z_in : in signed(vector_width-1 downto 0);
        lookup_angle_0 : in signed(vector_width-1 downto 0);
        lookup_angle_1 : in signed(vector_width-1 downto 0);

        x_out : out signed(vector_width-1 downto 0);
        y_out : out signed(vector_width-1 downto 0);
        z_out : out signed(vector_width-1 downto 0)
    );
end entity CORDIC_algorithm_2;

architecture structural of CORDIC_algorithm_2 is
    signal x_in_1, y_in_1, z_in_1 : signed(vector_width-1 downto 0);
    signal x_out_0, y_out_0, z_out_0 : signed(vector_width-1 downto 0);
    signal x_out_1, y_out_1, z_out_1 : signed(vector_width-1 downto 0);
    signal index_1 : integer range 0 to ITERATIONS-1;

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

begin

    -- Instantiate the two components
    unit0: CORDIC_algorithm
        generic map (
            ITERATIONS => ITERATIONS,
            vector_width => vector_width
        )
        port map (
            index => index,
            x_in => x_in,
            y_in => y_in,
            z_in => z_in,
            lookup_angle => lookup_angle_0,

            x_out => x_out_0,
            y_out => y_out_0,
            z_out => z_out_0
        );

    index_1<=index+1;
    unit1: CORDIC_algorithm
        generic map (
            ITERATIONS => ITERATIONS,
            vector_width => vector_width
        )
        port map (
            index => index_1,
            x_in => x_in_1,
            y_in => y_in_1,
            z_in => z_in_1,
            lookup_angle => lookup_angle_1,
            x_out => x_out_1,
            y_out => y_out_1,
            z_out => z_out_1
        );
    process(clk)
    begin
        if rising_edge(clk) then
            x_in_1 <= x_out_0;
            y_in_1 <= y_out_0;
            z_in_1 <= z_out_0;

            x_out <= x_out_1;
            y_out <= y_out_1;
            z_out <= z_out_1;
        end if;
    end process;
end architecture structural;