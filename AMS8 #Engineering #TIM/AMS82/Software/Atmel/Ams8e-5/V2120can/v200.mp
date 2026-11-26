NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                        func_lit   0094   0400 =   1024. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0094  __func_lit_start
       0494  __func_lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0494   0261 =    609. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0494  __idata_start
       06F5  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   06F6   155B4 =  87476. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       037B  __text_start
       037B  __start
       039D  _exit
       039E  _initialization
       03BE  _uart0_rx_isr
       03F6  _TRANSLATE_ENCODER1
       063D  _TRANSLATE_ENCODER2
       06C0  _PROCESS_INFORMATION_INCREMENT
       081D  _PROCESS_INFORMATION_DECREMENT
       0971  _LEFT_ENCODER_UPDATE
       0B72  _RIGHT_ENCODER_UPDATE
       0F71  _PROCESS_AUDIO_SOURCE
       1189  _PROCESS_MIX_SOURCES
       11F6  _PROCESS_GAIN_SOURCESA
       12B9  _PROCESS_GAIN_SOURCESB
       137C  _PROCESS_GAIN_SOURCESC
       143F  _PROCESS_GAIN_SOURCESD
       1502  _PROCESS_GAIN_SOURCESA_R
       15C5  _PROCESS_GAIN_SOURCESB_R
       1688  _PROCESS_GAIN_SOURCESC_R
       174B  _PROCESS_GAIN_SOURCESD_R
       180E  _ISOLATE_ONES_DIGIT
       1824  _ISOLATE_TENS_DIGIT
       1835  _PROCESS_MIX_GAIN_VALUES
       196C  _PROCESS_MIX_GAIN_VALUES_R
       1AA3  _PROCESS_PRESET_SOURCES
       1FBD  _PROCESS_SETUP_SOURCES
       2096  _PROCESS_INPUT_SETUP_SOURCES
       21AB  _PROCESS_SYSTEM_SETUP_SOURCES
       21B8  _PROCESS_INPUT_SOURCES
       229A  _PROCESS_ASSIGNS_OUTPUT
       2AC3  _PROCESS_ASSIGNMENT_SOURCES
       3026  _PROCESS_REFERENCE_SOURCE
       305A  _PROCESS_EXTENDED_BITSTREAM_INFORMATION
       3161  _PROCESS_DOLBYDIGITAL_INFORMATION
       3184  _PROCESS_DOLBYE_INFORMATION
       31A7  _PROCESS_DE_CONFIGURATION_INFORMATION
       34B1  _PROCESS_DD_CONFIGURATION_INFORMATION
       369B  _PROCESS_BITDEPTH_INFORMATION
       3765  _PROCESS_DOLBYBITSTREAM_INFORMATION
       382E  _PROCESS_DOLBYSURROUND_INFORMATION
       388B  _PROCESS_CENTERMIX_INFORMATION
       38E3  _PROCESS_SURROUNDMIX_INFORMATION
       3939  _PROCESS_LTRTDOLBYSURROUND_INFORMATION
       39E7  _PROCESS_LOROSURROUND_INFORMATION
       3A95  _PROCESS_LTRTCENTER_INFORMATION
       3B43  _PROCESS_LOROCENTER_INFORMATION
       3BF1  _PROCESS_ROOMTYPE_INFORMATION
       3C4C  _PROCESS_COMPRESSION_INFORMATION
       3CA1  _PROCESS_DYNAMICRANGE_INFORMATION
       3CF6  _PROCESS_DOLBYSURROUNDEX_INFORMATION
       3D4C  _PROCESS_DOLBYHEADPHONE_INFORMATION
       3DA2  _PROCESS_STEREODOWNMIX_INFORMATION
       3DF8  _PROCESS_RFMODULATION_INFORMATION
       3E27  _PROCESS_SAMPLERATE_INFORMATION
       3E88  _PROCESS_BEGINGAIN_INFORMATION
       3EB1  _PROCESS_ENDGAIN_INFORMATION
       3EDA  _PROCESS_ORIGINALBITSTREAM_INFORMATION
       3F05  _PROCESS_COPYRIGHT_INFORMATION
       3F30  _PROCESS_DCHIGHPASS_INFORMATION
       3F5D  _PROCESS_LFELOWPASS_INFORMATION
       3F8A  _PROCESS_SURROUND3DBATTN_INFORMATION
       3FB7  _PROCESS_SURROUND90PHASE_INFORMATION
       3FE4  _PROCESS_BANDWIDTHLOWPASS_INFORMATION
       4011  _PROCESS_ADCONVERTER_INFORMATION
       403A  _PROCESS_FRAMERATE_INFORMATION
       40FC  _PROCESS_DATARATE_INFORMATION
       41F1  _PROCESS_DIALNORM_INFORMATION
       43A4  _PROCESS_MIXLEVEL_INFORMATION
       451B  _PROCESS_METADATA_INFORMATION
       4603  _PROCESS_VOLUME_INFORMATION
       4883  _PROCESS_EXT_VOLUME_INFORMATION
       4B01  _PROCESS_VOICEOVER_SOURCES
       4B11  _UPDATE_DISPLAY
       4F77  _ACTIVITY_MONITOR
       5010  _COMMUNICATION_MONITOR
       508F  _PROCESS_PUSHBUTTONS
       5096  _READ_SWITCHES
       509E  _TRANSLATE_SWITCHES
       527F  _DEBOUNCE_PUSHBUTTONS
       5293  _TRANSLATE_PUSHBUTTONS
       6307  _STORE_MIX_CHANNELS_VALUESA_L
       637A  _STORE_MIX_CHANNELS_VALUESB_L
       63ED  _STORE_MIX_CHANNELS_VALUESC_L
       6460  _STORE_MIX_CHANNELS_VALUESD_L
       64D3  _STORE_MIX_CHANNELS_VALUESA_R
       6546  _STORE_MIX_CHANNELS_VALUESB_R
       65B9  _STORE_MIX_CHANNELS_VALUESC_R
       662C  _STORE_MIX_CHANNELS_VALUESD_R
       669F  _OUTPUT_LEDS
       66A1  _REFRESH_MIX_OUTPUT_LEDSA_L
       671E  _REFRESH_MIX_OUTPUT_LEDSB_L
       679B  _REFRESH_MIX_OUTPUT_LEDSC_L
       6818  _REFRESH_MIX_OUTPUT_LEDSD_L
       6895  _REFRESH_MIX_OUTPUT_LEDSA_R
       6912  _REFRESH_MIX_OUTPUT_LEDSB_R
       698F  _REFRESH_MIX_OUTPUT_LEDSC_R
       6A0C  _REFRESH_MIX_OUTPUT_LEDSD_R
       6A89  _SAVE_INPUT_SOURCE_INFORMATION
       6ADE  _SAVE_MIX_IN_EEPROM
       6B5E  _SAVE
       6BDB  _RECALL_MIX_FROM_EEPROM
       6D34  _SAVE_MODE_IN_EEPROM
       6D7A  _SAVE_ASSIGN_IN_EEPROM
       6D9E  _RECALL_ASSIGN_FROM_EEPROM
       6DCA  _RECALL_MODE_FROM_EEPROM
       6E24  _RECALL
       6E44  _UART0_setup
       6EA8  _UART0_transmit_counter
       73B5  _UART0_receive
       73CE  _UART0_transmit
       73DA  _UART0_RX_RESET
       73E9  _UART0_receive_buffer
       7413  _UART0_translate
       77C7  _UART0_com_check
       77E3  _UART1_transmit_counter
       7846  _UART1_receive
       7865  _UART1_transmit
       786C  _UART1_RX_RESET
       787B  _UART1_translate
       7B15  _UART1_com_check
       7B2D  _DATA_initialization
       7F4E  _DATA_re_initialization
       80B1  _RE_INITIALIZATION_MODE4
       80D5  _ANALOG_CHECK
       80E0  _main
       813D  _wait_ms
       8151  _wait_us
       8166  _watchdog_init
       816B  _EEPROM_initialization
       816F  _SAVE_DATA
       8180  _SWITCH_ENCODER1
       8187  _SHAFT_ENCODER1
       818F  _READ_ENCODER1
       8191  _DEBOUNCE_ENCODER1
       81A8  _READ_SHAFT_ENCODER1
       81AA  _TRANSLATE_SHAFT_ENCODER1
       81CE  _PROCESS_SHAFT_ENCODER1
       8275  _SWITCH_ENCODER2
       827C  _READ_ENCODER2
       827E  _DEBOUNCE_ENCODER2
       8295  _SHAFT_ENCODER2
       829D  _READ_SHAFT_ENCODER2
       829F  _TRANSLATE_SHAFT_ENCODER2
       82C3  _PROCESS_SHAFT_ENCODER2
       836E  _PROCESS_VOLUME_SETUP_INFORMATION
       85F2  _SOURCE_CHANGE
       860E  _SAVE_SOURCE
       8621  _INVERT_DATA
       862D  _RETURN_FROM_INPUT_SCREEN
       8783  _PROCESS_SOURCE_INCREMENT
       8904  _PROCESS_SOURCE_DECREMENT
       8A85  _MODE5_SOURCE_INCREMENT
       8E31  _MODE5_SOURCE_DECREMENT
       91DD  _MODE5_TRANSLATE_PUSHBUTTONS
       A284  _MODE5_PRESET_SOURCES
       A697  _MODE5_INPUT_SOURCES
       A800  _MODE5_AUDIO_SOURCE
       AA2A  _SAVE_MODE5_SOURCE
       AA3D  _MODE5_SOURCE_CHANGE
       AA59  _SIEMENS8_lcd_initialization
       AA75  _SIEMENS8_lcd_display1
       AA89  _SIEMENS8_lcd_display2
       AA9D  _SIEMENS8_lcd_display3
       AAB1  _SIEMENS8_lcd_write_data
       AAB9  _port_init
       AAD1  _uart0_init
       AAE4  _UART0_disable
       AAEA  _UART0_enable
       AAF0  _uart1_init
       AB01  _PROCESS_DIALNORM_SETTINGS_INFORMATION
       AB22  _PROCESS_OUTPUT4_INFORMATION
       AB43  _PROCESS_CALIBRATION_INFORMATION
       ADC7  mod8s
       ADCB  div8s
       ADD9  mod8u
       ADDB  div8u
       ADDC  xdiv8u
       ADF1  pop_xgsetF0FC
       ADFC  push_xgsetF0FC
       ADFE  push_xgset30FC
       AE00  push_xgset00FC
       AE02  push_xgset003C
       AE07  push_xgset300C
       AE0C  pop_xgset300C
       AE11  push_xgsetF00C
       AE18  pop_xgsetF00C
       AE1F  push_xgset303C
       AE26  pop_xgset303C
       AE2D  push_xgsetF03C
       AE36  pop_xgsetF03C
       AE3F  _EEPROMread_extIO
       AE46  _EEPROMwrite_extIO
       AE55  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0261 =    609. bytes (rel,con,ram)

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
       010E  _uart_received0
       010F  _rx_index_temp0
       0110  _rx_index0
       0111  _uart_sort_data0
       0112  _uart_new_data_sorted0
       0113  _uart_received_POUND0
       0114  _uart_received_DOLLAR0
       0115  _translate_index0
       0116  _POUND_index
       0117  _DOLLAR_index
       0118  _mute
       0119  _analog
       011A  _preset
       011B  _preset_tally
       011C  _preset_left_or_right
       011D  _preset_index
       011E  _preset_selector
       011F  _reference
       0120  _screen
       0121  _source
       0122  _input
       0123  _s_input_number
       0124  _input_number
       0125  _psource
       0126  _level
       0127  _audio
       0128  _volume
       0129  _volume_hundreds
       012A  _volume_tens
       012B  _volume_ones
       012C  _volume_hundreds1
       012D  _volume_tens1
       012E  _volume_ones1
       012F  _communication_mode
       0130  _ext_volume
       0131  _ext_volume_hundreds
       0132  _ext_volume_tens
       0133  _ext_volume_ones
       0134  _ext_volume_hundreds1
       0135  _ext_volume_tens1
       0136  _ext_volume_ones1
       0137  _display_max
       0138  _display_min
       0139  _display
       013A  _screen_display
       013B  _no_lock
       013C  _setup
       013D  _speaker
       013E  _mode
       013F  _setup_screen_mode
       0140  _output
       0141  _pb
       0142  _led_refresh
       0143  _input_refresh
       0144  _assigns_input_source
       0145  _aes75_input_source
       0146  _aes110_input_source
       0147  _sdi12_input_source
       0148  _sdi34_input_source
       0149  _mode5_input_source
       014A  _audio_source_max
       014B  _audio_source_min
       014C  _assign_source
       014D  _assign_input
       014E  _analog_input_source
       014F  _analog_available
       0150  _format
       0151  _dialnorm
       0152  _configuration
       0153  _speaker_mute
       0154  _format1
       0155  _dialnorm1
       0156  _configuration1
       0157  _reference_lock
       0158  _mixlevel
       0159  _mixlevel1
       015A  _mixlevel_pgm
       015B  _mixlevel_max
       015C  _dialnorm_pgm
       015D  _dialnorm_max
       015E  _dialnorm_min
       015F  _mixlevel_min
       0160  _frame_rate
       0161  _frame_rate1
       0162  _data_rate
       0163  _data_rate1
       0164  _prologic
       0165  _prologic_hold
       0166  _command3
       0167  _voiceover
       0168  _voiceover_tally
       0169  _monitor_output
       016A  _dim_level
       016B  _dim_hundreds
       016C  _dim_tens
       016D  _dim_ones
       016E  _mix_information_change
       016F  _gain_index
       0170  _user_change
       0171  _extended_bitstream_request
       0172  _extended_bitstream_request_rec
       0173  _extended_bitstream_request_data
       0174  _system_setup
       0175  _setup_max
       0176  _setup_min
       0177  _firmware_setup
       0178  _firmware_min
       0179  _firmware_max
       017A  _input_setup
       017B  _input_max
       017C  _input_min
       017D  _aes75_enabled
       017E  _aes110_enabled
       017F  _analog_enabled
       0180  _sdi12_enabled
       0181  _sdi34_enabled
       0182  _inputs_enabled
       0183  _assignment1
       0184  _assignment2
       0185  _assignment3
       0186  _assignment4
       0187  _assign
       0188  _assign_max
       0189  _assign_min
       018A  _sdi_available
       018B  _HD_SD
       018C  _op_line1
       0195  _op_line2
       019E  _op_line3
       01A7  _line2
       01B0  _mute_temp
       01B9  _line4
       01C2  _information
       01CB  _information2
       01D4  _ref_input
       01DD  _presets
       01E6  _presetL
       01EF  _presetR
       01F8  _line5
       0201  _ext_vol
       020A  _mix_mode
       0213  _gain
       021C  _save
       0225  _no_com0
       022E  _speaker_setup
       0237  _output_setup
       0240  _mode_setup
       0249  _dim_setup
       0252  _All
       025B  _VoiceOver
       0264  _MonitorOutput
       026D  _SysSetup
       0276  _AssSetup
       027F  _FavSetup
       0288  _VerSetup
       0291  _ExitSetup
       029A  _InputSetup
       02A3  _DataRate
       02AC  _FrameRate
       02B5  _MixLevel
       02BE  _DialNorm
       02C7  _AssignSetup
       02D0  _VersionDis
       02D9  _InputSources
       02E2  _InputS
       02EB  _InputBank
       02F4  _Selection
       02FD  _NoAudio
       0306  _NoLock
       030F  _NotApplicable
       0318  _Setup
       0321  _InputDis
       032A  _mode5_setup
       032B  _encoder_state1
       032C  _encoder_state2
       032D  _encoder_state2_large
       032E  _encoder_state2_fine
       032F  _counter
       0330  _LARGE_change
       0331  _FINE_change
       0332  _FINE_counter
       0333  _volume_setup_level
       0334  _volume_setup_hundreds
       0335  _volume_setup_tens
       0336  _volume_setup_ones
       0337  _volume_setup
       0340  _output4_settings
       0341  _cal_level
       0342  _cal_hundreds
       0343  _cal_tens
       0344  _cal_ones
       0345  _output4_setup
       034E  _cal_setup
       0357  _dialnorm_setup
       0360  _dialnorm_settings
       0361  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0361   0161 =    353. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0361  __bss_start
       0361  _program_max
       0362  _copyright_pgm
       0363  _originalbitstream_pgm
       0364  _roomtype_pgm
       0365  _rfmodulation_pgm
       0366  _surroundmix_pgm
       0367  _centermix_pgm
       0368  _dolbysurround_pgm
       0369  _dolbybitstream_pgm
       036A  _compression1
       036B  _dynamicrange1
       036C  _lorocenter1
       036D  _ltrtcenter1
       036E  _lorosurround1
       036F  _ltrtsurround1
       0370  _stereodownmix1
       0371  _dolbysurroundex1
       0372  _dolbyheadphone1
       0373  _adconverter1
       0374  _surround90phase1
       0375  _surround3dbattn1
       0376  _lfelowpass1
       0377  _bandwidthlowpass1
       0378  _dchighpass1
       0379  _copyright1
       037A  _originalbitstream1
       037B  _bitdepth1
       037C  _samplerate1
       037D  _roomtype1
       037E  _endgain1
       037F  _begingain1
       0380  _rfovermodulation1
       0381  _surroundmix1
       0382  _centermix1
       0383  _dolbysurround1
       0384  _dolbybitstream1
       0385  _compression
       0386  _dynamicrange
       0387  _lorocenter
       0388  _ltrtcenter
       0389  _lorosurround
       038A  _ltrtsurround
       038B  _stereodownmix
       038C  _dolbysurroundex
       038D  _dolbyheadphone
       038E  _adconverter
       038F  _surround90phase
       0390  _surround3dbattn
       0391  _lfelowpass
       0392  _bandwidthlowpass
       0393  _dchighpass
       0394  _copyright
       0395  _originalbitstream
       0396  _bitdepth
       0397  _samplerate
       0398  _roomtype
       0399  _endgain
       039A  _begingain
       039B  _rfovermodulation
       039C  _surroundmix
       039D  _centermix
       039E  _dolbysurround
       039F  _dolbybitstream
       03A0  _commandR8
       03A1  _commandR7
       03A2  _commandR6
       03A3  _commandR5
       03A4  _commandR4
       03A5  _commandR3
       03A6  _commandR2
       03A7  _commandR1
       03A8  _commandL8
       03A9  _commandL7
       03AA  _commandL6
       03AB  _commandL5
       03AC  _commandL4
       03AD  _commandL3
       03AE  _commandL2
       03AF  _commandL1
       03B0  _command11
       03B1  _command10
       03B2  _command9
       03B3  _command8
       03B4  _command7
       03B5  _command6
       03B6  _command5
       03B7  _command4
       03B8  _command2
       03B9  _command1
       03BA  _no_com
       03BB  _mix_channelsD_Rdata
       03BC  _mix_channelsC_Rdata
       03BD  _mix_channelsB_Rdata
       03BE  _mix_channelsA_Rdata
       03BF  _mix_channelsD_R
       03C7  _mix_channelsC_R
       03CF  _mix_channelsB_R
       03D7  _mix_channelsA_R
       03DF  _mix_gainD_R
       03E7  _mix_gainC_R
       03EF  _mix_gainB_R
       03F7  _mix_gainA_R
       03FF  _mix_gainD
       0407  _mix_gainC
       040F  _mix_gainB
       0417  _mix_gainA
       041F  _mix_channelsD_Ldata
       0420  _mix_channelsC_Ldata
       0421  _mix_channelsB_Ldata
       0422  _mix_channelsA_Ldata
       0423  _mix_channelsD_L
       042B  _mix_channelsC_L
       0433  _mix_channelsB_L
       043B  _mix_channelsA_L
       0443  _leds
       0444  _pushbuttons
       0445  _setup_sequence
       0446  _activity_counter
       0448  _communication_monitor_counter
       044A  _communication_refresh
       044B  _mute_level
       044C  _refresh
       044D  _preset_counter
       044F  _mode_select1
       0450  _pb_counter
       0451  _pb_release
       0452  _rx_buffer
       0466  _uart_rx_data0
       0467  _uart_tx_data0
       0468  _uart_rx_buffer0
       04A9  _sdi_data_in
       04AA  _uart_received1
       04AB  _uart_tx_data1
       04AC  _transmit_counter1
       04AE  _com_counter1
       04B0  _transmit_counter0
       04B2  _com_counter0
       04B4  _switch2_counter
       04B5  _release2
       04B6  _switch1_counter
       04B7  _release1
       04B8  _encoder_action2
       04B9  _encoder_action1
       04BA  _shaft_encoder2
       04BB  _shaft_encoder1
       04BC  _encoder2_data
       04BD  _encoder1_data
       04BE  _switch2
       04C0  _switch1
       04C2  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   0058 =     88. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
v200w.o	[ v200w.c ]
common.o	[ common.c ]
control.o	[ control.c ]
mode5.o	[ mode5.c ]
SIEMENS8-3.o	[ SIEMENS8 ]
AMS82.o	[ AMS82.c ]
settings.o	[ settings.c ]
<library>	[ div8s.s, div8u.s, gpop5.s, gpush.s, gpushx.s, gpushz.s, gpusha.s, gpushb.s, eepromrm169.s, eepromwm169.s ]


User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096
bootloader:0x1F800.0x20000

