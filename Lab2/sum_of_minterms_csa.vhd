library IEEE;
use IEEE.std_logic_1164.all;

entity sum_of_minterms is
  port( a,b,c : in  std_logic;
        output: out std_logic);
end sum_of_minterms;

architecture sum_arch of sum_of_minterms is
  signal p1, p2, p3 : std_logic;
begin
  output <= p1 or p2 or p3;

  p1 <= (not a) and (not b) and c;  
  p2 <= (not a) and b and c;        
  p3 <= a and b and c;            
end sum_arch;
