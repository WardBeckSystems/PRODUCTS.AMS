;Audio Monitor Switcher(AMS4)
;version 2.00
;July 25, 2001
;
;This version of software is AMS4 issue 4 PCBs
;and communication with the DEMUX-1 board
;for sdi signals.
;Special features include an sdi check which allows
;for the AMS4 to be sold without the demux-1 board.
;Another feature is the auto detect feature which
;allows the user to place any aes signal into the
;rear termination and the AMS4 will acknowledge it
;on the appropriate crosspoint.
;
;version 2.01
;August 28, 2001
;
;This version of software can distinguish between
;the two pairs of audio in one group of sdi signals.
;Therefore, using the 8420 and the Demux board to 
;relay audio lock information.
 
	ERRORLEVEL -302
	
	#INCLUDE "P16f874.INC"

;************ CPU CONTROL MACROS **********

BANK0		MACRO
		BCF STATUS,5
    		BCF STATUS,6
		ENDM

BANK1		MACRO
		BSF STATUS,5
		BCF STATUS,6
		ENDM

BANK2		MACRO
		BCF STATUS,5
		BSF STATUS,6
		ENDM

BANK3		MACRO
		BSF STATUS,5
		BSF STATUS,6
		ENDM

write		macro
		bcf porte,2	;DISPLAY write pulse
		nop
		bsf porte,2
		ENDM

address0	macro
		bcf porte,1	;a1 = 0 set for char ram digit0
		bcf porte,0	;a0 = 0
		ENDM

address1	macro
		bsf porte,1	;a1 = 0 set for char ram digit1
		bcf porte,0	;a0 = 1
		ENDM

address2	macro
		bcf porte,1	;a1 = 1 set for char ram digit2
		bsf porte,0	;a0 = 0
		ENDM

address3	macro
		bsf porte,1	;a1 = 1 set for char ram digit3
		bsf porte,0	;a0 = 1
		ENDM

BINIT		EQU 	0X4F
;bounce_num	equ	0x05
bounce_num	equ	0x0A
xpt1		equ	0x02
xpt2		equ	0x03
xpt3		equ	0x04
xpt4		equ	0x05
xptaes		equ	0x02
lock_num	equ	0x07
;lock_num1	equ	0x06
;lock_num2	equ	0x07
lock_num1	equ	10		;aes lock xpt
lock_num2	equ	4		;aes unlock xpt
lock_num3	equ	10

;EEPROM	CONSTANTS
eepgd		equ	0x07
wren		equ	0x02
wr		equ	0x01
rd		equ	0x00

;DISPLAY CONSTANTS
charS		equ	b'11010011'
charD		equ	b'11000100'
charA		equ	b'11000001'
charE		equ	b'11000101'
charN		equ	b'11001110'
charL		equ	b'11001100'
charG		equ	b'11000111'
charI		equ	b'11001001'
charblank	equ	b'10100000'
charm		equ	b'11001101'
charu		equ	b'11010101'
chart		equ	b'11010100'
charv		equ	b'11010110'

char0		equ	b'10110000'
char1		equ	b'10110001'
char2		equ	b'10110010'
char3		equ	b'10110011'
char4		equ	b'10110100'
char5		equ	b'10110101'
char6		equ	b'10110110'
char7		equ	b'10110111'
char8		equ	b'10111000'

;cs8415 registers
cs8415reg1def	equ	b'00000000'
cs8415reg1mute	equ	b'00100000'

cs8415reg2off	equ	b'01000111'

cs8415reg2def	equ	b'01000000'
cs8415reg2s1	equ	b'01000001'
cs8415reg2s2	equ	b'01000010'
cs8415reg2s3	equ	b'01000011'
cs8415reg2s4	equ	b'01000100'
cs8415reg2mute 	equ	b'01000101'

cs8415reg4def	equ	b'01000001'
cs8415reg4stop	equ	b'00000001'

cs8415reg6def	equ	b'10101000'
;cs8415reg17def	equ	b'00010000'
cs8415reg17def	equ	b'00011111'

		org	0
reset		call 	init
		;goto	main
		goto	program

		org	20h
DELAY1		RES 	1	;TEMP REG FOR DELAY ROUTINES
DELAY2		RES 	1	;TEMP REG FOR DELAY ROUTINES
input		res	1
bounce_reg	res	1
bounce_count	res	1
input_flag	res	1
bounce_flag	res	1
mute_flag	res	1
dis0		res	1
dis1		res	1
dis2		res	1
dis3		res	1
mode		res	1
sourced		res	1
sources		res	1
sourcea		res	1
cs8415_16	res	1
cs8415reg1	res	1
cs8415reg2	res 	1
cs8415reg3	res	1
cs8415reg4	res 	1
cs8415reg6	res 	1
cs8415reg9	res	1
cs8415reg17	res 	1
temp0		res	1
temp1		res	1
temp2		res	1
temp4		res	1
txflags		res	1
polecount0	res	1
polecount1	res	1
polecount2	res 	1
tx0		res	1
tx1		res	1
uart0		res	1
uart2		res	1
comout2		res	1
comout3		res	1
lockflash0	res	1
lockflash1	res	1
lockflash2	res 	1
lockflash3	res 	1
lockflash4	res	1
lockflash5	res	1
lockflash6	res	1
lockflash7	res	1
lockflash8	res	1
lockflash9	res	1
lockflash10	res	1
lockflash11	res	1
lock_counter	res 	1
lock_counter1	res	1
lock_counter2	res	1
lock_counter3	res	1
window_counter	res	1
window_counter1	res	1
disctl		res	1
sdi_dis		res	1
aes_dis		res	1
analog_dis	res	1
lock		res	1
rem2		res	1
rem3		res	1
rem4		res	1
bcount		res	1
bcount1		res	1
bcount2		res	1
bcount3		res 	1
eeaddress	res	1
setup1		res	1
press_flag	res	1
temp		res	1
comout		res	1
count		res	1
read		res	1
ee_data		res	1	;aes75/110,x,x,*2,xpt4,xpt3,xpt2,xpt1
				;		x x
				;		0 0	analog
				;		0 1	digital
				;		1 0	sdi
				;		1 1	reserved
			
				
		ORG 	4H		
		RETFIE
