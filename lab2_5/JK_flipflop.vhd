library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity JK_flipflop is
    Port (
        clk   : in  STD_LOGIC;
        rst_n : in  STD_LOGIC;
        j     : in  STD_LOGIC;
        k     : in  STD_LOGIC;
        q     : out STD_LOGIC
    );
end JK_flipflop;

architecture Behavioral of JK_flipflop is
    signal q_reg : STD_LOGIC := '0';
begin
    process(clk, rst_n)
    begin
        if rst_n = '0' then
            q_reg <= '0';
        elsif rising_edge(clk) then
            if (j = '0' and k = '0') then
                q_reg <= q_reg;       -- No change
            elsif (j = '0' and k = '1') then
                q_reg <= '0';         -- Reset
            elsif (j = '1' and k = '0') then
                q_reg <= '1';         -- Set
            elsif (j = '1' and k = '1') then
                q_reg <= not q_reg;   -- Toggle
            end if;
        end if;
    end process;

    q <= q_reg;
end Behavioral;
