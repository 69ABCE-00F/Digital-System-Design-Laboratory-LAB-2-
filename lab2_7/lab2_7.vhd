library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity lab2_7 is
    generic (
        SIZE : integer := 6  -- make counter width an input generic
    );
    Port (
        SW       : in  STD_LOGIC_VECTOR(17 downto 0);
        CLOCK_50 : in  STD_LOGIC;
        LEDG     : out STD_LOGIC_VECTOR(8 downto 0);
        LEDR     : out STD_LOGIC_VECTOR(17 downto 0)
    );
end lab2_7;

architecture Behavioral of lab2_7 is
    signal rst_n : STD_LOGIC;
    signal s     : STD_LOGIC;
    signal clk   : STD_LOGIC;
    signal cnt   : STD_LOGIC_VECTOR(SIZE-1 downto 0) := (others => '0');

    -- helper signals for mapping to 8 green LEDs
    signal cnt_u : unsigned(SIZE-1 downto 0);
    signal cnt8  : STD_LOGIC_VECTOR(7 downto 0);
begin
    -- mirror switches to red LEDs
    LEDR <= SW;

    -- control signals from switches
    rst_n <= SW(0);    -- active-low reset
    s     <= SW(1);    -- direction selector: s='1' -> up, s='0' -> down

    -- clock generator instance
    U_CLKGEN : entity work.CLK_generator
        port map (
            origin_CLK => CLOCK_50,
            clk        => clk
        );

    -- synchronous counter instance, pass SIZE generic
    U_COUNTER : entity work.synchronous_counter
        generic map (
            SIZE => SIZE
        )
        port map (
            clk   => clk,
            rst_n => rst_n,
            sel   => s,
            cnt   => cnt
        );

    -- drive green LEDs: LEDG(8) = slow clock
    LEDG(8) <= clk;

    -- convert counter to unsigned and resize to 8 bits for LED display
    cnt_u <= unsigned(cnt);
    cnt8  <= std_logic_vector(resize(cnt_u, 8));

    LEDG(7 downto 0) <= cnt8;
end Behavioral;
