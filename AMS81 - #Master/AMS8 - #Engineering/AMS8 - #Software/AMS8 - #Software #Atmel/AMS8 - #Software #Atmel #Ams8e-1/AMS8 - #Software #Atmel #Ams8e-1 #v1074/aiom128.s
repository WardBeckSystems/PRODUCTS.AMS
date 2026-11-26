; icc7avr asm header file for m128
; converted from c iom128v.h at 2007/6/7
;---------------------------------------------------------------
;
; Some basic chip info
FLASHEND    =0x1FFFF
E2END       =0xFFF
RAMSTART    =0x100
RAMEND      =0x10FF
XRAMEND     =0xFFFF
;
;
; Port G
PING        =0x63 ; memory mapped io
DDRG        =0x64 ; memory mapped io
PORTG       =0x65 ; memory mapped io
;
; Port F
PINF        =0x00
DDRF        =0x61 ; memory mapped io
PORTF       =0x62 ; memory mapped io
;
; Port E
PINE        =0x01
DDRE        =0x02
PORTE       =0x03
;
; Port D
PIND        =0x10
DDRD        =0x11
PORTD       =0x12
;
; Port C
PINC        =0x13
DDRC        =0x14
PORTC       =0x15
;
; Port B
PINB        =0x16
DDRB        =0x17
PORTB       =0x18
;
; Port A
PINA        =0x19
DDRA        =0x1A
PORTA       =0x1B
;
; ADC
ADC         =0x04
ADCL        =0x04
ADCH        =0x05
ADCSRA      =0x06
ADEN        =7
ADSC        =6
ADFR        =5
ADATE       =5
ADIF        =4
ADIE        =3
ADPS2       =2
ADPS1       =1
ADPS0       =0
ADMUX       =0x07
REFS1       =7
REFS0       =6
ADLAR       =5
MUX4        =4
MUX3        =3
MUX2        =2
MUX1        =1
MUX0        =0
;
; Analog Comparator Control and Status Register
ACSR        =0x08
ACD         =7
ACBG        =6
ACO         =5
ACI         =4
ACIE        =3
ACIC        =2
ACIS1       =1
ACIS0       =0
;
; USART0
UBRR0H      =0x90 ; memory mapped io
UBRR0L      =0x09
UCSR0C      =0x95 ; memory mapped io
UMSEL0      =6
UPM01       =5
UPM00       =4
USBS0       =3
UCSZ01      =2
UCSZ00      =1
UCPOL0      =0
UCSR0B      =0x0A
RXCIE0      =7
TXCIE0      =6
UDRIE0      =5
RXEN0       =4
TXEN0       =3
UCSZ02      =2
RXB80       =1
TXB80       =0
UCSR0A      =0x0B
RXC0        =7
TXC0        =6
UDRE0       =5
FE0         =4
DOR0        =3
UPE0        =2
U2X0        =1
MPCM0       =0
UDR0        =0x0C
;
; USART1
UBRR1H      =0x98 ; memory mapped io
UBRR1L      =0x99 ; memory mapped io
UCSR1C      =0x9D ; memory mapped io
UMSEL1      =6
UPM11       =5
UPM10       =4
USBS1       =3
UCSZ11      =2
UCSZ10      =1
UCPOL1      =0
UCSR1B      =0x9A ; memory mapped io
RXCIE1      =7
TXCIE1      =6
UDRIE1      =5
RXEN1       =4
TXEN1       =3
UCSZ12      =2
RXB81       =1
TXB81       =0
UCSR1A      =0x9B ; memory mapped io
RXC1        =7
TXC1        =6
UDRE1       =5
FE1         =4
DOR1        =3
UPE1        =2
U2X1        =1
MPCM1       =0
UDR1        =0x9C ; memory mapped io
;
; 2-wire SI
TWBR        =0x70 ; memory mapped io
TWSR        =0x71 ; memory mapped io
TWPS1       =1
TWPS0       =0
TWAR        =0x72 ; memory mapped io
TWGCE       =0
TWDR        =0x73 ; memory mapped io
TWCR        =0x74 ; memory mapped io
TWINT       =7
TWEA        =6
TWSTA       =5
TWSTO       =4
TWWC        =3
TWEN        =2
TWIE        =0
;
; SPI
SPCR        =0x0D
SPIE        =7
SPE         =6
DORD        =5
MSTR        =4
CPOL        =3
CPHA        =2
SPR1        =1
SPR0        =0
SPSR        =0x0E
SPIF        =7
WCOL        =6
SPI2X       =0
SPDR        =0x0F
;
; EEPROM
EECR        =0x1C
EERIE       =3
EEMWE       =2
EEWE        =1
EERE        =0
EEDR        =0x1D
EEAR        =0x1E
EEARL       =0x1E
EEARH       =0x1F
;
; Special Function IO Register
SFIOR       =0x20
TSM         =7
ADHSM       =4
ACME        =3
PUD         =2
PSR0        =1
PSR321      =0
;
; Watchdog Timer Control Register
WDTCR       =0x21
WDCE        =4
WDE         =3
WDP2        =2
WDP1        =1
WDP0        =0
;
; OCDR
OCDR        =0x22
IDRD        =7
;
; Timer/Counter3
ICR3        =0x80 ; memory mapped io
ICR3L       =0x80 ; memory mapped io
ICR3H       =0x81 ; memory mapped io
OCR3C       =0x82 ; memory mapped io
OCR3CL      =0x82 ; memory mapped io
OCR3CH      =0x83 ; memory mapped io
OCR3B       =0x84 ; memory mapped io
OCR3BL      =0x84 ; memory mapped io
OCR3BH      =0x85 ; memory mapped io
OCR3A       =0x86 ; memory mapped io
OCR3AL      =0x86 ; memory mapped io
OCR3AH      =0x87 ; memory mapped io
TCNT3       =0x88 ; memory mapped io
TCNT3L      =0x88 ; memory mapped io
TCNT3H      =0x89 ; memory mapped io
TCCR3C      =0x8C ; memory mapped io
FOC3A       =7
FOC3B       =6
FOC3C       =5
TCCR3B      =0x8A ; memory mapped io
ICNC3       =7
ICES3       =6
WGM33       =4
WGM32       =3
CS32        =2
CS31        =1
CS30        =0
TCCR3A      =0x8B ; memory mapped io
COM3A1      =7
COM3A0      =6
COM3B1      =5
COM3B0      =4
COM3C1      =3
COM3C0      =2
WGM31       =1
WGM30       =0
;
; Timer/Counter2
OCR2        =0x23
TCNT2       =0x24
TCCR2       =0x25
FOC2        =7
WGM20       =6
COM21       =5
COM20       =4
WGM21       =3
CS22        =2
CS21        =1
CS20        =0
;
; Timer/Counter1
ICR1        =0x26
ICR1L       =0x26
ICR1H       =0x27
OCR1C       =0x78 ; memory mapped io
OCR1CL      =0x78 ; memory mapped io
OCR1CH      =0x79 ; memory mapped io
OCR1B       =0x28
OCR1BL      =0x28
OCR1BH      =0x29
OCR1A       =0x2A
OCR1AL      =0x2A
OCR1AH      =0x2B
TCNT1       =0x2C
TCNT1L      =0x2C
TCNT1H      =0x2D
TCCR1C      =0x7A ; memory mapped io
FOC1A       =7
FOC1B       =6
FOC1C       =5
TCCR1B      =0x2E
ICNC1       =7
ICES1       =6
WGM13       =4
WGM12       =3
CS12        =2
CS11        =1
CS10        =0
TCCR1A      =0x2F
COM1A1      =7
COM1A0      =6
COM1B1      =5
COM1B0      =4
COM1C1      =3
COM1C0      =2
WGM11       =1
WGM10       =0
;
; Timer/Counter 0
ASSR        =0x30
AS0         =3
TCN0UB      =2
OCR0UB      =1
TCR0UB      =0
OCR0        =0x31
TCNT0       =0x32
TCCR0       =0x33
FOC0        =7
WGM00       =6
COM01       =5
COM00       =4
WGM01       =3
CS02        =2
CS01        =1
CS00        =0
;
; Oscillator Calibration Register
OSCCAL      =0x6F ; memory mapped io
;
; MCU
MCUSR       =0x34
MCUCSR      =0x34
JTD         =7
JTRF        =4
WDRF        =3
BORF        =2
EXTRF       =1
PORF        =0
MCUCR       =0x35
SRE         =7
SRW10       =6
SE          =5
SM1         =4
SM0         =3
SM2         =2
IVSEL       =1
IVCE        =0
;
; SPM Control and Status Register
SPMCSR      =0x68 ; memory mapped io
SPMIE       =7
RWWSB       =6
RWWSRE      =4
BLBSET      =3
PGWRT       =2
PGERS       =1
SPMEN       =0
;
; Timer/Counter Interrupts
TIFR        =0x36
OCF2        =7
TOV2        =6
ICF1        =5
OCF1A       =4
OCF1B       =3
TOV1        =2
OCF0        =1
TOV0        =0
TIMSK       =0x37
OCIE2       =7
TOIE2       =6
TICIE1      =5
OCIE1A      =4
OCIE1B      =3
TOIE1       =2
OCIE0       =1
TOIE0       =0
ETIFR       =0x7C ; memory mapped io
ICF3        =5
OCF3A       =4
OCF3B       =3
TOV3        =2
OCF3C       =1
OCF1C       =0
ETIMSK      =0x7D ; memory mapped io
TICIE3      =5
OCIE3A      =4
OCIE3B      =3
TOIE3       =2
OCIE3C      =1
OCIE1C      =0
; Èxternal Interrupts 
EIFR        =0x38
INTF7       =7
INTF6       =6
INTF5       =5
INTF4       =4
INTF3       =3
INTF2       =2
INTF1       =1
INTF0       =0
EIMSK       =0x39
INT7        =7
INT6        =6
INT5        =5
INT4        =4
INT3        =3
INT2        =2
INT1        =1
INT0        =0
EICRB       =0x3A
ISC71       =7
ISC70       =6
ISC61       =5
ISC60       =4
ISC51       =3
ISC50       =2
ISC41       =1
ISC40       =0
EICRA       =0x6A ; memory mapped io
ISC31       =7
ISC30       =6
ISC21       =5
ISC20       =4
ISC11       =3
ISC10       =2
ISC01       =1
ISC00       =0
;
; RAM page Z-pointer
RAMPZ       =0x3B
;
; XDIV Divide control register
XDIV        =0x3C
XDIVEN      =7
;
; Stack Pointer
SP          =0x3D
SPL         =0x3D
SPH         =0x3E
;
; Status REGister
SREG        =0x3F
; eXternal Memory Control Register 
XMCRB       =0x6C ; memory mapped io
XMBK        =7
XMM2        =2
XMM1        =1
XMM0        =0
XMCRA       =0x6D ; memory mapped io
SRL2        =6
SRL1        =5
SRL0        =4
SRW01       =3
SRW00       =2
SRW11       =1
;
; Port A bits
PORTA7      =7
PORTA6      =6
PORTA5      =5
PORTA4      =4
PORTA3      =3
PORTA2      =2
PORTA1      =1
PORTA0      =0
PA7         =7
PA6         =6
PA5         =5
PA4         =4
PA3         =3
PA2         =2
PA1         =1
PA0         =0
DDA7        =7
DDA6        =6
DDA5        =5
DDA4        =4
DDA3        =3
DDA2        =2
DDA1        =1
DDA0        =0
PINA7       =7
PINA6       =6
PINA5       =5
PINA4       =4
PINA3       =3
PINA2       =2
PINA1       =1
PINA0       =0
;
; Port B bits
PORTB7      =7
PORTB6      =6
PORTB5      =5
PORTB4      =4
PORTB3      =3
PORTB2      =2
PORTB1      =1
PORTB0      =0
PB7         =7
PB6         =6
PB5         =5
PB4         =4
PB3         =3
PB2         =2
PB1         =1
PB0         =0
DDB7        =7
DDB6        =6
DDB5        =5
DDB4        =4
DDB3        =3
DDB2        =2
DDB1        =1
DDB0        =0
PINB7       =7
PINB6       =6
PINB5       =5
PINB4       =4
PINB3       =3
PINB2       =2
PINB1       =1
PINB0       =0
;
; Port C bits
PORTC7      =7
PORTC6      =6
PORTC5      =5
PORTC4      =4
PORTC3      =3
PORTC2      =2
PORTC1      =1
PORTC0      =0
PC7         =7
PC6         =6
PC5         =5
PC4         =4
PC3         =3
PC2         =2
PC1         =1
PC0         =0
DDC7        =7
DDC6        =6
DDC5        =5
DDC4        =4
DDC3        =3
DDC2        =2
DDC1        =1
DDC0        =0
PINC7       =7
PINC6       =6
PINC5       =5
PINC4       =4
PINC3       =3
PINC2       =2
PINC1       =1
PINC0       =0
;
; Port D bits
PORTD7      =7
PORTD6      =6
PORTD5      =5
PORTD4      =4
PORTD3      =3
PORTD2      =2
PORTD1      =1
PORTD0      =0
PD7         =7
PD6         =6
PD5         =5
PD4         =4
PD3         =3
PD2         =2
PD1         =1
PD0         =0
DDD7        =7
DDD6        =6
DDD5        =5
DDD4        =4
DDD3        =3
DDD2        =2
DDD1        =1
DDD0        =0
PIND7       =7
PIND6       =6
PIND5       =5
PIND4       =4
PIND3       =3
PIND2       =2
PIND1       =1
PIND0       =0
;
; Port E bits
PORTE7      =7
PORTE6      =6
PORTE5      =5
PORTE4      =4
PORTE3      =3
PORTE2      =2
PORTE1      =1
PORTE0      =0
PE7         =7
PE6         =6
PE5         =5
PE4         =4
PE3         =3
PE2         =2
PE1         =1
PE0         =0
DDE7        =7
DDE6        =6
DDE5        =5
DDE4        =4
DDE3        =3
DDE2        =2
DDE1        =1
DDE0        =0
PINE7       =7
PINE6       =6
PINE5       =5
PINE4       =4
PINE3       =3
PINE2       =2
PINE1       =1
PINE0       =0
;
; Port F bits
PORTF7      =7
PORTF6      =6
PORTF5      =5
PORTF4      =4
PORTF3      =3
PORTF2      =2
PORTF1      =1
PORTF0      =0
PF7         =7
PF6         =6
PF5         =5
PF4         =4
PF3         =3
PF2         =2
PF1         =1
PF0         =0
DDF7        =7
DDF6        =6
DDF5        =5
DDF4        =4
DDF3        =3
DDF2        =2
DDF1        =1
DDF0        =0
PINF7       =7
PINF6       =6
PINF5       =5
PINF4       =4
PINF3       =3
PINF2       =2
PINF1       =1
PINF0       =0
;
; Port G bits
PORTG4      =4
PORTG3      =3
PORTG2      =2
PORTG1      =1
PORTG0      =0
PG4         =4
PG3         =3
PG2         =2
PG1         =1
PG0         =0
DDG4        =4
DDG3        =3
DDG2        =2
DDG1        =1
DDG0        =0
PING4       =4
PING3       =3
PING2       =2
PING1       =1
PING0       =0
;
; Lock and Fuse Bits with LPM/SPM instructions
; lock bits 
BLB12       =5
BLB11       =4
BLB02       =3
BLB01       =2
LB2         =1
LB1         =0
;
; fuses low bits
BODLEVEL    =7
BODEN       =6
SUT1        =5
SUT0        =4
CKSEL3      =3
CKSEL2      =2
CKSEL1      =1
CKSEL0      =0
;
; fuses high bits
OCDEN       =7
JTAGEN      =6
SPIEN       =5
CKOPT       =4
EESAVE      =3
BOOTSZ1     =2
BOOTSZ0     =1
BOOTRST     =0
;
; extended fuses
M103C       =1
WDTON       =0
;
;
; Interrupt Vectors
;
.macro set_vector_INT0
 .area vector (abs)
 .org  4
  jmp  @0
 .area text
