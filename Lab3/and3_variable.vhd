library IEEE;
use IEEE.std_logic_1164.all;

entity and3 is
  port (
    a, b, c : in  std_logic;
    d       : out std_logic
  );
end and3;

architecture good_var of and3 is
begin

  and_process : process(a, b, c)
    variable keith : std_logic;
  begin
    keith := a and b;
    d <= keith and c;
  end process;
end good_var;

