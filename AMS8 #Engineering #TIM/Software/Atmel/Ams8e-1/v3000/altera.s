	.module altera.c
	.area text(rom, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v3000\altera.c
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v3000\altera.c
_pALTERA13::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v3000\altera.c
	.dbsym e pALTERA13 _pALTERA13 c
	.area text(rom, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v3000\altera.c
	.dbfunc e write_data _write_data fV
;              i -> R20
;       data_out -> R16
	.even
_write_data::
	st -y,R20
	.dbline -1
	.dbline 41
; //#include <iom128v.h>
; #include <iom128v.h>
; #include <macros.h>
; #include "common.h"
; #include "altera.h"
; 
; unsigned char read_data(void);//read byte from altera , used by altera read
; unsigned char read_data1(void);//read byte from altera , used by altera read
; unsigned char read_data2(void);//read byte from altera , used by altera read
; void write_data(unsigned char data_out);
; void ALTERA_RESET(unsigned int delay);
; void ALTERA_read_write(void);
; //unsigned char ALTERA_read_write_data(unsigned char data_out);
; 
; //unsigned char ALTERA_BUFFER_out[ALTERA_BUFFER], ALTERA_BUFFER_in[ALTERA_BUFFER];
; //unsigned int error_checker = 0;
; //unsigned char error0 = 1;
; unsigned char ALTERA1, ALTERA2, ALTERA3, ALTERA4, ALTERA5, ALTERA6;
; unsigned char ALTERA7, ALTERA8, ALTERA9, ALTERA10, ALTERA11, ALTERA12;
; unsigned char ALTERA13, ALTERA14, ALTERA15, ALTERA16, ALTERA17, ALTERA18;
; 
; unsigned char pALTERA13 = 0x00;
; 
; /**************************************************************
; void ALTERA_RESET(unsigned int delay)
; {
;  
;  ALTERA_RESET_PORT |= altera_reset;	   	 // altera in reset
;  
;  while (delay != 0){
;   WDR();
;   delay--;
;   }
;  
;   ALTERA_RESET_PORT &= ~altera_reset;	// altera out of reset
; }
; 
; /*****************************************************************/
; // call this routine to write data  
; void write_data(unsigned char data_out)
; {
	.dbline 44
;  unsigned char i;
;  
;  ALTERA_CLOCK1_LOW;		  	  	  // have clock low
	cbi 0x15,2
	.dbline 46
;  
;  for (i=0;i<BIT_COUNTER;i++) 	  			  //BIT COUNTER = 8
	clr R20
	xjmp L5
L2:
	.dbline 47
;  {
	.dbline 48
;   if ((data_out & BIT7) == 0)
	sbrc R16,7
	rjmp L6
X0:
	.dbline 49
;   	 ALTERA_DATA_WRITE_LOW;		   	      // send 0 for data
	cbi 0x1b,7
	xjmp L7
L6:
	.dbline 51
;   else
;   	 ALTERA_DATA_WRITE_HIGH;			  // send 1 for data
	sbi 0x1b,7
L7:
	.dbline 53
;   
;   data_out = data_out << 1;	 	  // left shift 1 place
	lsl R16
	.dbline 55
; 
;   ALTERA_CLOCK1_HIGH;
	sbi 0x15,2
	.dbline 56
;   ALTERA_CLOCK1_LOW;
	cbi 0x15,2
	.dbline 57
;  }
L3:
	.dbline 46
	inc R20
L5:
	.dbline 46
	cpi R20,8
	brlo L2
X1:
	.dbline -2
L1:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r i 20 c
	.dbsym r data_out 16 c
	.dbend
	.dbfunc e read_data1 _read_data1 fc
;              i -> R18
;        data_in -> R16
	.even
_read_data1::
	.dbline -1
	.dbline 88
; }
; #ifdef ALTERA1_read
; /*****************************************************************/
; // call this routine to read data  
; unsigned char read_data(void)
; {
;  unsigned char i,data_in;
; 
;  ALTERA_CLOCK1_LOW;		  	 // have clock low
;  data_in = 0;			  	 // reset the data register
;  
;  for (i=0;i<BIT_COUNTER;i++) 			 // BIT_COUNTER = 8 
;  {
;   ALTERA_CLOCK1_HIGH; 		// CLOCK HIGH
;   ALTERA_CLOCK1_LOW;	 		// CLOCK LOW
;   
;   data_in = data_in << 1;	 // left shift 1 place
;   
;   if ((DATA_READ) == 0) 
;   	 data_in &= ~BIT0;	  	 // read 0 for data
;   else
;   	 data_in |= BIT0;	  	 // read 1 for data
;  }
;  return data_in;
; }
; #endif
; #ifdef ALTERA2_read
; /*****************************************************************/
; // call this routine to read data  
; unsigned char read_data1(void)
; {
	.dbline 91
;  unsigned char i,data_in;
; 
;  ALTERA_CLOCK1_LOW;		  	 // have clock low
	cbi 0x15,2
	.dbline 92
;  data_in = 0;			  	 // reset the data register
	clr R16
	.dbline 94
;  
;  for (i=0;i<BIT_COUNTER;i++) 			 // BIT_COUNTER = 8 
	clr R18
	xjmp L12
L9:
	.dbline 95
;  {
	.dbline 96
;   ALTERA_CLOCK1_HIGH; 		// CLOCK HIGH
	sbi 0x15,2
	.dbline 97
;   ALTERA_CLOCK1_LOW;	 		// CLOCK LOW
	cbi 0x15,2
	.dbline 99
;   
;   data_in = data_in << 1;	 // left shift 1 place
	lsl R16
	.dbline 101
;   
;   if ((DATA_READ1) == 0) 
	lds R2,99
	sbrc R2,1
	rjmp L13
X2:
	.dbline 102
;   	 data_in &= ~BIT0;	  	 // read 0 for data
	andi R16,254
	xjmp L14
L13:
	.dbline 104
;   else
;   	 data_in |= BIT0;	  	 // read 1 for data
	ori R16,1
L14:
	.dbline 105
;  }
L10:
	.dbline 94
	inc R18
L12:
	.dbline 94
	cpi R18,8
	brlo L9
X3:
	.dbline 106
;  return data_in;
	.dbline -2
L8:
	.dbline 0 ; func end
	ret
	.dbsym r i 18 c
	.dbsym r data_in 16 c
	.dbend
	.dbfunc e ALTERA_read _ALTERA_read fV
	.even
_ALTERA_read::
	st -y,R10
	.dbline -1
	.dbline 179
; }
; #endif
; #ifdef ALTERA3_read
; /*****************************************************************/
; // call this routine to read data  
; unsigned char read_data2(void)
; {
;  unsigned char i,data_in;
; 
;  ALTERA_CLOCK1_LOW;		  	 // have clock low
;  data_in = 0;			  	 // reset the data register
;  
;  for (i=0;i<BIT_COUNTER;i++) 			 // BIT_COUNTER = 8 
;  {
;   ALTERA_CLOCK1_HIGH; 		// CLOCK HIGH
;   ALTERA_CLOCK1_LOW;	 		// CLOCK LOW
;   
;   data_in = data_in << 1;	 // left shift 1 place
;   
;   if ((DATA_READ2) == 0) 
;   	 data_in &= ~BIT0;	  	 // read 0 for data
;   else
;   	 data_in |= BIT0;	  	 // read 1 for data
;  }
;  return data_in;
; }
; #endif
; /*****************************************************************
; // This is a multi byte write routine to the ALTERA that also reads
; // data at the same time from the ALTERA.
; 
; void ALTERA_read_write(void)
; {
;  unsigned char index = 0;
;  
;  //ALTERA_CLOCK_HIGH;		  	  	  // have clock high
;  //ALTERA_FSYNCH_LOW;
;  //ALTERA_CLOCK_LOW;		  	  	  // have clock high
;  //ALTERA_CLOCK_HIGH;		  	  	  // have clock high
;  
;  while (index < ALTERA_BUFFER){
;  	   ALTERA_BUFFER_in[index] = ALTERA_read_write_data(ALTERA_BUFFER_out[index]);
;  	   index++;
; 	   }
;  
;  ALTERA_FSYNCH_HIGH;
;  
; }
; /******************************************************************/
;  // call this routine to reads the ALTERA data
;  // 18 BYTES of data
;  // ALTERA 1-6 are for the first group of audio
;  
;  // ALTERA 1-4 are audio sample counts
;  // ALTERA 5 
;  // ALTERA 6 is alignment check
;  
;  // ALTERA 7-12 are for the second group of audio
;  
;  // ALTERA 7-10 are audio sample counts
;  // ALTERA 11 
;  // ALTERA 12 is alignment check
;  
;  // ALTERA 13-18 aux
;  
;  // ALTERA 13 is the DIP SWITCH settings
;  // ALTERA 14-16 
;  // ALTERA 17 
;  // ALTERA 18 is alignment check
;  
;  
; void ALTERA_read(void)
; {
	.dbline 196
; #ifdef ALTERA1_read
;  
;  STROBE_READ_LOW;
;  STROBE_READ_HIGH;
;  STROBE_READ_LOW;
;  
;  ALTERA1 = read_data();
;  ALTERA2 = read_data();
;  ALTERA3 = read_data();
;  ALTERA4 = read_data();
;  ALTERA5 = read_data();
;  ALTERA6 = read_data();
;  
; #endif
; #ifdef ALTERA2_read
;  
;  STROBE_READ_LOW;
	cbi 0x15,3
	.dbline 197
;  STROBE_READ_HIGH;
	sbi 0x15,3
	.dbline 198
;  STROBE_READ_LOW;
	cbi 0x15,3
	.dbline 200
;  
;  ALTERA7 = read_data1();
	xcall _read_data1
	sts _ALTERA7,R16
	.dbline 201
;  ALTERA8 = read_data1();
	xcall _read_data1
	sts _ALTERA8,R16
	.dbline 202
;  ALTERA9 = read_data1();
	xcall _read_data1
	mov R10,R16
	sts _ALTERA9,R10
	.dbline 203
;  ALTERA10 = read_data1();
	xcall _read_data1
	mov R10,R16
	sts _ALTERA10,R10
	.dbline 204
;  ALTERA11 = read_data1();
	xcall _read_data1
	mov R10,R16
	sts _ALTERA11,R10
	.dbline 205
;  ALTERA12 = read_data1();
	xcall _read_data1
	mov R10,R16
	sts _ALTERA12,R10
	.dbline -2
L15:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v3000\altera.c
_ALTERA18::
	.blkb 1
	.dbsym e ALTERA18 _ALTERA18 c
_ALTERA17::
	.blkb 1
	.dbsym e ALTERA17 _ALTERA17 c
_ALTERA16::
	.blkb 1
	.dbsym e ALTERA16 _ALTERA16 c
_ALTERA15::
	.blkb 1
	.dbsym e ALTERA15 _ALTERA15 c
_ALTERA14::
	.blkb 1
	.dbsym e ALTERA14 _ALTERA14 c
_ALTERA13::
	.blkb 1
	.dbsym e ALTERA13 _ALTERA13 c
_ALTERA12::
	.blkb 1
	.dbsym e ALTERA12 _ALTERA12 c
_ALTERA11::
	.blkb 1
	.dbsym e ALTERA11 _ALTERA11 c
_ALTERA10::
	.blkb 1
	.dbsym e ALTERA10 _ALTERA10 c
_ALTERA9::
	.blkb 1
	.dbsym e ALTERA9 _ALTERA9 c
_ALTERA8::
	.blkb 1
	.dbsym e ALTERA8 _ALTERA8 c
_ALTERA7::
	.blkb 1
	.dbsym e ALTERA7 _ALTERA7 c
_ALTERA6::
	.blkb 1
	.dbsym e ALTERA6 _ALTERA6 c
_ALTERA5::
	.blkb 1
	.dbsym e ALTERA5 _ALTERA5 c
_ALTERA4::
	.blkb 1
	.dbsym e ALTERA4 _ALTERA4 c
_ALTERA3::
	.blkb 1
	.dbsym e ALTERA3 _ALTERA3 c
_ALTERA2::
	.blkb 1
	.dbsym e ALTERA2 _ALTERA2 c
_ALTERA1::
	.blkb 1
	.dbsym e ALTERA1 _ALTERA1 c
; #endif
; #ifdef ALTERA3_read
;  
;  STROBE_READ_LOW;
;  STROBE_READ_HIGH;
;  STROBE_READ_LOW;
;  
;  ALTERA13 = read_data2();
;  ALTERA14 = read_data2();
;  ALTERA15 = read_data2();
;  ALTERA16 = read_data2();
;  ALTERA17 = read_data2();
;  ALTERA18 = read_data2();
; #endif
;  
; }
; /*****************************************************************
; // Call this routine to write data to the ALTERA one bit at a time.
; // The number of bit shifted in are limited by constant BIT_COUNTER.
; // MSB is shifted out first.
; // e.g. write_data(DIP_SWITCHES);
;  
; unsigned char ALTERA_read_write_data(unsigned char data_out)
; {
;  unsigned char i, data_in = 0;
;  
;  ALTERA_FSYNCH_LOW;
;  ALTERA_CLOCK_LOW;		  	  	  // have clock low
;   
;  for (i = 0; i < BIT_COUNTER; i++) 	  //BIT COUNTER = 8
;  {
;   if ((data_out & BIT7) == 0)
;   	 ALTERA_WRITE_LOW;		   	  // send 0 for data
;   else
;   	 ALTERA_WRITE_HIGH;			  // send 1 for data
;   
;   data_out = data_out << 1;	 	  // left shift 1 place
;   
;   ALTERA_CLOCK_HIGH;
;    
;   data_in = data_in << 1;	 	  // left shift 1 place
;   
;   if ((ALTERA_DATA_READ) != 0)
;   	 data_in |= BIT0;  	 		  // received 1 for data
;   else
;   	 data_in &= ~BIT0;			  // received 0 for data
;   
;   ALTERA_CLOCK_LOW;
;   
;   
;    }
; 
;  return data_in;
; }
; */