;***********************************************
;************** INIT  ******************************
INIT
		bank0

		MOVLW 	B'11110111'	;rd,wr,a3,a2,a2,a1,a0
		MOVWF	PORTA

		MOVLW 	B'11111111'	;
		MOVWF 	PORTB

		MOVLW 	B'11111111'	;bi-directional data bus d7 ... d0
		MOVWF 	PORTC

		MOVLW	B'01111111'	;
		MOVWF 	PORTd

		MOVLW 	B'11111111'	;
		MOVWF 	PORTe

		BANK1
	
		MOVLW 	b'11110001'	;
		MOVWF 	TRISA
	
		MOVLW 	B'11001001'	;
		MOVWF 	TRISB
			
	 	BsF 	OPTION_REG,7	;ENABLE PORT B WEAK PULL-UPS
		
		MOVLW 	B'10000000'	;
		MOVWF 	TRISC
	
		MOVLW 	b'00000000'	;
		MOVWF 	TRISD

		MOVLW 	b'11100000'	;E2=AUD1 LED,E1=AUD2 LED,E0=ERROR LED
		MOVWF 	TRISE

		;BSF 	ADCON1,7	;RIGHT-JUSTIFIED FIRST 6 ZEROES
		BcF 	ADCON1,7	;LEFT-JUSTIFIED LAST 6 ZEROES
		BSF 	ADCON1,PCFG3	;porta/e is digital i/o
		BSF 	ADCON1,PCFG2
		BSF 	ADCON1,PCFG1
		BCF 	ADCON1,PCFG0

		BANK0
		
		bsf 	adcon0,7	;a/d clock=fosc/32
		bcf 	adcon0,6
		bcf 	adcon0,5	;analog input is ra0	
		bcf 	adcon0,4
		bcf 	adcon0,3
		bcf 	adcon0,2	;a 1 starts conversion,a 0 indicates conversion complete
		bsf 	adcon0,0	;turn a/d converter on

;***************** uart setup *****************************
		bank1
		movlw	b'00100000'
		movwf 	txsta
		movlw	7
		movwf	spbrg		;set 9600 baud
		bank0
		movlw	b'10010000'
		movwf	rcsta
		bcf	portc,1
		bcf	rcsta,4
		bsf	rcsta,4
;***********************************************************
	
		;bcf	PORTC,xpt1
		bsf 	PORTC,xpt1
		bSf	PORTC,xpt2
		bsf	PORTC,xpt3
		bSf	PORTC,xpt4
		bsf	porta,xptaes
		bsf	PORTA,1		;TURN OFF 110
		bcf	portc,0		;turn on 75
		bcf	PORTB,6		;TURN OFF MUTE TALLEY
		
		clrf	intcon
		clrf	input_flag
		clrf	mute_flag

		bsf	input_flag,7
		
		clrf	uart2
		clrf	comout
		movlw	10
		movwf	count
		movlw	100
		movwf	window_counter1
		clrf	press_flag
		clrf	lockflash0
		clrf	lockflash1
		clrf	lockflash5
		clrf	lockflash6
		clrf	lockflash8
		clrf	lockflash10
		movlw	lock_num1
		movwf	lock_counter1
		clrf	lock_counter
		movlw	lock_num2
		movwf	lock_counter3
		clrf	lock_counter2
		clrf	window_counter
		clrf	read
		movlw	5
		movwf	delay1
		movlw	lock_num
		movwf	lockflash2
		movwf	lockflash3
		movwf	lockflash4
		movwf	lockflash7
		movwf	lockflash9
		movwf	lockflash11
		clrf 	disctl
		bsf	disctl,3
		clrf	aes_dis
		clrf	sdi_dis
		clrf	analog_dis
		movlw 	250
		movwf 	comout3
		clrf 	comout2
		clrf 	uart0
		clrf 	tx0
		clrf 	tx1
		clrf	temp4
		movlw 	10
		movwf 	polecount1
		clrf	polecount0
		clrf 	txflags
		clrf	dis0
		clrf	dis1
		clrf	dis2
		clrf	dis3
		clrf	lock
		clrf 	rem2
		movlw 	128
		movwf 	rem3
		movlw 	75
		movwf 	rem4
		movlw	50
		movwf	polecount2
		movlw	0x05
		movwf 	bcount3
		movwf	bcount2
;read eeprom here
eecheck
		movlw 	10
		movwf 	eeaddress
		call 	eer		;read first time detect 'aaaa'	
		movf 	setup1,w
		xorlw 	0xaa
		btfss 	status,z
		goto 	nomatch
		movf 	setup1,w
		xorlw 	0xaa
		btfss 	status,z
		goto 	nomatch
;aaaa matched, read status
		movlw 	0
		movwf 	eeaddress
		call 	eer		;read analog	
		movf 	setup1,w
		movwf 	ee_data
		bsf	input_flag,2

