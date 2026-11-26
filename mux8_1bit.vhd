 
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all; 

entity mux8_1bit is
port ( i_sel : in std_logic_vector(2 downto 0);
	   i_soma: in std_logic_vector(7 downto 0);
       i_sub : in std_logic_vector(7 downto 0);
       i_inc : in std_logic_vector(7 downto 0);
       i_a : in std_logic_vector(7 downto 0);
       i_and : in std_logic_vector(7 downto 0);
       i_or : in std_logic_vector(7 downto 0); 
       i_xor : in std_logic_vector(7 downto 0);
       i_not : in std_logic_vector(7 downto 0);
       o_S: out std_logic_vector(7 downto 0));     
end mux8_1bit;

architecture arch_1 of mux8_1bit is
begin
  process(i_sel, i_soma, i_sub, i_inc, i_a, i_and, i_or, i_xor, i_not)
  begin
	case i_sel is 
    	when "000"  => o_S <= i_soma;
    	when "001"	=> o_S <= i_sub;
    	when "010"	=> o_S <= i_inc;
    	when "011"	=> o_S <= i_a;
    	when "100"	=> o_S <= i_and;
    	when "101"	=> o_S <= i_or;
    	when "110"	=> o_S <= i_xor;
    	when "111"	=> o_S <= i_not;
    	when others => o_S <= (others =>'0');
    end case;
   end process;
end arch_1;

