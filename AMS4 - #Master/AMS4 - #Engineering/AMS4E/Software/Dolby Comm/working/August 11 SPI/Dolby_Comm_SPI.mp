NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                        func_lit   008C   014A =    330. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       008C  __func_lit_start
       01D6  __func_lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   01D6   01B1 =    433. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       01D6  __idata_start
       0387  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0388   2A72 =  10866. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       01C4  __text_start
       01C4  __start
       01E4  _exit
       01E5  _wait_ms
       01F9  _wait_us
       020E  _initialization
       0222  _port_init
       023D  _watchdog_init
       0241  _spi_init
       0246  _spi_stc_isr
       028E  _OPTREX_lcd_initialization
       02AB  _OPTREX_lcd_display
       02CA  _OPTREX_lcd_write_init
       02D3  _OPTREX_lcd_write_address
       02ED  _OPTREX_lcd_write_data
       030A  _OPTREX_lcd_read
       0312  _OPTREX_busy_check
       0325  _SPI_translation
       045B  _Metadata_translation
       0558  _Dolby_Bitstream_Format_Conversion
       0700  _Dolby_Frame_Rate_Conversion
       0780  _Dolby_Program_Configuration_Conversion
       0985  _Dolby_Digital_Program_Configuration_Conversion
       0A81  _Dolby_Digital_Data_Rate_Conversion
       0C95  _Dolby_Dialogue_Normalization_Conversion
       0DFD  _Dolby_MixLevel_Conversion
       0F66  _Dolby_Bitstream_Mode_Conversion
       117C  _Dolby_Room_Type_Conversion
       1227  _Dolby_DC_Filter_Conversion
       1267  _Dolby_Lowpass_Filter_Conversion
       12A7  _Dolby_LFE_Lowpass_Filter_Conversion
       12E7  _Dolby_Surround_3db_Attenuation_Conversion
       1327  _Dolby_Surround_90_Phase_Conversion
       1367  _Dolby_Original_Bitstream_Conversion
       1389  _Dolby_Copyright_Conversion
       13AB  _BLANK_DISPLAY
       13C6  _READ_ENCODER1
       13C8  _TRANSLATE_ENCODER1
       13E9  _DEBOUNCE_ENCODER1
       1400  _TRANSLATE_SHAFT_ENCODER1
       1424  _PROCESS_SHAFT_ENCODER1
       14CF  _TEST_ENCODER1
       14D8  _READ_ENCODER2
       14DA  _TRANSLATE_ENCODER2
       14FB  _DEBOUNCE_ENCODER2
       1512  _TRANSLATE_SHAFT_ENCODER2
       153C  _PROCESS_SHAFT_ENCODER2
       15E7  _Display_Mode_Change
       166C  _duty_cycle
       1699  _main
       16CF  empy16s
       16DF  pop_gset2
       16E2  push_gset1
       16E5  pop_gset1
       16E6  pop
       16F9  push_gset2
       16FD  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   01B1 =    433. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  __data_start
       0100  _encoder_action1
       0101  _encoder_action2
       0102  _encoder_state1
       0103  _encoder_state2
       0104  _backlight
       0105  _update_bitstream_format
       0106  _update_dolby_frame_rate
       0107  _update_program_configuration
       0108  _update_dolby_digital_data_rate
       0109  _update_DD_program_configuration
       010A  _update_LFE_configuration
       010B  _update_dialogue_normalization
       010C  _update_mix_level
       010D  _update_bitstream_mode
       010E  _update_room_type
       010F  _update_DC_filter
       0110  _update_lowpass_filter
       0111  _update_LFE_lowpass_filter
       0112  _update_surround_3db_attenuation
       0113  _update_surround_90_phase
       0114  _update_original_bitstream
       0115  _update_copyright
       0116  _audio_mode
       0117  _display_mode
       0118  _MONO
       0119  _line1
       012A  _line2
       013B  _line3
       014C  _line4
       015D  _line5
       016E  _line6
       017F  _line7
       0190  _line8
       01A1  _line9
       01B2  _line10
       01C3  _line11
       01D4  _line12
       01E5  _line13
       01F6  _line14
       0207  _line15
       0218  _line16
       0229  _line17
       023A  _line18
       024B  _line19
       025C  _line20
       026D  _line21
       027E  _line22
       028F  _line23
       02A0  _line24
       02B1  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   02B1   00C9 =    201. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       02B1  __bss_start
       02B1  _update_lcd12
       02B2  _update_lcd11
       02B3  _update_lcd10
       02B4  _update_lcd9
       02B5  _update_lcd8
       02B6  _update_lcd7
       02B7  _update_lcd6
       02B8  _update_lcd5
       02B9  _update_lcd4
       02BA  _update_lcd3
       02BB  _update_lcd2
       02BC  _update_lcd
       02BD  _receive_in
       02BE  _buffer_full
       02BF  _frame_sync2
       02C0  _frame_sync1
       02C1  _frame_sync
       02C2  _RAW_Dolby_copyright1
       02C3  _RAW_Dolby_copyright
       02C4  _RAW_Dolby_original_bitstream1
       02C5  _RAW_Dolby_original_bitstream
       02C6  _RAW_surround_90_phase1
       02C7  _RAW_surround_90_phase
       02C8  _RAW_surround_3db_attenuation1
       02C9  _RAW_surround_3db_attenuation
       02CA  _RAW_LFE_lowpass_filter1
       02CB  _RAW_LFE_lowpass_filter
       02CC  _RAW_lowpass_filter1
       02CD  _RAW_lowpass_filter
       02CE  _RAW_DC_filter1
       02CF  _RAW_DC_filter
       02D0  _RAW_room_type1
       02D1  _RAW_room_type
       02D2  _RAW_dolby_bitstream_mode1
       02D3  _RAW_dolby_bitstream_mode
       02D4  _RAW_DD_mix_level1
       02D5  _RAW_DD_mix_level
       02D6  _RAW_DD_dialogue_normalization1
       02D7  _RAW_DD_dialogue_normalization
       02D8  _RAW_LFE_configuration1
       02D9  _RAW_LFE_configuration
       02DA  _RAW_DD_program_configuration1
       02DB  _RAW_DD_program_configuration
       02DC  _RAW_program_configuration
       02DD  _RAW_program_configuration1
       02DE  _RAW_dolby_digital_data_rate
       02DF  _RAW_dolby_digital_data_rate1
       02E0  _RAW_dolby_frame_rate
       02E1  _RAW_dolby_frame_rate1
       02E2  _RAW_bitstream_format
       02E3  _RAW_bitstream_format1
       02E4  _SPI_data_buffer
       036C  _switch2_counter
       036D  _release2
       036E  _switch1_counter
       036F  _release1
       0370  _backlight_counter
       0371  _BusyFlag
       0372  _shaft_encoder2
       0373  _shaft_encoder1
       0374  _encoder2_data
       0375  _encoder1_data
       0376  _switch2
       0378  _switch1
       037A  __bss_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   0048 =     72. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\icc\lib\crtatmega.o	[ crtatmega.s ]
dolby_com.o	[ dolby_com.c ]
<library>	[ emul16s.s, gpop2.s, gpush.s, gpush2.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x8c
data = 0x100
eeprom:1.4096

