	.module v106w.c
	.area data(ram, con, rel)
_lock_status::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e lock_status _lock_status c
_lock_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e lock_counter _lock_counter i
_ref_lock_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e ref_lock_counter _ref_lock_counter i
_ref_lock_status::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e ref_lock_status _ref_lock_status c
_input::
	.blkb 1
	.area idata
	.byte 49
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e input _input c
_input_type::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e input_type _input_type c
_pinput_type::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e pinput_type _pinput_type c
_information_refresh::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e information_refresh _information_refresh c
_data_available0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e data_available0 _data_available0 c
_uart_received0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e uart_received0 _uart_received0 c
_uart_rx_index0::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e uart_rx_index0 _uart_rx_index0 c
_uart_tx_index0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e uart_tx_index0 _uart_tx_index0 c
_tx_send_data0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e tx_send_data0 _tx_send_data0 c
_rx_index0::
	.blkb 1
	.area idata
	.byte 32
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e rx_index0 _rx_index0 c
_rx_index_temp0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e rx_index_temp0 _rx_index_temp0 c
_uart_sort_data0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e uart_sort_data0 _uart_sort_data0 c
_uart_new_data_sorted0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e uart_new_data_sorted0 _uart_new_data_sorted0 c
_uart_received_POUND0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e uart_received_POUND0 _uart_received_POUND0 c
_uart_received_DOLLAR0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e uart_received_DOLLAR0 _uart_received_DOLLAR0 c
_translate_index0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e translate_index0 _translate_index0 c
_POUND_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e POUND_index _POUND_index c
_DOLLAR_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e DOLLAR_index _DOLLAR_index c
_uart_byte0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e uart_byte0 _uart_byte0 c
_uart_byte0_next::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e uart_byte0_next _uart_byte0_next c
_uart_received1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e uart_received1 _uart_received1 c
_uart_rx_index1::
	.blkb 1
	.area idata
	.byte 9
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e uart_rx_index1 _uart_rx_index1 c
_uart_tx_index1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e uart_tx_index1 _uart_tx_index1 c
_uart_tx_data1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e uart_tx_data1 _uart_tx_data1 c
_tx_send_data1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e tx_send_data1 _tx_send_data1 c
_rx_index1::
	.blkb 1
	.area idata
	.byte 32
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e rx_index1 _rx_index1 c
_rx_index_temp1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e rx_index_temp1 _rx_index_temp1 c
_uart_sort_data1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e uart_sort_data1 _uart_sort_data1 c
_uart_new_data_sorted1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e uart_new_data_sorted1 _uart_new_data_sorted1 c
_uart_received_POUND1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e uart_received_POUND1 _uart_received_POUND1 c
_uart_received_DOLLAR1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e uart_received_DOLLAR1 _uart_received_DOLLAR1 c
_translate_index1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e translate_index1 _translate_index1 c
_uart_byte1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e uart_byte1 _uart_byte1 c
_uart_byte1_next::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e uart_byte1_next _uart_byte1_next c
_mode1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e mode1 _mode1 c
_mode2::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e mode2 _mode2 c
_ProgramNumber::
	.blkb 1
	.area idata
	.byte 49
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e ProgramNumber _ProgramNumber c
_reference::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e reference _reference c
_speaker_mute::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e speaker_mute _speaker_mute c
_volume_level::
	.blkb 1
	.area idata
	.byte 30
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e volume_level _volume_level c
_audio_monitor::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e audio_monitor _audio_monitor c
_preset_index::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e preset_index _preset_index c
_current_preset::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e current_preset _current_preset c
_save_preset::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e save_preset _save_preset c
_preset_selector::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e preset_selector _preset_selector c
_save_data::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e save_data _save_data c
_setup_mode::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e setup_mode _setup_mode c
_setup_temp_mode::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e setup_temp_mode _setup_temp_mode c
_PLEenable::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e PLEenable _PLEenable c
_PLE::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e PLE _PLE c
_speaker::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e speaker _speaker c
_mode::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e mode _mode c
_output::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e output _output c
_speakerON::
	.blkb 1
	.area idata
	.byte 16
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e speakerON _speakerON c
_voiceover::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e voiceover _voiceover c
_VoiceoverEnable::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e VoiceoverEnable _VoiceoverEnable c
_swap::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e swap _swap c
_DimEnable::
	.blkb 1
	.area idata
	.byte 61
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e DimEnable _DimEnable c
_dim::
	.blkb 1
	.area idata
	.byte 61
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e dim _dim c
_bypass4::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e bypass4 _bypass4 c
_bypass3::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e bypass3 _bypass3 c
_bypass2::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e bypass2 _bypass2 c
_bypass1::
	.blkb 1
	.area idata
	.byte 16
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e bypass1 _bypass1 c
_DialNormEnabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e DialNormEnabled _DialNormEnabled c
_MixLevelEnabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e MixLevelEnabled _MixLevelEnabled c
_DataRateEnabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e DataRateEnabled _DataRateEnabled c
_FrameRateEnabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e FrameRateEnabled _FrameRateEnabled c
_ext_volume_level::
	.blkb 1
	.area idata
	.byte 30
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e ext_volume_level _ext_volume_level c
_error0::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e error0 _error0 c
_mode2volume::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e mode2volume _mode2volume c
_altera_aes4_input::
	.blkb 1
	.area idata
	.byte 3
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e altera_aes4_input _altera_aes4_input c
_altera_aes3_input_MSB::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e altera_aes3_input_MSB _altera_aes3_input_MSB c
_altera_aes3_input_LSB::
	.blkb 1
	.area idata
	.byte 2
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e altera_aes3_input_LSB _altera_aes3_input_LSB c
_altera_aes2_input::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e altera_aes2_input _altera_aes2_input c
_altera_aes1_input::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e altera_aes1_input _altera_aes1_input c
_altera_audio_input::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e altera_audio_input _altera_audio_input c
_altera_reference_input::
	.blkb 1
	.area idata
	.byte 5
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e altera_reference_input _altera_reference_input c
_demuxselect::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e demuxselect _demuxselect c
_demux12select::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e demux12select _demux12select c
_monitor_output::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e monitor_output _monitor_output c
_monitor_select::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e monitor_select _monitor_select c
_monitor_individual_channels::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e monitor_individual_channels _monitor_individual_channels c
_RAW_bitstream_format1::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e RAW_bitstream_format1 _RAW_bitstream_format1 c
_RAW_bitstream_format::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e RAW_bitstream_format _RAW_bitstream_format c
_buffer_count::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e buffer_count _buffer_count c
_loop_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e loop_counter _loop_counter i
_bit_depth::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e bit_depth _bit_depth c
_dolby_reset::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e dolby_reset _dolby_reset c
_bootloader::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbsym e bootloader _bootloader c
	.area bootloader(rom, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.area text(rom, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbfunc e wait_ms _wait_ms fV
;              i -> R20,R21
;           time -> R16,R17
	.even
_wait_ms::
	xcall push_gset1
	.dbline -1
	.dbline 800
; //Ams8E-1 V105
; //May 2, 2005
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
	.dbline 803
; 	int i;
; 	
; 	while(time){
	.dbline 804
; 	 		  for(i=0;i<100;i++)
	clr R20
	clr R21
L5:
	.dbline 805
	wdr
L6:
	.dbline 804
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 804
	cpi R20,100
	ldi R30,0
	cpc R21,R30
	brlt L5
	.dbline 807
	subi R16,1
	sbci R17,0
	.dbline 808
L3:
	.dbline 803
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
	.dbline 813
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
	.dbline 816
; 	int i;
; 	
; 	while(time){
	.dbline 817
; 	 		  for(i=0;i<=1;i++)
	clr R20
	clr R21
L13:
	.dbline 818
	wdr
L14:
	.dbline 817
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 817
	ldi R24,1
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge L13
	.dbline 820
	subi R16,1
	sbci R17,0
	.dbline 821
L11:
	.dbline 816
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
	.dbline 827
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
	.dbline 830
;  //stop errant interrupts until set up
; 
;  CLI(); 	   			  //disable all interrupts
	cli
	.dbline 831
;  XDIV  = 0x00; 			  //xtal divider
	clr R2
	out 0x3c,R2
	.dbline 832
;  XMCRA = 0x00; 			  //external memory
	sts 109,R2
	.dbline 833
;  port_init();
	xcall _port_init
	.dbline 834
;  spi_init();
	xcall _spi_init
	.dbline 835
;  watchdog_init();
	xcall _watchdog_init
	.dbline 836
;  uart0_init();
	xcall _uart0_init
	.dbline 837
;  uart1_init();
	xcall _uart1_init
	.dbline 839
;  
;  MCUCR = 0x00;
	clr R2
	out 0x35,R2
	.dbline 840
;  MCUCSR = 0x00;	 		  //JTAG enabled
	out 0x34,R2
	.dbline 841
;  EICRA = 0x00; 	 		  //extended ext ints
	sts 106,R2
	.dbline 842
;  EICRB = 0x00; 			  //extended ext ints
	out 0x3a,R2
	.dbline 843
;  EIMSK = 0x00;
	out 0x39,R2
	.dbline 844
;  TIMSK = 0x00; 			  //timer interrupt sources
	out 0x37,R2
	.dbline 845
;  ETIMSK = 0x00; 		  //extended timer interrupt sources
	sts 125,R2
	.dbline 846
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
	.dbline 854
; 
;  //all peripherals are now initialised
; }
; /*********************************************************************/
; // in the data direction registers 1 = output, 0 = input
; 
; void port_init(void)
; {
	.dbline 855
;  PORTA = 0xFF;
	ldi R24,255
	out 0x1b,R24
	.dbline 856
;  DDRA  = 0xF0;
	ldi R24,240
	out 0x1a,R24
	.dbline 857
;  PORTB = 0xF4;
	ldi R24,244
	out 0x18,R24
	.dbline 858
;  DDRB  = 0xFB;
	ldi R24,251
	out 0x17,R24
	.dbline 859
;  PORTC = 0xBF; //m103 output only
	ldi R24,191
	out 0x15,R24
	.dbline 860
;  DDRC  = 0xEF;
	ldi R24,239
	out 0x14,R24
	.dbline 861
;  PORTD = 0xFF;
	ldi R24,255
	out 0x12,R24
	.dbline 862
;  DDRD  = 0xBF;
	ldi R24,191
	out 0x11,R24
	.dbline 863
;  PORTE = 0xAF;
	ldi R24,175
	out 0x3,R24
	.dbline 864
;  DDRE  = 0x47;
	ldi R24,71
	out 0x2,R24
	.dbline 865
;  PORTF = 0xFF;
	ldi R24,255
	sts 98,R24
	.dbline 866
;  DDRF  = 0xFC;
	ldi R24,252
	sts 97,R24
	.dbline 867
;  PORTG = 0x1B;
	ldi R24,27
	sts 101,R24
	.dbline 868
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
	.dbline 875
;  
; }
; /******************************************************************/
; //Watchdog initialisation
; // prescale: 16K cycles
; void watchdog_init(void)
; {
	.dbline 876
;  WDR(); //this prevents a timout on enabling
	wdr
	.dbline 877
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
	.dbline 883
; }
; /*******************************************************************/
; //SPI initialisation
; // clock rate: 1228799hz
; void spi_init(void)
; {
	.dbline 884
;  SPCR = 0xCC; //setup SPI
	ldi R24,204
	out 0xd,R24
	.dbline 885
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
	.dbline 889
; }
; /*****************************************************************/
; void SPI_control(void)
; {
	.dbline 890
;  if (buffer_count >= SPI_BUFFER_CONSTANT){
	lds R24,_buffer_count
	cpi R24,3
	brlo L22
	.dbline 890
	.dbline 891
;  	SPI_disable1();
	xcall _SPI_disable1
	.dbline 892
; 	}
	xjmp L23
L22:
	.dbline 893
;  else if (loop_counter == LOOP_CONSTANT){
	lds R24,_loop_counter
	lds R25,_loop_counter+1
	cpi R24,144
	ldi R30,1
	cpc R25,R30
	brne L24
	.dbline 893
	.dbline 894
; 	SPI_enable1();
	xcall _SPI_enable1
	.dbline 895
; 	}
	xjmp L25
L24:
	.dbline 897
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
	.dbline 903
; 	
; }
; 
; 	
; void SPI_disable1(void)
; {
	.dbline 904
;  SPCR &= ~0x80;		  // disable the SPI interrupt
	cbi 0xd,7
	.dbline 905
;  buffer_full = NO;
	clr R2
	sts _buffer_full,R2
	.dbline 906
;  loop_counter = 0;
	clr R3
	sts _loop_counter+1,R3
	sts _loop_counter,R2
	.dbline 907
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
	.dbline 911
; }
; 
; void SPI_enable1(void)
; {
	.dbline 912
;  SPCR |= 0x80;		 // enable the SPI interrupt
	sbi 0xd,7
	.dbline 913
;  buffer_full = NO;
	clr R2
	sts _buffer_full,R2
	.dbline 914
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
	.dbline 919
; }
; 
; 	
; void SPI_disable(void)
; {
	.dbline 920
;  SPCR &= ~0x80;		  // disable the SPI interrupt
	cbi 0xd,7
	.dbline 921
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
	.dbline 927
;  //loop_counter = 0;
;  //buffer_count = 0;
; }
; 
; void SPI_enable(void)
; {
	.dbline 928
;  SPCR |= 0x80;		 // enable the SPI interrupt
	sbi 0xd,7
	.dbline 929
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
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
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
	.dbline 935
;  //loop_counter = 0;
; }
; /*****************************************************************/
; #pragma interrupt_handler spi_stc_isr:18
; void spi_stc_isr(void)
; {
	.dbline 939
;  
;  //byte in SPDR has been sent/received
; 
;  if (frame_sync == NO){
	lds R2,_frame_sync
	tst R2
	brne L31
	.dbline 939
	.dbline 940
;  	frame_sync2 = frame_sync1;		  		//move the previous byte to the MSByte
	lds R2,_frame_sync1
	sts _frame_sync2,R2
	.dbline 941
; 	frame_sync1 = SPDR;						//move the new byte to the LSByte
	in R2,0xf
	sts _frame_sync1,R2
	.dbline 943
; 	
; 	if (frame_sync2 == 0x02 && frame_sync1 == 0xCF){
	lds R24,_frame_sync2
	cpi R24,2
	brne L32
	mov R24,R2
	cpi R24,207
	brne L32
	.dbline 943
	.dbline 944
; 	   frame_sync = YES;	   			   //if frame sync has been received, put the rest of data in the array
	ldi R24,1
	sts _frame_sync,R24
	.dbline 945
; 	   receive_in = 0;					   //reset index
	clr R2
	sts _receive_in,R2
	.dbline 946
; 	   }
	.dbline 947
; 	 }   
	xjmp L32
L31:
	.dbline 949
;  
;  else if (frame_sync == YES){
	lds R24,_frame_sync
	cpi R24,1
	brne L35
	.dbline 949
	.dbline 950
;  	if (receive_in < 134){
	lds R24,_receive_in
	cpi R24,134
	brsh L37
	.dbline 950
	.dbline 951
; 	   SPI_data_buffer[receive_in] = SPDR;		//if frame sync has been received load buffer
	ldi R24,<_SPI_data_buffer
	ldi R25,>_SPI_data_buffer
	lds R30,_receive_in
	clr R31
	add R30,R24
	adc R31,R25
	in R2,0xf
	std z+0,R2
	.dbline 952
; 	   receive_in++;				  			//increment index
	lds R24,_receive_in
	subi R24,255    ; addi 1
	sts _receive_in,R24
	.dbline 953
; 	   }
	xjmp L38
L37:
	.dbline 954
; 	else{
	.dbline 955
; 	   SPI_data_buffer[135] = SPDR;				//if frame sync has been received load buffer
	in R2,0xf
	sts _SPI_data_buffer+135,R2
	.dbline 956
; 	   frame_sync = NO;		  					//look for next frame sync
	clr R2
	sts _frame_sync,R2
	.dbline 957
; 	   buffer_full = YES;						//buffer is full, allow for translation
	ldi R24,1
	sts _buffer_full,R24
	.dbline 958
; 	   }
L38:
	.dbline 959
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
	.dbline 970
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
	.dbline 971
;  UCSR0B = 0x00; 	 //disable while setting baud rate
	clr R2
	out 0xa,R2
	.dbline 972
;  UCSR0A = 0x00;
	out 0xb,R2
	.dbline 973
;  UCSR0C = 0x06;
	ldi R24,6
	sts 149,R24
	.dbline 974
;  UBRR0L = 0x1F; 	 //set baud rate lo
	ldi R24,31
	out 0x9,R24
	.dbline 975
;  UBRR0H = 0x00; 	 //set baud rate hi
	sts 144,R2
	.dbline 976
;  UCSR0B = 0x98;
	ldi R24,152
	out 0xa,R24
	.dbline 978
; 
;  PORTF |= 0x08; 	 //set U10 to be TX
	lds R24,98
	ori R24,8
	sts 98,R24
	.dbline 979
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
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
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
	.dbline 985
;  
; }
; 
; #pragma interrupt_handler uart0_rx_isr:19
; void uart0_rx_isr(void)
; {
	.dbline 986
;   uart_rx_data0 = UDR0;
	in R2,0xc
	sts _uart_rx_data0,R2
	.dbline 988
;  
;   uart_new_data_sorted0++;
	lds R24,_uart_new_data_sorted0
	subi R24,255    ; addi 1
	sts _uart_new_data_sorted0,R24
	.dbline 989
;   if (uart_rx_index0 == UART_RECEIVE_BUFFER){
	lds R24,_uart_rx_index0
	cpi R24,255
	brne L42
	.dbline 989
	.dbline 990
;  	   uart_rx_index0 = 0;
	clr R2
	sts _uart_rx_index0,R2
	.dbline 991
; 	   uart_rx_buffer0[uart_rx_index0] = uart_rx_data0;
	ldi R24,<_uart_rx_buffer0
	ldi R25,>_uart_rx_buffer0
	mov R30,R2
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_uart_rx_data0
	std z+0,R2
	.dbline 992
; 	   }
	xjmp L43
L42:
	.dbline 993
	.dbline 994
	lds R24,_uart_rx_index0
	subi R24,255    ; addi 1
	sts _uart_rx_index0,R24
	.dbline 995
	ldi R24,<_uart_rx_buffer0
	ldi R25,>_uart_rx_buffer0
	lds R30,_uart_rx_index0
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_uart_rx_data0
	std z+0,R2
	.dbline 996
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
	.dbline 1000
;  	else{
;  	   uart_rx_index0++;
; 	   uart_rx_buffer0[uart_rx_index0] = uart_rx_data0;
; 	   }
; }
; 
; void UART0_disable(void)
; {
	.dbline 1001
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
	.dbline 1005
; }
; 
; void UART0_enable(void)
; {
	.dbline 1006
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
	.dbline 1015
; }
; /***************************************************************/
; //UART1 initialisation
; // desired baud rate:38400
; // actual baud rate:38400 (0.0%)
; // char size: 8 bit
; // parity: Disabled
; void uart1_init(void)
; {
	.dbline 1016
;  UCSR1B = 0x00; //disable while setting baud rate
	clr R2
	sts 154,R2
	.dbline 1017
;  UCSR1A = 0x00;
	sts 155,R2
	.dbline 1018
;  UCSR1C = 0x06;
	ldi R24,6
	sts 157,R24
	.dbline 1019
;  UBRR1L = 0x07; //set baud rate lo
	ldi R24,7
	sts 153,R24
	.dbline 1020
;  UBRR1H = 0x00; //set baud rate hi
	sts 152,R2
	.dbline 1021
;  UCSR1B = 0x98;
	ldi R24,152
	sts 154,R24
	.dbline 1023
;  
;  PORTD |= 0x20; 	 //set U10 to be TX
	sbi 0x12,5
	.dbline 1024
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
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
	.dbfunc e uart1_rx_isr _uart1_rx_isr fV
	.even
_uart1_rx_isr::
	st -y,R2
	st -y,R24
	in R2,0x3f
	st -y,R2
	.dbline -1
	.dbline 1030
	.dbline 1031
	lds R2,156
	sts _uart_rx_data1,R2
	.dbline 1032
	mov R24,R2
	cpi R24,80
	brne L48
	.dbline 1033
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
	.dbline 1041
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
	.dbline 1042
;  if (bootloader == YES){
	lds R24,_bootloader
	cpi R24,1
	brne L51
	.dbline 1042
	.dbline 1043
;  	SPI_disable();
	xcall _SPI_disable
	.dbline 1044
; 	UART0_disable();
	xcall _UART0_disable
	xjmp L54
L53:
	.dbline 1047
	.dbline 1048
	wdr
	.dbline 1049
	ldi R16,13
	xcall _UART1_transmit
	.dbline 1050
L54:
	.dbline 1047
	lds R2,_uart_tx_data1
	tst R2
	breq L53
	.dbline 1052
	jmp loader
	.dbline 1053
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
	.dbline 1057
	.dbline 1058
	lds R2,155
	sbrs R2,5
	rjmp L57
	.dbline 1058
	.dbline 1059
	sts 156,R16
	.dbline 1060
	lds R24,_uart_tx_data1
	subi R24,255    ; addi 1
	sts _uart_tx_data1,R24
	.dbline 1061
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
	.dbline 1065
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
	.dbline 1066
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
	.dbline 1070
; }
; /***************************************************************/
; void UART0_transmit_counter(void)
; {
	.dbline 1071
;  	if (transmit_counter0 != Transmit_Counter)
	lds R24,_transmit_counter0
	cpi R24,2
	breq L61
	.dbline 1072
; 	   transmit_counter0++;
	subi R24,255    ; addi 1
	sts _transmit_counter0,R24
	xjmp L62
L61:
	.dbline 1073
; 	else{
	.dbline 1074
; 	   transmit_counter0 = 0;	   //start the transmit counter
	clr R2
	sts _transmit_counter0,R2
	.dbline 1075
; 	   if (uart_tx_data0 == 0){
	lds R2,_uart_tx_data0
	tst R2
	brne L63
	.dbline 1075
	.dbline 1076
; 	   	  UART0_transmit(POUND);
	ldi R16,35
	xcall _UART0_transmit
	.dbline 1077
; 		  }
	xjmp L64
L63:
	.dbline 1078
; 	   else if (uart_tx_data0 == 1){
	lds R24,_uart_tx_data0
	cpi R24,1
	brne L65
	.dbline 1078
	.dbline 1079
; 		  UART0_transmit(chA);
	ldi R16,65
	xcall _UART0_transmit
	.dbline 1080
; 		  }
	xjmp L66
L65:
	.dbline 1081
; 	   else if (uart_tx_data0 == 2){
	lds R24,_uart_tx_data0
	cpi R24,2
	brne L67
	.dbline 1081
	.dbline 1082
; 		  UART0_transmit(Dformat);
	lds R16,_Dformat
	xcall _UART0_transmit
	.dbline 1083
; 		  }
	xjmp L68
L67:
	.dbline 1084
; 	   else if (uart_tx_data0 == 3){
	lds R24,_uart_tx_data0
	cpi R24,3
	brne L69
	.dbline 1084
	.dbline 1085
; 	   	  UART0_transmit(chB);
	ldi R16,66
	xcall _UART0_transmit
	.dbline 1086
; 		  }
	xjmp L70
L69:
	.dbline 1087
; 	   else if (uart_tx_data0 == 4){
	lds R24,_uart_tx_data0
	cpi R24,4
	brne L71
	.dbline 1087
	.dbline 1088
; 	   	  UART0_transmit(configuration);
	lds R16,_configuration
	xcall _UART0_transmit
	.dbline 1089
; 		  }
	xjmp L72
L71:
	.dbline 1090
; 	   else if (uart_tx_data0 == 5){
	lds R24,_uart_tx_data0
	cpi R24,5
	brne L73
	.dbline 1090
	.dbline 1091
; 	   	  UART0_transmit(chC);	  
	ldi R16,67
	xcall _UART0_transmit
	.dbline 1092
; 		  }
	xjmp L74
L73:
	.dbline 1093
; 	   else if (uart_tx_data0 == 6){
	lds R24,_uart_tx_data0
	cpi R24,6
	brne L75
	.dbline 1093
	.dbline 1094
; 	   	  UART0_transmit(ProgramNumber);
	lds R16,_ProgramNumber
	xcall _UART0_transmit
	.dbline 1095
; 		  }
	xjmp L76
L75:
	.dbline 1096
; 	   else if (uart_tx_data0 == 7){
	lds R24,_uart_tx_data0
	cpi R24,7
	brne L77
	.dbline 1096
	.dbline 1097
; 	   	  UART0_transmit(dialnorm);
	lds R16,_dialnorm
	xcall _UART0_transmit
	.dbline 1098
; 		  }
	xjmp L78
L77:
	.dbline 1099
; 	   else if (uart_tx_data0 == 8){
	lds R24,_uart_tx_data0
	cpi R24,8
	brne L79
	.dbline 1099
	.dbline 1100
; 	   	  UART0_transmit(chD);
	ldi R16,68
	xcall _UART0_transmit
	.dbline 1101
; 		  }
	xjmp L80
L79:
	.dbline 1102
; 	   else if (uart_tx_data0 == 9){
	lds R24,_uart_tx_data0
	cpi R24,9
	brne L81
	.dbline 1102
	.dbline 1103
; 	   	  UART0_transmit(mixlevel);
	lds R16,_mixlevel
	xcall _UART0_transmit
	.dbline 1104
; 		  }
	xjmp L82
L81:
	.dbline 1105
; 	   else if (uart_tx_data0 == 10){
	lds R24,_uart_tx_data0
	cpi R24,10
	brne L83
	.dbline 1105
	.dbline 1106
; 	   	  UART0_transmit(chR);
	ldi R16,82
	xcall _UART0_transmit
	.dbline 1107
; 		  }
	xjmp L84
L83:
	.dbline 1108
; 	   else if (uart_tx_data0 == 11){
	lds R24,_uart_tx_data0
	cpi R24,11
	brne L85
	.dbline 1108
	.dbline 1109
; 	   	  UART0_transmit(frame_rate);
	lds R16,_frame_rate
	xcall _UART0_transmit
	.dbline 1110
; 		  }
	xjmp L86
L85:
	.dbline 1111
; 	   else if (uart_tx_data0 == 12){
	lds R24,_uart_tx_data0
	cpi R24,12
	brne L87
	.dbline 1111
	.dbline 1112
; 	   	  UART0_transmit(chT);
	ldi R16,84
	xcall _UART0_transmit
	.dbline 1113
; 		  }
	xjmp L88
L87:
	.dbline 1114
; 	   else if (uart_tx_data0 == 13){
	lds R24,_uart_tx_data0
	cpi R24,13
	brne L89
	.dbline 1114
	.dbline 1115
; 	   	  UART0_transmit(data_rate);
	lds R16,_data_rate
	xcall _UART0_transmit
	.dbline 1116
; 		  }
	xjmp L90
L89:
	.dbline 1117
; 	   else if (uart_tx_data0 == 14){
	lds R24,_uart_tx_data0
	cpi R24,14
	brne L91
	.dbline 1117
	.dbline 1118
; 	   	  UART0_transmit(chX);
	ldi R16,88
	xcall _UART0_transmit
	.dbline 1119
; 	   	  }
	xjmp L92
L91:
	.dbline 1120
; 	   else if (uart_tx_data0 == 15){
	lds R24,_uart_tx_data0
	cpi R24,15
	brne L93
	.dbline 1120
	.dbline 1121
; 	   	  UART0_transmit(extended_bitstream_request);
	lds R16,_extended_bitstream_request
	xcall _UART0_transmit
	.dbline 1122
; 		  }
	xjmp L94
L93:
	.dbline 1123
; 	   else if (uart_tx_data0 == 16){
	lds R24,_uart_tx_data0
	cpi R24,16
	breq X2
	xjmp L95
X2:
	.dbline 1123
	.dbline 1124
; 	   	  if (extended_bitstream_request == chA)
	lds R24,_extended_bitstream_request
	cpi R24,65
	brne L97
	.dbline 1125
; 		  	 UART0_transmit(dolby_bitstream_mode);
	lds R16,_dolby_bitstream_mode
	xcall _UART0_transmit
	xjmp L96
L97:
	.dbline 1126
; 		  else if (extended_bitstream_request == chB)
	lds R24,_extended_bitstream_request
	cpi R24,66
	brne L99
	.dbline 1127
; 		  	 UART0_transmit(dolby_surround_mode);
	lds R16,_dolby_surround_mode
	xcall _UART0_transmit
	xjmp L96
L99:
	.dbline 1128
; 		  else if (extended_bitstream_request == chC)
	lds R24,_extended_bitstream_request
	cpi R24,67
	brne L101
	.dbline 1129
; 		  	 UART0_transmit(center_mixlevel);
	lds R16,_center_mixlevel
	xcall _UART0_transmit
	xjmp L96
L101:
	.dbline 1130
; 		  else if (extended_bitstream_request == chD)
	lds R24,_extended_bitstream_request
	cpi R24,68
	brne L103
	.dbline 1131
; 		  	 UART0_transmit(surround_mixlevel);
	lds R16,_surround_mixlevel
	xcall _UART0_transmit
	xjmp L96
L103:
	.dbline 1132
; 		  else if (extended_bitstream_request == chE)
	lds R24,_extended_bitstream_request
	cpi R24,69
	brne L105
	.dbline 1133
; 		  	 UART0_transmit(rf_overmodulation);
	lds R16,_rf_overmodulation
	xcall _UART0_transmit
	xjmp L96
L105:
	.dbline 1138
; 		  //else if (extended_bitstream_request == chF)
; 		  //	 UART0_transmit(begin_gain);
; 		  //else if (extended_bitstream_request == chG)
; 		  //	 UART0_transmit(end_gain);
; 		  else if (extended_bitstream_request == chH)
	lds R24,_extended_bitstream_request
	cpi R24,72
	brne L107
	.dbline 1139
; 		  	 UART0_transmit(room_type);
	lds R16,_room_type
	xcall _UART0_transmit
	xjmp L96
L107:
	.dbline 1140
; 		  else if (extended_bitstream_request == chI)
	lds R24,_extended_bitstream_request
	cpi R24,73
	brne L109
	.dbline 1141
; 		  	 UART0_transmit(dolby_samplerate);
	lds R16,_dolby_samplerate
	xcall _UART0_transmit
	xjmp L96
L109:
	.dbline 1142
; 		  else if (extended_bitstream_request == chJ)
	lds R24,_extended_bitstream_request
	cpi R24,74
	brne L111
	.dbline 1143
; 		  	 UART0_transmit(bit_depth);
	lds R16,_bit_depth
	xcall _UART0_transmit
	xjmp L96
L111:
	.dbline 1145
; 		  
; 		  else if (extended_bitstream_request == chK)
	lds R24,_extended_bitstream_request
	cpi R24,75
	brne L113
	.dbline 1146
; 		  	 UART0_transmit(DD_lt_rt_surround_mix);
	lds R16,_DD_lt_rt_surround_mix
	xcall _UART0_transmit
	xjmp L96
L113:
	.dbline 1147
; 		  else if (extended_bitstream_request == chL)
	lds R24,_extended_bitstream_request
	cpi R24,76
	brne L115
	.dbline 1148
; 		  	 UART0_transmit(DD_lt_rt_center_mix);
	lds R16,_DD_lt_rt_center_mix
	xcall _UART0_transmit
	xjmp L96
L115:
	.dbline 1149
; 		  else if (extended_bitstream_request == chM)
	lds R24,_extended_bitstream_request
	cpi R24,77
	brne L117
	.dbline 1150
; 		  	 UART0_transmit(DD_stereo_downmix);
	lds R16,_DD_stereo_downmix
	xcall _UART0_transmit
	xjmp L96
L117:
	.dbline 1151
; 		  else if (extended_bitstream_request == chN)
	lds R24,_extended_bitstream_request
	cpi R24,78
	brne L119
	.dbline 1152
; 		  	 UART0_transmit(DD_lo_ro_center_mix);
	lds R16,_DD_lo_ro_center_mix
	xcall _UART0_transmit
	xjmp L96
L119:
	.dbline 1153
; 		  else if (extended_bitstream_request == chO)
	lds R24,_extended_bitstream_request
	cpi R24,79
	brne L121
	.dbline 1154
; 		  	 UART0_transmit(DD_lo_ro_surround_mix);
	lds R16,_DD_lo_ro_surround_mix
	xcall _UART0_transmit
	xjmp L96
L121:
	.dbline 1156
; 		  
; 		  else if (extended_bitstream_request == chP)
	lds R24,_extended_bitstream_request
	cpi R24,80
	brne L123
	.dbline 1157
; 		  	 UART0_transmit(dolby_surround_ex);
	lds R16,_dolby_surround_ex
	xcall _UART0_transmit
	xjmp L96
L123:
	.dbline 1158
; 		  else if (extended_bitstream_request == chQ)
	lds R24,_extended_bitstream_request
	cpi R24,81
	brne L125
	.dbline 1159
; 		  	 UART0_transmit(dolby_headphone);
	lds R16,_dolby_headphone
	xcall _UART0_transmit
	xjmp L96
L125:
	.dbline 1160
; 		  else if (extended_bitstream_request == chR)
	lds R24,_extended_bitstream_request
	cpi R24,82
	brne L127
	.dbline 1161
; 		  	 UART0_transmit(ad_converter);
	lds R16,_ad_converter
	xcall _UART0_transmit
	xjmp L96
L127:
	.dbline 1162
; 		  else if (extended_bitstream_request == chS)
	lds R24,_extended_bitstream_request
	cpi R24,83
	brne L129
	.dbline 1163
; 		  	 UART0_transmit(dynamic_range_gain);
	lds R16,_dynamic_range_gain
	xcall _UART0_transmit
	xjmp L96
L129:
	.dbline 1164
; 		  else if (extended_bitstream_request == chT)
	lds R24,_extended_bitstream_request
	cpi R24,84
	brne L131
	.dbline 1165
; 		  	 UART0_transmit(compression_gain);
	lds R16,_compression_gain
	xcall _UART0_transmit
	xjmp L96
L131:
	.dbline 1166
; 		  else if (extended_bitstream_request == chU)
	lds R24,_extended_bitstream_request
	cpi R24,85
	brne L133
	.dbline 1167
; 		  	 UART0_transmit(original_bitstream);
	lds R16,_original_bitstream
	xcall _UART0_transmit
	xjmp L96
L133:
	.dbline 1168
; 		  else if (extended_bitstream_request == chV)
	lds R24,_extended_bitstream_request
	cpi R24,86
	brne L135
	.dbline 1169
; 		  	 UART0_transmit(copyright);
	lds R16,_copyright
	xcall _UART0_transmit
	xjmp L96
L135:
	.dbline 1170
; 		  else if (extended_bitstream_request == chW)
	lds R24,_extended_bitstream_request
	cpi R24,87
	brne L137
	.dbline 1171
; 		  	 UART0_transmit(DC_highpass_filter);
	lds R16,_DC_highpass_filter
	xcall _UART0_transmit
	xjmp L96
L137:
	.dbline 1172
; 		  else if (extended_bitstream_request == chX)
	lds R24,_extended_bitstream_request
	cpi R24,88
	brne L139
	.dbline 1173
; 		  	 UART0_transmit(bandwidth_lowpass_filter);
	lds R16,_bandwidth_lowpass_filter
	xcall _UART0_transmit
	xjmp L96
L139:
	.dbline 1174
; 		  else if (extended_bitstream_request == chY)
	lds R24,_extended_bitstream_request
	cpi R24,89
	brne L141
	.dbline 1175
; 		  	 UART0_transmit(LFE_lowpass_filter);
	lds R16,_LFE_lowpass_filter
	xcall _UART0_transmit
	xjmp L96
L141:
	.dbline 1176
; 		  else if (extended_bitstream_request == chZ)
	lds R24,_extended_bitstream_request
	cpi R24,90
	brne L143
	.dbline 1177
; 		  	 UART0_transmit(surround_3db_attn);
	lds R16,_surround_3db_attn
	xcall _UART0_transmit
	xjmp L96
L143:
	.dbline 1178
; 		  else if (extended_bitstream_request == chF)
	lds R24,_extended_bitstream_request
	cpi R24,70
	brne L145
	.dbline 1179
; 		  	 UART0_transmit(surround_90_phase_shift);
	lds R16,_surround_90_phase_shift
	xcall _UART0_transmit
	xjmp L96
L145:
	.dbline 1182
; 	   	 
; 		  else
; 		  	 UART0_transmit(NOT_AVAILABLE);
	ldi R16,255
	xcall _UART0_transmit
	.dbline 1183
; 		  }
	xjmp L96
L95:
	.dbline 1184
; 	   else if (uart_tx_data0 == 17){
	lds R24,_uart_tx_data0
	cpi R24,17
	brne L147
	.dbline 1184
	.dbline 1185
; 	   	  UART0_transmit(DOLLAR);
	ldi R16,36
	xcall _UART0_transmit
	.dbline 1186
; 		  }
	xjmp L148
L147:
	.dbline 1189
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
	.dbline 1191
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
	.dbline 1195
; 		  //}
; 	   }
; }
; /****************************************************************/
; unsigned char UART0_receive(void)
; {
	.dbline 1200
;  unsigned char i;
;  unsigned char dummy;
;  
; 	/* wait for data to be recieved */
; 	if ((UCSR0A & 0x80) != 0){	//RXC0 is bit 7
	sbis 0xb,7
	rjmp L150
	.dbline 1200
	.dbline 1202
; 		/* get and return received data from buffer */
; 		if ((UCSR0A & 0x1C) == 0){ //Checking for Parity, Framing and Buffer Errors
	in R24,0xb
	andi R24,28
	brne L152
	.dbline 1202
	.dbline 1203
; 		   i = UDR0;
	in R20,0xc
	.dbline 1204
; 		   uart_received0++;
	lds R24,_uart_received0
	subi R24,255    ; addi 1
	sts _uart_received0,R24
	.dbline 1205
; 		   }
	xjmp L153
L152:
	.dbline 1206
; 		else{
	.dbline 1207
; 			dummy = UDR0;
	in R22,0xc
	.dbline 1208
; 			UART0_RX_RESET();			//restart UART0 receiver
	xcall _UART0_RX_RESET
	.dbline 1209
; 			}
L153:
	.dbline 1210
; 	}
L150:
	.dbline 1211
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
	.dbline 1215
; }
; /****************************************************************/
; void UART0_RX_RESET(void)
; {
	.dbline 1216
;  UCSR0B &= ~0x10;			//disable RXEN
	cbi 0xa,4
	.dbline 1217
;  wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 1218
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
	.dbline 1222
	.dbline 1223
	sbis 0xb,5
	rjmp L156
	.dbline 1223
	.dbline 1224
	out 0xc,R16
	.dbline 1225
	lds R24,_uart_tx_data0
	subi R24,255    ; addi 1
	sts _uart_tx_data0,R24
	.dbline 1226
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
	.dbline 1230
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
	.dbline 1231
;  if (uart_received0 != 0){
	lds R2,_uart_received0
	tst R2
	breq L159
	.dbline 1231
	.dbline 1232
;  	uart_received0--;
	mov R24,R2
	subi R24,1
	sts _uart_received0,R24
	.dbline 1233
; 	uart_new_data_sorted0++;
	lds R24,_uart_new_data_sorted0
	subi R24,255    ; addi 1
	sts _uart_new_data_sorted0,R24
	.dbline 1234
;  	if (uart_rx_index0 == UART_RECEIVE_BUFFER){
	lds R24,_uart_rx_index0
	cpi R24,255
	brne L161
	.dbline 1234
	.dbline 1235
;  	   uart_rx_index0 = 0;
	clr R2
	sts _uart_rx_index0,R2
	.dbline 1236
; 	   uart_rx_buffer0[uart_rx_index0] = data;
	ldi R24,<_uart_rx_buffer0
	ldi R25,>_uart_rx_buffer0
	mov R30,R2
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 1237
; 	   }
	xjmp L162
L161:
	.dbline 1238
;  	else{
	.dbline 1239
;  	   uart_rx_index0++;
	lds R24,_uart_rx_index0
	subi R24,255    ; addi 1
	sts _uart_rx_index0,R24
	.dbline 1240
; 	   uart_rx_buffer0[uart_rx_index0] = data;
	ldi R24,<_uart_rx_buffer0
	ldi R25,>_uart_rx_buffer0
	lds R30,_uart_rx_index0
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 1241
; 	   }
L162:
	.dbline 1242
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
	.dbline 1246
; 	}
; }
; /*************************************************************/
; void UART0_translate(unsigned char *data_buffer)
; {
	.dbline 1247
;   unsigned char index2=0;
	clr R22
	.dbline 1248
;   unsigned char i = 0;
	clr R20
	.dbline 1250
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
	.dbline 1250
	.dbline 1251
;  	uart_new_data_sorted0--;
	lds R24,_uart_new_data_sorted0
	subi R24,1
	sts _uart_new_data_sorted0,R24
	.dbline 1252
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
	.dbline 1252
	.dbline 1254
; 		//POUND_index = data_buffer + translate_index0;	   // hold index for sorting purposes
; 		uart_received_POUND0 = YES;
	ldi R24,1
	sts _uart_received_POUND0,R24
	.dbline 1255
; 		rx_index_temp0 = 0;
	clr R2
	sts _rx_index_temp0,R2
	.dbline 1257
; 		//rx_buffer[7] = 0;  	   // erase content in rx_buffer in case of small data packet
; 		if (translate_index0 == UART_RECEIVE_BUFFER)
	lds R24,_translate_index0
	cpi R24,255
	brne L168
	.dbline 1258
; 		   translate_index0 = 0;
	sts _translate_index0,R2
	xjmp L165
L168:
	.dbline 1260
; 		else
; 		   translate_index0++;
	lds R24,_translate_index0
	subi R24,255    ; addi 1
	sts _translate_index0,R24
	.dbline 1261
; 	   }
	xjmp L165
L166:
	.dbline 1263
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
	.dbline 1263
	.dbline 1264
; 	   if (*(data_buffer + translate_index0) == DOLLAR){
	lds R30,_translate_index0
	clr R31
	add R30,R10
	adc R31,R11
	ldd R24,z+0
	cpi R24,36
	brne L172
	.dbline 1264
	.dbline 1266
; 		 	//DOLLAR_index = data_buffer + translate_index0;	   // hold index for sorting purposes
; 			uart_received_DOLLAR0 = YES;
	ldi R24,1
	sts _uart_received_DOLLAR0,R24
	.dbline 1267
; 			uart_sort_data0 = YES;		 					   // dollar has been received sort data
	sts _uart_sort_data0,R24
	.dbline 1268
; 			if (translate_index0 == UART_RECEIVE_BUFFER)
	lds R24,_translate_index0
	cpi R24,255
	brne L174
	.dbline 1269
; 			   translate_index0 = 0;
	clr R2
	sts _translate_index0,R2
	xjmp L165
L174:
	.dbline 1271
; 			else
; 			   translate_index0++;
	lds R24,_translate_index0
	subi R24,255    ; addi 1
	sts _translate_index0,R24
	.dbline 1272
; 			}
	xjmp L165
L172:
	.dbline 1273
; 		else{
	.dbline 1274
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
	.dbline 1275
; 			rx_index_temp0++;
	lds R24,_rx_index_temp0
	subi R24,255    ; addi 1
	sts _rx_index_temp0,R24
	.dbline 1276
; 			if (translate_index0 == UART_RECEIVE_BUFFER)
	lds R24,_translate_index0
	cpi R24,255
	brne L176
	.dbline 1277
; 			   translate_index0 = 0;
	clr R2
	sts _translate_index0,R2
	xjmp L165
L176:
	.dbline 1279
; 			else
; 			   translate_index0++;
	lds R24,_translate_index0
	subi R24,255    ; addi 1
	sts _translate_index0,R24
	.dbline 1280
; 			}
	.dbline 1281
;     	}
	xjmp L165
L170:
	.dbline 1283
; 	
; 	else{
	.dbline 1284
; 		 if (translate_index0 == UART_RECEIVE_BUFFER)
	lds R24,_translate_index0
	cpi R24,255
	brne L178
	.dbline 1285
; 	   	 	translate_index0 = 0;
	clr R2
	sts _translate_index0,R2
	xjmp L165
L178:
	.dbline 1287
; 		else
; 	   		translate_index0++;
	lds R24,_translate_index0
	subi R24,255    ; addi 1
	sts _translate_index0,R24
	.dbline 1288
; 		}
	.dbline 1290
; 	
; 	}
	xjmp L165
L164:
	.dbline 1293
;     
;   
;   else{
	.dbline 1296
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
	.dbline 1296
	.dbline 1299
; 
; 	 /************************************************************/
; 	   if (setup_temp_mode != MODE4){
	lds R24,_setup_temp_mode
	cpi R24,4
	brne X9
	xjmp L182
X9:
	.dbline 1299
	.dbline 1302
; 	   	// check if general response A, B, C, E, F, G or A, B, C
; 		// check if A command reception
;   		if ((rx_buffer[0] == chA) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,65
	brne L184
	tst R22
	brne L184
	.dbline 1302
	.dbline 1303
; 		  	 index2++;
	inc R22
	.dbline 1304
; 			 }
L184:
	.dbline 1306
;         // check if B command reception
;   	    if ((rx_buffer[1] == chB) && (index2 == 1)){
	lds R24,_rx_buffer+1
	cpi R24,66
	brne L186
	cpi R22,1
	brne L186
	.dbline 1306
	.dbline 1307
; 		  	 index2++;
	inc R22
	.dbline 1308
; 			 }
L186:
	.dbline 1311
;         
; 		// check if C command reception
;   	    if ((rx_buffer[2] == chC) && (index2 == 2)){
	lds R24,_rx_buffer+2
	cpi R24,67
	brne L189
	cpi R22,2
	brne L189
	.dbline 1311
	.dbline 1312
; 		  	 index2++;
	inc R22
	.dbline 1313
; 			 }
L189:
	.dbline 1315
;         
; 		if ((rx_buffer[2] == chC) && (index2 == 3)){
	lds R24,_rx_buffer+2
	cpi R24,67
	brne L192
	cpi R22,3
	brne L192
	.dbline 1315
	.dbline 1316
; 			 index2++;
	inc R22
	.dbline 1317
; 			 ProgramNumber = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _ProgramNumber,R2
	.dbline 1318
; 			 }		
L192:
	.dbline 1330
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
	.dbline 1330
	.dbline 1331
; 		  	 index2++;
	inc R22
	.dbline 1332
; 			 }
L196:
	.dbline 1334
;     
; 	    if ((rx_buffer[4] == chE) && (index2 == 5)){
	lds R24,_rx_buffer+4
	cpi R24,69
	brne L199
	cpi R22,5
	brne L199
	.dbline 1334
	.dbline 1335
; 		  	 index2++;
	inc R22
	.dbline 1336
; 			 input_type = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _input_type,R2
	.dbline 1337
; 			 if (input_type != pinput_type){
	lds R2,_pinput_type
	lds R3,_input_type
	cp R3,R2
	breq L203
	.dbline 1337
	.dbline 1338
; 			 	SAVE_DATA(SOURCE_ADDRESS, input_type);
	mov R18,R3
	ldi R16,223
	xcall _SAVE_DATA
	.dbline 1339
; 				WDR();
	wdr
	.dbline 1340
; 				pinput_type = input_type;
	lds R2,_input_type
	sts _pinput_type,R2
	.dbline 1341
; 				dolby_reset = YES;
	ldi R24,1
	sts _dolby_reset,R24
	.dbline 1342
; 				}
L203:
	.dbline 1343
; 			 }
L199:
	.dbline 1344
;   	    if ((rx_buffer[4] == chE) && (index2 == 6)){
	lds R24,_rx_buffer+4
	cpi R24,69
	brne L205
	cpi R22,6
	brne L205
	.dbline 1344
	.dbline 1345
; 			 index2++;
	inc R22
	.dbline 1346
; 			 if (input != rx_buffer[6])
	lds R2,_rx_buffer+6
	lds R3,_input
	cp R3,R2
	breq L208
	.dbline 1347
; 			 	dolby_reset = YES;
	ldi R24,1
	sts _dolby_reset,R24
L208:
	.dbline 1348
; 			 input = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _input,R2
	.dbline 1349
; 			 }
L205:
	.dbline 1352
;         
; 		// check if F command reception
;   	    if ((rx_buffer[7] == chF) && (index2 == 7)){
	lds R24,_rx_buffer+7
	cpi R24,70
	brne L212
	cpi R22,7
	brne L212
	.dbline 1352
	.dbline 1353
; 		  	 index2++;
	inc R22
	.dbline 1354
; 			 }
L212:
	.dbline 1355
;   	    if ((rx_buffer[7] == chF) && (index2 == 8)){
	lds R24,_rx_buffer+7
	cpi R24,70
	brne L215
	cpi R22,8
	brne L215
	.dbline 1355
	.dbline 1357
; 			 //index2++;
; 			 index2 = 11;
	ldi R22,11
	.dbline 1358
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
	.dbline 1359
; 			 }
L215:
	.dbline 1362
; 		
; 		// check if G command reception
; 		if ((rx_buffer[11] == chG) && (index2 == 11)){
	lds R24,_rx_buffer+11
	cpi R24,71
	brne L221
	cpi R22,11
	brne L221
	.dbline 1362
	.dbline 1363
; 			 index2++;
	inc R22
	.dbline 1364
; 			 }
L221:
	.dbline 1365
; 		if ((rx_buffer[11] == chG) && (index2 == 12)){
	lds R24,_rx_buffer+11
	cpi R24,71
	brne L224
	cpi R22,12
	brne L224
	.dbline 1365
	.dbline 1366
; 		  	 index2++;
	inc R22
	.dbline 1367
; 			 audio_monitor = rx_buffer[12];
	lds R2,_rx_buffer+12
	sts _audio_monitor,R2
	.dbline 1369
; 			 
; 			 preset_index = NO_PRESET;
	ldi R24,255
	sts _preset_index,R24
	.dbline 1370
; 			 if (mode == MODE2){
	lds R24,_mode
	cpi R24,2
	brne L228
	.dbline 1370
	.dbline 1371
; 			 	if (preset_index != current_preset)
	lds R2,_current_preset
	lds R3,_preset_index
	cp R3,R2
	breq L230
	.dbline 1372
; 				   save_data = YES;
	ldi R24,1
	sts _save_data,R24
	xjmp L231
L230:
	.dbline 1374
; 				else
; 				   save_data = NO;
	clr R2
	sts _save_data,R2
L231:
	.dbline 1376
; 			 
; 			 	save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1377
; 			 	current_preset = preset_index;
	lds R2,_preset_index
	sts _current_preset,R2
	.dbline 1378
; 			 	}
L228:
	.dbline 1379
; 			 }
L224:
	.dbline 1381
; 		
; 		if ((rx_buffer[11] == chG) && (index2 == 13)){
	lds R24,_rx_buffer+11
	cpi R24,71
	brne L232
	cpi R22,13
	brne L232
	.dbline 1381
	.dbline 1382
; 			 index2++;
	inc R22
	.dbline 1383
; 			 preset_selector = rx_buffer[13];
	lds R2,_rx_buffer+13
	sts _preset_selector,R2
	.dbline 1384
; 			 } 	
L232:
	.dbline 1386
; 		// check if P command reception
; 		if ((rx_buffer[14] == chP) && (index2 == 14)){
	lds R24,_rx_buffer+14
	cpi R24,80
	brne L236
	cpi R22,14
	brne L236
	.dbline 1386
	.dbline 1387
; 			 index2++;
	inc R22
	.dbline 1388
; 			 }
L236:
	.dbline 1389
; 		if ((rx_buffer[14] == chP) && (index2 == 15)){
	lds R24,_rx_buffer+14
	cpi R24,80
	brne L239
	cpi R22,15
	brne L239
	.dbline 1389
	.dbline 1390
; 		  	 index2++;
	inc R22
	.dbline 1391
; 			 PLEenable = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _PLEenable,R2
	.dbline 1392
; 			 }
L239:
	.dbline 1395
; 		
; 		// check if V command reception
; 		if ((rx_buffer[16] == chV) && (index2 == 16)){
	lds R24,_rx_buffer+16
	cpi R24,86
	brne L243
	cpi R22,16
	brne L243
	.dbline 1395
	.dbline 1396
; 			 index2++;
	inc R22
	.dbline 1397
; 			 }
L243:
	.dbline 1398
; 		if ((rx_buffer[16] == chV) && (index2 == 17)){
	lds R24,_rx_buffer+16
	cpi R24,86
	brne L246
	cpi R22,17
	brne L246
	.dbline 1398
	.dbline 1399
; 		  	 index2++;
	inc R22
	.dbline 1400
; 			 voiceover = rx_buffer[17];
	lds R2,_rx_buffer+17
	sts _voiceover,R2
	.dbline 1401
; 			 }
L246:
	.dbline 1404
; 		 
; 		// check if X command reception
; 		if ((rx_buffer[18] == chX) && (index2 == 18)){
	lds R24,_rx_buffer+18
	cpi R24,88
	brne L250
	cpi R22,18
	brne L250
	.dbline 1404
	.dbline 1405
; 			 index2++;
	inc R22
	.dbline 1406
; 			 }
L250:
	.dbline 1407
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
	.dbline 1407
	.dbline 1408
; 		  	 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 1409
; 			 index2 = 0;
	clr R22
	.dbline 1410
; 			 extended_bitstream_request = rx_buffer[19];
	lds R2,_rx_buffer+19
	sts _extended_bitstream_request,R2
	xjmp L258
L257:
	.dbline 1412
	.dbline 1413
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1414
	inc R20
	.dbline 1415
L258:
	.dbline 1412
; 		
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L257
	.dbline 1417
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
	.dbline 1417
	.dbline 1418
; 			 	mode = setup_temp_mode;		  //change mode to mode from User
	lds R2,_setup_temp_mode
	sts _mode,R2
	.dbline 1419
; 				SAVE_MODE_IN_EEPROM();
	xcall _SAVE_MODE_IN_EEPROM
	.dbline 1420
; 			  	setup_mode = NO;
	clr R2
	sts _setup_mode,R2
	.dbline 1421
; 				}
	.dbline 1422
; 			 }
	.dbline 1423
; 		  }
	xjmp L183
L182:
	.dbline 1424
; 	 else{
	.dbline 1428
; 	  /************************************************************/
; 	 	// check if general response A, B, C, E, F, G or A, B, C
; 		// check if A command reception
;   		if ((rx_buffer[0] == chA) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,65
	brne L262
	tst R22
	brne L262
	.dbline 1428
	.dbline 1429
; 		  	 index2++;
	inc R22
	.dbline 1430
; 			 }
L262:
	.dbline 1432
;         // check if B command reception
;   	    if ((rx_buffer[1] == chB) && (index2 == 1)){
	lds R24,_rx_buffer+1
	cpi R24,66
	brne L264
	cpi R22,1
	brne L264
	.dbline 1432
	.dbline 1433
; 		  	 index2++;
	inc R22
	.dbline 1434
; 			 }
L264:
	.dbline 1437
;         
; 		// check if C command reception
;   	    if ((rx_buffer[2] == chC) && (index2 == 2)){
	lds R24,_rx_buffer+2
	cpi R24,67
	brne L267
	cpi R22,2
	brne L267
	.dbline 1437
	.dbline 1438
; 		  	 index2++;
	inc R22
	.dbline 1439
; 			 }
L267:
	.dbline 1441
;         
; 		if ((rx_buffer[2] == chC) && (index2 == 3)){
	lds R24,_rx_buffer+2
	cpi R24,67
	brne L270
	cpi R22,3
	brne L270
	.dbline 1441
	.dbline 1442
; 			 index2++;
	inc R22
	.dbline 1443
; 			 ProgramNumber = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _ProgramNumber,R2
	.dbline 1444
; 			 }		
L270:
	.dbline 1456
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
	.dbline 1456
	.dbline 1457
; 		  	 index2++;
	inc R22
	.dbline 1458
; 			 }
L274:
	.dbline 1460
;     
; 	    if ((rx_buffer[4] == chE) && (index2 == 5)){
	lds R24,_rx_buffer+4
	cpi R24,69
	brne L277
	cpi R22,5
	brne L277
	.dbline 1460
	.dbline 1461
; 		  	 index2++;
	inc R22
	.dbline 1462
; 			 input_type = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _input_type,R2
	.dbline 1463
; 			 if (input_type != pinput_type){
	lds R2,_pinput_type
	lds R3,_input_type
	cp R3,R2
	breq L281
	.dbline 1463
	.dbline 1464
; 			 	SAVE_DATA(SOURCE_ADDRESS, input_type);
	mov R18,R3
	ldi R16,223
	xcall _SAVE_DATA
	.dbline 1465
; 				WDR();
	wdr
	.dbline 1466
; 				pinput_type = input_type;
	lds R2,_input_type
	sts _pinput_type,R2
	.dbline 1467
; 				dolby_reset = YES;
	ldi R24,1
	sts _dolby_reset,R24
	.dbline 1468
; 				}
L281:
	.dbline 1469
; 			 }
L277:
	.dbline 1470
;   	    if ((rx_buffer[4] == chE) && (index2 == 6)){
	lds R24,_rx_buffer+4
	cpi R24,69
	brne L283
	cpi R22,6
	brne L283
	.dbline 1470
	.dbline 1471
; 			 index2++;
	inc R22
	.dbline 1472
; 			 if (input != rx_buffer[6])
	lds R2,_rx_buffer+6
	lds R3,_input
	cp R3,R2
	breq L286
	.dbline 1473
; 			 	dolby_reset = YES;
	ldi R24,1
	sts _dolby_reset,R24
L286:
	.dbline 1474
; 			 input = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _input,R2
	.dbline 1475
; 			 }
L283:
	.dbline 1478
;         
; 		// check if F command reception
;   	    if ((rx_buffer[7] == chF) && (index2 == 7)){
	lds R24,_rx_buffer+7
	cpi R24,70
	brne L290
	cpi R22,7
	brne L290
	.dbline 1478
	.dbline 1479
; 		  	 index2++;
	inc R22
	.dbline 1480
; 			 }
L290:
	.dbline 1481
;   	    if ((rx_buffer[7] == chF) && (index2 == 8)){
	lds R24,_rx_buffer+7
	cpi R24,70
	brne L293
	cpi R22,8
	brne L293
	.dbline 1481
	.dbline 1483
; 			 //index2++;
; 			 index2 = 11;
	ldi R22,11
	.dbline 1484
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
	.dbline 1485
; 			 }
L293:
	.dbline 1486
; 		if ((rx_buffer[7] == chF) && (index2 == 11)){
	lds R24,_rx_buffer+7
	cpi R24,70
	brne L299
	cpi R22,11
	brne L299
	.dbline 1486
	.dbline 1487
; 		     index2 = 14;
	ldi R22,14
	.dbline 1488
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
	.dbline 1489
; 			 }
L299:
	.dbline 1491
; 		// check if G command reception
; 		if ((rx_buffer[14] == chG) && (index2 == 14)){
	lds R24,_rx_buffer+14
	cpi R24,71
	brne L305
	cpi R22,14
	brne L305
	.dbline 1491
	.dbline 1492
; 			 index2++;
	inc R22
	.dbline 1493
; 			 }
L305:
	.dbline 1494
; 		if ((rx_buffer[14] == chG) && (index2 == 15)){
	lds R24,_rx_buffer+14
	cpi R24,71
	brne L308
	cpi R22,15
	brne L308
	.dbline 1494
	.dbline 1495
; 		  	 index2++;
	inc R22
	.dbline 1496
; 			 audio_monitor = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _audio_monitor,R2
	.dbline 1498
; 			 
; 			 preset_index = NO_PRESET;
	ldi R24,255
	sts _preset_index,R24
	.dbline 1499
; 			 if (mode == MODE2){
	lds R24,_mode
	cpi R24,2
	brne L312
	.dbline 1499
	.dbline 1500
; 			 	if (preset_index != current_preset)
	lds R2,_current_preset
	lds R3,_preset_index
	cp R3,R2
	breq L314
	.dbline 1501
; 				   save_data = YES;
	ldi R24,1
	sts _save_data,R24
	xjmp L315
L314:
	.dbline 1503
; 				else
; 				   save_data = NO;
	clr R2
	sts _save_data,R2
L315:
	.dbline 1505
; 			 
; 			 	save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1506
; 			 	current_preset = preset_index;
	lds R2,_preset_index
	sts _current_preset,R2
	.dbline 1507
; 			 	}
L312:
	.dbline 1508
; 			 }
L308:
	.dbline 1510
; 		
; 		if ((rx_buffer[14] == chG) && (index2 == 16)){
	lds R24,_rx_buffer+14
	cpi R24,71
	brne L316
	cpi R22,16
	brne L316
	.dbline 1510
	.dbline 1511
; 			 index2++;
	inc R22
	.dbline 1512
; 			 preset_selector = rx_buffer[16];
	lds R2,_rx_buffer+16
	sts _preset_selector,R2
	.dbline 1513
; 			 } 	
L316:
	.dbline 1515
; 		// check if P command reception
; 		if ((rx_buffer[17] == chP) && (index2 == 17)){
	lds R24,_rx_buffer+17
	cpi R24,80
	brne L320
	cpi R22,17
	brne L320
	.dbline 1515
	.dbline 1516
; 			 index2++;
	inc R22
	.dbline 1517
; 			 }
L320:
	.dbline 1518
; 		if ((rx_buffer[17] == chP) && (index2 == 18)){
	lds R24,_rx_buffer+17
	cpi R24,80
	brne L323
	cpi R22,18
	brne L323
	.dbline 1518
	.dbline 1519
; 		  	 index2++;
	inc R22
	.dbline 1520
; 			 PLEenable = rx_buffer[18];
	lds R2,_rx_buffer+18
	sts _PLEenable,R2
	.dbline 1521
; 			 }
L323:
	.dbline 1524
; 				 
; 		// check if X command reception
; 		if ((rx_buffer[19] == chX) && (index2 == 19)){
	lds R24,_rx_buffer+19
	cpi R24,88
	brne L327
	cpi R22,19
	brne L327
	.dbline 1524
	.dbline 1525
; 			 index2++;
	inc R22
	.dbline 1526
; 			 }
L327:
	.dbline 1527
; 		if ((rx_buffer[19] == chX) && (index2 == 20)){
	lds R24,_rx_buffer+19
	cpi R24,88
	brne L330
	cpi R22,20
	brne L330
	.dbline 1527
	.dbline 1528
; 		  	 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 1529
; 			 index2 = 0;
	clr R22
	.dbline 1530
; 			 extended_bitstream_request = rx_buffer[20];
	lds R2,_rx_buffer+20
	sts _extended_bitstream_request,R2
	xjmp L335
L334:
	.dbline 1532
	.dbline 1533
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1534
	inc R20
	.dbline 1535
L335:
	.dbline 1532
; 		
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L334
	.dbline 1537
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 
; 			 if (setup_mode == YES){
	lds R24,_setup_mode
	cpi R24,1
	brne L337
	.dbline 1537
	.dbline 1538
; 			 	mode = setup_temp_mode;		  //change mode to mode from User
	lds R2,_setup_temp_mode
	sts _mode,R2
	.dbline 1539
; 				SAVE_MODE_IN_EEPROM();
	xcall _SAVE_MODE_IN_EEPROM
	.dbline 1540
; 			  	setup_mode = NO;
	clr R2
	sts _setup_mode,R2
	.dbline 1541
; 				}
L337:
	.dbline 1542
; 			 }
L330:
	.dbline 1543
; 		}
L183:
	.dbline 1545
; 	/***********************************************************/
; 	  if (setup_temp_mode != MODE4){
	lds R24,_setup_temp_mode
	cpi R24,4
	brne X13
	xjmp L339
X13:
	.dbline 1545
	.dbline 1547
; 	  // check if F command reception
;   	    if ((rx_buffer[0] == chF) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,70
	brne L341
	tst R22
	brne L341
	.dbline 1547
	.dbline 1548
; 		  	index2++;
	inc R22
	.dbline 1549
; 			 }
L341:
	.dbline 1550
;         if ((rx_buffer[0] == chF) && (index2 == 1)){
	lds R24,_rx_buffer
	cpi R24,70
	brne L343
	cpi R22,1
	brne L343
	.dbline 1550
	.dbline 1552
; 		  	 //index2++;
; 			 index2 = 4;
	ldi R22,4
	.dbline 1553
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
	.dbline 1554
; 			 }
L343:
	.dbline 1557
;   	    
; 		// check if E command reception
;   	    if ((rx_buffer[4] == chE) && (index2 == 4)){
	lds R24,_rx_buffer+4
	cpi R24,69
	brne L348
	cpi R22,4
	brne L348
	.dbline 1557
	.dbline 1558
; 		  	 index2++;
	inc R22
	.dbline 1559
; 			 }
L348:
	.dbline 1561
;     
; 	    if ((rx_buffer[4] == chE) && (index2 == 5)){
	lds R24,_rx_buffer+4
	cpi R24,69
	brne L351
	cpi R22,5
	brne L351
	.dbline 1561
	.dbline 1562
; 		  	 index2++;
	inc R22
	.dbline 1563
; 			 input_type = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _input_type,R2
	.dbline 1564
; 			 if (input_type != pinput_type){
	lds R2,_pinput_type
	lds R3,_input_type
	cp R3,R2
	breq L355
	.dbline 1564
	.dbline 1565
; 			 	SAVE_DATA(SOURCE_ADDRESS, input_type);
	mov R18,R3
	ldi R16,223
	xcall _SAVE_DATA
	.dbline 1566
; 				WDR();
	wdr
	.dbline 1567
; 				pinput_type = input_type;
	lds R2,_input_type
	sts _pinput_type,R2
	.dbline 1568
; 				dolby_reset = YES;
	ldi R24,1
	sts _dolby_reset,R24
	.dbline 1569
; 				}
L355:
	.dbline 1570
; 			 }
L351:
	.dbline 1571
;   	    if ((rx_buffer[4] == chE) && (index2 == 6)){
	lds R24,_rx_buffer+4
	cpi R24,69
	brne L357
	cpi R22,6
	brne L357
	.dbline 1571
	.dbline 1572
; 			 index2++;
	inc R22
	.dbline 1573
; 			 if (input != rx_buffer[6])
	lds R2,_rx_buffer+6
	lds R3,_input
	cp R3,R2
	breq L360
	.dbline 1574
; 			 	dolby_reset = YES;
	ldi R24,1
	sts _dolby_reset,R24
L360:
	.dbline 1575
; 			 input = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _input,R2
	.dbline 1576
; 			 }
L357:
	.dbline 1578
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
	.dbline 1578
	.dbline 1579
; 			 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 1580
; 			 index2 = 0;
	clr R22
	.dbline 1582
; 			 
; 			 SPI_disable();	   // if volume change disable metadata reads
	xcall _SPI_disable
	xjmp L367
L366:
	.dbline 1584
	.dbline 1585
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1586
	inc R20
	.dbline 1587
L367:
	.dbline 1584
; 			 
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L366
	.dbline 1588
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 }
	.dbline 1589
; 		}
	xjmp L340
L339:
	.dbline 1590
; 	  else{
	.dbline 1592
; 	  	// check if F command reception
;   	    if ((rx_buffer[0] == chF) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,70
	brne L369
	tst R22
	brne L369
	.dbline 1592
	.dbline 1593
; 		  	index2++;
	inc R22
	.dbline 1594
; 			 }
L369:
	.dbline 1595
;         if ((rx_buffer[0] == chF) && (index2 == 1)){
	lds R24,_rx_buffer
	cpi R24,70
	brne L371
	cpi R22,1
	brne L371
	.dbline 1595
	.dbline 1597
; 		  	 //index2++;
; 			 index2 = 4;
	ldi R22,4
	.dbline 1598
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
	.dbline 1599
; 			 }
L371:
	.dbline 1600
;   	    if ((rx_buffer[0] == chF) && (index2 = 4)){
	lds R24,_rx_buffer
	cpi R24,70
	brne L376
	ldi R22,4
	ldi R24,4
	tst R24
	breq L376
	.dbline 1600
	.dbline 1601
; 		     index2 = 7;
	ldi R22,7
	.dbline 1602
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
	.dbline 1603
; 			 }
L376:
	.dbline 1605
; 		// check if E command reception
;   	    if ((rx_buffer[7] == chE) && (index2 == 7)){
	lds R24,_rx_buffer+7
	cpi R24,69
	brne L381
	cpi R22,7
	brne L381
	.dbline 1605
	.dbline 1606
; 		  	 index2++;
	inc R22
	.dbline 1607
; 			 }
L381:
	.dbline 1609
;     
; 	    if ((rx_buffer[7] == chE) && (index2 == 8)){
	lds R24,_rx_buffer+7
	cpi R24,69
	brne L384
	cpi R22,8
	brne L384
	.dbline 1609
	.dbline 1610
; 		  	 index2++;
	inc R22
	.dbline 1611
; 			 input_type = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _input_type,R2
	.dbline 1612
; 			 if (input_type != pinput_type){
	lds R2,_pinput_type
	lds R3,_input_type
	cp R3,R2
	breq L388
	.dbline 1612
	.dbline 1613
; 			 	SAVE_DATA(SOURCE_ADDRESS, input_type);
	mov R18,R3
	ldi R16,223
	xcall _SAVE_DATA
	.dbline 1614
; 				WDR();
	wdr
	.dbline 1615
; 				pinput_type = input_type;
	lds R2,_input_type
	sts _pinput_type,R2
	.dbline 1616
; 				dolby_reset = YES;
	ldi R24,1
	sts _dolby_reset,R24
	.dbline 1617
; 				}
L388:
	.dbline 1618
; 			 }
L384:
	.dbline 1619
;   	    if ((rx_buffer[9] == chE) && (index2 == 9)){
	lds R24,_rx_buffer+9
	cpi R24,69
	brne L390
	cpi R22,9
	brne L390
	.dbline 1619
	.dbline 1620
; 			 index2++;
	inc R22
	.dbline 1621
; 			 if (input != rx_buffer[9])
	lds R3,_input
	cp R3,R24
	breq L393
	.dbline 1622
; 			 	dolby_reset = YES;
	ldi R24,1
	sts _dolby_reset,R24
L393:
	.dbline 1623
; 			 input = rx_buffer[9];
	lds R2,_rx_buffer+9
	sts _input,R2
	.dbline 1624
; 			 }
L390:
	.dbline 1626
;         
; 		if ((rx_buffer[0] == chF) && (index2 == 10)){
	lds R24,_rx_buffer
	cpi R24,70
	brne L397
	cpi R22,10
	brne L397
	.dbline 1626
	.dbline 1627
; 			 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 1628
; 			 index2 = 0;
	clr R22
	.dbline 1630
; 			 
; 			 SPI_disable();	   // if volume change disable metadata reads
	xcall _SPI_disable
	xjmp L400
L399:
	.dbline 1632
	.dbline 1633
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1634
	inc R20
	.dbline 1635
L400:
	.dbline 1632
; 			 
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L399
	.dbline 1636
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 }
L397:
	.dbline 1637
; 		}
L340:
	.dbline 1641
; 			
; 	/***********************************************************/
; 	    // check if P command reception
;   	    if ((rx_buffer[0] == chP) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,80
	brne L402
	tst R22
	brne L402
	.dbline 1641
	.dbline 1642
; 		  	index2++;
	inc R22
	.dbline 1643
; 			 }
L402:
	.dbline 1644
;         if ((rx_buffer[0] == chP) && (index2 == 1)){
	lds R24,_rx_buffer
	cpi R24,80
	brne L404
	cpi R22,1
	brne L404
	.dbline 1644
	.dbline 1645
; 		  	 index2++;
	inc R22
	.dbline 1646
; 			 PLEenable = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _PLEenable,R2
	.dbline 1647
; 			 }
L404:
	.dbline 1648
;   	    if ((rx_buffer[0] == chP) && (index2 == 2)){
	lds R24,_rx_buffer
	cpi R24,80
	brne L407
	cpi R22,2
	brne L407
	.dbline 1648
	.dbline 1649
; 			 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 1650
; 			 index2 = 0;
	clr R22
	xjmp L410
L409:
	.dbline 1652
	.dbline 1653
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1654
	inc R20
	.dbline 1655
L410:
	.dbline 1652
; 			 
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L409
	.dbline 1656
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 }
L407:
	.dbline 1660
; 	
; 	/***********************************************************/
; 	    // check if K command reception
;   	    if ((rx_buffer[0] == chK) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,75
	brne L412
	tst R22
	brne L412
	.dbline 1660
	.dbline 1661
; 		  	 index2++;
	inc R22
	.dbline 1662
; 			 }
L412:
	.dbline 1663
;         if ((rx_buffer[0] == chK) && (index2 == 1)){
	lds R24,_rx_buffer
	cpi R24,75
	brne L414
	cpi R22,1
	brne L414
	.dbline 1663
	.dbline 1664
; 		  	 index2++;
	inc R22
	.dbline 1665
; 			 DialNormEnabled = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _DialNormEnabled,R2
	.dbline 1666
; 			 }
L414:
	.dbline 1667
; 	    if ((rx_buffer[0] == chK) && (index2 == 2)){
	lds R24,_rx_buffer
	cpi R24,75
	brne L417
	cpi R22,2
	brne L417
	.dbline 1667
	.dbline 1668
; 		  	 index2++;
	inc R22
	.dbline 1669
; 			 MixLevelEnabled = rx_buffer[2];
	lds R2,_rx_buffer+2
	sts _MixLevelEnabled,R2
	.dbline 1670
; 			 }
L417:
	.dbline 1671
; 	    if ((rx_buffer[0] == chK) && (index2 == 3)){
	lds R24,_rx_buffer
	cpi R24,75
	brne L420
	cpi R22,3
	brne L420
	.dbline 1671
	.dbline 1672
; 		  	 index2++;
	inc R22
	.dbline 1673
; 			 DataRateEnabled = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _DataRateEnabled,R2
	.dbline 1674
; 			 }
L420:
	.dbline 1675
; 		if ((rx_buffer[0] == chK) && (index2 == 4)){
	lds R24,_rx_buffer
	cpi R24,75
	brne L423
	cpi R22,4
	brne L423
	.dbline 1675
	.dbline 1676
; 		  	 index2++;
	inc R22
	.dbline 1677
; 			 FrameRateEnabled = rx_buffer[4];
	lds R2,_rx_buffer+4
	sts _FrameRateEnabled,R2
	.dbline 1678
; 			 }
L423:
	.dbline 1679
;   	    if ((rx_buffer[0] == chK) && (index2 == 5)){
	lds R24,_rx_buffer
	cpi R24,75
	brne L426
	cpi R22,5
	brne L426
	.dbline 1679
	.dbline 1680
; 			 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 1681
; 			 index2 = 0;
	clr R22
	xjmp L429
L428:
	.dbline 1683
	.dbline 1684
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1685
	inc R20
	.dbline 1686
L429:
	.dbline 1683
; 			 
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L428
	.dbline 1687
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 }
L426:
	.dbline 1691
; 			 		 
; 	/************************************************************/
; 	 	// check if H command reception
;   		if ((rx_buffer[0] == chH) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,72
	brne L431
	tst R22
	brne L431
	.dbline 1691
	.dbline 1692
; 		  	 index2++;
	inc R22
	.dbline 1693
; 			 }
L431:
	.dbline 1694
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
	.dbline 1694
	.dbline 1695
; 			 if (rx_buffer[1] == PRESETA){
	lds R2,_rx_buffer+1
	tst R2
	brne L435
	.dbline 1695
	.dbline 1696
; 			 	preset_index = rx_buffer[1];
	sts _preset_index,R2
	.dbline 1697
; 				if (preset_index != current_preset)
	lds R2,_current_preset
	lds R3,_preset_index
	cp R3,R2
	breq L439
	.dbline 1698
; 				   save_data = YES;
	ldi R24,1
	sts _save_data,R24
	xjmp L440
L439:
	.dbline 1700
; 				else
; 				   save_data = NO;
	clr R2
	sts _save_data,R2
L440:
	.dbline 1701
; 				save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1702
; 				current_preset = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _current_preset,R2
	.dbline 1703
; 				mix_channelsA_Rdata = rx_buffer[2];
	lds R2,_rx_buffer+2
	sts _mix_channelsA_Rdata,R2
	.dbline 1704
; 				mix_gainA_R[0] = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _mix_gainA_R,R2
	.dbline 1705
; 				mix_gainA_R[1] = rx_buffer[4];
	lds R2,_rx_buffer+4
	sts _mix_gainA_R+1,R2
	.dbline 1706
; 				mix_gainA_R[2] = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _mix_gainA_R+2,R2
	.dbline 1707
; 				mix_gainA_R[3] = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _mix_gainA_R+3,R2
	.dbline 1708
; 				mix_gainA_R[4] = rx_buffer[7];
	lds R2,_rx_buffer+7
	sts _mix_gainA_R+4,R2
	.dbline 1709
; 				mix_gainA_R[5] = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _mix_gainA_R+5,R2
	.dbline 1710
; 				mix_gainA_R[6] = rx_buffer[9];
	lds R2,_rx_buffer+9
	sts _mix_gainA_R+6,R2
	.dbline 1711
; 				mix_gainA_R[7] = rx_buffer[10];
	lds R2,_rx_buffer+10
	sts _mix_gainA_R+7,R2
	.dbline 1712
; 				}
	xjmp L436
L435:
	.dbline 1713
; 			 else if (rx_buffer[1] == PRESETB){
	lds R24,_rx_buffer+1
	cpi R24,1
	brne L458
	.dbline 1713
	.dbline 1714
; 			 	preset_index = rx_buffer[1];
	mov R2,R24
	sts _preset_index,R2
	.dbline 1715
; 				if (preset_index != current_preset)
	lds R2,_current_preset
	cp R24,R2
	breq L462
	.dbline 1716
; 				   save_data = YES;
	ldi R24,1
	sts _save_data,R24
	xjmp L463
L462:
	.dbline 1718
; 				else
; 				   save_data = NO;
	clr R2
	sts _save_data,R2
L463:
	.dbline 1719
; 				save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1720
; 				current_preset = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _current_preset,R2
	.dbline 1721
; 				mix_channelsB_Rdata = rx_buffer[2];
	lds R2,_rx_buffer+2
	sts _mix_channelsB_Rdata,R2
	.dbline 1722
; 				mix_gainB_R[0] = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _mix_gainB_R,R2
	.dbline 1723
; 				mix_gainB_R[1] = rx_buffer[4];
	lds R2,_rx_buffer+4
	sts _mix_gainB_R+1,R2
	.dbline 1724
; 				mix_gainB_R[2] = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _mix_gainB_R+2,R2
	.dbline 1725
; 				mix_gainB_R[3] = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _mix_gainB_R+3,R2
	.dbline 1726
; 				mix_gainB_R[4] = rx_buffer[7];
	lds R2,_rx_buffer+7
	sts _mix_gainB_R+4,R2
	.dbline 1727
; 				mix_gainB_R[5] = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _mix_gainB_R+5,R2
	.dbline 1728
; 				mix_gainB_R[6] = rx_buffer[9];
	lds R2,_rx_buffer+9
	sts _mix_gainB_R+6,R2
	.dbline 1729
; 				mix_gainB_R[7] = rx_buffer[10];
	lds R2,_rx_buffer+10
	sts _mix_gainB_R+7,R2
	.dbline 1730
; 				}
	xjmp L459
L458:
	.dbline 1731
; 			 else if (rx_buffer[1] == PRESETC){
	lds R24,_rx_buffer+1
	cpi R24,2
	brne L481
	.dbline 1731
	.dbline 1732
; 			 	preset_index = rx_buffer[1];
	mov R2,R24
	sts _preset_index,R2
	.dbline 1733
; 				if (preset_index != current_preset)
	lds R2,_current_preset
	cp R24,R2
	breq L485
	.dbline 1734
; 				   save_data = YES;
	ldi R24,1
	sts _save_data,R24
	xjmp L486
L485:
	.dbline 1736
; 				else
; 				   save_data = NO;
	clr R2
	sts _save_data,R2
L486:
	.dbline 1737
; 				save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1738
; 				current_preset = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _current_preset,R2
	.dbline 1739
; 				mix_channelsC_Rdata = rx_buffer[2];
	lds R2,_rx_buffer+2
	sts _mix_channelsC_Rdata,R2
	.dbline 1740
; 				mix_gainC_R[0] = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _mix_gainC_R,R2
	.dbline 1741
; 				mix_gainC_R[1] = rx_buffer[4];
	lds R2,_rx_buffer+4
	sts _mix_gainC_R+1,R2
	.dbline 1742
; 				mix_gainC_R[2] = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _mix_gainC_R+2,R2
	.dbline 1743
; 				mix_gainC_R[3] = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _mix_gainC_R+3,R2
	.dbline 1744
; 				mix_gainC_R[4] = rx_buffer[7];
	lds R2,_rx_buffer+7
	sts _mix_gainC_R+4,R2
	.dbline 1745
; 				mix_gainC_R[5] = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _mix_gainC_R+5,R2
	.dbline 1746
; 				mix_gainC_R[6] = rx_buffer[9];
	lds R2,_rx_buffer+9
	sts _mix_gainC_R+6,R2
	.dbline 1747
; 				mix_gainC_R[7] = rx_buffer[10];
	lds R2,_rx_buffer+10
	sts _mix_gainC_R+7,R2
	.dbline 1748
; 				}
	xjmp L482
L481:
	.dbline 1749
; 			 else if (rx_buffer[1] == PRESETD){
	lds R24,_rx_buffer+1
	cpi R24,3
	brne L504
	.dbline 1749
	.dbline 1750
; 			 	preset_index = rx_buffer[1];
	mov R2,R24
	sts _preset_index,R2
	.dbline 1751
; 				if (preset_index != current_preset)
	lds R2,_current_preset
	cp R24,R2
	breq L508
	.dbline 1752
; 				   save_data = YES;
	ldi R24,1
	sts _save_data,R24
	xjmp L509
L508:
	.dbline 1754
; 				else
; 				   save_data = NO;
	clr R2
	sts _save_data,R2
L509:
	.dbline 1755
; 				save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1756
; 				current_preset = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _current_preset,R2
	.dbline 1757
; 				mix_channelsD_Rdata = rx_buffer[2];
	lds R2,_rx_buffer+2
	sts _mix_channelsD_Rdata,R2
	.dbline 1758
; 				mix_gainD_R[0] = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _mix_gainD_R,R2
	.dbline 1759
; 				mix_gainD_R[1] = rx_buffer[4];
	lds R2,_rx_buffer+4
	sts _mix_gainD_R+1,R2
	.dbline 1760
; 				mix_gainD_R[2] = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _mix_gainD_R+2,R2
	.dbline 1761
; 				mix_gainD_R[3] = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _mix_gainD_R+3,R2
	.dbline 1762
; 				mix_gainD_R[4] = rx_buffer[7];
	lds R2,_rx_buffer+7
	sts _mix_gainD_R+4,R2
	.dbline 1763
; 				mix_gainD_R[5] = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _mix_gainD_R+5,R2
	.dbline 1764
; 				mix_gainD_R[6] = rx_buffer[9];
	lds R2,_rx_buffer+9
	sts _mix_gainD_R+6,R2
	.dbline 1765
; 				mix_gainD_R[7] = rx_buffer[10];
	lds R2,_rx_buffer+10
	sts _mix_gainD_R+7,R2
	.dbline 1766
; 				}
L504:
L482:
L459:
L436:
	.dbline 1768
; 			 
; 			 SPI_disable();	   // if volume change disable metadata reads
	xcall _SPI_disable
	.dbline 1770
; 			 
; 			 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 1771
; 			 index2 = 0;
	clr R22
	xjmp L528
L527:
	.dbline 1772
	.dbline 1773
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1774
	inc R20
	.dbline 1775
L528:
	.dbline 1772
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L527
	.dbline 1776
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 }
L433:
	.dbline 1781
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
	.dbline 1781
	.dbline 1782
; 		  	 index2++;
	inc R22
	.dbline 1783
; 			 }
L530:
	.dbline 1784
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
	.dbline 1784
	.dbline 1785
; 			 if (rx_buffer[1] == PRESETA){
	lds R2,_rx_buffer+1
	tst R2
	brne L534
	.dbline 1785
	.dbline 1786
; 			 	preset_index = rx_buffer[1];
	sts _preset_index,R2
	.dbline 1787
; 				if (preset_index != current_preset)
	lds R2,_current_preset
	lds R3,_preset_index
	cp R3,R2
	breq L538
	.dbline 1788
; 				   save_data = YES;
	ldi R24,1
	sts _save_data,R24
	xjmp L539
L538:
	.dbline 1790
; 				else
; 				   save_data = NO;
	clr R2
	sts _save_data,R2
L539:
	.dbline 1791
; 				save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1792
; 				current_preset = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _current_preset,R2
	.dbline 1793
; 				mix_channelsA_Ldata = rx_buffer[2];
	lds R2,_rx_buffer+2
	sts _mix_channelsA_Ldata,R2
	.dbline 1794
; 				mix_gainA[0] = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _mix_gainA,R2
	.dbline 1795
; 				mix_gainA[1] = rx_buffer[4];
	lds R2,_rx_buffer+4
	sts _mix_gainA+1,R2
	.dbline 1796
; 				mix_gainA[2] = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _mix_gainA+2,R2
	.dbline 1797
; 				mix_gainA[3] = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _mix_gainA+3,R2
	.dbline 1798
; 				mix_gainA[4] = rx_buffer[7];
	lds R2,_rx_buffer+7
	sts _mix_gainA+4,R2
	.dbline 1799
; 				mix_gainA[5] = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _mix_gainA+5,R2
	.dbline 1800
; 				mix_gainA[6] = rx_buffer[9];
	lds R2,_rx_buffer+9
	sts _mix_gainA+6,R2
	.dbline 1801
; 				mix_gainA[7] = rx_buffer[10];
	lds R2,_rx_buffer+10
	sts _mix_gainA+7,R2
	.dbline 1802
; 				}
	xjmp L535
L534:
	.dbline 1803
; 			 else if (rx_buffer[1] == PRESETB){
	lds R24,_rx_buffer+1
	cpi R24,1
	brne L557
	.dbline 1803
	.dbline 1804
; 			 	preset_index = rx_buffer[1];
	mov R2,R24
	sts _preset_index,R2
	.dbline 1805
; 				if (preset_index != current_preset)
	lds R2,_current_preset
	cp R24,R2
	breq L561
	.dbline 1806
; 				   save_data = YES;
	ldi R24,1
	sts _save_data,R24
	xjmp L562
L561:
	.dbline 1808
; 				else
; 				   save_data = NO;
	clr R2
	sts _save_data,R2
L562:
	.dbline 1809
; 				save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1810
; 				current_preset = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _current_preset,R2
	.dbline 1811
; 				mix_channelsB_Ldata = rx_buffer[2];
	lds R2,_rx_buffer+2
	sts _mix_channelsB_Ldata,R2
	.dbline 1812
; 				mix_gainB[0] = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _mix_gainB,R2
	.dbline 1813
; 				mix_gainB[1] = rx_buffer[4];
	lds R2,_rx_buffer+4
	sts _mix_gainB+1,R2
	.dbline 1814
; 				mix_gainB[2] = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _mix_gainB+2,R2
	.dbline 1815
; 				mix_gainB[3] = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _mix_gainB+3,R2
	.dbline 1816
; 				mix_gainB[4] = rx_buffer[7];
	lds R2,_rx_buffer+7
	sts _mix_gainB+4,R2
	.dbline 1817
; 				mix_gainB[5] = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _mix_gainB+5,R2
	.dbline 1818
; 				mix_gainB[6] = rx_buffer[9];
	lds R2,_rx_buffer+9
	sts _mix_gainB+6,R2
	.dbline 1819
; 				mix_gainB[7] = rx_buffer[10];
	lds R2,_rx_buffer+10
	sts _mix_gainB+7,R2
	.dbline 1820
; 				}
	xjmp L558
L557:
	.dbline 1821
; 			 else if (rx_buffer[1] == PRESETC){
	lds R24,_rx_buffer+1
	cpi R24,2
	brne L580
	.dbline 1821
	.dbline 1822
; 			 	preset_index = rx_buffer[1];
	mov R2,R24
	sts _preset_index,R2
	.dbline 1823
; 				if (preset_index != current_preset)
	lds R2,_current_preset
	cp R24,R2
	breq L584
	.dbline 1824
; 				   save_data = YES;
	ldi R24,1
	sts _save_data,R24
	xjmp L585
L584:
	.dbline 1826
; 				else
; 				   save_data = NO;
	clr R2
	sts _save_data,R2
L585:
	.dbline 1827
; 				save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1828
; 				current_preset = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _current_preset,R2
	.dbline 1829
; 				mix_channelsC_Ldata = rx_buffer[2];
	lds R2,_rx_buffer+2
	sts _mix_channelsC_Ldata,R2
	.dbline 1830
; 				mix_gainC[0] = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _mix_gainC,R2
	.dbline 1831
; 				mix_gainC[1] = rx_buffer[4];
	lds R2,_rx_buffer+4
	sts _mix_gainC+1,R2
	.dbline 1832
; 				mix_gainC[2] = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _mix_gainC+2,R2
	.dbline 1833
; 				mix_gainC[3] = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _mix_gainC+3,R2
	.dbline 1834
; 				mix_gainC[4] = rx_buffer[7];
	lds R2,_rx_buffer+7
	sts _mix_gainC+4,R2
	.dbline 1835
; 				mix_gainC[5] = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _mix_gainC+5,R2
	.dbline 1836
; 				mix_gainC[6] = rx_buffer[9];
	lds R2,_rx_buffer+9
	sts _mix_gainC+6,R2
	.dbline 1837
; 				mix_gainC[7] = rx_buffer[10];
	lds R2,_rx_buffer+10
	sts _mix_gainC+7,R2
	.dbline 1838
; 				}
	xjmp L581
L580:
	.dbline 1839
; 			 else if (rx_buffer[1] == PRESETD){
	lds R24,_rx_buffer+1
	cpi R24,3
	brne L603
	.dbline 1839
	.dbline 1840
; 			 	preset_index = rx_buffer[1];
	mov R2,R24
	sts _preset_index,R2
	.dbline 1841
; 				if (preset_index != current_preset)
	lds R2,_current_preset
	cp R24,R2
	breq L607
	.dbline 1842
; 				   save_data = YES;
	ldi R24,1
	sts _save_data,R24
	xjmp L608
L607:
	.dbline 1844
; 				else
; 				   save_data = NO;
	clr R2
	sts _save_data,R2
L608:
	.dbline 1845
; 				save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1846
; 				current_preset = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _current_preset,R2
	.dbline 1847
; 				mix_channelsD_Ldata = rx_buffer[2];
	lds R2,_rx_buffer+2
	sts _mix_channelsD_Ldata,R2
	.dbline 1848
; 				mix_gainD[0] = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _mix_gainD,R2
	.dbline 1849
; 				mix_gainD[1] = rx_buffer[4];
	lds R2,_rx_buffer+4
	sts _mix_gainD+1,R2
	.dbline 1850
; 				mix_gainD[2] = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _mix_gainD+2,R2
	.dbline 1851
; 				mix_gainD[3] = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _mix_gainD+3,R2
	.dbline 1852
; 				mix_gainD[4] = rx_buffer[7];
	lds R2,_rx_buffer+7
	sts _mix_gainD+4,R2
	.dbline 1853
; 				mix_gainD[5] = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _mix_gainD+5,R2
	.dbline 1854
; 				mix_gainD[6] = rx_buffer[9];
	lds R2,_rx_buffer+9
	sts _mix_gainD+6,R2
	.dbline 1855
; 				mix_gainD[7] = rx_buffer[10];
	lds R2,_rx_buffer+10
	sts _mix_gainD+7,R2
	.dbline 1856
; 				}
L603:
L581:
L558:
L535:
	.dbline 1858
; 			 
; 			 SPI_disable();	   // if volume change disable metadata reads
	xcall _SPI_disable
	.dbline 1860
; 			 
; 			 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 1861
; 			 index2 = 0;
	clr R22
	xjmp L627
L626:
	.dbline 1862
	.dbline 1863
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1864
	inc R20
	.dbline 1865
L627:
	.dbline 1862
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L626
	.dbline 1866
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 }
L532:
	.dbline 1870
; 		
; 	/**********************************************************/
; 	    // check for L M O S command reception
;         if ((rx_buffer[0] == chL) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,76
	brne L629
	tst R22
	brne L629
	.dbline 1870
	.dbline 1871
; 		  	 index2++;
	inc R22
	.dbline 1872
; 			 setup_mode = YES;
	ldi R24,1
	sts _setup_mode,R24
	.dbline 1873
; 			 }
L629:
	.dbline 1874
;         if ((rx_buffer[0] == chL) && (index2 == 1)){
	lds R24,_rx_buffer
	cpi R24,76
	brne L631
	cpi R22,1
	brne L631
	.dbline 1874
	.dbline 1875
; 			 index2 = 4;
	ldi R22,4
	.dbline 1876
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
	.dbline 1877
; 			 }	
L631:
	.dbline 1878
; 		if ((rx_buffer[4] == chM) && (index2 == 4)){
	lds R24,_rx_buffer+4
	cpi R24,77
	brne L636
	cpi R22,4
	brne L636
	.dbline 1878
	.dbline 1879
; 		  	 index2++;
	inc R22
	.dbline 1880
; 			 }
L636:
	.dbline 1881
;         if ((rx_buffer[4] == chM) && (index2 == 5)){
	lds R24,_rx_buffer+4
	cpi R24,77
	brne L639
	cpi R22,5
	brne L639
	.dbline 1881
	.dbline 1882
; 			 index2++;
	inc R22
	.dbline 1883
; 			 setup_temp_mode = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _setup_temp_mode,R2
	.dbline 1887
; 			 //if (setup_temp_mode == MODE4)
; 			 //	mode = setup_temp_mode;	  //make an immediate transition
; 				
; 			 }	
L639:
	.dbline 1888
;         if ((rx_buffer[6] == chO) && (index2 == 6)){
	lds R24,_rx_buffer+6
	cpi R24,79
	brne L643
	cpi R22,6
	brne L643
	.dbline 1888
	.dbline 1889
; 		  	 index2++;
	inc R22
	.dbline 1890
; 			 }
L643:
	.dbline 1891
;         if ((rx_buffer[6] == chO) && (index2 == 7)){
	lds R24,_rx_buffer+6
	cpi R24,79
	brne L646
	cpi R22,7
	brne L646
	.dbline 1891
	.dbline 1892
; 			 index2++;
	inc R22
	.dbline 1893
; 			 output = rx_buffer[7];
	lds R2,_rx_buffer+7
	sts _output,R2
	.dbline 1894
; 			 }	
L646:
	.dbline 1895
;         if ((rx_buffer[8] == chI) && (index2 == 8)){
	lds R24,_rx_buffer+8
	cpi R24,73
	brne L650
	cpi R22,8
	brne L650
	.dbline 1895
	.dbline 1896
; 		  	 index2++;
	inc R22
	.dbline 1897
; 			 }
L650:
	.dbline 1898
;         if ((rx_buffer[8] == chI) && (index2 == 9)){
	lds R24,_rx_buffer+8
	cpi R24,73
	brne L653
	cpi R22,9
	brne L653
	.dbline 1898
	.dbline 1899
; 			 index2++;
	inc R22
	.dbline 1900
; 			 reference = rx_buffer[9] - 0x30;
	lds R24,_rx_buffer+9
	subi R24,48
	sts _reference,R24
	.dbline 1901
; 			 }	
L653:
	.dbline 1902
; 		if ((rx_buffer[10] == chS) && (index2 == 10)){
	lds R24,_rx_buffer+10
	cpi R24,83
	brne L657
	cpi R22,10
	brne L657
	.dbline 1902
	.dbline 1903
; 		  	 index2++;
	inc R22
	.dbline 1904
; 			 }
L657:
	.dbline 1905
;         if ((rx_buffer[10] == chS) && (index2 == 11)){
	lds R24,_rx_buffer+10
	cpi R24,83
	brne L660
	cpi R22,11
	brne L660
	.dbline 1905
	.dbline 1906
; 			 index2++;
	inc R22
	.dbline 1907
; 			 speaker = rx_buffer[11];
	lds R2,_rx_buffer+11
	sts _speaker,R2
	.dbline 1908
; 			 }	
L660:
	.dbline 1909
;         if ((rx_buffer[12] == chN) && (index2 == 12)){
	lds R24,_rx_buffer+12
	cpi R24,78
	brne L664
	cpi R22,12
	brne L664
	.dbline 1909
	.dbline 1910
; 		  	 index2++;
	inc R22
	.dbline 1911
; 			 }
L664:
	.dbline 1912
;         if ((rx_buffer[12] == chN) && (index2 == 13)){
	lds R24,_rx_buffer+12
	cpi R24,78
	brne L667
	cpi R22,13
	brne L667
	.dbline 1912
	.dbline 1913
; 			 index2++;
	inc R22
	.dbline 1914
; 			 monitor_output = rx_buffer[13];
	lds R2,_rx_buffer+13
	sts _monitor_output,R2
	.dbline 1915
; 			 }
L667:
	.dbline 1917
; 
; 		if ((rx_buffer[0] == chM) && (index2 == 14)){
	lds R24,_rx_buffer
	cpi R24,77
	brne L671
	cpi R22,14
	brne L671
	.dbline 1917
	.dbline 1918
; 		  	 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 1919
; 			 index2 = 0;
	clr R22
	xjmp L674
L673:
	.dbline 1920
	.dbline 1921
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1922
	inc R20
	.dbline 1923
L674:
	.dbline 1920
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L673
	.dbline 1924
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 }
L671:
	.dbline 1928
; 	
; 	/**********************************************************/
; 	    // check for I command reception
;         if ((rx_buffer[0] == chI) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,73
	brne L676
	tst R22
	brne L676
	.dbline 1928
	.dbline 1929
; 		  	 index2++;
	inc R22
	.dbline 1930
; 			 }
L676:
	.dbline 1931
;         if ((rx_buffer[0] == chI) && (index2 == 1)){
	lds R24,_rx_buffer
	cpi R24,73
	brne L678
	cpi R22,1
	brne L678
	.dbline 1931
	.dbline 1932
; 			 index2++;
	inc R22
	.dbline 1933
; 			 reference = rx_buffer[1] - 0x30;
	lds R24,_rx_buffer+1
	subi R24,48
	sts _reference,R24
	.dbline 1934
; 			 }	
L678:
	.dbline 1935
;         if ((rx_buffer[0] == chI) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,73
	brne L681
	tst R22
	brne L681
	.dbline 1935
	.dbline 1936
; 		  	 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 1937
; 			 index2 = 0;
	clr R22
	xjmp L684
L683:
	.dbline 1938
	.dbline 1939
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1940
	inc R20
	.dbline 1941
L684:
	.dbline 1938
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L683
	.dbline 1942
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 }
	xjmp L181
L681:
	.dbline 1943
; 	    else{
	.dbline 1944
; 		 uart_received_POUND0 = NO;
	clr R2
	sts _uart_received_POUND0,R2
	.dbline 1945
; 		 uart_received_DOLLAR0 = NO;
	sts _uart_received_DOLLAR0,R2
	.dbline 1946
; 		 uart_sort_data0 = NO;
	sts _uart_sort_data0,R2
	.dbline 1947
; 		 }
	.dbline 1948
; 	   }
	xjmp L181
L180:
	.dbline 1949
; 	 else if (uart_received_POUND0 != YES){
	lds R24,_uart_received_POUND0
	cpi R24,1
	breq L686
	.dbline 1949
	.dbline 1950
; 	   uart_received_POUND0 = NO;
	clr R2
	sts _uart_received_POUND0,R2
	.dbline 1951
; 	   uart_received_DOLLAR0 = NO;
	sts _uart_received_DOLLAR0,R2
	.dbline 1952
; 	   uart_sort_data0 = NO;
	sts _uart_sort_data0,R2
	.dbline 1953
; 	   }
L686:
L181:
	.dbline 1954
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
	.dbline 1958
;   }
; }
; /*****************************************************************/
; unsigned char DOLBY_error(unsigned char data)
; {
	.dbline 1961
;  unsigned char i;
;  
;  if ((data & 0x80) == 0)
	sbrc R16,7
	rjmp L689
	.dbline 1962
;  	i = 0; 	 	   // Module Error
	clr R20
	xjmp L690
L689:
	.dbline 1964
;  else
;  	i = 1;		   // Normal Operation
	ldi R20,1
L690:
	.dbline 1966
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
	.dbline 1970
	.dbline 1971
	lds R2,_dolby_reset
	tst R2
	breq L692
	.dbline 1971
	.dbline 1972
	clr R2
	sts _dolby_reset,R2
	.dbline 1973
	cbi 0x3,2
	.dbline 1974
	ldi R16,5
	ldi R17,0
	xcall _wait_us
	.dbline 1975
	sbi 0x3,2
	.dbline 1976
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
	.dbline 1980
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
	.dbline 1981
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
	.dbline 1986
; }
; 
; /*****************************************************************/
; void RESET_SHARC(void)
; {
	.dbline 1987
;  PORTE &= ~0x40;	  // reset the SHARC
	cbi 0x3,6
	.dbline 1988
;  wait_ms(10);
	ldi R16,10
	ldi R17,0
	xcall _wait_ms
	.dbline 1989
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
	.dbline 1994
; }
; /*****************************************************************/
; // call this routine to initialise the audio receiver
; void init_CS8416(void)
; {
	.dbline 1995
;  PORTG |= 0x04;		  // take CS8416 out of reset
	lds R24,101
	ori R24,4
	sts 101,R24
	.dbline 1997
;  
;  CS8416_write_ALL(0x00,0x00); // send to address 0
	clr R18
	clr R16
	xcall _CS8416_write_ALL
	.dbline 1998
;  CS8416_write_ALL(0x01,0x14); // send to address 1
	ldi R18,20
	ldi R16,1
	xcall _CS8416_write_ALL
	.dbline 1999
;  CS8416_write_ALL(0x04,0x80); // send to address 4
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write_ALL
	.dbline 2000
;  CS8416_write_ALL(0x05,0x85); // send to address 5
	ldi R18,133
	ldi R16,5
	xcall _CS8416_write_ALL
	.dbline 2001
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
	.dbline 2006
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write_ALL(unsigned char address, unsigned char data)
; {
	.dbline 2009
;  unsigned char header;
;  
;  PORTA &= ~0xF0;	 	  // CS low 
	in R24,0x1b
	andi R24,15
	out 0x1b,R24
	.dbline 2010
;  PORTD &= ~0x80;	 	  // CS low 
	cbi 0x12,7
	.dbline 2012
;  
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R24,32
	mov R10,R24
	.dbline 2013
;  CS8416_write_data(header);	
	mov R16,R24
	xcall _CS8416_write_data
	.dbline 2014
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 2015
;  CS8416_write_data(data);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2017
; 
;  PORTA |= 0xF0;		 	// CS high
	in R24,0x1b
	ori R24,240
	out 0x1b,R24
	.dbline 2018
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
	.dbline 2023
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write1(unsigned char address, unsigned char data)
; {
	.dbline 2026
;  unsigned char header;
;  
;  PORTA &= ~0x10;	 	  // CS low 
	cbi 0x1b,4
	.dbline 2027
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R24,32
	mov R10,R24
	.dbline 2028
;  CS8416_write_data(header);	
	mov R16,R24
	xcall _CS8416_write_data
	.dbline 2029
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 2030
;  CS8416_write_data(data);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2031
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
	.dbline 2036
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write2(unsigned char address, unsigned char data)
; {
	.dbline 2039
;  unsigned char header;
;  
;  PORTA &= ~0x20;	 	  // CS low 
	cbi 0x1b,5
	.dbline 2040
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R24,32
	mov R10,R24
	.dbline 2041
;  CS8416_write_data(header);	
	mov R16,R24
	xcall _CS8416_write_data
	.dbline 2042
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 2043
;  CS8416_write_data(data);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2044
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
	.dbline 2049
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write3(unsigned char address, unsigned char data)
; {
	.dbline 2052
;  unsigned char header;
;  
;  PORTA &= ~0x40;	 	  // CS low 
	cbi 0x1b,6
	.dbline 2053
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R24,32
	mov R10,R24
	.dbline 2054
;  CS8416_write_data(header);	
	mov R16,R24
	xcall _CS8416_write_data
	.dbline 2055
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 2056
;  CS8416_write_data(data);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2057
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
	.dbline 2062
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write4(unsigned char address, unsigned char data)
; {
	.dbline 2065
;  unsigned char header;
;  
;  PORTA &= ~0x80;	 	  // CS low 
	cbi 0x1b,7
	.dbline 2066
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R24,32
	mov R10,R24
	.dbline 2067
;  CS8416_write_data(header);	
	mov R16,R24
	xcall _CS8416_write_data
	.dbline 2068
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 2069
;  CS8416_write_data(data);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2070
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
	.dbline 2075
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write5(unsigned char address, unsigned char data)
; {
	.dbline 2078
;  unsigned char header;
;  
;  PORTD &= ~0x80;	 	  // CS low 
	cbi 0x12,7
	.dbline 2079
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R24,32
	mov R10,R24
	.dbline 2080
;  CS8416_write_data(header);	
	mov R16,R24
	xcall _CS8416_write_data
	.dbline 2081
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 2082
;  CS8416_write_data(data);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2083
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
	.dbline 2088
; }
; /*****************************************************************/
; // call this routine to write data  
; void CS8416_write_data(unsigned char data_out)
; {
	.dbline 2091
;  unsigned char i;
;  
;  PORTD &= ~0x02;		  // have clock low
	cbi 0x12,1
	.dbline 2092
;  for (i=0;i<BIT_COUNTER;i++)
	clr R20
	xjmp L707
L704:
	.dbline 2093
;  {
	.dbline 2094
;   if ((data_out & 0x80) == 0) 
	sbrc R16,7
	rjmp L708
	.dbline 2095
;   	 PORTD &= ~0x01;	  	   // send 0 for data
	cbi 0x12,0
	xjmp L709
L708:
	.dbline 2097
;   else
;   	 PORTD |= 0x01;	   		   // send 1 for data
	sbi 0x12,0
L709:
	.dbline 2099
	lsl R16
	.dbline 2101
	sbi 0x12,1
	.dbline 2102
	cbi 0x12,1
	.dbline 2103
L705:
	.dbline 2092
	inc R20
L707:
	.dbline 2092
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
	.dbline 2108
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
	.dbline 2112
;  unsigned char header;
;  unsigned char data;
;  
;  PORTA &= ~0x10;	 	  // CS low 
	cbi 0x1b,4
	.dbline 2113
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 2114
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2115
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 2116
;  PORTA |= 0x10;		 	// CS high
	sbi 0x1b,4
	.dbline 2118
;  
;  PORTA &= ~0x10;	 	  // CS low 
	cbi 0x1b,4
	.dbline 2119
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 2120
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2121
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R20,R16
	.dbline 2122
;  PORTA |= 0x10;		 	// CS high
	sbi 0x1b,4
	.dbline 2124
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
	.dbline 2129
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read2(unsigned char address)
; {
	.dbline 2133
;  unsigned char header;
;  unsigned char data;
;  
;  PORTA &= ~0x20;	 	  // CS low 
	cbi 0x1b,5
	.dbline 2134
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 2135
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2136
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 2137
;  PORTA |= 0x20;		 	// CS high
	sbi 0x1b,5
	.dbline 2139
;  
;  PORTA &= ~0x20;	 	  // CS low 
	cbi 0x1b,5
	.dbline 2140
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 2141
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2142
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R20,R16
	.dbline 2143
;  PORTA |= 0x20;		 	// CS high
	sbi 0x1b,5
	.dbline 2145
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
	.dbline 2150
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read3(unsigned char address)
; {
	.dbline 2154
;  unsigned char header;
;  unsigned char data;
;  
;  PORTA &= ~0x40;	 	  // CS low 
	cbi 0x1b,6
	.dbline 2155
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 2156
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2157
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 2158
;  PORTA |= 0x40;		 	// CS high
	sbi 0x1b,6
	.dbline 2160
;  
;  PORTA &= ~0x40;	 	  // CS low 
	cbi 0x1b,6
	.dbline 2161
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 2162
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2163
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R20,R16
	.dbline 2164
;  PORTA |= 0x40;		 	// CS high
	sbi 0x1b,6
	.dbline 2166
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
	.dbline 2171
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read4(unsigned char address)
; {
	.dbline 2175
;  unsigned char header;
;  unsigned char data;
;  
;  PORTA &= ~0x80;	 	  // CS low 
	cbi 0x1b,7
	.dbline 2176
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 2177
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2178
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 2179
;  PORTA |= 0x80;		 	// CS high
	sbi 0x1b,7
	.dbline 2181
;  
;  PORTA &= ~0x80;	 	  // CS low 
	cbi 0x1b,7
	.dbline 2182
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 2183
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2184
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R20,R16
	.dbline 2185
;  PORTA |= 0x80;		 	// CS high
	sbi 0x1b,7
	.dbline 2187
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
	.dbline 2192
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read5(unsigned char address)
; {
	.dbline 2196
;  unsigned char header;
;  unsigned char data;
;  
;  PORTD &= ~0x80;	 	  // CS low 
	cbi 0x12,7
	.dbline 2197
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 2198
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2199
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 2200
;  PORTD |= 0x80;		 	// CS high
	sbi 0x12,7
	.dbline 2202
;  
;  PORTD &= ~0x80;	 	  // CS low 
	cbi 0x12,7
	.dbline 2203
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 2204
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2205
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R20,R16
	.dbline 2206
;  PORTD |= 0x80;		 	// CS high
	sbi 0x12,7
	.dbline 2208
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
	.dbline 2213
; }
; /*****************************************************************/
; // call this routine to write data  
; unsigned char CS8416_read_data(void)
; {
	.dbline 2216
;  unsigned char i,data_in;
; 
;  PORTD &= ~0x02;		  // have clock low
	cbi 0x12,1
	.dbline 2217
;  data_in = 0;			  // reset the data register
	clr R18
	.dbline 2219
;  
;  for (i=0;i<BIT_COUNTER;i++)
	clr R16
	xjmp L719
L716:
	.dbline 2220
;  {
	.dbline 2222
;  
;   data_in = data_in << 1;	 // left shift 1 place
	lsl R18
	.dbline 2224
; 
;   if ((PIND & 0x40) == 0) 
	sbic 0x10,6
	rjmp L720
	.dbline 2225
;   	 data_in &= ~0x01;	  // read 0 for data
	andi R18,254
	xjmp L721
L720:
	.dbline 2227
;   else
;   	 data_in |= 0x01;	  // read 1 for data
	ori R18,1
L721:
	.dbline 2229
	sbi 0x12,1
	.dbline 2230
	cbi 0x12,1
	.dbline 2231
L717:
	.dbline 2219
	inc R16
L719:
	.dbline 2219
	cpi R16,8
	brlo L716
	.dbline 2232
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
	.dbline 2236
; }
; /*****************************************************************/
; void RESET_CS8416(void)
; {
	.dbline 2237
;  if ((Astatus == 0) && lock_status != LOCKED){ 
	lds R2,_Astatus
	tst R2
	brne L723
	lds R24,_lock_status
	cpi R24,1
	breq L723
	.dbline 2237
	.dbline 2239
;     //system is not locked and was previously not locked
;     lock_status = NO_LOCK;	  	  // system is not locked
	clr R2
	sts _lock_status,R2
	.dbline 2240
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
	.dbline 2241
; 	   lock_counter++;			  // increment counter
	movw R24,R2
	adiw R24,1
	sts _lock_counter+1,R25
	sts _lock_counter,R24
	.dbline 2242
; 	}
	xjmp L724
L723:
	.dbline 2244
;  
;  else if ((Astatus == 0) && lock_status == LOCKED){ 
	lds R2,_Astatus
	tst R2
	brne L727
	lds R24,_lock_status
	cpi R24,1
	brne L727
	.dbline 2244
	.dbline 2246
;     //system is not locked and was previously locked
;     lock_status = NO_LOCK;	  	  // system is not locked
	clr R2
	sts _lock_status,R2
	.dbline 2247
; 	}
	xjmp L728
L727:
	.dbline 2249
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
	.dbline 2249
	.dbline 2251
;  	//system is locked and was previously not locked
;     CS8416_write1(0x04,0x00); // stop operation of CS8416 RUN=0 
	clr R18
	ldi R16,4
	xcall _CS8416_write1
	.dbline 2252
;  	CS8416_write2(0x04,0x00); // stop operation of CS8416 RUN=0 
	clr R18
	ldi R16,4
	xcall _CS8416_write2
	.dbline 2253
;  	CS8416_write3(0x04,0x00); // stop operation of CS8416 RUN=0 
	clr R18
	ldi R16,4
	xcall _CS8416_write3
	.dbline 2254
;  	CS8416_write4(0x04,0x00); // stop operation of CS8416 RUN=0 
	clr R18
	ldi R16,4
	xcall _CS8416_write4
	.dbline 2256
;  	
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 2258
; 	
; 	CS8416_write1(0x04,0x80); // normal operation of CS8416 RUN=1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write1
	.dbline 2259
;  	CS8416_write2(0x04,0x80); // normal operation of CS8416 RUN=1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write2
	.dbline 2260
;  	CS8416_write3(0x04,0x80); // normal operation of CS8416 RUN=1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write3
	.dbline 2261
;  	CS8416_write4(0x04,0x80); // normal operation of CS8416 RUN=1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write4
	.dbline 2263
;  	
; 	PORTE &= ~0x04;		 		 // reset the DOLBY card (RST)
	cbi 0x3,2
	.dbline 2264
;  	wait_us(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_us
	.dbline 2265
; 	lock_status = LOCKED;	  	 //system is locked
	ldi R24,1
	sts _lock_status,R24
	.dbline 2266
; 	lock_counter = 0;	  		 //restart counter
	clr R2
	clr R3
	sts _lock_counter+1,R3
	sts _lock_counter,R2
	.dbline 2267
; 	PORTE |= 0x04;		 		 // take the DOLBY card out of reset (RST)
	sbi 0x3,2
	.dbline 2270
; 
; 	//reset METADATA buffer
; 	frame_sync = NO;	 
	sts _frame_sync,R2
	.dbline 2271
; 	buffer_full = NO;	 
	sts _buffer_full,R2
	.dbline 2272
;  	}
	xjmp L730
L729:
	.dbline 2274
; 
;   else { 
	.dbline 2276
;   	//system is locked and was already locked
;   	PORTE |= 0x10;		  		// take CS8416 out of reset
	sbi 0x3,4
	.dbline 2277
; 	lock_status = LOCKED;	  	// system is locked
	ldi R24,1
	sts _lock_status,R24
	.dbline 2278
; 	lock_counter = 0;	  		//restart counter
	clr R2
	clr R3
	sts _lock_counter+1,R3
	sts _lock_counter,R2
	.dbline 2279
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
	.dbline 2283
; }
; /*****************************************************************/
; void RESET_CS8416_REF(void)
; {
	.dbline 2284
;  if (((Astatus & 0x10) != 0) && (ref_lock_status != LOCKED)){ 
	lds R2,_Astatus
	sbrs R2,4
	rjmp L732
	lds R24,_ref_lock_status
	cpi R24,1
	breq L732
	.dbline 2284
	.dbline 2286
;     //system is not locked and was previously not locked
;     ref_lock_status = NO_LOCK;	  	  // system is not locked
	clr R2
	sts _ref_lock_status,R2
	.dbline 2287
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
	.dbline 2288
; 	   ref_lock_counter++;			  // increment counter
	movw R24,R2
	adiw R24,1
	sts _ref_lock_counter+1,R25
	sts _ref_lock_counter,R24
	.dbline 2289
; 	}
	xjmp L733
L732:
	.dbline 2291
;  
;  else if (((Astatus & 0x10) != 0) && (ref_lock_status == LOCKED)){ 
	lds R2,_Astatus
	sbrs R2,4
	rjmp L736
	lds R24,_ref_lock_status
	cpi R24,1
	brne L736
	.dbline 2291
	.dbline 2293
;     //system is not locked and was previously locked
;     ref_lock_status = NO_LOCK;	  	  // system is not locked
	clr R2
	sts _ref_lock_status,R2
	.dbline 2294
;  	}
	xjmp L737
L736:
	.dbline 2296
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
	.dbline 2296
	.dbline 2302
;  	//system is locked and was previously not locked
;     //CS8416_write_ALL(0x04,0x00); // stop operation of CS8416 RUN=0 
;  	//wait_ms(500);
; 	//CS8416_write_ALL(0x04,0x80); // normal operation of CS8416 RUN=1
;  	
; 	PORTE &= ~0x04;		 		 // reset the DOLBY card (RST)
	cbi 0x3,2
	.dbline 2303
;  	wait_us(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_us
	.dbline 2304
; 	ref_lock_status = LOCKED;	 // system is locked
	ldi R24,1
	sts _ref_lock_status,R24
	.dbline 2305
; 	ref_lock_counter = 0;	  	 // restart counter
	clr R2
	clr R3
	sts _ref_lock_counter+1,R3
	sts _ref_lock_counter,R2
	.dbline 2306
; 	PORTE |= 0x04;		 		 // take the DOLBY card out of reset (RST)
	sbi 0x3,2
	.dbline 2309
; 
; 	//reset METADATA buffer
; 	frame_sync = NO;	 
	sts _frame_sync,R2
	.dbline 2310
; 	buffer_full = NO;	 
	sts _buffer_full,R2
	.dbline 2311
;  	}
	xjmp L739
L738:
	.dbline 2313
; 
;   else { 
	.dbline 2315
;   	//system is locked and was already locked
;   	PORTE |= 0x10;		  		// take CS8416 out of reset
	sbi 0x3,4
	.dbline 2316
; 	ref_lock_status = LOCKED;	  	// system is locked
	ldi R24,1
	sts _ref_lock_status,R24
	.dbline 2317
; 	ref_lock_counter = 0;	  		//restart counter
	clr R2
	clr R3
	sts _ref_lock_counter+1,R3
	sts _ref_lock_counter,R2
	.dbline 2318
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
	.dbline 2322
; }
; /*****************************************************************/
; unsigned char CS8416_READ_LOCK_ALL(void)
; {
	.dbline 2323
;  unsigned char status=0;
	clr R20
	.dbline 2324
;  unsigned char i=0;
	clr R22
	.dbline 2326
;  
;  i = CS8416_read1(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read1
	mov R22,R16
	.dbline 2327
;  if (i == 0)
	tst R16
	brne L741
	.dbline 2328
;  	status &= ~0x01;				// signal is locked
	andi R20,254
	xjmp L742
L741:
	.dbline 2330
;  else
;  	status |= 0x01;					// signal is not locked
	ori R20,1
L742:
	.dbline 2332
; 
;  i = CS8416_read2(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read2
	mov R22,R16
	.dbline 2333
;  if (i == 0)
	tst R16
	brne L743
	.dbline 2334
;  	status &= ~0x02;				// signal is locked
	andi R20,253
	xjmp L744
L743:
	.dbline 2336
;  else
;  	status |= 0x02;					// signal is not locked
	ori R20,2
L744:
	.dbline 2338
; 	
;  i = CS8416_read3(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read3
	mov R22,R16
	.dbline 2339
;  if (i == 0)
	tst R16
	brne L745
	.dbline 2340
;  	status &= ~0x04;				// signal is locked
	andi R20,251
	xjmp L746
L745:
	.dbline 2342
;  else
;  	status |= 0x04;					// signal is not locked
	ori R20,4
L746:
	.dbline 2344
; 	
;  i = CS8416_read4(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read4
	mov R22,R16
	.dbline 2345
;  if (i == 0)
	tst R16
	brne L747
	.dbline 2346
;  	status &= ~0x08;				// signal is locked
	andi R20,247
	xjmp L748
L747:
	.dbline 2348
;  else
;  	status |= 0x08;					// signal is not locked
	ori R20,8
L748:
	.dbline 2350
; 	
;  i = CS8416_read5(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read5
	mov R22,R16
	.dbline 2351
;  if (i == 0)
	tst R16
	brne L749
	.dbline 2352
;  	status &= ~0x10;				// signal is locked
	andi R20,239
	xjmp L750
L749:
	.dbline 2354
;  else
;  	status |= 0x10;					// signal is not locked
	ori R20,16
L750:
	.dbline 2356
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
	.dbline 2360
; }
; /*****************************************************************/
; unsigned char CS8416_READ_AUDIO_ALL(void)
; {
	.dbline 2361
;  unsigned char status=0;
	clr R20
	.dbline 2362
;  unsigned char i=0;
	clr R22
	.dbline 2364
;  
;  i = CS8416_read1(0x0B);	   		// read the pcm bit
	ldi R16,11
	xcall _CS8416_read1
	mov R22,R16
	.dbline 2365
;  if ((i & PCM_MASK) == 0)
	sbrc R16,6
	rjmp L752
	.dbline 2366
;  	status |= 0x01;					// signal is not PCM audio
	ori R20,1
	xjmp L753
L752:
	.dbline 2368
;  else
;  	status &= ~0x01;				// signal is PCM audio
	andi R20,254
L753:
	.dbline 2370
; 
;  i = CS8416_read2(0x0B);	   		// read the pcm bit
	ldi R16,11
	xcall _CS8416_read2
	mov R22,R16
	.dbline 2371
;  if ((i & PCM_MASK) == 0)
	sbrc R16,6
	rjmp L754
	.dbline 2372
;  	status |= 0x02;					// signal is not PCM audio
	ori R20,2
	xjmp L755
L754:
	.dbline 2374
;  else
;  	status &= ~0x02;				// signal is PCM audio
	andi R20,253
L755:
	.dbline 2376
; 	
;  i = CS8416_read3(0x0B);	   		// read the pcm bit
	ldi R16,11
	xcall _CS8416_read3
	mov R22,R16
	.dbline 2377
;  if ((i & PCM_MASK) == 0)
	sbrc R16,6
	rjmp L756
	.dbline 2378
;  	status |= 0x04;					// signal is not PCM audio
	ori R20,4
	xjmp L757
L756:
	.dbline 2380
;  else
;  	status &= ~0x04;				// signal is PCM audio
	andi R20,251
L757:
	.dbline 2382
; 	
;  i = CS8416_read4(0x0B);	   		// read the pcm bit
	ldi R16,11
	xcall _CS8416_read4
	mov R22,R16
	.dbline 2383
;  if ((i & PCM_MASK) == 0)
	sbrc R16,6
	rjmp L758
	.dbline 2384
;   	status |= 0x08;					// signal is not PCM audio
	ori R20,8
	xjmp L759
L758:
	.dbline 2386
;  else
;  	status &= ~0x08;				// signal is PCM audio
	andi R20,247
L759:
	.dbline 2394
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
	.dbline 2399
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
	.dbline 2425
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
	.dbline 2426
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
	.dbline 2430
; }
; /*********************************************************************/
; void ALTERA_IN_NORMAL_OPERATION(void)
; {
	.dbline 2431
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
	.dbline 2434
;  }
; void ALTERA_IN_RESET(void)
; {
	.dbline 2435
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
	.dbline 2438
; }
; void CD_DETECTED_ALTERA_IN_NORMAL_OPERATION(void)
; {
	.dbline 2439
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
	.dbline 2442
; }
; void CD_NOT_DETECTED_ALTERA_IN_RESET(void)
; {
	.dbline 2443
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
	.dbline 2446
; }
; void RESET_VECTOR_init(void)
; {
	.dbline 2447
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
	.dbline 2477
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
	.dbline 2478
;  ALTERA_IN_RESET();
	xcall _ALTERA_IN_RESET
	.dbline 2479
;  CD_NOT_DETECTED_ALTERA_IN_RESET();
	xcall _CD_NOT_DETECTED_ALTERA_IN_RESET
	.dbline 2481
;  //RESET_VECTOR_init();
;  wait_ms(100);
	ldi R16,100
	ldi R17,0
	xcall _wait_ms
	.dbline 2482
;  wait_ms(100);
	ldi R16,100
	ldi R17,0
	xcall _wait_ms
	.dbline 2483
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
	.dbline 2491
; }
; /*********************************************************************/
; // data = the current status of the REGISTER that contains the ALIGNMENT DATA
; // returns the 1 if data is correct, 0 if incorrect
; // e.g. ERROR=ALIGNMENT_CHECK();
; 
; unsigned char ALIGNMENT_CHECK(void)
; {
	.dbline 2492
;  unsigned char i = 1;
	ldi R16,1
	.dbline 2494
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
	.dbline 2495
;  	i = 1; 	 				 
	xjmp L770
L769:
	.dbline 2497
;  else
;  	i = 0;					 // an error has occurred
	clr R16
L770:
	.dbline 2499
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
	.dbline 2503
; }
; /*****************************************************************/
; void LOAD_ALTERA(void)
; {
	.dbline 2504
;  unsigned char index=0;
	clr R18
	.dbline 2505
;  unsigned char even=YES;
	ldi R16,1
	xjmp L776
L775:
	.dbline 2507
;  
;  while (index < ALTERA_BUFFER){
	.dbline 2508
;  	if (even == YES){
	cpi R16,1
	brne L778
	.dbline 2508
	.dbline 2509
; 	   ALTERA_BUFFER_out[index] = 0x81;
	ldi R24,<_ALTERA_BUFFER_out
	ldi R25,>_ALTERA_BUFFER_out
	mov R30,R18
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,129
	std z+0,R24
	.dbline 2510
; 	   even = NO;
	clr R16
	.dbline 2511
; 	   index++;
	inc R18
	.dbline 2512
; 	   }
	xjmp L779
L778:
	.dbline 2513
; 	else{
	.dbline 2514
; 	   ALTERA_BUFFER_out[index] = 0x7E;
	ldi R24,<_ALTERA_BUFFER_out
	ldi R25,>_ALTERA_BUFFER_out
	mov R30,R18
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,126
	std z+0,R24
	.dbline 2515
; 	   even = YES;
	ldi R16,1
	.dbline 2516
; 	   index++;
	inc R18
	.dbline 2517
; 	   }
L779:
	.dbline 2518
L776:
	.dbline 2507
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
	.dbline 2522
; 	 }
; }
; /*****************************************************************/
; void ALTERA_SORT(void)
; {
	.dbline 2524
;  // 32 BITS (REG 1)	  		RESERVED
;  ALTERA_BUFFER_out[0] = 0;
	clr R2
	sts _ALTERA_BUFFER_out,R2
	.dbline 2525
;  ALTERA_BUFFER_out[1] = 0;
	sts _ALTERA_BUFFER_out+1,R2
	.dbline 2526
;  ALTERA_BUFFER_out[2] = 0;
	sts _ALTERA_BUFFER_out+2,R2
	.dbline 2527
;  ALTERA_BUFFER_out[3] = mode_select;
	lds R2,_mode_select
	sts _ALTERA_BUFFER_out+3,R2
	.dbline 2530
;  
;  // 32 BITS (REG 2)	  	  	RESERVED
;  ALTERA_BUFFER_out[4] = 0;
	clr R2
	sts _ALTERA_BUFFER_out+4,R2
	.dbline 2531
;  ALTERA_BUFFER_out[5] = 0;
	sts _ALTERA_BUFFER_out+5,R2
	.dbline 2532
;  ALTERA_BUFFER_out[6] = 0;
	sts _ALTERA_BUFFER_out+6,R2
	.dbline 2533
;  ALTERA_BUFFER_out[7] = 0;
	sts _ALTERA_BUFFER_out+7,R2
	.dbline 2536
;  
;  // 32 BITS (REG 3)	  		RESERVED
;  ALTERA_BUFFER_out[8] = 0;
	sts _ALTERA_BUFFER_out+8,R2
	.dbline 2537
;  ALTERA_BUFFER_out[9] = 0;
	sts _ALTERA_BUFFER_out+9,R2
	.dbline 2538
;  ALTERA_BUFFER_out[10] = 0;
	sts _ALTERA_BUFFER_out+10,R2
	.dbline 2539
;  ALTERA_BUFFER_out[11] = 0;
	sts _ALTERA_BUFFER_out+11,R2
	.dbline 2542
;  
;  // 32 BITS (REG 4)	  	  	RESERVED
;  ALTERA_BUFFER_out[12] = 0;
	sts _ALTERA_BUFFER_out+12,R2
	.dbline 2543
;  ALTERA_BUFFER_out[13] = 0;
	sts _ALTERA_BUFFER_out+13,R2
	.dbline 2544
;  ALTERA_BUFFER_out[14] = 0;
	sts _ALTERA_BUFFER_out+14,R2
	.dbline 2545
;  ALTERA_BUFFER_out[15] = 0;
	sts _ALTERA_BUFFER_out+15,R2
	.dbline 2548
;  
;  // 32 BITS (REG 5)	  		RESERVED
;  ALTERA_BUFFER_out[16] = 0;
	sts _ALTERA_BUFFER_out+16,R2
	.dbline 2549
;  ALTERA_BUFFER_out[17] = 0;
	sts _ALTERA_BUFFER_out+17,R2
	.dbline 2550
;  ALTERA_BUFFER_out[18] = 0;
	sts _ALTERA_BUFFER_out+18,R2
	.dbline 2551
;  ALTERA_BUFFER_out[19] = 0;
	sts _ALTERA_BUFFER_out+19,R2
	.dbline 2554
;  
;  // 32 BITS (REG 6)	  	  	RESERVED
;  ALTERA_BUFFER_out[20] = 0;
	sts _ALTERA_BUFFER_out+20,R2
	.dbline 2555
;  ALTERA_BUFFER_out[21] = 0;
	sts _ALTERA_BUFFER_out+21,R2
	.dbline 2556
;  ALTERA_BUFFER_out[22] = 0;
	sts _ALTERA_BUFFER_out+22,R2
	.dbline 2557
;  ALTERA_BUFFER_out[23] = 0;
	sts _ALTERA_BUFFER_out+23,R2
	.dbline 2560
;  
;  // 32 BITS (REG 7)	  		RESERVED
;  ALTERA_BUFFER_out[24] = 0;
	sts _ALTERA_BUFFER_out+24,R2
	.dbline 2561
;  ALTERA_BUFFER_out[25] = 0;
	sts _ALTERA_BUFFER_out+25,R2
	.dbline 2562
;  ALTERA_BUFFER_out[26] = 0;
	sts _ALTERA_BUFFER_out+26,R2
	.dbline 2563
;  ALTERA_BUFFER_out[27] = 0;
	sts _ALTERA_BUFFER_out+27,R2
	.dbline 2566
;  
;  // 32 BITS (REG 8)	  	  	RESERVED
;  ALTERA_BUFFER_out[28] = 0;
	sts _ALTERA_BUFFER_out+28,R2
	.dbline 2567
;  ALTERA_BUFFER_out[29] = 0;
	sts _ALTERA_BUFFER_out+29,R2
	.dbline 2568
;  ALTERA_BUFFER_out[30] = 0;
	sts _ALTERA_BUFFER_out+30,R2
	.dbline 2569
;  ALTERA_BUFFER_out[31] = 0;
	sts _ALTERA_BUFFER_out+31,R2
	.dbline 2572
;  
;  // 32 BITS (REG 9)	  		RESERVED
;  ALTERA_BUFFER_out[32] = 0;
	sts _ALTERA_BUFFER_out+32,R2
	.dbline 2573
;  ALTERA_BUFFER_out[33] = 0;
	sts _ALTERA_BUFFER_out+33,R2
	.dbline 2574
;  ALTERA_BUFFER_out[34] = 0;
	sts _ALTERA_BUFFER_out+34,R2
	.dbline 2575
;  ALTERA_BUFFER_out[35] = 0;
	sts _ALTERA_BUFFER_out+35,R2
	.dbline 2578
;  
;  // 32 BITS (REG 10)	  	RESERVED
;  ALTERA_BUFFER_out[36] = 0;
	sts _ALTERA_BUFFER_out+36,R2
	.dbline 2579
;  ALTERA_BUFFER_out[37] = 0;
	sts _ALTERA_BUFFER_out+37,R2
	.dbline 2580
;  ALTERA_BUFFER_out[38] = 0;
	sts _ALTERA_BUFFER_out+38,R2
	.dbline 2581
;  ALTERA_BUFFER_out[39] = 0;
	sts _ALTERA_BUFFER_out+39,R2
	.dbline 2584
;  
;  // 32 BITS (REG 11)	  	OUTPUT MIX
;  ALTERA_BUFFER_out[40] = output1;	// OUT 1 GAIN
	lds R2,_output1
	sts _ALTERA_BUFFER_out+40,R2
	.dbline 2585
;  ALTERA_BUFFER_out[41] = output2;	// OUT 2 GAIN
	lds R2,_output2
	sts _ALTERA_BUFFER_out+41,R2
	.dbline 2586
;  ALTERA_BUFFER_out[42] = output3;	// OUT 3 GAIN
	lds R2,_output3
	sts _ALTERA_BUFFER_out+42,R2
	.dbline 2587
;  ALTERA_BUFFER_out[43] = output4;	// OUT 4 GAIN
	lds R2,_output4
	sts _ALTERA_BUFFER_out+43,R2
	.dbline 2590
;  
;  // 32 BITS (REG 12)	   	LEFT SPEAKER MONITOR OUTPUT
;  ALTERA_BUFFER_out[44] = volume1L;	// CH 1 MIX GAIN
	lds R2,_volume1L
	sts _ALTERA_BUFFER_out+44,R2
	.dbline 2591
;  ALTERA_BUFFER_out[45] = volume2L;  // CH 2 MIX GAIN
	lds R2,_volume2L
	sts _ALTERA_BUFFER_out+45,R2
	.dbline 2592
;  ALTERA_BUFFER_out[46] = volume3L;  // CH 3 MIX GAIN
	lds R2,_volume3L
	sts _ALTERA_BUFFER_out+46,R2
	.dbline 2593
;  ALTERA_BUFFER_out[47] = volume4L;  // CH 4 MIX GAIN
	lds R2,_volume4L
	sts _ALTERA_BUFFER_out+47,R2
	.dbline 2596
;  
;  // 32 BITS (REG 13)	   	LEFT SPEAKER MONITOR OUTPUT
;  ALTERA_BUFFER_out[48] = volume5L;	// CH 5 MIX GAIN
	lds R2,_volume5L
	sts _ALTERA_BUFFER_out+48,R2
	.dbline 2597
;  ALTERA_BUFFER_out[49] = volume6L;  // CH 6 MIX GAIN
	lds R2,_volume6L
	sts _ALTERA_BUFFER_out+49,R2
	.dbline 2598
;  ALTERA_BUFFER_out[50] = volume7L;  // CH 7 MIX GAIN
	lds R2,_volume7L
	sts _ALTERA_BUFFER_out+50,R2
	.dbline 2599
;  ALTERA_BUFFER_out[51] = volume8L;  // CH 8 MIX GAIN
	lds R2,_volume8L
	sts _ALTERA_BUFFER_out+51,R2
	.dbline 2602
;  
;  // 32 BITS (REG 14)	   	LEFT SPEAKER MONITOR OUTPUT
;  ALTERA_BUFFER_out[52] = volume9L;	// CH 9 MIX GAIN
	lds R2,_volume9L
	sts _ALTERA_BUFFER_out+52,R2
	.dbline 2603
;  ALTERA_BUFFER_out[53] = volume10L; // CH 10 MIX GAIN
	lds R2,_volume10L
	sts _ALTERA_BUFFER_out+53,R2
	.dbline 2604
;  ALTERA_BUFFER_out[54] = VoiceoverEnable; // VOICE OVER GAIN
	lds R2,_VoiceoverEnable
	sts _ALTERA_BUFFER_out+54,R2
	.dbline 2605
;  ALTERA_BUFFER_out[55] = DimEnable; // MAIN PROGRAM DIM GAIN
	lds R2,_DimEnable
	sts _ALTERA_BUFFER_out+55,R2
	.dbline 2608
;  
;  // 32 BITS (REG 15)	   	RIGHT SPEAKER MONITOR OUTPUT
;  ALTERA_BUFFER_out[56] = volume1R;  // CH 1 MIX GAIN
	lds R2,_volume1R
	sts _ALTERA_BUFFER_out+56,R2
	.dbline 2609
;  ALTERA_BUFFER_out[57] = volume2R;	// CH 2 MIX GAIN
	lds R2,_volume2R
	sts _ALTERA_BUFFER_out+57,R2
	.dbline 2610
;  ALTERA_BUFFER_out[58] = volume3R;  // CH 3 MIX GAIN
	lds R2,_volume3R
	sts _ALTERA_BUFFER_out+58,R2
	.dbline 2611
;  ALTERA_BUFFER_out[59] = volume4R;  // CH 4 MIX GAIN
	lds R2,_volume4R
	sts _ALTERA_BUFFER_out+59,R2
	.dbline 2614
;  
;  // 32 BITS (REG 16)	   	RIGHT SPEAKER MONITOR OUTPUT
;  ALTERA_BUFFER_out[60] = volume5R;  // CH 5 MIX GAIN
	lds R2,_volume5R
	sts _ALTERA_BUFFER_out+60,R2
	.dbline 2615
;  ALTERA_BUFFER_out[61] = volume6R;  // CH 6 MIX GAIN
	lds R2,_volume6R
	sts _ALTERA_BUFFER_out+61,R2
	.dbline 2616
;  ALTERA_BUFFER_out[62] = volume7R;  // CH 7 MIX GAIN
	lds R2,_volume7R
	sts _ALTERA_BUFFER_out+62,R2
	.dbline 2617
;  ALTERA_BUFFER_out[63] = volume8R;  // CH 8 MIX GAIN
	lds R2,_volume8R
	sts _ALTERA_BUFFER_out+63,R2
	.dbline 2620
;   
;  // 32 BITS (REG 17)	   	RIGHT SPEAKER MONITOR OUTPUT
;  ALTERA_BUFFER_out[64] = volume9R;  // CH 9 MIX GAIN
	lds R2,_volume9R
	sts _ALTERA_BUFFER_out+64,R2
	.dbline 2621
;  ALTERA_BUFFER_out[65] = volume10R; // CH 10 MIX GAIN
	lds R2,_volume10R
	sts _ALTERA_BUFFER_out+65,R2
	.dbline 2622
;  ALTERA_BUFFER_out[66] = 0; // CH X MIX GAIN
	clr R2
	sts _ALTERA_BUFFER_out+66,R2
	.dbline 2623
;  ALTERA_BUFFER_out[67] = mode2volume; // MODE 2 VOLUME LEVEL
	lds R2,_mode2volume
	sts _ALTERA_BUFFER_out+67,R2
	.dbline 2626
;  
;  // 32 BITS (REG 18)   	 	RESERVED
;  ALTERA_BUFFER_out[68] = 0; 
	clr R2
	sts _ALTERA_BUFFER_out+68,R2
	.dbline 2627
;  ALTERA_BUFFER_out[69] = 0;	
	sts _ALTERA_BUFFER_out+69,R2
	.dbline 2628
;  ALTERA_BUFFER_out[70] = 0; 
	sts _ALTERA_BUFFER_out+70,R2
	.dbline 2629
;  ALTERA_BUFFER_out[71] = 0; 
	sts _ALTERA_BUFFER_out+71,R2
	.dbline 2632
;  
;  // 32 BITS (REG 19)   	 	ROUTING CONTROL 2
;  ALTERA_BUFFER_out[72] = 0; // RESERVED
	sts _ALTERA_BUFFER_out+72,R2
	.dbline 2633
;  ALTERA_BUFFER_out[73] = 0; // RESERVED
	sts _ALTERA_BUFFER_out+73,R2
	.dbline 2634
;  ALTERA_BUFFER_out[74] = 0; // RESERVED
	sts _ALTERA_BUFFER_out+74,R2
	.dbline 2635
;  ALTERA_BUFFER_out[75] = 0; // RESERVED
	sts _ALTERA_BUFFER_out+75,R2
	.dbline 2642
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
	.dbline 2643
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
	.dbline 2644
;  ALTERA_BUFFER_out[78] = swap | 0x40 | altera_aes4_input | altera_aes3_input_MSB;		
	lds R2,_altera_aes4_input
	lds R24,_swap
	ori R24,64
	or R24,R2
	lds R2,_altera_aes3_input_MSB
	or R24,R2
	sts _ALTERA_BUFFER_out+78,R24
	.dbline 2645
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
	.dbline 2650
; 
; }
; /*****************************************************************/
; void ALTERA_TRANSLATE_UART0(void)
; {
	.dbline 2653
;  // volume adjustments for monitoring MODE1
;  
;  mode_select = mode;
	lds R2,_mode
	sts _mode_select,R2
	.dbline 2655
;  
;  if (mode == MODE2){
	mov R24,R2
	cpi R24,2
	breq X24
	xjmp L861
X24:
	.dbline 2655
	.dbline 2656
;  	mode2volume = volume_level;
	lds R2,_volume_level
	sts _mode2volume,R2
	.dbline 2658
; 	
; 	if (audio_monitor == 0){
	lds R2,_audio_monitor
	tst R2
	breq X25
	xjmp L863
X25:
	.dbline 2658
	.dbline 2659
;  	  if (input == NO1){
	lds R24,_input
	cpi R24,49
	brne L865
	.dbline 2659
	.dbline 2660
; 	  	 volume1L = FIXED_OUTPUT_GAIN;
	ldi R24,61
	sts _volume1L,R24
	.dbline 2661
; 	  	 volume2L = 0;
	clr R2
	sts _volume2L,R2
	.dbline 2662
; 	  	 volume3L = 0;
	sts _volume3L,R2
	.dbline 2663
; 	  	 volume4L = 0;
	sts _volume4L,R2
	.dbline 2664
; 	  	 volume5L = 0;
	sts _volume5L,R2
	.dbline 2665
; 	  	 volume6L = 0;
	sts _volume6L,R2
	.dbline 2666
; 	  	 volume7L = 0;
	sts _volume7L,R2
	.dbline 2667
; 	  	 volume8L = 0;
	sts _volume8L,R2
	.dbline 2668
; 	  	 volume9L = 0;
	sts _volume9L,R2
	.dbline 2669
; 	  	 volume10L = 0;
	sts _volume10L,R2
	.dbline 2671
; 	
; 	  	 volume1R = 0;
	sts _volume1R,R2
	.dbline 2672
; 	  	 volume2R = FIXED_OUTPUT_GAIN;
	sts _volume2R,R24
	.dbline 2673
; 	  	 volume3R = 0;
	sts _volume3R,R2
	.dbline 2674
; 	  	 volume4R = 0;
	sts _volume4R,R2
	.dbline 2675
; 	  	 volume5R = 0;
	sts _volume5R,R2
	.dbline 2676
; 	  	 volume6R = 0;
	sts _volume6R,R2
	.dbline 2677
; 	  	 volume7R = 0;
	sts _volume7R,R2
	.dbline 2678
; 	  	 volume8R = 0;
	sts _volume8R,R2
	.dbline 2679
; 	  	 volume9R = 0;
	sts _volume9R,R2
	.dbline 2680
; 	  	 volume10R = 0;
	sts _volume10R,R2
	.dbline 2681
; 	  	 }
	xjmp L862
L865:
	.dbline 2682
; 	   else if (input == NO2){
	lds R24,_input
	cpi R24,50
	brne L867
	.dbline 2682
	.dbline 2683
; 	  	 volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 2684
; 	  	 volume2L = 0;
	sts _volume2L,R2
	.dbline 2685
; 	  	 volume3L = FIXED_OUTPUT_GAIN;
	ldi R24,61
	sts _volume3L,R24
	.dbline 2686
; 	  	 volume4L = 0;
	sts _volume4L,R2
	.dbline 2687
; 	  	 volume5L = 0;
	sts _volume5L,R2
	.dbline 2688
; 	  	 volume6L = 0;
	sts _volume6L,R2
	.dbline 2689
; 	  	 volume7L = 0;
	sts _volume7L,R2
	.dbline 2690
; 	  	 volume8L = 0;
	sts _volume8L,R2
	.dbline 2691
; 	  	 volume9L = 0;
	sts _volume9L,R2
	.dbline 2692
; 	  	 volume10L = 0;
	sts _volume10L,R2
	.dbline 2694
; 	
; 	  	 volume1R = 0;
	sts _volume1R,R2
	.dbline 2695
; 	  	 volume2R = 0;
	sts _volume2R,R2
	.dbline 2696
; 	  	 volume3R = 0;
	sts _volume3R,R2
	.dbline 2697
; 	  	 volume4R = FIXED_OUTPUT_GAIN;
	sts _volume4R,R24
	.dbline 2698
; 	  	 volume5R = 0;
	sts _volume5R,R2
	.dbline 2699
; 	  	 volume6R = 0;
	sts _volume6R,R2
	.dbline 2700
; 	  	 volume7R = 0;
	sts _volume7R,R2
	.dbline 2701
; 	  	 volume8R = 0;
	sts _volume8R,R2
	.dbline 2702
; 	  	 volume9R = 0;
	sts _volume9R,R2
	.dbline 2703
; 	  	 volume10R = 0;
	sts _volume10R,R2
	.dbline 2704
; 	  	 }
	xjmp L862
L867:
	.dbline 2705
; 	  else if (input == NO3){
	lds R24,_input
	cpi R24,51
	brne L869
	.dbline 2705
	.dbline 2706
; 	  	 volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 2707
; 	  	 volume2L = 0;
	sts _volume2L,R2
	.dbline 2708
; 	  	 volume3L = 0;
	sts _volume3L,R2
	.dbline 2709
; 	  	 volume4L = 0;
	sts _volume4L,R2
	.dbline 2710
; 	  	 volume5L = FIXED_OUTPUT_GAIN;
	ldi R24,61
	sts _volume5L,R24
	.dbline 2711
; 	  	 volume6L = 0;
	sts _volume6L,R2
	.dbline 2712
; 	  	 volume7L = 0;
	sts _volume7L,R2
	.dbline 2713
; 	  	 volume8L = 0;
	sts _volume8L,R2
	.dbline 2714
; 	  	 volume9L = 0;
	sts _volume9L,R2
	.dbline 2715
; 	  	 volume10L = 0;
	sts _volume10L,R2
	.dbline 2717
; 	
; 	  	 volume1R = 0;
	sts _volume1R,R2
	.dbline 2718
; 	  	 volume2R = 0;
	sts _volume2R,R2
	.dbline 2719
; 	  	 volume3R = 0;
	sts _volume3R,R2
	.dbline 2720
; 	  	 volume4R = 0;
	sts _volume4R,R2
	.dbline 2721
; 	  	 volume5R = 0;
	sts _volume5R,R2
	.dbline 2722
; 	  	 volume6R = FIXED_OUTPUT_GAIN;
	sts _volume6R,R24
	.dbline 2723
; 	  	 volume7R = 0;
	sts _volume7R,R2
	.dbline 2724
; 	  	 volume8R = 0;
	sts _volume8R,R2
	.dbline 2725
; 	  	 volume9R = 0;
	sts _volume9R,R2
	.dbline 2726
; 	  	 volume10R = 0;
	sts _volume10R,R2
	.dbline 2727
; 	  	 }
	xjmp L862
L869:
	.dbline 2728
; 	  else if (input == NO4){
	lds R24,_input
	cpi R24,52
	breq X26
	xjmp L862
X26:
	.dbline 2728
	.dbline 2729
; 	  	 volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 2730
; 	  	 volume2L = 0;
	sts _volume2L,R2
	.dbline 2731
; 	  	 volume3L = 0;
	sts _volume3L,R2
	.dbline 2732
; 	  	 volume4L = 0;
	sts _volume4L,R2
	.dbline 2733
; 	  	 volume5L = 0;
	sts _volume5L,R2
	.dbline 2734
; 	  	 volume6L = 0;
	sts _volume6L,R2
	.dbline 2735
; 	  	 volume7L = FIXED_OUTPUT_GAIN;
	ldi R24,61
	sts _volume7L,R24
	.dbline 2736
; 	  	 volume8L = 0;
	sts _volume8L,R2
	.dbline 2737
; 	  	 volume9L = 0;
	sts _volume9L,R2
	.dbline 2738
; 	  	 volume10L = 0;
	sts _volume10L,R2
	.dbline 2740
; 	
; 	  	 volume1R = 0;
	sts _volume1R,R2
	.dbline 2741
; 	  	 volume2R = 0;
	sts _volume2R,R2
	.dbline 2742
; 	  	 volume3R = 0;
	sts _volume3R,R2
	.dbline 2743
; 	  	 volume4R = 0;
	sts _volume4R,R2
	.dbline 2744
; 	  	 volume5R = 0;
	sts _volume5R,R2
	.dbline 2745
; 	  	 volume6R = 0;
	sts _volume6R,R2
	.dbline 2746
; 	  	 volume7R = 0;
	sts _volume7R,R2
	.dbline 2747
; 	  	 volume8R = FIXED_OUTPUT_GAIN;
	sts _volume8R,R24
	.dbline 2748
; 	  	 volume9R = 0;
	sts _volume9R,R2
	.dbline 2749
; 	  	 volume10R = 0;
	sts _volume10R,R2
	.dbline 2750
; 	  	 }
	.dbline 2751
; 	 }
	xjmp L862
L863:
	.dbline 2753
; 	  
;   else if (audio_monitor == chA){
	lds R24,_audio_monitor
	cpi R24,65
	breq X27
	xjmp L873
X27:
	.dbline 2753
	.dbline 2754
;  	if ((mix_channelsA_Ldata & 0x02) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,1
	rjmp L875
	.dbline 2755
; 	   volume1L = mix_gainA[0];
	lds R2,_mix_gainA
	sts _volume1L,R2
	xjmp L876
L875:
	.dbline 2757
; 	else
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
L876:
	.dbline 2759
; 	
; 	if ((mix_channelsA_Ldata & 0x04) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,2
	rjmp L877
	.dbline 2760
; 	   volume2L = mix_gainA[1];
	lds R2,_mix_gainA+1
	sts _volume2L,R2
	xjmp L878
L877:
	.dbline 2762
; 	else
; 	   volume2L = 0;
	clr R2
	sts _volume2L,R2
L878:
	.dbline 2764
; 	
; 	if ((mix_channelsA_Ldata & 0x10) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,4
	rjmp L880
	.dbline 2765
; 	   volume3L = mix_gainA[2];
	lds R2,_mix_gainA+2
	sts _volume3L,R2
	xjmp L881
L880:
	.dbline 2767
; 	else
; 	   volume3L = 0;
	clr R2
	sts _volume3L,R2
L881:
	.dbline 2769
; 	   
; 	if ((mix_channelsA_Ldata & 0x40) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,6
	rjmp L883
	.dbline 2770
; 	   volume4L = mix_gainA[3];
	lds R2,_mix_gainA+3
	sts _volume4L,R2
	xjmp L884
L883:
	.dbline 2772
; 	else
; 	   volume4L = 0;
	clr R2
	sts _volume4L,R2
L884:
	.dbline 2774
; 	   
; 	if ((mix_channelsA_Ldata & 0x01) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,0
	rjmp L886
	.dbline 2775
; 	   volume5L = mix_gainA[4];
	lds R2,_mix_gainA+4
	sts _volume5L,R2
	xjmp L887
L886:
	.dbline 2777
; 	else
; 	   volume5L = 0;
	clr R2
	sts _volume5L,R2
L887:
	.dbline 2779
; 	   
; 	if ((mix_channelsA_Ldata & 0x08) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,3
	rjmp L889
	.dbline 2780
; 	   volume6L = mix_gainA[5];
	lds R2,_mix_gainA+5
	sts _volume6L,R2
	xjmp L890
L889:
	.dbline 2782
; 	else
; 	   volume6L = 0;
	clr R2
	sts _volume6L,R2
L890:
	.dbline 2784
; 	   
; 	if ((mix_channelsA_Ldata & 0x20) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,5
	rjmp L892
	.dbline 2785
; 	   volume7L = mix_gainA[6];
	lds R2,_mix_gainA+6
	sts _volume7L,R2
	xjmp L893
L892:
	.dbline 2787
; 	else
; 	   volume7L = 0;
	clr R2
	sts _volume7L,R2
L893:
	.dbline 2789
; 	   
; 	if ((mix_channelsA_Ldata & 0x80) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,7
	rjmp L895
	.dbline 2790
; 	   volume8L = mix_gainA[7];
	lds R2,_mix_gainA+7
	sts _volume8L,R2
	xjmp L896
L895:
	.dbline 2792
; 	else
; 	   volume8L = 0;
	clr R2
	sts _volume8L,R2
L896:
	.dbline 2794
; 	   
; 	volume9L = 0;
	clr R2
	sts _volume9L,R2
	.dbline 2795
; 	volume10L = 0;
	sts _volume10L,R2
	.dbline 2797
; 	
; 	if ((mix_channelsA_Rdata & 0x02) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,1
	rjmp L898
	.dbline 2798
; 	   volume1R = mix_gainA_R[0];
	lds R2,_mix_gainA_R
	sts _volume1R,R2
	xjmp L899
L898:
	.dbline 2800
; 	else
; 	   volume1R = 0;
	clr R2
	sts _volume1R,R2
L899:
	.dbline 2802
; 	
; 	if ((mix_channelsA_Rdata & 0x04) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,2
	rjmp L900
	.dbline 2803
; 	   volume2R = mix_gainA_R[1];
	lds R2,_mix_gainA_R+1
	sts _volume2R,R2
	xjmp L901
L900:
	.dbline 2805
; 	else
; 	   volume2R = 0;
	clr R2
	sts _volume2R,R2
L901:
	.dbline 2807
; 	
; 	if ((mix_channelsA_Rdata & 0x10) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,4
	rjmp L903
	.dbline 2808
; 	   volume3R = mix_gainA_R[2];
	lds R2,_mix_gainA_R+2
	sts _volume3R,R2
	xjmp L904
L903:
	.dbline 2810
; 	else
; 	   volume3R = 0;
	clr R2
	sts _volume3R,R2
L904:
	.dbline 2812
; 	   
; 	if ((mix_channelsA_Rdata & 0x40) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,6
	rjmp L906
	.dbline 2813
; 	   volume4R = mix_gainA_R[3];
	lds R2,_mix_gainA_R+3
	sts _volume4R,R2
	xjmp L907
L906:
	.dbline 2815
; 	else
; 	   volume4R = 0;
	clr R2
	sts _volume4R,R2
L907:
	.dbline 2817
; 	   
; 	if ((mix_channelsA_Rdata & 0x01) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,0
	rjmp L909
	.dbline 2818
; 	   volume5R = mix_gainA_R[4];
	lds R2,_mix_gainA_R+4
	sts _volume5R,R2
	xjmp L910
L909:
	.dbline 2820
; 	else
; 	   volume5R = 0;
	clr R2
	sts _volume5R,R2
L910:
	.dbline 2822
; 	   
; 	if ((mix_channelsA_Rdata & 0x08) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,3
	rjmp L912
	.dbline 2823
; 	   volume6R = mix_gainA_R[5];
	lds R2,_mix_gainA_R+5
	sts _volume6R,R2
	xjmp L913
L912:
	.dbline 2825
; 	else
; 	   volume6R = 0;
	clr R2
	sts _volume6R,R2
L913:
	.dbline 2827
; 	   
; 	if ((mix_channelsA_Rdata & 0x20) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,5
	rjmp L915
	.dbline 2828
; 	   volume7R = mix_gainA_R[6];
	lds R2,_mix_gainA_R+6
	sts _volume7R,R2
	xjmp L916
L915:
	.dbline 2830
; 	else
; 	   volume7R = 0;
	clr R2
	sts _volume7R,R2
L916:
	.dbline 2832
; 	   
; 	if ((mix_channelsA_Rdata & 0x80) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,7
	rjmp L918
	.dbline 2833
; 	   volume8R = mix_gainA_R[7];
	lds R2,_mix_gainA_R+7
	sts _volume8R,R2
	xjmp L919
L918:
	.dbline 2835
; 	else
; 	   volume8R = 0;
	clr R2
	sts _volume8R,R2
L919:
	.dbline 2837
; 	   
; 	volume9R = 0;
	clr R2
	sts _volume9R,R2
	.dbline 2838
; 	volume10R = 0;
	sts _volume10R,R2
	.dbline 2839
; 	}
	xjmp L862
L873:
	.dbline 2840
;   else if (audio_monitor == chB){
	lds R24,_audio_monitor
	cpi R24,66
	breq X28
	xjmp L921
X28:
	.dbline 2840
	.dbline 2841
;  	if ((mix_channelsB_Ldata & 0x02) != 0)
	lds R2,_mix_channelsB_Ldata
	sbrs R2,1
	rjmp L923
	.dbline 2842
; 	   volume1L = mix_gainB[0];
	lds R2,_mix_gainB
	sts _volume1L,R2
	xjmp L924
L923:
	.dbline 2844
; 	else
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
L924:
	.dbline 2846
; 	
; 	if ((mix_channelsB_Ldata & 0x04) != 0)
	lds R2,_mix_channelsB_Ldata
	sbrs R2,2
	rjmp L925
	.dbline 2847
; 	   volume2L = mix_gainB[1];
	lds R2,_mix_gainB+1
	sts _volume2L,R2
	xjmp L926
L925:
	.dbline 2849
; 	else
; 	   volume2L = 0;
	clr R2
	sts _volume2L,R2
L926:
	.dbline 2851
; 	
; 	if ((mix_channelsB_Ldata & 0x10) != 0)
	lds R2,_mix_channelsB_Ldata
	sbrs R2,4
	rjmp L928
	.dbline 2852
; 	   volume3L = mix_gainB[2];
	lds R2,_mix_gainB+2
	sts _volume3L,R2
	xjmp L929
L928:
	.dbline 2854
; 	else
; 	   volume3L = 0;
	clr R2
	sts _volume3L,R2
L929:
	.dbline 2856
; 	   
; 	if ((mix_channelsB_Ldata & 0x40) != 0)
	lds R2,_mix_channelsB_Ldata
	sbrs R2,6
	rjmp L931
	.dbline 2857
; 	   volume4L = mix_gainB[3];
	lds R2,_mix_gainB+3
	sts _volume4L,R2
	xjmp L932
L931:
	.dbline 2859
; 	else
; 	   volume4L = 0;
	clr R2
	sts _volume4L,R2
L932:
	.dbline 2861
; 	   
; 	if ((mix_channelsB_Ldata & 0x01) != 0)
	lds R2,_mix_channelsB_Ldata
	sbrs R2,0
	rjmp L934
	.dbline 2862
; 	   volume5L = mix_gainB[4];
	lds R2,_mix_gainB+4
	sts _volume5L,R2
	xjmp L935
L934:
	.dbline 2864
; 	else
; 	   volume5L = 0;
	clr R2
	sts _volume5L,R2
L935:
	.dbline 2866
; 	   
; 	if ((mix_channelsB_Ldata & 0x08) != 0)
	lds R2,_mix_channelsB_Ldata
	sbrs R2,3
	rjmp L937
	.dbline 2867
; 	   volume6L = mix_gainB[5];
	lds R2,_mix_gainB+5
	sts _volume6L,R2
	xjmp L938
L937:
	.dbline 2869
; 	else
; 	   volume6L = 0;
	clr R2
	sts _volume6L,R2
L938:
	.dbline 2871
; 	   
; 	if ((mix_channelsB_Ldata & 0x20) != 0)
	lds R2,_mix_channelsB_Ldata
	sbrs R2,5
	rjmp L940
	.dbline 2872
; 	   volume7L = mix_gainB[6];
	lds R2,_mix_gainB+6
	sts _volume7L,R2
	xjmp L941
L940:
	.dbline 2874
; 	else
; 	   volume7L = 0;
	clr R2
	sts _volume7L,R2
L941:
	.dbline 2876
; 	   
; 	if ((mix_channelsB_Ldata & 0x80) != 0)
	lds R2,_mix_channelsB_Ldata
	sbrs R2,7
	rjmp L943
	.dbline 2877
; 	   volume8L = mix_gainB[7];
	lds R2,_mix_gainB+7
	sts _volume8L,R2
	xjmp L944
L943:
	.dbline 2879
; 	else
; 	   volume8L = 0;
	clr R2
	sts _volume8L,R2
L944:
	.dbline 2881
; 	
; 	volume9L = 0;
	clr R2
	sts _volume9L,R2
	.dbline 2882
; 	volume10L = 0;
	sts _volume10L,R2
	.dbline 2884
; 	
; 	if ((mix_channelsB_Rdata & 0x02) != 0)
	lds R2,_mix_channelsB_Rdata
	sbrs R2,1
	rjmp L946
	.dbline 2885
; 	   volume1R = mix_gainB_R[0];
	lds R2,_mix_gainB_R
	sts _volume1R,R2
	xjmp L947
L946:
	.dbline 2887
; 	else
; 	   volume1R = 0;
	clr R2
	sts _volume1R,R2
L947:
	.dbline 2889
; 	
; 	if ((mix_channelsB_Rdata & 0x04) != 0)
	lds R2,_mix_channelsB_Rdata
	sbrs R2,2
	rjmp L948
	.dbline 2890
; 	   volume2R = mix_gainB_R[1];
	lds R2,_mix_gainB_R+1
	sts _volume2R,R2
	xjmp L949
L948:
	.dbline 2892
; 	else
; 	   volume2R = 0;
	clr R2
	sts _volume2R,R2
L949:
	.dbline 2894
; 	
; 	if ((mix_channelsB_Rdata & 0x10) != 0)
	lds R2,_mix_channelsB_Rdata
	sbrs R2,4
	rjmp L951
	.dbline 2895
; 	   volume3R = mix_gainB_R[2];
	lds R2,_mix_gainB_R+2
	sts _volume3R,R2
	xjmp L952
L951:
	.dbline 2897
; 	else
; 	   volume3R = 0;
	clr R2
	sts _volume3R,R2
L952:
	.dbline 2899
; 	   
; 	if ((mix_channelsB_Rdata & 0x40) != 0)
	lds R2,_mix_channelsB_Rdata
	sbrs R2,6
	rjmp L954
	.dbline 2900
; 	   volume4R = mix_gainB_R[3];
	lds R2,_mix_gainB_R+3
	sts _volume4R,R2
	xjmp L955
L954:
	.dbline 2902
; 	else
; 	   volume4R = 0;
	clr R2
	sts _volume4R,R2
L955:
	.dbline 2904
; 	   
; 	if ((mix_channelsB_Rdata & 0x01) != 0)
	lds R2,_mix_channelsB_Rdata
	sbrs R2,0
	rjmp L957
	.dbline 2905
; 	   volume5R = mix_gainB_R[4];
	lds R2,_mix_gainB_R+4
	sts _volume5R,R2
	xjmp L958
L957:
	.dbline 2907
; 	else
; 	   volume5R = 0;
	clr R2
	sts _volume5R,R2
L958:
	.dbline 2909
; 	   
; 	if ((mix_channelsB_Rdata & 0x08) != 0)
	lds R2,_mix_channelsB_Rdata
	sbrs R2,3
	rjmp L960
	.dbline 2910
; 	   volume6R = mix_gainB_R[5];
	lds R2,_mix_gainB_R+5
	sts _volume6R,R2
	xjmp L961
L960:
	.dbline 2912
; 	else
; 	   volume6R = 0;
	clr R2
	sts _volume6R,R2
L961:
	.dbline 2914
; 	   
; 	if ((mix_channelsB_Rdata & 0x20) != 0)
	lds R2,_mix_channelsB_Rdata
	sbrs R2,5
	rjmp L963
	.dbline 2915
; 	   volume7R = mix_gainB_R[6];
	lds R2,_mix_gainB_R+6
	sts _volume7R,R2
	xjmp L964
L963:
	.dbline 2917
; 	else
; 	   volume7R = 0;
	clr R2
	sts _volume7R,R2
L964:
	.dbline 2919
; 	   
; 	if ((mix_channelsB_Rdata & 0x80) != 0)
	lds R2,_mix_channelsB_Rdata
	sbrs R2,7
	rjmp L966
	.dbline 2920
; 	   volume8R = mix_gainB_R[7];
	lds R2,_mix_gainB_R+7
	sts _volume8R,R2
	xjmp L967
L966:
	.dbline 2922
; 	else
; 	   volume8R = 0;
	clr R2
	sts _volume8R,R2
L967:
	.dbline 2924
; 	
; 	volume9R = 0;
	clr R2
	sts _volume9R,R2
	.dbline 2925
; 	volume10R = 0;
	sts _volume10R,R2
	.dbline 2926
; 	}
	xjmp L862
L921:
	.dbline 2927
;   else if (audio_monitor == chC){
	lds R24,_audio_monitor
	cpi R24,67
	breq X29
	xjmp L969
X29:
	.dbline 2927
	.dbline 2928
;  	if ((mix_channelsC_Ldata & 0x02) != 0)
	lds R2,_mix_channelsC_Ldata
	sbrs R2,1
	rjmp L971
	.dbline 2929
; 	   volume1L = mix_gainC[0];
	lds R2,_mix_gainC
	sts _volume1L,R2
	xjmp L972
L971:
	.dbline 2931
; 	else
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
L972:
	.dbline 2933
; 	
; 	if ((mix_channelsC_Ldata & 0x04) != 0)
	lds R2,_mix_channelsC_Ldata
	sbrs R2,2
	rjmp L973
	.dbline 2934
; 	   volume2L = mix_gainC[1];
	lds R2,_mix_gainC+1
	sts _volume2L,R2
	xjmp L974
L973:
	.dbline 2936
; 	else
; 	   volume2L = 0;
	clr R2
	sts _volume2L,R2
L974:
	.dbline 2938
; 	
; 	if ((mix_channelsC_Ldata & 0x10) != 0)
	lds R2,_mix_channelsC_Ldata
	sbrs R2,4
	rjmp L976
	.dbline 2939
; 	   volume3L = mix_gainC[2];
	lds R2,_mix_gainC+2
	sts _volume3L,R2
	xjmp L977
L976:
	.dbline 2941
; 	else
; 	   volume3L = 0;
	clr R2
	sts _volume3L,R2
L977:
	.dbline 2943
; 	   
; 	if ((mix_channelsC_Ldata & 0x40) != 0)
	lds R2,_mix_channelsC_Ldata
	sbrs R2,6
	rjmp L979
	.dbline 2944
; 	   volume4L = mix_gainC[3];
	lds R2,_mix_gainC+3
	sts _volume4L,R2
	xjmp L980
L979:
	.dbline 2946
; 	else
; 	   volume4L = 0;
	clr R2
	sts _volume4L,R2
L980:
	.dbline 2948
; 	   
; 	if ((mix_channelsC_Ldata & 0x01) != 0)
	lds R2,_mix_channelsC_Ldata
	sbrs R2,0
	rjmp L982
	.dbline 2949
; 	   volume5L = mix_gainC[4];
	lds R2,_mix_gainC+4
	sts _volume5L,R2
	xjmp L983
L982:
	.dbline 2951
; 	else
; 	   volume5L = 0;
	clr R2
	sts _volume5L,R2
L983:
	.dbline 2953
; 	   
; 	if ((mix_channelsC_Ldata & 0x08) != 0)
	lds R2,_mix_channelsC_Ldata
	sbrs R2,3
	rjmp L985
	.dbline 2954
; 	   volume6L = mix_gainC[5];
	lds R2,_mix_gainC+5
	sts _volume6L,R2
	xjmp L986
L985:
	.dbline 2956
; 	else
; 	   volume6L = 0;
	clr R2
	sts _volume6L,R2
L986:
	.dbline 2958
; 	   
; 	if ((mix_channelsC_Ldata & 0x20) != 0)
	lds R2,_mix_channelsC_Ldata
	sbrs R2,5
	rjmp L988
	.dbline 2959
; 	   volume7L = mix_gainC[6];
	lds R2,_mix_gainC+6
	sts _volume7L,R2
	xjmp L989
L988:
	.dbline 2961
; 	else
; 	   volume7L = 0;
	clr R2
	sts _volume7L,R2
L989:
	.dbline 2963
; 	   
; 	if ((mix_channelsC_Ldata & 0x80) != 0)
	lds R2,_mix_channelsC_Ldata
	sbrs R2,7
	rjmp L991
	.dbline 2964
; 	   volume8L = mix_gainC[7];
	lds R2,_mix_gainC+7
	sts _volume8L,R2
	xjmp L992
L991:
	.dbline 2966
; 	else
; 	   volume8L = 0;
	clr R2
	sts _volume8L,R2
L992:
	.dbline 2968
; 	
; 	volume9L = 0;
	clr R2
	sts _volume9L,R2
	.dbline 2969
; 	volume10L = 0;
	sts _volume10L,R2
	.dbline 2971
; 	
; 	if ((mix_channelsC_Rdata & 0x02) != 0)
	lds R2,_mix_channelsC_Rdata
	sbrs R2,1
	rjmp L994
	.dbline 2972
; 	   volume1R = mix_gainC_R[0];
	lds R2,_mix_gainC_R
	sts _volume1R,R2
	xjmp L995
L994:
	.dbline 2974
; 	else
; 	   volume1R = 0;
	clr R2
	sts _volume1R,R2
L995:
	.dbline 2976
; 	
; 	if ((mix_channelsC_Rdata & 0x04) != 0)
	lds R2,_mix_channelsC_Rdata
	sbrs R2,2
	rjmp L996
	.dbline 2977
; 	   volume2R = mix_gainC_R[1];
	lds R2,_mix_gainC_R+1
	sts _volume2R,R2
	xjmp L997
L996:
	.dbline 2979
; 	else
; 	   volume2R = 0;
	clr R2
	sts _volume2R,R2
L997:
	.dbline 2981
; 	
; 	if ((mix_channelsC_Rdata & 0x10) != 0)
	lds R2,_mix_channelsC_Rdata
	sbrs R2,4
	rjmp L999
	.dbline 2982
; 	   volume3R = mix_gainC_R[2];
	lds R2,_mix_gainC_R+2
	sts _volume3R,R2
	xjmp L1000
L999:
	.dbline 2984
; 	else
; 	   volume3R = 0;
	clr R2
	sts _volume3R,R2
L1000:
	.dbline 2986
; 	   
; 	if ((mix_channelsC_Rdata & 0x40) != 0)
	lds R2,_mix_channelsC_Rdata
	sbrs R2,6
	rjmp L1002
	.dbline 2987
; 	   volume4R = mix_gainC_R[3];
	lds R2,_mix_gainC_R+3
	sts _volume4R,R2
	xjmp L1003
L1002:
	.dbline 2989
; 	else
; 	   volume4R = 0;
	clr R2
	sts _volume4R,R2
L1003:
	.dbline 2991
; 	   
; 	if ((mix_channelsC_Rdata & 0x01) != 0)
	lds R2,_mix_channelsC_Rdata
	sbrs R2,0
	rjmp L1005
	.dbline 2992
; 	   volume5R = mix_gainC_R[4];
	lds R2,_mix_gainC_R+4
	sts _volume5R,R2
	xjmp L1006
L1005:
	.dbline 2994
; 	else
; 	   volume5R = 0;
	clr R2
	sts _volume5R,R2
L1006:
	.dbline 2996
; 	   
; 	if ((mix_channelsC_Rdata & 0x08) != 0)
	lds R2,_mix_channelsC_Rdata
	sbrs R2,3
	rjmp L1008
	.dbline 2997
; 	   volume6R = mix_gainC_R[5];
	lds R2,_mix_gainC_R+5
	sts _volume6R,R2
	xjmp L1009
L1008:
	.dbline 2999
; 	else
; 	   volume6R = 0;
	clr R2
	sts _volume6R,R2
L1009:
	.dbline 3001
; 	   
; 	if ((mix_channelsC_Rdata & 0x20) != 0)
	lds R2,_mix_channelsC_Rdata
	sbrs R2,5
	rjmp L1011
	.dbline 3002
; 	   volume7R = mix_gainC_R[6];
	lds R2,_mix_gainC_R+6
	sts _volume7R,R2
	xjmp L1012
L1011:
	.dbline 3004
; 	else
; 	   volume7R = 0;
	clr R2
	sts _volume7R,R2
L1012:
	.dbline 3006
; 	   
; 	if ((mix_channelsC_Rdata & 0x80) != 0)
	lds R2,_mix_channelsC_Rdata
	sbrs R2,7
	rjmp L1014
	.dbline 3007
; 	   volume8R = mix_gainC_R[7];
	lds R2,_mix_gainC_R+7
	sts _volume8R,R2
	xjmp L1015
L1014:
	.dbline 3009
; 	else
; 	   volume8R = 0;
	clr R2
	sts _volume8R,R2
L1015:
	.dbline 3011
; 	
; 	volume9R = 0;
	clr R2
	sts _volume9R,R2
	.dbline 3012
; 	volume10R = 0;
	sts _volume10R,R2
	.dbline 3013
; 	}
	xjmp L862
L969:
	.dbline 3014
;   else if (audio_monitor == chD){
	lds R24,_audio_monitor
	cpi R24,68
	breq X30
	xjmp L862
X30:
	.dbline 3014
	.dbline 3015
;  	if ((mix_channelsD_Ldata & 0x02) != 0)
	lds R2,_mix_channelsD_Ldata
	sbrs R2,1
	rjmp L1019
	.dbline 3016
; 	   volume1L = mix_gainD[0];
	lds R2,_mix_gainD
	sts _volume1L,R2
	xjmp L1020
L1019:
	.dbline 3018
; 	else
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
L1020:
	.dbline 3020
; 	
; 	if ((mix_channelsD_Ldata & 0x04) != 0)
	lds R2,_mix_channelsD_Ldata
	sbrs R2,2
	rjmp L1021
	.dbline 3021
; 	   volume2L = mix_gainD[1];
	lds R2,_mix_gainD+1
	sts _volume2L,R2
	xjmp L1022
L1021:
	.dbline 3023
; 	else
; 	   volume2L = 0;
	clr R2
	sts _volume2L,R2
L1022:
	.dbline 3025
; 	
; 	if ((mix_channelsD_Ldata & 0x10) != 0)
	lds R2,_mix_channelsD_Ldata
	sbrs R2,4
	rjmp L1024
	.dbline 3026
; 	   volume3L = mix_gainD[2];
	lds R2,_mix_gainD+2
	sts _volume3L,R2
	xjmp L1025
L1024:
	.dbline 3028
; 	else
; 	   volume3L = 0;
	clr R2
	sts _volume3L,R2
L1025:
	.dbline 3030
; 	   
; 	if ((mix_channelsD_Ldata & 0x40) != 0)
	lds R2,_mix_channelsD_Ldata
	sbrs R2,6
	rjmp L1027
	.dbline 3031
; 	   volume4L = mix_gainD[3];
	lds R2,_mix_gainD+3
	sts _volume4L,R2
	xjmp L1028
L1027:
	.dbline 3033
; 	else
; 	   volume4L = 0;
	clr R2
	sts _volume4L,R2
L1028:
	.dbline 3035
; 	   
; 	if ((mix_channelsD_Ldata & 0x01) != 0)
	lds R2,_mix_channelsD_Ldata
	sbrs R2,0
	rjmp L1030
	.dbline 3036
; 	   volume5L = mix_gainD[4];
	lds R2,_mix_gainD+4
	sts _volume5L,R2
	xjmp L1031
L1030:
	.dbline 3038
; 	else
; 	   volume5L = 0;
	clr R2
	sts _volume5L,R2
L1031:
	.dbline 3040
; 	   
; 	if ((mix_channelsD_Ldata & 0x08) != 0)
	lds R2,_mix_channelsD_Ldata
	sbrs R2,3
	rjmp L1033
	.dbline 3041
; 	   volume6L = mix_gainD[5];
	lds R2,_mix_gainD+5
	sts _volume6L,R2
	xjmp L1034
L1033:
	.dbline 3043
; 	else
; 	   volume6L = 0;
	clr R2
	sts _volume6L,R2
L1034:
	.dbline 3045
; 	   
; 	if ((mix_channelsD_Ldata & 0x20) != 0)
	lds R2,_mix_channelsD_Ldata
	sbrs R2,5
	rjmp L1036
	.dbline 3046
; 	   volume7L = mix_gainD[6];
	lds R2,_mix_gainD+6
	sts _volume7L,R2
	xjmp L1037
L1036:
	.dbline 3048
; 	else
; 	   volume7L = 0;
	clr R2
	sts _volume7L,R2
L1037:
	.dbline 3050
; 	   
; 	if ((mix_channelsD_Ldata & 0x80) != 0)
	lds R2,_mix_channelsD_Ldata
	sbrs R2,7
	rjmp L1039
	.dbline 3051
; 	   volume8L = mix_gainD[7];
	lds R2,_mix_gainD+7
	sts _volume8L,R2
	xjmp L1040
L1039:
	.dbline 3053
; 	else
; 	   volume8L = 0;
	clr R2
	sts _volume8L,R2
L1040:
	.dbline 3055
; 	
; 	volume9L = 0;
	clr R2
	sts _volume9L,R2
	.dbline 3056
; 	volume10L = 0;
	sts _volume10L,R2
	.dbline 3058
; 	
; 	if ((mix_channelsD_Rdata & 0x02) != 0)
	lds R2,_mix_channelsD_Rdata
	sbrs R2,1
	rjmp L1042
	.dbline 3059
; 	   volume1R = mix_gainD_R[0];
	lds R2,_mix_gainD_R
	sts _volume1R,R2
	xjmp L1043
L1042:
	.dbline 3061
; 	else
; 	   volume1R = 0;
	clr R2
	sts _volume1R,R2
L1043:
	.dbline 3063
; 	
; 	if ((mix_channelsD_Rdata & 0x04) != 0)
	lds R2,_mix_channelsD_Rdata
	sbrs R2,2
	rjmp L1044
	.dbline 3064
; 	   volume2R = mix_gainD_R[1];
	lds R2,_mix_gainD_R+1
	sts _volume2R,R2
	xjmp L1045
L1044:
	.dbline 3066
; 	else
; 	   volume2R = 0;
	clr R2
	sts _volume2R,R2
L1045:
	.dbline 3068
; 	
; 	if ((mix_channelsD_Rdata & 0x10) != 0)
	lds R2,_mix_channelsD_Rdata
	sbrs R2,4
	rjmp L1047
	.dbline 3069
; 	   volume3R = mix_gainD_R[2];
	lds R2,_mix_gainD_R+2
	sts _volume3R,R2
	xjmp L1048
L1047:
	.dbline 3071
; 	else
; 	   volume3R = 0;
	clr R2
	sts _volume3R,R2
L1048:
	.dbline 3073
; 	   
; 	if ((mix_channelsD_Rdata & 0x40) != 0)
	lds R2,_mix_channelsD_Rdata
	sbrs R2,6
	rjmp L1050
	.dbline 3074
; 	   volume4R = mix_gainD_R[3];
	lds R2,_mix_gainD_R+3
	sts _volume4R,R2
	xjmp L1051
L1050:
	.dbline 3076
; 	else
; 	   volume4R = 0;
	clr R2
	sts _volume4R,R2
L1051:
	.dbline 3078
; 	   
; 	if ((mix_channelsD_Rdata & 0x01) != 0)
	lds R2,_mix_channelsD_Rdata
	sbrs R2,0
	rjmp L1053
	.dbline 3079
; 	   volume5R = mix_gainD_R[4];
	lds R2,_mix_gainD_R+4
	sts _volume5R,R2
	xjmp L1054
L1053:
	.dbline 3081
; 	else
; 	   volume5R = 0;
	clr R2
	sts _volume5R,R2
L1054:
	.dbline 3083
; 	   
; 	if ((mix_channelsD_Rdata & 0x08) != 0)
	lds R2,_mix_channelsD_Rdata
	sbrs R2,3
	rjmp L1056
	.dbline 3084
; 	   volume6R = mix_gainD_R[5];
	lds R2,_mix_gainD_R+5
	sts _volume6R,R2
	xjmp L1057
L1056:
	.dbline 3086
; 	else
; 	   volume6R = 0;
	clr R2
	sts _volume6R,R2
L1057:
	.dbline 3088
; 	   
; 	if ((mix_channelsD_Rdata & 0x20) != 0)
	lds R2,_mix_channelsD_Rdata
	sbrs R2,5
	rjmp L1059
	.dbline 3089
; 	   volume7R = mix_gainD_R[6];
	lds R2,_mix_gainD_R+6
	sts _volume7R,R2
	xjmp L1060
L1059:
	.dbline 3091
; 	else
; 	   volume7R = 0;
	clr R2
	sts _volume7R,R2
L1060:
	.dbline 3093
; 	   
; 	if ((mix_channelsD_Rdata & 0x80) != 0)
	lds R2,_mix_channelsD_Rdata
	sbrs R2,7
	rjmp L1062
	.dbline 3094
; 	   volume8R = mix_gainD_R[7];
	lds R2,_mix_gainD_R+7
	sts _volume8R,R2
	xjmp L1063
L1062:
	.dbline 3096
; 	else
; 	   volume8R = 0;
	clr R2
	sts _volume8R,R2
L1063:
	.dbline 3098
; 	
; 	volume9R = 0;
	clr R2
	sts _volume9R,R2
	.dbline 3099
; 	volume10R = 0;
	sts _volume10R,R2
	.dbline 3100
; 	}
	.dbline 3101
;    }
	xjmp L862
L861:
	.dbline 3103
;    
;  else{
	.dbline 3104
;    mode2volume = 0;
	clr R2
	sts _mode2volume,R2
	.dbline 3105
;    if (audio_monitor == 0){		 //LoRo
	lds R2,_audio_monitor
	tst R2
	breq X31
	xjmp L1065
X31:
	.dbline 3105
	.dbline 3106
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
	.dbline 3106
	.dbline 3107
; 	   mode_select = MODE2;
	ldi R24,2
	sts _mode_select,R24
	.dbline 3108
; 	   mode2volume = volume_level;
	lds R2,_volume_level
	sts _mode2volume,R2
	.dbline 3109
; 	   if ((mix_channelsA_Ldata & 0x02) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,1
	rjmp L1069
	.dbline 3110
; 	   	  volume1L = mix_gainA[0];
	lds R2,_mix_gainA
	sts _volume1L,R2
	xjmp L1070
L1069:
	.dbline 3112
; 	   else
; 	   	  volume1L = 0;
	clr R2
	sts _volume1L,R2
L1070:
	.dbline 3114
; 	
; 	   if ((mix_channelsA_Ldata & 0x04) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,2
	rjmp L1071
	.dbline 3115
; 	   	  volume2L = mix_gainA[1];
	lds R2,_mix_gainA+1
	sts _volume2L,R2
	xjmp L1072
L1071:
	.dbline 3117
; 	   else
; 	   	  volume2L = 0;
	clr R2
	sts _volume2L,R2
L1072:
	.dbline 3119
; 	
; 	   if ((mix_channelsA_Ldata & 0x10) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,4
	rjmp L1074
	.dbline 3120
; 	   	  volume3L = mix_gainA[2];
	lds R2,_mix_gainA+2
	sts _volume3L,R2
	xjmp L1075
L1074:
	.dbline 3122
; 	   else
; 	   	  volume3L = 0;
	clr R2
	sts _volume3L,R2
L1075:
	.dbline 3124
; 	   
; 	   if ((mix_channelsA_Ldata & 0x40) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,6
	rjmp L1077
	.dbline 3125
; 	   	  volume4L = mix_gainA[3];
	lds R2,_mix_gainA+3
	sts _volume4L,R2
	xjmp L1078
L1077:
	.dbline 3127
; 	   else
; 	   	  volume4L = 0;
	clr R2
	sts _volume4L,R2
L1078:
	.dbline 3129
; 	   
; 	   if ((mix_channelsA_Ldata & 0x01) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,0
	rjmp L1080
	.dbline 3130
; 	   	  volume5L = mix_gainA[4];
	lds R2,_mix_gainA+4
	sts _volume5L,R2
	xjmp L1081
L1080:
	.dbline 3132
; 	   else
; 	   	  volume5L = 0;
	clr R2
	sts _volume5L,R2
L1081:
	.dbline 3134
; 	   
; 	   if ((mix_channelsA_Ldata & 0x08) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,3
	rjmp L1083
	.dbline 3135
; 	   	  volume6L = mix_gainA[5];
	lds R2,_mix_gainA+5
	sts _volume6L,R2
	xjmp L1084
L1083:
	.dbline 3137
; 	   else
; 	      volume6L = 0;
	clr R2
	sts _volume6L,R2
L1084:
	.dbline 3139
; 	   
; 	   if ((mix_channelsA_Ldata & 0x20) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,5
	rjmp L1086
	.dbline 3140
; 	   	  volume7L = mix_gainA[6];
	lds R2,_mix_gainA+6
	sts _volume7L,R2
	xjmp L1087
L1086:
	.dbline 3142
; 	   else
; 	   	  volume7L = 0;
	clr R2
	sts _volume7L,R2
L1087:
	.dbline 3144
; 	   
; 	   if ((mix_channelsA_Ldata & 0x80) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,7
	rjmp L1089
	.dbline 3145
; 	   	  volume8L = mix_gainA[7];
	lds R2,_mix_gainA+7
	sts _volume8L,R2
	xjmp L1090
L1089:
	.dbline 3147
; 	   else
; 	   	  volume8L = 0;
	clr R2
	sts _volume8L,R2
L1090:
	.dbline 3149
; 	   
; 	   volume9L = 0;
	clr R2
	sts _volume9L,R2
	.dbline 3150
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3152
; 	
; 	   if ((mix_channelsA_Rdata & 0x02) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,1
	rjmp L1092
	.dbline 3153
; 	   	  volume1R = mix_gainA_R[0];
	lds R2,_mix_gainA_R
	sts _volume1R,R2
	xjmp L1093
L1092:
	.dbline 3155
; 	   else
; 	   	  volume1R = 0;
	clr R2
	sts _volume1R,R2
L1093:
	.dbline 3157
; 	
; 	   if ((mix_channelsA_Rdata & 0x04) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,2
	rjmp L1094
	.dbline 3158
; 	   	  volume2R = mix_gainA_R[1];
	lds R2,_mix_gainA_R+1
	sts _volume2R,R2
	xjmp L1095
L1094:
	.dbline 3160
; 	   else
; 	   	  volume2R = 0;
	clr R2
	sts _volume2R,R2
L1095:
	.dbline 3162
; 	
; 	   if ((mix_channelsA_Rdata & 0x10) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,4
	rjmp L1097
	.dbline 3163
; 	   	  volume3R = mix_gainA_R[2];
	lds R2,_mix_gainA_R+2
	sts _volume3R,R2
	xjmp L1098
L1097:
	.dbline 3165
; 	   else
; 	   	  volume3R = 0;
	clr R2
	sts _volume3R,R2
L1098:
	.dbline 3167
; 	   
; 	   if ((mix_channelsA_Rdata & 0x40) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,6
	rjmp L1100
	.dbline 3168
; 	   	  volume4R = mix_gainA_R[3];
	lds R2,_mix_gainA_R+3
	sts _volume4R,R2
	xjmp L1101
L1100:
	.dbline 3170
; 	   else
; 	   	  volume4R = 0;
	clr R2
	sts _volume4R,R2
L1101:
	.dbline 3172
; 	   
; 	   if ((mix_channelsA_Rdata & 0x01) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,0
	rjmp L1103
	.dbline 3173
; 	   	  volume5R = mix_gainA_R[4];
	lds R2,_mix_gainA_R+4
	sts _volume5R,R2
	xjmp L1104
L1103:
	.dbline 3175
; 	   else
; 	   	  volume5R = 0;
	clr R2
	sts _volume5R,R2
L1104:
	.dbline 3177
; 	   
; 	   if ((mix_channelsA_Rdata & 0x08) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,3
	rjmp L1106
	.dbline 3178
; 	   	  volume6R = mix_gainA_R[5];
	lds R2,_mix_gainA_R+5
	sts _volume6R,R2
	xjmp L1107
L1106:
	.dbline 3180
; 	   else
; 	   	  volume6R = 0;
	clr R2
	sts _volume6R,R2
L1107:
	.dbline 3182
; 	   
; 	   if ((mix_channelsA_Rdata & 0x20) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,5
	rjmp L1109
	.dbline 3183
; 	   	  volume7R = mix_gainA_R[6];
	lds R2,_mix_gainA_R+6
	sts _volume7R,R2
	xjmp L1110
L1109:
	.dbline 3185
; 	   else
; 	   	  volume7R = 0;
	clr R2
	sts _volume7R,R2
L1110:
	.dbline 3187
; 	   
; 	   if ((mix_channelsA_Rdata & 0x80) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,7
	rjmp L1112
	.dbline 3188
; 	   	  volume8R = mix_gainA_R[7];
	lds R2,_mix_gainA_R+7
	sts _volume8R,R2
	xjmp L1113
L1112:
	.dbline 3190
; 	   else
; 	   	  volume8R = 0;
	clr R2
	sts _volume8R,R2
L1113:
	.dbline 3192
; 	   
; 	   volume9R = 0;
	clr R2
	sts _volume9R,R2
	.dbline 3193
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3195
; 	   
; 	   monitor_individual_channels = NO;
	sts _monitor_individual_channels,R2
	.dbline 3196
; 	   }
	xjmp L1066
L1067:
	.dbline 3198
; 	
; 	else{
	.dbline 3199
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3200
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3201
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3202
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3203
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3204
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3205
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3206
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3207
; 	   volume9L = volume_level;
	lds R2,_volume_level
	sts _volume9L,R2
	.dbline 3208
; 	   volume10L = 0;
	clr R2
	sts _volume10L,R2
	.dbline 3210
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3211
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3212
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3213
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3214
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3215
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3216
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3217
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3218
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3219
; 	   volume10R = volume_level;
	lds R2,_volume_level
	sts _volume10R,R2
	.dbline 3221
; 	
; 	   monitor_individual_channels = NO;
	clr R2
	sts _monitor_individual_channels,R2
	.dbline 3222
; 	   }
	.dbline 3223
; 	}
	xjmp L1066
L1065:
	.dbline 3225
; 	
;   else if (audio_monitor == chA){
	lds R24,_audio_monitor
	cpi R24,65
	breq X34
	xjmp L1115
X34:
	.dbline 3225
	.dbline 3226
;   	if ((mode == MODE1) || (mode == MODE4))
	lds R24,_mode
	cpi R24,1
	breq L1119
	cpi R24,4
	brne L1117
L1119:
	.dbline 3227
; 	   monitor_individual_channels = YES;  // MONITOR INDIVIDUAL CHANNELS FROM PRESETS 
	ldi R24,1
	sts _monitor_individual_channels,R24
L1117:
	.dbline 3230
; 	   							   	 	   // THROUGH MONITOR OUTS. TURN OFF AES OUTS
; 										   
;  	if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L1120
	.dbline 3230
	.dbline 3231
; 	   volume1L = volume_level;
	lds R2,_volume_level
	sts _volume1L,R2
	.dbline 3232
; 	   volume2L = 0;
	clr R2
	sts _volume2L,R2
	.dbline 3233
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3234
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3235
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3236
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3237
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3238
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3239
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3240
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3242
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3243
; 	   volume2R = volume_level;
	lds R2,_volume_level
	sts _volume2R,R2
	.dbline 3244
; 	   volume3R = 0;
	clr R2
	sts _volume3R,R2
	.dbline 3245
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3246
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3247
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3248
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3249
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3250
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3251
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3252
; 	   }
	xjmp L1116
L1120:
	.dbline 3253
; 	else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X35
	xjmp L1122
X35:
	.dbline 3253
	.dbline 3254
; 	   if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L1124
	.dbline 3254
	.dbline 3255
; 	   	  volume1L = volume_level;
	mov R2,R24
	sts _volume1L,R2
	.dbline 3256
; 	   	  volume2L = volume_level;
	sts _volume2L,R2
	.dbline 3257
; 		  }
	xjmp L1125
L1124:
	.dbline 3259
; 	   
; 	   else{
	.dbline 3260
; 	   	  volume1L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume1L,R24
	.dbline 3261
; 	   	  volume2L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume2L,R24
	.dbline 3262
; 		  }
L1125:
	.dbline 3264
; 	   
; 	   volume3L = 0;
	clr R2
	sts _volume3L,R2
	.dbline 3265
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3266
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3267
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3268
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3269
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3270
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3271
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3273
; 	
; 	   if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L1126
	.dbline 3273
	.dbline 3274
; 	   	  volume1R = volume_level;
	mov R2,R24
	sts _volume1R,R2
	.dbline 3275
; 	   	  volume2R = volume_level;
	sts _volume2R,R2
	.dbline 3276
; 		  }
	xjmp L1127
L1126:
	.dbline 3278
; 	   
; 	   else{
	.dbline 3279
; 	   	  volume1R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume1R,R24
	.dbline 3280
; 	   	  volume2R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume2R,R24
	.dbline 3281
; 		  }
L1127:
	.dbline 3283
; 		  
; 	   volume3R = 0;
	clr R2
	sts _volume3R,R2
	.dbline 3284
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3285
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3286
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3287
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3288
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3289
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3290
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3291
; 	   }
	xjmp L1116
L1122:
	.dbline 3292
; 	else if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L1128
	.dbline 3292
	.dbline 3293
; 	   volume1L = volume_level;
	lds R2,_volume_level
	sts _volume1L,R2
	.dbline 3294
; 	   volume2L = 0;
	clr R2
	sts _volume2L,R2
	.dbline 3295
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3296
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3297
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3298
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3299
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3300
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3301
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3302
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3304
; 	
; 	   volume1R = volume_level;
	lds R2,_volume_level
	sts _volume1R,R2
	.dbline 3305
; 	   volume2R = 0;
	clr R2
	sts _volume2R,R2
	.dbline 3306
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3307
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3308
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3309
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3310
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3311
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3312
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3313
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3314
; 	   }
	xjmp L1116
L1128:
	.dbline 3315
; 	else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	breq X36
	xjmp L1116
X36:
	.dbline 3315
	.dbline 3316
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3317
; 	   volume2L = volume_level;
	lds R2,_volume_level
	sts _volume2L,R2
	.dbline 3318
; 	   volume3L = 0;
	clr R2
	sts _volume3L,R2
	.dbline 3319
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3320
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3321
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3322
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3323
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3324
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3325
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3327
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3328
; 	   volume2R = volume_level;
	lds R2,_volume_level
	sts _volume2R,R2
	.dbline 3329
; 	   volume3R = 0;
	clr R2
	sts _volume3R,R2
	.dbline 3330
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3331
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3332
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3333
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3334
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3335
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3336
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3337
; 	   }
	.dbline 3338
; 	 }
	xjmp L1116
L1115:
	.dbline 3340
; 	
;   else if (audio_monitor == chB){
	lds R24,_audio_monitor
	cpi R24,66
	breq X37
	xjmp L1132
X37:
	.dbline 3340
	.dbline 3341
;  	if ((mode == MODE1) || (mode == MODE4))
	lds R24,_mode
	cpi R24,1
	breq L1136
	cpi R24,4
	brne L1134
L1136:
	.dbline 3342
; 	   monitor_individual_channels = YES;  // MONITOR INDIVIDUAL CHANNELS FROM PRESETS 
	ldi R24,1
	sts _monitor_individual_channels,R24
L1134:
	.dbline 3345
; 	   							   	 	   // THROUGH MONITOR OUTS. TURN OFF AES OUTS
; 	
; 	if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L1137
	.dbline 3345
	.dbline 3346
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3347
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3348
; 	   volume3L = volume_level;
	lds R2,_volume_level
	sts _volume3L,R2
	.dbline 3349
; 	   volume4L = 0;
	clr R2
	sts _volume4L,R2
	.dbline 3350
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3351
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3352
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3353
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3354
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3355
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3357
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3358
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3359
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3360
; 	   volume4R = volume_level;
	lds R2,_volume_level
	sts _volume4R,R2
	.dbline 3361
; 	   volume5R = 0;
	clr R2
	sts _volume5R,R2
	.dbline 3362
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3363
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3364
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3365
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3366
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3367
; 	   }
	xjmp L1133
L1137:
	.dbline 3368
; 	else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X38
	xjmp L1139
X38:
	.dbline 3368
	.dbline 3369
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3370
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3371
; 	   if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L1141
	.dbline 3371
	.dbline 3372
; 	   	  volume3L = volume_level;
	mov R2,R24
	sts _volume3L,R2
	.dbline 3373
; 	   	  volume4L = volume_level;
	sts _volume4L,R2
	.dbline 3374
; 		  }
	xjmp L1142
L1141:
	.dbline 3375
; 	   else{
	.dbline 3376
; 	   	  volume3L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume3L,R24
	.dbline 3377
; 	   	  volume4L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume4L,R24
	.dbline 3378
; 		  }
L1142:
	.dbline 3379
; 	   volume5L = 0;
	clr R2
	sts _volume5L,R2
	.dbline 3380
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3381
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3382
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3383
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3384
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3386
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3387
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3388
; 	   if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L1143
	.dbline 3388
	.dbline 3389
; 	   	  volume3R = volume_level;
	mov R2,R24
	sts _volume3R,R2
	.dbline 3390
; 	   	  volume4R = volume_level;
	sts _volume4R,R2
	.dbline 3391
; 		  }
	xjmp L1144
L1143:
	.dbline 3392
; 	   else{
	.dbline 3393
; 	   	  volume3R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume3R,R24
	.dbline 3394
; 	   	  volume4R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume4R,R24
	.dbline 3395
; 		  }
L1144:
	.dbline 3396
; 	   volume5R = 0;
	clr R2
	sts _volume5R,R2
	.dbline 3397
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3398
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3399
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3400
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3401
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3402
; 	   }
	xjmp L1133
L1139:
	.dbline 3403
; 	else if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L1145
	.dbline 3403
	.dbline 3404
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3405
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3406
; 	   volume3L = volume_level;
	lds R2,_volume_level
	sts _volume3L,R2
	.dbline 3407
; 	   volume4L = 0;
	clr R2
	sts _volume4L,R2
	.dbline 3408
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3409
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3410
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3411
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3412
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3413
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3415
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3416
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3417
; 	   volume3R = volume_level;
	lds R2,_volume_level
	sts _volume3R,R2
	.dbline 3418
; 	   volume4R = 0;
	clr R2
	sts _volume4R,R2
	.dbline 3419
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3420
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3421
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3422
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3423
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3424
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3425
; 	   }
	xjmp L1133
L1145:
	.dbline 3426
; 	else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	breq X39
	xjmp L1133
X39:
	.dbline 3426
	.dbline 3427
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3428
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3429
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3430
; 	   volume4L = volume_level;
	lds R2,_volume_level
	sts _volume4L,R2
	.dbline 3431
; 	   volume5L = 0;
	clr R2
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
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3440
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3441
; 	   volume4R = volume_level;
	lds R2,_volume_level
	sts _volume4R,R2
	.dbline 3442
; 	   volume5R = 0;
	clr R2
	sts _volume5R,R2
	.dbline 3443
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3444
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3445
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3446
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3447
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3448
; 	   }
	.dbline 3449
; 	}
	xjmp L1133
L1132:
	.dbline 3450
;   else if (audio_monitor == chC){
	lds R24,_audio_monitor
	cpi R24,67
	breq X40
	xjmp L1149
X40:
	.dbline 3450
	.dbline 3451
;  	if ((mode == MODE1) || (mode == MODE4))
	lds R24,_mode
	cpi R24,1
	breq L1153
	cpi R24,4
	brne L1151
L1153:
	.dbline 3452
; 	   monitor_individual_channels = YES;  // MONITOR INDIVIDUAL CHANNELS FROM PRESETS 
	ldi R24,1
	sts _monitor_individual_channels,R24
L1151:
	.dbline 3455
; 	   							   	 	   // THROUGH MONITOR OUTS. TURN OFF AES OUTS
; 	
; 	if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L1154
	.dbline 3455
	.dbline 3456
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3457
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3458
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3459
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3460
; 	   volume5L = volume_level;
	lds R2,_volume_level
	sts _volume5L,R2
	.dbline 3461
; 	   volume6L = 0;
	clr R2
	sts _volume6L,R2
	.dbline 3462
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3463
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3464
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3465
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3467
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3468
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3469
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3470
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3471
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3472
; 	   volume6R = volume_level;
	lds R2,_volume_level
	sts _volume6R,R2
	.dbline 3473
; 	   volume7R = 0;
	clr R2
	sts _volume7R,R2
	.dbline 3474
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3475
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3476
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3477
; 	   }
	xjmp L1150
L1154:
	.dbline 3478
; 	else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X41
	xjmp L1156
X41:
	.dbline 3478
	.dbline 3479
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3480
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3481
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3482
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3483
; 	   if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L1158
	.dbline 3483
	.dbline 3484
; 	   	  volume5L = volume_level;
	mov R2,R24
	sts _volume5L,R2
	.dbline 3485
; 	   	  volume6L = volume_level;
	sts _volume6L,R2
	.dbline 3486
; 		  }
	xjmp L1159
L1158:
	.dbline 3487
; 	   else{
	.dbline 3488
; 	   	  volume5L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume5L,R24
	.dbline 3489
; 	   	  volume6L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume6L,R24
	.dbline 3490
; 		  }
L1159:
	.dbline 3491
; 	   volume7L = 0;
	clr R2
	sts _volume7L,R2
	.dbline 3492
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3493
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3494
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3496
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3497
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3498
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3499
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3500
; 	   if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L1160
	.dbline 3500
	.dbline 3501
; 	   	  volume5R = volume_level;
	mov R2,R24
	sts _volume5R,R2
	.dbline 3502
; 	   	  volume6R = volume_level;
	sts _volume6R,R2
	.dbline 3503
; 		  }
	xjmp L1161
L1160:
	.dbline 3504
; 	   else{
	.dbline 3505
; 	      volume5R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume5R,R24
	.dbline 3506
; 	   	  volume6R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume6R,R24
	.dbline 3507
; 		  }
L1161:
	.dbline 3508
; 	   volume7R = 0;
	clr R2
	sts _volume7R,R2
	.dbline 3509
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3510
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3511
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3512
; 	   }
	xjmp L1150
L1156:
	.dbline 3513
; 	else if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L1162
	.dbline 3513
	.dbline 3514
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3515
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3516
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3517
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3518
; 	   volume5L = volume_level;
	lds R2,_volume_level
	sts _volume5L,R2
	.dbline 3519
; 	   volume6L = 0;
	clr R2
	sts _volume6L,R2
	.dbline 3520
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3521
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3522
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3523
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3525
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3526
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3527
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3528
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3529
; 	   volume5R = volume_level;
	lds R2,_volume_level
	sts _volume5R,R2
	.dbline 3530
; 	   volume6R = 0;
	clr R2
	sts _volume6R,R2
	.dbline 3531
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3532
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3533
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3534
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3535
; 	   }
	xjmp L1150
L1162:
	.dbline 3536
; 	else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	breq X42
	xjmp L1150
X42:
	.dbline 3536
	.dbline 3537
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3538
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3539
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3540
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3541
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3542
; 	   volume6L = volume_level;
	lds R2,_volume_level
	sts _volume6L,R2
	.dbline 3543
; 	   volume7L = 0;
	clr R2
	sts _volume7L,R2
	.dbline 3544
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3545
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3546
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3548
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3549
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3550
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3551
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3552
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3553
; 	   volume6R = volume_level;
	lds R2,_volume_level
	sts _volume6R,R2
	.dbline 3554
; 	   volume7R = 0;
	clr R2
	sts _volume7R,R2
	.dbline 3555
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3556
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3557
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3558
; 	   }
	.dbline 3559
;     }
	xjmp L1150
L1149:
	.dbline 3560
;   else if (audio_monitor == chD){
	lds R24,_audio_monitor
	cpi R24,68
	breq X43
	xjmp L1166
X43:
	.dbline 3560
	.dbline 3561
;  	if ((mode == MODE1) || (mode == MODE4))
	lds R24,_mode
	cpi R24,1
	breq L1170
	cpi R24,4
	brne L1168
L1170:
	.dbline 3562
; 	   monitor_individual_channels = YES;  // MONITOR INDIVIDUAL CHANNELS FROM PRESETS 
	ldi R24,1
	sts _monitor_individual_channels,R24
L1168:
	.dbline 3565
; 	   							   	 	   // THROUGH MONITOR OUTS. TURN OFF AES OUTS
; 	
; 	if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L1171
	.dbline 3565
	.dbline 3566
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3567
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3568
; 	   volume3L = 0;
	sts _volume3L,R2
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
; 	   volume7L = volume_level;
	lds R2,_volume_level
	sts _volume7L,R2
	.dbline 3573
; 	   volume8L = 0;
	clr R2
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
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3580
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3581
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3582
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3583
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3584
; 	   volume8R = volume_level;
	lds R2,_volume_level
	sts _volume8R,R2
	.dbline 3585
; 	   volume9R = 0;
	clr R2
	sts _volume9R,R2
	.dbline 3586
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3587
; 	   }
	xjmp L1172
L1171:
	.dbline 3588
; 	else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X44
	xjmp L1173
X44:
	.dbline 3588
	.dbline 3589
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3590
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3591
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3592
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3593
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3594
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3595
; 	   if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L1175
	.dbline 3595
	.dbline 3596
; 	   	  volume7L = volume_level;
	mov R2,R24
	sts _volume7L,R2
	.dbline 3597
; 	   	  volume8L = volume_level;
	sts _volume8L,R2
	.dbline 3598
; 		  }
	xjmp L1176
L1175:
	.dbline 3599
; 	   else{
	.dbline 3600
; 	   	  volume7L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume7L,R24
	.dbline 3601
; 	   	  volume8L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume8L,R24
	.dbline 3602
; 		  }
L1176:
	.dbline 3603
; 	   volume9L = 0;
	clr R2
	sts _volume9L,R2
	.dbline 3604
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3606
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3607
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3608
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3609
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3610
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3611
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3612
; 	   if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L1177
	.dbline 3612
	.dbline 3613
; 	   	  volume7R = volume_level;
	mov R2,R24
	sts _volume7R,R2
	.dbline 3614
; 	   	  volume8R = volume_level;
	sts _volume8R,R2
	.dbline 3615
; 		  }
	xjmp L1178
L1177:
	.dbline 3616
; 	   else{
	.dbline 3617
; 	   	  volume7R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume7R,R24
	.dbline 3618
; 	   	  volume8R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume8R,R24
	.dbline 3619
; 		  }
L1178:
	.dbline 3620
; 	   volume9R = 0;
	clr R2
	sts _volume9R,R2
	.dbline 3621
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3622
; 	   }
	xjmp L1174
L1173:
	.dbline 3623
; 	else if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L1179
	.dbline 3623
	.dbline 3624
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3625
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3626
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3627
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3628
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3629
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3630
; 	   volume7L = volume_level;
	lds R2,_volume_level
	sts _volume7L,R2
	.dbline 3631
; 	   volume8L = 0;
	clr R2
	sts _volume8L,R2
	.dbline 3632
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3633
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3635
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3636
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3637
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3638
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3639
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3640
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3641
; 	   volume7R = volume_level;
	lds R2,_volume_level
	sts _volume7R,R2
	.dbline 3642
; 	   volume8R = 0;
	clr R2
	sts _volume8R,R2
	.dbline 3643
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3644
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3645
; 	   }
	xjmp L1180
L1179:
	.dbline 3646
; 	else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L1181
	.dbline 3646
	.dbline 3647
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
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3652
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3653
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3654
; 	   volume8L = volume_level;
	lds R2,_volume_level
	sts _volume8L,R2
	.dbline 3655
; 	   volume9L = 0;
	clr R2
	sts _volume9L,R2
	.dbline 3656
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3658
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3659
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3660
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3661
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3662
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3663
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3664
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3665
; 	   volume8R = volume_level;
	lds R2,_volume_level
	sts _volume8R,R2
	.dbline 3666
; 	   volume9R = 0;
	clr R2
	sts _volume9R,R2
	.dbline 3667
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3668
; 	   }
L1181:
L1180:
L1174:
L1172:
	.dbline 3669
; 	 }
L1166:
L1150:
L1133:
L1116:
L1066:
	.dbline 3670
;   }
L862:
	.dbline 3673
; 
;  // input selector for CAT552
;  if (mode == MODE3){
	lds R24,_mode
	cpi R24,3
	brne L1183
	.dbline 3673
	.dbline 3675
;  	//if (input == NO1)				 
;  		 altera_audio_input = 0x01;
	ldi R24,1
	sts _altera_audio_input,R24
	.dbline 3682
;  	/*else if (input == NO2)
;   		 altera_audio_input = 0x02;
;  	else if (input == NO3)
;  		 altera_audio_input = 0x04;
;  	else if (input == NO4)
;  		 altera_audio_input = 0x08;*/
; 	}
	xjmp L1184
L1183:
	.dbline 3684
;  
;  else if (mode == MODE1){
	lds R24,_mode
	cpi R24,1
	brne L1185
	.dbline 3684
	.dbline 3685
;  	if (input == NO1)				 
	lds R24,_input
	cpi R24,49
	brne L1187
	.dbline 3686
;  	   altera_audio_input = 0x01;
	ldi R24,1
	sts _altera_audio_input,R24
	xjmp L1186
L1187:
	.dbline 3687
;  	else if (input == NO2)
	lds R24,_input
	cpi R24,50
	brne L1189
	.dbline 3688
;   	   altera_audio_input = 0x02;
	ldi R24,2
	sts _altera_audio_input,R24
	xjmp L1186
L1189:
	.dbline 3689
;  	else if (input == NO3)
	lds R24,_input
	cpi R24,51
	brne L1191
	.dbline 3690
;  	   altera_audio_input = 0x04;
	ldi R24,4
	sts _altera_audio_input,R24
	xjmp L1186
L1191:
	.dbline 3691
;  	else if (input == NO4)
	lds R24,_input
	cpi R24,52
	brne L1186
	.dbline 3692
;  	   altera_audio_input = 0x08;
	ldi R24,8
	sts _altera_audio_input,R24
	.dbline 3693
; 	}
	xjmp L1186
L1185:
	.dbline 3695
;  
;  else if (mode == MODE2){
	lds R24,_mode
	cpi R24,2
	brne L1195
	.dbline 3695
	.dbline 3696
;  	altera_audio_input = 0;
	clr R2
	sts _altera_audio_input,R2
	.dbline 3705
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
	.dbline 3706
; 	}
	xjmp L1196
L1195:
	.dbline 3708
;   
;   else if (mode == MODE4){
	lds R24,_mode
	cpi R24,4
	brne L1197
	.dbline 3708
	.dbline 3709
;  	if (input == NO4)
	lds R24,_input
	cpi R24,52
	brne L1199
	.dbline 3710
;  	   altera_audio_input = 0x08;
	ldi R24,8
	sts _altera_audio_input,R24
	xjmp L1200
L1199:
	.dbline 3711
; 	else{
	.dbline 3712
; 	   altera_audio_input = 0;
	clr R2
	sts _altera_audio_input,R2
	.dbline 3713
; 	   RAW_bitstream_format = 255;
	ldi R24,255
	sts _RAW_bitstream_format,R24
	.dbline 3714
; 	   }
L1200:
	.dbline 3715
; 	}
L1197:
L1196:
L1186:
L1184:
	.dbline 3718
; 	
;  // SRC bypass mode
;  if (mode == MODE3){
	lds R24,_mode
	cpi R24,3
	brne L1201
	.dbline 3718
	.dbline 3719
;  	bypass4 = 0;
	clr R2
	sts _bypass4,R2
	.dbline 3720
; 	bypass3 = 0;
	sts _bypass3,R2
	.dbline 3721
; 	bypass2 = 0;
	sts _bypass2,R2
	.dbline 3722
; 	bypass1 = 0x10;
	ldi R24,16
	sts _bypass1,R24
	.dbline 3723
; 	}
	xjmp L1202
L1201:
	.dbline 3725
;  
;  else if (mode == MODE2){
	lds R24,_mode
	cpi R24,2
	brne L1203
	.dbline 3725
	.dbline 3726
;  	bypass4 = 0;
	clr R2
	sts _bypass4,R2
	.dbline 3727
; 	bypass3 = 0;
	sts _bypass3,R2
	.dbline 3728
; 	bypass2 = 0;
	sts _bypass2,R2
	.dbline 3729
; 	bypass1 = 0;
	sts _bypass1,R2
	.dbline 3730
; 	}
	xjmp L1204
L1203:
	.dbline 3732
;  
;  else if (mode == MODE1){
	lds R24,_mode
	cpi R24,1
	brne L1205
	.dbline 3732
	.dbline 3733
;  	bypass4 = 0x80;
	ldi R24,128
	sts _bypass4,R24
	.dbline 3734
; 	bypass3 = 0x40;
	ldi R24,64
	sts _bypass3,R24
	.dbline 3735
; 	bypass2 = 0x20;
	ldi R24,32
	sts _bypass2,R24
	.dbline 3736
; 	bypass1 = 0x10;
	ldi R24,16
	sts _bypass1,R24
	.dbline 3737
; 	}
	xjmp L1206
L1205:
	.dbline 3739
;  
;  else if (mode == MODE4){
	lds R24,_mode
	cpi R24,4
	brne L1207
	.dbline 3739
	.dbline 3740
;  	bypass4 = 0x80;
	ldi R24,128
	sts _bypass4,R24
	.dbline 3741
; 	bypass3 = 0;
	clr R2
	sts _bypass3,R2
	.dbline 3742
; 	bypass2 = 0;
	sts _bypass2,R2
	.dbline 3743
; 	bypass1 = 0;
	sts _bypass1,R2
	.dbline 3744
; 	}
L1207:
L1206:
L1204:
L1202:
	.dbline 3747
; 	
;  // reference selector
;  if ((reference != INTERNAL) && (ref_lock_status == LOCKED))
	lds R2,_reference
	tst R2
	breq L1209
	lds R24,_ref_lock_status
	cpi R24,1
	brne L1209
	.dbline 3748
;     altera_reference_input = RMCK5;		// RMCK = 101
	ldi R24,4
	sts _altera_reference_input,R24
	xjmp L1210
L1209:
	.dbline 3750
;  else
;  	altera_reference_input = RMCK6;		// RMCK = 110
	ldi R24,5
	sts _altera_reference_input,R24
L1210:
	.dbline 3753
;   	
;  // Pro Logic enabled
;  if (PLEenable == YES)
	lds R24,_PLEenable
	cpi R24,1
	brne L1211
	.dbline 3754
;  	PLE = 0x08;
	ldi R24,8
	sts _PLE,R24
	xjmp L1212
L1211:
	.dbline 3756
;  else
;  	PLE = 0;
	clr R2
	sts _PLE,R2
L1212:
	.dbline 3759
;  
;  // Speaker on or off
;  if (speaker == OFF)
	lds R2,_speaker
	tst R2
	brne L1213
	.dbline 3760
;  	speakerON = 0;
	clr R2
	sts _speakerON,R2
	xjmp L1214
L1213:
	.dbline 3762
;  else
;  	speakerON = 0x10;
	ldi R24,16
	sts _speakerON,R24
L1214:
	.dbline 3765
;  
;  // Outputs variable or fixed
;  if (output == FIXED){
	lds R24,_output
	cpi R24,1
	brne L1215
	.dbline 3765
	.dbline 3766
;  	output1 = FIXED_OUTPUT_GAIN;
	ldi R24,61
	sts _output1,R24
	.dbline 3767
; 	output2 = FIXED_OUTPUT_GAIN;
	sts _output2,R24
	.dbline 3768
; 	output3 = FIXED_OUTPUT_GAIN;
	sts _output3,R24
	.dbline 3769
; 	output4 = FIXED_OUTPUT_GAIN;
	sts _output4,R24
	.dbline 3770
; 	}
	xjmp L1216
L1215:
	.dbline 3771
;  else if (output == VARIABLE){
	lds R2,_output
	tst R2
	brne L1217
	.dbline 3771
	.dbline 3772
;  	if (mode != MODE4){
	lds R24,_mode
	cpi R24,4
	breq L1219
	.dbline 3772
	.dbline 3773
; 	   output1 = volume_level;
	lds R2,_volume_level
	sts _output1,R2
	.dbline 3774
;  	   output2 = volume_level;
	sts _output2,R2
	.dbline 3775
;  	   output3 = volume_level;
	sts _output3,R2
	.dbline 3776
;  	   output4 = volume_level;
	sts _output4,R2
	.dbline 3777
; 	   }
	xjmp L1220
L1219:
	.dbline 3778
; 	else{
	.dbline 3779
; 	   output1 = ext_volume_level;
	lds R2,_ext_volume_level
	sts _output1,R2
	.dbline 3780
;  	   output2 = ext_volume_level;
	sts _output2,R2
	.dbline 3781
;  	   output3 = ext_volume_level;
	sts _output3,R2
	.dbline 3782
;  	   output4 = ext_volume_level;
	sts _output4,R2
	.dbline 3783
; 	   }
L1220:
	.dbline 3784
;  	}
L1217:
L1216:
	.dbline 3787
;  
;  // Voice Over enabled
;  if (mode == MODE3){
	lds R24,_mode
	cpi R24,3
	brne L1221
	.dbline 3787
	.dbline 3788
;   	if (voiceover == YES){
	lds R24,_voiceover
	cpi R24,1
	brne L1223
	.dbline 3788
	.dbline 3790
;  	   //VoiceoverEnable = FIXED_OUTPUT_GAIN;
; 	   VoiceoverEnable = output1;
	lds R2,_output1
	sts _VoiceoverEnable,R2
	.dbline 3791
; 	   swap = 0x80;
	ldi R24,128
	sts _swap,R24
	.dbline 3793
; 	   //DimEnable = FIXED_DIM_GAIN;			//-20 right now
; 	   DimEnable = dim;			
	lds R2,_dim
	sts _DimEnable,R2
	.dbline 3794
; 	   }
	xjmp L1222
L1223:
	.dbline 3795
;  	else{		   				//voiceover disable
	.dbline 3796
;  	   VoiceoverEnable = 0;
	clr R2
	sts _VoiceoverEnable,R2
	.dbline 3797
; 	   swap = 0x80;
	ldi R24,128
	sts _swap,R24
	.dbline 3798
; 	   DimEnable = UNITY_DIM_GAIN;
	ldi R24,61
	sts _DimEnable,R24
	.dbline 3799
; 	   }
	.dbline 3800
; 	}
	xjmp L1222
L1221:
	.dbline 3801
;  else{ 			   				//voiceover disable
	.dbline 3802
;  	VoiceoverEnable = 0;
	clr R2
	sts _VoiceoverEnable,R2
	.dbline 3803
; 	swap = 0;
	sts _swap,R2
	.dbline 3804
; 	DimEnable = UNITY_DIM_GAIN;
	ldi R24,61
	sts _DimEnable,R24
	.dbline 3805
; 	}
L1222:
	.dbline 3808
; 	  
;  // monitor output selector, either L/R output or Speaker output
;  if (monitor_output == SPEAKER)
	lds R24,_monitor_output
	cpi R24,1
	brne L1225
	.dbline 3809
;  	monitor_select = 0x80;		// allow presets speaker selects to be routed to monitor outputs
	ldi R24,128
	sts _monitor_select,R24
	xjmp L1226
L1225:
	.dbline 3811
;  else
;  	monitor_select = 0;
	clr R2
	sts _monitor_select,R2
L1226:
	.dbline 3814
; 			
;  // source type selector for AES inputs
;  if (mode == MODE1){
	lds R24,_mode
	cpi R24,1
	breq X45
	xjmp L1227
X45:
	.dbline 3814
	.dbline 3815
;  	CS8416_write4(0x01,0x14); // send to address 1
	ldi R18,20
	ldi R16,1
	xcall _CS8416_write4
	.dbline 3816
; 	if (monitor_individual_channels == YES){
	lds R24,_monitor_individual_channels
	cpi R24,1
	brne L1229
	.dbline 3816
	.dbline 3817
; 	   monitor_select = 0x80;	// allow presets speaker selects to be routed to monitor outputs
	ldi R24,128
	sts _monitor_select,R24
	.dbline 3818
; 	   output1 = 0;
	clr R2
	sts _output1,R2
	.dbline 3819
;  	   output2 = 0;
	sts _output2,R2
	.dbline 3820
;  	   output3 = 0;
	sts _output3,R2
	.dbline 3821
;  	   output4 = 0;
	sts _output4,R2
	.dbline 3822
;  	   }
L1229:
	.dbline 3823
; 	if (input_type == AES75){
	lds R24,_input_type
	cpi R24,1
	brne L1231
	.dbline 3823
	.dbline 3824
;  	   altera_aes4_input = 0x0E;
	ldi R24,14
	sts _altera_aes4_input,R24
	.dbline 3825
; 	   altera_aes3_input_MSB = 0x01;
	ldi R24,1
	sts _altera_aes3_input_MSB,R24
	.dbline 3826
; 	   altera_aes3_input_LSB = 0x80;
	ldi R24,128
	sts _altera_aes3_input_LSB,R24
	.dbline 3827
; 	   altera_aes2_input = 0x28;
	ldi R24,40
	sts _altera_aes2_input,R24
	.dbline 3828
; 	   altera_aes1_input = 0x04;
	ldi R24,4
	sts _altera_aes1_input,R24
	.dbline 3829
; 	   demuxselect = 0;
	clr R2
	sts _demuxselect,R2
	.dbline 3830
; 	   demux12select = 0;
	sts _demux12select,R2
	.dbline 3831
; 	   }
	xjmp L1228
L1231:
	.dbline 3832
;     else if (input_type == AES110){
	lds R24,_input_type
	cpi R24,2
	brne L1233
	.dbline 3832
	.dbline 3833
;  	   altera_aes4_input = 0x06;
	ldi R24,6
	sts _altera_aes4_input,R24
	.dbline 3834
; 	   altera_aes3_input_MSB = 0x00;
	clr R2
	sts _altera_aes3_input_MSB,R2
	.dbline 3835
; 	   altera_aes3_input_LSB = 0x80;
	ldi R24,128
	sts _altera_aes3_input_LSB,R24
	.dbline 3836
; 	   altera_aes2_input = 0x08;
	ldi R24,8
	sts _altera_aes2_input,R24
	.dbline 3837
; 	   altera_aes1_input = 0x00;
	sts _altera_aes1_input,R2
	.dbline 3838
; 	   demuxselect = 0;
	sts _demuxselect,R2
	.dbline 3839
; 	   demux12select = 0;
	sts _demux12select,R2
	.dbline 3840
; 	   }
	xjmp L1228
L1233:
	.dbline 3841
;     else if (input_type == SDI12){
	lds R24,_input_type
	cpi R24,3
	brne L1235
	.dbline 3841
	.dbline 3842
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 3843
; 	   demux12select = 0x40;
	ldi R24,64
	sts _demux12select,R24
	.dbline 3859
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
	xjmp L1228
L1235:
	.dbline 3860
;     else if (input_type == SDI34){
	lds R24,_input_type
	cpi R24,4
	breq X46
	xjmp L1228
X46:
	.dbline 3860
	.dbline 3861
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 3862
; 	   demux12select = 0x40;
	ldi R24,64
	sts _demux12select,R24
	.dbline 3878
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
	.dbline 3879
; 	}
	xjmp L1228
L1227:
	.dbline 3880
;   else if (mode == MODE4){
	lds R24,_mode
	cpi R24,4
	breq X47
	xjmp L1239
X47:
	.dbline 3880
	.dbline 3881
;  	if (monitor_individual_channels == YES){
	lds R24,_monitor_individual_channels
	cpi R24,1
	brne L1241
	.dbline 3881
	.dbline 3882
; 	   monitor_select = 0x80;	// allow presets speaker selects to be routed to monitor outputs
	ldi R24,128
	sts _monitor_select,R24
	.dbline 3883
; 	   output1 = 0;
	clr R2
	sts _output1,R2
	.dbline 3884
;  	   output2 = 0;
	sts _output2,R2
	.dbline 3885
;  	   output3 = 0;
	sts _output3,R2
	.dbline 3886
;  	   output4 = 0;
	sts _output4,R2
	.dbline 3887
;  	   }
L1241:
	.dbline 3888
; 	if (input_type == AES75){
	lds R24,_input_type
	cpi R24,1
	brne L1243
	.dbline 3888
	.dbline 3889
;  	   if (input == NO4){
	lds R24,_input
	cpi R24,52
	brne L1245
	.dbline 3889
	.dbline 3891
; 	   	  //CS8416_write4(0x04,0x80); // normal operation of CS8416 RUN=1
;  		  CS8416_write4(0x01,0x14); // send to address 1
	ldi R18,20
	ldi R16,1
	xcall _CS8416_write4
	.dbline 3892
;  		  }
	xjmp L1246
L1245:
	.dbline 3893
; 	   else{
	.dbline 3894
; 	   	  CS8416_write4(0x01,0x54); // send to address 1
	ldi R18,84
	ldi R16,1
	xcall _CS8416_write4
	.dbline 3896
;  		  //CS8416_write4(0x04,0x87); // normal operation of CS8416 RUN=1
;  		  }
L1246:
	.dbline 3898
; 
; 	   altera_aes4_input = 0x0E;
	ldi R24,14
	sts _altera_aes4_input,R24
	.dbline 3899
; 	   altera_aes3_input_MSB = 0x01;
	ldi R24,1
	sts _altera_aes3_input_MSB,R24
	.dbline 3900
; 	   altera_aes3_input_LSB = 0x80;
	ldi R24,128
	sts _altera_aes3_input_LSB,R24
	.dbline 3901
; 	   altera_aes2_input = 0x28;
	ldi R24,40
	sts _altera_aes2_input,R24
	.dbline 3902
; 	   altera_aes1_input = 0x04;
	ldi R24,4
	sts _altera_aes1_input,R24
	.dbline 3903
; 	   demuxselect = 0;
	clr R2
	sts _demuxselect,R2
	.dbline 3904
; 	   }
	xjmp L1240
L1243:
	.dbline 3905
;     else if (input_type == AES110){
	lds R24,_input_type
	cpi R24,2
	brne L1247
	.dbline 3905
	.dbline 3906
;  	   if (input == NO4){
	lds R24,_input
	cpi R24,52
	brne L1249
	.dbline 3906
	.dbline 3908
; 	   	  //CS8416_write4(0x04,0x80); // normal operation of CS8416 RUN=1
;  		  CS8416_write4(0x01,0x14); // send to address 1
	ldi R18,20
	ldi R16,1
	xcall _CS8416_write4
	.dbline 3909
;  		  }
	xjmp L1250
L1249:
	.dbline 3910
; 	   else{
	.dbline 3911
; 	   	  CS8416_write4(0x01,0x54); // send to address 1
	ldi R18,84
	ldi R16,1
	xcall _CS8416_write4
	.dbline 3913
;  		  //CS8416_write4(0x04,0x87); // normal operation of CS8416 RUN=1
;  		  }
L1250:
	.dbline 3915
; 	 
; 	   altera_aes4_input = 0x06;
	ldi R24,6
	sts _altera_aes4_input,R24
	.dbline 3916
; 	   altera_aes3_input_MSB = 0x00;
	clr R2
	sts _altera_aes3_input_MSB,R2
	.dbline 3917
; 	   altera_aes3_input_LSB = 0x80;
	ldi R24,128
	sts _altera_aes3_input_LSB,R24
	.dbline 3918
; 	   altera_aes2_input = 0x08;
	ldi R24,8
	sts _altera_aes2_input,R24
	.dbline 3919
; 	   altera_aes1_input = 0x00;
	sts _altera_aes1_input,R2
	.dbline 3920
; 	   demuxselect = 0;
	sts _demuxselect,R2
	.dbline 3921
; 	   demux12select = 0;
	sts _demux12select,R2
	.dbline 3922
; 	   }
	xjmp L1240
L1247:
	.dbline 3923
;     else if (input_type == SDI12){
	lds R24,_input_type
	cpi R24,3
	brne L1251
	.dbline 3923
	.dbline 3924
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 3925
; 	   demux12select = 0x40;
	ldi R24,64
	sts _demux12select,R24
	.dbline 3941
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
	xjmp L1240
L1251:
	.dbline 3942
;     else if (input_type == SDI34){
	lds R24,_input_type
	cpi R24,4
	breq X48
	xjmp L1240
X48:
	.dbline 3942
	.dbline 3943
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 3944
; 	   demux12select = 0x40;
	ldi R24,64
	sts _demux12select,R24
	.dbline 3960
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
	.dbline 3961
; 	}
	xjmp L1240
L1239:
	.dbline 3962
;   else{
	.dbline 3963
;  	CS8416_write4(0x01,0x14); // send to address 1
	ldi R18,20
	ldi R16,1
	xcall _CS8416_write4
	.dbline 3964
; 	if (input_type == AES75){
	lds R24,_input_type
	cpi R24,1
	brne L1255
	.dbline 3964
	.dbline 3965
;  	   altera_aes4_input = 0x0E;
	ldi R24,14
	sts _altera_aes4_input,R24
	.dbline 3966
; 	   altera_aes3_input_MSB = 0x01;
	ldi R24,1
	sts _altera_aes3_input_MSB,R24
	.dbline 3967
; 	   altera_aes3_input_LSB = 0x80;
	ldi R24,128
	sts _altera_aes3_input_LSB,R24
	.dbline 3968
; 	   altera_aes2_input = 0x28;
	ldi R24,40
	sts _altera_aes2_input,R24
	.dbline 3969
; 	   altera_aes1_input = 0x04;
	ldi R24,4
	sts _altera_aes1_input,R24
	.dbline 3970
; 	   demuxselect = 0;
	clr R2
	sts _demuxselect,R2
	.dbline 3971
; 	   demux12select = 0;
	sts _demux12select,R2
	.dbline 3972
; 	   }
	xjmp L1256
L1255:
	.dbline 3973
;     else if (input_type == AES110){
	lds R24,_input_type
	cpi R24,2
	brne L1257
	.dbline 3973
	.dbline 3974
;  	   altera_aes4_input = 0x06;
	ldi R24,6
	sts _altera_aes4_input,R24
	.dbline 3975
; 	   altera_aes3_input_MSB = 0x00;
	clr R2
	sts _altera_aes3_input_MSB,R2
	.dbline 3976
; 	   altera_aes3_input_LSB = 0x80;
	ldi R24,128
	sts _altera_aes3_input_LSB,R24
	.dbline 3977
; 	   altera_aes2_input = 0x08;
	ldi R24,8
	sts _altera_aes2_input,R24
	.dbline 3978
; 	   altera_aes1_input = 0x00;
	sts _altera_aes1_input,R2
	.dbline 3979
; 	   demuxselect = 0;
	sts _demuxselect,R2
	.dbline 3980
; 	   demux12select = 0;
	sts _demux12select,R2
	.dbline 3981
; 	   }
	xjmp L1258
L1257:
	.dbline 3982
;     else if (input_type == SDI12){
	lds R24,_input_type
	cpi R24,3
	brne L1259
	.dbline 3982
	.dbline 3983
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 3984
; 	   demux12select = 0x40;
	ldi R24,64
	sts _demux12select,R24
	.dbline 3999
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
	xjmp L1260
L1259:
	.dbline 4000
;     else if (input_type == SDI34){
	lds R24,_input_type
	cpi R24,4
	brne L1261
	.dbline 4000
	.dbline 4001
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 4002
; 	   demux12select = 0x40;
	ldi R24,64
	sts _demux12select,R24
	.dbline 4017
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
L1261:
L1260:
L1258:
L1256:
	.dbline 4018
; 	}  
L1240:
L1228:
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
	.dbline 4025
; }
; /*****************************************************************/
; // This is a multi byte write routine to the ALTERA that also reads
; // data at the same time from the ALTERA.
; 
; void ALTERA_read_write(void)
; {
	.dbline 4026
;  unsigned char index = 0;
	clr R20
	.dbline 4028
;  
;  ALTERA_FSYNCH_HIGH;
	sbi 0x15,7
	xjmp L1265
L1264:
	.dbline 4030
	.dbline 4031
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
	.dbline 4032
	inc R20
	.dbline 4033
L1265:
	.dbline 4030
;  
;  while (index < ALTERA_BUFFER){
	cpi R20,80
	brlo L1264
	.dbline -2
L1263:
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
	.dbline 4042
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
	.dbline 4043
;  unsigned char i, data_in = 0;
	clr R22
	.dbline 4045
;  
;  ALTERA_CLOCK_LOW;		  	  	  // have clock low
	cbi 0x15,6
	.dbline 4047
;  
;  for (i = 0; i < BIT_COUNTER; i++) 	  //BIT COUNTER = 8
	clr R20
	xjmp L1271
L1268:
	.dbline 4048
;  {
	.dbline 4049
;   if ((data_out & 0x80) == 0)
	sbrc R16,7
	rjmp L1272
	.dbline 4050
;   	 ALTERA_WRITE_LOW;		   	  // send 0 for data
	cbi 0x15,5
	xjmp L1273
L1272:
	.dbline 4052
;   else
;   	 ALTERA_WRITE_HIGH;			  // send 1 for data
	sbi 0x15,5
L1273:
	.dbline 4054
;   
;   data_out = data_out << 1;	 	  // left shift 1 place
	lsl R16
	.dbline 4056
;   
;   ALTERA_CLOCK_HIGH;
	sbi 0x15,6
	.dbline 4058
;   
;   data_in = data_in << 1;	 	  // left shift 1 place
	lsl R22
	.dbline 4060
;   
;   if ((DATA_READ) != 0)
	sbis 0x13,4
	rjmp L1274
	.dbline 4061
;   	 data_in |= 0x01;  	 		  // received 1 for data
	ori R22,1
	xjmp L1275
L1274:
	.dbline 4063
;   else
;   	 data_in &= ~0x01;			  // received 0 for data
	andi R22,254
L1275:
	.dbline 4065
	cbi 0x15,6
	.dbline 4067
	cbi 0x15,7
	.dbline 4069
L1269:
	.dbline 4047
	inc R20
L1271:
	.dbline 4047
	cpi R20,8
	brlo L1268
	.dbline 4071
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
L1267:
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
	.dbline 4078
; }
; /******** THIS IS THE END OF THE ALTERA SUBROUTINES *************/
; /****************************************************************/
; /*  This is the section for the SPI								*/
; /****************************************************************/
; void SPI_translation(void)
; {
	.dbline 4079
;  if (buffer_full == YES){
	lds R24,_buffer_full
	cpi R24,1
	breq X49
	xjmp L1277
X49:
	.dbline 4079
	.dbline 4080
;  	SPI_disable();
	xcall _SPI_disable
	.dbline 4082
; 	
; 	RAW_bitstream_format = BITSTREAM_FORMAT_MASK & SPI_data_buffer[0];
	lds R24,_SPI_data_buffer
	andi R24,112
	sts _RAW_bitstream_format,R24
	.dbline 4083
; 	RAW_dolby_frame_rate = DOLBY_FRAME_RATE_MASK & SPI_data_buffer[0];
	lds R24,_SPI_data_buffer
	andi R24,7
	sts _RAW_dolby_frame_rate,R24
	.dbline 4084
; 	RAW_program_configuration = PROGRAM_CONFIGURATION_MASK & SPI_data_buffer[3];
	lds R24,_SPI_data_buffer+3
	andi R24,63
	sts _RAW_program_configuration,R24
	.dbline 4085
; 	RAW_dolby_digital_data_rate = DOLBY_DATA_RATE_MASK & SPI_data_buffer[29];
	lds R24,_SPI_data_buffer+29
	andi R24,31
	sts _RAW_dolby_digital_data_rate,R24
	.dbline 4086
; 	RAW_DD_program_configuration = PROGRAM_DD_CONFIGURATION_MASK & SPI_data_buffer[13];
	lds R24,_SPI_data_buffer+13
	andi R24,224
	sts _RAW_DD_program_configuration,R24
	.dbline 4087
; 	RAW_LFE_configuration = PROGRAM_LFE_MASK & SPI_data_buffer[12];
	lds R24,_SPI_data_buffer+12
	andi R24,128
	sts _RAW_LFE_configuration,R24
	.dbline 4088
; 	RAW_dolby_samplerate = SAMPLERATE_MASK & SPI_data_buffer[3];
	lds R24,_SPI_data_buffer+3
	andi R24,192
	sts _RAW_dolby_samplerate,R24
	.dbline 4090
; 	
; 	if (ProgramNumber == NO1){
	lds R24,_ProgramNumber
	cpi R24,49
	breq X50
	xjmp L1284
X50:
	.dbline 4090
	.dbline 4091
; 	   RAW_DD_dialogue_normalization1 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[13];
	lds R24,_SPI_data_buffer+13
	andi R24,31
	sts _RAW_DD_dialogue_normalization1,R24
	.dbline 4092
; 	   RAW_dolby_bitstream_mode1 = BITSTREAM_MODE_MASK & SPI_data_buffer[12];
	lds R24,_SPI_data_buffer+12
	andi R24,112
	sts _RAW_dolby_bitstream_mode1,R24
	.dbline 4093
; 	   RAW_center_mixlevel1 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[12];
	lds R24,_SPI_data_buffer+12
	andi R24,12
	sts _RAW_center_mixlevel1,R24
	.dbline 4094
; 	   RAW_surround_mixlevel1 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[12];
	lds R24,_SPI_data_buffer+12
	andi R24,3
	sts _RAW_surround_mixlevel1,R24
	.dbline 4095
; 	   RAW_rf_overmodulation1 = RF_OVERMODULATION_MASK & SPI_data_buffer[29];
	lds R24,_SPI_data_buffer+29
	andi R24,128
	sts _RAW_rf_overmodulation1,R24
	.dbline 4096
; 	   RAW_dolby_surround_mode1 = SURROUND_MODE_MASK & SPI_data_buffer[29];
	lds R24,_SPI_data_buffer+29
	andi R24,64
	sts _RAW_dolby_surround_mode1,R24
	.dbline 4098
; 	   
; 	   RAW_begin_gain1_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[92];
	lds R24,_SPI_data_buffer+92
	andi R24,255
	sts _RAW_begin_gain1_1,R24
	.dbline 4099
; 	   RAW_begin_gain1_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[93];
	lds R24,_SPI_data_buffer+93
	andi R24,3
	sts _RAW_begin_gain1_2,R24
	.dbline 4101
; 	   
; 	   RAW_end_gain1_1 = END_GAIN_MASK1 & SPI_data_buffer[110];
	lds R24,_SPI_data_buffer+110
	andi R24,255
	sts _RAW_end_gain1_1,R24
	.dbline 4102
; 	   RAW_end_gain1_2 = END_GAIN_MASK2 & SPI_data_buffer[111];
	lds R24,_SPI_data_buffer+111
	andi R24,3
	sts _RAW_end_gain1_2,R24
	.dbline 4104
; 	   
; 	   RAW_audio_production_info1 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[28];
	lds R24,_SPI_data_buffer+28
	andi R24,1
	sts _RAW_audio_production_info1,R24
	.dbline 4105
; 	   RAW_extra_bitstream_mode1_1 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[44];
	lds R24,_SPI_data_buffer+44
	andi R24,128
	sts _RAW_extra_bitstream_mode1_1,R24
	.dbline 4106
; 	   RAW_extra_bitstream_mode2_1 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[60];
	lds R24,_SPI_data_buffer+60
	andi R24,128
	sts _RAW_extra_bitstream_mode2_1,R24
	.dbline 4108
; 	   
; 	   RAW_original_bitstream1 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[61];
	lds R24,_SPI_data_buffer+61
	andi R24,64
	sts _RAW_original_bitstream1,R24
	.dbline 4109
; 	   RAW_copyright1 = COPYRIGHT_MASK & SPI_data_buffer[61];
	lds R24,_SPI_data_buffer+61
	andi R24,32
	sts _RAW_copyright1,R24
	.dbline 4110
; 	   RAW_DC_highpass_filter1 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[61];
	lds R24,_SPI_data_buffer+61
	andi R24,16
	sts _RAW_DC_highpass_filter1,R24
	.dbline 4111
; 	   RAW_bandwidth_lowpass_filter1 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[61];
	lds R24,_SPI_data_buffer+61
	andi R24,8
	sts _RAW_bandwidth_lowpass_filter1,R24
	.dbline 4112
; 	   RAW_LFE_lowpass_filter1 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[61];
	lds R24,_SPI_data_buffer+61
	andi R24,4
	sts _RAW_LFE_lowpass_filter1,R24
	.dbline 4113
; 	   RAW_surround_3db_attn1 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[61];
	lds R24,_SPI_data_buffer+61
	andi R24,2
	sts _RAW_surround_3db_attn1,R24
	.dbline 4114
; 	   RAW_surround_90_phase_shift1 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[61];
	lds R24,_SPI_data_buffer+61
	andi R24,1
	sts _RAW_surround_90_phase_shift1,R24
	.dbline 4116
; 		  
; 	   if (RAW_extra_bitstream_mode1_1 != 0){
	lds R2,_RAW_extra_bitstream_mode1_1
	tst R2
	breq L1306
	.dbline 4116
	.dbline 4118
; 	   	  // bitstream #1 information
; 		  RAW_DD_lt_rt_surround_mix1 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[44];
	lds R24,_SPI_data_buffer+44
	andi R24,56
	sts _RAW_DD_lt_rt_surround_mix1,R24
	.dbline 4119
; 	   	  RAW_DD_lt_rt_center_mix1 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[44];
	lds R24,_SPI_data_buffer+44
	andi R24,7
	sts _RAW_DD_lt_rt_center_mix1,R24
	.dbline 4120
; 	   	  RAW_DD_stereo_downmix1 = STEREO_DOWNMIX_MASK & SPI_data_buffer[45];
	lds R24,_SPI_data_buffer+45
	andi R24,192
	sts _RAW_DD_stereo_downmix1,R24
	.dbline 4121
; 	   	  RAW_DD_lo_ro_center_mix1 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[45];
	lds R24,_SPI_data_buffer+45
	andi R24,7
	sts _RAW_DD_lo_ro_center_mix1,R24
	.dbline 4122
; 	   	  RAW_DD_lo_ro_surround_mix1 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[45];
	lds R24,_SPI_data_buffer+45
	andi R24,56
	sts _RAW_DD_lo_ro_surround_mix1,R24
	.dbline 4123
; 	   	  }
L1306:
	.dbline 4124
; 	   if (RAW_extra_bitstream_mode2_1 != 0){
	lds R2,_RAW_extra_bitstream_mode2_1
	tst R2
	breq L1313
	.dbline 4124
	.dbline 4126
; 	   	  // bitstream #2 information
; 		  RAW_dolby_surround_ex1 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[60];
	lds R24,_SPI_data_buffer+60
	andi R24,96
	sts _RAW_dolby_surround_ex1,R24
	.dbline 4127
; 	   	  RAW_dolby_headphone1 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[60];
	lds R24,_SPI_data_buffer+60
	andi R24,24
	sts _RAW_dolby_headphone1,R24
	.dbline 4128
; 	   	  RAW_ad_converter1 = AD_CONVERTER_MASK & SPI_data_buffer[60];
	lds R24,_SPI_data_buffer+60
	andi R24,4
	sts _RAW_ad_converter1,R24
	.dbline 4129
; 	   	  RAW_dynamic_range_gain_exist1 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[60];
	lds R24,_SPI_data_buffer+60
	andi R24,2
	sts _RAW_dynamic_range_gain_exist1,R24
	.dbline 4130
; 	   	  RAW_compression_gain_exist1 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[60];
	lds R24,_SPI_data_buffer+60
	andi R24,1
	sts _RAW_compression_gain_exist1,R24
	.dbline 4131
; 	   	  RAW_dynamic_range_gain1 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[77];
	lds R24,_SPI_data_buffer+77
	andi R24,255
	sts _RAW_dynamic_range_gain1,R24
	.dbline 4132
; 	   	  RAW_compression_gain1 = COMPRESSION_GAIN_MASK & SPI_data_buffer[76];
	lds R24,_SPI_data_buffer+76
	andi R24,255
	sts _RAW_compression_gain1,R24
	.dbline 4133
; 	   	  }
L1313:
	.dbline 4134
; 	   if (RAW_audio_production_info1 != 0){
	lds R2,_RAW_audio_production_info1
	tst R2
	breq L1322
	.dbline 4134
	.dbline 4136
; 	   	  // audio production information
; 		  RAW_DD_mix_level1 = MIX_LEVEL_MASK & SPI_data_buffer[28];
	lds R24,_SPI_data_buffer+28
	andi R24,62
	sts _RAW_DD_mix_level1,R24
	.dbline 4137
; 	   	  RAW_DD_room_type1 = ROOM_TYPE_MASK & SPI_data_buffer[28];
	lds R24,_SPI_data_buffer+28
	andi R24,192
	sts _RAW_DD_room_type1,R24
	.dbline 4138
; 		  }
L1322:
	.dbline 4139
; 	   }
L1284:
	.dbline 4140
; 	if (ProgramNumber == NO2){
	lds R24,_ProgramNumber
	cpi R24,50
	breq X51
	xjmp L1326
X51:
	.dbline 4140
	.dbline 4141
; 	   RAW_DD_dialogue_normalization2 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[15];
	lds R24,_SPI_data_buffer+15
	andi R24,31
	sts _RAW_DD_dialogue_normalization2,R24
	.dbline 4142
; 	   RAW_dolby_bitstream_mode2 = BITSTREAM_MODE_MASK & SPI_data_buffer[14];
	lds R24,_SPI_data_buffer+14
	andi R24,112
	sts _RAW_dolby_bitstream_mode2,R24
	.dbline 4143
; 	   RAW_center_mixlevel2 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[14];
	lds R24,_SPI_data_buffer+14
	andi R24,12
	sts _RAW_center_mixlevel2,R24
	.dbline 4144
; 	   RAW_surround_mixlevel2 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[14];
	lds R24,_SPI_data_buffer+14
	andi R24,3
	sts _RAW_surround_mixlevel2,R24
	.dbline 4145
; 	   RAW_rf_overmodulation2 = RF_OVERMODULATION_MASK & SPI_data_buffer[31];
	lds R24,_SPI_data_buffer+31
	andi R24,128
	sts _RAW_rf_overmodulation2,R24
	.dbline 4146
; 	   RAW_dolby_surround_mode2 = SURROUND_MODE_MASK & SPI_data_buffer[31];
	lds R24,_SPI_data_buffer+31
	andi R24,64
	sts _RAW_dolby_surround_mode2,R24
	.dbline 4148
; 	   	   
; 	   RAW_begin_gain2_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[94];
	lds R24,_SPI_data_buffer+94
	andi R24,255
	sts _RAW_begin_gain2_1,R24
	.dbline 4149
; 	   RAW_begin_gain2_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[95];
	lds R24,_SPI_data_buffer+95
	andi R24,3
	sts _RAW_begin_gain2_2,R24
	.dbline 4151
; 	   
; 	   RAW_end_gain2_1 = END_GAIN_MASK1 & SPI_data_buffer[112];
	lds R24,_SPI_data_buffer+112
	andi R24,255
	sts _RAW_end_gain2_1,R24
	.dbline 4152
; 	   RAW_end_gain2_2 = END_GAIN_MASK2 & SPI_data_buffer[113];
	lds R24,_SPI_data_buffer+113
	andi R24,3
	sts _RAW_end_gain2_2,R24
	.dbline 4154
; 	   
; 	   RAW_audio_production_info2 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[30];
	lds R24,_SPI_data_buffer+30
	andi R24,1
	sts _RAW_audio_production_info2,R24
	.dbline 4155
; 	   RAW_extra_bitstream_mode1_2 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[46];
	lds R24,_SPI_data_buffer+46
	andi R24,128
	sts _RAW_extra_bitstream_mode1_2,R24
	.dbline 4156
; 	   RAW_extra_bitstream_mode2_2 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[62];
	lds R24,_SPI_data_buffer+62
	andi R24,128
	sts _RAW_extra_bitstream_mode2_2,R24
	.dbline 4158
; 	   
; 	   RAW_original_bitstream2 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[63];
	lds R24,_SPI_data_buffer+63
	andi R24,64
	sts _RAW_original_bitstream2,R24
	.dbline 4159
;    	   RAW_copyright2 = COPYRIGHT_MASK & SPI_data_buffer[63];
	lds R24,_SPI_data_buffer+63
	andi R24,32
	sts _RAW_copyright2,R24
	.dbline 4160
; 	   RAW_DC_highpass_filter2 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[63];
	lds R24,_SPI_data_buffer+63
	andi R24,16
	sts _RAW_DC_highpass_filter2,R24
	.dbline 4161
; 	   RAW_bandwidth_lowpass_filter2 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[63];
	lds R24,_SPI_data_buffer+63
	andi R24,8
	sts _RAW_bandwidth_lowpass_filter2,R24
	.dbline 4162
; 	   RAW_LFE_lowpass_filter2 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[63];
	lds R24,_SPI_data_buffer+63
	andi R24,4
	sts _RAW_LFE_lowpass_filter2,R24
	.dbline 4163
; 	   RAW_surround_3db_attn2 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[63];
	lds R24,_SPI_data_buffer+63
	andi R24,2
	sts _RAW_surround_3db_attn2,R24
	.dbline 4164
; 	   RAW_surround_90_phase_shift2 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[63];
	lds R24,_SPI_data_buffer+63
	andi R24,1
	sts _RAW_surround_90_phase_shift2,R24
	.dbline 4166
; 	   
; 	   if (RAW_extra_bitstream_mode1_2 != 0){
	lds R2,_RAW_extra_bitstream_mode1_2
	tst R2
	breq L1348
	.dbline 4166
	.dbline 4168
; 	   	  // bitstream information
; 		  RAW_DD_lt_rt_surround_mix2 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[46];
	lds R24,_SPI_data_buffer+46
	andi R24,56
	sts _RAW_DD_lt_rt_surround_mix2,R24
	.dbline 4169
; 	   	  RAW_DD_lt_rt_center_mix2 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[46];
	lds R24,_SPI_data_buffer+46
	andi R24,7
	sts _RAW_DD_lt_rt_center_mix2,R24
	.dbline 4170
; 	   	  RAW_DD_stereo_downmix2 = STEREO_DOWNMIX_MASK & SPI_data_buffer[47];
	lds R24,_SPI_data_buffer+47
	andi R24,192
	sts _RAW_DD_stereo_downmix2,R24
	.dbline 4171
; 	   	  RAW_DD_lo_ro_center_mix2 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[47];
	lds R24,_SPI_data_buffer+47
	andi R24,7
	sts _RAW_DD_lo_ro_center_mix2,R24
	.dbline 4172
; 	   	  RAW_DD_lo_ro_surround_mix2 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[47];
	lds R24,_SPI_data_buffer+47
	andi R24,56
	sts _RAW_DD_lo_ro_surround_mix2,R24
	.dbline 4173
; 	   	  }
L1348:
	.dbline 4174
; 	   if (RAW_extra_bitstream_mode2_2 != 0){
	lds R2,_RAW_extra_bitstream_mode2_2
	tst R2
	breq L1355
	.dbline 4174
	.dbline 4176
; 	   	  // bitstream #2 information
; 		  RAW_dolby_surround_ex2 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[62];
	lds R24,_SPI_data_buffer+62
	andi R24,96
	sts _RAW_dolby_surround_ex2,R24
	.dbline 4177
; 	   	  RAW_dolby_headphone2 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[62];
	lds R24,_SPI_data_buffer+62
	andi R24,24
	sts _RAW_dolby_headphone2,R24
	.dbline 4178
; 	   	  RAW_ad_converter2 = AD_CONVERTER_MASK & SPI_data_buffer[62];
	lds R24,_SPI_data_buffer+62
	andi R24,4
	sts _RAW_ad_converter2,R24
	.dbline 4179
; 	   	  RAW_dynamic_range_gain_exist2 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[62];
	lds R24,_SPI_data_buffer+62
	andi R24,2
	sts _RAW_dynamic_range_gain_exist2,R24
	.dbline 4180
; 	   	  RAW_compression_gain_exist2 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[62];
	lds R24,_SPI_data_buffer+62
	andi R24,1
	sts _RAW_compression_gain_exist2,R24
	.dbline 4181
; 	   	  RAW_dynamic_range_gain2 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[79];
	lds R24,_SPI_data_buffer+79
	andi R24,255
	sts _RAW_dynamic_range_gain2,R24
	.dbline 4182
; 	   	  RAW_compression_gain2 = COMPRESSION_GAIN_MASK & SPI_data_buffer[78];
	lds R24,_SPI_data_buffer+78
	andi R24,255
	sts _RAW_compression_gain2,R24
	.dbline 4183
; 	   	  }
L1355:
	.dbline 4184
; 	   if (RAW_audio_production_info2 != 0){
	lds R2,_RAW_audio_production_info2
	tst R2
	breq L1364
	.dbline 4184
	.dbline 4186
; 	   	  // audio production information
; 		  RAW_DD_mix_level2 = MIX_LEVEL_MASK & SPI_data_buffer[30];
	lds R24,_SPI_data_buffer+30
	andi R24,62
	sts _RAW_DD_mix_level2,R24
	.dbline 4187
; 	   	  RAW_DD_room_type2 = ROOM_TYPE_MASK & SPI_data_buffer[30];
	lds R24,_SPI_data_buffer+30
	andi R24,192
	sts _RAW_DD_room_type2,R24
	.dbline 4188
; 	   	  }
L1364:
	.dbline 4189
; 	   }
L1326:
	.dbline 4190
; 	if (ProgramNumber == NO3){
	lds R24,_ProgramNumber
	cpi R24,51
	breq X52
	xjmp L1368
X52:
	.dbline 4190
	.dbline 4191
; 	   RAW_DD_dialogue_normalization3 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[17];
	lds R24,_SPI_data_buffer+17
	andi R24,31
	sts _RAW_DD_dialogue_normalization3,R24
	.dbline 4192
; 	   RAW_dolby_bitstream_mode3 = BITSTREAM_MODE_MASK & SPI_data_buffer[16];
	lds R24,_SPI_data_buffer+16
	andi R24,112
	sts _RAW_dolby_bitstream_mode3,R24
	.dbline 4193
; 	   RAW_center_mixlevel3 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[16];
	lds R24,_SPI_data_buffer+16
	andi R24,12
	sts _RAW_center_mixlevel3,R24
	.dbline 4194
; 	   RAW_surround_mixlevel3 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[16];
	lds R24,_SPI_data_buffer+16
	andi R24,3
	sts _RAW_surround_mixlevel3,R24
	.dbline 4195
; 	   RAW_rf_overmodulation3 = RF_OVERMODULATION_MASK & SPI_data_buffer[33];
	lds R24,_SPI_data_buffer+33
	andi R24,128
	sts _RAW_rf_overmodulation3,R24
	.dbline 4196
; 	   RAW_dolby_surround_mode3 = SURROUND_MODE_MASK & SPI_data_buffer[33];
	lds R24,_SPI_data_buffer+33
	andi R24,64
	sts _RAW_dolby_surround_mode3,R24
	.dbline 4198
; 	   
; 	   RAW_begin_gain3_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[96];
	lds R24,_SPI_data_buffer+96
	andi R24,255
	sts _RAW_begin_gain3_1,R24
	.dbline 4199
; 	   RAW_begin_gain3_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[97];
	lds R24,_SPI_data_buffer+97
	andi R24,3
	sts _RAW_begin_gain3_2,R24
	.dbline 4201
; 	   
; 	   RAW_end_gain3_1 = END_GAIN_MASK1 & SPI_data_buffer[114];
	lds R24,_SPI_data_buffer+114
	andi R24,255
	sts _RAW_end_gain3_1,R24
	.dbline 4202
; 	   RAW_end_gain3_2 = END_GAIN_MASK2 & SPI_data_buffer[115];
	lds R24,_SPI_data_buffer+115
	andi R24,3
	sts _RAW_end_gain3_2,R24
	.dbline 4204
; 	   
; 	   RAW_audio_production_info3 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[32];
	lds R24,_SPI_data_buffer+32
	andi R24,1
	sts _RAW_audio_production_info3,R24
	.dbline 4205
; 	   RAW_extra_bitstream_mode1_3 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[48];
	lds R24,_SPI_data_buffer+48
	andi R24,128
	sts _RAW_extra_bitstream_mode1_3,R24
	.dbline 4206
; 	   RAW_extra_bitstream_mode2_3 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[64];
	lds R24,_SPI_data_buffer+64
	andi R24,128
	sts _RAW_extra_bitstream_mode2_3,R24
	.dbline 4208
; 	   
; 	   RAW_original_bitstream3 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[65];
	lds R24,_SPI_data_buffer+65
	andi R24,64
	sts _RAW_original_bitstream3,R24
	.dbline 4209
; 	   RAW_copyright3 = COPYRIGHT_MASK & SPI_data_buffer[65];
	lds R24,_SPI_data_buffer+65
	andi R24,32
	sts _RAW_copyright3,R24
	.dbline 4210
; 	   RAW_DC_highpass_filter3 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[65];
	lds R24,_SPI_data_buffer+65
	andi R24,16
	sts _RAW_DC_highpass_filter3,R24
	.dbline 4211
; 	   RAW_bandwidth_lowpass_filter3 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[65];
	lds R24,_SPI_data_buffer+65
	andi R24,8
	sts _RAW_bandwidth_lowpass_filter3,R24
	.dbline 4212
; 	   RAW_LFE_lowpass_filter3 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[65];
	lds R24,_SPI_data_buffer+65
	andi R24,4
	sts _RAW_LFE_lowpass_filter3,R24
	.dbline 4213
; 	   RAW_surround_3db_attn3 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[65];
	lds R24,_SPI_data_buffer+65
	andi R24,2
	sts _RAW_surround_3db_attn3,R24
	.dbline 4214
; 	   RAW_surround_90_phase_shift3 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[65];
	lds R24,_SPI_data_buffer+65
	andi R24,1
	sts _RAW_surround_90_phase_shift3,R24
	.dbline 4217
; 		  
; 	   
; 	   if (RAW_extra_bitstream_mode1_3 != 0){
	lds R2,_RAW_extra_bitstream_mode1_3
	tst R2
	breq L1390
	.dbline 4217
	.dbline 4219
; 	   	  // bitstream information
; 		  RAW_DD_lt_rt_surround_mix3 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[48];
	lds R24,_SPI_data_buffer+48
	andi R24,56
	sts _RAW_DD_lt_rt_surround_mix3,R24
	.dbline 4220
; 	   	  RAW_DD_lt_rt_center_mix3 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[48];
	lds R24,_SPI_data_buffer+48
	andi R24,7
	sts _RAW_DD_lt_rt_center_mix3,R24
	.dbline 4221
; 	   	  RAW_DD_stereo_downmix3 = STEREO_DOWNMIX_MASK & SPI_data_buffer[49];
	lds R24,_SPI_data_buffer+49
	andi R24,192
	sts _RAW_DD_stereo_downmix3,R24
	.dbline 4222
; 	   	  RAW_DD_lo_ro_center_mix3 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[49];
	lds R24,_SPI_data_buffer+49
	andi R24,7
	sts _RAW_DD_lo_ro_center_mix3,R24
	.dbline 4223
; 	   	  RAW_DD_lo_ro_surround_mix3 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[49];
	lds R24,_SPI_data_buffer+49
	andi R24,56
	sts _RAW_DD_lo_ro_surround_mix3,R24
	.dbline 4224
; 	   	  }
L1390:
	.dbline 4225
; 	   if (RAW_extra_bitstream_mode2_3 != 0){
	lds R2,_RAW_extra_bitstream_mode2_3
	tst R2
	breq L1397
	.dbline 4225
	.dbline 4227
; 	   	  // bitstream #2 information
; 		  RAW_dolby_surround_ex3 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[64];
	lds R24,_SPI_data_buffer+64
	andi R24,96
	sts _RAW_dolby_surround_ex3,R24
	.dbline 4228
; 	   	  RAW_dolby_headphone3 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[64];
	lds R24,_SPI_data_buffer+64
	andi R24,24
	sts _RAW_dolby_headphone3,R24
	.dbline 4229
; 	   	  RAW_ad_converter3 = AD_CONVERTER_MASK & SPI_data_buffer[64];
	lds R24,_SPI_data_buffer+64
	andi R24,4
	sts _RAW_ad_converter3,R24
	.dbline 4230
; 	   	  RAW_dynamic_range_gain_exist3 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[64];
	lds R24,_SPI_data_buffer+64
	andi R24,2
	sts _RAW_dynamic_range_gain_exist3,R24
	.dbline 4231
; 	   	  RAW_compression_gain_exist3 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[64];
	lds R24,_SPI_data_buffer+64
	andi R24,1
	sts _RAW_compression_gain_exist3,R24
	.dbline 4232
; 	   	  RAW_dynamic_range_gain3 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[81];
	lds R24,_SPI_data_buffer+81
	andi R24,255
	sts _RAW_dynamic_range_gain3,R24
	.dbline 4233
; 	   	  RAW_compression_gain3 = COMPRESSION_GAIN_MASK & SPI_data_buffer[80];
	lds R24,_SPI_data_buffer+80
	andi R24,255
	sts _RAW_compression_gain3,R24
	.dbline 4234
; 	   	  }
L1397:
	.dbline 4235
; 	   if (RAW_audio_production_info3 != 0){
	lds R2,_RAW_audio_production_info3
	tst R2
	breq L1406
	.dbline 4235
	.dbline 4237
; 	   	  // audio production information
; 		  RAW_DD_mix_level3 = MIX_LEVEL_MASK & SPI_data_buffer[32];
	lds R24,_SPI_data_buffer+32
	andi R24,62
	sts _RAW_DD_mix_level3,R24
	.dbline 4238
; 	   	  RAW_DD_room_type3 = ROOM_TYPE_MASK & SPI_data_buffer[32];
	lds R24,_SPI_data_buffer+32
	andi R24,192
	sts _RAW_DD_room_type3,R24
	.dbline 4239
; 	   	  }
L1406:
	.dbline 4240
; 	   }
L1368:
	.dbline 4241
; 	if (ProgramNumber == NO4){
	lds R24,_ProgramNumber
	cpi R24,52
	breq X53
	xjmp L1410
X53:
	.dbline 4241
	.dbline 4242
; 	   RAW_DD_dialogue_normalization4 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[19];
	lds R24,_SPI_data_buffer+19
	andi R24,31
	sts _RAW_DD_dialogue_normalization4,R24
	.dbline 4243
; 	   RAW_dolby_bitstream_mode4 = BITSTREAM_MODE_MASK & SPI_data_buffer[18];
	lds R24,_SPI_data_buffer+18
	andi R24,112
	sts _RAW_dolby_bitstream_mode4,R24
	.dbline 4244
; 	   RAW_center_mixlevel4 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[18];
	lds R24,_SPI_data_buffer+18
	andi R24,12
	sts _RAW_center_mixlevel4,R24
	.dbline 4245
; 	   RAW_surround_mixlevel4 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[18];
	lds R24,_SPI_data_buffer+18
	andi R24,3
	sts _RAW_surround_mixlevel4,R24
	.dbline 4246
; 	   RAW_rf_overmodulation4 = RF_OVERMODULATION_MASK & SPI_data_buffer[35];
	lds R24,_SPI_data_buffer+35
	andi R24,128
	sts _RAW_rf_overmodulation4,R24
	.dbline 4247
; 	   RAW_dolby_surround_mode4 = SURROUND_MODE_MASK & SPI_data_buffer[35];
	lds R24,_SPI_data_buffer+35
	andi R24,64
	sts _RAW_dolby_surround_mode4,R24
	.dbline 4249
; 	    
; 	   RAW_begin_gain4_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[98];
	lds R24,_SPI_data_buffer+98
	andi R24,255
	sts _RAW_begin_gain4_1,R24
	.dbline 4250
; 	   RAW_begin_gain4_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[99];
	lds R24,_SPI_data_buffer+99
	andi R24,3
	sts _RAW_begin_gain4_2,R24
	.dbline 4252
; 	   
; 	   RAW_end_gain4_1 = END_GAIN_MASK1 & SPI_data_buffer[116];
	lds R24,_SPI_data_buffer+116
	andi R24,255
	sts _RAW_end_gain4_1,R24
	.dbline 4253
; 	   RAW_end_gain4_2 = END_GAIN_MASK2 & SPI_data_buffer[117];
	lds R24,_SPI_data_buffer+117
	andi R24,3
	sts _RAW_end_gain4_2,R24
	.dbline 4255
; 	   
; 	   RAW_extra_bitstream_mode1_4 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[50];
	lds R24,_SPI_data_buffer+50
	andi R24,128
	sts _RAW_extra_bitstream_mode1_4,R24
	.dbline 4256
; 	   RAW_extra_bitstream_mode2_4 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[66];
	lds R24,_SPI_data_buffer+66
	andi R24,128
	sts _RAW_extra_bitstream_mode2_4,R24
	.dbline 4257
; 	   RAW_audio_production_info4 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[34];
	lds R24,_SPI_data_buffer+34
	andi R24,1
	sts _RAW_audio_production_info4,R24
	.dbline 4259
;   
;    	   RAW_original_bitstream4 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[67];
	lds R24,_SPI_data_buffer+67
	andi R24,64
	sts _RAW_original_bitstream4,R24
	.dbline 4260
; 	   RAW_copyright4 = COPYRIGHT_MASK & SPI_data_buffer[67];
	lds R24,_SPI_data_buffer+67
	andi R24,32
	sts _RAW_copyright4,R24
	.dbline 4261
; 	   RAW_DC_highpass_filter4 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[67];
	lds R24,_SPI_data_buffer+67
	andi R24,16
	sts _RAW_DC_highpass_filter4,R24
	.dbline 4262
; 	   RAW_bandwidth_lowpass_filter4 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[67];
	lds R24,_SPI_data_buffer+67
	andi R24,8
	sts _RAW_bandwidth_lowpass_filter4,R24
	.dbline 4263
; 	   RAW_LFE_lowpass_filter4 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[67];
	lds R24,_SPI_data_buffer+67
	andi R24,4
	sts _RAW_LFE_lowpass_filter4,R24
	.dbline 4264
; 	   RAW_surround_3db_attn4 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[67];
	lds R24,_SPI_data_buffer+67
	andi R24,2
	sts _RAW_surround_3db_attn4,R24
	.dbline 4265
; 	   RAW_surround_90_phase_shift4 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[67];
	lds R24,_SPI_data_buffer+67
	andi R24,1
	sts _RAW_surround_90_phase_shift4,R24
	.dbline 4267
; 	   	  
; 	   if (RAW_extra_bitstream_mode1_4 != 0){
	lds R2,_RAW_extra_bitstream_mode1_4
	tst R2
	breq L1432
	.dbline 4267
	.dbline 4269
; 	   	  // bitstream information
; 		  RAW_DD_lt_rt_surround_mix4 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[50];
	lds R24,_SPI_data_buffer+50
	andi R24,56
	sts _RAW_DD_lt_rt_surround_mix4,R24
	.dbline 4270
; 	   	  RAW_DD_lt_rt_center_mix4 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[50];
	lds R24,_SPI_data_buffer+50
	andi R24,7
	sts _RAW_DD_lt_rt_center_mix4,R24
	.dbline 4271
; 	   	  RAW_DD_stereo_downmix4 = STEREO_DOWNMIX_MASK & SPI_data_buffer[51];
	lds R24,_SPI_data_buffer+51
	andi R24,192
	sts _RAW_DD_stereo_downmix4,R24
	.dbline 4272
; 	   	  RAW_DD_lo_ro_center_mix4 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[51];
	lds R24,_SPI_data_buffer+51
	andi R24,7
	sts _RAW_DD_lo_ro_center_mix4,R24
	.dbline 4273
; 	   	  RAW_DD_lo_ro_surround_mix4 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[51];
	lds R24,_SPI_data_buffer+51
	andi R24,56
	sts _RAW_DD_lo_ro_surround_mix4,R24
	.dbline 4274
; 	   	  }
L1432:
	.dbline 4275
; 	   if (RAW_extra_bitstream_mode2_4 != 0){
	lds R2,_RAW_extra_bitstream_mode2_4
	tst R2
	breq L1439
	.dbline 4275
	.dbline 4277
; 	   	  // bitstream #2 information
; 		  RAW_dolby_surround_ex4 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[66];
	lds R24,_SPI_data_buffer+66
	andi R24,96
	sts _RAW_dolby_surround_ex4,R24
	.dbline 4278
; 	   	  RAW_dolby_headphone4 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[66];
	lds R24,_SPI_data_buffer+66
	andi R24,24
	sts _RAW_dolby_headphone4,R24
	.dbline 4279
; 	   	  RAW_ad_converter4 = AD_CONVERTER_MASK & SPI_data_buffer[66];
	lds R24,_SPI_data_buffer+66
	andi R24,4
	sts _RAW_ad_converter4,R24
	.dbline 4280
; 	   	  RAW_dynamic_range_gain_exist4 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[66];
	lds R24,_SPI_data_buffer+66
	andi R24,2
	sts _RAW_dynamic_range_gain_exist4,R24
	.dbline 4281
; 	   	  RAW_compression_gain_exist4 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[66];
	lds R24,_SPI_data_buffer+66
	andi R24,1
	sts _RAW_compression_gain_exist4,R24
	.dbline 4282
; 	   	  RAW_dynamic_range_gain4 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[83];
	lds R24,_SPI_data_buffer+83
	andi R24,255
	sts _RAW_dynamic_range_gain4,R24
	.dbline 4283
; 	   	  RAW_compression_gain4 = COMPRESSION_GAIN_MASK & SPI_data_buffer[82];
	lds R24,_SPI_data_buffer+82
	andi R24,255
	sts _RAW_compression_gain4,R24
	.dbline 4284
; 	   	  }
L1439:
	.dbline 4285
; 	   if (RAW_audio_production_info4 != 0){
	lds R2,_RAW_audio_production_info4
	tst R2
	breq L1448
	.dbline 4285
	.dbline 4287
; 	   	  // audio production information
; 		  RAW_DD_mix_level4 = MIX_LEVEL_MASK & SPI_data_buffer[34];
	lds R24,_SPI_data_buffer+34
	andi R24,62
	sts _RAW_DD_mix_level4,R24
	.dbline 4288
; 	   	  RAW_DD_room_type4 = ROOM_TYPE_MASK & SPI_data_buffer[34];
	lds R24,_SPI_data_buffer+34
	andi R24,192
	sts _RAW_DD_room_type4,R24
	.dbline 4289
; 	   	  }
L1448:
	.dbline 4290
; 	   }
L1410:
	.dbline 4291
; 	if (ProgramNumber == NO5){
	lds R24,_ProgramNumber
	cpi R24,53
	breq X54
	xjmp L1452
X54:
	.dbline 4291
	.dbline 4292
; 	   RAW_DD_dialogue_normalization5 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[21];
	lds R24,_SPI_data_buffer+21
	andi R24,31
	sts _RAW_DD_dialogue_normalization5,R24
	.dbline 4293
; 	   RAW_dolby_bitstream_mode5 = BITSTREAM_MODE_MASK & SPI_data_buffer[20];
	lds R24,_SPI_data_buffer+20
	andi R24,112
	sts _RAW_dolby_bitstream_mode5,R24
	.dbline 4294
; 	   RAW_center_mixlevel5 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[20];
	lds R24,_SPI_data_buffer+20
	andi R24,12
	sts _RAW_center_mixlevel5,R24
	.dbline 4295
; 	   RAW_surround_mixlevel5 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[20];
	lds R24,_SPI_data_buffer+20
	andi R24,3
	sts _RAW_surround_mixlevel5,R24
	.dbline 4296
; 	   RAW_rf_overmodulation5 = RF_OVERMODULATION_MASK & SPI_data_buffer[37];
	lds R24,_SPI_data_buffer+37
	andi R24,128
	sts _RAW_rf_overmodulation5,R24
	.dbline 4297
; 	   RAW_dolby_surround_mode5 = SURROUND_MODE_MASK & SPI_data_buffer[37];
	lds R24,_SPI_data_buffer+37
	andi R24,64
	sts _RAW_dolby_surround_mode5,R24
	.dbline 4299
; 	   
; 	   RAW_begin_gain5_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[100];
	lds R24,_SPI_data_buffer+100
	andi R24,255
	sts _RAW_begin_gain5_1,R24
	.dbline 4300
; 	   RAW_begin_gain5_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[101];
	lds R24,_SPI_data_buffer+101
	andi R24,3
	sts _RAW_begin_gain5_2,R24
	.dbline 4302
; 	   
; 	   RAW_end_gain5_1 = END_GAIN_MASK1 & SPI_data_buffer[118];
	lds R24,_SPI_data_buffer+118
	andi R24,255
	sts _RAW_end_gain5_1,R24
	.dbline 4303
; 	   RAW_end_gain5_2 = END_GAIN_MASK2 & SPI_data_buffer[119];
	lds R24,_SPI_data_buffer+119
	andi R24,3
	sts _RAW_end_gain5_2,R24
	.dbline 4305
; 	   
; 	   RAW_audio_production_info5 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[36];
	lds R24,_SPI_data_buffer+36
	andi R24,1
	sts _RAW_audio_production_info5,R24
	.dbline 4306
; 	   RAW_extra_bitstream_mode1_5 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[52];
	lds R24,_SPI_data_buffer+52
	andi R24,128
	sts _RAW_extra_bitstream_mode1_5,R24
	.dbline 4307
; 	   RAW_extra_bitstream_mode2_5 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[68];
	lds R24,_SPI_data_buffer+68
	andi R24,128
	sts _RAW_extra_bitstream_mode2_5,R24
	.dbline 4309
; 	   
; 	   RAW_original_bitstream5 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[69];
	lds R24,_SPI_data_buffer+69
	andi R24,64
	sts _RAW_original_bitstream5,R24
	.dbline 4310
; 	   RAW_copyright5 = COPYRIGHT_MASK & SPI_data_buffer[69];
	lds R24,_SPI_data_buffer+69
	andi R24,32
	sts _RAW_copyright5,R24
	.dbline 4311
; 	   RAW_DC_highpass_filter5 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[69];
	lds R24,_SPI_data_buffer+69
	andi R24,16
	sts _RAW_DC_highpass_filter5,R24
	.dbline 4312
; 	   RAW_bandwidth_lowpass_filter5 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[69];
	lds R24,_SPI_data_buffer+69
	andi R24,8
	sts _RAW_bandwidth_lowpass_filter5,R24
	.dbline 4313
; 	   RAW_LFE_lowpass_filter5 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[69];
	lds R24,_SPI_data_buffer+69
	andi R24,4
	sts _RAW_LFE_lowpass_filter5,R24
	.dbline 4314
; 	   RAW_surround_3db_attn5 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[69];
	lds R24,_SPI_data_buffer+69
	andi R24,2
	sts _RAW_surround_3db_attn5,R24
	.dbline 4315
; 	   RAW_surround_90_phase_shift5 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[69];
	lds R24,_SPI_data_buffer+69
	andi R24,1
	sts _RAW_surround_90_phase_shift5,R24
	.dbline 4317
; 	   
; 	   if (RAW_extra_bitstream_mode1_5 != 0){
	lds R2,_RAW_extra_bitstream_mode1_5
	tst R2
	breq L1474
	.dbline 4317
	.dbline 4319
; 	   	  // bitstream information
; 		  RAW_DD_lt_rt_surround_mix5 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[52];
	lds R24,_SPI_data_buffer+52
	andi R24,56
	sts _RAW_DD_lt_rt_surround_mix5,R24
	.dbline 4320
; 	   	  RAW_DD_lt_rt_center_mix5 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[52];
	lds R24,_SPI_data_buffer+52
	andi R24,7
	sts _RAW_DD_lt_rt_center_mix5,R24
	.dbline 4321
; 	   	  RAW_DD_stereo_downmix5 = STEREO_DOWNMIX_MASK & SPI_data_buffer[53];
	lds R24,_SPI_data_buffer+53
	andi R24,192
	sts _RAW_DD_stereo_downmix5,R24
	.dbline 4322
; 	   	  RAW_DD_lo_ro_center_mix5 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[53];
	lds R24,_SPI_data_buffer+53
	andi R24,7
	sts _RAW_DD_lo_ro_center_mix5,R24
	.dbline 4323
; 	   	  RAW_DD_lo_ro_surround_mix5 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[53];
	lds R24,_SPI_data_buffer+53
	andi R24,56
	sts _RAW_DD_lo_ro_surround_mix5,R24
	.dbline 4324
; 	   	  }
L1474:
	.dbline 4325
; 	   if (RAW_extra_bitstream_mode2_5 != 0){
	lds R2,_RAW_extra_bitstream_mode2_5
	tst R2
	breq L1481
	.dbline 4325
	.dbline 4327
; 	   	  // bitstream #2 information
; 		  RAW_dolby_surround_ex5 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[68];
	lds R24,_SPI_data_buffer+68
	andi R24,96
	sts _RAW_dolby_surround_ex5,R24
	.dbline 4328
; 	   	  RAW_dolby_headphone5 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[68];
	lds R24,_SPI_data_buffer+68
	andi R24,24
	sts _RAW_dolby_headphone5,R24
	.dbline 4329
; 	   	  RAW_ad_converter5 = AD_CONVERTER_MASK & SPI_data_buffer[68];
	lds R24,_SPI_data_buffer+68
	andi R24,4
	sts _RAW_ad_converter5,R24
	.dbline 4330
; 	   	  RAW_dynamic_range_gain_exist5 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[68];
	lds R24,_SPI_data_buffer+68
	andi R24,2
	sts _RAW_dynamic_range_gain_exist5,R24
	.dbline 4331
; 	   	  RAW_compression_gain_exist5 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[68];
	lds R24,_SPI_data_buffer+68
	andi R24,1
	sts _RAW_compression_gain_exist5,R24
	.dbline 4332
; 	   	  RAW_dynamic_range_gain5 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[85];
	lds R24,_SPI_data_buffer+85
	andi R24,255
	sts _RAW_dynamic_range_gain5,R24
	.dbline 4333
; 	   	  RAW_compression_gain5 = COMPRESSION_GAIN_MASK & SPI_data_buffer[84];
	lds R24,_SPI_data_buffer+84
	andi R24,255
	sts _RAW_compression_gain5,R24
	.dbline 4334
; 	   	  }
L1481:
	.dbline 4335
; 	   if (RAW_audio_production_info5 != 0){
	lds R2,_RAW_audio_production_info5
	tst R2
	breq L1490
	.dbline 4335
	.dbline 4337
; 	   	  // audio production information
; 		  RAW_DD_mix_level5 = MIX_LEVEL_MASK & SPI_data_buffer[36];
	lds R24,_SPI_data_buffer+36
	andi R24,62
	sts _RAW_DD_mix_level5,R24
	.dbline 4338
; 	   	  RAW_DD_room_type5 = ROOM_TYPE_MASK & SPI_data_buffer[36];
	lds R24,_SPI_data_buffer+36
	andi R24,192
	sts _RAW_DD_room_type5,R24
	.dbline 4339
; 	   	  }
L1490:
	.dbline 4340
; 	   }
L1452:
	.dbline 4341
; 	if (ProgramNumber == NO6){
	lds R24,_ProgramNumber
	cpi R24,54
	breq X55
	xjmp L1494
X55:
	.dbline 4341
	.dbline 4342
; 	   RAW_DD_dialogue_normalization6 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[23];
	lds R24,_SPI_data_buffer+23
	andi R24,31
	sts _RAW_DD_dialogue_normalization6,R24
	.dbline 4343
; 	   RAW_dolby_bitstream_mode6 = BITSTREAM_MODE_MASK & SPI_data_buffer[22];
	lds R24,_SPI_data_buffer+22
	andi R24,112
	sts _RAW_dolby_bitstream_mode6,R24
	.dbline 4344
; 	   RAW_center_mixlevel6 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[22];
	lds R24,_SPI_data_buffer+22
	andi R24,12
	sts _RAW_center_mixlevel6,R24
	.dbline 4345
; 	   RAW_surround_mixlevel6 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[22];
	lds R24,_SPI_data_buffer+22
	andi R24,3
	sts _RAW_surround_mixlevel6,R24
	.dbline 4346
; 	   RAW_rf_overmodulation6 = RF_OVERMODULATION_MASK & SPI_data_buffer[39];
	lds R24,_SPI_data_buffer+39
	andi R24,128
	sts _RAW_rf_overmodulation6,R24
	.dbline 4347
; 	   RAW_dolby_surround_mode6 = SURROUND_MODE_MASK & SPI_data_buffer[39];
	lds R24,_SPI_data_buffer+39
	andi R24,64
	sts _RAW_dolby_surround_mode6,R24
	.dbline 4349
; 	   
; 	   RAW_begin_gain6_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[102];
	lds R24,_SPI_data_buffer+102
	andi R24,255
	sts _RAW_begin_gain6_1,R24
	.dbline 4350
; 	   RAW_begin_gain6_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[103];
	lds R24,_SPI_data_buffer+103
	andi R24,3
	sts _RAW_begin_gain6_2,R24
	.dbline 4352
; 	   
; 	   RAW_end_gain6_1 = END_GAIN_MASK1 & SPI_data_buffer[120];
	lds R24,_SPI_data_buffer+120
	andi R24,255
	sts _RAW_end_gain6_1,R24
	.dbline 4353
; 	   RAW_end_gain6_2 = END_GAIN_MASK2 & SPI_data_buffer[121];
	lds R24,_SPI_data_buffer+121
	andi R24,3
	sts _RAW_end_gain6_2,R24
	.dbline 4355
; 	   
; 	   RAW_audio_production_info6 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[38];
	lds R24,_SPI_data_buffer+38
	andi R24,1
	sts _RAW_audio_production_info6,R24
	.dbline 4356
; 	   RAW_extra_bitstream_mode1_6 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[54];
	lds R24,_SPI_data_buffer+54
	andi R24,128
	sts _RAW_extra_bitstream_mode1_6,R24
	.dbline 4357
; 	   RAW_extra_bitstream_mode2_6 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[70];
	lds R24,_SPI_data_buffer+70
	andi R24,128
	sts _RAW_extra_bitstream_mode2_6,R24
	.dbline 4359
; 	   
; 	   RAW_original_bitstream6 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[71];
	lds R24,_SPI_data_buffer+71
	andi R24,64
	sts _RAW_original_bitstream6,R24
	.dbline 4360
; 	   RAW_copyright6 = COPYRIGHT_MASK & SPI_data_buffer[71];
	lds R24,_SPI_data_buffer+71
	andi R24,32
	sts _RAW_copyright6,R24
	.dbline 4361
; 	   RAW_DC_highpass_filter6 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[71];
	lds R24,_SPI_data_buffer+71
	andi R24,16
	sts _RAW_DC_highpass_filter6,R24
	.dbline 4362
; 	   RAW_bandwidth_lowpass_filter6 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[71];
	lds R24,_SPI_data_buffer+71
	andi R24,8
	sts _RAW_bandwidth_lowpass_filter6,R24
	.dbline 4363
; 	   RAW_LFE_lowpass_filter6 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[71];
	lds R24,_SPI_data_buffer+71
	andi R24,4
	sts _RAW_LFE_lowpass_filter6,R24
	.dbline 4364
; 	   RAW_surround_3db_attn6 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[71];
	lds R24,_SPI_data_buffer+71
	andi R24,2
	sts _RAW_surround_3db_attn6,R24
	.dbline 4365
; 	   RAW_surround_90_phase_shift6 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[71];
	lds R24,_SPI_data_buffer+71
	andi R24,1
	sts _RAW_surround_90_phase_shift6,R24
	.dbline 4367
; 		
; 	   if (RAW_extra_bitstream_mode1_6 != 0){
	lds R2,_RAW_extra_bitstream_mode1_6
	tst R2
	breq L1516
	.dbline 4367
	.dbline 4369
; 	   	  // bitstream information
; 		  RAW_DD_lt_rt_surround_mix6 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[54];
	lds R24,_SPI_data_buffer+54
	andi R24,56
	sts _RAW_DD_lt_rt_surround_mix6,R24
	.dbline 4370
; 	   	  RAW_DD_lt_rt_center_mix6 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[54];
	lds R24,_SPI_data_buffer+54
	andi R24,7
	sts _RAW_DD_lt_rt_center_mix6,R24
	.dbline 4371
; 	   	  RAW_DD_stereo_downmix6 = STEREO_DOWNMIX_MASK & SPI_data_buffer[55];
	lds R24,_SPI_data_buffer+55
	andi R24,192
	sts _RAW_DD_stereo_downmix6,R24
	.dbline 4372
; 	   	  RAW_DD_lo_ro_center_mix6 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[55];
	lds R24,_SPI_data_buffer+55
	andi R24,7
	sts _RAW_DD_lo_ro_center_mix6,R24
	.dbline 4373
; 	   	  RAW_DD_lo_ro_surround_mix6 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[55];
	lds R24,_SPI_data_buffer+55
	andi R24,56
	sts _RAW_DD_lo_ro_surround_mix6,R24
	.dbline 4374
; 	   	  }
L1516:
	.dbline 4375
; 	   if (RAW_extra_bitstream_mode2_6 != 0){
	lds R2,_RAW_extra_bitstream_mode2_6
	tst R2
	breq L1523
	.dbline 4375
	.dbline 4377
; 	   	  // bitstream #2 information
; 		  RAW_dolby_surround_ex6 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[70];
	lds R24,_SPI_data_buffer+70
	andi R24,96
	sts _RAW_dolby_surround_ex6,R24
	.dbline 4378
; 	   	  RAW_dolby_headphone6 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[70];
	lds R24,_SPI_data_buffer+70
	andi R24,24
	sts _RAW_dolby_headphone6,R24
	.dbline 4379
; 	   	  RAW_ad_converter6 = AD_CONVERTER_MASK & SPI_data_buffer[70];
	lds R24,_SPI_data_buffer+70
	andi R24,4
	sts _RAW_ad_converter6,R24
	.dbline 4380
; 	   	  RAW_dynamic_range_gain_exist6 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[70];
	lds R24,_SPI_data_buffer+70
	andi R24,2
	sts _RAW_dynamic_range_gain_exist6,R24
	.dbline 4381
; 	   	  RAW_compression_gain_exist6 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[70];
	lds R24,_SPI_data_buffer+70
	andi R24,1
	sts _RAW_compression_gain_exist6,R24
	.dbline 4382
; 	   	  RAW_dynamic_range_gain6 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[87];
	lds R24,_SPI_data_buffer+87
	andi R24,255
	sts _RAW_dynamic_range_gain6,R24
	.dbline 4383
; 	   	  RAW_compression_gain6 = COMPRESSION_GAIN_MASK & SPI_data_buffer[86];
	lds R24,_SPI_data_buffer+86
	andi R24,255
	sts _RAW_compression_gain6,R24
	.dbline 4384
; 	   	  }
L1523:
	.dbline 4385
; 	   if (RAW_audio_production_info6 != 0){
	lds R2,_RAW_audio_production_info6
	tst R2
	breq L1532
	.dbline 4385
	.dbline 4387
; 	   	  // audio production information
; 		  RAW_DD_mix_level6 = MIX_LEVEL_MASK & SPI_data_buffer[38];
	lds R24,_SPI_data_buffer+38
	andi R24,62
	sts _RAW_DD_mix_level6,R24
	.dbline 4388
; 	   	  RAW_DD_room_type6 = ROOM_TYPE_MASK & SPI_data_buffer[38];
	lds R24,_SPI_data_buffer+38
	andi R24,192
	sts _RAW_DD_room_type6,R24
	.dbline 4389
; 	   	  }
L1532:
	.dbline 4390
; 	   }
L1494:
	.dbline 4391
; 	if (ProgramNumber == NO7){
	lds R24,_ProgramNumber
	cpi R24,55
	breq X56
	xjmp L1536
X56:
	.dbline 4391
	.dbline 4392
; 	   RAW_DD_dialogue_normalization7 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[25];
	lds R24,_SPI_data_buffer+25
	andi R24,31
	sts _RAW_DD_dialogue_normalization7,R24
	.dbline 4393
; 	   RAW_dolby_bitstream_mode7 = BITSTREAM_MODE_MASK & SPI_data_buffer[24];
	lds R24,_SPI_data_buffer+24
	andi R24,112
	sts _RAW_dolby_bitstream_mode7,R24
	.dbline 4394
; 	   RAW_center_mixlevel7 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[24];
	lds R24,_SPI_data_buffer+24
	andi R24,12
	sts _RAW_center_mixlevel7,R24
	.dbline 4395
; 	   RAW_surround_mixlevel7 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[24];
	lds R24,_SPI_data_buffer+24
	andi R24,3
	sts _RAW_surround_mixlevel7,R24
	.dbline 4396
; 	   RAW_rf_overmodulation7 = RF_OVERMODULATION_MASK & SPI_data_buffer[41];
	lds R24,_SPI_data_buffer+41
	andi R24,128
	sts _RAW_rf_overmodulation7,R24
	.dbline 4397
; 	   RAW_dolby_surround_mode7 = SURROUND_MODE_MASK & SPI_data_buffer[41];
	lds R24,_SPI_data_buffer+41
	andi R24,64
	sts _RAW_dolby_surround_mode7,R24
	.dbline 4399
; 	   
; 	   RAW_begin_gain7_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[104];
	lds R24,_SPI_data_buffer+104
	andi R24,255
	sts _RAW_begin_gain7_1,R24
	.dbline 4400
; 	   RAW_begin_gain7_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[105];
	lds R24,_SPI_data_buffer+105
	andi R24,3
	sts _RAW_begin_gain7_2,R24
	.dbline 4402
; 	   
; 	   RAW_end_gain7_1 = END_GAIN_MASK1 & SPI_data_buffer[122];
	lds R24,_SPI_data_buffer+122
	andi R24,255
	sts _RAW_end_gain7_1,R24
	.dbline 4403
; 	   RAW_end_gain7_2 = END_GAIN_MASK2 & SPI_data_buffer[123];
	lds R24,_SPI_data_buffer+123
	andi R24,3
	sts _RAW_end_gain7_2,R24
	.dbline 4405
; 	   
; 	   RAW_audio_production_info7 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[40];
	lds R24,_SPI_data_buffer+40
	andi R24,1
	sts _RAW_audio_production_info7,R24
	.dbline 4406
; 	   RAW_extra_bitstream_mode1_7 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[56];
	lds R24,_SPI_data_buffer+56
	andi R24,128
	sts _RAW_extra_bitstream_mode1_7,R24
	.dbline 4407
; 	   RAW_extra_bitstream_mode2_7 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[72];
	lds R24,_SPI_data_buffer+72
	andi R24,128
	sts _RAW_extra_bitstream_mode2_7,R24
	.dbline 4409
; 	   
; 	   RAW_original_bitstream7 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[73];
	lds R24,_SPI_data_buffer+73
	andi R24,64
	sts _RAW_original_bitstream7,R24
	.dbline 4410
; 	   RAW_copyright7 = COPYRIGHT_MASK & SPI_data_buffer[73];
	lds R24,_SPI_data_buffer+73
	andi R24,32
	sts _RAW_copyright7,R24
	.dbline 4411
; 	   RAW_DC_highpass_filter7 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[73];
	lds R24,_SPI_data_buffer+73
	andi R24,16
	sts _RAW_DC_highpass_filter7,R24
	.dbline 4412
; 	   RAW_bandwidth_lowpass_filter7 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[73];
	lds R24,_SPI_data_buffer+73
	andi R24,8
	sts _RAW_bandwidth_lowpass_filter7,R24
	.dbline 4413
; 	   RAW_LFE_lowpass_filter7 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[73];
	lds R24,_SPI_data_buffer+73
	andi R24,4
	sts _RAW_LFE_lowpass_filter7,R24
	.dbline 4414
; 	   RAW_surround_3db_attn7 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[73];
	lds R24,_SPI_data_buffer+73
	andi R24,2
	sts _RAW_surround_3db_attn7,R24
	.dbline 4415
; 	   RAW_surround_90_phase_shift7 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[73];
	lds R24,_SPI_data_buffer+73
	andi R24,1
	sts _RAW_surround_90_phase_shift7,R24
	.dbline 4417
; 	   
; 	   if (RAW_extra_bitstream_mode1_7 != 0){
	lds R2,_RAW_extra_bitstream_mode1_7
	tst R2
	breq L1558
	.dbline 4417
	.dbline 4419
; 	   	  // bitstream information
; 		  RAW_DD_lt_rt_surround_mix7 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[56];
	lds R24,_SPI_data_buffer+56
	andi R24,56
	sts _RAW_DD_lt_rt_surround_mix7,R24
	.dbline 4420
; 	   	  RAW_DD_lt_rt_center_mix7 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[56];
	lds R24,_SPI_data_buffer+56
	andi R24,7
	sts _RAW_DD_lt_rt_center_mix7,R24
	.dbline 4421
; 	   	  RAW_DD_stereo_downmix7 = STEREO_DOWNMIX_MASK & SPI_data_buffer[57];
	lds R24,_SPI_data_buffer+57
	andi R24,192
	sts _RAW_DD_stereo_downmix7,R24
	.dbline 4422
; 	   	  RAW_DD_lo_ro_center_mix7 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[57];
	lds R24,_SPI_data_buffer+57
	andi R24,7
	sts _RAW_DD_lo_ro_center_mix7,R24
	.dbline 4423
; 	   	  RAW_DD_lo_ro_surround_mix7 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[57];
	lds R24,_SPI_data_buffer+57
	andi R24,56
	sts _RAW_DD_lo_ro_surround_mix7,R24
	.dbline 4424
; 	   	  }
L1558:
	.dbline 4425
; 	  if (RAW_extra_bitstream_mode2_7 != 0){
	lds R2,_RAW_extra_bitstream_mode2_7
	tst R2
	breq L1565
	.dbline 4425
	.dbline 4427
; 	   	  // bitstream #2 information
; 		  RAW_dolby_surround_ex7 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[72];
	lds R24,_SPI_data_buffer+72
	andi R24,96
	sts _RAW_dolby_surround_ex7,R24
	.dbline 4428
; 	   	  RAW_dolby_headphone7 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[72];
	lds R24,_SPI_data_buffer+72
	andi R24,24
	sts _RAW_dolby_headphone7,R24
	.dbline 4429
; 	   	  RAW_ad_converter7 = AD_CONVERTER_MASK & SPI_data_buffer[72];
	lds R24,_SPI_data_buffer+72
	andi R24,4
	sts _RAW_ad_converter7,R24
	.dbline 4430
; 	   	  RAW_dynamic_range_gain_exist7 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[72];
	lds R24,_SPI_data_buffer+72
	andi R24,2
	sts _RAW_dynamic_range_gain_exist7,R24
	.dbline 4431
; 	   	  RAW_compression_gain_exist7 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[72];
	lds R24,_SPI_data_buffer+72
	andi R24,1
	sts _RAW_compression_gain_exist7,R24
	.dbline 4432
; 	   	  RAW_dynamic_range_gain7 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[89];
	lds R24,_SPI_data_buffer+89
	andi R24,255
	sts _RAW_dynamic_range_gain7,R24
	.dbline 4433
; 	   	  RAW_compression_gain7 = COMPRESSION_GAIN_MASK & SPI_data_buffer[88];
	lds R24,_SPI_data_buffer+88
	andi R24,255
	sts _RAW_compression_gain7,R24
	.dbline 4434
; 	   	  }
L1565:
	.dbline 4435
; 	    if (RAW_audio_production_info7 != 0){
	lds R2,_RAW_audio_production_info7
	tst R2
	breq L1574
	.dbline 4435
	.dbline 4437
; 	   	  // audio production information
; 		  RAW_DD_mix_level7 = MIX_LEVEL_MASK & SPI_data_buffer[40];
	lds R24,_SPI_data_buffer+40
	andi R24,62
	sts _RAW_DD_mix_level7,R24
	.dbline 4438
; 	   	  RAW_DD_room_type7 = ROOM_TYPE_MASK & SPI_data_buffer[40];
	lds R24,_SPI_data_buffer+40
	andi R24,192
	sts _RAW_DD_room_type7,R24
	.dbline 4439
; 	   	  }
L1574:
	.dbline 4440
; 	   }
L1536:
	.dbline 4441
; 	if (ProgramNumber == NO8){
	lds R24,_ProgramNumber
	cpi R24,56
	breq X57
	xjmp L1578
X57:
	.dbline 4441
	.dbline 4442
; 	   RAW_DD_dialogue_normalization8 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[27];
	lds R24,_SPI_data_buffer+27
	andi R24,31
	sts _RAW_DD_dialogue_normalization8,R24
	.dbline 4443
; 	   RAW_dolby_bitstream_mode8 = BITSTREAM_MODE_MASK & SPI_data_buffer[26];
	lds R24,_SPI_data_buffer+26
	andi R24,112
	sts _RAW_dolby_bitstream_mode8,R24
	.dbline 4444
; 	   RAW_center_mixlevel8 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[26];
	lds R24,_SPI_data_buffer+26
	andi R24,12
	sts _RAW_center_mixlevel8,R24
	.dbline 4445
; 	   RAW_surround_mixlevel8 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[26];
	lds R24,_SPI_data_buffer+26
	andi R24,3
	sts _RAW_surround_mixlevel8,R24
	.dbline 4446
; 	   RAW_rf_overmodulation8 = RF_OVERMODULATION_MASK & SPI_data_buffer[43];
	lds R24,_SPI_data_buffer+43
	andi R24,128
	sts _RAW_rf_overmodulation8,R24
	.dbline 4447
; 	   RAW_dolby_surround_mode8 = SURROUND_MODE_MASK & SPI_data_buffer[43];
	lds R24,_SPI_data_buffer+43
	andi R24,64
	sts _RAW_dolby_surround_mode8,R24
	.dbline 4449
; 	   
; 	   RAW_begin_gain8_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[106];
	lds R24,_SPI_data_buffer+106
	andi R24,255
	sts _RAW_begin_gain8_1,R24
	.dbline 4450
; 	   RAW_begin_gain8_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[107];
	lds R24,_SPI_data_buffer+107
	andi R24,3
	sts _RAW_begin_gain8_2,R24
	.dbline 4452
; 	   
; 	   RAW_end_gain8_1 = END_GAIN_MASK1 & SPI_data_buffer[124];
	lds R24,_SPI_data_buffer+124
	andi R24,255
	sts _RAW_end_gain8_1,R24
	.dbline 4453
; 	   RAW_end_gain8_2 = END_GAIN_MASK2 & SPI_data_buffer[125];
	lds R24,_SPI_data_buffer+125
	andi R24,3
	sts _RAW_end_gain8_2,R24
	.dbline 4455
; 	   
; 	   RAW_audio_production_info8 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[42];
	lds R24,_SPI_data_buffer+42
	andi R24,1
	sts _RAW_audio_production_info8,R24
	.dbline 4456
; 	   RAW_extra_bitstream_mode1_8 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[58];
	lds R24,_SPI_data_buffer+58
	andi R24,128
	sts _RAW_extra_bitstream_mode1_8,R24
	.dbline 4457
; 	   RAW_extra_bitstream_mode2_8 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[74];
	lds R24,_SPI_data_buffer+74
	andi R24,128
	sts _RAW_extra_bitstream_mode2_8,R24
	.dbline 4459
; 	   
; 	   RAW_original_bitstream8 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[75];
	lds R24,_SPI_data_buffer+75
	andi R24,64
	sts _RAW_original_bitstream8,R24
	.dbline 4460
; 	   RAW_copyright8 = COPYRIGHT_MASK & SPI_data_buffer[75];
	lds R24,_SPI_data_buffer+75
	andi R24,32
	sts _RAW_copyright8,R24
	.dbline 4461
; 	   RAW_DC_highpass_filter8 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[75];
	lds R24,_SPI_data_buffer+75
	andi R24,16
	sts _RAW_DC_highpass_filter8,R24
	.dbline 4462
; 	   RAW_bandwidth_lowpass_filter8 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[75];
	lds R24,_SPI_data_buffer+75
	andi R24,8
	sts _RAW_bandwidth_lowpass_filter8,R24
	.dbline 4463
; 	   RAW_LFE_lowpass_filter8 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[75];
	lds R24,_SPI_data_buffer+75
	andi R24,4
	sts _RAW_LFE_lowpass_filter8,R24
	.dbline 4464
; 	   RAW_surround_3db_attn8 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[75];
	lds R24,_SPI_data_buffer+75
	andi R24,2
	sts _RAW_surround_3db_attn8,R24
	.dbline 4465
; 	   RAW_surround_90_phase_shift8 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[75];
	lds R24,_SPI_data_buffer+75
	andi R24,1
	sts _RAW_surround_90_phase_shift8,R24
	.dbline 4467
; 	   
; 	   if (RAW_extra_bitstream_mode1_8 != 0){
	lds R2,_RAW_extra_bitstream_mode1_8
	tst R2
	breq L1600
	.dbline 4467
	.dbline 4469
; 	   	  // bitstream information
; 		  RAW_DD_lt_rt_surround_mix8 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[58];
	lds R24,_SPI_data_buffer+58
	andi R24,56
	sts _RAW_DD_lt_rt_surround_mix8,R24
	.dbline 4470
; 	   	  RAW_DD_lt_rt_center_mix8 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[58];
	lds R24,_SPI_data_buffer+58
	andi R24,7
	sts _RAW_DD_lt_rt_center_mix8,R24
	.dbline 4471
; 	   	  RAW_DD_stereo_downmix8 = STEREO_DOWNMIX_MASK & SPI_data_buffer[59];
	lds R24,_SPI_data_buffer+59
	andi R24,192
	sts _RAW_DD_stereo_downmix8,R24
	.dbline 4472
; 	   	  RAW_DD_lo_ro_center_mix8 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[59];
	lds R24,_SPI_data_buffer+59
	andi R24,7
	sts _RAW_DD_lo_ro_center_mix8,R24
	.dbline 4473
; 	   	  RAW_DD_lo_ro_surround_mix8 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[59];
	lds R24,_SPI_data_buffer+59
	andi R24,56
	sts _RAW_DD_lo_ro_surround_mix8,R24
	.dbline 4474
; 	   	  }
L1600:
	.dbline 4475
; 	   if (RAW_extra_bitstream_mode2_8 != 0){
	lds R2,_RAW_extra_bitstream_mode2_8
	tst R2
	breq L1607
	.dbline 4475
	.dbline 4477
; 	   	  // bitstream #2 information
; 		  RAW_dolby_surround_ex8 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[74];
	lds R24,_SPI_data_buffer+74
	andi R24,96
	sts _RAW_dolby_surround_ex8,R24
	.dbline 4478
; 	   	  RAW_dolby_headphone8 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[74];
	lds R24,_SPI_data_buffer+74
	andi R24,24
	sts _RAW_dolby_headphone8,R24
	.dbline 4479
; 	   	  RAW_ad_converter8 = AD_CONVERTER_MASK & SPI_data_buffer[74];
	lds R24,_SPI_data_buffer+74
	andi R24,4
	sts _RAW_ad_converter8,R24
	.dbline 4480
; 	   	  RAW_dynamic_range_gain_exist8 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[74];
	lds R24,_SPI_data_buffer+74
	andi R24,2
	sts _RAW_dynamic_range_gain_exist8,R24
	.dbline 4481
; 	   	  RAW_compression_gain_exist8 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[74];
	lds R24,_SPI_data_buffer+74
	andi R24,1
	sts _RAW_compression_gain_exist8,R24
	.dbline 4482
; 	   	  RAW_dynamic_range_gain8 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[91];
	lds R24,_SPI_data_buffer+91
	andi R24,255
	sts _RAW_dynamic_range_gain8,R24
	.dbline 4483
; 	   	  RAW_compression_gain8 = COMPRESSION_GAIN_MASK & SPI_data_buffer[90];
	lds R24,_SPI_data_buffer+90
	andi R24,255
	sts _RAW_compression_gain8,R24
	.dbline 4484
; 	   	  }
L1607:
	.dbline 4485
; 	    if (RAW_audio_production_info8 != 0){
	lds R2,_RAW_audio_production_info8
	tst R2
	breq L1616
	.dbline 4485
	.dbline 4487
; 	   	  // audio production information
; 		  RAW_DD_mix_level8 = MIX_LEVEL_MASK & SPI_data_buffer[42];
	lds R24,_SPI_data_buffer+42
	andi R24,62
	sts _RAW_DD_mix_level8,R24
	.dbline 4488
; 	   	  RAW_DD_room_type8 = ROOM_TYPE_MASK & SPI_data_buffer[42];
	lds R24,_SPI_data_buffer+42
	andi R24,192
	sts _RAW_DD_room_type8,R24
	.dbline 4489
; 	   	  }
L1616:
	.dbline 4490
; 	   }
L1578:
	.dbline 4492
	lds R24,_SPI_data_buffer+4
	andi R24,127
	sts _RAW_DD_description1,R24
	.dbline 4493
	lds R24,_SPI_data_buffer+5
	andi R24,127
	sts _RAW_DD_description2,R24
	.dbline 4494
	lds R24,_SPI_data_buffer+6
	andi R24,127
	sts _RAW_DD_description3,R24
	.dbline 4495
	lds R24,_SPI_data_buffer+7
	andi R24,127
	sts _RAW_DD_description4,R24
	.dbline 4496
	lds R24,_SPI_data_buffer+8
	andi R24,127
	sts _RAW_DD_description5,R24
	.dbline 4497
	lds R24,_SPI_data_buffer+9
	andi R24,127
	sts _RAW_DD_description6,R24
	.dbline 4498
	lds R24,_SPI_data_buffer+10
	andi R24,127
	sts _RAW_DD_description7,R24
	.dbline 4499
	lds R24,_SPI_data_buffer+11
	andi R24,127
	sts _RAW_DD_description8,R24
	.dbline 4502
	clr R2
	sts _buffer_full,R2
	.dbline 4503
	lds R24,_buffer_count
	subi R24,255    ; addi 1
	sts _buffer_count,R24
	.dbline 4505
	xcall _SPI_enable
	.dbline 4506
L1277:
	.dbline -2
L1276:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Metadata_translation _Metadata_translation fV
	.even
_Metadata_translation::
	.dbline -1
	.dbline 4510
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
	.dbline 4511
;  Dolby_Bitstream_Format_Conversion();
	xcall _Dolby_Bitstream_Format_Conversion
	.dbline 4512
;  Dolby_Program_Configuration_Conversion();
	xcall _Dolby_Program_Configuration_Conversion
	.dbline 4513
;  Dolby_Digital_Program_Configuration_Conversion();
	xcall _Dolby_Digital_Program_Configuration_Conversion
	.dbline 4514
;  Dolby_Digital_Data_Rate_Conversion();
	xcall _Dolby_Digital_Data_Rate_Conversion
	.dbline 4515
;  Dolby_Frame_Rate_Conversion();
	xcall _Dolby_Frame_Rate_Conversion
	.dbline 4516
;  dolby_samplerate = Dolby_SampleRate_Conversion(RAW_dolby_samplerate);
	lds R16,_RAW_dolby_samplerate
	xcall _Dolby_SampleRate_Conversion
	sts _dolby_samplerate,R16
	.dbline 4517
;  bit_depth = RAW_bitstream_format;
	lds R2,_RAW_bitstream_format
	sts _bit_depth,R2
	.dbline 4519
;  
;  if (ProgramNumber == NO1){
	lds R24,_ProgramNumber
	cpi R24,49
	breq X58
	xjmp L1629
X58:
	.dbline 4519
	.dbline 4520
;  	Dolby_Dialogue_Normalization_Conversion1();
	xcall _Dolby_Dialogue_Normalization_Conversion1
	.dbline 4521
;  	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel1);
	lds R16,_RAW_center_mixlevel1
	xcall _Center_Mixlevel_Conversion
	sts _center_mixlevel,R16
	.dbline 4522
; 	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel1);
	lds R16,_RAW_surround_mixlevel1
	xcall _Surround_Mixlevel_Conversion
	sts _surround_mixlevel,R16
	.dbline 4523
; 	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode1);
	lds R16,_RAW_dolby_bitstream_mode1
	xcall _Dolby_Bitstream_Conversion
	sts _dolby_bitstream_mode,R16
	.dbline 4524
; 	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode1);
	lds R16,_RAW_dolby_surround_mode1
	xcall _Dolby_Surround_Conversion
	sts _dolby_surround_mode,R16
	.dbline 4525
; 	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation1);
	lds R16,_RAW_rf_overmodulation1
	xcall _RF_Overmodulation_Conversion
	sts _rf_overmodulation,R16
	.dbline 4526
; 	begin_gain = Begin_Gain_Conversion(RAW_begin_gain1_1, RAW_begin_gain1_2);
	lds R18,_RAW_begin_gain1_2
	lds R16,_RAW_begin_gain1_1
	xcall _Begin_Gain_Conversion
	sts _begin_gain+1,R17
	sts _begin_gain,R16
	.dbline 4527
; 	end_gain = End_Gain_Conversion(RAW_end_gain1_1, RAW_end_gain1_2);
	lds R18,_RAW_end_gain1_2
	lds R16,_RAW_end_gain1_1
	xcall _End_Gain_Conversion
	sts _end_gain+1,R17
	sts _end_gain,R16
	.dbline 4529
; 	
; 	original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream1);
	lds R16,_RAW_original_bitstream1
	xcall _Original_Bitstream_Conversion
	sts _original_bitstream,R16
	.dbline 4530
; 	copyright = Copyright_Conversion(RAW_copyright1);
	lds R16,_RAW_copyright1
	xcall _Copyright_Conversion
	sts _copyright,R16
	.dbline 4531
; 	DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter1);
	lds R16,_RAW_DC_highpass_filter1
	xcall _DC_Highpass_Filter_Conversion
	sts _DC_highpass_filter,R16
	.dbline 4532
; 	bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter1);
	lds R16,_RAW_bandwidth_lowpass_filter1
	xcall _Bandwidth_Lowpass_Filter_Conversion
	sts _bandwidth_lowpass_filter,R16
	.dbline 4533
; 	LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter1);
	lds R16,_RAW_LFE_lowpass_filter1
	xcall _LFE_Lowpass_Filter_Conversion
	sts _LFE_lowpass_filter,R16
	.dbline 4534
; 	surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn1);
	lds R16,_RAW_surround_3db_attn1
	xcall _Surround_3db_Attn_Conversion
	sts _surround_3db_attn,R16
	.dbline 4535
; 	surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift1);
	lds R16,_RAW_surround_90_phase_shift1
	xcall _Surround_Phase_Shift_Conversion
	sts _surround_90_phase_shift,R16
	.dbline 4537
; 	   
; 	if (RAW_extra_bitstream_mode1_1 != 0){
	lds R2,_RAW_extra_bitstream_mode1_1
	tst R2
	breq L1631
	.dbline 4537
	.dbline 4538
; 	   DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix1);
	lds R16,_RAW_DD_stereo_downmix1
	xcall _Dolby_Stereo_Downmix_Conversion
	sts _DD_stereo_downmix,R16
	.dbline 4539
; 	   if (DD_stereo_downmix != 0){
	tst R16
	breq L1633
	.dbline 4539
	.dbline 4540
; 	   	  DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix1);
	lds R16,_RAW_DD_lt_rt_surround_mix1
	xcall _Dolby_Lt_Rt_Surround_Conversion
	sts _DD_lt_rt_surround_mix,R16
	.dbline 4541
; 	   	  DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix1);
	lds R16,_RAW_DD_lt_rt_center_mix1
	xcall _Dolby_Lt_Rt_Center_Conversion
	sts _DD_lt_rt_center_mix,R16
	.dbline 4542
; 	   	  DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix1);
	lds R16,_RAW_DD_lo_ro_center_mix1
	xcall _Dolby_Lo_Ro_Center_Conversion
	sts _DD_lo_ro_center_mix,R16
	.dbline 4543
; 	   	  DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix1);
	lds R16,_RAW_DD_lo_ro_surround_mix1
	xcall _Dolby_Lo_Ro_Surround_Conversion
	sts _DD_lo_ro_surround_mix,R16
	.dbline 4544
; 		  }
	xjmp L1632
L1633:
	.dbline 4545
; 	   else{
	.dbline 4546
; 	   	  DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 4547
; 	   	  DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 4548
; 	   	  DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 4549
; 	   	  DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 4550
; 	   	  }
	.dbline 4551
; 	   }
	xjmp L1632
L1631:
	.dbline 4552
; 	else{
	.dbline 4553
; 	   DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 4554
; 	   DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 4555
; 	   DD_stereo_downmix = NOT_AVAILABLE;
	sts _DD_stereo_downmix,R24
	.dbline 4556
; 	   DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 4557
; 	   DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 4558
; 	   }
L1632:
	.dbline 4560
; 	   
; 	if (RAW_extra_bitstream_mode2_1 != 0){
	lds R2,_RAW_extra_bitstream_mode2_1
	tst R2
	breq L1635
	.dbline 4560
	.dbline 4561
; 	   dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex1);
	lds R16,_RAW_dolby_surround_ex1
	xcall _Dolby_Surround_Ex_Conversion
	sts _dolby_surround_ex,R16
	.dbline 4562
; 	   dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone1);
	lds R16,_RAW_dolby_headphone1
	xcall _Dolby_Headphone_Conversion
	sts _dolby_headphone,R16
	.dbline 4563
; 	   ad_converter = AD_Converter_Conversion(RAW_ad_converter1);
	lds R16,_RAW_ad_converter1
	xcall _AD_Converter_Conversion
	sts _ad_converter,R16
	.dbline 4564
; 	   if (RAW_dynamic_range_gain_exist1 != 0)
	lds R2,_RAW_dynamic_range_gain_exist1
	tst R2
	breq L1637
	.dbline 4565
; 	   	  dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain1);
	lds R16,_RAW_dynamic_range_gain1
	xcall _Dynamic_Range_Gain_Conversion
	sts _dynamic_range_gain,R16
	xjmp L1638
L1637:
	.dbline 4567
; 	   else
; 	   	  dynamic_range_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _dynamic_range_gain,R24
L1638:
	.dbline 4569
; 	   
; 	   if (RAW_compression_gain_exist1 != 0)
	lds R2,_RAW_compression_gain_exist1
	tst R2
	breq L1639
	.dbline 4570
; 	   	  compression_gain = Compression_Gain_Conversion(RAW_compression_gain1);
	lds R16,_RAW_compression_gain1
	xcall _Compression_Gain_Conversion
	sts _compression_gain,R16
	xjmp L1636
L1639:
	.dbline 4572
; 	   else
; 	   	  compression_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _compression_gain,R24
	.dbline 4573
; 	   }
	xjmp L1636
L1635:
	.dbline 4574
; 	else{
	.dbline 4575
; 	   dolby_surround_ex = NOT_AVAILABLE;
	ldi R24,255
	sts _dolby_surround_ex,R24
	.dbline 4576
; 	   dolby_headphone = NOT_AVAILABLE;
	sts _dolby_headphone,R24
	.dbline 4577
; 	   ad_converter = NOT_AVAILABLE;
	sts _ad_converter,R24
	.dbline 4578
; 	   dynamic_range_gain = NOT_AVAILABLE;
	sts _dynamic_range_gain,R24
	.dbline 4579
; 	   compression_gain = NOT_AVAILABLE;
	sts _compression_gain,R24
	.dbline 4580
; 	   }
L1636:
	.dbline 4582
; 	   
; 	if (RAW_audio_production_info1 != 0){
	lds R2,_RAW_audio_production_info1
	tst R2
	breq L1641
	.dbline 4582
	.dbline 4583
; 	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level1);
	lds R16,_RAW_DD_mix_level1
	xcall _Dolby_MixLevel_Conversion
	sts _mixlevel,R16
	.dbline 4584
; 	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type1);
	lds R16,_RAW_DD_room_type1
	xcall _Dolby_RoomType_Conversion
	sts _room_type,R16
	.dbline 4585
; 	   }
	xjmp L1642
L1641:
	.dbline 4586
; 	else{
	.dbline 4587
; 	   mixlevel = NOT_AVAILABLE;
	ldi R24,255
	sts _mixlevel,R24
	.dbline 4588
; 	   room_type = NOT_AVAILABLE;
	sts _room_type,R24
	.dbline 4589
; 	   }	
L1642:
	.dbline 4590
; 	}
L1629:
	.dbline 4591
;  if (ProgramNumber == NO2){
	lds R24,_ProgramNumber
	cpi R24,50
	breq X59
	xjmp L1643
X59:
	.dbline 4591
	.dbline 4592
;  	Dolby_Dialogue_Normalization_Conversion2();
	xcall _Dolby_Dialogue_Normalization_Conversion2
	.dbline 4593
; 	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel2);
	lds R16,_RAW_center_mixlevel2
	xcall _Center_Mixlevel_Conversion
	sts _center_mixlevel,R16
	.dbline 4594
; 	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel2);
	lds R16,_RAW_surround_mixlevel2
	xcall _Surround_Mixlevel_Conversion
	sts _surround_mixlevel,R16
	.dbline 4595
; 	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode2);
	lds R16,_RAW_dolby_bitstream_mode2
	xcall _Dolby_Bitstream_Conversion
	sts _dolby_bitstream_mode,R16
	.dbline 4596
; 	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode2);
	lds R16,_RAW_dolby_surround_mode2
	xcall _Dolby_Surround_Conversion
	sts _dolby_surround_mode,R16
	.dbline 4597
; 	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation2);
	lds R16,_RAW_rf_overmodulation2
	xcall _RF_Overmodulation_Conversion
	sts _rf_overmodulation,R16
	.dbline 4598
; 	begin_gain = Begin_Gain_Conversion(RAW_begin_gain2_1, RAW_begin_gain2_2);
	lds R18,_RAW_begin_gain2_2
	lds R16,_RAW_begin_gain2_1
	xcall _Begin_Gain_Conversion
	sts _begin_gain+1,R17
	sts _begin_gain,R16
	.dbline 4599
; 	end_gain = End_Gain_Conversion(RAW_end_gain2_1, RAW_end_gain2_2);
	lds R18,_RAW_end_gain2_2
	lds R16,_RAW_end_gain2_1
	xcall _End_Gain_Conversion
	sts _end_gain+1,R17
	sts _end_gain,R16
	.dbline 4600
; 	original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream2);
	lds R16,_RAW_original_bitstream2
	xcall _Original_Bitstream_Conversion
	sts _original_bitstream,R16
	.dbline 4601
; 	copyright = Copyright_Conversion(RAW_copyright2);
	lds R16,_RAW_copyright2
	xcall _Copyright_Conversion
	sts _copyright,R16
	.dbline 4602
; 	DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter2);
	lds R16,_RAW_DC_highpass_filter2
	xcall _DC_Highpass_Filter_Conversion
	sts _DC_highpass_filter,R16
	.dbline 4603
; 	bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter2);
	lds R16,_RAW_bandwidth_lowpass_filter2
	xcall _Bandwidth_Lowpass_Filter_Conversion
	sts _bandwidth_lowpass_filter,R16
	.dbline 4604
; 	LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter2);
	lds R16,_RAW_LFE_lowpass_filter2
	xcall _LFE_Lowpass_Filter_Conversion
	sts _LFE_lowpass_filter,R16
	.dbline 4605
; 	surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn2);
	lds R16,_RAW_surround_3db_attn2
	xcall _Surround_3db_Attn_Conversion
	sts _surround_3db_attn,R16
	.dbline 4606
; 	surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift2);
	lds R16,_RAW_surround_90_phase_shift2
	xcall _Surround_Phase_Shift_Conversion
	sts _surround_90_phase_shift,R16
	.dbline 4609
; 	 
; 	
; 	if (RAW_extra_bitstream_mode1_2 != 0){
	lds R2,_RAW_extra_bitstream_mode1_2
	tst R2
	breq L1645
	.dbline 4609
	.dbline 4610
; 	   DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix2);
	lds R16,_RAW_DD_stereo_downmix2
	xcall _Dolby_Stereo_Downmix_Conversion
	sts _DD_stereo_downmix,R16
	.dbline 4611
; 	   if (DD_stereo_downmix != 0){
	tst R16
	breq L1647
	.dbline 4611
	.dbline 4612
; 	   	  DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix2);
	lds R16,_RAW_DD_lt_rt_surround_mix2
	xcall _Dolby_Lt_Rt_Surround_Conversion
	sts _DD_lt_rt_surround_mix,R16
	.dbline 4613
; 	   	  DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix2);
	lds R16,_RAW_DD_lt_rt_center_mix2
	xcall _Dolby_Lt_Rt_Center_Conversion
	sts _DD_lt_rt_center_mix,R16
	.dbline 4614
; 	   	  DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix2);
	lds R16,_RAW_DD_lo_ro_center_mix2
	xcall _Dolby_Lo_Ro_Center_Conversion
	sts _DD_lo_ro_center_mix,R16
	.dbline 4615
; 	   	  DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix2);
	lds R16,_RAW_DD_lo_ro_surround_mix2
	xcall _Dolby_Lo_Ro_Surround_Conversion
	sts _DD_lo_ro_surround_mix,R16
	.dbline 4616
; 		  }
	xjmp L1646
L1647:
	.dbline 4617
; 	   else{
	.dbline 4618
; 	   	  DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 4619
; 	   	  DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 4620
; 	   	  DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 4621
; 	   	  DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 4622
; 	   	  }
	.dbline 4623
; 	   }
	xjmp L1646
L1645:
	.dbline 4624
; 	else{
	.dbline 4625
; 	   DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 4626
; 	   DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 4627
; 	   DD_stereo_downmix = NOT_AVAILABLE;
	sts _DD_stereo_downmix,R24
	.dbline 4628
; 	   DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 4629
; 	   DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 4630
; 	   }
L1646:
	.dbline 4632
; 	   
; 	if (RAW_extra_bitstream_mode2_2 != 0){
	lds R2,_RAW_extra_bitstream_mode2_2
	tst R2
	breq L1649
	.dbline 4632
	.dbline 4633
; 	   dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex2);
	lds R16,_RAW_dolby_surround_ex2
	xcall _Dolby_Surround_Ex_Conversion
	sts _dolby_surround_ex,R16
	.dbline 4634
; 	   dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone2);
	lds R16,_RAW_dolby_headphone2
	xcall _Dolby_Headphone_Conversion
	sts _dolby_headphone,R16
	.dbline 4635
; 	   ad_converter = AD_Converter_Conversion(RAW_ad_converter2);
	lds R16,_RAW_ad_converter2
	xcall _AD_Converter_Conversion
	sts _ad_converter,R16
	.dbline 4636
; 	   if (RAW_dynamic_range_gain_exist2 != 0)
	lds R2,_RAW_dynamic_range_gain_exist2
	tst R2
	breq L1651
	.dbline 4637
; 	   	  dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain2);
	lds R16,_RAW_dynamic_range_gain2
	xcall _Dynamic_Range_Gain_Conversion
	sts _dynamic_range_gain,R16
	xjmp L1652
L1651:
	.dbline 4639
; 	   else
; 	   	  dynamic_range_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _dynamic_range_gain,R24
L1652:
	.dbline 4641
; 		  
; 	   if (RAW_compression_gain_exist2 != 0)
	lds R2,_RAW_compression_gain_exist2
	tst R2
	breq L1653
	.dbline 4642
; 	   	  compression_gain = Compression_Gain_Conversion(RAW_compression_gain2);
	lds R16,_RAW_compression_gain2
	xcall _Compression_Gain_Conversion
	sts _compression_gain,R16
	xjmp L1650
L1653:
	.dbline 4644
; 	   else
; 	   	  compression_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _compression_gain,R24
	.dbline 4645
; 	   }
	xjmp L1650
L1649:
	.dbline 4646
; 	else{
	.dbline 4647
; 	   dolby_surround_ex = NOT_AVAILABLE;
	ldi R24,255
	sts _dolby_surround_ex,R24
	.dbline 4648
; 	   dolby_headphone = NOT_AVAILABLE;
	sts _dolby_headphone,R24
	.dbline 4649
; 	   ad_converter = NOT_AVAILABLE;
	sts _ad_converter,R24
	.dbline 4650
; 	   dynamic_range_gain = NOT_AVAILABLE;
	sts _dynamic_range_gain,R24
	.dbline 4651
; 	   compression_gain = NOT_AVAILABLE;
	sts _compression_gain,R24
	.dbline 4652
; 	   }
L1650:
	.dbline 4654
; 	   
; 	if (RAW_audio_production_info2 != 0){
	lds R2,_RAW_audio_production_info2
	tst R2
	breq L1655
	.dbline 4654
	.dbline 4655
; 	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level2);
	lds R16,_RAW_DD_mix_level2
	xcall _Dolby_MixLevel_Conversion
	sts _mixlevel,R16
	.dbline 4656
; 	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type2);
	lds R16,_RAW_DD_room_type2
	xcall _Dolby_RoomType_Conversion
	sts _room_type,R16
	.dbline 4657
; 	   }
	xjmp L1656
L1655:
	.dbline 4658
; 	else{
	.dbline 4659
; 	   mixlevel = NOT_AVAILABLE;
	ldi R24,255
	sts _mixlevel,R24
	.dbline 4660
; 	   room_type = NOT_AVAILABLE;
	sts _room_type,R24
	.dbline 4661
; 	   }
L1656:
	.dbline 4662
; 	}
L1643:
	.dbline 4663
;  if (ProgramNumber == NO3){
	lds R24,_ProgramNumber
	cpi R24,51
	breq X60
	xjmp L1657
X60:
	.dbline 4663
	.dbline 4664
;  	Dolby_Dialogue_Normalization_Conversion3();
	xcall _Dolby_Dialogue_Normalization_Conversion3
	.dbline 4665
; 	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel3);
	lds R16,_RAW_center_mixlevel3
	xcall _Center_Mixlevel_Conversion
	sts _center_mixlevel,R16
	.dbline 4666
; 	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel3);
	lds R16,_RAW_surround_mixlevel3
	xcall _Surround_Mixlevel_Conversion
	sts _surround_mixlevel,R16
	.dbline 4667
; 	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode3);
	lds R16,_RAW_dolby_bitstream_mode3
	xcall _Dolby_Bitstream_Conversion
	sts _dolby_bitstream_mode,R16
	.dbline 4668
; 	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode3);
	lds R16,_RAW_dolby_surround_mode3
	xcall _Dolby_Surround_Conversion
	sts _dolby_surround_mode,R16
	.dbline 4669
; 	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation3);
	lds R16,_RAW_rf_overmodulation3
	xcall _RF_Overmodulation_Conversion
	sts _rf_overmodulation,R16
	.dbline 4670
; 	begin_gain = Begin_Gain_Conversion(RAW_begin_gain3_1, RAW_begin_gain3_2);
	lds R18,_RAW_begin_gain3_2
	lds R16,_RAW_begin_gain3_1
	xcall _Begin_Gain_Conversion
	sts _begin_gain+1,R17
	sts _begin_gain,R16
	.dbline 4671
; 	end_gain = End_Gain_Conversion(RAW_end_gain3_1, RAW_end_gain3_2);
	lds R18,_RAW_end_gain3_2
	lds R16,_RAW_end_gain3_1
	xcall _End_Gain_Conversion
	sts _end_gain+1,R17
	sts _end_gain,R16
	.dbline 4672
; 	original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream3);
	lds R16,_RAW_original_bitstream3
	xcall _Original_Bitstream_Conversion
	sts _original_bitstream,R16
	.dbline 4673
; 	copyright = Copyright_Conversion(RAW_copyright3);
	lds R16,_RAW_copyright3
	xcall _Copyright_Conversion
	sts _copyright,R16
	.dbline 4674
; 	DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter3);
	lds R16,_RAW_DC_highpass_filter3
	xcall _DC_Highpass_Filter_Conversion
	sts _DC_highpass_filter,R16
	.dbline 4675
; 	bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter3);
	lds R16,_RAW_bandwidth_lowpass_filter3
	xcall _Bandwidth_Lowpass_Filter_Conversion
	sts _bandwidth_lowpass_filter,R16
	.dbline 4676
; 	LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter3);
	lds R16,_RAW_LFE_lowpass_filter3
	xcall _LFE_Lowpass_Filter_Conversion
	sts _LFE_lowpass_filter,R16
	.dbline 4677
; 	surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn3);
	lds R16,_RAW_surround_3db_attn3
	xcall _Surround_3db_Attn_Conversion
	sts _surround_3db_attn,R16
	.dbline 4678
; 	surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift3);
	lds R16,_RAW_surround_90_phase_shift3
	xcall _Surround_Phase_Shift_Conversion
	sts _surround_90_phase_shift,R16
	.dbline 4680
; 	   
; 	if (RAW_extra_bitstream_mode1_3 != 0){
	lds R2,_RAW_extra_bitstream_mode1_3
	tst R2
	breq L1659
	.dbline 4680
	.dbline 4681
; 	   DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix3);
	lds R16,_RAW_DD_stereo_downmix3
	xcall _Dolby_Stereo_Downmix_Conversion
	sts _DD_stereo_downmix,R16
	.dbline 4682
; 	   if (DD_stereo_downmix != 0){
	tst R16
	breq L1661
	.dbline 4682
	.dbline 4683
; 	   	  DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix3);
	lds R16,_RAW_DD_lt_rt_surround_mix3
	xcall _Dolby_Lt_Rt_Surround_Conversion
	sts _DD_lt_rt_surround_mix,R16
	.dbline 4684
; 	   	  DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix3);
	lds R16,_RAW_DD_lt_rt_center_mix3
	xcall _Dolby_Lt_Rt_Center_Conversion
	sts _DD_lt_rt_center_mix,R16
	.dbline 4685
; 	   	  DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix3);
	lds R16,_RAW_DD_lo_ro_center_mix3
	xcall _Dolby_Lo_Ro_Center_Conversion
	sts _DD_lo_ro_center_mix,R16
	.dbline 4686
; 	   	  DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix3);
	lds R16,_RAW_DD_lo_ro_surround_mix3
	xcall _Dolby_Lo_Ro_Surround_Conversion
	sts _DD_lo_ro_surround_mix,R16
	.dbline 4687
; 	   	  }
	xjmp L1660
L1661:
	.dbline 4688
; 	   else{
	.dbline 4689
; 	   	  DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 4690
; 	   	  DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 4691
; 	   	  DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 4692
; 	   	  DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 4693
; 	   	  }
	.dbline 4694
; 	   }	
	xjmp L1660
L1659:
	.dbline 4695
; 	else{
	.dbline 4696
; 	   DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 4697
; 	   DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 4698
; 	   DD_stereo_downmix = NOT_AVAILABLE;
	sts _DD_stereo_downmix,R24
	.dbline 4699
; 	   DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 4700
; 	   DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 4701
; 	   }
L1660:
	.dbline 4703
; 	   
; 	if (RAW_extra_bitstream_mode2_3 != 0){
	lds R2,_RAW_extra_bitstream_mode2_3
	tst R2
	breq L1663
	.dbline 4703
	.dbline 4704
; 	   dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex3);
	lds R16,_RAW_dolby_surround_ex3
	xcall _Dolby_Surround_Ex_Conversion
	sts _dolby_surround_ex,R16
	.dbline 4705
; 	   dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone3);
	lds R16,_RAW_dolby_headphone3
	xcall _Dolby_Headphone_Conversion
	sts _dolby_headphone,R16
	.dbline 4706
; 	   ad_converter = AD_Converter_Conversion(RAW_ad_converter3);
	lds R16,_RAW_ad_converter3
	xcall _AD_Converter_Conversion
	sts _ad_converter,R16
	.dbline 4707
; 	   if (RAW_dynamic_range_gain_exist3 != 0)
	lds R2,_RAW_dynamic_range_gain_exist3
	tst R2
	breq L1665
	.dbline 4708
; 	   	  dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain3);
	lds R16,_RAW_dynamic_range_gain3
	xcall _Dynamic_Range_Gain_Conversion
	sts _dynamic_range_gain,R16
	xjmp L1666
L1665:
	.dbline 4710
; 	   else
; 	   	  dynamic_range_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _dynamic_range_gain,R24
L1666:
	.dbline 4712
; 		  
; 	   if (RAW_compression_gain_exist3 != 0)
	lds R2,_RAW_compression_gain_exist3
	tst R2
	breq L1667
	.dbline 4713
; 	   	  compression_gain = Compression_Gain_Conversion(RAW_compression_gain3);
	lds R16,_RAW_compression_gain3
	xcall _Compression_Gain_Conversion
	sts _compression_gain,R16
	xjmp L1664
L1667:
	.dbline 4715
; 	   else
; 	   	  compression_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _compression_gain,R24
	.dbline 4716
; 	   }
	xjmp L1664
L1663:
	.dbline 4718
; 	
; 	else{
	.dbline 4719
; 	   dolby_surround_ex = NOT_AVAILABLE;
	ldi R24,255
	sts _dolby_surround_ex,R24
	.dbline 4720
; 	   dolby_headphone = NOT_AVAILABLE;
	sts _dolby_headphone,R24
	.dbline 4721
; 	   ad_converter = NOT_AVAILABLE;
	sts _ad_converter,R24
	.dbline 4722
; 	   dynamic_range_gain = NOT_AVAILABLE;
	sts _dynamic_range_gain,R24
	.dbline 4723
; 	   compression_gain = NOT_AVAILABLE;
	sts _compression_gain,R24
	.dbline 4724
; 	   }
L1664:
	.dbline 4725
; 	if (RAW_audio_production_info3 != 0){
	lds R2,_RAW_audio_production_info3
	tst R2
	breq L1669
	.dbline 4725
	.dbline 4726
; 	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level3);
	lds R16,_RAW_DD_mix_level3
	xcall _Dolby_MixLevel_Conversion
	sts _mixlevel,R16
	.dbline 4727
; 	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type3);
	lds R16,_RAW_DD_room_type3
	xcall _Dolby_RoomType_Conversion
	sts _room_type,R16
	.dbline 4728
; 	   }
	xjmp L1670
L1669:
	.dbline 4729
; 	else{
	.dbline 4730
; 	   mixlevel = NOT_AVAILABLE;
	ldi R24,255
	sts _mixlevel,R24
	.dbline 4731
; 	   room_type = NOT_AVAILABLE;
	sts _room_type,R24
	.dbline 4732
; 	   }
L1670:
	.dbline 4734
; 	
; 	}
L1657:
	.dbline 4735
;  if (ProgramNumber == NO4){
	lds R24,_ProgramNumber
	cpi R24,52
	breq X61
	xjmp L1671
X61:
	.dbline 4735
	.dbline 4736
;  	Dolby_Dialogue_Normalization_Conversion4();
	xcall _Dolby_Dialogue_Normalization_Conversion4
	.dbline 4737
; 	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel4);
	lds R16,_RAW_center_mixlevel4
	xcall _Center_Mixlevel_Conversion
	sts _center_mixlevel,R16
	.dbline 4738
; 	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel4);
	lds R16,_RAW_surround_mixlevel4
	xcall _Surround_Mixlevel_Conversion
	sts _surround_mixlevel,R16
	.dbline 4739
; 	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode4);
	lds R16,_RAW_dolby_bitstream_mode4
	xcall _Dolby_Bitstream_Conversion
	sts _dolby_bitstream_mode,R16
	.dbline 4740
; 	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode4);
	lds R16,_RAW_dolby_surround_mode4
	xcall _Dolby_Surround_Conversion
	sts _dolby_surround_mode,R16
	.dbline 4741
; 	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation4);
	lds R16,_RAW_rf_overmodulation4
	xcall _RF_Overmodulation_Conversion
	sts _rf_overmodulation,R16
	.dbline 4742
; 	begin_gain = Begin_Gain_Conversion(RAW_begin_gain4_1, RAW_begin_gain4_2);
	lds R18,_RAW_begin_gain4_2
	lds R16,_RAW_begin_gain4_1
	xcall _Begin_Gain_Conversion
	sts _begin_gain+1,R17
	sts _begin_gain,R16
	.dbline 4743
; 	end_gain = End_Gain_Conversion(RAW_end_gain4_1, RAW_end_gain4_2);
	lds R18,_RAW_end_gain4_2
	lds R16,_RAW_end_gain4_1
	xcall _End_Gain_Conversion
	sts _end_gain+1,R17
	sts _end_gain,R16
	.dbline 4744
; 	original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream4);
	lds R16,_RAW_original_bitstream4
	xcall _Original_Bitstream_Conversion
	sts _original_bitstream,R16
	.dbline 4745
; 	copyright = Copyright_Conversion(RAW_copyright4);
	lds R16,_RAW_copyright4
	xcall _Copyright_Conversion
	sts _copyright,R16
	.dbline 4746
; 	DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter4);
	lds R16,_RAW_DC_highpass_filter4
	xcall _DC_Highpass_Filter_Conversion
	sts _DC_highpass_filter,R16
	.dbline 4747
; 	bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter4);
	lds R16,_RAW_bandwidth_lowpass_filter4
	xcall _Bandwidth_Lowpass_Filter_Conversion
	sts _bandwidth_lowpass_filter,R16
	.dbline 4748
; 	LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter4);
	lds R16,_RAW_LFE_lowpass_filter4
	xcall _LFE_Lowpass_Filter_Conversion
	sts _LFE_lowpass_filter,R16
	.dbline 4749
; 	surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn4);
	lds R16,_RAW_surround_3db_attn4
	xcall _Surround_3db_Attn_Conversion
	sts _surround_3db_attn,R16
	.dbline 4750
; 	surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift4);
	lds R16,_RAW_surround_90_phase_shift4
	xcall _Surround_Phase_Shift_Conversion
	sts _surround_90_phase_shift,R16
	.dbline 4752
; 	   
; 	if (RAW_extra_bitstream_mode1_4 != 0){
	lds R2,_RAW_extra_bitstream_mode1_4
	tst R2
	breq L1673
	.dbline 4752
	.dbline 4753
; 	   DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix4);
	lds R16,_RAW_DD_stereo_downmix4
	xcall _Dolby_Stereo_Downmix_Conversion
	sts _DD_stereo_downmix,R16
	.dbline 4754
; 	   if (DD_stereo_downmix != 0){
	tst R16
	breq L1675
	.dbline 4754
	.dbline 4755
; 	   	  DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix4);
	lds R16,_RAW_DD_lt_rt_surround_mix4
	xcall _Dolby_Lt_Rt_Surround_Conversion
	sts _DD_lt_rt_surround_mix,R16
	.dbline 4756
; 	   	  DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix4);
	lds R16,_RAW_DD_lt_rt_center_mix4
	xcall _Dolby_Lt_Rt_Center_Conversion
	sts _DD_lt_rt_center_mix,R16
	.dbline 4757
; 	   	  DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix4);
	lds R16,_RAW_DD_lo_ro_center_mix4
	xcall _Dolby_Lo_Ro_Center_Conversion
	sts _DD_lo_ro_center_mix,R16
	.dbline 4758
; 	   	  DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix4);
	lds R16,_RAW_DD_lo_ro_surround_mix4
	xcall _Dolby_Lo_Ro_Surround_Conversion
	sts _DD_lo_ro_surround_mix,R16
	.dbline 4759
; 		  }
	xjmp L1674
L1675:
	.dbline 4760
; 	   else{
	.dbline 4761
; 	      DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 4762
; 	   	  DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 4763
; 	   	  DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 4764
; 	   	  DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 4765
; 	   	  }
	.dbline 4766
; 	   }
	xjmp L1674
L1673:
	.dbline 4767
; 	else{
	.dbline 4768
; 	   DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 4769
; 	   DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 4770
; 	   DD_stereo_downmix = NOT_AVAILABLE;
	sts _DD_stereo_downmix,R24
	.dbline 4771
; 	   DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 4772
; 	   DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 4773
; 	   }
L1674:
	.dbline 4775
; 	   
; 	if (RAW_extra_bitstream_mode2_4 != 0){
	lds R2,_RAW_extra_bitstream_mode2_4
	tst R2
	breq L1677
	.dbline 4775
	.dbline 4776
; 	   dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex4);
	lds R16,_RAW_dolby_surround_ex4
	xcall _Dolby_Surround_Ex_Conversion
	sts _dolby_surround_ex,R16
	.dbline 4777
; 	   dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone4);
	lds R16,_RAW_dolby_headphone4
	xcall _Dolby_Headphone_Conversion
	sts _dolby_headphone,R16
	.dbline 4778
; 	   ad_converter = AD_Converter_Conversion(RAW_ad_converter4);
	lds R16,_RAW_ad_converter4
	xcall _AD_Converter_Conversion
	sts _ad_converter,R16
	.dbline 4779
; 	   if (RAW_dynamic_range_gain_exist4 != 0)
	lds R2,_RAW_dynamic_range_gain_exist4
	tst R2
	breq L1679
	.dbline 4780
; 	   	  dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain4);
	lds R16,_RAW_dynamic_range_gain4
	xcall _Dynamic_Range_Gain_Conversion
	sts _dynamic_range_gain,R16
	xjmp L1680
L1679:
	.dbline 4782
; 	   else
; 	   	  dynamic_range_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _dynamic_range_gain,R24
L1680:
	.dbline 4784
; 		  
; 	   if (RAW_compression_gain_exist4 != 0)
	lds R2,_RAW_compression_gain_exist4
	tst R2
	breq L1681
	.dbline 4785
; 	   	  compression_gain = Compression_Gain_Conversion(RAW_compression_gain4);
	lds R16,_RAW_compression_gain4
	xcall _Compression_Gain_Conversion
	sts _compression_gain,R16
	xjmp L1678
L1681:
	.dbline 4787
; 	   else
; 	   	  compression_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _compression_gain,R24
	.dbline 4788
; 	   }
	xjmp L1678
L1677:
	.dbline 4789
; 	else{
	.dbline 4790
; 	   dolby_surround_ex = NOT_AVAILABLE;
	ldi R24,255
	sts _dolby_surround_ex,R24
	.dbline 4791
; 	   dolby_headphone = NOT_AVAILABLE;
	sts _dolby_headphone,R24
	.dbline 4792
; 	   ad_converter = NOT_AVAILABLE;
	sts _ad_converter,R24
	.dbline 4793
; 	   dynamic_range_gain = NOT_AVAILABLE;
	sts _dynamic_range_gain,R24
	.dbline 4794
; 	   compression_gain = NOT_AVAILABLE;
	sts _compression_gain,R24
	.dbline 4795
; 	   }
L1678:
	.dbline 4797
; 	
; 	if (RAW_audio_production_info4 != 0){
	lds R2,_RAW_audio_production_info4
	tst R2
	breq L1683
	.dbline 4797
	.dbline 4798
; 	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level4);
	lds R16,_RAW_DD_mix_level4
	xcall _Dolby_MixLevel_Conversion
	sts _mixlevel,R16
	.dbline 4799
; 	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type4);
	lds R16,_RAW_DD_room_type4
	xcall _Dolby_RoomType_Conversion
	sts _room_type,R16
	.dbline 4800
; 	   }
	xjmp L1684
L1683:
	.dbline 4801
; 	else{
	.dbline 4802
; 	   mixlevel = NOT_AVAILABLE;
	ldi R24,255
	sts _mixlevel,R24
	.dbline 4803
; 	   room_type = NOT_AVAILABLE;
	sts _room_type,R24
	.dbline 4804
; 	   }
L1684:
	.dbline 4805
; 	}
L1671:
	.dbline 4806
;  if (ProgramNumber == NO5){
	lds R24,_ProgramNumber
	cpi R24,53
	breq X62
	xjmp L1685
X62:
	.dbline 4806
	.dbline 4807
;  	Dolby_Dialogue_Normalization_Conversion5();
	xcall _Dolby_Dialogue_Normalization_Conversion5
	.dbline 4808
; 	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel5);
	lds R16,_RAW_center_mixlevel5
	xcall _Center_Mixlevel_Conversion
	sts _center_mixlevel,R16
	.dbline 4809
; 	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel5);
	lds R16,_RAW_surround_mixlevel5
	xcall _Surround_Mixlevel_Conversion
	sts _surround_mixlevel,R16
	.dbline 4810
; 	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode5);
	lds R16,_RAW_dolby_bitstream_mode5
	xcall _Dolby_Bitstream_Conversion
	sts _dolby_bitstream_mode,R16
	.dbline 4811
; 	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode5);
	lds R16,_RAW_dolby_surround_mode5
	xcall _Dolby_Surround_Conversion
	sts _dolby_surround_mode,R16
	.dbline 4812
; 	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation5);
	lds R16,_RAW_rf_overmodulation5
	xcall _RF_Overmodulation_Conversion
	sts _rf_overmodulation,R16
	.dbline 4813
; 	begin_gain = Begin_Gain_Conversion(RAW_begin_gain5_1, RAW_begin_gain5_2);
	lds R18,_RAW_begin_gain5_2
	lds R16,_RAW_begin_gain5_1
	xcall _Begin_Gain_Conversion
	sts _begin_gain+1,R17
	sts _begin_gain,R16
	.dbline 4814
; 	end_gain = End_Gain_Conversion(RAW_end_gain5_1, RAW_end_gain5_2);
	lds R18,_RAW_end_gain5_2
	lds R16,_RAW_end_gain5_1
	xcall _End_Gain_Conversion
	sts _end_gain+1,R17
	sts _end_gain,R16
	.dbline 4815
; 	original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream5);
	lds R16,_RAW_original_bitstream5
	xcall _Original_Bitstream_Conversion
	sts _original_bitstream,R16
	.dbline 4816
; 	copyright = Copyright_Conversion(RAW_copyright5);
	lds R16,_RAW_copyright5
	xcall _Copyright_Conversion
	sts _copyright,R16
	.dbline 4817
; 	DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter5);
	lds R16,_RAW_DC_highpass_filter5
	xcall _DC_Highpass_Filter_Conversion
	sts _DC_highpass_filter,R16
	.dbline 4818
; 	bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter5);
	lds R16,_RAW_bandwidth_lowpass_filter5
	xcall _Bandwidth_Lowpass_Filter_Conversion
	sts _bandwidth_lowpass_filter,R16
	.dbline 4819
; 	LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter5);
	lds R16,_RAW_LFE_lowpass_filter5
	xcall _LFE_Lowpass_Filter_Conversion
	sts _LFE_lowpass_filter,R16
	.dbline 4820
; 	surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn5);
	lds R16,_RAW_surround_3db_attn5
	xcall _Surround_3db_Attn_Conversion
	sts _surround_3db_attn,R16
	.dbline 4821
; 	surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift5);
	lds R16,_RAW_surround_90_phase_shift5
	xcall _Surround_Phase_Shift_Conversion
	sts _surround_90_phase_shift,R16
	.dbline 4823
; 	   
; 	if (RAW_extra_bitstream_mode1_5 != 0){
	lds R2,_RAW_extra_bitstream_mode1_5
	tst R2
	breq L1687
	.dbline 4823
	.dbline 4824
; 	   DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix5);
	lds R16,_RAW_DD_stereo_downmix5
	xcall _Dolby_Stereo_Downmix_Conversion
	sts _DD_stereo_downmix,R16
	.dbline 4825
; 	   if (DD_stereo_downmix != 0){
	tst R16
	breq L1689
	.dbline 4825
	.dbline 4826
; 	   	  DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix5);
	lds R16,_RAW_DD_lt_rt_surround_mix5
	xcall _Dolby_Lt_Rt_Surround_Conversion
	sts _DD_lt_rt_surround_mix,R16
	.dbline 4827
; 	   	  DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix5);
	lds R16,_RAW_DD_lt_rt_center_mix5
	xcall _Dolby_Lt_Rt_Center_Conversion
	sts _DD_lt_rt_center_mix,R16
	.dbline 4828
; 	   	  DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix5);
	lds R16,_RAW_DD_lo_ro_center_mix5
	xcall _Dolby_Lo_Ro_Center_Conversion
	sts _DD_lo_ro_center_mix,R16
	.dbline 4829
; 	   	  DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix5);
	lds R16,_RAW_DD_lo_ro_surround_mix5
	xcall _Dolby_Lo_Ro_Surround_Conversion
	sts _DD_lo_ro_surround_mix,R16
	.dbline 4830
; 	   	  }
	xjmp L1688
L1689:
	.dbline 4831
; 	   else{
	.dbline 4832
; 	      DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 4833
; 	   	  DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 4834
; 	   	  DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 4835
; 	   	  DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 4836
; 	   	  }
	.dbline 4837
; 	   }
	xjmp L1688
L1687:
	.dbline 4838
; 	else{
	.dbline 4839
; 	   DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 4840
; 	   DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 4841
; 	   DD_stereo_downmix = NOT_AVAILABLE;
	sts _DD_stereo_downmix,R24
	.dbline 4842
; 	   DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 4843
; 	   DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 4844
; 	   }
L1688:
	.dbline 4846
; 	   
; 	if (RAW_extra_bitstream_mode2_5 != 0){
	lds R2,_RAW_extra_bitstream_mode2_5
	tst R2
	breq L1691
	.dbline 4846
	.dbline 4847
; 	   dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex5);
	lds R16,_RAW_dolby_surround_ex5
	xcall _Dolby_Surround_Ex_Conversion
	sts _dolby_surround_ex,R16
	.dbline 4848
; 	   dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone5);
	lds R16,_RAW_dolby_headphone5
	xcall _Dolby_Headphone_Conversion
	sts _dolby_headphone,R16
	.dbline 4849
; 	   ad_converter = AD_Converter_Conversion(RAW_ad_converter5);
	lds R16,_RAW_ad_converter5
	xcall _AD_Converter_Conversion
	sts _ad_converter,R16
	.dbline 4850
; 	   if (RAW_dynamic_range_gain_exist5 != 0)
	lds R2,_RAW_dynamic_range_gain_exist5
	tst R2
	breq L1693
	.dbline 4851
; 	   	  dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain5);
	lds R16,_RAW_dynamic_range_gain5
	xcall _Dynamic_Range_Gain_Conversion
	sts _dynamic_range_gain,R16
	xjmp L1694
L1693:
	.dbline 4853
; 	   else
; 	   	  dynamic_range_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _dynamic_range_gain,R24
L1694:
	.dbline 4855
; 		  
; 	   if (RAW_compression_gain_exist5 != 0)
	lds R2,_RAW_compression_gain_exist5
	tst R2
	breq L1695
	.dbline 4856
; 	   	  compression_gain = Compression_Gain_Conversion(RAW_compression_gain5);
	lds R16,_RAW_compression_gain5
	xcall _Compression_Gain_Conversion
	sts _compression_gain,R16
	xjmp L1692
L1695:
	.dbline 4858
; 	   else
; 	   	  compression_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _compression_gain,R24
	.dbline 4859
; 	   }
	xjmp L1692
L1691:
	.dbline 4860
; 	else{
	.dbline 4861
; 	   dolby_surround_ex = NOT_AVAILABLE;
	ldi R24,255
	sts _dolby_surround_ex,R24
	.dbline 4862
; 	   dolby_headphone = NOT_AVAILABLE;
	sts _dolby_headphone,R24
	.dbline 4863
; 	   ad_converter = NOT_AVAILABLE;
	sts _ad_converter,R24
	.dbline 4864
; 	   dynamic_range_gain = NOT_AVAILABLE;
	sts _dynamic_range_gain,R24
	.dbline 4865
; 	   compression_gain = NOT_AVAILABLE;
	sts _compression_gain,R24
	.dbline 4866
; 	   }
L1692:
	.dbline 4868
; 	   
; 	if (RAW_audio_production_info5 != 0){
	lds R2,_RAW_audio_production_info5
	tst R2
	breq L1697
	.dbline 4868
	.dbline 4869
; 	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level5);
	lds R16,_RAW_DD_mix_level5
	xcall _Dolby_MixLevel_Conversion
	sts _mixlevel,R16
	.dbline 4870
; 	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type5);
	lds R16,_RAW_DD_room_type5
	xcall _Dolby_RoomType_Conversion
	sts _room_type,R16
	.dbline 4871
; 	   }
	xjmp L1698
L1697:
	.dbline 4872
; 	else{
	.dbline 4873
; 	   mixlevel = NOT_AVAILABLE;
	ldi R24,255
	sts _mixlevel,R24
	.dbline 4874
; 	   room_type = NOT_AVAILABLE;
	sts _room_type,R24
	.dbline 4875
; 	   }
L1698:
	.dbline 4876
; 	}
L1685:
	.dbline 4877
;  if (ProgramNumber == NO6){
	lds R24,_ProgramNumber
	cpi R24,54
	breq X63
	xjmp L1699
X63:
	.dbline 4877
	.dbline 4878
;  	Dolby_Dialogue_Normalization_Conversion6();
	xcall _Dolby_Dialogue_Normalization_Conversion6
	.dbline 4879
; 	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel6);
	lds R16,_RAW_center_mixlevel6
	xcall _Center_Mixlevel_Conversion
	sts _center_mixlevel,R16
	.dbline 4880
; 	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel6);
	lds R16,_RAW_surround_mixlevel6
	xcall _Surround_Mixlevel_Conversion
	sts _surround_mixlevel,R16
	.dbline 4881
; 	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode6);
	lds R16,_RAW_dolby_bitstream_mode6
	xcall _Dolby_Bitstream_Conversion
	sts _dolby_bitstream_mode,R16
	.dbline 4882
; 	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode6);
	lds R16,_RAW_dolby_surround_mode6
	xcall _Dolby_Surround_Conversion
	sts _dolby_surround_mode,R16
	.dbline 4883
; 	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation6);
	lds R16,_RAW_rf_overmodulation6
	xcall _RF_Overmodulation_Conversion
	sts _rf_overmodulation,R16
	.dbline 4884
; 	begin_gain = Begin_Gain_Conversion(RAW_begin_gain6_1, RAW_begin_gain6_2);
	lds R18,_RAW_begin_gain6_2
	lds R16,_RAW_begin_gain6_1
	xcall _Begin_Gain_Conversion
	sts _begin_gain+1,R17
	sts _begin_gain,R16
	.dbline 4885
; 	end_gain = End_Gain_Conversion(RAW_end_gain6_1, RAW_end_gain6_2);
	lds R18,_RAW_end_gain6_2
	lds R16,_RAW_end_gain6_1
	xcall _End_Gain_Conversion
	sts _end_gain+1,R17
	sts _end_gain,R16
	.dbline 4886
; 	original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream6);
	lds R16,_RAW_original_bitstream6
	xcall _Original_Bitstream_Conversion
	sts _original_bitstream,R16
	.dbline 4887
; 	copyright = Copyright_Conversion(RAW_copyright6);
	lds R16,_RAW_copyright6
	xcall _Copyright_Conversion
	sts _copyright,R16
	.dbline 4888
; 	DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter6);
	lds R16,_RAW_DC_highpass_filter6
	xcall _DC_Highpass_Filter_Conversion
	sts _DC_highpass_filter,R16
	.dbline 4889
; 	bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter6);
	lds R16,_RAW_bandwidth_lowpass_filter6
	xcall _Bandwidth_Lowpass_Filter_Conversion
	sts _bandwidth_lowpass_filter,R16
	.dbline 4890
; 	LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter6);
	lds R16,_RAW_LFE_lowpass_filter6
	xcall _LFE_Lowpass_Filter_Conversion
	sts _LFE_lowpass_filter,R16
	.dbline 4891
; 	surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn6);
	lds R16,_RAW_surround_3db_attn6
	xcall _Surround_3db_Attn_Conversion
	sts _surround_3db_attn,R16
	.dbline 4892
; 	surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift6);
	lds R16,_RAW_surround_90_phase_shift6
	xcall _Surround_Phase_Shift_Conversion
	sts _surround_90_phase_shift,R16
	.dbline 4894
; 	   
; 	if (RAW_extra_bitstream_mode1_6 != 0){
	lds R2,_RAW_extra_bitstream_mode1_6
	tst R2
	breq L1701
	.dbline 4894
	.dbline 4895
; 	   DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix6);
	lds R16,_RAW_DD_stereo_downmix6
	xcall _Dolby_Stereo_Downmix_Conversion
	sts _DD_stereo_downmix,R16
	.dbline 4896
; 	   if (DD_stereo_downmix != 0){
	tst R16
	breq L1703
	.dbline 4896
	.dbline 4897
; 	   	  DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix6);
	lds R16,_RAW_DD_lt_rt_surround_mix6
	xcall _Dolby_Lt_Rt_Surround_Conversion
	sts _DD_lt_rt_surround_mix,R16
	.dbline 4898
; 	   	  DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix6);
	lds R16,_RAW_DD_lt_rt_center_mix6
	xcall _Dolby_Lt_Rt_Center_Conversion
	sts _DD_lt_rt_center_mix,R16
	.dbline 4899
; 	   	  DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix6);
	lds R16,_RAW_DD_lo_ro_center_mix6
	xcall _Dolby_Lo_Ro_Center_Conversion
	sts _DD_lo_ro_center_mix,R16
	.dbline 4900
; 	   	  DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix6);
	lds R16,_RAW_DD_lo_ro_surround_mix6
	xcall _Dolby_Lo_Ro_Surround_Conversion
	sts _DD_lo_ro_surround_mix,R16
	.dbline 4901
; 		  }
	xjmp L1702
L1703:
	.dbline 4902
; 	   else{
	.dbline 4903
; 	      DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 4904
; 	   	  DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 4905
; 	   	  DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 4906
; 	   	  DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 4907
; 	   	  }
	.dbline 4908
; 	   }
	xjmp L1702
L1701:
	.dbline 4909
; 	else{
	.dbline 4910
; 	   DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 4911
; 	   DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 4912
; 	   DD_stereo_downmix = NOT_AVAILABLE;
	sts _DD_stereo_downmix,R24
	.dbline 4913
; 	   DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 4914
; 	   DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 4915
; 	   }
L1702:
	.dbline 4917
; 	   
; 	if (RAW_extra_bitstream_mode2_6 != 0){
	lds R2,_RAW_extra_bitstream_mode2_6
	tst R2
	breq L1705
	.dbline 4917
	.dbline 4918
; 	   dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex6);
	lds R16,_RAW_dolby_surround_ex6
	xcall _Dolby_Surround_Ex_Conversion
	sts _dolby_surround_ex,R16
	.dbline 4919
; 	   dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone6);
	lds R16,_RAW_dolby_headphone6
	xcall _Dolby_Headphone_Conversion
	sts _dolby_headphone,R16
	.dbline 4920
; 	   ad_converter = AD_Converter_Conversion(RAW_ad_converter6);
	lds R16,_RAW_ad_converter6
	xcall _AD_Converter_Conversion
	sts _ad_converter,R16
	.dbline 4921
; 	   if (RAW_dynamic_range_gain_exist6 != 0)
	lds R2,_RAW_dynamic_range_gain_exist6
	tst R2
	breq L1707
	.dbline 4922
; 	   	  dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain6);
	lds R16,_RAW_dynamic_range_gain6
	xcall _Dynamic_Range_Gain_Conversion
	sts _dynamic_range_gain,R16
	xjmp L1708
L1707:
	.dbline 4924
; 	   else
; 	   	  dynamic_range_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _dynamic_range_gain,R24
L1708:
	.dbline 4926
; 		  
; 	   if (RAW_compression_gain_exist6 != 0)
	lds R2,_RAW_compression_gain_exist6
	tst R2
	breq L1709
	.dbline 4927
; 	   	  compression_gain = Compression_Gain_Conversion(RAW_compression_gain6);
	lds R16,_RAW_compression_gain6
	xcall _Compression_Gain_Conversion
	sts _compression_gain,R16
	xjmp L1706
L1709:
	.dbline 4929
; 	   else
; 	   	  compression_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _compression_gain,R24
	.dbline 4930
; 	   }
	xjmp L1706
L1705:
	.dbline 4931
; 	else{
	.dbline 4932
; 	   dolby_surround_ex = NOT_AVAILABLE;
	ldi R24,255
	sts _dolby_surround_ex,R24
	.dbline 4933
; 	   dolby_headphone = NOT_AVAILABLE;
	sts _dolby_headphone,R24
	.dbline 4934
; 	   ad_converter = NOT_AVAILABLE;
	sts _ad_converter,R24
	.dbline 4935
; 	   dynamic_range_gain = NOT_AVAILABLE;
	sts _dynamic_range_gain,R24
	.dbline 4936
; 	   compression_gain = NOT_AVAILABLE;
	sts _compression_gain,R24
	.dbline 4937
; 	   }
L1706:
	.dbline 4938
; 	if (RAW_audio_production_info6 != 0){
	lds R2,_RAW_audio_production_info6
	tst R2
	breq L1711
	.dbline 4938
	.dbline 4939
; 	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level6);
	lds R16,_RAW_DD_mix_level6
	xcall _Dolby_MixLevel_Conversion
	sts _mixlevel,R16
	.dbline 4940
; 	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type6);
	lds R16,_RAW_DD_room_type6
	xcall _Dolby_RoomType_Conversion
	sts _room_type,R16
	.dbline 4941
; 	   }
	xjmp L1712
L1711:
	.dbline 4942
; 	else{
	.dbline 4943
; 	   mixlevel = NOT_AVAILABLE;
	ldi R24,255
	sts _mixlevel,R24
	.dbline 4944
; 	   room_type = NOT_AVAILABLE;
	sts _room_type,R24
	.dbline 4945
; 	   }
L1712:
	.dbline 4946
; 	}
L1699:
	.dbline 4947
;  if (ProgramNumber == NO7){
	lds R24,_ProgramNumber
	cpi R24,55
	breq X64
	xjmp L1713
X64:
	.dbline 4947
	.dbline 4948
;  	Dolby_Dialogue_Normalization_Conversion7();
	xcall _Dolby_Dialogue_Normalization_Conversion7
	.dbline 4949
; 	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel7);
	lds R16,_RAW_center_mixlevel7
	xcall _Center_Mixlevel_Conversion
	sts _center_mixlevel,R16
	.dbline 4950
; 	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel7);
	lds R16,_RAW_surround_mixlevel7
	xcall _Surround_Mixlevel_Conversion
	sts _surround_mixlevel,R16
	.dbline 4951
; 	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode7);
	lds R16,_RAW_dolby_bitstream_mode7
	xcall _Dolby_Bitstream_Conversion
	sts _dolby_bitstream_mode,R16
	.dbline 4952
; 	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode7);
	lds R16,_RAW_dolby_surround_mode7
	xcall _Dolby_Surround_Conversion
	sts _dolby_surround_mode,R16
	.dbline 4953
; 	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation7);
	lds R16,_RAW_rf_overmodulation7
	xcall _RF_Overmodulation_Conversion
	sts _rf_overmodulation,R16
	.dbline 4954
; 	begin_gain = Begin_Gain_Conversion(RAW_begin_gain7_1, RAW_begin_gain7_2);
	lds R18,_RAW_begin_gain7_2
	lds R16,_RAW_begin_gain7_1
	xcall _Begin_Gain_Conversion
	sts _begin_gain+1,R17
	sts _begin_gain,R16
	.dbline 4955
; 	end_gain = End_Gain_Conversion(RAW_end_gain7_1, RAW_end_gain7_2);
	lds R18,_RAW_end_gain7_2
	lds R16,_RAW_end_gain7_1
	xcall _End_Gain_Conversion
	sts _end_gain+1,R17
	sts _end_gain,R16
	.dbline 4956
; 	original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream7);
	lds R16,_RAW_original_bitstream7
	xcall _Original_Bitstream_Conversion
	sts _original_bitstream,R16
	.dbline 4957
; 	copyright = Copyright_Conversion(RAW_copyright7);
	lds R16,_RAW_copyright7
	xcall _Copyright_Conversion
	sts _copyright,R16
	.dbline 4958
; 	DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter7);
	lds R16,_RAW_DC_highpass_filter7
	xcall _DC_Highpass_Filter_Conversion
	sts _DC_highpass_filter,R16
	.dbline 4959
; 	bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter7);
	lds R16,_RAW_bandwidth_lowpass_filter7
	xcall _Bandwidth_Lowpass_Filter_Conversion
	sts _bandwidth_lowpass_filter,R16
	.dbline 4960
; 	LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter7);
	lds R16,_RAW_LFE_lowpass_filter7
	xcall _LFE_Lowpass_Filter_Conversion
	sts _LFE_lowpass_filter,R16
	.dbline 4961
; 	surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn7);
	lds R16,_RAW_surround_3db_attn7
	xcall _Surround_3db_Attn_Conversion
	sts _surround_3db_attn,R16
	.dbline 4962
; 	surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift7);
	lds R16,_RAW_surround_90_phase_shift7
	xcall _Surround_Phase_Shift_Conversion
	sts _surround_90_phase_shift,R16
	.dbline 4964
; 	   
; 	if (RAW_extra_bitstream_mode1_7 != 0){
	lds R2,_RAW_extra_bitstream_mode1_7
	tst R2
	breq L1715
	.dbline 4964
	.dbline 4965
; 	   DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix7);
	lds R16,_RAW_DD_stereo_downmix7
	xcall _Dolby_Stereo_Downmix_Conversion
	sts _DD_stereo_downmix,R16
	.dbline 4966
; 	   if (DD_stereo_downmix != 0){
	tst R16
	breq L1717
	.dbline 4966
	.dbline 4967
; 	   	  DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix7);
	lds R16,_RAW_DD_lt_rt_surround_mix7
	xcall _Dolby_Lt_Rt_Surround_Conversion
	sts _DD_lt_rt_surround_mix,R16
	.dbline 4968
; 	   	  DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix7);
	lds R16,_RAW_DD_lt_rt_center_mix7
	xcall _Dolby_Lt_Rt_Center_Conversion
	sts _DD_lt_rt_center_mix,R16
	.dbline 4969
; 	   	  DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix7);
	lds R16,_RAW_DD_lo_ro_center_mix7
	xcall _Dolby_Lo_Ro_Center_Conversion
	sts _DD_lo_ro_center_mix,R16
	.dbline 4970
; 	   	  DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix7);
	lds R16,_RAW_DD_lo_ro_surround_mix7
	xcall _Dolby_Lo_Ro_Surround_Conversion
	sts _DD_lo_ro_surround_mix,R16
	.dbline 4971
; 	   	  }
	xjmp L1716
L1717:
	.dbline 4972
; 	   else{
	.dbline 4973
; 	      DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 4974
; 	   	  DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 4975
; 	   	  DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 4976
; 	   	  DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 4977
; 	   	  }
	.dbline 4978
; 	   }
	xjmp L1716
L1715:
	.dbline 4979
; 	else{
	.dbline 4980
; 	   DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 4981
; 	   DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 4982
; 	   DD_stereo_downmix = NOT_AVAILABLE;
	sts _DD_stereo_downmix,R24
	.dbline 4983
; 	   DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 4984
; 	   DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 4985
; 	   }
L1716:
	.dbline 4987
; 	   
; 	if (RAW_extra_bitstream_mode2_7 != 0){
	lds R2,_RAW_extra_bitstream_mode2_7
	tst R2
	breq L1719
	.dbline 4987
	.dbline 4988
; 	   dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex7);
	lds R16,_RAW_dolby_surround_ex7
	xcall _Dolby_Surround_Ex_Conversion
	sts _dolby_surround_ex,R16
	.dbline 4989
; 	   dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone7);
	lds R16,_RAW_dolby_headphone7
	xcall _Dolby_Headphone_Conversion
	sts _dolby_headphone,R16
	.dbline 4990
; 	   ad_converter = AD_Converter_Conversion(RAW_ad_converter7);
	lds R16,_RAW_ad_converter7
	xcall _AD_Converter_Conversion
	sts _ad_converter,R16
	.dbline 4991
; 	   if (RAW_dynamic_range_gain_exist7 != 0)
	lds R2,_RAW_dynamic_range_gain_exist7
	tst R2
	breq L1721
	.dbline 4992
; 	   	  dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain7);
	lds R16,_RAW_dynamic_range_gain7
	xcall _Dynamic_Range_Gain_Conversion
	sts _dynamic_range_gain,R16
	xjmp L1722
L1721:
	.dbline 4994
; 	   else
; 	   	  dynamic_range_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _dynamic_range_gain,R24
L1722:
	.dbline 4996
; 		  
; 	   if (RAW_compression_gain_exist7 != 0)
	lds R2,_RAW_compression_gain_exist7
	tst R2
	breq L1723
	.dbline 4997
; 	   	  compression_gain = Compression_Gain_Conversion(RAW_compression_gain7);
	lds R16,_RAW_compression_gain7
	xcall _Compression_Gain_Conversion
	sts _compression_gain,R16
	xjmp L1720
L1723:
	.dbline 4999
; 	   else
; 	   	  compression_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _compression_gain,R24
	.dbline 5000
; 	   }
	xjmp L1720
L1719:
	.dbline 5001
; 	else{
	.dbline 5002
; 	   dolby_surround_ex = NOT_AVAILABLE;
	ldi R24,255
	sts _dolby_surround_ex,R24
	.dbline 5003
; 	   dolby_headphone = NOT_AVAILABLE;
	sts _dolby_headphone,R24
	.dbline 5004
; 	   ad_converter = NOT_AVAILABLE;
	sts _ad_converter,R24
	.dbline 5005
; 	   dynamic_range_gain = NOT_AVAILABLE;
	sts _dynamic_range_gain,R24
	.dbline 5006
; 	   compression_gain = NOT_AVAILABLE;
	sts _compression_gain,R24
	.dbline 5007
; 	   }
L1720:
	.dbline 5009
; 	   
; 	if (RAW_audio_production_info7 != 0){
	lds R2,_RAW_audio_production_info7
	tst R2
	breq L1725
	.dbline 5009
	.dbline 5010
; 	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level7);
	lds R16,_RAW_DD_mix_level7
	xcall _Dolby_MixLevel_Conversion
	sts _mixlevel,R16
	.dbline 5011
; 	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type7);
	lds R16,_RAW_DD_room_type7
	xcall _Dolby_RoomType_Conversion
	sts _room_type,R16
	.dbline 5012
; 	   }
	xjmp L1726
L1725:
	.dbline 5013
; 	else{
	.dbline 5014
; 	   mixlevel = NOT_AVAILABLE;
	ldi R24,255
	sts _mixlevel,R24
	.dbline 5015
; 	   room_type = NOT_AVAILABLE;
	sts _room_type,R24
	.dbline 5016
; 	   }
L1726:
	.dbline 5017
; 	}
L1713:
	.dbline 5018
;  if (ProgramNumber == NO8){
	lds R24,_ProgramNumber
	cpi R24,56
	breq X65
	xjmp L1727
X65:
	.dbline 5018
	.dbline 5019
;  	Dolby_Dialogue_Normalization_Conversion8();
	xcall _Dolby_Dialogue_Normalization_Conversion8
	.dbline 5020
; 	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel8);
	lds R16,_RAW_center_mixlevel8
	xcall _Center_Mixlevel_Conversion
	sts _center_mixlevel,R16
	.dbline 5021
; 	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel8);
	lds R16,_RAW_surround_mixlevel8
	xcall _Surround_Mixlevel_Conversion
	sts _surround_mixlevel,R16
	.dbline 5022
; 	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode8);
	lds R16,_RAW_dolby_bitstream_mode8
	xcall _Dolby_Bitstream_Conversion
	sts _dolby_bitstream_mode,R16
	.dbline 5023
; 	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode8);
	lds R16,_RAW_dolby_surround_mode8
	xcall _Dolby_Surround_Conversion
	sts _dolby_surround_mode,R16
	.dbline 5024
; 	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation8);
	lds R16,_RAW_rf_overmodulation8
	xcall _RF_Overmodulation_Conversion
	sts _rf_overmodulation,R16
	.dbline 5025
; 	begin_gain = Begin_Gain_Conversion(RAW_begin_gain8_1, RAW_begin_gain8_2);
	lds R18,_RAW_begin_gain8_2
	lds R16,_RAW_begin_gain8_1
	xcall _Begin_Gain_Conversion
	sts _begin_gain+1,R17
	sts _begin_gain,R16
	.dbline 5026
; 	end_gain = End_Gain_Conversion(RAW_end_gain8_1, RAW_end_gain8_2);
	lds R18,_RAW_end_gain8_2
	lds R16,_RAW_end_gain8_1
	xcall _End_Gain_Conversion
	sts _end_gain+1,R17
	sts _end_gain,R16
	.dbline 5027
; 	original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream8);
	lds R16,_RAW_original_bitstream8
	xcall _Original_Bitstream_Conversion
	sts _original_bitstream,R16
	.dbline 5028
; 	copyright = Copyright_Conversion(RAW_copyright8);
	lds R16,_RAW_copyright8
	xcall _Copyright_Conversion
	sts _copyright,R16
	.dbline 5029
; 	DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter8);
	lds R16,_RAW_DC_highpass_filter8
	xcall _DC_Highpass_Filter_Conversion
	sts _DC_highpass_filter,R16
	.dbline 5030
; 	bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter8);
	lds R16,_RAW_bandwidth_lowpass_filter8
	xcall _Bandwidth_Lowpass_Filter_Conversion
	sts _bandwidth_lowpass_filter,R16
	.dbline 5031
; 	LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter8);
	lds R16,_RAW_LFE_lowpass_filter8
	xcall _LFE_Lowpass_Filter_Conversion
	sts _LFE_lowpass_filter,R16
	.dbline 5032
; 	surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn8);
	lds R16,_RAW_surround_3db_attn8
	xcall _Surround_3db_Attn_Conversion
	sts _surround_3db_attn,R16
	.dbline 5033
; 	surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift8);
	lds R16,_RAW_surround_90_phase_shift8
	xcall _Surround_Phase_Shift_Conversion
	sts _surround_90_phase_shift,R16
	.dbline 5035
; 	   
; 	if (RAW_extra_bitstream_mode1_8 != 0){
	lds R2,_RAW_extra_bitstream_mode1_8
	tst R2
	breq L1729
	.dbline 5035
	.dbline 5036
; 	   DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix8);
	lds R16,_RAW_DD_stereo_downmix8
	xcall _Dolby_Stereo_Downmix_Conversion
	sts _DD_stereo_downmix,R16
	.dbline 5037
; 	   if (DD_stereo_downmix != 0){
	tst R16
	breq L1731
	.dbline 5037
	.dbline 5038
; 	   	  DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix8);
	lds R16,_RAW_DD_lt_rt_surround_mix8
	xcall _Dolby_Lt_Rt_Surround_Conversion
	sts _DD_lt_rt_surround_mix,R16
	.dbline 5039
; 	   	  DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix8);
	lds R16,_RAW_DD_lt_rt_center_mix8
	xcall _Dolby_Lt_Rt_Center_Conversion
	sts _DD_lt_rt_center_mix,R16
	.dbline 5040
; 	   	  DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix8);
	lds R16,_RAW_DD_lo_ro_center_mix8
	xcall _Dolby_Lo_Ro_Center_Conversion
	sts _DD_lo_ro_center_mix,R16
	.dbline 5041
; 	   	  DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix8);
	lds R16,_RAW_DD_lo_ro_surround_mix8
	xcall _Dolby_Lo_Ro_Surround_Conversion
	sts _DD_lo_ro_surround_mix,R16
	.dbline 5042
; 		  }
	xjmp L1730
L1731:
	.dbline 5043
; 	   else{
	.dbline 5044
; 	      DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5045
; 	   	  DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5046
; 	   	  DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5047
; 	   	  DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5048
; 	   	  }
	.dbline 5049
; 	   }
	xjmp L1730
L1729:
	.dbline 5050
; 	else{
	.dbline 5051
; 	   DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5052
; 	   DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5053
; 	   DD_stereo_downmix = NOT_AVAILABLE;
	sts _DD_stereo_downmix,R24
	.dbline 5054
; 	   DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5055
; 	   DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5056
; 	   }
L1730:
	.dbline 5058
; 	   
; 	if (RAW_extra_bitstream_mode2_8 != 0){
	lds R2,_RAW_extra_bitstream_mode2_8
	tst R2
	breq L1733
	.dbline 5058
	.dbline 5059
; 	   dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex8);
	lds R16,_RAW_dolby_surround_ex8
	xcall _Dolby_Surround_Ex_Conversion
	sts _dolby_surround_ex,R16
	.dbline 5060
; 	   dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone8);
	lds R16,_RAW_dolby_headphone8
	xcall _Dolby_Headphone_Conversion
	sts _dolby_headphone,R16
	.dbline 5061
; 	   ad_converter = AD_Converter_Conversion(RAW_ad_converter8);
	lds R16,_RAW_ad_converter8
	xcall _AD_Converter_Conversion
	sts _ad_converter,R16
	.dbline 5062
; 	   if (RAW_dynamic_range_gain_exist8 != 0)
	lds R2,_RAW_dynamic_range_gain_exist8
	tst R2
	breq L1735
	.dbline 5063
; 	   	  dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain8);
	lds R16,_RAW_dynamic_range_gain8
	xcall _Dynamic_Range_Gain_Conversion
	sts _dynamic_range_gain,R16
	xjmp L1736
L1735:
	.dbline 5065
; 	   else
; 	   	  dynamic_range_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _dynamic_range_gain,R24
L1736:
	.dbline 5067
; 		  
; 	   if (RAW_compression_gain_exist8 != 0)
	lds R2,_RAW_compression_gain_exist8
	tst R2
	breq L1737
	.dbline 5068
; 	   	  compression_gain = Compression_Gain_Conversion(RAW_compression_gain8);
	lds R16,_RAW_compression_gain8
	xcall _Compression_Gain_Conversion
	sts _compression_gain,R16
	xjmp L1734
L1737:
	.dbline 5070
; 	   else
; 	   	  compression_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _compression_gain,R24
	.dbline 5071
; 	   }
	xjmp L1734
L1733:
	.dbline 5072
; 	else{
	.dbline 5073
; 	   dolby_surround_ex = NOT_AVAILABLE;
	ldi R24,255
	sts _dolby_surround_ex,R24
	.dbline 5074
; 	   dolby_headphone = NOT_AVAILABLE;
	sts _dolby_headphone,R24
	.dbline 5075
; 	   ad_converter = NOT_AVAILABLE;
	sts _ad_converter,R24
	.dbline 5076
; 	   dynamic_range_gain = NOT_AVAILABLE;
	sts _dynamic_range_gain,R24
	.dbline 5077
; 	   compression_gain = NOT_AVAILABLE;
	sts _compression_gain,R24
	.dbline 5078
; 	   }
L1734:
	.dbline 5079
; 	if (RAW_audio_production_info8 != 0){
	lds R2,_RAW_audio_production_info8
	tst R2
	breq L1739
	.dbline 5079
	.dbline 5080
; 	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level8);
	lds R16,_RAW_DD_mix_level8
	xcall _Dolby_MixLevel_Conversion
	sts _mixlevel,R16
	.dbline 5081
; 	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type8);
	lds R16,_RAW_DD_room_type8
	xcall _Dolby_RoomType_Conversion
	sts _room_type,R16
	.dbline 5082
; 	   }
	xjmp L1740
L1739:
	.dbline 5083
; 	else{
	.dbline 5084
; 	   mixlevel = NOT_AVAILABLE;
	ldi R24,255
	sts _mixlevel,R24
	.dbline 5085
; 	   room_type = NOT_AVAILABLE;
	sts _room_type,R24
	.dbline 5086
; 	   }
L1740:
	.dbline 5087
L1727:
	.dbline -2
L1628:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Bitstream_Format_Conversion _Dolby_Bitstream_Format_Conversion fV
;           data -> R20
	.even
_Dolby_Bitstream_Format_Conversion::
	xcall push_gset1
	.dbline -1
	.dbline 5094
; 	}
;  
; }
; /****************************************************************/
; // format =  1 (PCM), 2 (Dolby Digital), 3 (Dolby E)
; /****************************************************************/
; void Dolby_Bitstream_Format_Conversion(void)
; {
	.dbline 5097
;  unsigned char data;
;  
;  if (mode != MODE4){
	lds R24,_mode
	cpi R24,4
	brne X70
	xjmp L1742
X70:
	.dbline 5097
	.dbline 5098
; 	if (lock_status == 0)
	lds R2,_lock_status
	tst R2
	brne L1744
	.dbline 5099
; 	   Dformat = 0;
	clr R2
	sts _Dformat,R2
	xjmp L1745
L1744:
	.dbline 5100
; 	else{
	.dbline 5101
; 	  switch(RAW_bitstream_format){
	lds R20,_RAW_bitstream_format
	clr R21
	cpi R20,48
	ldi R30,0
	cpc R21,R30
	breq L1752
	ldi R24,48
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brlt L1757
L1756:
	cpi R20,16
	ldi R30,0
	cpc R21,R30
	breq L1750
	ldi R24,16
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brlt L1759
L1758:
	cpi R20,0
	cpc R20,R21
	breq L1749
X66:
	xjmp L1746
L1759:
	cpi R20,32
	ldi R30,0
	cpc R21,R30
	breq L1751
	xjmp L1746
L1757:
	cpi R20,80
	ldi R30,0
	cpc R21,R30
	breq L1754
	ldi R24,80
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brlt L1761
L1760:
	cpi R20,64
	ldi R30,0
	cpc R21,R30
	breq L1753
	xjmp L1746
L1761:
	cpi R20,96
	ldi R30,0
	cpc R21,R30
	breq L1755
	xjmp L1746
X67:
	.dbline 5101
L1749:
	.dbline 5103
;  	  	 case 0:					  //Dolby Digital 32 bit
; 	  	   Dformat = 2;			  
	ldi R24,2
	sts _Dformat,R24
	.dbline 5104
; 		   break;
	xjmp L1747
L1750:
	.dbline 5106
; 	  	 case 0x10:					  //Dolby D 16-bit ch 1
; 	   	   Dformat = 2;			  
	ldi R24,2
	sts _Dformat,R24
	.dbline 5107
; 		   break;
	xjmp L1747
L1751:
	.dbline 5109
; 	  	 case 0x20:					  //Dolby D 16-bit ch 2
; 	  	   Dformat = 2;			  
	ldi R24,2
	sts _Dformat,R24
	.dbline 5110
; 		   break;
	xjmp L1747
L1752:
	.dbline 5112
; 	  	 case 0x30:					  //Dolby D 16-bit ch 1 & 2
; 	  	   Dformat = 2;			  
	ldi R24,2
	sts _Dformat,R24
	.dbline 5113
; 		   break;
	xjmp L1747
L1753:
	.dbline 5115
; 	  	 case 0x40:					  //Dolby E 24-bit 
; 	  	   Dformat = 3;
	ldi R24,3
	sts _Dformat,R24
	.dbline 5116
; 		   break;
	xjmp L1747
L1754:
	.dbline 5118
; 	  	 case 0x50:					  //Dolby E 20-bit 
; 	  	   Dformat = 3;
	ldi R24,3
	sts _Dformat,R24
	.dbline 5119
; 		   break;
	xjmp L1747
L1755:
	.dbline 5121
; 	   	 case 0x60:					  //Dolby E 16-bit 
; 	  	   Dformat = 3;
	ldi R24,3
	sts _Dformat,R24
	.dbline 5122
; 		   break;
	xjmp L1747
L1746:
	.dbline 5124
; 	  	 default:				  	  //PCM
; 	  	   Dformat = 1;
	ldi R24,1
	sts _Dformat,R24
	.dbline 5125
; 		   }
L1747:
	.dbline 5126
; 	 	}
L1745:
	.dbline 5127
; 	}
L1742:
	.dbline 5129
; 	
;  if (mode == MODE4){
	lds R24,_mode
	cpi R24,4
	breq X71
	xjmp L1762
X71:
	.dbline 5129
	.dbline 5130
; 	data = INVERT_DATA(Adata);
	lds R16,_Adata
	xcall _INVERT_DATA
	mov R20,R16
	.dbline 5131
; 	if (input != NO4){
	lds R24,_input
	cpi R24,52
	breq L1764
	.dbline 5131
	.dbline 5132
; 	   if ((data & 0x07) == 0)
	mov R24,R20
	andi R24,7
	brne L1766
	.dbline 5133
; 	   	  Dformat = 0;	   //No Lock
	clr R2
	sts _Dformat,R2
	xjmp L1765
L1766:
	.dbline 5135
; 	   else
; 	   	  Dformat = 1;	   //PCM
	ldi R24,1
	sts _Dformat,R24
	.dbline 5136
; 	   }
	xjmp L1765
L1764:
	.dbline 5137
; 	else{
	.dbline 5138
; 	   if (lock_status == 0)
	lds R2,_lock_status
	tst R2
	brne L1768
	.dbline 5139
; 	   	Dformat = 0;
	clr R2
	sts _Dformat,R2
	xjmp L1769
L1768:
	.dbline 5140
; 	   else{
	.dbline 5141
; 	    switch(RAW_bitstream_format){
	lds R20,_RAW_bitstream_format
	clr R21
	cpi R20,48
	ldi R30,0
	cpc R21,R30
	breq L1776
	ldi R24,48
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brlt L1781
L1780:
	cpi R20,16
	ldi R30,0
	cpc R21,R30
	breq L1774
	ldi R24,16
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brlt L1783
L1782:
	cpi R20,0
	cpc R20,R21
	breq L1773
X68:
	xjmp L1770
L1783:
	cpi R20,32
	ldi R30,0
	cpc R21,R30
	breq L1775
	xjmp L1770
L1781:
	cpi R20,80
	ldi R30,0
	cpc R21,R30
	breq L1778
	ldi R24,80
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brlt L1785
L1784:
	cpi R20,64
	ldi R30,0
	cpc R21,R30
	breq L1777
	xjmp L1770
L1785:
	cpi R20,96
	ldi R30,0
	cpc R21,R30
	breq L1779
	xjmp L1770
X69:
	.dbline 5141
L1773:
	.dbline 5143
;  	  	 case 0:					  //Dolby Digital
; 	  	   Dformat = 2;			  
	ldi R24,2
	sts _Dformat,R24
	.dbline 5144
; 		   break;
	xjmp L1771
L1774:
	.dbline 5146
; 	  	 case 0x10:					  //Dolby D 16-bit ch 1
; 	   	   Dformat = 2;			  
	ldi R24,2
	sts _Dformat,R24
	.dbline 5147
; 		   break;
	xjmp L1771
L1775:
	.dbline 5149
; 	  	 case 0x20:					  //Dolby D 16-bit ch 2
; 	  	   Dformat = 2;			  
	ldi R24,2
	sts _Dformat,R24
	.dbline 5150
; 		   break;
	xjmp L1771
L1776:
	.dbline 5152
; 	  	 case 0x30:					  //Dolby D 16-bit ch 1 & 2
; 	  	   Dformat = 2;			  
	ldi R24,2
	sts _Dformat,R24
	.dbline 5153
; 		   break;
	xjmp L1771
L1777:
	.dbline 5155
; 	  	 case 0x40:					  //Dolby E 24-bit 
; 	  	   Dformat = 3;
	ldi R24,3
	sts _Dformat,R24
	.dbline 5156
; 		   break;
	xjmp L1771
L1778:
	.dbline 5158
; 	  	 case 0x50:					  //Dolby E 20-bit 
; 	  	   Dformat = 3;
	ldi R24,3
	sts _Dformat,R24
	.dbline 5159
; 		   break;
	xjmp L1771
L1779:
	.dbline 5161
; 	   	 case 0x60:					  //Dolby E 16-bit 
; 	  	   Dformat = 3;
	ldi R24,3
	sts _Dformat,R24
	.dbline 5162
; 		   break;
	xjmp L1771
L1770:
	.dbline 5164
; 	  	 default:				  	  //PCM
; 	  	   Dformat = 1;
	ldi R24,1
	sts _Dformat,R24
	.dbline 5165
; 		   }
L1771:
	.dbline 5166
; 		 }
L1769:
	.dbline 5167
; 	   }
L1765:
	.dbline 5168
L1762:
	.dbline -2
L1741:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r data 20 c
	.dbend
	.dbfunc e Dolby_Frame_Rate_Conversion _Dolby_Frame_Rate_Conversion fV
	.even
_Dolby_Frame_Rate_Conversion::
	.dbline -1
	.dbline 5172
; 	}
; }
; /****************************************************************/
; void Dolby_Frame_Rate_Conversion(void)
; {
	.dbline 5174
;  //if (update_dolby_frame_rate == YES){
;  	if(Dformat == 3)	
	lds R24,_Dformat
	cpi R24,3
	brne L1787
	.dbline 5175
; 	  frame_rate = RAW_dolby_frame_rate;
	lds R2,_RAW_dolby_frame_rate
	sts _frame_rate,R2
	xjmp L1788
L1787:
	.dbline 5177
	ldi R24,255
	sts _frame_rate,R24
L1788:
	.dbline -2
L1786:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Program_Configuration_Conversion _Dolby_Program_Configuration_Conversion fV
	.even
_Dolby_Program_Configuration_Conversion::
	.dbline -1
	.dbline 5200
	.dbline 5202
	lds R24,_Dformat
	cpi R24,3
	brne L1790
	.dbline 5202
	.dbline 5203
	lds R2,_RAW_program_configuration
	sts _configuration,R2
	.dbline 5205
L1790:
	.dbline -2
L1789:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Digital_Program_Configuration_Conversion _Dolby_Digital_Program_Configuration_Conversion fV
	.even
_Dolby_Digital_Program_Configuration_Conversion::
	.dbline -1
	.dbline 5210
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
	.dbline 5212
;  //if (update_DD_program_configuration == YES){
;  	if (Dformat == 2){	// aslong as it is Dolby Digital
	lds R24,_Dformat
	cpi R24,2
	breq X74
	xjmp L1793
X74:
	.dbline 5212
	.dbline 5213
;  		switch(RAW_DD_program_configuration){
	lds R16,_RAW_DD_program_configuration
	clr R17
	cpi R16,96
	ldi R30,0
	cpc R17,R30
	breq L1801
	ldi R24,96
	ldi R25,0
	cp R24,R16
	cpc R25,R17
	brlt L1816
L1815:
	cpi R16,32
	ldi R30,0
	cpc R17,R30
	breq L1799
	ldi R24,32
	ldi R25,0
	cp R24,R16
	cpc R25,R17
	brlt L1818
L1817:
	cpi R16,0
	cpc R16,R17
	breq L1798
X72:
	xjmp L1795
L1818:
	cpi R16,64
	ldi R30,0
	cpc R17,R30
	breq L1800
	xjmp L1795
L1816:
	cpi R16,160
	ldi R30,0
	cpc R17,R30
	breq L1807
	ldi R24,160
	ldi R25,0
	cp R24,R16
	cpc R25,R17
	brlt L1820
L1819:
	cpi R16,128
	ldi R30,0
	cpc R17,R30
	breq L1804
	xjmp L1795
L1820:
	cpi R16,192
	ldi R30,0
	cpc R17,R30
	breq L1810
	xjmp L1795
X73:
	.dbline 5213
L1798:
	.dbline 5215
;  	  	   case 0x00:					  //1+1
; 	  	   		configuration = 0;
	clr R2
	sts _configuration,R2
	.dbline 5216
; 				break;
	xjmp L1796
L1799:
	.dbline 5218
; 	  	   case 0x20:					  //1/0
; 	       		configuration = 1;
	ldi R24,1
	sts _configuration,R24
	.dbline 5219
; 				break;
	xjmp L1796
L1800:
	.dbline 5221
; 	  	   case 0x40:					  //2/0
; 	  	   		configuration = 2;
	ldi R24,2
	sts _configuration,R24
	.dbline 5222
; 				break;
	xjmp L1796
L1801:
	.dbline 5224
; 	  	   case 0x60:					  //3/0
; 	  	   		configuration = 3;
	ldi R24,3
	sts _configuration,R24
	.dbline 5225
; 				if (RAW_LFE_configuration != 0)
	lds R2,_RAW_LFE_configuration
	tst R2
	breq L1796
	.dbline 5226
;   				   configuration = 12;
	ldi R24,12
	sts _configuration,R24
	.dbline 5227
; 				break;
	xjmp L1796
L1804:
	.dbline 5229
; 	  	   case 0x80:					  //2/1
; 	  	   		configuration = 4;
	ldi R24,4
	sts _configuration,R24
	.dbline 5230
; 				if (RAW_LFE_configuration != 0)
	lds R2,_RAW_LFE_configuration
	tst R2
	breq L1796
	.dbline 5231
;   				   configuration = 11;
	ldi R24,11
	sts _configuration,R24
	.dbline 5232
; 				break;
	xjmp L1796
L1807:
	.dbline 5234
; 	  	   case 0xA0:					  //3/1
; 	  	   		configuration = 5;
	ldi R24,5
	sts _configuration,R24
	.dbline 5235
; 				if (RAW_LFE_configuration != 0)
	lds R2,_RAW_LFE_configuration
	tst R2
	breq L1796
	.dbline 5236
;   				   configuration = 10;
	ldi R24,10
	sts _configuration,R24
	.dbline 5237
; 				break;
	xjmp L1796
L1810:
	.dbline 5239
; 	  	   case 0xC0:					  //2/2
; 	  	   		configuration = 6;
	ldi R24,6
	sts _configuration,R24
	.dbline 5240
; 				if (RAW_LFE_configuration != 0)
	lds R2,_RAW_LFE_configuration
	tst R2
	breq L1796
	.dbline 5241
;   				   configuration = 9;
	ldi R24,9
	sts _configuration,R24
	.dbline 5242
; 				break;
	xjmp L1796
L1795:
	.dbline 5244
; 	  	   default:				  		  //3/2
; 	  	   		configuration = 7;
	ldi R24,7
	sts _configuration,R24
	.dbline 5245
; 				if (RAW_LFE_configuration != 0)
	lds R2,_RAW_LFE_configuration
	tst R2
	breq L1813
	.dbline 5246
; 				   configuration = 8;
	ldi R24,8
	sts _configuration,R24
L1813:
	.dbline 5247
; 				}
L1796:
	.dbline 5251
L1793:
	.dbline -2
L1792:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Digital_Data_Rate_Conversion _Dolby_Digital_Data_Rate_Conversion fV
	.even
_Dolby_Digital_Data_Rate_Conversion::
	.dbline -1
	.dbline 5255
; 	   		//}
;        //update_DD_program_configuration = NO;
; 	   //update_LFE_configuration = NO;
; 	   }
; }
; /****************************************************************/
; void Dolby_Digital_Data_Rate_Conversion(void)
; {
	.dbline 5256
;  if (Dformat == 2)
	lds R24,_Dformat
	cpi R24,2
	brne L1822
	.dbline 5257
;  	data_rate = RAW_dolby_digital_data_rate;
	lds R2,_RAW_dolby_digital_data_rate
	sts _data_rate,R2
	xjmp L1823
L1822:
	.dbline 5259
	ldi R24,255
	sts _data_rate,R24
L1823:
	.dbline -2
L1821:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Dialogue_Normalization_Conversion1 _Dolby_Dialogue_Normalization_Conversion1 fV
	.even
_Dolby_Dialogue_Normalization_Conversion1::
	.dbline -1
	.dbline 5313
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
	.dbline 5315
;  	//if (update_dialogue_normalization1 == YES){
;  	   dialnorm1 = RAW_DD_dialogue_normalization1;
	lds R2,_RAW_DD_dialogue_normalization1
	sts _dialnorm1,R2
	.dbline 5316
; 	   dialnorm = dialnorm1;
	sts _dialnorm,R2
	.dbline -2
L1824:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Dialogue_Normalization_Conversion2 _Dolby_Dialogue_Normalization_Conversion2 fV
	.even
_Dolby_Dialogue_Normalization_Conversion2::
	.dbline -1
	.dbline 5323
; 	   //update_dialogue_normalization1 = NO;
; 	   //}
; 
; }
; /****************************************************************/
; void Dolby_Dialogue_Normalization_Conversion2(void)
; {
	.dbline 5325
;  	//if (update_dialogue_normalization2 == YES){
;  	   dialnorm2 = RAW_DD_dialogue_normalization2;
	lds R2,_RAW_DD_dialogue_normalization2
	sts _dialnorm2,R2
	.dbline 5326
; 	   dialnorm = dialnorm2;
	sts _dialnorm,R2
	.dbline -2
L1825:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Dialogue_Normalization_Conversion3 _Dolby_Dialogue_Normalization_Conversion3 fV
	.even
_Dolby_Dialogue_Normalization_Conversion3::
	.dbline -1
	.dbline 5332
; 	   //update_dialogue_normalization2 = NO;
; 	   //}
; 
; }/****************************************************************/
; void Dolby_Dialogue_Normalization_Conversion3(void)
; {
	.dbline 5334
;  	//if (update_dialogue_normalization3 == YES){
;  	   dialnorm3 = RAW_DD_dialogue_normalization3;
	lds R2,_RAW_DD_dialogue_normalization3
	sts _dialnorm3,R2
	.dbline 5335
; 	   dialnorm = dialnorm3;
	sts _dialnorm,R2
	.dbline -2
L1826:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Dialogue_Normalization_Conversion4 _Dolby_Dialogue_Normalization_Conversion4 fV
	.even
_Dolby_Dialogue_Normalization_Conversion4::
	.dbline -1
	.dbline 5341
; 	   //update_dialogue_normalization3 = NO;
; 	   //}
; 
; }/****************************************************************/
; void Dolby_Dialogue_Normalization_Conversion4(void)
; {
	.dbline 5343
;  	//if (update_dialogue_normalization4 == YES){
;  	   dialnorm4 = RAW_DD_dialogue_normalization4;
	lds R2,_RAW_DD_dialogue_normalization4
	sts _dialnorm4,R2
	.dbline 5344
; 	   dialnorm = dialnorm4;
	sts _dialnorm,R2
	.dbline -2
L1827:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Dialogue_Normalization_Conversion5 _Dolby_Dialogue_Normalization_Conversion5 fV
	.even
_Dolby_Dialogue_Normalization_Conversion5::
	.dbline -1
	.dbline 5350
; 	   //update_dialogue_normalization4 = NO;
; 	   //}
; 
; }/****************************************************************/
; void Dolby_Dialogue_Normalization_Conversion5(void)
; {
	.dbline 5352
;  	//if (update_dialogue_normalization5 == YES){
;  	   dialnorm5 = RAW_DD_dialogue_normalization5;
	lds R2,_RAW_DD_dialogue_normalization5
	sts _dialnorm5,R2
	.dbline 5353
; 	   dialnorm = dialnorm5;
	sts _dialnorm,R2
	.dbline -2
L1828:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Dialogue_Normalization_Conversion6 _Dolby_Dialogue_Normalization_Conversion6 fV
	.even
_Dolby_Dialogue_Normalization_Conversion6::
	.dbline -1
	.dbline 5359
; 	   //update_dialogue_normalization5 = NO;
; 	   //}
; 
; }/****************************************************************/
; void Dolby_Dialogue_Normalization_Conversion6(void)
; {
	.dbline 5361
;  	//if (update_dialogue_normalization6 == YES){
;  	   dialnorm6 = RAW_DD_dialogue_normalization6;
	lds R2,_RAW_DD_dialogue_normalization6
	sts _dialnorm6,R2
	.dbline 5362
; 	   dialnorm = dialnorm6;
	sts _dialnorm,R2
	.dbline -2
L1829:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Dialogue_Normalization_Conversion7 _Dolby_Dialogue_Normalization_Conversion7 fV
	.even
_Dolby_Dialogue_Normalization_Conversion7::
	.dbline -1
	.dbline 5368
; 	   //update_dialogue_normalization6 = NO;
; 	   //}
; 
; }/****************************************************************/
; void Dolby_Dialogue_Normalization_Conversion7(void)
; {
	.dbline 5370
;  	//if (update_dialogue_normalization7 == YES){
;  	   dialnorm7 = RAW_DD_dialogue_normalization7;
	lds R2,_RAW_DD_dialogue_normalization7
	sts _dialnorm7,R2
	.dbline 5371
; 	   dialnorm = dialnorm7;
	sts _dialnorm,R2
	.dbline -2
L1830:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Dialogue_Normalization_Conversion8 _Dolby_Dialogue_Normalization_Conversion8 fV
	.even
_Dolby_Dialogue_Normalization_Conversion8::
	.dbline -1
	.dbline 5377
; 	   //update_dialogue_normalization7 = NO;
; 	   //}
; 
; }/****************************************************************/
; void Dolby_Dialogue_Normalization_Conversion8(void)
; {
	.dbline 5379
;  	//if (update_dialogue_normalization8 == YES){
;  	   dialnorm8 = RAW_DD_dialogue_normalization8;
	lds R2,_RAW_DD_dialogue_normalization8
	sts _dialnorm8,R2
	.dbline 5380
; 	   dialnorm = dialnorm8;
	sts _dialnorm,R2
	.dbline -2
L1831:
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
	.dbline 5387
; 	   //update_dialogue_normalization8 = NO;
; 	   //}
; 
; }
; /****************************************************************/
; unsigned char Dolby_MixLevel_Conversion(unsigned char data)
; {
	.dbline 5390
; 	unsigned char data1;
; 	
; 	data = data >> 1;
	lsr R16
	.dbline 5391
; 	data1 = data + 80;
	mov R20,R16
	subi R20,176    ; addi 80
	.dbline 5393
; 	 
;     return data1;
	mov R16,R20
	.dbline -2
L1832:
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
	.dbline 5397
; }
; /****************************************************************/
; unsigned char Dolby_RoomType_Conversion(unsigned char data)
; {
	.dbline 5400
; 	unsigned char data1;
; 	
; 	data = data >> 6;
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	.dbline 5401
; 	data1 = data;
	mov R20,R16
	.dbline 5403
; 	 
;     return data1;
	.dbline -2
L1833:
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
	.dbline 5407
; }
; /****************************************************************/
; unsigned char Dolby_Lt_Rt_Surround_Conversion(unsigned char data)
; {
	.dbline 5408
;  unsigned char data1=0;
	clr R20
	.dbline 5410
;  
;  data = data >> 3;
	lsr R16
	lsr R16
	lsr R16
	.dbline 5411
;  data1 = data;
	mov R20,R16
	.dbline 5413
;  
;  return data1;
	.dbline -2
L1834:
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
	.dbline 5417
; }
; /****************************************************************/
; unsigned char Dolby_Lt_Rt_Center_Conversion(unsigned char data)
; {
	.dbline 5418
;  unsigned char data1=0;
	clr R20
	.dbline 5420
;  
;  data1 = data;
	mov R20,R16
	.dbline 5422
;  
;  return data1;
	.dbline -2
L1835:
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
	.dbline 5426
; }
; /****************************************************************/
; unsigned char Dolby_Stereo_Downmix_Conversion(unsigned char data)
; {
	.dbline 5427
;  unsigned char data1=0;
	clr R20
	.dbline 5429
;  
;  data1 = data1 >> 6;
	lsr R20
	lsr R20
	lsr R20
	lsr R20
	lsr R20
	lsr R20
	.dbline 5430
;  data = data1;
	mov R16,R20
	.dbline 5432
;  
;  return data1;
	.dbline -2
L1836:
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
	.dbline 5436
; }
; /****************************************************************/
; unsigned char Dolby_Lo_Ro_Center_Conversion(unsigned char data)
; {
	.dbline 5437
;  unsigned char data1=0;
	clr R20
	.dbline 5439
;  
;  data1 = data;
	mov R20,R16
	.dbline 5441
;  
;  return data1;
	.dbline -2
L1837:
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
	.dbline 5445
; }
; /****************************************************************/
; unsigned char Dolby_SampleRate_Conversion(unsigned char data)
; {
	.dbline 5446
;  unsigned char data1=0;
	clr R20
	.dbline 5448
;  
;  data = data >> 6;
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	.dbline 5449
;  data1 = data;
	mov R20,R16
	.dbline 5451
;  
;  return data1;
	.dbline -2
L1838:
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
	.dbline 5455
; }
; /****************************************************************/
; unsigned char Dolby_Lo_Ro_Surround_Conversion(unsigned char data)
; {
	.dbline 5456
;  unsigned char data1=0;
	clr R20
	.dbline 5458
;  
;  data = data >> 3;
	lsr R16
	lsr R16
	lsr R16
	.dbline 5459
;  data1 = data;
	mov R20,R16
	.dbline 5461
;  
;  return data1;
	.dbline -2
L1839:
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
	.dbline 5465
; }
; /****************************************************************/
; unsigned char Dolby_Surround_Ex_Conversion(unsigned char data)
; {
	.dbline 5466
;  unsigned char data1=0;
	clr R20
	.dbline 5468
;  
;  data = data >> 5;
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	.dbline 5469
;  data1 = data;
	mov R20,R16
	.dbline 5471
;  
;  return data1;
	.dbline -2
L1840:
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
	.dbline 5475
; }
; /****************************************************************/
; unsigned char Dolby_Headphone_Conversion(unsigned char data)
; {
	.dbline 5476
;  unsigned char data1=0;
	clr R20
	.dbline 5478
;  
;  data = data >> 3;
	lsr R16
	lsr R16
	lsr R16
	.dbline 5479
;  data1 = data;
	mov R20,R16
	.dbline 5481
;  
;  return data1;
	.dbline -2
L1841:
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
	.dbline 5485
; }
; /****************************************************************/
; unsigned char AD_Converter_Conversion(unsigned char data)
; {
	.dbline 5486
;  unsigned char data1=0;
	clr R20
	.dbline 5488
;  
;  data = data >> 2;
	lsr R16
	lsr R16
	.dbline 5489
;  data1 = data;
	mov R20,R16
	.dbline 5491
;  
;  return data1;
	.dbline -2
L1842:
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
	.dbline 5495
; }
; /****************************************************************/
; unsigned char Original_Bitstream_Conversion(unsigned char data)
; {
	.dbline 5496
;  unsigned char data1=0;
	clr R20
	.dbline 5498
;  
;  data = data >> 6;
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	.dbline 5499
;  data1 = data;
	mov R20,R16
	.dbline 5501
;  
;  return data1;
	.dbline -2
L1843:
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
	.dbline 5505
; }
; /****************************************************************/
; unsigned char Copyright_Conversion(unsigned char data)
; {
	.dbline 5506
;  unsigned char data1=0;
	clr R20
	.dbline 5508
;  
;  data = data >> 5;
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	.dbline 5509
;  data1 = data;
	mov R20,R16
	.dbline 5511
;  
;  return data1;
	.dbline -2
L1844:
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
	.dbline 5515
; }
; /****************************************************************/
; unsigned char DC_Highpass_Filter_Conversion(unsigned char data)
; {
	.dbline 5516
;  unsigned char data1=0;
	clr R20
	.dbline 5518
;  
;  data = data >> 4;
	mov R24,R16
	swap R24
	andi R24,#0x0F
	mov R16,R24
	.dbline 5519
;  data1 = data;
	mov R20,R24
	.dbline 5521
;  
;  return data1;
	.dbline -2
L1845:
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
	.dbline 5525
; }
; /****************************************************************/
; unsigned char Bandwidth_Lowpass_Filter_Conversion(unsigned char data)
; {
	.dbline 5526
;  unsigned char data1=0;
	clr R20
	.dbline 5528
;  
;  data = data >> 3;
	lsr R16
	lsr R16
	lsr R16
	.dbline 5529
;  data1 = data;
	mov R20,R16
	.dbline 5531
;  
;  return data1;
	.dbline -2
L1846:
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
	.dbline 5535
; }
; /****************************************************************/
; unsigned char LFE_Lowpass_Filter_Conversion(unsigned char data)
; {
	.dbline 5536
;  unsigned char data1=0;
	clr R20
	.dbline 5538
;  
;  data = data >> 2;
	lsr R16
	lsr R16
	.dbline 5539
;  data1 = data;
	mov R20,R16
	.dbline 5541
;  
;  return data1;
	.dbline -2
L1847:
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
	.dbline 5545
; }
; /****************************************************************/
; unsigned char Surround_3db_Attn_Conversion(unsigned char data)
; {
	.dbline 5546
;  unsigned char data1=0;
	clr R20
	.dbline 5548
;  
;  data = data >> 1;
	lsr R16
	.dbline 5549
;  data1 = data;
	mov R20,R16
	.dbline 5551
;  
;  return data1;
	.dbline -2
L1848:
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
	.dbline 5555
; }
; /****************************************************************/
; unsigned char Surround_Phase_Shift_Conversion(unsigned char data)
; {
	.dbline 5556
;  unsigned char data1=0;
	clr R20
	.dbline 5558
;  
;  data1 = data;
	mov R20,R16
	.dbline 5560
;  
;  return data1;
	.dbline -2
L1849:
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
	.dbline 5564
; }
; /****************************************************************/
; unsigned char Dynamic_Range_Gain_Conversion(unsigned char data)
; {
	.dbline 5565
;  unsigned char data1=0;
	clr R20
	.dbline 5567
;  
;  data1 = data;
	mov R20,R16
	.dbline 5569
;  
;  return data1;
	.dbline -2
L1850:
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
	.dbline 5573
; }
; /****************************************************************/
; unsigned char Compression_Gain_Conversion(unsigned char data)
; {
	.dbline 5574
;  unsigned char data1=0;
	clr R20
	.dbline 5576
;  
;  data1 = data;
	mov R20,R16
	.dbline 5578
;  
;  return data1;
	.dbline -2
L1851:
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
	.dbline 5582
; }
; /****************************************************************/
; unsigned char Center_Mixlevel_Conversion(unsigned char data)
; {
	.dbline 5583
;  unsigned char data1=0;
	clr R20
	.dbline 5585
;  
;  data = data >> 2;
	lsr R16
	lsr R16
	.dbline 5586
;  data1 = data;
	mov R20,R16
	.dbline 5588
;   
;  return data1;
	.dbline -2
L1852:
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
	.dbline 5592
; }
; /****************************************************************/
; unsigned char Surround_Mixlevel_Conversion(unsigned char data)
; {
	.dbline 5593
;  unsigned char data1=0;
	clr R20
	.dbline 5595
;  
;  data1 = data;
	mov R20,R16
	.dbline 5597
;  
;  return data1;
	.dbline -2
L1853:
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
	.dbline 5601
; }
; /****************************************************************/
; unsigned char Dolby_Bitstream_Conversion(unsigned char data)
; {
	.dbline 5602
;  unsigned char data1=0;
	clr R20
	.dbline 5604
;  
;  data = data >> 4;
	mov R24,R16
	swap R24
	andi R24,#0x0F
	mov R16,R24
	.dbline 5605
;  data1 = data;
	mov R20,R24
	.dbline 5607
;  
;  return data1;
	.dbline -2
L1854:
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
	.dbline 5611
; }
; /****************************************************************/
; unsigned char Dolby_Surround_Conversion(unsigned char data)
; {
	.dbline 5612
;  unsigned char data1=0;
	clr R20
	.dbline 5614
;  
;  data = data >> 6;
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	.dbline 5615
;  data1 = data;
	mov R20,R16
	.dbline 5617
;  
;  return data;
	.dbline -2
L1855:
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
	.dbline 5621
; }
; /****************************************************************/
; unsigned char RF_Overmodulation_Conversion(unsigned char data)
; {
	.dbline 5622
;  unsigned char data1=0;
	clr R20
	.dbline 5624
;  
;  data = data >> 7;
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	.dbline 5625
;  data1 = data;
	mov R20,R16
	.dbline 5627
;  
;  return data;
	.dbline -2
L1856:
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
	.dbline 5631
; }
; /****************************************************************/
; unsigned int Begin_Gain_Conversion(unsigned char data1, unsigned char data2)
; {
	.dbline 5632
;  unsigned int data3=0;
	clr R20
	clr R21
	.dbline 5634
;  
;  data3 = data1;
	mov R20,R16
	clr R21
	.dbline 5635
;  data3 = data3 << 8;
	mov R21,R20
	clr R20
	.dbline 5636
;  data3 = data3 | data2;
	mov R2,R18
	clr R3
	or R20,R2
	or R21,R3
	.dbline 5638
;  
;  return data3;
	movw R16,R20
	.dbline -2
L1857:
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
	.dbline 5642
; }
; /*****************************************************************/
; unsigned int End_Gain_Conversion(unsigned char data1, unsigned char data2)
; {
	.dbline 5643
;  unsigned int data3=0;
	clr R20
	clr R21
	.dbline 5645
;  
;  data3 = data1;
	mov R20,R16
	clr R21
	.dbline 5646
;  data3 = data3 << 8;
	mov R21,R20
	clr R20
	.dbline 5647
;  data3 = data3 | data2;
	mov R2,R18
	clr R3
	or R20,R2
	or R21,R3
	.dbline 5649
;  
;  return data3;
	movw R16,R20
	.dbline -2
L1858:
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
	.dbline 5654
; }
; /************* END OF THE DOLBY METADATA ROUTINES ****************/
; /*****************************************************************/
; unsigned char INVERT_DATA(unsigned char data)
; {
	.dbline 5657
;  unsigned char i;
;  
;  i = data ^ 0xFF;				   //invert data
	ldi R24,255
	ldi R25,0
	mov R20,R16
	clr R21
	eor R20,R24
	eor R21,R25
	.dbline 5659
; 
;  return i;
	mov R16,R20
	.dbline -2
L1859:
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
	.dbline 5663
; }  
; /**************************************************************/
; void TRANSLATE_AUDIO_INPUT_TYPE(void)
; {
	.dbline 5666
;  unsigned char i;
;  
;  i = INVERT_DATA(Astatus);					// invert status register
	lds R16,_Astatus
	xcall _INVERT_DATA
	mov R20,R16
	.dbline 5667
;  i = i & Adata;								// 1 = DATA, 0 = PCM
	lds R2,_Adata
	and R20,R2
	.dbline 5668
;  PORTC = PORTC & CS8416_AUDIO_TYPE_MASK | i;
	in R24,0x15
	andi R24,240
	or R24,R20
	out 0x15,R24
	.dbline -2
L1860:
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
	.dbline 5673
;  //PORTC = PORTC | i;
; }
; /*****************************************************************/
; unsigned char ISOLATE_INPUT_STATUS(unsigned char data)
; {
	.dbline 5674
;  data = INVERT_DATA(data);			// from the CS8416 locked = 0, not locked = 1
	mov R16,R20
	xcall _INVERT_DATA
	mov R20,R16
	.dbline 5676
;   
;  if (mode == MODE2){
	lds R24,_mode
	cpi R24,2
	brne L1862
	.dbline 5676
	.dbline 5677
;  	data = data & INPUT_MASK_MODE2;
	andi R20,15
	.dbline 5678
; 	}
	xjmp L1863
L1862:
	.dbline 5679
;  else{
	.dbline 5680
;  	if (input == NO1)
	lds R24,_input
	cpi R24,49
	brne L1864
	.dbline 5681
;  	   data = data & INPUT1_MASK;		// need to isolate for input1
	andi R20,1
L1864:
	.dbline 5682
;     if (input == NO2)
	lds R24,_input
	cpi R24,50
	brne L1866
	.dbline 5683
;  	   data = data & INPUT2_MASK;		// need to isolate for input2
	andi R20,2
L1866:
	.dbline 5684
;     if (input == NO3)
	lds R24,_input
	cpi R24,51
	brne L1868
	.dbline 5685
;  	   data = data & INPUT3_MASK;		// need to isolate for input3
	andi R20,4
L1868:
	.dbline 5686
;     if (input == NO4)
	lds R24,_input
	cpi R24,52
	brne L1870
	.dbline 5687
;  	   data = data & INPUT4_MASK;		// need to isolate for input4
	andi R20,8
L1870:
	.dbline 5688
; 	}
L1863:
	.dbline 5690
; 	
;  return data;
	mov R16,R20
	.dbline -2
L1861:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r data 20 c
	.dbend
	.dbfunc e TRANSLATE_AUDIO_REFERENCE_INPUT _TRANSLATE_AUDIO_REFERENCE_INPUT fV
	.even
_TRANSLATE_AUDIO_REFERENCE_INPUT::
	.dbline -1
	.dbline 5694
; }
; /*****************************************************************/
; void TRANSLATE_AUDIO_REFERENCE_INPUT(void)
; {
	.dbline 5695
;  if (reference == INTERNAL)
	lds R2,_reference
	tst R2
	brne L1873
	.dbline 5696
;   	CS8416_write5(0x04,0x80); 		// internal reference
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write5
L1873:
	.dbline 5697
;  if (reference == AES75)
	lds R24,_reference
	cpi R24,1
	brne L1875
	.dbline 5698
;  	CS8416_write5(0x04,0x88); 		// AES75 reference
	ldi R18,136
	ldi R16,4
	xcall _CS8416_write5
L1875:
	.dbline 5699
	lds R24,_reference
	cpi R24,2
	brne L1877
	.dbline 5700
	ldi R18,146
	ldi R16,4
	xcall _CS8416_write5
L1877:
	.dbline -2
L1872:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e DATA_initialization _DATA_initialization fV
;              i -> R16
	.even
_DATA_initialization::
	.dbline -1
	.dbline 5706
;  if (reference == AES110)
;  	CS8416_write5(0x04,0x92); 		// AES110 reference
; }
; /*****************************************************************/
; /* 			EEPROM FUNCTIONS									 */
; /*****************************************************************/
; void DATA_initialization(void)
; {
	.dbline 5709
;  unsigned char i;
;  
;  i=0;
	clr R16
	xjmp L1881
L1880:
	.dbline 5710
	.dbline 5711
	ldi R24,<_mix_gainA
	ldi R25,>_mix_gainA
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,61
	std z+0,R24
	.dbline 5712
	inc R16
	.dbline 5713
L1881:
	.dbline 5710
;  while (i<8){
	cpi R16,8
	brlo L1880
	.dbline 5714
;  	   mix_gainA[i] = 61;
; 	   i++;
; 	   }
;  i=0;
	clr R16
	xjmp L1884
L1883:
	.dbline 5715
	.dbline 5716
	ldi R24,<_mix_gainB
	ldi R25,>_mix_gainB
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,61
	std z+0,R24
	.dbline 5717
	inc R16
	.dbline 5718
L1884:
	.dbline 5715
;  while (i<8){
	cpi R16,8
	brlo L1883
	.dbline 5719
;  	   mix_gainB[i] = 61;
; 	   i++;
; 	   }
;  i=0;
	clr R16
	xjmp L1887
L1886:
	.dbline 5720
	.dbline 5721
	ldi R24,<_mix_gainC
	ldi R25,>_mix_gainC
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,61
	std z+0,R24
	.dbline 5722
	inc R16
	.dbline 5723
L1887:
	.dbline 5720
;  while (i<8){
	cpi R16,8
	brlo L1886
	.dbline 5724
;  	   mix_gainC[i] = 61;
; 	   i++;
; 	   }
;  i=0;
	clr R16
	xjmp L1890
L1889:
	.dbline 5725
	.dbline 5726
	ldi R24,<_mix_gainD
	ldi R25,>_mix_gainD
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,61
	std z+0,R24
	.dbline 5727
	inc R16
	.dbline 5728
L1890:
	.dbline 5725
;  while (i<8){
	cpi R16,8
	brlo L1889
	.dbline 5729
;  	   mix_gainD[i] = 61;
; 	   i++;
; 	   }
;  i=0;
	clr R16
	xjmp L1893
L1892:
	.dbline 5730
	.dbline 5731
	ldi R24,<_mix_gainA_R
	ldi R25,>_mix_gainA_R
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,61
	std z+0,R24
	.dbline 5732
	inc R16
	.dbline 5733
L1893:
	.dbline 5730
;  while (i<8){
	cpi R16,8
	brlo L1892
	.dbline 5734
;  	   mix_gainA_R[i] = 61;
; 	   i++;
; 	   }
;  i=0;
	clr R16
	xjmp L1896
L1895:
	.dbline 5735
	.dbline 5736
	ldi R24,<_mix_gainB_R
	ldi R25,>_mix_gainB_R
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,61
	std z+0,R24
	.dbline 5737
	inc R16
	.dbline 5738
L1896:
	.dbline 5735
;  while (i<8){
	cpi R16,8
	brlo L1895
	.dbline 5739
;  	   mix_gainB_R[i] = 61;
; 	   i++;
; 	   }
;  i=0;
	clr R16
	xjmp L1899
L1898:
	.dbline 5740
	.dbline 5741
	ldi R24,<_mix_gainC_R
	ldi R25,>_mix_gainC_R
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,61
	std z+0,R24
	.dbline 5742
	inc R16
	.dbline 5743
L1899:
	.dbline 5740
;  while (i<8){
	cpi R16,8
	brlo L1898
	.dbline 5744
;  	   mix_gainC_R[i] = 61;
; 	   i++;
; 	   }
;  i=0;
	clr R16
	xjmp L1902
L1901:
	.dbline 5745
	.dbline 5746
	ldi R24,<_mix_gainD_R
	ldi R25,>_mix_gainD_R
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,61
	std z+0,R24
	.dbline 5747
	inc R16
	.dbline 5748
L1902:
	.dbline 5745
;  while (i<8){
	cpi R16,8
	brlo L1901
	.dbline 5750
;  	   mix_gainD_R[i] = 61;
; 	   i++;
; 	   }
; 	   
;  ALTERA_BUFFER_in[0] = ALIGNED_DATA0;
	ldi R24,86
	sts _ALTERA_BUFFER_in,R24
	.dbline 5751
;  ALTERA_BUFFER_in[1] = ALIGNED_DATA1;
	ldi R24,49
	sts _ALTERA_BUFFER_in+1,R24
	.dbline 5752
;  ALTERA_BUFFER_in[2] = ALIGNED_DATA2;
	ldi R24,48
	sts _ALTERA_BUFFER_in+2,R24
	.dbline 5753
;  ALTERA_BUFFER_in[3] = ALIGNED_DATA3;
	sts _ALTERA_BUFFER_in+3,R24
	.dbline -2
L1879:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.dbfunc e SAVE_MIX_IN_EEPROM _SAVE_MIX_IN_EEPROM fV
	.even
_SAVE_MIX_IN_EEPROM::
	sbiw R28,4
	.dbline -1
	.dbline 5758
;  
; }
; /*************************************************************/
; void SAVE_MIX_IN_EEPROM(void)
; {
	.dbline 5759
;  if (save_data == YES){
	lds R24,_save_data
	cpi R24,1
	breq X79
	xjmp L1908
X79:
	.dbline 5759
	.dbline 5760
;  	UART0_disable();
	xcall _UART0_disable
	.dbline 5761
; 	SPI_disable();
	xcall _SPI_disable
	.dbline 5763
; 	
;  	save_data = NO;
	clr R2
	sts _save_data,R2
	.dbline 5765
;  
;  	if (save_preset == PRESETA){
	lds R2,_save_preset
	tst R2
	brne L1910
	.dbline 5765
	xjmp L1913
L1912:
	.dbline 5768
	wdr
L1913:
	.dbline 5767
;   	   // Store key information, if startup does not read 0xAA at address 64 do not allow information to be read from EEPROM
;    	   while (EEPROMwrite(KEY_ADDRESS, KEY))
	ldi R18,170
	ldi R16,255
	ldi R17,0
	xcall _EEPROMwrite
	cpi R16,0
	cpc R16,R17
	brne L1912
X75:
	.dbline 5770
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
	.dbline 5771
; 	   }
	xjmp L1911
L1910:
	.dbline 5773
; 	   
;  	else if (save_preset == PRESETB){
	lds R24,_save_preset
	cpi R24,1
	brne L1915
	.dbline 5773
	xjmp L1918
L1917:
	.dbline 5776
	wdr
L1918:
	.dbline 5775
;        // Store key information, if startup does not read 0xAA at address 64 do not allow information to be read from EEPROM
;   	   while (EEPROMwrite(KEY_ADDRESS-1, KEY))
	ldi R18,170
	ldi R16,254
	ldi R17,0
	xcall _EEPROMwrite
	cpi R16,0
	cpc R16,R17
	brne L1917
X76:
	.dbline 5778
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
	.dbline 5779
; 	   }
	xjmp L1916
L1915:
	.dbline 5781
; 	   
;  	else if (save_preset == PRESETC){
	lds R24,_save_preset
	cpi R24,2
	brne L1920
	.dbline 5781
	xjmp L1923
L1922:
	.dbline 5784
	wdr
L1923:
	.dbline 5783
;        // Store key information, if startup does not read 0xAA at address 64 do not allow information to be read from EEPROM
;        while (EEPROMwrite(KEY_ADDRESS-2, KEY))
	ldi R18,170
	ldi R16,253
	ldi R17,0
	xcall _EEPROMwrite
	cpi R16,0
	cpc R16,R17
	brne L1922
X77:
	.dbline 5786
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
	.dbline 5787
; 	   }
	xjmp L1921
L1920:
	.dbline 5789
; 	   
;  	else if (save_preset == PRESETD){
	lds R24,_save_preset
	cpi R24,3
	brne L1925
	.dbline 5789
	xjmp L1928
L1927:
	.dbline 5792
	wdr
L1928:
	.dbline 5791
;        // Store key information, if startup does not read 0xAA at address 64 do not allow information to be read from EEPROM
;        while (EEPROMwrite(KEY_ADDRESS-3, KEY))
	ldi R18,170
	ldi R16,252
	ldi R17,0
	xcall _EEPROMwrite
	cpi R16,0
	cpc R16,R17
	brne L1927
X78:
	.dbline 5794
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
	.dbline 5795
; 	   }
L1925:
L1921:
L1916:
L1911:
	.dbline 5797
	xcall _UART0_enable
	.dbline 5798
	xcall _SPI_enable
	.dbline 5800
L1908:
	.dbline -2
L1907:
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
	.dbline 5804
; 	   
; 	UART0_enable();
; 	SPI_enable();
; 	
;  	}
; }
; /*************************************************************/
; void SAVE(unsigned char data1, unsigned char data2, unsigned char *data3, unsigned char *data4)
; {
	.dbline 5805
;  int index = 0;
	clr R20
	clr R21
	xjmp L1932
L1931:
	.dbline 5808
	wdr
L1932:
	.dbline 5807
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
	brne L1931
X80:
	.dbline 5811
; 		WDR();
; 		
; 	// clear watchdog timer, just in case
;  	WDR();
	wdr
	.dbline 5812
;  	index++;
	subi R20,255  ; offset = 1
	sbci R21,255
	xjmp L1935
L1934:
	.dbline 5815
	wdr
L1935:
	.dbline 5814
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
	brne L1934
X81:
	.dbline 5818
; 		WDR();
; 	 
; 	// clear watchdog timer, just in case
; 	WDR();
	wdr
	.dbline 5819
; 	index++;
	subi R20,255  ; offset = 1
	sbci R21,255
	xjmp L1938
X82:
	.dbline 5821
; 	
;  while (index < 10){
L1940:
	.dbline 5823
	wdr
L1941:
	.dbline 5822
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
	brne L1940
X83:
	.dbline 5826
	wdr
	.dbline 5828
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 5829
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 5830
L1938:
	.dbline 5821
	cpi R20,10
	ldi R30,0
	cpc R21,R30
	brlt L1941
	xjmp L1944
X84:
	.dbline 5832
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
L1946:
	.dbline 5834
	wdr
L1947:
	.dbline 5833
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
	brne L1946
X85:
	.dbline 5837
	wdr
	.dbline 5839
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 5840
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 5841
L1944:
	.dbline 5832
	cpi R20,18
	ldi R30,0
	cpc R21,R30
	brlt L1947
	.dbline -2
L1930:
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
	.dbline 5846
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
	.dbline 5847
;  unsigned char data, index=1, array_index=0;
	ldi R20,1
	.dbline 5847
	clr R22
	.dbline 5849
;  
;  UART0_disable();
	xcall _UART0_disable
	.dbline 5850
;  SPI_disable();
	xcall _SPI_disable
	.dbline 5852
; 	
;  data = EEPROMread(KEY_ADDRESS);		// check if valid data has been stored in EEPROM
	ldi R16,255
	ldi R17,0
	xcall _EEPROMread
	mov R10,R16
	.dbline 5854
;  
;  if (data == KEY){
	cpi R16,170
	brne L1950
	.dbline 5854
	.dbline 5855
;  	index = 1;
	.dbline 5856
; 	mix_channelsA_Ldata = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	sts _mix_channelsA_Ldata,R16
	.dbline 5858
; 	// clear watchdog timer, just in case
;  	index++;
	inc R20
	.dbline 5859
; 	WDR();
	wdr
	.dbline 5861
; 	
; 	mix_channelsA_Rdata = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	sts _mix_channelsA_Rdata,R16
	.dbline 5862
; 	index++;
	inc R20
	.dbline 5864
; 	
; 	array_index = 0;
	.dbline 5866
;  	// clear watchdog timer, just in case
;  	WDR();
	wdr
	xjmp L1953
L1952:
	.dbline 5868
	.dbline 5869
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
	.dbline 5870
	inc R20
	.dbline 5871
	inc R22
	.dbline 5872
L1953:
	.dbline 5868
; 	  
; 	while (array_index < 8){
	cpi R22,8
	brlo L1952
	.dbline 5874
; 	  mix_gainA[array_index] = EEPROMread(index);
; 	  index++;
; 	  array_index++;
; 	  }
; 	 
; 	  array_index = 0;
	clr R22
	.dbline 5876
;  	  // clear watchdog timer, just in case
;  	  WDR();
	wdr
	xjmp L1956
L1955:
	.dbline 5878
	.dbline 5879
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
	.dbline 5880
	inc R20
	.dbline 5881
	inc R22
	.dbline 5882
L1956:
	.dbline 5878
; 	  
; 	while (array_index < 8){
	cpi R22,8
	brlo L1955
	.dbline 5883
; 	  mix_gainA_R[array_index] = EEPROMread(index);
; 	  index++;
; 	  array_index++;
; 	  }
;  }
L1950:
	.dbline 5885
;  
;  data = EEPROMread(KEY_ADDRESS-1);		// check if valid data has been stored in EEPROM
	ldi R16,254
	ldi R17,0
	xcall _EEPROMread
	mov R10,R16
	.dbline 5886
;  array_index=0
	clr R22
	wdr
	.dbline 5889
;  // clear watchdog timer, just in case
;  WDR();
;  if (data == KEY){
	cpi R16,170
	breq X86
	xjmp L1958
X86:
	.dbline 5889
	.dbline 5890
; 	index = 19;
	ldi R20,19
	.dbline 5891
; 	mix_channelsB_Ldata = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	sts _mix_channelsB_Ldata,R16
	.dbline 5893
; 	// clear watchdog timer, just in case
;  	index++;
	inc R20
	.dbline 5894
; 	WDR();
	wdr
	.dbline 5896
; 	
; 	mix_channelsB_Rdata = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	sts _mix_channelsB_Rdata,R16
	.dbline 5897
; 	index++;
	inc R20
	.dbline 5899
; 	
; 	array_index = 0;
	.dbline 5901
;  	// clear watchdog timer, just in case
;  	WDR();
	wdr
	xjmp L1961
L1960:
	.dbline 5903
	.dbline 5904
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
	.dbline 5905
	inc R20
	.dbline 5906
	inc R22
	.dbline 5907
L1961:
	.dbline 5903
; 	  
; 	while (array_index < 8){
	cpi R22,8
	brlo L1960
	.dbline 5909
; 	  mix_gainB[array_index] = EEPROMread(index);
; 	  index++;
; 	  array_index++;
; 	  }
; 	  
; 	  array_index=0;
	clr R22
	.dbline 5911
;  	  // clear watchdog timer, just in case
;  	  WDR();
	wdr
	xjmp L1964
L1963:
	.dbline 5913
	.dbline 5914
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
	.dbline 5915
	inc R20
	.dbline 5916
	inc R22
	.dbline 5917
L1964:
	.dbline 5913
; 	  
; 	while (array_index < 8){
	cpi R22,8
	brlo L1963
	.dbline 5918
; 	  mix_gainB_R[array_index] = EEPROMread(index);
; 	  index++;
; 	  array_index++;
; 	  }
;   }
L1958:
	.dbline 5920
;   
;   data = EEPROMread(KEY_ADDRESS-2);		// check if valid data has been stored in EEPROM
	ldi R16,253
	ldi R17,0
	xcall _EEPROMread
	mov R10,R16
	.dbline 5921
;   array_index=0;
	clr R22
	.dbline 5923
;   // clear watchdog timer, just in case
;   WDR();
	wdr
	.dbline 5924
;   if (data == KEY){
	cpi R16,170
	breq X87
	xjmp L1966
X87:
	.dbline 5924
	.dbline 5925
; 	index = 37;
	ldi R20,37
	.dbline 5926
; 	mix_channelsC_Ldata = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	sts _mix_channelsC_Ldata,R16
	.dbline 5928
; 	// clear watchdog timer, just in case
;  	index++;
	inc R20
	.dbline 5929
; 	WDR();
	wdr
	.dbline 5931
; 	
; 	mix_channelsC_Rdata = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	sts _mix_channelsC_Rdata,R16
	.dbline 5932
; 	index++;
	inc R20
	.dbline 5934
; 	
; 	array_index=0;
	.dbline 5936
; 	// clear watchdog timer, just in case
; 	WDR();
	wdr
	xjmp L1969
L1968:
	.dbline 5938
	.dbline 5939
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
	.dbline 5940
	inc R20
	.dbline 5941
	inc R22
	.dbline 5942
L1969:
	.dbline 5938
; 	
; 	while (array_index < 8){
	cpi R22,8
	brlo L1968
	.dbline 5944
; 	  mix_gainC[array_index] = EEPROMread(index);
; 	  index++;
; 	  array_index++;
; 	  }
; 	  
; 	  array_index=0;
	clr R22
	.dbline 5946
; 	  // clear watchdog timer, just in case
; 	  WDR();
	wdr
	xjmp L1972
L1971:
	.dbline 5948
	.dbline 5949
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
	.dbline 5950
	inc R20
	.dbline 5951
	inc R22
	.dbline 5952
L1972:
	.dbline 5948
; 	
; 	while (array_index < 8){
	cpi R22,8
	brlo L1971
	.dbline 5953
; 	  mix_gainC_R[array_index] = EEPROMread(index);
; 	  index++;
; 	  array_index++;
; 	  }
;    }
L1966:
	.dbline 5955
;    
;    data = EEPROMread(KEY_ADDRESS-3);		// check if valid data has been stored in EEPROM
	ldi R16,252
	ldi R17,0
	xcall _EEPROMread
	mov R10,R16
	.dbline 5956
;    array_index=0;
	clr R22
	.dbline 5958
;    // clear watchdog timer, just in case
;    WDR();
	wdr
	.dbline 5959
;    if (data == KEY){
	cpi R16,170
	breq X88
	xjmp L1974
X88:
	.dbline 5959
	.dbline 5960
;    	 index = 55;
	ldi R20,55
	.dbline 5961
; 	 mix_channelsD_Ldata = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	sts _mix_channelsD_Ldata,R16
	.dbline 5963
; 	// clear watchdog timer, just in case
;  	index++;
	inc R20
	.dbline 5964
; 	WDR();
	wdr
	.dbline 5966
; 	
; 	mix_channelsD_Rdata = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	sts _mix_channelsD_Rdata,R16
	.dbline 5967
; 	index++;
	inc R20
	.dbline 5969
; 		
; 	array_index=0;
	.dbline 5971
; 	// clear watchdog timer, just in case
; 	WDR();
	wdr
	xjmp L1977
L1976:
	.dbline 5973
	.dbline 5974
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
	.dbline 5975
	inc R20
	.dbline 5976
	inc R22
	.dbline 5977
L1977:
	.dbline 5973
; 	    
; 	while (array_index < 8){
	cpi R22,8
	brlo L1976
	.dbline 5979
; 	  mix_gainD[array_index] = EEPROMread(index);
; 	  index++;
; 	  array_index++;
; 	  }
; 	  
; 	  array_index=0;
	clr R22
	.dbline 5981
; 	  // clear watchdog timer, just in case
; 	  WDR();
	wdr
	xjmp L1980
L1979:
	.dbline 5983
	.dbline 5984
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
	.dbline 5985
	inc R20
	.dbline 5986
	inc R22
	.dbline 5987
L1980:
	.dbline 5983
; 	    
; 	while (array_index < 8){
	cpi R22,8
	brlo L1979
	.dbline 5988
; 	  mix_gainD_R[array_index] = EEPROMread(index);
; 	  index++;
; 	  array_index++;
; 	  }
; 	}
L1974:
	.dbline 5990
; 	
;   UART0_enable();
	xcall _UART0_enable
	.dbline 5991
;   SPI_enable();
	xcall _SPI_enable
	.dbline -2
L1949:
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
	.dbline 5996
; 	
; }
; /*************************************************************/
; unsigned char RECALL(unsigned char offset)
; {
	.dbline 5997
;  unsigned char index = offset, array_index = 0;
	mov R22,R10
	.dbline 5997
	clr R20
	xjmp L1984
L1983:
	.dbline 6000
	.dbline 6001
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
	.dbline 6002
	inc R22
	.dbline 6003
	inc R20
	.dbline 6006
	wdr
	.dbline 6007
L1984:
	.dbline 6000
;  unsigned char data1[CHANNELS];
;  
;  while (index < (offset + 8)){
	mov R24,R10
	subi R24,248    ; addi 8
	cp R22,R24
	brlo L1983
	.dbline 6009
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
L1982:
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
	.dbline 6013
; }
; /*************************************************************/
; void SAVE_MODE_IN_EEPROM(void)
; {
	.dbline 6015
;  
;  UART0_disable();
	xcall _UART0_disable
	.dbline 6016
;  SPI_disable();
	xcall _SPI_disable
	xjmp L1989
L1988:
	.dbline 6020
	wdr
L1989:
	.dbline 6019
;  
;  // Store key information, if startup does not read 0xAA at address 64 do not allow information to be read from EEPROM
;    	while (EEPROMwrite(KEY_ADDRESS_MODE, KEY))
	ldi R18,170
	ldi R16,230
	ldi R17,0
	xcall _EEPROMwrite
	cpi R16,0
	cpc R16,R17
	brne L1988
X89:
	.dbline 6022
; 		WDR();
; 	
; 	WDR();
	wdr
	.dbline 6023
;  	SAVE_DATA(MODE_ADDRESS, mode);
	lds R18,_mode
	ldi R16,229
	xcall _SAVE_DATA
	.dbline 6024
; 	WDR();
	wdr
	.dbline 6025
; 	SAVE_DATA(OUTPUT_ADDRESS, output);
	lds R18,_output
	ldi R16,228
	xcall _SAVE_DATA
	.dbline 6026
; 	WDR();
	wdr
	.dbline 6027
; 	SAVE_DATA(DIM_ADDRESS, dim);
	lds R18,_dim
	ldi R16,227
	xcall _SAVE_DATA
	.dbline 6028
; 	WDR();
	wdr
	.dbline 6029
; 	SAVE_DATA(SPEAKER_ADDRESS, speaker);
	lds R18,_speaker
	ldi R16,226
	xcall _SAVE_DATA
	.dbline 6030
; 	WDR();
	wdr
	.dbline 6031
; 	SAVE_DATA(MONITOR_ADDRESS, monitor_output);
	lds R18,_monitor_output
	ldi R16,225
	xcall _SAVE_DATA
	.dbline 6032
; 	WDR();
	wdr
	.dbline 6033
; 	SAVE_DATA(REFERENCE_ADDRESS, reference);
	lds R18,_reference
	ldi R16,224
	xcall _SAVE_DATA
	.dbline 6034
; 	WDR();
	wdr
	.dbline 6036
; 		
;  UART0_enable();
	xcall _UART0_enable
	.dbline 6037
;  SPI_enable();
	xcall _SPI_enable
	.dbline -2
L1987:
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
	.dbline 6042
;  	
; }
; /*************************************************************/
; void SAVE_DATA(unsigned char address1, unsigned char data1)
; {
	xjmp L1993
L1992:
	.dbline 6044
	wdr
L1993:
	.dbline 6043
;  while (EEPROMwrite(address1, data1))
	mov R18,R20
	mov R16,R22
	clr R17
	xcall _EEPROMwrite
	cpi R16,0
	cpc R16,R17
	brne L1992
X90:
	.dbline -2
L1991:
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
	.dbline 6048
; 	WDR();
; }
; /*************************************************************/
; void RECALL_MODE_FROM_EEPROM(void)
; {
	.dbline 6051
;  unsigned char data;
;  
;  UART0_disable();
	xcall _UART0_disable
	.dbline 6052
;  SPI_disable();
	xcall _SPI_disable
	.dbline 6054
; 	
;  data = EEPROMread(KEY_ADDRESS_MODE);		// check if valid data has been stored in EEPROM
	ldi R16,230
	ldi R17,0
	xcall _EEPROMread
	mov R20,R16
	.dbline 6056
;  
;  if (data == KEY){
	cpi R16,170
	brne L1996
	.dbline 6056
	.dbline 6057
;  	WDR();
	wdr
	.dbline 6058
; 	mode = EEPROMread(MODE_ADDRESS);
	ldi R16,229
	ldi R17,0
	xcall _EEPROMread
	sts _mode,R16
	.dbline 6059
; 	setup_temp_mode = mode;
	mov R2,R16
	sts _setup_temp_mode,R2
	.dbline 6060
; 	WDR();
	wdr
	.dbline 6061
; 	output = EEPROMread(OUTPUT_ADDRESS);
	ldi R16,228
	ldi R17,0
	xcall _EEPROMread
	sts _output,R16
	.dbline 6062
; 	WDR();
	wdr
	.dbline 6063
; 	dim = EEPROMread(DIM_ADDRESS);
	ldi R16,227
	ldi R17,0
	xcall _EEPROMread
	sts _dim,R16
	.dbline 6064
; 	WDR();
	wdr
	.dbline 6065
; 	speaker = EEPROMread(SPEAKER_ADDRESS);
	ldi R16,226
	ldi R17,0
	xcall _EEPROMread
	sts _speaker,R16
	.dbline 6066
; 	WDR();
	wdr
	.dbline 6067
; 	monitor_output = EEPROMread(MONITOR_ADDRESS);
	ldi R16,225
	ldi R17,0
	xcall _EEPROMread
	sts _monitor_output,R16
	.dbline 6068
; 	WDR();
	wdr
	.dbline 6069
; 	reference = EEPROMread(REFERENCE_ADDRESS);
	ldi R16,224
	ldi R17,0
	xcall _EEPROMread
	sts _reference,R16
	.dbline 6070
; 	WDR();
	wdr
	.dbline 6071
; 	input_type = EEPROMread(SOURCE_ADDRESS);
	ldi R16,223
	ldi R17,0
	xcall _EEPROMread
	sts _input_type,R16
	.dbline 6072
; 	WDR();
	wdr
	.dbline 6073
; 	}
L1996:
	.dbline 6075
; 
;  UART0_enable();
	xcall _UART0_enable
	.dbline 6076
;  SPI_enable();
	xcall _SPI_enable
	.dbline -2
L1995:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r data 20 c
	.dbend
	.dbfunc e main _main fV
	.even
_main::
	.dbline -1
	.dbline 6083
; 	
; }
; /*****************************************************************/
; /*			MAIN PROGRAM STARTS HERE							 */
; /*****************************************************************/
; void main()
; {
	.dbline 6084
;  	initialization();
	xcall _initialization
	.dbline 6086
;  	
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 6087
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 6088
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 6090
; 	
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 6091
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 6092
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 6094
; 	
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 6095
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 6096
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 6098
; 	
; 	CONFIGURE_ALTERA();
	xcall _CONFIGURE_ALTERA
	.dbline 6101
; 	//LOAD_ALTERA();
; 	//initialize the audio reciever
;  	init_CS8416();
	xcall _init_CS8416
	.dbline 6103
;  	//initialize the DSP
; 	RESET_SHARC();
	xcall _RESET_SHARC
	.dbline 6104
; 	RECALL_MODE_FROM_EEPROM();
	xcall _RECALL_MODE_FROM_EEPROM
	.dbline 6105
; 	RECALL_MIX_FROM_EEPROM();
	xcall _RECALL_MIX_FROM_EEPROM
	xjmp L2000
L1999:
	.dbline 6108
	.dbline 6109
	wdr
	.dbline 6113
	xcall _CS8416_READ_LOCK_ALL
	sts _Astatus,R16
	.dbline 6114
	xcall _RESET_CS8416_REF
	.dbline 6115
	lds R2,_Astatus
	sts _Adata,R2
	.dbline 6116
	xcall _TRANSLATE_AUDIO_INPUT_TYPE
	.dbline 6117
	lds R16,_Astatus
	xcall _ISOLATE_INPUT_STATUS
	sts _Astatus,R16
	.dbline 6118
	xcall _TRANSLATE_AUDIO_REFERENCE_INPUT
	.dbline 6119
	xcall _RESET_CS8416
	.dbline 6121
	wdr
	.dbline 6140
	xcall _ALTERA_TRANSLATE_UART0
	.dbline 6141
	xcall _ALTERA_SORT
	.dbline 6142
	xcall _ALTERA_read_write
	.dbline 6143
	xcall _ALIGNMENT_CHECK
	sts _error0,R16
	.dbline 6164
	in R16,0x1
	xcall _DOLBY_error
	sts _Dstatus,R16
	.dbline 6165
	xcall _SPI_translation
	.dbline 6166
	xcall _Metadata_translation
	.dbline 6168
	wdr
	.dbline 6174
	ldi R16,<_uart_rx_buffer0
	ldi R17,>_uart_rx_buffer0
	xcall _UART0_translate
	.dbline 6175
	xcall _UART0_setup
	.dbline 6176
	xcall _UART0_transmit_counter
	.dbline 6178
	wdr
	.dbline 6182
	xcall _UART1_translate
	.dbline 6184
	wdr
	.dbline 6187
	xcall _SAVE_MIX_IN_EEPROM
	.dbline 6188
	xcall _SPI_control
	.dbline 6190
	xcall _DOLBY_RESET
	.dbline 6192
L2000:
	.dbline 6107
	xjmp L1999
X91:
	.dbline -2
L1998:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v106w\v106w.c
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
