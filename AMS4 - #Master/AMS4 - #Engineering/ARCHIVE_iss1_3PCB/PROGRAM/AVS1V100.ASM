	ERRORLEVEL -302
;      RAV24 ROUTING AUDIO VIDEO X 24

	LIST	P=16C73A
	#INCLUDE "P16C73A.INC"

;************ CPU CONTROL MACROS **********

bank0	MACRO
	BCF STATUS,5
	ENDM

bank1	MACRO
	BSF STATUS,5
	ENDM

BINIT		EQU 	0X4F
sel0		equ	0x05
sel1		equ	0x00
sel2		equ	0x00
led_clk		equ	0x05
sft_dat		equ	0x07
strb		equ	0x02
b_count		equ	0x03
chirp_duty	equ	0x07
chirp_period	equ	0x35
;*************  BANK0  RAM *****************
	ORG 20H 	;BANK0 MEMORY 


DELAY1		RES 1	;TEMP REG FOR DELAY ROUTINES
DELAY2		RES 1	;TEMP REG FOR DELAY ROUTINES
shift_count 	res 1	;Shifting output routine
sft_reg 	res 1	;Register used in the shifting routine
led_1		res	1
led_2		res	1
led_3		res	1
led_4		res	1
led_5		res	1
input_1		res	1
input_2		res	1
input_3		res	1
bounce_1	res	1
bounce_2	res	1
bounce_3	res	1
bounce_count	res	1
bounce_flag	res	1
audio1_out1	res	1
audio2_out1	res	1
audio3_out1	res	1
audio1_out2	res	1
audio2_out2	res	1
audio3_out2	res	1
video1_out1	res	1
video2_out1	res	1
video3_out1	res	1
video1_out2	res	1
video2_out2	res	1
video3_out2	res	1
out1_last1	res	1
out1_last2	res	1
out1_last3	res	1
out2_last1	res	1
out2_last2	res	1
out2_last3	res	1
input_flag	res	1
chirp_count1	res	1
chirp_count2	res	1
chirp_flag	res	1
;***************  RESET  ****************************
	ORG 0
RESET   CALL INIT
	GOTO MAIN

;*************	INTERRUPTS  *************************
	ORG 4H
	RETFIE

;************** INIT  ******************************

INIT		BANK1
		BSF 	ADCON1,PCFG2	;porta is digital i/o
		BSF 	ADCON1,PCFG1
		BCF 	OPTION_REG,7	;ENABLE PORT B WEAK PULL-UPS
		clrf	TRISB
		bsf	TRISB,1
		movlw	0xff
		movwf	TRISA
		bcf	TRISA,5
		clrf	TRISC
		BANK0
		movlw 	0x08
		movwf 	shift_count
		movlw	0x73
		movwf	out2_last1
		movlw	0x6B
		movwf	out1_last1
		movwf	led_1
		movlw	0xff
		movwf	led_2
		movwf	led_3
		movwf	led_4
		movwf	led_5
		movwf	audio1_out1
		movwf	audio2_out1
		movwf	audio3_out1
		movwf	audio1_out2
		movwf	audio2_out2
		movwf	audio3_out2
		movwf	video1_out1
		movwf	video2_out1
		movwf	video3_out1
		movwf	video1_out2
		movwf	video2_out2
		movwf	video3_out2
		movwf	out1_last2
		movwf	out1_last3
		movwf	out2_last2
		movwf	out2_last3
		bcf	audio1_out1,2
		bcf	audio1_out2,2
		bcf	video1_out1,2
		bcf	video1_out2,2
		clrf	bounce_flag
		clrf	input_flag
		clrf	chirp_flag
		movlw	chirp_duty
		movwf	chirp_count2
		movlw	chirp_period
		movwf 	chirp_count1
		RETURN
;*********************************************************
MAIN		clrwdt
		call	input
		call	debounce
		call	led_ctrl
		call	chirp
		call	led_output
		call	delay
		goto	main
