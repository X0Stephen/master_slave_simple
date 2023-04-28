-- Master Slave HDL
library IEEE;
use IEEE.STD_LOGIC_1164.all;
use IEEE.Numeric_Std.all;

entity master_slave is
  port (clock   : in std_logic;
        reset_n : in std_logic;
        w_r      : in std_logic;
        req      : in std_logic;
        address : in std_logic_vector(9 downto 0);
        rdata  : out std_logic_vector(7 downto 0);
        wdata : in std_logic_vector(7 downto 0);
        ack : out  std_logic
        );
end entity master_slave;

architecture RTL of master_slave is

  type memo_type is array (0 to 12) of std_logic_vector(7 downto 0); -- 1 GB ram with arrays of 8 bits
  signal memo : memo_type;
 
begin
  memopro : process(clock, reset_n) is 
  begin
    if reset_n = '0' then 
       ack <= '0';
       rdata <= (others => '0');
    
    else
      if rising_edge(clock) then
         if req = '1' then        -- Request
            --ack <= '1';
            if w_r = '1' then      -- Autorisation d'écriture 
              memo(to_integer(unsigned(address))) <= wdata; -- écriture 
              	if wdata = memo(to_integer(unsigned(address)))  then
		 	if req = '0' then
		        ack <= '0';
			end if; 
		else 
		   ack <= '1';
		end if;
            else
              rdata <= memo(to_integer(unsigned(address))) ;   -- lecture
            end if;
          else 
	      ack <= '0';
	  end if;
		---ack <='0';	    
          end if;
      end if;  
    
  end process;

end architecture RTL;
