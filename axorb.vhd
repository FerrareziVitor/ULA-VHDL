 
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity axorb is
    port (
        i_A : in  std_logic_vector(7 downto 0);
        i_B : in  std_logic_vector(7 downto 0);
        o_S : out std_logic_vector(7 downto 0) 
    );
end axorb;
architecture arq of axorb is
begin
    o_S <= i_A xor i_B;
end arq;