;**************************************************
input		bcf	PORTA,sel0
		bsf	PORTB,sel1
		bsf	PORTC,sel2
		movf	PORTA,w
		movwf	input_1
		bsf	input_1,5
		btfss	PORTB,1
		bcf	input_1,5
		movlw	0xC1
		iorwf	input_1,1
		bsf	PORTA,sel0
		bcf	PORTB,sel1
		bsf	PORTC,sel2
		movf	PORTA,w
		movwf	input_2
		bsf	input_2,5
		btfss	PORTB,1
		bcf	input_2,5
		movlw	0xC0
		iorwf	input_2,1
		bsf	PORTA,sel0
		bsf	PORTB,sel1
		bcf	PORTC,sel2
		movf	PORTA,w
		movwf	input_3
		bsf	input_3,5
		btfss	PORTB,1
		bcf	input_3,5
		movlw	0xC0
		iorwf	input_3,1
		return
;**************************************************
debounce	btfsc	bounce_flag,0
		goto	release
		movlw	0xff
		subwf	input_1,w
		btfss	STATUS,Z
		goto	pressed_1
		movlw	0xff
		subwf	input_2,w
		btfss	STATUS,Z
		goto	pressed_2
		movlw	0xff
		subwf	input_3,w
		btfsc	STATUS,Z
		return
		goto	pressed_3
pressed_1	movf	bounce_1,w
		subwf	input_1,w
		btfss	STATUS,Z
		goto	reset_bounce
		goto	bounce_check
pressed_2	movf	bounce_2,w
		subwf	input_2,w
		btfss	STATUS,Z
		goto	reset_bounce
		goto	bounce_check
pressed_3	movf	bounce_3,w
		subwf	input_3,w
		btfss	STATUS,Z
		goto	reset_bounce
bounce_check	decfsz	bounce_count,1
		return
		bsf	bounce_flag,0
		bsf	input_flag,0
		movlw	b_count
		movwf	bounce_count
		return
release		movlw	0xFF
		subwf	input_1,w
		btfss	STATUS,Z
		goto	reset_release
		movlw	0xff
		subwf	input_2,w
		btfss	STATUS,Z
		goto	reset_release
		btfss	input_3,7
		goto	reset_release
		decfsz	bounce_count,1
		return
		bcf	bounce_flag,0
		movlw	b_count
		movwf	bounce_count
		return
reset_bounce	movf	input_1,w
		movwf	bounce_1
		movf	input_2,w
		movwf	bounce_2
		movf	input_3,w
		movwf	bounce_3
reset_release	movlw	b_count
		movwf	bounce_count
		return			
;**************************************************
led_output	movf	led_1,w
		call	sft_out
		movf	led_2,w
		call	sft_out
		movf	led_3,w
		call	sft_out
		movf	led_4,w
		call	sft_out
		movlw 	0x04
		movwf 	shift_count
		movf	led_5,w
		call	sft_out
		bsf	PORTB,strb		;set strobe
		bcf	PORTB,strb
		return
	
;***********************************
sft_out		movwf	sft_reg
		bcf PORTB,led_clk	;led clock
		bcf PORTB,strb		;strobe
shift1		bcf PORTB,sft_dat
		btfsc SFT_REG,7
		bsf PORTB,sft_dat
		bsf PORTB,led_clk
		bsf PORTB,led_clk
		bcf PORTB,led_clk
		rlf SFT_REG,1
		decfsz shift_count,1
		goto shift1
		movlw 	0x08
		movwf 	shift_count
		return


;****************************************************
led_ctrl	btfss	input_flag,0
		return
		bcf	input_flag,0
		btfsc	input_1,5	;check if audio button pressed
		goto	check_sw2
		btfss	led_1,7
		return
		bcf	led_1,7
		bsf	led_1,2
		bsf	led_1,1
		bsf	led_1,0
		movlw	0xFF
		movwf	led_2
		movwf	led_3
		movlw	0x67
		iorwf	led_1,1
		btfsc	led_1,4		;check out1
		goto	sw1_output2
		bsf	led_1,3
		movf	audio1_out1,w
		andwf	led_1,1
		movf	audio2_out1,w
		andwf	led_2,1
		movf	audio3_out1,w
		andwf	led_3,1
		return
