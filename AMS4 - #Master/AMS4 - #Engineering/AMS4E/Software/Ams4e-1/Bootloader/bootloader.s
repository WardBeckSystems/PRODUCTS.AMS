;*****************************************************************************
;	Bootloader for ATMEGA128(L)
;	August 23, 2004
;
;	This Bootloader Program was originally taken from www.AVRFreaks.net 
;	Design Note #032.  Has been modified to be used with WBS products
;*****************************************************************************

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;*****************************************************************************
; CPU Register Declarations
;*****************************************************************************

	;XL	= R26		; X pointer low
	;XH	= R27		; X pointer high
	;YL	= R28		; Y pointer low
	;YH	= R29		; Y pointer high
	;ZL	= R30		; Z pointer low
	;ZH	= R31		; Z pointer high


;*****************************************************************************
; Data Memory Declarations
;*****************************************************************************

 	RAMEND	= $10ff		; Highest internal data memory (SRAM) address.
	EEPROMEND = $0fff       ; Highest EEPROM address.
	
;*****************************************************************************
; Program Memory Declarations
;*****************************************************************************

    FLASHEND = $FFFF	;  Highest program memory (flash) address
	                        ; (When addressed as 16 bit words)
		
;**** Boot Vectors ****
			 ;  byte groups
			 ;  /--\/--\/--\/--\ 
 	SMALLBOOTSTART	= 0xFE00	; ($FE00) Smallest boot block is 512W
 	SECONDBOOTSTART	= 0xFC00	; ($FC00) 2'nd boot block size is 1KW
 	THIRDBOOTSTART	= 0xF800	; ($F800) Third boot block size is 2KW
 	LARGEBOOTSTART	= 0xF000	; ($F000) Largest boot block is 4KW


;**** Page Size ****
	PAGESIZE	= 128	; Number of WORDS in a page

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;************************************************************************************
;	Byte Definitions
;************************************************************************************

 DT		= 0x44	;Device Type = 0x44 (ATmega128)
 SB1	= 0x1E	;Signature byte 1
 SB2	= 0x97	;Signature byte 2
 SB3	= 0x02	;Signature byte 3
 UBR	= 31	;Baud Rate = 9600 kbps with FCK = 4.951

 ESCAPE = 0x1B	;ESCAPE CHARACTER (27 in decimal)
 CARRIAGE_RETURN = 0x0D	;CARRIAGE RETURN CHARACTER (13 in decimal)
 LEAVE_BOOTLOADER = 0x0000 ;address of reset vector to restart application once 
							   ;bootloader is finished
 SoftID	= 0x33

;***********************************************************************************
;	Main Program
;***********************************************************************************

.INCLUDE "aiom128.s"	;Include Register/Bit Definitions for Mega128

;Programming mode

	.area 	bootloader
_loader::
	ldi		R24, <(RAMEND)	;RAMEND is the highest internal address of data memory
	ldi		R25, >(RAMEND)
	out		SPL, R24
	out		SPH, R25			;SP (Stack Pointer) = RAMEND

	ldi		R24, UBR			;Baud Rate = 9600
	out		UBRR0L, R24
	ldi		R24, (1<<RXEN0)|(1<<TXEN0)
	out		UCSR0B, R24			;Enable receiver & transmitter, 8-bit mode

	wdr
	rjmp	L15					;uartSend('/r')

L10:
	wdr
	rcall	uartGet				;repeat (R16 = uartGet)
	cpi		R16, ESCAPE			;while (R16 == ESCAPE)
	breq	L10
	
	cpi		R16, 'a'			;if (R16 == 'a') 'a' = Autoincrement
	brne	L12
	ldi		R16, 'Y'			;Yes, autoincrement
	rjmp	L70					;uartSend(R16)

L12:
	cpi		R16, 'A'			;else if (R16 == 'A') write address
	brne	L14
	
	rcall	uartGet
	mov		R27, R16			;R27 = address high byte
	
	rcall	uartGet
	mov		R26, R16			;R26 = address low byte

	;lsl		R26					;address = address << 1
	;rol		R27					;convert from byte address to word address
	rjmp	L68					;uartSend('/r')

L14:
	cpi		R16, 'c'			;else if (R16 == 'c') write program memory, low byte
	brne	L16
	
	rcall	uartGet
	mov		R22, R16			;R22 = data low byte
L15:	
	rjmp	L68					;uartSend('/r')

