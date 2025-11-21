library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity registers_min_max is
    port (
        reset    : in  std_logic;
        clk      : in  std_logic;
        sel      : in  std_logic_vector(1 downto 0);
	din      : in  std_logic_vector(3 downto 0);
        max_out  : out std_logic_vector(3 downto 0);
        min_out  : out std_logic_vector(3 downto 0);
        reg_out  : out std_logic_vector(3 downto 0)
    );
end registers_min_max;

architecture rtl of registers_min_max is

   
    type reg_array is array (3 downto 0) of std_logic_vector(3 downto 0);
    signal shift_reg : reg_array := (others => "1000");  

    
    signal max_reg : unsigned(3 downto 0) := (others => '0');  
    signal min_reg : unsigned(3 downto 0) := (others => '1');

  
begin

    process(clk, reset)
    begin
        if reset = '1' then
            shift_reg <= (others => "1000");
        elsif rising_edge(clk) then
            shift_reg(3) <= shift_reg(2);
            shift_reg(2) <= shift_reg(1);
            shift_reg(1) <= shift_reg(0);
            shift_reg(0) <= din;
        end if;
    end process;


    process(clk, reset)
    begin
        if reset = '1' then
            max_reg <= "0000"; 
            min_reg <= "1111"; 

        elsif rising_edge(clk) then

                if unsigned(din) > max_reg then
                    max_reg <= unsigned(din);
                end if;

                if unsigned(din) < min_reg then
                    min_reg <= unsigned(din);
                end if;
            end if;
        end if;
    end process;

   
    with sel select
        reg_out <= shift_reg(0) when "00",
                   shift_reg(1) when "01",
                   shift_reg(2) when "10",
		   shift_reg(3) when others;

    max_out <= std_logic_vector(max_reg);
    min_out <= std_logic_vector(min_reg);

end rtl;

