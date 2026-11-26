NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                        func_lit   008C   0026 =     38. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       008C  __func_lit_start
       00B2  __func_lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   00B2   0035 =     53. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       00B2  __idata_start
       00E7  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   00E8   13FA =   5114. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0074  __start
       0074  __text_start
       0094  _exit
       0095  _wait_ms
       00A9  _wait_us
       00BE  _initialization
       00D4  _port_init
       00F5  _watchdog_init
       00F9  _spi_init
       00FE  _spi_stc_isr
       0146  _uart0_init
       015D  _uart1_init
       0170  _UART0_setup
       0172  _UART0_transmit_counter
       0228  _UART0_receive
       0236  _UART0_transmit
       023F  _UART0_receive_buffer
       0269  _UART0_translate
       03ED  _DOLBY_error
       03F8  _init_SHARC
       03FA  _RESET_SHARC
       0400  _init_CS8416
       0415  _CS8416_write_ALL
       042C  _CS8416_write1
       043D  _CS8416_write2
       044E  _CS8416_write3
       045F  _CS8416_write4
       0470  _CS8416_write5
       0481  _CS8416_write_data
       0494  _CS8416_read1
       04A8  _CS8416_read2
       04BC  _CS8416_read3
       04D0  _CS8416_read4
       04E4  _CS8416_read5
       04F8  _CS8416_read_data
       0509  _RESET_CS8416
       0568  _CS8416_READ_LOCK_ALL
       0598  _CS8416_READ_AUDIO_ALL
       05C0  _init_DOLBY_CAT552
       05C1  _altera_init
       05C3  _ALTERA_IN_NORMAL_OPERATION
       05C5  _ALTERA_IN_RESET
       05C7  _CD_DETECTED_ALTERA_IN_NORMAL_OPERATION
       05C9  _CD_NOT_DETECTED_ALTERA_IN_RESET
       05CB  _RESET_VECTOR_init
       05CF  _CONFIGURE_ALTERA
       05D9  _ALIGNMENT_CHECK
       05ED  _LOAD_ALTERA
       060A  _ALTERA_SORT
       06CB  _ALTERA_TRANSLATE_UART0
       0778  _ALTERA_read_write
       0792  _ALTERA_read_write_data
       07AE  _SPI_translation
       07FA  _Metadata_translation
       0826  _Dolby_Bitstream_Format_Conversion
       087F  _Dolby_Frame_Rate_Conversion
       08A3  _Dolby_Program_Configuration_Conversion
       08AF  _Dolby_Digital_Program_Configuration_Conversion
       0928  _Dolby_Digital_Data_Rate_Conversion
       094F  _Dolby_Dialogue_Normalization_Conversion1
       0956  _Dolby_Dialogue_Normalization_Conversion2
       095D  _Dolby_Dialogue_Normalization_Conversion3
       0964  _Dolby_Dialogue_Normalization_Conversion4
       096B  _Dolby_Dialogue_Normalization_Conversion5
       0972  _Dolby_Dialogue_Normalization_Conversion6
       0979  _Dolby_Dialogue_Normalization_Conversion7
       0980  _Dolby_Dialogue_Normalization_Conversion8
       0987  _INVERT_DATA
       0993  _TRANSLATE_AUDIO_INPUT_TYPE
       09A3  _ISOLATE_INPUT_STATUS
       09C1  _TRANSLATE_AUDIO_REFERENCE_INPUT
       09D7  _main
       0A3C  empy16s
       0A4C  pop_gset2
       0A4F  pop_gset3
       0A52  push_gset1
       0A55  pop_gset1
       0A56  pop
       0A69  push_gset2
       0A6D  push_gset3
       0A71  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0035 =     53. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  __data_start
       0100  _lock_status
       0101  _lock_counter
       0103  _input
       0104  _input_type
       0105  _information_refresh
       0106  _data_available0
       0107  _uart_received0
       0108  _uart_rx_index0
       0109  _uart_tx_index0
       010A  _tx_send_data0
       010B  _rx_index0
       010C  _rx_index_temp0
       010D  _uart_sort_data0
       010E  _uart_new_data_sorted0
       010F  _uart_received_POUND0
       0110  _uart_received_DOLLAR0
       0111  _translate_index0
       0112  _POUND_index
       0113  _DOLLAR_index
       0114  _uart_byte0
       0115  _uart_byte0_next
       0116  _mode1
       0117  _mode2
       0118  _ProgramNumber
       0119  _reference
       011A  _speaker_mute
       011B  _volume_level
       011C  _audio_monitor
       011D  _error0
       011E  _altera_aes4_input
       011F  _altera_aes3_input_MSB
       0120  _altera_aes3_input_LSB
       0121  _altera_aes2_input
       0122  _altera_aes1_input
       0123  _altera_audio_input
       0124  _altera_reference_input
       0125  _RAW_bitstream_format1
       0126  _RAW_bitstream_format
       0127  _update_bitstream_format
       0128  _update_dolby_frame_rate
       0129  _update_program_configuration
       012A  _update_dolby_digital_data_rate
       012B  _update_DD_program_configuration
       012C  _update_LFE_configuration
       012D  _update_dialogue_normalization1
       012E  _update_dialogue_normalization2
       012F  _update_dialogue_normalization3
       0130  _update_dialogue_normalization4
       0131  _update_dialogue_normalization5
       0132  _update_dialogue_normalization6
       0133  _update_dialogue_normalization7
       0134  _update_dialogue_normalization8
       0135  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0135   01E6 =    486. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0135  __bss_start
       0135  _receive_in
       0136  _buffer_full
       0137  _frame_sync2
       0138  _frame_sync1
       0139  _frame_sync
       013A  _RAW_DD_dialogue_normalization8
       013B  _RAW_DD_dialogue_normalization7
       013C  _RAW_DD_dialogue_normalization6
       013D  _RAW_DD_dialogue_normalization5
       013E  _RAW_DD_dialogue_normalization4
       013F  _RAW_DD_dialogue_normalization3
       0140  _RAW_DD_dialogue_normalization2
       0141  _RAW_DD_dialogue_normalization1
       0142  _RAW_DD_dialogue_normalization
       0143  _RAW_LFE_configuration1
       0144  _RAW_LFE_configuration
       0145  _RAW_DD_program_configuration1
       0146  _RAW_DD_program_configuration
       0147  _RAW_program_configuration
       0148  _RAW_program_configuration1
       0149  _RAW_dolby_digital_data_rate
       014A  _RAW_dolby_digital_data_rate1
       014B  _RAW_dolby_frame_rate
       014C  _RAW_dolby_frame_rate1
       014D  _SPI_data_buffer
       01D5  _ALTERA_BUFFER_in
       0225  _ALTERA_BUFFER_out
       0275  _volume5
       0276  _volume4
       0277  _volume3
       0278  _volume2
       0279  _volume1
       027A  _rx_buffer
       0286  _uart_rx_data0
       0287  _uart_tx_data0
       0288  _uart_rx_buffer0
       0308  _transmit_counter0
       0309  _volume
       030A  _Dvideo
       030B  _Dstatus
       030C  _Dformat
       030D  _Dflags
       030E  _configuration
       030F  _dialnorm8
       0310  _dialnorm7
       0311  _dialnorm6
       0312  _dialnorm5
       0313  _dialnorm4
       0314  _dialnorm3
       0315  _dialnorm2
       0316  _dialnorm1
       0317  _dialnorm
       0318  _Adata
       0319  _Astatus
       031A  _Aformat
       031B  __bss_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   0048 =     72. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\icc\lib\crtatmega.o	[ crtatmega.s ]
v100.o	[ v100.c ]
<library>	[ emul16s.s, gpop2.s, gpop3.s, gpush.s, gpush2.s, gpush3.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x8c
data = 0x100
eeprom:1.4096
bootloader:0xF000.0xFFFF

