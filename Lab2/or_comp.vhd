library IEEE;
use IEEE.std_logic_1164.all;

entity or_comp is
  port( a,b,c : in  std_logic;
        y     : out std_logic);
end or_comp;

architecture true_outputs of or_comp is
begin
  y <= (a or b or c);
end true_outputs;
