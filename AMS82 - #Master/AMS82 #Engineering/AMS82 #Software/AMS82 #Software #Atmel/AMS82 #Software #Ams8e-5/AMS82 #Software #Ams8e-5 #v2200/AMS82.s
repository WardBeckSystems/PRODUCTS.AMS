	.module AMS82.c
	.area text(rom, con, rel)
	.dbfile H:\AMS8\AMS82\Software\Atmel\Ams8e-5\v2200\AMS82.c
	.dbfunc e port_init _port_init fV
	.even
_port_init::
	.dbline -1
	.dbline 14
; #include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
; #include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.
; #include <eeprom.h>		//The EEPROM read and write functions
; #include "AMS82.h"
; 
; void port_init(void);
; void uart0_init(void);
; void UART0_disable(void);
; void UART0_enable(void);
; void uart1_init(void);
; 
; /****************************************************************/
; void port_init(void)
; {
	.dbline 15
;  PORTA = 0x00;
	clr R2
	out 0x1b,R2
	.dbline 16
;  DDRA  = 0xFF;
	ldi R24,255
	out 0x1a,R24
	.dbline 18
;  
;  PORTB = 0xFF;
	out 0x18,R24
	.dbline 19
;  DDRB  = 0x00;
	out 0x17,R2
	.dbline 21
;  
;  PORTC = 0x00; //m103 output only
	out 0x15,R2
	.dbline 22
;  DDRC  = 0xFF;
	out 0x14,R24
	.dbline 24
;  
;  PORTD = 0x2F;
	ldi R24,47
	out 0x12,R24
	.dbline 25
;  DDRD  = 0xF0;
	ldi R24,240
	out 0x11,R24
	.dbline 27
;  
;  PORTE = 0x1F;
	ldi R24,31
	out 0x3,R24
	.dbline 28
;  DDRE  = 0xF0;
	ldi R24,240
	out 0x2,R24
	.dbline 30
;  
;  PORTF = 0xF3;
	ldi R24,243
	sts 98,R24
	.dbline 31
;  DDRF  = 0x0C;
	ldi R24,12
	sts 97,R24
	.dbline 33
;  
;  PORTG = 0x00;
	sts 101,R2
	.dbline 34
;  DDRG  = 0x1F;
	ldi R24,31
	sts 100,R24
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e uart0_init _uart0_init fV
	.even
_uart0_init::
	.dbline -1
	.dbline 44
; }
; /***************************************************************/
; //UART0 initialisation
; // desired baud rate: 9600
; // actual: baud rate:9600 (0.0%)
; // char size: 8 bit
; // parity: Disabled
; 
; void uart0_init(void)
; {
	.dbline 45
;  UCSR0B = 0x00; //disable while setting baud rate
	clr R2
	out 0xa,R2
	.dbline 46
;  UCSR0A = 0x00;
	out 0xb,R2
	.dbline 47
;  UCSR0C = 0x06;
	ldi R24,6
	sts 149,R24
	.dbline 48
;  UBRR0L = 0x1F; //set baud rate lo
	ldi R24,31
	out 0x9,R24
	.dbline 49
;  UBRR0H = 0x00; //set baud rate hi
	sts 144,R2
	.dbline 51
;  //UCSR0B = 0x18;
;  UCSR0B = 0x98;
	ldi R24,152
	out 0xa,R24
	.dbline 53
; 
;  PORTF |= 0x08; //set U15 to be TX
	lds R24,98
	ori R24,8
	sts 98,R24
	.dbline 54
;  PORTF &= ~0x04; //set U16 to be RX
	lds R24,98
	andi R24,251
	sts 98,R24
	.dbline -2
L2:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART0_disable _UART0_disable fV
	.even
_UART0_disable::
	.dbline -1
	.dbline 59
;  
; }
; 
; void UART0_disable(void)
; {
	.dbline 60
;  UCSR0B &= ~0x80;
	cbi 0xa,7
	.dbline -2
L3:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART0_enable _UART0_enable fV
	.even
_UART0_enable::
	.dbline -1
	.dbline 64
; }
; 
; void UART0_enable(void)
; {
	.dbline 65
;  UCSR0B |= 0x80;
	sbi 0xa,7
	.dbline -2
L4:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e uart1_init _uart1_init fV
	.even
_uart1_init::
	.dbline -1
	.dbline 75
; }
; /**************************************************************/
; //UART1 initialisation
; // desired baud rate:9600
; // actual baud rate:9600 (0.0%)
; // char size: 8 bit
; // parity: Disabled
; 
; void uart1_init(void)
; {
	.dbline 76
;  UCSR1B = 0x00; //disable while setting baud rate
	clr R2
	sts 154,R2
	.dbline 77
;  UCSR1A = 0x00;
	sts 155,R2
	.dbline 78
;  UCSR1C = 0x06;
	ldi R24,6
	sts 157,R24
	.dbline 79
;  UBRR1L = 0x1F; //set baud rate lo
	ldi R24,31
	sts 153,R24
	.dbline 80
;  UBRR1H = 0x00; //set baud rate hi
	sts 152,R2
	.dbline 81
;  UCSR1B = 0x18;
	ldi R24,24
	sts 154,R24
	.dbline -2
L5:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e SHIFT_OUT _SHIFT_OUT fV
;              i -> R20
;       data_out -> R16
	.even
_SHIFT_OUT::
	st -y,R20
	.dbline -1
	.dbline 92
;  
;  //PORTF |= 0x20; //set U22 to be TX
;  //PORTF &= ~0x10; //set U23 to be RX
;  
; }
; /**** THIS IS THE END OF THE INITIALIZATION SUBROUTINES *********/
; void SHIFT_OUT(unsigned char data_out);
; 
; /********************************************************************/
; void SHIFT_OUT(unsigned char data_out)
; {
	.dbline 95
;  unsigned char i;
;  
;  SHIFT_STROBE_LOW;
	cbi 0x1b,2
	.dbline 96
;  SHIFT_CLOCK_LOW;		  	  	  // have clock low
	cbi 0x1b,0
	.dbline 98
;  
;  for (i=0;i<BIT_COUNTER;i++) 	  			  //BIT COUNTER = 8
	clr R20
	xjmp L10
L7:
	.dbline 99
;  {
	.dbline 100
;   if ((data_out & BIT7) == 0)
	sbrc R16,7
	rjmp L11
X0:
	.dbline 101
;   	 SHIFT_DATA_WRITE_LOW;		   	      // send 0 for data
	cbi 0x1b,1
	xjmp L12
L11:
	.dbline 103
;   else
;   	 SHIFT_DATA_WRITE_HIGH;			  // send 1 for data
	sbi 0x1b,1
L12:
	.dbline 105
;   
;   data_out = data_out << 1;	 	  // left shift 1 place
	lsl R16
	.dbline 107
; 
;   SHIFT_CLOCK_HIGH;
	sbi 0x1b,0
	.dbline 108
;   SHIFT_CLOCK_LOW;
	cbi 0x1b,0
	.dbline 109
;   }
L8:
	.dbline 98
	inc R20
L10:
	.dbline 98
	cpi R20,8
	brlo L7
X1:
	.dbline 111
;   
;   SHIFT_STROBE_HIGH;
	sbi 0x1b,2
	.dbline -2
L6:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r i 20 c
	.dbsym r data_out 16 c
	.dbend
; }
; 
