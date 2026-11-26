LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY i2s8416_aes IS
		PORT(
		mclk			: in	STD_LOGIC;
		lrclk			: in	STD_LOGIC;
		sclk			: in	STD_LOGIC;
		i2s1			: in	STD_LOGIC;
		extCHA			: in	STD_LOGIC_vector(23 downto 0);
		extCHB			: in	STD_LOGIC_vector(23 downto 0);
		ext_sel			: in	STD_LOGIC;
		off				: in	STD_LOGIC;--mute AES out in no lock condition
		aes1			: out	STD_LOGIC;
		tcb				: out	STD_LOGIC;--channel status transfer control block out
		lrclk_out			: out	STD_LOGIC;
		sclk_out			: out	STD_LOGIC;
		audio_out			: out	STD_LOGIC;
		
		
		
		test			: out	STD_LOGIC);
		
END i2s8416_aes;

ARCHITECTURE a OF i2s8416_aes IS

	SIGNAL block_counter	: STD_LOGIC_VECTOR(7 DOWNTO 0);--0 t0 192 for channel status
	SIGNAL bit_counter		: STD_LOGIC_VECTOR(7 DOWNTO 0);
	SIGNAL bit_counter_r	: STD_LOGIC_VECTOR(7 DOWNTO 0);--ripple counter
	SIGNAL in_reg1			: STD_LOGIC_VECTOR(63 DOWNTO 0);
	SIGNAL buffer1			: STD_LOGIC_VECTOR(63 DOWNTO 0);
	SIGNAL out_reg1			: STD_LOGIC_VECTOR(63 DOWNTO 0);--for AES
	SIGNAL outreg			: STD_LOGIC_VECTOR(63 DOWNTO 0);--for I2S
	SIGNAL shiftout			: STD_LOGIC_VECTOR(63 DOWNTO 0);
	signal reset1			: STD_LOGIC;
	signal reset2			: STD_LOGIC;
	SIGNAL preamble			: STD_LOGIC; --pre-amble pulse
	SIGNAL fsynch			: STD_LOGIC;--aes lr frame synch
	signal x,y,z			: STD_LOGIC; --pre-amble signals
	signal bitx1			: STD_LOGIC; --bitx1 = toggle clock on bit boundries
	signal bitx2			: STD_LOGIC; --bitx2 = toggle clock x2 for mid bit transitions -'1's
	signal tcb_int			: STD_LOGIC; --for internal use aes template
	signal tcb_int2			: STD_LOGIC; --for internal use crc
	signal aes_template		: STD_LOGIC; --aes temp,ate with all 0 data
	signal data1			: STD_LOGIC; --aes1 data and bit2x
	signal load				: STD_LOGIC; --load output reg for AES
	signal load2			: STD_LOGIC; --load output reg for I2S
	signal aes1_pt			: STD_LOGIC; --aes1 pulse train
	signal aes1_pt_t		: STD_LOGIC; --aes1 pulse train toggled = aes signal
	signal paritya			: STD_LOGIC; 
	signal parityb			: STD_LOGIC; 

	
BEGIN


