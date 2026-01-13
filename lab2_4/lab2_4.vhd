library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity lab2_4 is
    Port (
        SW       : in  STD_LOGIC_VECTOR(17 downto 0);
        LEDG     : out STD_LOGIC_VECTOR(8 downto 0);
        LEDR     : out STD_LOGIC_VECTOR(17 downto 0);
        CLOCK_50 : in  STD_LOGIC
    );
end lab2_4;

architecture Behavioral of lab2_4 is
    signal t_clk       : STD_LOGIC := '0';
    signal t_rst_n     : STD_LOGIC := '0';
    signal counter_q   : STD_LOGIC_VECTOR(3 downto 0);
begin
    t_rst_n <= SW(0);
    LEDR <= SW;

Component_1: entity work.CLK_generator
        port map (
            origin_CLK => CLOCK_50,
            clk        => t_clk
        );

Component_2: entity work.async_counter_4bit
        port map (
            j     => SW(2),
            k     => SW(1),
            s     => SW(17),
            clk   => t_clk,
            rst_n => t_rst_n,
            q     => counter_q
        );

    -- Drive green LEDs
    LEDG(8) <= t_clk;
    LEDG(3 downto 0) <= counter_q;
end Behavioral;