.endmacro
.macro set_vector_EXT_INT0
 .area vector (abs)
 .org  4
  jmp  @0
 .area text
.endmacro
.macro set_vector_INT1
 .area vector (abs)
 .org  8
  jmp  @0
 .area text
.endmacro
.macro set_vector_EXT_INT1
 .area vector (abs)
 .org  8
  jmp  @0
 .area text
.endmacro
.macro set_vector_INT2
 .area vector (abs)
 .org  12
  jmp  @0
 .area text
.endmacro
.macro set_vector_EXT_INT2
 .area vector (abs)
 .org  12
  jmp  @0
 .area text
.endmacro
.macro set_vector_INT3
 .area vector (abs)
 .org  16
  jmp  @0
 .area text
.endmacro
.macro set_vector_EXT_INT3
 .area vector (abs)
 .org  16
  jmp  @0
 .area text
.endmacro
.macro set_vector_INT4
 .area vector (abs)
 .org  20
  jmp  @0
 .area text
.endmacro
.macro set_vector_EXT_INT4
 .area vector (abs)
 .org  20
  jmp  @0
 .area text
.endmacro
.macro set_vector_INT5
 .area vector (abs)
 .org  24
  jmp  @0
 .area text
.endmacro
.macro set_vector_EXT_INT5
 .area vector (abs)
 .org  24
  jmp  @0
 .area text
