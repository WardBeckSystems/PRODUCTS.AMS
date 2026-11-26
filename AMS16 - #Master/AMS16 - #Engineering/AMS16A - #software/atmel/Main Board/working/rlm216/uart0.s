	.module uart0.c
	.area text(rom, con, rel)
	.dbfile H:\AMS16\software\atmel\MAINBO~1\working\rlm216\uart0.c
	.area data(ram, con, rel)
	.dbfile H:\AMS16\software\atmel\MAINBO~1\working\rlm216\uart0.c
_uart_sort_data0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS16\software\atmel\MAINBO~1\working\rlm216\uart0.c
	.dbsym e uart_sort_data0 _uart_sort_data0 c
_uart_new_data_sorted0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS16\software\atmel\MAINBO~1\working\rlm216\uart0.c
	.dbsym e uart_new_data_sorted0 _uart_new_data_sorted0 c
_uart_rx_index0::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\AMS16\software\atmel\MAINBO~1\working\rlm216\uart0.c
	.dbsym e uart_rx_index0 _uart_rx_index0 c
_uart_tx_index0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS16\software\atmel\MAINBO~1\working\rlm216\uart0.c
	.dbsym e uart_tx_index0 _uart_tx_index0 c
_uart_received0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS16\software\atmel\MAINBO~1\working\rlm216\uart0.c
	.dbsym e uart_received0 _uart_received0 c
	.area text(rom, con, rel)
	.dbfile H:\AMS16\software\atmel\MAINBO~1\working\rlm216\uart0.c
	.dbfunc e uart0_init _uart0_init fV
	.even
_uart0_init::
	.dbline -1
	.dbline 26
