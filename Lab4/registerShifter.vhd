library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.std_logic_unsigned.all;

entity registers_min_max is
    port (
        din      : in  std_logic_vector(3 downto 0);
        reset    : in  std_logic;
        clk      : in  std_logic;       
        sel      : in  std_logic_vector(1 downto 0);
        max_out  : out std_logic_vector(3 downto 0);
        min_out  : out std_logic_vector(3 downto 0);
        reg_out: out std_logic_vector (3 downto 0)
    );
end registers_min_max;

architecture rtl of registers_min_max is
    type reg_array is array (0 to 3) of std_logic_vector(3 downto 0);
    signal R : reg_array := (others => "1000");
    signal max_val, min_val : std_logic_vector(3 downto 0);
    signal max_reg, min_reg : std_logic_vector(3 downto 0);
begin

    -- SHIFT REGISTER PROCESS
    process(clk, reset)
    begin
        if reset = '1' then
            R <= (others => "1000");
        elsif rising_edge(clk) then
            R(3) <= R(2);
            R(2) <= R(1);
            R(1) <= R(0);
            R(0) <= din;
        end if;
    end process;

    -- MAX/MIN COMBINATIONAL LOGIC
    process(R)
        variable temp_max, temp_min : std_logic_vector(3 downto 0);
    begin
        temp_max := R(0);
        temp_min := R(0);
        for i in 1 to 3 loop
            if R(i) > temp_max then
                temp_max := R(i);
            end if;
            if R(i) < temp_min then
                temp_min := R(i);
            end if;
        end loop;
        max_val <= temp_max;
        min_val <= temp_min;
    end process;

    -- MAX REGISTER PROCESS
    process(clk, reset)
    begin
        if reset = '1' then
            max_reg <= "0000";
        elsif rising_edge(clk) then
            if max_val > max_reg then
                max_reg <= max_val;
            end if;
        end if;
    end process;

    -- MIN REGISTER PROCESS
    process(clk, reset)
    begin
        if reset = '1' then
            min_reg <= "1111";
        elsif rising_edge(clk) then
            if min_val < min_reg then
                min_reg <= min_val;
            end if;
        end if;
    end process;

    -- 4:1 MUX for displaying selected register
    with sel select
        reg_out <= R(0) when "00",
                 R(1) when "01",
                 R(2) when "10",
                 R(3) when others;

    -- OUTPUTS
    max_out <= max_reg;
    min_out <= min_reg;

end rtl;
