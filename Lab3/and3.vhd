library IEEE;
use IEEE.std_logic_1164.all;

entity and3 is
  port (
    a, b, c : in  std_logic;
    d       : out std_logic
  );
end and3;

-- simple concurrent style (no process)
architecture simple of and3 is
begin
  d <= a and b and c;
end simple;

