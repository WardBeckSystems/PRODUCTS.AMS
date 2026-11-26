NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                        func_lit   008C   0182 =    386. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       008C  __func_lit_start
       020E  __func_lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   020E   0012 =     18. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       020E  __lit_start
       0220  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0220   007F =    127. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0220  __idata_start
       029F  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   02A0   457C =  17788. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0150  __start
       0150  __text_start
       0170  _exit
       0171  _wait_ms
       0185  _wait_us
       019A  _initialization
       01B0  _port_init
       01CB  _watchdog_init
       01CF  _uart0_init
       01E6  _uart1_init
       0201  _OPTREX_lcd_initialization
       021E  _OPTREX_lcd_display
       023D  _OPTREX_lcd_write_init
       0246  _OPTREX_lcd_write_address
       0260  _OPTREX_lcd_write_data
       027D  _OPTREX_lcd_read
       0285  _OPTREX_busy_check
       0298  _UART0_transmit
       02A3  _UART0_receive
       02AF  _UART0_flush
       02B4  _UART0_translate
       079E  _UART0_com_check
       07C6  _UART0_transmit_counter
       07E4  _UART0_setup
       082B  _UART1_transmit
       0839  _UART1_receive
       084A  _UART1_flush
       0852  _UART1_transmit_counter
       0878  _UART1_setup
       090B  _UART1_com_check
       0924  _READ_ENCODER1
       0926  _TRANSLATE_ENCODER1
       09BC  _DEBOUNCE_ENCODER1
       09D3  _TRANSLATE_SHAFT_ENCODER1
       09F7  _PROCESS_SHAFT_ENCODER1
       0AA2  _TEST_ENCODER1
       0AAB  _READ_ENCODER2
       0AAD  _TRANSLATE_ENCODER2
       0B63  _DEBOUNCE_ENCODER2
       0B7A  _TRANSLATE_SHAFT_ENCODER2
       0BA4  _PROCESS_SHAFT_ENCODER2_FINE
       0CC2  _PROCESS_SHAFT_ENCODER2_LARGE
       0E43  _TEST_ENCODER2
       0E4C  _audio_update
       0E6A  _volume_update
       0E88  _update_display
       2161  _duty_cycle
       218E  _main
       220F  push_arg4
       2211  push_arg2
       2214  empy16s
       2224  pop_gset2
       2227  pop_gset3
       222A  push_gset1
       222D  pop_gset1
       222E  pop
       2241  push_gset2
       2245  push_gset3
       2249  neg32
       2252  lpm32
       2266  fp2int
       226F  nojump1
       2274  fp2long
       227B  nojump2
       227D  FTOI
       227F  FTOL
       22AE  int2fp
       22B4  long2fp
       22B9  ITOF
       22DE  save_floatregs
       22E9  restore_floatregs
       22F4  stk2arg1
       22F9  stk2arg0
       22FE  float_epilog
       2305  float_prolog
       2308  add32fs
       230B  add32f
       2310  sub32fs
       2313  sub32f
       2318  fret2
       231F  FSUB
       2320  FADD
       2365  usub24
       2375  empy32fs
       2378  empy32f
       2381  eFMUL
       2399  eumul24
       23C0  savfacc1
       23C3  restorefacc1
       23C6  unpackfacc1
       23CF  negmant
       23D5  maxres
       23DC  minres
       23E2  ac1toac2
       23E8  swapacc
       23F4  unpack
       2406  repack
       240E  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   007F =    127. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  __data_start
       0100  _encoder_state1
       0101  _encoder_state2_large
       0102  _encoder_state2_fine
       0103  _counter
       0104  _LARGE_change
       0105  _FINE_change
       0106  _FINE_counter
       0107  _uart_received0
       0108  _buffer_free0
       0109  _uart_byte1
       010A  _buffer_free1
       010B  _uart_received1
       010C  _uart_byte2
       010D  _audio
       010E  _volume
       010F  _level
       0111  _backlight
       0112  _analog
       0113  _digital
       0114  _embedded
       0115  _mute
       0116  _screen
       0117  _PCM
       0118  _NO_LOCK
       0119  _line1
       011B  _line2
       011D  _av_line1
       011F  _av_line2
       0121  _temp
       0123  _line3
       017F  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   017F   0024 =     36. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       017F  _dolbye_display
       017F  __bss_start
       0180  _dolbydigital_display
       0181  _dolbye
       0182  _dolbydigital
       0183  _switch2_counter
       0184  _release2
       0185  _switch1_counter
       0186  _release1
       0187  _backlight_counter
       0188  _display
       0189  _transmit_counter1
       018B  _com_counter1
       018D  _uart_tx_data1
       018E  _uart_valid1
       018F  _uart_data1
       0190  _uart_valid0
       0191  _no_com
       0192  _uart_tx_data0
       0193  _uart_data0
       0194  _transmit_counter0
       0196  _com_counter0
       0198  _BusyFlag
       0199  _encoder_action2
       019A  _encoder_action1
       019B  _shaft_encoder2
       019C  _shaft_encoder1
       019D  _encoder2_data
       019E  _encoder1_data
       019F  _switch2
       01A1  _switch1
       01A3  __bss_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   0004 =      4. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\ICC\lib\crtatmega.o	[ crtatmega.s ]
ams4e.o	[ ams4e.c ]
<library>	[ asave.s, emul16s.s, gpop2.s, gpop3.s, gpush.s, gpush2.s, gpush3.s, lneg.s, lpm32.s, fp2int.s, fpint2fp.s ]
[ fputil.s, fpadd.s, fpemul.s, fputil2.s, fputil3.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x8c
data = 0x100
eeprom:1.4096

