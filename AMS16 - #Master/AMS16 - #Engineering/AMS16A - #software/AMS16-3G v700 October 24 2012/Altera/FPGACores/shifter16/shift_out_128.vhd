LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY shift_out_128 IS
		PORT(
		data_out			: out	STD_LOGIC;
		clock				: in	STD_LOGIC;
		strobe				: in	STD_LOGIC;
		data_in					: in	STD_LOGIC_vector(127 DOWNTO 0);
		shift_in			: in	STD_LOGIC);
END shift_out_128;

ARCHITECTURE a OF shift_out_128 IS
	--SIGNAL counter : STD_LOGIC_VECTOR(3 DOWNTO 0);
	SIGNAL data : STD_LOGIC_VECTOR(127 DOWNTO 0);
begin
process (clock,strobe)
	BEGIN
	IF strobe='1'  THEN
			--counter<="0000";
			data<=data_in;
			
			
	elsif rising_edge(clock)  THEN
						
			data(0)<=shift_in;
			data(127 downto 1)<=data(126 downto 0);	
		end if;
	end process;
	data_out<=data(127);
	
END a;