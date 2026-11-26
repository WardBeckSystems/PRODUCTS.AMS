	.module dolby.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\RD\RD23AMS163GSDIUpgrade\Adam\AMS16\software\atmel\MAINBO~1\v600\dolby.c
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD23AMS163GSDIUpgrade\Adam\AMS16\software\atmel\MAINBO~1\v600\dolby.c
_Dolby_card_status::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD23AMS163GSDIUpgrade\Adam\AMS16\software\atmel\MAINBO~1\v600\dolby.c
	.dbsym e Dolby_card_status _Dolby_card_status c
_dolby_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD23AMS163GSDIUpgrade\Adam\AMS16\software\atmel\MAINBO~1\v600\dolby.c
	.dbsym e dolby_counter _dolby_counter i
_Dolby_card_installed::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD23AMS163GSDIUpgrade\Adam\AMS16\software\atmel\MAINBO~1\v600\dolby.c
	.dbsym e Dolby_card_installed _Dolby_card_installed c
_reset_enable::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD23AMS163GSDIUpgrade\Adam\AMS16\software\atmel\MAINBO~1\v600\dolby.c
	.dbsym e reset_enable _reset_enable c
_reset_counter::
	.blkb 1
	.area idata
	.byte 200
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD23AMS163GSDIUpgrade\Adam\AMS16\software\atmel\MAINBO~1\v600\dolby.c
	.dbsym e reset_counter _reset_counter c
_dolby_error_check_complete::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD23AMS163GSDIUpgrade\Adam\AMS16\software\atmel\MAINBO~1\v600\dolby.c
	.dbsym e dolby_error_check_complete _dolby_error_check_complete c
_dolby_audio_cat_not_error_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD23AMS163GSDIUpgrade\Adam\AMS16\software\atmel\MAINBO~1\v600\dolby.c
	.dbsym e dolby_audio_cat_not_error_counter _dolby_audio_cat_not_error_counter i
_dolby_audio_cat_error_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD23AMS163GSDIUpgrade\Adam\AMS16\software\atmel\MAINBO~1\v600\dolby.c
	.dbsym e dolby_audio_cat_error_counter _dolby_audio_cat_error_counter i
_dolby_audio_cat_error::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD23AMS163GSDIUpgrade\Adam\AMS16\software\atmel\MAINBO~1\v600\dolby.c
	.dbsym e dolby_audio_cat_error _dolby_audio_cat_error c
_cat_error_counter::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD23AMS163GSDIUpgrade\Adam\AMS16\software\atmel\MAINBO~1\v600\dolby.c
	.dbsym e cat_error_counter _cat_error_counter c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\RD\RD23AMS163GSDIUpgrade\Adam\AMS16\software\atmel\MAINBO~1\v600\dolby.c
	.dbfunc e RESET_DOLBY _RESET_DOLBY fV
	.even
_RESET_DOLBY::
	.dbline -1
	.dbline 20
