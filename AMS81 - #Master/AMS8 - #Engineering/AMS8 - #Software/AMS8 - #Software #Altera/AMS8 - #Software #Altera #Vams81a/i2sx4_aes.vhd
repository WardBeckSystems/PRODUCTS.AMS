LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY i2sx4_aes IS
		PORT(
		mclk			: IN	STD_LOGIC;
		lrclk			: in	STD_LOGIC;
		sclk			: in	STD_LOGIC;
		i2s1			: in	STD_LOGIC;
		i2s2			: in	STD_LOGIC;
		i2s3			: in	STD_LOGIC;
		i2s4			: in	STD_LOGIC;
		u1				: in	STD_LOGIC;--,u2,u3,u4	
		c1				: in	STD_LOGIC;--,c2,c3,c4	
		v1				: in	STD_LOGIC;--,v2,v3,v4 
		aes1			: out	STD_LOGIC;
		aes2			: out	STD_LOGIC;
		aes3			: out	STD_LOGIC;
		aes4			: out	STD_LOGIC;
		tcb				: out	STD_LOGIC;--channel status transfer control block out
		test			: out	STD_LOGIC);
		
END i2sx4_aes;

ARCHITECTURE a OF i2sx4_aes IS

	SIGNAL block_counter	: STD_LOGIC_VECTOR(7 DOWNTO 0);--0 t0 192 for channel status
	SIGNAL bit_counter		: STD_LOGIC_VECTOR(7 DOWNTO 0);
	SIGNAL bit_counter_r	: STD_LOGIC_VECTOR(7 DOWNTO 0);--ripple counter
	SIGNAL in_reg1			: STD_LOGIC_VECTOR(63 DOWNTO 0);
	SIGNAL in_reg2			: STD_LOGIC_VECTOR(63 DOWNTO 0);
	SIGNAL in_reg3			: STD_LOGIC_VECTOR(63 DOWNTO 0);
	SIGNAL in_reg4			: STD_LOGIC_VECTOR(63 DOWNTO 0);
	SIGNAL buffer1			: STD_LOGIC_VECTOR(63 DOWNTO 0);
	SIGNAL buffer2			: STD_LOGIC_VECTOR(63 DOWNTO 0);
	SIGNAL buffer3			: STD_LOGIC_VECTOR(63 DOWNTO 0);
	SIGNAL buffer4			: STD_LOGIC_VECTOR(63 DOWNTO 0);
	SIGNAL out_reg1			: STD_LOGIC_VECTOR(63 DOWNTO 0);
	SIGNAL out_reg2			: STD_LOGIC_VECTOR(63 DOWNTO 0);
	SIGNAL out_reg3			: STD_LOGIC_VECTOR(63 DOWNTO 0);
	SIGNAL out_reg4			: STD_LOGIC_VECTOR(63 DOWNTO 0);
	--SIGNAL parity_cnt1			: STD_LOGIC_VECTOR(4 DOWNTO 0);
	--SIGNAL parity_cnt2			: STD_LOGIC_VECTOR(4 DOWNTO 0);
	--SIGNAL parity_cnt3			: STD_LOGIC_VECTOR(4 DOWNTO 0);
	--SIGNAL parity_cnt4			: STD_LOGIC_VECTOR(4 DOWNTO 0);
	signal reset1		: STD_LOGIC;
	signal reset2		: STD_LOGIC;
	SIGNAL preamble			: STD_LOGIC; --pre-amble pulse
	SIGNAL fsynch			: STD_LOGIC;--aes lr frame synch
	signal x,y,z		: STD_LOGIC; --pre-amble signals
	signal bitx1		: STD_LOGIC; --bitx1 = toggle clock on bit boundries
	signal bitx2		: STD_LOGIC; --bitx2 = toggle clock x2 for mid bit transitions -'1's
	signal tcb_int		: STD_LOGIC; --for internal use
	signal aes_template	: STD_LOGIC; --aes temp,ate with all 0 data
	signal data1	: STD_LOGIC; --aes1 data and bit2x
	signal data2	: STD_LOGIC; --aes2 data and bit2x
	signal data3	: STD_LOGIC; --aes3 data and bit2x
	signal data4	: STD_LOGIC; --aes4 data and bit2x
	signal load		: STD_LOGIC; --load output reg
	signal aes1_pt		: STD_LOGIC; --aes1 pulse train
	signal aes2_pt		: STD_LOGIC; --aes2 pulse train
	signal aes3_pt		: STD_LOGIC; --aes3 pulse train
	signal aes4_pt		: STD_LOGIC; --aes3 pulse train
	signal aes1_pt_t		: STD_LOGIC; --aes1 pulse train toggled = aes signal
	signal aes2_pt_t		: STD_LOGIC; --aes2 pulse train
	signal aes3_pt_t		: STD_LOGIC; --aes3 pulse train
	signal aes4_pt_t		: STD_LOGIC; --aes3 pulse train
	
