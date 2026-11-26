NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                        func_lit   008C   017C =    380. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       008C  __func_lit_start
       0208  __func_lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0208   00D5 =    213. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0208  __idata_start
       02DD  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   02DE   468A =  18058. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       016F  __text_start
       016F  __start
       018F  _exit
       0190  _wait_ms
       01A4  _wait_us
       01B9  _initialization
       01CF  _port_init
       01EB  _watchdog_init
       01EF  _uart0_init
       0206  _uart1_init
       0221  _SIEMENS8_lcd_initialization
       024B  _SIEMENS8_lcd_display
       0260  _SIEMENS8_lcd_write_data
       0269  _SIEMENS8_UDC_CREATOR
       027D  _SIEMENS8_ROW_CREATOR
       0293  _EEPROM_initialization
       0297  _SWITCH_ENCODER1
       029D  _READ_ENCODER1
       029F  _TRANSLATE_ENCODER1
       0325  _DEBOUNCE_ENCODER1
       033C  _SHAFT_ENCODER1
       0344  _READ_SHAFT_ENCODER1
       0346  _TRANSLATE_SHAFT_ENCODER1
       036A  _PROCESS_SHAFT_ENCODER1
       0415  _SWITCH_ENCODER2
       041B  _READ_ENCODER2
       041D  _TRANSLATE_ENCODER2
       0466  _DEBOUNCE_ENCODER2
       047D  _SHAFT_ENCODER2
       0485  _READ_SHAFT_ENCODER2
       0487  _TRANSLATE_SHAFT_ENCODER2
       04AB  _PROCESS_SHAFT_ENCODER2
       055A  _PROCESS_SHAFT_ENCODER2_FINE
       0681  _PROCESS_SHAFT_ENCODER2_LARGE
       080B  _LEFT_ENCODER_UPDATE
       0918  _RIGHT_ENCODER_UPDATE
       09C2  _PROCESS_AUDIO_SOURCE
       0A82  _PROCESS_MIX_SOURCES
       0AC7  _PROCESS_GAIN_SOURCESA
       0B50  _PROCESS_GAIN_SOURCESB
       0BD9  _PROCESS_GAIN_SOURCESC
       0C62  _PROCESS_GAIN_SOURCESD
       0CEB  _ISOLATE_ONES_DIGIT
       0D00  _ISOLATE_TENS_DIGIT
       0D11  _PROCESS_MIX_GAIN_VALUES
       0E51  _PROCESS_PRESET_SOURCES
       0EE2  _PROCESS_REFERENCE_SOURCE
       0F0A  _PROCESS_DOLBYDIGITAL_INFORMATION
       0F14  _PROCESS_DOLBYE_INFORMATION
       0F1E  _PROCESS_DE_CONFIGURATION_INFORMATION
       119B  _PROCESS_DD_CONFIGURATION_INFORMATION
       1320  _PROCESS_DIALNORM_INFORMATION
       14D5  _PROCESS_METADATA_INFORMATION
       1555  _PROCESS_VOLUME_INFORMATION
       15B8  _UPDATE_DISPLAY
       16A5  _ACTIVITY_MONITOR
       1734  _PROCESS_PUSHBUTTONS
       173B  _READ_SWITCHES
       1744  _TRANSLATE_SWITCHES
       175D  _DEBOUNCE_PUSHBUTTONS
       1771  _TRANSLATE_PUSHBUTTONS
       1AAD  _STORE_MIX_CHANNELS_VALUESA
       1B20  _STORE_MIX_CHANNELS_VALUESB
       1B93  _STORE_MIX_CHANNELS_VALUESC
       1C06  _STORE_MIX_CHANNELS_VALUESD
       1C79  _OUTPUT_LEDS
       1C7B  _INVERT_DATA
       1C87  _REFRESH_MIX_OUTPUT_LEDSA
       1D00  _REFRESH_MIX_OUTPUT_LEDSB
       1D79  _REFRESH_MIX_OUTPUT_LEDSC
       1DF2  _REFRESH_MIX_OUTPUT_LEDSD
       1E6B  _SOURCE_CHANGE
       1E87  _SAVE_SOURCE
       1E9C  _SAVE_INPUT_SOURCE_INFORMATION
       1ED1  _SAVE_MIX_IN_EEPROM
       1F31  _SAVE
       1F81  _RECALL_MIX_FROM_EEPROM
       2032  _RECALL
       2053  _UART0_setup
       2138  _UART0_transmit_counter
       2221  _UART0_receive
       2238  _UART0_transmit
       2241  _UART0_receive_buffer
       226B  _UART0_translate
       2398  _UART0_com_check
       23B4  _main
       2403  mod16s
       2407  div16s
       2421  mod16u
       2423  div16u
       2424  xdiv16u
       243D  mod8s
       2441  div8s
       244F  mod8u
       2451  div8u
       2452  xdiv8u
       2467  empy16s
       2477  pop_gset2
       247A  pop_gset3
       247D  push_gset1
       2480  pop_gset1
       2481  pop
       2494  push_gset2
       2498  push_gset3
       249C  _EEPROMread
       24A3  _EEPROMwrite
       24B4  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   00D5 =    213. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  _encoder_state1
       0100  __data_start
       0101  _encoder_state2
       0102  _encoder_state2_large
       0103  _encoder_state2_fine
       0104  _counter
       0105  _LARGE_change
       0106  _FINE_change
       0107  _FINE_counter
       0108  _data_available0
       0109  _uart_byte0
       010A  _uart_byte0_next
       010B  _uart_received_dollar
       010C  _information_refresh
       010D  _uart_rx_index0
       010E  _uart_tx_index0
       010F  _uart_received0
       0110  _rx_index_temp0
       0111  _tx_send_data0
       0112  _rx_index0
       0113  _uart_sort_data0
       0114  _uart_new_data_sorted0
       0115  _uart_received_POUND0
       0116  _uart_received_DOLLAR0
       0117  _translate_index0
       0118  _POUND_index
       0119  _DOLLAR_index
       011A  _command1
       011B  _command2
       011C  _command3
       011D  _backlight
       011E  _mute
       011F  _analog
       0120  _digital
       0121  _embedded
       0122  _preset
       0123  _preset_tally
       0124  _preset_index
       0126  _reference
       0127  _screen
       0128  _display
       0129  _source
       012A  _input
       012B  _input_number
       012C  _level
       012D  _audio
       012E  _volume
       012F  _display_max
       0130  _display_min
       0131  _screen_display
       0132  _pb
       0133  _led_refresh
       0134  _input_refresh
       0135  _analog_input_source
       0136  _aes75_input_source
       0137  _aes110_input_source
       0138  _sdi12_input_source
       0139  _sdi34_input_source
       013A  _format
       013B  _dialnorm
       013C  _configuration
       013D  _speaker_mute
       013E  _format1
       013F  _dialnorm1
       0140  _configuration1
       0141  _reference_lock
       0142  _mix_information_change
       0143  _gain_index
       0144  _user_change
       0145  _op_line1
       014E  _op_line2
       0157  _op_line3
       0160  _line2
       0169  _mute_temp
       0172  _line4
       017B  _information
       0184  _loading
       018D  _ref_input
       0196  _presets
       019F  _line5
       01A8  _mix_mode
       01B1  _gain
       01BA  _save
       01C3  _error
       01CC  _no_com0
       01D5  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   01D5   00CF =    207. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       01D5  __bss_start
       01D5  _mix_gainD
       01DD  _mix_channelsD
       01E5  _mix_gainC
       01ED  _mix_channelsC
       01F5  _mix_gainB
       01FD  _mix_channelsB
       0205  _mix_gainA
       020D  _mix_channelsA
       0215  _leds
       0216  _pushbuttons
       0217  _activity_counter
       0219  _mute_level
       021A  _refresh
       021B  _pb_counter
       021C  _pb_release
       021D  _switch2_counter
       021E  _release2
       021F  _switch1_counter
       0220  _release1
       0221  _backlight_counter
       0222  _command4
       0223  _no_com
       0224  _rx_buffer
       0230  _uart_rx_data0
       0231  _uart_tx_data0
       0232  _uart_tx_buffer0
       0252  _uart_rx_buffer0
       0292  _transmit_counter1
       0294  _com_counter1
       0296  _transmit_counter0
       0298  _com_counter0
       029A  _encoder_action2
       029B  _encoder_action1
       029C  _shaft_encoder2
       029D  _shaft_encoder1
       029E  _encoder2_data
       029F  _encoder1_data
       02A0  _switch2
       02A2  _switch1
       02A4  __bss_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   0004 =      4. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\icc\lib\crtatmega.o	[ crtatmega.s ]
v100.o	[ v100.c ]
<library>	[ div16s.s, div16u.s, div8s.s, div8u.s, emul16s.s, gpop2.s, gpop3.s, gpush.s, gpush2.s, gpush3.s, eepromr.s ]
[ eepromw.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x8c
data = 0x100
eeprom:1.4096
bootloader:0xf000.0xffff