nomatch		bsf 	txflags,0	;tx send data

		clrf 	sources
		clrf 	sourcea
		clrf 	sourced
		clrf	mode

		bsf	sources,0	;default analog mode source 1
		bsf	sourcea,0
		bsf	sourced,0
		bsf	mode,0

		bcf	portd,7		;blank display
		
		movlw	cs8415reg1def	
		movwf	cs8415reg1
		movlw	cs8415reg2def	
		movwf	cs8415reg2
		movlw	cs8415reg4def	
		movwf	cs8415reg4
		movlw	cs8415reg6def	
		movwf	cs8415reg6
		movlw	cs8415reg17def	
		movwf	cs8415reg17
		return
		
;***********************************************
program
		clrwdt
		clrf	temp
pdelay1		decfsz	temp,f
		goto	pdelay1

program1
		clrwdt
		call	send
		bank0

		call	receive
		btfss	comout,1	;finished sdi check
		goto	program1

		call	opening_window

		bSf	PORTB,5		;take 8415 out of reset
		
		call	translate
		call	display_setup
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
		call	unlock_source
		call	display_control
		call	refresh
		call	output_control
		
		clrwdt

		call	phase
		call	digital_output
		call	mute_check
		call	processdata
		call	lock_count
		call	reg2
		call	reg4
		call	eewrite

		btfss	comout,0
		goto 	main
		
		clrwdt
		call	communication_control
		call 	pole		;if in digital mode pole for lock status
		call 	scanuart		
		call 	loss_of_com
		;call 	processdata	
		call	tx_setup
		call	processdata
		call 	settxdata	;set transmit data registers and flags
		call 	txuart		;transmit status to mother board must call after processing.
		bank0	
		goto	main

;***********************************************
;comout,5 - sent 00000000
;comout,4 - wait for response
;comout,3 - sent 11101000
;comout,2 - send data 11101000
;comout,1 - sdi check complete
;comout,0 - data recieved correctly from sdi

send
		btfsc 	comout,2	;test busy flag, is a transmission in progress
		return

		bank1
		btfss	txsta,1		;is tsr empty
		return
		bank0
		
		btfsc	comout,3	;has tx0 been set
		goto 	txuart_2	;yes
		bsf	portc,1		;enable tx
		movlw	b'11101000'
		movwf	txreg		;send tx0
		bsf	comout,3
		return
txuart_2
		btfsc	comout,5
		goto	txuart_1
		movlw	b'01010101'
		movwf	txreg
		bsf	comout,5
		return

txuart_1
		bank1
		btfss	txsta,1		;is tsr empty
		return
		bank0

		bcf	portc,1		;disable tx
		bsf	comout,2	;transmission complete
		bsf	comout,4	;wait for response
		bcf	comout,3
		bcf	comout,5

		decfsz	count,f
		return

		bsf	comout,1
		return
;***********************************************
receive
		btfss	comout,4
		return

		btfsc	rcsta,2		;framing error
		goto 	restart4
		btfsc	rcsta,1		;overrun error
		goto	restart3
		
		btfsc	PIR1,5		;is RX buffer full
		goto 	scanu
	
		incfsz	comout2,f
		return
		incfsz	comout3,f
		return

		movlw	230
		movwf	comout3
		clrf	comout2
		bcf	comout,2
		bcf	comout,4
		return

scanu
		movf	rcreg,w		;yes, read received data
		andlw	b'11000000'
		movwf	uart2
		movlw	b'11000000'
		subwf	uart2,f
		btfsc	status,z
		bsf	comout,0	;data correct from sdi
		btfsc	comout,0
		bsf	comout,1	;sdi check complete
		movlw	250
		movwf	comout3
		clrf	comout2
		clrf	uart2
		return

restart3
		movf	rcreg,w
		movf	rcreg,w		;clear buffer
		bcf	rcsta,4
		nop
		nop
		bsf	rcsta,4
		return

restart4
		movf 	rcreg,w
		return

;***********************************************
opening_window
display_version
		clrwdt
		movlw	charv
		movwf	dis3
		movlw	char2
		movwf	dis2
		movlw	char0
		movwf	dis1
		movlw	char1
		movwf	dis0
		call	refresh
		decfsz	window_counter,f
		goto	display_version
		decfsz	window_counter1,f
		goto	display_version
		return
;***********************************************
input_routine	btfsc	mute_flag,0
		return

		clrf 	input
		btfss	PORTA,5
		bsf	input,1
		btfss	PORTA,4
		bsf 	input,2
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
		bank1
		bcf 	trisb,6	;set direction for mute tally output (protection)
		bank0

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
		
		;btfsc	cs8415_16,0
		;bsf	porta,xptaes
		return

;*********************************************
auto_detect
		btfss 	mode,1
		return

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

		movlw	lock_num
		movwf	lockflash2
		movwf	lockflash3
		movwf	lockflash4
		clrf	lockflash0
		clrf	lockflash1
		clrf	lockflash5
		bcf	aes_dis,0
		bcf	sdi_dis,0
		;clrf	disctl

		;bsf 	porta,xptaes	;shut off crosspoint

		bcf	disctl,0
		bcf 	disctl,1
		
		;bsf 	cs8415_16,0	;assume no lock

		;movlw	cs8415reg4stop
		;movwf	cs8415reg4
		;call	reg4

		;bcf 	PORTB,5		;RESET
		;NOP
		;NOP
		;NOP
		;bsf	PORTB,5

		btfsc 	input,1
		goto 	sw_mode 
		btfsc 	input,2
		goto 	sw_source
		return

