library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity add_sub is
  port (
    in1      : in  std_logic_vector(3 downto 0);
    in2      : in  std_logic_vector(3 downto 0);
    answer   : out std_logic_vector(3 downto 0);
    overflow : out std_logic
  );
end add_sub;

architecture variable_version of add_sub is
begin
  process(in1, in2)
    variable mag_sum : unsigned(3 downto 0);
    variable mag1, mag2 : unsigned(2 downto 0);
    variable sign1, sign2, sign_res : std_logic;
    variable result_mag : unsigned(2 downto 0);
  begin
    sign1 := in1(3);
    sign2 := in2(3);
    mag1  := unsigned(in1(2 downto 0));
    mag2  := unsigned(in2(2 downto 0));

    if sign1 = sign2 then
      mag_sum := ('0' & mag1) + ('0' & mag2);
      sign_res := sign1;
      overflow <= std_logic(mag_sum(3));
      answer   <= sign_res & std_logic_vector(mag_sum(2 downto 0));
    else
      overflow <= '0';
      if mag1 = mag2 then
        answer <= "0000";
      elsif mag1 > mag2 then
        result_mag := mag1 - mag2;
        answer <= sign1 & std_logic_vector(result_mag);
      else
        result_mag := mag2 - mag1;
        answer <= sign2 & std_logic_vector(result_mag);
      end if;
    end if;
  end process;
end variable_version;
