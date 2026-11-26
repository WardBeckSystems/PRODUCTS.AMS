NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   008C   024A =    586. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       008C  __idata_start
       02D6  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   02D6   00A2 =    162. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       016B  __text_start
       016B  __start
       018B  _exit
       018C  _initialization
       019F  _watchdog_init
       01A3  _port_init
       01B7  _main
       01BC  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   024A =    586. bytes (rel,con,ram)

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
       0133  _ext_volume
       0134  _ext_volume_hundreds
       0135  _ext_volume_tens
       0136  _ext_volume_ones
       0137  _ext_volume_hundreds1
       0138  _ext_volume_tens1
       0139  _ext_volume_ones1
       013A  _communication_mode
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
       014F  _analog_input_source
       0150  _analog_available
       0151  _dialnorm_settings
       0152  _format
       0153  _dialnorm
       0154  _configuration
       0155  _speaker_mute
       0156  _format1
       0157  _dialnorm1
       0158  _configuration1
       0159  _reference_lock
       015A  _mixlevel
       015B  _mixlevel1
       015C  _mixlevel_pgm
       015D  _mixlevel_max
       015E  _dialnorm_pgm
       015F  _dialnorm_max
       0160  _dialnorm_min
       0161  _mixlevel_min
       0162  _frame_rate
       0163  _frame_rate1
       0164  _data_rate
       0165  _data_rate1
       0166  _prologic
       0167  _prologic_hold
       0168  _command3
       0169  _voiceover
       016A  _voiceover_tally
       016B  _monitor_output
       016C  _dim_level
       016D  _dim_hundreds
       016E  _dim_tens
       016F  _dim_ones
       0170  _cal_level
       0171  _cal_hundreds
       0172  _cal_tens
       0173  _cal_ones
       0174  _mix_information_change
       0175  _gain_index
       0176  _user_change
       0177  _extended_bitstream_request
       0178  _extended_bitstream_request_rec
       0179  _extended_bitstream_request_data
       017A  _system_setup
       017B  _program_max
       017C  _setup_max
       017D  _setup_min
       017E  _firmware_setup
       017F  _firmware_min
       0180  _firmware_max
       0181  _input_setup
       0182  _input_max
       0183  _input_min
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
       0192  _HD_SD
       0194  _op_line1
       019D  _op_line2
       01A6  _op_line3
       01AF  _line2
       01B8  _mute_temp
       01C1  _line4
       01CA  _information
       01D3  _loading
       01DC  _ref_input
       01E5  _presets
       01EE  _presetL
       01F7  _presetR
       0200  _line5
       0209  _ext_vol
       0212  _mix_mode
       021B  _gain
       0224  _save
       022D  _error
       0236  _mode_display
       023F  _speaker_setup
       0248  _output_setup
       0251  _mode_setup
       025A  _dim_setup
       0263  _cal_setup
       026C  _dialnorm_setup
       0275  _All
       027E  _VoiceOver
       0287  _MonitorOutput
       0290  _SysSetup
       0299  _AssSetup
       02A2  _FavSetup
       02AB  _VerSetup
       02B4  _ExitSetup
       02BD  _InputSetup
       02C6  _DataRate
       02CF  _FrameRate
       02D8  _MixLevel
       02E1  _DialNorm
       02EA  _AssignSetup
       02F3  _VersionDis
       02FC  _InputDis
       0305  _Information1Enabled
       0306  _Information2Enabled
       0307  _Information3Enabled
       0308  _Information4Enabled
       0309  _Information1
       0312  _Information2
       031B  _Information3
       0324  _Information4
       032D  _NoAudio
       0336  _NoLock
       033F  _calibration
       0340  _data_change
       0341  _source_change
       0342  _sum_change
       0343  _multi_change
       0344  _summing_mode
       0345  _multi_mode
       0346  _data_read
       0347  _save_settings_count
       0349  _mode5_setup
       034A  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   034A   0172 =    370. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       034A  __bss_start
       034A  _pmulti_mode
       034B  _psumming_mode
       034C  _preset_monitor_array
       0354  _pb3
       0355  _pb_release3
       0356  _pushbuttons3
       0357  _poutput
       0358  _pvolume_setup_level
       0359  _pcalibration
       035A  _pmonitor
       035B  _monitor
       035C  _source_counter
       0360  _pb_counter3
       0362  _pb_counter2
       0364  _pb2
       0365  _pb_release2
       0366  _pushbuttons2
       0367  _pushbuttons1
       0368  _copyright_pgm
       0369  _originalbitstream_pgm
       036A  _roomtype_pgm
       036B  _rfmodulation_pgm
       036C  _surroundmix_pgm
       036D  _centermix_pgm
       036E  _dolbysurround_pgm
       036F  _dolbybitstream_pgm
       0370  _compression1
       0371  _dynamicrange1
       0372  _lorocenter1
       0373  _ltrtcenter1
       0374  _lorosurround1
       0375  _ltrtsurround1
       0376  _stereodownmix1
       0377  _dolbysurroundex1
       0378  _dolbyheadphone1
       0379  _adconverter1
       037A  _surround90phase1
       037B  _surround3dbattn1
       037C  _lfelowpass1
       037D  _bandwidthlowpass1
       037E  _dchighpass1
       037F  _copyright1
       0380  _originalbitstream1
       0381  _bitdepth1
       0382  _samplerate1
       0383  _roomtype1
       0384  _endgain1
       0385  _begingain1
       0386  _rfovermodulation1
       0387  _surroundmix1
       0388  _centermix1
       0389  _dolbysurround1
       038A  _dolbybitstream1
       038B  _compression
       038C  _dynamicrange
       038D  _lorocenter
       038E  _ltrtcenter
       038F  _lorosurround
       0390  _ltrtsurround
       0391  _stereodownmix
       0392  _dolbysurroundex
       0393  _dolbyheadphone
       0394  _adconverter
       0395  _surround90phase
       0396  _surround3dbattn
       0397  _lfelowpass
       0398  _bandwidthlowpass
       0399  _dchighpass
       039A  _copyright
       039B  _originalbitstream
       039C  _bitdepth
       039D  _samplerate
       039E  _roomtype
       039F  _endgain
       03A0  _begingain
       03A1  _rfovermodulation
       03A2  _surroundmix
       03A3  _centermix
       03A4  _dolbysurround
       03A5  _dolbybitstream
       03A6  _commandR8
       03A7  _commandR7
       03A8  _commandR6
       03A9  _commandR5
       03AA  _commandR4
       03AB  _commandR3
       03AC  _commandR2
       03AD  _commandR1
       03AE  _commandL8
       03AF  _commandL7
       03B0  _commandL6
       03B1  _commandL5
       03B2  _commandL4
       03B3  _commandL3
       03B4  _commandL2
       03B5  _commandL1
       03B6  _command11
       03B7  _command10
       03B8  _command9
       03B9  _command8
       03BA  _command7
       03BB  _command6
       03BC  _command5
       03BD  _command4
       03BE  _command2
       03BF  _command1
       03C0  _no_com
       03C1  _mix_channelsD_Rdata
       03C2  _mix_channelsC_Rdata
       03C3  _mix_channelsB_Rdata
       03C4  _mix_channelsA_Rdata
       03C5  _mix_channelsD_R
       03CD  _mix_channelsC_R
       03D5  _mix_channelsB_R
       03DD  _mix_channelsA_R
       03E5  _mix_gainD_R
       03ED  _mix_gainC_R
       03F5  _mix_gainB_R
       03FD  _mix_gainA_R
       0405  _mix_gainD
       040D  _mix_gainC
       0415  _mix_gainB
       041D  _mix_gainA
       0425  _mix_channelsD_Ldata
       0426  _mix_channelsC_Ldata
       0427  _mix_channelsB_Ldata
       0428  _mix_channelsA_Ldata
       0429  _mix_channelsD_L
       0431  _mix_channelsC_L
       0439  _mix_channelsB_L
       0441  _mix_channelsA_L
       0449  _leds
       044A  _pushbuttons
       044B  _pspeaker
       044C  _setup_sequence
       044D  _activity_counter
       044F  _communication_monitor_counter
       0451  _communication_refresh
       0452  _refresh
       0453  _mode5_input_source
       0454  _preset_counter
       0456  _pb_counter
       0457  _pb_release
       0458  _rx_buffer
       046C  _uart_rx_data0
       046D  _uart_tx_data0
       046E  _uart_rx_buffer0
       04AF  _sdi_format1
       04B0  _sdi_format
       04B1  _sdi_data_in
       04B2  _uart_received1
       04B3  _uart_tx_data1
       04B4  _transmit_counter1
       04B6  _com_counter1
       04B8  _transmit_counter0
       04BA  _com_counter0
       04BC  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   0004 =      4. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
v200w.o	[ v200w.c ]
<library>	

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x8c
data = 0x100
eeprom:0.4096
bootloader:0x1F800.0x20000

