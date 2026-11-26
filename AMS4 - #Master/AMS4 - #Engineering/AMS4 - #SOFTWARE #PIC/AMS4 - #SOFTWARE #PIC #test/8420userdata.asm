
disable_DE
		bsf	cs8420reg19,1		;DETUI=1 disable DtoE transfers
		call	reg19
		return

disable_EF
		bsf	cs8420reg19,0		;EFTUI=1 disable EtoF transfers
		call	reg19
		return

enable_DE
		bcf	cs8420reg19,1		;DETUI=0 enable DtoE transfers
		call	reg19
		return	
		
enable_EF
		bcf	cs8420reg19,0		;EFTUI=0 enable EtoF transfers
		call	reg19
		return

E_Buffer_Read					;wait for DtoE interrupt occurs
		;btfss	cs8415reg8,3		;wait for DtoE transfer to occur
		;return

		call	disable_DE
		;call	read8420
		call	Read_E
		call	enable_DE
		return

E_Buffer_Write					;wait for EtoF interrupt occurs
		;btfss	cs8415reg8,2		;wait for EtoF transfer to occur
		;return

		call	disable_EF
		call	disable_DE
		call	Write_E
		call	enable_EF

		;btfss	cs8415reg8,2		;wait for EtoF transfer to occur
		;return

		call	enable_DE
		return

Read_E
		call	read8420
		movf	temp3,w
		movwf	cs8420reg32A
		movf	temp2,w
		movwf	cs8420reg32B
		return

Write_E
		call	reg38
		movlw	b'11110000'
		movwf	cs8420reg32A
		movlw	b'00001111'
		movwf	cs8420reg32A
		return


reg18
		movlw 	b'00100000'	; address + write bit (bit0=0 for write)
		movwf 	temp0
		movlw 	18		;address
		movwf 	temp1
		movf 	cs8420reg18,w
		movwf 	temp2
		call 	wr8415reg
		return
reg19
		movlw 	b'00100000'	; address + write bit (bit0=0 for write)
		movwf 	temp0
		movlw 	19		;address
		movwf 	temp1
		movf 	cs8420reg19,w
		movwf 	temp2
		call 	wr8420reg
		return
reg38
		movlw 	b'00100000'	; address + write bit (bit0=0 for write)
		movwf 	temp0
		movlw 	32		;address
		movwf 	temp1
		movf 	cs8420reg32A,w
		movwf 	temp2
		movf 	cs8420reg32B,w
		movwf 	temp3
		call 	wr8420reg
		return


wr8420reg	;write  data into cs8420 control register
		;on entry temp0=address, temp1=map and temp2=data

		bcf 	portb,2		;cs8420 chip select = 0
		call 	shiftout	;send address first
		movf 	temp1,w
		movwf 	temp0
		call 	shiftout	;send map second
		movf 	temp2,w
		movwf 	temp0
		call 	shiftout	;send data first U byte
		movf 	temp3,w
		movwf 	temp0
		call 	shiftout	;send data second U byte
		bsf 	portb,2		;cs8420 chip select = 1
		return

read8420	
		bcf 	portb,2		;cs8420 chip select = 0
		movlw 	b'00100000'	; address + write bit (bit0=0 for write)
		movwf 	temp0
		call 	shiftout
		movlw 	32		;address of receive error register
		movwf 	temp0
		call 	shiftout
		bsf 	portb,2		;cs8420 chip select = 1
		nop
		nop
		bcf 	portb,2		;cs8420 chip select = 0
		movlw 	b'00100001'	; address + write bit (bit0=0 for write)
		movwf 	temp0
		call 	shiftout	;set read mode

		call 	shiftin1	;read data into temp
		movf	temp2,w			
		movwf	temp3		;first byte
		
		call 	shiftin1	;second byte

		bsf 	portb,2		;cs8420 chip select = 1
		return
shiftin1	
;shift 8 bits into temp2
clk8415		macro			;clock pulse
		bsf 	portb,4
		bcf 	portb,4
		endm

		clrf 	temp2
		btfsc 	portb,0	;msb first
		bsf 	temp2,0	;data out
	
		clk8415
		btfsc 	portb,0	;msb first
		bsf 	temp2,1	;data out

		clk8415
		btfsc 	portb,0	;msb first
		bsf 	temp2,2	;data out

		clk8415
		btfsc 	portb,0	;msb first
		bsf 	temp2,3	;data out
	
		clk8415
		btfsc 	portb,0	;msb first
		bsf 	temp2,4	;data out
	
		clk8415
		btfsc 	portb,0	;msb first
		bsf 	temp2,5	;data out
	
		clk8415
		btfsc 	portb,0	;msb first
		bsf 	temp2,6	;data out
	
		clk8415
		btfsc 	portb,0	;msb first
		bsf 	temp2,7	;data out
		
		clk8415
		
		return

