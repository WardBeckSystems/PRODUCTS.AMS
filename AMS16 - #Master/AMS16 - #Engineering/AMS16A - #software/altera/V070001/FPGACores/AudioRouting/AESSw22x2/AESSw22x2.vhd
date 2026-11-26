LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

-- 			Name: 	AES11x1PairsSelector
-- 	 Description: 	11 AES input pair selector synchronous to parallel clock input on falling edge
-- 	  Created By:	Peter Lo
--			Date:	June 7, 2010
--	   Revisions:


ENTITY switch22x2 IS
		PORT(
		in0			: in	STD_LOGIC;
		in1			: in	STD_LOGIC;
		in2			: in	STD_LOGIC;
		in3			: in	STD_LOGIC;
		in4			: in	STD_LOGIC;
		in5			: in	STD_LOGIC;
		in6			: in	STD_LOGIC;
		in7			: in	STD_LOGIC;
		in8			: in	STD_LOGIC;
		in9			: in	STD_LOGIC;
		in10			: in	STD_LOGIC;
		in11			: in	STD_LOGIC;
		in12			: in	STD_LOGIC;
		in13			: in	STD_LOGIC;
		in14			: in	STD_LOGIC;
		in15			: in	STD_LOGIC;
		in16			: in	STD_LOGIC;
		in17			: in	STD_LOGIC;
		in18			: in	STD_LOGIC;
		in19			: in	STD_LOGIC;
		in20			: in	STD_LOGIC;
		in21			: in	STD_LOGIC;
		
		pclkin		: in	STD_LOGIC;	-- parallel data clock
				
		sel			: in	STD_LOGIC_VECTOR(3 DOWNTO 0); -- input select switch (000 - 
		
		out0		: out	STD_LOGIC;
		out1		: out	STD_LOGIC);
		
END switch22x2;

ARCHITECTURE a OF switch22x2 IS

	
BEGIN
	PROCESS (pclkin)
	BEGIN
		
		if falling_edge(pclkin) THEN
			case (sel) is
					when "0000" => 
						out0 <= in0;
						out1 <= in1;
						
					when "0001" =>
						out0 <= in2;
						out1 <= in3;
						
					when "0010" =>
						out0 <= in4;
						out1 <= in5;
					
					when "0011" =>
						out0 <= in6;
						out1 <= in7;
		
					when "0100" =>
						out0 <= in8;
						out1 <= in9;
						
					when "0101" =>
						out0 <= in10;
						out1 <= in11;
					
					when "0110" =>
						out0 <= in12;
						out1 <= in13;
						
					when "0111" =>
						out0 <= in14;
						out1 <= in15;
						
					when "1000" =>
						out0 <= in16;
						out1 <= in17;
						
					when "1001" =>
						out0 <= in18;
						out1 <= in19;
						
					when others =>
						out0 <= in20;
						out1 <= in21;
						
			end case;
		end if;
	end process;	
END a;	