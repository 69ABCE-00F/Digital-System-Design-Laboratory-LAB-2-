library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- JK_flipflop
entity JK_flipflop is
    Port (
        clk   : in  STD_LOGIC;
        rst_n : in  STD_LOGIC;
        j     : in  STD_LOGIC;
        k     : in  STD_LOGIC;
        q     : out STD_LOGIC;
        q_bar : out STD_LOGIC
    );
end JK_flipflop;

architecture Behavioral of JK_flipflop is
    signal q_reg : STD_LOGIC := '0';
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if rst_n = '0' then
                q_reg <= '0';
            else
                -- case({j,k}) equivalent
                if    (j = '0' and k = '0') then
                    q_reg <= q_reg;       -- No change
                elsif (j = '0' and k = '1') then
                    q_reg <= '0';         -- reset
                elsif (j = '1' and k = '0') then
                    q_reg <= '1';         -- set
                else
                    q_reg <= not q_reg;   -- toggle (j='1', k='1')
                end if;
            end if;
        end if;
    end process;

    q     <= q_reg;
    q_bar <= not q_reg;
end Behavioral;


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- CLK_generator
entity CLK_generator is
    Port (
        origin_CLK : in  STD_LOGIC;  -- 50 MHz input clock
        clk        : out STD_LOGIC   -- 1 Hz output clock
    );
end CLK_generator;

architecture Behavioral of CLK_generator is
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


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- lab2_3 (top level)
entity lab2_3 is
    Port (
        SW        : in  STD_LOGIC_VECTOR(17 downto 0);
        CLOCK_50  : in  STD_LOGIC;
        LEDG      : out STD_LOGIC_VECTOR(8 downto 0);
        LEDR      : out STD_LOGIC_VECTOR(17 downto 0)
    );
end lab2_3;

architecture Behavioral of lab2_3 is
    signal rst_n : STD_LOGIC;
    signal clk   : STD_LOGIC;
    signal q     : STD_LOGIC;
    signal q_bar : STD_LOGIC;
begin
    -- Mirror switches to red LEDs
    LEDR <= SW;

    -- Map switches to signals
    rst_n <= SW(0);

    -- Instantiate clock generator
    U_CLK_GEN : entity work.CLK_generator
        port map (
            origin_CLK => CLOCK_50,
            clk        => clk
        );

    -- Drive LEDG bits
    LEDG(8) <= clk;
    LEDG(0) <= q;
    LEDG(1) <= q_bar;
    LEDG(7 downto 2) <= (others => '0');

    -- Instantiate JK flip-flop
    DUT : entity work.JK_flipflop
        port map (
            clk   => clk,
            rst_n => rst_n,
            j     => SW(1),
            k     => SW(2),
            q     => q,
            q_bar => q_bar
        );
end Behavioral;
