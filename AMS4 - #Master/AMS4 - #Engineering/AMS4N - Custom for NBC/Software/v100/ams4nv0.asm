;Audio Monitor Switcher(AMS4)
;version 1.00
;July 9, 2005
;
;This is a modified AMS4 with four pushbuttons instead
;of 2 pushbuttons and a display.

 
	ERRORLEVEL -302
	
	#INCLUDE "P16f874.INC"
	#INCLUDE "INIT.ASM"
	;#INCLUDE "EE_DATA.ASM"
	;#INCLUDE "MODE.ASM"
		
;***********************************************
program
		clrwdt

		call	reg1
		call	reg2
		call	reg4
		call	reg6
		call	reg17
		
main		clrwdt

		call	input_routine
		call	debounce
		call	read8415
		call	auto_detect
		call	display_setup
		call	output_control
		
		clrwdt

		call	phase
		call 	mute_check
		call	mute_counter
		call	processdata
		call	lock_count
		call	reg2
		call	reg4
		
		goto	main

;***********************************************
input_routine	clrf 	input
		btfss	PORTb,7		;pb1
		bsf	input,1
		btfss	PORTb,6		;pb2
		bsf 	input,2
		btfss	portd,2		;pb3
		bsf	input,3
		btfss	portd,3		;pb4
		bsf	input,4
		return

;***********************************************
debounce	btfsc	bounce_flag,0
		goto	release
		movf	input,w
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
		bsf 	txflags,0
		bcf 	press_flag,2
		
		bsf	disctl,0	;refresh lock status
		bsf 	disctl,1
				
reset_count	movlw	bounce_num
		movwf	bounce_count
		return
release		movf	input,w
		btfss	STATUS,Z
		goto	reset_count
		decfsz	bounce_count,1
		return
		bcf	bounce_flag,0
		bsf 	press_flag,2
		goto	reset_count
set_debounce	movf	input,w
		movwf	bounce_reg
		goto	reset_count

;****************  read cs8415 *****************************
;set address 16 to read lock bit
;test for lock
;return
read8415	
		bcf 	portb,2			;cs8415 chip select = 0
		movlw 	b'00100000'		; address + write bit (bit0=0 for write)
		movwf 	temp0
		call 	shiftout
		movlw 	16			;address of receive error register
		movwf 	temp0
		call 	shiftout
		bsf 	portb,2			;cs8415 chip select = 1
		nop
		nop
		bcf 	portb,2			;cs8415 chip select = 0
		movlw 	b'00100001'		; address + write bit (bit0=0 for write)
		movwf 	temp0
		call 	shiftout		;set read mode

		call 	shiftin			;read data into temp
		bsf 	portb,2			;cs8415 chip select = 1
		movf 	temp2,w
		bcf 	cs8415_16,0
		btfsc 	temp2,4			;
		bsf 	cs8415_16,0	
		
		return

;*********************************************
auto_detect
		btfsc 	disctl,0	;check if is locked
		goto 	no_lock
		goto 	sig_lock

sig_lock
		btfsc 	lock,0		;check if already locked
		goto 	switch_state	;if not goto switch state

		movlw 	0x0f
		movwf 	bcount
		movwf 	bcount1
		return
switch_state
		decfsz 	bcount1,f	
		return

		movlw 	0x0f
		movwf 	bcount1
		movwf 	bcount
		bcf 	lock,0		;if locked change state to lock
		return
no_lock
		decfsz 	bcount,f
		return
	
		movlw	b'10000000'	;if not locked change xlr and bnc
		xorwf	ee_data,f
		movlw 	0x0f
		movwf	bcount
		movwf 	bcount1
		bsf 	lock,0		;state is unlocked
		
		btfss	ee_data,7		;75 or 110
		bcf	PORTC,0
		btfss	ee_data,7
		bsf	PORTA,1

		btfsc	ee_data,7
		bsf	PORTC,0
		btfsc	ee_data,7
		bcf	PORTA,1
		
		return

;*********************************************
display_setup	btfss	input_flag,0
		return
		bcf	input_flag,0
		bsf	input_flag,1	;allow output control
		bsf	input_flag,6	;unlock first

		btfsc 	input,1
		goto 	pb1_led
		btfsc 	input,2
		goto 	pb2_led
		btfsc	input,3
		goto	pb3_led
		btfsc	input,4
		goto	pb4_led
		return

