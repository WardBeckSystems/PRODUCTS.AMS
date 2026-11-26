LIBRARY ieee  ; 
USE ieee.std_logic_1164.all  ; 
USE ieee.std_logic_unsigned.all  ; 
ENTITY smux1x4_i2sx16_tb  IS 
END ; 
 
ARCHITECTURE smux1x4_i2sx16_tb_arch OF smux1x4_i2sx16_tb IS
   COMPONENT smux1x4_i2sx16  
      PORT (

	       test_smux1_fsync: out STD_LOGIC;
	
	       smux1_mclk		: IN	STD_LOGIC;
	       smux1_fsync		: in	STD_LOGIC;
	       smux1_data1		: in	STD_LOGIC;
	       smux1_data2		: in STD_LOGIC;
	       smux1_data3		: in STD_LOGIC;
	       smux1_data4		: in STD_LOGIC;
	
	       i2s_sclk			: out	STD_LOGIC;
	       i2s_lrclk		: out	STD_LOGIC;
	
	       i2s1				: out	STD_LOGIC;
	       i2s2				: out	STD_LOGIC;
	       i2s3				: out	STD_LOGIC;
	       i2s4				: out	STD_LOGIC;
	       i2s5				: out	STD_LOGIC;
	       i2s6				: out STD_LOGIC;
	       i2s7				: out STD_LOGIC;
	       i2s8				: out STD_LOGIC;
	
	       i2s9				: out	STD_LOGIC;
	       i2s10				: out	STD_LOGIC;
	       i2s11				: out	STD_LOGIC;
	       i2s12				: out	STD_LOGIC;
	       i2s13				: out	STD_LOGIC;
	       i2s14				: out STD_LOGIC;
	       i2s15				: out STD_LOGIC;
	       i2s16				: out STD_LOGIC;
	       
	       test1out   : out STD_LOGIC;
	       test2out   : out STD_LOGIC;
	       test3out   : out STD_LOGIC;

	       sync				: out	STD_LOGIC
	     );	 
    END COMPONENT ; 
  
    SIGNAL smux1_mclk   : std_logic:='0' ; 
    SIGNAL smux1_fsync  : std_logic:='0' ;
    SIGNAL i2s_sclk     : std_logic ;
    SIGNAL i2s_lrclk    : std_logic:='0' ;
  
    SIGNAL smux1_data1  : std_logic ;
    SIGNAL smux1_data2  : std_logic;
    SIGNAL smux1_data3  : std_logic;
    SIGNAL smux1_data4  : std_logic;
    SIGNAL i2s1         : std_logic:='0';
    SIGNAL divider_counter : std_logic_vector (7 downto 0):=(others =>'0');
    SIGNAL pflag        : std_logic_vector (7 downto 0):=(others =>'0');
    SIGNAL flag         : std_logic_vector (7 downto 0):=(others =>'0');
    SIGNAL data_counter : std_logic_vector (7 downto 0):= (others =>'0');
    SIGNAL test1out   : std_logic:='0';
	  SIGNAL test2out   : std_logic:='0';
	  SIGNAL test3out   : std_logic:='0';


    BEGIN
      DUT  : smux1x4_i2sx16  
        PORT MAP ( 
          smux1_mclk   => smux1_mclk  ,
          smux1_fsync   => smux1_fsync  ,
          i2s_sclk   => i2s_sclk  ,
          i2s_lrclk   => i2s_lrclk  ,
          smux1_data1   => smux1_data1  ,
          smux1_data2   => smux1_data2  ,
          smux1_data3   => smux1_data3  ,
          smux1_data4   => smux1_data4  ,
          i2s1   => i2s1,
          
          test1out => test1out,
          test2out => test2out,
          test3out => test3out
        
        
        ); 

    clock_gen: PROCESS
    BEGIN
    
      wait for 40 ns; 
      smux1_mclk <= not smux1_mclk;
      smux1_fsync <= divider_counter(7);
      divider_counter <= divider_counter+1;
         
    END PROCESS clock_gen;
  
    reset_gen: PROCESS
    BEGIN
    
      --reset <= '0';
      --wait for 3 ns;
      --wait for 6 ns;
      --wait for 6 ns;
      --reset <= '1';
      wait;
      
    END PROCESS reset_gen;
    
    data_gen: PROCESS
    BEGIN
      wait for 40 ns;
      smux1_data1 <= data_counter (3);
      data_counter <= data_counter +1;
      wait for 40 ns;
    
    END PROCESS data_gen;
  
  
    smux1: PROCESS
    BEGIN
    
      wait for 3 ns; 
      -- y_data_in <= "0000000000"; --ADF1
      wait for 6 ns; 
      --y_data_in <= "1111111111"; --ADF2
      wait for 6 ns; 
      --y_data_in <= "1111111111"; --ADF3
      wait for 6 ns; 
      --y_data_in <= "1001000001"; --DID
      wait for 6 ns; 
      --y_data_in <= "0100000001"; --SDID
   
    
      wait for 3 ns;
      wait;
   
    END PROCESS smux1;
  
  
END smux1x4_i2sx16_tb_arch; 

