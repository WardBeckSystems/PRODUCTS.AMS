LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY test8416out IS
		PORT(
		sclk_out				: out	STD_LOGIC;
		lrclk_out				: out	STD_LOGIC;
		audio_out				: out	STD_LOGIC;
		tcb_out					: out	STD_LOGIC;
		lrclk_in				: in	STD_LOGIC;
		sclk_in					: in	STD_LOGIC;
		audio_in				: in	STD_LOGIC);
		
END test8416out;

ARCHITECTURE a OF test8416out IS
	signal shiftin	:STD_LOGIC_VECTOR(63 DOWNTO 0);
	signal audio_latch	:STD_LOGIC_VECTOR(63 DOWNTO 0);
	--signal audio1_latch	:STD_LOGIC_VECTOR(63 DOWNTO 0);
BEGIN
	process (sclk_in,lrclk_in)
	BEGIN
			
		if rising_edge(lrclk_in) THEN
			
			audio_latch<=shiftin;
		end if;	
			
		
		if rising_edge(sclk) THEN
		shiftin(63 DOWNTO 1)<=shiftin(62 DOWNTO 0);
		shiftin( 0)<=audio_in;
		end if;
	end process;
	
	sclk_out<=sclk_in;
	lrclk_out<=lrclk_in;
	audio_out<=audio_in;
	tcb_out<=audio_latch[36];
	
	
END a;	