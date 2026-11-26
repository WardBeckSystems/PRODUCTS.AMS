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
                           idata   0138   0084 =    132. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0138  __idata_start
       01BC  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   01BC   1B10 =   6928. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       00DE  __start
       00DE  __text_start
       00FE  _exit
       00FF  _wait_ms
       0113  _wait_us
       0128  _initialization
       013E  _port_init
       0159  _watchdog_init
       015D  _uart0_init
       0174  _uart1_init
       018F  _OPTREX_lcd_initialization
       01AC  _OPTREX_lcd_display
       01CB  _OPTREX_lcd_write_init
       01D4  _OPTREX_lcd_write_address
       01EE  _OPTREX_lcd_write_data
       020B  _OPTREX_lcd_read
       0213  _OPTREX_busy_check
       0226  _UART0_transmit
       0231  _UART0_receive
       023D  _UART0_flush
       0242  _UART0_translate
       05A6  _UART0_com_check
       0618  _UART0_transmit_counter
       063E  _UART0_setup
       06F7  _UART1_transmit
       0705  _UART1_receive
       0716  _UART1_flush
       071E  _UART1_transmit_counter
       0744  _UART1_setup
       07D7  _UART1_com_check
       07F0  _READ_ENCODER1
       07F2  _TRANSLATE_ENCODER1
       0813  _DEBOUNCE_ENCODER1
       082A  _TRANSLATE_SHAFT_ENCODER1
       084E  _PROCESS_SHAFT_ENCODER1
       08F9  _TEST_ENCODER1
       0902  _READ_ENCODER2
       0904  _TRANSLATE_ENCODER2
       0925  _DEBOUNCE_ENCODER2
       093C  _TRANSLATE_SHAFT_ENCODER2
       0966  _PROCESS_SHAFT_ENCODER2
       0A11  _TEST_ENCODER2
       0A1A  _audio_update
       0A38  _Address_update
       0A56  _update_display
       0BE3  _duty_cycle
       0C10  _main
       0C6E  push_arg4
       0C70  push_arg2
       0C73  empy16s
       0C83  pop_gset2
       0C86  push_gset1
       0C89  pop_gset1
       0C8A  pop
       0C9D  push_gset2
       0CA1  neg32
       0CAA  lpm32
       0CBE  fp2int
       0CC7  nojump1
       0CCC  fp2long
       0CD3  nojump2
       0CD5  FTOI
       0CD7  FTOL
       0D06  int2fp
       0D0C  long2fp
       0D11  ITOF
       0D36  save_floatregs
       0D41  restore_floatregs
       0D4C  stk2arg1
       0D51  stk2arg0
       0D56  float_epilog
       0D5D  float_prolog
       0D60  add32fs
       0D63  add32f
       0D68  sub32fs
       0D6B  sub32f
       0D70  fret2
       0D77  FSUB
       0D78  FADD
       0DBD  usub24
       0DCD  empy32fs
       0DD0  empy32f
       0DD9  eFMUL
       0DF1  eumul24
       0E18  savfacc1
       0E1B  restorefacc1
       0E1E  unpackfacc1
       0E27  negmant
       0E2D  maxres
       0E34  minres
       0E3A  ac1toac2
       0E40  swapacc
       0E4C  unpack
       0E5E  repack
       0E66  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0084 =    132. bytes (rel,con,ram)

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
       0109  _audio
       010A  _volume
       010B  _level
       010D  _backlight
       010E  _swap
       010F  _address
       0110  _old_data
       0111  _uart_byte_received0
       0112  _response
       0113  _ADDRESS
       0114  _analog
       0115  _digital
       0116  _embedded
       0117  _mute
       0118  _screen
       0119  _PCM
       011A  _NO_LOCK
       011B  _line1
       011D  _line2
       011F  _av_line1
       0121  _av_line2
       0123  _temp
       0125  _line3
       0184  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0184   0023 =     35. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0184  _dolbye_display
       0184  __bss_start
       0185  _dolbydigital_display
       0186  _dolbye
       0187  _dolbydigital
       0188  _switch2_counter
       0189  _release2
       018A  _switch1_counter
       018B  _release1
       018C  _backlight_counter
       018D  _display
       018E  _transmit_counter1
       0190  _com_counter1
       0192  _uart_tx_data1
       0193  _uart_valid1
       0194  _uart_data1
       0195  _no_com
       0196  _uart_tx_data0
       0197  _uart_data0
       0198  _transmit_counter0
       019A  _com_counter0
       019C  _BusyFlag
       019D  _encoder_action2
       019E  _encoder_action1
       019F  _shaft_encoder2
       01A0  _shaft_encoder1
       01A1  _encoder2_data
       01A2  _encoder1_data
       01A3  _switch2
       01A5  _switch1
       01A7  __bss_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   0004 =      4. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\icc\lib\crtatmega.o	[ crtatmega.s ]
rs422tx.o	[ rs422tx.c ]
<library>	[ asave.s, emul16s.s, gpop2.s, gpush.s, gpush2.s, lneg.s, lpm32.s, fp2int.s, fpint2fp.s, fputil.s, fpadd.s ]
[ fpemul.s, fputil2.s, fputil3.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x8c
data = 0x100
eeprom:1.4096

