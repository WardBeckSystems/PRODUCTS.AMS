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
                            text   06C0   90AC =  37036. bytes (rel,con,rom)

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
       04FF  _SHAFT_ENCODER1
       050A  _SWITCH_ENCODER2
       0512  _TRANSLATE_ENCODER2
       0575  _PROCESS_INFORMATION_INCREMENT
       06CD  _PROCESS_INFORMATION_DECREMENT
       0819  _LEFT_ENCODER_UPDATE
       0979  _RIGHT_ENCODER_UPDATE
       0B35  _PROCESS_AUDIO_SOURCE
       0C14  _PROCESS_MIX_SOURCES
       0C49  _ISOLATE_ONES_DIGIT
       0C5F  _ISOLATE_TENS_DIGIT
       0C70  _PROCESS_PRESET_SOURCES
       0E0F  _PROCESS_SETUP_SOURCES
       0EEE  _PROCESS_SYSTEM_SETUP_SOURCES
       0EF4  _PROCESS_EXTENDED_BITSTREAM_INFORMATION
       0FFB  _PROCESS_REFERENCE_SOURCE
       102F  _PROCESS_DOLBYDIGITAL_INFORMATION
       1052  _PROCESS_DOLBYE_INFORMATION
       1075  _PROCESS_DE_CONFIGURATION_INFORMATION
       137F  _PROCESS_DD_CONFIGURATION_INFORMATION
       1569  _PROCESS_BITDEPTH_INFORMATION
       1633  _PROCESS_DOLBYBITSTREAM_INFORMATION
       16FC  _PROCESS_DOLBYSURROUND_INFORMATION
       1759  _PROCESS_CENTERMIX_INFORMATION
       17B1  _PROCESS_SURROUNDMIX_INFORMATION
       1807  _PROCESS_LTRTDOLBYSURROUND_INFORMATION
       18B5  _PROCESS_LOROSURROUND_INFORMATION
       1963  _PROCESS_LTRTCENTER_INFORMATION
       1A11  _PROCESS_LOROCENTER_INFORMATION
       1ABF  _PROCESS_ROOMTYPE_INFORMATION
       1B1A  _PROCESS_COMPRESSION_INFORMATION
       1B6F  _PROCESS_DYNAMICRANGE_INFORMATION
       1BC4  _PROCESS_DOLBYSURROUNDEX_INFORMATION
       1C1A  _PROCESS_DOLBYHEADPHONE_INFORMATION
       1C70  _PROCESS_STEREODOWNMIX_INFORMATION
       1CC6  _PROCESS_RFMODULATION_INFORMATION
       1CF5  _PROCESS_SAMPLERATE_INFORMATION
       1D56  _PROCESS_BEGINGAIN_INFORMATION
       1D7F  _PROCESS_ENDGAIN_INFORMATION
       1DA8  _PROCESS_ORIGINALBITSTREAM_INFORMATION
       1DD3  _PROCESS_COPYRIGHT_INFORMATION
       1DFE  _PROCESS_DCHIGHPASS_INFORMATION
       1E2B  _PROCESS_LFELOWPASS_INFORMATION
       1E58  _PROCESS_SURROUND3DBATTN_INFORMATION
       1E85  _PROCESS_SURROUND90PHASE_INFORMATION
       1EB2  _PROCESS_BANDWIDTHLOWPASS_INFORMATION
       1EDF  _PROCESS_ADCONVERTER_INFORMATION
       1F08  _PROCESS_FRAMERATE_INFORMATION
       1FCA  _PROCESS_DATARATE_INFORMATION
       20BF  _PROCESS_DIALNORM_INFORMATION
       2272  _PROCESS_MIXLEVEL_INFORMATION
       23E9  _PROCESS_METADATA_INFORMATION
       24E0  _PROCESS_VOLUME_INFORMATION
       2760  _PROCESS_EXT_VOLUME_INFORMATION
       29DE  _PROCESS_DIALNORM_SETTINGS_INFORMATION
       29FF  _PROCESS_OUTPUT4_INFORMATION
       2A20  _PROCESS_MONITOR_MODE_INFORMATION
       2A40  _PROCESS_CALIBRATION_INFORMATION
       2CC4  _UPDATE_DISPLAY
       2E46  _ACTIVITY_MONITOR
       2F2B  _COMMUNICATION_MONITOR
       2FC7  _PROCESS_PUSHBUTTONS
       2FCE  _READ_SWITCHES
       2FD6  _TRANSLATE_SWITCHES
       2FF5  _DEBOUNCE_PUSHBUTTONS
       3009  _TRANSLATE_PUSHBUTTONS
       35B0  _SHIFT_OUT_LEDS
       35DF  _SAVE_INPUT_SOURCE_INFORMATION
       3627  _SAVE
       36A8  _SAVE_MODE_IN_EEPROM
       3716  _RECALL_MODE_FROM_EEPROM
       37B5  _RECALL
       37D5  _UART0_setup
       3845  _UART0_transmit_counter
       3ACE  _UART0_receive
       3AE2  _UART0_transmit
       3AEB  _UART0_RX_RESET
       3AF2  _UART0_receive_buffer
       3B1C  _UART0_translate
       3E1C  _UART0_com_check
       3E38  _UART1_transmit_counter
       3EA7  _UART1_receive
       3EC6  _UART1_transmit
       3ECD  _UART1_RX_RESET
       3EDC  _UART1_translate
       4026  _UART1_com_check
       403E  _DATA_initialization
       4092  _ANALOG_CHECK
       4096  _main
       41D2  _wait
       41DA  _INVERT_DATA
       41E6  _MIRROR
       4212  _wait_ms
       4226  _wait_us
       423B  _watchdog_init
       423F  _READ_ENCODER1
       4241  _DEBOUNCE_ENCODER1
       4258  _READ_SHAFT_ENCODER1
       425A  _TRANSLATE_SHAFT_ENCODER1
       427E  _PROCESS_SHAFT_ENCODER1
       4325  _READ_ENCODER2
       4327  _DEBOUNCE_ENCODER2
       433E  _SHAFT_ENCODER2
       4346  _READ_SHAFT_ENCODER2
       4348  _TRANSLATE_SHAFT_ENCODER2
       436C  _PROCESS_SHAFT_ENCODER2
       4417  _SAVE_SOURCE
       441D  _SOURCE_CHANGE
       445C  _PROCESS_VOLUME_SETUP_INFORMATION
       46E6  _RETURN_FROM_INPUT_SCREEN
       483C  _PROCESS_SOURCE_INCREMENT
       4966  _PROCESS_SOURCE_DECREMENT
       4A90  _SHIFT_OUT
       4AA3  _EEPROM_initialization
       4AA7  _SAVE_DATA
       4AB9  _READ_BOARD_ISSUE
       4ACE  _SIEMENS8_lcd_initialization
       4AF9  _SIEMENS8_lcd_display
       4B0D  _SIEMENS8_lcd_write_data
       4B16  _SIEMENS8_UDC_CREATOR
       4B2A  _SIEMENS8_ROW_CREATOR
       4B3E  mod8s
       4B42  div8s
       4B50  mod8u
       4B52  div8u
       4B53  xdiv8u
       4B68  pop_xgsetF0FC
       4B73  push_xgsetF0FC
       4B75  push_xgset30FC
       4B77  push_xgset00FC
       4B79  push_xgset003C
       4B7E  push_xgset300C
       4B83  pop_xgset300C
       4B88  push_xgsetF000
       4B8D  pop_xgsetF000
       4B92  push_xgset303C
       4B99  pop_xgset303C
       4BA0  _EEPROMread
       4BA7  _EEPROMwrite
       4BB6  __text_end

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
                             bss   036F   00D7 =    215. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       036F  _copyright_pgm
       036F  __bss_start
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
       0426  _sdi_data_in
       0427  _uart_received1
       0428  _uart_tx_data1
       0429  _transmit_counter1
       042B  _com_counter1
       042D  _transmit_counter0
       042F  _com_counter0
       0431  _HD_SD
       0432  _communication_refresh
       0433  _command2
       0434  _command1
       0435  _activity_counter
       0437  _refresh
       0438  _switch2_counter
       0439  _release2
       043A  _switch1_counter
       043B  _release1
       043C  _encoder_action2
       043D  _encoder_action1
       043E  _shaft_encoder2
       043F  _shaft_encoder1
       0440  _encoder2_data
       0441  _encoder1_data
       0442  _switch2
       0444  _switch1
       0446  __bss_end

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

