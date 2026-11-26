LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY shift_out IS
		PORT(
		data_out			: out	STD_LOGIC;
		clock				: in	STD_LOGIC;
		strobe				: in	STD_LOGIC;
		
		p0					: in	STD_LOGIC;
		p1					: in	STD_LOGIC;
		p2					: in	STD_LOGIC;
		p3					: in	STD_LOGIC;
		p4					: in	STD_LOGIC;
		p5					: in	STD_LOGIC;
		p6					: in	STD_LOGIC;
		p7					: in	STD_LOGIC;
		p8					: in	STD_LOGIC;
		p9					: in	STD_LOGIC;
		p10					: in	STD_LOGIC;
		p11					: in	STD_LOGIC;
		p12					: in	STD_LOGIC;
		p13					: in	STD_LOGIC;
		p14					: in	STD_LOGIC;
		p15					: in	STD_LOGIC;
		shift_in			: in	STD_LOGIC);
END shift_out;

ARCHITECTURE a OF shift_out IS
	--SIGNAL counter : STD_LOGIC_VECTOR(3 DOWNTO 0);
	SIGNAL data : STD_LOGIC_VECTOR(15 DOWNTO 0);
begin
process (clock,strobe)
	BEGIN
	IF strobe='1'  THEN
			--counter<="0000";
			data(0)<=p0;
			data(1)<=p1;
			data(2)<=p2;
			data(3)<=p3;
			data(4)<=p4;
			data(5)<=p5;
			data(6)<=p6;
			data(7)<=p7;
			data(8)<=p8;
			data(9)<=p9;
			data(10)<=p10;
			data(11)<=p11;
			data(12)<=p12;
			data(13)<=p13;
			data(14)<=p14;
			data(15)<=p15;
			
	elsif rising_edge(clock)  THEN
						
			data(15)<=shift_in;
			data(14 downto 0)<=data(15 downto 1);	
		end if;
	end process;
	data_out<=data(0);
	
END a;