-- Master Slave Bench 

library IEEE;
use IEEE.Std_logic_1164.all;
use IEEE.Numeric_std.all;

entity master_slave_tb is
end entity master_slave_tb;

architecture Bench of master_slave_tb is

  signal Address :Std_logic_vector(9 downto 0);
  signal Rdata, Wdata :Std_logic_vector(7 downto 0);
  signal W_R : Std_logic;
  signal clock : Std_logic;
  signal StopClock : boolean := FALSE;
  signal Ack, Req : Std_logic;

begin

  UUT: entity work.master_slave(RTL)
  port map (
    clock   => clock,
    req => Req,
    w_r      => W_R,
    address => Address,
    rdata  => Rdata,
    wdata => Wdata,
    ack => ACK
  );

  ClockGen: process is
  begin
    while not StopClock loop
      clock <= '0';
      wait for 5 ns;
      clock <= '1';
      wait for 5 ns;
    end loop;
    wait;
  end process ClockGen;

  Stim: process is

  begin

    wait until falling_edge(clock);             -- cycle 1
    req <='0';
    rdata <=    "00000000";                     -- donÃ©e vide
    address <= "0000000000";                    -- 0x01
    w_r <= '0';

    wait until rising_edge(clock); -- cycle 2
    req <='1';
    w_r <= '1';
    wdata <= "00000100";
    address <= "0000000001";  
    wait for 2 ns;
    ack <='1';                    

    wait until rising_edge(clock); -- cycle 3
    req <='0';
    rdata <=    "00000000";                    
    address <= "0000000000";                  

    wait until rising_edge(clock); -- cycle 4
    w_r <= '0';
    req <='1';
    rdata <=    "00000100";
    address <= "0000000001";
    wait for 2 ns;
    ack <='1';

    wait until falling_edge(clock); -- cycle 5
    address <= "0000000001";                  

    wait until falling_edge(clock); -- cycle 6
    address <= "0000000010";                  

    wait until falling_edge(clock); -- cycle 7
    wait until falling_edge(clock); -- cycle 8

    StopClock <= true;
    wait;
  end process;

end architecture Bench;

