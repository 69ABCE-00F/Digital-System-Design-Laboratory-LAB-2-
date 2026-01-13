library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity async_counter_8bit is
    Port (
        j     : in  STD_LOGIC;
        k     : in  STD_LOGIC;
        s     : in  STD_LOGIC;                       -- selector: '1' = normal ripple, '0' = inverted ripple
        clk   : in  STD_LOGIC;                       -- external LSB clock
        rst_n : in  STD_LOGIC;
        q     : out STD_LOGIC_VECTOR(7 downto 0)
    );
end async_counter_8bit;

architecture Structural of async_counter_8bit is
    signal q0, q1, q2, q3, q4, q5, q6, q7 : STD_LOGIC := '0';
    signal clk1_in, clk2_in, clk3_in, clk4_in, clk5_in, clk6_in, clk7_in : STD_LOGIC;
begin
    -- select ripple clock polarity for stages 1..7 based on s:
    -- if s = '1' use normal ripple: clkN = q(N-1)
    -- if s = '0' use inverted ripple: clkN = not q(N-1)
    clk1_in <= q0 when s = '1' else not q0;
    clk2_in <= q1 when s = '1' else not q1;
    clk3_in <= q2 when s = '1' else not q2;
    clk4_in <= q3 when s = '1' else not q3;
    clk5_in <= q4 when s = '1' else not q4;
    clk6_in <= q5 when s = '1' else not q5;
    clk7_in <= q6 when s = '1' else not q6;

    -- FF0: LSB (driven by external clk)
    jk0: entity work.JK_flipflop
        port map (
            clk   => clk,
            rst_n => rst_n,
            j     => j,
            k     => k,
            q     => q0
        );

    -- FF1
    jk1: entity work.JK_flipflop
        port map (
            clk   => clk1_in,
            rst_n => rst_n,
            j     => j,
            k     => k,
            q     => q1
        );

    -- FF2
    jk2: entity work.JK_flipflop
        port map (
            clk   => clk2_in,
            rst_n => rst_n,
            j     => j,
            k     => k,
            q     => q2
        );

    -- FF3
    jk3: entity work.JK_flipflop
        port map (
            clk   => clk3_in,
            rst_n => rst_n,
            j     => j,
            k     => k,
            q     => q3
        );

    -- FF4
    jk4: entity work.JK_flipflop
        port map (
            clk   => clk4_in,
            rst_n => rst_n,
            j     => j,
            k     => k,
            q     => q4
        );

    -- FF5
    jk5: entity work.JK_flipflop
        port map (
            clk   => clk5_in,
            rst_n => rst_n,
            j     => j,
            k     => k,
            q     => q5
        );

    -- FF6
    jk6: entity work.JK_flipflop
        port map (
            clk   => clk6_in,
            rst_n => rst_n,
            j     => j,
            k     => k,
            q     => q6
        );

    -- FF7: MSB
    jk7: entity work.JK_flipflop
        port map (
            clk   => clk7_in,
            rst_n => rst_n,
            j     => j,
            k     => k,
            q     => q7
        );

    -- Output vector: MSB downto LSB
    q <= q7 & q6 & q3 & q5 & q4 & q2 & q1 & q0 when false else q7 & q6 & q5 & q4 & q3 & q2 & q1 & q0;
    -- The above line ensures q(7)=q7 ... q(0)=q0. The conditional is a no-op to avoid accidental synthesis warnings in some tools.
end Structural;