.endmacro
.macro set_vector_INT6
 .area vector (abs)
 .org  28
  jmp  @0
 .area text
.endmacro
.macro set_vector_EXT_INT6
 .area vector (abs)
 .org  28
  jmp  @0
 .area text
.endmacro
.macro set_vector_INT7
 .area vector (abs)
 .org  32
  jmp  @0
 .area text
.endmacro
.macro set_vector_EXT_INT7
 .area vector (abs)
 .org  32
  jmp  @0
 .area text
.endmacro
.macro set_vector_TIMER2_COMPA
 .area vector (abs)
 .org  36
  jmp  @0
 .area text
.endmacro
.macro set_vector_TIMER2_COMP
 .area vector (abs)
 .org  36
  jmp  @0
 .area text
.endmacro
.macro set_vector_TIM2_COMP
 .area vector (abs)
 .org  36
  jmp  @0
 .area text
.endmacro
.macro set_vector_TIMER2_OVF
 .area vector (abs)
 .org  40
  jmp  @0
 .area text
.endmacro
.macro set_vector_TIM2_OVF
 .area vector (abs)
 .org  40
  jmp  @0
 .area text
.endmacro
.macro set_vector_TIMER1_CAPT
 .area vector (abs)
 .org  44
  jmp  @0
 .area text
