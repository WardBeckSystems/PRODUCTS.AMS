;Audio Monitor Switcher(AMS4)
;custom software for rogers
;version c101 based on ams4 version 101.
;the customization keeps input one on all the time ,digital inputs are disabled/ and digital chips are removed
;
	list	p=16C73A
	#include "P16C73A.INC"
;************ CPU CONTROL MACROS **********

bank0	MACRO
	BCF STATUS,5
	ENDM

bank1	MACRO
	BSF STATUS,5
	ENDM

BINIT		EQU 	0X4F
bounce_num	equ	0x05
xpt1		equ	0x02
xpt2		equ	0x00
xpt3		equ	0x01
xpt4		equ	0x07
digital		equ	0x03
analog		equ	0x05
e0		equ	0x03
e1		equ	0x02
e2		equ	0x01
mute_num	equ	0x30


		org	0
reset		call 	init
		goto	main
	
		org	20h
DELAY1		RES 	1	;TEMP REG FOR DELAY ROUTINES
DELAY2		RES 	1	;TEMP REG FOR DELAY ROUTINES
input		res	1
output		res	1
bounce_reg	res	1
bounce_count	res	1
mute_count	res	1
mute_led	res	1
input_flag	res	1
bounce_flag	res	1
mute_flag	res	1

		ORG 	4H		
		RETFIE
;***********************************************
init		BANK1
		BSF 	ADCON1,PCFG2	;porta is digital i/o
		BSF 	ADCON1,PCFG1
		BCF 	OPTION_REG,7	;ENABLE PORT B WEAK PULL-UPS
		movlw	0x0F
		movwf	TRISB
		movlw	0x0E
		movwf	TRISA
		movlw	0x40
		movwf	TRISC
		BANK0
		movlw	0x10
		movwf	PORTB
		movwf	mute_led
		clrf	PORTC
		bsf	PORTC,xpt2
		bsf	PORTC,xpt3
		bsf	PORTC,xpt4
		bsf	PORTC,ANALOG
		bsf	PORTC,DIGITAL
		bsf	PORTA,4
		movlw	mute_num
		movwf	mute_count
		clrf	input_flag
		clrf	mute_flag
		return
		
;***********************************************
main		clrwdt
		call	input_routine
		call	debounce
		;call	control
		call	control1
		call	delay
		;call	digital_check
		call	mute_check
		goto	main

;***********************************************
input_routine	movf	PORTB,w
		movwf	input
		movlw	0xf0
		iorwf	input,1
		return
;***********************************************
debounce	btfsc	bounce_flag,0
		goto	release
		movlw	0xFF
		subwf	input,w
		btfsc	STATUS,Z
		goto	reset_count
		movf	bounce_reg,w
		subwf	input,w
		btfss	STATUS,Z
		goto	set_debounce
		decfsz	bounce_count,1
		return
		bsf	bounce_flag,0
		bsf	input_flag,0
reset_count	movlw	bounce_num
		movwf	bounce_count
		return
release		movlw	0xFF
		subwf	input,w
		btfss	STATUS,Z
		goto	reset_count
		decfsz	bounce_count,1
		return
		bcf	bounce_flag,0
		goto	reset_count
set_debounce	movf	input,w
		movwf	bounce_reg
		goto	reset_count

;*********************************************
control	
		btfss	input_flag,0
		return
		bcf	input_flag,0
		clrf	mute_led
		btfsc	input,0
		goto	sw2
		bsf	PORTC,xpt2
		bsf	PORTC,xpt3
		bsf	PORTC,xpt4
		bcf	PORTC,xpt1
		btfsc	PORTB,4
		return
		clrf	PORTB
		bsf	PORTB,4
		bsf	mute_led,4
		bcf	PORTC,analog
		bsf	PORTC,digital
		return
sw2		btfsc	input,1
		goto	sw3
		bsf	PORTC,xpt1
		bcf	PORTC,xpt3
		bsf	PORTC,xpt4
		bsf	PORTC,xpt2
		btfsc	PORTB,6
		return
		clrf	PORTB
		bsf	PORTB,6
		bsf	mute_led,6
		bcf	PORTC,analog
		bsf	PORTC,digital
		return
sw3		btfsc	input,2
		goto	sw4
		bsf	PORTC,xpt1
		bcf	PORTC,xpt2
		bsf	PORTC,xpt4
		bsf	PORTC,xpt3
		btfsc	PORTB,5
		return
		clrf	PORTB
		bsf	PORTB,5
		bsf	mute_led,5		
		bcf	PORTC,analog
		bsf	PORTC,digital
		return
