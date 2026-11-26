LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY tone_gen1 IS

		PORT(
		
		
		I2S_out					: out	STD_LOGIC;
		lrclk_out				: out	STD_LOGIC;
		sclk_out				: out	STD_LOGIC;
		test					: out	STD_LOGIC;
		CHA_out					: out 	STD_LOGIC_VECTOR(23 DOWNTO 0);
		CHB_out					: out 	STD_LOGIC_VECTOR(23 DOWNTO 0);
		lrclk					: in	STD_LOGIC;
		sclk					: in	STD_LOGIC;
		tcb_flag				: in	STD_LOGIC;
		A_off					: in	STD_LOGIC;
		B_off					: in	STD_LOGIC;
		B_phase					: in	STD_LOGIC);
		
END tone_gen1;

ARCHITECTURE a OF tone_gen1 IS
	signal sample_countA	:STD_LOGIC_VECTOR(5 DOWNTO 0);
	signal sample_countA_r	:STD_LOGIC_VECTOR(5 DOWNTO 0);
	signal shiftout		:STD_LOGIC_VECTOR(63 DOWNTO 0);
	signal outregA		:STD_LOGIC_VECTOR(23 DOWNTO 0);
	signal outregB		:STD_LOGIC_VECTOR(23 DOWNTO 0);
	signal reset1 		:STD_LOGIC;
	signal load 		:STD_LOGIC;
	
--  -20dBFS at 48 K sample rate
CONSTANT sd0 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"000000011010101110110101";--01ABB5
CONSTANT sd1 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"000000110101000000011001";--035019
CONSTANT sd2 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"000001001110010111111010";--04e5fa
CONSTANT sd3 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=x"066666";--b"000001100110011001100110";--066666

CONSTANT sd4 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"000001111100101011001010";--07caca
CONSTANT sd5 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"000010010000110100001100";--090d0c
CONSTANT sd6 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"000010100010011110101001";--0A27a9
CONSTANT sd7 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"000010110001010111001011";--0B15cb

CONSTANT sd8 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"000010111101001101011110";--0Bd35e
CONSTANT sd9 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"000011000101110100100101";--0C5d25
CONSTANT sd10 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"000011001011000011000100";--0Cb0c4
CONSTANT sd11 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"000011001100110011001101";--0Ccccd

CONSTANT sd12 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"000011001011000011000100";--CB0C4
CONSTANT sd13 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"000011000101110100100101";--C5D25
CONSTANT sd14 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"000010111101001101011110";--BD35E
CONSTANT sd15 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"000010110001010111001011";--B15CB

CONSTANT sd16 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"000010100010011110101001";--A27A9
CONSTANT sd17 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"000010010000110100001100";--90D0C
CONSTANT sd18 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"000001111100101011001010";--7CACA
CONSTANT sd19 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"000001100110011001100110";--66666

CONSTANT sd20 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"000001001110010111111010";--4E5FA
CONSTANT sd21 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"000000110101000000011001";--35019
CONSTANT sd22 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"000000011010101110110101";--1ABB5
CONSTANT sd23 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"000000000000000000000000";

CONSTANT sd24 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"111111100101010001001011";--FE544B
CONSTANT sd25 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"111111001010111111100111";--FCAFE7
CONSTANT sd26 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"111110110001101000000110";--FB1A06
CONSTANT sd27 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"111110011001100110011010";--F9999A

CONSTANT sd28 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"111110000011010100110110";--F83536
CONSTANT sd29 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"111101101111001011110100";--F6F2F4
CONSTANT sd30 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"111101011101100001010111";--F5D857
CONSTANT sd31 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"111101001110101000110101";--F4EA35

CONSTANT sd32 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"111101000010110010100010";--F42CA2
CONSTANT sd33 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"111100111010001011011011";--F3A2DB
CONSTANT sd34 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"111100110100111100111100";--F34F3C
CONSTANT sd35 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"111100110011001100110011";--F33333

CONSTANT sd36 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"111100110100111100111100";--F34F3C
CONSTANT sd37 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"111100111010001011011011";--F3A2DB
CONSTANT sd38 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"111101000010110010100010";--F42CA2
CONSTANT sd39 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"111101001110101000110101";--F4EA35

CONSTANT sd40 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"111101011101100001010111";--F5D857
CONSTANT sd41 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"111101101111001011110100";--F6F2F4
CONSTANT sd42 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"111110000011010100110110";--F83536
CONSTANT sd43 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"111110011001100110011010";--F9999A

CONSTANT sd44 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"111110110001101000000110";--FB1A06
CONSTANT sd45 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"111111001010111111100111";--FCAFE7
CONSTANT sd46 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"111111100101010001001011";--FE544B
CONSTANT sd47 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"000000000000000000000000";--0
-----------------------------------------




BEGIN
	