pb1_led
		bsf	porte,2		;pb1 led
		bcf	porte,0		;pb2 led
		bcf	porte,1		;pb3_led
		bcf	portd,0		;pb4_led
		clrf	sourcea
		bsf	sourcea,0	;analog 1
		
		movlw	cs8415reg2s3
		movwf	cs8415reg2	;digital 1
		movlw	cs8415reg4def
		movwf 	cs8415reg4
		
		goto	sw_source	
pb2_led
		bsf	porte,0		;pb2 led
		bcf	porte,1		;pb3_led
		bcf	portd,0		;pb4_led
		bcf	porte,2		;pb1 led
		clrf	sourcea
		bsf	sourcea,1	;analog 2
		
		movlw	cs8415reg2s4
		movwf 	cs8415reg2
		movlw	cs8415reg4def
		movwf 	cs8415reg4
		
		goto	sw_source
pb3_led
		bsf	porte,1		;pb3_led
		bcf	portd,0		;pb4_led
		bcf	porte,2		;pb1 led
		bcf	porte,0		;pb2 led
		clrf	sourcea
		bsf	sourcea,2	;analog 3
		
		movlw	cs8415reg2s1
		movwf	cs8415reg2
		movlw	cs8415reg4def
		movwf 	cs8415reg4
		
		goto	sw_source
pb4_led
		bsf	portd,0		;pb4_led
		bcf	porte,2		;pb1 led
		bcf	porte,0		;pb2 led
		bcf	porte,1		;pb3_led
		clrf	sourcea
		bsf	sourcea,3	;analog 4
		
		movlw	cs8415reg2s2	;digital 4
		movwf	cs8415reg2
		movlw	cs8415reg4def
		movwf 	cs8415reg4
		
		goto	sw_source

sw_source	
		;bsf 	mode,0		;analog mode for now
		return

;**************************************************
output_control	btfss	sourcea,0		;analog input 1
		goto	in2
		bsf	PORTC,xpt2
		bsf	PORTC,xpt3
		bsf	PORTC,xpt4
		
		btfsc	mute_flag,0
		goto	mute_source1

unmute_source1
		btfss	disctl,0
		bsf	PORTC,xpt1
		btfsc	disctl,0
		bcf	PORTC,xpt1
		
		btfss	disctl,0
		bcf	PORTa,xptaes
		btfsc	disctl,0
		bsf	PORTa,xptaes

		return

mute_source1
		bsf	PORTC,xpt1
		bsf	PORTA,xptaes
		return

in2		
		btfss	sourcea,1		;analog input 2
		goto	in3
		bsf	PORTC,xpt1
		bsf	PORTC,xpt3
		bsf	PORTC,xpt4
		
		btfsc	mute_flag,0
		goto	mute_source2

unmute_source2
		btfss	disctl,0
		bsf	PORTC,xpt2
		btfsc	disctl,0
		bcf	PORTC,xpt2
		
		btfss	disctl,0
		bcf	PORTa,xptaes
		btfsc	disctl,0
		bsf	PORTa,xptaes
		return

mute_source2
		bsf	PORTC,xpt2
		bsf	PORTA,xptaes
		return

in3		
		btfss	sourcea,2		;analog input 3
		goto	in4
		bsf	PORTC,xpt1
		bsf	PORTC,xpt2
		bsf	PORTC,xpt4
		
		btfsc	mute_flag,0
		goto	mute_source3

unmute_source3
		btfss	disctl,0
		bsf	PORTC,xpt3
		btfsc	disctl,0
		bcf	PORTC,xpt3
		
		btfss	disctl,0
		bcf	PORTa,xptaes
		btfsc	disctl,0
		bsf	PORTa,xptaes
		return

mute_source3
		bsf	PORTC,xpt3
		bsf	PORTA,xptaes
		return

in4		
		btfss	sourcea,3		;analog input 4
		return
		bsf	PORTC,xpt1
		bsf	PORTC,xpt2
		bsf	PORTC,xpt3
		
		btfsc	mute_flag,0
		goto	mute_source4

unmute_source4
		btfss	disctl,0
		bsf	PORTC,xpt4
		btfsc	disctl,0
		bcf	PORTC,xpt4
		
		btfss	disctl,0
		bcf	PORTa,xptaes
		btfsc	disctl,0
		bsf	PORTa,xptaes
		return

