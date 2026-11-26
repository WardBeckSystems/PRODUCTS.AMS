LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY clkdiv_98M304_to_12M288 IS
		PORT(
		clk				: IN	STD_LOGIC;
		reset_n			: IN	STD_LOGIC;
		
		clk_div8			: OUT STD_LOGIC);
	
END clkdiv_98M304_to_12M288;

ARCHITECTURE a OF clkdiv_98M304_to_12M288 IS
	SIGNAL counter : STD_LOGIC_VECTOR(7 DOWNTO 0);

BEGIN
	process (clk,reset_n)
	BEGIN
	
	IF rising_edge(clk) THEN
		if reset_n='0' then
			counter<="00000000";
		else
			counter<=counter+1;
			if counter(2)='1' then
				clk_div8<='1';
			else
				clk_div8<='0';
			end if;
		end if;
	
	end if;
	end process;
	
END a;