process (reset1,load2,sclk,lrclk)
	BEGIN
		
		-- shift data on	
		
			if rising_edge(sclk) THEN
		 	in_reg1(63 downto 1)<=in_reg1(62 downto 0);
			in_reg1(0)<=i2s1;
			lrclk_out<= not lrclk;--delay lrclk out by half cycle
			end if;			
			
		--if ext_sel='0' then
		--else
		--in_reg1(63 downto 40)<=extCHA(23 downto 0);
		--in_reg1(63 downto 40)<=extCHB(23 downto 0);
		--end if;
		
		--remap for I2S output latching in_reg1
		if rising_edge(lrclk) THEN
		
			if ext_sel='0' then	
		--CHA I2s
			shiftout(63)<=in_reg1(40);
			shiftout(62)<=in_reg1(41);
			shiftout(61)<=in_reg1(42);
			shiftout(60)<=in_reg1(43);
			shiftout(59)<=in_reg1(44);
			shiftout(58)<=in_reg1(45);
			shiftout(57)<=in_reg1(46);
			shiftout(56)<=in_reg1(47);
			shiftout(55)<=in_reg1(48);
			shiftout(54)<=in_reg1(49);
			shiftout(53)<=in_reg1(50);
			shiftout(52)<=in_reg1(51);
			shiftout(51)<=in_reg1(52);
			shiftout(50)<=in_reg1(53);
			shiftout(49)<=in_reg1(54);
			shiftout(48)<=in_reg1(55);
			shiftout(47)<=in_reg1(56);
			shiftout(46)<=in_reg1(57);
			shiftout(45)<=in_reg1(58);
			shiftout(44)<=in_reg1(59);
			shiftout(43)<=in_reg1(60);
			shiftout(42)<=in_reg1(61);
			shiftout(41)<=in_reg1(62);
			shiftout(40)<=in_reg1(63);
						
			
			
			
			--CHB I2S
			
			
			shiftout(31)<=in_reg1(8);
			shiftout(30)<=in_reg1(9);
			shiftout(29)<=in_reg1(10);
			shiftout(28)<=in_reg1(11);
			shiftout(27)<=in_reg1(12);
			shiftout(26)<=in_reg1(13);
			shiftout(25)<=in_reg1(14);
			shiftout(24)<=in_reg1(15);
			shiftout(23)<=in_reg1(16);
			shiftout(22)<=in_reg1(17);
			shiftout(21)<=in_reg1(18);
			shiftout(20)<=in_reg1(19);
			shiftout(19)<=in_reg1(20);
			shiftout(18)<=in_reg1(21);
			shiftout(17)<=in_reg1(22);
			shiftout(16)<=in_reg1(23);
			shiftout(15)<=in_reg1(24);
			shiftout(14)<=in_reg1(25);
			shiftout(13)<=in_reg1(26);
			shiftout(12)<=in_reg1(27);
			shiftout(11)<=in_reg1(28);
			shiftout(10)<=in_reg1(29);
			shiftout(9)<=in_reg1(30);
			shiftout(8)<=in_reg1(31);
			
				
	-- latch input to buffer for AES out
	--CHA AES
			buffer1(62)<=in_reg1(40);
			buffer1(61)<=in_reg1(41);
			buffer1(60)<=in_reg1(42);
			buffer1(59)<=in_reg1(43);
			buffer1(58)<=in_reg1(44);
			buffer1(57)<=in_reg1(45);
			buffer1(56)<=in_reg1(46);
			buffer1(55)<=in_reg1(47);
			buffer1(54)<=in_reg1(48);
			buffer1(53)<=in_reg1(49);
			buffer1(52)<=in_reg1(50);
			buffer1(51)<=in_reg1(51);
			buffer1(50)<=in_reg1(52);
			buffer1(49)<=in_reg1(53);
			buffer1(48)<=in_reg1(54);
			buffer1(47)<=in_reg1(55);
			buffer1(46)<=in_reg1(56);
			buffer1(45)<=in_reg1(57);
			buffer1(44)<=in_reg1(58);
			buffer1(43)<=in_reg1(59);
			buffer1(42)<=in_reg1(60);
			buffer1(41)<=in_reg1(61);
			buffer1(40)<=in_reg1(62);
			buffer1(39)<=in_reg1(63);
			
			--CHB AES
			
			buffer1(30)<=in_reg1(8);
			buffer1(29)<=in_reg1(9);
			buffer1(28)<=in_reg1(10);
			buffer1(27)<=in_reg1(11);
			buffer1(26)<=in_reg1(12);
			buffer1(25)<=in_reg1(13);
			buffer1(24)<=in_reg1(14);
			buffer1(23)<=in_reg1(15);
			buffer1(22)<=in_reg1(16);
			buffer1(21)<=in_reg1(17);
			buffer1(20)<=in_reg1(18);
			buffer1(19)<=in_reg1(19);
			buffer1(18)<=in_reg1(20);
			buffer1(17)<=in_reg1(21);
			buffer1(16)<=in_reg1(22);
			buffer1(15)<=in_reg1(23);
			buffer1(14)<=in_reg1(24);
			buffer1(13)<=in_reg1(25);
			buffer1(12)<=in_reg1(26);
			buffer1(11)<=in_reg1(27);
			buffer1(10)<=in_reg1(28);
			buffer1(9)<=in_reg1(29);
			buffer1(8)<=in_reg1(30);
			buffer1(7)<=in_reg1(31);
		else
			shiftout(63 downto 40)<=extCHA(23 downto 0);--I2SA
			shiftout(31 downto 8)<=extCHB(23 downto 0);--I2SB
			--AES ext CHA
			buffer1(62)<=extCHA(23);
			buffer1(61)<=extCHA(22);
			buffer1(60)<=extCHA(21);
			buffer1(59)<=extCHA(20);
			buffer1(58)<=extCHA(19);
			buffer1(57)<=extCHA(18);
			buffer1(56)<=extCHA(17);
			buffer1(55)<=extCHA(16);
			buffer1(54)<=extCHA(15);
			buffer1(53)<=extCHA(14);
			buffer1(52)<=extCHA(13);
			buffer1(51)<=extCHA(12);
			buffer1(50)<=extCHA(11);
			buffer1(49)<=extCHA(10);
			buffer1(48)<=extCHA(9);
			buffer1(47)<=extCHA(8);
			buffer1(46)<=extCHA(7);
			buffer1(45)<=extCHA(6);
			buffer1(44)<=extCHA(5);
			buffer1(43)<=extCHA(4);
			buffer1(42)<=extCHA(3);
			buffer1(41)<=extCHA(2);
			buffer1(40)<=extCHA(1);
			buffer1(39)<=extCHA(0);
		
			--CHB AES ext
			buffer1(30)<=extCHB(23);
			buffer1(29)<=extCHB(22);
			buffer1(28)<=extCHB(21);
			buffer1(27)<=extCHB(20);
			buffer1(26)<=extCHB(19);
			buffer1(25)<=extCHB(18);
			buffer1(24)<=extCHB(17);
			buffer1(23)<=extCHB(16);
			buffer1(22)<=extCHB(15);
			buffer1(21)<=extCHB(14);
			buffer1(20)<=extCHB(13);
			buffer1(19)<=extCHB(12);
			buffer1(18)<=extCHB(11);
			buffer1(17)<=extCHB(10);
			buffer1(16)<=extCHB(9);
			buffer1(15)<=extCHB(8);
			buffer1(14)<=extCHB(7);
			buffer1(13)<=extCHB(6);
			buffer1(12)<=extCHB(5);
			buffer1(11)<=extCHB(4);
			buffer1(10)<=extCHB(3);
			buffer1(9)<=extCHB(2);
			buffer1(8)<=extCHB(1);
			buffer1(7)<=extCHB(0);
		
		end if;
		
			--CHA I2S
			shiftout(39)<='0';--in_reg1(39);--V bit
			shiftout(38)<='0';--in_reg1(38);--U bit
			shiftout(37)<='0';--in_reg1(37);--C bit
			shiftout(36)<='0';--in_reg1(36);--Z bit for preamble
			shiftout(35)<='0';--
			shiftout(34)<='0';
			shiftout(33)<='0';
			shiftout(32)<='0';
			--CHB I2S
			shiftout(7)<='0';--in_reg1(7);--V;
			shiftout(6)<='0';--in_reg1(6);--U;
			shiftout(5)<='0';--in_reg1(5);--C;
			shiftout(4)<='0';--in_reg1(4);--'Z';send 0 in B
			shiftout(3)<='0';
			shiftout(2)<='0';
			shiftout(1)<='0';
			shiftout(0)<='0';
		
		
			--CHA AES
			buffer1(38)<=in_reg1(39);--V bit
			buffer1(37)<=in_reg1(38);--U bit
			buffer1(36)<=in_reg1(37);--C bit
			buffer1(35)<=in_reg1(36);--Z bit for preamble
			buffer1(34)<='0';
			buffer1(33)<='0';
			buffer1(32)<='0';
			buffer1(31)<='0';
			
			
			--CHB AES
			buffer1(6)<=in_reg1(7);--V;
			buffer1(5)<=in_reg1(6);--U;
			buffer1(4)<=in_reg1(5);--C;
			buffer1(3)<='0';--in_reg1(4);--'Z';send 0 in B
			buffer1(2)<='0';
			buffer1(1)<='0';
	
	end if;
			
			
			
	----generate load pulse for outreg	
			if rising_edge(sclk) and lrclk='1' THEN
		 	load2<='1';
			end if;	
		
			if lrclk='0' then
			reset1<='0';
			elsif falling_edge(sclk) and load2='1' THEN
		 	reset1<='1';
			end if;
			
			if reset1='1' then
			load2<='0';
			end if;
					
	--load and shift I2S data out	
		 	if load2='1' then
			outreg(63 downto 0)<=shiftout(63 downto 0);
			--tcb_out<=shiftout(36);
			elsif rising_edge(sclk) THEN
			outreg(63 downto 1)<=outreg(62 downto 0);
			audio_out<=outreg(63);
			end if;
	
		
	end process;
	
	
	sclk_out<= not sclk;
	test<=load2;

	
