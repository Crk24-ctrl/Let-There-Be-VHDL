library IEEE;
use IEEE.std_logic_1164.all;

entity and3 is
  port (
    a, b, c : in  std_logic;
    d       : out std_logic
  );
end and3;

architecture bad of and3 is
  signal keith : std_logic;
begin
  -- BAD on purpose: keith is read but NOT in the sensitivity list
  and_process : process(a, b, c)  -- keith missing here
  begin
    keith <= a and b;
    d <= keith and c;
  end process;
end bad;

