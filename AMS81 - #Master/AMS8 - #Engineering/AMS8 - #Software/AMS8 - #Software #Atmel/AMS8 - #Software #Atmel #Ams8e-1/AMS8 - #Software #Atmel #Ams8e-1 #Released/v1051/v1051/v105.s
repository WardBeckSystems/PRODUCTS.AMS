	.module v105.c
	.area data(ram, con, rel)
_lock_status::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e lock_status _lock_status c
_lock_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e lock_counter _lock_counter i
_ref_lock_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e ref_lock_counter _ref_lock_counter i
_ref_lock_status::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e ref_lock_status _ref_lock_status c
_input::
	.blkb 1
	.area idata
	.byte 49
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e input _input c
_input_type::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e input_type _input_type c
_pinput_type::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e pinput_type _pinput_type c
_information_refresh::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e information_refresh _information_refresh c
_data_available0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e data_available0 _data_available0 c
_uart_received0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e uart_received0 _uart_received0 c
_uart_rx_index0::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e uart_rx_index0 _uart_rx_index0 c
_uart_tx_index0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e uart_tx_index0 _uart_tx_index0 c
_tx_send_data0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e tx_send_data0 _tx_send_data0 c
_rx_index0::
	.blkb 1
	.area idata
	.byte 32
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e rx_index0 _rx_index0 c
_rx_index_temp0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e rx_index_temp0 _rx_index_temp0 c
_uart_sort_data0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e uart_sort_data0 _uart_sort_data0 c
_uart_new_data_sorted0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e uart_new_data_sorted0 _uart_new_data_sorted0 c
_uart_received_POUND0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e uart_received_POUND0 _uart_received_POUND0 c
_uart_received_DOLLAR0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e uart_received_DOLLAR0 _uart_received_DOLLAR0 c
_translate_index0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e translate_index0 _translate_index0 c
_POUND_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e POUND_index _POUND_index c
_DOLLAR_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e DOLLAR_index _DOLLAR_index c
_uart_byte0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e uart_byte0 _uart_byte0 c
_uart_byte0_next::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e uart_byte0_next _uart_byte0_next c
_mode1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e mode1 _mode1 c
_mode2::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e mode2 _mode2 c
_ProgramNumber::
	.blkb 1
	.area idata
	.byte 49
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e ProgramNumber _ProgramNumber c
_reference::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e reference _reference c
_speaker_mute::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e speaker_mute _speaker_mute c
_volume_level::
	.blkb 1
	.area idata
	.byte 30
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e volume_level _volume_level c
_audio_monitor::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e audio_monitor _audio_monitor c
_preset_index::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e preset_index _preset_index c
_current_preset::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e current_preset _current_preset c
_save_preset::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e save_preset _save_preset c
_preset_selector::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e preset_selector _preset_selector c
_save_data::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e save_data _save_data c
_setup_mode::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e setup_mode _setup_mode c
_setup_temp_mode::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e setup_temp_mode _setup_temp_mode c
_PLEenable::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e PLEenable _PLEenable c
_PLE::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e PLE _PLE c
_speaker::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e speaker _speaker c
_mode::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e mode _mode c
_output::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e output _output c
_speakerON::
	.blkb 1
	.area idata
	.byte 16
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e speakerON _speakerON c
_voiceover::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e voiceover _voiceover c
_VoiceoverEnable::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e VoiceoverEnable _VoiceoverEnable c
_swap::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e swap _swap c
_DimEnable::
	.blkb 1
	.area idata
	.byte 61
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e DimEnable _DimEnable c
_dim::
	.blkb 1
	.area idata
	.byte 61
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e dim _dim c
_bypass4::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e bypass4 _bypass4 c
_bypass3::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e bypass3 _bypass3 c
_bypass2::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e bypass2 _bypass2 c
_bypass1::
	.blkb 1
	.area idata
	.byte 16
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e bypass1 _bypass1 c
_DialNormEnabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e DialNormEnabled _DialNormEnabled c
_MixLevelEnabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e MixLevelEnabled _MixLevelEnabled c
_DataRateEnabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e DataRateEnabled _DataRateEnabled c
_FrameRateEnabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e FrameRateEnabled _FrameRateEnabled c
_error0::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e error0 _error0 c
_mode2volume::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e mode2volume _mode2volume c
_altera_aes4_input::
	.blkb 1
	.area idata
	.byte 3
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e altera_aes4_input _altera_aes4_input c
_altera_aes3_input_MSB::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e altera_aes3_input_MSB _altera_aes3_input_MSB c
_altera_aes3_input_LSB::
	.blkb 1
	.area idata
	.byte 2
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e altera_aes3_input_LSB _altera_aes3_input_LSB c
_altera_aes2_input::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e altera_aes2_input _altera_aes2_input c
_altera_aes1_input::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e altera_aes1_input _altera_aes1_input c
_altera_audio_input::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e altera_audio_input _altera_audio_input c
_altera_reference_input::
	.blkb 1
	.area idata
	.byte 5
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e altera_reference_input _altera_reference_input c
_demuxselect::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e demuxselect _demuxselect c
_demux12select::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e demux12select _demux12select c
_monitor_output::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e monitor_output _monitor_output c
_monitor_select::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e monitor_select _monitor_select c
_monitor_individual_channels::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e monitor_individual_channels _monitor_individual_channels c
_RAW_bitstream_format1::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e RAW_bitstream_format1 _RAW_bitstream_format1 c
_RAW_bitstream_format::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e RAW_bitstream_format _RAW_bitstream_format c
_buffer_count::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e buffer_count _buffer_count c
_loop_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e loop_counter _loop_counter i
_bit_depth::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbsym e bit_depth _bit_depth c
	.area text(rom, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbfunc e wait_ms _wait_ms fV
;              i -> R20,R21
;           time -> R16,R17
	.even
_wait_ms::
	xcall push_gset1
	.dbline -1
	.dbline 771
; //Ams8E-1 V105
; //Started April 18, 2005
; 
; // Added more Metadata information
; 
; #include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
; #include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.
; #include <eeprom.h>		//The EEPROM read and write functions
; 
; /*******************************************************************/
; /*	These are declarations of Constants 			   			   */
; /*******************************************************************/
; 
; /* How many different windows minus 1 */
; 
; #define NO_OF_WINDOWS		 11
; #define RECEIVE_BUFFER		 136
; #define MODE1				 1
; #define MODE2				 2
; #define MODE3				 3
; #define MODE4				 4
; 
; #define ALTERA_BUFFER		 80
; #define UART_RECEIVE_BUFFER	 255
; #define UART_RECEIVE_BUFFER_SIZE UART_RECEIVE_BUFFER+1
; #define UART_TRANSMIT_BUFFER 32
; #define RX_BUFFER 			 23
; #define RX_BUFFER_SIZE		 RX_BUFFER+1
; 
; #define SPI_BUFFER_CONSTANT	 12
; #define LOOP_CONSTANT		 1200
; //#define LOOP_CONSTANT		 800
; 
; 
; /* Constants */
; 
; #define BIT_COUNTER  	8
; #define LOCK_COUNTER 	200
; #define YES				1
; #define NO 				0
; #define LEFT			0
; #define RIGHT			1
; #define ADD				1
; #define DELETE			0
; 
; //#define Transmit_Counter	  550
; //#define Transmit_Counter	  400
; //#define Transmit_Counter	  50
; //#define Transmit_Counter	  25
; //#define Transmit_Counter	  15
; #define Transmit_Counter	  8
; #define VOLUME_START_UP		  30
; #define CHANNELS			  8
; 
; #define FIXED_OUTPUT_GAIN	  61
; #define FIXED_DIM_GAIN		  51
; #define UNITY_DIM_GAIN		  61
; 
; #define OFF					  0
; #define ON					  1
; #define SPEAKER				  1	
; #define LEFT_RIGHT_OUTPUT	  0
; 
; #define KEY						0xAA
; #define KEY_ADDRESS				255
; #define KEY_ADDRESS_MODE		230
; #define SETUP_SEQUENCE_COUNTER	0x42
; 
; #define MODE_ADDRESS			KEY_ADDRESS_MODE-1
; #define OUTPUT_ADDRESS			KEY_ADDRESS_MODE-2
; #define DIM_ADDRESS				KEY_ADDRESS_MODE-3
; #define SPEAKER_ADDRESS			KEY_ADDRESS_MODE-4
; #define MONITOR_ADDRESS			KEY_ADDRESS_MODE-5
; #define REFERENCE_ADDRESS		KEY_ADDRESS_MODE-6
; #define SOURCE_ADDRESS			KEY_ADDRESS_MODE-7
; 
; /* Altera Constants */
; 
; #define ALIGNED_DATA0			   chV
; #define ALIGNED_DATA1			   NO1
; #define ALIGNED_DATA2			   NO0
; #define ALIGNED_DATA3			   NO0
; 
; #define ALIGNED_DATA			   0xA0
; #define ALIGNMENT_MASK			   0xF0
; #define RESET_MASK				   0xF0
; 
; #define ALTERA_FSYNCH_LOW   PORTC &= ~0x80	 	  
; #define ALTERA_FSYNCH_HIGH  PORTC |= 0x80		 
; #define ALTERA_CLOCK_LOW    PORTC &= ~0x40	 	  
; #define ALTERA_CLOCK_HIGH   PORTC |= 0x40		 
; #define ALTERA_WRITE_LOW	PORTC &= ~0x20
; #define ALTERA_WRITE_HIGH   PORTC |= 0x20
; #define DATA_READ			PINC & 0x10
; 
; /* the mask for audio inputs */
; 
; #define PCM_MASK				   0x40
; #define IEC61937_MASK			   0x20
; #define CS8416_AUDIO_TYPE_MASK	   0xF0
; #define INPUT1_MASK				   0x01
; #define INPUT2_MASK				   0x02
; #define INPUT3_MASK				   0x04
; #define INPUT4_MASK				   0x08
; #define INPUT_MASK_MODE2		   0x0F
; 
; /* the mask for the the metadata */
; 
; #define BITSTREAM_FORMAT_MASK 	   		 0x70
; #define DOLBY_FRAME_RATE_MASK			 0x07
; #define PROGRAM_CONFIGURATION_MASK		 0x3F 
; #define DOLBY_DATA_RATE_MASK			 0x1F
; #define PROGRAM_DD_CONFIGURATION_MASK	 0xE0
; #define PROGRAM_LFE_MASK			 	 0x80
; #define DIALOGUE_NORMALIZATION_MASK		 0x1F
; #define MIX_LEVEL_MASK					 0x3E
; #define BITSTREAM_MODE_MASK				 0x70
; #define ROOM_TYPE_MASK					 0xC0
; #define DC_FILTER_MASK					 0x10
; #define LOWPASS_FILTER_MASK				 0x08
; #define LFE_LOWPASS_FILTER_MASK			 0x04
; #define SURROUND_3db_ATTENUATION_MASK	 0x02
; #define SURROUND_90_PHASE_MASK			 0x01
; #define ORIGINAL_BITSTREAM_MASK			 0x40
; #define COPYRIGHT_MASK					 0x20
; #define DESCRIPTION_MASK				 0x7F
; #define EXTRA_BITSTREAM1_MASK			 0x80
; #define CENTER_MIXLEVEL_MASK			 0x0C
; #define SURROUND_MIXLEVEL_MASK			 0x03
; #define AUDIO_PRODUCTION_MASK			 0x01
; #define RF_OVERMODULATION_MASK			 0x80
; #define LT_RT_SURROUND_MIX_MASK			 0x38
; #define LT_RT_CENTER_MIX_MASK			 0x07
; #define STEREO_DOWNMIX_MASK				 0xC0
; #define LO_RO_CENTER_MIX_MASK			 0x07
; #define LO_RO_SURROUND_MIX_MASK			 0x38
; #define EXTRA_BITSTREAM2_MASK			 0x80
; #define DOLBY_SURROUND_EX_MASK			 0x60
; #define DOLBY_HEADPHONE_MASK			 0x18
; #define AD_CONVERTER_MASK				 0x04
; #define DYNAMIC_RANGE_GAIN_EXIST_MASK	 0x02
; #define COMPRESSION_GAIN_EXIST_MASK		 0x01
; #define DYNAMIC_RANGE_GAIN_MASK			 0xFF
; #define COMPRESSION_GAIN_MASK			 0xFF
; #define DC_HIGHPASS_FILTER_MASK			 0x10
; #define BANDWIDTH_LOWPASS_FILTER_MASK	 0x08
; #define SURROUND_3DB_ATTN_MASK			 0x02
; #define SURROUND_90_PHASE_SHIFT_MASK	 0x01
; #define BEGIN_GAIN_MASK1				 0xFF
; #define BEGIN_GAIN_MASK2				 0x03
; #define END_GAIN_MASK1					 0xFF
; #define END_GAIN_MASK2					 0x03
; #define SURROUND_MODE_MASK				 0x40
; #define SAMPLERATE_MASK					 0xC0
; 
; /* parameters for optrex characters */
; 
; #define chA	  	  		 			0x41
; #define chB	  	  		 			0x42
; #define chC	  	  		 			0x43
; #define chD	  	  		 			0x44
; #define chE  	  		 			0x45
; #define chF	  	  		 			0x46
; #define chG	  	  		 			0x47
; #define chH	  	  		 			0x48
; #define chI	  	  		 			0x49
; #define chJ	  	  		 			0x4A
; #define chK	  	  		 			0x4B
; #define chL	  	  		 			0x4C
; #define chM	  	  		 			0x4D
; #define chN	  	  		 			0x4E
; #define chO	  	  		 			0x4F
; #define chP  	  		 			0x50
; #define chQ	  	  		 			0x51
; #define chR	  	  		 			0x52
; #define chS	  	  		 			0x53
; #define chT	  	  		 			0x54
; #define chU	  	  		 			0x55
; #define chV	  	  		 			0x56
; #define chW	  	  		 			0x57
; #define chX	  	  		 			0x58
; #define chY	  	  		 			0x59
; #define chZ	  	  		 			0x5A
; 
; #define cha	  	  		 			0x61
; #define chb	  	  		 			0x62
; #define chc	  	  		 			0x63
; #define chd	  	  		 			0x64
; #define che	  	  		 			0x65
; #define chf	  	  		 			0x66
; #define chg	  	  		 			0x67
; #define chh	  	  		 			0x68
; #define chi	  	  		 			0x69
; #define chj	  	  		 			0x6A
; #define chk	  	  		 			0x6B
; #define chl	  	  		 			0x6C
; #define chm	  	  		 			0x6D
; #define chn	  	  		 			0x6E
; #define cho	  	  		 			0x6F
; #define chp	  	  		 			0x70
; #define chq	  	  		 			0x71
; #define chr	  	  		 			0x72
; #define chs	  	  		 			0x73
; #define cht	  	  		 			0x74
; #define chu	  	  		 			0x75
; #define chv	  	  		 			0x76
; #define chw	  	  		 			0x77
; #define chx	  	  		 			0x78
; #define chy	  	  		 			0x79
; #define chz	  	  		 			0x7A
; 
; #define NO0							0x30
; #define NO1							0x31
; #define NO2							0x32
; #define NO3							0x33
; #define NO4							0x34
; #define NO5							0x35
; #define NO6							0x36
; #define NO7							0x37
; #define NO8							0x38
; #define NO9							0x39
; 
; #define SPACE						0x20
; #define COLON						0x58
; #define PLUS						0x2B
; #define DOT							0x2E
; #define F_SLASH						0x2F
; #define DASH						0x2D
; #define NULL						0x00
; #define OPEN_BRACKET				0x28
; #define CLOSED_BRACKET				0x29
; #define POUND						0x23
; #define EQUAL						0x3D
; #define DOLLAR						0x24
; #define ACK							0x06
; 
; #define UDC1						0x10
; #define UDC2						0x18
; #define UDC3						0x1C
; #define UDC4						0x1E
; #define UDC5						0x1F
; 
; #define VOLUME_BAR					0x7F
; #define VOLUME_BAR1					0x81
; #define VOLUME_BAR2					0x82
; #define VOLUME_BAR3					0x83
; #define VOLUME_BAR4					0x84
; #define VOLUME_BAR5					0x85
; 
; #define ANALOG						0
; #define AES75						1
; #define AES110						2
; #define SDI12						3
; #define SDI34						4
; #define INTERNAL					0
; 
; #define FIXED						1
; #define VARIABLE					0
; 
; #define	NO_LOCK						0
; #define PCM							1
; #define DOLBYDIGITAL				2
; #define DOLBYE						3
; #define LOCKED						1
; 
; #define LEFT						0
; #define RIGHT						1
; #define LEFT_AND_RIGHT				2
; #define LEFT_PLUS_RIGHT				3
; #define LEFT_AND_RIGHT_OFF			255
; 
; #define CONFIGURATION				0
; #define PROGRAM1					1
; #define PROGRAM2					2
; #define PROGRAM3					3
; #define PROGRAM4					4
; #define PROGRAM5					5
; #define PROGRAM6					6
; #define PROGRAM7					7
; #define PROGRAM8					8
; 
; #define RMCK5						0x04
; #define RMCK6						0x05
; 
; #define PRESETA						0
; #define PRESETB						1
; #define PRESETC						2
; #define PRESETD						3
; #define NO_PRESET					255
; 
; #define NOT_AVAILABLE				255
; 
; /*******************************************************************/
; /*	These are declarations 		 								   */		   	   				   
; /*******************************************************************/
; 
; /* variable declarations */
; 
; unsigned char Aformat, Astatus, Adata, lock_status=0;
; unsigned int lock_counter=0;
; unsigned int ref_lock_counter = 0;
; unsigned char ref_lock_status = 0;
; unsigned char dialnorm, dialnorm1, dialnorm2, dialnorm3, dialnorm4, dialnorm5, dialnorm6, dialnorm7, dialnorm8;
; unsigned char configuration, Dflags, Dformat, Dstatus, Dvideo;
; unsigned char input = NO1, input_type = AES75, volume;
; unsigned char pinput_type = AES75;
; 
; unsigned char information_refresh = NO, data_available0 = NO, transmit_counter0;
; unsigned char uart_received0 = 0;
; unsigned char uart_rx_buffer0[UART_RECEIVE_BUFFER_SIZE];//, uart_tx_buffer0[UART_TRANSMIT_BUFFER];
; unsigned char uart_rx_index0 = UART_RECEIVE_BUFFER, uart_tx_index0 = 0;
; unsigned char uart_tx_data0, uart_rx_data0;
; unsigned char tx_send_data0 = 0, rx_index0 = UART_TRANSMIT_BUFFER, rx_index_temp0 = 0;
; unsigned char uart_sort_data0 = 0, uart_new_data_sorted0 = 0;
; unsigned char uart_received_POUND0 = NO, uart_received_DOLLAR0 = NO;
; unsigned char translate_index0 = 0, POUND_index = 0, DOLLAR_index = 0;
; unsigned char rx_buffer[RX_BUFFER_SIZE], uart_byte0 = 0, uart_byte0_next = 0;
;  
; unsigned char mode1 = 0, mode2 = 0, ProgramNumber = NO1;
; unsigned char reference = INTERNAL;
; unsigned char speaker_mute = NO, volume_level = VOLUME_START_UP;
; unsigned char audio_monitor = 0;
; unsigned char volume1L, volume2L, volume3L, volume4L, volume5L;
; unsigned char volume6L, volume7L, volume8L, volume9L, volume10L;
; unsigned char volume1R, volume2R, volume3R, volume4R, volume5R;
; unsigned char volume6R, volume7R, volume8R, volume9R, volume10R;
; unsigned char output1, output2, output3, output4;
; 
; unsigned char preset_index = NO_PRESET, current_preset = NO_PRESET, save_preset = NO_PRESET, preset_selector = LEFT_AND_RIGHT_OFF;
; unsigned char save_data = NO, setup_mode = NO, setup_temp_mode = MODE1;
; unsigned char PLEenable = YES, PLE = YES;
; unsigned char speaker = ON, mode = MODE1, output = VARIABLE;
; unsigned char speakerON = 0x10;
; unsigned char voiceover = NO, VoiceoverEnable = 0, swap = 0;
; unsigned char DimEnable = UNITY_DIM_GAIN, dim = FIXED_OUTPUT_GAIN;
; unsigned char bypass4 = 0, bypass3 = 0, bypass2 = 0, bypass1 = 0x10;
; 
; unsigned char DialNormEnabled = YES, MixLevelEnabled = YES;
; unsigned char DataRateEnabled = YES, FrameRateEnabled = YES;
; 
; unsigned char frame_rate, data_rate;
; 
; unsigned char room_type;
; 
; 
; /* Altera variables */
; 
; unsigned char error0 = 1, mode2volume = 0;
; unsigned char ALTERA_BUFFER_out[ALTERA_BUFFER], ALTERA_BUFFER_in[ALTERA_BUFFER];
; unsigned char altera_aes4_input = 0x03;
; unsigned char altera_aes3_input_MSB = 0x00;
; unsigned char altera_aes3_input_LSB = 0x02;
; unsigned char altera_aes2_input = 0x01;
; unsigned char altera_aes1_input = 0x00;
; unsigned char altera_audio_input = 0x00;
; unsigned char altera_reference_input = RMCK6;
; unsigned char demuxselect = 0, demux12select = 0;
; unsigned char monitor_output = LEFT_RIGHT_OUTPUT, monitor_select = 0;
; unsigned char monitor_individual_channels = NO;
; 
; // SPI and Metadata Declarations
; 
; unsigned char SPI_data_buffer[RECEIVE_BUFFER];
; 
; unsigned char RAW_bitstream_format1 = 1, RAW_bitstream_format = 1; // start in PCM mode originally, if there is no metadata
; unsigned char RAW_dolby_frame_rate1, RAW_dolby_frame_rate;
; unsigned char RAW_dolby_digital_data_rate1, RAW_dolby_digital_data_rate;
; unsigned char RAW_program_configuration1, RAW_program_configuration;
; unsigned char RAW_DD_program_configuration, RAW_DD_program_configuration1;
; unsigned char RAW_LFE_configuration, RAW_LFE_configuration1;
; unsigned char RAW_dolby_samplerate, dolby_samplerate;
; 
; unsigned char RAW_DD_dialogue_normalization, RAW_DD_dialogue_normalization1;
; unsigned char RAW_DD_dialogue_normalization2;
; unsigned char RAW_DD_dialogue_normalization3;
; unsigned char RAW_DD_dialogue_normalization4;
; unsigned char RAW_DD_dialogue_normalization5;
; unsigned char RAW_DD_dialogue_normalization6;
; unsigned char RAW_DD_dialogue_normalization7;
; unsigned char RAW_DD_dialogue_normalization8;
; 
; unsigned char RAW_DD_mix_level, RAW_DD_mix_level1;
; unsigned char RAW_DD_mix_level2, RAW_DD_mix_level3;
; unsigned char RAW_DD_mix_level4, RAW_DD_mix_level5;
; unsigned char RAW_DD_mix_level6, RAW_DD_mix_level7;
; unsigned char RAW_DD_mix_level8;
; 
; unsigned char RAW_DD_room_type, RAW_DD_room_type1;
; unsigned char RAW_DD_room_type2, RAW_DD_room_type3;
; unsigned char RAW_DD_room_type4, RAW_DD_room_type5;
; unsigned char RAW_DD_room_type6, RAW_DD_room_type7;
; unsigned char RAW_DD_room_type8;
; 
; unsigned char RAW_dolby_bitstream_mode8, RAW_dolby_bitstream_mode1;
; unsigned char RAW_dolby_bitstream_mode2, RAW_dolby_bitstream_mode3;
; unsigned char RAW_dolby_bitstream_mode4, RAW_dolby_bitstream_mode5;
; unsigned char RAW_dolby_bitstream_mode6, RAW_dolby_bitstream_mode7;
; unsigned char dolby_bitstream_mode;
; 
; unsigned char RAW_extra_bitstream_mode2_8, RAW_extra_bitstream_mode2_1;
; unsigned char RAW_extra_bitstream_mode2_2, RAW_extra_bitstream_mode2_3;
; unsigned char RAW_extra_bitstream_mode2_4, RAW_extra_bitstream_mode2_5;
; unsigned char RAW_extra_bitstream_mode2_6, RAW_extra_bitstream_mode2_7;
; 
; unsigned char RAW_extra_bitstream_mode1_8, RAW_extra_bitstream_mode1_1;
; unsigned char RAW_extra_bitstream_mode1_2, RAW_extra_bitstream_mode1_3;
; unsigned char RAW_extra_bitstream_mode1_4, RAW_extra_bitstream_mode1_5;
; unsigned char RAW_extra_bitstream_mode1_6, RAW_extra_bitstream_mode1_7;
; 
; unsigned char center_mixlevel, RAW_center_mixlevel1;
; unsigned char RAW_center_mixlevel2, RAW_center_mixlevel3;
; unsigned char RAW_center_mixlevel4, RAW_center_mixlevel5;
; unsigned char RAW_center_mixlevel6, RAW_center_mixlevel7;
; unsigned char RAW_center_mixlevel8;
; 
; unsigned char surround_mixlevel, RAW_surround_mixlevel1;
; unsigned char RAW_surround_mixlevel2, RAW_surround_mixlevel3;
; unsigned char RAW_surround_mixlevel4, RAW_surround_mixlevel5;
; unsigned char RAW_surround_mixlevel6, RAW_surround_mixlevel7;
; unsigned char RAW_surround_mixlevel8;
; 
; unsigned char RAW_dolby_surround_ex, RAW_dolby_surround_ex1;
; unsigned char RAW_dolby_surround_ex2, RAW_dolby_surround_ex3;
; unsigned char RAW_dolby_surround_ex4, RAW_dolby_surround_ex5;
; unsigned char RAW_dolby_surround_ex6, RAW_dolby_surround_ex7;
; unsigned char RAW_dolby_surround_ex8;
; 
; unsigned char RAW_dolby_headphone, RAW_dolby_headphone1;
; unsigned char RAW_dolby_headphone2, RAW_dolby_headphone3;
; unsigned char RAW_dolby_headphone4, RAW_dolby_headphone5;
; unsigned char RAW_dolby_headphone6, RAW_dolby_headphone7;
; unsigned char RAW_dolby_headphone8;
; 
; unsigned char RAW_ad_converter, RAW_ad_converter1;
; unsigned char RAW_ad_converter2, RAW_ad_converter3;
; unsigned char RAW_ad_converter4, RAW_ad_converter5;
; unsigned char RAW_ad_converter6, RAW_ad_converter7;
; unsigned char RAW_ad_converter8;
; 
; unsigned char RAW_DD_description1, RAW_DD_description2;
; unsigned char RAW_DD_description3, RAW_DD_description4;
; unsigned char RAW_DD_description5, RAW_DD_description6;
; unsigned char RAW_DD_description7, RAW_DD_description8;
; 
; unsigned char RAW_audio_production_info1, RAW_audio_production_info2;
; unsigned char RAW_audio_production_info3, RAW_audio_production_info4;
; unsigned char RAW_audio_production_info5, RAW_audio_production_info6;
; unsigned char RAW_audio_production_info7, RAW_audio_production_info8;
; 
; unsigned char rf_overmodulation, RAW_rf_overmodulation1;
; unsigned char RAW_rf_overmodulation2, RAW_rf_overmodulation3;
; unsigned char RAW_rf_overmodulation4, RAW_rf_overmodulation5;
; unsigned char RAW_rf_overmodulation6, RAW_rf_overmodulation7;
; unsigned char RAW_rf_overmodulation8;
; 
; unsigned char RAW_DD_lt_rt_surround_mix, RAW_DD_lt_rt_surround_mix1;
; unsigned char RAW_DD_lt_rt_surround_mix2, RAW_DD_lt_rt_surround_mix3;
; unsigned char RAW_DD_lt_rt_surround_mix4, RAW_DD_lt_rt_surround_mix5;
; unsigned char RAW_DD_lt_rt_surround_mix6, RAW_DD_lt_rt_surround_mix7;
; unsigned char RAW_DD_lt_rt_surround_mix8;
; 
; unsigned char RAW_DD_lt_rt_center_mix, RAW_DD_lt_rt_center_mix1;
; unsigned char RAW_DD_lt_rt_center_mix2, RAW_DD_lt_rt_center_mix3;
; unsigned char RAW_DD_lt_rt_center_mix4, RAW_DD_lt_rt_center_mix5;
; unsigned char RAW_DD_lt_rt_center_mix6, RAW_DD_lt_rt_center_mix7;
; unsigned char RAW_DD_lt_rt_center_mix8;
; 
; unsigned char RAW_DD_stereo_downmix, RAW_DD_stereo_downmix1;
; unsigned char RAW_DD_stereo_downmix2, RAW_DD_stereo_downmix3;
; unsigned char RAW_DD_stereo_downmix4, RAW_DD_stereo_downmix5;
; unsigned char RAW_DD_stereo_downmix6, RAW_DD_stereo_downmix7;
; unsigned char RAW_DD_stereo_downmix8;
; 
; unsigned char RAW_DD_lo_ro_center_mix, RAW_DD_lo_ro_center_mix1;
; unsigned char RAW_DD_lo_ro_center_mix2, RAW_DD_lo_ro_center_mix3;
; unsigned char RAW_DD_lo_ro_center_mix4, RAW_DD_lo_ro_center_mix5;
; unsigned char RAW_DD_lo_ro_center_mix6, RAW_DD_lo_ro_center_mix7;
; unsigned char RAW_DD_lo_ro_center_mix8;
; 
; unsigned char RAW_DD_lo_ro_surround_mix, RAW_DD_lo_ro_surround_mix1;
; unsigned char RAW_DD_lo_ro_surround_mix2, RAW_DD_lo_ro_surround_mix3;
; unsigned char RAW_DD_lo_ro_surround_mix4, RAW_DD_lo_ro_surround_mix5;
; unsigned char RAW_DD_lo_ro_surround_mix6, RAW_DD_lo_ro_surround_mix7;
; unsigned char RAW_DD_lo_ro_surround_mix8;
; 
; unsigned char RAW_dynamic_range_gain, RAW_dynamic_range_gain1;
; unsigned char RAW_dynamic_range_gain2, RAW_dynamic_range_gain3;
; unsigned char RAW_dynamic_range_gain4, RAW_dynamic_range_gain5;
; unsigned char RAW_dynamic_range_gain6, RAW_dynamic_range_gain7;
; unsigned char RAW_dynamic_range_gain8;
; 
; unsigned char RAW_dynamic_range_gain_exist, RAW_dynamic_range_gain_exist1;
; unsigned char RAW_dynamic_range_gain_exist2, RAW_dynamic_range_gain_exist3;
; unsigned char RAW_dynamic_range_gain_exist4, RAW_dynamic_range_gain_exist5;
; unsigned char RAW_dynamic_range_gain_exist6, RAW_dynamic_range_gain_exist7;
; unsigned char RAW_dynamic_range_gain_exist8;
; 
; unsigned char RAW_compression_gain, RAW_compression_gain1;
; unsigned char RAW_compression_gain2, RAW_compression_gain3;
; unsigned char RAW_compression_gain4, RAW_compression_gain5;
; unsigned char RAW_compression_gain6, RAW_compression_gain7;
; unsigned char RAW_compression_gain8;
; 
; unsigned char RAW_compression_gain_exist8, RAW_compression_gain_exist1;
; unsigned char RAW_compression_gain_exist2, RAW_compression_gain_exist3;
; unsigned char RAW_compression_gain_exist4, RAW_compression_gain_exist5;
; unsigned char RAW_compression_gain_exist6, RAW_compression_gain_exist7;
; 
; unsigned char RAW_original_bitstream, RAW_original_bitstream1;
; unsigned char RAW_original_bitstream2, RAW_original_bitstream3;
; unsigned char RAW_original_bitstream4, RAW_original_bitstream5;
; unsigned char RAW_original_bitstream6, RAW_original_bitstream7;
; unsigned char RAW_original_bitstream8;
; 
; unsigned char RAW_copyright, RAW_copyright1;
; unsigned char RAW_copyright2, RAW_copyright3;
; unsigned char RAW_copyright4, RAW_copyright5;
; unsigned char RAW_copyright6, RAW_copyright7;
; unsigned char RAW_copyright8;
; 
; unsigned char RAW_DC_highpass_filter, RAW_DC_highpass_filter1;
; unsigned char RAW_DC_highpass_filter2, RAW_DC_highpass_filter3;
; unsigned char RAW_DC_highpass_filter4, RAW_DC_highpass_filter5;
; unsigned char RAW_DC_highpass_filter6, RAW_DC_highpass_filter7;
; unsigned char RAW_DC_highpass_filter8;
; 
; unsigned char RAW_bandwidth_lowpass_filter, RAW_bandwidth_lowpass_filter1;
; unsigned char RAW_bandwidth_lowpass_filter2, RAW_bandwidth_lowpass_filter3;
; unsigned char RAW_bandwidth_lowpass_filter4, RAW_bandwidth_lowpass_filter5;
; unsigned char RAW_bandwidth_lowpass_filter6, RAW_bandwidth_lowpass_filter7;
; unsigned char RAW_bandwidth_lowpass_filter8;
; 
; unsigned char RAW_LFE_lowpass_filter, RAW_LFE_lowpass_filter1;
; unsigned char RAW_LFE_lowpass_filter2, RAW_LFE_lowpass_filter3;
; unsigned char RAW_LFE_lowpass_filter4, RAW_LFE_lowpass_filter5;
; unsigned char RAW_LFE_lowpass_filter6, RAW_LFE_lowpass_filter7;
; unsigned char RAW_LFE_lowpass_filter8;
; 
; unsigned char RAW_surround_3db_attn, RAW_surround_3db_attn1;
; unsigned char RAW_surround_3db_attn2, RAW_surround_3db_attn3;
; unsigned char RAW_surround_3db_attn4, RAW_surround_3db_attn5;
; unsigned char RAW_surround_3db_attn6, RAW_surround_3db_attn7;
; unsigned char RAW_surround_3db_attn8;
; 
; unsigned char RAW_surround_90_phase_shift, RAW_surround_90_phase_shift1;
; unsigned char RAW_surround_90_phase_shift2, RAW_surround_90_phase_shift3;
; unsigned char RAW_surround_90_phase_shift4, RAW_surround_90_phase_shift5;
; unsigned char RAW_surround_90_phase_shift6, RAW_surround_90_phase_shift7;
; unsigned char RAW_surround_90_phase_shift8;
; 
; unsigned char RAW_begin_gain8_1, RAW_begin_gain1_1;
; unsigned char RAW_begin_gain2_1, RAW_begin_gain3_1;
; unsigned char RAW_begin_gain4_1, RAW_begin_gain5_1;
; unsigned char RAW_begin_gain6_1, RAW_begin_gain7_1;
; unsigned int begin_gain;
; 
; unsigned char RAW_begin_gain8_2, RAW_begin_gain1_2;
; unsigned char RAW_begin_gain2_2, RAW_begin_gain3_2;
; unsigned char RAW_begin_gain4_2, RAW_begin_gain5_2;
; unsigned char RAW_begin_gain6_2, RAW_begin_gain7_2;
; 
; unsigned char RAW_end_gain8_1, RAW_end_gain1_1;
; unsigned char RAW_end_gain2_1, RAW_end_gain3_1;
; unsigned char RAW_end_gain4_1, RAW_end_gain5_1;
; unsigned char RAW_end_gain6_1, RAW_end_gain7_1;
; unsigned int end_gain;
; 
; unsigned char RAW_end_gain8_2, RAW_end_gain1_2;
; unsigned char RAW_end_gain2_2, RAW_end_gain3_2;
; unsigned char RAW_end_gain4_2, RAW_end_gain5_2;
; unsigned char RAW_end_gain6_2, RAW_end_gain7_2;
; 
; unsigned char dolby_surround_mode, RAW_dolby_surround_mode1;
; unsigned char RAW_dolby_surround_mode2, RAW_dolby_surround_mode3;
; unsigned char RAW_dolby_surround_mode4, RAW_dolby_surround_mode5;
; unsigned char RAW_dolby_surround_mode6, RAW_dolby_surround_mode7;
; unsigned char RAW_dolby_surround_mode8;
; 
; unsigned char mixlevel;
; unsigned char frame_sync, frame_sync1, frame_sync2, buffer_full, receive_in;
; unsigned char buffer_count = 0;
; unsigned int loop_counter = 0;
; unsigned char extended_bitstream_request;
; 
; // Application Specific Declarations
; 
; unsigned char mix_channelsA_L[CHANNELS]; 
; unsigned char mix_channelsB_L[CHANNELS]; 
; unsigned char mix_channelsC_L[CHANNELS]; 
; unsigned char mix_channelsD_L[CHANNELS]; 
; unsigned char mix_channelsA_Ldata;
; unsigned char mix_channelsB_Ldata;
; unsigned char mix_channelsC_Ldata;
; unsigned char mix_channelsD_Ldata;
; 
; unsigned char mix_gainA[CHANNELS]; 
; unsigned char mix_gainB[CHANNELS]; 
; unsigned char mix_gainC[CHANNELS]; 
; unsigned char mix_gainD[CHANNELS]; 
; 
; unsigned char mix_gainA_R[CHANNELS]; 
; unsigned char mix_gainB_R[CHANNELS]; 
; unsigned char mix_gainC_R[CHANNELS]; 
; unsigned char mix_gainD_R[CHANNELS]; 
; 
; unsigned char mix_channelsA_R[CHANNELS]; 
; unsigned char mix_channelsB_R[CHANNELS]; 
; unsigned char mix_channelsC_R[CHANNELS]; 
; unsigned char mix_channelsD_R[CHANNELS]; 
; unsigned char mix_channelsA_Rdata;
; unsigned char mix_channelsB_Rdata;
; unsigned char mix_channelsC_Rdata;
; unsigned char mix_channelsD_Rdata;
; 
; 
; unsigned char pinput;
; unsigned char bit_depth = NOT_AVAILABLE;
; 
; /*******************************************************************/
; /*	These are declarations of the Subroutines 		 			   */
; /*	going to be used in the AMS8				   				   */
; /*******************************************************************/
; 
; void port_init(void);
; void initialization(void);
; void watchdog_init(void);
; void init_CS8416(void);
; void init_DOLBY_CAT552(void);
; void wait_ms(int time);
; void wait_us(int time);
; void uart0_init(void);
; void spi_init(void);
; 
; /* CS8416 function declarations */
; 
; void CS8416_write_ALL(unsigned char address, unsigned char data);  //this routine writes data to the audio receiver
; void CS8416_write1(unsigned char address, unsigned char data);  //this routine writes data to the audio receiver
; void CS8416_write2(unsigned char address, unsigned char data);  //this routine writes data to the audio receiver
; void CS8416_write3(unsigned char address, unsigned char data);  //this routine writes data to the audio receiver
; void CS8416_write4(unsigned char address, unsigned char data);  //this routine writes data to the audio receiver
; void CS8416_write5(unsigned char address, unsigned char data);  //this routine writes data to the audio receiver
; unsigned char CS8416_read1(unsigned char address); // this routine reads data from the audio receiver
; unsigned char CS8416_read2(unsigned char address); // this routine reads data from the audio receiver
; unsigned char CS8416_read3(unsigned char address); // this routine reads data from the audio receiver
; unsigned char CS8416_read4(unsigned char address); // this routine reads data from the audio receiver
; unsigned char CS8416_read5(unsigned char address); // this routine reads data from the audio receiver
; void CS8416_write_data(unsigned char data_out);		  // this routine is within CS8416_write-does actual bit manipulation
; unsigned char CS8416_read_data(void);					  // this routine is within CS8416_read-does actual bit manipulation
; void RESET_CS8416(void);		  				  // this routine resets the CS8416 when it reacquires lock
; void RESET_CS8416_REF(void);
; unsigned char CS8416_READ_LOCK_ALL(void);			  // this routine processes all the CS8416 reads
; unsigned char CS8416_READ_AUDIO_ALL(void);			  // this routine processes all the CS8416 reads
; void TRANSLATE_AUDIO_INPUT_TYPE(void);
; 
; 
; /* Dolby Cat No. 552 declarations */
; 
; unsigned char DOLBY_CAT552_read(void);			  // this routine reads the status from the DOLBY card
; unsigned char Dolby_error(unsigned char data);		// this routine translates the Dolby error
; 
; // SHARC Functions 
; 
; void init_SHARC(void);			   					// this routine takes the SHARC out of reset
; void RESET_SHARC(void);								// this routine resets the SHARC for x ms.
; 
; // these are the subroutines pertaining to the ALTERA
; 
; void altera_init(void);
; void ALTERA_IN_RESET(void);
; void ALTERA_IN_NORMAL_OPERATION(void);
; void CD_NOT_DETECTED_ALTERA_IN_RESET(void);
; void CD_DETECTED_ALTERA_IN_NORMAL_OPERATION(void);
; void CONFIGURE_ALTERA(void);
; void ALTERA_read_write(void);
; void LOAD_ALTERA(void);
; unsigned char ALTERA_read_write_data(unsigned char data_out);
; void TRANSLATE_RESET_VECTOR(unsigned char error1, unsigned char error2, unsigned char error3, unsigned char error4);
; unsigned char PROCESS_RESET_VECTOR(unsigned char data1, unsigned char mask);
; void RESET_VECTOR_init(void);
; void ALTERA_SORT(void);
; 
; // these are the subroutines pertaining to Metadata translation
; 
; void SPI_translation(void);
; void Metadata_translation(void);
; void Dolby_Frame_Rate_Conversion(void);
; void Dolby_Bitstream_Format_Conversion(void);
; void BLANK_DISPLAY(void);
; void Dolby_Program_Configuration_Conversion(void);
; void Dolby_Digital_Data_Rate_Conversion(void);
; void Dolby_Digital_Program_Configuration_Conversion(void);
; 
; void Dolby_Dialogue_Normalization_Conversion1(void);
; void Dolby_Dialogue_Normalization_Conversion2(void);
; void Dolby_Dialogue_Normalization_Conversion3(void);
; void Dolby_Dialogue_Normalization_Conversion4(void);
; void Dolby_Dialogue_Normalization_Conversion5(void);
; void Dolby_Dialogue_Normalization_Conversion6(void);
; void Dolby_Dialogue_Normalization_Conversion7(void);
; void Dolby_Dialogue_Normalization_Conversion8(void);
; 
; unsigned char Dolby_MixLevel_Conversion(unsigned char data);
; unsigned char Dolby_RoomType_Conversion(unsigned char data);
; unsigned char Dolby_SampleRate_Conversion(unsigned char data);
; 
; unsigned char Dolby_Lt_Rt_Surround_Conversion(unsigned char data);
; unsigned char Dolby_Lt_Rt_Center_Conversion(unsigned char data);
; unsigned char Dolby_Stereo_Downmix_Conversion(unsigned char data);
; unsigned char Dolby_Lo_Ro_Center_Conversion(unsigned char data);
; unsigned char Dolby_Lo_Ro_Surround_Conversion(unsigned char data);
; 
; unsigned char Dolby_Surround_Ex_Conversion(unsigned char data);
; unsigned char Dolby_Headphone_Conversion(unsigned char data);
; unsigned char AD_Converter_Conversion(unsigned char data);
; unsigned char Original_Bitstream_Conversion(unsigned char data);
; unsigned char Copyright_Conversion(unsigned char data);
; unsigned char DC_Highpass_Filter_Conversion(unsigned char data);
; unsigned char Bandwidth_Lowpass_Filter_Conversion(unsigned char data);
; unsigned char LFE_Lowpass_Filter_Conversion(unsigned char data);
; unsigned char Surround_3db_Attn_Conversion(unsigned char data);
; unsigned char Surround_Phase_Shift_Conversion(unsigned char data);
; unsigned char Dynamic_Range_Gain_Conversion(unsigned char data);
; unsigned char Compression_Gain_Conversion(unsigned char data);
; unsigned char Center_Mixlevel_Conversion(unsigned char data);
; unsigned char Surround_Mixlevel_Conversion(unsigned char data);
; unsigned char Dolby_Bitstream_Conversion(unsigned char data);
; unsigned char Dolby_Surround_Conversion(unsigned char data);
; unsigned char RF_Overmodulation_Conversion(unsigned char data);
; unsigned int Begin_Gain_Conversion(unsigned char data1, unsigned char data2);
; unsigned int End_Gain_Conversion(unsigned char data1, unsigned char data2);
; 
; // these are the subroutines pertaining to the UART
; 
; void uart0_init(void);
; void UART0_setup(void);
; void UART0_transmit_counter(void);
; void UART0_transmit(unsigned char data);
; void UART0_translate(unsigned char *data_buffer);
; unsigned char UART0_receive(void);
; void UART0_flush(void);
; void UART0_receive_buffer(unsigned char data);
; void UART0_RX_RESET(void);
; void UART0_disable(void);
; void UART0_enable(void);
; 
; void uart1_init(void);
; void UART1_transmit(unsigned char data);
; unsigned char UART1_receive(void);
; 
; unsigned char INVERT_DATA(unsigned char data);
; unsigned char ISOLATE_INPUT_STATUS(unsigned char data);
; 
; void SAVE_MIX_IN_EEPROM(void);
; void RECALL_MIX_FROM_EEPROM(void);
; unsigned char RECALL(unsigned char offset);
; void SAVE(unsigned char data1, unsigned char data2, unsigned char *data3, unsigned char *data4);
; 
; void DATA_initialization(void);
; void SAVE_MODE_IN_EEPROM(void);
; void RECALL_MODE_FROM_EEPROM(void);
; void SAVE_DATA(unsigned char address1, unsigned char data1);
; 
; void SPI_control(void);
; void SPI_disable(void);
; void SPI_enable(void);
; 
; /****************************************************************/
; /*	This section for initialization and useful subroutines  	*/
; /****************************************************************/
; void wait_ms(int time)
; {
	xjmp L3
L2:
	.dbline 774
; 	int i;
; 	
; 	while(time){
	.dbline 775
; 	 		  for(i=0;i<100;i++)
	clr R20
	clr R21
L5:
	.dbline 776
	wdr
L6:
	.dbline 775
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 775
	cpi R20,100
	ldi R30,0
	cpc R21,R30
	brlt L5
	.dbline 778
	subi R16,1
	sbci R17,0
	.dbline 779
L3:
	.dbline 774
	cpi R16,0
	cpc R16,R17
	brne L2
X0:
	.dbline -2
L1:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r i 20 I
	.dbsym r time 16 I
	.dbend
	.dbfunc e wait_us _wait_us fV
;              i -> R20,R21
;           time -> R16,R17
	.even
_wait_us::
	xcall push_gset1
	.dbline -1
	.dbline 784
; 			  	  WDR();		  // this loop equals one ms
; 	 		  
; 			  --time;
; 			  }
; 			  
; }	 
; /*************************************************************/
; void wait_us(int time)
; {
	xjmp L11
L10:
	.dbline 787
; 	int i;
; 	
; 	while(time){
	.dbline 788
; 	 		  for(i=0;i<=1;i++)
	clr R20
	clr R21
L13:
	.dbline 789
	wdr
L14:
	.dbline 788
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 788
	ldi R24,1
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge L13
	.dbline 791
	subi R16,1
	sbci R17,0
	.dbline 792
L11:
	.dbline 787
	cpi R16,0
	cpc R16,R17
	brne L10
X1:
	.dbline -2
L9:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r i 20 I
	.dbsym r time 16 I
	.dbend
	.dbfunc e initialization _initialization fV
	.even
_initialization::
	.dbline -1
	.dbline 798
; 			  	  WDR();		  // this loop equals one us
; 	 		  
; 			  --time;
; 			  }
; 			  
; }	 		
; /**************************************************************/
; //call this routine to initialise all peripherals
; void initialization(void)
; {
	.dbline 801
;  //stop errant interrupts until set up
; 
;  CLI(); 	   			  //disable all interrupts
	cli
	.dbline 802
;  XDIV  = 0x00; 			  //xtal divider
	clr R2
	out 0x3c,R2
	.dbline 803
;  XMCRA = 0x00; 			  //external memory
	sts 109,R2
	.dbline 804
;  port_init();
	xcall _port_init
	.dbline 805
;  spi_init();
	xcall _spi_init
	.dbline 806
;  watchdog_init();
	xcall _watchdog_init
	.dbline 807
;  uart0_init();
	xcall _uart0_init
	.dbline 808
;  uart1_init();
	xcall _uart1_init
	.dbline 810
;  
;  MCUCR = 0x00;
	clr R2
	out 0x35,R2
	.dbline 811
;  MCUCSR = 0x00;	 		  //JTAG enabled
	out 0x34,R2
	.dbline 812
;  EICRA = 0x00; 	 		  //extended ext ints
	sts 106,R2
	.dbline 813
;  EICRB = 0x00; 			  //extended ext ints
	out 0x3a,R2
	.dbline 814
;  EIMSK = 0x00;
	out 0x39,R2
	.dbline 815
;  TIMSK = 0x00; 			  //timer interrupt sources
	out 0x37,R2
	.dbline 816
;  ETIMSK = 0x00; 		  //extended timer interrupt sources
	sts 125,R2
	.dbline 817
;  SEI();   				  //re-enable interrupts
	sei
	.dbline -2
L17:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e port_init _port_init fV
	.even
_port_init::
	.dbline -1
	.dbline 825
; 
;  //all peripherals are now initialised
; }
; /*********************************************************************/
; // in the data direction registers 1 = output, 0 = input
; 
; void port_init(void)
; {
	.dbline 826
;  PORTA = 0xFF;
	ldi R24,255
	out 0x1b,R24
	.dbline 827
;  DDRA  = 0xF0;
	ldi R24,240
	out 0x1a,R24
	.dbline 828
;  PORTB = 0xF4;
	ldi R24,244
	out 0x18,R24
	.dbline 829
;  DDRB  = 0xFB;
	ldi R24,251
	out 0x17,R24
	.dbline 830
;  PORTC = 0xBF; //m103 output only
	ldi R24,191
	out 0x15,R24
	.dbline 831
;  DDRC  = 0xEF;
	ldi R24,239
	out 0x14,R24
	.dbline 832
;  PORTD = 0xFF;
	ldi R24,255
	out 0x12,R24
	.dbline 833
;  DDRD  = 0xBF;
	ldi R24,191
	out 0x11,R24
	.dbline 834
;  PORTE = 0xAF;
	ldi R24,175
	out 0x3,R24
	.dbline 835
;  DDRE  = 0x47;
	ldi R24,71
	out 0x2,R24
	.dbline 836
;  PORTF = 0xFF;
	ldi R24,255
	sts 98,R24
	.dbline 837
;  DDRF  = 0xFC;
	ldi R24,252
	sts 97,R24
	.dbline 838
;  PORTG = 0x1B;
	ldi R24,27
	sts 101,R24
	.dbline 839
;  DDRG  = 0xFF;
	ldi R24,255
	sts 100,R24
	.dbline -2
L18:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e watchdog_init _watchdog_init fV
	.even
_watchdog_init::
	.dbline -1
	.dbline 846
;  
; }
; /******************************************************************/
; //Watchdog initialisation
; // prescale: 16K cycles
; void watchdog_init(void)
; {
	.dbline 847
;  WDR(); //this prevents a timout on enabling
	wdr
	.dbline 848
;  WDTCR = 0x08; //WATCHDOG ENABLED - dont forget to issue WDRs
	ldi R24,8
	out 0x21,R24
	.dbline -2
L19:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e spi_init _spi_init fV
	.even
_spi_init::
	.dbline -1
	.dbline 854
; }
; /*******************************************************************/
; //SPI initialisation
; // clock rate: 1228799hz
; void spi_init(void)
; {
	.dbline 855
;  SPCR = 0xCC; //setup SPI
	ldi R24,204
	out 0xd,R24
	.dbline 856
;  SPSR = 0x00; //setup SPI
	clr R2
	out 0xe,R2
	.dbline -2
L20:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e SPI_control _SPI_control fV
	.even
_SPI_control::
	.dbline -1
	.dbline 860
; }
; /*****************************************************************/
; void SPI_control(void)
; {
	.dbline 861
;  if (buffer_count >= SPI_BUFFER_CONSTANT){
	lds R24,_buffer_count
	cpi R24,12
	brlo L22
	.dbline 861
	.dbline 862
;  	SPI_disable();
	xcall _SPI_disable
	.dbline 863
; 	}
	xjmp L23
L22:
	.dbline 864
;  else if (loop_counter == LOOP_CONSTANT){
	lds R24,_loop_counter
	lds R25,_loop_counter+1
	cpi R24,176
	ldi R30,4
	cpc R25,R30
	brne L24
	.dbline 864
	.dbline 865
; 	SPI_enable();
	xcall _SPI_enable
	.dbline 866
; 	}
	xjmp L25
L24:
	.dbline 868
;  else
;   	loop_counter++;
	lds R24,_loop_counter
	lds R25,_loop_counter+1
	adiw R24,1
	sts _loop_counter+1,R25
	sts _loop_counter,R24
L25:
L23:
	.dbline -2
L21:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e SPI_disable _SPI_disable fV
	.even
_SPI_disable::
	.dbline -1
	.dbline 873
; 	
; }
; 	
; void SPI_disable(void)
; {
	.dbline 874
;  SPCR &= ~0x80;		  // disable the SPI interrupt
	cbi 0xd,7
	.dbline 875
;  buffer_full = NO;
	clr R2
	sts _buffer_full,R2
	.dbline 876
;  loop_counter = 0;
	clr R3
	sts _loop_counter+1,R3
	sts _loop_counter,R2
	.dbline 877
;  buffer_count = 0;
	sts _buffer_count,R2
	.dbline -2
L26:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e SPI_enable _SPI_enable fV
	.even
_SPI_enable::
	.dbline -1
	.dbline 881
; }
; 
; void SPI_enable(void)
; {
	.dbline 882
;  SPCR |= 0x80;		 // enable the SPI interrupt
	sbi 0xd,7
	.dbline 883
;  buffer_full = NO;
	clr R2
	sts _buffer_full,R2
	.dbline 884
;  loop_counter = 0;
	clr R3
	sts _loop_counter+1,R3
	sts _loop_counter,R2
	.dbline -2
L27:
	.dbline 0 ; func end
	ret
	.dbend
	.area vector(rom, abs)
	.org 68
	jmp _spi_stc_isr
	.area text(rom, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbfunc e spi_stc_isr _spi_stc_isr fV
	.even
_spi_stc_isr::
	st -y,R2
	st -y,R24
	st -y,R25
	st -y,R30
	st -y,R31
	in R2,0x3f
	st -y,R2
	.dbline -1
	.dbline 889
; }
; /*****************************************************************/
; #pragma interrupt_handler spi_stc_isr:18
; void spi_stc_isr(void)
; {
	.dbline 893
;  
;  //byte in SPDR has been sent/received
; 
;  if (frame_sync == NO){
	lds R2,_frame_sync
	tst R2
	brne L29
	.dbline 893
	.dbline 894
;  	frame_sync2 = frame_sync1;		  		//move the previous byte to the MSByte
	lds R2,_frame_sync1
	sts _frame_sync2,R2
	.dbline 895
; 	frame_sync1 = SPDR;						//move the new byte to the LSByte
	in R2,0xf
	sts _frame_sync1,R2
	.dbline 897
; 	
; 	if (frame_sync2 == 0x02 && frame_sync1 == 0xCF){
	lds R24,_frame_sync2
	cpi R24,2
	brne L30
	mov R24,R2
	cpi R24,207
	brne L30
	.dbline 897
	.dbline 898
; 	   frame_sync = YES;	   			   //if frame sync has been received, put the rest of data in the array
	ldi R24,1
	sts _frame_sync,R24
	.dbline 899
; 	   receive_in = 0;					   //reset index
	clr R2
	sts _receive_in,R2
	.dbline 900
; 	   }
	.dbline 901
; 	 }   
	xjmp L30
L29:
	.dbline 903
;  
;  else if (frame_sync == YES){
	lds R24,_frame_sync
	cpi R24,1
	brne L33
	.dbline 903
	.dbline 904
;  	if (receive_in < 134){
	lds R24,_receive_in
	cpi R24,134
	brsh L35
	.dbline 904
	.dbline 905
; 	   SPI_data_buffer[receive_in] = SPDR;		//if frame sync has been received load buffer
	ldi R24,<_SPI_data_buffer
	ldi R25,>_SPI_data_buffer
	lds R30,_receive_in
	clr R31
	add R30,R24
	adc R31,R25
	in R2,0xf
	std z+0,R2
	.dbline 906
; 	   receive_in++;				  			//increment index
	lds R24,_receive_in
	subi R24,255    ; addi 1
	sts _receive_in,R24
	.dbline 907
; 	   }
	xjmp L36
L35:
	.dbline 908
; 	else{
	.dbline 909
; 	   SPI_data_buffer[135] = SPDR;				//if frame sync has been received load buffer
	in R2,0xf
	sts _SPI_data_buffer+135,R2
	.dbline 910
; 	   frame_sync = NO;		  					//look for next frame sync
	clr R2
	sts _frame_sync,R2
	.dbline 911
; 	   buffer_full = YES;						//buffer is full, allow for translation
	ldi R24,1
	sts _buffer_full,R24
	.dbline 912
; 	   }
L36:
	.dbline 913
; 	}
L33:
L30:
	.dbline -2
L28:
	ld R2,y+
	out 0x3f,R2
	ld R31,y+
	ld R30,y+
	ld R25,y+
	ld R24,y+
	ld R2,y+
	.dbline 0 ; func end
	reti
	.dbend
	.dbfunc e uart0_init _uart0_init fV
	.even
_uart0_init::
	.dbline -1
	.dbline 924
; 
; }
; /***************************************************************/
; //UART0 initialisation
; // desired baud rate: 9600
; // actual: baud rate:9600 (0.0%)
; // char size: 8 bit
; // parity: Disabled
; 
; void uart0_init(void)
; {
	.dbline 925
;  UCSR0B = 0x00; 	 //disable while setting baud rate
	clr R2
	out 0xa,R2
	.dbline 926
;  UCSR0A = 0x00;
	out 0xb,R2
	.dbline 927
;  UCSR0C = 0x06;
	ldi R24,6
	sts 149,R24
	.dbline 928
;  UBRR0L = 0x1F; 	 //set baud rate lo
	ldi R24,31
	out 0x9,R24
	.dbline 929
;  UBRR0H = 0x00; 	 //set baud rate hi
	sts 144,R2
	.dbline 930
;  UCSR0B = 0x98;
	ldi R24,152
	out 0xa,R24
	.dbline 932
; 
;  PORTF |= 0x08; 	 //set U10 to be TX
	lds R24,98
	ori R24,8
	sts 98,R24
	.dbline 933
;  PORTF &= ~0x04; 	 //set U8 to be RX
	lds R24,98
	andi R24,251
	sts 98,R24
	.dbline -2
L38:
	.dbline 0 ; func end
	ret
	.dbend
	.area vector(rom, abs)
	.org 72
	jmp _uart0_rx_isr
	.area text(rom, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
	.dbfunc e uart0_rx_isr _uart0_rx_isr fV
	.even
_uart0_rx_isr::
	st -y,R2
	st -y,R24
	st -y,R25
	st -y,R30
	st -y,R31
	in R2,0x3f
	st -y,R2
	.dbline -1
	.dbline 939
;  
; }
; 
; #pragma interrupt_handler uart0_rx_isr:19
; void uart0_rx_isr(void)
; {
	.dbline 940
;   uart_rx_data0 = UDR0;
	in R2,0xc
	sts _uart_rx_data0,R2
	.dbline 942
;  
;   uart_new_data_sorted0++;
	lds R24,_uart_new_data_sorted0
	subi R24,255    ; addi 1
	sts _uart_new_data_sorted0,R24
	.dbline 943
;   if (uart_rx_index0 == UART_RECEIVE_BUFFER){
	lds R24,_uart_rx_index0
	cpi R24,255
	brne L40
	.dbline 943
	.dbline 944
;  	   uart_rx_index0 = 0;
	clr R2
	sts _uart_rx_index0,R2
	.dbline 945
; 	   uart_rx_buffer0[uart_rx_index0] = uart_rx_data0;
	ldi R24,<_uart_rx_buffer0
	ldi R25,>_uart_rx_buffer0
	mov R30,R2
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_uart_rx_data0
	std z+0,R2
	.dbline 946
; 	   }
	xjmp L41
L40:
	.dbline 947
	.dbline 948
	lds R24,_uart_rx_index0
	subi R24,255    ; addi 1
	sts _uart_rx_index0,R24
	.dbline 949
	ldi R24,<_uart_rx_buffer0
	ldi R25,>_uart_rx_buffer0
	lds R30,_uart_rx_index0
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_uart_rx_data0
	std z+0,R2
	.dbline 950
L41:
	.dbline -2
L39:
	ld R2,y+
	out 0x3f,R2
	ld R31,y+
	ld R30,y+
	ld R25,y+
	ld R24,y+
	ld R2,y+
	.dbline 0 ; func end
	reti
	.dbend
	.dbfunc e UART0_disable _UART0_disable fV
	.even
_UART0_disable::
	.dbline -1
	.dbline 954
;  	else{
;  	   uart_rx_index0++;
; 	   uart_rx_buffer0[uart_rx_index0] = uart_rx_data0;
; 	   }
; }
; 
; void UART0_disable(void)
; {
	.dbline 955
;   UCSR0B &= ~0x80;
	cbi 0xa,7
	.dbline -2
L42:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART0_enable _UART0_enable fV
	.even
_UART0_enable::
	.dbline -1
	.dbline 959
; }
; 
; void UART0_enable(void)
; {
	.dbline 960
;   UCSR0B |= 0x80;
	sbi 0xa,7
	.dbline -2
L43:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e uart1_init _uart1_init fV
	.even
_uart1_init::
	.dbline -1
	.dbline 970
; }
; /***************************************************************/
; //UART1 initialisation
; // desired baud rate: 9600
; // actual: baud rate:9600 (0.0%)
; // char size: 8 bit
; // parity: Disabled
; 
; void uart1_init(void)
; {
	.dbline 971
;  UCSR1B = 0x00; 	 //disable while setting baud rate
	clr R2
	sts 154,R2
	.dbline 972
;  UCSR1A = 0x00;
	sts 155,R2
	.dbline 973
;  UCSR1C = 0x06;
	ldi R24,6
	sts 157,R24
	.dbline 974
;  UBRR1L = 0x1F; 	 //set baud rate lo
	ldi R24,31
	sts 153,R24
	.dbline 975
;  UBRR1H = 0x00; 	 //set baud rate hi
	sts 152,R2
	.dbline 976
;  UCSR1B = 0x18;
	ldi R24,24
	sts 154,R24
	.dbline 978
; 
;  PORTD |= 0x20; 	 //set U10 to be TX
	sbi 0x12,5
	.dbline 979
;  PORTD &= ~0x10; 	 //set U8 to be RX
	cbi 0x12,4
	.dbline -2
L44:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART0_setup _UART0_setup fV
	.even
_UART0_setup::
	.dbline -1
	.dbline 987
;  
; }
; 
; /*************************************************************/
; /* 			This section is for the UART					 */
; /*************************************************************/
; void UART0_setup(void)
; {
	.dbline 988
;  NOP();
	nop
	.dbline -2
L45:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART0_transmit_counter _UART0_transmit_counter fV
	.even
_UART0_transmit_counter::
	.dbline -1
	.dbline 992
; }
; /***************************************************************/
; void UART0_transmit_counter(void)
; {
	.dbline 993
;  	if (transmit_counter0 != Transmit_Counter)
	lds R24,_transmit_counter0
	cpi R24,8
	breq L47
	.dbline 994
; 	   transmit_counter0++;
	subi R24,255    ; addi 1
	sts _transmit_counter0,R24
	xjmp L48
L47:
	.dbline 995
; 	else{
	.dbline 996
; 	   transmit_counter0 = 0;	   //start the transmit counter
	clr R2
	sts _transmit_counter0,R2
	.dbline 997
; 	   if (uart_tx_data0 == 0){
	lds R2,_uart_tx_data0
	tst R2
	brne L49
	.dbline 997
	.dbline 998
; 	   	  UART0_transmit(POUND);
	ldi R16,35
	xcall _UART0_transmit
	.dbline 999
; 		  }
	xjmp L50
L49:
	.dbline 1000
; 	   else if (uart_tx_data0 == 1){
	lds R24,_uart_tx_data0
	cpi R24,1
	brne L51
	.dbline 1000
	.dbline 1001
; 		  UART0_transmit(chA);
	ldi R16,65
	xcall _UART0_transmit
	.dbline 1002
; 		  }
	xjmp L52
L51:
	.dbline 1003
; 	   else if (uart_tx_data0 == 2){
	lds R24,_uart_tx_data0
	cpi R24,2
	brne L53
	.dbline 1003
	.dbline 1004
; 		  UART0_transmit(Dformat);
	lds R16,_Dformat
	xcall _UART0_transmit
	.dbline 1005
; 		  }
	xjmp L54
L53:
	.dbline 1006
; 	   else if (uart_tx_data0 == 3){
	lds R24,_uart_tx_data0
	cpi R24,3
	brne L55
	.dbline 1006
	.dbline 1007
; 	   	  UART0_transmit(chB);
	ldi R16,66
	xcall _UART0_transmit
	.dbline 1008
; 		  }
	xjmp L56
L55:
	.dbline 1009
; 	   else if (uart_tx_data0 == 4){
	lds R24,_uart_tx_data0
	cpi R24,4
	brne L57
	.dbline 1009
	.dbline 1010
; 	   	  UART0_transmit(configuration);
	lds R16,_configuration
	xcall _UART0_transmit
	.dbline 1011
; 		  }
	xjmp L58
L57:
	.dbline 1012
; 	   else if (uart_tx_data0 == 5){
	lds R24,_uart_tx_data0
	cpi R24,5
	brne L59
	.dbline 1012
	.dbline 1013
; 	   	  UART0_transmit(chC);	  
	ldi R16,67
	xcall _UART0_transmit
	.dbline 1014
; 		  }
	xjmp L60
L59:
	.dbline 1015
; 	   else if (uart_tx_data0 == 6){
	lds R24,_uart_tx_data0
	cpi R24,6
	brne L61
	.dbline 1015
	.dbline 1016
; 	   	  UART0_transmit(ProgramNumber);
	lds R16,_ProgramNumber
	xcall _UART0_transmit
	.dbline 1017
; 		  }
	xjmp L62
L61:
	.dbline 1018
; 	   else if (uart_tx_data0 == 7){
	lds R24,_uart_tx_data0
	cpi R24,7
	brne L63
	.dbline 1018
	.dbline 1019
; 	   	  UART0_transmit(dialnorm);
	lds R16,_dialnorm
	xcall _UART0_transmit
	.dbline 1020
; 		  }
	xjmp L64
L63:
	.dbline 1021
; 	   else if (uart_tx_data0 == 8){
	lds R24,_uart_tx_data0
	cpi R24,8
	brne L65
	.dbline 1021
	.dbline 1022
; 	   	  UART0_transmit(chD);
	ldi R16,68
	xcall _UART0_transmit
	.dbline 1023
; 		  }
	xjmp L66
L65:
	.dbline 1024
; 	   else if (uart_tx_data0 == 9){
	lds R24,_uart_tx_data0
	cpi R24,9
	brne L67
	.dbline 1024
	.dbline 1025
; 	   	  UART0_transmit(mixlevel);
	lds R16,_mixlevel
	xcall _UART0_transmit
	.dbline 1026
; 		  }
	xjmp L68
L67:
	.dbline 1027
; 	   else if (uart_tx_data0 == 10){
	lds R24,_uart_tx_data0
	cpi R24,10
	brne L69
	.dbline 1027
	.dbline 1028
; 	   	  UART0_transmit(chR);
	ldi R16,82
	xcall _UART0_transmit
	.dbline 1029
; 		  }
	xjmp L70
L69:
	.dbline 1030
; 	   else if (uart_tx_data0 == 11){
	lds R24,_uart_tx_data0
	cpi R24,11
	brne L71
	.dbline 1030
	.dbline 1031
; 	   	  UART0_transmit(frame_rate);
	lds R16,_frame_rate
	xcall _UART0_transmit
	.dbline 1032
; 		  }
	xjmp L72
L71:
	.dbline 1033
; 	   else if (uart_tx_data0 == 12){
	lds R24,_uart_tx_data0
	cpi R24,12
	brne L73
	.dbline 1033
	.dbline 1034
; 	   	  UART0_transmit(chT);
	ldi R16,84
	xcall _UART0_transmit
	.dbline 1035
; 		  }
	xjmp L74
L73:
	.dbline 1036
; 	   else if (uart_tx_data0 == 13){
	lds R24,_uart_tx_data0
	cpi R24,13
	brne L75
	.dbline 1036
	.dbline 1037
; 	   	  UART0_transmit(data_rate);
	lds R16,_data_rate
	xcall _UART0_transmit
	.dbline 1038
; 		  }
	xjmp L76
L75:
	.dbline 1039
; 	   else if (uart_tx_data0 == 14){
	lds R24,_uart_tx_data0
	cpi R24,14
	brne L77
	.dbline 1039
	.dbline 1040
; 	   	  UART0_transmit(chX);
	ldi R16,88
	xcall _UART0_transmit
	.dbline 1041
; 	   	  }
	xjmp L78
L77:
	.dbline 1042
; 	   else if (uart_tx_data0 == 15){
	lds R24,_uart_tx_data0
	cpi R24,15
	brne L79
	.dbline 1042
	.dbline 1043
; 	   	  UART0_transmit(extended_bitstream_request);
	lds R16,_extended_bitstream_request
	xcall _UART0_transmit
	.dbline 1044
; 		  }
	xjmp L80
L79:
	.dbline 1045
; 	   else if (uart_tx_data0 == 16){
	lds R24,_uart_tx_data0
	cpi R24,16
	breq X2
	xjmp L81
X2:
	.dbline 1045
	.dbline 1046
; 	   	  if (extended_bitstream_request == chA)
	lds R24,_extended_bitstream_request
	cpi R24,65
	brne L83
	.dbline 1047
; 		  	 UART0_transmit(dolby_bitstream_mode);
	lds R16,_dolby_bitstream_mode
	xcall _UART0_transmit
	xjmp L82
L83:
	.dbline 1048
; 		  else if (extended_bitstream_request == chB)
	lds R24,_extended_bitstream_request
	cpi R24,66
	brne L85
	.dbline 1049
; 		  	 UART0_transmit(dolby_surround_mode);
	lds R16,_dolby_surround_mode
	xcall _UART0_transmit
	xjmp L82
L85:
	.dbline 1050
; 		  else if (extended_bitstream_request == chC)
	lds R24,_extended_bitstream_request
	cpi R24,67
	brne L87
	.dbline 1051
; 		  	 UART0_transmit(center_mixlevel);
	lds R16,_center_mixlevel
	xcall _UART0_transmit
	xjmp L82
L87:
	.dbline 1052
; 		  else if (extended_bitstream_request == chD)
	lds R24,_extended_bitstream_request
	cpi R24,68
	brne L89
	.dbline 1053
; 		  	 UART0_transmit(surround_mixlevel);
	lds R16,_surround_mixlevel
	xcall _UART0_transmit
	xjmp L82
L89:
	.dbline 1054
; 		  else if (extended_bitstream_request == chE)
	lds R24,_extended_bitstream_request
	cpi R24,69
	brne L91
	.dbline 1055
; 		  	 UART0_transmit(rf_overmodulation);
	lds R16,_rf_overmodulation
	xcall _UART0_transmit
	xjmp L82
L91:
	.dbline 1056
; 		  else if (extended_bitstream_request == chF)
	lds R24,_extended_bitstream_request
	cpi R24,70
	brne L93
	.dbline 1057
; 		  	 UART0_transmit(begin_gain);
	lds R16,_begin_gain
	xcall _UART0_transmit
	xjmp L82
L93:
	.dbline 1058
; 		  else if (extended_bitstream_request == chG)
	lds R24,_extended_bitstream_request
	cpi R24,71
	brne L95
	.dbline 1059
; 		  	 UART0_transmit(end_gain);
	lds R16,_end_gain
	xcall _UART0_transmit
	xjmp L82
L95:
	.dbline 1060
; 		  else if (extended_bitstream_request == chH)
	lds R24,_extended_bitstream_request
	cpi R24,72
	brne L97
	.dbline 1061
; 		  	 UART0_transmit(room_type);
	lds R16,_room_type
	xcall _UART0_transmit
	xjmp L82
L97:
	.dbline 1062
; 		  else if (extended_bitstream_request == chI)
	lds R24,_extended_bitstream_request
	cpi R24,73
	brne L99
	.dbline 1063
; 		  	 UART0_transmit(dolby_samplerate);
	lds R16,_dolby_samplerate
	xcall _UART0_transmit
	xjmp L82
L99:
	.dbline 1064
; 		  else if (extended_bitstream_request == chJ)
	lds R24,_extended_bitstream_request
	cpi R24,74
	brne L101
	.dbline 1065
; 		  	 UART0_transmit(bit_depth);
	lds R16,_bit_depth
	xcall _UART0_transmit
	xjmp L82
L101:
	.dbline 1067
; 		  else
; 		  	 UART0_transmit(NOT_AVAILABLE);
	ldi R16,255
	xcall _UART0_transmit
	.dbline 1068
; 		  }
	xjmp L82
L81:
	.dbline 1069
; 	   else if (uart_tx_data0 == 17){
	lds R24,_uart_tx_data0
	cpi R24,17
	brne L103
	.dbline 1069
	.dbline 1070
; 	   	  UART0_transmit(DOLLAR);
	ldi R16,36
	xcall _UART0_transmit
	.dbline 1071
; 		  }
	xjmp L104
L103:
	.dbline 1074
; 	   //else if (uart_tx_data0 == 9){
; 	   else
; 	   	  uart_tx_data0 = 0;
	clr R2
	sts _uart_tx_data0,R2
L104:
L82:
L80:
L78:
L76:
L74:
L72:
L70:
L68:
L66:
L64:
L62:
L60:
L58:
L56:
L54:
L52:
L50:
	.dbline 1076
L48:
	.dbline -2
L46:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART0_receive _UART0_receive fc
;          dummy -> R22
;              i -> R20
	.even
_UART0_receive::
	xcall push_gset2
	.dbline -1
	.dbline 1080
; 		  //}
; 	   }
; }
; /****************************************************************/
; unsigned char UART0_receive(void)
; {
	.dbline 1085
;  unsigned char i;
;  unsigned char dummy;
;  
; 	/* wait for data to be recieved */
; 	if ((UCSR0A & 0x80) != 0){	//RXC0 is bit 7
	sbis 0xb,7
	rjmp L106
	.dbline 1085
	.dbline 1087
; 		/* get and return received data from buffer */
; 		if ((UCSR0A & 0x1C) == 0){ //Checking for Parity, Framing and Buffer Errors
	in R24,0xb
	andi R24,28
	brne L108
	.dbline 1087
	.dbline 1088
; 		   i = UDR0;
	in R20,0xc
	.dbline 1089
; 		   uart_received0++;
	lds R24,_uart_received0
	subi R24,255    ; addi 1
	sts _uart_received0,R24
	.dbline 1090
; 		   }
	xjmp L109
L108:
	.dbline 1091
; 		else{
	.dbline 1092
; 			dummy = UDR0;
	in R22,0xc
	.dbline 1093
; 			UART0_RX_RESET();			//restart UART0 receiver
	xcall _UART0_RX_RESET
	.dbline 1094
; 			}
L109:
	.dbline 1095
; 	}
L106:
	.dbline 1096
;  return i;
	mov R16,R20
	.dbline -2
L105:
	xcall pop_gset2
	.dbline 0 ; func end
	ret
	.dbsym r dummy 22 c
	.dbsym r i 20 c
	.dbend
	.dbfunc e UART0_RX_RESET _UART0_RX_RESET fV
	.even
_UART0_RX_RESET::
	.dbline -1
	.dbline 1100
; }
; /****************************************************************/
; void UART0_RX_RESET(void)
; {
	.dbline 1101
;  UCSR0B &= ~0x10;			//disable RXEN
	cbi 0xa,4
	.dbline 1102
;  wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 1103
;  UCSR0B |= 0x10;			//enable RXEN
	sbi 0xa,4
	.dbline -2
L110:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART0_transmit _UART0_transmit fV
;           data -> R16
	.even
_UART0_transmit::
	.dbline -1
	.dbline 1107
	.dbline 1108
	sbis 0xb,5
	rjmp L112
	.dbline 1108
	.dbline 1109
	out 0xc,R16
	.dbline 1110
	lds R24,_uart_tx_data0
	subi R24,255    ; addi 1
	sts _uart_tx_data0,R24
	.dbline 1111
L112:
	.dbline -2
L111:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e UART0_receive_buffer _UART0_receive_buffer fV
;           data -> R16
	.even
_UART0_receive_buffer::
	.dbline -1
	.dbline 1115
; }		
; /****************************************************************/
; void UART0_transmit(unsigned char data)
; {
;  if ((UCSR0A & 0x20) != 0){	  // UDRE0 is bit 5, buffer is empty?
; 	UDR0 = data;
; 	uart_tx_data0++;
; 	}
; }
; /*************************************************************/
; void UART0_receive_buffer(unsigned char data)
; {
	.dbline 1116
;  if (uart_received0 != 0){
	lds R2,_uart_received0
	tst R2
	breq L115
	.dbline 1116
	.dbline 1117
;  	uart_received0--;
	mov R24,R2
	subi R24,1
	sts _uart_received0,R24
	.dbline 1118
; 	uart_new_data_sorted0++;
	lds R24,_uart_new_data_sorted0
	subi R24,255    ; addi 1
	sts _uart_new_data_sorted0,R24
	.dbline 1119
;  	if (uart_rx_index0 == UART_RECEIVE_BUFFER){
	lds R24,_uart_rx_index0
	cpi R24,255
	brne L117
	.dbline 1119
	.dbline 1120
;  	   uart_rx_index0 = 0;
	clr R2
	sts _uart_rx_index0,R2
	.dbline 1121
; 	   uart_rx_buffer0[uart_rx_index0] = data;
	ldi R24,<_uart_rx_buffer0
	ldi R25,>_uart_rx_buffer0
	mov R30,R2
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 1122
; 	   }
	xjmp L118
L117:
	.dbline 1123
;  	else{
	.dbline 1124
;  	   uart_rx_index0++;
	lds R24,_uart_rx_index0
	subi R24,255    ; addi 1
	sts _uart_rx_index0,R24
	.dbline 1125
; 	   uart_rx_buffer0[uart_rx_index0] = data;
	ldi R24,<_uart_rx_buffer0
	ldi R25,>_uart_rx_buffer0
	lds R30,_uart_rx_index0
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 1126
; 	   }
L118:
	.dbline 1127
L115:
	.dbline -2
L114:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e UART0_translate _UART0_translate fV
;         index2 -> R22
;              i -> R20
;    data_buffer -> R10,R11
	.even
_UART0_translate::
	xcall push_gset3
	movw R10,R16
	.dbline -1
	.dbline 1131
; 	}
; }
; /*************************************************************/
; void UART0_translate(unsigned char *data_buffer)
; {
	.dbline 1132
;   unsigned char index2=0;
	clr R22
	.dbline 1133
;   unsigned char i = 0;
	clr R20
	.dbline 1135
;   
;   if ((uart_new_data_sorted0 != 0) && (uart_sort_data0 == NO)){
	lds R2,_uart_new_data_sorted0
	tst R2
	brne X3
	xjmp L120
X3:
	lds R2,_uart_sort_data0
	tst R2
	breq X4
	xjmp L120
X4:
	.dbline 1135
	.dbline 1136
;  	uart_new_data_sorted0--;
	lds R24,_uart_new_data_sorted0
	subi R24,1
	sts _uart_new_data_sorted0,R24
	.dbline 1137
; 	if ((uart_received_POUND0 == NO) && (*(data_buffer + translate_index0) == POUND)){
	lds R2,_uart_received_POUND0
	tst R2
	brne L122
	lds R30,_translate_index0
	clr R31
	add R30,R10
	adc R31,R11
	ldd R24,z+0
	cpi R24,35
	brne L122
	.dbline 1137
	.dbline 1139
; 		//POUND_index = data_buffer + translate_index0;	   // hold index for sorting purposes
; 		uart_received_POUND0 = YES;
	ldi R24,1
	sts _uart_received_POUND0,R24
	.dbline 1140
; 		rx_index_temp0 = 0;
	clr R2
	sts _rx_index_temp0,R2
	.dbline 1142
; 		//rx_buffer[7] = 0;  	   // erase content in rx_buffer in case of small data packet
; 		if (translate_index0 == UART_RECEIVE_BUFFER)
	lds R24,_translate_index0
	cpi R24,255
	brne L124
	.dbline 1143
; 		   translate_index0 = 0;
	sts _translate_index0,R2
	xjmp L121
L124:
	.dbline 1145
; 		else
; 		   translate_index0++;
	lds R24,_translate_index0
	subi R24,255    ; addi 1
	sts _translate_index0,R24
	.dbline 1146
; 	   }
	xjmp L121
L122:
	.dbline 1148
; 
; 	else if ((uart_received_DOLLAR0 == NO) && (uart_received_POUND0 == YES)){
	lds R2,_uart_received_DOLLAR0
	tst R2
	breq X5
	xjmp L126
X5:
	lds R24,_uart_received_POUND0
	cpi R24,1
	breq X6
	xjmp L126
X6:
	.dbline 1148
	.dbline 1149
; 	   if (*(data_buffer + translate_index0) == DOLLAR){
	lds R30,_translate_index0
	clr R31
	add R30,R10
	adc R31,R11
	ldd R24,z+0
	cpi R24,36
	brne L128
	.dbline 1149
	.dbline 1151
; 		 	//DOLLAR_index = data_buffer + translate_index0;	   // hold index for sorting purposes
; 			uart_received_DOLLAR0 = YES;
	ldi R24,1
	sts _uart_received_DOLLAR0,R24
	.dbline 1152
; 			uart_sort_data0 = YES;		 					   // dollar has been received sort data
	sts _uart_sort_data0,R24
	.dbline 1153
; 			if (translate_index0 == UART_RECEIVE_BUFFER)
	lds R24,_translate_index0
	cpi R24,255
	brne L130
	.dbline 1154
; 			   translate_index0 = 0;
	clr R2
	sts _translate_index0,R2
	xjmp L121
L130:
	.dbline 1156
; 			else
; 			   translate_index0++;
	lds R24,_translate_index0
	subi R24,255    ; addi 1
	sts _translate_index0,R24
	.dbline 1157
; 			}
	xjmp L121
L128:
	.dbline 1158
; 		else{
	.dbline 1159
; 			rx_buffer[rx_index_temp0] = *(data_buffer + translate_index0);
	lds R30,_translate_index0
	clr R31
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	lds R30,_rx_index_temp0
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1160
; 			rx_index_temp0++;
	lds R24,_rx_index_temp0
	subi R24,255    ; addi 1
	sts _rx_index_temp0,R24
	.dbline 1161
; 			if (translate_index0 == UART_RECEIVE_BUFFER)
	lds R24,_translate_index0
	cpi R24,255
	brne L132
	.dbline 1162
; 			   translate_index0 = 0;
	clr R2
	sts _translate_index0,R2
	xjmp L121
L132:
	.dbline 1164
; 			else
; 			   translate_index0++;
	lds R24,_translate_index0
	subi R24,255    ; addi 1
	sts _translate_index0,R24
	.dbline 1165
; 			}
	.dbline 1166
;     	}
	xjmp L121
L126:
	.dbline 1168
; 	
; 	else{
	.dbline 1169
; 		 if (translate_index0 == UART_RECEIVE_BUFFER)
	lds R24,_translate_index0
	cpi R24,255
	brne L134
	.dbline 1170
; 	   	 	translate_index0 = 0;
	clr R2
	sts _translate_index0,R2
	xjmp L121
L134:
	.dbline 1172
; 		else
; 	   		translate_index0++;
	lds R24,_translate_index0
	subi R24,255    ; addi 1
	sts _translate_index0,R24
	.dbline 1173
; 		}
	.dbline 1175
; 	
; 	}
	xjmp L121
L120:
	.dbline 1178
;     
;   
;   else{
	.dbline 1181
;   
;   	 // if dollar and pound has been received then begin to process data
;   	 if ((uart_received_POUND0 == YES) && (uart_received_DOLLAR0 == YES)){
	lds R24,_uart_received_POUND0
	cpi R24,1
	breq X7
	xjmp L136
X7:
	lds R24,_uart_received_DOLLAR0
	cpi R24,1
	breq X8
	xjmp L136
X8:
	.dbline 1181
	.dbline 1186
; 
; 	 /************************************************************/
; 	 	// check if general response A, B, C, E, F, G or A, B, C
; 		// check if A command reception
;   		if ((rx_buffer[0] == chA) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,65
	brne L138
	tst R22
	brne L138
	.dbline 1186
	.dbline 1187
; 		  	 index2++;
	inc R22
	.dbline 1188
; 			 }
L138:
	.dbline 1190
;         // check if B command reception
;   	    if ((rx_buffer[1] == chB) && (index2 == 1)){
	lds R24,_rx_buffer+1
	cpi R24,66
	brne L140
	cpi R22,1
	brne L140
	.dbline 1190
	.dbline 1191
; 		  	 index2++;
	inc R22
	.dbline 1192
; 			 }
L140:
	.dbline 1195
;         
; 		// check if C command reception
;   	    if ((rx_buffer[2] == chC) && (index2 == 2)){
	lds R24,_rx_buffer+2
	cpi R24,67
	brne L143
	cpi R22,2
	brne L143
	.dbline 1195
	.dbline 1196
; 		  	 index2++;
	inc R22
	.dbline 1197
; 			 }
L143:
	.dbline 1199
;         
; 		if ((rx_buffer[2] == chC) && (index2 == 3)){
	lds R24,_rx_buffer+2
	cpi R24,67
	brne L146
	cpi R22,3
	brne L146
	.dbline 1199
	.dbline 1200
; 			 index2++;
	inc R22
	.dbline 1201
; 			 ProgramNumber = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _ProgramNumber,R2
	.dbline 1202
; 			 }		
L146:
	.dbline 1214
; 		
; 		/*if ((rx_buffer[2] == chC) && (index2 == 4) && (rx_buffer[7] != chF)){
; 		  	 uart_sort_data0 = NO;
; 			 index2 = 0;
; 			 while (i < RX_BUFFER){
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 }*/
; 			 
; 		// check if E command reception
;   	    if ((rx_buffer[4] == chE) && (index2 == 4)){
	lds R24,_rx_buffer+4
	cpi R24,69
	brne L150
	cpi R22,4
	brne L150
	.dbline 1214
	.dbline 1215
; 		  	 index2++;
	inc R22
	.dbline 1216
; 			 }
L150:
	.dbline 1218
;     
; 	    if ((rx_buffer[4] == chE) && (index2 == 5)){
	lds R24,_rx_buffer+4
	cpi R24,69
	brne L153
	cpi R22,5
	brne L153
	.dbline 1218
	.dbline 1219
; 		  	 index2++;
	inc R22
	.dbline 1220
; 			 input_type = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _input_type,R2
	.dbline 1221
; 			 if (input_type != pinput_type){
	lds R2,_pinput_type
	lds R3,_input_type
	cp R3,R2
	breq L157
	.dbline 1221
	.dbline 1222
; 			 	SAVE_DATA(SOURCE_ADDRESS, input_type);
	mov R18,R3
	ldi R16,223
	xcall _SAVE_DATA
	.dbline 1223
; 				WDR();
	wdr
	.dbline 1224
; 				pinput_type = input_type;
	lds R2,_input_type
	sts _pinput_type,R2
	.dbline 1225
; 				}
L157:
	.dbline 1226
; 			 }
L153:
	.dbline 1227
;   	    if ((rx_buffer[4] == chE) && (index2 == 6)){
	lds R24,_rx_buffer+4
	cpi R24,69
	brne L159
	cpi R22,6
	brne L159
	.dbline 1227
	.dbline 1228
; 			 index2++;
	inc R22
	.dbline 1229
; 			 input = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _input,R2
	.dbline 1230
; 			 }
L159:
	.dbline 1233
;         
; 		// check if F command reception
;   	    if ((rx_buffer[7] == chF) && (index2 == 7)){
	lds R24,_rx_buffer+7
	cpi R24,70
	brne L163
	cpi R22,7
	brne L163
	.dbline 1233
	.dbline 1234
; 		  	 index2++;
	inc R22
	.dbline 1235
; 			 }
L163:
	.dbline 1236
;   	    if ((rx_buffer[7] == chF) && (index2 == 8)){
	lds R24,_rx_buffer+7
	cpi R24,70
	brne L166
	cpi R22,8
	brne L166
	.dbline 1236
	.dbline 1238
; 			 //index2++;
; 			 index2 = 11;
	ldi R22,11
	.dbline 1239
; 			 volume_level = rx_buffer[8]*100 + rx_buffer[9]*10 + rx_buffer[10];
	lds R2,_rx_buffer+9
	ldi R24,10
	mul R24,R2
	movw R2,R0
	lds R4,_rx_buffer+8
	ldi R24,100
	mul R24,R4
	mov R4,R0
	add R4,R2
	lds R2,_rx_buffer+10
	add R4,R2
	sts _volume_level,R4
	.dbline 1240
; 			 }
L166:
	.dbline 1243
; 		
; 		// check if G command reception
; 		if ((rx_buffer[11] == chG) && (index2 == 11)){
	lds R24,_rx_buffer+11
	cpi R24,71
	brne L172
	cpi R22,11
	brne L172
	.dbline 1243
	.dbline 1244
; 			 index2++;
	inc R22
	.dbline 1245
; 			 }
L172:
	.dbline 1246
; 		if ((rx_buffer[11] == chG) && (index2 == 12)){
	lds R24,_rx_buffer+11
	cpi R24,71
	brne L175
	cpi R22,12
	brne L175
	.dbline 1246
	.dbline 1247
; 		  	 index2++;
	inc R22
	.dbline 1248
; 			 audio_monitor = rx_buffer[12];
	lds R2,_rx_buffer+12
	sts _audio_monitor,R2
	.dbline 1250
; 			 
; 			 preset_index = NO_PRESET;
	ldi R24,255
	sts _preset_index,R24
	.dbline 1251
; 			 if (mode == MODE2){
	lds R24,_mode
	cpi R24,2
	brne L179
	.dbline 1251
	.dbline 1252
; 			 	if (preset_index != current_preset)
	lds R2,_current_preset
	lds R3,_preset_index
	cp R3,R2
	breq L181
	.dbline 1253
; 				   save_data = YES;
	ldi R24,1
	sts _save_data,R24
	xjmp L182
L181:
	.dbline 1255
; 				else
; 				   save_data = NO;
	clr R2
	sts _save_data,R2
L182:
	.dbline 1257
; 			 
; 			 	save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1258
; 			 	current_preset = preset_index;
	lds R2,_preset_index
	sts _current_preset,R2
	.dbline 1259
; 			 	}
L179:
	.dbline 1260
; 			 }
L175:
	.dbline 1262
; 		
; 		if ((rx_buffer[11] == chG) && (index2 == 13)){
	lds R24,_rx_buffer+11
	cpi R24,71
	brne L183
	cpi R22,13
	brne L183
	.dbline 1262
	.dbline 1263
; 			 index2++;
	inc R22
	.dbline 1264
; 			 preset_selector = rx_buffer[13];
	lds R2,_rx_buffer+13
	sts _preset_selector,R2
	.dbline 1265
; 			 } 	
L183:
	.dbline 1267
; 		// check if P command reception
; 		if ((rx_buffer[14] == chP) && (index2 == 14)){
	lds R24,_rx_buffer+14
	cpi R24,80
	brne L187
	cpi R22,14
	brne L187
	.dbline 1267
	.dbline 1268
; 			 index2++;
	inc R22
	.dbline 1269
; 			 }
L187:
	.dbline 1270
; 		if ((rx_buffer[14] == chP) && (index2 == 15)){
	lds R24,_rx_buffer+14
	cpi R24,80
	brne L190
	cpi R22,15
	brne L190
	.dbline 1270
	.dbline 1271
; 		  	 index2++;
	inc R22
	.dbline 1272
; 			 PLEenable = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _PLEenable,R2
	.dbline 1273
; 			 }
L190:
	.dbline 1276
; 		
; 		// check if V command reception
; 		if ((rx_buffer[16] == chV) && (index2 == 16)){
	lds R24,_rx_buffer+16
	cpi R24,86
	brne L194
	cpi R22,16
	brne L194
	.dbline 1276
	.dbline 1277
; 			 index2++;
	inc R22
	.dbline 1278
; 			 }
L194:
	.dbline 1279
; 		if ((rx_buffer[16] == chV) && (index2 == 17)){
	lds R24,_rx_buffer+16
	cpi R24,86
	brne L197
	cpi R22,17
	brne L197
	.dbline 1279
	.dbline 1280
; 		  	 index2++;
	inc R22
	.dbline 1281
; 			 voiceover = rx_buffer[17];
	lds R2,_rx_buffer+17
	sts _voiceover,R2
	.dbline 1282
; 			 }
L197:
	.dbline 1285
; 		 
; 		// check if X command reception
; 		if ((rx_buffer[18] == chX) && (index2 == 18)){
	lds R24,_rx_buffer+18
	cpi R24,88
	brne L201
	cpi R22,18
	brne L201
	.dbline 1285
	.dbline 1286
; 			 index2++;
	inc R22
	.dbline 1287
; 			 }
L201:
	.dbline 1288
; 		if ((rx_buffer[18] == chX) && (index2 == 19)){
	lds R24,_rx_buffer+18
	cpi R24,88
	brne L204
	cpi R22,19
	brne L204
	.dbline 1288
	.dbline 1289
; 		  	 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 1290
; 			 index2 = 0;
	clr R22
	.dbline 1291
; 			 extended_bitstream_request = rx_buffer[19];
	lds R2,_rx_buffer+19
	sts _extended_bitstream_request,R2
	xjmp L209
L208:
	.dbline 1293
	.dbline 1294
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1295
	inc R20
	.dbline 1296
L209:
	.dbline 1293
; 		
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L208
	.dbline 1298
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 
; 			 if (setup_mode == YES){
	lds R24,_setup_mode
	cpi R24,1
	brne L211
	.dbline 1298
	.dbline 1299
; 			 	mode = setup_temp_mode;		  //change mode to mode from User
	lds R2,_setup_temp_mode
	sts _mode,R2
	.dbline 1300
; 				SAVE_MODE_IN_EEPROM();
	xcall _SAVE_MODE_IN_EEPROM
	.dbline 1301
; 			  	setup_mode = NO;
	clr R2
	sts _setup_mode,R2
	.dbline 1302
; 				}
L211:
	.dbline 1303
; 			 }
L204:
	.dbline 1307
; 			 
; 	/***********************************************************/
; 	    // check if F command reception
;   	    if ((rx_buffer[0] == chF) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,70
	brne L213
	tst R22
	brne L213
	.dbline 1307
	.dbline 1308
; 		  	index2++;
	inc R22
	.dbline 1309
; 			 }
L213:
	.dbline 1310
;         if ((rx_buffer[0] == chF) && (index2 == 1)){
	lds R24,_rx_buffer
	cpi R24,70
	brne L215
	cpi R22,1
	brne L215
	.dbline 1310
	.dbline 1312
; 		  	 //index2++;
; 			 index2 = 4;
	ldi R22,4
	.dbline 1313
; 			 volume_level = rx_buffer[1]*100 + rx_buffer[2]*10 + rx_buffer[3];
	lds R2,_rx_buffer+2
	ldi R24,10
	mul R24,R2
	movw R2,R0
	lds R4,_rx_buffer+1
	ldi R24,100
	mul R24,R4
	mov R4,R0
	add R4,R2
	lds R2,_rx_buffer+3
	add R4,R2
	sts _volume_level,R4
	.dbline 1314
; 			 }
L215:
	.dbline 1317
;   	    
; 		// check if E command reception
;   	    if ((rx_buffer[4] == chE) && (index2 == 4)){
	lds R24,_rx_buffer+4
	cpi R24,69
	brne L220
	cpi R22,4
	brne L220
	.dbline 1317
	.dbline 1318
; 		  	 index2++;
	inc R22
	.dbline 1319
; 			 }
L220:
	.dbline 1321
;     
; 	    if ((rx_buffer[4] == chE) && (index2 == 5)){
	lds R24,_rx_buffer+4
	cpi R24,69
	brne L223
	cpi R22,5
	brne L223
	.dbline 1321
	.dbline 1322
; 		  	 index2++;
	inc R22
	.dbline 1323
; 			 input_type = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _input_type,R2
	.dbline 1324
; 			 if (input_type != pinput_type){
	lds R2,_pinput_type
	lds R3,_input_type
	cp R3,R2
	breq L227
	.dbline 1324
	.dbline 1325
; 			 	SAVE_DATA(SOURCE_ADDRESS, input_type);
	mov R18,R3
	ldi R16,223
	xcall _SAVE_DATA
	.dbline 1326
; 				WDR();
	wdr
	.dbline 1327
; 				pinput_type = input_type;
	lds R2,_input_type
	sts _pinput_type,R2
	.dbline 1328
; 				}
L227:
	.dbline 1329
; 			 }
L223:
	.dbline 1330
;   	    if ((rx_buffer[4] == chE) && (index2 == 6)){
	lds R24,_rx_buffer+4
	cpi R24,69
	brne L229
	cpi R22,6
	brne L229
	.dbline 1330
	.dbline 1331
; 			 index2++;
	inc R22
	.dbline 1332
; 			 input = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _input,R2
	.dbline 1333
; 			 }
L229:
	.dbline 1335
;         
; 		if ((rx_buffer[0] == chF) && (index2 == 7)){
	lds R24,_rx_buffer
	cpi R24,70
	brne L233
	cpi R22,7
	brne L233
	.dbline 1335
	.dbline 1336
; 			 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 1337
; 			 index2 = 0;
	clr R22
	.dbline 1339
; 			 
; 			 SPI_disable();	   // if volume change disable metadata reads
	xcall _SPI_disable
	xjmp L236
L235:
	.dbline 1341
	.dbline 1342
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1343
	inc R20
	.dbline 1344
L236:
	.dbline 1341
; 			 
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L235
	.dbline 1345
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 }
L233:
	.dbline 1349
; 	
; 	/***********************************************************/
; 	    // check if P command reception
;   	    if ((rx_buffer[0] == chP) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,80
	brne L238
	tst R22
	brne L238
	.dbline 1349
	.dbline 1350
; 		  	index2++;
	inc R22
	.dbline 1351
; 			 }
L238:
	.dbline 1352
;         if ((rx_buffer[0] == chP) && (index2 == 1)){
	lds R24,_rx_buffer
	cpi R24,80
	brne L240
	cpi R22,1
	brne L240
	.dbline 1352
	.dbline 1353
; 		  	 index2++;
	inc R22
	.dbline 1354
; 			 PLEenable = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _PLEenable,R2
	.dbline 1355
; 			 }
L240:
	.dbline 1356
;   	    if ((rx_buffer[0] == chP) && (index2 == 2)){
	lds R24,_rx_buffer
	cpi R24,80
	brne L243
	cpi R22,2
	brne L243
	.dbline 1356
	.dbline 1357
; 			 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 1358
; 			 index2 = 0;
	clr R22
	xjmp L246
L245:
	.dbline 1360
	.dbline 1361
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1362
	inc R20
	.dbline 1363
L246:
	.dbline 1360
; 			 
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L245
	.dbline 1364
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 }
L243:
	.dbline 1368
; 	
; 	/***********************************************************/
; 	    // check if K command reception
;   	    if ((rx_buffer[0] == chK) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,75
	brne L248
	tst R22
	brne L248
	.dbline 1368
	.dbline 1369
; 		  	 index2++;
	inc R22
	.dbline 1370
; 			 }
L248:
	.dbline 1371
;         if ((rx_buffer[0] == chK) && (index2 == 1)){
	lds R24,_rx_buffer
	cpi R24,75
	brne L250
	cpi R22,1
	brne L250
	.dbline 1371
	.dbline 1372
; 		  	 index2++;
	inc R22
	.dbline 1373
; 			 DialNormEnabled = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _DialNormEnabled,R2
	.dbline 1374
; 			 }
L250:
	.dbline 1375
; 	    if ((rx_buffer[0] == chK) && (index2 == 2)){
	lds R24,_rx_buffer
	cpi R24,75
	brne L253
	cpi R22,2
	brne L253
	.dbline 1375
	.dbline 1376
; 		  	 index2++;
	inc R22
	.dbline 1377
; 			 MixLevelEnabled = rx_buffer[2];
	lds R2,_rx_buffer+2
	sts _MixLevelEnabled,R2
	.dbline 1378
; 			 }
L253:
	.dbline 1379
; 	    if ((rx_buffer[0] == chK) && (index2 == 3)){
	lds R24,_rx_buffer
	cpi R24,75
	brne L256
	cpi R22,3
	brne L256
	.dbline 1379
	.dbline 1380
; 		  	 index2++;
	inc R22
	.dbline 1381
; 			 DataRateEnabled = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _DataRateEnabled,R2
	.dbline 1382
; 			 }
L256:
	.dbline 1383
; 		if ((rx_buffer[0] == chK) && (index2 == 4)){
	lds R24,_rx_buffer
	cpi R24,75
	brne L259
	cpi R22,4
	brne L259
	.dbline 1383
	.dbline 1384
; 		  	 index2++;
	inc R22
	.dbline 1385
; 			 FrameRateEnabled = rx_buffer[4];
	lds R2,_rx_buffer+4
	sts _FrameRateEnabled,R2
	.dbline 1386
; 			 }
L259:
	.dbline 1387
;   	    if ((rx_buffer[0] == chK) && (index2 == 5)){
	lds R24,_rx_buffer
	cpi R24,75
	brne L262
	cpi R22,5
	brne L262
	.dbline 1387
	.dbline 1388
; 			 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 1389
; 			 index2 = 0;
	clr R22
	xjmp L265
L264:
	.dbline 1391
	.dbline 1392
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1393
	inc R20
	.dbline 1394
L265:
	.dbline 1391
; 			 
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L264
	.dbline 1395
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 }
L262:
	.dbline 1399
; 			 		 
; 	/************************************************************/
; 	 	// check if H command reception
;   		if ((rx_buffer[0] == chH) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,72
	brne L267
	tst R22
	brne L267
	.dbline 1399
	.dbline 1400
; 		  	 index2++;
	inc R22
	.dbline 1401
; 			 }
L267:
	.dbline 1402
;         if ((rx_buffer[0] == chH) && (index2 == 1)){
	lds R24,_rx_buffer
	cpi R24,72
	breq X9
	xjmp L269
X9:
	cpi R22,1
	breq X10
	xjmp L269
X10:
	.dbline 1402
	.dbline 1403
; 			 if (rx_buffer[1] == PRESETA){
	lds R2,_rx_buffer+1
	tst R2
	brne L271
	.dbline 1403
	.dbline 1404
; 			 	preset_index = rx_buffer[1];
	sts _preset_index,R2
	.dbline 1405
; 				if (preset_index != current_preset)
	lds R2,_current_preset
	lds R3,_preset_index
	cp R3,R2
	breq L275
	.dbline 1406
; 				   save_data = YES;
	ldi R24,1
	sts _save_data,R24
	xjmp L276
L275:
	.dbline 1408
; 				else
; 				   save_data = NO;
	clr R2
	sts _save_data,R2
L276:
	.dbline 1409
; 				save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1410
; 				current_preset = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _current_preset,R2
	.dbline 1411
; 				mix_channelsA_Rdata = rx_buffer[2];
	lds R2,_rx_buffer+2
	sts _mix_channelsA_Rdata,R2
	.dbline 1412
; 				mix_gainA_R[0] = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _mix_gainA_R,R2
	.dbline 1413
; 				mix_gainA_R[1] = rx_buffer[4];
	lds R2,_rx_buffer+4
	sts _mix_gainA_R+1,R2
	.dbline 1414
; 				mix_gainA_R[2] = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _mix_gainA_R+2,R2
	.dbline 1415
; 				mix_gainA_R[3] = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _mix_gainA_R+3,R2
	.dbline 1416
; 				mix_gainA_R[4] = rx_buffer[7];
	lds R2,_rx_buffer+7
	sts _mix_gainA_R+4,R2
	.dbline 1417
; 				mix_gainA_R[5] = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _mix_gainA_R+5,R2
	.dbline 1418
; 				mix_gainA_R[6] = rx_buffer[9];
	lds R2,_rx_buffer+9
	sts _mix_gainA_R+6,R2
	.dbline 1419
; 				mix_gainA_R[7] = rx_buffer[10];
	lds R2,_rx_buffer+10
	sts _mix_gainA_R+7,R2
	.dbline 1420
; 				}
	xjmp L272
L271:
	.dbline 1421
; 			 else if (rx_buffer[1] == PRESETB){
	lds R24,_rx_buffer+1
	cpi R24,1
	brne L294
	.dbline 1421
	.dbline 1422
; 			 	preset_index = rx_buffer[1];
	mov R2,R24
	sts _preset_index,R2
	.dbline 1423
; 				if (preset_index != current_preset)
	lds R2,_current_preset
	cp R24,R2
	breq L298
	.dbline 1424
; 				   save_data = YES;
	ldi R24,1
	sts _save_data,R24
	xjmp L299
L298:
	.dbline 1426
; 				else
; 				   save_data = NO;
	clr R2
	sts _save_data,R2
L299:
	.dbline 1427
; 				save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1428
; 				current_preset = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _current_preset,R2
	.dbline 1429
; 				mix_channelsB_Rdata = rx_buffer[2];
	lds R2,_rx_buffer+2
	sts _mix_channelsB_Rdata,R2
	.dbline 1430
; 				mix_gainB_R[0] = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _mix_gainB_R,R2
	.dbline 1431
; 				mix_gainB_R[1] = rx_buffer[4];
	lds R2,_rx_buffer+4
	sts _mix_gainB_R+1,R2
	.dbline 1432
; 				mix_gainB_R[2] = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _mix_gainB_R+2,R2
	.dbline 1433
; 				mix_gainB_R[3] = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _mix_gainB_R+3,R2
	.dbline 1434
; 				mix_gainB_R[4] = rx_buffer[7];
	lds R2,_rx_buffer+7
	sts _mix_gainB_R+4,R2
	.dbline 1435
; 				mix_gainB_R[5] = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _mix_gainB_R+5,R2
	.dbline 1436
; 				mix_gainB_R[6] = rx_buffer[9];
	lds R2,_rx_buffer+9
	sts _mix_gainB_R+6,R2
	.dbline 1437
; 				mix_gainB_R[7] = rx_buffer[10];
	lds R2,_rx_buffer+10
	sts _mix_gainB_R+7,R2
	.dbline 1438
; 				}
	xjmp L295
L294:
	.dbline 1439
; 			 else if (rx_buffer[1] == PRESETC){
	lds R24,_rx_buffer+1
	cpi R24,2
	brne L317
	.dbline 1439
	.dbline 1440
; 			 	preset_index = rx_buffer[1];
	mov R2,R24
	sts _preset_index,R2
	.dbline 1441
; 				if (preset_index != current_preset)
	lds R2,_current_preset
	cp R24,R2
	breq L321
	.dbline 1442
; 				   save_data = YES;
	ldi R24,1
	sts _save_data,R24
	xjmp L322
L321:
	.dbline 1444
; 				else
; 				   save_data = NO;
	clr R2
	sts _save_data,R2
L322:
	.dbline 1445
; 				save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1446
; 				current_preset = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _current_preset,R2
	.dbline 1447
; 				mix_channelsC_Rdata = rx_buffer[2];
	lds R2,_rx_buffer+2
	sts _mix_channelsC_Rdata,R2
	.dbline 1448
; 				mix_gainC_R[0] = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _mix_gainC_R,R2
	.dbline 1449
; 				mix_gainC_R[1] = rx_buffer[4];
	lds R2,_rx_buffer+4
	sts _mix_gainC_R+1,R2
	.dbline 1450
; 				mix_gainC_R[2] = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _mix_gainC_R+2,R2
	.dbline 1451
; 				mix_gainC_R[3] = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _mix_gainC_R+3,R2
	.dbline 1452
; 				mix_gainC_R[4] = rx_buffer[7];
	lds R2,_rx_buffer+7
	sts _mix_gainC_R+4,R2
	.dbline 1453
; 				mix_gainC_R[5] = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _mix_gainC_R+5,R2
	.dbline 1454
; 				mix_gainC_R[6] = rx_buffer[9];
	lds R2,_rx_buffer+9
	sts _mix_gainC_R+6,R2
	.dbline 1455
; 				mix_gainC_R[7] = rx_buffer[10];
	lds R2,_rx_buffer+10
	sts _mix_gainC_R+7,R2
	.dbline 1456
; 				}
	xjmp L318
L317:
	.dbline 1457
; 			 else if (rx_buffer[1] == PRESETD){
	lds R24,_rx_buffer+1
	cpi R24,3
	brne L340
	.dbline 1457
	.dbline 1458
; 			 	preset_index = rx_buffer[1];
	mov R2,R24
	sts _preset_index,R2
	.dbline 1459
; 				if (preset_index != current_preset)
	lds R2,_current_preset
	cp R24,R2
	breq L344
	.dbline 1460
; 				   save_data = YES;
	ldi R24,1
	sts _save_data,R24
	xjmp L345
L344:
	.dbline 1462
; 				else
; 				   save_data = NO;
	clr R2
	sts _save_data,R2
L345:
	.dbline 1463
; 				save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1464
; 				current_preset = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _current_preset,R2
	.dbline 1465
; 				mix_channelsD_Rdata = rx_buffer[2];
	lds R2,_rx_buffer+2
	sts _mix_channelsD_Rdata,R2
	.dbline 1466
; 				mix_gainD_R[0] = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _mix_gainD_R,R2
	.dbline 1467
; 				mix_gainD_R[1] = rx_buffer[4];
	lds R2,_rx_buffer+4
	sts _mix_gainD_R+1,R2
	.dbline 1468
; 				mix_gainD_R[2] = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _mix_gainD_R+2,R2
	.dbline 1469
; 				mix_gainD_R[3] = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _mix_gainD_R+3,R2
	.dbline 1470
; 				mix_gainD_R[4] = rx_buffer[7];
	lds R2,_rx_buffer+7
	sts _mix_gainD_R+4,R2
	.dbline 1471
; 				mix_gainD_R[5] = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _mix_gainD_R+5,R2
	.dbline 1472
; 				mix_gainD_R[6] = rx_buffer[9];
	lds R2,_rx_buffer+9
	sts _mix_gainD_R+6,R2
	.dbline 1473
; 				mix_gainD_R[7] = rx_buffer[10];
	lds R2,_rx_buffer+10
	sts _mix_gainD_R+7,R2
	.dbline 1474
; 				}
L340:
L318:
L295:
L272:
	.dbline 1476
; 			 
; 			 SPI_disable();	   // if volume change disable metadata reads
	xcall _SPI_disable
	.dbline 1478
; 			 
; 			 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 1479
; 			 index2 = 0;
	clr R22
	xjmp L364
L363:
	.dbline 1480
	.dbline 1481
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1482
	inc R20
	.dbline 1483
L364:
	.dbline 1480
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L363
	.dbline 1484
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 }
L269:
	.dbline 1489
; 		
; 	
; 	/************************************************************/
; 	 	// check if J command reception
;   		if ((rx_buffer[0] == chJ) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,74
	brne L366
	tst R22
	brne L366
	.dbline 1489
	.dbline 1490
; 		  	 index2++;
	inc R22
	.dbline 1491
; 			 }
L366:
	.dbline 1492
;         if ((rx_buffer[0] == chJ) && (index2 == 1)){
	lds R24,_rx_buffer
	cpi R24,74
	breq X11
	xjmp L368
X11:
	cpi R22,1
	breq X12
	xjmp L368
X12:
	.dbline 1492
	.dbline 1493
; 			 if (rx_buffer[1] == PRESETA){
	lds R2,_rx_buffer+1
	tst R2
	brne L370
	.dbline 1493
	.dbline 1494
; 			 	preset_index = rx_buffer[1];
	sts _preset_index,R2
	.dbline 1495
; 				if (preset_index != current_preset)
	lds R2,_current_preset
	lds R3,_preset_index
	cp R3,R2
	breq L374
	.dbline 1496
; 				   save_data = YES;
	ldi R24,1
	sts _save_data,R24
	xjmp L375
L374:
	.dbline 1498
; 				else
; 				   save_data = NO;
	clr R2
	sts _save_data,R2
L375:
	.dbline 1499
; 				save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1500
; 				current_preset = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _current_preset,R2
	.dbline 1501
; 				mix_channelsA_Ldata = rx_buffer[2];
	lds R2,_rx_buffer+2
	sts _mix_channelsA_Ldata,R2
	.dbline 1502
; 				mix_gainA[0] = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _mix_gainA,R2
	.dbline 1503
; 				mix_gainA[1] = rx_buffer[4];
	lds R2,_rx_buffer+4
	sts _mix_gainA+1,R2
	.dbline 1504
; 				mix_gainA[2] = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _mix_gainA+2,R2
	.dbline 1505
; 				mix_gainA[3] = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _mix_gainA+3,R2
	.dbline 1506
; 				mix_gainA[4] = rx_buffer[7];
	lds R2,_rx_buffer+7
	sts _mix_gainA+4,R2
	.dbline 1507
; 				mix_gainA[5] = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _mix_gainA+5,R2
	.dbline 1508
; 				mix_gainA[6] = rx_buffer[9];
	lds R2,_rx_buffer+9
	sts _mix_gainA+6,R2
	.dbline 1509
; 				mix_gainA[7] = rx_buffer[10];
	lds R2,_rx_buffer+10
	sts _mix_gainA+7,R2
	.dbline 1510
; 				}
	xjmp L371
L370:
	.dbline 1511
; 			 else if (rx_buffer[1] == PRESETB){
	lds R24,_rx_buffer+1
	cpi R24,1
	brne L393
	.dbline 1511
	.dbline 1512
; 			 	preset_index = rx_buffer[1];
	mov R2,R24
	sts _preset_index,R2
	.dbline 1513
; 				if (preset_index != current_preset)
	lds R2,_current_preset
	cp R24,R2
	breq L397
	.dbline 1514
; 				   save_data = YES;
	ldi R24,1
	sts _save_data,R24
	xjmp L398
L397:
	.dbline 1516
; 				else
; 				   save_data = NO;
	clr R2
	sts _save_data,R2
L398:
	.dbline 1517
; 				save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1518
; 				current_preset = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _current_preset,R2
	.dbline 1519
; 				mix_channelsB_Ldata = rx_buffer[2];
	lds R2,_rx_buffer+2
	sts _mix_channelsB_Ldata,R2
	.dbline 1520
; 				mix_gainB[0] = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _mix_gainB,R2
	.dbline 1521
; 				mix_gainB[1] = rx_buffer[4];
	lds R2,_rx_buffer+4
	sts _mix_gainB+1,R2
	.dbline 1522
; 				mix_gainB[2] = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _mix_gainB+2,R2
	.dbline 1523
; 				mix_gainB[3] = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _mix_gainB+3,R2
	.dbline 1524
; 				mix_gainB[4] = rx_buffer[7];
	lds R2,_rx_buffer+7
	sts _mix_gainB+4,R2
	.dbline 1525
; 				mix_gainB[5] = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _mix_gainB+5,R2
	.dbline 1526
; 				mix_gainB[6] = rx_buffer[9];
	lds R2,_rx_buffer+9
	sts _mix_gainB+6,R2
	.dbline 1527
; 				mix_gainB[7] = rx_buffer[10];
	lds R2,_rx_buffer+10
	sts _mix_gainB+7,R2
	.dbline 1528
; 				}
	xjmp L394
L393:
	.dbline 1529
; 			 else if (rx_buffer[1] == PRESETC){
	lds R24,_rx_buffer+1
	cpi R24,2
	brne L416
	.dbline 1529
	.dbline 1530
; 			 	preset_index = rx_buffer[1];
	mov R2,R24
	sts _preset_index,R2
	.dbline 1531
; 				if (preset_index != current_preset)
	lds R2,_current_preset
	cp R24,R2
	breq L420
	.dbline 1532
; 				   save_data = YES;
	ldi R24,1
	sts _save_data,R24
	xjmp L421
L420:
	.dbline 1534
; 				else
; 				   save_data = NO;
	clr R2
	sts _save_data,R2
L421:
	.dbline 1535
; 				save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1536
; 				current_preset = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _current_preset,R2
	.dbline 1537
; 				mix_channelsC_Ldata = rx_buffer[2];
	lds R2,_rx_buffer+2
	sts _mix_channelsC_Ldata,R2
	.dbline 1538
; 				mix_gainC[0] = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _mix_gainC,R2
	.dbline 1539
; 				mix_gainC[1] = rx_buffer[4];
	lds R2,_rx_buffer+4
	sts _mix_gainC+1,R2
	.dbline 1540
; 				mix_gainC[2] = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _mix_gainC+2,R2
	.dbline 1541
; 				mix_gainC[3] = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _mix_gainC+3,R2
	.dbline 1542
; 				mix_gainC[4] = rx_buffer[7];
	lds R2,_rx_buffer+7
	sts _mix_gainC+4,R2
	.dbline 1543
; 				mix_gainC[5] = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _mix_gainC+5,R2
	.dbline 1544
; 				mix_gainC[6] = rx_buffer[9];
	lds R2,_rx_buffer+9
	sts _mix_gainC+6,R2
	.dbline 1545
; 				mix_gainC[7] = rx_buffer[10];
	lds R2,_rx_buffer+10
	sts _mix_gainC+7,R2
	.dbline 1546
; 				}
	xjmp L417
L416:
	.dbline 1547
; 			 else if (rx_buffer[1] == PRESETD){
	lds R24,_rx_buffer+1
	cpi R24,3
	brne L439
	.dbline 1547
	.dbline 1548
; 			 	preset_index = rx_buffer[1];
	mov R2,R24
	sts _preset_index,R2
	.dbline 1549
; 				if (preset_index != current_preset)
	lds R2,_current_preset
	cp R24,R2
	breq L443
	.dbline 1550
; 				   save_data = YES;
	ldi R24,1
	sts _save_data,R24
	xjmp L444
L443:
	.dbline 1552
; 				else
; 				   save_data = NO;
	clr R2
	sts _save_data,R2
L444:
	.dbline 1553
; 				save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1554
; 				current_preset = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _current_preset,R2
	.dbline 1555
; 				mix_channelsD_Ldata = rx_buffer[2];
	lds R2,_rx_buffer+2
	sts _mix_channelsD_Ldata,R2
	.dbline 1556
; 				mix_gainD[0] = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _mix_gainD,R2
	.dbline 1557
; 				mix_gainD[1] = rx_buffer[4];
	lds R2,_rx_buffer+4
	sts _mix_gainD+1,R2
	.dbline 1558
; 				mix_gainD[2] = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _mix_gainD+2,R2
	.dbline 1559
; 				mix_gainD[3] = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _mix_gainD+3,R2
	.dbline 1560
; 				mix_gainD[4] = rx_buffer[7];
	lds R2,_rx_buffer+7
	sts _mix_gainD+4,R2
	.dbline 1561
; 				mix_gainD[5] = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _mix_gainD+5,R2
	.dbline 1562
; 				mix_gainD[6] = rx_buffer[9];
	lds R2,_rx_buffer+9
	sts _mix_gainD+6,R2
	.dbline 1563
; 				mix_gainD[7] = rx_buffer[10];
	lds R2,_rx_buffer+10
	sts _mix_gainD+7,R2
	.dbline 1564
; 				}
L439:
L417:
L394:
L371:
	.dbline 1566
; 			 
; 			 SPI_disable();	   // if volume change disable metadata reads
	xcall _SPI_disable
	.dbline 1568
; 			 
; 			 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 1569
; 			 index2 = 0;
	clr R22
	xjmp L463
L462:
	.dbline 1570
	.dbline 1571
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1572
	inc R20
	.dbline 1573
L463:
	.dbline 1570
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L462
	.dbline 1574
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 }
L368:
	.dbline 1578
; 		
; 	/**********************************************************/
; 	    // check for L M O S command reception
;         if ((rx_buffer[0] == chL) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,76
	brne L465
	tst R22
	brne L465
	.dbline 1578
	.dbline 1579
; 		  	 index2++;
	inc R22
	.dbline 1580
; 			 setup_mode = YES;
	ldi R24,1
	sts _setup_mode,R24
	.dbline 1581
; 			 }
L465:
	.dbline 1582
;         if ((rx_buffer[0] == chL) && (index2 == 1)){
	lds R24,_rx_buffer
	cpi R24,76
	brne L467
	cpi R22,1
	brne L467
	.dbline 1582
	.dbline 1583
; 			 index2 = 4;
	ldi R22,4
	.dbline 1584
; 			 dim = rx_buffer[1]*100 + rx_buffer[2]*10 + rx_buffer[3];
	lds R2,_rx_buffer+2
	ldi R24,10
	mul R24,R2
	movw R2,R0
	lds R4,_rx_buffer+1
	ldi R24,100
	mul R24,R4
	mov R4,R0
	add R4,R2
	lds R2,_rx_buffer+3
	add R4,R2
	sts _dim,R4
	.dbline 1585
; 			 }	
L467:
	.dbline 1586
; 		if ((rx_buffer[4] == chM) && (index2 == 4)){
	lds R24,_rx_buffer+4
	cpi R24,77
	brne L472
	cpi R22,4
	brne L472
	.dbline 1586
	.dbline 1587
; 		  	 index2++;
	inc R22
	.dbline 1588
; 			 }
L472:
	.dbline 1589
;         if ((rx_buffer[4] == chM) && (index2 == 5)){
	lds R24,_rx_buffer+4
	cpi R24,77
	brne L475
	cpi R22,5
	brne L475
	.dbline 1589
	.dbline 1590
; 			 index2++;
	inc R22
	.dbline 1591
; 			 setup_temp_mode = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _setup_temp_mode,R2
	.dbline 1592
; 			 }	
L475:
	.dbline 1593
;         if ((rx_buffer[6] == chO) && (index2 == 6)){
	lds R24,_rx_buffer+6
	cpi R24,79
	brne L479
	cpi R22,6
	brne L479
	.dbline 1593
	.dbline 1594
; 		  	 index2++;
	inc R22
	.dbline 1595
; 			 }
L479:
	.dbline 1596
;         if ((rx_buffer[6] == chO) && (index2 == 7)){
	lds R24,_rx_buffer+6
	cpi R24,79
	brne L482
	cpi R22,7
	brne L482
	.dbline 1596
	.dbline 1597
; 			 index2++;
	inc R22
	.dbline 1598
; 			 output = rx_buffer[7];
	lds R2,_rx_buffer+7
	sts _output,R2
	.dbline 1599
; 			 }	
L482:
	.dbline 1600
;         if ((rx_buffer[8] == chI) && (index2 == 8)){
	lds R24,_rx_buffer+8
	cpi R24,73
	brne L486
	cpi R22,8
	brne L486
	.dbline 1600
	.dbline 1601
; 		  	 index2++;
	inc R22
	.dbline 1602
; 			 }
L486:
	.dbline 1603
;         if ((rx_buffer[8] == chI) && (index2 == 9)){
	lds R24,_rx_buffer+8
	cpi R24,73
	brne L489
	cpi R22,9
	brne L489
	.dbline 1603
	.dbline 1604
; 			 index2++;
	inc R22
	.dbline 1605
; 			 reference = rx_buffer[9] - 0x30;
	lds R24,_rx_buffer+9
	subi R24,48
	sts _reference,R24
	.dbline 1606
; 			 }	
L489:
	.dbline 1607
; 		if ((rx_buffer[10] == chS) && (index2 == 10)){
	lds R24,_rx_buffer+10
	cpi R24,83
	brne L493
	cpi R22,10
	brne L493
	.dbline 1607
	.dbline 1608
; 		  	 index2++;
	inc R22
	.dbline 1609
; 			 }
L493:
	.dbline 1610
;         if ((rx_buffer[10] == chS) && (index2 == 11)){
	lds R24,_rx_buffer+10
	cpi R24,83
	brne L496
	cpi R22,11
	brne L496
	.dbline 1610
	.dbline 1611
; 			 index2++;
	inc R22
	.dbline 1612
; 			 speaker = rx_buffer[11];
	lds R2,_rx_buffer+11
	sts _speaker,R2
	.dbline 1613
; 			 }	
L496:
	.dbline 1614
;         if ((rx_buffer[12] == chN) && (index2 == 12)){
	lds R24,_rx_buffer+12
	cpi R24,78
	brne L500
	cpi R22,12
	brne L500
	.dbline 1614
	.dbline 1615
; 		  	 index2++;
	inc R22
	.dbline 1616
; 			 }
L500:
	.dbline 1617
;         if ((rx_buffer[12] == chN) && (index2 == 13)){
	lds R24,_rx_buffer+12
	cpi R24,78
	brne L503
	cpi R22,13
	brne L503
	.dbline 1617
	.dbline 1618
; 			 index2++;
	inc R22
	.dbline 1619
; 			 monitor_output = rx_buffer[13];
	lds R2,_rx_buffer+13
	sts _monitor_output,R2
	.dbline 1620
; 			 }
L503:
	.dbline 1622
; 
; 		if ((rx_buffer[0] == chM) && (index2 == 14)){
	lds R24,_rx_buffer
	cpi R24,77
	brne L507
	cpi R22,14
	brne L507
	.dbline 1622
	.dbline 1623
; 		  	 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 1624
; 			 index2 = 0;
	clr R22
	xjmp L510
L509:
	.dbline 1625
	.dbline 1626
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1627
	inc R20
	.dbline 1628
L510:
	.dbline 1625
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L509
	.dbline 1629
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 }
L507:
	.dbline 1633
; 	
; 	/**********************************************************/
; 	    // check for I command reception
;         if ((rx_buffer[0] == chI) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,73
	brne L512
	tst R22
	brne L512
	.dbline 1633
	.dbline 1634
; 		  	 index2++;
	inc R22
	.dbline 1635
; 			 }
L512:
	.dbline 1636
;         if ((rx_buffer[0] == chI) && (index2 == 1)){
	lds R24,_rx_buffer
	cpi R24,73
	brne L514
	cpi R22,1
	brne L514
	.dbline 1636
	.dbline 1637
; 			 index2++;
	inc R22
	.dbline 1638
; 			 reference = rx_buffer[1] - 0x30;
	lds R24,_rx_buffer+1
	subi R24,48
	sts _reference,R24
	.dbline 1639
; 			 }	
L514:
	.dbline 1640
;         if ((rx_buffer[0] == chI) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,73
	brne L517
	tst R22
	brne L517
	.dbline 1640
	.dbline 1641
; 		  	 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 1642
; 			 index2 = 0;
	clr R22
	xjmp L520
L519:
	.dbline 1643
	.dbline 1644
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1645
	inc R20
	.dbline 1646
L520:
	.dbline 1643
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L519
	.dbline 1647
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 }
	xjmp L137
L517:
	.dbline 1648
; 	    else{
	.dbline 1649
; 		 uart_received_POUND0 = NO;
	clr R2
	sts _uart_received_POUND0,R2
	.dbline 1650
; 		 uart_received_DOLLAR0 = NO;
	sts _uart_received_DOLLAR0,R2
	.dbline 1651
; 		 uart_sort_data0 = NO;
	sts _uart_sort_data0,R2
	.dbline 1652
; 		 }
	.dbline 1653
; 	   }
	xjmp L137
L136:
	.dbline 1654
; 	 else if (uart_received_POUND0 != YES){
	lds R24,_uart_received_POUND0
	cpi R24,1
	breq L522
	.dbline 1654
	.dbline 1655
; 	   uart_received_POUND0 = NO;
	clr R2
	sts _uart_received_POUND0,R2
	.dbline 1656
; 	   uart_received_DOLLAR0 = NO;
	sts _uart_received_DOLLAR0,R2
	.dbline 1657
; 	   uart_sort_data0 = NO;
	sts _uart_sort_data0,R2
	.dbline 1658
; 	   }
L522:
L137:
	.dbline 1659
L121:
	.dbline -2
L119:
	xcall pop_gset3
	.dbline 0 ; func end
	ret
	.dbsym r index2 22 c
	.dbsym r i 20 c
	.dbsym r data_buffer 10 pc
	.dbend
	.dbfunc e DOLBY_error _DOLBY_error fc
;              i -> R20
;           data -> R16
	.even
_DOLBY_error::
	xcall push_gset1
	.dbline -1
	.dbline 1663
;   }
; }
; /*****************************************************************/
; unsigned char DOLBY_error(unsigned char data)
; {
	.dbline 1666
;  unsigned char i;
;  
;  if ((data & 0x80) == 0)
	sbrc R16,7
	rjmp L525
	.dbline 1667
;  	i = 0; 	 	   // Module Error
	clr R20
	xjmp L526
L525:
	.dbline 1669
;  else
;  	i = 1;		   // Normal Operation
	ldi R20,1
L526:
	.dbline 1671
; 
;  return i;
	mov R16,R20
	.dbline -2
L524:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r i 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e init_SHARC _init_SHARC fV
	.even
_init_SHARC::
	.dbline -1
	.dbline 1675
; }  
; /******************************************************************/
; void init_SHARC(void)
; {
	.dbline 1676
;  PORTE |= 0x40;		 // take the SHARC out of reset
	sbi 0x3,6
	.dbline -2
L527:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e RESET_SHARC _RESET_SHARC fV
	.even
_RESET_SHARC::
	.dbline -1
	.dbline 1681
; }
; 
; /*****************************************************************/
; void RESET_SHARC(void)
; {
	.dbline 1682
;  PORTE &= ~0x40;	  // reset the SHARC
	cbi 0x3,6
	.dbline 1683
;  wait_ms(10);
	ldi R16,10
	ldi R17,0
	xcall _wait_ms
	.dbline 1684
;  PORTE |= 0x40;		  // take the SHARC out of reset
	sbi 0x3,6
	.dbline -2
L528:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e init_CS8416 _init_CS8416 fV
	.even
_init_CS8416::
	.dbline -1
	.dbline 1689
; }
; /*****************************************************************/
; // call this routine to initialise the audio receiver
; void init_CS8416(void)
; {
	.dbline 1690
;  PORTG |= 0x04;		  // take CS8416 out of reset
	lds R24,101
	ori R24,4
	sts 101,R24
	.dbline 1692
;  
;  CS8416_write_ALL(0x00,0x00); // send to address 0
	clr R18
	clr R16
	xcall _CS8416_write_ALL
	.dbline 1693
;  CS8416_write_ALL(0x01,0x14); // send to address 1
	ldi R18,20
	ldi R16,1
	xcall _CS8416_write_ALL
	.dbline 1694
;  CS8416_write_ALL(0x04,0x80); // send to address 4
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write_ALL
	.dbline 1695
;  CS8416_write_ALL(0x05,0x85); // send to address 5
	ldi R18,133
	ldi R16,5
	xcall _CS8416_write_ALL
	.dbline 1696
;  CS8416_write_ALL(0x06,0x10); // send to address 6
	ldi R18,16
	ldi R16,6
	xcall _CS8416_write_ALL
	.dbline -2
L529:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e CS8416_write_ALL _CS8416_write_ALL fV
;         header -> R10
;           data -> R20
;        address -> R22
	.even
_CS8416_write_ALL::
	xcall push_gset3
	mov R20,R18
	mov R22,R16
	.dbline -1
	.dbline 1701
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write_ALL(unsigned char address, unsigned char data)
; {
	.dbline 1704
;  unsigned char header;
;  
;  PORTA &= ~0xF0;	 	  // CS low 
	in R24,0x1b
	andi R24,15
	out 0x1b,R24
	.dbline 1705
;  PORTD &= ~0x80;	 	  // CS low 
	cbi 0x12,7
	.dbline 1707
;  
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R24,32
	mov R10,R24
	.dbline 1708
;  CS8416_write_data(header);	
	mov R16,R24
	xcall _CS8416_write_data
	.dbline 1709
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 1710
;  CS8416_write_data(data);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 1712
; 
;  PORTA |= 0xF0;		 	// CS high
	in R24,0x1b
	ori R24,240
	out 0x1b,R24
	.dbline 1713
;  PORTD |= 0x80;		 	// CS high
	sbi 0x12,7
	.dbline -2
L530:
	xcall pop_gset3
	.dbline 0 ; func end
	ret
	.dbsym r header 10 c
	.dbsym r data 20 c
	.dbsym r address 22 c
	.dbend
	.dbfunc e CS8416_write1 _CS8416_write1 fV
;         header -> R10
;           data -> R20
;        address -> R22
	.even
_CS8416_write1::
	xcall push_gset3
	mov R20,R18
	mov R22,R16
	.dbline -1
	.dbline 1718
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write1(unsigned char address, unsigned char data)
; {
	.dbline 1721
;  unsigned char header;
;  
;  PORTA &= ~0x10;	 	  // CS low 
	cbi 0x1b,4
	.dbline 1722
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R24,32
	mov R10,R24
	.dbline 1723
;  CS8416_write_data(header);	
	mov R16,R24
	xcall _CS8416_write_data
	.dbline 1724
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 1725
;  CS8416_write_data(data);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 1726
;  PORTA |= 0x10;		 	// CS high
	sbi 0x1b,4
	.dbline -2
L531:
	xcall pop_gset3
	.dbline 0 ; func end
	ret
	.dbsym r header 10 c
	.dbsym r data 20 c
	.dbsym r address 22 c
	.dbend
	.dbfunc e CS8416_write2 _CS8416_write2 fV
;         header -> R10
;           data -> R20
;        address -> R22
	.even
_CS8416_write2::
	xcall push_gset3
	mov R20,R18
	mov R22,R16
	.dbline -1
	.dbline 1731
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write2(unsigned char address, unsigned char data)
; {
	.dbline 1734
;  unsigned char header;
;  
;  PORTA &= ~0x20;	 	  // CS low 
	cbi 0x1b,5
	.dbline 1735
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R24,32
	mov R10,R24
	.dbline 1736
;  CS8416_write_data(header);	
	mov R16,R24
	xcall _CS8416_write_data
	.dbline 1737
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 1738
;  CS8416_write_data(data);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 1739
;  PORTA |= 0x20;		 	// CS high
	sbi 0x1b,5
	.dbline -2
L532:
	xcall pop_gset3
	.dbline 0 ; func end
	ret
	.dbsym r header 10 c
	.dbsym r data 20 c
	.dbsym r address 22 c
	.dbend
	.dbfunc e CS8416_write3 _CS8416_write3 fV
;         header -> R10
;           data -> R20
;        address -> R22
	.even
_CS8416_write3::
	xcall push_gset3
	mov R20,R18
	mov R22,R16
	.dbline -1
	.dbline 1744
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write3(unsigned char address, unsigned char data)
; {
	.dbline 1747
;  unsigned char header;
;  
;  PORTA &= ~0x40;	 	  // CS low 
	cbi 0x1b,6
	.dbline 1748
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R24,32
	mov R10,R24
	.dbline 1749
;  CS8416_write_data(header);	
	mov R16,R24
	xcall _CS8416_write_data
	.dbline 1750
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 1751
;  CS8416_write_data(data);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 1752
;  PORTA |= 0x40;		 	// CS high
	sbi 0x1b,6
	.dbline -2
L533:
	xcall pop_gset3
	.dbline 0 ; func end
	ret
	.dbsym r header 10 c
	.dbsym r data 20 c
	.dbsym r address 22 c
	.dbend
	.dbfunc e CS8416_write4 _CS8416_write4 fV
;         header -> R10
;           data -> R20
;        address -> R22
	.even
_CS8416_write4::
	xcall push_gset3
	mov R20,R18
	mov R22,R16
	.dbline -1
	.dbline 1757
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write4(unsigned char address, unsigned char data)
; {
	.dbline 1760
;  unsigned char header;
;  
;  PORTA &= ~0x80;	 	  // CS low 
	cbi 0x1b,7
	.dbline 1761
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R24,32
	mov R10,R24
	.dbline 1762
;  CS8416_write_data(header);	
	mov R16,R24
	xcall _CS8416_write_data
	.dbline 1763
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 1764
;  CS8416_write_data(data);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 1765
;  PORTA |= 0x80;		 	// CS high
	sbi 0x1b,7
	.dbline -2
L534:
	xcall pop_gset3
	.dbline 0 ; func end
	ret
	.dbsym r header 10 c
	.dbsym r data 20 c
	.dbsym r address 22 c
	.dbend
	.dbfunc e CS8416_write5 _CS8416_write5 fV
;         header -> R10
;           data -> R20
;        address -> R22
	.even
_CS8416_write5::
	xcall push_gset3
	mov R20,R18
	mov R22,R16
	.dbline -1
	.dbline 1770
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write5(unsigned char address, unsigned char data)
; {
	.dbline 1773
;  unsigned char header;
;  
;  PORTD &= ~0x80;	 	  // CS low 
	cbi 0x12,7
	.dbline 1774
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R24,32
	mov R10,R24
	.dbline 1775
;  CS8416_write_data(header);	
	mov R16,R24
	xcall _CS8416_write_data
	.dbline 1776
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 1777
;  CS8416_write_data(data);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 1778
;  PORTD |= 0x80;		 	// CS high
	sbi 0x12,7
	.dbline -2
L535:
	xcall pop_gset3
	.dbline 0 ; func end
	ret
	.dbsym r header 10 c
	.dbsym r data 20 c
	.dbsym r address 22 c
	.dbend
	.dbfunc e CS8416_write_data _CS8416_write_data fV
;              i -> R20
;       data_out -> R16
	.even
_CS8416_write_data::
	xcall push_gset1
	.dbline -1
	.dbline 1783
; }
; /*****************************************************************/
; // call this routine to write data  
; void CS8416_write_data(unsigned char data_out)
; {
	.dbline 1786
;  unsigned char i;
;  
;  PORTD &= ~0x02;		  // have clock low
	cbi 0x12,1
	.dbline 1787
;  for (i=0;i<BIT_COUNTER;i++)
	clr R20
	xjmp L540
L537:
	.dbline 1788
;  {
	.dbline 1789
;   if ((data_out & 0x80) == 0) 
	sbrc R16,7
	rjmp L541
	.dbline 1790
;   	 PORTD &= ~0x01;	  	   // send 0 for data
	cbi 0x12,0
	xjmp L542
L541:
	.dbline 1792
;   else
;   	 PORTD |= 0x01;	   		   // send 1 for data
	sbi 0x12,0
L542:
	.dbline 1794
	lsl R16
	.dbline 1796
	sbi 0x12,1
	.dbline 1797
	cbi 0x12,1
	.dbline 1798
L538:
	.dbline 1787
	inc R20
L540:
	.dbline 1787
	cpi R20,8
	brlo L537
	.dbline -2
L536:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r i 20 c
	.dbsym r data_out 16 c
	.dbend
	.dbfunc e CS8416_read1 _CS8416_read1 fc
;           data -> R20
;         header -> R20
;        address -> R22
	.even
_CS8416_read1::
	xcall push_gset2
	mov R22,R16
	.dbline -1
	.dbline 1803
;   
;   data_out = data_out << 1;	 // left shift 1 place
; 
;   PORTD |= 0x02;  	  	 	 // clock high
;   PORTD &= ~0x02; 		 	// clock low
;  }
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read1(unsigned char address)
; {
	.dbline 1807
;  unsigned char header;
;  unsigned char data;
;  
;  PORTA &= ~0x10;	 	  // CS low 
	cbi 0x1b,4
	.dbline 1808
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 1809
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 1810
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 1811
;  PORTA |= 0x10;		 	// CS high
	sbi 0x1b,4
	.dbline 1813
;  
;  PORTA &= ~0x10;	 	  // CS low 
	cbi 0x1b,4
	.dbline 1814
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 1815
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 1816
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R20,R16
	.dbline 1817
;  PORTA |= 0x10;		 	// CS high
	sbi 0x1b,4
	.dbline 1819
;  
;  return data;
	.dbline -2
L543:
	xcall pop_gset2
	.dbline 0 ; func end
	ret
	.dbsym r data 20 c
	.dbsym r header 20 c
	.dbsym r address 22 c
	.dbend
	.dbfunc e CS8416_read2 _CS8416_read2 fc
;           data -> R20
;         header -> R20
;        address -> R22
	.even
_CS8416_read2::
	xcall push_gset2
	mov R22,R16
	.dbline -1
	.dbline 1824
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read2(unsigned char address)
; {
	.dbline 1828
;  unsigned char header;
;  unsigned char data;
;  
;  PORTA &= ~0x20;	 	  // CS low 
	cbi 0x1b,5
	.dbline 1829
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 1830
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 1831
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 1832
;  PORTA |= 0x20;		 	// CS high
	sbi 0x1b,5
	.dbline 1834
;  
;  PORTA &= ~0x20;	 	  // CS low 
	cbi 0x1b,5
	.dbline 1835
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 1836
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 1837
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R20,R16
	.dbline 1838
;  PORTA |= 0x20;		 	// CS high
	sbi 0x1b,5
	.dbline 1840
;  
;  return data;
	.dbline -2
L544:
	xcall pop_gset2
	.dbline 0 ; func end
	ret
	.dbsym r data 20 c
	.dbsym r header 20 c
	.dbsym r address 22 c
	.dbend
	.dbfunc e CS8416_read3 _CS8416_read3 fc
;           data -> R20
;         header -> R20
;        address -> R22
	.even
_CS8416_read3::
	xcall push_gset2
	mov R22,R16
	.dbline -1
	.dbline 1845
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read3(unsigned char address)
; {
	.dbline 1849
;  unsigned char header;
;  unsigned char data;
;  
;  PORTA &= ~0x40;	 	  // CS low 
	cbi 0x1b,6
	.dbline 1850
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 1851
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 1852
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 1853
;  PORTA |= 0x40;		 	// CS high
	sbi 0x1b,6
	.dbline 1855
;  
;  PORTA &= ~0x40;	 	  // CS low 
	cbi 0x1b,6
	.dbline 1856
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 1857
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 1858
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R20,R16
	.dbline 1859
;  PORTA |= 0x40;		 	// CS high
	sbi 0x1b,6
	.dbline 1861
;  
;  return data;
	.dbline -2
L545:
	xcall pop_gset2
	.dbline 0 ; func end
	ret
	.dbsym r data 20 c
	.dbsym r header 20 c
	.dbsym r address 22 c
	.dbend
	.dbfunc e CS8416_read4 _CS8416_read4 fc
;           data -> R20
;         header -> R20
;        address -> R22
	.even
_CS8416_read4::
	xcall push_gset2
	mov R22,R16
	.dbline -1
	.dbline 1866
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read4(unsigned char address)
; {
	.dbline 1870
;  unsigned char header;
;  unsigned char data;
;  
;  PORTA &= ~0x80;	 	  // CS low 
	cbi 0x1b,7
	.dbline 1871
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 1872
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 1873
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 1874
;  PORTA |= 0x80;		 	// CS high
	sbi 0x1b,7
	.dbline 1876
;  
;  PORTA &= ~0x80;	 	  // CS low 
	cbi 0x1b,7
	.dbline 1877
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 1878
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 1879
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R20,R16
	.dbline 1880
;  PORTA |= 0x80;		 	// CS high
	sbi 0x1b,7
	.dbline 1882
;  
;  return data;
	.dbline -2
L546:
	xcall pop_gset2
	.dbline 0 ; func end
	ret
	.dbsym r data 20 c
	.dbsym r header 20 c
	.dbsym r address 22 c
	.dbend
	.dbfunc e CS8416_read5 _CS8416_read5 fc
;           data -> R20
;         header -> R20
;        address -> R22
	.even
_CS8416_read5::
	xcall push_gset2
	mov R22,R16
	.dbline -1
	.dbline 1887
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read5(unsigned char address)
; {
	.dbline 1891
;  unsigned char header;
;  unsigned char data;
;  
;  PORTD &= ~0x80;	 	  // CS low 
	cbi 0x12,7
	.dbline 1892
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 1893
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 1894
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 1895
;  PORTD |= 0x80;		 	// CS high
	sbi 0x12,7
	.dbline 1897
;  
;  PORTD &= ~0x80;	 	  // CS low 
	cbi 0x12,7
	.dbline 1898
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 1899
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 1900
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R20,R16
	.dbline 1901
;  PORTD |= 0x80;		 	// CS high
	sbi 0x12,7
	.dbline 1903
;  
;  return data;
	.dbline -2
L547:
	xcall pop_gset2
	.dbline 0 ; func end
	ret
	.dbsym r data 20 c
	.dbsym r header 20 c
	.dbsym r address 22 c
	.dbend
	.dbfunc e CS8416_read_data _CS8416_read_data fc
;              i -> R16
;        data_in -> R18
	.even
_CS8416_read_data::
	.dbline -1
	.dbline 1908
; }
; /*****************************************************************/
; // call this routine to write data  
; unsigned char CS8416_read_data(void)
; {
	.dbline 1911
;  unsigned char i,data_in;
; 
;  PORTD &= ~0x02;		  // have clock low
	cbi 0x12,1
	.dbline 1912
;  data_in = 0;			  // reset the data register
	clr R18
	.dbline 1914
;  
;  for (i=0;i<BIT_COUNTER;i++)
	clr R16
	xjmp L552
L549:
	.dbline 1915
;  {
	.dbline 1917
;  
;   data_in = data_in << 1;	 // left shift 1 place
	lsl R18
	.dbline 1919
; 
;   if ((PIND & 0x40) == 0) 
	sbic 0x10,6
	rjmp L553
	.dbline 1920
;   	 data_in &= ~0x01;	  // read 0 for data
	andi R18,254
	xjmp L554
L553:
	.dbline 1922
;   else
;   	 data_in |= 0x01;	  // read 1 for data
	ori R18,1
L554:
	.dbline 1924
	sbi 0x12,1
	.dbline 1925
	cbi 0x12,1
	.dbline 1926
L550:
	.dbline 1914
	inc R16
L552:
	.dbline 1914
	cpi R16,8
	brlo L549
	.dbline 1927
;   
;   PORTD |= 0x02;  // clock high
;   PORTD &= ~0x02; // clock low
;  }
;  return data_in;
	mov R16,R18
	.dbline -2
L548:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbsym r data_in 18 c
	.dbend
	.dbfunc e RESET_CS8416 _RESET_CS8416 fV
	.even
_RESET_CS8416::
	.dbline -1
	.dbline 1931
; }
; /*****************************************************************/
; void RESET_CS8416(void)
; {
	.dbline 1932
;  if ((Astatus == 0) && lock_status != LOCKED){ 
	lds R2,_Astatus
	tst R2
	brne L556
	lds R24,_lock_status
	cpi R24,1
	breq L556
	.dbline 1932
	.dbline 1934
;     //system is not locked and was previously not locked
;     lock_status = NO_LOCK;	  	  // system is not locked
	clr R2
	sts _lock_status,R2
	.dbline 1935
; 	if (lock_counter <= (3*LOCK_COUNTER))  //increment counter, the value that is important is that it is greater than LOCK_COUNTER
	ldi R24,600
	ldi R25,2
	lds R2,_lock_counter
	lds R3,_lock_counter+1
	cp R24,R2
	cpc R25,R3
	brsh X13
	xjmp L557
X13:
	.dbline 1936
; 	   lock_counter++;			  // increment counter
	movw R24,R2
	adiw R24,1
	sts _lock_counter+1,R25
	sts _lock_counter,R24
	.dbline 1937
; 	}
	xjmp L557
L556:
	.dbline 1939
;  
;  else if ((Astatus == 0) && lock_status == LOCKED){ 
	lds R2,_Astatus
	tst R2
	brne L560
	lds R24,_lock_status
	cpi R24,1
	brne L560
	.dbline 1939
	.dbline 1941
;     //system is not locked and was previously locked
;     lock_status = NO_LOCK;	  	  // system is not locked
	clr R2
	sts _lock_status,R2
	.dbline 1942
; 	}
	xjmp L561
L560:
	.dbline 1944
;  
;  else if ((Astatus != 0) && lock_status != LOCKED && lock_counter >= LOCK_COUNTER){ 
	lds R2,_Astatus
	tst R2
	brne X14
	xjmp L562
X14:
	lds R24,_lock_status
	cpi R24,1
	brne X15
	xjmp L562
X15:
	lds R24,_lock_counter
	lds R25,_lock_counter+1
	cpi R24,200
	ldi R30,0
	cpc R25,R30
	brlo L562
	.dbline 1944
	.dbline 1946
;  	//system is locked and was previously not locked
;     CS8416_write1(0x04,0x00); // stop operation of CS8416 RUN=0 
	clr R18
	ldi R16,4
	xcall _CS8416_write1
	.dbline 1947
;  	CS8416_write2(0x04,0x00); // stop operation of CS8416 RUN=0 
	clr R18
	ldi R16,4
	xcall _CS8416_write2
	.dbline 1948
;  	CS8416_write3(0x04,0x00); // stop operation of CS8416 RUN=0 
	clr R18
	ldi R16,4
	xcall _CS8416_write3
	.dbline 1949
;  	CS8416_write4(0x04,0x00); // stop operation of CS8416 RUN=0 
	clr R18
	ldi R16,4
	xcall _CS8416_write4
	.dbline 1951
;  	
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 1953
; 	
; 	CS8416_write1(0x04,0x80); // normal operation of CS8416 RUN=1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write1
	.dbline 1954
;  	CS8416_write2(0x04,0x80); // normal operation of CS8416 RUN=1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write2
	.dbline 1955
;  	CS8416_write3(0x04,0x80); // normal operation of CS8416 RUN=1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write3
	.dbline 1956
;  	CS8416_write4(0x04,0x80); // normal operation of CS8416 RUN=1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write4
	.dbline 1958
;  	
; 	PORTE &= ~0x04;		 		 // reset the DOLBY card (RST)
	cbi 0x3,2
	.dbline 1959
;  	wait_us(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_us
	.dbline 1960
; 	lock_status = LOCKED;	  	 //system is locked
	ldi R24,1
	sts _lock_status,R24
	.dbline 1961
; 	lock_counter = 0;	  		 //restart counter
	clr R2
	clr R3
	sts _lock_counter+1,R3
	sts _lock_counter,R2
	.dbline 1962
; 	PORTE |= 0x04;		 		 // take the DOLBY card out of reset (RST)
	sbi 0x3,2
	.dbline 1965
; 
; 	//reset METADATA buffer
; 	frame_sync = NO;	 
	sts _frame_sync,R2
	.dbline 1966
; 	buffer_full = NO;	 
	sts _buffer_full,R2
	.dbline 1967
;  	}
	xjmp L563
L562:
	.dbline 1969
; 
;   else { 
	.dbline 1971
;   	//system is locked and was already locked
;   	PORTE |= 0x10;		  		// take CS8416 out of reset
	sbi 0x3,4
	.dbline 1972
; 	lock_status = LOCKED;	  	// system is locked
	ldi R24,1
	sts _lock_status,R24
	.dbline 1973
; 	lock_counter = 0;	  		//restart counter
	clr R2
	clr R3
	sts _lock_counter+1,R3
	sts _lock_counter,R2
	.dbline 1974
; 	}	
L563:
L561:
L557:
	.dbline -2
L555:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e RESET_CS8416_REF _RESET_CS8416_REF fV
	.even
_RESET_CS8416_REF::
	.dbline -1
	.dbline 1978
; }
; /*****************************************************************/
; void RESET_CS8416_REF(void)
; {
	.dbline 1979
;  if (((Astatus & 0x10) != 0) && (ref_lock_status != LOCKED)){ 
	lds R2,_Astatus
	sbrs R2,4
	rjmp L565
	lds R24,_ref_lock_status
	cpi R24,1
	breq L565
	.dbline 1979
	.dbline 1981
;     //system is not locked and was previously not locked
;     ref_lock_status = NO_LOCK;	  	  // system is not locked
	clr R2
	sts _ref_lock_status,R2
	.dbline 1982
; 	if (ref_lock_counter <= (3*LOCK_COUNTER))  //increment counter, the value that is important is that it is greater than LOCK_COUNTER
	ldi R24,600
	ldi R25,2
	lds R2,_ref_lock_counter
	lds R3,_ref_lock_counter+1
	cp R24,R2
	cpc R25,R3
	brsh X16
	xjmp L566
X16:
	.dbline 1983
; 	   ref_lock_counter++;			  // increment counter
	movw R24,R2
	adiw R24,1
	sts _ref_lock_counter+1,R25
	sts _ref_lock_counter,R24
	.dbline 1984
; 	}
	xjmp L566
L565:
	.dbline 1986
;  
;  else if (((Astatus & 0x10) != 0) && (ref_lock_status == LOCKED)){ 
	lds R2,_Astatus
	sbrs R2,4
	rjmp L569
	lds R24,_ref_lock_status
	cpi R24,1
	brne L569
	.dbline 1986
	.dbline 1988
;     //system is not locked and was previously locked
;     ref_lock_status = NO_LOCK;	  	  // system is not locked
	clr R2
	sts _ref_lock_status,R2
	.dbline 1989
;  	}
	xjmp L570
L569:
	.dbline 1991
;  
;  else if (((Astatus & 0x10) == 0) && (ref_lock_status != LOCKED) && (ref_lock_counter >= LOCK_COUNTER)){ 
	lds R2,_Astatus
	sbrc R2,4
	rjmp L571
	lds R24,_ref_lock_status
	cpi R24,1
	breq L571
	lds R24,_ref_lock_counter
	lds R25,_ref_lock_counter+1
	cpi R24,200
	ldi R30,0
	cpc R25,R30
	brlo L571
	.dbline 1991
	.dbline 1997
;  	//system is locked and was previously not locked
;     //CS8416_write_ALL(0x04,0x00); // stop operation of CS8416 RUN=0 
;  	//wait_ms(500);
; 	//CS8416_write_ALL(0x04,0x80); // normal operation of CS8416 RUN=1
;  	
; 	PORTE &= ~0x04;		 		 // reset the DOLBY card (RST)
	cbi 0x3,2
	.dbline 1998
;  	wait_us(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_us
	.dbline 1999
; 	ref_lock_status = LOCKED;	 // system is locked
	ldi R24,1
	sts _ref_lock_status,R24
	.dbline 2000
; 	ref_lock_counter = 0;	  	 // restart counter
	clr R2
	clr R3
	sts _ref_lock_counter+1,R3
	sts _ref_lock_counter,R2
	.dbline 2001
; 	PORTE |= 0x04;		 		 // take the DOLBY card out of reset (RST)
	sbi 0x3,2
	.dbline 2004
; 
; 	//reset METADATA buffer
; 	frame_sync = NO;	 
	sts _frame_sync,R2
	.dbline 2005
; 	buffer_full = NO;	 
	sts _buffer_full,R2
	.dbline 2006
;  	}
	xjmp L572
L571:
	.dbline 2008
; 
;   else { 
	.dbline 2010
;   	//system is locked and was already locked
;   	PORTE |= 0x10;		  		// take CS8416 out of reset
	sbi 0x3,4
	.dbline 2011
; 	ref_lock_status = LOCKED;	  	// system is locked
	ldi R24,1
	sts _ref_lock_status,R24
	.dbline 2012
; 	ref_lock_counter = 0;	  		//restart counter
	clr R2
	clr R3
	sts _ref_lock_counter+1,R3
	sts _ref_lock_counter,R2
	.dbline 2013
; 	}	
L572:
L570:
L566:
	.dbline -2
L564:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e CS8416_READ_LOCK_ALL _CS8416_READ_LOCK_ALL fc
;         status -> R20
;              i -> R22
	.even
_CS8416_READ_LOCK_ALL::
	xcall push_gset2
	.dbline -1
	.dbline 2017
; }
; /*****************************************************************/
; unsigned char CS8416_READ_LOCK_ALL(void)
; {
	.dbline 2018
;  unsigned char status=0;
	clr R20
	.dbline 2019
;  unsigned char i=0;
	clr R22
	.dbline 2021
;  
;  i = CS8416_read1(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read1
	mov R22,R16
	.dbline 2022
;  if (i == 0)
	tst R16
	brne L574
	.dbline 2023
;  	status &= ~0x01;				// signal is locked
	andi R20,254
	xjmp L575
L574:
	.dbline 2025
;  else
;  	status |= 0x01;					// signal is not locked
	ori R20,1
L575:
	.dbline 2027
; 
;  i = CS8416_read2(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read2
	mov R22,R16
	.dbline 2028
;  if (i == 0)
	tst R16
	brne L576
	.dbline 2029
;  	status &= ~0x02;				// signal is locked
	andi R20,253
	xjmp L577
L576:
	.dbline 2031
;  else
;  	status |= 0x02;					// signal is not locked
	ori R20,2
L577:
	.dbline 2033
; 	
;  i = CS8416_read3(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read3
	mov R22,R16
	.dbline 2034
;  if (i == 0)
	tst R16
	brne L578
	.dbline 2035
;  	status &= ~0x04;				// signal is locked
	andi R20,251
	xjmp L579
L578:
	.dbline 2037
;  else
;  	status |= 0x04;					// signal is not locked
	ori R20,4
L579:
	.dbline 2039
; 	
;  i = CS8416_read4(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read4
	mov R22,R16
	.dbline 2040
;  if (i == 0)
	tst R16
	brne L580
	.dbline 2041
;  	status &= ~0x08;				// signal is locked
	andi R20,247
	xjmp L581
L580:
	.dbline 2043
;  else
;  	status |= 0x08;					// signal is not locked
	ori R20,8
L581:
	.dbline 2045
; 	
;  i = CS8416_read5(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read5
	mov R22,R16
	.dbline 2046
;  if (i == 0)
	tst R16
	brne L582
	.dbline 2047
;  	status &= ~0x10;				// signal is locked
	andi R20,239
	xjmp L583
L582:
	.dbline 2049
;  else
;  	status |= 0x10;					// signal is not locked
	ori R20,16
L583:
	.dbline 2051
;  
;  return status;
	mov R16,R20
	.dbline -2
L573:
	xcall pop_gset2
	.dbline 0 ; func end
	ret
	.dbsym r status 20 c
	.dbsym r i 22 c
	.dbend
	.dbfunc e CS8416_READ_AUDIO_ALL _CS8416_READ_AUDIO_ALL fc
;         status -> R20
;              i -> R22
	.even
_CS8416_READ_AUDIO_ALL::
	xcall push_gset2
	.dbline -1
	.dbline 2055
; }
; /*****************************************************************/
; unsigned char CS8416_READ_AUDIO_ALL(void)
; {
	.dbline 2056
;  unsigned char status=0;
	clr R20
	.dbline 2057
;  unsigned char i=0;
	clr R22
	.dbline 2059
;  
;  i = CS8416_read1(0x0B);	   		// read the pcm bit
	ldi R16,11
	xcall _CS8416_read1
	mov R22,R16
	.dbline 2060
;  if ((i & PCM_MASK) == 0)
	sbrc R16,6
	rjmp L585
	.dbline 2061
;  	status |= 0x01;					// signal is not PCM audio
	ori R20,1
	xjmp L586
L585:
	.dbline 2063
;  else
;  	status &= ~0x01;				// signal is PCM audio
	andi R20,254
L586:
	.dbline 2065
; 
;  i = CS8416_read2(0x0B);	   		// read the pcm bit
	ldi R16,11
	xcall _CS8416_read2
	mov R22,R16
	.dbline 2066
;  if ((i & PCM_MASK) == 0)
	sbrc R16,6
	rjmp L587
	.dbline 2067
;  	status |= 0x02;					// signal is not PCM audio
	ori R20,2
	xjmp L588
L587:
	.dbline 2069
;  else
;  	status &= ~0x02;				// signal is PCM audio
	andi R20,253
L588:
	.dbline 2071
; 	
;  i = CS8416_read3(0x0B);	   		// read the pcm bit
	ldi R16,11
	xcall _CS8416_read3
	mov R22,R16
	.dbline 2072
;  if ((i & PCM_MASK) == 0)
	sbrc R16,6
	rjmp L589
	.dbline 2073
;  	status |= 0x04;					// signal is not PCM audio
	ori R20,4
	xjmp L590
L589:
	.dbline 2075
;  else
;  	status &= ~0x04;				// signal is PCM audio
	andi R20,251
L590:
	.dbline 2077
; 	
;  i = CS8416_read4(0x0B);	   		// read the pcm bit
	ldi R16,11
	xcall _CS8416_read4
	mov R22,R16
	.dbline 2078
;  if ((i & PCM_MASK) == 0)
	sbrc R16,6
	rjmp L591
	.dbline 2079
;   	status |= 0x08;					// signal is not PCM audio
	ori R20,8
	xjmp L592
L591:
	.dbline 2081
;  else
;  	status &= ~0x08;				// signal is PCM audio
	andi R20,247
L592:
	.dbline 2089
; 
; /* i = CS8416_read5(0x0B);	   		// read the pcm bit
;  if ((i & IEC61937_MASK) != 0)
;   	status |= 0x10;					// signal is not PCM audio
;  else
;  	status &= ~0x10;				// signal is PCM audio
; 	*/	
;  return status;
	mov R16,R20
	.dbline -2
L584:
	xcall pop_gset2
	.dbline 0 ; func end
	ret
	.dbsym r status 20 c
	.dbsym r i 22 c
	.dbend
	.dbfunc e init_DOLBY_CAT552 _init_DOLBY_CAT552 fV
	.even
_init_DOLBY_CAT552::
	.dbline -1
	.dbline 2094
; }
; 
; /*****************************************************************/
; void init_DOLBY_CAT552(void)
; {
	.dbline -2
L593:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e altera_init _altera_init fV
	.even
_altera_init::
	.dbline -1
	.dbline 2120
;  /*
;  PORTC |= 0x30;				 // Aux channel should always output Lt/Rt (MAP0/1)
;  PORTC |= 0x08;				 // PCM metadata is enabled (PME)
;  PORTC |= 0x07;				 // Aux Channel program select in Dolby E=1 (PRG0/1/2)
;  
;  PORTG |= 0x10;				 // Pulldown Mode in Dolby E is disabled (PDN)
;  PORTG |= 0x08;				 // Serial Control Port is disabled (CPE)
;  
;  PORTG |= 0x03;
;  
;  PORTD |= 0x70;				 // Dolby listening mode (DD=Full, Dolby E=Dialnorm disable)(DLM0/1/2)
;  
;  PORTB |= 0x80;				 // AES channel select is channel 1 (ACS)
;  PORTB |= 0x20;				 // Pro logic disabled (PLE)
;  PORTB |= 0x40;				 // Pro logic select is Pro Logic 1 (PLS)
;  PORTB |= 0x10;				 // No Program Play mode in Dolby E (PGP)
;  
;  PORTC |= 0x40;				 // take the DOLBY card out of reset (RST)
;   */
; }
; 
; /****************************************************************/
; /*						This is for the ALTERA					*/
; /****************************************************************/
; void altera_init(void)
; {
	.dbline 2121
;  PORTB |= 0x80;		  //ALTERA RESET
	sbi 0x18,7
	.dbline -2
L594:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e ALTERA_IN_NORMAL_OPERATION _ALTERA_IN_NORMAL_OPERATION fV
	.even
_ALTERA_IN_NORMAL_OPERATION::
	.dbline -1
	.dbline 2125
; }
; /*********************************************************************/
; void ALTERA_IN_NORMAL_OPERATION(void)
; {
	.dbline 2126
;  PORTB &= ~0x80;		  //ALTERA NOT IN CONFIG MODE (ALTERA_RESET = 0)
	cbi 0x18,7
	.dbline -2
L595:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e ALTERA_IN_RESET _ALTERA_IN_RESET fV
	.even
_ALTERA_IN_RESET::
	.dbline -1
	.dbline 2129
;  }
; void ALTERA_IN_RESET(void)
; {
	.dbline 2130
;  PORTB |= 0x80;		  	  //ALTERA IN CONFIG MODE (ALTERA_RESET = 1)
	sbi 0x18,7
	.dbline -2
L596:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e CD_DETECTED_ALTERA_IN_NORMAL_OPERATION _CD_DETECTED_ALTERA_IN_NORMAL_OPERATION fV
	.even
_CD_DETECTED_ALTERA_IN_NORMAL_OPERATION::
	.dbline -1
	.dbline 2133
; }
; void CD_DETECTED_ALTERA_IN_NORMAL_OPERATION(void)
; {
	.dbline 2134
;  PORTB |= 0x20;			  //ALTERA10 SWITCH CONTROLLED (ALTERA10 = 1)
	sbi 0x18,5
	.dbline -2
L597:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e CD_NOT_DETECTED_ALTERA_IN_RESET _CD_NOT_DETECTED_ALTERA_IN_RESET fV
	.even
_CD_NOT_DETECTED_ALTERA_IN_RESET::
	.dbline -1
	.dbline 2137
; }
; void CD_NOT_DETECTED_ALTERA_IN_RESET(void)
; {
	.dbline 2138
;  PORTB &= ~0x20;		  //ALTERA10 SWITCH CONTROLLED (ALTERA10 = 0)
	cbi 0x18,5
	.dbline -2
L598:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e RESET_VECTOR_init _RESET_VECTOR_init fV
	.even
_RESET_VECTOR_init::
	.dbline -1
	.dbline 2141
; }
; void RESET_VECTOR_init(void)
; {
	.dbline 2142
;  PORTC = PORTC & RESET_MASK;		// SET RESET VECTORS TO 0
	in R24,0x15
	andi R24,240
	out 0x15,R24
	.dbline -2
L599:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e CONFIGURE_ALTERA _CONFIGURE_ALTERA fV
	.even
_CONFIGURE_ALTERA::
	.dbline -1
	.dbline 2172
; }
; /********************************************************************
; void TRANSLATE_RESET_VECTOR(unsigned char error1, unsigned char error2, unsigned char error3, unsigned char error4)
; {
;  RESET_VECTOR = 0x0F;			   //assume no errors
;  
;  if (error1 == 0)				   //error has occurred if error1=0
;  	RESET_VECTOR &= ~0x01;		   //altera0
;  if (error2 == 0)				   //error has occurred if error2=0
;  	RESET_VECTOR &= ~0x02;		   //altera1
;  if (error3 == 0)				   //error has occurred if error3=0
;  	RESET_VECTOR &= ~0x04;		   //altera2
;  if (error4 == 0)				   //error has occurred if error4=0
;  	RESET_VECTOR &= ~0x08;		   //altera3
; }
; /********************************************************************
; //	data1 = the current status of the REGISTER to be modified
; //  mask = the bits within the register not to be modified
; //  returns the modified value of the REGISTER with RESET_VECTOR
; //  e.g. PORTD=PROCESS_RESET_VECTOR(PORTD, MASK1);
; 
; unsigned char PROCESS_RESET_VECTOR(unsigned char data1, unsigned char mask)
; {
;  data1 = (data1 & mask) | RESET_VECTOR; 	 		// isolate bits with mask
;  
;  return data1;
; }
; /*********************************************************************/
; void CONFIGURE_ALTERA(void)
; {
	.dbline 2173
;  ALTERA_IN_RESET();
	xcall _ALTERA_IN_RESET
	.dbline 2174
;  CD_NOT_DETECTED_ALTERA_IN_RESET();
	xcall _CD_NOT_DETECTED_ALTERA_IN_RESET
	.dbline 2176
;  //RESET_VECTOR_init();
;  wait_ms(100);
	ldi R16,100
	ldi R17,0
	xcall _wait_ms
	.dbline 2177
;  wait_ms(100);
	ldi R16,100
	ldi R17,0
	xcall _wait_ms
	.dbline 2178
;  ALTERA_IN_NORMAL_OPERATION();
	xcall _ALTERA_IN_NORMAL_OPERATION
	.dbline -2
L600:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e ALIGNMENT_CHECK _ALIGNMENT_CHECK fc
;              i -> R16
	.even
_ALIGNMENT_CHECK::
	.dbline -1
	.dbline 2186
; }
; /*********************************************************************/
; // data = the current status of the REGISTER that contains the ALIGNMENT DATA
; // returns the 1 if data is correct, 0 if incorrect
; // e.g. ERROR=ALIGNMENT_CHECK();
; 
; unsigned char ALIGNMENT_CHECK(void)
; {
	.dbline 2187
;  unsigned char i = 1;
	ldi R16,1
	.dbline 2189
;  
;  if ((ALTERA_BUFFER_in[0] == ALIGNED_DATA0) && (ALTERA_BUFFER_in[1] == ALIGNED_DATA1) && (ALTERA_BUFFER_in[2] == ALIGNED_DATA2) && (ALTERA_BUFFER_in[3] == ALIGNED_DATA3))
	lds R24,_ALTERA_BUFFER_in
	cpi R24,86
	brne L602
	lds R24,_ALTERA_BUFFER_in+1
	cpi R24,49
	brne L602
	lds R24,_ALTERA_BUFFER_in+2
	cpi R24,48
	brne L602
	lds R24,_ALTERA_BUFFER_in+3
	cpi R24,48
	brne L602
	.dbline 2190
;  	i = 1; 	 				 
	xjmp L603
L602:
	.dbline 2192
;  else
;  	i = 0;					 // an error has occurred
	clr R16
L603:
	.dbline 2194
; 	
;  return i;
	.dbline -2
L601:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.dbfunc e LOAD_ALTERA _LOAD_ALTERA fV
;           even -> R16
;          index -> R18
	.even
_LOAD_ALTERA::
	.dbline -1
	.dbline 2198
; }
; /*****************************************************************/
; void LOAD_ALTERA(void)
; {
	.dbline 2199
;  unsigned char index=0;
	clr R18
	.dbline 2200
;  unsigned char even=YES;
	ldi R16,1
	xjmp L609
L608:
	.dbline 2202
;  
;  while (index < ALTERA_BUFFER){
	.dbline 2203
;  	if (even == YES){
	cpi R16,1
	brne L611
	.dbline 2203
	.dbline 2204
; 	   ALTERA_BUFFER_out[index] = 0x81;
	ldi R24,<_ALTERA_BUFFER_out
	ldi R25,>_ALTERA_BUFFER_out
	mov R30,R18
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,129
	std z+0,R24
	.dbline 2205
; 	   even = NO;
	clr R16
	.dbline 2206
; 	   index++;
	inc R18
	.dbline 2207
; 	   }
	xjmp L612
L611:
	.dbline 2208
; 	else{
	.dbline 2209
; 	   ALTERA_BUFFER_out[index] = 0x7E;
	ldi R24,<_ALTERA_BUFFER_out
	ldi R25,>_ALTERA_BUFFER_out
	mov R30,R18
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,126
	std z+0,R24
	.dbline 2210
; 	   even = YES;
	ldi R16,1
	.dbline 2211
; 	   index++;
	inc R18
	.dbline 2212
; 	   }
L612:
	.dbline 2213
L609:
	.dbline 2202
	cpi R18,80
	brlo L608
	.dbline -2
L607:
	.dbline 0 ; func end
	ret
	.dbsym r even 16 c
	.dbsym r index 18 c
	.dbend
	.dbfunc e ALTERA_SORT _ALTERA_SORT fV
	.even
_ALTERA_SORT::
	.dbline -1
	.dbline 2217
; 	 }
; }
; /*****************************************************************/
; void ALTERA_SORT(void)
; {
	.dbline 2219
;  // 32 BITS (REG 1)	  		RESERVED
;  ALTERA_BUFFER_out[0] = 0;
	clr R2
	sts _ALTERA_BUFFER_out,R2
	.dbline 2220
;  ALTERA_BUFFER_out[1] = 0;
	sts _ALTERA_BUFFER_out+1,R2
	.dbline 2221
;  ALTERA_BUFFER_out[2] = 0;
	sts _ALTERA_BUFFER_out+2,R2
	.dbline 2222
;  ALTERA_BUFFER_out[3] = mode;
	lds R2,_mode
	sts _ALTERA_BUFFER_out+3,R2
	.dbline 2225
;  
;  // 32 BITS (REG 2)	  	  	RESERVED
;  ALTERA_BUFFER_out[4] = 0;
	clr R2
	sts _ALTERA_BUFFER_out+4,R2
	.dbline 2226
;  ALTERA_BUFFER_out[5] = 0;
	sts _ALTERA_BUFFER_out+5,R2
	.dbline 2227
;  ALTERA_BUFFER_out[6] = 0;
	sts _ALTERA_BUFFER_out+6,R2
	.dbline 2228
;  ALTERA_BUFFER_out[7] = 0;
	sts _ALTERA_BUFFER_out+7,R2
	.dbline 2231
;  
;  // 32 BITS (REG 3)	  		RESERVED
;  ALTERA_BUFFER_out[8] = 0;
	sts _ALTERA_BUFFER_out+8,R2
	.dbline 2232
;  ALTERA_BUFFER_out[9] = 0;
	sts _ALTERA_BUFFER_out+9,R2
	.dbline 2233
;  ALTERA_BUFFER_out[10] = 0;
	sts _ALTERA_BUFFER_out+10,R2
	.dbline 2234
;  ALTERA_BUFFER_out[11] = 0;
	sts _ALTERA_BUFFER_out+11,R2
	.dbline 2237
;  
;  // 32 BITS (REG 4)	  	  	RESERVED
;  ALTERA_BUFFER_out[12] = 0;
	sts _ALTERA_BUFFER_out+12,R2
	.dbline 2238
;  ALTERA_BUFFER_out[13] = 0;
	sts _ALTERA_BUFFER_out+13,R2
	.dbline 2239
;  ALTERA_BUFFER_out[14] = 0;
	sts _ALTERA_BUFFER_out+14,R2
	.dbline 2240
;  ALTERA_BUFFER_out[15] = 0;
	sts _ALTERA_BUFFER_out+15,R2
	.dbline 2243
;  
;  // 32 BITS (REG 5)	  		RESERVED
;  ALTERA_BUFFER_out[16] = 0;
	sts _ALTERA_BUFFER_out+16,R2
	.dbline 2244
;  ALTERA_BUFFER_out[17] = 0;
	sts _ALTERA_BUFFER_out+17,R2
	.dbline 2245
;  ALTERA_BUFFER_out[18] = 0;
	sts _ALTERA_BUFFER_out+18,R2
	.dbline 2246
;  ALTERA_BUFFER_out[19] = 0;
	sts _ALTERA_BUFFER_out+19,R2
	.dbline 2249
;  
;  // 32 BITS (REG 6)	  	  	RESERVED
;  ALTERA_BUFFER_out[20] = 0;
	sts _ALTERA_BUFFER_out+20,R2
	.dbline 2250
;  ALTERA_BUFFER_out[21] = 0;
	sts _ALTERA_BUFFER_out+21,R2
	.dbline 2251
;  ALTERA_BUFFER_out[22] = 0;
	sts _ALTERA_BUFFER_out+22,R2
	.dbline 2252
;  ALTERA_BUFFER_out[23] = 0;
	sts _ALTERA_BUFFER_out+23,R2
	.dbline 2255
;  
;  // 32 BITS (REG 7)	  		RESERVED
;  ALTERA_BUFFER_out[24] = 0;
	sts _ALTERA_BUFFER_out+24,R2
	.dbline 2256
;  ALTERA_BUFFER_out[25] = 0;
	sts _ALTERA_BUFFER_out+25,R2
	.dbline 2257
;  ALTERA_BUFFER_out[26] = 0;
	sts _ALTERA_BUFFER_out+26,R2
	.dbline 2258
;  ALTERA_BUFFER_out[27] = 0;
	sts _ALTERA_BUFFER_out+27,R2
	.dbline 2261
;  
;  // 32 BITS (REG 8)	  	  	RESERVED
;  ALTERA_BUFFER_out[28] = 0;
	sts _ALTERA_BUFFER_out+28,R2
	.dbline 2262
;  ALTERA_BUFFER_out[29] = 0;
	sts _ALTERA_BUFFER_out+29,R2
	.dbline 2263
;  ALTERA_BUFFER_out[30] = 0;
	sts _ALTERA_BUFFER_out+30,R2
	.dbline 2264
;  ALTERA_BUFFER_out[31] = 0;
	sts _ALTERA_BUFFER_out+31,R2
	.dbline 2267
;  
;  // 32 BITS (REG 9)	  		RESERVED
;  ALTERA_BUFFER_out[32] = 0;
	sts _ALTERA_BUFFER_out+32,R2
	.dbline 2268
;  ALTERA_BUFFER_out[33] = 0;
	sts _ALTERA_BUFFER_out+33,R2
	.dbline 2269
;  ALTERA_BUFFER_out[34] = 0;
	sts _ALTERA_BUFFER_out+34,R2
	.dbline 2270
;  ALTERA_BUFFER_out[35] = 0;
	sts _ALTERA_BUFFER_out+35,R2
	.dbline 2273
;  
;  // 32 BITS (REG 10)	  	RESERVED
;  ALTERA_BUFFER_out[36] = 0;
	sts _ALTERA_BUFFER_out+36,R2
	.dbline 2274
;  ALTERA_BUFFER_out[37] = 0;
	sts _ALTERA_BUFFER_out+37,R2
	.dbline 2275
;  ALTERA_BUFFER_out[38] = 0;
	sts _ALTERA_BUFFER_out+38,R2
	.dbline 2276
;  ALTERA_BUFFER_out[39] = 0;
	sts _ALTERA_BUFFER_out+39,R2
	.dbline 2279
;  
;  // 32 BITS (REG 11)	  	OUTPUT MIX
;  ALTERA_BUFFER_out[40] = output1;	// OUT 1 GAIN
	lds R2,_output1
	sts _ALTERA_BUFFER_out+40,R2
	.dbline 2280
;  ALTERA_BUFFER_out[41] = output2;	// OUT 2 GAIN
	lds R2,_output2
	sts _ALTERA_BUFFER_out+41,R2
	.dbline 2281
;  ALTERA_BUFFER_out[42] = output3;	// OUT 3 GAIN
	lds R2,_output3
	sts _ALTERA_BUFFER_out+42,R2
	.dbline 2282
;  ALTERA_BUFFER_out[43] = output4;	// OUT 4 GAIN
	lds R2,_output4
	sts _ALTERA_BUFFER_out+43,R2
	.dbline 2285
;  
;  // 32 BITS (REG 12)	   	LEFT SPEAKER MONITOR OUTPUT
;  ALTERA_BUFFER_out[44] = volume1L;	// CH 1 MIX GAIN
	lds R2,_volume1L
	sts _ALTERA_BUFFER_out+44,R2
	.dbline 2286
;  ALTERA_BUFFER_out[45] = volume2L;  // CH 2 MIX GAIN
	lds R2,_volume2L
	sts _ALTERA_BUFFER_out+45,R2
	.dbline 2287
;  ALTERA_BUFFER_out[46] = volume3L;  // CH 3 MIX GAIN
	lds R2,_volume3L
	sts _ALTERA_BUFFER_out+46,R2
	.dbline 2288
;  ALTERA_BUFFER_out[47] = volume4L;  // CH 4 MIX GAIN
	lds R2,_volume4L
	sts _ALTERA_BUFFER_out+47,R2
	.dbline 2291
;  
;  // 32 BITS (REG 13)	   	LEFT SPEAKER MONITOR OUTPUT
;  ALTERA_BUFFER_out[48] = volume5L;	// CH 5 MIX GAIN
	lds R2,_volume5L
	sts _ALTERA_BUFFER_out+48,R2
	.dbline 2292
;  ALTERA_BUFFER_out[49] = volume6L;  // CH 6 MIX GAIN
	lds R2,_volume6L
	sts _ALTERA_BUFFER_out+49,R2
	.dbline 2293
;  ALTERA_BUFFER_out[50] = volume7L;  // CH 7 MIX GAIN
	lds R2,_volume7L
	sts _ALTERA_BUFFER_out+50,R2
	.dbline 2294
;  ALTERA_BUFFER_out[51] = volume8L;  // CH 8 MIX GAIN
	lds R2,_volume8L
	sts _ALTERA_BUFFER_out+51,R2
	.dbline 2297
;  
;  // 32 BITS (REG 14)	   	LEFT SPEAKER MONITOR OUTPUT
;  ALTERA_BUFFER_out[52] = volume9L;	// CH 9 MIX GAIN
	lds R2,_volume9L
	sts _ALTERA_BUFFER_out+52,R2
	.dbline 2298
;  ALTERA_BUFFER_out[53] = volume10L; // CH 10 MIX GAIN
	lds R2,_volume10L
	sts _ALTERA_BUFFER_out+53,R2
	.dbline 2299
;  ALTERA_BUFFER_out[54] = VoiceoverEnable; // VOICE OVER GAIN
	lds R2,_VoiceoverEnable
	sts _ALTERA_BUFFER_out+54,R2
	.dbline 2300
;  ALTERA_BUFFER_out[55] = DimEnable; // MAIN PROGRAM DIM GAIN
	lds R2,_DimEnable
	sts _ALTERA_BUFFER_out+55,R2
	.dbline 2303
;  
;  // 32 BITS (REG 15)	   	RIGHT SPEAKER MONITOR OUTPUT
;  ALTERA_BUFFER_out[56] = volume1R;  // CH 1 MIX GAIN
	lds R2,_volume1R
	sts _ALTERA_BUFFER_out+56,R2
	.dbline 2304
;  ALTERA_BUFFER_out[57] = volume2R;	// CH 2 MIX GAIN
	lds R2,_volume2R
	sts _ALTERA_BUFFER_out+57,R2
	.dbline 2305
;  ALTERA_BUFFER_out[58] = volume3R;  // CH 3 MIX GAIN
	lds R2,_volume3R
	sts _ALTERA_BUFFER_out+58,R2
	.dbline 2306
;  ALTERA_BUFFER_out[59] = volume4R;  // CH 4 MIX GAIN
	lds R2,_volume4R
	sts _ALTERA_BUFFER_out+59,R2
	.dbline 2309
;  
;  // 32 BITS (REG 16)	   	RIGHT SPEAKER MONITOR OUTPUT
;  ALTERA_BUFFER_out[60] = volume5R;  // CH 5 MIX GAIN
	lds R2,_volume5R
	sts _ALTERA_BUFFER_out+60,R2
	.dbline 2310
;  ALTERA_BUFFER_out[61] = volume6R;  // CH 6 MIX GAIN
	lds R2,_volume6R
	sts _ALTERA_BUFFER_out+61,R2
	.dbline 2311
;  ALTERA_BUFFER_out[62] = volume7R;  // CH 7 MIX GAIN
	lds R2,_volume7R
	sts _ALTERA_BUFFER_out+62,R2
	.dbline 2312
;  ALTERA_BUFFER_out[63] = volume8R;  // CH 8 MIX GAIN
	lds R2,_volume8R
	sts _ALTERA_BUFFER_out+63,R2
	.dbline 2315
;   
;  // 32 BITS (REG 17)	   	RIGHT SPEAKER MONITOR OUTPUT
;  ALTERA_BUFFER_out[64] = volume9R;  // CH 9 MIX GAIN
	lds R2,_volume9R
	sts _ALTERA_BUFFER_out+64,R2
	.dbline 2316
;  ALTERA_BUFFER_out[65] = volume10R; // CH 10 MIX GAIN
	lds R2,_volume10R
	sts _ALTERA_BUFFER_out+65,R2
	.dbline 2317
;  ALTERA_BUFFER_out[66] = 0; // CH X MIX GAIN
	clr R2
	sts _ALTERA_BUFFER_out+66,R2
	.dbline 2318
;  ALTERA_BUFFER_out[67] = mode2volume; // MODE 2 VOLUME LEVEL
	lds R2,_mode2volume
	sts _ALTERA_BUFFER_out+67,R2
	.dbline 2321
;  
;  // 32 BITS (REG 18)   	 	RESERVED
;  ALTERA_BUFFER_out[68] = 0; 
	clr R2
	sts _ALTERA_BUFFER_out+68,R2
	.dbline 2322
;  ALTERA_BUFFER_out[69] = 0;	
	sts _ALTERA_BUFFER_out+69,R2
	.dbline 2323
;  ALTERA_BUFFER_out[70] = 0; 
	sts _ALTERA_BUFFER_out+70,R2
	.dbline 2324
;  ALTERA_BUFFER_out[71] = 0; 
	sts _ALTERA_BUFFER_out+71,R2
	.dbline 2327
;  
;  // 32 BITS (REG 19)   	 	ROUTING CONTROL 2
;  ALTERA_BUFFER_out[72] = 0; // RESERVED
	sts _ALTERA_BUFFER_out+72,R2
	.dbline 2328
;  ALTERA_BUFFER_out[73] = 0; // RESERVED
	sts _ALTERA_BUFFER_out+73,R2
	.dbline 2329
;  ALTERA_BUFFER_out[74] = 0; // RESERVED
	sts _ALTERA_BUFFER_out+74,R2
	.dbline 2330
;  ALTERA_BUFFER_out[75] = 0; // RESERVED
	sts _ALTERA_BUFFER_out+75,R2
	.dbline 2337
;  
;   // 32 BITS (REG 20)   	ROUTING CONTROL 1
;  // [76] bit 31 monitor out, bit 30 demux 1/2 select, bit 29 demux select, bit 28 speaker on/off, bit 27 PLE enable, bits 26-24 Reference
;  // [77] bits 23-20 SRC bypass(=1), bits 19-16 CAT552 input(=1 input, only 1 can be set)
;  // [78] bit 15 Swap (activated by voiceover), 14-12 Ref, 11-9 AES4, 8 MSB AES3)
;  // [79] bits 7-6 AES3, 5-3 AES2, 2-0 AES1
;  ALTERA_BUFFER_out[76] = monitor_select | demux12select | demuxselect | speakerON | PLE | altera_reference_input;		
	lds R2,_demux12select
	lds R3,_monitor_select
	or R3,R2
	lds R2,_demuxselect
	or R3,R2
	lds R2,_speakerON
	or R3,R2
	lds R2,_PLE
	or R3,R2
	lds R2,_altera_reference_input
	or R3,R2
	sts _ALTERA_BUFFER_out+76,R3
	.dbline 2338
;  ALTERA_BUFFER_out[77] = bypass4 | bypass3 | bypass2 | bypass1 | altera_audio_input;		
	lds R2,_bypass3
	lds R3,_bypass4
	or R3,R2
	lds R2,_bypass2
	or R3,R2
	lds R2,_bypass1
	or R3,R2
	lds R2,_altera_audio_input
	or R3,R2
	sts _ALTERA_BUFFER_out+77,R3
	.dbline 2339
;  ALTERA_BUFFER_out[78] = swap | 0x40 | altera_aes4_input | altera_aes3_input_MSB;		
	lds R2,_altera_aes4_input
	lds R24,_swap
	ori R24,64
	or R24,R2
	lds R2,_altera_aes3_input_MSB
	or R24,R2
	sts _ALTERA_BUFFER_out+78,R24
	.dbline 2340
;  ALTERA_BUFFER_out[79] = altera_aes3_input_LSB | altera_aes2_input | altera_aes1_input; 		
	lds R2,_altera_aes2_input
	lds R3,_altera_aes3_input_LSB
	or R3,R2
	lds R2,_altera_aes1_input
	or R3,R2
	sts _ALTERA_BUFFER_out+79,R3
	.dbline -2
L613:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e ALTERA_TRANSLATE_UART0 _ALTERA_TRANSLATE_UART0 fV
	.even
_ALTERA_TRANSLATE_UART0::
	.dbline -1
	.dbline 2345
; 
; }
; /*****************************************************************/
; void ALTERA_TRANSLATE_UART0(void)
; {
	.dbline 2349
;  // volume adjustments for monitoring MODE1
;  
;  
;  if (mode == MODE2){
	lds R24,_mode
	cpi R24,2
	breq X17
	xjmp L694
X17:
	.dbline 2349
	.dbline 2350
;  	mode2volume = volume_level;
	lds R2,_volume_level
	sts _mode2volume,R2
	.dbline 2352
; 	
; 	if (audio_monitor == 0){
	lds R2,_audio_monitor
	tst R2
	breq X18
	xjmp L696
X18:
	.dbline 2352
	.dbline 2353
;  	  if (input == NO1){
	lds R24,_input
	cpi R24,49
	brne L698
	.dbline 2353
	.dbline 2354
; 	  	 volume1L = FIXED_OUTPUT_GAIN;
	ldi R24,61
	sts _volume1L,R24
	.dbline 2355
; 	  	 volume2L = 0;
	clr R2
	sts _volume2L,R2
	.dbline 2356
; 	  	 volume3L = 0;
	sts _volume3L,R2
	.dbline 2357
; 	  	 volume4L = 0;
	sts _volume4L,R2
	.dbline 2358
; 	  	 volume5L = 0;
	sts _volume5L,R2
	.dbline 2359
; 	  	 volume6L = 0;
	sts _volume6L,R2
	.dbline 2360
; 	  	 volume7L = 0;
	sts _volume7L,R2
	.dbline 2361
; 	  	 volume8L = 0;
	sts _volume8L,R2
	.dbline 2362
; 	  	 volume9L = 0;
	sts _volume9L,R2
	.dbline 2363
; 	  	 volume10L = 0;
	sts _volume10L,R2
	.dbline 2365
; 	
; 	  	 volume1R = 0;
	sts _volume1R,R2
	.dbline 2366
; 	  	 volume2R = FIXED_OUTPUT_GAIN;
	sts _volume2R,R24
	.dbline 2367
; 	  	 volume3R = 0;
	sts _volume3R,R2
	.dbline 2368
; 	  	 volume4R = 0;
	sts _volume4R,R2
	.dbline 2369
; 	  	 volume5R = 0;
	sts _volume5R,R2
	.dbline 2370
; 	  	 volume6R = 0;
	sts _volume6R,R2
	.dbline 2371
; 	  	 volume7R = 0;
	sts _volume7R,R2
	.dbline 2372
; 	  	 volume8R = 0;
	sts _volume8R,R2
	.dbline 2373
; 	  	 volume9R = 0;
	sts _volume9R,R2
	.dbline 2374
; 	  	 volume10R = 0;
	sts _volume10R,R2
	.dbline 2375
; 	  	 }
	xjmp L695
L698:
	.dbline 2376
; 	   else if (input == NO2){
	lds R24,_input
	cpi R24,50
	brne L700
	.dbline 2376
	.dbline 2377
; 	  	 volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 2378
; 	  	 volume2L = 0;
	sts _volume2L,R2
	.dbline 2379
; 	  	 volume3L = FIXED_OUTPUT_GAIN;
	ldi R24,61
	sts _volume3L,R24
	.dbline 2380
; 	  	 volume4L = 0;
	sts _volume4L,R2
	.dbline 2381
; 	  	 volume5L = 0;
	sts _volume5L,R2
	.dbline 2382
; 	  	 volume6L = 0;
	sts _volume6L,R2
	.dbline 2383
; 	  	 volume7L = 0;
	sts _volume7L,R2
	.dbline 2384
; 	  	 volume8L = 0;
	sts _volume8L,R2
	.dbline 2385
; 	  	 volume9L = 0;
	sts _volume9L,R2
	.dbline 2386
; 	  	 volume10L = 0;
	sts _volume10L,R2
	.dbline 2388
; 	
; 	  	 volume1R = 0;
	sts _volume1R,R2
	.dbline 2389
; 	  	 volume2R = 0;
	sts _volume2R,R2
	.dbline 2390
; 	  	 volume3R = 0;
	sts _volume3R,R2
	.dbline 2391
; 	  	 volume4R = FIXED_OUTPUT_GAIN;
	sts _volume4R,R24
	.dbline 2392
; 	  	 volume5R = 0;
	sts _volume5R,R2
	.dbline 2393
; 	  	 volume6R = 0;
	sts _volume6R,R2
	.dbline 2394
; 	  	 volume7R = 0;
	sts _volume7R,R2
	.dbline 2395
; 	  	 volume8R = 0;
	sts _volume8R,R2
	.dbline 2396
; 	  	 volume9R = 0;
	sts _volume9R,R2
	.dbline 2397
; 	  	 volume10R = 0;
	sts _volume10R,R2
	.dbline 2398
; 	  	 }
	xjmp L695
L700:
	.dbline 2399
; 	  else if (input == NO3){
	lds R24,_input
	cpi R24,51
	brne L702
	.dbline 2399
	.dbline 2400
; 	  	 volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 2401
; 	  	 volume2L = 0;
	sts _volume2L,R2
	.dbline 2402
; 	  	 volume3L = 0;
	sts _volume3L,R2
	.dbline 2403
; 	  	 volume4L = 0;
	sts _volume4L,R2
	.dbline 2404
; 	  	 volume5L = FIXED_OUTPUT_GAIN;
	ldi R24,61
	sts _volume5L,R24
	.dbline 2405
; 	  	 volume6L = 0;
	sts _volume6L,R2
	.dbline 2406
; 	  	 volume7L = 0;
	sts _volume7L,R2
	.dbline 2407
; 	  	 volume8L = 0;
	sts _volume8L,R2
	.dbline 2408
; 	  	 volume9L = 0;
	sts _volume9L,R2
	.dbline 2409
; 	  	 volume10L = 0;
	sts _volume10L,R2
	.dbline 2411
; 	
; 	  	 volume1R = 0;
	sts _volume1R,R2
	.dbline 2412
; 	  	 volume2R = 0;
	sts _volume2R,R2
	.dbline 2413
; 	  	 volume3R = 0;
	sts _volume3R,R2
	.dbline 2414
; 	  	 volume4R = 0;
	sts _volume4R,R2
	.dbline 2415
; 	  	 volume5R = 0;
	sts _volume5R,R2
	.dbline 2416
; 	  	 volume6R = FIXED_OUTPUT_GAIN;
	sts _volume6R,R24
	.dbline 2417
; 	  	 volume7R = 0;
	sts _volume7R,R2
	.dbline 2418
; 	  	 volume8R = 0;
	sts _volume8R,R2
	.dbline 2419
; 	  	 volume9R = 0;
	sts _volume9R,R2
	.dbline 2420
; 	  	 volume10R = 0;
	sts _volume10R,R2
	.dbline 2421
; 	  	 }
	xjmp L695
L702:
	.dbline 2422
; 	  else if (input == NO4){
	lds R24,_input
	cpi R24,52
	breq X19
	xjmp L695
X19:
	.dbline 2422
	.dbline 2423
; 	  	 volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 2424
; 	  	 volume2L = 0;
	sts _volume2L,R2
	.dbline 2425
; 	  	 volume3L = 0;
	sts _volume3L,R2
	.dbline 2426
; 	  	 volume4L = 0;
	sts _volume4L,R2
	.dbline 2427
; 	  	 volume5L = 0;
	sts _volume5L,R2
	.dbline 2428
; 	  	 volume6L = 0;
	sts _volume6L,R2
	.dbline 2429
; 	  	 volume7L = FIXED_OUTPUT_GAIN;
	ldi R24,61
	sts _volume7L,R24
	.dbline 2430
; 	  	 volume8L = 0;
	sts _volume8L,R2
	.dbline 2431
; 	  	 volume9L = 0;
	sts _volume9L,R2
	.dbline 2432
; 	  	 volume10L = 0;
	sts _volume10L,R2
	.dbline 2434
; 	
; 	  	 volume1R = 0;
	sts _volume1R,R2
	.dbline 2435
; 	  	 volume2R = 0;
	sts _volume2R,R2
	.dbline 2436
; 	  	 volume3R = 0;
	sts _volume3R,R2
	.dbline 2437
; 	  	 volume4R = 0;
	sts _volume4R,R2
	.dbline 2438
; 	  	 volume5R = 0;
	sts _volume5R,R2
	.dbline 2439
; 	  	 volume6R = 0;
	sts _volume6R,R2
	.dbline 2440
; 	  	 volume7R = 0;
	sts _volume7R,R2
	.dbline 2441
; 	  	 volume8R = FIXED_OUTPUT_GAIN;
	sts _volume8R,R24
	.dbline 2442
; 	  	 volume9R = 0;
	sts _volume9R,R2
	.dbline 2443
; 	  	 volume10R = 0;
	sts _volume10R,R2
	.dbline 2444
; 	  	 }
	.dbline 2445
; 	 }
	xjmp L695
L696:
	.dbline 2447
; 	  
;   else if (audio_monitor == chA){
	lds R24,_audio_monitor
	cpi R24,65
	breq X20
	xjmp L706
X20:
	.dbline 2447
	.dbline 2448
;  	if ((mix_channelsA_Ldata & 0x02) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,1
	rjmp L708
	.dbline 2449
; 	   volume1L = mix_gainA[0];
	lds R2,_mix_gainA
	sts _volume1L,R2
	xjmp L709
L708:
	.dbline 2451
; 	else
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
L709:
	.dbline 2453
; 	
; 	if ((mix_channelsA_Ldata & 0x04) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,2
	rjmp L710
	.dbline 2454
; 	   volume2L = mix_gainA[1];
	lds R2,_mix_gainA+1
	sts _volume2L,R2
	xjmp L711
L710:
	.dbline 2456
; 	else
; 	   volume2L = 0;
	clr R2
	sts _volume2L,R2
L711:
	.dbline 2458
; 	
; 	if ((mix_channelsA_Ldata & 0x10) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,4
	rjmp L713
	.dbline 2459
; 	   volume3L = mix_gainA[2];
	lds R2,_mix_gainA+2
	sts _volume3L,R2
	xjmp L714
L713:
	.dbline 2461
; 	else
; 	   volume3L = 0;
	clr R2
	sts _volume3L,R2
L714:
	.dbline 2463
; 	   
; 	if ((mix_channelsA_Ldata & 0x40) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,6
	rjmp L716
	.dbline 2464
; 	   volume4L = mix_gainA[3];
	lds R2,_mix_gainA+3
	sts _volume4L,R2
	xjmp L717
L716:
	.dbline 2466
; 	else
; 	   volume4L = 0;
	clr R2
	sts _volume4L,R2
L717:
	.dbline 2468
; 	   
; 	if ((mix_channelsA_Ldata & 0x01) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,0
	rjmp L719
	.dbline 2469
; 	   volume5L = mix_gainA[4];
	lds R2,_mix_gainA+4
	sts _volume5L,R2
	xjmp L720
L719:
	.dbline 2471
; 	else
; 	   volume5L = 0;
	clr R2
	sts _volume5L,R2
L720:
	.dbline 2473
; 	   
; 	if ((mix_channelsA_Ldata & 0x08) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,3
	rjmp L722
	.dbline 2474
; 	   volume6L = mix_gainA[5];
	lds R2,_mix_gainA+5
	sts _volume6L,R2
	xjmp L723
L722:
	.dbline 2476
; 	else
; 	   volume6L = 0;
	clr R2
	sts _volume6L,R2
L723:
	.dbline 2478
; 	   
; 	if ((mix_channelsA_Ldata & 0x20) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,5
	rjmp L725
	.dbline 2479
; 	   volume7L = mix_gainA[6];
	lds R2,_mix_gainA+6
	sts _volume7L,R2
	xjmp L726
L725:
	.dbline 2481
; 	else
; 	   volume7L = 0;
	clr R2
	sts _volume7L,R2
L726:
	.dbline 2483
; 	   
; 	if ((mix_channelsA_Ldata & 0x80) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,7
	rjmp L728
	.dbline 2484
; 	   volume8L = mix_gainA[7];
	lds R2,_mix_gainA+7
	sts _volume8L,R2
	xjmp L729
L728:
	.dbline 2486
; 	else
; 	   volume8L = 0;
	clr R2
	sts _volume8L,R2
L729:
	.dbline 2488
; 	   
; 	volume9L = 0;
	clr R2
	sts _volume9L,R2
	.dbline 2489
; 	volume10L = 0;
	sts _volume10L,R2
	.dbline 2491
; 	
; 	if ((mix_channelsA_Rdata & 0x02) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,1
	rjmp L731
	.dbline 2492
; 	   volume1R = mix_gainA_R[0];
	lds R2,_mix_gainA_R
	sts _volume1R,R2
	xjmp L732
L731:
	.dbline 2494
; 	else
; 	   volume1R = 0;
	clr R2
	sts _volume1R,R2
L732:
	.dbline 2496
; 	
; 	if ((mix_channelsA_Rdata & 0x04) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,2
	rjmp L733
	.dbline 2497
; 	   volume2R = mix_gainA_R[1];
	lds R2,_mix_gainA_R+1
	sts _volume2R,R2
	xjmp L734
L733:
	.dbline 2499
; 	else
; 	   volume2R = 0;
	clr R2
	sts _volume2R,R2
L734:
	.dbline 2501
; 	
; 	if ((mix_channelsA_Rdata & 0x10) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,4
	rjmp L736
	.dbline 2502
; 	   volume3R = mix_gainA_R[2];
	lds R2,_mix_gainA_R+2
	sts _volume3R,R2
	xjmp L737
L736:
	.dbline 2504
; 	else
; 	   volume3R = 0;
	clr R2
	sts _volume3R,R2
L737:
	.dbline 2506
; 	   
; 	if ((mix_channelsA_Rdata & 0x40) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,6
	rjmp L739
	.dbline 2507
; 	   volume4R = mix_gainA_R[3];
	lds R2,_mix_gainA_R+3
	sts _volume4R,R2
	xjmp L740
L739:
	.dbline 2509
; 	else
; 	   volume4R = 0;
	clr R2
	sts _volume4R,R2
L740:
	.dbline 2511
; 	   
; 	if ((mix_channelsA_Rdata & 0x01) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,0
	rjmp L742
	.dbline 2512
; 	   volume5R = mix_gainA_R[4];
	lds R2,_mix_gainA_R+4
	sts _volume5R,R2
	xjmp L743
L742:
	.dbline 2514
; 	else
; 	   volume5R = 0;
	clr R2
	sts _volume5R,R2
L743:
	.dbline 2516
; 	   
; 	if ((mix_channelsA_Rdata & 0x08) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,3
	rjmp L745
	.dbline 2517
; 	   volume6R = mix_gainA_R[5];
	lds R2,_mix_gainA_R+5
	sts _volume6R,R2
	xjmp L746
L745:
	.dbline 2519
; 	else
; 	   volume6R = 0;
	clr R2
	sts _volume6R,R2
L746:
	.dbline 2521
; 	   
; 	if ((mix_channelsA_Rdata & 0x20) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,5
	rjmp L748
	.dbline 2522
; 	   volume7R = mix_gainA_R[6];
	lds R2,_mix_gainA_R+6
	sts _volume7R,R2
	xjmp L749
L748:
	.dbline 2524
; 	else
; 	   volume7R = 0;
	clr R2
	sts _volume7R,R2
L749:
	.dbline 2526
; 	   
; 	if ((mix_channelsA_Rdata & 0x80) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,7
	rjmp L751
	.dbline 2527
; 	   volume8R = mix_gainA_R[7];
	lds R2,_mix_gainA_R+7
	sts _volume8R,R2
	xjmp L752
L751:
	.dbline 2529
; 	else
; 	   volume8R = 0;
	clr R2
	sts _volume8R,R2
L752:
	.dbline 2531
; 	   
; 	volume9R = 0;
	clr R2
	sts _volume9R,R2
	.dbline 2532
; 	volume10R = 0;
	sts _volume10R,R2
	.dbline 2533
; 	}
	xjmp L695
L706:
	.dbline 2534
;   else if (audio_monitor == chB){
	lds R24,_audio_monitor
	cpi R24,66
	breq X21
	xjmp L754
X21:
	.dbline 2534
	.dbline 2535
;  	if ((mix_channelsB_Ldata & 0x02) != 0)
	lds R2,_mix_channelsB_Ldata
	sbrs R2,1
	rjmp L756
	.dbline 2536
; 	   volume1L = mix_gainB[0];
	lds R2,_mix_gainB
	sts _volume1L,R2
	xjmp L757
L756:
	.dbline 2538
; 	else
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
L757:
	.dbline 2540
; 	
; 	if ((mix_channelsB_Ldata & 0x04) != 0)
	lds R2,_mix_channelsB_Ldata
	sbrs R2,2
	rjmp L758
	.dbline 2541
; 	   volume2L = mix_gainB[1];
	lds R2,_mix_gainB+1
	sts _volume2L,R2
	xjmp L759
L758:
	.dbline 2543
; 	else
; 	   volume2L = 0;
	clr R2
	sts _volume2L,R2
L759:
	.dbline 2545
; 	
; 	if ((mix_channelsB_Ldata & 0x10) != 0)
	lds R2,_mix_channelsB_Ldata
	sbrs R2,4
	rjmp L761
	.dbline 2546
; 	   volume3L = mix_gainB[2];
	lds R2,_mix_gainB+2
	sts _volume3L,R2
	xjmp L762
L761:
	.dbline 2548
; 	else
; 	   volume3L = 0;
	clr R2
	sts _volume3L,R2
L762:
	.dbline 2550
; 	   
; 	if ((mix_channelsB_Ldata & 0x40) != 0)
	lds R2,_mix_channelsB_Ldata
	sbrs R2,6
	rjmp L764
	.dbline 2551
; 	   volume4L = mix_gainB[3];
	lds R2,_mix_gainB+3
	sts _volume4L,R2
	xjmp L765
L764:
	.dbline 2553
; 	else
; 	   volume4L = 0;
	clr R2
	sts _volume4L,R2
L765:
	.dbline 2555
; 	   
; 	if ((mix_channelsB_Ldata & 0x01) != 0)
	lds R2,_mix_channelsB_Ldata
	sbrs R2,0
	rjmp L767
	.dbline 2556
; 	   volume5L = mix_gainB[4];
	lds R2,_mix_gainB+4
	sts _volume5L,R2
	xjmp L768
L767:
	.dbline 2558
; 	else
; 	   volume5L = 0;
	clr R2
	sts _volume5L,R2
L768:
	.dbline 2560
; 	   
; 	if ((mix_channelsB_Ldata & 0x08) != 0)
	lds R2,_mix_channelsB_Ldata
	sbrs R2,3
	rjmp L770
	.dbline 2561
; 	   volume6L = mix_gainB[5];
	lds R2,_mix_gainB+5
	sts _volume6L,R2
	xjmp L771
L770:
	.dbline 2563
; 	else
; 	   volume6L = 0;
	clr R2
	sts _volume6L,R2
L771:
	.dbline 2565
; 	   
; 	if ((mix_channelsB_Ldata & 0x20) != 0)
	lds R2,_mix_channelsB_Ldata
	sbrs R2,5
	rjmp L773
	.dbline 2566
; 	   volume7L = mix_gainB[6];
	lds R2,_mix_gainB+6
	sts _volume7L,R2
	xjmp L774
L773:
	.dbline 2568
; 	else
; 	   volume7L = 0;
	clr R2
	sts _volume7L,R2
L774:
	.dbline 2570
; 	   
; 	if ((mix_channelsB_Ldata & 0x80) != 0)
	lds R2,_mix_channelsB_Ldata
	sbrs R2,7
	rjmp L776
	.dbline 2571
; 	   volume8L = mix_gainB[7];
	lds R2,_mix_gainB+7
	sts _volume8L,R2
	xjmp L777
L776:
	.dbline 2573
; 	else
; 	   volume8L = 0;
	clr R2
	sts _volume8L,R2
L777:
	.dbline 2575
; 	
; 	volume9L = 0;
	clr R2
	sts _volume9L,R2
	.dbline 2576
; 	volume10L = 0;
	sts _volume10L,R2
	.dbline 2578
; 	
; 	if ((mix_channelsB_Rdata & 0x02) != 0)
	lds R2,_mix_channelsB_Rdata
	sbrs R2,1
	rjmp L779
	.dbline 2579
; 	   volume1R = mix_gainB_R[0];
	lds R2,_mix_gainB_R
	sts _volume1R,R2
	xjmp L780
L779:
	.dbline 2581
; 	else
; 	   volume1R = 0;
	clr R2
	sts _volume1R,R2
L780:
	.dbline 2583
; 	
; 	if ((mix_channelsB_Rdata & 0x04) != 0)
	lds R2,_mix_channelsB_Rdata
	sbrs R2,2
	rjmp L781
	.dbline 2584
; 	   volume2R = mix_gainB_R[1];
	lds R2,_mix_gainB_R+1
	sts _volume2R,R2
	xjmp L782
L781:
	.dbline 2586
; 	else
; 	   volume2R = 0;
	clr R2
	sts _volume2R,R2
L782:
	.dbline 2588
; 	
; 	if ((mix_channelsB_Rdata & 0x10) != 0)
	lds R2,_mix_channelsB_Rdata
	sbrs R2,4
	rjmp L784
	.dbline 2589
; 	   volume3R = mix_gainB_R[2];
	lds R2,_mix_gainB_R+2
	sts _volume3R,R2
	xjmp L785
L784:
	.dbline 2591
; 	else
; 	   volume3R = 0;
	clr R2
	sts _volume3R,R2
L785:
	.dbline 2593
; 	   
; 	if ((mix_channelsB_Rdata & 0x40) != 0)
	lds R2,_mix_channelsB_Rdata
	sbrs R2,6
	rjmp L787
	.dbline 2594
; 	   volume4R = mix_gainB_R[3];
	lds R2,_mix_gainB_R+3
	sts _volume4R,R2
	xjmp L788
L787:
	.dbline 2596
; 	else
; 	   volume4R = 0;
	clr R2
	sts _volume4R,R2
L788:
	.dbline 2598
; 	   
; 	if ((mix_channelsB_Rdata & 0x01) != 0)
	lds R2,_mix_channelsB_Rdata
	sbrs R2,0
	rjmp L790
	.dbline 2599
; 	   volume5R = mix_gainB_R[4];
	lds R2,_mix_gainB_R+4
	sts _volume5R,R2
	xjmp L791
L790:
	.dbline 2601
; 	else
; 	   volume5R = 0;
	clr R2
	sts _volume5R,R2
L791:
	.dbline 2603
; 	   
; 	if ((mix_channelsB_Rdata & 0x08) != 0)
	lds R2,_mix_channelsB_Rdata
	sbrs R2,3
	rjmp L793
	.dbline 2604
; 	   volume6R = mix_gainB_R[5];
	lds R2,_mix_gainB_R+5
	sts _volume6R,R2
	xjmp L794
L793:
	.dbline 2606
; 	else
; 	   volume6R = 0;
	clr R2
	sts _volume6R,R2
L794:
	.dbline 2608
; 	   
; 	if ((mix_channelsB_Rdata & 0x20) != 0)
	lds R2,_mix_channelsB_Rdata
	sbrs R2,5
	rjmp L796
	.dbline 2609
; 	   volume7R = mix_gainB_R[6];
	lds R2,_mix_gainB_R+6
	sts _volume7R,R2
	xjmp L797
L796:
	.dbline 2611
; 	else
; 	   volume7R = 0;
	clr R2
	sts _volume7R,R2
L797:
	.dbline 2613
; 	   
; 	if ((mix_channelsB_Rdata & 0x80) != 0)
	lds R2,_mix_channelsB_Rdata
	sbrs R2,7
	rjmp L799
	.dbline 2614
; 	   volume8R = mix_gainB_R[7];
	lds R2,_mix_gainB_R+7
	sts _volume8R,R2
	xjmp L800
L799:
	.dbline 2616
; 	else
; 	   volume8R = 0;
	clr R2
	sts _volume8R,R2
L800:
	.dbline 2618
; 	
; 	volume9R = 0;
	clr R2
	sts _volume9R,R2
	.dbline 2619
; 	volume10R = 0;
	sts _volume10R,R2
	.dbline 2620
; 	}
	xjmp L695
L754:
	.dbline 2621
;   else if (audio_monitor == chC){
	lds R24,_audio_monitor
	cpi R24,67
	breq X22
	xjmp L802
X22:
	.dbline 2621
	.dbline 2622
;  	if ((mix_channelsC_Ldata & 0x02) != 0)
	lds R2,_mix_channelsC_Ldata
	sbrs R2,1
	rjmp L804
	.dbline 2623
; 	   volume1L = mix_gainC[0];
	lds R2,_mix_gainC
	sts _volume1L,R2
	xjmp L805
L804:
	.dbline 2625
; 	else
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
L805:
	.dbline 2627
; 	
; 	if ((mix_channelsC_Ldata & 0x04) != 0)
	lds R2,_mix_channelsC_Ldata
	sbrs R2,2
	rjmp L806
	.dbline 2628
; 	   volume2L = mix_gainC[1];
	lds R2,_mix_gainC+1
	sts _volume2L,R2
	xjmp L807
L806:
	.dbline 2630
; 	else
; 	   volume2L = 0;
	clr R2
	sts _volume2L,R2
L807:
	.dbline 2632
; 	
; 	if ((mix_channelsC_Ldata & 0x10) != 0)
	lds R2,_mix_channelsC_Ldata
	sbrs R2,4
	rjmp L809
	.dbline 2633
; 	   volume3L = mix_gainC[2];
	lds R2,_mix_gainC+2
	sts _volume3L,R2
	xjmp L810
L809:
	.dbline 2635
; 	else
; 	   volume3L = 0;
	clr R2
	sts _volume3L,R2
L810:
	.dbline 2637
; 	   
; 	if ((mix_channelsC_Ldata & 0x40) != 0)
	lds R2,_mix_channelsC_Ldata
	sbrs R2,6
	rjmp L812
	.dbline 2638
; 	   volume4L = mix_gainC[3];
	lds R2,_mix_gainC+3
	sts _volume4L,R2
	xjmp L813
L812:
	.dbline 2640
; 	else
; 	   volume4L = 0;
	clr R2
	sts _volume4L,R2
L813:
	.dbline 2642
; 	   
; 	if ((mix_channelsC_Ldata & 0x01) != 0)
	lds R2,_mix_channelsC_Ldata
	sbrs R2,0
	rjmp L815
	.dbline 2643
; 	   volume5L = mix_gainC[4];
	lds R2,_mix_gainC+4
	sts _volume5L,R2
	xjmp L816
L815:
	.dbline 2645
; 	else
; 	   volume5L = 0;
	clr R2
	sts _volume5L,R2
L816:
	.dbline 2647
; 	   
; 	if ((mix_channelsC_Ldata & 0x08) != 0)
	lds R2,_mix_channelsC_Ldata
	sbrs R2,3
	rjmp L818
	.dbline 2648
; 	   volume6L = mix_gainC[5];
	lds R2,_mix_gainC+5
	sts _volume6L,R2
	xjmp L819
L818:
	.dbline 2650
; 	else
; 	   volume6L = 0;
	clr R2
	sts _volume6L,R2
L819:
	.dbline 2652
; 	   
; 	if ((mix_channelsC_Ldata & 0x20) != 0)
	lds R2,_mix_channelsC_Ldata
	sbrs R2,5
	rjmp L821
	.dbline 2653
; 	   volume7L = mix_gainC[6];
	lds R2,_mix_gainC+6
	sts _volume7L,R2
	xjmp L822
L821:
	.dbline 2655
; 	else
; 	   volume7L = 0;
	clr R2
	sts _volume7L,R2
L822:
	.dbline 2657
; 	   
; 	if ((mix_channelsC_Ldata & 0x80) != 0)
	lds R2,_mix_channelsC_Ldata
	sbrs R2,7
	rjmp L824
	.dbline 2658
; 	   volume8L = mix_gainC[7];
	lds R2,_mix_gainC+7
	sts _volume8L,R2
	xjmp L825
L824:
	.dbline 2660
; 	else
; 	   volume8L = 0;
	clr R2
	sts _volume8L,R2
L825:
	.dbline 2662
; 	
; 	volume9L = 0;
	clr R2
	sts _volume9L,R2
	.dbline 2663
; 	volume10L = 0;
	sts _volume10L,R2
	.dbline 2665
; 	
; 	if ((mix_channelsC_Rdata & 0x02) != 0)
	lds R2,_mix_channelsC_Rdata
	sbrs R2,1
	rjmp L827
	.dbline 2666
; 	   volume1R = mix_gainC_R[0];
	lds R2,_mix_gainC_R
	sts _volume1R,R2
	xjmp L828
L827:
	.dbline 2668
; 	else
; 	   volume1R = 0;
	clr R2
	sts _volume1R,R2
L828:
	.dbline 2670
; 	
; 	if ((mix_channelsC_Rdata & 0x04) != 0)
	lds R2,_mix_channelsC_Rdata
	sbrs R2,2
	rjmp L829
	.dbline 2671
; 	   volume2R = mix_gainC_R[1];
	lds R2,_mix_gainC_R+1
	sts _volume2R,R2
	xjmp L830
L829:
	.dbline 2673
; 	else
; 	   volume2R = 0;
	clr R2
	sts _volume2R,R2
L830:
	.dbline 2675
; 	
; 	if ((mix_channelsC_Rdata & 0x10) != 0)
	lds R2,_mix_channelsC_Rdata
	sbrs R2,4
	rjmp L832
	.dbline 2676
; 	   volume3R = mix_gainC_R[2];
	lds R2,_mix_gainC_R+2
	sts _volume3R,R2
	xjmp L833
L832:
	.dbline 2678
; 	else
; 	   volume3R = 0;
	clr R2
	sts _volume3R,R2
L833:
	.dbline 2680
; 	   
; 	if ((mix_channelsC_Rdata & 0x40) != 0)
	lds R2,_mix_channelsC_Rdata
	sbrs R2,6
	rjmp L835
	.dbline 2681
; 	   volume4R = mix_gainC_R[3];
	lds R2,_mix_gainC_R+3
	sts _volume4R,R2
	xjmp L836
L835:
	.dbline 2683
; 	else
; 	   volume4R = 0;
	clr R2
	sts _volume4R,R2
L836:
	.dbline 2685
; 	   
; 	if ((mix_channelsC_Rdata & 0x01) != 0)
	lds R2,_mix_channelsC_Rdata
	sbrs R2,0
	rjmp L838
	.dbline 2686
; 	   volume5R = mix_gainC_R[4];
	lds R2,_mix_gainC_R+4
	sts _volume5R,R2
	xjmp L839
L838:
	.dbline 2688
; 	else
; 	   volume5R = 0;
	clr R2
	sts _volume5R,R2
L839:
	.dbline 2690
; 	   
; 	if ((mix_channelsC_Rdata & 0x08) != 0)
	lds R2,_mix_channelsC_Rdata
	sbrs R2,3
	rjmp L841
	.dbline 2691
; 	   volume6R = mix_gainC_R[5];
	lds R2,_mix_gainC_R+5
	sts _volume6R,R2
	xjmp L842
L841:
	.dbline 2693
; 	else
; 	   volume6R = 0;
	clr R2
	sts _volume6R,R2
L842:
	.dbline 2695
; 	   
; 	if ((mix_channelsC_Rdata & 0x20) != 0)
	lds R2,_mix_channelsC_Rdata
	sbrs R2,5
	rjmp L844
	.dbline 2696
; 	   volume7R = mix_gainC_R[6];
	lds R2,_mix_gainC_R+6
	sts _volume7R,R2
	xjmp L845
L844:
	.dbline 2698
; 	else
; 	   volume7R = 0;
	clr R2
	sts _volume7R,R2
L845:
	.dbline 2700
; 	   
; 	if ((mix_channelsC_Rdata & 0x80) != 0)
	lds R2,_mix_channelsC_Rdata
	sbrs R2,7
	rjmp L847
	.dbline 2701
; 	   volume8R = mix_gainC_R[7];
	lds R2,_mix_gainC_R+7
	sts _volume8R,R2
	xjmp L848
L847:
	.dbline 2703
; 	else
; 	   volume8R = 0;
	clr R2
	sts _volume8R,R2
L848:
	.dbline 2705
; 	
; 	volume9R = 0;
	clr R2
	sts _volume9R,R2
	.dbline 2706
; 	volume10R = 0;
	sts _volume10R,R2
	.dbline 2707
; 	}
	xjmp L695
L802:
	.dbline 2708
;   else if (audio_monitor == chD){
	lds R24,_audio_monitor
	cpi R24,68
	breq X23
	xjmp L695
X23:
	.dbline 2708
	.dbline 2709
;  	if ((mix_channelsD_Ldata & 0x02) != 0)
	lds R2,_mix_channelsD_Ldata
	sbrs R2,1
	rjmp L852
	.dbline 2710
; 	   volume1L = mix_gainD[0];
	lds R2,_mix_gainD
	sts _volume1L,R2
	xjmp L853
L852:
	.dbline 2712
; 	else
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
L853:
	.dbline 2714
; 	
; 	if ((mix_channelsD_Ldata & 0x04) != 0)
	lds R2,_mix_channelsD_Ldata
	sbrs R2,2
	rjmp L854
	.dbline 2715
; 	   volume2L = mix_gainD[1];
	lds R2,_mix_gainD+1
	sts _volume2L,R2
	xjmp L855
L854:
	.dbline 2717
; 	else
; 	   volume2L = 0;
	clr R2
	sts _volume2L,R2
L855:
	.dbline 2719
; 	
; 	if ((mix_channelsD_Ldata & 0x10) != 0)
	lds R2,_mix_channelsD_Ldata
	sbrs R2,4
	rjmp L857
	.dbline 2720
; 	   volume3L = mix_gainD[2];
	lds R2,_mix_gainD+2
	sts _volume3L,R2
	xjmp L858
L857:
	.dbline 2722
; 	else
; 	   volume3L = 0;
	clr R2
	sts _volume3L,R2
L858:
	.dbline 2724
; 	   
; 	if ((mix_channelsD_Ldata & 0x40) != 0)
	lds R2,_mix_channelsD_Ldata
	sbrs R2,6
	rjmp L860
	.dbline 2725
; 	   volume4L = mix_gainD[3];
	lds R2,_mix_gainD+3
	sts _volume4L,R2
	xjmp L861
L860:
	.dbline 2727
; 	else
; 	   volume4L = 0;
	clr R2
	sts _volume4L,R2
L861:
	.dbline 2729
; 	   
; 	if ((mix_channelsD_Ldata & 0x01) != 0)
	lds R2,_mix_channelsD_Ldata
	sbrs R2,0
	rjmp L863
	.dbline 2730
; 	   volume5L = mix_gainD[4];
	lds R2,_mix_gainD+4
	sts _volume5L,R2
	xjmp L864
L863:
	.dbline 2732
; 	else
; 	   volume5L = 0;
	clr R2
	sts _volume5L,R2
L864:
	.dbline 2734
; 	   
; 	if ((mix_channelsD_Ldata & 0x08) != 0)
	lds R2,_mix_channelsD_Ldata
	sbrs R2,3
	rjmp L866
	.dbline 2735
; 	   volume6L = mix_gainD[5];
	lds R2,_mix_gainD+5
	sts _volume6L,R2
	xjmp L867
L866:
	.dbline 2737
; 	else
; 	   volume6L = 0;
	clr R2
	sts _volume6L,R2
L867:
	.dbline 2739
; 	   
; 	if ((mix_channelsD_Ldata & 0x20) != 0)
	lds R2,_mix_channelsD_Ldata
	sbrs R2,5
	rjmp L869
	.dbline 2740
; 	   volume7L = mix_gainD[6];
	lds R2,_mix_gainD+6
	sts _volume7L,R2
	xjmp L870
L869:
	.dbline 2742
; 	else
; 	   volume7L = 0;
	clr R2
	sts _volume7L,R2
L870:
	.dbline 2744
; 	   
; 	if ((mix_channelsD_Ldata & 0x80) != 0)
	lds R2,_mix_channelsD_Ldata
	sbrs R2,7
	rjmp L872
	.dbline 2745
; 	   volume8L = mix_gainD[7];
	lds R2,_mix_gainD+7
	sts _volume8L,R2
	xjmp L873
L872:
	.dbline 2747
; 	else
; 	   volume8L = 0;
	clr R2
	sts _volume8L,R2
L873:
	.dbline 2749
; 	
; 	volume9L = 0;
	clr R2
	sts _volume9L,R2
	.dbline 2750
; 	volume10L = 0;
	sts _volume10L,R2
	.dbline 2752
; 	
; 	if ((mix_channelsD_Rdata & 0x02) != 0)
	lds R2,_mix_channelsD_Rdata
	sbrs R2,1
	rjmp L875
	.dbline 2753
; 	   volume1R = mix_gainD_R[0];
	lds R2,_mix_gainD_R
	sts _volume1R,R2
	xjmp L876
L875:
	.dbline 2755
; 	else
; 	   volume1R = 0;
	clr R2
	sts _volume1R,R2
L876:
	.dbline 2757
; 	
; 	if ((mix_channelsD_Rdata & 0x04) != 0)
	lds R2,_mix_channelsD_Rdata
	sbrs R2,2
	rjmp L877
	.dbline 2758
; 	   volume2R = mix_gainD_R[1];
	lds R2,_mix_gainD_R+1
	sts _volume2R,R2
	xjmp L878
L877:
	.dbline 2760
; 	else
; 	   volume2R = 0;
	clr R2
	sts _volume2R,R2
L878:
	.dbline 2762
; 	
; 	if ((mix_channelsD_Rdata & 0x10) != 0)
	lds R2,_mix_channelsD_Rdata
	sbrs R2,4
	rjmp L880
	.dbline 2763
; 	   volume3R = mix_gainD_R[2];
	lds R2,_mix_gainD_R+2
	sts _volume3R,R2
	xjmp L881
L880:
	.dbline 2765
; 	else
; 	   volume3R = 0;
	clr R2
	sts _volume3R,R2
L881:
	.dbline 2767
; 	   
; 	if ((mix_channelsD_Rdata & 0x40) != 0)
	lds R2,_mix_channelsD_Rdata
	sbrs R2,6
	rjmp L883
	.dbline 2768
; 	   volume4R = mix_gainD_R[3];
	lds R2,_mix_gainD_R+3
	sts _volume4R,R2
	xjmp L884
L883:
	.dbline 2770
; 	else
; 	   volume4R = 0;
	clr R2
	sts _volume4R,R2
L884:
	.dbline 2772
; 	   
; 	if ((mix_channelsD_Rdata & 0x01) != 0)
	lds R2,_mix_channelsD_Rdata
	sbrs R2,0
	rjmp L886
	.dbline 2773
; 	   volume5R = mix_gainD_R[4];
	lds R2,_mix_gainD_R+4
	sts _volume5R,R2
	xjmp L887
L886:
	.dbline 2775
; 	else
; 	   volume5R = 0;
	clr R2
	sts _volume5R,R2
L887:
	.dbline 2777
; 	   
; 	if ((mix_channelsD_Rdata & 0x08) != 0)
	lds R2,_mix_channelsD_Rdata
	sbrs R2,3
	rjmp L889
	.dbline 2778
; 	   volume6R = mix_gainD_R[5];
	lds R2,_mix_gainD_R+5
	sts _volume6R,R2
	xjmp L890
L889:
	.dbline 2780
; 	else
; 	   volume6R = 0;
	clr R2
	sts _volume6R,R2
L890:
	.dbline 2782
; 	   
; 	if ((mix_channelsD_Rdata & 0x20) != 0)
	lds R2,_mix_channelsD_Rdata
	sbrs R2,5
	rjmp L892
	.dbline 2783
; 	   volume7R = mix_gainD_R[6];
	lds R2,_mix_gainD_R+6
	sts _volume7R,R2
	xjmp L893
L892:
	.dbline 2785
; 	else
; 	   volume7R = 0;
	clr R2
	sts _volume7R,R2
L893:
	.dbline 2787
; 	   
; 	if ((mix_channelsD_Rdata & 0x80) != 0)
	lds R2,_mix_channelsD_Rdata
	sbrs R2,7
	rjmp L895
	.dbline 2788
; 	   volume8R = mix_gainD_R[7];
	lds R2,_mix_gainD_R+7
	sts _volume8R,R2
	xjmp L896
L895:
	.dbline 2790
; 	else
; 	   volume8R = 0;
	clr R2
	sts _volume8R,R2
L896:
	.dbline 2792
; 	
; 	volume9R = 0;
	clr R2
	sts _volume9R,R2
	.dbline 2793
; 	volume10R = 0;
	sts _volume10R,R2
	.dbline 2794
; 	}
	.dbline 2795
;    }
	xjmp L695
L694:
	.dbline 2797
;    
;  else{
	.dbline 2798
;    mode2volume = 0;
	clr R2
	sts _mode2volume,R2
	.dbline 2799
;    if (audio_monitor == 0){		 //LoRo
	lds R2,_audio_monitor
	tst R2
	breq X24
	xjmp L898
X24:
	.dbline 2799
	.dbline 2800
;  	if ((mode == MODE4) && (input != NO4)){
	lds R24,_mode
	cpi R24,4
	brne L900
	lds R24,_input
	cpi R24,52
	breq L900
	.dbline 2800
	.dbline 2801
; 	   volume1L = volume_level;
	lds R2,_volume_level
	sts _volume1L,R2
	.dbline 2802
; 	   volume2L = 0;
	clr R2
	sts _volume2L,R2
	.dbline 2803
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 2804
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 2805
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 2806
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 2807
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 2808
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 2809
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 2810
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 2812
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 2813
; 	   volume2R = volume_level;
	lds R2,_volume_level
	sts _volume2R,R2
	.dbline 2814
; 	   volume3R = 0;
	clr R2
	sts _volume3R,R2
	.dbline 2815
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 2816
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 2817
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 2818
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 2819
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 2820
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 2821
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 2823
; 	   
; 	   monitor_individual_channels = NO;
	sts _monitor_individual_channels,R2
	.dbline 2824
; 	   }
	xjmp L899
L900:
	.dbline 2826
; 	
; 	else{
	.dbline 2827
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 2828
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 2829
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 2830
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 2831
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 2832
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 2833
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 2834
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 2835
; 	   volume9L = volume_level;
	lds R2,_volume_level
	sts _volume9L,R2
	.dbline 2836
; 	   volume10L = 0;
	clr R2
	sts _volume10L,R2
	.dbline 2838
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 2839
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 2840
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 2841
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 2842
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 2843
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 2844
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 2845
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 2846
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 2847
; 	   volume10R = volume_level;
	lds R2,_volume_level
	sts _volume10R,R2
	.dbline 2849
; 	
; 	   monitor_individual_channels = NO;
	clr R2
	sts _monitor_individual_channels,R2
	.dbline 2850
; 	   }
	.dbline 2851
; 	}
	xjmp L899
L898:
	.dbline 2853
; 	
;   else if (audio_monitor == chA){
	lds R24,_audio_monitor
	cpi R24,65
	breq X25
	xjmp L902
X25:
	.dbline 2853
	.dbline 2854
;   	if ((mode == MODE1) || (mode == MODE4))
	lds R24,_mode
	cpi R24,1
	breq L906
	cpi R24,4
	brne L904
L906:
	.dbline 2855
; 	   monitor_individual_channels = YES;  // MONITOR INDIVIDUAL CHANNELS FROM PRESETS 
	ldi R24,1
	sts _monitor_individual_channels,R24
L904:
	.dbline 2858
; 	   							   	 	   // THROUGH MONITOR OUTS. TURN OFF AES OUTS
; 										   
;  	if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L907
	.dbline 2858
	.dbline 2859
; 	   volume1L = volume_level;
	lds R2,_volume_level
	sts _volume1L,R2
	.dbline 2860
; 	   volume2L = 0;
	clr R2
	sts _volume2L,R2
	.dbline 2861
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 2862
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 2863
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 2864
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 2865
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 2866
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 2867
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 2868
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 2870
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 2871
; 	   volume2R = volume_level;
	lds R2,_volume_level
	sts _volume2R,R2
	.dbline 2872
; 	   volume3R = 0;
	clr R2
	sts _volume3R,R2
	.dbline 2873
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 2874
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 2875
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 2876
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 2877
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 2878
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 2879
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 2880
; 	   }
	xjmp L903
L907:
	.dbline 2881
; 	else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X26
	xjmp L909
X26:
	.dbline 2881
	.dbline 2882
; 	   if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L911
	.dbline 2882
	.dbline 2883
; 	   	  volume1L = volume_level;
	mov R2,R24
	sts _volume1L,R2
	.dbline 2884
; 	   	  volume2L = volume_level;
	sts _volume2L,R2
	.dbline 2885
; 		  }
	xjmp L912
L911:
	.dbline 2887
; 	   
; 	   else{
	.dbline 2888
; 	   	  volume1L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume1L,R24
	.dbline 2889
; 	   	  volume2L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume2L,R24
	.dbline 2890
; 		  }
L912:
	.dbline 2892
; 	   
; 	   volume3L = 0;
	clr R2
	sts _volume3L,R2
	.dbline 2893
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 2894
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 2895
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 2896
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 2897
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 2898
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 2899
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 2901
; 	
; 	   if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L913
	.dbline 2901
	.dbline 2902
; 	   	  volume1R = volume_level;
	mov R2,R24
	sts _volume1R,R2
	.dbline 2903
; 	   	  volume2R = volume_level;
	sts _volume2R,R2
	.dbline 2904
; 		  }
	xjmp L914
L913:
	.dbline 2906
; 	   
; 	   else{
	.dbline 2907
; 	   	  volume1R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume1R,R24
	.dbline 2908
; 	   	  volume2R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume2R,R24
	.dbline 2909
; 		  }
L914:
	.dbline 2911
; 		  
; 	   volume3R = 0;
	clr R2
	sts _volume3R,R2
	.dbline 2912
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 2913
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 2914
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 2915
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 2916
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 2917
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 2918
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 2919
; 	   }
	xjmp L903
L909:
	.dbline 2920
; 	else if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L915
	.dbline 2920
	.dbline 2921
; 	   volume1L = volume_level;
	lds R2,_volume_level
	sts _volume1L,R2
	.dbline 2922
; 	   volume2L = 0;
	clr R2
	sts _volume2L,R2
	.dbline 2923
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 2924
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 2925
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 2926
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 2927
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 2928
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 2929
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 2930
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 2932
; 	
; 	   volume1R = volume_level;
	lds R2,_volume_level
	sts _volume1R,R2
	.dbline 2933
; 	   volume2R = 0;
	clr R2
	sts _volume2R,R2
	.dbline 2934
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 2935
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 2936
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 2937
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 2938
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 2939
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 2940
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 2941
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 2942
; 	   }
	xjmp L903
L915:
	.dbline 2943
; 	else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	breq X27
	xjmp L903
X27:
	.dbline 2943
	.dbline 2944
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 2945
; 	   volume2L = volume_level;
	lds R2,_volume_level
	sts _volume2L,R2
	.dbline 2946
; 	   volume3L = 0;
	clr R2
	sts _volume3L,R2
	.dbline 2947
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 2948
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 2949
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 2950
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 2951
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 2952
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 2953
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 2955
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 2956
; 	   volume2R = volume_level;
	lds R2,_volume_level
	sts _volume2R,R2
	.dbline 2957
; 	   volume3R = 0;
	clr R2
	sts _volume3R,R2
	.dbline 2958
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 2959
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 2960
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 2961
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 2962
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 2963
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 2964
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 2965
; 	   }
	.dbline 2966
; 	 }
	xjmp L903
L902:
	.dbline 2968
; 	
;   else if (audio_monitor == chB){
	lds R24,_audio_monitor
	cpi R24,66
	breq X28
	xjmp L919
X28:
	.dbline 2968
	.dbline 2969
;  	if ((mode == MODE1) || (mode == MODE4))
	lds R24,_mode
	cpi R24,1
	breq L923
	cpi R24,4
	brne L921
L923:
	.dbline 2970
; 	   monitor_individual_channels = YES;  // MONITOR INDIVIDUAL CHANNELS FROM PRESETS 
	ldi R24,1
	sts _monitor_individual_channels,R24
L921:
	.dbline 2973
; 	   							   	 	   // THROUGH MONITOR OUTS. TURN OFF AES OUTS
; 	
; 	if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L924
	.dbline 2973
	.dbline 2974
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 2975
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 2976
; 	   volume3L = volume_level;
	lds R2,_volume_level
	sts _volume3L,R2
	.dbline 2977
; 	   volume4L = 0;
	clr R2
	sts _volume4L,R2
	.dbline 2978
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 2979
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 2980
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 2981
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 2982
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 2983
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 2985
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 2986
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 2987
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 2988
; 	   volume4R = volume_level;
	lds R2,_volume_level
	sts _volume4R,R2
	.dbline 2989
; 	   volume5R = 0;
	clr R2
	sts _volume5R,R2
	.dbline 2990
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 2991
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 2992
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 2993
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 2994
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 2995
; 	   }
	xjmp L920
L924:
	.dbline 2996
; 	else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X29
	xjmp L926
X29:
	.dbline 2996
	.dbline 2997
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 2998
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 2999
; 	   if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L928
	.dbline 2999
	.dbline 3000
; 	   	  volume3L = volume_level;
	mov R2,R24
	sts _volume3L,R2
	.dbline 3001
; 	   	  volume4L = volume_level;
	sts _volume4L,R2
	.dbline 3002
; 		  }
	xjmp L929
L928:
	.dbline 3003
; 	   else{
	.dbline 3004
; 	   	  volume3L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume3L,R24
	.dbline 3005
; 	   	  volume4L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume4L,R24
	.dbline 3006
; 		  }
L929:
	.dbline 3007
; 	   volume5L = 0;
	clr R2
	sts _volume5L,R2
	.dbline 3008
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3009
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3010
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3011
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3012
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3014
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3015
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3016
; 	   if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L930
	.dbline 3016
	.dbline 3017
; 	   	  volume3R = volume_level;
	mov R2,R24
	sts _volume3R,R2
	.dbline 3018
; 	   	  volume4R = volume_level;
	sts _volume4R,R2
	.dbline 3019
; 		  }
	xjmp L931
L930:
	.dbline 3020
; 	   else{
	.dbline 3021
; 	   	  volume3R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume3R,R24
	.dbline 3022
; 	   	  volume4R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume4R,R24
	.dbline 3023
; 		  }
L931:
	.dbline 3024
; 	   volume5R = 0;
	clr R2
	sts _volume5R,R2
	.dbline 3025
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3026
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3027
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3028
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3029
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3030
; 	   }
	xjmp L920
L926:
	.dbline 3031
; 	else if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L932
	.dbline 3031
	.dbline 3032
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3033
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3034
; 	   volume3L = volume_level;
	lds R2,_volume_level
	sts _volume3L,R2
	.dbline 3035
; 	   volume4L = 0;
	clr R2
	sts _volume4L,R2
	.dbline 3036
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3037
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3038
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3039
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3040
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3041
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3043
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3044
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3045
; 	   volume3R = volume_level;
	lds R2,_volume_level
	sts _volume3R,R2
	.dbline 3046
; 	   volume4R = 0;
	clr R2
	sts _volume4R,R2
	.dbline 3047
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3048
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3049
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3050
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3051
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3052
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3053
; 	   }
	xjmp L920
L932:
	.dbline 3054
; 	else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	breq X30
	xjmp L920
X30:
	.dbline 3054
	.dbline 3055
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3056
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3057
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3058
; 	   volume4L = volume_level;
	lds R2,_volume_level
	sts _volume4L,R2
	.dbline 3059
; 	   volume5L = 0;
	clr R2
	sts _volume5L,R2
	.dbline 3060
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3061
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3062
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3063
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3064
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3066
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3067
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3068
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3069
; 	   volume4R = volume_level;
	lds R2,_volume_level
	sts _volume4R,R2
	.dbline 3070
; 	   volume5R = 0;
	clr R2
	sts _volume5R,R2
	.dbline 3071
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3072
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3073
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3074
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3075
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3076
; 	   }
	.dbline 3077
; 	}
	xjmp L920
L919:
	.dbline 3078
;   else if (audio_monitor == chC){
	lds R24,_audio_monitor
	cpi R24,67
	breq X31
	xjmp L936
X31:
	.dbline 3078
	.dbline 3079
;  	if ((mode == MODE1) || (mode == MODE4))
	lds R24,_mode
	cpi R24,1
	breq L940
	cpi R24,4
	brne L938
L940:
	.dbline 3080
; 	   monitor_individual_channels = YES;  // MONITOR INDIVIDUAL CHANNELS FROM PRESETS 
	ldi R24,1
	sts _monitor_individual_channels,R24
L938:
	.dbline 3083
; 	   							   	 	   // THROUGH MONITOR OUTS. TURN OFF AES OUTS
; 	
; 	if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L941
	.dbline 3083
	.dbline 3084
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3085
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3086
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3087
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3088
; 	   volume5L = volume_level;
	lds R2,_volume_level
	sts _volume5L,R2
	.dbline 3089
; 	   volume6L = 0;
	clr R2
	sts _volume6L,R2
	.dbline 3090
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3091
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3092
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3093
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3095
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3096
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3097
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3098
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3099
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3100
; 	   volume6R = volume_level;
	lds R2,_volume_level
	sts _volume6R,R2
	.dbline 3101
; 	   volume7R = 0;
	clr R2
	sts _volume7R,R2
	.dbline 3102
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3103
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3104
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3105
; 	   }
	xjmp L937
L941:
	.dbline 3106
; 	else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X32
	xjmp L943
X32:
	.dbline 3106
	.dbline 3107
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3108
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3109
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3110
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3111
; 	   if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L945
	.dbline 3111
	.dbline 3112
; 	   	  volume5L = volume_level;
	mov R2,R24
	sts _volume5L,R2
	.dbline 3113
; 	   	  volume6L = volume_level;
	sts _volume6L,R2
	.dbline 3114
; 		  }
	xjmp L946
L945:
	.dbline 3115
; 	   else{
	.dbline 3116
; 	   	  volume5L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume5L,R24
	.dbline 3117
; 	   	  volume6L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume6L,R24
	.dbline 3118
; 		  }
L946:
	.dbline 3119
; 	   volume7L = 0;
	clr R2
	sts _volume7L,R2
	.dbline 3120
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3121
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3122
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3124
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3125
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3126
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3127
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3128
; 	   if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L947
	.dbline 3128
	.dbline 3129
; 	   	  volume5R = volume_level;
	mov R2,R24
	sts _volume5R,R2
	.dbline 3130
; 	   	  volume6R = volume_level;
	sts _volume6R,R2
	.dbline 3131
; 		  }
	xjmp L948
L947:
	.dbline 3132
; 	   else{
	.dbline 3133
; 	      volume5R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume5R,R24
	.dbline 3134
; 	   	  volume6R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume6R,R24
	.dbline 3135
; 		  }
L948:
	.dbline 3136
; 	   volume7R = 0;
	clr R2
	sts _volume7R,R2
	.dbline 3137
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3138
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3139
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3140
; 	   }
	xjmp L937
L943:
	.dbline 3141
; 	else if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L949
	.dbline 3141
	.dbline 3142
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3143
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3144
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3145
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3146
; 	   volume5L = volume_level;
	lds R2,_volume_level
	sts _volume5L,R2
	.dbline 3147
; 	   volume6L = 0;
	clr R2
	sts _volume6L,R2
	.dbline 3148
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3149
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3150
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3151
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3153
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3154
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3155
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3156
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3157
; 	   volume5R = volume_level;
	lds R2,_volume_level
	sts _volume5R,R2
	.dbline 3158
; 	   volume6R = 0;
	clr R2
	sts _volume6R,R2
	.dbline 3159
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3160
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3161
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3162
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3163
; 	   }
	xjmp L937
L949:
	.dbline 3164
; 	else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	breq X33
	xjmp L937
X33:
	.dbline 3164
	.dbline 3165
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3166
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3167
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3168
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3169
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3170
; 	   volume6L = volume_level;
	lds R2,_volume_level
	sts _volume6L,R2
	.dbline 3171
; 	   volume7L = 0;
	clr R2
	sts _volume7L,R2
	.dbline 3172
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3173
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3174
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3176
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3177
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3178
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3179
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3180
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3181
; 	   volume6R = volume_level;
	lds R2,_volume_level
	sts _volume6R,R2
	.dbline 3182
; 	   volume7R = 0;
	clr R2
	sts _volume7R,R2
	.dbline 3183
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3184
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3185
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3186
; 	   }
	.dbline 3187
;     }
	xjmp L937
L936:
	.dbline 3188
;   else if (audio_monitor == chD){
	lds R24,_audio_monitor
	cpi R24,68
	breq X34
	xjmp L953
X34:
	.dbline 3188
	.dbline 3189
;  	if ((mode == MODE1) || (mode == MODE4))
	lds R24,_mode
	cpi R24,1
	breq L957
	cpi R24,4
	brne L955
L957:
	.dbline 3190
; 	   monitor_individual_channels = YES;  // MONITOR INDIVIDUAL CHANNELS FROM PRESETS 
	ldi R24,1
	sts _monitor_individual_channels,R24
L955:
	.dbline 3193
; 	   							   	 	   // THROUGH MONITOR OUTS. TURN OFF AES OUTS
; 	
; 	if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L958
	.dbline 3193
	.dbline 3194
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3195
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3196
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3197
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3198
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3199
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3200
; 	   volume7L = volume_level;
	lds R2,_volume_level
	sts _volume7L,R2
	.dbline 3201
; 	   volume8L = 0;
	clr R2
	sts _volume8L,R2
	.dbline 3202
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3203
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3205
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3206
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3207
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3208
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3209
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3210
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3211
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3212
; 	   volume8R = volume_level;
	lds R2,_volume_level
	sts _volume8R,R2
	.dbline 3213
; 	   volume9R = 0;
	clr R2
	sts _volume9R,R2
	.dbline 3214
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3215
; 	   }
	xjmp L959
L958:
	.dbline 3216
; 	else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X35
	xjmp L960
X35:
	.dbline 3216
	.dbline 3217
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3218
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3219
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3220
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3221
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3222
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3223
; 	   if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L962
	.dbline 3223
	.dbline 3224
; 	   	  volume7L = volume_level;
	mov R2,R24
	sts _volume7L,R2
	.dbline 3225
; 	   	  volume8L = volume_level;
	sts _volume8L,R2
	.dbline 3226
; 		  }
	xjmp L963
L962:
	.dbline 3227
; 	   else{
	.dbline 3228
; 	   	  volume7L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume7L,R24
	.dbline 3229
; 	   	  volume8L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume8L,R24
	.dbline 3230
; 		  }
L963:
	.dbline 3231
; 	   volume9L = 0;
	clr R2
	sts _volume9L,R2
	.dbline 3232
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3234
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3235
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3236
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3237
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3238
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3239
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3240
; 	   if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L964
	.dbline 3240
	.dbline 3241
; 	   	  volume7R = volume_level;
	mov R2,R24
	sts _volume7R,R2
	.dbline 3242
; 	   	  volume8R = volume_level;
	sts _volume8R,R2
	.dbline 3243
; 		  }
	xjmp L965
L964:
	.dbline 3244
; 	   else{
	.dbline 3245
; 	   	  volume7R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume7R,R24
	.dbline 3246
; 	   	  volume8R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume8R,R24
	.dbline 3247
; 		  }
L965:
	.dbline 3248
; 	   volume9R = 0;
	clr R2
	sts _volume9R,R2
	.dbline 3249
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3250
; 	   }
	xjmp L961
L960:
	.dbline 3251
; 	else if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L966
	.dbline 3251
	.dbline 3252
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3253
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3254
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3255
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3256
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3257
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3258
; 	   volume7L = volume_level;
	lds R2,_volume_level
	sts _volume7L,R2
	.dbline 3259
; 	   volume8L = 0;
	clr R2
	sts _volume8L,R2
	.dbline 3260
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3261
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3263
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3264
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3265
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3266
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3267
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3268
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3269
; 	   volume7R = volume_level;
	lds R2,_volume_level
	sts _volume7R,R2
	.dbline 3270
; 	   volume8R = 0;
	clr R2
	sts _volume8R,R2
	.dbline 3271
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3272
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3273
; 	   }
	xjmp L967
L966:
	.dbline 3274
; 	else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L968
	.dbline 3274
	.dbline 3275
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3276
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3277
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3278
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3279
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3280
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3281
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3282
; 	   volume8L = volume_level;
	lds R2,_volume_level
	sts _volume8L,R2
	.dbline 3283
; 	   volume9L = 0;
	clr R2
	sts _volume9L,R2
	.dbline 3284
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3286
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3287
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3288
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3289
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3290
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3291
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3292
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3293
; 	   volume8R = volume_level;
	lds R2,_volume_level
	sts _volume8R,R2
	.dbline 3294
; 	   volume9R = 0;
	clr R2
	sts _volume9R,R2
	.dbline 3295
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3296
; 	   }
L968:
L967:
L961:
L959:
	.dbline 3297
; 	 }
L953:
L937:
L920:
L903:
L899:
	.dbline 3298
;   }
L695:
	.dbline 3301
; 
;  // input selector for CAT552
;  if (mode == MODE3){
	lds R24,_mode
	cpi R24,3
	brne L970
	.dbline 3301
	.dbline 3303
;  	//if (input == NO1)				 
;  		 altera_audio_input = 0x01;
	ldi R24,1
	sts _altera_audio_input,R24
	.dbline 3310
;  	/*else if (input == NO2)
;   		 altera_audio_input = 0x02;
;  	else if (input == NO3)
;  		 altera_audio_input = 0x04;
;  	else if (input == NO4)
;  		 altera_audio_input = 0x08;*/
; 	}
	xjmp L971
L970:
	.dbline 3312
;  
;  else if (mode == MODE1){
	lds R24,_mode
	cpi R24,1
	brne L972
	.dbline 3312
	.dbline 3313
;  	if (input == NO1)				 
	lds R24,_input
	cpi R24,49
	brne L974
	.dbline 3314
;  	   altera_audio_input = 0x01;
	ldi R24,1
	sts _altera_audio_input,R24
	xjmp L973
L974:
	.dbline 3315
;  	else if (input == NO2)
	lds R24,_input
	cpi R24,50
	brne L976
	.dbline 3316
;   	   altera_audio_input = 0x02;
	ldi R24,2
	sts _altera_audio_input,R24
	xjmp L973
L976:
	.dbline 3317
;  	else if (input == NO3)
	lds R24,_input
	cpi R24,51
	brne L978
	.dbline 3318
;  	   altera_audio_input = 0x04;
	ldi R24,4
	sts _altera_audio_input,R24
	xjmp L973
L978:
	.dbline 3319
;  	else if (input == NO4)
	lds R24,_input
	cpi R24,52
	brne L973
	.dbline 3320
;  	   altera_audio_input = 0x08;
	ldi R24,8
	sts _altera_audio_input,R24
	.dbline 3321
; 	}
	xjmp L973
L972:
	.dbline 3323
;  
;  else if (mode == MODE2){
	lds R24,_mode
	cpi R24,2
	brne L982
	.dbline 3323
	.dbline 3324
;  	altera_audio_input = 0;
	clr R2
	sts _altera_audio_input,R2
	.dbline 3333
; 	/*if (input == NO1)				 
;  	   altera_audio_input = 0x01;
;  	else if (input == NO2)
;   	   altera_audio_input = 0x02;
;  	else if (input == NO3)
;  	   altera_audio_input = 0x04;
;  	else if (input == NO4)
;  	   altera_audio_input = 0x08;*/
; 	RAW_bitstream_format = 255;
	ldi R24,255
	sts _RAW_bitstream_format,R24
	.dbline 3334
; 	}
	xjmp L983
L982:
	.dbline 3336
;   
;   else if (mode == MODE4){
	lds R24,_mode
	cpi R24,4
	brne L984
	.dbline 3336
	.dbline 3337
;  	if (input == NO4)
	lds R24,_input
	cpi R24,52
	brne L986
	.dbline 3338
;  	   altera_audio_input = 0x08;
	ldi R24,8
	sts _altera_audio_input,R24
	xjmp L987
L986:
	.dbline 3339
; 	else{
	.dbline 3340
; 	   altera_audio_input = 0;
	clr R2
	sts _altera_audio_input,R2
	.dbline 3341
; 	   RAW_bitstream_format = 255;
	ldi R24,255
	sts _RAW_bitstream_format,R24
	.dbline 3342
; 	   }
L987:
	.dbline 3343
; 	}
L984:
L983:
L973:
L971:
	.dbline 3346
; 	
;  // SRC bypass mode
;  if (mode == MODE3){
	lds R24,_mode
	cpi R24,3
	brne L988
	.dbline 3346
	.dbline 3347
;  	bypass4 = 0;
	clr R2
	sts _bypass4,R2
	.dbline 3348
; 	bypass3 = 0;
	sts _bypass3,R2
	.dbline 3349
; 	bypass2 = 0;
	sts _bypass2,R2
	.dbline 3350
; 	bypass1 = 0x10;
	ldi R24,16
	sts _bypass1,R24
	.dbline 3351
; 	}
	xjmp L989
L988:
	.dbline 3353
;  
;  else if (mode == MODE2){
	lds R24,_mode
	cpi R24,2
	brne L990
	.dbline 3353
	.dbline 3354
;  	bypass4 = 0;
	clr R2
	sts _bypass4,R2
	.dbline 3355
; 	bypass3 = 0;
	sts _bypass3,R2
	.dbline 3356
; 	bypass2 = 0;
	sts _bypass2,R2
	.dbline 3357
; 	bypass1 = 0;
	sts _bypass1,R2
	.dbline 3358
; 	}
	xjmp L991
L990:
	.dbline 3360
;  
;  else if (mode == MODE1){
	lds R24,_mode
	cpi R24,1
	brne L992
	.dbline 3360
	.dbline 3361
;  	bypass4 = 0x80;
	ldi R24,128
	sts _bypass4,R24
	.dbline 3362
; 	bypass3 = 0x40;
	ldi R24,64
	sts _bypass3,R24
	.dbline 3363
; 	bypass2 = 0x20;
	ldi R24,32
	sts _bypass2,R24
	.dbline 3364
; 	bypass1 = 0x10;
	ldi R24,16
	sts _bypass1,R24
	.dbline 3365
; 	}
	xjmp L993
L992:
	.dbline 3367
;  
;  else if (mode == MODE4){
	lds R24,_mode
	cpi R24,4
	brne L994
	.dbline 3367
	.dbline 3368
;  	bypass4 = 0x80;
	ldi R24,128
	sts _bypass4,R24
	.dbline 3369
; 	bypass3 = 0;
	clr R2
	sts _bypass3,R2
	.dbline 3370
; 	bypass2 = 0;
	sts _bypass2,R2
	.dbline 3371
; 	bypass1 = 0;
	sts _bypass1,R2
	.dbline 3372
; 	}
L994:
L993:
L991:
L989:
	.dbline 3375
; 	
;  // reference selector
;  if ((reference != INTERNAL) && (ref_lock_status == LOCKED))
	lds R2,_reference
	tst R2
	breq L996
	lds R24,_ref_lock_status
	cpi R24,1
	brne L996
	.dbline 3376
;     altera_reference_input = RMCK5;		// RMCK = 101
	ldi R24,4
	sts _altera_reference_input,R24
	xjmp L997
L996:
	.dbline 3378
;  else
;  	altera_reference_input = RMCK6;		// RMCK = 110
	ldi R24,5
	sts _altera_reference_input,R24
L997:
	.dbline 3381
;   	
;  // Pro Logic enabled
;  if (PLEenable == YES)
	lds R24,_PLEenable
	cpi R24,1
	brne L998
	.dbline 3382
;  	PLE = 0x08;
	ldi R24,8
	sts _PLE,R24
	xjmp L999
L998:
	.dbline 3384
;  else
;  	PLE = 0;
	clr R2
	sts _PLE,R2
L999:
	.dbline 3387
;  
;  // Speaker on or off
;  if (speaker == OFF)
	lds R2,_speaker
	tst R2
	brne L1000
	.dbline 3388
;  	speakerON = 0;
	clr R2
	sts _speakerON,R2
	xjmp L1001
L1000:
	.dbline 3390
;  else
;  	speakerON = 0x10;
	ldi R24,16
	sts _speakerON,R24
L1001:
	.dbline 3393
;  
;  // Outputs variable or fixed
;  if (output == FIXED){
	lds R24,_output
	cpi R24,1
	brne L1002
	.dbline 3393
	.dbline 3394
;  	output1 = FIXED_OUTPUT_GAIN;
	ldi R24,61
	sts _output1,R24
	.dbline 3395
; 	output2 = FIXED_OUTPUT_GAIN;
	sts _output2,R24
	.dbline 3396
; 	output3 = FIXED_OUTPUT_GAIN;
	sts _output3,R24
	.dbline 3397
; 	output4 = FIXED_OUTPUT_GAIN;
	sts _output4,R24
	.dbline 3398
; 	}
	xjmp L1003
L1002:
	.dbline 3399
;  else if (output == VARIABLE){
	lds R2,_output
	tst R2
	brne L1004
	.dbline 3399
	.dbline 3400
;  	output1 = volume_level;
	lds R2,_volume_level
	sts _output1,R2
	.dbline 3401
;  	output2 = volume_level;
	sts _output2,R2
	.dbline 3402
;  	output3 = volume_level;
	sts _output3,R2
	.dbline 3403
;  	output4 = volume_level;
	sts _output4,R2
	.dbline 3404
;  	}
L1004:
L1003:
	.dbline 3407
;  
;  // Voice Over enabled
;  if (mode == MODE3){
	lds R24,_mode
	cpi R24,3
	brne L1006
	.dbline 3407
	.dbline 3408
;   	if (voiceover == YES){
	lds R24,_voiceover
	cpi R24,1
	brne L1008
	.dbline 3408
	.dbline 3410
;  	   //VoiceoverEnable = FIXED_OUTPUT_GAIN;
; 	   VoiceoverEnable = output1;
	lds R2,_output1
	sts _VoiceoverEnable,R2
	.dbline 3411
; 	   swap = 0x80;
	ldi R24,128
	sts _swap,R24
	.dbline 3413
; 	   //DimEnable = FIXED_DIM_GAIN;			//-20 right now
; 	   DimEnable = dim;			
	lds R2,_dim
	sts _DimEnable,R2
	.dbline 3414
; 	   }
	xjmp L1007
L1008:
	.dbline 3415
;  	else{		   				//voiceover disable
	.dbline 3416
;  	   VoiceoverEnable = 0;
	clr R2
	sts _VoiceoverEnable,R2
	.dbline 3417
; 	   swap = 0x80;
	ldi R24,128
	sts _swap,R24
	.dbline 3418
; 	   DimEnable = UNITY_DIM_GAIN;
	ldi R24,61
	sts _DimEnable,R24
	.dbline 3419
; 	   }
	.dbline 3420
; 	}
	xjmp L1007
L1006:
	.dbline 3421
;  else{ 			   				//voiceover disable
	.dbline 3422
;  	VoiceoverEnable = 0;
	clr R2
	sts _VoiceoverEnable,R2
	.dbline 3423
; 	swap = 0;
	sts _swap,R2
	.dbline 3424
; 	DimEnable = UNITY_DIM_GAIN;
	ldi R24,61
	sts _DimEnable,R24
	.dbline 3425
; 	}
L1007:
	.dbline 3428
; 	  
;  // monitor output selector, either L/R output or Speaker output
;  if (monitor_output == SPEAKER)
	lds R24,_monitor_output
	cpi R24,1
	brne L1010
	.dbline 3429
;  	monitor_select = 0x80;		// allow presets speaker selects to be routed to monitor outputs
	ldi R24,128
	sts _monitor_select,R24
	xjmp L1011
L1010:
	.dbline 3431
;  else
;  	monitor_select = 0;
	clr R2
	sts _monitor_select,R2
L1011:
	.dbline 3434
; 			
;  // source type selector for AES inputs
;  if (mode == MODE1){
	lds R24,_mode
	cpi R24,1
	breq X36
	xjmp L1012
X36:
	.dbline 3434
	.dbline 3435
;  	if (monitor_individual_channels == YES){
	lds R24,_monitor_individual_channels
	cpi R24,1
	brne L1014
	.dbline 3435
	.dbline 3436
; 	   monitor_select = 0x80;	// allow presets speaker selects to be routed to monitor outputs
	ldi R24,128
	sts _monitor_select,R24
	.dbline 3437
; 	   output1 = 0;
	clr R2
	sts _output1,R2
	.dbline 3438
;  	   output2 = 0;
	sts _output2,R2
	.dbline 3439
;  	   output3 = 0;
	sts _output3,R2
	.dbline 3440
;  	   output4 = 0;
	sts _output4,R2
	.dbline 3441
;  	   }
L1014:
	.dbline 3442
; 	if (input_type == AES75){
	lds R24,_input_type
	cpi R24,1
	brne L1016
	.dbline 3442
	.dbline 3443
;  	   altera_aes4_input = 0x0E;
	ldi R24,14
	sts _altera_aes4_input,R24
	.dbline 3444
; 	   altera_aes3_input_MSB = 0x01;
	ldi R24,1
	sts _altera_aes3_input_MSB,R24
	.dbline 3445
; 	   altera_aes3_input_LSB = 0x80;
	ldi R24,128
	sts _altera_aes3_input_LSB,R24
	.dbline 3446
; 	   altera_aes2_input = 0x28;
	ldi R24,40
	sts _altera_aes2_input,R24
	.dbline 3447
; 	   altera_aes1_input = 0x04;
	ldi R24,4
	sts _altera_aes1_input,R24
	.dbline 3448
; 	   demuxselect = 0;
	clr R2
	sts _demuxselect,R2
	.dbline 3449
; 	   }
	xjmp L1013
L1016:
	.dbline 3450
;     else if (input_type == AES110){
	lds R24,_input_type
	cpi R24,2
	brne L1018
	.dbline 3450
	.dbline 3451
;  	   altera_aes4_input = 0x06;
	ldi R24,6
	sts _altera_aes4_input,R24
	.dbline 3452
; 	   altera_aes3_input_MSB = 0x00;
	clr R2
	sts _altera_aes3_input_MSB,R2
	.dbline 3453
; 	   altera_aes3_input_LSB = 0x80;
	ldi R24,128
	sts _altera_aes3_input_LSB,R24
	.dbline 3454
; 	   altera_aes2_input = 0x08;
	ldi R24,8
	sts _altera_aes2_input,R24
	.dbline 3455
; 	   altera_aes1_input = 0x00;
	sts _altera_aes1_input,R2
	.dbline 3456
; 	   demuxselect = 0;
	sts _demuxselect,R2
	.dbline 3457
; 	   }
	xjmp L1013
L1018:
	.dbline 3458
;     else if (input_type == SDI12){
	lds R24,_input_type
	cpi R24,3
	brne L1020
	.dbline 3458
	.dbline 3459
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 3460
; 	   demux12select = 0x40;
	ldi R24,64
	sts _demux12select,R24
	.dbline 3461
; 	   }
	xjmp L1013
L1020:
	.dbline 3462
;     else if (input_type == SDI34){
	lds R24,_input_type
	cpi R24,4
	breq X37
	xjmp L1013
X37:
	.dbline 3462
	.dbline 3463
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 3464
; 	   demux12select = 0x40;
	ldi R24,64
	sts _demux12select,R24
	.dbline 3465
; 	   } 	
	.dbline 3466
; 	}
	xjmp L1013
L1012:
	.dbline 3467
;   else if (mode == MODE4){
	lds R24,_mode
	cpi R24,4
	breq X38
	xjmp L1024
X38:
	.dbline 3467
	.dbline 3468
;  	if (monitor_individual_channels == YES){
	lds R24,_monitor_individual_channels
	cpi R24,1
	brne L1026
	.dbline 3468
	.dbline 3469
; 	   monitor_select = 0x80;	// allow presets speaker selects to be routed to monitor outputs
	ldi R24,128
	sts _monitor_select,R24
	.dbline 3470
; 	   output1 = 0;
	clr R2
	sts _output1,R2
	.dbline 3471
;  	   output2 = 0;
	sts _output2,R2
	.dbline 3472
;  	   output3 = 0;
	sts _output3,R2
	.dbline 3473
;  	   output4 = 0;
	sts _output4,R2
	.dbline 3474
;  	   }
L1026:
	.dbline 3475
; 	if (input_type == AES75){
	lds R24,_input_type
	cpi R24,1
	brne L1028
	.dbline 3475
	.dbline 3476
;  	   if (input == NO4){
	lds R24,_input
	cpi R24,52
	brne L1030
	.dbline 3476
	.dbline 3478
; 	   	  //CS8416_write4(0x04,0x80); // normal operation of CS8416 RUN=1
;  		  CS8416_write4(0x01,0x14); // send to address 1
	ldi R18,20
	ldi R16,1
	xcall _CS8416_write4
	.dbline 3479
;  		  }
	xjmp L1031
L1030:
	.dbline 3480
; 	   else{
	.dbline 3481
; 	   	  CS8416_write4(0x01,0x54); // send to address 1
	ldi R18,84
	ldi R16,1
	xcall _CS8416_write4
	.dbline 3483
;  		  //CS8416_write4(0x04,0x87); // normal operation of CS8416 RUN=1
;  		  }
L1031:
	.dbline 3485
; 
; 	   altera_aes4_input = 0x0E;
	ldi R24,14
	sts _altera_aes4_input,R24
	.dbline 3486
; 	   altera_aes3_input_MSB = 0x01;
	ldi R24,1
	sts _altera_aes3_input_MSB,R24
	.dbline 3487
; 	   altera_aes3_input_LSB = 0x80;
	ldi R24,128
	sts _altera_aes3_input_LSB,R24
	.dbline 3488
; 	   altera_aes2_input = 0x28;
	ldi R24,40
	sts _altera_aes2_input,R24
	.dbline 3489
; 	   altera_aes1_input = 0x04;
	ldi R24,4
	sts _altera_aes1_input,R24
	.dbline 3490
; 	   demuxselect = 0;
	clr R2
	sts _demuxselect,R2
	.dbline 3491
; 	   }
	xjmp L1025
L1028:
	.dbline 3492
;     else if (input_type == AES110){
	lds R24,_input_type
	cpi R24,2
	brne L1032
	.dbline 3492
	.dbline 3493
;  	   if (input == NO4){
	lds R24,_input
	cpi R24,52
	brne L1034
	.dbline 3493
	.dbline 3495
; 	   	  //CS8416_write4(0x04,0x80); // normal operation of CS8416 RUN=1
;  		  CS8416_write4(0x01,0x14); // send to address 1
	ldi R18,20
	ldi R16,1
	xcall _CS8416_write4
	.dbline 3496
;  		  }
	xjmp L1035
L1034:
	.dbline 3497
; 	   else{
	.dbline 3498
; 	   	  CS8416_write4(0x01,0x54); // send to address 1
	ldi R18,84
	ldi R16,1
	xcall _CS8416_write4
	.dbline 3500
;  		  //CS8416_write4(0x04,0x87); // normal operation of CS8416 RUN=1
;  		  }
L1035:
	.dbline 3502
; 	 
; 	   altera_aes4_input = 0x06;
	ldi R24,6
	sts _altera_aes4_input,R24
	.dbline 3503
; 	   altera_aes3_input_MSB = 0x00;
	clr R2
	sts _altera_aes3_input_MSB,R2
	.dbline 3504
; 	   altera_aes3_input_LSB = 0x80;
	ldi R24,128
	sts _altera_aes3_input_LSB,R24
	.dbline 3505
; 	   altera_aes2_input = 0x08;
	ldi R24,8
	sts _altera_aes2_input,R24
	.dbline 3506
; 	   altera_aes1_input = 0x00;
	sts _altera_aes1_input,R2
	.dbline 3507
; 	   demuxselect = 0;
	sts _demuxselect,R2
	.dbline 3508
; 	   }
	xjmp L1025
L1032:
	.dbline 3509
;     else if (input_type == SDI12){
	lds R24,_input_type
	cpi R24,3
	brne L1036
	.dbline 3509
	.dbline 3510
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 3511
; 	   demux12select = 0x40;
	ldi R24,64
	sts _demux12select,R24
	.dbline 3512
; 	   }
	xjmp L1025
L1036:
	.dbline 3513
;     else if (input_type == SDI34){
	lds R24,_input_type
	cpi R24,4
	breq X39
	xjmp L1025
X39:
	.dbline 3513
	.dbline 3514
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 3515
; 	   demux12select = 0x40;
	ldi R24,64
	sts _demux12select,R24
	.dbline 3516
; 	   } 	
	.dbline 3517
; 	}
	xjmp L1025
L1024:
	.dbline 3518
;   else{
	.dbline 3519
;  	if (input_type == AES75){
	lds R24,_input_type
	cpi R24,1
	brne L1040
	.dbline 3519
	.dbline 3520
;  	   altera_aes4_input = 0x0E;
	ldi R24,14
	sts _altera_aes4_input,R24
	.dbline 3521
; 	   altera_aes3_input_MSB = 0x01;
	ldi R24,1
	sts _altera_aes3_input_MSB,R24
	.dbline 3522
; 	   altera_aes3_input_LSB = 0x80;
	ldi R24,128
	sts _altera_aes3_input_LSB,R24
	.dbline 3523
; 	   altera_aes2_input = 0x28;
	ldi R24,40
	sts _altera_aes2_input,R24
	.dbline 3524
; 	   altera_aes1_input = 0x04;
	ldi R24,4
	sts _altera_aes1_input,R24
	.dbline 3525
; 	   demuxselect = 0;
	clr R2
	sts _demuxselect,R2
	.dbline 3526
; 	   }
	xjmp L1041
L1040:
	.dbline 3527
;     else if (input_type == AES110){
	lds R24,_input_type
	cpi R24,2
	brne L1042
	.dbline 3527
	.dbline 3528
;  	   altera_aes4_input = 0x06;
	ldi R24,6
	sts _altera_aes4_input,R24
	.dbline 3529
; 	   altera_aes3_input_MSB = 0x00;
	clr R2
	sts _altera_aes3_input_MSB,R2
	.dbline 3530
; 	   altera_aes3_input_LSB = 0x80;
	ldi R24,128
	sts _altera_aes3_input_LSB,R24
	.dbline 3531
; 	   altera_aes2_input = 0x08;
	ldi R24,8
	sts _altera_aes2_input,R24
	.dbline 3532
; 	   altera_aes1_input = 0x00;
	sts _altera_aes1_input,R2
	.dbline 3533
; 	   demuxselect = 0;
	sts _demuxselect,R2
	.dbline 3534
; 	   }
	xjmp L1043
L1042:
	.dbline 3535
;     else if (input_type == SDI12){
	lds R24,_input_type
	cpi R24,3
	brne L1044
	.dbline 3535
	.dbline 3536
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 3537
; 	   demux12select = 0x40;
	ldi R24,64
	sts _demux12select,R24
	.dbline 3538
; 	   }
	xjmp L1045
L1044:
	.dbline 3539
;     else if (input_type == SDI34){
	lds R24,_input_type
	cpi R24,4
	brne L1046
	.dbline 3539
	.dbline 3540
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 3541
; 	   demux12select = 0x40;
	ldi R24,64
	sts _demux12select,R24
	.dbline 3542
; 	   } 	
L1046:
L1045:
L1043:
L1041:
	.dbline 3543
; 	}  
L1025:
L1013:
	.dbline -2
L693:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e ALTERA_read_write _ALTERA_read_write fV
;          index -> R20
	.even
_ALTERA_read_write::
	xcall push_gset1
	.dbline -1
	.dbline 3550
; }
; /*****************************************************************/
; // This is a multi byte write routine to the ALTERA that also reads
; // data at the same time from the ALTERA.
; 
; void ALTERA_read_write(void)
; {
	.dbline 3551
;  unsigned char index = 0;
	clr R20
	.dbline 3553
;  
;  ALTERA_FSYNCH_HIGH;
	sbi 0x15,7
	xjmp L1050
L1049:
	.dbline 3555
	.dbline 3556
	ldi R24,<_ALTERA_BUFFER_out
	ldi R25,>_ALTERA_BUFFER_out
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	xcall _ALTERA_read_write_data
	ldi R24,<_ALTERA_BUFFER_in
	ldi R25,>_ALTERA_BUFFER_in
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 3557
	inc R20
	.dbline 3558
L1050:
	.dbline 3555
;  
;  while (index < ALTERA_BUFFER){
	cpi R20,80
	brlo L1049
	.dbline -2
L1048:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r index 20 c
	.dbend
	.dbfunc e ALTERA_read_write_data _ALTERA_read_write_data fc
;              i -> R20
;        data_in -> R22
;       data_out -> R16
	.even
_ALTERA_read_write_data::
	xcall push_gset2
	.dbline -1
	.dbline 3567
;  	   ALTERA_BUFFER_in[index] = ALTERA_read_write_data(ALTERA_BUFFER_out[index]);
;  	   index++;
; 	   }
; }
; /*****************************************************************/
; // Call this routine to write data to the ALTERA one bit at a time.
; // The number of bit shifted in are limited by constant BIT_COUNTER.
; // MSB is shifted out first.
; // e.g. write_data(DIP_SWITCHES);
;  
; unsigned char ALTERA_read_write_data(unsigned char data_out)
; {
	.dbline 3568
;  unsigned char i, data_in = 0;
	clr R22
	.dbline 3570
;  
;  ALTERA_CLOCK_LOW;		  	  	  // have clock low
	cbi 0x15,6
	.dbline 3572
;  
;  for (i = 0; i < BIT_COUNTER; i++) 	  //BIT COUNTER = 8
	clr R20
	xjmp L1056
L1053:
	.dbline 3573
;  {
	.dbline 3574
;   if ((data_out & 0x80) == 0)
	sbrc R16,7
	rjmp L1057
	.dbline 3575
;   	 ALTERA_WRITE_LOW;		   	  // send 0 for data
	cbi 0x15,5
	xjmp L1058
L1057:
	.dbline 3577
;   else
;   	 ALTERA_WRITE_HIGH;			  // send 1 for data
	sbi 0x15,5
L1058:
	.dbline 3579
;   
;   data_out = data_out << 1;	 	  // left shift 1 place
	lsl R16
	.dbline 3581
;   
;   ALTERA_CLOCK_HIGH;
	sbi 0x15,6
	.dbline 3583
;   
;   data_in = data_in << 1;	 	  // left shift 1 place
	lsl R22
	.dbline 3585
;   
;   if ((DATA_READ) != 0)
	sbis 0x13,4
	rjmp L1059
	.dbline 3586
;   	 data_in |= 0x01;  	 		  // received 1 for data
	ori R22,1
	xjmp L1060
L1059:
	.dbline 3588
;   else
;   	 data_in &= ~0x01;			  // received 0 for data
	andi R22,254
L1060:
	.dbline 3590
	cbi 0x15,6
	.dbline 3592
	cbi 0x15,7
	.dbline 3594
L1054:
	.dbline 3572
	inc R20
L1056:
	.dbline 3572
	cpi R20,8
	brlo L1053
	.dbline 3596
;   
;   ALTERA_CLOCK_LOW;
;   
;   ALTERA_FSYNCH_LOW;
;   
;    }
; 
;  return data_in;
	mov R16,R22
	.dbline -2
L1052:
	xcall pop_gset2
	.dbline 0 ; func end
	ret
	.dbsym r i 20 c
	.dbsym r data_in 22 c
	.dbsym r data_out 16 c
	.dbend
	.dbfunc e SPI_translation _SPI_translation fV
	.even
_SPI_translation::
	.dbline -1
	.dbline 3603
; }
; /******** THIS IS THE END OF THE ALTERA SUBROUTINES *************/
; /****************************************************************/
; /*  This is the section for the SPI								*/
; /****************************************************************/
; void SPI_translation(void)
; {
	.dbline 3604
;  if (buffer_full == YES){
	lds R24,_buffer_full
	cpi R24,1
	breq X40
	xjmp L1062
X40:
	.dbline 3604
	.dbline 3605
;  	SPI_disable();
	xcall _SPI_disable
	.dbline 3607
; 	
; 	RAW_bitstream_format = BITSTREAM_FORMAT_MASK & SPI_data_buffer[0];
	lds R24,_SPI_data_buffer
	andi R24,112
	sts _RAW_bitstream_format,R24
	.dbline 3608
; 	RAW_dolby_frame_rate = DOLBY_FRAME_RATE_MASK & SPI_data_buffer[0];
	lds R24,_SPI_data_buffer
	andi R24,7
	sts _RAW_dolby_frame_rate,R24
	.dbline 3609
; 	RAW_program_configuration = PROGRAM_CONFIGURATION_MASK & SPI_data_buffer[3];
	lds R24,_SPI_data_buffer+3
	andi R24,63
	sts _RAW_program_configuration,R24
	.dbline 3610
; 	RAW_dolby_digital_data_rate = DOLBY_DATA_RATE_MASK & SPI_data_buffer[29];
	lds R24,_SPI_data_buffer+29
	andi R24,31
	sts _RAW_dolby_digital_data_rate,R24
	.dbline 3611
; 	RAW_DD_program_configuration = PROGRAM_DD_CONFIGURATION_MASK & SPI_data_buffer[13];
	lds R24,_SPI_data_buffer+13
	andi R24,224
	sts _RAW_DD_program_configuration,R24
	.dbline 3612
; 	RAW_LFE_configuration = PROGRAM_LFE_MASK & SPI_data_buffer[12];
	lds R24,_SPI_data_buffer+12
	andi R24,128
	sts _RAW_LFE_configuration,R24
	.dbline 3613
; 	RAW_dolby_samplerate = SAMPLERATE_MASK & SPI_data_buffer[3];
	lds R24,_SPI_data_buffer+3
	andi R24,192
	sts _RAW_dolby_samplerate,R24
	.dbline 3615
; 	
; 	if (ProgramNumber == NO1){
	lds R24,_ProgramNumber
	cpi R24,49
	breq X41
	xjmp L1069
X41:
	.dbline 3615
	.dbline 3616
; 	   RAW_DD_dialogue_normalization1 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[13];
	lds R24,_SPI_data_buffer+13
	andi R24,31
	sts _RAW_DD_dialogue_normalization1,R24
	.dbline 3617
; 	   RAW_dolby_bitstream_mode1 = BITSTREAM_MODE_MASK & SPI_data_buffer[12];
	lds R24,_SPI_data_buffer+12
	andi R24,112
	sts _RAW_dolby_bitstream_mode1,R24
	.dbline 3618
; 	   RAW_center_mixlevel1 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[12];
	lds R24,_SPI_data_buffer+12
	andi R24,12
	sts _RAW_center_mixlevel1,R24
	.dbline 3619
; 	   RAW_surround_mixlevel1 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[12];
	lds R24,_SPI_data_buffer+12
	andi R24,3
	sts _RAW_surround_mixlevel1,R24
	.dbline 3620
; 	   RAW_rf_overmodulation1 = RF_OVERMODULATION_MASK & SPI_data_buffer[29];
	lds R24,_SPI_data_buffer+29
	andi R24,128
	sts _RAW_rf_overmodulation1,R24
	.dbline 3621
; 	   RAW_dolby_surround_mode1 = SURROUND_MODE_MASK & SPI_data_buffer[29];
	lds R24,_SPI_data_buffer+29
	andi R24,64
	sts _RAW_dolby_surround_mode1,R24
	.dbline 3623
; 	   
; 	   RAW_begin_gain1_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[92];
	lds R24,_SPI_data_buffer+92
	andi R24,255
	sts _RAW_begin_gain1_1,R24
	.dbline 3624
; 	   RAW_begin_gain1_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[93];
	lds R24,_SPI_data_buffer+93
	andi R24,3
	sts _RAW_begin_gain1_2,R24
	.dbline 3626
; 	   
; 	   RAW_end_gain1_1 = END_GAIN_MASK1 & SPI_data_buffer[110];
	lds R24,_SPI_data_buffer+110
	andi R24,255
	sts _RAW_end_gain1_1,R24
	.dbline 3627
; 	   RAW_end_gain1_2 = END_GAIN_MASK2 & SPI_data_buffer[111];
	lds R24,_SPI_data_buffer+111
	andi R24,3
	sts _RAW_end_gain1_2,R24
	.dbline 3629
; 	   
; 	   RAW_audio_production_info1 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[28];
	lds R24,_SPI_data_buffer+28
	andi R24,1
	sts _RAW_audio_production_info1,R24
	.dbline 3630
; 	   RAW_extra_bitstream_mode1_1 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[44];
	lds R24,_SPI_data_buffer+44
	andi R24,128
	sts _RAW_extra_bitstream_mode1_1,R24
	.dbline 3631
; 	   RAW_extra_bitstream_mode2_1 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[60];
	lds R24,_SPI_data_buffer+60
	andi R24,128
	sts _RAW_extra_bitstream_mode2_1,R24
	.dbline 3633
; 	   
; 	   if (RAW_extra_bitstream_mode1_1 != 0){
	lds R2,_RAW_extra_bitstream_mode1_1
	tst R2
	breq L1084
	.dbline 3633
	.dbline 3635
; 	   	  // bitstream #1 information
; 		  RAW_DD_lt_rt_surround_mix1 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[44];
	lds R24,_SPI_data_buffer+44
	andi R24,56
	sts _RAW_DD_lt_rt_surround_mix1,R24
	.dbline 3636
; 	   	  RAW_DD_lt_rt_center_mix1 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[44];
	lds R24,_SPI_data_buffer+44
	andi R24,7
	sts _RAW_DD_lt_rt_center_mix1,R24
	.dbline 3637
; 	   	  RAW_DD_stereo_downmix1 = STEREO_DOWNMIX_MASK & SPI_data_buffer[45];
	lds R24,_SPI_data_buffer+45
	andi R24,192
	sts _RAW_DD_stereo_downmix1,R24
	.dbline 3638
; 	   	  RAW_DD_lo_ro_center_mix1 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[45];
	lds R24,_SPI_data_buffer+45
	andi R24,7
	sts _RAW_DD_lo_ro_center_mix1,R24
	.dbline 3639
; 	   	  RAW_DD_lo_ro_surround_mix1 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[45];
	lds R24,_SPI_data_buffer+45
	andi R24,56
	sts _RAW_DD_lo_ro_surround_mix1,R24
	.dbline 3640
; 	   	  }
L1084:
	.dbline 3641
; 	   if (RAW_extra_bitstream_mode2_1 != 0){
	lds R2,_RAW_extra_bitstream_mode2_1
	tst R2
	brne X42
	xjmp L1091
X42:
	.dbline 3641
	.dbline 3643
; 	   	  // bitstream #2 information
; 		  RAW_dolby_surround_ex1 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[60];
	lds R24,_SPI_data_buffer+60
	andi R24,96
	sts _RAW_dolby_surround_ex1,R24
	.dbline 3644
; 	   	  RAW_dolby_headphone1 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[60];
	lds R24,_SPI_data_buffer+60
	andi R24,24
	sts _RAW_dolby_headphone1,R24
	.dbline 3645
; 	   	  RAW_ad_converter1 = AD_CONVERTER_MASK & SPI_data_buffer[60];
	lds R24,_SPI_data_buffer+60
	andi R24,4
	sts _RAW_ad_converter1,R24
	.dbline 3646
; 	   	  RAW_dynamic_range_gain_exist1 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[60];
	lds R24,_SPI_data_buffer+60
	andi R24,2
	sts _RAW_dynamic_range_gain_exist1,R24
	.dbline 3647
; 	   	  RAW_compression_gain_exist1 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[60];
	lds R24,_SPI_data_buffer+60
	andi R24,1
	sts _RAW_compression_gain_exist1,R24
	.dbline 3648
; 	   	  RAW_dynamic_range_gain1 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[77];
	lds R24,_SPI_data_buffer+77
	andi R24,255
	sts _RAW_dynamic_range_gain1,R24
	.dbline 3649
; 	   	  RAW_compression_gain1 = COMPRESSION_GAIN_MASK & SPI_data_buffer[76];
	lds R24,_SPI_data_buffer+76
	andi R24,255
	sts _RAW_compression_gain1,R24
	.dbline 3650
; 	   	  RAW_original_bitstream1 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[61];
	lds R24,_SPI_data_buffer+61
	andi R24,64
	sts _RAW_original_bitstream1,R24
	.dbline 3651
; 	   	  RAW_copyright1 = COPYRIGHT_MASK & SPI_data_buffer[61];
	lds R24,_SPI_data_buffer+61
	andi R24,32
	sts _RAW_copyright1,R24
	.dbline 3652
; 	   	  RAW_DC_highpass_filter1 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[61];
	lds R24,_SPI_data_buffer+61
	andi R24,16
	sts _RAW_DC_highpass_filter1,R24
	.dbline 3653
; 	   	  RAW_bandwidth_lowpass_filter1 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[61];
	lds R24,_SPI_data_buffer+61
	andi R24,8
	sts _RAW_bandwidth_lowpass_filter1,R24
	.dbline 3654
; 		  RAW_LFE_lowpass_filter1 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[61];
	lds R24,_SPI_data_buffer+61
	andi R24,4
	sts _RAW_LFE_lowpass_filter1,R24
	.dbline 3655
; 	   	  RAW_surround_3db_attn1 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[61];
	lds R24,_SPI_data_buffer+61
	andi R24,2
	sts _RAW_surround_3db_attn1,R24
	.dbline 3656
; 	   	  RAW_surround_90_phase_shift1 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[61];
	lds R24,_SPI_data_buffer+61
	andi R24,1
	sts _RAW_surround_90_phase_shift1,R24
	.dbline 3657
; 		  }
L1091:
	.dbline 3658
; 	   if (RAW_audio_production_info1 != 0){
	lds R2,_RAW_audio_production_info1
	tst R2
	breq L1107
	.dbline 3658
	.dbline 3660
; 	   	  // audio production information
; 		  RAW_DD_mix_level1 = MIX_LEVEL_MASK & SPI_data_buffer[28];
	lds R24,_SPI_data_buffer+28
	andi R24,62
	sts _RAW_DD_mix_level1,R24
	.dbline 3661
; 	   	  RAW_DD_room_type1 = ROOM_TYPE_MASK & SPI_data_buffer[28];
	lds R24,_SPI_data_buffer+28
	andi R24,192
	sts _RAW_DD_room_type1,R24
	.dbline 3662
; 		  }
L1107:
	.dbline 3663
; 	   }
L1069:
	.dbline 3664
; 	if (ProgramNumber == NO2){
	lds R24,_ProgramNumber
	cpi R24,50
	breq X43
	xjmp L1111
X43:
	.dbline 3664
	.dbline 3665
; 	   RAW_DD_dialogue_normalization2 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[15];
	lds R24,_SPI_data_buffer+15
	andi R24,31
	sts _RAW_DD_dialogue_normalization2,R24
	.dbline 3666
; 	   RAW_dolby_bitstream_mode2 = BITSTREAM_MODE_MASK & SPI_data_buffer[14];
	lds R24,_SPI_data_buffer+14
	andi R24,112
	sts _RAW_dolby_bitstream_mode2,R24
	.dbline 3667
; 	   RAW_center_mixlevel2 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[14];
	lds R24,_SPI_data_buffer+14
	andi R24,12
	sts _RAW_center_mixlevel2,R24
	.dbline 3668
; 	   RAW_surround_mixlevel2 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[14];
	lds R24,_SPI_data_buffer+14
	andi R24,3
	sts _RAW_surround_mixlevel2,R24
	.dbline 3669
; 	   RAW_rf_overmodulation2 = RF_OVERMODULATION_MASK & SPI_data_buffer[31];
	lds R24,_SPI_data_buffer+31
	andi R24,128
	sts _RAW_rf_overmodulation2,R24
	.dbline 3670
; 	   RAW_dolby_surround_mode2 = SURROUND_MODE_MASK & SPI_data_buffer[31];
	lds R24,_SPI_data_buffer+31
	andi R24,64
	sts _RAW_dolby_surround_mode2,R24
	.dbline 3672
; 	   	   
; 	   RAW_begin_gain2_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[94];
	lds R24,_SPI_data_buffer+94
	andi R24,255
	sts _RAW_begin_gain2_1,R24
	.dbline 3673
; 	   RAW_begin_gain2_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[95];
	lds R24,_SPI_data_buffer+95
	andi R24,3
	sts _RAW_begin_gain2_2,R24
	.dbline 3675
; 	   
; 	   RAW_end_gain2_1 = END_GAIN_MASK1 & SPI_data_buffer[112];
	lds R24,_SPI_data_buffer+112
	andi R24,255
	sts _RAW_end_gain2_1,R24
	.dbline 3676
; 	   RAW_end_gain2_2 = END_GAIN_MASK2 & SPI_data_buffer[113];
	lds R24,_SPI_data_buffer+113
	andi R24,3
	sts _RAW_end_gain2_2,R24
	.dbline 3678
; 	   
; 	   RAW_audio_production_info2 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[30];
	lds R24,_SPI_data_buffer+30
	andi R24,1
	sts _RAW_audio_production_info2,R24
	.dbline 3679
; 	   RAW_extra_bitstream_mode1_2 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[46];
	lds R24,_SPI_data_buffer+46
	andi R24,128
	sts _RAW_extra_bitstream_mode1_2,R24
	.dbline 3680
; 	   RAW_extra_bitstream_mode2_2 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[62];
	lds R24,_SPI_data_buffer+62
	andi R24,128
	sts _RAW_extra_bitstream_mode2_2,R24
	.dbline 3682
; 	   
; 	   if (RAW_extra_bitstream_mode1_2 != 0){
	lds R2,_RAW_extra_bitstream_mode1_2
	tst R2
	breq L1126
	.dbline 3682
	.dbline 3684
; 	   	  // bitstream information
; 		  RAW_DD_lt_rt_surround_mix2 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[46];
	lds R24,_SPI_data_buffer+46
	andi R24,56
	sts _RAW_DD_lt_rt_surround_mix2,R24
	.dbline 3685
; 	   	  RAW_DD_lt_rt_center_mix2 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[46];
	lds R24,_SPI_data_buffer+46
	andi R24,7
	sts _RAW_DD_lt_rt_center_mix2,R24
	.dbline 3686
; 	   	  RAW_DD_stereo_downmix2 = STEREO_DOWNMIX_MASK & SPI_data_buffer[47];
	lds R24,_SPI_data_buffer+47
	andi R24,192
	sts _RAW_DD_stereo_downmix2,R24
	.dbline 3687
; 	   	  RAW_DD_lo_ro_center_mix2 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[47];
	lds R24,_SPI_data_buffer+47
	andi R24,7
	sts _RAW_DD_lo_ro_center_mix2,R24
	.dbline 3688
; 	   	  RAW_DD_lo_ro_surround_mix2 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[47];
	lds R24,_SPI_data_buffer+47
	andi R24,56
	sts _RAW_DD_lo_ro_surround_mix2,R24
	.dbline 3689
; 	   	  }
L1126:
	.dbline 3690
; 	   if (RAW_extra_bitstream_mode2_2 != 0){
	lds R2,_RAW_extra_bitstream_mode2_2
	tst R2
	brne X44
	xjmp L1133
X44:
	.dbline 3690
	.dbline 3692
; 	   	  // bitstream #2 information
; 		  RAW_dolby_surround_ex2 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[62];
	lds R24,_SPI_data_buffer+62
	andi R24,96
	sts _RAW_dolby_surround_ex2,R24
	.dbline 3693
; 	   	  RAW_dolby_headphone2 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[62];
	lds R24,_SPI_data_buffer+62
	andi R24,24
	sts _RAW_dolby_headphone2,R24
	.dbline 3694
; 	   	  RAW_ad_converter2 = AD_CONVERTER_MASK & SPI_data_buffer[62];
	lds R24,_SPI_data_buffer+62
	andi R24,4
	sts _RAW_ad_converter2,R24
	.dbline 3695
; 	   	  RAW_dynamic_range_gain_exist2 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[62];
	lds R24,_SPI_data_buffer+62
	andi R24,2
	sts _RAW_dynamic_range_gain_exist2,R24
	.dbline 3696
; 	   	  RAW_compression_gain_exist2 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[62];
	lds R24,_SPI_data_buffer+62
	andi R24,1
	sts _RAW_compression_gain_exist2,R24
	.dbline 3697
; 	   	  RAW_dynamic_range_gain2 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[79];
	lds R24,_SPI_data_buffer+79
	andi R24,255
	sts _RAW_dynamic_range_gain2,R24
	.dbline 3698
; 	   	  RAW_compression_gain2 = COMPRESSION_GAIN_MASK & SPI_data_buffer[78];
	lds R24,_SPI_data_buffer+78
	andi R24,255
	sts _RAW_compression_gain2,R24
	.dbline 3699
; 	   	  RAW_original_bitstream2 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[63];
	lds R24,_SPI_data_buffer+63
	andi R24,64
	sts _RAW_original_bitstream2,R24
	.dbline 3700
; 	   	  RAW_copyright2 = COPYRIGHT_MASK & SPI_data_buffer[63];
	lds R24,_SPI_data_buffer+63
	andi R24,32
	sts _RAW_copyright2,R24
	.dbline 3701
; 	   	  RAW_DC_highpass_filter2 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[63];
	lds R24,_SPI_data_buffer+63
	andi R24,16
	sts _RAW_DC_highpass_filter2,R24
	.dbline 3702
; 	   	  RAW_bandwidth_lowpass_filter2 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[63];
	lds R24,_SPI_data_buffer+63
	andi R24,8
	sts _RAW_bandwidth_lowpass_filter2,R24
	.dbline 3703
; 		  RAW_LFE_lowpass_filter2 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[63];
	lds R24,_SPI_data_buffer+63
	andi R24,4
	sts _RAW_LFE_lowpass_filter2,R24
	.dbline 3704
; 	   	  RAW_surround_3db_attn2 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[63];
	lds R24,_SPI_data_buffer+63
	andi R24,2
	sts _RAW_surround_3db_attn2,R24
	.dbline 3705
; 	   	  RAW_surround_90_phase_shift2 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[63];
	lds R24,_SPI_data_buffer+63
	andi R24,1
	sts _RAW_surround_90_phase_shift2,R24
	.dbline 3706
; 		  }
L1133:
	.dbline 3707
; 	   if (RAW_audio_production_info2 != 0){
	lds R2,_RAW_audio_production_info2
	tst R2
	breq L1149
	.dbline 3707
	.dbline 3709
; 	   	  // audio production information
; 		  RAW_DD_mix_level2 = MIX_LEVEL_MASK & SPI_data_buffer[30];
	lds R24,_SPI_data_buffer+30
	andi R24,62
	sts _RAW_DD_mix_level2,R24
	.dbline 3710
; 	   	  RAW_DD_room_type2 = ROOM_TYPE_MASK & SPI_data_buffer[30];
	lds R24,_SPI_data_buffer+30
	andi R24,192
	sts _RAW_DD_room_type2,R24
	.dbline 3711
; 	   	  }
L1149:
	.dbline 3712
; 	   }
L1111:
	.dbline 3713
; 	if (ProgramNumber == NO3){
	lds R24,_ProgramNumber
	cpi R24,51
	breq X45
	xjmp L1153
X45:
	.dbline 3713
	.dbline 3714
; 	   RAW_DD_dialogue_normalization3 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[17];
	lds R24,_SPI_data_buffer+17
	andi R24,31
	sts _RAW_DD_dialogue_normalization3,R24
	.dbline 3715
; 	   RAW_dolby_bitstream_mode3 = BITSTREAM_MODE_MASK & SPI_data_buffer[16];
	lds R24,_SPI_data_buffer+16
	andi R24,112
	sts _RAW_dolby_bitstream_mode3,R24
	.dbline 3716
; 	   RAW_center_mixlevel3 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[16];
	lds R24,_SPI_data_buffer+16
	andi R24,12
	sts _RAW_center_mixlevel3,R24
	.dbline 3717
; 	   RAW_surround_mixlevel3 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[16];
	lds R24,_SPI_data_buffer+16
	andi R24,3
	sts _RAW_surround_mixlevel3,R24
	.dbline 3718
; 	   RAW_rf_overmodulation3 = RF_OVERMODULATION_MASK & SPI_data_buffer[33];
	lds R24,_SPI_data_buffer+33
	andi R24,128
	sts _RAW_rf_overmodulation3,R24
	.dbline 3719
; 	   RAW_dolby_surround_mode3 = SURROUND_MODE_MASK & SPI_data_buffer[33];
	lds R24,_SPI_data_buffer+33
	andi R24,64
	sts _RAW_dolby_surround_mode3,R24
	.dbline 3721
; 	   
; 	   RAW_begin_gain3_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[96];
	lds R24,_SPI_data_buffer+96
	andi R24,255
	sts _RAW_begin_gain3_1,R24
	.dbline 3722
; 	   RAW_begin_gain3_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[97];
	lds R24,_SPI_data_buffer+97
	andi R24,3
	sts _RAW_begin_gain3_2,R24
	.dbline 3724
; 	   
; 	   RAW_end_gain3_1 = END_GAIN_MASK1 & SPI_data_buffer[114];
	lds R24,_SPI_data_buffer+114
	andi R24,255
	sts _RAW_end_gain3_1,R24
	.dbline 3725
; 	   RAW_end_gain3_2 = END_GAIN_MASK2 & SPI_data_buffer[115];
	lds R24,_SPI_data_buffer+115
	andi R24,3
	sts _RAW_end_gain3_2,R24
	.dbline 3727
; 	   
; 	   RAW_audio_production_info3 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[32];
	lds R24,_SPI_data_buffer+32
	andi R24,1
	sts _RAW_audio_production_info3,R24
	.dbline 3728
; 	   RAW_extra_bitstream_mode1_3 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[48];
	lds R24,_SPI_data_buffer+48
	andi R24,128
	sts _RAW_extra_bitstream_mode1_3,R24
	.dbline 3729
; 	   RAW_extra_bitstream_mode2_3 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[64];
	lds R24,_SPI_data_buffer+64
	andi R24,128
	sts _RAW_extra_bitstream_mode2_3,R24
	.dbline 3731
; 	   
; 	   if (RAW_extra_bitstream_mode1_3 != 0){
	lds R2,_RAW_extra_bitstream_mode1_3
	tst R2
	breq L1168
	.dbline 3731
	.dbline 3733
; 	   	  // bitstream information
; 		  RAW_DD_lt_rt_surround_mix3 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[48];
	lds R24,_SPI_data_buffer+48
	andi R24,56
	sts _RAW_DD_lt_rt_surround_mix3,R24
	.dbline 3734
; 	   	  RAW_DD_lt_rt_center_mix3 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[48];
	lds R24,_SPI_data_buffer+48
	andi R24,7
	sts _RAW_DD_lt_rt_center_mix3,R24
	.dbline 3735
; 	   	  RAW_DD_stereo_downmix3 = STEREO_DOWNMIX_MASK & SPI_data_buffer[49];
	lds R24,_SPI_data_buffer+49
	andi R24,192
	sts _RAW_DD_stereo_downmix3,R24
	.dbline 3736
; 	   	  RAW_DD_lo_ro_center_mix3 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[49];
	lds R24,_SPI_data_buffer+49
	andi R24,7
	sts _RAW_DD_lo_ro_center_mix3,R24
	.dbline 3737
; 	   	  RAW_DD_lo_ro_surround_mix3 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[49];
	lds R24,_SPI_data_buffer+49
	andi R24,56
	sts _RAW_DD_lo_ro_surround_mix3,R24
	.dbline 3738
; 	   	  }
L1168:
	.dbline 3739
; 	   if (RAW_extra_bitstream_mode2_3 != 0){
	lds R2,_RAW_extra_bitstream_mode2_3
	tst R2
	brne X46
	xjmp L1175
X46:
	.dbline 3739
	.dbline 3741
; 	   	  // bitstream #2 information
; 		  RAW_dolby_surround_ex3 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[64];
	lds R24,_SPI_data_buffer+64
	andi R24,96
	sts _RAW_dolby_surround_ex3,R24
	.dbline 3742
; 	   	  RAW_dolby_headphone3 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[64];
	lds R24,_SPI_data_buffer+64
	andi R24,24
	sts _RAW_dolby_headphone3,R24
	.dbline 3743
; 	   	  RAW_ad_converter3 = AD_CONVERTER_MASK & SPI_data_buffer[64];
	lds R24,_SPI_data_buffer+64
	andi R24,4
	sts _RAW_ad_converter3,R24
	.dbline 3744
; 	   	  RAW_dynamic_range_gain_exist3 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[64];
	lds R24,_SPI_data_buffer+64
	andi R24,2
	sts _RAW_dynamic_range_gain_exist3,R24
	.dbline 3745
; 	   	  RAW_compression_gain_exist3 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[64];
	lds R24,_SPI_data_buffer+64
	andi R24,1
	sts _RAW_compression_gain_exist3,R24
	.dbline 3746
; 	   	  RAW_dynamic_range_gain3 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[81];
	lds R24,_SPI_data_buffer+81
	andi R24,255
	sts _RAW_dynamic_range_gain3,R24
	.dbline 3747
; 	   	  RAW_compression_gain3 = COMPRESSION_GAIN_MASK & SPI_data_buffer[80];
	lds R24,_SPI_data_buffer+80
	andi R24,255
	sts _RAW_compression_gain3,R24
	.dbline 3748
; 	   	  RAW_original_bitstream3 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[65];
	lds R24,_SPI_data_buffer+65
	andi R24,64
	sts _RAW_original_bitstream3,R24
	.dbline 3749
; 	   	  RAW_copyright3 = COPYRIGHT_MASK & SPI_data_buffer[65];
	lds R24,_SPI_data_buffer+65
	andi R24,32
	sts _RAW_copyright3,R24
	.dbline 3750
; 	   	  RAW_DC_highpass_filter3 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[65];
	lds R24,_SPI_data_buffer+65
	andi R24,16
	sts _RAW_DC_highpass_filter3,R24
	.dbline 3751
; 	   	  RAW_bandwidth_lowpass_filter3 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[65];
	lds R24,_SPI_data_buffer+65
	andi R24,8
	sts _RAW_bandwidth_lowpass_filter3,R24
	.dbline 3752
; 		  RAW_LFE_lowpass_filter3 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[65];
	lds R24,_SPI_data_buffer+65
	andi R24,4
	sts _RAW_LFE_lowpass_filter3,R24
	.dbline 3753
; 	   	  RAW_surround_3db_attn3 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[65];
	lds R24,_SPI_data_buffer+65
	andi R24,2
	sts _RAW_surround_3db_attn3,R24
	.dbline 3754
; 	   	  RAW_surround_90_phase_shift3 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[65];
	lds R24,_SPI_data_buffer+65
	andi R24,1
	sts _RAW_surround_90_phase_shift3,R24
	.dbline 3755
; 		  }
L1175:
	.dbline 3756
; 	   if (RAW_audio_production_info3 != 0){
	lds R2,_RAW_audio_production_info3
	tst R2
	breq L1191
	.dbline 3756
	.dbline 3758
; 	   	  // audio production information
; 		  RAW_DD_mix_level3 = MIX_LEVEL_MASK & SPI_data_buffer[32];
	lds R24,_SPI_data_buffer+32
	andi R24,62
	sts _RAW_DD_mix_level3,R24
	.dbline 3759
; 	   	  RAW_DD_room_type3 = ROOM_TYPE_MASK & SPI_data_buffer[32];
	lds R24,_SPI_data_buffer+32
	andi R24,192
	sts _RAW_DD_room_type3,R24
	.dbline 3760
; 	   	  }
L1191:
	.dbline 3761
; 	   }
L1153:
	.dbline 3762
; 	if (ProgramNumber == NO4){
	lds R24,_ProgramNumber
	cpi R24,52
	breq X47
	xjmp L1195
X47:
	.dbline 3762
	.dbline 3763
; 	   RAW_DD_dialogue_normalization4 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[19];
	lds R24,_SPI_data_buffer+19
	andi R24,31
	sts _RAW_DD_dialogue_normalization4,R24
	.dbline 3764
; 	   RAW_dolby_bitstream_mode4 = BITSTREAM_MODE_MASK & SPI_data_buffer[18];
	lds R24,_SPI_data_buffer+18
	andi R24,112
	sts _RAW_dolby_bitstream_mode4,R24
	.dbline 3765
; 	   RAW_center_mixlevel4 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[18];
	lds R24,_SPI_data_buffer+18
	andi R24,12
	sts _RAW_center_mixlevel4,R24
	.dbline 3766
; 	   RAW_surround_mixlevel4 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[18];
	lds R24,_SPI_data_buffer+18
	andi R24,3
	sts _RAW_surround_mixlevel4,R24
	.dbline 3767
; 	   RAW_rf_overmodulation4 = RF_OVERMODULATION_MASK & SPI_data_buffer[35];
	lds R24,_SPI_data_buffer+35
	andi R24,128
	sts _RAW_rf_overmodulation4,R24
	.dbline 3768
; 	   RAW_dolby_surround_mode4 = SURROUND_MODE_MASK & SPI_data_buffer[35];
	lds R24,_SPI_data_buffer+35
	andi R24,64
	sts _RAW_dolby_surround_mode4,R24
	.dbline 3770
; 	    
; 	   RAW_begin_gain4_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[98];
	lds R24,_SPI_data_buffer+98
	andi R24,255
	sts _RAW_begin_gain4_1,R24
	.dbline 3771
; 	   RAW_begin_gain4_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[99];
	lds R24,_SPI_data_buffer+99
	andi R24,3
	sts _RAW_begin_gain4_2,R24
	.dbline 3773
; 	   
; 	   RAW_end_gain4_1 = END_GAIN_MASK1 & SPI_data_buffer[116];
	lds R24,_SPI_data_buffer+116
	andi R24,255
	sts _RAW_end_gain4_1,R24
	.dbline 3774
; 	   RAW_end_gain4_2 = END_GAIN_MASK2 & SPI_data_buffer[117];
	lds R24,_SPI_data_buffer+117
	andi R24,3
	sts _RAW_end_gain4_2,R24
	.dbline 3776
; 	   
; 	   RAW_extra_bitstream_mode1_4 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[50];
	lds R24,_SPI_data_buffer+50
	andi R24,128
	sts _RAW_extra_bitstream_mode1_4,R24
	.dbline 3777
; 	   RAW_extra_bitstream_mode2_4 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[66];
	lds R24,_SPI_data_buffer+66
	andi R24,128
	sts _RAW_extra_bitstream_mode2_4,R24
	.dbline 3778
; 	   RAW_audio_production_info4 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[34];
	lds R24,_SPI_data_buffer+34
	andi R24,1
	sts _RAW_audio_production_info4,R24
	.dbline 3780
; 	  
; 	   if (RAW_extra_bitstream_mode1_4 != 0){
	lds R2,_RAW_extra_bitstream_mode1_4
	tst R2
	breq L1210
	.dbline 3780
	.dbline 3782
; 	   	  // bitstream information
; 		  RAW_DD_lt_rt_surround_mix4 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[50];
	lds R24,_SPI_data_buffer+50
	andi R24,56
	sts _RAW_DD_lt_rt_surround_mix4,R24
	.dbline 3783
; 	   	  RAW_DD_lt_rt_center_mix4 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[50];
	lds R24,_SPI_data_buffer+50
	andi R24,7
	sts _RAW_DD_lt_rt_center_mix4,R24
	.dbline 3784
; 	   	  RAW_DD_stereo_downmix4 = STEREO_DOWNMIX_MASK & SPI_data_buffer[51];
	lds R24,_SPI_data_buffer+51
	andi R24,192
	sts _RAW_DD_stereo_downmix4,R24
	.dbline 3785
; 	   	  RAW_DD_lo_ro_center_mix4 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[51];
	lds R24,_SPI_data_buffer+51
	andi R24,7
	sts _RAW_DD_lo_ro_center_mix4,R24
	.dbline 3786
; 	   	  RAW_DD_lo_ro_surround_mix4 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[51];
	lds R24,_SPI_data_buffer+51
	andi R24,56
	sts _RAW_DD_lo_ro_surround_mix4,R24
	.dbline 3787
; 	   	  }
L1210:
	.dbline 3788
; 	   if (RAW_extra_bitstream_mode2_4 != 0){
	lds R2,_RAW_extra_bitstream_mode2_4
	tst R2
	brne X48
	xjmp L1217
X48:
	.dbline 3788
	.dbline 3790
; 	   	  // bitstream #2 information
; 		  RAW_dolby_surround_ex4 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[66];
	lds R24,_SPI_data_buffer+66
	andi R24,96
	sts _RAW_dolby_surround_ex4,R24
	.dbline 3791
; 	   	  RAW_dolby_headphone4 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[66];
	lds R24,_SPI_data_buffer+66
	andi R24,24
	sts _RAW_dolby_headphone4,R24
	.dbline 3792
; 	   	  RAW_ad_converter4 = AD_CONVERTER_MASK & SPI_data_buffer[66];
	lds R24,_SPI_data_buffer+66
	andi R24,4
	sts _RAW_ad_converter4,R24
	.dbline 3793
; 	   	  RAW_dynamic_range_gain_exist4 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[66];
	lds R24,_SPI_data_buffer+66
	andi R24,2
	sts _RAW_dynamic_range_gain_exist4,R24
	.dbline 3794
; 	   	  RAW_compression_gain_exist4 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[66];
	lds R24,_SPI_data_buffer+66
	andi R24,1
	sts _RAW_compression_gain_exist4,R24
	.dbline 3795
; 	   	  RAW_dynamic_range_gain4 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[83];
	lds R24,_SPI_data_buffer+83
	andi R24,255
	sts _RAW_dynamic_range_gain4,R24
	.dbline 3796
; 	   	  RAW_compression_gain4 = COMPRESSION_GAIN_MASK & SPI_data_buffer[82];
	lds R24,_SPI_data_buffer+82
	andi R24,255
	sts _RAW_compression_gain4,R24
	.dbline 3797
; 	   	  RAW_original_bitstream4 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[67];
	lds R24,_SPI_data_buffer+67
	andi R24,64
	sts _RAW_original_bitstream4,R24
	.dbline 3798
; 	   	  RAW_copyright4 = COPYRIGHT_MASK & SPI_data_buffer[67];
	lds R24,_SPI_data_buffer+67
	andi R24,32
	sts _RAW_copyright4,R24
	.dbline 3799
; 	   	  RAW_DC_highpass_filter4 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[67];
	lds R24,_SPI_data_buffer+67
	andi R24,16
	sts _RAW_DC_highpass_filter4,R24
	.dbline 3800
; 	   	  RAW_bandwidth_lowpass_filter4 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[67];
	lds R24,_SPI_data_buffer+67
	andi R24,8
	sts _RAW_bandwidth_lowpass_filter4,R24
	.dbline 3801
; 		  RAW_LFE_lowpass_filter4 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[67];
	lds R24,_SPI_data_buffer+67
	andi R24,4
	sts _RAW_LFE_lowpass_filter4,R24
	.dbline 3802
; 	   	  RAW_surround_3db_attn4 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[67];
	lds R24,_SPI_data_buffer+67
	andi R24,2
	sts _RAW_surround_3db_attn4,R24
	.dbline 3803
; 	   	  RAW_surround_90_phase_shift4 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[67];
	lds R24,_SPI_data_buffer+67
	andi R24,1
	sts _RAW_surround_90_phase_shift4,R24
	.dbline 3804
; 		  }
L1217:
	.dbline 3805
; 	   if (RAW_audio_production_info4 != 0){
	lds R2,_RAW_audio_production_info4
	tst R2
	breq L1233
	.dbline 3805
	.dbline 3807
; 	   	  // audio production information
; 		  RAW_DD_mix_level4 = MIX_LEVEL_MASK & SPI_data_buffer[34];
	lds R24,_SPI_data_buffer+34
	andi R24,62
	sts _RAW_DD_mix_level4,R24
	.dbline 3808
; 	   	  RAW_DD_room_type4 = ROOM_TYPE_MASK & SPI_data_buffer[34];
	lds R24,_SPI_data_buffer+34
	andi R24,192
	sts _RAW_DD_room_type4,R24
	.dbline 3809
; 	   	  }
L1233:
	.dbline 3810
; 	   }
L1195:
	.dbline 3811
; 	if (ProgramNumber == NO5){
	lds R24,_ProgramNumber
	cpi R24,53
	breq X49
	xjmp L1237
X49:
	.dbline 3811
	.dbline 3812
; 	   RAW_DD_dialogue_normalization5 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[21];
	lds R24,_SPI_data_buffer+21
	andi R24,31
	sts _RAW_DD_dialogue_normalization5,R24
	.dbline 3813
; 	   RAW_dolby_bitstream_mode5 = BITSTREAM_MODE_MASK & SPI_data_buffer[20];
	lds R24,_SPI_data_buffer+20
	andi R24,112
	sts _RAW_dolby_bitstream_mode5,R24
	.dbline 3814
; 	   RAW_center_mixlevel5 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[20];
	lds R24,_SPI_data_buffer+20
	andi R24,12
	sts _RAW_center_mixlevel5,R24
	.dbline 3815
; 	   RAW_surround_mixlevel5 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[20];
	lds R24,_SPI_data_buffer+20
	andi R24,3
	sts _RAW_surround_mixlevel5,R24
	.dbline 3816
; 	   RAW_rf_overmodulation5 = RF_OVERMODULATION_MASK & SPI_data_buffer[37];
	lds R24,_SPI_data_buffer+37
	andi R24,128
	sts _RAW_rf_overmodulation5,R24
	.dbline 3817
; 	   RAW_dolby_surround_mode5 = SURROUND_MODE_MASK & SPI_data_buffer[37];
	lds R24,_SPI_data_buffer+37
	andi R24,64
	sts _RAW_dolby_surround_mode5,R24
	.dbline 3819
; 	   
; 	   RAW_begin_gain5_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[100];
	lds R24,_SPI_data_buffer+100
	andi R24,255
	sts _RAW_begin_gain5_1,R24
	.dbline 3820
; 	   RAW_begin_gain5_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[101];
	lds R24,_SPI_data_buffer+101
	andi R24,3
	sts _RAW_begin_gain5_2,R24
	.dbline 3822
; 	   
; 	   RAW_end_gain5_1 = END_GAIN_MASK1 & SPI_data_buffer[118];
	lds R24,_SPI_data_buffer+118
	andi R24,255
	sts _RAW_end_gain5_1,R24
	.dbline 3823
; 	   RAW_end_gain5_2 = END_GAIN_MASK2 & SPI_data_buffer[119];
	lds R24,_SPI_data_buffer+119
	andi R24,3
	sts _RAW_end_gain5_2,R24
	.dbline 3825
; 	   
; 	   RAW_audio_production_info5 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[36];
	lds R24,_SPI_data_buffer+36
	andi R24,1
	sts _RAW_audio_production_info5,R24
	.dbline 3826
; 	   RAW_extra_bitstream_mode1_5 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[52];
	lds R24,_SPI_data_buffer+52
	andi R24,128
	sts _RAW_extra_bitstream_mode1_5,R24
	.dbline 3827
; 	   RAW_extra_bitstream_mode2_5 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[68];
	lds R24,_SPI_data_buffer+68
	andi R24,128
	sts _RAW_extra_bitstream_mode2_5,R24
	.dbline 3829
; 	   
; 	   if (RAW_extra_bitstream_mode1_5 != 0){
	lds R2,_RAW_extra_bitstream_mode1_5
	tst R2
	breq L1252
	.dbline 3829
	.dbline 3831
; 	   	  // bitstream information
; 		  RAW_DD_lt_rt_surround_mix5 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[52];
	lds R24,_SPI_data_buffer+52
	andi R24,56
	sts _RAW_DD_lt_rt_surround_mix5,R24
	.dbline 3832
; 	   	  RAW_DD_lt_rt_center_mix5 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[52];
	lds R24,_SPI_data_buffer+52
	andi R24,7
	sts _RAW_DD_lt_rt_center_mix5,R24
	.dbline 3833
; 	   	  RAW_DD_stereo_downmix5 = STEREO_DOWNMIX_MASK & SPI_data_buffer[53];
	lds R24,_SPI_data_buffer+53
	andi R24,192
	sts _RAW_DD_stereo_downmix5,R24
	.dbline 3834
; 	   	  RAW_DD_lo_ro_center_mix5 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[53];
	lds R24,_SPI_data_buffer+53
	andi R24,7
	sts _RAW_DD_lo_ro_center_mix5,R24
	.dbline 3835
; 	   	  RAW_DD_lo_ro_surround_mix5 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[53];
	lds R24,_SPI_data_buffer+53
	andi R24,56
	sts _RAW_DD_lo_ro_surround_mix5,R24
	.dbline 3836
; 	   	  }
L1252:
	.dbline 3837
; 	   if (RAW_extra_bitstream_mode2_5 != 0){
	lds R2,_RAW_extra_bitstream_mode2_5
	tst R2
	brne X50
	xjmp L1259
X50:
	.dbline 3837
	.dbline 3839
; 	   	  // bitstream #2 information
; 		  RAW_dolby_surround_ex5 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[68];
	lds R24,_SPI_data_buffer+68
	andi R24,96
	sts _RAW_dolby_surround_ex5,R24
	.dbline 3840
; 	   	  RAW_dolby_headphone5 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[68];
	lds R24,_SPI_data_buffer+68
	andi R24,24
	sts _RAW_dolby_headphone5,R24
	.dbline 3841
; 	   	  RAW_ad_converter5 = AD_CONVERTER_MASK & SPI_data_buffer[68];
	lds R24,_SPI_data_buffer+68
	andi R24,4
	sts _RAW_ad_converter5,R24
	.dbline 3842
; 	   	  RAW_dynamic_range_gain_exist5 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[68];
	lds R24,_SPI_data_buffer+68
	andi R24,2
	sts _RAW_dynamic_range_gain_exist5,R24
	.dbline 3843
; 	   	  RAW_compression_gain_exist5 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[68];
	lds R24,_SPI_data_buffer+68
	andi R24,1
	sts _RAW_compression_gain_exist5,R24
	.dbline 3844
; 	   	  RAW_dynamic_range_gain5 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[85];
	lds R24,_SPI_data_buffer+85
	andi R24,255
	sts _RAW_dynamic_range_gain5,R24
	.dbline 3845
; 	   	  RAW_compression_gain5 = COMPRESSION_GAIN_MASK & SPI_data_buffer[84];
	lds R24,_SPI_data_buffer+84
	andi R24,255
	sts _RAW_compression_gain5,R24
	.dbline 3846
; 	   	  RAW_original_bitstream5 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[69];
	lds R24,_SPI_data_buffer+69
	andi R24,64
	sts _RAW_original_bitstream5,R24
	.dbline 3847
; 	   	  RAW_copyright5 = COPYRIGHT_MASK & SPI_data_buffer[69];
	lds R24,_SPI_data_buffer+69
	andi R24,32
	sts _RAW_copyright5,R24
	.dbline 3848
; 	   	  RAW_DC_highpass_filter5 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[69];
	lds R24,_SPI_data_buffer+69
	andi R24,16
	sts _RAW_DC_highpass_filter5,R24
	.dbline 3849
; 	   	  RAW_bandwidth_lowpass_filter5 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[69];
	lds R24,_SPI_data_buffer+69
	andi R24,8
	sts _RAW_bandwidth_lowpass_filter5,R24
	.dbline 3850
; 		  RAW_LFE_lowpass_filter5 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[69];
	lds R24,_SPI_data_buffer+69
	andi R24,4
	sts _RAW_LFE_lowpass_filter5,R24
	.dbline 3851
; 	   	  RAW_surround_3db_attn5 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[69];
	lds R24,_SPI_data_buffer+69
	andi R24,2
	sts _RAW_surround_3db_attn5,R24
	.dbline 3852
; 	   	  RAW_surround_90_phase_shift5 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[69];
	lds R24,_SPI_data_buffer+69
	andi R24,1
	sts _RAW_surround_90_phase_shift5,R24
	.dbline 3853
; 		  }
L1259:
	.dbline 3854
; 	   if (RAW_audio_production_info5 != 0){
	lds R2,_RAW_audio_production_info5
	tst R2
	breq L1275
	.dbline 3854
	.dbline 3856
; 	   	  // audio production information
; 		  RAW_DD_mix_level5 = MIX_LEVEL_MASK & SPI_data_buffer[36];
	lds R24,_SPI_data_buffer+36
	andi R24,62
	sts _RAW_DD_mix_level5,R24
	.dbline 3857
; 	   	  RAW_DD_room_type5 = ROOM_TYPE_MASK & SPI_data_buffer[36];
	lds R24,_SPI_data_buffer+36
	andi R24,192
	sts _RAW_DD_room_type5,R24
	.dbline 3858
; 	   	  }
L1275:
	.dbline 3859
; 	   }
L1237:
	.dbline 3860
; 	if (ProgramNumber == NO6){
	lds R24,_ProgramNumber
	cpi R24,54
	breq X51
	xjmp L1279
X51:
	.dbline 3860
	.dbline 3861
; 	   RAW_DD_dialogue_normalization6 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[23];
	lds R24,_SPI_data_buffer+23
	andi R24,31
	sts _RAW_DD_dialogue_normalization6,R24
	.dbline 3862
; 	   RAW_dolby_bitstream_mode6 = BITSTREAM_MODE_MASK & SPI_data_buffer[22];
	lds R24,_SPI_data_buffer+22
	andi R24,112
	sts _RAW_dolby_bitstream_mode6,R24
	.dbline 3863
; 	   RAW_center_mixlevel6 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[22];
	lds R24,_SPI_data_buffer+22
	andi R24,12
	sts _RAW_center_mixlevel6,R24
	.dbline 3864
; 	   RAW_surround_mixlevel6 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[22];
	lds R24,_SPI_data_buffer+22
	andi R24,3
	sts _RAW_surround_mixlevel6,R24
	.dbline 3865
; 	   RAW_rf_overmodulation6 = RF_OVERMODULATION_MASK & SPI_data_buffer[39];
	lds R24,_SPI_data_buffer+39
	andi R24,128
	sts _RAW_rf_overmodulation6,R24
	.dbline 3866
; 	   RAW_dolby_surround_mode6 = SURROUND_MODE_MASK & SPI_data_buffer[39];
	lds R24,_SPI_data_buffer+39
	andi R24,64
	sts _RAW_dolby_surround_mode6,R24
	.dbline 3868
; 	   
; 	   RAW_begin_gain6_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[102];
	lds R24,_SPI_data_buffer+102
	andi R24,255
	sts _RAW_begin_gain6_1,R24
	.dbline 3869
; 	   RAW_begin_gain6_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[103];
	lds R24,_SPI_data_buffer+103
	andi R24,3
	sts _RAW_begin_gain6_2,R24
	.dbline 3871
; 	   
; 	   RAW_end_gain6_1 = END_GAIN_MASK1 & SPI_data_buffer[120];
	lds R24,_SPI_data_buffer+120
	andi R24,255
	sts _RAW_end_gain6_1,R24
	.dbline 3872
; 	   RAW_end_gain6_2 = END_GAIN_MASK2 & SPI_data_buffer[121];
	lds R24,_SPI_data_buffer+121
	andi R24,3
	sts _RAW_end_gain6_2,R24
	.dbline 3874
; 	   
; 	   RAW_audio_production_info6 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[38];
	lds R24,_SPI_data_buffer+38
	andi R24,1
	sts _RAW_audio_production_info6,R24
	.dbline 3875
; 	   RAW_extra_bitstream_mode1_6 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[54];
	lds R24,_SPI_data_buffer+54
	andi R24,128
	sts _RAW_extra_bitstream_mode1_6,R24
	.dbline 3876
; 	   RAW_extra_bitstream_mode2_6 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[70];
	lds R24,_SPI_data_buffer+70
	andi R24,128
	sts _RAW_extra_bitstream_mode2_6,R24
	.dbline 3878
; 	   
; 	   if (RAW_extra_bitstream_mode1_6 != 0){
	lds R2,_RAW_extra_bitstream_mode1_6
	tst R2
	breq L1294
	.dbline 3878
	.dbline 3880
; 	   	  // bitstream information
; 		  RAW_DD_lt_rt_surround_mix6 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[54];
	lds R24,_SPI_data_buffer+54
	andi R24,56
	sts _RAW_DD_lt_rt_surround_mix6,R24
	.dbline 3881
; 	   	  RAW_DD_lt_rt_center_mix6 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[54];
	lds R24,_SPI_data_buffer+54
	andi R24,7
	sts _RAW_DD_lt_rt_center_mix6,R24
	.dbline 3882
; 	   	  RAW_DD_stereo_downmix6 = STEREO_DOWNMIX_MASK & SPI_data_buffer[55];
	lds R24,_SPI_data_buffer+55
	andi R24,192
	sts _RAW_DD_stereo_downmix6,R24
	.dbline 3883
; 	   	  RAW_DD_lo_ro_center_mix6 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[55];
	lds R24,_SPI_data_buffer+55
	andi R24,7
	sts _RAW_DD_lo_ro_center_mix6,R24
	.dbline 3884
; 	   	  RAW_DD_lo_ro_surround_mix6 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[55];
	lds R24,_SPI_data_buffer+55
	andi R24,56
	sts _RAW_DD_lo_ro_surround_mix6,R24
	.dbline 3885
; 	   	  }
L1294:
	.dbline 3886
; 	   if (RAW_extra_bitstream_mode2_6 != 0){
	lds R2,_RAW_extra_bitstream_mode2_6
	tst R2
	brne X52
	xjmp L1301
X52:
	.dbline 3886
	.dbline 3888
; 	   	  // bitstream #2 information
; 		  RAW_dolby_surround_ex6 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[70];
	lds R24,_SPI_data_buffer+70
	andi R24,96
	sts _RAW_dolby_surround_ex6,R24
	.dbline 3889
; 	   	  RAW_dolby_headphone6 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[70];
	lds R24,_SPI_data_buffer+70
	andi R24,24
	sts _RAW_dolby_headphone6,R24
	.dbline 3890
; 	   	  RAW_ad_converter6 = AD_CONVERTER_MASK & SPI_data_buffer[70];
	lds R24,_SPI_data_buffer+70
	andi R24,4
	sts _RAW_ad_converter6,R24
	.dbline 3891
; 	   	  RAW_dynamic_range_gain_exist6 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[70];
	lds R24,_SPI_data_buffer+70
	andi R24,2
	sts _RAW_dynamic_range_gain_exist6,R24
	.dbline 3892
; 	   	  RAW_compression_gain_exist6 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[70];
	lds R24,_SPI_data_buffer+70
	andi R24,1
	sts _RAW_compression_gain_exist6,R24
	.dbline 3893
; 	   	  RAW_dynamic_range_gain6 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[87];
	lds R24,_SPI_data_buffer+87
	andi R24,255
	sts _RAW_dynamic_range_gain6,R24
	.dbline 3894
; 	   	  RAW_compression_gain6 = COMPRESSION_GAIN_MASK & SPI_data_buffer[86];
	lds R24,_SPI_data_buffer+86
	andi R24,255
	sts _RAW_compression_gain6,R24
	.dbline 3895
; 	   	  RAW_original_bitstream6 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[71];
	lds R24,_SPI_data_buffer+71
	andi R24,64
	sts _RAW_original_bitstream6,R24
	.dbline 3896
; 	   	  RAW_copyright6 = COPYRIGHT_MASK & SPI_data_buffer[71];
	lds R24,_SPI_data_buffer+71
	andi R24,32
	sts _RAW_copyright6,R24
	.dbline 3897
; 	   	  RAW_DC_highpass_filter6 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[71];
	lds R24,_SPI_data_buffer+71
	andi R24,16
	sts _RAW_DC_highpass_filter6,R24
	.dbline 3898
; 	   	  RAW_bandwidth_lowpass_filter6 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[71];
	lds R24,_SPI_data_buffer+71
	andi R24,8
	sts _RAW_bandwidth_lowpass_filter6,R24
	.dbline 3899
; 		  RAW_LFE_lowpass_filter6 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[71];
	lds R24,_SPI_data_buffer+71
	andi R24,4
	sts _RAW_LFE_lowpass_filter6,R24
	.dbline 3900
; 	   	  RAW_surround_3db_attn6 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[71];
	lds R24,_SPI_data_buffer+71
	andi R24,2
	sts _RAW_surround_3db_attn6,R24
	.dbline 3901
; 	   	  RAW_surround_90_phase_shift6 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[71];
	lds R24,_SPI_data_buffer+71
	andi R24,1
	sts _RAW_surround_90_phase_shift6,R24
	.dbline 3902
; 		  }
L1301:
	.dbline 3903
; 	   if (RAW_audio_production_info6 != 0){
	lds R2,_RAW_audio_production_info6
	tst R2
	breq L1317
	.dbline 3903
	.dbline 3905
; 	   	  // audio production information
; 		  RAW_DD_mix_level6 = MIX_LEVEL_MASK & SPI_data_buffer[38];
	lds R24,_SPI_data_buffer+38
	andi R24,62
	sts _RAW_DD_mix_level6,R24
	.dbline 3906
; 	   	  RAW_DD_room_type6 = ROOM_TYPE_MASK & SPI_data_buffer[38];
	lds R24,_SPI_data_buffer+38
	andi R24,192
	sts _RAW_DD_room_type6,R24
	.dbline 3907
; 	   	  }
L1317:
	.dbline 3908
; 	   }
L1279:
	.dbline 3909
; 	if (ProgramNumber == NO7){
	lds R24,_ProgramNumber
	cpi R24,55
	breq X53
	xjmp L1321
X53:
	.dbline 3909
	.dbline 3910
; 	   RAW_DD_dialogue_normalization7 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[25];
	lds R24,_SPI_data_buffer+25
	andi R24,31
	sts _RAW_DD_dialogue_normalization7,R24
	.dbline 3911
; 	   RAW_dolby_bitstream_mode7 = BITSTREAM_MODE_MASK & SPI_data_buffer[24];
	lds R24,_SPI_data_buffer+24
	andi R24,112
	sts _RAW_dolby_bitstream_mode7,R24
	.dbline 3912
; 	   RAW_center_mixlevel7 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[24];
	lds R24,_SPI_data_buffer+24
	andi R24,12
	sts _RAW_center_mixlevel7,R24
	.dbline 3913
; 	   RAW_surround_mixlevel7 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[24];
	lds R24,_SPI_data_buffer+24
	andi R24,3
	sts _RAW_surround_mixlevel7,R24
	.dbline 3914
; 	   RAW_rf_overmodulation7 = RF_OVERMODULATION_MASK & SPI_data_buffer[41];
	lds R24,_SPI_data_buffer+41
	andi R24,128
	sts _RAW_rf_overmodulation7,R24
	.dbline 3915
; 	   RAW_dolby_surround_mode7 = SURROUND_MODE_MASK & SPI_data_buffer[41];
	lds R24,_SPI_data_buffer+41
	andi R24,64
	sts _RAW_dolby_surround_mode7,R24
	.dbline 3917
; 	   
; 	   RAW_begin_gain7_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[104];
	lds R24,_SPI_data_buffer+104
	andi R24,255
	sts _RAW_begin_gain7_1,R24
	.dbline 3918
; 	   RAW_begin_gain7_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[105];
	lds R24,_SPI_data_buffer+105
	andi R24,3
	sts _RAW_begin_gain7_2,R24
	.dbline 3920
; 	   
; 	   RAW_end_gain7_1 = END_GAIN_MASK1 & SPI_data_buffer[122];
	lds R24,_SPI_data_buffer+122
	andi R24,255
	sts _RAW_end_gain7_1,R24
	.dbline 3921
; 	   RAW_end_gain7_2 = END_GAIN_MASK2 & SPI_data_buffer[123];
	lds R24,_SPI_data_buffer+123
	andi R24,3
	sts _RAW_end_gain7_2,R24
	.dbline 3923
; 	   
; 	   RAW_audio_production_info7 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[40];
	lds R24,_SPI_data_buffer+40
	andi R24,1
	sts _RAW_audio_production_info7,R24
	.dbline 3924
; 	   RAW_extra_bitstream_mode1_7 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[56];
	lds R24,_SPI_data_buffer+56
	andi R24,128
	sts _RAW_extra_bitstream_mode1_7,R24
	.dbline 3925
; 	   RAW_extra_bitstream_mode2_7 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[72];
	lds R24,_SPI_data_buffer+72
	andi R24,128
	sts _RAW_extra_bitstream_mode2_7,R24
	.dbline 3927
; 	   
; 	   if (RAW_extra_bitstream_mode1_7 != 0){
	lds R2,_RAW_extra_bitstream_mode1_7
	tst R2
	breq L1336
	.dbline 3927
	.dbline 3929
; 	   	  // bitstream information
; 		  RAW_DD_lt_rt_surround_mix7 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[56];
	lds R24,_SPI_data_buffer+56
	andi R24,56
	sts _RAW_DD_lt_rt_surround_mix7,R24
	.dbline 3930
; 	   	  RAW_DD_lt_rt_center_mix7 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[56];
	lds R24,_SPI_data_buffer+56
	andi R24,7
	sts _RAW_DD_lt_rt_center_mix7,R24
	.dbline 3931
; 	   	  RAW_DD_stereo_downmix7 = STEREO_DOWNMIX_MASK & SPI_data_buffer[57];
	lds R24,_SPI_data_buffer+57
	andi R24,192
	sts _RAW_DD_stereo_downmix7,R24
	.dbline 3932
; 	   	  RAW_DD_lo_ro_center_mix7 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[57];
	lds R24,_SPI_data_buffer+57
	andi R24,7
	sts _RAW_DD_lo_ro_center_mix7,R24
	.dbline 3933
; 	   	  RAW_DD_lo_ro_surround_mix7 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[57];
	lds R24,_SPI_data_buffer+57
	andi R24,56
	sts _RAW_DD_lo_ro_surround_mix7,R24
	.dbline 3934
; 	   	  }
L1336:
	.dbline 3935
; 	  if (RAW_extra_bitstream_mode2_7 != 0){
	lds R2,_RAW_extra_bitstream_mode2_7
	tst R2
	brne X54
	xjmp L1343
X54:
	.dbline 3935
	.dbline 3937
; 	   	  // bitstream #2 information
; 		  RAW_dolby_surround_ex7 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[72];
	lds R24,_SPI_data_buffer+72
	andi R24,96
	sts _RAW_dolby_surround_ex7,R24
	.dbline 3938
; 	   	  RAW_dolby_headphone7 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[72];
	lds R24,_SPI_data_buffer+72
	andi R24,24
	sts _RAW_dolby_headphone7,R24
	.dbline 3939
; 	   	  RAW_ad_converter7 = AD_CONVERTER_MASK & SPI_data_buffer[72];
	lds R24,_SPI_data_buffer+72
	andi R24,4
	sts _RAW_ad_converter7,R24
	.dbline 3940
; 	   	  RAW_dynamic_range_gain_exist7 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[72];
	lds R24,_SPI_data_buffer+72
	andi R24,2
	sts _RAW_dynamic_range_gain_exist7,R24
	.dbline 3941
; 	   	  RAW_compression_gain_exist7 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[72];
	lds R24,_SPI_data_buffer+72
	andi R24,1
	sts _RAW_compression_gain_exist7,R24
	.dbline 3942
; 	   	  RAW_dynamic_range_gain7 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[89];
	lds R24,_SPI_data_buffer+89
	andi R24,255
	sts _RAW_dynamic_range_gain7,R24
	.dbline 3943
; 	   	  RAW_compression_gain7 = COMPRESSION_GAIN_MASK & SPI_data_buffer[88];
	lds R24,_SPI_data_buffer+88
	andi R24,255
	sts _RAW_compression_gain7,R24
	.dbline 3944
; 	   	  RAW_original_bitstream7 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[73];
	lds R24,_SPI_data_buffer+73
	andi R24,64
	sts _RAW_original_bitstream7,R24
	.dbline 3945
; 	   	  RAW_copyright7 = COPYRIGHT_MASK & SPI_data_buffer[73];
	lds R24,_SPI_data_buffer+73
	andi R24,32
	sts _RAW_copyright7,R24
	.dbline 3946
; 	   	  RAW_DC_highpass_filter7 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[73];
	lds R24,_SPI_data_buffer+73
	andi R24,16
	sts _RAW_DC_highpass_filter7,R24
	.dbline 3947
; 	   	  RAW_bandwidth_lowpass_filter7 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[73];
	lds R24,_SPI_data_buffer+73
	andi R24,8
	sts _RAW_bandwidth_lowpass_filter7,R24
	.dbline 3948
; 		  RAW_LFE_lowpass_filter7 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[73];
	lds R24,_SPI_data_buffer+73
	andi R24,4
	sts _RAW_LFE_lowpass_filter7,R24
	.dbline 3949
; 	   	  RAW_surround_3db_attn7 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[73];
	lds R24,_SPI_data_buffer+73
	andi R24,2
	sts _RAW_surround_3db_attn7,R24
	.dbline 3950
; 	   	  RAW_surround_90_phase_shift7 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[73];
	lds R24,_SPI_data_buffer+73
	andi R24,1
	sts _RAW_surround_90_phase_shift7,R24
	.dbline 3951
; 		  }
L1343:
	.dbline 3952
; 	    if (RAW_audio_production_info7 != 0){
	lds R2,_RAW_audio_production_info7
	tst R2
	breq L1359
	.dbline 3952
	.dbline 3954
; 	   	  // audio production information
; 		  RAW_DD_mix_level7 = MIX_LEVEL_MASK & SPI_data_buffer[40];
	lds R24,_SPI_data_buffer+40
	andi R24,62
	sts _RAW_DD_mix_level7,R24
	.dbline 3955
; 	   	  RAW_DD_room_type7 = ROOM_TYPE_MASK & SPI_data_buffer[40];
	lds R24,_SPI_data_buffer+40
	andi R24,192
	sts _RAW_DD_room_type7,R24
	.dbline 3956
; 	   	  }
L1359:
	.dbline 3957
; 	   }
L1321:
	.dbline 3958
; 	if (ProgramNumber == NO8){
	lds R24,_ProgramNumber
	cpi R24,56
	breq X55
	xjmp L1363
X55:
	.dbline 3958
	.dbline 3959
; 	   RAW_DD_dialogue_normalization8 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[27];
	lds R24,_SPI_data_buffer+27
	andi R24,31
	sts _RAW_DD_dialogue_normalization8,R24
	.dbline 3960
; 	   RAW_dolby_bitstream_mode8 = BITSTREAM_MODE_MASK & SPI_data_buffer[26];
	lds R24,_SPI_data_buffer+26
	andi R24,112
	sts _RAW_dolby_bitstream_mode8,R24
	.dbline 3961
; 	   RAW_center_mixlevel8 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[26];
	lds R24,_SPI_data_buffer+26
	andi R24,12
	sts _RAW_center_mixlevel8,R24
	.dbline 3962
; 	   RAW_surround_mixlevel8 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[26];
	lds R24,_SPI_data_buffer+26
	andi R24,3
	sts _RAW_surround_mixlevel8,R24
	.dbline 3963
; 	   RAW_rf_overmodulation8 = RF_OVERMODULATION_MASK & SPI_data_buffer[43];
	lds R24,_SPI_data_buffer+43
	andi R24,128
	sts _RAW_rf_overmodulation8,R24
	.dbline 3964
; 	   RAW_dolby_surround_mode8 = SURROUND_MODE_MASK & SPI_data_buffer[43];
	lds R24,_SPI_data_buffer+43
	andi R24,64
	sts _RAW_dolby_surround_mode8,R24
	.dbline 3966
; 	   
; 	   RAW_begin_gain8_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[106];
	lds R24,_SPI_data_buffer+106
	andi R24,255
	sts _RAW_begin_gain8_1,R24
	.dbline 3967
; 	   RAW_begin_gain8_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[107];
	lds R24,_SPI_data_buffer+107
	andi R24,3
	sts _RAW_begin_gain8_2,R24
	.dbline 3969
; 	   
; 	   RAW_end_gain8_1 = END_GAIN_MASK1 & SPI_data_buffer[124];
	lds R24,_SPI_data_buffer+124
	andi R24,255
	sts _RAW_end_gain8_1,R24
	.dbline 3970
; 	   RAW_end_gain8_2 = END_GAIN_MASK2 & SPI_data_buffer[125];
	lds R24,_SPI_data_buffer+125
	andi R24,3
	sts _RAW_end_gain8_2,R24
	.dbline 3972
; 	   
; 	   RAW_audio_production_info8 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[42];
	lds R24,_SPI_data_buffer+42
	andi R24,1
	sts _RAW_audio_production_info8,R24
	.dbline 3973
; 	   RAW_extra_bitstream_mode1_8 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[58];
	lds R24,_SPI_data_buffer+58
	andi R24,128
	sts _RAW_extra_bitstream_mode1_8,R24
	.dbline 3974
; 	   RAW_extra_bitstream_mode2_8 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[74];
	lds R24,_SPI_data_buffer+74
	andi R24,128
	sts _RAW_extra_bitstream_mode2_8,R24
	.dbline 3976
; 	   
; 	   if (RAW_extra_bitstream_mode1_8 != 0){
	lds R2,_RAW_extra_bitstream_mode1_8
	tst R2
	breq L1378
	.dbline 3976
	.dbline 3978
; 	   	  // bitstream information
; 		  RAW_DD_lt_rt_surround_mix8 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[58];
	lds R24,_SPI_data_buffer+58
	andi R24,56
	sts _RAW_DD_lt_rt_surround_mix8,R24
	.dbline 3979
; 	   	  RAW_DD_lt_rt_center_mix8 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[58];
	lds R24,_SPI_data_buffer+58
	andi R24,7
	sts _RAW_DD_lt_rt_center_mix8,R24
	.dbline 3980
; 	   	  RAW_DD_stereo_downmix8 = STEREO_DOWNMIX_MASK & SPI_data_buffer[59];
	lds R24,_SPI_data_buffer+59
	andi R24,192
	sts _RAW_DD_stereo_downmix8,R24
	.dbline 3981
; 	   	  RAW_DD_lo_ro_center_mix8 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[59];
	lds R24,_SPI_data_buffer+59
	andi R24,7
	sts _RAW_DD_lo_ro_center_mix8,R24
	.dbline 3982
; 	   	  RAW_DD_lo_ro_surround_mix8 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[59];
	lds R24,_SPI_data_buffer+59
	andi R24,56
	sts _RAW_DD_lo_ro_surround_mix8,R24
	.dbline 3983
; 	   	  }
L1378:
	.dbline 3984
; 	   if (RAW_extra_bitstream_mode2_8 != 0){
	lds R2,_RAW_extra_bitstream_mode2_8
	tst R2
	brne X56
	xjmp L1385
X56:
	.dbline 3984
	.dbline 3986
; 	   	  // bitstream #2 information
; 		  RAW_dolby_surround_ex8 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[74];
	lds R24,_SPI_data_buffer+74
	andi R24,96
	sts _RAW_dolby_surround_ex8,R24
	.dbline 3987
; 	   	  RAW_dolby_headphone8 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[74];
	lds R24,_SPI_data_buffer+74
	andi R24,24
	sts _RAW_dolby_headphone8,R24
	.dbline 3988
; 	   	  RAW_ad_converter8 = AD_CONVERTER_MASK & SPI_data_buffer[74];
	lds R24,_SPI_data_buffer+74
	andi R24,4
	sts _RAW_ad_converter8,R24
	.dbline 3989
; 	   	  RAW_dynamic_range_gain_exist8 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[74];
	lds R24,_SPI_data_buffer+74
	andi R24,2
	sts _RAW_dynamic_range_gain_exist8,R24
	.dbline 3990
; 	   	  RAW_compression_gain_exist8 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[74];
	lds R24,_SPI_data_buffer+74
	andi R24,1
	sts _RAW_compression_gain_exist8,R24
	.dbline 3991
; 	   	  RAW_dynamic_range_gain8 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[91];
	lds R24,_SPI_data_buffer+91
	andi R24,255
	sts _RAW_dynamic_range_gain8,R24
	.dbline 3992
; 	   	  RAW_compression_gain8 = COMPRESSION_GAIN_MASK & SPI_data_buffer[90];
	lds R24,_SPI_data_buffer+90
	andi R24,255
	sts _RAW_compression_gain8,R24
	.dbline 3993
; 	   	  RAW_original_bitstream8 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[75];
	lds R24,_SPI_data_buffer+75
	andi R24,64
	sts _RAW_original_bitstream8,R24
	.dbline 3994
; 	   	  RAW_copyright8 = COPYRIGHT_MASK & SPI_data_buffer[75];
	lds R24,_SPI_data_buffer+75
	andi R24,32
	sts _RAW_copyright8,R24
	.dbline 3995
; 	   	  RAW_DC_highpass_filter8 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[75];
	lds R24,_SPI_data_buffer+75
	andi R24,16
	sts _RAW_DC_highpass_filter8,R24
	.dbline 3996
; 	   	  RAW_bandwidth_lowpass_filter8 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[75];
	lds R24,_SPI_data_buffer+75
	andi R24,8
	sts _RAW_bandwidth_lowpass_filter8,R24
	.dbline 3997
; 		  RAW_LFE_lowpass_filter8 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[75];
	lds R24,_SPI_data_buffer+75
	andi R24,4
	sts _RAW_LFE_lowpass_filter8,R24
	.dbline 3998
; 	   	  RAW_surround_3db_attn8 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[75];
	lds R24,_SPI_data_buffer+75
	andi R24,2
	sts _RAW_surround_3db_attn8,R24
	.dbline 3999
; 	   	  RAW_surround_90_phase_shift8 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[75];
	lds R24,_SPI_data_buffer+75
	andi R24,1
	sts _RAW_surround_90_phase_shift8,R24
	.dbline 4000
; 		  }
L1385:
	.dbline 4001
; 	    if (RAW_audio_production_info8 != 0){
	lds R2,_RAW_audio_production_info8
	tst R2
	breq L1401
	.dbline 4001
	.dbline 4003
; 	   	  // audio production information
; 		  RAW_DD_mix_level8 = MIX_LEVEL_MASK & SPI_data_buffer[42];
	lds R24,_SPI_data_buffer+42
	andi R24,62
	sts _RAW_DD_mix_level8,R24
	.dbline 4004
; 	   	  RAW_DD_room_type8 = ROOM_TYPE_MASK & SPI_data_buffer[42];
	lds R24,_SPI_data_buffer+42
	andi R24,192
	sts _RAW_DD_room_type8,R24
	.dbline 4005
; 	   	  }
L1401:
	.dbline 4006
; 	   }
L1363:
	.dbline 4008
	lds R24,_SPI_data_buffer+4
	andi R24,127
	sts _RAW_DD_description1,R24
	.dbline 4009
	lds R24,_SPI_data_buffer+5
	andi R24,127
	sts _RAW_DD_description2,R24
	.dbline 4010
	lds R24,_SPI_data_buffer+6
	andi R24,127
	sts _RAW_DD_description3,R24
	.dbline 4011
	lds R24,_SPI_data_buffer+7
	andi R24,127
	sts _RAW_DD_description4,R24
	.dbline 4012
	lds R24,_SPI_data_buffer+8
	andi R24,127
	sts _RAW_DD_description5,R24
	.dbline 4013
	lds R24,_SPI_data_buffer+9
	andi R24,127
	sts _RAW_DD_description6,R24
	.dbline 4014
	lds R24,_SPI_data_buffer+10
	andi R24,127
	sts _RAW_DD_description7,R24
	.dbline 4015
	lds R24,_SPI_data_buffer+11
	andi R24,127
	sts _RAW_DD_description8,R24
	.dbline 4018
	clr R2
	sts _buffer_full,R2
	.dbline 4019
	lds R24,_buffer_count
	subi R24,255    ; addi 1
	sts _buffer_count,R24
	.dbline 4021
	xcall _SPI_enable
	.dbline 4022
L1062:
	.dbline -2
L1061:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Metadata_translation _Metadata_translation fV
	.even
_Metadata_translation::
	.dbline -1
	.dbline 4026
; 	   
; 	RAW_DD_description1 = DESCRIPTION_MASK & SPI_data_buffer[4];
; 	RAW_DD_description2 = DESCRIPTION_MASK & SPI_data_buffer[5];
; 	RAW_DD_description3 = DESCRIPTION_MASK & SPI_data_buffer[6];
; 	RAW_DD_description4 = DESCRIPTION_MASK & SPI_data_buffer[7];
; 	RAW_DD_description5 = DESCRIPTION_MASK & SPI_data_buffer[8];
; 	RAW_DD_description6 = DESCRIPTION_MASK & SPI_data_buffer[9];
; 	RAW_DD_description7 = DESCRIPTION_MASK & SPI_data_buffer[10];
; 	RAW_DD_description8 = DESCRIPTION_MASK & SPI_data_buffer[11];
; 
; 	
;  	buffer_full = NO;
; 	buffer_count++;
; 	
; 	SPI_enable();
; 	}
; }
; /****************************************************************/
; void Metadata_translation(void)
; {
	.dbline 4027
;  Dolby_Bitstream_Format_Conversion();
	xcall _Dolby_Bitstream_Format_Conversion
	.dbline 4028
;  Dolby_Program_Configuration_Conversion();
	xcall _Dolby_Program_Configuration_Conversion
	.dbline 4029
;  Dolby_Digital_Program_Configuration_Conversion();
	xcall _Dolby_Digital_Program_Configuration_Conversion
	.dbline 4030
;  Dolby_Digital_Data_Rate_Conversion();
	xcall _Dolby_Digital_Data_Rate_Conversion
	.dbline 4031
;  Dolby_Frame_Rate_Conversion();
	xcall _Dolby_Frame_Rate_Conversion
	.dbline 4032
;  dolby_samplerate = Dolby_SampleRate_Conversion(RAW_dolby_samplerate);
	lds R16,_RAW_dolby_samplerate
	xcall _Dolby_SampleRate_Conversion
	sts _dolby_samplerate,R16
	.dbline 4033
;  bit_depth = RAW_bitstream_format;
	lds R2,_RAW_bitstream_format
	sts _bit_depth,R2
	.dbline 4035
;  
;  if (ProgramNumber == NO1){
	lds R24,_ProgramNumber
	cpi R24,49
	breq X57
	xjmp L1414
X57:
	.dbline 4035
	.dbline 4036
;  	Dolby_Dialogue_Normalization_Conversion1();
	xcall _Dolby_Dialogue_Normalization_Conversion1
	.dbline 4037
;  	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel1);
	lds R16,_RAW_center_mixlevel1
	xcall _Center_Mixlevel_Conversion
	sts _center_mixlevel,R16
	.dbline 4038
; 	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel1);
	lds R16,_RAW_surround_mixlevel1
	xcall _Surround_Mixlevel_Conversion
	sts _surround_mixlevel,R16
	.dbline 4039
; 	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode1);
	lds R16,_RAW_dolby_bitstream_mode1
	xcall _Dolby_Bitstream_Conversion
	sts _dolby_bitstream_mode,R16
	.dbline 4040
; 	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode1);
	lds R16,_RAW_dolby_surround_mode1
	xcall _Dolby_Surround_Conversion
	sts _dolby_surround_mode,R16
	.dbline 4041
; 	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation1);
	lds R16,_RAW_rf_overmodulation1
	xcall _RF_Overmodulation_Conversion
	sts _rf_overmodulation,R16
	.dbline 4042
; 	begin_gain = Begin_Gain_Conversion(RAW_begin_gain1_1, RAW_begin_gain1_2);
	lds R18,_RAW_begin_gain1_2
	lds R16,_RAW_begin_gain1_1
	xcall _Begin_Gain_Conversion
	sts _begin_gain+1,R17
	sts _begin_gain,R16
	.dbline 4043
; 	end_gain = End_Gain_Conversion(RAW_end_gain1_1, RAW_end_gain1_2);
	lds R18,_RAW_end_gain1_2
	lds R16,_RAW_end_gain1_1
	xcall _End_Gain_Conversion
	sts _end_gain+1,R17
	sts _end_gain,R16
	.dbline 4045
; 	
; 	if (RAW_extra_bitstream_mode1_1 != 0){
	lds R2,_RAW_extra_bitstream_mode1_1
	tst R2
	breq L1416
	.dbline 4045
	.dbline 4046
; 	   RAW_DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix1);
	lds R16,_RAW_DD_lt_rt_surround_mix1
	xcall _Dolby_Lt_Rt_Surround_Conversion
	sts _RAW_DD_lt_rt_surround_mix,R16
	.dbline 4047
; 	   RAW_DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix1);
	lds R16,_RAW_DD_lt_rt_center_mix1
	xcall _Dolby_Lt_Rt_Center_Conversion
	sts _RAW_DD_lt_rt_center_mix,R16
	.dbline 4048
; 	   RAW_DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix1);
	lds R16,_RAW_DD_stereo_downmix1
	xcall _Dolby_Stereo_Downmix_Conversion
	sts _RAW_DD_stereo_downmix,R16
	.dbline 4049
; 	   RAW_DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix1);
	lds R16,_RAW_DD_lo_ro_center_mix1
	xcall _Dolby_Lo_Ro_Center_Conversion
	sts _RAW_DD_lo_ro_center_mix,R16
	.dbline 4050
; 	   RAW_DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix1);
	lds R16,_RAW_DD_lo_ro_surround_mix1
	xcall _Dolby_Lo_Ro_Surround_Conversion
	sts _RAW_DD_lo_ro_surround_mix,R16
	.dbline 4051
; 	   }
	xjmp L1417
L1416:
	.dbline 4052
; 	else{
	.dbline 4053
; 	   RAW_DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _RAW_DD_lt_rt_surround_mix,R24
	.dbline 4054
; 	   RAW_DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _RAW_DD_lt_rt_center_mix,R24
	.dbline 4055
; 	   RAW_DD_stereo_downmix = NOT_AVAILABLE;
	sts _RAW_DD_stereo_downmix,R24
	.dbline 4056
; 	   RAW_DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _RAW_DD_lo_ro_center_mix,R24
	.dbline 4057
; 	   RAW_DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _RAW_DD_lo_ro_surround_mix,R24
	.dbline 4058
; 	   }
L1417:
	.dbline 4060
; 	   
; 	if (RAW_extra_bitstream_mode2_1 != 0){
	lds R2,_RAW_extra_bitstream_mode2_1
	tst R2
	brne X58
	xjmp L1418
X58:
	.dbline 4060
	.dbline 4061
; 	   RAW_dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex1);
	lds R16,_RAW_dolby_surround_ex1
	xcall _Dolby_Surround_Ex_Conversion
	sts _RAW_dolby_surround_ex,R16
	.dbline 4062
; 	   RAW_dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone1);
	lds R16,_RAW_dolby_headphone1
	xcall _Dolby_Headphone_Conversion
	sts _RAW_dolby_headphone,R16
	.dbline 4063
; 	   RAW_ad_converter = AD_Converter_Conversion(RAW_ad_converter1);
	lds R16,_RAW_ad_converter1
	xcall _AD_Converter_Conversion
	sts _RAW_ad_converter,R16
	.dbline 4064
; 	   RAW_original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream1);
	lds R16,_RAW_original_bitstream1
	xcall _Original_Bitstream_Conversion
	sts _RAW_original_bitstream,R16
	.dbline 4065
; 	   RAW_copyright = Copyright_Conversion(RAW_copyright1);
	lds R16,_RAW_copyright1
	xcall _Copyright_Conversion
	sts _RAW_copyright,R16
	.dbline 4066
; 	   RAW_DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter1);
	lds R16,_RAW_DC_highpass_filter1
	xcall _DC_Highpass_Filter_Conversion
	sts _RAW_DC_highpass_filter,R16
	.dbline 4067
; 	   RAW_bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter1);
	lds R16,_RAW_bandwidth_lowpass_filter1
	xcall _Bandwidth_Lowpass_Filter_Conversion
	sts _RAW_bandwidth_lowpass_filter,R16
	.dbline 4068
; 	   RAW_LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter1);
	lds R16,_RAW_LFE_lowpass_filter1
	xcall _LFE_Lowpass_Filter_Conversion
	sts _RAW_LFE_lowpass_filter,R16
	.dbline 4069
; 	   RAW_surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn1);
	lds R16,_RAW_surround_3db_attn1
	xcall _Surround_3db_Attn_Conversion
	sts _RAW_surround_3db_attn,R16
	.dbline 4070
; 	   RAW_surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift1);
	lds R16,_RAW_surround_90_phase_shift1
	xcall _Surround_Phase_Shift_Conversion
	sts _RAW_surround_90_phase_shift,R16
	.dbline 4071
; 	   if (RAW_dynamic_range_gain_exist1 != 0)
	lds R2,_RAW_dynamic_range_gain_exist1
	tst R2
	breq L1420
	.dbline 4072
; 	   	  RAW_dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain1);
	lds R16,_RAW_dynamic_range_gain1
	xcall _Dynamic_Range_Gain_Conversion
	sts _RAW_dynamic_range_gain,R16
	xjmp L1421
L1420:
	.dbline 4074
; 	   else
; 	   	  RAW_dynamic_range_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _RAW_dynamic_range_gain,R24
L1421:
	.dbline 4076
; 	   
; 	   if (RAW_compression_gain_exist1 != 0)
	lds R2,_RAW_compression_gain_exist1
	tst R2
	breq L1422
	.dbline 4077
; 	   	  RAW_compression_gain = Compression_Gain_Conversion(RAW_compression_gain1);
	lds R16,_RAW_compression_gain1
	xcall _Compression_Gain_Conversion
	sts _RAW_compression_gain,R16
	xjmp L1419
L1422:
	.dbline 4079
; 	   else
; 	   	  RAW_compression_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _RAW_compression_gain,R24
	.dbline 4080
; 	   }
	xjmp L1419
L1418:
	.dbline 4081
; 	else{
	.dbline 4082
; 	   RAW_dolby_surround_ex = NOT_AVAILABLE;
	ldi R24,255
	sts _RAW_dolby_surround_ex,R24
	.dbline 4083
; 	   RAW_dolby_headphone = NOT_AVAILABLE;
	sts _RAW_dolby_headphone,R24
	.dbline 4084
; 	   RAW_ad_converter = NOT_AVAILABLE;
	sts _RAW_ad_converter,R24
	.dbline 4085
; 	   RAW_original_bitstream = NOT_AVAILABLE;
	sts _RAW_original_bitstream,R24
	.dbline 4086
; 	   RAW_copyright = NOT_AVAILABLE;
	sts _RAW_copyright,R24
	.dbline 4087
; 	   RAW_DC_highpass_filter = NOT_AVAILABLE;
	sts _RAW_DC_highpass_filter,R24
	.dbline 4088
; 	   RAW_bandwidth_lowpass_filter = NOT_AVAILABLE;
	sts _RAW_bandwidth_lowpass_filter,R24
	.dbline 4089
; 	   RAW_LFE_lowpass_filter = NOT_AVAILABLE;
	sts _RAW_LFE_lowpass_filter,R24
	.dbline 4090
; 	   RAW_surround_3db_attn = NOT_AVAILABLE;
	sts _RAW_surround_3db_attn,R24
	.dbline 4091
; 	   RAW_surround_90_phase_shift = NOT_AVAILABLE;
	sts _RAW_surround_90_phase_shift,R24
	.dbline 4092
; 	   RAW_dynamic_range_gain = NOT_AVAILABLE;
	sts _RAW_dynamic_range_gain,R24
	.dbline 4093
; 	   RAW_compression_gain = NOT_AVAILABLE;
	sts _RAW_compression_gain,R24
	.dbline 4094
; 	   }
L1419:
	.dbline 4096
; 	   
; 	if (RAW_audio_production_info1 != 0){
	lds R2,_RAW_audio_production_info1
	tst R2
	breq L1424
	.dbline 4096
	.dbline 4097
; 	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level1);
	lds R16,_RAW_DD_mix_level1
	xcall _Dolby_MixLevel_Conversion
	sts _mixlevel,R16
	.dbline 4098
; 	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type1);
	lds R16,_RAW_DD_room_type1
	xcall _Dolby_RoomType_Conversion
	sts _room_type,R16
	.dbline 4099
; 	   }
	xjmp L1425
L1424:
	.dbline 4100
; 	else{
	.dbline 4101
; 	   mixlevel = NOT_AVAILABLE;
	ldi R24,255
	sts _mixlevel,R24
	.dbline 4102
; 	   room_type = NOT_AVAILABLE;
	sts _room_type,R24
	.dbline 4103
; 	   }	
L1425:
	.dbline 4104
; 	}
L1414:
	.dbline 4105
;  if (ProgramNumber == NO2){
	lds R24,_ProgramNumber
	cpi R24,50
	breq X59
	xjmp L1426
X59:
	.dbline 4105
	.dbline 4106
;  	Dolby_Dialogue_Normalization_Conversion2();
	xcall _Dolby_Dialogue_Normalization_Conversion2
	.dbline 4107
; 	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel2);
	lds R16,_RAW_center_mixlevel2
	xcall _Center_Mixlevel_Conversion
	sts _center_mixlevel,R16
	.dbline 4108
; 	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel2);
	lds R16,_RAW_surround_mixlevel2
	xcall _Surround_Mixlevel_Conversion
	sts _surround_mixlevel,R16
	.dbline 4109
; 	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode2);
	lds R16,_RAW_dolby_bitstream_mode2
	xcall _Dolby_Bitstream_Conversion
	sts _dolby_bitstream_mode,R16
	.dbline 4110
; 	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode2);
	lds R16,_RAW_dolby_surround_mode2
	xcall _Dolby_Surround_Conversion
	sts _dolby_surround_mode,R16
	.dbline 4111
; 	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation2);
	lds R16,_RAW_rf_overmodulation2
	xcall _RF_Overmodulation_Conversion
	sts _rf_overmodulation,R16
	.dbline 4112
; 	begin_gain = Begin_Gain_Conversion(RAW_begin_gain2_1, RAW_begin_gain2_2);
	lds R18,_RAW_begin_gain2_2
	lds R16,_RAW_begin_gain2_1
	xcall _Begin_Gain_Conversion
	sts _begin_gain+1,R17
	sts _begin_gain,R16
	.dbline 4113
; 	end_gain = End_Gain_Conversion(RAW_end_gain2_1, RAW_end_gain2_2);
	lds R18,_RAW_end_gain2_2
	lds R16,_RAW_end_gain2_1
	xcall _End_Gain_Conversion
	sts _end_gain+1,R17
	sts _end_gain,R16
	.dbline 4115
; 	
; 	if (RAW_extra_bitstream_mode1_2 != 0){
	lds R2,_RAW_extra_bitstream_mode1_2
	tst R2
	breq L1428
	.dbline 4115
	.dbline 4116
; 	   RAW_DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix2);
	lds R16,_RAW_DD_lt_rt_surround_mix2
	xcall _Dolby_Lt_Rt_Surround_Conversion
	sts _RAW_DD_lt_rt_surround_mix,R16
	.dbline 4117
; 	   RAW_DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix2);
	lds R16,_RAW_DD_lt_rt_center_mix2
	xcall _Dolby_Lt_Rt_Center_Conversion
	sts _RAW_DD_lt_rt_center_mix,R16
	.dbline 4118
; 	   RAW_DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix2);
	lds R16,_RAW_DD_stereo_downmix2
	xcall _Dolby_Stereo_Downmix_Conversion
	sts _RAW_DD_stereo_downmix,R16
	.dbline 4119
; 	   RAW_DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix2);
	lds R16,_RAW_DD_lo_ro_center_mix2
	xcall _Dolby_Lo_Ro_Center_Conversion
	sts _RAW_DD_lo_ro_center_mix,R16
	.dbline 4120
; 	   RAW_DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix2);
	lds R16,_RAW_DD_lo_ro_surround_mix2
	xcall _Dolby_Lo_Ro_Surround_Conversion
	sts _RAW_DD_lo_ro_surround_mix,R16
	.dbline 4121
; 	   }
	xjmp L1429
L1428:
	.dbline 4122
; 	else{
	.dbline 4123
; 	   RAW_DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _RAW_DD_lt_rt_surround_mix,R24
	.dbline 4124
; 	   RAW_DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _RAW_DD_lt_rt_center_mix,R24
	.dbline 4125
; 	   RAW_DD_stereo_downmix = NOT_AVAILABLE;
	sts _RAW_DD_stereo_downmix,R24
	.dbline 4126
; 	   RAW_DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _RAW_DD_lo_ro_center_mix,R24
	.dbline 4127
; 	   RAW_DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _RAW_DD_lo_ro_surround_mix,R24
	.dbline 4128
; 	   }
L1429:
	.dbline 4130
; 	   
; 	if (RAW_extra_bitstream_mode2_2 != 0){
	lds R2,_RAW_extra_bitstream_mode2_2
	tst R2
	brne X60
	xjmp L1430
X60:
	.dbline 4130
	.dbline 4131
; 	   RAW_dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex2);
	lds R16,_RAW_dolby_surround_ex2
	xcall _Dolby_Surround_Ex_Conversion
	sts _RAW_dolby_surround_ex,R16
	.dbline 4132
; 	   RAW_dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone2);
	lds R16,_RAW_dolby_headphone2
	xcall _Dolby_Headphone_Conversion
	sts _RAW_dolby_headphone,R16
	.dbline 4133
; 	   RAW_ad_converter = AD_Converter_Conversion(RAW_ad_converter2);
	lds R16,_RAW_ad_converter2
	xcall _AD_Converter_Conversion
	sts _RAW_ad_converter,R16
	.dbline 4134
; 	   RAW_original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream2);
	lds R16,_RAW_original_bitstream2
	xcall _Original_Bitstream_Conversion
	sts _RAW_original_bitstream,R16
	.dbline 4135
; 	   RAW_copyright = Copyright_Conversion(RAW_copyright2);
	lds R16,_RAW_copyright2
	xcall _Copyright_Conversion
	sts _RAW_copyright,R16
	.dbline 4136
; 	   RAW_DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter2);
	lds R16,_RAW_DC_highpass_filter2
	xcall _DC_Highpass_Filter_Conversion
	sts _RAW_DC_highpass_filter,R16
	.dbline 4137
; 	   RAW_bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter2);
	lds R16,_RAW_bandwidth_lowpass_filter2
	xcall _Bandwidth_Lowpass_Filter_Conversion
	sts _RAW_bandwidth_lowpass_filter,R16
	.dbline 4138
; 	   RAW_LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter2);
	lds R16,_RAW_LFE_lowpass_filter2
	xcall _LFE_Lowpass_Filter_Conversion
	sts _RAW_LFE_lowpass_filter,R16
	.dbline 4139
; 	   RAW_surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn2);
	lds R16,_RAW_surround_3db_attn2
	xcall _Surround_3db_Attn_Conversion
	sts _RAW_surround_3db_attn,R16
	.dbline 4140
; 	   RAW_surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift2);
	lds R16,_RAW_surround_90_phase_shift2
	xcall _Surround_Phase_Shift_Conversion
	sts _RAW_surround_90_phase_shift,R16
	.dbline 4141
; 	   if (RAW_dynamic_range_gain_exist2 != 0)
	lds R2,_RAW_dynamic_range_gain_exist2
	tst R2
	breq L1432
	.dbline 4142
; 	   	  RAW_dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain2);
	lds R16,_RAW_dynamic_range_gain2
	xcall _Dynamic_Range_Gain_Conversion
	sts _RAW_dynamic_range_gain,R16
	xjmp L1433
L1432:
	.dbline 4144
; 	   else
; 	   	  RAW_dynamic_range_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _RAW_dynamic_range_gain,R24
L1433:
	.dbline 4146
; 		  
; 	   if (RAW_compression_gain_exist2 != 0)
	lds R2,_RAW_compression_gain_exist2
	tst R2
	breq L1434
	.dbline 4147
; 	   	  RAW_compression_gain = Compression_Gain_Conversion(RAW_compression_gain2);
	lds R16,_RAW_compression_gain2
	xcall _Compression_Gain_Conversion
	sts _RAW_compression_gain,R16
	xjmp L1431
L1434:
	.dbline 4149
; 	   else
; 	   	  RAW_compression_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _RAW_compression_gain,R24
	.dbline 4150
; 	   }
	xjmp L1431
L1430:
	.dbline 4151
; 	else{
	.dbline 4152
; 	   RAW_dolby_surround_ex = NOT_AVAILABLE;
	ldi R24,255
	sts _RAW_dolby_surround_ex,R24
	.dbline 4153
; 	   RAW_dolby_headphone = NOT_AVAILABLE;
	sts _RAW_dolby_headphone,R24
	.dbline 4154
; 	   RAW_ad_converter = NOT_AVAILABLE;
	sts _RAW_ad_converter,R24
	.dbline 4155
; 	   RAW_original_bitstream = NOT_AVAILABLE;
	sts _RAW_original_bitstream,R24
	.dbline 4156
; 	   RAW_copyright = NOT_AVAILABLE;
	sts _RAW_copyright,R24
	.dbline 4157
; 	   RAW_DC_highpass_filter = NOT_AVAILABLE;
	sts _RAW_DC_highpass_filter,R24
	.dbline 4158
; 	   RAW_bandwidth_lowpass_filter = NOT_AVAILABLE;
	sts _RAW_bandwidth_lowpass_filter,R24
	.dbline 4159
; 	   RAW_LFE_lowpass_filter = NOT_AVAILABLE;
	sts _RAW_LFE_lowpass_filter,R24
	.dbline 4160
; 	   RAW_surround_3db_attn = NOT_AVAILABLE;
	sts _RAW_surround_3db_attn,R24
	.dbline 4161
; 	   RAW_surround_90_phase_shift = NOT_AVAILABLE;
	sts _RAW_surround_90_phase_shift,R24
	.dbline 4162
; 	   RAW_dynamic_range_gain = NOT_AVAILABLE;
	sts _RAW_dynamic_range_gain,R24
	.dbline 4163
; 	   RAW_compression_gain = NOT_AVAILABLE;
	sts _RAW_compression_gain,R24
	.dbline 4164
; 	   }
L1431:
	.dbline 4166
; 	   
; 	if (RAW_audio_production_info2 != 0){
	lds R2,_RAW_audio_production_info2
	tst R2
	breq L1436
	.dbline 4166
	.dbline 4167
; 	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level2);
	lds R16,_RAW_DD_mix_level2
	xcall _Dolby_MixLevel_Conversion
	sts _mixlevel,R16
	.dbline 4168
; 	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type2);
	lds R16,_RAW_DD_room_type2
	xcall _Dolby_RoomType_Conversion
	sts _room_type,R16
	.dbline 4169
; 	   }
	xjmp L1437
L1436:
	.dbline 4170
; 	else{
	.dbline 4171
; 	   mixlevel = NOT_AVAILABLE;
	ldi R24,255
	sts _mixlevel,R24
	.dbline 4172
; 	   room_type = NOT_AVAILABLE;
	sts _room_type,R24
	.dbline 4173
; 	   }
L1437:
	.dbline 4174
; 	}
L1426:
	.dbline 4175
;  if (ProgramNumber == NO3){
	lds R24,_ProgramNumber
	cpi R24,51
	breq X61
	xjmp L1438
X61:
	.dbline 4175
	.dbline 4176
;  	Dolby_Dialogue_Normalization_Conversion3();
	xcall _Dolby_Dialogue_Normalization_Conversion3
	.dbline 4177
; 	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel3);
	lds R16,_RAW_center_mixlevel3
	xcall _Center_Mixlevel_Conversion
	sts _center_mixlevel,R16
	.dbline 4178
; 	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel3);
	lds R16,_RAW_surround_mixlevel3
	xcall _Surround_Mixlevel_Conversion
	sts _surround_mixlevel,R16
	.dbline 4179
; 	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode3);
	lds R16,_RAW_dolby_bitstream_mode3
	xcall _Dolby_Bitstream_Conversion
	sts _dolby_bitstream_mode,R16
	.dbline 4180
; 	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode3);
	lds R16,_RAW_dolby_surround_mode3
	xcall _Dolby_Surround_Conversion
	sts _dolby_surround_mode,R16
	.dbline 4181
; 	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation3);
	lds R16,_RAW_rf_overmodulation3
	xcall _RF_Overmodulation_Conversion
	sts _rf_overmodulation,R16
	.dbline 4182
; 	begin_gain = Begin_Gain_Conversion(RAW_begin_gain3_1, RAW_begin_gain3_2);
	lds R18,_RAW_begin_gain3_2
	lds R16,_RAW_begin_gain3_1
	xcall _Begin_Gain_Conversion
	sts _begin_gain+1,R17
	sts _begin_gain,R16
	.dbline 4183
; 	end_gain = End_Gain_Conversion(RAW_end_gain3_1, RAW_end_gain3_2);
	lds R18,_RAW_end_gain3_2
	lds R16,_RAW_end_gain3_1
	xcall _End_Gain_Conversion
	sts _end_gain+1,R17
	sts _end_gain,R16
	.dbline 4185
; 	
; 	if (RAW_extra_bitstream_mode1_3 != 0){
	lds R2,_RAW_extra_bitstream_mode1_3
	tst R2
	breq L1440
	.dbline 4185
	.dbline 4186
; 	   RAW_DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix3);
	lds R16,_RAW_DD_lt_rt_surround_mix3
	xcall _Dolby_Lt_Rt_Surround_Conversion
	sts _RAW_DD_lt_rt_surround_mix,R16
	.dbline 4187
; 	   RAW_DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix3);
	lds R16,_RAW_DD_lt_rt_center_mix3
	xcall _Dolby_Lt_Rt_Center_Conversion
	sts _RAW_DD_lt_rt_center_mix,R16
	.dbline 4188
; 	   RAW_DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix3);
	lds R16,_RAW_DD_stereo_downmix3
	xcall _Dolby_Stereo_Downmix_Conversion
	sts _RAW_DD_stereo_downmix,R16
	.dbline 4189
; 	   RAW_DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix3);
	lds R16,_RAW_DD_lo_ro_center_mix3
	xcall _Dolby_Lo_Ro_Center_Conversion
	sts _RAW_DD_lo_ro_center_mix,R16
	.dbline 4190
; 	   RAW_DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix3);
	lds R16,_RAW_DD_lo_ro_surround_mix3
	xcall _Dolby_Lo_Ro_Surround_Conversion
	sts _RAW_DD_lo_ro_surround_mix,R16
	.dbline 4191
; 	   }
	xjmp L1441
L1440:
	.dbline 4192
; 	else{
	.dbline 4193
; 	   RAW_DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _RAW_DD_lt_rt_surround_mix,R24
	.dbline 4194
; 	   RAW_DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _RAW_DD_lt_rt_center_mix,R24
	.dbline 4195
; 	   RAW_DD_stereo_downmix = NOT_AVAILABLE;
	sts _RAW_DD_stereo_downmix,R24
	.dbline 4196
; 	   RAW_DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _RAW_DD_lo_ro_center_mix,R24
	.dbline 4197
; 	   RAW_DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _RAW_DD_lo_ro_surround_mix,R24
	.dbline 4198
; 	   }
L1441:
	.dbline 4200
; 	   
; 	if (RAW_extra_bitstream_mode2_3 != 0){
	lds R2,_RAW_extra_bitstream_mode2_3
	tst R2
	brne X62
	xjmp L1442
X62:
	.dbline 4200
	.dbline 4201
; 	   RAW_dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex3);
	lds R16,_RAW_dolby_surround_ex3
	xcall _Dolby_Surround_Ex_Conversion
	sts _RAW_dolby_surround_ex,R16
	.dbline 4202
; 	   RAW_dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone3);
	lds R16,_RAW_dolby_headphone3
	xcall _Dolby_Headphone_Conversion
	sts _RAW_dolby_headphone,R16
	.dbline 4203
; 	   RAW_ad_converter = AD_Converter_Conversion(RAW_ad_converter3);
	lds R16,_RAW_ad_converter3
	xcall _AD_Converter_Conversion
	sts _RAW_ad_converter,R16
	.dbline 4204
; 	   RAW_original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream3);
	lds R16,_RAW_original_bitstream3
	xcall _Original_Bitstream_Conversion
	sts _RAW_original_bitstream,R16
	.dbline 4205
; 	   RAW_copyright = Copyright_Conversion(RAW_copyright3);
	lds R16,_RAW_copyright3
	xcall _Copyright_Conversion
	sts _RAW_copyright,R16
	.dbline 4206
; 	   RAW_DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter3);
	lds R16,_RAW_DC_highpass_filter3
	xcall _DC_Highpass_Filter_Conversion
	sts _RAW_DC_highpass_filter,R16
	.dbline 4207
; 	   RAW_bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter3);
	lds R16,_RAW_bandwidth_lowpass_filter3
	xcall _Bandwidth_Lowpass_Filter_Conversion
	sts _RAW_bandwidth_lowpass_filter,R16
	.dbline 4208
; 	   RAW_LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter3);
	lds R16,_RAW_LFE_lowpass_filter3
	xcall _LFE_Lowpass_Filter_Conversion
	sts _RAW_LFE_lowpass_filter,R16
	.dbline 4209
; 	   RAW_surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn3);
	lds R16,_RAW_surround_3db_attn3
	xcall _Surround_3db_Attn_Conversion
	sts _RAW_surround_3db_attn,R16
	.dbline 4210
; 	   RAW_surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift3);
	lds R16,_RAW_surround_90_phase_shift3
	xcall _Surround_Phase_Shift_Conversion
	sts _RAW_surround_90_phase_shift,R16
	.dbline 4211
; 	   if (RAW_dynamic_range_gain_exist3 != 0)
	lds R2,_RAW_dynamic_range_gain_exist3
	tst R2
	breq L1444
	.dbline 4212
; 	   	  RAW_dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain3);
	lds R16,_RAW_dynamic_range_gain3
	xcall _Dynamic_Range_Gain_Conversion
	sts _RAW_dynamic_range_gain,R16
	xjmp L1445
L1444:
	.dbline 4214
; 	   else
; 	   	  RAW_dynamic_range_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _RAW_dynamic_range_gain,R24
L1445:
	.dbline 4216
; 		  
; 	   if (RAW_compression_gain_exist3 != 0)
	lds R2,_RAW_compression_gain_exist3
	tst R2
	breq L1446
	.dbline 4217
; 	   	  RAW_compression_gain = Compression_Gain_Conversion(RAW_compression_gain3);
	lds R16,_RAW_compression_gain3
	xcall _Compression_Gain_Conversion
	sts _RAW_compression_gain,R16
	xjmp L1443
L1446:
	.dbline 4219
; 	   else
; 	   	  RAW_compression_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _RAW_compression_gain,R24
	.dbline 4220
; 	   }
	xjmp L1443
L1442:
	.dbline 4222
; 	
; 	else{
	.dbline 4223
; 	   RAW_dolby_surround_ex = NOT_AVAILABLE;
	ldi R24,255
	sts _RAW_dolby_surround_ex,R24
	.dbline 4224
; 	   RAW_dolby_headphone = NOT_AVAILABLE;
	sts _RAW_dolby_headphone,R24
	.dbline 4225
; 	   RAW_ad_converter = NOT_AVAILABLE;
	sts _RAW_ad_converter,R24
	.dbline 4226
; 	   RAW_original_bitstream = NOT_AVAILABLE;
	sts _RAW_original_bitstream,R24
	.dbline 4227
; 	   RAW_copyright = NOT_AVAILABLE;
	sts _RAW_copyright,R24
	.dbline 4228
; 	   RAW_DC_highpass_filter = NOT_AVAILABLE;
	sts _RAW_DC_highpass_filter,R24
	.dbline 4229
; 	   RAW_bandwidth_lowpass_filter = NOT_AVAILABLE;
	sts _RAW_bandwidth_lowpass_filter,R24
	.dbline 4230
; 	   RAW_LFE_lowpass_filter = NOT_AVAILABLE;
	sts _RAW_LFE_lowpass_filter,R24
	.dbline 4231
; 	   RAW_surround_3db_attn = NOT_AVAILABLE;
	sts _RAW_surround_3db_attn,R24
	.dbline 4232
; 	   RAW_surround_90_phase_shift = NOT_AVAILABLE;
	sts _RAW_surround_90_phase_shift,R24
	.dbline 4233
; 	   RAW_dynamic_range_gain = NOT_AVAILABLE;
	sts _RAW_dynamic_range_gain,R24
	.dbline 4234
; 	   RAW_compression_gain = NOT_AVAILABLE;
	sts _RAW_compression_gain,R24
	.dbline 4235
; 	   }
L1443:
	.dbline 4236
; 	if (RAW_audio_production_info3 != 0){
	lds R2,_RAW_audio_production_info3
	tst R2
	breq L1448
	.dbline 4236
	.dbline 4237
; 	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level3);
	lds R16,_RAW_DD_mix_level3
	xcall _Dolby_MixLevel_Conversion
	sts _mixlevel,R16
	.dbline 4238
; 	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type3);
	lds R16,_RAW_DD_room_type3
	xcall _Dolby_RoomType_Conversion
	sts _room_type,R16
	.dbline 4239
; 	   }
	xjmp L1449
L1448:
	.dbline 4240
; 	else{
	.dbline 4241
; 	   mixlevel = NOT_AVAILABLE;
	ldi R24,255
	sts _mixlevel,R24
	.dbline 4242
; 	   room_type = NOT_AVAILABLE;
	sts _room_type,R24
	.dbline 4243
; 	   }
L1449:
	.dbline 4245
; 	
; 	}
L1438:
	.dbline 4246
;  if (ProgramNumber == NO4){
	lds R24,_ProgramNumber
	cpi R24,52
	breq X63
	xjmp L1450
X63:
	.dbline 4246
	.dbline 4247
;  	Dolby_Dialogue_Normalization_Conversion4();
	xcall _Dolby_Dialogue_Normalization_Conversion4
	.dbline 4248
; 	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel4);
	lds R16,_RAW_center_mixlevel4
	xcall _Center_Mixlevel_Conversion
	sts _center_mixlevel,R16
	.dbline 4249
; 	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel4);
	lds R16,_RAW_surround_mixlevel4
	xcall _Surround_Mixlevel_Conversion
	sts _surround_mixlevel,R16
	.dbline 4250
; 	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode4);
	lds R16,_RAW_dolby_bitstream_mode4
	xcall _Dolby_Bitstream_Conversion
	sts _dolby_bitstream_mode,R16
	.dbline 4251
; 	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode4);
	lds R16,_RAW_dolby_surround_mode4
	xcall _Dolby_Surround_Conversion
	sts _dolby_surround_mode,R16
	.dbline 4252
; 	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation4);
	lds R16,_RAW_rf_overmodulation4
	xcall _RF_Overmodulation_Conversion
	sts _rf_overmodulation,R16
	.dbline 4253
; 	begin_gain = Begin_Gain_Conversion(RAW_begin_gain4_1, RAW_begin_gain4_2);
	lds R18,_RAW_begin_gain4_2
	lds R16,_RAW_begin_gain4_1
	xcall _Begin_Gain_Conversion
	sts _begin_gain+1,R17
	sts _begin_gain,R16
	.dbline 4254
; 	end_gain = End_Gain_Conversion(RAW_end_gain4_1, RAW_end_gain4_2);
	lds R18,_RAW_end_gain4_2
	lds R16,_RAW_end_gain4_1
	xcall _End_Gain_Conversion
	sts _end_gain+1,R17
	sts _end_gain,R16
	.dbline 4256
; 	
; 	if (RAW_extra_bitstream_mode1_4 != 0){
	lds R2,_RAW_extra_bitstream_mode1_4
	tst R2
	breq L1452
	.dbline 4256
	.dbline 4257
; 	   RAW_DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix4);
	lds R16,_RAW_DD_lt_rt_surround_mix4
	xcall _Dolby_Lt_Rt_Surround_Conversion
	sts _RAW_DD_lt_rt_surround_mix,R16
	.dbline 4258
; 	   RAW_DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix4);
	lds R16,_RAW_DD_lt_rt_center_mix4
	xcall _Dolby_Lt_Rt_Center_Conversion
	sts _RAW_DD_lt_rt_center_mix,R16
	.dbline 4259
; 	   RAW_DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix4);
	lds R16,_RAW_DD_stereo_downmix4
	xcall _Dolby_Stereo_Downmix_Conversion
	sts _RAW_DD_stereo_downmix,R16
	.dbline 4260
; 	   RAW_DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix4);
	lds R16,_RAW_DD_lo_ro_center_mix4
	xcall _Dolby_Lo_Ro_Center_Conversion
	sts _RAW_DD_lo_ro_center_mix,R16
	.dbline 4261
; 	   RAW_DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix4);
	lds R16,_RAW_DD_lo_ro_surround_mix4
	xcall _Dolby_Lo_Ro_Surround_Conversion
	sts _RAW_DD_lo_ro_surround_mix,R16
	.dbline 4262
; 	   }
	xjmp L1453
L1452:
	.dbline 4263
; 	else{
	.dbline 4264
; 	   RAW_DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _RAW_DD_lt_rt_surround_mix,R24
	.dbline 4265
; 	   RAW_DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _RAW_DD_lt_rt_center_mix,R24
	.dbline 4266
; 	   RAW_DD_stereo_downmix = NOT_AVAILABLE;
	sts _RAW_DD_stereo_downmix,R24
	.dbline 4267
; 	   RAW_DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _RAW_DD_lo_ro_center_mix,R24
	.dbline 4268
; 	   RAW_DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _RAW_DD_lo_ro_surround_mix,R24
	.dbline 4269
; 	   }
L1453:
	.dbline 4271
; 	   
; 	if (RAW_extra_bitstream_mode2_4 != 0){
	lds R2,_RAW_extra_bitstream_mode2_4
	tst R2
	brne X64
	xjmp L1454
X64:
	.dbline 4271
	.dbline 4272
; 	   RAW_dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex4);
	lds R16,_RAW_dolby_surround_ex4
	xcall _Dolby_Surround_Ex_Conversion
	sts _RAW_dolby_surround_ex,R16
	.dbline 4273
; 	   RAW_dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone4);
	lds R16,_RAW_dolby_headphone4
	xcall _Dolby_Headphone_Conversion
	sts _RAW_dolby_headphone,R16
	.dbline 4274
; 	   RAW_ad_converter = AD_Converter_Conversion(RAW_ad_converter4);
	lds R16,_RAW_ad_converter4
	xcall _AD_Converter_Conversion
	sts _RAW_ad_converter,R16
	.dbline 4275
; 	   RAW_original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream4);
	lds R16,_RAW_original_bitstream4
	xcall _Original_Bitstream_Conversion
	sts _RAW_original_bitstream,R16
	.dbline 4276
; 	   RAW_copyright = Copyright_Conversion(RAW_copyright4);
	lds R16,_RAW_copyright4
	xcall _Copyright_Conversion
	sts _RAW_copyright,R16
	.dbline 4277
; 	   RAW_DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter4);
	lds R16,_RAW_DC_highpass_filter4
	xcall _DC_Highpass_Filter_Conversion
	sts _RAW_DC_highpass_filter,R16
	.dbline 4278
; 	   RAW_bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter4);
	lds R16,_RAW_bandwidth_lowpass_filter4
	xcall _Bandwidth_Lowpass_Filter_Conversion
	sts _RAW_bandwidth_lowpass_filter,R16
	.dbline 4279
; 	   RAW_LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter4);
	lds R16,_RAW_LFE_lowpass_filter4
	xcall _LFE_Lowpass_Filter_Conversion
	sts _RAW_LFE_lowpass_filter,R16
	.dbline 4280
; 	   RAW_surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn4);
	lds R16,_RAW_surround_3db_attn4
	xcall _Surround_3db_Attn_Conversion
	sts _RAW_surround_3db_attn,R16
	.dbline 4281
; 	   RAW_surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift4);
	lds R16,_RAW_surround_90_phase_shift4
	xcall _Surround_Phase_Shift_Conversion
	sts _RAW_surround_90_phase_shift,R16
	.dbline 4282
; 	   if (RAW_dynamic_range_gain_exist4 != 0)
	lds R2,_RAW_dynamic_range_gain_exist4
	tst R2
	breq L1456
	.dbline 4283
; 	   	  RAW_dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain4);
	lds R16,_RAW_dynamic_range_gain4
	xcall _Dynamic_Range_Gain_Conversion
	sts _RAW_dynamic_range_gain,R16
	xjmp L1457
L1456:
	.dbline 4285
; 	   else
; 	   	  RAW_dynamic_range_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _RAW_dynamic_range_gain,R24
L1457:
	.dbline 4287
; 		  
; 	   if (RAW_compression_gain_exist4 != 0)
	lds R2,_RAW_compression_gain_exist4
	tst R2
	breq L1458
	.dbline 4288
; 	   	  RAW_compression_gain = Compression_Gain_Conversion(RAW_compression_gain4);
	lds R16,_RAW_compression_gain4
	xcall _Compression_Gain_Conversion
	sts _RAW_compression_gain,R16
	xjmp L1455
L1458:
	.dbline 4290
; 	   else
; 	   	  RAW_compression_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _RAW_compression_gain,R24
	.dbline 4291
; 	   }
	xjmp L1455
L1454:
	.dbline 4292
; 	else{
	.dbline 4293
; 	   RAW_dolby_surround_ex = NOT_AVAILABLE;
	ldi R24,255
	sts _RAW_dolby_surround_ex,R24
	.dbline 4294
; 	   RAW_dolby_headphone = NOT_AVAILABLE;
	sts _RAW_dolby_headphone,R24
	.dbline 4295
; 	   RAW_ad_converter = NOT_AVAILABLE;
	sts _RAW_ad_converter,R24
	.dbline 4296
; 	   RAW_original_bitstream = NOT_AVAILABLE;
	sts _RAW_original_bitstream,R24
	.dbline 4297
; 	   RAW_copyright = NOT_AVAILABLE;
	sts _RAW_copyright,R24
	.dbline 4298
; 	   RAW_DC_highpass_filter = NOT_AVAILABLE;
	sts _RAW_DC_highpass_filter,R24
	.dbline 4299
; 	   RAW_bandwidth_lowpass_filter = NOT_AVAILABLE;
	sts _RAW_bandwidth_lowpass_filter,R24
	.dbline 4300
; 	   RAW_LFE_lowpass_filter = NOT_AVAILABLE;
	sts _RAW_LFE_lowpass_filter,R24
	.dbline 4301
; 	   RAW_surround_3db_attn = NOT_AVAILABLE;
	sts _RAW_surround_3db_attn,R24
	.dbline 4302
; 	   RAW_surround_90_phase_shift = NOT_AVAILABLE;
	sts _RAW_surround_90_phase_shift,R24
	.dbline 4303
; 	   RAW_dynamic_range_gain = NOT_AVAILABLE;
	sts _RAW_dynamic_range_gain,R24
	.dbline 4304
; 	   RAW_compression_gain = NOT_AVAILABLE;
	sts _RAW_compression_gain,R24
	.dbline 4305
; 	   }
L1455:
	.dbline 4307
; 	
; 	if (RAW_audio_production_info4 != 0){
	lds R2,_RAW_audio_production_info4
	tst R2
	breq L1460
	.dbline 4307
	.dbline 4308
; 	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level4);
	lds R16,_RAW_DD_mix_level4
	xcall _Dolby_MixLevel_Conversion
	sts _mixlevel,R16
	.dbline 4309
; 	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type4);
	lds R16,_RAW_DD_room_type4
	xcall _Dolby_RoomType_Conversion
	sts _room_type,R16
	.dbline 4310
; 	   }
	xjmp L1461
L1460:
	.dbline 4311
; 	else{
	.dbline 4312
; 	   mixlevel = NOT_AVAILABLE;
	ldi R24,255
	sts _mixlevel,R24
	.dbline 4313
; 	   room_type = NOT_AVAILABLE;
	sts _room_type,R24
	.dbline 4314
; 	   }
L1461:
	.dbline 4315
; 	}
L1450:
	.dbline 4316
;  if (ProgramNumber == NO5){
	lds R24,_ProgramNumber
	cpi R24,53
	breq X65
	xjmp L1462
X65:
	.dbline 4316
	.dbline 4317
;  	Dolby_Dialogue_Normalization_Conversion5();
	xcall _Dolby_Dialogue_Normalization_Conversion5
	.dbline 4318
; 	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel5);
	lds R16,_RAW_center_mixlevel5
	xcall _Center_Mixlevel_Conversion
	sts _center_mixlevel,R16
	.dbline 4319
; 	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel5);
	lds R16,_RAW_surround_mixlevel5
	xcall _Surround_Mixlevel_Conversion
	sts _surround_mixlevel,R16
	.dbline 4320
; 	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode5);
	lds R16,_RAW_dolby_bitstream_mode5
	xcall _Dolby_Bitstream_Conversion
	sts _dolby_bitstream_mode,R16
	.dbline 4321
; 	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode5);
	lds R16,_RAW_dolby_surround_mode5
	xcall _Dolby_Surround_Conversion
	sts _dolby_surround_mode,R16
	.dbline 4322
; 	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation5);
	lds R16,_RAW_rf_overmodulation5
	xcall _RF_Overmodulation_Conversion
	sts _rf_overmodulation,R16
	.dbline 4323
; 	begin_gain = Begin_Gain_Conversion(RAW_begin_gain5_1, RAW_begin_gain5_2);
	lds R18,_RAW_begin_gain5_2
	lds R16,_RAW_begin_gain5_1
	xcall _Begin_Gain_Conversion
	sts _begin_gain+1,R17
	sts _begin_gain,R16
	.dbline 4324
; 	end_gain = End_Gain_Conversion(RAW_end_gain5_1, RAW_end_gain5_2);
	lds R18,_RAW_end_gain5_2
	lds R16,_RAW_end_gain5_1
	xcall _End_Gain_Conversion
	sts _end_gain+1,R17
	sts _end_gain,R16
	.dbline 4326
; 	
; 	if (RAW_extra_bitstream_mode1_5 != 0){
	lds R2,_RAW_extra_bitstream_mode1_5
	tst R2
	breq L1464
	.dbline 4326
	.dbline 4327
; 	   RAW_DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix5);
	lds R16,_RAW_DD_lt_rt_surround_mix5
	xcall _Dolby_Lt_Rt_Surround_Conversion
	sts _RAW_DD_lt_rt_surround_mix,R16
	.dbline 4328
; 	   RAW_DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix5);
	lds R16,_RAW_DD_lt_rt_center_mix5
	xcall _Dolby_Lt_Rt_Center_Conversion
	sts _RAW_DD_lt_rt_center_mix,R16
	.dbline 4329
; 	   RAW_DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix5);
	lds R16,_RAW_DD_stereo_downmix5
	xcall _Dolby_Stereo_Downmix_Conversion
	sts _RAW_DD_stereo_downmix,R16
	.dbline 4330
; 	   RAW_DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix5);
	lds R16,_RAW_DD_lo_ro_center_mix5
	xcall _Dolby_Lo_Ro_Center_Conversion
	sts _RAW_DD_lo_ro_center_mix,R16
	.dbline 4331
; 	   RAW_DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix5);
	lds R16,_RAW_DD_lo_ro_surround_mix5
	xcall _Dolby_Lo_Ro_Surround_Conversion
	sts _RAW_DD_lo_ro_surround_mix,R16
	.dbline 4332
; 	   }
	xjmp L1465
L1464:
	.dbline 4333
; 	else{
	.dbline 4334
; 	   RAW_DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _RAW_DD_lt_rt_surround_mix,R24
	.dbline 4335
; 	   RAW_DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _RAW_DD_lt_rt_center_mix,R24
	.dbline 4336
; 	   RAW_DD_stereo_downmix = NOT_AVAILABLE;
	sts _RAW_DD_stereo_downmix,R24
	.dbline 4337
; 	   RAW_DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _RAW_DD_lo_ro_center_mix,R24
	.dbline 4338
; 	   RAW_DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _RAW_DD_lo_ro_surround_mix,R24
	.dbline 4339
; 	   }
L1465:
	.dbline 4341
; 	   
; 	if (RAW_extra_bitstream_mode2_5 != 0){
	lds R2,_RAW_extra_bitstream_mode2_5
	tst R2
	brne X66
	xjmp L1466
X66:
	.dbline 4341
	.dbline 4342
; 	   RAW_dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex5);
	lds R16,_RAW_dolby_surround_ex5
	xcall _Dolby_Surround_Ex_Conversion
	sts _RAW_dolby_surround_ex,R16
	.dbline 4343
; 	   RAW_dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone5);
	lds R16,_RAW_dolby_headphone5
	xcall _Dolby_Headphone_Conversion
	sts _RAW_dolby_headphone,R16
	.dbline 4344
; 	   RAW_ad_converter = AD_Converter_Conversion(RAW_ad_converter5);
	lds R16,_RAW_ad_converter5
	xcall _AD_Converter_Conversion
	sts _RAW_ad_converter,R16
	.dbline 4345
; 	   RAW_original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream5);
	lds R16,_RAW_original_bitstream5
	xcall _Original_Bitstream_Conversion
	sts _RAW_original_bitstream,R16
	.dbline 4346
; 	   RAW_copyright = Copyright_Conversion(RAW_copyright5);
	lds R16,_RAW_copyright5
	xcall _Copyright_Conversion
	sts _RAW_copyright,R16
	.dbline 4347
; 	   RAW_DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter5);
	lds R16,_RAW_DC_highpass_filter5
	xcall _DC_Highpass_Filter_Conversion
	sts _RAW_DC_highpass_filter,R16
	.dbline 4348
; 	   RAW_bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter5);
	lds R16,_RAW_bandwidth_lowpass_filter5
	xcall _Bandwidth_Lowpass_Filter_Conversion
	sts _RAW_bandwidth_lowpass_filter,R16
	.dbline 4349
; 	   RAW_LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter5);
	lds R16,_RAW_LFE_lowpass_filter5
	xcall _LFE_Lowpass_Filter_Conversion
	sts _RAW_LFE_lowpass_filter,R16
	.dbline 4350
; 	   RAW_surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn5);
	lds R16,_RAW_surround_3db_attn5
	xcall _Surround_3db_Attn_Conversion
	sts _RAW_surround_3db_attn,R16
	.dbline 4351
; 	   RAW_surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift5);
	lds R16,_RAW_surround_90_phase_shift5
	xcall _Surround_Phase_Shift_Conversion
	sts _RAW_surround_90_phase_shift,R16
	.dbline 4352
; 	   if (RAW_dynamic_range_gain_exist5 != 0)
	lds R2,_RAW_dynamic_range_gain_exist5
	tst R2
	breq L1468
	.dbline 4353
; 	   	  RAW_dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain5);
	lds R16,_RAW_dynamic_range_gain5
	xcall _Dynamic_Range_Gain_Conversion
	sts _RAW_dynamic_range_gain,R16
	xjmp L1469
L1468:
	.dbline 4355
; 	   else
; 	   	  RAW_dynamic_range_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _RAW_dynamic_range_gain,R24
L1469:
	.dbline 4357
; 		  
; 	   if (RAW_compression_gain_exist5 != 0)
	lds R2,_RAW_compression_gain_exist5
	tst R2
	breq L1470
	.dbline 4358
; 	   	  RAW_compression_gain = Compression_Gain_Conversion(RAW_compression_gain5);
	lds R16,_RAW_compression_gain5
	xcall _Compression_Gain_Conversion
	sts _RAW_compression_gain,R16
	xjmp L1467
L1470:
	.dbline 4360
; 	   else
; 	   	  RAW_compression_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _RAW_compression_gain,R24
	.dbline 4361
; 	   }
	xjmp L1467
L1466:
	.dbline 4362
; 	else{
	.dbline 4363
; 	   RAW_dolby_surround_ex = NOT_AVAILABLE;
	ldi R24,255
	sts _RAW_dolby_surround_ex,R24
	.dbline 4364
; 	   RAW_dolby_headphone = NOT_AVAILABLE;
	sts _RAW_dolby_headphone,R24
	.dbline 4365
; 	   RAW_ad_converter = NOT_AVAILABLE;
	sts _RAW_ad_converter,R24
	.dbline 4366
; 	   RAW_original_bitstream = NOT_AVAILABLE;
	sts _RAW_original_bitstream,R24
	.dbline 4367
; 	   RAW_copyright = NOT_AVAILABLE;
	sts _RAW_copyright,R24
	.dbline 4368
; 	   RAW_DC_highpass_filter = NOT_AVAILABLE;
	sts _RAW_DC_highpass_filter,R24
	.dbline 4369
; 	   RAW_bandwidth_lowpass_filter = NOT_AVAILABLE;
	sts _RAW_bandwidth_lowpass_filter,R24
	.dbline 4370
; 	   RAW_LFE_lowpass_filter = NOT_AVAILABLE;
	sts _RAW_LFE_lowpass_filter,R24
	.dbline 4371
; 	   RAW_surround_3db_attn = NOT_AVAILABLE;
	sts _RAW_surround_3db_attn,R24
	.dbline 4372
; 	   RAW_surround_90_phase_shift = NOT_AVAILABLE;
	sts _RAW_surround_90_phase_shift,R24
	.dbline 4373
; 	   RAW_dynamic_range_gain = NOT_AVAILABLE;
	sts _RAW_dynamic_range_gain,R24
	.dbline 4374
; 	   RAW_compression_gain = NOT_AVAILABLE;
	sts _RAW_compression_gain,R24
	.dbline 4375
; 	   }
L1467:
	.dbline 4377
; 	   
; 	if (RAW_audio_production_info5 != 0){
	lds R2,_RAW_audio_production_info5
	tst R2
	breq L1472
	.dbline 4377
	.dbline 4378
; 	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level5);
	lds R16,_RAW_DD_mix_level5
	xcall _Dolby_MixLevel_Conversion
	sts _mixlevel,R16
	.dbline 4379
; 	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type5);
	lds R16,_RAW_DD_room_type5
	xcall _Dolby_RoomType_Conversion
	sts _room_type,R16
	.dbline 4380
; 	   }
	xjmp L1473
L1472:
	.dbline 4381
; 	else{
	.dbline 4382
; 	   mixlevel = NOT_AVAILABLE;
	ldi R24,255
	sts _mixlevel,R24
	.dbline 4383
; 	   room_type = NOT_AVAILABLE;
	sts _room_type,R24
	.dbline 4384
; 	   }
L1473:
	.dbline 4385
; 	}
L1462:
	.dbline 4386
;  if (ProgramNumber == NO6){
	lds R24,_ProgramNumber
	cpi R24,54
	breq X67
	xjmp L1474
X67:
	.dbline 4386
	.dbline 4387
;  	Dolby_Dialogue_Normalization_Conversion6();
	xcall _Dolby_Dialogue_Normalization_Conversion6
	.dbline 4388
; 	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel6);
	lds R16,_RAW_center_mixlevel6
	xcall _Center_Mixlevel_Conversion
	sts _center_mixlevel,R16
	.dbline 4389
; 	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel6);
	lds R16,_RAW_surround_mixlevel6
	xcall _Surround_Mixlevel_Conversion
	sts _surround_mixlevel,R16
	.dbline 4390
; 	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode6);
	lds R16,_RAW_dolby_bitstream_mode6
	xcall _Dolby_Bitstream_Conversion
	sts _dolby_bitstream_mode,R16
	.dbline 4391
; 	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode6);
	lds R16,_RAW_dolby_surround_mode6
	xcall _Dolby_Surround_Conversion
	sts _dolby_surround_mode,R16
	.dbline 4392
; 	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation6);
	lds R16,_RAW_rf_overmodulation6
	xcall _RF_Overmodulation_Conversion
	sts _rf_overmodulation,R16
	.dbline 4393
; 	begin_gain = Begin_Gain_Conversion(RAW_begin_gain6_1, RAW_begin_gain6_2);
	lds R18,_RAW_begin_gain6_2
	lds R16,_RAW_begin_gain6_1
	xcall _Begin_Gain_Conversion
	sts _begin_gain+1,R17
	sts _begin_gain,R16
	.dbline 4394
; 	end_gain = End_Gain_Conversion(RAW_end_gain6_1, RAW_end_gain6_2);
	lds R18,_RAW_end_gain6_2
	lds R16,_RAW_end_gain6_1
	xcall _End_Gain_Conversion
	sts _end_gain+1,R17
	sts _end_gain,R16
	.dbline 4396
; 	
; 	if (RAW_extra_bitstream_mode1_6 != 0){
	lds R2,_RAW_extra_bitstream_mode1_6
	tst R2
	breq L1476
	.dbline 4396
	.dbline 4397
; 	   RAW_DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix6);
	lds R16,_RAW_DD_lt_rt_surround_mix6
	xcall _Dolby_Lt_Rt_Surround_Conversion
	sts _RAW_DD_lt_rt_surround_mix,R16
	.dbline 4398
; 	   RAW_DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix6);
	lds R16,_RAW_DD_lt_rt_center_mix6
	xcall _Dolby_Lt_Rt_Center_Conversion
	sts _RAW_DD_lt_rt_center_mix,R16
	.dbline 4399
; 	   RAW_DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix6);
	lds R16,_RAW_DD_stereo_downmix6
	xcall _Dolby_Stereo_Downmix_Conversion
	sts _RAW_DD_stereo_downmix,R16
	.dbline 4400
; 	   RAW_DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix6);
	lds R16,_RAW_DD_lo_ro_center_mix6
	xcall _Dolby_Lo_Ro_Center_Conversion
	sts _RAW_DD_lo_ro_center_mix,R16
	.dbline 4401
; 	   RAW_DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix6);
	lds R16,_RAW_DD_lo_ro_surround_mix6
	xcall _Dolby_Lo_Ro_Surround_Conversion
	sts _RAW_DD_lo_ro_surround_mix,R16
	.dbline 4402
; 	   }
	xjmp L1477
L1476:
	.dbline 4403
; 	else{
	.dbline 4404
; 	   RAW_DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _RAW_DD_lt_rt_surround_mix,R24
	.dbline 4405
; 	   RAW_DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _RAW_DD_lt_rt_center_mix,R24
	.dbline 4406
; 	   RAW_DD_stereo_downmix = NOT_AVAILABLE;
	sts _RAW_DD_stereo_downmix,R24
	.dbline 4407
; 	   RAW_DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _RAW_DD_lo_ro_center_mix,R24
	.dbline 4408
; 	   RAW_DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _RAW_DD_lo_ro_surround_mix,R24
	.dbline 4409
; 	   }
L1477:
	.dbline 4411
; 	   
; 	if (RAW_extra_bitstream_mode2_6 != 0){
	lds R2,_RAW_extra_bitstream_mode2_6
	tst R2
	brne X68
	xjmp L1478
X68:
	.dbline 4411
	.dbline 4412
; 	   RAW_dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex6);
	lds R16,_RAW_dolby_surround_ex6
	xcall _Dolby_Surround_Ex_Conversion
	sts _RAW_dolby_surround_ex,R16
	.dbline 4413
; 	   RAW_dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone6);
	lds R16,_RAW_dolby_headphone6
	xcall _Dolby_Headphone_Conversion
	sts _RAW_dolby_headphone,R16
	.dbline 4414
; 	   RAW_ad_converter = AD_Converter_Conversion(RAW_ad_converter6);
	lds R16,_RAW_ad_converter6
	xcall _AD_Converter_Conversion
	sts _RAW_ad_converter,R16
	.dbline 4415
; 	   RAW_original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream6);
	lds R16,_RAW_original_bitstream6
	xcall _Original_Bitstream_Conversion
	sts _RAW_original_bitstream,R16
	.dbline 4416
; 	   RAW_copyright = Copyright_Conversion(RAW_copyright6);
	lds R16,_RAW_copyright6
	xcall _Copyright_Conversion
	sts _RAW_copyright,R16
	.dbline 4417
; 	   RAW_DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter6);
	lds R16,_RAW_DC_highpass_filter6
	xcall _DC_Highpass_Filter_Conversion
	sts _RAW_DC_highpass_filter,R16
	.dbline 4418
; 	   RAW_bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter6);
	lds R16,_RAW_bandwidth_lowpass_filter6
	xcall _Bandwidth_Lowpass_Filter_Conversion
	sts _RAW_bandwidth_lowpass_filter,R16
	.dbline 4419
; 	   RAW_LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter6);
	lds R16,_RAW_LFE_lowpass_filter6
	xcall _LFE_Lowpass_Filter_Conversion
	sts _RAW_LFE_lowpass_filter,R16
	.dbline 4420
; 	   RAW_surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn6);
	lds R16,_RAW_surround_3db_attn6
	xcall _Surround_3db_Attn_Conversion
	sts _RAW_surround_3db_attn,R16
	.dbline 4421
; 	   RAW_surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift6);
	lds R16,_RAW_surround_90_phase_shift6
	xcall _Surround_Phase_Shift_Conversion
	sts _RAW_surround_90_phase_shift,R16
	.dbline 4422
; 	   if (RAW_dynamic_range_gain_exist6 != 0)
	lds R2,_RAW_dynamic_range_gain_exist6
	tst R2
	breq L1480
	.dbline 4423
; 	   	  RAW_dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain6);
	lds R16,_RAW_dynamic_range_gain6
	xcall _Dynamic_Range_Gain_Conversion
	sts _RAW_dynamic_range_gain,R16
	xjmp L1481
L1480:
	.dbline 4425
; 	   else
; 	   	  RAW_dynamic_range_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _RAW_dynamic_range_gain,R24
L1481:
	.dbline 4427
; 		  
; 	   if (RAW_compression_gain_exist6 != 0)
	lds R2,_RAW_compression_gain_exist6
	tst R2
	breq L1482
	.dbline 4428
; 	   	  RAW_compression_gain = Compression_Gain_Conversion(RAW_compression_gain6);
	lds R16,_RAW_compression_gain6
	xcall _Compression_Gain_Conversion
	sts _RAW_compression_gain,R16
	xjmp L1479
L1482:
	.dbline 4430
; 	   else
; 	   	  RAW_compression_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _RAW_compression_gain,R24
	.dbline 4431
; 	   }
	xjmp L1479
L1478:
	.dbline 4432
; 	else{
	.dbline 4433
; 	   RAW_dolby_surround_ex = NOT_AVAILABLE;
	ldi R24,255
	sts _RAW_dolby_surround_ex,R24
	.dbline 4434
; 	   RAW_dolby_headphone = NOT_AVAILABLE;
	sts _RAW_dolby_headphone,R24
	.dbline 4435
; 	   RAW_ad_converter = NOT_AVAILABLE;
	sts _RAW_ad_converter,R24
	.dbline 4436
; 	   RAW_original_bitstream = NOT_AVAILABLE;
	sts _RAW_original_bitstream,R24
	.dbline 4437
; 	   RAW_copyright = NOT_AVAILABLE;
	sts _RAW_copyright,R24
	.dbline 4438
; 	   RAW_DC_highpass_filter = NOT_AVAILABLE;
	sts _RAW_DC_highpass_filter,R24
	.dbline 4439
; 	   RAW_bandwidth_lowpass_filter = NOT_AVAILABLE;
	sts _RAW_bandwidth_lowpass_filter,R24
	.dbline 4440
; 	   RAW_LFE_lowpass_filter = NOT_AVAILABLE;
	sts _RAW_LFE_lowpass_filter,R24
	.dbline 4441
; 	   RAW_surround_3db_attn = NOT_AVAILABLE;
	sts _RAW_surround_3db_attn,R24
	.dbline 4442
; 	   RAW_surround_90_phase_shift = NOT_AVAILABLE;
	sts _RAW_surround_90_phase_shift,R24
	.dbline 4443
; 	   RAW_dynamic_range_gain = NOT_AVAILABLE;
	sts _RAW_dynamic_range_gain,R24
	.dbline 4444
; 	   RAW_compression_gain = NOT_AVAILABLE;
	sts _RAW_compression_gain,R24
	.dbline 4445
; 	   }
L1479:
	.dbline 4446
; 	if (RAW_audio_production_info6 != 0){
	lds R2,_RAW_audio_production_info6
	tst R2
	breq L1484
	.dbline 4446
	.dbline 4447
; 	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level6);
	lds R16,_RAW_DD_mix_level6
	xcall _Dolby_MixLevel_Conversion
	sts _mixlevel,R16
	.dbline 4448
; 	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type6);
	lds R16,_RAW_DD_room_type6
	xcall _Dolby_RoomType_Conversion
	sts _room_type,R16
	.dbline 4449
; 	   }
	xjmp L1485
L1484:
	.dbline 4450
; 	else{
	.dbline 4451
; 	   mixlevel = NOT_AVAILABLE;
	ldi R24,255
	sts _mixlevel,R24
	.dbline 4452
; 	   room_type = NOT_AVAILABLE;
	sts _room_type,R24
	.dbline 4453
; 	   }
L1485:
	.dbline 4454
; 	}
L1474:
	.dbline 4455
;  if (ProgramNumber == NO7){
	lds R24,_ProgramNumber
	cpi R24,55
	breq X69
	xjmp L1486
X69:
	.dbline 4455
	.dbline 4456
;  	Dolby_Dialogue_Normalization_Conversion7();
	xcall _Dolby_Dialogue_Normalization_Conversion7
	.dbline 4457
; 	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel7);
	lds R16,_RAW_center_mixlevel7
	xcall _Center_Mixlevel_Conversion
	sts _center_mixlevel,R16
	.dbline 4458
; 	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel7);
	lds R16,_RAW_surround_mixlevel7
	xcall _Surround_Mixlevel_Conversion
	sts _surround_mixlevel,R16
	.dbline 4459
; 	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode7);
	lds R16,_RAW_dolby_bitstream_mode7
	xcall _Dolby_Bitstream_Conversion
	sts _dolby_bitstream_mode,R16
	.dbline 4460
; 	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode7);
	lds R16,_RAW_dolby_surround_mode7
	xcall _Dolby_Surround_Conversion
	sts _dolby_surround_mode,R16
	.dbline 4461
; 	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation7);
	lds R16,_RAW_rf_overmodulation7
	xcall _RF_Overmodulation_Conversion
	sts _rf_overmodulation,R16
	.dbline 4462
; 	begin_gain = Begin_Gain_Conversion(RAW_begin_gain7_1, RAW_begin_gain7_2);
	lds R18,_RAW_begin_gain7_2
	lds R16,_RAW_begin_gain7_1
	xcall _Begin_Gain_Conversion
	sts _begin_gain+1,R17
	sts _begin_gain,R16
	.dbline 4463
; 	end_gain = End_Gain_Conversion(RAW_end_gain7_1, RAW_end_gain7_2);
	lds R18,_RAW_end_gain7_2
	lds R16,_RAW_end_gain7_1
	xcall _End_Gain_Conversion
	sts _end_gain+1,R17
	sts _end_gain,R16
	.dbline 4465
; 	
; 	if (RAW_extra_bitstream_mode1_7 != 0){
	lds R2,_RAW_extra_bitstream_mode1_7
	tst R2
	breq L1488
	.dbline 4465
	.dbline 4466
; 	   RAW_DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix7);
	lds R16,_RAW_DD_lt_rt_surround_mix7
	xcall _Dolby_Lt_Rt_Surround_Conversion
	sts _RAW_DD_lt_rt_surround_mix,R16
	.dbline 4467
; 	   RAW_DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix7);
	lds R16,_RAW_DD_lt_rt_center_mix7
	xcall _Dolby_Lt_Rt_Center_Conversion
	sts _RAW_DD_lt_rt_center_mix,R16
	.dbline 4468
; 	   RAW_DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix7);
	lds R16,_RAW_DD_stereo_downmix7
	xcall _Dolby_Stereo_Downmix_Conversion
	sts _RAW_DD_stereo_downmix,R16
	.dbline 4469
; 	   RAW_DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix7);
	lds R16,_RAW_DD_lo_ro_center_mix7
	xcall _Dolby_Lo_Ro_Center_Conversion
	sts _RAW_DD_lo_ro_center_mix,R16
	.dbline 4470
; 	   RAW_DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix7);
	lds R16,_RAW_DD_lo_ro_surround_mix7
	xcall _Dolby_Lo_Ro_Surround_Conversion
	sts _RAW_DD_lo_ro_surround_mix,R16
	.dbline 4471
; 	   }
	xjmp L1489
L1488:
	.dbline 4472
; 	else{
	.dbline 4473
; 	   RAW_DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _RAW_DD_lt_rt_surround_mix,R24
	.dbline 4474
; 	   RAW_DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _RAW_DD_lt_rt_center_mix,R24
	.dbline 4475
; 	   RAW_DD_stereo_downmix = NOT_AVAILABLE;
	sts _RAW_DD_stereo_downmix,R24
	.dbline 4476
; 	   RAW_DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _RAW_DD_lo_ro_center_mix,R24
	.dbline 4477
; 	   RAW_DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _RAW_DD_lo_ro_surround_mix,R24
	.dbline 4478
; 	   }
L1489:
	.dbline 4480
; 	   
; 	if (RAW_extra_bitstream_mode2_7 != 0){
	lds R2,_RAW_extra_bitstream_mode2_7
	tst R2
	brne X70
	xjmp L1490
X70:
	.dbline 4480
	.dbline 4481
; 	   RAW_dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex7);
	lds R16,_RAW_dolby_surround_ex7
	xcall _Dolby_Surround_Ex_Conversion
	sts _RAW_dolby_surround_ex,R16
	.dbline 4482
; 	   RAW_dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone7);
	lds R16,_RAW_dolby_headphone7
	xcall _Dolby_Headphone_Conversion
	sts _RAW_dolby_headphone,R16
	.dbline 4483
; 	   RAW_ad_converter = AD_Converter_Conversion(RAW_ad_converter7);
	lds R16,_RAW_ad_converter7
	xcall _AD_Converter_Conversion
	sts _RAW_ad_converter,R16
	.dbline 4484
; 	   RAW_original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream7);
	lds R16,_RAW_original_bitstream7
	xcall _Original_Bitstream_Conversion
	sts _RAW_original_bitstream,R16
	.dbline 4485
; 	   RAW_copyright = Copyright_Conversion(RAW_copyright7);
	lds R16,_RAW_copyright7
	xcall _Copyright_Conversion
	sts _RAW_copyright,R16
	.dbline 4486
; 	   RAW_DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter7);
	lds R16,_RAW_DC_highpass_filter7
	xcall _DC_Highpass_Filter_Conversion
	sts _RAW_DC_highpass_filter,R16
	.dbline 4487
; 	   RAW_bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter7);
	lds R16,_RAW_bandwidth_lowpass_filter7
	xcall _Bandwidth_Lowpass_Filter_Conversion
	sts _RAW_bandwidth_lowpass_filter,R16
	.dbline 4488
; 	   RAW_LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter7);
	lds R16,_RAW_LFE_lowpass_filter7
	xcall _LFE_Lowpass_Filter_Conversion
	sts _RAW_LFE_lowpass_filter,R16
	.dbline 4489
; 	   RAW_surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn7);
	lds R16,_RAW_surround_3db_attn7
	xcall _Surround_3db_Attn_Conversion
	sts _RAW_surround_3db_attn,R16
	.dbline 4490
; 	   RAW_surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift7);
	lds R16,_RAW_surround_90_phase_shift7
	xcall _Surround_Phase_Shift_Conversion
	sts _RAW_surround_90_phase_shift,R16
	.dbline 4491
; 	   if (RAW_dynamic_range_gain_exist7 != 0)
	lds R2,_RAW_dynamic_range_gain_exist7
	tst R2
	breq L1492
	.dbline 4492
; 	   	  RAW_dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain7);
	lds R16,_RAW_dynamic_range_gain7
	xcall _Dynamic_Range_Gain_Conversion
	sts _RAW_dynamic_range_gain,R16
	xjmp L1493
L1492:
	.dbline 4494
; 	   else
; 	   	  RAW_dynamic_range_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _RAW_dynamic_range_gain,R24
L1493:
	.dbline 4496
; 		  
; 	   if (RAW_compression_gain_exist7 != 0)
	lds R2,_RAW_compression_gain_exist7
	tst R2
	breq L1494
	.dbline 4497
; 	   	  RAW_compression_gain = Compression_Gain_Conversion(RAW_compression_gain7);
	lds R16,_RAW_compression_gain7
	xcall _Compression_Gain_Conversion
	sts _RAW_compression_gain,R16
	xjmp L1491
L1494:
	.dbline 4499
; 	   else
; 	   	  RAW_compression_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _RAW_compression_gain,R24
	.dbline 4500
; 	   }
	xjmp L1491
L1490:
	.dbline 4501
; 	else{
	.dbline 4502
; 	   RAW_dolby_surround_ex = NOT_AVAILABLE;
	ldi R24,255
	sts _RAW_dolby_surround_ex,R24
	.dbline 4503
; 	   RAW_dolby_headphone = NOT_AVAILABLE;
	sts _RAW_dolby_headphone,R24
	.dbline 4504
; 	   RAW_ad_converter = NOT_AVAILABLE;
	sts _RAW_ad_converter,R24
	.dbline 4505
; 	   RAW_original_bitstream = NOT_AVAILABLE;
	sts _RAW_original_bitstream,R24
	.dbline 4506
; 	   RAW_copyright = NOT_AVAILABLE;
	sts _RAW_copyright,R24
	.dbline 4507
; 	   RAW_DC_highpass_filter = NOT_AVAILABLE;
	sts _RAW_DC_highpass_filter,R24
	.dbline 4508
; 	   RAW_bandwidth_lowpass_filter = NOT_AVAILABLE;
	sts _RAW_bandwidth_lowpass_filter,R24
	.dbline 4509
; 	   RAW_LFE_lowpass_filter = NOT_AVAILABLE;
	sts _RAW_LFE_lowpass_filter,R24
	.dbline 4510
; 	   RAW_surround_3db_attn = NOT_AVAILABLE;
	sts _RAW_surround_3db_attn,R24
	.dbline 4511
; 	   RAW_surround_90_phase_shift = NOT_AVAILABLE;
	sts _RAW_surround_90_phase_shift,R24
	.dbline 4512
; 	   RAW_dynamic_range_gain = NOT_AVAILABLE;
	sts _RAW_dynamic_range_gain,R24
	.dbline 4513
; 	   RAW_compression_gain = NOT_AVAILABLE;
	sts _RAW_compression_gain,R24
	.dbline 4514
; 	   }
L1491:
	.dbline 4516
; 	   
; 	if (RAW_audio_production_info7 != 0){
	lds R2,_RAW_audio_production_info7
	tst R2
	breq L1496
	.dbline 4516
	.dbline 4517
; 	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level7);
	lds R16,_RAW_DD_mix_level7
	xcall _Dolby_MixLevel_Conversion
	sts _mixlevel,R16
	.dbline 4518
; 	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type7);
	lds R16,_RAW_DD_room_type7
	xcall _Dolby_RoomType_Conversion
	sts _room_type,R16
	.dbline 4519
; 	   }
	xjmp L1497
L1496:
	.dbline 4520
; 	else{
	.dbline 4521
; 	   mixlevel = NOT_AVAILABLE;
	ldi R24,255
	sts _mixlevel,R24
	.dbline 4522
; 	   room_type = NOT_AVAILABLE;
	sts _room_type,R24
	.dbline 4523
; 	   }
L1497:
	.dbline 4524
; 	}
L1486:
	.dbline 4525
;  if (ProgramNumber == NO8){
	lds R24,_ProgramNumber
	cpi R24,56
	breq X71
	xjmp L1498
X71:
	.dbline 4525
	.dbline 4526
;  	Dolby_Dialogue_Normalization_Conversion8();
	xcall _Dolby_Dialogue_Normalization_Conversion8
	.dbline 4527
; 	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel8);
	lds R16,_RAW_center_mixlevel8
	xcall _Center_Mixlevel_Conversion
	sts _center_mixlevel,R16
	.dbline 4528
; 	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel8);
	lds R16,_RAW_surround_mixlevel8
	xcall _Surround_Mixlevel_Conversion
	sts _surround_mixlevel,R16
	.dbline 4529
; 	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode8);
	lds R16,_RAW_dolby_bitstream_mode8
	xcall _Dolby_Bitstream_Conversion
	sts _dolby_bitstream_mode,R16
	.dbline 4530
; 	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode8);
	lds R16,_RAW_dolby_surround_mode8
	xcall _Dolby_Surround_Conversion
	sts _dolby_surround_mode,R16
	.dbline 4531
; 	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation8);
	lds R16,_RAW_rf_overmodulation8
	xcall _RF_Overmodulation_Conversion
	sts _rf_overmodulation,R16
	.dbline 4532
; 	begin_gain = Begin_Gain_Conversion(RAW_begin_gain8_1, RAW_begin_gain8_2);
	lds R18,_RAW_begin_gain8_2
	lds R16,_RAW_begin_gain8_1
	xcall _Begin_Gain_Conversion
	sts _begin_gain+1,R17
	sts _begin_gain,R16
	.dbline 4533
; 	end_gain = End_Gain_Conversion(RAW_end_gain8_1, RAW_end_gain8_2);
	lds R18,_RAW_end_gain8_2
	lds R16,_RAW_end_gain8_1
	xcall _End_Gain_Conversion
	sts _end_gain+1,R17
	sts _end_gain,R16
	.dbline 4535
; 	
; 	if (RAW_extra_bitstream_mode1_8 != 0){
	lds R2,_RAW_extra_bitstream_mode1_8
	tst R2
	breq L1500
	.dbline 4535
	.dbline 4536
; 	   RAW_DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix8);
	lds R16,_RAW_DD_lt_rt_surround_mix8
	xcall _Dolby_Lt_Rt_Surround_Conversion
	sts _RAW_DD_lt_rt_surround_mix,R16
	.dbline 4537
; 	   RAW_DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix8);
	lds R16,_RAW_DD_lt_rt_center_mix8
	xcall _Dolby_Lt_Rt_Center_Conversion
	sts _RAW_DD_lt_rt_center_mix,R16
	.dbline 4538
; 	   RAW_DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix8);
	lds R16,_RAW_DD_stereo_downmix8
	xcall _Dolby_Stereo_Downmix_Conversion
	sts _RAW_DD_stereo_downmix,R16
	.dbline 4539
; 	   RAW_DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix8);
	lds R16,_RAW_DD_lo_ro_center_mix8
	xcall _Dolby_Lo_Ro_Center_Conversion
	sts _RAW_DD_lo_ro_center_mix,R16
	.dbline 4540
; 	   RAW_DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix8);
	lds R16,_RAW_DD_lo_ro_surround_mix8
	xcall _Dolby_Lo_Ro_Surround_Conversion
	sts _RAW_DD_lo_ro_surround_mix,R16
	.dbline 4541
; 	   }
	xjmp L1501
L1500:
	.dbline 4542
; 	else{
	.dbline 4543
; 	   RAW_DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _RAW_DD_lt_rt_surround_mix,R24
	.dbline 4544
; 	   RAW_DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _RAW_DD_lt_rt_center_mix,R24
	.dbline 4545
; 	   RAW_DD_stereo_downmix = NOT_AVAILABLE;
	sts _RAW_DD_stereo_downmix,R24
	.dbline 4546
; 	   RAW_DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _RAW_DD_lo_ro_center_mix,R24
	.dbline 4547
; 	   RAW_DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _RAW_DD_lo_ro_surround_mix,R24
	.dbline 4548
; 	   }
L1501:
	.dbline 4550
; 	   
; 	if (RAW_extra_bitstream_mode2_8 != 0){
	lds R2,_RAW_extra_bitstream_mode2_8
	tst R2
	brne X72
	xjmp L1502
X72:
	.dbline 4550
	.dbline 4551
; 	   RAW_dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex8);
	lds R16,_RAW_dolby_surround_ex8
	xcall _Dolby_Surround_Ex_Conversion
	sts _RAW_dolby_surround_ex,R16
	.dbline 4552
; 	   RAW_dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone8);
	lds R16,_RAW_dolby_headphone8
	xcall _Dolby_Headphone_Conversion
	sts _RAW_dolby_headphone,R16
	.dbline 4553
; 	   RAW_ad_converter = AD_Converter_Conversion(RAW_ad_converter8);
	lds R16,_RAW_ad_converter8
	xcall _AD_Converter_Conversion
	sts _RAW_ad_converter,R16
	.dbline 4554
; 	   RAW_original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream8);
	lds R16,_RAW_original_bitstream8
	xcall _Original_Bitstream_Conversion
	sts _RAW_original_bitstream,R16
	.dbline 4555
; 	   RAW_copyright = Copyright_Conversion(RAW_copyright8);
	lds R16,_RAW_copyright8
	xcall _Copyright_Conversion
	sts _RAW_copyright,R16
	.dbline 4556
; 	   RAW_DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter8);
	lds R16,_RAW_DC_highpass_filter8
	xcall _DC_Highpass_Filter_Conversion
	sts _RAW_DC_highpass_filter,R16
	.dbline 4557
; 	   RAW_bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter8);
	lds R16,_RAW_bandwidth_lowpass_filter8
	xcall _Bandwidth_Lowpass_Filter_Conversion
	sts _RAW_bandwidth_lowpass_filter,R16
	.dbline 4558
; 	   RAW_LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter8);
	lds R16,_RAW_LFE_lowpass_filter8
	xcall _LFE_Lowpass_Filter_Conversion
	sts _RAW_LFE_lowpass_filter,R16
	.dbline 4559
; 	   RAW_surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn8);
	lds R16,_RAW_surround_3db_attn8
	xcall _Surround_3db_Attn_Conversion
	sts _RAW_surround_3db_attn,R16
	.dbline 4560
; 	   RAW_surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift8);
	lds R16,_RAW_surround_90_phase_shift8
	xcall _Surround_Phase_Shift_Conversion
	sts _RAW_surround_90_phase_shift,R16
	.dbline 4561
; 	   if (RAW_dynamic_range_gain_exist8 != 0)
	lds R2,_RAW_dynamic_range_gain_exist8
	tst R2
	breq L1504
	.dbline 4562
; 	   	  RAW_dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain8);
	lds R16,_RAW_dynamic_range_gain8
	xcall _Dynamic_Range_Gain_Conversion
	sts _RAW_dynamic_range_gain,R16
	xjmp L1505
L1504:
	.dbline 4564
; 	   else
; 	   	  RAW_dynamic_range_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _RAW_dynamic_range_gain,R24
L1505:
	.dbline 4566
; 		  
; 	   if (RAW_compression_gain_exist8 != 0)
	lds R2,_RAW_compression_gain_exist8
	tst R2
	breq L1506
	.dbline 4567
; 	   	  RAW_compression_gain = Compression_Gain_Conversion(RAW_compression_gain8);
	lds R16,_RAW_compression_gain8
	xcall _Compression_Gain_Conversion
	sts _RAW_compression_gain,R16
	xjmp L1503
L1506:
	.dbline 4569
; 	   else
; 	   	  RAW_compression_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _RAW_compression_gain,R24
	.dbline 4570
; 	   }
	xjmp L1503
L1502:
	.dbline 4571
; 	else{
	.dbline 4572
; 	   RAW_dolby_surround_ex = NOT_AVAILABLE;
	ldi R24,255
	sts _RAW_dolby_surround_ex,R24
	.dbline 4573
; 	   RAW_dolby_headphone = NOT_AVAILABLE;
	sts _RAW_dolby_headphone,R24
	.dbline 4574
; 	   RAW_ad_converter = NOT_AVAILABLE;
	sts _RAW_ad_converter,R24
	.dbline 4575
; 	   RAW_original_bitstream = NOT_AVAILABLE;
	sts _RAW_original_bitstream,R24
	.dbline 4576
; 	   RAW_copyright = NOT_AVAILABLE;
	sts _RAW_copyright,R24
	.dbline 4577
; 	   RAW_DC_highpass_filter = NOT_AVAILABLE;
	sts _RAW_DC_highpass_filter,R24
	.dbline 4578
; 	   RAW_bandwidth_lowpass_filter = NOT_AVAILABLE;
	sts _RAW_bandwidth_lowpass_filter,R24
	.dbline 4579
; 	   RAW_LFE_lowpass_filter = NOT_AVAILABLE;
	sts _RAW_LFE_lowpass_filter,R24
	.dbline 4580
; 	   RAW_surround_3db_attn = NOT_AVAILABLE;
	sts _RAW_surround_3db_attn,R24
	.dbline 4581
; 	   RAW_surround_90_phase_shift = NOT_AVAILABLE;
	sts _RAW_surround_90_phase_shift,R24
	.dbline 4582
; 	   RAW_dynamic_range_gain = NOT_AVAILABLE;
	sts _RAW_dynamic_range_gain,R24
	.dbline 4583
; 	   RAW_compression_gain = NOT_AVAILABLE;
	sts _RAW_compression_gain,R24
	.dbline 4584
; 	   }
L1503:
	.dbline 4585
; 	if (RAW_audio_production_info8 != 0){
	lds R2,_RAW_audio_production_info8
	tst R2
	breq L1508
	.dbline 4585
	.dbline 4586
; 	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level8);
	lds R16,_RAW_DD_mix_level8
	xcall _Dolby_MixLevel_Conversion
	sts _mixlevel,R16
	.dbline 4587
; 	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type8);
	lds R16,_RAW_DD_room_type8
	xcall _Dolby_RoomType_Conversion
	sts _room_type,R16
	.dbline 4588
; 	   }
	xjmp L1509
L1508:
	.dbline 4589
; 	else{
	.dbline 4590
; 	   mixlevel = NOT_AVAILABLE;
	ldi R24,255
	sts _mixlevel,R24
	.dbline 4591
; 	   room_type = NOT_AVAILABLE;
	sts _room_type,R24
	.dbline 4592
; 	   }
L1509:
	.dbline 4593
L1498:
	.dbline -2
L1413:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Bitstream_Format_Conversion _Dolby_Bitstream_Format_Conversion fV
;           data -> R20
	.even
_Dolby_Bitstream_Format_Conversion::
	xcall push_gset1
	.dbline -1
	.dbline 4600
; 	}
;  
; }
; /****************************************************************/
; // format =  1 (PCM), 2 (Dolby Digital), 3 (Dolby E)
; /****************************************************************/
; void Dolby_Bitstream_Format_Conversion(void)
; {
	.dbline 4603
;  unsigned char data;
;  
;  if (mode != MODE4){
	lds R24,_mode
	cpi R24,4
	brne X77
	xjmp L1511
X77:
	.dbline 4603
	.dbline 4604
; 	if (lock_status == 0)
	lds R2,_lock_status
	tst R2
	brne L1513
	.dbline 4605
; 	   Dformat = 0;
	clr R2
	sts _Dformat,R2
	xjmp L1514
L1513:
	.dbline 4606
; 	else{
	.dbline 4607
; 	  switch(RAW_bitstream_format){
	lds R20,_RAW_bitstream_format
	clr R21
	cpi R20,48
	ldi R30,0
	cpc R21,R30
	breq L1521
	ldi R24,48
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brlt L1526
L1525:
	cpi R20,16
	ldi R30,0
	cpc R21,R30
	breq L1519
	ldi R24,16
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brlt L1528
L1527:
	cpi R20,0
	cpc R20,R21
	breq L1518
X73:
	xjmp L1515
L1528:
	cpi R20,32
	ldi R30,0
	cpc R21,R30
	breq L1520
	xjmp L1515
L1526:
	cpi R20,80
	ldi R30,0
	cpc R21,R30
	breq L1523
	ldi R24,80
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brlt L1530
L1529:
	cpi R20,64
	ldi R30,0
	cpc R21,R30
	breq L1522
	xjmp L1515
L1530:
	cpi R20,96
	ldi R30,0
	cpc R21,R30
	breq L1524
	xjmp L1515
X74:
	.dbline 4607
L1518:
	.dbline 4609
;  	  	 case 0:					  //Dolby Digital 32 bit
; 	  	   Dformat = 2;			  
	ldi R24,2
	sts _Dformat,R24
	.dbline 4610
; 		   break;
	xjmp L1516
L1519:
	.dbline 4612
; 	  	 case 0x10:					  //Dolby D 16-bit ch 1
; 	   	   Dformat = 2;			  
	ldi R24,2
	sts _Dformat,R24
	.dbline 4613
; 		   break;
	xjmp L1516
L1520:
	.dbline 4615
; 	  	 case 0x20:					  //Dolby D 16-bit ch 2
; 	  	   Dformat = 2;			  
	ldi R24,2
	sts _Dformat,R24
	.dbline 4616
; 		   break;
	xjmp L1516
L1521:
	.dbline 4618
; 	  	 case 0x30:					  //Dolby D 16-bit ch 1 & 2
; 	  	   Dformat = 2;			  
	ldi R24,2
	sts _Dformat,R24
	.dbline 4619
; 		   break;
	xjmp L1516
L1522:
	.dbline 4621
; 	  	 case 0x40:					  //Dolby E 24-bit 
; 	  	   Dformat = 3;
	ldi R24,3
	sts _Dformat,R24
	.dbline 4622
; 		   break;
	xjmp L1516
L1523:
	.dbline 4624
; 	  	 case 0x50:					  //Dolby E 20-bit 
; 	  	   Dformat = 3;
	ldi R24,3
	sts _Dformat,R24
	.dbline 4625
; 		   break;
	xjmp L1516
L1524:
	.dbline 4627
; 	   	 case 0x60:					  //Dolby E 16-bit 
; 	  	   Dformat = 3;
	ldi R24,3
	sts _Dformat,R24
	.dbline 4628
; 		   break;
	xjmp L1516
L1515:
	.dbline 4630
; 	  	 default:				  	  //PCM
; 	  	   Dformat = 1;
	ldi R24,1
	sts _Dformat,R24
	.dbline 4631
; 		   }
L1516:
	.dbline 4632
; 	 	}
L1514:
	.dbline 4633
; 	}
L1511:
	.dbline 4635
; 	
;  if (mode == MODE4){
	lds R24,_mode
	cpi R24,4
	breq X78
	xjmp L1531
X78:
	.dbline 4635
	.dbline 4636
; 	data = INVERT_DATA(Adata);
	lds R16,_Adata
	xcall _INVERT_DATA
	mov R20,R16
	.dbline 4637
; 	if (input != NO4){
	lds R24,_input
	cpi R24,52
	breq L1533
	.dbline 4637
	.dbline 4638
; 	   if ((data & 0x07) == 0)
	mov R24,R20
	andi R24,7
	brne L1535
	.dbline 4639
; 	   	  Dformat = 0;	   //No Lock
	clr R2
	sts _Dformat,R2
	xjmp L1534
L1535:
	.dbline 4641
; 	   else
; 	   	  Dformat = 1;	   //PCM
	ldi R24,1
	sts _Dformat,R24
	.dbline 4642
; 	   }
	xjmp L1534
L1533:
	.dbline 4643
; 	else{
	.dbline 4644
; 	   if (lock_status == 0)
	lds R2,_lock_status
	tst R2
	brne L1537
	.dbline 4645
; 	   	Dformat = 0;
	clr R2
	sts _Dformat,R2
	xjmp L1538
L1537:
	.dbline 4646
; 	   else{
	.dbline 4647
; 	    switch(RAW_bitstream_format){
	lds R20,_RAW_bitstream_format
	clr R21
	cpi R20,48
	ldi R30,0
	cpc R21,R30
	breq L1545
	ldi R24,48
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brlt L1550
L1549:
	cpi R20,16
	ldi R30,0
	cpc R21,R30
	breq L1543
	ldi R24,16
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brlt L1552
L1551:
	cpi R20,0
	cpc R20,R21
	breq L1542
X75:
	xjmp L1539
L1552:
	cpi R20,32
	ldi R30,0
	cpc R21,R30
	breq L1544
	xjmp L1539
L1550:
	cpi R20,80
	ldi R30,0
	cpc R21,R30
	breq L1547
	ldi R24,80
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brlt L1554
L1553:
	cpi R20,64
	ldi R30,0
	cpc R21,R30
	breq L1546
	xjmp L1539
L1554:
	cpi R20,96
	ldi R30,0
	cpc R21,R30
	breq L1548
	xjmp L1539
X76:
	.dbline 4647
L1542:
	.dbline 4649
;  	  	 case 0:					  //Dolby Digital
; 	  	   Dformat = 2;			  
	ldi R24,2
	sts _Dformat,R24
	.dbline 4650
; 		   break;
	xjmp L1540
L1543:
	.dbline 4652
; 	  	 case 0x10:					  //Dolby D 16-bit ch 1
; 	   	   Dformat = 2;			  
	ldi R24,2
	sts _Dformat,R24
	.dbline 4653
; 		   break;
	xjmp L1540
L1544:
	.dbline 4655
; 	  	 case 0x20:					  //Dolby D 16-bit ch 2
; 	  	   Dformat = 2;			  
	ldi R24,2
	sts _Dformat,R24
	.dbline 4656
; 		   break;
	xjmp L1540
L1545:
	.dbline 4658
; 	  	 case 0x30:					  //Dolby D 16-bit ch 1 & 2
; 	  	   Dformat = 2;			  
	ldi R24,2
	sts _Dformat,R24
	.dbline 4659
; 		   break;
	xjmp L1540
L1546:
	.dbline 4661
; 	  	 case 0x40:					  //Dolby E 24-bit 
; 	  	   Dformat = 3;
	ldi R24,3
	sts _Dformat,R24
	.dbline 4662
; 		   break;
	xjmp L1540
L1547:
	.dbline 4664
; 	  	 case 0x50:					  //Dolby E 20-bit 
; 	  	   Dformat = 3;
	ldi R24,3
	sts _Dformat,R24
	.dbline 4665
; 		   break;
	xjmp L1540
L1548:
	.dbline 4667
; 	   	 case 0x60:					  //Dolby E 16-bit 
; 	  	   Dformat = 3;
	ldi R24,3
	sts _Dformat,R24
	.dbline 4668
; 		   break;
	xjmp L1540
L1539:
	.dbline 4670
; 	  	 default:				  	  //PCM
; 	  	   Dformat = 1;
	ldi R24,1
	sts _Dformat,R24
	.dbline 4671
; 		   }
L1540:
	.dbline 4672
; 		 }
L1538:
	.dbline 4673
; 	   }
L1534:
	.dbline 4674
L1531:
	.dbline -2
L1510:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r data 20 c
	.dbend
	.dbfunc e Dolby_Frame_Rate_Conversion _Dolby_Frame_Rate_Conversion fV
	.even
_Dolby_Frame_Rate_Conversion::
	.dbline -1
	.dbline 4678
; 	}
; }
; /****************************************************************/
; void Dolby_Frame_Rate_Conversion(void)
; {
	.dbline 4680
;  //if (update_dolby_frame_rate == YES){
;  	if(Dformat == 3)	
	lds R24,_Dformat
	cpi R24,3
	brne L1556
	.dbline 4681
; 	  frame_rate = RAW_dolby_frame_rate;
	lds R2,_RAW_dolby_frame_rate
	sts _frame_rate,R2
	xjmp L1557
L1556:
	.dbline 4683
	ldi R24,255
	sts _frame_rate,R24
L1557:
	.dbline -2
L1555:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Program_Configuration_Conversion _Dolby_Program_Configuration_Conversion fV
	.even
_Dolby_Program_Configuration_Conversion::
	.dbline -1
	.dbline 4706
	.dbline 4708
	lds R24,_Dformat
	cpi R24,3
	brne L1559
	.dbline 4708
	.dbline 4709
	lds R2,_RAW_program_configuration
	sts _configuration,R2
	.dbline 4711
L1559:
	.dbline -2
L1558:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Digital_Program_Configuration_Conversion _Dolby_Digital_Program_Configuration_Conversion fV
	.even
_Dolby_Digital_Program_Configuration_Conversion::
	.dbline -1
	.dbline 4716
; 	else
; 	  frame_rate = 255;
; 	  
; 	  /*switch(RAW_dolby_frame_rate){
;  	  	   case 0:					  //Non Dolby E
; 	  	   	break;
; 	  	   case 1:					  //NTSC film 23.98
; 	  	    break;
; 	  	   case 2:					  //film 24.00
; 	  	    break;
; 	  	   case 3:					  //PAL 25.00
; 	  	    break;
; 	  	   case 4:					  //NTSC 29.97
; 	  	    break;
; 	  	   default:				  	  //Other 30.00
; 	  	    NOP();
; 		    }
; 	}
;    //update_dolby_frame_rate = NO;
;    //}*/
; 
; }
; /****************************************************************/
; void Dolby_Program_Configuration_Conversion(void)
; {
;  //if (update_program_configuration == YES){
; 	if (Dformat == 3){
; 	   configuration = RAW_program_configuration;
; 	   //update_program_configuration = NO;
; 	   }
; 	//}
; }
; /****************************************************************/
; void Dolby_Digital_Program_Configuration_Conversion(void)
; {
	.dbline 4718
;  //if (update_DD_program_configuration == YES){
;  	if (Dformat == 2){	// aslong as it is Dolby Digital
	lds R24,_Dformat
	cpi R24,2
	breq X81
	xjmp L1562
X81:
	.dbline 4718
	.dbline 4719
;  		switch(RAW_DD_program_configuration){
	lds R16,_RAW_DD_program_configuration
	clr R17
	cpi R16,96
	ldi R30,0
	cpc R17,R30
	breq L1570
	ldi R24,96
	ldi R25,0
	cp R24,R16
	cpc R25,R17
	brlt L1585
L1584:
	cpi R16,32
	ldi R30,0
	cpc R17,R30
	breq L1568
	ldi R24,32
	ldi R25,0
	cp R24,R16
	cpc R25,R17
	brlt L1587
L1586:
	cpi R16,0
	cpc R16,R17
	breq L1567
X79:
	xjmp L1564
L1587:
	cpi R16,64
	ldi R30,0
	cpc R17,R30
	breq L1569
	xjmp L1564
L1585:
	cpi R16,160
	ldi R30,0
	cpc R17,R30
	breq L1576
	ldi R24,160
	ldi R25,0
	cp R24,R16
	cpc R25,R17
	brlt L1589
L1588:
	cpi R16,128
	ldi R30,0
	cpc R17,R30
	breq L1573
	xjmp L1564
L1589:
	cpi R16,192
	ldi R30,0
	cpc R17,R30
	breq L1579
	xjmp L1564
X80:
	.dbline 4719
L1567:
	.dbline 4721
;  	  	   case 0x00:					  //1+1
; 	  	   		configuration = 0;
	clr R2
	sts _configuration,R2
	.dbline 4722
; 				break;
	xjmp L1565
L1568:
	.dbline 4724
; 	  	   case 0x20:					  //1/0
; 	       		configuration = 1;
	ldi R24,1
	sts _configuration,R24
	.dbline 4725
; 				break;
	xjmp L1565
L1569:
	.dbline 4727
; 	  	   case 0x40:					  //2/0
; 	  	   		configuration = 2;
	ldi R24,2
	sts _configuration,R24
	.dbline 4728
; 				break;
	xjmp L1565
L1570:
	.dbline 4730
; 	  	   case 0x60:					  //3/0
; 	  	   		configuration = 3;
	ldi R24,3
	sts _configuration,R24
	.dbline 4731
; 				if (RAW_LFE_configuration != 0)
	lds R2,_RAW_LFE_configuration
	tst R2
	breq L1565
	.dbline 4732
;   				   configuration = 12;
	ldi R24,12
	sts _configuration,R24
	.dbline 4733
; 				break;
	xjmp L1565
L1573:
	.dbline 4735
; 	  	   case 0x80:					  //2/1
; 	  	   		configuration = 4;
	ldi R24,4
	sts _configuration,R24
	.dbline 4736
; 				if (RAW_LFE_configuration != 0)
	lds R2,_RAW_LFE_configuration
	tst R2
	breq L1565
	.dbline 4737
;   				   configuration = 11;
	ldi R24,11
	sts _configuration,R24
	.dbline 4738
; 				break;
	xjmp L1565
L1576:
	.dbline 4740
; 	  	   case 0xA0:					  //3/1
; 	  	   		configuration = 5;
	ldi R24,5
	sts _configuration,R24
	.dbline 4741
; 				if (RAW_LFE_configuration != 0)
	lds R2,_RAW_LFE_configuration
	tst R2
	breq L1565
	.dbline 4742
;   				   configuration = 10;
	ldi R24,10
	sts _configuration,R24
	.dbline 4743
; 				break;
	xjmp L1565
L1579:
	.dbline 4745
; 	  	   case 0xC0:					  //2/2
; 	  	   		configuration = 6;
	ldi R24,6
	sts _configuration,R24
	.dbline 4746
; 				if (RAW_LFE_configuration != 0)
	lds R2,_RAW_LFE_configuration
	tst R2
	breq L1565
	.dbline 4747
;   				   configuration = 9;
	ldi R24,9
	sts _configuration,R24
	.dbline 4748
; 				break;
	xjmp L1565
L1564:
	.dbline 4750
; 	  	   default:				  		  //3/2
; 	  	   		configuration = 7;
	ldi R24,7
	sts _configuration,R24
	.dbline 4751
; 				if (RAW_LFE_configuration != 0)
	lds R2,_RAW_LFE_configuration
	tst R2
	breq L1582
	.dbline 4752
; 				   configuration = 8;
	ldi R24,8
	sts _configuration,R24
L1582:
	.dbline 4753
; 				}
L1565:
	.dbline 4757
L1562:
	.dbline -2
L1561:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Digital_Data_Rate_Conversion _Dolby_Digital_Data_Rate_Conversion fV
	.even
_Dolby_Digital_Data_Rate_Conversion::
	.dbline -1
	.dbline 4761
; 	   		//}
;        //update_DD_program_configuration = NO;
; 	   //update_LFE_configuration = NO;
; 	   }
; }
; /****************************************************************/
; void Dolby_Digital_Data_Rate_Conversion(void)
; {
	.dbline 4762
;  if (Dformat == 2)
	lds R24,_Dformat
	cpi R24,2
	brne L1591
	.dbline 4763
;  	data_rate = RAW_dolby_digital_data_rate;
	lds R2,_RAW_dolby_digital_data_rate
	sts _data_rate,R2
	xjmp L1592
L1591:
	.dbline 4765
	ldi R24,255
	sts _data_rate,R24
L1592:
	.dbline -2
L1590:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Dialogue_Normalization_Conversion1 _Dolby_Dialogue_Normalization_Conversion1 fV
	.even
_Dolby_Dialogue_Normalization_Conversion1::
	.dbline -1
	.dbline 4819
;  else
;  	data_rate = 255;
; 	
;  /*if (audio_mode != 2){			//aslong as it is not Dolby E
;  	switch(RAW_dolby_digital_data_rate){
;  	  case 0:					  //32 kbps
; 	  	   break;
; 	  case 1:					  //40 kbps
; 	  	   break;
; 	  case 2:					  //48
; 	  	   break;
; 	  case 3:					  //56
; 	  	   break;
; 	  case 4:					  //64
; 	  	   break;
; 	  case 5:					  //80
; 	  	   break;
; 	  case 6:					  //96 kbps
; 	  	   break;
; 	  case 7:					  //112
; 	  	   break;
; 	  case 8:					  //128
; 	  	   break;
; 	  case 9:					  //160
; 	  	   break;
; 	  case 10:					  //192
; 	  	   break;
; 	  case 11:					  //224
; 	  	   break;
; 	  case 12:					  //256
; 	  	   break;
; 	  case 13:					  //320
; 	  	   break;
; 	  case 14:					  //384
; 	  	   break;
; 	  case 15:					  //448
; 	  	   break;
; 	  case 16:					  //512
; 	  	   break;
; 	  case 17:					  //576
; 	  	   break;
; 	   case 18:					  //640
; 	  	   break;
; 	  default:				  	  //NOT SPECIFIED
; 	  	   NOP();
; 		   }
; 
; 	if (update_dolby_digital_data_rate == YES){
;  	   update_dolby_digital_data_rate = NO;
; 	   //update_lcd = YES;
; 	   }*/
; 
; }
; /****************************************************************/
; void Dolby_Dialogue_Normalization_Conversion1(void)
; {
	.dbline 4821
;  	//if (update_dialogue_normalization1 == YES){
;  	   dialnorm1 = RAW_DD_dialogue_normalization1;
	lds R2,_RAW_DD_dialogue_normalization1
	sts _dialnorm1,R2
	.dbline 4822
; 	   dialnorm = dialnorm1;
	sts _dialnorm,R2
	.dbline -2
L1593:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Dialogue_Normalization_Conversion2 _Dolby_Dialogue_Normalization_Conversion2 fV
	.even
_Dolby_Dialogue_Normalization_Conversion2::
	.dbline -1
	.dbline 4829
; 	   //update_dialogue_normalization1 = NO;
; 	   //}
; 
; }
; /****************************************************************/
; void Dolby_Dialogue_Normalization_Conversion2(void)
; {
	.dbline 4831
;  	//if (update_dialogue_normalization2 == YES){
;  	   dialnorm2 = RAW_DD_dialogue_normalization2;
	lds R2,_RAW_DD_dialogue_normalization2
	sts _dialnorm2,R2
	.dbline 4832
; 	   dialnorm = dialnorm2;
	sts _dialnorm,R2
	.dbline -2
L1594:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Dialogue_Normalization_Conversion3 _Dolby_Dialogue_Normalization_Conversion3 fV
	.even
_Dolby_Dialogue_Normalization_Conversion3::
	.dbline -1
	.dbline 4838
; 	   //update_dialogue_normalization2 = NO;
; 	   //}
; 
; }/****************************************************************/
; void Dolby_Dialogue_Normalization_Conversion3(void)
; {
	.dbline 4840
;  	//if (update_dialogue_normalization3 == YES){
;  	   dialnorm3 = RAW_DD_dialogue_normalization3;
	lds R2,_RAW_DD_dialogue_normalization3
	sts _dialnorm3,R2
	.dbline 4841
; 	   dialnorm = dialnorm3;
	sts _dialnorm,R2
	.dbline -2
L1595:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Dialogue_Normalization_Conversion4 _Dolby_Dialogue_Normalization_Conversion4 fV
	.even
_Dolby_Dialogue_Normalization_Conversion4::
	.dbline -1
	.dbline 4847
; 	   //update_dialogue_normalization3 = NO;
; 	   //}
; 
; }/****************************************************************/
; void Dolby_Dialogue_Normalization_Conversion4(void)
; {
	.dbline 4849
;  	//if (update_dialogue_normalization4 == YES){
;  	   dialnorm4 = RAW_DD_dialogue_normalization4;
	lds R2,_RAW_DD_dialogue_normalization4
	sts _dialnorm4,R2
	.dbline 4850
; 	   dialnorm = dialnorm4;
	sts _dialnorm,R2
	.dbline -2
L1596:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Dialogue_Normalization_Conversion5 _Dolby_Dialogue_Normalization_Conversion5 fV
	.even
_Dolby_Dialogue_Normalization_Conversion5::
	.dbline -1
	.dbline 4856
; 	   //update_dialogue_normalization4 = NO;
; 	   //}
; 
; }/****************************************************************/
; void Dolby_Dialogue_Normalization_Conversion5(void)
; {
	.dbline 4858
;  	//if (update_dialogue_normalization5 == YES){
;  	   dialnorm5 = RAW_DD_dialogue_normalization5;
	lds R2,_RAW_DD_dialogue_normalization5
	sts _dialnorm5,R2
	.dbline 4859
; 	   dialnorm = dialnorm5;
	sts _dialnorm,R2
	.dbline -2
L1597:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Dialogue_Normalization_Conversion6 _Dolby_Dialogue_Normalization_Conversion6 fV
	.even
_Dolby_Dialogue_Normalization_Conversion6::
	.dbline -1
	.dbline 4865
; 	   //update_dialogue_normalization5 = NO;
; 	   //}
; 
; }/****************************************************************/
; void Dolby_Dialogue_Normalization_Conversion6(void)
; {
	.dbline 4867
;  	//if (update_dialogue_normalization6 == YES){
;  	   dialnorm6 = RAW_DD_dialogue_normalization6;
	lds R2,_RAW_DD_dialogue_normalization6
	sts _dialnorm6,R2
	.dbline 4868
; 	   dialnorm = dialnorm6;
	sts _dialnorm,R2
	.dbline -2
L1598:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Dialogue_Normalization_Conversion7 _Dolby_Dialogue_Normalization_Conversion7 fV
	.even
_Dolby_Dialogue_Normalization_Conversion7::
	.dbline -1
	.dbline 4874
; 	   //update_dialogue_normalization6 = NO;
; 	   //}
; 
; }/****************************************************************/
; void Dolby_Dialogue_Normalization_Conversion7(void)
; {
	.dbline 4876
;  	//if (update_dialogue_normalization7 == YES){
;  	   dialnorm7 = RAW_DD_dialogue_normalization7;
	lds R2,_RAW_DD_dialogue_normalization7
	sts _dialnorm7,R2
	.dbline 4877
; 	   dialnorm = dialnorm7;
	sts _dialnorm,R2
	.dbline -2
L1599:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Dialogue_Normalization_Conversion8 _Dolby_Dialogue_Normalization_Conversion8 fV
	.even
_Dolby_Dialogue_Normalization_Conversion8::
	.dbline -1
	.dbline 4883
; 	   //update_dialogue_normalization7 = NO;
; 	   //}
; 
; }/****************************************************************/
; void Dolby_Dialogue_Normalization_Conversion8(void)
; {
	.dbline 4885
;  	//if (update_dialogue_normalization8 == YES){
;  	   dialnorm8 = RAW_DD_dialogue_normalization8;
	lds R2,_RAW_DD_dialogue_normalization8
	sts _dialnorm8,R2
	.dbline 4886
; 	   dialnorm = dialnorm8;
	sts _dialnorm,R2
	.dbline -2
L1600:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_MixLevel_Conversion _Dolby_MixLevel_Conversion fc
;          data1 -> R20
;           data -> R16
	.even
_Dolby_MixLevel_Conversion::
	xcall push_gset1
	.dbline -1
	.dbline 4893
; 	   //update_dialogue_normalization8 = NO;
; 	   //}
; 
; }
; /****************************************************************/
; unsigned char Dolby_MixLevel_Conversion(unsigned char data)
; {
	.dbline 4896
; 	unsigned char data1;
; 	
; 	data = data >> 1;
	lsr R16
	.dbline 4897
; 	data1 = data + 80;
	mov R20,R16
	subi R20,176    ; addi 80
	.dbline 4899
; 	 
;     return data1;
	mov R16,R20
	.dbline -2
L1601:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r data1 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e Dolby_RoomType_Conversion _Dolby_RoomType_Conversion fc
;          data1 -> R20
;           data -> R16
	.even
_Dolby_RoomType_Conversion::
	xcall push_gset1
	.dbline -1
	.dbline 4903
; }
; /****************************************************************/
; unsigned char Dolby_RoomType_Conversion(unsigned char data)
; {
	.dbline 4906
; 	unsigned char data1;
; 	
; 	data = data >> 6;
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	.dbline 4907
; 	data1 = data;
	mov R20,R16
	.dbline 4909
; 	 
;     return data1;
	.dbline -2
L1602:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r data1 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e Dolby_Lt_Rt_Surround_Conversion _Dolby_Lt_Rt_Surround_Conversion fc
;          data1 -> R20
;           data -> R16
	.even
_Dolby_Lt_Rt_Surround_Conversion::
	xcall push_gset1
	.dbline -1
	.dbline 4913
; }
; /****************************************************************/
; unsigned char Dolby_Lt_Rt_Surround_Conversion(unsigned char data)
; {
	.dbline 4914
;  unsigned char data1=0;
	clr R20
	.dbline 4916
;  
;  data = data >> 3;
	lsr R16
	lsr R16
	lsr R16
	.dbline 4917
;  data1 = data;
	mov R20,R16
	.dbline 4919
;  
;  return data1;
	.dbline -2
L1603:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r data1 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e Dolby_Lt_Rt_Center_Conversion _Dolby_Lt_Rt_Center_Conversion fc
;          data1 -> R20
;           data -> R16
	.even
_Dolby_Lt_Rt_Center_Conversion::
	xcall push_gset1
	.dbline -1
	.dbline 4923
; }
; /****************************************************************/
; unsigned char Dolby_Lt_Rt_Center_Conversion(unsigned char data)
; {
	.dbline 4924
;  unsigned char data1=0;
	clr R20
	.dbline 4926
;  
;  data1 = data;
	mov R20,R16
	.dbline 4928
;  
;  return data1;
	.dbline -2
L1604:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r data1 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e Dolby_Stereo_Downmix_Conversion _Dolby_Stereo_Downmix_Conversion fc
;          data1 -> R20
;           data -> R16
	.even
_Dolby_Stereo_Downmix_Conversion::
	xcall push_gset1
	.dbline -1
	.dbline 4932
; }
; /****************************************************************/
; unsigned char Dolby_Stereo_Downmix_Conversion(unsigned char data)
; {
	.dbline 4933
;  unsigned char data1=0;
	clr R20
	.dbline 4935
;  
;  data1 = data1 >> 6;
	lsr R20
	lsr R20
	lsr R20
	lsr R20
	lsr R20
	lsr R20
	.dbline 4936
;  data = data1;
	mov R16,R20
	.dbline 4938
;  
;  return data1;
	.dbline -2
L1605:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r data1 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e Dolby_Lo_Ro_Center_Conversion _Dolby_Lo_Ro_Center_Conversion fc
;          data1 -> R20
;           data -> R16
	.even
_Dolby_Lo_Ro_Center_Conversion::
	xcall push_gset1
	.dbline -1
	.dbline 4942
; }
; /****************************************************************/
; unsigned char Dolby_Lo_Ro_Center_Conversion(unsigned char data)
; {
	.dbline 4943
;  unsigned char data1=0;
	clr R20
	.dbline 4945
;  
;  data1 = data;
	mov R20,R16
	.dbline 4947
;  
;  return data1;
	.dbline -2
L1606:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r data1 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e Dolby_SampleRate_Conversion _Dolby_SampleRate_Conversion fc
;          data1 -> R20
;           data -> R16
	.even
_Dolby_SampleRate_Conversion::
	xcall push_gset1
	.dbline -1
	.dbline 4951
; }
; /****************************************************************/
; unsigned char Dolby_SampleRate_Conversion(unsigned char data)
; {
	.dbline 4952
;  unsigned char data1=0;
	clr R20
	.dbline 4954
;  
;  data = data >> 6;
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	.dbline 4955
;  data1 = data;
	mov R20,R16
	.dbline 4957
;  
;  return data1;
	.dbline -2
L1607:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r data1 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e Dolby_Lo_Ro_Surround_Conversion _Dolby_Lo_Ro_Surround_Conversion fc
;          data1 -> R20
;           data -> R16
	.even
_Dolby_Lo_Ro_Surround_Conversion::
	xcall push_gset1
	.dbline -1
	.dbline 4961
; }
; /****************************************************************/
; unsigned char Dolby_Lo_Ro_Surround_Conversion(unsigned char data)
; {
	.dbline 4962
;  unsigned char data1=0;
	clr R20
	.dbline 4964
;  
;  data = data >> 3;
	lsr R16
	lsr R16
	lsr R16
	.dbline 4965
;  data1 = data;
	mov R20,R16
	.dbline 4967
;  
;  return data1;
	.dbline -2
L1608:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r data1 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e Dolby_Surround_Ex_Conversion _Dolby_Surround_Ex_Conversion fc
;          data1 -> R20
;           data -> R16
	.even
_Dolby_Surround_Ex_Conversion::
	xcall push_gset1
	.dbline -1
	.dbline 4971
; }
; /****************************************************************/
; unsigned char Dolby_Surround_Ex_Conversion(unsigned char data)
; {
	.dbline 4972
;  unsigned char data1=0;
	clr R20
	.dbline 4974
;  
;  data = data >> 5;
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	.dbline 4975
;  data1 = data;
	mov R20,R16
	.dbline 4977
;  
;  return data1;
	.dbline -2
L1609:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r data1 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e Dolby_Headphone_Conversion _Dolby_Headphone_Conversion fc
;          data1 -> R20
;           data -> R16
	.even
_Dolby_Headphone_Conversion::
	xcall push_gset1
	.dbline -1
	.dbline 4981
; }
; /****************************************************************/
; unsigned char Dolby_Headphone_Conversion(unsigned char data)
; {
	.dbline 4982
;  unsigned char data1=0;
	clr R20
	.dbline 4984
;  
;  data = data >> 3;
	lsr R16
	lsr R16
	lsr R16
	.dbline 4985
;  data1 = data;
	mov R20,R16
	.dbline 4987
;  
;  return data1;
	.dbline -2
L1610:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r data1 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e AD_Converter_Conversion _AD_Converter_Conversion fc
;          data1 -> R20
;           data -> R16
	.even
_AD_Converter_Conversion::
	xcall push_gset1
	.dbline -1
	.dbline 4991
; }
; /****************************************************************/
; unsigned char AD_Converter_Conversion(unsigned char data)
; {
	.dbline 4992
;  unsigned char data1=0;
	clr R20
	.dbline 4994
;  
;  data = data >> 2;
	lsr R16
	lsr R16
	.dbline 4995
;  data1 = data;
	mov R20,R16
	.dbline 4997
;  
;  return data1;
	.dbline -2
L1611:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r data1 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e Original_Bitstream_Conversion _Original_Bitstream_Conversion fc
;          data1 -> R20
;           data -> R16
	.even
_Original_Bitstream_Conversion::
	xcall push_gset1
	.dbline -1
	.dbline 5001
; }
; /****************************************************************/
; unsigned char Original_Bitstream_Conversion(unsigned char data)
; {
	.dbline 5002
;  unsigned char data1=0;
	clr R20
	.dbline 5004
;  
;  data = data >> 6;
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	.dbline 5005
;  data1 = data;
	mov R20,R16
	.dbline 5007
;  
;  return data1;
	.dbline -2
L1612:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r data1 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e Copyright_Conversion _Copyright_Conversion fc
;          data1 -> R20
;           data -> R16
	.even
_Copyright_Conversion::
	xcall push_gset1
	.dbline -1
	.dbline 5011
; }
; /****************************************************************/
; unsigned char Copyright_Conversion(unsigned char data)
; {
	.dbline 5012
;  unsigned char data1=0;
	clr R20
	.dbline 5014
;  
;  data = data >> 5;
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	.dbline 5015
;  data1 = data;
	mov R20,R16
	.dbline 5017
;  
;  return data1;
	.dbline -2
L1613:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r data1 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e DC_Highpass_Filter_Conversion _DC_Highpass_Filter_Conversion fc
;          data1 -> R20
;           data -> R16
	.even
_DC_Highpass_Filter_Conversion::
	xcall push_gset1
	.dbline -1
	.dbline 5021
; }
; /****************************************************************/
; unsigned char DC_Highpass_Filter_Conversion(unsigned char data)
; {
	.dbline 5022
;  unsigned char data1=0;
	clr R20
	.dbline 5024
;  
;  data = data >> 4;
	mov R24,R16
	swap R24
	andi R24,#0x0F
	mov R16,R24
	.dbline 5025
;  data1 = data;
	mov R20,R24
	.dbline 5027
;  
;  return data1;
	.dbline -2
L1614:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r data1 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e Bandwidth_Lowpass_Filter_Conversion _Bandwidth_Lowpass_Filter_Conversion fc
;          data1 -> R20
;           data -> R16
	.even
_Bandwidth_Lowpass_Filter_Conversion::
	xcall push_gset1
	.dbline -1
	.dbline 5031
; }
; /****************************************************************/
; unsigned char Bandwidth_Lowpass_Filter_Conversion(unsigned char data)
; {
	.dbline 5032
;  unsigned char data1=0;
	clr R20
	.dbline 5034
;  
;  data = data >> 3;
	lsr R16
	lsr R16
	lsr R16
	.dbline 5035
;  data1 = data;
	mov R20,R16
	.dbline 5037
;  
;  return data1;
	.dbline -2
L1615:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r data1 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e LFE_Lowpass_Filter_Conversion _LFE_Lowpass_Filter_Conversion fc
;          data1 -> R20
;           data -> R16
	.even
_LFE_Lowpass_Filter_Conversion::
	xcall push_gset1
	.dbline -1
	.dbline 5041
; }
; /****************************************************************/
; unsigned char LFE_Lowpass_Filter_Conversion(unsigned char data)
; {
	.dbline 5042
;  unsigned char data1=0;
	clr R20
	.dbline 5044
;  
;  data = data >> 2;
	lsr R16
	lsr R16
	.dbline 5045
;  data1 = data;
	mov R20,R16
	.dbline 5047
;  
;  return data1;
	.dbline -2
L1616:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r data1 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e Surround_3db_Attn_Conversion _Surround_3db_Attn_Conversion fc
;          data1 -> R20
;           data -> R16
	.even
_Surround_3db_Attn_Conversion::
	xcall push_gset1
	.dbline -1
	.dbline 5051
; }
; /****************************************************************/
; unsigned char Surround_3db_Attn_Conversion(unsigned char data)
; {
	.dbline 5052
;  unsigned char data1=0;
	clr R20
	.dbline 5054
;  
;  data = data >> 1;
	lsr R16
	.dbline 5055
;  data1 = data;
	mov R20,R16
	.dbline 5057
;  
;  return data1;
	.dbline -2
L1617:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r data1 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e Surround_Phase_Shift_Conversion _Surround_Phase_Shift_Conversion fc
;          data1 -> R20
;           data -> R16
	.even
_Surround_Phase_Shift_Conversion::
	xcall push_gset1
	.dbline -1
	.dbline 5061
; }
; /****************************************************************/
; unsigned char Surround_Phase_Shift_Conversion(unsigned char data)
; {
	.dbline 5062
;  unsigned char data1=0;
	clr R20
	.dbline 5064
;  
;  data1 = data;
	mov R20,R16
	.dbline 5066
;  
;  return data1;
	.dbline -2
L1618:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r data1 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e Dynamic_Range_Gain_Conversion _Dynamic_Range_Gain_Conversion fc
;          data1 -> R20
;           data -> R16
	.even
_Dynamic_Range_Gain_Conversion::
	xcall push_gset1
	.dbline -1
	.dbline 5070
; }
; /****************************************************************/
; unsigned char Dynamic_Range_Gain_Conversion(unsigned char data)
; {
	.dbline 5071
;  unsigned char data1=0;
	clr R20
	.dbline 5073
;  
;  data1 = data;
	mov R20,R16
	.dbline 5075
;  
;  return data1;
	.dbline -2
L1619:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r data1 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e Compression_Gain_Conversion _Compression_Gain_Conversion fc
;          data1 -> R20
;           data -> R16
	.even
_Compression_Gain_Conversion::
	xcall push_gset1
	.dbline -1
	.dbline 5079
; }
; /****************************************************************/
; unsigned char Compression_Gain_Conversion(unsigned char data)
; {
	.dbline 5080
;  unsigned char data1=0;
	clr R20
	.dbline 5082
;  
;  data1 = data;
	mov R20,R16
	.dbline 5084
;  
;  return data1;
	.dbline -2
L1620:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r data1 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e Center_Mixlevel_Conversion _Center_Mixlevel_Conversion fc
;          data1 -> R20
;           data -> R16
	.even
_Center_Mixlevel_Conversion::
	xcall push_gset1
	.dbline -1
	.dbline 5088
; }
; /****************************************************************/
; unsigned char Center_Mixlevel_Conversion(unsigned char data)
; {
	.dbline 5089
;  unsigned char data1=0;
	clr R20
	.dbline 5091
;  
;  data = data >> 2;
	lsr R16
	lsr R16
	.dbline 5092
;  data1 = data;
	mov R20,R16
	.dbline 5094
;   
;  return data1;
	.dbline -2
L1621:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r data1 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e Surround_Mixlevel_Conversion _Surround_Mixlevel_Conversion fc
;          data1 -> R20
;           data -> R16
	.even
_Surround_Mixlevel_Conversion::
	xcall push_gset1
	.dbline -1
	.dbline 5098
; }
; /****************************************************************/
; unsigned char Surround_Mixlevel_Conversion(unsigned char data)
; {
	.dbline 5099
;  unsigned char data1=0;
	clr R20
	.dbline 5101
;  
;  data1 = data;
	mov R20,R16
	.dbline 5103
;  
;  return data1;
	.dbline -2
L1622:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r data1 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e Dolby_Bitstream_Conversion _Dolby_Bitstream_Conversion fc
;          data1 -> R20
;           data -> R16
	.even
_Dolby_Bitstream_Conversion::
	xcall push_gset1
	.dbline -1
	.dbline 5107
; }
; /****************************************************************/
; unsigned char Dolby_Bitstream_Conversion(unsigned char data)
; {
	.dbline 5108
;  unsigned char data1=0;
	clr R20
	.dbline 5110
;  
;  data = data >> 4;
	mov R24,R16
	swap R24
	andi R24,#0x0F
	mov R16,R24
	.dbline 5111
;  data1 = data;
	mov R20,R24
	.dbline 5113
;  
;  return data1;
	.dbline -2
L1623:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r data1 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e Dolby_Surround_Conversion _Dolby_Surround_Conversion fc
;          data1 -> R20
;           data -> R16
	.even
_Dolby_Surround_Conversion::
	xcall push_gset1
	.dbline -1
	.dbline 5117
; }
; /****************************************************************/
; unsigned char Dolby_Surround_Conversion(unsigned char data)
; {
	.dbline 5118
;  unsigned char data1=0;
	clr R20
	.dbline 5120
;  
;  data = data >> 6;
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	.dbline 5121
;  data1 = data;
	mov R20,R16
	.dbline 5123
;  
;  return data;
	.dbline -2
L1624:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r data1 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e RF_Overmodulation_Conversion _RF_Overmodulation_Conversion fc
;          data1 -> R20
;           data -> R16
	.even
_RF_Overmodulation_Conversion::
	xcall push_gset1
	.dbline -1
	.dbline 5127
; }
; /****************************************************************/
; unsigned char RF_Overmodulation_Conversion(unsigned char data)
; {
	.dbline 5128
;  unsigned char data1=0;
	clr R20
	.dbline 5130
;  
;  data = data >> 7;
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	.dbline 5131
;  data1 = data;
	mov R20,R16
	.dbline 5133
;  
;  return data;
	.dbline -2
L1625:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r data1 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e Begin_Gain_Conversion _Begin_Gain_Conversion fi
;          data3 -> R20,R21
;          data2 -> R18
;          data1 -> R16
	.even
_Begin_Gain_Conversion::
	xcall push_gset1
	.dbline -1
	.dbline 5137
; }
; /****************************************************************/
; unsigned int Begin_Gain_Conversion(unsigned char data1, unsigned char data2)
; {
	.dbline 5138
;  unsigned int data3=0;
	clr R20
	clr R21
	.dbline 5140
;  
;  data3 = data1;
	mov R20,R16
	clr R21
	.dbline 5141
;  data3 = data3 << 8;
	mov R21,R20
	clr R20
	.dbline 5142
;  data3 = data3 | data2;
	mov R2,R18
	clr R3
	or R20,R2
	or R21,R3
	.dbline 5144
;  
;  return data3;
	movw R16,R20
	.dbline -2
L1626:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r data3 20 i
	.dbsym r data2 18 c
	.dbsym r data1 16 c
	.dbend
	.dbfunc e End_Gain_Conversion _End_Gain_Conversion fi
;          data3 -> R20,R21
;          data2 -> R18
;          data1 -> R16
	.even
_End_Gain_Conversion::
	xcall push_gset1
	.dbline -1
	.dbline 5148
; }
; /*****************************************************************/
; unsigned int End_Gain_Conversion(unsigned char data1, unsigned char data2)
; {
	.dbline 5149
;  unsigned int data3=0;
	clr R20
	clr R21
	.dbline 5151
;  
;  data3 = data1;
	mov R20,R16
	clr R21
	.dbline 5152
;  data3 = data3 << 8;
	mov R21,R20
	clr R20
	.dbline 5153
;  data3 = data3 | data2;
	mov R2,R18
	clr R3
	or R20,R2
	or R21,R3
	.dbline 5155
;  
;  return data3;
	movw R16,R20
	.dbline -2
L1627:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r data3 20 i
	.dbsym r data2 18 c
	.dbsym r data1 16 c
	.dbend
	.dbfunc e INVERT_DATA _INVERT_DATA fc
;              i -> R20
;           data -> R16
	.even
_INVERT_DATA::
	xcall push_gset1
	.dbline -1
	.dbline 5160
; }
; /************* END OF THE DOLBY METADATA ROUTINES ****************/
; /*****************************************************************/
; unsigned char INVERT_DATA(unsigned char data)
; {
	.dbline 5163
;  unsigned char i;
;  
;  i = data ^ 0xFF;				   //invert data
	ldi R24,255
	ldi R25,0
	mov R20,R16
	clr R21
	eor R20,R24
	eor R21,R25
	.dbline 5165
; 
;  return i;
	mov R16,R20
	.dbline -2
L1628:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r i 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e TRANSLATE_AUDIO_INPUT_TYPE _TRANSLATE_AUDIO_INPUT_TYPE fV
;              i -> R20
	.even
_TRANSLATE_AUDIO_INPUT_TYPE::
	xcall push_gset1
	.dbline -1
	.dbline 5169
; }  
; /**************************************************************/
; void TRANSLATE_AUDIO_INPUT_TYPE(void)
; {
	.dbline 5172
;  unsigned char i;
;  
;  i = INVERT_DATA(Astatus);					// invert status register
	lds R16,_Astatus
	xcall _INVERT_DATA
	mov R20,R16
	.dbline 5173
;  i = i & Adata;								// 1 = DATA, 0 = PCM
	lds R2,_Adata
	and R20,R2
	.dbline 5174
;  PORTC = PORTC & CS8416_AUDIO_TYPE_MASK | i;
	in R24,0x15
	andi R24,240
	or R24,R20
	out 0x15,R24
	.dbline -2
L1629:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r i 20 c
	.dbend
	.dbfunc e ISOLATE_INPUT_STATUS _ISOLATE_INPUT_STATUS fc
;           data -> R20
	.even
_ISOLATE_INPUT_STATUS::
	xcall push_gset1
	mov R20,R16
	.dbline -1
	.dbline 5179
;  //PORTC = PORTC | i;
; }
; /*****************************************************************/
; unsigned char ISOLATE_INPUT_STATUS(unsigned char data)
; {
	.dbline 5180
;  data = INVERT_DATA(data);			// from the CS8416 locked = 0, not locked = 1
	mov R16,R20
	xcall _INVERT_DATA
	mov R20,R16
	.dbline 5182
;   
;  if (mode == MODE2){
	lds R24,_mode
	cpi R24,2
	brne L1631
	.dbline 5182
	.dbline 5183
;  	data = data & INPUT_MASK_MODE2;
	andi R20,15
	.dbline 5184
; 	}
	xjmp L1632
L1631:
	.dbline 5185
;  else{
	.dbline 5186
;  	if (input == NO1)
	lds R24,_input
	cpi R24,49
	brne L1633
	.dbline 5187
;  	   data = data & INPUT1_MASK;		// need to isolate for input1
	andi R20,1
L1633:
	.dbline 5188
;     if (input == NO2)
	lds R24,_input
	cpi R24,50
	brne L1635
	.dbline 5189
;  	   data = data & INPUT2_MASK;		// need to isolate for input2
	andi R20,2
L1635:
	.dbline 5190
;     if (input == NO3)
	lds R24,_input
	cpi R24,51
	brne L1637
	.dbline 5191
;  	   data = data & INPUT3_MASK;		// need to isolate for input3
	andi R20,4
L1637:
	.dbline 5192
;     if (input == NO4)
	lds R24,_input
	cpi R24,52
	brne L1639
	.dbline 5193
;  	   data = data & INPUT4_MASK;		// need to isolate for input4
	andi R20,8
L1639:
	.dbline 5194
; 	}
L1632:
	.dbline 5196
; 	
;  return data;
	mov R16,R20
	.dbline -2
L1630:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r data 20 c
	.dbend
	.dbfunc e TRANSLATE_AUDIO_REFERENCE_INPUT _TRANSLATE_AUDIO_REFERENCE_INPUT fV
	.even
_TRANSLATE_AUDIO_REFERENCE_INPUT::
	.dbline -1
	.dbline 5200
; }
; /*****************************************************************/
; void TRANSLATE_AUDIO_REFERENCE_INPUT(void)
; {
	.dbline 5201
;  if (reference == INTERNAL)
	lds R2,_reference
	tst R2
	brne L1642
	.dbline 5202
;   	CS8416_write5(0x04,0x80); 		// internal reference
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write5
L1642:
	.dbline 5203
;  if (reference == AES75)
	lds R24,_reference
	cpi R24,1
	brne L1644
	.dbline 5204
;  	CS8416_write5(0x04,0x88); 		// AES75 reference
	ldi R18,136
	ldi R16,4
	xcall _CS8416_write5
L1644:
	.dbline 5205
	lds R24,_reference
	cpi R24,2
	brne L1646
	.dbline 5206
	ldi R18,146
	ldi R16,4
	xcall _CS8416_write5
L1646:
	.dbline -2
L1641:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e DATA_initialization _DATA_initialization fV
;              i -> R16
	.even
_DATA_initialization::
	.dbline -1
	.dbline 5212
;  if (reference == AES110)
;  	CS8416_write5(0x04,0x92); 		// AES110 reference
; }
; /*****************************************************************/
; /* 			EEPROM FUNCTIONS									 */
; /*****************************************************************/
; void DATA_initialization(void)
; {
	.dbline 5215
;  unsigned char i;
;  
;  i=0;
	clr R16
	xjmp L1650
L1649:
	.dbline 5216
	.dbline 5217
	ldi R24,<_mix_gainA
	ldi R25,>_mix_gainA
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,61
	std z+0,R24
	.dbline 5218
	inc R16
	.dbline 5219
L1650:
	.dbline 5216
;  while (i<8){
	cpi R16,8
	brlo L1649
	.dbline 5220
;  	   mix_gainA[i] = 61;
; 	   i++;
; 	   }
;  i=0;
	clr R16
	xjmp L1653
L1652:
	.dbline 5221
	.dbline 5222
	ldi R24,<_mix_gainB
	ldi R25,>_mix_gainB
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,61
	std z+0,R24
	.dbline 5223
	inc R16
	.dbline 5224
L1653:
	.dbline 5221
;  while (i<8){
	cpi R16,8
	brlo L1652
	.dbline 5225
;  	   mix_gainB[i] = 61;
; 	   i++;
; 	   }
;  i=0;
	clr R16
	xjmp L1656
L1655:
	.dbline 5226
	.dbline 5227
	ldi R24,<_mix_gainC
	ldi R25,>_mix_gainC
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,61
	std z+0,R24
	.dbline 5228
	inc R16
	.dbline 5229
L1656:
	.dbline 5226
;  while (i<8){
	cpi R16,8
	brlo L1655
	.dbline 5230
;  	   mix_gainC[i] = 61;
; 	   i++;
; 	   }
;  i=0;
	clr R16
	xjmp L1659
L1658:
	.dbline 5231
	.dbline 5232
	ldi R24,<_mix_gainD
	ldi R25,>_mix_gainD
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,61
	std z+0,R24
	.dbline 5233
	inc R16
	.dbline 5234
L1659:
	.dbline 5231
;  while (i<8){
	cpi R16,8
	brlo L1658
	.dbline 5235
;  	   mix_gainD[i] = 61;
; 	   i++;
; 	   }
;  i=0;
	clr R16
	xjmp L1662
L1661:
	.dbline 5236
	.dbline 5237
	ldi R24,<_mix_gainA_R
	ldi R25,>_mix_gainA_R
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,61
	std z+0,R24
	.dbline 5238
	inc R16
	.dbline 5239
L1662:
	.dbline 5236
;  while (i<8){
	cpi R16,8
	brlo L1661
	.dbline 5240
;  	   mix_gainA_R[i] = 61;
; 	   i++;
; 	   }
;  i=0;
	clr R16
	xjmp L1665
L1664:
	.dbline 5241
	.dbline 5242
	ldi R24,<_mix_gainB_R
	ldi R25,>_mix_gainB_R
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,61
	std z+0,R24
	.dbline 5243
	inc R16
	.dbline 5244
L1665:
	.dbline 5241
;  while (i<8){
	cpi R16,8
	brlo L1664
	.dbline 5245
;  	   mix_gainB_R[i] = 61;
; 	   i++;
; 	   }
;  i=0;
	clr R16
	xjmp L1668
L1667:
	.dbline 5246
	.dbline 5247
	ldi R24,<_mix_gainC_R
	ldi R25,>_mix_gainC_R
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,61
	std z+0,R24
	.dbline 5248
	inc R16
	.dbline 5249
L1668:
	.dbline 5246
;  while (i<8){
	cpi R16,8
	brlo L1667
	.dbline 5250
;  	   mix_gainC_R[i] = 61;
; 	   i++;
; 	   }
;  i=0;
	clr R16
	xjmp L1671
L1670:
	.dbline 5251
	.dbline 5252
	ldi R24,<_mix_gainD_R
	ldi R25,>_mix_gainD_R
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,61
	std z+0,R24
	.dbline 5253
	inc R16
	.dbline 5254
L1671:
	.dbline 5251
;  while (i<8){
	cpi R16,8
	brlo L1670
	.dbline 5256
;  	   mix_gainD_R[i] = 61;
; 	   i++;
; 	   }
; 	   
;  ALTERA_BUFFER_in[0] = ALIGNED_DATA0;
	ldi R24,86
	sts _ALTERA_BUFFER_in,R24
	.dbline 5257
;  ALTERA_BUFFER_in[1] = ALIGNED_DATA1;
	ldi R24,49
	sts _ALTERA_BUFFER_in+1,R24
	.dbline 5258
;  ALTERA_BUFFER_in[2] = ALIGNED_DATA2;
	ldi R24,48
	sts _ALTERA_BUFFER_in+2,R24
	.dbline 5259
;  ALTERA_BUFFER_in[3] = ALIGNED_DATA3;
	sts _ALTERA_BUFFER_in+3,R24
	.dbline -2
L1648:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.dbfunc e SAVE_MIX_IN_EEPROM _SAVE_MIX_IN_EEPROM fV
	.even
_SAVE_MIX_IN_EEPROM::
	sbiw R28,4
	.dbline -1
	.dbline 5264
;  
; }
; /*************************************************************/
; void SAVE_MIX_IN_EEPROM(void)
; {
	.dbline 5265
;  if (save_data == YES){
	lds R24,_save_data
	cpi R24,1
	breq X86
	xjmp L1677
X86:
	.dbline 5265
	.dbline 5266
;  	UART0_disable();
	xcall _UART0_disable
	.dbline 5267
; 	SPI_disable();
	xcall _SPI_disable
	.dbline 5269
; 	
;  	save_data = NO;
	clr R2
	sts _save_data,R2
	.dbline 5271
;  
;  	if (save_preset == PRESETA){
	lds R2,_save_preset
	tst R2
	brne L1679
	.dbline 5271
	xjmp L1682
L1681:
	.dbline 5274
	wdr
L1682:
	.dbline 5273
;   	   // Store key information, if startup does not read 0xAA at address 64 do not allow information to be read from EEPROM
;    	   while (EEPROMwrite(KEY_ADDRESS, KEY))
	ldi R18,170
	ldi R16,255
	ldi R17,0
	xcall _EEPROMwrite
	cpi R16,0
	cpc R16,R17
	brne L1681
X82:
	.dbline 5276
; 			WDR();
; 		
;  	   SAVE(mix_channelsA_Ldata, mix_channelsA_Rdata, mix_gainA, mix_gainA_R);
	ldi R24,<_mix_gainA_R
	ldi R25,>_mix_gainA_R
	std y+3,R25
	std y+2,R24
	ldi R24,<_mix_gainA
	ldi R25,>_mix_gainA
	std y+1,R25
	std y+0,R24
	lds R18,_mix_channelsA_Rdata
	lds R16,_mix_channelsA_Ldata
	xcall _SAVE
	.dbline 5277
; 	   }
	xjmp L1680
L1679:
	.dbline 5279
; 	   
;  	else if (save_preset == PRESETB){
	lds R24,_save_preset
	cpi R24,1
	brne L1684
	.dbline 5279
	xjmp L1687
L1686:
	.dbline 5282
	wdr
L1687:
	.dbline 5281
;        // Store key information, if startup does not read 0xAA at address 64 do not allow information to be read from EEPROM
;   	   while (EEPROMwrite(KEY_ADDRESS-1, KEY))
	ldi R18,170
	ldi R16,254
	ldi R17,0
	xcall _EEPROMwrite
	cpi R16,0
	cpc R16,R17
	brne L1686
X83:
	.dbline 5284
; 			WDR();
; 		
; 	   SAVE(mix_channelsB_Ldata, mix_channelsB_Rdata, mix_gainB, mix_gainB_R);
	ldi R24,<_mix_gainB_R
	ldi R25,>_mix_gainB_R
	std y+3,R25
	std y+2,R24
	ldi R24,<_mix_gainB
	ldi R25,>_mix_gainB
	std y+1,R25
	std y+0,R24
	lds R18,_mix_channelsB_Rdata
	lds R16,_mix_channelsB_Ldata
	xcall _SAVE
	.dbline 5285
; 	   }
	xjmp L1685
L1684:
	.dbline 5287
; 	   
;  	else if (save_preset == PRESETC){
	lds R24,_save_preset
	cpi R24,2
	brne L1689
	.dbline 5287
	xjmp L1692
L1691:
	.dbline 5290
	wdr
L1692:
	.dbline 5289
;        // Store key information, if startup does not read 0xAA at address 64 do not allow information to be read from EEPROM
;        while (EEPROMwrite(KEY_ADDRESS-2, KEY))
	ldi R18,170
	ldi R16,253
	ldi R17,0
	xcall _EEPROMwrite
	cpi R16,0
	cpc R16,R17
	brne L1691
X84:
	.dbline 5292
; 			WDR();
; 		
;  	   SAVE(mix_channelsC_Ldata, mix_channelsC_Rdata, mix_gainC, mix_gainC_R);
	ldi R24,<_mix_gainC_R
	ldi R25,>_mix_gainC_R
	std y+3,R25
	std y+2,R24
	ldi R24,<_mix_gainC
	ldi R25,>_mix_gainC
	std y+1,R25
	std y+0,R24
	lds R18,_mix_channelsC_Rdata
	lds R16,_mix_channelsC_Ldata
	xcall _SAVE
	.dbline 5293
; 	   }
	xjmp L1690
L1689:
	.dbline 5295
; 	   
;  	else if (save_preset == PRESETD){
	lds R24,_save_preset
	cpi R24,3
	brne L1694
	.dbline 5295
	xjmp L1697
L1696:
	.dbline 5298
	wdr
L1697:
	.dbline 5297
;        // Store key information, if startup does not read 0xAA at address 64 do not allow information to be read from EEPROM
;        while (EEPROMwrite(KEY_ADDRESS-3, KEY))
	ldi R18,170
	ldi R16,252
	ldi R17,0
	xcall _EEPROMwrite
	cpi R16,0
	cpc R16,R17
	brne L1696
X85:
	.dbline 5300
; 			WDR();
; 		 
;  	   SAVE(mix_channelsD_Ldata, mix_channelsD_Rdata, mix_gainD, mix_gainD_R);
	ldi R24,<_mix_gainD_R
	ldi R25,>_mix_gainD_R
	std y+3,R25
	std y+2,R24
	ldi R24,<_mix_gainD
	ldi R25,>_mix_gainD
	std y+1,R25
	std y+0,R24
	lds R18,_mix_channelsD_Rdata
	lds R16,_mix_channelsD_Ldata
	xcall _SAVE
	.dbline 5301
; 	   }
L1694:
L1690:
L1685:
L1680:
	.dbline 5303
	xcall _UART0_enable
	.dbline 5304
	xcall _SPI_enable
	.dbline 5306
L1677:
	.dbline -2
L1676:
	adiw R28,4
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e SAVE _SAVE fV
;          index -> R20,R21
;          data4 -> R22,R23
;          data3 -> R10,R11
;          data2 -> R12
;          data1 -> R14
	.even
_SAVE::
	xcall push_gset5
	mov R12,R18
	mov R14,R16
	ldd R10,y+10
	ldd R11,y+11
	ldd R22,y+12
	ldd R23,y+13
	.dbline -1
	.dbline 5310
; 	   
; 	UART0_enable();
; 	SPI_enable();
; 	
;  	}
; }
; /*************************************************************/
; void SAVE(unsigned char data1, unsigned char data2, unsigned char *data3, unsigned char *data4)
; {
	.dbline 5311
;  int index = 0;
	clr R20
	clr R21
	xjmp L1701
L1700:
	.dbline 5314
	wdr
L1701:
	.dbline 5313
;   
;  	while (EEPROMwrite((save_preset*18)+index+1, data1))
	mov R18,R14
	lds R2,_save_preset
	ldi R24,18
	mul R24,R2
	movw R16,R0
	add R16,R20
	adc R17,R21
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _EEPROMwrite
	cpi R16,0
	cpc R16,R17
	brne L1700
X87:
	.dbline 5317
; 		WDR();
; 		
; 	// clear watchdog timer, just in case
;  	WDR();
	wdr
	.dbline 5318
;  	index++;
	subi R20,255  ; offset = 1
	sbci R21,255
	xjmp L1704
L1703:
	.dbline 5321
	wdr
L1704:
	.dbline 5320
; 	
;  	while (EEPROMwrite((save_preset*18)+index+1, data2))
	mov R18,R12
	lds R2,_save_preset
	ldi R24,18
	mul R24,R2
	movw R16,R0
	add R16,R20
	adc R17,R21
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _EEPROMwrite
	cpi R16,0
	cpc R16,R17
	brne L1703
X88:
	.dbline 5324
; 		WDR();
; 	 
; 	// clear watchdog timer, just in case
; 	WDR();
	wdr
	.dbline 5325
; 	index++;
	subi R20,255  ; offset = 1
	sbci R21,255
	xjmp L1707
X89:
	.dbline 5327
; 	
;  while (index < 10){
L1709:
	.dbline 5329
	wdr
L1710:
	.dbline 5328
	movw R30,R10
	ldd R18,z+0
	lds R2,_save_preset
	ldi R24,18
	mul R24,R2
	movw R16,R0
	add R16,R20
	adc R17,R21
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _EEPROMwrite
	cpi R16,0
	cpc R16,R17
	brne L1709
X90:
	.dbline 5332
	wdr
	.dbline 5334
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 5335
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 5336
L1707:
	.dbline 5327
	cpi R20,10
	ldi R30,0
	cpc R21,R30
	brlt L1710
	xjmp L1713
X91:
	.dbline 5338
;  	while (EEPROMwrite((save_preset*18)+index+1, *data3))
; 		WDR();
; 	 
; 	// clear watchdog timer, just in case
; 	WDR();
; 	
; 	index++;
; 	data3++;
; 	}
;  
;  while (index < 18){
L1715:
	.dbline 5340
	wdr
L1716:
	.dbline 5339
	movw R30,R22
	ldd R18,z+0
	lds R2,_save_preset
	ldi R24,18
	mul R24,R2
	movw R16,R0
	add R16,R20
	adc R17,R21
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _EEPROMwrite
	cpi R16,0
	cpc R16,R17
	brne L1715
X92:
	.dbline 5343
	wdr
	.dbline 5345
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 5346
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 5347
L1713:
	.dbline 5338
	cpi R20,18
	ldi R30,0
	cpc R21,R30
	brlt L1716
	.dbline -2
L1699:
	xcall pop_gset5
	.dbline 0 ; func end
	ret
	.dbsym r index 20 I
	.dbsym r data4 22 pc
	.dbsym r data3 10 pc
	.dbsym r data2 12 c
	.dbsym r data1 14 c
	.dbend
	.dbfunc e RECALL_MIX_FROM_EEPROM _RECALL_MIX_FROM_EEPROM fV
;           data -> R10
;          index -> R20
;    array_index -> R22
	.even
_RECALL_MIX_FROM_EEPROM::
	xcall push_gset3
	.dbline -1
	.dbline 5352
;  	while (EEPROMwrite((save_preset*18)+index+1, *data4))
; 		WDR();
; 	 
; 	// clear watchdog timer, just in case
; 	WDR();
; 	
; 	index++;
; 	data4++;
; 	}
;  
; }
; /*************************************************************/
; void RECALL_MIX_FROM_EEPROM(void)
; {
	.dbline 5353
;  unsigned char data, index=1, array_index=0;
	ldi R20,1
	.dbline 5353
	clr R22
	.dbline 5355
;  
;  UART0_disable();
	xcall _UART0_disable
	.dbline 5356
;  SPI_disable();
	xcall _SPI_disable
	.dbline 5358
; 	
;  data = EEPROMread(KEY_ADDRESS);		// check if valid data has been stored in EEPROM
	ldi R16,255
	ldi R17,0
	xcall _EEPROMread
	mov R10,R16
	.dbline 5360
;  
;  if (data == KEY){
	cpi R16,170
	brne L1719
	.dbline 5360
	.dbline 5361
;  	index = 1;
	.dbline 5362
; 	mix_channelsA_Ldata = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	sts _mix_channelsA_Ldata,R16
	.dbline 5364
; 	// clear watchdog timer, just in case
;  	index++;
	inc R20
	.dbline 5365
; 	WDR();
	wdr
	.dbline 5367
; 	
; 	mix_channelsA_Rdata = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	sts _mix_channelsA_Rdata,R16
	.dbline 5368
; 	index++;
	inc R20
	.dbline 5370
; 	
; 	array_index = 0;
	.dbline 5372
;  	// clear watchdog timer, just in case
;  	WDR();
	wdr
	xjmp L1722
L1721:
	.dbline 5374
	.dbline 5375
	mov R16,R20
	clr R17
	xcall _EEPROMread
	ldi R24,<_mix_gainA
	ldi R25,>_mix_gainA
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 5376
	inc R20
	.dbline 5377
	inc R22
	.dbline 5378
L1722:
	.dbline 5374
; 	  
; 	while (array_index < 8){
	cpi R22,8
	brlo L1721
	.dbline 5380
; 	  mix_gainA[array_index] = EEPROMread(index);
; 	  index++;
; 	  array_index++;
; 	  }
; 	 
; 	  array_index = 0;
	clr R22
	.dbline 5382
;  	  // clear watchdog timer, just in case
;  	  WDR();
	wdr
	xjmp L1725
L1724:
	.dbline 5384
	.dbline 5385
	mov R16,R20
	clr R17
	xcall _EEPROMread
	ldi R24,<_mix_gainA_R
	ldi R25,>_mix_gainA_R
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 5386
	inc R20
	.dbline 5387
	inc R22
	.dbline 5388
L1725:
	.dbline 5384
; 	  
; 	while (array_index < 8){
	cpi R22,8
	brlo L1724
	.dbline 5389
; 	  mix_gainA_R[array_index] = EEPROMread(index);
; 	  index++;
; 	  array_index++;
; 	  }
;  }
L1719:
	.dbline 5391
;  
;  data = EEPROMread(KEY_ADDRESS-1);		// check if valid data has been stored in EEPROM
	ldi R16,254
	ldi R17,0
	xcall _EEPROMread
	mov R10,R16
	.dbline 5392
;  array_index=0
	clr R22
	wdr
	.dbline 5395
;  // clear watchdog timer, just in case
;  WDR();
;  if (data == KEY){
	cpi R16,170
	breq X93
	xjmp L1727
X93:
	.dbline 5395
	.dbline 5396
; 	index = 19;
	ldi R20,19
	.dbline 5397
; 	mix_channelsB_Ldata = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	sts _mix_channelsB_Ldata,R16
	.dbline 5399
; 	// clear watchdog timer, just in case
;  	index++;
	inc R20
	.dbline 5400
; 	WDR();
	wdr
	.dbline 5402
; 	
; 	mix_channelsB_Rdata = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	sts _mix_channelsB_Rdata,R16
	.dbline 5403
; 	index++;
	inc R20
	.dbline 5405
; 	
; 	array_index = 0;
	.dbline 5407
;  	// clear watchdog timer, just in case
;  	WDR();
	wdr
	xjmp L1730
L1729:
	.dbline 5409
	.dbline 5410
	mov R16,R20
	clr R17
	xcall _EEPROMread
	ldi R24,<_mix_gainB
	ldi R25,>_mix_gainB
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 5411
	inc R20
	.dbline 5412
	inc R22
	.dbline 5413
L1730:
	.dbline 5409
; 	  
; 	while (array_index < 8){
	cpi R22,8
	brlo L1729
	.dbline 5415
; 	  mix_gainB[array_index] = EEPROMread(index);
; 	  index++;
; 	  array_index++;
; 	  }
; 	  
; 	  array_index=0;
	clr R22
	.dbline 5417
;  	  // clear watchdog timer, just in case
;  	  WDR();
	wdr
	xjmp L1733
L1732:
	.dbline 5419
	.dbline 5420
	mov R16,R20
	clr R17
	xcall _EEPROMread
	ldi R24,<_mix_gainB_R
	ldi R25,>_mix_gainB_R
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 5421
	inc R20
	.dbline 5422
	inc R22
	.dbline 5423
L1733:
	.dbline 5419
; 	  
; 	while (array_index < 8){
	cpi R22,8
	brlo L1732
	.dbline 5424
; 	  mix_gainB_R[array_index] = EEPROMread(index);
; 	  index++;
; 	  array_index++;
; 	  }
;   }
L1727:
	.dbline 5426
;   
;   data = EEPROMread(KEY_ADDRESS-2);		// check if valid data has been stored in EEPROM
	ldi R16,253
	ldi R17,0
	xcall _EEPROMread
	mov R10,R16
	.dbline 5427
;   array_index=0;
	clr R22
	.dbline 5429
;   // clear watchdog timer, just in case
;   WDR();
	wdr
	.dbline 5430
;   if (data == KEY){
	cpi R16,170
	breq X94
	xjmp L1735
X94:
	.dbline 5430
	.dbline 5431
; 	index = 37;
	ldi R20,37
	.dbline 5432
; 	mix_channelsC_Ldata = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	sts _mix_channelsC_Ldata,R16
	.dbline 5434
; 	// clear watchdog timer, just in case
;  	index++;
	inc R20
	.dbline 5435
; 	WDR();
	wdr
	.dbline 5437
; 	
; 	mix_channelsC_Rdata = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	sts _mix_channelsC_Rdata,R16
	.dbline 5438
; 	index++;
	inc R20
	.dbline 5440
; 	
; 	array_index=0;
	.dbline 5442
; 	// clear watchdog timer, just in case
; 	WDR();
	wdr
	xjmp L1738
L1737:
	.dbline 5444
	.dbline 5445
	mov R16,R20
	clr R17
	xcall _EEPROMread
	ldi R24,<_mix_gainC
	ldi R25,>_mix_gainC
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 5446
	inc R20
	.dbline 5447
	inc R22
	.dbline 5448
L1738:
	.dbline 5444
; 	
; 	while (array_index < 8){
	cpi R22,8
	brlo L1737
	.dbline 5450
; 	  mix_gainC[array_index] = EEPROMread(index);
; 	  index++;
; 	  array_index++;
; 	  }
; 	  
; 	  array_index=0;
	clr R22
	.dbline 5452
; 	  // clear watchdog timer, just in case
; 	  WDR();
	wdr
	xjmp L1741
L1740:
	.dbline 5454
	.dbline 5455
	mov R16,R20
	clr R17
	xcall _EEPROMread
	ldi R24,<_mix_gainC_R
	ldi R25,>_mix_gainC_R
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 5456
	inc R20
	.dbline 5457
	inc R22
	.dbline 5458
L1741:
	.dbline 5454
; 	
; 	while (array_index < 8){
	cpi R22,8
	brlo L1740
	.dbline 5459
; 	  mix_gainC_R[array_index] = EEPROMread(index);
; 	  index++;
; 	  array_index++;
; 	  }
;    }
L1735:
	.dbline 5461
;    
;    data = EEPROMread(KEY_ADDRESS-3);		// check if valid data has been stored in EEPROM
	ldi R16,252
	ldi R17,0
	xcall _EEPROMread
	mov R10,R16
	.dbline 5462
;    array_index=0;
	clr R22
	.dbline 5464
;    // clear watchdog timer, just in case
;    WDR();
	wdr
	.dbline 5465
;    if (data == KEY){
	cpi R16,170
	breq X95
	xjmp L1743
X95:
	.dbline 5465
	.dbline 5466
;    	 index = 55;
	ldi R20,55
	.dbline 5467
; 	 mix_channelsD_Ldata = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	sts _mix_channelsD_Ldata,R16
	.dbline 5469
; 	// clear watchdog timer, just in case
;  	index++;
	inc R20
	.dbline 5470
; 	WDR();
	wdr
	.dbline 5472
; 	
; 	mix_channelsD_Rdata = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	sts _mix_channelsD_Rdata,R16
	.dbline 5473
; 	index++;
	inc R20
	.dbline 5475
; 		
; 	array_index=0;
	.dbline 5477
; 	// clear watchdog timer, just in case
; 	WDR();
	wdr
	xjmp L1746
L1745:
	.dbline 5479
	.dbline 5480
	mov R16,R20
	clr R17
	xcall _EEPROMread
	ldi R24,<_mix_gainD
	ldi R25,>_mix_gainD
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 5481
	inc R20
	.dbline 5482
	inc R22
	.dbline 5483
L1746:
	.dbline 5479
; 	    
; 	while (array_index < 8){
	cpi R22,8
	brlo L1745
	.dbline 5485
; 	  mix_gainD[array_index] = EEPROMread(index);
; 	  index++;
; 	  array_index++;
; 	  }
; 	  
; 	  array_index=0;
	clr R22
	.dbline 5487
; 	  // clear watchdog timer, just in case
; 	  WDR();
	wdr
	xjmp L1749
L1748:
	.dbline 5489
	.dbline 5490
	mov R16,R20
	clr R17
	xcall _EEPROMread
	ldi R24,<_mix_gainD_R
	ldi R25,>_mix_gainD_R
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 5491
	inc R20
	.dbline 5492
	inc R22
	.dbline 5493
L1749:
	.dbline 5489
; 	    
; 	while (array_index < 8){
	cpi R22,8
	brlo L1748
	.dbline 5494
; 	  mix_gainD_R[array_index] = EEPROMread(index);
; 	  index++;
; 	  array_index++;
; 	  }
; 	}
L1743:
	.dbline 5496
; 	
;   UART0_enable();
	xcall _UART0_enable
	.dbline 5497
;   SPI_enable();
	xcall _SPI_enable
	.dbline -2
L1718:
	xcall pop_gset3
	.dbline 0 ; func end
	ret
	.dbsym r data 10 c
	.dbsym r index 20 c
	.dbsym r array_index 22 c
	.dbend
	.dbfunc e RECALL _RECALL fc
;          data1 -> y+0
;    array_index -> R20
;          index -> R22
;         offset -> R10
	.even
_RECALL::
	xcall push_gset3
	mov R10,R16
	sbiw R28,8
	.dbline -1
	.dbline 5502
; 	
; }
; /*************************************************************/
; unsigned char RECALL(unsigned char offset)
; {
	.dbline 5503
;  unsigned char index = offset, array_index = 0;
	mov R22,R10
	.dbline 5503
	clr R20
	xjmp L1753
L1752:
	.dbline 5506
	.dbline 5507
	mov R2,R22
	clr R3
	mov R16,R10
	clr R17
	add R16,R2
	adc R17,R3
	xcall _EEPROMread
	movw R24,R28
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 5508
	inc R22
	.dbline 5509
	inc R20
	.dbline 5512
	wdr
	.dbline 5513
L1753:
	.dbline 5506
;  unsigned char data1[CHANNELS];
;  
;  while (index < (offset + 8)){
	mov R24,R10
	subi R24,248    ; addi 8
	cp R22,R24
	brlo L1752
	.dbline 5515
;  	data1[array_index] = EEPROMread(offset+index);
; 	index++;
; 	array_index++;
; 	
; 	// clear watchdog timer, just in case
; 	WDR();
; 	}
; 
;  return data1[CHANNELS];
	ldd R16,y+8
	.dbline -2
L1751:
	adiw R28,8
	xcall pop_gset3
	.dbline 0 ; func end
	ret
	.dbsym l data1 0 A[8:8]c
	.dbsym r array_index 20 c
	.dbsym r index 22 c
	.dbsym r offset 10 c
	.dbend
	.dbfunc e SAVE_MODE_IN_EEPROM _SAVE_MODE_IN_EEPROM fV
	.even
_SAVE_MODE_IN_EEPROM::
	.dbline -1
	.dbline 5519
; }
; /*************************************************************/
; void SAVE_MODE_IN_EEPROM(void)
; {
	.dbline 5521
;  
;  UART0_disable();
	xcall _UART0_disable
	.dbline 5522
;  SPI_disable();
	xcall _SPI_disable
	xjmp L1758
L1757:
	.dbline 5526
	wdr
L1758:
	.dbline 5525
;  
;  // Store key information, if startup does not read 0xAA at address 64 do not allow information to be read from EEPROM
;    	while (EEPROMwrite(KEY_ADDRESS_MODE, KEY))
	ldi R18,170
	ldi R16,230
	ldi R17,0
	xcall _EEPROMwrite
	cpi R16,0
	cpc R16,R17
	brne L1757
X96:
	.dbline 5528
; 		WDR();
; 	
; 	WDR();
	wdr
	.dbline 5529
;  	SAVE_DATA(MODE_ADDRESS, mode);
	lds R18,_mode
	ldi R16,229
	xcall _SAVE_DATA
	.dbline 5530
; 	WDR();
	wdr
	.dbline 5531
; 	SAVE_DATA(OUTPUT_ADDRESS, output);
	lds R18,_output
	ldi R16,228
	xcall _SAVE_DATA
	.dbline 5532
; 	WDR();
	wdr
	.dbline 5533
; 	SAVE_DATA(DIM_ADDRESS, dim);
	lds R18,_dim
	ldi R16,227
	xcall _SAVE_DATA
	.dbline 5534
; 	WDR();
	wdr
	.dbline 5535
; 	SAVE_DATA(SPEAKER_ADDRESS, speaker);
	lds R18,_speaker
	ldi R16,226
	xcall _SAVE_DATA
	.dbline 5536
; 	WDR();
	wdr
	.dbline 5537
; 	SAVE_DATA(MONITOR_ADDRESS, monitor_output);
	lds R18,_monitor_output
	ldi R16,225
	xcall _SAVE_DATA
	.dbline 5538
; 	WDR();
	wdr
	.dbline 5539
; 	SAVE_DATA(REFERENCE_ADDRESS, reference);
	lds R18,_reference
	ldi R16,224
	xcall _SAVE_DATA
	.dbline 5540
; 	WDR();
	wdr
	.dbline 5542
; 		
;  UART0_enable();
	xcall _UART0_enable
	.dbline 5543
;  SPI_enable();
	xcall _SPI_enable
	.dbline -2
L1756:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e SAVE_DATA _SAVE_DATA fV
;          data1 -> R20
;       address1 -> R22
	.even
_SAVE_DATA::
	xcall push_gset2
	mov R20,R18
	mov R22,R16
	.dbline -1
	.dbline 5548
;  	
; }
; /*************************************************************/
; void SAVE_DATA(unsigned char address1, unsigned char data1)
; {
	xjmp L1762
L1761:
	.dbline 5550
	wdr
L1762:
	.dbline 5549
;  while (EEPROMwrite(address1, data1))
	mov R18,R20
	mov R16,R22
	clr R17
	xcall _EEPROMwrite
	cpi R16,0
	cpc R16,R17
	brne L1761
X97:
	.dbline -2
L1760:
	xcall pop_gset2
	.dbline 0 ; func end
	ret
	.dbsym r data1 20 c
	.dbsym r address1 22 c
	.dbend
	.dbfunc e RECALL_MODE_FROM_EEPROM _RECALL_MODE_FROM_EEPROM fV
;           data -> R20
	.even
_RECALL_MODE_FROM_EEPROM::
	xcall push_gset1
	.dbline -1
	.dbline 5554
; 	WDR();
; }
; /*************************************************************/
; void RECALL_MODE_FROM_EEPROM(void)
; {
	.dbline 5557
;  unsigned char data;
;  
;  UART0_disable();
	xcall _UART0_disable
	.dbline 5558
;  SPI_disable();
	xcall _SPI_disable
	.dbline 5560
; 	
;  data = EEPROMread(KEY_ADDRESS_MODE);		// check if valid data has been stored in EEPROM
	ldi R16,230
	ldi R17,0
	xcall _EEPROMread
	mov R20,R16
	.dbline 5562
;  
;  if (data == KEY){
	cpi R16,170
	brne L1765
	.dbline 5562
	.dbline 5563
;  	WDR();
	wdr
	.dbline 5564
; 	mode = EEPROMread(MODE_ADDRESS);
	ldi R16,229
	ldi R17,0
	xcall _EEPROMread
	sts _mode,R16
	.dbline 5565
; 	WDR();
	wdr
	.dbline 5566
; 	output = EEPROMread(OUTPUT_ADDRESS);
	ldi R16,228
	ldi R17,0
	xcall _EEPROMread
	sts _output,R16
	.dbline 5567
; 	WDR();
	wdr
	.dbline 5568
; 	dim = EEPROMread(DIM_ADDRESS);
	ldi R16,227
	ldi R17,0
	xcall _EEPROMread
	sts _dim,R16
	.dbline 5569
; 	WDR();
	wdr
	.dbline 5570
; 	speaker = EEPROMread(SPEAKER_ADDRESS);
	ldi R16,226
	ldi R17,0
	xcall _EEPROMread
	sts _speaker,R16
	.dbline 5571
; 	WDR();
	wdr
	.dbline 5572
; 	monitor_output = EEPROMread(MONITOR_ADDRESS);
	ldi R16,225
	ldi R17,0
	xcall _EEPROMread
	sts _monitor_output,R16
	.dbline 5573
; 	WDR();
	wdr
	.dbline 5574
; 	reference = EEPROMread(REFERENCE_ADDRESS);
	ldi R16,224
	ldi R17,0
	xcall _EEPROMread
	sts _reference,R16
	.dbline 5575
; 	WDR();
	wdr
	.dbline 5576
; 	input_type = EEPROMread(SOURCE_ADDRESS);
	ldi R16,223
	ldi R17,0
	xcall _EEPROMread
	sts _input_type,R16
	.dbline 5577
; 	WDR();
	wdr
	.dbline 5578
; 	}
L1765:
	.dbline 5580
; 
;  UART0_enable();
	xcall _UART0_enable
	.dbline 5581
;  SPI_enable();
	xcall _SPI_enable
	.dbline -2
L1764:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r data 20 c
	.dbend
	.dbfunc e main _main fV
	.even
_main::
	.dbline -1
	.dbline 5588
; 	
; }
; /*****************************************************************/
; /*			MAIN PROGRAM STARTS HERE							 */
; /*****************************************************************/
; void main()
; {
	.dbline 5589
;  	initialization();
	xcall _initialization
	.dbline 5591
;  	
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 5592
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 5593
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 5595
; 	
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 5596
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 5597
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 5599
; 	
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 5600
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 5601
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 5603
; 	
; 	CONFIGURE_ALTERA();
	xcall _CONFIGURE_ALTERA
	.dbline 5606
; 	//LOAD_ALTERA();
; 	//initialize the audio reciever
;  	init_CS8416();
	xcall _init_CS8416
	.dbline 5608
;  	//initialize the DSP
; 	RESET_SHARC();
	xcall _RESET_SHARC
	.dbline 5609
; 	RECALL_MODE_FROM_EEPROM();
	xcall _RECALL_MODE_FROM_EEPROM
	.dbline 5610
; 	RECALL_MIX_FROM_EEPROM();
	xcall _RECALL_MIX_FROM_EEPROM
	xjmp L1769
L1768:
	.dbline 5613
	.dbline 5614
	wdr
	.dbline 5618
	xcall _CS8416_READ_LOCK_ALL
	sts _Astatus,R16
	.dbline 5619
	xcall _RESET_CS8416_REF
	.dbline 5620
	lds R2,_Astatus
	sts _Adata,R2
	.dbline 5621
	xcall _TRANSLATE_AUDIO_INPUT_TYPE
	.dbline 5622
	lds R16,_Astatus
	xcall _ISOLATE_INPUT_STATUS
	sts _Astatus,R16
	.dbline 5623
	xcall _TRANSLATE_AUDIO_REFERENCE_INPUT
	.dbline 5624
	xcall _RESET_CS8416
	.dbline 5626
	wdr
	.dbline 5645
	xcall _ALTERA_TRANSLATE_UART0
	.dbline 5646
	xcall _ALTERA_SORT
	.dbline 5647
	xcall _ALTERA_read_write
	.dbline 5648
	xcall _ALIGNMENT_CHECK
	sts _error0,R16
	.dbline 5669
	in R16,0x1
	xcall _DOLBY_error
	sts _Dstatus,R16
	.dbline 5670
	xcall _SPI_translation
	.dbline 5671
	xcall _Metadata_translation
	.dbline 5673
	wdr
	.dbline 5679
	ldi R16,<_uart_rx_buffer0
	ldi R17,>_uart_rx_buffer0
	xcall _UART0_translate
	.dbline 5680
	xcall _UART0_setup
	.dbline 5681
	xcall _UART0_transmit_counter
	.dbline 5683
	wdr
	.dbline 5686
	xcall _SAVE_MIX_IN_EEPROM
	.dbline 5687
	xcall _SPI_control
	.dbline 5689
L1769:
	.dbline 5612
	xjmp L1768
X98:
	.dbline -2
L1767:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v105w\v105.c
_pinput::
	.blkb 1
	.dbsym e pinput _pinput c
_mix_channelsD_Rdata::
	.blkb 1
	.dbsym e mix_channelsD_Rdata _mix_channelsD_Rdata c
_mix_channelsC_Rdata::
	.blkb 1
	.dbsym e mix_channelsC_Rdata _mix_channelsC_Rdata c
_mix_channelsB_Rdata::
	.blkb 1
	.dbsym e mix_channelsB_Rdata _mix_channelsB_Rdata c
_mix_channelsA_Rdata::
	.blkb 1
	.dbsym e mix_channelsA_Rdata _mix_channelsA_Rdata c
_mix_channelsD_R::
	.blkb 8
	.dbsym e mix_channelsD_R _mix_channelsD_R A[8:8]c
_mix_channelsC_R::
	.blkb 8
	.dbsym e mix_channelsC_R _mix_channelsC_R A[8:8]c
_mix_channelsB_R::
	.blkb 8
	.dbsym e mix_channelsB_R _mix_channelsB_R A[8:8]c
_mix_channelsA_R::
	.blkb 8
	.dbsym e mix_channelsA_R _mix_channelsA_R A[8:8]c
_mix_gainD_R::
	.blkb 8
	.dbsym e mix_gainD_R _mix_gainD_R A[8:8]c
_mix_gainC_R::
	.blkb 8
	.dbsym e mix_gainC_R _mix_gainC_R A[8:8]c
_mix_gainB_R::
	.blkb 8
	.dbsym e mix_gainB_R _mix_gainB_R A[8:8]c
_mix_gainA_R::
	.blkb 8
	.dbsym e mix_gainA_R _mix_gainA_R A[8:8]c
_mix_gainD::
	.blkb 8
	.dbsym e mix_gainD _mix_gainD A[8:8]c
_mix_gainC::
	.blkb 8
	.dbsym e mix_gainC _mix_gainC A[8:8]c
_mix_gainB::
	.blkb 8
	.dbsym e mix_gainB _mix_gainB A[8:8]c
_mix_gainA::
	.blkb 8
	.dbsym e mix_gainA _mix_gainA A[8:8]c
_mix_channelsD_Ldata::
	.blkb 1
	.dbsym e mix_channelsD_Ldata _mix_channelsD_Ldata c
_mix_channelsC_Ldata::
	.blkb 1
	.dbsym e mix_channelsC_Ldata _mix_channelsC_Ldata c
_mix_channelsB_Ldata::
	.blkb 1
	.dbsym e mix_channelsB_Ldata _mix_channelsB_Ldata c
_mix_channelsA_Ldata::
	.blkb 1
	.dbsym e mix_channelsA_Ldata _mix_channelsA_Ldata c
_mix_channelsD_L::
	.blkb 8
	.dbsym e mix_channelsD_L _mix_channelsD_L A[8:8]c
_mix_channelsC_L::
	.blkb 8
	.dbsym e mix_channelsC_L _mix_channelsC_L A[8:8]c
_mix_channelsB_L::
	.blkb 8
	.dbsym e mix_channelsB_L _mix_channelsB_L A[8:8]c
_mix_channelsA_L::
	.blkb 8
	.dbsym e mix_channelsA_L _mix_channelsA_L A[8:8]c
_extended_bitstream_request::
	.blkb 1
	.dbsym e extended_bitstream_request _extended_bitstream_request c
_receive_in::
	.blkb 1
	.dbsym e receive_in _receive_in c
_buffer_full::
	.blkb 1
	.dbsym e buffer_full _buffer_full c
_frame_sync2::
	.blkb 1
	.dbsym e frame_sync2 _frame_sync2 c
_frame_sync1::
	.blkb 1
	.dbsym e frame_sync1 _frame_sync1 c
_frame_sync::
	.blkb 1
	.dbsym e frame_sync _frame_sync c
_mixlevel::
	.blkb 1
	.dbsym e mixlevel _mixlevel c
_RAW_dolby_surround_mode8::
	.blkb 1
	.dbsym e RAW_dolby_surround_mode8 _RAW_dolby_surround_mode8 c
_RAW_dolby_surround_mode7::
	.blkb 1
	.dbsym e RAW_dolby_surround_mode7 _RAW_dolby_surround_mode7 c
_RAW_dolby_surround_mode6::
	.blkb 1
	.dbsym e RAW_dolby_surround_mode6 _RAW_dolby_surround_mode6 c
_RAW_dolby_surround_mode5::
	.blkb 1
	.dbsym e RAW_dolby_surround_mode5 _RAW_dolby_surround_mode5 c
_RAW_dolby_surround_mode4::
	.blkb 1
	.dbsym e RAW_dolby_surround_mode4 _RAW_dolby_surround_mode4 c
_RAW_dolby_surround_mode3::
	.blkb 1
	.dbsym e RAW_dolby_surround_mode3 _RAW_dolby_surround_mode3 c
_RAW_dolby_surround_mode2::
	.blkb 1
	.dbsym e RAW_dolby_surround_mode2 _RAW_dolby_surround_mode2 c
_RAW_dolby_surround_mode1::
	.blkb 1
	.dbsym e RAW_dolby_surround_mode1 _RAW_dolby_surround_mode1 c
_dolby_surround_mode::
	.blkb 1
	.dbsym e dolby_surround_mode _dolby_surround_mode c
_RAW_end_gain7_2::
	.blkb 1
	.dbsym e RAW_end_gain7_2 _RAW_end_gain7_2 c
_RAW_end_gain6_2::
	.blkb 1
	.dbsym e RAW_end_gain6_2 _RAW_end_gain6_2 c
_RAW_end_gain5_2::
	.blkb 1
	.dbsym e RAW_end_gain5_2 _RAW_end_gain5_2 c
_RAW_end_gain4_2::
	.blkb 1
	.dbsym e RAW_end_gain4_2 _RAW_end_gain4_2 c
_RAW_end_gain3_2::
	.blkb 1
	.dbsym e RAW_end_gain3_2 _RAW_end_gain3_2 c
_RAW_end_gain2_2::
	.blkb 1
	.dbsym e RAW_end_gain2_2 _RAW_end_gain2_2 c
_RAW_end_gain1_2::
	.blkb 1
	.dbsym e RAW_end_gain1_2 _RAW_end_gain1_2 c
_RAW_end_gain8_2::
	.blkb 1
	.dbsym e RAW_end_gain8_2 _RAW_end_gain8_2 c
_end_gain::
	.blkb 2
	.dbsym e end_gain _end_gain i
_RAW_end_gain7_1::
	.blkb 1
	.dbsym e RAW_end_gain7_1 _RAW_end_gain7_1 c
_RAW_end_gain6_1::
	.blkb 1
	.dbsym e RAW_end_gain6_1 _RAW_end_gain6_1 c
_RAW_end_gain5_1::
	.blkb 1
	.dbsym e RAW_end_gain5_1 _RAW_end_gain5_1 c
_RAW_end_gain4_1::
	.blkb 1
	.dbsym e RAW_end_gain4_1 _RAW_end_gain4_1 c
_RAW_end_gain3_1::
	.blkb 1
	.dbsym e RAW_end_gain3_1 _RAW_end_gain3_1 c
_RAW_end_gain2_1::
	.blkb 1
	.dbsym e RAW_end_gain2_1 _RAW_end_gain2_1 c
_RAW_end_gain1_1::
	.blkb 1
	.dbsym e RAW_end_gain1_1 _RAW_end_gain1_1 c
_RAW_end_gain8_1::
	.blkb 1
	.dbsym e RAW_end_gain8_1 _RAW_end_gain8_1 c
_RAW_begin_gain7_2::
	.blkb 1
	.dbsym e RAW_begin_gain7_2 _RAW_begin_gain7_2 c
_RAW_begin_gain6_2::
	.blkb 1
	.dbsym e RAW_begin_gain6_2 _RAW_begin_gain6_2 c
_RAW_begin_gain5_2::
	.blkb 1
	.dbsym e RAW_begin_gain5_2 _RAW_begin_gain5_2 c
_RAW_begin_gain4_2::
	.blkb 1
	.dbsym e RAW_begin_gain4_2 _RAW_begin_gain4_2 c
_RAW_begin_gain3_2::
	.blkb 1
	.dbsym e RAW_begin_gain3_2 _RAW_begin_gain3_2 c
_RAW_begin_gain2_2::
	.blkb 1
	.dbsym e RAW_begin_gain2_2 _RAW_begin_gain2_2 c
_RAW_begin_gain1_2::
	.blkb 1
	.dbsym e RAW_begin_gain1_2 _RAW_begin_gain1_2 c
_RAW_begin_gain8_2::
	.blkb 1
	.dbsym e RAW_begin_gain8_2 _RAW_begin_gain8_2 c
_begin_gain::
	.blkb 2
	.dbsym e begin_gain _begin_gain i
_RAW_begin_gain7_1::
	.blkb 1
	.dbsym e RAW_begin_gain7_1 _RAW_begin_gain7_1 c
_RAW_begin_gain6_1::
	.blkb 1
	.dbsym e RAW_begin_gain6_1 _RAW_begin_gain6_1 c
_RAW_begin_gain5_1::
	.blkb 1
	.dbsym e RAW_begin_gain5_1 _RAW_begin_gain5_1 c
_RAW_begin_gain4_1::
	.blkb 1
	.dbsym e RAW_begin_gain4_1 _RAW_begin_gain4_1 c
_RAW_begin_gain3_1::
	.blkb 1
	.dbsym e RAW_begin_gain3_1 _RAW_begin_gain3_1 c
_RAW_begin_gain2_1::
	.blkb 1
	.dbsym e RAW_begin_gain2_1 _RAW_begin_gain2_1 c
_RAW_begin_gain1_1::
	.blkb 1
	.dbsym e RAW_begin_gain1_1 _RAW_begin_gain1_1 c
_RAW_begin_gain8_1::
	.blkb 1
	.dbsym e RAW_begin_gain8_1 _RAW_begin_gain8_1 c
_RAW_surround_90_phase_shift8::
	.blkb 1
	.dbsym e RAW_surround_90_phase_shift8 _RAW_surround_90_phase_shift8 c
_RAW_surround_90_phase_shift7::
	.blkb 1
	.dbsym e RAW_surround_90_phase_shift7 _RAW_surround_90_phase_shift7 c
_RAW_surround_90_phase_shift6::
	.blkb 1
	.dbsym e RAW_surround_90_phase_shift6 _RAW_surround_90_phase_shift6 c
_RAW_surround_90_phase_shift5::
	.blkb 1
	.dbsym e RAW_surround_90_phase_shift5 _RAW_surround_90_phase_shift5 c
_RAW_surround_90_phase_shift4::
	.blkb 1
	.dbsym e RAW_surround_90_phase_shift4 _RAW_surround_90_phase_shift4 c
_RAW_surround_90_phase_shift3::
	.blkb 1
	.dbsym e RAW_surround_90_phase_shift3 _RAW_surround_90_phase_shift3 c
_RAW_surround_90_phase_shift2::
	.blkb 1
	.dbsym e RAW_surround_90_phase_shift2 _RAW_surround_90_phase_shift2 c
_RAW_surround_90_phase_shift1::
	.blkb 1
	.dbsym e RAW_surround_90_phase_shift1 _RAW_surround_90_phase_shift1 c
_RAW_surround_90_phase_shift::
	.blkb 1
	.dbsym e RAW_surround_90_phase_shift _RAW_surround_90_phase_shift c
_RAW_surround_3db_attn8::
	.blkb 1
	.dbsym e RAW_surround_3db_attn8 _RAW_surround_3db_attn8 c
_RAW_surround_3db_attn7::
	.blkb 1
	.dbsym e RAW_surround_3db_attn7 _RAW_surround_3db_attn7 c
_RAW_surround_3db_attn6::
	.blkb 1
	.dbsym e RAW_surround_3db_attn6 _RAW_surround_3db_attn6 c
_RAW_surround_3db_attn5::
	.blkb 1
	.dbsym e RAW_surround_3db_attn5 _RAW_surround_3db_attn5 c
_RAW_surround_3db_attn4::
	.blkb 1
	.dbsym e RAW_surround_3db_attn4 _RAW_surround_3db_attn4 c
_RAW_surround_3db_attn3::
	.blkb 1
	.dbsym e RAW_surround_3db_attn3 _RAW_surround_3db_attn3 c
_RAW_surround_3db_attn2::
	.blkb 1
	.dbsym e RAW_surround_3db_attn2 _RAW_surround_3db_attn2 c
_RAW_surround_3db_attn1::
	.blkb 1
	.dbsym e RAW_surround_3db_attn1 _RAW_surround_3db_attn1 c
_RAW_surround_3db_attn::
	.blkb 1
	.dbsym e RAW_surround_3db_attn _RAW_surround_3db_attn c
_RAW_LFE_lowpass_filter8::
	.blkb 1
	.dbsym e RAW_LFE_lowpass_filter8 _RAW_LFE_lowpass_filter8 c
_RAW_LFE_lowpass_filter7::
	.blkb 1
	.dbsym e RAW_LFE_lowpass_filter7 _RAW_LFE_lowpass_filter7 c
_RAW_LFE_lowpass_filter6::
	.blkb 1
	.dbsym e RAW_LFE_lowpass_filter6 _RAW_LFE_lowpass_filter6 c
_RAW_LFE_lowpass_filter5::
	.blkb 1
	.dbsym e RAW_LFE_lowpass_filter5 _RAW_LFE_lowpass_filter5 c
_RAW_LFE_lowpass_filter4::
	.blkb 1
	.dbsym e RAW_LFE_lowpass_filter4 _RAW_LFE_lowpass_filter4 c
_RAW_LFE_lowpass_filter3::
	.blkb 1
	.dbsym e RAW_LFE_lowpass_filter3 _RAW_LFE_lowpass_filter3 c
_RAW_LFE_lowpass_filter2::
	.blkb 1
	.dbsym e RAW_LFE_lowpass_filter2 _RAW_LFE_lowpass_filter2 c
_RAW_LFE_lowpass_filter1::
	.blkb 1
	.dbsym e RAW_LFE_lowpass_filter1 _RAW_LFE_lowpass_filter1 c
_RAW_LFE_lowpass_filter::
	.blkb 1
	.dbsym e RAW_LFE_lowpass_filter _RAW_LFE_lowpass_filter c
_RAW_bandwidth_lowpass_filter8::
	.blkb 1
	.dbsym e RAW_bandwidth_lowpass_filter8 _RAW_bandwidth_lowpass_filter8 c
_RAW_bandwidth_lowpass_filter7::
	.blkb 1
	.dbsym e RAW_bandwidth_lowpass_filter7 _RAW_bandwidth_lowpass_filter7 c
_RAW_bandwidth_lowpass_filter6::
	.blkb 1
	.dbsym e RAW_bandwidth_lowpass_filter6 _RAW_bandwidth_lowpass_filter6 c
_RAW_bandwidth_lowpass_filter5::
	.blkb 1
	.dbsym e RAW_bandwidth_lowpass_filter5 _RAW_bandwidth_lowpass_filter5 c
_RAW_bandwidth_lowpass_filter4::
	.blkb 1
	.dbsym e RAW_bandwidth_lowpass_filter4 _RAW_bandwidth_lowpass_filter4 c
_RAW_bandwidth_lowpass_filter3::
	.blkb 1
	.dbsym e RAW_bandwidth_lowpass_filter3 _RAW_bandwidth_lowpass_filter3 c
_RAW_bandwidth_lowpass_filter2::
	.blkb 1
	.dbsym e RAW_bandwidth_lowpass_filter2 _RAW_bandwidth_lowpass_filter2 c
_RAW_bandwidth_lowpass_filter1::
	.blkb 1
	.dbsym e RAW_bandwidth_lowpass_filter1 _RAW_bandwidth_lowpass_filter1 c
_RAW_bandwidth_lowpass_filter::
	.blkb 1
	.dbsym e RAW_bandwidth_lowpass_filter _RAW_bandwidth_lowpass_filter c
_RAW_DC_highpass_filter8::
	.blkb 1
	.dbsym e RAW_DC_highpass_filter8 _RAW_DC_highpass_filter8 c
_RAW_DC_highpass_filter7::
	.blkb 1
	.dbsym e RAW_DC_highpass_filter7 _RAW_DC_highpass_filter7 c
_RAW_DC_highpass_filter6::
	.blkb 1
	.dbsym e RAW_DC_highpass_filter6 _RAW_DC_highpass_filter6 c
_RAW_DC_highpass_filter5::
	.blkb 1
	.dbsym e RAW_DC_highpass_filter5 _RAW_DC_highpass_filter5 c
_RAW_DC_highpass_filter4::
	.blkb 1
	.dbsym e RAW_DC_highpass_filter4 _RAW_DC_highpass_filter4 c
_RAW_DC_highpass_filter3::
	.blkb 1
	.dbsym e RAW_DC_highpass_filter3 _RAW_DC_highpass_filter3 c
_RAW_DC_highpass_filter2::
	.blkb 1
	.dbsym e RAW_DC_highpass_filter2 _RAW_DC_highpass_filter2 c
_RAW_DC_highpass_filter1::
	.blkb 1
	.dbsym e RAW_DC_highpass_filter1 _RAW_DC_highpass_filter1 c
_RAW_DC_highpass_filter::
	.blkb 1
	.dbsym e RAW_DC_highpass_filter _RAW_DC_highpass_filter c
_RAW_copyright8::
	.blkb 1
	.dbsym e RAW_copyright8 _RAW_copyright8 c
_RAW_copyright7::
	.blkb 1
	.dbsym e RAW_copyright7 _RAW_copyright7 c
_RAW_copyright6::
	.blkb 1
	.dbsym e RAW_copyright6 _RAW_copyright6 c
_RAW_copyright5::
	.blkb 1
	.dbsym e RAW_copyright5 _RAW_copyright5 c
_RAW_copyright4::
	.blkb 1
	.dbsym e RAW_copyright4 _RAW_copyright4 c
_RAW_copyright3::
	.blkb 1
	.dbsym e RAW_copyright3 _RAW_copyright3 c
_RAW_copyright2::
	.blkb 1
	.dbsym e RAW_copyright2 _RAW_copyright2 c
_RAW_copyright1::
	.blkb 1
	.dbsym e RAW_copyright1 _RAW_copyright1 c
_RAW_copyright::
	.blkb 1
	.dbsym e RAW_copyright _RAW_copyright c
_RAW_original_bitstream8::
	.blkb 1
	.dbsym e RAW_original_bitstream8 _RAW_original_bitstream8 c
_RAW_original_bitstream7::
	.blkb 1
	.dbsym e RAW_original_bitstream7 _RAW_original_bitstream7 c
_RAW_original_bitstream6::
	.blkb 1
	.dbsym e RAW_original_bitstream6 _RAW_original_bitstream6 c
_RAW_original_bitstream5::
	.blkb 1
	.dbsym e RAW_original_bitstream5 _RAW_original_bitstream5 c
_RAW_original_bitstream4::
	.blkb 1
	.dbsym e RAW_original_bitstream4 _RAW_original_bitstream4 c
_RAW_original_bitstream3::
	.blkb 1
	.dbsym e RAW_original_bitstream3 _RAW_original_bitstream3 c
_RAW_original_bitstream2::
	.blkb 1
	.dbsym e RAW_original_bitstream2 _RAW_original_bitstream2 c
_RAW_original_bitstream1::
	.blkb 1
	.dbsym e RAW_original_bitstream1 _RAW_original_bitstream1 c
_RAW_original_bitstream::
	.blkb 1
	.dbsym e RAW_original_bitstream _RAW_original_bitstream c
_RAW_compression_gain_exist7::
	.blkb 1
	.dbsym e RAW_compression_gain_exist7 _RAW_compression_gain_exist7 c
_RAW_compression_gain_exist6::
	.blkb 1
	.dbsym e RAW_compression_gain_exist6 _RAW_compression_gain_exist6 c
_RAW_compression_gain_exist5::
	.blkb 1
	.dbsym e RAW_compression_gain_exist5 _RAW_compression_gain_exist5 c
_RAW_compression_gain_exist4::
	.blkb 1
	.dbsym e RAW_compression_gain_exist4 _RAW_compression_gain_exist4 c
_RAW_compression_gain_exist3::
	.blkb 1
	.dbsym e RAW_compression_gain_exist3 _RAW_compression_gain_exist3 c
_RAW_compression_gain_exist2::
	.blkb 1
	.dbsym e RAW_compression_gain_exist2 _RAW_compression_gain_exist2 c
_RAW_compression_gain_exist1::
	.blkb 1
	.dbsym e RAW_compression_gain_exist1 _RAW_compression_gain_exist1 c
_RAW_compression_gain_exist8::
	.blkb 1
	.dbsym e RAW_compression_gain_exist8 _RAW_compression_gain_exist8 c
_RAW_compression_gain8::
	.blkb 1
	.dbsym e RAW_compression_gain8 _RAW_compression_gain8 c
_RAW_compression_gain7::
	.blkb 1
	.dbsym e RAW_compression_gain7 _RAW_compression_gain7 c
_RAW_compression_gain6::
	.blkb 1
	.dbsym e RAW_compression_gain6 _RAW_compression_gain6 c
_RAW_compression_gain5::
	.blkb 1
	.dbsym e RAW_compression_gain5 _RAW_compression_gain5 c
_RAW_compression_gain4::
	.blkb 1
	.dbsym e RAW_compression_gain4 _RAW_compression_gain4 c
_RAW_compression_gain3::
	.blkb 1
	.dbsym e RAW_compression_gain3 _RAW_compression_gain3 c
_RAW_compression_gain2::
	.blkb 1
	.dbsym e RAW_compression_gain2 _RAW_compression_gain2 c
_RAW_compression_gain1::
	.blkb 1
	.dbsym e RAW_compression_gain1 _RAW_compression_gain1 c
_RAW_compression_gain::
	.blkb 1
	.dbsym e RAW_compression_gain _RAW_compression_gain c
_RAW_dynamic_range_gain_exist8::
	.blkb 1
	.dbsym e RAW_dynamic_range_gain_exist8 _RAW_dynamic_range_gain_exist8 c
_RAW_dynamic_range_gain_exist7::
	.blkb 1
	.dbsym e RAW_dynamic_range_gain_exist7 _RAW_dynamic_range_gain_exist7 c
_RAW_dynamic_range_gain_exist6::
	.blkb 1
	.dbsym e RAW_dynamic_range_gain_exist6 _RAW_dynamic_range_gain_exist6 c
_RAW_dynamic_range_gain_exist5::
	.blkb 1
	.dbsym e RAW_dynamic_range_gain_exist5 _RAW_dynamic_range_gain_exist5 c
_RAW_dynamic_range_gain_exist4::
	.blkb 1
	.dbsym e RAW_dynamic_range_gain_exist4 _RAW_dynamic_range_gain_exist4 c
_RAW_dynamic_range_gain_exist3::
	.blkb 1
	.dbsym e RAW_dynamic_range_gain_exist3 _RAW_dynamic_range_gain_exist3 c
_RAW_dynamic_range_gain_exist2::
	.blkb 1
	.dbsym e RAW_dynamic_range_gain_exist2 _RAW_dynamic_range_gain_exist2 c
_RAW_dynamic_range_gain_exist1::
	.blkb 1
	.dbsym e RAW_dynamic_range_gain_exist1 _RAW_dynamic_range_gain_exist1 c
_RAW_dynamic_range_gain_exist::
	.blkb 1
	.dbsym e RAW_dynamic_range_gain_exist _RAW_dynamic_range_gain_exist c
_RAW_dynamic_range_gain8::
	.blkb 1
	.dbsym e RAW_dynamic_range_gain8 _RAW_dynamic_range_gain8 c
_RAW_dynamic_range_gain7::
	.blkb 1
	.dbsym e RAW_dynamic_range_gain7 _RAW_dynamic_range_gain7 c
_RAW_dynamic_range_gain6::
	.blkb 1
	.dbsym e RAW_dynamic_range_gain6 _RAW_dynamic_range_gain6 c
_RAW_dynamic_range_gain5::
	.blkb 1
	.dbsym e RAW_dynamic_range_gain5 _RAW_dynamic_range_gain5 c
_RAW_dynamic_range_gain4::
	.blkb 1
	.dbsym e RAW_dynamic_range_gain4 _RAW_dynamic_range_gain4 c
_RAW_dynamic_range_gain3::
	.blkb 1
	.dbsym e RAW_dynamic_range_gain3 _RAW_dynamic_range_gain3 c
_RAW_dynamic_range_gain2::
	.blkb 1
	.dbsym e RAW_dynamic_range_gain2 _RAW_dynamic_range_gain2 c
_RAW_dynamic_range_gain1::
	.blkb 1
	.dbsym e RAW_dynamic_range_gain1 _RAW_dynamic_range_gain1 c
_RAW_dynamic_range_gain::
	.blkb 1
	.dbsym e RAW_dynamic_range_gain _RAW_dynamic_range_gain c
_RAW_DD_lo_ro_surround_mix8::
	.blkb 1
	.dbsym e RAW_DD_lo_ro_surround_mix8 _RAW_DD_lo_ro_surround_mix8 c
_RAW_DD_lo_ro_surround_mix7::
	.blkb 1
	.dbsym e RAW_DD_lo_ro_surround_mix7 _RAW_DD_lo_ro_surround_mix7 c
_RAW_DD_lo_ro_surround_mix6::
	.blkb 1
	.dbsym e RAW_DD_lo_ro_surround_mix6 _RAW_DD_lo_ro_surround_mix6 c
_RAW_DD_lo_ro_surround_mix5::
	.blkb 1
	.dbsym e RAW_DD_lo_ro_surround_mix5 _RAW_DD_lo_ro_surround_mix5 c
_RAW_DD_lo_ro_surround_mix4::
	.blkb 1
	.dbsym e RAW_DD_lo_ro_surround_mix4 _RAW_DD_lo_ro_surround_mix4 c
_RAW_DD_lo_ro_surround_mix3::
	.blkb 1
	.dbsym e RAW_DD_lo_ro_surround_mix3 _RAW_DD_lo_ro_surround_mix3 c
_RAW_DD_lo_ro_surround_mix2::
	.blkb 1
	.dbsym e RAW_DD_lo_ro_surround_mix2 _RAW_DD_lo_ro_surround_mix2 c
_RAW_DD_lo_ro_surround_mix1::
	.blkb 1
	.dbsym e RAW_DD_lo_ro_surround_mix1 _RAW_DD_lo_ro_surround_mix1 c
_RAW_DD_lo_ro_surround_mix::
	.blkb 1
	.dbsym e RAW_DD_lo_ro_surround_mix _RAW_DD_lo_ro_surround_mix c
_RAW_DD_lo_ro_center_mix8::
	.blkb 1
	.dbsym e RAW_DD_lo_ro_center_mix8 _RAW_DD_lo_ro_center_mix8 c
_RAW_DD_lo_ro_center_mix7::
	.blkb 1
	.dbsym e RAW_DD_lo_ro_center_mix7 _RAW_DD_lo_ro_center_mix7 c
_RAW_DD_lo_ro_center_mix6::
	.blkb 1
	.dbsym e RAW_DD_lo_ro_center_mix6 _RAW_DD_lo_ro_center_mix6 c
_RAW_DD_lo_ro_center_mix5::
	.blkb 1
	.dbsym e RAW_DD_lo_ro_center_mix5 _RAW_DD_lo_ro_center_mix5 c
_RAW_DD_lo_ro_center_mix4::
	.blkb 1
	.dbsym e RAW_DD_lo_ro_center_mix4 _RAW_DD_lo_ro_center_mix4 c
_RAW_DD_lo_ro_center_mix3::
	.blkb 1
	.dbsym e RAW_DD_lo_ro_center_mix3 _RAW_DD_lo_ro_center_mix3 c
_RAW_DD_lo_ro_center_mix2::
	.blkb 1
	.dbsym e RAW_DD_lo_ro_center_mix2 _RAW_DD_lo_ro_center_mix2 c
_RAW_DD_lo_ro_center_mix1::
	.blkb 1
	.dbsym e RAW_DD_lo_ro_center_mix1 _RAW_DD_lo_ro_center_mix1 c
_RAW_DD_lo_ro_center_mix::
	.blkb 1
	.dbsym e RAW_DD_lo_ro_center_mix _RAW_DD_lo_ro_center_mix c
_RAW_DD_stereo_downmix8::
	.blkb 1
	.dbsym e RAW_DD_stereo_downmix8 _RAW_DD_stereo_downmix8 c
_RAW_DD_stereo_downmix7::
	.blkb 1
	.dbsym e RAW_DD_stereo_downmix7 _RAW_DD_stereo_downmix7 c
_RAW_DD_stereo_downmix6::
	.blkb 1
	.dbsym e RAW_DD_stereo_downmix6 _RAW_DD_stereo_downmix6 c
_RAW_DD_stereo_downmix5::
	.blkb 1
	.dbsym e RAW_DD_stereo_downmix5 _RAW_DD_stereo_downmix5 c
_RAW_DD_stereo_downmix4::
	.blkb 1
	.dbsym e RAW_DD_stereo_downmix4 _RAW_DD_stereo_downmix4 c
_RAW_DD_stereo_downmix3::
	.blkb 1
	.dbsym e RAW_DD_stereo_downmix3 _RAW_DD_stereo_downmix3 c
_RAW_DD_stereo_downmix2::
	.blkb 1
	.dbsym e RAW_DD_stereo_downmix2 _RAW_DD_stereo_downmix2 c
_RAW_DD_stereo_downmix1::
	.blkb 1
	.dbsym e RAW_DD_stereo_downmix1 _RAW_DD_stereo_downmix1 c
_RAW_DD_stereo_downmix::
	.blkb 1
	.dbsym e RAW_DD_stereo_downmix _RAW_DD_stereo_downmix c
_RAW_DD_lt_rt_center_mix8::
	.blkb 1
	.dbsym e RAW_DD_lt_rt_center_mix8 _RAW_DD_lt_rt_center_mix8 c
_RAW_DD_lt_rt_center_mix7::
	.blkb 1
	.dbsym e RAW_DD_lt_rt_center_mix7 _RAW_DD_lt_rt_center_mix7 c
_RAW_DD_lt_rt_center_mix6::
	.blkb 1
	.dbsym e RAW_DD_lt_rt_center_mix6 _RAW_DD_lt_rt_center_mix6 c
_RAW_DD_lt_rt_center_mix5::
	.blkb 1
	.dbsym e RAW_DD_lt_rt_center_mix5 _RAW_DD_lt_rt_center_mix5 c
_RAW_DD_lt_rt_center_mix4::
	.blkb 1
	.dbsym e RAW_DD_lt_rt_center_mix4 _RAW_DD_lt_rt_center_mix4 c
_RAW_DD_lt_rt_center_mix3::
	.blkb 1
	.dbsym e RAW_DD_lt_rt_center_mix3 _RAW_DD_lt_rt_center_mix3 c
_RAW_DD_lt_rt_center_mix2::
	.blkb 1
	.dbsym e RAW_DD_lt_rt_center_mix2 _RAW_DD_lt_rt_center_mix2 c
_RAW_DD_lt_rt_center_mix1::
	.blkb 1
	.dbsym e RAW_DD_lt_rt_center_mix1 _RAW_DD_lt_rt_center_mix1 c
_RAW_DD_lt_rt_center_mix::
	.blkb 1
	.dbsym e RAW_DD_lt_rt_center_mix _RAW_DD_lt_rt_center_mix c
_RAW_DD_lt_rt_surround_mix8::
	.blkb 1
	.dbsym e RAW_DD_lt_rt_surround_mix8 _RAW_DD_lt_rt_surround_mix8 c
_RAW_DD_lt_rt_surround_mix7::
	.blkb 1
	.dbsym e RAW_DD_lt_rt_surround_mix7 _RAW_DD_lt_rt_surround_mix7 c
_RAW_DD_lt_rt_surround_mix6::
	.blkb 1
	.dbsym e RAW_DD_lt_rt_surround_mix6 _RAW_DD_lt_rt_surround_mix6 c
_RAW_DD_lt_rt_surround_mix5::
	.blkb 1
	.dbsym e RAW_DD_lt_rt_surround_mix5 _RAW_DD_lt_rt_surround_mix5 c
_RAW_DD_lt_rt_surround_mix4::
	.blkb 1
	.dbsym e RAW_DD_lt_rt_surround_mix4 _RAW_DD_lt_rt_surround_mix4 c
_RAW_DD_lt_rt_surround_mix3::
	.blkb 1
	.dbsym e RAW_DD_lt_rt_surround_mix3 _RAW_DD_lt_rt_surround_mix3 c
_RAW_DD_lt_rt_surround_mix2::
	.blkb 1
	.dbsym e RAW_DD_lt_rt_surround_mix2 _RAW_DD_lt_rt_surround_mix2 c
_RAW_DD_lt_rt_surround_mix1::
	.blkb 1
	.dbsym e RAW_DD_lt_rt_surround_mix1 _RAW_DD_lt_rt_surround_mix1 c
_RAW_DD_lt_rt_surround_mix::
	.blkb 1
	.dbsym e RAW_DD_lt_rt_surround_mix _RAW_DD_lt_rt_surround_mix c
_RAW_rf_overmodulation8::
	.blkb 1
	.dbsym e RAW_rf_overmodulation8 _RAW_rf_overmodulation8 c
_RAW_rf_overmodulation7::
	.blkb 1
	.dbsym e RAW_rf_overmodulation7 _RAW_rf_overmodulation7 c
_RAW_rf_overmodulation6::
	.blkb 1
	.dbsym e RAW_rf_overmodulation6 _RAW_rf_overmodulation6 c
_RAW_rf_overmodulation5::
	.blkb 1
	.dbsym e RAW_rf_overmodulation5 _RAW_rf_overmodulation5 c
_RAW_rf_overmodulation4::
	.blkb 1
	.dbsym e RAW_rf_overmodulation4 _RAW_rf_overmodulation4 c
_RAW_rf_overmodulation3::
	.blkb 1
	.dbsym e RAW_rf_overmodulation3 _RAW_rf_overmodulation3 c
_RAW_rf_overmodulation2::
	.blkb 1
	.dbsym e RAW_rf_overmodulation2 _RAW_rf_overmodulation2 c
_RAW_rf_overmodulation1::
	.blkb 1
	.dbsym e RAW_rf_overmodulation1 _RAW_rf_overmodulation1 c
_rf_overmodulation::
	.blkb 1
	.dbsym e rf_overmodulation _rf_overmodulation c
_RAW_audio_production_info8::
	.blkb 1
	.dbsym e RAW_audio_production_info8 _RAW_audio_production_info8 c
_RAW_audio_production_info7::
	.blkb 1
	.dbsym e RAW_audio_production_info7 _RAW_audio_production_info7 c
_RAW_audio_production_info6::
	.blkb 1
	.dbsym e RAW_audio_production_info6 _RAW_audio_production_info6 c
_RAW_audio_production_info5::
	.blkb 1
	.dbsym e RAW_audio_production_info5 _RAW_audio_production_info5 c
_RAW_audio_production_info4::
	.blkb 1
	.dbsym e RAW_audio_production_info4 _RAW_audio_production_info4 c
_RAW_audio_production_info3::
	.blkb 1
	.dbsym e RAW_audio_production_info3 _RAW_audio_production_info3 c
_RAW_audio_production_info2::
	.blkb 1
	.dbsym e RAW_audio_production_info2 _RAW_audio_production_info2 c
_RAW_audio_production_info1::
	.blkb 1
	.dbsym e RAW_audio_production_info1 _RAW_audio_production_info1 c
_RAW_DD_description8::
	.blkb 1
	.dbsym e RAW_DD_description8 _RAW_DD_description8 c
_RAW_DD_description7::
	.blkb 1
	.dbsym e RAW_DD_description7 _RAW_DD_description7 c
_RAW_DD_description6::
	.blkb 1
	.dbsym e RAW_DD_description6 _RAW_DD_description6 c
_RAW_DD_description5::
	.blkb 1
	.dbsym e RAW_DD_description5 _RAW_DD_description5 c
_RAW_DD_description4::
	.blkb 1
	.dbsym e RAW_DD_description4 _RAW_DD_description4 c
_RAW_DD_description3::
	.blkb 1
	.dbsym e RAW_DD_description3 _RAW_DD_description3 c
_RAW_DD_description2::
	.blkb 1
	.dbsym e RAW_DD_description2 _RAW_DD_description2 c
_RAW_DD_description1::
	.blkb 1
	.dbsym e RAW_DD_description1 _RAW_DD_description1 c
_RAW_ad_converter8::
	.blkb 1
	.dbsym e RAW_ad_converter8 _RAW_ad_converter8 c
_RAW_ad_converter7::
	.blkb 1
	.dbsym e RAW_ad_converter7 _RAW_ad_converter7 c
_RAW_ad_converter6::
	.blkb 1
	.dbsym e RAW_ad_converter6 _RAW_ad_converter6 c
_RAW_ad_converter5::
	.blkb 1
	.dbsym e RAW_ad_converter5 _RAW_ad_converter5 c
_RAW_ad_converter4::
	.blkb 1
	.dbsym e RAW_ad_converter4 _RAW_ad_converter4 c
_RAW_ad_converter3::
	.blkb 1
	.dbsym e RAW_ad_converter3 _RAW_ad_converter3 c
_RAW_ad_converter2::
	.blkb 1
	.dbsym e RAW_ad_converter2 _RAW_ad_converter2 c
_RAW_ad_converter1::
	.blkb 1
	.dbsym e RAW_ad_converter1 _RAW_ad_converter1 c
_RAW_ad_converter::
	.blkb 1
	.dbsym e RAW_ad_converter _RAW_ad_converter c
_RAW_dolby_headphone8::
	.blkb 1
	.dbsym e RAW_dolby_headphone8 _RAW_dolby_headphone8 c
_RAW_dolby_headphone7::
	.blkb 1
	.dbsym e RAW_dolby_headphone7 _RAW_dolby_headphone7 c
_RAW_dolby_headphone6::
	.blkb 1
	.dbsym e RAW_dolby_headphone6 _RAW_dolby_headphone6 c
_RAW_dolby_headphone5::
	.blkb 1
	.dbsym e RAW_dolby_headphone5 _RAW_dolby_headphone5 c
_RAW_dolby_headphone4::
	.blkb 1
	.dbsym e RAW_dolby_headphone4 _RAW_dolby_headphone4 c
_RAW_dolby_headphone3::
	.blkb 1
	.dbsym e RAW_dolby_headphone3 _RAW_dolby_headphone3 c
_RAW_dolby_headphone2::
	.blkb 1
	.dbsym e RAW_dolby_headphone2 _RAW_dolby_headphone2 c
_RAW_dolby_headphone1::
	.blkb 1
	.dbsym e RAW_dolby_headphone1 _RAW_dolby_headphone1 c
_RAW_dolby_headphone::
	.blkb 1
	.dbsym e RAW_dolby_headphone _RAW_dolby_headphone c
_RAW_dolby_surround_ex8::
	.blkb 1
	.dbsym e RAW_dolby_surround_ex8 _RAW_dolby_surround_ex8 c
_RAW_dolby_surround_ex7::
	.blkb 1
	.dbsym e RAW_dolby_surround_ex7 _RAW_dolby_surround_ex7 c
_RAW_dolby_surround_ex6::
	.blkb 1
	.dbsym e RAW_dolby_surround_ex6 _RAW_dolby_surround_ex6 c
_RAW_dolby_surround_ex5::
	.blkb 1
	.dbsym e RAW_dolby_surround_ex5 _RAW_dolby_surround_ex5 c
_RAW_dolby_surround_ex4::
	.blkb 1
	.dbsym e RAW_dolby_surround_ex4 _RAW_dolby_surround_ex4 c
_RAW_dolby_surround_ex3::
	.blkb 1
	.dbsym e RAW_dolby_surround_ex3 _RAW_dolby_surround_ex3 c
_RAW_dolby_surround_ex2::
	.blkb 1
	.dbsym e RAW_dolby_surround_ex2 _RAW_dolby_surround_ex2 c
_RAW_dolby_surround_ex1::
	.blkb 1
	.dbsym e RAW_dolby_surround_ex1 _RAW_dolby_surround_ex1 c
_RAW_dolby_surround_ex::
	.blkb 1
	.dbsym e RAW_dolby_surround_ex _RAW_dolby_surround_ex c
_RAW_surround_mixlevel8::
	.blkb 1
	.dbsym e RAW_surround_mixlevel8 _RAW_surround_mixlevel8 c
_RAW_surround_mixlevel7::
	.blkb 1
	.dbsym e RAW_surround_mixlevel7 _RAW_surround_mixlevel7 c
_RAW_surround_mixlevel6::
	.blkb 1
	.dbsym e RAW_surround_mixlevel6 _RAW_surround_mixlevel6 c
_RAW_surround_mixlevel5::
	.blkb 1
	.dbsym e RAW_surround_mixlevel5 _RAW_surround_mixlevel5 c
_RAW_surround_mixlevel4::
	.blkb 1
	.dbsym e RAW_surround_mixlevel4 _RAW_surround_mixlevel4 c
_RAW_surround_mixlevel3::
	.blkb 1
	.dbsym e RAW_surround_mixlevel3 _RAW_surround_mixlevel3 c
_RAW_surround_mixlevel2::
	.blkb 1
	.dbsym e RAW_surround_mixlevel2 _RAW_surround_mixlevel2 c
_RAW_surround_mixlevel1::
	.blkb 1
	.dbsym e RAW_surround_mixlevel1 _RAW_surround_mixlevel1 c
_surround_mixlevel::
	.blkb 1
	.dbsym e surround_mixlevel _surround_mixlevel c
_RAW_center_mixlevel8::
	.blkb 1
	.dbsym e RAW_center_mixlevel8 _RAW_center_mixlevel8 c
_RAW_center_mixlevel7::
	.blkb 1
	.dbsym e RAW_center_mixlevel7 _RAW_center_mixlevel7 c
_RAW_center_mixlevel6::
	.blkb 1
	.dbsym e RAW_center_mixlevel6 _RAW_center_mixlevel6 c
_RAW_center_mixlevel5::
	.blkb 1
	.dbsym e RAW_center_mixlevel5 _RAW_center_mixlevel5 c
_RAW_center_mixlevel4::
	.blkb 1
	.dbsym e RAW_center_mixlevel4 _RAW_center_mixlevel4 c
_RAW_center_mixlevel3::
	.blkb 1
	.dbsym e RAW_center_mixlevel3 _RAW_center_mixlevel3 c
_RAW_center_mixlevel2::
	.blkb 1
	.dbsym e RAW_center_mixlevel2 _RAW_center_mixlevel2 c
_RAW_center_mixlevel1::
	.blkb 1
	.dbsym e RAW_center_mixlevel1 _RAW_center_mixlevel1 c
_center_mixlevel::
	.blkb 1
	.dbsym e center_mixlevel _center_mixlevel c
_RAW_extra_bitstream_mode1_7::
	.blkb 1
	.dbsym e RAW_extra_bitstream_mode1_7 _RAW_extra_bitstream_mode1_7 c
_RAW_extra_bitstream_mode1_6::
	.blkb 1
	.dbsym e RAW_extra_bitstream_mode1_6 _RAW_extra_bitstream_mode1_6 c
_RAW_extra_bitstream_mode1_5::
	.blkb 1
	.dbsym e RAW_extra_bitstream_mode1_5 _RAW_extra_bitstream_mode1_5 c
_RAW_extra_bitstream_mode1_4::
	.blkb 1
	.dbsym e RAW_extra_bitstream_mode1_4 _RAW_extra_bitstream_mode1_4 c
_RAW_extra_bitstream_mode1_3::
	.blkb 1
	.dbsym e RAW_extra_bitstream_mode1_3 _RAW_extra_bitstream_mode1_3 c
_RAW_extra_bitstream_mode1_2::
	.blkb 1
	.dbsym e RAW_extra_bitstream_mode1_2 _RAW_extra_bitstream_mode1_2 c
_RAW_extra_bitstream_mode1_1::
	.blkb 1
	.dbsym e RAW_extra_bitstream_mode1_1 _RAW_extra_bitstream_mode1_1 c
_RAW_extra_bitstream_mode1_8::
	.blkb 1
	.dbsym e RAW_extra_bitstream_mode1_8 _RAW_extra_bitstream_mode1_8 c
_RAW_extra_bitstream_mode2_7::
	.blkb 1
	.dbsym e RAW_extra_bitstream_mode2_7 _RAW_extra_bitstream_mode2_7 c
_RAW_extra_bitstream_mode2_6::
	.blkb 1
	.dbsym e RAW_extra_bitstream_mode2_6 _RAW_extra_bitstream_mode2_6 c
_RAW_extra_bitstream_mode2_5::
	.blkb 1
	.dbsym e RAW_extra_bitstream_mode2_5 _RAW_extra_bitstream_mode2_5 c
_RAW_extra_bitstream_mode2_4::
	.blkb 1
	.dbsym e RAW_extra_bitstream_mode2_4 _RAW_extra_bitstream_mode2_4 c
_RAW_extra_bitstream_mode2_3::
	.blkb 1
	.dbsym e RAW_extra_bitstream_mode2_3 _RAW_extra_bitstream_mode2_3 c
_RAW_extra_bitstream_mode2_2::
	.blkb 1
	.dbsym e RAW_extra_bitstream_mode2_2 _RAW_extra_bitstream_mode2_2 c
_RAW_extra_bitstream_mode2_1::
	.blkb 1
	.dbsym e RAW_extra_bitstream_mode2_1 _RAW_extra_bitstream_mode2_1 c
_RAW_extra_bitstream_mode2_8::
	.blkb 1
	.dbsym e RAW_extra_bitstream_mode2_8 _RAW_extra_bitstream_mode2_8 c
_dolby_bitstream_mode::
	.blkb 1
	.dbsym e dolby_bitstream_mode _dolby_bitstream_mode c
_RAW_dolby_bitstream_mode7::
	.blkb 1
	.dbsym e RAW_dolby_bitstream_mode7 _RAW_dolby_bitstream_mode7 c
_RAW_dolby_bitstream_mode6::
	.blkb 1
	.dbsym e RAW_dolby_bitstream_mode6 _RAW_dolby_bitstream_mode6 c
_RAW_dolby_bitstream_mode5::
	.blkb 1
	.dbsym e RAW_dolby_bitstream_mode5 _RAW_dolby_bitstream_mode5 c
_RAW_dolby_bitstream_mode4::
	.blkb 1
	.dbsym e RAW_dolby_bitstream_mode4 _RAW_dolby_bitstream_mode4 c
_RAW_dolby_bitstream_mode3::
	.blkb 1
	.dbsym e RAW_dolby_bitstream_mode3 _RAW_dolby_bitstream_mode3 c
_RAW_dolby_bitstream_mode2::
	.blkb 1
	.dbsym e RAW_dolby_bitstream_mode2 _RAW_dolby_bitstream_mode2 c
_RAW_dolby_bitstream_mode1::
	.blkb 1
	.dbsym e RAW_dolby_bitstream_mode1 _RAW_dolby_bitstream_mode1 c
_RAW_dolby_bitstream_mode8::
	.blkb 1
	.dbsym e RAW_dolby_bitstream_mode8 _RAW_dolby_bitstream_mode8 c
_RAW_DD_room_type8::
	.blkb 1
	.dbsym e RAW_DD_room_type8 _RAW_DD_room_type8 c
_RAW_DD_room_type7::
	.blkb 1
	.dbsym e RAW_DD_room_type7 _RAW_DD_room_type7 c
_RAW_DD_room_type6::
	.blkb 1
	.dbsym e RAW_DD_room_type6 _RAW_DD_room_type6 c
_RAW_DD_room_type5::
	.blkb 1
	.dbsym e RAW_DD_room_type5 _RAW_DD_room_type5 c
_RAW_DD_room_type4::
	.blkb 1
	.dbsym e RAW_DD_room_type4 _RAW_DD_room_type4 c
_RAW_DD_room_type3::
	.blkb 1
	.dbsym e RAW_DD_room_type3 _RAW_DD_room_type3 c
_RAW_DD_room_type2::
	.blkb 1
	.dbsym e RAW_DD_room_type2 _RAW_DD_room_type2 c
_RAW_DD_room_type1::
	.blkb 1
	.dbsym e RAW_DD_room_type1 _RAW_DD_room_type1 c
_RAW_DD_room_type::
	.blkb 1
	.dbsym e RAW_DD_room_type _RAW_DD_room_type c
_RAW_DD_mix_level8::
	.blkb 1
	.dbsym e RAW_DD_mix_level8 _RAW_DD_mix_level8 c
_RAW_DD_mix_level7::
	.blkb 1
	.dbsym e RAW_DD_mix_level7 _RAW_DD_mix_level7 c
_RAW_DD_mix_level6::
	.blkb 1
	.dbsym e RAW_DD_mix_level6 _RAW_DD_mix_level6 c
_RAW_DD_mix_level5::
	.blkb 1
	.dbsym e RAW_DD_mix_level5 _RAW_DD_mix_level5 c
_RAW_DD_mix_level4::
	.blkb 1
	.dbsym e RAW_DD_mix_level4 _RAW_DD_mix_level4 c
_RAW_DD_mix_level3::
	.blkb 1
	.dbsym e RAW_DD_mix_level3 _RAW_DD_mix_level3 c
_RAW_DD_mix_level2::
	.blkb 1
	.dbsym e RAW_DD_mix_level2 _RAW_DD_mix_level2 c
_RAW_DD_mix_level1::
	.blkb 1
	.dbsym e RAW_DD_mix_level1 _RAW_DD_mix_level1 c
_RAW_DD_mix_level::
	.blkb 1
	.dbsym e RAW_DD_mix_level _RAW_DD_mix_level c
_RAW_DD_dialogue_normalization8::
	.blkb 1
	.dbsym e RAW_DD_dialogue_normalization8 _RAW_DD_dialogue_normalization8 c
_RAW_DD_dialogue_normalization7::
	.blkb 1
	.dbsym e RAW_DD_dialogue_normalization7 _RAW_DD_dialogue_normalization7 c
_RAW_DD_dialogue_normalization6::
	.blkb 1
	.dbsym e RAW_DD_dialogue_normalization6 _RAW_DD_dialogue_normalization6 c
_RAW_DD_dialogue_normalization5::
	.blkb 1
	.dbsym e RAW_DD_dialogue_normalization5 _RAW_DD_dialogue_normalization5 c
_RAW_DD_dialogue_normalization4::
	.blkb 1
	.dbsym e RAW_DD_dialogue_normalization4 _RAW_DD_dialogue_normalization4 c
_RAW_DD_dialogue_normalization3::
	.blkb 1
	.dbsym e RAW_DD_dialogue_normalization3 _RAW_DD_dialogue_normalization3 c
_RAW_DD_dialogue_normalization2::
	.blkb 1
	.dbsym e RAW_DD_dialogue_normalization2 _RAW_DD_dialogue_normalization2 c
_RAW_DD_dialogue_normalization1::
	.blkb 1
	.dbsym e RAW_DD_dialogue_normalization1 _RAW_DD_dialogue_normalization1 c
_RAW_DD_dialogue_normalization::
	.blkb 1
	.dbsym e RAW_DD_dialogue_normalization _RAW_DD_dialogue_normalization c
_dolby_samplerate::
	.blkb 1
	.dbsym e dolby_samplerate _dolby_samplerate c
_RAW_dolby_samplerate::
	.blkb 1
	.dbsym e RAW_dolby_samplerate _RAW_dolby_samplerate c
_RAW_LFE_configuration1::
	.blkb 1
	.dbsym e RAW_LFE_configuration1 _RAW_LFE_configuration1 c
_RAW_LFE_configuration::
	.blkb 1
	.dbsym e RAW_LFE_configuration _RAW_LFE_configuration c
_RAW_DD_program_configuration1::
	.blkb 1
	.dbsym e RAW_DD_program_configuration1 _RAW_DD_program_configuration1 c
_RAW_DD_program_configuration::
	.blkb 1
	.dbsym e RAW_DD_program_configuration _RAW_DD_program_configuration c
_RAW_program_configuration::
	.blkb 1
	.dbsym e RAW_program_configuration _RAW_program_configuration c
_RAW_program_configuration1::
	.blkb 1
	.dbsym e RAW_program_configuration1 _RAW_program_configuration1 c
_RAW_dolby_digital_data_rate::
	.blkb 1
	.dbsym e RAW_dolby_digital_data_rate _RAW_dolby_digital_data_rate c
_RAW_dolby_digital_data_rate1::
	.blkb 1
	.dbsym e RAW_dolby_digital_data_rate1 _RAW_dolby_digital_data_rate1 c
_RAW_dolby_frame_rate::
	.blkb 1
	.dbsym e RAW_dolby_frame_rate _RAW_dolby_frame_rate c
_RAW_dolby_frame_rate1::
	.blkb 1
	.dbsym e RAW_dolby_frame_rate1 _RAW_dolby_frame_rate1 c
_SPI_data_buffer::
	.blkb 136
	.dbsym e SPI_data_buffer _SPI_data_buffer A[136:136]c
_ALTERA_BUFFER_in::
	.blkb 80
	.dbsym e ALTERA_BUFFER_in _ALTERA_BUFFER_in A[80:80]c
_ALTERA_BUFFER_out::
	.blkb 80
	.dbsym e ALTERA_BUFFER_out _ALTERA_BUFFER_out A[80:80]c
_room_type::
	.blkb 1
	.dbsym e room_type _room_type c
_data_rate::
	.blkb 1
	.dbsym e data_rate _data_rate c
_frame_rate::
	.blkb 1
	.dbsym e frame_rate _frame_rate c
_output4::
	.blkb 1
	.dbsym e output4 _output4 c
_output3::
	.blkb 1
	.dbsym e output3 _output3 c
_output2::
	.blkb 1
	.dbsym e output2 _output2 c
_output1::
	.blkb 1
	.dbsym e output1 _output1 c
_volume10R::
	.blkb 1
	.dbsym e volume10R _volume10R c
_volume9R::
	.blkb 1
	.dbsym e volume9R _volume9R c
_volume8R::
	.blkb 1
	.dbsym e volume8R _volume8R c
_volume7R::
	.blkb 1
	.dbsym e volume7R _volume7R c
_volume6R::
	.blkb 1
	.dbsym e volume6R _volume6R c
_volume5R::
	.blkb 1
	.dbsym e volume5R _volume5R c
_volume4R::
	.blkb 1
	.dbsym e volume4R _volume4R c
_volume3R::
	.blkb 1
	.dbsym e volume3R _volume3R c
_volume2R::
	.blkb 1
	.dbsym e volume2R _volume2R c
_volume1R::
	.blkb 1
	.dbsym e volume1R _volume1R c
_volume10L::
	.blkb 1
	.dbsym e volume10L _volume10L c
_volume9L::
	.blkb 1
	.dbsym e volume9L _volume9L c
_volume8L::
	.blkb 1
	.dbsym e volume8L _volume8L c
_volume7L::
	.blkb 1
	.dbsym e volume7L _volume7L c
_volume6L::
	.blkb 1
	.dbsym e volume6L _volume6L c
_volume5L::
	.blkb 1
	.dbsym e volume5L _volume5L c
_volume4L::
	.blkb 1
	.dbsym e volume4L _volume4L c
_volume3L::
	.blkb 1
	.dbsym e volume3L _volume3L c
_volume2L::
	.blkb 1
	.dbsym e volume2L _volume2L c
_volume1L::
	.blkb 1
	.dbsym e volume1L _volume1L c
_rx_buffer::
	.blkb 24
	.dbsym e rx_buffer _rx_buffer A[24:24]c
_uart_rx_data0::
	.blkb 1
	.dbsym e uart_rx_data0 _uart_rx_data0 c
_uart_tx_data0::
	.blkb 1
	.dbsym e uart_tx_data0 _uart_tx_data0 c
_uart_rx_buffer0::
	.blkb 256
	.dbsym e uart_rx_buffer0 _uart_rx_buffer0 A[256:256]c
_transmit_counter0::
	.blkb 1
	.dbsym e transmit_counter0 _transmit_counter0 c
_volume::
	.blkb 1
	.dbsym e volume _volume c
_Dvideo::
	.blkb 1
	.dbsym e Dvideo _Dvideo c
_Dstatus::
	.blkb 1
	.dbsym e Dstatus _Dstatus c
_Dformat::
	.blkb 1
	.dbsym e Dformat _Dformat c
_Dflags::
	.blkb 1
	.dbsym e Dflags _Dflags c
_configuration::
	.blkb 1
	.dbsym e configuration _configuration c
_dialnorm8::
	.blkb 1
	.dbsym e dialnorm8 _dialnorm8 c
_dialnorm7::
	.blkb 1
	.dbsym e dialnorm7 _dialnorm7 c
_dialnorm6::
	.blkb 1
	.dbsym e dialnorm6 _dialnorm6 c
_dialnorm5::
	.blkb 1
	.dbsym e dialnorm5 _dialnorm5 c
_dialnorm4::
	.blkb 1
	.dbsym e dialnorm4 _dialnorm4 c
_dialnorm3::
	.blkb 1
	.dbsym e dialnorm3 _dialnorm3 c
_dialnorm2::
	.blkb 1
	.dbsym e dialnorm2 _dialnorm2 c
_dialnorm1::
	.blkb 1
	.dbsym e dialnorm1 _dialnorm1 c
_dialnorm::
	.blkb 1
	.dbsym e dialnorm _dialnorm c
_Adata::
	.blkb 1
	.dbsym e Adata _Adata c
_Astatus::
	.blkb 1
	.dbsym e Astatus _Astatus c
_Aformat::
	.blkb 1
	.dbsym e Aformat _Aformat c
