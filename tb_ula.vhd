library ieee;
use ieee.std_logic_1164.all;
 
entity tb_ula is
-- empty
end tb_ula; 

architecture arch_1 of tb_ula is

component ULA_top is
port (     i_A   : in  std_logic_vector(7 downto 0); 
        i_B   : in  std_logic_vector(7 downto 0); 
        i_sel : in  std_logic_vector(2 downto 0); 
        i_clk : in  std_logic;                    
        i_clr : in  std_logic; 
        i_enable  : in  std_logic;
        o_S   : out std_logic_vector(7 downto 0)
        );
       
       
end component;
     signal   tb_i_A   :   std_logic_vector(7 downto 0);
     signal   tb_i_B   :   std_logic_vector(7 downto 0);
     signal   tb_i_sel :   std_logic_vector(2 downto 0); 
     signal   tb_i_clk :   std_logic := '0';                    
     signal   tb_i_clr :   std_logic := '0';                    
     signal   tb_o_S   :   std_logic_vector(7 downto 0);
     signal   tb_i_enable : std_logic := '1';

constant c_PERIOD  : time := 5 ns;

begin
  -- Connect DUV
  u_DUV: ULA_top port map(i_A   => tb_i_A,
                          i_B   => tb_i_B,
                          i_sel => tb_i_sel,
                          i_clk => tb_i_clk,               
                          i_clr => tb_i_clr,                    
                          o_S   => tb_o_S,
                          i_enable => tb_i_enable);          
                           
  -- generate system signals
  tb_i_CLK   <= not tb_i_CLK after c_PERIOD;

  p_INPUTS: process
    begin
    tb_i_A <= "00000101";--5   
    tb_i_B <= "00001100";--12  
    tb_i_sel <= "000";
    
       tb_i_clr <= '1';
    wait for 5 ns;
    tb_i_clr <= '0';
    
       tb_i_sel <= "000"; 
    wait for 11 ns;
    assert (tb_o_S = "00010001") report "Erro 000" severity error;
  
    tb_i_sel <= "001";
    wait for 11 ns;
    assert (tb_o_S = "11111001") report "Erro 001 " severity error;
    
    tb_i_sel <= "010";  
    wait for 11 ns;
    assert (tb_o_S = "00000110") report "Erro 010" severity error;
    
    tb_i_sel <= "011";
    wait for 11 ns;
    assert (tb_o_S = "00000101") report "Erro 011" severity error;
    
    tb_i_sel <= "100";
    wait for 11 ns;
    assert (tb_o_S = "00000100") report "Erro 100" severity error;
    
    tb_i_sel <= "101";
    wait for 11 ns;
    assert (tb_o_S = "00001101") report "Erro 101 " severity error;
    
    tb_i_sel <= "110";
    wait for 11 ns;
    assert (tb_o_S = "00001001") report "Erro 110" severity error;
    
    tb_i_sel <= "111"; 
    wait for 11 ns;
    assert (tb_o_S = "11111010") report "Erro 111" severity error;
    
    
    wait;
   end process;
end arch_1;