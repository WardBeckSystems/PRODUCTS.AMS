	.module Timer.c
	.area data(ram, con, rel)
_hour::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\TimerInterrupt\Timer.c
	.dbsym e hour _hour c
_min::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\TimerInterrupt\Timer.c
	.dbsym e min _min c
_sec::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\TimerInterrupt\Timer.c
	.dbsym e sec _sec c
_ms::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\TimerInterrupt\Timer.c
	.dbsym e ms _ms I
_backlight::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\TimerInterrupt\Timer.c
	.dbsym e backlight _backlight c
_sec_change::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\TimerInterrupt\Timer.c
	.dbsym e sec_change _sec_change c
_sec_ch2::
	.blkb 1
	.area idata
	.byte 48
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\TimerInterrupt\Timer.c
	.dbsym e sec_ch2 _sec_ch2 c
_sec_ch1::
	.blkb 1
	.area idata
	.byte 48
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\TimerInterrupt\Timer.c
	.dbsym e sec_ch1 _sec_ch1 c
_min_change::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\TimerInterrupt\Timer.c
	.dbsym e min_change _min_change c
_min_ch2::
	.blkb 1
	.area idata
	.byte 48
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\TimerInterrupt\Timer.c
	.dbsym e min_ch2 _min_ch2 c
_min_ch1::
	.blkb 1
	.area idata
	.byte 48
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\TimerInterrupt\Timer.c
	.dbsym e min_ch1 _min_ch1 c
_hour_change::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\TimerInterrupt\Timer.c
	.dbsym e hour_change _hour_change c
_hour_ch2::
	.blkb 1
	.area idata
	.byte 48
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\TimerInterrupt\Timer.c
	.dbsym e hour_ch2 _hour_ch2 c
_hour_ch1::
	.blkb 1
	.area idata
	.byte 48
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\TimerInterrupt\Timer.c
	.dbsym e hour_ch1 _hour_ch1 c
_time_of_day_ch2::
	.blkb 1
	.area idata
	.byte 65
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\TimerInterrupt\Timer.c
	.dbsym e time_of_day_ch2 _time_of_day_ch2 c
_time_of_day_ch1::
	.blkb 1
	.area idata
	.byte 77
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\TimerInterrupt\Timer.c
	.dbsym e time_of_day_ch1 _time_of_day_ch1 c
_line1::
	.blkw 1
	.area idata
	.word L1
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\TimerInterrupt\Timer.c
	.dbsym e line1 _line1 pc
_line2::
	.blkw 1
	.area idata
	.word L2
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\TimerInterrupt\Timer.c
	.dbsym e line2 _line2 pc
_line3::
	.blkw 1
	.area idata
	.word L3
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\TimerInterrupt\Timer.c
	.dbsym e line3 _line3 pc
	.area text(rom, con, rel)
	.dbfile H:\ams4e\Software\TimerInterrupt\Timer.c
	.dbfunc e wait_ms _wait_ms fV
;              i -> R20,R21
;           time -> R16,R17
	.even
_wait_ms::
	xcall push_gset1
	.dbline -1
	.dbline 110
