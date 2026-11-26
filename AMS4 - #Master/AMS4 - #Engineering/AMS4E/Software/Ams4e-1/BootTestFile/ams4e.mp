NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   008C   007F =    127. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       008C  __idata_start
       010B  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   010C   034C =    844. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0086  __text_start
       0086  __start
       00A6  _exit
       00A7  _wait_ms
       00BB  _wait_us
       00D0  _initialization
       00E6  _port_init
       0101  _watchdog_init
       0105  _uart0_init
       011C  _uart1_init
       0137  _OPTREX_lcd_initialization
       0154  _OPTREX_lcd_display
       0173  _OPTREX_lcd_write_init
       017C  _OPTREX_lcd_write_address
       0196  _OPTREX_lcd_write_data
       01B3  _OPTREX_lcd_read
       01BB  _OPTREX_busy_check
       01CE  _UART0_receive
       01DA  _main
       020E  pop_gset2
       0211  push_gset1
       0214  pop_gset1
       0215  pop
       0228  push_gset2
       022C  __text_end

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
                             bss   017F   0025 =     37. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       017F  __bss_start
       017F  _data
       0180  _dolbye_display
       0181  _dolbydigital_display
       0182  _dolbye
       0183  _dolbydigital
       0184  _switch2_counter
       0185  _release2
       0186  _switch1_counter
       0187  _release1
       0188  _backlight_counter
       0189  _display
       018A  _transmit_counter1
       018C  _com_counter1
       018E  _uart_tx_data1
       018F  _uart_valid1
       0190  _uart_data1
       0191  _uart_valid0
       0192  _no_com
       0193  _uart_tx_data0
       0194  _uart_data0
       0195  _transmit_counter0
       0197  _com_counter0
       0199  _BusyFlag
       019A  _encoder_action2
       019B  _encoder_action1
       019C  _shaft_encoder2
       019D  _shaft_encoder1
       019E  _encoder2_data
       019F  _encoder1_data
       01A0  _switch2
       01A2  _switch1
       01A4  __bss_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   0004 =      4. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\ICC\lib\crtatmega.o	[ crtatmega.s ]
ams4e.o	[ ams4e.c ]
<library>	[ gpop2.s, gpush.s, gpush2.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x8c
data = 0x100
eeprom:1.4096

