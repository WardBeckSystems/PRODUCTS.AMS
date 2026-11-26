#include "common.h"
#include "altera.h"

unsigned char read_data(void);//read byte from altera , used by altera read
unsigned char read_data1(void);//read byte from altera , used by altera read
unsigned char read_data2(void);//read byte from altera , used by altera read
void write_data(unsigned char data_out);
void ALTERA_RESET(unsigned int delay);
void ALTERA_read_write(void);
unsigned char ALTERA_read_write_data(unsigned char data_out);

unsigned char ALTERA_BUFFER_out[ALTERA_BUFFER], ALTERA_BUFFER_in[ALTERA_BUFFER];
//unsigned int error_checker = 0;
//unsigned char error0 = 1;
unsigned char ALTERA1, ALTERA2, ALTERA3, ALTERA4, ALTERA5, ALTERA6;
unsigned char ALTERA7, ALTERA8, ALTERA9, ALTERA10, ALTERA11, ALTERA12;
unsigned char ALTERA13, ALTERA14, ALTERA15, ALTERA16, ALTERA17, ALTERA18, ALTERA19;

unsigned char pALTERA13 = 0x00;

/**************************************************************/
void ALTERA_RESET(unsigned int delay)
{
 
 (ALTERA_RESET_PORT) |= (altera_reset);	   	 // altera in reset
 
 while (delay != 0){
  WDR();
  delay--;
  }
 
  (ALTERA_RESET_PORT) &= ~(altera_reset);	// altera out of reset
}

/*****************************************************************/
// call this routine to write data  
void write_data(unsigned char data_out)
{
 unsigned char i;
 
 ALTERA_CLOCK_LOW;		  	  	  // have clock low
 
 for (i=0;i<BIT_COUNTER;i++) 	  			  //BIT COUNTER = 8
 {
  if ((data_out & BIT7) == 0)
  	 ALTERA_DATA_WRITE_LOW;		   	      // send 0 for data
  else
  	 ALTERA_DATA_WRITE_HIGH;			  // send 1 for data
  
  data_out = data_out << 1;	 	  // left shift 1 place

  ALTERA_CLOCK_HIGH;
  ALTERA_CLOCK_LOW;
 }
}
/*****************************************************************/
// call this routine to read data  
unsigned char read_data(void)
{
 unsigned char i,data_in;

 ALTERA_CLOCK_LOW;		  	 // have clock low
 data_in = 0;			  	 // reset the data register
 
 for (i=0;i<BIT_COUNTER;i++) 			 // BIT_COUNTER = 8 
 {
  ALTERA_CLOCK_HIGH; 		// CLOCK HIGH
  ALTERA_CLOCK_LOW;	 		// CLOCK LOW
  
  data_in = data_in << 1;	 // left shift 1 place
  
  if ((DATA_READ) == 0) 
  	 data_in &= ~BIT0;	  	 // read 0 for data
  else
  	 data_in |= BIT0;	  	 // read 1 for data
 }
 return data_in;
}
/*****************************************************************/
// call this routine to read data  
unsigned char read_data1(void)
{
 unsigned char i,data_in;

 ALTERA_CLOCK_LOW;		  	 // have clock low
 data_in = 0;			  	 // reset the data register
 
 for (i=0;i<BIT_COUNTER;i++) 			 // BIT_COUNTER = 8 
 {
  ALTERA_CLOCK_HIGH; 		// CLOCK HIGH
  ALTERA_CLOCK_LOW;	 		// CLOCK LOW
  
  data_in = data_in << 1;	 // left shift 1 place
  
  if ((DATA_READ1) == 0) 
  	 data_in &= ~BIT0;	  	 // read 0 for data
  else
  	 data_in |= BIT0;	  	 // read 1 for data
 }
 return data_in;
}
/*****************************************************************/
// call this routine to read data  
unsigned char read_data2(void)
{
 unsigned char i,data_in;

 ALTERA_CLOCK_LOW;		  	 // have clock low
 data_in = 0;			  	 // reset the data register
 
 for (i=0;i<BIT_COUNTER;i++) 			 // BIT_COUNTER = 8 
 {
  ALTERA_CLOCK_HIGH; 		// CLOCK HIGH
  ALTERA_CLOCK_LOW;	 		// CLOCK LOW
  
  data_in = data_in << 1;	 // left shift 1 place
  
  if ((DATA_READ2) == 0) 
  	 data_in &= ~BIT0;	  	 // read 0 for data
  else
  	 data_in |= BIT0;	  	 // read 1 for data
 }
 return data_in;
}
/*****************************************************************/
// This is a multi byte write routine to the ALTERA that also reads
// data at the same time from the ALTERA.

