library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity CLK_generator is
    Port (
        origin_CLK : in  STD_LOGIC;  -- 50 MHz input clock
        clk        : out STD_LOGIC   -- 1 Hz output clock
    );
end CLK_generator;

architecture Behavioral of CLK_generator is
    -- 100-bit counter
    signal counter : unsigned(99 downto 0) := (others => '0');
    signal clk_reg : STD_LOGIC := '0';
begin

    process(origin_CLK)
    begin
        if rising_edge(origin_CLK) then
            counter <= counter + 1;

            if counter = to_unsigned(99_999_999, counter'length) then
                counter <= (others => '0');
                clk_reg <= not clk_reg;
            end if;
        end if;
    end process;

    clk <= clk_reg;

end Behavioral;
