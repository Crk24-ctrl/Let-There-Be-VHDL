
-- 4-bit Sign-Magnitude Adder (signals-only, single combinational process)
-- Bit[3] = sign (0 = +, 1 = -), Bits[2..0] = magnitude

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.std_logic_unsigned.all;

entity add_sub is
  port (
    in1      : in  std_logic_vector(3 downto 0);
    in2      : in  std_logic_vector(3 downto 0);
    answer   : out std_logic_vector(3 downto 0);
    overflow : out std_logic
  );
end add_sub;

architecture rtl of add_sub is
  signal mag_sum : std_logic_vector(3 downto 0);
begin
  process(in1, in2)
  begin
    -- default values
    answer   <= (others => '0');
    overflow <= '0';

    if (in1(3) = in2(3)) then
      -- same sign: add magnitudes
      mag_sum <= ('0' & in1(2 downto 0)) + ('0' & in2(2 downto 0));
      answer   <= in1(3) & mag_sum(2 downto 0);
      overflow <= mag_sum(3);

    else
      -- opposite signs
      if (in1(2 downto 0) = in2(2 downto 0)) then
        -- equal magnitudes => +0
        answer   <= "0000";
        overflow <= '0';

      elsif (in1(2 downto 0) > in2(2 downto 0)) then
        -- |in1| > |in2|
        answer   <= in1(3) & (in1(2 downto 0) - in2(2 downto 0));
        overflow <= '0';

      else
        -- |in2| > |in1|
        answer   <= in2(3) & (in2(2 downto 0) - in1(2 downto 0));
        overflow <= '0';
      end if;
    end if;
  end process;
end rtl;
