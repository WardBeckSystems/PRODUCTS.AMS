NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                        func_lit   008C   007C =    124. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       008C  __func_lit_start
       0108  __func_lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0108   0062 =     98. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0108  __idata_start
       016A  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   016A   10D2 =   4306. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       00B5  __text_start
       00B5  __start
       00D5  _exit
       00D6  _wait_ms
       00EA  _wait_us
       00FF  _initialization
       0113  _port_init
       012E  _uart0_init
       0145  _uart0_rx_isr
       0176  _uart1_init
       0191  _OPTREX_lcd_initialization
       01AE  _OPTREX_lcd_display
       01CD  _OPTREX_lcd_write_init
       01D6  _OPTREX_lcd_write_address
       01F0  _OPTREX_lcd_write_data
       020D  _OPTREX_lcd_read
       0215  _OPTREX_busy_check
       0228  _UART0_transmit
       0233  _UART0_receive
       0240  _UART0_buffer
       0263  _UART0_flush
       0268  _UART0_com_check
       02A1  _UART0_transmit_counter
       02EE  _UART0_setup
       0313  _UART0_MODE0_setup
       034D  _UART0_MODE1_setup
       038F  _UART0_MODE2_setup
       0425  _UART0_MODE3_setup
       0483  _UART0_MODE4_setup
       0519  _UART0_translate
       0652  _READ_ENCODER1
       0654  _TRANSLATE_ENCODER1
       0675  _DEBOUNCE_ENCODER1
       068C  _TRANSLATE_SHAFT_ENCODER1
       06B0  _PROCESS_SHAFT_ENCODER1
       075B  _TEST_ENCODER1
       0764  _READ_ENCODER2
       0766  _TRANSLATE_ENCODER2
       0787  _DEBOUNCE_ENCODER2
       079E  _TRANSLATE_SHAFT_ENCODER2
       07C8  _PROCESS_SHAFT_ENCODER2
       0873  _duty_cycle
       08A0  _main
       08F0  empy16s
       0900  pop_gset2
       0903  push_gset1
       0906  pop_gset1
       0907  pop
       091A  push_gset2
       091E  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0062 =     98. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  __data_start
       0100  _encoder_action1
       0101  _encoder_action2
       0102  _encoder_state1
       0103  _encoder_state2
       0104  _backlight
       0105  _buffer_free0
       0106  _uart_received0
       0107  _uart0_count
       0108  _uart_valid0
       0109  _uart_byte1
       010A  _com_counter0
       010C  _transmit_counter0
       010E  _MODE
       010F  _offset
       0110  _uart0_stx_received
       0111  _message_block
       0112  _data_count
       0113  _receive_in
       0114  _buffer_in
       0115  _buffer_out
       0116  _line1
       0118  _line2
       011A  _av_line2
       011C  _av_line1
       0162  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0162   002B =     43. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0162  _uart0_rx_buffer
       0162  __bss_start
       017B  _switch2_counter
       017C  _release2
       017D  _switch1_counter
       017E  _release1
       017F  _checksum
       0180  _uart_data0
       0181  _uart_tx_data0
       0182  _DATA_BYTE
       0183  _backlight_counter
       0184  _BusyFlag
       0185  _shaft_encoder2
       0186  _shaft_encoder1
       0187  _encoder2_data
       0188  _encoder1_data
       0189  _switch2
       018B  _switch1
       018D  __bss_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\icc\lib\crtatmega.o	[ crtatmega.s ]
dolby_com.o	[ dolby_com.c ]
<library>	[ emul16s.s, gpop2.s, gpush.s, gpush2.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x8c
data = 0x100
eeprom:1.4096

