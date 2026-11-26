 
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity subtracao is
    port (
        i_A : in  std_logic_vector(7 downto 0);
        i_B : in  std_logic_vector(7 downto 0);
        o_S : out std_logic_vector(7 downto 0) 
    );
end subtracao;
architecture arq of subtracao is
begin
    o_S <= std_logic_vector(unsigned(i_A) - unsigned(i_B));
end arq;