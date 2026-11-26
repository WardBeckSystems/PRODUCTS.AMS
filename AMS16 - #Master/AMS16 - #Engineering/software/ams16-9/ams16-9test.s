	.module ams16-9test.c
	.area text(rom, con, rel)
	.dbfile ams16-9test.c
	.dbfile H:\AMS16\software\ams16-9\ams16-9test.c
	.dbfunc e port_init _port_init fV
	.even
_port_init::
	.dbline -1
	.dbline 11
; //ICC-AVR application builder : 04/09/2008 2:23:10 PM
; // Target : M128
; // Crystal: 8.0000Mhz
; 
; #include <iom128v.h>
; #include <macros.h>
; #include "common.h"
; 
; /*******************************************************************/
; void port_init(void)
; {
	.dbline 12
;  PORTA = 0x00;
	clr R2
	out 0x1b,R2
	.dbline 13
;  DDRA  = 0x00;
	out 0x1a,R2
	.dbline 14
;  PORTB = 0x00;
	out 0x18,R2
	.dbline 15
;  DDRB  = 0x00;
	out 0x17,R2
	.dbline 16
;  PORTC = 0x00; //m103 output only
	out 0x15,R2
	.dbline 17
;  DDRC  = 0x00;
	out 0x14,R2
	.dbline 18
;  PORTD = 0x00;
	out 0x12,R2
	.dbline 19
;  DDRD  = 0x00;
	out 0x11,R2
	.dbline 20
;  PORTE = 0x00;
	out 0x3,R2
	.dbline 21
;  DDRE  = 0x00;
	out 0x2,R2
	.dbline 22
;  PORTF = 0x00;
	sts 98,R2
	.dbline 23
;  DDRF  = 0x00;
	sts 97,R2
	.dbline 24
;  PORTG = 0x00;
	sts 101,R2
	.dbline 25
;  DDRG  = 0x04;
	ldi R24,4
	sts 100,R24
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e watchdog_init _watchdog_init fV
	.even
_watchdog_init::
	.dbline -1
	.dbline 31
; }
; /*******************************************************************/
; //Watchdog initialize
; // prescale: 16K 
; void watchdog_init(void)
; {
	.dbline 32
;  WDR (); //this prevents a timeout on enabling
	wdr
	.dbline 33
;  WDTCR |= (1<<WDCE) | (1<<WDE);/* 30-Oct-2006 Umesh*/  
	in R24,0x21
	ori R24,24
	out 0x21,R24
	.dbline 34
;  WDTCR = 0x00; //WATCHDOG ENABLED - dont forget to issue WDRs
	clr R2
	out 0x21,R2
	.dbline -2
L2:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e init_devices _init_devices fV
	.even
_init_devices::
	.dbline -1
	.dbline 40
; }
; 
; /********************************************************************/
; //call this routine to initialize all peripherals
; void init_devices(void)
; {
	.dbline 42
;  //stop errant interrupts until set up
;  CLI(); //disable all interrupts
	cli
	.dbline 43
;  XDIV  = 0x00; //xtal divider
	clr R2
	out 0x3c,R2
	.dbline 44
;  XMCRA = 0x00; //external memory
	sts 109,R2
	.dbline 45
;  port_init();
	xcall _port_init
	.dbline 46
;  watchdog_init();
	xcall _watchdog_init
	.dbline 48
; 
;  MCUCR = 0x00;
	clr R2
	out 0x35,R2
	.dbline 49
;  EICRA = 0x00; //extended ext ints
	sts 106,R2
	.dbline 50
;  EICRB = 0x00; //extended ext ints
	out 0x3a,R2
	.dbline 51
;  EIMSK = 0x00;
	out 0x39,R2
	.dbline 52
;  TIMSK = 0x00; //timer interrupt sources
	out 0x37,R2
	.dbline 53
;  ETIMSK = 0x00; //extended timer interrupt sources
	sts 125,R2
	.dbline 54
;  SEI(); //re-enable interrupts
	sei
	.dbline -2
L3:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e main _main fV
	.even
_main::
	.dbline -1
	.dbline 61
;  //all peripherals are now initialized
; }
; 
; /*********************************************************************/
; //
; void main(void)
; {
	.dbline 62
;  init_devices();
	xcall _init_devices
	.dbline 63
;  ALTERA_RESET(1000);
	ldi R16,1000
	ldi R17,3
	xcall _ALTERA_RESET
	xjmp L6
L5:
	.dbline 65
;  
;  while(1){
	.dbline 66
;  	WDR();
	wdr
	.dbline 68
; 	
; 	}
L6:
	.dbline 65
	xjmp L5
X0:
	.dbline -2
L4:
	.dbline 0 ; func end
	ret
	.dbend
; }
; 
