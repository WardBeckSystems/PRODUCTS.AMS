#include <sru.h>
#include <def21262.h>

// This function will setup the SRU Registers
void InitDAI()
{
	// Enable pull-up resistors on unused DAI pins
	* (volatile int *)DAI_PIN_PULLUP = 0xfffff;

///////////////////////////////////////////////////////////////////	
//FLAGS 10,11,12,13,14,15 

	
//Generating Code for connecting : PIN12 to FLAG10 
	SRU (HIGH, PBEN12_I); 	//DISPLAY LATCH
	SRU (FLAG10_O, DAI_PB12_I); 

//Generating Code for connecting : PIN13 to FLAG11
	SRU (HIGH, PBEN13_I); 	//SHIFT CLOCK
	SRU (FLAG11_O, DAI_PB13_I); 

//Generating Code for connecting : PIN14 to FLAG12
	SRU (HIGH, PBEN14_I); 	//SHIFT DATA
	SRU (FLAG12_O, DAI_PB14_I); 


	
//Generating Code for connecting : PIN15 to FLAG13 
	SRU (HIGH, PBEN15_I); 
	SRU (FLAG13_O,DAI_PB15_I); //~oe
	
	//Generating Code for connecting : PIN16 to FLAG14 
	SRU (LOW, PBEN16_I); 
	SRU (DAI_PB16_O, FLAG14_I); //spare

//Generating Code for connecting : PIN20 to FLAG15 
	SRU (LOW, PBEN20_I); 
	SRU (FLAG15_O, DAI_PB20_I); //FSYNCH START 
	
	
	
///////////////////////////////////////////////////////////////////
//Sport0,1,2,3 Audio TDM in/out	

//Generating Code for connecting : PIN8 to SPORT1_FS_I and (0,2,3)
	SRU (LOW, PBEN08_I); 
	SRU (DAI_PB08_O, SPORT1_FS_I); //interrupt on sport1
	SRU (DAI_PB08_O, SPORT0_FS_I); 
	SRU (DAI_PB08_O, SPORT3_FS_I); 
	SRU (DAI_PB08_O, SPORT2_FS_I); 
	
//Generating Code for connecting : PIN9 to SPORT1_CLK_I and (0,2,3)
 	SRU (LOW, PBEN09_I); 
	SRU (DAI_PB09_O, SPORT1_CLK_I); 
	SRU (DAI_PB09_O, SPORT0_CLK_I); 
	SRU (DAI_PB09_O, SPORT3_CLK_I); 
	SRU (DAI_PB09_O, SPORT2_CLK_I); 
	
	
//Generating Code for connecting : PIN10 to SPORT1_DA_I,TDM IN 1-10
	SRU (LOW, PBEN10_I); 
	SRU (DAI_PB10_O, SPORT1_DA_I); 
	
//Generating Code for connecting : PIN11 to SPORT3_DA_I,TDM IN 11-20
	SRU (LOW, PBEN11_I); 
	SRU (DAI_PB11_O, SPORT3_DA_I); 
	
		//Generating Code for connecting : SPORT0_DA_O to PIN17 ,TDM OUT 1-10
	SRU (HIGH, PBEN17_I); 
	SRU (SPORT0_DA_O,DAI_PB17_I); 		
	
	
	//Generating Code for connecting : SPORT0_DA_O to PIN17 ,TDM OUT 11-20
	SRU (HIGH, PBEN18_I); 
	SRU (SPORT2_DA_O,DAI_PB18_I); 	
				
	
//////////////////////////////////////////////////////////////////
//Sport4/5 TDM control	I/O

		
	//Generating Code for connecting : SPORT5_FS to PIN1
	SRU (LOW , PBEN01_I); 
	SRU (DAI_PB01_O,SPORT5_FS_I); 	
	SRU (DAI_PB01_O,SPORT4_FS_I); 

	//Generating Code for connecting : SPORT5_CLK to PIN2
 	SRU (LOW, PBEN02_I); 
	SRU (DAI_PB02_O,SPORT5_CLK_I); 	
	SRU (DAI_PB02_O,SPORT4_CLK_I); 
	
	//Generating Code for connecting : SPORT5_DA to PIN3
 	SRU (LOW, PBEN03_I); 
	SRU (DAI_PB03_O,SPORT5_DA_I); 	
	
		//Generating Code for connecting : SPORT4_DA to PIN4
 	SRU (HIGH, PBEN04_I); 
	SRU (SPORT4_DA_O,DAI_PB04_I); 	
	
////////////////////////////////////////////////////////////////////

	SRU (HIGH, PBEN19_I); 	//sample time flag
	
	}

