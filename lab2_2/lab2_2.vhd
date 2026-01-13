library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- D_flipflop
entity D_flipflop is
    Port (
        clk   : in  STD_LOGIC;
        rst_n : in  STD_LOGIC;
        d     : in  STD_LOGIC;
        q     : out STD_LOGIC
    );
end D_flipflop;

architecture Behavioral of D_flipflop is
    signal q_reg : STD_LOGIC := '0';
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if rst_n = '0' then
                q_reg <= '0';
            else
                q_reg <= d;
            end if;
        end if;
    end process;

    q <= q_reg;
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

-- lab2_2 (top level)
entity lab2_2 is
    Port (
        SW        : in  STD_LOGIC_VECTOR(17 downto 0);
        CLOCK_50  : in  STD_LOGIC;
        LEDG      : out STD_LOGIC_VECTOR(8 downto 0);
        LEDR      : out STD_LOGIC_VECTOR(17 downto 0)
    );
end lab2_2;

architecture Behavioral of lab2_2 is
    signal rst_n : STD_LOGIC;
    signal d     : STD_LOGIC;
    signal q     : STD_LOGIC;
    signal clk   : STD_LOGIC;
begin
    -- Mirror switches to red LEDs
    LEDR <= SW;

    -- Map switches to signals
    rst_n <= SW(0);
    d     <= SW(1);

    -- Instantiate clock generator
    U_CLK_GEN : entity work.CLK_generator
        port map (
            origin_CLK => CLOCK_50,
            clk        => clk
        );

    -- Drive LEDG bits (others set to '0' to avoid 'U')
    LEDG(8) <= clk;
    LEDG(0) <= q;
    LEDG(7 downto 1) <= (others => '0');

    -- Instantiate D flip-flop
    dff_inst : entity work.D_flipflop
        port map (
            clk   => clk,
            rst_n => rst_n,
            d     => d,
            q     => q
        );
end Behavioral;
