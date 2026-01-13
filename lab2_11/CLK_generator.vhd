library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity CLK_generator is
    port (
        origin_CLK : in  std_logic;  -- 50 MHz input clock
        clk        : out std_logic   -- ~1 Hz output clock
    );
end entity CLK_generator;

architecture gen of CLK_generator is
    signal counter  : unsigned(99 downto 0) := (others => '0');
    constant MAX_COUNT : unsigned(99 downto 0) := to_unsigned(99_999_999, 100);
    signal clk_reg  : std_logic := '0';
begin
    clk <= clk_reg;

    process(origin_CLK)
    begin
        if rising_edge(origin_CLK) then
            counter <= counter + to_unsigned(1, 100);
            if counter = MAX_COUNT then
                counter <= (others => '0');
                clk_reg <= not clk_reg;
            end if;
        end if;
    end process;
end architecture gen;
