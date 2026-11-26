LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;
--parallel to serial for cat 552 in dsp left justified mode
ENTITY par_ser_lj IS
		PORT(
		data					: out	STD_LOGIC;
		lrclk_out				: out	STD_LOGIC;
		sclk_out				: out	STD_LOGIC;
		lrclk					: in	STD_LOGIC;
		sclk					: in	STD_LOGIC;
		audio1					: in	STD_LOGIC_VECTOR(23 DOWNTO 0);
		audio2					: in	STD_LOGIC_VECTOR(23 DOWNTO 0));
		--reset					: in	STD_LOGIC);
		
END par_ser_lj;

ARCHITECTURE a OF par_ser_lj IS
	signal audio_out_latch	:STD_LOGIC_VECTOR(63 DOWNTO 0);
	signal audio_buffer		:STD_LOGIC_VECTOR(63 DOWNTO 0);
	signal reset1		:STD_LOGIC;
	signal reset2		:STD_LOGIC;
	signal reset3		:STD_LOGIC;
	signal lrclk_1		:STD_LOGIC;
	
BEGIN
	process (sclk,lrclk)
	BEGIN
			
		if rising_edge(lrclk) THEN
			
		audio_buffer(63 downto 40)<=audio1;
		audio_buffer(31 downto 8)<=audio2;
		audio_buffer(39 downto 32)<="00000000";
		audio_buffer(7 downto 0)<="00000000";	
			
		end if;
		
		if reset3='1' then
		reset1<='0';
		elsif falling_edge(lrclk) then
		reset1<='1';
		end if;
		
		if rising_edge(sclk) THEN
		reset2<=reset1;
		lrclk_1<=not lrclk;
		lrclk_out<=lrclk_1;
		end if;
		
		if falling_edge(sclk) THEN
		reset3<=reset2;
		end if;
		
		if reset1='1' then
		audio_out_latch<=audio_buffer;
		elsif rising_edge(sclk) THEN
		data<=audio_out_latch(63);
		audio_out_latch(63 DOWNTO 1)<=audio_out_latch(62 DOWNTO 0);
		end if;
		
		end process;
	
	sclk_out<=sclk;
	
END a;	