sw_mode	
		btfss	comout,0
		goto	no_sdi

		btfsc	mode,2
		goto	back_to_analog
		bcf	status,c
		rlf	mode,f		;goto next format
		return
back_to_analog
		clrf	mode
		bsf	mode,0
		return
no_sdi
		movlw	b'00000011'
		xorwf	mode,f
		return

sw_source	
		btfsc	mode,0
		goto	analog
		btfsc	mode,1
		goto	digital
		btfsc	mode,2
		goto	sdi
		return
analog
		btfsc	sourcea,3	;check if source 4
		goto	reset_analog
		bcf	status,c
		rlf	sourcea,f
		return
reset_analog
		clrf	sourcea
		bsf	sourcea,0
		return

digital
		btfsc	sourced,3	;check if source 4
		goto	reset_digital
		bcf 	status,c
		rlf	sourced,f
		return
reset_digital
		clrf	sourced
		bsf	sourced,0
		return

sdi
		btfsc	sources,7	;check if source 8
		goto	reset_sdi
		bcf	status,c
		rlf	sources,f
		return
reset_sdi
		clrf	sources
		bsf	sources,0
		return
;*********************************************
display_control
		btfsc	mode,0
		goto	analog_mode
		btfsc	mode,1
		goto	aes_mode
		btfsc	mode,2
		goto	sdi_mode
		return

analog_mode
		btfsc	mute_flag,0
		goto	mute_analog
analog_lock
		movlw	charA
		movwf	dis2
		movlw	char1
		btfsc	sourcea,1
		movlw	char2
		btfsc	sourcea,2
		movlw	char3
		btfsc	sourcea,3
		movlw	char4
		movwf	dis1
		movlw	charblank
		movwf	dis3
		movwf	dis0
		
		movlw	b'10000000'
		andwf	ee_data,f

		bcf	ee_data,5
		bcf	ee_data,6	;5,6 = 00 for analog mode
		btfsc	sourcea,0
		bsf	ee_data,0	;store port 1
		btfsc	sourcea,1
		bsf	ee_data,1	;store port 2
		btfsc	sourcea,2
		bsf	ee_data,2	;store port 3
		btfsc	sourcea,3
		bsf	ee_data,3	;store port 4		
		return

mute_analog
		decfsz	lockflash10,f
		return
		decfsz	lockflash11,f
		return

		movlw	lock_num
		movwf	lockflash11
		clrf	lockflash10
		movlw	1
		xorwf	analog_dis,f

		btfss	analog_dis,0
		goto	analog_lock

		movlw	charM
		movwf	dis3
		movlw	charU
		movwf	dis2
		movlw	charT
		movwf	dis1
		movlw	charE
		movwf	dis0
		return
aes_mode
		btfsc	mute_flag,0
		goto	mute_aes
		btfss	disctl,0	;test for aes lock
		goto 	aes_lock
aes_nolock
		btfsc	disctl,3
		;bsf	porta,xptaes	;shut off xpt
		call	sdi_mute

		decfsz	lockflash1,f
		return
		decfsz	lockflash3,f
		return
		
		movlw	lock_num
		movwf	lockflash3
		clrf 	lockflash1
		movlw	1
		xorwf	aes_dis,f

		btfss	aes_dis,0
		goto	aes_lock

		movlw	charN
		movwf	dis2
		movlw	charL
		movwf	dis1
		movlw	charblank
		movwf	dis3
		movwf	dis0
		return
mute_aes
		decfsz	lockflash6,f
		return
		decfsz	lockflash7,f
		return

		movlw	lock_num
		movwf	lockflash7
		clrf	lockflash6

		movlw	1
		xorwf	aes_dis,f
		
		btfss	aes_dis,0
		goto	aes_lock

		movlw	charM
		movwf	dis3
		movlw	charU
		movwf	dis2
		movlw	charT
		movwf	dis1
		movlw	charE
		movwf	dis0
		return

aes_lock
		btfsc	mute_flag,0
		;bsf	porta,xptaes
		call	sdi_mute

		btfsc	mute_flag,0
		goto	display_aes

		btfss	disctl,3
		;bcf	porta,xptaes	;turn on xpt
		call	sdi_norm

display_aes
		movlw	charD
		movwf	dis2
		movlw	char1
		btfsc	sourced,1
		movlw	char2
		btfsc	sourced,2
		movlw	char3
		btfsc	sourced,3
		movlw	char4
		movwf	dis1
		movlw	charblank
		movwf	dis3
		movwf	dis0
		
		movlw	b'10000000'
		andwf	ee_data,f

		bcf	ee_data,6
		bsf	ee_data,5	;5,6 = 01 for digital mode
		btfsc	sourced,0
		bsf	ee_data,0	;store port 1
		btfsc	sourced,1
		bsf	ee_data,1	;store port 2
		btfsc	sourced,2
		bsf	ee_data,2	;store port 3
		btfsc	sourced,3
		bsf	ee_data,3	;store port 4		
		return

sdi_mode
		btfsc	mute_flag,0
		goto	mute_sdi
		btfsc	disctl,1	;test for carrier lock
		goto	sdi_nolock
		btfsc	disctl,0	;test for aes lock
		goto	sdi_noaudio
		goto	sdi_lock
sdi_nolock
		btfsc	disctl,3
		;bsf	porta,xptaes	;shut off xpt
		call	sdi_mute

		decfsz	lockflash0,f
		return
		decfsz	lockflash2,f
		return

		movlw	lock_num
		movwf	lockflash2
		clrf	lockflash0
		movlw	1
		xorwf	sdi_dis,f

		btfss	sdi_dis,0
		goto	sdi_lock

		movlw	charN
		movwf	dis2
		movlw	charL
		movwf	dis1
		movlw	charblank
		movwf	dis3
		movwf	dis0
		return

