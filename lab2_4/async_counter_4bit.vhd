library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity async_counter_4bit is
    Port (
        j     : in  STD_LOGIC;
        k     : in  STD_LOGIC;
        s     : in  STD_LOGIC;
        clk   : in  STD_LOGIC;
        rst_n : in  STD_LOGIC;
        q     : out STD_LOGIC_VECTOR(3 downto 0)
    );
end async_counter_4bit;

architecture Structural of async_counter_4bit is
    signal q0, q1, q2, q3 : STD_LOGIC := '0';
    signal clk1_in, clk2_in, clk3_in : STD_LOGIC;
begin
    -- choose ripple clock polarity for stages 1..3 based on s:
    -- if s = '1' use normal ripple (up counter): clkN = q(N-1)
    -- if s = '0' use inverted ripple (down counter): clkN = not q(N-1)
    clk1_in <= q0 when s = '1' else not q0;
    clk2_in <= q1 when s = '1' else not q1;
    clk3_in <= q2 when s = '1' else not q2;

    -- LSB flip-flop: controlled by j/k and clocked by 'clk'
    jk0: entity work.JK_flipflop
        port map (
            clk   => clk,
            rst_n => rst_n,
            j     => j,
            k     => k,
            q     => q0
        );

    -- ripple: next stage clocks from previous stage output (asynchronous ripple)
    jk1: entity work.JK_flipflop
        port map (
            clk   => clk1_in,
            rst_n => rst_n,
            j     => j,
            k     => k,
            q     => q1
        );

    jk2: entity work.JK_flipflop
        port map (
            clk   => clk2_in,
            rst_n => rst_n,
            j     => j,
            k     => k,
            q     => q2
        );

    jk3: entity work.JK_flipflop
        port map (
            clk   => clk3_in,
            rst_n => rst_n,
            j     => j,
            k     => k,
            q     => q3
        );

    -- Concatenate MSB..LSB to form vector q(3 downto 0)
    q <= q3 & q2 & q1 & q0;
end Structural;
