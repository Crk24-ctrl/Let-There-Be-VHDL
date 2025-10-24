-- using sig only
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.std_logic_unsigned.all;

entity add_sub is
  port (
    in1, in2 : in  std_logic_vector(3 downto 0);
    answer   : out std_logic_vector(3 downto 0);
    overflow : out std_logic
  );
end add_sub;

architecture signal_version of add_sub is
  signal signM, signK : std_logic;
  signal magM, magK   : std_logic_vector(2 downto 0);
  signal resSign      : std_logic;
  signal resMag       : std_logic_vector(3 downto 0);
  signal bigger, smaller : std_logic_vector(2 downto 0);
  signal temp         : std_logic_vector(3 downto 0);
begin
  process(in1, in2, signM, signK, magM, magK, resSign, resMag)
  begin
    signM <= in1(3);
    signK <= in2(3);
    magM  <= in1(2 downto 0);
    magK  <= in2(2 downto 0);

    overflow <= '0';
    resSign  <= '0';
    resMag   <= "0000";

    if (signM = signK) then
      -- same sign addition
      resMag  <= ('0' & magM) + ('0' & magK);
      resSign <= signM;
      if resMag(3) = '1' then
        overflow <= '1';
      end if;

    else
      if (magM > magK) then
        bigger  <= magM;
        smaller <= magK;
        resSign <= signM;
      elsif (magM < magK) then
        bigger  <= magK;
        smaller <= magM;
        resSign <= not signM;
      else
        bigger  <= "000";
        smaller <= "000";
        resSign <= '0';
      end if;

      temp   <= ('0' & bigger) - ('0' & smaller);
      resMag <= temp;
    end if;

    answer <= resSign & resMag(2 downto 0);
  end process;
end signal_version;