sw4		btfsc	input,3
		goto	reset
		bsf	PORTC,xpt1
		bsf	PORTC,xpt2
		bsf	PORTC,xpt3
		bcf	PORTC,xpt4
		btfsc	PORTB,7
		return
		clrf	PORTB
		bsf	PORTB,7
		bsf	mute_led,7
		bcf	PORTC,analog
		bsf	PORTC,digital
		return
;*********************************************
control1	btfss	PORTC,6
		return
		bcf porta,0
		btfss	input_flag,0
		return
		bcf	input_flag,0
		clrf	mute_led
		btfsc	input,0
		goto	sw21
		bcf	PORTC,xpt1
		bsf	PORTC,xpt2
		bsf	PORTC,xpt3
		bsf	PORTC,xpt4
	;	btfsc	PORTB,4
	;	return
		clrf	PORTB
		bsf	PORTB,4
		bsf	mute_led,4
	;	bsf	PORTC,analog
	;	bsf	PORTC,digital
		return
sw21		btfsc	input,1
		goto	sw31
		bcf	PORTC,xpt1
		bcf	PORTC,xpt3
		bsf	PORTC,xpt4
		bsf	PORTC,xpt2
		btfsc	PORTB,6
		return
		clrf	PORTB
		bsf	PORTB,4
		bsf	PORTB,6
		bsf	mute_led,6
	bsf	mute_led,4
	;	bsf	PORTC,analog
	;	bsf	PORTC,digital
		return
sw31		btfsc	input,2
		goto	sw41
		bcf	PORTC,xpt1
		bcf	PORTC,xpt2
		bsf	PORTC,xpt4
		bsf	PORTC,xpt3
		btfsc	PORTB,5
		return
		clrf	PORTB
		bsf	PORTB,4
		bsf	PORTB,5
		bsf	mute_led,5	
	bsf	mute_led,4	
	;	bsf	PORTC,analog
	;	bsf	PORTC,digital
		return
sw41		btfsc	input,3
		goto	reset
		bcf	PORTC,xpt1
		bsf	PORTC,xpt2
		bsf	PORTC,xpt3
		bcf	PORTC,xpt4
		btfsc	PORTB,7
		return
		clrf	PORTB
		bsf	PORTB,4
		bsf	PORTB,7
		bsf	mute_led,7
	bsf	mute_led,4
	;	bsf	PORTC,analog
	;	bsf	PORTC,digital
		return
;*********************************************
digital_check	
		btfss	PORTA,e0
		goto	got_lock
		btfss	PORTA,e1
		goto	got_lock
		btfss	PORTA,e2
		goto	got_lock
		bcf	PORTA,0
		btfss	mute_flag,0
		bsf	PORTC,digital
		btfss	mute_flag,0
		bsf	PORTC,analog
		bsf	PORTA,4
		nop
		bcf	PORTA,4
		return
got_lock	bsf	PORTA,0
		btfss 	mute_flag,0
		bcf	PORTC,digital
		btfss	mute_flag,0
		bcf	PORTC,analog
		bsf	PORTA,4
		nop
		bcf	PORTA,4
		return
;*********************************************
mute_check
		btfsc	PORTC,6
		goto	mute_before?
		bsf	mute_flag,0
		bsf	PORTC,digital
		bcf	PORTC,analog
		bsf	PORTC,4
		decfsz	mute_count,1
		return
		movlw	mute_num
		movwf	mute_count		
		btfss	mute_flag,1
		goto	led_off
		bcf	mute_flag,1
		movf	mute_led,w
		movwf	PORTB
		return
led_off		clrf	PORTB
		bsf	mute_flag,1
		return
mute_before?	btfss	mute_flag,0
		return
		bcf	PORTC,4
		clrf	mute_flag
		movf	mute_led,w
		movwf	PORTB
		bsf	PORTC,digital
		bsf	PORTC,analog
		bcf	input_flag,0
		return
;*********************************************	
DELAY		MOVLW 0X07
DEL1		MOVWF DELAY1
DEC1		CLRWDT
		DECFSZ DELAY1,F
		GOTO DEC1
		DECFSZ DELAY2,F
		GOTO DEL1
		RETURN
		END
	
