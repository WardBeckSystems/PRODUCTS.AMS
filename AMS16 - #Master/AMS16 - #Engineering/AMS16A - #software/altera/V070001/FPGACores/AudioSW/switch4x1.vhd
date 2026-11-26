LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY switch4x1 IS
		PORT(
		in1			: in	STD_LOGIC;
		in2			: in	STD_LOGIC;
		in3			: in	STD_LOGIC;
		in4			: in	STD_LOGIC;
		
		sel1			: in	STD_LOGIC;
		sel2			: in	STD_LOGIC;
		input_mode  : in  STD_LOGIC;
		out1		: out	STD_LOGIC;
		out2		: out	STD_LOGIC;
		out3		: out	STD_LOGIC;
		out4		: out	STD_LOGIC);
		
		
END switch4x1;

ARCHITECTURE a OF switch4x1 IS

	
BEGIN
	
				
				
	out1<=
	((((not sel1 and not sel2) and in1)	or
	(( sel1 and not sel2) and in2)	or
	((not sel1 and  sel2) and in3)	or
	(( sel1 and  sel2) and in4)) and (not input_mode))	
	or (input_mode and in1);
	
	out2<= in2;
	out3<= in3;
	out4<= in4;
	
	
END a;	