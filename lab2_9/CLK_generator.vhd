library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- CLK_generator
entity CLK_generator is
    Port (
        origin_CLK : in  STD_LOGIC;  -- 50 MHz input clock
        clk        : out STD_LOGIC   -- ~1 Hz output clock
    );
end CLK_generator;

architecture Behavioral of CLK_generator is
    -- 27 bits are sufficient to represent 99_999_999 (ceil(log2(100_000_000)) = 27)
    signal counter : unsigned(26 downto 0) := (others => '0');
    signal clk_reg : STD_LOGIC := '0';
    constant MAX_COUNT : unsigned(26 downto 0) := to_unsigned(99999999, 27); -- 99_999_999 preserved
begin
    process(origin_CLK)
    begin
        if rising_edge(origin_CLK) then
            if counter = MAX_COUNT then
                counter <= (others => '0');
                clk_reg <= not clk_reg;
            else
                counter <= counter + 1;
            end if;
        end if;
    end process;

    clk <= clk_reg;
end Behavioral;
