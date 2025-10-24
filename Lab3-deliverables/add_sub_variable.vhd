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

architecture variable_version of add_sub is
begin
  process(in1, in2)
    variable signM, signK : std_logic;
    variable magM, magK   : std_logic_vector(2 downto 0);
    variable resMag       : std_logic_vector(3 downto 0);
    variable resSign      : std_logic;
    variable bigger, smaller : std_logic_vector(2 downto 0);
    variable temp         : std_logic_vector(3 downto 0);
  begin
    -- extract sign and magnitude
    signM := in1(3);
    signK := in2(3);
    magM  := in1(2 downto 0);
    magK  := in2(2 downto 0);

    overflow <= '0';
    resSign := '0';
    resMag  := "0000";

    if (signM = signK) then
      -- same sign: add magnitudes
      resMag  := ('0' & magM) + ('0' & magK);
      resSign := signM;

      -- overflow occurs if carry out of magnitude bits
      if resMag(3) = '1' then
        overflow <= '1';
      end if;

    else
      -- opposite signs: subtract smaller from bigger
      if (magM > magK) then
        bigger  := magM;
        smaller := magK;
        resSign := signM;
      elsif (magM < magK) then
        bigger  := magK;
        smaller := magM;
        resSign := not signM;
      else
        bigger  := "000";
        smaller := "000";
        resSign := '0';  -- +0
      end if;

      temp   := ('0' & bigger) - ('0' & smaller);
      resMag := temp;
    end if;

    answer <= resSign & resMag(2 downto 0);
  end process;
end variable_version;