process(lrclk)
begin
		if rising_edge(lrclk) then
		sample_countA_r<=sample_countA;
		end if;
		if falling_edge(lrclk) then
			if sample_countA="101111" then --if 47 
			sample_countA<="000000";
			test<='1';
			else
			sample_countA<=sample_countA+1;
			test<='0';
			end if;
			CHA_out<=outregA;--CHA
			CHB_out<=outregB;--CHB
		--end if;
		
		
		--if falling_edge(lrclk) then

	
CASE sample_countA_r IS
	WHEN "000000" =>
		outregA(23 downto 0)<=sd0;--CHA
		outregB(23 downto 0)<=sd0;--CHB
	WHEN "000001" =>
		outregA(23 downto 0)<=sd1;--CHA
		outregB(23 downto 0)<=sd1;--CHB
		
	WHEN "000010" =>
		outregA(23 downto 0)<=sd2;--CHA
		outregB(23 downto 0)<=sd2;--CHB
	
	WHEN "000011" =>
		outregA(23 downto 0)<=sd3;--CHA
		outregB(23 downto 0)<=sd3;--CHB
	
	
	WHEN "000100" =>
		outregA(23 downto 0)<=sd4;--CHA
		outregB(23 downto 0)<=sd4;--CHB
	
	
	WHEN "000101" =>
		outregA(23 downto 0)<=sd5;--CHA
		outregB(23 downto 0)<=sd5;--CHB
		
		
	WHEN "000110" =>
		outregA(23 downto 0)<=sd6;--CHA
		outregB(23 downto 0)<=sd6;--CHB
		
	WHEN "000111" =>
		outregA(23 downto 0)<=sd7;--CHA
		outregB(23 downto 0)<=sd7;--CHB
		
	WHEN "001000" =>
		outregA(23 downto 0)<=sd8;--CHA
		outregB(23 downto 0)<=sd8;--CHB
		
	WHEN "001001" =>
		outregA(23 downto 0)<=sd9;--CHA
		outregB(23 downto 0)<=sd9;--CHB
		
	WHEN "001010" =>
		outregA(23 downto 0)<=sd10;--CHA
		outregB(23 downto 0)<=sd10;--CHB
		
	WHEN "001011" =>
		outregA(23 downto 0)<=sd11;--CHA
		outregB(23 downto 0)<=sd11;--CHB
		
	WHEN "001100" =>
		outregA(23 downto 0)<=sd12;--CHA
		outregB(23 downto 0)<=sd12;--CHB
		
	WHEN "001101" =>
		outregA(23 downto 0)<=sd13;--CHA
		outregB(23 downto 0)<=sd13;--CHB
		
	WHEN "001110" =>
		outregA(23 downto 0)<=sd14;--CHA
		outregB(23 downto 0)<=sd14;--CHB
		
	WHEN "001111" =>
		outregA(23 downto 0)<=sd15;--CHA
		outregB(23 downto 0)<=sd15;--CHB	
	
	
	WHEN "010000" =>
		outregA(23 downto 0)<=sd16;--CHA
		outregB(23 downto 0)<=sd16;--CHB	
		
		
		WHEN "010001" =>
		outregA(23 downto 0)<=sd17;--CHA
		outregB(23 downto 0)<=sd17;--CHB		
		
		
			WHEN "010010" =>
		outregA(23 downto 0)<=sd18;--CHA
		outregB(23 downto 0)<=sd18;--CHB	
		
			WHEN "010011" =>
		outregA(23 downto 0)<=sd19;--CHA
		outregB(23 downto 0)<=sd19;--CHB	
		
		
			WHEN "010100" =>
		outregA(23 downto 0)<=sd20;--CHA
		outregB(23 downto 0)<=sd20;--CHB	
		
		
			WHEN "010101" =>
		outregA(23 downto 0)<=sd21;--CHA
		outregB(23 downto 0)<=sd21;--CHB	
		
		
			WHEN "010110" =>
		outregA(23 downto 0)<=sd22;--CHA
		outregB(23 downto 0)<=sd22;--CHB	
		
		
			WHEN "010111" =>
		outregA(23 downto 0)<=sd23;--CHA
		outregB(23 downto 0)<=sd23;--CHB	
		
		
			WHEN "011000" =>
		outregA(23 downto 0)<=sd24;--CHA
		outregB(23 downto 0)<=sd24;--CHB	
		
		
			WHEN "011001" =>
		outregA(23 downto 0)<=sd25;--CHA
		outregB(23 downto 0)<=sd25;--CHB	
		
		
			WHEN "011010" =>
		outregA(23 downto 0)<=sd26;--CHA
		outregB(23 downto 0)<=sd26;--CHB	
		
		
			WHEN "011011" =>
		outregA(23 downto 0)<=sd27;--CHA
		outregB(23 downto 0)<=sd27;--CHB	
		
		
			WHEN "011100" =>
		outregA(23 downto 0)<=sd28;--CHA
		outregB(23 downto 0)<=sd28;--CHB	
			
			
			WHEN "011101" =>
		outregA(23 downto 0)<=sd29;--CHA
		outregB(23 downto 0)<=sd29;--CHB	
		
		WHEN "011110" =>
		outregA(23 downto 0)<=sd30;--CHA
		outregB(23 downto 0)<=sd30;--CHB	
		
		
		WHEN "011111" =>
		outregA(23 downto 0)<=sd31;--CHA
		outregB(23 downto 0)<=sd31;--CHB	
		
		
		WHEN "100000" =>
		outregA(23 downto 0)<=sd32;--CHA
		outregB(23 downto 0)<=sd32;--CHB	
		
		
		WHEN "100001" =>
		outregA(23 downto 0)<=sd33;--CHA
		outregB(23 downto 0)<=sd33;--CHB	
		
		
		WHEN "100010" =>
		outregA(23 downto 0)<=sd34;--CHA
		outregB(23 downto 0)<=sd34;--CHB	
		
		
				
		
		WHEN "100011" =>
		outregA(23 downto 0)<=sd35;--CHA
		outregB(23 downto 0)<=sd35;--CHB	
			
			WHEN "100100" =>
		outregA(23 downto 0)<=sd36;--CHA
		outregB(23 downto 0)<=sd36;--CHB	
		
			WHEN "100101" =>
		outregA(23 downto 0)<=sd37;--CHA
		outregB(23 downto 0)<=sd37;--CHB	
		
			WHEN "100110" =>
		outregA(23 downto 0)<=sd38;--CHA
		outregB(23 downto 0)<=sd38;--CHB	
		
			WHEN "100111" =>
		outregA(23 downto 0)<=sd39;--CHA
		outregB(23 downto 0)<=sd39;--CHB	
		
		
			WHEN "101000" =>
		outregA(23 downto 0)<=sd40;--CHA
		outregB(23 downto 0)<=sd40;--CHB	
		
			WHEN "101001" =>
		outregA(23 downto 0)<=sd41;--CHA
		outregB(23 downto 0)<=sd41;--CHB	
		
			WHEN "101010" =>
		outregA(23 downto 0)<=sd42;--CHA
		outregB(23 downto 0)<=sd42;--CHB	
		
			WHEN "101011" =>
		outregA(23 downto 0)<=sd43;--CHA
		outregB(23 downto 0)<=sd43;--CHB	
		
			WHEN "101100" =>
		outregA(23 downto 0)<=sd44;--CHA
		outregB(23 downto 0)<=sd44;--CHB	
		
			WHEN "101101" =>
		outregA(23 downto 0)<=sd45;--CHA
		outregB(23 downto 0)<=sd45;--CHB	
		
			WHEN "101110" =>
		outregA(23 downto 0)<=sd46;--CHA
		outregB(23 downto 0)<=sd46;--CHB	
		
			WHEN "101111" =>
		outregA(23 downto 0)<=sd47;--CHA
		outregB(23 downto 0)<=sd47;--CHB	
		
		
	WHEN OTHERS =>
	
		outregA(23 downto 0)<=x"000000";--CHA
		outregB(23 downto 0)<=x"000000";--CHB
