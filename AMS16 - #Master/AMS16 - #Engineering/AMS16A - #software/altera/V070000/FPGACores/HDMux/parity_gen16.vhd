LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY parity_gen16 IS
		PORT(
		audio1x				: in	STD_LOGIC_VECTOR(23 DOWNTO 0);
		audio2				: in	STD_LOGIC_VECTOR(23 DOWNTO 0);
		audio3				: in	STD_LOGIC_VECTOR(23 DOWNTO 0);
		audio4				: in	STD_LOGIC_VECTOR(23 DOWNTO 0);
		audio5				: in	STD_LOGIC_VECTOR(23 DOWNTO 0);
		audio6				: in	STD_LOGIC_VECTOR(23 DOWNTO 0);
		audio7				: in	STD_LOGIC_VECTOR(23 DOWNTO 0);
		audio8				: in	STD_LOGIC_VECTOR(23 DOWNTO 0);
		
		audio9				: in	STD_LOGIC_VECTOR(23 DOWNTO 0);
		audio10				: in	STD_LOGIC_VECTOR(23 DOWNTO 0);
		audio11				: in	STD_LOGIC_VECTOR(23 DOWNTO 0);	
		audio12				: in	STD_LOGIC_VECTOR(23 DOWNTO 0);
		audio13				: in	STD_LOGIC_VECTOR(23 DOWNTO 0);
		audio14				: in	STD_LOGIC_VECTOR(23 DOWNTO 0);
		audio15				: in	STD_LOGIC_VECTOR(23 DOWNTO 0);
		audio16				: in	STD_LOGIC_VECTOR(23 DOWNTO 0);
		
		
		c1					: in	STD_LOGIC;
		u1					: in	STD_LOGIC;
		v1					: in	STD_LOGIC;
		parity1				: out	STD_LOGIC;
		parity2				: out	STD_LOGIC;
		parity3				: out	STD_LOGIC;
		parity4				: out	STD_LOGIC;
		parity5				: out	STD_LOGIC;
		parity6				: out	STD_LOGIC;
		parity7				: out	STD_LOGIC;
		parity8				: out	STD_LOGIC;
		parity9				: out	STD_LOGIC;
		parity10				: out	STD_LOGIC;
		parity11				: out	STD_LOGIC;
		parity12				: out	STD_LOGIC;
		parity13				: out	STD_LOGIC;
		parity14				: out	STD_LOGIC;
		parity15				: out	STD_LOGIC;
		parity16				: out	STD_LOGIC
			
		
		);
		
END parity_gen16;

ARCHITECTURE a OF parity_gen16 IS
	
	
BEGIN
	
parity1<=		(
	(
	((audio1x(23) xor audio1x(22)) xor (audio1x(21) xor audio1x(20)))
	xor
	((audio1x(19) xor audio1x(18)) xor(audio1x(17) xor audio1x(16)))
	)
	xor
	(
	((audio1x(15) xor audio1x(14)) xor (audio1x(13) xor audio1x(12)))
	xor
	((audio1x(11) xor audio1x(10)) xor (audio1x(9) xor audio1x(8)))
	)
	)
	xor
	(
	((audio1x(7) xor audio1x(6)) xor (audio1x(5) xor audio1x(4)))
	xor
	((audio1x(3) xor audio1x(2)) xor (audio1x(1) xor audio1x(0)))
	)
	xor
	((c1 xor u1) xor v1)
			;
	
		
parity2<=		(
	(
	((audio2(23) xor audio2(22)) xor (audio2(21) xor audio2(20)))
	xor
	((audio2(19) xor audio2(18)) xor(audio2(17) xor audio2(16)))
	)
	xor
	(
	((audio2(15) xor audio2(14)) xor (audio2(13) xor audio2(12)))
	xor
	((audio2(11) xor audio2(10)) xor (audio2(9) xor audio2(8)))
	)
	)
	xor
	(
	((audio2(7) xor audio2(6)) xor (audio2(5) xor audio2(4)))
	xor
	((audio2(3) xor audio2(2)) xor (audio2(1) xor audio2(0)))
	)
	xor
	((c1 xor u1) xor v1)
			;
			
			
parity3<=		(
	(
	((audio3(23) xor audio3(22)) xor (audio3(21) xor audio3(20)))
	xor
	((audio3(19) xor audio3(18)) xor(audio3(17) xor audio3(16)))
	)
	xor
	(
	((audio3(15) xor audio3(14)) xor (audio3(13) xor audio3(12)))
	xor
	((audio3(11) xor audio3(10)) xor (audio3(9) xor audio3(8)))
	)
	)
	xor
	(
	((audio3(7) xor audio3(6)) xor (audio3(5) xor audio3(4)))
	xor
	((audio3(3) xor audio3(2)) xor (audio3(1) xor audio3(0)))
	)
	xor
	((c1 xor u1) xor v1)
			;		
			