sdi_noaudio
		btfsc	disctl,3
		;bsf	porta,xptaes	;shut off xpt
		call	sdi_mute

		decfsz	lockflash5,f
		return
		decfsz	lockflash4,f
		return

		movlw	lock_num
		movwf	lockflash4
		clrf	lockflash5
		movlw	1
		xorwf	sdi_dis,f

		btfss	sdi_dis,0
		goto	sdi_lock

		movlw	chars
		movwf	dis3
		movlw	chard
		movwf	dis2
		movlw	charblank
		movwf	dis1
		movwf	dis0
		return

mute_sdi
		decfsz	lockflash8,f
		return
		decfsz	lockflash9,f
		return

		movlw	lock_num
		movwf	lockflash9
		clrf	lockflash8
		movlw	1
		xorwf	sdi_dis,f

		btfss	sdi_dis,0
		goto	sdi_lock

		movlw	charm
		movwf	dis3
		movlw	charu
		movwf	dis2
		movlw	chart
		movwf	dis1
		movlw	chare
		movwf	dis0
		return

sdi_lock
		btfsc	mute_flag,0
		;bsf	porta,xptaes
		call	sdi_mute

		btfsc	mute_flag,0
		goto	display_sdi

		btfss	disctl,3
		;bcf	porta,xptaes	;turn on xpt
		call	sdi_norm
display_sdi
		movlw	charS
		movwf	dis3
		movlw	charD
		movwf 	dis2
		movlw	char1
		btfsc	sources,1
		movlw	char2
		btfsc	sources,2
		movlw	char3
		btfsc	sources,3
		movlw	char4
		btfsc	sources,4
		movlw	char5
		btfsc	sources,5
		movlw	char6
		btfsc	sources,6
		movlw	char7
		btfsc	sources,7
		movlw	char8
		movwf	dis1
		movlw	charblank
		movwf	dis0

		movlw	b'10000000'
		andwf	ee_data,f

		bcf	ee_data,5
		bsf	ee_data,6	;5,6 = 10 for sdi mode
		btfsc	sources,0
		bsf	ee_data,0	;store port 1
		btfsc	sources,1
		bsf	ee_data,1	;store port 2
		btfsc	sources,2
		bsf	ee_data,2	;store port 3
		btfsc	sources,3
		bsf	ee_data,3	;store port 4		
		
		btfsc	sources,4
		bsf	ee_data,0	;store port 5
		btfsc	sources,5
		bsf	ee_data,1	;store port 6
		btfsc	sources,6
		bsf	ee_data,2	;store port 7
		btfsc	sources,7
		bsf	ee_data,3	;store port 8		
		
		btfsc	sources,4
		bsf	ee_data,4	;store *2 for second group of 4
		btfsc	sources,5
		bsf	ee_data,4	;store *2 for second group of 4
		btfsc	sources,6
		bsf	ee_data,4	;store *2 for second group of 4
		btfsc	sources,7
		bsf	ee_data,4	;store *2 for second group of 4
		return
;*****************************************************
sdi_mute
		;movlw	cs8415reg1mute
		;movwf	cs8415reg1
		;call	reg1
		bsf	PORTA,xptaes
		return

sdi_norm
		;movlw	cs8415reg1def
		;movwf	cs8415reg1
		;call	reg1
		bcf	PORTA,xptaes
		return
;**************   refresh   **************************
;REFRESH DISPLAY.
;WRITE REGISTERS DIS0-DIS7 TO DISPLAY.
refresh
		address0	;MACRO ADDRESS SET
		movf dis0,w
		movwf portd
		write		;MACRO WRITE PULSE
		address1
		movf dis1,w
		movwf portd
		write	
		address2
		movf dis2,w
		movwf portd
		write
		address3
		movf dis3,w
		movwf portd
		write
		return

;*********************************************
output_control	btfss	input_flag,1
		return
		bcf 	input_flag,1
		bsf 	input_flag,3		;if in mute do not update digital output

		btfss	mode,0
		goto	aes

in1
		btfss	sourcea,0		;analog input 1
		goto	in2
		bsf	PORTC,xpt2
		bsf	PORTC,xpt3
		bsf	PORTC,xpt4
		btfss	mute_flag,0
		bcf	PORTC,xpt1
		btfsc	mute_flag,0
		bsf	PORTC,xpt1
		bsf	PORTA,xptaes
		return

in2		
		btfss	sourcea,1		;analog input 2
		goto	in3
		bsf	PORTC,xpt1
		bsf	PORTC,xpt3
		bsf	PORTC,xpt4
		btfss	mute_flag,0
		bcf	PORTC,xpt2
		btfsc	mute_flag,0
		bsf	PORTC,xpt2
		bsf	PORTA,xptaes
		return

in3		
		btfss	sourcea,2		;analog input 3
		goto	in4
		bsf	PORTC,xpt1
		bsf	PORTC,xpt2
		bsf	PORTC,xpt4
		btfss	mute_flag,0
		bcf	PORTC,xpt3
		btfsc	mute_flag,0
		bsf	PORTC,xpt3
		bsf	PORTA,xptaes
		return

in4		
		btfss	sourcea,3		;analog input 4
		return
		bsf	PORTC,xpt1
		bsf	PORTC,xpt2
		bsf	PORTC,xpt3
		btfss	mute_flag,0
		bcf	PORTC,xpt4
		btfsc	mute_flag,0
		bsf	PORTC,xpt4
		bsf	PORTA,xptaes
		return

