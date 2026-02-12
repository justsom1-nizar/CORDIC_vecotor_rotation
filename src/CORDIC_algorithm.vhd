library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity CORDIC_algorithm is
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

        -- Add your ports here
    );
end entity CORDIC_algorithm;

architecture structural of CORDIC_algorithm is
signal x_shifted, y_shifted : signed(vector_width-1 downto 0);
signal x_next, y_next : signed(vector_width-1 downto 0);
signal z_next : signed(vector_width-1 downto 0);
signal sign_omega : std_logic;
-- signal lookup_angle : signed(15 downto 0);

-- component angle_lut
--     generic (
--         OUT_W : positive := 16
--     );
--     port (
--         addr  : in  unsigned(3 downto 0);
--         angle : out signed(OUT_W-1 downto 0)
--     );
-- end component;

begin
    -- lut: angle_lut
    --     port map (
    --         addr => to_unsigned(index, 4),
    --         angle => lookup_angle
    --     );
    sign_omega <= z_in(vector_width-1);
    x_shifted <= shift_right(x_in, index);
    y_shifted <= shift_right(y_in, index);
    
    x_out <= x_in - y_shifted when sign_omega = '0' else x_in + y_shifted;
    y_out <= y_in + x_shifted when sign_omega = '0' else y_in - x_shifted;
    z_out <= z_in - lookup_angle when sign_omega = '0' else z_in + lookup_angle;
    
end architecture structural;