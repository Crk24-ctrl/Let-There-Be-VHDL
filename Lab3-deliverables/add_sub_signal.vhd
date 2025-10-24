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

architecture signal_arch of add_sub is
  signal signM, signK, signRes : std_logic;
  signal magM, magK, magRes    : unsigned(2 downto 0);
  signal tmp                   : unsigned(3 downto 0);
begin
  comb: process(in1, in2, signM, signK, magM, magK, magRes, signRes, tmp)
  begin
    signM <= in1(3);                  magM <= unsigned(in1(2 downto 0));
    signK <= in2(3);                  magK <= unsigned(in2(2 downto 0));

    if signM = signK then
      tmp      <= ('0' & magM) + ('0' & magK);
      overflow <= std_logic(tmp(3));
      magRes   <= tmp(2 downto 0);
      signRes  <= signM;
    else
      if magM > magK then
        magRes  <= magM - magK;
        signRes <= signM;
      elsif magM < magK then
        magRes  <= magK - magM;
        signRes <= not signM;
      else
        magRes  <= (others => '0');
        signRes <= '0';
      end if;
      overflow <= '0';
    end if;

    answer <= signRes & std_logic_vector(magRes);
  end process;
end signal_arch;
