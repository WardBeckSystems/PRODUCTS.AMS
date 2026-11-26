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
                           idata   0146   00A0 =    160. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0146  __idata_start
       01E6  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   01E6   1CBE =   7358. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       00F3  __start
       00F3  __text_start
       0113  _exit
       0114  _wait_ms
       0128  _wait_us
       013D  _initialization
       0153  _port_init
       016E  _watchdog_init
       0172  _uart0_init
       0189  _uart1_init
       01A4  _OPTREX_lcd_initialization
       01C1  _OPTREX_lcd_display
       01E0  _OPTREX_lcd_write_init
       01E9  _OPTREX_lcd_write_address
       0203  _OPTREX_lcd_write_data
       0220  _OPTREX_lcd_read
       0228  _OPTREX_busy_check
       023B  _UART0_transmit
       0246  _UART0_receive
       0252  _UART0_flush
       0257  _UART0_translate
       05EA  _UART0_com_check
       0612  _UART0_transmit_counter
       0630  _UART0_setup
       0677  _UART1_transmit
       0685  _UART1_receive
       0696  _UART1_flush
       069E  _UART1_transmit_counter
       06C4  _UART1_setup
       0757  _UART1_com_check
       0770  _READ_ENCODER1
       0772  _TRANSLATE_ENCODER1
       07EA  _DEBOUNCE_ENCODER1
       0801  _TRANSLATE_SHAFT_ENCODER1
       0825  _PROCESS_SHAFT_ENCODER1
       08D0  _TEST_ENCODER1
       08D9  _READ_ENCODER2
       08DB  _TRANSLATE_ENCODER2
       092D  _DEBOUNCE_ENCODER2
       0944  _TRANSLATE_SHAFT_ENCODER2
       096E  _PROCESS_SHAFT_ENCODER2_FINE
       0A8C  _PROCESS_SHAFT_ENCODER2_LARGE
       0C0D  _TEST_ENCODER2
       0C16  _audio_update
       0C34  _volume_update
       0C55  _update_display
       0E69  _activity_monitor
       0E93  _duty_cycle
       0EC0  _main
       0F1D  empy16s
       0F2D  pop_gset2
       0F30  pop_gset3
       0F33  push_gset1
       0F36  pop_gset1
       0F37  pop
       0F4A  push_gset2
       0F4E  push_gset3
       0F52  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   00A0 =    160. bytes (rel,con,ram)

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
       0118  _op_line1
       0129  _op_line2
       013A  _line1
       014B  _line2
       015C  _mute_temp
       016D  _line3
       017E  _line4
       018F  _line5
       01A0  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   01A0   0028 =     40. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       01A0  __bss_start
       01A0  _activity_counter
       01A2  _volume_check
       01A3  _dolbye_display
       01A4  _dolbydigital_display
       01A5  _dolbye
       01A6  _dolbydigital
       01A7  _switch2_counter
       01A8  _release2
       01A9  _switch1_counter
       01AA  _release1
       01AB  _backlight_counter
       01AC  _mute_level
       01AD  _display
       01AE  _transmit_counter1
       01B0  _com_counter1
       01B2  _uart_tx_data1
       01B3  _uart_valid1
       01B4  _uart_data1
       01B5  _uart_valid0
       01B6  _no_com
       01B7  _uart_tx_data0
       01B8  _uart_data0
       01B9  _transmit_counter0
       01BB  _com_counter0
       01BD  _BusyFlag
       01BE  _encoder_action2
       01BF  _encoder_action1
       01C0  _shaft_encoder2
       01C1  _shaft_encoder1
       01C2  _encoder2_data
       01C3  _encoder1_data
       01C4  _switch2
       01C6  _switch1
       01C8  __bss_end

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

