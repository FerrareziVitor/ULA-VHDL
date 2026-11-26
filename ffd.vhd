library ieee;
use ieee.std_logic_1164.all;
entity ffd is
    port (
        i_CLK : in  std_logic;-- clock
        i_CLR : in  std_logic;-- clear/reset
        i_MUXS   : in  std_logic_vector(7 downto 0); -- data input
        i_enable : in  std_logic; -- data input
        o_ffdS   : out std_logic_vector(7 downto 0) ); --data output 
        
end ffd;

architecture arq of ffd is
begin
    process (i_CLK, i_CLR)
    begin
        if i_CLR = '1' then
            o_ffdS  <= (others => '0');
        elsif rising_edge(i_CLK) then
        if i_enable = '1' then
            o_ffdS <= i_MUXS;
            end if;
        end if;
    end process;
end arq;