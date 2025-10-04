library IEEE;
use IEEE.std_logic_1164.all;

entity sum_of_minterms is
  port( A,B,C : in  std_logic;
        output: out std_logic);
end sum_of_minterms;

architecture structural of sum_of_minterms is
  component and_comp
    port( a,b,c : in  std_logic;
          y     : out std_logic);
  end component;

  component or_comp
    port( a,b,c : in  std_logic;
          y     : out std_logic);
  end component;

  signal and1_out, and2_out, and3_out : std_logic;
  signal A_not,  B_not : std_logic;

  -- use entity …(true_outputs) exactly like your screenshot
  for ag1, ag2, ag3: and_comp use entity work.and_comp(true_outputs);
  for og1: or_comp            use entity work.or_comp(true_outputs);
begin
  -- Concurrent signal assignment for negated input
  A_not <= not A;
  B_not <= not B;

  -- Instantiate 3-input AND gates
  ag1: and_comp port map (a => A_not, b => B_not, c => C, y => and1_out);
  ag2: and_comp port map (a => A_not, b => B,     c => C, y => and2_out);
  ag3: and_comp port map (a => A,     b => B,     c => C, y => and3_out);

  -- Instantiate 3-input OR gate
  og1: or_comp  port map (a => and1_out, b => and2_out, c => and3_out, y => output);
end structural;