aes
		bsf	PORTC,xpt1
		bsf	PORTC,xpt2
		bsf	PORTC,xpt3
		bsf	PORTC,xpt4
		bsf 	PORTA,xptaes
		;bcf	PORTA,xptaes
		btfss	mute_flag,0
		return
		bsf	PORTa,xptaes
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
digital_output	
		btfss 	input_flag,3
		return
		bcf 	input_flag,3
		
		btfsc	mode,0		;not in analog mode
		return

un_mute
		btfsc	mode,2		;check if in sdi mode
		goto	sdi_output

		btfsc	sourced,0
		goto	source1
		btfsc	sourced,1
		goto	source2
		btfsc	sourced,2
		goto	source3
		btfsc	sourced,3
		goto	source4
		return
source1
		movlw	cs8415reg2s3
		movwf	cs8415reg2	;digital 1
		movlw	cs8415reg4def
		movwf 	cs8415reg4
		return
source2
					;digital 2
		movlw	cs8415reg2s4
		movwf 	cs8415reg2
		movlw	cs8415reg4def
		movwf 	cs8415reg4
		return
source3
					;digital 3
		movlw	cs8415reg2s1
		movwf	cs8415reg2
		movlw	cs8415reg4def
		movwf 	cs8415reg4
		return
source4
		movlw	cs8415reg2s2	;digital 4
		movwf	cs8415reg2
		movlw	cs8415reg4def
		movwf 	cs8415reg4
		return	
sdi_output
		movlw	cs8415reg2def	;digital 0
		movwf	cs8415reg2
		movlw	cs8415reg4def
		movwf 	cs8415reg4
		
		bsf	PORTC,0		;75
		bsf	PORTA,1		;110
		return
;*********************************************
mute_check	
		btfsc	PORTB,7
		goto	mute_before?
		bsf	mute_flag,0	;mute
		bsf	PORTB,6
		bsf	input_flag,1
		bsf	input_flag,4
		return
mute_before?
		btfss	mute_flag,0
		return
		bsf	input_flag,1	;update outputs
		bcf	input_flag,4
		bcf	mute_flag,0	;un-mute
		bcf	PORTB,6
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

;*********************************************	
lock_count
		btfsc	input_flag,4	;if in mute don't check
		return

		btfss	input_flag,7	;source has been refreshed?
		goto 	regular_mode	;yes


	;lock/unclock delay	


		btfsc	disctl,2	;if set shut off crosspoint
		goto	unlock		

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
		
		bsf	input_flag,5		;signal is locked
		bcf	disctl,3
		bcf	input_flag,7		;check regular lock/unlock conditions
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

		bcf	input_flag,5		;signal is unlocked
		bsf	disctl,3
		bcf	input_flag,7		;check regular lock/unlock conditions
		return

regular_mode
		btfss	input_flag,5
		goto	regular_mode1
		btfss	disctl,2		;signal is unlocked
		return
reg
		;btfsc	disctl,2		
		;bsf	disctl,3		;signal is locked
		;btfss	disctl,2		
		;bcf	disctl,3		;signal is unlocked

		bsf 	porta,xptaes

		bsf	input_flag,7		;shut off the crosspoint slowly
		return

regular_mode1
		btfsc	disctl,2		;check if the signal is locked
		return
		
		bcf 	porta,xptaes

		bsf	input_flag,7		;turn on the crosspoint slowly
		return
		
;*********************************************	
unlock_source
		btfss	input_flag,6
		return

		bsf	disctl,2
		bsf	disctl,3
		bsf	input_flag,7
		bcf	input_flag,6
		return

;************** display setup ***********************
;set display control word

display_set
		bcf portd,7	;blank screen
		movlw 0x00
		movwf portd	;control word data
		write
		bsf portd,7	;display, un-blank
		return
;**************** communication control ************
;this is used to avoid data collisions on the data bus

communication_control
		btfss txflags,0
		return

		decfsz polecount2,f
		return

		movlw 50
		movwf polecount2
		bsf txflags,6		;set flag for transmission

		return

;**************** pole *****************************
;if in aes mode pole for lock
pole
		btfsc txflags,3		;test busy flag, is a transmision in progress
		return	

		btfsc txflags,4		;has response been rec'd?
		return			;no,wait

		decfsz polecount0,f
		return

		decfsz polecount1,f
		return

		movlw 2
		movwf polecount1
		bsf txflags,0		;set flag for transmission
		return
;**************** scanuart ****************
;
scanuart	btfsc 	txflags,4
		goto 	check		;is a reception expected
		return

check		btfsc	rcsta,2		;framing error
		goto 	restart2
		btfsc	rcsta,1		;overrun error
		goto 	restart
		btfss 	PIR1,5		;is RX buffer full
		return

scanuart0	movf	rcreg,w		;yes, read received data
		movwf 	uart0
		bcf	txflags,4
		movlw 	230
		movwf 	comout3
		clrf 	comout2
		
		bsf 	read,0		;data received from sdi board
		return

restart		movf 	rcreg,w		;clear buffer
		movf 	rcreg,w
		bcf	rcsta,4		
		nop
		nop
		bsf	rcsta,4
		return

restart2	movf	rcreg,w
		return
;***************** loss of communications ********************
;if no reply in allotted time then re_transmit

loss_of_com
		btfss 	txflags,4	;has response been rec'd?
		return			;yes,transmit
	
		incfsz 	comout2,f
		return
		incfsz 	comout3,f
		return

		movlw 	250
		movwf 	comout3
		clrf 	comout2
		bsf	txflags,7
		return

