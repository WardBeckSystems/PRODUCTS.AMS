LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY fifo_ctl IS
		PORT(
		sclk				: IN	STD_LOGIC;
		lrclk				: IN	STD_LOGIC;
		mclk				: IN	STD_LOGIC;
		start				: IN	STD_LOGIC;
		fifo_write			: out	STD_LOGIC;
		tdm_fsynch			: out	STD_LOGIC;
		read1				: out	STD_LOGIC;
		read2				: out	STD_LOGIC;
		read3				: out	STD_LOGIC;
		read4				: out	STD_LOGIC;
		read5				: out	STD_LOGIC;
		sync				: out	STD_LOGIC);
		
END fifo_ctl;

ARCHITECTURE a OF fifo_ctl IS
	SIGNAL counter : STD_LOGIC_VECTOR(4 DOWNTO 0);
	SIGNAL tdm_counter : STD_LOGIC_VECTOR(7 DOWNTO 0);
	SIGNAL	reset1	:STD_LOGIC;
	SIGNAL	reset2	:STD_LOGIC;
	SIGNAL	reset3	:STD_LOGIC;
	SIGNAL	reset4	:STD_LOGIC;
	SIGNAL	reset5	:STD_LOGIC;
	SIGNAL	reset6	:STD_LOGIC;
BEGIN
	process (lrclk,sclk)
	BEGIN
				
		IF rising_edge(lrclk) THEN
		reset1<='1';
		end if;
		IF falling_edge(lrclk) THEN
		reset2<='1';
		end if;
		IF rising_edge(sclk) THEN
		reset3<=(reset1 or reset2);--counter reset pulses
		end if;
		
		if reset3='1' then
		reset1<='0';
		reset2<='0';
		end if;
	end process;
	
	
	process (sclk)--write pulse 24 bit wide for fifo write enable
	BEGIN
	if reset1='1' or reset2='1' or start='0' then
		counter<="00000";
		elsif falling_edge(sclk) then
		counter<=counter+1;
	end if;
	if counter="00000" then
	fifo_write<='0';
	sync<='0';
	elsif counter="00001" then
	fifo_write<='1';
	sync<='1';
	elsif counter<"11001" then
	fifo_write<='1';
	sync<='0';
	elsif counter>"11000" then
	fifo_write<='0';
	sync<='0';
	end if;
	end process;
	
	process (reset3,mclk)
	BEGIN
		IF rising_edge(reset3) THEN
		reset4<='1';
		end if;
		
		IF falling_edge(mclk) THEN
		reset5<=reset4;
		end if;
		
		if reset5='1' then
		reset4<='0';
		end if;
	end process;
	
	
	
		reset6<=reset5 and lrclk;	--tdm frame synch
		--tdm_fsynch<=reset6;	
	
	process (mclk,reset6)
	BEGIN
		IF (reset6='1' or start='0') THEN
				tdm_counter<="00000000";
			elsIF rising_edge(mclk) THEN
				tdm_counter<=tdm_counter+1;
			end if;
			
		IF  falling_edge(mclk) THEN
		
			if tdm_counter<="00000000" THEN--0
			tdm_fsynch<=start;
			read1<=start;	
			elsif tdm_counter<="00010111" THEN--23
			tdm_fsynch<='0';	
			read1<=start;
			read2<='0';
			read3<='0';
			read4<='0';
			read5<='0';
			elsif tdm_counter<="00101111" THEN--47
			tdm_fsynch<='0';	
			read1<='0';
			read2<=start;
			read3<='0';
			read4<='0';
			read5<='0';
			elsif tdm_counter<="01000111" THEN--71
			tdm_fsynch<='0';	
			read1<='0';
			read2<='0';
			read3<=start;
			read4<='0';
			read5<='0';
			elsif tdm_counter<="01011111" THEN--95
			tdm_fsynch<='0';	
			read1<='0';
			read2<='0';
			read3<='0';
			read4<=start;
			read5<='0';
			elsif tdm_counter<="01110111" THEN--119
			tdm_fsynch<='0';	
			read1<='0';
			read2<='0';
			read3<='0';
			read4<='0';
			read5<=start;
			elsif tdm_counter<="10001111" THEN--143
			tdm_fsynch<='0';	
			read1<=start;
			read2<='0';
			read3<='0';
			read4<='0';
			read5<='0';
			elsif tdm_counter<="10100111" THEN--167
			tdm_fsynch<='0';	
			read1<='0';
			read2<=start;
			read3<='0';
			read4<='0';
			read5<='0';
			elsif tdm_counter<="10111111" THEN--191
			tdm_fsynch<='0';	
			read1<='0';
			read2<='0';
			read3<=start;
			read4<='0';
			read5<='0';
			elsif tdm_counter<="11010111" THEN--215
			tdm_fsynch<='0';	
			read1<='0';
			read2<='0';
			read3<='0';
			read4<=start;
			read5<='0';
			elsif tdm_counter<="11101111" THEN--239
			tdm_fsynch<='0';	
			read1<='0';
			read2<='0';
			read3<='0';
			read4<='0';
			read5<=start;
			
			elsif tdm_counter<="11111111" THEN--255
			--tdm_fsynch<='0';	
			--read1<='0';
			--read2<='0';
			--read3<='0';
			--read4<='0';
			read5<='0';
			end if;	
		end if;
				
	end process;

END a;
