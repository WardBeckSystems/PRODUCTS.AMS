LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY srclock_gen IS
		PORT(
		clock								: in	STD_LOGIC;--pclk
		group_clock							: in	STD_LOGIC;
		clock_phase_data					: in	STD_LOGIC_VECTOR(12 DOWNTO 0);
		eav									: in	STD_LOGIC;
		s720p								: in	STD_LOGIC;
		srclock1				: out	STD_LOGIC;
		testsig				: out	STD_LOGIC
		);
END srclock_gen;

ARCHITECTURE a OF srclock_gen IS
	
	signal input_data :STD_LOGIC_VECTOR(12 DOWNTO 0);
	signal sample_count1 :STD_LOGIC_VECTOR(14 DOWNTO 0);
	signal sample_count2 :STD_LOGIC_VECTOR(14 DOWNTO 0);
	signal sample_count3 :STD_LOGIC_VECTOR(14 DOWNTO 0);
	signal sample_count4 :STD_LOGIC_VECTOR(14 DOWNTO 0);
	signal sample_count5 :STD_LOGIC_VECTOR(14 DOWNTO 0);
	signal sample_count6 :STD_LOGIC_VECTOR(14 DOWNTO 0);
	signal sample_count7 :STD_LOGIC_VECTOR(14 DOWNTO 0);
	signal sample_count8 :STD_LOGIC_VECTOR(14 DOWNTO 0);
	signal sr1width	 :STD_LOGIC_VECTOR(12 DOWNTO 0);
	signal pulsecount1 :STD_LOGIC_VECTOR(9 DOWNTO 0);
	
	signal hcount	 :STD_LOGIC_VECTOR(14 DOWNTO 0);
	signal reset	 :STD_LOGIC;
	signal line_count :STD_LOGIC_VECTOR(14 DOWNTO 0);
	
signal new_data	 :STD_LOGIC;
constant line1080	:STD_LOGIC_VECTOR(14 DOWNTO 0):="000100010011000";--2200
constant line720	:STD_LOGIC_VECTOR(14 DOWNTO 0):="000011001110010";--1650


BEGIN

process (group_clock)
	BEGIN
	if reset='1' then
		new_data<='0';--input_data(12 downto 0)<="0000000000000";
	elsif rising_edge(group_clock) THEN
	new_data<='1';
	end if;
		
	if s720P='1' then
	line_count<=line720;
	else
	line_count<=line1080;
	end if;


	if rising_edge(group_clock) THEN
		input_data	<=clock_phase_data;
	end if;
end process;	
	
	process (clock)
	BEGIN
	
		if eav='1' then
			hcount<="000001101001000";
			
		elsif rising_edge(clock) THEN
	
			hcount<=hcount-1;
		end if;
	if rising_edge(clock) THEN
	if new_data='1' then--input_data(12 downto 0)/="0000000000000" then
		reset<='1';
		testsig<=input_data(12);
		
				if sample_count1(14 downto 0)="000000000000000" then
					if input_data(12)='1' then
					sample_count1(14 downto 0)<=	(input_data(11 downto 0)+ hcount(14 downto 0));
					else
					sample_count1(14 downto 0)<=	(input_data(11 downto 0)+ hcount(14 downto 0)+ line_count);
					end if;
					
				elsif sample_count2(14 downto 0)="000000000000000" then
					
					if input_data(12)='1' then
					sample_count2(14 downto 0)<=	(input_data(11 downto 0)+ hcount(14 downto 0));
					else
					sample_count2(14 downto 0)<=	(input_data(11 downto 0)+ hcount(14 downto 0)+ line_count);
					end if;
					
				elsif sample_count3(14 downto 0)="000000000000000" then
					
					if input_data(12)='1' then
					sample_count3(14 downto 0)<=	(input_data(11 downto 0)+ hcount(14 downto 0));
					else
					sample_count3(14 downto 0)<=	(input_data(11 downto 0)+ hcount(14 downto 0)+ line_count);
					end if;
					
				elsif sample_count4(14 downto 0)="000000000000000" then
					
					if input_data(12)='1' then
					sample_count4(14 downto 0)<=	(input_data(11 downto 0)+ hcount(14 downto 0));
					else
					sample_count4(14 downto 0)<=	(input_data(11 downto 0)+ hcount(14 downto 0)+ line_count);
					end if;		
					
				elsif sample_count5(14 downto 0)="000000000000000" then
					
					if input_data(12)='1' then
					sample_count5(14 downto 0)<=	(input_data(11 downto 0)+ hcount(14 downto 0));
					else
					sample_count5(14 downto 0)<=	(input_data(11 downto 0)+ hcount(14 downto 0)+ line_count);
					end if;		
					
				elsif sample_count6(14 downto 0)="000000000000000" then
					if input_data(12)='1' then
					sample_count6(14 downto 0)<=	(input_data(11 downto 0)+ hcount(14 downto 0));
					else
					sample_count6(14 downto 0)<=	(input_data(11 downto 0)+ hcount(14 downto 0)+ line_count);
					end if;	
					
				elsif sample_count7(14 downto 0)="000000000000000" then
					
					if input_data(12)='1' then
					sample_count7(14 downto 0)<=	(input_data(11 downto 0)+ hcount(14 downto 0));
					else
					sample_count7(14 downto 0)<=	(input_data(11 downto 0)+ hcount(14 downto 0)+ line_count);
					end if;
					
				elsif sample_count8(14 downto 0)="000000000000000" then
					if input_data(12)='1' then
					sample_count8(14 downto 0)<=	(input_data(11 downto 0)+ hcount(14 downto 0));
					else
					sample_count8(14 downto 0)<=	(input_data(11 downto 0)+ hcount(14 downto 0)+ line_count);
					end if;			
			
				
				
				end if;	
	else 
		reset<='0';
		end if;
--		
--			pulsecount1<="0000001111";


	
	if (sample_count1 /= "0") then
	sample_count1<=sample_count1-1;
	end if;
	if (sample_count2 /= "0") then
	sample_count2<=sample_count2-1;
	end if;
	if(sample_count3 /= "0") then
	sample_count3<=sample_count3-1;
	end if;
	if (sample_count4 /= "0") then
	sample_count4<=sample_count4-1;
	end if;
	if (sample_count5 /= "0") then
	sample_count5<=sample_count5-1;
	end if;
	if (sample_count6 /= "0") then
	sample_count6<=sample_count6-1;
	end if;
	if (sample_count7 /= "0") then
	sample_count7<=sample_count7-1;
	end if;
if (sample_count8 /= "0") then
	sample_count8<=sample_count8-1;
	end if;
	
		if (sample_count1 = "000000000000011" or sample_count2= "000000000000011" 
		or sample_count3= "000000000000011" or sample_count4= "000000000000011" 
		or sample_count5= "000000000000011" 
		or sample_count6= "00000000000011" 	
		
		or sample_count7= "00000000000011" 	
		or sample_count8= "00000000000011" 	
		
		) then
		sr1width<="0001100000101";--"0000100000101";--
		end if;
--	

		if (sr1width /= "0") then
		sr1width<=sr1width-1;
		srclock1<='1';
		
		else
		srclock1<='0';
		
		end if;
--		
	


	
	
end if;	
		
	
end process;

END a;

	
	
	
	