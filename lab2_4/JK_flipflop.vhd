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
    -- Asynchronous reset, edge-triggered JK behavior
    process(clk, rst_n)
        variable jk : STD_LOGIC_VECTOR(1 downto 0);
    begin
        if rst_n = '0' then
            q_reg <= '0';
        elsif rising_edge(clk) then
            jk := j & k;
            case jk is
                when "00" => q_reg <= q_reg;        -- no change
                when "01" => q_reg <= '0';          -- reset
                when "10" => q_reg <= '1';          -- set
                when "11" => q_reg <= not q_reg;    -- toggle
                when others => q_reg <= q_reg;
            end case;
        end if;
    end process;

    q <= q_reg;
end Behavioral;