.endmacro
.macro set_vector_TIM1_CAPT
 .area vector (abs)
 .org  44
  jmp  @0
 .area text
.endmacro
.macro set_vector_TIMER1_COMPA
 .area vector (abs)
 .org  48
  jmp  @0
 .area text
.endmacro
.macro set_vector_TIM1_COMPA
 .area vector (abs)
 .org  48
  jmp  @0
 .area text
.endmacro
.macro set_vector_TIMER1_COMPB
 .area vector (abs)
 .org  52
  jmp  @0
 .area text
.endmacro
.macro set_vector_TIM1_COMPB
 .area vector (abs)
 .org  52
  jmp  @0
 .area text
.endmacro
.macro set_vector_TIMER1_OVF
 .area vector (abs)
 .org  56
  jmp  @0
 .area text
.endmacro
.macro set_vector_TIM1_OVF
 .area vector (abs)
 .org  56
  jmp  @0
 .area text
.endmacro
.macro set_vector_TIMER0_COMPA
 .area vector (abs)
 .org  60
  jmp  @0
 .area text
.endmacro
.macro set_vector_TIMER0_COMP
 .area vector (abs)
 .org  60
  jmp  @0
 .area text
.endmacro
.macro set_vector_TIM0_COMP
 .area vector (abs)
 .org  60
  jmp  @0
 .area text
