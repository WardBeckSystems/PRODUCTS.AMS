NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                        func_lit   008C   0294 =    660. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       008C  __func_lit_start
       0320  __func_lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0320   01D7 =    471. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0320  __idata_start
       04F7  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   04F8   EB0E =  60174. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       027C  __text_start
       027C  __start
       029C  _exit
       029D  _wait_ms
       02B1  _wait_us
       02C6  _initialization
       02DD  _port_init
       02F9  _watchdog_init
       02FD  _uart0_init
       0314  _uart0_rx_isr
       034B  _UART0_disable
       034D  _UART0_enable
       034F  _uart1_init
       036A  _SIEMENS8_lcd_initialization
       0394  _SIEMENS8_lcd_display
       03A9  _SIEMENS8_lcd_write_data
       03B2  _SIEMENS8_UDC_CREATOR
       03C6  _SIEMENS8_ROW_CREATOR
       03DC  _EEPROM_initialization
       03E0  _SWITCH_ENCODER1
       03E6  _READ_ENCODER1
       03E8  _TRANSLATE_ENCODER1
       05A4  _DEBOUNCE_ENCODER1
       05BB  _SHAFT_ENCODER1
       05C3  _READ_SHAFT_ENCODER1
       05C5  _TRANSLATE_SHAFT_ENCODER1
       05E9  _PROCESS_SHAFT_ENCODER1
       0694  _SWITCH_ENCODER2
       069A  _READ_ENCODER2
       069C  _TRANSLATE_ENCODER2
       06F5  _DEBOUNCE_ENCODER2
       070C  _SHAFT_ENCODER2
       0714  _READ_SHAFT_ENCODER2
       0716  _TRANSLATE_SHAFT_ENCODER2
       073A  _PROCESS_SHAFT_ENCODER2
       07E9  _PROCESS_INFORMATION_INCREMENT
       0A28  _PROCESS_INFORMATION_DECREMENT
       0B2B  _LEFT_ENCODER_UPDATE
       0CFA  _RIGHT_ENCODER_UPDATE
       0FDB  _PROCESS_AUDIO_SOURCE
       110D  _PROCESS_MIX_SOURCES
       117A  _PROCESS_GAIN_SOURCESA
       123C  _PROCESS_GAIN_SOURCESB
       12FE  _PROCESS_GAIN_SOURCESC
       13C0  _PROCESS_GAIN_SOURCESD
       1482  _PROCESS_GAIN_SOURCESA_R
       1544  _PROCESS_GAIN_SOURCESB_R
       1606  _PROCESS_GAIN_SOURCESC_R
       16C8  _PROCESS_GAIN_SOURCESD_R
       178A  _ISOLATE_ONES_DIGIT
       179F  _ISOLATE_TENS_DIGIT
       17B0  _PROCESS_MIX_GAIN_VALUES
       18E7  _PROCESS_MIX_GAIN_VALUES_R
       1A1E  _PROCESS_PRESET_SOURCES
       1E04  _PROCESS_SETUP_SOURCES
       1EA5  _PROCESS_SYSTEM_SETUP_SOURCES
       1EB1  _PROCESS_EXTENDED_BITSTREAM_INFORMATION
       1F15  _PROCESS_ASSIGNS_OUTPUT
       259E  _PROCESS_ASSIGNMENT_SOURCES
       29F1  _PROCESS_FAVOURITE_SOURCES
       2A60  _PROCESS_REFERENCE_SOURCE
       2A91  _PROCESS_DOLBYDIGITAL_INFORMATION
       2ABB  _PROCESS_DOLBYE_INFORMATION
       2AE4  _PROCESS_DE_CONFIGURATION_INFORMATION
       3681  _PROCESS_DD_CONFIGURATION_INFORMATION
       3D8B  _PROCESS_BITDEPTH_INFORMATION
       3E55  _PROCESS_DOLBYBITSTREAM_INFORMATION
       3F31  _PROCESS_DOLBYSURROUND_INFORMATION
       3F94  _PROCESS_CENTERMIX_INFORMATION
       3FF8  _PROCESS_SURROUNDMIX_INFORMATION
       405A  _PROCESS_ROOMTYPE_INFORMATION
       40BB  _PROCESS_RFMODULATION_INFORMATION
       40EC  _PROCESS_SAMPLERATE_INFORMATION
       414D  _PROCESS_BEGINGAIN_INFORMATION
       4176  _PROCESS_ENDGAIN_INFORMATION
       419F  _PROCESS_FRAMERATE_INFORMATION
       4261  _PROCESS_DATARATE_INFORMATION
       435D  _PROCESS_DIALNORM_INFORMATION
       4512  _PROCESS_MIXLEVEL_INFORMATION
       468A  _PROCESS_METADATA_INFORMATION
       472C  _PROCESS_VOLUME_INFORMATION
       49AB  _PROCESS_DIM_INFORMATION
       4C37  _PROCESS_VOICEOVER_SOURCES
       4C47  _UPDATE_DISPLAY
       4E7F  _ACTIVITY_MONITOR
       4F0E  _PROCESS_PUSHBUTTONS
       4F15  _READ_SWITCHES
       4F1F  _TRANSLATE_SWITCHES
       5083  _DEBOUNCE_PUSHBUTTONS
       5097  _TRANSLATE_PUSHBUTTONS
       62C2  _STORE_MIX_CHANNELS_VALUESA_L
       6335  _STORE_MIX_CHANNELS_VALUESB_L
       63A8  _STORE_MIX_CHANNELS_VALUESC_L
       641B  _STORE_MIX_CHANNELS_VALUESD_L
       648E  _STORE_MIX_CHANNELS_VALUESA_R
       6501  _STORE_MIX_CHANNELS_VALUESB_R
       6574  _STORE_MIX_CHANNELS_VALUESC_R
       65E7  _STORE_MIX_CHANNELS_VALUESD_R
       665A  _OUTPUT_LEDS
       665C  _INVERT_DATA
       6668  _REFRESH_MIX_OUTPUT_LEDSA_L
       66E5  _REFRESH_MIX_OUTPUT_LEDSB_L
       6762  _REFRESH_MIX_OUTPUT_LEDSC_L
       67DF  _REFRESH_MIX_OUTPUT_LEDSD_L
       685C  _REFRESH_MIX_OUTPUT_LEDSA_R
       68D9  _REFRESH_MIX_OUTPUT_LEDSB_R
       6956  _REFRESH_MIX_OUTPUT_LEDSC_R
       69D3  _REFRESH_MIX_OUTPUT_LEDSD_R
       6A50  _SOURCE_CHANGE
       6A6C  _SAVE_SOURCE
       6A81  _SAVE_INPUT_SOURCE_INFORMATION
       6AB6  _SAVE_MIX_IN_EEPROM
       6B2C  _SAVE
       6BA8  _RECALL_MIX_FROM_EEPROM
       6CF0  _SAVE_MODE_IN_EEPROM
       6D1E  _SAVE_ASSIGN_IN_EEPROM
       6D3E  _SAVE_DATA
       6D4F  _RECALL_ASSIGN_FROM_EEPROM
       6D78  _RECALL_MODE_FROM_EEPROM
       6DAF  _RECALL
       6DD0  _UART0_setup
       6E38  _UART0_transmit_counter
       719E  _UART0_receive
       71B2  _UART0_transmit
       71BB  _UART0_RX_RESET
       71C2  _UART0_receive_buffer
       71EC  _UART0_translate
       744E  _UART0_com_check
       746A  _UART1_transmit_counter
       74C7  _UART1_receive
       74E6  _UART1_transmit
       74ED  _UART1_RX_RESET
       74FC  _UART1_translate
       7599  _UART1_com_check
       75B1  _DATA_initialization
       7731  _main
       7781  mod8s
       7785  div8s
       7793  mod8u
       7795  div8u
       7796  xdiv8u
       77AB  empy16s
       77BB  pop_gset2
       77BE  pop_gset3
       77C1  pop_gset5
       77C4  push_gset1
       77C7  pop_gset1
       77C8  pop
       77DB  push_gset2
       77DF  push_gset3
       77E3  push_gset4
       77E7  push_gset5
       77EB  _EEPROMread
       77F2  _EEPROMwrite
       7803  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   01D7 =    471. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  __data_start
       0100  _encoder_state1
       0101  _encoder_state2
       0102  _encoder_state2_large
       0103  _encoder_state2_fine
       0104  _counter
       0105  _LARGE_change
       0106  _FINE_change
       0107  _FINE_counter
       0108  _data_available1
       0109  _uart_byte1
       010A  _sdi_carrier_lock
       010B  _sdi_audio_lock
       010C  _sdi_check
       010D  _sdi_check_counter
       010E  _sdi_data_out1
       010F  _sdi_data_out2
       0110  _data_available0
       0111  _uart_byte0
       0112  _uart_byte0_next
       0113  _uart_received_dollar
       0114  _information_refresh
       0115  _uart_rx_index0
       0116  _uart_tx_index0
       0117  _uart_received0
       0118  _rx_index_temp0
       0119  _tx_send_data0
       011A  _rx_index0
       011B  _uart_sort_data0
       011C  _uart_new_data_sorted0
       011D  _uart_received_POUND0
       011E  _uart_received_DOLLAR0
       011F  _translate_index0
       0120  _POUND_index
       0121  _DOLLAR_index
       0122  _mute
       0123  _analog
       0124  _digital
       0125  _embedded
       0126  _preset
       0127  _preset_tally
       0128  _preset_left_or_right
       0129  _preset_index
       012A  _preset_selector
       012B  _reference
       012C  _screen
       012D  _display
       012E  _source
       012F  _input
       0130  _input_number
       0131  _psource
       0132  _level
       0133  _audio
       0134  _volume
       0135  _volume_hundreds
       0136  _volume_tens
       0137  _volume_ones
       0138  _volume_hundreds1
       0139  _volume_tens1
       013A  _volume_ones1
       013B  _display_max
       013C  _display_min
       013D  _screen_display
       013E  _setup
       013F  _speaker
       0140  _mode
       0141  _setup_screen_mode
       0142  _output
       0143  _pb
       0144  _led_refresh
       0145  _input_refresh
       0146  _assigns_input_source
       0147  _aes75_input_source
       0148  _aes110_input_source
       0149  _sdi12_input_source
       014A  _sdi34_input_source
       014B  _audio_source_max
       014C  _audio_source_min
       014D  _assign_source
       014E  _assign_input
       014F  _format
       0150  _dialnorm
       0151  _configuration
       0152  _speaker_mute
       0153  _format1
       0154  _dialnorm1
       0155  _configuration1
       0156  _reference_lock
       0157  _mixlevel
       0158  _mixlevel1
       0159  _mixlevel_pgm
       015A  _mixlevel_max
       015B  _dialnorm_pgm
       015C  _dialnorm_max
       015D  _dialnorm_min
       015E  _mixlevel_min
       015F  _frame_rate
       0160  _frame_rate1
       0161  _data_rate
       0162  _data_rate1
       0163  _prologic
       0164  _prologic_hold
       0165  _command3
       0166  _voiceover
       0167  _voiceover_tally
       0168  _monitor_output
       0169  _dim_level
       016A  _dim_hundreds
       016B  _dim_tens
       016C  _dim_ones
       016D  _mix_information_change
       016E  _gain_index
       016F  _user_change
       0170  _extended_bitstream_request
       0171  _extended_bitstream_request_rec
       0172  _extended_bitstream_request_data
       0173  _system_setup
       0174  _DataRateEnabled
       0175  _DialNormEnabled
       0176  _FrameRateEnabled
       0177  _MixLevelEnabled
       0178  _favourite_setup
       0179  _AllEnabled
       017A  _DolbyBitstreamEnabled
       017B  _DolbySurroundEnabled
       017C  _CenterMixEnabled
       017D  _SurroundMixEnabled
       017E  _RFModEnabled
       017F  _BeginGainEnabled
       0180  _EndGainEnabled
       0181  _RoomTypeEnabled
       0182  _SampleRateEnabled
       0183  _BitDepthEnabled
       0184  _favourite_max
       0185  _favourite_min
       0186  _setup_max
       0187  _setup_min
       0188  _firmware_setup
       0189  _firmware_min
       018A  _firmware_max
       018B  _assignment1
       018C  _assignment2
       018D  _assignment3
       018E  _assignment4
       018F  _assign
       0190  _assign_max
       0191  _assign_min
       0192  _sdi_available
       0193  _op_line1
       019C  _op_line2
       01A5  _op_line3
       01AE  _line2
       01B7  _mute_temp
       01C0  _line4
       01C9  _information
       01D2  _loading
       01DB  _ref_input
       01E4  _presets
       01ED  _presetL
       01F6  _presetR
       01FF  _line5
       0208  _mix_mode
       0211  _gain
       021A  _save
       0223  _error
       022C  _no_com0
       0235  _speaker_setup
       023E  _output_setup
       0247  _mode_setup
       0250  _dim_setup
       0259  _All
       0262  _VoiceOver
       026B  _MonitorOutput
       0274  _SysSetup
       027D  _AssSetup
       0286  _FavSetup
       028F  _VerSetup
       0298  _ExitSetup
       02A1  _DataRate
       02AA  _FrameRate
       02B3  _MixLevel
       02BC  _DialNorm
       02C5  _AssignSetup
       02CE  _VersionDis
       02D7  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   02D7   012F =    303. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       02D7  _bitdepth1
       02D7  __bss_start
       02D8  _samplerate1
       02D9  _roomtype1
       02DA  _endgain1
       02DB  _begingain1
       02DC  _rfovermodulation1
       02DD  _surroundmix1
       02DE  _centermix1
       02DF  _dolbysurround1
       02E0  _dolbybitstream1
       02E1  _bitdepth
       02E2  _samplerate
       02E3  _roomtype
       02E4  _endgain
       02E5  _begingain
       02E6  _rfovermodulation
       02E7  _surroundmix
       02E8  _centermix
       02E9  _dolbysurround
       02EA  _dolbybitstream
       02EB  _commandR8
       02EC  _commandR7
       02ED  _commandR6
       02EE  _commandR5
       02EF  _commandR4
       02F0  _commandR3
       02F1  _commandR2
       02F2  _commandR1
       02F3  _commandL8
       02F4  _commandL7
       02F5  _commandL6
       02F6  _commandL5
       02F7  _commandL4
       02F8  _commandL3
       02F9  _commandL2
       02FA  _commandL1
       02FB  _command11
       02FC  _command10
       02FD  _command9
       02FE  _command8
       02FF  _command7
       0300  _command6
       0301  _command5
       0302  _command4
       0303  _command2
       0304  _command1
       0305  _no_com
       0306  _mix_channelsD_Rdata
       0307  _mix_channelsC_Rdata
       0308  _mix_channelsB_Rdata
       0309  _mix_channelsA_Rdata
       030A  _mix_channelsD_R
       0312  _mix_channelsC_R
       031A  _mix_channelsB_R
       0322  _mix_channelsA_R
       032A  _mix_gainD_R
       0332  _mix_gainC_R
       033A  _mix_gainB_R
       0342  _mix_gainA_R
       034A  _mix_gainD
       0352  _mix_gainC
       035A  _mix_gainB
       0362  _mix_gainA
       036A  _mix_channelsD_Ldata
       036B  _mix_channelsC_Ldata
       036C  _mix_channelsB_Ldata
       036D  _mix_channelsA_Ldata
       036E  _mix_channelsD_L
       0376  _mix_channelsC_L
       037E  _mix_channelsB_L
       0386  _mix_channelsA_L
       038E  _leds
       038F  _pushbuttons
       0390  _setup_sequence
       0391  _activity_counter
       0393  _mute_level
       0394  _refresh
       0395  _preset_counter
       0397  _pb_counter
       0398  _pb_release
       0399  _switch2_counter
       039A  _release2
       039B  _switch1_counter
       039C  _release1
       039D  _rx_buffer
       03AE  _uart_rx_data0
       03AF  _uart_tx_data0
       03B0  _uart_rx_buffer0
       03F1  _sdi_data_in
       03F2  _uart_received1
       03F3  _uart_tx_data1
       03F4  _transmit_counter1
       03F6  _com_counter1
       03F8  _transmit_counter0
       03FA  _com_counter0
       03FC  _encoder_action2
       03FD  _encoder_action1
       03FE  _shaft_encoder2
       03FF  _shaft_encoder1
       0400  _encoder2_data
       0401  _encoder1_data
       0402  _switch2
       0404  _switch1
       0406  __bss_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\icc\lib\crtatmega.o	[ crtatmega.s ]
v105w.o	[ v105w.c ]
<library>	[ div8s.s, div8u.s, emul16s.s, gpop2.s, gpop3.s, gpop5.s, gpush.s, gpush2.s, gpush3.s, gpush4.s, gpush5.s ]
[ eepromr.s, eepromw.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x8c
data = 0x100
eeprom:1.4096

