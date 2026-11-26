LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY group_one_detector_SD IS
		PORT(
		clock					: IN	STD_LOGIC;
		data					: IN	STD_LOGIC_VECTOR(9 DOWNTO 0);
		audio_clk					: IN	STD_LOGIC;
		reset					: IN	STD_LOGIC;
		
		group1					: out	STD_LOGIC
		
		
		);
END group_one_detector_SD;
--
ARCHITECTURE a OF group_one_detector_SD IS
	SIGNAL x : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x1 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x2 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x3 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x4 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	signal counter			: STD_LOGIC_VECTOR(5 DOWNTO 0);		
	signal counter_r			: STD_LOGIC_VECTOR(5 DOWNTO 0);		
	signal group1_det			: STD_LOGIC;		
	signal chnl_1			: STD_LOGIC;	
	
	
	--SIGNAL	datacount	: INTEGER RANGE 0 TO 1023;
BEGIN
	process (clock)
	BEGIN
	IF rising_edge(clock) THEN
	
	x4<=x3;
	x3<=x2;
	x2<=x1;
	x1<=x;
	X<=DATA ;
	end if;
	end process;
	
	process (clock)
	BEGIN
	
	if reset='0' then
		group1<='0';	
	
	elsIF falling_edge(clock) THEN
	----Group 1 detect
		if(x4 = "0000000000" and x3 = "1111111111" and x2 = "1111111111" and x1 = "1011111111") then
			group1_det<='1';
		else
			group1_det<='0';
		end if;	
	end if;
	
		if counter_r="00000" then
			chnl_1<='0';
		elsif counter_r="11111" then
			group1<=chnl_1;
		else
			if rising_edge(group1_det) THEN
			chnl_1<='1';
			end if;
		end if;
		
	if rising_edge(audio_clk) then
	counter<=counter+1;
	end if;
	if falling_edge(audio_clk) then
	counter_r<=counter;
	end if;
	
		end process;
	

END a;
