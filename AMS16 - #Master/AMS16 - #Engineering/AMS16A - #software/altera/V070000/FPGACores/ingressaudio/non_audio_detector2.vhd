LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;
--detect IEC61934/smpte337m compressed audio synch
--0x0000/0x0000/0x0000/0x0000/0xf872/0x4e1f
ENTITY non_audio_detector2 IS
	
	PORT
	(
		
		inputa						: in STD_LOGIC_VECTOR(23 DOWNTO 0);
		inputb						: in STD_LOGIC_VECTOR(23 DOWNTO 0);
		LRCLK						: IN	STD_LOGIC;
		
		status							: OUT	STD_LOGIC_VECTOR(3 DOWNTO 0)
		
	);
END non_audio_detector2;


ARCHITECTURE a OF non_audio_detector2 IS
	SIGNAL x1,x2,x3,x4,x5,x6,x7,x8,x9,x10x : STD_LOGIC_VECTOR(23 DOWNTO 0);
	SIGNAL count1 : STD_LOGIC_VECTOR(14 DOWNTO 0);
	SIGNAL detect1 : STD_LOGIC;--compressed data flag
	SIGNAL detect2 : STD_LOGIC;--compressed data flag
	SIGNAL detect : STD_LOGIC;--compressed data flag
	SIGNAL detect1_r : STD_LOGIC;--compressed data flag reset
	SIGNAL zero : STD_LOGIC;--compressed data flag reset
	constant count	:STD_LOGIC_VECTOR(14 DOWNTO 0):="000111111111111";--"001111111111111";000000000011111
	SIGNAL PA1		 :STD_LOGIC_VECTOR(7 DOWNTO 0);
BEGIN
PROCESS (LRCLK)
BEGIN
	
	
	if falling_edge(LRCLK) then
	
		x9<=inputa;
		x10x<=inputb;
		x7<=x9;
		x8<=x10x;
		x5<=x7;
		x6<=x8;
		x3<=x5;
		x4<=x6;
		x1<=x3;
		x2<=x4;
		
	end if;
	
	if rising_edge(LRCLK) then

	-----------------------
		if(x1 = X"000000" and x2 = X"000000" and x3 = X"000000" and x4 = X"000000" ) then
				if  ((x5 = X"f87200" and x6 = X"4e1f00") 
				or (x5 = X"6f8720" and x6 = X"54e1f0") 
				or (x5 = X"96f872" and x6 = X"a54e1f")) then
				pa1(6 downto 0)<=x7(14 downto 8);
				detect1<='1';
				end if;
			
			else
			detect1<='0';
				
		end if;
--------------------------	
		if(x2 = X"000000" and x3 = X"000000" and x4 = X"000000" and x5 = X"000000" ) then
					if  ((x6 = X"f87200" and x7 = X"4e1f00") 
					or (x6 = X"6f8720" and x7 = X"54e1f0") 
					or (x6 = X"96f872" and x7 = X"a54e1f")) then
					pa1(6 downto 0)<=x8(14 downto 8);
					detect2<='1';
					
					end if;
			else
			detect2<='0';
					
		end if;
	end if;
	
--------------------------------------------		
	if pa1(4 downto 0)="00001" then
			status(2 downto 0)<="001";
	elsif pa1(4 downto 0)="11100" then
			status(2 downto 0)<="010";
	else
	status(2 downto 0)<="000";
	end if;
	
	
			if (count1="000000000000000") then
				detect1_r<='0';
			elsif falling_edge(detect) then
				detect1_r<='1';
			end if;
						
				if (detect='1') then
					count1<=count;
				elsif falling_edge(LRCLK) then
						count1 <= count1-1;
				end if;
				
	
		
END PROCESS ;
pa1(7)<=detect1_r;
status(3)<=detect1_r;

detect<=detect1 or detect2;


END a;
