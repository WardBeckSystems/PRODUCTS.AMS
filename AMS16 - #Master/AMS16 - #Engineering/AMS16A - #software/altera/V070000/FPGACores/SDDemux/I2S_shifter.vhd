LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY I2S_shifter IS
		PORT(
		shift_data_A 		: in STD_LOGIC_VECTOR(29 DOWNTO 0);
		shift_data_b 		: in STD_LOGIC_VECTOR(29 DOWNTO 0);
		audio_data_out		: out	STD_LOGIC;
		FSYNCH				: in	STD_LOGIC;
		shift_count_reset  	: in STD_LOGIC;
		SCLK				: in	STD_LOGIC);
		
END I2S_shifter;

ARCHITECTURE a OF I2S_shifter IS
		signal shifter  : STD_LOGIC_VECTOR(63 DOWNTO 0);
		signal shift_count  : STD_LOGIC_VECTOR(5 DOWNTO 0);
		
		begin
	process (FSYNCH)
		BEGIN
		IF falling_edge(FSYNCH)THEN
		shifter(31)<='0';--I2S offset
		shifter(30 DOWNTO 26)<=shift_data_A(4 downto 0);--bits 19 .. 15
		shifter(25 DOWNTO 17)<=shift_data_A(18 downto 10);--bits 14 .. 6
		shifter(16 DOWNTO 11)<=shift_data_A(28 downto 23);--bits 5 .. 0
		shifter(10 DOWNTO 0)<="00000000000";--I2S 0 fill
		
		shifter(63)<='0';--I2S offset
		shifter(62 DOWNTO 58)<=shift_data_B(4 downto 0);--bits 19 .. 15
		shifter(57 DOWNTO 49)<=shift_data_B(18 downto 10);--bits 14 .. 6
		shifter(48 DOWNTO 43)<=shift_data_B(28 downto 23);--bits 5 .. 0
		shifter(42 DOWNTO 32)<="00000000000";--I2S 0 fill
		
	end if;
	end process;
	
	process (SCLK)
		BEGIN
		if falling_edge(SCLK) THEN
			case shift_count is
				when "000000" => audio_data_out<=shifter(31);
				when "000001" => audio_data_out<=shifter(30);
				when "000010" => audio_data_out<=shifter(29);
				when "000011" => audio_data_out<=shifter(28);
				when "000100" => audio_data_out<=shifter(27);
				when "000101" => audio_data_out<=shifter(26);
				when "000110" => audio_data_out<=shifter(25);
				when "000111" => audio_data_out<=shifter(24);
				when "001000" => audio_data_out<=shifter(23);
				when "001001" => audio_data_out<=shifter(22);
				when "001010" => audio_data_out<=shifter(21);
				when "001011" => audio_data_out<=shifter(20);
				when "001100" => audio_data_out<=shifter(19);
				when "001101" => audio_data_out<=shifter(18);
				when "001110" => audio_data_out<=shifter(17);
				when "001111" => audio_data_out<=shifter(16);
				when "010000" => audio_data_out<=shifter(15);
				when "010001" => audio_data_out<=shifter(14);
				when "010010" => audio_data_out<=shifter(13);
				when "010011" => audio_data_out<=shifter(12);
				when "010100" => audio_data_out<=shifter(11);
				when "010101" => audio_data_out<=shifter(10);
				when "010110" => audio_data_out<=shifter(9);
				when "010111" => audio_data_out<=shifter(8);
				when "011000" => audio_data_out<=shifter(7);
				
				
				when "100000" => audio_data_out<=shifter(31+32);
				when "100001" => audio_data_out<=shifter(30+32);
				when "100010" => audio_data_out<=shifter(29+32);
				when "100011" => audio_data_out<=shifter(28+32);
				when "100100" => audio_data_out<=shifter(27+32);
				when "100101" => audio_data_out<=shifter(26+32);
				when "100110" => audio_data_out<=shifter(25+32);
				when "100111" => audio_data_out<=shifter(24+32);
				when "101000" => audio_data_out<=shifter(23+32);
				when "101001" => audio_data_out<=shifter(22+32);
				when "101010" => audio_data_out<=shifter(21+32);
				when "101011" => audio_data_out<=shifter(20+32);
				when "101100" => audio_data_out<=shifter(19+32);
				when "101101" => audio_data_out<=shifter(18+32);
				when "101110" => audio_data_out<=shifter(17+32);
				when "101111" => audio_data_out<=shifter(16+32);
				when "110000" => audio_data_out<=shifter(15+32);
				when "110001" => audio_data_out<=shifter(14+32);
				when "110010" => audio_data_out<=shifter(13+32);
				when "110011" => audio_data_out<=shifter(12+32);
				when "110100" => audio_data_out<=shifter(11+32);
				when "110101" => audio_data_out<=shifter(10+32);
				when "110110" => audio_data_out<=shifter(9+32);
				when "110111" => audio_data_out<=shifter(8+32);
				when "111000" => audio_data_out<=shifter(7+32);
				
				when others => audio_data_out<='0';
			end case;
			
			
			end if; 
	end process;
	process (SCLK)
		BEGIN
	if rising_edge(SCLK) THEN
				if shift_count_reset<='1' then
					 shift_count<="000000";
					end if;
			  		--end case;
				shift_count<=shift_count+1;
				end if; 
	end process;
END a;