parity4<=		(
	(
	((audio4(23) xor audio4(22)) xor (audio4(21) xor audio4(20)))
	xor
	((audio4(19) xor audio4(18)) xor(audio4(17) xor audio4(16)))
	)
	xor
	(
	((audio4(15) xor audio4(14)) xor (audio4(13) xor audio4(12)))
	xor
	((audio4(11) xor audio4(10)) xor (audio4(9) xor audio4(8)))
	)
	)
	xor
	(
	((audio4(7) xor audio4(6)) xor (audio4(5) xor audio4(4)))
	xor
	((audio4(3) xor audio4(2)) xor (audio4(1) xor audio4(0)))
	)
	xor
	((c1 xor u1) xor v1)
			;					
			
parity5<=		(
	(
	((audio5(23) xor audio5(22)) xor (audio5(21) xor audio5(20)))
	xor
	((audio5(19) xor audio5(18)) xor(audio5(17) xor audio5(16)))
	)
	xor
	(
	((audio5(15) xor audio5(14)) xor (audio5(13) xor audio5(12)))
	xor
	((audio5(11) xor audio5(10)) xor (audio5(9) xor audio5(8)))
	)
	)
	xor
	(
	((audio5(7) xor audio5(6)) xor (audio5(5) xor audio5(4)))
	xor
	((audio5(3) xor audio5(2)) xor (audio5(1) xor audio5(0)))
	)
	xor
	((c1 xor u1) xor v1)
			;			
			
			
				
parity6<=		(
	(
	((audio6(23) xor audio6(22)) xor (audio6(21) xor audio6(20)))
	xor
	((audio6(19) xor audio6(18)) xor(audio6(17) xor audio6(16)))
	)
	xor
	(
	((audio6(15) xor audio6(14)) xor (audio6(13) xor audio6(12)))
	xor
	((audio6(11) xor audio6(10)) xor (audio6(9) xor audio6(8)))
	)
	)
	xor
	(
	((audio6(7) xor audio6(6)) xor (audio6(5) xor audio6(4)))
	xor
	((audio6(3) xor audio6(2)) xor (audio6(1) xor audio6(0)))
	)
	xor
	((c1 xor u1) xor v1)
			;					
			
			
				
parity7<=		(
	(
	((audio7(23) xor audio7(22)) xor (audio7(21) xor audio7(20)))
	xor
	((audio7(19) xor audio7(18)) xor(audio7(17) xor audio7(16)))
	)
	xor
	(
	((audio7(15) xor audio7(14)) xor (audio7(13) xor audio7(12)))
	xor
	((audio7(11) xor audio7(10)) xor (audio7(9) xor audio7(8)))
	)
	)
	xor
	(
	((audio7(7) xor audio7(6)) xor (audio7(5) xor audio7(4)))
	xor
	((audio7(3) xor audio7(2)) xor (audio7(1) xor audio7(0)))
	)
	xor
	((c1 xor u1) xor v1)
			;				
			
				
parity8<=		(
	(
	((audio8(23) xor audio8(22)) xor (audio8(21) xor audio8(20)))
	xor
	((audio8(19) xor audio8(18)) xor(audio8(17) xor audio8(16)))
	)
	xor
	(
	((audio8(15) xor audio8(14)) xor (audio8(13) xor audio8(12)))
	xor
	((audio8(11) xor audio8(10)) xor (audio8(9) xor audio8(8)))
	)
	)
	xor
	(
	((audio8(7) xor audio8(6)) xor (audio8(5) xor audio8(4)))
	xor
	((audio8(3) xor audio8(2)) xor (audio8(1) xor audio8(0)))
	)
	xor
	((c1 xor u1) xor v1)
			;						
	
				
parity9<=		(
	(
	((audio9(23) xor audio9(22)) xor (audio9(21) xor audio9(20)))
	xor
	((audio9(19) xor audio9(18)) xor(audio9(17) xor audio9(16)))
	)
	xor
	(
	((audio9(15) xor audio9(14)) xor (audio9(13) xor audio9(12)))
	xor
	((audio9(11) xor audio9(10)) xor (audio9(9) xor audio9(8)))
	)
	)
	xor
	(
	((audio9(7) xor audio9(6)) xor (audio9(5) xor audio9(4)))
	xor
	((audio9(3) xor audio9(2)) xor (audio9(1) xor audio9(0)))
	)
	xor
	((c1 xor u1) xor v1)
			;				
		
			
