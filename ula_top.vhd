library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity ula_top is
    port (
       	i_A   : in  std_logic_vector(7 downto 0); 
        i_B   : in  std_logic_vector(7 downto 0); 
        i_sel : in  std_logic_vector(2 downto 0); 
        i_clk : in  std_logic;                    
        i_clr : in  std_logic; 
        i_enable : in std_logic;
        o_S   : out std_logic_vector(7 downto 0));  
        
end ula_top;

architecture behavior of ula_top is
	
   component soma is 
   --A+B
        port (
            i_A : in  std_logic_vector(7 downto 0);
            i_B : in  std_logic_vector(7 downto 0);
            o_S : out std_logic_vector(7 downto 0)
        );
    end component;
    
    component subtracao is
    --A-B
        port (
            i_A : in  std_logic_vector(7 downto 0);
            i_B : in  std_logic_vector(7 downto 0);
            o_S : out std_logic_vector(7 downto 0)
        );
    end component;
    
    component axorb is
    --A XOR B
        port (
        
            i_A : in  std_logic_vector(7 downto 0);
            i_B : in  std_logic_vector(7 downto 0);
            o_S : out std_logic_vector(7 downto 0)
        );
    end component;
    
    component aorb is
    --A OR B
        port (
            i_A : in  std_logic_vector(7 downto 0);
            i_B : in  std_logic_vector(7 downto 0);
            o_S : out std_logic_vector(7 downto 0)
        );
    end component;
    
    component notA is
    --NOT A
        port (
            i_A : in  std_logic_vector(7 downto 0);
            o_S : out std_logic_vector(7 downto 0)
        );
    end component;
    
    component a1 is
    --A + 1
        port (
            i_A : in  std_logic_vector(7 downto 0);
            i_B : in  std_logic_vector(7 downto 0);
            o_S : out std_logic_vector(7 downto 0)
        );
    end component;
    
    component aonly is
    --SOMENTE A 
        port (
            i_A : in  std_logic_vector(7 downto 0);
            o_S : out std_logic_vector(7 downto 0)
        );
    end component;
    
    component aeb is
   	-- A AND B
        port (
            i_A : in  std_logic_vector(7 downto 0);
            i_B : in  std_logic_vector(7 downto 0);
            o_S : out std_logic_vector(7 downto 0)
        );
    end component;
    
    component mux8_1bit is
        port (
            i_sel : in std_logic_vector(2 downto 0);
	   		i_soma: in std_logic_vector(7 downto 0);
       		i_sub : in std_logic_vector(7 downto 0);
            i_inc : in std_logic_vector(7 downto 0);
            i_a : in std_logic_vector(7 downto 0);
       		i_and : in std_logic_vector(7 downto 0);
       		i_or : in std_logic_vector(7 downto 0); 
       		i_xor : in std_logic_vector(7 downto 0);
       		i_not : in std_logic_vector(7 downto 0);
       		o_S: out std_logic_vector(7 downto 0)); 
  
    end component;
    --FLIP-FLOP D
     component ffd is
        port (
    		i_CLK : in  std_logic;
        	i_CLR : in  std_logic;
            i_enable : in std_logic;
        	i_MUXS   : in  std_logic_vector(7 downto 0);
       		o_ffdS   : out std_logic_vector(7 downto 0));
            
     
    end component;
    --CONEXAO A ULA
    signal s_soma    : std_logic_vector(7 downto 0);
    signal s_sub     : std_logic_vector(7 downto 0);
    signal s_inc     : std_logic_vector(7 downto 0);
    signal s_a       : std_logic_vector(7 downto 0);
    signal s_and     : std_logic_vector(7 downto 0);
    signal s_or      : std_logic_vector(7 downto 0);
    signal s_xor     : std_logic_vector(7 downto 0);
    signal s_not     : std_logic_vector(7 downto 0);
    signal s_mux_out : std_logic_vector(7 downto 0);

begin
	--MAPEAMENTO DAS PORTAS 
    inst_soma : soma
        port map (i_A => i_A,
        	 	  i_B => i_B,
        		  o_S => s_soma);

    inst_sub : subtracao
        port map (i_A => i_A,
        	 	  i_B => i_B,
        		  o_S => s_sub);

    inst_inc : a1
        port map (i_A => i_A,
        		  i_B => i_B,
        		  o_S => s_inc);

    inst_aonly : aonly
         port map (i_A => i_A,
        		  o_S => s_A);

    inst_and : aeb
         port map (i_A => i_A,
        	 	  i_B => i_B,
        		  o_S => s_and);

    inst_or : aorb
        port map (i_A => i_A,
        	 	  i_B => i_B,
        		  o_S => s_or);

    inst_xor : axorb
       port map (i_A => i_A,
        	 	  i_B => i_B,
        		  o_S => s_xor);

    inst_not : notA
        port map (i_A => i_A,
        		  o_S => s_not);

    inst_mux : mux8_1bit
        port map (
            i_sel  => i_sel,
            i_soma => s_soma,
            i_sub  => s_sub,
            i_inc  => s_inc,
            i_a    => s_a,
            i_and  => s_and,
            i_or   => s_or,
            i_xor  => s_xor,
            i_not  => s_not,
            o_S    => s_mux_out
        );
        
    inst_reg : ffd
        port map (
            i_CLK  => i_clk,
            i_CLR  => i_clr,
            i_MUXS => s_mux_out,
            o_ffdS => o_S,
            i_enable => i_enable
        );
end behavior;