; //This is a clock program using the ATMEL (ATMEGA128).
; //This is written in C language.
; 
; //Timer V1.00
; //July 12, 2004
; 
; 
; #include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
; #include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.
; 
; /*******************************************************************/
; /*	These are declarations of Constants 			   			   */
; /*******************************************************************/
; /* number of characters per line in display 16 CHARACTERS PLUS NULL*/
; 
; #define N 	 				 17	   
; #define COLON				 0x3A
; #define SPACE				 0x20
; #define A					 0x41
; #define M					 0x4D
; #define P					 0x50
; 
; /* offsets used for displays */
; 
; #define Volume_Offset 		 12
; #define Audio_Offset 		 2
; #define Clock_Offset		 4
; #define Com_Offset			 7
; #define Type_Offset		 	 8
; #define Video_Offset	 	 10
; #define Error_Offset	 	 12
; #define NoLock_Offset	 	 14
; 
; /* parameters for encoders and backlight and uart */
; 
; #define Volume_Max 		   100
; #define Volume_Min 		   0
; #define Audio_Status_Max   3
; #define Audio_Status_Min   0
; #define backlight_on	   5
; #define backlight_off	   5
; #define SWITCH1_DEBOUNCE   255
; #define SWITCH2_DEBOUNCE   255
; #define ENCODER_MAX		   254
; #define ENCODER_COUNTER	   20
; #define FINE_THRESHOLD	   10
; #define Communication_Counter 3000
; #define Transmit_Counter	  500
; #define Transmit_Counter1	  250
; //#define Audio_Level_Offset 119
; //#define Audio_Level_Step   1
; #define Audio_Level_Offset 0
; #define Audio_Level_Step   2.55
; #define UP				   1
; #define DOWN			   2
; 
; /*******************************************************************/
; /*	These are declarations of Variables		   	   				   */
; /*******************************************************************/
; unsigned char hour=0, min=00, sec=0, display;
; int ms = 0; //159 is equivalent to volume 30 (-18dB)
; unsigned char backlight=0, backlight_counter;
; unsigned char Timer1_interrupt, sec_flag, min_flag, hour_flag, temp;
; unsigned char BusyFlag;
; 
; unsigned char sec_change=0, sec_ch2=0x30, sec_ch1=0x30;
; unsigned char min_change=0, min_ch2=0x30, min_ch1=0x30;
; unsigned char hour_change=0, hour_ch2=0x30, hour_ch1=0x30;
; unsigned char day, time_of_day_ch2 = A, time_of_day_ch1 = M;
; char *line1 = "WARDBECK SYSTEMS";
; char *line2 = "WBS CLOCK V1.00 ";
; char *line3 = "    00:00:00    ";
; 
; /*******************************************************************/
; /*	These are declarations of the Subroutines 		 			   */
; /*	going to be used in the AMS4E				   				   */
; /*******************************************************************/
; 
; void initialization(void);
; void port_init(void);
; void timer1_init(void);
; void watchdog_init(void);
; void wait_ms(int time);
; void wait_us(int time);
; 
; 
; // these are the subroutines pertaining to the OPTREX LCD
; 
; void OPTREX_lcd_initialization(void);
; void OPTREX_lcd_display(char *data1,char *data2);
; void OPTREX_lcd_write_init(unsigned char data);
; void OPTREX_lcd_write_address(unsigned char data);
; void OPTREX_lcd_write_data(unsigned char data);
; unsigned char OPTREX_lcd_read(void);
; unsigned char OPTREX_busy_check(void);
; 
; // these are the subroutines pertaining to data translation
; 
; void duty_cycle(void);
; void update_display(void);
; unsigned char update_ms(void);
; unsigned char update_sec(unsigned char sec_change);
; unsigned char update_minute(unsigned char min_change);
; unsigned char update_hour(unsigned char hour_change);
; 
; /****************************************************************/
; /*	This section for initialization and useful subroutines  	*/
; /****************************************************************/
; void wait_ms(int time)
; {
	xjmp L6
L5:
	.dbline 113
; 	int i;
; 	
; 	while(time){
	.dbline 114
; 	 		  for(i=0;i<100;i++)
	clr R20
	clr R21
L8:
	.dbline 115
	wdr
L9:
	.dbline 114
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 114
	cpi R20,100
	ldi R30,0
	cpc R21,R30
	brlt L8
	.dbline 117
	subi R16,1
	sbci R17,0
	.dbline 118
L6:
	.dbline 113
	cpi R16,0
	cpc R16,R17
	brne L5
X0:
	.dbline -2
L4:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r i 20 I
	.dbsym r time 16 I
	.dbend
	.dbfunc e wait_us _wait_us fV
;              i -> R20,R21
;           time -> R16,R17
	.even
_wait_us::
	xcall push_gset1
	.dbline -1
	.dbline 123
; 			  	  WDR();		  // this loop equals one ms
; 	 		  
; 			  --time;
; 			  }
; 			  
; }	 
; /*************************************************************/
; void wait_us(int time)
; {
	xjmp L14
L13:
	.dbline 126
; 	int i;
; 	
; 	while(time){
	.dbline 127
; 	 		  for(i=0;i<=1;i++)
	clr R20
	clr R21
L16:
	.dbline 128
	wdr
L17:
	.dbline 127
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 127
	ldi R24,1
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge L16
	.dbline 130
	subi R16,1
	sbci R17,0
	.dbline 131
L14:
	.dbline 126
	cpi R16,0
	cpc R16,R17
	brne L13
X1:
	.dbline -2
L12:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r i 20 I
	.dbsym r time 16 I
	.dbend
	.dbfunc e timer1_init _timer1_init fV
	.even
_timer1_init::
	.dbline -1
	.dbline 140
; 			  	  WDR();		  // this loop equals one us
; 	 		  
; 			  --time;
; 			  }
; 			  
; }	
; 
; /************************************************************/
; //TIMER1 initialisation - prescale:1
; // desired value: 1mSec
; // actual value:  1.000mSec (0.0%)
; void timer1_init(void)
; {
	.dbline 141
;  TCCR1B = 0x00; //stop
	clr R2
	out 0x2e,R2
	.dbline 142
;  TCNT1H = 0xEC; //setup
	ldi R24,236
	out 0x2d,R24
	.dbline 143
;  TCNT1L = 0xCD;
	ldi R24,205
	out 0x2c,R24
	.dbline 144
;  OCR1AH = 0x13;
	ldi R24,19
	out 0x2b,R24
	.dbline 145
;  OCR1AL = 0x33;
	ldi R24,51
	out 0x2a,R24
	.dbline 146
;  OCR1BH = 0x13;
	ldi R24,19
	out 0x29,R24
	.dbline 147
;  OCR1BL = 0x33;
	ldi R24,51
	out 0x28,R24
	.dbline 148
;  OCR1CH = 0x13;
	ldi R24,19
	sts 121,R24
	.dbline 149
;  OCR1CL = 0x33;
	ldi R24,51
	sts 120,R24
	.dbline 150
;  ICR1H  = 0x13;
	ldi R24,19
	out 0x27,R24
	.dbline 151
;  ICR1L  = 0x33;
	ldi R24,51
	out 0x26,R24
	.dbline 152
;  TCCR1A = 0x00;
	out 0x2f,R2
	.dbline 153
;  TCCR1B = 0x01; //start Timer
	ldi R24,1
	out 0x2e,R24
	.dbline -2
L20:
	.dbline 0 ; func end
	ret
	.dbend
	.area vector(rom, abs)
	.org 56
	jmp _timer1_ovf_isr
	.area text(rom, con, rel)
	.dbfile H:\ams4e\Software\TimerInterrupt\Timer.c
	.dbfunc e timer1_ovf_isr _timer1_ovf_isr fV
	.even
_timer1_ovf_isr::
	st -y,R24
	st -y,R25
	in R24,0x3f
	st -y,R24
	.dbline -1
	.dbline 158
; }
; 
; #pragma interrupt_handler timer1_ovf_isr:15
; void timer1_ovf_isr(void)
; {
	.dbline 163
;  //TIMER1 has overflowed
;  //use counter for interrupt occurence incase multiple interrupts occur before
;  //decision making process
;  
;  Timer1_interrupt++;
	lds R24,_Timer1_interrupt
	subi R24,255    ; addi 1
	sts _Timer1_interrupt,R24
	.dbline 164
;  TCNT1H = 0xEC; //reload counter high value
	ldi R24,236
	out 0x2d,R24
	.dbline 165
;  TCNT1L = 0xCD; //reload counter low value
	ldi R24,205
	out 0x2c,R24
	.dbline -2
L21:
	ld R24,y+
	out 0x3f,R24
	ld R25,y+
	ld R24,y+
	.dbline 0 ; func end
	reti
	.dbend
	.dbfunc e initialization _initialization fV
	.even
_initialization::
	.dbline -1
	.dbline 170
; }
; 
; /****************************************************************/
; void initialization(void)
; {
	.dbline 174
; 	 //call this routine to initialise all peripherals
; 	 //stop errant interrupts until set up
;  	 
; 	 CLI(); 	   			  //disable all interrupts
	cli
	.dbline 175
;  	 XDIV  = 0x00; 			  //xtal divider
	clr R2
	out 0x3c,R2
	.dbline 176
;  	 XMCRA = 0x00; 			  //external memory
	sts 109,R2
	.dbline 177
;  	 port_init();
	xcall _port_init
	.dbline 178
;  	 watchdog_init();
	xcall _watchdog_init
	.dbline 179
; 	 timer1_init();
	xcall _timer1_init
	.dbline 181
; 
;  	 MCUCR = 0x00;
	clr R2
	out 0x35,R2
	.dbline 182
; 	 MCUCSR = 0x00;	 		  //JTAG enabled
	out 0x34,R2
	.dbline 183
; 	 EICRA = 0x00; 	 		  //extended ext ints
	sts 106,R2
	.dbline 184
;  	 EICRB = 0x00; 	 		  //extended ext ints
	out 0x3a,R2
	.dbline 185
;  	 EIMSK = 0x00;
	out 0x39,R2
	.dbline 186
;  	 TIMSK = 0x04; 			  //timer interrupt sources
	ldi R24,4
	out 0x37,R24
	.dbline 187
;  	 ETIMSK = 0x00; 		  //extended timer interrupt sources
	sts 125,R2
	.dbline 188
;  	 SEI();   				  //re-enable interrupts
	sei
	.dbline 192
; 
;  	 //all peripherals are now initialised
; 	 
; 	 OPTREX_lcd_initialization();
	xcall _OPTREX_lcd_initialization
	.dbline -2
L22:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e port_init _port_init fV
	.even
_port_init::
	.dbline -1
	.dbline 200
; 	 
; 	 // now the OPTREX is initialized
; 	 
; }
; /****************************************************************/
; 
; void port_init(void)
; {
	.dbline 202
; 
;  PORTA = 0xFF;
	ldi R24,255
	out 0x1b,R24
	.dbline 203
;  DDRA  = 0xFF;		//all outputs
	out 0x1a,R24
	.dbline 204
;  PORTB = 0xFF;
	out 0x18,R24
	.dbline 205
;  DDRB  = 0xFF;		//msb outputs
	out 0x17,R24
	.dbline 206
;  PORTC = 0xFF; 		//m103 output only
	out 0x15,R24
	.dbline 207
;  DDRC  = 0x00;
	clr R2
	out 0x14,R2
	.dbline 208
;  PORTD = 0xFF;		
	out 0x12,R24
	.dbline 209
;  DDRD  = 0x04;		//RX0 is bit 2
	ldi R24,4
	out 0x11,R24
	.dbline 210
;  PORTE = 0xFF;
	ldi R24,255
	out 0x3,R24
	.dbline 211
;  DDRE  = 0x01;		//RX1 is bit 0
	ldi R24,1
	out 0x2,R24
	.dbline 212
;  PORTF = 0xFF;
	ldi R24,255
	sts 98,R24
	.dbline 213
;  DDRF  = 0xFF;
	sts 97,R24
	.dbline 214
;  PORTG = 0x1F;
	ldi R24,31
	sts 101,R24
	.dbline 215
;  DDRG  = 0xFF;
	ldi R24,255
	sts 100,R24
	.dbline -2
L23:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e watchdog_init _watchdog_init fV
	.even
_watchdog_init::
	.dbline -1
	.dbline 224
;  
; }
; 
; /****************************************************************/
; //Watchdog initialisation
; // prescale: 16K cycles
; 
; void watchdog_init(void)
; {
	.dbline 225
;  	 WDR(); 				//this prevents a timeout on enabling
	wdr
	.dbline 226
;  	 WDTCR = 0x08; 			//WATCHDOG ENABLED - dont forget to issue WDRs
	ldi R24,8
	out 0x21,R24
	.dbline -2
L24:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e OPTREX_lcd_initialization _OPTREX_lcd_initialization fV
	.even
_OPTREX_lcd_initialization::
	.dbline -1
	.dbline 231
; }
; 
; /****************************************************************/
; void OPTREX_lcd_initialization(void)
; {
	.dbline 232
; 	 DDRA  = 0x00;		//ALL OUTPUTS
	clr R2
	out 0x1a,R2
	.dbline 234
; 	 //DDRA  = 0xFF;		//ALL OUTPUTS
; 	 PORTB &= ~0x10;	// allow for the display backlight
	cbi 0x18,4
	.dbline 237
; 	 
;  	 // wait 25 ms
; 	 wait_ms(25);
	ldi R16,25
	ldi R17,0
	xcall _wait_ms
	.dbline 239
; 	 // Function set command RS=0, R/W=0, data=001110xx
; 	 OPTREX_lcd_write_init(0x30);	 //DL=1, N=1, F=0
	ldi R16,48
	xcall _OPTREX_lcd_write_init
	.dbline 241
; 	 // wait 25 ms
; 	 wait_ms(25);
	ldi R16,25
	ldi R17,0
	xcall _wait_ms
	.dbline 243
; 	 // Function set command RS=0, R/W=0, data=001110xx
; 	 OPTREX_lcd_write_init(0x30);	 //DL=1, N=1, F=0
	ldi R16,48
	xcall _OPTREX_lcd_write_init
	.dbline 245
; 	 // wait 25ms
; 	 wait_ms(25);
	ldi R16,25
	ldi R17,0
	xcall _wait_ms
	.dbline 247
; 	 // Function set command RS=0, R/W=0, data=001110xx
; 	 OPTREX_lcd_write_init(0x30); 	 //DL=1, N=1, F=0
	ldi R16,48
	xcall _OPTREX_lcd_write_init
	.dbline 248
; 	 OPTREX_lcd_write_address(0x38);	 //DL=1, N=1, F=0
	ldi R16,56
	xcall _OPTREX_lcd_write_address
	.dbline 249
; 	 OPTREX_lcd_write_address(0x08);	 //display off
	ldi R16,8
	xcall _OPTREX_lcd_write_address
	.dbline 250
; 	 OPTREX_lcd_write_address(0x01);	 //clear display
	ldi R16,1
	xcall _OPTREX_lcd_write_address
	.dbline 251
; 	 OPTREX_lcd_write_address(0x06);	 //increment address and shift cursor to right as writing to RAM
	ldi R16,6
	xcall _OPTREX_lcd_write_address
	.dbline 252
; 	 OPTREX_lcd_write_address(0x0C);	 //display on, no cursor, no blinking
	ldi R16,12
	xcall _OPTREX_lcd_write_address
	.dbline -2
L25:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e OPTREX_lcd_display _OPTREX_lcd_display fV
;          data2 -> R20,R21
;          data1 -> R22,R23
	.even
_OPTREX_lcd_display::
	xcall push_gset2
	movw R20,R18
	movw R22,R16
	.dbline -1
	.dbline 267
; }
; 
; /*	 OPTREX_lcd_write_address(0x38);	 //DL=1, N=1, F=0
; 	 OPTREX_lcd_write_address(0x08);	 //display off
; 	 OPTREX_lcd_write_address(0x01);	 //clear display
; 	 OPTREX_lcd_write_address(0x06);	 //increment address and shift cursor to right as writing to RAM
; 	 OPTREX_lcd_write_address(0x0C);	 //display on, no cursor, no blinking
; }
; /**** THIS IS THE END OF THE INITIALIZATION SUBROUTINES *********/
; 
; /****************************************************************/
; /*	This is the section for the OPTREX display subroutines  */
; /****************************************************************/
; void OPTREX_lcd_display(char *data1,char *data2)
; {
	xjmp L28
L27:
	.dbline 270
	.dbline 271
	movw R30,R22
	ldd R16,z+0
	xcall _OPTREX_lcd_write_data
	.dbline 272
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 273
L28:
	.dbline 270
; 	// insert lcd_display here
; 	 
; 	 while (*data1) {
	movw R30,R22
	ldd R2,z+0
	tst R2
	brne L27
	.dbline 275
; 	 	 OPTREX_lcd_write_data(*data1);			  //write to DD RAM
; 		 ++data1;
; 		 }
; 		 
; 	 OPTREX_lcd_write_address(0xC0);				  //set cursor to 2nd line
	ldi R16,192
	xcall _OPTREX_lcd_write_address
	xjmp L31
L30:
	.dbline 277
	.dbline 278
	movw R30,R20
	ldd R16,z+0
	xcall _OPTREX_lcd_write_data
	.dbline 279
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 280
L31:
	.dbline 277
; 	 	 
; 	 while (*data2){
	movw R30,R20
	ldd R2,z+0
	tst R2
	brne L30
	.dbline 282
; 	 	 OPTREX_lcd_write_data(*data2);			  //write to DD RAM
; 		 ++data2;
; 		 }
; 		 	 
; 	 OPTREX_lcd_write_address(0x80);				  //return to original position
	ldi R16,128
	xcall _OPTREX_lcd_write_address
	.dbline -2
L26:
	xcall pop_gset2
	.dbline 0 ; func end
	ret
	.dbsym r data2 20 pc
	.dbsym r data1 22 pc
	.dbend
	.dbfunc e OPTREX_lcd_write_init _OPTREX_lcd_write_init fV
;           data -> R16
	.even
_OPTREX_lcd_write_init::
	.dbline -1
	.dbline 287
; }
; 	 
; /***************************************************************/
; void OPTREX_lcd_write_init(unsigned char data)
; {
	.dbline 290
;  // cannot check BF in this command
;  
;  	 PORTB = 0x00;	   // RS=0, R/W=0
	clr R2
	out 0x18,R2
	.dbline 292
; 	 
; 	 PORTA = data;	   //PORTA = data for lcd
	out 0x1b,R16
	.dbline 293
; 	 PORTB = 0x20;	   // E=1
	ldi R24,32
	out 0x18,R24
	.dbline 295
; 	 
; 	 _NOP();
	nop
	.dbline 296
; 	 _NOP();
	nop
	.dbline 298
; 	 
; 	 PORTB = 0x00;	   // E=0
	out 0x18,R2
	.dbline -2
L33:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e OPTREX_lcd_write_address _OPTREX_lcd_write_address fV
;           data -> R20
	.even
_OPTREX_lcd_write_address::
	xcall push_gset1
	mov R20,R16
	.dbline -1
	.dbline 303
; 	 
; }
; /***************************************************************/
; void OPTREX_lcd_write_address(unsigned char data)
; {
	.dbline 304
;  	 BusyFlag = OPTREX_busy_check();
	xcall _OPTREX_busy_check
	sts _BusyFlag,R16
	xjmp L36
L35:
	.dbline 306
	.dbline 307
	wdr
	.dbline 308
	xcall _OPTREX_busy_check
	sts _BusyFlag,R16
	.dbline 309
L36:
	.dbline 306
; 	 
; 	 while (BusyFlag == 1){
	lds R24,_BusyFlag
	cpi R24,1
	breq L35
	.dbline 311
; 	 	   WDR();
; 		   BusyFlag = OPTREX_busy_check();
; 		   }
; 		   	 
; 	 PORTB = 0x00;	   // RS=0, R/W=0
	clr R2
	out 0x18,R2
	.dbline 313
; 	 
; 	 PORTA = data;	   //PORTA = data for lcd
	out 0x1b,R20
	.dbline 315
; 	 
; 	 PORTB = 0x20;	   // E=1
	ldi R24,32
	out 0x18,R24
	.dbline 316
; 	 _NOP();
	nop
	.dbline 317
; 	 _NOP();
	nop
	.dbline 318
; 	 PORTB = 0x00;	   // E=0
	out 0x18,R2
	.dbline -2
L34:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r data 20 c
	.dbend
	.dbfunc e OPTREX_lcd_write_data _OPTREX_lcd_write_data fV
;           data -> R20
	.even
_OPTREX_lcd_write_data::
	xcall push_gset1
	mov R20,R16
	.dbline -1
	.dbline 323
; 	    
; }
; /***************************************************************/
; void OPTREX_lcd_write_data(unsigned char data)
; {
	.dbline 324
;  	 BusyFlag = OPTREX_busy_check();
	xcall _OPTREX_busy_check
	sts _BusyFlag,R16
	xjmp L40
L39:
	.dbline 326
	.dbline 327
	wdr
	.dbline 328
	xcall _OPTREX_busy_check
	sts _BusyFlag,R16
	.dbline 329
L40:
	.dbline 326
	lds R24,_BusyFlag
	cpi R24,1
	breq L39
	.dbline 331
	tst R24
	brne L42
	.dbline 331
	.dbline 332
	ldi R24,128
	out 0x18,R24
	.dbline 334
	out 0x1b,R20
	.dbline 336
	ldi R24,160
	out 0x18,R24
	.dbline 337
	nop
	.dbline 338
	nop
	.dbline 339
	ldi R24,128
	out 0x18,R24
	.dbline 341
L42:
	.dbline -2
L38:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r data 20 c
	.dbend
	.dbfunc e OPTREX_lcd_read _OPTREX_lcd_read fc
;           data -> R16
	.even
_OPTREX_lcd_read::
	.dbline -1
	.dbline 347
; 	 
; 	 while (BusyFlag == 1){
; 	 	   WDR();
; 		   BusyFlag = OPTREX_busy_check();
; 		   }
; 	 
;  	 if (BusyFlag == 0){
; 	 	PORTB = 0x80;	   // R/W=0,RS=1
; 		
; 		PORTA = data;	   //PORTA = data for lcd
; 
; 		PORTB = 0xA0;	   // E=1
; 	    _NOP();
; 		_NOP();	 
; 	    PORTB = 0x80;	   // E=0
;         
; 		}
; 
; }
; 
; /***************************************************************/
; unsigned char OPTREX_lcd_read(void)
; {
	.dbline 350
;  unsigned char data;
;  
;  	 PORTB = 0x40;	   // RS=0, R/W=1
	ldi R24,64
	out 0x18,R24
	.dbline 351
; 	 PORTB = 0x60;	   // E=1
	ldi R24,96
	out 0x18,R24
	.dbline 353
; 	 
; 	 data = PINA;	   // PINA = data from lcd
	in R16,0x19
	.dbline 355
; 	 
; 	 PORTB = 0x40;	   // E=0
	ldi R24,64
	out 0x18,R24
	.dbline 357
; 	 
; 	 return data;
	.dbline -2
L44:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e OPTREX_busy_check _OPTREX_busy_check fc
;             BF -> R16
;              i -> R16
	.even
_OPTREX_busy_check::
	.dbline -1
	.dbline 361
; }
; /***************************************************************/
; unsigned char OPTREX_busy_check(void)
; {
	.dbline 364
;  unsigned char i, BF;
;  
;  	 DDRA = 0x00;		  // for pinA,7
	clr R2
	out 0x1a,R2
	.dbline 366
; 	 
; 	 PORTB = 0x40;	   	   // RS=0, R/W=1
	ldi R24,64
	out 0x18,R24
	.dbline 367
; 	 PORTB = 0x60;	   	   // E=1
	ldi R24,96
	out 0x18,R24
	.dbline 369
; 
; 	 _NOP();
	nop
	.dbline 370
; 	 _NOP();
	nop
	.dbline 371
; 	 i = PINA;		   	   // PINA = data from lcd including BF
	in R16,0x19
	.dbline 373
; 	 
; 	 PORTB = 0x40;	   	   // E=0
	ldi R24,64
	out 0x18,R24
	.dbline 375
; 	 
; 	 if ((i & 0x80) == 0)
	sbrc R16,7
	rjmp L46
	.dbline 376
; 	 	   BF = 0;
	clr R16
	xjmp L47
L46:
	.dbline 378
; 	 else
; 	 	   BF = 1;
	ldi R16,1
L47:
	.dbline 380
; 
; 	 DDRA = 0xFF;  	   	 //portA = outputs
	ldi R24,255
	out 0x1a,R24
	.dbline 382
; 	 
;  return BF;
	.dbline -2
L45:
	.dbline 0 ; func end
	ret
	.dbsym r BF 16 c
	.dbsym r i 16 c
	.dbend
	.dbfunc e update_ms _update_ms fc
;     sec_change -> R16
	.even
_update_ms::
	.dbline -1
	.dbline 391
; }
; /*** THIS IS THE END OF THE OPTREX LCD DISPLAY SUBROUTINES ******/
; 
; 
; /*************************************************************/
; /*	This is section is for AMS4E specific subroutines    */
; /*************************************************************/
; unsigned char update_ms(void)
; {
	.dbline 392
;  unsigned char sec_change = 0;
	clr R16
	.dbline 394
;  
;  if (Timer1_interrupt != 0){
	lds R2,_Timer1_interrupt
	tst R2
	breq L49
	.dbline 394
	.dbline 395
;  	Timer1_interrupt--;	 	//decrement the Timer1_interrupt counter, acknowledged interrupt
	mov R24,R2
	subi R24,1
	sts _Timer1_interrupt,R24
	.dbline 396
; 	if (ms == 999){
	lds R24,_ms
	lds R25,_ms+1
	cpi R24,231
	ldi R30,3
	cpc R25,R30
	brne L51
	.dbline 396
	.dbline 397
; 	   ms = 0;
	clr R2
	clr R3
	sts _ms+1,R3
	sts _ms,R2
	.dbline 398
; 	   sec_change = 1;		//change the seconds value
	ldi R16,1
	.dbline 399
; 	   }
	xjmp L52
L51:
	.dbline 401
; 	else
; 	   ms++;
	lds R24,_ms
	lds R25,_ms+1
	adiw R24,1
	sts _ms+1,R25
	sts _ms,R24
L52:
	.dbline 402
; 	}
L49:
	.dbline 403
;  return sec_change;
	.dbline -2
L48:
	.dbline 0 ; func end
	ret
	.dbsym r sec_change 16 c
	.dbend
	.dbfunc e update_sec _update_sec fc
;     min_change -> R20
;     sec_change -> R16
	.even
_update_sec::
	xcall push_gset1
	.dbline -1
	.dbline 407
; }
; /****************************************************/
; unsigned char update_sec(unsigned char sec_change)
; {
	.dbline 408
;  unsigned char min_change = 0;
	clr R20
	.dbline 410
;  
;  if (sec_flag != 0){
	lds R2,_sec_flag
	tst R2
	breq L54
	.dbline 410
	.dbline 411
;  	sec_flag = 0;		 //acknowledged the seconds increase
	clr R2
	sts _sec_flag,R2
	.dbline 412
; 	display = 1;		 //LCD needs to be changed
	ldi R24,1
	sts _display,R24
	.dbline 413
; 	if (sec == 59){
	lds R24,_sec
	cpi R24,59
	brne L56
	.dbline 413
	.dbline 414
; 	   sec = 0;
	sts _sec,R2
	.dbline 415
; 	   min_change = 1;	 //change the minutes value
	ldi R20,1
	.dbline 416
; 	   sec_ch1 = 0x30;
	ldi R24,48
	sts _sec_ch1,R24
	.dbline 417
; 	   sec_ch2 = 0x30;
	sts _sec_ch2,R24
	.dbline 418
; 	   }
	xjmp L57
L56:
	.dbline 419
; 	else if (sec_ch1 == 0x39 && sec_ch2 != 0x35){
	lds R24,_sec_ch1
	cpi R24,57
	brne L58
	lds R24,_sec_ch2
	cpi R24,53
	breq L58
	.dbline 419
	.dbline 420
; 	   sec_ch2++;
	subi R24,255    ; addi 1
	sts _sec_ch2,R24
	.dbline 421
; 	   sec_ch1 = 0x30;
	ldi R24,48
	sts _sec_ch1,R24
	.dbline 422
; 	   sec++;
	lds R24,_sec
	subi R24,255    ; addi 1
	sts _sec,R24
	.dbline 423
; 	   }
	xjmp L59
L58:
	.dbline 424
; 	else if (sec_ch1 != 0x39){
	lds R24,_sec_ch1
	cpi R24,57
	breq L60
	.dbline 424
	.dbline 425
; 	   sec_ch1++;
	subi R24,255    ; addi 1
	sts _sec_ch1,R24
	.dbline 426
; 	   sec++;
	lds R24,_sec
	subi R24,255    ; addi 1
	sts _sec,R24
	.dbline 427
; 	   }
L60:
L59:
L57:
	.dbline 428
;  	  }
L54:
	.dbline 429
;  return min_change;
	mov R16,R20
	.dbline -2
L53:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r min_change 20 c
	.dbsym r sec_change 16 c
	.dbend
	.dbfunc e update_minute _update_minute fc
;    hour_change -> R20
;     min_change -> R16
	.even
_update_minute::
	xcall push_gset1
	.dbline -1
	.dbline 433
;  }
; /*********************************************************/
; unsigned char update_minute(unsigned char min_change)
; {
	.dbline 434
;  unsigned char hour_change=0;
	clr R20
	.dbline 436
;  
;  if (min_flag != 0){
	lds R2,_min_flag
	tst R2
	breq L63
	.dbline 436
	.dbline 437
;  	min_flag = 0;			//acknowledged the minutes increase
	clr R2
	sts _min_flag,R2
	.dbline 438
; 	display = 1;		 //LCD needs to be changed
	ldi R24,1
	sts _display,R24
	.dbline 439
; 	if (min == 59){
	lds R24,_min
	cpi R24,59
	brne L65
	.dbline 439
	.dbline 440
; 	   min = 0;
	sts _min,R2
	.dbline 441
; 	   hour_change = 1;	 //change the hour value
	ldi R20,1
	.dbline 442
; 	   min_ch1 = 0x30;
	ldi R24,48
	sts _min_ch1,R24
	.dbline 443
; 	   min_ch2 = 0x30;
	sts _min_ch2,R24
	.dbline 444
; 	   }
	xjmp L66
L65:
	.dbline 445
; 	else if (min_ch1 == 0x39 && min_ch2 != 0x35){
	lds R24,_min_ch1
	cpi R24,57
	brne L67
	lds R24,_min_ch2
	cpi R24,53
	breq L67
	.dbline 445
	.dbline 446
; 	   min_ch2++;
	subi R24,255    ; addi 1
	sts _min_ch2,R24
	.dbline 447
; 	   min_ch1 = 0x30;
	ldi R24,48
	sts _min_ch1,R24
	.dbline 448
; 	   min++;
	lds R24,_min
	subi R24,255    ; addi 1
	sts _min,R24
	.dbline 449
; 	   }
	xjmp L68
L67:
	.dbline 450
; 	else if (min_ch1 != 0x39){
	lds R24,_min_ch1
	cpi R24,57
	breq L69
	.dbline 450
	.dbline 451
; 	   min_ch1++;
	subi R24,255    ; addi 1
	sts _min_ch1,R24
	.dbline 452
; 	   min++;
	lds R24,_min
	subi R24,255    ; addi 1
	sts _min,R24
	.dbline 453
; 	   }
L69:
L68:
L66:
	.dbline 454
;  	  }
L63:
	.dbline 455
;  return hour_change;
	mov R16,R20
	.dbline -2
L62:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r hour_change 20 c
	.dbsym r min_change 16 c
	.dbend
	.dbfunc e update_hour _update_hour fc
;     day_change -> R20
;      hour_flag -> R16
	.even
_update_hour::
	xcall push_gset1
	.dbline -1
	.dbline 459
; }
; /*****************************************************/
; unsigned char update_hour(unsigned char hour_flag)
; {
	.dbline 460
;  unsigned char day_change=0;
	clr R20
	.dbline 462
;  
;  if (hour_flag != 0){
	tst R16
	breq L72
	.dbline 462
	.dbline 463
;   	hour_flag = 0;	 	  //acknowledged the hours increase
	clr R16
	.dbline 464
; 	display = 1;		 //LCD needs to be changed
	ldi R24,1
	sts _display,R24
	.dbline 481
; 	/*if (hour == 12){
; 	  hour = 1;
; 	   hour_ch1 = 0x31;
; 	   hour_ch2 = 0x30;
; 	   if (day == 1){
; 	   	  day_change = 1;
; 		  day = 0;
; 		  time_of_day_ch2 = A;
; 		  time_of_day_ch1 = M;
; 		  }
; 	   else{
; 	   	  day = 1;
; 		  time_of_day_ch2 = P;
; 		  time_of_day_ch1 = M;
; 	   }
; 	  }*/
; 	/*else*/ if (hour_ch1 == 0x39 /*&& hour_ch2 != 0x32*/){
	lds R24,_hour_ch1
	cpi R24,57
	brne L74
	.dbline 481
	.dbline 482
; 	   hour_ch2++;
	lds R24,_hour_ch2
	subi R24,255    ; addi 1
	sts _hour_ch2,R24
	.dbline 483
; 	   hour_ch1 = 0x30;
	ldi R24,48
	sts _hour_ch1,R24
	.dbline 484
; 	   hour++;
	lds R24,_hour
	subi R24,255    ; addi 1
	sts _hour,R24
	.dbline 485
; 	   }
	xjmp L75
L74:
	.dbline 486
; 	else /*if (hour_ch1 != 0x39)*/{
	.dbline 487
; 	   hour_ch1++;
	lds R24,_hour_ch1
	subi R24,255    ; addi 1
	sts _hour_ch1,R24
	.dbline 488
; 	   hour++;
	lds R24,_hour
	subi R24,255    ; addi 1
	sts _hour,R24
	.dbline 489
; 	   }
L75:
	.dbline 490
; 	  }
L72:
	.dbline 492
; 
;  return day_change;
	mov R16,R20
	.dbline -2
L71:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r day_change 20 c
	.dbsym r hour_flag 16 c
	.dbend
	.dbfunc e update_display _update_display fV
	.even
_update_display::
	.dbline -1
	.dbline 496
	.dbline 497
	lds R2,_display
	tst R2
	brne X2
	xjmp L77
X2:
	.dbline 497
	.dbline 498
	lds R2,_hour_ch2
	lds R30,_line3
	lds R31,_line3+1
	std z+4,R2
	.dbline 499
	lds R2,_hour_ch1
	lds R30,_line3
	lds R31,_line3+1
	std z+5,R2
	.dbline 500
	ldi R24,58
	lds R30,_line3
	lds R31,_line3+1
	std z+6,R24
	.dbline 501
	lds R2,_min_ch2
	lds R30,_line3
	lds R31,_line3+1
	std z+7,R2
	.dbline 502
	lds R2,_min_ch1
	lds R30,_line3
	lds R31,_line3+1
	std z+8,R2
	.dbline 503
	lds R30,_line3
	lds R31,_line3+1
	std z+9,R24
	.dbline 504
	lds R2,_sec_ch2
	lds R30,_line3
	lds R31,_line3+1
	std z+10,R2
	.dbline 505
	lds R2,_sec_ch1
	lds R30,_line3
	lds R31,_line3+1
	std z+11,R2
	.dbline 506
	ldi R24,32
	lds R30,_line3
	lds R31,_line3+1
	std z+12,R24
	.dbline 508
	lds R18,_line3
	lds R19,_line3+1
	lds R16,_line2
	lds R17,_line2+1
	xcall _OPTREX_lcd_display
	.dbline 510
	clr R2
	sts _display,R2
	.dbline 511
	sts _sec_change,R2
	.dbline 512
	sts _min_change,R2
	.dbline 513
	sts _hour_change,R2
	.dbline 514
L77:
	.dbline -2
L76:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e duty_cycle _duty_cycle fV
	.even
_duty_cycle::
	.dbline -1
	.dbline 519
; }
; /*************************************************************/
; void update_display(void)
; {
;  if (display != 0){
;  	  *(line3 + Clock_Offset) = hour_ch2;
; 	  *(line3 + Clock_Offset+1) = hour_ch1;
; 	  *(line3 + Clock_Offset+2) = COLON;
; 	  *(line3 + Clock_Offset+3) = min_ch2;
; 	  *(line3 + Clock_Offset+4) = min_ch1;
; 	  *(line3 + Clock_Offset+5) = COLON;
; 	  *(line3 + Clock_Offset+6) = sec_ch2;
; 	  *(line3 + Clock_Offset+7) = sec_ch1;
; 	  *(line3 + Clock_Offset+8) = SPACE;
; 	  
; 	  OPTREX_lcd_display(line2,line3);
; 	  //Reset all character update flags
; 	  display = 0;
; 	  sec_change = 0;
; 	  min_change = 0;
; 	  hour_change =  0;
; 	  }
; }
; 
; /************************************************************/
; void duty_cycle(void)
; {
	.dbline 520
;  if (backlight == 0){
	lds R2,_backlight
	tst R2
	brne L80
	.dbline 520
	.dbline 521
;  	if (backlight_counter != backlight_on){
	lds R24,_backlight_counter
	cpi R24,5
	breq L82
	.dbline 521
	.dbline 522
; 	   PORTB &= ~0x10;	  	 // allow for the display backlight
	cbi 0x18,4
	.dbline 523
; 	   backlight = 0;
	clr R2
	sts _backlight,R2
	.dbline 524
; 	   ++backlight_counter;
	subi R24,255    ; addi 1
	sts _backlight_counter,R24
	.dbline 525
; 	   }
	xjmp L81
L82:
	.dbline 526
; 	 else{
	.dbline 527
; 	   PORTB |= 0x10;	   	 // do not allow for the display backlight
	sbi 0x18,4
	.dbline 528
; 	   backlight = 1;
	ldi R24,1
	sts _backlight,R24
	.dbline 529
; 	   backlight_counter = 0;
	clr R2
	sts _backlight_counter,R2
	.dbline 530
; 	   }
	.dbline 531
; 	}
	xjmp L81
L80:
	.dbline 532
;  else {
	.dbline 533
;  	if (backlight_counter != backlight_off){
	lds R24,_backlight_counter
	cpi R24,5
	breq L84
	.dbline 533
	.dbline 534
; 	   PORTB |= 0x10;	// do not allow for the display backlight
	sbi 0x18,4
	.dbline 535
; 	   backlight = 1;
	ldi R24,1
	sts _backlight,R24
	.dbline 536
; 	   ++backlight_counter;
	lds R24,_backlight_counter
	subi R24,255    ; addi 1
	sts _backlight_counter,R24
	.dbline 537
; 	   }
	xjmp L85
L84:
	.dbline 538
; 	 else{
	.dbline 539
; 	   PORTB &= ~0x10;	// allow for the display backlight
	cbi 0x18,4
	.dbline 540
; 	   backlight = 0;
	clr R2
	sts _backlight,R2
	.dbline 541
; 	   backlight_counter = 0;
	sts _backlight_counter,R2
	.dbline 542
; 	   }
L85:
	.dbline 543
L81:
	.dbline -2
L79:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e main _main fV
	.even
_main::
	.dbline -1
	.dbline 552
; 	}
; }
; /**** THIS IS THE END OF THE AMS4E SPECIFIC SUBROUTINES ******/
; /****************** THE END OF THE SUBROUTINES ***************/
; 
; /*************************************************************/
; /********************* THE MAIN PROGRAM **********************/
; /*************************************************************/
; void main()
; {
	.dbline 554
; 
;  	 wait_ms(500);					 // opening window delay
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 556
; 
; 	 initialization();
	xcall _initialization
	.dbline 557
;  	 OPTREX_lcd_display(line1,line2);
	lds R18,_line2
	lds R19,_line2+1
	lds R16,_line1
	lds R17,_line1+1
	xcall _OPTREX_lcd_display
	.dbline 559
; 	 
; 	 wait_ms(500);					 // opening window delay
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 560
; 	 wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 562
; 	 		
; 	 OPTREX_lcd_display(line1,line3);
	lds R18,_line3
	lds R19,_line3+1
	lds R16,_line1
	lds R17,_line1+1
	xcall _OPTREX_lcd_display
	xjmp L88
L87:
	.dbline 565
	.dbline 567
	wdr
	.dbline 571
	xcall _duty_cycle
	.dbline 573
	wdr
	.dbline 575
	xcall _update_ms
	sts _sec_flag,R16
	.dbline 576
	xcall _update_sec
	sts _min_flag,R16
	.dbline 577
	xcall _update_minute
	sts _hour_flag,R16
	.dbline 578
	xcall _update_hour
	sts _temp,R16
	.dbline 579
	xcall _update_display
	.dbline 581
L88:
	.dbline 564
	xjmp L87
X3:
	.dbline -2
L86:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\ams4e\Software\TimerInterrupt\Timer.c
_day::
	.blkb 1
	.dbsym e day _day c
_BusyFlag::
	.blkb 1
	.dbsym e BusyFlag _BusyFlag c
_temp::
	.blkb 1
	.dbsym e temp _temp c
_hour_flag::
	.blkb 1
	.dbsym e hour_flag _hour_flag c
_min_flag::
	.blkb 1
	.dbsym e min_flag _min_flag c
_sec_flag::
	.blkb 1
	.dbsym e sec_flag _sec_flag c
_Timer1_interrupt::
	.blkb 1
	.dbsym e Timer1_interrupt _Timer1_interrupt c
_backlight_counter::
	.blkb 1
	.dbsym e backlight_counter _backlight_counter c
_display::
	.blkb 1
	.dbsym e display _display c
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\TimerInterrupt\Timer.c
L3:
	.blkb 17
	.area idata
	.byte 32,32,32,32,48,48,58,48,48,58,48,48,32,32,32,32
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\TimerInterrupt\Timer.c
L2:
	.blkb 17
	.area idata
	.byte 'W,'B,'S,32,'C,'L,'O,'C,'K,32,'V,49,46,48,48,32
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\TimerInterrupt\Timer.c
L1:
	.blkb 17
	.area idata
	.byte 'W,'A,'R,'D,'B,'E,'C,'K,32,'S,'Y,'S,'T,'E,'M,'S
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\TimerInterrupt\Timer.c
