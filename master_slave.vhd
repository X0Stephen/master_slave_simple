-- Master Slave HDL
library IEEE;
use IEEE.STD_LOGIC_1164.all;
use IEEE.Numeric_Std.all;

entity master_slave is
  port (clock   : in std_logic;
        w_r      : in std_logic;
        req      : in std_logic;
        address : in std_logic_vector(9 downto 0);
        rdata  : in std_logic_vector(7 downto 0);
        wdata : in std_logic_vector(7 downto 0);
        ack : in  std_logic
        );
end entity master_slave;

architecture RTL of master_slave is

   
 
begin

  

end architecture RTL;