BEGIN


------------------------------------------------------------------
--shift I2S data into buffers
	process (lrclk)
	BEGIN
				
		IF falling_edge(lrclk) THEN
		--reset1<='1';
		buffer1(63 DOWNTO 0)<=in_reg1(63 DOWNTO 0);
		buffer2(63 DOWNTO 0)<=in_reg2(63 DOWNTO 0);
		buffer3(63 DOWNTO 0)<=in_reg3(63 DOWNTO 0);
		buffer4(63 DOWNTO 0)<=in_reg4(63 DOWNTO 0);
	--	parity_cnt1<="00000";--reset parity bit counters will need 8 
	--	parity_cnt2<="00000";--check lsb and save unused in_reg bits
	---	parity_cnt3<="00000";
	--	parity_cnt4<="00000";
		end if;
		
	end process;
	
	process (sclk)--shift in I2S and store in inreg's
	BEGIN
		if rising_edge(sclk) then
		in_reg1(63 DOWNTO 1)<=in_reg1(62 DOWNTO 0);
		in_reg1( 0)<=i2s1;
		
		in_reg2(63 DOWNTO 1)<=in_reg2(62 DOWNTO 0);
		in_reg2( 0)<=i2s2;
		
		in_reg3(63 DOWNTO 1)<=in_reg3(62 DOWNTO 0);
		in_reg3( 0)<=i2s3;
		
		in_reg4(63 DOWNTO 1)<=in_reg4(62 DOWNTO 0);
		in_reg4( 0)<=i2s4;
		end if;
	end process;
	
	
----********* Geneate AES template************************		
-------------------------------------------------------------------	
	process (bit_counter(7))-- tcbl, count 192 channel status blocks
	BEGIN
		IF falling_edge(bit_counter(7)) THEN
			if block_counter="101111111" then
				block_counter<="00000000";
				tcb_int<='1';
			else 
				block_counter<=block_counter+1;
				tcb_int<='0';
			end if;
			end if;
	end process;
	
	
	--tcb<=tcb_int;
	
	
	
	process (mclk)--bit clocks
	BEGIN
	IF rising_edge(mclk) THEN
			bit_counter_r<=bit_counter_r+1;
			end if;
			
	IF falling_edge(mclk) THEN			
			bit_counter<=bit_counter_r;
	end if;
	end process;

preamble<=(not bit_counter(6) and not bit_counter(5) and not bit_counter(4));

bitx1<= mclk and not bit_counter(0) and not bit_counter(1);
bitx2<= mclk and not bit_counter(0) and  bit_counter(1);
x<=preamble and (bitx1 or bitx2) and ((
		(not bit_counter(3) and not bit_counter(2)and not bit_counter(1)and not bit_counter(0))			
		or( not bit_counter(3)and  bit_counter(2)and bit_counter(1)and not  bit_counter(0)) or
		(bit_counter(3)and  bit_counter(2)and not bit_counter(1)and not  bit_counter(0)) or
		(bit_counter(3)and  bit_counter(2)and  bit_counter(1)and not  bit_counter(0))
										));--this is x
										
y<=preamble and (bitx1 or bitx2) and ((
		(not bit_counter(3) and not bit_counter(2)and not bit_counter(1)and not bit_counter(0))			
		or( not bit_counter(3)and  bit_counter(2)and bit_counter(1)and not  bit_counter(0)) or
		(bit_counter(3)and  not bit_counter(2)and  bit_counter(1)and not  bit_counter(0)) or
		(bit_counter(3)and  bit_counter(2)and  not bit_counter(1)and not  bit_counter(0))
										));--this is y
										
z<=preamble and (bitx1 or bitx2) and ((
		(not bit_counter(3) and not bit_counter(2)and not bit_counter(1)and not bit_counter(0))			
		or( not bit_counter(3)and  bit_counter(2)and bit_counter(1)and not  bit_counter(0)) or
		(bit_counter(3)and  not bit_counter(2)and  bit_counter(1)and not  bit_counter(0)) or
		(bit_counter(3)and  not bit_counter(2)and  not bit_counter(1)and not  bit_counter(0))
										));--this is z			
										
																								