; #include "common.h"
; 
; unsigned char uart_rx_data0, uart_tx_data0;
; unsigned char uart_sort_data0 = NO, uart_new_data_sorted0 = NO;
; unsigned char uart_rx_buffer0[UART_RECEIVE_BUFFER_SIZE];
; unsigned char uart_rx_index0 = UART_RECEIVE_BUFFER, uart_tx_index0 = 0;
; unsigned char uart_received0 = 0;
; 
; void uart0_init(void);
; void UART0_disable(void);
; void UART0_enable(void);
; unsigned char UART0_receive(void);
; void UART0_RX_RESET(void);
; void UART0_transmit(unsigned char data);
; void UART0_receive_buffer(unsigned char data);
; 
; 
; /***************************************************************/
; //UART0 initialisation
; // desired baud rate: 9600
; // actual: baud rate:9600 (0.0%)
; // char size: 8 bit
; // parity: Disabled
; 
; void uart0_init(void)
; {
	.dbline 27
;  UCSR0B = 0x00; 	 //disable while setting baud rate
	clr R2
	out 0xa,R2
	.dbline 28
;  UCSR0A = 0x00;
	out 0xb,R2
	.dbline 29
;  UCSR0C = 0x06;
	ldi R24,6
	sts 149,R24
	.dbline 30
;  UBRR0L = 0x1F; 	 //set baud rate lo
	ldi R24,31
	out 0x9,R24
	.dbline 31
;  UBRR0H = 0x00; 	 //set baud rate hi
	sts 144,R2
	.dbline 32
;  UCSR0B = 0x98;
	ldi R24,152
	out 0xa,R24
	.dbline 34
; 
;  (UART0_TX_PORT) |= (uart0_tx_pin); 	 //set U10 to be TX
	lds R24,98
	ori R24,8
	sts 98,R24
	.dbline 35
;  (UART0_RX_PORT) &= ~(uart0_rx_pin); 	 //set U8 to be RX
	lds R24,98
	andi R24,251
	sts 98,R24
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
	.area vector(rom, abs)
	.org 72
	jmp _uart0_rx_isr
	.area text(rom, con, rel)
	.dbfile H:\AMS16\software\atmel\MAINBO~1\working\rlm216\uart0.c
	.dbfunc e uart0_rx_isr _uart0_rx_isr fV
	.even
_uart0_rx_isr::
	st -y,R2
	st -y,R24
	st -y,R25
	st -y,R30
	st -y,R31
	in R2,0x3f
	st -y,R2
	.dbline -1
	.dbline 41
;  
; }
; /*************************************************************/
; #pragma interrupt_handler uart0_rx_isr:19
; void uart0_rx_isr(void)
; {
	.dbline 42
;   uart_rx_data0 = UDR0;
	in R2,0xc
	sts _uart_rx_data0,R2
	.dbline 44
;  
;   uart_new_data_sorted0++;
	lds R24,_uart_new_data_sorted0
	subi R24,255    ; addi 1
	sts _uart_new_data_sorted0,R24
	.dbline 45
;   if (uart_rx_index0 == UART_RECEIVE_BUFFER){
	lds R24,_uart_rx_index0
	cpi R24,255
	brne L3
X0:
	.dbline 45
	.dbline 46
;  	   uart_rx_index0 = 0;
	clr R2
	sts _uart_rx_index0,R2
	.dbline 47
; 	   uart_rx_buffer0[uart_rx_index0] = uart_rx_data0;
	ldi R24,<_uart_rx_buffer0
	ldi R25,>_uart_rx_buffer0
	mov R30,R2
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_uart_rx_data0
	std z+0,R2
	.dbline 48
; 	   }
	xjmp L4
L3:
	.dbline 49
;  	else{
	.dbline 50
;  	   uart_rx_index0++;
	lds R24,_uart_rx_index0
	subi R24,255    ; addi 1
	sts _uart_rx_index0,R24
	.dbline 51
; 	   uart_rx_buffer0[uart_rx_index0] = uart_rx_data0;
	ldi R24,<_uart_rx_buffer0
	ldi R25,>_uart_rx_buffer0
	lds R30,_uart_rx_index0
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_uart_rx_data0
	std z+0,R2
	.dbline 52
; 	   }
L4:
	.dbline -2
L2:
	.dbline 0 ; func end
	ld R2,y+
	out 0x3f,R2
	ld R31,y+
	ld R30,y+
	ld R25,y+
	ld R24,y+
	ld R2,y+
	reti
	.dbend
	.dbfunc e UART0_disable _UART0_disable fV
	.even
_UART0_disable::
	.dbline -1
	.dbline 56
; }
; /***************************************************************/
; void UART0_disable(void)
; {
	.dbline 57
;   UCSR0B &= ~BIT7;
	cbi 0xa,7
	.dbline -2
L5:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART0_enable _UART0_enable fV
	.even
_UART0_enable::
	.dbline -1
	.dbline 61
; }
; /***************************************************************/
; void UART0_enable(void)
; {
	.dbline 62
;   UCSR0B |= BIT7;
	sbi 0xa,7
	.dbline -2
L6:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART0_receive _UART0_receive fc
;          dummy -> R12
;              i -> R10
	.even
_UART0_receive::
	st -y,R10
	st -y,R12
	.dbline -1
	.dbline 66
; }
; /****************************************************************/
; unsigned char UART0_receive(void)
; {
	.dbline 71
;  unsigned char i;
;  unsigned char dummy;
;  
; 	/* wait for data to be recieved */
; 	if ((UCSR0A & BIT7) != 0){	//RXC0 is bit 7
	sbis 0xb,7
	rjmp L8
X1:
	.dbline 71
	.dbline 73
; 		/* get and return received data from buffer */
; 		if ((UCSR0A & (BIT4|BIT3|BIT2)) == 0){ //Checking for Parity, Framing and Buffer Errors
	in R24,0xb
	andi R24,28
	brne L10
X2:
	.dbline 73
	.dbline 74
; 		   i = UDR0;
	in R10,0xc
	.dbline 75
; 		   uart_received0++;
	lds R24,_uart_received0
	subi R24,255    ; addi 1
	sts _uart_received0,R24
	.dbline 76
; 		   }
	xjmp L11
L10:
	.dbline 77
; 		else{
	.dbline 78
; 			dummy = UDR0;
	in R12,0xc
	.dbline 79
; 			UART0_RX_RESET();			//restart UART0 receiver
	xcall _UART0_RX_RESET
	.dbline 80
; 			}
L11:
	.dbline 81
; 	}
L8:
	.dbline 82
;  return i;
	mov R16,R10
	.dbline -2
L7:
	.dbline 0 ; func end
	ld R12,y+
	ld R10,y+
	ret
	.dbsym r dummy 12 c
	.dbsym r i 10 c
	.dbend
	.dbfunc e UART0_RX_RESET _UART0_RX_RESET fV
	.even
_UART0_RX_RESET::
	.dbline -1
	.dbline 86
; }
; /****************************************************************/
; void UART0_RX_RESET(void)
; {
	.dbline 87
;  UCSR0B &= ~BIT4;			//disable RXEN
	cbi 0xa,4
	.dbline 88
;  wait(500);
	ldi R16,500
	ldi R17,1
	xcall _wait
	.dbline 89
;  UCSR0B |= BIT4;			//enable RXEN
	sbi 0xa,4
	.dbline -2
L12:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART0_transmit _UART0_transmit fV
;           data -> R16
	.even
_UART0_transmit::
	.dbline -1
	.dbline 93
; }		
; /****************************************************************/
; void UART0_transmit(unsigned char data)
; {
	.dbline 94
;  if ((UCSR0A & BIT5) != 0){	  // UDRE0 is bit 5, buffer is empty?
	sbis 0xb,5
	rjmp L14
X3:
	.dbline 94
	.dbline 95
; 	UDR0 = data;
	out 0xc,R16
	.dbline 96
; 	uart_tx_data0++;
	lds R24,_uart_tx_data0
	subi R24,255    ; addi 1
	sts _uart_tx_data0,R24
	.dbline 97
; 	}
L14:
	.dbline -2
L13:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e UART0_receive_buffer _UART0_receive_buffer fV
;           data -> R16
	.even
_UART0_receive_buffer::
	.dbline -1
	.dbline 101
; }
; /*************************************************************/
; void UART0_receive_buffer(unsigned char data)
; {
	.dbline 102
;  if (uart_received0 != 0){
	lds R2,_uart_received0
	tst R2
	breq L17
X4:
	.dbline 102
	.dbline 103
;  	uart_received0--;
	mov R24,R2
	subi R24,1
	sts _uart_received0,R24
	.dbline 104
; 	uart_new_data_sorted0++;
	lds R24,_uart_new_data_sorted0
	subi R24,255    ; addi 1
	sts _uart_new_data_sorted0,R24
	.dbline 105
;  	if (uart_rx_index0 == UART_RECEIVE_BUFFER){
	lds R24,_uart_rx_index0
	cpi R24,255
	brne L19
X5:
	.dbline 105
	.dbline 106
;  	   uart_rx_index0 = 0;
	clr R2
	sts _uart_rx_index0,R2
	.dbline 107
; 	   uart_rx_buffer0[uart_rx_index0] = data;
	ldi R24,<_uart_rx_buffer0
	ldi R25,>_uart_rx_buffer0
	mov R30,R2
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 108
; 	   }
	xjmp L20
L19:
	.dbline 109
;  	else{
	.dbline 110
;  	   uart_rx_index0++;
	lds R24,_uart_rx_index0
	subi R24,255    ; addi 1
	sts _uart_rx_index0,R24
	.dbline 111
; 	   uart_rx_buffer0[uart_rx_index0] = data;
	ldi R24,<_uart_rx_buffer0
	ldi R25,>_uart_rx_buffer0
	lds R30,_uart_rx_index0
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 112
; 	   }
L20:
	.dbline 113
; 	}
L17:
	.dbline -2
L16:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\AMS16\software\atmel\MAINBO~1\working\rlm216\uart0.c
_uart_rx_buffer0::
	.blkb 256
	.dbsym e uart_rx_buffer0 _uart_rx_buffer0 A[256:256]c
_uart_tx_data0::
	.blkb 1
	.dbsym e uart_tx_data0 _uart_tx_data0 c
_uart_rx_data0::
	.blkb 1
	.dbsym e uart_rx_data0 _uart_rx_data0 c
; }
