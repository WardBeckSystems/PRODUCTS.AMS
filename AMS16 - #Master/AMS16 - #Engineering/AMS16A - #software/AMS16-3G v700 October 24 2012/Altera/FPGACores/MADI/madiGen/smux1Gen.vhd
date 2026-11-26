-----------------------------------------------------------------------------
-- Desc: Converts audio data from I64 MADI interface module to I2S format  --
--			I64 interface module provides 8 parallel data pins each with 		--
--			8 channels of 32 bit audio + aux.  therefore; mclk = 256 fsync		--
--																									--
--																									--
--  Rev:		Peter Lo July 5, 2012 Created												--
----------------------------------------------------------------------------- 

LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY smux1Gen IS
PORT
(

	smux1_mclk		: in	STD_LOGIC;
	smux1_fsync		: in	STD_LOGIC;
	smux1_data1		: out	STD_LOGIC;
	smux1_data2		: out STD_LOGIC;
	smux1_data3		: out STD_LOGIC;
	smux1_data4		: out STD_LOGIC;
	
	smux1_mclk_out			: out	STD_LOGIC;
	smux1_fsync_out		: out	STD_LOGIC;
	
	start_flag_out			: out STD_LOGIC;
	
	
	
	toggle		  : out STD_LOGIC;
	smux1_counter : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);	
	test1out : out std_logic;
	test2out : out std_logic;
	test3out : out std_logic
	
);
  
END smux1Gen;

ARCHITECTURE a OF smux1Gen IS

    SIGNAL smux1_pfsync   : STD_LOGIC:='0' ; 
	 SIGNAL start_flag	  : STD_LOGIC:='0';
	 SIGNAL data_counter	  : STD_LOGIC_VECTOR(7 DOWNTO 0);
	 SIGNAL toggle_sig	  : STD_LOGIC:='0';
	 SIGNAL fsync_count	  : STD_LOGIC_VECTOR (7 DOWNTO 0);
	 signal smux1_fsync_out_sig : std_logic;
	 SIGNAL data_24bit		: std_logic_vector (23 downto 0);
	 
    BEGIN
      
		smux1_mclk_out <= smux1_mclk;
		smux1_counter (7 downto 0) <= data_counter (7 downto 0);
		
		process (smux1_mclk)		
		BEGIN
			if rising_edge(smux1_mclk) then --rising edge smux1_mclk
--				if (fsync_count(7 downto 0) = "11111111") then
--					
--					data_counter <= "000000000";
--					fsync_count (7 downto 0) <= "00000000";
--					smux1_fsync_out_sig <= '0';
--					smux1_data1 <= '0';
--					
--				elsif (data_counter (8 downto 0) = "000000101") then
--					data_counter <= data_counter +1;
--					fsync_count <= fsync_count +1;
--					smux1_data1 <= '1';
--
--				
--				elsif (fsync_count( 7 downto 0) = "01111111") then
--					fsync_count <= fsync_count +1;
--					smux1_fsync_out_sig <= '1';
--					data_counter <= data_counter +1;
--					smux1_data1 <= data_counter(3);
--					
--				
--				else
--				
--					data_counter <= data_counter +1;
--					fsync_count <= fsync_count +1;
--					smux1_data1 <= data_counter(3);
--				
--				end if;
				
				-- fsync pulse falls
				if (data_counter (7 downto 0) = X"FF") then
					data_counter <= X"00";
					smux1_fsync_out_sig <= '0';
					smux1_data1<= '1';
				
				-- fsync pulse to rise
				elsif (data_counter (7 downto 0) = X"7F") then
					data_counter <= data_counter +1;
					smux1_fsync_out_sig <= '1';
					smux1_data1 <= '1';
				
				-- data count between 0 - 3 (data bit)
				elsif ((data_counter (7 downto 0) <= X"03")) then
					data_counter <= data_counter +1; 
					smux1_data1 <= '1';
					data_24bit (23 downto 0) <= X"000001";
				
				-- data count between 28 - 35 (data bits)
				elsif ((data_counter >= X"1C") and (data_counter <= X"23")) then
					data_counter <= data_counter +1;
					smux1_data1 <= '1';
					data_24bit (23 downto 0) <= X"000002";
				
				-- datacount between 60 - 67
				elsif ((data_counter >= X"3C") and (data_counter <=X"43")) then
					data_counter <= data_counter +1;
					smux1_data1 <= '1';
					data_24bit (23 downto 0) <= X"000003";
				
				-- datacount between 92 - 99
				elsif ((data_counter >= X"5C") and (data_counter <=X"63")) then
					data_counter <= data_counter +1;
					smux1_data1 <= '1';
					data_24bit (23 downto 0) <= X"000004";
				
				-- datacount between 124 - 131
				elsif ((data_counter >= X"7C") and (data_counter <=X"83")) then
					data_counter <= data_counter +1;
					smux1_data1 <= '1';
					data_24bit (23 downto 0) <= X"000005";
				
				-- datacount between 156 - 163
				elsif ((data_counter >= X"9c") and (data_counter <=X"A3")) then
					data_counter <= data_counter +1;
					smux1_data1 <= '1';
					data_24bit (23 downto 0) <= X"000006";
				
				-- datacount between 188 - 195
				elsif ((data_counter >= X"BC") and (data_counter <=X"C3")) then
					data_counter <= data_counter +1;
					smux1_data1 <= '1';
					data_24bit (23 downto 0) <= X"000007";
				
				-- datacount between 220 - 227
				elsif ((data_counter >= X"DC") and (data_counter <=X"E3")) then
					data_counter <= data_counter +1;
					smux1_data1 <= '1';
					data_24bit (23 downto 0) <= X"000008";
					
				-- datacount between 252 - 255
				elsif ((data_counter >= X"FC") and (data_counter <=X"FE")) then
					data_counter <= data_counter +1;
					smux1_data1 <= '1';
					data_24bit (23 downto 0) <= X"000009";
				
				else
					smux1_data1 <= data_24bit (23);
					data_24bit (23 downto 1) <= data_24bit (22 downto 0);
					data_counter <= data_counter +1;
				
				
				end if;
				
				smux1_fsync_out <= smux1_fsync_out_sig;
				
				
			end if;	
   
		end process;
  
END a; 

