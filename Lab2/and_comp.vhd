library IEEE;
use IEEE.std_logic_1164.all;

entity and_comp is
  port( a,b,c : in  std_logic;
        y     : out std_logic);
end and_comp;

architecture true_outputs of and_comp is
begin
  y <= (a and b and c);
end true_outputs;
