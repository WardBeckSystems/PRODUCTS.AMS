NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                        func_lit   008C   01C6 =    454. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       008C  __func_lit_start
       0252  __func_lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0252   0222 =    546. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0252  __idata_start
       0474  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0474   313E =  12606. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       023A  __text_start
       023A  __start
       025A  _exit
       025B  _wait_ms
       026F  _wait_us
       0284  _initialization
       029A  _port_init
       02B5  _watchdog_init
       02B9  _spi_init
       02BE  _spi_stc_isr
       0306  _uart0_init
       031D  _uart1_init
       0338  _OPTREX_lcd_initialization
       0355  _OPTREX_lcd_display
       0374  _OPTREX_lcd_write_init
       037D  _OPTREX_lcd_write_address
       0397  _OPTREX_lcd_write_data
       03B4  _OPTREX_lcd_read
       03BC  _OPTREX_busy_check
       03CF  _UART0_transmit
       03DA  _UART0_receive
       03E6  _UART0_flush
       03EB  _UART0_translate
       03FA  _UART0_com_check
       0422  _UART0_transmit_counter
       0440  _UART0_setup
       0490  _UART1_transmit
       049E  _UART1_receive
       04AF  _UART1_flush
       04B7  _UART1_transmit_counter
       04DD  _UART1_setup
       0570  _UART1_com_check
       0589  _SPI_translation
       061F  _Metadata_translation
       0634  _Dolby_Bitstream_Format_Conversion
       0789  _Dolby_Frame_Rate_Conversion
       081D  _Dolby_Program_Configuration_Conversion
       0A22  _Dolby_Digital_Program_Configuration_Conversion
       0B1E  _Dolby_Digital_Data_Rate_Conversion
       0D32  _Dolby_Dialogue_Normalization_Conversion
       0E9A  _Dolby_MixLevel_Conversion
       1003  _READ_ENCODER1
       1005  _TRANSLATE_ENCODER1
       107C  _DEBOUNCE_ENCODER1
       1093  _TRANSLATE_SHAFT_ENCODER1
       10B7  _PROCESS_SHAFT_ENCODER1
       1162  _TEST_ENCODER1
       116B  _READ_ENCODER2
       116D  _TRANSLATE_ENCODER2
       11C1  _DEBOUNCE_ENCODER2
       11D8  _TRANSLATE_SHAFT_ENCODER2
       1202  _PROCESS_SHAFT_ENCODER2
       12AD  _PROCESS_SHAFT_ENCODER2_FINE
       13CB  _PROCESS_SHAFT_ENCODER2_LARGE
       154C  _audio_update
       1632  _volume_update
       1653  _update_display
       196B  _activity_monitor
       1995  _Display_Mode_Change
       1A1A  _duty_cycle
       1A47  _main
       1AAB  empy16s
       1ABB  pop_gset2
       1ABE  push_gset1
       1AC1  pop_gset1
       1AC2  pop
       1AD5  push_gset2
       1AD9  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0222 =    546. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  __data_start
       0100  _encoder_state1
       0101  _encoder_state2_large
       0102  _encoder_state2_fine
       0103  _encoder_action1
       0104  _encoder_action2
       0105  _backlight
       0106  _counter
       0107  _LARGE_change
       0108  _FINE_change
       0109  _FINE_counter
       010A  _uart_received0
       010B  _buffer_free0
       010C  _uart_byte1
       010D  _buffer_free1
       010E  _uart_received1
       010F  _uart_byte2
       0110  _update_bitstream_format
       0111  _update_dolby_frame_rate
       0112  _update_program_configuration
       0113  _update_dolby_digital_data_rate
       0114  _update_DD_program_configuration
       0115  _update_LFE_configuration
       0116  _update_dialogue_normalization
       0117  _update_mix_level
       0118  _update_bitstream_mode
       0119  _update_room_type
       011A  _update_DC_filter
       011B  _update_lowpass_filter
       011C  _update_LFE_lowpass_filter
       011D  _update_surround_3db_attenuation
       011E  _update_surround_90_phase
       011F  _update_original_bitstream
       0120  _update_copyright
       0121  _audio_mode
       0122  _display_mode
       0123  _MONO
       0124  _level
       0125  _audio
       0126  _volume
       0127  _analog
       0128  _digital
       0129  _s_embedded
       012A  _h_embedded
       012B  _s_embedded_subgroup
       012C  _h_embedded_subgroup
       012D  _analog_source
       012E  _digital_source
       012F  _s_embedded_source
       0130  _h_embedded_source
       0131  _mute
       0132  _screen
       0133  _PCM
       0134  _NO_LOCK
       0135  _line3
       0146  _line4
       0157  _line5
       0168  _line6
       0179  _line7
       018A  _line8
       019B  _line9
       01AC  _line10
       01BD  _line11
       01CE  _line12
       01DF  _line13
       01F0  _line14
       0201  _line15
       0212  _line16
       0223  _line17
       0234  _line18
       0245  _line19
       0256  _line20
       0267  _line21
       0278  _line22
       0289  _line23
       029A  _line24
       02AB  _op_line1
       02BC  _op_line2
       02CD  _line1
       02DE  _line2
       02EF  _mute_temp
       0300  _vol_line1
       0311  _vol_line2
       0322  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0322   00E2 =    226. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0322  __bss_start
       0322  _activity_counter
       0324  _volume_check
       0325  _dolbye_display
       0326  _dolbydigital_display
       0327  _dolbye
       0328  _dolbydigital
       0329  _mute_level
       032A  _display
       032B  _update_lcd12
       032C  _update_lcd11
       032D  _update_lcd10
       032E  _update_lcd9
       032F  _update_lcd8
       0330  _update_lcd7
       0331  _update_lcd6
       0332  _update_lcd5
       0333  _update_lcd4
       0334  _update_lcd3
       0335  _update_lcd2
       0336  _update_lcd
       0337  _receive_in
       0338  _buffer_full
       0339  _frame_sync2
       033A  _frame_sync1
       033B  _frame_sync
       033C  _RAW_Dolby_copyright1
       033D  _RAW_Dolby_copyright
       033E  _RAW_Dolby_original_bitstream1
       033F  _RAW_Dolby_original_bitstream
       0340  _RAW_surround_90_phase1
       0341  _RAW_surround_90_phase
       0342  _RAW_surround_3db_attenuation1
       0343  _RAW_surround_3db_attenuation
       0344  _RAW_LFE_lowpass_filter1
       0345  _RAW_LFE_lowpass_filter
       0346  _RAW_lowpass_filter1
       0347  _RAW_lowpass_filter
       0348  _RAW_DC_filter1
       0349  _RAW_DC_filter
       034A  _RAW_room_type1
       034B  _RAW_room_type
       034C  _RAW_dolby_bitstream_mode1
       034D  _RAW_dolby_bitstream_mode
       034E  _RAW_DD_mix_level1
       034F  _RAW_DD_mix_level
       0350  _RAW_DD_dialogue_normalization1
       0351  _RAW_DD_dialogue_normalization
       0352  _RAW_LFE_configuration1
       0353  _RAW_LFE_configuration
       0354  _RAW_DD_program_configuration1
       0355  _RAW_DD_program_configuration
       0356  _RAW_program_configuration
       0357  _RAW_program_configuration1
       0358  _RAW_dolby_digital_data_rate
       0359  _RAW_dolby_digital_data_rate1
       035A  _RAW_dolby_frame_rate
       035B  _RAW_dolby_frame_rate1
       035C  _RAW_bitstream_format
       035D  _RAW_bitstream_format1
       035E  _SPI_data_buffer
       03E6  _transmit_counter1
       03E8  _com_counter1
       03EA  _uart_tx_data1
       03EB  _uart_valid1
       03EC  _uart_data1
       03ED  _uart_valid0
       03EE  _no_com
       03EF  _uart_tx_data0
       03F0  _uart_data0
       03F1  _transmit_counter0
       03F3  _com_counter0
       03F5  _switch2_counter
       03F6  _release2
       03F7  _switch1_counter
       03F8  _release1
       03F9  _BusyFlag
       03FA  _backlight_counter
       03FB  _encoder_state2
       03FC  _shaft_encoder2
       03FD  _shaft_encoder1
       03FE  _encoder2_data
       03FF  _encoder1_data
       0400  _switch2
       0402  _switch1
       0404  __bss_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   0048 =     72. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\icc\lib\crtatmega.o	[ crtatmega.s ]
Ams8.o	[ Ams8.c ]
<library>	[ emul16s.s, gpop2.s, gpush.s, gpush2.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x8c
data = 0x100
eeprom:1.4096