; #include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
; #include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.
; 
; #include "common.h"
; #include "dolby.h"
; 
; unsigned char Dolby_card_status = NO;
; unsigned int dolby_counter = 0;
; unsigned char Dolby_card_installed = NO;
; unsigned char reset_enable = NO;
; unsigned char reset_counter = RESET_CONSTANT;
; unsigned char dolby_error_check_complete = NO;
; unsigned int dolby_audio_cat_not_error_counter = 0;
; unsigned int dolby_audio_cat_error_counter = 0;
; unsigned char dolby_audio_cat_error = NO;
; 
; unsigned char cat_error_counter = 0;
; 
; void RESET_DOLBY(void)
; {
	.dbline 21
;    if (Dolby_card_status == ERROR)
	lds R2,_Dolby_card_status
	tst R2
	brne L2
X0:
	.dbline 22
;    { 
	.dbline 23
;       if (dolby_counter <= (DOLBY_LOCK_COUNTER))  //increment counter, the value that is important is that it is greater than LOCK_COUNTER
	ldi R24,2000
	ldi R25,7
	lds R2,_dolby_counter
	lds R3,_dolby_counter+1
	cp R24,R2
	cpc R25,R3
	brlo L4
X1:
	.dbline 24
; 	     dolby_counter++;			  // increment counter
	movw R24,R2
	adiw R24,1
	sts _dolby_counter+1,R25
	sts _dolby_counter,R24
	xjmp L3
L4:
	.dbline 26
; 	  else
; 	  {
	.dbline 27
;          Dolby_card_installed = NO;	  	  // system is not locked
	clr R2
	sts _Dolby_card_installed,R2
	.dbline 28
; 	 	 dolby_counter = 0;
	clr R3
	sts _dolby_counter+1,R3
	sts _dolby_counter,R2
	.dbline 29
; 		 Dolby_card_status = OK;			  //reset counters and status
	ldi R24,1
	sts _Dolby_card_status,R24
	.dbline 30
; 		 CAT_RESET;
	lds R24,101
	andi R24,254
	sts 101,R24
	.dbline 32
; 		 //ALTERA_read_write();
; 		 reset_enable = YES;
	ldi R24,1
	sts _reset_enable,R24
	.dbline 33
; 		 reset_counter = RESET_CONSTANT;
	ldi R24,200
	sts _reset_counter,R24
	.dbline 34
; 	  }
	.dbline 35
;    }
	xjmp L3
L2:
	.dbline 36
;    else if (Dolby_card_status == OK)
	lds R24,_Dolby_card_status
	cpi R24,1
	brne L6
X2:
	.dbline 37
;    { 
	.dbline 38
;       Dolby_card_installed = YES;	  	 //system is locked
	ldi R24,1
	sts _Dolby_card_installed,R24
	.dbline 39
;    }
	xjmp L7
L6:
	.dbline 41
;    else
;    { 
	.dbline 42
;       Dolby_card_installed = YES;	  	// system is locked
	ldi R24,1
	sts _Dolby_card_installed,R24
	.dbline 43
; 	  dolby_counter = 0;	  		//restart counter
	clr R2
	clr R3
	sts _dolby_counter+1,R3
	sts _dolby_counter,R2
	.dbline 44
;    }	
L7:
L3:
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e DOLBY_DECODER_STATUS _DOLBY_DECODER_STATUS fV
	.even
_DOLBY_DECODER_STATUS::
	.dbline -1
	.dbline 49
; }
; 
; 
; void DOLBY_DECODER_STATUS(void)
; {
	.dbline 50
;    if ((DOLBY_INSTALLED) != NO)
	lds R2,99
	sbrs R2,4
	rjmp L9
X3:
	.dbline 51
;       Dolby_card_status = OK;
	ldi R24,1
	sts _Dolby_card_status,R24
	xjmp L10
L9:
	.dbline 53
;    else
;       Dolby_card_status = ERROR;
	clr R2
	sts _Dolby_card_status,R2
L10:
	.dbline 55
;  
;    RESET_DOLBY();
	xcall _RESET_DOLBY
	.dbline -2
L8:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e DOLBY_CAT552_AUDIO_ERROR_CHECK _DOLBY_CAT552_AUDIO_ERROR_CHECK fV
	.even
_DOLBY_CAT552_AUDIO_ERROR_CHECK::
	.dbline -1
	.dbline 59
; }
; 
; void DOLBY_CAT552_AUDIO_ERROR_CHECK(void)
; {
	.dbline 60
;    if (dolby_error_check_complete == NO)
	lds R2,_dolby_error_check_complete
	tst R2
	breq X8
	xjmp L12
X8:
X4:
	.dbline 61
;    {
	.dbline 62
;       if ((DOLBY_AUDIO_CAT_ERROR_FLAG) != NO)
	lds R2,99
	sbrs R2,3
	rjmp L14
X5:
	.dbline 63
; 	  {
	.dbline 64
; 	     dolby_audio_cat_not_error_counter = 0;
	clr R2
	clr R3
	sts _dolby_audio_cat_not_error_counter+1,R3
	sts _dolby_audio_cat_not_error_counter,R2
	.dbline 65
; 	     if (dolby_audio_cat_error_counter <= DOLBY_CAT_AUDIO_ERROR_COUNTER)
	ldi R24,1000
	ldi R25,3
	lds R2,_dolby_audio_cat_error_counter
	lds R3,_dolby_audio_cat_error_counter+1
	cp R24,R2
	cpc R25,R3
	brlo L16
X6:
	.dbline 66
; 	 	   dolby_audio_cat_error_counter++;
	movw R24,R2
	adiw R24,1
	sts _dolby_audio_cat_error_counter+1,R25
	sts _dolby_audio_cat_error_counter,R24
	xjmp L15
L16:
	.dbline 68
; 	     else
; 		 {
	.dbline 69
; 	 	    dolby_audio_cat_error = YES;
	ldi R24,1
	sts _dolby_audio_cat_error,R24
	.dbline 70
; 		    dolby_audio_cat_error_counter = 0;
	clr R2
	clr R3
	sts _dolby_audio_cat_error_counter+1,R3
	sts _dolby_audio_cat_error_counter,R2
	.dbline 71
; 		    dolby_error_check_complete = YES;
	sts _dolby_error_check_complete,R24
	.dbline 73
; 		    //ERROR_LED_ON;
; 		    cat_error_counter = YES;
	sts _cat_error_counter,R24
	.dbline 74
; 	     }
	.dbline 75
; 	  }
	xjmp L15
L14:
	.dbline 77
;       else
; 	  {
	.dbline 78
;  	     dolby_audio_cat_error_counter = 0;
	clr R2
	clr R3
	sts _dolby_audio_cat_error_counter+1,R3
	sts _dolby_audio_cat_error_counter,R2
	.dbline 79
; 	     if (dolby_audio_cat_not_error_counter <= DOLBY_CAT_AUDIO_ERROR_COUNTER)
	ldi R24,1000
	ldi R25,3
	lds R2,_dolby_audio_cat_not_error_counter
	lds R3,_dolby_audio_cat_not_error_counter+1
	cp R24,R2
	cpc R25,R3
	brlo L18
X7:
	.dbline 80
; 	 	    dolby_audio_cat_not_error_counter++;
	movw R24,R2
	adiw R24,1
	sts _dolby_audio_cat_not_error_counter+1,R25
	sts _dolby_audio_cat_not_error_counter,R24
	xjmp L19
L18:
	.dbline 82
; 	     else
; 		 {
	.dbline 83
; 	 	    dolby_audio_cat_error = NO;
	clr R2
	sts _dolby_audio_cat_error,R2
	.dbline 84
; 		    dolby_audio_cat_not_error_counter = 0;
	clr R3
	sts _dolby_audio_cat_not_error_counter+1,R3
	sts _dolby_audio_cat_not_error_counter,R2
	.dbline 85
; 		    dolby_error_check_complete = YES;
	ldi R24,1
	sts _dolby_error_check_complete,R24
	.dbline 86
; 		 }
L19:
	.dbline 87
; 	  }
L15:
	.dbline 88
;    }
L12:
	.dbline -2
L11:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e RESET_COUNTER _RESET_COUNTER fV
	.even
_RESET_COUNTER::
	.dbline -1
	.dbline 92
; }
; 
; void RESET_COUNTER(void)
; {
	.dbline 93
;    if ((reset_enable == YES) && (reset_counter != 0))
	lds R24,_reset_enable
	cpi R24,1
	brne L21
X9:
	lds R2,_reset_counter
	tst R2
	breq L21
X10:
	.dbline 94
;    {
	.dbline 95
;       reset_counter--;
	mov R24,R2
	subi R24,1
	sts _reset_counter,R24
	.dbline 96
;    }
	xjmp L22
L21:
	.dbline 98
;    else
;    {
	.dbline 99
;       if (reset_enable == YES)
	lds R24,_reset_enable
	cpi R24,1
	brne L23
X11:
	.dbline 100
; 	  {
	.dbline 101
;    	     reset_enable = NO;
	clr R2
	sts _reset_enable,R2
	.dbline 103
; 	     //reset_552 = 0xFF;
; 	     CAT_NORMAL_OPERATION;
	lds R24,101
	ori R24,1
	sts 101,R24
	.dbline 104
; 	     dolby_error_check_complete = NO;
	sts _dolby_error_check_complete,R2
	.dbline 105
; 	  }
L23:
	.dbline 106
;    }
L22:
	.dbline -2
L20:
	.dbline 0 ; func end
	ret
	.dbend
; }
;  
