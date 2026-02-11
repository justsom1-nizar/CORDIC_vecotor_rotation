library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity angle_lut is
  generic (
    OUT_W : positive := 16                 -- output width
  );
  port (
    addr  : in  unsigned(3 downto 0);      -- 4 bits covers 0..15
    angle : out signed(OUT_W-1 downto 0)   -- angle as signed integer
  );
end entity;

architecture rtl of angle_lut is
begin
  process(addr)
  begin
    -- default (covers 12..15 too)
    angle <= (others => '0');

    case to_integer(addr) is --each angle is multiplied by 2^10
      when 0  => angle <= to_signed(   46080, OUT_W);
      when 1  => angle <= to_signed(  27202, OUT_W);
      when 2  => angle <= to_signed(  14373, OUT_W);
      when 3  => angle <= to_signed(  7296, OUT_W);
      when 4  => angle <= to_signed(  3662, OUT_W);
      when 5  => angle <= to_signed(  1832, OUT_W);
      when 6  => angle <= to_signed(  916, OUT_W);
      when 7  => angle <= to_signed( 458, OUT_W);
      when 8  => angle <= to_signed( 229, OUT_W);
      when 9  => angle <= to_signed( 114, OUT_W);
      when 10 => angle <= to_signed( 57, OUT_W);
      when 11 => angle <= to_signed( 28, OUT_W);
      when others => null;
    end case;
  end process;
end architecture;