sw1_output2	bcf	led_1,3
		bsf	led_1,4
		movf	audio1_out2,w
		andwf	led_1,1
		movf	audio2_out2,w
		andwf	led_2,1
		movf	audio3_out2,w
		andwf	led_3,1
		return
check_sw2	btfsc	input_1,4
		goto	check_sw3
		btfss	led_1,6
		return
		bcf	led_1,6
		bsf	led_1,2
		bsf	led_1,1
		bsf	led_1,0
		movlw	0xFF
		movwf	led_2
		movwf	led_3
		movlw	0xA7
		iorwf	led_1,1
		btfsc	led_1,4
		goto	sw2_output2
		bsf	led_1,5
		movf	video1_out1,w
		andwf	led_1,1
		movf	video2_out1,w
		andwf	led_2,1
		movf	video3_out1,w
		andwf	led_3,1
		return
sw2_output2	bcf	led_1,3
		movf	video1_out2,w
		andwf	led_1,1
		movf	video2_out2,w
		andwf	led_2,1
		movf	video3_out2,w
		andwf	led_3,1
		return
check_sw3	btfsc	input_1,3
		goto	check_sw4
		bsf	led_1,7
		bsf	led_1,6
		bcf	led_1,5
		return
check_sw4	btfsc	input_1,2
		goto	check_sw5
		btfss	led_1,4
		return
		movf	led_1,w
		movwf	out2_last1
		movf	led_2,w
		movwf	out2_last2
		movf	led_3,w
		movwf	out2_last3
		movf	out1_last1,w
		movwf	led_1
		movf	out1_last2,w
		movwf	led_2
		movf	out1_last3,w
		movwf	led_3
		bsf	led_1,3
		bcf	led_1,4
		return
check_sw5	btfsc	input_1,1
		goto	check_sw6
		btfss	led_1,3
		return
		movf	led_1,w
		movwf	out1_last1
		movf	led_2,w
		movwf	out1_last2
		movf	led_3,w
		movwf	out1_last3
		movf	out2_last1,w
		movwf	led_1
		movf	out2_last2,w
		movwf	led_2
		movf	out2_last3,w
		movwf	led_3
		bcf	led_1,3
		bsf	led_1,4
		return
check_sw6	bsf	led_1,2
		bsf	led_1,1
		bsf	led_1,0
		movlw	0xFF
		movwf	led_2
		movwf	led_3
		btfsc	input_2,5
		goto	check_sw7
		movlw	0xFB
		andwf	led_1,1
		goto	next_check
check_sw7	btfsc	input_2,4
		goto	check_sw8
		movlw	0xFD
		andwf	led_1,1
		goto	next_check
check_sw8	btfsc	input_2,3
		goto	check_sw9
		movlw	0xFE
		andwf	led_1,1
		goto	next_check
check_sw9	btfsc	input_2,2
		goto	check_sw10
		movlw	0x7F
		movwf	led_2
		goto	next_check
check_sw10	btfsc	input_2,1
		goto	check_sw11
		movlw	0xBF
		movwf	led_2
		goto	next_check
check_sw11	btfsc	input_2,0
		goto	check_sw12
		movlw	0xDF
		movwf	led_2
		goto	next_check
check_sw12	btfsc	input_3,5
		goto	check_sw13
		movlw	0xEF
		movwf	led_2
		goto	next_check
check_sw13	btfsc	input_3,4
		goto	check_sw14
		movlw	0xF7
		movwf	led_2
		goto	next_check
check_sw14	btfsc	input_3,3
		goto	check_sw15
		movlw	0xFB
		movwf	led_2
		goto	next_check
check_sw15	btfsc	input_3,2
		goto	check_sw16
		movlw	0xFD
		movwf	led_2
		goto	next_check
check_sw16	btfsc	input_3,1
		goto	check_sw17
		movlw	0xFE
		movwf	led_2
		goto	next_check