mute_source4
		bsf	PORTC,xpt4
		bsf	PORTA,xptaes
		return

;**********  phase meter ********************
;adcon0,2 -a '1' starts conversion and a '0' indicates conversion complete

phase
		btfsc 	adcon0,2	;is conversion complete
		return			;no
		;bank1
		bank0
		;movf	ADRESL,W
		movf	ADRESH,W
		bank0
		movwf	temp4
		;movlw	200
		movlw	100		;phase threshold
		subwf	temp4,W
		btfsc	status,c
		bsf	PORTA,3		;turn on RED 
		btfss	status,c
		bcf	PORTA,3		;turn on GREEN
		bsf 	adcon0,2	;start conversion
		return
;*********************************************
mute_counter
		btfss	mute_flag,0	;is it in mute
		goto	leds_on

		decfsz	flash_counter,f
		return
		decfsz	flash_counter1,f
		return

		btfss	flash_leds,0
		goto	leds_on

		bcf	portd,0		;pb4_led
		bcf	porte,2		;pb1 led
		bcf	porte,0		;pb2 led
		bcf	porte,1		;pb3_led
		bcf	flash_leds,0	;turn on led next time
		movlw	flash1
		movwf 	flash_counter1
		return

leds_on
		btfsc	sourcea,3
		bsf	portd,0		;pb4_led
		btfsc 	sourcea,0
		bsf	porte,2		;pb1 led
		btfsc	sourcea,1
		bsf	porte,0		;pb2 led
		btfsc	sourcea,2
		bsf	porte,1		;pb3_led
		
		bsf	flash_leds,0	;turn off leds next time
		movlw	flash1
		movwf 	flash_counter1
		return
;*********************************************
mute_check	
		btfsc	PORTa,4
		goto	mute_before?
		bsf	mute_flag,0	;mute
		bsf	PORTa,5
		bsf	input_flag,1
		bsf	input_flag,4
		return
mute_before?
		btfss	mute_flag,0
		return
		bsf	input_flag,1	;update outputs
		bcf	input_flag,4
		bcf	mute_flag,0	;un-mute
		bcf	PORTa,5
		return


;**************process lock status from scanu *****************
;use disctl,0 to indicate aes lock in digital mode
;use disctl,1 to indicate carrier lock in sdi mode

processdata
		bcf	disctl,0
		btfsc 	cs8415_16,0	;is it in lock
		bsf 	disctl,0
		
		bcf 	disctl,1
		
		bcf	disctl,2
		movf 	disctl,w
		andlw	b'00000011'
		btfss	status,z
		bsf	disctl,2
		return

;*********************************************	
lock_count
		btfsc	input_flag,4	;if in mute don't check
		return

		btfss	input_flag,7	;source has been refreshed?
		goto 	regular_mode	;yes

	;no, then update source in lock/unlock delay	

		btfsc	disctl,2	;if set shut off crosspoint
		goto	unlock		

locked
		movlw	lock_num2
		movwf	lock_counter3
		clrf	lock_counter2

		decfsz	lock_counter,f
		return
		decfsz	lock_counter1,f
		return

		movlw	lock_num1		;change this for aes delay on.
		movwf	lock_counter1
		clrf	lock_counter
		
		bsf	input_flag,5		;signal is currently locked
		bcf	disctl,3		;signal is currently locked
		bcf	input_flag,7		;check regular lock/unlock conditions

		bsf	portd,1			;aes lock led
		return

unlock
		movlw	lock_num1
		movwf	lock_counter1
		clrf	lock_counter
			
		decfsz	lock_counter2,f
		return
		
		decfsz	lock_counter3,f
		return

		movlw	lock_num2
		movwf	lock_counter3
		clrf	lock_counter2

		bcf	input_flag,5		;signal is currently unlocked
		bsf	disctl,3		;signal is currently unlocked
		bcf	input_flag,7		;check regular lock/unlock conditions

		bcf	portd,1			;aes lock led
		return

regular_mode
		btfss	input_flag,5		;check if the signal was previously locked
		goto	reg_unlocked		;the signal was previously unlocked
		
		btfss	disctl,2		;check if the updated signal is unlocked
		return

		bsf 	porta,xptaes		;shut off the crosspoint slowly

		bsf	input_flag,7		;refresh lock/unlock conditions

		bsf	portd,1			;aes lock led
		return

