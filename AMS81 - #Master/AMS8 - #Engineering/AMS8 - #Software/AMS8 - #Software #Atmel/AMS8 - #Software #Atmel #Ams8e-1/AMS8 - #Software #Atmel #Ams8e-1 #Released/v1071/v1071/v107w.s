	.module v107w.c
	.area data(ram, con, rel)
_lock_status::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e lock_status _lock_status c
_lock_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e lock_counter _lock_counter i
_ref_lock_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e ref_lock_counter _ref_lock_counter i
_ref_lock_status::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e ref_lock_status _ref_lock_status c
_input::
	.blkb 1
	.area idata
	.byte 49
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e input _input c
_input_type::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e input_type _input_type c
_pinput_type::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e pinput_type _pinput_type c
_information_refresh::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e information_refresh _information_refresh c
_data_available0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e data_available0 _data_available0 c
_uart_received0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e uart_received0 _uart_received0 c
_uart_rx_index0::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e uart_rx_index0 _uart_rx_index0 c
_uart_tx_index0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e uart_tx_index0 _uart_tx_index0 c
_tx_send_data0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e tx_send_data0 _tx_send_data0 c
_rx_index0::
	.blkb 1
	.area idata
	.byte 32
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e rx_index0 _rx_index0 c
_rx_index_temp0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e rx_index_temp0 _rx_index_temp0 c
_uart_sort_data0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e uart_sort_data0 _uart_sort_data0 c
_uart_new_data_sorted0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e uart_new_data_sorted0 _uart_new_data_sorted0 c
_uart_received_POUND0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e uart_received_POUND0 _uart_received_POUND0 c
_uart_received_DOLLAR0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e uart_received_DOLLAR0 _uart_received_DOLLAR0 c
_translate_index0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e translate_index0 _translate_index0 c
_POUND_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e POUND_index _POUND_index c
_DOLLAR_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e DOLLAR_index _DOLLAR_index c
_uart_byte0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e uart_byte0 _uart_byte0 c
_uart_byte0_next::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e uart_byte0_next _uart_byte0_next c
_uart_received1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e uart_received1 _uart_received1 c
_uart_rx_index1::
	.blkb 1
	.area idata
	.byte 9
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e uart_rx_index1 _uart_rx_index1 c
_uart_tx_index1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e uart_tx_index1 _uart_tx_index1 c
_uart_tx_data1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e uart_tx_data1 _uart_tx_data1 c
_tx_send_data1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e tx_send_data1 _tx_send_data1 c
_rx_index1::
	.blkb 1
	.area idata
	.byte 32
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e rx_index1 _rx_index1 c
_rx_index_temp1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e rx_index_temp1 _rx_index_temp1 c
_uart_sort_data1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e uart_sort_data1 _uart_sort_data1 c
_uart_new_data_sorted1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e uart_new_data_sorted1 _uart_new_data_sorted1 c
_uart_received_POUND1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e uart_received_POUND1 _uart_received_POUND1 c
_uart_received_DOLLAR1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e uart_received_DOLLAR1 _uart_received_DOLLAR1 c
_translate_index1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e translate_index1 _translate_index1 c
_uart_byte1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e uart_byte1 _uart_byte1 c
_uart_byte1_next::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e uart_byte1_next _uart_byte1_next c
_mode1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e mode1 _mode1 c
_mode2::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e mode2 _mode2 c
_ProgramNumber::
	.blkb 1
	.area idata
	.byte 49
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e ProgramNumber _ProgramNumber c
_reference::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e reference _reference c
_speaker_mute::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e speaker_mute _speaker_mute c
_volume_level::
	.blkb 1
	.area idata
	.byte 30
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e volume_level _volume_level c
_audio_monitor::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e audio_monitor _audio_monitor c
_preset_index::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e preset_index _preset_index c
_current_preset::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e current_preset _current_preset c
_save_preset::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e save_preset _save_preset c
_preset_selector::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e preset_selector _preset_selector c
_save_data::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e save_data _save_data c
_setup_mode::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e setup_mode _setup_mode c
_setup_temp_mode::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e setup_temp_mode _setup_temp_mode c
_PLEenable::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e PLEenable _PLEenable c
_PLE::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e PLE _PLE c
_speaker::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e speaker _speaker c
_mode::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e mode _mode c
_output::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e output _output c
_speakerON::
	.blkb 1
	.area idata
	.byte 16
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e speakerON _speakerON c
_voiceover::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e voiceover _voiceover c
_VoiceoverEnable::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e VoiceoverEnable _VoiceoverEnable c
_swap::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e swap _swap c
_DimEnable::
	.blkb 1
	.area idata
	.byte 61
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e DimEnable _DimEnable c
_dim::
	.blkb 1
	.area idata
	.byte 61
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e dim _dim c
_bypass4::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e bypass4 _bypass4 c
_bypass3::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e bypass3 _bypass3 c
_bypass2::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e bypass2 _bypass2 c
_bypass1::
	.blkb 1
	.area idata
	.byte 16
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e bypass1 _bypass1 c
_DialNormEnabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e DialNormEnabled _DialNormEnabled c
_MixLevelEnabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e MixLevelEnabled _MixLevelEnabled c
_DataRateEnabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e DataRateEnabled _DataRateEnabled c
_FrameRateEnabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e FrameRateEnabled _FrameRateEnabled c
_ext_volume_level::
	.blkb 1
	.area idata
	.byte 30
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e ext_volume_level _ext_volume_level c
_error0::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e error0 _error0 c
_mode2volume::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e mode2volume _mode2volume c
_altera_aes4_input::
	.blkb 1
	.area idata
	.byte 3
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e altera_aes4_input _altera_aes4_input c
_altera_aes3_input_MSB::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e altera_aes3_input_MSB _altera_aes3_input_MSB c
_altera_aes3_input_LSB::
	.blkb 1
	.area idata
	.byte 2
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e altera_aes3_input_LSB _altera_aes3_input_LSB c
_altera_aes2_input::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e altera_aes2_input _altera_aes2_input c
_altera_aes1_input::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e altera_aes1_input _altera_aes1_input c
_altera_audio_input::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e altera_audio_input _altera_audio_input c
_altera_reference_input::
	.blkb 1
	.area idata
	.byte 5
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e altera_reference_input _altera_reference_input c
_demuxselect::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e demuxselect _demuxselect c
_demux12select::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e demux12select _demux12select c
_monitor_output::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e monitor_output _monitor_output c
_monitor_select::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e monitor_select _monitor_select c
_monitor_individual_channels::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e monitor_individual_channels _monitor_individual_channels c
_RAW_bitstream_format1::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e RAW_bitstream_format1 _RAW_bitstream_format1 c
_RAW_bitstream_format::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e RAW_bitstream_format _RAW_bitstream_format c
_buffer_count::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e buffer_count _buffer_count c
_loop_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e loop_counter _loop_counter i
_bit_depth::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e bit_depth _bit_depth c
_dolby_reset::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e dolby_reset _dolby_reset c
_bootloader::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e bootloader _bootloader c
_mode4_flag::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e mode4_flag _mode4_flag c
_mode4_non_input4_select::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e mode4_non_input4_select _mode4_non_input4_select c
_preset_gain_receive::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbsym e preset_gain_receive _preset_gain_receive c
	.area bootloader(rom, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.area text(rom, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbfunc e wait_ms _wait_ms fV
;              i -> R20,R21
;           time -> R16,R17
	.even
_wait_ms::
	xcall push_gset1
	.dbline -1
	.dbline 829
; //Ams8E-1 V107
; //August 19, 2005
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
; #define UART_RECEIVE_BUFFER1 9
; #define UART_RECEIVE_BUFFER1_SIZE UART_RECEIVE_BUFFER1+1
; #define UART_TRANSMIT_BUFFER 32
; #define RX_BUFFER 			 23
; #define RX_BUFFER_SIZE		 RX_BUFFER+1
; 
; //#define SPI_BUFFER_CONSTANT	 12
; #define SPI_BUFFER_CONSTANT	 3
; //#define LOOP_CONSTANT		 1200
; //#define LOOP_CONSTANT		 800
; #define LOOP_CONSTANT		 400
; 
; 
; /* Constants */
; 
; #define BIT_COUNTER  	8
; //#define LOCK_COUNTER 	200
; #define LOCK_COUNTER 	25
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
; //#define Transmit_Counter	  8
; #define Transmit_Counter	  2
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
; #define ALL_ON						0
; #define CH12						1
; #define CH34						2
; #define CH56						3
; #define CH78						4
; 
; #define BIT15				0x8000
; #define BIT14				0x4000
; #define BIT13				0x2000
; #define BIT12				0x1000
; #define BIT11				0x0800
; #define BIT10				0x0400
; #define BIT9				0x0200
; #define BIT8				0x0100
; 
; #define BIT7				0x80
; #define BIT6				0x40
; #define BIT5				0x20
; #define BIT4				0x10
; #define BIT3				0x08
; #define BIT2				0x04
; #define BIT1				0x02
; #define BIT0				0x01
; 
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
; unsigned char uart_received1 = 0;
; unsigned char uart_rx_buffer1[UART_RECEIVE_BUFFER1_SIZE];//, uart_tx_buffer0[UART_TRANSMIT_BUFFER];
; unsigned char uart_rx_index1 = UART_RECEIVE_BUFFER1, uart_tx_index1 = 0;
; unsigned char uart_tx_data1 = 0, uart_rx_data1;
; unsigned char tx_send_data1 = 0, rx_index1 = UART_TRANSMIT_BUFFER, rx_index_temp1 = 0;
; unsigned char uart_sort_data1 = 0, uart_new_data_sorted1 = 0;
; unsigned char uart_received_POUND1 = NO, uart_received_DOLLAR1 = NO;
; unsigned char translate_index1 = 0;
; unsigned char rx_buffer1[RX_BUFFER_SIZE], uart_byte1 = 0, uart_byte1_next = 0;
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
; unsigned char ext_volume_level = VOLUME_START_UP;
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
; unsigned char dolby_surround_ex, RAW_dolby_surround_ex1;
; unsigned char RAW_dolby_surround_ex2, RAW_dolby_surround_ex3;
; unsigned char RAW_dolby_surround_ex4, RAW_dolby_surround_ex5;
; unsigned char RAW_dolby_surround_ex6, RAW_dolby_surround_ex7;
; unsigned char RAW_dolby_surround_ex8;
; 
; unsigned char dolby_headphone, RAW_dolby_headphone1;
; unsigned char RAW_dolby_headphone2, RAW_dolby_headphone3;
; unsigned char RAW_dolby_headphone4, RAW_dolby_headphone5;
; unsigned char RAW_dolby_headphone6, RAW_dolby_headphone7;
; unsigned char RAW_dolby_headphone8;
; 
; unsigned char ad_converter, RAW_ad_converter1;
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
; unsigned char DD_lt_rt_surround_mix, RAW_DD_lt_rt_surround_mix1;
; unsigned char RAW_DD_lt_rt_surround_mix2, RAW_DD_lt_rt_surround_mix3;
; unsigned char RAW_DD_lt_rt_surround_mix4, RAW_DD_lt_rt_surround_mix5;
; unsigned char RAW_DD_lt_rt_surround_mix6, RAW_DD_lt_rt_surround_mix7;
; unsigned char RAW_DD_lt_rt_surround_mix8;
; 
; unsigned char DD_lt_rt_center_mix, RAW_DD_lt_rt_center_mix1;
; unsigned char RAW_DD_lt_rt_center_mix2, RAW_DD_lt_rt_center_mix3;
; unsigned char RAW_DD_lt_rt_center_mix4, RAW_DD_lt_rt_center_mix5;
; unsigned char RAW_DD_lt_rt_center_mix6, RAW_DD_lt_rt_center_mix7;
; unsigned char RAW_DD_lt_rt_center_mix8;
; 
; unsigned char DD_stereo_downmix, RAW_DD_stereo_downmix1;
; unsigned char RAW_DD_stereo_downmix2, RAW_DD_stereo_downmix3;
; unsigned char RAW_DD_stereo_downmix4, RAW_DD_stereo_downmix5;
; unsigned char RAW_DD_stereo_downmix6, RAW_DD_stereo_downmix7;
; unsigned char RAW_DD_stereo_downmix8;
; 
; unsigned char DD_lo_ro_center_mix, RAW_DD_lo_ro_center_mix1;
; unsigned char RAW_DD_lo_ro_center_mix2, RAW_DD_lo_ro_center_mix3;
; unsigned char RAW_DD_lo_ro_center_mix4, RAW_DD_lo_ro_center_mix5;
; unsigned char RAW_DD_lo_ro_center_mix6, RAW_DD_lo_ro_center_mix7;
; unsigned char RAW_DD_lo_ro_center_mix8;
; 
; unsigned char DD_lo_ro_surround_mix, RAW_DD_lo_ro_surround_mix1;
; unsigned char RAW_DD_lo_ro_surround_mix2, RAW_DD_lo_ro_surround_mix3;
; unsigned char RAW_DD_lo_ro_surround_mix4, RAW_DD_lo_ro_surround_mix5;
; unsigned char RAW_DD_lo_ro_surround_mix6, RAW_DD_lo_ro_surround_mix7;
; unsigned char RAW_DD_lo_ro_surround_mix8;
; 
; unsigned char dynamic_range_gain, RAW_dynamic_range_gain1;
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
; unsigned char compression_gain, RAW_compression_gain1;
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
; unsigned char original_bitstream, RAW_original_bitstream1;
; unsigned char RAW_original_bitstream2, RAW_original_bitstream3;
; unsigned char RAW_original_bitstream4, RAW_original_bitstream5;
; unsigned char RAW_original_bitstream6, RAW_original_bitstream7;
; unsigned char RAW_original_bitstream8;
; 
; unsigned char copyright, RAW_copyright1;
; unsigned char RAW_copyright2, RAW_copyright3;
; unsigned char RAW_copyright4, RAW_copyright5;
; unsigned char RAW_copyright6, RAW_copyright7;
; unsigned char RAW_copyright8;
; 
; unsigned char DC_highpass_filter, RAW_DC_highpass_filter1;
; unsigned char RAW_DC_highpass_filter2, RAW_DC_highpass_filter3;
; unsigned char RAW_DC_highpass_filter4, RAW_DC_highpass_filter5;
; unsigned char RAW_DC_highpass_filter6, RAW_DC_highpass_filter7;
; unsigned char RAW_DC_highpass_filter8;
; 
; unsigned char bandwidth_lowpass_filter, RAW_bandwidth_lowpass_filter1;
; unsigned char RAW_bandwidth_lowpass_filter2, RAW_bandwidth_lowpass_filter3;
; unsigned char RAW_bandwidth_lowpass_filter4, RAW_bandwidth_lowpass_filter5;
; unsigned char RAW_bandwidth_lowpass_filter6, RAW_bandwidth_lowpass_filter7;
; unsigned char RAW_bandwidth_lowpass_filter8;
; 
; unsigned char LFE_lowpass_filter, RAW_LFE_lowpass_filter1;
; unsigned char RAW_LFE_lowpass_filter2, RAW_LFE_lowpass_filter3;
; unsigned char RAW_LFE_lowpass_filter4, RAW_LFE_lowpass_filter5;
; unsigned char RAW_LFE_lowpass_filter6, RAW_LFE_lowpass_filter7;
; unsigned char RAW_LFE_lowpass_filter8;
; 
; unsigned char surround_3db_attn, RAW_surround_3db_attn1;
; unsigned char RAW_surround_3db_attn2, RAW_surround_3db_attn3;
; unsigned char RAW_surround_3db_attn4, RAW_surround_3db_attn5;
; unsigned char RAW_surround_3db_attn6, RAW_surround_3db_attn7;
; unsigned char RAW_surround_3db_attn8;
; 
; unsigned char surround_90_phase_shift, RAW_surround_90_phase_shift1;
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
; unsigned char dolby_reset = NO;
; unsigned char bootloader = NO;
; unsigned char mode_select;
; unsigned char solo_selection;
; unsigned char mode4_flag = NO;
; unsigned char mode4_non_input4_select = 0;
; unsigned char preset_gain_receive = NO;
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
; void DOLBY_RESET(void);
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
; void UART1_translate(void);
; void UART1_transmit(unsigned char data);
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
; void SPI_disable1(void);
; void SPI_enable1(void);
; 
; #pragma text:bootloader
; extern void loader(void);
; #pragma text:text
; 
; /****************************************************************/
; /*	This section for initialization and useful subroutines  	*/
; /****************************************************************/
; void wait_ms(int time)
; {
	xjmp L3
L2:
	.dbline 832
; 	int i;
; 	
; 	while(time){
	.dbline 833
; 	 		  for(i=0;i<100;i++)
	clr R20
	clr R21
L5:
	.dbline 834
	wdr
L6:
	.dbline 833
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 833
	cpi R20,100
	ldi R30,0
	cpc R21,R30
	brlt L5
	.dbline 836
	subi R16,1
	sbci R17,0
	.dbline 837
L3:
	.dbline 832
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
	.dbline 842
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
	.dbline 845
; 	int i;
; 	
; 	while(time){
	.dbline 846
; 	 		  for(i=0;i<=1;i++)
	clr R20
	clr R21
L13:
	.dbline 847
	wdr
L14:
	.dbline 846
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 846
	ldi R24,1
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge L13
	.dbline 849
	subi R16,1
	sbci R17,0
	.dbline 850
L11:
	.dbline 845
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
	.dbline 856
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
	.dbline 859
;  //stop errant interrupts until set up
; 
;  CLI(); 	   			  //disable all interrupts
	cli
	.dbline 860
;  XDIV  = 0x00; 			  //xtal divider
	clr R2
	out 0x3c,R2
	.dbline 861
;  XMCRA = 0x00; 			  //external memory
	sts 109,R2
	.dbline 862
;  port_init();
	xcall _port_init
	.dbline 863
;  spi_init();
	xcall _spi_init
	.dbline 864
;  watchdog_init();
	xcall _watchdog_init
	.dbline 865
;  uart0_init();
	xcall _uart0_init
	.dbline 866
;  uart1_init();
	xcall _uart1_init
	.dbline 868
;  
;  MCUCR = 0x00;
	clr R2
	out 0x35,R2
	.dbline 869
;  MCUCSR = 0x00;	 		  //JTAG enabled
	out 0x34,R2
	.dbline 870
;  EICRA = 0x00; 	 		  //extended ext ints
	sts 106,R2
	.dbline 871
;  EICRB = 0x00; 			  //extended ext ints
	out 0x3a,R2
	.dbline 872
;  EIMSK = 0x00;
	out 0x39,R2
	.dbline 873
;  TIMSK = 0x00; 			  //timer interrupt sources
	out 0x37,R2
	.dbline 874
;  ETIMSK = 0x00; 		  //extended timer interrupt sources
	sts 125,R2
	.dbline 875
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
	.dbline 883
; 
;  //all peripherals are now initialised
; }
; /*********************************************************************/
; // in the data direction registers 1 = output, 0 = input
; 
; void port_init(void)
; {
	.dbline 884
;  PORTA = 0xFF;
	ldi R24,255
	out 0x1b,R24
	.dbline 885
;  DDRA  = 0xF0;
	ldi R24,240
	out 0x1a,R24
	.dbline 886
;  PORTB = 0xF4;
	ldi R24,244
	out 0x18,R24
	.dbline 887
;  DDRB  = 0xFB;
	ldi R24,251
	out 0x17,R24
	.dbline 888
;  PORTC = 0xBF; //m103 output only
	ldi R24,191
	out 0x15,R24
	.dbline 889
;  DDRC  = 0xEF;
	ldi R24,239
	out 0x14,R24
	.dbline 890
;  PORTD = 0xFF;
	ldi R24,255
	out 0x12,R24
	.dbline 891
;  DDRD  = 0xBF;
	ldi R24,191
	out 0x11,R24
	.dbline 892
;  PORTE = 0xAF;
	ldi R24,175
	out 0x3,R24
	.dbline 893
;  DDRE  = 0x47;
	ldi R24,71
	out 0x2,R24
	.dbline 894
;  PORTF = 0xFF;
	ldi R24,255
	sts 98,R24
	.dbline 895
;  DDRF  = 0xFC;
	ldi R24,252
	sts 97,R24
	.dbline 896
;  PORTG = 0x1B;
	ldi R24,27
	sts 101,R24
	.dbline 897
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
	.dbline 904
;  
; }
; /******************************************************************/
; //Watchdog initialisation
; // prescale: 16K cycles
; void watchdog_init(void)
; {
	.dbline 905
;  WDR(); //this prevents a timout on enabling
	wdr
	.dbline 906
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
	.dbline 912
; }
; /*******************************************************************/
; //SPI initialisation
; // clock rate: 1228799hz
; void spi_init(void)
; {
	.dbline 913
;  SPCR = 0xCC; //setup SPI
	ldi R24,204
	out 0xd,R24
	.dbline 914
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
	.dbline 918
; }
; /*****************************************************************/
; void SPI_control(void)
; {
	.dbline 919
;  if (buffer_count >= SPI_BUFFER_CONSTANT){
	lds R24,_buffer_count
	cpi R24,3
	brlo L22
	.dbline 919
	.dbline 920
;  	SPI_disable1();
	xcall _SPI_disable1
	.dbline 921
; 	}
	xjmp L23
L22:
	.dbline 922
;  else if (loop_counter == LOOP_CONSTANT){
	lds R24,_loop_counter
	lds R25,_loop_counter+1
	cpi R24,144
	ldi R30,1
	cpc R25,R30
	brne L24
	.dbline 922
	.dbline 923
; 	SPI_enable1();
	xcall _SPI_enable1
	.dbline 924
; 	}
	xjmp L25
L24:
	.dbline 926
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
	.dbfunc e SPI_disable1 _SPI_disable1 fV
	.even
_SPI_disable1::
	.dbline -1
	.dbline 932
; 	
; }
; 
; 	
; void SPI_disable1(void)
; {
	.dbline 933
;  SPCR &= ~0x80;		  // disable the SPI interrupt
	cbi 0xd,7
	.dbline 934
;  buffer_full = NO;
	clr R2
	sts _buffer_full,R2
	.dbline 935
;  loop_counter = 0;
	clr R3
	sts _loop_counter+1,R3
	sts _loop_counter,R2
	.dbline 936
;  buffer_count = 0;
	sts _buffer_count,R2
	.dbline -2
L26:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e SPI_enable1 _SPI_enable1 fV
	.even
_SPI_enable1::
	.dbline -1
	.dbline 940
; }
; 
; void SPI_enable1(void)
; {
	.dbline 941
;  SPCR |= 0x80;		 // enable the SPI interrupt
	sbi 0xd,7
	.dbline 942
;  buffer_full = NO;
	clr R2
	sts _buffer_full,R2
	.dbline 943
;  loop_counter = 0;
	clr R3
	sts _loop_counter+1,R3
	sts _loop_counter,R2
	.dbline -2
L27:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e SPI_disable _SPI_disable fV
	.even
_SPI_disable::
	.dbline -1
	.dbline 948
; }
; 
; 	
; void SPI_disable(void)
; {
	.dbline 949
;  SPCR &= ~0x80;		  // disable the SPI interrupt
	cbi 0xd,7
	.dbline 950
;  buffer_full = NO;
	clr R2
	sts _buffer_full,R2
	.dbline -2
L28:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e SPI_enable _SPI_enable fV
	.even
_SPI_enable::
	.dbline -1
	.dbline 956
;  //loop_counter = 0;
;  //buffer_count = 0;
; }
; 
; void SPI_enable(void)
; {
	.dbline 957
;  SPCR |= 0x80;		 // enable the SPI interrupt
	sbi 0xd,7
	.dbline 958
;  buffer_full = NO;
	clr R2
	sts _buffer_full,R2
	.dbline -2
L29:
	.dbline 0 ; func end
	ret
	.dbend
	.area vector(rom, abs)
	.org 68
	jmp _spi_stc_isr
	.area text(rom, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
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
	.dbline 964
;  //loop_counter = 0;
; }
; /*****************************************************************/
; #pragma interrupt_handler spi_stc_isr:18
; void spi_stc_isr(void)
; {
	.dbline 968
;  
;  //byte in SPDR has been sent/received
; 
;  if (frame_sync == NO){
	lds R2,_frame_sync
	tst R2
	brne L31
	.dbline 968
	.dbline 969
;  	frame_sync2 = frame_sync1;		  		//move the previous byte to the MSByte
	lds R2,_frame_sync1
	sts _frame_sync2,R2
	.dbline 970
; 	frame_sync1 = SPDR;						//move the new byte to the LSByte
	in R2,0xf
	sts _frame_sync1,R2
	.dbline 972
; 	
; 	if (frame_sync2 == 0x02 && frame_sync1 == 0xCF){
	lds R24,_frame_sync2
	cpi R24,2
	brne L32
	mov R24,R2
	cpi R24,207
	brne L32
	.dbline 972
	.dbline 973
; 	   frame_sync = YES;	   			   //if frame sync has been received, put the rest of data in the array
	ldi R24,1
	sts _frame_sync,R24
	.dbline 974
; 	   receive_in = 0;					   //reset index
	clr R2
	sts _receive_in,R2
	.dbline 975
; 	   }
	.dbline 976
; 	 }   
	xjmp L32
L31:
	.dbline 978
;  
;  else if (frame_sync == YES){
	lds R24,_frame_sync
	cpi R24,1
	brne L35
	.dbline 978
	.dbline 979
;  	if (receive_in < 134){
	lds R24,_receive_in
	cpi R24,134
	brsh L37
	.dbline 979
	.dbline 980
; 	   SPI_data_buffer[receive_in] = SPDR;		//if frame sync has been received load buffer
	ldi R24,<_SPI_data_buffer
	ldi R25,>_SPI_data_buffer
	lds R30,_receive_in
	clr R31
	add R30,R24
	adc R31,R25
	in R2,0xf
	std z+0,R2
	.dbline 981
; 	   receive_in++;				  			//increment index
	lds R24,_receive_in
	subi R24,255    ; addi 1
	sts _receive_in,R24
	.dbline 982
; 	   }
	xjmp L38
L37:
	.dbline 983
; 	else{
	.dbline 984
; 	   SPI_data_buffer[135] = SPDR;				//if frame sync has been received load buffer
	in R2,0xf
	sts _SPI_data_buffer+135,R2
	.dbline 985
; 	   frame_sync = NO;		  					//look for next frame sync
	clr R2
	sts _frame_sync,R2
	.dbline 986
; 	   buffer_full = YES;						//buffer is full, allow for translation
	ldi R24,1
	sts _buffer_full,R24
	.dbline 987
; 	   }
L38:
	.dbline 988
; 	}
L35:
L32:
	.dbline -2
L30:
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
	.dbline 999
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
	.dbline 1000
;  UCSR0B = 0x00; 	 //disable while setting baud rate
	clr R2
	out 0xa,R2
	.dbline 1001
;  UCSR0A = 0x00;
	out 0xb,R2
	.dbline 1002
;  UCSR0C = 0x06;
	ldi R24,6
	sts 149,R24
	.dbline 1003
;  UBRR0L = 0x1F; 	 //set baud rate lo
	ldi R24,31
	out 0x9,R24
	.dbline 1004
;  UBRR0H = 0x00; 	 //set baud rate hi
	sts 144,R2
	.dbline 1005
;  UCSR0B = 0x98;
	ldi R24,152
	out 0xa,R24
	.dbline 1007
; 
;  PORTF |= 0x08; 	 //set U10 to be TX
	lds R24,98
	ori R24,8
	sts 98,R24
	.dbline 1008
;  PORTF &= ~0x04; 	 //set U8 to be RX
	lds R24,98
	andi R24,251
	sts 98,R24
	.dbline -2
L40:
	.dbline 0 ; func end
	ret
	.dbend
	.area vector(rom, abs)
	.org 72
	jmp _uart0_rx_isr
	.area text(rom, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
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
	.dbline 1014
;  
; }
; 
; #pragma interrupt_handler uart0_rx_isr:19
; void uart0_rx_isr(void)
; {
	.dbline 1015
;   uart_rx_data0 = UDR0;
	in R2,0xc
	sts _uart_rx_data0,R2
	.dbline 1017
;  
;   uart_new_data_sorted0++;
	lds R24,_uart_new_data_sorted0
	subi R24,255    ; addi 1
	sts _uart_new_data_sorted0,R24
	.dbline 1018
;   if (uart_rx_index0 == UART_RECEIVE_BUFFER){
	lds R24,_uart_rx_index0
	cpi R24,255
	brne L42
	.dbline 1018
	.dbline 1019
;  	   uart_rx_index0 = 0;
	clr R2
	sts _uart_rx_index0,R2
	.dbline 1020
; 	   uart_rx_buffer0[uart_rx_index0] = uart_rx_data0;
	ldi R24,<_uart_rx_buffer0
	ldi R25,>_uart_rx_buffer0
	mov R30,R2
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_uart_rx_data0
	std z+0,R2
	.dbline 1021
; 	   }
	xjmp L43
L42:
	.dbline 1022
	.dbline 1023
	lds R24,_uart_rx_index0
	subi R24,255    ; addi 1
	sts _uart_rx_index0,R24
	.dbline 1024
	ldi R24,<_uart_rx_buffer0
	ldi R25,>_uart_rx_buffer0
	lds R30,_uart_rx_index0
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_uart_rx_data0
	std z+0,R2
	.dbline 1025
L43:
	.dbline -2
L41:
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
	.dbline 1029
;  	else{
;  	   uart_rx_index0++;
; 	   uart_rx_buffer0[uart_rx_index0] = uart_rx_data0;
; 	   }
; }
; 
; void UART0_disable(void)
; {
	.dbline 1030
;   UCSR0B &= ~0x80;
	cbi 0xa,7
	.dbline -2
L44:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART0_enable _UART0_enable fV
	.even
_UART0_enable::
	.dbline -1
	.dbline 1034
; }
; 
; void UART0_enable(void)
; {
	.dbline 1035
;   UCSR0B |= 0x80;
	sbi 0xa,7
	.dbline -2
L45:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e uart1_init _uart1_init fV
	.even
_uart1_init::
	.dbline -1
	.dbline 1044
; }
; /***************************************************************/
; //UART1 initialisation
; // desired baud rate:38400
; // actual baud rate:38400 (0.0%)
; // char size: 8 bit
; // parity: Disabled
; void uart1_init(void)
; {
	.dbline 1045
;  UCSR1B = 0x00; //disable while setting baud rate
	clr R2
	sts 154,R2
	.dbline 1046
;  UCSR1A = 0x00;
	sts 155,R2
	.dbline 1047
;  UCSR1C = 0x06;
	ldi R24,6
	sts 157,R24
	.dbline 1048
;  UBRR1L = 0x07; //set baud rate lo
	ldi R24,7
	sts 153,R24
	.dbline 1049
;  UBRR1H = 0x00; //set baud rate hi
	sts 152,R2
	.dbline 1050
;  UCSR1B = 0x98;
	ldi R24,152
	sts 154,R24
	.dbline 1052
;  
;  PORTD |= 0x20; 	 //set U10 to be TX
	sbi 0x12,5
	.dbline 1053
;  PORTD &= ~0x10; 	 //set U8 to be RX
	cbi 0x12,4
	.dbline -2
L46:
	.dbline 0 ; func end
	ret
	.dbend
	.area vector(rom, abs)
	.org 120
	jmp _uart1_rx_isr
	.area text(rom, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
	.dbfunc e uart1_rx_isr _uart1_rx_isr fV
	.even
_uart1_rx_isr::
	st -y,R2
	st -y,R24
	in R2,0x3f
	st -y,R2
	.dbline -1
	.dbline 1059
	.dbline 1060
	lds R2,156
	sts _uart_rx_data1,R2
	.dbline 1061
	mov R24,R2
	cpi R24,80
	brne L48
	.dbline 1062
	ldi R24,1
	sts _bootloader,R24
L48:
	.dbline -2
L47:
	ld R2,y+
	out 0x3f,R2
	ld R24,y+
	ld R2,y+
	.dbline 0 ; func end
	reti
	.dbend
	.dbfunc e UART1_translate _UART1_translate fV
	.even
_UART1_translate::
	.dbline -1
	.dbline 1070
;  
; }
; 
; #pragma interrupt_handler uart1_rx_isr:31
; void uart1_rx_isr(void)
; {
;   uart_rx_data1 = UDR1;
;   if (uart_rx_data1 == chP)
;   	 bootloader = YES;
; }
; 
; /*************************************************************/
; /* 			This section is for the UART					 */
; /*************************************************************/
; /*************************************************************/
; void UART1_translate(void)
; {
	.dbline 1071
;  if (bootloader == YES){
	lds R24,_bootloader
	cpi R24,1
	brne L51
	.dbline 1071
	.dbline 1072
;  	SPI_disable();
	xcall _SPI_disable
	.dbline 1073
; 	UART0_disable();
	xcall _UART0_disable
	xjmp L54
L53:
	.dbline 1076
	.dbline 1077
	wdr
	.dbline 1078
	ldi R16,13
	xcall _UART1_transmit
	.dbline 1079
L54:
	.dbline 1076
	lds R2,_uart_tx_data1
	tst R2
	breq L53
	.dbline 1081
	jmp loader
	.dbline 1082
L51:
	.dbline -2
L50:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART1_transmit _UART1_transmit fV
;           data -> R16
	.even
_UART1_transmit::
	.dbline -1
	.dbline 1086
	.dbline 1087
	lds R2,155
	sbrs R2,5
	rjmp L57
	.dbline 1087
	.dbline 1088
	sts 156,R16
	.dbline 1089
	lds R24,_uart_tx_data1
	subi R24,255    ; addi 1
	sts _uart_tx_data1,R24
	.dbline 1090
L57:
	.dbline -2
L56:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e UART0_setup _UART0_setup fV
	.even
_UART0_setup::
	.dbline -1
	.dbline 1094
; 	//asm("jmp 0x1F800");
; 	
; 	while (uart_tx_data1 == 0){
; 		WDR();
; 		UART1_transmit(0x0D);
; 		}
; 	
; 	asm("jmp loader");
; 	}
; }
; /****************************************************************/
; void UART1_transmit(unsigned char data)
; {
;  if ((UCSR1A & 0x20) != 0){	  // UDRE0 is bit 5, buffer is empty?
; 	UDR1 = data;
; 	uart_tx_data1++;
; 	}
; }
; /***************************************************************/
; void UART0_setup(void)
; {
	.dbline 1095
;  NOP();
	nop
	.dbline -2
L59:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART0_transmit_counter _UART0_transmit_counter fV
	.even
_UART0_transmit_counter::
	.dbline -1
	.dbline 1099
; }
; /***************************************************************/
; void UART0_transmit_counter(void)
; {
	.dbline 1100
;  	if (transmit_counter0 != Transmit_Counter)
	lds R24,_transmit_counter0
	cpi R24,2
	breq L61
	.dbline 1101
; 	   transmit_counter0++;
	subi R24,255    ; addi 1
	sts _transmit_counter0,R24
	xjmp L62
L61:
	.dbline 1102
; 	else{
	.dbline 1103
; 	   transmit_counter0 = 0;	   //start the transmit counter
	clr R2
	sts _transmit_counter0,R2
	.dbline 1104
; 	   if (uart_tx_data0 == 0){
	lds R2,_uart_tx_data0
	tst R2
	brne L63
	.dbline 1104
	.dbline 1105
; 	   	  UART0_transmit(POUND);
	ldi R16,35
	xcall _UART0_transmit
	.dbline 1106
; 		  }
	xjmp L64
L63:
	.dbline 1107
; 	   else if (uart_tx_data0 == 1){
	lds R24,_uart_tx_data0
	cpi R24,1
	brne L65
	.dbline 1107
	.dbline 1108
; 		  UART0_transmit(chA);
	ldi R16,65
	xcall _UART0_transmit
	.dbline 1109
; 		  }
	xjmp L66
L65:
	.dbline 1110
; 	   else if (uart_tx_data0 == 2){
	lds R24,_uart_tx_data0
	cpi R24,2
	brne L67
	.dbline 1110
	.dbline 1111
; 		  UART0_transmit(Dformat);
	lds R16,_Dformat
	xcall _UART0_transmit
	.dbline 1112
; 		  }
	xjmp L68
L67:
	.dbline 1113
; 	   else if (uart_tx_data0 == 3){
	lds R24,_uart_tx_data0
	cpi R24,3
	brne L69
	.dbline 1113
	.dbline 1114
; 	   	  UART0_transmit(chB);
	ldi R16,66
	xcall _UART0_transmit
	.dbline 1115
; 		  }
	xjmp L70
L69:
	.dbline 1116
; 	   else if (uart_tx_data0 == 4){
	lds R24,_uart_tx_data0
	cpi R24,4
	brne L71
	.dbline 1116
	.dbline 1117
; 	   	  UART0_transmit(configuration);
	lds R16,_configuration
	xcall _UART0_transmit
	.dbline 1118
; 		  }
	xjmp L72
L71:
	.dbline 1119
; 	   else if (uart_tx_data0 == 5){
	lds R24,_uart_tx_data0
	cpi R24,5
	brne L73
	.dbline 1119
	.dbline 1120
; 	   	  UART0_transmit(chC);	  
	ldi R16,67
	xcall _UART0_transmit
	.dbline 1121
; 		  }
	xjmp L74
L73:
	.dbline 1122
; 	   else if (uart_tx_data0 == 6){
	lds R24,_uart_tx_data0
	cpi R24,6
	brne L75
	.dbline 1122
	.dbline 1123
; 	   	  UART0_transmit(ProgramNumber);
	lds R16,_ProgramNumber
	xcall _UART0_transmit
	.dbline 1124
; 		  }
	xjmp L76
L75:
	.dbline 1125
; 	   else if (uart_tx_data0 == 7){
	lds R24,_uart_tx_data0
	cpi R24,7
	brne L77
	.dbline 1125
	.dbline 1126
; 	   	  UART0_transmit(dialnorm);
	lds R16,_dialnorm
	xcall _UART0_transmit
	.dbline 1127
; 		  }
	xjmp L78
L77:
	.dbline 1128
; 	   else if (uart_tx_data0 == 8){
	lds R24,_uart_tx_data0
	cpi R24,8
	brne L79
	.dbline 1128
	.dbline 1129
; 	   	  UART0_transmit(chD);
	ldi R16,68
	xcall _UART0_transmit
	.dbline 1130
; 		  }
	xjmp L80
L79:
	.dbline 1131
; 	   else if (uart_tx_data0 == 9){
	lds R24,_uart_tx_data0
	cpi R24,9
	brne L81
	.dbline 1131
	.dbline 1132
; 	   	  UART0_transmit(mixlevel);
	lds R16,_mixlevel
	xcall _UART0_transmit
	.dbline 1133
; 		  }
	xjmp L82
L81:
	.dbline 1134
; 	   else if (uart_tx_data0 == 10){
	lds R24,_uart_tx_data0
	cpi R24,10
	brne L83
	.dbline 1134
	.dbline 1135
; 	   	  UART0_transmit(chR);
	ldi R16,82
	xcall _UART0_transmit
	.dbline 1136
; 		  }
	xjmp L84
L83:
	.dbline 1137
; 	   else if (uart_tx_data0 == 11){
	lds R24,_uart_tx_data0
	cpi R24,11
	brne L85
	.dbline 1137
	.dbline 1138
; 	   	  UART0_transmit(frame_rate);
	lds R16,_frame_rate
	xcall _UART0_transmit
	.dbline 1139
; 		  }
	xjmp L86
L85:
	.dbline 1140
; 	   else if (uart_tx_data0 == 12){
	lds R24,_uart_tx_data0
	cpi R24,12
	brne L87
	.dbline 1140
	.dbline 1141
; 	   	  UART0_transmit(chT);
	ldi R16,84
	xcall _UART0_transmit
	.dbline 1142
; 		  }
	xjmp L88
L87:
	.dbline 1143
; 	   else if (uart_tx_data0 == 13){
	lds R24,_uart_tx_data0
	cpi R24,13
	brne L89
	.dbline 1143
	.dbline 1144
; 	   	  UART0_transmit(data_rate);
	lds R16,_data_rate
	xcall _UART0_transmit
	.dbline 1145
; 		  }
	xjmp L90
L89:
	.dbline 1146
; 	   else if (uart_tx_data0 == 14){
	lds R24,_uart_tx_data0
	cpi R24,14
	brne L91
	.dbline 1146
	.dbline 1147
; 	   	  UART0_transmit(chX);
	ldi R16,88
	xcall _UART0_transmit
	.dbline 1148
; 	   	  }
	xjmp L92
L91:
	.dbline 1149
; 	   else if (uart_tx_data0 == 15){
	lds R24,_uart_tx_data0
	cpi R24,15
	brne L93
	.dbline 1149
	.dbline 1150
; 	   	  UART0_transmit(extended_bitstream_request);
	lds R16,_extended_bitstream_request
	xcall _UART0_transmit
	.dbline 1151
; 		  }
	xjmp L94
L93:
	.dbline 1152
; 	   else if (uart_tx_data0 == 16){
	lds R24,_uart_tx_data0
	cpi R24,16
	breq X2
	xjmp L95
X2:
	.dbline 1152
	.dbline 1153
; 	   	  if (extended_bitstream_request == chA)
	lds R24,_extended_bitstream_request
	cpi R24,65
	brne L97
	.dbline 1154
; 		  	 UART0_transmit(dolby_bitstream_mode);
	lds R16,_dolby_bitstream_mode
	xcall _UART0_transmit
	xjmp L96
L97:
	.dbline 1155
; 		  else if (extended_bitstream_request == chB)
	lds R24,_extended_bitstream_request
	cpi R24,66
	brne L99
	.dbline 1156
; 		  	 UART0_transmit(dolby_surround_mode);
	lds R16,_dolby_surround_mode
	xcall _UART0_transmit
	xjmp L96
L99:
	.dbline 1157
; 		  else if (extended_bitstream_request == chC)
	lds R24,_extended_bitstream_request
	cpi R24,67
	brne L101
	.dbline 1158
; 		  	 UART0_transmit(center_mixlevel);
	lds R16,_center_mixlevel
	xcall _UART0_transmit
	xjmp L96
L101:
	.dbline 1159
; 		  else if (extended_bitstream_request == chD)
	lds R24,_extended_bitstream_request
	cpi R24,68
	brne L103
	.dbline 1160
; 		  	 UART0_transmit(surround_mixlevel);
	lds R16,_surround_mixlevel
	xcall _UART0_transmit
	xjmp L96
L103:
	.dbline 1161
; 		  else if (extended_bitstream_request == chE)
	lds R24,_extended_bitstream_request
	cpi R24,69
	brne L105
	.dbline 1162
; 		  	 UART0_transmit(rf_overmodulation);
	lds R16,_rf_overmodulation
	xcall _UART0_transmit
	xjmp L96
L105:
	.dbline 1167
; 		  //else if (extended_bitstream_request == chF)
; 		  //	 UART0_transmit(begin_gain);
; 		  //else if (extended_bitstream_request == chG)
; 		  //	 UART0_transmit(end_gain);
; 		  else if (extended_bitstream_request == chH)
	lds R24,_extended_bitstream_request
	cpi R24,72
	brne L107
	.dbline 1168
; 		  	 UART0_transmit(room_type);
	lds R16,_room_type
	xcall _UART0_transmit
	xjmp L96
L107:
	.dbline 1169
; 		  else if (extended_bitstream_request == chI)
	lds R24,_extended_bitstream_request
	cpi R24,73
	brne L109
	.dbline 1170
; 		  	 UART0_transmit(dolby_samplerate);
	lds R16,_dolby_samplerate
	xcall _UART0_transmit
	xjmp L96
L109:
	.dbline 1171
; 		  else if (extended_bitstream_request == chJ)
	lds R24,_extended_bitstream_request
	cpi R24,74
	brne L111
	.dbline 1172
; 		  	 UART0_transmit(bit_depth);
	lds R16,_bit_depth
	xcall _UART0_transmit
	xjmp L96
L111:
	.dbline 1174
; 		  
; 		  else if (extended_bitstream_request == chK)
	lds R24,_extended_bitstream_request
	cpi R24,75
	brne L113
	.dbline 1175
; 		  	 UART0_transmit(DD_lt_rt_surround_mix);
	lds R16,_DD_lt_rt_surround_mix
	xcall _UART0_transmit
	xjmp L96
L113:
	.dbline 1176
; 		  else if (extended_bitstream_request == chL)
	lds R24,_extended_bitstream_request
	cpi R24,76
	brne L115
	.dbline 1177
; 		  	 UART0_transmit(DD_lt_rt_center_mix);
	lds R16,_DD_lt_rt_center_mix
	xcall _UART0_transmit
	xjmp L96
L115:
	.dbline 1178
; 		  else if (extended_bitstream_request == chM)
	lds R24,_extended_bitstream_request
	cpi R24,77
	brne L117
	.dbline 1179
; 		  	 UART0_transmit(DD_stereo_downmix);
	lds R16,_DD_stereo_downmix
	xcall _UART0_transmit
	xjmp L96
L117:
	.dbline 1180
; 		  else if (extended_bitstream_request == chN)
	lds R24,_extended_bitstream_request
	cpi R24,78
	brne L119
	.dbline 1181
; 		  	 UART0_transmit(DD_lo_ro_center_mix);
	lds R16,_DD_lo_ro_center_mix
	xcall _UART0_transmit
	xjmp L96
L119:
	.dbline 1182
; 		  else if (extended_bitstream_request == chO)
	lds R24,_extended_bitstream_request
	cpi R24,79
	brne L121
	.dbline 1183
; 		  	 UART0_transmit(DD_lo_ro_surround_mix);
	lds R16,_DD_lo_ro_surround_mix
	xcall _UART0_transmit
	xjmp L96
L121:
	.dbline 1185
; 		  
; 		  else if (extended_bitstream_request == chP)
	lds R24,_extended_bitstream_request
	cpi R24,80
	brne L123
	.dbline 1186
; 		  	 UART0_transmit(dolby_surround_ex);
	lds R16,_dolby_surround_ex
	xcall _UART0_transmit
	xjmp L96
L123:
	.dbline 1187
; 		  else if (extended_bitstream_request == chQ)
	lds R24,_extended_bitstream_request
	cpi R24,81
	brne L125
	.dbline 1188
; 		  	 UART0_transmit(dolby_headphone);
	lds R16,_dolby_headphone
	xcall _UART0_transmit
	xjmp L96
L125:
	.dbline 1189
; 		  else if (extended_bitstream_request == chR)
	lds R24,_extended_bitstream_request
	cpi R24,82
	brne L127
	.dbline 1190
; 		  	 UART0_transmit(ad_converter);
	lds R16,_ad_converter
	xcall _UART0_transmit
	xjmp L96
L127:
	.dbline 1191
; 		  else if (extended_bitstream_request == chS)
	lds R24,_extended_bitstream_request
	cpi R24,83
	brne L129
	.dbline 1192
; 		  	 UART0_transmit(dynamic_range_gain);
	lds R16,_dynamic_range_gain
	xcall _UART0_transmit
	xjmp L96
L129:
	.dbline 1193
; 		  else if (extended_bitstream_request == chT)
	lds R24,_extended_bitstream_request
	cpi R24,84
	brne L131
	.dbline 1194
; 		  	 UART0_transmit(compression_gain);
	lds R16,_compression_gain
	xcall _UART0_transmit
	xjmp L96
L131:
	.dbline 1195
; 		  else if (extended_bitstream_request == chU)
	lds R24,_extended_bitstream_request
	cpi R24,85
	brne L133
	.dbline 1196
; 		  	 UART0_transmit(original_bitstream);
	lds R16,_original_bitstream
	xcall _UART0_transmit
	xjmp L96
L133:
	.dbline 1197
; 		  else if (extended_bitstream_request == chV)
	lds R24,_extended_bitstream_request
	cpi R24,86
	brne L135
	.dbline 1198
; 		  	 UART0_transmit(copyright);
	lds R16,_copyright
	xcall _UART0_transmit
	xjmp L96
L135:
	.dbline 1199
; 		  else if (extended_bitstream_request == chW)
	lds R24,_extended_bitstream_request
	cpi R24,87
	brne L137
	.dbline 1200
; 		  	 UART0_transmit(DC_highpass_filter);
	lds R16,_DC_highpass_filter
	xcall _UART0_transmit
	xjmp L96
L137:
	.dbline 1201
; 		  else if (extended_bitstream_request == chX)
	lds R24,_extended_bitstream_request
	cpi R24,88
	brne L139
	.dbline 1202
; 		  	 UART0_transmit(bandwidth_lowpass_filter);
	lds R16,_bandwidth_lowpass_filter
	xcall _UART0_transmit
	xjmp L96
L139:
	.dbline 1203
; 		  else if (extended_bitstream_request == chY)
	lds R24,_extended_bitstream_request
	cpi R24,89
	brne L141
	.dbline 1204
; 		  	 UART0_transmit(LFE_lowpass_filter);
	lds R16,_LFE_lowpass_filter
	xcall _UART0_transmit
	xjmp L96
L141:
	.dbline 1205
; 		  else if (extended_bitstream_request == chZ)
	lds R24,_extended_bitstream_request
	cpi R24,90
	brne L143
	.dbline 1206
; 		  	 UART0_transmit(surround_3db_attn);
	lds R16,_surround_3db_attn
	xcall _UART0_transmit
	xjmp L96
L143:
	.dbline 1207
; 		  else if (extended_bitstream_request == chF)
	lds R24,_extended_bitstream_request
	cpi R24,70
	brne L145
	.dbline 1208
; 		  	 UART0_transmit(surround_90_phase_shift);
	lds R16,_surround_90_phase_shift
	xcall _UART0_transmit
	xjmp L96
L145:
	.dbline 1211
; 	   	 
; 		  else
; 		  	 UART0_transmit(NOT_AVAILABLE);
	ldi R16,255
	xcall _UART0_transmit
	.dbline 1212
; 		  }
	xjmp L96
L95:
	.dbline 1213
; 	   else if (uart_tx_data0 == 17){
	lds R24,_uart_tx_data0
	cpi R24,17
	brne L147
	.dbline 1213
	.dbline 1214
; 	   	  UART0_transmit(DOLLAR);
	ldi R16,36
	xcall _UART0_transmit
	.dbline 1215
; 		  }
	xjmp L148
L147:
	.dbline 1218
; 	   //else if (uart_tx_data0 == 9){
; 	   else
; 	   	  uart_tx_data0 = 0;
	clr R2
	sts _uart_tx_data0,R2
L148:
L96:
L94:
L92:
L90:
L88:
L86:
L84:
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
	.dbline 1220
L62:
	.dbline -2
L60:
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
	.dbline 1224
; 		  //}
; 	   }
; }
; /****************************************************************/
; unsigned char UART0_receive(void)
; {
	.dbline 1229
;  unsigned char i;
;  unsigned char dummy;
;  
; 	/* wait for data to be recieved */
; 	if ((UCSR0A & 0x80) != 0){	//RXC0 is bit 7
	sbis 0xb,7
	rjmp L150
	.dbline 1229
	.dbline 1231
; 		/* get and return received data from buffer */
; 		if ((UCSR0A & 0x1C) == 0){ //Checking for Parity, Framing and Buffer Errors
	in R24,0xb
	andi R24,28
	brne L152
	.dbline 1231
	.dbline 1232
; 		   i = UDR0;
	in R20,0xc
	.dbline 1233
; 		   uart_received0++;
	lds R24,_uart_received0
	subi R24,255    ; addi 1
	sts _uart_received0,R24
	.dbline 1234
; 		   }
	xjmp L153
L152:
	.dbline 1235
; 		else{
	.dbline 1236
; 			dummy = UDR0;
	in R22,0xc
	.dbline 1237
; 			UART0_RX_RESET();			//restart UART0 receiver
	xcall _UART0_RX_RESET
	.dbline 1238
; 			}
L153:
	.dbline 1239
; 	}
L150:
	.dbline 1240
;  return i;
	mov R16,R20
	.dbline -2
L149:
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
	.dbline 1244
; }
; /****************************************************************/
; void UART0_RX_RESET(void)
; {
	.dbline 1245
;  UCSR0B &= ~0x10;			//disable RXEN
	cbi 0xa,4
	.dbline 1246
;  wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 1247
;  UCSR0B |= 0x10;			//enable RXEN
	sbi 0xa,4
	.dbline -2
L154:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART0_transmit _UART0_transmit fV
;           data -> R16
	.even
_UART0_transmit::
	.dbline -1
	.dbline 1251
	.dbline 1252
	sbis 0xb,5
	rjmp L156
	.dbline 1252
	.dbline 1253
	out 0xc,R16
	.dbline 1254
	lds R24,_uart_tx_data0
	subi R24,255    ; addi 1
	sts _uart_tx_data0,R24
	.dbline 1255
L156:
	.dbline -2
L155:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e UART0_receive_buffer _UART0_receive_buffer fV
;           data -> R16
	.even
_UART0_receive_buffer::
	.dbline -1
	.dbline 1259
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
	.dbline 1260
;  if (uart_received0 != 0){
	lds R2,_uart_received0
	tst R2
	breq L159
	.dbline 1260
	.dbline 1261
;  	uart_received0--;
	mov R24,R2
	subi R24,1
	sts _uart_received0,R24
	.dbline 1262
; 	uart_new_data_sorted0++;
	lds R24,_uart_new_data_sorted0
	subi R24,255    ; addi 1
	sts _uart_new_data_sorted0,R24
	.dbline 1263
;  	if (uart_rx_index0 == UART_RECEIVE_BUFFER){
	lds R24,_uart_rx_index0
	cpi R24,255
	brne L161
	.dbline 1263
	.dbline 1264
;  	   uart_rx_index0 = 0;
	clr R2
	sts _uart_rx_index0,R2
	.dbline 1265
; 	   uart_rx_buffer0[uart_rx_index0] = data;
	ldi R24,<_uart_rx_buffer0
	ldi R25,>_uart_rx_buffer0
	mov R30,R2
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 1266
; 	   }
	xjmp L162
L161:
	.dbline 1267
;  	else{
	.dbline 1268
;  	   uart_rx_index0++;
	lds R24,_uart_rx_index0
	subi R24,255    ; addi 1
	sts _uart_rx_index0,R24
	.dbline 1269
; 	   uart_rx_buffer0[uart_rx_index0] = data;
	ldi R24,<_uart_rx_buffer0
	ldi R25,>_uart_rx_buffer0
	lds R30,_uart_rx_index0
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 1270
; 	   }
L162:
	.dbline 1271
L159:
	.dbline -2
L158:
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
	.dbline 1275
; 	}
; }
; /*************************************************************/
; void UART0_translate(unsigned char *data_buffer)
; {
	.dbline 1276
;   unsigned char index2=0;
	clr R22
	.dbline 1277
;   unsigned char i = 0;
	clr R20
	.dbline 1279
;   
;   if ((uart_new_data_sorted0 != 0) && (uart_sort_data0 == NO)){
	lds R2,_uart_new_data_sorted0
	tst R2
	brne X3
	xjmp L164
X3:
	lds R2,_uart_sort_data0
	tst R2
	breq X4
	xjmp L164
X4:
	.dbline 1279
	.dbline 1280
;  	uart_new_data_sorted0--;
	lds R24,_uart_new_data_sorted0
	subi R24,1
	sts _uart_new_data_sorted0,R24
	.dbline 1281
; 	if ((uart_received_POUND0 == NO) && (*(data_buffer + translate_index0) == POUND)){
	lds R2,_uart_received_POUND0
	tst R2
	brne L166
	lds R30,_translate_index0
	clr R31
	add R30,R10
	adc R31,R11
	ldd R24,z+0
	cpi R24,35
	brne L166
	.dbline 1281
	.dbline 1283
; 		//POUND_index = data_buffer + translate_index0;	   // hold index for sorting purposes
; 		uart_received_POUND0 = YES;
	ldi R24,1
	sts _uart_received_POUND0,R24
	.dbline 1284
; 		rx_index_temp0 = 0;
	clr R2
	sts _rx_index_temp0,R2
	.dbline 1286
; 		//rx_buffer[7] = 0;  	   // erase content in rx_buffer in case of small data packet
; 		if (translate_index0 == UART_RECEIVE_BUFFER)
	lds R24,_translate_index0
	cpi R24,255
	brne L168
	.dbline 1287
; 		   translate_index0 = 0;
	sts _translate_index0,R2
	xjmp L165
L168:
	.dbline 1289
; 		else
; 		   translate_index0++;
	lds R24,_translate_index0
	subi R24,255    ; addi 1
	sts _translate_index0,R24
	.dbline 1290
; 	   }
	xjmp L165
L166:
	.dbline 1292
; 
; 	else if ((uart_received_DOLLAR0 == NO) && (uart_received_POUND0 == YES)){
	lds R2,_uart_received_DOLLAR0
	tst R2
	breq X5
	xjmp L170
X5:
	lds R24,_uart_received_POUND0
	cpi R24,1
	breq X6
	xjmp L170
X6:
	.dbline 1292
	.dbline 1293
; 	   if (*(data_buffer + translate_index0) == DOLLAR){
	lds R30,_translate_index0
	clr R31
	add R30,R10
	adc R31,R11
	ldd R24,z+0
	cpi R24,36
	brne L172
	.dbline 1293
	.dbline 1295
; 		 	//DOLLAR_index = data_buffer + translate_index0;	   // hold index for sorting purposes
; 			uart_received_DOLLAR0 = YES;
	ldi R24,1
	sts _uart_received_DOLLAR0,R24
	.dbline 1296
; 			uart_sort_data0 = YES;		 					   // dollar has been received sort data
	sts _uart_sort_data0,R24
	.dbline 1297
; 			if (translate_index0 == UART_RECEIVE_BUFFER)
	lds R24,_translate_index0
	cpi R24,255
	brne L174
	.dbline 1298
; 			   translate_index0 = 0;
	clr R2
	sts _translate_index0,R2
	xjmp L165
L174:
	.dbline 1300
; 			else
; 			   translate_index0++;
	lds R24,_translate_index0
	subi R24,255    ; addi 1
	sts _translate_index0,R24
	.dbline 1301
; 			}
	xjmp L165
L172:
	.dbline 1302
; 		else{
	.dbline 1303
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
	.dbline 1304
; 			rx_index_temp0++;
	lds R24,_rx_index_temp0
	subi R24,255    ; addi 1
	sts _rx_index_temp0,R24
	.dbline 1305
; 			if (translate_index0 == UART_RECEIVE_BUFFER)
	lds R24,_translate_index0
	cpi R24,255
	brne L176
	.dbline 1306
; 			   translate_index0 = 0;
	clr R2
	sts _translate_index0,R2
	xjmp L165
L176:
	.dbline 1308
; 			else
; 			   translate_index0++;
	lds R24,_translate_index0
	subi R24,255    ; addi 1
	sts _translate_index0,R24
	.dbline 1309
; 			}
	.dbline 1310
;     	}
	xjmp L165
L170:
	.dbline 1312
; 	
; 	else{
	.dbline 1313
; 		 if (translate_index0 == UART_RECEIVE_BUFFER)
	lds R24,_translate_index0
	cpi R24,255
	brne L178
	.dbline 1314
; 	   	 	translate_index0 = 0;
	clr R2
	sts _translate_index0,R2
	xjmp L165
L178:
	.dbline 1316
; 		else
; 	   		translate_index0++;
	lds R24,_translate_index0
	subi R24,255    ; addi 1
	sts _translate_index0,R24
	.dbline 1317
; 		}
	.dbline 1319
; 	
; 	}
	xjmp L165
L164:
	.dbline 1322
;     
;   
;   else{
	.dbline 1325
;   
;   	 // if dollar and pound has been received then begin to process data
;   	 if ((uart_received_POUND0 == YES) && (uart_received_DOLLAR0 == YES)){
	lds R24,_uart_received_POUND0
	cpi R24,1
	breq X7
	xjmp L180
X7:
	lds R24,_uart_received_DOLLAR0
	cpi R24,1
	breq X8
	xjmp L180
X8:
	.dbline 1325
	.dbline 1329
; 	 
; 	 
; 	 /************************************************************/
; 	   if (setup_temp_mode != MODE4){
	lds R24,_setup_temp_mode
	cpi R24,4
	brne X9
	xjmp L182
X9:
	.dbline 1329
	.dbline 1332
; 	   	// check if general response A, B, C, E, F, G or A, B, C
; 		// check if A command reception
;   		if ((rx_buffer[0] == chA) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,65
	brne L184
	tst R22
	brne L184
	.dbline 1332
	.dbline 1333
; 		  	 index2++;
	inc R22
	.dbline 1334
; 			 }
L184:
	.dbline 1336
;         // check if B command reception
;   	    if ((rx_buffer[1] == chB) && (index2 == 1)){
	lds R24,_rx_buffer+1
	cpi R24,66
	brne L186
	cpi R22,1
	brne L186
	.dbline 1336
	.dbline 1337
; 		  	 index2++;
	inc R22
	.dbline 1338
; 			 }
L186:
	.dbline 1341
;         
; 		// check if C command reception
;   	    if ((rx_buffer[2] == chC) && (index2 == 2)){
	lds R24,_rx_buffer+2
	cpi R24,67
	brne L189
	cpi R22,2
	brne L189
	.dbline 1341
	.dbline 1342
; 		  	 index2++;
	inc R22
	.dbline 1343
; 			 }
L189:
	.dbline 1345
;         
; 		if ((rx_buffer[2] == chC) && (index2 == 3)){
	lds R24,_rx_buffer+2
	cpi R24,67
	brne L192
	cpi R22,3
	brne L192
	.dbline 1345
	.dbline 1346
; 			 index2++;
	inc R22
	.dbline 1347
; 			 ProgramNumber = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _ProgramNumber,R2
	.dbline 1348
; 			 }		
L192:
	.dbline 1360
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
	brne L196
	cpi R22,4
	brne L196
	.dbline 1360
	.dbline 1361
; 		  	 index2++;
	inc R22
	.dbline 1362
; 			 }
L196:
	.dbline 1364
;     
; 	    if ((rx_buffer[4] == chE) && (index2 == 5)){
	lds R24,_rx_buffer+4
	cpi R24,69
	brne L199
	cpi R22,5
	brne L199
	.dbline 1364
	.dbline 1365
; 		  	 index2++;
	inc R22
	.dbline 1366
; 			 input_type = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _input_type,R2
	.dbline 1367
; 			 if (input_type != pinput_type){
	lds R2,_pinput_type
	lds R3,_input_type
	cp R3,R2
	breq L203
	.dbline 1367
	.dbline 1368
; 			 	SAVE_DATA(SOURCE_ADDRESS, input_type);
	mov R18,R3
	ldi R16,223
	xcall _SAVE_DATA
	.dbline 1369
; 				WDR();
	wdr
	.dbline 1370
; 				pinput_type = input_type;
	lds R2,_input_type
	sts _pinput_type,R2
	.dbline 1371
; 				dolby_reset = YES;
	ldi R24,1
	sts _dolby_reset,R24
	.dbline 1372
; 				}
L203:
	.dbline 1373
; 			 }
L199:
	.dbline 1374
;   	    if ((rx_buffer[4] == chE) && (index2 == 6)){
	lds R24,_rx_buffer+4
	cpi R24,69
	brne L205
	cpi R22,6
	brne L205
	.dbline 1374
	.dbline 1375
; 			 index2++;
	inc R22
	.dbline 1376
; 			 if (input != rx_buffer[6])
	lds R2,_rx_buffer+6
	lds R3,_input
	cp R3,R2
	breq L208
	.dbline 1377
; 			 	dolby_reset = YES;
	ldi R24,1
	sts _dolby_reset,R24
L208:
	.dbline 1378
; 			 input = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _input,R2
	.dbline 1379
; 			 }
L205:
	.dbline 1382
;         
; 		// check if F command reception
;   	    if ((rx_buffer[7] == chF) && (index2 == 7)){
	lds R24,_rx_buffer+7
	cpi R24,70
	brne L212
	cpi R22,7
	brne L212
	.dbline 1382
	.dbline 1383
; 		  	 index2++;
	inc R22
	.dbline 1384
; 			 }
L212:
	.dbline 1385
;   	    if ((rx_buffer[7] == chF) && (index2 == 8)){
	lds R24,_rx_buffer+7
	cpi R24,70
	brne L215
	cpi R22,8
	brne L215
	.dbline 1385
	.dbline 1387
; 			 //index2++;
; 			 index2 = 11;
	ldi R22,11
	.dbline 1388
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
	.dbline 1389
; 			 }
L215:
	.dbline 1392
; 		
; 		// check if G command reception
; 		if ((rx_buffer[11] == chG) && (index2 == 11)){
	lds R24,_rx_buffer+11
	cpi R24,71
	brne L221
	cpi R22,11
	brne L221
	.dbline 1392
	.dbline 1393
; 			 index2++;
	inc R22
	.dbline 1394
; 			 }
L221:
	.dbline 1395
; 		if ((rx_buffer[11] == chG) && (index2 == 12)){
	lds R24,_rx_buffer+11
	cpi R24,71
	brne L224
	cpi R22,12
	brne L224
	.dbline 1395
	.dbline 1396
; 		  	 index2++;
	inc R22
	.dbline 1397
; 			 audio_monitor = rx_buffer[12];
	lds R2,_rx_buffer+12
	sts _audio_monitor,R2
	.dbline 1399
; 			 
; 			 preset_index = NO_PRESET;
	ldi R24,255
	sts _preset_index,R24
	.dbline 1400
; 			 if (mode == MODE2){
	lds R24,_mode
	cpi R24,2
	brne L228
	.dbline 1400
	.dbline 1401
; 			 	if (preset_index != current_preset)
	lds R2,_current_preset
	lds R3,_preset_index
	cp R3,R2
	breq L230
	.dbline 1402
; 				   save_data = YES;
	ldi R24,1
	sts _save_data,R24
	xjmp L231
L230:
	.dbline 1404
; 				else
; 				   save_data = NO;
	clr R2
	sts _save_data,R2
L231:
	.dbline 1406
; 			 
; 			 	save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1407
; 			 	current_preset = preset_index;
	lds R2,_preset_index
	sts _current_preset,R2
	.dbline 1408
; 			 	}
L228:
	.dbline 1409
; 			 }
L224:
	.dbline 1411
; 		
; 		if ((rx_buffer[11] == chG) && (index2 == 13)){
	lds R24,_rx_buffer+11
	cpi R24,71
	brne L232
	cpi R22,13
	brne L232
	.dbline 1411
	.dbline 1412
; 			 index2++;
	inc R22
	.dbline 1413
; 			 preset_selector = rx_buffer[13];
	lds R2,_rx_buffer+13
	sts _preset_selector,R2
	.dbline 1414
; 			 } 	
L232:
	.dbline 1416
; 		// check if P command reception
; 		if ((rx_buffer[14] == chP) && (index2 == 14)){
	lds R24,_rx_buffer+14
	cpi R24,80
	brne L236
	cpi R22,14
	brne L236
	.dbline 1416
	.dbline 1417
; 			 index2++;
	inc R22
	.dbline 1418
; 			 }
L236:
	.dbline 1419
; 		if ((rx_buffer[14] == chP) && (index2 == 15)){
	lds R24,_rx_buffer+14
	cpi R24,80
	brne L239
	cpi R22,15
	brne L239
	.dbline 1419
	.dbline 1420
; 		  	 index2++;
	inc R22
	.dbline 1421
; 			 PLEenable = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _PLEenable,R2
	.dbline 1422
; 			 }
L239:
	.dbline 1425
; 		
; 		// check if V command reception
; 		if ((rx_buffer[16] == chV) && (index2 == 16)){
	lds R24,_rx_buffer+16
	cpi R24,86
	brne L243
	cpi R22,16
	brne L243
	.dbline 1425
	.dbline 1426
; 			 index2++;
	inc R22
	.dbline 1427
; 			 }
L243:
	.dbline 1428
; 		if ((rx_buffer[16] == chV) && (index2 == 17)){
	lds R24,_rx_buffer+16
	cpi R24,86
	brne L246
	cpi R22,17
	brne L246
	.dbline 1428
	.dbline 1429
; 		  	 index2++;
	inc R22
	.dbline 1430
; 			 voiceover = rx_buffer[17];
	lds R2,_rx_buffer+17
	sts _voiceover,R2
	.dbline 1431
; 			 }
L246:
	.dbline 1434
; 		 
; 		// check if X command reception
; 		if ((rx_buffer[18] == chX) && (index2 == 18)){
	lds R24,_rx_buffer+18
	cpi R24,88
	brne L250
	cpi R22,18
	brne L250
	.dbline 1434
	.dbline 1435
; 			 index2++;
	inc R22
	.dbline 1436
; 			 }
L250:
	.dbline 1437
; 		if ((rx_buffer[18] == chX) && (index2 == 19)){
	lds R24,_rx_buffer+18
	cpi R24,88
	breq X10
	xjmp L183
X10:
	cpi R22,19
	breq X11
	xjmp L183
X11:
	.dbline 1437
	.dbline 1438
; 		  	 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 1439
; 			 index2 = 0;
	clr R22
	.dbline 1440
; 			 extended_bitstream_request = rx_buffer[19];
	lds R2,_rx_buffer+19
	sts _extended_bitstream_request,R2
	.dbline 1442
; 			 
; 			 preset_gain_receive = NO;
	clr R2
	sts _preset_gain_receive,R2
	xjmp L258
L257:
	.dbline 1444
	.dbline 1445
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1446
	inc R20
	.dbline 1447
L258:
	.dbline 1444
; 	 		 
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L257
	.dbline 1449
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 
; 			 if (setup_mode == YES){
	lds R24,_setup_mode
	cpi R24,1
	breq X12
	xjmp L183
X12:
	.dbline 1449
	.dbline 1450
; 			 	mode = setup_temp_mode;		  //change mode to mode from User
	lds R2,_setup_temp_mode
	sts _mode,R2
	.dbline 1451
; 				SAVE_MODE_IN_EEPROM();
	xcall _SAVE_MODE_IN_EEPROM
	.dbline 1452
; 			  	setup_mode = NO;
	clr R2
	sts _setup_mode,R2
	.dbline 1453
; 				}
	.dbline 1454
; 			 }
	.dbline 1455
; 		  }
	xjmp L183
L182:
	.dbline 1456
; 	 else{
	.dbline 1460
; 	  /************************************************************/
; 	 	// check if general response A, B, C, E, F, G or A, B, C
; 		// check if A command reception
;   		if ((rx_buffer[0] == chA) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,65
	brne L262
	tst R22
	brne L262
	.dbline 1460
	.dbline 1461
; 		  	 index2++;
	inc R22
	.dbline 1462
; 			 }
L262:
	.dbline 1464
;         // check if B command reception
;   	    if ((rx_buffer[1] == chB) && (index2 == 1)){
	lds R24,_rx_buffer+1
	cpi R24,66
	brne L264
	cpi R22,1
	brne L264
	.dbline 1464
	.dbline 1465
; 		  	 index2++;
	inc R22
	.dbline 1466
; 			 }
L264:
	.dbline 1469
;         
; 		// check if C command reception
;   	    if ((rx_buffer[2] == chC) && (index2 == 2)){
	lds R24,_rx_buffer+2
	cpi R24,67
	brne L267
	cpi R22,2
	brne L267
	.dbline 1469
	.dbline 1470
; 		  	 index2++;
	inc R22
	.dbline 1471
; 			 }
L267:
	.dbline 1473
;         
; 		if ((rx_buffer[2] == chC) && (index2 == 3)){
	lds R24,_rx_buffer+2
	cpi R24,67
	brne L270
	cpi R22,3
	brne L270
	.dbline 1473
	.dbline 1474
; 			 index2++;
	inc R22
	.dbline 1475
; 			 ProgramNumber = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _ProgramNumber,R2
	.dbline 1476
; 			 }		
L270:
	.dbline 1488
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
	brne L274
	cpi R22,4
	brne L274
	.dbline 1488
	.dbline 1489
; 		  	 index2++;
	inc R22
	.dbline 1490
; 			 }
L274:
	.dbline 1492
;     
; 	    if ((rx_buffer[4] == chE) && (index2 == 5)){
	lds R24,_rx_buffer+4
	cpi R24,69
	brne L277
	cpi R22,5
	brne L277
	.dbline 1492
	.dbline 1493
; 		  	 index2++;
	inc R22
	.dbline 1494
; 			 input_type = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _input_type,R2
	.dbline 1495
; 			 if (input_type != pinput_type){
	lds R2,_pinput_type
	lds R3,_input_type
	cp R3,R2
	breq L281
	.dbline 1495
	.dbline 1496
; 			 	SAVE_DATA(SOURCE_ADDRESS, input_type);
	mov R18,R3
	ldi R16,223
	xcall _SAVE_DATA
	.dbline 1497
; 				WDR();
	wdr
	.dbline 1498
; 				pinput_type = input_type;
	lds R2,_input_type
	sts _pinput_type,R2
	.dbline 1499
; 				dolby_reset = YES;
	ldi R24,1
	sts _dolby_reset,R24
	.dbline 1500
; 				}
L281:
	.dbline 1501
; 			 }
L277:
	.dbline 1502
;   	    if ((rx_buffer[4] == chE) && (index2 == 6)){
	lds R24,_rx_buffer+4
	cpi R24,69
	brne L283
	cpi R22,6
	brne L283
	.dbline 1502
	.dbline 1503
; 			 index2++;
	inc R22
	.dbline 1504
; 			 if (input != rx_buffer[6])
	lds R2,_rx_buffer+6
	lds R3,_input
	cp R3,R2
	breq L286
	.dbline 1505
; 			 	dolby_reset = YES;
	ldi R24,1
	sts _dolby_reset,R24
L286:
	.dbline 1506
; 			 input = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _input,R2
	.dbline 1507
; 			 }
L283:
	.dbline 1510
;         
; 		// check if F command reception
;   	    if ((rx_buffer[7] == chF) && (index2 == 7)){
	lds R24,_rx_buffer+7
	cpi R24,70
	brne L290
	cpi R22,7
	brne L290
	.dbline 1510
	.dbline 1511
; 		  	 index2++;
	inc R22
	.dbline 1512
; 			 }
L290:
	.dbline 1513
;   	    if ((rx_buffer[7] == chF) && (index2 == 8)){
	lds R24,_rx_buffer+7
	cpi R24,70
	brne L293
	cpi R22,8
	brne L293
	.dbline 1513
	.dbline 1515
; 			 //index2++;
; 			 index2 = 11;
	ldi R22,11
	.dbline 1516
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
	.dbline 1517
; 			 }
L293:
	.dbline 1518
; 		if ((rx_buffer[7] == chF) && (index2 == 11)){
	lds R24,_rx_buffer+7
	cpi R24,70
	brne L299
	cpi R22,11
	brne L299
	.dbline 1518
	.dbline 1519
; 		     index2 = 14;
	ldi R22,14
	.dbline 1520
; 			 ext_volume_level = rx_buffer[11]*100 + rx_buffer[12]*10 + rx_buffer[13];
	lds R2,_rx_buffer+12
	ldi R24,10
	mul R24,R2
	movw R2,R0
	lds R4,_rx_buffer+11
	ldi R24,100
	mul R24,R4
	mov R4,R0
	add R4,R2
	lds R2,_rx_buffer+13
	add R4,R2
	sts _ext_volume_level,R4
	.dbline 1521
; 			 }
L299:
	.dbline 1523
; 		// check if G command reception
; 		if ((rx_buffer[14] == chG) && (index2 == 14)){
	lds R24,_rx_buffer+14
	cpi R24,71
	brne L305
	cpi R22,14
	brne L305
	.dbline 1523
	.dbline 1524
; 			 index2++;
	inc R22
	.dbline 1525
; 			 }
L305:
	.dbline 1526
; 		if ((rx_buffer[14] == chG) && (index2 == 15)){
	lds R24,_rx_buffer+14
	cpi R24,71
	brne L308
	cpi R22,15
	brne L308
	.dbline 1526
	.dbline 1527
; 		  	 index2++;
	inc R22
	.dbline 1528
; 			 audio_monitor = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _audio_monitor,R2
	.dbline 1530
; 			 
; 			 preset_index = NO_PRESET;
	ldi R24,255
	sts _preset_index,R24
	.dbline 1531
; 			 if (mode == MODE2){
	lds R24,_mode
	cpi R24,2
	brne L312
	.dbline 1531
	.dbline 1532
; 			 	if (preset_index != current_preset)
	lds R2,_current_preset
	lds R3,_preset_index
	cp R3,R2
	breq L314
	.dbline 1533
; 				   save_data = YES;
	ldi R24,1
	sts _save_data,R24
	xjmp L315
L314:
	.dbline 1535
; 				else
; 				   save_data = NO;
	clr R2
	sts _save_data,R2
L315:
	.dbline 1537
; 			 
; 			 	save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1538
; 			 	current_preset = preset_index;
	lds R2,_preset_index
	sts _current_preset,R2
	.dbline 1539
; 			 	}
L312:
	.dbline 1540
; 			 }
L308:
	.dbline 1542
; 		
; 		if ((rx_buffer[14] == chG) && (index2 == 16)){
	lds R24,_rx_buffer+14
	cpi R24,71
	brne L316
	cpi R22,16
	brne L316
	.dbline 1542
	.dbline 1543
; 			 index2++;
	inc R22
	.dbline 1544
; 			 preset_selector = rx_buffer[16];
	lds R2,_rx_buffer+16
	sts _preset_selector,R2
	.dbline 1545
; 			 } 	
L316:
	.dbline 1547
; 		// check if P command reception
; 		if ((rx_buffer[17] == chP) && (index2 == 17)){
	lds R24,_rx_buffer+17
	cpi R24,80
	brne L320
	cpi R22,17
	brne L320
	.dbline 1547
	.dbline 1548
; 			 index2++;
	inc R22
	.dbline 1549
; 			 }
L320:
	.dbline 1550
; 		if ((rx_buffer[17] == chP) && (index2 == 18)){
	lds R24,_rx_buffer+17
	cpi R24,80
	brne L323
	cpi R22,18
	brne L323
	.dbline 1550
	.dbline 1551
; 		  	 index2++;
	inc R22
	.dbline 1552
; 			 PLEenable = rx_buffer[18];
	lds R2,_rx_buffer+18
	sts _PLEenable,R2
	.dbline 1553
; 			 }
L323:
	.dbline 1556
; 				 
; 		// check if X command reception
; 		if ((rx_buffer[19] == chX) && (index2 == 19)){
	lds R24,_rx_buffer+19
	cpi R24,88
	brne L327
	cpi R22,19
	brne L327
	.dbline 1556
	.dbline 1557
; 			 index2++;
	inc R22
	.dbline 1558
; 			 }
L327:
	.dbline 1559
; 		if ((rx_buffer[19] == chX) && (index2 == 20)){
	lds R24,_rx_buffer+19
	cpi R24,88
	brne L330
	cpi R22,20
	brne L330
	.dbline 1559
	.dbline 1560
; 		  	 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 1561
; 			 index2 = 0;
	clr R22
	.dbline 1562
; 			 extended_bitstream_request = rx_buffer[20];
	lds R2,_rx_buffer+20
	sts _extended_bitstream_request,R2
	.dbline 1564
; 		
; 			 preset_gain_receive = NO;
	clr R2
	sts _preset_gain_receive,R2
	xjmp L335
L334:
	.dbline 1566
	.dbline 1567
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1568
	inc R20
	.dbline 1569
L335:
	.dbline 1566
; 	 		 
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L334
	.dbline 1571
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 
; 			 if (setup_mode == YES){
	lds R24,_setup_mode
	cpi R24,1
	brne L337
	.dbline 1571
	.dbline 1572
; 			 	mode = setup_temp_mode;		  //change mode to mode from User
	lds R2,_setup_temp_mode
	sts _mode,R2
	.dbline 1573
; 				SAVE_MODE_IN_EEPROM();
	xcall _SAVE_MODE_IN_EEPROM
	.dbline 1574
; 			  	setup_mode = NO;
	clr R2
	sts _setup_mode,R2
	.dbline 1575
; 				}
L337:
	.dbline 1576
; 			 }
L330:
	.dbline 1577
; 		}
L183:
	.dbline 1579
; 	/***********************************************************/
; 	  if (setup_temp_mode != MODE4){
	lds R24,_setup_temp_mode
	cpi R24,4
	brne X13
	xjmp L339
X13:
	.dbline 1579
	.dbline 1581
; 	  // check if F command reception
;   	    if ((rx_buffer[0] == chF) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,70
	brne L341
	tst R22
	brne L341
	.dbline 1581
	.dbline 1582
; 		  	index2++;
	inc R22
	.dbline 1583
; 			 }
L341:
	.dbline 1584
;         if ((rx_buffer[0] == chF) && (index2 == 1)){
	lds R24,_rx_buffer
	cpi R24,70
	brne L343
	cpi R22,1
	brne L343
	.dbline 1584
	.dbline 1586
; 		  	 //index2++;
; 			 index2 = 4;
	ldi R22,4
	.dbline 1587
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
	.dbline 1588
; 			 }
L343:
	.dbline 1591
;   	    
; 		// check if E command reception
;   	    if ((rx_buffer[4] == chE) && (index2 == 4)){
	lds R24,_rx_buffer+4
	cpi R24,69
	brne L348
	cpi R22,4
	brne L348
	.dbline 1591
	.dbline 1592
; 		  	 index2++;
	inc R22
	.dbline 1593
; 			 }
L348:
	.dbline 1595
;     
; 	    if ((rx_buffer[4] == chE) && (index2 == 5)){
	lds R24,_rx_buffer+4
	cpi R24,69
	brne L351
	cpi R22,5
	brne L351
	.dbline 1595
	.dbline 1596
; 		  	 index2++;
	inc R22
	.dbline 1597
; 			 input_type = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _input_type,R2
	.dbline 1598
; 			 if (input_type != pinput_type){
	lds R2,_pinput_type
	lds R3,_input_type
	cp R3,R2
	breq L355
	.dbline 1598
	.dbline 1599
; 			 	SAVE_DATA(SOURCE_ADDRESS, input_type);
	mov R18,R3
	ldi R16,223
	xcall _SAVE_DATA
	.dbline 1600
; 				WDR();
	wdr
	.dbline 1601
; 				pinput_type = input_type;
	lds R2,_input_type
	sts _pinput_type,R2
	.dbline 1602
; 				dolby_reset = YES;
	ldi R24,1
	sts _dolby_reset,R24
	.dbline 1603
; 				}
L355:
	.dbline 1604
; 			 }
L351:
	.dbline 1605
;   	    if ((rx_buffer[4] == chE) && (index2 == 6)){
	lds R24,_rx_buffer+4
	cpi R24,69
	brne L357
	cpi R22,6
	brne L357
	.dbline 1605
	.dbline 1606
; 			 index2++;
	inc R22
	.dbline 1607
; 			 if (input != rx_buffer[6])
	lds R2,_rx_buffer+6
	lds R3,_input
	cp R3,R2
	breq L360
	.dbline 1608
; 			 	dolby_reset = YES;
	ldi R24,1
	sts _dolby_reset,R24
L360:
	.dbline 1609
; 			 input = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _input,R2
	.dbline 1610
; 			 }
L357:
	.dbline 1612
;         
; 		if ((rx_buffer[0] == chF) && (index2 == 7)){
	lds R24,_rx_buffer
	cpi R24,70
	breq X14
	xjmp L340
X14:
	cpi R22,7
	breq X15
	xjmp L340
X15:
	.dbline 1612
	.dbline 1613
; 			 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 1614
; 			 index2 = 0;
	clr R22
	.dbline 1616
; 			 
; 			 SPI_disable();	   // if volume change disable metadata reads
	xcall _SPI_disable
	xjmp L367
L366:
	.dbline 1618
	.dbline 1619
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1620
	inc R20
	.dbline 1621
L367:
	.dbline 1618
; 			 
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L366
	.dbline 1622
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 }
	.dbline 1623
; 		}
	xjmp L340
L339:
	.dbline 1624
; 	  else{
	.dbline 1626
; 	  	// check if F command reception
;   	    if ((rx_buffer[0] == chF) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,70
	brne L369
	tst R22
	brne L369
	.dbline 1626
	.dbline 1627
; 		  	index2++;
	inc R22
	.dbline 1628
; 			 }
L369:
	.dbline 1629
;         if ((rx_buffer[0] == chF) && (index2 == 1)){
	lds R24,_rx_buffer
	cpi R24,70
	brne L371
	cpi R22,1
	brne L371
	.dbline 1629
	.dbline 1631
; 		  	 //index2++;
; 			 index2 = 4;
	ldi R22,4
	.dbline 1632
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
	.dbline 1633
; 			 }
L371:
	.dbline 1634
;   	    if ((rx_buffer[0] == chF) && (index2 = 4)){
	lds R24,_rx_buffer
	cpi R24,70
	brne L376
	ldi R22,4
	ldi R24,4
	tst R24
	breq L376
	.dbline 1634
	.dbline 1635
; 		     index2 = 7;
	ldi R22,7
	.dbline 1636
; 			 ext_volume_level = rx_buffer[4]*100 + rx_buffer[5]*10 + rx_buffer[6];
	lds R2,_rx_buffer+5
	ldi R24,10
	mul R24,R2
	movw R2,R0
	lds R4,_rx_buffer+4
	ldi R24,100
	mul R24,R4
	mov R4,R0
	add R4,R2
	lds R2,_rx_buffer+6
	add R4,R2
	sts _ext_volume_level,R4
	.dbline 1637
; 			 }
L376:
	.dbline 1639
; 		// check if E command reception
;   	    if ((rx_buffer[7] == chE) && (index2 == 7)){
	lds R24,_rx_buffer+7
	cpi R24,69
	brne L381
	cpi R22,7
	brne L381
	.dbline 1639
	.dbline 1640
; 		  	 index2++;
	inc R22
	.dbline 1641
; 			 }
L381:
	.dbline 1643
;     
; 	    if ((rx_buffer[7] == chE) && (index2 == 8)){
	lds R24,_rx_buffer+7
	cpi R24,69
	brne L384
	cpi R22,8
	brne L384
	.dbline 1643
	.dbline 1644
; 		  	 index2++;
	inc R22
	.dbline 1645
; 			 input_type = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _input_type,R2
	.dbline 1646
; 			 if (input_type != pinput_type){
	lds R2,_pinput_type
	lds R3,_input_type
	cp R3,R2
	breq L388
	.dbline 1646
	.dbline 1647
; 			 	SAVE_DATA(SOURCE_ADDRESS, input_type);
	mov R18,R3
	ldi R16,223
	xcall _SAVE_DATA
	.dbline 1648
; 				WDR();
	wdr
	.dbline 1649
; 				pinput_type = input_type;
	lds R2,_input_type
	sts _pinput_type,R2
	.dbline 1650
; 				dolby_reset = YES;
	ldi R24,1
	sts _dolby_reset,R24
	.dbline 1651
; 				}
L388:
	.dbline 1652
; 			 }
L384:
	.dbline 1653
;   	    if ((rx_buffer[9] == chE) && (index2 == 9)){
	lds R24,_rx_buffer+9
	cpi R24,69
	brne L390
	cpi R22,9
	brne L390
	.dbline 1653
	.dbline 1654
; 			 index2++;
	inc R22
	.dbline 1655
; 			 if (input != rx_buffer[9])
	lds R3,_input
	cp R3,R24
	breq L393
	.dbline 1656
; 			 	dolby_reset = YES;
	ldi R24,1
	sts _dolby_reset,R24
L393:
	.dbline 1657
; 			 input = rx_buffer[9];
	lds R2,_rx_buffer+9
	sts _input,R2
	.dbline 1658
; 			 }
L390:
	.dbline 1660
;         
; 		if ((rx_buffer[0] == chF) && (index2 == 10)){
	lds R24,_rx_buffer
	cpi R24,70
	brne L397
	cpi R22,10
	brne L397
	.dbline 1660
	.dbline 1661
; 			 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 1662
; 			 index2 = 0;
	clr R22
	.dbline 1664
; 			 
; 			 SPI_disable();	   // if volume change disable metadata reads
	xcall _SPI_disable
	xjmp L400
L399:
	.dbline 1666
	.dbline 1667
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1668
	inc R20
	.dbline 1669
L400:
	.dbline 1666
; 			 
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L399
	.dbline 1670
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 }
L397:
	.dbline 1671
; 		}
L340:
	.dbline 1675
; 			
; 	/***********************************************************/
; 	    // check if P command reception
;   	    if ((rx_buffer[0] == chP) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,80
	brne L402
	tst R22
	brne L402
	.dbline 1675
	.dbline 1676
; 		  	index2++;
	inc R22
	.dbline 1677
; 			 }
L402:
	.dbline 1678
;         if ((rx_buffer[0] == chP) && (index2 == 1)){
	lds R24,_rx_buffer
	cpi R24,80
	brne L404
	cpi R22,1
	brne L404
	.dbline 1678
	.dbline 1679
; 		  	 index2++;
	inc R22
	.dbline 1680
; 			 PLEenable = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _PLEenable,R2
	.dbline 1681
; 			 }
L404:
	.dbline 1682
;   	    if ((rx_buffer[0] == chP) && (index2 == 2)){
	lds R24,_rx_buffer
	cpi R24,80
	brne L407
	cpi R22,2
	brne L407
	.dbline 1682
	.dbline 1683
; 			 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 1684
; 			 index2 = 0;
	clr R22
	xjmp L410
L409:
	.dbline 1686
	.dbline 1687
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1688
	inc R20
	.dbline 1689
L410:
	.dbline 1686
; 			 
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L409
	.dbline 1690
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 }
L407:
	.dbline 1694
; 	
; 	/***********************************************************/
; 	    // check if K command reception
;   	    if ((rx_buffer[0] == chK) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,75
	brne L412
	tst R22
	brne L412
	.dbline 1694
	.dbline 1695
; 		  	 index2++;
	inc R22
	.dbline 1696
; 			 }
L412:
	.dbline 1697
;         if ((rx_buffer[0] == chK) && (index2 == 1)){
	lds R24,_rx_buffer
	cpi R24,75
	brne L414
	cpi R22,1
	brne L414
	.dbline 1697
	.dbline 1698
; 		  	 index2++;
	inc R22
	.dbline 1699
; 			 DialNormEnabled = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _DialNormEnabled,R2
	.dbline 1700
; 			 }
L414:
	.dbline 1701
; 	    if ((rx_buffer[0] == chK) && (index2 == 2)){
	lds R24,_rx_buffer
	cpi R24,75
	brne L417
	cpi R22,2
	brne L417
	.dbline 1701
	.dbline 1702
; 		  	 index2++;
	inc R22
	.dbline 1703
; 			 MixLevelEnabled = rx_buffer[2];
	lds R2,_rx_buffer+2
	sts _MixLevelEnabled,R2
	.dbline 1704
; 			 }
L417:
	.dbline 1705
; 	    if ((rx_buffer[0] == chK) && (index2 == 3)){
	lds R24,_rx_buffer
	cpi R24,75
	brne L420
	cpi R22,3
	brne L420
	.dbline 1705
	.dbline 1706
; 		  	 index2++;
	inc R22
	.dbline 1707
; 			 DataRateEnabled = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _DataRateEnabled,R2
	.dbline 1708
; 			 }
L420:
	.dbline 1709
; 		if ((rx_buffer[0] == chK) && (index2 == 4)){
	lds R24,_rx_buffer
	cpi R24,75
	brne L423
	cpi R22,4
	brne L423
	.dbline 1709
	.dbline 1710
; 		  	 index2++;
	inc R22
	.dbline 1711
; 			 FrameRateEnabled = rx_buffer[4];
	lds R2,_rx_buffer+4
	sts _FrameRateEnabled,R2
	.dbline 1712
; 			 }
L423:
	.dbline 1713
;   	    if ((rx_buffer[0] == chK) && (index2 == 5)){
	lds R24,_rx_buffer
	cpi R24,75
	brne L426
	cpi R22,5
	brne L426
	.dbline 1713
	.dbline 1714
; 			 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 1715
; 			 index2 = 0;
	clr R22
	xjmp L429
L428:
	.dbline 1717
	.dbline 1718
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1719
	inc R20
	.dbline 1720
L429:
	.dbline 1717
; 			 
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L428
	.dbline 1721
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 }
L426:
	.dbline 1725
; 			 		 
; 	/************************************************************/
; 	 	// check if H command reception
;   		if ((rx_buffer[0] == chH) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,72
	brne L431
	tst R22
	brne L431
	.dbline 1725
	.dbline 1726
; 		  	 index2++;
	inc R22
	.dbline 1727
; 			 }
L431:
	.dbline 1728
;         if ((rx_buffer[0] == chH) && (index2 == 1)){
	lds R24,_rx_buffer
	cpi R24,72
	breq X16
	xjmp L433
X16:
	cpi R22,1
	breq X17
	xjmp L433
X17:
	.dbline 1728
	.dbline 1729
; 			 if (rx_buffer[1] == PRESETA){
	lds R2,_rx_buffer+1
	tst R2
	brne L435
	.dbline 1729
	.dbline 1730
; 			 	preset_index = rx_buffer[1];
	sts _preset_index,R2
	.dbline 1731
; 				preset_gain_receive = YES;
	ldi R24,1
	sts _preset_gain_receive,R24
	.dbline 1732
; 				if (preset_index != current_preset)
	lds R2,_current_preset
	lds R3,_preset_index
	cp R3,R2
	breq L439
	.dbline 1733
; 				   save_data = YES;
	sts _save_data,R24
L439:
	.dbline 1736
; 				//else
; 				//   save_data = NO;
; 				save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1737
; 				current_preset = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _current_preset,R2
	.dbline 1738
; 				mix_channelsA_Rdata = rx_buffer[2];
	lds R2,_rx_buffer+2
	sts _mix_channelsA_Rdata,R2
	.dbline 1739
; 				mix_gainA_R[0] = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _mix_gainA_R,R2
	.dbline 1740
; 				mix_gainA_R[1] = rx_buffer[4];
	lds R2,_rx_buffer+4
	sts _mix_gainA_R+1,R2
	.dbline 1741
; 				mix_gainA_R[2] = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _mix_gainA_R+2,R2
	.dbline 1742
; 				mix_gainA_R[3] = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _mix_gainA_R+3,R2
	.dbline 1743
; 				mix_gainA_R[4] = rx_buffer[7];
	lds R2,_rx_buffer+7
	sts _mix_gainA_R+4,R2
	.dbline 1744
; 				mix_gainA_R[5] = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _mix_gainA_R+5,R2
	.dbline 1745
; 				mix_gainA_R[6] = rx_buffer[9];
	lds R2,_rx_buffer+9
	sts _mix_gainA_R+6,R2
	.dbline 1746
; 				mix_gainA_R[7] = rx_buffer[10];
	lds R2,_rx_buffer+10
	sts _mix_gainA_R+7,R2
	.dbline 1747
; 				}
	xjmp L436
L435:
	.dbline 1748
; 			 else if (rx_buffer[1] == PRESETB){
	lds R24,_rx_buffer+1
	cpi R24,1
	brne L458
	.dbline 1748
	.dbline 1749
; 			 	preset_index = rx_buffer[1];
	mov R2,R24
	sts _preset_index,R2
	.dbline 1750
; 				preset_gain_receive = YES;
	ldi R24,1
	sts _preset_gain_receive,R24
	.dbline 1751
; 				if (preset_index != current_preset)
	lds R2,_current_preset
	lds R3,_preset_index
	cp R3,R2
	breq L462
	.dbline 1752
; 				   save_data = YES;
	sts _save_data,R24
L462:
	.dbline 1755
; 				//else
; 				//   save_data = NO;
; 				save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1756
; 				current_preset = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _current_preset,R2
	.dbline 1757
; 				mix_channelsB_Rdata = rx_buffer[2];
	lds R2,_rx_buffer+2
	sts _mix_channelsB_Rdata,R2
	.dbline 1758
; 				mix_gainB_R[0] = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _mix_gainB_R,R2
	.dbline 1759
; 				mix_gainB_R[1] = rx_buffer[4];
	lds R2,_rx_buffer+4
	sts _mix_gainB_R+1,R2
	.dbline 1760
; 				mix_gainB_R[2] = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _mix_gainB_R+2,R2
	.dbline 1761
; 				mix_gainB_R[3] = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _mix_gainB_R+3,R2
	.dbline 1762
; 				mix_gainB_R[4] = rx_buffer[7];
	lds R2,_rx_buffer+7
	sts _mix_gainB_R+4,R2
	.dbline 1763
; 				mix_gainB_R[5] = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _mix_gainB_R+5,R2
	.dbline 1764
; 				mix_gainB_R[6] = rx_buffer[9];
	lds R2,_rx_buffer+9
	sts _mix_gainB_R+6,R2
	.dbline 1765
; 				mix_gainB_R[7] = rx_buffer[10];
	lds R2,_rx_buffer+10
	sts _mix_gainB_R+7,R2
	.dbline 1766
; 				}
	xjmp L459
L458:
	.dbline 1767
; 			 else if (rx_buffer[1] == PRESETC){
	lds R24,_rx_buffer+1
	cpi R24,2
	brne L481
	.dbline 1767
	.dbline 1768
; 			 	preset_index = rx_buffer[1];
	mov R2,R24
	sts _preset_index,R2
	.dbline 1769
; 				preset_gain_receive = YES;
	ldi R24,1
	sts _preset_gain_receive,R24
	.dbline 1770
; 				if (preset_index != current_preset)
	lds R2,_current_preset
	lds R3,_preset_index
	cp R3,R2
	breq L485
	.dbline 1771
; 				   save_data = YES;
	sts _save_data,R24
L485:
	.dbline 1774
; 				//else
; 				//   save_data = NO;
; 				save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1775
; 				current_preset = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _current_preset,R2
	.dbline 1776
; 				mix_channelsC_Rdata = rx_buffer[2];
	lds R2,_rx_buffer+2
	sts _mix_channelsC_Rdata,R2
	.dbline 1777
; 				mix_gainC_R[0] = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _mix_gainC_R,R2
	.dbline 1778
; 				mix_gainC_R[1] = rx_buffer[4];
	lds R2,_rx_buffer+4
	sts _mix_gainC_R+1,R2
	.dbline 1779
; 				mix_gainC_R[2] = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _mix_gainC_R+2,R2
	.dbline 1780
; 				mix_gainC_R[3] = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _mix_gainC_R+3,R2
	.dbline 1781
; 				mix_gainC_R[4] = rx_buffer[7];
	lds R2,_rx_buffer+7
	sts _mix_gainC_R+4,R2
	.dbline 1782
; 				mix_gainC_R[5] = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _mix_gainC_R+5,R2
	.dbline 1783
; 				mix_gainC_R[6] = rx_buffer[9];
	lds R2,_rx_buffer+9
	sts _mix_gainC_R+6,R2
	.dbline 1784
; 				mix_gainC_R[7] = rx_buffer[10];
	lds R2,_rx_buffer+10
	sts _mix_gainC_R+7,R2
	.dbline 1785
; 				}
	xjmp L482
L481:
	.dbline 1786
; 			 else if (rx_buffer[1] == PRESETD){
	lds R24,_rx_buffer+1
	cpi R24,3
	brne L504
	.dbline 1786
	.dbline 1787
; 			 	preset_index = rx_buffer[1];
	mov R2,R24
	sts _preset_index,R2
	.dbline 1788
; 				preset_gain_receive = YES;
	ldi R24,1
	sts _preset_gain_receive,R24
	.dbline 1789
; 				if (preset_index != current_preset)
	lds R2,_current_preset
	lds R3,_preset_index
	cp R3,R2
	breq L508
	.dbline 1790
; 				   save_data = YES;
	sts _save_data,R24
L508:
	.dbline 1793
; 				//else
; 				//   save_data = NO;
; 				save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1794
; 				current_preset = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _current_preset,R2
	.dbline 1795
; 				mix_channelsD_Rdata = rx_buffer[2];
	lds R2,_rx_buffer+2
	sts _mix_channelsD_Rdata,R2
	.dbline 1796
; 				mix_gainD_R[0] = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _mix_gainD_R,R2
	.dbline 1797
; 				mix_gainD_R[1] = rx_buffer[4];
	lds R2,_rx_buffer+4
	sts _mix_gainD_R+1,R2
	.dbline 1798
; 				mix_gainD_R[2] = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _mix_gainD_R+2,R2
	.dbline 1799
; 				mix_gainD_R[3] = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _mix_gainD_R+3,R2
	.dbline 1800
; 				mix_gainD_R[4] = rx_buffer[7];
	lds R2,_rx_buffer+7
	sts _mix_gainD_R+4,R2
	.dbline 1801
; 				mix_gainD_R[5] = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _mix_gainD_R+5,R2
	.dbline 1802
; 				mix_gainD_R[6] = rx_buffer[9];
	lds R2,_rx_buffer+9
	sts _mix_gainD_R+6,R2
	.dbline 1803
; 				mix_gainD_R[7] = rx_buffer[10];
	lds R2,_rx_buffer+10
	sts _mix_gainD_R+7,R2
	.dbline 1804
; 				}
L504:
L482:
L459:
L436:
	.dbline 1806
; 			 
; 			 SPI_disable();	   // if volume change disable metadata reads
	xcall _SPI_disable
	.dbline 1808
; 			 
; 			 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 1809
; 			 index2 = 0;
	clr R22
	xjmp L528
L527:
	.dbline 1810
	.dbline 1811
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1812
	inc R20
	.dbline 1813
L528:
	.dbline 1810
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L527
	.dbline 1814
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 }
L433:
	.dbline 1819
; 		
; 	
; 	/************************************************************/
; 	 	// check if J command reception
;   		if ((rx_buffer[0] == chJ) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,74
	brne L530
	tst R22
	brne L530
	.dbline 1819
	.dbline 1820
; 		  	 index2++;
	inc R22
	.dbline 1821
; 			 }
L530:
	.dbline 1822
;         if ((rx_buffer[0] == chJ) && (index2 == 1)){
	lds R24,_rx_buffer
	cpi R24,74
	breq X18
	xjmp L532
X18:
	cpi R22,1
	breq X19
	xjmp L532
X19:
	.dbline 1822
	.dbline 1823
; 			 if (rx_buffer[1] == PRESETA){
	lds R2,_rx_buffer+1
	tst R2
	brne L534
	.dbline 1823
	.dbline 1824
; 			 	preset_index = rx_buffer[1];
	sts _preset_index,R2
	.dbline 1825
; 				preset_gain_receive = YES;
	ldi R24,1
	sts _preset_gain_receive,R24
	.dbline 1826
; 				if (preset_index != current_preset)
	lds R2,_current_preset
	lds R3,_preset_index
	cp R3,R2
	breq L538
	.dbline 1827
; 				   save_data = YES;
	sts _save_data,R24
L538:
	.dbline 1830
; 				//else
; 				//   save_data = NO;
; 				save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1831
; 				current_preset = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _current_preset,R2
	.dbline 1832
; 				mix_channelsA_Ldata = rx_buffer[2];
	lds R2,_rx_buffer+2
	sts _mix_channelsA_Ldata,R2
	.dbline 1833
; 				mix_gainA[0] = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _mix_gainA,R2
	.dbline 1834
; 				mix_gainA[1] = rx_buffer[4];
	lds R2,_rx_buffer+4
	sts _mix_gainA+1,R2
	.dbline 1835
; 				mix_gainA[2] = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _mix_gainA+2,R2
	.dbline 1836
; 				mix_gainA[3] = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _mix_gainA+3,R2
	.dbline 1837
; 				mix_gainA[4] = rx_buffer[7];
	lds R2,_rx_buffer+7
	sts _mix_gainA+4,R2
	.dbline 1838
; 				mix_gainA[5] = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _mix_gainA+5,R2
	.dbline 1839
; 				mix_gainA[6] = rx_buffer[9];
	lds R2,_rx_buffer+9
	sts _mix_gainA+6,R2
	.dbline 1840
; 				mix_gainA[7] = rx_buffer[10];
	lds R2,_rx_buffer+10
	sts _mix_gainA+7,R2
	.dbline 1841
; 				}
	xjmp L535
L534:
	.dbline 1842
; 			 else if (rx_buffer[1] == PRESETB){
	lds R24,_rx_buffer+1
	cpi R24,1
	brne L557
	.dbline 1842
	.dbline 1843
; 			 	preset_index = rx_buffer[1];
	mov R2,R24
	sts _preset_index,R2
	.dbline 1844
; 				preset_gain_receive = YES;
	ldi R24,1
	sts _preset_gain_receive,R24
	.dbline 1845
; 				if (preset_index != current_preset)
	lds R2,_current_preset
	lds R3,_preset_index
	cp R3,R2
	breq L561
	.dbline 1846
; 				   save_data = YES;
	sts _save_data,R24
L561:
	.dbline 1849
; 				//else
; 				//   save_data = NO;
; 				save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1850
; 				current_preset = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _current_preset,R2
	.dbline 1851
; 				mix_channelsB_Ldata = rx_buffer[2];
	lds R2,_rx_buffer+2
	sts _mix_channelsB_Ldata,R2
	.dbline 1852
; 				mix_gainB[0] = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _mix_gainB,R2
	.dbline 1853
; 				mix_gainB[1] = rx_buffer[4];
	lds R2,_rx_buffer+4
	sts _mix_gainB+1,R2
	.dbline 1854
; 				mix_gainB[2] = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _mix_gainB+2,R2
	.dbline 1855
; 				mix_gainB[3] = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _mix_gainB+3,R2
	.dbline 1856
; 				mix_gainB[4] = rx_buffer[7];
	lds R2,_rx_buffer+7
	sts _mix_gainB+4,R2
	.dbline 1857
; 				mix_gainB[5] = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _mix_gainB+5,R2
	.dbline 1858
; 				mix_gainB[6] = rx_buffer[9];
	lds R2,_rx_buffer+9
	sts _mix_gainB+6,R2
	.dbline 1859
; 				mix_gainB[7] = rx_buffer[10];
	lds R2,_rx_buffer+10
	sts _mix_gainB+7,R2
	.dbline 1860
; 				}
	xjmp L558
L557:
	.dbline 1861
; 			 else if (rx_buffer[1] == PRESETC){
	lds R24,_rx_buffer+1
	cpi R24,2
	brne L580
	.dbline 1861
	.dbline 1862
; 			 	preset_index = rx_buffer[1];
	mov R2,R24
	sts _preset_index,R2
	.dbline 1863
; 				if (preset_index != current_preset)
	lds R2,_current_preset
	cp R24,R2
	breq L584
	.dbline 1864
; 				   save_data = YES;
	ldi R24,1
	sts _save_data,R24
L584:
	.dbline 1867
; 				//else
; 				//   save_data = NO;
; 				save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1868
; 				current_preset = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _current_preset,R2
	.dbline 1869
; 				mix_channelsC_Ldata = rx_buffer[2];
	lds R2,_rx_buffer+2
	sts _mix_channelsC_Ldata,R2
	.dbline 1870
; 				mix_gainC[0] = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _mix_gainC,R2
	.dbline 1871
; 				mix_gainC[1] = rx_buffer[4];
	lds R2,_rx_buffer+4
	sts _mix_gainC+1,R2
	.dbline 1872
; 				mix_gainC[2] = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _mix_gainC+2,R2
	.dbline 1873
; 				mix_gainC[3] = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _mix_gainC+3,R2
	.dbline 1874
; 				mix_gainC[4] = rx_buffer[7];
	lds R2,_rx_buffer+7
	sts _mix_gainC+4,R2
	.dbline 1875
; 				mix_gainC[5] = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _mix_gainC+5,R2
	.dbline 1876
; 				mix_gainC[6] = rx_buffer[9];
	lds R2,_rx_buffer+9
	sts _mix_gainC+6,R2
	.dbline 1877
; 				mix_gainC[7] = rx_buffer[10];
	lds R2,_rx_buffer+10
	sts _mix_gainC+7,R2
	.dbline 1878
; 				}
	xjmp L581
L580:
	.dbline 1879
; 			 else if (rx_buffer[1] == PRESETD){
	lds R24,_rx_buffer+1
	cpi R24,3
	brne L603
	.dbline 1879
	.dbline 1880
; 			 	preset_index = rx_buffer[1];
	mov R2,R24
	sts _preset_index,R2
	.dbline 1881
; 				if (preset_index != current_preset)
	lds R2,_current_preset
	cp R24,R2
	breq L607
	.dbline 1882
; 				   save_data = YES;
	ldi R24,1
	sts _save_data,R24
L607:
	.dbline 1885
; 				//else
; 				//   save_data = NO;
; 				save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1886
; 				current_preset = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _current_preset,R2
	.dbline 1887
; 				mix_channelsD_Ldata = rx_buffer[2];
	lds R2,_rx_buffer+2
	sts _mix_channelsD_Ldata,R2
	.dbline 1888
; 				mix_gainD[0] = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _mix_gainD,R2
	.dbline 1889
; 				mix_gainD[1] = rx_buffer[4];
	lds R2,_rx_buffer+4
	sts _mix_gainD+1,R2
	.dbline 1890
; 				mix_gainD[2] = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _mix_gainD+2,R2
	.dbline 1891
; 				mix_gainD[3] = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _mix_gainD+3,R2
	.dbline 1892
; 				mix_gainD[4] = rx_buffer[7];
	lds R2,_rx_buffer+7
	sts _mix_gainD+4,R2
	.dbline 1893
; 				mix_gainD[5] = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _mix_gainD+5,R2
	.dbline 1894
; 				mix_gainD[6] = rx_buffer[9];
	lds R2,_rx_buffer+9
	sts _mix_gainD+6,R2
	.dbline 1895
; 				mix_gainD[7] = rx_buffer[10];
	lds R2,_rx_buffer+10
	sts _mix_gainD+7,R2
	.dbline 1896
; 				}
L603:
L581:
L558:
L535:
	.dbline 1898
; 			 
; 			 SPI_disable();	   // if volume change disable metadata reads
	xcall _SPI_disable
	.dbline 1900
; 			 
; 			 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 1901
; 			 index2 = 0;
	clr R22
	xjmp L627
L626:
	.dbline 1902
	.dbline 1903
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1904
	inc R20
	.dbline 1905
L627:
	.dbline 1902
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L626
	.dbline 1906
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 }
L532:
	.dbline 1910
; 		
; 	/**********************************************************/
; 	    // check for L M O S command reception
;         if ((rx_buffer[0] == chL) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,76
	brne L629
	tst R22
	brne L629
	.dbline 1910
	.dbline 1911
; 		  	 index2++;
	inc R22
	.dbline 1912
; 			 setup_mode = YES;
	ldi R24,1
	sts _setup_mode,R24
	.dbline 1913
; 			 }
L629:
	.dbline 1914
;         if ((rx_buffer[0] == chL) && (index2 == 1)){
	lds R24,_rx_buffer
	cpi R24,76
	brne L631
	cpi R22,1
	brne L631
	.dbline 1914
	.dbline 1915
; 			 index2 = 4;
	ldi R22,4
	.dbline 1916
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
	.dbline 1917
; 			 }	
L631:
	.dbline 1918
; 		if ((rx_buffer[4] == chM) && (index2 == 4)){
	lds R24,_rx_buffer+4
	cpi R24,77
	brne L636
	cpi R22,4
	brne L636
	.dbline 1918
	.dbline 1919
; 		  	 index2++;
	inc R22
	.dbline 1920
; 			 }
L636:
	.dbline 1921
;         if ((rx_buffer[4] == chM) && (index2 == 5)){
	lds R24,_rx_buffer+4
	cpi R24,77
	brne L639
	cpi R22,5
	brne L639
	.dbline 1921
	.dbline 1922
; 			 index2++;
	inc R22
	.dbline 1923
; 			 setup_temp_mode = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _setup_temp_mode,R2
	.dbline 1927
; 			 //if (setup_temp_mode == MODE4)
; 			 //	mode = setup_temp_mode;	  //make an immediate transition
; 				
; 			 }	
L639:
	.dbline 1928
;         if ((rx_buffer[6] == chO) && (index2 == 6)){
	lds R24,_rx_buffer+6
	cpi R24,79
	brne L643
	cpi R22,6
	brne L643
	.dbline 1928
	.dbline 1929
; 		  	 index2++;
	inc R22
	.dbline 1930
; 			 }
L643:
	.dbline 1931
;         if ((rx_buffer[6] == chO) && (index2 == 7)){
	lds R24,_rx_buffer+6
	cpi R24,79
	brne L646
	cpi R22,7
	brne L646
	.dbline 1931
	.dbline 1932
; 			 index2++;
	inc R22
	.dbline 1933
; 			 output = rx_buffer[7];
	lds R2,_rx_buffer+7
	sts _output,R2
	.dbline 1934
; 			 }	
L646:
	.dbline 1935
;         if ((rx_buffer[8] == chI) && (index2 == 8)){
	lds R24,_rx_buffer+8
	cpi R24,73
	brne L650
	cpi R22,8
	brne L650
	.dbline 1935
	.dbline 1936
; 		  	 index2++;
	inc R22
	.dbline 1937
; 			 }
L650:
	.dbline 1938
;         if ((rx_buffer[8] == chI) && (index2 == 9)){
	lds R24,_rx_buffer+8
	cpi R24,73
	brne L653
	cpi R22,9
	brne L653
	.dbline 1938
	.dbline 1939
; 			 index2++;
	inc R22
	.dbline 1940
; 			 reference = rx_buffer[9] - 0x30;
	lds R24,_rx_buffer+9
	subi R24,48
	sts _reference,R24
	.dbline 1941
; 			 }	
L653:
	.dbline 1942
; 		if ((rx_buffer[10] == chS) && (index2 == 10)){
	lds R24,_rx_buffer+10
	cpi R24,83
	brne L657
	cpi R22,10
	brne L657
	.dbline 1942
	.dbline 1943
; 		  	 index2++;
	inc R22
	.dbline 1944
; 			 }
L657:
	.dbline 1945
;         if ((rx_buffer[10] == chS) && (index2 == 11)){
	lds R24,_rx_buffer+10
	cpi R24,83
	brne L660
	cpi R22,11
	brne L660
	.dbline 1945
	.dbline 1946
; 			 index2++;
	inc R22
	.dbline 1947
; 			 speaker = rx_buffer[11];
	lds R2,_rx_buffer+11
	sts _speaker,R2
	.dbline 1948
; 			 }	
L660:
	.dbline 1949
;         if ((rx_buffer[12] == chN) && (index2 == 12)){
	lds R24,_rx_buffer+12
	cpi R24,78
	brne L664
	cpi R22,12
	brne L664
	.dbline 1949
	.dbline 1950
; 		  	 index2++;
	inc R22
	.dbline 1951
; 			 }
L664:
	.dbline 1952
;         if ((rx_buffer[12] == chN) && (index2 == 13)){
	lds R24,_rx_buffer+12
	cpi R24,78
	brne L667
	cpi R22,13
	brne L667
	.dbline 1952
	.dbline 1953
; 			 index2++;
	inc R22
	.dbline 1954
; 			 monitor_output = rx_buffer[13];
	lds R2,_rx_buffer+13
	sts _monitor_output,R2
	.dbline 1955
; 			 }
L667:
	.dbline 1957
; 
; 		if ((rx_buffer[0] == chM) && (index2 == 14)){
	lds R24,_rx_buffer
	cpi R24,77
	brne L671
	cpi R22,14
	brne L671
	.dbline 1957
	.dbline 1958
; 		  	 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 1959
; 			 index2 = 0;
	clr R22
	xjmp L674
L673:
	.dbline 1960
	.dbline 1961
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1962
	inc R20
	.dbline 1963
L674:
	.dbline 1960
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L673
	.dbline 1964
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 }
L671:
	.dbline 1968
; 	
; 	/**********************************************************/
; 	    // check for I command reception
;         if ((rx_buffer[0] == chI) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,73
	brne L676
	tst R22
	brne L676
	.dbline 1968
	.dbline 1969
; 		  	 index2++;
	inc R22
	.dbline 1970
; 			 }
L676:
	.dbline 1971
;         if ((rx_buffer[0] == chI) && (index2 == 1)){
	lds R24,_rx_buffer
	cpi R24,73
	brne L678
	cpi R22,1
	brne L678
	.dbline 1971
	.dbline 1972
; 			 index2++;
	inc R22
	.dbline 1973
; 			 reference = rx_buffer[1] - 0x30;
	lds R24,_rx_buffer+1
	subi R24,48
	sts _reference,R24
	.dbline 1974
; 			 }	
L678:
	.dbline 1975
;         if ((rx_buffer[0] == chI) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,73
	brne L681
	tst R22
	brne L681
	.dbline 1975
	.dbline 1976
; 		  	 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 1977
; 			 index2 = 0;
	clr R22
	xjmp L684
L683:
	.dbline 1978
	.dbline 1979
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1980
	inc R20
	.dbline 1981
L684:
	.dbline 1978
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L683
	.dbline 1982
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 }
	xjmp L181
L681:
	.dbline 1983
; 	    else{
	.dbline 1984
; 		 uart_received_POUND0 = NO;
	clr R2
	sts _uart_received_POUND0,R2
	.dbline 1985
; 		 uart_received_DOLLAR0 = NO;
	sts _uart_received_DOLLAR0,R2
	.dbline 1986
; 		 uart_sort_data0 = NO;
	sts _uart_sort_data0,R2
	.dbline 1987
; 		 }
	.dbline 1988
; 	   }
	xjmp L181
L180:
	.dbline 1989
; 	 else if (uart_received_POUND0 != YES){
	lds R24,_uart_received_POUND0
	cpi R24,1
	breq L686
	.dbline 1989
	.dbline 1990
; 	   uart_received_POUND0 = NO;
	clr R2
	sts _uart_received_POUND0,R2
	.dbline 1991
; 	   uart_received_DOLLAR0 = NO;
	sts _uart_received_DOLLAR0,R2
	.dbline 1992
; 	   uart_sort_data0 = NO;
	sts _uart_sort_data0,R2
	.dbline 1993
; 	   }
L686:
L181:
	.dbline 1994
L165:
	.dbline -2
L163:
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
	.dbline 1998
;   }
; }
; /*****************************************************************/
; unsigned char DOLBY_error(unsigned char data)
; {
	.dbline 2001
;  unsigned char i;
;  
;  if ((data & 0x80) == 0)
	sbrc R16,7
	rjmp L689
	.dbline 2002
;  	i = 0; 	 	   // Module Error
	clr R20
	xjmp L690
L689:
	.dbline 2004
;  else
;  	i = 1;		   // Normal Operation
	ldi R20,1
L690:
	.dbline 2006
; 
;  return i;
	mov R16,R20
	.dbline -2
L688:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r i 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e DOLBY_RESET _DOLBY_RESET fV
	.even
_DOLBY_RESET::
	.dbline -1
	.dbline 2010
	.dbline 2011
	lds R2,_dolby_reset
	tst R2
	breq L692
	.dbline 2011
	.dbline 2012
	clr R2
	sts _dolby_reset,R2
	.dbline 2013
	cbi 0x3,2
	.dbline 2014
	ldi R16,5
	ldi R17,0
	xcall _wait_us
	.dbline 2015
	sbi 0x3,2
	.dbline 2016
L692:
	.dbline -2
L691:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e init_SHARC _init_SHARC fV
	.even
_init_SHARC::
	.dbline -1
	.dbline 2020
; }  
; /******************************************************************/
; void DOLBY_RESET(void)
; {
;  if (dolby_reset){
;  	dolby_reset = NO;
; 	PORTE &= ~0x04;		 		 // reset the DOLBY card (RST)
;  	wait_us(5);
; 	PORTE |= 0x04;		 		 // take the DOLBY card out of reset (RST)
; 	}
; }
; /******************************************************************/
; void init_SHARC(void)
; {
	.dbline 2021
;  PORTE |= 0x40;		 // take the SHARC out of reset
	sbi 0x3,6
	.dbline -2
L694:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e RESET_SHARC _RESET_SHARC fV
	.even
_RESET_SHARC::
	.dbline -1
	.dbline 2026
; }
; 
; /*****************************************************************/
; void RESET_SHARC(void)
; {
	.dbline 2027
;  PORTE &= ~0x40;	  // reset the SHARC
	cbi 0x3,6
	.dbline 2028
;  wait_ms(10);
	ldi R16,10
	ldi R17,0
	xcall _wait_ms
	.dbline 2029
;  PORTE |= 0x40;		  // take the SHARC out of reset
	sbi 0x3,6
	.dbline -2
L695:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e init_CS8416 _init_CS8416 fV
	.even
_init_CS8416::
	.dbline -1
	.dbline 2034
; }
; /*****************************************************************/
; // call this routine to initialise the audio receiver
; void init_CS8416(void)
; {
	.dbline 2035
;  PORTG |= 0x04;		  // take CS8416 out of reset
	lds R24,101
	ori R24,4
	sts 101,R24
	.dbline 2037
;  
;  CS8416_write_ALL(0x00,0x00); // send to address 0
	clr R18
	clr R16
	xcall _CS8416_write_ALL
	.dbline 2038
;  CS8416_write_ALL(0x01,0x14); // send to address 1
	ldi R18,20
	ldi R16,1
	xcall _CS8416_write_ALL
	.dbline 2039
;  CS8416_write_ALL(0x04,0x80); // send to address 4
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write_ALL
	.dbline 2040
;  CS8416_write_ALL(0x05,0x85); // send to address 5
	ldi R18,133
	ldi R16,5
	xcall _CS8416_write_ALL
	.dbline 2041
;  CS8416_write_ALL(0x06,0x10); // send to address 6
	ldi R18,16
	ldi R16,6
	xcall _CS8416_write_ALL
	.dbline -2
L696:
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
	.dbline 2046
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write_ALL(unsigned char address, unsigned char data)
; {
	.dbline 2049
;  unsigned char header;
;  
;  PORTA &= ~0xF0;	 	  // CS low 
	in R24,0x1b
	andi R24,15
	out 0x1b,R24
	.dbline 2050
;  PORTD &= ~0x80;	 	  // CS low 
	cbi 0x12,7
	.dbline 2052
;  
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R24,32
	mov R10,R24
	.dbline 2053
;  CS8416_write_data(header);	
	mov R16,R24
	xcall _CS8416_write_data
	.dbline 2054
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 2055
;  CS8416_write_data(data);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2057
; 
;  PORTA |= 0xF0;		 	// CS high
	in R24,0x1b
	ori R24,240
	out 0x1b,R24
	.dbline 2058
;  PORTD |= 0x80;		 	// CS high
	sbi 0x12,7
	.dbline -2
L697:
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
	.dbline 2063
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write1(unsigned char address, unsigned char data)
; {
	.dbline 2066
;  unsigned char header;
;  
;  PORTA &= ~0x10;	 	  // CS low 
	cbi 0x1b,4
	.dbline 2067
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R24,32
	mov R10,R24
	.dbline 2068
;  CS8416_write_data(header);	
	mov R16,R24
	xcall _CS8416_write_data
	.dbline 2069
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 2070
;  CS8416_write_data(data);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2071
;  PORTA |= 0x10;		 	// CS high
	sbi 0x1b,4
	.dbline -2
L698:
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
	.dbline 2076
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write2(unsigned char address, unsigned char data)
; {
	.dbline 2079
;  unsigned char header;
;  
;  PORTA &= ~0x20;	 	  // CS low 
	cbi 0x1b,5
	.dbline 2080
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R24,32
	mov R10,R24
	.dbline 2081
;  CS8416_write_data(header);	
	mov R16,R24
	xcall _CS8416_write_data
	.dbline 2082
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 2083
;  CS8416_write_data(data);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2084
;  PORTA |= 0x20;		 	// CS high
	sbi 0x1b,5
	.dbline -2
L699:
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
	.dbline 2089
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write3(unsigned char address, unsigned char data)
; {
	.dbline 2092
;  unsigned char header;
;  
;  PORTA &= ~0x40;	 	  // CS low 
	cbi 0x1b,6
	.dbline 2093
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R24,32
	mov R10,R24
	.dbline 2094
;  CS8416_write_data(header);	
	mov R16,R24
	xcall _CS8416_write_data
	.dbline 2095
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 2096
;  CS8416_write_data(data);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2097
;  PORTA |= 0x40;		 	// CS high
	sbi 0x1b,6
	.dbline -2
L700:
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
	.dbline 2102
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write4(unsigned char address, unsigned char data)
; {
	.dbline 2105
;  unsigned char header;
;  
;  PORTA &= ~0x80;	 	  // CS low 
	cbi 0x1b,7
	.dbline 2106
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R24,32
	mov R10,R24
	.dbline 2107
;  CS8416_write_data(header);	
	mov R16,R24
	xcall _CS8416_write_data
	.dbline 2108
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 2109
;  CS8416_write_data(data);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2110
;  PORTA |= 0x80;		 	// CS high
	sbi 0x1b,7
	.dbline -2
L701:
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
	.dbline 2115
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write5(unsigned char address, unsigned char data)
; {
	.dbline 2118
;  unsigned char header;
;  
;  PORTD &= ~0x80;	 	  // CS low 
	cbi 0x12,7
	.dbline 2119
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R24,32
	mov R10,R24
	.dbline 2120
;  CS8416_write_data(header);	
	mov R16,R24
	xcall _CS8416_write_data
	.dbline 2121
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 2122
;  CS8416_write_data(data);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2123
;  PORTD |= 0x80;		 	// CS high
	sbi 0x12,7
	.dbline -2
L702:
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
	.dbline 2128
; }
; /*****************************************************************/
; // call this routine to write data  
; void CS8416_write_data(unsigned char data_out)
; {
	.dbline 2131
;  unsigned char i;
;  
;  PORTD &= ~0x02;		  // have clock low
	cbi 0x12,1
	.dbline 2132
;  for (i=0;i<BIT_COUNTER;i++)
	clr R20
	xjmp L707
L704:
	.dbline 2133
;  {
	.dbline 2134
;   if ((data_out & 0x80) == 0) 
	sbrc R16,7
	rjmp L708
	.dbline 2135
;   	 PORTD &= ~0x01;	  	   // send 0 for data
	cbi 0x12,0
	xjmp L709
L708:
	.dbline 2137
;   else
;   	 PORTD |= 0x01;	   		   // send 1 for data
	sbi 0x12,0
L709:
	.dbline 2139
	lsl R16
	.dbline 2141
	sbi 0x12,1
	.dbline 2142
	cbi 0x12,1
	.dbline 2143
L705:
	.dbline 2132
	inc R20
L707:
	.dbline 2132
	cpi R20,8
	brlo L704
	.dbline -2
L703:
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
	.dbline 2148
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
	.dbline 2152
;  unsigned char header;
;  unsigned char data;
;  
;  PORTA &= ~0x10;	 	  // CS low 
	cbi 0x1b,4
	.dbline 2153
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 2154
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2155
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 2156
;  PORTA |= 0x10;		 	// CS high
	sbi 0x1b,4
	.dbline 2158
;  
;  PORTA &= ~0x10;	 	  // CS low 
	cbi 0x1b,4
	.dbline 2159
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 2160
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2161
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R20,R16
	.dbline 2162
;  PORTA |= 0x10;		 	// CS high
	sbi 0x1b,4
	.dbline 2164
;  
;  return data;
	.dbline -2
L710:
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
	.dbline 2169
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read2(unsigned char address)
; {
	.dbline 2173
;  unsigned char header;
;  unsigned char data;
;  
;  PORTA &= ~0x20;	 	  // CS low 
	cbi 0x1b,5
	.dbline 2174
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 2175
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2176
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 2177
;  PORTA |= 0x20;		 	// CS high
	sbi 0x1b,5
	.dbline 2179
;  
;  PORTA &= ~0x20;	 	  // CS low 
	cbi 0x1b,5
	.dbline 2180
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 2181
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2182
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R20,R16
	.dbline 2183
;  PORTA |= 0x20;		 	// CS high
	sbi 0x1b,5
	.dbline 2185
;  
;  return data;
	.dbline -2
L711:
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
	.dbline 2190
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read3(unsigned char address)
; {
	.dbline 2194
;  unsigned char header;
;  unsigned char data;
;  
;  PORTA &= ~0x40;	 	  // CS low 
	cbi 0x1b,6
	.dbline 2195
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 2196
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2197
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 2198
;  PORTA |= 0x40;		 	// CS high
	sbi 0x1b,6
	.dbline 2200
;  
;  PORTA &= ~0x40;	 	  // CS low 
	cbi 0x1b,6
	.dbline 2201
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 2202
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2203
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R20,R16
	.dbline 2204
;  PORTA |= 0x40;		 	// CS high
	sbi 0x1b,6
	.dbline 2206
;  
;  return data;
	.dbline -2
L712:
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
	.dbline 2211
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read4(unsigned char address)
; {
	.dbline 2215
;  unsigned char header;
;  unsigned char data;
;  
;  PORTA &= ~0x80;	 	  // CS low 
	cbi 0x1b,7
	.dbline 2216
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 2217
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2218
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 2219
;  PORTA |= 0x80;		 	// CS high
	sbi 0x1b,7
	.dbline 2221
;  
;  PORTA &= ~0x80;	 	  // CS low 
	cbi 0x1b,7
	.dbline 2222
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 2223
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2224
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R20,R16
	.dbline 2225
;  PORTA |= 0x80;		 	// CS high
	sbi 0x1b,7
	.dbline 2227
;  
;  return data;
	.dbline -2
L713:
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
	.dbline 2232
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read5(unsigned char address)
; {
	.dbline 2236
;  unsigned char header;
;  unsigned char data;
;  
;  PORTD &= ~0x80;	 	  // CS low 
	cbi 0x12,7
	.dbline 2237
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 2238
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2239
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 2240
;  PORTD |= 0x80;		 	// CS high
	sbi 0x12,7
	.dbline 2242
;  
;  PORTD &= ~0x80;	 	  // CS low 
	cbi 0x12,7
	.dbline 2243
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 2244
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2245
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R20,R16
	.dbline 2246
;  PORTD |= 0x80;		 	// CS high
	sbi 0x12,7
	.dbline 2248
;  
;  return data;
	.dbline -2
L714:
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
	.dbline 2253
; }
; /*****************************************************************/
; // call this routine to write data  
; unsigned char CS8416_read_data(void)
; {
	.dbline 2256
;  unsigned char i,data_in;
; 
;  PORTD &= ~0x02;		  // have clock low
	cbi 0x12,1
	.dbline 2257
;  data_in = 0;			  // reset the data register
	clr R18
	.dbline 2259
;  
;  for (i=0;i<BIT_COUNTER;i++)
	clr R16
	xjmp L719
L716:
	.dbline 2260
;  {
	.dbline 2262
;  
;   data_in = data_in << 1;	 // left shift 1 place
	lsl R18
	.dbline 2264
; 
;   if ((PIND & 0x40) == 0) 
	sbic 0x10,6
	rjmp L720
	.dbline 2265
;   	 data_in &= ~0x01;	  // read 0 for data
	andi R18,254
	xjmp L721
L720:
	.dbline 2267
;   else
;   	 data_in |= 0x01;	  // read 1 for data
	ori R18,1
L721:
	.dbline 2269
	sbi 0x12,1
	.dbline 2270
	cbi 0x12,1
	.dbline 2271
L717:
	.dbline 2259
	inc R16
L719:
	.dbline 2259
	cpi R16,8
	brlo L716
	.dbline 2272
;   
;   PORTD |= 0x02;  // clock high
;   PORTD &= ~0x02; // clock low
;  }
;  return data_in;
	mov R16,R18
	.dbline -2
L715:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbsym r data_in 18 c
	.dbend
	.dbfunc e RESET_CS8416 _RESET_CS8416 fV
	.even
_RESET_CS8416::
	.dbline -1
	.dbline 2276
; }
; /*****************************************************************/
; void RESET_CS8416(void)
; {
	.dbline 2277
;  if ((Astatus == 0) && lock_status != LOCKED){ 
	lds R2,_Astatus
	tst R2
	brne L723
	lds R24,_lock_status
	cpi R24,1
	breq L723
	.dbline 2277
	.dbline 2279
;     //system is not locked and was previously not locked
;     lock_status = NO_LOCK;	  	  // system is not locked
	clr R2
	sts _lock_status,R2
	.dbline 2280
; 	if (lock_counter <= (3*LOCK_COUNTER))  //increment counter, the value that is important is that it is greater than LOCK_COUNTER
	ldi R24,75
	ldi R25,0
	lds R2,_lock_counter
	lds R3,_lock_counter+1
	cp R24,R2
	cpc R25,R3
	brsh X20
	xjmp L724
X20:
	.dbline 2281
; 	   lock_counter++;			  // increment counter
	movw R24,R2
	adiw R24,1
	sts _lock_counter+1,R25
	sts _lock_counter,R24
	.dbline 2282
; 	}
	xjmp L724
L723:
	.dbline 2284
;  
;  else if ((Astatus == 0) && lock_status == LOCKED){ 
	lds R2,_Astatus
	tst R2
	brne L727
	lds R24,_lock_status
	cpi R24,1
	brne L727
	.dbline 2284
	.dbline 2286
;     //system is not locked and was previously locked
;     lock_status = NO_LOCK;	  	  // system is not locked
	clr R2
	sts _lock_status,R2
	.dbline 2287
; 	}
	xjmp L728
L727:
	.dbline 2289
;  
;  else if ((Astatus != 0) && lock_status != LOCKED && lock_counter >= LOCK_COUNTER){ 
	lds R2,_Astatus
	tst R2
	brne X21
	xjmp L729
X21:
	lds R24,_lock_status
	cpi R24,1
	brne X22
	xjmp L729
X22:
	lds R24,_lock_counter
	lds R25,_lock_counter+1
	cpi R24,25
	ldi R30,0
	cpc R25,R30
	brlo L729
	.dbline 2289
	.dbline 2291
;  	//system is locked and was previously not locked
;     CS8416_write1(0x04,0x00); // stop operation of CS8416 RUN=0 
	clr R18
	ldi R16,4
	xcall _CS8416_write1
	.dbline 2292
;  	CS8416_write2(0x04,0x00); // stop operation of CS8416 RUN=0 
	clr R18
	ldi R16,4
	xcall _CS8416_write2
	.dbline 2293
;  	CS8416_write3(0x04,0x00); // stop operation of CS8416 RUN=0 
	clr R18
	ldi R16,4
	xcall _CS8416_write3
	.dbline 2294
;  	CS8416_write4(0x04,0x00); // stop operation of CS8416 RUN=0 
	clr R18
	ldi R16,4
	xcall _CS8416_write4
	.dbline 2296
;  	
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 2298
; 	
; 	CS8416_write1(0x04,0x80); // normal operation of CS8416 RUN=1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write1
	.dbline 2299
;  	CS8416_write2(0x04,0x80); // normal operation of CS8416 RUN=1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write2
	.dbline 2300
;  	CS8416_write3(0x04,0x80); // normal operation of CS8416 RUN=1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write3
	.dbline 2301
;  	CS8416_write4(0x04,0x80); // normal operation of CS8416 RUN=1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write4
	.dbline 2303
;  	
; 	PORTE &= ~0x04;		 		 // reset the DOLBY card (RST)
	cbi 0x3,2
	.dbline 2304
;  	wait_us(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_us
	.dbline 2305
; 	lock_status = LOCKED;	  	 //system is locked
	ldi R24,1
	sts _lock_status,R24
	.dbline 2306
; 	lock_counter = 0;	  		 //restart counter
	clr R2
	clr R3
	sts _lock_counter+1,R3
	sts _lock_counter,R2
	.dbline 2307
; 	PORTE |= 0x04;		 		 // take the DOLBY card out of reset (RST)
	sbi 0x3,2
	.dbline 2310
; 
; 	//reset METADATA buffer
; 	frame_sync = NO;	 
	sts _frame_sync,R2
	.dbline 2311
; 	buffer_full = NO;	 
	sts _buffer_full,R2
	.dbline 2312
;  	}
	xjmp L730
L729:
	.dbline 2314
; 
;   else { 
	.dbline 2316
;   	//system is locked and was already locked
;   	PORTE |= 0x10;		  		// take CS8416 out of reset
	sbi 0x3,4
	.dbline 2317
; 	lock_status = LOCKED;	  	// system is locked
	ldi R24,1
	sts _lock_status,R24
	.dbline 2318
; 	lock_counter = 0;	  		//restart counter
	clr R2
	clr R3
	sts _lock_counter+1,R3
	sts _lock_counter,R2
	.dbline 2319
; 	}	
L730:
L728:
L724:
	.dbline -2
L722:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e RESET_CS8416_REF _RESET_CS8416_REF fV
	.even
_RESET_CS8416_REF::
	.dbline -1
	.dbline 2323
; }
; /*****************************************************************/
; void RESET_CS8416_REF(void)
; {
	.dbline 2324
;  if (((Astatus & 0x10) != 0) && (ref_lock_status != LOCKED)){ 
	lds R2,_Astatus
	sbrs R2,4
	rjmp L732
	lds R24,_ref_lock_status
	cpi R24,1
	breq L732
	.dbline 2324
	.dbline 2326
;     //system is not locked and was previously not locked
;     ref_lock_status = NO_LOCK;	  	  // system is not locked
	clr R2
	sts _ref_lock_status,R2
	.dbline 2327
; 	if (ref_lock_counter <= (3*LOCK_COUNTER))  //increment counter, the value that is important is that it is greater than LOCK_COUNTER
	ldi R24,75
	ldi R25,0
	lds R2,_ref_lock_counter
	lds R3,_ref_lock_counter+1
	cp R24,R2
	cpc R25,R3
	brsh X23
	xjmp L733
X23:
	.dbline 2328
; 	   ref_lock_counter++;			  // increment counter
	movw R24,R2
	adiw R24,1
	sts _ref_lock_counter+1,R25
	sts _ref_lock_counter,R24
	.dbline 2329
; 	}
	xjmp L733
L732:
	.dbline 2331
;  
;  else if (((Astatus & 0x10) != 0) && (ref_lock_status == LOCKED)){ 
	lds R2,_Astatus
	sbrs R2,4
	rjmp L736
	lds R24,_ref_lock_status
	cpi R24,1
	brne L736
	.dbline 2331
	.dbline 2333
;     //system is not locked and was previously locked
;     ref_lock_status = NO_LOCK;	  	  // system is not locked
	clr R2
	sts _ref_lock_status,R2
	.dbline 2334
;  	}
	xjmp L737
L736:
	.dbline 2336
;  
;  else if (((Astatus & 0x10) == 0) && (ref_lock_status != LOCKED) && (ref_lock_counter >= LOCK_COUNTER)){ 
	lds R2,_Astatus
	sbrc R2,4
	rjmp L738
	lds R24,_ref_lock_status
	cpi R24,1
	breq L738
	lds R24,_ref_lock_counter
	lds R25,_ref_lock_counter+1
	cpi R24,25
	ldi R30,0
	cpc R25,R30
	brlo L738
	.dbline 2336
	.dbline 2342
;  	//system is locked and was previously not locked
;     //CS8416_write_ALL(0x04,0x00); // stop operation of CS8416 RUN=0 
;  	//wait_ms(500);
; 	//CS8416_write_ALL(0x04,0x80); // normal operation of CS8416 RUN=1
;  	
; 	PORTE &= ~0x04;		 		 // reset the DOLBY card (RST)
	cbi 0x3,2
	.dbline 2343
;  	wait_us(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_us
	.dbline 2344
; 	ref_lock_status = LOCKED;	 // system is locked
	ldi R24,1
	sts _ref_lock_status,R24
	.dbline 2345
; 	ref_lock_counter = 0;	  	 // restart counter
	clr R2
	clr R3
	sts _ref_lock_counter+1,R3
	sts _ref_lock_counter,R2
	.dbline 2346
; 	PORTE |= 0x04;		 		 // take the DOLBY card out of reset (RST)
	sbi 0x3,2
	.dbline 2349
; 
; 	//reset METADATA buffer
; 	frame_sync = NO;	 
	sts _frame_sync,R2
	.dbline 2350
; 	buffer_full = NO;	 
	sts _buffer_full,R2
	.dbline 2351
;  	}
	xjmp L739
L738:
	.dbline 2353
; 
;   else { 
	.dbline 2355
;   	//system is locked and was already locked
;   	PORTE |= 0x10;		  		// take CS8416 out of reset
	sbi 0x3,4
	.dbline 2356
; 	ref_lock_status = LOCKED;	  	// system is locked
	ldi R24,1
	sts _ref_lock_status,R24
	.dbline 2357
; 	ref_lock_counter = 0;	  		//restart counter
	clr R2
	clr R3
	sts _ref_lock_counter+1,R3
	sts _ref_lock_counter,R2
	.dbline 2358
; 	}	
L739:
L737:
L733:
	.dbline -2
L731:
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
	.dbline 2362
; }
; /*****************************************************************/
; unsigned char CS8416_READ_LOCK_ALL(void)
; {
	.dbline 2363
;  unsigned char status=0;
	clr R20
	.dbline 2364
;  unsigned char i=0;
	clr R22
	.dbline 2366
;  
;  i = CS8416_read1(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read1
	mov R22,R16
	.dbline 2367
;  if (i == 0)
	tst R16
	brne L741
	.dbline 2368
;  	status &= ~0x01;				// signal is locked
	andi R20,254
	xjmp L742
L741:
	.dbline 2370
;  else
;  	status |= 0x01;					// signal is not locked
	ori R20,1
L742:
	.dbline 2372
; 
;  i = CS8416_read2(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read2
	mov R22,R16
	.dbline 2373
;  if (i == 0)
	tst R16
	brne L743
	.dbline 2374
;  	status &= ~0x02;				// signal is locked
	andi R20,253
	xjmp L744
L743:
	.dbline 2376
;  else
;  	status |= 0x02;					// signal is not locked
	ori R20,2
L744:
	.dbline 2378
; 	
;  i = CS8416_read3(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read3
	mov R22,R16
	.dbline 2379
;  if (i == 0)
	tst R16
	brne L745
	.dbline 2380
;  	status &= ~0x04;				// signal is locked
	andi R20,251
	xjmp L746
L745:
	.dbline 2382
;  else
;  	status |= 0x04;					// signal is not locked
	ori R20,4
L746:
	.dbline 2384
; 	
;  i = CS8416_read4(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read4
	mov R22,R16
	.dbline 2385
;  if (i == 0)
	tst R16
	brne L747
	.dbline 2386
;  	status &= ~0x08;				// signal is locked
	andi R20,247
	xjmp L748
L747:
	.dbline 2388
;  else
;  	status |= 0x08;					// signal is not locked
	ori R20,8
L748:
	.dbline 2390
; 	
;  i = CS8416_read5(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read5
	mov R22,R16
	.dbline 2391
;  if (i == 0)
	tst R16
	brne L749
	.dbline 2392
;  	status &= ~0x10;				// signal is locked
	andi R20,239
	xjmp L750
L749:
	.dbline 2394
;  else
;  	status |= 0x10;					// signal is not locked
	ori R20,16
L750:
	.dbline 2396
;  
;  return status;
	mov R16,R20
	.dbline -2
L740:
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
	.dbline 2400
; }
; /*****************************************************************/
; unsigned char CS8416_READ_AUDIO_ALL(void)
; {
	.dbline 2401
;  unsigned char status=0;
	clr R20
	.dbline 2402
;  unsigned char i=0;
	clr R22
	.dbline 2404
;  
;  i = CS8416_read1(0x0B);	   		// read the pcm bit
	ldi R16,11
	xcall _CS8416_read1
	mov R22,R16
	.dbline 2405
;  if ((i & PCM_MASK) == 0)
	sbrc R16,6
	rjmp L752
	.dbline 2406
;  	status |= 0x01;					// signal is not PCM audio
	ori R20,1
	xjmp L753
L752:
	.dbline 2408
;  else
;  	status &= ~0x01;				// signal is PCM audio
	andi R20,254
L753:
	.dbline 2410
; 
;  i = CS8416_read2(0x0B);	   		// read the pcm bit
	ldi R16,11
	xcall _CS8416_read2
	mov R22,R16
	.dbline 2411
;  if ((i & PCM_MASK) == 0)
	sbrc R16,6
	rjmp L754
	.dbline 2412
;  	status |= 0x02;					// signal is not PCM audio
	ori R20,2
	xjmp L755
L754:
	.dbline 2414
;  else
;  	status &= ~0x02;				// signal is PCM audio
	andi R20,253
L755:
	.dbline 2416
; 	
;  i = CS8416_read3(0x0B);	   		// read the pcm bit
	ldi R16,11
	xcall _CS8416_read3
	mov R22,R16
	.dbline 2417
;  if ((i & PCM_MASK) == 0)
	sbrc R16,6
	rjmp L756
	.dbline 2418
;  	status |= 0x04;					// signal is not PCM audio
	ori R20,4
	xjmp L757
L756:
	.dbline 2420
;  else
;  	status &= ~0x04;				// signal is PCM audio
	andi R20,251
L757:
	.dbline 2422
; 	
;  i = CS8416_read4(0x0B);	   		// read the pcm bit
	ldi R16,11
	xcall _CS8416_read4
	mov R22,R16
	.dbline 2423
;  if ((i & PCM_MASK) == 0)
	sbrc R16,6
	rjmp L758
	.dbline 2424
;   	status |= 0x08;					// signal is not PCM audio
	ori R20,8
	xjmp L759
L758:
	.dbline 2426
;  else
;  	status &= ~0x08;				// signal is PCM audio
	andi R20,247
L759:
	.dbline 2434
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
L751:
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
	.dbline 2439
; }
; 
; /*****************************************************************/
; void init_DOLBY_CAT552(void)
; {
	.dbline -2
L760:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e altera_init _altera_init fV
	.even
_altera_init::
	.dbline -1
	.dbline 2465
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
	.dbline 2466
;  PORTB |= 0x80;		  //ALTERA RESET
	sbi 0x18,7
	.dbline -2
L761:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e ALTERA_IN_NORMAL_OPERATION _ALTERA_IN_NORMAL_OPERATION fV
	.even
_ALTERA_IN_NORMAL_OPERATION::
	.dbline -1
	.dbline 2470
; }
; /*********************************************************************/
; void ALTERA_IN_NORMAL_OPERATION(void)
; {
	.dbline 2471
;  PORTB &= ~0x80;		  //ALTERA NOT IN CONFIG MODE (ALTERA_RESET = 0)
	cbi 0x18,7
	.dbline -2
L762:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e ALTERA_IN_RESET _ALTERA_IN_RESET fV
	.even
_ALTERA_IN_RESET::
	.dbline -1
	.dbline 2474
;  }
; void ALTERA_IN_RESET(void)
; {
	.dbline 2475
;  PORTB |= 0x80;		  	  //ALTERA IN CONFIG MODE (ALTERA_RESET = 1)
	sbi 0x18,7
	.dbline -2
L763:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e CD_DETECTED_ALTERA_IN_NORMAL_OPERATION _CD_DETECTED_ALTERA_IN_NORMAL_OPERATION fV
	.even
_CD_DETECTED_ALTERA_IN_NORMAL_OPERATION::
	.dbline -1
	.dbline 2478
; }
; void CD_DETECTED_ALTERA_IN_NORMAL_OPERATION(void)
; {
	.dbline 2479
;  PORTB |= 0x20;			  //ALTERA10 SWITCH CONTROLLED (ALTERA10 = 1)
	sbi 0x18,5
	.dbline -2
L764:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e CD_NOT_DETECTED_ALTERA_IN_RESET _CD_NOT_DETECTED_ALTERA_IN_RESET fV
	.even
_CD_NOT_DETECTED_ALTERA_IN_RESET::
	.dbline -1
	.dbline 2482
; }
; void CD_NOT_DETECTED_ALTERA_IN_RESET(void)
; {
	.dbline 2483
;  PORTB &= ~0x20;		  //ALTERA10 SWITCH CONTROLLED (ALTERA10 = 0)
	cbi 0x18,5
	.dbline -2
L765:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e RESET_VECTOR_init _RESET_VECTOR_init fV
	.even
_RESET_VECTOR_init::
	.dbline -1
	.dbline 2486
; }
; void RESET_VECTOR_init(void)
; {
	.dbline 2487
;  PORTC = PORTC & RESET_MASK;		// SET RESET VECTORS TO 0
	in R24,0x15
	andi R24,240
	out 0x15,R24
	.dbline -2
L766:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e CONFIGURE_ALTERA _CONFIGURE_ALTERA fV
	.even
_CONFIGURE_ALTERA::
	.dbline -1
	.dbline 2517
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
	.dbline 2518
;  ALTERA_IN_RESET();
	xcall _ALTERA_IN_RESET
	.dbline 2519
;  CD_NOT_DETECTED_ALTERA_IN_RESET();
	xcall _CD_NOT_DETECTED_ALTERA_IN_RESET
	.dbline 2521
;  //RESET_VECTOR_init();
;  wait_ms(100);
	ldi R16,100
	ldi R17,0
	xcall _wait_ms
	.dbline 2522
;  wait_ms(100);
	ldi R16,100
	ldi R17,0
	xcall _wait_ms
	.dbline 2523
;  ALTERA_IN_NORMAL_OPERATION();
	xcall _ALTERA_IN_NORMAL_OPERATION
	.dbline -2
L767:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e ALIGNMENT_CHECK _ALIGNMENT_CHECK fc
;              i -> R16
	.even
_ALIGNMENT_CHECK::
	.dbline -1
	.dbline 2531
; }
; /*********************************************************************/
; // data = the current status of the REGISTER that contains the ALIGNMENT DATA
; // returns the 1 if data is correct, 0 if incorrect
; // e.g. ERROR=ALIGNMENT_CHECK();
; 
; unsigned char ALIGNMENT_CHECK(void)
; {
	.dbline 2532
;  unsigned char i = 1;
	ldi R16,1
	.dbline 2534
;  
;  if ((ALTERA_BUFFER_in[0] == ALIGNED_DATA0) && (ALTERA_BUFFER_in[1] == ALIGNED_DATA1) && (ALTERA_BUFFER_in[2] == ALIGNED_DATA2) && (ALTERA_BUFFER_in[3] == ALIGNED_DATA3))
	lds R24,_ALTERA_BUFFER_in
	cpi R24,86
	brne L769
	lds R24,_ALTERA_BUFFER_in+1
	cpi R24,49
	brne L769
	lds R24,_ALTERA_BUFFER_in+2
	cpi R24,48
	brne L769
	lds R24,_ALTERA_BUFFER_in+3
	cpi R24,48
	brne L769
	.dbline 2535
;  	i = 1; 	 				 
	xjmp L770
L769:
	.dbline 2537
;  else
;  	i = 0;					 // an error has occurred
	clr R16
L770:
	.dbline 2539
; 	
;  return i;
	.dbline -2
L768:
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
	.dbline 2543
; }
; /*****************************************************************/
; void LOAD_ALTERA(void)
; {
	.dbline 2544
;  unsigned char index=0;
	clr R18
	.dbline 2545
;  unsigned char even=YES;
	ldi R16,1
	xjmp L776
L775:
	.dbline 2547
;  
;  while (index < ALTERA_BUFFER){
	.dbline 2548
;  	if (even == YES){
	cpi R16,1
	brne L778
	.dbline 2548
	.dbline 2549
; 	   ALTERA_BUFFER_out[index] = 0x81;
	ldi R24,<_ALTERA_BUFFER_out
	ldi R25,>_ALTERA_BUFFER_out
	mov R30,R18
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,129
	std z+0,R24
	.dbline 2550
; 	   even = NO;
	clr R16
	.dbline 2551
; 	   index++;
	inc R18
	.dbline 2552
; 	   }
	xjmp L779
L778:
	.dbline 2553
; 	else{
	.dbline 2554
; 	   ALTERA_BUFFER_out[index] = 0x7E;
	ldi R24,<_ALTERA_BUFFER_out
	ldi R25,>_ALTERA_BUFFER_out
	mov R30,R18
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,126
	std z+0,R24
	.dbline 2555
; 	   even = YES;
	ldi R16,1
	.dbline 2556
; 	   index++;
	inc R18
	.dbline 2557
; 	   }
L779:
	.dbline 2558
L776:
	.dbline 2547
	cpi R18,80
	brlo L775
	.dbline -2
L774:
	.dbline 0 ; func end
	ret
	.dbsym r even 16 c
	.dbsym r index 18 c
	.dbend
	.dbfunc e ALTERA_SORT _ALTERA_SORT fV
	.even
_ALTERA_SORT::
	.dbline -1
	.dbline 2562
; 	 }
; }
; /*****************************************************************/
; void ALTERA_SORT(void)
; {
	.dbline 2564
;  // 32 BITS (REG 1)	  		RESERVED
;  ALTERA_BUFFER_out[0] = 0;
	clr R2
	sts _ALTERA_BUFFER_out,R2
	.dbline 2565
;  ALTERA_BUFFER_out[1] = 0;
	sts _ALTERA_BUFFER_out+1,R2
	.dbline 2566
;  ALTERA_BUFFER_out[2] = 0;
	sts _ALTERA_BUFFER_out+2,R2
	.dbline 2567
;  ALTERA_BUFFER_out[3] = mode_select;
	lds R2,_mode_select
	sts _ALTERA_BUFFER_out+3,R2
	.dbline 2570
;  
;  // 32 BITS (REG 2)	  	  	RESERVED
;  ALTERA_BUFFER_out[4] = 0;
	clr R2
	sts _ALTERA_BUFFER_out+4,R2
	.dbline 2571
;  ALTERA_BUFFER_out[5] = 0;
	sts _ALTERA_BUFFER_out+5,R2
	.dbline 2572
;  ALTERA_BUFFER_out[6] = 0;
	sts _ALTERA_BUFFER_out+6,R2
	.dbline 2573
;  ALTERA_BUFFER_out[7] = 0;
	sts _ALTERA_BUFFER_out+7,R2
	.dbline 2576
;  
;  // 32 BITS (REG 3)	  		RESERVED
;  ALTERA_BUFFER_out[8] = 0;
	sts _ALTERA_BUFFER_out+8,R2
	.dbline 2577
;  ALTERA_BUFFER_out[9] = 0;
	sts _ALTERA_BUFFER_out+9,R2
	.dbline 2578
;  ALTERA_BUFFER_out[10] = 0;
	sts _ALTERA_BUFFER_out+10,R2
	.dbline 2579
;  ALTERA_BUFFER_out[11] = 0;
	sts _ALTERA_BUFFER_out+11,R2
	.dbline 2582
;  
;  // 32 BITS (REG 4)	  	  	RESERVED
;  ALTERA_BUFFER_out[12] = 0;
	sts _ALTERA_BUFFER_out+12,R2
	.dbline 2583
;  ALTERA_BUFFER_out[13] = 0;
	sts _ALTERA_BUFFER_out+13,R2
	.dbline 2584
;  ALTERA_BUFFER_out[14] = 0;
	sts _ALTERA_BUFFER_out+14,R2
	.dbline 2585
;  ALTERA_BUFFER_out[15] = 0;
	sts _ALTERA_BUFFER_out+15,R2
	.dbline 2588
;  
;  // 32 BITS (REG 5)	  		RESERVED
;  ALTERA_BUFFER_out[16] = 0;
	sts _ALTERA_BUFFER_out+16,R2
	.dbline 2589
;  ALTERA_BUFFER_out[17] = 0;
	sts _ALTERA_BUFFER_out+17,R2
	.dbline 2590
;  ALTERA_BUFFER_out[18] = 0;
	sts _ALTERA_BUFFER_out+18,R2
	.dbline 2591
;  ALTERA_BUFFER_out[19] = 0;
	sts _ALTERA_BUFFER_out+19,R2
	.dbline 2594
;  
;  // 32 BITS (REG 6)	  	  	RESERVED
;  ALTERA_BUFFER_out[20] = 0;
	sts _ALTERA_BUFFER_out+20,R2
	.dbline 2595
;  ALTERA_BUFFER_out[21] = 0;
	sts _ALTERA_BUFFER_out+21,R2
	.dbline 2596
;  ALTERA_BUFFER_out[22] = 0;
	sts _ALTERA_BUFFER_out+22,R2
	.dbline 2597
;  ALTERA_BUFFER_out[23] = 0;
	sts _ALTERA_BUFFER_out+23,R2
	.dbline 2600
;  
;  // 32 BITS (REG 7)	  		RESERVED
;  ALTERA_BUFFER_out[24] = 0;
	sts _ALTERA_BUFFER_out+24,R2
	.dbline 2601
;  ALTERA_BUFFER_out[25] = 0;
	sts _ALTERA_BUFFER_out+25,R2
	.dbline 2602
;  ALTERA_BUFFER_out[26] = 0;
	sts _ALTERA_BUFFER_out+26,R2
	.dbline 2603
;  ALTERA_BUFFER_out[27] = 0;
	sts _ALTERA_BUFFER_out+27,R2
	.dbline 2606
;  
;  // 32 BITS (REG 8)	  	  	RESERVED
;  ALTERA_BUFFER_out[28] = 0;
	sts _ALTERA_BUFFER_out+28,R2
	.dbline 2607
;  ALTERA_BUFFER_out[29] = 0;
	sts _ALTERA_BUFFER_out+29,R2
	.dbline 2608
;  ALTERA_BUFFER_out[30] = 0;
	sts _ALTERA_BUFFER_out+30,R2
	.dbline 2609
;  ALTERA_BUFFER_out[31] = 0;
	sts _ALTERA_BUFFER_out+31,R2
	.dbline 2612
;  
;  // 32 BITS (REG 9)	  		RESERVED
;  ALTERA_BUFFER_out[32] = 0;
	sts _ALTERA_BUFFER_out+32,R2
	.dbline 2613
;  ALTERA_BUFFER_out[33] = 0;
	sts _ALTERA_BUFFER_out+33,R2
	.dbline 2614
;  ALTERA_BUFFER_out[34] = 0;
	sts _ALTERA_BUFFER_out+34,R2
	.dbline 2615
;  ALTERA_BUFFER_out[35] = 0;
	sts _ALTERA_BUFFER_out+35,R2
	.dbline 2618
;  
;  // 32 BITS (REG 10)	  	RESERVED
;  ALTERA_BUFFER_out[36] = 0;
	sts _ALTERA_BUFFER_out+36,R2
	.dbline 2619
;  ALTERA_BUFFER_out[37] = 0;
	sts _ALTERA_BUFFER_out+37,R2
	.dbline 2620
;  ALTERA_BUFFER_out[38] = 0;
	sts _ALTERA_BUFFER_out+38,R2
	.dbline 2621
;  ALTERA_BUFFER_out[39] = 0;
	sts _ALTERA_BUFFER_out+39,R2
	.dbline 2624
;  
;  // 32 BITS (REG 11)	  	OUTPUT MIX
;  ALTERA_BUFFER_out[40] = output1;	// OUT 1 GAIN
	lds R2,_output1
	sts _ALTERA_BUFFER_out+40,R2
	.dbline 2625
;  ALTERA_BUFFER_out[41] = output2;	// OUT 2 GAIN
	lds R2,_output2
	sts _ALTERA_BUFFER_out+41,R2
	.dbline 2626
;  ALTERA_BUFFER_out[42] = output3;	// OUT 3 GAIN
	lds R2,_output3
	sts _ALTERA_BUFFER_out+42,R2
	.dbline 2627
;  ALTERA_BUFFER_out[43] = output4;	// OUT 4 GAIN
	lds R2,_output4
	sts _ALTERA_BUFFER_out+43,R2
	.dbline 2630
;  
;  // 32 BITS (REG 12)	   	LEFT SPEAKER MONITOR OUTPUT
;  ALTERA_BUFFER_out[44] = volume1L;	// CH 1 MIX GAIN
	lds R2,_volume1L
	sts _ALTERA_BUFFER_out+44,R2
	.dbline 2631
;  ALTERA_BUFFER_out[45] = volume2L;  // CH 2 MIX GAIN
	lds R2,_volume2L
	sts _ALTERA_BUFFER_out+45,R2
	.dbline 2632
;  ALTERA_BUFFER_out[46] = volume3L;  // CH 3 MIX GAIN
	lds R2,_volume3L
	sts _ALTERA_BUFFER_out+46,R2
	.dbline 2633
;  ALTERA_BUFFER_out[47] = volume4L;  // CH 4 MIX GAIN
	lds R2,_volume4L
	sts _ALTERA_BUFFER_out+47,R2
	.dbline 2636
;  
;  // 32 BITS (REG 13)	   	LEFT SPEAKER MONITOR OUTPUT
;  ALTERA_BUFFER_out[48] = volume5L;	// CH 5 MIX GAIN
	lds R2,_volume5L
	sts _ALTERA_BUFFER_out+48,R2
	.dbline 2637
;  ALTERA_BUFFER_out[49] = volume6L;  // CH 6 MIX GAIN
	lds R2,_volume6L
	sts _ALTERA_BUFFER_out+49,R2
	.dbline 2638
;  ALTERA_BUFFER_out[50] = volume7L;  // CH 7 MIX GAIN
	lds R2,_volume7L
	sts _ALTERA_BUFFER_out+50,R2
	.dbline 2639
;  ALTERA_BUFFER_out[51] = volume8L;  // CH 8 MIX GAIN
	lds R2,_volume8L
	sts _ALTERA_BUFFER_out+51,R2
	.dbline 2642
;  
;  // 32 BITS (REG 14)	   	LEFT SPEAKER MONITOR OUTPUT
;  ALTERA_BUFFER_out[52] = volume9L;	// CH 9 MIX GAIN
	lds R2,_volume9L
	sts _ALTERA_BUFFER_out+52,R2
	.dbline 2643
;  ALTERA_BUFFER_out[53] = volume10L; // CH 10 MIX GAIN
	lds R2,_volume10L
	sts _ALTERA_BUFFER_out+53,R2
	.dbline 2644
;  ALTERA_BUFFER_out[54] = VoiceoverEnable; // VOICE OVER GAIN
	lds R2,_VoiceoverEnable
	sts _ALTERA_BUFFER_out+54,R2
	.dbline 2645
;  ALTERA_BUFFER_out[55] = DimEnable; // MAIN PROGRAM DIM GAIN
	lds R2,_DimEnable
	sts _ALTERA_BUFFER_out+55,R2
	.dbline 2648
;  
;  // 32 BITS (REG 15)	   	RIGHT SPEAKER MONITOR OUTPUT
;  ALTERA_BUFFER_out[56] = volume1R;  // CH 1 MIX GAIN
	lds R2,_volume1R
	sts _ALTERA_BUFFER_out+56,R2
	.dbline 2649
;  ALTERA_BUFFER_out[57] = volume2R;	// CH 2 MIX GAIN
	lds R2,_volume2R
	sts _ALTERA_BUFFER_out+57,R2
	.dbline 2650
;  ALTERA_BUFFER_out[58] = volume3R;  // CH 3 MIX GAIN
	lds R2,_volume3R
	sts _ALTERA_BUFFER_out+58,R2
	.dbline 2651
;  ALTERA_BUFFER_out[59] = volume4R;  // CH 4 MIX GAIN
	lds R2,_volume4R
	sts _ALTERA_BUFFER_out+59,R2
	.dbline 2654
;  
;  // 32 BITS (REG 16)	   	RIGHT SPEAKER MONITOR OUTPUT
;  ALTERA_BUFFER_out[60] = volume5R;  // CH 5 MIX GAIN
	lds R2,_volume5R
	sts _ALTERA_BUFFER_out+60,R2
	.dbline 2655
;  ALTERA_BUFFER_out[61] = volume6R;  // CH 6 MIX GAIN
	lds R2,_volume6R
	sts _ALTERA_BUFFER_out+61,R2
	.dbline 2656
;  ALTERA_BUFFER_out[62] = volume7R;  // CH 7 MIX GAIN
	lds R2,_volume7R
	sts _ALTERA_BUFFER_out+62,R2
	.dbline 2657
;  ALTERA_BUFFER_out[63] = volume8R;  // CH 8 MIX GAIN
	lds R2,_volume8R
	sts _ALTERA_BUFFER_out+63,R2
	.dbline 2660
;   
;  // 32 BITS (REG 17)	   	RIGHT SPEAKER MONITOR OUTPUT
;  ALTERA_BUFFER_out[64] = volume9R;  // CH 9 MIX GAIN
	lds R2,_volume9R
	sts _ALTERA_BUFFER_out+64,R2
	.dbline 2661
;  ALTERA_BUFFER_out[65] = volume10R; // CH 10 MIX GAIN
	lds R2,_volume10R
	sts _ALTERA_BUFFER_out+65,R2
	.dbline 2662
;  ALTERA_BUFFER_out[66] = 0; // CH X MIX GAIN
	clr R2
	sts _ALTERA_BUFFER_out+66,R2
	.dbline 2663
;  ALTERA_BUFFER_out[67] = mode2volume; // MODE 2 VOLUME LEVEL
	lds R2,_mode2volume
	sts _ALTERA_BUFFER_out+67,R2
	.dbline 2666
;  
;  // 32 BITS (REG 18)   	 	RESERVED
;  ALTERA_BUFFER_out[68] = 0; 
	clr R2
	sts _ALTERA_BUFFER_out+68,R2
	.dbline 2667
;  ALTERA_BUFFER_out[69] = 0;	
	sts _ALTERA_BUFFER_out+69,R2
	.dbline 2668
;  ALTERA_BUFFER_out[70] = 0; 
	sts _ALTERA_BUFFER_out+70,R2
	.dbline 2669
;  ALTERA_BUFFER_out[71] = 0; 
	sts _ALTERA_BUFFER_out+71,R2
	.dbline 2673
;  
;  // 32 BITS (REG 19)   	 	ROUTING CONTROL 2
;  // [75] bit 3 mode4 flag, bit 2 non-input 4 flag for mode 4, bit 1-0 solo selection
;  ALTERA_BUFFER_out[72] = 0; // RESERVED
	sts _ALTERA_BUFFER_out+72,R2
	.dbline 2674
;  ALTERA_BUFFER_out[73] = 0; // RESERVED
	sts _ALTERA_BUFFER_out+73,R2
	.dbline 2675
;  ALTERA_BUFFER_out[74] = 0; // RESERVED
	sts _ALTERA_BUFFER_out+74,R2
	.dbline 2676
;  ALTERA_BUFFER_out[75] = mode4_flag | mode4_non_input4_select| solo_selection; 
	lds R2,_mode4_non_input4_select
	lds R3,_mode4_flag
	or R3,R2
	lds R2,_solo_selection
	or R3,R2
	sts _ALTERA_BUFFER_out+75,R3
	.dbline 2683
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
	.dbline 2684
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
	.dbline 2685
;  ALTERA_BUFFER_out[78] = swap | 0x40 | altera_aes4_input | altera_aes3_input_MSB;		
	lds R2,_altera_aes4_input
	lds R24,_swap
	ori R24,64
	or R24,R2
	lds R2,_altera_aes3_input_MSB
	or R24,R2
	sts _ALTERA_BUFFER_out+78,R24
	.dbline 2686
;  ALTERA_BUFFER_out[79] = altera_aes3_input_LSB | altera_aes2_input | altera_aes1_input; 		
	lds R2,_altera_aes2_input
	lds R3,_altera_aes3_input_LSB
	or R3,R2
	lds R2,_altera_aes1_input
	or R3,R2
	sts _ALTERA_BUFFER_out+79,R3
	.dbline -2
L780:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e ALTERA_TRANSLATE_UART0 _ALTERA_TRANSLATE_UART0 fV
	.even
_ALTERA_TRANSLATE_UART0::
	.dbline -1
	.dbline 2691
; 
; }
; /*****************************************************************/
; void ALTERA_TRANSLATE_UART0(void)
; {
	.dbline 2694
;  // volume adjustments for monitoring MODE1
;  
;  mode_select = mode;
	lds R2,_mode
	sts _mode_select,R2
	.dbline 2695
;  mode4_flag = NO;
	clr R2
	sts _mode4_flag,R2
	.dbline 2697
;  
;  if (mode == MODE2){
	lds R24,_mode
	cpi R24,2
	breq X24
	xjmp L861
X24:
	.dbline 2697
	.dbline 2698
;  	mode2volume = volume_level;
	lds R2,_volume_level
	sts _mode2volume,R2
	.dbline 2700
; 	
; 	if (audio_monitor == 0){
	lds R2,_audio_monitor
	tst R2
	breq X25
	xjmp L863
X25:
	.dbline 2700
	.dbline 2701
;  	  if (input == NO1){
	lds R24,_input
	cpi R24,49
	brne L865
	.dbline 2701
	.dbline 2702
; 	  	 volume1L = FIXED_OUTPUT_GAIN;
	ldi R24,61
	sts _volume1L,R24
	.dbline 2703
; 	  	 volume2L = 0;
	clr R2
	sts _volume2L,R2
	.dbline 2704
; 	  	 volume3L = 0;
	sts _volume3L,R2
	.dbline 2705
; 	  	 volume4L = 0;
	sts _volume4L,R2
	.dbline 2706
; 	  	 volume5L = 0;
	sts _volume5L,R2
	.dbline 2707
; 	  	 volume6L = 0;
	sts _volume6L,R2
	.dbline 2708
; 	  	 volume7L = 0;
	sts _volume7L,R2
	.dbline 2709
; 	  	 volume8L = 0;
	sts _volume8L,R2
	.dbline 2710
; 	  	 volume9L = 0;
	sts _volume9L,R2
	.dbline 2711
; 	  	 volume10L = 0;
	sts _volume10L,R2
	.dbline 2713
; 	
; 	  	 volume1R = 0;
	sts _volume1R,R2
	.dbline 2714
; 	  	 volume2R = FIXED_OUTPUT_GAIN;
	sts _volume2R,R24
	.dbline 2715
; 	  	 volume3R = 0;
	sts _volume3R,R2
	.dbline 2716
; 	  	 volume4R = 0;
	sts _volume4R,R2
	.dbline 2717
; 	  	 volume5R = 0;
	sts _volume5R,R2
	.dbline 2718
; 	  	 volume6R = 0;
	sts _volume6R,R2
	.dbline 2719
; 	  	 volume7R = 0;
	sts _volume7R,R2
	.dbline 2720
; 	  	 volume8R = 0;
	sts _volume8R,R2
	.dbline 2721
; 	  	 volume9R = 0;
	sts _volume9R,R2
	.dbline 2722
; 	  	 volume10R = 0;
	sts _volume10R,R2
	.dbline 2723
; 	  	 }
	xjmp L862
L865:
	.dbline 2724
; 	   else if (input == NO2){
	lds R24,_input
	cpi R24,50
	brne L867
	.dbline 2724
	.dbline 2725
; 	  	 volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 2726
; 	  	 volume2L = 0;
	sts _volume2L,R2
	.dbline 2727
; 	  	 volume3L = FIXED_OUTPUT_GAIN;
	ldi R24,61
	sts _volume3L,R24
	.dbline 2728
; 	  	 volume4L = 0;
	sts _volume4L,R2
	.dbline 2729
; 	  	 volume5L = 0;
	sts _volume5L,R2
	.dbline 2730
; 	  	 volume6L = 0;
	sts _volume6L,R2
	.dbline 2731
; 	  	 volume7L = 0;
	sts _volume7L,R2
	.dbline 2732
; 	  	 volume8L = 0;
	sts _volume8L,R2
	.dbline 2733
; 	  	 volume9L = 0;
	sts _volume9L,R2
	.dbline 2734
; 	  	 volume10L = 0;
	sts _volume10L,R2
	.dbline 2736
; 	
; 	  	 volume1R = 0;
	sts _volume1R,R2
	.dbline 2737
; 	  	 volume2R = 0;
	sts _volume2R,R2
	.dbline 2738
; 	  	 volume3R = 0;
	sts _volume3R,R2
	.dbline 2739
; 	  	 volume4R = FIXED_OUTPUT_GAIN;
	sts _volume4R,R24
	.dbline 2740
; 	  	 volume5R = 0;
	sts _volume5R,R2
	.dbline 2741
; 	  	 volume6R = 0;
	sts _volume6R,R2
	.dbline 2742
; 	  	 volume7R = 0;
	sts _volume7R,R2
	.dbline 2743
; 	  	 volume8R = 0;
	sts _volume8R,R2
	.dbline 2744
; 	  	 volume9R = 0;
	sts _volume9R,R2
	.dbline 2745
; 	  	 volume10R = 0;
	sts _volume10R,R2
	.dbline 2746
; 	  	 }
	xjmp L862
L867:
	.dbline 2747
; 	  else if (input == NO3){
	lds R24,_input
	cpi R24,51
	brne L869
	.dbline 2747
	.dbline 2748
; 	  	 volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 2749
; 	  	 volume2L = 0;
	sts _volume2L,R2
	.dbline 2750
; 	  	 volume3L = 0;
	sts _volume3L,R2
	.dbline 2751
; 	  	 volume4L = 0;
	sts _volume4L,R2
	.dbline 2752
; 	  	 volume5L = FIXED_OUTPUT_GAIN;
	ldi R24,61
	sts _volume5L,R24
	.dbline 2753
; 	  	 volume6L = 0;
	sts _volume6L,R2
	.dbline 2754
; 	  	 volume7L = 0;
	sts _volume7L,R2
	.dbline 2755
; 	  	 volume8L = 0;
	sts _volume8L,R2
	.dbline 2756
; 	  	 volume9L = 0;
	sts _volume9L,R2
	.dbline 2757
; 	  	 volume10L = 0;
	sts _volume10L,R2
	.dbline 2759
; 	
; 	  	 volume1R = 0;
	sts _volume1R,R2
	.dbline 2760
; 	  	 volume2R = 0;
	sts _volume2R,R2
	.dbline 2761
; 	  	 volume3R = 0;
	sts _volume3R,R2
	.dbline 2762
; 	  	 volume4R = 0;
	sts _volume4R,R2
	.dbline 2763
; 	  	 volume5R = 0;
	sts _volume5R,R2
	.dbline 2764
; 	  	 volume6R = FIXED_OUTPUT_GAIN;
	sts _volume6R,R24
	.dbline 2765
; 	  	 volume7R = 0;
	sts _volume7R,R2
	.dbline 2766
; 	  	 volume8R = 0;
	sts _volume8R,R2
	.dbline 2767
; 	  	 volume9R = 0;
	sts _volume9R,R2
	.dbline 2768
; 	  	 volume10R = 0;
	sts _volume10R,R2
	.dbline 2769
; 	  	 }
	xjmp L862
L869:
	.dbline 2770
; 	  else if (input == NO4){
	lds R24,_input
	cpi R24,52
	breq X26
	xjmp L862
X26:
	.dbline 2770
	.dbline 2771
; 	  	 volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 2772
; 	  	 volume2L = 0;
	sts _volume2L,R2
	.dbline 2773
; 	  	 volume3L = 0;
	sts _volume3L,R2
	.dbline 2774
; 	  	 volume4L = 0;
	sts _volume4L,R2
	.dbline 2775
; 	  	 volume5L = 0;
	sts _volume5L,R2
	.dbline 2776
; 	  	 volume6L = 0;
	sts _volume6L,R2
	.dbline 2777
; 	  	 volume7L = FIXED_OUTPUT_GAIN;
	ldi R24,61
	sts _volume7L,R24
	.dbline 2778
; 	  	 volume8L = 0;
	sts _volume8L,R2
	.dbline 2779
; 	  	 volume9L = 0;
	sts _volume9L,R2
	.dbline 2780
; 	  	 volume10L = 0;
	sts _volume10L,R2
	.dbline 2782
; 	
; 	  	 volume1R = 0;
	sts _volume1R,R2
	.dbline 2783
; 	  	 volume2R = 0;
	sts _volume2R,R2
	.dbline 2784
; 	  	 volume3R = 0;
	sts _volume3R,R2
	.dbline 2785
; 	  	 volume4R = 0;
	sts _volume4R,R2
	.dbline 2786
; 	  	 volume5R = 0;
	sts _volume5R,R2
	.dbline 2787
; 	  	 volume6R = 0;
	sts _volume6R,R2
	.dbline 2788
; 	  	 volume7R = 0;
	sts _volume7R,R2
	.dbline 2789
; 	  	 volume8R = FIXED_OUTPUT_GAIN;
	sts _volume8R,R24
	.dbline 2790
; 	  	 volume9R = 0;
	sts _volume9R,R2
	.dbline 2791
; 	  	 volume10R = 0;
	sts _volume10R,R2
	.dbline 2792
; 	  	 }
	.dbline 2793
; 	 }
	xjmp L862
L863:
	.dbline 2795
; 	  
;   else if (audio_monitor == chA){
	lds R24,_audio_monitor
	cpi R24,65
	breq X27
	xjmp L873
X27:
	.dbline 2795
	.dbline 2796
;  	if ((mix_channelsA_Ldata & 0x02) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,1
	rjmp L875
	.dbline 2797
; 	   volume1L = mix_gainA[0];
	lds R2,_mix_gainA
	sts _volume1L,R2
	xjmp L876
L875:
	.dbline 2799
; 	else
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
L876:
	.dbline 2801
; 	
; 	if ((mix_channelsA_Ldata & 0x04) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,2
	rjmp L877
	.dbline 2802
; 	   volume2L = mix_gainA[1];
	lds R2,_mix_gainA+1
	sts _volume2L,R2
	xjmp L878
L877:
	.dbline 2804
; 	else
; 	   volume2L = 0;
	clr R2
	sts _volume2L,R2
L878:
	.dbline 2806
; 	
; 	if ((mix_channelsA_Ldata & 0x10) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,4
	rjmp L880
	.dbline 2807
; 	   volume3L = mix_gainA[2];
	lds R2,_mix_gainA+2
	sts _volume3L,R2
	xjmp L881
L880:
	.dbline 2809
; 	else
; 	   volume3L = 0;
	clr R2
	sts _volume3L,R2
L881:
	.dbline 2811
; 	   
; 	if ((mix_channelsA_Ldata & 0x40) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,6
	rjmp L883
	.dbline 2812
; 	   volume4L = mix_gainA[3];
	lds R2,_mix_gainA+3
	sts _volume4L,R2
	xjmp L884
L883:
	.dbline 2814
; 	else
; 	   volume4L = 0;
	clr R2
	sts _volume4L,R2
L884:
	.dbline 2816
; 	   
; 	if ((mix_channelsA_Ldata & 0x01) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,0
	rjmp L886
	.dbline 2817
; 	   volume5L = mix_gainA[4];
	lds R2,_mix_gainA+4
	sts _volume5L,R2
	xjmp L887
L886:
	.dbline 2819
; 	else
; 	   volume5L = 0;
	clr R2
	sts _volume5L,R2
L887:
	.dbline 2821
; 	   
; 	if ((mix_channelsA_Ldata & 0x08) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,3
	rjmp L889
	.dbline 2822
; 	   volume6L = mix_gainA[5];
	lds R2,_mix_gainA+5
	sts _volume6L,R2
	xjmp L890
L889:
	.dbline 2824
; 	else
; 	   volume6L = 0;
	clr R2
	sts _volume6L,R2
L890:
	.dbline 2826
; 	   
; 	if ((mix_channelsA_Ldata & 0x20) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,5
	rjmp L892
	.dbline 2827
; 	   volume7L = mix_gainA[6];
	lds R2,_mix_gainA+6
	sts _volume7L,R2
	xjmp L893
L892:
	.dbline 2829
; 	else
; 	   volume7L = 0;
	clr R2
	sts _volume7L,R2
L893:
	.dbline 2831
; 	   
; 	if ((mix_channelsA_Ldata & 0x80) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,7
	rjmp L895
	.dbline 2832
; 	   volume8L = mix_gainA[7];
	lds R2,_mix_gainA+7
	sts _volume8L,R2
	xjmp L896
L895:
	.dbline 2834
; 	else
; 	   volume8L = 0;
	clr R2
	sts _volume8L,R2
L896:
	.dbline 2836
; 	   
; 	volume9L = 0;
	clr R2
	sts _volume9L,R2
	.dbline 2837
; 	volume10L = 0;
	sts _volume10L,R2
	.dbline 2839
; 	
; 	if ((mix_channelsA_Rdata & 0x02) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,1
	rjmp L898
	.dbline 2840
; 	   volume1R = mix_gainA_R[0];
	lds R2,_mix_gainA_R
	sts _volume1R,R2
	xjmp L899
L898:
	.dbline 2842
; 	else
; 	   volume1R = 0;
	clr R2
	sts _volume1R,R2
L899:
	.dbline 2844
; 	
; 	if ((mix_channelsA_Rdata & 0x04) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,2
	rjmp L900
	.dbline 2845
; 	   volume2R = mix_gainA_R[1];
	lds R2,_mix_gainA_R+1
	sts _volume2R,R2
	xjmp L901
L900:
	.dbline 2847
; 	else
; 	   volume2R = 0;
	clr R2
	sts _volume2R,R2
L901:
	.dbline 2849
; 	
; 	if ((mix_channelsA_Rdata & 0x10) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,4
	rjmp L903
	.dbline 2850
; 	   volume3R = mix_gainA_R[2];
	lds R2,_mix_gainA_R+2
	sts _volume3R,R2
	xjmp L904
L903:
	.dbline 2852
; 	else
; 	   volume3R = 0;
	clr R2
	sts _volume3R,R2
L904:
	.dbline 2854
; 	   
; 	if ((mix_channelsA_Rdata & 0x40) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,6
	rjmp L906
	.dbline 2855
; 	   volume4R = mix_gainA_R[3];
	lds R2,_mix_gainA_R+3
	sts _volume4R,R2
	xjmp L907
L906:
	.dbline 2857
; 	else
; 	   volume4R = 0;
	clr R2
	sts _volume4R,R2
L907:
	.dbline 2859
; 	   
; 	if ((mix_channelsA_Rdata & 0x01) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,0
	rjmp L909
	.dbline 2860
; 	   volume5R = mix_gainA_R[4];
	lds R2,_mix_gainA_R+4
	sts _volume5R,R2
	xjmp L910
L909:
	.dbline 2862
; 	else
; 	   volume5R = 0;
	clr R2
	sts _volume5R,R2
L910:
	.dbline 2864
; 	   
; 	if ((mix_channelsA_Rdata & 0x08) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,3
	rjmp L912
	.dbline 2865
; 	   volume6R = mix_gainA_R[5];
	lds R2,_mix_gainA_R+5
	sts _volume6R,R2
	xjmp L913
L912:
	.dbline 2867
; 	else
; 	   volume6R = 0;
	clr R2
	sts _volume6R,R2
L913:
	.dbline 2869
; 	   
; 	if ((mix_channelsA_Rdata & 0x20) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,5
	rjmp L915
	.dbline 2870
; 	   volume7R = mix_gainA_R[6];
	lds R2,_mix_gainA_R+6
	sts _volume7R,R2
	xjmp L916
L915:
	.dbline 2872
; 	else
; 	   volume7R = 0;
	clr R2
	sts _volume7R,R2
L916:
	.dbline 2874
; 	   
; 	if ((mix_channelsA_Rdata & 0x80) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,7
	rjmp L918
	.dbline 2875
; 	   volume8R = mix_gainA_R[7];
	lds R2,_mix_gainA_R+7
	sts _volume8R,R2
	xjmp L919
L918:
	.dbline 2877
; 	else
; 	   volume8R = 0;
	clr R2
	sts _volume8R,R2
L919:
	.dbline 2879
; 	   
; 	volume9R = 0;
	clr R2
	sts _volume9R,R2
	.dbline 2880
; 	volume10R = 0;
	sts _volume10R,R2
	.dbline 2881
; 	}
	xjmp L862
L873:
	.dbline 2882
;   else if (audio_monitor == chB){
	lds R24,_audio_monitor
	cpi R24,66
	breq X28
	xjmp L921
X28:
	.dbline 2882
	.dbline 2883
;  	if ((mix_channelsB_Ldata & 0x02) != 0)
	lds R2,_mix_channelsB_Ldata
	sbrs R2,1
	rjmp L923
	.dbline 2884
; 	   volume1L = mix_gainB[0];
	lds R2,_mix_gainB
	sts _volume1L,R2
	xjmp L924
L923:
	.dbline 2886
; 	else
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
L924:
	.dbline 2888
; 	
; 	if ((mix_channelsB_Ldata & 0x04) != 0)
	lds R2,_mix_channelsB_Ldata
	sbrs R2,2
	rjmp L925
	.dbline 2889
; 	   volume2L = mix_gainB[1];
	lds R2,_mix_gainB+1
	sts _volume2L,R2
	xjmp L926
L925:
	.dbline 2891
; 	else
; 	   volume2L = 0;
	clr R2
	sts _volume2L,R2
L926:
	.dbline 2893
; 	
; 	if ((mix_channelsB_Ldata & 0x10) != 0)
	lds R2,_mix_channelsB_Ldata
	sbrs R2,4
	rjmp L928
	.dbline 2894
; 	   volume3L = mix_gainB[2];
	lds R2,_mix_gainB+2
	sts _volume3L,R2
	xjmp L929
L928:
	.dbline 2896
; 	else
; 	   volume3L = 0;
	clr R2
	sts _volume3L,R2
L929:
	.dbline 2898
; 	   
; 	if ((mix_channelsB_Ldata & 0x40) != 0)
	lds R2,_mix_channelsB_Ldata
	sbrs R2,6
	rjmp L931
	.dbline 2899
; 	   volume4L = mix_gainB[3];
	lds R2,_mix_gainB+3
	sts _volume4L,R2
	xjmp L932
L931:
	.dbline 2901
; 	else
; 	   volume4L = 0;
	clr R2
	sts _volume4L,R2
L932:
	.dbline 2903
; 	   
; 	if ((mix_channelsB_Ldata & 0x01) != 0)
	lds R2,_mix_channelsB_Ldata
	sbrs R2,0
	rjmp L934
	.dbline 2904
; 	   volume5L = mix_gainB[4];
	lds R2,_mix_gainB+4
	sts _volume5L,R2
	xjmp L935
L934:
	.dbline 2906
; 	else
; 	   volume5L = 0;
	clr R2
	sts _volume5L,R2
L935:
	.dbline 2908
; 	   
; 	if ((mix_channelsB_Ldata & 0x08) != 0)
	lds R2,_mix_channelsB_Ldata
	sbrs R2,3
	rjmp L937
	.dbline 2909
; 	   volume6L = mix_gainB[5];
	lds R2,_mix_gainB+5
	sts _volume6L,R2
	xjmp L938
L937:
	.dbline 2911
; 	else
; 	   volume6L = 0;
	clr R2
	sts _volume6L,R2
L938:
	.dbline 2913
; 	   
; 	if ((mix_channelsB_Ldata & 0x20) != 0)
	lds R2,_mix_channelsB_Ldata
	sbrs R2,5
	rjmp L940
	.dbline 2914
; 	   volume7L = mix_gainB[6];
	lds R2,_mix_gainB+6
	sts _volume7L,R2
	xjmp L941
L940:
	.dbline 2916
; 	else
; 	   volume7L = 0;
	clr R2
	sts _volume7L,R2
L941:
	.dbline 2918
; 	   
; 	if ((mix_channelsB_Ldata & 0x80) != 0)
	lds R2,_mix_channelsB_Ldata
	sbrs R2,7
	rjmp L943
	.dbline 2919
; 	   volume8L = mix_gainB[7];
	lds R2,_mix_gainB+7
	sts _volume8L,R2
	xjmp L944
L943:
	.dbline 2921
; 	else
; 	   volume8L = 0;
	clr R2
	sts _volume8L,R2
L944:
	.dbline 2923
; 	
; 	volume9L = 0;
	clr R2
	sts _volume9L,R2
	.dbline 2924
; 	volume10L = 0;
	sts _volume10L,R2
	.dbline 2926
; 	
; 	if ((mix_channelsB_Rdata & 0x02) != 0)
	lds R2,_mix_channelsB_Rdata
	sbrs R2,1
	rjmp L946
	.dbline 2927
; 	   volume1R = mix_gainB_R[0];
	lds R2,_mix_gainB_R
	sts _volume1R,R2
	xjmp L947
L946:
	.dbline 2929
; 	else
; 	   volume1R = 0;
	clr R2
	sts _volume1R,R2
L947:
	.dbline 2931
; 	
; 	if ((mix_channelsB_Rdata & 0x04) != 0)
	lds R2,_mix_channelsB_Rdata
	sbrs R2,2
	rjmp L948
	.dbline 2932
; 	   volume2R = mix_gainB_R[1];
	lds R2,_mix_gainB_R+1
	sts _volume2R,R2
	xjmp L949
L948:
	.dbline 2934
; 	else
; 	   volume2R = 0;
	clr R2
	sts _volume2R,R2
L949:
	.dbline 2936
; 	
; 	if ((mix_channelsB_Rdata & 0x10) != 0)
	lds R2,_mix_channelsB_Rdata
	sbrs R2,4
	rjmp L951
	.dbline 2937
; 	   volume3R = mix_gainB_R[2];
	lds R2,_mix_gainB_R+2
	sts _volume3R,R2
	xjmp L952
L951:
	.dbline 2939
; 	else
; 	   volume3R = 0;
	clr R2
	sts _volume3R,R2
L952:
	.dbline 2941
; 	   
; 	if ((mix_channelsB_Rdata & 0x40) != 0)
	lds R2,_mix_channelsB_Rdata
	sbrs R2,6
	rjmp L954
	.dbline 2942
; 	   volume4R = mix_gainB_R[3];
	lds R2,_mix_gainB_R+3
	sts _volume4R,R2
	xjmp L955
L954:
	.dbline 2944
; 	else
; 	   volume4R = 0;
	clr R2
	sts _volume4R,R2
L955:
	.dbline 2946
; 	   
; 	if ((mix_channelsB_Rdata & 0x01) != 0)
	lds R2,_mix_channelsB_Rdata
	sbrs R2,0
	rjmp L957
	.dbline 2947
; 	   volume5R = mix_gainB_R[4];
	lds R2,_mix_gainB_R+4
	sts _volume5R,R2
	xjmp L958
L957:
	.dbline 2949
; 	else
; 	   volume5R = 0;
	clr R2
	sts _volume5R,R2
L958:
	.dbline 2951
; 	   
; 	if ((mix_channelsB_Rdata & 0x08) != 0)
	lds R2,_mix_channelsB_Rdata
	sbrs R2,3
	rjmp L960
	.dbline 2952
; 	   volume6R = mix_gainB_R[5];
	lds R2,_mix_gainB_R+5
	sts _volume6R,R2
	xjmp L961
L960:
	.dbline 2954
; 	else
; 	   volume6R = 0;
	clr R2
	sts _volume6R,R2
L961:
	.dbline 2956
; 	   
; 	if ((mix_channelsB_Rdata & 0x20) != 0)
	lds R2,_mix_channelsB_Rdata
	sbrs R2,5
	rjmp L963
	.dbline 2957
; 	   volume7R = mix_gainB_R[6];
	lds R2,_mix_gainB_R+6
	sts _volume7R,R2
	xjmp L964
L963:
	.dbline 2959
; 	else
; 	   volume7R = 0;
	clr R2
	sts _volume7R,R2
L964:
	.dbline 2961
; 	   
; 	if ((mix_channelsB_Rdata & 0x80) != 0)
	lds R2,_mix_channelsB_Rdata
	sbrs R2,7
	rjmp L966
	.dbline 2962
; 	   volume8R = mix_gainB_R[7];
	lds R2,_mix_gainB_R+7
	sts _volume8R,R2
	xjmp L967
L966:
	.dbline 2964
; 	else
; 	   volume8R = 0;
	clr R2
	sts _volume8R,R2
L967:
	.dbline 2966
; 	
; 	volume9R = 0;
	clr R2
	sts _volume9R,R2
	.dbline 2967
; 	volume10R = 0;
	sts _volume10R,R2
	.dbline 2968
; 	}
	xjmp L862
L921:
	.dbline 2969
;   else if (audio_monitor == chC){
	lds R24,_audio_monitor
	cpi R24,67
	breq X29
	xjmp L969
X29:
	.dbline 2969
	.dbline 2970
;  	if ((mix_channelsC_Ldata & 0x02) != 0)
	lds R2,_mix_channelsC_Ldata
	sbrs R2,1
	rjmp L971
	.dbline 2971
; 	   volume1L = mix_gainC[0];
	lds R2,_mix_gainC
	sts _volume1L,R2
	xjmp L972
L971:
	.dbline 2973
; 	else
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
L972:
	.dbline 2975
; 	
; 	if ((mix_channelsC_Ldata & 0x04) != 0)
	lds R2,_mix_channelsC_Ldata
	sbrs R2,2
	rjmp L973
	.dbline 2976
; 	   volume2L = mix_gainC[1];
	lds R2,_mix_gainC+1
	sts _volume2L,R2
	xjmp L974
L973:
	.dbline 2978
; 	else
; 	   volume2L = 0;
	clr R2
	sts _volume2L,R2
L974:
	.dbline 2980
; 	
; 	if ((mix_channelsC_Ldata & 0x10) != 0)
	lds R2,_mix_channelsC_Ldata
	sbrs R2,4
	rjmp L976
	.dbline 2981
; 	   volume3L = mix_gainC[2];
	lds R2,_mix_gainC+2
	sts _volume3L,R2
	xjmp L977
L976:
	.dbline 2983
; 	else
; 	   volume3L = 0;
	clr R2
	sts _volume3L,R2
L977:
	.dbline 2985
; 	   
; 	if ((mix_channelsC_Ldata & 0x40) != 0)
	lds R2,_mix_channelsC_Ldata
	sbrs R2,6
	rjmp L979
	.dbline 2986
; 	   volume4L = mix_gainC[3];
	lds R2,_mix_gainC+3
	sts _volume4L,R2
	xjmp L980
L979:
	.dbline 2988
; 	else
; 	   volume4L = 0;
	clr R2
	sts _volume4L,R2
L980:
	.dbline 2990
; 	   
; 	if ((mix_channelsC_Ldata & 0x01) != 0)
	lds R2,_mix_channelsC_Ldata
	sbrs R2,0
	rjmp L982
	.dbline 2991
; 	   volume5L = mix_gainC[4];
	lds R2,_mix_gainC+4
	sts _volume5L,R2
	xjmp L983
L982:
	.dbline 2993
; 	else
; 	   volume5L = 0;
	clr R2
	sts _volume5L,R2
L983:
	.dbline 2995
; 	   
; 	if ((mix_channelsC_Ldata & 0x08) != 0)
	lds R2,_mix_channelsC_Ldata
	sbrs R2,3
	rjmp L985
	.dbline 2996
; 	   volume6L = mix_gainC[5];
	lds R2,_mix_gainC+5
	sts _volume6L,R2
	xjmp L986
L985:
	.dbline 2998
; 	else
; 	   volume6L = 0;
	clr R2
	sts _volume6L,R2
L986:
	.dbline 3000
; 	   
; 	if ((mix_channelsC_Ldata & 0x20) != 0)
	lds R2,_mix_channelsC_Ldata
	sbrs R2,5
	rjmp L988
	.dbline 3001
; 	   volume7L = mix_gainC[6];
	lds R2,_mix_gainC+6
	sts _volume7L,R2
	xjmp L989
L988:
	.dbline 3003
; 	else
; 	   volume7L = 0;
	clr R2
	sts _volume7L,R2
L989:
	.dbline 3005
; 	   
; 	if ((mix_channelsC_Ldata & 0x80) != 0)
	lds R2,_mix_channelsC_Ldata
	sbrs R2,7
	rjmp L991
	.dbline 3006
; 	   volume8L = mix_gainC[7];
	lds R2,_mix_gainC+7
	sts _volume8L,R2
	xjmp L992
L991:
	.dbline 3008
; 	else
; 	   volume8L = 0;
	clr R2
	sts _volume8L,R2
L992:
	.dbline 3010
; 	
; 	volume9L = 0;
	clr R2
	sts _volume9L,R2
	.dbline 3011
; 	volume10L = 0;
	sts _volume10L,R2
	.dbline 3013
; 	
; 	if ((mix_channelsC_Rdata & 0x02) != 0)
	lds R2,_mix_channelsC_Rdata
	sbrs R2,1
	rjmp L994
	.dbline 3014
; 	   volume1R = mix_gainC_R[0];
	lds R2,_mix_gainC_R
	sts _volume1R,R2
	xjmp L995
L994:
	.dbline 3016
; 	else
; 	   volume1R = 0;
	clr R2
	sts _volume1R,R2
L995:
	.dbline 3018
; 	
; 	if ((mix_channelsC_Rdata & 0x04) != 0)
	lds R2,_mix_channelsC_Rdata
	sbrs R2,2
	rjmp L996
	.dbline 3019
; 	   volume2R = mix_gainC_R[1];
	lds R2,_mix_gainC_R+1
	sts _volume2R,R2
	xjmp L997
L996:
	.dbline 3021
; 	else
; 	   volume2R = 0;
	clr R2
	sts _volume2R,R2
L997:
	.dbline 3023
; 	
; 	if ((mix_channelsC_Rdata & 0x10) != 0)
	lds R2,_mix_channelsC_Rdata
	sbrs R2,4
	rjmp L999
	.dbline 3024
; 	   volume3R = mix_gainC_R[2];
	lds R2,_mix_gainC_R+2
	sts _volume3R,R2
	xjmp L1000
L999:
	.dbline 3026
; 	else
; 	   volume3R = 0;
	clr R2
	sts _volume3R,R2
L1000:
	.dbline 3028
; 	   
; 	if ((mix_channelsC_Rdata & 0x40) != 0)
	lds R2,_mix_channelsC_Rdata
	sbrs R2,6
	rjmp L1002
	.dbline 3029
; 	   volume4R = mix_gainC_R[3];
	lds R2,_mix_gainC_R+3
	sts _volume4R,R2
	xjmp L1003
L1002:
	.dbline 3031
; 	else
; 	   volume4R = 0;
	clr R2
	sts _volume4R,R2
L1003:
	.dbline 3033
; 	   
; 	if ((mix_channelsC_Rdata & 0x01) != 0)
	lds R2,_mix_channelsC_Rdata
	sbrs R2,0
	rjmp L1005
	.dbline 3034
; 	   volume5R = mix_gainC_R[4];
	lds R2,_mix_gainC_R+4
	sts _volume5R,R2
	xjmp L1006
L1005:
	.dbline 3036
; 	else
; 	   volume5R = 0;
	clr R2
	sts _volume5R,R2
L1006:
	.dbline 3038
; 	   
; 	if ((mix_channelsC_Rdata & 0x08) != 0)
	lds R2,_mix_channelsC_Rdata
	sbrs R2,3
	rjmp L1008
	.dbline 3039
; 	   volume6R = mix_gainC_R[5];
	lds R2,_mix_gainC_R+5
	sts _volume6R,R2
	xjmp L1009
L1008:
	.dbline 3041
; 	else
; 	   volume6R = 0;
	clr R2
	sts _volume6R,R2
L1009:
	.dbline 3043
; 	   
; 	if ((mix_channelsC_Rdata & 0x20) != 0)
	lds R2,_mix_channelsC_Rdata
	sbrs R2,5
	rjmp L1011
	.dbline 3044
; 	   volume7R = mix_gainC_R[6];
	lds R2,_mix_gainC_R+6
	sts _volume7R,R2
	xjmp L1012
L1011:
	.dbline 3046
; 	else
; 	   volume7R = 0;
	clr R2
	sts _volume7R,R2
L1012:
	.dbline 3048
; 	   
; 	if ((mix_channelsC_Rdata & 0x80) != 0)
	lds R2,_mix_channelsC_Rdata
	sbrs R2,7
	rjmp L1014
	.dbline 3049
; 	   volume8R = mix_gainC_R[7];
	lds R2,_mix_gainC_R+7
	sts _volume8R,R2
	xjmp L1015
L1014:
	.dbline 3051
; 	else
; 	   volume8R = 0;
	clr R2
	sts _volume8R,R2
L1015:
	.dbline 3053
; 	
; 	volume9R = 0;
	clr R2
	sts _volume9R,R2
	.dbline 3054
; 	volume10R = 0;
	sts _volume10R,R2
	.dbline 3055
; 	}
	xjmp L862
L969:
	.dbline 3056
;   else if (audio_monitor == chD){
	lds R24,_audio_monitor
	cpi R24,68
	breq X30
	xjmp L862
X30:
	.dbline 3056
	.dbline 3057
;  	if ((mix_channelsD_Ldata & 0x02) != 0)
	lds R2,_mix_channelsD_Ldata
	sbrs R2,1
	rjmp L1019
	.dbline 3058
; 	   volume1L = mix_gainD[0];
	lds R2,_mix_gainD
	sts _volume1L,R2
	xjmp L1020
L1019:
	.dbline 3060
; 	else
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
L1020:
	.dbline 3062
; 	
; 	if ((mix_channelsD_Ldata & 0x04) != 0)
	lds R2,_mix_channelsD_Ldata
	sbrs R2,2
	rjmp L1021
	.dbline 3063
; 	   volume2L = mix_gainD[1];
	lds R2,_mix_gainD+1
	sts _volume2L,R2
	xjmp L1022
L1021:
	.dbline 3065
; 	else
; 	   volume2L = 0;
	clr R2
	sts _volume2L,R2
L1022:
	.dbline 3067
; 	
; 	if ((mix_channelsD_Ldata & 0x10) != 0)
	lds R2,_mix_channelsD_Ldata
	sbrs R2,4
	rjmp L1024
	.dbline 3068
; 	   volume3L = mix_gainD[2];
	lds R2,_mix_gainD+2
	sts _volume3L,R2
	xjmp L1025
L1024:
	.dbline 3070
; 	else
; 	   volume3L = 0;
	clr R2
	sts _volume3L,R2
L1025:
	.dbline 3072
; 	   
; 	if ((mix_channelsD_Ldata & 0x40) != 0)
	lds R2,_mix_channelsD_Ldata
	sbrs R2,6
	rjmp L1027
	.dbline 3073
; 	   volume4L = mix_gainD[3];
	lds R2,_mix_gainD+3
	sts _volume4L,R2
	xjmp L1028
L1027:
	.dbline 3075
; 	else
; 	   volume4L = 0;
	clr R2
	sts _volume4L,R2
L1028:
	.dbline 3077
; 	   
; 	if ((mix_channelsD_Ldata & 0x01) != 0)
	lds R2,_mix_channelsD_Ldata
	sbrs R2,0
	rjmp L1030
	.dbline 3078
; 	   volume5L = mix_gainD[4];
	lds R2,_mix_gainD+4
	sts _volume5L,R2
	xjmp L1031
L1030:
	.dbline 3080
; 	else
; 	   volume5L = 0;
	clr R2
	sts _volume5L,R2
L1031:
	.dbline 3082
; 	   
; 	if ((mix_channelsD_Ldata & 0x08) != 0)
	lds R2,_mix_channelsD_Ldata
	sbrs R2,3
	rjmp L1033
	.dbline 3083
; 	   volume6L = mix_gainD[5];
	lds R2,_mix_gainD+5
	sts _volume6L,R2
	xjmp L1034
L1033:
	.dbline 3085
; 	else
; 	   volume6L = 0;
	clr R2
	sts _volume6L,R2
L1034:
	.dbline 3087
; 	   
; 	if ((mix_channelsD_Ldata & 0x20) != 0)
	lds R2,_mix_channelsD_Ldata
	sbrs R2,5
	rjmp L1036
	.dbline 3088
; 	   volume7L = mix_gainD[6];
	lds R2,_mix_gainD+6
	sts _volume7L,R2
	xjmp L1037
L1036:
	.dbline 3090
; 	else
; 	   volume7L = 0;
	clr R2
	sts _volume7L,R2
L1037:
	.dbline 3092
; 	   
; 	if ((mix_channelsD_Ldata & 0x80) != 0)
	lds R2,_mix_channelsD_Ldata
	sbrs R2,7
	rjmp L1039
	.dbline 3093
; 	   volume8L = mix_gainD[7];
	lds R2,_mix_gainD+7
	sts _volume8L,R2
	xjmp L1040
L1039:
	.dbline 3095
; 	else
; 	   volume8L = 0;
	clr R2
	sts _volume8L,R2
L1040:
	.dbline 3097
; 	
; 	volume9L = 0;
	clr R2
	sts _volume9L,R2
	.dbline 3098
; 	volume10L = 0;
	sts _volume10L,R2
	.dbline 3100
; 	
; 	if ((mix_channelsD_Rdata & 0x02) != 0)
	lds R2,_mix_channelsD_Rdata
	sbrs R2,1
	rjmp L1042
	.dbline 3101
; 	   volume1R = mix_gainD_R[0];
	lds R2,_mix_gainD_R
	sts _volume1R,R2
	xjmp L1043
L1042:
	.dbline 3103
; 	else
; 	   volume1R = 0;
	clr R2
	sts _volume1R,R2
L1043:
	.dbline 3105
; 	
; 	if ((mix_channelsD_Rdata & 0x04) != 0)
	lds R2,_mix_channelsD_Rdata
	sbrs R2,2
	rjmp L1044
	.dbline 3106
; 	   volume2R = mix_gainD_R[1];
	lds R2,_mix_gainD_R+1
	sts _volume2R,R2
	xjmp L1045
L1044:
	.dbline 3108
; 	else
; 	   volume2R = 0;
	clr R2
	sts _volume2R,R2
L1045:
	.dbline 3110
; 	
; 	if ((mix_channelsD_Rdata & 0x10) != 0)
	lds R2,_mix_channelsD_Rdata
	sbrs R2,4
	rjmp L1047
	.dbline 3111
; 	   volume3R = mix_gainD_R[2];
	lds R2,_mix_gainD_R+2
	sts _volume3R,R2
	xjmp L1048
L1047:
	.dbline 3113
; 	else
; 	   volume3R = 0;
	clr R2
	sts _volume3R,R2
L1048:
	.dbline 3115
; 	   
; 	if ((mix_channelsD_Rdata & 0x40) != 0)
	lds R2,_mix_channelsD_Rdata
	sbrs R2,6
	rjmp L1050
	.dbline 3116
; 	   volume4R = mix_gainD_R[3];
	lds R2,_mix_gainD_R+3
	sts _volume4R,R2
	xjmp L1051
L1050:
	.dbline 3118
; 	else
; 	   volume4R = 0;
	clr R2
	sts _volume4R,R2
L1051:
	.dbline 3120
; 	   
; 	if ((mix_channelsD_Rdata & 0x01) != 0)
	lds R2,_mix_channelsD_Rdata
	sbrs R2,0
	rjmp L1053
	.dbline 3121
; 	   volume5R = mix_gainD_R[4];
	lds R2,_mix_gainD_R+4
	sts _volume5R,R2
	xjmp L1054
L1053:
	.dbline 3123
; 	else
; 	   volume5R = 0;
	clr R2
	sts _volume5R,R2
L1054:
	.dbline 3125
; 	   
; 	if ((mix_channelsD_Rdata & 0x08) != 0)
	lds R2,_mix_channelsD_Rdata
	sbrs R2,3
	rjmp L1056
	.dbline 3126
; 	   volume6R = mix_gainD_R[5];
	lds R2,_mix_gainD_R+5
	sts _volume6R,R2
	xjmp L1057
L1056:
	.dbline 3128
; 	else
; 	   volume6R = 0;
	clr R2
	sts _volume6R,R2
L1057:
	.dbline 3130
; 	   
; 	if ((mix_channelsD_Rdata & 0x20) != 0)
	lds R2,_mix_channelsD_Rdata
	sbrs R2,5
	rjmp L1059
	.dbline 3131
; 	   volume7R = mix_gainD_R[6];
	lds R2,_mix_gainD_R+6
	sts _volume7R,R2
	xjmp L1060
L1059:
	.dbline 3133
; 	else
; 	   volume7R = 0;
	clr R2
	sts _volume7R,R2
L1060:
	.dbline 3135
; 	   
; 	if ((mix_channelsD_Rdata & 0x80) != 0)
	lds R2,_mix_channelsD_Rdata
	sbrs R2,7
	rjmp L1062
	.dbline 3136
; 	   volume8R = mix_gainD_R[7];
	lds R2,_mix_gainD_R+7
	sts _volume8R,R2
	xjmp L1063
L1062:
	.dbline 3138
; 	else
; 	   volume8R = 0;
	clr R2
	sts _volume8R,R2
L1063:
	.dbline 3140
; 	
; 	volume9R = 0;
	clr R2
	sts _volume9R,R2
	.dbline 3141
; 	volume10R = 0;
	sts _volume10R,R2
	.dbline 3142
; 	}
	.dbline 3143
;    }
	xjmp L862
L861:
	.dbline 3145
;    
;  else{
	.dbline 3146
;    mode2volume = volume_level;
	lds R2,_volume_level
	sts _mode2volume,R2
	.dbline 3147
;    if (audio_monitor == 0){		 //LoRo
	lds R2,_audio_monitor
	tst R2
	breq X31
	xjmp L1065
X31:
	.dbline 3147
	.dbline 3148
;  	if ((mode == MODE4) && (input != NO4)){
	lds R24,_mode
	cpi R24,4
	breq X32
	xjmp L1067
X32:
	lds R24,_input
	cpi R24,52
	brne X33
	xjmp L1067
X33:
	.dbline 3148
	.dbline 3149
; 	   mode_select = MODE4;
	ldi R24,4
	sts _mode_select,R24
	.dbline 3150
; 	   mode2volume = volume_level;
	lds R2,_volume_level
	sts _mode2volume,R2
	.dbline 3151
; 	   if ((mix_channelsA_Ldata & 0x02) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,1
	rjmp L1069
	.dbline 3152
; 	   	  volume1L = mix_gainA[0];
	lds R2,_mix_gainA
	sts _volume1L,R2
	xjmp L1070
L1069:
	.dbline 3154
; 	   else
; 	   	  volume1L = 0;
	clr R2
	sts _volume1L,R2
L1070:
	.dbline 3156
; 	
; 	   if ((mix_channelsA_Ldata & 0x04) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,2
	rjmp L1071
	.dbline 3157
; 	   	  volume2L = mix_gainA[1];
	lds R2,_mix_gainA+1
	sts _volume2L,R2
	xjmp L1072
L1071:
	.dbline 3159
; 	   else
; 	   	  volume2L = 0;
	clr R2
	sts _volume2L,R2
L1072:
	.dbline 3161
; 	
; 	   if ((mix_channelsA_Ldata & 0x10) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,4
	rjmp L1074
	.dbline 3162
; 	   	  volume3L = mix_gainA[2];
	lds R2,_mix_gainA+2
	sts _volume3L,R2
	xjmp L1075
L1074:
	.dbline 3164
; 	   else
; 	   	  volume3L = 0;
	clr R2
	sts _volume3L,R2
L1075:
	.dbline 3166
; 	   
; 	   if ((mix_channelsA_Ldata & 0x40) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,6
	rjmp L1077
	.dbline 3167
; 	   	  volume4L = mix_gainA[3];
	lds R2,_mix_gainA+3
	sts _volume4L,R2
	xjmp L1078
L1077:
	.dbline 3169
; 	   else
; 	   	  volume4L = 0;
	clr R2
	sts _volume4L,R2
L1078:
	.dbline 3171
; 	   
; 	   if ((mix_channelsA_Ldata & 0x01) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,0
	rjmp L1080
	.dbline 3172
; 	   	  volume5L = mix_gainA[4];
	lds R2,_mix_gainA+4
	sts _volume5L,R2
	xjmp L1081
L1080:
	.dbline 3174
; 	   else
; 	   	  volume5L = 0;
	clr R2
	sts _volume5L,R2
L1081:
	.dbline 3176
; 	   
; 	   if ((mix_channelsA_Ldata & 0x08) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,3
	rjmp L1083
	.dbline 3177
; 	   	  volume6L = mix_gainA[5];
	lds R2,_mix_gainA+5
	sts _volume6L,R2
	xjmp L1084
L1083:
	.dbline 3179
; 	   else
; 	      volume6L = 0;
	clr R2
	sts _volume6L,R2
L1084:
	.dbline 3181
; 	   
; 	   if ((mix_channelsA_Ldata & 0x20) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,5
	rjmp L1086
	.dbline 3182
; 	   	  volume7L = mix_gainA[6];
	lds R2,_mix_gainA+6
	sts _volume7L,R2
	xjmp L1087
L1086:
	.dbline 3184
; 	   else
; 	   	  volume7L = 0;
	clr R2
	sts _volume7L,R2
L1087:
	.dbline 3186
; 	   
; 	   if ((mix_channelsA_Ldata & 0x80) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,7
	rjmp L1089
	.dbline 3187
; 	   	  volume8L = mix_gainA[7];
	lds R2,_mix_gainA+7
	sts _volume8L,R2
	xjmp L1090
L1089:
	.dbline 3189
; 	   else
; 	   	  volume8L = 0;
	clr R2
	sts _volume8L,R2
L1090:
	.dbline 3191
; 	   
; 	   volume9L = 0;
	clr R2
	sts _volume9L,R2
	.dbline 3192
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3194
; 	
; 	   if ((mix_channelsA_Rdata & 0x02) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,1
	rjmp L1092
	.dbline 3195
; 	   	  volume1R = mix_gainA_R[0];
	lds R2,_mix_gainA_R
	sts _volume1R,R2
	xjmp L1093
L1092:
	.dbline 3197
; 	   else
; 	   	  volume1R = 0;
	clr R2
	sts _volume1R,R2
L1093:
	.dbline 3199
; 	
; 	   if ((mix_channelsA_Rdata & 0x04) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,2
	rjmp L1094
	.dbline 3200
; 	   	  volume2R = mix_gainA_R[1];
	lds R2,_mix_gainA_R+1
	sts _volume2R,R2
	xjmp L1095
L1094:
	.dbline 3202
; 	   else
; 	   	  volume2R = 0;
	clr R2
	sts _volume2R,R2
L1095:
	.dbline 3204
; 	
; 	   if ((mix_channelsA_Rdata & 0x10) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,4
	rjmp L1097
	.dbline 3205
; 	   	  volume3R = mix_gainA_R[2];
	lds R2,_mix_gainA_R+2
	sts _volume3R,R2
	xjmp L1098
L1097:
	.dbline 3207
; 	   else
; 	   	  volume3R = 0;
	clr R2
	sts _volume3R,R2
L1098:
	.dbline 3209
; 	   
; 	   if ((mix_channelsA_Rdata & 0x40) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,6
	rjmp L1100
	.dbline 3210
; 	   	  volume4R = mix_gainA_R[3];
	lds R2,_mix_gainA_R+3
	sts _volume4R,R2
	xjmp L1101
L1100:
	.dbline 3212
; 	   else
; 	   	  volume4R = 0;
	clr R2
	sts _volume4R,R2
L1101:
	.dbline 3214
; 	   
; 	   if ((mix_channelsA_Rdata & 0x01) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,0
	rjmp L1103
	.dbline 3215
; 	   	  volume5R = mix_gainA_R[4];
	lds R2,_mix_gainA_R+4
	sts _volume5R,R2
	xjmp L1104
L1103:
	.dbline 3217
; 	   else
; 	   	  volume5R = 0;
	clr R2
	sts _volume5R,R2
L1104:
	.dbline 3219
; 	   
; 	   if ((mix_channelsA_Rdata & 0x08) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,3
	rjmp L1106
	.dbline 3220
; 	   	  volume6R = mix_gainA_R[5];
	lds R2,_mix_gainA_R+5
	sts _volume6R,R2
	xjmp L1107
L1106:
	.dbline 3222
; 	   else
; 	   	  volume6R = 0;
	clr R2
	sts _volume6R,R2
L1107:
	.dbline 3224
; 	   
; 	   if ((mix_channelsA_Rdata & 0x20) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,5
	rjmp L1109
	.dbline 3225
; 	   	  volume7R = mix_gainA_R[6];
	lds R2,_mix_gainA_R+6
	sts _volume7R,R2
	xjmp L1110
L1109:
	.dbline 3227
; 	   else
; 	   	  volume7R = 0;
	clr R2
	sts _volume7R,R2
L1110:
	.dbline 3229
; 	   
; 	   if ((mix_channelsA_Rdata & 0x80) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,7
	rjmp L1112
	.dbline 3230
; 	   	  volume8R = mix_gainA_R[7];
	lds R2,_mix_gainA_R+7
	sts _volume8R,R2
	xjmp L1113
L1112:
	.dbline 3232
; 	   else
; 	   	  volume8R = 0;
	clr R2
	sts _volume8R,R2
L1113:
	.dbline 3234
; 	   
; 	   volume9R = 0;
	clr R2
	sts _volume9R,R2
	.dbline 3235
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3237
; 	   
; 	   monitor_individual_channels = NO;
	sts _monitor_individual_channels,R2
	.dbline 3238
; 	   }
	xjmp L1066
L1067:
	.dbline 3240
; 	
; 	else{
	.dbline 3241
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3242
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3243
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3244
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3245
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3246
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3247
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3248
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3249
; 	   volume9L = volume_level;
	lds R2,_volume_level
	sts _volume9L,R2
	.dbline 3250
; 	   volume10L = 0;
	clr R2
	sts _volume10L,R2
	.dbline 3252
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3253
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3254
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3255
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3256
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3257
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3258
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3259
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3260
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3261
; 	   volume10R = volume_level;
	lds R2,_volume_level
	sts _volume10R,R2
	.dbline 3263
; 	
; 	   monitor_individual_channels = NO;
	clr R2
	sts _monitor_individual_channels,R2
	.dbline 3264
; 	   }
	.dbline 3265
; 	}
	xjmp L1066
L1065:
	.dbline 3267
; 	
;   else if (audio_monitor == chA){
	lds R24,_audio_monitor
	cpi R24,65
	breq X34
	xjmp L1115
X34:
	.dbline 3267
	.dbline 3268
;   	if ((mode == MODE1) || (mode == MODE4))
	lds R24,_mode
	cpi R24,1
	breq L1119
	cpi R24,4
	brne L1117
L1119:
	.dbline 3269
; 	   monitor_individual_channels = YES;  // MONITOR INDIVIDUAL CHANNELS FROM PRESETS 
	ldi R24,1
	sts _monitor_individual_channels,R24
L1117:
	.dbline 3272
; 	   							   	 	   // THROUGH MONITOR OUTS. TURN OFF AES OUTS
; 										   
;  	if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	breq X35
	xjmp L1120
X35:
	.dbline 3272
	.dbline 3273
; 	   if (mode == MODE4){
	lds R24,_mode
	cpi R24,4
	brne L1122
	.dbline 3273
	.dbline 3274
; 	   	  if ((mix_channelsA_Ldata & 0x02) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,1
	rjmp L1124
	.dbline 3275
; 	   	  	 volume1L = mix_gainA[0];
	lds R2,_mix_gainA
	sts _volume1L,R2
	xjmp L1125
L1124:
	.dbline 3277
; 	   	  else
; 	   	  	 volume1L = 0;
	clr R2
	sts _volume1L,R2
L1125:
	.dbline 3279
; 	
; 	   	  if ((mix_channelsA_Rdata & 0x04) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,2
	rjmp L1126
	.dbline 3280
; 	   	     volume2R = mix_gainA_R[1];
	lds R2,_mix_gainA_R+1
	sts _volume2R,R2
	xjmp L1123
L1126:
	.dbline 3282
; 	      else
; 	   	  	 volume2R = 0;
	clr R2
	sts _volume2R,R2
	.dbline 3283
; 		  }
	xjmp L1123
L1122:
	.dbline 3285
; 	   
; 	   else{
	.dbline 3286
; 	   	  volume1L = volume_level;
	lds R2,_volume_level
	sts _volume1L,R2
	.dbline 3287
; 	   	  volume2R = volume_level;
	sts _volume2R,R2
	.dbline 3288
; 	      }
L1123:
	.dbline 3290
; 	   
; 	   volume2L = 0;
	clr R2
	sts _volume2L,R2
	.dbline 3291
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3292
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3293
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3294
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3295
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3296
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3297
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3298
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3300
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3301
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3302
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3303
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3304
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3305
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3306
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3307
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3308
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3309
; 	   }
	xjmp L1116
L1120:
	.dbline 3311
; 	
; 	else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X36
	xjmp L1129
X36:
	.dbline 3311
	.dbline 3312
; 	   if (mode == MODE4){
	lds R24,_mode
	cpi R24,4
	brne L1131
	.dbline 3312
	.dbline 3313
; 	   	  if ((mix_channelsA_Ldata & 0x02) != 0){
	lds R2,_mix_channelsA_Ldata
	sbrs R2,1
	rjmp L1133
	.dbline 3313
	.dbline 3314
; 	   	  	 volume1L = mix_gainA[0];
	lds R2,_mix_gainA
	sts _volume1L,R2
	.dbline 3315
; 			 volume1R = mix_gainA[0];
	sts _volume1R,R2
	.dbline 3316
; 			 }
	xjmp L1134
L1133:
	.dbline 3317
; 	   	  else{
	.dbline 3318
; 	   	  	 volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3319
; 			 volume1R = 0;
	sts _volume1R,R2
	.dbline 3320
; 			 }
L1134:
	.dbline 3322
; 			 
; 	   	  if ((mix_channelsA_Rdata & 0x04) != 0){
	lds R2,_mix_channelsA_Rdata
	sbrs R2,2
	rjmp L1135
	.dbline 3322
	.dbline 3323
; 	   	     volume2R = mix_gainA_R[1];
	lds R2,_mix_gainA_R+1
	sts _volume2R,R2
	.dbline 3324
; 			 volume2L = mix_gainA_R[1];
	sts _volume2L,R2
	.dbline 3325
; 			 }
	xjmp L1132
L1135:
	.dbline 3326
; 	      else{
	.dbline 3327
; 	   	  	 volume2R = 0;
	clr R2
	sts _volume2R,R2
	.dbline 3328
; 			 volume2L = 0;
	sts _volume2L,R2
	.dbline 3329
; 			 }
	.dbline 3330
; 		  }
	xjmp L1132
L1131:
	.dbline 3332
; 	   
; 	   else{
	.dbline 3333
; 	   	  if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L1139
	.dbline 3333
	.dbline 3334
; 	   	  	 volume1L = volume_level;
	mov R2,R24
	sts _volume1L,R2
	.dbline 3335
; 	   	  	 volume2L = volume_level;
	sts _volume2L,R2
	.dbline 3336
; 		  	 }
	xjmp L1140
L1139:
	.dbline 3337
; 	   	  else{
	.dbline 3338
; 	   	  	 volume1L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume1L,R24
	.dbline 3339
; 	   	  	 volume2L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume2L,R24
	.dbline 3340
; 		  	 }
L1140:
	.dbline 3342
; 	      
; 		  if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L1141
	.dbline 3342
	.dbline 3343
; 	   	  	 volume1R = volume_level;
	mov R2,R24
	sts _volume1R,R2
	.dbline 3344
; 	   	  	 volume2R = volume_level;
	sts _volume2R,R2
	.dbline 3345
; 		  	 }
	xjmp L1142
L1141:
	.dbline 3347
; 	   
; 	      else{
	.dbline 3348
; 	   	  	 volume1R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume1R,R24
	.dbline 3349
; 	   	  	 volume2R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume2R,R24
	.dbline 3350
; 		  	 }
L1142:
	.dbline 3351
; 		}
L1132:
	.dbline 3353
; 		  
; 	   volume3L = 0;
	clr R2
	sts _volume3L,R2
	.dbline 3354
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3355
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3356
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3357
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3358
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3359
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3360
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3362
; 	     
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3363
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3364
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3365
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3366
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3367
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3368
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3369
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3370
; 	   }
	xjmp L1116
L1129:
	.dbline 3372
; 	
; 	else if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	breq X37
	xjmp L1143
X37:
	.dbline 3372
	.dbline 3373
; 	   if (mode == MODE4){
	lds R24,_mode
	cpi R24,4
	brne L1145
	.dbline 3373
	.dbline 3374
; 	   	  if ((mix_channelsA_Ldata & 0x02) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,1
	rjmp L1147
	.dbline 3375
; 	   	  	 volume1L = mix_gainA[0];
	lds R2,_mix_gainA
	sts _volume1L,R2
	xjmp L1148
L1147:
	.dbline 3377
; 	   	  else
; 	   	  	 volume1L = 0;
	clr R2
	sts _volume1L,R2
L1148:
	.dbline 3379
; 	
; 	   	  if ((mix_channelsA_Rdata & 0x04) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,2
	rjmp L1149
	.dbline 3380
; 	   	  	 volume1R = mix_gainA_R[1];
	lds R2,_mix_gainA_R+1
	sts _volume1R,R2
	xjmp L1146
L1149:
	.dbline 3382
; 	      else
; 	   	  	 volume1R = 0;
	clr R2
	sts _volume1R,R2
	.dbline 3383
; 	   }
	xjmp L1146
L1145:
	.dbline 3385
; 	   
; 	   else{
	.dbline 3386
; 	     volume1L = volume_level;
	lds R2,_volume_level
	sts _volume1L,R2
	.dbline 3387
; 	   	 volume1R = volume_level;
	sts _volume1R,R2
	.dbline 3388
; 	   	 }
L1146:
	.dbline 3390
; 		 
; 	   volume2L = 0;
	clr R2
	sts _volume2L,R2
	.dbline 3391
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3392
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3393
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3394
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3395
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3396
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3397
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3398
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3400
; 	
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3401
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3402
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3403
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3404
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3405
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3406
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3407
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3408
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3409
; 	   }
	xjmp L1116
L1143:
	.dbline 3410
; 	else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	breq X38
	xjmp L1116
X38:
	.dbline 3410
	.dbline 3411
; 	   if (mode == MODE4){
	lds R24,_mode
	cpi R24,4
	brne L1154
	.dbline 3411
	.dbline 3412
; 	   	  if ((mix_channelsA_Ldata & 0x02) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,1
	rjmp L1156
	.dbline 3413
; 	   	  	 volume2L = mix_gainA[0];
	lds R2,_mix_gainA
	sts _volume2L,R2
	xjmp L1157
L1156:
	.dbline 3415
; 	   	  else
; 	   	  	 volume2L = 0;
	clr R2
	sts _volume2L,R2
L1157:
	.dbline 3417
; 	
; 	   	  if ((mix_channelsA_Rdata & 0x04) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,2
	rjmp L1158
	.dbline 3418
; 	   	  	 volume2R = mix_gainA_R[1];
	lds R2,_mix_gainA_R+1
	sts _volume2R,R2
	xjmp L1155
L1158:
	.dbline 3420
; 	      else
; 	   	  	 volume2R = 0;
	clr R2
	sts _volume2R,R2
	.dbline 3421
; 		}
	xjmp L1155
L1154:
	.dbline 3423
; 	   
; 	   else{
	.dbline 3424
; 	   	  volume2L = volume_level;
	lds R2,_volume_level
	sts _volume2L,R2
	.dbline 3425
; 	      volume2R = volume_level;
	sts _volume2R,R2
	.dbline 3426
; 	      }
L1155:
	.dbline 3428
; 	   
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3429
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3430
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3431
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3432
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3433
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3434
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3435
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3436
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3438
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3439
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3440
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3441
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3442
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3443
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3444
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3445
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3446
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3447
; 	   }
	.dbline 3448
; 	 }
	xjmp L1116
L1115:
	.dbline 3450
; 	
;   else if (audio_monitor == chB){
	lds R24,_audio_monitor
	cpi R24,66
	breq X39
	xjmp L1161
X39:
	.dbline 3450
	.dbline 3451
;  	if ((mode == MODE1) || (mode == MODE4))
	lds R24,_mode
	cpi R24,1
	breq L1165
	cpi R24,4
	brne L1163
L1165:
	.dbline 3452
; 	   monitor_individual_channels = YES;  // MONITOR INDIVIDUAL CHANNELS FROM PRESETS 
	ldi R24,1
	sts _monitor_individual_channels,R24
L1163:
	.dbline 3455
; 	   							   	 	   // THROUGH MONITOR OUTS. TURN OFF AES OUTS
; 	
; 	if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	breq X40
	xjmp L1166
X40:
	.dbline 3455
	.dbline 3456
; 	   if (mode == MODE4){
	lds R24,_mode
	cpi R24,4
	brne L1168
	.dbline 3456
	.dbline 3457
; 	   	  if ((mix_channelsA_Ldata & 0x10) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,4
	rjmp L1170
	.dbline 3458
; 	   	  	 volume3L = mix_gainA[2];
	lds R2,_mix_gainA+2
	sts _volume3L,R2
	xjmp L1171
L1170:
	.dbline 3460
; 	   	  else
; 	   	  	 volume3L = 0;
	clr R2
	sts _volume3L,R2
L1171:
	.dbline 3462
; 	
; 	   	  if ((mix_channelsA_Rdata & 0x40) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,6
	rjmp L1173
	.dbline 3463
; 	   	     volume4R = mix_gainA_R[3];
	lds R2,_mix_gainA_R+3
	sts _volume4R,R2
	xjmp L1169
L1173:
	.dbline 3465
; 	      else
; 	   	  	 volume4R = 0;
	clr R2
	sts _volume4R,R2
	.dbline 3466
; 		  }
	xjmp L1169
L1168:
	.dbline 3467
; 	   else{
	.dbline 3468
; 	     volume3L = volume_level;
	lds R2,_volume_level
	sts _volume3L,R2
	.dbline 3469
; 	     volume4R = volume_level;
	sts _volume4R,R2
	.dbline 3470
; 	     }
L1169:
	.dbline 3472
; 		 
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3473
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3474
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3475
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3476
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3477
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3478
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3479
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3480
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3482
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3483
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3484
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3485
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3486
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3487
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3488
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3489
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3490
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3491
; 	   }
	xjmp L1162
L1166:
	.dbline 3492
; 	else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X41
	xjmp L1176
X41:
	.dbline 3492
	.dbline 3493
; 	   if (mode == MODE4){
	lds R24,_mode
	cpi R24,4
	brne L1178
	.dbline 3493
	.dbline 3494
; 	   	  if ((mix_channelsA_Ldata & 0x10) != 0){
	lds R2,_mix_channelsA_Ldata
	sbrs R2,4
	rjmp L1180
	.dbline 3494
	.dbline 3495
; 	   	  	 volume3L = mix_gainA[2];
	lds R2,_mix_gainA+2
	sts _volume3L,R2
	.dbline 3496
; 			 volume3R = mix_gainA[2];
	sts _volume3R,R2
	.dbline 3497
; 			 }
	xjmp L1181
L1180:
	.dbline 3498
; 	   	  else{
	.dbline 3499
; 	   	  	 volume3L = 0;
	clr R2
	sts _volume3L,R2
	.dbline 3500
; 			 volume3R = 0;
	sts _volume3R,R2
	.dbline 3501
; 			 }
L1181:
	.dbline 3503
; 			 
; 	   	  if ((mix_channelsA_Rdata & 0x40) != 0){
	lds R2,_mix_channelsA_Rdata
	sbrs R2,6
	rjmp L1184
	.dbline 3503
	.dbline 3504
; 	   	     volume4R = mix_gainA_R[3];
	lds R2,_mix_gainA_R+3
	sts _volume4R,R2
	.dbline 3505
; 			 volume4L = mix_gainA_R[3];
	sts _volume4L,R2
	.dbline 3506
; 			 }
	xjmp L1179
L1184:
	.dbline 3507
; 	      else{
	.dbline 3508
; 	   	  	 volume4R = 0;
	clr R2
	sts _volume4R,R2
	.dbline 3509
; 			 volume4L = 0;
	sts _volume4L,R2
	.dbline 3510
; 			 }
	.dbline 3511
; 		  }
	xjmp L1179
L1178:
	.dbline 3513
; 	   
; 	   else{
	.dbline 3514
; 	     if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L1188
	.dbline 3514
	.dbline 3515
; 	   	  volume3L = volume_level;
	mov R2,R24
	sts _volume3L,R2
	.dbline 3516
; 	   	  volume4L = volume_level;
	sts _volume4L,R2
	.dbline 3517
; 		  }
	xjmp L1189
L1188:
	.dbline 3518
; 	   else{
	.dbline 3519
; 	   	  volume3L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume3L,R24
	.dbline 3520
; 	   	  volume4L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume4L,R24
	.dbline 3521
; 		  }       
L1189:
	.dbline 3522
; 	   if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L1190
	.dbline 3522
	.dbline 3523
; 	   	  volume3R = volume_level;
	mov R2,R24
	sts _volume3R,R2
	.dbline 3524
; 	   	  volume4R = volume_level;
	sts _volume4R,R2
	.dbline 3525
; 		  }
	xjmp L1191
L1190:
	.dbline 3526
; 	   else{
	.dbline 3527
; 	   	  volume3R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume3R,R24
	.dbline 3528
; 	   	  volume4R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume4R,R24
	.dbline 3529
; 		  }
L1191:
	.dbline 3530
; 	   }
L1179:
	.dbline 3532
; 	   
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3533
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3534
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3535
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3536
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3537
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3538
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3539
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3541
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3542
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3543
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3544
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3545
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3546
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3547
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3548
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3549
; 	   }
	xjmp L1162
L1176:
	.dbline 3550
; 	else if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	breq X42
	xjmp L1192
X42:
	.dbline 3550
	.dbline 3551
; 	   if (mode == MODE4){
	lds R24,_mode
	cpi R24,4
	brne L1194
	.dbline 3551
	.dbline 3552
; 	   	  if ((mix_channelsA_Ldata & 0x10) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,4
	rjmp L1196
	.dbline 3553
; 	   	  	 volume3L = mix_gainA[2];
	lds R2,_mix_gainA+2
	sts _volume3L,R2
	xjmp L1197
L1196:
	.dbline 3555
; 	   	  else
; 	   	  	 volume3L = 0;
	clr R2
	sts _volume3L,R2
L1197:
	.dbline 3557
; 	
; 	   	  if ((mix_channelsA_Rdata & 0x40) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,6
	rjmp L1199
	.dbline 3558
; 	   	  	 volume3R = mix_gainA_R[3];
	lds R2,_mix_gainA_R+3
	sts _volume3R,R2
	xjmp L1195
L1199:
	.dbline 3560
; 	      else
; 	   	  	 volume3R = 0;
	clr R2
	sts _volume3R,R2
	.dbline 3561
; 	   }
	xjmp L1195
L1194:
	.dbline 3562
; 	   else{
	.dbline 3563
; 	     volume3L = volume_level;
	lds R2,_volume_level
	sts _volume3L,R2
	.dbline 3564
; 	     volume3R = volume_level;
	sts _volume3R,R2
	.dbline 3565
; 	     }
L1195:
	.dbline 3567
; 		 
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3568
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3569
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3570
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3571
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3572
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3573
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3574
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3575
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3577
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3578
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3579
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3580
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3581
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3582
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3583
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3584
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3585
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3586
; 	   }
	xjmp L1162
L1192:
	.dbline 3587
; 	else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	breq X43
	xjmp L1162
X43:
	.dbline 3587
	.dbline 3588
; 	   if (mode == MODE4){
	lds R24,_mode
	cpi R24,4
	brne L1204
	.dbline 3588
	.dbline 3589
; 	   	  if ((mix_channelsA_Ldata & 0x10) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,4
	rjmp L1206
	.dbline 3590
; 	   	  	 volume4L = mix_gainB[2];
	lds R2,_mix_gainB+2
	sts _volume4L,R2
	xjmp L1207
L1206:
	.dbline 3592
; 	   	  else
; 	   	  	 volume4L = 0;
	clr R2
	sts _volume4L,R2
L1207:
	.dbline 3594
; 	
; 	   	  if ((mix_channelsA_Rdata & 0x40) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,6
	rjmp L1209
	.dbline 3595
; 	   	  	 volume4R = mix_gainA_R[3];
	lds R2,_mix_gainA_R+3
	sts _volume4R,R2
	xjmp L1205
L1209:
	.dbline 3597
; 	      else
; 	   	  	 volume4R = 0;
	clr R2
	sts _volume4R,R2
	.dbline 3598
; 		}
	xjmp L1205
L1204:
	.dbline 3599
; 		else{
	.dbline 3600
; 		  volume4L = volume_level;
	lds R2,_volume_level
	sts _volume4L,R2
	.dbline 3601
; 	      volume4R = volume_level;
	sts _volume4R,R2
	.dbline 3602
; 	      }
L1205:
	.dbline 3604
; 		  
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3605
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3606
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3607
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3608
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3609
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3610
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3611
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3612
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3614
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3615
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3616
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3617
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3618
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3619
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3620
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3621
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3622
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3623
; 	   }
	.dbline 3624
; 	}
	xjmp L1162
L1161:
	.dbline 3625
;   else if (audio_monitor == chC){
	lds R24,_audio_monitor
	cpi R24,67
	breq X44
	xjmp L1212
X44:
	.dbline 3625
	.dbline 3626
;  	if ((mode == MODE1) || (mode == MODE4))
	lds R24,_mode
	cpi R24,1
	breq L1216
	cpi R24,4
	brne L1214
L1216:
	.dbline 3627
; 	   monitor_individual_channels = YES;  // MONITOR INDIVIDUAL CHANNELS FROM PRESETS 
	ldi R24,1
	sts _monitor_individual_channels,R24
L1214:
	.dbline 3630
; 	   							   	 	   // THROUGH MONITOR OUTS. TURN OFF AES OUTS
; 	
; 	if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	breq X45
	xjmp L1217
X45:
	.dbline 3630
	.dbline 3631
; 	   if (mode == MODE4){
	lds R24,_mode
	cpi R24,4
	brne L1219
	.dbline 3631
	.dbline 3632
; 	   	  if ((mix_channelsA_Ldata & 0x01) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,0
	rjmp L1221
	.dbline 3633
; 	   	  	 volume5L = mix_gainA[4];
	lds R2,_mix_gainA+4
	sts _volume5L,R2
	xjmp L1222
L1221:
	.dbline 3635
; 	   	  else
; 	   	  	 volume5L = 0;
	clr R2
	sts _volume5L,R2
L1222:
	.dbline 3637
; 	
; 	   	  if ((mix_channelsA_Rdata & 0x08) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,3
	rjmp L1224
	.dbline 3638
; 	   	     volume6R = mix_gainA_R[5];
	lds R2,_mix_gainA_R+5
	sts _volume6R,R2
	xjmp L1220
L1224:
	.dbline 3640
; 	      else
; 	   	  	 volume6R = 0;
	clr R2
	sts _volume6R,R2
	.dbline 3641
; 		  }
	xjmp L1220
L1219:
	.dbline 3642
; 	   else{
	.dbline 3643
; 	   	  volume5L = volume_level;
	lds R2,_volume_level
	sts _volume5L,R2
	.dbline 3644
; 	      volume6R = volume_level;
	sts _volume6R,R2
	.dbline 3645
; 	      }
L1220:
	.dbline 3647
; 		  
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3648
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3649
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3650
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3651
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3652
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3653
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3654
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3655
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3657
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3658
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3659
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3660
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3661
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3662
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3663
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3664
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3665
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3666
; 	   }
	xjmp L1213
L1217:
	.dbline 3667
; 	else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X46
	xjmp L1227
X46:
	.dbline 3667
	.dbline 3668
; 	   if (mode == MODE4){
	lds R24,_mode
	cpi R24,4
	brne L1229
	.dbline 3668
	.dbline 3669
; 	   	  if ((mix_channelsA_Ldata & 0x01) != 0){
	lds R2,_mix_channelsA_Ldata
	sbrs R2,0
	rjmp L1231
	.dbline 3669
	.dbline 3670
; 	   	  	 volume5L = mix_gainA[2];
	lds R2,_mix_gainA+2
	sts _volume5L,R2
	.dbline 3671
; 			 volume6R = mix_gainA[2];
	sts _volume6R,R2
	.dbline 3672
; 			 }
	xjmp L1232
L1231:
	.dbline 3673
; 	   	  else{
	.dbline 3674
; 	   	  	 volume5L = 0;
	clr R2
	sts _volume5L,R2
	.dbline 3675
; 			 volume6R = 0;
	sts _volume6R,R2
	.dbline 3676
; 			 }
L1232:
	.dbline 3678
; 			 
; 	   	  if ((mix_channelsA_Rdata & 0x08) != 0){
	lds R2,_mix_channelsA_Rdata
	sbrs R2,3
	rjmp L1235
	.dbline 3678
	.dbline 3679
; 	   	     volume5R = mix_gainA_R[3];
	lds R2,_mix_gainA_R+3
	sts _volume5R,R2
	.dbline 3680
; 			 volume6L = mix_gainA_R[3];
	sts _volume6L,R2
	.dbline 3681
; 			 }
	xjmp L1230
L1235:
	.dbline 3682
; 	      else{
	.dbline 3683
; 	   	  	 volume5R = 0;
	clr R2
	sts _volume5R,R2
	.dbline 3684
; 			 volume6L = 0;
	sts _volume6L,R2
	.dbline 3685
; 			 }
	.dbline 3686
; 		  }
	xjmp L1230
L1229:
	.dbline 3687
; 	   else{
	.dbline 3688
; 	     if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L1239
	.dbline 3688
	.dbline 3689
; 	   	    volume5L = volume_level;
	mov R2,R24
	sts _volume5L,R2
	.dbline 3690
; 	   	  	volume6L = volume_level;
	sts _volume6L,R2
	.dbline 3691
; 		  	}
	xjmp L1240
L1239:
	.dbline 3692
; 	     else{
	.dbline 3693
; 	   	    volume5L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume5L,R24
	.dbline 3694
; 	   	  	volume6L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume6L,R24
	.dbline 3695
; 		  	}
L1240:
	.dbline 3696
; 	     if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L1241
	.dbline 3696
	.dbline 3697
; 	   	    volume5R = volume_level;
	mov R2,R24
	sts _volume5R,R2
	.dbline 3698
; 	   	  	volume6R = volume_level;
	sts _volume6R,R2
	.dbline 3699
; 		  	}
	xjmp L1242
L1241:
	.dbline 3700
; 	     else{
	.dbline 3701
; 	        volume5R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume5R,R24
	.dbline 3702
; 	   	  	volume6R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume6R,R24
	.dbline 3703
; 		    }
L1242:
	.dbline 3704
; 	     }
L1230:
	.dbline 3706
; 		 
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3707
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3708
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3709
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3710
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3711
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3712
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3713
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3715
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3716
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3717
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3718
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3719
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3720
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3721
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3722
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3723
; 	   }
	xjmp L1213
L1227:
	.dbline 3724
; 	else if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	breq X47
	xjmp L1243
X47:
	.dbline 3724
	.dbline 3725
; 	   if (mode == MODE4){
	lds R24,_mode
	cpi R24,4
	brne L1245
	.dbline 3725
	.dbline 3726
; 	   	  if ((mix_channelsA_Ldata & 0x01) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,0
	rjmp L1247
	.dbline 3727
; 	   	  	 volume5L = mix_gainA[4];
	lds R2,_mix_gainA+4
	sts _volume5L,R2
	xjmp L1248
L1247:
	.dbline 3729
; 	   	  else
; 	   	  	 volume5L = 0;
	clr R2
	sts _volume5L,R2
L1248:
	.dbline 3731
; 	
; 	   	  if ((mix_channelsA_Rdata & 0x08) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,3
	rjmp L1250
	.dbline 3732
; 	   	  	 volume5R = mix_gainA_R[5];
	lds R2,_mix_gainA_R+5
	sts _volume5R,R2
	xjmp L1246
L1250:
	.dbline 3734
; 	      else
; 	   	  	 volume5R = 0;
	clr R2
	sts _volume5R,R2
	.dbline 3735
; 	   }
	xjmp L1246
L1245:
	.dbline 3736
; 	   else{
	.dbline 3737
; 	     volume5L = volume_level;
	lds R2,_volume_level
	sts _volume5L,R2
	.dbline 3738
; 	     volume5R = volume_level;
	sts _volume5R,R2
	.dbline 3739
; 	   	 }
L1246:
	.dbline 3741
; 		 
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3742
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3743
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3744
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3745
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3746
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3747
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3748
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3749
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3751
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3752
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3753
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3754
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3755
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3756
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3757
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3758
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3759
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3760
; 	   }
	xjmp L1213
L1243:
	.dbline 3761
; 	else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	breq X48
	xjmp L1213
X48:
	.dbline 3761
	.dbline 3762
; 	   if (mode == MODE4){
	lds R24,_mode
	cpi R24,4
	brne L1255
	.dbline 3762
	.dbline 3763
; 	   	  if ((mix_channelsA_Ldata & 0x01) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,0
	rjmp L1257
	.dbline 3764
; 	   	  	 volume6L = mix_gainA[4];
	lds R2,_mix_gainA+4
	sts _volume6L,R2
	xjmp L1258
L1257:
	.dbline 3766
; 	   	  else
; 	   	  	 volume6L = 0;
	clr R2
	sts _volume6L,R2
L1258:
	.dbline 3768
; 	
; 	   	  if ((mix_channelsA_Rdata & 0x08) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,3
	rjmp L1260
	.dbline 3769
; 	   	  	 volume6R = mix_gainA_R[5];
	lds R2,_mix_gainA_R+5
	sts _volume6R,R2
	xjmp L1256
L1260:
	.dbline 3771
; 	      else
; 	   	  	 volume6R = 0;
	clr R2
	sts _volume6R,R2
	.dbline 3772
; 		}
	xjmp L1256
L1255:
	.dbline 3773
; 	   else{
	.dbline 3774
; 	     volume6L = volume_level;
	lds R2,_volume_level
	sts _volume6L,R2
	.dbline 3775
; 	     volume6R = volume_level;
	sts _volume6R,R2
	.dbline 3776
; 	   	 }
L1256:
	.dbline 3778
; 		 
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3779
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3780
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3781
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3782
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3783
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3784
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3785
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3786
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3788
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3789
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3790
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3791
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3792
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3793
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3794
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3795
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3796
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3797
; 	   }
	.dbline 3798
;     }
	xjmp L1213
L1212:
	.dbline 3799
;   else if (audio_monitor == chD){
	lds R24,_audio_monitor
	cpi R24,68
	breq X49
	xjmp L1263
X49:
	.dbline 3799
	.dbline 3800
;  	if ((mode == MODE1) || (mode == MODE4))
	lds R24,_mode
	cpi R24,1
	breq L1267
	cpi R24,4
	brne L1265
L1267:
	.dbline 3801
; 	   monitor_individual_channels = YES;  // MONITOR INDIVIDUAL CHANNELS FROM PRESETS 
	ldi R24,1
	sts _monitor_individual_channels,R24
L1265:
	.dbline 3804
; 	   							   	 	   // THROUGH MONITOR OUTS. TURN OFF AES OUTS
; 	
; 	if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L1268
	.dbline 3804
	.dbline 3805
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3806
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3807
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3808
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3809
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3810
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3811
; 	   volume7L = volume_level;
	lds R2,_volume_level
	sts _volume7L,R2
	.dbline 3812
; 	   volume8L = 0;
	clr R2
	sts _volume8L,R2
	.dbline 3813
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3814
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3816
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3817
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3818
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3819
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3820
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3821
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3822
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3823
; 	   volume8R = volume_level;
	lds R2,_volume_level
	sts _volume8R,R2
	.dbline 3824
; 	   volume9R = 0;
	clr R2
	sts _volume9R,R2
	.dbline 3825
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3826
; 	   }
	xjmp L1269
L1268:
	.dbline 3827
; 	else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X50
	xjmp L1270
X50:
	.dbline 3827
	.dbline 3828
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3829
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3830
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3831
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3832
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3833
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3834
; 	   if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L1272
	.dbline 3834
	.dbline 3835
; 	   	  volume7L = volume_level;
	mov R2,R24
	sts _volume7L,R2
	.dbline 3836
; 	   	  volume8L = volume_level;
	sts _volume8L,R2
	.dbline 3837
; 		  }
	xjmp L1273
L1272:
	.dbline 3838
; 	   else{
	.dbline 3839
; 	   	  volume7L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume7L,R24
	.dbline 3840
; 	   	  volume8L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume8L,R24
	.dbline 3841
; 		  }
L1273:
	.dbline 3842
; 	   volume9L = 0;
	clr R2
	sts _volume9L,R2
	.dbline 3843
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3845
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3846
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3847
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3848
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3849
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3850
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3851
; 	   if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L1274
	.dbline 3851
	.dbline 3852
; 	   	  volume7R = volume_level;
	mov R2,R24
	sts _volume7R,R2
	.dbline 3853
; 	   	  volume8R = volume_level;
	sts _volume8R,R2
	.dbline 3854
; 		  }
	xjmp L1275
L1274:
	.dbline 3855
; 	   else{
	.dbline 3856
; 	   	  volume7R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume7R,R24
	.dbline 3857
; 	   	  volume8R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume8R,R24
	.dbline 3858
; 		  }
L1275:
	.dbline 3859
; 	   volume9R = 0;
	clr R2
	sts _volume9R,R2
	.dbline 3860
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3861
; 	   }
	xjmp L1271
L1270:
	.dbline 3862
; 	else if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L1276
	.dbline 3862
	.dbline 3863
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3864
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3865
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3866
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3867
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3868
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3869
; 	   volume7L = volume_level;
	lds R2,_volume_level
	sts _volume7L,R2
	.dbline 3870
; 	   volume8L = 0;
	clr R2
	sts _volume8L,R2
	.dbline 3871
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3872
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3874
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3875
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3876
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3877
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3878
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3879
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3880
; 	   volume7R = volume_level;
	lds R2,_volume_level
	sts _volume7R,R2
	.dbline 3881
; 	   volume8R = 0;
	clr R2
	sts _volume8R,R2
	.dbline 3882
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3883
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3884
; 	   }
	xjmp L1277
L1276:
	.dbline 3885
; 	else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L1278
	.dbline 3885
	.dbline 3886
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3887
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3888
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3889
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3890
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3891
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3892
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3893
; 	   volume8L = volume_level;
	lds R2,_volume_level
	sts _volume8L,R2
	.dbline 3894
; 	   volume9L = 0;
	clr R2
	sts _volume9L,R2
	.dbline 3895
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3897
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3898
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3899
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3900
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3901
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3902
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3903
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3904
; 	   volume8R = volume_level;
	lds R2,_volume_level
	sts _volume8R,R2
	.dbline 3905
; 	   volume9R = 0;
	clr R2
	sts _volume9R,R2
	.dbline 3906
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3907
; 	   }
L1278:
L1277:
L1271:
L1269:
	.dbline 3908
; 	 }
L1263:
L1213:
L1162:
L1116:
L1066:
	.dbline 3909
;   }
L862:
	.dbline 3912
; 
;  // input selector for CAT552
;  if (mode == MODE3){
	lds R24,_mode
	cpi R24,3
	brne L1280
	.dbline 3912
	.dbline 3914
;  	//if (input == NO1)				 
;  		 altera_audio_input = 0x01;
	ldi R24,1
	sts _altera_audio_input,R24
	.dbline 3921
;  	/*else if (input == NO2)
;   		 altera_audio_input = 0x02;
;  	else if (input == NO3)
;  		 altera_audio_input = 0x04;
;  	else if (input == NO4)
;  		 altera_audio_input = 0x08;*/
; 	}
	xjmp L1281
L1280:
	.dbline 3923
;  
;  else if (mode == MODE1){
	lds R24,_mode
	cpi R24,1
	brne L1282
	.dbline 3923
	.dbline 3924
;  	if (input == NO1)				 
	lds R24,_input
	cpi R24,49
	brne L1284
	.dbline 3925
;  	   altera_audio_input = 0x01;
	ldi R24,1
	sts _altera_audio_input,R24
	xjmp L1283
L1284:
	.dbline 3926
;  	else if (input == NO2)
	lds R24,_input
	cpi R24,50
	brne L1286
	.dbline 3927
;   	   altera_audio_input = 0x02;
	ldi R24,2
	sts _altera_audio_input,R24
	xjmp L1283
L1286:
	.dbline 3928
;  	else if (input == NO3)
	lds R24,_input
	cpi R24,51
	brne L1288
	.dbline 3929
;  	   altera_audio_input = 0x04;
	ldi R24,4
	sts _altera_audio_input,R24
	xjmp L1283
L1288:
	.dbline 3930
;  	else if (input == NO4)
	lds R24,_input
	cpi R24,52
	brne L1283
	.dbline 3931
;  	   altera_audio_input = 0x08;
	ldi R24,8
	sts _altera_audio_input,R24
	.dbline 3932
; 	}
	xjmp L1283
L1282:
	.dbline 3934
;  
;  else if (mode == MODE2){
	lds R24,_mode
	cpi R24,2
	brne L1292
	.dbline 3934
	.dbline 3935
;  	altera_audio_input = 0;
	clr R2
	sts _altera_audio_input,R2
	.dbline 3944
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
	.dbline 3945
; 	}
	xjmp L1293
L1292:
	.dbline 3947
;   
;   else if (mode == MODE4){
	lds R24,_mode
	cpi R24,4
	brne L1294
	.dbline 3947
	.dbline 3948
; 	mode4_flag |= BIT2;
	lds R24,_mode4_flag
	ori R24,4
	sts _mode4_flag,R24
	.dbline 3949
; 	if (input == NO4){
	lds R24,_input
	cpi R24,52
	brne L1296
	.dbline 3949
	.dbline 3950
;  	   altera_audio_input = 0x08;
	ldi R24,8
	sts _altera_audio_input,R24
	.dbline 3951
; 	   mode4_non_input4_select &= ~BIT3;
	lds R24,_mode4_non_input4_select
	andi R24,247
	sts _mode4_non_input4_select,R24
	.dbline 3952
; 	   }
	xjmp L1297
L1296:
	.dbline 3953
; 	else{
	.dbline 3954
; 	   mode4_non_input4_select |= BIT3;
	lds R24,_mode4_non_input4_select
	ori R24,8
	sts _mode4_non_input4_select,R24
	.dbline 3955
; 	   altera_audio_input = 0;
	clr R2
	sts _altera_audio_input,R2
	.dbline 3956
; 	   RAW_bitstream_format = 255;
	ldi R24,255
	sts _RAW_bitstream_format,R24
	.dbline 3957
; 	   }
L1297:
	.dbline 3958
; 	}
L1294:
L1293:
L1283:
L1281:
	.dbline 3961
; 	
;  // SRC bypass mode
;  if (mode == MODE3){
	lds R24,_mode
	cpi R24,3
	brne L1298
	.dbline 3961
	.dbline 3962
;  	bypass4 = 0;
	clr R2
	sts _bypass4,R2
	.dbline 3963
; 	bypass3 = 0;
	sts _bypass3,R2
	.dbline 3964
; 	bypass2 = 0;
	sts _bypass2,R2
	.dbline 3965
; 	bypass1 = 0x10;
	ldi R24,16
	sts _bypass1,R24
	.dbline 3966
; 	}
	xjmp L1299
L1298:
	.dbline 3968
;  
;  else if (mode == MODE2){
	lds R24,_mode
	cpi R24,2
	brne L1300
	.dbline 3968
	.dbline 3969
;  	bypass4 = 0;
	clr R2
	sts _bypass4,R2
	.dbline 3970
; 	bypass3 = 0;
	sts _bypass3,R2
	.dbline 3971
; 	bypass2 = 0;
	sts _bypass2,R2
	.dbline 3972
; 	bypass1 = 0;
	sts _bypass1,R2
	.dbline 3973
; 	}
	xjmp L1301
L1300:
	.dbline 3975
;  
;  else if (mode == MODE1){
	lds R24,_mode
	cpi R24,1
	brne L1302
	.dbline 3975
	.dbline 3976
;  	bypass4 = 0x80;
	ldi R24,128
	sts _bypass4,R24
	.dbline 3977
; 	bypass3 = 0x40;
	ldi R24,64
	sts _bypass3,R24
	.dbline 3978
; 	bypass2 = 0x20;
	ldi R24,32
	sts _bypass2,R24
	.dbline 3979
; 	bypass1 = 0x10;
	ldi R24,16
	sts _bypass1,R24
	.dbline 3980
; 	}
	xjmp L1303
L1302:
	.dbline 3982
;  
;  else if (mode == MODE4){
	lds R24,_mode
	cpi R24,4
	brne L1304
	.dbline 3982
	.dbline 3983
;  	bypass4 = 0x80;
	ldi R24,128
	sts _bypass4,R24
	.dbline 3984
; 	bypass3 = 0;
	clr R2
	sts _bypass3,R2
	.dbline 3985
; 	bypass2 = 0;
	sts _bypass2,R2
	.dbline 3986
; 	bypass1 = 0;
	sts _bypass1,R2
	.dbline 3987
; 	}
L1304:
L1303:
L1301:
L1299:
	.dbline 3990
; 	
;  // reference selector
;  if ((reference != INTERNAL) && (ref_lock_status == LOCKED))
	lds R2,_reference
	tst R2
	breq L1306
	lds R24,_ref_lock_status
	cpi R24,1
	brne L1306
	.dbline 3991
;     altera_reference_input = RMCK5;		// RMCK = 101
	ldi R24,4
	sts _altera_reference_input,R24
	xjmp L1307
L1306:
	.dbline 3993
;  else
;  	altera_reference_input = RMCK6;		// RMCK = 110
	ldi R24,5
	sts _altera_reference_input,R24
L1307:
	.dbline 3996
;   	
;  // Pro Logic enabled
;  if (PLEenable == YES)
	lds R24,_PLEenable
	cpi R24,1
	brne L1308
	.dbline 3997
;  	PLE = 0x08;
	ldi R24,8
	sts _PLE,R24
	xjmp L1309
L1308:
	.dbline 3999
;  else
;  	PLE = 0;
	clr R2
	sts _PLE,R2
L1309:
	.dbline 4002
;  
;  // Speaker on or off
;  if (speaker == OFF)
	lds R2,_speaker
	tst R2
	brne L1310
	.dbline 4003
;  	speakerON = 0;
	clr R2
	sts _speakerON,R2
	xjmp L1311
L1310:
	.dbline 4005
;  else
;  	speakerON = 0x10;
	ldi R24,16
	sts _speakerON,R24
L1311:
	.dbline 4008
;  
;  // Outputs variable or fixed
;  if (output == FIXED){
	lds R24,_output
	cpi R24,1
	brne L1312
	.dbline 4008
	.dbline 4009
;  	output1 = FIXED_OUTPUT_GAIN;
	ldi R24,61
	sts _output1,R24
	.dbline 4010
; 	output2 = FIXED_OUTPUT_GAIN;
	sts _output2,R24
	.dbline 4011
; 	output3 = FIXED_OUTPUT_GAIN;
	sts _output3,R24
	.dbline 4012
; 	output4 = FIXED_OUTPUT_GAIN;
	sts _output4,R24
	.dbline 4013
; 	}
	xjmp L1313
L1312:
	.dbline 4014
;  else if (output == VARIABLE){
	lds R2,_output
	tst R2
	brne L1314
	.dbline 4014
	.dbline 4015
;  	if (mode != MODE4){
	lds R24,_mode
	cpi R24,4
	breq L1316
	.dbline 4015
	.dbline 4016
; 	   output1 = volume_level;
	lds R2,_volume_level
	sts _output1,R2
	.dbline 4017
;  	   output2 = volume_level;
	sts _output2,R2
	.dbline 4018
;  	   output3 = volume_level;
	sts _output3,R2
	.dbline 4019
;  	   output4 = volume_level;
	sts _output4,R2
	.dbline 4020
; 	   }
	xjmp L1317
L1316:
	.dbline 4021
; 	else{
	.dbline 4022
; 	   output1 = ext_volume_level;
	lds R2,_ext_volume_level
	sts _output1,R2
	.dbline 4023
;  	   output2 = ext_volume_level;
	sts _output2,R2
	.dbline 4024
;  	   output3 = ext_volume_level;
	sts _output3,R2
	.dbline 4025
;  	   output4 = ext_volume_level;
	sts _output4,R2
	.dbline 4026
; 	   }
L1317:
	.dbline 4027
;  	}
L1314:
L1313:
	.dbline 4030
;  
;  // Voice Over enabled
;  if (mode == MODE3){
	lds R24,_mode
	cpi R24,3
	brne L1318
	.dbline 4030
	.dbline 4031
;   	if (voiceover == YES){
	lds R24,_voiceover
	cpi R24,1
	brne L1320
	.dbline 4031
	.dbline 4033
;  	   //VoiceoverEnable = FIXED_OUTPUT_GAIN;
; 	   VoiceoverEnable = output1;
	lds R2,_output1
	sts _VoiceoverEnable,R2
	.dbline 4034
; 	   swap = 0x80;
	ldi R24,128
	sts _swap,R24
	.dbline 4036
; 	   //DimEnable = FIXED_DIM_GAIN;			//-20 right now
; 	   DimEnable = dim;			
	lds R2,_dim
	sts _DimEnable,R2
	.dbline 4037
; 	   }
	xjmp L1319
L1320:
	.dbline 4038
;  	else{		   				//voiceover disable
	.dbline 4039
;  	   VoiceoverEnable = 0;
	clr R2
	sts _VoiceoverEnable,R2
	.dbline 4040
; 	   swap = 0x80;
	ldi R24,128
	sts _swap,R24
	.dbline 4041
; 	   DimEnable = UNITY_DIM_GAIN;
	ldi R24,61
	sts _DimEnable,R24
	.dbline 4042
; 	   }
	.dbline 4043
; 	}
	xjmp L1319
L1318:
	.dbline 4044
;  else{ 			   				//voiceover disable
	.dbline 4045
;  	VoiceoverEnable = 0;
	clr R2
	sts _VoiceoverEnable,R2
	.dbline 4046
; 	swap = 0;
	sts _swap,R2
	.dbline 4047
; 	DimEnable = UNITY_DIM_GAIN;
	ldi R24,61
	sts _DimEnable,R24
	.dbline 4048
; 	}
L1319:
	.dbline 4051
; 	  
;  // monitor output selector, either L/R output or Speaker output
;  if (monitor_output == SPEAKER)
	lds R24,_monitor_output
	cpi R24,1
	brne L1322
	.dbline 4052
;  	monitor_select = 0x80;		// allow presets speaker selects to be routed to monitor outputs
	ldi R24,128
	sts _monitor_select,R24
	xjmp L1323
L1322:
	.dbline 4054
;  else
;  	monitor_select = 0;
	clr R2
	sts _monitor_select,R2
L1323:
	.dbline 4057
; 			
;  // source type selector for AES inputs
;  if (mode == MODE1){
	lds R24,_mode
	cpi R24,1
	breq X51
	xjmp L1324
X51:
	.dbline 4057
	.dbline 4058
;  	CS8416_write4(0x01,0x14); // send to address 1
	ldi R18,20
	ldi R16,1
	xcall _CS8416_write4
	.dbline 4059
; 	if (monitor_individual_channels == YES){
	lds R24,_monitor_individual_channels
	cpi R24,1
	brne L1326
	.dbline 4059
	.dbline 4060
; 	   monitor_select = 0x80;	// allow presets speaker selects to be routed to monitor outputs
	ldi R24,128
	sts _monitor_select,R24
	.dbline 4061
; 	   output1 = 0;
	clr R2
	sts _output1,R2
	.dbline 4062
;  	   output2 = 0;
	sts _output2,R2
	.dbline 4063
;  	   output3 = 0;
	sts _output3,R2
	.dbline 4064
;  	   output4 = 0;
	sts _output4,R2
	.dbline 4065
;  	   }
L1326:
	.dbline 4066
; 	if (input_type == AES75){
	lds R24,_input_type
	cpi R24,1
	brne L1328
	.dbline 4066
	.dbline 4067
;  	   altera_aes4_input = 0x0E;
	ldi R24,14
	sts _altera_aes4_input,R24
	.dbline 4068
; 	   altera_aes3_input_MSB = 0x01;
	ldi R24,1
	sts _altera_aes3_input_MSB,R24
	.dbline 4069
; 	   altera_aes3_input_LSB = 0x80;
	ldi R24,128
	sts _altera_aes3_input_LSB,R24
	.dbline 4070
; 	   altera_aes2_input = 0x28;
	ldi R24,40
	sts _altera_aes2_input,R24
	.dbline 4071
; 	   altera_aes1_input = 0x04;
	ldi R24,4
	sts _altera_aes1_input,R24
	.dbline 4072
; 	   demuxselect = 0;
	clr R2
	sts _demuxselect,R2
	.dbline 4073
; 	   demux12select = 0;
	sts _demux12select,R2
	.dbline 4074
; 	   }
	xjmp L1325
L1328:
	.dbline 4075
;     else if (input_type == AES110){
	lds R24,_input_type
	cpi R24,2
	brne L1330
	.dbline 4075
	.dbline 4076
;  	   altera_aes4_input = 0x06;
	ldi R24,6
	sts _altera_aes4_input,R24
	.dbline 4077
; 	   altera_aes3_input_MSB = 0x00;
	clr R2
	sts _altera_aes3_input_MSB,R2
	.dbline 4078
; 	   altera_aes3_input_LSB = 0x80;
	ldi R24,128
	sts _altera_aes3_input_LSB,R24
	.dbline 4079
; 	   altera_aes2_input = 0x08;
	ldi R24,8
	sts _altera_aes2_input,R24
	.dbline 4080
; 	   altera_aes1_input = 0x00;
	sts _altera_aes1_input,R2
	.dbline 4081
; 	   demuxselect = 0;
	sts _demuxselect,R2
	.dbline 4082
; 	   demux12select = 0;
	sts _demux12select,R2
	.dbline 4083
; 	   }
	xjmp L1325
L1330:
	.dbline 4084
;     else if (input_type == SDI12){
	lds R24,_input_type
	cpi R24,3
	brne L1332
	.dbline 4084
	.dbline 4085
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 4086
; 	   demux12select = 0x40;
	ldi R24,64
	sts _demux12select,R24
	.dbline 4087
; 	   altera_audio_input = 0x01;
	ldi R24,1
	sts _altera_audio_input,R24
	.dbline 4103
; 	   /*if ((input == NO1) || (input == NO2)){
; 	   	  altera_aes4_input = 0x06;	   		 //AES4
; 		  altera_aes3_input_MSB = 0x00;		 //AES3
; 		  altera_aes3_input_LSB = 0x80;		 
; 	   	  altera_aes2_input = 0x08;			 //AES2
; 		  altera_aes1_input = 0x00;			 //AES1
; 		  }
; 	   else{
; 	   	  altera_aes4_input = 0x02;			 //AES2
; 		  altera_aes3_input_MSB = 0x00;		 //AES1
; 		  altera_aes3_input_LSB = 0x00;
; 	   	  altera_aes2_input = 0x18;	   		 //AES4
; 		  altera_aes1_input = 0x02;			 //AES3
; 		  }*/
; 	   
; 	   }
	xjmp L1325
L1332:
	.dbline 4104
;     else if (input_type == SDI34){
	lds R24,_input_type
	cpi R24,4
	breq X52
	xjmp L1325
X52:
	.dbline 4104
	.dbline 4105
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 4106
; 	   demux12select = 0x40;
	ldi R24,64
	sts _demux12select,R24
	.dbline 4107
; 	   altera_audio_input = 0x01;
	ldi R24,1
	sts _altera_audio_input,R24
	.dbline 4123
; 	   /*if ((input == NO1) || (input == NO2)){
; 	   	  altera_aes4_input = 0x06;	   		 //AES4
; 		  altera_aes3_input_MSB = 0x00;		 //AES3
; 		  altera_aes3_input_LSB = 0x80;
; 	   	  altera_aes2_input = 0x08;	   		 //AES2
; 		  altera_aes1_input = 0x00;			 //AES1
; 		  }
; 	   else{
; 	   	  altera_aes4_input = 0x02;			 //AES2
; 		  altera_aes3_input_MSB = 0x00;		 //AES1
; 		  altera_aes3_input_LSB = 0x40;
; 	   	  altera_aes2_input = 0x18;	   		 //AES4
; 		  altera_aes1_input = 0x02;			 //AES3
; 		  }*/
; 	   
; 	   } 	
	.dbline 4124
; 	}
	xjmp L1325
L1324:
	.dbline 4125
;   else if (mode == MODE4){
	lds R24,_mode
	cpi R24,4
	breq X53
	xjmp L1336
X53:
	.dbline 4125
	.dbline 4126
;  	if (monitor_individual_channels == YES){
	lds R24,_monitor_individual_channels
	cpi R24,1
	brne L1338
	.dbline 4126
	.dbline 4128
; 	   //monitor_select = 0x80;	// allow presets speaker selects to be routed to monitor outputs
; 	   monitor_select = 0x00;	// allow presets speaker selects to be routed to monitor outputs
	clr R2
	sts _monitor_select,R2
	.dbline 4129
; 	   output1 = ext_volume_level;
	lds R2,_ext_volume_level
	sts _output1,R2
	.dbline 4130
;  	   output2 = ext_volume_level;
	sts _output2,R2
	.dbline 4131
;  	   output3 = ext_volume_level;
	sts _output3,R2
	.dbline 4132
;  	   output4 = ext_volume_level;
	sts _output4,R2
	.dbline 4133
;  	   if (audio_monitor == chA)
	lds R24,_audio_monitor
	cpi R24,65
	brne L1340
	.dbline 4134
; 	   	  solo_selection = CH12;
	ldi R24,1
	sts _solo_selection,R24
	xjmp L1339
L1340:
	.dbline 4135
; 	   else if (audio_monitor == chB)
	lds R24,_audio_monitor
	cpi R24,66
	brne L1342
	.dbline 4136
; 	   	  solo_selection = CH34;
	ldi R24,2
	sts _solo_selection,R24
	xjmp L1339
L1342:
	.dbline 4137
; 	   else if (audio_monitor == chC)
	lds R24,_audio_monitor
	cpi R24,67
	brne L1344
	.dbline 4138
; 	   	  solo_selection = CH56;
	ldi R24,3
	sts _solo_selection,R24
	xjmp L1339
L1344:
	.dbline 4139
; 	   else if (audio_monitor == chD)
	lds R24,_audio_monitor
	cpi R24,68
	brne L1339
	.dbline 4140
; 	   	  solo_selection = CH78;
	ldi R24,4
	sts _solo_selection,R24
	.dbline 4141
; 	   }
	xjmp L1339
L1338:
	.dbline 4143
; 	else
; 	   solo_selection = ALL_ON;
	clr R2
	sts _solo_selection,R2
L1339:
	.dbline 4145
; 	   
; 	if (input_type == AES75){
	lds R24,_input_type
	cpi R24,1
	brne L1348
	.dbline 4145
	.dbline 4153
;  	  /* if (input == NO4){
; 	   	  CS8416_write4(0x01,0x14); // send to address 1
;  		  }
; 	   else{
; 	   	  CS8416_write4(0x01,0x54); // send to address 1
;  		  }
; */
; 	   altera_aes4_input = 0x0E;
	ldi R24,14
	sts _altera_aes4_input,R24
	.dbline 4154
; 	   altera_aes3_input_MSB = 0x01;
	ldi R24,1
	sts _altera_aes3_input_MSB,R24
	.dbline 4155
; 	   altera_aes3_input_LSB = 0x80;
	ldi R24,128
	sts _altera_aes3_input_LSB,R24
	.dbline 4156
; 	   altera_aes2_input = 0x28;
	ldi R24,40
	sts _altera_aes2_input,R24
	.dbline 4157
; 	   altera_aes1_input = 0x04;
	ldi R24,4
	sts _altera_aes1_input,R24
	.dbline 4158
; 	   demuxselect = 0;
	clr R2
	sts _demuxselect,R2
	.dbline 4159
; 	   demux12select = 0;
	sts _demux12select,R2
	.dbline 4160
; 	   }
	xjmp L1337
L1348:
	.dbline 4161
;     else if (input_type == AES110){
	lds R24,_input_type
	cpi R24,2
	brne L1350
	.dbline 4161
	.dbline 4162
;  	   if (input == NO4){
	lds R24,_input
	cpi R24,52
	brne L1352
	.dbline 4162
	.dbline 4164
; 	   	  //CS8416_write4(0x04,0x80); // normal operation of CS8416 RUN=1
;  		  CS8416_write4(0x01,0x14); // send to address 1
	ldi R18,20
	ldi R16,1
	xcall _CS8416_write4
	.dbline 4165
;  		  }
	xjmp L1353
L1352:
	.dbline 4166
; 	   else{
	.dbline 4167
; 	   	  CS8416_write4(0x01,0x54); // send to address 1
	ldi R18,84
	ldi R16,1
	xcall _CS8416_write4
	.dbline 4169
;  		  //CS8416_write4(0x04,0x87); // normal operation of CS8416 RUN=1
;  		  }
L1353:
	.dbline 4171
; 	 
; 	   altera_aes4_input = 0x06;
	ldi R24,6
	sts _altera_aes4_input,R24
	.dbline 4172
; 	   altera_aes3_input_MSB = 0x00;
	clr R2
	sts _altera_aes3_input_MSB,R2
	.dbline 4173
; 	   altera_aes3_input_LSB = 0x80;
	ldi R24,128
	sts _altera_aes3_input_LSB,R24
	.dbline 4174
; 	   altera_aes2_input = 0x08;
	ldi R24,8
	sts _altera_aes2_input,R24
	.dbline 4175
; 	   altera_aes1_input = 0x00;
	sts _altera_aes1_input,R2
	.dbline 4176
; 	   demuxselect = 0;
	sts _demuxselect,R2
	.dbline 4177
; 	   demux12select = 0;
	sts _demux12select,R2
	.dbline 4178
; 	   }
	xjmp L1337
L1350:
	.dbline 4179
;     else if (input_type == SDI12){
	lds R24,_input_type
	cpi R24,3
	brne L1354
	.dbline 4179
	.dbline 4180
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 4181
; 	   demux12select = 0x40;
	ldi R24,64
	sts _demux12select,R24
	.dbline 4182
; 	   altera_audio_input = 0x01;
	ldi R24,1
	sts _altera_audio_input,R24
	.dbline 4198
; 	   /*if ((input == NO1) || (input == NO2)){
; 	   	  altera_aes4_input = 0x06;
; 	   	  altera_aes3_input_MSB = 0x00;
; 	   	  altera_aes3_input_LSB = 0x80;
; 	   	  altera_aes2_input = 0x08;
; 	   	  altera_aes1_input = 0x00;
; 	   	  }
; 	   else{
; 	   	  altera_aes4_input = 0x00;
; 	   	  altera_aes3_input_MSB = 0x00;
; 	   	  altera_aes3_input_LSB = 0x40;
; 	   	  altera_aes2_input = 0x10;
; 	   	  altera_aes1_input = 0x03;
; 	   	  }*/
; 	   
; 	   }
	xjmp L1337
L1354:
	.dbline 4199
;     else if (input_type == SDI34){
	lds R24,_input_type
	cpi R24,4
	breq X54
	xjmp L1337
X54:
	.dbline 4199
	.dbline 4200
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 4201
; 	   demux12select = 0x40;
	ldi R24,64
	sts _demux12select,R24
	.dbline 4202
; 	   altera_audio_input = 0x01;
	ldi R24,1
	sts _altera_audio_input,R24
	.dbline 4218
; 	   /*if ((input == NO1) || (input == NO2)){
; 	   	  altera_aes4_input = 0x06;
; 	   	  altera_aes3_input_MSB = 0x00;
; 	   	  altera_aes3_input_LSB = 0x80;
; 	   	  altera_aes2_input = 0x08;
; 	   	  altera_aes1_input = 0x00;
; 	   	  }
; 	   else{
; 	   	  altera_aes4_input = 0x00;
; 	   	  altera_aes3_input_MSB = 0x00;
; 	   	  altera_aes3_input_LSB = 0x40;
; 	   	  altera_aes2_input = 0x10;
; 	   	  altera_aes1_input = 0x03;
; 	   	  }*/
; 	   
; 	   } 	
	.dbline 4219
; 	}
	xjmp L1337
L1336:
	.dbline 4220
;   else if (mode == MODE2){
	lds R24,_mode
	cpi R24,2
	breq X55
	xjmp L1358
X55:
	.dbline 4220
	.dbline 4221
;  	CS8416_write4(0x01,0x14); // send to address 1
	ldi R18,20
	ldi R16,1
	xcall _CS8416_write4
	.dbline 4222
; 	if (input_type == AES75){
	lds R24,_input_type
	cpi R24,1
	brne L1360
	.dbline 4222
	.dbline 4223
;  	   altera_aes4_input = 0x0E;
	ldi R24,14
	sts _altera_aes4_input,R24
	.dbline 4224
; 	   altera_aes3_input_MSB = 0x01;
	ldi R24,1
	sts _altera_aes3_input_MSB,R24
	.dbline 4225
; 	   altera_aes3_input_LSB = 0x80;
	ldi R24,128
	sts _altera_aes3_input_LSB,R24
	.dbline 4226
; 	   altera_aes2_input = 0x28;
	ldi R24,40
	sts _altera_aes2_input,R24
	.dbline 4227
; 	   altera_aes1_input = 0x04;
	ldi R24,4
	sts _altera_aes1_input,R24
	.dbline 4228
; 	   demuxselect = 0;
	clr R2
	sts _demuxselect,R2
	.dbline 4229
; 	   demux12select = 0;
	sts _demux12select,R2
	.dbline 4230
; 	   }
	xjmp L1361
L1360:
	.dbline 4231
;     else if (input_type == AES110){
	lds R24,_input_type
	cpi R24,2
	brne L1362
	.dbline 4231
	.dbline 4232
;  	   altera_aes4_input = 0x06;
	ldi R24,6
	sts _altera_aes4_input,R24
	.dbline 4233
; 	   altera_aes3_input_MSB = 0x00;
	clr R2
	sts _altera_aes3_input_MSB,R2
	.dbline 4234
; 	   altera_aes3_input_LSB = 0x80;
	ldi R24,128
	sts _altera_aes3_input_LSB,R24
	.dbline 4235
; 	   altera_aes2_input = 0x08;
	ldi R24,8
	sts _altera_aes2_input,R24
	.dbline 4236
; 	   altera_aes1_input = 0x00;
	sts _altera_aes1_input,R2
	.dbline 4237
; 	   demuxselect = 0;
	sts _demuxselect,R2
	.dbline 4238
; 	   demux12select = 0;
	sts _demux12select,R2
	.dbline 4239
; 	   }
	xjmp L1363
L1362:
	.dbline 4240
;     else if (input_type == SDI12){
	lds R24,_input_type
	cpi R24,3
	brne L1364
	.dbline 4240
	.dbline 4241
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 4242
; 	   demux12select = 0x40;
	ldi R24,64
	sts _demux12select,R24
	.dbline 4244
; 	   //altera_audio_input = 0x01;
; 	   altera_audio_input = 0;
	clr R2
	sts _altera_audio_input,R2
	.dbline 4259
; 	   /*if ((input == NO1) || (input == NO2)){
; 	   	  altera_aes4_input = 0x06;
; 	   	  altera_aes3_input_MSB = 0x00;
; 	   	  altera_aes3_input_LSB = 0x80;
; 	   	  altera_aes2_input = 0x08;
; 	   	  altera_aes1_input = 0x00;
; 	   	  }
; 	   else{
; 	   	  altera_aes4_input = 0x00;
; 	   	  altera_aes3_input_MSB = 0x00;
; 	   	  altera_aes3_input_LSB = 0x40;
; 	   	  altera_aes2_input = 0x10;
; 	   	  altera_aes1_input = 0x03;
; 	   	  }*/
; 	   }
	xjmp L1365
L1364:
	.dbline 4260
;     else if (input_type == SDI34){
	lds R24,_input_type
	cpi R24,4
	brne L1366
	.dbline 4260
	.dbline 4261
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 4262
; 	   demux12select = 0x40;
	ldi R24,64
	sts _demux12select,R24
	.dbline 4264
; 	   //altera_audio_input = 0x01;
; 	   altera_audio_input = 0;
	clr R2
	sts _altera_audio_input,R2
	.dbline 4279
; 	   /*if ((input == NO1) || (input == NO2)){
; 	   	  altera_aes4_input = 0x06;
; 	   	  altera_aes3_input_MSB = 0x00;
; 	   	  altera_aes3_input_LSB = 0x80;
; 	   	  altera_aes2_input = 0x08;
; 	   	  altera_aes1_input = 0x00;
; 	   	  }
; 	   else{
; 	   	  altera_aes4_input = 0x00;
; 	   	  altera_aes3_input_MSB = 0x00;
; 	   	  altera_aes3_input_LSB = 0x40;
; 	   	  altera_aes2_input = 0x10;
; 	   	  altera_aes1_input = 0x03;
; 	   	  }*/
; 	   } 	
L1366:
L1365:
L1363:
L1361:
	.dbline 4280
; 	}  
L1358:
L1337:
L1325:
	.dbline -2
L860:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e ALTERA_read_write _ALTERA_read_write fV
;          index -> R20
	.even
_ALTERA_read_write::
	xcall push_gset1
	.dbline -1
	.dbline 4287
; }
; /*****************************************************************/
; // This is a multi byte write routine to the ALTERA that also reads
; // data at the same time from the ALTERA.
; 
; void ALTERA_read_write(void)
; {
	.dbline 4288
;  unsigned char index = 0;
	clr R20
	.dbline 4290
;  
;  ALTERA_FSYNCH_HIGH;
	sbi 0x15,7
	xjmp L1370
L1369:
	.dbline 4292
	.dbline 4293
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
	.dbline 4294
	inc R20
	.dbline 4295
L1370:
	.dbline 4292
;  
;  while (index < ALTERA_BUFFER){
	cpi R20,80
	brlo L1369
	.dbline -2
L1368:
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
	.dbline 4304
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
	.dbline 4305
;  unsigned char i, data_in = 0;
	clr R22
	.dbline 4307
;  
;  ALTERA_CLOCK_LOW;		  	  	  // have clock low
	cbi 0x15,6
	.dbline 4309
;  
;  for (i = 0; i < BIT_COUNTER; i++) 	  //BIT COUNTER = 8
	clr R20
	xjmp L1376
L1373:
	.dbline 4310
;  {
	.dbline 4311
;   if ((data_out & 0x80) == 0)
	sbrc R16,7
	rjmp L1377
	.dbline 4312
;   	 ALTERA_WRITE_LOW;		   	  // send 0 for data
	cbi 0x15,5
	xjmp L1378
L1377:
	.dbline 4314
;   else
;   	 ALTERA_WRITE_HIGH;			  // send 1 for data
	sbi 0x15,5
L1378:
	.dbline 4316
;   
;   data_out = data_out << 1;	 	  // left shift 1 place
	lsl R16
	.dbline 4318
;   
;   ALTERA_CLOCK_HIGH;
	sbi 0x15,6
	.dbline 4320
;   
;   data_in = data_in << 1;	 	  // left shift 1 place
	lsl R22
	.dbline 4322
;   
;   if ((DATA_READ) != 0)
	sbis 0x13,4
	rjmp L1379
	.dbline 4323
;   	 data_in |= 0x01;  	 		  // received 1 for data
	ori R22,1
	xjmp L1380
L1379:
	.dbline 4325
;   else
;   	 data_in &= ~0x01;			  // received 0 for data
	andi R22,254
L1380:
	.dbline 4327
	cbi 0x15,6
	.dbline 4329
	cbi 0x15,7
	.dbline 4331
L1374:
	.dbline 4309
	inc R20
L1376:
	.dbline 4309
	cpi R20,8
	brlo L1373
	.dbline 4333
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
L1372:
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
	.dbline 4340
; }
; /******** THIS IS THE END OF THE ALTERA SUBROUTINES *************/
; /****************************************************************/
; /*  This is the section for the SPI								*/
; /****************************************************************/
; void SPI_translation(void)
; {
	.dbline 4341
;  if (buffer_full == YES){
	lds R24,_buffer_full
	cpi R24,1
	breq X56
	xjmp L1382
X56:
	.dbline 4341
	.dbline 4342
;  	SPI_disable();
	xcall _SPI_disable
	.dbline 4344
; 	
; 	RAW_bitstream_format = BITSTREAM_FORMAT_MASK & SPI_data_buffer[0];
	lds R24,_SPI_data_buffer
	andi R24,112
	sts _RAW_bitstream_format,R24
	.dbline 4345
; 	RAW_dolby_frame_rate = DOLBY_FRAME_RATE_MASK & SPI_data_buffer[0];
	lds R24,_SPI_data_buffer
	andi R24,7
	sts _RAW_dolby_frame_rate,R24
	.dbline 4346
; 	RAW_program_configuration = PROGRAM_CONFIGURATION_MASK & SPI_data_buffer[3];
	lds R24,_SPI_data_buffer+3
	andi R24,63
	sts _RAW_program_configuration,R24
	.dbline 4347
; 	RAW_dolby_digital_data_rate = DOLBY_DATA_RATE_MASK & SPI_data_buffer[29];
	lds R24,_SPI_data_buffer+29
	andi R24,31
	sts _RAW_dolby_digital_data_rate,R24
	.dbline 4348
; 	RAW_DD_program_configuration = PROGRAM_DD_CONFIGURATION_MASK & SPI_data_buffer[13];
	lds R24,_SPI_data_buffer+13
	andi R24,224
	sts _RAW_DD_program_configuration,R24
	.dbline 4349
; 	RAW_LFE_configuration = PROGRAM_LFE_MASK & SPI_data_buffer[12];
	lds R24,_SPI_data_buffer+12
	andi R24,128
	sts _RAW_LFE_configuration,R24
	.dbline 4350
; 	RAW_dolby_samplerate = SAMPLERATE_MASK & SPI_data_buffer[3];
	lds R24,_SPI_data_buffer+3
	andi R24,192
	sts _RAW_dolby_samplerate,R24
	.dbline 4352
; 	
; 	if (ProgramNumber == NO1){
	lds R24,_ProgramNumber
	cpi R24,49
	breq X57
	xjmp L1389
X57:
	.dbline 4352
	.dbline 4353
; 	   RAW_DD_dialogue_normalization1 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[13];
	lds R24,_SPI_data_buffer+13
	andi R24,31
	sts _RAW_DD_dialogue_normalization1,R24
	.dbline 4354
; 	   RAW_dolby_bitstream_mode1 = BITSTREAM_MODE_MASK & SPI_data_buffer[12];
	lds R24,_SPI_data_buffer+12
	andi R24,112
	sts _RAW_dolby_bitstream_mode1,R24
	.dbline 4355
; 	   RAW_center_mixlevel1 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[12];
	lds R24,_SPI_data_buffer+12
	andi R24,12
	sts _RAW_center_mixlevel1,R24
	.dbline 4356
; 	   RAW_surround_mixlevel1 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[12];
	lds R24,_SPI_data_buffer+12
	andi R24,3
	sts _RAW_surround_mixlevel1,R24
	.dbline 4357
; 	   RAW_rf_overmodulation1 = RF_OVERMODULATION_MASK & SPI_data_buffer[29];
	lds R24,_SPI_data_buffer+29
	andi R24,128
	sts _RAW_rf_overmodulation1,R24
	.dbline 4358
; 	   RAW_dolby_surround_mode1 = SURROUND_MODE_MASK & SPI_data_buffer[29];
	lds R24,_SPI_data_buffer+29
	andi R24,64
	sts _RAW_dolby_surround_mode1,R24
	.dbline 4360
; 	   
; 	   RAW_begin_gain1_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[92];
	lds R24,_SPI_data_buffer+92
	andi R24,255
	sts _RAW_begin_gain1_1,R24
	.dbline 4361
; 	   RAW_begin_gain1_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[93];
	lds R24,_SPI_data_buffer+93
	andi R24,3
	sts _RAW_begin_gain1_2,R24
	.dbline 4363
; 	   
; 	   RAW_end_gain1_1 = END_GAIN_MASK1 & SPI_data_buffer[110];
	lds R24,_SPI_data_buffer+110
	andi R24,255
	sts _RAW_end_gain1_1,R24
	.dbline 4364
; 	   RAW_end_gain1_2 = END_GAIN_MASK2 & SPI_data_buffer[111];
	lds R24,_SPI_data_buffer+111
	andi R24,3
	sts _RAW_end_gain1_2,R24
	.dbline 4366
; 	   
; 	   RAW_audio_production_info1 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[28];
	lds R24,_SPI_data_buffer+28
	andi R24,1
	sts _RAW_audio_production_info1,R24
	.dbline 4367
; 	   RAW_extra_bitstream_mode1_1 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[44];
	lds R24,_SPI_data_buffer+44
	andi R24,128
	sts _RAW_extra_bitstream_mode1_1,R24
	.dbline 4368
; 	   RAW_extra_bitstream_mode2_1 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[60];
	lds R24,_SPI_data_buffer+60
	andi R24,128
	sts _RAW_extra_bitstream_mode2_1,R24
	.dbline 4370
; 	   
; 	   RAW_original_bitstream1 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[61];
	lds R24,_SPI_data_buffer+61
	andi R24,64
	sts _RAW_original_bitstream1,R24
	.dbline 4371
; 	   RAW_copyright1 = COPYRIGHT_MASK & SPI_data_buffer[61];
	lds R24,_SPI_data_buffer+61
	andi R24,32
	sts _RAW_copyright1,R24
	.dbline 4372
; 	   RAW_DC_highpass_filter1 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[61];
	lds R24,_SPI_data_buffer+61
	andi R24,16
	sts _RAW_DC_highpass_filter1,R24
	.dbline 4373
; 	   RAW_bandwidth_lowpass_filter1 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[61];
	lds R24,_SPI_data_buffer+61
	andi R24,8
	sts _RAW_bandwidth_lowpass_filter1,R24
	.dbline 4374
; 	   RAW_LFE_lowpass_filter1 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[61];
	lds R24,_SPI_data_buffer+61
	andi R24,4
	sts _RAW_LFE_lowpass_filter1,R24
	.dbline 4375
; 	   RAW_surround_3db_attn1 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[61];
	lds R24,_SPI_data_buffer+61
	andi R24,2
	sts _RAW_surround_3db_attn1,R24
	.dbline 4376
; 	   RAW_surround_90_phase_shift1 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[61];
	lds R24,_SPI_data_buffer+61
	andi R24,1
	sts _RAW_surround_90_phase_shift1,R24
	.dbline 4378
; 		  
; 	   if (RAW_extra_bitstream_mode1_1 != 0){
	lds R2,_RAW_extra_bitstream_mode1_1
	tst R2
	breq L1411
	.dbline 4378
	.dbline 4380
; 	   	  // bitstream #1 information
; 		  RAW_DD_lt_rt_surround_mix1 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[44];
	lds R24,_SPI_data_buffer+44
	andi R24,56
	sts _RAW_DD_lt_rt_surround_mix1,R24
	.dbline 4381
; 	   	  RAW_DD_lt_rt_center_mix1 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[44];
	lds R24,_SPI_data_buffer+44
	andi R24,7
	sts _RAW_DD_lt_rt_center_mix1,R24
	.dbline 4382
; 	   	  RAW_DD_stereo_downmix1 = STEREO_DOWNMIX_MASK & SPI_data_buffer[45];
	lds R24,_SPI_data_buffer+45
	andi R24,192
	sts _RAW_DD_stereo_downmix1,R24
	.dbline 4383
; 	   	  RAW_DD_lo_ro_center_mix1 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[45];
	lds R24,_SPI_data_buffer+45
	andi R24,7
	sts _RAW_DD_lo_ro_center_mix1,R24
	.dbline 4384
; 	   	  RAW_DD_lo_ro_surround_mix1 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[45];
	lds R24,_SPI_data_buffer+45
	andi R24,56
	sts _RAW_DD_lo_ro_surround_mix1,R24
	.dbline 4385
; 	   	  }
L1411:
	.dbline 4386
; 	   if (RAW_extra_bitstream_mode2_1 != 0){
	lds R2,_RAW_extra_bitstream_mode2_1
	tst R2
	breq L1418
	.dbline 4386
	.dbline 4388
; 	   	  // bitstream #2 information
; 		  RAW_dolby_surround_ex1 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[60];
	lds R24,_SPI_data_buffer+60
	andi R24,96
	sts _RAW_dolby_surround_ex1,R24
	.dbline 4389
; 	   	  RAW_dolby_headphone1 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[60];
	lds R24,_SPI_data_buffer+60
	andi R24,24
	sts _RAW_dolby_headphone1,R24
	.dbline 4390
; 	   	  RAW_ad_converter1 = AD_CONVERTER_MASK & SPI_data_buffer[60];
	lds R24,_SPI_data_buffer+60
	andi R24,4
	sts _RAW_ad_converter1,R24
	.dbline 4391
; 	   	  RAW_dynamic_range_gain_exist1 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[60];
	lds R24,_SPI_data_buffer+60
	andi R24,2
	sts _RAW_dynamic_range_gain_exist1,R24
	.dbline 4392
; 	   	  RAW_compression_gain_exist1 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[60];
	lds R24,_SPI_data_buffer+60
	andi R24,1
	sts _RAW_compression_gain_exist1,R24
	.dbline 4393
; 	   	  RAW_dynamic_range_gain1 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[77];
	lds R24,_SPI_data_buffer+77
	andi R24,255
	sts _RAW_dynamic_range_gain1,R24
	.dbline 4394
; 	   	  RAW_compression_gain1 = COMPRESSION_GAIN_MASK & SPI_data_buffer[76];
	lds R24,_SPI_data_buffer+76
	andi R24,255
	sts _RAW_compression_gain1,R24
	.dbline 4395
; 	   	  }
L1418:
	.dbline 4396
; 	   if (RAW_audio_production_info1 != 0){
	lds R2,_RAW_audio_production_info1
	tst R2
	breq L1427
	.dbline 4396
	.dbline 4398
; 	   	  // audio production information
; 		  RAW_DD_mix_level1 = MIX_LEVEL_MASK & SPI_data_buffer[28];
	lds R24,_SPI_data_buffer+28
	andi R24,62
	sts _RAW_DD_mix_level1,R24
	.dbline 4399
; 	   	  RAW_DD_room_type1 = ROOM_TYPE_MASK & SPI_data_buffer[28];
	lds R24,_SPI_data_buffer+28
	andi R24,192
	sts _RAW_DD_room_type1,R24
	.dbline 4400
; 		  }
L1427:
	.dbline 4401
; 	   }
L1389:
	.dbline 4402
; 	if (ProgramNumber == NO2){
	lds R24,_ProgramNumber
	cpi R24,50
	breq X58
	xjmp L1431
X58:
	.dbline 4402
	.dbline 4403
; 	   RAW_DD_dialogue_normalization2 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[15];
	lds R24,_SPI_data_buffer+15
	andi R24,31
	sts _RAW_DD_dialogue_normalization2,R24
	.dbline 4404
; 	   RAW_dolby_bitstream_mode2 = BITSTREAM_MODE_MASK & SPI_data_buffer[14];
	lds R24,_SPI_data_buffer+14
	andi R24,112
	sts _RAW_dolby_bitstream_mode2,R24
	.dbline 4405
; 	   RAW_center_mixlevel2 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[14];
	lds R24,_SPI_data_buffer+14
	andi R24,12
	sts _RAW_center_mixlevel2,R24
	.dbline 4406
; 	   RAW_surround_mixlevel2 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[14];
	lds R24,_SPI_data_buffer+14
	andi R24,3
	sts _RAW_surround_mixlevel2,R24
	.dbline 4407
; 	   RAW_rf_overmodulation2 = RF_OVERMODULATION_MASK & SPI_data_buffer[31];
	lds R24,_SPI_data_buffer+31
	andi R24,128
	sts _RAW_rf_overmodulation2,R24
	.dbline 4408
; 	   RAW_dolby_surround_mode2 = SURROUND_MODE_MASK & SPI_data_buffer[31];
	lds R24,_SPI_data_buffer+31
	andi R24,64
	sts _RAW_dolby_surround_mode2,R24
	.dbline 4410
; 	   	   
; 	   RAW_begin_gain2_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[94];
	lds R24,_SPI_data_buffer+94
	andi R24,255
	sts _RAW_begin_gain2_1,R24
	.dbline 4411
; 	   RAW_begin_gain2_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[95];
	lds R24,_SPI_data_buffer+95
	andi R24,3
	sts _RAW_begin_gain2_2,R24
	.dbline 4413
; 	   
; 	   RAW_end_gain2_1 = END_GAIN_MASK1 & SPI_data_buffer[112];
	lds R24,_SPI_data_buffer+112
	andi R24,255
	sts _RAW_end_gain2_1,R24
	.dbline 4414
; 	   RAW_end_gain2_2 = END_GAIN_MASK2 & SPI_data_buffer[113];
	lds R24,_SPI_data_buffer+113
	andi R24,3
	sts _RAW_end_gain2_2,R24
	.dbline 4416
; 	   
; 	   RAW_audio_production_info2 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[30];
	lds R24,_SPI_data_buffer+30
	andi R24,1
	sts _RAW_audio_production_info2,R24
	.dbline 4417
; 	   RAW_extra_bitstream_mode1_2 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[46];
	lds R24,_SPI_data_buffer+46
	andi R24,128
	sts _RAW_extra_bitstream_mode1_2,R24
	.dbline 4418
; 	   RAW_extra_bitstream_mode2_2 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[62];
	lds R24,_SPI_data_buffer+62
	andi R24,128
	sts _RAW_extra_bitstream_mode2_2,R24
	.dbline 4420
; 	   
; 	   RAW_original_bitstream2 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[63];
	lds R24,_SPI_data_buffer+63
	andi R24,64
	sts _RAW_original_bitstream2,R24
	.dbline 4421
;    	   RAW_copyright2 = COPYRIGHT_MASK & SPI_data_buffer[63];
	lds R24,_SPI_data_buffer+63
	andi R24,32
	sts _RAW_copyright2,R24
	.dbline 4422
; 	   RAW_DC_highpass_filter2 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[63];
	lds R24,_SPI_data_buffer+63
	andi R24,16
	sts _RAW_DC_highpass_filter2,R24
	.dbline 4423
; 	   RAW_bandwidth_lowpass_filter2 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[63];
	lds R24,_SPI_data_buffer+63
	andi R24,8
	sts _RAW_bandwidth_lowpass_filter2,R24
	.dbline 4424
; 	   RAW_LFE_lowpass_filter2 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[63];
	lds R24,_SPI_data_buffer+63
	andi R24,4
	sts _RAW_LFE_lowpass_filter2,R24
	.dbline 4425
; 	   RAW_surround_3db_attn2 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[63];
	lds R24,_SPI_data_buffer+63
	andi R24,2
	sts _RAW_surround_3db_attn2,R24
	.dbline 4426
; 	   RAW_surround_90_phase_shift2 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[63];
	lds R24,_SPI_data_buffer+63
	andi R24,1
	sts _RAW_surround_90_phase_shift2,R24
	.dbline 4428
; 	   
; 	   if (RAW_extra_bitstream_mode1_2 != 0){
	lds R2,_RAW_extra_bitstream_mode1_2
	tst R2
	breq L1453
	.dbline 4428
	.dbline 4430
; 	   	  // bitstream information
; 		  RAW_DD_lt_rt_surround_mix2 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[46];
	lds R24,_SPI_data_buffer+46
	andi R24,56
	sts _RAW_DD_lt_rt_surround_mix2,R24
	.dbline 4431
; 	   	  RAW_DD_lt_rt_center_mix2 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[46];
	lds R24,_SPI_data_buffer+46
	andi R24,7
	sts _RAW_DD_lt_rt_center_mix2,R24
	.dbline 4432
; 	   	  RAW_DD_stereo_downmix2 = STEREO_DOWNMIX_MASK & SPI_data_buffer[47];
	lds R24,_SPI_data_buffer+47
	andi R24,192
	sts _RAW_DD_stereo_downmix2,R24
	.dbline 4433
; 	   	  RAW_DD_lo_ro_center_mix2 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[47];
	lds R24,_SPI_data_buffer+47
	andi R24,7
	sts _RAW_DD_lo_ro_center_mix2,R24
	.dbline 4434
; 	   	  RAW_DD_lo_ro_surround_mix2 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[47];
	lds R24,_SPI_data_buffer+47
	andi R24,56
	sts _RAW_DD_lo_ro_surround_mix2,R24
	.dbline 4435
; 	   	  }
L1453:
	.dbline 4436
; 	   if (RAW_extra_bitstream_mode2_2 != 0){
	lds R2,_RAW_extra_bitstream_mode2_2
	tst R2
	breq L1460
	.dbline 4436
	.dbline 4438
; 	   	  // bitstream #2 information
; 		  RAW_dolby_surround_ex2 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[62];
	lds R24,_SPI_data_buffer+62
	andi R24,96
	sts _RAW_dolby_surround_ex2,R24
	.dbline 4439
; 	   	  RAW_dolby_headphone2 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[62];
	lds R24,_SPI_data_buffer+62
	andi R24,24
	sts _RAW_dolby_headphone2,R24
	.dbline 4440
; 	   	  RAW_ad_converter2 = AD_CONVERTER_MASK & SPI_data_buffer[62];
	lds R24,_SPI_data_buffer+62
	andi R24,4
	sts _RAW_ad_converter2,R24
	.dbline 4441
; 	   	  RAW_dynamic_range_gain_exist2 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[62];
	lds R24,_SPI_data_buffer+62
	andi R24,2
	sts _RAW_dynamic_range_gain_exist2,R24
	.dbline 4442
; 	   	  RAW_compression_gain_exist2 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[62];
	lds R24,_SPI_data_buffer+62
	andi R24,1
	sts _RAW_compression_gain_exist2,R24
	.dbline 4443
; 	   	  RAW_dynamic_range_gain2 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[79];
	lds R24,_SPI_data_buffer+79
	andi R24,255
	sts _RAW_dynamic_range_gain2,R24
	.dbline 4444
; 	   	  RAW_compression_gain2 = COMPRESSION_GAIN_MASK & SPI_data_buffer[78];
	lds R24,_SPI_data_buffer+78
	andi R24,255
	sts _RAW_compression_gain2,R24
	.dbline 4445
; 	   	  }
L1460:
	.dbline 4446
; 	   if (RAW_audio_production_info2 != 0){
	lds R2,_RAW_audio_production_info2
	tst R2
	breq L1469
	.dbline 4446
	.dbline 4448
; 	   	  // audio production information
; 		  RAW_DD_mix_level2 = MIX_LEVEL_MASK & SPI_data_buffer[30];
	lds R24,_SPI_data_buffer+30
	andi R24,62
	sts _RAW_DD_mix_level2,R24
	.dbline 4449
; 	   	  RAW_DD_room_type2 = ROOM_TYPE_MASK & SPI_data_buffer[30];
	lds R24,_SPI_data_buffer+30
	andi R24,192
	sts _RAW_DD_room_type2,R24
	.dbline 4450
; 	   	  }
L1469:
	.dbline 4451
; 	   }
L1431:
	.dbline 4452
; 	if (ProgramNumber == NO3){
	lds R24,_ProgramNumber
	cpi R24,51
	breq X59
	xjmp L1473
X59:
	.dbline 4452
	.dbline 4453
; 	   RAW_DD_dialogue_normalization3 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[17];
	lds R24,_SPI_data_buffer+17
	andi R24,31
	sts _RAW_DD_dialogue_normalization3,R24
	.dbline 4454
; 	   RAW_dolby_bitstream_mode3 = BITSTREAM_MODE_MASK & SPI_data_buffer[16];
	lds R24,_SPI_data_buffer+16
	andi R24,112
	sts _RAW_dolby_bitstream_mode3,R24
	.dbline 4455
; 	   RAW_center_mixlevel3 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[16];
	lds R24,_SPI_data_buffer+16
	andi R24,12
	sts _RAW_center_mixlevel3,R24
	.dbline 4456
; 	   RAW_surround_mixlevel3 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[16];
	lds R24,_SPI_data_buffer+16
	andi R24,3
	sts _RAW_surround_mixlevel3,R24
	.dbline 4457
; 	   RAW_rf_overmodulation3 = RF_OVERMODULATION_MASK & SPI_data_buffer[33];
	lds R24,_SPI_data_buffer+33
	andi R24,128
	sts _RAW_rf_overmodulation3,R24
	.dbline 4458
; 	   RAW_dolby_surround_mode3 = SURROUND_MODE_MASK & SPI_data_buffer[33];
	lds R24,_SPI_data_buffer+33
	andi R24,64
	sts _RAW_dolby_surround_mode3,R24
	.dbline 4460
; 	   
; 	   RAW_begin_gain3_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[96];
	lds R24,_SPI_data_buffer+96
	andi R24,255
	sts _RAW_begin_gain3_1,R24
	.dbline 4461
; 	   RAW_begin_gain3_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[97];
	lds R24,_SPI_data_buffer+97
	andi R24,3
	sts _RAW_begin_gain3_2,R24
	.dbline 4463
; 	   
; 	   RAW_end_gain3_1 = END_GAIN_MASK1 & SPI_data_buffer[114];
	lds R24,_SPI_data_buffer+114
	andi R24,255
	sts _RAW_end_gain3_1,R24
	.dbline 4464
; 	   RAW_end_gain3_2 = END_GAIN_MASK2 & SPI_data_buffer[115];
	lds R24,_SPI_data_buffer+115
	andi R24,3
	sts _RAW_end_gain3_2,R24
	.dbline 4466
; 	   
; 	   RAW_audio_production_info3 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[32];
	lds R24,_SPI_data_buffer+32
	andi R24,1
	sts _RAW_audio_production_info3,R24
	.dbline 4467
; 	   RAW_extra_bitstream_mode1_3 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[48];
	lds R24,_SPI_data_buffer+48
	andi R24,128
	sts _RAW_extra_bitstream_mode1_3,R24
	.dbline 4468
; 	   RAW_extra_bitstream_mode2_3 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[64];
	lds R24,_SPI_data_buffer+64
	andi R24,128
	sts _RAW_extra_bitstream_mode2_3,R24
	.dbline 4470
; 	   
; 	   RAW_original_bitstream3 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[65];
	lds R24,_SPI_data_buffer+65
	andi R24,64
	sts _RAW_original_bitstream3,R24
	.dbline 4471
; 	   RAW_copyright3 = COPYRIGHT_MASK & SPI_data_buffer[65];
	lds R24,_SPI_data_buffer+65
	andi R24,32
	sts _RAW_copyright3,R24
	.dbline 4472
; 	   RAW_DC_highpass_filter3 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[65];
	lds R24,_SPI_data_buffer+65
	andi R24,16
	sts _RAW_DC_highpass_filter3,R24
	.dbline 4473
; 	   RAW_bandwidth_lowpass_filter3 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[65];
	lds R24,_SPI_data_buffer+65
	andi R24,8
	sts _RAW_bandwidth_lowpass_filter3,R24
	.dbline 4474
; 	   RAW_LFE_lowpass_filter3 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[65];
	lds R24,_SPI_data_buffer+65
	andi R24,4
	sts _RAW_LFE_lowpass_filter3,R24
	.dbline 4475
; 	   RAW_surround_3db_attn3 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[65];
	lds R24,_SPI_data_buffer+65
	andi R24,2
	sts _RAW_surround_3db_attn3,R24
	.dbline 4476
; 	   RAW_surround_90_phase_shift3 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[65];
	lds R24,_SPI_data_buffer+65
	andi R24,1
	sts _RAW_surround_90_phase_shift3,R24
	.dbline 4479
; 		  
; 	   
; 	   if (RAW_extra_bitstream_mode1_3 != 0){
	lds R2,_RAW_extra_bitstream_mode1_3
	tst R2
	breq L1495
	.dbline 4479
	.dbline 4481
; 	   	  // bitstream information
; 		  RAW_DD_lt_rt_surround_mix3 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[48];
	lds R24,_SPI_data_buffer+48
	andi R24,56
	sts _RAW_DD_lt_rt_surround_mix3,R24
	.dbline 4482
; 	   	  RAW_DD_lt_rt_center_mix3 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[48];
	lds R24,_SPI_data_buffer+48
	andi R24,7
	sts _RAW_DD_lt_rt_center_mix3,R24
	.dbline 4483
; 	   	  RAW_DD_stereo_downmix3 = STEREO_DOWNMIX_MASK & SPI_data_buffer[49];
	lds R24,_SPI_data_buffer+49
	andi R24,192
	sts _RAW_DD_stereo_downmix3,R24
	.dbline 4484
; 	   	  RAW_DD_lo_ro_center_mix3 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[49];
	lds R24,_SPI_data_buffer+49
	andi R24,7
	sts _RAW_DD_lo_ro_center_mix3,R24
	.dbline 4485
; 	   	  RAW_DD_lo_ro_surround_mix3 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[49];
	lds R24,_SPI_data_buffer+49
	andi R24,56
	sts _RAW_DD_lo_ro_surround_mix3,R24
	.dbline 4486
; 	   	  }
L1495:
	.dbline 4487
; 	   if (RAW_extra_bitstream_mode2_3 != 0){
	lds R2,_RAW_extra_bitstream_mode2_3
	tst R2
	breq L1502
	.dbline 4487
	.dbline 4489
; 	   	  // bitstream #2 information
; 		  RAW_dolby_surround_ex3 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[64];
	lds R24,_SPI_data_buffer+64
	andi R24,96
	sts _RAW_dolby_surround_ex3,R24
	.dbline 4490
; 	   	  RAW_dolby_headphone3 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[64];
	lds R24,_SPI_data_buffer+64
	andi R24,24
	sts _RAW_dolby_headphone3,R24
	.dbline 4491
; 	   	  RAW_ad_converter3 = AD_CONVERTER_MASK & SPI_data_buffer[64];
	lds R24,_SPI_data_buffer+64
	andi R24,4
	sts _RAW_ad_converter3,R24
	.dbline 4492
; 	   	  RAW_dynamic_range_gain_exist3 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[64];
	lds R24,_SPI_data_buffer+64
	andi R24,2
	sts _RAW_dynamic_range_gain_exist3,R24
	.dbline 4493
; 	   	  RAW_compression_gain_exist3 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[64];
	lds R24,_SPI_data_buffer+64
	andi R24,1
	sts _RAW_compression_gain_exist3,R24
	.dbline 4494
; 	   	  RAW_dynamic_range_gain3 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[81];
	lds R24,_SPI_data_buffer+81
	andi R24,255
	sts _RAW_dynamic_range_gain3,R24
	.dbline 4495
; 	   	  RAW_compression_gain3 = COMPRESSION_GAIN_MASK & SPI_data_buffer[80];
	lds R24,_SPI_data_buffer+80
	andi R24,255
	sts _RAW_compression_gain3,R24
	.dbline 4496
; 	   	  }
L1502:
	.dbline 4497
; 	   if (RAW_audio_production_info3 != 0){
	lds R2,_RAW_audio_production_info3
	tst R2
	breq L1511
	.dbline 4497
	.dbline 4499
; 	   	  // audio production information
; 		  RAW_DD_mix_level3 = MIX_LEVEL_MASK & SPI_data_buffer[32];
	lds R24,_SPI_data_buffer+32
	andi R24,62
	sts _RAW_DD_mix_level3,R24
	.dbline 4500
; 	   	  RAW_DD_room_type3 = ROOM_TYPE_MASK & SPI_data_buffer[32];
	lds R24,_SPI_data_buffer+32
	andi R24,192
	sts _RAW_DD_room_type3,R24
	.dbline 4501
; 	   	  }
L1511:
	.dbline 4502
; 	   }
L1473:
	.dbline 4503
; 	if (ProgramNumber == NO4){
	lds R24,_ProgramNumber
	cpi R24,52
	breq X60
	xjmp L1515
X60:
	.dbline 4503
	.dbline 4504
; 	   RAW_DD_dialogue_normalization4 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[19];
	lds R24,_SPI_data_buffer+19
	andi R24,31
	sts _RAW_DD_dialogue_normalization4,R24
	.dbline 4505
; 	   RAW_dolby_bitstream_mode4 = BITSTREAM_MODE_MASK & SPI_data_buffer[18];
	lds R24,_SPI_data_buffer+18
	andi R24,112
	sts _RAW_dolby_bitstream_mode4,R24
	.dbline 4506
; 	   RAW_center_mixlevel4 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[18];
	lds R24,_SPI_data_buffer+18
	andi R24,12
	sts _RAW_center_mixlevel4,R24
	.dbline 4507
; 	   RAW_surround_mixlevel4 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[18];
	lds R24,_SPI_data_buffer+18
	andi R24,3
	sts _RAW_surround_mixlevel4,R24
	.dbline 4508
; 	   RAW_rf_overmodulation4 = RF_OVERMODULATION_MASK & SPI_data_buffer[35];
	lds R24,_SPI_data_buffer+35
	andi R24,128
	sts _RAW_rf_overmodulation4,R24
	.dbline 4509
; 	   RAW_dolby_surround_mode4 = SURROUND_MODE_MASK & SPI_data_buffer[35];
	lds R24,_SPI_data_buffer+35
	andi R24,64
	sts _RAW_dolby_surround_mode4,R24
	.dbline 4511
; 	    
; 	   RAW_begin_gain4_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[98];
	lds R24,_SPI_data_buffer+98
	andi R24,255
	sts _RAW_begin_gain4_1,R24
	.dbline 4512
; 	   RAW_begin_gain4_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[99];
	lds R24,_SPI_data_buffer+99
	andi R24,3
	sts _RAW_begin_gain4_2,R24
	.dbline 4514
; 	   
; 	   RAW_end_gain4_1 = END_GAIN_MASK1 & SPI_data_buffer[116];
	lds R24,_SPI_data_buffer+116
	andi R24,255
	sts _RAW_end_gain4_1,R24
	.dbline 4515
; 	   RAW_end_gain4_2 = END_GAIN_MASK2 & SPI_data_buffer[117];
	lds R24,_SPI_data_buffer+117
	andi R24,3
	sts _RAW_end_gain4_2,R24
	.dbline 4517
; 	   
; 	   RAW_extra_bitstream_mode1_4 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[50];
	lds R24,_SPI_data_buffer+50
	andi R24,128
	sts _RAW_extra_bitstream_mode1_4,R24
	.dbline 4518
; 	   RAW_extra_bitstream_mode2_4 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[66];
	lds R24,_SPI_data_buffer+66
	andi R24,128
	sts _RAW_extra_bitstream_mode2_4,R24
	.dbline 4519
; 	   RAW_audio_production_info4 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[34];
	lds R24,_SPI_data_buffer+34
	andi R24,1
	sts _RAW_audio_production_info4,R24
	.dbline 4521
;   
;    	   RAW_original_bitstream4 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[67];
	lds R24,_SPI_data_buffer+67
	andi R24,64
	sts _RAW_original_bitstream4,R24
	.dbline 4522
; 	   RAW_copyright4 = COPYRIGHT_MASK & SPI_data_buffer[67];
	lds R24,_SPI_data_buffer+67
	andi R24,32
	sts _RAW_copyright4,R24
	.dbline 4523
; 	   RAW_DC_highpass_filter4 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[67];
	lds R24,_SPI_data_buffer+67
	andi R24,16
	sts _RAW_DC_highpass_filter4,R24
	.dbline 4524
; 	   RAW_bandwidth_lowpass_filter4 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[67];
	lds R24,_SPI_data_buffer+67
	andi R24,8
	sts _RAW_bandwidth_lowpass_filter4,R24
	.dbline 4525
; 	   RAW_LFE_lowpass_filter4 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[67];
	lds R24,_SPI_data_buffer+67
	andi R24,4
	sts _RAW_LFE_lowpass_filter4,R24
	.dbline 4526
; 	   RAW_surround_3db_attn4 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[67];
	lds R24,_SPI_data_buffer+67
	andi R24,2
	sts _RAW_surround_3db_attn4,R24
	.dbline 4527
; 	   RAW_surround_90_phase_shift4 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[67];
	lds R24,_SPI_data_buffer+67
	andi R24,1
	sts _RAW_surround_90_phase_shift4,R24
	.dbline 4529
; 	   	  
; 	   if (RAW_extra_bitstream_mode1_4 != 0){
	lds R2,_RAW_extra_bitstream_mode1_4
	tst R2
	breq L1537
	.dbline 4529
	.dbline 4531
; 	   	  // bitstream information
; 		  RAW_DD_lt_rt_surround_mix4 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[50];
	lds R24,_SPI_data_buffer+50
	andi R24,56
	sts _RAW_DD_lt_rt_surround_mix4,R24
	.dbline 4532
; 	   	  RAW_DD_lt_rt_center_mix4 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[50];
	lds R24,_SPI_data_buffer+50
	andi R24,7
	sts _RAW_DD_lt_rt_center_mix4,R24
	.dbline 4533
; 	   	  RAW_DD_stereo_downmix4 = STEREO_DOWNMIX_MASK & SPI_data_buffer[51];
	lds R24,_SPI_data_buffer+51
	andi R24,192
	sts _RAW_DD_stereo_downmix4,R24
	.dbline 4534
; 	   	  RAW_DD_lo_ro_center_mix4 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[51];
	lds R24,_SPI_data_buffer+51
	andi R24,7
	sts _RAW_DD_lo_ro_center_mix4,R24
	.dbline 4535
; 	   	  RAW_DD_lo_ro_surround_mix4 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[51];
	lds R24,_SPI_data_buffer+51
	andi R24,56
	sts _RAW_DD_lo_ro_surround_mix4,R24
	.dbline 4536
; 	   	  }
L1537:
	.dbline 4537
; 	   if (RAW_extra_bitstream_mode2_4 != 0){
	lds R2,_RAW_extra_bitstream_mode2_4
	tst R2
	breq L1544
	.dbline 4537
	.dbline 4539
; 	   	  // bitstream #2 information
; 		  RAW_dolby_surround_ex4 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[66];
	lds R24,_SPI_data_buffer+66
	andi R24,96
	sts _RAW_dolby_surround_ex4,R24
	.dbline 4540
; 	   	  RAW_dolby_headphone4 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[66];
	lds R24,_SPI_data_buffer+66
	andi R24,24
	sts _RAW_dolby_headphone4,R24
	.dbline 4541
; 	   	  RAW_ad_converter4 = AD_CONVERTER_MASK & SPI_data_buffer[66];
	lds R24,_SPI_data_buffer+66
	andi R24,4
	sts _RAW_ad_converter4,R24
	.dbline 4542
; 	   	  RAW_dynamic_range_gain_exist4 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[66];
	lds R24,_SPI_data_buffer+66
	andi R24,2
	sts _RAW_dynamic_range_gain_exist4,R24
	.dbline 4543
; 	   	  RAW_compression_gain_exist4 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[66];
	lds R24,_SPI_data_buffer+66
	andi R24,1
	sts _RAW_compression_gain_exist4,R24
	.dbline 4544
; 	   	  RAW_dynamic_range_gain4 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[83];
	lds R24,_SPI_data_buffer+83
	andi R24,255
	sts _RAW_dynamic_range_gain4,R24
	.dbline 4545
; 	   	  RAW_compression_gain4 = COMPRESSION_GAIN_MASK & SPI_data_buffer[82];
	lds R24,_SPI_data_buffer+82
	andi R24,255
	sts _RAW_compression_gain4,R24
	.dbline 4546
; 	   	  }
L1544:
	.dbline 4547
; 	   if (RAW_audio_production_info4 != 0){
	lds R2,_RAW_audio_production_info4
	tst R2
	breq L1553
	.dbline 4547
	.dbline 4549
; 	   	  // audio production information
; 		  RAW_DD_mix_level4 = MIX_LEVEL_MASK & SPI_data_buffer[34];
	lds R24,_SPI_data_buffer+34
	andi R24,62
	sts _RAW_DD_mix_level4,R24
	.dbline 4550
; 	   	  RAW_DD_room_type4 = ROOM_TYPE_MASK & SPI_data_buffer[34];
	lds R24,_SPI_data_buffer+34
	andi R24,192
	sts _RAW_DD_room_type4,R24
	.dbline 4551
; 	   	  }
L1553:
	.dbline 4552
; 	   }
L1515:
	.dbline 4553
; 	if (ProgramNumber == NO5){
	lds R24,_ProgramNumber
	cpi R24,53
	breq X61
	xjmp L1557
X61:
	.dbline 4553
	.dbline 4554
; 	   RAW_DD_dialogue_normalization5 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[21];
	lds R24,_SPI_data_buffer+21
	andi R24,31
	sts _RAW_DD_dialogue_normalization5,R24
	.dbline 4555
; 	   RAW_dolby_bitstream_mode5 = BITSTREAM_MODE_MASK & SPI_data_buffer[20];
	lds R24,_SPI_data_buffer+20
	andi R24,112
	sts _RAW_dolby_bitstream_mode5,R24
	.dbline 4556
; 	   RAW_center_mixlevel5 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[20];
	lds R24,_SPI_data_buffer+20
	andi R24,12
	sts _RAW_center_mixlevel5,R24
	.dbline 4557
; 	   RAW_surround_mixlevel5 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[20];
	lds R24,_SPI_data_buffer+20
	andi R24,3
	sts _RAW_surround_mixlevel5,R24
	.dbline 4558
; 	   RAW_rf_overmodulation5 = RF_OVERMODULATION_MASK & SPI_data_buffer[37];
	lds R24,_SPI_data_buffer+37
	andi R24,128
	sts _RAW_rf_overmodulation5,R24
	.dbline 4559
; 	   RAW_dolby_surround_mode5 = SURROUND_MODE_MASK & SPI_data_buffer[37];
	lds R24,_SPI_data_buffer+37
	andi R24,64
	sts _RAW_dolby_surround_mode5,R24
	.dbline 4561
; 	   
; 	   RAW_begin_gain5_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[100];
	lds R24,_SPI_data_buffer+100
	andi R24,255
	sts _RAW_begin_gain5_1,R24
	.dbline 4562
; 	   RAW_begin_gain5_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[101];
	lds R24,_SPI_data_buffer+101
	andi R24,3
	sts _RAW_begin_gain5_2,R24
	.dbline 4564
; 	   
; 	   RAW_end_gain5_1 = END_GAIN_MASK1 & SPI_data_buffer[118];
	lds R24,_SPI_data_buffer+118
	andi R24,255
	sts _RAW_end_gain5_1,R24
	.dbline 4565
; 	   RAW_end_gain5_2 = END_GAIN_MASK2 & SPI_data_buffer[119];
	lds R24,_SPI_data_buffer+119
	andi R24,3
	sts _RAW_end_gain5_2,R24
	.dbline 4567
; 	   
; 	   RAW_audio_production_info5 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[36];
	lds R24,_SPI_data_buffer+36
	andi R24,1
	sts _RAW_audio_production_info5,R24
	.dbline 4568
; 	   RAW_extra_bitstream_mode1_5 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[52];
	lds R24,_SPI_data_buffer+52
	andi R24,128
	sts _RAW_extra_bitstream_mode1_5,R24
	.dbline 4569
; 	   RAW_extra_bitstream_mode2_5 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[68];
	lds R24,_SPI_data_buffer+68
	andi R24,128
	sts _RAW_extra_bitstream_mode2_5,R24
	.dbline 4571
; 	   
; 	   RAW_original_bitstream5 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[69];
	lds R24,_SPI_data_buffer+69
	andi R24,64
	sts _RAW_original_bitstream5,R24
	.dbline 4572
; 	   RAW_copyright5 = COPYRIGHT_MASK & SPI_data_buffer[69];
	lds R24,_SPI_data_buffer+69
	andi R24,32
	sts _RAW_copyright5,R24
	.dbline 4573
; 	   RAW_DC_highpass_filter5 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[69];
	lds R24,_SPI_data_buffer+69
	andi R24,16
	sts _RAW_DC_highpass_filter5,R24
	.dbline 4574
; 	   RAW_bandwidth_lowpass_filter5 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[69];
	lds R24,_SPI_data_buffer+69
	andi R24,8
	sts _RAW_bandwidth_lowpass_filter5,R24
	.dbline 4575
; 	   RAW_LFE_lowpass_filter5 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[69];
	lds R24,_SPI_data_buffer+69
	andi R24,4
	sts _RAW_LFE_lowpass_filter5,R24
	.dbline 4576
; 	   RAW_surround_3db_attn5 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[69];
	lds R24,_SPI_data_buffer+69
	andi R24,2
	sts _RAW_surround_3db_attn5,R24
	.dbline 4577
; 	   RAW_surround_90_phase_shift5 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[69];
	lds R24,_SPI_data_buffer+69
	andi R24,1
	sts _RAW_surround_90_phase_shift5,R24
	.dbline 4579
; 	   
; 	   if (RAW_extra_bitstream_mode1_5 != 0){
	lds R2,_RAW_extra_bitstream_mode1_5
	tst R2
	breq L1579
	.dbline 4579
	.dbline 4581
; 	   	  // bitstream information
; 		  RAW_DD_lt_rt_surround_mix5 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[52];
	lds R24,_SPI_data_buffer+52
	andi R24,56
	sts _RAW_DD_lt_rt_surround_mix5,R24
	.dbline 4582
; 	   	  RAW_DD_lt_rt_center_mix5 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[52];
	lds R24,_SPI_data_buffer+52
	andi R24,7
	sts _RAW_DD_lt_rt_center_mix5,R24
	.dbline 4583
; 	   	  RAW_DD_stereo_downmix5 = STEREO_DOWNMIX_MASK & SPI_data_buffer[53];
	lds R24,_SPI_data_buffer+53
	andi R24,192
	sts _RAW_DD_stereo_downmix5,R24
	.dbline 4584
; 	   	  RAW_DD_lo_ro_center_mix5 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[53];
	lds R24,_SPI_data_buffer+53
	andi R24,7
	sts _RAW_DD_lo_ro_center_mix5,R24
	.dbline 4585
; 	   	  RAW_DD_lo_ro_surround_mix5 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[53];
	lds R24,_SPI_data_buffer+53
	andi R24,56
	sts _RAW_DD_lo_ro_surround_mix5,R24
	.dbline 4586
; 	   	  }
L1579:
	.dbline 4587
; 	   if (RAW_extra_bitstream_mode2_5 != 0){
	lds R2,_RAW_extra_bitstream_mode2_5
	tst R2
	breq L1586
	.dbline 4587
	.dbline 4589
; 	   	  // bitstream #2 information
; 		  RAW_dolby_surround_ex5 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[68];
	lds R24,_SPI_data_buffer+68
	andi R24,96
	sts _RAW_dolby_surround_ex5,R24
	.dbline 4590
; 	   	  RAW_dolby_headphone5 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[68];
	lds R24,_SPI_data_buffer+68
	andi R24,24
	sts _RAW_dolby_headphone5,R24
	.dbline 4591
; 	   	  RAW_ad_converter5 = AD_CONVERTER_MASK & SPI_data_buffer[68];
	lds R24,_SPI_data_buffer+68
	andi R24,4
	sts _RAW_ad_converter5,R24
	.dbline 4592
; 	   	  RAW_dynamic_range_gain_exist5 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[68];
	lds R24,_SPI_data_buffer+68
	andi R24,2
	sts _RAW_dynamic_range_gain_exist5,R24
	.dbline 4593
; 	   	  RAW_compression_gain_exist5 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[68];
	lds R24,_SPI_data_buffer+68
	andi R24,1
	sts _RAW_compression_gain_exist5,R24
	.dbline 4594
; 	   	  RAW_dynamic_range_gain5 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[85];
	lds R24,_SPI_data_buffer+85
	andi R24,255
	sts _RAW_dynamic_range_gain5,R24
	.dbline 4595
; 	   	  RAW_compression_gain5 = COMPRESSION_GAIN_MASK & SPI_data_buffer[84];
	lds R24,_SPI_data_buffer+84
	andi R24,255
	sts _RAW_compression_gain5,R24
	.dbline 4596
; 	   	  }
L1586:
	.dbline 4597
; 	   if (RAW_audio_production_info5 != 0){
	lds R2,_RAW_audio_production_info5
	tst R2
	breq L1595
	.dbline 4597
	.dbline 4599
; 	   	  // audio production information
; 		  RAW_DD_mix_level5 = MIX_LEVEL_MASK & SPI_data_buffer[36];
	lds R24,_SPI_data_buffer+36
	andi R24,62
	sts _RAW_DD_mix_level5,R24
	.dbline 4600
; 	   	  RAW_DD_room_type5 = ROOM_TYPE_MASK & SPI_data_buffer[36];
	lds R24,_SPI_data_buffer+36
	andi R24,192
	sts _RAW_DD_room_type5,R24
	.dbline 4601
; 	   	  }
L1595:
	.dbline 4602
; 	   }
L1557:
	.dbline 4603
; 	if (ProgramNumber == NO6){
	lds R24,_ProgramNumber
	cpi R24,54
	breq X62
	xjmp L1599
X62:
	.dbline 4603
	.dbline 4604
; 	   RAW_DD_dialogue_normalization6 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[23];
	lds R24,_SPI_data_buffer+23
	andi R24,31
	sts _RAW_DD_dialogue_normalization6,R24
	.dbline 4605
; 	   RAW_dolby_bitstream_mode6 = BITSTREAM_MODE_MASK & SPI_data_buffer[22];
	lds R24,_SPI_data_buffer+22
	andi R24,112
	sts _RAW_dolby_bitstream_mode6,R24
	.dbline 4606
; 	   RAW_center_mixlevel6 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[22];
	lds R24,_SPI_data_buffer+22
	andi R24,12
	sts _RAW_center_mixlevel6,R24
	.dbline 4607
; 	   RAW_surround_mixlevel6 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[22];
	lds R24,_SPI_data_buffer+22
	andi R24,3
	sts _RAW_surround_mixlevel6,R24
	.dbline 4608
; 	   RAW_rf_overmodulation6 = RF_OVERMODULATION_MASK & SPI_data_buffer[39];
	lds R24,_SPI_data_buffer+39
	andi R24,128
	sts _RAW_rf_overmodulation6,R24
	.dbline 4609
; 	   RAW_dolby_surround_mode6 = SURROUND_MODE_MASK & SPI_data_buffer[39];
	lds R24,_SPI_data_buffer+39
	andi R24,64
	sts _RAW_dolby_surround_mode6,R24
	.dbline 4611
; 	   
; 	   RAW_begin_gain6_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[102];
	lds R24,_SPI_data_buffer+102
	andi R24,255
	sts _RAW_begin_gain6_1,R24
	.dbline 4612
; 	   RAW_begin_gain6_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[103];
	lds R24,_SPI_data_buffer+103
	andi R24,3
	sts _RAW_begin_gain6_2,R24
	.dbline 4614
; 	   
; 	   RAW_end_gain6_1 = END_GAIN_MASK1 & SPI_data_buffer[120];
	lds R24,_SPI_data_buffer+120
	andi R24,255
	sts _RAW_end_gain6_1,R24
	.dbline 4615
; 	   RAW_end_gain6_2 = END_GAIN_MASK2 & SPI_data_buffer[121];
	lds R24,_SPI_data_buffer+121
	andi R24,3
	sts _RAW_end_gain6_2,R24
	.dbline 4617
; 	   
; 	   RAW_audio_production_info6 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[38];
	lds R24,_SPI_data_buffer+38
	andi R24,1
	sts _RAW_audio_production_info6,R24
	.dbline 4618
; 	   RAW_extra_bitstream_mode1_6 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[54];
	lds R24,_SPI_data_buffer+54
	andi R24,128
	sts _RAW_extra_bitstream_mode1_6,R24
	.dbline 4619
; 	   RAW_extra_bitstream_mode2_6 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[70];
	lds R24,_SPI_data_buffer+70
	andi R24,128
	sts _RAW_extra_bitstream_mode2_6,R24
	.dbline 4621
; 	   
; 	   RAW_original_bitstream6 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[71];
	lds R24,_SPI_data_buffer+71
	andi R24,64
	sts _RAW_original_bitstream6,R24
	.dbline 4622
; 	   RAW_copyright6 = COPYRIGHT_MASK & SPI_data_buffer[71];
	lds R24,_SPI_data_buffer+71
	andi R24,32
	sts _RAW_copyright6,R24
	.dbline 4623
; 	   RAW_DC_highpass_filter6 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[71];
	lds R24,_SPI_data_buffer+71
	andi R24,16
	sts _RAW_DC_highpass_filter6,R24
	.dbline 4624
; 	   RAW_bandwidth_lowpass_filter6 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[71];
	lds R24,_SPI_data_buffer+71
	andi R24,8
	sts _RAW_bandwidth_lowpass_filter6,R24
	.dbline 4625
; 	   RAW_LFE_lowpass_filter6 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[71];
	lds R24,_SPI_data_buffer+71
	andi R24,4
	sts _RAW_LFE_lowpass_filter6,R24
	.dbline 4626
; 	   RAW_surround_3db_attn6 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[71];
	lds R24,_SPI_data_buffer+71
	andi R24,2
	sts _RAW_surround_3db_attn6,R24
	.dbline 4627
; 	   RAW_surround_90_phase_shift6 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[71];
	lds R24,_SPI_data_buffer+71
	andi R24,1
	sts _RAW_surround_90_phase_shift6,R24
	.dbline 4629
; 		
; 	   if (RAW_extra_bitstream_mode1_6 != 0){
	lds R2,_RAW_extra_bitstream_mode1_6
	tst R2
	breq L1621
	.dbline 4629
	.dbline 4631
; 	   	  // bitstream information
; 		  RAW_DD_lt_rt_surround_mix6 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[54];
	lds R24,_SPI_data_buffer+54
	andi R24,56
	sts _RAW_DD_lt_rt_surround_mix6,R24
	.dbline 4632
; 	   	  RAW_DD_lt_rt_center_mix6 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[54];
	lds R24,_SPI_data_buffer+54
	andi R24,7
	sts _RAW_DD_lt_rt_center_mix6,R24
	.dbline 4633
; 	   	  RAW_DD_stereo_downmix6 = STEREO_DOWNMIX_MASK & SPI_data_buffer[55];
	lds R24,_SPI_data_buffer+55
	andi R24,192
	sts _RAW_DD_stereo_downmix6,R24
	.dbline 4634
; 	   	  RAW_DD_lo_ro_center_mix6 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[55];
	lds R24,_SPI_data_buffer+55
	andi R24,7
	sts _RAW_DD_lo_ro_center_mix6,R24
	.dbline 4635
; 	   	  RAW_DD_lo_ro_surround_mix6 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[55];
	lds R24,_SPI_data_buffer+55
	andi R24,56
	sts _RAW_DD_lo_ro_surround_mix6,R24
	.dbline 4636
; 	   	  }
L1621:
	.dbline 4637
; 	   if (RAW_extra_bitstream_mode2_6 != 0){
	lds R2,_RAW_extra_bitstream_mode2_6
	tst R2
	breq L1628
	.dbline 4637
	.dbline 4639
; 	   	  // bitstream #2 information
; 		  RAW_dolby_surround_ex6 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[70];
	lds R24,_SPI_data_buffer+70
	andi R24,96
	sts _RAW_dolby_surround_ex6,R24
	.dbline 4640
; 	   	  RAW_dolby_headphone6 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[70];
	lds R24,_SPI_data_buffer+70
	andi R24,24
	sts _RAW_dolby_headphone6,R24
	.dbline 4641
; 	   	  RAW_ad_converter6 = AD_CONVERTER_MASK & SPI_data_buffer[70];
	lds R24,_SPI_data_buffer+70
	andi R24,4
	sts _RAW_ad_converter6,R24
	.dbline 4642
; 	   	  RAW_dynamic_range_gain_exist6 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[70];
	lds R24,_SPI_data_buffer+70
	andi R24,2
	sts _RAW_dynamic_range_gain_exist6,R24
	.dbline 4643
; 	   	  RAW_compression_gain_exist6 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[70];
	lds R24,_SPI_data_buffer+70
	andi R24,1
	sts _RAW_compression_gain_exist6,R24
	.dbline 4644
; 	   	  RAW_dynamic_range_gain6 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[87];
	lds R24,_SPI_data_buffer+87
	andi R24,255
	sts _RAW_dynamic_range_gain6,R24
	.dbline 4645
; 	   	  RAW_compression_gain6 = COMPRESSION_GAIN_MASK & SPI_data_buffer[86];
	lds R24,_SPI_data_buffer+86
	andi R24,255
	sts _RAW_compression_gain6,R24
	.dbline 4646
; 	   	  }
L1628:
	.dbline 4647
; 	   if (RAW_audio_production_info6 != 0){
	lds R2,_RAW_audio_production_info6
	tst R2
	breq L1637
	.dbline 4647
	.dbline 4649
; 	   	  // audio production information
; 		  RAW_DD_mix_level6 = MIX_LEVEL_MASK & SPI_data_buffer[38];
	lds R24,_SPI_data_buffer+38
	andi R24,62
	sts _RAW_DD_mix_level6,R24
	.dbline 4650
; 	   	  RAW_DD_room_type6 = ROOM_TYPE_MASK & SPI_data_buffer[38];
	lds R24,_SPI_data_buffer+38
	andi R24,192
	sts _RAW_DD_room_type6,R24
	.dbline 4651
; 	   	  }
L1637:
	.dbline 4652
; 	   }
L1599:
	.dbline 4653
; 	if (ProgramNumber == NO7){
	lds R24,_ProgramNumber
	cpi R24,55
	breq X63
	xjmp L1641
X63:
	.dbline 4653
	.dbline 4654
; 	   RAW_DD_dialogue_normalization7 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[25];
	lds R24,_SPI_data_buffer+25
	andi R24,31
	sts _RAW_DD_dialogue_normalization7,R24
	.dbline 4655
; 	   RAW_dolby_bitstream_mode7 = BITSTREAM_MODE_MASK & SPI_data_buffer[24];
	lds R24,_SPI_data_buffer+24
	andi R24,112
	sts _RAW_dolby_bitstream_mode7,R24
	.dbline 4656
; 	   RAW_center_mixlevel7 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[24];
	lds R24,_SPI_data_buffer+24
	andi R24,12
	sts _RAW_center_mixlevel7,R24
	.dbline 4657
; 	   RAW_surround_mixlevel7 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[24];
	lds R24,_SPI_data_buffer+24
	andi R24,3
	sts _RAW_surround_mixlevel7,R24
	.dbline 4658
; 	   RAW_rf_overmodulation7 = RF_OVERMODULATION_MASK & SPI_data_buffer[41];
	lds R24,_SPI_data_buffer+41
	andi R24,128
	sts _RAW_rf_overmodulation7,R24
	.dbline 4659
; 	   RAW_dolby_surround_mode7 = SURROUND_MODE_MASK & SPI_data_buffer[41];
	lds R24,_SPI_data_buffer+41
	andi R24,64
	sts _RAW_dolby_surround_mode7,R24
	.dbline 4661
; 	   
; 	   RAW_begin_gain7_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[104];
	lds R24,_SPI_data_buffer+104
	andi R24,255
	sts _RAW_begin_gain7_1,R24
	.dbline 4662
; 	   RAW_begin_gain7_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[105];
	lds R24,_SPI_data_buffer+105
	andi R24,3
	sts _RAW_begin_gain7_2,R24
	.dbline 4664
; 	   
; 	   RAW_end_gain7_1 = END_GAIN_MASK1 & SPI_data_buffer[122];
	lds R24,_SPI_data_buffer+122
	andi R24,255
	sts _RAW_end_gain7_1,R24
	.dbline 4665
; 	   RAW_end_gain7_2 = END_GAIN_MASK2 & SPI_data_buffer[123];
	lds R24,_SPI_data_buffer+123
	andi R24,3
	sts _RAW_end_gain7_2,R24
	.dbline 4667
; 	   
; 	   RAW_audio_production_info7 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[40];
	lds R24,_SPI_data_buffer+40
	andi R24,1
	sts _RAW_audio_production_info7,R24
	.dbline 4668
; 	   RAW_extra_bitstream_mode1_7 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[56];
	lds R24,_SPI_data_buffer+56
	andi R24,128
	sts _RAW_extra_bitstream_mode1_7,R24
	.dbline 4669
; 	   RAW_extra_bitstream_mode2_7 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[72];
	lds R24,_SPI_data_buffer+72
	andi R24,128
	sts _RAW_extra_bitstream_mode2_7,R24
	.dbline 4671
; 	   
; 	   RAW_original_bitstream7 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[73];
	lds R24,_SPI_data_buffer+73
	andi R24,64
	sts _RAW_original_bitstream7,R24
	.dbline 4672
; 	   RAW_copyright7 = COPYRIGHT_MASK & SPI_data_buffer[73];
	lds R24,_SPI_data_buffer+73
	andi R24,32
	sts _RAW_copyright7,R24
	.dbline 4673
; 	   RAW_DC_highpass_filter7 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[73];
	lds R24,_SPI_data_buffer+73
	andi R24,16
	sts _RAW_DC_highpass_filter7,R24
	.dbline 4674
; 	   RAW_bandwidth_lowpass_filter7 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[73];
	lds R24,_SPI_data_buffer+73
	andi R24,8
	sts _RAW_bandwidth_lowpass_filter7,R24
	.dbline 4675
; 	   RAW_LFE_lowpass_filter7 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[73];
	lds R24,_SPI_data_buffer+73
	andi R24,4
	sts _RAW_LFE_lowpass_filter7,R24
	.dbline 4676
; 	   RAW_surround_3db_attn7 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[73];
	lds R24,_SPI_data_buffer+73
	andi R24,2
	sts _RAW_surround_3db_attn7,R24
	.dbline 4677
; 	   RAW_surround_90_phase_shift7 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[73];
	lds R24,_SPI_data_buffer+73
	andi R24,1
	sts _RAW_surround_90_phase_shift7,R24
	.dbline 4679
; 	   
; 	   if (RAW_extra_bitstream_mode1_7 != 0){
	lds R2,_RAW_extra_bitstream_mode1_7
	tst R2
	breq L1663
	.dbline 4679
	.dbline 4681
; 	   	  // bitstream information
; 		  RAW_DD_lt_rt_surround_mix7 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[56];
	lds R24,_SPI_data_buffer+56
	andi R24,56
	sts _RAW_DD_lt_rt_surround_mix7,R24
	.dbline 4682
; 	   	  RAW_DD_lt_rt_center_mix7 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[56];
	lds R24,_SPI_data_buffer+56
	andi R24,7
	sts _RAW_DD_lt_rt_center_mix7,R24
	.dbline 4683
; 	   	  RAW_DD_stereo_downmix7 = STEREO_DOWNMIX_MASK & SPI_data_buffer[57];
	lds R24,_SPI_data_buffer+57
	andi R24,192
	sts _RAW_DD_stereo_downmix7,R24
	.dbline 4684
; 	   	  RAW_DD_lo_ro_center_mix7 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[57];
	lds R24,_SPI_data_buffer+57
	andi R24,7
	sts _RAW_DD_lo_ro_center_mix7,R24
	.dbline 4685
; 	   	  RAW_DD_lo_ro_surround_mix7 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[57];
	lds R24,_SPI_data_buffer+57
	andi R24,56
	sts _RAW_DD_lo_ro_surround_mix7,R24
	.dbline 4686
; 	   	  }
L1663:
	.dbline 4687
; 	  if (RAW_extra_bitstream_mode2_7 != 0){
	lds R2,_RAW_extra_bitstream_mode2_7
	tst R2
	breq L1670
	.dbline 4687
	.dbline 4689
; 	   	  // bitstream #2 information
; 		  RAW_dolby_surround_ex7 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[72];
	lds R24,_SPI_data_buffer+72
	andi R24,96
	sts _RAW_dolby_surround_ex7,R24
	.dbline 4690
; 	   	  RAW_dolby_headphone7 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[72];
	lds R24,_SPI_data_buffer+72
	andi R24,24
	sts _RAW_dolby_headphone7,R24
	.dbline 4691
; 	   	  RAW_ad_converter7 = AD_CONVERTER_MASK & SPI_data_buffer[72];
	lds R24,_SPI_data_buffer+72
	andi R24,4
	sts _RAW_ad_converter7,R24
	.dbline 4692
; 	   	  RAW_dynamic_range_gain_exist7 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[72];
	lds R24,_SPI_data_buffer+72
	andi R24,2
	sts _RAW_dynamic_range_gain_exist7,R24
	.dbline 4693
; 	   	  RAW_compression_gain_exist7 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[72];
	lds R24,_SPI_data_buffer+72
	andi R24,1
	sts _RAW_compression_gain_exist7,R24
	.dbline 4694
; 	   	  RAW_dynamic_range_gain7 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[89];
	lds R24,_SPI_data_buffer+89
	andi R24,255
	sts _RAW_dynamic_range_gain7,R24
	.dbline 4695
; 	   	  RAW_compression_gain7 = COMPRESSION_GAIN_MASK & SPI_data_buffer[88];
	lds R24,_SPI_data_buffer+88
	andi R24,255
	sts _RAW_compression_gain7,R24
	.dbline 4696
; 	   	  }
L1670:
	.dbline 4697
; 	    if (RAW_audio_production_info7 != 0){
	lds R2,_RAW_audio_production_info7
	tst R2
	breq L1679
	.dbline 4697
	.dbline 4699
; 	   	  // audio production information
; 		  RAW_DD_mix_level7 = MIX_LEVEL_MASK & SPI_data_buffer[40];
	lds R24,_SPI_data_buffer+40
	andi R24,62
	sts _RAW_DD_mix_level7,R24
	.dbline 4700
; 	   	  RAW_DD_room_type7 = ROOM_TYPE_MASK & SPI_data_buffer[40];
	lds R24,_SPI_data_buffer+40
	andi R24,192
	sts _RAW_DD_room_type7,R24
	.dbline 4701
; 	   	  }
L1679:
	.dbline 4702
; 	   }
L1641:
	.dbline 4703
; 	if (ProgramNumber == NO8){
	lds R24,_ProgramNumber
	cpi R24,56
	breq X64
	xjmp L1683
X64:
	.dbline 4703
	.dbline 4704
; 	   RAW_DD_dialogue_normalization8 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[27];
	lds R24,_SPI_data_buffer+27
	andi R24,31
	sts _RAW_DD_dialogue_normalization8,R24
	.dbline 4705
; 	   RAW_dolby_bitstream_mode8 = BITSTREAM_MODE_MASK & SPI_data_buffer[26];
	lds R24,_SPI_data_buffer+26
	andi R24,112
	sts _RAW_dolby_bitstream_mode8,R24
	.dbline 4706
; 	   RAW_center_mixlevel8 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[26];
	lds R24,_SPI_data_buffer+26
	andi R24,12
	sts _RAW_center_mixlevel8,R24
	.dbline 4707
; 	   RAW_surround_mixlevel8 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[26];
	lds R24,_SPI_data_buffer+26
	andi R24,3
	sts _RAW_surround_mixlevel8,R24
	.dbline 4708
; 	   RAW_rf_overmodulation8 = RF_OVERMODULATION_MASK & SPI_data_buffer[43];
	lds R24,_SPI_data_buffer+43
	andi R24,128
	sts _RAW_rf_overmodulation8,R24
	.dbline 4709
; 	   RAW_dolby_surround_mode8 = SURROUND_MODE_MASK & SPI_data_buffer[43];
	lds R24,_SPI_data_buffer+43
	andi R24,64
	sts _RAW_dolby_surround_mode8,R24
	.dbline 4711
; 	   
; 	   RAW_begin_gain8_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[106];
	lds R24,_SPI_data_buffer+106
	andi R24,255
	sts _RAW_begin_gain8_1,R24
	.dbline 4712
; 	   RAW_begin_gain8_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[107];
	lds R24,_SPI_data_buffer+107
	andi R24,3
	sts _RAW_begin_gain8_2,R24
	.dbline 4714
; 	   
; 	   RAW_end_gain8_1 = END_GAIN_MASK1 & SPI_data_buffer[124];
	lds R24,_SPI_data_buffer+124
	andi R24,255
	sts _RAW_end_gain8_1,R24
	.dbline 4715
; 	   RAW_end_gain8_2 = END_GAIN_MASK2 & SPI_data_buffer[125];
	lds R24,_SPI_data_buffer+125
	andi R24,3
	sts _RAW_end_gain8_2,R24
	.dbline 4717
; 	   
; 	   RAW_audio_production_info8 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[42];
	lds R24,_SPI_data_buffer+42
	andi R24,1
	sts _RAW_audio_production_info8,R24
	.dbline 4718
; 	   RAW_extra_bitstream_mode1_8 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[58];
	lds R24,_SPI_data_buffer+58
	andi R24,128
	sts _RAW_extra_bitstream_mode1_8,R24
	.dbline 4719
; 	   RAW_extra_bitstream_mode2_8 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[74];
	lds R24,_SPI_data_buffer+74
	andi R24,128
	sts _RAW_extra_bitstream_mode2_8,R24
	.dbline 4721
; 	   
; 	   RAW_original_bitstream8 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[75];
	lds R24,_SPI_data_buffer+75
	andi R24,64
	sts _RAW_original_bitstream8,R24
	.dbline 4722
; 	   RAW_copyright8 = COPYRIGHT_MASK & SPI_data_buffer[75];
	lds R24,_SPI_data_buffer+75
	andi R24,32
	sts _RAW_copyright8,R24
	.dbline 4723
; 	   RAW_DC_highpass_filter8 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[75];
	lds R24,_SPI_data_buffer+75
	andi R24,16
	sts _RAW_DC_highpass_filter8,R24
	.dbline 4724
; 	   RAW_bandwidth_lowpass_filter8 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[75];
	lds R24,_SPI_data_buffer+75
	andi R24,8
	sts _RAW_bandwidth_lowpass_filter8,R24
	.dbline 4725
; 	   RAW_LFE_lowpass_filter8 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[75];
	lds R24,_SPI_data_buffer+75
	andi R24,4
	sts _RAW_LFE_lowpass_filter8,R24
	.dbline 4726
; 	   RAW_surround_3db_attn8 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[75];
	lds R24,_SPI_data_buffer+75
	andi R24,2
	sts _RAW_surround_3db_attn8,R24
	.dbline 4727
; 	   RAW_surround_90_phase_shift8 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[75];
	lds R24,_SPI_data_buffer+75
	andi R24,1
	sts _RAW_surround_90_phase_shift8,R24
	.dbline 4729
; 	   
; 	   if (RAW_extra_bitstream_mode1_8 != 0){
	lds R2,_RAW_extra_bitstream_mode1_8
	tst R2
	breq L1705
	.dbline 4729
	.dbline 4731
; 	   	  // bitstream information
; 		  RAW_DD_lt_rt_surround_mix8 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[58];
	lds R24,_SPI_data_buffer+58
	andi R24,56
	sts _RAW_DD_lt_rt_surround_mix8,R24
	.dbline 4732
; 	   	  RAW_DD_lt_rt_center_mix8 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[58];
	lds R24,_SPI_data_buffer+58
	andi R24,7
	sts _RAW_DD_lt_rt_center_mix8,R24
	.dbline 4733
; 	   	  RAW_DD_stereo_downmix8 = STEREO_DOWNMIX_MASK & SPI_data_buffer[59];
	lds R24,_SPI_data_buffer+59
	andi R24,192
	sts _RAW_DD_stereo_downmix8,R24
	.dbline 4734
; 	   	  RAW_DD_lo_ro_center_mix8 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[59];
	lds R24,_SPI_data_buffer+59
	andi R24,7
	sts _RAW_DD_lo_ro_center_mix8,R24
	.dbline 4735
; 	   	  RAW_DD_lo_ro_surround_mix8 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[59];
	lds R24,_SPI_data_buffer+59
	andi R24,56
	sts _RAW_DD_lo_ro_surround_mix8,R24
	.dbline 4736
; 	   	  }
L1705:
	.dbline 4737
; 	   if (RAW_extra_bitstream_mode2_8 != 0){
	lds R2,_RAW_extra_bitstream_mode2_8
	tst R2
	breq L1712
	.dbline 4737
	.dbline 4739
; 	   	  // bitstream #2 information
; 		  RAW_dolby_surround_ex8 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[74];
	lds R24,_SPI_data_buffer+74
	andi R24,96
	sts _RAW_dolby_surround_ex8,R24
	.dbline 4740
; 	   	  RAW_dolby_headphone8 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[74];
	lds R24,_SPI_data_buffer+74
	andi R24,24
	sts _RAW_dolby_headphone8,R24
	.dbline 4741
; 	   	  RAW_ad_converter8 = AD_CONVERTER_MASK & SPI_data_buffer[74];
	lds R24,_SPI_data_buffer+74
	andi R24,4
	sts _RAW_ad_converter8,R24
	.dbline 4742
; 	   	  RAW_dynamic_range_gain_exist8 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[74];
	lds R24,_SPI_data_buffer+74
	andi R24,2
	sts _RAW_dynamic_range_gain_exist8,R24
	.dbline 4743
; 	   	  RAW_compression_gain_exist8 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[74];
	lds R24,_SPI_data_buffer+74
	andi R24,1
	sts _RAW_compression_gain_exist8,R24
	.dbline 4744
; 	   	  RAW_dynamic_range_gain8 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[91];
	lds R24,_SPI_data_buffer+91
	andi R24,255
	sts _RAW_dynamic_range_gain8,R24
	.dbline 4745
; 	   	  RAW_compression_gain8 = COMPRESSION_GAIN_MASK & SPI_data_buffer[90];
	lds R24,_SPI_data_buffer+90
	andi R24,255
	sts _RAW_compression_gain8,R24
	.dbline 4746
; 	   	  }
L1712:
	.dbline 4747
; 	    if (RAW_audio_production_info8 != 0){
	lds R2,_RAW_audio_production_info8
	tst R2
	breq L1721
	.dbline 4747
	.dbline 4749
; 	   	  // audio production information
; 		  RAW_DD_mix_level8 = MIX_LEVEL_MASK & SPI_data_buffer[42];
	lds R24,_SPI_data_buffer+42
	andi R24,62
	sts _RAW_DD_mix_level8,R24
	.dbline 4750
; 	   	  RAW_DD_room_type8 = ROOM_TYPE_MASK & SPI_data_buffer[42];
	lds R24,_SPI_data_buffer+42
	andi R24,192
	sts _RAW_DD_room_type8,R24
	.dbline 4751
; 	   	  }
L1721:
	.dbline 4752
; 	   }
L1683:
	.dbline 4754
	lds R24,_SPI_data_buffer+4
	andi R24,127
	sts _RAW_DD_description1,R24
	.dbline 4755
	lds R24,_SPI_data_buffer+5
	andi R24,127
	sts _RAW_DD_description2,R24
	.dbline 4756
	lds R24,_SPI_data_buffer+6
	andi R24,127
	sts _RAW_DD_description3,R24
	.dbline 4757
	lds R24,_SPI_data_buffer+7
	andi R24,127
	sts _RAW_DD_description4,R24
	.dbline 4758
	lds R24,_SPI_data_buffer+8
	andi R24,127
	sts _RAW_DD_description5,R24
	.dbline 4759
	lds R24,_SPI_data_buffer+9
	andi R24,127
	sts _RAW_DD_description6,R24
	.dbline 4760
	lds R24,_SPI_data_buffer+10
	andi R24,127
	sts _RAW_DD_description7,R24
	.dbline 4761
	lds R24,_SPI_data_buffer+11
	andi R24,127
	sts _RAW_DD_description8,R24
	.dbline 4764
	clr R2
	sts _buffer_full,R2
	.dbline 4765
	lds R24,_buffer_count
	subi R24,255    ; addi 1
	sts _buffer_count,R24
	.dbline 4767
	xcall _SPI_enable
	.dbline 4768
L1382:
	.dbline -2
L1381:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Metadata_translation _Metadata_translation fV
	.even
_Metadata_translation::
	.dbline -1
	.dbline 4772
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
	.dbline 4773
;  Dolby_Bitstream_Format_Conversion();
	xcall _Dolby_Bitstream_Format_Conversion
	.dbline 4774
;  Dolby_Program_Configuration_Conversion();
	xcall _Dolby_Program_Configuration_Conversion
	.dbline 4775
;  Dolby_Digital_Program_Configuration_Conversion();
	xcall _Dolby_Digital_Program_Configuration_Conversion
	.dbline 4776
;  Dolby_Digital_Data_Rate_Conversion();
	xcall _Dolby_Digital_Data_Rate_Conversion
	.dbline 4777
;  Dolby_Frame_Rate_Conversion();
	xcall _Dolby_Frame_Rate_Conversion
	.dbline 4778
;  dolby_samplerate = Dolby_SampleRate_Conversion(RAW_dolby_samplerate);
	lds R16,_RAW_dolby_samplerate
	xcall _Dolby_SampleRate_Conversion
	sts _dolby_samplerate,R16
	.dbline 4779
;  bit_depth = RAW_bitstream_format;
	lds R2,_RAW_bitstream_format
	sts _bit_depth,R2
	.dbline 4781
;  
;  if (ProgramNumber == NO1){
	lds R24,_ProgramNumber
	cpi R24,49
	breq X65
	xjmp L1734
X65:
	.dbline 4781
	.dbline 4782
;  	Dolby_Dialogue_Normalization_Conversion1();
	xcall _Dolby_Dialogue_Normalization_Conversion1
	.dbline 4783
;  	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel1);
	lds R16,_RAW_center_mixlevel1
	xcall _Center_Mixlevel_Conversion
	sts _center_mixlevel,R16
	.dbline 4784
; 	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel1);
	lds R16,_RAW_surround_mixlevel1
	xcall _Surround_Mixlevel_Conversion
	sts _surround_mixlevel,R16
	.dbline 4785
; 	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode1);
	lds R16,_RAW_dolby_bitstream_mode1
	xcall _Dolby_Bitstream_Conversion
	sts _dolby_bitstream_mode,R16
	.dbline 4786
; 	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode1);
	lds R16,_RAW_dolby_surround_mode1
	xcall _Dolby_Surround_Conversion
	sts _dolby_surround_mode,R16
	.dbline 4787
; 	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation1);
	lds R16,_RAW_rf_overmodulation1
	xcall _RF_Overmodulation_Conversion
	sts _rf_overmodulation,R16
	.dbline 4788
; 	begin_gain = Begin_Gain_Conversion(RAW_begin_gain1_1, RAW_begin_gain1_2);
	lds R18,_RAW_begin_gain1_2
	lds R16,_RAW_begin_gain1_1
	xcall _Begin_Gain_Conversion
	sts _begin_gain+1,R17
	sts _begin_gain,R16
	.dbline 4789
; 	end_gain = End_Gain_Conversion(RAW_end_gain1_1, RAW_end_gain1_2);
	lds R18,_RAW_end_gain1_2
	lds R16,_RAW_end_gain1_1
	xcall _End_Gain_Conversion
	sts _end_gain+1,R17
	sts _end_gain,R16
	.dbline 4791
; 	
; 	original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream1);
	lds R16,_RAW_original_bitstream1
	xcall _Original_Bitstream_Conversion
	sts _original_bitstream,R16
	.dbline 4792
; 	copyright = Copyright_Conversion(RAW_copyright1);
	lds R16,_RAW_copyright1
	xcall _Copyright_Conversion
	sts _copyright,R16
	.dbline 4793
; 	DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter1);
	lds R16,_RAW_DC_highpass_filter1
	xcall _DC_Highpass_Filter_Conversion
	sts _DC_highpass_filter,R16
	.dbline 4794
; 	bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter1);
	lds R16,_RAW_bandwidth_lowpass_filter1
	xcall _Bandwidth_Lowpass_Filter_Conversion
	sts _bandwidth_lowpass_filter,R16
	.dbline 4795
; 	LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter1);
	lds R16,_RAW_LFE_lowpass_filter1
	xcall _LFE_Lowpass_Filter_Conversion
	sts _LFE_lowpass_filter,R16
	.dbline 4796
; 	surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn1);
	lds R16,_RAW_surround_3db_attn1
	xcall _Surround_3db_Attn_Conversion
	sts _surround_3db_attn,R16
	.dbline 4797
; 	surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift1);
	lds R16,_RAW_surround_90_phase_shift1
	xcall _Surround_Phase_Shift_Conversion
	sts _surround_90_phase_shift,R16
	.dbline 4799
; 	   
; 	if (RAW_extra_bitstream_mode1_1 != 0){
	lds R2,_RAW_extra_bitstream_mode1_1
	tst R2
	breq L1736
	.dbline 4799
	.dbline 4800
; 	   DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix1);
	lds R16,_RAW_DD_stereo_downmix1
	xcall _Dolby_Stereo_Downmix_Conversion
	sts _DD_stereo_downmix,R16
	.dbline 4801
; 	   if (DD_stereo_downmix != 0){
	tst R16
	breq L1738
	.dbline 4801
	.dbline 4802
; 	   	  DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix1);
	lds R16,_RAW_DD_lt_rt_surround_mix1
	xcall _Dolby_Lt_Rt_Surround_Conversion
	sts _DD_lt_rt_surround_mix,R16
	.dbline 4803
; 	   	  DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix1);
	lds R16,_RAW_DD_lt_rt_center_mix1
	xcall _Dolby_Lt_Rt_Center_Conversion
	sts _DD_lt_rt_center_mix,R16
	.dbline 4804
; 	   	  DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix1);
	lds R16,_RAW_DD_lo_ro_center_mix1
	xcall _Dolby_Lo_Ro_Center_Conversion
	sts _DD_lo_ro_center_mix,R16
	.dbline 4805
; 	   	  DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix1);
	lds R16,_RAW_DD_lo_ro_surround_mix1
	xcall _Dolby_Lo_Ro_Surround_Conversion
	sts _DD_lo_ro_surround_mix,R16
	.dbline 4806
; 		  }
	xjmp L1737
L1738:
	.dbline 4807
; 	   else{
	.dbline 4808
; 	   	  DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 4809
; 	   	  DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 4810
; 	   	  DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 4811
; 	   	  DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 4812
; 	   	  }
	.dbline 4813
; 	   }
	xjmp L1737
L1736:
	.dbline 4814
; 	else{
	.dbline 4815
; 	   DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 4816
; 	   DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 4817
; 	   DD_stereo_downmix = NOT_AVAILABLE;
	sts _DD_stereo_downmix,R24
	.dbline 4818
; 	   DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 4819
; 	   DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 4820
; 	   }
L1737:
	.dbline 4822
; 	   
; 	if (RAW_extra_bitstream_mode2_1 != 0){
	lds R2,_RAW_extra_bitstream_mode2_1
	tst R2
	breq L1740
	.dbline 4822
	.dbline 4823
; 	   dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex1);
	lds R16,_RAW_dolby_surround_ex1
	xcall _Dolby_Surround_Ex_Conversion
	sts _dolby_surround_ex,R16
	.dbline 4824
; 	   dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone1);
	lds R16,_RAW_dolby_headphone1
	xcall _Dolby_Headphone_Conversion
	sts _dolby_headphone,R16
	.dbline 4825
; 	   ad_converter = AD_Converter_Conversion(RAW_ad_converter1);
	lds R16,_RAW_ad_converter1
	xcall _AD_Converter_Conversion
	sts _ad_converter,R16
	.dbline 4826
; 	   if (RAW_dynamic_range_gain_exist1 != 0)
	lds R2,_RAW_dynamic_range_gain_exist1
	tst R2
	breq L1742
	.dbline 4827
; 	   	  dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain1);
	lds R16,_RAW_dynamic_range_gain1
	xcall _Dynamic_Range_Gain_Conversion
	sts _dynamic_range_gain,R16
	xjmp L1743
L1742:
	.dbline 4829
; 	   else
; 	   	  dynamic_range_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _dynamic_range_gain,R24
L1743:
	.dbline 4831
; 	   
; 	   if (RAW_compression_gain_exist1 != 0)
	lds R2,_RAW_compression_gain_exist1
	tst R2
	breq L1744
	.dbline 4832
; 	   	  compression_gain = Compression_Gain_Conversion(RAW_compression_gain1);
	lds R16,_RAW_compression_gain1
	xcall _Compression_Gain_Conversion
	sts _compression_gain,R16
	xjmp L1741
L1744:
	.dbline 4834
; 	   else
; 	   	  compression_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _compression_gain,R24
	.dbline 4835
; 	   }
	xjmp L1741
L1740:
	.dbline 4836
; 	else{
	.dbline 4837
; 	   dolby_surround_ex = NOT_AVAILABLE;
	ldi R24,255
	sts _dolby_surround_ex,R24
	.dbline 4838
; 	   dolby_headphone = NOT_AVAILABLE;
	sts _dolby_headphone,R24
	.dbline 4839
; 	   ad_converter = NOT_AVAILABLE;
	sts _ad_converter,R24
	.dbline 4840
; 	   dynamic_range_gain = NOT_AVAILABLE;
	sts _dynamic_range_gain,R24
	.dbline 4841
; 	   compression_gain = NOT_AVAILABLE;
	sts _compression_gain,R24
	.dbline 4842
; 	   }
L1741:
	.dbline 4844
; 	   
; 	if (RAW_audio_production_info1 != 0){
	lds R2,_RAW_audio_production_info1
	tst R2
	breq L1746
	.dbline 4844
	.dbline 4845
; 	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level1);
	lds R16,_RAW_DD_mix_level1
	xcall _Dolby_MixLevel_Conversion
	sts _mixlevel,R16
	.dbline 4846
; 	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type1);
	lds R16,_RAW_DD_room_type1
	xcall _Dolby_RoomType_Conversion
	sts _room_type,R16
	.dbline 4847
; 	   }
	xjmp L1747
L1746:
	.dbline 4848
; 	else{
	.dbline 4849
; 	   mixlevel = NOT_AVAILABLE;
	ldi R24,255
	sts _mixlevel,R24
	.dbline 4850
; 	   room_type = NOT_AVAILABLE;
	sts _room_type,R24
	.dbline 4851
; 	   }	
L1747:
	.dbline 4852
; 	}
L1734:
	.dbline 4853
;  if (ProgramNumber == NO2){
	lds R24,_ProgramNumber
	cpi R24,50
	breq X66
	xjmp L1748
X66:
	.dbline 4853
	.dbline 4854
;  	Dolby_Dialogue_Normalization_Conversion2();
	xcall _Dolby_Dialogue_Normalization_Conversion2
	.dbline 4855
; 	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel2);
	lds R16,_RAW_center_mixlevel2
	xcall _Center_Mixlevel_Conversion
	sts _center_mixlevel,R16
	.dbline 4856
; 	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel2);
	lds R16,_RAW_surround_mixlevel2
	xcall _Surround_Mixlevel_Conversion
	sts _surround_mixlevel,R16
	.dbline 4857
; 	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode2);
	lds R16,_RAW_dolby_bitstream_mode2
	xcall _Dolby_Bitstream_Conversion
	sts _dolby_bitstream_mode,R16
	.dbline 4858
; 	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode2);
	lds R16,_RAW_dolby_surround_mode2
	xcall _Dolby_Surround_Conversion
	sts _dolby_surround_mode,R16
	.dbline 4859
; 	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation2);
	lds R16,_RAW_rf_overmodulation2
	xcall _RF_Overmodulation_Conversion
	sts _rf_overmodulation,R16
	.dbline 4860
; 	begin_gain = Begin_Gain_Conversion(RAW_begin_gain2_1, RAW_begin_gain2_2);
	lds R18,_RAW_begin_gain2_2
	lds R16,_RAW_begin_gain2_1
	xcall _Begin_Gain_Conversion
	sts _begin_gain+1,R17
	sts _begin_gain,R16
	.dbline 4861
; 	end_gain = End_Gain_Conversion(RAW_end_gain2_1, RAW_end_gain2_2);
	lds R18,_RAW_end_gain2_2
	lds R16,_RAW_end_gain2_1
	xcall _End_Gain_Conversion
	sts _end_gain+1,R17
	sts _end_gain,R16
	.dbline 4862
; 	original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream2);
	lds R16,_RAW_original_bitstream2
	xcall _Original_Bitstream_Conversion
	sts _original_bitstream,R16
	.dbline 4863
; 	copyright = Copyright_Conversion(RAW_copyright2);
	lds R16,_RAW_copyright2
	xcall _Copyright_Conversion
	sts _copyright,R16
	.dbline 4864
; 	DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter2);
	lds R16,_RAW_DC_highpass_filter2
	xcall _DC_Highpass_Filter_Conversion
	sts _DC_highpass_filter,R16
	.dbline 4865
; 	bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter2);
	lds R16,_RAW_bandwidth_lowpass_filter2
	xcall _Bandwidth_Lowpass_Filter_Conversion
	sts _bandwidth_lowpass_filter,R16
	.dbline 4866
; 	LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter2);
	lds R16,_RAW_LFE_lowpass_filter2
	xcall _LFE_Lowpass_Filter_Conversion
	sts _LFE_lowpass_filter,R16
	.dbline 4867
; 	surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn2);
	lds R16,_RAW_surround_3db_attn2
	xcall _Surround_3db_Attn_Conversion
	sts _surround_3db_attn,R16
	.dbline 4868
; 	surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift2);
	lds R16,_RAW_surround_90_phase_shift2
	xcall _Surround_Phase_Shift_Conversion
	sts _surround_90_phase_shift,R16
	.dbline 4871
; 	 
; 	
; 	if (RAW_extra_bitstream_mode1_2 != 0){
	lds R2,_RAW_extra_bitstream_mode1_2
	tst R2
	breq L1750
	.dbline 4871
	.dbline 4872
; 	   DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix2);
	lds R16,_RAW_DD_stereo_downmix2
	xcall _Dolby_Stereo_Downmix_Conversion
	sts _DD_stereo_downmix,R16
	.dbline 4873
; 	   if (DD_stereo_downmix != 0){
	tst R16
	breq L1752
	.dbline 4873
	.dbline 4874
; 	   	  DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix2);
	lds R16,_RAW_DD_lt_rt_surround_mix2
	xcall _Dolby_Lt_Rt_Surround_Conversion
	sts _DD_lt_rt_surround_mix,R16
	.dbline 4875
; 	   	  DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix2);
	lds R16,_RAW_DD_lt_rt_center_mix2
	xcall _Dolby_Lt_Rt_Center_Conversion
	sts _DD_lt_rt_center_mix,R16
	.dbline 4876
; 	   	  DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix2);
	lds R16,_RAW_DD_lo_ro_center_mix2
	xcall _Dolby_Lo_Ro_Center_Conversion
	sts _DD_lo_ro_center_mix,R16
	.dbline 4877
; 	   	  DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix2);
	lds R16,_RAW_DD_lo_ro_surround_mix2
	xcall _Dolby_Lo_Ro_Surround_Conversion
	sts _DD_lo_ro_surround_mix,R16
	.dbline 4878
; 		  }
	xjmp L1751
L1752:
	.dbline 4879
; 	   else{
	.dbline 4880
; 	   	  DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 4881
; 	   	  DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 4882
; 	   	  DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 4883
; 	   	  DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 4884
; 	   	  }
	.dbline 4885
; 	   }
	xjmp L1751
L1750:
	.dbline 4886
; 	else{
	.dbline 4887
; 	   DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 4888
; 	   DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 4889
; 	   DD_stereo_downmix = NOT_AVAILABLE;
	sts _DD_stereo_downmix,R24
	.dbline 4890
; 	   DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 4891
; 	   DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 4892
; 	   }
L1751:
	.dbline 4894
; 	   
; 	if (RAW_extra_bitstream_mode2_2 != 0){
	lds R2,_RAW_extra_bitstream_mode2_2
	tst R2
	breq L1754
	.dbline 4894
	.dbline 4895
; 	   dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex2);
	lds R16,_RAW_dolby_surround_ex2
	xcall _Dolby_Surround_Ex_Conversion
	sts _dolby_surround_ex,R16
	.dbline 4896
; 	   dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone2);
	lds R16,_RAW_dolby_headphone2
	xcall _Dolby_Headphone_Conversion
	sts _dolby_headphone,R16
	.dbline 4897
; 	   ad_converter = AD_Converter_Conversion(RAW_ad_converter2);
	lds R16,_RAW_ad_converter2
	xcall _AD_Converter_Conversion
	sts _ad_converter,R16
	.dbline 4898
; 	   if (RAW_dynamic_range_gain_exist2 != 0)
	lds R2,_RAW_dynamic_range_gain_exist2
	tst R2
	breq L1756
	.dbline 4899
; 	   	  dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain2);
	lds R16,_RAW_dynamic_range_gain2
	xcall _Dynamic_Range_Gain_Conversion
	sts _dynamic_range_gain,R16
	xjmp L1757
L1756:
	.dbline 4901
; 	   else
; 	   	  dynamic_range_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _dynamic_range_gain,R24
L1757:
	.dbline 4903
; 		  
; 	   if (RAW_compression_gain_exist2 != 0)
	lds R2,_RAW_compression_gain_exist2
	tst R2
	breq L1758
	.dbline 4904
; 	   	  compression_gain = Compression_Gain_Conversion(RAW_compression_gain2);
	lds R16,_RAW_compression_gain2
	xcall _Compression_Gain_Conversion
	sts _compression_gain,R16
	xjmp L1755
L1758:
	.dbline 4906
; 	   else
; 	   	  compression_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _compression_gain,R24
	.dbline 4907
; 	   }
	xjmp L1755
L1754:
	.dbline 4908
; 	else{
	.dbline 4909
; 	   dolby_surround_ex = NOT_AVAILABLE;
	ldi R24,255
	sts _dolby_surround_ex,R24
	.dbline 4910
; 	   dolby_headphone = NOT_AVAILABLE;
	sts _dolby_headphone,R24
	.dbline 4911
; 	   ad_converter = NOT_AVAILABLE;
	sts _ad_converter,R24
	.dbline 4912
; 	   dynamic_range_gain = NOT_AVAILABLE;
	sts _dynamic_range_gain,R24
	.dbline 4913
; 	   compression_gain = NOT_AVAILABLE;
	sts _compression_gain,R24
	.dbline 4914
; 	   }
L1755:
	.dbline 4916
; 	   
; 	if (RAW_audio_production_info2 != 0){
	lds R2,_RAW_audio_production_info2
	tst R2
	breq L1760
	.dbline 4916
	.dbline 4917
; 	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level2);
	lds R16,_RAW_DD_mix_level2
	xcall _Dolby_MixLevel_Conversion
	sts _mixlevel,R16
	.dbline 4918
; 	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type2);
	lds R16,_RAW_DD_room_type2
	xcall _Dolby_RoomType_Conversion
	sts _room_type,R16
	.dbline 4919
; 	   }
	xjmp L1761
L1760:
	.dbline 4920
; 	else{
	.dbline 4921
; 	   mixlevel = NOT_AVAILABLE;
	ldi R24,255
	sts _mixlevel,R24
	.dbline 4922
; 	   room_type = NOT_AVAILABLE;
	sts _room_type,R24
	.dbline 4923
; 	   }
L1761:
	.dbline 4924
; 	}
L1748:
	.dbline 4925
;  if (ProgramNumber == NO3){
	lds R24,_ProgramNumber
	cpi R24,51
	breq X67
	xjmp L1762
X67:
	.dbline 4925
	.dbline 4926
;  	Dolby_Dialogue_Normalization_Conversion3();
	xcall _Dolby_Dialogue_Normalization_Conversion3
	.dbline 4927
; 	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel3);
	lds R16,_RAW_center_mixlevel3
	xcall _Center_Mixlevel_Conversion
	sts _center_mixlevel,R16
	.dbline 4928
; 	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel3);
	lds R16,_RAW_surround_mixlevel3
	xcall _Surround_Mixlevel_Conversion
	sts _surround_mixlevel,R16
	.dbline 4929
; 	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode3);
	lds R16,_RAW_dolby_bitstream_mode3
	xcall _Dolby_Bitstream_Conversion
	sts _dolby_bitstream_mode,R16
	.dbline 4930
; 	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode3);
	lds R16,_RAW_dolby_surround_mode3
	xcall _Dolby_Surround_Conversion
	sts _dolby_surround_mode,R16
	.dbline 4931
; 	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation3);
	lds R16,_RAW_rf_overmodulation3
	xcall _RF_Overmodulation_Conversion
	sts _rf_overmodulation,R16
	.dbline 4932
; 	begin_gain = Begin_Gain_Conversion(RAW_begin_gain3_1, RAW_begin_gain3_2);
	lds R18,_RAW_begin_gain3_2
	lds R16,_RAW_begin_gain3_1
	xcall _Begin_Gain_Conversion
	sts _begin_gain+1,R17
	sts _begin_gain,R16
	.dbline 4933
; 	end_gain = End_Gain_Conversion(RAW_end_gain3_1, RAW_end_gain3_2);
	lds R18,_RAW_end_gain3_2
	lds R16,_RAW_end_gain3_1
	xcall _End_Gain_Conversion
	sts _end_gain+1,R17
	sts _end_gain,R16
	.dbline 4934
; 	original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream3);
	lds R16,_RAW_original_bitstream3
	xcall _Original_Bitstream_Conversion
	sts _original_bitstream,R16
	.dbline 4935
; 	copyright = Copyright_Conversion(RAW_copyright3);
	lds R16,_RAW_copyright3
	xcall _Copyright_Conversion
	sts _copyright,R16
	.dbline 4936
; 	DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter3);
	lds R16,_RAW_DC_highpass_filter3
	xcall _DC_Highpass_Filter_Conversion
	sts _DC_highpass_filter,R16
	.dbline 4937
; 	bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter3);
	lds R16,_RAW_bandwidth_lowpass_filter3
	xcall _Bandwidth_Lowpass_Filter_Conversion
	sts _bandwidth_lowpass_filter,R16
	.dbline 4938
; 	LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter3);
	lds R16,_RAW_LFE_lowpass_filter3
	xcall _LFE_Lowpass_Filter_Conversion
	sts _LFE_lowpass_filter,R16
	.dbline 4939
; 	surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn3);
	lds R16,_RAW_surround_3db_attn3
	xcall _Surround_3db_Attn_Conversion
	sts _surround_3db_attn,R16
	.dbline 4940
; 	surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift3);
	lds R16,_RAW_surround_90_phase_shift3
	xcall _Surround_Phase_Shift_Conversion
	sts _surround_90_phase_shift,R16
	.dbline 4942
; 	   
; 	if (RAW_extra_bitstream_mode1_3 != 0){
	lds R2,_RAW_extra_bitstream_mode1_3
	tst R2
	breq L1764
	.dbline 4942
	.dbline 4943
; 	   DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix3);
	lds R16,_RAW_DD_stereo_downmix3
	xcall _Dolby_Stereo_Downmix_Conversion
	sts _DD_stereo_downmix,R16
	.dbline 4944
; 	   if (DD_stereo_downmix != 0){
	tst R16
	breq L1766
	.dbline 4944
	.dbline 4945
; 	   	  DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix3);
	lds R16,_RAW_DD_lt_rt_surround_mix3
	xcall _Dolby_Lt_Rt_Surround_Conversion
	sts _DD_lt_rt_surround_mix,R16
	.dbline 4946
; 	   	  DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix3);
	lds R16,_RAW_DD_lt_rt_center_mix3
	xcall _Dolby_Lt_Rt_Center_Conversion
	sts _DD_lt_rt_center_mix,R16
	.dbline 4947
; 	   	  DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix3);
	lds R16,_RAW_DD_lo_ro_center_mix3
	xcall _Dolby_Lo_Ro_Center_Conversion
	sts _DD_lo_ro_center_mix,R16
	.dbline 4948
; 	   	  DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix3);
	lds R16,_RAW_DD_lo_ro_surround_mix3
	xcall _Dolby_Lo_Ro_Surround_Conversion
	sts _DD_lo_ro_surround_mix,R16
	.dbline 4949
; 	   	  }
	xjmp L1765
L1766:
	.dbline 4950
; 	   else{
	.dbline 4951
; 	   	  DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 4952
; 	   	  DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 4953
; 	   	  DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 4954
; 	   	  DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 4955
; 	   	  }
	.dbline 4956
; 	   }	
	xjmp L1765
L1764:
	.dbline 4957
; 	else{
	.dbline 4958
; 	   DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 4959
; 	   DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 4960
; 	   DD_stereo_downmix = NOT_AVAILABLE;
	sts _DD_stereo_downmix,R24
	.dbline 4961
; 	   DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 4962
; 	   DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 4963
; 	   }
L1765:
	.dbline 4965
; 	   
; 	if (RAW_extra_bitstream_mode2_3 != 0){
	lds R2,_RAW_extra_bitstream_mode2_3
	tst R2
	breq L1768
	.dbline 4965
	.dbline 4966
; 	   dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex3);
	lds R16,_RAW_dolby_surround_ex3
	xcall _Dolby_Surround_Ex_Conversion
	sts _dolby_surround_ex,R16
	.dbline 4967
; 	   dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone3);
	lds R16,_RAW_dolby_headphone3
	xcall _Dolby_Headphone_Conversion
	sts _dolby_headphone,R16
	.dbline 4968
; 	   ad_converter = AD_Converter_Conversion(RAW_ad_converter3);
	lds R16,_RAW_ad_converter3
	xcall _AD_Converter_Conversion
	sts _ad_converter,R16
	.dbline 4969
; 	   if (RAW_dynamic_range_gain_exist3 != 0)
	lds R2,_RAW_dynamic_range_gain_exist3
	tst R2
	breq L1770
	.dbline 4970
; 	   	  dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain3);
	lds R16,_RAW_dynamic_range_gain3
	xcall _Dynamic_Range_Gain_Conversion
	sts _dynamic_range_gain,R16
	xjmp L1771
L1770:
	.dbline 4972
; 	   else
; 	   	  dynamic_range_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _dynamic_range_gain,R24
L1771:
	.dbline 4974
; 		  
; 	   if (RAW_compression_gain_exist3 != 0)
	lds R2,_RAW_compression_gain_exist3
	tst R2
	breq L1772
	.dbline 4975
; 	   	  compression_gain = Compression_Gain_Conversion(RAW_compression_gain3);
	lds R16,_RAW_compression_gain3
	xcall _Compression_Gain_Conversion
	sts _compression_gain,R16
	xjmp L1769
L1772:
	.dbline 4977
; 	   else
; 	   	  compression_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _compression_gain,R24
	.dbline 4978
; 	   }
	xjmp L1769
L1768:
	.dbline 4980
; 	
; 	else{
	.dbline 4981
; 	   dolby_surround_ex = NOT_AVAILABLE;
	ldi R24,255
	sts _dolby_surround_ex,R24
	.dbline 4982
; 	   dolby_headphone = NOT_AVAILABLE;
	sts _dolby_headphone,R24
	.dbline 4983
; 	   ad_converter = NOT_AVAILABLE;
	sts _ad_converter,R24
	.dbline 4984
; 	   dynamic_range_gain = NOT_AVAILABLE;
	sts _dynamic_range_gain,R24
	.dbline 4985
; 	   compression_gain = NOT_AVAILABLE;
	sts _compression_gain,R24
	.dbline 4986
; 	   }
L1769:
	.dbline 4987
; 	if (RAW_audio_production_info3 != 0){
	lds R2,_RAW_audio_production_info3
	tst R2
	breq L1774
	.dbline 4987
	.dbline 4988
; 	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level3);
	lds R16,_RAW_DD_mix_level3
	xcall _Dolby_MixLevel_Conversion
	sts _mixlevel,R16
	.dbline 4989
; 	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type3);
	lds R16,_RAW_DD_room_type3
	xcall _Dolby_RoomType_Conversion
	sts _room_type,R16
	.dbline 4990
; 	   }
	xjmp L1775
L1774:
	.dbline 4991
; 	else{
	.dbline 4992
; 	   mixlevel = NOT_AVAILABLE;
	ldi R24,255
	sts _mixlevel,R24
	.dbline 4993
; 	   room_type = NOT_AVAILABLE;
	sts _room_type,R24
	.dbline 4994
; 	   }
L1775:
	.dbline 4996
; 	
; 	}
L1762:
	.dbline 4997
;  if (ProgramNumber == NO4){
	lds R24,_ProgramNumber
	cpi R24,52
	breq X68
	xjmp L1776
X68:
	.dbline 4997
	.dbline 4998
;  	Dolby_Dialogue_Normalization_Conversion4();
	xcall _Dolby_Dialogue_Normalization_Conversion4
	.dbline 4999
; 	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel4);
	lds R16,_RAW_center_mixlevel4
	xcall _Center_Mixlevel_Conversion
	sts _center_mixlevel,R16
	.dbline 5000
; 	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel4);
	lds R16,_RAW_surround_mixlevel4
	xcall _Surround_Mixlevel_Conversion
	sts _surround_mixlevel,R16
	.dbline 5001
; 	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode4);
	lds R16,_RAW_dolby_bitstream_mode4
	xcall _Dolby_Bitstream_Conversion
	sts _dolby_bitstream_mode,R16
	.dbline 5002
; 	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode4);
	lds R16,_RAW_dolby_surround_mode4
	xcall _Dolby_Surround_Conversion
	sts _dolby_surround_mode,R16
	.dbline 5003
; 	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation4);
	lds R16,_RAW_rf_overmodulation4
	xcall _RF_Overmodulation_Conversion
	sts _rf_overmodulation,R16
	.dbline 5004
; 	begin_gain = Begin_Gain_Conversion(RAW_begin_gain4_1, RAW_begin_gain4_2);
	lds R18,_RAW_begin_gain4_2
	lds R16,_RAW_begin_gain4_1
	xcall _Begin_Gain_Conversion
	sts _begin_gain+1,R17
	sts _begin_gain,R16
	.dbline 5005
; 	end_gain = End_Gain_Conversion(RAW_end_gain4_1, RAW_end_gain4_2);
	lds R18,_RAW_end_gain4_2
	lds R16,_RAW_end_gain4_1
	xcall _End_Gain_Conversion
	sts _end_gain+1,R17
	sts _end_gain,R16
	.dbline 5006
; 	original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream4);
	lds R16,_RAW_original_bitstream4
	xcall _Original_Bitstream_Conversion
	sts _original_bitstream,R16
	.dbline 5007
; 	copyright = Copyright_Conversion(RAW_copyright4);
	lds R16,_RAW_copyright4
	xcall _Copyright_Conversion
	sts _copyright,R16
	.dbline 5008
; 	DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter4);
	lds R16,_RAW_DC_highpass_filter4
	xcall _DC_Highpass_Filter_Conversion
	sts _DC_highpass_filter,R16
	.dbline 5009
; 	bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter4);
	lds R16,_RAW_bandwidth_lowpass_filter4
	xcall _Bandwidth_Lowpass_Filter_Conversion
	sts _bandwidth_lowpass_filter,R16
	.dbline 5010
; 	LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter4);
	lds R16,_RAW_LFE_lowpass_filter4
	xcall _LFE_Lowpass_Filter_Conversion
	sts _LFE_lowpass_filter,R16
	.dbline 5011
; 	surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn4);
	lds R16,_RAW_surround_3db_attn4
	xcall _Surround_3db_Attn_Conversion
	sts _surround_3db_attn,R16
	.dbline 5012
; 	surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift4);
	lds R16,_RAW_surround_90_phase_shift4
	xcall _Surround_Phase_Shift_Conversion
	sts _surround_90_phase_shift,R16
	.dbline 5014
; 	   
; 	if (RAW_extra_bitstream_mode1_4 != 0){
	lds R2,_RAW_extra_bitstream_mode1_4
	tst R2
	breq L1778
	.dbline 5014
	.dbline 5015
; 	   DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix4);
	lds R16,_RAW_DD_stereo_downmix4
	xcall _Dolby_Stereo_Downmix_Conversion
	sts _DD_stereo_downmix,R16
	.dbline 5016
; 	   if (DD_stereo_downmix != 0){
	tst R16
	breq L1780
	.dbline 5016
	.dbline 5017
; 	   	  DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix4);
	lds R16,_RAW_DD_lt_rt_surround_mix4
	xcall _Dolby_Lt_Rt_Surround_Conversion
	sts _DD_lt_rt_surround_mix,R16
	.dbline 5018
; 	   	  DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix4);
	lds R16,_RAW_DD_lt_rt_center_mix4
	xcall _Dolby_Lt_Rt_Center_Conversion
	sts _DD_lt_rt_center_mix,R16
	.dbline 5019
; 	   	  DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix4);
	lds R16,_RAW_DD_lo_ro_center_mix4
	xcall _Dolby_Lo_Ro_Center_Conversion
	sts _DD_lo_ro_center_mix,R16
	.dbline 5020
; 	   	  DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix4);
	lds R16,_RAW_DD_lo_ro_surround_mix4
	xcall _Dolby_Lo_Ro_Surround_Conversion
	sts _DD_lo_ro_surround_mix,R16
	.dbline 5021
; 		  }
	xjmp L1779
L1780:
	.dbline 5022
; 	   else{
	.dbline 5023
; 	      DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5024
; 	   	  DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5025
; 	   	  DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5026
; 	   	  DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5027
; 	   	  }
	.dbline 5028
; 	   }
	xjmp L1779
L1778:
	.dbline 5029
; 	else{
	.dbline 5030
; 	   DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5031
; 	   DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5032
; 	   DD_stereo_downmix = NOT_AVAILABLE;
	sts _DD_stereo_downmix,R24
	.dbline 5033
; 	   DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5034
; 	   DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5035
; 	   }
L1779:
	.dbline 5037
; 	   
; 	if (RAW_extra_bitstream_mode2_4 != 0){
	lds R2,_RAW_extra_bitstream_mode2_4
	tst R2
	breq L1782
	.dbline 5037
	.dbline 5038
; 	   dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex4);
	lds R16,_RAW_dolby_surround_ex4
	xcall _Dolby_Surround_Ex_Conversion
	sts _dolby_surround_ex,R16
	.dbline 5039
; 	   dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone4);
	lds R16,_RAW_dolby_headphone4
	xcall _Dolby_Headphone_Conversion
	sts _dolby_headphone,R16
	.dbline 5040
; 	   ad_converter = AD_Converter_Conversion(RAW_ad_converter4);
	lds R16,_RAW_ad_converter4
	xcall _AD_Converter_Conversion
	sts _ad_converter,R16
	.dbline 5041
; 	   if (RAW_dynamic_range_gain_exist4 != 0)
	lds R2,_RAW_dynamic_range_gain_exist4
	tst R2
	breq L1784
	.dbline 5042
; 	   	  dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain4);
	lds R16,_RAW_dynamic_range_gain4
	xcall _Dynamic_Range_Gain_Conversion
	sts _dynamic_range_gain,R16
	xjmp L1785
L1784:
	.dbline 5044
; 	   else
; 	   	  dynamic_range_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _dynamic_range_gain,R24
L1785:
	.dbline 5046
; 		  
; 	   if (RAW_compression_gain_exist4 != 0)
	lds R2,_RAW_compression_gain_exist4
	tst R2
	breq L1786
	.dbline 5047
; 	   	  compression_gain = Compression_Gain_Conversion(RAW_compression_gain4);
	lds R16,_RAW_compression_gain4
	xcall _Compression_Gain_Conversion
	sts _compression_gain,R16
	xjmp L1783
L1786:
	.dbline 5049
; 	   else
; 	   	  compression_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _compression_gain,R24
	.dbline 5050
; 	   }
	xjmp L1783
L1782:
	.dbline 5051
; 	else{
	.dbline 5052
; 	   dolby_surround_ex = NOT_AVAILABLE;
	ldi R24,255
	sts _dolby_surround_ex,R24
	.dbline 5053
; 	   dolby_headphone = NOT_AVAILABLE;
	sts _dolby_headphone,R24
	.dbline 5054
; 	   ad_converter = NOT_AVAILABLE;
	sts _ad_converter,R24
	.dbline 5055
; 	   dynamic_range_gain = NOT_AVAILABLE;
	sts _dynamic_range_gain,R24
	.dbline 5056
; 	   compression_gain = NOT_AVAILABLE;
	sts _compression_gain,R24
	.dbline 5057
; 	   }
L1783:
	.dbline 5059
; 	
; 	if (RAW_audio_production_info4 != 0){
	lds R2,_RAW_audio_production_info4
	tst R2
	breq L1788
	.dbline 5059
	.dbline 5060
; 	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level4);
	lds R16,_RAW_DD_mix_level4
	xcall _Dolby_MixLevel_Conversion
	sts _mixlevel,R16
	.dbline 5061
; 	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type4);
	lds R16,_RAW_DD_room_type4
	xcall _Dolby_RoomType_Conversion
	sts _room_type,R16
	.dbline 5062
; 	   }
	xjmp L1789
L1788:
	.dbline 5063
; 	else{
	.dbline 5064
; 	   mixlevel = NOT_AVAILABLE;
	ldi R24,255
	sts _mixlevel,R24
	.dbline 5065
; 	   room_type = NOT_AVAILABLE;
	sts _room_type,R24
	.dbline 5066
; 	   }
L1789:
	.dbline 5067
; 	}
L1776:
	.dbline 5068
;  if (ProgramNumber == NO5){
	lds R24,_ProgramNumber
	cpi R24,53
	breq X69
	xjmp L1790
X69:
	.dbline 5068
	.dbline 5069
;  	Dolby_Dialogue_Normalization_Conversion5();
	xcall _Dolby_Dialogue_Normalization_Conversion5
	.dbline 5070
; 	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel5);
	lds R16,_RAW_center_mixlevel5
	xcall _Center_Mixlevel_Conversion
	sts _center_mixlevel,R16
	.dbline 5071
; 	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel5);
	lds R16,_RAW_surround_mixlevel5
	xcall _Surround_Mixlevel_Conversion
	sts _surround_mixlevel,R16
	.dbline 5072
; 	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode5);
	lds R16,_RAW_dolby_bitstream_mode5
	xcall _Dolby_Bitstream_Conversion
	sts _dolby_bitstream_mode,R16
	.dbline 5073
; 	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode5);
	lds R16,_RAW_dolby_surround_mode5
	xcall _Dolby_Surround_Conversion
	sts _dolby_surround_mode,R16
	.dbline 5074
; 	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation5);
	lds R16,_RAW_rf_overmodulation5
	xcall _RF_Overmodulation_Conversion
	sts _rf_overmodulation,R16
	.dbline 5075
; 	begin_gain = Begin_Gain_Conversion(RAW_begin_gain5_1, RAW_begin_gain5_2);
	lds R18,_RAW_begin_gain5_2
	lds R16,_RAW_begin_gain5_1
	xcall _Begin_Gain_Conversion
	sts _begin_gain+1,R17
	sts _begin_gain,R16
	.dbline 5076
; 	end_gain = End_Gain_Conversion(RAW_end_gain5_1, RAW_end_gain5_2);
	lds R18,_RAW_end_gain5_2
	lds R16,_RAW_end_gain5_1
	xcall _End_Gain_Conversion
	sts _end_gain+1,R17
	sts _end_gain,R16
	.dbline 5077
; 	original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream5);
	lds R16,_RAW_original_bitstream5
	xcall _Original_Bitstream_Conversion
	sts _original_bitstream,R16
	.dbline 5078
; 	copyright = Copyright_Conversion(RAW_copyright5);
	lds R16,_RAW_copyright5
	xcall _Copyright_Conversion
	sts _copyright,R16
	.dbline 5079
; 	DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter5);
	lds R16,_RAW_DC_highpass_filter5
	xcall _DC_Highpass_Filter_Conversion
	sts _DC_highpass_filter,R16
	.dbline 5080
; 	bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter5);
	lds R16,_RAW_bandwidth_lowpass_filter5
	xcall _Bandwidth_Lowpass_Filter_Conversion
	sts _bandwidth_lowpass_filter,R16
	.dbline 5081
; 	LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter5);
	lds R16,_RAW_LFE_lowpass_filter5
	xcall _LFE_Lowpass_Filter_Conversion
	sts _LFE_lowpass_filter,R16
	.dbline 5082
; 	surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn5);
	lds R16,_RAW_surround_3db_attn5
	xcall _Surround_3db_Attn_Conversion
	sts _surround_3db_attn,R16
	.dbline 5083
; 	surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift5);
	lds R16,_RAW_surround_90_phase_shift5
	xcall _Surround_Phase_Shift_Conversion
	sts _surround_90_phase_shift,R16
	.dbline 5085
; 	   
; 	if (RAW_extra_bitstream_mode1_5 != 0){
	lds R2,_RAW_extra_bitstream_mode1_5
	tst R2
	breq L1792
	.dbline 5085
	.dbline 5086
; 	   DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix5);
	lds R16,_RAW_DD_stereo_downmix5
	xcall _Dolby_Stereo_Downmix_Conversion
	sts _DD_stereo_downmix,R16
	.dbline 5087
; 	   if (DD_stereo_downmix != 0){
	tst R16
	breq L1794
	.dbline 5087
	.dbline 5088
; 	   	  DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix5);
	lds R16,_RAW_DD_lt_rt_surround_mix5
	xcall _Dolby_Lt_Rt_Surround_Conversion
	sts _DD_lt_rt_surround_mix,R16
	.dbline 5089
; 	   	  DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix5);
	lds R16,_RAW_DD_lt_rt_center_mix5
	xcall _Dolby_Lt_Rt_Center_Conversion
	sts _DD_lt_rt_center_mix,R16
	.dbline 5090
; 	   	  DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix5);
	lds R16,_RAW_DD_lo_ro_center_mix5
	xcall _Dolby_Lo_Ro_Center_Conversion
	sts _DD_lo_ro_center_mix,R16
	.dbline 5091
; 	   	  DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix5);
	lds R16,_RAW_DD_lo_ro_surround_mix5
	xcall _Dolby_Lo_Ro_Surround_Conversion
	sts _DD_lo_ro_surround_mix,R16
	.dbline 5092
; 	   	  }
	xjmp L1793
L1794:
	.dbline 5093
; 	   else{
	.dbline 5094
; 	      DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5095
; 	   	  DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5096
; 	   	  DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5097
; 	   	  DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5098
; 	   	  }
	.dbline 5099
; 	   }
	xjmp L1793
L1792:
	.dbline 5100
; 	else{
	.dbline 5101
; 	   DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5102
; 	   DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5103
; 	   DD_stereo_downmix = NOT_AVAILABLE;
	sts _DD_stereo_downmix,R24
	.dbline 5104
; 	   DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5105
; 	   DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5106
; 	   }
L1793:
	.dbline 5108
; 	   
; 	if (RAW_extra_bitstream_mode2_5 != 0){
	lds R2,_RAW_extra_bitstream_mode2_5
	tst R2
	breq L1796
	.dbline 5108
	.dbline 5109
; 	   dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex5);
	lds R16,_RAW_dolby_surround_ex5
	xcall _Dolby_Surround_Ex_Conversion
	sts _dolby_surround_ex,R16
	.dbline 5110
; 	   dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone5);
	lds R16,_RAW_dolby_headphone5
	xcall _Dolby_Headphone_Conversion
	sts _dolby_headphone,R16
	.dbline 5111
; 	   ad_converter = AD_Converter_Conversion(RAW_ad_converter5);
	lds R16,_RAW_ad_converter5
	xcall _AD_Converter_Conversion
	sts _ad_converter,R16
	.dbline 5112
; 	   if (RAW_dynamic_range_gain_exist5 != 0)
	lds R2,_RAW_dynamic_range_gain_exist5
	tst R2
	breq L1798
	.dbline 5113
; 	   	  dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain5);
	lds R16,_RAW_dynamic_range_gain5
	xcall _Dynamic_Range_Gain_Conversion
	sts _dynamic_range_gain,R16
	xjmp L1799
L1798:
	.dbline 5115
; 	   else
; 	   	  dynamic_range_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _dynamic_range_gain,R24
L1799:
	.dbline 5117
; 		  
; 	   if (RAW_compression_gain_exist5 != 0)
	lds R2,_RAW_compression_gain_exist5
	tst R2
	breq L1800
	.dbline 5118
; 	   	  compression_gain = Compression_Gain_Conversion(RAW_compression_gain5);
	lds R16,_RAW_compression_gain5
	xcall _Compression_Gain_Conversion
	sts _compression_gain,R16
	xjmp L1797
L1800:
	.dbline 5120
; 	   else
; 	   	  compression_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _compression_gain,R24
	.dbline 5121
; 	   }
	xjmp L1797
L1796:
	.dbline 5122
; 	else{
	.dbline 5123
; 	   dolby_surround_ex = NOT_AVAILABLE;
	ldi R24,255
	sts _dolby_surround_ex,R24
	.dbline 5124
; 	   dolby_headphone = NOT_AVAILABLE;
	sts _dolby_headphone,R24
	.dbline 5125
; 	   ad_converter = NOT_AVAILABLE;
	sts _ad_converter,R24
	.dbline 5126
; 	   dynamic_range_gain = NOT_AVAILABLE;
	sts _dynamic_range_gain,R24
	.dbline 5127
; 	   compression_gain = NOT_AVAILABLE;
	sts _compression_gain,R24
	.dbline 5128
; 	   }
L1797:
	.dbline 5130
; 	   
; 	if (RAW_audio_production_info5 != 0){
	lds R2,_RAW_audio_production_info5
	tst R2
	breq L1802
	.dbline 5130
	.dbline 5131
; 	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level5);
	lds R16,_RAW_DD_mix_level5
	xcall _Dolby_MixLevel_Conversion
	sts _mixlevel,R16
	.dbline 5132
; 	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type5);
	lds R16,_RAW_DD_room_type5
	xcall _Dolby_RoomType_Conversion
	sts _room_type,R16
	.dbline 5133
; 	   }
	xjmp L1803
L1802:
	.dbline 5134
; 	else{
	.dbline 5135
; 	   mixlevel = NOT_AVAILABLE;
	ldi R24,255
	sts _mixlevel,R24
	.dbline 5136
; 	   room_type = NOT_AVAILABLE;
	sts _room_type,R24
	.dbline 5137
; 	   }
L1803:
	.dbline 5138
; 	}
L1790:
	.dbline 5139
;  if (ProgramNumber == NO6){
	lds R24,_ProgramNumber
	cpi R24,54
	breq X70
	xjmp L1804
X70:
	.dbline 5139
	.dbline 5140
;  	Dolby_Dialogue_Normalization_Conversion6();
	xcall _Dolby_Dialogue_Normalization_Conversion6
	.dbline 5141
; 	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel6);
	lds R16,_RAW_center_mixlevel6
	xcall _Center_Mixlevel_Conversion
	sts _center_mixlevel,R16
	.dbline 5142
; 	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel6);
	lds R16,_RAW_surround_mixlevel6
	xcall _Surround_Mixlevel_Conversion
	sts _surround_mixlevel,R16
	.dbline 5143
; 	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode6);
	lds R16,_RAW_dolby_bitstream_mode6
	xcall _Dolby_Bitstream_Conversion
	sts _dolby_bitstream_mode,R16
	.dbline 5144
; 	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode6);
	lds R16,_RAW_dolby_surround_mode6
	xcall _Dolby_Surround_Conversion
	sts _dolby_surround_mode,R16
	.dbline 5145
; 	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation6);
	lds R16,_RAW_rf_overmodulation6
	xcall _RF_Overmodulation_Conversion
	sts _rf_overmodulation,R16
	.dbline 5146
; 	begin_gain = Begin_Gain_Conversion(RAW_begin_gain6_1, RAW_begin_gain6_2);
	lds R18,_RAW_begin_gain6_2
	lds R16,_RAW_begin_gain6_1
	xcall _Begin_Gain_Conversion
	sts _begin_gain+1,R17
	sts _begin_gain,R16
	.dbline 5147
; 	end_gain = End_Gain_Conversion(RAW_end_gain6_1, RAW_end_gain6_2);
	lds R18,_RAW_end_gain6_2
	lds R16,_RAW_end_gain6_1
	xcall _End_Gain_Conversion
	sts _end_gain+1,R17
	sts _end_gain,R16
	.dbline 5148
; 	original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream6);
	lds R16,_RAW_original_bitstream6
	xcall _Original_Bitstream_Conversion
	sts _original_bitstream,R16
	.dbline 5149
; 	copyright = Copyright_Conversion(RAW_copyright6);
	lds R16,_RAW_copyright6
	xcall _Copyright_Conversion
	sts _copyright,R16
	.dbline 5150
; 	DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter6);
	lds R16,_RAW_DC_highpass_filter6
	xcall _DC_Highpass_Filter_Conversion
	sts _DC_highpass_filter,R16
	.dbline 5151
; 	bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter6);
	lds R16,_RAW_bandwidth_lowpass_filter6
	xcall _Bandwidth_Lowpass_Filter_Conversion
	sts _bandwidth_lowpass_filter,R16
	.dbline 5152
; 	LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter6);
	lds R16,_RAW_LFE_lowpass_filter6
	xcall _LFE_Lowpass_Filter_Conversion
	sts _LFE_lowpass_filter,R16
	.dbline 5153
; 	surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn6);
	lds R16,_RAW_surround_3db_attn6
	xcall _Surround_3db_Attn_Conversion
	sts _surround_3db_attn,R16
	.dbline 5154
; 	surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift6);
	lds R16,_RAW_surround_90_phase_shift6
	xcall _Surround_Phase_Shift_Conversion
	sts _surround_90_phase_shift,R16
	.dbline 5156
; 	   
; 	if (RAW_extra_bitstream_mode1_6 != 0){
	lds R2,_RAW_extra_bitstream_mode1_6
	tst R2
	breq L1806
	.dbline 5156
	.dbline 5157
; 	   DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix6);
	lds R16,_RAW_DD_stereo_downmix6
	xcall _Dolby_Stereo_Downmix_Conversion
	sts _DD_stereo_downmix,R16
	.dbline 5158
; 	   if (DD_stereo_downmix != 0){
	tst R16
	breq L1808
	.dbline 5158
	.dbline 5159
; 	   	  DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix6);
	lds R16,_RAW_DD_lt_rt_surround_mix6
	xcall _Dolby_Lt_Rt_Surround_Conversion
	sts _DD_lt_rt_surround_mix,R16
	.dbline 5160
; 	   	  DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix6);
	lds R16,_RAW_DD_lt_rt_center_mix6
	xcall _Dolby_Lt_Rt_Center_Conversion
	sts _DD_lt_rt_center_mix,R16
	.dbline 5161
; 	   	  DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix6);
	lds R16,_RAW_DD_lo_ro_center_mix6
	xcall _Dolby_Lo_Ro_Center_Conversion
	sts _DD_lo_ro_center_mix,R16
	.dbline 5162
; 	   	  DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix6);
	lds R16,_RAW_DD_lo_ro_surround_mix6
	xcall _Dolby_Lo_Ro_Surround_Conversion
	sts _DD_lo_ro_surround_mix,R16
	.dbline 5163
; 		  }
	xjmp L1807
L1808:
	.dbline 5164
; 	   else{
	.dbline 5165
; 	      DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5166
; 	   	  DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5167
; 	   	  DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5168
; 	   	  DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5169
; 	   	  }
	.dbline 5170
; 	   }
	xjmp L1807
L1806:
	.dbline 5171
; 	else{
	.dbline 5172
; 	   DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5173
; 	   DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5174
; 	   DD_stereo_downmix = NOT_AVAILABLE;
	sts _DD_stereo_downmix,R24
	.dbline 5175
; 	   DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5176
; 	   DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5177
; 	   }
L1807:
	.dbline 5179
; 	   
; 	if (RAW_extra_bitstream_mode2_6 != 0){
	lds R2,_RAW_extra_bitstream_mode2_6
	tst R2
	breq L1810
	.dbline 5179
	.dbline 5180
; 	   dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex6);
	lds R16,_RAW_dolby_surround_ex6
	xcall _Dolby_Surround_Ex_Conversion
	sts _dolby_surround_ex,R16
	.dbline 5181
; 	   dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone6);
	lds R16,_RAW_dolby_headphone6
	xcall _Dolby_Headphone_Conversion
	sts _dolby_headphone,R16
	.dbline 5182
; 	   ad_converter = AD_Converter_Conversion(RAW_ad_converter6);
	lds R16,_RAW_ad_converter6
	xcall _AD_Converter_Conversion
	sts _ad_converter,R16
	.dbline 5183
; 	   if (RAW_dynamic_range_gain_exist6 != 0)
	lds R2,_RAW_dynamic_range_gain_exist6
	tst R2
	breq L1812
	.dbline 5184
; 	   	  dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain6);
	lds R16,_RAW_dynamic_range_gain6
	xcall _Dynamic_Range_Gain_Conversion
	sts _dynamic_range_gain,R16
	xjmp L1813
L1812:
	.dbline 5186
; 	   else
; 	   	  dynamic_range_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _dynamic_range_gain,R24
L1813:
	.dbline 5188
; 		  
; 	   if (RAW_compression_gain_exist6 != 0)
	lds R2,_RAW_compression_gain_exist6
	tst R2
	breq L1814
	.dbline 5189
; 	   	  compression_gain = Compression_Gain_Conversion(RAW_compression_gain6);
	lds R16,_RAW_compression_gain6
	xcall _Compression_Gain_Conversion
	sts _compression_gain,R16
	xjmp L1811
L1814:
	.dbline 5191
; 	   else
; 	   	  compression_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _compression_gain,R24
	.dbline 5192
; 	   }
	xjmp L1811
L1810:
	.dbline 5193
; 	else{
	.dbline 5194
; 	   dolby_surround_ex = NOT_AVAILABLE;
	ldi R24,255
	sts _dolby_surround_ex,R24
	.dbline 5195
; 	   dolby_headphone = NOT_AVAILABLE;
	sts _dolby_headphone,R24
	.dbline 5196
; 	   ad_converter = NOT_AVAILABLE;
	sts _ad_converter,R24
	.dbline 5197
; 	   dynamic_range_gain = NOT_AVAILABLE;
	sts _dynamic_range_gain,R24
	.dbline 5198
; 	   compression_gain = NOT_AVAILABLE;
	sts _compression_gain,R24
	.dbline 5199
; 	   }
L1811:
	.dbline 5200
; 	if (RAW_audio_production_info6 != 0){
	lds R2,_RAW_audio_production_info6
	tst R2
	breq L1816
	.dbline 5200
	.dbline 5201
; 	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level6);
	lds R16,_RAW_DD_mix_level6
	xcall _Dolby_MixLevel_Conversion
	sts _mixlevel,R16
	.dbline 5202
; 	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type6);
	lds R16,_RAW_DD_room_type6
	xcall _Dolby_RoomType_Conversion
	sts _room_type,R16
	.dbline 5203
; 	   }
	xjmp L1817
L1816:
	.dbline 5204
; 	else{
	.dbline 5205
; 	   mixlevel = NOT_AVAILABLE;
	ldi R24,255
	sts _mixlevel,R24
	.dbline 5206
; 	   room_type = NOT_AVAILABLE;
	sts _room_type,R24
	.dbline 5207
; 	   }
L1817:
	.dbline 5208
; 	}
L1804:
	.dbline 5209
;  if (ProgramNumber == NO7){
	lds R24,_ProgramNumber
	cpi R24,55
	breq X71
	xjmp L1818
X71:
	.dbline 5209
	.dbline 5210
;  	Dolby_Dialogue_Normalization_Conversion7();
	xcall _Dolby_Dialogue_Normalization_Conversion7
	.dbline 5211
; 	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel7);
	lds R16,_RAW_center_mixlevel7
	xcall _Center_Mixlevel_Conversion
	sts _center_mixlevel,R16
	.dbline 5212
; 	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel7);
	lds R16,_RAW_surround_mixlevel7
	xcall _Surround_Mixlevel_Conversion
	sts _surround_mixlevel,R16
	.dbline 5213
; 	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode7);
	lds R16,_RAW_dolby_bitstream_mode7
	xcall _Dolby_Bitstream_Conversion
	sts _dolby_bitstream_mode,R16
	.dbline 5214
; 	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode7);
	lds R16,_RAW_dolby_surround_mode7
	xcall _Dolby_Surround_Conversion
	sts _dolby_surround_mode,R16
	.dbline 5215
; 	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation7);
	lds R16,_RAW_rf_overmodulation7
	xcall _RF_Overmodulation_Conversion
	sts _rf_overmodulation,R16
	.dbline 5216
; 	begin_gain = Begin_Gain_Conversion(RAW_begin_gain7_1, RAW_begin_gain7_2);
	lds R18,_RAW_begin_gain7_2
	lds R16,_RAW_begin_gain7_1
	xcall _Begin_Gain_Conversion
	sts _begin_gain+1,R17
	sts _begin_gain,R16
	.dbline 5217
; 	end_gain = End_Gain_Conversion(RAW_end_gain7_1, RAW_end_gain7_2);
	lds R18,_RAW_end_gain7_2
	lds R16,_RAW_end_gain7_1
	xcall _End_Gain_Conversion
	sts _end_gain+1,R17
	sts _end_gain,R16
	.dbline 5218
; 	original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream7);
	lds R16,_RAW_original_bitstream7
	xcall _Original_Bitstream_Conversion
	sts _original_bitstream,R16
	.dbline 5219
; 	copyright = Copyright_Conversion(RAW_copyright7);
	lds R16,_RAW_copyright7
	xcall _Copyright_Conversion
	sts _copyright,R16
	.dbline 5220
; 	DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter7);
	lds R16,_RAW_DC_highpass_filter7
	xcall _DC_Highpass_Filter_Conversion
	sts _DC_highpass_filter,R16
	.dbline 5221
; 	bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter7);
	lds R16,_RAW_bandwidth_lowpass_filter7
	xcall _Bandwidth_Lowpass_Filter_Conversion
	sts _bandwidth_lowpass_filter,R16
	.dbline 5222
; 	LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter7);
	lds R16,_RAW_LFE_lowpass_filter7
	xcall _LFE_Lowpass_Filter_Conversion
	sts _LFE_lowpass_filter,R16
	.dbline 5223
; 	surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn7);
	lds R16,_RAW_surround_3db_attn7
	xcall _Surround_3db_Attn_Conversion
	sts _surround_3db_attn,R16
	.dbline 5224
; 	surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift7);
	lds R16,_RAW_surround_90_phase_shift7
	xcall _Surround_Phase_Shift_Conversion
	sts _surround_90_phase_shift,R16
	.dbline 5226
; 	   
; 	if (RAW_extra_bitstream_mode1_7 != 0){
	lds R2,_RAW_extra_bitstream_mode1_7
	tst R2
	breq L1820
	.dbline 5226
	.dbline 5227
; 	   DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix7);
	lds R16,_RAW_DD_stereo_downmix7
	xcall _Dolby_Stereo_Downmix_Conversion
	sts _DD_stereo_downmix,R16
	.dbline 5228
; 	   if (DD_stereo_downmix != 0){
	tst R16
	breq L1822
	.dbline 5228
	.dbline 5229
; 	   	  DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix7);
	lds R16,_RAW_DD_lt_rt_surround_mix7
	xcall _Dolby_Lt_Rt_Surround_Conversion
	sts _DD_lt_rt_surround_mix,R16
	.dbline 5230
; 	   	  DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix7);
	lds R16,_RAW_DD_lt_rt_center_mix7
	xcall _Dolby_Lt_Rt_Center_Conversion
	sts _DD_lt_rt_center_mix,R16
	.dbline 5231
; 	   	  DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix7);
	lds R16,_RAW_DD_lo_ro_center_mix7
	xcall _Dolby_Lo_Ro_Center_Conversion
	sts _DD_lo_ro_center_mix,R16
	.dbline 5232
; 	   	  DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix7);
	lds R16,_RAW_DD_lo_ro_surround_mix7
	xcall _Dolby_Lo_Ro_Surround_Conversion
	sts _DD_lo_ro_surround_mix,R16
	.dbline 5233
; 	   	  }
	xjmp L1821
L1822:
	.dbline 5234
; 	   else{
	.dbline 5235
; 	      DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5236
; 	   	  DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5237
; 	   	  DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5238
; 	   	  DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5239
; 	   	  }
	.dbline 5240
; 	   }
	xjmp L1821
L1820:
	.dbline 5241
; 	else{
	.dbline 5242
; 	   DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5243
; 	   DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5244
; 	   DD_stereo_downmix = NOT_AVAILABLE;
	sts _DD_stereo_downmix,R24
	.dbline 5245
; 	   DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5246
; 	   DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5247
; 	   }
L1821:
	.dbline 5249
; 	   
; 	if (RAW_extra_bitstream_mode2_7 != 0){
	lds R2,_RAW_extra_bitstream_mode2_7
	tst R2
	breq L1824
	.dbline 5249
	.dbline 5250
; 	   dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex7);
	lds R16,_RAW_dolby_surround_ex7
	xcall _Dolby_Surround_Ex_Conversion
	sts _dolby_surround_ex,R16
	.dbline 5251
; 	   dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone7);
	lds R16,_RAW_dolby_headphone7
	xcall _Dolby_Headphone_Conversion
	sts _dolby_headphone,R16
	.dbline 5252
; 	   ad_converter = AD_Converter_Conversion(RAW_ad_converter7);
	lds R16,_RAW_ad_converter7
	xcall _AD_Converter_Conversion
	sts _ad_converter,R16
	.dbline 5253
; 	   if (RAW_dynamic_range_gain_exist7 != 0)
	lds R2,_RAW_dynamic_range_gain_exist7
	tst R2
	breq L1826
	.dbline 5254
; 	   	  dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain7);
	lds R16,_RAW_dynamic_range_gain7
	xcall _Dynamic_Range_Gain_Conversion
	sts _dynamic_range_gain,R16
	xjmp L1827
L1826:
	.dbline 5256
; 	   else
; 	   	  dynamic_range_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _dynamic_range_gain,R24
L1827:
	.dbline 5258
; 		  
; 	   if (RAW_compression_gain_exist7 != 0)
	lds R2,_RAW_compression_gain_exist7
	tst R2
	breq L1828
	.dbline 5259
; 	   	  compression_gain = Compression_Gain_Conversion(RAW_compression_gain7);
	lds R16,_RAW_compression_gain7
	xcall _Compression_Gain_Conversion
	sts _compression_gain,R16
	xjmp L1825
L1828:
	.dbline 5261
; 	   else
; 	   	  compression_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _compression_gain,R24
	.dbline 5262
; 	   }
	xjmp L1825
L1824:
	.dbline 5263
; 	else{
	.dbline 5264
; 	   dolby_surround_ex = NOT_AVAILABLE;
	ldi R24,255
	sts _dolby_surround_ex,R24
	.dbline 5265
; 	   dolby_headphone = NOT_AVAILABLE;
	sts _dolby_headphone,R24
	.dbline 5266
; 	   ad_converter = NOT_AVAILABLE;
	sts _ad_converter,R24
	.dbline 5267
; 	   dynamic_range_gain = NOT_AVAILABLE;
	sts _dynamic_range_gain,R24
	.dbline 5268
; 	   compression_gain = NOT_AVAILABLE;
	sts _compression_gain,R24
	.dbline 5269
; 	   }
L1825:
	.dbline 5271
; 	   
; 	if (RAW_audio_production_info7 != 0){
	lds R2,_RAW_audio_production_info7
	tst R2
	breq L1830
	.dbline 5271
	.dbline 5272
; 	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level7);
	lds R16,_RAW_DD_mix_level7
	xcall _Dolby_MixLevel_Conversion
	sts _mixlevel,R16
	.dbline 5273
; 	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type7);
	lds R16,_RAW_DD_room_type7
	xcall _Dolby_RoomType_Conversion
	sts _room_type,R16
	.dbline 5274
; 	   }
	xjmp L1831
L1830:
	.dbline 5275
; 	else{
	.dbline 5276
; 	   mixlevel = NOT_AVAILABLE;
	ldi R24,255
	sts _mixlevel,R24
	.dbline 5277
; 	   room_type = NOT_AVAILABLE;
	sts _room_type,R24
	.dbline 5278
; 	   }
L1831:
	.dbline 5279
; 	}
L1818:
	.dbline 5280
;  if (ProgramNumber == NO8){
	lds R24,_ProgramNumber
	cpi R24,56
	breq X72
	xjmp L1832
X72:
	.dbline 5280
	.dbline 5281
;  	Dolby_Dialogue_Normalization_Conversion8();
	xcall _Dolby_Dialogue_Normalization_Conversion8
	.dbline 5282
; 	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel8);
	lds R16,_RAW_center_mixlevel8
	xcall _Center_Mixlevel_Conversion
	sts _center_mixlevel,R16
	.dbline 5283
; 	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel8);
	lds R16,_RAW_surround_mixlevel8
	xcall _Surround_Mixlevel_Conversion
	sts _surround_mixlevel,R16
	.dbline 5284
; 	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode8);
	lds R16,_RAW_dolby_bitstream_mode8
	xcall _Dolby_Bitstream_Conversion
	sts _dolby_bitstream_mode,R16
	.dbline 5285
; 	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode8);
	lds R16,_RAW_dolby_surround_mode8
	xcall _Dolby_Surround_Conversion
	sts _dolby_surround_mode,R16
	.dbline 5286
; 	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation8);
	lds R16,_RAW_rf_overmodulation8
	xcall _RF_Overmodulation_Conversion
	sts _rf_overmodulation,R16
	.dbline 5287
; 	begin_gain = Begin_Gain_Conversion(RAW_begin_gain8_1, RAW_begin_gain8_2);
	lds R18,_RAW_begin_gain8_2
	lds R16,_RAW_begin_gain8_1
	xcall _Begin_Gain_Conversion
	sts _begin_gain+1,R17
	sts _begin_gain,R16
	.dbline 5288
; 	end_gain = End_Gain_Conversion(RAW_end_gain8_1, RAW_end_gain8_2);
	lds R18,_RAW_end_gain8_2
	lds R16,_RAW_end_gain8_1
	xcall _End_Gain_Conversion
	sts _end_gain+1,R17
	sts _end_gain,R16
	.dbline 5289
; 	original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream8);
	lds R16,_RAW_original_bitstream8
	xcall _Original_Bitstream_Conversion
	sts _original_bitstream,R16
	.dbline 5290
; 	copyright = Copyright_Conversion(RAW_copyright8);
	lds R16,_RAW_copyright8
	xcall _Copyright_Conversion
	sts _copyright,R16
	.dbline 5291
; 	DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter8);
	lds R16,_RAW_DC_highpass_filter8
	xcall _DC_Highpass_Filter_Conversion
	sts _DC_highpass_filter,R16
	.dbline 5292
; 	bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter8);
	lds R16,_RAW_bandwidth_lowpass_filter8
	xcall _Bandwidth_Lowpass_Filter_Conversion
	sts _bandwidth_lowpass_filter,R16
	.dbline 5293
; 	LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter8);
	lds R16,_RAW_LFE_lowpass_filter8
	xcall _LFE_Lowpass_Filter_Conversion
	sts _LFE_lowpass_filter,R16
	.dbline 5294
; 	surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn8);
	lds R16,_RAW_surround_3db_attn8
	xcall _Surround_3db_Attn_Conversion
	sts _surround_3db_attn,R16
	.dbline 5295
; 	surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift8);
	lds R16,_RAW_surround_90_phase_shift8
	xcall _Surround_Phase_Shift_Conversion
	sts _surround_90_phase_shift,R16
	.dbline 5297
; 	   
; 	if (RAW_extra_bitstream_mode1_8 != 0){
	lds R2,_RAW_extra_bitstream_mode1_8
	tst R2
	breq L1834
	.dbline 5297
	.dbline 5298
; 	   DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix8);
	lds R16,_RAW_DD_stereo_downmix8
	xcall _Dolby_Stereo_Downmix_Conversion
	sts _DD_stereo_downmix,R16
	.dbline 5299
; 	   if (DD_stereo_downmix != 0){
	tst R16
	breq L1836
	.dbline 5299
	.dbline 5300
; 	   	  DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix8);
	lds R16,_RAW_DD_lt_rt_surround_mix8
	xcall _Dolby_Lt_Rt_Surround_Conversion
	sts _DD_lt_rt_surround_mix,R16
	.dbline 5301
; 	   	  DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix8);
	lds R16,_RAW_DD_lt_rt_center_mix8
	xcall _Dolby_Lt_Rt_Center_Conversion
	sts _DD_lt_rt_center_mix,R16
	.dbline 5302
; 	   	  DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix8);
	lds R16,_RAW_DD_lo_ro_center_mix8
	xcall _Dolby_Lo_Ro_Center_Conversion
	sts _DD_lo_ro_center_mix,R16
	.dbline 5303
; 	   	  DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix8);
	lds R16,_RAW_DD_lo_ro_surround_mix8
	xcall _Dolby_Lo_Ro_Surround_Conversion
	sts _DD_lo_ro_surround_mix,R16
	.dbline 5304
; 		  }
	xjmp L1835
L1836:
	.dbline 5305
; 	   else{
	.dbline 5306
; 	      DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5307
; 	   	  DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5308
; 	   	  DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5309
; 	   	  DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5310
; 	   	  }
	.dbline 5311
; 	   }
	xjmp L1835
L1834:
	.dbline 5312
; 	else{
	.dbline 5313
; 	   DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5314
; 	   DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5315
; 	   DD_stereo_downmix = NOT_AVAILABLE;
	sts _DD_stereo_downmix,R24
	.dbline 5316
; 	   DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5317
; 	   DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5318
; 	   }
L1835:
	.dbline 5320
; 	   
; 	if (RAW_extra_bitstream_mode2_8 != 0){
	lds R2,_RAW_extra_bitstream_mode2_8
	tst R2
	breq L1838
	.dbline 5320
	.dbline 5321
; 	   dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex8);
	lds R16,_RAW_dolby_surround_ex8
	xcall _Dolby_Surround_Ex_Conversion
	sts _dolby_surround_ex,R16
	.dbline 5322
; 	   dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone8);
	lds R16,_RAW_dolby_headphone8
	xcall _Dolby_Headphone_Conversion
	sts _dolby_headphone,R16
	.dbline 5323
; 	   ad_converter = AD_Converter_Conversion(RAW_ad_converter8);
	lds R16,_RAW_ad_converter8
	xcall _AD_Converter_Conversion
	sts _ad_converter,R16
	.dbline 5324
; 	   if (RAW_dynamic_range_gain_exist8 != 0)
	lds R2,_RAW_dynamic_range_gain_exist8
	tst R2
	breq L1840
	.dbline 5325
; 	   	  dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain8);
	lds R16,_RAW_dynamic_range_gain8
	xcall _Dynamic_Range_Gain_Conversion
	sts _dynamic_range_gain,R16
	xjmp L1841
L1840:
	.dbline 5327
; 	   else
; 	   	  dynamic_range_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _dynamic_range_gain,R24
L1841:
	.dbline 5329
; 		  
; 	   if (RAW_compression_gain_exist8 != 0)
	lds R2,_RAW_compression_gain_exist8
	tst R2
	breq L1842
	.dbline 5330
; 	   	  compression_gain = Compression_Gain_Conversion(RAW_compression_gain8);
	lds R16,_RAW_compression_gain8
	xcall _Compression_Gain_Conversion
	sts _compression_gain,R16
	xjmp L1839
L1842:
	.dbline 5332
; 	   else
; 	   	  compression_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _compression_gain,R24
	.dbline 5333
; 	   }
	xjmp L1839
L1838:
	.dbline 5334
; 	else{
	.dbline 5335
; 	   dolby_surround_ex = NOT_AVAILABLE;
	ldi R24,255
	sts _dolby_surround_ex,R24
	.dbline 5336
; 	   dolby_headphone = NOT_AVAILABLE;
	sts _dolby_headphone,R24
	.dbline 5337
; 	   ad_converter = NOT_AVAILABLE;
	sts _ad_converter,R24
	.dbline 5338
; 	   dynamic_range_gain = NOT_AVAILABLE;
	sts _dynamic_range_gain,R24
	.dbline 5339
; 	   compression_gain = NOT_AVAILABLE;
	sts _compression_gain,R24
	.dbline 5340
; 	   }
L1839:
	.dbline 5341
; 	if (RAW_audio_production_info8 != 0){
	lds R2,_RAW_audio_production_info8
	tst R2
	breq L1844
	.dbline 5341
	.dbline 5342
; 	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level8);
	lds R16,_RAW_DD_mix_level8
	xcall _Dolby_MixLevel_Conversion
	sts _mixlevel,R16
	.dbline 5343
; 	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type8);
	lds R16,_RAW_DD_room_type8
	xcall _Dolby_RoomType_Conversion
	sts _room_type,R16
	.dbline 5344
; 	   }
	xjmp L1845
L1844:
	.dbline 5345
; 	else{
	.dbline 5346
; 	   mixlevel = NOT_AVAILABLE;
	ldi R24,255
	sts _mixlevel,R24
	.dbline 5347
; 	   room_type = NOT_AVAILABLE;
	sts _room_type,R24
	.dbline 5348
; 	   }
L1845:
	.dbline 5349
L1832:
	.dbline -2
L1733:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Bitstream_Format_Conversion _Dolby_Bitstream_Format_Conversion fV
;           data -> R20
	.even
_Dolby_Bitstream_Format_Conversion::
	xcall push_gset1
	.dbline -1
	.dbline 5356
; 	}
;  
; }
; /****************************************************************/
; // format =  1 (PCM), 2 (Dolby Digital), 3 (Dolby E)
; /****************************************************************/
; void Dolby_Bitstream_Format_Conversion(void)
; {
	.dbline 5359
;  unsigned char data;
;  
;  if (mode != MODE4){
	lds R24,_mode
	cpi R24,4
	brne X77
	xjmp L1847
X77:
	.dbline 5359
	.dbline 5360
; 	if (lock_status == 0)
	lds R2,_lock_status
	tst R2
	brne L1849
	.dbline 5361
; 	   Dformat = 0;
	clr R2
	sts _Dformat,R2
	xjmp L1850
L1849:
	.dbline 5362
; 	else{
	.dbline 5363
; 	  switch(RAW_bitstream_format){
	lds R20,_RAW_bitstream_format
	clr R21
	cpi R20,48
	ldi R30,0
	cpc R21,R30
	breq L1857
	ldi R24,48
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brlt L1862
L1861:
	cpi R20,16
	ldi R30,0
	cpc R21,R30
	breq L1855
	ldi R24,16
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brlt L1864
L1863:
	cpi R20,0
	cpc R20,R21
	breq L1854
X73:
	xjmp L1851
L1864:
	cpi R20,32
	ldi R30,0
	cpc R21,R30
	breq L1856
	xjmp L1851
L1862:
	cpi R20,80
	ldi R30,0
	cpc R21,R30
	breq L1859
	ldi R24,80
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brlt L1866
L1865:
	cpi R20,64
	ldi R30,0
	cpc R21,R30
	breq L1858
	xjmp L1851
L1866:
	cpi R20,96
	ldi R30,0
	cpc R21,R30
	breq L1860
	xjmp L1851
X74:
	.dbline 5363
L1854:
	.dbline 5365
;  	  	 case 0:					  //Dolby Digital 32 bit
; 	  	   Dformat = 2;			  
	ldi R24,2
	sts _Dformat,R24
	.dbline 5366
; 		   break;
	xjmp L1852
L1855:
	.dbline 5368
; 	  	 case 0x10:					  //Dolby D 16-bit ch 1
; 	   	   Dformat = 2;			  
	ldi R24,2
	sts _Dformat,R24
	.dbline 5369
; 		   break;
	xjmp L1852
L1856:
	.dbline 5371
; 	  	 case 0x20:					  //Dolby D 16-bit ch 2
; 	  	   Dformat = 2;			  
	ldi R24,2
	sts _Dformat,R24
	.dbline 5372
; 		   break;
	xjmp L1852
L1857:
	.dbline 5374
; 	  	 case 0x30:					  //Dolby D 16-bit ch 1 & 2
; 	  	   Dformat = 2;			  
	ldi R24,2
	sts _Dformat,R24
	.dbline 5375
; 		   break;
	xjmp L1852
L1858:
	.dbline 5377
; 	  	 case 0x40:					  //Dolby E 24-bit 
; 	  	   Dformat = 3;
	ldi R24,3
	sts _Dformat,R24
	.dbline 5378
; 		   break;
	xjmp L1852
L1859:
	.dbline 5380
; 	  	 case 0x50:					  //Dolby E 20-bit 
; 	  	   Dformat = 3;
	ldi R24,3
	sts _Dformat,R24
	.dbline 5381
; 		   break;
	xjmp L1852
L1860:
	.dbline 5383
; 	   	 case 0x60:					  //Dolby E 16-bit 
; 	  	   Dformat = 3;
	ldi R24,3
	sts _Dformat,R24
	.dbline 5384
; 		   break;
	xjmp L1852
L1851:
	.dbline 5386
; 	  	 default:				  	  //PCM
; 	  	   Dformat = 1;
	ldi R24,1
	sts _Dformat,R24
	.dbline 5387
; 		   }
L1852:
	.dbline 5388
; 	 	}
L1850:
	.dbline 5389
; 	}
L1847:
	.dbline 5391
; 	
;  if (mode == MODE4){
	lds R24,_mode
	cpi R24,4
	breq X78
	xjmp L1867
X78:
	.dbline 5391
	.dbline 5392
; 	data = INVERT_DATA(Adata);
	lds R16,_Adata
	xcall _INVERT_DATA
	mov R20,R16
	.dbline 5393
; 	if (input != NO4){
	lds R24,_input
	cpi R24,52
	breq L1869
	.dbline 5393
	.dbline 5394
; 	   if ((data & 0x07) == 0)
	mov R24,R20
	andi R24,7
	brne L1871
	.dbline 5395
; 	   	  Dformat = 0;	   //No Lock
	clr R2
	sts _Dformat,R2
	xjmp L1870
L1871:
	.dbline 5397
; 	   else
; 	   	  Dformat = 1;	   //PCM
	ldi R24,1
	sts _Dformat,R24
	.dbline 5398
; 	   }
	xjmp L1870
L1869:
	.dbline 5399
; 	else{
	.dbline 5400
; 	   if (lock_status == 0)
	lds R2,_lock_status
	tst R2
	brne L1873
	.dbline 5401
; 	   	Dformat = 0;
	clr R2
	sts _Dformat,R2
	xjmp L1874
L1873:
	.dbline 5402
; 	   else{
	.dbline 5403
; 	    switch(RAW_bitstream_format){
	lds R20,_RAW_bitstream_format
	clr R21
	cpi R20,48
	ldi R30,0
	cpc R21,R30
	breq L1881
	ldi R24,48
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brlt L1886
L1885:
	cpi R20,16
	ldi R30,0
	cpc R21,R30
	breq L1879
	ldi R24,16
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brlt L1888
L1887:
	cpi R20,0
	cpc R20,R21
	breq L1878
X75:
	xjmp L1875
L1888:
	cpi R20,32
	ldi R30,0
	cpc R21,R30
	breq L1880
	xjmp L1875
L1886:
	cpi R20,80
	ldi R30,0
	cpc R21,R30
	breq L1883
	ldi R24,80
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brlt L1890
L1889:
	cpi R20,64
	ldi R30,0
	cpc R21,R30
	breq L1882
	xjmp L1875
L1890:
	cpi R20,96
	ldi R30,0
	cpc R21,R30
	breq L1884
	xjmp L1875
X76:
	.dbline 5403
L1878:
	.dbline 5405
;  	  	 case 0:					  //Dolby Digital
; 	  	   Dformat = 2;			  
	ldi R24,2
	sts _Dformat,R24
	.dbline 5406
; 		   break;
	xjmp L1876
L1879:
	.dbline 5408
; 	  	 case 0x10:					  //Dolby D 16-bit ch 1
; 	   	   Dformat = 2;			  
	ldi R24,2
	sts _Dformat,R24
	.dbline 5409
; 		   break;
	xjmp L1876
L1880:
	.dbline 5411
; 	  	 case 0x20:					  //Dolby D 16-bit ch 2
; 	  	   Dformat = 2;			  
	ldi R24,2
	sts _Dformat,R24
	.dbline 5412
; 		   break;
	xjmp L1876
L1881:
	.dbline 5414
; 	  	 case 0x30:					  //Dolby D 16-bit ch 1 & 2
; 	  	   Dformat = 2;			  
	ldi R24,2
	sts _Dformat,R24
	.dbline 5415
; 		   break;
	xjmp L1876
L1882:
	.dbline 5417
; 	  	 case 0x40:					  //Dolby E 24-bit 
; 	  	   Dformat = 3;
	ldi R24,3
	sts _Dformat,R24
	.dbline 5418
; 		   break;
	xjmp L1876
L1883:
	.dbline 5420
; 	  	 case 0x50:					  //Dolby E 20-bit 
; 	  	   Dformat = 3;
	ldi R24,3
	sts _Dformat,R24
	.dbline 5421
; 		   break;
	xjmp L1876
L1884:
	.dbline 5423
; 	   	 case 0x60:					  //Dolby E 16-bit 
; 	  	   Dformat = 3;
	ldi R24,3
	sts _Dformat,R24
	.dbline 5424
; 		   break;
	xjmp L1876
L1875:
	.dbline 5426
; 	  	 default:				  	  //PCM
; 	  	   Dformat = 1;
	ldi R24,1
	sts _Dformat,R24
	.dbline 5427
; 		   }
L1876:
	.dbline 5428
; 		 }
L1874:
	.dbline 5429
; 	   }
L1870:
	.dbline 5430
L1867:
	.dbline -2
L1846:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r data 20 c
	.dbend
	.dbfunc e Dolby_Frame_Rate_Conversion _Dolby_Frame_Rate_Conversion fV
	.even
_Dolby_Frame_Rate_Conversion::
	.dbline -1
	.dbline 5434
; 	}
; }
; /****************************************************************/
; void Dolby_Frame_Rate_Conversion(void)
; {
	.dbline 5436
;  //if (update_dolby_frame_rate == YES){
;  	if(Dformat == 3)	
	lds R24,_Dformat
	cpi R24,3
	brne L1892
	.dbline 5437
; 	  frame_rate = RAW_dolby_frame_rate;
	lds R2,_RAW_dolby_frame_rate
	sts _frame_rate,R2
	xjmp L1893
L1892:
	.dbline 5439
	ldi R24,255
	sts _frame_rate,R24
L1893:
	.dbline -2
L1891:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Program_Configuration_Conversion _Dolby_Program_Configuration_Conversion fV
	.even
_Dolby_Program_Configuration_Conversion::
	.dbline -1
	.dbline 5462
	.dbline 5464
	lds R24,_Dformat
	cpi R24,3
	brne L1895
	.dbline 5464
	.dbline 5465
	lds R2,_RAW_program_configuration
	sts _configuration,R2
	.dbline 5467
L1895:
	.dbline -2
L1894:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Digital_Program_Configuration_Conversion _Dolby_Digital_Program_Configuration_Conversion fV
	.even
_Dolby_Digital_Program_Configuration_Conversion::
	.dbline -1
	.dbline 5472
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
	.dbline 5474
;  //if (update_DD_program_configuration == YES){
;  	if (Dformat == 2){	// aslong as it is Dolby Digital
	lds R24,_Dformat
	cpi R24,2
	breq X81
	xjmp L1898
X81:
	.dbline 5474
	.dbline 5475
;  		switch(RAW_DD_program_configuration){
	lds R16,_RAW_DD_program_configuration
	clr R17
	cpi R16,96
	ldi R30,0
	cpc R17,R30
	breq L1906
	ldi R24,96
	ldi R25,0
	cp R24,R16
	cpc R25,R17
	brlt L1921
L1920:
	cpi R16,32
	ldi R30,0
	cpc R17,R30
	breq L1904
	ldi R24,32
	ldi R25,0
	cp R24,R16
	cpc R25,R17
	brlt L1923
L1922:
	cpi R16,0
	cpc R16,R17
	breq L1903
X79:
	xjmp L1900
L1923:
	cpi R16,64
	ldi R30,0
	cpc R17,R30
	breq L1905
	xjmp L1900
L1921:
	cpi R16,160
	ldi R30,0
	cpc R17,R30
	breq L1912
	ldi R24,160
	ldi R25,0
	cp R24,R16
	cpc R25,R17
	brlt L1925
L1924:
	cpi R16,128
	ldi R30,0
	cpc R17,R30
	breq L1909
	xjmp L1900
L1925:
	cpi R16,192
	ldi R30,0
	cpc R17,R30
	breq L1915
	xjmp L1900
X80:
	.dbline 5475
L1903:
	.dbline 5477
;  	  	   case 0x00:					  //1+1
; 	  	   		configuration = 0;
	clr R2
	sts _configuration,R2
	.dbline 5478
; 				break;
	xjmp L1901
L1904:
	.dbline 5480
; 	  	   case 0x20:					  //1/0
; 	       		configuration = 1;
	ldi R24,1
	sts _configuration,R24
	.dbline 5481
; 				break;
	xjmp L1901
L1905:
	.dbline 5483
; 	  	   case 0x40:					  //2/0
; 	  	   		configuration = 2;
	ldi R24,2
	sts _configuration,R24
	.dbline 5484
; 				break;
	xjmp L1901
L1906:
	.dbline 5486
; 	  	   case 0x60:					  //3/0
; 	  	   		configuration = 3;
	ldi R24,3
	sts _configuration,R24
	.dbline 5487
; 				if (RAW_LFE_configuration != 0)
	lds R2,_RAW_LFE_configuration
	tst R2
	breq L1901
	.dbline 5488
;   				   configuration = 12;
	ldi R24,12
	sts _configuration,R24
	.dbline 5489
; 				break;
	xjmp L1901
L1909:
	.dbline 5491
; 	  	   case 0x80:					  //2/1
; 	  	   		configuration = 4;
	ldi R24,4
	sts _configuration,R24
	.dbline 5492
; 				if (RAW_LFE_configuration != 0)
	lds R2,_RAW_LFE_configuration
	tst R2
	breq L1901
	.dbline 5493
;   				   configuration = 11;
	ldi R24,11
	sts _configuration,R24
	.dbline 5494
; 				break;
	xjmp L1901
L1912:
	.dbline 5496
; 	  	   case 0xA0:					  //3/1
; 	  	   		configuration = 5;
	ldi R24,5
	sts _configuration,R24
	.dbline 5497
; 				if (RAW_LFE_configuration != 0)
	lds R2,_RAW_LFE_configuration
	tst R2
	breq L1901
	.dbline 5498
;   				   configuration = 10;
	ldi R24,10
	sts _configuration,R24
	.dbline 5499
; 				break;
	xjmp L1901
L1915:
	.dbline 5501
; 	  	   case 0xC0:					  //2/2
; 	  	   		configuration = 6;
	ldi R24,6
	sts _configuration,R24
	.dbline 5502
; 				if (RAW_LFE_configuration != 0)
	lds R2,_RAW_LFE_configuration
	tst R2
	breq L1901
	.dbline 5503
;   				   configuration = 9;
	ldi R24,9
	sts _configuration,R24
	.dbline 5504
; 				break;
	xjmp L1901
L1900:
	.dbline 5506
; 	  	   default:				  		  //3/2
; 	  	   		configuration = 7;
	ldi R24,7
	sts _configuration,R24
	.dbline 5507
; 				if (RAW_LFE_configuration != 0)
	lds R2,_RAW_LFE_configuration
	tst R2
	breq L1918
	.dbline 5508
; 				   configuration = 8;
	ldi R24,8
	sts _configuration,R24
L1918:
	.dbline 5509
; 				}
L1901:
	.dbline 5513
L1898:
	.dbline -2
L1897:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Digital_Data_Rate_Conversion _Dolby_Digital_Data_Rate_Conversion fV
	.even
_Dolby_Digital_Data_Rate_Conversion::
	.dbline -1
	.dbline 5517
; 	   		//}
;        //update_DD_program_configuration = NO;
; 	   //update_LFE_configuration = NO;
; 	   }
; }
; /****************************************************************/
; void Dolby_Digital_Data_Rate_Conversion(void)
; {
	.dbline 5518
;  if (Dformat == 2)
	lds R24,_Dformat
	cpi R24,2
	brne L1927
	.dbline 5519
;  	data_rate = RAW_dolby_digital_data_rate;
	lds R2,_RAW_dolby_digital_data_rate
	sts _data_rate,R2
	xjmp L1928
L1927:
	.dbline 5521
	ldi R24,255
	sts _data_rate,R24
L1928:
	.dbline -2
L1926:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Dialogue_Normalization_Conversion1 _Dolby_Dialogue_Normalization_Conversion1 fV
	.even
_Dolby_Dialogue_Normalization_Conversion1::
	.dbline -1
	.dbline 5575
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
	.dbline 5577
;  	//if (update_dialogue_normalization1 == YES){
;  	   dialnorm1 = RAW_DD_dialogue_normalization1;
	lds R2,_RAW_DD_dialogue_normalization1
	sts _dialnorm1,R2
	.dbline 5578
; 	   dialnorm = dialnorm1;
	sts _dialnorm,R2
	.dbline -2
L1929:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Dialogue_Normalization_Conversion2 _Dolby_Dialogue_Normalization_Conversion2 fV
	.even
_Dolby_Dialogue_Normalization_Conversion2::
	.dbline -1
	.dbline 5585
; 	   //update_dialogue_normalization1 = NO;
; 	   //}
; 
; }
; /****************************************************************/
; void Dolby_Dialogue_Normalization_Conversion2(void)
; {
	.dbline 5587
;  	//if (update_dialogue_normalization2 == YES){
;  	   dialnorm2 = RAW_DD_dialogue_normalization2;
	lds R2,_RAW_DD_dialogue_normalization2
	sts _dialnorm2,R2
	.dbline 5588
; 	   dialnorm = dialnorm2;
	sts _dialnorm,R2
	.dbline -2
L1930:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Dialogue_Normalization_Conversion3 _Dolby_Dialogue_Normalization_Conversion3 fV
	.even
_Dolby_Dialogue_Normalization_Conversion3::
	.dbline -1
	.dbline 5594
; 	   //update_dialogue_normalization2 = NO;
; 	   //}
; 
; }/****************************************************************/
; void Dolby_Dialogue_Normalization_Conversion3(void)
; {
	.dbline 5596
;  	//if (update_dialogue_normalization3 == YES){
;  	   dialnorm3 = RAW_DD_dialogue_normalization3;
	lds R2,_RAW_DD_dialogue_normalization3
	sts _dialnorm3,R2
	.dbline 5597
; 	   dialnorm = dialnorm3;
	sts _dialnorm,R2
	.dbline -2
L1931:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Dialogue_Normalization_Conversion4 _Dolby_Dialogue_Normalization_Conversion4 fV
	.even
_Dolby_Dialogue_Normalization_Conversion4::
	.dbline -1
	.dbline 5603
; 	   //update_dialogue_normalization3 = NO;
; 	   //}
; 
; }/****************************************************************/
; void Dolby_Dialogue_Normalization_Conversion4(void)
; {
	.dbline 5605
;  	//if (update_dialogue_normalization4 == YES){
;  	   dialnorm4 = RAW_DD_dialogue_normalization4;
	lds R2,_RAW_DD_dialogue_normalization4
	sts _dialnorm4,R2
	.dbline 5606
; 	   dialnorm = dialnorm4;
	sts _dialnorm,R2
	.dbline -2
L1932:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Dialogue_Normalization_Conversion5 _Dolby_Dialogue_Normalization_Conversion5 fV
	.even
_Dolby_Dialogue_Normalization_Conversion5::
	.dbline -1
	.dbline 5612
; 	   //update_dialogue_normalization4 = NO;
; 	   //}
; 
; }/****************************************************************/
; void Dolby_Dialogue_Normalization_Conversion5(void)
; {
	.dbline 5614
;  	//if (update_dialogue_normalization5 == YES){
;  	   dialnorm5 = RAW_DD_dialogue_normalization5;
	lds R2,_RAW_DD_dialogue_normalization5
	sts _dialnorm5,R2
	.dbline 5615
; 	   dialnorm = dialnorm5;
	sts _dialnorm,R2
	.dbline -2
L1933:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Dialogue_Normalization_Conversion6 _Dolby_Dialogue_Normalization_Conversion6 fV
	.even
_Dolby_Dialogue_Normalization_Conversion6::
	.dbline -1
	.dbline 5621
; 	   //update_dialogue_normalization5 = NO;
; 	   //}
; 
; }/****************************************************************/
; void Dolby_Dialogue_Normalization_Conversion6(void)
; {
	.dbline 5623
;  	//if (update_dialogue_normalization6 == YES){
;  	   dialnorm6 = RAW_DD_dialogue_normalization6;
	lds R2,_RAW_DD_dialogue_normalization6
	sts _dialnorm6,R2
	.dbline 5624
; 	   dialnorm = dialnorm6;
	sts _dialnorm,R2
	.dbline -2
L1934:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Dialogue_Normalization_Conversion7 _Dolby_Dialogue_Normalization_Conversion7 fV
	.even
_Dolby_Dialogue_Normalization_Conversion7::
	.dbline -1
	.dbline 5630
; 	   //update_dialogue_normalization6 = NO;
; 	   //}
; 
; }/****************************************************************/
; void Dolby_Dialogue_Normalization_Conversion7(void)
; {
	.dbline 5632
;  	//if (update_dialogue_normalization7 == YES){
;  	   dialnorm7 = RAW_DD_dialogue_normalization7;
	lds R2,_RAW_DD_dialogue_normalization7
	sts _dialnorm7,R2
	.dbline 5633
; 	   dialnorm = dialnorm7;
	sts _dialnorm,R2
	.dbline -2
L1935:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Dialogue_Normalization_Conversion8 _Dolby_Dialogue_Normalization_Conversion8 fV
	.even
_Dolby_Dialogue_Normalization_Conversion8::
	.dbline -1
	.dbline 5639
; 	   //update_dialogue_normalization7 = NO;
; 	   //}
; 
; }/****************************************************************/
; void Dolby_Dialogue_Normalization_Conversion8(void)
; {
	.dbline 5641
;  	//if (update_dialogue_normalization8 == YES){
;  	   dialnorm8 = RAW_DD_dialogue_normalization8;
	lds R2,_RAW_DD_dialogue_normalization8
	sts _dialnorm8,R2
	.dbline 5642
; 	   dialnorm = dialnorm8;
	sts _dialnorm,R2
	.dbline -2
L1936:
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
	.dbline 5649
; 	   //update_dialogue_normalization8 = NO;
; 	   //}
; 
; }
; /****************************************************************/
; unsigned char Dolby_MixLevel_Conversion(unsigned char data)
; {
	.dbline 5652
; 	unsigned char data1;
; 	
; 	data = data >> 1;
	lsr R16
	.dbline 5653
; 	data1 = data + 80;
	mov R20,R16
	subi R20,176    ; addi 80
	.dbline 5655
; 	 
;     return data1;
	mov R16,R20
	.dbline -2
L1937:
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
	.dbline 5659
; }
; /****************************************************************/
; unsigned char Dolby_RoomType_Conversion(unsigned char data)
; {
	.dbline 5662
; 	unsigned char data1;
; 	
; 	data = data >> 6;
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	.dbline 5663
; 	data1 = data;
	mov R20,R16
	.dbline 5665
; 	 
;     return data1;
	.dbline -2
L1938:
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
	.dbline 5669
; }
; /****************************************************************/
; unsigned char Dolby_Lt_Rt_Surround_Conversion(unsigned char data)
; {
	.dbline 5670
;  unsigned char data1=0;
	clr R20
	.dbline 5672
;  
;  data = data >> 3;
	lsr R16
	lsr R16
	lsr R16
	.dbline 5673
;  data1 = data;
	mov R20,R16
	.dbline 5675
;  
;  return data1;
	.dbline -2
L1939:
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
	.dbline 5679
; }
; /****************************************************************/
; unsigned char Dolby_Lt_Rt_Center_Conversion(unsigned char data)
; {
	.dbline 5680
;  unsigned char data1=0;
	clr R20
	.dbline 5682
;  
;  data1 = data;
	mov R20,R16
	.dbline 5684
;  
;  return data1;
	.dbline -2
L1940:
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
	.dbline 5688
; }
; /****************************************************************/
; unsigned char Dolby_Stereo_Downmix_Conversion(unsigned char data)
; {
	.dbline 5689
;  unsigned char data1=0;
	clr R20
	.dbline 5691
;  
;  data1 = data1 >> 6;
	lsr R20
	lsr R20
	lsr R20
	lsr R20
	lsr R20
	lsr R20
	.dbline 5692
;  data = data1;
	mov R16,R20
	.dbline 5694
;  
;  return data1;
	.dbline -2
L1941:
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
	.dbline 5698
; }
; /****************************************************************/
; unsigned char Dolby_Lo_Ro_Center_Conversion(unsigned char data)
; {
	.dbline 5699
;  unsigned char data1=0;
	clr R20
	.dbline 5701
;  
;  data1 = data;
	mov R20,R16
	.dbline 5703
;  
;  return data1;
	.dbline -2
L1942:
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
	.dbline 5707
; }
; /****************************************************************/
; unsigned char Dolby_SampleRate_Conversion(unsigned char data)
; {
	.dbline 5708
;  unsigned char data1=0;
	clr R20
	.dbline 5710
;  
;  data = data >> 6;
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	.dbline 5711
;  data1 = data;
	mov R20,R16
	.dbline 5713
;  
;  return data1;
	.dbline -2
L1943:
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
	.dbline 5717
; }
; /****************************************************************/
; unsigned char Dolby_Lo_Ro_Surround_Conversion(unsigned char data)
; {
	.dbline 5718
;  unsigned char data1=0;
	clr R20
	.dbline 5720
;  
;  data = data >> 3;
	lsr R16
	lsr R16
	lsr R16
	.dbline 5721
;  data1 = data;
	mov R20,R16
	.dbline 5723
;  
;  return data1;
	.dbline -2
L1944:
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
	.dbline 5727
; }
; /****************************************************************/
; unsigned char Dolby_Surround_Ex_Conversion(unsigned char data)
; {
	.dbline 5728
;  unsigned char data1=0;
	clr R20
	.dbline 5730
;  
;  data = data >> 5;
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	.dbline 5731
;  data1 = data;
	mov R20,R16
	.dbline 5733
;  
;  return data1;
	.dbline -2
L1945:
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
	.dbline 5737
; }
; /****************************************************************/
; unsigned char Dolby_Headphone_Conversion(unsigned char data)
; {
	.dbline 5738
;  unsigned char data1=0;
	clr R20
	.dbline 5740
;  
;  data = data >> 3;
	lsr R16
	lsr R16
	lsr R16
	.dbline 5741
;  data1 = data;
	mov R20,R16
	.dbline 5743
;  
;  return data1;
	.dbline -2
L1946:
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
	.dbline 5747
; }
; /****************************************************************/
; unsigned char AD_Converter_Conversion(unsigned char data)
; {
	.dbline 5748
;  unsigned char data1=0;
	clr R20
	.dbline 5750
;  
;  data = data >> 2;
	lsr R16
	lsr R16
	.dbline 5751
;  data1 = data;
	mov R20,R16
	.dbline 5753
;  
;  return data1;
	.dbline -2
L1947:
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
	.dbline 5757
; }
; /****************************************************************/
; unsigned char Original_Bitstream_Conversion(unsigned char data)
; {
	.dbline 5758
;  unsigned char data1=0;
	clr R20
	.dbline 5760
;  
;  data = data >> 6;
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	.dbline 5761
;  data1 = data;
	mov R20,R16
	.dbline 5763
;  
;  return data1;
	.dbline -2
L1948:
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
	.dbline 5767
; }
; /****************************************************************/
; unsigned char Copyright_Conversion(unsigned char data)
; {
	.dbline 5768
;  unsigned char data1=0;
	clr R20
	.dbline 5770
;  
;  data = data >> 5;
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	.dbline 5771
;  data1 = data;
	mov R20,R16
	.dbline 5773
;  
;  return data1;
	.dbline -2
L1949:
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
	.dbline 5777
; }
; /****************************************************************/
; unsigned char DC_Highpass_Filter_Conversion(unsigned char data)
; {
	.dbline 5778
;  unsigned char data1=0;
	clr R20
	.dbline 5780
;  
;  data = data >> 4;
	mov R24,R16
	swap R24
	andi R24,#0x0F
	mov R16,R24
	.dbline 5781
;  data1 = data;
	mov R20,R24
	.dbline 5783
;  
;  return data1;
	.dbline -2
L1950:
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
	.dbline 5787
; }
; /****************************************************************/
; unsigned char Bandwidth_Lowpass_Filter_Conversion(unsigned char data)
; {
	.dbline 5788
;  unsigned char data1=0;
	clr R20
	.dbline 5790
;  
;  data = data >> 3;
	lsr R16
	lsr R16
	lsr R16
	.dbline 5791
;  data1 = data;
	mov R20,R16
	.dbline 5793
;  
;  return data1;
	.dbline -2
L1951:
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
	.dbline 5797
; }
; /****************************************************************/
; unsigned char LFE_Lowpass_Filter_Conversion(unsigned char data)
; {
	.dbline 5798
;  unsigned char data1=0;
	clr R20
	.dbline 5800
;  
;  data = data >> 2;
	lsr R16
	lsr R16
	.dbline 5801
;  data1 = data;
	mov R20,R16
	.dbline 5803
;  
;  return data1;
	.dbline -2
L1952:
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
	.dbline 5807
; }
; /****************************************************************/
; unsigned char Surround_3db_Attn_Conversion(unsigned char data)
; {
	.dbline 5808
;  unsigned char data1=0;
	clr R20
	.dbline 5810
;  
;  data = data >> 1;
	lsr R16
	.dbline 5811
;  data1 = data;
	mov R20,R16
	.dbline 5813
;  
;  return data1;
	.dbline -2
L1953:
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
	.dbline 5817
; }
; /****************************************************************/
; unsigned char Surround_Phase_Shift_Conversion(unsigned char data)
; {
	.dbline 5818
;  unsigned char data1=0;
	clr R20
	.dbline 5820
;  
;  data1 = data;
	mov R20,R16
	.dbline 5822
;  
;  return data1;
	.dbline -2
L1954:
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
	.dbline 5826
; }
; /****************************************************************/
; unsigned char Dynamic_Range_Gain_Conversion(unsigned char data)
; {
	.dbline 5827
;  unsigned char data1=0;
	clr R20
	.dbline 5829
;  
;  data1 = data;
	mov R20,R16
	.dbline 5831
;  
;  return data1;
	.dbline -2
L1955:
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
	.dbline 5835
; }
; /****************************************************************/
; unsigned char Compression_Gain_Conversion(unsigned char data)
; {
	.dbline 5836
;  unsigned char data1=0;
	clr R20
	.dbline 5838
;  
;  data1 = data;
	mov R20,R16
	.dbline 5840
;  
;  return data1;
	.dbline -2
L1956:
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
	.dbline 5844
; }
; /****************************************************************/
; unsigned char Center_Mixlevel_Conversion(unsigned char data)
; {
	.dbline 5845
;  unsigned char data1=0;
	clr R20
	.dbline 5847
;  
;  data = data >> 2;
	lsr R16
	lsr R16
	.dbline 5848
;  data1 = data;
	mov R20,R16
	.dbline 5850
;   
;  return data1;
	.dbline -2
L1957:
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
	.dbline 5854
; }
; /****************************************************************/
; unsigned char Surround_Mixlevel_Conversion(unsigned char data)
; {
	.dbline 5855
;  unsigned char data1=0;
	clr R20
	.dbline 5857
;  
;  data1 = data;
	mov R20,R16
	.dbline 5859
;  
;  return data1;
	.dbline -2
L1958:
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
	.dbline 5863
; }
; /****************************************************************/
; unsigned char Dolby_Bitstream_Conversion(unsigned char data)
; {
	.dbline 5864
;  unsigned char data1=0;
	clr R20
	.dbline 5866
;  
;  data = data >> 4;
	mov R24,R16
	swap R24
	andi R24,#0x0F
	mov R16,R24
	.dbline 5867
;  data1 = data;
	mov R20,R24
	.dbline 5869
;  
;  return data1;
	.dbline -2
L1959:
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
	.dbline 5873
; }
; /****************************************************************/
; unsigned char Dolby_Surround_Conversion(unsigned char data)
; {
	.dbline 5874
;  unsigned char data1=0;
	clr R20
	.dbline 5876
;  
;  data = data >> 6;
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	.dbline 5877
;  data1 = data;
	mov R20,R16
	.dbline 5879
;  
;  return data;
	.dbline -2
L1960:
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
	.dbline 5883
; }
; /****************************************************************/
; unsigned char RF_Overmodulation_Conversion(unsigned char data)
; {
	.dbline 5884
;  unsigned char data1=0;
	clr R20
	.dbline 5886
;  
;  data = data >> 7;
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	.dbline 5887
;  data1 = data;
	mov R20,R16
	.dbline 5889
;  
;  return data;
	.dbline -2
L1961:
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
	.dbline 5893
; }
; /****************************************************************/
; unsigned int Begin_Gain_Conversion(unsigned char data1, unsigned char data2)
; {
	.dbline 5894
;  unsigned int data3=0;
	clr R20
	clr R21
	.dbline 5896
;  
;  data3 = data1;
	mov R20,R16
	clr R21
	.dbline 5897
;  data3 = data3 << 8;
	mov R21,R20
	clr R20
	.dbline 5898
;  data3 = data3 | data2;
	mov R2,R18
	clr R3
	or R20,R2
	or R21,R3
	.dbline 5900
;  
;  return data3;
	movw R16,R20
	.dbline -2
L1962:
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
	.dbline 5904
; }
; /*****************************************************************/
; unsigned int End_Gain_Conversion(unsigned char data1, unsigned char data2)
; {
	.dbline 5905
;  unsigned int data3=0;
	clr R20
	clr R21
	.dbline 5907
;  
;  data3 = data1;
	mov R20,R16
	clr R21
	.dbline 5908
;  data3 = data3 << 8;
	mov R21,R20
	clr R20
	.dbline 5909
;  data3 = data3 | data2;
	mov R2,R18
	clr R3
	or R20,R2
	or R21,R3
	.dbline 5911
;  
;  return data3;
	movw R16,R20
	.dbline -2
L1963:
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
	.dbline 5916
; }
; /************* END OF THE DOLBY METADATA ROUTINES ****************/
; /*****************************************************************/
; unsigned char INVERT_DATA(unsigned char data)
; {
	.dbline 5919
;  unsigned char i;
;  
;  i = data ^ 0xFF;				   //invert data
	ldi R24,255
	ldi R25,0
	mov R20,R16
	clr R21
	eor R20,R24
	eor R21,R25
	.dbline 5921
; 
;  return i;
	mov R16,R20
	.dbline -2
L1964:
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
	.dbline 5925
; }  
; /**************************************************************/
; void TRANSLATE_AUDIO_INPUT_TYPE(void)
; {
	.dbline 5928
;  unsigned char i;
;  
;  i = INVERT_DATA(Astatus);					// invert status register
	lds R16,_Astatus
	xcall _INVERT_DATA
	mov R20,R16
	.dbline 5929
;  i = i & Adata;								// 1 = DATA, 0 = PCM
	lds R2,_Adata
	and R20,R2
	.dbline 5930
;  PORTC = PORTC & CS8416_AUDIO_TYPE_MASK | i;
	in R24,0x15
	andi R24,240
	or R24,R20
	out 0x15,R24
	.dbline -2
L1965:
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
	.dbline 5935
;  //PORTC = PORTC | i;
; }
; /*****************************************************************/
; unsigned char ISOLATE_INPUT_STATUS(unsigned char data)
; {
	.dbline 5936
;  data = INVERT_DATA(data);			// from the CS8416 locked = 0, not locked = 1
	mov R16,R20
	xcall _INVERT_DATA
	mov R20,R16
	.dbline 5938
;   
;  if (mode == MODE2){
	lds R24,_mode
	cpi R24,2
	brne L1967
	.dbline 5938
	.dbline 5939
;  	data = data & INPUT_MASK_MODE2;
	andi R20,15
	.dbline 5940
; 	}
	xjmp L1968
L1967:
	.dbline 5941
	lds R24,_input_type
	cpi R24,3
	breq L1971
	cpi R24,4
	brne L1969
L1971:
	.dbline 5941
;  else if ((input_type == SDI12) || (input_type == SDI34)){
	.dbline 5942
;     data = data & (INPUT1_MASK || INPUT2_MASK);		// need to isolate for input1 and input2
	andi R20,1
	.dbline 5943
; 	}	
	xjmp L1970
L1969:
	.dbline 5944
;  else{
	.dbline 5945
;  	if (input == NO1)
	lds R24,_input
	cpi R24,49
	brne L1972
	.dbline 5946
;  	   data = data & INPUT1_MASK;		// need to isolate for input1
	andi R20,1
L1972:
	.dbline 5947
;     if (input == NO2)
	lds R24,_input
	cpi R24,50
	brne L1974
	.dbline 5948
;  	   data = data & INPUT2_MASK;		// need to isolate for input2
	andi R20,2
L1974:
	.dbline 5949
;     if (input == NO3)
	lds R24,_input
	cpi R24,51
	brne L1976
	.dbline 5950
;  	   data = data & INPUT3_MASK;		// need to isolate for input3
	andi R20,4
L1976:
	.dbline 5951
;     if (input == NO4)
	lds R24,_input
	cpi R24,52
	brne L1978
	.dbline 5952
;  	   data = data & INPUT4_MASK;		// need to isolate for input4
	andi R20,8
L1978:
	.dbline 5953
; 	}
L1970:
L1968:
	.dbline 5955
; 	
;  return data;
	mov R16,R20
	.dbline -2
L1966:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r data 20 c
	.dbend
	.dbfunc e TRANSLATE_AUDIO_REFERENCE_INPUT _TRANSLATE_AUDIO_REFERENCE_INPUT fV
	.even
_TRANSLATE_AUDIO_REFERENCE_INPUT::
	.dbline -1
	.dbline 5959
; }
; /*****************************************************************/
; void TRANSLATE_AUDIO_REFERENCE_INPUT(void)
; {
	.dbline 5960
;  if (reference == INTERNAL)
	lds R2,_reference
	tst R2
	brne L1981
	.dbline 5961
;   	CS8416_write5(0x04,0x80); 		// internal reference
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write5
L1981:
	.dbline 5962
;  if (reference == AES75)
	lds R24,_reference
	cpi R24,1
	brne L1983
	.dbline 5963
;  	CS8416_write5(0x04,0x88); 		// AES75 reference
	ldi R18,136
	ldi R16,4
	xcall _CS8416_write5
L1983:
	.dbline 5964
	lds R24,_reference
	cpi R24,2
	brne L1985
	.dbline 5965
	ldi R18,146
	ldi R16,4
	xcall _CS8416_write5
L1985:
	.dbline -2
L1980:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e DATA_initialization _DATA_initialization fV
;              i -> R16
	.even
_DATA_initialization::
	.dbline -1
	.dbline 5971
;  if (reference == AES110)
;  	CS8416_write5(0x04,0x92); 		// AES110 reference
; }
; /*****************************************************************/
; /* 			EEPROM FUNCTIONS									 */
; /*****************************************************************/
; void DATA_initialization(void)
; {
	.dbline 5974
;  unsigned char i;
;  
;  i=0;
	clr R16
	xjmp L1989
L1988:
	.dbline 5975
	.dbline 5976
	ldi R24,<_mix_gainA
	ldi R25,>_mix_gainA
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,61
	std z+0,R24
	.dbline 5977
	inc R16
	.dbline 5978
L1989:
	.dbline 5975
;  while (i<8){
	cpi R16,8
	brlo L1988
	.dbline 5979
;  	   mix_gainA[i] = 61;
; 	   i++;
; 	   }
;  i=0;
	clr R16
	xjmp L1992
L1991:
	.dbline 5980
	.dbline 5981
	ldi R24,<_mix_gainB
	ldi R25,>_mix_gainB
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,61
	std z+0,R24
	.dbline 5982
	inc R16
	.dbline 5983
L1992:
	.dbline 5980
;  while (i<8){
	cpi R16,8
	brlo L1991
	.dbline 5984
;  	   mix_gainB[i] = 61;
; 	   i++;
; 	   }
;  i=0;
	clr R16
	xjmp L1995
L1994:
	.dbline 5985
	.dbline 5986
	ldi R24,<_mix_gainC
	ldi R25,>_mix_gainC
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,61
	std z+0,R24
	.dbline 5987
	inc R16
	.dbline 5988
L1995:
	.dbline 5985
;  while (i<8){
	cpi R16,8
	brlo L1994
	.dbline 5989
;  	   mix_gainC[i] = 61;
; 	   i++;
; 	   }
;  i=0;
	clr R16
	xjmp L1998
L1997:
	.dbline 5990
	.dbline 5991
	ldi R24,<_mix_gainD
	ldi R25,>_mix_gainD
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,61
	std z+0,R24
	.dbline 5992
	inc R16
	.dbline 5993
L1998:
	.dbline 5990
;  while (i<8){
	cpi R16,8
	brlo L1997
	.dbline 5994
;  	   mix_gainD[i] = 61;
; 	   i++;
; 	   }
;  i=0;
	clr R16
	xjmp L2001
L2000:
	.dbline 5995
	.dbline 5996
	ldi R24,<_mix_gainA_R
	ldi R25,>_mix_gainA_R
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,61
	std z+0,R24
	.dbline 5997
	inc R16
	.dbline 5998
L2001:
	.dbline 5995
;  while (i<8){
	cpi R16,8
	brlo L2000
	.dbline 5999
;  	   mix_gainA_R[i] = 61;
; 	   i++;
; 	   }
;  i=0;
	clr R16
	xjmp L2004
L2003:
	.dbline 6000
	.dbline 6001
	ldi R24,<_mix_gainB_R
	ldi R25,>_mix_gainB_R
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,61
	std z+0,R24
	.dbline 6002
	inc R16
	.dbline 6003
L2004:
	.dbline 6000
;  while (i<8){
	cpi R16,8
	brlo L2003
	.dbline 6004
;  	   mix_gainB_R[i] = 61;
; 	   i++;
; 	   }
;  i=0;
	clr R16
	xjmp L2007
L2006:
	.dbline 6005
	.dbline 6006
	ldi R24,<_mix_gainC_R
	ldi R25,>_mix_gainC_R
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,61
	std z+0,R24
	.dbline 6007
	inc R16
	.dbline 6008
L2007:
	.dbline 6005
;  while (i<8){
	cpi R16,8
	brlo L2006
	.dbline 6009
;  	   mix_gainC_R[i] = 61;
; 	   i++;
; 	   }
;  i=0;
	clr R16
	xjmp L2010
L2009:
	.dbline 6010
	.dbline 6011
	ldi R24,<_mix_gainD_R
	ldi R25,>_mix_gainD_R
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,61
	std z+0,R24
	.dbline 6012
	inc R16
	.dbline 6013
L2010:
	.dbline 6010
;  while (i<8){
	cpi R16,8
	brlo L2009
	.dbline 6015
;  	   mix_gainD_R[i] = 61;
; 	   i++;
; 	   }
; 	   
;  ALTERA_BUFFER_in[0] = ALIGNED_DATA0;
	ldi R24,86
	sts _ALTERA_BUFFER_in,R24
	.dbline 6016
;  ALTERA_BUFFER_in[1] = ALIGNED_DATA1;
	ldi R24,49
	sts _ALTERA_BUFFER_in+1,R24
	.dbline 6017
;  ALTERA_BUFFER_in[2] = ALIGNED_DATA2;
	ldi R24,48
	sts _ALTERA_BUFFER_in+2,R24
	.dbline 6018
;  ALTERA_BUFFER_in[3] = ALIGNED_DATA3;
	sts _ALTERA_BUFFER_in+3,R24
	.dbline -2
L1987:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.dbfunc e SAVE_MIX_IN_EEPROM _SAVE_MIX_IN_EEPROM fV
	.even
_SAVE_MIX_IN_EEPROM::
	sbiw R28,4
	.dbline -1
	.dbline 6023
;  
; }
; /*************************************************************/
; void SAVE_MIX_IN_EEPROM(void)
; {
	.dbline 6024
;  if ((save_data == YES) && (preset_gain_receive != YES)){
	lds R24,_save_data
	cpi R24,1
	breq X86
	xjmp L2016
X86:
	lds R24,_preset_gain_receive
	cpi R24,1
	brne X87
	xjmp L2016
X87:
	.dbline 6024
	.dbline 6025
;  	UART0_disable();
	xcall _UART0_disable
	.dbline 6026
; 	SPI_disable();
	xcall _SPI_disable
	.dbline 6028
; 	
;  	save_data = NO;
	clr R2
	sts _save_data,R2
	.dbline 6029
;     current_preset = NO_PRESET;
	ldi R24,255
	sts _current_preset,R24
	.dbline 6031
; 	
;  	if (save_preset == PRESETA){
	lds R2,_save_preset
	tst R2
	brne L2018
	.dbline 6031
	xjmp L2021
L2020:
	.dbline 6034
	wdr
L2021:
	.dbline 6033
;   	   // Store key information, if startup does not read 0xAA at address 64 do not allow information to be read from EEPROM
;    	   while (EEPROMwrite(KEY_ADDRESS, KEY))
	ldi R18,170
	ldi R16,255
	ldi R17,0
	xcall _EEPROMwrite
	cpi R16,0
	cpc R16,R17
	brne L2020
X82:
	.dbline 6036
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
	.dbline 6037
; 	   }
	xjmp L2019
L2018:
	.dbline 6039
; 	   
;  	else if (save_preset == PRESETB){
	lds R24,_save_preset
	cpi R24,1
	brne L2023
	.dbline 6039
	xjmp L2026
L2025:
	.dbline 6042
	wdr
L2026:
	.dbline 6041
;        // Store key information, if startup does not read 0xAA at address 64 do not allow information to be read from EEPROM
;   	   while (EEPROMwrite(KEY_ADDRESS-1, KEY))
	ldi R18,170
	ldi R16,254
	ldi R17,0
	xcall _EEPROMwrite
	cpi R16,0
	cpc R16,R17
	brne L2025
X83:
	.dbline 6044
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
	.dbline 6045
; 	   }
	xjmp L2024
L2023:
	.dbline 6047
; 	   
;  	else if (save_preset == PRESETC){
	lds R24,_save_preset
	cpi R24,2
	brne L2028
	.dbline 6047
	xjmp L2031
L2030:
	.dbline 6050
	wdr
L2031:
	.dbline 6049
;        // Store key information, if startup does not read 0xAA at address 64 do not allow information to be read from EEPROM
;        while (EEPROMwrite(KEY_ADDRESS-2, KEY))
	ldi R18,170
	ldi R16,253
	ldi R17,0
	xcall _EEPROMwrite
	cpi R16,0
	cpc R16,R17
	brne L2030
X84:
	.dbline 6052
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
	.dbline 6053
; 	   }
	xjmp L2029
L2028:
	.dbline 6055
; 	   
;  	else if (save_preset == PRESETD){
	lds R24,_save_preset
	cpi R24,3
	brne L2033
	.dbline 6055
	xjmp L2036
L2035:
	.dbline 6058
	wdr
L2036:
	.dbline 6057
;        // Store key information, if startup does not read 0xAA at address 64 do not allow information to be read from EEPROM
;        while (EEPROMwrite(KEY_ADDRESS-3, KEY))
	ldi R18,170
	ldi R16,252
	ldi R17,0
	xcall _EEPROMwrite
	cpi R16,0
	cpc R16,R17
	brne L2035
X85:
	.dbline 6060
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
	.dbline 6061
; 	   }
L2033:
L2029:
L2024:
L2019:
	.dbline 6063
	xcall _UART0_enable
	.dbline 6064
	xcall _SPI_enable
	.dbline 6066
L2016:
	.dbline -2
L2015:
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
	.dbline 6070
; 	   
; 	UART0_enable();
; 	SPI_enable();
; 	
;  	}
; }
; /*************************************************************/
; void SAVE(unsigned char data1, unsigned char data2, unsigned char *data3, unsigned char *data4)
; {
	.dbline 6071
;  int index = 0;
	clr R20
	clr R21
	xjmp L2040
L2039:
	.dbline 6074
	wdr
L2040:
	.dbline 6073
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
	brne L2039
X88:
	.dbline 6077
; 		WDR();
; 		
; 	// clear watchdog timer, just in case
;  	WDR();
	wdr
	.dbline 6078
;  	index++;
	subi R20,255  ; offset = 1
	sbci R21,255
	xjmp L2043
L2042:
	.dbline 6081
	wdr
L2043:
	.dbline 6080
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
	brne L2042
X89:
	.dbline 6084
; 		WDR();
; 	 
; 	// clear watchdog timer, just in case
; 	WDR();
	wdr
	.dbline 6085
; 	index++;
	subi R20,255  ; offset = 1
	sbci R21,255
	xjmp L2046
X90:
	.dbline 6087
; 	
;  while (index < 10){
L2048:
	.dbline 6089
	wdr
L2049:
	.dbline 6088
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
	brne L2048
X91:
	.dbline 6092
	wdr
	.dbline 6094
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 6095
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 6096
L2046:
	.dbline 6087
	cpi R20,10
	ldi R30,0
	cpc R21,R30
	brlt L2049
	xjmp L2052
X92:
	.dbline 6098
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
L2054:
	.dbline 6100
	wdr
L2055:
	.dbline 6099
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
	brne L2054
X93:
	.dbline 6103
	wdr
	.dbline 6105
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 6106
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 6107
L2052:
	.dbline 6098
	cpi R20,18
	ldi R30,0
	cpc R21,R30
	brlt L2055
	.dbline -2
L2038:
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
	.dbline 6112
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
	.dbline 6113
;  unsigned char data, index=1, array_index=0;
	ldi R20,1
	.dbline 6113
	clr R22
	.dbline 6115
;  
;  UART0_disable();
	xcall _UART0_disable
	.dbline 6116
;  SPI_disable();
	xcall _SPI_disable
	.dbline 6118
; 	
;  data = EEPROMread(KEY_ADDRESS);		// check if valid data has been stored in EEPROM
	ldi R16,255
	ldi R17,0
	xcall _EEPROMread
	mov R10,R16
	.dbline 6120
;  
;  if (data == KEY){
	cpi R16,170
	brne L2058
	.dbline 6120
	.dbline 6121
;  	index = 1;
	.dbline 6122
; 	mix_channelsA_Ldata = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	sts _mix_channelsA_Ldata,R16
	.dbline 6124
; 	// clear watchdog timer, just in case
;  	index++;
	inc R20
	.dbline 6125
; 	WDR();
	wdr
	.dbline 6127
; 	
; 	mix_channelsA_Rdata = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	sts _mix_channelsA_Rdata,R16
	.dbline 6128
; 	index++;
	inc R20
	.dbline 6130
; 	
; 	array_index = 0;
	.dbline 6132
;  	// clear watchdog timer, just in case
;  	WDR();
	wdr
	xjmp L2061
L2060:
	.dbline 6134
	.dbline 6135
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
	.dbline 6136
	inc R20
	.dbline 6137
	inc R22
	.dbline 6138
L2061:
	.dbline 6134
; 	  
; 	while (array_index < 8){
	cpi R22,8
	brlo L2060
	.dbline 6140
; 	  mix_gainA[array_index] = EEPROMread(index);
; 	  index++;
; 	  array_index++;
; 	  }
; 	 
; 	  array_index = 0;
	clr R22
	.dbline 6142
;  	  // clear watchdog timer, just in case
;  	  WDR();
	wdr
	xjmp L2064
L2063:
	.dbline 6144
	.dbline 6145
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
	.dbline 6146
	inc R20
	.dbline 6147
	inc R22
	.dbline 6148
L2064:
	.dbline 6144
; 	  
; 	while (array_index < 8){
	cpi R22,8
	brlo L2063
	.dbline 6149
; 	  mix_gainA_R[array_index] = EEPROMread(index);
; 	  index++;
; 	  array_index++;
; 	  }
;  }
L2058:
	.dbline 6151
;  
;  data = EEPROMread(KEY_ADDRESS-1);		// check if valid data has been stored in EEPROM
	ldi R16,254
	ldi R17,0
	xcall _EEPROMread
	mov R10,R16
	.dbline 6152
;  array_index=0
	clr R22
	wdr
	.dbline 6155
;  // clear watchdog timer, just in case
;  WDR();
;  if (data == KEY){
	cpi R16,170
	breq X94
	xjmp L2066
X94:
	.dbline 6155
	.dbline 6156
; 	index = 19;
	ldi R20,19
	.dbline 6157
; 	mix_channelsB_Ldata = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	sts _mix_channelsB_Ldata,R16
	.dbline 6159
; 	// clear watchdog timer, just in case
;  	index++;
	inc R20
	.dbline 6160
; 	WDR();
	wdr
	.dbline 6162
; 	
; 	mix_channelsB_Rdata = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	sts _mix_channelsB_Rdata,R16
	.dbline 6163
; 	index++;
	inc R20
	.dbline 6165
; 	
; 	array_index = 0;
	.dbline 6167
;  	// clear watchdog timer, just in case
;  	WDR();
	wdr
	xjmp L2069
L2068:
	.dbline 6169
	.dbline 6170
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
	.dbline 6171
	inc R20
	.dbline 6172
	inc R22
	.dbline 6173
L2069:
	.dbline 6169
; 	  
; 	while (array_index < 8){
	cpi R22,8
	brlo L2068
	.dbline 6175
; 	  mix_gainB[array_index] = EEPROMread(index);
; 	  index++;
; 	  array_index++;
; 	  }
; 	  
; 	  array_index=0;
	clr R22
	.dbline 6177
;  	  // clear watchdog timer, just in case
;  	  WDR();
	wdr
	xjmp L2072
L2071:
	.dbline 6179
	.dbline 6180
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
	.dbline 6181
	inc R20
	.dbline 6182
	inc R22
	.dbline 6183
L2072:
	.dbline 6179
; 	  
; 	while (array_index < 8){
	cpi R22,8
	brlo L2071
	.dbline 6184
; 	  mix_gainB_R[array_index] = EEPROMread(index);
; 	  index++;
; 	  array_index++;
; 	  }
;   }
L2066:
	.dbline 6186
;   
;   data = EEPROMread(KEY_ADDRESS-2);		// check if valid data has been stored in EEPROM
	ldi R16,253
	ldi R17,0
	xcall _EEPROMread
	mov R10,R16
	.dbline 6187
;   array_index=0;
	clr R22
	.dbline 6189
;   // clear watchdog timer, just in case
;   WDR();
	wdr
	.dbline 6190
;   if (data == KEY){
	cpi R16,170
	breq X95
	xjmp L2074
X95:
	.dbline 6190
	.dbline 6191
; 	index = 37;
	ldi R20,37
	.dbline 6192
; 	mix_channelsC_Ldata = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	sts _mix_channelsC_Ldata,R16
	.dbline 6194
; 	// clear watchdog timer, just in case
;  	index++;
	inc R20
	.dbline 6195
; 	WDR();
	wdr
	.dbline 6197
; 	
; 	mix_channelsC_Rdata = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	sts _mix_channelsC_Rdata,R16
	.dbline 6198
; 	index++;
	inc R20
	.dbline 6200
; 	
; 	array_index=0;
	.dbline 6202
; 	// clear watchdog timer, just in case
; 	WDR();
	wdr
	xjmp L2077
L2076:
	.dbline 6204
	.dbline 6205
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
	.dbline 6206
	inc R20
	.dbline 6207
	inc R22
	.dbline 6208
L2077:
	.dbline 6204
; 	
; 	while (array_index < 8){
	cpi R22,8
	brlo L2076
	.dbline 6210
; 	  mix_gainC[array_index] = EEPROMread(index);
; 	  index++;
; 	  array_index++;
; 	  }
; 	  
; 	  array_index=0;
	clr R22
	.dbline 6212
; 	  // clear watchdog timer, just in case
; 	  WDR();
	wdr
	xjmp L2080
L2079:
	.dbline 6214
	.dbline 6215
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
	.dbline 6216
	inc R20
	.dbline 6217
	inc R22
	.dbline 6218
L2080:
	.dbline 6214
; 	
; 	while (array_index < 8){
	cpi R22,8
	brlo L2079
	.dbline 6219
; 	  mix_gainC_R[array_index] = EEPROMread(index);
; 	  index++;
; 	  array_index++;
; 	  }
;    }
L2074:
	.dbline 6221
;    
;    data = EEPROMread(KEY_ADDRESS-3);		// check if valid data has been stored in EEPROM
	ldi R16,252
	ldi R17,0
	xcall _EEPROMread
	mov R10,R16
	.dbline 6222
;    array_index=0;
	clr R22
	.dbline 6224
;    // clear watchdog timer, just in case
;    WDR();
	wdr
	.dbline 6225
;    if (data == KEY){
	cpi R16,170
	breq X96
	xjmp L2082
X96:
	.dbline 6225
	.dbline 6226
;    	 index = 55;
	ldi R20,55
	.dbline 6227
; 	 mix_channelsD_Ldata = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	sts _mix_channelsD_Ldata,R16
	.dbline 6229
; 	// clear watchdog timer, just in case
;  	index++;
	inc R20
	.dbline 6230
; 	WDR();
	wdr
	.dbline 6232
; 	
; 	mix_channelsD_Rdata = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	sts _mix_channelsD_Rdata,R16
	.dbline 6233
; 	index++;
	inc R20
	.dbline 6235
; 		
; 	array_index=0;
	.dbline 6237
; 	// clear watchdog timer, just in case
; 	WDR();
	wdr
	xjmp L2085
L2084:
	.dbline 6239
	.dbline 6240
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
	.dbline 6241
	inc R20
	.dbline 6242
	inc R22
	.dbline 6243
L2085:
	.dbline 6239
; 	    
; 	while (array_index < 8){
	cpi R22,8
	brlo L2084
	.dbline 6245
; 	  mix_gainD[array_index] = EEPROMread(index);
; 	  index++;
; 	  array_index++;
; 	  }
; 	  
; 	  array_index=0;
	clr R22
	.dbline 6247
; 	  // clear watchdog timer, just in case
; 	  WDR();
	wdr
	xjmp L2088
L2087:
	.dbline 6249
	.dbline 6250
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
	.dbline 6251
	inc R20
	.dbline 6252
	inc R22
	.dbline 6253
L2088:
	.dbline 6249
; 	    
; 	while (array_index < 8){
	cpi R22,8
	brlo L2087
	.dbline 6254
; 	  mix_gainD_R[array_index] = EEPROMread(index);
; 	  index++;
; 	  array_index++;
; 	  }
; 	}
L2082:
	.dbline 6256
; 	
;   UART0_enable();
	xcall _UART0_enable
	.dbline 6257
;   SPI_enable();
	xcall _SPI_enable
	.dbline -2
L2057:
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
	.dbline 6262
; 	
; }
; /*************************************************************/
; unsigned char RECALL(unsigned char offset)
; {
	.dbline 6263
;  unsigned char index = offset, array_index = 0;
	mov R22,R10
	.dbline 6263
	clr R20
	xjmp L2092
L2091:
	.dbline 6266
	.dbline 6267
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
	.dbline 6268
	inc R22
	.dbline 6269
	inc R20
	.dbline 6272
	wdr
	.dbline 6273
L2092:
	.dbline 6266
;  unsigned char data1[CHANNELS];
;  
;  while (index < (offset + 8)){
	mov R24,R10
	subi R24,248    ; addi 8
	cp R22,R24
	brlo L2091
	.dbline 6275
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
L2090:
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
	.dbline 6279
; }
; /*************************************************************/
; void SAVE_MODE_IN_EEPROM(void)
; {
	.dbline 6281
;  
;  UART0_disable();
	xcall _UART0_disable
	.dbline 6282
;  SPI_disable();
	xcall _SPI_disable
	xjmp L2097
L2096:
	.dbline 6286
	wdr
L2097:
	.dbline 6285
;  
;  // Store key information, if startup does not read 0xAA at address 64 do not allow information to be read from EEPROM
;    	while (EEPROMwrite(KEY_ADDRESS_MODE, KEY))
	ldi R18,170
	ldi R16,230
	ldi R17,0
	xcall _EEPROMwrite
	cpi R16,0
	cpc R16,R17
	brne L2096
X97:
	.dbline 6288
; 		WDR();
; 	
; 	WDR();
	wdr
	.dbline 6289
;  	SAVE_DATA(MODE_ADDRESS, mode);
	lds R18,_mode
	ldi R16,229
	xcall _SAVE_DATA
	.dbline 6290
; 	WDR();
	wdr
	.dbline 6291
; 	SAVE_DATA(OUTPUT_ADDRESS, output);
	lds R18,_output
	ldi R16,228
	xcall _SAVE_DATA
	.dbline 6292
; 	WDR();
	wdr
	.dbline 6293
; 	SAVE_DATA(DIM_ADDRESS, dim);
	lds R18,_dim
	ldi R16,227
	xcall _SAVE_DATA
	.dbline 6294
; 	WDR();
	wdr
	.dbline 6295
; 	SAVE_DATA(SPEAKER_ADDRESS, speaker);
	lds R18,_speaker
	ldi R16,226
	xcall _SAVE_DATA
	.dbline 6296
; 	WDR();
	wdr
	.dbline 6297
; 	SAVE_DATA(MONITOR_ADDRESS, monitor_output);
	lds R18,_monitor_output
	ldi R16,225
	xcall _SAVE_DATA
	.dbline 6298
; 	WDR();
	wdr
	.dbline 6299
; 	SAVE_DATA(REFERENCE_ADDRESS, reference);
	lds R18,_reference
	ldi R16,224
	xcall _SAVE_DATA
	.dbline 6300
; 	WDR();
	wdr
	.dbline 6302
; 		
;  UART0_enable();
	xcall _UART0_enable
	.dbline 6303
;  SPI_enable();
	xcall _SPI_enable
	.dbline -2
L2095:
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
	.dbline 6308
;  	
; }
; /*************************************************************/
; void SAVE_DATA(unsigned char address1, unsigned char data1)
; {
	xjmp L2101
L2100:
	.dbline 6310
	wdr
L2101:
	.dbline 6309
;  while (EEPROMwrite(address1, data1))
	mov R18,R20
	mov R16,R22
	clr R17
	xcall _EEPROMwrite
	cpi R16,0
	cpc R16,R17
	brne L2100
X98:
	.dbline -2
L2099:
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
	.dbline 6314
; 	WDR();
; }
; /*************************************************************/
; void RECALL_MODE_FROM_EEPROM(void)
; {
	.dbline 6317
;  unsigned char data;
;  
;  UART0_disable();
	xcall _UART0_disable
	.dbline 6318
;  SPI_disable();
	xcall _SPI_disable
	.dbline 6320
; 	
;  data = EEPROMread(KEY_ADDRESS_MODE);		// check if valid data has been stored in EEPROM
	ldi R16,230
	ldi R17,0
	xcall _EEPROMread
	mov R20,R16
	.dbline 6322
;  
;  if (data == KEY){
	cpi R16,170
	brne L2104
	.dbline 6322
	.dbline 6323
;  	WDR();
	wdr
	.dbline 6324
; 	mode = EEPROMread(MODE_ADDRESS);
	ldi R16,229
	ldi R17,0
	xcall _EEPROMread
	sts _mode,R16
	.dbline 6325
; 	setup_temp_mode = mode;
	mov R2,R16
	sts _setup_temp_mode,R2
	.dbline 6326
; 	WDR();
	wdr
	.dbline 6327
; 	output = EEPROMread(OUTPUT_ADDRESS);
	ldi R16,228
	ldi R17,0
	xcall _EEPROMread
	sts _output,R16
	.dbline 6328
; 	WDR();
	wdr
	.dbline 6329
; 	dim = EEPROMread(DIM_ADDRESS);
	ldi R16,227
	ldi R17,0
	xcall _EEPROMread
	sts _dim,R16
	.dbline 6330
; 	WDR();
	wdr
	.dbline 6331
; 	speaker = EEPROMread(SPEAKER_ADDRESS);
	ldi R16,226
	ldi R17,0
	xcall _EEPROMread
	sts _speaker,R16
	.dbline 6332
; 	WDR();
	wdr
	.dbline 6333
; 	monitor_output = EEPROMread(MONITOR_ADDRESS);
	ldi R16,225
	ldi R17,0
	xcall _EEPROMread
	sts _monitor_output,R16
	.dbline 6334
; 	WDR();
	wdr
	.dbline 6335
; 	reference = EEPROMread(REFERENCE_ADDRESS);
	ldi R16,224
	ldi R17,0
	xcall _EEPROMread
	sts _reference,R16
	.dbline 6336
; 	WDR();
	wdr
	.dbline 6337
; 	input_type = EEPROMread(SOURCE_ADDRESS);
	ldi R16,223
	ldi R17,0
	xcall _EEPROMread
	sts _input_type,R16
	.dbline 6338
; 	WDR();
	wdr
	.dbline 6339
; 	}
L2104:
	.dbline 6341
; 
;  UART0_enable();
	xcall _UART0_enable
	.dbline 6342
;  SPI_enable();
	xcall _SPI_enable
	.dbline -2
L2103:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r data 20 c
	.dbend
	.dbfunc e main _main fV
	.even
_main::
	.dbline -1
	.dbline 6349
; 	
; }
; /*****************************************************************/
; /*			MAIN PROGRAM STARTS HERE							 */
; /*****************************************************************/
; void main()
; {
	.dbline 6350
;  	initialization();
	xcall _initialization
	.dbline 6352
;  	
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 6353
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 6354
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 6356
; 	
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 6357
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 6358
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 6360
; 	
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 6361
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 6362
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 6364
; 	
; 	CONFIGURE_ALTERA();
	xcall _CONFIGURE_ALTERA
	.dbline 6370
; 	//LOAD_ALTERA();
; /*	//initialize the audio reciever
;  	init_CS8416();
;  	//initialize the DSP
; 	RESET_SHARC();*/
; 	RECALL_MODE_FROM_EEPROM();
	xcall _RECALL_MODE_FROM_EEPROM
	.dbline 6371
; 	RECALL_MIX_FROM_EEPROM();
	xcall _RECALL_MIX_FROM_EEPROM
	.dbline 6373
; 	
; 	ALTERA_TRANSLATE_UART0();  			 	 	   		   // sort data from UART for ALTERA
	xcall _ALTERA_TRANSLATE_UART0
	.dbline 6374
; 	ALTERA_SORT();		  	   			 	 	   		   // sort data to be sent to ALTERA
	xcall _ALTERA_SORT
	.dbline 6375
; 	ALTERA_read_write();		  	   			 	 	   // reads and writes data to the Altera
	xcall _ALTERA_read_write
	.dbline 6378
; 	
; 	//initialize the audio reciever
;  	init_CS8416();
	xcall _init_CS8416
	.dbline 6380
;  	//initialize the DSP
; 	RESET_SHARC();
	xcall _RESET_SHARC
	xjmp L2108
L2107:
	.dbline 6383
	.dbline 6384
	wdr
	.dbline 6388
	xcall _CS8416_READ_LOCK_ALL
	sts _Astatus,R16
	.dbline 6389
	xcall _RESET_CS8416_REF
	.dbline 6390
	lds R2,_Astatus
	sts _Adata,R2
	.dbline 6391
	xcall _TRANSLATE_AUDIO_INPUT_TYPE
	.dbline 6392
	lds R16,_Astatus
	xcall _ISOLATE_INPUT_STATUS
	sts _Astatus,R16
	.dbline 6393
	xcall _TRANSLATE_AUDIO_REFERENCE_INPUT
	.dbline 6394
	xcall _RESET_CS8416
	.dbline 6396
	wdr
	.dbline 6415
	xcall _ALTERA_TRANSLATE_UART0
	.dbline 6416
	xcall _ALTERA_SORT
	.dbline 6417
	xcall _ALTERA_read_write
	.dbline 6418
	xcall _ALIGNMENT_CHECK
	sts _error0,R16
	.dbline 6439
	in R16,0x1
	xcall _DOLBY_error
	sts _Dstatus,R16
	.dbline 6440
	xcall _SPI_translation
	.dbline 6441
	xcall _Metadata_translation
	.dbline 6443
	wdr
	.dbline 6449
	ldi R16,<_uart_rx_buffer0
	ldi R17,>_uart_rx_buffer0
	xcall _UART0_translate
	.dbline 6450
	xcall _UART0_setup
	.dbline 6451
	xcall _UART0_transmit_counter
	.dbline 6453
	wdr
	.dbline 6457
	xcall _UART1_translate
	.dbline 6459
	wdr
	.dbline 6462
	xcall _SAVE_MIX_IN_EEPROM
	.dbline 6463
	xcall _SPI_control
	.dbline 6465
	xcall _DOLBY_RESET
	.dbline 6467
L2108:
	.dbline 6382
	xjmp L2107
X99:
	.dbline -2
L2106:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v107w\v107w.c
_solo_selection::
	.blkb 1
	.dbsym e solo_selection _solo_selection c
_mode_select::
	.blkb 1
	.dbsym e mode_select _mode_select c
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
_surround_90_phase_shift::
	.blkb 1
	.dbsym e surround_90_phase_shift _surround_90_phase_shift c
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
_surround_3db_attn::
	.blkb 1
	.dbsym e surround_3db_attn _surround_3db_attn c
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
_LFE_lowpass_filter::
	.blkb 1
	.dbsym e LFE_lowpass_filter _LFE_lowpass_filter c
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
_bandwidth_lowpass_filter::
	.blkb 1
	.dbsym e bandwidth_lowpass_filter _bandwidth_lowpass_filter c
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
_DC_highpass_filter::
	.blkb 1
	.dbsym e DC_highpass_filter _DC_highpass_filter c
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
_copyright::
	.blkb 1
	.dbsym e copyright _copyright c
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
_original_bitstream::
	.blkb 1
	.dbsym e original_bitstream _original_bitstream c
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
_compression_gain::
	.blkb 1
	.dbsym e compression_gain _compression_gain c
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
_dynamic_range_gain::
	.blkb 1
	.dbsym e dynamic_range_gain _dynamic_range_gain c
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
_DD_lo_ro_surround_mix::
	.blkb 1
	.dbsym e DD_lo_ro_surround_mix _DD_lo_ro_surround_mix c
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
_DD_lo_ro_center_mix::
	.blkb 1
	.dbsym e DD_lo_ro_center_mix _DD_lo_ro_center_mix c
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
_DD_stereo_downmix::
	.blkb 1
	.dbsym e DD_stereo_downmix _DD_stereo_downmix c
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
_DD_lt_rt_center_mix::
	.blkb 1
	.dbsym e DD_lt_rt_center_mix _DD_lt_rt_center_mix c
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
_DD_lt_rt_surround_mix::
	.blkb 1
	.dbsym e DD_lt_rt_surround_mix _DD_lt_rt_surround_mix c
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
_ad_converter::
	.blkb 1
	.dbsym e ad_converter _ad_converter c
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
_dolby_headphone::
	.blkb 1
	.dbsym e dolby_headphone _dolby_headphone c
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
_dolby_surround_ex::
	.blkb 1
	.dbsym e dolby_surround_ex _dolby_surround_ex c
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
_rx_buffer1::
	.blkb 24
	.dbsym e rx_buffer1 _rx_buffer1 A[24:24]c
_uart_rx_data1::
	.blkb 1
	.dbsym e uart_rx_data1 _uart_rx_data1 c
_uart_rx_buffer1::
	.blkb 10
	.dbsym e uart_rx_buffer1 _uart_rx_buffer1 A[10:10]c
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
