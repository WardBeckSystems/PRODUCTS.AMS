NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                        func_lit   008C   00BA =    186. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       008C  __func_lit_start
       0146  __func_lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0146   00A1 =    161. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0146  __idata_start
       01E7  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   01E8   1CFE =   7422. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       00F4  __text_start
       00F4  __start
       0114  _exit
       0115  _wait_ms
       0129  _wait_us
       013E  _initialization
       0154  _port_init
       016F  _watchdog_init
       0173  _uart0_init
       018A  _uart1_init
       01A5  _OPTREX_lcd_initialization
       01C2  _OPTREX_lcd_display
       01E1  _OPTREX_lcd_write_init
       01EA  _OPTREX_lcd_write_address
       0204  _OPTREX_lcd_write_data
       0221  _OPTREX_lcd_read
       0229  _OPTREX_busy_check
       023C  _UART0_transmit
       0247  _UART0_receive
       0253  _UART0_flush
       0258  _Bootloader
       025C  _UART0_translate
       05F4  _UART0_com_check
       061C  _UART0_transmit_counter
       063A  _UART0_setup
       0681  _UART1_transmit
       068F  _UART1_receive
       06A0  _UART1_flush
       06A8  _UART1_transmit_counter
       06CE  _UART1_setup
       0761  _UART1_com_check
       077A  _READ_ENCODER1
       077C  _TRANSLATE_ENCODER1
       07F4  _DEBOUNCE_ENCODER1
       080B  _TRANSLATE_SHAFT_ENCODER1
       082F  _PROCESS_SHAFT_ENCODER1
       08DA  _TEST_ENCODER1
       08E3  _READ_ENCODER2
       08E5  _TRANSLATE_ENCODER2
       0937  _DEBOUNCE_ENCODER2
       094E  _TRANSLATE_SHAFT_ENCODER2
       0978  _PROCESS_SHAFT_ENCODER2_FINE
       0A96  _PROCESS_SHAFT_ENCODER2_LARGE
       0C17  _TEST_ENCODER2
       0C20  _audio_update
       0C3E  _volume_update
       0C5F  _update_display
       0E73  _activity_monitor
       0E9D  _duty_cycle
       0ECA  _main
       0F3E  empy16s
       0F4E  pop_gset2
       0F51  pop_gset3
       0F54  push_gset1
       0F57  pop_gset1
       0F58  pop
       0F6B  push_gset2
       0F6F  push_gset3
       0F73  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   00A1 =    161. bytes (rel,con,ram)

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
       010D  _level
       010E  _audio
       010F  _volume
       0110  _backlight
       0111  _analog
       0112  _digital
       0113  _embedded
       0114  _mute
       0115  _screen
       0116  _PCM
       0117  _NO_LOCK
       0118  _test
       0119  _op_line1
       012A  _op_line2
       013B  _line1
       014C  _line2
       015D  _mute_temp
       016E  _line3
       017F  _line4
       0190  _line5
       01A1  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   01A1   0028 =     40. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       01A1  __bss_start
       01A1  _activity_counter
       01A3  _volume_check
       01A4  _dolbye_display
       01A5  _dolbydigital_display
       01A6  _dolbye
       01A7  _dolbydigital
       01A8  _switch2_counter
       01A9  _release2
       01AA  _switch1_counter
       01AB  _release1
       01AC  _backlight_counter
       01AD  _mute_level
       01AE  _display
       01AF  _transmit_counter1
       01B1  _com_counter1
       01B3  _uart_tx_data1
       01B4  _uart_valid1
       01B5  _uart_data1
       01B6  _uart_valid0
       01B7  _no_com
       01B8  _uart_tx_data0
       01B9  _uart_data0
       01BA  _transmit_counter0
       01BC  _com_counter0
       01BE  _BusyFlag
       01BF  _encoder_action2
       01C0  _encoder_action1
       01C1  _shaft_encoder2
       01C2  _shaft_encoder1
       01C3  _encoder2_data
       01C4  _encoder1_data
       01C5  _switch2
       01C7  _switch1
       01C9  __bss_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   0004 =      4. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\icc\lib\crtatmega.o	[ crtatmega.s ]
ams4e.o	[ ams4e.c ]
<library>	[ emul16s.s, gpop2.s, gpop3.s, gpush.s, gpush2.s, gpush3.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x8c
data = 0x100
eeprom:1.4096
bootloader:0x1e000.0x20000