END CASE;
end if;
end process;

process(sclk,lrclk,load)
begin

---generate load pulse for outreg	
			if falling_edge(lrclk) THEN
		 	load<='1';
			end if;	
		
			if lrclk='1' then
			reset1<='0';
			elsif rising_edge(sclk) and load='1' THEN
		 	reset1<='1';
			end if;
			
			if reset1='1' then
			load<='0';
			end if;
-----------------------------------------


		if load='1' then
		shiftout(63)<='0';
		shiftout(62 downto 39)<=outregA;--CHA
		shiftout(38)<='0';
		shiftout(37)<='0';
		shiftout(36)<='0';
		shiftout(35)<=tcb_flag;
		shiftout(34)<='0';
		shiftout(33)<='0';
		shiftout(32)<='0';
		
		shiftout(31)<='0';
		shiftout(30 downto 7) <=outregB;--CHB
		shiftout(6)<='0';
		shiftout(5)<='0';
		shiftout(4)<='0';
		shiftout(3)<='0';
		shiftout(2)<='0';
		shiftout(1)<='0';
		shiftout(0)<='0';
	
	
	
		elsif rising_edge(sclk) then
		shiftout(63 downto 1)<=shiftout(62 downto 0);
		
		end if;
		I2S_out	<=shiftout(63);--(shiftout(63) and not A_off and not lrclk) or
					 --(shiftout(63) and not B_off and  lrclk);
		if rising_edge(sclk) then		
			lrclk_out<=lrclk;		
		end if;
end process;
sclk_out<=not sclk;

end;
