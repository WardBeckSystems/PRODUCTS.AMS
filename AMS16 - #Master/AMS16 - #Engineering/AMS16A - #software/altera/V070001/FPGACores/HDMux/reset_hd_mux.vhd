LIBRARY ieee;
USE ieee.std_logic_1164.ALL;


ENTITY reset_hd_mux IS
		PORT(
		
		reset					: in	STD_LOGIC;
		pclk					: in	STD_LOGIC;
		lrclk					: in	STD_LOGIC;
		
		reset_out				: out	STD_LOGIC;
		lrclk_out				: out	STD_LOGIC);
		
END reset_hd_mux;

ARCHITECTURE a OF reset_hd_mux IS
	
	SIGNAL delay : STD_LOGIC_VECTOR(3 DOWNTO 0);
BEGIN
process(pclk,lrclk)
begin
	if reset='0' then
		--reset_out<='0';
		delay<="0000";
		--lrclk_out<='0';
	elsif falling_edge(lrclk) then
		delay(0)<='1';
		delay(3 downto 1)<=delay(2 downto 0);
	end if;
		
 	if rising_edge(pclk) then
		reset_out<=reset;
	end if;

	

end process;
lrclk_out<=(delay(3) and lrclk);
END a;	