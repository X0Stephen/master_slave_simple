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
  signal reset_n : std_logic; 
  signal clock : Std_logic;
  signal StopClock : boolean := FALSE;
  signal Ack, Req : Std_logic;

begin

  UUT: entity work.master_slave(RTL)
  port map (
    clock   => clock,
    reset_n => reset_n,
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

  
  -----------------   Stimulus -----------------------
  Stim: process is
  begin
  ---------------- Initialisation --------------------
  
  req <= '0';
  reset_n <= '0';              -- Reset_n : active on low 
  address <= "0000000000";
  wdata <= "00000000";
  w_r <= '0'; -- change
  

  wait for 50 ns;
  reset_n <='1';             -- Reset_n : deactivated
  wait for 50 ns;
  
  --------------- Writing sequence -----------------

  wait until rising_edge (clock); 
  req <= '1';
  w_r <= '1';     --  w_r on high means writing mode 
  address <= "0000000010";
  wdata <= "00000001";

  wait until Ack <= '1';
  wait until rising_edge (clock);
  req <= '0'; 
  w_r <= '0';
  address <= "0000000010"; -- 10 au lieu de 00
  
  wait for 10 ns;
  --------------- Reading sequence -------------------
  wait until rising_edge(clock);
  req <= '1';
  w_r <= '0';
  address <= "0000000010";
  
  
  wait until Ack <= '1';
  wait until rising_edge (clock);
  req <= '0';
  w_r <= '0';
  address <= "0000000010"; 

  wait for 50 ns;
  StopClock <= true;
  wait;
  end process;

end architecture Bench;