reg_unlocked
		btfsc	disctl,2		;check if the updated signal is locked
		return
		
		bcf 	porta,xptaes		;turn on the crosspoint slowly
	
		bsf	input_flag,7		;refresh lock/unlock conditions

		bcf	portd,1			;aes lock led
		return
		
;****************  refresh cs8415 control registers *****************************
;this routine will refresh control registers 1-6,9 and 17
;values are stored in file registers 'cs8415regxx'
;using spi port on 8415
;

clk8415		macro			;clock pulse
		bsf 	portb,4
		bcf 	portb,4
		endm

refresh8415
		call	reg1
		call	reg2
		call	reg4
		call	reg6
		call	reg17

reg1
		movlw 	b'00100000'	; address + write bit (bit0=0 for write)
		movwf 	temp0
		movlw 	1		;address
		movwf 	temp1
		movf 	cs8415reg1,w
		movwf 	temp2
		call 	wr8415reg
		return

reg2
		movlw 	b'00100000'	; address + write bit (bit0=0 for write)
		movwf 	temp0
		movlw 	2		;address
		movwf 	temp1
		movf 	cs8415reg2,w
		movwf 	temp2
		call 	wr8415reg
		return

reg4
		movlw 	b'00100000'	; address + write bit (bit0=0 for write)
		movwf 	temp0
		movlw 	4		;address
		movwf 	temp1
		movf 	cs8415reg4,w
		movwf 	temp2
		call 	wr8415reg
		return

reg6
		movlw 	b'00100000'	; address + write bit (bit0=0 for write)
		movwf 	temp0
		movlw 	6		;address
		movwf 	temp1
		movf 	cs8415reg6,w
		movwf 	temp2
		call 	wr8415reg
		return

reg17
		movlw 	b'00100000'	; address + write bit (bit0=0 for write)
		movwf 	temp0
		movlw 	17		;address
		movwf 	temp1
		movf 	cs8415reg17,w
		movwf 	temp2
		call 	wr8415reg
		return

wr8415reg	;write  data into cs8415 control register
		;on entry temp0=address, temp1=map and temp2=data

		bcf 	portb,2		;cs8415 chip select = 0
		call 	shiftout		;send address first
		movf 	temp1,w
		movwf 	temp0
		call 	shiftout		;send map second
		movf 	temp2,w
		movwf 	temp0
		call 	shiftout		;send data third
		bsf 	portb,2		;cs8415 chip select = 1
		return

shiftout	;shift 8 bits in temp0 to cs8415

		bcf 	portb,1	;data out
		btfsc 	temp0,7	;msb first
		bsf 	portb,1
		clk8415

		bcf 	portb,1	;data out
		btfsc 	temp0,6	;msb first
		bsf 	portb,1
		clk8415

		bcf 	portb,1	;data out
		btfsc 	temp0,5	;msb first
		bsf 	portb,1
		clk8415

		bcf 	portb,1	;data out
		btfsc 	temp0,4	;msb first
		bsf 	portb,1
		clk8415

		bcf 	portb,1	;data out
		btfsc 	temp0,3	;msb first
		bsf 	portb,1
		clk8415

		bcf 	portb,1	;data out
		btfsc 	temp0,2	;msb first
		bsf 	portb,1
		clk8415

		bcf 	portb,1	;data out
		btfsc 	temp0,1	;msb first
		bsf 	portb,1
		clk8415

		bcf 	portb,1	;data out
		btfsc 	temp0,0	;msb first
		bsf 	portb,1
		clk8415
		return

shiftin	
;shift 8 bits into temp2

		clrf 	temp2
		btfsc 	portb,0	;msb first
		bsf 	temp2,7	;data out
	
		clk8415
		btfsc 	portb,0	;msb first
		bsf 	temp2,6	;data out

		clk8415
		btfsc 	portb,0	;msb first
		bsf 	temp2,5	;data out

		clk8415
		btfsc 	portb,0	;msb first
		bsf 	temp2,4	;data out
	
		clk8415
		btfsc 	portb,0	;msb first
		bsf 	temp2,3	;data out
	
		clk8415
		btfsc 	portb,0	;msb first
		bsf 	temp2,2	;data out
	
		clk8415
		btfsc 	portb,0	;msb first
		bsf 	temp2,1	;data out
	
		clk8415
		btfsc 	portb,0	;msb first
		bsf 	temp2,0	;data out
		return

		END
	