aes_template<=(((x and bit_counter(7)and not tcb_int) or (z and bit_counter(7)and  tcb_int)) or (y and not bit_counter(7)))or (not preamble and bitx1);
----------------------------------------------------------------------------------------------------------------

----- Generate AES pulse trains------------------------------------------------	
aes1_pt<=aes_template or (not preamble and data1 and bitx2);-- zero data pulse train or'd with ones data and inter bit clock pulse
aes2_pt<=aes_template or (not preamble and data2 and bitx2);
aes3_pt<=aes_template or (not preamble and data3 and bitx2);
aes4_pt<=aes_template or (not preamble and data4 and bitx2);



--	BEGIN
--	IF falling_edge(mclk) THEN
--	load<=not(bit_counter(6) or bit_counter(5)or bit_counter(4) or bit_counter(3)or bit_counter(2)or bit_counter(1)or bit_counter(0))and preamble and not bit_counter(7);
--	test<=load;-- and bit_counter(0);		
--	end if;
--	end process;


tcb<=bitx1;


load<=not(bit_counter(6) or bit_counter(5)or bit_counter(4) or bit_counter(3)or bit_counter(2)or bit_counter(1)or bit_counter(0))and  preamble and not bit_counter(7);
test<=load;-- and bit_counter(0);
	process (bitx1,load)--transfer data from buffers to outreg's on preamble
	BEGIN
	if rising_edge(bitx1) THEN--testing with falling	
		IF load='1' then 
		--if (not(bit_counter(6) or bit_counter(5)or bit_counter(4) or bit_counter(3)or bit_counter(2)or bit_counter(1)or bit_counter(0))and preamble and not bit_counter(7))='1' then

			out_reg1(58 downto 35)<=buffer1(62 downto 39);
			out_reg1(59)<=v1;
			out_reg1(60)<=u1;
			out_reg1(61)<=c1;
			out_reg1(26 downto 3)<=buffer1(30 downto 7);
			out_reg1(27)<=v1;
			out_reg1(28)<=u1;
			out_reg1(29)<=c1;
			
			--out_reg1(62)<=(out_reg1(61) xor out_reg1(60)) xor out_reg1(i);
			
			--out_reg1(62)<=out_reg1(58) xor out_reg1(57) xor out_reg1(56) xor out_reg1(55);
			--	for i in 59 downto 35 loop
			--	out_reg1(62)<=(out_reg1(61) xor out_reg1(60)) xor out_reg1(i);
			--	end loop;
			--	for i in 27 downto 3 loop
			--	out_reg1(30)<=(out_reg1(29) xor out_reg1(28)) xor out_reg1(i);
			--	end loop;

			out_reg2(58 downto 35)<=buffer2(62 downto 39);
			out_reg2(26 downto 3)<=buffer2(30 downto 7);
			
			out_reg3(58 downto 35)<=buffer3(62 downto 39);
			out_reg3(26 downto 3)<=buffer3(30 downto 7);
			
			out_reg4(58 downto 35)<=buffer4(62 downto 39);
			out_reg4(26 downto 3)<=buffer4(30 downto 7);
			
		
		else	
		out_reg1(62 downto 0)<=out_reg1(63 downto 1);
		data1<=out_reg1(0);
		
		out_reg2(62 downto 0)<=out_reg2(63 downto 1);
		data2<=out_reg2(0);
		
		out_reg3(62 downto 0)<=out_reg3(63 downto 1);
		data3<=out_reg3(0);
		
		out_reg4(62 downto 0)<=out_reg4(63 downto 1);
		data4<=out_reg4(0);
		end if;
	end if;
	end process;
--------------- Generate AES Outputs-------------------------	
---toggle pulse trains
	process (aes1_pt)
	BEGIN
	if rising_edge(aes1_pt) THEN
	aes1_pt_t<=not aes1_pt_t;
	end if;
	end process;
	aes1<=aes1_pt_t;
	
	process (aes2_pt)
	BEGIN
	if rising_edge(aes2_pt) THEN
	aes2_pt_t<=not aes2_pt_t;
	end if;
	end process;
	aes2<=aes2_pt_t;
	
	process (aes3_pt)
	BEGIN
	if rising_edge(aes3_pt) THEN
	aes3_pt_t<=not aes3_pt_t;
	end if;
	end process;
	aes3<=aes3_pt_t;
	
	process (aes4_pt)
	BEGIN
	if rising_edge(aes4_pt) THEN
	aes4_pt_t<=not aes4_pt_t;
	end if;
	end process;
	aes4<=aes4_pt_t;
END a;
