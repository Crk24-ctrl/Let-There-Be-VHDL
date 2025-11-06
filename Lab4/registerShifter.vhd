library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.std_logic_unsigned.all;

entity registerShifter is
    port(
        reset : in std_logic;
        clk : in std_logic;
        sel : in std_logic_vector(1 downto 0);
        din : in std_logic_vector(3 downto 0);
        max_out : out std_logic_vector(3 downto 0);
        min_out : out std_logic_vector(3 downto 0);
        reg_out : out std_logic_vector(3 downto 0)
    );
end registerShifter;

architecture behavioral of registerShifter is
    type reg_array is array (3 downto 0) of std_logic_vector(3 downto 0);
    signal shift_reg : reg_array := (others => "1000");

    signal max_reg, min_reg : std_logic_vector(3 downto 0) := "0000";

begin

    --first process (shifting and reset)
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
    --second process (max and min)
    process(clk, reset)
    begin
        if reset = '1' then
            max_reg <= "0000";
            min_reg <= "1111";
        elsif rising_edge(clk) then
            --case1
            if din > max_reg then
                max_reg <= din;
            end if;
            --case2
            if din < max_reg then
                min_reg <= din;
            end if;
        end if;
    end process;

    --linking the ports
    max_out <= max_reg;
    min_out <= min_reg;

    process(shift_reg, sel)
    begin
        case sel is
            when "00" => reg_out <= shift_reg(0);
            when "01" => reg_out <= shift_reg(1);
            when "10" => reg_out <= shift_reg(2);
            when "11" => reg_out <= shift_reg(3);
            when others => reg_out <= (others => '0');
        end case;
    end process;

end behavioral;
