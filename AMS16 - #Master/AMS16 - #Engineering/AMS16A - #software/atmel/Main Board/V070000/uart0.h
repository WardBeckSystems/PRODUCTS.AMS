#ifndef __UART0_H
#define __UART0_H

/*****************************************************************************/
#define UART_RECEIVE_BUFFER	 255
#define UART_RECEIVE_BUFFER_SIZE UART_RECEIVE_BUFFER+1

#define RX_BUFFER 			 35
#define RX_BUFFER_SIZE		 RX_BUFFER+1

/*****************************************************************************/
#define UART0_TX_PORT		PORTF
#define	uart0_tx_pin 		BIT3
#define UART0_RX_PORT		PORTF
#define	uart0_rx_pin 		BIT2

/*****************************************************************************/
#define VOL_HUND_MAX		  1
#define VOL_TENS_MAX		  10
#define VOL_ONES_MAX		  10

/*****************************************************************************/
#define NO_OF_INPUTS				0x32

/*****************************************************************************/
#define INPUT_STABLE_COUNT	5

/*****************************************************************************/
#define Transmit_Counter	  2

/*****************************************************************************/
extern unsigned char uart_rx_buffer0[UART_RECEIVE_BUFFER_SIZE];

/*****************************************************************************/
void uart0_init(void);
void UART0_translate(unsigned char *data_buffer);
void UART0_transmit_counter(void);

#endif