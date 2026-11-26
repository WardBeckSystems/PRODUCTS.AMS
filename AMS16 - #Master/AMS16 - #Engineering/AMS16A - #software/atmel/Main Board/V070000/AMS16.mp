NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   008C   0049 =     73. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       008C  __idata_start
       00D5  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   00D6   1C62 =   7266. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       006B  __start
       006B  __text_start
       008D  _exit
       008E  _main
       0171  _port_init
       018E  _watchdog_init
       0194  _initialization
       019B  _resetAndInit
       01E6  _resetIfNewLock
       01F8  _set1001Flag
       020D  _writeVideo1Reg
       0245  _changeInput
       0253  _writeReg1213
       0270  _countLoopsAfterReset
       02A2  _ALTERA_RESET
       02BE  _ALTERA_SORT
       04BE  _ALTERA_read_write_data
       04DA  _ALTERA_read_write
       04F2  _ALTERA_ALIGNMENT_CHECK
       0535  _AUDIO_SYNC_CHECK
       0567  _SD_CLOCK_PHASE_CHECK
       05E1  _isAlteraReady
       05E4  _wait
       05EC  _waitMillis
       05FA  _INVERT_DATA
       0606  _RESET_DOLBY
       0643  _DOLBY_DECODER_STATUS
       0650  _DOLBY_CAT552_AUDIO_ERROR_CHECK
       069F  _RESET_COUNTER
       06BB  _SAVE_DATA
       06CC  _SHARC_RESET
       06D7  _uart0_rx_isr
       070E  _uart0_init
       0725  _UART0_translate
       0ADF  _UART0_transmit
       0AE8  _UART0_transmit_counter
       0C64  _gs2962Write
       0C72  _gs2962Read
       0C7C  _gs2970AWrite
       0C8A  _gs2970ARead
       0C94  _isSdiFormat
       0CA5  _gs2970AReadVidInfo
       0D20  _gs2970AInit
       0D35  _gs2970ASetPayloadID
       0D62  _gspiSelect
       0D6A  _gspiWriteByte
       0D84  _gspiReadByte
       0D93  _gspiWriteWord
       0DA1  _gspiReadWord
       0DB1  _gspiWrite
       0DC2  _gspiRead
       0DD5  _initAlteraSpi
       0DDE  _alteraSpiRWByte
       0DF8  _alteraSpiReadWrite
       0E08  _alteraSpiWrite
       0E13  _alteraSpiRead
       0E1B  _PROCESS_SDI_LOCK_STATUS
       0E33  empy16s
       0E43  pop_xgset003C
       0E48  pop_xgsetF0FC
       0E53  push_xgsetF0FC
       0E55  push_xgset30FC
       0E57  push_xgset00FC
       0E59  push_xgset003C
       0E5E  push_xgset300C
       0E63  pop_xgset300C
       0E68  push_xgsetF000
       0E6D  pop_xgsetF000
       0E72  push_xgsetF00C
       0E79  pop_xgsetF00C
       0E80  lsl8
       0E86  lsr16
       0E8D  _EEPROMwrite
       0E9C  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0049 =     73. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  _reset_enabled
       0100  __data_start
       0101  _global_reset_error_checker
       0103  _error2
       0104  _error1
       0105  _error0
       0106  _pInput
       0107  _resetHappened
       0108  _loopAfterReset
       0109  _fpgaReprogrammed
       010A  _oneTime
       010B  _pdialnorm_settings
       010C  _pdownmix_settings
       010D  _volume_level
       010E  _ext_volume_level
       010F  _speaker_mute
       0110  _volume_reset
       0111  _summing_mode
       0112  _channel_monitor
       0113  _multi_mode
       0114  _data_sync_verified
       0115  _SD_ch1_sample_count
       0116  _SD_ch2_sample_count
       0117  _SD_ch3_sample_count
       0118  _SD_ch4_sample_count
       0119  _dolby_mode_active
       011A  _input_monitor
       011B  _multi_mode_start_position
       011C  _error_checker
       011E  _audio_sync_error_checker
       0120  _sd_clock_phase_error_checker
       0122  _pdolby_mode
       0123  _error_counter_constant
       0125  _audio_sync_error_counter_constant
       0127  _sd_clock_phase_error_counter_constant
       0129  _Dolby_card_status
       012A  _dolby_counter
       012C  _Dolby_card_installed
       012D  _reset_enable
       012E  _reset_counter
       012F  _dolby_error_check_complete
       0130  _dolby_audio_cat_not_error_counter
       0132  _dolby_audio_cat_error_counter
       0134  _dolby_audio_cat_error
       0135  _cat_error_counter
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
       0148  _CD
       0149  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0149   01B4 =    436. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0149  __bss_start
       0149  _vidInfo
       014E  _pCD
       014F  _audio_status
       0150  _Dolby_Astatus
       0151  _Astatus
       0152  _SD_Astatus_clock_phase
       0153  _Audio_sync_flag
       0154  _input_tally
       0155  _input_selector
       0156  _cat_select
       0157  _ALTERA_BUFFER_in
       017F  _ALTERA_BUFFER_out
       01A7  _aes8_ltrt
       01A8  _monitor_mode
       01A9  _aes_bypass
       01AA  _analog_output4_selector
       01AB  _analog_output3_selector
       01AC  _analog_output2_selector
       01AD  _analog_output1_selector
       01AE  _downmix_settings
       01AF  _dolby_mode
       01B0  _raw_multi_mode
       01B1  _calibration_data
       01B2  _inputs_selected
       01B3  _dialnorm_settings
       01B4  _surround_90_phase_shift
       01B5  _surround_3db_attn
       01B6  _LFE_lowpass_filter
       01B7  _bandwidth_lowpass_filter
       01B8  _DC_highpass_filter
       01B9  _copyright
       01BA  _original_bitstream
       01BB  _compression_gain
       01BC  _dynamic_range_gain
       01BD  _ad_converter
       01BE  _dolby_headphone
       01BF  _dolby_surround_ex
       01C0  _DD_lo_ro_surround_mix
       01C1  _DD_lo_ro_center_mix
       01C2  _DD_stereo_downmix
       01C3  _DD_lt_rt_center_mix
       01C4  _DD_lt_rt_surround_mix
       01C5  _dolby_samplerate
       01C6  _room_type
       01C7  _rf_overmodulation
       01C8  _surround_mixlevel
       01C9  _center_mixlevel
       01CA  _dolby_surround_mode
       01CB  _dolby_bitstream_mode
       01CC  _extended_bitstream_request
       01CD  _data_rate
       01CE  _frame_rate
       01CF  _mixlevel
       01D0  _dialnorm
       01D1  _configuration
       01D2  _Dformat
       01D3  _uart_tx_data0
       01D4  _transmit_counter0
       01D5  _rx_buffer
       01F9  _uart_rx_data0
       01FA  _uart_rx_buffer0
       02FA  _smpte
       02FB  _sd_hd
       02FC  _sdi_format
       02FD  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr715\lib\crtatmega.o	[ crtatmega.s ]
ams16.o	[ ams16.c ]
altera.o	[ altera.c ]
common.o	[ common.c ]
dolby.o	[ dolby.c ]
eeprom.o	[ eeprom.c ]
sharc.o	[ sharc.c ]
uart0.o	[ uart0.c ]
gs2962.o	[ gs2962.c ]
gs2970a.o	[ gs2970a.c ]
gspi.o	[ gspi.c ]
altspi.o	[ altspi.c ]
gennum.o	[ gennum.c ]
<library>	[ emul16s.s, gpop2.s, gpop5.s, gpush.s, gpushx.s, gpushy.s, gpushz.s, lsl8.s, lsr16.s, eepromw.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x8c
data = 0x100
eeprom:0.4096

