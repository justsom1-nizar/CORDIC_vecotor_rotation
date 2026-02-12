library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity CORDIC is
    generic (
        vector_width : integer := 16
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
end entity CORDIC;

architecture rtl of CORDIC is
    constant ITERATIONS : integer := 12;

    signal x_reg, y_reg, z_reg : signed(vector_width-1 downto 0);

    signal x_8, y_8, z_8 : signed(vector_width-1 downto 0);

    signal x_final, y_final : signed(vector_width-1 downto 0);

    signal lookup_angle_0 : signed(vector_width-1 downto 0) := to_signed(46080, vector_width);
    signal lookup_angle_1 : signed(vector_width-1 downto 0) := to_signed(27202, vector_width);
    signal lookup_angle_2 : signed(vector_width-1 downto 0) := to_signed(14373, vector_width);
    signal lookup_angle_3 : signed(vector_width-1 downto 0) := to_signed(7296, vector_width);
    signal lookup_angle_4 : signed(vector_width-1 downto 0) := to_signed(3662, vector_width);
    signal lookup_angle_5 : signed(vector_width-1 downto 0) := to_signed(1832, vector_width);
    signal lookup_angle_6 : signed(vector_width-1 downto 0) := to_signed(916, vector_width);
    signal lookup_angle_7 : signed(vector_width-1 downto 0) := to_signed(458, vector_width);
    signal lookup_angle_8 : signed(vector_width-1 downto 0) := to_signed(229, vector_width);
    signal lookup_angle_9 : signed(vector_width-1 downto 0) := to_signed(114, vector_width);
    signal lookup_angle_10 : signed(vector_width-1 downto 0) := to_signed(57, vector_width);
    signal lookup_angle_11 : signed(vector_width-1 downto 0) := to_signed(28, vector_width);

    component CORDIC_algorithm_8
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
            lookup_angle_4 : in signed(vector_width-1 downto 0);
            lookup_angle_5 : in signed(vector_width-1 downto 0);
            lookup_angle_6 : in signed(vector_width-1 downto 0);
            lookup_angle_7 : in signed(vector_width-1 downto 0);

            x_out : out signed(vector_width-1 downto 0);
            y_out : out signed(vector_width-1 downto 0);
            z_out : out signed(vector_width-1 downto 0)
        );
    end component;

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
    -- Initialize the registers
    process(clk, rst)
    begin
        if rst = '1' then
            x_reg <= (others => '0');
            y_reg <= (others => '0');
            z_reg <= (others => '0');
        elsif rising_edge(clk) then
            x_reg <= signed(x_in);
            y_reg <= signed(y_in);
            z_reg <= signed(angle);
        end if;
    end process;

    -- Instantiate algorithm_8 for iterations 0-7
    algo_8: CORDIC_algorithm_8
        generic map (
            ITERATIONS => ITERATIONS,
            vector_width => vector_width
        )
        port map (
            clk => clk,
            index => 0,
            x_in => x_reg,
            y_in => y_reg,
            z_in => z_reg,
            lookup_angle_0 => lookup_angle_0,
            lookup_angle_1 => lookup_angle_1,
            lookup_angle_2 => lookup_angle_2,
            lookup_angle_3 => lookup_angle_3,
            lookup_angle_4 => lookup_angle_4,
            lookup_angle_5 => lookup_angle_5,
            lookup_angle_6 => lookup_angle_6,
            lookup_angle_7 => lookup_angle_7,

            x_out => x_8,
            y_out => y_8,
            z_out => z_8
        );

    algo_4: CORDIC_algorithm_4
        generic map (
            ITERATIONS => ITERATIONS,
            vector_width => vector_width
        )
        port map (
            clk => clk,
            index => 8,
            x_in => x_8,
            y_in => y_8,
            z_in => z_8,

            lookup_angle_0 => lookup_angle_8,
            lookup_angle_1 => lookup_angle_9,
            lookup_angle_2 => lookup_angle_10,
            lookup_angle_3 => lookup_angle_11,

            x_out => x_final,
            y_out => y_final,
            z_out => open
        );

    -- Output assignment
    x_out <= std_logic_vector(x_final);
    y_out <= std_logic_vector(y_final);

end architecture rtl;