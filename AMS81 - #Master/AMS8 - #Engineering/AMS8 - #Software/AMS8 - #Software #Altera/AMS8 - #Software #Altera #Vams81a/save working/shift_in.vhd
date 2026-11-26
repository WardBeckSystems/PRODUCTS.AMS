LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY shift_in IS
		PORT(
		data_in				: IN	STD_LOGIC;
		clock				: in	STD_LOGIC;
		strobe				: in	STD_LOGIC;
		q					: out	STD_LOGIC_VECTOR(31 DOWNTO 0);
		serial_out			: out	STD_LOGIC);
END shift_in;

ARCHITECTURE a OF shift_in IS
	SIGNAL counter : STD_LOGIC_VECTOR(3 DOWNTO 0);
	SIGNAL data : STD_LOGIC_VECTOR(31 DOWNTO 0);
begin
process (clock,strobe)
	BEGIN
	IF strobe='1'  THEN
			counter<="0000";
			q[31 downto 0]<=data(31 downto 0);
						
	elsIF rising_edge(clock)  THEN
		data(30 downto 0)<=data(31 downto 1);
		data (31)<=data_in;		
							
			end if;
	end process;
	serial_out<=data(0);
END a;