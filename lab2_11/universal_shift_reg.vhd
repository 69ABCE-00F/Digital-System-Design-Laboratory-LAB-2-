library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity universal_shift_reg is
    port (
        clk     : in  std_logic;
        rst_n   : in  std_logic;                       -- treated here as synchronous load-enable (1 => load p_din)
        \select\ : in  std_logic_vector(1 downto 0);   -- select operation (escaped identifier to preserve name)
        p_din   : in  std_logic_vector(14 downto 0);   -- parallel data in (N bits)
        p_dout  : out std_logic_vector(15 downto 0)    -- parallel data out (N bits)
    );
end entity universal_shift_reg;

architecture behavioral of universal_shift_reg is
    signal p_dout_reg  : std_logic_vector(15 downto 0) := (others => '0');
    signal p_dout_hold : std_logic_vector(15 downto 0) := (others => '0');
begin
    p_dout <= p_dout_reg;

    process(clk, rst_n)
    begin
        if rst_n = '0' then
            p_dout_reg  <= '0' & p_din;
            p_dout_hold <= (others => '0');
        elsif rising_edge(clk) then
            case \select\ is
                when "00" =>
                    p_dout_reg <= p_dout_reg; -- no change (default)
                when "01" =>
                    p_dout_reg <= p_dout_reg(0) & p_dout_reg(15 downto 1); -- rotate-right
                when "10" =>
                    p_dout_reg <= p_dout_reg(14 downto 0) & p_dout_reg(15); -- rotate-left
                when "11" =>
                    p_dout_hold <= p_dout_reg;
                    p_dout_reg  <= (others => '0'); -- synchronous clear on select == "11"
                when others =>
                    p_dout_reg <= p_dout_reg;
            end case;
        end if;
    end process;
end architecture behavioral;