void ALTERA_read_write(void)
{
 unsigned char index = 0;
 
 //ALTERA_CLOCK_HIGH;		  	  	  // have clock high
 //ALTERA_FSYNCH_LOW;
 //ALTERA_CLOCK_LOW;		  	  	  // have clock high
 //ALTERA_CLOCK_HIGH;		  	  	  // have clock high
 
 while (index < ALTERA_BUFFER){
 	   ALTERA_BUFFER_in[index] = ALTERA_read_write_data(ALTERA_BUFFER_out[index]);
 	   index++;
	   }

 ALTERA_FSYNCH_HIGH;
 index = 0;
 ALTERA_FSYNCH_LOW;

 while (index < ALTERA_BUFFER){
 	   ALTERA_BUFFER_in[index] = ALTERA_read_write_data(ALTERA_BUFFER_out[index]);
 	   index++;
	   }
 
 //ALTERA_FSYNCH_HIGH;
 
}
/******************************************************************/
 // call this routine to reads the ALTERA data
 // 18 BYTES of data
 // ALTERA 1-6 are for the first group of audio
 
 // ALTERA 1-4 are audio sample counts
 // ALTERA 5 
 // ALTERA 6 is alignment check
 
 // ALTERA 7-12 are for the second group of audio
 
 // ALTERA 7-10 are audio sample counts
 // ALTERA 11 
 // ALTERA 12 is alignment check
 
 // ALTERA 13-18 aux
 
 // ALTERA 13 is the DIP SWITCH settings
 // ALTERA 14-16 
 // ALTERA 17 
 // ALTERA 18 is alignment check
 
 
void ALTERA_read(void)
{
#ifdef ALTERA1_read
 
 STROBE_READ_LOW;
 STROBE_READ_HIGH;
 STROBE_READ_LOW;
 
 ALTERA1 = read_data();
 ALTERA2 = read_data();
 ALTERA3 = read_data();
 ALTERA4 = read_data();
 ALTERA5 = read_data();
 ALTERA6 = read_data();
 
#endif
#ifdef ALTERA2_read
 
 STROBE_READ_LOW;
 STROBE_READ_HIGH;
 STROBE_READ_LOW;
 
 ALTERA7 = read_data1();
 ALTERA8 = read_data1();
 ALTERA9 = read_data1();
 ALTERA10 = read_data1();
 ALTERA11 = read_data1();
 ALTERA12 = read_data1();
#endif
#ifdef ALTERA3_read
 
 STROBE_READ_LOW;
 STROBE_READ_HIGH;
 STROBE_READ_LOW;
 
 ALTERA13 = read_data2();
 ALTERA14 = read_data2();
 ALTERA15 = read_data2();
 ALTERA16 = read_data2();
 ALTERA17 = read_data2();
 ALTERA18 = read_data2();
 ALTERA19 = read_data2();
#endif
 
}
/*****************************************************************/
// Call this routine to write data to the ALTERA one bit at a time.
// The number of bit shifted in are limited by constant BIT_COUNTER.
// MSB is shifted out first.
// e.g. write_data(DIP_SWITCHES);
 
unsigned char ALTERA_read_write_data(unsigned char data_out)
{
 unsigned char i, data_in = 0;
 
 //ALTERA_FSYNCH_HIGH;
 ALTERA_CLOCK_LOW;		  	  	  // have clock low
  
 for (i = 0; i < BIT_COUNTER; i++) 	  //BIT COUNTER = 8
 {
  if ((data_out & BIT7) == 0)
  	 ALTERA_WRITE_LOW;		   	  // send 0 for data
  else
  	 ALTERA_WRITE_HIGH;			  // send 1 for data
  
  data_out = data_out << 1;	 	  // left shift 1 place
  
  ALTERA_CLOCK_HIGH;
  //ALTERA_FSYNCH_LOW;
   
  data_in = data_in << 1;	 	  // left shift 1 place
  
  if ((ALTERA_DATA_READ) != 0)
  	 data_in |= BIT0;  	 		  // received 1 for data
  else
  	 data_in &= ~BIT0;			  // received 0 for data
  
  ALTERA_CLOCK_LOW;
  
  
   }

 return data_in;
}

