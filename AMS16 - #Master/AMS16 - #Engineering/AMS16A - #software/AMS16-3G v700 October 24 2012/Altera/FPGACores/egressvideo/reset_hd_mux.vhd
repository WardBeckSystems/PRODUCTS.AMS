LIBRARY ieee;
USE ieee.std_logic_1164.ALL;


ENTITY reset_hd_mux IS
		PORT(
		
		reset					: in	STD_LOGIC;
		pclk					: in	STD_LOGIC;
		lrclk					: in	STD_LOGIC;
		
		
		reset_out				: out	STD_LOGIC);
		
END reset_hd_mux;

ARCHITECTURE a OF reset_hd_mux IS
	
	
BEGIN
process(pclk)
begin
	if reset='0' then
		reset_out<='0';
	elsif lrclk='0' then
 		if rising_edge(pclk) then
		reset_out<=reset;
		end if;

	end if;

end process;
END a;	