.endmacro
.macro set_vector_TIMER0_OVF
 .area vector (abs)
 .org  64
  jmp  @0
 .area text
.endmacro
.macro set_vector_TIM0_OVF
 .area vector (abs)
 .org  64
  jmp  @0
 .area text
.endmacro
.macro set_vector_SPI_STC
 .area vector (abs)
 .org  68
  jmp  @0
 .area text
.endmacro
.macro set_vector_USART0_RX
 .area vector (abs)
 .org  72
  jmp  @0
 .area text
.endmacro
.macro set_vector_USART0_RXC
 .area vector (abs)
 .org  72
  jmp  @0
 .area text
.endmacro
.macro set_vector_USART0_DRE
 .area vector (abs)
 .org  76
  jmp  @0
 .area text
.endmacro
.macro set_vector_USART0_UDRE
 .area vector (abs)
 .org  76
  jmp  @0
 .area text
.endmacro
.macro set_vector_USART0_TX
 .area vector (abs)
 .org  80
  jmp  @0
 .area text
.endmacro
.macro set_vector_USART0_TXC
 .area vector (abs)
 .org  80
  jmp  @0
 .area text
.endmacro
.macro set_vector_ADC
 .area vector (abs)
 .org  84
  jmp  @0
 .area text
.endmacro
.macro set_vector_EE_RDY
 .area vector (abs)
 .org  88
  jmp  @0
 .area text
