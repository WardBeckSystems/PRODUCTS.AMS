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
                           idata   0450   026F =    623. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0450  __idata_start
       06BF  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   06C0   8BBC =  35772. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0360  __start
       0360  __text_start
       0382  _exit
       0383  _initialization
       039C  _port_init
       03B8  _uart0_init
       03CF  _uart0_rx_isr
       0407  _UART0_disable
       0409  _UART0_enable
       040B  _uart1_init
       041C  _SWITCH_ENCODER1
       0424  _TRANSLATE_ENCODER1
       04FE  _SHAFT_ENCODER1
       0509  _SWITCH_ENCODER2
       0511  _TRANSLATE_ENCODER2
       0574  _PROCESS_INFORMATION_INCREMENT
       06CC  _PROCESS_INFORMATION_DECREMENT
       0818  _LEFT_ENCODER_UPDATE
       08A4  _RIGHT_ENCODER_UPDATE
       0A60  _PROCESS_AUDIO_SOURCE
       0B25  _PROCESS_MIX_SOURCES
       0B5A  _ISOLATE_ONES_DIGIT
       0B70  _ISOLATE_TENS_DIGIT
       0B81  _PROCESS_PRESET_SOURCES
       0D20  _PROCESS_SETUP_SOURCES
       0DFF  _PROCESS_SYSTEM_SETUP_SOURCES
       0E05  _PROCESS_EXTENDED_BITSTREAM_INFORMATION
       0F0C  _PROCESS_REFERENCE_SOURCE
       0F40  _PROCESS_DOLBYDIGITAL_INFORMATION
       0F63  _PROCESS_DOLBYE_INFORMATION
       0F86  _PROCESS_DE_CONFIGURATION_INFORMATION
       1290  _PROCESS_DD_CONFIGURATION_INFORMATION
       147A  _PROCESS_BITDEPTH_INFORMATION
       1544  _PROCESS_DOLBYBITSTREAM_INFORMATION
       160D  _PROCESS_DOLBYSURROUND_INFORMATION
       166A  _PROCESS_CENTERMIX_INFORMATION
       16C2  _PROCESS_SURROUNDMIX_INFORMATION
       1718  _PROCESS_LTRTDOLBYSURROUND_INFORMATION
       17C6  _PROCESS_LOROSURROUND_INFORMATION
       1874  _PROCESS_LTRTCENTER_INFORMATION
       1922  _PROCESS_LOROCENTER_INFORMATION
       19D0  _PROCESS_ROOMTYPE_INFORMATION
       1A2B  _PROCESS_COMPRESSION_INFORMATION
       1A80  _PROCESS_DYNAMICRANGE_INFORMATION
       1AD5  _PROCESS_DOLBYSURROUNDEX_INFORMATION
       1B2B  _PROCESS_DOLBYHEADPHONE_INFORMATION
       1B81  _PROCESS_STEREODOWNMIX_INFORMATION
       1BD7  _PROCESS_RFMODULATION_INFORMATION
       1C06  _PROCESS_SAMPLERATE_INFORMATION
       1C67  _PROCESS_BEGINGAIN_INFORMATION
       1C90  _PROCESS_ENDGAIN_INFORMATION
       1CB9  _PROCESS_ORIGINALBITSTREAM_INFORMATION
       1CE4  _PROCESS_COPYRIGHT_INFORMATION
       1D0F  _PROCESS_DCHIGHPASS_INFORMATION
       1D3C  _PROCESS_LFELOWPASS_INFORMATION
       1D69  _PROCESS_SURROUND3DBATTN_INFORMATION
       1D96  _PROCESS_SURROUND90PHASE_INFORMATION
       1DC3  _PROCESS_BANDWIDTHLOWPASS_INFORMATION
       1DF0  _PROCESS_ADCONVERTER_INFORMATION
       1E19  _PROCESS_FRAMERATE_INFORMATION
       1EDB  _PROCESS_DATARATE_INFORMATION
       1FD0  _PROCESS_DIALNORM_INFORMATION
       2183  _PROCESS_MIXLEVEL_INFORMATION
       22FA  _PROCESS_METADATA_INFORMATION
       263B  _PROCESS_VOLUME_INFORMATION
       28BB  _PROCESS_EXT_VOLUME_INFORMATION
       2B39  _PROCESS_DIALNORM_SETTINGS_INFORMATION
       2B5A  _PROCESS_OUTPUT4_INFORMATION
       2B7B  _PROCESS_MONITOR_MODE_INFORMATION
       2B9B  _PROCESS_CALIBRATION_INFORMATION
       2E1F  _UPDATE_DISPLAY
       2FA1  _ACTIVITY_MONITOR
       3085  _COMMUNICATION_MONITOR
       3121  _PROCESS_PUSHBUTTONS
       3128  _READ_SWITCHES
       3130  _TRANSLATE_SWITCHES
       314F  _DEBOUNCE_PUSHBUTTONS
       3163  _TRANSLATE_PUSHBUTTONS
       3390  _SHIFT_OUT_LEDS
       33BF  _SAVE_INPUT_SOURCE_INFORMATION
       3407  _SAVE
       3484  _SAVE_MODE_IN_EEPROM
       34EB  _RECALL_MODE_FROM_EEPROM
       3580  _RECALL
       35A0  _UART0_setup
       3610  _UART0_transmit_counter
       3886  _UART0_receive
       389A  _UART0_transmit
       38A3  _UART0_RX_RESET
       38AA  _UART0_receive_buffer
       38D4  _UART0_translate
       3BD4  _UART0_com_check
       3BF0  _UART1_transmit_counter
       3C5F  _UART1_receive
       3C7E  _UART1_transmit
       3C85  _UART1_RX_RESET
       3C94  _UART1_translate
       3DDE  _UART1_com_check
       3DF6  _DATA_initialization
       3E4A  _ANALOG_CHECK
       3E4E  _main
       3F5D  _wait
       3F65  _INVERT_DATA
       3F71  _MIRROR
       3F9D  _wait_ms
       3FB1  _wait_us
       3FC6  _watchdog_init
       3FCA  _READ_ENCODER1
       3FCC  _DEBOUNCE_ENCODER1
       3FE3  _READ_SHAFT_ENCODER1
       3FE5  _TRANSLATE_SHAFT_ENCODER1
       4009  _PROCESS_SHAFT_ENCODER1
       40B0  _READ_ENCODER2
       40B2  _DEBOUNCE_ENCODER2
       40C9  _SHAFT_ENCODER2
       40D1  _READ_SHAFT_ENCODER2
       40D3  _TRANSLATE_SHAFT_ENCODER2
       40F7  _PROCESS_SHAFT_ENCODER2
       41A2  _SAVE_SOURCE
       41A8  _SOURCE_CHANGE
       41E7  _PROCESS_VOLUME_SETUP_INFORMATION
       4471  _RETURN_FROM_INPUT_SCREEN
       45C7  _PROCESS_SOURCE_INCREMENT
       46F1  _PROCESS_SOURCE_DECREMENT
       481B  _SHIFT_OUT
       482E  _EEPROM_initialization
       4832  _SAVE_DATA
       4843  _READ_BOARD_ISSUE
       4856  _SIEMENS8_lcd_initialization
       4881  _SIEMENS8_lcd_display
       4895  _SIEMENS8_lcd_write_data
       489E  _SIEMENS8_UDC_CREATOR
       48B2  _SIEMENS8_ROW_CREATOR
       48C6  mod8s
       48CA  div8s
       48D8  mod8u
       48DA  div8u
       48DB  xdiv8u
       48F0  pop_xgsetF0FC
       48FB  push_xgsetF0FC
       48FD  push_xgset30FC
       48FF  push_xgset00FC
       4901  push_xgset003C
       4906  push_xgset300C
       490B  pop_xgset300C
       4910  push_xgsetF000
       4915  pop_xgsetF000
       491A  push_xgset303C
       4921  pop_xgset303C
       4928  _EEPROMread
       492F  _EEPROMwrite
       493E  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   026F =    623. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  _save_source_counter
       0100  __data_start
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
       013F  _communication_monitor_counter
       0141  _display_max
       0142  _display_min
       0143  _screen_display
       0144  _setup
       0145  _speaker
       0146  _mode
       0147  _setup_screen_mode
       0148  _output
       0149  _pb
       014A  _led_refresh
       014B  _input_refresh
       014C  _assigns_input_source
       014D  _aes75_input_source
       014E  _aes110_input_source
       014F  _sdi12_input_source
       0150  _sdi34_input_source
       0151  _audio_source_max
       0152  _audio_source_min
       0153  _assign_source
       0154  _assign_input
       0155  _analog_input_source
       0156  _analog_available
       0157  _dialnorm_settings
       0158  _format
       0159  _dialnorm
       015A  _configuration
       015B  _speaker_mute
       015C  _format1
       015D  _dialnorm1
       015E  _configuration1
       015F  _reference_lock
       0160  _mixlevel
       0161  _mixlevel1
       0162  _mixlevel_pgm
       0163  _mixlevel_max
       0164  _dialnorm_pgm
       0165  _dialnorm_max
       0166  _dialnorm_min
       0167  _mixlevel_min
       0168  _frame_rate
       0169  _frame_rate1
       016A  _data_rate
       016B  _data_rate1
       016C  _output4_settings
       016D  _save_source
       016E  _prologic
       016F  _prologic_hold
       0170  _command3
       0171  _voiceover
       0172  _voiceover_tally
       0173  _monitor_output
       0174  _dim_level
       0175  _dim_hundreds
       0176  _dim_tens
       0177  _dim_ones
       0178  _cal_level
       0179  _cal_hundreds
       017A  _cal_tens
       017B  _cal_ones
       017C  _mix_information_change
       017D  _gain_index
       017E  _user_change
       017F  _extended_bitstream_request
       0180  _extended_bitstream_request_rec
       0181  _extended_bitstream_request_data
       0182  _system_setup
       0183  _program_max
       0184  _setup_max
       0185  _setup_min
       0186  _aes75_enabled
       0187  _aes110_enabled
       0188  _analog_enabled
       0189  _sdi12_enabled
       018A  _sdi34_enabled
       018B  _inputs_enabled
       018C  _assignment1
       018D  _assignment2
       018E  _assignment3
       018F  _assignment4
       0190  _assign
       0191  _assign_max
       0192  _assign_min
       0193  _sdi_available
       0194  _input_hold
       0195  _op_line1
       019E  _op_line2
       01A7  _op_line3
       01B0  _line2
       01B9  _mute_temp
       01C2  _line4
       01CB  _information
       01D4  _loading
       01DD  _ref_input
       01E6  _presets
       01EF  _presetL
       01F8  _presetR
       0201  _line5
       020A  _ext_vol
       0213  _mix_mode
       021C  _gain
       0225  _save
       022E  _error
       0237  _no_com0
       0240  _output4_setup
       0249  _monitor_mode_setup
       0252  _speaker_setup
       025B  _output_setup
       0264  _mode_setup
       026D  _dim_setup
       0276  _cal_setup
       027F  _dialnorm_setup
       0288  _All
       0291  _multi_setup
       029A  _MonitorOutput
       02A3  _SysSetup
       02AC  _AssSetup
       02B5  _FavSetup
       02BE  _VerSetup
       02C7  _ExitSetup
       02D0  _InputSetup
       02D9  _DataRate
       02E2  _FrameRate
       02EB  _MixLevel
       02F4  _DialNorm
       02FD  _AssignSetup
       0306  _VersionDis
       030F  _InputDis
       0318  _Information1Enabled
       0319  _Information2Enabled
       031A  _Information3Enabled
       031B  _Information4Enabled
       031C  _Information1
       0325  _Information2
       032E  _Information3
       0337  _Information4
       0340  _NoAudio
       0349  _NoLock
       0352  _ramp_volume_level
       0353  _pmode
       0354  _ramp_volume_counter
       0356  _mode_select
       0357  _monitor_mode_output
       0358  _led_shift
       0359  _source_encoder_pressed
       035A  _encoder_state1
       035B  _encoder_state2
       035C  _encoder_state2_large
       035D  _encoder_state2_fine
       035E  _counter
       035F  _LARGE_change
       0360  _FINE_change
       0361  _FINE_counter
       0362  _volume_setup_level
       0363  _volume_setup_hundreds
       0364  _volume_setup_tens
       0365  _volume_setup_ones
       0366  _volume_setup
       036F  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   036F   00DA =    218. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       036F  __bss_start
       036F  _copyright_pgm
       0370  _originalbitstream_pgm
       0371  _roomtype_pgm
       0372  _rfmodulation_pgm
       0373  _surroundmix_pgm
       0374  _centermix_pgm
       0375  _dolbysurround_pgm
       0376  _dolbybitstream_pgm
       0377  _compression1
       0378  _dynamicrange1
       0379  _lorocenter1
       037A  _ltrtcenter1
       037B  _lorosurround1
       037C  _ltrtsurround1
       037D  _stereodownmix1
       037E  _dolbysurroundex1
       037F  _dolbyheadphone1
       0380  _adconverter1
       0381  _surround90phase1
       0382  _surround3dbattn1
       0383  _lfelowpass1
       0384  _bandwidthlowpass1
       0385  _dchighpass1
       0386  _copyright1
       0387  _originalbitstream1
       0388  _bitdepth1
       0389  _samplerate1
       038A  _roomtype1
       038B  _endgain1
       038C  _begingain1
       038D  _rfovermodulation1
       038E  _surroundmix1
       038F  _centermix1
       0390  _dolbysurround1
       0391  _dolbybitstream1
       0392  _compression
       0393  _dynamicrange
       0394  _lorocenter
       0395  _ltrtcenter
       0396  _lorosurround
       0397  _ltrtsurround
       0398  _stereodownmix
       0399  _dolbysurroundex
       039A  _dolbyheadphone
       039B  _adconverter
       039C  _surround90phase
       039D  _surround3dbattn
       039E  _lfelowpass
       039F  _bandwidthlowpass
       03A0  _dchighpass
       03A1  _copyright
       03A2  _originalbitstream
       03A3  _bitdepth
       03A4  _samplerate
       03A5  _roomtype
       03A6  _endgain
       03A7  _begingain
       03A8  _rfovermodulation
       03A9  _surroundmix
       03AA  _centermix
       03AB  _dolbysurround
       03AC  _dolbybitstream
       03AD  _commandR8
       03AE  _commandR7
       03AF  _commandR6
       03B0  _commandR5
       03B1  _commandR4
       03B2  _commandR3
       03B3  _commandR2
       03B4  _commandR1
       03B5  _commandL8
       03B6  _commandL7
       03B7  _commandL6
       03B8  _commandL5
       03B9  _commandL4
       03BA  _commandL3
       03BB  _commandL2
       03BC  _commandL1
       03BD  _command11
       03BE  _command10
       03BF  _command9
       03C0  _command8
       03C1  _command7
       03C2  _command6
       03C3  _command5
       03C4  _command4
       03C5  _no_com
       03C6  _leds
       03C7  _pushbuttons
       03C8  _setup_sequence
       03C9  _mode_select1
       03CA  _preset_counter
       03CC  _preset_hold
       03CD  _pb_counter
       03CE  _pb_release
       03CF  _rx_buffer
       03E3  _uart_rx_data0
       03E4  _uart_tx_data0
       03E5  _uart_rx_buffer0
       0426  _multi_tx
       0427  _pinput_source
       0428  _input_source
       0429  _sdi_data_in
       042A  _uart_received1
       042B  _uart_tx_data1
       042C  _transmit_counter1
       042E  _com_counter1
       0430  _transmit_counter0
       0432  _com_counter0
       0434  _HD_SD
       0435  _communication_refresh
       0436  _command2
       0437  _command1
       0438  _activity_counter
       043A  _refresh
       043B  _switch2_counter
       043C  _release2
       043D  _switch1_counter
       043E  _release1
       043F  _encoder_action2
       0440  _encoder_action1
       0441  _shaft_encoder2
       0442  _shaft_encoder1
       0443  _encoder2_data
       0444  _encoder1_data
       0445  _switch2
       0447  _switch1
       0449  __bss_end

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

