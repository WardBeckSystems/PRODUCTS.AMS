LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
--USE ieee.std_logic_unsigned.all;

ENTITY I2S_DSP_SELECTOR IS
		PORT(
		in1				: IN	STD_LOGIC;
		in2				: IN	STD_LOGIC;
		in3				: IN	STD_LOGIC;
		in4				: IN	STD_LOGIC;
		in5dd1			: IN	STD_LOGIC;
		in6dd2			: IN	STD_LOGIC;
		in7dd3			: IN	STD_LOGIC;
		in8dd4			: IN	STD_LOGIC;
		in9ddaux		: IN	STD_LOGIC;
		CAT_552_SEL		: IN	STD_LOGIC;
		AUX_SEL			: IN	STD_LOGIC;
		out1			: out	STD_LOGIC;
		out2			: out	STD_LOGIC;
		out3			: out	STD_LOGIC;
		out4			: out	STD_LOGIC);
		
		
END I2S_DSP_SELECTOR;

ARCHITECTURE a OF I2S_DSP_SELECTOR IS
	--SIGNAL counter : STD_LOGIC_VECTOR(7 DOWNTO 0);

BEGIN
out1 <= (in1 and not CAT_552_SEL) or (in5dd1 and  CAT_552_SEL);
out2 <= (in2 and not CAT_552_SEL) or (in6dd2 and  CAT_552_SEL);
out3 <= (in3 and not CAT_552_SEL) or (in7dd3 and  CAT_552_SEL);
out4 <= (in4 and not CAT_552_SEL) or (in9ddaux and  CAT_552_SEL and AUX_SEL)or (in8dd4 and  CAT_552_SEL and not AUX_SEL);

END a;
