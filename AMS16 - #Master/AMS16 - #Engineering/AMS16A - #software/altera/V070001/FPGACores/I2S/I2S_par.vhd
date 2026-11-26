LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY I2S_par IS
		PORT(
		I2S_1 				: in STD_LOGIC;
		LRCK_IN				: in	STD_LOGIC;
		SCLK				: in	STD_LOGIC;
		LRCK_OUT			: in	STD_LOGIC;
		CH1A				: out	STD_LOGIC_VECTOR(31 DOWNTO 0);
		CH1B				: out	STD_LOGIC_VECTOR(31 DOWNTO 0)
		
		
		);
		
END I2S_par;

ARCHITECTURE a OF I2S_par IS
		signal shift_in_1  		: STD_LOGIC_VECTOR(63 DOWNTO 0);
		signal buffer1  		: STD_LOGIC_VECTOR(63 DOWNTO 0);
		signal load  			: STD_LOGIC;
		signal load_reset 		: STD_LOGIC;
		
	begin
	process (LRCK_IN,sclk,LRCK_OUT,load)
		BEGIN
			
	if rising_edge(sclk) then
		shift_in_1(0)<=I2S_1;
		shift_in_1(63 downto 1)<=shift_in_1(62 downto 0);
	end if;
	
	if load='1' then
	buffer1(63 downto 0)<=shift_in_1(63 downto 0);
	end if;
	
	if rising_edge(LRCK_OUT) then
		CH1A(31 downto 0)<=buffer1(63 downto 32);
		CH1B(31 downto 0)<=buffer1(31 downto 0);
	end if;


		---generate load pulse 
			if falling_edge(LRCK_IN) THEN
		 	load<='1';
			end if;	
		
			if LRCK_IN='1' then
			load_reset<='0';
			elsif rising_edge(sclk) and load='1' THEN
		 	load_reset<='1';
			end if;
			
			if load_reset='1' then
			load<='0';
			end if;
end process;

END a;