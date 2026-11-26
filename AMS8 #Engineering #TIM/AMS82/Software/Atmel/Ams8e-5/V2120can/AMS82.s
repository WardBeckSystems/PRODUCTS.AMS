	.module AMS82.c
	.area text(rom, con, rel)
	.dbfile H:\AMS8\AMS82\Software\Atmel\Ams8e-5\V2120can\AMS82.c
	.dbfunc e port_init _port_init fV
	.even
_port_init::
	.dbline -1
	.dbline 15
; //#include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
; #include <ioCAN128v.h>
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
	.dbline 16
;  PORTA = 0x00;
	clr R2
	out 0x2,R2
	.dbline 17
;  DDRA  = 0xFF;
	ldi R24,255
	out 0x1,R24
	.dbline 19
;  
;  PORTB = 0xFF;
	out 0x5,R24
	.dbline 20
;  DDRB  = 0x00;
	out 0x4,R2
	.dbline 22
;  
;  PORTC = 0x00; //m103 output only
	out 0x8,R2
	.dbline 23
;  DDRC  = 0xFF;
	out 0x7,R24
	.dbline 25
;  
;  PORTD = 0x2F;
	ldi R24,47
	out 0xb,R24
	.dbline 26
;  DDRD  = 0xF0;
	ldi R24,240
	out 0xa,R24
	.dbline 28
;  
;  PORTE = 0x1F;
	ldi R24,31
	out 0xe,R24
	.dbline 29
;  DDRE  = 0xF0;
	ldi R24,240
	out 0xd,R24
	.dbline 31
;  
;  PORTF = 0xF3;
	ldi R24,243
	out 0x11,R24
	.dbline 32
;  DDRF  = 0x0C;
	ldi R24,12
	out 0x10,R24
	.dbline 34
;  
;  PORTG = 0x00;
	out 0x14,R2
	.dbline 35
;  DDRG  = 0x1F;
	ldi R24,31
	out 0x13,R24
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e uart0_init _uart0_init fV
	.even
_uart0_init::
	.dbline -1
	.dbline 45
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
	.dbline 46
;  UCSR0B = 0x00; //disable while setting baud rate
	clr R2
	sts 193,R2
	.dbline 47
;  UCSR0A = 0x00;
	sts 192,R2
	.dbline 48
;  UCSR0C = 0x06;
	ldi R24,6
	sts 194,R24
	.dbline 49
;  UBRR0L = 0x1F; //set baud rate lo
	ldi R24,31
	sts 196,R24
	.dbline 50
;  UBRR0H = 0x00; //set baud rate hi
	sts 197,R2
	.dbline 52
;  //UCSR0B = 0x18;
;  UCSR0B = 0x98;
	ldi R24,152
	sts 193,R24
	.dbline 54
; 
;  PORTF |= 0x08; //set U15 to be TX
	sbi 0x11,3
	.dbline 55
;  PORTF &= ~0x04; //set U16 to be RX
	cbi 0x11,2
	.dbline -2
L2:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART0_disable _UART0_disable fV
	.even
_UART0_disable::
	.dbline -1
	.dbline 60
;  
; }
; 
; void UART0_disable(void)
; {
	.dbline 61
;  UCSR0B &= ~0x80;
	lds R24,193
	andi R24,127
	sts 193,R24
	.dbline -2
L3:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART0_enable _UART0_enable fV
	.even
_UART0_enable::
	.dbline -1
	.dbline 65
; }
; 
; void UART0_enable(void)
; {
	.dbline 66
;  UCSR0B |= 0x80;
	lds R24,193
	ori R24,128
	sts 193,R24
	.dbline -2
L4:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e uart1_init _uart1_init fV
	.even
_uart1_init::
	.dbline -1
	.dbline 76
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
	.dbline 77
;  UCSR1B = 0x00; //disable while setting baud rate
	clr R2
	sts 201,R2
	.dbline 78
;  UCSR1A = 0x00;
	sts 200,R2
	.dbline 79
;  UCSR1C = 0x06;
	ldi R24,6
	sts 202,R24
	.dbline 80
;  UBRR1L = 0x1F; //set baud rate lo
	ldi R24,31
	sts 204,R24
	.dbline 81
;  UBRR1H = 0x00; //set baud rate hi
	sts 205,R2
	.dbline 82
;  UCSR1B = 0x18;
	ldi R24,24
	sts 201,R24
	.dbline -2
L5:
	.dbline 0 ; func end
	ret
	.dbend
;  
;  //PORTF |= 0x20; //set U22 to be TX
;  //PORTF &= ~0x10; //set U23 to be RX
;  
; }
; /**** THIS IS THE END OF THE INITIALIZATION SUBROUTINES *********/
