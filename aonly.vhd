 
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity aonly is
    port (
        i_A : in  std_logic_vector(7 downto 0);
        o_S : out std_logic_vector(7 downto 0) 
    );
end aonly;
architecture arq of aonly is
begin
    o_S <= i_A;
end arq;