library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity lab2_11 is
    port (
        SW       : in  std_logic_vector(17 downto 0);
        CLOCK_50 : in  std_logic;
        LEDG     : out std_logic_vector(8 downto 0);
        LEDR     : out std_logic_vector(17 downto 0)
    );
end entity lab2_11;

architecture rtl of lab2_11 is
    signal t_clk        : std_logic;
    signal shift_p_dout : std_logic_vector(15 downto 0);
begin
    LEDG(7 downto 6) <= SW(17 downto 16);
    LEDG(0) <= not SW(15);
    LEDR(15 downto 0) <= shift_p_dout;
    LEDR(17 downto 16) <= SW(17 downto 16);
    LEDG(8) <= t_clk;
    LEDG(5 downto 1) <= (others => '0');

    CLK_gen_inst : entity work.CLK_generator
        port map (
            origin_CLK => CLOCK_50,
            clk        => t_clk
        );

    USR_inst : entity work.universal_shift_reg
        port map (
            clk    => t_clk,
            rst_n  => SW(15),
            \select\ => SW(17 downto 16),
            p_din  => SW(14 downto 0),
            p_dout => shift_p_dout
        );

end architecture rtl;
