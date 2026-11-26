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
                           idata   0450   025F =    607. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0450  __idata_start
       06AF  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   06B0   85BA =  34234. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0358  __text_start
       0358  __start
       037A  _exit
       037B  _initialization
       0394  _port_init
       03B0  _uart0_init
       03C7  _uart0_rx_isr
       03FF  _UART0_disable
       0401  _UART0_enable
       0403  _uart1_init
       0414  _SWITCH_ENCODER1
       041C  _TRANSLATE_ENCODER1
       04F7  _SHAFT_ENCODER1
       0502  _SWITCH_ENCODER2
       050A  _TRANSLATE_ENCODER2
       056D  _PROCESS_INFORMATION_INCREMENT
       06C5  _PROCESS_INFORMATION_DECREMENT
       0811  _LEFT_ENCODER_UPDATE
       08C3  _RIGHT_ENCODER_UPDATE
       0A6B  _PROCESS_AUDIO_SOURCE
       0B4A  _PROCESS_MIX_SOURCES
       0B7F  _ISOLATE_ONES_DIGIT
       0B95  _ISOLATE_TENS_DIGIT
       0BA6  _PROCESS_PRESET_SOURCES
       0D45  _PROCESS_SETUP_SOURCES
       0E1C  _PROCESS_SYSTEM_SETUP_SOURCES
       0E22  _PROCESS_EXTENDED_BITSTREAM_INFORMATION
       0F29  _PROCESS_REFERENCE_SOURCE
       0F5D  _PROCESS_DOLBYDIGITAL_INFORMATION
       0F80  _PROCESS_DOLBYE_INFORMATION
       0FA3  _PROCESS_DE_CONFIGURATION_INFORMATION
       12AD  _PROCESS_DD_CONFIGURATION_INFORMATION
       1497  _PROCESS_BITDEPTH_INFORMATION
       1561  _PROCESS_DOLBYBITSTREAM_INFORMATION
       162A  _PROCESS_DOLBYSURROUND_INFORMATION
       1687  _PROCESS_CENTERMIX_INFORMATION
       16DF  _PROCESS_SURROUNDMIX_INFORMATION
       1735  _PROCESS_LTRTDOLBYSURROUND_INFORMATION
       17E3  _PROCESS_LOROSURROUND_INFORMATION
       1891  _PROCESS_LTRTCENTER_INFORMATION
       193F  _PROCESS_LOROCENTER_INFORMATION
       19ED  _PROCESS_ROOMTYPE_INFORMATION
       1A48  _PROCESS_COMPRESSION_INFORMATION
       1A9D  _PROCESS_DYNAMICRANGE_INFORMATION
       1AF2  _PROCESS_DOLBYSURROUNDEX_INFORMATION
       1B48  _PROCESS_DOLBYHEADPHONE_INFORMATION
       1B9E  _PROCESS_STEREODOWNMIX_INFORMATION
       1BF4  _PROCESS_RFMODULATION_INFORMATION
       1C23  _PROCESS_SAMPLERATE_INFORMATION
       1C84  _PROCESS_BEGINGAIN_INFORMATION
       1CAD  _PROCESS_ENDGAIN_INFORMATION
       1CD6  _PROCESS_ORIGINALBITSTREAM_INFORMATION
       1D01  _PROCESS_COPYRIGHT_INFORMATION
       1D2C  _PROCESS_DCHIGHPASS_INFORMATION
       1D59  _PROCESS_LFELOWPASS_INFORMATION
       1D86  _PROCESS_SURROUND3DBATTN_INFORMATION
       1DB3  _PROCESS_SURROUND90PHASE_INFORMATION
       1DE0  _PROCESS_BANDWIDTHLOWPASS_INFORMATION
       1E0D  _PROCESS_ADCONVERTER_INFORMATION
       1E36  _PROCESS_FRAMERATE_INFORMATION
       1EF8  _PROCESS_DATARATE_INFORMATION
       1FED  _PROCESS_DIALNORM_INFORMATION
       21A0  _PROCESS_MIXLEVEL_INFORMATION
       2317  _PROCESS_METADATA_INFORMATION
       23C6  _PROCESS_VOLUME_INFORMATION
       2646  _PROCESS_EXT_VOLUME_INFORMATION
       28C4  _PROCESS_DIALNORM_SETTINGS_INFORMATION
       28E5  _PROCESS_OUTPUT4_INFORMATION
       2906  _PROCESS_CALIBRATION_INFORMATION
       2B8A  _UPDATE_DISPLAY
       2D00  _ACTIVITY_MONITOR
       2D9F  _COMMUNICATION_MONITOR
       2E1E  _PROCESS_PUSHBUTTONS
       2E25  _READ_SWITCHES
       2E2D  _TRANSLATE_SWITCHES
       2E4C  _DEBOUNCE_PUSHBUTTONS
       2E60  _TRANSLATE_PUSHBUTTONS
       30E0  _SHIFT_OUT_LEDS
       310F  _SAVE_INPUT_SOURCE_INFORMATION
       3157  _SAVE
       31D4  _SAVE_MODE_IN_EEPROM
       321E  _RECALL_MODE_FROM_EEPROM
       3280  _RECALL
       32A0  _UART0_setup
       3310  _UART0_transmit_counter
       357E  _UART0_receive
       3592  _UART0_transmit
       359B  _UART0_RX_RESET
       35A2  _UART0_receive_buffer
       35CC  _UART0_translate
       38CC  _UART0_com_check
       38E8  _UART1_transmit_counter
       394B  _UART1_receive
       396A  _UART1_transmit
       3971  _UART1_RX_RESET
       3980  _UART1_translate
       3ACA  _UART1_com_check
       3AE2  _DATA_initialization
       3B83  _DATA_re_initialization
       3BBE  _ANALOG_CHECK
       3BC2  _main
       3C6A  _wait
       3C72  _INVERT_DATA
       3C7E  _MIRROR
       3CAA  _wait_ms
       3CBE  _wait_us
       3CD3  _watchdog_init
       3CD7  _READ_ENCODER1
       3CD9  _DEBOUNCE_ENCODER1
       3CF0  _READ_SHAFT_ENCODER1
       3CF2  _TRANSLATE_SHAFT_ENCODER1
       3D16  _PROCESS_SHAFT_ENCODER1
       3DBD  _READ_ENCODER2
       3DBF  _DEBOUNCE_ENCODER2
       3DD6  _SHAFT_ENCODER2
       3DDE  _READ_SHAFT_ENCODER2
       3DE0  _TRANSLATE_SHAFT_ENCODER2
       3E04  _PROCESS_SHAFT_ENCODER2
       3EAF  _SAVE_SOURCE
       3EC2  _SOURCE_CHANGE
       3EDE  _PROCESS_VOLUME_SETUP_INFORMATION
       4168  _RETURN_FROM_INPUT_SCREEN
       42BE  _PROCESS_SOURCE_INCREMENT
       43E8  _PROCESS_SOURCE_DECREMENT
       4512  _SHIFT_OUT
       4525  _EEPROM_initialization
       4529  _SAVE_DATA
       453A  _READ_BOARD_ISSUE
       454D  _SIEMENS8_lcd_initialization
       4578  _SIEMENS8_lcd_display
       458C  _SIEMENS8_lcd_write_data
       4595  _SIEMENS8_UDC_CREATOR
       45A9  _SIEMENS8_ROW_CREATOR
       45BD  mod8s
       45C1  div8s
       45CF  mod8u
       45D1  div8u
       45D2  xdiv8u
       45E7  pop_xgsetF0FC
       45F2  push_xgsetF0FC
       45F4  push_xgset30FC
       45F6  push_xgset00FC
       45F8  push_xgset003C
       45FD  push_xgset300C
       4602  pop_xgset300C
       4607  push_xgsetF000
       460C  pop_xgsetF000
       4611  push_xgset303C
       4618  pop_xgset303C
       461F  _EEPROMread
       4626  _EEPROMwrite
       4635  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   025F =    607. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  __data_start
       0100  _data_available1
       0101  _uart_byte1
       0102  _sdi_carrier_lock
       0103  _sdi_audio_lock
       0104  _sdi_check
       0105  _sdi_check_counter
       0106  _sdi_data_out1
       0107  _sdi_data_out2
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
       011A  _mute
       011B  _analog
       011C  _preset
       011D  _preset_tally
       011E  _preset_left_or_right
       011F  _preset_index
       0120  _preset_selector
       0121  _reference
       0122  _screen
       0123  _display
       0124  _source
       0125  _s_input_number
       0126  _input
       0127  _input_number
       0128  _psource
       0129  _level
       012A  _audio
       012B  _volume
       012C  _mute_level
       012D  _volume_hundreds
       012E  _volume_tens
       012F  _volume_ones
       0130  _volume_hundreds1
       0131  _volume_tens1
       0132  _volume_ones1
       0133  _multi
       0134  _ext_volume
       0135  _ext_volume_hundreds
       0136  _ext_volume_tens
       0137  _ext_volume_ones
       0138  _ext_volume_hundreds1
       0139  _ext_volume_tens1
       013A  _ext_volume_ones1
       013B  _communication_mode
       013C  _display_max
       013D  _display_min
       013E  _screen_display
       013F  _setup
       0140  _speaker
       0141  _mode
       0142  _setup_screen_mode
       0143  _output
       0144  _pb
       0145  _led_refresh
       0146  _input_refresh
       0147  _assigns_input_source
       0148  _aes75_input_source
       0149  _aes110_input_source
       014A  _sdi12_input_source
       014B  _sdi34_input_source
       014C  _audio_source_max
       014D  _audio_source_min
       014E  _assign_source
       014F  _assign_input
       0150  _analog_input_source
       0151  _analog_available
       0152  _dialnorm_settings
       0153  _format
       0154  _dialnorm
       0155  _configuration
       0156  _speaker_mute
       0157  _format1
       0158  _dialnorm1
       0159  _configuration1
       015A  _reference_lock
       015B  _mixlevel
       015C  _mixlevel1
       015D  _mixlevel_pgm
       015E  _mixlevel_max
       015F  _dialnorm_pgm
       0160  _dialnorm_max
       0161  _dialnorm_min
       0162  _mixlevel_min
       0163  _frame_rate
       0164  _frame_rate1
       0165  _data_rate
       0166  _data_rate1
       0167  _output4_settings
       0168  _prologic
       0169  _prologic_hold
       016A  _command3
       016B  _voiceover
       016C  _voiceover_tally
       016D  _monitor_output
       016E  _dim_level
       016F  _dim_hundreds
       0170  _dim_tens
       0171  _dim_ones
       0172  _cal_level
       0173  _cal_hundreds
       0174  _cal_tens
       0175  _cal_ones
       0176  _mix_information_change
       0177  _gain_index
       0178  _user_change
       0179  _extended_bitstream_request
       017A  _extended_bitstream_request_rec
       017B  _extended_bitstream_request_data
       017C  _system_setup
       017D  _program_max
       017E  _setup_max
       017F  _setup_min
       0180  _aes75_enabled
       0181  _aes110_enabled
       0182  _analog_enabled
       0183  _sdi12_enabled
       0184  _sdi34_enabled
       0185  _inputs_enabled
       0186  _assignment1
       0187  _assignment2
       0188  _assignment3
       0189  _assignment4
       018A  _assign
       018B  _assign_max
       018C  _assign_min
       018D  _sdi_available
       018E  _input_hold
       018F  _op_line1
       0198  _op_line2
       01A1  _op_line3
       01AA  _line2
       01B3  _mute_temp
       01BC  _line4
       01C5  _information
       01CE  _loading
       01D7  _ref_input
       01E0  _presets
       01E9  _presetL
       01F2  _presetR
       01FB  _line5
       0204  _ext_vol
       020D  _mix_mode
       0216  _gain
       021F  _save
       0228  _error
       0231  _no_com0
       023A  _output4_setup
       0243  _speaker_setup
       024C  _output_setup
       0255  _mode_setup
       025E  _dim_setup
       0267  _cal_setup
       0270  _dialnorm_setup
       0279  _All
       0282  _multi_setup
       028B  _MonitorOutput
       0294  _SysSetup
       029D  _AssSetup
       02A6  _FavSetup
       02AF  _VerSetup
       02B8  _ExitSetup
       02C1  _InputSetup
       02CA  _DataRate
       02D3  _FrameRate
       02DC  _MixLevel
       02E5  _DialNorm
       02EE  _AssignSetup
       02F7  _VersionDis
       0300  _InputDis
       0309  _Information1Enabled
       030A  _Information2Enabled
       030B  _Information3Enabled
       030C  _Information4Enabled
       030D  _Information1
       0316  _Information2
       031F  _Information3
       0328  _Information4
       0331  _NoAudio
       033A  _NoLock
       0343  _ramp_volume_level
       0344  _pmode
       0345  _ramp_volume_counter
       0347  _mode_select
       0348  _led_shift
       0349  _source_encoder_pressed
       034A  _encoder_state1
       034B  _encoder_state2
       034C  _encoder_state2_large
       034D  _encoder_state2_fine
       034E  _counter
       034F  _LARGE_change
       0350  _FINE_change
       0351  _FINE_counter
       0352  _volume_setup_level
       0353  _volume_setup_hundreds
       0354  _volume_setup_tens
       0355  _volume_setup_ones
       0356  _volume_setup
       035F  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   035F   00D8 =    216. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       035F  __bss_start
       035F  _copyright_pgm
       0360  _originalbitstream_pgm
       0361  _roomtype_pgm
       0362  _rfmodulation_pgm
       0363  _surroundmix_pgm
       0364  _centermix_pgm
       0365  _dolbysurround_pgm
       0366  _dolbybitstream_pgm
       0367  _compression1
       0368  _dynamicrange1
       0369  _lorocenter1
       036A  _ltrtcenter1
       036B  _lorosurround1
       036C  _ltrtsurround1
       036D  _stereodownmix1
       036E  _dolbysurroundex1
       036F  _dolbyheadphone1
       0370  _adconverter1
       0371  _surround90phase1
       0372  _surround3dbattn1
       0373  _lfelowpass1
       0374  _bandwidthlowpass1
       0375  _dchighpass1
       0376  _copyright1
       0377  _originalbitstream1
       0378  _bitdepth1
       0379  _samplerate1
       037A  _roomtype1
       037B  _endgain1
       037C  _begingain1
       037D  _rfovermodulation1
       037E  _surroundmix1
       037F  _centermix1
       0380  _dolbysurround1
       0381  _dolbybitstream1
       0382  _compression
       0383  _dynamicrange
       0384  _lorocenter
       0385  _ltrtcenter
       0386  _lorosurround
       0387  _ltrtsurround
       0388  _stereodownmix
       0389  _dolbysurroundex
       038A  _dolbyheadphone
       038B  _adconverter
       038C  _surround90phase
       038D  _surround3dbattn
       038E  _lfelowpass
       038F  _bandwidthlowpass
       0390  _dchighpass
       0391  _copyright
       0392  _originalbitstream
       0393  _bitdepth
       0394  _samplerate
       0395  _roomtype
       0396  _endgain
       0397  _begingain
       0398  _rfovermodulation
       0399  _surroundmix
       039A  _centermix
       039B  _dolbysurround
       039C  _dolbybitstream
       039D  _commandR8
       039E  _commandR7
       039F  _commandR6
       03A0  _commandR5
       03A1  _commandR4
       03A2  _commandR3
       03A3  _commandR2
       03A4  _commandR1
       03A5  _commandL8
       03A6  _commandL7
       03A7  _commandL6
       03A8  _commandL5
       03A9  _commandL4
       03AA  _commandL3
       03AB  _commandL2
       03AC  _commandL1
       03AD  _command11
       03AE  _command10
       03AF  _command9
       03B0  _command8
       03B1  _command7
       03B2  _command6
       03B3  _command5
       03B4  _command4
       03B5  _no_com
       03B6  _leds
       03B7  _pushbuttons
       03B8  _setup_sequence
       03B9  _mode_select1
       03BA  _preset_counter
       03BC  _pb_counter
       03BD  _pb_release
       03BE  _rx_buffer
       03D2  _uart_rx_data0
       03D3  _uart_tx_data0
       03D4  _uart_rx_buffer0
       0415  _sdi_data_in
       0416  _uart_received1
       0417  _uart_tx_data1
       0418  _transmit_counter1
       041A  _com_counter1
       041C  _transmit_counter0
       041E  _com_counter0
       0420  _HD_SD
       0421  _communication_refresh
       0422  _command2
       0423  _command1
       0424  _communication_monitor_counter
       0426  _activity_counter
       0428  _refresh
       0429  _switch2_counter
       042A  _release2
       042B  _switch1_counter
       042C  _release1
       042D  _encoder_action2
       042E  _encoder_action1
       042F  _shaft_encoder2
       0430  _shaft_encoder1
       0431  _encoder2_data
       0432  _encoder1_data
       0433  _switch2
       0435  _switch1
       0437  __bss_end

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

