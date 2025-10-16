library IEEE;
use IEEE.std_logic_1164.all;

entity and3 is
  port (
    a, b, c : in  std_logic;
    d       : out std_logic
  );
end and3;

architecture good of and3 is
  signal keith : std_logic;
begin
  -- GOOD: includes keith in the sensitivity list
  and_process : process(a, b, c, keith)
  begin
    keith <= a and b;
    d <= keith and c;
  end process;
end good;

