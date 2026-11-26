NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   008C   0048 =     72. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       008C  __idata_start
       00D4  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   00D4   1BF8 =   7160. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       006A  __start
       006A  __text_start
       008C  _exit
       008D  _main
       0163  _port_init
       017F  _watchdog_init
       0185  _initialization
       018C  _resetAndInit
       01CF  _resetIfNewLock
       01E1  _set1001Flag
       01F6  _writeVideo1Reg
       021D  _writeReg1213
       023A  _countLoopsAfterReset
       026C  _ALTERA_RESET
       0288  _ALTERA_SORT
       0488  _ALTERA_read_write_data
       04A4  _ALTERA_read_write
       04BC  _ALTERA_ALIGNMENT_CHECK
       04FF  _AUDIO_SYNC_CHECK
       0531  _SD_CLOCK_PHASE_CHECK
       05AB  _isAlteraReady
       05AE  _wait
       05B6  _waitMillis
       05C4  _INVERT_DATA
       05D0  _RESET_DOLBY
       060D  _DOLBY_DECODER_STATUS
       061A  _DOLBY_CAT552_AUDIO_ERROR_CHECK
       0669  _RESET_COUNTER
       0685  _SAVE_DATA
       0696  _PROCESS_SDI_LOCK_STATUS
       06AE  _SHARC_RESET
       06B9  _uart0_rx_isr
       06F0  _uart0_init
       0707  _UART0_translate
       0AC1  _UART0_transmit
       0ACA  _UART0_transmit_counter
       0C46  _gs2962Write
       0C54  _gs2962Read
       0C5E  _gs2970AWrite
       0C6C  _gs2970ARead
       0C76  _isSdiFormat
       0C87  _gs2970AReadVidInfo
       0D02  _gs2970AInit
       0D17  _gs2970ASetPayloadID
       0D44  _gspiSelect
       0D4C  _gspiWriteByte
       0D66  _gspiReadByte
       0D75  _gspiWriteWord
       0D83  _gspiReadWord
       0D93  _gspiWrite
       0DA4  _gspiRead
       0DB7  _initAlteraSpi
       0DC0  _alteraSpiRWByte
       0DDA  _alteraSpiReadWrite
       0DEA  _alteraSpiWrite
       0DF5  _alteraSpiRead
       0DFD  empy16s
       0E0D  pop_xgset003C
       0E12  pop_xgsetF0FC
       0E1D  push_xgsetF0FC
       0E1F  push_xgset30FC
       0E21  push_xgset00FC
       0E23  push_xgset003C
       0E28  push_xgset300C
       0E2D  pop_xgset300C
       0E32  push_xgsetF000
       0E37  pop_xgsetF000
       0E3C  push_xgsetF00C
       0E43  pop_xgsetF00C
       0E4A  lsl8
       0E50  lsr16
       0E57  _EEPROMwrite
       0E66  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0048 =     72. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  __data_start
       0100  _reset_enabled
       0101  _global_reset_error_checker
       0103  _error2
       0104  _error1
       0105  _error0
       0106  _resetHappened
       0107  _loopAfterReset
       0108  _fpgaReprogrammed
       0109  _oneTime
       010A  _pdialnorm_settings
       010B  _pdownmix_settings
       010C  _volume_level
       010D  _ext_volume_level
       010E  _speaker_mute
       010F  _volume_reset
       0110  _summing_mode
       0111  _channel_monitor
       0112  _multi_mode
       0113  _data_sync_verified
       0114  _SD_ch1_sample_count
       0115  _SD_ch2_sample_count
       0116  _SD_ch3_sample_count
       0117  _SD_ch4_sample_count
       0118  _dolby_mode_active
       0119  _input_monitor
       011A  _multi_mode_start_position
       011B  _error_checker
       011D  _audio_sync_error_checker
       011F  _sd_clock_phase_error_checker
       0121  _pdolby_mode
       0122  _error_counter_constant
       0124  _audio_sync_error_counter_constant
       0126  _sd_clock_phase_error_counter_constant
       0128  _Dolby_card_status
       0129  _dolby_counter
       012B  _Dolby_card_installed
       012C  _reset_enable
       012D  _reset_counter
       012E  _dolby_error_check_complete
       012F  _dolby_audio_cat_not_error_counter
       0131  _dolby_audio_cat_error_counter
       0133  _dolby_audio_cat_error
       0134  _cat_error_counter
       0135  _CD
       0136  _uart_rx_index0
       0137  _uart_new_data_sorted0
       0138  _uart_sort_data0
       0139  _uart_received_POUND0
       013A  _translate_index0
       013B  _rx_index_temp0
       013C  _uart_received_DOLLAR0
       013D  _input_type
       013E  _pinput_type
       013F  _input
       0140  _input_stable_checker
       0141  _setup_mode
       0142  _mode
       0143  _setup_temp_mode
       0144  _ProgramNumber
       0145  _bit_depth
       0146  _analog_available
       0147  _dolby_reset
       0148  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0148   01B4 =    436. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0148  __bss_start
       0148  _vidInfo
       014D  _pCD
       014E  _audio_status
       014F  _Dolby_Astatus
       0150  _Astatus
       0151  _SD_Astatus_clock_phase
       0152  _Audio_sync_flag
       0153  _input_tally
       0154  _input_selector
       0155  _cat_select
       0156  _ALTERA_BUFFER_in
       017E  _ALTERA_BUFFER_out
       01A6  _aes8_ltrt
       01A7  _monitor_mode
       01A8  _aes_bypass
       01A9  _analog_output4_selector
       01AA  _analog_output3_selector
       01AB  _analog_output2_selector
       01AC  _analog_output1_selector
       01AD  _downmix_settings
       01AE  _dolby_mode
       01AF  _raw_multi_mode
       01B0  _calibration_data
       01B1  _inputs_selected
       01B2  _dialnorm_settings
       01B3  _smpte
       01B4  _sd_hd
       01B5  _sdi_format
       01B6  _surround_90_phase_shift
       01B7  _surround_3db_attn
       01B8  _LFE_lowpass_filter
       01B9  _bandwidth_lowpass_filter
       01BA  _DC_highpass_filter
       01BB  _copyright
       01BC  _original_bitstream
       01BD  _compression_gain
       01BE  _dynamic_range_gain
       01BF  _ad_converter
       01C0  _dolby_headphone
       01C1  _dolby_surround_ex
       01C2  _DD_lo_ro_surround_mix
       01C3  _DD_lo_ro_center_mix
       01C4  _DD_stereo_downmix
       01C5  _DD_lt_rt_center_mix
       01C6  _DD_lt_rt_surround_mix
       01C7  _dolby_samplerate
       01C8  _room_type
       01C9  _rf_overmodulation
       01CA  _surround_mixlevel
       01CB  _center_mixlevel
       01CC  _dolby_surround_mode
       01CD  _dolby_bitstream_mode
       01CE  _extended_bitstream_request
       01CF  _data_rate
       01D0  _frame_rate
       01D1  _mixlevel
       01D2  _dialnorm
       01D3  _configuration
       01D4  _Dformat
       01D5  _uart_tx_data0
       01D6  _transmit_counter0
       01D7  _rx_buffer
       01FB  _uart_rx_data0
       01FC  _uart_rx_buffer0
       02FC  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
ams16.o	[ ams16.c ]
altera.o	[ altera.c ]
common.o	[ common.c ]
dolby.o	[ dolby.c ]
eeprom.o	[ eeprom.c ]
gennum.o	[ gennum.c ]
sharc.o	[ sharc.c ]
uart0.o	[ uart0.c ]
gs2962.o	[ gs2962.c ]
gs2970a.o	[ gs2970a.c ]
gspi.o	[ gspi.c ]
altspi.o	[ altspi.c ]
<library>	[ emul16s.s, gpop2.s, gpop5.s, gpush.s, gpushx.s, gpushy.s, gpushz.s, lsl8.s, lsr16.s, eepromw.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x8c
data = 0x100
eeprom:0.4096