L16:
	cpi		R16, 'C'			;else if (R16 == 'C') write program memory, high byte
	brne	L18
	
	rcall	uartGet
	mov		R23, R16			;R23 = data high byte

	movw	R30, R26			;Z pointer = address
	movw	R0,	R22				;R0 & R1 = data
	
	ldi		R24, 1				;SPMCSR  = 0x01
	rcall	Do_spm
	
	rjmp	L68					;uartSend('/r')

L18:
	cpi		R16, 'e'			;else if (R16=='e') Chip Erase
	brne	L28					;for (address = 0; address < (2*SECONDBOOTSTART);
								;address += (2*PAGESIZE))
	clr		R26					;page_erase();
	clr		R27
	
	clr		R14					;program_memory();
	clr		R15
	
	sts		RAMPZ, R26
	;rjmp	L24

L20:
	wdr
	mov		R31, R27 
	mov		R30, R26			;Z-pointer = address
	
	ldi		R24, (1<<PGERS)|(1<<SPMEN)	;SPMCSR = 0x03
	rcall	Do_spm
	
	ldi		R24, (1<<RWWSRE)|(1<<SPMEN)
	rcall	Do_spm
	
L24:
	inc 	R27		 			;point to next page
	cpi		R27, 0x60			;compare page to bootloader start
	brne	L20	 				;if not bootloader area, erase it
	
	rjmp	L68					;uartSend('/r')

L28:
	cpi		R16, 'm'			;else if (R16=='m') Write Page
	brne	L34
	;movw	R30, R26			;Z-pointer = address
	movw	R30, R14			;Z-pointer = address
	
	ldi		R24, 5				;SPMCSR = 0x05 Write Page
	rcall	Do_spm
		
	ldi		R24, (1<<RWWSRE)|(1<<SPMEN)
	rcall	Do_spm
	
L32:
	inc		R15	  			    ;increment page number
	rjmp	L68					;uartSend('/r')

L33:
	ldi		R24, (1<<RWWSRE)|(1<<SPMEN)
	rcall	Do_spm
	
	ldi		R18, 1				;Leave Programming Mode after sending data
	rjmp	L32
	
L34:
	cpi		R16, 'P'			;else if (R16=='P') Enter Programming Mode
	breq	L32					;uartSend('/r')
	cpi		R16, 'L'			;else if (R16=='L') Leave Programming Mode
	breq	L33					;uartSend('/r')

L38:
	cpi		R16, 'R'			;else if (R16=='R') Read Program Memory
	brne	L40
	ldi		R16, CARRIAGE_RETURN	;uartSend('/r')
	rcall   uartSend
	rcall	uartGet
	mov		R31, R16			;recieve MSB of address first
	rcall	uartGet
	mov		R30, R16			;receive LSB of address second
	lpm	
	mov		R24, R0				;read program memory LSB, store in R24 and Z pointer ++
	inc		R30
	lpm	
	mov		R16, R0				;read program memory MSB, store in R16 and Z pointer ++
	rcall	uartSend			;uartSend(R16) MSB
	mov		R16, R24			;LSB stored in R16
	rcall   uartSend			;uartSend(R16) LSB
	rjmp	L70				

L40:
	cpi		R16, 'D'			;else if (R16=='D') Write data to EEPROM
	brne	L42
	rcall	uartGet
	out		EEDR, R16			;EEDR = uartGet()
	ldi		R17, 6				;write EEPROM
	rcall	EepromTalk
	rjmp	L68					;uartSend('/r')

L42:
	cpi		R16, 'd'			;else if (R16=='d') Read data from EEPROM
	brne	L44
	ldi		R17, 1				;read EEPROM
	rcall	EepromTalk			;R16 = EEPROM data
	rjmp	L70					;uartSend(R16)

L44:
	cpi		R16, 'F'			;else if (R16=='F') Read Fuse bits
	brne	L46
	clr		R30					;Z-pointer = 0000
	rjmp	L50					;rcall readFuseAndLock

L46:
	cpi		R16, 'r'			;else if (R16=='r') Read Lock bits
	brne	L48
	ldi 	R30, 1				;Z-pointer = 0001
	rjmp	L50					;rcall readFuseAndLock

L48:
	cpi		R16, 'N'			;else if (R16=='N') Read High Fuse bits
	brne	L52
	ldi		R30, 3				;Z-pointer = 0003
L50:
	rcall	readFuseAndLock
	rjmp	L70					;uartSend(R16)

L52:
	cpi		R16, 't'			;else if (R16=='t') Return supported devices code
	brne	L54
	ldi		R16, DT				;Device Type
	rcall	uartSend			;uartSend(DT) send Device Type
	clr		R16
	rjmp	L70					;uartSend(0)

