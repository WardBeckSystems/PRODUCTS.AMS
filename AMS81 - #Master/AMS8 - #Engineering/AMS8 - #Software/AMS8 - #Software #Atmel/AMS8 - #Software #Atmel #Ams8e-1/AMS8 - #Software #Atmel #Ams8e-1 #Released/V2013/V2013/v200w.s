	.module v200w.c
	.area data(ram, con, rel)
_lock_status::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e lock_status _lock_status c
_lock_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e lock_counter _lock_counter i
_ref_lock_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e ref_lock_counter _ref_lock_counter i
_ref_lock_status::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e ref_lock_status _ref_lock_status c
_input::
	.blkb 1
	.area idata
	.byte 49
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e input _input c
_input_type::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e input_type _input_type c
_pinput_type::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e pinput_type _pinput_type c
_information_refresh::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e information_refresh _information_refresh c
_data_available0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e data_available0 _data_available0 c
_uart_received0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e uart_received0 _uart_received0 c
_uart_rx_index0::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e uart_rx_index0 _uart_rx_index0 c
_uart_tx_index0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e uart_tx_index0 _uart_tx_index0 c
_tx_send_data0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e tx_send_data0 _tx_send_data0 c
_rx_index0::
	.blkb 1
	.area idata
	.byte 32
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e rx_index0 _rx_index0 c
_rx_index_temp0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e rx_index_temp0 _rx_index_temp0 c
_uart_sort_data0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e uart_sort_data0 _uart_sort_data0 c
_uart_new_data_sorted0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e uart_new_data_sorted0 _uart_new_data_sorted0 c
_uart_received_POUND0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e uart_received_POUND0 _uart_received_POUND0 c
_uart_received_DOLLAR0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e uart_received_DOLLAR0 _uart_received_DOLLAR0 c
_translate_index0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e translate_index0 _translate_index0 c
_POUND_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e POUND_index _POUND_index c
_DOLLAR_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e DOLLAR_index _DOLLAR_index c
_uart_byte0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e uart_byte0 _uart_byte0 c
_uart_byte0_next::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e uart_byte0_next _uart_byte0_next c
_uart_received1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e uart_received1 _uart_received1 c
_uart_rx_index1::
	.blkb 1
	.area idata
	.byte 9
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e uart_rx_index1 _uart_rx_index1 c
_uart_tx_index1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e uart_tx_index1 _uart_tx_index1 c
_uart_tx_data1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e uart_tx_data1 _uart_tx_data1 c
_tx_send_data1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e tx_send_data1 _tx_send_data1 c
_rx_index1::
	.blkb 1
	.area idata
	.byte 32
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e rx_index1 _rx_index1 c
_rx_index_temp1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e rx_index_temp1 _rx_index_temp1 c
_uart_sort_data1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e uart_sort_data1 _uart_sort_data1 c
_uart_new_data_sorted1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e uart_new_data_sorted1 _uart_new_data_sorted1 c
_uart_received_POUND1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e uart_received_POUND1 _uart_received_POUND1 c
_uart_received_DOLLAR1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e uart_received_DOLLAR1 _uart_received_DOLLAR1 c
_translate_index1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e translate_index1 _translate_index1 c
_uart_byte1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e uart_byte1 _uart_byte1 c
_uart_byte1_next::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e uart_byte1_next _uart_byte1_next c
_mode1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e mode1 _mode1 c
_mode2::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e mode2 _mode2 c
_ProgramNumber::
	.blkb 1
	.area idata
	.byte 49
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e ProgramNumber _ProgramNumber c
_reference::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e reference _reference c
_speaker_mute::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e speaker_mute _speaker_mute c
_volume_level::
	.blkb 1
	.area idata
	.byte 30
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e volume_level _volume_level c
_audio_monitor::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e audio_monitor _audio_monitor c
_preset_index::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e preset_index _preset_index c
_current_preset::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e current_preset _current_preset c
_save_preset::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e save_preset _save_preset c
_preset_selector::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e preset_selector _preset_selector c
_save_data::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e save_data _save_data c
_setup_mode::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e setup_mode _setup_mode c
_setup_temp_mode::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e setup_temp_mode _setup_temp_mode c
_PLEenable::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e PLEenable _PLEenable c
_PLE::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e PLE _PLE c
_pPLEenable::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e pPLEenable _pPLEenable c
_monitor::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e monitor _monitor c
_mode::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e mode _mode c
_output::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e output _output c
_monitorON::
	.blkb 1
	.area idata
	.byte 16
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e monitorON _monitorON c
_voiceover::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e voiceover _voiceover c
_VoiceoverEnable::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e VoiceoverEnable _VoiceoverEnable c
_swap::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e swap _swap c
_DimEnable::
	.blkb 1
	.area idata
	.byte 61
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e DimEnable _DimEnable c
_dim::
	.blkb 1
	.area idata
	.byte 61
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e dim _dim c
_bypass4::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e bypass4 _bypass4 c
_bypass3::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e bypass3 _bypass3 c
_bypass2::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e bypass2 _bypass2 c
_bypass1::
	.blkb 1
	.area idata
	.byte 16
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e bypass1 _bypass1 c
_DialNormEnabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e DialNormEnabled _DialNormEnabled c
_MixLevelEnabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e MixLevelEnabled _MixLevelEnabled c
_DataRateEnabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e DataRateEnabled _DataRateEnabled c
_FrameRateEnabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e FrameRateEnabled _FrameRateEnabled c
_ext_volume_level::
	.blkb 1
	.area idata
	.byte 30
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e ext_volume_level _ext_volume_level c
_error0::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e error0 _error0 c
_mode2volume::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e mode2volume _mode2volume c
_altera_aes4_input::
	.blkb 1
	.area idata
	.byte 3
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e altera_aes4_input _altera_aes4_input c
_altera_aes3_input_MSB::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e altera_aes3_input_MSB _altera_aes3_input_MSB c
_altera_aes3_input_LSB::
	.blkb 1
	.area idata
	.byte 2
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e altera_aes3_input_LSB _altera_aes3_input_LSB c
_altera_aes2_input::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e altera_aes2_input _altera_aes2_input c
_altera_aes1_input::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e altera_aes1_input _altera_aes1_input c
_altera_audio_input::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e altera_audio_input _altera_audio_input c
_altera_reference_input::
	.blkb 1
	.area idata
	.byte 5
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e altera_reference_input _altera_reference_input c
_demuxselect::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e demuxselect _demuxselect c
_demux12select::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e demux12select _demux12select c
_monitor_output::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e monitor_output _monitor_output c
_monitor_select::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e monitor_select _monitor_select c
_monitor_individual_channels::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e monitor_individual_channels _monitor_individual_channels c
_RAW_bitstream_format1::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e RAW_bitstream_format1 _RAW_bitstream_format1 c
_RAW_bitstream_format::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e RAW_bitstream_format _RAW_bitstream_format c
_buffer_count::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e buffer_count _buffer_count c
_loop_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e loop_counter _loop_counter i
_bit_depth::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e bit_depth _bit_depth c
_dolby_reset::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e dolby_reset _dolby_reset c
_bootloader::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e bootloader _bootloader c
_mode4_flag::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e mode4_flag _mode4_flag c
_mode4_non_input4_select::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e mode4_non_input4_select _mode4_non_input4_select c
_preset_gain_receive::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e preset_gain_receive _preset_gain_receive c
_error_checker::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e error_checker _error_checker c
_speaker_enabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e speaker_enabled _speaker_enabled c
_mute_speaker_flag::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e mute_speaker_flag _mute_speaker_flag c
_calibration_data::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e calibration_data _calibration_data c
_calibration::
	.blkb 1
	.area idata
	.byte 61
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e calibration _calibration c
_dialnorm_enabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e dialnorm_enabled _dialnorm_enabled c
_dialnorm_settings::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e dialnorm_settings _dialnorm_settings c
_analog_available::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e analog_available _analog_available c
_mode6_aes_or_analog_input_flag::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbsym e mode6_aes_or_analog_input_flag _mode6_aes_or_analog_input_flag c
	.area bootloader(rom, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.area text(rom, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbfunc e wait_ms _wait_ms fV
;              i -> R20,R21
;           time -> R16,R17
	.even
_wait_ms::
	xcall push_gset1
	.dbline -1
	.dbline 868
; //Ams8E-1 C1.01 for Issue 2 PCB (2 Group Demux Working)
; //April 20, 2006
; //128K of Program Flash
; //4k of EEPROM and SRAM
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
; #define MODE5				 5
; #define MODE6				 6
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
; #define ERROR_COUNTER		 200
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
; #define VOL_HUND_MAX		  1
; #define VOL_TENS_MAX		  10
; #define VOL_ONES_MAX		  10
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
; #define CALIBRATION_ADDRESS		KEY_ADDRESS_MODE-8
; 
; /* Altera Constants */
; 
; #define ALIGNED_DATA0			   chV
; #define ALIGNED_DATA1			   NO2
; #define ALIGNED_DATA2			   NO0
; #define ALIGNED_DATA3			   NO1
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
; #define AES75						1
; #define AES110						2
; #define ANALOG						3
; #define SDI12						4
; #define SDI34						5
; #define INTERNAL					0
; 
; #define ANALOG_CALIBRATION			7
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
; #define CH78						1  
; 
; #define SET1_ANALOG					10
; #define SET1_AES75					11
; #define SET1_AES110					12
; #define SET1_SDI12					13
; #define SET1_SDI34					14
; #define SET2_ANALOG					15
; #define SET2_AES75					16
; #define SET2_AES110					17
; #define SET2_SDI12					18
; #define SET2_SDI34					19
; #define SET3_ANALOG					20
; #define SET3_AES75					21
; #define SET3_AES110					22
; #define SET3_SDI12					23
; #define SET3_SDI34					24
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
; unsigned char PLEenable = YES, PLE = YES, pPLEenable = YES;
; unsigned char monitor = ON, mode = MODE1, output = VARIABLE;
; unsigned char monitorON = 0x10;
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
; unsigned char error_checker = 0;
; 
; unsigned char speaker_enabled = YES;
; unsigned char mute_speaker_flag = 0;
; unsigned char calibration_data = 1;
; unsigned char calibration = 61;
; unsigned char dialnorm_enabled = YES;
; unsigned char dialnorm_settings = 0xFF;
; 
; unsigned char analog_available = NO;
; unsigned char mode6_aes_or_analog_input_flag = NO;
; unsigned char analog_sdi_4, analog_sdi_3_MSB, analog_sdi_3_LSB, analog_sdi_2, analog_sdi_1;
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
; void CALIBRATION_SETUP(void);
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
; void ANALOG_CHECK(void);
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
	.dbline 871
; 	int i;
; 	
; 	while(time){
	.dbline 872
; 	 		  for(i=0;i<100;i++)
	clr R20
	clr R21
L5:
	.dbline 873
	wdr
L6:
	.dbline 872
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 872
	cpi R20,100
	ldi R30,0
	cpc R21,R30
	brlt L5
	.dbline 875
	subi R16,1
	sbci R17,0
	.dbline 876
L3:
	.dbline 871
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
	.dbline 881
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
	.dbline 884
; 	int i;
; 	
; 	while(time){
	.dbline 885
; 	 		  for(i=0;i<=1;i++)
	clr R20
	clr R21
L13:
	.dbline 886
	wdr
L14:
	.dbline 885
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 885
	ldi R24,1
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge L13
	.dbline 888
	subi R16,1
	sbci R17,0
	.dbline 889
L11:
	.dbline 884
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
	.dbline 895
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
	.dbline 898
;  //stop errant interrupts until set up
; 
;  CLI(); 	   			  //disable all interrupts
	cli
	.dbline 899
;  XDIV  = 0x00; 			  //xtal divider
	clr R2
	out 0x3c,R2
	.dbline 900
;  XMCRA = 0x00; 			  //external memory
	sts 109,R2
	.dbline 901
;  port_init();
	xcall _port_init
	.dbline 902
;  spi_init();
	xcall _spi_init
	.dbline 903
;  watchdog_init();
	xcall _watchdog_init
	.dbline 904
;  uart0_init();
	xcall _uart0_init
	.dbline 905
;  uart1_init();
	xcall _uart1_init
	.dbline 907
;  
;  MCUCR = 0x00;
	clr R2
	out 0x35,R2
	.dbline 908
;  MCUCSR = 0x00;	 		  //JTAG enabled
	out 0x34,R2
	.dbline 909
;  EICRA = 0x00; 	 		  //extended ext ints
	sts 106,R2
	.dbline 910
;  EICRB = 0x00; 			  //extended ext ints
	out 0x3a,R2
	.dbline 911
;  EIMSK = 0x00;
	out 0x39,R2
	.dbline 912
;  TIMSK = 0x00; 			  //timer interrupt sources
	out 0x37,R2
	.dbline 913
;  ETIMSK = 0x00; 		  //extended timer interrupt sources
	sts 125,R2
	.dbline 914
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
	.dbline 922
; 
;  //all peripherals are now initialised
; }
; /*********************************************************************/
; // in the data direction registers 1 = output, 0 = input
; 
; void port_init(void)
; {
	.dbline 923
;  PORTA = 0xFF;
	ldi R24,255
	out 0x1b,R24
	.dbline 924
;  DDRA  = 0xF0;
	ldi R24,240
	out 0x1a,R24
	.dbline 925
;  PORTB = 0xF4;
	ldi R24,244
	out 0x18,R24
	.dbline 926
;  DDRB  = 0xFB;
	ldi R24,251
	out 0x17,R24
	.dbline 927
;  PORTC = 0xBF; //m103 output only
	ldi R24,191
	out 0x15,R24
	.dbline 928
;  DDRC  = 0xEF;
	ldi R24,239
	out 0x14,R24
	.dbline 929
;  PORTD = 0xFF;
	ldi R24,255
	out 0x12,R24
	.dbline 930
;  DDRD  = 0xBF;
	ldi R24,191
	out 0x11,R24
	.dbline 931
;  PORTE = 0xAF;
	ldi R24,175
	out 0x3,R24
	.dbline 932
;  DDRE  = 0x47;
	ldi R24,71
	out 0x2,R24
	.dbline 933
;  PORTF = 0xFF;
	ldi R24,255
	sts 98,R24
	.dbline 935
;  //DDRF  = 0xFC;
;  DDRF  = 0xF4;
	ldi R24,244
	sts 97,R24
	.dbline 936
;  PORTG = 0x1B;
	ldi R24,27
	sts 101,R24
	.dbline 937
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
	.dbline 944
;  
; }
; /******************************************************************/
; //Watchdog initialisation
; // prescale: 16K cycles
; void watchdog_init(void)
; {
	.dbline 945
;  WDR(); //this prevents a timout on enabling
	wdr
	.dbline 946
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
	.dbline 952
; }
; /*******************************************************************/
; //SPI initialisation
; // clock rate: 1228799hz
; void spi_init(void)
; {
	.dbline 953
;  SPCR = 0xCC; //setup SPI
	ldi R24,204
	out 0xd,R24
	.dbline 954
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
	.dbline 958
; }
; /*****************************************************************/
; void SPI_control(void)
; {
	.dbline 959
;  if (buffer_count >= SPI_BUFFER_CONSTANT){
	lds R24,_buffer_count
	cpi R24,3
	brlo L22
	.dbline 959
	.dbline 960
;  	SPI_disable1();
	xcall _SPI_disable1
	.dbline 961
; 	}
	xjmp L23
L22:
	.dbline 962
;  else if (loop_counter == LOOP_CONSTANT){
	lds R24,_loop_counter
	lds R25,_loop_counter+1
	cpi R24,144
	ldi R30,1
	cpc R25,R30
	brne L24
	.dbline 962
	.dbline 963
; 	SPI_enable1();
	xcall _SPI_enable1
	.dbline 964
; 	}
	xjmp L25
L24:
	.dbline 966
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
	.dbline 972
; 	
; }
; 
; 	
; void SPI_disable1(void)
; {
	.dbline 973
;  SPCR &= ~0x80;		  // disable the SPI interrupt
	cbi 0xd,7
	.dbline 974
;  buffer_full = NO;
	clr R2
	sts _buffer_full,R2
	.dbline 975
;  loop_counter = 0;
	clr R3
	sts _loop_counter+1,R3
	sts _loop_counter,R2
	.dbline 976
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
	.dbline 980
; }
; 
; void SPI_enable1(void)
; {
	.dbline 981
;  SPCR |= 0x80;		 // enable the SPI interrupt
	sbi 0xd,7
	.dbline 982
;  buffer_full = NO;
	clr R2
	sts _buffer_full,R2
	.dbline 983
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
	.dbline 988
; }
; 
; 	
; void SPI_disable(void)
; {
	.dbline 989
;  SPCR &= ~0x80;		  // disable the SPI interrupt
	cbi 0xd,7
	.dbline 990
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
	.dbline 996
;  //loop_counter = 0;
;  //buffer_count = 0;
; }
; 
; void SPI_enable(void)
; {
	.dbline 997
;  SPCR |= 0x80;		 // enable the SPI interrupt
	sbi 0xd,7
	.dbline 998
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
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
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
	.dbline 1004
;  //loop_counter = 0;
; }
; /*****************************************************************/
; #pragma interrupt_handler spi_stc_isr:18
; void spi_stc_isr(void)
; {
	.dbline 1008
;  
;  //byte in SPDR has been sent/received
; 
;  if (frame_sync == NO){
	lds R2,_frame_sync
	tst R2
	brne L31
	.dbline 1008
	.dbline 1009
;  	frame_sync2 = frame_sync1;		  		//move the previous byte to the MSByte
	lds R2,_frame_sync1
	sts _frame_sync2,R2
	.dbline 1010
; 	frame_sync1 = SPDR;						//move the new byte to the LSByte
	in R2,0xf
	sts _frame_sync1,R2
	.dbline 1012
; 	
; 	if (frame_sync2 == 0x02 && frame_sync1 == 0xCF){
	lds R24,_frame_sync2
	cpi R24,2
	brne L32
	mov R24,R2
	cpi R24,207
	brne L32
	.dbline 1012
	.dbline 1013
; 	   frame_sync = YES;	   			   //if frame sync has been received, put the rest of data in the array
	ldi R24,1
	sts _frame_sync,R24
	.dbline 1014
; 	   receive_in = 0;					   //reset index
	clr R2
	sts _receive_in,R2
	.dbline 1015
; 	   }
	.dbline 1016
; 	 }   
	xjmp L32
L31:
	.dbline 1018
;  
;  else if (frame_sync == YES){
	lds R24,_frame_sync
	cpi R24,1
	brne L35
	.dbline 1018
	.dbline 1019
;  	if (receive_in < 134){
	lds R24,_receive_in
	cpi R24,134
	brsh L37
	.dbline 1019
	.dbline 1020
; 	   SPI_data_buffer[receive_in] = SPDR;		//if frame sync has been received load buffer
	ldi R24,<_SPI_data_buffer
	ldi R25,>_SPI_data_buffer
	lds R30,_receive_in
	clr R31
	add R30,R24
	adc R31,R25
	in R2,0xf
	std z+0,R2
	.dbline 1021
; 	   receive_in++;				  			//increment index
	lds R24,_receive_in
	subi R24,255    ; addi 1
	sts _receive_in,R24
	.dbline 1022
; 	   }
	xjmp L38
L37:
	.dbline 1023
; 	else{
	.dbline 1024
; 	   SPI_data_buffer[135] = SPDR;				//if frame sync has been received load buffer
	in R2,0xf
	sts _SPI_data_buffer+135,R2
	.dbline 1025
; 	   frame_sync = NO;		  					//look for next frame sync
	clr R2
	sts _frame_sync,R2
	.dbline 1026
; 	   buffer_full = YES;						//buffer is full, allow for translation
	ldi R24,1
	sts _buffer_full,R24
	.dbline 1027
; 	   }
L38:
	.dbline 1028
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
	.dbline 1039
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
	.dbline 1040
;  UCSR0B = 0x00; 	 //disable while setting baud rate
	clr R2
	out 0xa,R2
	.dbline 1041
;  UCSR0A = 0x00;
	out 0xb,R2
	.dbline 1042
;  UCSR0C = 0x06;
	ldi R24,6
	sts 149,R24
	.dbline 1043
;  UBRR0L = 0x1F; 	 //set baud rate lo
	ldi R24,31
	out 0x9,R24
	.dbline 1044
;  UBRR0H = 0x00; 	 //set baud rate hi
	sts 144,R2
	.dbline 1045
;  UCSR0B = 0x98;
	ldi R24,152
	out 0xa,R24
	.dbline 1047
; 
;  PORTF |= 0x08; 	 //set U10 to be TX
	lds R24,98
	ori R24,8
	sts 98,R24
	.dbline 1048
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
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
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
	.dbline 1054
;  
; }
; 
; #pragma interrupt_handler uart0_rx_isr:19
; void uart0_rx_isr(void)
; {
	.dbline 1055
;   uart_rx_data0 = UDR0;
	in R2,0xc
	sts _uart_rx_data0,R2
	.dbline 1057
;  
;   uart_new_data_sorted0++;
	lds R24,_uart_new_data_sorted0
	subi R24,255    ; addi 1
	sts _uart_new_data_sorted0,R24
	.dbline 1058
;   if (uart_rx_index0 == UART_RECEIVE_BUFFER){
	lds R24,_uart_rx_index0
	cpi R24,255
	brne L42
	.dbline 1058
	.dbline 1059
;  	   uart_rx_index0 = 0;
	clr R2
	sts _uart_rx_index0,R2
	.dbline 1060
; 	   uart_rx_buffer0[uart_rx_index0] = uart_rx_data0;
	ldi R24,<_uart_rx_buffer0
	ldi R25,>_uart_rx_buffer0
	mov R30,R2
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_uart_rx_data0
	std z+0,R2
	.dbline 1061
; 	   }
	xjmp L43
L42:
	.dbline 1062
	.dbline 1063
	lds R24,_uart_rx_index0
	subi R24,255    ; addi 1
	sts _uart_rx_index0,R24
	.dbline 1064
	ldi R24,<_uart_rx_buffer0
	ldi R25,>_uart_rx_buffer0
	lds R30,_uart_rx_index0
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_uart_rx_data0
	std z+0,R2
	.dbline 1065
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
	.dbline 1069
;  	else{
;  	   uart_rx_index0++;
; 	   uart_rx_buffer0[uart_rx_index0] = uart_rx_data0;
; 	   }
; }
; 
; void UART0_disable(void)
; {
	.dbline 1070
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
	.dbline 1074
; }
; 
; void UART0_enable(void)
; {
	.dbline 1075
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
	.dbline 1084
; }
; /***************************************************************/
; //UART1 initialisation
; // desired baud rate:38400
; // actual baud rate:38400 (0.0%)
; // char size: 8 bit
; // parity: Disabled
; void uart1_init(void)
; {
	.dbline 1085
;  UCSR1B = 0x00; //disable while setting baud rate
	clr R2
	sts 154,R2
	.dbline 1086
;  UCSR1A = 0x00;
	sts 155,R2
	.dbline 1087
;  UCSR1C = 0x06;
	ldi R24,6
	sts 157,R24
	.dbline 1088
;  UBRR1L = 0x07; //set baud rate lo
	ldi R24,7
	sts 153,R24
	.dbline 1089
;  UBRR1H = 0x00; //set baud rate hi
	sts 152,R2
	.dbline 1090
;  UCSR1B = 0x98;
	ldi R24,152
	sts 154,R24
	.dbline 1092
;  
;  PORTD |= 0x20; 	 //set U10 to be TX
	sbi 0x12,5
	.dbline 1093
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
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
	.dbfunc e uart1_rx_isr _uart1_rx_isr fV
	.even
_uart1_rx_isr::
	st -y,R2
	st -y,R24
	in R2,0x3f
	st -y,R2
	.dbline -1
	.dbline 1099
	.dbline 1100
	lds R2,156
	sts _uart_rx_data1,R2
	.dbline 1101
	mov R24,R2
	cpi R24,80
	brne L48
	.dbline 1102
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
	.dbline 1110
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
	.dbline 1111
;  if (bootloader == YES){
	lds R24,_bootloader
	cpi R24,1
	brne L51
	.dbline 1111
	.dbline 1112
;  	SPI_disable();
	xcall _SPI_disable
	.dbline 1113
; 	UART0_disable();
	xcall _UART0_disable
	xjmp L54
L53:
	.dbline 1116
	.dbline 1117
	wdr
	.dbline 1118
	ldi R16,13
	xcall _UART1_transmit
	.dbline 1119
L54:
	.dbline 1116
	lds R2,_uart_tx_data1
	tst R2
	breq L53
	.dbline 1121
	jmp loader
	.dbline 1124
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
	.dbline 1128
	.dbline 1129
	lds R2,155
	sbrs R2,5
	rjmp L57
	.dbline 1129
	.dbline 1130
	sts 156,R16
	.dbline 1131
	lds R24,_uart_tx_data1
	subi R24,255    ; addi 1
	sts _uart_tx_data1,R24
	.dbline 1132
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
	.dbline 1136
; 	//asm("jmp 0x1F800");
; 	
; 	while (uart_tx_data1 == 0){
; 		WDR();
; 		UART1_transmit(0x0D);
; 		}
; 	
; 	asm("jmp loader");
; 	//asm("jmp 0x1f000");
; 	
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
	.dbline 1137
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
	.dbline 1141
; }
; /***************************************************************/
; void UART0_transmit_counter(void)
; {
	.dbline 1142
;  	if (transmit_counter0 != Transmit_Counter)
	lds R24,_transmit_counter0
	cpi R24,2
	breq L61
	.dbline 1143
; 	   transmit_counter0++;
	subi R24,255    ; addi 1
	sts _transmit_counter0,R24
	xjmp L62
L61:
	.dbline 1144
; 	else{
	.dbline 1145
; 	   transmit_counter0 = 0;	   //start the transmit counter
	clr R2
	sts _transmit_counter0,R2
	.dbline 1146
; 	   if (uart_tx_data0 == 0){
	lds R2,_uart_tx_data0
	tst R2
	brne L63
	.dbline 1146
	.dbline 1147
; 	   	  UART0_transmit(POUND);
	ldi R16,35
	xcall _UART0_transmit
	.dbline 1148
; 		  }
	xjmp L64
L63:
	.dbline 1149
; 	   else if (uart_tx_data0 == 1){
	lds R24,_uart_tx_data0
	cpi R24,1
	brne L65
	.dbline 1149
	.dbline 1150
; 		  UART0_transmit(chA);
	ldi R16,65
	xcall _UART0_transmit
	.dbline 1151
; 		  }
	xjmp L66
L65:
	.dbline 1152
; 	   else if (uart_tx_data0 == 2){
	lds R24,_uart_tx_data0
	cpi R24,2
	brne L67
	.dbline 1152
	.dbline 1153
; 		  UART0_transmit(Dformat);
	lds R16,_Dformat
	xcall _UART0_transmit
	.dbline 1154
; 		  }
	xjmp L68
L67:
	.dbline 1155
; 	   else if (uart_tx_data0 == 3){
	lds R24,_uart_tx_data0
	cpi R24,3
	brne L69
	.dbline 1155
	.dbline 1156
; 	   	  UART0_transmit(chB);
	ldi R16,66
	xcall _UART0_transmit
	.dbline 1157
; 		  }
	xjmp L70
L69:
	.dbline 1158
; 	   else if (uart_tx_data0 == 4){
	lds R24,_uart_tx_data0
	cpi R24,4
	brne L71
	.dbline 1158
	.dbline 1159
; 	   	  UART0_transmit(configuration);
	lds R16,_configuration
	xcall _UART0_transmit
	.dbline 1160
; 		  }
	xjmp L72
L71:
	.dbline 1161
; 	   else if (uart_tx_data0 == 5){
	lds R24,_uart_tx_data0
	cpi R24,5
	brne L73
	.dbline 1161
	.dbline 1162
; 	   	  UART0_transmit(chC);	  
	ldi R16,67
	xcall _UART0_transmit
	.dbline 1163
; 		  }
	xjmp L74
L73:
	.dbline 1164
; 	   else if (uart_tx_data0 == 6){
	lds R24,_uart_tx_data0
	cpi R24,6
	brne L75
	.dbline 1164
	.dbline 1165
; 	   	  UART0_transmit(ProgramNumber);
	lds R16,_ProgramNumber
	xcall _UART0_transmit
	.dbline 1166
; 		  }
	xjmp L76
L75:
	.dbline 1167
; 	   else if (uart_tx_data0 == 7){
	lds R24,_uart_tx_data0
	cpi R24,7
	brne L77
	.dbline 1167
	.dbline 1168
; 	   	  UART0_transmit(dialnorm);
	lds R16,_dialnorm
	xcall _UART0_transmit
	.dbline 1169
; 		  }
	xjmp L78
L77:
	.dbline 1170
; 	   else if (uart_tx_data0 == 8){
	lds R24,_uart_tx_data0
	cpi R24,8
	brne L79
	.dbline 1170
	.dbline 1171
; 	   	  UART0_transmit(chD);
	ldi R16,68
	xcall _UART0_transmit
	.dbline 1172
; 		  }
	xjmp L80
L79:
	.dbline 1173
; 	   else if (uart_tx_data0 == 9){
	lds R24,_uart_tx_data0
	cpi R24,9
	brne L81
	.dbline 1173
	.dbline 1174
; 	   	  UART0_transmit(mixlevel);
	lds R16,_mixlevel
	xcall _UART0_transmit
	.dbline 1175
; 		  }
	xjmp L82
L81:
	.dbline 1176
; 	   else if (uart_tx_data0 == 10){
	lds R24,_uart_tx_data0
	cpi R24,10
	brne L83
	.dbline 1176
	.dbline 1177
; 	   	  UART0_transmit(chR);
	ldi R16,82
	xcall _UART0_transmit
	.dbline 1178
; 		  }
	xjmp L84
L83:
	.dbline 1179
; 	   else if (uart_tx_data0 == 11){
	lds R24,_uart_tx_data0
	cpi R24,11
	brne L85
	.dbline 1179
	.dbline 1180
; 	   	  UART0_transmit(frame_rate);
	lds R16,_frame_rate
	xcall _UART0_transmit
	.dbline 1181
; 		  }
	xjmp L86
L85:
	.dbline 1182
; 	   else if (uart_tx_data0 == 12){
	lds R24,_uart_tx_data0
	cpi R24,12
	brne L87
	.dbline 1182
	.dbline 1183
; 	   	  UART0_transmit(chT);
	ldi R16,84
	xcall _UART0_transmit
	.dbline 1184
; 		  }
	xjmp L88
L87:
	.dbline 1185
; 	   else if (uart_tx_data0 == 13){
	lds R24,_uart_tx_data0
	cpi R24,13
	brne L89
	.dbline 1185
	.dbline 1186
; 	   	  UART0_transmit(data_rate);
	lds R16,_data_rate
	xcall _UART0_transmit
	.dbline 1187
; 		  }
	xjmp L90
L89:
	.dbline 1188
; 	   else if (uart_tx_data0 == 14){
	lds R24,_uart_tx_data0
	cpi R24,14
	brne L91
	.dbline 1188
	.dbline 1189
; 	   	  UART0_transmit(chX);
	ldi R16,88
	xcall _UART0_transmit
	.dbline 1190
; 	   	  }
	xjmp L92
L91:
	.dbline 1191
; 	   else if (uart_tx_data0 == 15){
	lds R24,_uart_tx_data0
	cpi R24,15
	brne L93
	.dbline 1191
	.dbline 1192
; 	   	  UART0_transmit(extended_bitstream_request);
	lds R16,_extended_bitstream_request
	xcall _UART0_transmit
	.dbline 1193
; 		  }
	xjmp L94
L93:
	.dbline 1194
; 	   else if (uart_tx_data0 == 16){
	lds R24,_uart_tx_data0
	cpi R24,16
	breq X2
	xjmp L95
X2:
	.dbline 1194
	.dbline 1195
; 	   	  if (extended_bitstream_request == chA)
	lds R24,_extended_bitstream_request
	cpi R24,65
	brne L97
	.dbline 1196
; 		  	 UART0_transmit(dolby_bitstream_mode);
	lds R16,_dolby_bitstream_mode
	xcall _UART0_transmit
	xjmp L96
L97:
	.dbline 1197
; 		  else if (extended_bitstream_request == chB)
	lds R24,_extended_bitstream_request
	cpi R24,66
	brne L99
	.dbline 1198
; 		  	 UART0_transmit(dolby_surround_mode);
	lds R16,_dolby_surround_mode
	xcall _UART0_transmit
	xjmp L96
L99:
	.dbline 1199
; 		  else if (extended_bitstream_request == chC)
	lds R24,_extended_bitstream_request
	cpi R24,67
	brne L101
	.dbline 1200
; 		  	 UART0_transmit(center_mixlevel);
	lds R16,_center_mixlevel
	xcall _UART0_transmit
	xjmp L96
L101:
	.dbline 1201
; 		  else if (extended_bitstream_request == chD)
	lds R24,_extended_bitstream_request
	cpi R24,68
	brne L103
	.dbline 1202
; 		  	 UART0_transmit(surround_mixlevel);
	lds R16,_surround_mixlevel
	xcall _UART0_transmit
	xjmp L96
L103:
	.dbline 1203
; 		  else if (extended_bitstream_request == chE)
	lds R24,_extended_bitstream_request
	cpi R24,69
	brne L105
	.dbline 1204
; 		  	 UART0_transmit(rf_overmodulation);
	lds R16,_rf_overmodulation
	xcall _UART0_transmit
	xjmp L96
L105:
	.dbline 1209
; 		  //else if (extended_bitstream_request == chF)
; 		  //	 UART0_transmit(begin_gain);
; 		  //else if (extended_bitstream_request == chG)
; 		  //	 UART0_transmit(end_gain);
; 		  else if (extended_bitstream_request == chH)
	lds R24,_extended_bitstream_request
	cpi R24,72
	brne L107
	.dbline 1210
; 		  	 UART0_transmit(room_type);
	lds R16,_room_type
	xcall _UART0_transmit
	xjmp L96
L107:
	.dbline 1211
; 		  else if (extended_bitstream_request == chI)
	lds R24,_extended_bitstream_request
	cpi R24,73
	brne L109
	.dbline 1212
; 		  	 UART0_transmit(dolby_samplerate);
	lds R16,_dolby_samplerate
	xcall _UART0_transmit
	xjmp L96
L109:
	.dbline 1213
; 		  else if (extended_bitstream_request == chJ)
	lds R24,_extended_bitstream_request
	cpi R24,74
	brne L111
	.dbline 1214
; 		  	 UART0_transmit(bit_depth);
	lds R16,_bit_depth
	xcall _UART0_transmit
	xjmp L96
L111:
	.dbline 1216
; 		  
; 		  else if (extended_bitstream_request == chK)
	lds R24,_extended_bitstream_request
	cpi R24,75
	brne L113
	.dbline 1217
; 		  	 UART0_transmit(DD_lt_rt_surround_mix);
	lds R16,_DD_lt_rt_surround_mix
	xcall _UART0_transmit
	xjmp L96
L113:
	.dbline 1218
; 		  else if (extended_bitstream_request == chL)
	lds R24,_extended_bitstream_request
	cpi R24,76
	brne L115
	.dbline 1219
; 		  	 UART0_transmit(DD_lt_rt_center_mix);
	lds R16,_DD_lt_rt_center_mix
	xcall _UART0_transmit
	xjmp L96
L115:
	.dbline 1220
; 		  else if (extended_bitstream_request == chM)
	lds R24,_extended_bitstream_request
	cpi R24,77
	brne L117
	.dbline 1221
; 		  	 UART0_transmit(DD_stereo_downmix);
	lds R16,_DD_stereo_downmix
	xcall _UART0_transmit
	xjmp L96
L117:
	.dbline 1222
; 		  else if (extended_bitstream_request == chN)
	lds R24,_extended_bitstream_request
	cpi R24,78
	brne L119
	.dbline 1223
; 		  	 UART0_transmit(DD_lo_ro_center_mix);
	lds R16,_DD_lo_ro_center_mix
	xcall _UART0_transmit
	xjmp L96
L119:
	.dbline 1224
; 		  else if (extended_bitstream_request == chO)
	lds R24,_extended_bitstream_request
	cpi R24,79
	brne L121
	.dbline 1225
; 		  	 UART0_transmit(DD_lo_ro_surround_mix);
	lds R16,_DD_lo_ro_surround_mix
	xcall _UART0_transmit
	xjmp L96
L121:
	.dbline 1227
; 		  
; 		  else if (extended_bitstream_request == chP)
	lds R24,_extended_bitstream_request
	cpi R24,80
	brne L123
	.dbline 1228
; 		  	 UART0_transmit(dolby_surround_ex);
	lds R16,_dolby_surround_ex
	xcall _UART0_transmit
	xjmp L96
L123:
	.dbline 1229
; 		  else if (extended_bitstream_request == chQ)
	lds R24,_extended_bitstream_request
	cpi R24,81
	brne L125
	.dbline 1230
; 		  	 UART0_transmit(dolby_headphone);
	lds R16,_dolby_headphone
	xcall _UART0_transmit
	xjmp L96
L125:
	.dbline 1231
; 		  else if (extended_bitstream_request == chR)
	lds R24,_extended_bitstream_request
	cpi R24,82
	brne L127
	.dbline 1232
; 		  	 UART0_transmit(ad_converter);
	lds R16,_ad_converter
	xcall _UART0_transmit
	xjmp L96
L127:
	.dbline 1233
; 		  else if (extended_bitstream_request == chS)
	lds R24,_extended_bitstream_request
	cpi R24,83
	brne L129
	.dbline 1234
; 		  	 UART0_transmit(dynamic_range_gain);
	lds R16,_dynamic_range_gain
	xcall _UART0_transmit
	xjmp L96
L129:
	.dbline 1235
; 		  else if (extended_bitstream_request == chT)
	lds R24,_extended_bitstream_request
	cpi R24,84
	brne L131
	.dbline 1236
; 		  	 UART0_transmit(compression_gain);
	lds R16,_compression_gain
	xcall _UART0_transmit
	xjmp L96
L131:
	.dbline 1237
; 		  else if (extended_bitstream_request == chU)
	lds R24,_extended_bitstream_request
	cpi R24,85
	brne L133
	.dbline 1238
; 		  	 UART0_transmit(original_bitstream);
	lds R16,_original_bitstream
	xcall _UART0_transmit
	xjmp L96
L133:
	.dbline 1239
; 		  else if (extended_bitstream_request == chV)
	lds R24,_extended_bitstream_request
	cpi R24,86
	brne L135
	.dbline 1240
; 		  	 UART0_transmit(copyright);
	lds R16,_copyright
	xcall _UART0_transmit
	xjmp L96
L135:
	.dbline 1241
; 		  else if (extended_bitstream_request == chW)
	lds R24,_extended_bitstream_request
	cpi R24,87
	brne L137
	.dbline 1242
; 		  	 UART0_transmit(DC_highpass_filter);
	lds R16,_DC_highpass_filter
	xcall _UART0_transmit
	xjmp L96
L137:
	.dbline 1243
; 		  else if (extended_bitstream_request == chX)
	lds R24,_extended_bitstream_request
	cpi R24,88
	brne L139
	.dbline 1244
; 		  	 UART0_transmit(bandwidth_lowpass_filter);
	lds R16,_bandwidth_lowpass_filter
	xcall _UART0_transmit
	xjmp L96
L139:
	.dbline 1245
; 		  else if (extended_bitstream_request == chY)
	lds R24,_extended_bitstream_request
	cpi R24,89
	brne L141
	.dbline 1246
; 		  	 UART0_transmit(LFE_lowpass_filter);
	lds R16,_LFE_lowpass_filter
	xcall _UART0_transmit
	xjmp L96
L141:
	.dbline 1247
; 		  else if (extended_bitstream_request == chZ)
	lds R24,_extended_bitstream_request
	cpi R24,90
	brne L143
	.dbline 1248
; 		  	 UART0_transmit(surround_3db_attn);
	lds R16,_surround_3db_attn
	xcall _UART0_transmit
	xjmp L96
L143:
	.dbline 1249
; 		  else if (extended_bitstream_request == chF)
	lds R24,_extended_bitstream_request
	cpi R24,70
	brne L145
	.dbline 1250
; 		  	 UART0_transmit(surround_90_phase_shift);
	lds R16,_surround_90_phase_shift
	xcall _UART0_transmit
	xjmp L96
L145:
	.dbline 1252
; 	   	 
; 		  else if (uart_tx_data0 == 17){
	lds R24,_uart_tx_data0
	cpi R24,17
	brne L147
	.dbline 1252
	.dbline 1253
; 		  	 UART0_transmit(chK);
	ldi R16,75
	xcall _UART0_transmit
	.dbline 1254
; 			 }
	xjmp L96
L147:
	.dbline 1255
; 		  else if (uart_tx_data0 == 18){
	lds R24,_uart_tx_data0
	cpi R24,18
	brne L149
	.dbline 1255
	.dbline 1256
; 		  	 UART0_transmit(analog_available);
	lds R16,_analog_available
	xcall _UART0_transmit
	.dbline 1257
; 			 }
	xjmp L96
L149:
	.dbline 1259
; 		  else
; 		  	 UART0_transmit(NOT_AVAILABLE);
	ldi R16,255
	xcall _UART0_transmit
	.dbline 1260
; 		  }
	xjmp L96
L95:
	.dbline 1261
; 	   else if (uart_tx_data0 == 17){
	lds R24,_uart_tx_data0
	cpi R24,17
	brne L151
	.dbline 1261
	.dbline 1262
; 	   	  UART0_transmit(chM);
	ldi R16,77
	xcall _UART0_transmit
	.dbline 1263
; 		  }
	xjmp L152
L151:
	.dbline 1264
; 	   else if (uart_tx_data0 == 18){
	lds R24,_uart_tx_data0
	cpi R24,18
	brne L153
	.dbline 1264
	.dbline 1265
; 	      UART0_transmit(mode_select);
	lds R16,_mode_select
	xcall _UART0_transmit
	.dbline 1266
; 		  }
	xjmp L154
L153:
	.dbline 1267
; 	   else if (uart_tx_data0 == 19){
	lds R24,_uart_tx_data0
	cpi R24,19
	brne L155
	.dbline 1267
	.dbline 1268
; 	   	  UART0_transmit(DOLLAR);
	ldi R16,36
	xcall _UART0_transmit
	.dbline 1269
; 		  }
	xjmp L156
L155:
	.dbline 1272
; 	   //else if (uart_tx_data0 == 9){
; 	   else
; 	   	  uart_tx_data0 = 0;
	clr R2
	sts _uart_tx_data0,R2
L156:
L154:
L152:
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
	.dbline 1274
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
	.dbline 1278
; 		  //}
; 	   }
; }
; /****************************************************************/
; unsigned char UART0_receive(void)
; {
	.dbline 1283
;  unsigned char i;
;  unsigned char dummy;
;  
; 	/* wait for data to be recieved */
; 	if ((UCSR0A & 0x80) != 0){	//RXC0 is bit 7
	sbis 0xb,7
	rjmp L158
	.dbline 1283
	.dbline 1285
; 		/* get and return received data from buffer */
; 		if ((UCSR0A & 0x1C) == 0){ //Checking for Parity, Framing and Buffer Errors
	in R24,0xb
	andi R24,28
	brne L160
	.dbline 1285
	.dbline 1286
; 		   i = UDR0;
	in R20,0xc
	.dbline 1287
; 		   uart_received0++;
	lds R24,_uart_received0
	subi R24,255    ; addi 1
	sts _uart_received0,R24
	.dbline 1288
; 		   }
	xjmp L161
L160:
	.dbline 1289
; 		else{
	.dbline 1290
; 			dummy = UDR0;
	in R22,0xc
	.dbline 1291
; 			UART0_RX_RESET();			//restart UART0 receiver
	xcall _UART0_RX_RESET
	.dbline 1292
; 			}
L161:
	.dbline 1293
; 	}
L158:
	.dbline 1294
;  return i;
	mov R16,R20
	.dbline -2
L157:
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
	.dbline 1298
; }
; /****************************************************************/
; void UART0_RX_RESET(void)
; {
	.dbline 1299
;  UCSR0B &= ~0x10;			//disable RXEN
	cbi 0xa,4
	.dbline 1300
;  wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 1301
;  UCSR0B |= 0x10;			//enable RXEN
	sbi 0xa,4
	.dbline -2
L162:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART0_transmit _UART0_transmit fV
;           data -> R16
	.even
_UART0_transmit::
	.dbline -1
	.dbline 1305
	.dbline 1306
	sbis 0xb,5
	rjmp L164
	.dbline 1306
	.dbline 1307
	out 0xc,R16
	.dbline 1308
	lds R24,_uart_tx_data0
	subi R24,255    ; addi 1
	sts _uart_tx_data0,R24
	.dbline 1309
L164:
	.dbline -2
L163:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e UART0_receive_buffer _UART0_receive_buffer fV
;           data -> R16
	.even
_UART0_receive_buffer::
	.dbline -1
	.dbline 1313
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
	.dbline 1314
;  if (uart_received0 != 0){
	lds R2,_uart_received0
	tst R2
	breq L167
	.dbline 1314
	.dbline 1315
;  	uart_received0--;
	mov R24,R2
	subi R24,1
	sts _uart_received0,R24
	.dbline 1316
; 	uart_new_data_sorted0++;
	lds R24,_uart_new_data_sorted0
	subi R24,255    ; addi 1
	sts _uart_new_data_sorted0,R24
	.dbline 1317
;  	if (uart_rx_index0 == UART_RECEIVE_BUFFER){
	lds R24,_uart_rx_index0
	cpi R24,255
	brne L169
	.dbline 1317
	.dbline 1318
;  	   uart_rx_index0 = 0;
	clr R2
	sts _uart_rx_index0,R2
	.dbline 1319
; 	   uart_rx_buffer0[uart_rx_index0] = data;
	ldi R24,<_uart_rx_buffer0
	ldi R25,>_uart_rx_buffer0
	mov R30,R2
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 1320
; 	   }
	xjmp L170
L169:
	.dbline 1321
;  	else{
	.dbline 1322
;  	   uart_rx_index0++;
	lds R24,_uart_rx_index0
	subi R24,255    ; addi 1
	sts _uart_rx_index0,R24
	.dbline 1323
; 	   uart_rx_buffer0[uart_rx_index0] = data;
	ldi R24,<_uart_rx_buffer0
	ldi R25,>_uart_rx_buffer0
	lds R30,_uart_rx_index0
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 1324
; 	   }
L170:
	.dbline 1325
L167:
	.dbline -2
L166:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e UART0_translate _UART0_translate fV
;      data_temp -> <dead>
;         index2 -> R22
;              i -> R20
;    data_buffer -> R10,R11
	.even
_UART0_translate::
	xcall push_gset3
	movw R10,R16
	.dbline -1
	.dbline 1329
; 	}
; }
; /*************************************************************/
; void UART0_translate(unsigned char *data_buffer)
; {
	.dbline 1330
;   unsigned char index2=0;
	clr R22
	.dbline 1331
;   unsigned char i = 0;
	clr R20
	.dbline 1334
;   unsigned char data_temp;
;     
;   if ((uart_new_data_sorted0 != 0) && (uart_sort_data0 == NO)){
	lds R2,_uart_new_data_sorted0
	tst R2
	brne X3
	xjmp L172
X3:
	lds R2,_uart_sort_data0
	tst R2
	breq X4
	xjmp L172
X4:
	.dbline 1334
	.dbline 1335
;  	uart_new_data_sorted0--;
	lds R24,_uart_new_data_sorted0
	subi R24,1
	sts _uart_new_data_sorted0,R24
	.dbline 1336
; 	if ((uart_received_POUND0 == NO) && (*(data_buffer + translate_index0) == POUND)){
	lds R2,_uart_received_POUND0
	tst R2
	brne L174
	lds R30,_translate_index0
	clr R31
	add R30,R10
	adc R31,R11
	ldd R24,z+0
	cpi R24,35
	brne L174
	.dbline 1336
	.dbline 1338
; 		//POUND_index = data_buffer + translate_index0;	   // hold index for sorting purposes
; 		uart_received_POUND0 = YES;
	ldi R24,1
	sts _uart_received_POUND0,R24
	.dbline 1339
; 		rx_index_temp0 = 0;
	clr R2
	sts _rx_index_temp0,R2
	.dbline 1341
; 		//rx_buffer[7] = 0;  	   // erase content in rx_buffer in case of small data packet
; 		if (translate_index0 == UART_RECEIVE_BUFFER)
	lds R24,_translate_index0
	cpi R24,255
	brne L176
	.dbline 1342
; 		   translate_index0 = 0;
	sts _translate_index0,R2
	xjmp L173
L176:
	.dbline 1344
; 		else
; 		   translate_index0++;
	lds R24,_translate_index0
	subi R24,255    ; addi 1
	sts _translate_index0,R24
	.dbline 1345
; 	   }
	xjmp L173
L174:
	.dbline 1347
; 
; 	else if ((uart_received_DOLLAR0 == NO) && (uart_received_POUND0 == YES)){
	lds R2,_uart_received_DOLLAR0
	tst R2
	breq X5
	xjmp L178
X5:
	lds R24,_uart_received_POUND0
	cpi R24,1
	breq X6
	xjmp L178
X6:
	.dbline 1347
	.dbline 1348
; 	   if (*(data_buffer + translate_index0) == DOLLAR){
	lds R30,_translate_index0
	clr R31
	add R30,R10
	adc R31,R11
	ldd R24,z+0
	cpi R24,36
	brne L180
	.dbline 1348
	.dbline 1350
; 		 	//DOLLAR_index = data_buffer + translate_index0;	   // hold index for sorting purposes
; 			uart_received_DOLLAR0 = YES;
	ldi R24,1
	sts _uart_received_DOLLAR0,R24
	.dbline 1351
; 			uart_sort_data0 = YES;		 					   // dollar has been received sort data
	sts _uart_sort_data0,R24
	.dbline 1352
; 			if (translate_index0 == UART_RECEIVE_BUFFER)
	lds R24,_translate_index0
	cpi R24,255
	brne L182
	.dbline 1353
; 			   translate_index0 = 0;
	clr R2
	sts _translate_index0,R2
	xjmp L173
L182:
	.dbline 1355
; 			else
; 			   translate_index0++;
	lds R24,_translate_index0
	subi R24,255    ; addi 1
	sts _translate_index0,R24
	.dbline 1356
; 			}
	xjmp L173
L180:
	.dbline 1357
; 		else{
	.dbline 1358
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
	.dbline 1359
; 			rx_index_temp0++;
	lds R24,_rx_index_temp0
	subi R24,255    ; addi 1
	sts _rx_index_temp0,R24
	.dbline 1360
; 			if (translate_index0 == UART_RECEIVE_BUFFER)
	lds R24,_translate_index0
	cpi R24,255
	brne L184
	.dbline 1361
; 			   translate_index0 = 0;
	clr R2
	sts _translate_index0,R2
	xjmp L173
L184:
	.dbline 1363
; 			else
; 			   translate_index0++;
	lds R24,_translate_index0
	subi R24,255    ; addi 1
	sts _translate_index0,R24
	.dbline 1364
; 			}
	.dbline 1365
;     	}
	xjmp L173
L178:
	.dbline 1367
; 	
; 	else{
	.dbline 1368
; 		 if (translate_index0 == UART_RECEIVE_BUFFER)
	lds R24,_translate_index0
	cpi R24,255
	brne L186
	.dbline 1369
; 	   	 	translate_index0 = 0;
	clr R2
	sts _translate_index0,R2
	xjmp L173
L186:
	.dbline 1371
; 		else
; 	   		translate_index0++;
	lds R24,_translate_index0
	subi R24,255    ; addi 1
	sts _translate_index0,R24
	.dbline 1372
; 		}
	.dbline 1374
; 	
; 	}
	xjmp L173
L172:
	.dbline 1377
;     
;   
;   else{
	.dbline 1380
;   
;   	 // if dollar and pound has been received then begin to process data
;   	 if ((uart_received_POUND0 == YES) && (uart_received_DOLLAR0 == YES)){
	lds R24,_uart_received_POUND0
	cpi R24,1
	breq X7
	xjmp L188
X7:
	lds R24,_uart_received_DOLLAR0
	cpi R24,1
	breq X8
	xjmp L188
X8:
	.dbline 1380
	.dbline 1384
; 	 
; 	 
; 	 /************************************************************/
; 	   if (setup_temp_mode != MODE4){
	lds R24,_setup_temp_mode
	cpi R24,4
	brne X9
	xjmp L190
X9:
	.dbline 1384
	.dbline 1387
; 	   	// check if general response A, B, C, E, F, G or A, B, C
; 		// check if A command reception
;   		if ((rx_buffer[0] == chA) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,65
	brne L192
	tst R22
	brne L192
	.dbline 1387
	.dbline 1388
; 		  	 index2++;
	inc R22
	.dbline 1389
; 			 }
L192:
	.dbline 1391
;         // check if B command reception
;   	    if ((rx_buffer[1] == chB) && (index2 == 1)){
	lds R24,_rx_buffer+1
	cpi R24,66
	brne L194
	cpi R22,1
	brne L194
	.dbline 1391
	.dbline 1392
; 		  	 index2++;
	inc R22
	.dbline 1393
; 			 }
L194:
	.dbline 1396
;         
; 		// check if C command reception
;   	    if ((rx_buffer[2] == chC) && (index2 == 2)){
	lds R24,_rx_buffer+2
	cpi R24,67
	brne L197
	cpi R22,2
	brne L197
	.dbline 1396
	.dbline 1397
; 		  	 index2++;
	inc R22
	.dbline 1398
; 			 }
L197:
	.dbline 1400
;         
; 		if ((rx_buffer[2] == chC) && (index2 == 3)){
	lds R24,_rx_buffer+2
	cpi R24,67
	brne L200
	cpi R22,3
	brne L200
	.dbline 1400
	.dbline 1401
; 			 index2++;
	inc R22
	.dbline 1402
; 			 ProgramNumber = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _ProgramNumber,R2
	.dbline 1403
; 			 }		
L200:
	.dbline 1415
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
	brne L204
	cpi R22,4
	brne L204
	.dbline 1415
	.dbline 1416
; 		  	 index2++;
	inc R22
	.dbline 1417
; 			 }
L204:
	.dbline 1419
;     
; 	    if ((rx_buffer[4] == chE) && (index2 == 5)){
	lds R24,_rx_buffer+4
	cpi R24,69
	brne L207
	cpi R22,5
	brne L207
	.dbline 1419
	.dbline 1420
; 		  	 index2++;
	inc R22
	.dbline 1421
; 			 input_type = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _input_type,R2
	.dbline 1422
; 			 if (input_type != pinput_type){
	lds R2,_pinput_type
	lds R3,_input_type
	cp R3,R2
	breq L211
	.dbline 1422
	.dbline 1423
; 			 	SAVE_DATA(SOURCE_ADDRESS, input_type);
	mov R18,R3
	ldi R16,223
	xcall _SAVE_DATA
	.dbline 1424
; 				WDR();
	wdr
	.dbline 1425
; 				pinput_type = input_type;
	lds R2,_input_type
	sts _pinput_type,R2
	.dbline 1426
; 				dolby_reset = YES;
	ldi R24,1
	sts _dolby_reset,R24
	.dbline 1427
; 				}
L211:
	.dbline 1428
; 			 }
L207:
	.dbline 1429
;   	    if ((rx_buffer[4] == chE) && (index2 == 6)){
	lds R24,_rx_buffer+4
	cpi R24,69
	brne L213
	cpi R22,6
	brne L213
	.dbline 1429
	.dbline 1430
; 			 index2++;
	inc R22
	.dbline 1431
; 			 if (input != rx_buffer[6])
	lds R2,_rx_buffer+6
	lds R3,_input
	cp R3,R2
	breq L216
	.dbline 1432
; 			 	dolby_reset = YES;
	ldi R24,1
	sts _dolby_reset,R24
L216:
	.dbline 1433
; 			 input = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _input,R2
	.dbline 1434
; 			 }
L213:
	.dbline 1437
;         
; 		// check if F command reception
;   	    if ((rx_buffer[7] == chF) && (index2 == 7)){
	lds R24,_rx_buffer+7
	cpi R24,70
	brne L220
	cpi R22,7
	brne L220
	.dbline 1437
	.dbline 1438
; 		  	 index2++;
	inc R22
	.dbline 1439
; 			 }
L220:
	.dbline 1440
;   	    if ((rx_buffer[7] == chF) && (index2 == 8)){
	lds R24,_rx_buffer+7
	cpi R24,70
	brne L223
	cpi R22,8
	brne L223
	.dbline 1440
	.dbline 1442
; 			 //index2++;
; 			 index2 = 11;
	ldi R22,11
	.dbline 1443
; 			 if ((rx_buffer[8] < VOL_HUND_MAX) && (rx_buffer[9] < VOL_TENS_MAX) && (rx_buffer[10] < VOL_ONES_MAX)){
	lds R24,_rx_buffer+8
	cpi R24,1
	brsh L226
	lds R24,_rx_buffer+9
	cpi R24,10
	brsh L226
	lds R24,_rx_buffer+10
	cpi R24,10
	brsh L226
	.dbline 1443
	.dbline 1444
; 			 	volume_level = rx_buffer[8]*100 + rx_buffer[9]*10 + rx_buffer[10];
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
	.dbline 1446
; 				//mute_enabled = NO;
; 				monitor = YES;
	ldi R24,1
	sts _monitor,R24
	.dbline 1447
; 				}
	xjmp L227
L226:
	.dbline 1448
; 			 else if ((rx_buffer[8] == chF) && (rx_buffer[9] == chF) && (rx_buffer[10] == chF))
	lds R24,_rx_buffer+8
	cpi R24,70
	brne L234
	lds R24,_rx_buffer+9
	cpi R24,70
	brne L234
	lds R24,_rx_buffer+10
	cpi R24,70
	brne L234
	.dbline 1450
; 			 	  //mute_enabled = YES;
; 				  monitor = NO;
	clr R2
	sts _monitor,R2
L234:
L227:
	.dbline 1451
; 			 }
L223:
	.dbline 1454
; 		
; 		// check if G command reception
; 		if ((rx_buffer[11] == chG) && (index2 == 11)){
	lds R24,_rx_buffer+11
	cpi R24,71
	brne L239
	cpi R22,11
	brne L239
	.dbline 1454
	.dbline 1455
; 			 index2++;
	inc R22
	.dbline 1456
; 			 }
L239:
	.dbline 1457
; 		if ((rx_buffer[11] == chG) && (index2 == 12)){
	lds R24,_rx_buffer+11
	cpi R24,71
	brne L242
	cpi R22,12
	brne L242
	.dbline 1457
	.dbline 1458
; 		  	 index2++;
	inc R22
	.dbline 1459
; 			 audio_monitor = rx_buffer[12];
	lds R2,_rx_buffer+12
	sts _audio_monitor,R2
	.dbline 1461
; 			 
; 			 preset_index = NO_PRESET;
	ldi R24,255
	sts _preset_index,R24
	.dbline 1462
; 			 if (mode == MODE2){
	lds R24,_mode
	cpi R24,2
	brne L246
	.dbline 1462
	.dbline 1463
; 			 	if (preset_index != current_preset)
	lds R2,_current_preset
	lds R3,_preset_index
	cp R3,R2
	breq L248
	.dbline 1464
; 				   save_data = YES;
	ldi R24,1
	sts _save_data,R24
	xjmp L249
L248:
	.dbline 1466
; 				else
; 				   save_data = NO;
	clr R2
	sts _save_data,R2
L249:
	.dbline 1468
; 			 
; 			 	save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1469
; 			 	current_preset = preset_index;
	lds R2,_preset_index
	sts _current_preset,R2
	.dbline 1470
; 			 	}
L246:
	.dbline 1471
; 			 }
L242:
	.dbline 1473
; 		
; 		if ((rx_buffer[11] == chG) && (index2 == 13)){
	lds R24,_rx_buffer+11
	cpi R24,71
	brne L250
	cpi R22,13
	brne L250
	.dbline 1473
	.dbline 1474
; 			 index2++;
	inc R22
	.dbline 1475
; 			 preset_selector = rx_buffer[13];
	lds R2,_rx_buffer+13
	sts _preset_selector,R2
	.dbline 1476
; 			 } 	
L250:
	.dbline 1478
; 		// check if P command reception
; 		if ((rx_buffer[14] == chP) && (index2 == 14)){
	lds R24,_rx_buffer+14
	cpi R24,80
	brne L254
	cpi R22,14
	brne L254
	.dbline 1478
	.dbline 1479
; 			 index2++;
	inc R22
	.dbline 1480
; 			 }
L254:
	.dbline 1481
; 		if ((rx_buffer[14] == chP) && (index2 == 15)){
	lds R24,_rx_buffer+14
	cpi R24,80
	brne L257
	cpi R22,15
	brne L257
	.dbline 1481
	.dbline 1482
; 		  	 index2++;
	inc R22
	.dbline 1483
; 			 PLEenable = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _PLEenable,R2
	.dbline 1484
; 			 }
L257:
	.dbline 1487
; 		
; 		// check if V command reception
; 		if ((rx_buffer[16] == chV) && (index2 == 16)){
	lds R24,_rx_buffer+16
	cpi R24,86
	brne L261
	cpi R22,16
	brne L261
	.dbline 1487
	.dbline 1488
; 			 index2++;
	inc R22
	.dbline 1489
; 			 }
L261:
	.dbline 1490
; 		if ((rx_buffer[16] == chV) && (index2 == 17)){
	lds R24,_rx_buffer+16
	cpi R24,86
	brne L264
	cpi R22,17
	brne L264
	.dbline 1490
	.dbline 1491
; 		  	 index2++;
	inc R22
	.dbline 1492
; 			 voiceover = rx_buffer[17];
	lds R2,_rx_buffer+17
	sts _voiceover,R2
	.dbline 1493
; 			 }
L264:
	.dbline 1496
; 		 
; 		// check if X command reception
; 		if ((rx_buffer[18] == chX) && (index2 == 18)){
	lds R24,_rx_buffer+18
	cpi R24,88
	brne L268
	cpi R22,18
	brne L268
	.dbline 1496
	.dbline 1497
; 			 index2++;
	inc R22
	.dbline 1498
; 			 }
L268:
	.dbline 1499
; 		if ((rx_buffer[18] == chX) && (index2 == 19)){
	lds R24,_rx_buffer+18
	cpi R24,88
	breq X10
	xjmp L191
X10:
	cpi R22,19
	breq X11
	xjmp L191
X11:
	.dbline 1499
	.dbline 1500
; 		  	 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 1501
; 			 index2 = 0;
	clr R22
	.dbline 1502
; 			 extended_bitstream_request = rx_buffer[19];
	lds R2,_rx_buffer+19
	sts _extended_bitstream_request,R2
	.dbline 1504
; 			 
; 			 preset_gain_receive = NO;
	clr R2
	sts _preset_gain_receive,R2
	xjmp L276
L275:
	.dbline 1506
	.dbline 1507
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1508
	inc R20
	.dbline 1509
L276:
	.dbline 1506
; 	 		 
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L275
	.dbline 1511
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 
; 			 if (setup_mode == YES){
	lds R24,_setup_mode
	cpi R24,1
	breq X12
	xjmp L191
X12:
	.dbline 1511
	.dbline 1512
; 			 	mode = setup_temp_mode;		  //change mode to mode from User
	lds R2,_setup_temp_mode
	sts _mode,R2
	.dbline 1513
; 				SAVE_MODE_IN_EEPROM();
	xcall _SAVE_MODE_IN_EEPROM
	.dbline 1514
; 			  	setup_mode = NO;
	clr R2
	sts _setup_mode,R2
	.dbline 1515
; 				}
	.dbline 1516
; 			 }
	.dbline 1517
; 		  }
	xjmp L191
L190:
	.dbline 1518
; 	 else{
	.dbline 1522
; 	  /************************************************************/
; 	 	// check if general response A, B, C, E, F, G or A, B, C
; 		// check if A command reception
;   		if ((rx_buffer[0] == chA) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,65
	brne L280
	tst R22
	brne L280
	.dbline 1522
	.dbline 1523
; 		  	 index2++;
	inc R22
	.dbline 1524
; 			 }
L280:
	.dbline 1526
;         // check if B command reception
;   	    if ((rx_buffer[1] == chB) && (index2 == 1)){
	lds R24,_rx_buffer+1
	cpi R24,66
	brne L282
	cpi R22,1
	brne L282
	.dbline 1526
	.dbline 1527
; 		  	 index2++;
	inc R22
	.dbline 1528
; 			 }
L282:
	.dbline 1531
;         
; 		// check if C command reception
;   	    if ((rx_buffer[2] == chC) && (index2 == 2)){
	lds R24,_rx_buffer+2
	cpi R24,67
	brne L285
	cpi R22,2
	brne L285
	.dbline 1531
	.dbline 1532
; 		  	 index2++;
	inc R22
	.dbline 1533
; 			 }
L285:
	.dbline 1535
;         
; 		if ((rx_buffer[2] == chC) && (index2 == 3)){
	lds R24,_rx_buffer+2
	cpi R24,67
	brne L288
	cpi R22,3
	brne L288
	.dbline 1535
	.dbline 1536
; 			 index2++;
	inc R22
	.dbline 1537
; 			 ProgramNumber = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _ProgramNumber,R2
	.dbline 1538
; 			 }		
L288:
	.dbline 1550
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
	brne L292
	cpi R22,4
	brne L292
	.dbline 1550
	.dbline 1551
; 		  	 index2++;
	inc R22
	.dbline 1552
; 			 }
L292:
	.dbline 1554
;     
; 	    if ((rx_buffer[4] == chE) && (index2 == 5)){
	lds R24,_rx_buffer+4
	cpi R24,69
	brne L295
	cpi R22,5
	brne L295
	.dbline 1554
	.dbline 1555
; 		  	 index2++;
	inc R22
	.dbline 1556
; 			 input_type = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _input_type,R2
	.dbline 1557
; 			 if (input_type != pinput_type){
	lds R2,_pinput_type
	lds R3,_input_type
	cp R3,R2
	breq L299
	.dbline 1557
	.dbline 1558
; 			 	SAVE_DATA(SOURCE_ADDRESS, input_type);
	mov R18,R3
	ldi R16,223
	xcall _SAVE_DATA
	.dbline 1559
; 				WDR();
	wdr
	.dbline 1560
; 				pinput_type = input_type;
	lds R2,_input_type
	sts _pinput_type,R2
	.dbline 1561
; 				dolby_reset = YES;
	ldi R24,1
	sts _dolby_reset,R24
	.dbline 1562
; 				}
L299:
	.dbline 1563
; 			 }
L295:
	.dbline 1564
;   	    if ((rx_buffer[4] == chE) && (index2 == 6)){
	lds R24,_rx_buffer+4
	cpi R24,69
	brne L301
	cpi R22,6
	brne L301
	.dbline 1564
	.dbline 1565
; 			 index2++;
	inc R22
	.dbline 1566
; 			 if (input != rx_buffer[6])
	lds R2,_rx_buffer+6
	lds R3,_input
	cp R3,R2
	breq L304
	.dbline 1567
; 			 	dolby_reset = YES;
	ldi R24,1
	sts _dolby_reset,R24
L304:
	.dbline 1568
; 			 input = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _input,R2
	.dbline 1569
; 			 }
L301:
	.dbline 1572
;         
; 		// check if F command reception
;   	    if ((rx_buffer[7] == chF) && (index2 == 7)){
	lds R24,_rx_buffer+7
	cpi R24,70
	brne L308
	cpi R22,7
	brne L308
	.dbline 1572
	.dbline 1573
; 		  	 index2++;
	inc R22
	.dbline 1574
; 			 }
L308:
	.dbline 1575
;   	    if ((rx_buffer[7] == chF) && (index2 == 8)){
	lds R24,_rx_buffer+7
	cpi R24,70
	brne L311
	cpi R22,8
	brne L311
	.dbline 1575
	.dbline 1577
; 			 //index2++;
; 			 index2 = 11;
	ldi R22,11
	.dbline 1578
; 			 if ((rx_buffer[8] < VOL_HUND_MAX) && (rx_buffer[9] < VOL_ONES_MAX) && (rx_buffer[10] < VOL_ONES_MAX)){
	lds R24,_rx_buffer+8
	cpi R24,1
	brsh L314
	lds R24,_rx_buffer+9
	cpi R24,10
	brsh L314
	lds R24,_rx_buffer+10
	cpi R24,10
	brsh L314
	.dbline 1578
	.dbline 1579
; 			 	volume_level = rx_buffer[8]*100 + rx_buffer[9]*10 + rx_buffer[10];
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
	.dbline 1580
; 				monitor = YES;
	ldi R24,1
	sts _monitor,R24
	.dbline 1581
; 				}
L314:
	.dbline 1582
; 			 }
L311:
	.dbline 1583
; 		if ((rx_buffer[7] == chF) && (index2 == 11)){
	lds R24,_rx_buffer+7
	cpi R24,70
	brne L322
	cpi R22,11
	brne L322
	.dbline 1583
	.dbline 1584
; 		     index2 = 14;
	ldi R22,14
	.dbline 1587
; 			 //mute_enabled = NO;
; 			 //monitor = YES;
; 			 if ((rx_buffer[11] < VOL_HUND_MAX) && (rx_buffer[12] < VOL_TENS_MAX) && (rx_buffer[13] < VOL_ONES_MAX)){
	lds R24,_rx_buffer+11
	cpi R24,1
	brsh L325
	lds R24,_rx_buffer+12
	cpi R24,10
	brsh L325
	lds R24,_rx_buffer+13
	cpi R24,10
	brsh L325
	.dbline 1587
	.dbline 1588
; 			 	ext_volume_level = rx_buffer[11]*100 + rx_buffer[12]*10 + rx_buffer[13];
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
	.dbline 1589
; 				monitor = YES;
	ldi R24,1
	sts _monitor,R24
	.dbline 1590
; 				}
L325:
	.dbline 1591
; 			 }
L322:
	.dbline 1593
; 		// check if G command reception
; 		if ((rx_buffer[14] == chG) && (index2 == 14)){
	lds R24,_rx_buffer+14
	cpi R24,71
	brne L333
	cpi R22,14
	brne L333
	.dbline 1593
	.dbline 1594
; 			 index2++;
	inc R22
	.dbline 1595
; 			 }
L333:
	.dbline 1596
; 		if ((rx_buffer[14] == chG) && (index2 == 15)){
	lds R24,_rx_buffer+14
	cpi R24,71
	brne L336
	cpi R22,15
	brne L336
	.dbline 1596
	.dbline 1597
; 		  	 index2++;
	inc R22
	.dbline 1598
; 			 audio_monitor = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _audio_monitor,R2
	.dbline 1600
; 			 
; 			 preset_index = NO_PRESET;
	ldi R24,255
	sts _preset_index,R24
	.dbline 1601
; 			 if (mode == MODE2){
	lds R24,_mode
	cpi R24,2
	brne L340
	.dbline 1601
	.dbline 1602
; 			 	if (preset_index != current_preset)
	lds R2,_current_preset
	lds R3,_preset_index
	cp R3,R2
	breq L342
	.dbline 1603
; 				   save_data = YES;
	ldi R24,1
	sts _save_data,R24
	xjmp L343
L342:
	.dbline 1605
; 				else
; 				   save_data = NO;
	clr R2
	sts _save_data,R2
L343:
	.dbline 1607
; 			 
; 			 	save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1608
; 			 	current_preset = preset_index;
	lds R2,_preset_index
	sts _current_preset,R2
	.dbline 1609
; 			 	}
L340:
	.dbline 1610
; 			 }
L336:
	.dbline 1612
; 		
; 		if ((rx_buffer[14] == chG) && (index2 == 16)){
	lds R24,_rx_buffer+14
	cpi R24,71
	brne L344
	cpi R22,16
	brne L344
	.dbline 1612
	.dbline 1613
; 			 index2++;
	inc R22
	.dbline 1614
; 			 preset_selector = rx_buffer[16];
	lds R2,_rx_buffer+16
	sts _preset_selector,R2
	.dbline 1615
; 			 } 	
L344:
	.dbline 1617
; 		// check if P command reception
; 		if ((rx_buffer[17] == chP) && (index2 == 17)){
	lds R24,_rx_buffer+17
	cpi R24,80
	brne L348
	cpi R22,17
	brne L348
	.dbline 1617
	.dbline 1618
; 			 index2++;
	inc R22
	.dbline 1619
; 			 }
L348:
	.dbline 1620
; 		if ((rx_buffer[17] == chP) && (index2 == 18)){
	lds R24,_rx_buffer+17
	cpi R24,80
	brne L351
	cpi R22,18
	brne L351
	.dbline 1620
	.dbline 1621
; 		  	 index2++;
	inc R22
	.dbline 1622
; 			 PLEenable = rx_buffer[18];
	lds R2,_rx_buffer+18
	sts _PLEenable,R2
	.dbline 1623
; 			 }
L351:
	.dbline 1626
; 				 
; 		// check if X command reception
; 		if ((rx_buffer[19] == chX) && (index2 == 19)){
	lds R24,_rx_buffer+19
	cpi R24,88
	brne L355
	cpi R22,19
	brne L355
	.dbline 1626
	.dbline 1627
; 			 index2++;
	inc R22
	.dbline 1628
; 			 }
L355:
	.dbline 1629
; 		if ((rx_buffer[19] == chX) && (index2 == 20)){
	lds R24,_rx_buffer+19
	cpi R24,88
	brne L358
	cpi R22,20
	brne L358
	.dbline 1629
	.dbline 1630
; 		  	 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 1631
; 			 index2 = 0;
	clr R22
	.dbline 1632
; 			 extended_bitstream_request = rx_buffer[20];
	lds R2,_rx_buffer+20
	sts _extended_bitstream_request,R2
	.dbline 1634
; 		
; 			 preset_gain_receive = NO;
	clr R2
	sts _preset_gain_receive,R2
	xjmp L363
L362:
	.dbline 1636
	.dbline 1637
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1638
	inc R20
	.dbline 1639
L363:
	.dbline 1636
; 	 		 
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L362
	.dbline 1641
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 
; 			 if (setup_mode == YES){
	lds R24,_setup_mode
	cpi R24,1
	brne L365
	.dbline 1641
	.dbline 1642
; 			 	mode = setup_temp_mode;		  //change mode to mode from User
	lds R2,_setup_temp_mode
	sts _mode,R2
	.dbline 1643
; 				SAVE_MODE_IN_EEPROM();
	xcall _SAVE_MODE_IN_EEPROM
	.dbline 1644
; 			  	setup_mode = NO;
	clr R2
	sts _setup_mode,R2
	.dbline 1645
; 				}
L365:
	.dbline 1646
; 			 }
L358:
	.dbline 1647
; 		}
L191:
	.dbline 1649
; 	/***********************************************************/
; 	  if (setup_temp_mode != MODE4){
	lds R24,_setup_temp_mode
	cpi R24,4
	brne X13
	xjmp L367
X13:
	.dbline 1649
	.dbline 1651
; 	  // check if F command reception
;   	    if ((rx_buffer[0] == chF) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,70
	brne L369
	tst R22
	brne L369
	.dbline 1651
	.dbline 1652
; 		  	index2++;
	inc R22
	.dbline 1653
; 			 }
L369:
	.dbline 1654
;         if ((rx_buffer[0] == chF) && (index2 == 1)){
	lds R24,_rx_buffer
	cpi R24,70
	brne L371
	cpi R22,1
	brne L371
	.dbline 1654
	.dbline 1656
; 		  	 //index2++;
; 			 index2 = 4;
	ldi R22,4
	.dbline 1657
; 			 if ((rx_buffer[1] < VOL_HUND_MAX) && (rx_buffer[2] < VOL_TENS_MAX) && (rx_buffer[3] < VOL_ONES_MAX)){
	lds R24,_rx_buffer+1
	cpi R24,1
	brsh L373
	lds R24,_rx_buffer+2
	cpi R24,10
	brsh L373
	lds R24,_rx_buffer+3
	cpi R24,10
	brsh L373
	.dbline 1657
	.dbline 1658
; 			 	volume_level = rx_buffer[1]*100 + rx_buffer[2]*10 + rx_buffer[3];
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
	.dbline 1660
; 				//mute_enabled = NO;
; 				monitor = YES;
	ldi R24,1
	sts _monitor,R24
	.dbline 1661
; 				}
	xjmp L374
L373:
	.dbline 1662
; 			 else if ((rx_buffer[1] == chF) && (rx_buffer[2] == chF) && (rx_buffer[3] == chF))
	lds R24,_rx_buffer+1
	cpi R24,70
	brne L381
	lds R24,_rx_buffer+2
	cpi R24,70
	brne L381
	lds R24,_rx_buffer+3
	cpi R24,70
	brne L381
	.dbline 1664
; 			 	  //mute_enabled = YES;
; 				  monitor = NO;
	clr R2
	sts _monitor,R2
L381:
L374:
	.dbline 1666
; 			 //volume_level = rx_buffer[1]*100 + rx_buffer[2]*10 + rx_buffer[3];
; 			 }
L371:
	.dbline 1669
;   	    
; 		// check if E command reception
;   	    if ((rx_buffer[4] == chE) && (index2 == 4)){
	lds R24,_rx_buffer+4
	cpi R24,69
	brne L386
	cpi R22,4
	brne L386
	.dbline 1669
	.dbline 1670
; 		  	 index2++;
	inc R22
	.dbline 1671
; 			 }
L386:
	.dbline 1673
;     
; 	    if ((rx_buffer[4] == chE) && (index2 == 5)){
	lds R24,_rx_buffer+4
	cpi R24,69
	brne L389
	cpi R22,5
	brne L389
	.dbline 1673
	.dbline 1674
; 		  	 index2++;
	inc R22
	.dbline 1675
; 			 input_type = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _input_type,R2
	.dbline 1676
; 			 if (input_type != pinput_type){
	lds R2,_pinput_type
	lds R3,_input_type
	cp R3,R2
	breq L393
	.dbline 1676
	.dbline 1677
; 			 	SAVE_DATA(SOURCE_ADDRESS, input_type);
	mov R18,R3
	ldi R16,223
	xcall _SAVE_DATA
	.dbline 1678
; 				WDR();
	wdr
	.dbline 1679
; 				pinput_type = input_type;
	lds R2,_input_type
	sts _pinput_type,R2
	.dbline 1680
; 				dolby_reset = YES;
	ldi R24,1
	sts _dolby_reset,R24
	.dbline 1681
; 				}
L393:
	.dbline 1682
; 			 }
L389:
	.dbline 1683
;   	    if ((rx_buffer[4] == chE) && (index2 == 6)){
	lds R24,_rx_buffer+4
	cpi R24,69
	brne L395
	cpi R22,6
	brne L395
	.dbline 1683
	.dbline 1684
; 			 index2++;
	inc R22
	.dbline 1685
; 			 if (input != rx_buffer[6])
	lds R2,_rx_buffer+6
	lds R3,_input
	cp R3,R2
	breq L398
	.dbline 1686
; 			 	dolby_reset = YES;
	ldi R24,1
	sts _dolby_reset,R24
L398:
	.dbline 1687
; 			 input = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _input,R2
	.dbline 1688
; 			 }
L395:
	.dbline 1690
;         
; 		if ((rx_buffer[0] == chF) && (index2 == 7)){
	lds R24,_rx_buffer
	cpi R24,70
	breq X14
	xjmp L368
X14:
	cpi R22,7
	breq X15
	xjmp L368
X15:
	.dbline 1690
	.dbline 1691
; 			 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 1692
; 			 index2 = 0;
	clr R22
	.dbline 1694
; 			 
; 			 SPI_disable();	   // if volume change disable metadata reads
	xcall _SPI_disable
	xjmp L405
L404:
	.dbline 1696
	.dbline 1697
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1698
	inc R20
	.dbline 1699
L405:
	.dbline 1696
; 			 
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L404
	.dbline 1700
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 }
	.dbline 1701
; 		}
	xjmp L368
L367:
	.dbline 1702
; 	  else{
	.dbline 1704
; 	  	// check if F command reception
;   	    if ((rx_buffer[0] == chF) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,70
	brne L407
	tst R22
	brne L407
	.dbline 1704
	.dbline 1705
; 		  	index2++;
	inc R22
	.dbline 1706
; 			 }
L407:
	.dbline 1707
;         if ((rx_buffer[0] == chF) && (index2 == 1)){
	lds R24,_rx_buffer
	cpi R24,70
	brne L409
	cpi R22,1
	brne L409
	.dbline 1707
	.dbline 1709
; 		  	 //index2++;
; 			 index2 = 4;
	ldi R22,4
	.dbline 1710
; 			 if ((rx_buffer[1] < VOL_HUND_MAX) && (rx_buffer[2] < VOL_TENS_MAX) && (rx_buffer[3] < VOL_ONES_MAX)){
	lds R24,_rx_buffer+1
	cpi R24,1
	brsh L411
	lds R24,_rx_buffer+2
	cpi R24,10
	brsh L411
	lds R24,_rx_buffer+3
	cpi R24,10
	brsh L411
	.dbline 1710
	.dbline 1711
; 			 	volume_level = rx_buffer[1]*100 + rx_buffer[2]*10 + rx_buffer[3];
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
	.dbline 1712
; 				monitor = YES;
	ldi R24,1
	sts _monitor,R24
	.dbline 1713
; 				}
L411:
	.dbline 1714
; 			 }
L409:
	.dbline 1715
;   	    if ((rx_buffer[0] == chF) && (index2 = 4)){
	lds R24,_rx_buffer
	cpi R24,70
	brne L419
	ldi R22,4
	ldi R24,4
	tst R24
	breq L419
	.dbline 1715
	.dbline 1716
; 		     index2 = 7;
	ldi R22,7
	.dbline 1719
; 			 //mute_enabled = NO;
; 			 //monitor = NO;
; 			 if ((rx_buffer[4] < VOL_HUND_MAX) && (rx_buffer[5] < VOL_TENS_MAX) && (rx_buffer[6] < VOL_ONES_MAX)){
	lds R24,_rx_buffer+4
	cpi R24,1
	brsh L421
	lds R24,_rx_buffer+5
	cpi R24,10
	brsh L421
	lds R24,_rx_buffer+6
	cpi R24,10
	brsh L421
	.dbline 1719
	.dbline 1720
; 			 	ext_volume_level = rx_buffer[4]*100 + rx_buffer[5]*10 + rx_buffer[6];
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
	.dbline 1721
; 				monitor = YES;
	ldi R24,1
	sts _monitor,R24
	.dbline 1722
; 				}				
L421:
	.dbline 1723
; 			 }
L419:
	.dbline 1725
; 		// check if E command reception
;   	    if ((rx_buffer[7] == chE) && (index2 == 7)){
	lds R24,_rx_buffer+7
	cpi R24,69
	brne L429
	cpi R22,7
	brne L429
	.dbline 1725
	.dbline 1726
; 		  	 index2++;
	inc R22
	.dbline 1727
; 			 }
L429:
	.dbline 1729
;     
; 	    if ((rx_buffer[7] == chE) && (index2 == 8)){
	lds R24,_rx_buffer+7
	cpi R24,69
	brne L432
	cpi R22,8
	brne L432
	.dbline 1729
	.dbline 1730
; 		  	 index2++;
	inc R22
	.dbline 1731
; 			 input_type = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _input_type,R2
	.dbline 1732
; 			 if (input_type != pinput_type){
	lds R2,_pinput_type
	lds R3,_input_type
	cp R3,R2
	breq L436
	.dbline 1732
	.dbline 1733
; 			 	SAVE_DATA(SOURCE_ADDRESS, input_type);
	mov R18,R3
	ldi R16,223
	xcall _SAVE_DATA
	.dbline 1734
; 				WDR();
	wdr
	.dbline 1735
; 				pinput_type = input_type;
	lds R2,_input_type
	sts _pinput_type,R2
	.dbline 1736
; 				dolby_reset = YES;
	ldi R24,1
	sts _dolby_reset,R24
	.dbline 1737
; 				}
L436:
	.dbline 1738
; 			 }
L432:
	.dbline 1739
;   	    if ((rx_buffer[9] == chE) && (index2 == 9)){
	lds R24,_rx_buffer+9
	cpi R24,69
	brne L438
	cpi R22,9
	brne L438
	.dbline 1739
	.dbline 1740
; 			 index2++;
	inc R22
	.dbline 1741
; 			 if (input != rx_buffer[9])
	lds R3,_input
	cp R3,R24
	breq L441
	.dbline 1742
; 			 	dolby_reset = YES;
	ldi R24,1
	sts _dolby_reset,R24
L441:
	.dbline 1743
; 			 input = rx_buffer[9];
	lds R2,_rx_buffer+9
	sts _input,R2
	.dbline 1744
; 			 }
L438:
	.dbline 1746
;         
; 		if ((rx_buffer[0] == chF) && (index2 == 10)){
	lds R24,_rx_buffer
	cpi R24,70
	brne L445
	cpi R22,10
	brne L445
	.dbline 1746
	.dbline 1747
; 			 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 1748
; 			 index2 = 0;
	clr R22
	.dbline 1750
; 			 
; 			 SPI_disable();	   // if volume change disable metadata reads
	xcall _SPI_disable
	xjmp L448
L447:
	.dbline 1752
	.dbline 1753
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1754
	inc R20
	.dbline 1755
L448:
	.dbline 1752
; 			 
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L447
	.dbline 1756
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 }
L445:
	.dbline 1757
; 		}
L368:
	.dbline 1761
; 			
; 	/***********************************************************/
; 	    // check if P command reception
;   	    if ((rx_buffer[0] == chP) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,80
	brne L450
	tst R22
	brne L450
	.dbline 1761
	.dbline 1762
; 		  	index2++;
	inc R22
	.dbline 1763
; 			 }
L450:
	.dbline 1764
;         if ((rx_buffer[0] == chP) && (index2 == 1)){
	lds R24,_rx_buffer
	cpi R24,80
	brne L452
	cpi R22,1
	brne L452
	.dbline 1764
	.dbline 1765
; 		  	 index2++;
	inc R22
	.dbline 1766
; 			 PLEenable = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _PLEenable,R2
	.dbline 1767
; 			 }
L452:
	.dbline 1768
;   	    if ((rx_buffer[0] == chP) && (index2 == 2)){
	lds R24,_rx_buffer
	cpi R24,80
	brne L455
	cpi R22,2
	brne L455
	.dbline 1768
	.dbline 1769
; 			 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 1770
; 			 index2 = 0;
	clr R22
	xjmp L458
L457:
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
L458:
	.dbline 1772
; 			 
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L457
	.dbline 1776
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 }
L455:
	.dbline 1780
; 	
; 	/***********************************************************/
; 	    // check if K command reception
;   	    if ((rx_buffer[0] == chK) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,75
	brne L460
	tst R22
	brne L460
	.dbline 1780
	.dbline 1781
; 		  	 index2++;
	inc R22
	.dbline 1782
; 			 }
L460:
	.dbline 1783
;         if ((rx_buffer[0] == chK) && (index2 == 1)){
	lds R24,_rx_buffer
	cpi R24,75
	brne L462
	cpi R22,1
	brne L462
	.dbline 1783
	.dbline 1784
; 		  	 index2++;
	inc R22
	.dbline 1785
; 			 DialNormEnabled = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _DialNormEnabled,R2
	.dbline 1786
; 			 }
L462:
	.dbline 1787
; 	    if ((rx_buffer[0] == chK) && (index2 == 2)){
	lds R24,_rx_buffer
	cpi R24,75
	brne L465
	cpi R22,2
	brne L465
	.dbline 1787
	.dbline 1788
; 		  	 index2++;
	inc R22
	.dbline 1789
; 			 MixLevelEnabled = rx_buffer[2];
	lds R2,_rx_buffer+2
	sts _MixLevelEnabled,R2
	.dbline 1790
; 			 }
L465:
	.dbline 1791
; 	    if ((rx_buffer[0] == chK) && (index2 == 3)){
	lds R24,_rx_buffer
	cpi R24,75
	brne L468
	cpi R22,3
	brne L468
	.dbline 1791
	.dbline 1792
; 		  	 index2++;
	inc R22
	.dbline 1793
; 			 DataRateEnabled = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _DataRateEnabled,R2
	.dbline 1794
; 			 }
L468:
	.dbline 1795
; 		if ((rx_buffer[0] == chK) && (index2 == 4)){
	lds R24,_rx_buffer
	cpi R24,75
	brne L471
	cpi R22,4
	brne L471
	.dbline 1795
	.dbline 1796
; 		  	 index2++;
	inc R22
	.dbline 1797
; 			 FrameRateEnabled = rx_buffer[4];
	lds R2,_rx_buffer+4
	sts _FrameRateEnabled,R2
	.dbline 1798
; 			 }
L471:
	.dbline 1799
;   	    if ((rx_buffer[0] == chK) && (index2 == 5)){
	lds R24,_rx_buffer
	cpi R24,75
	brne L474
	cpi R22,5
	brne L474
	.dbline 1799
	.dbline 1800
; 			 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 1801
; 			 index2 = 0;
	clr R22
	xjmp L477
L476:
	.dbline 1803
	.dbline 1804
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1805
	inc R20
	.dbline 1806
L477:
	.dbline 1803
; 			 
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L476
	.dbline 1807
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 }
L474:
	.dbline 1811
; 			 		 
; 	/************************************************************/
; 	 	// check if H command reception
;   		if ((rx_buffer[0] == chH) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,72
	brne L479
	tst R22
	brne L479
	.dbline 1811
	.dbline 1812
; 		  	 index2++;
	inc R22
	.dbline 1813
; 			 }
L479:
	.dbline 1814
;         if ((rx_buffer[0] == chH) && (index2 == 1)){
	lds R24,_rx_buffer
	cpi R24,72
	breq X16
	xjmp L481
X16:
	cpi R22,1
	breq X17
	xjmp L481
X17:
	.dbline 1814
	.dbline 1815
; 			 if (rx_buffer[1] == PRESETA){
	lds R2,_rx_buffer+1
	tst R2
	brne L483
	.dbline 1815
	.dbline 1816
; 			 	preset_index = rx_buffer[1];
	sts _preset_index,R2
	.dbline 1817
; 				preset_gain_receive = YES;
	ldi R24,1
	sts _preset_gain_receive,R24
	.dbline 1818
; 				if (preset_index != current_preset)
	lds R2,_current_preset
	lds R3,_preset_index
	cp R3,R2
	breq L487
	.dbline 1819
; 				   save_data = YES;
	sts _save_data,R24
L487:
	.dbline 1822
; 				//else
; 				//   save_data = NO;
; 				save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1823
; 				current_preset = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _current_preset,R2
	.dbline 1824
; 				mix_channelsA_Rdata = rx_buffer[2];
	lds R2,_rx_buffer+2
	sts _mix_channelsA_Rdata,R2
	.dbline 1825
; 				mix_gainA_R[0] = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _mix_gainA_R,R2
	.dbline 1826
; 				mix_gainA_R[1] = rx_buffer[4];
	lds R2,_rx_buffer+4
	sts _mix_gainA_R+1,R2
	.dbline 1827
; 				mix_gainA_R[2] = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _mix_gainA_R+2,R2
	.dbline 1828
; 				mix_gainA_R[3] = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _mix_gainA_R+3,R2
	.dbline 1829
; 				mix_gainA_R[4] = rx_buffer[7];
	lds R2,_rx_buffer+7
	sts _mix_gainA_R+4,R2
	.dbline 1830
; 				mix_gainA_R[5] = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _mix_gainA_R+5,R2
	.dbline 1831
; 				mix_gainA_R[6] = rx_buffer[9];
	lds R2,_rx_buffer+9
	sts _mix_gainA_R+6,R2
	.dbline 1832
; 				mix_gainA_R[7] = rx_buffer[10];
	lds R2,_rx_buffer+10
	sts _mix_gainA_R+7,R2
	.dbline 1833
; 				}
	xjmp L484
L483:
	.dbline 1834
; 			 else if (rx_buffer[1] == PRESETB){
	lds R24,_rx_buffer+1
	cpi R24,1
	brne L506
	.dbline 1834
	.dbline 1835
; 			 	preset_index = rx_buffer[1];
	mov R2,R24
	sts _preset_index,R2
	.dbline 1836
; 				preset_gain_receive = YES;
	ldi R24,1
	sts _preset_gain_receive,R24
	.dbline 1837
; 				if (preset_index != current_preset)
	lds R2,_current_preset
	lds R3,_preset_index
	cp R3,R2
	breq L510
	.dbline 1838
; 				   save_data = YES;
	sts _save_data,R24
L510:
	.dbline 1841
; 				//else
; 				//   save_data = NO;
; 				save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1842
; 				current_preset = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _current_preset,R2
	.dbline 1843
; 				mix_channelsB_Rdata = rx_buffer[2];
	lds R2,_rx_buffer+2
	sts _mix_channelsB_Rdata,R2
	.dbline 1844
; 				mix_gainB_R[0] = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _mix_gainB_R,R2
	.dbline 1845
; 				mix_gainB_R[1] = rx_buffer[4];
	lds R2,_rx_buffer+4
	sts _mix_gainB_R+1,R2
	.dbline 1846
; 				mix_gainB_R[2] = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _mix_gainB_R+2,R2
	.dbline 1847
; 				mix_gainB_R[3] = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _mix_gainB_R+3,R2
	.dbline 1848
; 				mix_gainB_R[4] = rx_buffer[7];
	lds R2,_rx_buffer+7
	sts _mix_gainB_R+4,R2
	.dbline 1849
; 				mix_gainB_R[5] = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _mix_gainB_R+5,R2
	.dbline 1850
; 				mix_gainB_R[6] = rx_buffer[9];
	lds R2,_rx_buffer+9
	sts _mix_gainB_R+6,R2
	.dbline 1851
; 				mix_gainB_R[7] = rx_buffer[10];
	lds R2,_rx_buffer+10
	sts _mix_gainB_R+7,R2
	.dbline 1852
; 				}
	xjmp L507
L506:
	.dbline 1853
; 			 else if (rx_buffer[1] == PRESETC){
	lds R24,_rx_buffer+1
	cpi R24,2
	brne L529
	.dbline 1853
	.dbline 1854
; 			 	preset_index = rx_buffer[1];
	mov R2,R24
	sts _preset_index,R2
	.dbline 1855
; 				preset_gain_receive = YES;
	ldi R24,1
	sts _preset_gain_receive,R24
	.dbline 1856
; 				if (preset_index != current_preset)
	lds R2,_current_preset
	lds R3,_preset_index
	cp R3,R2
	breq L533
	.dbline 1857
; 				   save_data = YES;
	sts _save_data,R24
L533:
	.dbline 1860
; 				//else
; 				//   save_data = NO;
; 				save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1861
; 				current_preset = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _current_preset,R2
	.dbline 1862
; 				mix_channelsC_Rdata = rx_buffer[2];
	lds R2,_rx_buffer+2
	sts _mix_channelsC_Rdata,R2
	.dbline 1863
; 				mix_gainC_R[0] = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _mix_gainC_R,R2
	.dbline 1864
; 				mix_gainC_R[1] = rx_buffer[4];
	lds R2,_rx_buffer+4
	sts _mix_gainC_R+1,R2
	.dbline 1865
; 				mix_gainC_R[2] = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _mix_gainC_R+2,R2
	.dbline 1866
; 				mix_gainC_R[3] = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _mix_gainC_R+3,R2
	.dbline 1867
; 				mix_gainC_R[4] = rx_buffer[7];
	lds R2,_rx_buffer+7
	sts _mix_gainC_R+4,R2
	.dbline 1868
; 				mix_gainC_R[5] = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _mix_gainC_R+5,R2
	.dbline 1869
; 				mix_gainC_R[6] = rx_buffer[9];
	lds R2,_rx_buffer+9
	sts _mix_gainC_R+6,R2
	.dbline 1870
; 				mix_gainC_R[7] = rx_buffer[10];
	lds R2,_rx_buffer+10
	sts _mix_gainC_R+7,R2
	.dbline 1871
; 				}
	xjmp L530
L529:
	.dbline 1872
; 			 else if (rx_buffer[1] == PRESETD){
	lds R24,_rx_buffer+1
	cpi R24,3
	brne L552
	.dbline 1872
	.dbline 1873
; 			 	preset_index = rx_buffer[1];
	mov R2,R24
	sts _preset_index,R2
	.dbline 1874
; 				preset_gain_receive = YES;
	ldi R24,1
	sts _preset_gain_receive,R24
	.dbline 1875
; 				if (preset_index != current_preset)
	lds R2,_current_preset
	lds R3,_preset_index
	cp R3,R2
	breq L556
	.dbline 1876
; 				   save_data = YES;
	sts _save_data,R24
L556:
	.dbline 1879
; 				//else
; 				//   save_data = NO;
; 				save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1880
; 				current_preset = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _current_preset,R2
	.dbline 1881
; 				mix_channelsD_Rdata = rx_buffer[2];
	lds R2,_rx_buffer+2
	sts _mix_channelsD_Rdata,R2
	.dbline 1882
; 				mix_gainD_R[0] = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _mix_gainD_R,R2
	.dbline 1883
; 				mix_gainD_R[1] = rx_buffer[4];
	lds R2,_rx_buffer+4
	sts _mix_gainD_R+1,R2
	.dbline 1884
; 				mix_gainD_R[2] = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _mix_gainD_R+2,R2
	.dbline 1885
; 				mix_gainD_R[3] = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _mix_gainD_R+3,R2
	.dbline 1886
; 				mix_gainD_R[4] = rx_buffer[7];
	lds R2,_rx_buffer+7
	sts _mix_gainD_R+4,R2
	.dbline 1887
; 				mix_gainD_R[5] = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _mix_gainD_R+5,R2
	.dbline 1888
; 				mix_gainD_R[6] = rx_buffer[9];
	lds R2,_rx_buffer+9
	sts _mix_gainD_R+6,R2
	.dbline 1889
; 				mix_gainD_R[7] = rx_buffer[10];
	lds R2,_rx_buffer+10
	sts _mix_gainD_R+7,R2
	.dbline 1890
; 				}
L552:
L530:
L507:
L484:
	.dbline 1892
; 			 
; 			 SPI_disable();	   // if volume change disable metadata reads
	xcall _SPI_disable
	.dbline 1894
; 			 
; 			 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 1895
; 			 index2 = 0;
	clr R22
	xjmp L576
L575:
	.dbline 1896
	.dbline 1897
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1898
	inc R20
	.dbline 1899
L576:
	.dbline 1896
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L575
	.dbline 1900
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 }
L481:
	.dbline 1905
; 		
; 	
; 	/************************************************************/
; 	 	// check if J command reception
;   		if ((rx_buffer[0] == chJ) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,74
	brne L578
	tst R22
	brne L578
	.dbline 1905
	.dbline 1906
; 		  	 index2++;
	inc R22
	.dbline 1907
; 			 }
L578:
	.dbline 1908
;         if ((rx_buffer[0] == chJ) && (index2 == 1)){
	lds R24,_rx_buffer
	cpi R24,74
	breq X18
	xjmp L580
X18:
	cpi R22,1
	breq X19
	xjmp L580
X19:
	.dbline 1908
	.dbline 1909
; 			 if (rx_buffer[1] == PRESETA){
	lds R2,_rx_buffer+1
	tst R2
	brne L582
	.dbline 1909
	.dbline 1910
; 			 	preset_index = rx_buffer[1];
	sts _preset_index,R2
	.dbline 1911
; 				preset_gain_receive = YES;
	ldi R24,1
	sts _preset_gain_receive,R24
	.dbline 1912
; 				if (preset_index != current_preset)
	lds R2,_current_preset
	lds R3,_preset_index
	cp R3,R2
	breq L586
	.dbline 1913
; 				   save_data = YES;
	sts _save_data,R24
L586:
	.dbline 1916
; 				//else
; 				//   save_data = NO;
; 				save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1917
; 				current_preset = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _current_preset,R2
	.dbline 1918
; 				mix_channelsA_Ldata = rx_buffer[2];
	lds R2,_rx_buffer+2
	sts _mix_channelsA_Ldata,R2
	.dbline 1919
; 				mix_gainA[0] = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _mix_gainA,R2
	.dbline 1920
; 				mix_gainA[1] = rx_buffer[4];
	lds R2,_rx_buffer+4
	sts _mix_gainA+1,R2
	.dbline 1921
; 				mix_gainA[2] = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _mix_gainA+2,R2
	.dbline 1922
; 				mix_gainA[3] = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _mix_gainA+3,R2
	.dbline 1923
; 				mix_gainA[4] = rx_buffer[7];
	lds R2,_rx_buffer+7
	sts _mix_gainA+4,R2
	.dbline 1924
; 				mix_gainA[5] = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _mix_gainA+5,R2
	.dbline 1925
; 				mix_gainA[6] = rx_buffer[9];
	lds R2,_rx_buffer+9
	sts _mix_gainA+6,R2
	.dbline 1926
; 				mix_gainA[7] = rx_buffer[10];
	lds R2,_rx_buffer+10
	sts _mix_gainA+7,R2
	.dbline 1927
; 				}
	xjmp L583
L582:
	.dbline 1928
; 			 else if (rx_buffer[1] == PRESETB){
	lds R24,_rx_buffer+1
	cpi R24,1
	brne L605
	.dbline 1928
	.dbline 1929
; 			 	preset_index = rx_buffer[1];
	mov R2,R24
	sts _preset_index,R2
	.dbline 1930
; 				preset_gain_receive = YES;
	ldi R24,1
	sts _preset_gain_receive,R24
	.dbline 1931
; 				if (preset_index != current_preset)
	lds R2,_current_preset
	lds R3,_preset_index
	cp R3,R2
	breq L609
	.dbline 1932
; 				   save_data = YES;
	sts _save_data,R24
L609:
	.dbline 1935
; 				//else
; 				//   save_data = NO;
; 				save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1936
; 				current_preset = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _current_preset,R2
	.dbline 1937
; 				mix_channelsB_Ldata = rx_buffer[2];
	lds R2,_rx_buffer+2
	sts _mix_channelsB_Ldata,R2
	.dbline 1938
; 				mix_gainB[0] = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _mix_gainB,R2
	.dbline 1939
; 				mix_gainB[1] = rx_buffer[4];
	lds R2,_rx_buffer+4
	sts _mix_gainB+1,R2
	.dbline 1940
; 				mix_gainB[2] = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _mix_gainB+2,R2
	.dbline 1941
; 				mix_gainB[3] = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _mix_gainB+3,R2
	.dbline 1942
; 				mix_gainB[4] = rx_buffer[7];
	lds R2,_rx_buffer+7
	sts _mix_gainB+4,R2
	.dbline 1943
; 				mix_gainB[5] = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _mix_gainB+5,R2
	.dbline 1944
; 				mix_gainB[6] = rx_buffer[9];
	lds R2,_rx_buffer+9
	sts _mix_gainB+6,R2
	.dbline 1945
; 				mix_gainB[7] = rx_buffer[10];
	lds R2,_rx_buffer+10
	sts _mix_gainB+7,R2
	.dbline 1946
; 				}
	xjmp L606
L605:
	.dbline 1947
; 			 else if (rx_buffer[1] == PRESETC){
	lds R24,_rx_buffer+1
	cpi R24,2
	brne L628
	.dbline 1947
	.dbline 1948
; 			 	preset_index = rx_buffer[1];
	mov R2,R24
	sts _preset_index,R2
	.dbline 1949
; 				if (preset_index != current_preset)
	lds R2,_current_preset
	cp R24,R2
	breq L632
	.dbline 1950
; 				   save_data = YES;
	ldi R24,1
	sts _save_data,R24
L632:
	.dbline 1953
; 				//else
; 				//   save_data = NO;
; 				save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1954
; 				current_preset = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _current_preset,R2
	.dbline 1955
; 				mix_channelsC_Ldata = rx_buffer[2];
	lds R2,_rx_buffer+2
	sts _mix_channelsC_Ldata,R2
	.dbline 1956
; 				mix_gainC[0] = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _mix_gainC,R2
	.dbline 1957
; 				mix_gainC[1] = rx_buffer[4];
	lds R2,_rx_buffer+4
	sts _mix_gainC+1,R2
	.dbline 1958
; 				mix_gainC[2] = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _mix_gainC+2,R2
	.dbline 1959
; 				mix_gainC[3] = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _mix_gainC+3,R2
	.dbline 1960
; 				mix_gainC[4] = rx_buffer[7];
	lds R2,_rx_buffer+7
	sts _mix_gainC+4,R2
	.dbline 1961
; 				mix_gainC[5] = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _mix_gainC+5,R2
	.dbline 1962
; 				mix_gainC[6] = rx_buffer[9];
	lds R2,_rx_buffer+9
	sts _mix_gainC+6,R2
	.dbline 1963
; 				mix_gainC[7] = rx_buffer[10];
	lds R2,_rx_buffer+10
	sts _mix_gainC+7,R2
	.dbline 1964
; 				}
	xjmp L629
L628:
	.dbline 1965
; 			 else if (rx_buffer[1] == PRESETD){
	lds R24,_rx_buffer+1
	cpi R24,3
	brne L651
	.dbline 1965
	.dbline 1966
; 			 	preset_index = rx_buffer[1];
	mov R2,R24
	sts _preset_index,R2
	.dbline 1967
; 				if (preset_index != current_preset)
	lds R2,_current_preset
	cp R24,R2
	breq L655
	.dbline 1968
; 				   save_data = YES;
	ldi R24,1
	sts _save_data,R24
L655:
	.dbline 1971
; 				//else
; 				//   save_data = NO;
; 				save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1972
; 				current_preset = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _current_preset,R2
	.dbline 1973
; 				mix_channelsD_Ldata = rx_buffer[2];
	lds R2,_rx_buffer+2
	sts _mix_channelsD_Ldata,R2
	.dbline 1974
; 				mix_gainD[0] = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _mix_gainD,R2
	.dbline 1975
; 				mix_gainD[1] = rx_buffer[4];
	lds R2,_rx_buffer+4
	sts _mix_gainD+1,R2
	.dbline 1976
; 				mix_gainD[2] = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _mix_gainD+2,R2
	.dbline 1977
; 				mix_gainD[3] = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _mix_gainD+3,R2
	.dbline 1978
; 				mix_gainD[4] = rx_buffer[7];
	lds R2,_rx_buffer+7
	sts _mix_gainD+4,R2
	.dbline 1979
; 				mix_gainD[5] = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _mix_gainD+5,R2
	.dbline 1980
; 				mix_gainD[6] = rx_buffer[9];
	lds R2,_rx_buffer+9
	sts _mix_gainD+6,R2
	.dbline 1981
; 				mix_gainD[7] = rx_buffer[10];
	lds R2,_rx_buffer+10
	sts _mix_gainD+7,R2
	.dbline 1982
; 				}
L651:
L629:
L606:
L583:
	.dbline 1984
; 			 
; 			 SPI_disable();	   // if volume change disable metadata reads
	xcall _SPI_disable
	.dbline 1986
; 			 
; 			 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 1987
; 			 index2 = 0;
	clr R22
	xjmp L675
L674:
	.dbline 1988
	.dbline 1989
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1990
	inc R20
	.dbline 1991
L675:
	.dbline 1988
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L674
	.dbline 1992
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 }
L580:
	.dbline 1996
; 		
; 	/**********************************************************/
; 	    // check for L M O S command reception
;         if ((rx_buffer[0] == chL) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,76
	brne L677
	tst R22
	brne L677
	.dbline 1996
	.dbline 1997
; 		  	 index2++;
	inc R22
	.dbline 1998
; 			 setup_mode = YES;
	ldi R24,1
	sts _setup_mode,R24
	.dbline 1999
; 			 }
L677:
	.dbline 2000
;         if ((rx_buffer[0] == chL) && (index2 == 1)){
	lds R24,_rx_buffer
	cpi R24,76
	brne L679
	cpi R22,1
	brne L679
	.dbline 2000
	.dbline 2001
; 			 index2 = 4;
	ldi R22,4
	.dbline 2002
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
	.dbline 2003
; 			 }	
L679:
	.dbline 2004
; 		if ((rx_buffer[4] == chM) && (index2 == 4)){
	lds R24,_rx_buffer+4
	cpi R24,77
	brne L684
	cpi R22,4
	brne L684
	.dbline 2004
	.dbline 2005
; 		  	 index2++;
	inc R22
	.dbline 2006
; 			 }
L684:
	.dbline 2007
;         if ((rx_buffer[4] == chM) && (index2 == 5)){
	lds R24,_rx_buffer+4
	cpi R24,77
	brne L687
	cpi R22,5
	brne L687
	.dbline 2007
	.dbline 2008
; 			 index2++;
	inc R22
	.dbline 2009
; 			 setup_temp_mode = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _setup_temp_mode,R2
	.dbline 2013
; 			 //if (setup_temp_mode == MODE4)
; 			 //	mode = setup_temp_mode;	  //make an immediate transition
; 				
; 			 }	
L687:
	.dbline 2014
;         if ((rx_buffer[6] == chO) && (index2 == 6)){
	lds R24,_rx_buffer+6
	cpi R24,79
	brne L691
	cpi R22,6
	brne L691
	.dbline 2014
	.dbline 2015
; 		  	 index2++;
	inc R22
	.dbline 2016
; 			 }
L691:
	.dbline 2017
;         if ((rx_buffer[6] == chO) && (index2 == 7)){
	lds R24,_rx_buffer+6
	cpi R24,79
	brne L694
	cpi R22,7
	brne L694
	.dbline 2017
	.dbline 2018
; 			 index2++;
	inc R22
	.dbline 2019
; 			 output = rx_buffer[7];
	lds R2,_rx_buffer+7
	sts _output,R2
	.dbline 2020
; 			 }	
L694:
	.dbline 2021
;         if ((rx_buffer[8] == chI) && (index2 == 8)){
	lds R24,_rx_buffer+8
	cpi R24,73
	brne L698
	cpi R22,8
	brne L698
	.dbline 2021
	.dbline 2022
; 		  	 index2++;
	inc R22
	.dbline 2023
; 			 }
L698:
	.dbline 2024
;         if ((rx_buffer[8] == chI) && (index2 == 9)){
	lds R24,_rx_buffer+8
	cpi R24,73
	brne L701
	cpi R22,9
	brne L701
	.dbline 2024
	.dbline 2025
; 			 index2++;
	inc R22
	.dbline 2026
; 			 reference = rx_buffer[9] - 0x30;
	lds R24,_rx_buffer+9
	subi R24,48
	sts _reference,R24
	.dbline 2027
; 			 }	
L701:
	.dbline 2028
; 		if ((rx_buffer[10] == chS) && (index2 == 10)){
	lds R24,_rx_buffer+10
	cpi R24,83
	brne L705
	cpi R22,10
	brne L705
	.dbline 2028
	.dbline 2029
; 		  	 index2++;
	inc R22
	.dbline 2030
; 			 }
L705:
	.dbline 2031
;         if ((rx_buffer[10] == chS) && (index2 == 11)){
	lds R24,_rx_buffer+10
	cpi R24,83
	brne L708
	cpi R22,11
	brne L708
	.dbline 2031
	.dbline 2032
; 			 index2++;
	inc R22
	.dbline 2034
; 			 //speaker = rx_buffer[11];
; 			 speaker_enabled = rx_buffer[11];
	lds R2,_rx_buffer+11
	sts _speaker_enabled,R2
	.dbline 2035
; 			 }	
L708:
	.dbline 2036
;         if ((rx_buffer[12] == chN) && (index2 == 12)){
	lds R24,_rx_buffer+12
	cpi R24,78
	brne L712
	cpi R22,12
	brne L712
	.dbline 2036
	.dbline 2037
; 		  	 index2++;
	inc R22
	.dbline 2038
; 			 }
L712:
	.dbline 2039
;         if ((rx_buffer[12] == chN) && (index2 == 13)){
	lds R24,_rx_buffer+12
	cpi R24,78
	brne L715
	cpi R22,13
	brne L715
	.dbline 2039
	.dbline 2040
; 			 index2++;
	inc R22
	.dbline 2041
; 			 monitor_output = rx_buffer[13];
	lds R2,_rx_buffer+13
	sts _monitor_output,R2
	.dbline 2042
; 			 }
L715:
	.dbline 2043
; 		if ((rx_buffer[14] == chY) && (index2 == 14)){
	lds R24,_rx_buffer+14
	cpi R24,89
	brne L719
	cpi R22,14
	brne L719
	.dbline 2043
	.dbline 2044
; 		   	 index2++;
	inc R22
	.dbline 2045
; 			 }
L719:
	.dbline 2046
; 		if ((rx_buffer[14] == chY) && (index2 == 15)){
	lds R24,_rx_buffer+14
	cpi R24,89
	brne L722
	cpi R22,15
	brne L722
	.dbline 2046
	.dbline 2047
; 		   	 index2 = 17;
	ldi R22,17
	.dbline 2048
; 			 if ((rx_buffer[15] < 10) && (rx_buffer[16] < 10))
	lds R24,_rx_buffer+15
	cpi R24,10
	brsh L725
	lds R24,_rx_buffer+16
	cpi R24,10
	brsh L725
	.dbline 2049
; 			 	calibration = (rx_buffer[15]*10) + rx_buffer[16];
	lds R2,_rx_buffer+15
	ldi R24,10
	mul R24,R2
	lds R2,_rx_buffer+16
	mov R3,R0
	add R3,R2
	sts _calibration,R3
L725:
	.dbline 2050
; 			 }
L722:
	.dbline 2052
; 		
; 		if ((rx_buffer[17] == chQ) && (index2 == 17)){
	lds R24,_rx_buffer+17
	cpi R24,81
	brne L731
	cpi R22,17
	brne L731
	.dbline 2052
	.dbline 2053
; 		     index2++;
	inc R22
	.dbline 2054
; 			 }
L731:
	.dbline 2055
; 		if ((rx_buffer[17] == chQ) && (index2 == 18)){
	lds R24,_rx_buffer+17
	cpi R24,81
	brne L734
	cpi R22,18
	brne L734
	.dbline 2055
	.dbline 2056
; 		   	 index2++;
	inc R22
	.dbline 2057
; 			 if (rx_buffer[18] != dialnorm_enabled)
	lds R2,_dialnorm_enabled
	lds R3,_rx_buffer+18
	cp R3,R2
	breq L737
	.dbline 2058
; 			 	dolby_reset = YES;
	ldi R24,1
	sts _dolby_reset,R24
L737:
	.dbline 2059
; 			 dialnorm_enabled = rx_buffer[18];
	lds R2,_rx_buffer+18
	sts _dialnorm_enabled,R2
	.dbline 2060
; 			 }
L734:
	.dbline 2062
; 			 
; 		if ((rx_buffer[14] == chY) && (index2 == 17)){
	lds R24,_rx_buffer+14
	cpi R24,89
	brne L741
	cpi R22,17
	brne L741
	.dbline 2062
	.dbline 2063
; 		  	 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 2064
; 			 index2 = 0;
	clr R22
	xjmp L745
L744:
	.dbline 2065
	.dbline 2066
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2067
	inc R20
	.dbline 2068
L745:
	.dbline 2065
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L744
	.dbline 2069
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 }
L741:
	.dbline 2071
; 			 	   
; 		if ((rx_buffer[0] == chM) && (index2 == 19)){
	lds R24,_rx_buffer
	cpi R24,77
	brne L747
	cpi R22,19
	brne L747
	.dbline 2071
	.dbline 2072
; 		  	 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 2073
; 			 index2 = 0;
	clr R22
	xjmp L750
L749:
	.dbline 2074
	.dbline 2075
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2076
	inc R20
	.dbline 2077
L750:
	.dbline 2074
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L749
	.dbline 2078
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 }
L747:
	.dbline 2082
; 	
; 	/**********************************************************/
; 	    // check for I command reception
;         if ((rx_buffer[0] == chI) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,73
	brne L752
	tst R22
	brne L752
	.dbline 2082
	.dbline 2083
; 		  	 index2++;
	inc R22
	.dbline 2084
; 			 }
L752:
	.dbline 2085
;         if ((rx_buffer[0] == chI) && (index2 == 1)){
	lds R24,_rx_buffer
	cpi R24,73
	brne L754
	cpi R22,1
	brne L754
	.dbline 2085
	.dbline 2086
; 			 index2++;
	inc R22
	.dbline 2087
; 			 reference = rx_buffer[1] - 0x30;
	lds R24,_rx_buffer+1
	subi R24,48
	sts _reference,R24
	.dbline 2088
; 			 }	
L754:
	.dbline 2089
;         if ((rx_buffer[0] == chI) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,73
	brne L757
	tst R22
	brne L757
	.dbline 2089
	.dbline 2090
; 		  	 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 2091
; 			 index2 = 0;
	clr R22
	xjmp L760
L759:
	.dbline 2092
	.dbline 2093
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2094
	inc R20
	.dbline 2095
L760:
	.dbline 2092
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L759
	.dbline 2096
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 }
	xjmp L189
L757:
	.dbline 2097
; 	    else{
	.dbline 2098
; 		 uart_received_POUND0 = NO;
	clr R2
	sts _uart_received_POUND0,R2
	.dbline 2099
; 		 uart_received_DOLLAR0 = NO;
	sts _uart_received_DOLLAR0,R2
	.dbline 2100
; 		 uart_sort_data0 = NO;
	sts _uart_sort_data0,R2
	.dbline 2101
; 		 }
	.dbline 2102
; 	   }
	xjmp L189
L188:
	.dbline 2103
; 	 else if (uart_received_POUND0 != YES){
	lds R24,_uart_received_POUND0
	cpi R24,1
	breq L762
	.dbline 2103
	.dbline 2104
; 	   uart_received_POUND0 = NO;
	clr R2
	sts _uart_received_POUND0,R2
	.dbline 2105
; 	   uart_received_DOLLAR0 = NO;
	sts _uart_received_DOLLAR0,R2
	.dbline 2106
; 	   uart_sort_data0 = NO;
	sts _uart_sort_data0,R2
	.dbline 2107
; 	   }
L762:
L189:
	.dbline 2108
L173:
	.dbline -2
L171:
	xcall pop_gset3
	.dbline 0 ; func end
	ret
	.dbsym l data_temp 1 c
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
	.dbline 2112
;   }
; }
; /*****************************************************************/
; unsigned char DOLBY_error(unsigned char data)
; {
	.dbline 2115
;  unsigned char i;
;  
;  if ((data & 0x80) == 0)
	sbrc R16,7
	rjmp L765
	.dbline 2116
;  	i = 0; 	 	   // Module Error
	clr R20
	xjmp L766
L765:
	.dbline 2118
;  else
;  	i = 1;		   // Normal Operation
	ldi R20,1
L766:
	.dbline 2120
; 
;  return i;
	mov R16,R20
	.dbline -2
L764:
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
	.dbline 2124
	.dbline 2125
	lds R2,_dolby_reset
	tst R2
	breq L768
	.dbline 2125
	.dbline 2126
	clr R2
	sts _dolby_reset,R2
	.dbline 2127
	cbi 0x3,2
	.dbline 2128
	ldi R16,5
	ldi R17,0
	xcall _wait_us
	.dbline 2129
	sbi 0x3,2
	.dbline 2130
L768:
	.dbline -2
L767:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e init_SHARC _init_SHARC fV
	.even
_init_SHARC::
	.dbline -1
	.dbline 2134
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
	.dbline 2135
;  PORTE |= 0x40;		 // take the SHARC out of reset
	sbi 0x3,6
	.dbline -2
L770:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e RESET_SHARC _RESET_SHARC fV
	.even
_RESET_SHARC::
	.dbline -1
	.dbline 2140
; }
; 
; /*****************************************************************/
; void RESET_SHARC(void)
; {
	.dbline 2141
;  PORTE &= ~0x40;	  // reset the SHARC
	cbi 0x3,6
	.dbline 2142
;  wait_ms(10);
	ldi R16,10
	ldi R17,0
	xcall _wait_ms
	.dbline 2143
;  PORTE |= 0x40;		  // take the SHARC out of reset
	sbi 0x3,6
	.dbline -2
L771:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e init_CS8416 _init_CS8416 fV
	.even
_init_CS8416::
	.dbline -1
	.dbline 2148
; }
; /*****************************************************************/
; // call this routine to initialise the audio receiver
; void init_CS8416(void)
; {
	.dbline 2149
;  PORTG |= 0x04;		  // take CS8416 out of reset
	lds R24,101
	ori R24,4
	sts 101,R24
	.dbline 2151
;  
;  CS8416_write_ALL(0x00,0x00); // send to address 0
	clr R18
	clr R16
	xcall _CS8416_write_ALL
	.dbline 2152
;  CS8416_write_ALL(0x01,0x14); // send to address 1
	ldi R18,20
	ldi R16,1
	xcall _CS8416_write_ALL
	.dbline 2153
;  CS8416_write_ALL(0x04,0x80); // send to address 4
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write_ALL
	.dbline 2154
;  CS8416_write_ALL(0x05,0x85); // send to address 5
	ldi R18,133
	ldi R16,5
	xcall _CS8416_write_ALL
	.dbline 2155
;  CS8416_write_ALL(0x06,0x10); // send to address 6
	ldi R18,16
	ldi R16,6
	xcall _CS8416_write_ALL
	.dbline -2
L772:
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
	.dbline 2160
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write_ALL(unsigned char address, unsigned char data)
; {
	.dbline 2163
;  unsigned char header;
;  
;  PORTA &= ~0xF0;	 	  // CS low 
	in R24,0x1b
	andi R24,15
	out 0x1b,R24
	.dbline 2164
;  PORTD &= ~0x80;	 	  // CS low 
	cbi 0x12,7
	.dbline 2166
;  
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R24,32
	mov R10,R24
	.dbline 2167
;  CS8416_write_data(header);	
	mov R16,R24
	xcall _CS8416_write_data
	.dbline 2168
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 2169
;  CS8416_write_data(data);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2171
; 
;  PORTA |= 0xF0;		 	// CS high
	in R24,0x1b
	ori R24,240
	out 0x1b,R24
	.dbline 2172
;  PORTD |= 0x80;		 	// CS high
	sbi 0x12,7
	.dbline -2
L773:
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
	.dbline 2177
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write1(unsigned char address, unsigned char data)
; {
	.dbline 2180
;  unsigned char header;
;  
;  PORTA &= ~0x10;	 	  // CS low 
	cbi 0x1b,4
	.dbline 2181
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R24,32
	mov R10,R24
	.dbline 2182
;  CS8416_write_data(header);	
	mov R16,R24
	xcall _CS8416_write_data
	.dbline 2183
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 2184
;  CS8416_write_data(data);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2185
;  PORTA |= 0x10;		 	// CS high
	sbi 0x1b,4
	.dbline -2
L774:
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
	.dbline 2190
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write2(unsigned char address, unsigned char data)
; {
	.dbline 2193
;  unsigned char header;
;  
;  PORTA &= ~0x20;	 	  // CS low 
	cbi 0x1b,5
	.dbline 2194
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R24,32
	mov R10,R24
	.dbline 2195
;  CS8416_write_data(header);	
	mov R16,R24
	xcall _CS8416_write_data
	.dbline 2196
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 2197
;  CS8416_write_data(data);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2198
;  PORTA |= 0x20;		 	// CS high
	sbi 0x1b,5
	.dbline -2
L775:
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
	.dbline 2203
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write3(unsigned char address, unsigned char data)
; {
	.dbline 2206
;  unsigned char header;
;  
;  PORTA &= ~0x40;	 	  // CS low 
	cbi 0x1b,6
	.dbline 2207
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R24,32
	mov R10,R24
	.dbline 2208
;  CS8416_write_data(header);	
	mov R16,R24
	xcall _CS8416_write_data
	.dbline 2209
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 2210
;  CS8416_write_data(data);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2211
;  PORTA |= 0x40;		 	// CS high
	sbi 0x1b,6
	.dbline -2
L776:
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
	.dbline 2216
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write4(unsigned char address, unsigned char data)
; {
	.dbline 2219
;  unsigned char header;
;  
;  PORTA &= ~0x80;	 	  // CS low 
	cbi 0x1b,7
	.dbline 2220
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R24,32
	mov R10,R24
	.dbline 2221
;  CS8416_write_data(header);	
	mov R16,R24
	xcall _CS8416_write_data
	.dbline 2222
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 2223
;  CS8416_write_data(data);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2224
;  PORTA |= 0x80;		 	// CS high
	sbi 0x1b,7
	.dbline -2
L777:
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
	.dbline 2229
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write5(unsigned char address, unsigned char data)
; {
	.dbline 2232
;  unsigned char header;
;  
;  PORTD &= ~0x80;	 	  // CS low 
	cbi 0x12,7
	.dbline 2233
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R24,32
	mov R10,R24
	.dbline 2234
;  CS8416_write_data(header);	
	mov R16,R24
	xcall _CS8416_write_data
	.dbline 2235
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 2236
;  CS8416_write_data(data);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2237
;  PORTD |= 0x80;		 	// CS high
	sbi 0x12,7
	.dbline -2
L778:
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
	.dbline 2242
; }
; /*****************************************************************/
; // call this routine to write data  
; void CS8416_write_data(unsigned char data_out)
; {
	.dbline 2245
;  unsigned char i;
;  
;  PORTD &= ~0x02;		  // have clock low
	cbi 0x12,1
	.dbline 2246
;  for (i=0;i<BIT_COUNTER;i++)
	clr R20
	xjmp L783
L780:
	.dbline 2247
;  {
	.dbline 2248
;   if ((data_out & 0x80) == 0) 
	sbrc R16,7
	rjmp L784
	.dbline 2249
;   	 PORTD &= ~0x01;	  	   // send 0 for data
	cbi 0x12,0
	xjmp L785
L784:
	.dbline 2251
;   else
;   	 PORTD |= 0x01;	   		   // send 1 for data
	sbi 0x12,0
L785:
	.dbline 2253
	lsl R16
	.dbline 2255
	sbi 0x12,1
	.dbline 2256
	cbi 0x12,1
	.dbline 2257
L781:
	.dbline 2246
	inc R20
L783:
	.dbline 2246
	cpi R20,8
	brlo L780
	.dbline -2
L779:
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
	.dbline 2262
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
	.dbline 2266
;  unsigned char header;
;  unsigned char data;
;  
;  PORTA &= ~0x10;	 	  // CS low 
	cbi 0x1b,4
	.dbline 2267
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 2268
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2269
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 2270
;  PORTA |= 0x10;		 	// CS high
	sbi 0x1b,4
	.dbline 2272
;  
;  PORTA &= ~0x10;	 	  // CS low 
	cbi 0x1b,4
	.dbline 2273
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 2274
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2275
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R20,R16
	.dbline 2276
;  PORTA |= 0x10;		 	// CS high
	sbi 0x1b,4
	.dbline 2278
;  
;  return data;
	.dbline -2
L786:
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
	.dbline 2283
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read2(unsigned char address)
; {
	.dbline 2287
;  unsigned char header;
;  unsigned char data;
;  
;  PORTA &= ~0x20;	 	  // CS low 
	cbi 0x1b,5
	.dbline 2288
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 2289
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2290
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 2291
;  PORTA |= 0x20;		 	// CS high
	sbi 0x1b,5
	.dbline 2293
;  
;  PORTA &= ~0x20;	 	  // CS low 
	cbi 0x1b,5
	.dbline 2294
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 2295
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2296
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R20,R16
	.dbline 2297
;  PORTA |= 0x20;		 	// CS high
	sbi 0x1b,5
	.dbline 2299
;  
;  return data;
	.dbline -2
L787:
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
	.dbline 2304
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read3(unsigned char address)
; {
	.dbline 2308
;  unsigned char header;
;  unsigned char data;
;  
;  PORTA &= ~0x40;	 	  // CS low 
	cbi 0x1b,6
	.dbline 2309
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 2310
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2311
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 2312
;  PORTA |= 0x40;		 	// CS high
	sbi 0x1b,6
	.dbline 2314
;  
;  PORTA &= ~0x40;	 	  // CS low 
	cbi 0x1b,6
	.dbline 2315
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 2316
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2317
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R20,R16
	.dbline 2318
;  PORTA |= 0x40;		 	// CS high
	sbi 0x1b,6
	.dbline 2320
;  
;  return data;
	.dbline -2
L788:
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
	.dbline 2325
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read4(unsigned char address)
; {
	.dbline 2329
;  unsigned char header;
;  unsigned char data;
;  
;  PORTA &= ~0x80;	 	  // CS low 
	cbi 0x1b,7
	.dbline 2330
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 2331
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2332
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 2333
;  PORTA |= 0x80;		 	// CS high
	sbi 0x1b,7
	.dbline 2335
;  
;  PORTA &= ~0x80;	 	  // CS low 
	cbi 0x1b,7
	.dbline 2336
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 2337
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2338
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R20,R16
	.dbline 2339
;  PORTA |= 0x80;		 	// CS high
	sbi 0x1b,7
	.dbline 2341
;  
;  return data;
	.dbline -2
L789:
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
	.dbline 2346
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read5(unsigned char address)
; {
	.dbline 2350
;  unsigned char header;
;  unsigned char data;
;  
;  PORTD &= ~0x80;	 	  // CS low 
	cbi 0x12,7
	.dbline 2351
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 2352
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2353
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 2354
;  PORTD |= 0x80;		 	// CS high
	sbi 0x12,7
	.dbline 2356
;  
;  PORTD &= ~0x80;	 	  // CS low 
	cbi 0x12,7
	.dbline 2357
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 2358
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2359
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R20,R16
	.dbline 2360
;  PORTD |= 0x80;		 	// CS high
	sbi 0x12,7
	.dbline 2362
;  
;  return data;
	.dbline -2
L790:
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
	.dbline 2367
; }
; /*****************************************************************/
; // call this routine to write data  
; unsigned char CS8416_read_data(void)
; {
	.dbline 2370
;  unsigned char i,data_in;
; 
;  PORTD &= ~0x02;		  // have clock low
	cbi 0x12,1
	.dbline 2371
;  data_in = 0;			  // reset the data register
	clr R18
	.dbline 2373
;  
;  for (i=0;i<BIT_COUNTER;i++)
	clr R16
	xjmp L795
L792:
	.dbline 2374
;  {
	.dbline 2376
;  
;   data_in = data_in << 1;	 // left shift 1 place
	lsl R18
	.dbline 2378
; 
;   if ((PIND & 0x40) == 0) 
	sbic 0x10,6
	rjmp L796
	.dbline 2379
;   	 data_in &= ~0x01;	  // read 0 for data
	andi R18,254
	xjmp L797
L796:
	.dbline 2381
;   else
;   	 data_in |= 0x01;	  // read 1 for data
	ori R18,1
L797:
	.dbline 2383
	sbi 0x12,1
	.dbline 2384
	cbi 0x12,1
	.dbline 2385
L793:
	.dbline 2373
	inc R16
L795:
	.dbline 2373
	cpi R16,8
	brlo L792
	.dbline 2386
;   
;   PORTD |= 0x02;  // clock high
;   PORTD &= ~0x02; // clock low
;  }
;  return data_in;
	mov R16,R18
	.dbline -2
L791:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbsym r data_in 18 c
	.dbend
	.dbfunc e RESET_CS8416 _RESET_CS8416 fV
	.even
_RESET_CS8416::
	.dbline -1
	.dbline 2390
; }
; /*****************************************************************/
; void RESET_CS8416(void)
; {
	.dbline 2391
;  if ((Astatus == 0) && lock_status != LOCKED){ 
	lds R2,_Astatus
	tst R2
	brne L799
	lds R24,_lock_status
	cpi R24,1
	breq L799
	.dbline 2391
	.dbline 2393
;     //system is not locked and was previously not locked
;     lock_status = NO_LOCK;	  	  // system is not locked
	clr R2
	sts _lock_status,R2
	.dbline 2395
; 	
; 	PLEenable = YES;
	ldi R24,1
	sts _PLEenable,R24
	.dbline 2397
; 	
; 	if (lock_counter <= (3*LOCK_COUNTER))  //increment counter, the value that is important is that it is greater than LOCK_COUNTER
	ldi R24,75
	ldi R25,0
	lds R2,_lock_counter
	lds R3,_lock_counter+1
	cp R24,R2
	cpc R25,R3
	brsh X20
	xjmp L800
X20:
	.dbline 2398
; 	   lock_counter++;			  // increment counter
	movw R24,R2
	adiw R24,1
	sts _lock_counter+1,R25
	sts _lock_counter,R24
	.dbline 2399
; 	}
	xjmp L800
L799:
	.dbline 2401
;  
;  else if ((Astatus == 0) && lock_status == LOCKED){ 
	lds R2,_Astatus
	tst R2
	brne L803
	lds R24,_lock_status
	cpi R24,1
	brne L803
	.dbline 2401
	.dbline 2403
;     //system is not locked and was previously locked
;     lock_status = NO_LOCK;	  	  // system is not locked
	clr R2
	sts _lock_status,R2
	.dbline 2404
; 	}
	xjmp L804
L803:
	.dbline 2406
;  
;  else if ((Astatus != 0) && lock_status != LOCKED && lock_counter >= LOCK_COUNTER){ 
	lds R2,_Astatus
	tst R2
	brne X21
	xjmp L805
X21:
	lds R24,_lock_status
	cpi R24,1
	brne X22
	xjmp L805
X22:
	lds R24,_lock_counter
	lds R25,_lock_counter+1
	cpi R24,25
	ldi R30,0
	cpc R25,R30
	brlo L805
	.dbline 2406
	.dbline 2408
;  	//system is locked and was previously not locked
;     CS8416_write1(0x04,0x00); // stop operation of CS8416 RUN=0 
	clr R18
	ldi R16,4
	xcall _CS8416_write1
	.dbline 2409
;  	CS8416_write2(0x04,0x00); // stop operation of CS8416 RUN=0 
	clr R18
	ldi R16,4
	xcall _CS8416_write2
	.dbline 2410
;  	CS8416_write3(0x04,0x00); // stop operation of CS8416 RUN=0 
	clr R18
	ldi R16,4
	xcall _CS8416_write3
	.dbline 2411
;  	CS8416_write4(0x04,0x00); // stop operation of CS8416 RUN=0 
	clr R18
	ldi R16,4
	xcall _CS8416_write4
	.dbline 2413
;  	
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 2415
; 	
; 	CS8416_write1(0x04,0x80); // normal operation of CS8416 RUN=1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write1
	.dbline 2416
;  	CS8416_write2(0x04,0x80); // normal operation of CS8416 RUN=1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write2
	.dbline 2417
;  	CS8416_write3(0x04,0x80); // normal operation of CS8416 RUN=1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write3
	.dbline 2418
;  	CS8416_write4(0x04,0x80); // normal operation of CS8416 RUN=1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write4
	.dbline 2420
;  	
; 	PORTE &= ~0x04;		 		 // reset the DOLBY card (RST)
	cbi 0x3,2
	.dbline 2421
;  	wait_us(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_us
	.dbline 2422
; 	lock_status = LOCKED;	  	 //system is locked
	ldi R24,1
	sts _lock_status,R24
	.dbline 2423
; 	lock_counter = 0;	  		 //restart counter
	clr R2
	clr R3
	sts _lock_counter+1,R3
	sts _lock_counter,R2
	.dbline 2424
; 	PORTE |= 0x04;		 		 // take the DOLBY card out of reset (RST)
	sbi 0x3,2
	.dbline 2427
; 
; 	//reset METADATA buffer
; 	frame_sync = NO;	 
	sts _frame_sync,R2
	.dbline 2428
; 	buffer_full = NO;	 
	sts _buffer_full,R2
	.dbline 2429
;  	}
	xjmp L806
L805:
	.dbline 2431
; 
;   else { 
	.dbline 2433
;   	//system is locked and was already locked
;   	PORTE |= 0x10;		  		// take CS8416 out of reset
	sbi 0x3,4
	.dbline 2434
; 	lock_status = LOCKED;	  	// system is locked
	ldi R24,1
	sts _lock_status,R24
	.dbline 2435
; 	lock_counter = 0;	  		//restart counter
	clr R2
	clr R3
	sts _lock_counter+1,R3
	sts _lock_counter,R2
	.dbline 2436
; 	}	
L806:
L804:
L800:
	.dbline -2
L798:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e RESET_CS8416_REF _RESET_CS8416_REF fV
	.even
_RESET_CS8416_REF::
	.dbline -1
	.dbline 2440
; }
; /*****************************************************************/
; void RESET_CS8416_REF(void)
; {
	.dbline 2441
;  if (((Astatus & 0x10) != 0) && (ref_lock_status != LOCKED)){ 
	lds R2,_Astatus
	sbrs R2,4
	rjmp L808
	lds R24,_ref_lock_status
	cpi R24,1
	breq L808
	.dbline 2441
	.dbline 2443
;     //system is not locked and was previously not locked
;     ref_lock_status = NO_LOCK;	  	  // system is not locked
	clr R2
	sts _ref_lock_status,R2
	.dbline 2444
; 	if (ref_lock_counter <= (3*LOCK_COUNTER))  //increment counter, the value that is important is that it is greater than LOCK_COUNTER
	ldi R24,75
	ldi R25,0
	lds R2,_ref_lock_counter
	lds R3,_ref_lock_counter+1
	cp R24,R2
	cpc R25,R3
	brsh X23
	xjmp L809
X23:
	.dbline 2445
; 	   ref_lock_counter++;			  // increment counter
	movw R24,R2
	adiw R24,1
	sts _ref_lock_counter+1,R25
	sts _ref_lock_counter,R24
	.dbline 2446
; 	}
	xjmp L809
L808:
	.dbline 2448
;  
;  else if (((Astatus & 0x10) != 0) && (ref_lock_status == LOCKED)){ 
	lds R2,_Astatus
	sbrs R2,4
	rjmp L812
	lds R24,_ref_lock_status
	cpi R24,1
	brne L812
	.dbline 2448
	.dbline 2450
;     //system is not locked and was previously locked
;     ref_lock_status = NO_LOCK;	  	  // system is not locked
	clr R2
	sts _ref_lock_status,R2
	.dbline 2451
;  	}
	xjmp L813
L812:
	.dbline 2453
;  
;  else if (((Astatus & 0x10) == 0) && (ref_lock_status != LOCKED) && (ref_lock_counter >= LOCK_COUNTER)){ 
	lds R2,_Astatus
	sbrc R2,4
	rjmp L814
	lds R24,_ref_lock_status
	cpi R24,1
	breq L814
	lds R24,_ref_lock_counter
	lds R25,_ref_lock_counter+1
	cpi R24,25
	ldi R30,0
	cpc R25,R30
	brlo L814
	.dbline 2453
	.dbline 2459
;  	//system is locked and was previously not locked
;     //CS8416_write_ALL(0x04,0x00); // stop operation of CS8416 RUN=0 
;  	//wait_ms(500);
; 	//CS8416_write_ALL(0x04,0x80); // normal operation of CS8416 RUN=1
;  	
; 	PORTE &= ~0x04;		 		 // reset the DOLBY card (RST)
	cbi 0x3,2
	.dbline 2460
;  	wait_us(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_us
	.dbline 2461
; 	ref_lock_status = LOCKED;	 // system is locked
	ldi R24,1
	sts _ref_lock_status,R24
	.dbline 2462
; 	ref_lock_counter = 0;	  	 // restart counter
	clr R2
	clr R3
	sts _ref_lock_counter+1,R3
	sts _ref_lock_counter,R2
	.dbline 2463
; 	PORTE |= 0x04;		 		 // take the DOLBY card out of reset (RST)
	sbi 0x3,2
	.dbline 2466
; 
; 	//reset METADATA buffer
; 	frame_sync = NO;	 
	sts _frame_sync,R2
	.dbline 2467
; 	buffer_full = NO;	 
	sts _buffer_full,R2
	.dbline 2468
;  	}
	xjmp L815
L814:
	.dbline 2470
; 
;   else { 
	.dbline 2472
;   	//system is locked and was already locked
;   	PORTE |= 0x10;		  		// take CS8416 out of reset
	sbi 0x3,4
	.dbline 2473
; 	ref_lock_status = LOCKED;	  	// system is locked
	ldi R24,1
	sts _ref_lock_status,R24
	.dbline 2474
; 	ref_lock_counter = 0;	  		//restart counter
	clr R2
	clr R3
	sts _ref_lock_counter+1,R3
	sts _ref_lock_counter,R2
	.dbline 2475
; 	}	
L815:
L813:
L809:
	.dbline -2
L807:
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
	.dbline 2479
; }
; /*****************************************************************/
; unsigned char CS8416_READ_LOCK_ALL(void)
; {
	.dbline 2480
;  unsigned char status=0;
	clr R20
	.dbline 2481
;  unsigned char i=0;
	clr R22
	.dbline 2483
;  
;  i = CS8416_read1(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read1
	mov R22,R16
	.dbline 2484
;  if (i == 0)
	tst R16
	brne L817
	.dbline 2485
;  	status &= ~0x01;				// signal is locked
	andi R20,254
	xjmp L818
L817:
	.dbline 2487
;  else
;  	status |= 0x01;					// signal is not locked
	ori R20,1
L818:
	.dbline 2489
; 
;  i = CS8416_read2(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read2
	mov R22,R16
	.dbline 2490
;  if (i == 0)
	tst R16
	brne L819
	.dbline 2491
;  	status &= ~0x02;				// signal is locked
	andi R20,253
	xjmp L820
L819:
	.dbline 2493
;  else
;  	status |= 0x02;					// signal is not locked
	ori R20,2
L820:
	.dbline 2495
; 	
;  i = CS8416_read3(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read3
	mov R22,R16
	.dbline 2496
;  if (i == 0)
	tst R16
	brne L821
	.dbline 2497
;  	status &= ~0x04;				// signal is locked
	andi R20,251
	xjmp L822
L821:
	.dbline 2499
;  else
;  	status |= 0x04;					// signal is not locked
	ori R20,4
L822:
	.dbline 2501
; 	
;  i = CS8416_read4(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read4
	mov R22,R16
	.dbline 2502
;  if (i == 0)
	tst R16
	brne L823
	.dbline 2503
;  	status &= ~0x08;				// signal is locked
	andi R20,247
	xjmp L824
L823:
	.dbline 2505
;  else
;  	status |= 0x08;					// signal is not locked
	ori R20,8
L824:
	.dbline 2507
; 	
;  i = CS8416_read5(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read5
	mov R22,R16
	.dbline 2508
;  if (i == 0)
	tst R16
	brne L825
	.dbline 2509
;  	status &= ~0x10;				// signal is locked
	andi R20,239
	xjmp L826
L825:
	.dbline 2511
;  else
;  	status |= 0x10;					// signal is not locked
	ori R20,16
L826:
	.dbline 2513
;  
;  return status;
	mov R16,R20
	.dbline -2
L816:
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
	.dbline 2517
; }
; /*****************************************************************/
; unsigned char CS8416_READ_AUDIO_ALL(void)
; {
	.dbline 2518
;  unsigned char status=0;
	clr R20
	.dbline 2519
;  unsigned char i=0;
	clr R22
	.dbline 2521
;  
;  i = CS8416_read1(0x0B);	   		// read the pcm bit
	ldi R16,11
	xcall _CS8416_read1
	mov R22,R16
	.dbline 2522
;  if ((i & PCM_MASK) == 0)
	sbrc R16,6
	rjmp L828
	.dbline 2523
;  	status |= 0x01;					// signal is not PCM audio
	ori R20,1
	xjmp L829
L828:
	.dbline 2525
;  else
;  	status &= ~0x01;				// signal is PCM audio
	andi R20,254
L829:
	.dbline 2527
; 
;  i = CS8416_read2(0x0B);	   		// read the pcm bit
	ldi R16,11
	xcall _CS8416_read2
	mov R22,R16
	.dbline 2528
;  if ((i & PCM_MASK) == 0)
	sbrc R16,6
	rjmp L830
	.dbline 2529
;  	status |= 0x02;					// signal is not PCM audio
	ori R20,2
	xjmp L831
L830:
	.dbline 2531
;  else
;  	status &= ~0x02;				// signal is PCM audio
	andi R20,253
L831:
	.dbline 2533
; 	
;  i = CS8416_read3(0x0B);	   		// read the pcm bit
	ldi R16,11
	xcall _CS8416_read3
	mov R22,R16
	.dbline 2534
;  if ((i & PCM_MASK) == 0)
	sbrc R16,6
	rjmp L832
	.dbline 2535
;  	status |= 0x04;					// signal is not PCM audio
	ori R20,4
	xjmp L833
L832:
	.dbline 2537
;  else
;  	status &= ~0x04;				// signal is PCM audio
	andi R20,251
L833:
	.dbline 2539
; 	
;  i = CS8416_read4(0x0B);	   		// read the pcm bit
	ldi R16,11
	xcall _CS8416_read4
	mov R22,R16
	.dbline 2540
;  if ((i & PCM_MASK) == 0)
	sbrc R16,6
	rjmp L834
	.dbline 2541
;   	status |= 0x08;					// signal is not PCM audio
	ori R20,8
	xjmp L835
L834:
	.dbline 2543
;  else
;  	status &= ~0x08;				// signal is PCM audio
	andi R20,247
L835:
	.dbline 2551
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
L827:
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
	.dbline 2556
; }
; 
; /*****************************************************************/
; void init_DOLBY_CAT552(void)
; {
	.dbline -2
L836:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e altera_init _altera_init fV
	.even
_altera_init::
	.dbline -1
	.dbline 2582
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
	.dbline 2583
;  PORTB |= 0x80;		  //ALTERA RESET
	sbi 0x18,7
	.dbline -2
L837:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e ALTERA_IN_NORMAL_OPERATION _ALTERA_IN_NORMAL_OPERATION fV
	.even
_ALTERA_IN_NORMAL_OPERATION::
	.dbline -1
	.dbline 2587
; }
; /*********************************************************************/
; void ALTERA_IN_NORMAL_OPERATION(void)
; {
	.dbline 2588
;  PORTB &= ~0x80;		  //ALTERA NOT IN CONFIG MODE (ALTERA_RESET = 0)
	cbi 0x18,7
	.dbline -2
L838:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e ALTERA_IN_RESET _ALTERA_IN_RESET fV
	.even
_ALTERA_IN_RESET::
	.dbline -1
	.dbline 2591
;  }
; void ALTERA_IN_RESET(void)
; {
	.dbline 2592
;  PORTB |= 0x80;		  	  //ALTERA IN CONFIG MODE (ALTERA_RESET = 1)
	sbi 0x18,7
	.dbline -2
L839:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e CD_DETECTED_ALTERA_IN_NORMAL_OPERATION _CD_DETECTED_ALTERA_IN_NORMAL_OPERATION fV
	.even
_CD_DETECTED_ALTERA_IN_NORMAL_OPERATION::
	.dbline -1
	.dbline 2595
; }
; void CD_DETECTED_ALTERA_IN_NORMAL_OPERATION(void)
; {
	.dbline 2596
;  PORTB |= 0x20;			  //ALTERA10 SWITCH CONTROLLED (ALTERA10 = 1)
	sbi 0x18,5
	.dbline -2
L840:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e CD_NOT_DETECTED_ALTERA_IN_RESET _CD_NOT_DETECTED_ALTERA_IN_RESET fV
	.even
_CD_NOT_DETECTED_ALTERA_IN_RESET::
	.dbline -1
	.dbline 2599
; }
; void CD_NOT_DETECTED_ALTERA_IN_RESET(void)
; {
	.dbline 2600
;  PORTB &= ~0x20;		  //ALTERA10 SWITCH CONTROLLED (ALTERA10 = 0)
	cbi 0x18,5
	.dbline -2
L841:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e RESET_VECTOR_init _RESET_VECTOR_init fV
	.even
_RESET_VECTOR_init::
	.dbline -1
	.dbline 2603
; }
; void RESET_VECTOR_init(void)
; {
	.dbline 2604
;  PORTC = PORTC & RESET_MASK;		// SET RESET VECTORS TO 0
	in R24,0x15
	andi R24,240
	out 0x15,R24
	.dbline -2
L842:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e CONFIGURE_ALTERA _CONFIGURE_ALTERA fV
	.even
_CONFIGURE_ALTERA::
	.dbline -1
	.dbline 2634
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
	.dbline 2635
;  ALTERA_IN_RESET();
	xcall _ALTERA_IN_RESET
	.dbline 2636
;  CD_NOT_DETECTED_ALTERA_IN_RESET();
	xcall _CD_NOT_DETECTED_ALTERA_IN_RESET
	.dbline 2638
;  //RESET_VECTOR_init();
;  wait_ms(100);
	ldi R16,100
	ldi R17,0
	xcall _wait_ms
	.dbline 2639
;  wait_ms(100);
	ldi R16,100
	ldi R17,0
	xcall _wait_ms
	.dbline 2640
;  ALTERA_IN_NORMAL_OPERATION();
	xcall _ALTERA_IN_NORMAL_OPERATION
	.dbline -2
L843:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e ALIGNMENT_CHECK _ALIGNMENT_CHECK fc
;              i -> R16
	.even
_ALIGNMENT_CHECK::
	.dbline -1
	.dbline 2648
; }
; /*********************************************************************/
; // data = the current status of the REGISTER that contains the ALIGNMENT DATA
; // returns the 1 if data is correct, 0 if incorrect
; // e.g. ERROR=ALIGNMENT_CHECK();
; 
; unsigned char ALIGNMENT_CHECK(void)
; {
	.dbline 2649
;  unsigned char i = 1;
	ldi R16,1
	.dbline 2651
;  
;  if ((ALTERA_BUFFER_in[0] == ALIGNED_DATA0) && (ALTERA_BUFFER_in[1] == ALIGNED_DATA1) && (ALTERA_BUFFER_in[2] == ALIGNED_DATA2) && (ALTERA_BUFFER_in[3] == ALIGNED_DATA3)){
	lds R24,_ALTERA_BUFFER_in
	cpi R24,86
	brne L845
	lds R24,_ALTERA_BUFFER_in+1
	cpi R24,50
	brne L845
	lds R24,_ALTERA_BUFFER_in+2
	cpi R24,48
	brne L845
	lds R24,_ALTERA_BUFFER_in+3
	cpi R24,49
	brne L845
	.dbline 2651
	.dbline 2652
;  	i = 1;
	.dbline 2653
; 	error_checker = 0;
	clr R2
	sts _error_checker,R2
	.dbline 2654
; 	} 	 				 
	xjmp L846
L845:
	.dbline 2655
;  else if (error_checker != ERROR_COUNTER)
	lds R24,_error_checker
	cpi R24,200
	breq L850
	.dbline 2656
;  	error_checker++;
	subi R24,255    ; addi 1
	sts _error_checker,R24
	xjmp L851
L850:
	.dbline 2658
;  else
;  	i = 0;					 // an error has occurred
	clr R16
L851:
L846:
	.dbline 2660
; 	
;  return i;
	.dbline -2
L844:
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
	.dbline 2664
; }
; /*****************************************************************/
; void LOAD_ALTERA(void)
; {
	.dbline 2665
;  unsigned char index=0;
	clr R18
	.dbline 2666
;  unsigned char even=YES;
	ldi R16,1
	xjmp L854
L853:
	.dbline 2668
;  
;  while (index < ALTERA_BUFFER){
	.dbline 2669
;  	if (even == YES){
	cpi R16,1
	brne L856
	.dbline 2669
	.dbline 2670
; 	   ALTERA_BUFFER_out[index] = 0x81;
	ldi R24,<_ALTERA_BUFFER_out
	ldi R25,>_ALTERA_BUFFER_out
	mov R30,R18
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,129
	std z+0,R24
	.dbline 2671
; 	   even = NO;
	clr R16
	.dbline 2672
; 	   index++;
	inc R18
	.dbline 2673
; 	   }
	xjmp L857
L856:
	.dbline 2674
; 	else{
	.dbline 2675
; 	   ALTERA_BUFFER_out[index] = 0x7E;
	ldi R24,<_ALTERA_BUFFER_out
	ldi R25,>_ALTERA_BUFFER_out
	mov R30,R18
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,126
	std z+0,R24
	.dbline 2676
; 	   even = YES;
	ldi R16,1
	.dbline 2677
; 	   index++;
	inc R18
	.dbline 2678
; 	   }
L857:
	.dbline 2679
L854:
	.dbline 2668
	cpi R18,80
	brlo L853
	.dbline -2
L852:
	.dbline 0 ; func end
	ret
	.dbsym r even 16 c
	.dbsym r index 18 c
	.dbend
	.dbfunc e ALTERA_SORT _ALTERA_SORT fV
	.even
_ALTERA_SORT::
	.dbline -1
	.dbline 2683
; 	 }
; }
; /*****************************************************************/
; void ALTERA_SORT(void)
; {
	.dbline 2685
;  // 32 BITS (REG 1)	  		RESERVED
;  ALTERA_BUFFER_out[0] = 0;
	clr R2
	sts _ALTERA_BUFFER_out,R2
	.dbline 2686
;  ALTERA_BUFFER_out[1] = 0;
	sts _ALTERA_BUFFER_out+1,R2
	.dbline 2687
;  ALTERA_BUFFER_out[2] = 0;
	sts _ALTERA_BUFFER_out+2,R2
	.dbline 2688
;  ALTERA_BUFFER_out[3] = mode_select;
	lds R2,_mode_select
	sts _ALTERA_BUFFER_out+3,R2
	.dbline 2691
;  
;  // 32 BITS (REG 2)	  	  	RESERVED
;  ALTERA_BUFFER_out[4] = 0;
	clr R2
	sts _ALTERA_BUFFER_out+4,R2
	.dbline 2692
;  ALTERA_BUFFER_out[5] = 0;
	sts _ALTERA_BUFFER_out+5,R2
	.dbline 2693
;  ALTERA_BUFFER_out[6] = 0;
	sts _ALTERA_BUFFER_out+6,R2
	.dbline 2694
;  ALTERA_BUFFER_out[7] = 0;
	sts _ALTERA_BUFFER_out+7,R2
	.dbline 2697
;  
;  // 32 BITS (REG 3)	  		RESERVED
;  ALTERA_BUFFER_out[8] = 0;
	sts _ALTERA_BUFFER_out+8,R2
	.dbline 2698
;  ALTERA_BUFFER_out[9] = 0;
	sts _ALTERA_BUFFER_out+9,R2
	.dbline 2699
;  ALTERA_BUFFER_out[10] = 0;
	sts _ALTERA_BUFFER_out+10,R2
	.dbline 2700
;  ALTERA_BUFFER_out[11] = 0;
	sts _ALTERA_BUFFER_out+11,R2
	.dbline 2703
;  
;  // 32 BITS (REG 4)	  	  	RESERVED
;  ALTERA_BUFFER_out[12] = 0;
	sts _ALTERA_BUFFER_out+12,R2
	.dbline 2704
;  ALTERA_BUFFER_out[13] = 0;
	sts _ALTERA_BUFFER_out+13,R2
	.dbline 2705
;  ALTERA_BUFFER_out[14] = 0;
	sts _ALTERA_BUFFER_out+14,R2
	.dbline 2706
;  ALTERA_BUFFER_out[15] = 0;
	sts _ALTERA_BUFFER_out+15,R2
	.dbline 2709
;  
;  // 32 BITS (REG 5)	  		RESERVED
;  ALTERA_BUFFER_out[16] = 0;
	sts _ALTERA_BUFFER_out+16,R2
	.dbline 2710
;  ALTERA_BUFFER_out[17] = 0;
	sts _ALTERA_BUFFER_out+17,R2
	.dbline 2711
;  ALTERA_BUFFER_out[18] = 0;
	sts _ALTERA_BUFFER_out+18,R2
	.dbline 2712
;  ALTERA_BUFFER_out[19] = 0;
	sts _ALTERA_BUFFER_out+19,R2
	.dbline 2715
;  
;  // 32 BITS (REG 6)	  	  	RESERVED
;  ALTERA_BUFFER_out[20] = 0;
	sts _ALTERA_BUFFER_out+20,R2
	.dbline 2716
;  ALTERA_BUFFER_out[21] = 0;
	sts _ALTERA_BUFFER_out+21,R2
	.dbline 2717
;  ALTERA_BUFFER_out[22] = 0;
	sts _ALTERA_BUFFER_out+22,R2
	.dbline 2718
;  ALTERA_BUFFER_out[23] = 0;
	sts _ALTERA_BUFFER_out+23,R2
	.dbline 2721
;  
;  // 32 BITS (REG 7)	  		RESERVED
;  ALTERA_BUFFER_out[24] = 0;
	sts _ALTERA_BUFFER_out+24,R2
	.dbline 2722
;  ALTERA_BUFFER_out[25] = 0;
	sts _ALTERA_BUFFER_out+25,R2
	.dbline 2723
;  ALTERA_BUFFER_out[26] = 0;
	sts _ALTERA_BUFFER_out+26,R2
	.dbline 2724
;  ALTERA_BUFFER_out[27] = 0;
	sts _ALTERA_BUFFER_out+27,R2
	.dbline 2727
;  
;  // 32 BITS (REG 8)	  	  	RESERVED
;  ALTERA_BUFFER_out[28] = 0;
	sts _ALTERA_BUFFER_out+28,R2
	.dbline 2728
;  ALTERA_BUFFER_out[29] = 0;
	sts _ALTERA_BUFFER_out+29,R2
	.dbline 2729
;  ALTERA_BUFFER_out[30] = 0;
	sts _ALTERA_BUFFER_out+30,R2
	.dbline 2730
;  ALTERA_BUFFER_out[31] = 0;
	sts _ALTERA_BUFFER_out+31,R2
	.dbline 2733
;  
;  // 32 BITS (REG 9)	  		RESERVED
;  ALTERA_BUFFER_out[32] = 0;
	sts _ALTERA_BUFFER_out+32,R2
	.dbline 2734
;  ALTERA_BUFFER_out[33] = 0;
	sts _ALTERA_BUFFER_out+33,R2
	.dbline 2735
;  ALTERA_BUFFER_out[34] = 0;
	sts _ALTERA_BUFFER_out+34,R2
	.dbline 2736
;  ALTERA_BUFFER_out[35] = 0;
	sts _ALTERA_BUFFER_out+35,R2
	.dbline 2739
;  
;  // 32 BITS (REG 10)	  	RESERVED
;  ALTERA_BUFFER_out[36] = 0;
	sts _ALTERA_BUFFER_out+36,R2
	.dbline 2740
;  ALTERA_BUFFER_out[37] = 0;
	sts _ALTERA_BUFFER_out+37,R2
	.dbline 2741
;  ALTERA_BUFFER_out[38] = 0;
	sts _ALTERA_BUFFER_out+38,R2
	.dbline 2742
;  ALTERA_BUFFER_out[39] = 0;
	sts _ALTERA_BUFFER_out+39,R2
	.dbline 2745
;  
;  // 32 BITS (REG 11)	  	OUTPUT MIX
;  ALTERA_BUFFER_out[40] = output1;	// OUT 1 GAIN
	lds R2,_output1
	sts _ALTERA_BUFFER_out+40,R2
	.dbline 2746
;  ALTERA_BUFFER_out[41] = output2;	// OUT 2 GAIN
	lds R2,_output2
	sts _ALTERA_BUFFER_out+41,R2
	.dbline 2747
;  ALTERA_BUFFER_out[42] = output3;	// OUT 3 GAIN
	lds R2,_output3
	sts _ALTERA_BUFFER_out+42,R2
	.dbline 2748
;  ALTERA_BUFFER_out[43] = output4;	// OUT 4 GAIN
	lds R2,_output4
	sts _ALTERA_BUFFER_out+43,R2
	.dbline 2751
;  
;  // 32 BITS (REG 12)	   	LEFT SPEAKER MONITOR OUTPUT
;  ALTERA_BUFFER_out[44] = volume1L;	// CH 1 MIX GAIN
	lds R2,_volume1L
	sts _ALTERA_BUFFER_out+44,R2
	.dbline 2752
;  ALTERA_BUFFER_out[45] = volume2L;  // CH 2 MIX GAIN
	lds R2,_volume2L
	sts _ALTERA_BUFFER_out+45,R2
	.dbline 2753
;  ALTERA_BUFFER_out[46] = volume3L;  // CH 3 MIX GAIN
	lds R2,_volume3L
	sts _ALTERA_BUFFER_out+46,R2
	.dbline 2754
;  ALTERA_BUFFER_out[47] = volume4L;  // CH 4 MIX GAIN
	lds R2,_volume4L
	sts _ALTERA_BUFFER_out+47,R2
	.dbline 2757
;  
;  // 32 BITS (REG 13)	   	LEFT SPEAKER MONITOR OUTPUT
;  ALTERA_BUFFER_out[48] = volume5L;	// CH 5 MIX GAIN
	lds R2,_volume5L
	sts _ALTERA_BUFFER_out+48,R2
	.dbline 2758
;  ALTERA_BUFFER_out[49] = volume6L;  // CH 6 MIX GAIN
	lds R2,_volume6L
	sts _ALTERA_BUFFER_out+49,R2
	.dbline 2759
;  ALTERA_BUFFER_out[50] = volume7L;  // CH 7 MIX GAIN
	lds R2,_volume7L
	sts _ALTERA_BUFFER_out+50,R2
	.dbline 2760
;  ALTERA_BUFFER_out[51] = volume8L;  // CH 8 MIX GAIN
	lds R2,_volume8L
	sts _ALTERA_BUFFER_out+51,R2
	.dbline 2763
;  
;  // 32 BITS (REG 14)	   	LEFT SPEAKER MONITOR OUTPUT
;  ALTERA_BUFFER_out[52] = volume9L;	// CH 9 MIX GAIN
	lds R2,_volume9L
	sts _ALTERA_BUFFER_out+52,R2
	.dbline 2764
;  ALTERA_BUFFER_out[53] = volume10L; // CH 10 MIX GAIN
	lds R2,_volume10L
	sts _ALTERA_BUFFER_out+53,R2
	.dbline 2765
;  ALTERA_BUFFER_out[54] = VoiceoverEnable; // VOICE OVER GAIN
	lds R2,_VoiceoverEnable
	sts _ALTERA_BUFFER_out+54,R2
	.dbline 2766
;  ALTERA_BUFFER_out[55] = DimEnable; // MAIN PROGRAM DIM GAIN
	lds R2,_DimEnable
	sts _ALTERA_BUFFER_out+55,R2
	.dbline 2769
;  
;  // 32 BITS (REG 15)	   	RIGHT SPEAKER MONITOR OUTPUT
;  ALTERA_BUFFER_out[56] = volume1R;  // CH 1 MIX GAIN
	lds R2,_volume1R
	sts _ALTERA_BUFFER_out+56,R2
	.dbline 2770
;  ALTERA_BUFFER_out[57] = volume2R;	// CH 2 MIX GAIN
	lds R2,_volume2R
	sts _ALTERA_BUFFER_out+57,R2
	.dbline 2771
;  ALTERA_BUFFER_out[58] = volume3R;  // CH 3 MIX GAIN
	lds R2,_volume3R
	sts _ALTERA_BUFFER_out+58,R2
	.dbline 2772
;  ALTERA_BUFFER_out[59] = volume4R;  // CH 4 MIX GAIN
	lds R2,_volume4R
	sts _ALTERA_BUFFER_out+59,R2
	.dbline 2775
;  
;  // 32 BITS (REG 16)	   	RIGHT SPEAKER MONITOR OUTPUT
;  ALTERA_BUFFER_out[60] = volume5R;  // CH 5 MIX GAIN
	lds R2,_volume5R
	sts _ALTERA_BUFFER_out+60,R2
	.dbline 2776
;  ALTERA_BUFFER_out[61] = volume6R;  // CH 6 MIX GAIN
	lds R2,_volume6R
	sts _ALTERA_BUFFER_out+61,R2
	.dbline 2777
;  ALTERA_BUFFER_out[62] = volume7R;  // CH 7 MIX GAIN
	lds R2,_volume7R
	sts _ALTERA_BUFFER_out+62,R2
	.dbline 2778
;  ALTERA_BUFFER_out[63] = volume8R;  // CH 8 MIX GAIN
	lds R2,_volume8R
	sts _ALTERA_BUFFER_out+63,R2
	.dbline 2781
;   
;  // 32 BITS (REG 17)	   	RIGHT SPEAKER MONITOR OUTPUT
;  ALTERA_BUFFER_out[64] = volume9R;  // CH 9 MIX GAIN
	lds R2,_volume9R
	sts _ALTERA_BUFFER_out+64,R2
	.dbline 2782
;  ALTERA_BUFFER_out[65] = volume10R; // CH 10 MIX GAIN
	lds R2,_volume10R
	sts _ALTERA_BUFFER_out+65,R2
	.dbline 2783
;  ALTERA_BUFFER_out[66] = 0; // CH X MIX GAIN
	clr R2
	sts _ALTERA_BUFFER_out+66,R2
	.dbline 2784
;  ALTERA_BUFFER_out[67] = mode2volume; // MODE 2 VOLUME LEVEL
	lds R2,_mode2volume
	sts _ALTERA_BUFFER_out+67,R2
	.dbline 2787
;  
;  // 32 BITS (REG 18)   	 	RESERVED
;  if (input_type == ANALOG)
	lds R24,_input_type
	cpi R24,3
	brne L926
	.dbline 2788
;  	ALTERA_BUFFER_out[68] = ANALOG_CALIBRATION; 
	ldi R24,7
	sts _ALTERA_BUFFER_out+68,R24
	xjmp L927
L926:
	.dbline 2790
;  else
;  	 ALTERA_BUFFER_out[68] = calibration_data; 
	lds R2,_calibration_data
	sts _ALTERA_BUFFER_out+68,R2
L927:
	.dbline 2791
;  ALTERA_BUFFER_out[69] = 0;	
	clr R2
	sts _ALTERA_BUFFER_out+69,R2
	.dbline 2792
;  ALTERA_BUFFER_out[70] = 0; 
	sts _ALTERA_BUFFER_out+70,R2
	.dbline 2793
;  ALTERA_BUFFER_out[71] = 0; 
	sts _ALTERA_BUFFER_out+71,R2
	.dbline 2799
;  
;  // 32 BITS (REG 19)   	 	ROUTING CONTROL 2
;  // [73] bit 4-2 analog-sdi input to 8416-4, bit 1-0 analog-sdi input to 8416-3 MSB
;  // [74] bit 7 LSB analog-sdi to 8416-3, bit 6-4 analog-sdi input to 8416-2, bit 3-1 analog-sdi input to 8416-1, bit 0 mode6 aes or analog input flag
;  // [75] bit 7-5 dialnorm settings (111 disable, 001 enable), bit 4 mute flag, bit 3 mode4 flag, bit 2 non-input 4 flag for mode 4, bit 1-0 solo selection
;  ALTERA_BUFFER_out[72] = 0; // RESERVED
	sts _ALTERA_BUFFER_out+72,R2
	.dbline 2800
;  ALTERA_BUFFER_out[73] = (analog_sdi_4 << 2) | (analog_sdi_3_MSB);
	lds R2,_analog_sdi_3_MSB
	lds R3,_analog_sdi_4
	lsl R3
	lsl R3
	or R3,R2
	sts _ALTERA_BUFFER_out+73,R3
	.dbline 2801
;  ALTERA_BUFFER_out[74] = (analog_sdi_3_LSB << 7) | (analog_sdi_2 << 4) | (analog_sdi_1 << 1) | mode6_aes_or_analog_input_flag; 
	lds R24,_analog_sdi_2
	andi R24,#0x0F
	swap R24
	lds R2,_analog_sdi_3_LSB
	lsl R2
	lsl R2
	lsl R2
	lsl R2
	lsl R2
	lsl R2
	lsl R2
	or R2,R24
	lds R3,_analog_sdi_1
	lsl R3
	or R2,R3
	lds R3,_mode6_aes_or_analog_input_flag
	or R2,R3
	sts _ALTERA_BUFFER_out+74,R2
	.dbline 2802
;  ALTERA_BUFFER_out[75] = dialnorm_settings | mute_speaker_flag | mode4_flag | mode4_non_input4_select | (solo_selection & (BIT1 | BIT0)); 
	lds R2,_mute_speaker_flag
	lds R3,_dialnorm_settings
	or R3,R2
	lds R2,_mode4_flag
	or R3,R2
	lds R2,_mode4_non_input4_select
	or R3,R2
	lds R24,_solo_selection
	andi R24,3
	or R3,R24
	sts _ALTERA_BUFFER_out+75,R3
	.dbline 2809
;  
;   // 32 BITS (REG 20)   	ROUTING CONTROL 1
;  // [76] bit 31 monitor out, bit 30 demux 1/2 select, bit 29 demux select, bit 28 monitoring on/off, bit 27 PLE enable, bits 26-24 Reference
;  // [77] bits 23-20 SRC bypass(=1), bits 19-16 CAT552 input(=1 only 1 input can be set)
;  // [78] bit 15 Swap (activated by voiceover), 14-12 Ref, 11-9 AES4, 8 MSB AES3)
;  // [79] bits 7-6 AES3, 5-3 AES2, 2-0 AES1
;  ALTERA_BUFFER_out[76] = monitor_select | demux12select | demuxselect | monitorON | PLE | altera_reference_input;		
	lds R2,_demux12select
	lds R3,_monitor_select
	or R3,R2
	lds R2,_demuxselect
	or R3,R2
	lds R2,_monitorON
	or R3,R2
	lds R2,_PLE
	or R3,R2
	lds R2,_altera_reference_input
	or R3,R2
	sts _ALTERA_BUFFER_out+76,R3
	.dbline 2810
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
	.dbline 2811
;  ALTERA_BUFFER_out[78] = swap | 0x40 | altera_aes4_input | altera_aes3_input_MSB;		
	lds R2,_altera_aes4_input
	lds R24,_swap
	ori R24,64
	or R24,R2
	lds R2,_altera_aes3_input_MSB
	or R24,R2
	sts _ALTERA_BUFFER_out+78,R24
	.dbline 2812
;  ALTERA_BUFFER_out[79] = altera_aes3_input_LSB | altera_aes2_input | altera_aes1_input; 		
	lds R2,_altera_aes2_input
	lds R3,_altera_aes3_input_LSB
	or R3,R2
	lds R2,_altera_aes1_input
	or R3,R2
	sts _ALTERA_BUFFER_out+79,R3
	.dbline -2
L858:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e ALTERA_TRANSLATE_UART0 _ALTERA_TRANSLATE_UART0 fV
	.even
_ALTERA_TRANSLATE_UART0::
	.dbline -1
	.dbline 2817
; 
; }
; /*****************************************************************/
; void ALTERA_TRANSLATE_UART0(void)
; {
	.dbline 2819
;  // volume adjustments for monitoring MODE1
;  if (mode == MODE5)
	lds R24,_mode
	cpi R24,5
	brne L942
	.dbline 2820
;  	mode_select = MODE1;
	ldi R24,1
	sts _mode_select,R24
	xjmp L943
L942:
	.dbline 2822
;  else
;  	 mode_select = mode;
	lds R2,_mode
	sts _mode_select,R2
L943:
	.dbline 2824
; 
;  mode4_flag = NO;
	clr R2
	sts _mode4_flag,R2
	.dbline 2825
;  mode6_aes_or_analog_input_flag = NO;
	sts _mode6_aes_or_analog_input_flag,R2
	.dbline 2826
;  analog_sdi_4 = 3;
	ldi R24,3
	sts _analog_sdi_4,R24
	.dbline 2827
;  analog_sdi_3_MSB = 1;
	ldi R24,1
	sts _analog_sdi_3_MSB,R24
	.dbline 2828
;  analog_sdi_3_LSB = 0;
	sts _analog_sdi_3_LSB,R2
	.dbline 2829
;  analog_sdi_2 = 1;
	sts _analog_sdi_2,R24
	.dbline 2830
;  analog_sdi_1 = 0;
	sts _analog_sdi_1,R2
	.dbline 2832
;     
;  if (mode == MODE2){
	lds R24,_mode
	cpi R24,2
	breq X24
	xjmp L944
X24:
	.dbline 2832
	.dbline 2833
;  	mode2volume = volume_level;
	lds R2,_volume_level
	sts _mode2volume,R2
	.dbline 2835
; 	
; 	if (audio_monitor == 0){
	lds R2,_audio_monitor
	tst R2
	breq X25
	xjmp L946
X25:
	.dbline 2835
	.dbline 2836
;  	  if (input == NO1){
	lds R24,_input
	cpi R24,49
	brne L948
	.dbline 2836
	.dbline 2837
; 	  	 volume1L = FIXED_OUTPUT_GAIN;
	ldi R24,61
	sts _volume1L,R24
	.dbline 2838
; 	  	 volume2L = 0;
	clr R2
	sts _volume2L,R2
	.dbline 2839
; 	  	 volume3L = 0;
	sts _volume3L,R2
	.dbline 2840
; 	  	 volume4L = 0;
	sts _volume4L,R2
	.dbline 2841
; 	  	 volume5L = 0;
	sts _volume5L,R2
	.dbline 2842
; 	  	 volume6L = 0;
	sts _volume6L,R2
	.dbline 2843
; 	  	 volume7L = 0;
	sts _volume7L,R2
	.dbline 2844
; 	  	 volume8L = 0;
	sts _volume8L,R2
	.dbline 2845
; 	  	 volume9L = 0;
	sts _volume9L,R2
	.dbline 2846
; 	  	 volume10L = 0;
	sts _volume10L,R2
	.dbline 2848
; 	
; 	  	 volume1R = 0;
	sts _volume1R,R2
	.dbline 2849
; 	  	 volume2R = FIXED_OUTPUT_GAIN;
	sts _volume2R,R24
	.dbline 2850
; 	  	 volume3R = 0;
	sts _volume3R,R2
	.dbline 2851
; 	  	 volume4R = 0;
	sts _volume4R,R2
	.dbline 2852
; 	  	 volume5R = 0;
	sts _volume5R,R2
	.dbline 2853
; 	  	 volume6R = 0;
	sts _volume6R,R2
	.dbline 2854
; 	  	 volume7R = 0;
	sts _volume7R,R2
	.dbline 2855
; 	  	 volume8R = 0;
	sts _volume8R,R2
	.dbline 2856
; 	  	 volume9R = 0;
	sts _volume9R,R2
	.dbline 2857
; 	  	 volume10R = 0;
	sts _volume10R,R2
	.dbline 2858
; 	  	 }
	xjmp L945
L948:
	.dbline 2859
; 	   else if (input == NO2){
	lds R24,_input
	cpi R24,50
	brne L950
	.dbline 2859
	.dbline 2860
; 	  	 volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 2861
; 	  	 volume2L = 0;
	sts _volume2L,R2
	.dbline 2862
; 	  	 volume3L = FIXED_OUTPUT_GAIN;
	ldi R24,61
	sts _volume3L,R24
	.dbline 2863
; 	  	 volume4L = 0;
	sts _volume4L,R2
	.dbline 2864
; 	  	 volume5L = 0;
	sts _volume5L,R2
	.dbline 2865
; 	  	 volume6L = 0;
	sts _volume6L,R2
	.dbline 2866
; 	  	 volume7L = 0;
	sts _volume7L,R2
	.dbline 2867
; 	  	 volume8L = 0;
	sts _volume8L,R2
	.dbline 2868
; 	  	 volume9L = 0;
	sts _volume9L,R2
	.dbline 2869
; 	  	 volume10L = 0;
	sts _volume10L,R2
	.dbline 2871
; 	
; 	  	 volume1R = 0;
	sts _volume1R,R2
	.dbline 2872
; 	  	 volume2R = 0;
	sts _volume2R,R2
	.dbline 2873
; 	  	 volume3R = 0;
	sts _volume3R,R2
	.dbline 2874
; 	  	 volume4R = FIXED_OUTPUT_GAIN;
	sts _volume4R,R24
	.dbline 2875
; 	  	 volume5R = 0;
	sts _volume5R,R2
	.dbline 2876
; 	  	 volume6R = 0;
	sts _volume6R,R2
	.dbline 2877
; 	  	 volume7R = 0;
	sts _volume7R,R2
	.dbline 2878
; 	  	 volume8R = 0;
	sts _volume8R,R2
	.dbline 2879
; 	  	 volume9R = 0;
	sts _volume9R,R2
	.dbline 2880
; 	  	 volume10R = 0;
	sts _volume10R,R2
	.dbline 2881
; 	  	 }
	xjmp L945
L950:
	.dbline 2882
; 	  else if (input == NO3){
	lds R24,_input
	cpi R24,51
	brne L952
	.dbline 2882
	.dbline 2883
; 	  	 volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 2884
; 	  	 volume2L = 0;
	sts _volume2L,R2
	.dbline 2885
; 	  	 volume3L = 0;
	sts _volume3L,R2
	.dbline 2886
; 	  	 volume4L = 0;
	sts _volume4L,R2
	.dbline 2887
; 	  	 volume5L = FIXED_OUTPUT_GAIN;
	ldi R24,61
	sts _volume5L,R24
	.dbline 2888
; 	  	 volume6L = 0;
	sts _volume6L,R2
	.dbline 2889
; 	  	 volume7L = 0;
	sts _volume7L,R2
	.dbline 2890
; 	  	 volume8L = 0;
	sts _volume8L,R2
	.dbline 2891
; 	  	 volume9L = 0;
	sts _volume9L,R2
	.dbline 2892
; 	  	 volume10L = 0;
	sts _volume10L,R2
	.dbline 2894
; 	
; 	  	 volume1R = 0;
	sts _volume1R,R2
	.dbline 2895
; 	  	 volume2R = 0;
	sts _volume2R,R2
	.dbline 2896
; 	  	 volume3R = 0;
	sts _volume3R,R2
	.dbline 2897
; 	  	 volume4R = 0;
	sts _volume4R,R2
	.dbline 2898
; 	  	 volume5R = 0;
	sts _volume5R,R2
	.dbline 2899
; 	  	 volume6R = FIXED_OUTPUT_GAIN;
	sts _volume6R,R24
	.dbline 2900
; 	  	 volume7R = 0;
	sts _volume7R,R2
	.dbline 2901
; 	  	 volume8R = 0;
	sts _volume8R,R2
	.dbline 2902
; 	  	 volume9R = 0;
	sts _volume9R,R2
	.dbline 2903
; 	  	 volume10R = 0;
	sts _volume10R,R2
	.dbline 2904
; 	  	 }
	xjmp L945
L952:
	.dbline 2905
; 	  else if (input == NO4){
	lds R24,_input
	cpi R24,52
	breq X26
	xjmp L945
X26:
	.dbline 2905
	.dbline 2906
; 	  	 volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 2907
; 	  	 volume2L = 0;
	sts _volume2L,R2
	.dbline 2908
; 	  	 volume3L = 0;
	sts _volume3L,R2
	.dbline 2909
; 	  	 volume4L = 0;
	sts _volume4L,R2
	.dbline 2910
; 	  	 volume5L = 0;
	sts _volume5L,R2
	.dbline 2911
; 	  	 volume6L = 0;
	sts _volume6L,R2
	.dbline 2912
; 	  	 volume7L = FIXED_OUTPUT_GAIN;
	ldi R24,61
	sts _volume7L,R24
	.dbline 2913
; 	  	 volume8L = 0;
	sts _volume8L,R2
	.dbline 2914
; 	  	 volume9L = 0;
	sts _volume9L,R2
	.dbline 2915
; 	  	 volume10L = 0;
	sts _volume10L,R2
	.dbline 2917
; 	
; 	  	 volume1R = 0;
	sts _volume1R,R2
	.dbline 2918
; 	  	 volume2R = 0;
	sts _volume2R,R2
	.dbline 2919
; 	  	 volume3R = 0;
	sts _volume3R,R2
	.dbline 2920
; 	  	 volume4R = 0;
	sts _volume4R,R2
	.dbline 2921
; 	  	 volume5R = 0;
	sts _volume5R,R2
	.dbline 2922
; 	  	 volume6R = 0;
	sts _volume6R,R2
	.dbline 2923
; 	  	 volume7R = 0;
	sts _volume7R,R2
	.dbline 2924
; 	  	 volume8R = FIXED_OUTPUT_GAIN;
	sts _volume8R,R24
	.dbline 2925
; 	  	 volume9R = 0;
	sts _volume9R,R2
	.dbline 2926
; 	  	 volume10R = 0;
	sts _volume10R,R2
	.dbline 2927
; 	  	 }
	.dbline 2928
; 	 }
	xjmp L945
L946:
	.dbline 2930
; 	  
;   else if (audio_monitor == chA){
	lds R24,_audio_monitor
	cpi R24,65
	breq X27
	xjmp L956
X27:
	.dbline 2930
	.dbline 2931
;  	if ((mix_channelsA_Ldata & 0x02) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,1
	rjmp L958
	.dbline 2932
; 	   volume1L = mix_gainA[0];
	lds R2,_mix_gainA
	sts _volume1L,R2
	xjmp L959
L958:
	.dbline 2934
; 	else
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
L959:
	.dbline 2936
; 	
; 	if ((mix_channelsA_Ldata & 0x04) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,2
	rjmp L960
	.dbline 2937
; 	   volume2L = mix_gainA[1];
	lds R2,_mix_gainA+1
	sts _volume2L,R2
	xjmp L961
L960:
	.dbline 2939
; 	else
; 	   volume2L = 0;
	clr R2
	sts _volume2L,R2
L961:
	.dbline 2941
; 	
; 	if ((mix_channelsA_Ldata & 0x10) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,4
	rjmp L963
	.dbline 2942
; 	   volume3L = mix_gainA[2];
	lds R2,_mix_gainA+2
	sts _volume3L,R2
	xjmp L964
L963:
	.dbline 2944
; 	else
; 	   volume3L = 0;
	clr R2
	sts _volume3L,R2
L964:
	.dbline 2946
; 	   
; 	if ((mix_channelsA_Ldata & 0x40) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,6
	rjmp L966
	.dbline 2947
; 	   volume4L = mix_gainA[3];
	lds R2,_mix_gainA+3
	sts _volume4L,R2
	xjmp L967
L966:
	.dbline 2949
; 	else
; 	   volume4L = 0;
	clr R2
	sts _volume4L,R2
L967:
	.dbline 2951
; 	   
; 	if ((mix_channelsA_Ldata & 0x01) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,0
	rjmp L969
	.dbline 2952
; 	   volume5L = mix_gainA[4];
	lds R2,_mix_gainA+4
	sts _volume5L,R2
	xjmp L970
L969:
	.dbline 2954
; 	else
; 	   volume5L = 0;
	clr R2
	sts _volume5L,R2
L970:
	.dbline 2956
; 	   
; 	if ((mix_channelsA_Ldata & 0x08) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,3
	rjmp L972
	.dbline 2957
; 	   volume6L = mix_gainA[5];
	lds R2,_mix_gainA+5
	sts _volume6L,R2
	xjmp L973
L972:
	.dbline 2959
; 	else
; 	   volume6L = 0;
	clr R2
	sts _volume6L,R2
L973:
	.dbline 2961
; 	   
; 	if ((mix_channelsA_Ldata & 0x20) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,5
	rjmp L975
	.dbline 2962
; 	   volume7L = mix_gainA[6];
	lds R2,_mix_gainA+6
	sts _volume7L,R2
	xjmp L976
L975:
	.dbline 2964
; 	else
; 	   volume7L = 0;
	clr R2
	sts _volume7L,R2
L976:
	.dbline 2966
; 	   
; 	if ((mix_channelsA_Ldata & 0x80) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,7
	rjmp L978
	.dbline 2967
; 	   volume8L = mix_gainA[7];
	lds R2,_mix_gainA+7
	sts _volume8L,R2
	xjmp L979
L978:
	.dbline 2969
; 	else
; 	   volume8L = 0;
	clr R2
	sts _volume8L,R2
L979:
	.dbline 2971
; 	   
; 	volume9L = 0;
	clr R2
	sts _volume9L,R2
	.dbline 2972
; 	volume10L = 0;
	sts _volume10L,R2
	.dbline 2974
; 	
; 	if ((mix_channelsA_Rdata & 0x02) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,1
	rjmp L981
	.dbline 2975
; 	   volume1R = mix_gainA_R[0];
	lds R2,_mix_gainA_R
	sts _volume1R,R2
	xjmp L982
L981:
	.dbline 2977
; 	else
; 	   volume1R = 0;
	clr R2
	sts _volume1R,R2
L982:
	.dbline 2979
; 	
; 	if ((mix_channelsA_Rdata & 0x04) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,2
	rjmp L983
	.dbline 2980
; 	   volume2R = mix_gainA_R[1];
	lds R2,_mix_gainA_R+1
	sts _volume2R,R2
	xjmp L984
L983:
	.dbline 2982
; 	else
; 	   volume2R = 0;
	clr R2
	sts _volume2R,R2
L984:
	.dbline 2984
; 	
; 	if ((mix_channelsA_Rdata & 0x10) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,4
	rjmp L986
	.dbline 2985
; 	   volume3R = mix_gainA_R[2];
	lds R2,_mix_gainA_R+2
	sts _volume3R,R2
	xjmp L987
L986:
	.dbline 2987
; 	else
; 	   volume3R = 0;
	clr R2
	sts _volume3R,R2
L987:
	.dbline 2989
; 	   
; 	if ((mix_channelsA_Rdata & 0x40) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,6
	rjmp L989
	.dbline 2990
; 	   volume4R = mix_gainA_R[3];
	lds R2,_mix_gainA_R+3
	sts _volume4R,R2
	xjmp L990
L989:
	.dbline 2992
; 	else
; 	   volume4R = 0;
	clr R2
	sts _volume4R,R2
L990:
	.dbline 2994
; 	   
; 	if ((mix_channelsA_Rdata & 0x01) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,0
	rjmp L992
	.dbline 2995
; 	   volume5R = mix_gainA_R[4];
	lds R2,_mix_gainA_R+4
	sts _volume5R,R2
	xjmp L993
L992:
	.dbline 2997
; 	else
; 	   volume5R = 0;
	clr R2
	sts _volume5R,R2
L993:
	.dbline 2999
; 	   
; 	if ((mix_channelsA_Rdata & 0x08) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,3
	rjmp L995
	.dbline 3000
; 	   volume6R = mix_gainA_R[5];
	lds R2,_mix_gainA_R+5
	sts _volume6R,R2
	xjmp L996
L995:
	.dbline 3002
; 	else
; 	   volume6R = 0;
	clr R2
	sts _volume6R,R2
L996:
	.dbline 3004
; 	   
; 	if ((mix_channelsA_Rdata & 0x20) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,5
	rjmp L998
	.dbline 3005
; 	   volume7R = mix_gainA_R[6];
	lds R2,_mix_gainA_R+6
	sts _volume7R,R2
	xjmp L999
L998:
	.dbline 3007
; 	else
; 	   volume7R = 0;
	clr R2
	sts _volume7R,R2
L999:
	.dbline 3009
; 	   
; 	if ((mix_channelsA_Rdata & 0x80) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,7
	rjmp L1001
	.dbline 3010
; 	   volume8R = mix_gainA_R[7];
	lds R2,_mix_gainA_R+7
	sts _volume8R,R2
	xjmp L1002
L1001:
	.dbline 3012
; 	else
; 	   volume8R = 0;
	clr R2
	sts _volume8R,R2
L1002:
	.dbline 3014
; 	   
; 	volume9R = 0;
	clr R2
	sts _volume9R,R2
	.dbline 3015
; 	volume10R = 0;
	sts _volume10R,R2
	.dbline 3016
; 	}
	xjmp L945
L956:
	.dbline 3017
;   else if (audio_monitor == chB){
	lds R24,_audio_monitor
	cpi R24,66
	breq X28
	xjmp L1004
X28:
	.dbline 3017
	.dbline 3018
;  	if ((mix_channelsB_Ldata & 0x02) != 0)
	lds R2,_mix_channelsB_Ldata
	sbrs R2,1
	rjmp L1006
	.dbline 3019
; 	   volume1L = mix_gainB[0];
	lds R2,_mix_gainB
	sts _volume1L,R2
	xjmp L1007
L1006:
	.dbline 3021
; 	else
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
L1007:
	.dbline 3023
; 	
; 	if ((mix_channelsB_Ldata & 0x04) != 0)
	lds R2,_mix_channelsB_Ldata
	sbrs R2,2
	rjmp L1008
	.dbline 3024
; 	   volume2L = mix_gainB[1];
	lds R2,_mix_gainB+1
	sts _volume2L,R2
	xjmp L1009
L1008:
	.dbline 3026
; 	else
; 	   volume2L = 0;
	clr R2
	sts _volume2L,R2
L1009:
	.dbline 3028
; 	
; 	if ((mix_channelsB_Ldata & 0x10) != 0)
	lds R2,_mix_channelsB_Ldata
	sbrs R2,4
	rjmp L1011
	.dbline 3029
; 	   volume3L = mix_gainB[2];
	lds R2,_mix_gainB+2
	sts _volume3L,R2
	xjmp L1012
L1011:
	.dbline 3031
; 	else
; 	   volume3L = 0;
	clr R2
	sts _volume3L,R2
L1012:
	.dbline 3033
; 	   
; 	if ((mix_channelsB_Ldata & 0x40) != 0)
	lds R2,_mix_channelsB_Ldata
	sbrs R2,6
	rjmp L1014
	.dbline 3034
; 	   volume4L = mix_gainB[3];
	lds R2,_mix_gainB+3
	sts _volume4L,R2
	xjmp L1015
L1014:
	.dbline 3036
; 	else
; 	   volume4L = 0;
	clr R2
	sts _volume4L,R2
L1015:
	.dbline 3038
; 	   
; 	if ((mix_channelsB_Ldata & 0x01) != 0)
	lds R2,_mix_channelsB_Ldata
	sbrs R2,0
	rjmp L1017
	.dbline 3039
; 	   volume5L = mix_gainB[4];
	lds R2,_mix_gainB+4
	sts _volume5L,R2
	xjmp L1018
L1017:
	.dbline 3041
; 	else
; 	   volume5L = 0;
	clr R2
	sts _volume5L,R2
L1018:
	.dbline 3043
; 	   
; 	if ((mix_channelsB_Ldata & 0x08) != 0)
	lds R2,_mix_channelsB_Ldata
	sbrs R2,3
	rjmp L1020
	.dbline 3044
; 	   volume6L = mix_gainB[5];
	lds R2,_mix_gainB+5
	sts _volume6L,R2
	xjmp L1021
L1020:
	.dbline 3046
; 	else
; 	   volume6L = 0;
	clr R2
	sts _volume6L,R2
L1021:
	.dbline 3048
; 	   
; 	if ((mix_channelsB_Ldata & 0x20) != 0)
	lds R2,_mix_channelsB_Ldata
	sbrs R2,5
	rjmp L1023
	.dbline 3049
; 	   volume7L = mix_gainB[6];
	lds R2,_mix_gainB+6
	sts _volume7L,R2
	xjmp L1024
L1023:
	.dbline 3051
; 	else
; 	   volume7L = 0;
	clr R2
	sts _volume7L,R2
L1024:
	.dbline 3053
; 	   
; 	if ((mix_channelsB_Ldata & 0x80) != 0)
	lds R2,_mix_channelsB_Ldata
	sbrs R2,7
	rjmp L1026
	.dbline 3054
; 	   volume8L = mix_gainB[7];
	lds R2,_mix_gainB+7
	sts _volume8L,R2
	xjmp L1027
L1026:
	.dbline 3056
; 	else
; 	   volume8L = 0;
	clr R2
	sts _volume8L,R2
L1027:
	.dbline 3058
; 	
; 	volume9L = 0;
	clr R2
	sts _volume9L,R2
	.dbline 3059
; 	volume10L = 0;
	sts _volume10L,R2
	.dbline 3061
; 	
; 	if ((mix_channelsB_Rdata & 0x02) != 0)
	lds R2,_mix_channelsB_Rdata
	sbrs R2,1
	rjmp L1029
	.dbline 3062
; 	   volume1R = mix_gainB_R[0];
	lds R2,_mix_gainB_R
	sts _volume1R,R2
	xjmp L1030
L1029:
	.dbline 3064
; 	else
; 	   volume1R = 0;
	clr R2
	sts _volume1R,R2
L1030:
	.dbline 3066
; 	
; 	if ((mix_channelsB_Rdata & 0x04) != 0)
	lds R2,_mix_channelsB_Rdata
	sbrs R2,2
	rjmp L1031
	.dbline 3067
; 	   volume2R = mix_gainB_R[1];
	lds R2,_mix_gainB_R+1
	sts _volume2R,R2
	xjmp L1032
L1031:
	.dbline 3069
; 	else
; 	   volume2R = 0;
	clr R2
	sts _volume2R,R2
L1032:
	.dbline 3071
; 	
; 	if ((mix_channelsB_Rdata & 0x10) != 0)
	lds R2,_mix_channelsB_Rdata
	sbrs R2,4
	rjmp L1034
	.dbline 3072
; 	   volume3R = mix_gainB_R[2];
	lds R2,_mix_gainB_R+2
	sts _volume3R,R2
	xjmp L1035
L1034:
	.dbline 3074
; 	else
; 	   volume3R = 0;
	clr R2
	sts _volume3R,R2
L1035:
	.dbline 3076
; 	   
; 	if ((mix_channelsB_Rdata & 0x40) != 0)
	lds R2,_mix_channelsB_Rdata
	sbrs R2,6
	rjmp L1037
	.dbline 3077
; 	   volume4R = mix_gainB_R[3];
	lds R2,_mix_gainB_R+3
	sts _volume4R,R2
	xjmp L1038
L1037:
	.dbline 3079
; 	else
; 	   volume4R = 0;
	clr R2
	sts _volume4R,R2
L1038:
	.dbline 3081
; 	   
; 	if ((mix_channelsB_Rdata & 0x01) != 0)
	lds R2,_mix_channelsB_Rdata
	sbrs R2,0
	rjmp L1040
	.dbline 3082
; 	   volume5R = mix_gainB_R[4];
	lds R2,_mix_gainB_R+4
	sts _volume5R,R2
	xjmp L1041
L1040:
	.dbline 3084
; 	else
; 	   volume5R = 0;
	clr R2
	sts _volume5R,R2
L1041:
	.dbline 3086
; 	   
; 	if ((mix_channelsB_Rdata & 0x08) != 0)
	lds R2,_mix_channelsB_Rdata
	sbrs R2,3
	rjmp L1043
	.dbline 3087
; 	   volume6R = mix_gainB_R[5];
	lds R2,_mix_gainB_R+5
	sts _volume6R,R2
	xjmp L1044
L1043:
	.dbline 3089
; 	else
; 	   volume6R = 0;
	clr R2
	sts _volume6R,R2
L1044:
	.dbline 3091
; 	   
; 	if ((mix_channelsB_Rdata & 0x20) != 0)
	lds R2,_mix_channelsB_Rdata
	sbrs R2,5
	rjmp L1046
	.dbline 3092
; 	   volume7R = mix_gainB_R[6];
	lds R2,_mix_gainB_R+6
	sts _volume7R,R2
	xjmp L1047
L1046:
	.dbline 3094
; 	else
; 	   volume7R = 0;
	clr R2
	sts _volume7R,R2
L1047:
	.dbline 3096
; 	   
; 	if ((mix_channelsB_Rdata & 0x80) != 0)
	lds R2,_mix_channelsB_Rdata
	sbrs R2,7
	rjmp L1049
	.dbline 3097
; 	   volume8R = mix_gainB_R[7];
	lds R2,_mix_gainB_R+7
	sts _volume8R,R2
	xjmp L1050
L1049:
	.dbline 3099
; 	else
; 	   volume8R = 0;
	clr R2
	sts _volume8R,R2
L1050:
	.dbline 3101
; 	
; 	volume9R = 0;
	clr R2
	sts _volume9R,R2
	.dbline 3102
; 	volume10R = 0;
	sts _volume10R,R2
	.dbline 3103
; 	}
	xjmp L945
L1004:
	.dbline 3104
;   else if (audio_monitor == chC){
	lds R24,_audio_monitor
	cpi R24,67
	breq X29
	xjmp L1052
X29:
	.dbline 3104
	.dbline 3105
;  	if ((mix_channelsC_Ldata & 0x02) != 0)
	lds R2,_mix_channelsC_Ldata
	sbrs R2,1
	rjmp L1054
	.dbline 3106
; 	   volume1L = mix_gainC[0];
	lds R2,_mix_gainC
	sts _volume1L,R2
	xjmp L1055
L1054:
	.dbline 3108
; 	else
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
L1055:
	.dbline 3110
; 	
; 	if ((mix_channelsC_Ldata & 0x04) != 0)
	lds R2,_mix_channelsC_Ldata
	sbrs R2,2
	rjmp L1056
	.dbline 3111
; 	   volume2L = mix_gainC[1];
	lds R2,_mix_gainC+1
	sts _volume2L,R2
	xjmp L1057
L1056:
	.dbline 3113
; 	else
; 	   volume2L = 0;
	clr R2
	sts _volume2L,R2
L1057:
	.dbline 3115
; 	
; 	if ((mix_channelsC_Ldata & 0x10) != 0)
	lds R2,_mix_channelsC_Ldata
	sbrs R2,4
	rjmp L1059
	.dbline 3116
; 	   volume3L = mix_gainC[2];
	lds R2,_mix_gainC+2
	sts _volume3L,R2
	xjmp L1060
L1059:
	.dbline 3118
; 	else
; 	   volume3L = 0;
	clr R2
	sts _volume3L,R2
L1060:
	.dbline 3120
; 	   
; 	if ((mix_channelsC_Ldata & 0x40) != 0)
	lds R2,_mix_channelsC_Ldata
	sbrs R2,6
	rjmp L1062
	.dbline 3121
; 	   volume4L = mix_gainC[3];
	lds R2,_mix_gainC+3
	sts _volume4L,R2
	xjmp L1063
L1062:
	.dbline 3123
; 	else
; 	   volume4L = 0;
	clr R2
	sts _volume4L,R2
L1063:
	.dbline 3125
; 	   
; 	if ((mix_channelsC_Ldata & 0x01) != 0)
	lds R2,_mix_channelsC_Ldata
	sbrs R2,0
	rjmp L1065
	.dbline 3126
; 	   volume5L = mix_gainC[4];
	lds R2,_mix_gainC+4
	sts _volume5L,R2
	xjmp L1066
L1065:
	.dbline 3128
; 	else
; 	   volume5L = 0;
	clr R2
	sts _volume5L,R2
L1066:
	.dbline 3130
; 	   
; 	if ((mix_channelsC_Ldata & 0x08) != 0)
	lds R2,_mix_channelsC_Ldata
	sbrs R2,3
	rjmp L1068
	.dbline 3131
; 	   volume6L = mix_gainC[5];
	lds R2,_mix_gainC+5
	sts _volume6L,R2
	xjmp L1069
L1068:
	.dbline 3133
; 	else
; 	   volume6L = 0;
	clr R2
	sts _volume6L,R2
L1069:
	.dbline 3135
; 	   
; 	if ((mix_channelsC_Ldata & 0x20) != 0)
	lds R2,_mix_channelsC_Ldata
	sbrs R2,5
	rjmp L1071
	.dbline 3136
; 	   volume7L = mix_gainC[6];
	lds R2,_mix_gainC+6
	sts _volume7L,R2
	xjmp L1072
L1071:
	.dbline 3138
; 	else
; 	   volume7L = 0;
	clr R2
	sts _volume7L,R2
L1072:
	.dbline 3140
; 	   
; 	if ((mix_channelsC_Ldata & 0x80) != 0)
	lds R2,_mix_channelsC_Ldata
	sbrs R2,7
	rjmp L1074
	.dbline 3141
; 	   volume8L = mix_gainC[7];
	lds R2,_mix_gainC+7
	sts _volume8L,R2
	xjmp L1075
L1074:
	.dbline 3143
; 	else
; 	   volume8L = 0;
	clr R2
	sts _volume8L,R2
L1075:
	.dbline 3145
; 	
; 	volume9L = 0;
	clr R2
	sts _volume9L,R2
	.dbline 3146
; 	volume10L = 0;
	sts _volume10L,R2
	.dbline 3148
; 	
; 	if ((mix_channelsC_Rdata & 0x02) != 0)
	lds R2,_mix_channelsC_Rdata
	sbrs R2,1
	rjmp L1077
	.dbline 3149
; 	   volume1R = mix_gainC_R[0];
	lds R2,_mix_gainC_R
	sts _volume1R,R2
	xjmp L1078
L1077:
	.dbline 3151
; 	else
; 	   volume1R = 0;
	clr R2
	sts _volume1R,R2
L1078:
	.dbline 3153
; 	
; 	if ((mix_channelsC_Rdata & 0x04) != 0)
	lds R2,_mix_channelsC_Rdata
	sbrs R2,2
	rjmp L1079
	.dbline 3154
; 	   volume2R = mix_gainC_R[1];
	lds R2,_mix_gainC_R+1
	sts _volume2R,R2
	xjmp L1080
L1079:
	.dbline 3156
; 	else
; 	   volume2R = 0;
	clr R2
	sts _volume2R,R2
L1080:
	.dbline 3158
; 	
; 	if ((mix_channelsC_Rdata & 0x10) != 0)
	lds R2,_mix_channelsC_Rdata
	sbrs R2,4
	rjmp L1082
	.dbline 3159
; 	   volume3R = mix_gainC_R[2];
	lds R2,_mix_gainC_R+2
	sts _volume3R,R2
	xjmp L1083
L1082:
	.dbline 3161
; 	else
; 	   volume3R = 0;
	clr R2
	sts _volume3R,R2
L1083:
	.dbline 3163
; 	   
; 	if ((mix_channelsC_Rdata & 0x40) != 0)
	lds R2,_mix_channelsC_Rdata
	sbrs R2,6
	rjmp L1085
	.dbline 3164
; 	   volume4R = mix_gainC_R[3];
	lds R2,_mix_gainC_R+3
	sts _volume4R,R2
	xjmp L1086
L1085:
	.dbline 3166
; 	else
; 	   volume4R = 0;
	clr R2
	sts _volume4R,R2
L1086:
	.dbline 3168
; 	   
; 	if ((mix_channelsC_Rdata & 0x01) != 0)
	lds R2,_mix_channelsC_Rdata
	sbrs R2,0
	rjmp L1088
	.dbline 3169
; 	   volume5R = mix_gainC_R[4];
	lds R2,_mix_gainC_R+4
	sts _volume5R,R2
	xjmp L1089
L1088:
	.dbline 3171
; 	else
; 	   volume5R = 0;
	clr R2
	sts _volume5R,R2
L1089:
	.dbline 3173
; 	   
; 	if ((mix_channelsC_Rdata & 0x08) != 0)
	lds R2,_mix_channelsC_Rdata
	sbrs R2,3
	rjmp L1091
	.dbline 3174
; 	   volume6R = mix_gainC_R[5];
	lds R2,_mix_gainC_R+5
	sts _volume6R,R2
	xjmp L1092
L1091:
	.dbline 3176
; 	else
; 	   volume6R = 0;
	clr R2
	sts _volume6R,R2
L1092:
	.dbline 3178
; 	   
; 	if ((mix_channelsC_Rdata & 0x20) != 0)
	lds R2,_mix_channelsC_Rdata
	sbrs R2,5
	rjmp L1094
	.dbline 3179
; 	   volume7R = mix_gainC_R[6];
	lds R2,_mix_gainC_R+6
	sts _volume7R,R2
	xjmp L1095
L1094:
	.dbline 3181
; 	else
; 	   volume7R = 0;
	clr R2
	sts _volume7R,R2
L1095:
	.dbline 3183
; 	   
; 	if ((mix_channelsC_Rdata & 0x80) != 0)
	lds R2,_mix_channelsC_Rdata
	sbrs R2,7
	rjmp L1097
	.dbline 3184
; 	   volume8R = mix_gainC_R[7];
	lds R2,_mix_gainC_R+7
	sts _volume8R,R2
	xjmp L1098
L1097:
	.dbline 3186
; 	else
; 	   volume8R = 0;
	clr R2
	sts _volume8R,R2
L1098:
	.dbline 3188
; 	
; 	volume9R = 0;
	clr R2
	sts _volume9R,R2
	.dbline 3189
; 	volume10R = 0;
	sts _volume10R,R2
	.dbline 3190
; 	}
	xjmp L945
L1052:
	.dbline 3191
;   else if (audio_monitor == chD){
	lds R24,_audio_monitor
	cpi R24,68
	breq X30
	xjmp L945
X30:
	.dbline 3191
	.dbline 3192
;  	if ((mix_channelsD_Ldata & 0x02) != 0)
	lds R2,_mix_channelsD_Ldata
	sbrs R2,1
	rjmp L1102
	.dbline 3193
; 	   volume1L = mix_gainD[0];
	lds R2,_mix_gainD
	sts _volume1L,R2
	xjmp L1103
L1102:
	.dbline 3195
; 	else
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
L1103:
	.dbline 3197
; 	
; 	if ((mix_channelsD_Ldata & 0x04) != 0)
	lds R2,_mix_channelsD_Ldata
	sbrs R2,2
	rjmp L1104
	.dbline 3198
; 	   volume2L = mix_gainD[1];
	lds R2,_mix_gainD+1
	sts _volume2L,R2
	xjmp L1105
L1104:
	.dbline 3200
; 	else
; 	   volume2L = 0;
	clr R2
	sts _volume2L,R2
L1105:
	.dbline 3202
; 	
; 	if ((mix_channelsD_Ldata & 0x10) != 0)
	lds R2,_mix_channelsD_Ldata
	sbrs R2,4
	rjmp L1107
	.dbline 3203
; 	   volume3L = mix_gainD[2];
	lds R2,_mix_gainD+2
	sts _volume3L,R2
	xjmp L1108
L1107:
	.dbline 3205
; 	else
; 	   volume3L = 0;
	clr R2
	sts _volume3L,R2
L1108:
	.dbline 3207
; 	   
; 	if ((mix_channelsD_Ldata & 0x40) != 0)
	lds R2,_mix_channelsD_Ldata
	sbrs R2,6
	rjmp L1110
	.dbline 3208
; 	   volume4L = mix_gainD[3];
	lds R2,_mix_gainD+3
	sts _volume4L,R2
	xjmp L1111
L1110:
	.dbline 3210
; 	else
; 	   volume4L = 0;
	clr R2
	sts _volume4L,R2
L1111:
	.dbline 3212
; 	   
; 	if ((mix_channelsD_Ldata & 0x01) != 0)
	lds R2,_mix_channelsD_Ldata
	sbrs R2,0
	rjmp L1113
	.dbline 3213
; 	   volume5L = mix_gainD[4];
	lds R2,_mix_gainD+4
	sts _volume5L,R2
	xjmp L1114
L1113:
	.dbline 3215
; 	else
; 	   volume5L = 0;
	clr R2
	sts _volume5L,R2
L1114:
	.dbline 3217
; 	   
; 	if ((mix_channelsD_Ldata & 0x08) != 0)
	lds R2,_mix_channelsD_Ldata
	sbrs R2,3
	rjmp L1116
	.dbline 3218
; 	   volume6L = mix_gainD[5];
	lds R2,_mix_gainD+5
	sts _volume6L,R2
	xjmp L1117
L1116:
	.dbline 3220
; 	else
; 	   volume6L = 0;
	clr R2
	sts _volume6L,R2
L1117:
	.dbline 3222
; 	   
; 	if ((mix_channelsD_Ldata & 0x20) != 0)
	lds R2,_mix_channelsD_Ldata
	sbrs R2,5
	rjmp L1119
	.dbline 3223
; 	   volume7L = mix_gainD[6];
	lds R2,_mix_gainD+6
	sts _volume7L,R2
	xjmp L1120
L1119:
	.dbline 3225
; 	else
; 	   volume7L = 0;
	clr R2
	sts _volume7L,R2
L1120:
	.dbline 3227
; 	   
; 	if ((mix_channelsD_Ldata & 0x80) != 0)
	lds R2,_mix_channelsD_Ldata
	sbrs R2,7
	rjmp L1122
	.dbline 3228
; 	   volume8L = mix_gainD[7];
	lds R2,_mix_gainD+7
	sts _volume8L,R2
	xjmp L1123
L1122:
	.dbline 3230
; 	else
; 	   volume8L = 0;
	clr R2
	sts _volume8L,R2
L1123:
	.dbline 3232
; 	
; 	volume9L = 0;
	clr R2
	sts _volume9L,R2
	.dbline 3233
; 	volume10L = 0;
	sts _volume10L,R2
	.dbline 3235
; 	
; 	if ((mix_channelsD_Rdata & 0x02) != 0)
	lds R2,_mix_channelsD_Rdata
	sbrs R2,1
	rjmp L1125
	.dbline 3236
; 	   volume1R = mix_gainD_R[0];
	lds R2,_mix_gainD_R
	sts _volume1R,R2
	xjmp L1126
L1125:
	.dbline 3238
; 	else
; 	   volume1R = 0;
	clr R2
	sts _volume1R,R2
L1126:
	.dbline 3240
; 	
; 	if ((mix_channelsD_Rdata & 0x04) != 0)
	lds R2,_mix_channelsD_Rdata
	sbrs R2,2
	rjmp L1127
	.dbline 3241
; 	   volume2R = mix_gainD_R[1];
	lds R2,_mix_gainD_R+1
	sts _volume2R,R2
	xjmp L1128
L1127:
	.dbline 3243
; 	else
; 	   volume2R = 0;
	clr R2
	sts _volume2R,R2
L1128:
	.dbline 3245
; 	
; 	if ((mix_channelsD_Rdata & 0x10) != 0)
	lds R2,_mix_channelsD_Rdata
	sbrs R2,4
	rjmp L1130
	.dbline 3246
; 	   volume3R = mix_gainD_R[2];
	lds R2,_mix_gainD_R+2
	sts _volume3R,R2
	xjmp L1131
L1130:
	.dbline 3248
; 	else
; 	   volume3R = 0;
	clr R2
	sts _volume3R,R2
L1131:
	.dbline 3250
; 	   
; 	if ((mix_channelsD_Rdata & 0x40) != 0)
	lds R2,_mix_channelsD_Rdata
	sbrs R2,6
	rjmp L1133
	.dbline 3251
; 	   volume4R = mix_gainD_R[3];
	lds R2,_mix_gainD_R+3
	sts _volume4R,R2
	xjmp L1134
L1133:
	.dbline 3253
; 	else
; 	   volume4R = 0;
	clr R2
	sts _volume4R,R2
L1134:
	.dbline 3255
; 	   
; 	if ((mix_channelsD_Rdata & 0x01) != 0)
	lds R2,_mix_channelsD_Rdata
	sbrs R2,0
	rjmp L1136
	.dbline 3256
; 	   volume5R = mix_gainD_R[4];
	lds R2,_mix_gainD_R+4
	sts _volume5R,R2
	xjmp L1137
L1136:
	.dbline 3258
; 	else
; 	   volume5R = 0;
	clr R2
	sts _volume5R,R2
L1137:
	.dbline 3260
; 	   
; 	if ((mix_channelsD_Rdata & 0x08) != 0)
	lds R2,_mix_channelsD_Rdata
	sbrs R2,3
	rjmp L1139
	.dbline 3261
; 	   volume6R = mix_gainD_R[5];
	lds R2,_mix_gainD_R+5
	sts _volume6R,R2
	xjmp L1140
L1139:
	.dbline 3263
; 	else
; 	   volume6R = 0;
	clr R2
	sts _volume6R,R2
L1140:
	.dbline 3265
; 	   
; 	if ((mix_channelsD_Rdata & 0x20) != 0)
	lds R2,_mix_channelsD_Rdata
	sbrs R2,5
	rjmp L1142
	.dbline 3266
; 	   volume7R = mix_gainD_R[6];
	lds R2,_mix_gainD_R+6
	sts _volume7R,R2
	xjmp L1143
L1142:
	.dbline 3268
; 	else
; 	   volume7R = 0;
	clr R2
	sts _volume7R,R2
L1143:
	.dbline 3270
; 	   
; 	if ((mix_channelsD_Rdata & 0x80) != 0)
	lds R2,_mix_channelsD_Rdata
	sbrs R2,7
	rjmp L1145
	.dbline 3271
; 	   volume8R = mix_gainD_R[7];
	lds R2,_mix_gainD_R+7
	sts _volume8R,R2
	xjmp L1146
L1145:
	.dbline 3273
; 	else
; 	   volume8R = 0;
	clr R2
	sts _volume8R,R2
L1146:
	.dbline 3275
; 	
; 	volume9R = 0;
	clr R2
	sts _volume9R,R2
	.dbline 3276
; 	volume10R = 0;
	sts _volume10R,R2
	.dbline 3277
; 	}
	.dbline 3278
;    }
	xjmp L945
L944:
	.dbline 3280
;    
;  else{
	.dbline 3281
;    mode2volume = volume_level;
	lds R2,_volume_level
	sts _mode2volume,R2
	.dbline 3283
;    
;    if (audio_monitor == 0){		 //LoRo
	lds R2,_audio_monitor
	tst R2
	breq X31
	xjmp L1148
X31:
	.dbline 3283
	.dbline 3284
;  	if ((mode == MODE4) && (input != NO4)){
	lds R24,_mode
	cpi R24,4
	breq X32
	xjmp L1150
X32:
	lds R24,_input
	cpi R24,52
	brne X33
	xjmp L1150
X33:
	.dbline 3284
	.dbline 3285
; 	   mode_select = MODE4;
	ldi R24,4
	sts _mode_select,R24
	.dbline 3286
; 	   mode2volume = volume_level;
	lds R2,_volume_level
	sts _mode2volume,R2
	.dbline 3287
; 	   if ((mix_channelsA_Ldata & 0x02) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,1
	rjmp L1152
	.dbline 3288
; 	   	  volume1L = mix_gainA[0];
	lds R2,_mix_gainA
	sts _volume1L,R2
	xjmp L1153
L1152:
	.dbline 3290
; 	   else
; 	   	  volume1L = 0;
	clr R2
	sts _volume1L,R2
L1153:
	.dbline 3292
; 	
; 	   if ((mix_channelsA_Ldata & 0x04) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,2
	rjmp L1154
	.dbline 3293
; 	   	  volume2L = mix_gainA[1];
	lds R2,_mix_gainA+1
	sts _volume2L,R2
	xjmp L1155
L1154:
	.dbline 3295
; 	   else
; 	   	  volume2L = 0;
	clr R2
	sts _volume2L,R2
L1155:
	.dbline 3297
; 	
; 	   if ((mix_channelsA_Ldata & 0x10) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,4
	rjmp L1157
	.dbline 3298
; 	   	  volume3L = mix_gainA[2];
	lds R2,_mix_gainA+2
	sts _volume3L,R2
	xjmp L1158
L1157:
	.dbline 3300
; 	   else
; 	   	  volume3L = 0;
	clr R2
	sts _volume3L,R2
L1158:
	.dbline 3302
; 	   
; 	   if ((mix_channelsA_Ldata & 0x40) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,6
	rjmp L1160
	.dbline 3303
; 	   	  volume4L = mix_gainA[3];
	lds R2,_mix_gainA+3
	sts _volume4L,R2
	xjmp L1161
L1160:
	.dbline 3305
; 	   else
; 	   	  volume4L = 0;
	clr R2
	sts _volume4L,R2
L1161:
	.dbline 3307
; 	   
; 	   if ((mix_channelsA_Ldata & 0x01) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,0
	rjmp L1163
	.dbline 3308
; 	   	  volume5L = mix_gainA[4];
	lds R2,_mix_gainA+4
	sts _volume5L,R2
	xjmp L1164
L1163:
	.dbline 3310
; 	   else
; 	   	  volume5L = 0;
	clr R2
	sts _volume5L,R2
L1164:
	.dbline 3312
; 	   
; 	   if ((mix_channelsA_Ldata & 0x08) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,3
	rjmp L1166
	.dbline 3313
; 	   	  volume6L = mix_gainA[5];
	lds R2,_mix_gainA+5
	sts _volume6L,R2
	xjmp L1167
L1166:
	.dbline 3315
; 	   else
; 	      volume6L = 0;
	clr R2
	sts _volume6L,R2
L1167:
	.dbline 3317
; 	   
; 	   if ((mix_channelsA_Ldata & 0x20) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,5
	rjmp L1169
	.dbline 3318
; 	   	  volume7L = mix_gainA[6];
	lds R2,_mix_gainA+6
	sts _volume7L,R2
	xjmp L1170
L1169:
	.dbline 3320
; 	   else
; 	   	  volume7L = 0;
	clr R2
	sts _volume7L,R2
L1170:
	.dbline 3322
; 	   
; 	   if ((mix_channelsA_Ldata & 0x80) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,7
	rjmp L1172
	.dbline 3323
; 	   	  volume8L = mix_gainA[7];
	lds R2,_mix_gainA+7
	sts _volume8L,R2
	xjmp L1173
L1172:
	.dbline 3325
; 	   else
; 	   	  volume8L = 0;
	clr R2
	sts _volume8L,R2
L1173:
	.dbline 3327
; 	   
; 	   volume9L = 0;
	clr R2
	sts _volume9L,R2
	.dbline 3328
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3330
; 	
; 	   if ((mix_channelsA_Rdata & 0x02) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,1
	rjmp L1175
	.dbline 3331
; 	   	  volume1R = mix_gainA_R[0];
	lds R2,_mix_gainA_R
	sts _volume1R,R2
	xjmp L1176
L1175:
	.dbline 3333
; 	   else
; 	   	  volume1R = 0;
	clr R2
	sts _volume1R,R2
L1176:
	.dbline 3335
; 	
; 	   if ((mix_channelsA_Rdata & 0x04) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,2
	rjmp L1177
	.dbline 3336
; 	   	  volume2R = mix_gainA_R[1];
	lds R2,_mix_gainA_R+1
	sts _volume2R,R2
	xjmp L1178
L1177:
	.dbline 3338
; 	   else
; 	   	  volume2R = 0;
	clr R2
	sts _volume2R,R2
L1178:
	.dbline 3340
; 	
; 	   if ((mix_channelsA_Rdata & 0x10) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,4
	rjmp L1180
	.dbline 3341
; 	   	  volume3R = mix_gainA_R[2];
	lds R2,_mix_gainA_R+2
	sts _volume3R,R2
	xjmp L1181
L1180:
	.dbline 3343
; 	   else
; 	   	  volume3R = 0;
	clr R2
	sts _volume3R,R2
L1181:
	.dbline 3345
; 	   
; 	   if ((mix_channelsA_Rdata & 0x40) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,6
	rjmp L1183
	.dbline 3346
; 	   	  volume4R = mix_gainA_R[3];
	lds R2,_mix_gainA_R+3
	sts _volume4R,R2
	xjmp L1184
L1183:
	.dbline 3348
; 	   else
; 	   	  volume4R = 0;
	clr R2
	sts _volume4R,R2
L1184:
	.dbline 3350
; 	   
; 	   if ((mix_channelsA_Rdata & 0x01) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,0
	rjmp L1186
	.dbline 3351
; 	   	  volume5R = mix_gainA_R[4];
	lds R2,_mix_gainA_R+4
	sts _volume5R,R2
	xjmp L1187
L1186:
	.dbline 3353
; 	   else
; 	   	  volume5R = 0;
	clr R2
	sts _volume5R,R2
L1187:
	.dbline 3355
; 	   
; 	   if ((mix_channelsA_Rdata & 0x08) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,3
	rjmp L1189
	.dbline 3356
; 	   	  volume6R = mix_gainA_R[5];
	lds R2,_mix_gainA_R+5
	sts _volume6R,R2
	xjmp L1190
L1189:
	.dbline 3358
; 	   else
; 	   	  volume6R = 0;
	clr R2
	sts _volume6R,R2
L1190:
	.dbline 3360
; 	   
; 	   if ((mix_channelsA_Rdata & 0x20) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,5
	rjmp L1192
	.dbline 3361
; 	   	  volume7R = mix_gainA_R[6];
	lds R2,_mix_gainA_R+6
	sts _volume7R,R2
	xjmp L1193
L1192:
	.dbline 3363
; 	   else
; 	   	  volume7R = 0;
	clr R2
	sts _volume7R,R2
L1193:
	.dbline 3365
; 	   
; 	   if ((mix_channelsA_Rdata & 0x80) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,7
	rjmp L1195
	.dbline 3366
; 	   	  volume8R = mix_gainA_R[7];
	lds R2,_mix_gainA_R+7
	sts _volume8R,R2
	xjmp L1196
L1195:
	.dbline 3368
; 	   else
; 	   	  volume8R = 0;
	clr R2
	sts _volume8R,R2
L1196:
	.dbline 3370
; 	   
; 	   volume9R = 0;
	clr R2
	sts _volume9R,R2
	.dbline 3371
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3373
; 	   
; 	   monitor_individual_channels = NO;
	sts _monitor_individual_channels,R2
	.dbline 3374
; 	   }
	xjmp L1149
L1150:
	.dbline 3376
; 	
; 	else if ((mode == MODE4) && (input == NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1198
	lds R24,_input
	cpi R24,52
	brne L1198
	.dbline 3376
	.dbline 3377
; 	   mode_select = MODE4;
	ldi R24,4
	sts _mode_select,R24
	.dbline 3378
; 	   mode2volume = volume_level;
	lds R2,_volume_level
	sts _mode2volume,R2
	.dbline 3380
; 	   
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3381
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3382
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3383
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3384
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3385
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3386
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3387
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3388
; 	   volume9L = volume_level;
	lds R2,_volume_level
	sts _volume9L,R2
	.dbline 3389
; 	   volume10L = 0;
	clr R2
	sts _volume10L,R2
	.dbline 3391
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3392
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3393
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3394
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3395
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3396
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3397
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3398
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3399
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3400
; 	   volume10R = volume_level;
	lds R2,_volume_level
	sts _volume10R,R2
	.dbline 3402
; 	
; 	   monitor_individual_channels = NO;
	clr R2
	sts _monitor_individual_channels,R2
	.dbline 3403
; 	   }
	xjmp L1149
L1198:
	.dbline 3405
; 	
; 	else if ((mode == MODE5) && (input_type < SET2_ANALOG) && (input == NO1)){
	lds R24,_mode
	cpi R24,5
	brne L1200
	lds R24,_input_type
	cpi R24,15
	brsh L1200
	lds R24,_input
	cpi R24,49
	brne L1200
	.dbline 3405
	.dbline 3406
; 	   mode2volume = volume_level;
	lds R2,_volume_level
	sts _mode2volume,R2
	.dbline 3408
; 	   
; 	   volume1L = volume_level;
	sts _volume1L,R2
	.dbline 3409
; 	   volume2L = 0;
	clr R2
	sts _volume2L,R2
	.dbline 3410
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3411
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3412
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3413
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3414
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3415
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3416
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3417
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3419
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3420
; 	   volume2R = volume_level;
	lds R2,_volume_level
	sts _volume2R,R2
	.dbline 3421
; 	   volume3R = 0;
	clr R2
	sts _volume3R,R2
	.dbline 3422
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3423
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3424
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3425
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3426
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3427
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3428
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3430
; 	
; 	   monitor_individual_channels = NO;
	sts _monitor_individual_channels,R2
	.dbline 3431
; 	   }
	xjmp L1149
L1200:
	.dbline 3433
; 	
; 	else if ((mode == MODE5) && (input_type < SET2_ANALOG) && (input == NO2)){
	lds R24,_mode
	cpi R24,5
	brne L1202
	lds R24,_input_type
	cpi R24,15
	brsh L1202
	lds R24,_input
	cpi R24,50
	brne L1202
	.dbline 3433
	.dbline 3434
; 	   mode2volume = volume_level;
	lds R2,_volume_level
	sts _mode2volume,R2
	.dbline 3436
; 	   
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3437
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3438
; 	   volume3L = volume_level;
	lds R2,_volume_level
	sts _volume3L,R2
	.dbline 3439
; 	   volume4L = 0;
	clr R2
	sts _volume4L,R2
	.dbline 3440
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3441
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3442
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3443
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3444
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3445
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3447
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3448
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3449
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3450
; 	   volume4R = volume_level;
	lds R2,_volume_level
	sts _volume4R,R2
	.dbline 3451
; 	   volume5R = 0;
	clr R2
	sts _volume5R,R2
	.dbline 3452
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3453
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3454
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3455
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3456
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3458
; 	
; 	   monitor_individual_channels = NO;
	sts _monitor_individual_channels,R2
	.dbline 3459
; 	   }
	xjmp L1149
L1202:
	.dbline 3461
; 	
; 	else if ((mode == MODE5) && (input_type < SET2_ANALOG) && (input == NO3)){
	lds R24,_mode
	cpi R24,5
	brne L1204
	lds R24,_input_type
	cpi R24,15
	brsh L1204
	lds R24,_input
	cpi R24,51
	brne L1204
	.dbline 3461
	.dbline 3462
; 	   mode2volume = volume_level;
	lds R2,_volume_level
	sts _mode2volume,R2
	.dbline 3464
; 	   
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3465
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3466
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3467
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3468
; 	   volume5L = volume_level;
	lds R2,_volume_level
	sts _volume5L,R2
	.dbline 3469
; 	   volume6L = 0;
	clr R2
	sts _volume6L,R2
	.dbline 3470
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3471
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3472
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3473
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3475
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3476
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3477
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3478
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3479
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3480
; 	   volume6R = volume_level;
	lds R2,_volume_level
	sts _volume6R,R2
	.dbline 3481
; 	   volume7R = 0;
	clr R2
	sts _volume7R,R2
	.dbline 3482
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3483
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3484
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3486
; 	
; 	   monitor_individual_channels = NO;
	sts _monitor_individual_channels,R2
	.dbline 3487
; 	   }
	xjmp L1149
L1204:
	.dbline 3489
; 	
; 	else if ((mode == MODE5) && (input_type < SET2_ANALOG) && (input == NO4)){
	lds R24,_mode
	cpi R24,5
	brne L1206
	lds R24,_input_type
	cpi R24,15
	brsh L1206
	lds R24,_input
	cpi R24,52
	brne L1206
	.dbline 3489
	.dbline 3490
; 	   mode2volume = volume_level;
	lds R2,_volume_level
	sts _mode2volume,R2
	.dbline 3492
; 	   
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3493
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3494
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3495
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3496
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3497
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3498
; 	   volume7L = volume_level;
	lds R2,_volume_level
	sts _volume7L,R2
	.dbline 3499
; 	   volume8L = 0;
	clr R2
	sts _volume8L,R2
	.dbline 3500
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3501
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3503
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3504
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3505
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3506
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3507
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3508
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3509
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3510
; 	   volume8R = volume_level;
	lds R2,_volume_level
	sts _volume8R,R2
	.dbline 3511
; 	   volume9R = 0;
	clr R2
	sts _volume9R,R2
	.dbline 3512
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3514
; 	
; 	   monitor_individual_channels = NO;
	sts _monitor_individual_channels,R2
	.dbline 3515
; 	   }
	xjmp L1149
L1206:
	.dbline 3517
; 	
; 	else if (mode == MODE6){
	lds R24,_mode
	cpi R24,6
	brne L1208
	.dbline 3517
	.dbline 3518
; 	   volume1L = volume_level;
	lds R2,_volume_level
	sts _volume1L,R2
	.dbline 3519
; 	   volume2L = 0;
	clr R2
	sts _volume2L,R2
	.dbline 3520
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3521
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3522
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3523
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3524
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3525
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3526
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3527
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3529
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3530
; 	   volume2R = volume_level;
	lds R2,_volume_level
	sts _volume2R,R2
	.dbline 3531
; 	   volume3R = 0;
	clr R2
	sts _volume3R,R2
	.dbline 3532
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3533
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3534
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3535
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3536
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3537
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3538
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3540
; 	
; 	   monitor_individual_channels = NO;
	sts _monitor_individual_channels,R2
	.dbline 3541
; 	   }
	xjmp L1149
L1208:
	.dbline 3544
; 	
; 	   
; 	else{
	.dbline 3545
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3546
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3547
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3548
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3549
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3550
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3551
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3552
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3553
; 	   volume9L = volume_level;
	lds R2,_volume_level
	sts _volume9L,R2
	.dbline 3554
; 	   volume10L = 0;
	clr R2
	sts _volume10L,R2
	.dbline 3556
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3557
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3558
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3559
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3560
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3561
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3562
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3563
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3564
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3565
; 	   volume10R = volume_level;
	lds R2,_volume_level
	sts _volume10R,R2
	.dbline 3567
; 	
; 	   monitor_individual_channels = NO;
	clr R2
	sts _monitor_individual_channels,R2
	.dbline 3568
; 	   }
	.dbline 3569
; 	}
	xjmp L1149
L1148:
	.dbline 3571
; 	
;   else if (audio_monitor == chA){
	lds R24,_audio_monitor
	cpi R24,65
	breq X34
	xjmp L1210
X34:
	.dbline 3571
	.dbline 3572
;   	if ((mode == MODE1) || (mode == MODE4) || (mode == MODE5) || (mode == MODE6))
	lds R24,_mode
	cpi R24,1
	breq L1216
	cpi R24,4
	breq L1216
	cpi R24,5
	breq L1216
	cpi R24,6
	brne L1212
L1216:
	.dbline 3573
; 	   monitor_individual_channels = YES;  // MONITOR INDIVIDUAL CHANNELS FROM PRESETS 
	ldi R24,1
	sts _monitor_individual_channels,R24
L1212:
	.dbline 3576
; 	   							   	 	   // THROUGH MONITOR OUTS. TURN OFF AES OUTS
; 										   
;  	if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	breq X35
	xjmp L1217
X35:
	.dbline 3576
	.dbline 3577
; 	   if ((mode == MODE4) && (input != NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1219
	lds R24,_input
	cpi R24,52
	breq L1219
	.dbline 3577
	.dbline 3578
; 	   	  if ((mix_channelsA_Ldata & 0x02) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,1
	rjmp L1221
	.dbline 3579
; 	   	  	 volume1L = mix_gainA[0];
	lds R2,_mix_gainA
	sts _volume1L,R2
	xjmp L1222
L1221:
	.dbline 3581
; 	   	  else
; 	   	  	 volume1L = 0;
	clr R2
	sts _volume1L,R2
L1222:
	.dbline 3583
; 	
; 	   	  if ((mix_channelsA_Rdata & 0x04) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,2
	rjmp L1223
	.dbline 3584
; 	   	     volume2R = mix_gainA_R[1];
	lds R2,_mix_gainA_R+1
	sts _volume2R,R2
	xjmp L1220
L1223:
	.dbline 3586
; 	      else
; 	   	  	 volume2R = 0;
	clr R2
	sts _volume2R,R2
	.dbline 3587
; 		  }
	xjmp L1220
L1219:
	.dbline 3589
; 	   
; 	   else if ((mode == MODE4) && (input == NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1226
	lds R24,_input
	cpi R24,52
	brne L1226
	.dbline 3589
	.dbline 3590
; 	   	  volume1L = ext_volume_level;
	lds R2,_ext_volume_level
	sts _volume1L,R2
	.dbline 3591
; 	   	  volume2R = ext_volume_level;
	sts _volume2R,R2
	.dbline 3592
; 	      }
	xjmp L1227
L1226:
	.dbline 3594
; 		  
; 	   else{
	.dbline 3595
; 	   	  volume1L = volume_level;
	lds R2,_volume_level
	sts _volume1L,R2
	.dbline 3596
; 	   	  volume2R = volume_level;
	sts _volume2R,R2
	.dbline 3597
; 	      }
L1227:
L1220:
	.dbline 3599
; 	   
; 	   volume2L = 0;
	clr R2
	sts _volume2L,R2
	.dbline 3600
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3601
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3602
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3603
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3604
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3605
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3606
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3607
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3609
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3610
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3611
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3612
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3613
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3614
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3615
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3616
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3617
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3618
; 	   }
	xjmp L1211
L1217:
	.dbline 3620
; 	
; 	else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X36
	xjmp L1228
X36:
	.dbline 3620
	.dbline 3621
; 	   if ((mode == MODE4) && (input != NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1230
	lds R24,_input
	cpi R24,52
	breq L1230
	.dbline 3621
	.dbline 3622
; 	   	  if ((mix_channelsA_Ldata & 0x02) != 0){
	lds R2,_mix_channelsA_Ldata
	sbrs R2,1
	rjmp L1232
	.dbline 3622
	.dbline 3623
; 	   	  	 volume1L = mix_gainA[0];
	lds R2,_mix_gainA
	sts _volume1L,R2
	.dbline 3624
; 			 volume1R = mix_gainA[0];
	sts _volume1R,R2
	.dbline 3625
; 			 }
	xjmp L1233
L1232:
	.dbline 3626
; 	   	  else{
	.dbline 3627
; 	   	  	 volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3628
; 			 volume1R = 0;
	sts _volume1R,R2
	.dbline 3629
; 			 }
L1233:
	.dbline 3631
; 			 
; 	   	  if ((mix_channelsA_Rdata & 0x04) != 0){
	lds R2,_mix_channelsA_Rdata
	sbrs R2,2
	rjmp L1234
	.dbline 3631
	.dbline 3632
; 	   	     volume2R = mix_gainA_R[1];
	lds R2,_mix_gainA_R+1
	sts _volume2R,R2
	.dbline 3633
; 			 volume2L = mix_gainA_R[1];
	sts _volume2L,R2
	.dbline 3634
; 			 }
	xjmp L1231
L1234:
	.dbline 3635
; 	      else{
	.dbline 3636
; 	   	  	 volume2R = 0;
	clr R2
	sts _volume2R,R2
	.dbline 3637
; 			 volume2L = 0;
	sts _volume2L,R2
	.dbline 3638
; 			 }
	.dbline 3639
; 		  }
	xjmp L1231
L1230:
	.dbline 3641
; 	   
; 	   else if ((mode == MODE4) && (input == NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1238
	lds R24,_input
	cpi R24,52
	brne L1238
	.dbline 3641
	.dbline 3642
; 	   	  if (ext_volume_level < 6){
	lds R24,_ext_volume_level
	cpi R24,6
	brsh L1240
	.dbline 3642
	.dbline 3643
; 	   	  	 volume1L = ext_volume_level;
	mov R2,R24
	sts _volume1L,R2
	.dbline 3644
; 	   	  	 volume2L = ext_volume_level;
	sts _volume2L,R2
	.dbline 3645
; 		  	 }
	xjmp L1241
L1240:
	.dbline 3646
; 	   	  else{
	.dbline 3647
; 	   	  	 volume1L = ext_volume_level - 6;
	lds R24,_ext_volume_level
	subi R24,6
	sts _volume1L,R24
	.dbline 3648
; 	   	  	 volume2L = ext_volume_level - 6;
	lds R24,_ext_volume_level
	subi R24,6
	sts _volume2L,R24
	.dbline 3649
; 		  	 }
L1241:
	.dbline 3651
; 	      
; 		  if (ext_volume_level < 6){
	lds R24,_ext_volume_level
	cpi R24,6
	brsh L1242
	.dbline 3651
	.dbline 3652
; 	   	  	 volume1R = ext_volume_level;
	mov R2,R24
	sts _volume1R,R2
	.dbline 3653
; 	   	  	 volume2R = ext_volume_level;
	sts _volume2R,R2
	.dbline 3654
; 		  	 }
	xjmp L1239
L1242:
	.dbline 3656
; 	   
; 	      else{
	.dbline 3657
; 	   	  	 volume1R = ext_volume_level - 6;
	lds R24,_ext_volume_level
	subi R24,6
	sts _volume1R,R24
	.dbline 3658
; 	   	  	 volume2R = ext_volume_level - 6;
	lds R24,_ext_volume_level
	subi R24,6
	sts _volume2R,R24
	.dbline 3659
; 		  	 }
	.dbline 3660
; 		  }
	xjmp L1239
L1238:
	.dbline 3662
; 		
; 	   else{
	.dbline 3663
; 	   	  if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L1244
	.dbline 3663
	.dbline 3664
; 	   	  	 volume1L = volume_level;
	mov R2,R24
	sts _volume1L,R2
	.dbline 3665
; 	   	  	 volume2L = volume_level;
	sts _volume2L,R2
	.dbline 3666
; 		  	 }
	xjmp L1245
L1244:
	.dbline 3667
; 	   	  else{
	.dbline 3668
; 	   	  	 volume1L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume1L,R24
	.dbline 3669
; 	   	  	 volume2L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume2L,R24
	.dbline 3670
; 		  	 }
L1245:
	.dbline 3672
; 	      
; 		  if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L1246
	.dbline 3672
	.dbline 3673
; 	   	  	 volume1R = volume_level;
	mov R2,R24
	sts _volume1R,R2
	.dbline 3674
; 	   	  	 volume2R = volume_level;
	sts _volume2R,R2
	.dbline 3675
; 		  	 }
	xjmp L1247
L1246:
	.dbline 3677
; 	   
; 	      else{
	.dbline 3678
; 	   	  	 volume1R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume1R,R24
	.dbline 3679
; 	   	  	 volume2R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume2R,R24
	.dbline 3680
; 		  	 }
L1247:
	.dbline 3681
; 		}
L1239:
L1231:
	.dbline 3683
; 		  
; 	   volume3L = 0;
	clr R2
	sts _volume3L,R2
	.dbline 3684
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3685
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3686
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3687
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3688
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3689
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3690
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3692
; 	     
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3693
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3694
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3695
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3696
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3697
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3698
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3699
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3700
; 	   }
	xjmp L1211
L1228:
	.dbline 3702
; 	
; 	else if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	breq X37
	xjmp L1248
X37:
	.dbline 3702
	.dbline 3703
; 	   if ((mode == MODE4) && (input != NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1250
	lds R24,_input
	cpi R24,52
	breq L1250
	.dbline 3703
	.dbline 3704
; 	   	  if ((mix_channelsA_Ldata & 0x02) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,1
	rjmp L1252
	.dbline 3705
; 	   	  	 volume1L = mix_gainA[0];
	lds R2,_mix_gainA
	sts _volume1L,R2
	xjmp L1253
L1252:
	.dbline 3707
; 	   	  else
; 	   	  	 volume1L = 0;
	clr R2
	sts _volume1L,R2
L1253:
	.dbline 3709
; 	
; 	   	  if ((mix_channelsA_Rdata & 0x04) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,2
	rjmp L1254
	.dbline 3710
; 	   	  	 volume1R = mix_gainA_R[1];
	lds R2,_mix_gainA_R+1
	sts _volume1R,R2
	xjmp L1251
L1254:
	.dbline 3712
; 	      else
; 	   	  	 volume1R = 0;
	clr R2
	sts _volume1R,R2
	.dbline 3713
; 	   }
	xjmp L1251
L1250:
	.dbline 3715
; 	   
; 	   else if ((mode == MODE4) && (input == NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1257
	lds R24,_input
	cpi R24,52
	brne L1257
	.dbline 3715
	.dbline 3716
; 	     volume1L = ext_volume_level;
	lds R2,_ext_volume_level
	sts _volume1L,R2
	.dbline 3717
; 	   	 volume1R = ext_volume_level;
	sts _volume1R,R2
	.dbline 3718
; 	   	 }
	xjmp L1258
L1257:
	.dbline 3719
; 	   else{
	.dbline 3720
; 	     volume1L = volume_level;
	lds R2,_volume_level
	sts _volume1L,R2
	.dbline 3721
; 	   	 volume1R = volume_level;
	sts _volume1R,R2
	.dbline 3722
; 	   	 }
L1258:
L1251:
	.dbline 3724
; 		 
; 	   volume2L = 0;
	clr R2
	sts _volume2L,R2
	.dbline 3725
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3726
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3727
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3728
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3729
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3730
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3731
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3732
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3734
; 	
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3735
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3736
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3737
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3738
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3739
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3740
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3741
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3742
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3743
; 	   }
	xjmp L1211
L1248:
	.dbline 3744
; 	else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	breq X38
	xjmp L1211
X38:
	.dbline 3744
	.dbline 3745
; 	   if ((mode == MODE4) && (input != NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1261
	lds R24,_input
	cpi R24,52
	breq L1261
	.dbline 3745
	.dbline 3746
; 	   	  if ((mix_channelsA_Ldata & 0x02) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,1
	rjmp L1263
	.dbline 3747
; 	   	  	 volume2L = mix_gainA[0];
	lds R2,_mix_gainA
	sts _volume2L,R2
	xjmp L1264
L1263:
	.dbline 3749
; 	   	  else
; 	   	  	 volume2L = 0;
	clr R2
	sts _volume2L,R2
L1264:
	.dbline 3751
; 	
; 	   	  if ((mix_channelsA_Rdata & 0x04) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,2
	rjmp L1265
	.dbline 3752
; 	   	  	 volume2R = mix_gainA_R[1];
	lds R2,_mix_gainA_R+1
	sts _volume2R,R2
	xjmp L1262
L1265:
	.dbline 3754
; 	      else
; 	   	  	 volume2R = 0;
	clr R2
	sts _volume2R,R2
	.dbline 3755
; 		}
	xjmp L1262
L1261:
	.dbline 3757
; 	   
; 	   else if ((mode == MODE4) && (input == NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1268
	lds R24,_input
	cpi R24,52
	brne L1268
	.dbline 3757
	.dbline 3758
; 	      volume2L = ext_volume_level;
	lds R2,_ext_volume_level
	sts _volume2L,R2
	.dbline 3759
; 	      volume2R = ext_volume_level;
	sts _volume2R,R2
	.dbline 3760
; 	      }
	xjmp L1269
L1268:
	.dbline 3761
; 	   else{
	.dbline 3762
; 	   	  volume2L = volume_level;
	lds R2,_volume_level
	sts _volume2L,R2
	.dbline 3763
; 	      volume2R = volume_level;
	sts _volume2R,R2
	.dbline 3764
; 	      }
L1269:
L1262:
	.dbline 3766
; 	   
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3767
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3768
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3769
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3770
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3771
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3772
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3773
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3774
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3776
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3777
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3778
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3779
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3780
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3781
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3782
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3783
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3784
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3785
; 	   }
	.dbline 3786
; 	 }
	xjmp L1211
L1210:
	.dbline 3788
; 	
;   else if (audio_monitor == chB){
	lds R24,_audio_monitor
	cpi R24,66
	breq X39
	xjmp L1270
X39:
	.dbline 3788
	.dbline 3789
;  	if ((mode == MODE1) || (mode == MODE4) || (mode == MODE5) || (mode == MODE6))
	lds R24,_mode
	cpi R24,1
	breq L1276
	cpi R24,4
	breq L1276
	cpi R24,5
	breq L1276
	cpi R24,6
	brne L1272
L1276:
	.dbline 3790
; 	   monitor_individual_channels = YES;  // MONITOR INDIVIDUAL CHANNELS FROM PRESETS 
	ldi R24,1
	sts _monitor_individual_channels,R24
L1272:
	.dbline 3793
; 	   							   	 	   // THROUGH MONITOR OUTS. TURN OFF AES OUTS
; 	
; 	if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	breq X40
	xjmp L1277
X40:
	.dbline 3793
	.dbline 3794
; 	   if ((mode == MODE4) && (input != NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1279
	lds R24,_input
	cpi R24,52
	breq L1279
	.dbline 3794
	.dbline 3795
; 	   	  if ((mix_channelsA_Ldata & 0x10) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,4
	rjmp L1281
	.dbline 3796
; 	   	  	 volume3L = mix_gainA[2];
	lds R2,_mix_gainA+2
	sts _volume3L,R2
	xjmp L1282
L1281:
	.dbline 3798
; 	   	  else
; 	   	  	 volume3L = 0;
	clr R2
	sts _volume3L,R2
L1282:
	.dbline 3800
; 	
; 	   	  if ((mix_channelsA_Rdata & 0x40) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,6
	rjmp L1284
	.dbline 3801
; 	   	     volume4R = mix_gainA_R[3];
	lds R2,_mix_gainA_R+3
	sts _volume4R,R2
	xjmp L1280
L1284:
	.dbline 3803
; 	      else
; 	   	  	 volume4R = 0;
	clr R2
	sts _volume4R,R2
	.dbline 3804
; 		  }
	xjmp L1280
L1279:
	.dbline 3805
; 	   else if ((mode == MODE4) && (input == NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1287
	lds R24,_input
	cpi R24,52
	brne L1287
	.dbline 3805
	.dbline 3806
; 	     volume3L = ext_volume_level;
	lds R2,_ext_volume_level
	sts _volume3L,R2
	.dbline 3807
; 	     volume4R = ext_volume_level;
	sts _volume4R,R2
	.dbline 3808
; 	     }
	xjmp L1288
L1287:
	.dbline 3809
; 	   else{
	.dbline 3810
; 	     volume3L = volume_level;
	lds R2,_volume_level
	sts _volume3L,R2
	.dbline 3811
; 	     volume4R = volume_level;
	sts _volume4R,R2
	.dbline 3812
; 	     }
L1288:
L1280:
	.dbline 3814
; 		 
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3815
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3816
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3817
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3818
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3819
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3820
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3821
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3822
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3824
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3825
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3826
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3827
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3828
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3829
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3830
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3831
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3832
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3833
; 	   }
	xjmp L1271
L1277:
	.dbline 3834
; 	else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X41
	xjmp L1289
X41:
	.dbline 3834
	.dbline 3835
; 	   if ((mode == MODE4) && (input != NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1291
	lds R24,_input
	cpi R24,52
	breq L1291
	.dbline 3835
	.dbline 3836
; 	   	  if ((mix_channelsA_Ldata & 0x10) != 0){
	lds R2,_mix_channelsA_Ldata
	sbrs R2,4
	rjmp L1293
	.dbline 3836
	.dbline 3837
; 	   	  	 volume3L = mix_gainA[2];
	lds R2,_mix_gainA+2
	sts _volume3L,R2
	.dbline 3838
; 			 volume3R = mix_gainA[2];
	sts _volume3R,R2
	.dbline 3839
; 			 }
	xjmp L1294
L1293:
	.dbline 3840
; 	   	  else{
	.dbline 3841
; 	   	  	 volume3L = 0;
	clr R2
	sts _volume3L,R2
	.dbline 3842
; 			 volume3R = 0;
	sts _volume3R,R2
	.dbline 3843
; 			 }
L1294:
	.dbline 3845
; 			 
; 	   	  if ((mix_channelsA_Rdata & 0x40) != 0){
	lds R2,_mix_channelsA_Rdata
	sbrs R2,6
	rjmp L1297
	.dbline 3845
	.dbline 3846
; 	   	     volume4R = mix_gainA_R[3];
	lds R2,_mix_gainA_R+3
	sts _volume4R,R2
	.dbline 3847
; 			 volume4L = mix_gainA_R[3];
	sts _volume4L,R2
	.dbline 3848
; 			 }
	xjmp L1292
L1297:
	.dbline 3849
; 	      else{
	.dbline 3850
; 	   	  	 volume4R = 0;
	clr R2
	sts _volume4R,R2
	.dbline 3851
; 			 volume4L = 0;
	sts _volume4L,R2
	.dbline 3852
; 			 }
	.dbline 3853
; 		  }
	xjmp L1292
L1291:
	.dbline 3855
; 	   
; 	   else if ((mode == MODE4) && (input == NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1301
	lds R24,_input
	cpi R24,52
	brne L1301
	.dbline 3855
	.dbline 3856
; 	     if (ext_volume_level < 6){
	lds R24,_ext_volume_level
	cpi R24,6
	brsh L1303
	.dbline 3856
	.dbline 3857
; 	   	  	volume3L = ext_volume_level;
	mov R2,R24
	sts _volume3L,R2
	.dbline 3858
; 	   	  	volume4L = ext_volume_level;
	sts _volume4L,R2
	.dbline 3859
; 		  	}
	xjmp L1304
L1303:
	.dbline 3860
; 	     else{
	.dbline 3861
; 	   	  	volume3L = ext_volume_level - 6;
	lds R24,_ext_volume_level
	subi R24,6
	sts _volume3L,R24
	.dbline 3862
; 	   	  	volume4L = ext_volume_level - 6;
	lds R24,_ext_volume_level
	subi R24,6
	sts _volume4L,R24
	.dbline 3863
; 		  	}       
L1304:
	.dbline 3864
; 	     if (ext_volume_level < 6){
	lds R24,_ext_volume_level
	cpi R24,6
	brsh L1305
	.dbline 3864
	.dbline 3865
; 	   	    volume3R = ext_volume_level;
	mov R2,R24
	sts _volume3R,R2
	.dbline 3866
; 	   	  	volume4R = ext_volume_level;
	sts _volume4R,R2
	.dbline 3867
; 		  	}
	xjmp L1302
L1305:
	.dbline 3868
; 	     else{
	.dbline 3869
; 	   	    volume3R = ext_volume_level - 6;
	lds R24,_ext_volume_level
	subi R24,6
	sts _volume3R,R24
	.dbline 3870
; 	   	  	volume4R = ext_volume_level - 6;
	lds R24,_ext_volume_level
	subi R24,6
	sts _volume4R,R24
	.dbline 3871
; 		  	}
	.dbline 3872
; 	     }
	xjmp L1302
L1301:
	.dbline 3873
; 	   else{
	.dbline 3874
; 	     if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L1307
	.dbline 3874
	.dbline 3875
; 	   	  volume3L = volume_level;
	mov R2,R24
	sts _volume3L,R2
	.dbline 3876
; 	   	  volume4L = volume_level;
	sts _volume4L,R2
	.dbline 3877
; 		  }
	xjmp L1308
L1307:
	.dbline 3878
; 	   else{
	.dbline 3879
; 	   	  volume3L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume3L,R24
	.dbline 3880
; 	   	  volume4L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume4L,R24
	.dbline 3881
; 		  }       
L1308:
	.dbline 3882
; 	   if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L1309
	.dbline 3882
	.dbline 3883
; 	   	  volume3R = volume_level;
	mov R2,R24
	sts _volume3R,R2
	.dbline 3884
; 	   	  volume4R = volume_level;
	sts _volume4R,R2
	.dbline 3885
; 		  }
	xjmp L1310
L1309:
	.dbline 3886
; 	   else{
	.dbline 3887
; 	   	  volume3R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume3R,R24
	.dbline 3888
; 	   	  volume4R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume4R,R24
	.dbline 3889
; 		  }
L1310:
	.dbline 3890
; 	   }
L1302:
L1292:
	.dbline 3892
; 	   
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3893
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3894
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3895
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3896
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3897
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3898
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3899
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3901
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3902
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3903
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3904
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3905
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3906
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3907
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3908
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3909
; 	   }
	xjmp L1271
L1289:
	.dbline 3910
; 	else if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	breq X42
	xjmp L1311
X42:
	.dbline 3910
	.dbline 3911
; 	   if ((mode == MODE4) && (input != NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1313
	lds R24,_input
	cpi R24,52
	breq L1313
	.dbline 3911
	.dbline 3912
; 	   	  if ((mix_channelsA_Ldata & 0x10) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,4
	rjmp L1315
	.dbline 3913
; 	   	  	 volume3L = mix_gainA[2];
	lds R2,_mix_gainA+2
	sts _volume3L,R2
	xjmp L1316
L1315:
	.dbline 3915
; 	   	  else
; 	   	  	 volume3L = 0;
	clr R2
	sts _volume3L,R2
L1316:
	.dbline 3917
; 	
; 	   	  if ((mix_channelsA_Rdata & 0x40) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,6
	rjmp L1318
	.dbline 3918
; 	   	  	 volume3R = mix_gainA_R[3];
	lds R2,_mix_gainA_R+3
	sts _volume3R,R2
	xjmp L1314
L1318:
	.dbline 3920
; 	      else
; 	   	  	 volume3R = 0;
	clr R2
	sts _volume3R,R2
	.dbline 3921
; 	   }
	xjmp L1314
L1313:
	.dbline 3922
; 	   else if ((mode == MODE4) && (input == NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1321
	lds R24,_input
	cpi R24,52
	brne L1321
	.dbline 3922
	.dbline 3923
; 	     volume3L = ext_volume_level;
	lds R2,_ext_volume_level
	sts _volume3L,R2
	.dbline 3924
; 	     volume3R = ext_volume_level;
	sts _volume3R,R2
	.dbline 3925
; 	     }
	xjmp L1322
L1321:
	.dbline 3926
; 	   else{
	.dbline 3927
; 	     volume3L = volume_level;
	lds R2,_volume_level
	sts _volume3L,R2
	.dbline 3928
; 	     volume3R = volume_level;
	sts _volume3R,R2
	.dbline 3929
; 	     }
L1322:
L1314:
	.dbline 3931
; 		 
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3932
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3933
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3934
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3935
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3936
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3937
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3938
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3939
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3941
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3942
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3943
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3944
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3945
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3946
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3947
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3948
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3949
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3950
; 	   }
	xjmp L1271
L1311:
	.dbline 3951
; 	else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	breq X43
	xjmp L1271
X43:
	.dbline 3951
	.dbline 3952
; 	   if ((mode == MODE4) && (input != NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1325
	lds R24,_input
	cpi R24,52
	breq L1325
	.dbline 3952
	.dbline 3953
; 	   	  if ((mix_channelsA_Ldata & 0x10) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,4
	rjmp L1327
	.dbline 3954
; 	   	  	 volume4L = mix_gainA[2];
	lds R2,_mix_gainA+2
	sts _volume4L,R2
	xjmp L1328
L1327:
	.dbline 3956
; 	   	  else
; 	   	  	 volume4L = 0;
	clr R2
	sts _volume4L,R2
L1328:
	.dbline 3958
; 	
; 	   	  if ((mix_channelsA_Rdata & 0x40) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,6
	rjmp L1330
	.dbline 3959
; 	   	  	 volume4R = mix_gainA_R[3];
	lds R2,_mix_gainA_R+3
	sts _volume4R,R2
	xjmp L1326
L1330:
	.dbline 3961
; 	      else
; 	   	  	 volume4R = 0;
	clr R2
	sts _volume4R,R2
	.dbline 3962
; 		}
	xjmp L1326
L1325:
	.dbline 3963
; 		else if ((mode == MODE4) && (input == NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1333
	lds R24,_input
	cpi R24,52
	brne L1333
	.dbline 3963
	.dbline 3964
; 	      volume4L = ext_volume_level;
	lds R2,_ext_volume_level
	sts _volume4L,R2
	.dbline 3965
; 	      volume4R = ext_volume_level;
	sts _volume4R,R2
	.dbline 3966
; 	      }
	xjmp L1334
L1333:
	.dbline 3967
; 		else{
	.dbline 3968
; 		  volume4L = volume_level;
	lds R2,_volume_level
	sts _volume4L,R2
	.dbline 3969
; 	      volume4R = volume_level;
	sts _volume4R,R2
	.dbline 3970
; 	      }
L1334:
L1326:
	.dbline 3972
; 		  
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3973
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3974
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3975
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3976
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3977
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3978
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3979
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3980
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3982
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3983
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3984
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3985
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3986
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3987
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3988
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3989
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3990
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3991
; 	   }
	.dbline 3992
; 	}
	xjmp L1271
L1270:
	.dbline 3993
;   else if (audio_monitor == chC){
	lds R24,_audio_monitor
	cpi R24,67
	breq X44
	xjmp L1335
X44:
	.dbline 3993
	.dbline 3994
;  	if ((mode == MODE1) || (mode == MODE4) || (mode == MODE5) || (mode == MODE6))
	lds R24,_mode
	cpi R24,1
	breq L1341
	cpi R24,4
	breq L1341
	cpi R24,5
	breq L1341
	cpi R24,6
	brne L1337
L1341:
	.dbline 3995
; 	   monitor_individual_channels = YES;  // MONITOR INDIVIDUAL CHANNELS FROM PRESETS 
	ldi R24,1
	sts _monitor_individual_channels,R24
L1337:
	.dbline 3998
; 	   							   	 	   // THROUGH MONITOR OUTS. TURN OFF AES OUTS
; 	
; 	if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	breq X45
	xjmp L1342
X45:
	.dbline 3998
	.dbline 3999
; 	   if ((mode == MODE4) && (input != NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1344
	lds R24,_input
	cpi R24,52
	breq L1344
	.dbline 3999
	.dbline 4000
; 	   	  if ((mix_channelsA_Ldata & 0x01) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,0
	rjmp L1346
	.dbline 4001
; 	   	  	 volume5L = mix_gainA[4];
	lds R2,_mix_gainA+4
	sts _volume5L,R2
	xjmp L1347
L1346:
	.dbline 4003
; 	   	  else
; 	   	  	 volume5L = 0;
	clr R2
	sts _volume5L,R2
L1347:
	.dbline 4005
; 	
; 	   	  if ((mix_channelsA_Rdata & 0x08) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,3
	rjmp L1349
	.dbline 4006
; 	   	     volume6R = mix_gainA_R[5];
	lds R2,_mix_gainA_R+5
	sts _volume6R,R2
	xjmp L1345
L1349:
	.dbline 4008
; 	      else
; 	   	  	 volume6R = 0;
	clr R2
	sts _volume6R,R2
	.dbline 4009
; 		  }
	xjmp L1345
L1344:
	.dbline 4010
; 	   else if ((mode == MODE4) && (input == NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1352
	lds R24,_input
	cpi R24,52
	brne L1352
	.dbline 4010
	.dbline 4011
; 	      volume5L = ext_volume_level;
	lds R2,_ext_volume_level
	sts _volume5L,R2
	.dbline 4012
; 	      volume6R = ext_volume_level;
	sts _volume6R,R2
	.dbline 4013
; 	      }
	xjmp L1353
L1352:
	.dbline 4014
; 	   else{
	.dbline 4015
; 	   	  volume5L = volume_level;
	lds R2,_volume_level
	sts _volume5L,R2
	.dbline 4016
; 	      volume6R = volume_level;
	sts _volume6R,R2
	.dbline 4017
; 	      }
L1353:
L1345:
	.dbline 4019
; 		  
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 4020
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 4021
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 4022
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 4023
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 4024
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 4025
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 4026
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 4027
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 4029
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 4030
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 4031
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 4032
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 4033
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 4034
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 4035
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 4036
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 4037
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 4038
; 	   }
	xjmp L1336
L1342:
	.dbline 4039
; 	else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X46
	xjmp L1354
X46:
	.dbline 4039
	.dbline 4040
; 	   if ((mode == MODE4) && (input != NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1356
	lds R24,_input
	cpi R24,52
	breq L1356
	.dbline 4040
	.dbline 4041
; 	   	  if ((mix_channelsA_Ldata & 0x01) != 0){
	lds R2,_mix_channelsA_Ldata
	sbrs R2,0
	rjmp L1358
	.dbline 4041
	.dbline 4042
; 	   	  	 volume5L = mix_gainA[2];
	lds R2,_mix_gainA+2
	sts _volume5L,R2
	.dbline 4043
; 			 volume6R = mix_gainA[2];
	sts _volume6R,R2
	.dbline 4044
; 			 }
	xjmp L1359
L1358:
	.dbline 4045
; 	   	  else{
	.dbline 4046
; 	   	  	 volume5L = 0;
	clr R2
	sts _volume5L,R2
	.dbline 4047
; 			 volume6R = 0;
	sts _volume6R,R2
	.dbline 4048
; 			 }
L1359:
	.dbline 4050
; 			 
; 	   	  if ((mix_channelsA_Rdata & 0x08) != 0){
	lds R2,_mix_channelsA_Rdata
	sbrs R2,3
	rjmp L1362
	.dbline 4050
	.dbline 4051
; 	   	     volume5R = mix_gainA_R[3];
	lds R2,_mix_gainA_R+3
	sts _volume5R,R2
	.dbline 4052
; 			 volume6L = mix_gainA_R[3];
	sts _volume6L,R2
	.dbline 4053
; 			 }
	xjmp L1357
L1362:
	.dbline 4054
; 	      else{
	.dbline 4055
; 	   	  	 volume5R = 0;
	clr R2
	sts _volume5R,R2
	.dbline 4056
; 			 volume6L = 0;
	sts _volume6L,R2
	.dbline 4057
; 			 }
	.dbline 4058
; 		  }
	xjmp L1357
L1356:
	.dbline 4059
; 	   else if ((mode == MODE4) && (input == NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1366
	lds R24,_input
	cpi R24,52
	brne L1366
	.dbline 4059
	.dbline 4060
; 	     if (ext_volume_level < 6){
	lds R24,_ext_volume_level
	cpi R24,6
	brsh L1368
	.dbline 4060
	.dbline 4061
; 	   	    volume5L = ext_volume_level;
	mov R2,R24
	sts _volume5L,R2
	.dbline 4062
; 	   	  	volume6L = ext_volume_level;
	sts _volume6L,R2
	.dbline 4063
; 		  	}
	xjmp L1369
L1368:
	.dbline 4064
; 	     else{
	.dbline 4065
; 	   	    volume5L = ext_volume_level - 6;
	lds R24,_ext_volume_level
	subi R24,6
	sts _volume5L,R24
	.dbline 4066
; 	   	  	volume6L = ext_volume_level - 6;
	lds R24,_ext_volume_level
	subi R24,6
	sts _volume6L,R24
	.dbline 4067
; 		  	}
L1369:
	.dbline 4068
; 	     if (ext_volume_level < 6){
	lds R24,_ext_volume_level
	cpi R24,6
	brsh L1370
	.dbline 4068
	.dbline 4069
; 	   	    volume5R = ext_volume_level;
	mov R2,R24
	sts _volume5R,R2
	.dbline 4070
; 	   	  	volume6R = ext_volume_level;
	sts _volume6R,R2
	.dbline 4071
; 		  	}
	xjmp L1367
L1370:
	.dbline 4072
; 	     else{
	.dbline 4073
; 	        volume5R = ext_volume_level - 6;
	lds R24,_ext_volume_level
	subi R24,6
	sts _volume5R,R24
	.dbline 4074
; 	   	  	volume6R = ext_volume_level - 6;
	lds R24,_ext_volume_level
	subi R24,6
	sts _volume6R,R24
	.dbline 4075
; 		    }
	.dbline 4076
; 	     }
	xjmp L1367
L1366:
	.dbline 4078
; 		 
; 	   else{
	.dbline 4079
; 	     if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L1372
	.dbline 4079
	.dbline 4080
; 	   	    volume5L = volume_level;
	mov R2,R24
	sts _volume5L,R2
	.dbline 4081
; 	   	  	volume6L = volume_level;
	sts _volume6L,R2
	.dbline 4082
; 		  	}
	xjmp L1373
L1372:
	.dbline 4083
; 	     else{
	.dbline 4084
; 	   	    volume5L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume5L,R24
	.dbline 4085
; 	   	  	volume6L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume6L,R24
	.dbline 4086
; 		  	}
L1373:
	.dbline 4087
; 	     if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L1374
	.dbline 4087
	.dbline 4088
; 	   	    volume5R = volume_level;
	mov R2,R24
	sts _volume5R,R2
	.dbline 4089
; 	   	  	volume6R = volume_level;
	sts _volume6R,R2
	.dbline 4090
; 		  	}
	xjmp L1375
L1374:
	.dbline 4091
; 	     else{
	.dbline 4092
; 	        volume5R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume5R,R24
	.dbline 4093
; 	   	  	volume6R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume6R,R24
	.dbline 4094
; 		    }
L1375:
	.dbline 4095
; 	     }
L1367:
L1357:
	.dbline 4097
; 		 
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 4098
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 4099
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 4100
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 4101
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 4102
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 4103
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 4104
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 4106
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 4107
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 4108
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 4109
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 4110
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 4111
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 4112
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 4113
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 4114
; 	   }
	xjmp L1336
L1354:
	.dbline 4115
; 	else if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	breq X47
	xjmp L1376
X47:
	.dbline 4115
	.dbline 4116
; 	   if ((mode == MODE4) && (input != NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1378
	lds R24,_input
	cpi R24,52
	breq L1378
	.dbline 4116
	.dbline 4117
; 	   	  if ((mix_channelsA_Ldata & 0x01) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,0
	rjmp L1380
	.dbline 4118
; 	   	  	 volume5L = mix_gainA[4];
	lds R2,_mix_gainA+4
	sts _volume5L,R2
	xjmp L1381
L1380:
	.dbline 4120
; 	   	  else
; 	   	  	 volume5L = 0;
	clr R2
	sts _volume5L,R2
L1381:
	.dbline 4122
; 	
; 	   	  if ((mix_channelsA_Rdata & 0x08) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,3
	rjmp L1383
	.dbline 4123
; 	   	  	 volume5R = mix_gainA_R[5];
	lds R2,_mix_gainA_R+5
	sts _volume5R,R2
	xjmp L1379
L1383:
	.dbline 4125
; 	      else
; 	   	  	 volume5R = 0;
	clr R2
	sts _volume5R,R2
	.dbline 4126
; 	   }
	xjmp L1379
L1378:
	.dbline 4127
; 	   else if ((mode == MODE4) && (input == NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1386
	lds R24,_input
	cpi R24,52
	brne L1386
	.dbline 4127
	.dbline 4128
; 	     volume5L = ext_volume_level;
	lds R2,_ext_volume_level
	sts _volume5L,R2
	.dbline 4129
; 	     volume5R = ext_volume_level;
	sts _volume5R,R2
	.dbline 4130
; 	   	 }
	xjmp L1387
L1386:
	.dbline 4131
; 	   else{
	.dbline 4132
; 	     volume5L = volume_level;
	lds R2,_volume_level
	sts _volume5L,R2
	.dbline 4133
; 	     volume5R = volume_level;
	sts _volume5R,R2
	.dbline 4134
; 	   	 }
L1387:
L1379:
	.dbline 4136
; 		 
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 4137
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 4138
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 4139
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 4140
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 4141
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 4142
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 4143
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 4144
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 4146
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 4147
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 4148
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 4149
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 4150
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 4151
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 4152
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 4153
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 4154
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 4155
; 	   }
	xjmp L1336
L1376:
	.dbline 4156
; 	else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	breq X48
	xjmp L1336
X48:
	.dbline 4156
	.dbline 4157
; 	   if ((mode == MODE4) && (input != NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1390
	lds R24,_input
	cpi R24,52
	breq L1390
	.dbline 4157
	.dbline 4158
; 	   	  if ((mix_channelsA_Ldata & 0x01) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,0
	rjmp L1392
	.dbline 4159
; 	   	  	 volume6L = mix_gainA[4];
	lds R2,_mix_gainA+4
	sts _volume6L,R2
	xjmp L1393
L1392:
	.dbline 4161
; 	   	  else
; 	   	  	 volume6L = 0;
	clr R2
	sts _volume6L,R2
L1393:
	.dbline 4163
; 	
; 	   	  if ((mix_channelsA_Rdata & 0x08) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,3
	rjmp L1395
	.dbline 4164
; 	   	  	 volume6R = mix_gainA_R[5];
	lds R2,_mix_gainA_R+5
	sts _volume6R,R2
	xjmp L1391
L1395:
	.dbline 4166
; 	      else
; 	   	  	 volume6R = 0;
	clr R2
	sts _volume6R,R2
	.dbline 4167
; 		}
	xjmp L1391
L1390:
	.dbline 4168
; 	   else if ((mode == MODE4) && (input == NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1398
	lds R24,_input
	cpi R24,52
	brne L1398
	.dbline 4168
	.dbline 4169
; 	     volume6L = ext_volume_level;
	lds R2,_ext_volume_level
	sts _volume6L,R2
	.dbline 4170
; 	     volume6R = ext_volume_level;
	sts _volume6R,R2
	.dbline 4171
; 	   	 }
	xjmp L1399
L1398:
	.dbline 4172
; 	   else{
	.dbline 4173
; 	     volume6L = volume_level;
	lds R2,_volume_level
	sts _volume6L,R2
	.dbline 4174
; 	     volume6R = volume_level;
	sts _volume6R,R2
	.dbline 4175
; 	   	 }
L1399:
L1391:
	.dbline 4177
; 		 
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 4178
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 4179
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 4180
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 4181
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 4182
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 4183
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 4184
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 4185
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 4187
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 4188
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 4189
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 4190
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 4191
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 4192
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 4193
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 4194
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 4195
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 4196
; 	   }
	.dbline 4197
;     }
	xjmp L1336
L1335:
	.dbline 4198
;   else if (audio_monitor == chD){
	lds R24,_audio_monitor
	cpi R24,68
	breq X49
	xjmp L1400
X49:
	.dbline 4198
	.dbline 4199
;  	if ((mode == MODE1) || (mode == MODE4) || (mode == MODE5) || (mode == MODE6))
	lds R24,_mode
	cpi R24,1
	breq L1406
	cpi R24,4
	breq L1406
	cpi R24,5
	breq L1406
	cpi R24,6
	brne L1402
L1406:
	.dbline 4200
; 	   monitor_individual_channels = YES;  // MONITOR INDIVIDUAL CHANNELS FROM PRESETS 
	ldi R24,1
	sts _monitor_individual_channels,R24
L1402:
	.dbline 4203
; 	   							   	 	   // THROUGH MONITOR OUTS. TURN OFF AES OUTS
; 	
; 	if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L1407
	.dbline 4203
	.dbline 4204
; 	   if ((mode == MODE4) && (input == NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1409
	lds R24,_input
	cpi R24,52
	brne L1409
	.dbline 4204
	.dbline 4205
; 	     volume7L = ext_volume_level;
	lds R2,_ext_volume_level
	sts _volume7L,R2
	.dbline 4206
; 	     volume8R = ext_volume_level;
	sts _volume8R,R2
	.dbline 4207
; 	     }
	xjmp L1410
L1409:
	.dbline 4208
; 	   else{
	.dbline 4209
; 	     volume7L = volume_level;
	lds R2,_volume_level
	sts _volume7L,R2
	.dbline 4210
; 	     volume8R = volume_level;
	sts _volume8R,R2
	.dbline 4211
; 	   	 }
L1410:
	.dbline 4213
; 		 
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 4214
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 4215
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 4216
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 4217
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 4218
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 4219
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 4220
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 4221
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 4223
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 4224
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 4225
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 4226
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 4227
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 4228
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 4229
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 4230
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 4231
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 4232
; 	   }
	xjmp L1408
L1407:
	.dbline 4233
; 	else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X50
	xjmp L1411
X50:
	.dbline 4233
	.dbline 4234
; 	   if ((mode == MODE4) && (input == NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1413
	lds R24,_input
	cpi R24,52
	brne L1413
	.dbline 4234
	.dbline 4235
; 	     if (ext_volume_level < 6){
	lds R24,_ext_volume_level
	cpi R24,6
	brsh L1415
	.dbline 4235
	.dbline 4236
; 	   	  	volume7L = ext_volume_level;
	mov R2,R24
	sts _volume7L,R2
	.dbline 4237
; 	   	  	volume8L = ext_volume_level;
	sts _volume8L,R2
	.dbline 4238
; 		  	}
	xjmp L1416
L1415:
	.dbline 4239
; 	     else{
	.dbline 4240
; 	   	    volume7L = ext_volume_level - 6;
	lds R24,_ext_volume_level
	subi R24,6
	sts _volume7L,R24
	.dbline 4241
; 	   	  	volume8L = ext_volume_level - 6;
	lds R24,_ext_volume_level
	subi R24,6
	sts _volume8L,R24
	.dbline 4242
; 		    }
L1416:
	.dbline 4243
; 	     if (ext_volume_level < 6){
	lds R24,_ext_volume_level
	cpi R24,6
	brsh L1417
	.dbline 4243
	.dbline 4244
; 	   	  	volume7R = ext_volume_level;
	mov R2,R24
	sts _volume7R,R2
	.dbline 4245
; 	   	  	volume8R = ext_volume_level;
	sts _volume8R,R2
	.dbline 4246
; 		  	}
	xjmp L1414
L1417:
	.dbline 4247
; 	     else{
	.dbline 4248
; 	   	  	volume7R = ext_volume_level - 6;
	lds R24,_ext_volume_level
	subi R24,6
	sts _volume7R,R24
	.dbline 4249
; 	   	  	volume8R = ext_volume_level - 6;
	lds R24,_ext_volume_level
	subi R24,6
	sts _volume8R,R24
	.dbline 4250
; 		  	}
	.dbline 4251
; 		 }
	xjmp L1414
L1413:
	.dbline 4252
; 	   else{
	.dbline 4253
; 	      if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L1419
	.dbline 4253
	.dbline 4254
; 	   	  	 volume7L = volume_level;
	mov R2,R24
	sts _volume7L,R2
	.dbline 4255
; 	   	  	 volume8L = volume_level;
	sts _volume8L,R2
	.dbline 4256
; 		  	 }
	xjmp L1420
L1419:
	.dbline 4257
; 	      else{
	.dbline 4258
; 	   	     volume7L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume7L,R24
	.dbline 4259
; 	   	  	 volume8L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume8L,R24
	.dbline 4260
; 		  	 }
L1420:
	.dbline 4261
; 	      if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L1421
	.dbline 4261
	.dbline 4262
; 	   	     volume7R = volume_level;
	mov R2,R24
	sts _volume7R,R2
	.dbline 4263
; 	   	     volume8R = volume_level;
	sts _volume8R,R2
	.dbline 4264
; 		  	 }
	xjmp L1422
L1421:
	.dbline 4265
; 	      else{
	.dbline 4266
; 	   	  	 volume7R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume7R,R24
	.dbline 4267
; 	   	  	 volume8R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume8R,R24
	.dbline 4268
; 		  	 }
L1422:
	.dbline 4269
; 		  }
L1414:
	.dbline 4271
; 	   
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 4272
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 4273
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 4274
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 4275
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 4276
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 4277
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 4278
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 4280
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 4281
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 4282
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 4283
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 4284
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 4285
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 4286
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 4287
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 4288
; 	   }
	xjmp L1412
L1411:
	.dbline 4289
; 	else if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L1423
	.dbline 4289
	.dbline 4290
; 	   if ((mode == MODE4) && (input == NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1425
	lds R24,_input
	cpi R24,52
	brne L1425
	.dbline 4290
	.dbline 4291
; 	   	  volume7L = ext_volume_level;
	lds R2,_ext_volume_level
	sts _volume7L,R2
	.dbline 4292
; 	      volume7R = ext_volume_level;
	sts _volume7R,R2
	.dbline 4293
; 	   	  }
	xjmp L1426
L1425:
	.dbline 4294
; 	  else{
	.dbline 4295
; 	      volume7L = volume_level;
	lds R2,_volume_level
	sts _volume7L,R2
	.dbline 4296
; 	      volume7R = volume_level;
	sts _volume7R,R2
	.dbline 4297
; 	   	  }
L1426:
	.dbline 4299
; 		  	  
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 4300
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 4301
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 4302
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 4303
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 4304
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 4305
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 4306
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 4307
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 4309
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 4310
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 4311
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 4312
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 4313
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 4314
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 4315
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 4316
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 4317
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 4318
; 	   }
	xjmp L1424
L1423:
	.dbline 4319
; 	else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L1427
	.dbline 4319
	.dbline 4320
; 	   if ((mode == MODE4) && (input == NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1429
	lds R24,_input
	cpi R24,52
	brne L1429
	.dbline 4320
	.dbline 4321
; 	     volume8L = ext_volume_level;
	lds R2,_ext_volume_level
	sts _volume8L,R2
	.dbline 4322
; 	     volume8R = ext_volume_level;
	sts _volume8R,R2
	.dbline 4323
; 	   	 }
	xjmp L1430
L1429:
	.dbline 4324
; 	   else{
	.dbline 4325
; 	   	 volume8L = volume_level;
	lds R2,_volume_level
	sts _volume8L,R2
	.dbline 4326
; 	     volume8R = volume_level;
	sts _volume8R,R2
	.dbline 4327
; 	   	 }
L1430:
	.dbline 4329
; 		 
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 4330
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 4331
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 4332
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 4333
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 4334
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 4335
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 4336
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 4337
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 4339
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 4340
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 4341
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 4342
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 4343
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 4344
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 4345
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 4346
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 4347
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 4348
; 	   }
L1427:
L1424:
L1412:
L1408:
	.dbline 4349
; 	 }
L1400:
L1336:
L1271:
L1211:
L1149:
	.dbline 4350
;   }
L945:
	.dbline 4353
; 
;  // calibration setup
;  CALIBRATION_SETUP();
	xcall _CALIBRATION_SETUP
	.dbline 4356
;  
;  // input selector for CAT552
;  if (mode == MODE3){
	lds R24,_mode
	cpi R24,3
	brne L1431
	.dbline 4356
	.dbline 4358
;  	//if (input == NO1)				 
;  		 altera_audio_input = 0x01;
	ldi R24,1
	sts _altera_audio_input,R24
	.dbline 4365
;  	/*else if (input == NO2)
;   		 altera_audio_input = 0x02;
;  	else if (input == NO3)
;  		 altera_audio_input = 0x04;
;  	else if (input == NO4)
;  		 altera_audio_input = 0x08;*/
; 	}
	xjmp L1432
L1431:
	.dbline 4367
	lds R24,_mode
	cpi R24,1
	breq L1435
	cpi R24,5
	brne L1433
	ldi R24,14
	lds R2,_input_type
	cp R24,R2
	brsh L1433
L1435:
	.dbline 4367
;  
;  else if ((mode == MODE1) || ((mode == MODE5) && (input_type > SET1_SDI34))){
	.dbline 4368
;  	if (input == NO1)				 
	lds R24,_input
	cpi R24,49
	brne L1436
	.dbline 4369
;  	   altera_audio_input = 0x01;
	ldi R24,1
	sts _altera_audio_input,R24
	xjmp L1434
L1436:
	.dbline 4370
;  	else if (input == NO2)
	lds R24,_input
	cpi R24,50
	brne L1438
	.dbline 4371
;   	   altera_audio_input = 0x02;
	ldi R24,2
	sts _altera_audio_input,R24
	xjmp L1434
L1438:
	.dbline 4372
;  	else if (input == NO3)
	lds R24,_input
	cpi R24,51
	brne L1440
	.dbline 4373
;  	   altera_audio_input = 0x04;
	ldi R24,4
	sts _altera_audio_input,R24
	xjmp L1434
L1440:
	.dbline 4374
;  	else if (input == NO4)
	lds R24,_input
	cpi R24,52
	brne L1434
	.dbline 4375
;  	   altera_audio_input = 0x08;
	ldi R24,8
	sts _altera_audio_input,R24
	.dbline 4376
; 	}
	xjmp L1434
L1433:
	.dbline 4378
	lds R24,_mode
	cpi R24,2
	breq L1447
	cpi R24,6
	breq L1447
	cpi R24,5
	brne L1444
	lds R24,_input_type
	cpi R24,15
	brsh L1444
L1447:
	.dbline 4378
;  
;  else if ((mode == MODE2) || (mode == MODE6) || ((mode == MODE5) && (input_type < SET2_ANALOG))){
	.dbline 4379
;  	altera_audio_input = 0;
	clr R2
	sts _altera_audio_input,R2
	.dbline 4380
; 	RAW_bitstream_format = 255;
	ldi R24,255
	sts _RAW_bitstream_format,R24
	.dbline 4381
; 	}
	xjmp L1445
L1444:
	.dbline 4383
;   
;   else if (mode == MODE4){
	lds R24,_mode
	cpi R24,4
	brne L1448
	.dbline 4383
	.dbline 4384
; 	mode4_flag |= BIT2;
	lds R24,_mode4_flag
	ori R24,4
	sts _mode4_flag,R24
	.dbline 4385
; 	if (input == NO4){
	lds R24,_input
	cpi R24,52
	brne L1450
	.dbline 4385
	.dbline 4386
;  	   altera_audio_input = 0x08;
	ldi R24,8
	sts _altera_audio_input,R24
	.dbline 4387
; 	   mode4_non_input4_select &= ~BIT3;
	lds R24,_mode4_non_input4_select
	andi R24,247
	sts _mode4_non_input4_select,R24
	.dbline 4388
; 	   }
	xjmp L1451
L1450:
	.dbline 4389
; 	else{
	.dbline 4390
; 	   mode4_non_input4_select |= BIT3;
	lds R24,_mode4_non_input4_select
	ori R24,8
	sts _mode4_non_input4_select,R24
	.dbline 4391
; 	   altera_audio_input = 0;
	clr R2
	sts _altera_audio_input,R2
	.dbline 4392
; 	   RAW_bitstream_format = 255;
	ldi R24,255
	sts _RAW_bitstream_format,R24
	.dbline 4393
; 	   }
L1451:
	.dbline 4394
; 	}
L1448:
L1445:
L1434:
L1432:
	.dbline 4397
;  
;   // SRC bypass mode
;  if (mode == MODE3){
	lds R24,_mode
	cpi R24,3
	brne L1452
	.dbline 4397
	.dbline 4398
;  	bypass4 = 0;
	clr R2
	sts _bypass4,R2
	.dbline 4399
; 	bypass3 = 0;
	sts _bypass3,R2
	.dbline 4400
; 	bypass2 = 0;
	sts _bypass2,R2
	.dbline 4401
; 	bypass1 = 0x10;
	ldi R24,16
	sts _bypass1,R24
	.dbline 4402
; 	}
	xjmp L1453
L1452:
	.dbline 4404
	lds R24,_mode
	cpi R24,2
	breq L1457
	cpi R24,6
	breq L1457
	cpi R24,5
	brne L1454
	lds R24,_input_type
	cpi R24,15
	brsh L1454
L1457:
	.dbline 4404
;  
;  else if ((mode == MODE2) || (mode == MODE6) || ((mode == MODE5) && (input_type < SET2_ANALOG))){
	.dbline 4405
;  	bypass4 = 0;
	clr R2
	sts _bypass4,R2
	.dbline 4406
; 	bypass3 = 0;
	sts _bypass3,R2
	.dbline 4407
; 	bypass2 = 0;
	sts _bypass2,R2
	.dbline 4408
; 	bypass1 = 0;
	sts _bypass1,R2
	.dbline 4409
; 	}
	xjmp L1455
L1454:
	.dbline 4411
	lds R24,_mode
	cpi R24,1
	breq L1460
	cpi R24,5
	brne L1458
	ldi R24,14
	lds R2,_input_type
	cp R24,R2
	brsh L1458
L1460:
	.dbline 4411
;  
;  else if ((mode == MODE1) || ((mode == MODE5) && (input_type > SET1_SDI34))){
	.dbline 4412
;  	bypass4 = 0x80;
	ldi R24,128
	sts _bypass4,R24
	.dbline 4413
; 	bypass3 = 0x40;
	ldi R24,64
	sts _bypass3,R24
	.dbline 4414
; 	bypass2 = 0x20;
	ldi R24,32
	sts _bypass2,R24
	.dbline 4415
; 	bypass1 = 0x10;
	ldi R24,16
	sts _bypass1,R24
	.dbline 4416
; 	}
	xjmp L1459
L1458:
	.dbline 4418
;  
;  else if (mode == MODE4){
	lds R24,_mode
	cpi R24,4
	brne L1461
	.dbline 4418
	.dbline 4419
;  	bypass4 = 0x80;
	ldi R24,128
	sts _bypass4,R24
	.dbline 4420
; 	bypass3 = 0;
	clr R2
	sts _bypass3,R2
	.dbline 4421
; 	bypass2 = 0;
	sts _bypass2,R2
	.dbline 4422
; 	bypass1 = 0;
	sts _bypass1,R2
	.dbline 4423
; 	}
L1461:
L1459:
L1455:
L1453:
	.dbline 4426
; 	
;  // reference selector
;  if ((reference != INTERNAL) && (ref_lock_status == LOCKED))
	lds R2,_reference
	tst R2
	breq L1463
	lds R24,_ref_lock_status
	cpi R24,1
	brne L1463
	.dbline 4427
;     altera_reference_input = RMCK5;		// RMCK = 101
	ldi R24,4
	sts _altera_reference_input,R24
	xjmp L1464
L1463:
	.dbline 4429
;  else
;  	altera_reference_input = RMCK6;		// RMCK = 110
	ldi R24,5
	sts _altera_reference_input,R24
L1464:
	.dbline 4432
; 
; // monitor output selector, either L/R output or Speaker output
;  if (monitor_output == SPEAKER)
	lds R24,_monitor_output
	cpi R24,1
	brne L1465
	.dbline 4433
;  	monitor_select = 0x80;		// allow presets speaker selects to be routed to monitor outputs
	ldi R24,128
	sts _monitor_select,R24
	xjmp L1466
L1465:
	.dbline 4435
;  else
;  	monitor_select = 0;
	clr R2
	sts _monitor_select,R2
L1466:
	.dbline 4437
;  
;  if (mode == MODE1)
	lds R24,_mode
	cpi R24,1
	brne L1467
	.dbline 4438
;  	monitor_select = 0;			// do not allow for the speaker outputs from aes1
	clr R2
	sts _monitor_select,R2
L1467:
	.dbline 4440
; 
;  if (mode == MODE2)
	lds R24,_mode
	cpi R24,2
	brne L1469
	.dbline 4441
;  	monitor_select = 0;			// do not allow for the speaker outputs from aes1
	clr R2
	sts _monitor_select,R2
L1469:
	.dbline 4443
; 
;  if (mode == MODE4)
	lds R24,_mode
	cpi R24,4
	brne L1471
	.dbline 4444
;  	monitor_select = 0;			// do not allow for the speaker outputs from aes1
	clr R2
	sts _monitor_select,R2
L1471:
	.dbline 4446
; 
;  if (mode == MODE5)
	lds R24,_mode
	cpi R24,5
	brne L1473
	.dbline 4447
;  	monitor_select = 0;
	clr R2
	sts _monitor_select,R2
L1473:
	.dbline 4449
;  
;  if (mode == MODE6)
	lds R24,_mode
	cpi R24,6
	brne L1475
	.dbline 4450
;  	monitor_select = 0;			// do not allow for the speaker outputs from aes1
	clr R2
	sts _monitor_select,R2
L1475:
	.dbline 4455
; 		
;  // Pro Logic enabled
;  // in build 2 check if previously in pro logic if not reset 552
;  // when initially in prologic
;  if ((mode == MODE5) && (input_type > SET2_SDI34)){
	lds R24,_mode
	cpi R24,5
	brne L1477
	ldi R24,19
	lds R2,_input_type
	cp R24,R2
	brsh L1477
	.dbline 4455
	.dbline 4456
;  	  PLE = 0;
	clr R2
	sts _PLE,R2
	.dbline 4457
; 	  if (pPLEenable == YES){
	lds R24,_pPLEenable
	cpi R24,1
	brne L1479
	.dbline 4457
	.dbline 4458
; 	   	 PORTE &= ~0x04;	  // reset the DOLBY card
	cbi 0x3,2
	.dbline 4459
; 	   	 wait_us(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_us
	.dbline 4460
; 	   	 PORTE |= 0x04;
	sbi 0x3,2
	.dbline 4461
; 	   	 }
L1479:
	.dbline 4462
; 	  pPLEenable = NO;
	clr R2
	sts _pPLEenable,R2
	.dbline 4464
; 
; 	  monitor_select = 0;			// do not allow for the speaker outputs from aes1
	sts _monitor_select,R2
	.dbline 4465
; 	  }
	xjmp L1478
L1477:
	.dbline 4467
; 
;  else if (PLEenable == YES){  //disable Pro Logic
	lds R24,_PLEenable
	cpi R24,1
	brne L1481
	.dbline 4467
	.dbline 4468
;  	PLE = 0x08;
	ldi R24,8
	sts _PLE,R24
	.dbline 4469
; 	pPLEenable = YES;
	ldi R24,1
	sts _pPLEenable,R24
	.dbline 4470
; 	}
	xjmp L1482
L1481:
	.dbline 4471
;  else{		   	 	 	  //enabled Pro Logic
	.dbline 4472
;  	PLE = 0;
	clr R2
	sts _PLE,R2
	.dbline 4473
; 	if (pPLEenable == YES){
	lds R24,_pPLEenable
	cpi R24,1
	brne L1483
	.dbline 4473
	.dbline 4474
; 	   PORTE &= ~0x04;	  // reset the DOLBY card
	cbi 0x3,2
	.dbline 4475
; 	   wait_us(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_us
	.dbline 4476
; 	   PORTE |= 0x04;
	sbi 0x3,2
	.dbline 4477
; 	   }
L1483:
	.dbline 4479
; 	
;     monitor_select = 0;			// do not allow for the speaker outputs from aes1
	clr R2
	sts _monitor_select,R2
	.dbline 4481
; 	
; 	pPLEenable = NO;
	sts _pPLEenable,R2
	.dbline 4482
; 	}
L1482:
L1478:
	.dbline 4489
;  
;  // Speaker on or off (in build 2 now becomes monitoring ON/OFF)
;  //if (speaker == OFF)
;  	//speakerON = 0;
;  //else
;  	//speakerON = 0x10;
;  if (monitor == OFF)
	lds R2,_monitor
	tst R2
	brne L1485
	.dbline 4490
;  	monitorON = 0;
	clr R2
	sts _monitorON,R2
	xjmp L1486
L1485:
	.dbline 4492
;  else
;  	monitorON = 0x10;
	ldi R24,16
	sts _monitorON,R24
L1486:
	.dbline 4495
; 	
;  // Speaker on or off
;  if (speaker_enabled == NO)
	lds R2,_speaker_enabled
	tst R2
	brne L1487
	.dbline 4496
;  	mute_speaker_flag |= BIT4;
	lds R24,_mute_speaker_flag
	ori R24,16
	sts _mute_speaker_flag,R24
	xjmp L1488
L1487:
	.dbline 4498
;  else
;     mute_speaker_flag &= ~BIT4;
	lds R24,_mute_speaker_flag
	andi R24,239
	sts _mute_speaker_flag,R24
L1488:
	.dbline 4501
; 	
;  // Outputs variable or fixed
;  if (output == FIXED){
	lds R24,_output
	cpi R24,1
	brne L1489
	.dbline 4501
	.dbline 4502
;  	output1 = FIXED_OUTPUT_GAIN;
	ldi R24,61
	sts _output1,R24
	.dbline 4503
; 	output2 = FIXED_OUTPUT_GAIN;
	sts _output2,R24
	.dbline 4504
; 	output3 = FIXED_OUTPUT_GAIN;
	sts _output3,R24
	.dbline 4505
; 	output4 = FIXED_OUTPUT_GAIN;
	sts _output4,R24
	.dbline 4506
; 	}
	xjmp L1490
L1489:
	.dbline 4507
;  else if (output == VARIABLE){
	lds R2,_output
	tst R2
	brne L1491
	.dbline 4507
	.dbline 4508
;  	if (mode != MODE4){
	lds R24,_mode
	cpi R24,4
	breq L1493
	.dbline 4508
	.dbline 4509
; 	   output1 = volume_level;
	lds R2,_volume_level
	sts _output1,R2
	.dbline 4510
;  	   output2 = volume_level;
	sts _output2,R2
	.dbline 4511
;  	   output3 = volume_level;
	sts _output3,R2
	.dbline 4512
;  	   output4 = volume_level;
	sts _output4,R2
	.dbline 4513
; 	   }
	xjmp L1494
L1493:
	.dbline 4514
; 	else{
	.dbline 4515
; 	   output1 = ext_volume_level;
	lds R2,_ext_volume_level
	sts _output1,R2
	.dbline 4516
;  	   output2 = ext_volume_level;
	sts _output2,R2
	.dbline 4517
;  	   output3 = ext_volume_level;
	sts _output3,R2
	.dbline 4518
;  	   output4 = ext_volume_level;
	sts _output4,R2
	.dbline 4519
; 	   }
L1494:
	.dbline 4520
;  	}
L1491:
L1490:
	.dbline 4523
;  
;  // Voice Over enabled
;  if (mode == MODE3){
	lds R24,_mode
	cpi R24,3
	brne L1495
	.dbline 4523
	.dbline 4524
;   	if (voiceover == YES){
	lds R24,_voiceover
	cpi R24,1
	brne L1497
	.dbline 4524
	.dbline 4526
;  	   //VoiceoverEnable = FIXED_OUTPUT_GAIN;
; 	   VoiceoverEnable = output1;
	lds R2,_output1
	sts _VoiceoverEnable,R2
	.dbline 4527
; 	   swap = 0x80;
	ldi R24,128
	sts _swap,R24
	.dbline 4529
; 	   //DimEnable = FIXED_DIM_GAIN;			//-20 right now
; 	   DimEnable = dim;			
	lds R2,_dim
	sts _DimEnable,R2
	.dbline 4530
; 	   }
	xjmp L1496
L1497:
	.dbline 4531
;  	else{		   				//voiceover disable
	.dbline 4532
;  	   VoiceoverEnable = 0;
	clr R2
	sts _VoiceoverEnable,R2
	.dbline 4533
; 	   swap = 0x80;
	ldi R24,128
	sts _swap,R24
	.dbline 4534
; 	   DimEnable = UNITY_DIM_GAIN;
	ldi R24,61
	sts _DimEnable,R24
	.dbline 4535
; 	   }
	.dbline 4536
; 	}
	xjmp L1496
L1495:
	.dbline 4537
;  else{ 			   				//voiceover disable
	.dbline 4538
;  	VoiceoverEnable = 0;
	clr R2
	sts _VoiceoverEnable,R2
	.dbline 4539
; 	swap = 0;
	sts _swap,R2
	.dbline 4540
; 	DimEnable = UNITY_DIM_GAIN;
	ldi R24,61
	sts _DimEnable,R24
	.dbline 4541
; 	}
L1496:
	.dbline 4544
; 	  
;  // dialnorm enabled
;  if (dialnorm_enabled == YES)
	lds R24,_dialnorm_enabled
	cpi R24,1
	brne L1499
	.dbline 4545
;  	dialnorm_settings = (0xFF) & (BIT5);
	ldi R24,32
	sts _dialnorm_settings,R24
	xjmp L1500
L1499:
	.dbline 4547
;  else
;  	 dialnorm_settings = (0xFF) & (BIT7 & BIT6 & BIT5);
	clr R2
	sts _dialnorm_settings,R2
L1500:
	.dbline 4550
	lds R24,_mode
	cpi R24,1
	breq L1503
	cpi R24,5
	breq X51
	xjmp L1501
X51:
	ldi R24,14
	lds R2,_input_type
	cp R24,R2
	brlo X52
	xjmp L1501
X52:
L1503:
	.dbline 4550
; 	 			
;  // source type selector for AES inputs
;  if ((mode == MODE1) || ((mode == MODE5) && (input_type > SET1_SDI34))){
	.dbline 4551
;  	CS8416_write4(0x01,0x14); // send to address 1
	ldi R18,20
	ldi R16,1
	xcall _CS8416_write4
	.dbline 4552
; 	if (monitor_individual_channels == YES){
	lds R24,_monitor_individual_channels
	cpi R24,1
	brne L1504
	.dbline 4552
	.dbline 4553
; 	   monitor_select = 0x80;	// allow presets speaker selects to be routed to monitor outputs
	ldi R24,128
	sts _monitor_select,R24
	.dbline 4554
; 	   output1 = 0;
	clr R2
	sts _output1,R2
	.dbline 4555
;  	   output2 = 0;
	sts _output2,R2
	.dbline 4556
;  	   output3 = 0;
	sts _output3,R2
	.dbline 4557
;  	   output4 = 0;
	sts _output4,R2
	.dbline 4558
;  	   }
L1504:
	.dbline 4559
	lds R24,_input_type
	cpi R24,1
	breq L1509
	cpi R24,16
	breq L1509
	cpi R24,21
	brne L1506
L1509:
	.dbline 4559
; 	if ((input_type == AES75) || (input_type == SET2_AES75) || (input_type == SET3_AES75)){
	.dbline 4560
;  	   altera_aes4_input = 0x0E;
	ldi R24,14
	sts _altera_aes4_input,R24
	.dbline 4561
; 	   altera_aes3_input_MSB = 0x01;
	ldi R24,1
	sts _altera_aes3_input_MSB,R24
	.dbline 4562
; 	   altera_aes3_input_LSB = 0x80;
	ldi R24,128
	sts _altera_aes3_input_LSB,R24
	.dbline 4563
; 	   altera_aes2_input = 0x28;
	ldi R24,40
	sts _altera_aes2_input,R24
	.dbline 4564
; 	   altera_aes1_input = 0x04;
	ldi R24,4
	sts _altera_aes1_input,R24
	.dbline 4565
; 	   demuxselect = 0;
	clr R2
	sts _demuxselect,R2
	.dbline 4566
; 	   demux12select = 0;
	sts _demux12select,R2
	.dbline 4567
; 	   }
	xjmp L1502
L1506:
	.dbline 4568
	lds R24,_input_type
	cpi R24,2
	breq L1513
	cpi R24,17
	breq L1513
	cpi R24,22
	brne L1510
L1513:
	.dbline 4568
;     else if ((input_type == AES110) || (input_type == SET2_AES110) || (input_type == SET3_AES110)){
	.dbline 4569
;  	   altera_aes4_input = 0x06;
	ldi R24,6
	sts _altera_aes4_input,R24
	.dbline 4570
; 	   altera_aes3_input_MSB = 0x00;
	clr R2
	sts _altera_aes3_input_MSB,R2
	.dbline 4571
; 	   altera_aes3_input_LSB = 0x80;
	ldi R24,128
	sts _altera_aes3_input_LSB,R24
	.dbline 4572
; 	   altera_aes2_input = 0x08;
	ldi R24,8
	sts _altera_aes2_input,R24
	.dbline 4573
; 	   altera_aes1_input = 0x00;
	sts _altera_aes1_input,R2
	.dbline 4574
; 	   demuxselect = 0;
	sts _demuxselect,R2
	.dbline 4575
; 	   demux12select = 0;
	sts _demux12select,R2
	.dbline 4576
; 	   }
	xjmp L1502
L1510:
	.dbline 4577
	lds R24,_input_type
	cpi R24,4
	breq L1517
	cpi R24,18
	breq L1517
	cpi R24,23
	brne L1514
L1517:
	.dbline 4577
;     else if ((input_type == SDI12) || (input_type == SET2_SDI12) || (input_type == SET3_SDI12)){
	.dbline 4578
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 4579
; 	   demux12select = 0x40;
	ldi R24,64
	sts _demux12select,R24
	.dbline 4582
; 	   //altera_audio_input = 0x01;
; 	   
; 	   if (input == NO1)				 
	lds R24,_input
	cpi R24,49
	brne L1518
	.dbline 4583
;  	   	  altera_audio_input = 0x01;
	ldi R24,1
	sts _altera_audio_input,R24
	xjmp L1502
L1518:
	.dbline 4584
;  	   else if (input == NO2)
	lds R24,_input
	cpi R24,50
	brne L1520
	.dbline 4585
;   	   		altera_audio_input = 0x02;
	ldi R24,2
	sts _altera_audio_input,R24
	xjmp L1502
L1520:
	.dbline 4586
;  	   else if (input == NO3)
	lds R24,_input
	cpi R24,51
	brne L1522
	.dbline 4587
;  	   		altera_audio_input = 0x04;
	ldi R24,4
	sts _altera_audio_input,R24
	xjmp L1502
L1522:
	.dbline 4588
;  	   else if (input == NO4)
	lds R24,_input
	cpi R24,52
	breq X53
	xjmp L1502
X53:
	.dbline 4589
;  	   		altera_audio_input = 0x08;
	ldi R24,8
	sts _altera_audio_input,R24
	.dbline 4607
; 	
; 	   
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
	xjmp L1502
L1514:
	.dbline 4608
	lds R24,_input_type
	cpi R24,3
	breq L1529
	cpi R24,15
	breq L1529
	cpi R24,20
	brne L1526
L1529:
	.dbline 4608
; 	else if ((input_type == ANALOG) || (input_type == SET2_ANALOG) || (input_type == SET3_ANALOG)){
	.dbline 4609
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 4610
; 	   demux12select = 0x00;
	clr R2
	sts _demux12select,R2
	.dbline 4613
; 	   //altera_audio_input = 0x01;
; 	   
; 	   if (input == NO1)				 
	lds R24,_input
	cpi R24,49
	brne L1530
	.dbline 4614
;  	   	  altera_audio_input = 0x01;
	ldi R24,1
	sts _altera_audio_input,R24
	xjmp L1502
L1530:
	.dbline 4615
;  	   else if (input == NO2)
	lds R24,_input
	cpi R24,50
	brne L1532
	.dbline 4616
;   	   		altera_audio_input = 0x02;
	ldi R24,2
	sts _altera_audio_input,R24
	xjmp L1502
L1532:
	.dbline 4617
;  	   else if (input == NO3)
	lds R24,_input
	cpi R24,51
	brne L1534
	.dbline 4618
;  	   		altera_audio_input = 0x04;
	ldi R24,4
	sts _altera_audio_input,R24
	xjmp L1502
L1534:
	.dbline 4619
;  	   else if (input == NO4)
	lds R24,_input
	cpi R24,52
	breq X54
	xjmp L1502
X54:
	.dbline 4620
;  	   		altera_audio_input = 0x08;
	ldi R24,8
	sts _altera_audio_input,R24
	.dbline 4638
; 	
; 	   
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
	xjmp L1502
L1526:
	.dbline 4639
	lds R24,_input_type
	cpi R24,5
	breq L1541
	cpi R24,19
	breq L1541
	cpi R24,24
	breq X55
	xjmp L1502
X55:
L1541:
	.dbline 4639
;     else if ((input_type == SDI34) || (input_type == SET2_SDI34) || (input_type == SET3_SDI34)){
	.dbline 4640
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 4641
; 	   demux12select = 0x40;
	ldi R24,64
	sts _demux12select,R24
	.dbline 4643
; 	   //altera_audio_input = 0x01;
; 	   if (input == NO1)				 
	lds R24,_input
	cpi R24,49
	brne L1542
	.dbline 4644
;  	   	  altera_audio_input = 0x01;
	ldi R24,1
	sts _altera_audio_input,R24
	xjmp L1502
L1542:
	.dbline 4645
;  	   else if (input == NO2)
	lds R24,_input
	cpi R24,50
	brne L1544
	.dbline 4646
;   	   		altera_audio_input = 0x02;
	ldi R24,2
	sts _altera_audio_input,R24
	xjmp L1502
L1544:
	.dbline 4647
;  	   else if (input == NO3)
	lds R24,_input
	cpi R24,51
	brne L1546
	.dbline 4648
;  	   		altera_audio_input = 0x04;
	ldi R24,4
	sts _altera_audio_input,R24
	xjmp L1502
L1546:
	.dbline 4649
;  	   else if (input == NO4)
	lds R24,_input
	cpi R24,52
	breq X56
	xjmp L1502
X56:
	.dbline 4650
;  	   		altera_audio_input = 0x08;
	ldi R24,8
	sts _altera_audio_input,R24
	.dbline 4668
; 	
; 	   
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
	.dbline 4669
; 	}
	xjmp L1502
L1501:
	.dbline 4670
;   else if (mode == MODE4){
	lds R24,_mode
	cpi R24,4
	breq X57
	xjmp L1550
X57:
	.dbline 4670
	.dbline 4671
;  	if (monitor_individual_channels == YES){
	lds R24,_monitor_individual_channels
	cpi R24,1
	brne L1552
	.dbline 4671
	.dbline 4673
; 	   //monitor_select = 0x80;	// allow presets speaker selects to be routed to monitor outputs
; 	   monitor_select = 0x00;	// allow presets speaker selects to be routed to monitor outputs
	clr R2
	sts _monitor_select,R2
	.dbline 4674
; 	   output1 = ext_volume_level;
	lds R2,_ext_volume_level
	sts _output1,R2
	.dbline 4675
;  	   output2 = ext_volume_level;
	sts _output2,R2
	.dbline 4676
;  	   output3 = ext_volume_level;
	sts _output3,R2
	.dbline 4677
;  	   output4 = ext_volume_level;
	sts _output4,R2
	.dbline 4678
;  	   if (audio_monitor == chA)
	lds R24,_audio_monitor
	cpi R24,65
	brne L1554
	.dbline 4679
; 	   	  solo_selection = CH12;
	ldi R24,1
	sts _solo_selection,R24
	xjmp L1553
L1554:
	.dbline 4680
; 	   else if (audio_monitor == chB)
	lds R24,_audio_monitor
	cpi R24,66
	brne L1556
	.dbline 4681
; 	   	  solo_selection = CH34;
	ldi R24,2
	sts _solo_selection,R24
	xjmp L1553
L1556:
	.dbline 4682
; 	   else if (audio_monitor == chC)
	lds R24,_audio_monitor
	cpi R24,67
	brne L1558
	.dbline 4683
; 	   	  solo_selection = CH56;
	ldi R24,3
	sts _solo_selection,R24
	xjmp L1553
L1558:
	.dbline 4684
; 	   else if (audio_monitor == chD)
	lds R24,_audio_monitor
	cpi R24,68
	brne L1553
	.dbline 4685
; 	   	  solo_selection = CH78;
	ldi R24,1
	sts _solo_selection,R24
	.dbline 4686
; 	   }
	xjmp L1553
L1552:
	.dbline 4688
; 	else
; 	   solo_selection = ALL_ON;
	clr R2
	sts _solo_selection,R2
L1553:
	.dbline 4690
; 	   
; 	if (input_type == AES75){
	lds R24,_input_type
	cpi R24,1
	brne L1562
	.dbline 4690
	.dbline 4698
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
	.dbline 4699
; 	   altera_aes3_input_MSB = 0x01;
	ldi R24,1
	sts _altera_aes3_input_MSB,R24
	.dbline 4700
; 	   altera_aes3_input_LSB = 0x80;
	ldi R24,128
	sts _altera_aes3_input_LSB,R24
	.dbline 4701
; 	   altera_aes2_input = 0x28;
	ldi R24,40
	sts _altera_aes2_input,R24
	.dbline 4702
; 	   altera_aes1_input = 0x04;
	ldi R24,4
	sts _altera_aes1_input,R24
	.dbline 4703
; 	   demuxselect = 0;
	clr R2
	sts _demuxselect,R2
	.dbline 4704
; 	   demux12select = 0;
	sts _demux12select,R2
	.dbline 4705
; 	   }
	xjmp L1551
L1562:
	.dbline 4706
;     else if (input_type == AES110){
	lds R24,_input_type
	cpi R24,2
	brne L1564
	.dbline 4706
	.dbline 4716
; /* 	   if (input == NO4){
; 	   	  //CS8416_write4(0x04,0x80); // normal operation of CS8416 RUN=1
;  		  CS8416_write4(0x01,0x14); // send to address 1
;  		  }
; 	   else{
; 	   	  CS8416_write4(0x01,0x54); // send to address 1
;  		  //CS8416_write4(0x04,0x87); // normal operation of CS8416 RUN=1
;  		  }
; */	 
; 	   altera_aes4_input = 0x06;
	ldi R24,6
	sts _altera_aes4_input,R24
	.dbline 4717
; 	   altera_aes3_input_MSB = 0x00;
	clr R2
	sts _altera_aes3_input_MSB,R2
	.dbline 4718
; 	   altera_aes3_input_LSB = 0x80;
	ldi R24,128
	sts _altera_aes3_input_LSB,R24
	.dbline 4719
; 	   altera_aes2_input = 0x08;
	ldi R24,8
	sts _altera_aes2_input,R24
	.dbline 4720
; 	   altera_aes1_input = 0x00;
	sts _altera_aes1_input,R2
	.dbline 4721
; 	   demuxselect = 0;
	sts _demuxselect,R2
	.dbline 4722
; 	   demux12select = 0;
	sts _demux12select,R2
	.dbline 4723
; 	   }
	xjmp L1551
L1564:
	.dbline 4724
;     else if (input_type == SDI12){
	lds R24,_input_type
	cpi R24,4
	brne L1566
	.dbline 4724
	.dbline 4725
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 4726
; 	   demux12select = 0x40;
	ldi R24,64
	sts _demux12select,R24
	.dbline 4743
; 	   //altera_audio_input = 0x01;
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
	xjmp L1551
L1566:
	.dbline 4744
; 	else if (input_type == ANALOG){
	lds R24,_input_type
	cpi R24,3
	brne L1568
	.dbline 4744
	.dbline 4745
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 4746
; 	   demux12select = 0x00;
	clr R2
	sts _demux12select,R2
	.dbline 4763
; 	   //altera_audio_input = 0x01;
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
	xjmp L1551
L1568:
	.dbline 4764
;     else if (input_type == SDI34){
	lds R24,_input_type
	cpi R24,5
	breq X58
	xjmp L1551
X58:
	.dbline 4764
	.dbline 4765
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 4766
; 	   demux12select = 0x40;
	ldi R24,64
	sts _demux12select,R24
	.dbline 4783
; 	   //altera_audio_input = 0x01;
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
	.dbline 4784
; 	}
	xjmp L1551
L1550:
	.dbline 4785
	lds R24,_mode
	cpi R24,2
	breq L1574
	cpi R24,5
	breq X59
	xjmp L1572
X59:
	lds R24,_input_type
	cpi R24,15
	brlo X60
	xjmp L1572
X60:
L1574:
	.dbline 4785
;   else if ((mode == MODE2) || ((mode == MODE5) && (input_type < SET2_ANALOG))){
	.dbline 4786
;  	CS8416_write4(0x01,0x14); // send to address 1
	ldi R18,20
	ldi R16,1
	xcall _CS8416_write4
	.dbline 4787
	lds R24,_input_type
	cpi R24,1
	breq L1577
	cpi R24,11
	brne L1575
L1577:
	.dbline 4787
; 	if ((input_type == AES75) || (input_type == SET1_AES75)){
	.dbline 4788
;  	   altera_aes4_input = 0x0E;
	ldi R24,14
	sts _altera_aes4_input,R24
	.dbline 4789
; 	   altera_aes3_input_MSB = 0x01;
	ldi R24,1
	sts _altera_aes3_input_MSB,R24
	.dbline 4790
; 	   altera_aes3_input_LSB = 0x80;
	ldi R24,128
	sts _altera_aes3_input_LSB,R24
	.dbline 4791
; 	   altera_aes2_input = 0x28;
	ldi R24,40
	sts _altera_aes2_input,R24
	.dbline 4792
; 	   altera_aes1_input = 0x04;
	ldi R24,4
	sts _altera_aes1_input,R24
	.dbline 4793
; 	   demuxselect = 0;
	clr R2
	sts _demuxselect,R2
	.dbline 4794
; 	   demux12select = 0;
	sts _demux12select,R2
	.dbline 4795
; 	   }
	xjmp L1573
L1575:
	.dbline 4796
	lds R24,_input_type
	cpi R24,2
	breq L1580
	cpi R24,12
	brne L1578
L1580:
	.dbline 4796
;     else if ((input_type == AES110) || (input_type == SET1_AES110)){
	.dbline 4797
;  	   altera_aes4_input = 0x06;
	ldi R24,6
	sts _altera_aes4_input,R24
	.dbline 4798
; 	   altera_aes3_input_MSB = 0x00;
	clr R2
	sts _altera_aes3_input_MSB,R2
	.dbline 4799
; 	   altera_aes3_input_LSB = 0x80;
	ldi R24,128
	sts _altera_aes3_input_LSB,R24
	.dbline 4800
; 	   altera_aes2_input = 0x08;
	ldi R24,8
	sts _altera_aes2_input,R24
	.dbline 4801
; 	   altera_aes1_input = 0x00;
	sts _altera_aes1_input,R2
	.dbline 4802
; 	   demuxselect = 0;
	sts _demuxselect,R2
	.dbline 4803
; 	   demux12select = 0;
	sts _demux12select,R2
	.dbline 4804
; 	   }
	xjmp L1573
L1578:
	.dbline 4805
	lds R24,_input_type
	cpi R24,4
	breq L1583
	cpi R24,13
	brne L1581
L1583:
	.dbline 4805
;     else if ((input_type == SDI12) || (input_type == SET1_SDI12)){
	.dbline 4806
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 4807
; 	   demux12select = 0x40;
	ldi R24,64
	sts _demux12select,R24
	.dbline 4809
; 	   //altera_audio_input = 0x01;
; 	   altera_audio_input = 0;
	clr R2
	sts _altera_audio_input,R2
	.dbline 4824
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
	xjmp L1573
L1581:
	.dbline 4825
	lds R24,_input_type
	cpi R24,3
	breq L1586
	cpi R24,10
	brne L1584
L1586:
	.dbline 4825
; 	else if ((input_type == ANALOG) || (input_type == SET1_ANALOG)){
	.dbline 4826
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 4827
; 	   demux12select = 0x00;
	clr R2
	sts _demux12select,R2
	.dbline 4829
; 	   //altera_audio_input = 0x01;
; 	   altera_audio_input = 0;
	sts _altera_audio_input,R2
	.dbline 4844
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
	xjmp L1573
L1584:
	.dbline 4845
	lds R24,_input_type
	cpi R24,5
	breq L1589
	cpi R24,14
	breq X61
	xjmp L1573
X61:
L1589:
	.dbline 4845
;     else if ((input_type == SDI34) || (input_type == SET1_SDI34)){
	.dbline 4846
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 4847
; 	   demux12select = 0x40;
	ldi R24,64
	sts _demux12select,R24
	.dbline 4849
; 	   //altera_audio_input = 0x01;
; 	   altera_audio_input = 0;
	clr R2
	sts _altera_audio_input,R2
	.dbline 4864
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
	.dbline 4865
; 	}  
	xjmp L1573
L1572:
	.dbline 4866
;   else if (mode == MODE6){
	lds R24,_mode
	cpi R24,6
	breq X62
	xjmp L1590
X62:
	.dbline 4866
	.dbline 4867
;  	CS8416_write4(0x01,0x14); // send to address 1
	ldi R18,20
	ldi R16,1
	xcall _CS8416_write4
	.dbline 4868
; 	if (monitor_individual_channels == YES){
	lds R24,_monitor_individual_channels
	cpi R24,1
	brne L1592
	.dbline 4868
	.dbline 4869
; 	   monitor_select = 0x80;	// allow presets speaker selects to be routed to monitor outputs
	ldi R24,128
	sts _monitor_select,R24
	.dbline 4870
; 	   output1 = 0;
	clr R2
	sts _output1,R2
	.dbline 4871
;  	   output2 = 0;
	sts _output2,R2
	.dbline 4872
;  	   output3 = 0;
	sts _output3,R2
	.dbline 4873
;  	   output4 = 0;
	sts _output4,R2
	.dbline 4874
;  	   }
L1592:
	.dbline 4875
; 	if (input_type == AES75){
	lds R24,_input_type
	cpi R24,1
	brne L1594
	.dbline 4875
	.dbline 4876
;  	   altera_aes4_input = 0x0E;
	ldi R24,14
	sts _altera_aes4_input,R24
	.dbline 4877
; 	   altera_aes3_input_MSB = 0x01;
	ldi R24,1
	sts _altera_aes3_input_MSB,R24
	.dbline 4878
; 	   altera_aes3_input_LSB = 0x80;
	ldi R24,128
	sts _altera_aes3_input_LSB,R24
	.dbline 4879
; 	   altera_aes2_input = 0x28;
	ldi R24,40
	sts _altera_aes2_input,R24
	.dbline 4880
; 	   altera_aes1_input = 0x04;
	ldi R24,4
	sts _altera_aes1_input,R24
	.dbline 4882
; 	   
; 	   mode6_aes_or_analog_input_flag = YES;
	ldi R24,1
	sts _mode6_aes_or_analog_input_flag,R24
	.dbline 4883
; 	   if (input == NO1)
	lds R24,_input
	cpi R24,49
	brne L1596
	.dbline 4884
; 	   	  altera_aes1_input = 0x04;
	ldi R24,4
	sts _altera_aes1_input,R24
	xjmp L1597
L1596:
	.dbline 4885
; 	   else if (input == NO2)
	lds R24,_input
	cpi R24,50
	brne L1598
	.dbline 4886
; 	      altera_aes1_input = 0x05;
	ldi R24,5
	sts _altera_aes1_input,R24
	xjmp L1599
L1598:
	.dbline 4887
; 	   else if (input == NO3)
	lds R24,_input
	cpi R24,51
	brne L1600
	.dbline 4888
; 	      altera_aes1_input = 0x06;
	ldi R24,6
	sts _altera_aes1_input,R24
	xjmp L1601
L1600:
	.dbline 4889
; 	   else if (input == NO4)
	lds R24,_input
	cpi R24,52
	brne L1602
	.dbline 4890
; 	      altera_aes1_input = 0x07;
	ldi R24,7
	sts _altera_aes1_input,R24
L1602:
L1601:
L1599:
L1597:
	.dbline 4892
; 	   
; 	   demuxselect = 0;
	clr R2
	sts _demuxselect,R2
	.dbline 4893
; 	   demux12select = 0;
	sts _demux12select,R2
	.dbline 4894
; 	   }
	xjmp L1595
L1594:
	.dbline 4895
;     else if (input_type == AES110){
	lds R24,_input_type
	cpi R24,2
	brne L1604
	.dbline 4895
	.dbline 4896
; 	   altera_aes4_input = 0x06;
	ldi R24,6
	sts _altera_aes4_input,R24
	.dbline 4897
; 	   altera_aes3_input_MSB = 0x00;
	clr R2
	sts _altera_aes3_input_MSB,R2
	.dbline 4898
; 	   altera_aes3_input_LSB = 0x80;
	ldi R24,128
	sts _altera_aes3_input_LSB,R24
	.dbline 4899
; 	   altera_aes2_input = 0x08;
	ldi R24,8
	sts _altera_aes2_input,R24
	.dbline 4900
; 	   altera_aes1_input = 0x00;
	sts _altera_aes1_input,R2
	.dbline 4902
; 	   
; 	   mode6_aes_or_analog_input_flag = YES;
	ldi R24,1
	sts _mode6_aes_or_analog_input_flag,R24
	.dbline 4903
; 	   if (input == NO1)
	lds R24,_input
	cpi R24,49
	brne L1606
	.dbline 4904
; 	   	  altera_aes1_input = 0x00;
	sts _altera_aes1_input,R2
	xjmp L1607
L1606:
	.dbline 4905
; 	   else if (input == NO2)
	lds R24,_input
	cpi R24,50
	brne L1608
	.dbline 4906
; 	      altera_aes1_input = 0x01;
	ldi R24,1
	sts _altera_aes1_input,R24
	xjmp L1609
L1608:
	.dbline 4907
; 	   else if (input == NO3)
	lds R24,_input
	cpi R24,51
	brne L1610
	.dbline 4908
; 	      altera_aes1_input = 0x02;
	ldi R24,2
	sts _altera_aes1_input,R24
	xjmp L1611
L1610:
	.dbline 4909
; 	   else if (input == NO4)
	lds R24,_input
	cpi R24,52
	brne L1612
	.dbline 4910
; 	      altera_aes1_input = 0x03;
	ldi R24,3
	sts _altera_aes1_input,R24
L1612:
L1611:
L1609:
L1607:
	.dbline 4912
; 	   
; 	   demuxselect = 0;
	clr R2
	sts _demuxselect,R2
	.dbline 4913
; 	   demux12select = 0;
	sts _demux12select,R2
	.dbline 4914
; 	   }
	xjmp L1605
L1604:
	.dbline 4915
;     else if (input_type == SDI12){
	lds R24,_input_type
	cpi R24,4
	brne L1614
	.dbline 4915
	.dbline 4916
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 4917
; 	   demux12select = 0x40;
	ldi R24,64
	sts _demux12select,R24
	.dbline 4918
; 	   altera_audio_input = 0;
	clr R2
	sts _altera_audio_input,R2
	.dbline 4926
; 	   
; 	   //analog_sdi_4 = 4;
;  	   //analog_sdi_3_MSB = 1;
;  	   //analog_sdi_3_LSB = 1;
;  	   //analog_sdi_2 = 2;
;  	   //analog_sdi_1 = 1;
; 
; 	   }
	xjmp L1615
L1614:
	.dbline 4927
; 	else if (input_type == ANALOG){
	lds R24,_input_type
	cpi R24,3
	brne L1616
	.dbline 4927
	.dbline 4928
;  	   mode6_aes_or_analog_input_flag = YES;
	ldi R24,1
	sts _mode6_aes_or_analog_input_flag,R24
	.dbline 4929
; 	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 4930
; 	   demux12select = 0x00;
	clr R2
	sts _demux12select,R2
	.dbline 4931
; 	   altera_audio_input = 0;
	sts _altera_audio_input,R2
	.dbline 4933
; 	   
; 	   if (input == NO1)
	lds R24,_input
	cpi R24,49
	brne L1618
	.dbline 4934
; 	   	  analog_sdi_1 = 0;
	sts _analog_sdi_1,R2
	xjmp L1617
L1618:
	.dbline 4935
;        else if (input == NO2)
	lds R24,_input
	cpi R24,50
	brne L1620
	.dbline 4936
; 	   	  analog_sdi_1 = 1;
	ldi R24,1
	sts _analog_sdi_1,R24
	xjmp L1617
L1620:
	.dbline 4937
; 	   else if (input == NO3)
	lds R24,_input
	cpi R24,51
	brne L1622
	.dbline 4938
; 	   	  analog_sdi_1 = 2;
	ldi R24,2
	sts _analog_sdi_1,R24
	xjmp L1617
L1622:
	.dbline 4939
; 	   else if (input == NO4)
	lds R24,_input
	cpi R24,52
	brne L1617
	.dbline 4940
; 	   	  analog_sdi_1 = 3;
	ldi R24,3
	sts _analog_sdi_1,R24
	.dbline 4942
;  	   
; 	   }
	xjmp L1617
L1616:
	.dbline 4943
;     else if (input_type == SDI34){
	lds R24,_input_type
	cpi R24,5
	brne L1626
	.dbline 4943
	.dbline 4944
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 4945
; 	   demux12select = 0x40;
	ldi R24,64
	sts _demux12select,R24
	.dbline 4946
; 	   altera_audio_input = 0;
	clr R2
	sts _altera_audio_input,R2
	.dbline 4954
; 	   
; 	   //analog_sdi_4 = 4;
;  	   //analog_sdi_3_MSB = 1;
;  	   //analog_sdi_3_LSB = 1;
;  	   //analog_sdi_2 = 2;
;  	   //analog_sdi_1 = 1;
; 
; 	   } 	
L1626:
L1617:
L1615:
L1605:
L1595:
	.dbline 4955
; 	} 
L1590:
L1573:
L1551:
L1502:
	.dbline -2
L941:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e ALTERA_read_write _ALTERA_read_write fV
;          index -> R20
	.even
_ALTERA_read_write::
	xcall push_gset1
	.dbline -1
	.dbline 4962
; }
; /*****************************************************************/
; // This is a multi byte write routine to the ALTERA that also reads
; // data at the same time from the ALTERA.
; 
; void ALTERA_read_write(void)
; {
	.dbline 4963
;  unsigned char index = 0;
	clr R20
	.dbline 4965
;  
;  ALTERA_FSYNCH_HIGH;
	sbi 0x15,7
	xjmp L1630
L1629:
	.dbline 4967
	.dbline 4968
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
	.dbline 4969
	inc R20
	.dbline 4970
L1630:
	.dbline 4967
;  
;  while (index < ALTERA_BUFFER){
	cpi R20,80
	brlo L1629
	.dbline -2
L1628:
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
	.dbline 4979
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
	.dbline 4980
;  unsigned char i, data_in = 0;
	clr R22
	.dbline 4982
;  
;  ALTERA_CLOCK_LOW;		  	  	  // have clock low
	cbi 0x15,6
	.dbline 4984
;  
;  for (i = 0; i < BIT_COUNTER; i++) 	  //BIT COUNTER = 8
	clr R20
	xjmp L1636
L1633:
	.dbline 4985
;  {
	.dbline 4986
;   if ((data_out & 0x80) == 0)
	sbrc R16,7
	rjmp L1637
	.dbline 4987
;   	 ALTERA_WRITE_LOW;		   	  // send 0 for data
	cbi 0x15,5
	xjmp L1638
L1637:
	.dbline 4989
;   else
;   	 ALTERA_WRITE_HIGH;			  // send 1 for data
	sbi 0x15,5
L1638:
	.dbline 4991
;   
;   data_out = data_out << 1;	 	  // left shift 1 place
	lsl R16
	.dbline 4993
;   
;   ALTERA_CLOCK_HIGH;
	sbi 0x15,6
	.dbline 4995
;   
;   data_in = data_in << 1;	 	  // left shift 1 place
	lsl R22
	.dbline 4997
;   
;   if ((DATA_READ) != 0)
	sbis 0x13,4
	rjmp L1639
	.dbline 4998
;   	 data_in |= 0x01;  	 		  // received 1 for data
	ori R22,1
	xjmp L1640
L1639:
	.dbline 5000
;   else
;   	 data_in &= ~0x01;			  // received 0 for data
	andi R22,254
L1640:
	.dbline 5002
	cbi 0x15,6
	.dbline 5004
	cbi 0x15,7
	.dbline 5006
L1634:
	.dbline 4984
	inc R20
L1636:
	.dbline 4984
	cpi R20,8
	brlo L1633
	.dbline 5008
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
L1632:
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
	.dbline 5015
; }
; /******** THIS IS THE END OF THE ALTERA SUBROUTINES *************/
; /****************************************************************/
; /*  This is the section for the SPI								*/
; /****************************************************************/
; void SPI_translation(void)
; {
	.dbline 5016
;  if (buffer_full == YES){
	lds R24,_buffer_full
	cpi R24,1
	breq X63
	xjmp L1642
X63:
	.dbline 5016
	.dbline 5017
;  	SPI_disable();
	xcall _SPI_disable
	.dbline 5019
; 	
; 	RAW_bitstream_format = BITSTREAM_FORMAT_MASK & SPI_data_buffer[0];
	lds R24,_SPI_data_buffer
	andi R24,112
	sts _RAW_bitstream_format,R24
	.dbline 5020
; 	RAW_dolby_frame_rate = DOLBY_FRAME_RATE_MASK & SPI_data_buffer[0];
	lds R24,_SPI_data_buffer
	andi R24,7
	sts _RAW_dolby_frame_rate,R24
	.dbline 5021
; 	RAW_program_configuration = PROGRAM_CONFIGURATION_MASK & SPI_data_buffer[3];
	lds R24,_SPI_data_buffer+3
	andi R24,63
	sts _RAW_program_configuration,R24
	.dbline 5022
; 	RAW_dolby_digital_data_rate = DOLBY_DATA_RATE_MASK & SPI_data_buffer[29];
	lds R24,_SPI_data_buffer+29
	andi R24,31
	sts _RAW_dolby_digital_data_rate,R24
	.dbline 5023
; 	RAW_DD_program_configuration = PROGRAM_DD_CONFIGURATION_MASK & SPI_data_buffer[13];
	lds R24,_SPI_data_buffer+13
	andi R24,224
	sts _RAW_DD_program_configuration,R24
	.dbline 5024
; 	RAW_LFE_configuration = PROGRAM_LFE_MASK & SPI_data_buffer[12];
	lds R24,_SPI_data_buffer+12
	andi R24,128
	sts _RAW_LFE_configuration,R24
	.dbline 5025
; 	RAW_dolby_samplerate = SAMPLERATE_MASK & SPI_data_buffer[3];
	lds R24,_SPI_data_buffer+3
	andi R24,192
	sts _RAW_dolby_samplerate,R24
	.dbline 5027
; 	
; 	if (ProgramNumber == NO1){
	lds R24,_ProgramNumber
	cpi R24,49
	breq X64
	xjmp L1649
X64:
	.dbline 5027
	.dbline 5028
; 	   RAW_DD_dialogue_normalization1 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[13];
	lds R24,_SPI_data_buffer+13
	andi R24,31
	sts _RAW_DD_dialogue_normalization1,R24
	.dbline 5029
; 	   RAW_dolby_bitstream_mode1 = BITSTREAM_MODE_MASK & SPI_data_buffer[12];
	lds R24,_SPI_data_buffer+12
	andi R24,112
	sts _RAW_dolby_bitstream_mode1,R24
	.dbline 5030
; 	   RAW_center_mixlevel1 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[12];
	lds R24,_SPI_data_buffer+12
	andi R24,12
	sts _RAW_center_mixlevel1,R24
	.dbline 5031
; 	   RAW_surround_mixlevel1 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[12];
	lds R24,_SPI_data_buffer+12
	andi R24,3
	sts _RAW_surround_mixlevel1,R24
	.dbline 5032
; 	   RAW_rf_overmodulation1 = RF_OVERMODULATION_MASK & SPI_data_buffer[29];
	lds R24,_SPI_data_buffer+29
	andi R24,128
	sts _RAW_rf_overmodulation1,R24
	.dbline 5033
; 	   RAW_dolby_surround_mode1 = SURROUND_MODE_MASK & SPI_data_buffer[29];
	lds R24,_SPI_data_buffer+29
	andi R24,64
	sts _RAW_dolby_surround_mode1,R24
	.dbline 5035
; 	   
; 	   RAW_begin_gain1_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[92];
	lds R24,_SPI_data_buffer+92
	andi R24,255
	sts _RAW_begin_gain1_1,R24
	.dbline 5036
; 	   RAW_begin_gain1_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[93];
	lds R24,_SPI_data_buffer+93
	andi R24,3
	sts _RAW_begin_gain1_2,R24
	.dbline 5038
; 	   
; 	   RAW_end_gain1_1 = END_GAIN_MASK1 & SPI_data_buffer[110];
	lds R24,_SPI_data_buffer+110
	andi R24,255
	sts _RAW_end_gain1_1,R24
	.dbline 5039
; 	   RAW_end_gain1_2 = END_GAIN_MASK2 & SPI_data_buffer[111];
	lds R24,_SPI_data_buffer+111
	andi R24,3
	sts _RAW_end_gain1_2,R24
	.dbline 5041
; 	   
; 	   RAW_audio_production_info1 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[28];
	lds R24,_SPI_data_buffer+28
	andi R24,1
	sts _RAW_audio_production_info1,R24
	.dbline 5042
; 	   RAW_extra_bitstream_mode1_1 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[44];
	lds R24,_SPI_data_buffer+44
	andi R24,128
	sts _RAW_extra_bitstream_mode1_1,R24
	.dbline 5043
; 	   RAW_extra_bitstream_mode2_1 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[60];
	lds R24,_SPI_data_buffer+60
	andi R24,128
	sts _RAW_extra_bitstream_mode2_1,R24
	.dbline 5045
; 	   
; 	   RAW_original_bitstream1 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[61];
	lds R24,_SPI_data_buffer+61
	andi R24,64
	sts _RAW_original_bitstream1,R24
	.dbline 5046
; 	   RAW_copyright1 = COPYRIGHT_MASK & SPI_data_buffer[61];
	lds R24,_SPI_data_buffer+61
	andi R24,32
	sts _RAW_copyright1,R24
	.dbline 5047
; 	   RAW_DC_highpass_filter1 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[61];
	lds R24,_SPI_data_buffer+61
	andi R24,16
	sts _RAW_DC_highpass_filter1,R24
	.dbline 5048
; 	   RAW_bandwidth_lowpass_filter1 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[61];
	lds R24,_SPI_data_buffer+61
	andi R24,8
	sts _RAW_bandwidth_lowpass_filter1,R24
	.dbline 5049
; 	   RAW_LFE_lowpass_filter1 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[61];
	lds R24,_SPI_data_buffer+61
	andi R24,4
	sts _RAW_LFE_lowpass_filter1,R24
	.dbline 5050
; 	   RAW_surround_3db_attn1 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[61];
	lds R24,_SPI_data_buffer+61
	andi R24,2
	sts _RAW_surround_3db_attn1,R24
	.dbline 5051
; 	   RAW_surround_90_phase_shift1 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[61];
	lds R24,_SPI_data_buffer+61
	andi R24,1
	sts _RAW_surround_90_phase_shift1,R24
	.dbline 5053
; 		  
; 	   if (RAW_extra_bitstream_mode1_1 != 0){
	lds R2,_RAW_extra_bitstream_mode1_1
	tst R2
	breq L1671
	.dbline 5053
	.dbline 5055
; 	   	  // bitstream #1 information
; 		  RAW_DD_lt_rt_surround_mix1 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[44];
	lds R24,_SPI_data_buffer+44
	andi R24,56
	sts _RAW_DD_lt_rt_surround_mix1,R24
	.dbline 5056
; 	   	  RAW_DD_lt_rt_center_mix1 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[44];
	lds R24,_SPI_data_buffer+44
	andi R24,7
	sts _RAW_DD_lt_rt_center_mix1,R24
	.dbline 5057
; 	   	  RAW_DD_stereo_downmix1 = STEREO_DOWNMIX_MASK & SPI_data_buffer[45];
	lds R24,_SPI_data_buffer+45
	andi R24,192
	sts _RAW_DD_stereo_downmix1,R24
	.dbline 5058
; 	   	  RAW_DD_lo_ro_center_mix1 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[45];
	lds R24,_SPI_data_buffer+45
	andi R24,7
	sts _RAW_DD_lo_ro_center_mix1,R24
	.dbline 5059
; 	   	  RAW_DD_lo_ro_surround_mix1 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[45];
	lds R24,_SPI_data_buffer+45
	andi R24,56
	sts _RAW_DD_lo_ro_surround_mix1,R24
	.dbline 5060
; 	   	  }
L1671:
	.dbline 5061
; 	   if (RAW_extra_bitstream_mode2_1 != 0){
	lds R2,_RAW_extra_bitstream_mode2_1
	tst R2
	breq L1678
	.dbline 5061
	.dbline 5063
; 	   	  // bitstream #2 information
; 		  RAW_dolby_surround_ex1 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[60];
	lds R24,_SPI_data_buffer+60
	andi R24,96
	sts _RAW_dolby_surround_ex1,R24
	.dbline 5064
; 	   	  RAW_dolby_headphone1 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[60];
	lds R24,_SPI_data_buffer+60
	andi R24,24
	sts _RAW_dolby_headphone1,R24
	.dbline 5065
; 	   	  RAW_ad_converter1 = AD_CONVERTER_MASK & SPI_data_buffer[60];
	lds R24,_SPI_data_buffer+60
	andi R24,4
	sts _RAW_ad_converter1,R24
	.dbline 5066
; 	   	  RAW_dynamic_range_gain_exist1 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[60];
	lds R24,_SPI_data_buffer+60
	andi R24,2
	sts _RAW_dynamic_range_gain_exist1,R24
	.dbline 5067
; 	   	  RAW_compression_gain_exist1 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[60];
	lds R24,_SPI_data_buffer+60
	andi R24,1
	sts _RAW_compression_gain_exist1,R24
	.dbline 5068
; 	   	  RAW_dynamic_range_gain1 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[77];
	lds R24,_SPI_data_buffer+77
	andi R24,255
	sts _RAW_dynamic_range_gain1,R24
	.dbline 5069
; 	   	  RAW_compression_gain1 = COMPRESSION_GAIN_MASK & SPI_data_buffer[76];
	lds R24,_SPI_data_buffer+76
	andi R24,255
	sts _RAW_compression_gain1,R24
	.dbline 5070
; 	   	  }
L1678:
	.dbline 5071
; 	   if (RAW_audio_production_info1 != 0){
	lds R2,_RAW_audio_production_info1
	tst R2
	breq L1687
	.dbline 5071
	.dbline 5073
; 	   	  // audio production information
; 		  RAW_DD_mix_level1 = MIX_LEVEL_MASK & SPI_data_buffer[28];
	lds R24,_SPI_data_buffer+28
	andi R24,62
	sts _RAW_DD_mix_level1,R24
	.dbline 5074
; 	   	  RAW_DD_room_type1 = ROOM_TYPE_MASK & SPI_data_buffer[28];
	lds R24,_SPI_data_buffer+28
	andi R24,192
	sts _RAW_DD_room_type1,R24
	.dbline 5075
; 		  }
L1687:
	.dbline 5076
; 	   }
L1649:
	.dbline 5077
; 	if (ProgramNumber == NO2){
	lds R24,_ProgramNumber
	cpi R24,50
	breq X65
	xjmp L1691
X65:
	.dbline 5077
	.dbline 5078
; 	   RAW_DD_dialogue_normalization2 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[15];
	lds R24,_SPI_data_buffer+15
	andi R24,31
	sts _RAW_DD_dialogue_normalization2,R24
	.dbline 5079
; 	   RAW_dolby_bitstream_mode2 = BITSTREAM_MODE_MASK & SPI_data_buffer[14];
	lds R24,_SPI_data_buffer+14
	andi R24,112
	sts _RAW_dolby_bitstream_mode2,R24
	.dbline 5080
; 	   RAW_center_mixlevel2 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[14];
	lds R24,_SPI_data_buffer+14
	andi R24,12
	sts _RAW_center_mixlevel2,R24
	.dbline 5081
; 	   RAW_surround_mixlevel2 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[14];
	lds R24,_SPI_data_buffer+14
	andi R24,3
	sts _RAW_surround_mixlevel2,R24
	.dbline 5082
; 	   RAW_rf_overmodulation2 = RF_OVERMODULATION_MASK & SPI_data_buffer[31];
	lds R24,_SPI_data_buffer+31
	andi R24,128
	sts _RAW_rf_overmodulation2,R24
	.dbline 5083
; 	   RAW_dolby_surround_mode2 = SURROUND_MODE_MASK & SPI_data_buffer[31];
	lds R24,_SPI_data_buffer+31
	andi R24,64
	sts _RAW_dolby_surround_mode2,R24
	.dbline 5085
; 	   	   
; 	   RAW_begin_gain2_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[94];
	lds R24,_SPI_data_buffer+94
	andi R24,255
	sts _RAW_begin_gain2_1,R24
	.dbline 5086
; 	   RAW_begin_gain2_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[95];
	lds R24,_SPI_data_buffer+95
	andi R24,3
	sts _RAW_begin_gain2_2,R24
	.dbline 5088
; 	   
; 	   RAW_end_gain2_1 = END_GAIN_MASK1 & SPI_data_buffer[112];
	lds R24,_SPI_data_buffer+112
	andi R24,255
	sts _RAW_end_gain2_1,R24
	.dbline 5089
; 	   RAW_end_gain2_2 = END_GAIN_MASK2 & SPI_data_buffer[113];
	lds R24,_SPI_data_buffer+113
	andi R24,3
	sts _RAW_end_gain2_2,R24
	.dbline 5091
; 	   
; 	   RAW_audio_production_info2 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[30];
	lds R24,_SPI_data_buffer+30
	andi R24,1
	sts _RAW_audio_production_info2,R24
	.dbline 5092
; 	   RAW_extra_bitstream_mode1_2 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[46];
	lds R24,_SPI_data_buffer+46
	andi R24,128
	sts _RAW_extra_bitstream_mode1_2,R24
	.dbline 5093
; 	   RAW_extra_bitstream_mode2_2 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[62];
	lds R24,_SPI_data_buffer+62
	andi R24,128
	sts _RAW_extra_bitstream_mode2_2,R24
	.dbline 5095
; 	   
; 	   RAW_original_bitstream2 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[63];
	lds R24,_SPI_data_buffer+63
	andi R24,64
	sts _RAW_original_bitstream2,R24
	.dbline 5096
;    	   RAW_copyright2 = COPYRIGHT_MASK & SPI_data_buffer[63];
	lds R24,_SPI_data_buffer+63
	andi R24,32
	sts _RAW_copyright2,R24
	.dbline 5097
; 	   RAW_DC_highpass_filter2 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[63];
	lds R24,_SPI_data_buffer+63
	andi R24,16
	sts _RAW_DC_highpass_filter2,R24
	.dbline 5098
; 	   RAW_bandwidth_lowpass_filter2 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[63];
	lds R24,_SPI_data_buffer+63
	andi R24,8
	sts _RAW_bandwidth_lowpass_filter2,R24
	.dbline 5099
; 	   RAW_LFE_lowpass_filter2 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[63];
	lds R24,_SPI_data_buffer+63
	andi R24,4
	sts _RAW_LFE_lowpass_filter2,R24
	.dbline 5100
; 	   RAW_surround_3db_attn2 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[63];
	lds R24,_SPI_data_buffer+63
	andi R24,2
	sts _RAW_surround_3db_attn2,R24
	.dbline 5101
; 	   RAW_surround_90_phase_shift2 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[63];
	lds R24,_SPI_data_buffer+63
	andi R24,1
	sts _RAW_surround_90_phase_shift2,R24
	.dbline 5103
; 	   
; 	   if (RAW_extra_bitstream_mode1_2 != 0){
	lds R2,_RAW_extra_bitstream_mode1_2
	tst R2
	breq L1713
	.dbline 5103
	.dbline 5105
; 	   	  // bitstream information
; 		  RAW_DD_lt_rt_surround_mix2 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[46];
	lds R24,_SPI_data_buffer+46
	andi R24,56
	sts _RAW_DD_lt_rt_surround_mix2,R24
	.dbline 5106
; 	   	  RAW_DD_lt_rt_center_mix2 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[46];
	lds R24,_SPI_data_buffer+46
	andi R24,7
	sts _RAW_DD_lt_rt_center_mix2,R24
	.dbline 5107
; 	   	  RAW_DD_stereo_downmix2 = STEREO_DOWNMIX_MASK & SPI_data_buffer[47];
	lds R24,_SPI_data_buffer+47
	andi R24,192
	sts _RAW_DD_stereo_downmix2,R24
	.dbline 5108
; 	   	  RAW_DD_lo_ro_center_mix2 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[47];
	lds R24,_SPI_data_buffer+47
	andi R24,7
	sts _RAW_DD_lo_ro_center_mix2,R24
	.dbline 5109
; 	   	  RAW_DD_lo_ro_surround_mix2 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[47];
	lds R24,_SPI_data_buffer+47
	andi R24,56
	sts _RAW_DD_lo_ro_surround_mix2,R24
	.dbline 5110
; 	   	  }
L1713:
	.dbline 5111
; 	   if (RAW_extra_bitstream_mode2_2 != 0){
	lds R2,_RAW_extra_bitstream_mode2_2
	tst R2
	breq L1720
	.dbline 5111
	.dbline 5113
; 	   	  // bitstream #2 information
; 		  RAW_dolby_surround_ex2 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[62];
	lds R24,_SPI_data_buffer+62
	andi R24,96
	sts _RAW_dolby_surround_ex2,R24
	.dbline 5114
; 	   	  RAW_dolby_headphone2 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[62];
	lds R24,_SPI_data_buffer+62
	andi R24,24
	sts _RAW_dolby_headphone2,R24
	.dbline 5115
; 	   	  RAW_ad_converter2 = AD_CONVERTER_MASK & SPI_data_buffer[62];
	lds R24,_SPI_data_buffer+62
	andi R24,4
	sts _RAW_ad_converter2,R24
	.dbline 5116
; 	   	  RAW_dynamic_range_gain_exist2 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[62];
	lds R24,_SPI_data_buffer+62
	andi R24,2
	sts _RAW_dynamic_range_gain_exist2,R24
	.dbline 5117
; 	   	  RAW_compression_gain_exist2 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[62];
	lds R24,_SPI_data_buffer+62
	andi R24,1
	sts _RAW_compression_gain_exist2,R24
	.dbline 5118
; 	   	  RAW_dynamic_range_gain2 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[79];
	lds R24,_SPI_data_buffer+79
	andi R24,255
	sts _RAW_dynamic_range_gain2,R24
	.dbline 5119
; 	   	  RAW_compression_gain2 = COMPRESSION_GAIN_MASK & SPI_data_buffer[78];
	lds R24,_SPI_data_buffer+78
	andi R24,255
	sts _RAW_compression_gain2,R24
	.dbline 5120
; 	   	  }
L1720:
	.dbline 5121
; 	   if (RAW_audio_production_info2 != 0){
	lds R2,_RAW_audio_production_info2
	tst R2
	breq L1729
	.dbline 5121
	.dbline 5123
; 	   	  // audio production information
; 		  RAW_DD_mix_level2 = MIX_LEVEL_MASK & SPI_data_buffer[30];
	lds R24,_SPI_data_buffer+30
	andi R24,62
	sts _RAW_DD_mix_level2,R24
	.dbline 5124
; 	   	  RAW_DD_room_type2 = ROOM_TYPE_MASK & SPI_data_buffer[30];
	lds R24,_SPI_data_buffer+30
	andi R24,192
	sts _RAW_DD_room_type2,R24
	.dbline 5125
; 	   	  }
L1729:
	.dbline 5126
; 	   }
L1691:
	.dbline 5127
; 	if (ProgramNumber == NO3){
	lds R24,_ProgramNumber
	cpi R24,51
	breq X66
	xjmp L1733
X66:
	.dbline 5127
	.dbline 5128
; 	   RAW_DD_dialogue_normalization3 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[17];
	lds R24,_SPI_data_buffer+17
	andi R24,31
	sts _RAW_DD_dialogue_normalization3,R24
	.dbline 5129
; 	   RAW_dolby_bitstream_mode3 = BITSTREAM_MODE_MASK & SPI_data_buffer[16];
	lds R24,_SPI_data_buffer+16
	andi R24,112
	sts _RAW_dolby_bitstream_mode3,R24
	.dbline 5130
; 	   RAW_center_mixlevel3 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[16];
	lds R24,_SPI_data_buffer+16
	andi R24,12
	sts _RAW_center_mixlevel3,R24
	.dbline 5131
; 	   RAW_surround_mixlevel3 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[16];
	lds R24,_SPI_data_buffer+16
	andi R24,3
	sts _RAW_surround_mixlevel3,R24
	.dbline 5132
; 	   RAW_rf_overmodulation3 = RF_OVERMODULATION_MASK & SPI_data_buffer[33];
	lds R24,_SPI_data_buffer+33
	andi R24,128
	sts _RAW_rf_overmodulation3,R24
	.dbline 5133
; 	   RAW_dolby_surround_mode3 = SURROUND_MODE_MASK & SPI_data_buffer[33];
	lds R24,_SPI_data_buffer+33
	andi R24,64
	sts _RAW_dolby_surround_mode3,R24
	.dbline 5135
; 	   
; 	   RAW_begin_gain3_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[96];
	lds R24,_SPI_data_buffer+96
	andi R24,255
	sts _RAW_begin_gain3_1,R24
	.dbline 5136
; 	   RAW_begin_gain3_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[97];
	lds R24,_SPI_data_buffer+97
	andi R24,3
	sts _RAW_begin_gain3_2,R24
	.dbline 5138
; 	   
; 	   RAW_end_gain3_1 = END_GAIN_MASK1 & SPI_data_buffer[114];
	lds R24,_SPI_data_buffer+114
	andi R24,255
	sts _RAW_end_gain3_1,R24
	.dbline 5139
; 	   RAW_end_gain3_2 = END_GAIN_MASK2 & SPI_data_buffer[115];
	lds R24,_SPI_data_buffer+115
	andi R24,3
	sts _RAW_end_gain3_2,R24
	.dbline 5141
; 	   
; 	   RAW_audio_production_info3 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[32];
	lds R24,_SPI_data_buffer+32
	andi R24,1
	sts _RAW_audio_production_info3,R24
	.dbline 5142
; 	   RAW_extra_bitstream_mode1_3 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[48];
	lds R24,_SPI_data_buffer+48
	andi R24,128
	sts _RAW_extra_bitstream_mode1_3,R24
	.dbline 5143
; 	   RAW_extra_bitstream_mode2_3 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[64];
	lds R24,_SPI_data_buffer+64
	andi R24,128
	sts _RAW_extra_bitstream_mode2_3,R24
	.dbline 5145
; 	   
; 	   RAW_original_bitstream3 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[65];
	lds R24,_SPI_data_buffer+65
	andi R24,64
	sts _RAW_original_bitstream3,R24
	.dbline 5146
; 	   RAW_copyright3 = COPYRIGHT_MASK & SPI_data_buffer[65];
	lds R24,_SPI_data_buffer+65
	andi R24,32
	sts _RAW_copyright3,R24
	.dbline 5147
; 	   RAW_DC_highpass_filter3 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[65];
	lds R24,_SPI_data_buffer+65
	andi R24,16
	sts _RAW_DC_highpass_filter3,R24
	.dbline 5148
; 	   RAW_bandwidth_lowpass_filter3 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[65];
	lds R24,_SPI_data_buffer+65
	andi R24,8
	sts _RAW_bandwidth_lowpass_filter3,R24
	.dbline 5149
; 	   RAW_LFE_lowpass_filter3 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[65];
	lds R24,_SPI_data_buffer+65
	andi R24,4
	sts _RAW_LFE_lowpass_filter3,R24
	.dbline 5150
; 	   RAW_surround_3db_attn3 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[65];
	lds R24,_SPI_data_buffer+65
	andi R24,2
	sts _RAW_surround_3db_attn3,R24
	.dbline 5151
; 	   RAW_surround_90_phase_shift3 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[65];
	lds R24,_SPI_data_buffer+65
	andi R24,1
	sts _RAW_surround_90_phase_shift3,R24
	.dbline 5154
; 		  
; 	   
; 	   if (RAW_extra_bitstream_mode1_3 != 0){
	lds R2,_RAW_extra_bitstream_mode1_3
	tst R2
	breq L1755
	.dbline 5154
	.dbline 5156
; 	   	  // bitstream information
; 		  RAW_DD_lt_rt_surround_mix3 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[48];
	lds R24,_SPI_data_buffer+48
	andi R24,56
	sts _RAW_DD_lt_rt_surround_mix3,R24
	.dbline 5157
; 	   	  RAW_DD_lt_rt_center_mix3 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[48];
	lds R24,_SPI_data_buffer+48
	andi R24,7
	sts _RAW_DD_lt_rt_center_mix3,R24
	.dbline 5158
; 	   	  RAW_DD_stereo_downmix3 = STEREO_DOWNMIX_MASK & SPI_data_buffer[49];
	lds R24,_SPI_data_buffer+49
	andi R24,192
	sts _RAW_DD_stereo_downmix3,R24
	.dbline 5159
; 	   	  RAW_DD_lo_ro_center_mix3 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[49];
	lds R24,_SPI_data_buffer+49
	andi R24,7
	sts _RAW_DD_lo_ro_center_mix3,R24
	.dbline 5160
; 	   	  RAW_DD_lo_ro_surround_mix3 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[49];
	lds R24,_SPI_data_buffer+49
	andi R24,56
	sts _RAW_DD_lo_ro_surround_mix3,R24
	.dbline 5161
; 	   	  }
L1755:
	.dbline 5162
; 	   if (RAW_extra_bitstream_mode2_3 != 0){
	lds R2,_RAW_extra_bitstream_mode2_3
	tst R2
	breq L1762
	.dbline 5162
	.dbline 5164
; 	   	  // bitstream #2 information
; 		  RAW_dolby_surround_ex3 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[64];
	lds R24,_SPI_data_buffer+64
	andi R24,96
	sts _RAW_dolby_surround_ex3,R24
	.dbline 5165
; 	   	  RAW_dolby_headphone3 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[64];
	lds R24,_SPI_data_buffer+64
	andi R24,24
	sts _RAW_dolby_headphone3,R24
	.dbline 5166
; 	   	  RAW_ad_converter3 = AD_CONVERTER_MASK & SPI_data_buffer[64];
	lds R24,_SPI_data_buffer+64
	andi R24,4
	sts _RAW_ad_converter3,R24
	.dbline 5167
; 	   	  RAW_dynamic_range_gain_exist3 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[64];
	lds R24,_SPI_data_buffer+64
	andi R24,2
	sts _RAW_dynamic_range_gain_exist3,R24
	.dbline 5168
; 	   	  RAW_compression_gain_exist3 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[64];
	lds R24,_SPI_data_buffer+64
	andi R24,1
	sts _RAW_compression_gain_exist3,R24
	.dbline 5169
; 	   	  RAW_dynamic_range_gain3 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[81];
	lds R24,_SPI_data_buffer+81
	andi R24,255
	sts _RAW_dynamic_range_gain3,R24
	.dbline 5170
; 	   	  RAW_compression_gain3 = COMPRESSION_GAIN_MASK & SPI_data_buffer[80];
	lds R24,_SPI_data_buffer+80
	andi R24,255
	sts _RAW_compression_gain3,R24
	.dbline 5171
; 	   	  }
L1762:
	.dbline 5172
; 	   if (RAW_audio_production_info3 != 0){
	lds R2,_RAW_audio_production_info3
	tst R2
	breq L1771
	.dbline 5172
	.dbline 5174
; 	   	  // audio production information
; 		  RAW_DD_mix_level3 = MIX_LEVEL_MASK & SPI_data_buffer[32];
	lds R24,_SPI_data_buffer+32
	andi R24,62
	sts _RAW_DD_mix_level3,R24
	.dbline 5175
; 	   	  RAW_DD_room_type3 = ROOM_TYPE_MASK & SPI_data_buffer[32];
	lds R24,_SPI_data_buffer+32
	andi R24,192
	sts _RAW_DD_room_type3,R24
	.dbline 5176
; 	   	  }
L1771:
	.dbline 5177
; 	   }
L1733:
	.dbline 5178
; 	if (ProgramNumber == NO4){
	lds R24,_ProgramNumber
	cpi R24,52
	breq X67
	xjmp L1775
X67:
	.dbline 5178
	.dbline 5179
; 	   RAW_DD_dialogue_normalization4 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[19];
	lds R24,_SPI_data_buffer+19
	andi R24,31
	sts _RAW_DD_dialogue_normalization4,R24
	.dbline 5180
; 	   RAW_dolby_bitstream_mode4 = BITSTREAM_MODE_MASK & SPI_data_buffer[18];
	lds R24,_SPI_data_buffer+18
	andi R24,112
	sts _RAW_dolby_bitstream_mode4,R24
	.dbline 5181
; 	   RAW_center_mixlevel4 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[18];
	lds R24,_SPI_data_buffer+18
	andi R24,12
	sts _RAW_center_mixlevel4,R24
	.dbline 5182
; 	   RAW_surround_mixlevel4 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[18];
	lds R24,_SPI_data_buffer+18
	andi R24,3
	sts _RAW_surround_mixlevel4,R24
	.dbline 5183
; 	   RAW_rf_overmodulation4 = RF_OVERMODULATION_MASK & SPI_data_buffer[35];
	lds R24,_SPI_data_buffer+35
	andi R24,128
	sts _RAW_rf_overmodulation4,R24
	.dbline 5184
; 	   RAW_dolby_surround_mode4 = SURROUND_MODE_MASK & SPI_data_buffer[35];
	lds R24,_SPI_data_buffer+35
	andi R24,64
	sts _RAW_dolby_surround_mode4,R24
	.dbline 5186
; 	    
; 	   RAW_begin_gain4_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[98];
	lds R24,_SPI_data_buffer+98
	andi R24,255
	sts _RAW_begin_gain4_1,R24
	.dbline 5187
; 	   RAW_begin_gain4_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[99];
	lds R24,_SPI_data_buffer+99
	andi R24,3
	sts _RAW_begin_gain4_2,R24
	.dbline 5189
; 	   
; 	   RAW_end_gain4_1 = END_GAIN_MASK1 & SPI_data_buffer[116];
	lds R24,_SPI_data_buffer+116
	andi R24,255
	sts _RAW_end_gain4_1,R24
	.dbline 5190
; 	   RAW_end_gain4_2 = END_GAIN_MASK2 & SPI_data_buffer[117];
	lds R24,_SPI_data_buffer+117
	andi R24,3
	sts _RAW_end_gain4_2,R24
	.dbline 5192
; 	   
; 	   RAW_extra_bitstream_mode1_4 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[50];
	lds R24,_SPI_data_buffer+50
	andi R24,128
	sts _RAW_extra_bitstream_mode1_4,R24
	.dbline 5193
; 	   RAW_extra_bitstream_mode2_4 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[66];
	lds R24,_SPI_data_buffer+66
	andi R24,128
	sts _RAW_extra_bitstream_mode2_4,R24
	.dbline 5194
; 	   RAW_audio_production_info4 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[34];
	lds R24,_SPI_data_buffer+34
	andi R24,1
	sts _RAW_audio_production_info4,R24
	.dbline 5196
;   
;    	   RAW_original_bitstream4 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[67];
	lds R24,_SPI_data_buffer+67
	andi R24,64
	sts _RAW_original_bitstream4,R24
	.dbline 5197
; 	   RAW_copyright4 = COPYRIGHT_MASK & SPI_data_buffer[67];
	lds R24,_SPI_data_buffer+67
	andi R24,32
	sts _RAW_copyright4,R24
	.dbline 5198
; 	   RAW_DC_highpass_filter4 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[67];
	lds R24,_SPI_data_buffer+67
	andi R24,16
	sts _RAW_DC_highpass_filter4,R24
	.dbline 5199
; 	   RAW_bandwidth_lowpass_filter4 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[67];
	lds R24,_SPI_data_buffer+67
	andi R24,8
	sts _RAW_bandwidth_lowpass_filter4,R24
	.dbline 5200
; 	   RAW_LFE_lowpass_filter4 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[67];
	lds R24,_SPI_data_buffer+67
	andi R24,4
	sts _RAW_LFE_lowpass_filter4,R24
	.dbline 5201
; 	   RAW_surround_3db_attn4 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[67];
	lds R24,_SPI_data_buffer+67
	andi R24,2
	sts _RAW_surround_3db_attn4,R24
	.dbline 5202
; 	   RAW_surround_90_phase_shift4 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[67];
	lds R24,_SPI_data_buffer+67
	andi R24,1
	sts _RAW_surround_90_phase_shift4,R24
	.dbline 5204
; 	   	  
; 	   if (RAW_extra_bitstream_mode1_4 != 0){
	lds R2,_RAW_extra_bitstream_mode1_4
	tst R2
	breq L1797
	.dbline 5204
	.dbline 5206
; 	   	  // bitstream information
; 		  RAW_DD_lt_rt_surround_mix4 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[50];
	lds R24,_SPI_data_buffer+50
	andi R24,56
	sts _RAW_DD_lt_rt_surround_mix4,R24
	.dbline 5207
; 	   	  RAW_DD_lt_rt_center_mix4 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[50];
	lds R24,_SPI_data_buffer+50
	andi R24,7
	sts _RAW_DD_lt_rt_center_mix4,R24
	.dbline 5208
; 	   	  RAW_DD_stereo_downmix4 = STEREO_DOWNMIX_MASK & SPI_data_buffer[51];
	lds R24,_SPI_data_buffer+51
	andi R24,192
	sts _RAW_DD_stereo_downmix4,R24
	.dbline 5209
; 	   	  RAW_DD_lo_ro_center_mix4 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[51];
	lds R24,_SPI_data_buffer+51
	andi R24,7
	sts _RAW_DD_lo_ro_center_mix4,R24
	.dbline 5210
; 	   	  RAW_DD_lo_ro_surround_mix4 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[51];
	lds R24,_SPI_data_buffer+51
	andi R24,56
	sts _RAW_DD_lo_ro_surround_mix4,R24
	.dbline 5211
; 	   	  }
L1797:
	.dbline 5212
; 	   if (RAW_extra_bitstream_mode2_4 != 0){
	lds R2,_RAW_extra_bitstream_mode2_4
	tst R2
	breq L1804
	.dbline 5212
	.dbline 5214
; 	   	  // bitstream #2 information
; 		  RAW_dolby_surround_ex4 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[66];
	lds R24,_SPI_data_buffer+66
	andi R24,96
	sts _RAW_dolby_surround_ex4,R24
	.dbline 5215
; 	   	  RAW_dolby_headphone4 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[66];
	lds R24,_SPI_data_buffer+66
	andi R24,24
	sts _RAW_dolby_headphone4,R24
	.dbline 5216
; 	   	  RAW_ad_converter4 = AD_CONVERTER_MASK & SPI_data_buffer[66];
	lds R24,_SPI_data_buffer+66
	andi R24,4
	sts _RAW_ad_converter4,R24
	.dbline 5217
; 	   	  RAW_dynamic_range_gain_exist4 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[66];
	lds R24,_SPI_data_buffer+66
	andi R24,2
	sts _RAW_dynamic_range_gain_exist4,R24
	.dbline 5218
; 	   	  RAW_compression_gain_exist4 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[66];
	lds R24,_SPI_data_buffer+66
	andi R24,1
	sts _RAW_compression_gain_exist4,R24
	.dbline 5219
; 	   	  RAW_dynamic_range_gain4 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[83];
	lds R24,_SPI_data_buffer+83
	andi R24,255
	sts _RAW_dynamic_range_gain4,R24
	.dbline 5220
; 	   	  RAW_compression_gain4 = COMPRESSION_GAIN_MASK & SPI_data_buffer[82];
	lds R24,_SPI_data_buffer+82
	andi R24,255
	sts _RAW_compression_gain4,R24
	.dbline 5221
; 	   	  }
L1804:
	.dbline 5222
; 	   if (RAW_audio_production_info4 != 0){
	lds R2,_RAW_audio_production_info4
	tst R2
	breq L1813
	.dbline 5222
	.dbline 5224
; 	   	  // audio production information
; 		  RAW_DD_mix_level4 = MIX_LEVEL_MASK & SPI_data_buffer[34];
	lds R24,_SPI_data_buffer+34
	andi R24,62
	sts _RAW_DD_mix_level4,R24
	.dbline 5225
; 	   	  RAW_DD_room_type4 = ROOM_TYPE_MASK & SPI_data_buffer[34];
	lds R24,_SPI_data_buffer+34
	andi R24,192
	sts _RAW_DD_room_type4,R24
	.dbline 5226
; 	   	  }
L1813:
	.dbline 5227
; 	   }
L1775:
	.dbline 5228
; 	if (ProgramNumber == NO5){
	lds R24,_ProgramNumber
	cpi R24,53
	breq X68
	xjmp L1817
X68:
	.dbline 5228
	.dbline 5229
; 	   RAW_DD_dialogue_normalization5 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[21];
	lds R24,_SPI_data_buffer+21
	andi R24,31
	sts _RAW_DD_dialogue_normalization5,R24
	.dbline 5230
; 	   RAW_dolby_bitstream_mode5 = BITSTREAM_MODE_MASK & SPI_data_buffer[20];
	lds R24,_SPI_data_buffer+20
	andi R24,112
	sts _RAW_dolby_bitstream_mode5,R24
	.dbline 5231
; 	   RAW_center_mixlevel5 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[20];
	lds R24,_SPI_data_buffer+20
	andi R24,12
	sts _RAW_center_mixlevel5,R24
	.dbline 5232
; 	   RAW_surround_mixlevel5 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[20];
	lds R24,_SPI_data_buffer+20
	andi R24,3
	sts _RAW_surround_mixlevel5,R24
	.dbline 5233
; 	   RAW_rf_overmodulation5 = RF_OVERMODULATION_MASK & SPI_data_buffer[37];
	lds R24,_SPI_data_buffer+37
	andi R24,128
	sts _RAW_rf_overmodulation5,R24
	.dbline 5234
; 	   RAW_dolby_surround_mode5 = SURROUND_MODE_MASK & SPI_data_buffer[37];
	lds R24,_SPI_data_buffer+37
	andi R24,64
	sts _RAW_dolby_surround_mode5,R24
	.dbline 5236
; 	   
; 	   RAW_begin_gain5_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[100];
	lds R24,_SPI_data_buffer+100
	andi R24,255
	sts _RAW_begin_gain5_1,R24
	.dbline 5237
; 	   RAW_begin_gain5_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[101];
	lds R24,_SPI_data_buffer+101
	andi R24,3
	sts _RAW_begin_gain5_2,R24
	.dbline 5239
; 	   
; 	   RAW_end_gain5_1 = END_GAIN_MASK1 & SPI_data_buffer[118];
	lds R24,_SPI_data_buffer+118
	andi R24,255
	sts _RAW_end_gain5_1,R24
	.dbline 5240
; 	   RAW_end_gain5_2 = END_GAIN_MASK2 & SPI_data_buffer[119];
	lds R24,_SPI_data_buffer+119
	andi R24,3
	sts _RAW_end_gain5_2,R24
	.dbline 5242
; 	   
; 	   RAW_audio_production_info5 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[36];
	lds R24,_SPI_data_buffer+36
	andi R24,1
	sts _RAW_audio_production_info5,R24
	.dbline 5243
; 	   RAW_extra_bitstream_mode1_5 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[52];
	lds R24,_SPI_data_buffer+52
	andi R24,128
	sts _RAW_extra_bitstream_mode1_5,R24
	.dbline 5244
; 	   RAW_extra_bitstream_mode2_5 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[68];
	lds R24,_SPI_data_buffer+68
	andi R24,128
	sts _RAW_extra_bitstream_mode2_5,R24
	.dbline 5246
; 	   
; 	   RAW_original_bitstream5 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[69];
	lds R24,_SPI_data_buffer+69
	andi R24,64
	sts _RAW_original_bitstream5,R24
	.dbline 5247
; 	   RAW_copyright5 = COPYRIGHT_MASK & SPI_data_buffer[69];
	lds R24,_SPI_data_buffer+69
	andi R24,32
	sts _RAW_copyright5,R24
	.dbline 5248
; 	   RAW_DC_highpass_filter5 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[69];
	lds R24,_SPI_data_buffer+69
	andi R24,16
	sts _RAW_DC_highpass_filter5,R24
	.dbline 5249
; 	   RAW_bandwidth_lowpass_filter5 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[69];
	lds R24,_SPI_data_buffer+69
	andi R24,8
	sts _RAW_bandwidth_lowpass_filter5,R24
	.dbline 5250
; 	   RAW_LFE_lowpass_filter5 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[69];
	lds R24,_SPI_data_buffer+69
	andi R24,4
	sts _RAW_LFE_lowpass_filter5,R24
	.dbline 5251
; 	   RAW_surround_3db_attn5 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[69];
	lds R24,_SPI_data_buffer+69
	andi R24,2
	sts _RAW_surround_3db_attn5,R24
	.dbline 5252
; 	   RAW_surround_90_phase_shift5 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[69];
	lds R24,_SPI_data_buffer+69
	andi R24,1
	sts _RAW_surround_90_phase_shift5,R24
	.dbline 5254
; 	   
; 	   if (RAW_extra_bitstream_mode1_5 != 0){
	lds R2,_RAW_extra_bitstream_mode1_5
	tst R2
	breq L1839
	.dbline 5254
	.dbline 5256
; 	   	  // bitstream information
; 		  RAW_DD_lt_rt_surround_mix5 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[52];
	lds R24,_SPI_data_buffer+52
	andi R24,56
	sts _RAW_DD_lt_rt_surround_mix5,R24
	.dbline 5257
; 	   	  RAW_DD_lt_rt_center_mix5 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[52];
	lds R24,_SPI_data_buffer+52
	andi R24,7
	sts _RAW_DD_lt_rt_center_mix5,R24
	.dbline 5258
; 	   	  RAW_DD_stereo_downmix5 = STEREO_DOWNMIX_MASK & SPI_data_buffer[53];
	lds R24,_SPI_data_buffer+53
	andi R24,192
	sts _RAW_DD_stereo_downmix5,R24
	.dbline 5259
; 	   	  RAW_DD_lo_ro_center_mix5 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[53];
	lds R24,_SPI_data_buffer+53
	andi R24,7
	sts _RAW_DD_lo_ro_center_mix5,R24
	.dbline 5260
; 	   	  RAW_DD_lo_ro_surround_mix5 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[53];
	lds R24,_SPI_data_buffer+53
	andi R24,56
	sts _RAW_DD_lo_ro_surround_mix5,R24
	.dbline 5261
; 	   	  }
L1839:
	.dbline 5262
; 	   if (RAW_extra_bitstream_mode2_5 != 0){
	lds R2,_RAW_extra_bitstream_mode2_5
	tst R2
	breq L1846
	.dbline 5262
	.dbline 5264
; 	   	  // bitstream #2 information
; 		  RAW_dolby_surround_ex5 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[68];
	lds R24,_SPI_data_buffer+68
	andi R24,96
	sts _RAW_dolby_surround_ex5,R24
	.dbline 5265
; 	   	  RAW_dolby_headphone5 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[68];
	lds R24,_SPI_data_buffer+68
	andi R24,24
	sts _RAW_dolby_headphone5,R24
	.dbline 5266
; 	   	  RAW_ad_converter5 = AD_CONVERTER_MASK & SPI_data_buffer[68];
	lds R24,_SPI_data_buffer+68
	andi R24,4
	sts _RAW_ad_converter5,R24
	.dbline 5267
; 	   	  RAW_dynamic_range_gain_exist5 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[68];
	lds R24,_SPI_data_buffer+68
	andi R24,2
	sts _RAW_dynamic_range_gain_exist5,R24
	.dbline 5268
; 	   	  RAW_compression_gain_exist5 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[68];
	lds R24,_SPI_data_buffer+68
	andi R24,1
	sts _RAW_compression_gain_exist5,R24
	.dbline 5269
; 	   	  RAW_dynamic_range_gain5 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[85];
	lds R24,_SPI_data_buffer+85
	andi R24,255
	sts _RAW_dynamic_range_gain5,R24
	.dbline 5270
; 	   	  RAW_compression_gain5 = COMPRESSION_GAIN_MASK & SPI_data_buffer[84];
	lds R24,_SPI_data_buffer+84
	andi R24,255
	sts _RAW_compression_gain5,R24
	.dbline 5271
; 	   	  }
L1846:
	.dbline 5272
; 	   if (RAW_audio_production_info5 != 0){
	lds R2,_RAW_audio_production_info5
	tst R2
	breq L1855
	.dbline 5272
	.dbline 5274
; 	   	  // audio production information
; 		  RAW_DD_mix_level5 = MIX_LEVEL_MASK & SPI_data_buffer[36];
	lds R24,_SPI_data_buffer+36
	andi R24,62
	sts _RAW_DD_mix_level5,R24
	.dbline 5275
; 	   	  RAW_DD_room_type5 = ROOM_TYPE_MASK & SPI_data_buffer[36];
	lds R24,_SPI_data_buffer+36
	andi R24,192
	sts _RAW_DD_room_type5,R24
	.dbline 5276
; 	   	  }
L1855:
	.dbline 5277
; 	   }
L1817:
	.dbline 5278
; 	if (ProgramNumber == NO6){
	lds R24,_ProgramNumber
	cpi R24,54
	breq X69
	xjmp L1859
X69:
	.dbline 5278
	.dbline 5279
; 	   RAW_DD_dialogue_normalization6 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[23];
	lds R24,_SPI_data_buffer+23
	andi R24,31
	sts _RAW_DD_dialogue_normalization6,R24
	.dbline 5280
; 	   RAW_dolby_bitstream_mode6 = BITSTREAM_MODE_MASK & SPI_data_buffer[22];
	lds R24,_SPI_data_buffer+22
	andi R24,112
	sts _RAW_dolby_bitstream_mode6,R24
	.dbline 5281
; 	   RAW_center_mixlevel6 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[22];
	lds R24,_SPI_data_buffer+22
	andi R24,12
	sts _RAW_center_mixlevel6,R24
	.dbline 5282
; 	   RAW_surround_mixlevel6 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[22];
	lds R24,_SPI_data_buffer+22
	andi R24,3
	sts _RAW_surround_mixlevel6,R24
	.dbline 5283
; 	   RAW_rf_overmodulation6 = RF_OVERMODULATION_MASK & SPI_data_buffer[39];
	lds R24,_SPI_data_buffer+39
	andi R24,128
	sts _RAW_rf_overmodulation6,R24
	.dbline 5284
; 	   RAW_dolby_surround_mode6 = SURROUND_MODE_MASK & SPI_data_buffer[39];
	lds R24,_SPI_data_buffer+39
	andi R24,64
	sts _RAW_dolby_surround_mode6,R24
	.dbline 5286
; 	   
; 	   RAW_begin_gain6_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[102];
	lds R24,_SPI_data_buffer+102
	andi R24,255
	sts _RAW_begin_gain6_1,R24
	.dbline 5287
; 	   RAW_begin_gain6_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[103];
	lds R24,_SPI_data_buffer+103
	andi R24,3
	sts _RAW_begin_gain6_2,R24
	.dbline 5289
; 	   
; 	   RAW_end_gain6_1 = END_GAIN_MASK1 & SPI_data_buffer[120];
	lds R24,_SPI_data_buffer+120
	andi R24,255
	sts _RAW_end_gain6_1,R24
	.dbline 5290
; 	   RAW_end_gain6_2 = END_GAIN_MASK2 & SPI_data_buffer[121];
	lds R24,_SPI_data_buffer+121
	andi R24,3
	sts _RAW_end_gain6_2,R24
	.dbline 5292
; 	   
; 	   RAW_audio_production_info6 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[38];
	lds R24,_SPI_data_buffer+38
	andi R24,1
	sts _RAW_audio_production_info6,R24
	.dbline 5293
; 	   RAW_extra_bitstream_mode1_6 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[54];
	lds R24,_SPI_data_buffer+54
	andi R24,128
	sts _RAW_extra_bitstream_mode1_6,R24
	.dbline 5294
; 	   RAW_extra_bitstream_mode2_6 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[70];
	lds R24,_SPI_data_buffer+70
	andi R24,128
	sts _RAW_extra_bitstream_mode2_6,R24
	.dbline 5296
; 	   
; 	   RAW_original_bitstream6 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[71];
	lds R24,_SPI_data_buffer+71
	andi R24,64
	sts _RAW_original_bitstream6,R24
	.dbline 5297
; 	   RAW_copyright6 = COPYRIGHT_MASK & SPI_data_buffer[71];
	lds R24,_SPI_data_buffer+71
	andi R24,32
	sts _RAW_copyright6,R24
	.dbline 5298
; 	   RAW_DC_highpass_filter6 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[71];
	lds R24,_SPI_data_buffer+71
	andi R24,16
	sts _RAW_DC_highpass_filter6,R24
	.dbline 5299
; 	   RAW_bandwidth_lowpass_filter6 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[71];
	lds R24,_SPI_data_buffer+71
	andi R24,8
	sts _RAW_bandwidth_lowpass_filter6,R24
	.dbline 5300
; 	   RAW_LFE_lowpass_filter6 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[71];
	lds R24,_SPI_data_buffer+71
	andi R24,4
	sts _RAW_LFE_lowpass_filter6,R24
	.dbline 5301
; 	   RAW_surround_3db_attn6 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[71];
	lds R24,_SPI_data_buffer+71
	andi R24,2
	sts _RAW_surround_3db_attn6,R24
	.dbline 5302
; 	   RAW_surround_90_phase_shift6 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[71];
	lds R24,_SPI_data_buffer+71
	andi R24,1
	sts _RAW_surround_90_phase_shift6,R24
	.dbline 5304
; 		
; 	   if (RAW_extra_bitstream_mode1_6 != 0){
	lds R2,_RAW_extra_bitstream_mode1_6
	tst R2
	breq L1881
	.dbline 5304
	.dbline 5306
; 	   	  // bitstream information
; 		  RAW_DD_lt_rt_surround_mix6 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[54];
	lds R24,_SPI_data_buffer+54
	andi R24,56
	sts _RAW_DD_lt_rt_surround_mix6,R24
	.dbline 5307
; 	   	  RAW_DD_lt_rt_center_mix6 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[54];
	lds R24,_SPI_data_buffer+54
	andi R24,7
	sts _RAW_DD_lt_rt_center_mix6,R24
	.dbline 5308
; 	   	  RAW_DD_stereo_downmix6 = STEREO_DOWNMIX_MASK & SPI_data_buffer[55];
	lds R24,_SPI_data_buffer+55
	andi R24,192
	sts _RAW_DD_stereo_downmix6,R24
	.dbline 5309
; 	   	  RAW_DD_lo_ro_center_mix6 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[55];
	lds R24,_SPI_data_buffer+55
	andi R24,7
	sts _RAW_DD_lo_ro_center_mix6,R24
	.dbline 5310
; 	   	  RAW_DD_lo_ro_surround_mix6 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[55];
	lds R24,_SPI_data_buffer+55
	andi R24,56
	sts _RAW_DD_lo_ro_surround_mix6,R24
	.dbline 5311
; 	   	  }
L1881:
	.dbline 5312
; 	   if (RAW_extra_bitstream_mode2_6 != 0){
	lds R2,_RAW_extra_bitstream_mode2_6
	tst R2
	breq L1888
	.dbline 5312
	.dbline 5314
; 	   	  // bitstream #2 information
; 		  RAW_dolby_surround_ex6 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[70];
	lds R24,_SPI_data_buffer+70
	andi R24,96
	sts _RAW_dolby_surround_ex6,R24
	.dbline 5315
; 	   	  RAW_dolby_headphone6 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[70];
	lds R24,_SPI_data_buffer+70
	andi R24,24
	sts _RAW_dolby_headphone6,R24
	.dbline 5316
; 	   	  RAW_ad_converter6 = AD_CONVERTER_MASK & SPI_data_buffer[70];
	lds R24,_SPI_data_buffer+70
	andi R24,4
	sts _RAW_ad_converter6,R24
	.dbline 5317
; 	   	  RAW_dynamic_range_gain_exist6 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[70];
	lds R24,_SPI_data_buffer+70
	andi R24,2
	sts _RAW_dynamic_range_gain_exist6,R24
	.dbline 5318
; 	   	  RAW_compression_gain_exist6 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[70];
	lds R24,_SPI_data_buffer+70
	andi R24,1
	sts _RAW_compression_gain_exist6,R24
	.dbline 5319
; 	   	  RAW_dynamic_range_gain6 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[87];
	lds R24,_SPI_data_buffer+87
	andi R24,255
	sts _RAW_dynamic_range_gain6,R24
	.dbline 5320
; 	   	  RAW_compression_gain6 = COMPRESSION_GAIN_MASK & SPI_data_buffer[86];
	lds R24,_SPI_data_buffer+86
	andi R24,255
	sts _RAW_compression_gain6,R24
	.dbline 5321
; 	   	  }
L1888:
	.dbline 5322
; 	   if (RAW_audio_production_info6 != 0){
	lds R2,_RAW_audio_production_info6
	tst R2
	breq L1897
	.dbline 5322
	.dbline 5324
; 	   	  // audio production information
; 		  RAW_DD_mix_level6 = MIX_LEVEL_MASK & SPI_data_buffer[38];
	lds R24,_SPI_data_buffer+38
	andi R24,62
	sts _RAW_DD_mix_level6,R24
	.dbline 5325
; 	   	  RAW_DD_room_type6 = ROOM_TYPE_MASK & SPI_data_buffer[38];
	lds R24,_SPI_data_buffer+38
	andi R24,192
	sts _RAW_DD_room_type6,R24
	.dbline 5326
; 	   	  }
L1897:
	.dbline 5327
; 	   }
L1859:
	.dbline 5328
; 	if (ProgramNumber == NO7){
	lds R24,_ProgramNumber
	cpi R24,55
	breq X70
	xjmp L1901
X70:
	.dbline 5328
	.dbline 5329
; 	   RAW_DD_dialogue_normalization7 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[25];
	lds R24,_SPI_data_buffer+25
	andi R24,31
	sts _RAW_DD_dialogue_normalization7,R24
	.dbline 5330
; 	   RAW_dolby_bitstream_mode7 = BITSTREAM_MODE_MASK & SPI_data_buffer[24];
	lds R24,_SPI_data_buffer+24
	andi R24,112
	sts _RAW_dolby_bitstream_mode7,R24
	.dbline 5331
; 	   RAW_center_mixlevel7 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[24];
	lds R24,_SPI_data_buffer+24
	andi R24,12
	sts _RAW_center_mixlevel7,R24
	.dbline 5332
; 	   RAW_surround_mixlevel7 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[24];
	lds R24,_SPI_data_buffer+24
	andi R24,3
	sts _RAW_surround_mixlevel7,R24
	.dbline 5333
; 	   RAW_rf_overmodulation7 = RF_OVERMODULATION_MASK & SPI_data_buffer[41];
	lds R24,_SPI_data_buffer+41
	andi R24,128
	sts _RAW_rf_overmodulation7,R24
	.dbline 5334
; 	   RAW_dolby_surround_mode7 = SURROUND_MODE_MASK & SPI_data_buffer[41];
	lds R24,_SPI_data_buffer+41
	andi R24,64
	sts _RAW_dolby_surround_mode7,R24
	.dbline 5336
; 	   
; 	   RAW_begin_gain7_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[104];
	lds R24,_SPI_data_buffer+104
	andi R24,255
	sts _RAW_begin_gain7_1,R24
	.dbline 5337
; 	   RAW_begin_gain7_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[105];
	lds R24,_SPI_data_buffer+105
	andi R24,3
	sts _RAW_begin_gain7_2,R24
	.dbline 5339
; 	   
; 	   RAW_end_gain7_1 = END_GAIN_MASK1 & SPI_data_buffer[122];
	lds R24,_SPI_data_buffer+122
	andi R24,255
	sts _RAW_end_gain7_1,R24
	.dbline 5340
; 	   RAW_end_gain7_2 = END_GAIN_MASK2 & SPI_data_buffer[123];
	lds R24,_SPI_data_buffer+123
	andi R24,3
	sts _RAW_end_gain7_2,R24
	.dbline 5342
; 	   
; 	   RAW_audio_production_info7 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[40];
	lds R24,_SPI_data_buffer+40
	andi R24,1
	sts _RAW_audio_production_info7,R24
	.dbline 5343
; 	   RAW_extra_bitstream_mode1_7 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[56];
	lds R24,_SPI_data_buffer+56
	andi R24,128
	sts _RAW_extra_bitstream_mode1_7,R24
	.dbline 5344
; 	   RAW_extra_bitstream_mode2_7 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[72];
	lds R24,_SPI_data_buffer+72
	andi R24,128
	sts _RAW_extra_bitstream_mode2_7,R24
	.dbline 5346
; 	   
; 	   RAW_original_bitstream7 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[73];
	lds R24,_SPI_data_buffer+73
	andi R24,64
	sts _RAW_original_bitstream7,R24
	.dbline 5347
; 	   RAW_copyright7 = COPYRIGHT_MASK & SPI_data_buffer[73];
	lds R24,_SPI_data_buffer+73
	andi R24,32
	sts _RAW_copyright7,R24
	.dbline 5348
; 	   RAW_DC_highpass_filter7 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[73];
	lds R24,_SPI_data_buffer+73
	andi R24,16
	sts _RAW_DC_highpass_filter7,R24
	.dbline 5349
; 	   RAW_bandwidth_lowpass_filter7 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[73];
	lds R24,_SPI_data_buffer+73
	andi R24,8
	sts _RAW_bandwidth_lowpass_filter7,R24
	.dbline 5350
; 	   RAW_LFE_lowpass_filter7 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[73];
	lds R24,_SPI_data_buffer+73
	andi R24,4
	sts _RAW_LFE_lowpass_filter7,R24
	.dbline 5351
; 	   RAW_surround_3db_attn7 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[73];
	lds R24,_SPI_data_buffer+73
	andi R24,2
	sts _RAW_surround_3db_attn7,R24
	.dbline 5352
; 	   RAW_surround_90_phase_shift7 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[73];
	lds R24,_SPI_data_buffer+73
	andi R24,1
	sts _RAW_surround_90_phase_shift7,R24
	.dbline 5354
; 	   
; 	   if (RAW_extra_bitstream_mode1_7 != 0){
	lds R2,_RAW_extra_bitstream_mode1_7
	tst R2
	breq L1923
	.dbline 5354
	.dbline 5356
; 	   	  // bitstream information
; 		  RAW_DD_lt_rt_surround_mix7 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[56];
	lds R24,_SPI_data_buffer+56
	andi R24,56
	sts _RAW_DD_lt_rt_surround_mix7,R24
	.dbline 5357
; 	   	  RAW_DD_lt_rt_center_mix7 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[56];
	lds R24,_SPI_data_buffer+56
	andi R24,7
	sts _RAW_DD_lt_rt_center_mix7,R24
	.dbline 5358
; 	   	  RAW_DD_stereo_downmix7 = STEREO_DOWNMIX_MASK & SPI_data_buffer[57];
	lds R24,_SPI_data_buffer+57
	andi R24,192
	sts _RAW_DD_stereo_downmix7,R24
	.dbline 5359
; 	   	  RAW_DD_lo_ro_center_mix7 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[57];
	lds R24,_SPI_data_buffer+57
	andi R24,7
	sts _RAW_DD_lo_ro_center_mix7,R24
	.dbline 5360
; 	   	  RAW_DD_lo_ro_surround_mix7 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[57];
	lds R24,_SPI_data_buffer+57
	andi R24,56
	sts _RAW_DD_lo_ro_surround_mix7,R24
	.dbline 5361
; 	   	  }
L1923:
	.dbline 5362
; 	  if (RAW_extra_bitstream_mode2_7 != 0){
	lds R2,_RAW_extra_bitstream_mode2_7
	tst R2
	breq L1930
	.dbline 5362
	.dbline 5364
; 	   	  // bitstream #2 information
; 		  RAW_dolby_surround_ex7 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[72];
	lds R24,_SPI_data_buffer+72
	andi R24,96
	sts _RAW_dolby_surround_ex7,R24
	.dbline 5365
; 	   	  RAW_dolby_headphone7 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[72];
	lds R24,_SPI_data_buffer+72
	andi R24,24
	sts _RAW_dolby_headphone7,R24
	.dbline 5366
; 	   	  RAW_ad_converter7 = AD_CONVERTER_MASK & SPI_data_buffer[72];
	lds R24,_SPI_data_buffer+72
	andi R24,4
	sts _RAW_ad_converter7,R24
	.dbline 5367
; 	   	  RAW_dynamic_range_gain_exist7 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[72];
	lds R24,_SPI_data_buffer+72
	andi R24,2
	sts _RAW_dynamic_range_gain_exist7,R24
	.dbline 5368
; 	   	  RAW_compression_gain_exist7 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[72];
	lds R24,_SPI_data_buffer+72
	andi R24,1
	sts _RAW_compression_gain_exist7,R24
	.dbline 5369
; 	   	  RAW_dynamic_range_gain7 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[89];
	lds R24,_SPI_data_buffer+89
	andi R24,255
	sts _RAW_dynamic_range_gain7,R24
	.dbline 5370
; 	   	  RAW_compression_gain7 = COMPRESSION_GAIN_MASK & SPI_data_buffer[88];
	lds R24,_SPI_data_buffer+88
	andi R24,255
	sts _RAW_compression_gain7,R24
	.dbline 5371
; 	   	  }
L1930:
	.dbline 5372
; 	    if (RAW_audio_production_info7 != 0){
	lds R2,_RAW_audio_production_info7
	tst R2
	breq L1939
	.dbline 5372
	.dbline 5374
; 	   	  // audio production information
; 		  RAW_DD_mix_level7 = MIX_LEVEL_MASK & SPI_data_buffer[40];
	lds R24,_SPI_data_buffer+40
	andi R24,62
	sts _RAW_DD_mix_level7,R24
	.dbline 5375
; 	   	  RAW_DD_room_type7 = ROOM_TYPE_MASK & SPI_data_buffer[40];
	lds R24,_SPI_data_buffer+40
	andi R24,192
	sts _RAW_DD_room_type7,R24
	.dbline 5376
; 	   	  }
L1939:
	.dbline 5377
; 	   }
L1901:
	.dbline 5378
; 	if (ProgramNumber == NO8){
	lds R24,_ProgramNumber
	cpi R24,56
	breq X71
	xjmp L1943
X71:
	.dbline 5378
	.dbline 5379
; 	   RAW_DD_dialogue_normalization8 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[27];
	lds R24,_SPI_data_buffer+27
	andi R24,31
	sts _RAW_DD_dialogue_normalization8,R24
	.dbline 5380
; 	   RAW_dolby_bitstream_mode8 = BITSTREAM_MODE_MASK & SPI_data_buffer[26];
	lds R24,_SPI_data_buffer+26
	andi R24,112
	sts _RAW_dolby_bitstream_mode8,R24
	.dbline 5381
; 	   RAW_center_mixlevel8 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[26];
	lds R24,_SPI_data_buffer+26
	andi R24,12
	sts _RAW_center_mixlevel8,R24
	.dbline 5382
; 	   RAW_surround_mixlevel8 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[26];
	lds R24,_SPI_data_buffer+26
	andi R24,3
	sts _RAW_surround_mixlevel8,R24
	.dbline 5383
; 	   RAW_rf_overmodulation8 = RF_OVERMODULATION_MASK & SPI_data_buffer[43];
	lds R24,_SPI_data_buffer+43
	andi R24,128
	sts _RAW_rf_overmodulation8,R24
	.dbline 5384
; 	   RAW_dolby_surround_mode8 = SURROUND_MODE_MASK & SPI_data_buffer[43];
	lds R24,_SPI_data_buffer+43
	andi R24,64
	sts _RAW_dolby_surround_mode8,R24
	.dbline 5386
; 	   
; 	   RAW_begin_gain8_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[106];
	lds R24,_SPI_data_buffer+106
	andi R24,255
	sts _RAW_begin_gain8_1,R24
	.dbline 5387
; 	   RAW_begin_gain8_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[107];
	lds R24,_SPI_data_buffer+107
	andi R24,3
	sts _RAW_begin_gain8_2,R24
	.dbline 5389
; 	   
; 	   RAW_end_gain8_1 = END_GAIN_MASK1 & SPI_data_buffer[124];
	lds R24,_SPI_data_buffer+124
	andi R24,255
	sts _RAW_end_gain8_1,R24
	.dbline 5390
; 	   RAW_end_gain8_2 = END_GAIN_MASK2 & SPI_data_buffer[125];
	lds R24,_SPI_data_buffer+125
	andi R24,3
	sts _RAW_end_gain8_2,R24
	.dbline 5392
; 	   
; 	   RAW_audio_production_info8 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[42];
	lds R24,_SPI_data_buffer+42
	andi R24,1
	sts _RAW_audio_production_info8,R24
	.dbline 5393
; 	   RAW_extra_bitstream_mode1_8 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[58];
	lds R24,_SPI_data_buffer+58
	andi R24,128
	sts _RAW_extra_bitstream_mode1_8,R24
	.dbline 5394
; 	   RAW_extra_bitstream_mode2_8 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[74];
	lds R24,_SPI_data_buffer+74
	andi R24,128
	sts _RAW_extra_bitstream_mode2_8,R24
	.dbline 5396
; 	   
; 	   RAW_original_bitstream8 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[75];
	lds R24,_SPI_data_buffer+75
	andi R24,64
	sts _RAW_original_bitstream8,R24
	.dbline 5397
; 	   RAW_copyright8 = COPYRIGHT_MASK & SPI_data_buffer[75];
	lds R24,_SPI_data_buffer+75
	andi R24,32
	sts _RAW_copyright8,R24
	.dbline 5398
; 	   RAW_DC_highpass_filter8 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[75];
	lds R24,_SPI_data_buffer+75
	andi R24,16
	sts _RAW_DC_highpass_filter8,R24
	.dbline 5399
; 	   RAW_bandwidth_lowpass_filter8 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[75];
	lds R24,_SPI_data_buffer+75
	andi R24,8
	sts _RAW_bandwidth_lowpass_filter8,R24
	.dbline 5400
; 	   RAW_LFE_lowpass_filter8 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[75];
	lds R24,_SPI_data_buffer+75
	andi R24,4
	sts _RAW_LFE_lowpass_filter8,R24
	.dbline 5401
; 	   RAW_surround_3db_attn8 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[75];
	lds R24,_SPI_data_buffer+75
	andi R24,2
	sts _RAW_surround_3db_attn8,R24
	.dbline 5402
; 	   RAW_surround_90_phase_shift8 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[75];
	lds R24,_SPI_data_buffer+75
	andi R24,1
	sts _RAW_surround_90_phase_shift8,R24
	.dbline 5404
; 	   
; 	   if (RAW_extra_bitstream_mode1_8 != 0){
	lds R2,_RAW_extra_bitstream_mode1_8
	tst R2
	breq L1965
	.dbline 5404
	.dbline 5406
; 	   	  // bitstream information
; 		  RAW_DD_lt_rt_surround_mix8 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[58];
	lds R24,_SPI_data_buffer+58
	andi R24,56
	sts _RAW_DD_lt_rt_surround_mix8,R24
	.dbline 5407
; 	   	  RAW_DD_lt_rt_center_mix8 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[58];
	lds R24,_SPI_data_buffer+58
	andi R24,7
	sts _RAW_DD_lt_rt_center_mix8,R24
	.dbline 5408
; 	   	  RAW_DD_stereo_downmix8 = STEREO_DOWNMIX_MASK & SPI_data_buffer[59];
	lds R24,_SPI_data_buffer+59
	andi R24,192
	sts _RAW_DD_stereo_downmix8,R24
	.dbline 5409
; 	   	  RAW_DD_lo_ro_center_mix8 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[59];
	lds R24,_SPI_data_buffer+59
	andi R24,7
	sts _RAW_DD_lo_ro_center_mix8,R24
	.dbline 5410
; 	   	  RAW_DD_lo_ro_surround_mix8 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[59];
	lds R24,_SPI_data_buffer+59
	andi R24,56
	sts _RAW_DD_lo_ro_surround_mix8,R24
	.dbline 5411
; 	   	  }
L1965:
	.dbline 5412
; 	   if (RAW_extra_bitstream_mode2_8 != 0){
	lds R2,_RAW_extra_bitstream_mode2_8
	tst R2
	breq L1972
	.dbline 5412
	.dbline 5414
; 	   	  // bitstream #2 information
; 		  RAW_dolby_surround_ex8 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[74];
	lds R24,_SPI_data_buffer+74
	andi R24,96
	sts _RAW_dolby_surround_ex8,R24
	.dbline 5415
; 	   	  RAW_dolby_headphone8 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[74];
	lds R24,_SPI_data_buffer+74
	andi R24,24
	sts _RAW_dolby_headphone8,R24
	.dbline 5416
; 	   	  RAW_ad_converter8 = AD_CONVERTER_MASK & SPI_data_buffer[74];
	lds R24,_SPI_data_buffer+74
	andi R24,4
	sts _RAW_ad_converter8,R24
	.dbline 5417
; 	   	  RAW_dynamic_range_gain_exist8 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[74];
	lds R24,_SPI_data_buffer+74
	andi R24,2
	sts _RAW_dynamic_range_gain_exist8,R24
	.dbline 5418
; 	   	  RAW_compression_gain_exist8 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[74];
	lds R24,_SPI_data_buffer+74
	andi R24,1
	sts _RAW_compression_gain_exist8,R24
	.dbline 5419
; 	   	  RAW_dynamic_range_gain8 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[91];
	lds R24,_SPI_data_buffer+91
	andi R24,255
	sts _RAW_dynamic_range_gain8,R24
	.dbline 5420
; 	   	  RAW_compression_gain8 = COMPRESSION_GAIN_MASK & SPI_data_buffer[90];
	lds R24,_SPI_data_buffer+90
	andi R24,255
	sts _RAW_compression_gain8,R24
	.dbline 5421
; 	   	  }
L1972:
	.dbline 5422
; 	    if (RAW_audio_production_info8 != 0){
	lds R2,_RAW_audio_production_info8
	tst R2
	breq L1981
	.dbline 5422
	.dbline 5424
; 	   	  // audio production information
; 		  RAW_DD_mix_level8 = MIX_LEVEL_MASK & SPI_data_buffer[42];
	lds R24,_SPI_data_buffer+42
	andi R24,62
	sts _RAW_DD_mix_level8,R24
	.dbline 5425
; 	   	  RAW_DD_room_type8 = ROOM_TYPE_MASK & SPI_data_buffer[42];
	lds R24,_SPI_data_buffer+42
	andi R24,192
	sts _RAW_DD_room_type8,R24
	.dbline 5426
; 	   	  }
L1981:
	.dbline 5427
; 	   }
L1943:
	.dbline 5429
	lds R24,_SPI_data_buffer+4
	andi R24,127
	sts _RAW_DD_description1,R24
	.dbline 5430
	lds R24,_SPI_data_buffer+5
	andi R24,127
	sts _RAW_DD_description2,R24
	.dbline 5431
	lds R24,_SPI_data_buffer+6
	andi R24,127
	sts _RAW_DD_description3,R24
	.dbline 5432
	lds R24,_SPI_data_buffer+7
	andi R24,127
	sts _RAW_DD_description4,R24
	.dbline 5433
	lds R24,_SPI_data_buffer+8
	andi R24,127
	sts _RAW_DD_description5,R24
	.dbline 5434
	lds R24,_SPI_data_buffer+9
	andi R24,127
	sts _RAW_DD_description6,R24
	.dbline 5435
	lds R24,_SPI_data_buffer+10
	andi R24,127
	sts _RAW_DD_description7,R24
	.dbline 5436
	lds R24,_SPI_data_buffer+11
	andi R24,127
	sts _RAW_DD_description8,R24
	.dbline 5439
	clr R2
	sts _buffer_full,R2
	.dbline 5440
	lds R24,_buffer_count
	subi R24,255    ; addi 1
	sts _buffer_count,R24
	.dbline 5442
	xcall _SPI_enable
	.dbline 5443
L1642:
	.dbline -2
L1641:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Metadata_translation _Metadata_translation fV
	.even
_Metadata_translation::
	.dbline -1
	.dbline 5447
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
	.dbline 5448
;  Dolby_Bitstream_Format_Conversion();
	xcall _Dolby_Bitstream_Format_Conversion
	.dbline 5449
;  Dolby_Program_Configuration_Conversion();
	xcall _Dolby_Program_Configuration_Conversion
	.dbline 5450
;  Dolby_Digital_Program_Configuration_Conversion();
	xcall _Dolby_Digital_Program_Configuration_Conversion
	.dbline 5451
;  Dolby_Digital_Data_Rate_Conversion();
	xcall _Dolby_Digital_Data_Rate_Conversion
	.dbline 5452
;  Dolby_Frame_Rate_Conversion();
	xcall _Dolby_Frame_Rate_Conversion
	.dbline 5453
;  dolby_samplerate = Dolby_SampleRate_Conversion(RAW_dolby_samplerate);
	lds R16,_RAW_dolby_samplerate
	xcall _Dolby_SampleRate_Conversion
	sts _dolby_samplerate,R16
	.dbline 5454
;  bit_depth = RAW_bitstream_format;
	lds R2,_RAW_bitstream_format
	sts _bit_depth,R2
	.dbline 5456
;  
;  if (ProgramNumber == NO1){
	lds R24,_ProgramNumber
	cpi R24,49
	breq X72
	xjmp L1994
X72:
	.dbline 5456
	.dbline 5457
;  	Dolby_Dialogue_Normalization_Conversion1();
	xcall _Dolby_Dialogue_Normalization_Conversion1
	.dbline 5458
;  	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel1);
	lds R16,_RAW_center_mixlevel1
	xcall _Center_Mixlevel_Conversion
	sts _center_mixlevel,R16
	.dbline 5459
; 	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel1);
	lds R16,_RAW_surround_mixlevel1
	xcall _Surround_Mixlevel_Conversion
	sts _surround_mixlevel,R16
	.dbline 5460
; 	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode1);
	lds R16,_RAW_dolby_bitstream_mode1
	xcall _Dolby_Bitstream_Conversion
	sts _dolby_bitstream_mode,R16
	.dbline 5461
; 	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode1);
	lds R16,_RAW_dolby_surround_mode1
	xcall _Dolby_Surround_Conversion
	sts _dolby_surround_mode,R16
	.dbline 5462
; 	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation1);
	lds R16,_RAW_rf_overmodulation1
	xcall _RF_Overmodulation_Conversion
	sts _rf_overmodulation,R16
	.dbline 5463
; 	begin_gain = Begin_Gain_Conversion(RAW_begin_gain1_1, RAW_begin_gain1_2);
	lds R18,_RAW_begin_gain1_2
	lds R16,_RAW_begin_gain1_1
	xcall _Begin_Gain_Conversion
	sts _begin_gain+1,R17
	sts _begin_gain,R16
	.dbline 5464
; 	end_gain = End_Gain_Conversion(RAW_end_gain1_1, RAW_end_gain1_2);
	lds R18,_RAW_end_gain1_2
	lds R16,_RAW_end_gain1_1
	xcall _End_Gain_Conversion
	sts _end_gain+1,R17
	sts _end_gain,R16
	.dbline 5466
; 	
; 	original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream1);
	lds R16,_RAW_original_bitstream1
	xcall _Original_Bitstream_Conversion
	sts _original_bitstream,R16
	.dbline 5467
; 	copyright = Copyright_Conversion(RAW_copyright1);
	lds R16,_RAW_copyright1
	xcall _Copyright_Conversion
	sts _copyright,R16
	.dbline 5468
; 	DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter1);
	lds R16,_RAW_DC_highpass_filter1
	xcall _DC_Highpass_Filter_Conversion
	sts _DC_highpass_filter,R16
	.dbline 5469
; 	bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter1);
	lds R16,_RAW_bandwidth_lowpass_filter1
	xcall _Bandwidth_Lowpass_Filter_Conversion
	sts _bandwidth_lowpass_filter,R16
	.dbline 5470
; 	LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter1);
	lds R16,_RAW_LFE_lowpass_filter1
	xcall _LFE_Lowpass_Filter_Conversion
	sts _LFE_lowpass_filter,R16
	.dbline 5471
; 	surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn1);
	lds R16,_RAW_surround_3db_attn1
	xcall _Surround_3db_Attn_Conversion
	sts _surround_3db_attn,R16
	.dbline 5472
; 	surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift1);
	lds R16,_RAW_surround_90_phase_shift1
	xcall _Surround_Phase_Shift_Conversion
	sts _surround_90_phase_shift,R16
	.dbline 5474
; 	   
; 	if (RAW_extra_bitstream_mode1_1 != 0){
	lds R2,_RAW_extra_bitstream_mode1_1
	tst R2
	breq L1996
	.dbline 5474
	.dbline 5475
; 	   DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix1);
	lds R16,_RAW_DD_stereo_downmix1
	xcall _Dolby_Stereo_Downmix_Conversion
	sts _DD_stereo_downmix,R16
	.dbline 5476
; 	   if (DD_stereo_downmix != 0){
	tst R16
	breq L1998
	.dbline 5476
	.dbline 5477
; 	   	  DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix1);
	lds R16,_RAW_DD_lt_rt_surround_mix1
	xcall _Dolby_Lt_Rt_Surround_Conversion
	sts _DD_lt_rt_surround_mix,R16
	.dbline 5478
; 	   	  DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix1);
	lds R16,_RAW_DD_lt_rt_center_mix1
	xcall _Dolby_Lt_Rt_Center_Conversion
	sts _DD_lt_rt_center_mix,R16
	.dbline 5479
; 	   	  DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix1);
	lds R16,_RAW_DD_lo_ro_center_mix1
	xcall _Dolby_Lo_Ro_Center_Conversion
	sts _DD_lo_ro_center_mix,R16
	.dbline 5480
; 	   	  DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix1);
	lds R16,_RAW_DD_lo_ro_surround_mix1
	xcall _Dolby_Lo_Ro_Surround_Conversion
	sts _DD_lo_ro_surround_mix,R16
	.dbline 5481
; 		  }
	xjmp L1997
L1998:
	.dbline 5482
; 	   else{
	.dbline 5483
; 	   	  DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5484
; 	   	  DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5485
; 	   	  DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5486
; 	   	  DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5487
; 	   	  }
	.dbline 5488
; 	   }
	xjmp L1997
L1996:
	.dbline 5489
; 	else{
	.dbline 5490
; 	   DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5491
; 	   DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5492
; 	   DD_stereo_downmix = NOT_AVAILABLE;
	sts _DD_stereo_downmix,R24
	.dbline 5493
; 	   DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5494
; 	   DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5495
; 	   }
L1997:
	.dbline 5497
; 	   
; 	if (RAW_extra_bitstream_mode2_1 != 0){
	lds R2,_RAW_extra_bitstream_mode2_1
	tst R2
	breq L2000
	.dbline 5497
	.dbline 5498
; 	   dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex1);
	lds R16,_RAW_dolby_surround_ex1
	xcall _Dolby_Surround_Ex_Conversion
	sts _dolby_surround_ex,R16
	.dbline 5499
; 	   dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone1);
	lds R16,_RAW_dolby_headphone1
	xcall _Dolby_Headphone_Conversion
	sts _dolby_headphone,R16
	.dbline 5500
; 	   ad_converter = AD_Converter_Conversion(RAW_ad_converter1);
	lds R16,_RAW_ad_converter1
	xcall _AD_Converter_Conversion
	sts _ad_converter,R16
	.dbline 5501
; 	   if (RAW_dynamic_range_gain_exist1 != 0)
	lds R2,_RAW_dynamic_range_gain_exist1
	tst R2
	breq L2002
	.dbline 5502
; 	   	  dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain1);
	lds R16,_RAW_dynamic_range_gain1
	xcall _Dynamic_Range_Gain_Conversion
	sts _dynamic_range_gain,R16
	xjmp L2003
L2002:
	.dbline 5504
; 	   else
; 	   	  dynamic_range_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _dynamic_range_gain,R24
L2003:
	.dbline 5506
; 	   
; 	   if (RAW_compression_gain_exist1 != 0)
	lds R2,_RAW_compression_gain_exist1
	tst R2
	breq L2004
	.dbline 5507
; 	   	  compression_gain = Compression_Gain_Conversion(RAW_compression_gain1);
	lds R16,_RAW_compression_gain1
	xcall _Compression_Gain_Conversion
	sts _compression_gain,R16
	xjmp L2001
L2004:
	.dbline 5509
; 	   else
; 	   	  compression_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _compression_gain,R24
	.dbline 5510
; 	   }
	xjmp L2001
L2000:
	.dbline 5511
; 	else{
	.dbline 5512
; 	   dolby_surround_ex = NOT_AVAILABLE;
	ldi R24,255
	sts _dolby_surround_ex,R24
	.dbline 5513
; 	   dolby_headphone = NOT_AVAILABLE;
	sts _dolby_headphone,R24
	.dbline 5514
; 	   ad_converter = NOT_AVAILABLE;
	sts _ad_converter,R24
	.dbline 5515
; 	   dynamic_range_gain = NOT_AVAILABLE;
	sts _dynamic_range_gain,R24
	.dbline 5516
; 	   compression_gain = NOT_AVAILABLE;
	sts _compression_gain,R24
	.dbline 5517
; 	   }
L2001:
	.dbline 5519
; 	   
; 	if (RAW_audio_production_info1 != 0){
	lds R2,_RAW_audio_production_info1
	tst R2
	breq L2006
	.dbline 5519
	.dbline 5520
; 	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level1);
	lds R16,_RAW_DD_mix_level1
	xcall _Dolby_MixLevel_Conversion
	sts _mixlevel,R16
	.dbline 5521
; 	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type1);
	lds R16,_RAW_DD_room_type1
	xcall _Dolby_RoomType_Conversion
	sts _room_type,R16
	.dbline 5522
; 	   }
	xjmp L2007
L2006:
	.dbline 5523
; 	else{
	.dbline 5524
; 	   mixlevel = NOT_AVAILABLE;
	ldi R24,255
	sts _mixlevel,R24
	.dbline 5525
; 	   room_type = NOT_AVAILABLE;
	sts _room_type,R24
	.dbline 5526
; 	   }	
L2007:
	.dbline 5527
; 	}
L1994:
	.dbline 5528
;  if (ProgramNumber == NO2){
	lds R24,_ProgramNumber
	cpi R24,50
	breq X73
	xjmp L2008
X73:
	.dbline 5528
	.dbline 5529
;  	Dolby_Dialogue_Normalization_Conversion2();
	xcall _Dolby_Dialogue_Normalization_Conversion2
	.dbline 5530
; 	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel2);
	lds R16,_RAW_center_mixlevel2
	xcall _Center_Mixlevel_Conversion
	sts _center_mixlevel,R16
	.dbline 5531
; 	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel2);
	lds R16,_RAW_surround_mixlevel2
	xcall _Surround_Mixlevel_Conversion
	sts _surround_mixlevel,R16
	.dbline 5532
; 	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode2);
	lds R16,_RAW_dolby_bitstream_mode2
	xcall _Dolby_Bitstream_Conversion
	sts _dolby_bitstream_mode,R16
	.dbline 5533
; 	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode2);
	lds R16,_RAW_dolby_surround_mode2
	xcall _Dolby_Surround_Conversion
	sts _dolby_surround_mode,R16
	.dbline 5534
; 	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation2);
	lds R16,_RAW_rf_overmodulation2
	xcall _RF_Overmodulation_Conversion
	sts _rf_overmodulation,R16
	.dbline 5535
; 	begin_gain = Begin_Gain_Conversion(RAW_begin_gain2_1, RAW_begin_gain2_2);
	lds R18,_RAW_begin_gain2_2
	lds R16,_RAW_begin_gain2_1
	xcall _Begin_Gain_Conversion
	sts _begin_gain+1,R17
	sts _begin_gain,R16
	.dbline 5536
; 	end_gain = End_Gain_Conversion(RAW_end_gain2_1, RAW_end_gain2_2);
	lds R18,_RAW_end_gain2_2
	lds R16,_RAW_end_gain2_1
	xcall _End_Gain_Conversion
	sts _end_gain+1,R17
	sts _end_gain,R16
	.dbline 5537
; 	original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream2);
	lds R16,_RAW_original_bitstream2
	xcall _Original_Bitstream_Conversion
	sts _original_bitstream,R16
	.dbline 5538
; 	copyright = Copyright_Conversion(RAW_copyright2);
	lds R16,_RAW_copyright2
	xcall _Copyright_Conversion
	sts _copyright,R16
	.dbline 5539
; 	DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter2);
	lds R16,_RAW_DC_highpass_filter2
	xcall _DC_Highpass_Filter_Conversion
	sts _DC_highpass_filter,R16
	.dbline 5540
; 	bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter2);
	lds R16,_RAW_bandwidth_lowpass_filter2
	xcall _Bandwidth_Lowpass_Filter_Conversion
	sts _bandwidth_lowpass_filter,R16
	.dbline 5541
; 	LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter2);
	lds R16,_RAW_LFE_lowpass_filter2
	xcall _LFE_Lowpass_Filter_Conversion
	sts _LFE_lowpass_filter,R16
	.dbline 5542
; 	surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn2);
	lds R16,_RAW_surround_3db_attn2
	xcall _Surround_3db_Attn_Conversion
	sts _surround_3db_attn,R16
	.dbline 5543
; 	surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift2);
	lds R16,_RAW_surround_90_phase_shift2
	xcall _Surround_Phase_Shift_Conversion
	sts _surround_90_phase_shift,R16
	.dbline 5546
; 	 
; 	
; 	if (RAW_extra_bitstream_mode1_2 != 0){
	lds R2,_RAW_extra_bitstream_mode1_2
	tst R2
	breq L2010
	.dbline 5546
	.dbline 5547
; 	   DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix2);
	lds R16,_RAW_DD_stereo_downmix2
	xcall _Dolby_Stereo_Downmix_Conversion
	sts _DD_stereo_downmix,R16
	.dbline 5548
; 	   if (DD_stereo_downmix != 0){
	tst R16
	breq L2012
	.dbline 5548
	.dbline 5549
; 	   	  DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix2);
	lds R16,_RAW_DD_lt_rt_surround_mix2
	xcall _Dolby_Lt_Rt_Surround_Conversion
	sts _DD_lt_rt_surround_mix,R16
	.dbline 5550
; 	   	  DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix2);
	lds R16,_RAW_DD_lt_rt_center_mix2
	xcall _Dolby_Lt_Rt_Center_Conversion
	sts _DD_lt_rt_center_mix,R16
	.dbline 5551
; 	   	  DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix2);
	lds R16,_RAW_DD_lo_ro_center_mix2
	xcall _Dolby_Lo_Ro_Center_Conversion
	sts _DD_lo_ro_center_mix,R16
	.dbline 5552
; 	   	  DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix2);
	lds R16,_RAW_DD_lo_ro_surround_mix2
	xcall _Dolby_Lo_Ro_Surround_Conversion
	sts _DD_lo_ro_surround_mix,R16
	.dbline 5553
; 		  }
	xjmp L2011
L2012:
	.dbline 5554
; 	   else{
	.dbline 5555
; 	   	  DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5556
; 	   	  DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5557
; 	   	  DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5558
; 	   	  DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5559
; 	   	  }
	.dbline 5560
; 	   }
	xjmp L2011
L2010:
	.dbline 5561
; 	else{
	.dbline 5562
; 	   DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5563
; 	   DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5564
; 	   DD_stereo_downmix = NOT_AVAILABLE;
	sts _DD_stereo_downmix,R24
	.dbline 5565
; 	   DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5566
; 	   DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5567
; 	   }
L2011:
	.dbline 5569
; 	   
; 	if (RAW_extra_bitstream_mode2_2 != 0){
	lds R2,_RAW_extra_bitstream_mode2_2
	tst R2
	breq L2014
	.dbline 5569
	.dbline 5570
; 	   dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex2);
	lds R16,_RAW_dolby_surround_ex2
	xcall _Dolby_Surround_Ex_Conversion
	sts _dolby_surround_ex,R16
	.dbline 5571
; 	   dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone2);
	lds R16,_RAW_dolby_headphone2
	xcall _Dolby_Headphone_Conversion
	sts _dolby_headphone,R16
	.dbline 5572
; 	   ad_converter = AD_Converter_Conversion(RAW_ad_converter2);
	lds R16,_RAW_ad_converter2
	xcall _AD_Converter_Conversion
	sts _ad_converter,R16
	.dbline 5573
; 	   if (RAW_dynamic_range_gain_exist2 != 0)
	lds R2,_RAW_dynamic_range_gain_exist2
	tst R2
	breq L2016
	.dbline 5574
; 	   	  dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain2);
	lds R16,_RAW_dynamic_range_gain2
	xcall _Dynamic_Range_Gain_Conversion
	sts _dynamic_range_gain,R16
	xjmp L2017
L2016:
	.dbline 5576
; 	   else
; 	   	  dynamic_range_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _dynamic_range_gain,R24
L2017:
	.dbline 5578
; 		  
; 	   if (RAW_compression_gain_exist2 != 0)
	lds R2,_RAW_compression_gain_exist2
	tst R2
	breq L2018
	.dbline 5579
; 	   	  compression_gain = Compression_Gain_Conversion(RAW_compression_gain2);
	lds R16,_RAW_compression_gain2
	xcall _Compression_Gain_Conversion
	sts _compression_gain,R16
	xjmp L2015
L2018:
	.dbline 5581
; 	   else
; 	   	  compression_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _compression_gain,R24
	.dbline 5582
; 	   }
	xjmp L2015
L2014:
	.dbline 5583
; 	else{
	.dbline 5584
; 	   dolby_surround_ex = NOT_AVAILABLE;
	ldi R24,255
	sts _dolby_surround_ex,R24
	.dbline 5585
; 	   dolby_headphone = NOT_AVAILABLE;
	sts _dolby_headphone,R24
	.dbline 5586
; 	   ad_converter = NOT_AVAILABLE;
	sts _ad_converter,R24
	.dbline 5587
; 	   dynamic_range_gain = NOT_AVAILABLE;
	sts _dynamic_range_gain,R24
	.dbline 5588
; 	   compression_gain = NOT_AVAILABLE;
	sts _compression_gain,R24
	.dbline 5589
; 	   }
L2015:
	.dbline 5591
; 	   
; 	if (RAW_audio_production_info2 != 0){
	lds R2,_RAW_audio_production_info2
	tst R2
	breq L2020
	.dbline 5591
	.dbline 5592
; 	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level2);
	lds R16,_RAW_DD_mix_level2
	xcall _Dolby_MixLevel_Conversion
	sts _mixlevel,R16
	.dbline 5593
; 	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type2);
	lds R16,_RAW_DD_room_type2
	xcall _Dolby_RoomType_Conversion
	sts _room_type,R16
	.dbline 5594
; 	   }
	xjmp L2021
L2020:
	.dbline 5595
; 	else{
	.dbline 5596
; 	   mixlevel = NOT_AVAILABLE;
	ldi R24,255
	sts _mixlevel,R24
	.dbline 5597
; 	   room_type = NOT_AVAILABLE;
	sts _room_type,R24
	.dbline 5598
; 	   }
L2021:
	.dbline 5599
; 	}
L2008:
	.dbline 5600
;  if (ProgramNumber == NO3){
	lds R24,_ProgramNumber
	cpi R24,51
	breq X74
	xjmp L2022
X74:
	.dbline 5600
	.dbline 5601
;  	Dolby_Dialogue_Normalization_Conversion3();
	xcall _Dolby_Dialogue_Normalization_Conversion3
	.dbline 5602
; 	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel3);
	lds R16,_RAW_center_mixlevel3
	xcall _Center_Mixlevel_Conversion
	sts _center_mixlevel,R16
	.dbline 5603
; 	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel3);
	lds R16,_RAW_surround_mixlevel3
	xcall _Surround_Mixlevel_Conversion
	sts _surround_mixlevel,R16
	.dbline 5604
; 	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode3);
	lds R16,_RAW_dolby_bitstream_mode3
	xcall _Dolby_Bitstream_Conversion
	sts _dolby_bitstream_mode,R16
	.dbline 5605
; 	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode3);
	lds R16,_RAW_dolby_surround_mode3
	xcall _Dolby_Surround_Conversion
	sts _dolby_surround_mode,R16
	.dbline 5606
; 	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation3);
	lds R16,_RAW_rf_overmodulation3
	xcall _RF_Overmodulation_Conversion
	sts _rf_overmodulation,R16
	.dbline 5607
; 	begin_gain = Begin_Gain_Conversion(RAW_begin_gain3_1, RAW_begin_gain3_2);
	lds R18,_RAW_begin_gain3_2
	lds R16,_RAW_begin_gain3_1
	xcall _Begin_Gain_Conversion
	sts _begin_gain+1,R17
	sts _begin_gain,R16
	.dbline 5608
; 	end_gain = End_Gain_Conversion(RAW_end_gain3_1, RAW_end_gain3_2);
	lds R18,_RAW_end_gain3_2
	lds R16,_RAW_end_gain3_1
	xcall _End_Gain_Conversion
	sts _end_gain+1,R17
	sts _end_gain,R16
	.dbline 5609
; 	original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream3);
	lds R16,_RAW_original_bitstream3
	xcall _Original_Bitstream_Conversion
	sts _original_bitstream,R16
	.dbline 5610
; 	copyright = Copyright_Conversion(RAW_copyright3);
	lds R16,_RAW_copyright3
	xcall _Copyright_Conversion
	sts _copyright,R16
	.dbline 5611
; 	DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter3);
	lds R16,_RAW_DC_highpass_filter3
	xcall _DC_Highpass_Filter_Conversion
	sts _DC_highpass_filter,R16
	.dbline 5612
; 	bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter3);
	lds R16,_RAW_bandwidth_lowpass_filter3
	xcall _Bandwidth_Lowpass_Filter_Conversion
	sts _bandwidth_lowpass_filter,R16
	.dbline 5613
; 	LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter3);
	lds R16,_RAW_LFE_lowpass_filter3
	xcall _LFE_Lowpass_Filter_Conversion
	sts _LFE_lowpass_filter,R16
	.dbline 5614
; 	surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn3);
	lds R16,_RAW_surround_3db_attn3
	xcall _Surround_3db_Attn_Conversion
	sts _surround_3db_attn,R16
	.dbline 5615
; 	surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift3);
	lds R16,_RAW_surround_90_phase_shift3
	xcall _Surround_Phase_Shift_Conversion
	sts _surround_90_phase_shift,R16
	.dbline 5617
; 	   
; 	if (RAW_extra_bitstream_mode1_3 != 0){
	lds R2,_RAW_extra_bitstream_mode1_3
	tst R2
	breq L2024
	.dbline 5617
	.dbline 5618
; 	   DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix3);
	lds R16,_RAW_DD_stereo_downmix3
	xcall _Dolby_Stereo_Downmix_Conversion
	sts _DD_stereo_downmix,R16
	.dbline 5619
; 	   if (DD_stereo_downmix != 0){
	tst R16
	breq L2026
	.dbline 5619
	.dbline 5620
; 	   	  DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix3);
	lds R16,_RAW_DD_lt_rt_surround_mix3
	xcall _Dolby_Lt_Rt_Surround_Conversion
	sts _DD_lt_rt_surround_mix,R16
	.dbline 5621
; 	   	  DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix3);
	lds R16,_RAW_DD_lt_rt_center_mix3
	xcall _Dolby_Lt_Rt_Center_Conversion
	sts _DD_lt_rt_center_mix,R16
	.dbline 5622
; 	   	  DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix3);
	lds R16,_RAW_DD_lo_ro_center_mix3
	xcall _Dolby_Lo_Ro_Center_Conversion
	sts _DD_lo_ro_center_mix,R16
	.dbline 5623
; 	   	  DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix3);
	lds R16,_RAW_DD_lo_ro_surround_mix3
	xcall _Dolby_Lo_Ro_Surround_Conversion
	sts _DD_lo_ro_surround_mix,R16
	.dbline 5624
; 	   	  }
	xjmp L2025
L2026:
	.dbline 5625
; 	   else{
	.dbline 5626
; 	   	  DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5627
; 	   	  DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5628
; 	   	  DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5629
; 	   	  DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5630
; 	   	  }
	.dbline 5631
; 	   }	
	xjmp L2025
L2024:
	.dbline 5632
; 	else{
	.dbline 5633
; 	   DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5634
; 	   DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5635
; 	   DD_stereo_downmix = NOT_AVAILABLE;
	sts _DD_stereo_downmix,R24
	.dbline 5636
; 	   DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5637
; 	   DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5638
; 	   }
L2025:
	.dbline 5640
; 	   
; 	if (RAW_extra_bitstream_mode2_3 != 0){
	lds R2,_RAW_extra_bitstream_mode2_3
	tst R2
	breq L2028
	.dbline 5640
	.dbline 5641
; 	   dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex3);
	lds R16,_RAW_dolby_surround_ex3
	xcall _Dolby_Surround_Ex_Conversion
	sts _dolby_surround_ex,R16
	.dbline 5642
; 	   dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone3);
	lds R16,_RAW_dolby_headphone3
	xcall _Dolby_Headphone_Conversion
	sts _dolby_headphone,R16
	.dbline 5643
; 	   ad_converter = AD_Converter_Conversion(RAW_ad_converter3);
	lds R16,_RAW_ad_converter3
	xcall _AD_Converter_Conversion
	sts _ad_converter,R16
	.dbline 5644
; 	   if (RAW_dynamic_range_gain_exist3 != 0)
	lds R2,_RAW_dynamic_range_gain_exist3
	tst R2
	breq L2030
	.dbline 5645
; 	   	  dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain3);
	lds R16,_RAW_dynamic_range_gain3
	xcall _Dynamic_Range_Gain_Conversion
	sts _dynamic_range_gain,R16
	xjmp L2031
L2030:
	.dbline 5647
; 	   else
; 	   	  dynamic_range_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _dynamic_range_gain,R24
L2031:
	.dbline 5649
; 		  
; 	   if (RAW_compression_gain_exist3 != 0)
	lds R2,_RAW_compression_gain_exist3
	tst R2
	breq L2032
	.dbline 5650
; 	   	  compression_gain = Compression_Gain_Conversion(RAW_compression_gain3);
	lds R16,_RAW_compression_gain3
	xcall _Compression_Gain_Conversion
	sts _compression_gain,R16
	xjmp L2029
L2032:
	.dbline 5652
; 	   else
; 	   	  compression_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _compression_gain,R24
	.dbline 5653
; 	   }
	xjmp L2029
L2028:
	.dbline 5655
; 	
; 	else{
	.dbline 5656
; 	   dolby_surround_ex = NOT_AVAILABLE;
	ldi R24,255
	sts _dolby_surround_ex,R24
	.dbline 5657
; 	   dolby_headphone = NOT_AVAILABLE;
	sts _dolby_headphone,R24
	.dbline 5658
; 	   ad_converter = NOT_AVAILABLE;
	sts _ad_converter,R24
	.dbline 5659
; 	   dynamic_range_gain = NOT_AVAILABLE;
	sts _dynamic_range_gain,R24
	.dbline 5660
; 	   compression_gain = NOT_AVAILABLE;
	sts _compression_gain,R24
	.dbline 5661
; 	   }
L2029:
	.dbline 5662
; 	if (RAW_audio_production_info3 != 0){
	lds R2,_RAW_audio_production_info3
	tst R2
	breq L2034
	.dbline 5662
	.dbline 5663
; 	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level3);
	lds R16,_RAW_DD_mix_level3
	xcall _Dolby_MixLevel_Conversion
	sts _mixlevel,R16
	.dbline 5664
; 	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type3);
	lds R16,_RAW_DD_room_type3
	xcall _Dolby_RoomType_Conversion
	sts _room_type,R16
	.dbline 5665
; 	   }
	xjmp L2035
L2034:
	.dbline 5666
; 	else{
	.dbline 5667
; 	   mixlevel = NOT_AVAILABLE;
	ldi R24,255
	sts _mixlevel,R24
	.dbline 5668
; 	   room_type = NOT_AVAILABLE;
	sts _room_type,R24
	.dbline 5669
; 	   }
L2035:
	.dbline 5671
; 	
; 	}
L2022:
	.dbline 5672
;  if (ProgramNumber == NO4){
	lds R24,_ProgramNumber
	cpi R24,52
	breq X75
	xjmp L2036
X75:
	.dbline 5672
	.dbline 5673
;  	Dolby_Dialogue_Normalization_Conversion4();
	xcall _Dolby_Dialogue_Normalization_Conversion4
	.dbline 5674
; 	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel4);
	lds R16,_RAW_center_mixlevel4
	xcall _Center_Mixlevel_Conversion
	sts _center_mixlevel,R16
	.dbline 5675
; 	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel4);
	lds R16,_RAW_surround_mixlevel4
	xcall _Surround_Mixlevel_Conversion
	sts _surround_mixlevel,R16
	.dbline 5676
; 	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode4);
	lds R16,_RAW_dolby_bitstream_mode4
	xcall _Dolby_Bitstream_Conversion
	sts _dolby_bitstream_mode,R16
	.dbline 5677
; 	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode4);
	lds R16,_RAW_dolby_surround_mode4
	xcall _Dolby_Surround_Conversion
	sts _dolby_surround_mode,R16
	.dbline 5678
; 	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation4);
	lds R16,_RAW_rf_overmodulation4
	xcall _RF_Overmodulation_Conversion
	sts _rf_overmodulation,R16
	.dbline 5679
; 	begin_gain = Begin_Gain_Conversion(RAW_begin_gain4_1, RAW_begin_gain4_2);
	lds R18,_RAW_begin_gain4_2
	lds R16,_RAW_begin_gain4_1
	xcall _Begin_Gain_Conversion
	sts _begin_gain+1,R17
	sts _begin_gain,R16
	.dbline 5680
; 	end_gain = End_Gain_Conversion(RAW_end_gain4_1, RAW_end_gain4_2);
	lds R18,_RAW_end_gain4_2
	lds R16,_RAW_end_gain4_1
	xcall _End_Gain_Conversion
	sts _end_gain+1,R17
	sts _end_gain,R16
	.dbline 5681
; 	original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream4);
	lds R16,_RAW_original_bitstream4
	xcall _Original_Bitstream_Conversion
	sts _original_bitstream,R16
	.dbline 5682
; 	copyright = Copyright_Conversion(RAW_copyright4);
	lds R16,_RAW_copyright4
	xcall _Copyright_Conversion
	sts _copyright,R16
	.dbline 5683
; 	DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter4);
	lds R16,_RAW_DC_highpass_filter4
	xcall _DC_Highpass_Filter_Conversion
	sts _DC_highpass_filter,R16
	.dbline 5684
; 	bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter4);
	lds R16,_RAW_bandwidth_lowpass_filter4
	xcall _Bandwidth_Lowpass_Filter_Conversion
	sts _bandwidth_lowpass_filter,R16
	.dbline 5685
; 	LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter4);
	lds R16,_RAW_LFE_lowpass_filter4
	xcall _LFE_Lowpass_Filter_Conversion
	sts _LFE_lowpass_filter,R16
	.dbline 5686
; 	surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn4);
	lds R16,_RAW_surround_3db_attn4
	xcall _Surround_3db_Attn_Conversion
	sts _surround_3db_attn,R16
	.dbline 5687
; 	surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift4);
	lds R16,_RAW_surround_90_phase_shift4
	xcall _Surround_Phase_Shift_Conversion
	sts _surround_90_phase_shift,R16
	.dbline 5689
; 	   
; 	if (RAW_extra_bitstream_mode1_4 != 0){
	lds R2,_RAW_extra_bitstream_mode1_4
	tst R2
	breq L2038
	.dbline 5689
	.dbline 5690
; 	   DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix4);
	lds R16,_RAW_DD_stereo_downmix4
	xcall _Dolby_Stereo_Downmix_Conversion
	sts _DD_stereo_downmix,R16
	.dbline 5691
; 	   if (DD_stereo_downmix != 0){
	tst R16
	breq L2040
	.dbline 5691
	.dbline 5692
; 	   	  DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix4);
	lds R16,_RAW_DD_lt_rt_surround_mix4
	xcall _Dolby_Lt_Rt_Surround_Conversion
	sts _DD_lt_rt_surround_mix,R16
	.dbline 5693
; 	   	  DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix4);
	lds R16,_RAW_DD_lt_rt_center_mix4
	xcall _Dolby_Lt_Rt_Center_Conversion
	sts _DD_lt_rt_center_mix,R16
	.dbline 5694
; 	   	  DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix4);
	lds R16,_RAW_DD_lo_ro_center_mix4
	xcall _Dolby_Lo_Ro_Center_Conversion
	sts _DD_lo_ro_center_mix,R16
	.dbline 5695
; 	   	  DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix4);
	lds R16,_RAW_DD_lo_ro_surround_mix4
	xcall _Dolby_Lo_Ro_Surround_Conversion
	sts _DD_lo_ro_surround_mix,R16
	.dbline 5696
; 		  }
	xjmp L2039
L2040:
	.dbline 5697
; 	   else{
	.dbline 5698
; 	      DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5699
; 	   	  DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5700
; 	   	  DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5701
; 	   	  DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5702
; 	   	  }
	.dbline 5703
; 	   }
	xjmp L2039
L2038:
	.dbline 5704
; 	else{
	.dbline 5705
; 	   DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5706
; 	   DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5707
; 	   DD_stereo_downmix = NOT_AVAILABLE;
	sts _DD_stereo_downmix,R24
	.dbline 5708
; 	   DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5709
; 	   DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5710
; 	   }
L2039:
	.dbline 5712
; 	   
; 	if (RAW_extra_bitstream_mode2_4 != 0){
	lds R2,_RAW_extra_bitstream_mode2_4
	tst R2
	breq L2042
	.dbline 5712
	.dbline 5713
; 	   dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex4);
	lds R16,_RAW_dolby_surround_ex4
	xcall _Dolby_Surround_Ex_Conversion
	sts _dolby_surround_ex,R16
	.dbline 5714
; 	   dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone4);
	lds R16,_RAW_dolby_headphone4
	xcall _Dolby_Headphone_Conversion
	sts _dolby_headphone,R16
	.dbline 5715
; 	   ad_converter = AD_Converter_Conversion(RAW_ad_converter4);
	lds R16,_RAW_ad_converter4
	xcall _AD_Converter_Conversion
	sts _ad_converter,R16
	.dbline 5716
; 	   if (RAW_dynamic_range_gain_exist4 != 0)
	lds R2,_RAW_dynamic_range_gain_exist4
	tst R2
	breq L2044
	.dbline 5717
; 	   	  dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain4);
	lds R16,_RAW_dynamic_range_gain4
	xcall _Dynamic_Range_Gain_Conversion
	sts _dynamic_range_gain,R16
	xjmp L2045
L2044:
	.dbline 5719
; 	   else
; 	   	  dynamic_range_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _dynamic_range_gain,R24
L2045:
	.dbline 5721
; 		  
; 	   if (RAW_compression_gain_exist4 != 0)
	lds R2,_RAW_compression_gain_exist4
	tst R2
	breq L2046
	.dbline 5722
; 	   	  compression_gain = Compression_Gain_Conversion(RAW_compression_gain4);
	lds R16,_RAW_compression_gain4
	xcall _Compression_Gain_Conversion
	sts _compression_gain,R16
	xjmp L2043
L2046:
	.dbline 5724
; 	   else
; 	   	  compression_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _compression_gain,R24
	.dbline 5725
; 	   }
	xjmp L2043
L2042:
	.dbline 5726
; 	else{
	.dbline 5727
; 	   dolby_surround_ex = NOT_AVAILABLE;
	ldi R24,255
	sts _dolby_surround_ex,R24
	.dbline 5728
; 	   dolby_headphone = NOT_AVAILABLE;
	sts _dolby_headphone,R24
	.dbline 5729
; 	   ad_converter = NOT_AVAILABLE;
	sts _ad_converter,R24
	.dbline 5730
; 	   dynamic_range_gain = NOT_AVAILABLE;
	sts _dynamic_range_gain,R24
	.dbline 5731
; 	   compression_gain = NOT_AVAILABLE;
	sts _compression_gain,R24
	.dbline 5732
; 	   }
L2043:
	.dbline 5734
; 	
; 	if (RAW_audio_production_info4 != 0){
	lds R2,_RAW_audio_production_info4
	tst R2
	breq L2048
	.dbline 5734
	.dbline 5735
; 	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level4);
	lds R16,_RAW_DD_mix_level4
	xcall _Dolby_MixLevel_Conversion
	sts _mixlevel,R16
	.dbline 5736
; 	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type4);
	lds R16,_RAW_DD_room_type4
	xcall _Dolby_RoomType_Conversion
	sts _room_type,R16
	.dbline 5737
; 	   }
	xjmp L2049
L2048:
	.dbline 5738
; 	else{
	.dbline 5739
; 	   mixlevel = NOT_AVAILABLE;
	ldi R24,255
	sts _mixlevel,R24
	.dbline 5740
; 	   room_type = NOT_AVAILABLE;
	sts _room_type,R24
	.dbline 5741
; 	   }
L2049:
	.dbline 5742
; 	}
L2036:
	.dbline 5743
;  if (ProgramNumber == NO5){
	lds R24,_ProgramNumber
	cpi R24,53
	breq X76
	xjmp L2050
X76:
	.dbline 5743
	.dbline 5744
;  	Dolby_Dialogue_Normalization_Conversion5();
	xcall _Dolby_Dialogue_Normalization_Conversion5
	.dbline 5745
; 	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel5);
	lds R16,_RAW_center_mixlevel5
	xcall _Center_Mixlevel_Conversion
	sts _center_mixlevel,R16
	.dbline 5746
; 	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel5);
	lds R16,_RAW_surround_mixlevel5
	xcall _Surround_Mixlevel_Conversion
	sts _surround_mixlevel,R16
	.dbline 5747
; 	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode5);
	lds R16,_RAW_dolby_bitstream_mode5
	xcall _Dolby_Bitstream_Conversion
	sts _dolby_bitstream_mode,R16
	.dbline 5748
; 	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode5);
	lds R16,_RAW_dolby_surround_mode5
	xcall _Dolby_Surround_Conversion
	sts _dolby_surround_mode,R16
	.dbline 5749
; 	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation5);
	lds R16,_RAW_rf_overmodulation5
	xcall _RF_Overmodulation_Conversion
	sts _rf_overmodulation,R16
	.dbline 5750
; 	begin_gain = Begin_Gain_Conversion(RAW_begin_gain5_1, RAW_begin_gain5_2);
	lds R18,_RAW_begin_gain5_2
	lds R16,_RAW_begin_gain5_1
	xcall _Begin_Gain_Conversion
	sts _begin_gain+1,R17
	sts _begin_gain,R16
	.dbline 5751
; 	end_gain = End_Gain_Conversion(RAW_end_gain5_1, RAW_end_gain5_2);
	lds R18,_RAW_end_gain5_2
	lds R16,_RAW_end_gain5_1
	xcall _End_Gain_Conversion
	sts _end_gain+1,R17
	sts _end_gain,R16
	.dbline 5752
; 	original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream5);
	lds R16,_RAW_original_bitstream5
	xcall _Original_Bitstream_Conversion
	sts _original_bitstream,R16
	.dbline 5753
; 	copyright = Copyright_Conversion(RAW_copyright5);
	lds R16,_RAW_copyright5
	xcall _Copyright_Conversion
	sts _copyright,R16
	.dbline 5754
; 	DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter5);
	lds R16,_RAW_DC_highpass_filter5
	xcall _DC_Highpass_Filter_Conversion
	sts _DC_highpass_filter,R16
	.dbline 5755
; 	bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter5);
	lds R16,_RAW_bandwidth_lowpass_filter5
	xcall _Bandwidth_Lowpass_Filter_Conversion
	sts _bandwidth_lowpass_filter,R16
	.dbline 5756
; 	LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter5);
	lds R16,_RAW_LFE_lowpass_filter5
	xcall _LFE_Lowpass_Filter_Conversion
	sts _LFE_lowpass_filter,R16
	.dbline 5757
; 	surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn5);
	lds R16,_RAW_surround_3db_attn5
	xcall _Surround_3db_Attn_Conversion
	sts _surround_3db_attn,R16
	.dbline 5758
; 	surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift5);
	lds R16,_RAW_surround_90_phase_shift5
	xcall _Surround_Phase_Shift_Conversion
	sts _surround_90_phase_shift,R16
	.dbline 5760
; 	   
; 	if (RAW_extra_bitstream_mode1_5 != 0){
	lds R2,_RAW_extra_bitstream_mode1_5
	tst R2
	breq L2052
	.dbline 5760
	.dbline 5761
; 	   DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix5);
	lds R16,_RAW_DD_stereo_downmix5
	xcall _Dolby_Stereo_Downmix_Conversion
	sts _DD_stereo_downmix,R16
	.dbline 5762
; 	   if (DD_stereo_downmix != 0){
	tst R16
	breq L2054
	.dbline 5762
	.dbline 5763
; 	   	  DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix5);
	lds R16,_RAW_DD_lt_rt_surround_mix5
	xcall _Dolby_Lt_Rt_Surround_Conversion
	sts _DD_lt_rt_surround_mix,R16
	.dbline 5764
; 	   	  DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix5);
	lds R16,_RAW_DD_lt_rt_center_mix5
	xcall _Dolby_Lt_Rt_Center_Conversion
	sts _DD_lt_rt_center_mix,R16
	.dbline 5765
; 	   	  DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix5);
	lds R16,_RAW_DD_lo_ro_center_mix5
	xcall _Dolby_Lo_Ro_Center_Conversion
	sts _DD_lo_ro_center_mix,R16
	.dbline 5766
; 	   	  DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix5);
	lds R16,_RAW_DD_lo_ro_surround_mix5
	xcall _Dolby_Lo_Ro_Surround_Conversion
	sts _DD_lo_ro_surround_mix,R16
	.dbline 5767
; 	   	  }
	xjmp L2053
L2054:
	.dbline 5768
; 	   else{
	.dbline 5769
; 	      DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5770
; 	   	  DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5771
; 	   	  DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5772
; 	   	  DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5773
; 	   	  }
	.dbline 5774
; 	   }
	xjmp L2053
L2052:
	.dbline 5775
; 	else{
	.dbline 5776
; 	   DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5777
; 	   DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5778
; 	   DD_stereo_downmix = NOT_AVAILABLE;
	sts _DD_stereo_downmix,R24
	.dbline 5779
; 	   DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5780
; 	   DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5781
; 	   }
L2053:
	.dbline 5783
; 	   
; 	if (RAW_extra_bitstream_mode2_5 != 0){
	lds R2,_RAW_extra_bitstream_mode2_5
	tst R2
	breq L2056
	.dbline 5783
	.dbline 5784
; 	   dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex5);
	lds R16,_RAW_dolby_surround_ex5
	xcall _Dolby_Surround_Ex_Conversion
	sts _dolby_surround_ex,R16
	.dbline 5785
; 	   dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone5);
	lds R16,_RAW_dolby_headphone5
	xcall _Dolby_Headphone_Conversion
	sts _dolby_headphone,R16
	.dbline 5786
; 	   ad_converter = AD_Converter_Conversion(RAW_ad_converter5);
	lds R16,_RAW_ad_converter5
	xcall _AD_Converter_Conversion
	sts _ad_converter,R16
	.dbline 5787
; 	   if (RAW_dynamic_range_gain_exist5 != 0)
	lds R2,_RAW_dynamic_range_gain_exist5
	tst R2
	breq L2058
	.dbline 5788
; 	   	  dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain5);
	lds R16,_RAW_dynamic_range_gain5
	xcall _Dynamic_Range_Gain_Conversion
	sts _dynamic_range_gain,R16
	xjmp L2059
L2058:
	.dbline 5790
; 	   else
; 	   	  dynamic_range_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _dynamic_range_gain,R24
L2059:
	.dbline 5792
; 		  
; 	   if (RAW_compression_gain_exist5 != 0)
	lds R2,_RAW_compression_gain_exist5
	tst R2
	breq L2060
	.dbline 5793
; 	   	  compression_gain = Compression_Gain_Conversion(RAW_compression_gain5);
	lds R16,_RAW_compression_gain5
	xcall _Compression_Gain_Conversion
	sts _compression_gain,R16
	xjmp L2057
L2060:
	.dbline 5795
; 	   else
; 	   	  compression_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _compression_gain,R24
	.dbline 5796
; 	   }
	xjmp L2057
L2056:
	.dbline 5797
; 	else{
	.dbline 5798
; 	   dolby_surround_ex = NOT_AVAILABLE;
	ldi R24,255
	sts _dolby_surround_ex,R24
	.dbline 5799
; 	   dolby_headphone = NOT_AVAILABLE;
	sts _dolby_headphone,R24
	.dbline 5800
; 	   ad_converter = NOT_AVAILABLE;
	sts _ad_converter,R24
	.dbline 5801
; 	   dynamic_range_gain = NOT_AVAILABLE;
	sts _dynamic_range_gain,R24
	.dbline 5802
; 	   compression_gain = NOT_AVAILABLE;
	sts _compression_gain,R24
	.dbline 5803
; 	   }
L2057:
	.dbline 5805
; 	   
; 	if (RAW_audio_production_info5 != 0){
	lds R2,_RAW_audio_production_info5
	tst R2
	breq L2062
	.dbline 5805
	.dbline 5806
; 	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level5);
	lds R16,_RAW_DD_mix_level5
	xcall _Dolby_MixLevel_Conversion
	sts _mixlevel,R16
	.dbline 5807
; 	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type5);
	lds R16,_RAW_DD_room_type5
	xcall _Dolby_RoomType_Conversion
	sts _room_type,R16
	.dbline 5808
; 	   }
	xjmp L2063
L2062:
	.dbline 5809
; 	else{
	.dbline 5810
; 	   mixlevel = NOT_AVAILABLE;
	ldi R24,255
	sts _mixlevel,R24
	.dbline 5811
; 	   room_type = NOT_AVAILABLE;
	sts _room_type,R24
	.dbline 5812
; 	   }
L2063:
	.dbline 5813
; 	}
L2050:
	.dbline 5814
;  if (ProgramNumber == NO6){
	lds R24,_ProgramNumber
	cpi R24,54
	breq X77
	xjmp L2064
X77:
	.dbline 5814
	.dbline 5815
;  	Dolby_Dialogue_Normalization_Conversion6();
	xcall _Dolby_Dialogue_Normalization_Conversion6
	.dbline 5816
; 	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel6);
	lds R16,_RAW_center_mixlevel6
	xcall _Center_Mixlevel_Conversion
	sts _center_mixlevel,R16
	.dbline 5817
; 	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel6);
	lds R16,_RAW_surround_mixlevel6
	xcall _Surround_Mixlevel_Conversion
	sts _surround_mixlevel,R16
	.dbline 5818
; 	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode6);
	lds R16,_RAW_dolby_bitstream_mode6
	xcall _Dolby_Bitstream_Conversion
	sts _dolby_bitstream_mode,R16
	.dbline 5819
; 	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode6);
	lds R16,_RAW_dolby_surround_mode6
	xcall _Dolby_Surround_Conversion
	sts _dolby_surround_mode,R16
	.dbline 5820
; 	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation6);
	lds R16,_RAW_rf_overmodulation6
	xcall _RF_Overmodulation_Conversion
	sts _rf_overmodulation,R16
	.dbline 5821
; 	begin_gain = Begin_Gain_Conversion(RAW_begin_gain6_1, RAW_begin_gain6_2);
	lds R18,_RAW_begin_gain6_2
	lds R16,_RAW_begin_gain6_1
	xcall _Begin_Gain_Conversion
	sts _begin_gain+1,R17
	sts _begin_gain,R16
	.dbline 5822
; 	end_gain = End_Gain_Conversion(RAW_end_gain6_1, RAW_end_gain6_2);
	lds R18,_RAW_end_gain6_2
	lds R16,_RAW_end_gain6_1
	xcall _End_Gain_Conversion
	sts _end_gain+1,R17
	sts _end_gain,R16
	.dbline 5823
; 	original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream6);
	lds R16,_RAW_original_bitstream6
	xcall _Original_Bitstream_Conversion
	sts _original_bitstream,R16
	.dbline 5824
; 	copyright = Copyright_Conversion(RAW_copyright6);
	lds R16,_RAW_copyright6
	xcall _Copyright_Conversion
	sts _copyright,R16
	.dbline 5825
; 	DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter6);
	lds R16,_RAW_DC_highpass_filter6
	xcall _DC_Highpass_Filter_Conversion
	sts _DC_highpass_filter,R16
	.dbline 5826
; 	bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter6);
	lds R16,_RAW_bandwidth_lowpass_filter6
	xcall _Bandwidth_Lowpass_Filter_Conversion
	sts _bandwidth_lowpass_filter,R16
	.dbline 5827
; 	LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter6);
	lds R16,_RAW_LFE_lowpass_filter6
	xcall _LFE_Lowpass_Filter_Conversion
	sts _LFE_lowpass_filter,R16
	.dbline 5828
; 	surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn6);
	lds R16,_RAW_surround_3db_attn6
	xcall _Surround_3db_Attn_Conversion
	sts _surround_3db_attn,R16
	.dbline 5829
; 	surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift6);
	lds R16,_RAW_surround_90_phase_shift6
	xcall _Surround_Phase_Shift_Conversion
	sts _surround_90_phase_shift,R16
	.dbline 5831
; 	   
; 	if (RAW_extra_bitstream_mode1_6 != 0){
	lds R2,_RAW_extra_bitstream_mode1_6
	tst R2
	breq L2066
	.dbline 5831
	.dbline 5832
; 	   DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix6);
	lds R16,_RAW_DD_stereo_downmix6
	xcall _Dolby_Stereo_Downmix_Conversion
	sts _DD_stereo_downmix,R16
	.dbline 5833
; 	   if (DD_stereo_downmix != 0){
	tst R16
	breq L2068
	.dbline 5833
	.dbline 5834
; 	   	  DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix6);
	lds R16,_RAW_DD_lt_rt_surround_mix6
	xcall _Dolby_Lt_Rt_Surround_Conversion
	sts _DD_lt_rt_surround_mix,R16
	.dbline 5835
; 	   	  DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix6);
	lds R16,_RAW_DD_lt_rt_center_mix6
	xcall _Dolby_Lt_Rt_Center_Conversion
	sts _DD_lt_rt_center_mix,R16
	.dbline 5836
; 	   	  DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix6);
	lds R16,_RAW_DD_lo_ro_center_mix6
	xcall _Dolby_Lo_Ro_Center_Conversion
	sts _DD_lo_ro_center_mix,R16
	.dbline 5837
; 	   	  DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix6);
	lds R16,_RAW_DD_lo_ro_surround_mix6
	xcall _Dolby_Lo_Ro_Surround_Conversion
	sts _DD_lo_ro_surround_mix,R16
	.dbline 5838
; 		  }
	xjmp L2067
L2068:
	.dbline 5839
; 	   else{
	.dbline 5840
; 	      DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5841
; 	   	  DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5842
; 	   	  DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5843
; 	   	  DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5844
; 	   	  }
	.dbline 5845
; 	   }
	xjmp L2067
L2066:
	.dbline 5846
; 	else{
	.dbline 5847
; 	   DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5848
; 	   DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5849
; 	   DD_stereo_downmix = NOT_AVAILABLE;
	sts _DD_stereo_downmix,R24
	.dbline 5850
; 	   DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5851
; 	   DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5852
; 	   }
L2067:
	.dbline 5854
; 	   
; 	if (RAW_extra_bitstream_mode2_6 != 0){
	lds R2,_RAW_extra_bitstream_mode2_6
	tst R2
	breq L2070
	.dbline 5854
	.dbline 5855
; 	   dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex6);
	lds R16,_RAW_dolby_surround_ex6
	xcall _Dolby_Surround_Ex_Conversion
	sts _dolby_surround_ex,R16
	.dbline 5856
; 	   dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone6);
	lds R16,_RAW_dolby_headphone6
	xcall _Dolby_Headphone_Conversion
	sts _dolby_headphone,R16
	.dbline 5857
; 	   ad_converter = AD_Converter_Conversion(RAW_ad_converter6);
	lds R16,_RAW_ad_converter6
	xcall _AD_Converter_Conversion
	sts _ad_converter,R16
	.dbline 5858
; 	   if (RAW_dynamic_range_gain_exist6 != 0)
	lds R2,_RAW_dynamic_range_gain_exist6
	tst R2
	breq L2072
	.dbline 5859
; 	   	  dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain6);
	lds R16,_RAW_dynamic_range_gain6
	xcall _Dynamic_Range_Gain_Conversion
	sts _dynamic_range_gain,R16
	xjmp L2073
L2072:
	.dbline 5861
; 	   else
; 	   	  dynamic_range_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _dynamic_range_gain,R24
L2073:
	.dbline 5863
; 		  
; 	   if (RAW_compression_gain_exist6 != 0)
	lds R2,_RAW_compression_gain_exist6
	tst R2
	breq L2074
	.dbline 5864
; 	   	  compression_gain = Compression_Gain_Conversion(RAW_compression_gain6);
	lds R16,_RAW_compression_gain6
	xcall _Compression_Gain_Conversion
	sts _compression_gain,R16
	xjmp L2071
L2074:
	.dbline 5866
; 	   else
; 	   	  compression_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _compression_gain,R24
	.dbline 5867
; 	   }
	xjmp L2071
L2070:
	.dbline 5868
; 	else{
	.dbline 5869
; 	   dolby_surround_ex = NOT_AVAILABLE;
	ldi R24,255
	sts _dolby_surround_ex,R24
	.dbline 5870
; 	   dolby_headphone = NOT_AVAILABLE;
	sts _dolby_headphone,R24
	.dbline 5871
; 	   ad_converter = NOT_AVAILABLE;
	sts _ad_converter,R24
	.dbline 5872
; 	   dynamic_range_gain = NOT_AVAILABLE;
	sts _dynamic_range_gain,R24
	.dbline 5873
; 	   compression_gain = NOT_AVAILABLE;
	sts _compression_gain,R24
	.dbline 5874
; 	   }
L2071:
	.dbline 5875
; 	if (RAW_audio_production_info6 != 0){
	lds R2,_RAW_audio_production_info6
	tst R2
	breq L2076
	.dbline 5875
	.dbline 5876
; 	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level6);
	lds R16,_RAW_DD_mix_level6
	xcall _Dolby_MixLevel_Conversion
	sts _mixlevel,R16
	.dbline 5877
; 	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type6);
	lds R16,_RAW_DD_room_type6
	xcall _Dolby_RoomType_Conversion
	sts _room_type,R16
	.dbline 5878
; 	   }
	xjmp L2077
L2076:
	.dbline 5879
; 	else{
	.dbline 5880
; 	   mixlevel = NOT_AVAILABLE;
	ldi R24,255
	sts _mixlevel,R24
	.dbline 5881
; 	   room_type = NOT_AVAILABLE;
	sts _room_type,R24
	.dbline 5882
; 	   }
L2077:
	.dbline 5883
; 	}
L2064:
	.dbline 5884
;  if (ProgramNumber == NO7){
	lds R24,_ProgramNumber
	cpi R24,55
	breq X78
	xjmp L2078
X78:
	.dbline 5884
	.dbline 5885
;  	Dolby_Dialogue_Normalization_Conversion7();
	xcall _Dolby_Dialogue_Normalization_Conversion7
	.dbline 5886
; 	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel7);
	lds R16,_RAW_center_mixlevel7
	xcall _Center_Mixlevel_Conversion
	sts _center_mixlevel,R16
	.dbline 5887
; 	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel7);
	lds R16,_RAW_surround_mixlevel7
	xcall _Surround_Mixlevel_Conversion
	sts _surround_mixlevel,R16
	.dbline 5888
; 	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode7);
	lds R16,_RAW_dolby_bitstream_mode7
	xcall _Dolby_Bitstream_Conversion
	sts _dolby_bitstream_mode,R16
	.dbline 5889
; 	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode7);
	lds R16,_RAW_dolby_surround_mode7
	xcall _Dolby_Surround_Conversion
	sts _dolby_surround_mode,R16
	.dbline 5890
; 	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation7);
	lds R16,_RAW_rf_overmodulation7
	xcall _RF_Overmodulation_Conversion
	sts _rf_overmodulation,R16
	.dbline 5891
; 	begin_gain = Begin_Gain_Conversion(RAW_begin_gain7_1, RAW_begin_gain7_2);
	lds R18,_RAW_begin_gain7_2
	lds R16,_RAW_begin_gain7_1
	xcall _Begin_Gain_Conversion
	sts _begin_gain+1,R17
	sts _begin_gain,R16
	.dbline 5892
; 	end_gain = End_Gain_Conversion(RAW_end_gain7_1, RAW_end_gain7_2);
	lds R18,_RAW_end_gain7_2
	lds R16,_RAW_end_gain7_1
	xcall _End_Gain_Conversion
	sts _end_gain+1,R17
	sts _end_gain,R16
	.dbline 5893
; 	original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream7);
	lds R16,_RAW_original_bitstream7
	xcall _Original_Bitstream_Conversion
	sts _original_bitstream,R16
	.dbline 5894
; 	copyright = Copyright_Conversion(RAW_copyright7);
	lds R16,_RAW_copyright7
	xcall _Copyright_Conversion
	sts _copyright,R16
	.dbline 5895
; 	DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter7);
	lds R16,_RAW_DC_highpass_filter7
	xcall _DC_Highpass_Filter_Conversion
	sts _DC_highpass_filter,R16
	.dbline 5896
; 	bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter7);
	lds R16,_RAW_bandwidth_lowpass_filter7
	xcall _Bandwidth_Lowpass_Filter_Conversion
	sts _bandwidth_lowpass_filter,R16
	.dbline 5897
; 	LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter7);
	lds R16,_RAW_LFE_lowpass_filter7
	xcall _LFE_Lowpass_Filter_Conversion
	sts _LFE_lowpass_filter,R16
	.dbline 5898
; 	surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn7);
	lds R16,_RAW_surround_3db_attn7
	xcall _Surround_3db_Attn_Conversion
	sts _surround_3db_attn,R16
	.dbline 5899
; 	surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift7);
	lds R16,_RAW_surround_90_phase_shift7
	xcall _Surround_Phase_Shift_Conversion
	sts _surround_90_phase_shift,R16
	.dbline 5901
; 	   
; 	if (RAW_extra_bitstream_mode1_7 != 0){
	lds R2,_RAW_extra_bitstream_mode1_7
	tst R2
	breq L2080
	.dbline 5901
	.dbline 5902
; 	   DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix7);
	lds R16,_RAW_DD_stereo_downmix7
	xcall _Dolby_Stereo_Downmix_Conversion
	sts _DD_stereo_downmix,R16
	.dbline 5903
; 	   if (DD_stereo_downmix != 0){
	tst R16
	breq L2082
	.dbline 5903
	.dbline 5904
; 	   	  DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix7);
	lds R16,_RAW_DD_lt_rt_surround_mix7
	xcall _Dolby_Lt_Rt_Surround_Conversion
	sts _DD_lt_rt_surround_mix,R16
	.dbline 5905
; 	   	  DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix7);
	lds R16,_RAW_DD_lt_rt_center_mix7
	xcall _Dolby_Lt_Rt_Center_Conversion
	sts _DD_lt_rt_center_mix,R16
	.dbline 5906
; 	   	  DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix7);
	lds R16,_RAW_DD_lo_ro_center_mix7
	xcall _Dolby_Lo_Ro_Center_Conversion
	sts _DD_lo_ro_center_mix,R16
	.dbline 5907
; 	   	  DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix7);
	lds R16,_RAW_DD_lo_ro_surround_mix7
	xcall _Dolby_Lo_Ro_Surround_Conversion
	sts _DD_lo_ro_surround_mix,R16
	.dbline 5908
; 	   	  }
	xjmp L2081
L2082:
	.dbline 5909
; 	   else{
	.dbline 5910
; 	      DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5911
; 	   	  DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5912
; 	   	  DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5913
; 	   	  DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5914
; 	   	  }
	.dbline 5915
; 	   }
	xjmp L2081
L2080:
	.dbline 5916
; 	else{
	.dbline 5917
; 	   DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5918
; 	   DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5919
; 	   DD_stereo_downmix = NOT_AVAILABLE;
	sts _DD_stereo_downmix,R24
	.dbline 5920
; 	   DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5921
; 	   DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5922
; 	   }
L2081:
	.dbline 5924
; 	   
; 	if (RAW_extra_bitstream_mode2_7 != 0){
	lds R2,_RAW_extra_bitstream_mode2_7
	tst R2
	breq L2084
	.dbline 5924
	.dbline 5925
; 	   dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex7);
	lds R16,_RAW_dolby_surround_ex7
	xcall _Dolby_Surround_Ex_Conversion
	sts _dolby_surround_ex,R16
	.dbline 5926
; 	   dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone7);
	lds R16,_RAW_dolby_headphone7
	xcall _Dolby_Headphone_Conversion
	sts _dolby_headphone,R16
	.dbline 5927
; 	   ad_converter = AD_Converter_Conversion(RAW_ad_converter7);
	lds R16,_RAW_ad_converter7
	xcall _AD_Converter_Conversion
	sts _ad_converter,R16
	.dbline 5928
; 	   if (RAW_dynamic_range_gain_exist7 != 0)
	lds R2,_RAW_dynamic_range_gain_exist7
	tst R2
	breq L2086
	.dbline 5929
; 	   	  dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain7);
	lds R16,_RAW_dynamic_range_gain7
	xcall _Dynamic_Range_Gain_Conversion
	sts _dynamic_range_gain,R16
	xjmp L2087
L2086:
	.dbline 5931
; 	   else
; 	   	  dynamic_range_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _dynamic_range_gain,R24
L2087:
	.dbline 5933
; 		  
; 	   if (RAW_compression_gain_exist7 != 0)
	lds R2,_RAW_compression_gain_exist7
	tst R2
	breq L2088
	.dbline 5934
; 	   	  compression_gain = Compression_Gain_Conversion(RAW_compression_gain7);
	lds R16,_RAW_compression_gain7
	xcall _Compression_Gain_Conversion
	sts _compression_gain,R16
	xjmp L2085
L2088:
	.dbline 5936
; 	   else
; 	   	  compression_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _compression_gain,R24
	.dbline 5937
; 	   }
	xjmp L2085
L2084:
	.dbline 5938
; 	else{
	.dbline 5939
; 	   dolby_surround_ex = NOT_AVAILABLE;
	ldi R24,255
	sts _dolby_surround_ex,R24
	.dbline 5940
; 	   dolby_headphone = NOT_AVAILABLE;
	sts _dolby_headphone,R24
	.dbline 5941
; 	   ad_converter = NOT_AVAILABLE;
	sts _ad_converter,R24
	.dbline 5942
; 	   dynamic_range_gain = NOT_AVAILABLE;
	sts _dynamic_range_gain,R24
	.dbline 5943
; 	   compression_gain = NOT_AVAILABLE;
	sts _compression_gain,R24
	.dbline 5944
; 	   }
L2085:
	.dbline 5946
; 	   
; 	if (RAW_audio_production_info7 != 0){
	lds R2,_RAW_audio_production_info7
	tst R2
	breq L2090
	.dbline 5946
	.dbline 5947
; 	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level7);
	lds R16,_RAW_DD_mix_level7
	xcall _Dolby_MixLevel_Conversion
	sts _mixlevel,R16
	.dbline 5948
; 	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type7);
	lds R16,_RAW_DD_room_type7
	xcall _Dolby_RoomType_Conversion
	sts _room_type,R16
	.dbline 5949
; 	   }
	xjmp L2091
L2090:
	.dbline 5950
; 	else{
	.dbline 5951
; 	   mixlevel = NOT_AVAILABLE;
	ldi R24,255
	sts _mixlevel,R24
	.dbline 5952
; 	   room_type = NOT_AVAILABLE;
	sts _room_type,R24
	.dbline 5953
; 	   }
L2091:
	.dbline 5954
; 	}
L2078:
	.dbline 5955
;  if (ProgramNumber == NO8){
	lds R24,_ProgramNumber
	cpi R24,56
	breq X79
	xjmp L2092
X79:
	.dbline 5955
	.dbline 5956
;  	Dolby_Dialogue_Normalization_Conversion8();
	xcall _Dolby_Dialogue_Normalization_Conversion8
	.dbline 5957
; 	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel8);
	lds R16,_RAW_center_mixlevel8
	xcall _Center_Mixlevel_Conversion
	sts _center_mixlevel,R16
	.dbline 5958
; 	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel8);
	lds R16,_RAW_surround_mixlevel8
	xcall _Surround_Mixlevel_Conversion
	sts _surround_mixlevel,R16
	.dbline 5959
; 	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode8);
	lds R16,_RAW_dolby_bitstream_mode8
	xcall _Dolby_Bitstream_Conversion
	sts _dolby_bitstream_mode,R16
	.dbline 5960
; 	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode8);
	lds R16,_RAW_dolby_surround_mode8
	xcall _Dolby_Surround_Conversion
	sts _dolby_surround_mode,R16
	.dbline 5961
; 	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation8);
	lds R16,_RAW_rf_overmodulation8
	xcall _RF_Overmodulation_Conversion
	sts _rf_overmodulation,R16
	.dbline 5962
; 	begin_gain = Begin_Gain_Conversion(RAW_begin_gain8_1, RAW_begin_gain8_2);
	lds R18,_RAW_begin_gain8_2
	lds R16,_RAW_begin_gain8_1
	xcall _Begin_Gain_Conversion
	sts _begin_gain+1,R17
	sts _begin_gain,R16
	.dbline 5963
; 	end_gain = End_Gain_Conversion(RAW_end_gain8_1, RAW_end_gain8_2);
	lds R18,_RAW_end_gain8_2
	lds R16,_RAW_end_gain8_1
	xcall _End_Gain_Conversion
	sts _end_gain+1,R17
	sts _end_gain,R16
	.dbline 5964
; 	original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream8);
	lds R16,_RAW_original_bitstream8
	xcall _Original_Bitstream_Conversion
	sts _original_bitstream,R16
	.dbline 5965
; 	copyright = Copyright_Conversion(RAW_copyright8);
	lds R16,_RAW_copyright8
	xcall _Copyright_Conversion
	sts _copyright,R16
	.dbline 5966
; 	DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter8);
	lds R16,_RAW_DC_highpass_filter8
	xcall _DC_Highpass_Filter_Conversion
	sts _DC_highpass_filter,R16
	.dbline 5967
; 	bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter8);
	lds R16,_RAW_bandwidth_lowpass_filter8
	xcall _Bandwidth_Lowpass_Filter_Conversion
	sts _bandwidth_lowpass_filter,R16
	.dbline 5968
; 	LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter8);
	lds R16,_RAW_LFE_lowpass_filter8
	xcall _LFE_Lowpass_Filter_Conversion
	sts _LFE_lowpass_filter,R16
	.dbline 5969
; 	surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn8);
	lds R16,_RAW_surround_3db_attn8
	xcall _Surround_3db_Attn_Conversion
	sts _surround_3db_attn,R16
	.dbline 5970
; 	surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift8);
	lds R16,_RAW_surround_90_phase_shift8
	xcall _Surround_Phase_Shift_Conversion
	sts _surround_90_phase_shift,R16
	.dbline 5972
; 	   
; 	if (RAW_extra_bitstream_mode1_8 != 0){
	lds R2,_RAW_extra_bitstream_mode1_8
	tst R2
	breq L2094
	.dbline 5972
	.dbline 5973
; 	   DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix8);
	lds R16,_RAW_DD_stereo_downmix8
	xcall _Dolby_Stereo_Downmix_Conversion
	sts _DD_stereo_downmix,R16
	.dbline 5974
; 	   if (DD_stereo_downmix != 0){
	tst R16
	breq L2096
	.dbline 5974
	.dbline 5975
; 	   	  DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix8);
	lds R16,_RAW_DD_lt_rt_surround_mix8
	xcall _Dolby_Lt_Rt_Surround_Conversion
	sts _DD_lt_rt_surround_mix,R16
	.dbline 5976
; 	   	  DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix8);
	lds R16,_RAW_DD_lt_rt_center_mix8
	xcall _Dolby_Lt_Rt_Center_Conversion
	sts _DD_lt_rt_center_mix,R16
	.dbline 5977
; 	   	  DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix8);
	lds R16,_RAW_DD_lo_ro_center_mix8
	xcall _Dolby_Lo_Ro_Center_Conversion
	sts _DD_lo_ro_center_mix,R16
	.dbline 5978
; 	   	  DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix8);
	lds R16,_RAW_DD_lo_ro_surround_mix8
	xcall _Dolby_Lo_Ro_Surround_Conversion
	sts _DD_lo_ro_surround_mix,R16
	.dbline 5979
; 		  }
	xjmp L2095
L2096:
	.dbline 5980
; 	   else{
	.dbline 5981
; 	      DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5982
; 	   	  DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5983
; 	   	  DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5984
; 	   	  DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5985
; 	   	  }
	.dbline 5986
; 	   }
	xjmp L2095
L2094:
	.dbline 5987
; 	else{
	.dbline 5988
; 	   DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5989
; 	   DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5990
; 	   DD_stereo_downmix = NOT_AVAILABLE;
	sts _DD_stereo_downmix,R24
	.dbline 5991
; 	   DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5992
; 	   DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5993
; 	   }
L2095:
	.dbline 5995
; 	   
; 	if (RAW_extra_bitstream_mode2_8 != 0){
	lds R2,_RAW_extra_bitstream_mode2_8
	tst R2
	breq L2098
	.dbline 5995
	.dbline 5996
; 	   dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex8);
	lds R16,_RAW_dolby_surround_ex8
	xcall _Dolby_Surround_Ex_Conversion
	sts _dolby_surround_ex,R16
	.dbline 5997
; 	   dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone8);
	lds R16,_RAW_dolby_headphone8
	xcall _Dolby_Headphone_Conversion
	sts _dolby_headphone,R16
	.dbline 5998
; 	   ad_converter = AD_Converter_Conversion(RAW_ad_converter8);
	lds R16,_RAW_ad_converter8
	xcall _AD_Converter_Conversion
	sts _ad_converter,R16
	.dbline 5999
; 	   if (RAW_dynamic_range_gain_exist8 != 0)
	lds R2,_RAW_dynamic_range_gain_exist8
	tst R2
	breq L2100
	.dbline 6000
; 	   	  dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain8);
	lds R16,_RAW_dynamic_range_gain8
	xcall _Dynamic_Range_Gain_Conversion
	sts _dynamic_range_gain,R16
	xjmp L2101
L2100:
	.dbline 6002
; 	   else
; 	   	  dynamic_range_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _dynamic_range_gain,R24
L2101:
	.dbline 6004
; 		  
; 	   if (RAW_compression_gain_exist8 != 0)
	lds R2,_RAW_compression_gain_exist8
	tst R2
	breq L2102
	.dbline 6005
; 	   	  compression_gain = Compression_Gain_Conversion(RAW_compression_gain8);
	lds R16,_RAW_compression_gain8
	xcall _Compression_Gain_Conversion
	sts _compression_gain,R16
	xjmp L2099
L2102:
	.dbline 6007
; 	   else
; 	   	  compression_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _compression_gain,R24
	.dbline 6008
; 	   }
	xjmp L2099
L2098:
	.dbline 6009
; 	else{
	.dbline 6010
; 	   dolby_surround_ex = NOT_AVAILABLE;
	ldi R24,255
	sts _dolby_surround_ex,R24
	.dbline 6011
; 	   dolby_headphone = NOT_AVAILABLE;
	sts _dolby_headphone,R24
	.dbline 6012
; 	   ad_converter = NOT_AVAILABLE;
	sts _ad_converter,R24
	.dbline 6013
; 	   dynamic_range_gain = NOT_AVAILABLE;
	sts _dynamic_range_gain,R24
	.dbline 6014
; 	   compression_gain = NOT_AVAILABLE;
	sts _compression_gain,R24
	.dbline 6015
; 	   }
L2099:
	.dbline 6016
; 	if (RAW_audio_production_info8 != 0){
	lds R2,_RAW_audio_production_info8
	tst R2
	breq L2104
	.dbline 6016
	.dbline 6017
; 	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level8);
	lds R16,_RAW_DD_mix_level8
	xcall _Dolby_MixLevel_Conversion
	sts _mixlevel,R16
	.dbline 6018
; 	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type8);
	lds R16,_RAW_DD_room_type8
	xcall _Dolby_RoomType_Conversion
	sts _room_type,R16
	.dbline 6019
; 	   }
	xjmp L2105
L2104:
	.dbline 6020
; 	else{
	.dbline 6021
; 	   mixlevel = NOT_AVAILABLE;
	ldi R24,255
	sts _mixlevel,R24
	.dbline 6022
; 	   room_type = NOT_AVAILABLE;
	sts _room_type,R24
	.dbline 6023
; 	   }
L2105:
	.dbline 6024
L2092:
	.dbline -2
L1993:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Bitstream_Format_Conversion _Dolby_Bitstream_Format_Conversion fV
;           data -> R20
	.even
_Dolby_Bitstream_Format_Conversion::
	xcall push_gset1
	.dbline -1
	.dbline 6031
; 	}
;  
; }
; /****************************************************************/
; // format =  1 (PCM), 2 (Dolby Digital), 3 (Dolby E)
; /****************************************************************/
; void Dolby_Bitstream_Format_Conversion(void)
; {
	.dbline 6034
;  unsigned char data;
;  
;  if (mode != MODE4){
	lds R24,_mode
	cpi R24,4
	brne X84
	xjmp L2107
X84:
	.dbline 6034
	.dbline 6035
; 	if (lock_status == 0)
	lds R2,_lock_status
	tst R2
	brne L2109
	.dbline 6036
; 	   Dformat = 0;
	clr R2
	sts _Dformat,R2
	xjmp L2110
L2109:
	.dbline 6037
; 	else{
	.dbline 6038
; 	  switch(RAW_bitstream_format){
	lds R20,_RAW_bitstream_format
	clr R21
	cpi R20,48
	ldi R30,0
	cpc R21,R30
	breq L2117
	ldi R24,48
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brlt L2122
L2121:
	cpi R20,16
	ldi R30,0
	cpc R21,R30
	breq L2115
	ldi R24,16
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brlt L2124
L2123:
	cpi R20,0
	cpc R20,R21
	breq L2114
X80:
	xjmp L2111
L2124:
	cpi R20,32
	ldi R30,0
	cpc R21,R30
	breq L2116
	xjmp L2111
L2122:
	cpi R20,80
	ldi R30,0
	cpc R21,R30
	breq L2119
	ldi R24,80
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brlt L2126
L2125:
	cpi R20,64
	ldi R30,0
	cpc R21,R30
	breq L2118
	xjmp L2111
L2126:
	cpi R20,96
	ldi R30,0
	cpc R21,R30
	breq L2120
	xjmp L2111
X81:
	.dbline 6038
L2114:
	.dbline 6040
;  	  	 case 0:					  //Dolby Digital 32 bit
; 	  	   Dformat = 2;			  
	ldi R24,2
	sts _Dformat,R24
	.dbline 6041
; 		   break;
	xjmp L2112
L2115:
	.dbline 6043
; 	  	 case 0x10:					  //Dolby D 16-bit ch 1
; 	   	   Dformat = 2;			  
	ldi R24,2
	sts _Dformat,R24
	.dbline 6044
; 		   break;
	xjmp L2112
L2116:
	.dbline 6046
; 	  	 case 0x20:					  //Dolby D 16-bit ch 2
; 	  	   Dformat = 2;			  
	ldi R24,2
	sts _Dformat,R24
	.dbline 6047
; 		   break;
	xjmp L2112
L2117:
	.dbline 6049
; 	  	 case 0x30:					  //Dolby D 16-bit ch 1 & 2
; 	  	   Dformat = 2;			  
	ldi R24,2
	sts _Dformat,R24
	.dbline 6050
; 		   break;
	xjmp L2112
L2118:
	.dbline 6052
; 	  	 case 0x40:					  //Dolby E 24-bit 
; 	  	   Dformat = 3;
	ldi R24,3
	sts _Dformat,R24
	.dbline 6053
; 		   break;
	xjmp L2112
L2119:
	.dbline 6055
; 	  	 case 0x50:					  //Dolby E 20-bit 
; 	  	   Dformat = 3;
	ldi R24,3
	sts _Dformat,R24
	.dbline 6056
; 		   break;
	xjmp L2112
L2120:
	.dbline 6058
; 	   	 case 0x60:					  //Dolby E 16-bit 
; 	  	   Dformat = 3;
	ldi R24,3
	sts _Dformat,R24
	.dbline 6059
; 		   break;
	xjmp L2112
L2111:
	.dbline 6061
; 	  	 default:				  	  //PCM
; 	  	   Dformat = 1;
	ldi R24,1
	sts _Dformat,R24
	.dbline 6062
; 		   }
L2112:
	.dbline 6063
; 	 	}
L2110:
	.dbline 6064
; 	}
L2107:
	.dbline 6066
; 	
;  if (mode == MODE4){
	lds R24,_mode
	cpi R24,4
	breq X85
	xjmp L2127
X85:
	.dbline 6066
	.dbline 6067
; 	data = INVERT_DATA(Adata);
	lds R16,_Adata
	xcall _INVERT_DATA
	mov R20,R16
	.dbline 6068
; 	if (input != NO4){
	lds R24,_input
	cpi R24,52
	breq L2129
	.dbline 6068
	.dbline 6069
; 	   if ((data & 0x07) == 0)
	mov R24,R20
	andi R24,7
	brne L2131
	.dbline 6070
; 	   	  Dformat = 0;	   //No Lock
	clr R2
	sts _Dformat,R2
	xjmp L2130
L2131:
	.dbline 6072
; 	   else
; 	   	  Dformat = 1;	   //PCM
	ldi R24,1
	sts _Dformat,R24
	.dbline 6073
; 	   }
	xjmp L2130
L2129:
	.dbline 6074
; 	else{
	.dbline 6075
; 	   if (lock_status == 0)
	lds R2,_lock_status
	tst R2
	brne L2133
	.dbline 6076
; 	   	Dformat = 0;
	clr R2
	sts _Dformat,R2
	xjmp L2134
L2133:
	.dbline 6077
; 	   else{
	.dbline 6078
; 	    switch(RAW_bitstream_format){
	lds R20,_RAW_bitstream_format
	clr R21
	cpi R20,48
	ldi R30,0
	cpc R21,R30
	breq L2141
	ldi R24,48
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brlt L2146
L2145:
	cpi R20,16
	ldi R30,0
	cpc R21,R30
	breq L2139
	ldi R24,16
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brlt L2148
L2147:
	cpi R20,0
	cpc R20,R21
	breq L2138
X82:
	xjmp L2135
L2148:
	cpi R20,32
	ldi R30,0
	cpc R21,R30
	breq L2140
	xjmp L2135
L2146:
	cpi R20,80
	ldi R30,0
	cpc R21,R30
	breq L2143
	ldi R24,80
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brlt L2150
L2149:
	cpi R20,64
	ldi R30,0
	cpc R21,R30
	breq L2142
	xjmp L2135
L2150:
	cpi R20,96
	ldi R30,0
	cpc R21,R30
	breq L2144
	xjmp L2135
X83:
	.dbline 6078
L2138:
	.dbline 6080
;  	  	 case 0:					  //Dolby Digital
; 	  	   Dformat = 2;			  
	ldi R24,2
	sts _Dformat,R24
	.dbline 6081
; 		   break;
	xjmp L2136
L2139:
	.dbline 6083
; 	  	 case 0x10:					  //Dolby D 16-bit ch 1
; 	   	   Dformat = 2;			  
	ldi R24,2
	sts _Dformat,R24
	.dbline 6084
; 		   break;
	xjmp L2136
L2140:
	.dbline 6086
; 	  	 case 0x20:					  //Dolby D 16-bit ch 2
; 	  	   Dformat = 2;			  
	ldi R24,2
	sts _Dformat,R24
	.dbline 6087
; 		   break;
	xjmp L2136
L2141:
	.dbline 6089
; 	  	 case 0x30:					  //Dolby D 16-bit ch 1 & 2
; 	  	   Dformat = 2;			  
	ldi R24,2
	sts _Dformat,R24
	.dbline 6090
; 		   break;
	xjmp L2136
L2142:
	.dbline 6092
; 	  	 case 0x40:					  //Dolby E 24-bit 
; 	  	   Dformat = 3;
	ldi R24,3
	sts _Dformat,R24
	.dbline 6093
; 		   break;
	xjmp L2136
L2143:
	.dbline 6095
; 	  	 case 0x50:					  //Dolby E 20-bit 
; 	  	   Dformat = 3;
	ldi R24,3
	sts _Dformat,R24
	.dbline 6096
; 		   break;
	xjmp L2136
L2144:
	.dbline 6098
; 	   	 case 0x60:					  //Dolby E 16-bit 
; 	  	   Dformat = 3;
	ldi R24,3
	sts _Dformat,R24
	.dbline 6099
; 		   break;
	xjmp L2136
L2135:
	.dbline 6101
; 	  	 default:				  	  //PCM
; 	  	   Dformat = 1;
	ldi R24,1
	sts _Dformat,R24
	.dbline 6102
; 		   }
L2136:
	.dbline 6103
; 		 }
L2134:
	.dbline 6104
; 	   }
L2130:
	.dbline 6105
L2127:
	.dbline -2
L2106:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r data 20 c
	.dbend
	.dbfunc e Dolby_Frame_Rate_Conversion _Dolby_Frame_Rate_Conversion fV
	.even
_Dolby_Frame_Rate_Conversion::
	.dbline -1
	.dbline 6109
; 	}
; }
; /****************************************************************/
; void Dolby_Frame_Rate_Conversion(void)
; {
	.dbline 6111
;  //if (update_dolby_frame_rate == YES){
;  	if (Dformat == 3)	
	lds R24,_Dformat
	cpi R24,3
	brne L2152
	.dbline 6112
; 	  frame_rate = RAW_dolby_frame_rate;
	lds R2,_RAW_dolby_frame_rate
	sts _frame_rate,R2
	xjmp L2153
L2152:
	.dbline 6114
	ldi R24,255
	sts _frame_rate,R24
L2153:
	.dbline -2
L2151:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Program_Configuration_Conversion _Dolby_Program_Configuration_Conversion fV
	.even
_Dolby_Program_Configuration_Conversion::
	.dbline -1
	.dbline 6137
	.dbline 6139
	lds R24,_Dformat
	cpi R24,3
	brne L2155
	.dbline 6139
	.dbline 6140
	lds R2,_RAW_program_configuration
	sts _configuration,R2
	.dbline 6142
L2155:
	.dbline -2
L2154:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Digital_Program_Configuration_Conversion _Dolby_Digital_Program_Configuration_Conversion fV
	.even
_Dolby_Digital_Program_Configuration_Conversion::
	.dbline -1
	.dbline 6147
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
	.dbline 6149
;  //if (update_DD_program_configuration == YES){
;  	if (Dformat == 2){	// aslong as it is Dolby Digital
	lds R24,_Dformat
	cpi R24,2
	breq X88
	xjmp L2158
X88:
	.dbline 6149
	.dbline 6150
;  		switch(RAW_DD_program_configuration){
	lds R16,_RAW_DD_program_configuration
	clr R17
	cpi R16,96
	ldi R30,0
	cpc R17,R30
	breq L2166
	ldi R24,96
	ldi R25,0
	cp R24,R16
	cpc R25,R17
	brlt L2181
L2180:
	cpi R16,32
	ldi R30,0
	cpc R17,R30
	breq L2164
	ldi R24,32
	ldi R25,0
	cp R24,R16
	cpc R25,R17
	brlt L2183
L2182:
	cpi R16,0
	cpc R16,R17
	breq L2163
X86:
	xjmp L2160
L2183:
	cpi R16,64
	ldi R30,0
	cpc R17,R30
	breq L2165
	xjmp L2160
L2181:
	cpi R16,160
	ldi R30,0
	cpc R17,R30
	breq L2172
	ldi R24,160
	ldi R25,0
	cp R24,R16
	cpc R25,R17
	brlt L2185
L2184:
	cpi R16,128
	ldi R30,0
	cpc R17,R30
	breq L2169
	xjmp L2160
L2185:
	cpi R16,192
	ldi R30,0
	cpc R17,R30
	breq L2175
	xjmp L2160
X87:
	.dbline 6150
L2163:
	.dbline 6152
;  	  	   case 0x00:					  //1+1
; 	  	   		configuration = 0;
	clr R2
	sts _configuration,R2
	.dbline 6153
; 				break;
	xjmp L2161
L2164:
	.dbline 6155
; 	  	   case 0x20:					  //1/0
; 	       		configuration = 1;
	ldi R24,1
	sts _configuration,R24
	.dbline 6156
; 				break;
	xjmp L2161
L2165:
	.dbline 6158
; 	  	   case 0x40:					  //2/0
; 	  	   		configuration = 2;
	ldi R24,2
	sts _configuration,R24
	.dbline 6159
; 				break;
	xjmp L2161
L2166:
	.dbline 6161
; 	  	   case 0x60:					  //3/0
; 	  	   		configuration = 3;
	ldi R24,3
	sts _configuration,R24
	.dbline 6162
; 				if (RAW_LFE_configuration != 0)
	lds R2,_RAW_LFE_configuration
	tst R2
	breq L2161
	.dbline 6163
;   				   configuration = 12;
	ldi R24,12
	sts _configuration,R24
	.dbline 6164
; 				break;
	xjmp L2161
L2169:
	.dbline 6166
; 	  	   case 0x80:					  //2/1
; 	  	   		configuration = 4;
	ldi R24,4
	sts _configuration,R24
	.dbline 6167
; 				if (RAW_LFE_configuration != 0)
	lds R2,_RAW_LFE_configuration
	tst R2
	breq L2161
	.dbline 6168
;   				   configuration = 11;
	ldi R24,11
	sts _configuration,R24
	.dbline 6169
; 				break;
	xjmp L2161
L2172:
	.dbline 6171
; 	  	   case 0xA0:					  //3/1
; 	  	   		configuration = 5;
	ldi R24,5
	sts _configuration,R24
	.dbline 6172
; 				if (RAW_LFE_configuration != 0)
	lds R2,_RAW_LFE_configuration
	tst R2
	breq L2161
	.dbline 6173
;   				   configuration = 10;
	ldi R24,10
	sts _configuration,R24
	.dbline 6174
; 				break;
	xjmp L2161
L2175:
	.dbline 6176
; 	  	   case 0xC0:					  //2/2
; 	  	   		configuration = 6;
	ldi R24,6
	sts _configuration,R24
	.dbline 6177
; 				if (RAW_LFE_configuration != 0)
	lds R2,_RAW_LFE_configuration
	tst R2
	breq L2161
	.dbline 6178
;   				   configuration = 9;
	ldi R24,9
	sts _configuration,R24
	.dbline 6179
; 				break;
	xjmp L2161
L2160:
	.dbline 6181
; 	  	   default:				  		  //3/2
; 	  	   		configuration = 7;
	ldi R24,7
	sts _configuration,R24
	.dbline 6182
; 				if (RAW_LFE_configuration != 0)
	lds R2,_RAW_LFE_configuration
	tst R2
	breq L2178
	.dbline 6183
; 				   configuration = 8;
	ldi R24,8
	sts _configuration,R24
L2178:
	.dbline 6184
; 				}
L2161:
	.dbline 6188
L2158:
	.dbline -2
L2157:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Digital_Data_Rate_Conversion _Dolby_Digital_Data_Rate_Conversion fV
	.even
_Dolby_Digital_Data_Rate_Conversion::
	.dbline -1
	.dbline 6192
; 	   		//}
;        //update_DD_program_configuration = NO;
; 	   //update_LFE_configuration = NO;
; 	   }
; }
; /****************************************************************/
; void Dolby_Digital_Data_Rate_Conversion(void)
; {
	.dbline 6193
;  if (Dformat == 2)
	lds R24,_Dformat
	cpi R24,2
	brne L2187
	.dbline 6194
;  	data_rate = RAW_dolby_digital_data_rate;
	lds R2,_RAW_dolby_digital_data_rate
	sts _data_rate,R2
	xjmp L2188
L2187:
	.dbline 6196
	ldi R24,255
	sts _data_rate,R24
L2188:
	.dbline -2
L2186:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Dialogue_Normalization_Conversion1 _Dolby_Dialogue_Normalization_Conversion1 fV
	.even
_Dolby_Dialogue_Normalization_Conversion1::
	.dbline -1
	.dbline 6250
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
	.dbline 6252
;  	//if (update_dialogue_normalization1 == YES){
;  	   dialnorm1 = RAW_DD_dialogue_normalization1;
	lds R2,_RAW_DD_dialogue_normalization1
	sts _dialnorm1,R2
	.dbline 6253
; 	   dialnorm = dialnorm1;
	sts _dialnorm,R2
	.dbline -2
L2189:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Dialogue_Normalization_Conversion2 _Dolby_Dialogue_Normalization_Conversion2 fV
	.even
_Dolby_Dialogue_Normalization_Conversion2::
	.dbline -1
	.dbline 6260
; 	   //update_dialogue_normalization1 = NO;
; 	   //}
; 
; }
; /****************************************************************/
; void Dolby_Dialogue_Normalization_Conversion2(void)
; {
	.dbline 6262
;  	//if (update_dialogue_normalization2 == YES){
;  	   dialnorm2 = RAW_DD_dialogue_normalization2;
	lds R2,_RAW_DD_dialogue_normalization2
	sts _dialnorm2,R2
	.dbline 6263
; 	   dialnorm = dialnorm2;
	sts _dialnorm,R2
	.dbline -2
L2190:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Dialogue_Normalization_Conversion3 _Dolby_Dialogue_Normalization_Conversion3 fV
	.even
_Dolby_Dialogue_Normalization_Conversion3::
	.dbline -1
	.dbline 6269
; 	   //update_dialogue_normalization2 = NO;
; 	   //}
; 
; }/****************************************************************/
; void Dolby_Dialogue_Normalization_Conversion3(void)
; {
	.dbline 6271
;  	//if (update_dialogue_normalization3 == YES){
;  	   dialnorm3 = RAW_DD_dialogue_normalization3;
	lds R2,_RAW_DD_dialogue_normalization3
	sts _dialnorm3,R2
	.dbline 6272
; 	   dialnorm = dialnorm3;
	sts _dialnorm,R2
	.dbline -2
L2191:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Dialogue_Normalization_Conversion4 _Dolby_Dialogue_Normalization_Conversion4 fV
	.even
_Dolby_Dialogue_Normalization_Conversion4::
	.dbline -1
	.dbline 6278
; 	   //update_dialogue_normalization3 = NO;
; 	   //}
; 
; }/****************************************************************/
; void Dolby_Dialogue_Normalization_Conversion4(void)
; {
	.dbline 6280
;  	//if (update_dialogue_normalization4 == YES){
;  	   dialnorm4 = RAW_DD_dialogue_normalization4;
	lds R2,_RAW_DD_dialogue_normalization4
	sts _dialnorm4,R2
	.dbline 6281
; 	   dialnorm = dialnorm4;
	sts _dialnorm,R2
	.dbline -2
L2192:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Dialogue_Normalization_Conversion5 _Dolby_Dialogue_Normalization_Conversion5 fV
	.even
_Dolby_Dialogue_Normalization_Conversion5::
	.dbline -1
	.dbline 6287
; 	   //update_dialogue_normalization4 = NO;
; 	   //}
; 
; }/****************************************************************/
; void Dolby_Dialogue_Normalization_Conversion5(void)
; {
	.dbline 6289
;  	//if (update_dialogue_normalization5 == YES){
;  	   dialnorm5 = RAW_DD_dialogue_normalization5;
	lds R2,_RAW_DD_dialogue_normalization5
	sts _dialnorm5,R2
	.dbline 6290
; 	   dialnorm = dialnorm5;
	sts _dialnorm,R2
	.dbline -2
L2193:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Dialogue_Normalization_Conversion6 _Dolby_Dialogue_Normalization_Conversion6 fV
	.even
_Dolby_Dialogue_Normalization_Conversion6::
	.dbline -1
	.dbline 6296
; 	   //update_dialogue_normalization5 = NO;
; 	   //}
; 
; }/****************************************************************/
; void Dolby_Dialogue_Normalization_Conversion6(void)
; {
	.dbline 6298
;  	//if (update_dialogue_normalization6 == YES){
;  	   dialnorm6 = RAW_DD_dialogue_normalization6;
	lds R2,_RAW_DD_dialogue_normalization6
	sts _dialnorm6,R2
	.dbline 6299
; 	   dialnorm = dialnorm6;
	sts _dialnorm,R2
	.dbline -2
L2194:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Dialogue_Normalization_Conversion7 _Dolby_Dialogue_Normalization_Conversion7 fV
	.even
_Dolby_Dialogue_Normalization_Conversion7::
	.dbline -1
	.dbline 6305
; 	   //update_dialogue_normalization6 = NO;
; 	   //}
; 
; }/****************************************************************/
; void Dolby_Dialogue_Normalization_Conversion7(void)
; {
	.dbline 6307
;  	//if (update_dialogue_normalization7 == YES){
;  	   dialnorm7 = RAW_DD_dialogue_normalization7;
	lds R2,_RAW_DD_dialogue_normalization7
	sts _dialnorm7,R2
	.dbline 6308
; 	   dialnorm = dialnorm7;
	sts _dialnorm,R2
	.dbline -2
L2195:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Dialogue_Normalization_Conversion8 _Dolby_Dialogue_Normalization_Conversion8 fV
	.even
_Dolby_Dialogue_Normalization_Conversion8::
	.dbline -1
	.dbline 6314
; 	   //update_dialogue_normalization7 = NO;
; 	   //}
; 
; }/****************************************************************/
; void Dolby_Dialogue_Normalization_Conversion8(void)
; {
	.dbline 6316
;  	//if (update_dialogue_normalization8 == YES){
;  	   dialnorm8 = RAW_DD_dialogue_normalization8;
	lds R2,_RAW_DD_dialogue_normalization8
	sts _dialnorm8,R2
	.dbline 6317
; 	   dialnorm = dialnorm8;
	sts _dialnorm,R2
	.dbline -2
L2196:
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
	.dbline 6324
; 	   //update_dialogue_normalization8 = NO;
; 	   //}
; 
; }
; /****************************************************************/
; unsigned char Dolby_MixLevel_Conversion(unsigned char data)
; {
	.dbline 6327
; 	unsigned char data1;
; 	
; 	data = data >> 1;
	lsr R16
	.dbline 6328
; 	data1 = data + 80;
	mov R20,R16
	subi R20,176    ; addi 80
	.dbline 6330
; 	 
;     return data1;
	mov R16,R20
	.dbline -2
L2197:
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
	.dbline 6334
; }
; /****************************************************************/
; unsigned char Dolby_RoomType_Conversion(unsigned char data)
; {
	.dbline 6337
; 	unsigned char data1;
; 	
; 	data = data >> 6;
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	.dbline 6338
; 	data1 = data;
	mov R20,R16
	.dbline 6340
; 	 
;     return data1;
	.dbline -2
L2198:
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
	.dbline 6344
; }
; /****************************************************************/
; unsigned char Dolby_Lt_Rt_Surround_Conversion(unsigned char data)
; {
	.dbline 6345
;  unsigned char data1=0;
	clr R20
	.dbline 6347
;  
;  data = data >> 3;
	lsr R16
	lsr R16
	lsr R16
	.dbline 6348
;  data1 = data;
	mov R20,R16
	.dbline 6350
;  
;  return data1;
	.dbline -2
L2199:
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
	.dbline 6354
; }
; /****************************************************************/
; unsigned char Dolby_Lt_Rt_Center_Conversion(unsigned char data)
; {
	.dbline 6355
;  unsigned char data1=0;
	clr R20
	.dbline 6357
;  
;  data1 = data;
	mov R20,R16
	.dbline 6359
;  
;  return data1;
	.dbline -2
L2200:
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
	.dbline 6363
; }
; /****************************************************************/
; unsigned char Dolby_Stereo_Downmix_Conversion(unsigned char data)
; {
	.dbline 6364
;  unsigned char data1=0;
	clr R20
	.dbline 6366
;  
;  data1 = data1 >> 6;
	lsr R20
	lsr R20
	lsr R20
	lsr R20
	lsr R20
	lsr R20
	.dbline 6367
;  data = data1;
	mov R16,R20
	.dbline 6369
;  
;  return data1;
	.dbline -2
L2201:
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
	.dbline 6373
; }
; /****************************************************************/
; unsigned char Dolby_Lo_Ro_Center_Conversion(unsigned char data)
; {
	.dbline 6374
;  unsigned char data1=0;
	clr R20
	.dbline 6376
;  
;  data1 = data;
	mov R20,R16
	.dbline 6378
;  
;  return data1;
	.dbline -2
L2202:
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
	.dbline 6382
; }
; /****************************************************************/
; unsigned char Dolby_SampleRate_Conversion(unsigned char data)
; {
	.dbline 6383
;  unsigned char data1=0;
	clr R20
	.dbline 6385
;  
;  data = data >> 6;
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	.dbline 6386
;  data1 = data;
	mov R20,R16
	.dbline 6388
;  
;  return data1;
	.dbline -2
L2203:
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
	.dbline 6392
; }
; /****************************************************************/
; unsigned char Dolby_Lo_Ro_Surround_Conversion(unsigned char data)
; {
	.dbline 6393
;  unsigned char data1=0;
	clr R20
	.dbline 6395
;  
;  data = data >> 3;
	lsr R16
	lsr R16
	lsr R16
	.dbline 6396
;  data1 = data;
	mov R20,R16
	.dbline 6398
;  
;  return data1;
	.dbline -2
L2204:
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
	.dbline 6402
; }
; /****************************************************************/
; unsigned char Dolby_Surround_Ex_Conversion(unsigned char data)
; {
	.dbline 6403
;  unsigned char data1=0;
	clr R20
	.dbline 6405
;  
;  data = data >> 5;
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	.dbline 6406
;  data1 = data;
	mov R20,R16
	.dbline 6408
;  
;  return data1;
	.dbline -2
L2205:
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
	.dbline 6412
; }
; /****************************************************************/
; unsigned char Dolby_Headphone_Conversion(unsigned char data)
; {
	.dbline 6413
;  unsigned char data1=0;
	clr R20
	.dbline 6415
;  
;  data = data >> 3;
	lsr R16
	lsr R16
	lsr R16
	.dbline 6416
;  data1 = data;
	mov R20,R16
	.dbline 6418
;  
;  return data1;
	.dbline -2
L2206:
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
	.dbline 6422
; }
; /****************************************************************/
; unsigned char AD_Converter_Conversion(unsigned char data)
; {
	.dbline 6423
;  unsigned char data1=0;
	clr R20
	.dbline 6425
;  
;  data = data >> 2;
	lsr R16
	lsr R16
	.dbline 6426
;  data1 = data;
	mov R20,R16
	.dbline 6428
;  
;  return data1;
	.dbline -2
L2207:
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
	.dbline 6432
; }
; /****************************************************************/
; unsigned char Original_Bitstream_Conversion(unsigned char data)
; {
	.dbline 6433
;  unsigned char data1=0;
	clr R20
	.dbline 6435
;  
;  data = data >> 6;
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	.dbline 6436
;  data1 = data;
	mov R20,R16
	.dbline 6438
;  
;  return data1;
	.dbline -2
L2208:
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
	.dbline 6442
; }
; /****************************************************************/
; unsigned char Copyright_Conversion(unsigned char data)
; {
	.dbline 6443
;  unsigned char data1=0;
	clr R20
	.dbline 6445
;  
;  data = data >> 5;
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	.dbline 6446
;  data1 = data;
	mov R20,R16
	.dbline 6448
;  
;  return data1;
	.dbline -2
L2209:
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
	.dbline 6452
; }
; /****************************************************************/
; unsigned char DC_Highpass_Filter_Conversion(unsigned char data)
; {
	.dbline 6453
;  unsigned char data1=0;
	clr R20
	.dbline 6455
;  
;  data = data >> 4;
	mov R24,R16
	swap R24
	andi R24,#0x0F
	mov R16,R24
	.dbline 6456
;  data1 = data;
	mov R20,R24
	.dbline 6458
;  
;  return data1;
	.dbline -2
L2210:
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
	.dbline 6462
; }
; /****************************************************************/
; unsigned char Bandwidth_Lowpass_Filter_Conversion(unsigned char data)
; {
	.dbline 6463
;  unsigned char data1=0;
	clr R20
	.dbline 6465
;  
;  data = data >> 3;
	lsr R16
	lsr R16
	lsr R16
	.dbline 6466
;  data1 = data;
	mov R20,R16
	.dbline 6468
;  
;  return data1;
	.dbline -2
L2211:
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
	.dbline 6472
; }
; /****************************************************************/
; unsigned char LFE_Lowpass_Filter_Conversion(unsigned char data)
; {
	.dbline 6473
;  unsigned char data1=0;
	clr R20
	.dbline 6475
;  
;  data = data >> 2;
	lsr R16
	lsr R16
	.dbline 6476
;  data1 = data;
	mov R20,R16
	.dbline 6478
;  
;  return data1;
	.dbline -2
L2212:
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
	.dbline 6482
; }
; /****************************************************************/
; unsigned char Surround_3db_Attn_Conversion(unsigned char data)
; {
	.dbline 6483
;  unsigned char data1=0;
	clr R20
	.dbline 6485
;  
;  data = data >> 1;
	lsr R16
	.dbline 6486
;  data1 = data;
	mov R20,R16
	.dbline 6488
;  
;  return data1;
	.dbline -2
L2213:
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
	.dbline 6492
; }
; /****************************************************************/
; unsigned char Surround_Phase_Shift_Conversion(unsigned char data)
; {
	.dbline 6493
;  unsigned char data1=0;
	clr R20
	.dbline 6495
;  
;  data1 = data;
	mov R20,R16
	.dbline 6497
;  
;  return data1;
	.dbline -2
L2214:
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
	.dbline 6501
; }
; /****************************************************************/
; unsigned char Dynamic_Range_Gain_Conversion(unsigned char data)
; {
	.dbline 6502
;  unsigned char data1=0;
	clr R20
	.dbline 6504
;  
;  data1 = data;
	mov R20,R16
	.dbline 6506
;  
;  return data1;
	.dbline -2
L2215:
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
	.dbline 6510
; }
; /****************************************************************/
; unsigned char Compression_Gain_Conversion(unsigned char data)
; {
	.dbline 6511
;  unsigned char data1=0;
	clr R20
	.dbline 6513
;  
;  data1 = data;
	mov R20,R16
	.dbline 6515
;  
;  return data1;
	.dbline -2
L2216:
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
	.dbline 6519
; }
; /****************************************************************/
; unsigned char Center_Mixlevel_Conversion(unsigned char data)
; {
	.dbline 6520
;  unsigned char data1=0;
	clr R20
	.dbline 6522
;  
;  data = data >> 2;
	lsr R16
	lsr R16
	.dbline 6523
;  data1 = data;
	mov R20,R16
	.dbline 6525
;   
;  return data1;
	.dbline -2
L2217:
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
	.dbline 6529
; }
; /****************************************************************/
; unsigned char Surround_Mixlevel_Conversion(unsigned char data)
; {
	.dbline 6530
;  unsigned char data1=0;
	clr R20
	.dbline 6532
;  
;  data1 = data;
	mov R20,R16
	.dbline 6534
;  
;  return data1;
	.dbline -2
L2218:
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
	.dbline 6538
; }
; /****************************************************************/
; unsigned char Dolby_Bitstream_Conversion(unsigned char data)
; {
	.dbline 6539
;  unsigned char data1=0;
	clr R20
	.dbline 6541
;  
;  data = data >> 4;
	mov R24,R16
	swap R24
	andi R24,#0x0F
	mov R16,R24
	.dbline 6542
;  data1 = data;
	mov R20,R24
	.dbline 6544
;  
;  return data1;
	.dbline -2
L2219:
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
	.dbline 6548
; }
; /****************************************************************/
; unsigned char Dolby_Surround_Conversion(unsigned char data)
; {
	.dbline 6549
;  unsigned char data1=0;
	clr R20
	.dbline 6551
;  
;  data = data >> 6;
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	.dbline 6552
;  data1 = data;
	mov R20,R16
	.dbline 6554
;  
;  return data;
	.dbline -2
L2220:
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
	.dbline 6558
; }
; /****************************************************************/
; unsigned char RF_Overmodulation_Conversion(unsigned char data)
; {
	.dbline 6559
;  unsigned char data1=0;
	clr R20
	.dbline 6561
;  
;  data = data >> 7;
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	.dbline 6562
;  data1 = data;
	mov R20,R16
	.dbline 6564
;  
;  return data;
	.dbline -2
L2221:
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
	.dbline 6568
; }
; /****************************************************************/
; unsigned int Begin_Gain_Conversion(unsigned char data1, unsigned char data2)
; {
	.dbline 6569
;  unsigned int data3=0;
	clr R20
	clr R21
	.dbline 6571
;  
;  data3 = data1;
	mov R20,R16
	clr R21
	.dbline 6572
;  data3 = data3 << 8;
	mov R21,R20
	clr R20
	.dbline 6573
;  data3 = data3 | data2;
	mov R2,R18
	clr R3
	or R20,R2
	or R21,R3
	.dbline 6575
;  
;  return data3;
	movw R16,R20
	.dbline -2
L2222:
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
	.dbline 6579
; }
; /*****************************************************************/
; unsigned int End_Gain_Conversion(unsigned char data1, unsigned char data2)
; {
	.dbline 6580
;  unsigned int data3=0;
	clr R20
	clr R21
	.dbline 6582
;  
;  data3 = data1;
	mov R20,R16
	clr R21
	.dbline 6583
;  data3 = data3 << 8;
	mov R21,R20
	clr R20
	.dbline 6584
;  data3 = data3 | data2;
	mov R2,R18
	clr R3
	or R20,R2
	or R21,R3
	.dbline 6586
;  
;  return data3;
	movw R16,R20
	.dbline -2
L2223:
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
	.dbline 6591
; }
; /************* END OF THE DOLBY METADATA ROUTINES ****************/
; /*****************************************************************/
; unsigned char INVERT_DATA(unsigned char data)
; {
	.dbline 6594
;  unsigned char i;
;  
;  i = data ^ 0xFF;				   //invert data
	ldi R24,255
	ldi R25,0
	mov R20,R16
	clr R21
	eor R20,R24
	eor R21,R25
	.dbline 6596
; 
;  return i;
	mov R16,R20
	.dbline -2
L2224:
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
	.dbline 6600
; }  
; /**************************************************************/
; void TRANSLATE_AUDIO_INPUT_TYPE(void)
; {
	.dbline 6603
;  unsigned char i;
;  
;  i = INVERT_DATA(Astatus);					// invert status register
	lds R16,_Astatus
	xcall _INVERT_DATA
	mov R20,R16
	.dbline 6604
;  i = i & Adata;								// 1 = DATA, 0 = PCM
	lds R2,_Adata
	and R20,R2
	.dbline 6605
;  PORTC = PORTC & CS8416_AUDIO_TYPE_MASK | i;
	in R24,0x15
	andi R24,240
	or R24,R20
	out 0x15,R24
	.dbline -2
L2225:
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
	.dbline 6610
;  //PORTC = PORTC | i;
; }
; /*****************************************************************/
; unsigned char ISOLATE_INPUT_STATUS(unsigned char data)
; {
	.dbline 6611
;  data = INVERT_DATA(data);			// from the CS8416 locked = 0, not locked = 1
	mov R16,R20
	xcall _INVERT_DATA
	mov R20,R16
	.dbline 6613
;   
;  if (mode == MODE2){
	lds R24,_mode
	cpi R24,2
	brne L2227
	.dbline 6613
	.dbline 6614
;  	data = data & INPUT_MASK_MODE2;
	andi R20,15
	.dbline 6615
; 	}
	xjmp L2228
L2227:
	.dbline 6620
; // else if ((mode == MODE6) && ((input_type == SDI12) || (input_type == SDI34))){
; //    //data = data & (INPUT1_MASK || INPUT2_MASK || INPUT3_MASK || INPUT4_MASK);		// need to isolate for input1 and input2
; //	data = data & INPUT_MASK_MODE2;
; //	}	
;  else if (mode == MODE6){
	lds R24,_mode
	cpi R24,6
	brne L2229
	.dbline 6620
	.dbline 6621
;  	data = data & INPUT_MASK_MODE2;
	andi R20,15
	.dbline 6622
; 	}
	xjmp L2230
L2229:
	.dbline 6623
;  else{
	.dbline 6624
;  	if (input == NO1)
	lds R24,_input
	cpi R24,49
	brne L2231
	.dbline 6625
;  	   data = data & INPUT1_MASK;		// need to isolate for input1
	andi R20,1
L2231:
	.dbline 6626
;     if (input == NO2)
	lds R24,_input
	cpi R24,50
	brne L2233
	.dbline 6627
;  	   data = data & INPUT2_MASK;		// need to isolate for input2
	andi R20,2
L2233:
	.dbline 6628
;     if (input == NO3)
	lds R24,_input
	cpi R24,51
	brne L2235
	.dbline 6629
;  	   data = data & INPUT3_MASK;		// need to isolate for input3
	andi R20,4
L2235:
	.dbline 6630
;     if (input == NO4)
	lds R24,_input
	cpi R24,52
	brne L2237
	.dbline 6631
;  	   data = data & INPUT4_MASK;		// need to isolate for input4
	andi R20,8
L2237:
	.dbline 6632
; 	}
L2230:
L2228:
	.dbline 6634
; 	
;  return data;
	mov R16,R20
	.dbline -2
L2226:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r data 20 c
	.dbend
	.dbfunc e TRANSLATE_AUDIO_REFERENCE_INPUT _TRANSLATE_AUDIO_REFERENCE_INPUT fV
	.even
_TRANSLATE_AUDIO_REFERENCE_INPUT::
	.dbline -1
	.dbline 6638
; }
; /*****************************************************************/
; void TRANSLATE_AUDIO_REFERENCE_INPUT(void)
; {
	.dbline 6639
;  if (reference == INTERNAL)
	lds R2,_reference
	tst R2
	brne L2240
	.dbline 6640
;   	CS8416_write5(0x04,0x80); 		// internal reference
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write5
L2240:
	.dbline 6641
;  if (reference == AES75)
	lds R24,_reference
	cpi R24,1
	brne L2242
	.dbline 6642
;  	CS8416_write5(0x04,0x88); 		// AES75 reference
	ldi R18,136
	ldi R16,4
	xcall _CS8416_write5
L2242:
	.dbline 6643
	lds R24,_reference
	cpi R24,2
	brne L2244
	.dbline 6644
	ldi R18,146
	ldi R16,4
	xcall _CS8416_write5
L2244:
	.dbline -2
L2239:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e DATA_initialization _DATA_initialization fV
;              i -> R16
	.even
_DATA_initialization::
	.dbline -1
	.dbline 6650
;  if (reference == AES110)
;  	CS8416_write5(0x04,0x92); 		// AES110 reference
; }
; /*****************************************************************/
; /* 			EEPROM FUNCTIONS									 */
; /*****************************************************************/
; void DATA_initialization(void)
; {
	.dbline 6653
;  unsigned char i;
;  
;  i=0;
	clr R16
	xjmp L2248
L2247:
	.dbline 6654
	.dbline 6655
	ldi R24,<_mix_gainA
	ldi R25,>_mix_gainA
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,61
	std z+0,R24
	.dbline 6656
	inc R16
	.dbline 6657
L2248:
	.dbline 6654
;  while (i<8){
	cpi R16,8
	brlo L2247
	.dbline 6658
;  	   mix_gainA[i] = 61;
; 	   i++;
; 	   }
;  i=0;
	clr R16
	xjmp L2251
L2250:
	.dbline 6659
	.dbline 6660
	ldi R24,<_mix_gainB
	ldi R25,>_mix_gainB
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,61
	std z+0,R24
	.dbline 6661
	inc R16
	.dbline 6662
L2251:
	.dbline 6659
;  while (i<8){
	cpi R16,8
	brlo L2250
	.dbline 6663
;  	   mix_gainB[i] = 61;
; 	   i++;
; 	   }
;  i=0;
	clr R16
	xjmp L2254
L2253:
	.dbline 6664
	.dbline 6665
	ldi R24,<_mix_gainC
	ldi R25,>_mix_gainC
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,61
	std z+0,R24
	.dbline 6666
	inc R16
	.dbline 6667
L2254:
	.dbline 6664
;  while (i<8){
	cpi R16,8
	brlo L2253
	.dbline 6668
;  	   mix_gainC[i] = 61;
; 	   i++;
; 	   }
;  i=0;
	clr R16
	xjmp L2257
L2256:
	.dbline 6669
	.dbline 6670
	ldi R24,<_mix_gainD
	ldi R25,>_mix_gainD
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,61
	std z+0,R24
	.dbline 6671
	inc R16
	.dbline 6672
L2257:
	.dbline 6669
;  while (i<8){
	cpi R16,8
	brlo L2256
	.dbline 6673
;  	   mix_gainD[i] = 61;
; 	   i++;
; 	   }
;  i=0;
	clr R16
	xjmp L2260
L2259:
	.dbline 6674
	.dbline 6675
	ldi R24,<_mix_gainA_R
	ldi R25,>_mix_gainA_R
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,61
	std z+0,R24
	.dbline 6676
	inc R16
	.dbline 6677
L2260:
	.dbline 6674
;  while (i<8){
	cpi R16,8
	brlo L2259
	.dbline 6678
;  	   mix_gainA_R[i] = 61;
; 	   i++;
; 	   }
;  i=0;
	clr R16
	xjmp L2263
L2262:
	.dbline 6679
	.dbline 6680
	ldi R24,<_mix_gainB_R
	ldi R25,>_mix_gainB_R
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,61
	std z+0,R24
	.dbline 6681
	inc R16
	.dbline 6682
L2263:
	.dbline 6679
;  while (i<8){
	cpi R16,8
	brlo L2262
	.dbline 6683
;  	   mix_gainB_R[i] = 61;
; 	   i++;
; 	   }
;  i=0;
	clr R16
	xjmp L2266
L2265:
	.dbline 6684
	.dbline 6685
	ldi R24,<_mix_gainC_R
	ldi R25,>_mix_gainC_R
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,61
	std z+0,R24
	.dbline 6686
	inc R16
	.dbline 6687
L2266:
	.dbline 6684
;  while (i<8){
	cpi R16,8
	brlo L2265
	.dbline 6688
;  	   mix_gainC_R[i] = 61;
; 	   i++;
; 	   }
;  i=0;
	clr R16
	xjmp L2269
L2268:
	.dbline 6689
	.dbline 6690
	ldi R24,<_mix_gainD_R
	ldi R25,>_mix_gainD_R
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,61
	std z+0,R24
	.dbline 6691
	inc R16
	.dbline 6692
L2269:
	.dbline 6689
;  while (i<8){
	cpi R16,8
	brlo L2268
	.dbline 6694
;  	   mix_gainD_R[i] = 61;
; 	   i++;
; 	   }
; 	   
;  ALTERA_BUFFER_in[0] = ALIGNED_DATA0;
	ldi R24,86
	sts _ALTERA_BUFFER_in,R24
	.dbline 6695
;  ALTERA_BUFFER_in[1] = ALIGNED_DATA1;
	ldi R24,50
	sts _ALTERA_BUFFER_in+1,R24
	.dbline 6696
;  ALTERA_BUFFER_in[2] = ALIGNED_DATA2;
	ldi R24,48
	sts _ALTERA_BUFFER_in+2,R24
	.dbline 6697
;  ALTERA_BUFFER_in[3] = ALIGNED_DATA3;
	ldi R24,49
	sts _ALTERA_BUFFER_in+3,R24
	.dbline -2
L2246:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.dbfunc e SAVE_MIX_IN_EEPROM _SAVE_MIX_IN_EEPROM fV
	.even
_SAVE_MIX_IN_EEPROM::
	sbiw R28,4
	.dbline -1
	.dbline 6702
;  
; }
; /*************************************************************/
; void SAVE_MIX_IN_EEPROM(void)
; {
	.dbline 6703
;  if ((save_data == YES) && (preset_gain_receive != YES)){
	lds R24,_save_data
	cpi R24,1
	breq X93
	xjmp L2275
X93:
	lds R24,_preset_gain_receive
	cpi R24,1
	brne X94
	xjmp L2275
X94:
	.dbline 6703
	.dbline 6704
;  	UART0_disable();
	xcall _UART0_disable
	.dbline 6705
; 	SPI_disable();
	xcall _SPI_disable
	.dbline 6707
; 	
;  	save_data = NO;
	clr R2
	sts _save_data,R2
	.dbline 6708
;     current_preset = NO_PRESET;
	ldi R24,255
	sts _current_preset,R24
	.dbline 6710
; 	
;  	if (save_preset == PRESETA){
	lds R2,_save_preset
	tst R2
	brne L2277
	.dbline 6710
	xjmp L2280
L2279:
	.dbline 6713
	wdr
L2280:
	.dbline 6712
;   	   // Store key information, if startup does not read 0xAA at address 64 do not allow information to be read from EEPROM
;    	   while (EEPROMwrite(KEY_ADDRESS, KEY))
	ldi R18,170
	ldi R16,255
	ldi R17,0
	xcall _EEPROMwrite
	cpi R16,0
	cpc R16,R17
	brne L2279
X89:
	.dbline 6714
; 			WDR();
; 	   WDR();
	wdr
	.dbline 6715
; 	   SAVE(mix_channelsA_Ldata, mix_channelsA_Rdata, mix_gainA, mix_gainA_R);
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
	.dbline 6716
; 	   }
	xjmp L2278
L2277:
	.dbline 6718
; 	   
;  	else if (save_preset == PRESETB){
	lds R24,_save_preset
	cpi R24,1
	brne L2282
	.dbline 6718
	xjmp L2285
L2284:
	.dbline 6721
	wdr
L2285:
	.dbline 6720
;        // Store key information, if startup does not read 0xAA at address 64 do not allow information to be read from EEPROM
;   	   while (EEPROMwrite(KEY_ADDRESS-1, KEY))
	ldi R18,170
	ldi R16,254
	ldi R17,0
	xcall _EEPROMwrite
	cpi R16,0
	cpc R16,R17
	brne L2284
X90:
	.dbline 6722
; 			WDR();
; 	   WDR();
	wdr
	.dbline 6723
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
	.dbline 6724
; 	   }
	xjmp L2283
L2282:
	.dbline 6726
; 	   
;  	else if (save_preset == PRESETC){
	lds R24,_save_preset
	cpi R24,2
	brne L2287
	.dbline 6726
	xjmp L2290
L2289:
	.dbline 6729
	wdr
L2290:
	.dbline 6728
;        // Store key information, if startup does not read 0xAA at address 64 do not allow information to be read from EEPROM
;        while (EEPROMwrite(KEY_ADDRESS-2, KEY))
	ldi R18,170
	ldi R16,253
	ldi R17,0
	xcall _EEPROMwrite
	cpi R16,0
	cpc R16,R17
	brne L2289
X91:
	.dbline 6730
; 			WDR();
; 	   WDR();
	wdr
	.dbline 6731
; 	   SAVE(mix_channelsC_Ldata, mix_channelsC_Rdata, mix_gainC, mix_gainC_R);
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
	.dbline 6732
; 	   }
	xjmp L2288
L2287:
	.dbline 6734
; 	   
;  	else if (save_preset == PRESETD){
	lds R24,_save_preset
	cpi R24,3
	brne L2292
	.dbline 6734
	xjmp L2295
L2294:
	.dbline 6737
	wdr
L2295:
	.dbline 6736
;        // Store key information, if startup does not read 0xAA at address 64 do not allow information to be read from EEPROM
;        while (EEPROMwrite(KEY_ADDRESS-3, KEY))
	ldi R18,170
	ldi R16,252
	ldi R17,0
	xcall _EEPROMwrite
	cpi R16,0
	cpc R16,R17
	brne L2294
X92:
	.dbline 6738
; 			WDR();
; 	   WDR();
	wdr
	.dbline 6739
; 	   SAVE(mix_channelsD_Ldata, mix_channelsD_Rdata, mix_gainD, mix_gainD_R);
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
	.dbline 6740
; 	   }
L2292:
L2288:
L2283:
L2278:
	.dbline 6742
	xcall _UART0_enable
	.dbline 6743
	xcall _SPI_enable
	.dbline 6745
L2275:
	.dbline -2
L2274:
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
	.dbline 6749
; 	   
; 	UART0_enable();
; 	SPI_enable();
; 	
;  	}
; }
; /*************************************************************/
; void SAVE(unsigned char data1, unsigned char data2, unsigned char *data3, unsigned char *data4)
; {
	.dbline 6750
;  int index = 0;
	clr R20
	clr R21
	xjmp L2299
L2298:
	.dbline 6753
	wdr
L2299:
	.dbline 6752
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
	brne L2298
X95:
	.dbline 6756
; 		WDR();
; 		
; 	// clear watchdog timer, just in case
;  	WDR();
	wdr
	.dbline 6757
;  	index++;
	subi R20,255  ; offset = 1
	sbci R21,255
	xjmp L2302
L2301:
	.dbline 6760
	wdr
L2302:
	.dbline 6759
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
	brne L2301
X96:
	.dbline 6763
; 		WDR();
; 	 
; 	// clear watchdog timer, just in case
; 	WDR();
	wdr
	.dbline 6764
; 	index++;
	subi R20,255  ; offset = 1
	sbci R21,255
	xjmp L2305
X97:
	.dbline 6766
; 	
;  while (index < 10){
L2307:
	.dbline 6768
	wdr
L2308:
	.dbline 6767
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
	brne L2307
X98:
	.dbline 6771
	wdr
	.dbline 6773
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 6774
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 6775
L2305:
	.dbline 6766
	cpi R20,10
	ldi R30,0
	cpc R21,R30
	brlt L2308
	xjmp L2311
X99:
	.dbline 6777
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
L2313:
	.dbline 6779
	wdr
L2314:
	.dbline 6778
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
	brne L2313
X100:
	.dbline 6782
	wdr
	.dbline 6784
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 6785
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 6786
L2311:
	.dbline 6777
	cpi R20,18
	ldi R30,0
	cpc R21,R30
	brlt L2314
	.dbline -2
L2297:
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
	.dbline 6791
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
	.dbline 6792
;  unsigned char data, index=1, array_index=0;
	ldi R20,1
	.dbline 6792
	clr R22
	.dbline 6794
;  
;  UART0_disable();
	xcall _UART0_disable
	.dbline 6795
;  SPI_disable();
	xcall _SPI_disable
	.dbline 6797
; 	
;  data = EEPROMread(KEY_ADDRESS);		// check if valid data has been stored in EEPROM
	ldi R16,255
	ldi R17,0
	xcall _EEPROMread
	mov R10,R16
	.dbline 6799
;  
;  if (data == KEY){
	cpi R16,170
	brne L2317
	.dbline 6799
	.dbline 6800
;  	index = 1;
	.dbline 6801
; 	mix_channelsA_Ldata = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	sts _mix_channelsA_Ldata,R16
	.dbline 6803
; 	// clear watchdog timer, just in case
;  	index++;
	inc R20
	.dbline 6804
; 	WDR();
	wdr
	.dbline 6806
; 	
; 	mix_channelsA_Rdata = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	sts _mix_channelsA_Rdata,R16
	.dbline 6807
; 	index++;
	inc R20
	.dbline 6809
; 	
; 	array_index = 0;
	.dbline 6811
;  	// clear watchdog timer, just in case
;  	WDR();
	wdr
	xjmp L2320
L2319:
	.dbline 6813
	.dbline 6814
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
	.dbline 6815
	inc R20
	.dbline 6816
	inc R22
	.dbline 6817
L2320:
	.dbline 6813
; 	  
; 	while (array_index < 8){
	cpi R22,8
	brlo L2319
	.dbline 6819
; 	  mix_gainA[array_index] = EEPROMread(index);
; 	  index++;
; 	  array_index++;
; 	  }
; 	 
; 	  array_index = 0;
	clr R22
	.dbline 6821
;  	  // clear watchdog timer, just in case
;  	  WDR();
	wdr
	xjmp L2323
L2322:
	.dbline 6823
	.dbline 6824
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
	.dbline 6825
	inc R20
	.dbline 6826
	inc R22
	.dbline 6827
L2323:
	.dbline 6823
; 	  
; 	while (array_index < 8){
	cpi R22,8
	brlo L2322
	.dbline 6828
; 	  mix_gainA_R[array_index] = EEPROMread(index);
; 	  index++;
; 	  array_index++;
; 	  }
;  }
L2317:
	.dbline 6830
;  
;  data = EEPROMread(KEY_ADDRESS-1);		// check if valid data has been stored in EEPROM
	ldi R16,254
	ldi R17,0
	xcall _EEPROMread
	mov R10,R16
	.dbline 6831
;  array_index=0
	clr R22
	wdr
	.dbline 6834
;  // clear watchdog timer, just in case
;  WDR();
;  if (data == KEY){
	cpi R16,170
	breq X101
	xjmp L2325
X101:
	.dbline 6834
	.dbline 6835
; 	index = 19;
	ldi R20,19
	.dbline 6836
; 	mix_channelsB_Ldata = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	sts _mix_channelsB_Ldata,R16
	.dbline 6838
; 	// clear watchdog timer, just in case
;  	index++;
	inc R20
	.dbline 6839
; 	WDR();
	wdr
	.dbline 6841
; 	
; 	mix_channelsB_Rdata = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	sts _mix_channelsB_Rdata,R16
	.dbline 6842
; 	index++;
	inc R20
	.dbline 6844
; 	
; 	array_index = 0;
	.dbline 6846
;  	// clear watchdog timer, just in case
;  	WDR();
	wdr
	xjmp L2328
L2327:
	.dbline 6848
	.dbline 6849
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
	.dbline 6850
	inc R20
	.dbline 6851
	inc R22
	.dbline 6852
L2328:
	.dbline 6848
; 	  
; 	while (array_index < 8){
	cpi R22,8
	brlo L2327
	.dbline 6854
; 	  mix_gainB[array_index] = EEPROMread(index);
; 	  index++;
; 	  array_index++;
; 	  }
; 	  
; 	  array_index=0;
	clr R22
	.dbline 6856
;  	  // clear watchdog timer, just in case
;  	  WDR();
	wdr
	xjmp L2331
L2330:
	.dbline 6858
	.dbline 6859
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
	.dbline 6860
	inc R20
	.dbline 6861
	inc R22
	.dbline 6862
L2331:
	.dbline 6858
; 	  
; 	while (array_index < 8){
	cpi R22,8
	brlo L2330
	.dbline 6863
; 	  mix_gainB_R[array_index] = EEPROMread(index);
; 	  index++;
; 	  array_index++;
; 	  }
;   }
L2325:
	.dbline 6865
;   
;   data = EEPROMread(KEY_ADDRESS-2);		// check if valid data has been stored in EEPROM
	ldi R16,253
	ldi R17,0
	xcall _EEPROMread
	mov R10,R16
	.dbline 6866
;   array_index=0;
	clr R22
	.dbline 6868
;   // clear watchdog timer, just in case
;   WDR();
	wdr
	.dbline 6869
;   if (data == KEY){
	cpi R16,170
	breq X102
	xjmp L2333
X102:
	.dbline 6869
	.dbline 6870
; 	index = 37;
	ldi R20,37
	.dbline 6871
; 	mix_channelsC_Ldata = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	sts _mix_channelsC_Ldata,R16
	.dbline 6873
; 	// clear watchdog timer, just in case
;  	index++;
	inc R20
	.dbline 6874
; 	WDR();
	wdr
	.dbline 6876
; 	
; 	mix_channelsC_Rdata = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	sts _mix_channelsC_Rdata,R16
	.dbline 6877
; 	index++;
	inc R20
	.dbline 6879
; 	
; 	array_index=0;
	.dbline 6881
; 	// clear watchdog timer, just in case
; 	WDR();
	wdr
	xjmp L2336
L2335:
	.dbline 6883
	.dbline 6884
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
	.dbline 6885
	inc R20
	.dbline 6886
	inc R22
	.dbline 6887
L2336:
	.dbline 6883
; 	
; 	while (array_index < 8){
	cpi R22,8
	brlo L2335
	.dbline 6889
; 	  mix_gainC[array_index] = EEPROMread(index);
; 	  index++;
; 	  array_index++;
; 	  }
; 	  
; 	  array_index=0;
	clr R22
	.dbline 6891
; 	  // clear watchdog timer, just in case
; 	  WDR();
	wdr
	xjmp L2339
L2338:
	.dbline 6893
	.dbline 6894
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
	.dbline 6895
	inc R20
	.dbline 6896
	inc R22
	.dbline 6897
L2339:
	.dbline 6893
; 	
; 	while (array_index < 8){
	cpi R22,8
	brlo L2338
	.dbline 6898
; 	  mix_gainC_R[array_index] = EEPROMread(index);
; 	  index++;
; 	  array_index++;
; 	  }
;    }
L2333:
	.dbline 6900
;    
;    data = EEPROMread(KEY_ADDRESS-3);		// check if valid data has been stored in EEPROM
	ldi R16,252
	ldi R17,0
	xcall _EEPROMread
	mov R10,R16
	.dbline 6901
;    array_index=0;
	clr R22
	.dbline 6903
;    // clear watchdog timer, just in case
;    WDR();
	wdr
	.dbline 6904
;    if (data == KEY){
	cpi R16,170
	breq X103
	xjmp L2341
X103:
	.dbline 6904
	.dbline 6905
;    	 index = 55;
	ldi R20,55
	.dbline 6906
; 	 mix_channelsD_Ldata = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	sts _mix_channelsD_Ldata,R16
	.dbline 6908
; 	// clear watchdog timer, just in case
;  	index++;
	inc R20
	.dbline 6909
; 	WDR();
	wdr
	.dbline 6911
; 	
; 	mix_channelsD_Rdata = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	sts _mix_channelsD_Rdata,R16
	.dbline 6912
; 	index++;
	inc R20
	.dbline 6914
; 		
; 	array_index=0;
	.dbline 6916
; 	// clear watchdog timer, just in case
; 	WDR();
	wdr
	xjmp L2344
L2343:
	.dbline 6918
	.dbline 6919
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
	.dbline 6920
	inc R20
	.dbline 6921
	inc R22
	.dbline 6922
L2344:
	.dbline 6918
; 	    
; 	while (array_index < 8){
	cpi R22,8
	brlo L2343
	.dbline 6924
; 	  mix_gainD[array_index] = EEPROMread(index);
; 	  index++;
; 	  array_index++;
; 	  }
; 	  
; 	  array_index=0;
	clr R22
	.dbline 6926
; 	  // clear watchdog timer, just in case
; 	  WDR();
	wdr
	xjmp L2347
L2346:
	.dbline 6928
	.dbline 6929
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
	.dbline 6930
	inc R20
	.dbline 6931
	inc R22
	.dbline 6932
L2347:
	.dbline 6928
; 	    
; 	while (array_index < 8){
	cpi R22,8
	brlo L2346
	.dbline 6933
; 	  mix_gainD_R[array_index] = EEPROMread(index);
; 	  index++;
; 	  array_index++;
; 	  }
; 	}
L2341:
	.dbline 6935
; 	
;   UART0_enable();
	xcall _UART0_enable
	.dbline 6936
;   SPI_enable();
	xcall _SPI_enable
	.dbline -2
L2316:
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
	.dbline 6941
; 	
; }
; /*************************************************************/
; unsigned char RECALL(unsigned char offset)
; {
	.dbline 6942
;  unsigned char index = offset, array_index = 0;
	mov R22,R10
	.dbline 6942
	clr R20
	xjmp L2351
L2350:
	.dbline 6945
	.dbline 6946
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
	.dbline 6947
	inc R22
	.dbline 6948
	inc R20
	.dbline 6951
	wdr
	.dbline 6952
L2351:
	.dbline 6945
;  unsigned char data1[CHANNELS];
;  
;  while (index < (offset + 8)){
	mov R24,R10
	subi R24,248    ; addi 8
	cp R22,R24
	brlo L2350
	.dbline 6954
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
L2349:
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
	.dbline 6958
; }
; /*************************************************************/
; void SAVE_MODE_IN_EEPROM(void)
; {
	.dbline 6960
;  
;  UART0_disable();
	xcall _UART0_disable
	.dbline 6961
;  SPI_disable();
	xcall _SPI_disable
	xjmp L2356
L2355:
	.dbline 6965
	wdr
L2356:
	.dbline 6964
;  
;  // Store key information, if startup does not read 0xAA at address 64 do not allow information to be read from EEPROM
;    	while (EEPROMwrite(KEY_ADDRESS_MODE, KEY))
	ldi R18,170
	ldi R16,230
	ldi R17,0
	xcall _EEPROMwrite
	cpi R16,0
	cpc R16,R17
	brne L2355
X104:
	.dbline 6967
; 		WDR();
; 	
; 	WDR();
	wdr
	.dbline 6968
;  	SAVE_DATA(MODE_ADDRESS, mode);
	lds R18,_mode
	ldi R16,229
	xcall _SAVE_DATA
	.dbline 6969
; 	WDR();
	wdr
	.dbline 6970
; 	SAVE_DATA(OUTPUT_ADDRESS, output);
	lds R18,_output
	ldi R16,228
	xcall _SAVE_DATA
	.dbline 6971
; 	WDR();
	wdr
	.dbline 6972
; 	SAVE_DATA(DIM_ADDRESS, dim);
	lds R18,_dim
	ldi R16,227
	xcall _SAVE_DATA
	.dbline 6973
; 	WDR();
	wdr
	.dbline 6974
; 	SAVE_DATA(SPEAKER_ADDRESS, speaker_enabled);
	lds R18,_speaker_enabled
	ldi R16,226
	xcall _SAVE_DATA
	.dbline 6975
; 	WDR();
	wdr
	.dbline 6976
; 	SAVE_DATA(MONITOR_ADDRESS, monitor_output);
	lds R18,_monitor_output
	ldi R16,225
	xcall _SAVE_DATA
	.dbline 6977
; 	WDR();
	wdr
	.dbline 6978
; 	SAVE_DATA(REFERENCE_ADDRESS, reference);
	lds R18,_reference
	ldi R16,224
	xcall _SAVE_DATA
	.dbline 6979
; 	WDR();
	wdr
	.dbline 6980
; 	SAVE_DATA(CALIBRATION_ADDRESS, calibration);
	lds R18,_calibration
	ldi R16,222
	xcall _SAVE_DATA
	.dbline 6981
; 	WDR();
	wdr
	.dbline 6983
; 			
;  UART0_enable();
	xcall _UART0_enable
	.dbline 6984
;  SPI_enable();
	xcall _SPI_enable
	.dbline -2
L2354:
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
	.dbline 6989
;  	
; }
; /*************************************************************/
; void SAVE_DATA(unsigned char address1, unsigned char data1)
; {
	xjmp L2360
L2359:
	.dbline 6991
	wdr
L2360:
	.dbline 6990
;  while (EEPROMwrite(address1, data1))
	mov R18,R20
	mov R16,R22
	clr R17
	xcall _EEPROMwrite
	cpi R16,0
	cpc R16,R17
	brne L2359
X105:
	.dbline -2
L2358:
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
	.dbline 6995
; 	WDR();
; }
; /*************************************************************/
; void RECALL_MODE_FROM_EEPROM(void)
; {
	.dbline 6998
;  unsigned char data;
;  
;  UART0_disable();
	xcall _UART0_disable
	.dbline 6999
;  SPI_disable();
	xcall _SPI_disable
	.dbline 7001
; 	
;  data = EEPROMread(KEY_ADDRESS_MODE);		// check if valid data has been stored in EEPROM
	ldi R16,230
	ldi R17,0
	xcall _EEPROMread
	mov R20,R16
	.dbline 7003
;  
;  if (data == KEY){
	cpi R16,170
	breq X106
	xjmp L2363
X106:
	.dbline 7003
	.dbline 7004
;  	WDR();
	wdr
	.dbline 7005
; 	mode = EEPROMread(MODE_ADDRESS);
	ldi R16,229
	ldi R17,0
	xcall _EEPROMread
	sts _mode,R16
	.dbline 7006
; 	setup_temp_mode = mode;
	mov R2,R16
	sts _setup_temp_mode,R2
	.dbline 7007
; 	WDR();
	wdr
	.dbline 7008
; 	output = EEPROMread(OUTPUT_ADDRESS);
	ldi R16,228
	ldi R17,0
	xcall _EEPROMread
	sts _output,R16
	.dbline 7009
; 	WDR();
	wdr
	.dbline 7010
; 	dim = EEPROMread(DIM_ADDRESS);
	ldi R16,227
	ldi R17,0
	xcall _EEPROMread
	sts _dim,R16
	.dbline 7011
; 	WDR();
	wdr
	.dbline 7012
; 	speaker_enabled = EEPROMread(SPEAKER_ADDRESS);
	ldi R16,226
	ldi R17,0
	xcall _EEPROMread
	sts _speaker_enabled,R16
	.dbline 7013
; 	WDR();
	wdr
	.dbline 7014
; 	monitor_output = EEPROMread(MONITOR_ADDRESS);
	ldi R16,225
	ldi R17,0
	xcall _EEPROMread
	sts _monitor_output,R16
	.dbline 7015
; 	WDR();
	wdr
	.dbline 7016
; 	reference = EEPROMread(REFERENCE_ADDRESS);
	ldi R16,224
	ldi R17,0
	xcall _EEPROMread
	sts _reference,R16
	.dbline 7017
; 	WDR();
	wdr
	.dbline 7018
; 	input_type = EEPROMread(SOURCE_ADDRESS);
	ldi R16,223
	ldi R17,0
	xcall _EEPROMread
	sts _input_type,R16
	.dbline 7019
; 	WDR();
	wdr
	.dbline 7020
; 	calibration = EEPROMread(CALIBRATION_ADDRESS);
	ldi R16,222
	ldi R17,0
	xcall _EEPROMread
	sts _calibration,R16
	.dbline 7021
; 	WDR();
	wdr
	.dbline 7022
; 	}
L2363:
	.dbline 7024
; 
;  UART0_enable();
	xcall _UART0_enable
	.dbline 7025
;  SPI_enable();
	xcall _SPI_enable
	.dbline -2
L2362:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r data 20 c
	.dbend
	.dbfunc e CALIBRATION_SETUP _CALIBRATION_SETUP fV
	.even
_CALIBRATION_SETUP::
	.dbline -1
	.dbline 7030
; 	
; }
; /*****************************************************************/
; void CALIBRATION_SETUP(void)
; {
	.dbline 7034
	lds R16,_calibration
	clr R17
	cpi R16,39
	ldi R30,0
	cpc R17,R30
	breq L2369
	cpi R16,41
	ldi R30,0
	cpc R17,R30
	breq L2370
	cpi R16,43
	ldi R30,0
	cpc R17,R30
	breq L2371
	cpi R16,45
	ldi R30,0
	cpc R17,R30
	breq L2372
	cpi R16,47
	ldi R30,0
	cpc R17,R30
	breq L2373
	cpi R16,49
	ldi R30,0
	cpc R17,R30
	breq L2374
	cpi R16,51
	ldi R30,0
	cpc R17,R30
	breq L2375
	xjmp L2366
X107:
	.dbline 7034
; 
;  //calibration_data = calibration;
;  
;  switch(calibration){
L2369:
	.dbline 7036
;   case 39:			  	// -22 reference
;   	   calibration_data = 0;
	clr R2
	sts _calibration_data,R2
	.dbline 7037
; 	   break;
	xjmp L2367
L2370:
	.dbline 7039
;   case 41:	 			// -20
;   	   calibration_data = 1;
	ldi R24,1
	sts _calibration_data,R24
	.dbline 7040
; 	   break;
	xjmp L2367
L2371:
	.dbline 7042
;   case 43:	 			// -18
;   	   calibration_data = 2;
	ldi R24,2
	sts _calibration_data,R24
	.dbline 7043
; 	   break;
	xjmp L2367
L2372:
	.dbline 7045
;   case 45:	 			// -16
;   	   calibration_data = 3;
	ldi R24,3
	sts _calibration_data,R24
	.dbline 7046
; 	   break;
	xjmp L2367
L2373:
	.dbline 7048
;   case 47:	 			// -14
;   	   calibration_data = 4;
	ldi R24,4
	sts _calibration_data,R24
	.dbline 7049
; 	   break;
	xjmp L2367
L2374:
	.dbline 7051
;   case 49:	 			// -12
;   	   calibration_data = 5;
	ldi R24,5
	sts _calibration_data,R24
	.dbline 7052
; 	   break;
	xjmp L2367
L2375:
	.dbline 7054
;   case 51:	 			// -10
;   	   calibration_data = 6;
	ldi R24,6
	sts _calibration_data,R24
	.dbline 7055
; 	   break;
	xjmp L2367
L2366:
	.dbline 7057
	nop
	.dbline 7058
L2367:
	.dbline -2
L2365:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e ANALOG_CHECK _ANALOG_CHECK fV
	.even
_ANALOG_CHECK::
	.dbline -1
	.dbline 7062
;   default:	 
;   	   NOP();
; 	   }
; } 
; /*************************************************************/
; void ANALOG_CHECK(void)
; {
	.dbline 7063
;  if ((PORTF & BIT3) == 0)
	lds R2,98
	sbrc R2,3
	rjmp L2377
	.dbline 7064
;  	analog_available = YES;
	ldi R24,1
	sts _analog_available,R24
	xjmp L2378
L2377:
	.dbline 7066
	clr R2
	sts _analog_available,R2
L2378:
	.dbline -2
L2376:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e main _main fV
	.even
_main::
	.dbline -1
	.dbline 7073
;  else
;  	 analog_available = NO;
; }
; 
; /*****************************************************************/
; /*			MAIN PROGRAM STARTS HERE							 */
; /*****************************************************************/
; void main()
; {
	.dbline 7074
;  	initialization();
	xcall _initialization
	.dbline 7076
;  	
; 	PORTG &= ~BIT0;  //HOLD THE TDM FSYNCH LOW
	lds R24,101
	andi R24,254
	sts 101,R24
	.dbline 7078
; 	
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 7079
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 7080
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 7082
; 	
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 7083
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 7084
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 7086
; 	
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 7087
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 7088
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 7090
; 	
; 	CONFIGURE_ALTERA();
	xcall _CONFIGURE_ALTERA
	.dbline 7096
; 	//LOAD_ALTERA();
; /*	//initialize the audio reciever
;  	init_CS8416();
;  	//initialize the DSP
; 	RESET_SHARC();*/
; 	RECALL_MODE_FROM_EEPROM();
	xcall _RECALL_MODE_FROM_EEPROM
	.dbline 7097
; 	RECALL_MIX_FROM_EEPROM();
	xcall _RECALL_MIX_FROM_EEPROM
	.dbline 7099
; 	
; 	ALTERA_TRANSLATE_UART0();  			 	 	   		   // sort data from UART for ALTERA
	xcall _ALTERA_TRANSLATE_UART0
	.dbline 7100
; 	ALTERA_SORT();		  	   			 	 	   		   // sort data to be sent to ALTERA
	xcall _ALTERA_SORT
	.dbline 7101
; 	ALTERA_read_write();		  	   			 	 	   // reads and writes data to the Altera
	xcall _ALTERA_read_write
	.dbline 7104
; 	
; 	//initialize the audio reciever
;  	init_CS8416();
	xcall _init_CS8416
	.dbline 7106
;  	//initialize the DSP
; 	RESET_SHARC();
	xcall _RESET_SHARC
	.dbline 7108
;     
; 	PORTG |= BIT0;  //ALLOW THE TDM FSYNCH TO FUNCTION
	lds R24,101
	ori R24,1
	sts 101,R24
	xjmp L2381
L2380:
	.dbline 7111
	.dbline 7112
	wdr
	.dbline 7116
	xcall _CS8416_READ_LOCK_ALL
	sts _Astatus,R16
	.dbline 7117
	xcall _RESET_CS8416_REF
	.dbline 7118
	lds R2,_Astatus
	sts _Adata,R2
	.dbline 7119
	xcall _TRANSLATE_AUDIO_INPUT_TYPE
	.dbline 7120
	lds R16,_Astatus
	xcall _ISOLATE_INPUT_STATUS
	sts _Astatus,R16
	.dbline 7121
	xcall _TRANSLATE_AUDIO_REFERENCE_INPUT
	.dbline 7122
	xcall _RESET_CS8416
	.dbline 7124
	wdr
	.dbline 7143
	xcall _ALTERA_TRANSLATE_UART0
	.dbline 7144
	xcall _ALTERA_SORT
	.dbline 7145
	xcall _ALTERA_read_write
	.dbline 7146
	xcall _ALIGNMENT_CHECK
	sts _error0,R16
	.dbline 7170
	in R16,0x1
	xcall _DOLBY_error
	sts _Dstatus,R16
	.dbline 7171
	xcall _SPI_translation
	.dbline 7172
	xcall _Metadata_translation
	.dbline 7174
	wdr
	.dbline 7180
	ldi R16,<_uart_rx_buffer0
	ldi R17,>_uart_rx_buffer0
	xcall _UART0_translate
	.dbline 7181
	xcall _UART0_setup
	.dbline 7182
	xcall _UART0_transmit_counter
	.dbline 7184
	wdr
	.dbline 7188
	xcall _UART1_translate
	.dbline 7190
	wdr
	.dbline 7193
	xcall _SAVE_MIX_IN_EEPROM
	.dbline 7194
	xcall _SPI_control
	.dbline 7196
	xcall _DOLBY_RESET
	.dbline 7199
L2381:
	.dbline 7110
	xjmp L2380
X108:
	.dbline -2
L2379:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\V2013\v200w.c
_analog_sdi_1::
	.blkb 1
	.dbsym e analog_sdi_1 _analog_sdi_1 c
_analog_sdi_2::
	.blkb 1
	.dbsym e analog_sdi_2 _analog_sdi_2 c
_analog_sdi_3_LSB::
	.blkb 1
	.dbsym e analog_sdi_3_LSB _analog_sdi_3_LSB c
_analog_sdi_3_MSB::
	.blkb 1
	.dbsym e analog_sdi_3_MSB _analog_sdi_3_MSB c
_analog_sdi_4::
	.blkb 1
	.dbsym e analog_sdi_4 _analog_sdi_4 c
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
