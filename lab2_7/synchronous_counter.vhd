library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity synchronous_counter is
    generic (
        SIZE : integer := 0
    );
    Port (
        clk   : in  STD_LOGIC;
        rst_n : in  STD_LOGIC;
        sel   : in  STD_LOGIC;
        cnt   : out STD_LOGIC_VECTOR(SIZE-1 downto 0)
    );
end synchronous_counter;

architecture Behavioral of synchronous_counter is
    signal cnt_reg : unsigned(SIZE-1 downto 0) := (others => '0');
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if rst_n = '0' then
                cnt_reg <= (others => '0');
            else
                if sel = '1' then
                    cnt_reg <= cnt_reg + 1;
                else
                    cnt_reg <= cnt_reg - 1;
                end if;
            end if;
        end if;
    end process;

    cnt <= std_logic_vector(cnt_reg);
end Behavioral;