L54:						;else if ((R16=='l')||(R16=='x')||(R16=='y')||(R16=='T'))
	cpi		R16, 'l'			;'l' = Write Boot Loader lockbits
	breq	L56
	cpi		R16, 'x'			;'x' = set LED
	breq	L56
	cpi		R16, 'y'			;'y' = clear LED
	breq	L56
	;cpi		R16, 'T'			;'T' = Select device type
	;brne	L60
	rjmp	L60
		
L56:
	rcall	uartGet				;R16 = uartGet()
		; you can insert LED Code here
	rjmp	L68					;uartSend('/r')

L60:
	rjmp	L63
	;cpi		R16, 'S'			;else if (R16=='S') Return software identifier
	;brne	L62
	;ldi		R30, low(2*Soft_Id)
	;ldi		R31, high(2*Soft_Id)

L61:
	lpm		R16, Z+
	tst		R16
	breq	L72					;branch if end of string ((Z) == 0)
	rcall	uartSend			;else send char
	rjmp	L61

L63:
	cpi		R16, 'T'			;else if (R16 == 'T') send Software Information
	brne	L62

	ldi		R16, SoftID
	rjmp	L70
		
L62:
	cpi		R16, 'V'			;else if (R16=='V') Return Software Version
	brne	L64
	ldi		R16, SoftID			;uartSend('3')
	rjmp	L70					;uartSend(R16)

L64:
	cpi		R16, 's'			;else if (R16=='s') Return Signature Byte
	brne	L66
	;ldi		R16, SB1			;uartSend(SB1) Signature Byte 1
	;rcall	uartSend
	;ldi		R16, SB2			;uartSend(SB2) Signature Byte 2
	;rcall	uartSend
	;ldi		R16, SB3			;uartSend(SB3) Signature Byte 3
	rjmp	L70

L66:
	ldi		R16, '?'			;else uartSend('?')
	rjmp	L70					;uartSend(R16)
L68:
	ldi		R16, CARRIAGE_RETURN	;uartSend('/r')
L70:
	rcall	uartSend			;uartSend(R16)
	cpi		R18, 1				;if R18 == 1, then Leave Bootloader Mode
	breq	L73
L72:
	rjmp	L10
L73:
	;rjmp	FLASHEND+1			;else normal operation from Reset (FLASHEND + 1 = Address 0000)
	rjmp		L73
		
readFuseAndLock:
	clr		R31					;Z-pointer high byte = 0
	ldi		R24, 9				;SPMCSR = 0x09
	sts		SPMCSR, R24			;read fuse and lock
	lpm		R16, Z				;read program memory
	ret

EepromTalk:				;if R17 == 6 then Write, if R17 == 1 then Read
	out		EEARL, R26			;EEARL = address low
	out		EEARH, R27			;EEARH= address high
	adiw	R26, 1				;address++
	sbrc	R17, 1				;skip if R17 == 1 (read Eeprom)
	sbi		EECR, EEMWE			;EEMWE = 1 (write Eeprom)
	out		EECR, R17			;EECR = R17 (6 write, 1 read)

L90:
	wdr
	sbic	EECR, EEMWE			;wait until EEWE == 0
	rjmp	L90
	in 		R16, EEDR			;R16 = EEDR
	ret

uartSend:					;send R16
	wdr
	sbis	UCSR0A, UDRE0			;wait for empty transmit buffer
	rjmp	uartSend
	out		UDR0, R16			;UDR = R16, start transmission
	ret

uartGet:
	wdr
	sbis	UCSR0A, RXC0			;wait for incoming data (until RXC==1)
	rjmp	uartGet
	in		R16, UDR0			;return received data in R16
	ret

Do_spm:
	;check for previous SPM completion
Wait_spm1:
	wdr
	lds	   R21, SPMCSR
	sbrc   R21, SPMEN
	rjmp   Wait_spm1
	
	cli	   		   ;no interrupts allowed
	
	;check that no EEPROM write access is present
Wait_ee:
	wdr
	sbic   EECR, EEWE
	rjmp   Wait_ee

Spm_pro:	
	sts	   SPMCSR, R24
	spm

Wait_spm2:
	wdr
	lds	   R21, SPMCSR
	sbrc   R21, SPMEN
	rjmp   Wait_spm2
	ret
	
;Soft_Id:	.DB "AVRB128", 0

;END OF BOOT LOADER PROGRAM
;.myarea text
;.endmacro
	





	