check_sw17	btfsc	input_3,0
		goto	next_check		;reset
		bcf	led_3,7
next_check	btfsc	led_1,4
		goto	output_2
		btfss	led_1,6
		goto	output1_video
output1_audio	movf	led_1,w
		movwf	audio1_out1
		movlw	0xF8
		iorwf	audio1_out1,1
		movf	led_2,w
		movwf	audio2_out1
		movf	led_3,w
		movwf	audio3_out1
		btfsc	led_1,5
		return
output1_video	movf	led_1,w
		movwf	video1_out1
		movlw	0xF8
		iorwf	video1_out1,1
		movf	led_2,w
		movwf	video2_out1
		movf	led_3,w
		movwf	video3_out1
		return
output_2	btfss	led_1,6
		goto	output2_video
output2_audio	movf	led_1,w
		movwf	audio1_out2
		movlw	0xF8
		iorwf	audio1_out2,1
		movf	led_2,w
		movwf	audio2_out2
		movf	led_3,w
		movwf	audio3_out2
		btfsc	led_1,5
		return
output2_video	movf	led_1,w
		movwf	video1_out2
		movlw	0xF8
		iorwf	video1_out2,1
		movf	led_2,w
		movwf	video2_out2
		movf	led_3,w
		movwf	video3_out2
		return
;**********************************************************
chirp		btfsc	chirp_flag,0
		goto	do_chirp
		decfsz	chirp_count1,1
		return
		bsf	chirp_flag,0
		movlw	chirp_period
		movwf	chirp_count1
		return
do_chirp	btfsc	led_1,4
		goto	out2_chirp
		movf	audio1_out1,w
		andwf	video1_out1,w
		andwf	led_1,1
		movf	audio2_out1,w
		andwf	video2_out1,w
		andwf	led_2,1
		movf	audio3_out1,w
		andwf	video3_out1,w
		andwf	led_3,1
		goto	chirp_over?
out2_chirp	movf	audio1_out2,w
		andwf	video1_out2,w
		andwf	led_1,1
		movf	audio2_out2,w
		andwf	video2_out2,w
		andwf	led_2,1
		movf	audio3_out2,w
		andwf	video3_out2,w
		andwf	led_3,1
chirp_over?	decfsz	chirp_count2
		return
		bcf	chirp_flag,0
		movlw	chirp_duty
		movwf	chirp_count2
		btfss	led_1,5
		return
		bsf	led_1,2
		bsf	led_1,1
		bsf	led_1,0
		btfsc	led_1,4
		goto	chirp_out2
		btfsc	led_1,7
		goto	chirp_video1
		movf	audio1_out1,w
		andwf	led_1,1
		movf	audio2_out1,w
		movwf	led_2
		movf	audio3_out1,w
		movwf	led_3
		return
chirp_video1	movf	video1_out1,w
		andwf	led_1,1
		movf	video2_out1,w
		movwf	led_2
		movf	video3_out1,w
		movwf	led_3
		return
chirp_out2	btfsc	led_1,7
		goto	chirp_video2
		movf	audio1_out2,w
		andwf	led_1,1
		movf	audio2_out2,w
		movwf	led_2
		movf	audio3_out2,w
		movwf	led_3
		return
chirp_video2	movf	video1_out2,w
		andwf	led_1
		movf	video2_out2,w
		movwf	led_2
		movf	video3_out2,w
		movwf	led_3
		return		
		
		

;****************  DELAY ROUTINE *****************************
; INIT DELAY 2 BEFORE ENTERING
; DELAY=:: DELAY1(255*1/1.53MHZ*2 * DELAY2)
; DELAY2 = 15 FOR RELAY PULSE(5mS)
; DELAY2 = 255 4 TIMES FOR VISIBLE DELAY 
DELAY
	MOVLW 0X07
DEL1	MOVWF DELAY1
DEC1	CLRWDT
	DECFSZ DELAY1,F
	GOTO DEC1
	DECFSZ DELAY2,F
	GOTO DEL1
	RETURN
	END