.endmacro
.macro set_vector_EE_READY
 .area vector (abs)
 .org  88
  jmp  @0
 .area text
.endmacro
.macro set_vector_ANA_COMP
 .area vector (abs)
 .org  92
  jmp  @0
 .area text
.endmacro
.macro set_vector_ANALOG_COMP
 .area vector (abs)
 .org  92
  jmp  @0
 .area text
.endmacro
.macro set_vector_TIMER1_COMPC
 .area vector (abs)
 .org  96
  jmp  @0
 .area text
.endmacro
.macro set_vector_TIM1_COMPC
 .area vector (abs)
 .org  96
  jmp  @0
 .area text
.endmacro
.macro set_vector_TIMER3_CAPT
 .area vector (abs)
 .org  100
  jmp  @0
 .area text
.endmacro
.macro set_vector_TIM3_CAPT
 .area vector (abs)
 .org  100
  jmp  @0
 .area text
.endmacro
.macro set_vector_TIMER3_COMPA
 .area vector (abs)
 .org  104
  jmp  @0
 .area text
.endmacro
.macro set_vector_TIM3_COMPA
 .area vector (abs)
 .org  104
  jmp  @0
 .area text
.endmacro
.macro set_vector_TIMER3_COMPB
 .area vector (abs)
 .org  108
  jmp  @0
 .area text
.endmacro
.macro set_vector_TIM3_COMPB
 .area vector (abs)
 .org  108
  jmp  @0
 .area text
.endmacro
.macro set_vector_TIMER3_COMPC
 .area vector (abs)
 .org  112
  jmp  @0
 .area text
.endmacro
.macro set_vector_TIM3_COMPC
 .area vector (abs)
 .org  112
  jmp  @0
 .area text
.endmacro
.macro set_vector_TIMER3_OVF
 .area vector (abs)
 .org  116
  jmp  @0
 .area text
.endmacro
.macro set_vector_TIM3_OVF
 .area vector (abs)
 .org  116
  jmp  @0
 .area text
.endmacro
.macro set_vector_USART1_RX
 .area vector (abs)
 .org  120
  jmp  @0
 .area text
.endmacro
.macro set_vector_USART1_RXC
 .area vector (abs)
 .org  120
  jmp  @0
 .area text
.endmacro
.macro set_vector_USART1_DRE
 .area vector (abs)
 .org  124
  jmp  @0
 .area text
.endmacro
.macro set_vector_USART1_UDRE
 .area vector (abs)
 .org  124
  jmp  @0
 .area text
.endmacro
.macro set_vector_USART1_TX
 .area vector (abs)
 .org  128
  jmp  @0
 .area text
.endmacro
.macro set_vector_USART1_TXC
 .area vector (abs)
 .org  128
  jmp  @0
 .area text
.endmacro
.macro set_vector_TWI
 .area vector (abs)
 .org  132
  jmp  @0
 .area text
.endmacro
.macro set_vector_TWSI
 .area vector (abs)
 .org  132
  jmp  @0
 .area text
.endmacro
.macro set_vector_SPM_RDY
 .area vector (abs)
 .org  136
  jmp  @0
 .area text
.endmacro
.macro set_vector_SPM_READY
 .area vector (abs)
 .org  136
  jmp  @0
 .area text
.endmacro
;
;---------
;<eof>