----********* Geneate AES template************************		
-------------------------------------------------------------------	
	process (bit_counter(7))-- tcbl, count 192 channel status blocks
	BEGIN
		IF falling_edge(bit_counter(7)) THEN
			if block_counter="10111111" then
				block_counter<="00000000";
			
			else 
				block_counter<=block_counter+1;
			
			end if;
		end if;
	end process;
	
	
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
										
	--changed polarity of (7) here xyz																							
aes_template<=(x and not bit_counter(7)and not tcb_int) or 
(z and not bit_counter(7)and  tcb_int) or (y and  bit_counter(7))or 
(not preamble and bitx1);
----------------------------------------------------------------------------------------------------------------
tcb<=tcb_int;--parity1;
--test<=load;-- and bit_counter(0);
----- Generate AES pulse trains------------------------------------------------	
aes1_pt<=aes_template or (not preamble and data1 and bitx2);


load<=not(bit_counter(6) or bit_counter(5)or bit_counter(4) or bit_counter(3)or bit_counter(2)or bit_counter(1)or bit_counter(0))and preamble and not bit_counter(7);
--AES is even parity  

	process (bitx1)--transfer data from buffers to outreg's on preamble
	BEGIN
	if rising_edge(bitx1) THEN
		IF load='1' THEN
		--CHB 
			out_reg1(58 downto 35)<=buffer1(30 downto 7);
			out_reg1(59)<=buffer1(6);--v1;
			out_reg1(60)<=buffer1(5);--u1;
			out_reg1(61)<=buffer1(4);--c1;-- or tcb_int or tcb_int2;
			out_reg1(62)<= --buffer1(0);-- not parityb;--buffer1(1) xor (c1);--(c1 or tcb_int or tcb_int2);	--parity
		(
	(
	((buffer1(30) xor buffer1(29)) xor (buffer1(28) xor buffer1(27)))
	xor
	((buffer1(26) xor buffer1(25)) xor(buffer1(24) xor buffer1(23)))
	)
	xor
	(
	((buffer1(22) xor buffer1(21)) xor (buffer1(20) xor buffer1(19)))
	xor
	((buffer1(18) xor buffer1(17)) xor (buffer1(16) xor buffer1(15)))
	)
	)

	xor
				
	(
	((buffer1(14) xor buffer1(13)) xor (buffer1(12) xor buffer1(11)))
	xor
	((buffer1(10) xor buffer1(9)) xor (buffer1(8) xor buffer1(7)))
	)
	xor
	((buffer1(6) xor buffer1(5)) xor buffer1(4))
			;

		
		
		--CHA 	
			out_reg1(26 downto 3)<=buffer1(62 downto 39);
			out_reg1(27)<=buffer1(38);--v1;
			out_reg1(28)<=buffer1(37);--u1;
			out_reg1(29)<=buffer1(36);--c1;-- or tcb_int or tcb_int2;
			out_reg1(30)<=  --buffer1(63);--not paritya;--buffer1(0) xor (c1);--(c1 or tcb_int or tcb_int2);	--parity
			(
	(
	((buffer1(62) xor buffer1(61)) xor (buffer1(60) xor buffer1(59)))
	xor
	((buffer1(58) xor buffer1(57)) xor(buffer1(56) xor buffer1(55)))
	)
	xor
	(
	((buffer1(54) xor buffer1(53)) xor (buffer1(52) xor buffer1(51)))
	xor
	((buffer1(50) xor buffer1(49)) xor (buffer1(48) xor buffer1(47)))
	)
	)

	xor
				
	(
	((buffer1(46) xor buffer1(45)) xor (buffer1(44) xor buffer1(43)))
	xor
	((buffer1(42) xor buffer1(41)) xor (buffer1(40) xor buffer1(39)))
	)
	xor
	((buffer1(38) xor buffer1(37)) xor buffer1(36))
			;

			
			
			
			--test<=buffer1(36);
			tcb_int<=buffer1(35);-- Z flag
	else	
		out_reg1(62 downto 0)<=out_reg1(63 downto 1);
		data1<=out_reg1(0);
		
		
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
	aes1<=(aes1_pt_t and not off);
	
	
END a;
