library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity left_shift_reg is
    port (
        clk   : in  std_logic;
        rst_n : in  std_logic;               -- active-low control (sampled)
        d     : in  std_logic_vector(3 downto 0);
        d_out : out std_logic_vector(17 downto 0)
    );
end entity left_shift_reg;

architecture structural of left_shift_reg is
    signal q         : std_logic_vector(17 downto 0);
    signal load_val  : std_logic_vector(17 downto 0);
    signal shift_in  : std_logic_vector(17 downto 0);
    signal dff_d_in  : std_logic_vector(17 downto 0);
begin
    -- prepare load values: bits 0..3 <= d(0..3), bits 4..17 <= '0'
    load_val(3 downto 0)  <= d;
    load_val(17 downto 4) <= (others => '0');

    -- compute shift inputs for rotate-left
    shift_in(0)  <= q(17);
    shift_in(17 downto 1) <= q(16 downto 0);

    -- synchronous mux: when rst_n = '0' select load_val, else shift_in
    dff_d_in <= shift_in when rst_n = '1' else load_val;

    -- instantiate 18 DFFs (index 0 is LSB). dff_sync is in its own file.
    dff0  : entity work.dff_sync port map (clk => clk, d => dff_d_in(0),  q => q(0));
    dff1  : entity work.dff_sync port map (clk => clk, d => dff_d_in(1),  q => q(1));
    dff2  : entity work.dff_sync port map (clk => clk, d => dff_d_in(2),  q => q(2));
    dff3  : entity work.dff_sync port map (clk => clk, d => dff_d_in(3),  q => q(3));
    dff4  : entity work.dff_sync port map (clk => clk, d => dff_d_in(4),  q => q(4));
    dff5  : entity work.dff_sync port map (clk => clk, d => dff_d_in(5),  q => q(5));
    dff6  : entity work.dff_sync port map (clk => clk, d => dff_d_in(6),  q => q(6));
    dff7  : entity work.dff_sync port map (clk => clk, d => dff_d_in(7),  q => q(7));
    dff8  : entity work.dff_sync port map (clk => clk, d => dff_d_in(8),  q => q(8));
    dff9  : entity work.dff_sync port map (clk => clk, d => dff_d_in(9),  q => q(9));
    dff10 : entity work.dff_sync port map (clk => clk, d => dff_d_in(10), q => q(10));
    dff11 : entity work.dff_sync port map (clk => clk, d => dff_d_in(11), q => q(11));
    dff12 : entity work.dff_sync port map (clk => clk, d => dff_d_in(12), q => q(12));
    dff13 : entity work.dff_sync port map (clk => clk, d => dff_d_in(13), q => q(13));
    dff14 : entity work.dff_sync port map (clk => clk, d => dff_d_in(14), q => q(14));
    dff15 : entity work.dff_sync port map (clk => clk, d => dff_d_in(15), q => q(15));
    dff16 : entity work.dff_sync port map (clk => clk, d => dff_d_in(16), q => q(16));
    dff17 : entity work.dff_sync port map (clk => clk, d => dff_d_in(17), q => q(17));

    -- expose output
    d_out <= q;
end architecture structural;
