NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                        func_lit   008C   03C4 =    964. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       008C  __func_lit_start
       0450  __func_lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0450   0263 =    611. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0450  __idata_start
       06B3  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   06B4   8D42 =  36162. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       035A  __text_start
       035A  __start
       037C  _exit
       037D  _initialization
       0396  _port_init
       03B2  _uart0_init
       03C9  _uart0_rx_isr
       0401  _UART0_disable
       0403  _UART0_enable
       0405  _uart1_init
       0416  _SWITCH_ENCODER1
       041E  _TRANSLATE_ENCODER1
       04F9  _SHAFT_ENCODER1
       0504  _SWITCH_ENCODER2
       050C  _TRANSLATE_ENCODER2
       056F  _PROCESS_INFORMATION_INCREMENT
       06C7  _PROCESS_INFORMATION_DECREMENT
       0813  _LEFT_ENCODER_UPDATE
       096B  _RIGHT_ENCODER_UPDATE
       0B16  _PROCESS_AUDIO_SOURCE
       0BF5  _PROCESS_MIX_SOURCES
       0C2A  _ISOLATE_ONES_DIGIT
       0C40  _ISOLATE_TENS_DIGIT
       0C51  _PROCESS_PRESET_SOURCES
       0DF0  _PROCESS_SETUP_SOURCES
       0EC7  _PROCESS_SYSTEM_SETUP_SOURCES
       0ECD  _PROCESS_EXTENDED_BITSTREAM_INFORMATION
       0FD4  _PROCESS_REFERENCE_SOURCE
       1008  _PROCESS_DOLBYDIGITAL_INFORMATION
       102B  _PROCESS_DOLBYE_INFORMATION
       104E  _PROCESS_DE_CONFIGURATION_INFORMATION
       1358  _PROCESS_DD_CONFIGURATION_INFORMATION
       1542  _PROCESS_BITDEPTH_INFORMATION
       160C  _PROCESS_DOLBYBITSTREAM_INFORMATION
       16D5  _PROCESS_DOLBYSURROUND_INFORMATION
       1732  _PROCESS_CENTERMIX_INFORMATION
       178A  _PROCESS_SURROUNDMIX_INFORMATION
       17E0  _PROCESS_LTRTDOLBYSURROUND_INFORMATION
       188E  _PROCESS_LOROSURROUND_INFORMATION
       193C  _PROCESS_LTRTCENTER_INFORMATION
       19EA  _PROCESS_LOROCENTER_INFORMATION
       1A98  _PROCESS_ROOMTYPE_INFORMATION
       1AF3  _PROCESS_COMPRESSION_INFORMATION
       1B48  _PROCESS_DYNAMICRANGE_INFORMATION
       1B9D  _PROCESS_DOLBYSURROUNDEX_INFORMATION
       1BF3  _PROCESS_DOLBYHEADPHONE_INFORMATION
       1C49  _PROCESS_STEREODOWNMIX_INFORMATION
       1C9F  _PROCESS_RFMODULATION_INFORMATION
       1CCE  _PROCESS_SAMPLERATE_INFORMATION
       1D2F  _PROCESS_BEGINGAIN_INFORMATION
       1D58  _PROCESS_ENDGAIN_INFORMATION
       1D81  _PROCESS_ORIGINALBITSTREAM_INFORMATION
       1DAC  _PROCESS_COPYRIGHT_INFORMATION
       1DD7  _PROCESS_DCHIGHPASS_INFORMATION
       1E04  _PROCESS_LFELOWPASS_INFORMATION
       1E31  _PROCESS_SURROUND3DBATTN_INFORMATION
       1E5E  _PROCESS_SURROUND90PHASE_INFORMATION
       1E8B  _PROCESS_BANDWIDTHLOWPASS_INFORMATION
       1EB8  _PROCESS_ADCONVERTER_INFORMATION
       1EE1  _PROCESS_FRAMERATE_INFORMATION
       1FA3  _PROCESS_DATARATE_INFORMATION
       2098  _PROCESS_DIALNORM_INFORMATION
       224B  _PROCESS_MIXLEVEL_INFORMATION
       23C2  _PROCESS_METADATA_INFORMATION
       24B9  _PROCESS_VOLUME_INFORMATION
       2739  _PROCESS_EXT_VOLUME_INFORMATION
       29B7  _PROCESS_DIALNORM_SETTINGS_INFORMATION
       29D8  _PROCESS_OUTPUT4_INFORMATION
       29F9  _PROCESS_CALIBRATION_INFORMATION
       2C7D  _UPDATE_DISPLAY
       2DF3  _ACTIVITY_MONITOR
       2ED9  _COMMUNICATION_MONITOR
       2F58  _PROCESS_PUSHBUTTONS
       2F5F  _READ_SWITCHES
       2F67  _TRANSLATE_SWITCHES
       2F86  _DEBOUNCE_PUSHBUTTONS
       2F9A  _TRANSLATE_PUSHBUTTONS
       3441  _SHIFT_OUT_LEDS
       3470  _SAVE_INPUT_SOURCE_INFORMATION
       34B8  _SAVE
       3535  _SAVE_MODE_IN_EEPROM
       359C  _RECALL_MODE_FROM_EEPROM
       3631  _RECALL
       3651  _UART0_setup
       36C1  _UART0_transmit_counter
       393A  _UART0_receive
       394E  _UART0_transmit
       3957  _UART0_RX_RESET
       395E  _UART0_receive_buffer
       3988  _UART0_translate
       3C88  _UART0_com_check
       3CA4  _UART1_transmit_counter
       3D13  _UART1_receive
       3D32  _UART1_transmit
       3D39  _UART1_RX_RESET
       3D48  _UART1_translate
       3E92  _UART1_com_check
       3EAA  _DATA_initialization
       3EFE  _ANALOG_CHECK
       3F02  _main
       401A  _wait
       4022  _INVERT_DATA
       402E  _MIRROR
       405A  _wait_ms
       406E  _wait_us
       4083  _watchdog_init
       4087  _READ_ENCODER1
       4089  _DEBOUNCE_ENCODER1
       40A0  _READ_SHAFT_ENCODER1
       40A2  _TRANSLATE_SHAFT_ENCODER1
       40C6  _PROCESS_SHAFT_ENCODER1
       416D  _READ_ENCODER2
       416F  _DEBOUNCE_ENCODER2
       4186  _SHAFT_ENCODER2
       418E  _READ_SHAFT_ENCODER2
       4190  _TRANSLATE_SHAFT_ENCODER2
       41B4  _PROCESS_SHAFT_ENCODER2
       425F  _SAVE_SOURCE
       4265  _SOURCE_CHANGE
       42A4  _PROCESS_VOLUME_SETUP_INFORMATION
       452E  _RETURN_FROM_INPUT_SCREEN
       4684  _PROCESS_SOURCE_INCREMENT
       47AE  _PROCESS_SOURCE_DECREMENT
       48D8  _SHIFT_OUT
       48EB  _EEPROM_initialization
       48EF  _SAVE_DATA
       4900  _READ_BOARD_ISSUE
       4913  _SIEMENS8_lcd_initialization
       493E  _SIEMENS8_lcd_display
       4952  _SIEMENS8_lcd_write_data
       495B  _SIEMENS8_UDC_CREATOR
       496F  _SIEMENS8_ROW_CREATOR
       4983  mod8s
       4987  div8s
       4995  mod8u
       4997  div8u
       4998  xdiv8u
       49AD  pop_xgsetF0FC
       49B8  push_xgsetF0FC
       49BA  push_xgset30FC
       49BC  push_xgset00FC
       49BE  push_xgset003C
       49C3  push_xgset300C
       49C8  pop_xgset300C
       49CD  push_xgsetF000
       49D2  pop_xgsetF000
       49D7  push_xgset303C
       49DE  pop_xgset303C
       49E5  _EEPROMread
       49EC  _EEPROMwrite
       49FB  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0263 =    611. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  __data_start
       0100  _save_source_counter
       0102  _data_available1
       0103  _uart_byte1
       0104  _sdi_carrier_lock
       0105  _sdi_audio_lock
       0106  _sdi_check
       0107  _sdi_check_counter
       0108  _sdi_data_out1
       0109  _sdi_data_out2
       010A  _data_available0
       010B  _uart_byte0
       010C  _uart_byte0_next
       010D  _uart_received_dollar
       010E  _information_refresh
       010F  _uart_rx_index0
       0110  _uart_tx_index0
       0111  _uart_received0
       0112  _rx_index_temp0
       0113  _tx_send_data0
       0114  _rx_index0
       0115  _uart_sort_data0
       0116  _uart_new_data_sorted0
       0117  _uart_received_POUND0
       0118  _uart_received_DOLLAR0
       0119  _translate_index0
       011A  _POUND_index
       011B  _DOLLAR_index
       011C  _mute
       011D  _analog
       011E  _multi_mode
       011F  _preset
       0120  _preset_tally
       0121  _preset_left_or_right
       0122  _preset_index
       0123  _preset_selector
       0124  _reference
       0125  _screen
       0126  _display
       0127  _source
       0128  _s_input_number
       0129  _input
       012A  _input_number
       012B  _psource
       012C  _level
       012D  _audio
       012E  _volume
       012F  _mute_level
       0130  _volume_hundreds
       0131  _volume_tens
       0132  _volume_ones
       0133  _volume_hundreds1
       0134  _volume_tens1
       0135  _volume_ones1
       0136  _multi
       0137  _ext_volume
       0138  _ext_volume_hundreds
       0139  _ext_volume_tens
       013A  _ext_volume_ones
       013B  _ext_volume_hundreds1
       013C  _ext_volume_tens1
       013D  _ext_volume_ones1
       013E  _communication_mode
       013F  _display_max
       0140  _display_min
       0141  _screen_display
       0142  _setup
       0143  _speaker
       0144  _mode
       0145  _setup_screen_mode
       0146  _output
       0147  _pb
       0148  _led_refresh
       0149  _input_refresh
       014A  _assigns_input_source
       014B  _aes75_input_source
       014C  _aes110_input_source
       014D  _sdi12_input_source
       014E  _sdi34_input_source
       014F  _audio_source_max
       0150  _audio_source_min
       0151  _assign_source
       0152  _assign_input
       0153  _analog_input_source
       0154  _analog_available
       0155  _dialnorm_settings
       0156  _format
       0157  _dialnorm
       0158  _configuration
       0159  _speaker_mute
       015A  _format1
       015B  _dialnorm1
       015C  _configuration1
       015D  _reference_lock
       015E  _mixlevel
       015F  _mixlevel1
       0160  _mixlevel_pgm
       0161  _mixlevel_max
       0162  _dialnorm_pgm
       0163  _dialnorm_max
       0164  _dialnorm_min
       0165  _mixlevel_min
       0166  _frame_rate
       0167  _frame_rate1
       0168  _data_rate
       0169  _data_rate1
       016A  _output4_settings
       016B  _save_source
       016C  _prologic
       016D  _prologic_hold
       016E  _command3
       016F  _voiceover
       0170  _voiceover_tally
       0171  _monitor_output
       0172  _dim_level
       0173  _dim_hundreds
       0174  _dim_tens
       0175  _dim_ones
       0176  _cal_level
       0177  _cal_hundreds
       0178  _cal_tens
       0179  _cal_ones
       017A  _mix_information_change
       017B  _gain_index
       017C  _user_change
       017D  _extended_bitstream_request
       017E  _extended_bitstream_request_rec
       017F  _extended_bitstream_request_data
       0180  _system_setup
       0181  _program_max
       0182  _setup_max
       0183  _setup_min
       0184  _aes75_enabled
       0185  _aes110_enabled
       0186  _analog_enabled
       0187  _sdi12_enabled
       0188  _sdi34_enabled
       0189  _inputs_enabled
       018A  _assignment1
       018B  _assignment2
       018C  _assignment3
       018D  _assignment4
       018E  _assign
       018F  _assign_max
       0190  _assign_min
       0191  _sdi_available
       0192  _input_hold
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
       0208  _ext_vol
       0211  _mix_mode
       021A  _gain
       0223  _save
       022C  _error
       0235  _no_com0
       023E  _output4_setup
       0247  _speaker_setup
       0250  _output_setup
       0259  _mode_setup
       0262  _dim_setup
       026B  _cal_setup
       0274  _dialnorm_setup
       027D  _All
       0286  _multi_setup
       028F  _MonitorOutput
       0298  _SysSetup
       02A1  _AssSetup
       02AA  _FavSetup
       02B3  _VerSetup
       02BC  _ExitSetup
       02C5  _InputSetup
       02CE  _DataRate
       02D7  _FrameRate
       02E0  _MixLevel
       02E9  _DialNorm
       02F2  _AssignSetup
       02FB  _VersionDis
       0304  _InputDis
       030D  _Information1Enabled
       030E  _Information2Enabled
       030F  _Information3Enabled
       0310  _Information4Enabled
       0311  _Information1
       031A  _Information2
       0323  _Information3
       032C  _Information4
       0335  _NoAudio
       033E  _NoLock
       0347  _ramp_volume_level
       0348  _pmode
       0349  _ramp_volume_counter
       034B  _mode_select
       034C  _led_shift
       034D  _source_encoder_pressed
       034E  _encoder_state1
       034F  _encoder_state2
       0350  _encoder_state2_large
       0351  _encoder_state2_fine
       0352  _counter
       0353  _LARGE_change
       0354  _FINE_change
       0355  _FINE_counter
       0356  _volume_setup_level
       0357  _volume_setup_hundreds
       0358  _volume_setup_tens
       0359  _volume_setup_ones
       035A  _volume_setup
       0363  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0363   00D9 =    217. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0363  _copyright_pgm
       0363  __bss_start
       0364  _originalbitstream_pgm
       0365  _roomtype_pgm
       0366  _rfmodulation_pgm
       0367  _surroundmix_pgm
       0368  _centermix_pgm
       0369  _dolbysurround_pgm
       036A  _dolbybitstream_pgm
       036B  _compression1
       036C  _dynamicrange1
       036D  _lorocenter1
       036E  _ltrtcenter1
       036F  _lorosurround1
       0370  _ltrtsurround1
       0371  _stereodownmix1
       0372  _dolbysurroundex1
       0373  _dolbyheadphone1
       0374  _adconverter1
       0375  _surround90phase1
       0376  _surround3dbattn1
       0377  _lfelowpass1
       0378  _bandwidthlowpass1
       0379  _dchighpass1
       037A  _copyright1
       037B  _originalbitstream1
       037C  _bitdepth1
       037D  _samplerate1
       037E  _roomtype1
       037F  _endgain1
       0380  _begingain1
       0381  _rfovermodulation1
       0382  _surroundmix1
       0383  _centermix1
       0384  _dolbysurround1
       0385  _dolbybitstream1
       0386  _compression
       0387  _dynamicrange
       0388  _lorocenter
       0389  _ltrtcenter
       038A  _lorosurround
       038B  _ltrtsurround
       038C  _stereodownmix
       038D  _dolbysurroundex
       038E  _dolbyheadphone
       038F  _adconverter
       0390  _surround90phase
       0391  _surround3dbattn
       0392  _lfelowpass
       0393  _bandwidthlowpass
       0394  _dchighpass
       0395  _copyright
       0396  _originalbitstream
       0397  _bitdepth
       0398  _samplerate
       0399  _roomtype
       039A  _endgain
       039B  _begingain
       039C  _rfovermodulation
       039D  _surroundmix
       039E  _centermix
       039F  _dolbysurround
       03A0  _dolbybitstream
       03A1  _commandR8
       03A2  _commandR7
       03A3  _commandR6
       03A4  _commandR5
       03A5  _commandR4
       03A6  _commandR3
       03A7  _commandR2
       03A8  _commandR1
       03A9  _commandL8
       03AA  _commandL7
       03AB  _commandL6
       03AC  _commandL5
       03AD  _commandL4
       03AE  _commandL3
       03AF  _commandL2
       03B0  _commandL1
       03B1  _command11
       03B2  _command10
       03B3  _command9
       03B4  _command8
       03B5  _command7
       03B6  _command6
       03B7  _command5
       03B8  _command4
       03B9  _no_com
       03BA  _leds
       03BB  _pushbuttons
       03BC  _setup_sequence
       03BD  _mode_select1
       03BE  _preset_counter
       03C0  _preset_hold
       03C1  _pb_counter
       03C2  _pb_release
       03C3  _rx_buffer
       03D7  _uart_rx_data0
       03D8  _uart_tx_data0
       03D9  _uart_rx_buffer0
       041A  _sdi_data_in
       041B  _uart_received1
       041C  _uart_tx_data1
       041D  _transmit_counter1
       041F  _com_counter1
       0421  _transmit_counter0
       0423  _com_counter0
       0425  _HD_SD
       0426  _communication_refresh
       0427  _command2
       0428  _command1
       0429  _communication_monitor_counter
       042B  _activity_counter
       042D  _refresh
       042E  _switch2_counter
       042F  _release2
       0430  _switch1_counter
       0431  _release1
       0432  _encoder_action2
       0433  _encoder_action1
       0434  _shaft_encoder2
       0435  _shaft_encoder1
       0436  _encoder2_data
       0437  _encoder1_data
       0438  _switch2
       043A  _switch1
       043C  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
v200w.o	[ v200w.c ]
common.o	[ common.c ]
control.o	[ control.c ]
AMS8-5.o	[ AMS8 ]
eeprom.o	[ eeprom.c ]
SIEMENS8.o	[ SIEMENS8.c ]
<library>	[ div8s.s, div8u.s, gpop5.s, gpush.s, gpushx.s, gpushy.s, gpusha.s, eepromr.s, eepromw.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x8c
data = 0x100
eeprom:0.4096
bootloader:0x1F800.0x20000

