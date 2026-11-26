LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY aes_out_switch IS
	
	PORT
	(
		in11				: in	STD_LOGIC;
		in12				: in	STD_LOGIC;
		in13				: in	STD_LOGIC;
		in14				: in	STD_LOGIC;
		in15				: in	STD_LOGIC;
		in16				: in	STD_LOGIC;
		in17				: in	STD_LOGIC;
		in18				: in	STD_LOGIC;
		
		in21				: in	STD_LOGIC;
		in22				: in	STD_LOGIC;
		in23				: in	STD_LOGIC;
		in24				: in	STD_LOGIC;
		in25				: in	STD_LOGIC;
		in26				: in	STD_LOGIC;
		in27				: in	STD_LOGIC;
		in28				: in	STD_LOGIC;
		
		out1				: out	STD_LOGIC;
		out2				: out	STD_LOGIC;
		out3				: out	STD_LOGIC;
		out4				: out	STD_LOGIC;
		out5				: out	STD_LOGIC;
		out6				: out	STD_LOGIC;
		out7				: out	STD_LOGIC;
		out8				: out	STD_LOGIC;
		
		mute				: in	STD_LOGIC_vector(7 downto 0);
		dd					: in	STD_LOGIC_vector(7 downto 0));
		
		
	
END aes_out_switch;


ARCHITECTURE a OF aes_out_switch IS
	
	
	
BEGIN

	
out1 <=(in11 and mute(0) and not dd(0)) or (in21 and mute(0) and  dd(0));
out2 <=(in12 and mute(1) and not dd(1)) or (in22 and mute(1) and  dd(1));
out3 <=(in13 and mute(2) and not dd(2)) or (in23 and mute(2) and  dd(2));
out4 <=(in14 and mute(3) and not dd(3)) or (in24 and mute(3) and  dd(3));
out5 <=(in15 and mute(4) and not dd(4)) or (in25 and mute(4) and  dd(4));
out6 <=(in16 and mute(5) and not dd(5)) or (in26 and mute(5) and  dd(5));
out7 <=(in17 and mute(6) and not dd(6)) or (in27 and mute(6) and  dd(6));
out8 <=(in18 and mute(7) and not dd(7)) or (in28 and mute(7) and  dd(7));


END a; 
