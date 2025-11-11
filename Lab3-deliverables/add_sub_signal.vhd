library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity add_sub is
  port (
    in1, in2 : in  std_logic_vector(3 downto 0);
    answer   : out std_logic_vector(3 downto 0);
    overflow : out std_logic
  );
end add_sub;

architecture rtl of add_sub is
begin

  comb : process(in1, in2)
    variable signM, signK, signRes : std_logic;
    variable magM, magK, magRes    : unsigned(2 downto 0);
    variable tmp4                  : unsigned(3 downto 0);
  begin
    -- decode
    signM := in1(3);               magM := unsigned(in1(2 downto 0));
    signK := in2(3);               magK := unsigned(in2(2 downto 0));

    -- defaults
    overflow <= '0';
    signRes  := '0';
    magRes   := (others => '0');

    if signM = signK then

      tmp4    := ('0' & magM) + ('0' & magK);
      magRes  := tmp4(2 downto 0);
      signRes := signM;
      overflow <= std_logic(tmp4(3));
    else
     
      if magM > magK then
        magRes  := magM - magK;
        signRes := signM;
      elsif magK > magM then
        magRes  := magK - magM;
        signRes := signK;
      else
        magRes  := (others => '0');
        signRes := '0'; 
      end if;
      overflow <= '0';
    end if;

    answer <= signRes & std_logic_vector(magRes);
  end process;
end rtl;