;**************process lock status from scanu *****************
;use disctl,0 to indicate aes lock in digital mode
;use disctl,1 to indicate carrier lock in sdi mode

processdata
		btfsc 	mode,2		;is it in sdi mode
		goto 	check_sdi_lock
		btfsc 	mode,1		;is it in aes mode
		goto 	check_aes_lock
		return

check_sdi_lock
		btfss	read,0		;data has been recieved from sdi board
		return
		bcf 	read,0

		bcf 	disctl,1
		btfsc 	uart0,1		;is it in carrier lock
		bsf 	disctl,1
	
		bcf 	disctl,0
		btfsc	cs8415_16,0	;is it in audio lock 8415
		bsf 	disctl,0
		
		;goto	audio_check

		;btfsc	uart0,0		;is it in audio lock gennum
		;bcf	disctl,4
		;bcf	lock,0

		btfsc	disctl,7	;odd number source
		goto	odd_channel_lock ;then it is even number source
		
		btfss	uart0,4		;ch3 audio lock, lock=0
		;goto	audio_check
		goto	sig_lock1
		btfss	uart0,5		;ch4 audio lock, lock=0
		;goto 	audio_check
		goto	sig_lock1
		;bsf	disctl,0	;audio not ok
		;bsf 	lock,0
		;goto	audio_check
		goto 	no_lock1

odd_channel_lock
		btfss	uart0,2		;ch1 audio lock, lock=0
		;goto	audio_check
		goto	sig_lock1
		btfss	uart0,3		;ch2 audio lock, lock=0
		;goto 	audio_check
		goto 	sig_lock1
		;bsf	lock,0
		goto	no_lock1
		;bsf	disctl,0	;audio not ok
		;bsf 	lock,0
		
sig_lock1	
		movlw	0x05
		movwf	bcount3
		bcf 	disctl,0
		bcf	lock,0
		goto 	audio_check
no_lock1
		;decfsz	bcount3,f
		;goto	audio_check
		movlw	0x05
		movwf	bcount3
		btfsc	lock,0
		bsf	disctl,0
		bsf	lock,0
		goto	audio_check
		
audio_check
		bcf	disctl,2
		movf	disctl,w
		andlw	b'00000011'
		btfss	status,z
		bsf	disctl,2
		return

check_aes_lock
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

;***********************************************************
;this is the setup for sdi source following the format for
;all demux boards
;disctl,7=1 means that ch1/2 are to be checked for lock
;disctl,6=1 means that ch3/4 are to be checked for lock
tx_setup
		btfsc	sources,0
		goto 	source_1
		btfsc	sources,1
		goto 	source_2
		btfsc	sources,2
		goto 	source_3
		btfsc	sources,3
		goto 	source_4
		btfsc	sources,4
		goto 	source_5
		btfsc	sources,5
		goto 	source_6
		btfsc	sources,6
		goto 	source_7
		btfsc	sources,7
		goto 	source_8
		return

source_1
		bcf	tx0,0
		bcf	tx0,1
		bcf	tx0,2
		
		bsf	disctl,7
		bcf 	disctl,6
		return

source_2
		bsf	tx0,0
		bcf	tx0,1
		bcf	tx0,2
		
		bcf	disctl,7
		bsf 	disctl,6
		return

source_3
		bcf	tx0,0
		bsf	tx0,1
		bcf	tx0,2
		
	
		bsf	disctl,7
		bcf 	disctl,6
		return

source_4
		bsf	tx0,0
		bsf	tx0,1
		bcf	tx0,2
		
		
		bcf	disctl,7
		bsf 	disctl,6
		return

source_5
		bcf	tx0,0
		bcf	tx0,1
		bsf	tx0,2
		
	
		bsf	disctl,7
		bcf 	disctl,6
		return

source_6
		bsf	tx0,0
		bcf	tx0,1
		bsf	tx0,2
		
	
		bcf	disctl,7
		bsf 	disctl,6
		return

source_7
		bcf	tx0,0
		bsf	tx0,1
		bsf	tx0,2
		
		
		bsf	disctl,7
		bcf 	disctl,6
		return

source_8
		bsf	tx0,0
		bsf	tx0,1
		bsf	tx0,2
		
		
		bcf	disctl,7
		bsf 	disctl,6
		return
;****************  settxdata  ***********************************
;this routin interrogates status and initiates transmission
;transmision is activated by a push button closure or a pole time out
; txflags,0=1 indicates time to setup transmission
	
settxdata
		btfsc 	txflags,7		;system crash in scanuart or initial transmission
		goto 	re_transmit
	
		btfsc 	txflags,3		;is there a transmission in progress?
		return				;yes,wait
		
		btfsc 	txflags,4		;has response been rec'd?
		return				;no,wait
	
		btfss 	txflags,6		;set up tx routine,set in scan/debounce or pole
		return
	
;set up transmision
re_transmit
		movlw 	2
		movwf  	polecount1
	
		movlw	b'01010101'
		movwf	tx1			;level byte
		
		bsf 	tx0,7			;set address bit
		bsf	tx0,6			;set sdi mode
		bsf	tx0,5

		bcf	tx0,4
		btfsc	mode,2
		bsf	tx0,4			;set source on

		bcf 	tx1,7
	
		movlw 	b'00001110'
		movwf 	txflags			;set transmit flag
		return

