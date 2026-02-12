library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity CORDIC_algorithm_8 is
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
        lookup_angle_2 : in signed(vector_width-1 downto 0);
        lookup_angle_3 : in signed(vector_width-1 downto 0);
        lookup_angle_4 : in signed(vector_width-1 downto 0);
        lookup_angle_5 : in signed(vector_width-1 downto 0);
        lookup_angle_6 : in signed(vector_width-1 downto 0);
        lookup_angle_7 : in signed(vector_width-1 downto 0);
        x_out : out signed(vector_width-1 downto 0);
        y_out : out signed(vector_width-1 downto 0);
        z_out : out signed(vector_width-1 downto 0)
    );
end entity CORDIC_algorithm_8;

architecture structural of CORDIC_algorithm_8 is
    -- Signals for pipeline stages
    signal x_in_intermediate, y_in_intermediate, z_in_intermediate : signed(vector_width-1 downto 0);
    signal sign_in_intermediate : std_logic;
    signal index_4 : integer range 0 to ITERATIONS-1;
    component CORDIC_algorithm_4
        generic (
            ITERATIONS : integer;
            vector_width : integer
        );
        port (
            clk : in std_logic;
            index : in integer range 0 to ITERATIONS-1;
            x_in : in signed(vector_width-1 downto 0);
            y_in : in signed(vector_width-1 downto 0);
            z_in : in signed(vector_width-1 downto 0);
            lookup_angle_0 : in signed(vector_width-1 downto 0);
            lookup_angle_1 : in signed(vector_width-1 downto 0);
            lookup_angle_2 : in signed(vector_width-1 downto 0);
            lookup_angle_3 : in signed(vector_width-1 downto 0);

            x_out : out signed(vector_width-1 downto 0);
            y_out : out signed(vector_width-1 downto 0);
            z_out : out signed(vector_width-1 downto 0)
        );
    end component;

begin
    -- Instantiate the two algorithm_4 components
    stage0_3: CORDIC_algorithm_4
        generic map (
            ITERATIONS => ITERATIONS,
            vector_width => vector_width
        )
        port map (
            clk => clk,
            index => index,
            x_in => x_in,
            y_in => y_in,
            z_in => z_in,
            lookup_angle_0 => lookup_angle_0,
            lookup_angle_1 => lookup_angle_1,
            lookup_angle_2 => lookup_angle_2,
            lookup_angle_3 => lookup_angle_3,
            x_out => x_in_intermediate,
            y_out => y_in_intermediate,
            z_out => z_in_intermediate
        );
    index_4 <= index + 4;
    stage4_7: CORDIC_algorithm_4
        generic map (
            ITERATIONS => ITERATIONS,
            vector_width => vector_width
        )
        port map (
            clk => clk,
            index => index_4,
            x_in => x_in_intermediate,
            y_in => y_in_intermediate,
            z_in => z_in_intermediate,
            lookup_angle_0 => lookup_angle_4,
            lookup_angle_1 => lookup_angle_5,
            lookup_angle_2 => lookup_angle_6,
            lookup_angle_3 => lookup_angle_7,
            x_out => x_out,
            y_out => y_out,
            z_out => z_out
        );

end architecture structural;
