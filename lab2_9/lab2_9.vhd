library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity lab2_9 is
    port (
        SW       : in  std_logic_vector(17 downto 0);
        CLOCK_50 : in  std_logic;
        LEDG     : out std_logic_vector(8 downto 0);
        LEDR     : out std_logic_vector(17 downto 0)
    );
end entity lab2_9;

architecture rtl of lab2_9 is
    component CLK_generator
        port (
            origin_CLK : in  std_logic;
            clk        : out std_logic
        );
    end component;

    component left_shift_reg
        port (
            clk   : in  std_logic;
            rst_n : in  std_logic;
            d     : in  std_logic_vector(3 downto 0);
            d_out : out std_logic_vector(17 downto 0)
        );
    end component;

    signal t_clk : std_logic;
begin
    clkgen_inst : CLK_generator
        port map (
            origin_CLK => CLOCK_50,
            clk        => t_clk
        );

    shift_inst : left_shift_reg
        port map (
            clk   => t_clk,
            rst_n => SW(0),
            d     => SW(4 downto 1),
            d_out => LEDR
        );

    LEDG(8) <= t_clk;
    LEDG(7 downto 0) <= (others => '0');
end architecture rtl;