;****************  transmit uart *****************************
;this routine transmits a 2 byte protocol stored in tx0 and tx1
;
;tx0=(framing bit=1,a1,a0,term,hp,s2,s1,s0)
;a1,a0=00=analog mode 01=digital aes mode 10=sdi mode 11=spare
;hp=0=high pass filter off 1=on
;term=0=hiz for analog mode 1=600r/0=xlr for aes 1=bnc
;s2,s1,s0=0,0,0=front jacks for analog and aes/1=rear panel
;
;tx1=(framing bit=0,l6,l5,l4,l3,l2,l1,l0)
;level-0-90 for analog/0-60 for aes
;
;txflags(x,x,x,wait,busy,tx1,tx0,set)
;busy=transmision not complete
;clear busy flag in when transmission complete
;set 'wait' for scanu when t


txuart
		btfss 	txflags,3	;test busy flag, is a transmision in progress
		return	

		bank1
		btfss 	txsta,1		;is tsr empty
		return
		bank0	
		
		btfss 	txflags,1	;has tx0 been set 	
		goto 	txuart1		;yes
		bsf 	portc,1		;enable tx
		movf 	tx0,w
		movwf 	txreg		;send tx0
		bcf 	txflags,1	
		return
txuart1
		btfss 	txflags,2	;has tx1 been set 
		goto 	txuart2		;yes
		
		bank1
		btfss 	txsta,1		;is tsr empty
		return
		bank0	
		
		movf 	tx1,w
		movwf 	txreg		;send tx1
		bcf 	txflags,2	
		return
txuart2
		bank1
		btfss 	txsta,1		;is tsr empty
		return
		bank0	
		
		bcf 	txflags,3	;transmision complete
		bcf 	portc,1		;disable tx
		bsf 	txflags,4	;wait for response
		return
;******************************************************************
;eeprom read
eer
		movf	eeaddress,w	;write address to read from
		bank2
		movwf	eeadr
		bank3
		bcf	eecon1,eepgd	;point to data memory
		bsf	eecon1,rd	;start read operation
		bank2
		movf	eedata,w	
		bank0
		movwf	setup1		;setup1 = eedata
		return

;******************************************************************
;eeprom write
eew
		bank3
wait		btfsc	eecon1,wr	;wait for write to finish
		goto	wait
		
		bank0
		movf	eeaddress,w	;address to write to
		bank2
		movwf 	eeadr
		bank0
		movf	setup1,w	;data to write
		bank2
		movwf	eedata
		bank3
		bcf	eecon1,eepgd	;point to data memory
		bsf	eecon1,wren	;enables writes
		movlw	0x55		;write 55h to eecon2
		movwf 	eecon2
		movlw	0xAA		;write AAh to eecon2
		movwf	eecon2
		bsf	eecon1,wr	;start write operation
		bcf	eecon1,wren	;disables writes
		bank0
		return
;***************************************************************************
eewrite
;write to eeprom now
		btfss press_flag,2	;checking if user released select switch for x seconds
		return

		incfsz rem2,f
		return
		incfsz rem4,f
		return

		bcf press_flag,2	;data written to eeprom

		movlw 250
		movwf rem3
remember5	clrwdt
		incfsz rem3,f		
		goto remember5

;save analog mode
		movlw 0
		movwf eeaddress
		movf ee_data,w
		movwf setup1
		call eew

;save first time detect

		movlw 10
		movwf eeaddress
		movlw 0xaa
		movwf setup1
		call eew

		clrf rem2
		movlw 75
		movwf rem4
		return
;*****************************************************
;this subroutine translates the eeprom data 
translate
		btfss	input_flag,2
		return
		
		bcf	input_flag,2
		bsf	input_flag,1

		clrf	mode
		clrf	sources
		clrf	sourcea
		clrf	sourced

		btfsc	ee_data,5
		goto	set_digital
		btfsc	ee_data,6
		goto	set_sdi
		goto	set_analog

set_digital
		bsf	mode,1		;digital mode
		btfsc	ee_data,0
		bsf	sourced,0	;set port 1
		btfsc	ee_data,1
		bsf	sourced,1	;set port 2
		btfsc	ee_data,2
		bsf	sourced,2	;set port 3
		btfsc	ee_data,3
		bsf	sourced,3	;set port 4
		bsf	sources,0	;set sdi port 1
		bsf	sourcea,0	;set analog port 1
		return

set_sdi
		btfss	comout,0	;check if sdi board exists
		goto	set_analog

		bsf	sourced,0	;set digital port 1
		bsf 	sourcea,0	;set analog port 1
		bsf	mode,2		;sdi mode
		btfsc	ee_data,4	;check for second group
		goto 	second_group
		goto	first_group

second_group
		btfsc	ee_data,0
		bsf	sources,4	;set port 5
		btfsc	ee_data,1
		bsf	sources,5	;set port 6
		btfsc	ee_data,2
		bsf	sources,6	;set port 7
		btfsc	ee_data,3
		bsf	sources,7	;set port 8
		return

first_group
		btfsc	ee_data,0
		bsf	sources,0	;set port 1
		btfsc	ee_data,1
		bsf	sources,1	;set port 2
		btfsc	ee_data,2
		bsf	sources,2	;set port 3
		btfsc	ee_data,3
		bsf	sources,3	;set port 4
		return

set_analog		
		bsf	mode,0		;analog mode
		btfsc	ee_data,0
		bsf	sourcea,0	;set port 1
		btfsc	ee_data,1
		bsf	sourcea,1	;set port 2
		btfsc	ee_data,2
		bsf	sourcea,2	;set port 3
		btfsc	ee_data,3
		bsf	sourcea,3	;set port 4
		bsf	sourced,0	;set digital port 1
		bsf	sources,0	;set sdi port 1
		return
		END
	
