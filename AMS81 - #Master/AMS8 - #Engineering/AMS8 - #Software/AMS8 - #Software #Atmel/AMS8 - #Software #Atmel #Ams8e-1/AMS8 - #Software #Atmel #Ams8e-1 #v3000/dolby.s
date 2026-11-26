	.module dolby.c
	.area text(rom, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v3000\dolby.c
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v3000\dolby.c
_cat_error_counter::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v3000\dolby.c
	.dbsym e cat_error_counter _cat_error_counter c
_dolby_audio_cat_error::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v3000\dolby.c
	.dbsym e dolby_audio_cat_error _dolby_audio_cat_error c
_dolby_audio_cat_error_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v3000\dolby.c
	.dbsym e dolby_audio_cat_error_counter _dolby_audio_cat_error_counter i
_dolby_error_check_complete::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v3000\dolby.c
	.dbsym e dolby_error_check_complete _dolby_error_check_complete c
_dolby_audio_cat_not_error_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v3000\dolby.c
	.dbsym e dolby_audio_cat_not_error_counter _dolby_audio_cat_not_error_counter i
_Dolby_card_installed::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v3000\dolby.c
	.dbsym e Dolby_card_installed _Dolby_card_installed c
_dolby_error_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v3000\dolby.c
	.dbsym e dolby_error_counter _dolby_error_counter i
	.area text(rom, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v3000\dolby.c
	.dbfunc e DOLBY_CAT552_AUDIO_ERROR_CHECK _DOLBY_CAT552_AUDIO_ERROR_CHECK fV
	.even
_DOLBY_CAT552_AUDIO_ERROR_CHECK::
	.dbline -1
	.dbline 89
; #include <iom128v.h>
; #include <macros.h>
; #include "dolby.h"
; 
; #define NO		  0
; #define YES		  1
; 
; extern unsigned char reset_enable, reset_counter;
; extern unsigned char ALTERA16, ALTERA15;
; /*
; unsigned char reset_552 = 1;
; unsigned char Dolby_card_status = NO;
; unsigned int dolby_counter = 0;
; unsigned char pDolby_card_installed = 0xFF;
; 
; unsigned char dialnorm_enable = NO, pdialnorm_enable = 0xFF;
; unsigned char dialnorm_settings = 0xFF;
; unsigned char prologic_disable = YES;
; unsigned char Dolby_card_stable = NO;
; 
; unsigned char dolby_read = NO;
; unsigned char dolby_changed = NO;
; unsigned int  dolby_change_counter = 0;
; */
; unsigned char cat_error_counter = 0;
; unsigned char dolby_audio_cat_error = NO;
; unsigned int dolby_audio_cat_error_counter = 0;
; unsigned char dolby_error_check_complete = NO;
; unsigned int dolby_audio_cat_not_error_counter = 0;
; 
; unsigned char Dolby_card_installed = YES;
; unsigned int dolby_error_counter = 0;
; 
; //void RESET_DOLBY(void);
; //void DOLBY_DECODER_STATUS(void);
; //void DOLBY_DECODER_STABILITY(void);
; //void init_DOLBY(void);
; void DOLBY_CAT552_AUDIO_ERROR_CHECK(void);
; 
; /******************************************
; void init_DOLBY(void)
; {
; 
;  timer3_init();
; }
;  
; /******************************************
; void RESET_DOLBY(void)
; {
;  if (Dolby_card_status == ERROR){ 
;     if (dolby_counter <= (DOLBY_ERROR_COUNTER))  //increment counter, the value that is important is that it is greater than LOCK_COUNTER
; 	   dolby_counter++;			  // increment counter
; 	else{
;     	Dolby_card_installed = NO;	  	  // decoder error has occurred
; 		dolby_counter = 0;
; 		//reboot_device = YES;
; 		
; 		Dolby_card_status = OK;			  //reset counters and status
; 		reset_enable = YES;
; 		reset_counter = RESET_VECTOR_CONSTANT;
; 		//clocks_stable = NO;
; 		reset_552 = 0x00;
; 	
; 		}
; 	}
;  
;  else if (Dolby_card_status == OK){ 
;  	  Dolby_card_installed = YES;	  	 //decoder is functioning ok
; 	  dolby_counter = 0;
;  	  }
; 
;  else{ 
;   	Dolby_card_installed = YES;	  	// decoder is functioning ok
; 	dolby_counter = 0;	  		//restart counter
; 	}	
; }
; /*******************************************
; void DOLBY_DECODER_STATUS(void)
; {
;  if ((DOLBY_INSTALLED) != NO)
;    Dolby_card_status = OK;
;  else
;    Dolby_card_status = ERROR;
;  
;  RESET_DOLBY();
; }
; /*******************************************/
; void DOLBY_CAT552_AUDIO_ERROR_CHECK(void)
; {
	.dbline 90
;  if (dolby_error_check_complete == NO){
	lds R2,_dolby_error_check_complete
	tst R2
	breq X4
	xjmp L2
X4:
X0:
	.dbline 90
	.dbline 91
;   if ((DOLBY_AUDIO_CAT_ERROR_FLAG) != NO){
	sbis 0x15,0
	rjmp L4
X1:
	.dbline 91
	.dbline 92
; 	 dolby_audio_cat_not_error_counter = 0;
	clr R2
	clr R3
	sts _dolby_audio_cat_not_error_counter+1,R3
	sts _dolby_audio_cat_not_error_counter,R2
	.dbline 93
; 	 if (dolby_audio_cat_error_counter <= DOLBY_CAT_AUDIO_ERROR_COUNTER)
	ldi R24,1000
	ldi R25,3
	lds R2,_dolby_audio_cat_error_counter
	lds R3,_dolby_audio_cat_error_counter+1
	cp R24,R2
	cpc R25,R3
	brlo L6
X2:
	.dbline 94
; 	 	dolby_audio_cat_error_counter++;
	movw R24,R2
	adiw R24,1
	sts _dolby_audio_cat_error_counter+1,R25
	sts _dolby_audio_cat_error_counter,R24
	xjmp L5
L6:
	.dbline 95
; 	 else{
	.dbline 96
; 	 	 dolby_audio_cat_error = YES;
	ldi R24,1
	sts _dolby_audio_cat_error,R24
	.dbline 97
; 		 dolby_audio_cat_error_counter = 0;
	clr R2
	clr R3
	sts _dolby_audio_cat_error_counter+1,R3
	sts _dolby_audio_cat_error_counter,R2
	.dbline 98
; 		 dolby_error_check_complete = YES;
	sts _dolby_error_check_complete,R24
	.dbline 100
; 		 //ERROR_LED_ON;
; 		 cat_error_counter = YES;
	sts _cat_error_counter,R24
	.dbline 101
; 		 }
	.dbline 102
; 	 }
	xjmp L5
L4:
	.dbline 103
;   else{
	.dbline 104
;  	 dolby_audio_cat_error_counter = 0;
	clr R2
	clr R3
	sts _dolby_audio_cat_error_counter+1,R3
	sts _dolby_audio_cat_error_counter,R2
	.dbline 105
; 	 if (dolby_audio_cat_not_error_counter <= DOLBY_CAT_AUDIO_ERROR_COUNTER)
	ldi R24,1000
	ldi R25,3
	lds R2,_dolby_audio_cat_not_error_counter
	lds R3,_dolby_audio_cat_not_error_counter+1
	cp R24,R2
	cpc R25,R3
	brlo L8
X3:
	.dbline 106
; 	 	dolby_audio_cat_not_error_counter++;
	movw R24,R2
	adiw R24,1
	sts _dolby_audio_cat_not_error_counter+1,R25
	sts _dolby_audio_cat_not_error_counter,R24
	xjmp L9
L8:
	.dbline 107
; 	 else{
	.dbline 108
; 	 	 dolby_audio_cat_error = NO;
	clr R2
	sts _dolby_audio_cat_error,R2
	.dbline 109
; 		 dolby_audio_cat_not_error_counter = 0;
	clr R3
	sts _dolby_audio_cat_not_error_counter+1,R3
	sts _dolby_audio_cat_not_error_counter,R2
	.dbline 110
; 		 dolby_error_check_complete = YES;
	ldi R24,1
	sts _dolby_error_check_complete,R24
	.dbline 111
; 		 }
L9:
	.dbline 112
; 	 }
L5:
	.dbline 113
;    }
L2:
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
; }
; /**************************************************
; //TIMER3 initialize - prescale:64
; // WGM: 0) Normal, TOP=0xFFFF
; // desired value: 33mSec
; // actual value: 32.992mSec (0.0%)
; void timer3_init(void)
; {
;  TCCR3B = 0x00; //stop
;  TCNT3H = 0xEF; //setup
;  TCNT3L = 0xE4;
;  OCR3AH = 0x00;
;  OCR3AL = 0x0C;
;  OCR3BH = 0x00;
;  OCR3BL = 0x0C;
;  OCR3CH = 0x00;
;  OCR3CL = 0x0C;
;  ICR3H  = 0x00;
;  ICR3L  = 0x0C;
;  TCCR3A = 0x00;
;  TCCR3B = 0x03; //start Timer
;  TIMSK3 = BIT0; //enable timer3 overflow interrupt
; }
; 
; #define TIME_CONSTANT	1
; /*********************************************************
; #pragma interrupt_handler timer3_ovf_isr:iv_TIMER3_OVF
; void timer3_ovf_isr(void)
; {
;  if (dolby_read == YES){
; 	 if (dolby_change_counter <= TIME_CONSTANT)
; 	 	dolby_change_counter++;
; 	 else{
; 	 	 dolby_changed = YES;
; 		 dolby_change_counter = 0;
; 		 }
; 	 }
;  
;  //if (reset_enable == YES)
;  //	reset_interrupt_enable = YES;
; 	
;  //for 33 ms use below
;  TCNT3H = 0xEF; //reload counter high value
;  TCNT3L = 0xE4; //reload counter low value
; }
; */
;    
