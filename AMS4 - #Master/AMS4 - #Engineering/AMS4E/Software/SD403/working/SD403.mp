NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                        func_lit   008C   009A =    154. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       008C  __func_lit_start
       0126  __func_lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   0126   0012 =     18. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0126  __lit_start
       0138  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0138   0074 =    116. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0138  __idata_start
       01AC  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   01AC   1BC2 =   7106. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       00D6  __start
       00D6  __text_start
       00F6  _exit
       00F7  _wait_ms
       010B  _wait_us
       0120  _initialization
       0136  _port_init
       0151  _watchdog_init
       0155  _uart0_init
       016C  _uart1_init
       0187  _OPTREX_lcd_initialization
       01A4  _OPTREX_lcd_display
       01C3  _OPTREX_lcd_write_init
       01CC  _OPTREX_lcd_write_address
       01E6  _OPTREX_lcd_write_data
       0203  _OPTREX_lcd_read
       020B  _OPTREX_busy_check
       021E  _UART0_transmit
       0229  _UART0_receive
       0235  _UART0_flush
       023A  _UART0_translate
       05B6  _UART0_com_check
       0641  _UART0_transmit_counter
       066B  _UART0_setup
       0703  _UART0_TX_RX_CONTROL
       0755  _UART1_transmit
       0763  _UART1_receive
       0774  _UART1_flush
       077C  _UART1_transmit_counter
       07A2  _UART1_setup
       0835  _UART1_com_check
       084E  _READ_ENCODER1
       0850  _TRANSLATE_ENCODER1
       0871  _DEBOUNCE_ENCODER1
       0888  _TRANSLATE_SHAFT_ENCODER1
       08AC  _PROCESS_SHAFT_ENCODER1
       0957  _TEST_ENCODER1
       0960  _READ_ENCODER2
       0962  _TRANSLATE_ENCODER2
       0983  _DEBOUNCE_ENCODER2
       099A  _TRANSLATE_SHAFT_ENCODER2
       09C4  _PROCESS_SHAFT_ENCODER2
       0A6F  _TEST_ENCODER2
       0A78  _audio_update
       0A96  _Address_update
       0AB4  _update_display
       0C2E  _duty_cycle
       0C5B  _main
       0CBF  push_arg4
       0CC1  push_arg2
       0CC4  empy16s
       0CD4  pop_gset2
       0CD7  push_gset1
       0CDA  pop_gset1
       0CDB  pop
       0CEE  push_gset2
       0CF2  neg32
       0CFB  lpm32
       0D0F  fp2int
       0D18  nojump1
       0D1D  fp2long
       0D24  nojump2
       0D26  FTOI
       0D28  FTOL
       0D57  int2fp
       0D5D  long2fp
       0D62  ITOF
       0D87  save_floatregs
       0D92  restore_floatregs
       0D9D  stk2arg1
       0DA2  stk2arg0
       0DA7  float_epilog
       0DAE  float_prolog
       0DB1  add32fs
       0DB4  add32f
       0DB9  sub32fs
       0DBC  sub32f
       0DC1  fret2
       0DC8  FSUB
       0DC9  FADD
       0E0E  usub24
       0E1E  empy32fs
       0E21  empy32f
       0E2A  eFMUL
       0E42  eumul24
       0E69  savfacc1
       0E6C  restorefacc1
       0E6F  unpackfacc1
       0E78  negmant
       0E7E  maxres
       0E85  minres
       0E8B  ac1toac2
       0E91  swapacc
       0E9D  unpack
       0EAF  repack
       0EB7  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0074 =    116. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  _encoder_state1
       0100  __data_start
       0101  _encoder_state2
       0102  _uart_received0
       0103  _uart_valid0
       0104  _buffer_free0
       0105  _uart_byte1
       0106  _buffer_free1
       0107  _uart_received1
       0108  _uart_byte2
       0109  _RX_MODE
       010A  _TX_MODE
       010C  _Control_Counter0
       010E  _audio
       010F  _volume
       0110  _level
       0112  _backlight
       0113  _swap
       0114  _address
       0115  _old_data
       0116  _uart_byte_received0
       0117  _response
       0118  _analog
       0119  _digital
       011A  _embedded
       011B  _mute
       011C  _screen
       011D  _PCM
       011E  _NO_LOCK
       011F  _line1
       0121  _line2
       0123  _av_line1
       0125  _av_line2
       0127  _temp
       0129  _line3
       0174  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0174   0023 =     35. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0174  _dolbye_display
       0174  __bss_start
       0175  _dolbydigital_display
       0176  _dolbye
       0177  _dolbydigital
       0178  _switch2_counter
       0179  _release2
       017A  _switch1_counter
       017B  _release1
       017C  _backlight_counter
       017D  _display
       017E  _transmit_counter1
       0180  _com_counter1
       0182  _uart_tx_data1
       0183  _uart_valid1
       0184  _uart_data1
       0185  _no_com
       0186  _uart_tx_data0
       0187  _uart_data0
       0188  _transmit_counter0
       018A  _com_counter0
       018C  _BusyFlag
       018D  _encoder_action2
       018E  _encoder_action1
       018F  _shaft_encoder2
       0190  _shaft_encoder1
       0191  _encoder2_data
       0192  _encoder1_data
       0193  _switch2
       0195  _switch1
       0197  __bss_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   0004 =      4. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\icc\lib\crtatmega.o	[ crtatmega.s ]
SD403.o	[ SD403.c ]
<library>	[ asave.s, emul16s.s, gpop2.s, gpush.s, gpush2.s, lneg.s, lpm32.s, fp2int.s, fpint2fp.s, fputil.s, fpadd.s ]
[ fpemul.s, fputil2.s, fputil3.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x8c
data = 0x100
eeprom:1.4096