parity10<=		(
	(
	((audio10(23) xor audio10(22)) xor (audio10(21) xor audio10(20)))
	xor
	((audio10(19) xor audio10(18)) xor(audio10(17) xor audio10(16)))
	)
	xor
	(
	((audio10(15) xor audio10(14)) xor (audio10(13) xor audio10(12)))
	xor
	((audio10(11) xor audio10(10)) xor (audio10(9) xor audio10(8)))
	)
	)
	xor
	(
	((audio10(7) xor audio10(6)) xor (audio10(5) xor audio10(4)))
	xor
	((audio10(3) xor audio10(2)) xor (audio10(1) xor audio10(0)))
	)
	xor
	((c1 xor u1) xor v1)
			;						
		
			
			
parity11<=		(
	(
	((audio11(23) xor audio11(22)) xor (audio11(21) xor audio11(20)))
	xor
	((audio11(19) xor audio11(18)) xor(audio11(17) xor audio11(16)))
	)
	xor
	(
	((audio11(15) xor audio11(14)) xor (audio11(13) xor audio11(12)))
	xor
	((audio11(11) xor audio11(10)) xor (audio11(9) xor audio11(8)))
	)
	)
	xor
	(
	((audio11(7) xor audio11(6)) xor (audio11(5) xor audio11(4)))
	xor
	((audio11(3) xor audio11(2)) xor (audio11(1) xor audio11(0)))
	)
	xor
	((c1 xor u1) xor v1)
			;						
		
			
parity12<=		(
	(
	((audio12(23) xor audio12(22)) xor (audio12(21) xor audio12(20)))
	xor
	((audio12(19) xor audio12(18)) xor(audio12(17) xor audio12(16)))
	)
	xor
	(
	((audio12(15) xor audio12(14)) xor (audio12(13) xor audio12(12)))
	xor
	((audio12(11) xor audio12(10)) xor (audio12(9) xor audio12(8)))
	)
	)
	xor
	(
	((audio12(7) xor audio12(6)) xor (audio12(5) xor audio12(4)))
	xor
	((audio12(3) xor audio12(2)) xor (audio12(1) xor audio12(0)))
	)
	xor
	((c1 xor u1) xor v1)
			;			
			
			
				
			
parity13<=		(
	(
	((audio13(23) xor audio13(22)) xor (audio13(21) xor audio13(20)))
	xor
	((audio13(19) xor audio13(18)) xor(audio13(17) xor audio13(16)))
	)
	xor
	(
	((audio13(15) xor audio13(14)) xor (audio13(13) xor audio13(12)))
	xor
	((audio13(11) xor audio13(10)) xor (audio13(9) xor audio13(8)))
	)
	)
	xor
	(
	((audio13(7) xor audio13(6)) xor (audio13(5) xor audio13(4)))
	xor
	((audio13(3) xor audio13(2)) xor (audio13(1) xor audio13(0)))
	)
	xor
	((c1 xor u1) xor v1)
			;
			
					
			
parity14<=		(
	(
	((audio14(23) xor audio14(22)) xor (audio14(21) xor audio14(20)))
	xor
	((audio14(19) xor audio14(18)) xor(audio14(17) xor audio14(16)))
	)
	xor
	(
	((audio14(15) xor audio14(14)) xor (audio14(13) xor audio14(12)))
	xor
	((audio14(11) xor audio14(10)) xor (audio14(9) xor audio14(8)))
	)
	)
	xor
	(
	((audio14(7) xor audio14(6)) xor (audio14(5) xor audio14(4)))
	xor
	((audio14(3) xor audio14(2)) xor (audio14(1) xor audio14(0)))
	)
	xor
	((c1 xor u1) xor v1)
			;						
				
parity15<=		(
	(
	((audio15(23) xor audio15(22)) xor (audio15(21) xor audio15(20)))
	xor
	((audio15(19) xor audio15(18)) xor(audio15(17) xor audio15(16)))
	)
	xor
	(
	((audio15(15) xor audio15(14)) xor (audio15(13) xor audio15(12)))
	xor
	((audio15(11) xor audio15(10)) xor (audio15(9) xor audio15(8)))
	)
	)
	xor
	(
	((audio15(7) xor audio15(6)) xor (audio15(5) xor audio15(4)))
	xor
	((audio15(3) xor audio15(2)) xor (audio15(1) xor audio15(0)))
	)
	xor
	((c1 xor u1) xor v1)
			;				
			
			
			
						
parity16<=		(
	(
	((audio16(23) xor audio16(22)) xor (audio16(21) xor audio16(20)))
	xor
	((audio16(19) xor audio16(18)) xor(audio16(17) xor audio16(16)))
	)
	xor
	(
	((audio16(15) xor audio16(14)) xor (audio16(13) xor audio16(12)))
	xor
	((audio16(11) xor audio16(10)) xor (audio16(9) xor audio16(8)))
	)
	)
	xor
	(
	((audio16(7) xor audio16(6)) xor (audio16(5) xor audio16(4)))
	xor
	((audio16(3) xor audio16(2)) xor (audio16(1) xor audio16(0)))
	)
	xor
	((c1 xor u1) xor v1)
			;																
END a;	