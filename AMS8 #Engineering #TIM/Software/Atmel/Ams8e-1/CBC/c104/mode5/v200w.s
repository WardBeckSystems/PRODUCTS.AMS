	.module v200w.c
	.area data(ram, con, rel)
_lock_status::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e lock_status _lock_status c
_lock_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e lock_counter _lock_counter i
_ref_lock_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e ref_lock_counter _ref_lock_counter i
_ref_lock_status::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e ref_lock_status _ref_lock_status c
_input::
	.blkb 1
	.area idata
	.byte 49
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e input _input c
_input_type::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e input_type _input_type c
_pinput_type::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e pinput_type _pinput_type c
_information_refresh::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e information_refresh _information_refresh c
_data_available0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e data_available0 _data_available0 c
_uart_received0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e uart_received0 _uart_received0 c
_uart_rx_index0::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e uart_rx_index0 _uart_rx_index0 c
_uart_tx_index0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e uart_tx_index0 _uart_tx_index0 c
_tx_send_data0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e tx_send_data0 _tx_send_data0 c
_rx_index0::
	.blkb 1
	.area idata
	.byte 32
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e rx_index0 _rx_index0 c
_rx_index_temp0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e rx_index_temp0 _rx_index_temp0 c
_uart_sort_data0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e uart_sort_data0 _uart_sort_data0 c
_uart_new_data_sorted0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e uart_new_data_sorted0 _uart_new_data_sorted0 c
_uart_received_POUND0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e uart_received_POUND0 _uart_received_POUND0 c
_uart_received_DOLLAR0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e uart_received_DOLLAR0 _uart_received_DOLLAR0 c
_translate_index0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e translate_index0 _translate_index0 c
_POUND_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e POUND_index _POUND_index c
_DOLLAR_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e DOLLAR_index _DOLLAR_index c
_uart_byte0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e uart_byte0 _uart_byte0 c
_uart_byte0_next::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e uart_byte0_next _uart_byte0_next c
_uart_received1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e uart_received1 _uart_received1 c
_uart_rx_index1::
	.blkb 1
	.area idata
	.byte 9
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e uart_rx_index1 _uart_rx_index1 c
_uart_tx_index1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e uart_tx_index1 _uart_tx_index1 c
_uart_tx_data1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e uart_tx_data1 _uart_tx_data1 c
_tx_send_data1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e tx_send_data1 _tx_send_data1 c
_rx_index1::
	.blkb 1
	.area idata
	.byte 32
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e rx_index1 _rx_index1 c
_rx_index_temp1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e rx_index_temp1 _rx_index_temp1 c
_uart_sort_data1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e uart_sort_data1 _uart_sort_data1 c
_uart_new_data_sorted1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e uart_new_data_sorted1 _uart_new_data_sorted1 c
_uart_received_POUND1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e uart_received_POUND1 _uart_received_POUND1 c
_uart_received_DOLLAR1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e uart_received_DOLLAR1 _uart_received_DOLLAR1 c
_translate_index1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e translate_index1 _translate_index1 c
_uart_byte1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e uart_byte1 _uart_byte1 c
_uart_byte1_next::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e uart_byte1_next _uart_byte1_next c
_mode1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e mode1 _mode1 c
_mode2::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e mode2 _mode2 c
_ProgramNumber::
	.blkb 1
	.area idata
	.byte 49
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e ProgramNumber _ProgramNumber c
_reference::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e reference _reference c
_speaker_mute::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e speaker_mute _speaker_mute c
_volume_level::
	.blkb 1
	.area idata
	.byte 30
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e volume_level _volume_level c
_audio_monitor::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e audio_monitor _audio_monitor c
_preset_index::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e preset_index _preset_index c
_current_preset::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e current_preset _current_preset c
_save_preset::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e save_preset _save_preset c
_preset_selector::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e preset_selector _preset_selector c
_save_data::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e save_data _save_data c
_setup_mode::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e setup_mode _setup_mode c
_setup_temp_mode::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e setup_temp_mode _setup_temp_mode c
_PLEenable::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e PLEenable _PLEenable c
_PLE::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e PLE _PLE c
_pPLEenable::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e pPLEenable _pPLEenable c
_monitor::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e monitor _monitor c
_mode::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e mode _mode c
_output::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e output _output c
_monitorON::
	.blkb 1
	.area idata
	.byte 16
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e monitorON _monitorON c
_voiceover::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e voiceover _voiceover c
_VoiceoverEnable::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e VoiceoverEnable _VoiceoverEnable c
_swap::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e swap _swap c
_DimEnable::
	.blkb 1
	.area idata
	.byte 61
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e DimEnable _DimEnable c
_dim::
	.blkb 1
	.area idata
	.byte 61
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e dim _dim c
_bypass4::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e bypass4 _bypass4 c
_bypass3::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e bypass3 _bypass3 c
_bypass2::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e bypass2 _bypass2 c
_bypass1::
	.blkb 1
	.area idata
	.byte 16
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e bypass1 _bypass1 c
_DialNormEnabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e DialNormEnabled _DialNormEnabled c
_MixLevelEnabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e MixLevelEnabled _MixLevelEnabled c
_DataRateEnabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e DataRateEnabled _DataRateEnabled c
_FrameRateEnabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e FrameRateEnabled _FrameRateEnabled c
_ext_volume_level::
	.blkb 1
	.area idata
	.byte 30
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e ext_volume_level _ext_volume_level c
_error0::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e error0 _error0 c
_mode2volume::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e mode2volume _mode2volume c
_altera_aes4_input::
	.blkb 1
	.area idata
	.byte 3
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e altera_aes4_input _altera_aes4_input c
_altera_aes3_input_MSB::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e altera_aes3_input_MSB _altera_aes3_input_MSB c
_altera_aes3_input_LSB::
	.blkb 1
	.area idata
	.byte 2
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e altera_aes3_input_LSB _altera_aes3_input_LSB c
_altera_aes2_input::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e altera_aes2_input _altera_aes2_input c
_altera_aes1_input::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e altera_aes1_input _altera_aes1_input c
_altera_audio_input::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e altera_audio_input _altera_audio_input c
_altera_reference_input::
	.blkb 1
	.area idata
	.byte 5
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e altera_reference_input _altera_reference_input c
_demuxselect::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e demuxselect _demuxselect c
_demux12select::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e demux12select _demux12select c
_monitor_output::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e monitor_output _monitor_output c
_monitor_select::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e monitor_select _monitor_select c
_monitor_individual_channels::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e monitor_individual_channels _monitor_individual_channels c
_RAW_bitstream_format1::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e RAW_bitstream_format1 _RAW_bitstream_format1 c
_RAW_bitstream_format::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e RAW_bitstream_format _RAW_bitstream_format c
_buffer_count::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e buffer_count _buffer_count c
_loop_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e loop_counter _loop_counter i
_bit_depth::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e bit_depth _bit_depth c
_dolby_reset::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e dolby_reset _dolby_reset c
_bootloader::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e bootloader _bootloader c
_mode4_flag::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e mode4_flag _mode4_flag c
_mode4_non_input4_select::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e mode4_non_input4_select _mode4_non_input4_select c
_preset_gain_receive::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e preset_gain_receive _preset_gain_receive c
_error_checker::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e error_checker _error_checker c
_speaker_enabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e speaker_enabled _speaker_enabled c
_mute_speaker_flag::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e mute_speaker_flag _mute_speaker_flag c
_calibration_data::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e calibration_data _calibration_data c
_calibration::
	.blkb 1
	.area idata
	.byte 61
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e calibration _calibration c
_dialnorm_enabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e dialnorm_enabled _dialnorm_enabled c
_dialnorm_settings::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e dialnorm_settings _dialnorm_settings c
_analog_available::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbsym e analog_available _analog_available c
	.area bootloader(rom, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.area text(rom, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbfunc e wait_ms _wait_ms fV
;              i -> R20,R21
;           time -> R16,R17
	.even
_wait_ms::
	xcall push_gset1
	.dbline -1
	.dbline 863
; //Ams8E-1 V2.00 for Issue 2 PCB
; //February 27, 2006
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
	.dbline 866
; 	int i;
; 	
; 	while(time){
	.dbline 867
; 	 		  for(i=0;i<100;i++)
	clr R20
	clr R21
L5:
	.dbline 868
	wdr
L6:
	.dbline 867
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 867
	cpi R20,100
	ldi R30,0
	cpc R21,R30
	brlt L5
	.dbline 870
	subi R16,1
	sbci R17,0
	.dbline 871
L3:
	.dbline 866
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
	.dbline 876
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
	.dbline 879
; 	int i;
; 	
; 	while(time){
	.dbline 880
; 	 		  for(i=0;i<=1;i++)
	clr R20
	clr R21
L13:
	.dbline 881
	wdr
L14:
	.dbline 880
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 880
	ldi R24,1
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge L13
	.dbline 883
	subi R16,1
	sbci R17,0
	.dbline 884
L11:
	.dbline 879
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
	.dbline 890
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
	.dbline 893
;  //stop errant interrupts until set up
; 
;  CLI(); 	   			  //disable all interrupts
	cli
	.dbline 894
;  XDIV  = 0x00; 			  //xtal divider
	clr R2
	out 0x3c,R2
	.dbline 895
;  XMCRA = 0x00; 			  //external memory
	sts 109,R2
	.dbline 896
;  port_init();
	xcall _port_init
	.dbline 897
;  spi_init();
	xcall _spi_init
	.dbline 898
;  watchdog_init();
	xcall _watchdog_init
	.dbline 899
;  uart0_init();
	xcall _uart0_init
	.dbline 900
;  uart1_init();
	xcall _uart1_init
	.dbline 902
;  
;  MCUCR = 0x00;
	clr R2
	out 0x35,R2
	.dbline 903
;  MCUCSR = 0x00;	 		  //JTAG enabled
	out 0x34,R2
	.dbline 904
;  EICRA = 0x00; 	 		  //extended ext ints
	sts 106,R2
	.dbline 905
;  EICRB = 0x00; 			  //extended ext ints
	out 0x3a,R2
	.dbline 906
;  EIMSK = 0x00;
	out 0x39,R2
	.dbline 907
;  TIMSK = 0x00; 			  //timer interrupt sources
	out 0x37,R2
	.dbline 908
;  ETIMSK = 0x00; 		  //extended timer interrupt sources
	sts 125,R2
	.dbline 909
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
	.dbline 917
; 
;  //all peripherals are now initialised
; }
; /*********************************************************************/
; // in the data direction registers 1 = output, 0 = input
; 
; void port_init(void)
; {
	.dbline 918
;  PORTA = 0xFF;
	ldi R24,255
	out 0x1b,R24
	.dbline 919
;  DDRA  = 0xF0;
	ldi R24,240
	out 0x1a,R24
	.dbline 920
;  PORTB = 0xF4;
	ldi R24,244
	out 0x18,R24
	.dbline 921
;  DDRB  = 0xFB;
	ldi R24,251
	out 0x17,R24
	.dbline 922
;  PORTC = 0xBF; //m103 output only
	ldi R24,191
	out 0x15,R24
	.dbline 923
;  DDRC  = 0xEF;
	ldi R24,239
	out 0x14,R24
	.dbline 924
;  PORTD = 0xFF;
	ldi R24,255
	out 0x12,R24
	.dbline 925
;  DDRD  = 0xBF;
	ldi R24,191
	out 0x11,R24
	.dbline 926
;  PORTE = 0xAF;
	ldi R24,175
	out 0x3,R24
	.dbline 927
;  DDRE  = 0x47;
	ldi R24,71
	out 0x2,R24
	.dbline 928
;  PORTF = 0xFF;
	ldi R24,255
	sts 98,R24
	.dbline 930
;  //DDRF  = 0xFC;
;  DDRF  = 0xF4;
	ldi R24,244
	sts 97,R24
	.dbline 931
;  PORTG = 0x1B;
	ldi R24,27
	sts 101,R24
	.dbline 932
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
	.dbline 939
;  
; }
; /******************************************************************/
; //Watchdog initialisation
; // prescale: 16K cycles
; void watchdog_init(void)
; {
	.dbline 940
;  WDR(); //this prevents a timout on enabling
	wdr
	.dbline 941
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
	.dbline 947
; }
; /*******************************************************************/
; //SPI initialisation
; // clock rate: 1228799hz
; void spi_init(void)
; {
	.dbline 948
;  SPCR = 0xCC; //setup SPI
	ldi R24,204
	out 0xd,R24
	.dbline 949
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
	.dbline 953
; }
; /*****************************************************************/
; void SPI_control(void)
; {
	.dbline 954
;  if (buffer_count >= SPI_BUFFER_CONSTANT){
	lds R24,_buffer_count
	cpi R24,3
	brlo L22
	.dbline 954
	.dbline 955
;  	SPI_disable1();
	xcall _SPI_disable1
	.dbline 956
; 	}
	xjmp L23
L22:
	.dbline 957
;  else if (loop_counter == LOOP_CONSTANT){
	lds R24,_loop_counter
	lds R25,_loop_counter+1
	cpi R24,144
	ldi R30,1
	cpc R25,R30
	brne L24
	.dbline 957
	.dbline 958
; 	SPI_enable1();
	xcall _SPI_enable1
	.dbline 959
; 	}
	xjmp L25
L24:
	.dbline 961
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
	.dbline 967
; 	
; }
; 
; 	
; void SPI_disable1(void)
; {
	.dbline 968
;  SPCR &= ~0x80;		  // disable the SPI interrupt
	cbi 0xd,7
	.dbline 969
;  buffer_full = NO;
	clr R2
	sts _buffer_full,R2
	.dbline 970
;  loop_counter = 0;
	clr R3
	sts _loop_counter+1,R3
	sts _loop_counter,R2
	.dbline 971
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
	.dbline 975
; }
; 
; void SPI_enable1(void)
; {
	.dbline 976
;  SPCR |= 0x80;		 // enable the SPI interrupt
	sbi 0xd,7
	.dbline 977
;  buffer_full = NO;
	clr R2
	sts _buffer_full,R2
	.dbline 978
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
	.dbline 983
; }
; 
; 	
; void SPI_disable(void)
; {
	.dbline 984
;  SPCR &= ~0x80;		  // disable the SPI interrupt
	cbi 0xd,7
	.dbline 985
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
	.dbline 991
;  //loop_counter = 0;
;  //buffer_count = 0;
; }
; 
; void SPI_enable(void)
; {
	.dbline 992
;  SPCR |= 0x80;		 // enable the SPI interrupt
	sbi 0xd,7
	.dbline 993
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
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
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
	.dbline 999
;  //loop_counter = 0;
; }
; /*****************************************************************/
; #pragma interrupt_handler spi_stc_isr:18
; void spi_stc_isr(void)
; {
	.dbline 1003
;  
;  //byte in SPDR has been sent/received
; 
;  if (frame_sync == NO){
	lds R2,_frame_sync
	tst R2
	brne L31
	.dbline 1003
	.dbline 1004
;  	frame_sync2 = frame_sync1;		  		//move the previous byte to the MSByte
	lds R2,_frame_sync1
	sts _frame_sync2,R2
	.dbline 1005
; 	frame_sync1 = SPDR;						//move the new byte to the LSByte
	in R2,0xf
	sts _frame_sync1,R2
	.dbline 1007
; 	
; 	if (frame_sync2 == 0x02 && frame_sync1 == 0xCF){
	lds R24,_frame_sync2
	cpi R24,2
	brne L32
	mov R24,R2
	cpi R24,207
	brne L32
	.dbline 1007
	.dbline 1008
; 	   frame_sync = YES;	   			   //if frame sync has been received, put the rest of data in the array
	ldi R24,1
	sts _frame_sync,R24
	.dbline 1009
; 	   receive_in = 0;					   //reset index
	clr R2
	sts _receive_in,R2
	.dbline 1010
; 	   }
	.dbline 1011
; 	 }   
	xjmp L32
L31:
	.dbline 1013
;  
;  else if (frame_sync == YES){
	lds R24,_frame_sync
	cpi R24,1
	brne L35
	.dbline 1013
	.dbline 1014
;  	if (receive_in < 134){
	lds R24,_receive_in
	cpi R24,134
	brsh L37
	.dbline 1014
	.dbline 1015
; 	   SPI_data_buffer[receive_in] = SPDR;		//if frame sync has been received load buffer
	ldi R24,<_SPI_data_buffer
	ldi R25,>_SPI_data_buffer
	lds R30,_receive_in
	clr R31
	add R30,R24
	adc R31,R25
	in R2,0xf
	std z+0,R2
	.dbline 1016
; 	   receive_in++;				  			//increment index
	lds R24,_receive_in
	subi R24,255    ; addi 1
	sts _receive_in,R24
	.dbline 1017
; 	   }
	xjmp L38
L37:
	.dbline 1018
; 	else{
	.dbline 1019
; 	   SPI_data_buffer[135] = SPDR;				//if frame sync has been received load buffer
	in R2,0xf
	sts _SPI_data_buffer+135,R2
	.dbline 1020
; 	   frame_sync = NO;		  					//look for next frame sync
	clr R2
	sts _frame_sync,R2
	.dbline 1021
; 	   buffer_full = YES;						//buffer is full, allow for translation
	ldi R24,1
	sts _buffer_full,R24
	.dbline 1022
; 	   }
L38:
	.dbline 1023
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
	.dbline 1034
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
	.dbline 1035
;  UCSR0B = 0x00; 	 //disable while setting baud rate
	clr R2
	out 0xa,R2
	.dbline 1036
;  UCSR0A = 0x00;
	out 0xb,R2
	.dbline 1037
;  UCSR0C = 0x06;
	ldi R24,6
	sts 149,R24
	.dbline 1038
;  UBRR0L = 0x1F; 	 //set baud rate lo
	ldi R24,31
	out 0x9,R24
	.dbline 1039
;  UBRR0H = 0x00; 	 //set baud rate hi
	sts 144,R2
	.dbline 1040
;  UCSR0B = 0x98;
	ldi R24,152
	out 0xa,R24
	.dbline 1042
; 
;  PORTF |= 0x08; 	 //set U10 to be TX
	lds R24,98
	ori R24,8
	sts 98,R24
	.dbline 1043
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
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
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
	.dbline 1049
;  
; }
; 
; #pragma interrupt_handler uart0_rx_isr:19
; void uart0_rx_isr(void)
; {
	.dbline 1050
;   uart_rx_data0 = UDR0;
	in R2,0xc
	sts _uart_rx_data0,R2
	.dbline 1052
;  
;   uart_new_data_sorted0++;
	lds R24,_uart_new_data_sorted0
	subi R24,255    ; addi 1
	sts _uart_new_data_sorted0,R24
	.dbline 1053
;   if (uart_rx_index0 == UART_RECEIVE_BUFFER){
	lds R24,_uart_rx_index0
	cpi R24,255
	brne L42
	.dbline 1053
	.dbline 1054
;  	   uart_rx_index0 = 0;
	clr R2
	sts _uart_rx_index0,R2
	.dbline 1055
; 	   uart_rx_buffer0[uart_rx_index0] = uart_rx_data0;
	ldi R24,<_uart_rx_buffer0
	ldi R25,>_uart_rx_buffer0
	mov R30,R2
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_uart_rx_data0
	std z+0,R2
	.dbline 1056
; 	   }
	xjmp L43
L42:
	.dbline 1057
	.dbline 1058
	lds R24,_uart_rx_index0
	subi R24,255    ; addi 1
	sts _uart_rx_index0,R24
	.dbline 1059
	ldi R24,<_uart_rx_buffer0
	ldi R25,>_uart_rx_buffer0
	lds R30,_uart_rx_index0
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_uart_rx_data0
	std z+0,R2
	.dbline 1060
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
	.dbline 1064
;  	else{
;  	   uart_rx_index0++;
; 	   uart_rx_buffer0[uart_rx_index0] = uart_rx_data0;
; 	   }
; }
; 
; void UART0_disable(void)
; {
	.dbline 1065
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
	.dbline 1069
; }
; 
; void UART0_enable(void)
; {
	.dbline 1070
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
	.dbline 1079
; }
; /***************************************************************/
; //UART1 initialisation
; // desired baud rate:38400
; // actual baud rate:38400 (0.0%)
; // char size: 8 bit
; // parity: Disabled
; void uart1_init(void)
; {
	.dbline 1080
;  UCSR1B = 0x00; //disable while setting baud rate
	clr R2
	sts 154,R2
	.dbline 1081
;  UCSR1A = 0x00;
	sts 155,R2
	.dbline 1082
;  UCSR1C = 0x06;
	ldi R24,6
	sts 157,R24
	.dbline 1083
;  UBRR1L = 0x07; //set baud rate lo
	ldi R24,7
	sts 153,R24
	.dbline 1084
;  UBRR1H = 0x00; //set baud rate hi
	sts 152,R2
	.dbline 1085
;  UCSR1B = 0x98;
	ldi R24,152
	sts 154,R24
	.dbline 1087
;  
;  PORTD |= 0x20; 	 //set U10 to be TX
	sbi 0x12,5
	.dbline 1088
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
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
	.dbfunc e uart1_rx_isr _uart1_rx_isr fV
	.even
_uart1_rx_isr::
	st -y,R2
	st -y,R24
	in R2,0x3f
	st -y,R2
	.dbline -1
	.dbline 1094
	.dbline 1095
	lds R2,156
	sts _uart_rx_data1,R2
	.dbline 1096
	mov R24,R2
	cpi R24,80
	brne L48
	.dbline 1097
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
	.dbline 1105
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
	.dbline 1106
;  if (bootloader == YES){
	lds R24,_bootloader
	cpi R24,1
	brne L51
	.dbline 1106
	.dbline 1107
;  	SPI_disable();
	xcall _SPI_disable
	.dbline 1108
; 	UART0_disable();
	xcall _UART0_disable
	xjmp L54
L53:
	.dbline 1111
	.dbline 1112
	wdr
	.dbline 1113
	ldi R16,13
	xcall _UART1_transmit
	.dbline 1114
L54:
	.dbline 1111
	lds R2,_uart_tx_data1
	tst R2
	breq L53
	.dbline 1116
	jmp loader
	.dbline 1117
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
	.dbline 1121
	.dbline 1122
	lds R2,155
	sbrs R2,5
	rjmp L57
	.dbline 1122
	.dbline 1123
	sts 156,R16
	.dbline 1124
	lds R24,_uart_tx_data1
	subi R24,255    ; addi 1
	sts _uart_tx_data1,R24
	.dbline 1125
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
	.dbline 1129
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
	.dbline 1130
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
	.dbline 1134
; }
; /***************************************************************/
; void UART0_transmit_counter(void)
; {
	.dbline 1135
;  	if (transmit_counter0 != Transmit_Counter)
	lds R24,_transmit_counter0
	cpi R24,2
	breq L61
	.dbline 1136
; 	   transmit_counter0++;
	subi R24,255    ; addi 1
	sts _transmit_counter0,R24
	xjmp L62
L61:
	.dbline 1137
; 	else{
	.dbline 1138
; 	   transmit_counter0 = 0;	   //start the transmit counter
	clr R2
	sts _transmit_counter0,R2
	.dbline 1139
; 	   if (uart_tx_data0 == 0){
	lds R2,_uart_tx_data0
	tst R2
	brne L63
	.dbline 1139
	.dbline 1140
; 	   	  UART0_transmit(POUND);
	ldi R16,35
	xcall _UART0_transmit
	.dbline 1141
; 		  }
	xjmp L64
L63:
	.dbline 1142
; 	   else if (uart_tx_data0 == 1){
	lds R24,_uart_tx_data0
	cpi R24,1
	brne L65
	.dbline 1142
	.dbline 1143
; 		  UART0_transmit(chA);
	ldi R16,65
	xcall _UART0_transmit
	.dbline 1144
; 		  }
	xjmp L66
L65:
	.dbline 1145
; 	   else if (uart_tx_data0 == 2){
	lds R24,_uart_tx_data0
	cpi R24,2
	brne L67
	.dbline 1145
	.dbline 1146
; 		  UART0_transmit(Dformat);
	lds R16,_Dformat
	xcall _UART0_transmit
	.dbline 1147
; 		  }
	xjmp L68
L67:
	.dbline 1148
; 	   else if (uart_tx_data0 == 3){
	lds R24,_uart_tx_data0
	cpi R24,3
	brne L69
	.dbline 1148
	.dbline 1149
; 	   	  UART0_transmit(chB);
	ldi R16,66
	xcall _UART0_transmit
	.dbline 1150
; 		  }
	xjmp L70
L69:
	.dbline 1151
; 	   else if (uart_tx_data0 == 4){
	lds R24,_uart_tx_data0
	cpi R24,4
	brne L71
	.dbline 1151
	.dbline 1152
; 	   	  UART0_transmit(configuration);
	lds R16,_configuration
	xcall _UART0_transmit
	.dbline 1153
; 		  }
	xjmp L72
L71:
	.dbline 1154
; 	   else if (uart_tx_data0 == 5){
	lds R24,_uart_tx_data0
	cpi R24,5
	brne L73
	.dbline 1154
	.dbline 1155
; 	   	  UART0_transmit(chC);	  
	ldi R16,67
	xcall _UART0_transmit
	.dbline 1156
; 		  }
	xjmp L74
L73:
	.dbline 1157
; 	   else if (uart_tx_data0 == 6){
	lds R24,_uart_tx_data0
	cpi R24,6
	brne L75
	.dbline 1157
	.dbline 1158
; 	   	  UART0_transmit(ProgramNumber);
	lds R16,_ProgramNumber
	xcall _UART0_transmit
	.dbline 1159
; 		  }
	xjmp L76
L75:
	.dbline 1160
; 	   else if (uart_tx_data0 == 7){
	lds R24,_uart_tx_data0
	cpi R24,7
	brne L77
	.dbline 1160
	.dbline 1161
; 	   	  UART0_transmit(dialnorm);
	lds R16,_dialnorm
	xcall _UART0_transmit
	.dbline 1162
; 		  }
	xjmp L78
L77:
	.dbline 1163
; 	   else if (uart_tx_data0 == 8){
	lds R24,_uart_tx_data0
	cpi R24,8
	brne L79
	.dbline 1163
	.dbline 1164
; 	   	  UART0_transmit(chD);
	ldi R16,68
	xcall _UART0_transmit
	.dbline 1165
; 		  }
	xjmp L80
L79:
	.dbline 1166
; 	   else if (uart_tx_data0 == 9){
	lds R24,_uart_tx_data0
	cpi R24,9
	brne L81
	.dbline 1166
	.dbline 1167
; 	   	  UART0_transmit(mixlevel);
	lds R16,_mixlevel
	xcall _UART0_transmit
	.dbline 1168
; 		  }
	xjmp L82
L81:
	.dbline 1169
; 	   else if (uart_tx_data0 == 10){
	lds R24,_uart_tx_data0
	cpi R24,10
	brne L83
	.dbline 1169
	.dbline 1170
; 	   	  UART0_transmit(chR);
	ldi R16,82
	xcall _UART0_transmit
	.dbline 1171
; 		  }
	xjmp L84
L83:
	.dbline 1172
; 	   else if (uart_tx_data0 == 11){
	lds R24,_uart_tx_data0
	cpi R24,11
	brne L85
	.dbline 1172
	.dbline 1173
; 	   	  UART0_transmit(frame_rate);
	lds R16,_frame_rate
	xcall _UART0_transmit
	.dbline 1174
; 		  }
	xjmp L86
L85:
	.dbline 1175
; 	   else if (uart_tx_data0 == 12){
	lds R24,_uart_tx_data0
	cpi R24,12
	brne L87
	.dbline 1175
	.dbline 1176
; 	   	  UART0_transmit(chT);
	ldi R16,84
	xcall _UART0_transmit
	.dbline 1177
; 		  }
	xjmp L88
L87:
	.dbline 1178
; 	   else if (uart_tx_data0 == 13){
	lds R24,_uart_tx_data0
	cpi R24,13
	brne L89
	.dbline 1178
	.dbline 1179
; 	   	  UART0_transmit(data_rate);
	lds R16,_data_rate
	xcall _UART0_transmit
	.dbline 1180
; 		  }
	xjmp L90
L89:
	.dbline 1181
; 	   else if (uart_tx_data0 == 14){
	lds R24,_uart_tx_data0
	cpi R24,14
	brne L91
	.dbline 1181
	.dbline 1182
; 	   	  UART0_transmit(chX);
	ldi R16,88
	xcall _UART0_transmit
	.dbline 1183
; 	   	  }
	xjmp L92
L91:
	.dbline 1184
; 	   else if (uart_tx_data0 == 15){
	lds R24,_uart_tx_data0
	cpi R24,15
	brne L93
	.dbline 1184
	.dbline 1185
; 	   	  UART0_transmit(extended_bitstream_request);
	lds R16,_extended_bitstream_request
	xcall _UART0_transmit
	.dbline 1186
; 		  }
	xjmp L94
L93:
	.dbline 1187
; 	   else if (uart_tx_data0 == 16){
	lds R24,_uart_tx_data0
	cpi R24,16
	breq X2
	xjmp L95
X2:
	.dbline 1187
	.dbline 1188
; 	   	  if (extended_bitstream_request == chA)
	lds R24,_extended_bitstream_request
	cpi R24,65
	brne L97
	.dbline 1189
; 		  	 UART0_transmit(dolby_bitstream_mode);
	lds R16,_dolby_bitstream_mode
	xcall _UART0_transmit
	xjmp L96
L97:
	.dbline 1190
; 		  else if (extended_bitstream_request == chB)
	lds R24,_extended_bitstream_request
	cpi R24,66
	brne L99
	.dbline 1191
; 		  	 UART0_transmit(dolby_surround_mode);
	lds R16,_dolby_surround_mode
	xcall _UART0_transmit
	xjmp L96
L99:
	.dbline 1192
; 		  else if (extended_bitstream_request == chC)
	lds R24,_extended_bitstream_request
	cpi R24,67
	brne L101
	.dbline 1193
; 		  	 UART0_transmit(center_mixlevel);
	lds R16,_center_mixlevel
	xcall _UART0_transmit
	xjmp L96
L101:
	.dbline 1194
; 		  else if (extended_bitstream_request == chD)
	lds R24,_extended_bitstream_request
	cpi R24,68
	brne L103
	.dbline 1195
; 		  	 UART0_transmit(surround_mixlevel);
	lds R16,_surround_mixlevel
	xcall _UART0_transmit
	xjmp L96
L103:
	.dbline 1196
; 		  else if (extended_bitstream_request == chE)
	lds R24,_extended_bitstream_request
	cpi R24,69
	brne L105
	.dbline 1197
; 		  	 UART0_transmit(rf_overmodulation);
	lds R16,_rf_overmodulation
	xcall _UART0_transmit
	xjmp L96
L105:
	.dbline 1202
; 		  //else if (extended_bitstream_request == chF)
; 		  //	 UART0_transmit(begin_gain);
; 		  //else if (extended_bitstream_request == chG)
; 		  //	 UART0_transmit(end_gain);
; 		  else if (extended_bitstream_request == chH)
	lds R24,_extended_bitstream_request
	cpi R24,72
	brne L107
	.dbline 1203
; 		  	 UART0_transmit(room_type);
	lds R16,_room_type
	xcall _UART0_transmit
	xjmp L96
L107:
	.dbline 1204
; 		  else if (extended_bitstream_request == chI)
	lds R24,_extended_bitstream_request
	cpi R24,73
	brne L109
	.dbline 1205
; 		  	 UART0_transmit(dolby_samplerate);
	lds R16,_dolby_samplerate
	xcall _UART0_transmit
	xjmp L96
L109:
	.dbline 1206
; 		  else if (extended_bitstream_request == chJ)
	lds R24,_extended_bitstream_request
	cpi R24,74
	brne L111
	.dbline 1207
; 		  	 UART0_transmit(bit_depth);
	lds R16,_bit_depth
	xcall _UART0_transmit
	xjmp L96
L111:
	.dbline 1209
; 		  
; 		  else if (extended_bitstream_request == chK)
	lds R24,_extended_bitstream_request
	cpi R24,75
	brne L113
	.dbline 1210
; 		  	 UART0_transmit(DD_lt_rt_surround_mix);
	lds R16,_DD_lt_rt_surround_mix
	xcall _UART0_transmit
	xjmp L96
L113:
	.dbline 1211
; 		  else if (extended_bitstream_request == chL)
	lds R24,_extended_bitstream_request
	cpi R24,76
	brne L115
	.dbline 1212
; 		  	 UART0_transmit(DD_lt_rt_center_mix);
	lds R16,_DD_lt_rt_center_mix
	xcall _UART0_transmit
	xjmp L96
L115:
	.dbline 1213
; 		  else if (extended_bitstream_request == chM)
	lds R24,_extended_bitstream_request
	cpi R24,77
	brne L117
	.dbline 1214
; 		  	 UART0_transmit(DD_stereo_downmix);
	lds R16,_DD_stereo_downmix
	xcall _UART0_transmit
	xjmp L96
L117:
	.dbline 1215
; 		  else if (extended_bitstream_request == chN)
	lds R24,_extended_bitstream_request
	cpi R24,78
	brne L119
	.dbline 1216
; 		  	 UART0_transmit(DD_lo_ro_center_mix);
	lds R16,_DD_lo_ro_center_mix
	xcall _UART0_transmit
	xjmp L96
L119:
	.dbline 1217
; 		  else if (extended_bitstream_request == chO)
	lds R24,_extended_bitstream_request
	cpi R24,79
	brne L121
	.dbline 1218
; 		  	 UART0_transmit(DD_lo_ro_surround_mix);
	lds R16,_DD_lo_ro_surround_mix
	xcall _UART0_transmit
	xjmp L96
L121:
	.dbline 1220
; 		  
; 		  else if (extended_bitstream_request == chP)
	lds R24,_extended_bitstream_request
	cpi R24,80
	brne L123
	.dbline 1221
; 		  	 UART0_transmit(dolby_surround_ex);
	lds R16,_dolby_surround_ex
	xcall _UART0_transmit
	xjmp L96
L123:
	.dbline 1222
; 		  else if (extended_bitstream_request == chQ)
	lds R24,_extended_bitstream_request
	cpi R24,81
	brne L125
	.dbline 1223
; 		  	 UART0_transmit(dolby_headphone);
	lds R16,_dolby_headphone
	xcall _UART0_transmit
	xjmp L96
L125:
	.dbline 1224
; 		  else if (extended_bitstream_request == chR)
	lds R24,_extended_bitstream_request
	cpi R24,82
	brne L127
	.dbline 1225
; 		  	 UART0_transmit(ad_converter);
	lds R16,_ad_converter
	xcall _UART0_transmit
	xjmp L96
L127:
	.dbline 1226
; 		  else if (extended_bitstream_request == chS)
	lds R24,_extended_bitstream_request
	cpi R24,83
	brne L129
	.dbline 1227
; 		  	 UART0_transmit(dynamic_range_gain);
	lds R16,_dynamic_range_gain
	xcall _UART0_transmit
	xjmp L96
L129:
	.dbline 1228
; 		  else if (extended_bitstream_request == chT)
	lds R24,_extended_bitstream_request
	cpi R24,84
	brne L131
	.dbline 1229
; 		  	 UART0_transmit(compression_gain);
	lds R16,_compression_gain
	xcall _UART0_transmit
	xjmp L96
L131:
	.dbline 1230
; 		  else if (extended_bitstream_request == chU)
	lds R24,_extended_bitstream_request
	cpi R24,85
	brne L133
	.dbline 1231
; 		  	 UART0_transmit(original_bitstream);
	lds R16,_original_bitstream
	xcall _UART0_transmit
	xjmp L96
L133:
	.dbline 1232
; 		  else if (extended_bitstream_request == chV)
	lds R24,_extended_bitstream_request
	cpi R24,86
	brne L135
	.dbline 1233
; 		  	 UART0_transmit(copyright);
	lds R16,_copyright
	xcall _UART0_transmit
	xjmp L96
L135:
	.dbline 1234
; 		  else if (extended_bitstream_request == chW)
	lds R24,_extended_bitstream_request
	cpi R24,87
	brne L137
	.dbline 1235
; 		  	 UART0_transmit(DC_highpass_filter);
	lds R16,_DC_highpass_filter
	xcall _UART0_transmit
	xjmp L96
L137:
	.dbline 1236
; 		  else if (extended_bitstream_request == chX)
	lds R24,_extended_bitstream_request
	cpi R24,88
	brne L139
	.dbline 1237
; 		  	 UART0_transmit(bandwidth_lowpass_filter);
	lds R16,_bandwidth_lowpass_filter
	xcall _UART0_transmit
	xjmp L96
L139:
	.dbline 1238
; 		  else if (extended_bitstream_request == chY)
	lds R24,_extended_bitstream_request
	cpi R24,89
	brne L141
	.dbline 1239
; 		  	 UART0_transmit(LFE_lowpass_filter);
	lds R16,_LFE_lowpass_filter
	xcall _UART0_transmit
	xjmp L96
L141:
	.dbline 1240
; 		  else if (extended_bitstream_request == chZ)
	lds R24,_extended_bitstream_request
	cpi R24,90
	brne L143
	.dbline 1241
; 		  	 UART0_transmit(surround_3db_attn);
	lds R16,_surround_3db_attn
	xcall _UART0_transmit
	xjmp L96
L143:
	.dbline 1242
; 		  else if (extended_bitstream_request == chF)
	lds R24,_extended_bitstream_request
	cpi R24,70
	brne L145
	.dbline 1243
; 		  	 UART0_transmit(surround_90_phase_shift);
	lds R16,_surround_90_phase_shift
	xcall _UART0_transmit
	xjmp L96
L145:
	.dbline 1245
; 	   	 
; 		  else if (uart_tx_data0 == 17){
	lds R24,_uart_tx_data0
	cpi R24,17
	brne L147
	.dbline 1245
	.dbline 1246
; 		  	 UART0_transmit(chK);
	ldi R16,75
	xcall _UART0_transmit
	.dbline 1247
; 			 }
	xjmp L96
L147:
	.dbline 1248
; 		  else if (uart_tx_data0 == 18){
	lds R24,_uart_tx_data0
	cpi R24,18
	brne L149
	.dbline 1248
	.dbline 1249
; 		  	 UART0_transmit(analog_available);
	lds R16,_analog_available
	xcall _UART0_transmit
	.dbline 1250
; 			 }
	xjmp L96
L149:
	.dbline 1252
; 		  else
; 		  	 UART0_transmit(NOT_AVAILABLE);
	ldi R16,255
	xcall _UART0_transmit
	.dbline 1253
; 		  }
	xjmp L96
L95:
	.dbline 1254
; 	   else if (uart_tx_data0 == 17){
	lds R24,_uart_tx_data0
	cpi R24,17
	brne L151
	.dbline 1254
	.dbline 1255
; 	   	  UART0_transmit(DOLLAR);
	ldi R16,36
	xcall _UART0_transmit
	.dbline 1256
; 		  }
	xjmp L152
L151:
	.dbline 1259
; 	   //else if (uart_tx_data0 == 9){
; 	   else
; 	   	  uart_tx_data0 = 0;
	clr R2
	sts _uart_tx_data0,R2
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
	.dbline 1261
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
	.dbline 1265
; 		  //}
; 	   }
; }
; /****************************************************************/
; unsigned char UART0_receive(void)
; {
	.dbline 1270
;  unsigned char i;
;  unsigned char dummy;
;  
; 	/* wait for data to be recieved */
; 	if ((UCSR0A & 0x80) != 0){	//RXC0 is bit 7
	sbis 0xb,7
	rjmp L154
	.dbline 1270
	.dbline 1272
; 		/* get and return received data from buffer */
; 		if ((UCSR0A & 0x1C) == 0){ //Checking for Parity, Framing and Buffer Errors
	in R24,0xb
	andi R24,28
	brne L156
	.dbline 1272
	.dbline 1273
; 		   i = UDR0;
	in R20,0xc
	.dbline 1274
; 		   uart_received0++;
	lds R24,_uart_received0
	subi R24,255    ; addi 1
	sts _uart_received0,R24
	.dbline 1275
; 		   }
	xjmp L157
L156:
	.dbline 1276
; 		else{
	.dbline 1277
; 			dummy = UDR0;
	in R22,0xc
	.dbline 1278
; 			UART0_RX_RESET();			//restart UART0 receiver
	xcall _UART0_RX_RESET
	.dbline 1279
; 			}
L157:
	.dbline 1280
; 	}
L154:
	.dbline 1281
;  return i;
	mov R16,R20
	.dbline -2
L153:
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
	.dbline 1285
; }
; /****************************************************************/
; void UART0_RX_RESET(void)
; {
	.dbline 1286
;  UCSR0B &= ~0x10;			//disable RXEN
	cbi 0xa,4
	.dbline 1287
;  wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 1288
;  UCSR0B |= 0x10;			//enable RXEN
	sbi 0xa,4
	.dbline -2
L158:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART0_transmit _UART0_transmit fV
;           data -> R16
	.even
_UART0_transmit::
	.dbline -1
	.dbline 1292
	.dbline 1293
	sbis 0xb,5
	rjmp L160
	.dbline 1293
	.dbline 1294
	out 0xc,R16
	.dbline 1295
	lds R24,_uart_tx_data0
	subi R24,255    ; addi 1
	sts _uart_tx_data0,R24
	.dbline 1296
L160:
	.dbline -2
L159:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e UART0_receive_buffer _UART0_receive_buffer fV
;           data -> R16
	.even
_UART0_receive_buffer::
	.dbline -1
	.dbline 1300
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
	.dbline 1301
;  if (uart_received0 != 0){
	lds R2,_uart_received0
	tst R2
	breq L163
	.dbline 1301
	.dbline 1302
;  	uart_received0--;
	mov R24,R2
	subi R24,1
	sts _uart_received0,R24
	.dbline 1303
; 	uart_new_data_sorted0++;
	lds R24,_uart_new_data_sorted0
	subi R24,255    ; addi 1
	sts _uart_new_data_sorted0,R24
	.dbline 1304
;  	if (uart_rx_index0 == UART_RECEIVE_BUFFER){
	lds R24,_uart_rx_index0
	cpi R24,255
	brne L165
	.dbline 1304
	.dbline 1305
;  	   uart_rx_index0 = 0;
	clr R2
	sts _uart_rx_index0,R2
	.dbline 1306
; 	   uart_rx_buffer0[uart_rx_index0] = data;
	ldi R24,<_uart_rx_buffer0
	ldi R25,>_uart_rx_buffer0
	mov R30,R2
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 1307
; 	   }
	xjmp L166
L165:
	.dbline 1308
;  	else{
	.dbline 1309
;  	   uart_rx_index0++;
	lds R24,_uart_rx_index0
	subi R24,255    ; addi 1
	sts _uart_rx_index0,R24
	.dbline 1310
; 	   uart_rx_buffer0[uart_rx_index0] = data;
	ldi R24,<_uart_rx_buffer0
	ldi R25,>_uart_rx_buffer0
	lds R30,_uart_rx_index0
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 1311
; 	   }
L166:
	.dbline 1312
L163:
	.dbline -2
L162:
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
	.dbline 1316
; 	}
; }
; /*************************************************************/
; void UART0_translate(unsigned char *data_buffer)
; {
	.dbline 1317
;   unsigned char index2=0;
	clr R22
	.dbline 1318
;   unsigned char i = 0;
	clr R20
	.dbline 1321
;   unsigned char data_temp;
;     
;   if ((uart_new_data_sorted0 != 0) && (uart_sort_data0 == NO)){
	lds R2,_uart_new_data_sorted0
	tst R2
	brne X3
	xjmp L168
X3:
	lds R2,_uart_sort_data0
	tst R2
	breq X4
	xjmp L168
X4:
	.dbline 1321
	.dbline 1322
;  	uart_new_data_sorted0--;
	lds R24,_uart_new_data_sorted0
	subi R24,1
	sts _uart_new_data_sorted0,R24
	.dbline 1323
; 	if ((uart_received_POUND0 == NO) && (*(data_buffer + translate_index0) == POUND)){
	lds R2,_uart_received_POUND0
	tst R2
	brne L170
	lds R30,_translate_index0
	clr R31
	add R30,R10
	adc R31,R11
	ldd R24,z+0
	cpi R24,35
	brne L170
	.dbline 1323
	.dbline 1325
; 		//POUND_index = data_buffer + translate_index0;	   // hold index for sorting purposes
; 		uart_received_POUND0 = YES;
	ldi R24,1
	sts _uart_received_POUND0,R24
	.dbline 1326
; 		rx_index_temp0 = 0;
	clr R2
	sts _rx_index_temp0,R2
	.dbline 1328
; 		//rx_buffer[7] = 0;  	   // erase content in rx_buffer in case of small data packet
; 		if (translate_index0 == UART_RECEIVE_BUFFER)
	lds R24,_translate_index0
	cpi R24,255
	brne L172
	.dbline 1329
; 		   translate_index0 = 0;
	sts _translate_index0,R2
	xjmp L169
L172:
	.dbline 1331
; 		else
; 		   translate_index0++;
	lds R24,_translate_index0
	subi R24,255    ; addi 1
	sts _translate_index0,R24
	.dbline 1332
; 	   }
	xjmp L169
L170:
	.dbline 1334
; 
; 	else if ((uart_received_DOLLAR0 == NO) && (uart_received_POUND0 == YES)){
	lds R2,_uart_received_DOLLAR0
	tst R2
	breq X5
	xjmp L174
X5:
	lds R24,_uart_received_POUND0
	cpi R24,1
	breq X6
	xjmp L174
X6:
	.dbline 1334
	.dbline 1335
; 	   if (*(data_buffer + translate_index0) == DOLLAR){
	lds R30,_translate_index0
	clr R31
	add R30,R10
	adc R31,R11
	ldd R24,z+0
	cpi R24,36
	brne L176
	.dbline 1335
	.dbline 1337
; 		 	//DOLLAR_index = data_buffer + translate_index0;	   // hold index for sorting purposes
; 			uart_received_DOLLAR0 = YES;
	ldi R24,1
	sts _uart_received_DOLLAR0,R24
	.dbline 1338
; 			uart_sort_data0 = YES;		 					   // dollar has been received sort data
	sts _uart_sort_data0,R24
	.dbline 1339
; 			if (translate_index0 == UART_RECEIVE_BUFFER)
	lds R24,_translate_index0
	cpi R24,255
	brne L178
	.dbline 1340
; 			   translate_index0 = 0;
	clr R2
	sts _translate_index0,R2
	xjmp L169
L178:
	.dbline 1342
; 			else
; 			   translate_index0++;
	lds R24,_translate_index0
	subi R24,255    ; addi 1
	sts _translate_index0,R24
	.dbline 1343
; 			}
	xjmp L169
L176:
	.dbline 1344
; 		else{
	.dbline 1345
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
	.dbline 1346
; 			rx_index_temp0++;
	lds R24,_rx_index_temp0
	subi R24,255    ; addi 1
	sts _rx_index_temp0,R24
	.dbline 1347
; 			if (translate_index0 == UART_RECEIVE_BUFFER)
	lds R24,_translate_index0
	cpi R24,255
	brne L180
	.dbline 1348
; 			   translate_index0 = 0;
	clr R2
	sts _translate_index0,R2
	xjmp L169
L180:
	.dbline 1350
; 			else
; 			   translate_index0++;
	lds R24,_translate_index0
	subi R24,255    ; addi 1
	sts _translate_index0,R24
	.dbline 1351
; 			}
	.dbline 1352
;     	}
	xjmp L169
L174:
	.dbline 1354
; 	
; 	else{
	.dbline 1355
; 		 if (translate_index0 == UART_RECEIVE_BUFFER)
	lds R24,_translate_index0
	cpi R24,255
	brne L182
	.dbline 1356
; 	   	 	translate_index0 = 0;
	clr R2
	sts _translate_index0,R2
	xjmp L169
L182:
	.dbline 1358
; 		else
; 	   		translate_index0++;
	lds R24,_translate_index0
	subi R24,255    ; addi 1
	sts _translate_index0,R24
	.dbline 1359
; 		}
	.dbline 1361
; 	
; 	}
	xjmp L169
L168:
	.dbline 1364
;     
;   
;   else{
	.dbline 1367
;   
;   	 // if dollar and pound has been received then begin to process data
;   	 if ((uart_received_POUND0 == YES) && (uart_received_DOLLAR0 == YES)){
	lds R24,_uart_received_POUND0
	cpi R24,1
	breq X7
	xjmp L184
X7:
	lds R24,_uart_received_DOLLAR0
	cpi R24,1
	breq X8
	xjmp L184
X8:
	.dbline 1367
	.dbline 1371
; 	 
; 	 
; 	 /************************************************************/
; 	   if (setup_temp_mode != MODE4){
	lds R24,_setup_temp_mode
	cpi R24,4
	brne X9
	xjmp L186
X9:
	.dbline 1371
	.dbline 1374
; 	   	// check if general response A, B, C, E, F, G or A, B, C
; 		// check if A command reception
;   		if ((rx_buffer[0] == chA) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,65
	brne L188
	tst R22
	brne L188
	.dbline 1374
	.dbline 1375
; 		  	 index2++;
	inc R22
	.dbline 1376
; 			 }
L188:
	.dbline 1378
;         // check if B command reception
;   	    if ((rx_buffer[1] == chB) && (index2 == 1)){
	lds R24,_rx_buffer+1
	cpi R24,66
	brne L190
	cpi R22,1
	brne L190
	.dbline 1378
	.dbline 1379
; 		  	 index2++;
	inc R22
	.dbline 1380
; 			 }
L190:
	.dbline 1383
;         
; 		// check if C command reception
;   	    if ((rx_buffer[2] == chC) && (index2 == 2)){
	lds R24,_rx_buffer+2
	cpi R24,67
	brne L193
	cpi R22,2
	brne L193
	.dbline 1383
	.dbline 1384
; 		  	 index2++;
	inc R22
	.dbline 1385
; 			 }
L193:
	.dbline 1387
;         
; 		if ((rx_buffer[2] == chC) && (index2 == 3)){
	lds R24,_rx_buffer+2
	cpi R24,67
	brne L196
	cpi R22,3
	brne L196
	.dbline 1387
	.dbline 1388
; 			 index2++;
	inc R22
	.dbline 1389
; 			 ProgramNumber = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _ProgramNumber,R2
	.dbline 1390
; 			 }		
L196:
	.dbline 1402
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
	brne L200
	cpi R22,4
	brne L200
	.dbline 1402
	.dbline 1403
; 		  	 index2++;
	inc R22
	.dbline 1404
; 			 }
L200:
	.dbline 1406
;     
; 	    if ((rx_buffer[4] == chE) && (index2 == 5)){
	lds R24,_rx_buffer+4
	cpi R24,69
	brne L203
	cpi R22,5
	brne L203
	.dbline 1406
	.dbline 1407
; 		  	 index2++;
	inc R22
	.dbline 1408
; 			 input_type = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _input_type,R2
	.dbline 1409
; 			 if (input_type != pinput_type){
	lds R2,_pinput_type
	lds R3,_input_type
	cp R3,R2
	breq L207
	.dbline 1409
	.dbline 1410
; 			 	SAVE_DATA(SOURCE_ADDRESS, input_type);
	mov R18,R3
	ldi R16,223
	xcall _SAVE_DATA
	.dbline 1411
; 				WDR();
	wdr
	.dbline 1412
; 				pinput_type = input_type;
	lds R2,_input_type
	sts _pinput_type,R2
	.dbline 1413
; 				dolby_reset = YES;
	ldi R24,1
	sts _dolby_reset,R24
	.dbline 1414
; 				}
L207:
	.dbline 1415
; 			 }
L203:
	.dbline 1416
;   	    if ((rx_buffer[4] == chE) && (index2 == 6)){
	lds R24,_rx_buffer+4
	cpi R24,69
	brne L209
	cpi R22,6
	brne L209
	.dbline 1416
	.dbline 1417
; 			 index2++;
	inc R22
	.dbline 1418
; 			 if (input != rx_buffer[6])
	lds R2,_rx_buffer+6
	lds R3,_input
	cp R3,R2
	breq L212
	.dbline 1419
; 			 	dolby_reset = YES;
	ldi R24,1
	sts _dolby_reset,R24
L212:
	.dbline 1420
; 			 input = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _input,R2
	.dbline 1421
; 			 }
L209:
	.dbline 1424
;         
; 		// check if F command reception
;   	    if ((rx_buffer[7] == chF) && (index2 == 7)){
	lds R24,_rx_buffer+7
	cpi R24,70
	brne L216
	cpi R22,7
	brne L216
	.dbline 1424
	.dbline 1425
; 		  	 index2++;
	inc R22
	.dbline 1426
; 			 }
L216:
	.dbline 1427
;   	    if ((rx_buffer[7] == chF) && (index2 == 8)){
	lds R24,_rx_buffer+7
	cpi R24,70
	brne L219
	cpi R22,8
	brne L219
	.dbline 1427
	.dbline 1429
; 			 //index2++;
; 			 index2 = 11;
	ldi R22,11
	.dbline 1430
; 			 if ((rx_buffer[8] < VOL_HUND_MAX) && (rx_buffer[9] < VOL_TENS_MAX) && (rx_buffer[10] < VOL_ONES_MAX)){
	lds R24,_rx_buffer+8
	cpi R24,1
	brsh L222
	lds R24,_rx_buffer+9
	cpi R24,10
	brsh L222
	lds R24,_rx_buffer+10
	cpi R24,10
	brsh L222
	.dbline 1430
	.dbline 1431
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
	.dbline 1433
; 				//mute_enabled = NO;
; 				monitor = YES;
	ldi R24,1
	sts _monitor,R24
	.dbline 1434
; 				}
	xjmp L223
L222:
	.dbline 1435
; 			 else if ((rx_buffer[8] == chF) && (rx_buffer[9] == chF) && (rx_buffer[10] == chF))
	lds R24,_rx_buffer+8
	cpi R24,70
	brne L230
	lds R24,_rx_buffer+9
	cpi R24,70
	brne L230
	lds R24,_rx_buffer+10
	cpi R24,70
	brne L230
	.dbline 1437
; 			 	  //mute_enabled = YES;
; 				  monitor = NO;
	clr R2
	sts _monitor,R2
L230:
L223:
	.dbline 1438
; 			 }
L219:
	.dbline 1441
; 		
; 		// check if G command reception
; 		if ((rx_buffer[11] == chG) && (index2 == 11)){
	lds R24,_rx_buffer+11
	cpi R24,71
	brne L235
	cpi R22,11
	brne L235
	.dbline 1441
	.dbline 1442
; 			 index2++;
	inc R22
	.dbline 1443
; 			 }
L235:
	.dbline 1444
; 		if ((rx_buffer[11] == chG) && (index2 == 12)){
	lds R24,_rx_buffer+11
	cpi R24,71
	brne L238
	cpi R22,12
	brne L238
	.dbline 1444
	.dbline 1445
; 		  	 index2++;
	inc R22
	.dbline 1446
; 			 audio_monitor = rx_buffer[12];
	lds R2,_rx_buffer+12
	sts _audio_monitor,R2
	.dbline 1448
; 			 
; 			 preset_index = NO_PRESET;
	ldi R24,255
	sts _preset_index,R24
	.dbline 1449
; 			 if (mode == MODE2){
	lds R24,_mode
	cpi R24,2
	brne L242
	.dbline 1449
	.dbline 1450
; 			 	if (preset_index != current_preset)
	lds R2,_current_preset
	lds R3,_preset_index
	cp R3,R2
	breq L244
	.dbline 1451
; 				   save_data = YES;
	ldi R24,1
	sts _save_data,R24
	xjmp L245
L244:
	.dbline 1453
; 				else
; 				   save_data = NO;
	clr R2
	sts _save_data,R2
L245:
	.dbline 1455
; 			 
; 			 	save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1456
; 			 	current_preset = preset_index;
	lds R2,_preset_index
	sts _current_preset,R2
	.dbline 1457
; 			 	}
L242:
	.dbline 1458
; 			 }
L238:
	.dbline 1460
; 		
; 		if ((rx_buffer[11] == chG) && (index2 == 13)){
	lds R24,_rx_buffer+11
	cpi R24,71
	brne L246
	cpi R22,13
	brne L246
	.dbline 1460
	.dbline 1461
; 			 index2++;
	inc R22
	.dbline 1462
; 			 preset_selector = rx_buffer[13];
	lds R2,_rx_buffer+13
	sts _preset_selector,R2
	.dbline 1463
; 			 } 	
L246:
	.dbline 1465
; 		// check if P command reception
; 		if ((rx_buffer[14] == chP) && (index2 == 14)){
	lds R24,_rx_buffer+14
	cpi R24,80
	brne L250
	cpi R22,14
	brne L250
	.dbline 1465
	.dbline 1466
; 			 index2++;
	inc R22
	.dbline 1467
; 			 }
L250:
	.dbline 1468
; 		if ((rx_buffer[14] == chP) && (index2 == 15)){
	lds R24,_rx_buffer+14
	cpi R24,80
	brne L253
	cpi R22,15
	brne L253
	.dbline 1468
	.dbline 1469
; 		  	 index2++;
	inc R22
	.dbline 1470
; 			 PLEenable = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _PLEenable,R2
	.dbline 1471
; 			 }
L253:
	.dbline 1474
; 		
; 		// check if V command reception
; 		if ((rx_buffer[16] == chV) && (index2 == 16)){
	lds R24,_rx_buffer+16
	cpi R24,86
	brne L257
	cpi R22,16
	brne L257
	.dbline 1474
	.dbline 1475
; 			 index2++;
	inc R22
	.dbline 1476
; 			 }
L257:
	.dbline 1477
; 		if ((rx_buffer[16] == chV) && (index2 == 17)){
	lds R24,_rx_buffer+16
	cpi R24,86
	brne L260
	cpi R22,17
	brne L260
	.dbline 1477
	.dbline 1478
; 		  	 index2++;
	inc R22
	.dbline 1479
; 			 voiceover = rx_buffer[17];
	lds R2,_rx_buffer+17
	sts _voiceover,R2
	.dbline 1480
; 			 }
L260:
	.dbline 1483
; 		 
; 		// check if X command reception
; 		if ((rx_buffer[18] == chX) && (index2 == 18)){
	lds R24,_rx_buffer+18
	cpi R24,88
	brne L264
	cpi R22,18
	brne L264
	.dbline 1483
	.dbline 1484
; 			 index2++;
	inc R22
	.dbline 1485
; 			 }
L264:
	.dbline 1486
; 		if ((rx_buffer[18] == chX) && (index2 == 19)){
	lds R24,_rx_buffer+18
	cpi R24,88
	breq X10
	xjmp L187
X10:
	cpi R22,19
	breq X11
	xjmp L187
X11:
	.dbline 1486
	.dbline 1487
; 		  	 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 1488
; 			 index2 = 0;
	clr R22
	.dbline 1489
; 			 extended_bitstream_request = rx_buffer[19];
	lds R2,_rx_buffer+19
	sts _extended_bitstream_request,R2
	.dbline 1491
; 			 
; 			 preset_gain_receive = NO;
	clr R2
	sts _preset_gain_receive,R2
	xjmp L272
L271:
	.dbline 1493
	.dbline 1494
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1495
	inc R20
	.dbline 1496
L272:
	.dbline 1493
; 	 		 
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L271
	.dbline 1498
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 
; 			 if (setup_mode == YES){
	lds R24,_setup_mode
	cpi R24,1
	breq X12
	xjmp L187
X12:
	.dbline 1498
	.dbline 1499
; 			 	mode = setup_temp_mode;		  //change mode to mode from User
	lds R2,_setup_temp_mode
	sts _mode,R2
	.dbline 1500
; 				SAVE_MODE_IN_EEPROM();
	xcall _SAVE_MODE_IN_EEPROM
	.dbline 1501
; 			  	setup_mode = NO;
	clr R2
	sts _setup_mode,R2
	.dbline 1502
; 				}
	.dbline 1503
; 			 }
	.dbline 1504
; 		  }
	xjmp L187
L186:
	.dbline 1505
; 	 else{
	.dbline 1509
; 	  /************************************************************/
; 	 	// check if general response A, B, C, E, F, G or A, B, C
; 		// check if A command reception
;   		if ((rx_buffer[0] == chA) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,65
	brne L276
	tst R22
	brne L276
	.dbline 1509
	.dbline 1510
; 		  	 index2++;
	inc R22
	.dbline 1511
; 			 }
L276:
	.dbline 1513
;         // check if B command reception
;   	    if ((rx_buffer[1] == chB) && (index2 == 1)){
	lds R24,_rx_buffer+1
	cpi R24,66
	brne L278
	cpi R22,1
	brne L278
	.dbline 1513
	.dbline 1514
; 		  	 index2++;
	inc R22
	.dbline 1515
; 			 }
L278:
	.dbline 1518
;         
; 		// check if C command reception
;   	    if ((rx_buffer[2] == chC) && (index2 == 2)){
	lds R24,_rx_buffer+2
	cpi R24,67
	brne L281
	cpi R22,2
	brne L281
	.dbline 1518
	.dbline 1519
; 		  	 index2++;
	inc R22
	.dbline 1520
; 			 }
L281:
	.dbline 1522
;         
; 		if ((rx_buffer[2] == chC) && (index2 == 3)){
	lds R24,_rx_buffer+2
	cpi R24,67
	brne L284
	cpi R22,3
	brne L284
	.dbline 1522
	.dbline 1523
; 			 index2++;
	inc R22
	.dbline 1524
; 			 ProgramNumber = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _ProgramNumber,R2
	.dbline 1525
; 			 }		
L284:
	.dbline 1537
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
	brne L288
	cpi R22,4
	brne L288
	.dbline 1537
	.dbline 1538
; 		  	 index2++;
	inc R22
	.dbline 1539
; 			 }
L288:
	.dbline 1541
;     
; 	    if ((rx_buffer[4] == chE) && (index2 == 5)){
	lds R24,_rx_buffer+4
	cpi R24,69
	brne L291
	cpi R22,5
	brne L291
	.dbline 1541
	.dbline 1542
; 		  	 index2++;
	inc R22
	.dbline 1543
; 			 input_type = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _input_type,R2
	.dbline 1544
; 			 if (input_type != pinput_type){
	lds R2,_pinput_type
	lds R3,_input_type
	cp R3,R2
	breq L295
	.dbline 1544
	.dbline 1545
; 			 	SAVE_DATA(SOURCE_ADDRESS, input_type);
	mov R18,R3
	ldi R16,223
	xcall _SAVE_DATA
	.dbline 1546
; 				WDR();
	wdr
	.dbline 1547
; 				pinput_type = input_type;
	lds R2,_input_type
	sts _pinput_type,R2
	.dbline 1548
; 				dolby_reset = YES;
	ldi R24,1
	sts _dolby_reset,R24
	.dbline 1549
; 				}
L295:
	.dbline 1550
; 			 }
L291:
	.dbline 1551
;   	    if ((rx_buffer[4] == chE) && (index2 == 6)){
	lds R24,_rx_buffer+4
	cpi R24,69
	brne L297
	cpi R22,6
	brne L297
	.dbline 1551
	.dbline 1552
; 			 index2++;
	inc R22
	.dbline 1553
; 			 if (input != rx_buffer[6])
	lds R2,_rx_buffer+6
	lds R3,_input
	cp R3,R2
	breq L300
	.dbline 1554
; 			 	dolby_reset = YES;
	ldi R24,1
	sts _dolby_reset,R24
L300:
	.dbline 1555
; 			 input = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _input,R2
	.dbline 1556
; 			 }
L297:
	.dbline 1559
;         
; 		// check if F command reception
;   	    if ((rx_buffer[7] == chF) && (index2 == 7)){
	lds R24,_rx_buffer+7
	cpi R24,70
	brne L304
	cpi R22,7
	brne L304
	.dbline 1559
	.dbline 1560
; 		  	 index2++;
	inc R22
	.dbline 1561
; 			 }
L304:
	.dbline 1562
;   	    if ((rx_buffer[7] == chF) && (index2 == 8)){
	lds R24,_rx_buffer+7
	cpi R24,70
	brne L307
	cpi R22,8
	brne L307
	.dbline 1562
	.dbline 1564
; 			 //index2++;
; 			 index2 = 11;
	ldi R22,11
	.dbline 1565
; 			 if ((rx_buffer[8] < VOL_HUND_MAX) && (rx_buffer[9] < VOL_ONES_MAX) && (rx_buffer[10] < VOL_ONES_MAX)){
	lds R24,_rx_buffer+8
	cpi R24,1
	brsh L310
	lds R24,_rx_buffer+9
	cpi R24,10
	brsh L310
	lds R24,_rx_buffer+10
	cpi R24,10
	brsh L310
	.dbline 1565
	.dbline 1566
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
	.dbline 1567
; 				monitor = YES;
	ldi R24,1
	sts _monitor,R24
	.dbline 1568
; 				}
L310:
	.dbline 1569
; 			 }
L307:
	.dbline 1570
; 		if ((rx_buffer[7] == chF) && (index2 == 11)){
	lds R24,_rx_buffer+7
	cpi R24,70
	brne L318
	cpi R22,11
	brne L318
	.dbline 1570
	.dbline 1571
; 		     index2 = 14;
	ldi R22,14
	.dbline 1574
; 			 //mute_enabled = NO;
; 			 //monitor = YES;
; 			 if ((rx_buffer[11] < VOL_HUND_MAX) && (rx_buffer[12] < VOL_TENS_MAX) && (rx_buffer[13] < VOL_ONES_MAX)){
	lds R24,_rx_buffer+11
	cpi R24,1
	brsh L321
	lds R24,_rx_buffer+12
	cpi R24,10
	brsh L321
	lds R24,_rx_buffer+13
	cpi R24,10
	brsh L321
	.dbline 1574
	.dbline 1575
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
	.dbline 1576
; 				monitor = YES;
	ldi R24,1
	sts _monitor,R24
	.dbline 1577
; 				}
L321:
	.dbline 1578
; 			 }
L318:
	.dbline 1580
; 		// check if G command reception
; 		if ((rx_buffer[14] == chG) && (index2 == 14)){
	lds R24,_rx_buffer+14
	cpi R24,71
	brne L329
	cpi R22,14
	brne L329
	.dbline 1580
	.dbline 1581
; 			 index2++;
	inc R22
	.dbline 1582
; 			 }
L329:
	.dbline 1583
; 		if ((rx_buffer[14] == chG) && (index2 == 15)){
	lds R24,_rx_buffer+14
	cpi R24,71
	brne L332
	cpi R22,15
	brne L332
	.dbline 1583
	.dbline 1584
; 		  	 index2++;
	inc R22
	.dbline 1585
; 			 audio_monitor = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _audio_monitor,R2
	.dbline 1587
; 			 
; 			 preset_index = NO_PRESET;
	ldi R24,255
	sts _preset_index,R24
	.dbline 1588
; 			 if (mode == MODE2){
	lds R24,_mode
	cpi R24,2
	brne L336
	.dbline 1588
	.dbline 1589
; 			 	if (preset_index != current_preset)
	lds R2,_current_preset
	lds R3,_preset_index
	cp R3,R2
	breq L338
	.dbline 1590
; 				   save_data = YES;
	ldi R24,1
	sts _save_data,R24
	xjmp L339
L338:
	.dbline 1592
; 				else
; 				   save_data = NO;
	clr R2
	sts _save_data,R2
L339:
	.dbline 1594
; 			 
; 			 	save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1595
; 			 	current_preset = preset_index;
	lds R2,_preset_index
	sts _current_preset,R2
	.dbline 1596
; 			 	}
L336:
	.dbline 1597
; 			 }
L332:
	.dbline 1599
; 		
; 		if ((rx_buffer[14] == chG) && (index2 == 16)){
	lds R24,_rx_buffer+14
	cpi R24,71
	brne L340
	cpi R22,16
	brne L340
	.dbline 1599
	.dbline 1600
; 			 index2++;
	inc R22
	.dbline 1601
; 			 preset_selector = rx_buffer[16];
	lds R2,_rx_buffer+16
	sts _preset_selector,R2
	.dbline 1602
; 			 } 	
L340:
	.dbline 1604
; 		// check if P command reception
; 		if ((rx_buffer[17] == chP) && (index2 == 17)){
	lds R24,_rx_buffer+17
	cpi R24,80
	brne L344
	cpi R22,17
	brne L344
	.dbline 1604
	.dbline 1605
; 			 index2++;
	inc R22
	.dbline 1606
; 			 }
L344:
	.dbline 1607
; 		if ((rx_buffer[17] == chP) && (index2 == 18)){
	lds R24,_rx_buffer+17
	cpi R24,80
	brne L347
	cpi R22,18
	brne L347
	.dbline 1607
	.dbline 1608
; 		  	 index2++;
	inc R22
	.dbline 1609
; 			 PLEenable = rx_buffer[18];
	lds R2,_rx_buffer+18
	sts _PLEenable,R2
	.dbline 1610
; 			 }
L347:
	.dbline 1613
; 				 
; 		// check if X command reception
; 		if ((rx_buffer[19] == chX) && (index2 == 19)){
	lds R24,_rx_buffer+19
	cpi R24,88
	brne L351
	cpi R22,19
	brne L351
	.dbline 1613
	.dbline 1614
; 			 index2++;
	inc R22
	.dbline 1615
; 			 }
L351:
	.dbline 1616
; 		if ((rx_buffer[19] == chX) && (index2 == 20)){
	lds R24,_rx_buffer+19
	cpi R24,88
	brne L354
	cpi R22,20
	brne L354
	.dbline 1616
	.dbline 1617
; 		  	 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 1618
; 			 index2 = 0;
	clr R22
	.dbline 1619
; 			 extended_bitstream_request = rx_buffer[20];
	lds R2,_rx_buffer+20
	sts _extended_bitstream_request,R2
	.dbline 1621
; 		
; 			 preset_gain_receive = NO;
	clr R2
	sts _preset_gain_receive,R2
	xjmp L359
L358:
	.dbline 1623
	.dbline 1624
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1625
	inc R20
	.dbline 1626
L359:
	.dbline 1623
; 	 		 
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L358
	.dbline 1628
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 
; 			 if (setup_mode == YES){
	lds R24,_setup_mode
	cpi R24,1
	brne L361
	.dbline 1628
	.dbline 1629
; 			 	mode = setup_temp_mode;		  //change mode to mode from User
	lds R2,_setup_temp_mode
	sts _mode,R2
	.dbline 1630
; 				SAVE_MODE_IN_EEPROM();
	xcall _SAVE_MODE_IN_EEPROM
	.dbline 1631
; 			  	setup_mode = NO;
	clr R2
	sts _setup_mode,R2
	.dbline 1632
; 				}
L361:
	.dbline 1633
; 			 }
L354:
	.dbline 1634
; 		}
L187:
	.dbline 1636
; 	/***********************************************************/
; 	  if (setup_temp_mode != MODE4){
	lds R24,_setup_temp_mode
	cpi R24,4
	brne X13
	xjmp L363
X13:
	.dbline 1636
	.dbline 1638
; 	  // check if F command reception
;   	    if ((rx_buffer[0] == chF) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,70
	brne L365
	tst R22
	brne L365
	.dbline 1638
	.dbline 1639
; 		  	index2++;
	inc R22
	.dbline 1640
; 			 }
L365:
	.dbline 1641
;         if ((rx_buffer[0] == chF) && (index2 == 1)){
	lds R24,_rx_buffer
	cpi R24,70
	brne L367
	cpi R22,1
	brne L367
	.dbline 1641
	.dbline 1643
; 		  	 //index2++;
; 			 index2 = 4;
	ldi R22,4
	.dbline 1644
; 			 if ((rx_buffer[1] < VOL_HUND_MAX) && (rx_buffer[2] < VOL_TENS_MAX) && (rx_buffer[3] < VOL_ONES_MAX)){
	lds R24,_rx_buffer+1
	cpi R24,1
	brsh L369
	lds R24,_rx_buffer+2
	cpi R24,10
	brsh L369
	lds R24,_rx_buffer+3
	cpi R24,10
	brsh L369
	.dbline 1644
	.dbline 1645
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
	.dbline 1647
; 				//mute_enabled = NO;
; 				monitor = YES;
	ldi R24,1
	sts _monitor,R24
	.dbline 1648
; 				}
	xjmp L370
L369:
	.dbline 1649
; 			 else if ((rx_buffer[1] == chF) && (rx_buffer[2] == chF) && (rx_buffer[3] == chF))
	lds R24,_rx_buffer+1
	cpi R24,70
	brne L377
	lds R24,_rx_buffer+2
	cpi R24,70
	brne L377
	lds R24,_rx_buffer+3
	cpi R24,70
	brne L377
	.dbline 1651
; 			 	  //mute_enabled = YES;
; 				  monitor = NO;
	clr R2
	sts _monitor,R2
L377:
L370:
	.dbline 1653
; 			 //volume_level = rx_buffer[1]*100 + rx_buffer[2]*10 + rx_buffer[3];
; 			 }
L367:
	.dbline 1656
;   	    
; 		// check if E command reception
;   	    if ((rx_buffer[4] == chE) && (index2 == 4)){
	lds R24,_rx_buffer+4
	cpi R24,69
	brne L382
	cpi R22,4
	brne L382
	.dbline 1656
	.dbline 1657
; 		  	 index2++;
	inc R22
	.dbline 1658
; 			 }
L382:
	.dbline 1660
;     
; 	    if ((rx_buffer[4] == chE) && (index2 == 5)){
	lds R24,_rx_buffer+4
	cpi R24,69
	brne L385
	cpi R22,5
	brne L385
	.dbline 1660
	.dbline 1661
; 		  	 index2++;
	inc R22
	.dbline 1662
; 			 input_type = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _input_type,R2
	.dbline 1663
; 			 if (input_type != pinput_type){
	lds R2,_pinput_type
	lds R3,_input_type
	cp R3,R2
	breq L389
	.dbline 1663
	.dbline 1664
; 			 	SAVE_DATA(SOURCE_ADDRESS, input_type);
	mov R18,R3
	ldi R16,223
	xcall _SAVE_DATA
	.dbline 1665
; 				WDR();
	wdr
	.dbline 1666
; 				pinput_type = input_type;
	lds R2,_input_type
	sts _pinput_type,R2
	.dbline 1667
; 				dolby_reset = YES;
	ldi R24,1
	sts _dolby_reset,R24
	.dbline 1668
; 				}
L389:
	.dbline 1669
; 			 }
L385:
	.dbline 1670
;   	    if ((rx_buffer[4] == chE) && (index2 == 6)){
	lds R24,_rx_buffer+4
	cpi R24,69
	brne L391
	cpi R22,6
	brne L391
	.dbline 1670
	.dbline 1671
; 			 index2++;
	inc R22
	.dbline 1672
; 			 if (input != rx_buffer[6])
	lds R2,_rx_buffer+6
	lds R3,_input
	cp R3,R2
	breq L394
	.dbline 1673
; 			 	dolby_reset = YES;
	ldi R24,1
	sts _dolby_reset,R24
L394:
	.dbline 1674
; 			 input = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _input,R2
	.dbline 1675
; 			 }
L391:
	.dbline 1677
;         
; 		if ((rx_buffer[0] == chF) && (index2 == 7)){
	lds R24,_rx_buffer
	cpi R24,70
	breq X14
	xjmp L364
X14:
	cpi R22,7
	breq X15
	xjmp L364
X15:
	.dbline 1677
	.dbline 1678
; 			 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 1679
; 			 index2 = 0;
	clr R22
	.dbline 1681
; 			 
; 			 SPI_disable();	   // if volume change disable metadata reads
	xcall _SPI_disable
	xjmp L401
L400:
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
L401:
	.dbline 1683
; 			 
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L400
	.dbline 1687
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 }
	.dbline 1688
; 		}
	xjmp L364
L363:
	.dbline 1689
; 	  else{
	.dbline 1691
; 	  	// check if F command reception
;   	    if ((rx_buffer[0] == chF) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,70
	brne L403
	tst R22
	brne L403
	.dbline 1691
	.dbline 1692
; 		  	index2++;
	inc R22
	.dbline 1693
; 			 }
L403:
	.dbline 1694
;         if ((rx_buffer[0] == chF) && (index2 == 1)){
	lds R24,_rx_buffer
	cpi R24,70
	brne L405
	cpi R22,1
	brne L405
	.dbline 1694
	.dbline 1696
; 		  	 //index2++;
; 			 index2 = 4;
	ldi R22,4
	.dbline 1697
; 			 if ((rx_buffer[1] < VOL_HUND_MAX) && (rx_buffer[2] < VOL_TENS_MAX) && (rx_buffer[3] < VOL_ONES_MAX)){
	lds R24,_rx_buffer+1
	cpi R24,1
	brsh L407
	lds R24,_rx_buffer+2
	cpi R24,10
	brsh L407
	lds R24,_rx_buffer+3
	cpi R24,10
	brsh L407
	.dbline 1697
	.dbline 1698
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
	.dbline 1699
; 				monitor = YES;
	ldi R24,1
	sts _monitor,R24
	.dbline 1700
; 				}
L407:
	.dbline 1701
; 			 }
L405:
	.dbline 1702
;   	    if ((rx_buffer[0] == chF) && (index2 = 4)){
	lds R24,_rx_buffer
	cpi R24,70
	brne L415
	ldi R22,4
	ldi R24,4
	tst R24
	breq L415
	.dbline 1702
	.dbline 1703
; 		     index2 = 7;
	ldi R22,7
	.dbline 1706
; 			 //mute_enabled = NO;
; 			 //monitor = NO;
; 			 if ((rx_buffer[4] < VOL_HUND_MAX) && (rx_buffer[5] < VOL_TENS_MAX) && (rx_buffer[6] < VOL_ONES_MAX)){
	lds R24,_rx_buffer+4
	cpi R24,1
	brsh L417
	lds R24,_rx_buffer+5
	cpi R24,10
	brsh L417
	lds R24,_rx_buffer+6
	cpi R24,10
	brsh L417
	.dbline 1706
	.dbline 1707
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
	.dbline 1708
; 				monitor = YES;
	ldi R24,1
	sts _monitor,R24
	.dbline 1709
; 				}				
L417:
	.dbline 1710
; 			 }
L415:
	.dbline 1712
; 		// check if E command reception
;   	    if ((rx_buffer[7] == chE) && (index2 == 7)){
	lds R24,_rx_buffer+7
	cpi R24,69
	brne L425
	cpi R22,7
	brne L425
	.dbline 1712
	.dbline 1713
; 		  	 index2++;
	inc R22
	.dbline 1714
; 			 }
L425:
	.dbline 1716
;     
; 	    if ((rx_buffer[7] == chE) && (index2 == 8)){
	lds R24,_rx_buffer+7
	cpi R24,69
	brne L428
	cpi R22,8
	brne L428
	.dbline 1716
	.dbline 1717
; 		  	 index2++;
	inc R22
	.dbline 1718
; 			 input_type = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _input_type,R2
	.dbline 1719
; 			 if (input_type != pinput_type){
	lds R2,_pinput_type
	lds R3,_input_type
	cp R3,R2
	breq L432
	.dbline 1719
	.dbline 1720
; 			 	SAVE_DATA(SOURCE_ADDRESS, input_type);
	mov R18,R3
	ldi R16,223
	xcall _SAVE_DATA
	.dbline 1721
; 				WDR();
	wdr
	.dbline 1722
; 				pinput_type = input_type;
	lds R2,_input_type
	sts _pinput_type,R2
	.dbline 1723
; 				dolby_reset = YES;
	ldi R24,1
	sts _dolby_reset,R24
	.dbline 1724
; 				}
L432:
	.dbline 1725
; 			 }
L428:
	.dbline 1726
;   	    if ((rx_buffer[9] == chE) && (index2 == 9)){
	lds R24,_rx_buffer+9
	cpi R24,69
	brne L434
	cpi R22,9
	brne L434
	.dbline 1726
	.dbline 1727
; 			 index2++;
	inc R22
	.dbline 1728
; 			 if (input != rx_buffer[9])
	lds R3,_input
	cp R3,R24
	breq L437
	.dbline 1729
; 			 	dolby_reset = YES;
	ldi R24,1
	sts _dolby_reset,R24
L437:
	.dbline 1730
; 			 input = rx_buffer[9];
	lds R2,_rx_buffer+9
	sts _input,R2
	.dbline 1731
; 			 }
L434:
	.dbline 1733
;         
; 		if ((rx_buffer[0] == chF) && (index2 == 10)){
	lds R24,_rx_buffer
	cpi R24,70
	brne L441
	cpi R22,10
	brne L441
	.dbline 1733
	.dbline 1734
; 			 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 1735
; 			 index2 = 0;
	clr R22
	.dbline 1737
; 			 
; 			 SPI_disable();	   // if volume change disable metadata reads
	xcall _SPI_disable
	xjmp L444
L443:
	.dbline 1739
	.dbline 1740
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1741
	inc R20
	.dbline 1742
L444:
	.dbline 1739
; 			 
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L443
	.dbline 1743
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 }
L441:
	.dbline 1744
; 		}
L364:
	.dbline 1748
; 			
; 	/***********************************************************/
; 	    // check if P command reception
;   	    if ((rx_buffer[0] == chP) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,80
	brne L446
	tst R22
	brne L446
	.dbline 1748
	.dbline 1749
; 		  	index2++;
	inc R22
	.dbline 1750
; 			 }
L446:
	.dbline 1751
;         if ((rx_buffer[0] == chP) && (index2 == 1)){
	lds R24,_rx_buffer
	cpi R24,80
	brne L448
	cpi R22,1
	brne L448
	.dbline 1751
	.dbline 1752
; 		  	 index2++;
	inc R22
	.dbline 1753
; 			 PLEenable = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _PLEenable,R2
	.dbline 1754
; 			 }
L448:
	.dbline 1755
;   	    if ((rx_buffer[0] == chP) && (index2 == 2)){
	lds R24,_rx_buffer
	cpi R24,80
	brne L451
	cpi R22,2
	brne L451
	.dbline 1755
	.dbline 1756
; 			 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 1757
; 			 index2 = 0;
	clr R22
	xjmp L454
L453:
	.dbline 1759
	.dbline 1760
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1761
	inc R20
	.dbline 1762
L454:
	.dbline 1759
; 			 
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L453
	.dbline 1763
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 }
L451:
	.dbline 1767
; 	
; 	/***********************************************************/
; 	    // check if K command reception
;   	    if ((rx_buffer[0] == chK) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,75
	brne L456
	tst R22
	brne L456
	.dbline 1767
	.dbline 1768
; 		  	 index2++;
	inc R22
	.dbline 1769
; 			 }
L456:
	.dbline 1770
;         if ((rx_buffer[0] == chK) && (index2 == 1)){
	lds R24,_rx_buffer
	cpi R24,75
	brne L458
	cpi R22,1
	brne L458
	.dbline 1770
	.dbline 1771
; 		  	 index2++;
	inc R22
	.dbline 1772
; 			 DialNormEnabled = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _DialNormEnabled,R2
	.dbline 1773
; 			 }
L458:
	.dbline 1774
; 	    if ((rx_buffer[0] == chK) && (index2 == 2)){
	lds R24,_rx_buffer
	cpi R24,75
	brne L461
	cpi R22,2
	brne L461
	.dbline 1774
	.dbline 1775
; 		  	 index2++;
	inc R22
	.dbline 1776
; 			 MixLevelEnabled = rx_buffer[2];
	lds R2,_rx_buffer+2
	sts _MixLevelEnabled,R2
	.dbline 1777
; 			 }
L461:
	.dbline 1778
; 	    if ((rx_buffer[0] == chK) && (index2 == 3)){
	lds R24,_rx_buffer
	cpi R24,75
	brne L464
	cpi R22,3
	brne L464
	.dbline 1778
	.dbline 1779
; 		  	 index2++;
	inc R22
	.dbline 1780
; 			 DataRateEnabled = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _DataRateEnabled,R2
	.dbline 1781
; 			 }
L464:
	.dbline 1782
; 		if ((rx_buffer[0] == chK) && (index2 == 4)){
	lds R24,_rx_buffer
	cpi R24,75
	brne L467
	cpi R22,4
	brne L467
	.dbline 1782
	.dbline 1783
; 		  	 index2++;
	inc R22
	.dbline 1784
; 			 FrameRateEnabled = rx_buffer[4];
	lds R2,_rx_buffer+4
	sts _FrameRateEnabled,R2
	.dbline 1785
; 			 }
L467:
	.dbline 1786
;   	    if ((rx_buffer[0] == chK) && (index2 == 5)){
	lds R24,_rx_buffer
	cpi R24,75
	brne L470
	cpi R22,5
	brne L470
	.dbline 1786
	.dbline 1787
; 			 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 1788
; 			 index2 = 0;
	clr R22
	xjmp L473
L472:
	.dbline 1790
	.dbline 1791
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1792
	inc R20
	.dbline 1793
L473:
	.dbline 1790
; 			 
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L472
	.dbline 1794
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 }
L470:
	.dbline 1798
; 			 		 
; 	/************************************************************/
; 	 	// check if H command reception
;   		if ((rx_buffer[0] == chH) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,72
	brne L475
	tst R22
	brne L475
	.dbline 1798
	.dbline 1799
; 		  	 index2++;
	inc R22
	.dbline 1800
; 			 }
L475:
	.dbline 1801
;         if ((rx_buffer[0] == chH) && (index2 == 1)){
	lds R24,_rx_buffer
	cpi R24,72
	breq X16
	xjmp L477
X16:
	cpi R22,1
	breq X17
	xjmp L477
X17:
	.dbline 1801
	.dbline 1802
; 			 if (rx_buffer[1] == PRESETA){
	lds R2,_rx_buffer+1
	tst R2
	brne L479
	.dbline 1802
	.dbline 1803
; 			 	preset_index = rx_buffer[1];
	sts _preset_index,R2
	.dbline 1804
; 				preset_gain_receive = YES;
	ldi R24,1
	sts _preset_gain_receive,R24
	.dbline 1805
; 				if (preset_index != current_preset)
	lds R2,_current_preset
	lds R3,_preset_index
	cp R3,R2
	breq L483
	.dbline 1806
; 				   save_data = YES;
	sts _save_data,R24
L483:
	.dbline 1809
; 				//else
; 				//   save_data = NO;
; 				save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1810
; 				current_preset = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _current_preset,R2
	.dbline 1811
; 				mix_channelsA_Rdata = rx_buffer[2];
	lds R2,_rx_buffer+2
	sts _mix_channelsA_Rdata,R2
	.dbline 1812
; 				mix_gainA_R[0] = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _mix_gainA_R,R2
	.dbline 1813
; 				mix_gainA_R[1] = rx_buffer[4];
	lds R2,_rx_buffer+4
	sts _mix_gainA_R+1,R2
	.dbline 1814
; 				mix_gainA_R[2] = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _mix_gainA_R+2,R2
	.dbline 1815
; 				mix_gainA_R[3] = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _mix_gainA_R+3,R2
	.dbline 1816
; 				mix_gainA_R[4] = rx_buffer[7];
	lds R2,_rx_buffer+7
	sts _mix_gainA_R+4,R2
	.dbline 1817
; 				mix_gainA_R[5] = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _mix_gainA_R+5,R2
	.dbline 1818
; 				mix_gainA_R[6] = rx_buffer[9];
	lds R2,_rx_buffer+9
	sts _mix_gainA_R+6,R2
	.dbline 1819
; 				mix_gainA_R[7] = rx_buffer[10];
	lds R2,_rx_buffer+10
	sts _mix_gainA_R+7,R2
	.dbline 1820
; 				}
	xjmp L480
L479:
	.dbline 1821
; 			 else if (rx_buffer[1] == PRESETB){
	lds R24,_rx_buffer+1
	cpi R24,1
	brne L502
	.dbline 1821
	.dbline 1822
; 			 	preset_index = rx_buffer[1];
	mov R2,R24
	sts _preset_index,R2
	.dbline 1823
; 				preset_gain_receive = YES;
	ldi R24,1
	sts _preset_gain_receive,R24
	.dbline 1824
; 				if (preset_index != current_preset)
	lds R2,_current_preset
	lds R3,_preset_index
	cp R3,R2
	breq L506
	.dbline 1825
; 				   save_data = YES;
	sts _save_data,R24
L506:
	.dbline 1828
; 				//else
; 				//   save_data = NO;
; 				save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1829
; 				current_preset = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _current_preset,R2
	.dbline 1830
; 				mix_channelsB_Rdata = rx_buffer[2];
	lds R2,_rx_buffer+2
	sts _mix_channelsB_Rdata,R2
	.dbline 1831
; 				mix_gainB_R[0] = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _mix_gainB_R,R2
	.dbline 1832
; 				mix_gainB_R[1] = rx_buffer[4];
	lds R2,_rx_buffer+4
	sts _mix_gainB_R+1,R2
	.dbline 1833
; 				mix_gainB_R[2] = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _mix_gainB_R+2,R2
	.dbline 1834
; 				mix_gainB_R[3] = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _mix_gainB_R+3,R2
	.dbline 1835
; 				mix_gainB_R[4] = rx_buffer[7];
	lds R2,_rx_buffer+7
	sts _mix_gainB_R+4,R2
	.dbline 1836
; 				mix_gainB_R[5] = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _mix_gainB_R+5,R2
	.dbline 1837
; 				mix_gainB_R[6] = rx_buffer[9];
	lds R2,_rx_buffer+9
	sts _mix_gainB_R+6,R2
	.dbline 1838
; 				mix_gainB_R[7] = rx_buffer[10];
	lds R2,_rx_buffer+10
	sts _mix_gainB_R+7,R2
	.dbline 1839
; 				}
	xjmp L503
L502:
	.dbline 1840
; 			 else if (rx_buffer[1] == PRESETC){
	lds R24,_rx_buffer+1
	cpi R24,2
	brne L525
	.dbline 1840
	.dbline 1841
; 			 	preset_index = rx_buffer[1];
	mov R2,R24
	sts _preset_index,R2
	.dbline 1842
; 				preset_gain_receive = YES;
	ldi R24,1
	sts _preset_gain_receive,R24
	.dbline 1843
; 				if (preset_index != current_preset)
	lds R2,_current_preset
	lds R3,_preset_index
	cp R3,R2
	breq L529
	.dbline 1844
; 				   save_data = YES;
	sts _save_data,R24
L529:
	.dbline 1847
; 				//else
; 				//   save_data = NO;
; 				save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1848
; 				current_preset = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _current_preset,R2
	.dbline 1849
; 				mix_channelsC_Rdata = rx_buffer[2];
	lds R2,_rx_buffer+2
	sts _mix_channelsC_Rdata,R2
	.dbline 1850
; 				mix_gainC_R[0] = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _mix_gainC_R,R2
	.dbline 1851
; 				mix_gainC_R[1] = rx_buffer[4];
	lds R2,_rx_buffer+4
	sts _mix_gainC_R+1,R2
	.dbline 1852
; 				mix_gainC_R[2] = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _mix_gainC_R+2,R2
	.dbline 1853
; 				mix_gainC_R[3] = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _mix_gainC_R+3,R2
	.dbline 1854
; 				mix_gainC_R[4] = rx_buffer[7];
	lds R2,_rx_buffer+7
	sts _mix_gainC_R+4,R2
	.dbline 1855
; 				mix_gainC_R[5] = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _mix_gainC_R+5,R2
	.dbline 1856
; 				mix_gainC_R[6] = rx_buffer[9];
	lds R2,_rx_buffer+9
	sts _mix_gainC_R+6,R2
	.dbline 1857
; 				mix_gainC_R[7] = rx_buffer[10];
	lds R2,_rx_buffer+10
	sts _mix_gainC_R+7,R2
	.dbline 1858
; 				}
	xjmp L526
L525:
	.dbline 1859
; 			 else if (rx_buffer[1] == PRESETD){
	lds R24,_rx_buffer+1
	cpi R24,3
	brne L548
	.dbline 1859
	.dbline 1860
; 			 	preset_index = rx_buffer[1];
	mov R2,R24
	sts _preset_index,R2
	.dbline 1861
; 				preset_gain_receive = YES;
	ldi R24,1
	sts _preset_gain_receive,R24
	.dbline 1862
; 				if (preset_index != current_preset)
	lds R2,_current_preset
	lds R3,_preset_index
	cp R3,R2
	breq L552
	.dbline 1863
; 				   save_data = YES;
	sts _save_data,R24
L552:
	.dbline 1866
; 				//else
; 				//   save_data = NO;
; 				save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1867
; 				current_preset = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _current_preset,R2
	.dbline 1868
; 				mix_channelsD_Rdata = rx_buffer[2];
	lds R2,_rx_buffer+2
	sts _mix_channelsD_Rdata,R2
	.dbline 1869
; 				mix_gainD_R[0] = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _mix_gainD_R,R2
	.dbline 1870
; 				mix_gainD_R[1] = rx_buffer[4];
	lds R2,_rx_buffer+4
	sts _mix_gainD_R+1,R2
	.dbline 1871
; 				mix_gainD_R[2] = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _mix_gainD_R+2,R2
	.dbline 1872
; 				mix_gainD_R[3] = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _mix_gainD_R+3,R2
	.dbline 1873
; 				mix_gainD_R[4] = rx_buffer[7];
	lds R2,_rx_buffer+7
	sts _mix_gainD_R+4,R2
	.dbline 1874
; 				mix_gainD_R[5] = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _mix_gainD_R+5,R2
	.dbline 1875
; 				mix_gainD_R[6] = rx_buffer[9];
	lds R2,_rx_buffer+9
	sts _mix_gainD_R+6,R2
	.dbline 1876
; 				mix_gainD_R[7] = rx_buffer[10];
	lds R2,_rx_buffer+10
	sts _mix_gainD_R+7,R2
	.dbline 1877
; 				}
L548:
L526:
L503:
L480:
	.dbline 1879
; 			 
; 			 SPI_disable();	   // if volume change disable metadata reads
	xcall _SPI_disable
	.dbline 1881
; 			 
; 			 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 1882
; 			 index2 = 0;
	clr R22
	xjmp L572
L571:
	.dbline 1883
	.dbline 1884
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1885
	inc R20
	.dbline 1886
L572:
	.dbline 1883
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L571
	.dbline 1887
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 }
L477:
	.dbline 1892
; 		
; 	
; 	/************************************************************/
; 	 	// check if J command reception
;   		if ((rx_buffer[0] == chJ) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,74
	brne L574
	tst R22
	brne L574
	.dbline 1892
	.dbline 1893
; 		  	 index2++;
	inc R22
	.dbline 1894
; 			 }
L574:
	.dbline 1895
;         if ((rx_buffer[0] == chJ) && (index2 == 1)){
	lds R24,_rx_buffer
	cpi R24,74
	breq X18
	xjmp L576
X18:
	cpi R22,1
	breq X19
	xjmp L576
X19:
	.dbline 1895
	.dbline 1896
; 			 if (rx_buffer[1] == PRESETA){
	lds R2,_rx_buffer+1
	tst R2
	brne L578
	.dbline 1896
	.dbline 1897
; 			 	preset_index = rx_buffer[1];
	sts _preset_index,R2
	.dbline 1898
; 				preset_gain_receive = YES;
	ldi R24,1
	sts _preset_gain_receive,R24
	.dbline 1899
; 				if (preset_index != current_preset)
	lds R2,_current_preset
	lds R3,_preset_index
	cp R3,R2
	breq L582
	.dbline 1900
; 				   save_data = YES;
	sts _save_data,R24
L582:
	.dbline 1903
; 				//else
; 				//   save_data = NO;
; 				save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1904
; 				current_preset = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _current_preset,R2
	.dbline 1905
; 				mix_channelsA_Ldata = rx_buffer[2];
	lds R2,_rx_buffer+2
	sts _mix_channelsA_Ldata,R2
	.dbline 1906
; 				mix_gainA[0] = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _mix_gainA,R2
	.dbline 1907
; 				mix_gainA[1] = rx_buffer[4];
	lds R2,_rx_buffer+4
	sts _mix_gainA+1,R2
	.dbline 1908
; 				mix_gainA[2] = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _mix_gainA+2,R2
	.dbline 1909
; 				mix_gainA[3] = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _mix_gainA+3,R2
	.dbline 1910
; 				mix_gainA[4] = rx_buffer[7];
	lds R2,_rx_buffer+7
	sts _mix_gainA+4,R2
	.dbline 1911
; 				mix_gainA[5] = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _mix_gainA+5,R2
	.dbline 1912
; 				mix_gainA[6] = rx_buffer[9];
	lds R2,_rx_buffer+9
	sts _mix_gainA+6,R2
	.dbline 1913
; 				mix_gainA[7] = rx_buffer[10];
	lds R2,_rx_buffer+10
	sts _mix_gainA+7,R2
	.dbline 1914
; 				}
	xjmp L579
L578:
	.dbline 1915
; 			 else if (rx_buffer[1] == PRESETB){
	lds R24,_rx_buffer+1
	cpi R24,1
	brne L601
	.dbline 1915
	.dbline 1916
; 			 	preset_index = rx_buffer[1];
	mov R2,R24
	sts _preset_index,R2
	.dbline 1917
; 				preset_gain_receive = YES;
	ldi R24,1
	sts _preset_gain_receive,R24
	.dbline 1918
; 				if (preset_index != current_preset)
	lds R2,_current_preset
	lds R3,_preset_index
	cp R3,R2
	breq L605
	.dbline 1919
; 				   save_data = YES;
	sts _save_data,R24
L605:
	.dbline 1922
; 				//else
; 				//   save_data = NO;
; 				save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1923
; 				current_preset = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _current_preset,R2
	.dbline 1924
; 				mix_channelsB_Ldata = rx_buffer[2];
	lds R2,_rx_buffer+2
	sts _mix_channelsB_Ldata,R2
	.dbline 1925
; 				mix_gainB[0] = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _mix_gainB,R2
	.dbline 1926
; 				mix_gainB[1] = rx_buffer[4];
	lds R2,_rx_buffer+4
	sts _mix_gainB+1,R2
	.dbline 1927
; 				mix_gainB[2] = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _mix_gainB+2,R2
	.dbline 1928
; 				mix_gainB[3] = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _mix_gainB+3,R2
	.dbline 1929
; 				mix_gainB[4] = rx_buffer[7];
	lds R2,_rx_buffer+7
	sts _mix_gainB+4,R2
	.dbline 1930
; 				mix_gainB[5] = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _mix_gainB+5,R2
	.dbline 1931
; 				mix_gainB[6] = rx_buffer[9];
	lds R2,_rx_buffer+9
	sts _mix_gainB+6,R2
	.dbline 1932
; 				mix_gainB[7] = rx_buffer[10];
	lds R2,_rx_buffer+10
	sts _mix_gainB+7,R2
	.dbline 1933
; 				}
	xjmp L602
L601:
	.dbline 1934
; 			 else if (rx_buffer[1] == PRESETC){
	lds R24,_rx_buffer+1
	cpi R24,2
	brne L624
	.dbline 1934
	.dbline 1935
; 			 	preset_index = rx_buffer[1];
	mov R2,R24
	sts _preset_index,R2
	.dbline 1936
; 				if (preset_index != current_preset)
	lds R2,_current_preset
	cp R24,R2
	breq L628
	.dbline 1937
; 				   save_data = YES;
	ldi R24,1
	sts _save_data,R24
L628:
	.dbline 1940
; 				//else
; 				//   save_data = NO;
; 				save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1941
; 				current_preset = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _current_preset,R2
	.dbline 1942
; 				mix_channelsC_Ldata = rx_buffer[2];
	lds R2,_rx_buffer+2
	sts _mix_channelsC_Ldata,R2
	.dbline 1943
; 				mix_gainC[0] = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _mix_gainC,R2
	.dbline 1944
; 				mix_gainC[1] = rx_buffer[4];
	lds R2,_rx_buffer+4
	sts _mix_gainC+1,R2
	.dbline 1945
; 				mix_gainC[2] = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _mix_gainC+2,R2
	.dbline 1946
; 				mix_gainC[3] = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _mix_gainC+3,R2
	.dbline 1947
; 				mix_gainC[4] = rx_buffer[7];
	lds R2,_rx_buffer+7
	sts _mix_gainC+4,R2
	.dbline 1948
; 				mix_gainC[5] = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _mix_gainC+5,R2
	.dbline 1949
; 				mix_gainC[6] = rx_buffer[9];
	lds R2,_rx_buffer+9
	sts _mix_gainC+6,R2
	.dbline 1950
; 				mix_gainC[7] = rx_buffer[10];
	lds R2,_rx_buffer+10
	sts _mix_gainC+7,R2
	.dbline 1951
; 				}
	xjmp L625
L624:
	.dbline 1952
; 			 else if (rx_buffer[1] == PRESETD){
	lds R24,_rx_buffer+1
	cpi R24,3
	brne L647
	.dbline 1952
	.dbline 1953
; 			 	preset_index = rx_buffer[1];
	mov R2,R24
	sts _preset_index,R2
	.dbline 1954
; 				if (preset_index != current_preset)
	lds R2,_current_preset
	cp R24,R2
	breq L651
	.dbline 1955
; 				   save_data = YES;
	ldi R24,1
	sts _save_data,R24
L651:
	.dbline 1958
; 				//else
; 				//   save_data = NO;
; 				save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1959
; 				current_preset = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _current_preset,R2
	.dbline 1960
; 				mix_channelsD_Ldata = rx_buffer[2];
	lds R2,_rx_buffer+2
	sts _mix_channelsD_Ldata,R2
	.dbline 1961
; 				mix_gainD[0] = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _mix_gainD,R2
	.dbline 1962
; 				mix_gainD[1] = rx_buffer[4];
	lds R2,_rx_buffer+4
	sts _mix_gainD+1,R2
	.dbline 1963
; 				mix_gainD[2] = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _mix_gainD+2,R2
	.dbline 1964
; 				mix_gainD[3] = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _mix_gainD+3,R2
	.dbline 1965
; 				mix_gainD[4] = rx_buffer[7];
	lds R2,_rx_buffer+7
	sts _mix_gainD+4,R2
	.dbline 1966
; 				mix_gainD[5] = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _mix_gainD+5,R2
	.dbline 1967
; 				mix_gainD[6] = rx_buffer[9];
	lds R2,_rx_buffer+9
	sts _mix_gainD+6,R2
	.dbline 1968
; 				mix_gainD[7] = rx_buffer[10];
	lds R2,_rx_buffer+10
	sts _mix_gainD+7,R2
	.dbline 1969
; 				}
L647:
L625:
L602:
L579:
	.dbline 1971
; 			 
; 			 SPI_disable();	   // if volume change disable metadata reads
	xcall _SPI_disable
	.dbline 1973
; 			 
; 			 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 1974
; 			 index2 = 0;
	clr R22
	xjmp L671
L670:
	.dbline 1975
	.dbline 1976
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1977
	inc R20
	.dbline 1978
L671:
	.dbline 1975
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L670
	.dbline 1979
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 }
L576:
	.dbline 1983
; 		
; 	/**********************************************************/
; 	    // check for L M O S command reception
;         if ((rx_buffer[0] == chL) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,76
	brne L673
	tst R22
	brne L673
	.dbline 1983
	.dbline 1984
; 		  	 index2++;
	inc R22
	.dbline 1985
; 			 setup_mode = YES;
	ldi R24,1
	sts _setup_mode,R24
	.dbline 1986
; 			 }
L673:
	.dbline 1987
;         if ((rx_buffer[0] == chL) && (index2 == 1)){
	lds R24,_rx_buffer
	cpi R24,76
	brne L675
	cpi R22,1
	brne L675
	.dbline 1987
	.dbline 1988
; 			 index2 = 4;
	ldi R22,4
	.dbline 1989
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
	.dbline 1990
; 			 }	
L675:
	.dbline 1991
; 		if ((rx_buffer[4] == chM) && (index2 == 4)){
	lds R24,_rx_buffer+4
	cpi R24,77
	brne L680
	cpi R22,4
	brne L680
	.dbline 1991
	.dbline 1992
; 		  	 index2++;
	inc R22
	.dbline 1993
; 			 }
L680:
	.dbline 1994
;         if ((rx_buffer[4] == chM) && (index2 == 5)){
	lds R24,_rx_buffer+4
	cpi R24,77
	brne L683
	cpi R22,5
	brne L683
	.dbline 1994
	.dbline 1995
; 			 index2++;
	inc R22
	.dbline 1996
; 			 setup_temp_mode = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _setup_temp_mode,R2
	.dbline 2000
; 			 //if (setup_temp_mode == MODE4)
; 			 //	mode = setup_temp_mode;	  //make an immediate transition
; 				
; 			 }	
L683:
	.dbline 2001
;         if ((rx_buffer[6] == chO) && (index2 == 6)){
	lds R24,_rx_buffer+6
	cpi R24,79
	brne L687
	cpi R22,6
	brne L687
	.dbline 2001
	.dbline 2002
; 		  	 index2++;
	inc R22
	.dbline 2003
; 			 }
L687:
	.dbline 2004
;         if ((rx_buffer[6] == chO) && (index2 == 7)){
	lds R24,_rx_buffer+6
	cpi R24,79
	brne L690
	cpi R22,7
	brne L690
	.dbline 2004
	.dbline 2005
; 			 index2++;
	inc R22
	.dbline 2006
; 			 output = rx_buffer[7];
	lds R2,_rx_buffer+7
	sts _output,R2
	.dbline 2007
; 			 }	
L690:
	.dbline 2008
;         if ((rx_buffer[8] == chI) && (index2 == 8)){
	lds R24,_rx_buffer+8
	cpi R24,73
	brne L694
	cpi R22,8
	brne L694
	.dbline 2008
	.dbline 2009
; 		  	 index2++;
	inc R22
	.dbline 2010
; 			 }
L694:
	.dbline 2011
;         if ((rx_buffer[8] == chI) && (index2 == 9)){
	lds R24,_rx_buffer+8
	cpi R24,73
	brne L697
	cpi R22,9
	brne L697
	.dbline 2011
	.dbline 2012
; 			 index2++;
	inc R22
	.dbline 2013
; 			 reference = rx_buffer[9] - 0x30;
	lds R24,_rx_buffer+9
	subi R24,48
	sts _reference,R24
	.dbline 2014
; 			 }	
L697:
	.dbline 2015
; 		if ((rx_buffer[10] == chS) && (index2 == 10)){
	lds R24,_rx_buffer+10
	cpi R24,83
	brne L701
	cpi R22,10
	brne L701
	.dbline 2015
	.dbline 2016
; 		  	 index2++;
	inc R22
	.dbline 2017
; 			 }
L701:
	.dbline 2018
;         if ((rx_buffer[10] == chS) && (index2 == 11)){
	lds R24,_rx_buffer+10
	cpi R24,83
	brne L704
	cpi R22,11
	brne L704
	.dbline 2018
	.dbline 2019
; 			 index2++;
	inc R22
	.dbline 2021
; 			 //speaker = rx_buffer[11];
; 			 speaker_enabled = rx_buffer[11];
	lds R2,_rx_buffer+11
	sts _speaker_enabled,R2
	.dbline 2022
; 			 }	
L704:
	.dbline 2023
;         if ((rx_buffer[12] == chN) && (index2 == 12)){
	lds R24,_rx_buffer+12
	cpi R24,78
	brne L708
	cpi R22,12
	brne L708
	.dbline 2023
	.dbline 2024
; 		  	 index2++;
	inc R22
	.dbline 2025
; 			 }
L708:
	.dbline 2026
;         if ((rx_buffer[12] == chN) && (index2 == 13)){
	lds R24,_rx_buffer+12
	cpi R24,78
	brne L711
	cpi R22,13
	brne L711
	.dbline 2026
	.dbline 2027
; 			 index2++;
	inc R22
	.dbline 2028
; 			 monitor_output = rx_buffer[13];
	lds R2,_rx_buffer+13
	sts _monitor_output,R2
	.dbline 2029
; 			 }
L711:
	.dbline 2030
; 		if ((rx_buffer[14] == chY) && (index2 == 14)){
	lds R24,_rx_buffer+14
	cpi R24,89
	brne L715
	cpi R22,14
	brne L715
	.dbline 2030
	.dbline 2031
; 		   	 index2++;
	inc R22
	.dbline 2032
; 			 }
L715:
	.dbline 2033
; 		if ((rx_buffer[14] == chY) && (index2 == 15)){
	lds R24,_rx_buffer+14
	cpi R24,89
	brne L718
	cpi R22,15
	brne L718
	.dbline 2033
	.dbline 2034
; 		   	 index2 = 17;
	ldi R22,17
	.dbline 2035
; 			 if ((rx_buffer[15] < 10) && (rx_buffer[16] < 10))
	lds R24,_rx_buffer+15
	cpi R24,10
	brsh L721
	lds R24,_rx_buffer+16
	cpi R24,10
	brsh L721
	.dbline 2036
; 			 	calibration = (rx_buffer[15]*10) + rx_buffer[16];
	lds R2,_rx_buffer+15
	ldi R24,10
	mul R24,R2
	lds R2,_rx_buffer+16
	mov R3,R0
	add R3,R2
	sts _calibration,R3
L721:
	.dbline 2037
; 			 }
L718:
	.dbline 2039
; 		
; 		if ((rx_buffer[17] == chQ) && (index2 == 17)){
	lds R24,_rx_buffer+17
	cpi R24,81
	brne L727
	cpi R22,17
	brne L727
	.dbline 2039
	.dbline 2040
; 		     index2++;
	inc R22
	.dbline 2041
; 			 }
L727:
	.dbline 2042
; 		if ((rx_buffer[17] == chQ) && (index2 == 18)){
	lds R24,_rx_buffer+17
	cpi R24,81
	brne L730
	cpi R22,18
	brne L730
	.dbline 2042
	.dbline 2043
; 		   	 index2++;
	inc R22
	.dbline 2044
; 			 if (rx_buffer[18] != dialnorm_enabled)
	lds R2,_dialnorm_enabled
	lds R3,_rx_buffer+18
	cp R3,R2
	breq L733
	.dbline 2045
; 			 	dolby_reset = YES;
	ldi R24,1
	sts _dolby_reset,R24
L733:
	.dbline 2046
; 			 dialnorm_enabled = rx_buffer[18];
	lds R2,_rx_buffer+18
	sts _dialnorm_enabled,R2
	.dbline 2047
; 			 }
L730:
	.dbline 2049
; 			 
; 		if ((rx_buffer[14] == chY) && (index2 == 17)){
	lds R24,_rx_buffer+14
	cpi R24,89
	brne L737
	cpi R22,17
	brne L737
	.dbline 2049
	.dbline 2050
; 		  	 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 2051
; 			 index2 = 0;
	clr R22
	xjmp L741
L740:
	.dbline 2052
	.dbline 2053
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2054
	inc R20
	.dbline 2055
L741:
	.dbline 2052
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L740
	.dbline 2056
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 }
L737:
	.dbline 2058
; 			 	   
; 		if ((rx_buffer[0] == chM) && (index2 == 19)){
	lds R24,_rx_buffer
	cpi R24,77
	brne L743
	cpi R22,19
	brne L743
	.dbline 2058
	.dbline 2059
; 		  	 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 2060
; 			 index2 = 0;
	clr R22
	xjmp L746
L745:
	.dbline 2061
	.dbline 2062
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2063
	inc R20
	.dbline 2064
L746:
	.dbline 2061
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L745
	.dbline 2065
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 }
L743:
	.dbline 2069
; 	
; 	/**********************************************************/
; 	    // check for I command reception
;         if ((rx_buffer[0] == chI) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,73
	brne L748
	tst R22
	brne L748
	.dbline 2069
	.dbline 2070
; 		  	 index2++;
	inc R22
	.dbline 2071
; 			 }
L748:
	.dbline 2072
;         if ((rx_buffer[0] == chI) && (index2 == 1)){
	lds R24,_rx_buffer
	cpi R24,73
	brne L750
	cpi R22,1
	brne L750
	.dbline 2072
	.dbline 2073
; 			 index2++;
	inc R22
	.dbline 2074
; 			 reference = rx_buffer[1] - 0x30;
	lds R24,_rx_buffer+1
	subi R24,48
	sts _reference,R24
	.dbline 2075
; 			 }	
L750:
	.dbline 2076
;         if ((rx_buffer[0] == chI) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,73
	brne L753
	tst R22
	brne L753
	.dbline 2076
	.dbline 2077
; 		  	 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 2078
; 			 index2 = 0;
	clr R22
	xjmp L756
L755:
	.dbline 2079
	.dbline 2080
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2081
	inc R20
	.dbline 2082
L756:
	.dbline 2079
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L755
	.dbline 2083
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 }
	xjmp L185
L753:
	.dbline 2084
; 	    else{
	.dbline 2085
; 		 uart_received_POUND0 = NO;
	clr R2
	sts _uart_received_POUND0,R2
	.dbline 2086
; 		 uart_received_DOLLAR0 = NO;
	sts _uart_received_DOLLAR0,R2
	.dbline 2087
; 		 uart_sort_data0 = NO;
	sts _uart_sort_data0,R2
	.dbline 2088
; 		 }
	.dbline 2089
; 	   }
	xjmp L185
L184:
	.dbline 2090
; 	 else if (uart_received_POUND0 != YES){
	lds R24,_uart_received_POUND0
	cpi R24,1
	breq L758
	.dbline 2090
	.dbline 2091
; 	   uart_received_POUND0 = NO;
	clr R2
	sts _uart_received_POUND0,R2
	.dbline 2092
; 	   uart_received_DOLLAR0 = NO;
	sts _uart_received_DOLLAR0,R2
	.dbline 2093
; 	   uart_sort_data0 = NO;
	sts _uart_sort_data0,R2
	.dbline 2094
; 	   }
L758:
L185:
	.dbline 2095
L169:
	.dbline -2
L167:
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
	.dbline 2099
;   }
; }
; /*****************************************************************/
; unsigned char DOLBY_error(unsigned char data)
; {
	.dbline 2102
;  unsigned char i;
;  
;  if ((data & 0x80) == 0)
	sbrc R16,7
	rjmp L761
	.dbline 2103
;  	i = 0; 	 	   // Module Error
	clr R20
	xjmp L762
L761:
	.dbline 2105
;  else
;  	i = 1;		   // Normal Operation
	ldi R20,1
L762:
	.dbline 2107
; 
;  return i;
	mov R16,R20
	.dbline -2
L760:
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
	.dbline 2111
	.dbline 2112
	lds R2,_dolby_reset
	tst R2
	breq L764
	.dbline 2112
	.dbline 2113
	clr R2
	sts _dolby_reset,R2
	.dbline 2114
	cbi 0x3,2
	.dbline 2115
	ldi R16,5
	ldi R17,0
	xcall _wait_us
	.dbline 2116
	sbi 0x3,2
	.dbline 2117
L764:
	.dbline -2
L763:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e init_SHARC _init_SHARC fV
	.even
_init_SHARC::
	.dbline -1
	.dbline 2121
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
	.dbline 2122
;  PORTE |= 0x40;		 // take the SHARC out of reset
	sbi 0x3,6
	.dbline -2
L766:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e RESET_SHARC _RESET_SHARC fV
	.even
_RESET_SHARC::
	.dbline -1
	.dbline 2127
; }
; 
; /*****************************************************************/
; void RESET_SHARC(void)
; {
	.dbline 2128
;  PORTE &= ~0x40;	  // reset the SHARC
	cbi 0x3,6
	.dbline 2129
;  wait_ms(10);
	ldi R16,10
	ldi R17,0
	xcall _wait_ms
	.dbline 2130
;  PORTE |= 0x40;		  // take the SHARC out of reset
	sbi 0x3,6
	.dbline -2
L767:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e init_CS8416 _init_CS8416 fV
	.even
_init_CS8416::
	.dbline -1
	.dbline 2135
; }
; /*****************************************************************/
; // call this routine to initialise the audio receiver
; void init_CS8416(void)
; {
	.dbline 2136
;  PORTG |= 0x04;		  // take CS8416 out of reset
	lds R24,101
	ori R24,4
	sts 101,R24
	.dbline 2138
;  
;  CS8416_write_ALL(0x00,0x00); // send to address 0
	clr R18
	clr R16
	xcall _CS8416_write_ALL
	.dbline 2139
;  CS8416_write_ALL(0x01,0x14); // send to address 1
	ldi R18,20
	ldi R16,1
	xcall _CS8416_write_ALL
	.dbline 2140
;  CS8416_write_ALL(0x04,0x80); // send to address 4
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write_ALL
	.dbline 2141
;  CS8416_write_ALL(0x05,0x85); // send to address 5
	ldi R18,133
	ldi R16,5
	xcall _CS8416_write_ALL
	.dbline 2142
;  CS8416_write_ALL(0x06,0x10); // send to address 6
	ldi R18,16
	ldi R16,6
	xcall _CS8416_write_ALL
	.dbline -2
L768:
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
	.dbline 2147
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write_ALL(unsigned char address, unsigned char data)
; {
	.dbline 2150
;  unsigned char header;
;  
;  PORTA &= ~0xF0;	 	  // CS low 
	in R24,0x1b
	andi R24,15
	out 0x1b,R24
	.dbline 2151
;  PORTD &= ~0x80;	 	  // CS low 
	cbi 0x12,7
	.dbline 2153
;  
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R24,32
	mov R10,R24
	.dbline 2154
;  CS8416_write_data(header);	
	mov R16,R24
	xcall _CS8416_write_data
	.dbline 2155
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 2156
;  CS8416_write_data(data);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2158
; 
;  PORTA |= 0xF0;		 	// CS high
	in R24,0x1b
	ori R24,240
	out 0x1b,R24
	.dbline 2159
;  PORTD |= 0x80;		 	// CS high
	sbi 0x12,7
	.dbline -2
L769:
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
	.dbline 2164
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write1(unsigned char address, unsigned char data)
; {
	.dbline 2167
;  unsigned char header;
;  
;  PORTA &= ~0x10;	 	  // CS low 
	cbi 0x1b,4
	.dbline 2168
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R24,32
	mov R10,R24
	.dbline 2169
;  CS8416_write_data(header);	
	mov R16,R24
	xcall _CS8416_write_data
	.dbline 2170
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 2171
;  CS8416_write_data(data);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2172
;  PORTA |= 0x10;		 	// CS high
	sbi 0x1b,4
	.dbline -2
L770:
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
	.dbline 2177
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write2(unsigned char address, unsigned char data)
; {
	.dbline 2180
;  unsigned char header;
;  
;  PORTA &= ~0x20;	 	  // CS low 
	cbi 0x1b,5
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
;  PORTA |= 0x20;		 	// CS high
	sbi 0x1b,5
	.dbline -2
L771:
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
	.dbline 2190
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write3(unsigned char address, unsigned char data)
; {
	.dbline 2193
;  unsigned char header;
;  
;  PORTA &= ~0x40;	 	  // CS low 
	cbi 0x1b,6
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
;  PORTA |= 0x40;		 	// CS high
	sbi 0x1b,6
	.dbline -2
L772:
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
	.dbline 2203
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write4(unsigned char address, unsigned char data)
; {
	.dbline 2206
;  unsigned char header;
;  
;  PORTA &= ~0x80;	 	  // CS low 
	cbi 0x1b,7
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
;  PORTA |= 0x80;		 	// CS high
	sbi 0x1b,7
	.dbline -2
L773:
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
	.dbline 2216
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write5(unsigned char address, unsigned char data)
; {
	.dbline 2219
;  unsigned char header;
;  
;  PORTD &= ~0x80;	 	  // CS low 
	cbi 0x12,7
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
;  PORTD |= 0x80;		 	// CS high
	sbi 0x12,7
	.dbline -2
L774:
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
	.dbline 2229
; }
; /*****************************************************************/
; // call this routine to write data  
; void CS8416_write_data(unsigned char data_out)
; {
	.dbline 2232
;  unsigned char i;
;  
;  PORTD &= ~0x02;		  // have clock low
	cbi 0x12,1
	.dbline 2233
;  for (i=0;i<BIT_COUNTER;i++)
	clr R20
	xjmp L779
L776:
	.dbline 2234
;  {
	.dbline 2235
;   if ((data_out & 0x80) == 0) 
	sbrc R16,7
	rjmp L780
	.dbline 2236
;   	 PORTD &= ~0x01;	  	   // send 0 for data
	cbi 0x12,0
	xjmp L781
L780:
	.dbline 2238
;   else
;   	 PORTD |= 0x01;	   		   // send 1 for data
	sbi 0x12,0
L781:
	.dbline 2240
	lsl R16
	.dbline 2242
	sbi 0x12,1
	.dbline 2243
	cbi 0x12,1
	.dbline 2244
L777:
	.dbline 2233
	inc R20
L779:
	.dbline 2233
	cpi R20,8
	brlo L776
	.dbline -2
L775:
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
	.dbline 2249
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
	.dbline 2253
;  unsigned char header;
;  unsigned char data;
;  
;  PORTA &= ~0x10;	 	  // CS low 
	cbi 0x1b,4
	.dbline 2254
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 2255
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2256
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 2257
;  PORTA |= 0x10;		 	// CS high
	sbi 0x1b,4
	.dbline 2259
;  
;  PORTA &= ~0x10;	 	  // CS low 
	cbi 0x1b,4
	.dbline 2260
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 2261
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2262
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R20,R16
	.dbline 2263
;  PORTA |= 0x10;		 	// CS high
	sbi 0x1b,4
	.dbline 2265
;  
;  return data;
	.dbline -2
L782:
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
	.dbline 2270
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read2(unsigned char address)
; {
	.dbline 2274
;  unsigned char header;
;  unsigned char data;
;  
;  PORTA &= ~0x20;	 	  // CS low 
	cbi 0x1b,5
	.dbline 2275
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 2276
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2277
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 2278
;  PORTA |= 0x20;		 	// CS high
	sbi 0x1b,5
	.dbline 2280
;  
;  PORTA &= ~0x20;	 	  // CS low 
	cbi 0x1b,5
	.dbline 2281
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 2282
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2283
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R20,R16
	.dbline 2284
;  PORTA |= 0x20;		 	// CS high
	sbi 0x1b,5
	.dbline 2286
;  
;  return data;
	.dbline -2
L783:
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
	.dbline 2291
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read3(unsigned char address)
; {
	.dbline 2295
;  unsigned char header;
;  unsigned char data;
;  
;  PORTA &= ~0x40;	 	  // CS low 
	cbi 0x1b,6
	.dbline 2296
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 2297
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2298
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 2299
;  PORTA |= 0x40;		 	// CS high
	sbi 0x1b,6
	.dbline 2301
;  
;  PORTA &= ~0x40;	 	  // CS low 
	cbi 0x1b,6
	.dbline 2302
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 2303
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2304
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R20,R16
	.dbline 2305
;  PORTA |= 0x40;		 	// CS high
	sbi 0x1b,6
	.dbline 2307
;  
;  return data;
	.dbline -2
L784:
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
	.dbline 2312
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read4(unsigned char address)
; {
	.dbline 2316
;  unsigned char header;
;  unsigned char data;
;  
;  PORTA &= ~0x80;	 	  // CS low 
	cbi 0x1b,7
	.dbline 2317
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 2318
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2319
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 2320
;  PORTA |= 0x80;		 	// CS high
	sbi 0x1b,7
	.dbline 2322
;  
;  PORTA &= ~0x80;	 	  // CS low 
	cbi 0x1b,7
	.dbline 2323
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 2324
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2325
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R20,R16
	.dbline 2326
;  PORTA |= 0x80;		 	// CS high
	sbi 0x1b,7
	.dbline 2328
;  
;  return data;
	.dbline -2
L785:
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
	.dbline 2333
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read5(unsigned char address)
; {
	.dbline 2337
;  unsigned char header;
;  unsigned char data;
;  
;  PORTD &= ~0x80;	 	  // CS low 
	cbi 0x12,7
	.dbline 2338
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 2339
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2340
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 2341
;  PORTD |= 0x80;		 	// CS high
	sbi 0x12,7
	.dbline 2343
;  
;  PORTD &= ~0x80;	 	  // CS low 
	cbi 0x12,7
	.dbline 2344
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 2345
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2346
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R20,R16
	.dbline 2347
;  PORTD |= 0x80;		 	// CS high
	sbi 0x12,7
	.dbline 2349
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
	.dbfunc e CS8416_read_data _CS8416_read_data fc
;              i -> R16
;        data_in -> R18
	.even
_CS8416_read_data::
	.dbline -1
	.dbline 2354
; }
; /*****************************************************************/
; // call this routine to write data  
; unsigned char CS8416_read_data(void)
; {
	.dbline 2357
;  unsigned char i,data_in;
; 
;  PORTD &= ~0x02;		  // have clock low
	cbi 0x12,1
	.dbline 2358
;  data_in = 0;			  // reset the data register
	clr R18
	.dbline 2360
;  
;  for (i=0;i<BIT_COUNTER;i++)
	clr R16
	xjmp L791
L788:
	.dbline 2361
;  {
	.dbline 2363
;  
;   data_in = data_in << 1;	 // left shift 1 place
	lsl R18
	.dbline 2365
; 
;   if ((PIND & 0x40) == 0) 
	sbic 0x10,6
	rjmp L792
	.dbline 2366
;   	 data_in &= ~0x01;	  // read 0 for data
	andi R18,254
	xjmp L793
L792:
	.dbline 2368
;   else
;   	 data_in |= 0x01;	  // read 1 for data
	ori R18,1
L793:
	.dbline 2370
	sbi 0x12,1
	.dbline 2371
	cbi 0x12,1
	.dbline 2372
L789:
	.dbline 2360
	inc R16
L791:
	.dbline 2360
	cpi R16,8
	brlo L788
	.dbline 2373
;   
;   PORTD |= 0x02;  // clock high
;   PORTD &= ~0x02; // clock low
;  }
;  return data_in;
	mov R16,R18
	.dbline -2
L787:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbsym r data_in 18 c
	.dbend
	.dbfunc e RESET_CS8416 _RESET_CS8416 fV
	.even
_RESET_CS8416::
	.dbline -1
	.dbline 2377
; }
; /*****************************************************************/
; void RESET_CS8416(void)
; {
	.dbline 2378
;  if ((Astatus == 0) && lock_status != LOCKED){ 
	lds R2,_Astatus
	tst R2
	brne L795
	lds R24,_lock_status
	cpi R24,1
	breq L795
	.dbline 2378
	.dbline 2380
;     //system is not locked and was previously not locked
;     lock_status = NO_LOCK;	  	  // system is not locked
	clr R2
	sts _lock_status,R2
	.dbline 2382
; 	
; 	PLEenable = YES;
	ldi R24,1
	sts _PLEenable,R24
	.dbline 2384
; 	
; 	if (lock_counter <= (3*LOCK_COUNTER))  //increment counter, the value that is important is that it is greater than LOCK_COUNTER
	ldi R24,75
	ldi R25,0
	lds R2,_lock_counter
	lds R3,_lock_counter+1
	cp R24,R2
	cpc R25,R3
	brsh X20
	xjmp L796
X20:
	.dbline 2385
; 	   lock_counter++;			  // increment counter
	movw R24,R2
	adiw R24,1
	sts _lock_counter+1,R25
	sts _lock_counter,R24
	.dbline 2386
; 	}
	xjmp L796
L795:
	.dbline 2388
;  
;  else if ((Astatus == 0) && lock_status == LOCKED){ 
	lds R2,_Astatus
	tst R2
	brne L799
	lds R24,_lock_status
	cpi R24,1
	brne L799
	.dbline 2388
	.dbline 2390
;     //system is not locked and was previously locked
;     lock_status = NO_LOCK;	  	  // system is not locked
	clr R2
	sts _lock_status,R2
	.dbline 2391
; 	}
	xjmp L800
L799:
	.dbline 2393
;  
;  else if ((Astatus != 0) && lock_status != LOCKED && lock_counter >= LOCK_COUNTER){ 
	lds R2,_Astatus
	tst R2
	brne X21
	xjmp L801
X21:
	lds R24,_lock_status
	cpi R24,1
	brne X22
	xjmp L801
X22:
	lds R24,_lock_counter
	lds R25,_lock_counter+1
	cpi R24,25
	ldi R30,0
	cpc R25,R30
	brlo L801
	.dbline 2393
	.dbline 2395
;  	//system is locked and was previously not locked
;     CS8416_write1(0x04,0x00); // stop operation of CS8416 RUN=0 
	clr R18
	ldi R16,4
	xcall _CS8416_write1
	.dbline 2396
;  	CS8416_write2(0x04,0x00); // stop operation of CS8416 RUN=0 
	clr R18
	ldi R16,4
	xcall _CS8416_write2
	.dbline 2397
;  	CS8416_write3(0x04,0x00); // stop operation of CS8416 RUN=0 
	clr R18
	ldi R16,4
	xcall _CS8416_write3
	.dbline 2398
;  	CS8416_write4(0x04,0x00); // stop operation of CS8416 RUN=0 
	clr R18
	ldi R16,4
	xcall _CS8416_write4
	.dbline 2400
;  	
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 2402
; 	
; 	CS8416_write1(0x04,0x80); // normal operation of CS8416 RUN=1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write1
	.dbline 2403
;  	CS8416_write2(0x04,0x80); // normal operation of CS8416 RUN=1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write2
	.dbline 2404
;  	CS8416_write3(0x04,0x80); // normal operation of CS8416 RUN=1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write3
	.dbline 2405
;  	CS8416_write4(0x04,0x80); // normal operation of CS8416 RUN=1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write4
	.dbline 2407
;  	
; 	PORTE &= ~0x04;		 		 // reset the DOLBY card (RST)
	cbi 0x3,2
	.dbline 2408
;  	wait_us(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_us
	.dbline 2409
; 	lock_status = LOCKED;	  	 //system is locked
	ldi R24,1
	sts _lock_status,R24
	.dbline 2410
; 	lock_counter = 0;	  		 //restart counter
	clr R2
	clr R3
	sts _lock_counter+1,R3
	sts _lock_counter,R2
	.dbline 2411
; 	PORTE |= 0x04;		 		 // take the DOLBY card out of reset (RST)
	sbi 0x3,2
	.dbline 2414
; 
; 	//reset METADATA buffer
; 	frame_sync = NO;	 
	sts _frame_sync,R2
	.dbline 2415
; 	buffer_full = NO;	 
	sts _buffer_full,R2
	.dbline 2416
;  	}
	xjmp L802
L801:
	.dbline 2418
; 
;   else { 
	.dbline 2420
;   	//system is locked and was already locked
;   	PORTE |= 0x10;		  		// take CS8416 out of reset
	sbi 0x3,4
	.dbline 2421
; 	lock_status = LOCKED;	  	// system is locked
	ldi R24,1
	sts _lock_status,R24
	.dbline 2422
; 	lock_counter = 0;	  		//restart counter
	clr R2
	clr R3
	sts _lock_counter+1,R3
	sts _lock_counter,R2
	.dbline 2423
; 	}	
L802:
L800:
L796:
	.dbline -2
L794:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e RESET_CS8416_REF _RESET_CS8416_REF fV
	.even
_RESET_CS8416_REF::
	.dbline -1
	.dbline 2427
; }
; /*****************************************************************/
; void RESET_CS8416_REF(void)
; {
	.dbline 2428
;  if (((Astatus & 0x10) != 0) && (ref_lock_status != LOCKED)){ 
	lds R2,_Astatus
	sbrs R2,4
	rjmp L804
	lds R24,_ref_lock_status
	cpi R24,1
	breq L804
	.dbline 2428
	.dbline 2430
;     //system is not locked and was previously not locked
;     ref_lock_status = NO_LOCK;	  	  // system is not locked
	clr R2
	sts _ref_lock_status,R2
	.dbline 2431
; 	if (ref_lock_counter <= (3*LOCK_COUNTER))  //increment counter, the value that is important is that it is greater than LOCK_COUNTER
	ldi R24,75
	ldi R25,0
	lds R2,_ref_lock_counter
	lds R3,_ref_lock_counter+1
	cp R24,R2
	cpc R25,R3
	brsh X23
	xjmp L805
X23:
	.dbline 2432
; 	   ref_lock_counter++;			  // increment counter
	movw R24,R2
	adiw R24,1
	sts _ref_lock_counter+1,R25
	sts _ref_lock_counter,R24
	.dbline 2433
; 	}
	xjmp L805
L804:
	.dbline 2435
;  
;  else if (((Astatus & 0x10) != 0) && (ref_lock_status == LOCKED)){ 
	lds R2,_Astatus
	sbrs R2,4
	rjmp L808
	lds R24,_ref_lock_status
	cpi R24,1
	brne L808
	.dbline 2435
	.dbline 2437
;     //system is not locked and was previously locked
;     ref_lock_status = NO_LOCK;	  	  // system is not locked
	clr R2
	sts _ref_lock_status,R2
	.dbline 2438
;  	}
	xjmp L809
L808:
	.dbline 2440
;  
;  else if (((Astatus & 0x10) == 0) && (ref_lock_status != LOCKED) && (ref_lock_counter >= LOCK_COUNTER)){ 
	lds R2,_Astatus
	sbrc R2,4
	rjmp L810
	lds R24,_ref_lock_status
	cpi R24,1
	breq L810
	lds R24,_ref_lock_counter
	lds R25,_ref_lock_counter+1
	cpi R24,25
	ldi R30,0
	cpc R25,R30
	brlo L810
	.dbline 2440
	.dbline 2446
;  	//system is locked and was previously not locked
;     //CS8416_write_ALL(0x04,0x00); // stop operation of CS8416 RUN=0 
;  	//wait_ms(500);
; 	//CS8416_write_ALL(0x04,0x80); // normal operation of CS8416 RUN=1
;  	
; 	PORTE &= ~0x04;		 		 // reset the DOLBY card (RST)
	cbi 0x3,2
	.dbline 2447
;  	wait_us(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_us
	.dbline 2448
; 	ref_lock_status = LOCKED;	 // system is locked
	ldi R24,1
	sts _ref_lock_status,R24
	.dbline 2449
; 	ref_lock_counter = 0;	  	 // restart counter
	clr R2
	clr R3
	sts _ref_lock_counter+1,R3
	sts _ref_lock_counter,R2
	.dbline 2450
; 	PORTE |= 0x04;		 		 // take the DOLBY card out of reset (RST)
	sbi 0x3,2
	.dbline 2453
; 
; 	//reset METADATA buffer
; 	frame_sync = NO;	 
	sts _frame_sync,R2
	.dbline 2454
; 	buffer_full = NO;	 
	sts _buffer_full,R2
	.dbline 2455
;  	}
	xjmp L811
L810:
	.dbline 2457
; 
;   else { 
	.dbline 2459
;   	//system is locked and was already locked
;   	PORTE |= 0x10;		  		// take CS8416 out of reset
	sbi 0x3,4
	.dbline 2460
; 	ref_lock_status = LOCKED;	  	// system is locked
	ldi R24,1
	sts _ref_lock_status,R24
	.dbline 2461
; 	ref_lock_counter = 0;	  		//restart counter
	clr R2
	clr R3
	sts _ref_lock_counter+1,R3
	sts _ref_lock_counter,R2
	.dbline 2462
; 	}	
L811:
L809:
L805:
	.dbline -2
L803:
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
	.dbline 2466
; }
; /*****************************************************************/
; unsigned char CS8416_READ_LOCK_ALL(void)
; {
	.dbline 2467
;  unsigned char status=0;
	clr R20
	.dbline 2468
;  unsigned char i=0;
	clr R22
	.dbline 2470
;  
;  i = CS8416_read1(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read1
	mov R22,R16
	.dbline 2471
;  if (i == 0)
	tst R16
	brne L813
	.dbline 2472
;  	status &= ~0x01;				// signal is locked
	andi R20,254
	xjmp L814
L813:
	.dbline 2474
;  else
;  	status |= 0x01;					// signal is not locked
	ori R20,1
L814:
	.dbline 2476
; 
;  i = CS8416_read2(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read2
	mov R22,R16
	.dbline 2477
;  if (i == 0)
	tst R16
	brne L815
	.dbline 2478
;  	status &= ~0x02;				// signal is locked
	andi R20,253
	xjmp L816
L815:
	.dbline 2480
;  else
;  	status |= 0x02;					// signal is not locked
	ori R20,2
L816:
	.dbline 2482
; 	
;  i = CS8416_read3(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read3
	mov R22,R16
	.dbline 2483
;  if (i == 0)
	tst R16
	brne L817
	.dbline 2484
;  	status &= ~0x04;				// signal is locked
	andi R20,251
	xjmp L818
L817:
	.dbline 2486
;  else
;  	status |= 0x04;					// signal is not locked
	ori R20,4
L818:
	.dbline 2488
; 	
;  i = CS8416_read4(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read4
	mov R22,R16
	.dbline 2489
;  if (i == 0)
	tst R16
	brne L819
	.dbline 2490
;  	status &= ~0x08;				// signal is locked
	andi R20,247
	xjmp L820
L819:
	.dbline 2492
;  else
;  	status |= 0x08;					// signal is not locked
	ori R20,8
L820:
	.dbline 2494
; 	
;  i = CS8416_read5(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read5
	mov R22,R16
	.dbline 2495
;  if (i == 0)
	tst R16
	brne L821
	.dbline 2496
;  	status &= ~0x10;				// signal is locked
	andi R20,239
	xjmp L822
L821:
	.dbline 2498
;  else
;  	status |= 0x10;					// signal is not locked
	ori R20,16
L822:
	.dbline 2500
;  
;  return status;
	mov R16,R20
	.dbline -2
L812:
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
	.dbline 2504
; }
; /*****************************************************************/
; unsigned char CS8416_READ_AUDIO_ALL(void)
; {
	.dbline 2505
;  unsigned char status=0;
	clr R20
	.dbline 2506
;  unsigned char i=0;
	clr R22
	.dbline 2508
;  
;  i = CS8416_read1(0x0B);	   		// read the pcm bit
	ldi R16,11
	xcall _CS8416_read1
	mov R22,R16
	.dbline 2509
;  if ((i & PCM_MASK) == 0)
	sbrc R16,6
	rjmp L824
	.dbline 2510
;  	status |= 0x01;					// signal is not PCM audio
	ori R20,1
	xjmp L825
L824:
	.dbline 2512
;  else
;  	status &= ~0x01;				// signal is PCM audio
	andi R20,254
L825:
	.dbline 2514
; 
;  i = CS8416_read2(0x0B);	   		// read the pcm bit
	ldi R16,11
	xcall _CS8416_read2
	mov R22,R16
	.dbline 2515
;  if ((i & PCM_MASK) == 0)
	sbrc R16,6
	rjmp L826
	.dbline 2516
;  	status |= 0x02;					// signal is not PCM audio
	ori R20,2
	xjmp L827
L826:
	.dbline 2518
;  else
;  	status &= ~0x02;				// signal is PCM audio
	andi R20,253
L827:
	.dbline 2520
; 	
;  i = CS8416_read3(0x0B);	   		// read the pcm bit
	ldi R16,11
	xcall _CS8416_read3
	mov R22,R16
	.dbline 2521
;  if ((i & PCM_MASK) == 0)
	sbrc R16,6
	rjmp L828
	.dbline 2522
;  	status |= 0x04;					// signal is not PCM audio
	ori R20,4
	xjmp L829
L828:
	.dbline 2524
;  else
;  	status &= ~0x04;				// signal is PCM audio
	andi R20,251
L829:
	.dbline 2526
; 	
;  i = CS8416_read4(0x0B);	   		// read the pcm bit
	ldi R16,11
	xcall _CS8416_read4
	mov R22,R16
	.dbline 2527
;  if ((i & PCM_MASK) == 0)
	sbrc R16,6
	rjmp L830
	.dbline 2528
;   	status |= 0x08;					// signal is not PCM audio
	ori R20,8
	xjmp L831
L830:
	.dbline 2530
;  else
;  	status &= ~0x08;				// signal is PCM audio
	andi R20,247
L831:
	.dbline 2538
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
L823:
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
	.dbline 2543
; }
; 
; /*****************************************************************/
; void init_DOLBY_CAT552(void)
; {
	.dbline -2
L832:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e altera_init _altera_init fV
	.even
_altera_init::
	.dbline -1
	.dbline 2569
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
	.dbline 2570
;  PORTB |= 0x80;		  //ALTERA RESET
	sbi 0x18,7
	.dbline -2
L833:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e ALTERA_IN_NORMAL_OPERATION _ALTERA_IN_NORMAL_OPERATION fV
	.even
_ALTERA_IN_NORMAL_OPERATION::
	.dbline -1
	.dbline 2574
; }
; /*********************************************************************/
; void ALTERA_IN_NORMAL_OPERATION(void)
; {
	.dbline 2575
;  PORTB &= ~0x80;		  //ALTERA NOT IN CONFIG MODE (ALTERA_RESET = 0)
	cbi 0x18,7
	.dbline -2
L834:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e ALTERA_IN_RESET _ALTERA_IN_RESET fV
	.even
_ALTERA_IN_RESET::
	.dbline -1
	.dbline 2578
;  }
; void ALTERA_IN_RESET(void)
; {
	.dbline 2579
;  PORTB |= 0x80;		  	  //ALTERA IN CONFIG MODE (ALTERA_RESET = 1)
	sbi 0x18,7
	.dbline -2
L835:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e CD_DETECTED_ALTERA_IN_NORMAL_OPERATION _CD_DETECTED_ALTERA_IN_NORMAL_OPERATION fV
	.even
_CD_DETECTED_ALTERA_IN_NORMAL_OPERATION::
	.dbline -1
	.dbline 2582
; }
; void CD_DETECTED_ALTERA_IN_NORMAL_OPERATION(void)
; {
	.dbline 2583
;  PORTB |= 0x20;			  //ALTERA10 SWITCH CONTROLLED (ALTERA10 = 1)
	sbi 0x18,5
	.dbline -2
L836:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e CD_NOT_DETECTED_ALTERA_IN_RESET _CD_NOT_DETECTED_ALTERA_IN_RESET fV
	.even
_CD_NOT_DETECTED_ALTERA_IN_RESET::
	.dbline -1
	.dbline 2586
; }
; void CD_NOT_DETECTED_ALTERA_IN_RESET(void)
; {
	.dbline 2587
;  PORTB &= ~0x20;		  //ALTERA10 SWITCH CONTROLLED (ALTERA10 = 0)
	cbi 0x18,5
	.dbline -2
L837:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e RESET_VECTOR_init _RESET_VECTOR_init fV
	.even
_RESET_VECTOR_init::
	.dbline -1
	.dbline 2590
; }
; void RESET_VECTOR_init(void)
; {
	.dbline 2591
;  PORTC = PORTC & RESET_MASK;		// SET RESET VECTORS TO 0
	in R24,0x15
	andi R24,240
	out 0x15,R24
	.dbline -2
L838:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e CONFIGURE_ALTERA _CONFIGURE_ALTERA fV
	.even
_CONFIGURE_ALTERA::
	.dbline -1
	.dbline 2621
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
	.dbline 2622
;  ALTERA_IN_RESET();
	xcall _ALTERA_IN_RESET
	.dbline 2623
;  CD_NOT_DETECTED_ALTERA_IN_RESET();
	xcall _CD_NOT_DETECTED_ALTERA_IN_RESET
	.dbline 2625
;  //RESET_VECTOR_init();
;  wait_ms(100);
	ldi R16,100
	ldi R17,0
	xcall _wait_ms
	.dbline 2626
;  wait_ms(100);
	ldi R16,100
	ldi R17,0
	xcall _wait_ms
	.dbline 2627
;  ALTERA_IN_NORMAL_OPERATION();
	xcall _ALTERA_IN_NORMAL_OPERATION
	.dbline -2
L839:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e ALIGNMENT_CHECK _ALIGNMENT_CHECK fc
;              i -> R16
	.even
_ALIGNMENT_CHECK::
	.dbline -1
	.dbline 2635
; }
; /*********************************************************************/
; // data = the current status of the REGISTER that contains the ALIGNMENT DATA
; // returns the 1 if data is correct, 0 if incorrect
; // e.g. ERROR=ALIGNMENT_CHECK();
; 
; unsigned char ALIGNMENT_CHECK(void)
; {
	.dbline 2636
;  unsigned char i = 1;
	ldi R16,1
	.dbline 2638
;  
;  if ((ALTERA_BUFFER_in[0] == ALIGNED_DATA0) && (ALTERA_BUFFER_in[1] == ALIGNED_DATA1) && (ALTERA_BUFFER_in[2] == ALIGNED_DATA2) && (ALTERA_BUFFER_in[3] == ALIGNED_DATA3)){
	lds R24,_ALTERA_BUFFER_in
	cpi R24,86
	brne L841
	lds R24,_ALTERA_BUFFER_in+1
	cpi R24,50
	brne L841
	lds R24,_ALTERA_BUFFER_in+2
	cpi R24,48
	brne L841
	lds R24,_ALTERA_BUFFER_in+3
	cpi R24,49
	brne L841
	.dbline 2638
	.dbline 2639
;  	i = 1;
	.dbline 2640
; 	error_checker = 0;
	clr R2
	sts _error_checker,R2
	.dbline 2641
; 	} 	 				 
	xjmp L842
L841:
	.dbline 2642
;  else if (error_checker != ERROR_COUNTER)
	lds R24,_error_checker
	cpi R24,200
	breq L846
	.dbline 2643
;  	error_checker++;
	subi R24,255    ; addi 1
	sts _error_checker,R24
	xjmp L847
L846:
	.dbline 2645
;  else
;  	i = 0;					 // an error has occurred
	clr R16
L847:
L842:
	.dbline 2647
; 	
;  return i;
	.dbline -2
L840:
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
	.dbline 2651
; }
; /*****************************************************************/
; void LOAD_ALTERA(void)
; {
	.dbline 2652
;  unsigned char index=0;
	clr R18
	.dbline 2653
;  unsigned char even=YES;
	ldi R16,1
	xjmp L850
L849:
	.dbline 2655
;  
;  while (index < ALTERA_BUFFER){
	.dbline 2656
;  	if (even == YES){
	cpi R16,1
	brne L852
	.dbline 2656
	.dbline 2657
; 	   ALTERA_BUFFER_out[index] = 0x81;
	ldi R24,<_ALTERA_BUFFER_out
	ldi R25,>_ALTERA_BUFFER_out
	mov R30,R18
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,129
	std z+0,R24
	.dbline 2658
; 	   even = NO;
	clr R16
	.dbline 2659
; 	   index++;
	inc R18
	.dbline 2660
; 	   }
	xjmp L853
L852:
	.dbline 2661
; 	else{
	.dbline 2662
; 	   ALTERA_BUFFER_out[index] = 0x7E;
	ldi R24,<_ALTERA_BUFFER_out
	ldi R25,>_ALTERA_BUFFER_out
	mov R30,R18
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,126
	std z+0,R24
	.dbline 2663
; 	   even = YES;
	ldi R16,1
	.dbline 2664
; 	   index++;
	inc R18
	.dbline 2665
; 	   }
L853:
	.dbline 2666
L850:
	.dbline 2655
	cpi R18,80
	brlo L849
	.dbline -2
L848:
	.dbline 0 ; func end
	ret
	.dbsym r even 16 c
	.dbsym r index 18 c
	.dbend
	.dbfunc e ALTERA_SORT _ALTERA_SORT fV
	.even
_ALTERA_SORT::
	.dbline -1
	.dbline 2670
; 	 }
; }
; /*****************************************************************/
; void ALTERA_SORT(void)
; {
	.dbline 2672
;  // 32 BITS (REG 1)	  		RESERVED
;  ALTERA_BUFFER_out[0] = 0;
	clr R2
	sts _ALTERA_BUFFER_out,R2
	.dbline 2673
;  ALTERA_BUFFER_out[1] = 0;
	sts _ALTERA_BUFFER_out+1,R2
	.dbline 2674
;  ALTERA_BUFFER_out[2] = 0;
	sts _ALTERA_BUFFER_out+2,R2
	.dbline 2675
;  ALTERA_BUFFER_out[3] = mode_select;
	lds R2,_mode_select
	sts _ALTERA_BUFFER_out+3,R2
	.dbline 2678
;  
;  // 32 BITS (REG 2)	  	  	RESERVED
;  ALTERA_BUFFER_out[4] = 0;
	clr R2
	sts _ALTERA_BUFFER_out+4,R2
	.dbline 2679
;  ALTERA_BUFFER_out[5] = 0;
	sts _ALTERA_BUFFER_out+5,R2
	.dbline 2680
;  ALTERA_BUFFER_out[6] = 0;
	sts _ALTERA_BUFFER_out+6,R2
	.dbline 2681
;  ALTERA_BUFFER_out[7] = 0;
	sts _ALTERA_BUFFER_out+7,R2
	.dbline 2684
;  
;  // 32 BITS (REG 3)	  		RESERVED
;  ALTERA_BUFFER_out[8] = 0;
	sts _ALTERA_BUFFER_out+8,R2
	.dbline 2685
;  ALTERA_BUFFER_out[9] = 0;
	sts _ALTERA_BUFFER_out+9,R2
	.dbline 2686
;  ALTERA_BUFFER_out[10] = 0;
	sts _ALTERA_BUFFER_out+10,R2
	.dbline 2687
;  ALTERA_BUFFER_out[11] = 0;
	sts _ALTERA_BUFFER_out+11,R2
	.dbline 2690
;  
;  // 32 BITS (REG 4)	  	  	RESERVED
;  ALTERA_BUFFER_out[12] = 0;
	sts _ALTERA_BUFFER_out+12,R2
	.dbline 2691
;  ALTERA_BUFFER_out[13] = 0;
	sts _ALTERA_BUFFER_out+13,R2
	.dbline 2692
;  ALTERA_BUFFER_out[14] = 0;
	sts _ALTERA_BUFFER_out+14,R2
	.dbline 2693
;  ALTERA_BUFFER_out[15] = 0;
	sts _ALTERA_BUFFER_out+15,R2
	.dbline 2696
;  
;  // 32 BITS (REG 5)	  		RESERVED
;  ALTERA_BUFFER_out[16] = 0;
	sts _ALTERA_BUFFER_out+16,R2
	.dbline 2697
;  ALTERA_BUFFER_out[17] = 0;
	sts _ALTERA_BUFFER_out+17,R2
	.dbline 2698
;  ALTERA_BUFFER_out[18] = 0;
	sts _ALTERA_BUFFER_out+18,R2
	.dbline 2699
;  ALTERA_BUFFER_out[19] = 0;
	sts _ALTERA_BUFFER_out+19,R2
	.dbline 2702
;  
;  // 32 BITS (REG 6)	  	  	RESERVED
;  ALTERA_BUFFER_out[20] = 0;
	sts _ALTERA_BUFFER_out+20,R2
	.dbline 2703
;  ALTERA_BUFFER_out[21] = 0;
	sts _ALTERA_BUFFER_out+21,R2
	.dbline 2704
;  ALTERA_BUFFER_out[22] = 0;
	sts _ALTERA_BUFFER_out+22,R2
	.dbline 2705
;  ALTERA_BUFFER_out[23] = 0;
	sts _ALTERA_BUFFER_out+23,R2
	.dbline 2708
;  
;  // 32 BITS (REG 7)	  		RESERVED
;  ALTERA_BUFFER_out[24] = 0;
	sts _ALTERA_BUFFER_out+24,R2
	.dbline 2709
;  ALTERA_BUFFER_out[25] = 0;
	sts _ALTERA_BUFFER_out+25,R2
	.dbline 2710
;  ALTERA_BUFFER_out[26] = 0;
	sts _ALTERA_BUFFER_out+26,R2
	.dbline 2711
;  ALTERA_BUFFER_out[27] = 0;
	sts _ALTERA_BUFFER_out+27,R2
	.dbline 2714
;  
;  // 32 BITS (REG 8)	  	  	RESERVED
;  ALTERA_BUFFER_out[28] = 0;
	sts _ALTERA_BUFFER_out+28,R2
	.dbline 2715
;  ALTERA_BUFFER_out[29] = 0;
	sts _ALTERA_BUFFER_out+29,R2
	.dbline 2716
;  ALTERA_BUFFER_out[30] = 0;
	sts _ALTERA_BUFFER_out+30,R2
	.dbline 2717
;  ALTERA_BUFFER_out[31] = 0;
	sts _ALTERA_BUFFER_out+31,R2
	.dbline 2720
;  
;  // 32 BITS (REG 9)	  		RESERVED
;  ALTERA_BUFFER_out[32] = 0;
	sts _ALTERA_BUFFER_out+32,R2
	.dbline 2721
;  ALTERA_BUFFER_out[33] = 0;
	sts _ALTERA_BUFFER_out+33,R2
	.dbline 2722
;  ALTERA_BUFFER_out[34] = 0;
	sts _ALTERA_BUFFER_out+34,R2
	.dbline 2723
;  ALTERA_BUFFER_out[35] = 0;
	sts _ALTERA_BUFFER_out+35,R2
	.dbline 2726
;  
;  // 32 BITS (REG 10)	  	RESERVED
;  ALTERA_BUFFER_out[36] = 0;
	sts _ALTERA_BUFFER_out+36,R2
	.dbline 2727
;  ALTERA_BUFFER_out[37] = 0;
	sts _ALTERA_BUFFER_out+37,R2
	.dbline 2728
;  ALTERA_BUFFER_out[38] = 0;
	sts _ALTERA_BUFFER_out+38,R2
	.dbline 2729
;  ALTERA_BUFFER_out[39] = 0;
	sts _ALTERA_BUFFER_out+39,R2
	.dbline 2732
;  
;  // 32 BITS (REG 11)	  	OUTPUT MIX
;  ALTERA_BUFFER_out[40] = output1;	// OUT 1 GAIN
	lds R2,_output1
	sts _ALTERA_BUFFER_out+40,R2
	.dbline 2733
;  ALTERA_BUFFER_out[41] = output2;	// OUT 2 GAIN
	lds R2,_output2
	sts _ALTERA_BUFFER_out+41,R2
	.dbline 2734
;  ALTERA_BUFFER_out[42] = output3;	// OUT 3 GAIN
	lds R2,_output3
	sts _ALTERA_BUFFER_out+42,R2
	.dbline 2735
;  ALTERA_BUFFER_out[43] = output4;	// OUT 4 GAIN
	lds R2,_output4
	sts _ALTERA_BUFFER_out+43,R2
	.dbline 2738
;  
;  // 32 BITS (REG 12)	   	LEFT SPEAKER MONITOR OUTPUT
;  ALTERA_BUFFER_out[44] = volume1L;	// CH 1 MIX GAIN
	lds R2,_volume1L
	sts _ALTERA_BUFFER_out+44,R2
	.dbline 2739
;  ALTERA_BUFFER_out[45] = volume2L;  // CH 2 MIX GAIN
	lds R2,_volume2L
	sts _ALTERA_BUFFER_out+45,R2
	.dbline 2740
;  ALTERA_BUFFER_out[46] = volume3L;  // CH 3 MIX GAIN
	lds R2,_volume3L
	sts _ALTERA_BUFFER_out+46,R2
	.dbline 2741
;  ALTERA_BUFFER_out[47] = volume4L;  // CH 4 MIX GAIN
	lds R2,_volume4L
	sts _ALTERA_BUFFER_out+47,R2
	.dbline 2744
;  
;  // 32 BITS (REG 13)	   	LEFT SPEAKER MONITOR OUTPUT
;  ALTERA_BUFFER_out[48] = volume5L;	// CH 5 MIX GAIN
	lds R2,_volume5L
	sts _ALTERA_BUFFER_out+48,R2
	.dbline 2745
;  ALTERA_BUFFER_out[49] = volume6L;  // CH 6 MIX GAIN
	lds R2,_volume6L
	sts _ALTERA_BUFFER_out+49,R2
	.dbline 2746
;  ALTERA_BUFFER_out[50] = volume7L;  // CH 7 MIX GAIN
	lds R2,_volume7L
	sts _ALTERA_BUFFER_out+50,R2
	.dbline 2747
;  ALTERA_BUFFER_out[51] = volume8L;  // CH 8 MIX GAIN
	lds R2,_volume8L
	sts _ALTERA_BUFFER_out+51,R2
	.dbline 2750
;  
;  // 32 BITS (REG 14)	   	LEFT SPEAKER MONITOR OUTPUT
;  ALTERA_BUFFER_out[52] = volume9L;	// CH 9 MIX GAIN
	lds R2,_volume9L
	sts _ALTERA_BUFFER_out+52,R2
	.dbline 2751
;  ALTERA_BUFFER_out[53] = volume10L; // CH 10 MIX GAIN
	lds R2,_volume10L
	sts _ALTERA_BUFFER_out+53,R2
	.dbline 2752
;  ALTERA_BUFFER_out[54] = VoiceoverEnable; // VOICE OVER GAIN
	lds R2,_VoiceoverEnable
	sts _ALTERA_BUFFER_out+54,R2
	.dbline 2753
;  ALTERA_BUFFER_out[55] = DimEnable; // MAIN PROGRAM DIM GAIN
	lds R2,_DimEnable
	sts _ALTERA_BUFFER_out+55,R2
	.dbline 2756
;  
;  // 32 BITS (REG 15)	   	RIGHT SPEAKER MONITOR OUTPUT
;  ALTERA_BUFFER_out[56] = volume1R;  // CH 1 MIX GAIN
	lds R2,_volume1R
	sts _ALTERA_BUFFER_out+56,R2
	.dbline 2757
;  ALTERA_BUFFER_out[57] = volume2R;	// CH 2 MIX GAIN
	lds R2,_volume2R
	sts _ALTERA_BUFFER_out+57,R2
	.dbline 2758
;  ALTERA_BUFFER_out[58] = volume3R;  // CH 3 MIX GAIN
	lds R2,_volume3R
	sts _ALTERA_BUFFER_out+58,R2
	.dbline 2759
;  ALTERA_BUFFER_out[59] = volume4R;  // CH 4 MIX GAIN
	lds R2,_volume4R
	sts _ALTERA_BUFFER_out+59,R2
	.dbline 2762
;  
;  // 32 BITS (REG 16)	   	RIGHT SPEAKER MONITOR OUTPUT
;  ALTERA_BUFFER_out[60] = volume5R;  // CH 5 MIX GAIN
	lds R2,_volume5R
	sts _ALTERA_BUFFER_out+60,R2
	.dbline 2763
;  ALTERA_BUFFER_out[61] = volume6R;  // CH 6 MIX GAIN
	lds R2,_volume6R
	sts _ALTERA_BUFFER_out+61,R2
	.dbline 2764
;  ALTERA_BUFFER_out[62] = volume7R;  // CH 7 MIX GAIN
	lds R2,_volume7R
	sts _ALTERA_BUFFER_out+62,R2
	.dbline 2765
;  ALTERA_BUFFER_out[63] = volume8R;  // CH 8 MIX GAIN
	lds R2,_volume8R
	sts _ALTERA_BUFFER_out+63,R2
	.dbline 2768
;   
;  // 32 BITS (REG 17)	   	RIGHT SPEAKER MONITOR OUTPUT
;  ALTERA_BUFFER_out[64] = volume9R;  // CH 9 MIX GAIN
	lds R2,_volume9R
	sts _ALTERA_BUFFER_out+64,R2
	.dbline 2769
;  ALTERA_BUFFER_out[65] = volume10R; // CH 10 MIX GAIN
	lds R2,_volume10R
	sts _ALTERA_BUFFER_out+65,R2
	.dbline 2770
;  ALTERA_BUFFER_out[66] = 0; // CH X MIX GAIN
	clr R2
	sts _ALTERA_BUFFER_out+66,R2
	.dbline 2771
;  ALTERA_BUFFER_out[67] = mode2volume; // MODE 2 VOLUME LEVEL
	lds R2,_mode2volume
	sts _ALTERA_BUFFER_out+67,R2
	.dbline 2774
;  
;  // 32 BITS (REG 18)   	 	RESERVED
;  ALTERA_BUFFER_out[68] = calibration_data; 
	lds R2,_calibration_data
	sts _ALTERA_BUFFER_out+68,R2
	.dbline 2775
;  ALTERA_BUFFER_out[69] = 0;	
	clr R2
	sts _ALTERA_BUFFER_out+69,R2
	.dbline 2776
;  ALTERA_BUFFER_out[70] = 0; 
	sts _ALTERA_BUFFER_out+70,R2
	.dbline 2777
;  ALTERA_BUFFER_out[71] = 0; 
	sts _ALTERA_BUFFER_out+71,R2
	.dbline 2781
;  
;  // 32 BITS (REG 19)   	 	ROUTING CONTROL 2
;  // [75] bit 7-5 dialnorm settings (111 disable, 001 enable), bit 4 mute flag, bit 3 mode4 flag, bit 2 non-input 4 flag for mode 4, bit 1-0 solo selection
;  ALTERA_BUFFER_out[72] = 0; // RESERVED
	sts _ALTERA_BUFFER_out+72,R2
	.dbline 2782
;  ALTERA_BUFFER_out[73] = 0; // RESERVED
	sts _ALTERA_BUFFER_out+73,R2
	.dbline 2783
;  ALTERA_BUFFER_out[74] = 0; // RESERVED
	sts _ALTERA_BUFFER_out+74,R2
	.dbline 2784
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
	.dbline 2791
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
	.dbline 2792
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
	.dbline 2793
;  ALTERA_BUFFER_out[78] = swap | 0x40 | altera_aes4_input | altera_aes3_input_MSB;		
	lds R2,_altera_aes4_input
	lds R24,_swap
	ori R24,64
	or R24,R2
	lds R2,_altera_aes3_input_MSB
	or R24,R2
	sts _ALTERA_BUFFER_out+78,R24
	.dbline 2794
;  ALTERA_BUFFER_out[79] = altera_aes3_input_LSB | altera_aes2_input | altera_aes1_input; 		
	lds R2,_altera_aes2_input
	lds R3,_altera_aes3_input_LSB
	or R3,R2
	lds R2,_altera_aes1_input
	or R3,R2
	sts _ALTERA_BUFFER_out+79,R3
	.dbline -2
L854:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e ALTERA_TRANSLATE_UART0 _ALTERA_TRANSLATE_UART0 fV
	.even
_ALTERA_TRANSLATE_UART0::
	.dbline -1
	.dbline 2799
; 
; }
; /*****************************************************************/
; void ALTERA_TRANSLATE_UART0(void)
; {
	.dbline 2802
;  // volume adjustments for monitoring MODE1
;  
;  if (mode == MODE5)
	lds R24,_mode
	cpi R24,5
	brne L935
	.dbline 2803
;  	mode_select = MODE1;
	ldi R24,1
	sts _mode_select,R24
	xjmp L936
L935:
	.dbline 2805
;  else
;  	 mode_select = mode;
	lds R2,_mode
	sts _mode_select,R2
L936:
	.dbline 2807
; 
;  mode4_flag = NO;
	clr R2
	sts _mode4_flag,R2
	.dbline 2809
;  
;  if (mode == MODE2){
	lds R24,_mode
	cpi R24,2
	breq X24
	xjmp L937
X24:
	.dbline 2809
	.dbline 2810
;  	mode2volume = volume_level;
	lds R2,_volume_level
	sts _mode2volume,R2
	.dbline 2812
; 	
; 	if (audio_monitor == 0){
	lds R2,_audio_monitor
	tst R2
	breq X25
	xjmp L939
X25:
	.dbline 2812
	.dbline 2813
;  	  if (input == NO1){
	lds R24,_input
	cpi R24,49
	brne L941
	.dbline 2813
	.dbline 2814
; 	  	 volume1L = FIXED_OUTPUT_GAIN;
	ldi R24,61
	sts _volume1L,R24
	.dbline 2815
; 	  	 volume2L = 0;
	clr R2
	sts _volume2L,R2
	.dbline 2816
; 	  	 volume3L = 0;
	sts _volume3L,R2
	.dbline 2817
; 	  	 volume4L = 0;
	sts _volume4L,R2
	.dbline 2818
; 	  	 volume5L = 0;
	sts _volume5L,R2
	.dbline 2819
; 	  	 volume6L = 0;
	sts _volume6L,R2
	.dbline 2820
; 	  	 volume7L = 0;
	sts _volume7L,R2
	.dbline 2821
; 	  	 volume8L = 0;
	sts _volume8L,R2
	.dbline 2822
; 	  	 volume9L = 0;
	sts _volume9L,R2
	.dbline 2823
; 	  	 volume10L = 0;
	sts _volume10L,R2
	.dbline 2825
; 	
; 	  	 volume1R = 0;
	sts _volume1R,R2
	.dbline 2826
; 	  	 volume2R = FIXED_OUTPUT_GAIN;
	sts _volume2R,R24
	.dbline 2827
; 	  	 volume3R = 0;
	sts _volume3R,R2
	.dbline 2828
; 	  	 volume4R = 0;
	sts _volume4R,R2
	.dbline 2829
; 	  	 volume5R = 0;
	sts _volume5R,R2
	.dbline 2830
; 	  	 volume6R = 0;
	sts _volume6R,R2
	.dbline 2831
; 	  	 volume7R = 0;
	sts _volume7R,R2
	.dbline 2832
; 	  	 volume8R = 0;
	sts _volume8R,R2
	.dbline 2833
; 	  	 volume9R = 0;
	sts _volume9R,R2
	.dbline 2834
; 	  	 volume10R = 0;
	sts _volume10R,R2
	.dbline 2835
; 	  	 }
	xjmp L938
L941:
	.dbline 2836
; 	   else if (input == NO2){
	lds R24,_input
	cpi R24,50
	brne L943
	.dbline 2836
	.dbline 2837
; 	  	 volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 2838
; 	  	 volume2L = 0;
	sts _volume2L,R2
	.dbline 2839
; 	  	 volume3L = FIXED_OUTPUT_GAIN;
	ldi R24,61
	sts _volume3L,R24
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
; 	  	 volume2R = 0;
	sts _volume2R,R2
	.dbline 2850
; 	  	 volume3R = 0;
	sts _volume3R,R2
	.dbline 2851
; 	  	 volume4R = FIXED_OUTPUT_GAIN;
	sts _volume4R,R24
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
	xjmp L938
L943:
	.dbline 2859
; 	  else if (input == NO3){
	lds R24,_input
	cpi R24,51
	brne L945
	.dbline 2859
	.dbline 2860
; 	  	 volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 2861
; 	  	 volume2L = 0;
	sts _volume2L,R2
	.dbline 2862
; 	  	 volume3L = 0;
	sts _volume3L,R2
	.dbline 2863
; 	  	 volume4L = 0;
	sts _volume4L,R2
	.dbline 2864
; 	  	 volume5L = FIXED_OUTPUT_GAIN;
	ldi R24,61
	sts _volume5L,R24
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
; 	  	 volume4R = 0;
	sts _volume4R,R2
	.dbline 2875
; 	  	 volume5R = 0;
	sts _volume5R,R2
	.dbline 2876
; 	  	 volume6R = FIXED_OUTPUT_GAIN;
	sts _volume6R,R24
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
	xjmp L938
L945:
	.dbline 2882
; 	  else if (input == NO4){
	lds R24,_input
	cpi R24,52
	breq X26
	xjmp L938
X26:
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
; 	  	 volume5L = 0;
	sts _volume5L,R2
	.dbline 2888
; 	  	 volume6L = 0;
	sts _volume6L,R2
	.dbline 2889
; 	  	 volume7L = FIXED_OUTPUT_GAIN;
	ldi R24,61
	sts _volume7L,R24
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
; 	  	 volume6R = 0;
	sts _volume6R,R2
	.dbline 2900
; 	  	 volume7R = 0;
	sts _volume7R,R2
	.dbline 2901
; 	  	 volume8R = FIXED_OUTPUT_GAIN;
	sts _volume8R,R24
	.dbline 2902
; 	  	 volume9R = 0;
	sts _volume9R,R2
	.dbline 2903
; 	  	 volume10R = 0;
	sts _volume10R,R2
	.dbline 2904
; 	  	 }
	.dbline 2905
; 	 }
	xjmp L938
L939:
	.dbline 2907
; 	  
;   else if (audio_monitor == chA){
	lds R24,_audio_monitor
	cpi R24,65
	breq X27
	xjmp L949
X27:
	.dbline 2907
	.dbline 2908
;  	if ((mix_channelsA_Ldata & 0x02) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,1
	rjmp L951
	.dbline 2909
; 	   volume1L = mix_gainA[0];
	lds R2,_mix_gainA
	sts _volume1L,R2
	xjmp L952
L951:
	.dbline 2911
; 	else
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
L952:
	.dbline 2913
; 	
; 	if ((mix_channelsA_Ldata & 0x04) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,2
	rjmp L953
	.dbline 2914
; 	   volume2L = mix_gainA[1];
	lds R2,_mix_gainA+1
	sts _volume2L,R2
	xjmp L954
L953:
	.dbline 2916
; 	else
; 	   volume2L = 0;
	clr R2
	sts _volume2L,R2
L954:
	.dbline 2918
; 	
; 	if ((mix_channelsA_Ldata & 0x10) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,4
	rjmp L956
	.dbline 2919
; 	   volume3L = mix_gainA[2];
	lds R2,_mix_gainA+2
	sts _volume3L,R2
	xjmp L957
L956:
	.dbline 2921
; 	else
; 	   volume3L = 0;
	clr R2
	sts _volume3L,R2
L957:
	.dbline 2923
; 	   
; 	if ((mix_channelsA_Ldata & 0x40) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,6
	rjmp L959
	.dbline 2924
; 	   volume4L = mix_gainA[3];
	lds R2,_mix_gainA+3
	sts _volume4L,R2
	xjmp L960
L959:
	.dbline 2926
; 	else
; 	   volume4L = 0;
	clr R2
	sts _volume4L,R2
L960:
	.dbline 2928
; 	   
; 	if ((mix_channelsA_Ldata & 0x01) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,0
	rjmp L962
	.dbline 2929
; 	   volume5L = mix_gainA[4];
	lds R2,_mix_gainA+4
	sts _volume5L,R2
	xjmp L963
L962:
	.dbline 2931
; 	else
; 	   volume5L = 0;
	clr R2
	sts _volume5L,R2
L963:
	.dbline 2933
; 	   
; 	if ((mix_channelsA_Ldata & 0x08) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,3
	rjmp L965
	.dbline 2934
; 	   volume6L = mix_gainA[5];
	lds R2,_mix_gainA+5
	sts _volume6L,R2
	xjmp L966
L965:
	.dbline 2936
; 	else
; 	   volume6L = 0;
	clr R2
	sts _volume6L,R2
L966:
	.dbline 2938
; 	   
; 	if ((mix_channelsA_Ldata & 0x20) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,5
	rjmp L968
	.dbline 2939
; 	   volume7L = mix_gainA[6];
	lds R2,_mix_gainA+6
	sts _volume7L,R2
	xjmp L969
L968:
	.dbline 2941
; 	else
; 	   volume7L = 0;
	clr R2
	sts _volume7L,R2
L969:
	.dbline 2943
; 	   
; 	if ((mix_channelsA_Ldata & 0x80) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,7
	rjmp L971
	.dbline 2944
; 	   volume8L = mix_gainA[7];
	lds R2,_mix_gainA+7
	sts _volume8L,R2
	xjmp L972
L971:
	.dbline 2946
; 	else
; 	   volume8L = 0;
	clr R2
	sts _volume8L,R2
L972:
	.dbline 2948
; 	   
; 	volume9L = 0;
	clr R2
	sts _volume9L,R2
	.dbline 2949
; 	volume10L = 0;
	sts _volume10L,R2
	.dbline 2951
; 	
; 	if ((mix_channelsA_Rdata & 0x02) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,1
	rjmp L974
	.dbline 2952
; 	   volume1R = mix_gainA_R[0];
	lds R2,_mix_gainA_R
	sts _volume1R,R2
	xjmp L975
L974:
	.dbline 2954
; 	else
; 	   volume1R = 0;
	clr R2
	sts _volume1R,R2
L975:
	.dbline 2956
; 	
; 	if ((mix_channelsA_Rdata & 0x04) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,2
	rjmp L976
	.dbline 2957
; 	   volume2R = mix_gainA_R[1];
	lds R2,_mix_gainA_R+1
	sts _volume2R,R2
	xjmp L977
L976:
	.dbline 2959
; 	else
; 	   volume2R = 0;
	clr R2
	sts _volume2R,R2
L977:
	.dbline 2961
; 	
; 	if ((mix_channelsA_Rdata & 0x10) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,4
	rjmp L979
	.dbline 2962
; 	   volume3R = mix_gainA_R[2];
	lds R2,_mix_gainA_R+2
	sts _volume3R,R2
	xjmp L980
L979:
	.dbline 2964
; 	else
; 	   volume3R = 0;
	clr R2
	sts _volume3R,R2
L980:
	.dbline 2966
; 	   
; 	if ((mix_channelsA_Rdata & 0x40) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,6
	rjmp L982
	.dbline 2967
; 	   volume4R = mix_gainA_R[3];
	lds R2,_mix_gainA_R+3
	sts _volume4R,R2
	xjmp L983
L982:
	.dbline 2969
; 	else
; 	   volume4R = 0;
	clr R2
	sts _volume4R,R2
L983:
	.dbline 2971
; 	   
; 	if ((mix_channelsA_Rdata & 0x01) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,0
	rjmp L985
	.dbline 2972
; 	   volume5R = mix_gainA_R[4];
	lds R2,_mix_gainA_R+4
	sts _volume5R,R2
	xjmp L986
L985:
	.dbline 2974
; 	else
; 	   volume5R = 0;
	clr R2
	sts _volume5R,R2
L986:
	.dbline 2976
; 	   
; 	if ((mix_channelsA_Rdata & 0x08) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,3
	rjmp L988
	.dbline 2977
; 	   volume6R = mix_gainA_R[5];
	lds R2,_mix_gainA_R+5
	sts _volume6R,R2
	xjmp L989
L988:
	.dbline 2979
; 	else
; 	   volume6R = 0;
	clr R2
	sts _volume6R,R2
L989:
	.dbline 2981
; 	   
; 	if ((mix_channelsA_Rdata & 0x20) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,5
	rjmp L991
	.dbline 2982
; 	   volume7R = mix_gainA_R[6];
	lds R2,_mix_gainA_R+6
	sts _volume7R,R2
	xjmp L992
L991:
	.dbline 2984
; 	else
; 	   volume7R = 0;
	clr R2
	sts _volume7R,R2
L992:
	.dbline 2986
; 	   
; 	if ((mix_channelsA_Rdata & 0x80) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,7
	rjmp L994
	.dbline 2987
; 	   volume8R = mix_gainA_R[7];
	lds R2,_mix_gainA_R+7
	sts _volume8R,R2
	xjmp L995
L994:
	.dbline 2989
; 	else
; 	   volume8R = 0;
	clr R2
	sts _volume8R,R2
L995:
	.dbline 2991
; 	   
; 	volume9R = 0;
	clr R2
	sts _volume9R,R2
	.dbline 2992
; 	volume10R = 0;
	sts _volume10R,R2
	.dbline 2993
; 	}
	xjmp L938
L949:
	.dbline 2994
;   else if (audio_monitor == chB){
	lds R24,_audio_monitor
	cpi R24,66
	breq X28
	xjmp L997
X28:
	.dbline 2994
	.dbline 2995
;  	if ((mix_channelsB_Ldata & 0x02) != 0)
	lds R2,_mix_channelsB_Ldata
	sbrs R2,1
	rjmp L999
	.dbline 2996
; 	   volume1L = mix_gainB[0];
	lds R2,_mix_gainB
	sts _volume1L,R2
	xjmp L1000
L999:
	.dbline 2998
; 	else
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
L1000:
	.dbline 3000
; 	
; 	if ((mix_channelsB_Ldata & 0x04) != 0)
	lds R2,_mix_channelsB_Ldata
	sbrs R2,2
	rjmp L1001
	.dbline 3001
; 	   volume2L = mix_gainB[1];
	lds R2,_mix_gainB+1
	sts _volume2L,R2
	xjmp L1002
L1001:
	.dbline 3003
; 	else
; 	   volume2L = 0;
	clr R2
	sts _volume2L,R2
L1002:
	.dbline 3005
; 	
; 	if ((mix_channelsB_Ldata & 0x10) != 0)
	lds R2,_mix_channelsB_Ldata
	sbrs R2,4
	rjmp L1004
	.dbline 3006
; 	   volume3L = mix_gainB[2];
	lds R2,_mix_gainB+2
	sts _volume3L,R2
	xjmp L1005
L1004:
	.dbline 3008
; 	else
; 	   volume3L = 0;
	clr R2
	sts _volume3L,R2
L1005:
	.dbline 3010
; 	   
; 	if ((mix_channelsB_Ldata & 0x40) != 0)
	lds R2,_mix_channelsB_Ldata
	sbrs R2,6
	rjmp L1007
	.dbline 3011
; 	   volume4L = mix_gainB[3];
	lds R2,_mix_gainB+3
	sts _volume4L,R2
	xjmp L1008
L1007:
	.dbline 3013
; 	else
; 	   volume4L = 0;
	clr R2
	sts _volume4L,R2
L1008:
	.dbline 3015
; 	   
; 	if ((mix_channelsB_Ldata & 0x01) != 0)
	lds R2,_mix_channelsB_Ldata
	sbrs R2,0
	rjmp L1010
	.dbline 3016
; 	   volume5L = mix_gainB[4];
	lds R2,_mix_gainB+4
	sts _volume5L,R2
	xjmp L1011
L1010:
	.dbline 3018
; 	else
; 	   volume5L = 0;
	clr R2
	sts _volume5L,R2
L1011:
	.dbline 3020
; 	   
; 	if ((mix_channelsB_Ldata & 0x08) != 0)
	lds R2,_mix_channelsB_Ldata
	sbrs R2,3
	rjmp L1013
	.dbline 3021
; 	   volume6L = mix_gainB[5];
	lds R2,_mix_gainB+5
	sts _volume6L,R2
	xjmp L1014
L1013:
	.dbline 3023
; 	else
; 	   volume6L = 0;
	clr R2
	sts _volume6L,R2
L1014:
	.dbline 3025
; 	   
; 	if ((mix_channelsB_Ldata & 0x20) != 0)
	lds R2,_mix_channelsB_Ldata
	sbrs R2,5
	rjmp L1016
	.dbline 3026
; 	   volume7L = mix_gainB[6];
	lds R2,_mix_gainB+6
	sts _volume7L,R2
	xjmp L1017
L1016:
	.dbline 3028
; 	else
; 	   volume7L = 0;
	clr R2
	sts _volume7L,R2
L1017:
	.dbline 3030
; 	   
; 	if ((mix_channelsB_Ldata & 0x80) != 0)
	lds R2,_mix_channelsB_Ldata
	sbrs R2,7
	rjmp L1019
	.dbline 3031
; 	   volume8L = mix_gainB[7];
	lds R2,_mix_gainB+7
	sts _volume8L,R2
	xjmp L1020
L1019:
	.dbline 3033
; 	else
; 	   volume8L = 0;
	clr R2
	sts _volume8L,R2
L1020:
	.dbline 3035
; 	
; 	volume9L = 0;
	clr R2
	sts _volume9L,R2
	.dbline 3036
; 	volume10L = 0;
	sts _volume10L,R2
	.dbline 3038
; 	
; 	if ((mix_channelsB_Rdata & 0x02) != 0)
	lds R2,_mix_channelsB_Rdata
	sbrs R2,1
	rjmp L1022
	.dbline 3039
; 	   volume1R = mix_gainB_R[0];
	lds R2,_mix_gainB_R
	sts _volume1R,R2
	xjmp L1023
L1022:
	.dbline 3041
; 	else
; 	   volume1R = 0;
	clr R2
	sts _volume1R,R2
L1023:
	.dbline 3043
; 	
; 	if ((mix_channelsB_Rdata & 0x04) != 0)
	lds R2,_mix_channelsB_Rdata
	sbrs R2,2
	rjmp L1024
	.dbline 3044
; 	   volume2R = mix_gainB_R[1];
	lds R2,_mix_gainB_R+1
	sts _volume2R,R2
	xjmp L1025
L1024:
	.dbline 3046
; 	else
; 	   volume2R = 0;
	clr R2
	sts _volume2R,R2
L1025:
	.dbline 3048
; 	
; 	if ((mix_channelsB_Rdata & 0x10) != 0)
	lds R2,_mix_channelsB_Rdata
	sbrs R2,4
	rjmp L1027
	.dbline 3049
; 	   volume3R = mix_gainB_R[2];
	lds R2,_mix_gainB_R+2
	sts _volume3R,R2
	xjmp L1028
L1027:
	.dbline 3051
; 	else
; 	   volume3R = 0;
	clr R2
	sts _volume3R,R2
L1028:
	.dbline 3053
; 	   
; 	if ((mix_channelsB_Rdata & 0x40) != 0)
	lds R2,_mix_channelsB_Rdata
	sbrs R2,6
	rjmp L1030
	.dbline 3054
; 	   volume4R = mix_gainB_R[3];
	lds R2,_mix_gainB_R+3
	sts _volume4R,R2
	xjmp L1031
L1030:
	.dbline 3056
; 	else
; 	   volume4R = 0;
	clr R2
	sts _volume4R,R2
L1031:
	.dbline 3058
; 	   
; 	if ((mix_channelsB_Rdata & 0x01) != 0)
	lds R2,_mix_channelsB_Rdata
	sbrs R2,0
	rjmp L1033
	.dbline 3059
; 	   volume5R = mix_gainB_R[4];
	lds R2,_mix_gainB_R+4
	sts _volume5R,R2
	xjmp L1034
L1033:
	.dbline 3061
; 	else
; 	   volume5R = 0;
	clr R2
	sts _volume5R,R2
L1034:
	.dbline 3063
; 	   
; 	if ((mix_channelsB_Rdata & 0x08) != 0)
	lds R2,_mix_channelsB_Rdata
	sbrs R2,3
	rjmp L1036
	.dbline 3064
; 	   volume6R = mix_gainB_R[5];
	lds R2,_mix_gainB_R+5
	sts _volume6R,R2
	xjmp L1037
L1036:
	.dbline 3066
; 	else
; 	   volume6R = 0;
	clr R2
	sts _volume6R,R2
L1037:
	.dbline 3068
; 	   
; 	if ((mix_channelsB_Rdata & 0x20) != 0)
	lds R2,_mix_channelsB_Rdata
	sbrs R2,5
	rjmp L1039
	.dbline 3069
; 	   volume7R = mix_gainB_R[6];
	lds R2,_mix_gainB_R+6
	sts _volume7R,R2
	xjmp L1040
L1039:
	.dbline 3071
; 	else
; 	   volume7R = 0;
	clr R2
	sts _volume7R,R2
L1040:
	.dbline 3073
; 	   
; 	if ((mix_channelsB_Rdata & 0x80) != 0)
	lds R2,_mix_channelsB_Rdata
	sbrs R2,7
	rjmp L1042
	.dbline 3074
; 	   volume8R = mix_gainB_R[7];
	lds R2,_mix_gainB_R+7
	sts _volume8R,R2
	xjmp L1043
L1042:
	.dbline 3076
; 	else
; 	   volume8R = 0;
	clr R2
	sts _volume8R,R2
L1043:
	.dbline 3078
; 	
; 	volume9R = 0;
	clr R2
	sts _volume9R,R2
	.dbline 3079
; 	volume10R = 0;
	sts _volume10R,R2
	.dbline 3080
; 	}
	xjmp L938
L997:
	.dbline 3081
;   else if (audio_monitor == chC){
	lds R24,_audio_monitor
	cpi R24,67
	breq X29
	xjmp L1045
X29:
	.dbline 3081
	.dbline 3082
;  	if ((mix_channelsC_Ldata & 0x02) != 0)
	lds R2,_mix_channelsC_Ldata
	sbrs R2,1
	rjmp L1047
	.dbline 3083
; 	   volume1L = mix_gainC[0];
	lds R2,_mix_gainC
	sts _volume1L,R2
	xjmp L1048
L1047:
	.dbline 3085
; 	else
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
L1048:
	.dbline 3087
; 	
; 	if ((mix_channelsC_Ldata & 0x04) != 0)
	lds R2,_mix_channelsC_Ldata
	sbrs R2,2
	rjmp L1049
	.dbline 3088
; 	   volume2L = mix_gainC[1];
	lds R2,_mix_gainC+1
	sts _volume2L,R2
	xjmp L1050
L1049:
	.dbline 3090
; 	else
; 	   volume2L = 0;
	clr R2
	sts _volume2L,R2
L1050:
	.dbline 3092
; 	
; 	if ((mix_channelsC_Ldata & 0x10) != 0)
	lds R2,_mix_channelsC_Ldata
	sbrs R2,4
	rjmp L1052
	.dbline 3093
; 	   volume3L = mix_gainC[2];
	lds R2,_mix_gainC+2
	sts _volume3L,R2
	xjmp L1053
L1052:
	.dbline 3095
; 	else
; 	   volume3L = 0;
	clr R2
	sts _volume3L,R2
L1053:
	.dbline 3097
; 	   
; 	if ((mix_channelsC_Ldata & 0x40) != 0)
	lds R2,_mix_channelsC_Ldata
	sbrs R2,6
	rjmp L1055
	.dbline 3098
; 	   volume4L = mix_gainC[3];
	lds R2,_mix_gainC+3
	sts _volume4L,R2
	xjmp L1056
L1055:
	.dbline 3100
; 	else
; 	   volume4L = 0;
	clr R2
	sts _volume4L,R2
L1056:
	.dbline 3102
; 	   
; 	if ((mix_channelsC_Ldata & 0x01) != 0)
	lds R2,_mix_channelsC_Ldata
	sbrs R2,0
	rjmp L1058
	.dbline 3103
; 	   volume5L = mix_gainC[4];
	lds R2,_mix_gainC+4
	sts _volume5L,R2
	xjmp L1059
L1058:
	.dbline 3105
; 	else
; 	   volume5L = 0;
	clr R2
	sts _volume5L,R2
L1059:
	.dbline 3107
; 	   
; 	if ((mix_channelsC_Ldata & 0x08) != 0)
	lds R2,_mix_channelsC_Ldata
	sbrs R2,3
	rjmp L1061
	.dbline 3108
; 	   volume6L = mix_gainC[5];
	lds R2,_mix_gainC+5
	sts _volume6L,R2
	xjmp L1062
L1061:
	.dbline 3110
; 	else
; 	   volume6L = 0;
	clr R2
	sts _volume6L,R2
L1062:
	.dbline 3112
; 	   
; 	if ((mix_channelsC_Ldata & 0x20) != 0)
	lds R2,_mix_channelsC_Ldata
	sbrs R2,5
	rjmp L1064
	.dbline 3113
; 	   volume7L = mix_gainC[6];
	lds R2,_mix_gainC+6
	sts _volume7L,R2
	xjmp L1065
L1064:
	.dbline 3115
; 	else
; 	   volume7L = 0;
	clr R2
	sts _volume7L,R2
L1065:
	.dbline 3117
; 	   
; 	if ((mix_channelsC_Ldata & 0x80) != 0)
	lds R2,_mix_channelsC_Ldata
	sbrs R2,7
	rjmp L1067
	.dbline 3118
; 	   volume8L = mix_gainC[7];
	lds R2,_mix_gainC+7
	sts _volume8L,R2
	xjmp L1068
L1067:
	.dbline 3120
; 	else
; 	   volume8L = 0;
	clr R2
	sts _volume8L,R2
L1068:
	.dbline 3122
; 	
; 	volume9L = 0;
	clr R2
	sts _volume9L,R2
	.dbline 3123
; 	volume10L = 0;
	sts _volume10L,R2
	.dbline 3125
; 	
; 	if ((mix_channelsC_Rdata & 0x02) != 0)
	lds R2,_mix_channelsC_Rdata
	sbrs R2,1
	rjmp L1070
	.dbline 3126
; 	   volume1R = mix_gainC_R[0];
	lds R2,_mix_gainC_R
	sts _volume1R,R2
	xjmp L1071
L1070:
	.dbline 3128
; 	else
; 	   volume1R = 0;
	clr R2
	sts _volume1R,R2
L1071:
	.dbline 3130
; 	
; 	if ((mix_channelsC_Rdata & 0x04) != 0)
	lds R2,_mix_channelsC_Rdata
	sbrs R2,2
	rjmp L1072
	.dbline 3131
; 	   volume2R = mix_gainC_R[1];
	lds R2,_mix_gainC_R+1
	sts _volume2R,R2
	xjmp L1073
L1072:
	.dbline 3133
; 	else
; 	   volume2R = 0;
	clr R2
	sts _volume2R,R2
L1073:
	.dbline 3135
; 	
; 	if ((mix_channelsC_Rdata & 0x10) != 0)
	lds R2,_mix_channelsC_Rdata
	sbrs R2,4
	rjmp L1075
	.dbline 3136
; 	   volume3R = mix_gainC_R[2];
	lds R2,_mix_gainC_R+2
	sts _volume3R,R2
	xjmp L1076
L1075:
	.dbline 3138
; 	else
; 	   volume3R = 0;
	clr R2
	sts _volume3R,R2
L1076:
	.dbline 3140
; 	   
; 	if ((mix_channelsC_Rdata & 0x40) != 0)
	lds R2,_mix_channelsC_Rdata
	sbrs R2,6
	rjmp L1078
	.dbline 3141
; 	   volume4R = mix_gainC_R[3];
	lds R2,_mix_gainC_R+3
	sts _volume4R,R2
	xjmp L1079
L1078:
	.dbline 3143
; 	else
; 	   volume4R = 0;
	clr R2
	sts _volume4R,R2
L1079:
	.dbline 3145
; 	   
; 	if ((mix_channelsC_Rdata & 0x01) != 0)
	lds R2,_mix_channelsC_Rdata
	sbrs R2,0
	rjmp L1081
	.dbline 3146
; 	   volume5R = mix_gainC_R[4];
	lds R2,_mix_gainC_R+4
	sts _volume5R,R2
	xjmp L1082
L1081:
	.dbline 3148
; 	else
; 	   volume5R = 0;
	clr R2
	sts _volume5R,R2
L1082:
	.dbline 3150
; 	   
; 	if ((mix_channelsC_Rdata & 0x08) != 0)
	lds R2,_mix_channelsC_Rdata
	sbrs R2,3
	rjmp L1084
	.dbline 3151
; 	   volume6R = mix_gainC_R[5];
	lds R2,_mix_gainC_R+5
	sts _volume6R,R2
	xjmp L1085
L1084:
	.dbline 3153
; 	else
; 	   volume6R = 0;
	clr R2
	sts _volume6R,R2
L1085:
	.dbline 3155
; 	   
; 	if ((mix_channelsC_Rdata & 0x20) != 0)
	lds R2,_mix_channelsC_Rdata
	sbrs R2,5
	rjmp L1087
	.dbline 3156
; 	   volume7R = mix_gainC_R[6];
	lds R2,_mix_gainC_R+6
	sts _volume7R,R2
	xjmp L1088
L1087:
	.dbline 3158
; 	else
; 	   volume7R = 0;
	clr R2
	sts _volume7R,R2
L1088:
	.dbline 3160
; 	   
; 	if ((mix_channelsC_Rdata & 0x80) != 0)
	lds R2,_mix_channelsC_Rdata
	sbrs R2,7
	rjmp L1090
	.dbline 3161
; 	   volume8R = mix_gainC_R[7];
	lds R2,_mix_gainC_R+7
	sts _volume8R,R2
	xjmp L1091
L1090:
	.dbline 3163
; 	else
; 	   volume8R = 0;
	clr R2
	sts _volume8R,R2
L1091:
	.dbline 3165
; 	
; 	volume9R = 0;
	clr R2
	sts _volume9R,R2
	.dbline 3166
; 	volume10R = 0;
	sts _volume10R,R2
	.dbline 3167
; 	}
	xjmp L938
L1045:
	.dbline 3168
;   else if (audio_monitor == chD){
	lds R24,_audio_monitor
	cpi R24,68
	breq X30
	xjmp L938
X30:
	.dbline 3168
	.dbline 3169
;  	if ((mix_channelsD_Ldata & 0x02) != 0)
	lds R2,_mix_channelsD_Ldata
	sbrs R2,1
	rjmp L1095
	.dbline 3170
; 	   volume1L = mix_gainD[0];
	lds R2,_mix_gainD
	sts _volume1L,R2
	xjmp L1096
L1095:
	.dbline 3172
; 	else
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
L1096:
	.dbline 3174
; 	
; 	if ((mix_channelsD_Ldata & 0x04) != 0)
	lds R2,_mix_channelsD_Ldata
	sbrs R2,2
	rjmp L1097
	.dbline 3175
; 	   volume2L = mix_gainD[1];
	lds R2,_mix_gainD+1
	sts _volume2L,R2
	xjmp L1098
L1097:
	.dbline 3177
; 	else
; 	   volume2L = 0;
	clr R2
	sts _volume2L,R2
L1098:
	.dbline 3179
; 	
; 	if ((mix_channelsD_Ldata & 0x10) != 0)
	lds R2,_mix_channelsD_Ldata
	sbrs R2,4
	rjmp L1100
	.dbline 3180
; 	   volume3L = mix_gainD[2];
	lds R2,_mix_gainD+2
	sts _volume3L,R2
	xjmp L1101
L1100:
	.dbline 3182
; 	else
; 	   volume3L = 0;
	clr R2
	sts _volume3L,R2
L1101:
	.dbline 3184
; 	   
; 	if ((mix_channelsD_Ldata & 0x40) != 0)
	lds R2,_mix_channelsD_Ldata
	sbrs R2,6
	rjmp L1103
	.dbline 3185
; 	   volume4L = mix_gainD[3];
	lds R2,_mix_gainD+3
	sts _volume4L,R2
	xjmp L1104
L1103:
	.dbline 3187
; 	else
; 	   volume4L = 0;
	clr R2
	sts _volume4L,R2
L1104:
	.dbline 3189
; 	   
; 	if ((mix_channelsD_Ldata & 0x01) != 0)
	lds R2,_mix_channelsD_Ldata
	sbrs R2,0
	rjmp L1106
	.dbline 3190
; 	   volume5L = mix_gainD[4];
	lds R2,_mix_gainD+4
	sts _volume5L,R2
	xjmp L1107
L1106:
	.dbline 3192
; 	else
; 	   volume5L = 0;
	clr R2
	sts _volume5L,R2
L1107:
	.dbline 3194
; 	   
; 	if ((mix_channelsD_Ldata & 0x08) != 0)
	lds R2,_mix_channelsD_Ldata
	sbrs R2,3
	rjmp L1109
	.dbline 3195
; 	   volume6L = mix_gainD[5];
	lds R2,_mix_gainD+5
	sts _volume6L,R2
	xjmp L1110
L1109:
	.dbline 3197
; 	else
; 	   volume6L = 0;
	clr R2
	sts _volume6L,R2
L1110:
	.dbline 3199
; 	   
; 	if ((mix_channelsD_Ldata & 0x20) != 0)
	lds R2,_mix_channelsD_Ldata
	sbrs R2,5
	rjmp L1112
	.dbline 3200
; 	   volume7L = mix_gainD[6];
	lds R2,_mix_gainD+6
	sts _volume7L,R2
	xjmp L1113
L1112:
	.dbline 3202
; 	else
; 	   volume7L = 0;
	clr R2
	sts _volume7L,R2
L1113:
	.dbline 3204
; 	   
; 	if ((mix_channelsD_Ldata & 0x80) != 0)
	lds R2,_mix_channelsD_Ldata
	sbrs R2,7
	rjmp L1115
	.dbline 3205
; 	   volume8L = mix_gainD[7];
	lds R2,_mix_gainD+7
	sts _volume8L,R2
	xjmp L1116
L1115:
	.dbline 3207
; 	else
; 	   volume8L = 0;
	clr R2
	sts _volume8L,R2
L1116:
	.dbline 3209
; 	
; 	volume9L = 0;
	clr R2
	sts _volume9L,R2
	.dbline 3210
; 	volume10L = 0;
	sts _volume10L,R2
	.dbline 3212
; 	
; 	if ((mix_channelsD_Rdata & 0x02) != 0)
	lds R2,_mix_channelsD_Rdata
	sbrs R2,1
	rjmp L1118
	.dbline 3213
; 	   volume1R = mix_gainD_R[0];
	lds R2,_mix_gainD_R
	sts _volume1R,R2
	xjmp L1119
L1118:
	.dbline 3215
; 	else
; 	   volume1R = 0;
	clr R2
	sts _volume1R,R2
L1119:
	.dbline 3217
; 	
; 	if ((mix_channelsD_Rdata & 0x04) != 0)
	lds R2,_mix_channelsD_Rdata
	sbrs R2,2
	rjmp L1120
	.dbline 3218
; 	   volume2R = mix_gainD_R[1];
	lds R2,_mix_gainD_R+1
	sts _volume2R,R2
	xjmp L1121
L1120:
	.dbline 3220
; 	else
; 	   volume2R = 0;
	clr R2
	sts _volume2R,R2
L1121:
	.dbline 3222
; 	
; 	if ((mix_channelsD_Rdata & 0x10) != 0)
	lds R2,_mix_channelsD_Rdata
	sbrs R2,4
	rjmp L1123
	.dbline 3223
; 	   volume3R = mix_gainD_R[2];
	lds R2,_mix_gainD_R+2
	sts _volume3R,R2
	xjmp L1124
L1123:
	.dbline 3225
; 	else
; 	   volume3R = 0;
	clr R2
	sts _volume3R,R2
L1124:
	.dbline 3227
; 	   
; 	if ((mix_channelsD_Rdata & 0x40) != 0)
	lds R2,_mix_channelsD_Rdata
	sbrs R2,6
	rjmp L1126
	.dbline 3228
; 	   volume4R = mix_gainD_R[3];
	lds R2,_mix_gainD_R+3
	sts _volume4R,R2
	xjmp L1127
L1126:
	.dbline 3230
; 	else
; 	   volume4R = 0;
	clr R2
	sts _volume4R,R2
L1127:
	.dbline 3232
; 	   
; 	if ((mix_channelsD_Rdata & 0x01) != 0)
	lds R2,_mix_channelsD_Rdata
	sbrs R2,0
	rjmp L1129
	.dbline 3233
; 	   volume5R = mix_gainD_R[4];
	lds R2,_mix_gainD_R+4
	sts _volume5R,R2
	xjmp L1130
L1129:
	.dbline 3235
; 	else
; 	   volume5R = 0;
	clr R2
	sts _volume5R,R2
L1130:
	.dbline 3237
; 	   
; 	if ((mix_channelsD_Rdata & 0x08) != 0)
	lds R2,_mix_channelsD_Rdata
	sbrs R2,3
	rjmp L1132
	.dbline 3238
; 	   volume6R = mix_gainD_R[5];
	lds R2,_mix_gainD_R+5
	sts _volume6R,R2
	xjmp L1133
L1132:
	.dbline 3240
; 	else
; 	   volume6R = 0;
	clr R2
	sts _volume6R,R2
L1133:
	.dbline 3242
; 	   
; 	if ((mix_channelsD_Rdata & 0x20) != 0)
	lds R2,_mix_channelsD_Rdata
	sbrs R2,5
	rjmp L1135
	.dbline 3243
; 	   volume7R = mix_gainD_R[6];
	lds R2,_mix_gainD_R+6
	sts _volume7R,R2
	xjmp L1136
L1135:
	.dbline 3245
; 	else
; 	   volume7R = 0;
	clr R2
	sts _volume7R,R2
L1136:
	.dbline 3247
; 	   
; 	if ((mix_channelsD_Rdata & 0x80) != 0)
	lds R2,_mix_channelsD_Rdata
	sbrs R2,7
	rjmp L1138
	.dbline 3248
; 	   volume8R = mix_gainD_R[7];
	lds R2,_mix_gainD_R+7
	sts _volume8R,R2
	xjmp L1139
L1138:
	.dbline 3250
; 	else
; 	   volume8R = 0;
	clr R2
	sts _volume8R,R2
L1139:
	.dbline 3252
; 	
; 	volume9R = 0;
	clr R2
	sts _volume9R,R2
	.dbline 3253
; 	volume10R = 0;
	sts _volume10R,R2
	.dbline 3254
; 	}
	.dbline 3255
;    }
	xjmp L938
L937:
	.dbline 3257
;    
;  else{
	.dbline 3258
;    mode2volume = volume_level;
	lds R2,_volume_level
	sts _mode2volume,R2
	.dbline 3260
;    
;    if (audio_monitor == 0){		 //LoRo
	lds R2,_audio_monitor
	tst R2
	breq X31
	xjmp L1141
X31:
	.dbline 3260
	.dbline 3261
;  	if ((mode == MODE4) && (input != NO4)){
	lds R24,_mode
	cpi R24,4
	breq X32
	xjmp L1143
X32:
	lds R24,_input
	cpi R24,52
	brne X33
	xjmp L1143
X33:
	.dbline 3261
	.dbline 3262
; 	   mode_select = MODE4;
	ldi R24,4
	sts _mode_select,R24
	.dbline 3263
; 	   mode2volume = volume_level;
	lds R2,_volume_level
	sts _mode2volume,R2
	.dbline 3264
; 	   if ((mix_channelsA_Ldata & 0x02) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,1
	rjmp L1145
	.dbline 3265
; 	   	  volume1L = mix_gainA[0];
	lds R2,_mix_gainA
	sts _volume1L,R2
	xjmp L1146
L1145:
	.dbline 3267
; 	   else
; 	   	  volume1L = 0;
	clr R2
	sts _volume1L,R2
L1146:
	.dbline 3269
; 	
; 	   if ((mix_channelsA_Ldata & 0x04) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,2
	rjmp L1147
	.dbline 3270
; 	   	  volume2L = mix_gainA[1];
	lds R2,_mix_gainA+1
	sts _volume2L,R2
	xjmp L1148
L1147:
	.dbline 3272
; 	   else
; 	   	  volume2L = 0;
	clr R2
	sts _volume2L,R2
L1148:
	.dbline 3274
; 	
; 	   if ((mix_channelsA_Ldata & 0x10) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,4
	rjmp L1150
	.dbline 3275
; 	   	  volume3L = mix_gainA[2];
	lds R2,_mix_gainA+2
	sts _volume3L,R2
	xjmp L1151
L1150:
	.dbline 3277
; 	   else
; 	   	  volume3L = 0;
	clr R2
	sts _volume3L,R2
L1151:
	.dbline 3279
; 	   
; 	   if ((mix_channelsA_Ldata & 0x40) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,6
	rjmp L1153
	.dbline 3280
; 	   	  volume4L = mix_gainA[3];
	lds R2,_mix_gainA+3
	sts _volume4L,R2
	xjmp L1154
L1153:
	.dbline 3282
; 	   else
; 	   	  volume4L = 0;
	clr R2
	sts _volume4L,R2
L1154:
	.dbline 3284
; 	   
; 	   if ((mix_channelsA_Ldata & 0x01) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,0
	rjmp L1156
	.dbline 3285
; 	   	  volume5L = mix_gainA[4];
	lds R2,_mix_gainA+4
	sts _volume5L,R2
	xjmp L1157
L1156:
	.dbline 3287
; 	   else
; 	   	  volume5L = 0;
	clr R2
	sts _volume5L,R2
L1157:
	.dbline 3289
; 	   
; 	   if ((mix_channelsA_Ldata & 0x08) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,3
	rjmp L1159
	.dbline 3290
; 	   	  volume6L = mix_gainA[5];
	lds R2,_mix_gainA+5
	sts _volume6L,R2
	xjmp L1160
L1159:
	.dbline 3292
; 	   else
; 	      volume6L = 0;
	clr R2
	sts _volume6L,R2
L1160:
	.dbline 3294
; 	   
; 	   if ((mix_channelsA_Ldata & 0x20) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,5
	rjmp L1162
	.dbline 3295
; 	   	  volume7L = mix_gainA[6];
	lds R2,_mix_gainA+6
	sts _volume7L,R2
	xjmp L1163
L1162:
	.dbline 3297
; 	   else
; 	   	  volume7L = 0;
	clr R2
	sts _volume7L,R2
L1163:
	.dbline 3299
; 	   
; 	   if ((mix_channelsA_Ldata & 0x80) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,7
	rjmp L1165
	.dbline 3300
; 	   	  volume8L = mix_gainA[7];
	lds R2,_mix_gainA+7
	sts _volume8L,R2
	xjmp L1166
L1165:
	.dbline 3302
; 	   else
; 	   	  volume8L = 0;
	clr R2
	sts _volume8L,R2
L1166:
	.dbline 3304
; 	   
; 	   volume9L = 0;
	clr R2
	sts _volume9L,R2
	.dbline 3305
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3307
; 	
; 	   if ((mix_channelsA_Rdata & 0x02) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,1
	rjmp L1168
	.dbline 3308
; 	   	  volume1R = mix_gainA_R[0];
	lds R2,_mix_gainA_R
	sts _volume1R,R2
	xjmp L1169
L1168:
	.dbline 3310
; 	   else
; 	   	  volume1R = 0;
	clr R2
	sts _volume1R,R2
L1169:
	.dbline 3312
; 	
; 	   if ((mix_channelsA_Rdata & 0x04) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,2
	rjmp L1170
	.dbline 3313
; 	   	  volume2R = mix_gainA_R[1];
	lds R2,_mix_gainA_R+1
	sts _volume2R,R2
	xjmp L1171
L1170:
	.dbline 3315
; 	   else
; 	   	  volume2R = 0;
	clr R2
	sts _volume2R,R2
L1171:
	.dbline 3317
; 	
; 	   if ((mix_channelsA_Rdata & 0x10) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,4
	rjmp L1173
	.dbline 3318
; 	   	  volume3R = mix_gainA_R[2];
	lds R2,_mix_gainA_R+2
	sts _volume3R,R2
	xjmp L1174
L1173:
	.dbline 3320
; 	   else
; 	   	  volume3R = 0;
	clr R2
	sts _volume3R,R2
L1174:
	.dbline 3322
; 	   
; 	   if ((mix_channelsA_Rdata & 0x40) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,6
	rjmp L1176
	.dbline 3323
; 	   	  volume4R = mix_gainA_R[3];
	lds R2,_mix_gainA_R+3
	sts _volume4R,R2
	xjmp L1177
L1176:
	.dbline 3325
; 	   else
; 	   	  volume4R = 0;
	clr R2
	sts _volume4R,R2
L1177:
	.dbline 3327
; 	   
; 	   if ((mix_channelsA_Rdata & 0x01) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,0
	rjmp L1179
	.dbline 3328
; 	   	  volume5R = mix_gainA_R[4];
	lds R2,_mix_gainA_R+4
	sts _volume5R,R2
	xjmp L1180
L1179:
	.dbline 3330
; 	   else
; 	   	  volume5R = 0;
	clr R2
	sts _volume5R,R2
L1180:
	.dbline 3332
; 	   
; 	   if ((mix_channelsA_Rdata & 0x08) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,3
	rjmp L1182
	.dbline 3333
; 	   	  volume6R = mix_gainA_R[5];
	lds R2,_mix_gainA_R+5
	sts _volume6R,R2
	xjmp L1183
L1182:
	.dbline 3335
; 	   else
; 	   	  volume6R = 0;
	clr R2
	sts _volume6R,R2
L1183:
	.dbline 3337
; 	   
; 	   if ((mix_channelsA_Rdata & 0x20) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,5
	rjmp L1185
	.dbline 3338
; 	   	  volume7R = mix_gainA_R[6];
	lds R2,_mix_gainA_R+6
	sts _volume7R,R2
	xjmp L1186
L1185:
	.dbline 3340
; 	   else
; 	   	  volume7R = 0;
	clr R2
	sts _volume7R,R2
L1186:
	.dbline 3342
; 	   
; 	   if ((mix_channelsA_Rdata & 0x80) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,7
	rjmp L1188
	.dbline 3343
; 	   	  volume8R = mix_gainA_R[7];
	lds R2,_mix_gainA_R+7
	sts _volume8R,R2
	xjmp L1189
L1188:
	.dbline 3345
; 	   else
; 	   	  volume8R = 0;
	clr R2
	sts _volume8R,R2
L1189:
	.dbline 3347
; 	   
; 	   volume9R = 0;
	clr R2
	sts _volume9R,R2
	.dbline 3348
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3350
; 	   
; 	   monitor_individual_channels = NO;
	sts _monitor_individual_channels,R2
	.dbline 3351
; 	   }
	xjmp L1142
L1143:
	.dbline 3353
; 	
; 	else if ((mode == MODE4) && (input == NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1191
	lds R24,_input
	cpi R24,52
	brne L1191
	.dbline 3353
	.dbline 3354
; 	   mode_select = MODE4;
	ldi R24,4
	sts _mode_select,R24
	.dbline 3355
; 	   mode2volume = volume_level;
	lds R2,_volume_level
	sts _mode2volume,R2
	.dbline 3357
; 	   
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3358
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3359
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3360
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3361
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3362
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3363
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3364
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3365
; 	   volume9L = volume_level;
	lds R2,_volume_level
	sts _volume9L,R2
	.dbline 3366
; 	   volume10L = 0;
	clr R2
	sts _volume10L,R2
	.dbline 3368
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3369
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3370
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3371
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3372
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3373
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3374
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3375
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3376
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3377
; 	   volume10R = volume_level;
	lds R2,_volume_level
	sts _volume10R,R2
	.dbline 3379
; 	
; 	   monitor_individual_channels = NO;
	clr R2
	sts _monitor_individual_channels,R2
	.dbline 3380
; 	   }
	xjmp L1142
L1191:
	.dbline 3382
; 	
; 	else if ((mode == MODE5) && (input_type < SET2_ANALOG) && (input == NO1)){
	lds R24,_mode
	cpi R24,5
	brne L1193
	lds R24,_input_type
	cpi R24,15
	brsh L1193
	lds R24,_input
	cpi R24,49
	brne L1193
	.dbline 3382
	.dbline 3383
; 	   mode2volume = volume_level;
	lds R2,_volume_level
	sts _mode2volume,R2
	.dbline 3385
; 	   
; 	   volume1L = volume_level;
	sts _volume1L,R2
	.dbline 3386
; 	   volume2L = 0;
	clr R2
	sts _volume2L,R2
	.dbline 3387
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3388
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3389
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3390
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3391
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3392
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3393
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3394
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3396
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3397
; 	   volume2R = volume_level;
	lds R2,_volume_level
	sts _volume2R,R2
	.dbline 3398
; 	   volume3R = 0;
	clr R2
	sts _volume3R,R2
	.dbline 3399
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3400
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3401
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3402
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3403
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3404
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3405
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3407
; 	
; 	   monitor_individual_channels = NO;
	sts _monitor_individual_channels,R2
	.dbline 3408
; 	   }
	xjmp L1142
L1193:
	.dbline 3410
; 	
; 	else if ((mode == MODE5) && (input_type < SET2_ANALOG) && (input == NO2)){
	lds R24,_mode
	cpi R24,5
	brne L1195
	lds R24,_input_type
	cpi R24,15
	brsh L1195
	lds R24,_input
	cpi R24,50
	brne L1195
	.dbline 3410
	.dbline 3411
; 	   mode2volume = volume_level;
	lds R2,_volume_level
	sts _mode2volume,R2
	.dbline 3413
; 	   
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3414
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3415
; 	   volume3L = volume_level;
	lds R2,_volume_level
	sts _volume3L,R2
	.dbline 3416
; 	   volume4L = 0;
	clr R2
	sts _volume4L,R2
	.dbline 3417
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3418
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3419
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3420
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3421
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3422
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3424
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3425
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3426
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3427
; 	   volume4R = volume_level;
	lds R2,_volume_level
	sts _volume4R,R2
	.dbline 3428
; 	   volume5R = 0;
	clr R2
	sts _volume5R,R2
	.dbline 3429
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3430
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3431
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3432
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3433
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3435
; 	
; 	   monitor_individual_channels = NO;
	sts _monitor_individual_channels,R2
	.dbline 3436
; 	   }
	xjmp L1142
L1195:
	.dbline 3438
; 	
; 	else if ((mode == MODE5) && (input_type < SET2_ANALOG) && (input == NO3)){
	lds R24,_mode
	cpi R24,5
	brne L1197
	lds R24,_input_type
	cpi R24,15
	brsh L1197
	lds R24,_input
	cpi R24,51
	brne L1197
	.dbline 3438
	.dbline 3439
; 	   mode2volume = volume_level;
	lds R2,_volume_level
	sts _mode2volume,R2
	.dbline 3441
; 	   
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3442
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3443
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3444
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3445
; 	   volume5L = volume_level;
	lds R2,_volume_level
	sts _volume5L,R2
	.dbline 3446
; 	   volume6L = 0;
	clr R2
	sts _volume6L,R2
	.dbline 3447
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3448
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3449
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3450
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3452
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3453
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3454
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3455
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3456
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3457
; 	   volume6R = volume_level;
	lds R2,_volume_level
	sts _volume6R,R2
	.dbline 3458
; 	   volume7R = 0;
	clr R2
	sts _volume7R,R2
	.dbline 3459
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3460
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3461
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3463
; 	
; 	   monitor_individual_channels = NO;
	sts _monitor_individual_channels,R2
	.dbline 3464
; 	   }
	xjmp L1142
L1197:
	.dbline 3466
; 	
; 	else if ((mode == MODE5) && (input_type < SET2_ANALOG) && (input == NO4)){
	lds R24,_mode
	cpi R24,5
	brne L1199
	lds R24,_input_type
	cpi R24,15
	brsh L1199
	lds R24,_input
	cpi R24,52
	brne L1199
	.dbline 3466
	.dbline 3467
; 	   mode2volume = volume_level;
	lds R2,_volume_level
	sts _mode2volume,R2
	.dbline 3469
; 	   
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3470
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3471
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3472
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3473
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3474
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3475
; 	   volume7L = volume_level;
	lds R2,_volume_level
	sts _volume7L,R2
	.dbline 3476
; 	   volume8L = 0;
	clr R2
	sts _volume8L,R2
	.dbline 3477
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3478
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3480
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3481
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3482
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3483
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3484
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3485
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3486
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3487
; 	   volume8R = volume_level;
	lds R2,_volume_level
	sts _volume8R,R2
	.dbline 3488
; 	   volume9R = 0;
	clr R2
	sts _volume9R,R2
	.dbline 3489
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3491
; 	
; 	   monitor_individual_channels = NO;
	sts _monitor_individual_channels,R2
	.dbline 3492
; 	   }
	xjmp L1142
L1199:
	.dbline 3494
; 	      
; 	else{
	.dbline 3495
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3496
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3497
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3498
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3499
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3500
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3501
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3502
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3503
; 	   volume9L = volume_level;
	lds R2,_volume_level
	sts _volume9L,R2
	.dbline 3504
; 	   volume10L = 0;
	clr R2
	sts _volume10L,R2
	.dbline 3506
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3507
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3508
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3509
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3510
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3511
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3512
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3513
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3514
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3515
; 	   volume10R = volume_level;
	lds R2,_volume_level
	sts _volume10R,R2
	.dbline 3517
; 	
; 	   monitor_individual_channels = NO;
	clr R2
	sts _monitor_individual_channels,R2
	.dbline 3518
; 	   }
	.dbline 3519
; 	}
	xjmp L1142
L1141:
	.dbline 3521
; 	
;   else if (audio_monitor == chA){
	lds R24,_audio_monitor
	cpi R24,65
	breq X34
	xjmp L1201
X34:
	.dbline 3521
	.dbline 3522
;   	if ((mode == MODE1) || (mode == MODE4) || (mode == MODE5))
	lds R24,_mode
	cpi R24,1
	breq L1206
	cpi R24,4
	breq L1206
	cpi R24,5
	brne L1203
L1206:
	.dbline 3523
; 	   monitor_individual_channels = YES;  // MONITOR INDIVIDUAL CHANNELS FROM PRESETS 
	ldi R24,1
	sts _monitor_individual_channels,R24
L1203:
	.dbline 3526
; 	   							   	 	   // THROUGH MONITOR OUTS. TURN OFF AES OUTS
; 										   
;  	if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	breq X35
	xjmp L1207
X35:
	.dbline 3526
	.dbline 3527
; 	   if ((mode == MODE4) && (input != NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1209
	lds R24,_input
	cpi R24,52
	breq L1209
	.dbline 3527
	.dbline 3528
; 	   	  if ((mix_channelsA_Ldata & 0x02) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,1
	rjmp L1211
	.dbline 3529
; 	   	  	 volume1L = mix_gainA[0];
	lds R2,_mix_gainA
	sts _volume1L,R2
	xjmp L1212
L1211:
	.dbline 3531
; 	   	  else
; 	   	  	 volume1L = 0;
	clr R2
	sts _volume1L,R2
L1212:
	.dbline 3533
; 	
; 	   	  if ((mix_channelsA_Rdata & 0x04) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,2
	rjmp L1213
	.dbline 3534
; 	   	     volume2R = mix_gainA_R[1];
	lds R2,_mix_gainA_R+1
	sts _volume2R,R2
	xjmp L1210
L1213:
	.dbline 3536
; 	      else
; 	   	  	 volume2R = 0;
	clr R2
	sts _volume2R,R2
	.dbline 3537
; 		  }
	xjmp L1210
L1209:
	.dbline 3539
; 	   
; 	   else if ((mode == MODE4) && (input == NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1216
	lds R24,_input
	cpi R24,52
	brne L1216
	.dbline 3539
	.dbline 3540
; 	   	  volume1L = ext_volume_level;
	lds R2,_ext_volume_level
	sts _volume1L,R2
	.dbline 3541
; 	   	  volume2R = ext_volume_level;
	sts _volume2R,R2
	.dbline 3542
; 	      }
	xjmp L1217
L1216:
	.dbline 3544
; 		  
; 	   else{
	.dbline 3545
; 	   	  volume1L = volume_level;
	lds R2,_volume_level
	sts _volume1L,R2
	.dbline 3546
; 	   	  volume2R = volume_level;
	sts _volume2R,R2
	.dbline 3547
; 	      }
L1217:
L1210:
	.dbline 3549
; 	   
; 	   volume2L = 0;
	clr R2
	sts _volume2L,R2
	.dbline 3550
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3551
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3552
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3553
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3554
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3555
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3556
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3557
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3559
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3560
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3561
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3562
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3563
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3564
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3565
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3566
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3567
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3568
; 	   }
	xjmp L1202
L1207:
	.dbline 3570
; 	
; 	else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X36
	xjmp L1218
X36:
	.dbline 3570
	.dbline 3571
; 	   if ((mode == MODE4) && (input != NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1220
	lds R24,_input
	cpi R24,52
	breq L1220
	.dbline 3571
	.dbline 3572
; 	   	  if ((mix_channelsA_Ldata & 0x02) != 0){
	lds R2,_mix_channelsA_Ldata
	sbrs R2,1
	rjmp L1222
	.dbline 3572
	.dbline 3573
; 	   	  	 volume1L = mix_gainA[0];
	lds R2,_mix_gainA
	sts _volume1L,R2
	.dbline 3574
; 			 volume1R = mix_gainA[0];
	sts _volume1R,R2
	.dbline 3575
; 			 }
	xjmp L1223
L1222:
	.dbline 3576
; 	   	  else{
	.dbline 3577
; 	   	  	 volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3578
; 			 volume1R = 0;
	sts _volume1R,R2
	.dbline 3579
; 			 }
L1223:
	.dbline 3581
; 			 
; 	   	  if ((mix_channelsA_Rdata & 0x04) != 0){
	lds R2,_mix_channelsA_Rdata
	sbrs R2,2
	rjmp L1224
	.dbline 3581
	.dbline 3582
; 	   	     volume2R = mix_gainA_R[1];
	lds R2,_mix_gainA_R+1
	sts _volume2R,R2
	.dbline 3583
; 			 volume2L = mix_gainA_R[1];
	sts _volume2L,R2
	.dbline 3584
; 			 }
	xjmp L1221
L1224:
	.dbline 3585
; 	      else{
	.dbline 3586
; 	   	  	 volume2R = 0;
	clr R2
	sts _volume2R,R2
	.dbline 3587
; 			 volume2L = 0;
	sts _volume2L,R2
	.dbline 3588
; 			 }
	.dbline 3589
; 		  }
	xjmp L1221
L1220:
	.dbline 3591
; 	   
; 	   else if ((mode == MODE4) && (input == NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1228
	lds R24,_input
	cpi R24,52
	brne L1228
	.dbline 3591
	.dbline 3592
; 	   	  if (ext_volume_level < 6){
	lds R24,_ext_volume_level
	cpi R24,6
	brsh L1230
	.dbline 3592
	.dbline 3593
; 	   	  	 volume1L = ext_volume_level;
	mov R2,R24
	sts _volume1L,R2
	.dbline 3594
; 	   	  	 volume2L = ext_volume_level;
	sts _volume2L,R2
	.dbline 3595
; 		  	 }
	xjmp L1231
L1230:
	.dbline 3596
; 	   	  else{
	.dbline 3597
; 	   	  	 volume1L = ext_volume_level - 6;
	lds R24,_ext_volume_level
	subi R24,6
	sts _volume1L,R24
	.dbline 3598
; 	   	  	 volume2L = ext_volume_level - 6;
	lds R24,_ext_volume_level
	subi R24,6
	sts _volume2L,R24
	.dbline 3599
; 		  	 }
L1231:
	.dbline 3601
; 	      
; 		  if (ext_volume_level < 6){
	lds R24,_ext_volume_level
	cpi R24,6
	brsh L1232
	.dbline 3601
	.dbline 3602
; 	   	  	 volume1R = ext_volume_level;
	mov R2,R24
	sts _volume1R,R2
	.dbline 3603
; 	   	  	 volume2R = ext_volume_level;
	sts _volume2R,R2
	.dbline 3604
; 		  	 }
	xjmp L1229
L1232:
	.dbline 3606
; 	   
; 	      else{
	.dbline 3607
; 	   	  	 volume1R = ext_volume_level - 6;
	lds R24,_ext_volume_level
	subi R24,6
	sts _volume1R,R24
	.dbline 3608
; 	   	  	 volume2R = ext_volume_level - 6;
	lds R24,_ext_volume_level
	subi R24,6
	sts _volume2R,R24
	.dbline 3609
; 		  	 }
	.dbline 3610
; 		  }
	xjmp L1229
L1228:
	.dbline 3612
; 		
; 	   else{
	.dbline 3613
; 	   	  if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L1234
	.dbline 3613
	.dbline 3614
; 	   	  	 volume1L = volume_level;
	mov R2,R24
	sts _volume1L,R2
	.dbline 3615
; 	   	  	 volume2L = volume_level;
	sts _volume2L,R2
	.dbline 3616
; 		  	 }
	xjmp L1235
L1234:
	.dbline 3617
; 	   	  else{
	.dbline 3618
; 	   	  	 volume1L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume1L,R24
	.dbline 3619
; 	   	  	 volume2L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume2L,R24
	.dbline 3620
; 		  	 }
L1235:
	.dbline 3622
; 	      
; 		  if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L1236
	.dbline 3622
	.dbline 3623
; 	   	  	 volume1R = volume_level;
	mov R2,R24
	sts _volume1R,R2
	.dbline 3624
; 	   	  	 volume2R = volume_level;
	sts _volume2R,R2
	.dbline 3625
; 		  	 }
	xjmp L1237
L1236:
	.dbline 3627
; 	   
; 	      else{
	.dbline 3628
; 	   	  	 volume1R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume1R,R24
	.dbline 3629
; 	   	  	 volume2R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume2R,R24
	.dbline 3630
; 		  	 }
L1237:
	.dbline 3631
; 		}
L1229:
L1221:
	.dbline 3633
; 		  
; 	   volume3L = 0;
	clr R2
	sts _volume3L,R2
	.dbline 3634
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3635
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3636
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3637
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3638
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3639
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3640
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3642
; 	     
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3643
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3644
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3645
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3646
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3647
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3648
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3649
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3650
; 	   }
	xjmp L1202
L1218:
	.dbline 3652
; 	
; 	else if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	breq X37
	xjmp L1238
X37:
	.dbline 3652
	.dbline 3653
; 	   if ((mode == MODE4) && (input != NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1240
	lds R24,_input
	cpi R24,52
	breq L1240
	.dbline 3653
	.dbline 3654
; 	   	  if ((mix_channelsA_Ldata & 0x02) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,1
	rjmp L1242
	.dbline 3655
; 	   	  	 volume1L = mix_gainA[0];
	lds R2,_mix_gainA
	sts _volume1L,R2
	xjmp L1243
L1242:
	.dbline 3657
; 	   	  else
; 	   	  	 volume1L = 0;
	clr R2
	sts _volume1L,R2
L1243:
	.dbline 3659
; 	
; 	   	  if ((mix_channelsA_Rdata & 0x04) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,2
	rjmp L1244
	.dbline 3660
; 	   	  	 volume1R = mix_gainA_R[1];
	lds R2,_mix_gainA_R+1
	sts _volume1R,R2
	xjmp L1241
L1244:
	.dbline 3662
; 	      else
; 	   	  	 volume1R = 0;
	clr R2
	sts _volume1R,R2
	.dbline 3663
; 	   }
	xjmp L1241
L1240:
	.dbline 3665
; 	   
; 	   else if ((mode == MODE4) && (input == NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1247
	lds R24,_input
	cpi R24,52
	brne L1247
	.dbline 3665
	.dbline 3666
; 	     volume1L = ext_volume_level;
	lds R2,_ext_volume_level
	sts _volume1L,R2
	.dbline 3667
; 	   	 volume1R = ext_volume_level;
	sts _volume1R,R2
	.dbline 3668
; 	   	 }
	xjmp L1248
L1247:
	.dbline 3669
; 	   else{
	.dbline 3670
; 	     volume1L = volume_level;
	lds R2,_volume_level
	sts _volume1L,R2
	.dbline 3671
; 	   	 volume1R = volume_level;
	sts _volume1R,R2
	.dbline 3672
; 	   	 }
L1248:
L1241:
	.dbline 3674
; 		 
; 	   volume2L = 0;
	clr R2
	sts _volume2L,R2
	.dbline 3675
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3676
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3677
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3678
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3679
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3680
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3681
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3682
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3684
; 	
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3685
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3686
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3687
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3688
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3689
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3690
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3691
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3692
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3693
; 	   }
	xjmp L1202
L1238:
	.dbline 3694
; 	else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	breq X38
	xjmp L1202
X38:
	.dbline 3694
	.dbline 3695
; 	   if ((mode == MODE4) && (input != NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1251
	lds R24,_input
	cpi R24,52
	breq L1251
	.dbline 3695
	.dbline 3696
; 	   	  if ((mix_channelsA_Ldata & 0x02) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,1
	rjmp L1253
	.dbline 3697
; 	   	  	 volume2L = mix_gainA[0];
	lds R2,_mix_gainA
	sts _volume2L,R2
	xjmp L1254
L1253:
	.dbline 3699
; 	   	  else
; 	   	  	 volume2L = 0;
	clr R2
	sts _volume2L,R2
L1254:
	.dbline 3701
; 	
; 	   	  if ((mix_channelsA_Rdata & 0x04) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,2
	rjmp L1255
	.dbline 3702
; 	   	  	 volume2R = mix_gainA_R[1];
	lds R2,_mix_gainA_R+1
	sts _volume2R,R2
	xjmp L1252
L1255:
	.dbline 3704
; 	      else
; 	   	  	 volume2R = 0;
	clr R2
	sts _volume2R,R2
	.dbline 3705
; 		}
	xjmp L1252
L1251:
	.dbline 3707
; 	   
; 	   else if ((mode == MODE4) && (input == NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1258
	lds R24,_input
	cpi R24,52
	brne L1258
	.dbline 3707
	.dbline 3708
; 	      volume2L = ext_volume_level;
	lds R2,_ext_volume_level
	sts _volume2L,R2
	.dbline 3709
; 	      volume2R = ext_volume_level;
	sts _volume2R,R2
	.dbline 3710
; 	      }
	xjmp L1259
L1258:
	.dbline 3711
; 	   else{
	.dbline 3712
; 	   	  volume2L = volume_level;
	lds R2,_volume_level
	sts _volume2L,R2
	.dbline 3713
; 	      volume2R = volume_level;
	sts _volume2R,R2
	.dbline 3714
; 	      }
L1259:
L1252:
	.dbline 3716
; 	   
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3717
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3718
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3719
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3720
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3721
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3722
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3723
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3724
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3726
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3727
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3728
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3729
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3730
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3731
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3732
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3733
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3734
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3735
; 	   }
	.dbline 3736
; 	 }
	xjmp L1202
L1201:
	.dbline 3738
; 	
;   else if (audio_monitor == chB){
	lds R24,_audio_monitor
	cpi R24,66
	breq X39
	xjmp L1260
X39:
	.dbline 3738
	.dbline 3739
;  	if ((mode == MODE1) || (mode == MODE4) || (mode == MODE5))
	lds R24,_mode
	cpi R24,1
	breq L1265
	cpi R24,4
	breq L1265
	cpi R24,5
	brne L1262
L1265:
	.dbline 3740
; 	   monitor_individual_channels = YES;  // MONITOR INDIVIDUAL CHANNELS FROM PRESETS 
	ldi R24,1
	sts _monitor_individual_channels,R24
L1262:
	.dbline 3743
; 	   							   	 	   // THROUGH MONITOR OUTS. TURN OFF AES OUTS
; 	
; 	if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	breq X40
	xjmp L1266
X40:
	.dbline 3743
	.dbline 3744
; 	   if ((mode == MODE4) && (input != NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1268
	lds R24,_input
	cpi R24,52
	breq L1268
	.dbline 3744
	.dbline 3745
; 	   	  if ((mix_channelsA_Ldata & 0x10) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,4
	rjmp L1270
	.dbline 3746
; 	   	  	 volume3L = mix_gainA[2];
	lds R2,_mix_gainA+2
	sts _volume3L,R2
	xjmp L1271
L1270:
	.dbline 3748
; 	   	  else
; 	   	  	 volume3L = 0;
	clr R2
	sts _volume3L,R2
L1271:
	.dbline 3750
; 	
; 	   	  if ((mix_channelsA_Rdata & 0x40) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,6
	rjmp L1273
	.dbline 3751
; 	   	     volume4R = mix_gainA_R[3];
	lds R2,_mix_gainA_R+3
	sts _volume4R,R2
	xjmp L1269
L1273:
	.dbline 3753
; 	      else
; 	   	  	 volume4R = 0;
	clr R2
	sts _volume4R,R2
	.dbline 3754
; 		  }
	xjmp L1269
L1268:
	.dbline 3755
; 	   else if ((mode == MODE4) && (input == NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1276
	lds R24,_input
	cpi R24,52
	brne L1276
	.dbline 3755
	.dbline 3756
; 	     volume3L = ext_volume_level;
	lds R2,_ext_volume_level
	sts _volume3L,R2
	.dbline 3757
; 	     volume4R = ext_volume_level;
	sts _volume4R,R2
	.dbline 3758
; 	     }
	xjmp L1277
L1276:
	.dbline 3759
; 	   else{
	.dbline 3760
; 	     volume3L = volume_level;
	lds R2,_volume_level
	sts _volume3L,R2
	.dbline 3761
; 	     volume4R = volume_level;
	sts _volume4R,R2
	.dbline 3762
; 	     }
L1277:
L1269:
	.dbline 3764
; 		 
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3765
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3766
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3767
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3768
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3769
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3770
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3771
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3772
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3774
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3775
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3776
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3777
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3778
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3779
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3780
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3781
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3782
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3783
; 	   }
	xjmp L1261
L1266:
	.dbline 3784
; 	else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X41
	xjmp L1278
X41:
	.dbline 3784
	.dbline 3785
; 	   if ((mode == MODE4) && (input != NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1280
	lds R24,_input
	cpi R24,52
	breq L1280
	.dbline 3785
	.dbline 3786
; 	   	  if ((mix_channelsA_Ldata & 0x10) != 0){
	lds R2,_mix_channelsA_Ldata
	sbrs R2,4
	rjmp L1282
	.dbline 3786
	.dbline 3787
; 	   	  	 volume3L = mix_gainA[2];
	lds R2,_mix_gainA+2
	sts _volume3L,R2
	.dbline 3788
; 			 volume3R = mix_gainA[2];
	sts _volume3R,R2
	.dbline 3789
; 			 }
	xjmp L1283
L1282:
	.dbline 3790
; 	   	  else{
	.dbline 3791
; 	   	  	 volume3L = 0;
	clr R2
	sts _volume3L,R2
	.dbline 3792
; 			 volume3R = 0;
	sts _volume3R,R2
	.dbline 3793
; 			 }
L1283:
	.dbline 3795
; 			 
; 	   	  if ((mix_channelsA_Rdata & 0x40) != 0){
	lds R2,_mix_channelsA_Rdata
	sbrs R2,6
	rjmp L1286
	.dbline 3795
	.dbline 3796
; 	   	     volume4R = mix_gainA_R[3];
	lds R2,_mix_gainA_R+3
	sts _volume4R,R2
	.dbline 3797
; 			 volume4L = mix_gainA_R[3];
	sts _volume4L,R2
	.dbline 3798
; 			 }
	xjmp L1281
L1286:
	.dbline 3799
; 	      else{
	.dbline 3800
; 	   	  	 volume4R = 0;
	clr R2
	sts _volume4R,R2
	.dbline 3801
; 			 volume4L = 0;
	sts _volume4L,R2
	.dbline 3802
; 			 }
	.dbline 3803
; 		  }
	xjmp L1281
L1280:
	.dbline 3805
; 	   
; 	   else if ((mode == MODE4) && (input == NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1290
	lds R24,_input
	cpi R24,52
	brne L1290
	.dbline 3805
	.dbline 3806
; 	     if (ext_volume_level < 6){
	lds R24,_ext_volume_level
	cpi R24,6
	brsh L1292
	.dbline 3806
	.dbline 3807
; 	   	  	volume3L = ext_volume_level;
	mov R2,R24
	sts _volume3L,R2
	.dbline 3808
; 	   	  	volume4L = ext_volume_level;
	sts _volume4L,R2
	.dbline 3809
; 		  	}
	xjmp L1293
L1292:
	.dbline 3810
; 	     else{
	.dbline 3811
; 	   	  	volume3L = ext_volume_level - 6;
	lds R24,_ext_volume_level
	subi R24,6
	sts _volume3L,R24
	.dbline 3812
; 	   	  	volume4L = ext_volume_level - 6;
	lds R24,_ext_volume_level
	subi R24,6
	sts _volume4L,R24
	.dbline 3813
; 		  	}       
L1293:
	.dbline 3814
; 	     if (ext_volume_level < 6){
	lds R24,_ext_volume_level
	cpi R24,6
	brsh L1294
	.dbline 3814
	.dbline 3815
; 	   	    volume3R = ext_volume_level;
	mov R2,R24
	sts _volume3R,R2
	.dbline 3816
; 	   	  	volume4R = ext_volume_level;
	sts _volume4R,R2
	.dbline 3817
; 		  	}
	xjmp L1291
L1294:
	.dbline 3818
; 	     else{
	.dbline 3819
; 	   	    volume3R = ext_volume_level - 6;
	lds R24,_ext_volume_level
	subi R24,6
	sts _volume3R,R24
	.dbline 3820
; 	   	  	volume4R = ext_volume_level - 6;
	lds R24,_ext_volume_level
	subi R24,6
	sts _volume4R,R24
	.dbline 3821
; 		  	}
	.dbline 3822
; 	     }
	xjmp L1291
L1290:
	.dbline 3823
; 	   else{
	.dbline 3824
; 	     if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L1296
	.dbline 3824
	.dbline 3825
; 	   	  volume3L = volume_level;
	mov R2,R24
	sts _volume3L,R2
	.dbline 3826
; 	   	  volume4L = volume_level;
	sts _volume4L,R2
	.dbline 3827
; 		  }
	xjmp L1297
L1296:
	.dbline 3828
; 	   else{
	.dbline 3829
; 	   	  volume3L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume3L,R24
	.dbline 3830
; 	   	  volume4L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume4L,R24
	.dbline 3831
; 		  }       
L1297:
	.dbline 3832
; 	   if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L1298
	.dbline 3832
	.dbline 3833
; 	   	  volume3R = volume_level;
	mov R2,R24
	sts _volume3R,R2
	.dbline 3834
; 	   	  volume4R = volume_level;
	sts _volume4R,R2
	.dbline 3835
; 		  }
	xjmp L1299
L1298:
	.dbline 3836
; 	   else{
	.dbline 3837
; 	   	  volume3R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume3R,R24
	.dbline 3838
; 	   	  volume4R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume4R,R24
	.dbline 3839
; 		  }
L1299:
	.dbline 3840
; 	   }
L1291:
L1281:
	.dbline 3842
; 	   
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3843
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3844
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3845
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3846
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3847
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3848
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3849
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3851
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3852
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3853
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3854
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3855
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3856
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3857
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3858
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3859
; 	   }
	xjmp L1261
L1278:
	.dbline 3860
; 	else if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	breq X42
	xjmp L1300
X42:
	.dbline 3860
	.dbline 3861
; 	   if ((mode == MODE4) && (input != NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1302
	lds R24,_input
	cpi R24,52
	breq L1302
	.dbline 3861
	.dbline 3862
; 	   	  if ((mix_channelsA_Ldata & 0x10) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,4
	rjmp L1304
	.dbline 3863
; 	   	  	 volume3L = mix_gainA[2];
	lds R2,_mix_gainA+2
	sts _volume3L,R2
	xjmp L1305
L1304:
	.dbline 3865
; 	   	  else
; 	   	  	 volume3L = 0;
	clr R2
	sts _volume3L,R2
L1305:
	.dbline 3867
; 	
; 	   	  if ((mix_channelsA_Rdata & 0x40) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,6
	rjmp L1307
	.dbline 3868
; 	   	  	 volume3R = mix_gainA_R[3];
	lds R2,_mix_gainA_R+3
	sts _volume3R,R2
	xjmp L1303
L1307:
	.dbline 3870
; 	      else
; 	   	  	 volume3R = 0;
	clr R2
	sts _volume3R,R2
	.dbline 3871
; 	   }
	xjmp L1303
L1302:
	.dbline 3872
; 	   else if ((mode == MODE4) && (input == NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1310
	lds R24,_input
	cpi R24,52
	brne L1310
	.dbline 3872
	.dbline 3873
; 	     volume3L = ext_volume_level;
	lds R2,_ext_volume_level
	sts _volume3L,R2
	.dbline 3874
; 	     volume3R = ext_volume_level;
	sts _volume3R,R2
	.dbline 3875
; 	     }
	xjmp L1311
L1310:
	.dbline 3876
; 	   else{
	.dbline 3877
; 	     volume3L = volume_level;
	lds R2,_volume_level
	sts _volume3L,R2
	.dbline 3878
; 	     volume3R = volume_level;
	sts _volume3R,R2
	.dbline 3879
; 	     }
L1311:
L1303:
	.dbline 3881
; 		 
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3882
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3883
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3884
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3885
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3886
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3887
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3888
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3889
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3891
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3892
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3893
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3894
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3895
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3896
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3897
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3898
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3899
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3900
; 	   }
	xjmp L1261
L1300:
	.dbline 3901
; 	else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	breq X43
	xjmp L1261
X43:
	.dbline 3901
	.dbline 3902
; 	   if ((mode == MODE4) && (input != NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1314
	lds R24,_input
	cpi R24,52
	breq L1314
	.dbline 3902
	.dbline 3903
; 	   	  if ((mix_channelsA_Ldata & 0x10) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,4
	rjmp L1316
	.dbline 3904
; 	   	  	 volume4L = mix_gainA[2];
	lds R2,_mix_gainA+2
	sts _volume4L,R2
	xjmp L1317
L1316:
	.dbline 3906
; 	   	  else
; 	   	  	 volume4L = 0;
	clr R2
	sts _volume4L,R2
L1317:
	.dbline 3908
; 	
; 	   	  if ((mix_channelsA_Rdata & 0x40) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,6
	rjmp L1319
	.dbline 3909
; 	   	  	 volume4R = mix_gainA_R[3];
	lds R2,_mix_gainA_R+3
	sts _volume4R,R2
	xjmp L1315
L1319:
	.dbline 3911
; 	      else
; 	   	  	 volume4R = 0;
	clr R2
	sts _volume4R,R2
	.dbline 3912
; 		}
	xjmp L1315
L1314:
	.dbline 3913
; 		else if ((mode == MODE4) && (input == NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1322
	lds R24,_input
	cpi R24,52
	brne L1322
	.dbline 3913
	.dbline 3914
; 	      volume4L = ext_volume_level;
	lds R2,_ext_volume_level
	sts _volume4L,R2
	.dbline 3915
; 	      volume4R = ext_volume_level;
	sts _volume4R,R2
	.dbline 3916
; 	      }
	xjmp L1323
L1322:
	.dbline 3917
; 		else{
	.dbline 3918
; 		  volume4L = volume_level;
	lds R2,_volume_level
	sts _volume4L,R2
	.dbline 3919
; 	      volume4R = volume_level;
	sts _volume4R,R2
	.dbline 3920
; 	      }
L1323:
L1315:
	.dbline 3922
; 		  
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3923
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3924
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3925
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3926
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3927
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3928
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3929
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3930
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3932
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3933
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3934
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3935
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3936
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3937
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3938
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3939
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3940
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3941
; 	   }
	.dbline 3942
; 	}
	xjmp L1261
L1260:
	.dbline 3943
;   else if (audio_monitor == chC){
	lds R24,_audio_monitor
	cpi R24,67
	breq X44
	xjmp L1324
X44:
	.dbline 3943
	.dbline 3944
;  	if ((mode == MODE1) || (mode == MODE4) || (mode == MODE5))
	lds R24,_mode
	cpi R24,1
	breq L1329
	cpi R24,4
	breq L1329
	cpi R24,5
	brne L1326
L1329:
	.dbline 3945
; 	   monitor_individual_channels = YES;  // MONITOR INDIVIDUAL CHANNELS FROM PRESETS 
	ldi R24,1
	sts _monitor_individual_channels,R24
L1326:
	.dbline 3948
; 	   							   	 	   // THROUGH MONITOR OUTS. TURN OFF AES OUTS
; 	
; 	if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	breq X45
	xjmp L1330
X45:
	.dbline 3948
	.dbline 3949
; 	   if ((mode == MODE4) && (input != NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1332
	lds R24,_input
	cpi R24,52
	breq L1332
	.dbline 3949
	.dbline 3950
; 	   	  if ((mix_channelsA_Ldata & 0x01) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,0
	rjmp L1334
	.dbline 3951
; 	   	  	 volume5L = mix_gainA[4];
	lds R2,_mix_gainA+4
	sts _volume5L,R2
	xjmp L1335
L1334:
	.dbline 3953
; 	   	  else
; 	   	  	 volume5L = 0;
	clr R2
	sts _volume5L,R2
L1335:
	.dbline 3955
; 	
; 	   	  if ((mix_channelsA_Rdata & 0x08) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,3
	rjmp L1337
	.dbline 3956
; 	   	     volume6R = mix_gainA_R[5];
	lds R2,_mix_gainA_R+5
	sts _volume6R,R2
	xjmp L1333
L1337:
	.dbline 3958
; 	      else
; 	   	  	 volume6R = 0;
	clr R2
	sts _volume6R,R2
	.dbline 3959
; 		  }
	xjmp L1333
L1332:
	.dbline 3960
; 	   else if ((mode == MODE4) && (input == NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1340
	lds R24,_input
	cpi R24,52
	brne L1340
	.dbline 3960
	.dbline 3961
; 	      volume5L = ext_volume_level;
	lds R2,_ext_volume_level
	sts _volume5L,R2
	.dbline 3962
; 	      volume6R = ext_volume_level;
	sts _volume6R,R2
	.dbline 3963
; 	      }
	xjmp L1341
L1340:
	.dbline 3964
; 	   else{
	.dbline 3965
; 	   	  volume5L = volume_level;
	lds R2,_volume_level
	sts _volume5L,R2
	.dbline 3966
; 	      volume6R = volume_level;
	sts _volume6R,R2
	.dbline 3967
; 	      }
L1341:
L1333:
	.dbline 3969
; 		  
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3970
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3971
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3972
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3973
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3974
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3975
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3976
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3977
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3979
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3980
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3981
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3982
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3983
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3984
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3985
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3986
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3987
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3988
; 	   }
	xjmp L1325
L1330:
	.dbline 3989
; 	else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X46
	xjmp L1342
X46:
	.dbline 3989
	.dbline 3990
; 	   if ((mode == MODE4) && (input != NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1344
	lds R24,_input
	cpi R24,52
	breq L1344
	.dbline 3990
	.dbline 3991
; 	   	  if ((mix_channelsA_Ldata & 0x01) != 0){
	lds R2,_mix_channelsA_Ldata
	sbrs R2,0
	rjmp L1346
	.dbline 3991
	.dbline 3992
; 	   	  	 volume5L = mix_gainA[2];
	lds R2,_mix_gainA+2
	sts _volume5L,R2
	.dbline 3993
; 			 volume6R = mix_gainA[2];
	sts _volume6R,R2
	.dbline 3994
; 			 }
	xjmp L1347
L1346:
	.dbline 3995
; 	   	  else{
	.dbline 3996
; 	   	  	 volume5L = 0;
	clr R2
	sts _volume5L,R2
	.dbline 3997
; 			 volume6R = 0;
	sts _volume6R,R2
	.dbline 3998
; 			 }
L1347:
	.dbline 4000
; 			 
; 	   	  if ((mix_channelsA_Rdata & 0x08) != 0){
	lds R2,_mix_channelsA_Rdata
	sbrs R2,3
	rjmp L1350
	.dbline 4000
	.dbline 4001
; 	   	     volume5R = mix_gainA_R[3];
	lds R2,_mix_gainA_R+3
	sts _volume5R,R2
	.dbline 4002
; 			 volume6L = mix_gainA_R[3];
	sts _volume6L,R2
	.dbline 4003
; 			 }
	xjmp L1345
L1350:
	.dbline 4004
; 	      else{
	.dbline 4005
; 	   	  	 volume5R = 0;
	clr R2
	sts _volume5R,R2
	.dbline 4006
; 			 volume6L = 0;
	sts _volume6L,R2
	.dbline 4007
; 			 }
	.dbline 4008
; 		  }
	xjmp L1345
L1344:
	.dbline 4009
; 	   else if ((mode == MODE4) && (input == NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1354
	lds R24,_input
	cpi R24,52
	brne L1354
	.dbline 4009
	.dbline 4010
; 	     if (ext_volume_level < 6){
	lds R24,_ext_volume_level
	cpi R24,6
	brsh L1356
	.dbline 4010
	.dbline 4011
; 	   	    volume5L = ext_volume_level;
	mov R2,R24
	sts _volume5L,R2
	.dbline 4012
; 	   	  	volume6L = ext_volume_level;
	sts _volume6L,R2
	.dbline 4013
; 		  	}
	xjmp L1357
L1356:
	.dbline 4014
; 	     else{
	.dbline 4015
; 	   	    volume5L = ext_volume_level - 6;
	lds R24,_ext_volume_level
	subi R24,6
	sts _volume5L,R24
	.dbline 4016
; 	   	  	volume6L = ext_volume_level - 6;
	lds R24,_ext_volume_level
	subi R24,6
	sts _volume6L,R24
	.dbline 4017
; 		  	}
L1357:
	.dbline 4018
; 	     if (ext_volume_level < 6){
	lds R24,_ext_volume_level
	cpi R24,6
	brsh L1358
	.dbline 4018
	.dbline 4019
; 	   	    volume5R = ext_volume_level;
	mov R2,R24
	sts _volume5R,R2
	.dbline 4020
; 	   	  	volume6R = ext_volume_level;
	sts _volume6R,R2
	.dbline 4021
; 		  	}
	xjmp L1355
L1358:
	.dbline 4022
; 	     else{
	.dbline 4023
; 	        volume5R = ext_volume_level - 6;
	lds R24,_ext_volume_level
	subi R24,6
	sts _volume5R,R24
	.dbline 4024
; 	   	  	volume6R = ext_volume_level - 6;
	lds R24,_ext_volume_level
	subi R24,6
	sts _volume6R,R24
	.dbline 4025
; 		    }
	.dbline 4026
; 	     }
	xjmp L1355
L1354:
	.dbline 4028
; 		 
; 	   else{
	.dbline 4029
; 	     if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L1360
	.dbline 4029
	.dbline 4030
; 	   	    volume5L = volume_level;
	mov R2,R24
	sts _volume5L,R2
	.dbline 4031
; 	   	  	volume6L = volume_level;
	sts _volume6L,R2
	.dbline 4032
; 		  	}
	xjmp L1361
L1360:
	.dbline 4033
; 	     else{
	.dbline 4034
; 	   	    volume5L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume5L,R24
	.dbline 4035
; 	   	  	volume6L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume6L,R24
	.dbline 4036
; 		  	}
L1361:
	.dbline 4037
; 	     if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L1362
	.dbline 4037
	.dbline 4038
; 	   	    volume5R = volume_level;
	mov R2,R24
	sts _volume5R,R2
	.dbline 4039
; 	   	  	volume6R = volume_level;
	sts _volume6R,R2
	.dbline 4040
; 		  	}
	xjmp L1363
L1362:
	.dbline 4041
; 	     else{
	.dbline 4042
; 	        volume5R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume5R,R24
	.dbline 4043
; 	   	  	volume6R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume6R,R24
	.dbline 4044
; 		    }
L1363:
	.dbline 4045
; 	     }
L1355:
L1345:
	.dbline 4047
; 		 
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 4048
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 4049
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 4050
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 4051
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 4052
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 4053
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 4054
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 4056
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 4057
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 4058
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 4059
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 4060
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 4061
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 4062
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 4063
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 4064
; 	   }
	xjmp L1325
L1342:
	.dbline 4065
; 	else if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	breq X47
	xjmp L1364
X47:
	.dbline 4065
	.dbline 4066
; 	   if ((mode == MODE4) && (input != NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1366
	lds R24,_input
	cpi R24,52
	breq L1366
	.dbline 4066
	.dbline 4067
; 	   	  if ((mix_channelsA_Ldata & 0x01) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,0
	rjmp L1368
	.dbline 4068
; 	   	  	 volume5L = mix_gainA[4];
	lds R2,_mix_gainA+4
	sts _volume5L,R2
	xjmp L1369
L1368:
	.dbline 4070
; 	   	  else
; 	   	  	 volume5L = 0;
	clr R2
	sts _volume5L,R2
L1369:
	.dbline 4072
; 	
; 	   	  if ((mix_channelsA_Rdata & 0x08) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,3
	rjmp L1371
	.dbline 4073
; 	   	  	 volume5R = mix_gainA_R[5];
	lds R2,_mix_gainA_R+5
	sts _volume5R,R2
	xjmp L1367
L1371:
	.dbline 4075
; 	      else
; 	   	  	 volume5R = 0;
	clr R2
	sts _volume5R,R2
	.dbline 4076
; 	   }
	xjmp L1367
L1366:
	.dbline 4077
; 	   else if ((mode == MODE4) && (input == NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1374
	lds R24,_input
	cpi R24,52
	brne L1374
	.dbline 4077
	.dbline 4078
; 	     volume5L = ext_volume_level;
	lds R2,_ext_volume_level
	sts _volume5L,R2
	.dbline 4079
; 	     volume5R = ext_volume_level;
	sts _volume5R,R2
	.dbline 4080
; 	   	 }
	xjmp L1375
L1374:
	.dbline 4081
; 	   else{
	.dbline 4082
; 	     volume5L = volume_level;
	lds R2,_volume_level
	sts _volume5L,R2
	.dbline 4083
; 	     volume5R = volume_level;
	sts _volume5R,R2
	.dbline 4084
; 	   	 }
L1375:
L1367:
	.dbline 4086
; 		 
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 4087
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 4088
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 4089
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 4090
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 4091
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 4092
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 4093
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 4094
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 4096
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 4097
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 4098
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 4099
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 4100
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 4101
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 4102
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 4103
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 4104
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 4105
; 	   }
	xjmp L1325
L1364:
	.dbline 4106
; 	else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	breq X48
	xjmp L1325
X48:
	.dbline 4106
	.dbline 4107
; 	   if ((mode == MODE4) && (input != NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1378
	lds R24,_input
	cpi R24,52
	breq L1378
	.dbline 4107
	.dbline 4108
; 	   	  if ((mix_channelsA_Ldata & 0x01) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,0
	rjmp L1380
	.dbline 4109
; 	   	  	 volume6L = mix_gainA[4];
	lds R2,_mix_gainA+4
	sts _volume6L,R2
	xjmp L1381
L1380:
	.dbline 4111
; 	   	  else
; 	   	  	 volume6L = 0;
	clr R2
	sts _volume6L,R2
L1381:
	.dbline 4113
; 	
; 	   	  if ((mix_channelsA_Rdata & 0x08) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,3
	rjmp L1383
	.dbline 4114
; 	   	  	 volume6R = mix_gainA_R[5];
	lds R2,_mix_gainA_R+5
	sts _volume6R,R2
	xjmp L1379
L1383:
	.dbline 4116
; 	      else
; 	   	  	 volume6R = 0;
	clr R2
	sts _volume6R,R2
	.dbline 4117
; 		}
	xjmp L1379
L1378:
	.dbline 4118
; 	   else if ((mode == MODE4) && (input == NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1386
	lds R24,_input
	cpi R24,52
	brne L1386
	.dbline 4118
	.dbline 4119
; 	     volume6L = ext_volume_level;
	lds R2,_ext_volume_level
	sts _volume6L,R2
	.dbline 4120
; 	     volume6R = ext_volume_level;
	sts _volume6R,R2
	.dbline 4121
; 	   	 }
	xjmp L1387
L1386:
	.dbline 4122
; 	   else{
	.dbline 4123
; 	     volume6L = volume_level;
	lds R2,_volume_level
	sts _volume6L,R2
	.dbline 4124
; 	     volume6R = volume_level;
	sts _volume6R,R2
	.dbline 4125
; 	   	 }
L1387:
L1379:
	.dbline 4127
; 		 
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 4128
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 4129
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 4130
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 4131
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 4132
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 4133
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 4134
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 4135
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 4137
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 4138
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 4139
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 4140
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 4141
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 4142
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 4143
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 4144
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 4145
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 4146
; 	   }
	.dbline 4147
;     }
	xjmp L1325
L1324:
	.dbline 4148
;   else if (audio_monitor == chD){
	lds R24,_audio_monitor
	cpi R24,68
	breq X49
	xjmp L1388
X49:
	.dbline 4148
	.dbline 4149
;  	if ((mode == MODE1) || (mode == MODE4) || (mode == MODE5))
	lds R24,_mode
	cpi R24,1
	breq L1393
	cpi R24,4
	breq L1393
	cpi R24,5
	brne L1390
L1393:
	.dbline 4150
; 	   monitor_individual_channels = YES;  // MONITOR INDIVIDUAL CHANNELS FROM PRESETS 
	ldi R24,1
	sts _monitor_individual_channels,R24
L1390:
	.dbline 4153
; 	   							   	 	   // THROUGH MONITOR OUTS. TURN OFF AES OUTS
; 	
; 	if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L1394
	.dbline 4153
	.dbline 4154
; 	   if ((mode == MODE4) && (input == NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1396
	lds R24,_input
	cpi R24,52
	brne L1396
	.dbline 4154
	.dbline 4155
; 	     volume7L = ext_volume_level;
	lds R2,_ext_volume_level
	sts _volume7L,R2
	.dbline 4156
; 	     volume8R = ext_volume_level;
	sts _volume8R,R2
	.dbline 4157
; 	     }
	xjmp L1397
L1396:
	.dbline 4158
; 	   else{
	.dbline 4159
; 	     volume7L = volume_level;
	lds R2,_volume_level
	sts _volume7L,R2
	.dbline 4160
; 	     volume8R = volume_level;
	sts _volume8R,R2
	.dbline 4161
; 	   	 }
L1397:
	.dbline 4163
; 		 
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 4164
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 4165
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 4166
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 4167
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 4168
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 4169
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 4170
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 4171
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 4173
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 4174
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 4175
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 4176
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 4177
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 4178
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 4179
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 4180
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 4181
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 4182
; 	   }
	xjmp L1395
L1394:
	.dbline 4183
; 	else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X50
	xjmp L1398
X50:
	.dbline 4183
	.dbline 4184
; 	   if ((mode == MODE4) && (input == NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1400
	lds R24,_input
	cpi R24,52
	brne L1400
	.dbline 4184
	.dbline 4185
; 	     if (ext_volume_level < 6){
	lds R24,_ext_volume_level
	cpi R24,6
	brsh L1402
	.dbline 4185
	.dbline 4186
; 	   	  	volume7L = ext_volume_level;
	mov R2,R24
	sts _volume7L,R2
	.dbline 4187
; 	   	  	volume8L = ext_volume_level;
	sts _volume8L,R2
	.dbline 4188
; 		  	}
	xjmp L1403
L1402:
	.dbline 4189
; 	     else{
	.dbline 4190
; 	   	    volume7L = ext_volume_level - 6;
	lds R24,_ext_volume_level
	subi R24,6
	sts _volume7L,R24
	.dbline 4191
; 	   	  	volume8L = ext_volume_level - 6;
	lds R24,_ext_volume_level
	subi R24,6
	sts _volume8L,R24
	.dbline 4192
; 		    }
L1403:
	.dbline 4193
; 	     if (ext_volume_level < 6){
	lds R24,_ext_volume_level
	cpi R24,6
	brsh L1404
	.dbline 4193
	.dbline 4194
; 	   	  	volume7R = ext_volume_level;
	mov R2,R24
	sts _volume7R,R2
	.dbline 4195
; 	   	  	volume8R = ext_volume_level;
	sts _volume8R,R2
	.dbline 4196
; 		  	}
	xjmp L1401
L1404:
	.dbline 4197
; 	     else{
	.dbline 4198
; 	   	  	volume7R = ext_volume_level - 6;
	lds R24,_ext_volume_level
	subi R24,6
	sts _volume7R,R24
	.dbline 4199
; 	   	  	volume8R = ext_volume_level - 6;
	lds R24,_ext_volume_level
	subi R24,6
	sts _volume8R,R24
	.dbline 4200
; 		  	}
	.dbline 4201
; 		 }
	xjmp L1401
L1400:
	.dbline 4202
; 	   else{
	.dbline 4203
; 	      if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L1406
	.dbline 4203
	.dbline 4204
; 	   	  	 volume7L = volume_level;
	mov R2,R24
	sts _volume7L,R2
	.dbline 4205
; 	   	  	 volume8L = volume_level;
	sts _volume8L,R2
	.dbline 4206
; 		  	 }
	xjmp L1407
L1406:
	.dbline 4207
; 	      else{
	.dbline 4208
; 	   	     volume7L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume7L,R24
	.dbline 4209
; 	   	  	 volume8L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume8L,R24
	.dbline 4210
; 		  	 }
L1407:
	.dbline 4211
; 	      if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L1408
	.dbline 4211
	.dbline 4212
; 	   	     volume7R = volume_level;
	mov R2,R24
	sts _volume7R,R2
	.dbline 4213
; 	   	     volume8R = volume_level;
	sts _volume8R,R2
	.dbline 4214
; 		  	 }
	xjmp L1409
L1408:
	.dbline 4215
; 	      else{
	.dbline 4216
; 	   	  	 volume7R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume7R,R24
	.dbline 4217
; 	   	  	 volume8R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume8R,R24
	.dbline 4218
; 		  	 }
L1409:
	.dbline 4219
; 		  }
L1401:
	.dbline 4221
; 	   
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 4222
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 4223
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 4224
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 4225
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 4226
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 4227
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 4228
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 4230
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 4231
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 4232
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 4233
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 4234
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 4235
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 4236
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 4237
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 4238
; 	   }
	xjmp L1399
L1398:
	.dbline 4239
; 	else if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L1410
	.dbline 4239
	.dbline 4240
; 	   if ((mode == MODE4) && (input == NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1412
	lds R24,_input
	cpi R24,52
	brne L1412
	.dbline 4240
	.dbline 4241
; 	   	  volume7L = ext_volume_level;
	lds R2,_ext_volume_level
	sts _volume7L,R2
	.dbline 4242
; 	      volume7R = ext_volume_level;
	sts _volume7R,R2
	.dbline 4243
; 	   	  }
	xjmp L1413
L1412:
	.dbline 4244
; 	  else{
	.dbline 4245
; 	      volume7L = volume_level;
	lds R2,_volume_level
	sts _volume7L,R2
	.dbline 4246
; 	      volume7R = volume_level;
	sts _volume7R,R2
	.dbline 4247
; 	   	  }
L1413:
	.dbline 4249
; 		  	  
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 4250
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 4251
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 4252
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 4253
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 4254
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 4255
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 4256
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 4257
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 4259
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 4260
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 4261
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 4262
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 4263
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 4264
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 4265
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 4266
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 4267
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 4268
; 	   }
	xjmp L1411
L1410:
	.dbline 4269
; 	else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L1414
	.dbline 4269
	.dbline 4270
; 	   if ((mode == MODE4) && (input == NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1416
	lds R24,_input
	cpi R24,52
	brne L1416
	.dbline 4270
	.dbline 4271
; 	     volume8L = ext_volume_level;
	lds R2,_ext_volume_level
	sts _volume8L,R2
	.dbline 4272
; 	     volume8R = ext_volume_level;
	sts _volume8R,R2
	.dbline 4273
; 	   	 }
	xjmp L1417
L1416:
	.dbline 4274
; 	   else{
	.dbline 4275
; 	   	 volume8L = volume_level;
	lds R2,_volume_level
	sts _volume8L,R2
	.dbline 4276
; 	     volume8R = volume_level;
	sts _volume8R,R2
	.dbline 4277
; 	   	 }
L1417:
	.dbline 4279
; 		 
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 4280
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 4281
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 4282
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 4283
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 4284
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 4285
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 4286
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 4287
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 4289
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 4290
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 4291
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 4292
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 4293
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 4294
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 4295
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 4296
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 4297
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 4298
; 	   }
L1414:
L1411:
L1399:
L1395:
	.dbline 4299
; 	 }
L1388:
L1325:
L1261:
L1202:
L1142:
	.dbline 4300
;   }
L938:
	.dbline 4303
; 
;  // calibration setup
;  CALIBRATION_SETUP();
	xcall _CALIBRATION_SETUP
	.dbline 4306
;  
;  // input selector for CAT552
;  if (mode == MODE3){
	lds R24,_mode
	cpi R24,3
	brne L1418
	.dbline 4306
	.dbline 4308
;  	//if (input == NO1)				 
;  		 altera_audio_input = 0x01;
	ldi R24,1
	sts _altera_audio_input,R24
	.dbline 4315
;  	/*else if (input == NO2)
;   		 altera_audio_input = 0x02;
;  	else if (input == NO3)
;  		 altera_audio_input = 0x04;
;  	else if (input == NO4)
;  		 altera_audio_input = 0x08;*/
; 	}
	xjmp L1419
L1418:
	.dbline 4317
	lds R24,_mode
	cpi R24,1
	breq L1422
	cpi R24,5
	brne L1420
	ldi R24,14
	lds R2,_input_type
	cp R24,R2
	brsh L1420
L1422:
	.dbline 4317
;  
;  else if ((mode == MODE1) || ((mode == MODE5) && (input_type > SET1_SDI34))){
	.dbline 4318
;  	if (input == NO1)				 
	lds R24,_input
	cpi R24,49
	brne L1423
	.dbline 4319
;  	   altera_audio_input = 0x01;
	ldi R24,1
	sts _altera_audio_input,R24
	xjmp L1421
L1423:
	.dbline 4320
;  	else if (input == NO2)
	lds R24,_input
	cpi R24,50
	brne L1425
	.dbline 4321
;   	   altera_audio_input = 0x02;
	ldi R24,2
	sts _altera_audio_input,R24
	xjmp L1421
L1425:
	.dbline 4322
;  	else if (input == NO3)
	lds R24,_input
	cpi R24,51
	brne L1427
	.dbline 4323
;  	   altera_audio_input = 0x04;
	ldi R24,4
	sts _altera_audio_input,R24
	xjmp L1421
L1427:
	.dbline 4324
;  	else if (input == NO4)
	lds R24,_input
	cpi R24,52
	brne L1421
	.dbline 4325
;  	   altera_audio_input = 0x08;
	ldi R24,8
	sts _altera_audio_input,R24
	.dbline 4326
; 	}
	xjmp L1421
L1420:
	.dbline 4328
	lds R24,_mode
	cpi R24,2
	breq L1433
	cpi R24,5
	brne L1431
	lds R24,_input_type
	cpi R24,15
	brsh L1431
L1433:
	.dbline 4328
;  
;  else if ((mode == MODE2) || ((mode == MODE5) && (input_type < SET2_ANALOG))){
	.dbline 4329
;  	altera_audio_input = 0;
	clr R2
	sts _altera_audio_input,R2
	.dbline 4338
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
	.dbline 4339
; 	}
	xjmp L1432
L1431:
	.dbline 4341
;   
;   else if (mode == MODE4){
	lds R24,_mode
	cpi R24,4
	brne L1434
	.dbline 4341
	.dbline 4342
; 	mode4_flag |= BIT2;
	lds R24,_mode4_flag
	ori R24,4
	sts _mode4_flag,R24
	.dbline 4343
; 	if (input == NO4){
	lds R24,_input
	cpi R24,52
	brne L1436
	.dbline 4343
	.dbline 4344
;  	   altera_audio_input = 0x08;
	ldi R24,8
	sts _altera_audio_input,R24
	.dbline 4345
; 	   mode4_non_input4_select &= ~BIT3;
	lds R24,_mode4_non_input4_select
	andi R24,247
	sts _mode4_non_input4_select,R24
	.dbline 4346
; 	   }
	xjmp L1437
L1436:
	.dbline 4347
; 	else{
	.dbline 4348
; 	   mode4_non_input4_select |= BIT3;
	lds R24,_mode4_non_input4_select
	ori R24,8
	sts _mode4_non_input4_select,R24
	.dbline 4349
; 	   altera_audio_input = 0;
	clr R2
	sts _altera_audio_input,R2
	.dbline 4350
; 	   RAW_bitstream_format = 255;
	ldi R24,255
	sts _RAW_bitstream_format,R24
	.dbline 4351
; 	   }
L1437:
	.dbline 4352
; 	}
L1434:
L1432:
L1421:
L1419:
	.dbline 4355
; 	
;  // SRC bypass mode
;  if (mode == MODE3){
	lds R24,_mode
	cpi R24,3
	brne L1438
	.dbline 4355
	.dbline 4356
;  	bypass4 = 0;
	clr R2
	sts _bypass4,R2
	.dbline 4357
; 	bypass3 = 0;
	sts _bypass3,R2
	.dbline 4358
; 	bypass2 = 0;
	sts _bypass2,R2
	.dbline 4359
; 	bypass1 = 0x10;
	ldi R24,16
	sts _bypass1,R24
	.dbline 4360
; 	}
	xjmp L1439
L1438:
	.dbline 4362
	lds R24,_mode
	cpi R24,2
	breq L1442
	cpi R24,5
	brne L1440
	lds R24,_input_type
	cpi R24,15
	brsh L1440
L1442:
	.dbline 4362
;  
;  else if ((mode == MODE2) || ((mode == MODE5) && (input_type < SET2_ANALOG))){
	.dbline 4363
;  	bypass4 = 0;
	clr R2
	sts _bypass4,R2
	.dbline 4364
; 	bypass3 = 0;
	sts _bypass3,R2
	.dbline 4365
; 	bypass2 = 0;
	sts _bypass2,R2
	.dbline 4366
; 	bypass1 = 0;
	sts _bypass1,R2
	.dbline 4367
; 	}
	xjmp L1441
L1440:
	.dbline 4369
	lds R24,_mode
	cpi R24,1
	breq L1445
	cpi R24,5
	brne L1443
	ldi R24,14
	lds R2,_input_type
	cp R24,R2
	brsh L1443
L1445:
	.dbline 4369
;  
;  else if ((mode == MODE1) || ((mode == MODE5) && (input_type > SET1_SDI34))){
	.dbline 4370
;  	bypass4 = 0x80;
	ldi R24,128
	sts _bypass4,R24
	.dbline 4371
; 	bypass3 = 0x40;
	ldi R24,64
	sts _bypass3,R24
	.dbline 4372
; 	bypass2 = 0x20;
	ldi R24,32
	sts _bypass2,R24
	.dbline 4373
; 	bypass1 = 0x10;
	ldi R24,16
	sts _bypass1,R24
	.dbline 4374
; 	}
	xjmp L1444
L1443:
	.dbline 4376
;  
;  else if (mode == MODE4){
	lds R24,_mode
	cpi R24,4
	brne L1446
	.dbline 4376
	.dbline 4377
;  	bypass4 = 0x80;
	ldi R24,128
	sts _bypass4,R24
	.dbline 4378
; 	bypass3 = 0;
	clr R2
	sts _bypass3,R2
	.dbline 4379
; 	bypass2 = 0;
	sts _bypass2,R2
	.dbline 4380
; 	bypass1 = 0;
	sts _bypass1,R2
	.dbline 4381
; 	}
L1446:
L1444:
L1441:
L1439:
	.dbline 4384
; 	
;  // reference selector
;  if ((reference != INTERNAL) && (ref_lock_status == LOCKED))
	lds R2,_reference
	tst R2
	breq L1448
	lds R24,_ref_lock_status
	cpi R24,1
	brne L1448
	.dbline 4385
;     altera_reference_input = RMCK5;		// RMCK = 101
	ldi R24,4
	sts _altera_reference_input,R24
	xjmp L1449
L1448:
	.dbline 4387
;  else
;  	altera_reference_input = RMCK6;		// RMCK = 110
	ldi R24,5
	sts _altera_reference_input,R24
L1449:
	.dbline 4390
; 
; // monitor output selector, either L/R output or Speaker output
;  if (monitor_output == SPEAKER)
	lds R24,_monitor_output
	cpi R24,1
	brne L1450
	.dbline 4391
;  	monitor_select = 0x80;		// allow presets speaker selects to be routed to monitor outputs
	ldi R24,128
	sts _monitor_select,R24
	xjmp L1451
L1450:
	.dbline 4393
;  else
;  	monitor_select = 0;
	clr R2
	sts _monitor_select,R2
L1451:
	.dbline 4395
;  
;  if (mode == MODE1)
	lds R24,_mode
	cpi R24,1
	brne L1452
	.dbline 4396
;  	monitor_select = 0;			// do not allow for the speaker outputs from aes1
	clr R2
	sts _monitor_select,R2
L1452:
	.dbline 4398
; 
;  if (mode == MODE2)
	lds R24,_mode
	cpi R24,2
	brne L1454
	.dbline 4399
;  	monitor_select = 0;			// do not allow for the speaker outputs from aes1
	clr R2
	sts _monitor_select,R2
L1454:
	.dbline 4401
; 
;  if (mode == MODE4)
	lds R24,_mode
	cpi R24,4
	brne L1456
	.dbline 4402
;  	monitor_select = 0;			// do not allow for the speaker outputs from aes1
	clr R2
	sts _monitor_select,R2
L1456:
	.dbline 4404
; 
;  if (mode == MODE5)
	lds R24,_mode
	cpi R24,5
	brne L1458
	.dbline 4405
;  	monitor_select = 0;
	clr R2
	sts _monitor_select,R2
L1458:
	.dbline 4410
; 		  	
;  // Pro Logic enabled
;  // in build 2 check if previously in pro logic if not reset 552
;  // when initially in prologic
;  if ((mode == MODE5) && (input_type > SET2_SDI34)){
	lds R24,_mode
	cpi R24,5
	brne L1460
	ldi R24,19
	lds R2,_input_type
	cp R24,R2
	brsh L1460
	.dbline 4410
	.dbline 4411
;  	  PLE = 0;
	clr R2
	sts _PLE,R2
	.dbline 4412
; 	  if (pPLEenable == YES){
	lds R24,_pPLEenable
	cpi R24,1
	brne L1462
	.dbline 4412
	.dbline 4413
; 	   	 PORTE &= ~0x04;	  // reset the DOLBY card
	cbi 0x3,2
	.dbline 4414
; 	   	 wait_us(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_us
	.dbline 4415
; 	   	 PORTE |= 0x04;
	sbi 0x3,2
	.dbline 4416
; 	   	 }
L1462:
	.dbline 4417
; 	  pPLEenable = NO;
	clr R2
	sts _pPLEenable,R2
	.dbline 4419
; 
; 	  monitor_select = 0;			// do not allow for the speaker outputs from aes1
	sts _monitor_select,R2
	.dbline 4420
; 	  }
	xjmp L1461
L1460:
	.dbline 4422
; 
;  else if (PLEenable == YES){  //disable Pro Logic
	lds R24,_PLEenable
	cpi R24,1
	brne L1464
	.dbline 4422
	.dbline 4423
;  	PLE = 0x08;
	ldi R24,8
	sts _PLE,R24
	.dbline 4429
; //	if (pPLEenable == NO){
; //	   PORTE &= ~0x04;	  // reset the DOLBY card
; //	   wait_us(500);
; //	   PORTE |= 0x04;
; //	   }
; 	pPLEenable = YES;
	ldi R24,1
	sts _pPLEenable,R24
	.dbline 4430
; 	}
	xjmp L1465
L1464:
	.dbline 4431
;  else{		   	 	 	  //enabled Pro Logic
	.dbline 4432
;  	PLE = 0;
	clr R2
	sts _PLE,R2
	.dbline 4433
; 	if (pPLEenable == YES){
	lds R24,_pPLEenable
	cpi R24,1
	brne L1466
	.dbline 4433
	.dbline 4434
; 	   PORTE &= ~0x04;	  // reset the DOLBY card
	cbi 0x3,2
	.dbline 4435
; 	   wait_us(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_us
	.dbline 4436
; 	   PORTE |= 0x04;
	sbi 0x3,2
	.dbline 4437
; 	   }
L1466:
	.dbline 4439
; 	
;     monitor_select = 0;			// do not allow for the speaker outputs from aes1
	clr R2
	sts _monitor_select,R2
	.dbline 4441
; 	
; 	pPLEenable = NO;
	sts _pPLEenable,R2
	.dbline 4442
; 	}
L1465:
L1461:
	.dbline 4449
;  
;  // Speaker on or off (in build 2 now becomes monitoring ON/OFF)
;  //if (speaker == OFF)
;  	//speakerON = 0;
;  //else
;  	//speakerON = 0x10;
;  if (monitor == OFF)
	lds R2,_monitor
	tst R2
	brne L1468
	.dbline 4450
;  	monitorON = 0;
	clr R2
	sts _monitorON,R2
	xjmp L1469
L1468:
	.dbline 4452
;  else
;  	monitorON = 0x10;
	ldi R24,16
	sts _monitorON,R24
L1469:
	.dbline 4455
; 	
;  // Speaker on or off
;  if (speaker_enabled == NO)
	lds R2,_speaker_enabled
	tst R2
	brne L1470
	.dbline 4456
;  	mute_speaker_flag |= BIT4;
	lds R24,_mute_speaker_flag
	ori R24,16
	sts _mute_speaker_flag,R24
	xjmp L1471
L1470:
	.dbline 4458
;  else
;     mute_speaker_flag &= ~BIT4;
	lds R24,_mute_speaker_flag
	andi R24,239
	sts _mute_speaker_flag,R24
L1471:
	.dbline 4461
; 	
;  // Outputs variable or fixed
;  if (output == FIXED){
	lds R24,_output
	cpi R24,1
	brne L1472
	.dbline 4461
	.dbline 4462
;  	output1 = FIXED_OUTPUT_GAIN;
	ldi R24,61
	sts _output1,R24
	.dbline 4463
; 	output2 = FIXED_OUTPUT_GAIN;
	sts _output2,R24
	.dbline 4464
; 	output3 = FIXED_OUTPUT_GAIN;
	sts _output3,R24
	.dbline 4465
; 	output4 = FIXED_OUTPUT_GAIN;
	sts _output4,R24
	.dbline 4466
; 	}
	xjmp L1473
L1472:
	.dbline 4467
;  else if (output == VARIABLE){
	lds R2,_output
	tst R2
	brne L1474
	.dbline 4467
	.dbline 4468
;  	if (mode != MODE4){
	lds R24,_mode
	cpi R24,4
	breq L1476
	.dbline 4468
	.dbline 4469
; 	   output1 = volume_level;
	lds R2,_volume_level
	sts _output1,R2
	.dbline 4470
;  	   output2 = volume_level;
	sts _output2,R2
	.dbline 4471
;  	   output3 = volume_level;
	sts _output3,R2
	.dbline 4472
;  	   output4 = volume_level;
	sts _output4,R2
	.dbline 4473
; 	   }
	xjmp L1477
L1476:
	.dbline 4474
; 	else{
	.dbline 4475
; 	   output1 = ext_volume_level;
	lds R2,_ext_volume_level
	sts _output1,R2
	.dbline 4476
;  	   output2 = ext_volume_level;
	sts _output2,R2
	.dbline 4477
;  	   output3 = ext_volume_level;
	sts _output3,R2
	.dbline 4478
;  	   output4 = ext_volume_level;
	sts _output4,R2
	.dbline 4479
; 	   }
L1477:
	.dbline 4480
;  	}
L1474:
L1473:
	.dbline 4483
;  
;  // Voice Over enabled
;  if (mode == MODE3){
	lds R24,_mode
	cpi R24,3
	brne L1478
	.dbline 4483
	.dbline 4484
;   	if (voiceover == YES){
	lds R24,_voiceover
	cpi R24,1
	brne L1480
	.dbline 4484
	.dbline 4486
;  	   //VoiceoverEnable = FIXED_OUTPUT_GAIN;
; 	   VoiceoverEnable = output1;
	lds R2,_output1
	sts _VoiceoverEnable,R2
	.dbline 4487
; 	   swap = 0x80;
	ldi R24,128
	sts _swap,R24
	.dbline 4489
; 	   //DimEnable = FIXED_DIM_GAIN;			//-20 right now
; 	   DimEnable = dim;			
	lds R2,_dim
	sts _DimEnable,R2
	.dbline 4490
; 	   }
	xjmp L1479
L1480:
	.dbline 4491
;  	else{		   				//voiceover disable
	.dbline 4492
;  	   VoiceoverEnable = 0;
	clr R2
	sts _VoiceoverEnable,R2
	.dbline 4493
; 	   swap = 0x80;
	ldi R24,128
	sts _swap,R24
	.dbline 4494
; 	   DimEnable = UNITY_DIM_GAIN;
	ldi R24,61
	sts _DimEnable,R24
	.dbline 4495
; 	   }
	.dbline 4496
; 	}
	xjmp L1479
L1478:
	.dbline 4497
;  else{ 			   				//voiceover disable
	.dbline 4498
;  	VoiceoverEnable = 0;
	clr R2
	sts _VoiceoverEnable,R2
	.dbline 4499
; 	swap = 0;
	sts _swap,R2
	.dbline 4500
; 	DimEnable = UNITY_DIM_GAIN;
	ldi R24,61
	sts _DimEnable,R24
	.dbline 4501
; 	}
L1479:
	.dbline 4504
; 	  
;  // dialnorm enabled
;  if (dialnorm_enabled == YES)
	lds R24,_dialnorm_enabled
	cpi R24,1
	brne L1482
	.dbline 4505
;  	dialnorm_settings = (0xFF) & (BIT5);
	ldi R24,32
	sts _dialnorm_settings,R24
	xjmp L1483
L1482:
	.dbline 4507
;  else
;  	 dialnorm_settings = (0xFF) & (BIT7 & BIT6 & BIT5);
	clr R2
	sts _dialnorm_settings,R2
L1483:
	.dbline 4510
	lds R24,_mode
	cpi R24,1
	breq L1486
	cpi R24,5
	breq X51
	xjmp L1484
X51:
	ldi R24,14
	lds R2,_input_type
	cp R24,R2
	brlo X52
	xjmp L1484
X52:
L1486:
	.dbline 4510
; 	 			
;  // source type selector for AES inputs
;  if ((mode == MODE1) || ((mode == MODE5) && (input_type > SET1_SDI34))){
	.dbline 4511
;  	CS8416_write4(0x01,0x14); // send to address 1
	ldi R18,20
	ldi R16,1
	xcall _CS8416_write4
	.dbline 4512
; 	if (monitor_individual_channels == YES){
	lds R24,_monitor_individual_channels
	cpi R24,1
	brne L1487
	.dbline 4512
	.dbline 4513
; 	   monitor_select = 0x80;	// allow presets speaker selects to be routed to monitor outputs
	ldi R24,128
	sts _monitor_select,R24
	.dbline 4514
; 	   output1 = 0;
	clr R2
	sts _output1,R2
	.dbline 4515
;  	   output2 = 0;
	sts _output2,R2
	.dbline 4516
;  	   output3 = 0;
	sts _output3,R2
	.dbline 4517
;  	   output4 = 0;
	sts _output4,R2
	.dbline 4518
;  	   }
L1487:
	.dbline 4519
	lds R24,_input_type
	cpi R24,1
	breq L1492
	cpi R24,16
	breq L1492
	cpi R24,21
	brne L1489
L1492:
	.dbline 4519
; 	if ((input_type == AES75) || (input_type == SET2_AES75) || (input_type == SET3_AES75)){
	.dbline 4520
;  	   altera_aes4_input = 0x0E;
	ldi R24,14
	sts _altera_aes4_input,R24
	.dbline 4521
; 	   altera_aes3_input_MSB = 0x01;
	ldi R24,1
	sts _altera_aes3_input_MSB,R24
	.dbline 4522
; 	   altera_aes3_input_LSB = 0x80;
	ldi R24,128
	sts _altera_aes3_input_LSB,R24
	.dbline 4523
; 	   altera_aes2_input = 0x28;
	ldi R24,40
	sts _altera_aes2_input,R24
	.dbline 4524
; 	   altera_aes1_input = 0x04;
	ldi R24,4
	sts _altera_aes1_input,R24
	.dbline 4525
; 	   demuxselect = 0;
	clr R2
	sts _demuxselect,R2
	.dbline 4526
; 	   demux12select = 0;
	sts _demux12select,R2
	.dbline 4527
; 	   }
	xjmp L1485
L1489:
	.dbline 4528
	lds R24,_input_type
	cpi R24,2
	breq L1496
	cpi R24,17
	breq L1496
	cpi R24,22
	brne L1493
L1496:
	.dbline 4528
;     else if ((input_type == AES110) || (input_type == SET2_AES110) || (input_type == SET3_AES110)){
	.dbline 4529
;  	   altera_aes4_input = 0x06;
	ldi R24,6
	sts _altera_aes4_input,R24
	.dbline 4530
; 	   altera_aes3_input_MSB = 0x00;
	clr R2
	sts _altera_aes3_input_MSB,R2
	.dbline 4531
; 	   altera_aes3_input_LSB = 0x80;
	ldi R24,128
	sts _altera_aes3_input_LSB,R24
	.dbline 4532
; 	   altera_aes2_input = 0x08;
	ldi R24,8
	sts _altera_aes2_input,R24
	.dbline 4533
; 	   altera_aes1_input = 0x00;
	sts _altera_aes1_input,R2
	.dbline 4534
; 	   demuxselect = 0;
	sts _demuxselect,R2
	.dbline 4535
; 	   demux12select = 0;
	sts _demux12select,R2
	.dbline 4536
; 	   }
	xjmp L1485
L1493:
	.dbline 4537
	lds R24,_input_type
	cpi R24,4
	breq L1500
	cpi R24,18
	breq L1500
	cpi R24,23
	brne L1497
L1500:
	.dbline 4537
;     else if ((input_type == SDI12) || (input_type == SET2_SDI12) || (input_type == SET3_SDI12)){
	.dbline 4538
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 4539
; 	   demux12select = 0x40;
	ldi R24,64
	sts _demux12select,R24
	.dbline 4542
; 	   //altera_audio_input = 0x01;
; 	   
; 	   if (input == NO1)				 
	lds R24,_input
	cpi R24,49
	brne L1501
	.dbline 4543
;  	   	  altera_audio_input = 0x01;
	ldi R24,1
	sts _altera_audio_input,R24
	xjmp L1485
L1501:
	.dbline 4544
;  	   else if (input == NO2)
	lds R24,_input
	cpi R24,50
	brne L1503
	.dbline 4545
;   	   		altera_audio_input = 0x02;
	ldi R24,2
	sts _altera_audio_input,R24
	xjmp L1485
L1503:
	.dbline 4546
;  	   else if (input == NO3)
	lds R24,_input
	cpi R24,51
	brne L1505
	.dbline 4547
;  	   		altera_audio_input = 0x04;
	ldi R24,4
	sts _altera_audio_input,R24
	xjmp L1485
L1505:
	.dbline 4548
;  	   else if (input == NO4)
	lds R24,_input
	cpi R24,52
	breq X53
	xjmp L1485
X53:
	.dbline 4549
;  	   		altera_audio_input = 0x08;
	ldi R24,8
	sts _altera_audio_input,R24
	.dbline 4567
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
	xjmp L1485
L1497:
	.dbline 4568
	lds R24,_input_type
	cpi R24,3
	breq L1512
	cpi R24,15
	breq L1512
	cpi R24,20
	brne L1509
L1512:
	.dbline 4568
; 	else if ((input_type == ANALOG) || (input_type == SET2_ANALOG) || (input_type == SET3_ANALOG)){
	.dbline 4569
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 4570
; 	   demux12select = 0x00;
	clr R2
	sts _demux12select,R2
	.dbline 4573
; 	   //altera_audio_input = 0x01;
; 	   
; 	   if (input == NO1)				 
	lds R24,_input
	cpi R24,49
	brne L1513
	.dbline 4574
;  	   	  altera_audio_input = 0x01;
	ldi R24,1
	sts _altera_audio_input,R24
	xjmp L1485
L1513:
	.dbline 4575
;  	   else if (input == NO2)
	lds R24,_input
	cpi R24,50
	brne L1515
	.dbline 4576
;   	   		altera_audio_input = 0x02;
	ldi R24,2
	sts _altera_audio_input,R24
	xjmp L1485
L1515:
	.dbline 4577
;  	   else if (input == NO3)
	lds R24,_input
	cpi R24,51
	brne L1517
	.dbline 4578
;  	   		altera_audio_input = 0x04;
	ldi R24,4
	sts _altera_audio_input,R24
	xjmp L1485
L1517:
	.dbline 4579
;  	   else if (input == NO4)
	lds R24,_input
	cpi R24,52
	breq X54
	xjmp L1485
X54:
	.dbline 4580
;  	   		altera_audio_input = 0x08;
	ldi R24,8
	sts _altera_audio_input,R24
	.dbline 4598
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
	xjmp L1485
L1509:
	.dbline 4599
	lds R24,_input_type
	cpi R24,5
	breq L1524
	cpi R24,19
	breq L1524
	cpi R24,24
	breq X55
	xjmp L1485
X55:
L1524:
	.dbline 4599
;     else if ((input_type == SDI34) || (input_type == SET2_SDI34) || (input_type == SET3_SDI34)){
	.dbline 4600
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 4601
; 	   demux12select = 0x40;
	ldi R24,64
	sts _demux12select,R24
	.dbline 4603
; 	   //altera_audio_input = 0x01;
; 	   if (input == NO1)				 
	lds R24,_input
	cpi R24,49
	brne L1525
	.dbline 4604
;  	   	  altera_audio_input = 0x01;
	ldi R24,1
	sts _altera_audio_input,R24
	xjmp L1485
L1525:
	.dbline 4605
;  	   else if (input == NO2)
	lds R24,_input
	cpi R24,50
	brne L1527
	.dbline 4606
;   	   		altera_audio_input = 0x02;
	ldi R24,2
	sts _altera_audio_input,R24
	xjmp L1485
L1527:
	.dbline 4607
;  	   else if (input == NO3)
	lds R24,_input
	cpi R24,51
	brne L1529
	.dbline 4608
;  	   		altera_audio_input = 0x04;
	ldi R24,4
	sts _altera_audio_input,R24
	xjmp L1485
L1529:
	.dbline 4609
;  	   else if (input == NO4)
	lds R24,_input
	cpi R24,52
	breq X56
	xjmp L1485
X56:
	.dbline 4610
;  	   		altera_audio_input = 0x08;
	ldi R24,8
	sts _altera_audio_input,R24
	.dbline 4628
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
	.dbline 4629
; 	}
	xjmp L1485
L1484:
	.dbline 4630
;   else if (mode == MODE4){
	lds R24,_mode
	cpi R24,4
	breq X57
	xjmp L1533
X57:
	.dbline 4630
	.dbline 4631
;  	if (monitor_individual_channels == YES){
	lds R24,_monitor_individual_channels
	cpi R24,1
	brne L1535
	.dbline 4631
	.dbline 4633
; 	   //monitor_select = 0x80;	// allow presets speaker selects to be routed to monitor outputs
; 	   monitor_select = 0x00;	// allow presets speaker selects to be routed to monitor outputs
	clr R2
	sts _monitor_select,R2
	.dbline 4634
; 	   output1 = ext_volume_level;
	lds R2,_ext_volume_level
	sts _output1,R2
	.dbline 4635
;  	   output2 = ext_volume_level;
	sts _output2,R2
	.dbline 4636
;  	   output3 = ext_volume_level;
	sts _output3,R2
	.dbline 4637
;  	   output4 = ext_volume_level;
	sts _output4,R2
	.dbline 4638
;  	   if (audio_monitor == chA)
	lds R24,_audio_monitor
	cpi R24,65
	brne L1537
	.dbline 4639
; 	   	  solo_selection = CH12;
	ldi R24,1
	sts _solo_selection,R24
	xjmp L1536
L1537:
	.dbline 4640
; 	   else if (audio_monitor == chB)
	lds R24,_audio_monitor
	cpi R24,66
	brne L1539
	.dbline 4641
; 	   	  solo_selection = CH34;
	ldi R24,2
	sts _solo_selection,R24
	xjmp L1536
L1539:
	.dbline 4642
; 	   else if (audio_monitor == chC)
	lds R24,_audio_monitor
	cpi R24,67
	brne L1541
	.dbline 4643
; 	   	  solo_selection = CH56;
	ldi R24,3
	sts _solo_selection,R24
	xjmp L1536
L1541:
	.dbline 4644
; 	   else if (audio_monitor == chD)
	lds R24,_audio_monitor
	cpi R24,68
	brne L1536
	.dbline 4645
; 	   	  solo_selection = CH78;
	ldi R24,1
	sts _solo_selection,R24
	.dbline 4646
; 	   }
	xjmp L1536
L1535:
	.dbline 4648
; 	else
; 	   solo_selection = ALL_ON;
	clr R2
	sts _solo_selection,R2
L1536:
	.dbline 4650
; 	   
; 	if (input_type == AES75){
	lds R24,_input_type
	cpi R24,1
	brne L1545
	.dbline 4650
	.dbline 4658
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
	.dbline 4659
; 	   altera_aes3_input_MSB = 0x01;
	ldi R24,1
	sts _altera_aes3_input_MSB,R24
	.dbline 4660
; 	   altera_aes3_input_LSB = 0x80;
	ldi R24,128
	sts _altera_aes3_input_LSB,R24
	.dbline 4661
; 	   altera_aes2_input = 0x28;
	ldi R24,40
	sts _altera_aes2_input,R24
	.dbline 4662
; 	   altera_aes1_input = 0x04;
	ldi R24,4
	sts _altera_aes1_input,R24
	.dbline 4663
; 	   demuxselect = 0;
	clr R2
	sts _demuxselect,R2
	.dbline 4664
; 	   demux12select = 0;
	sts _demux12select,R2
	.dbline 4665
; 	   }
	xjmp L1534
L1545:
	.dbline 4666
;     else if (input_type == AES110){
	lds R24,_input_type
	cpi R24,2
	brne L1547
	.dbline 4666
	.dbline 4676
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
	.dbline 4677
; 	   altera_aes3_input_MSB = 0x00;
	clr R2
	sts _altera_aes3_input_MSB,R2
	.dbline 4678
; 	   altera_aes3_input_LSB = 0x80;
	ldi R24,128
	sts _altera_aes3_input_LSB,R24
	.dbline 4679
; 	   altera_aes2_input = 0x08;
	ldi R24,8
	sts _altera_aes2_input,R24
	.dbline 4680
; 	   altera_aes1_input = 0x00;
	sts _altera_aes1_input,R2
	.dbline 4681
; 	   demuxselect = 0;
	sts _demuxselect,R2
	.dbline 4682
; 	   demux12select = 0;
	sts _demux12select,R2
	.dbline 4683
; 	   }
	xjmp L1534
L1547:
	.dbline 4684
;     else if (input_type == SDI12){
	lds R24,_input_type
	cpi R24,4
	brne L1549
	.dbline 4684
	.dbline 4685
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 4686
; 	   demux12select = 0x40;
	ldi R24,64
	sts _demux12select,R24
	.dbline 4703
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
	xjmp L1534
L1549:
	.dbline 4704
; 	else if (input_type == ANALOG){
	lds R24,_input_type
	cpi R24,3
	brne L1551
	.dbline 4704
	.dbline 4705
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 4706
; 	   demux12select = 0x00;
	clr R2
	sts _demux12select,R2
	.dbline 4723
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
	xjmp L1534
L1551:
	.dbline 4724
;     else if (input_type == SDI34){
	lds R24,_input_type
	cpi R24,5
	breq X58
	xjmp L1534
X58:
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
	.dbline 4744
; 	}
	xjmp L1534
L1533:
	.dbline 4745
	lds R24,_mode
	cpi R24,2
	breq L1557
	cpi R24,5
	breq X59
	xjmp L1555
X59:
	lds R24,_input_type
	cpi R24,15
	brlo X60
	xjmp L1555
X60:
L1557:
	.dbline 4745
;   else if ((mode == MODE2) || ((mode == MODE5) && (input_type < SET2_ANALOG))){
	.dbline 4746
;  	CS8416_write4(0x01,0x14); // send to address 1
	ldi R18,20
	ldi R16,1
	xcall _CS8416_write4
	.dbline 4747
	lds R24,_input_type
	cpi R24,1
	breq L1560
	cpi R24,11
	brne L1558
L1560:
	.dbline 4747
; 	if ((input_type == AES75) || (input_type == SET1_AES75)){
	.dbline 4748
;  	   altera_aes4_input = 0x0E;
	ldi R24,14
	sts _altera_aes4_input,R24
	.dbline 4749
; 	   altera_aes3_input_MSB = 0x01;
	ldi R24,1
	sts _altera_aes3_input_MSB,R24
	.dbline 4750
; 	   altera_aes3_input_LSB = 0x80;
	ldi R24,128
	sts _altera_aes3_input_LSB,R24
	.dbline 4751
; 	   altera_aes2_input = 0x28;
	ldi R24,40
	sts _altera_aes2_input,R24
	.dbline 4752
; 	   altera_aes1_input = 0x04;
	ldi R24,4
	sts _altera_aes1_input,R24
	.dbline 4753
; 	   demuxselect = 0;
	clr R2
	sts _demuxselect,R2
	.dbline 4754
; 	   demux12select = 0;
	sts _demux12select,R2
	.dbline 4755
; 	   }
	xjmp L1559
L1558:
	.dbline 4756
	lds R24,_input_type
	cpi R24,2
	breq L1563
	cpi R24,12
	brne L1561
L1563:
	.dbline 4756
;     else if ((input_type == AES110) || (input_type == SET1_AES110)){
	.dbline 4757
;  	   altera_aes4_input = 0x06;
	ldi R24,6
	sts _altera_aes4_input,R24
	.dbline 4758
; 	   altera_aes3_input_MSB = 0x00;
	clr R2
	sts _altera_aes3_input_MSB,R2
	.dbline 4759
; 	   altera_aes3_input_LSB = 0x80;
	ldi R24,128
	sts _altera_aes3_input_LSB,R24
	.dbline 4760
; 	   altera_aes2_input = 0x08;
	ldi R24,8
	sts _altera_aes2_input,R24
	.dbline 4761
; 	   altera_aes1_input = 0x00;
	sts _altera_aes1_input,R2
	.dbline 4762
; 	   demuxselect = 0;
	sts _demuxselect,R2
	.dbline 4763
; 	   demux12select = 0;
	sts _demux12select,R2
	.dbline 4764
; 	   }
	xjmp L1562
L1561:
	.dbline 4765
	lds R24,_input_type
	cpi R24,4
	breq L1566
	cpi R24,13
	brne L1564
L1566:
	.dbline 4765
;     else if ((input_type == SDI12) || (input_type == SET1_SDI12)){
	.dbline 4766
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 4767
; 	   demux12select = 0x40;
	ldi R24,64
	sts _demux12select,R24
	.dbline 4769
; 	   //altera_audio_input = 0x01;
; 	   altera_audio_input = 0;
	clr R2
	sts _altera_audio_input,R2
	.dbline 4784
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
	xjmp L1565
L1564:
	.dbline 4785
	lds R24,_input_type
	cpi R24,3
	breq L1569
	cpi R24,10
	brne L1567
L1569:
	.dbline 4785
; 	else if ((input_type == ANALOG) || (input_type == SET1_ANALOG)){
	.dbline 4786
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 4787
; 	   demux12select = 0x00;
	clr R2
	sts _demux12select,R2
	.dbline 4789
; 	   //altera_audio_input = 0x01;
; 	   altera_audio_input = 0;
	sts _altera_audio_input,R2
	.dbline 4804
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
	xjmp L1568
L1567:
	.dbline 4805
	lds R24,_input_type
	cpi R24,5
	breq L1572
	cpi R24,14
	brne L1570
L1572:
	.dbline 4805
;     else if ((input_type == SDI34) || (input_type == SET1_SDI34)){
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
L1570:
L1568:
L1565:
L1562:
L1559:
	.dbline 4825
; 	}  
L1555:
L1534:
L1485:
	.dbline -2
L934:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e ALTERA_read_write _ALTERA_read_write fV
;          index -> R20
	.even
_ALTERA_read_write::
	xcall push_gset1
	.dbline -1
	.dbline 4832
; }
; /*****************************************************************/
; // This is a multi byte write routine to the ALTERA that also reads
; // data at the same time from the ALTERA.
; 
; void ALTERA_read_write(void)
; {
	.dbline 4833
;  unsigned char index = 0;
	clr R20
	.dbline 4835
;  
;  ALTERA_FSYNCH_HIGH;
	sbi 0x15,7
	xjmp L1575
L1574:
	.dbline 4837
	.dbline 4838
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
	.dbline 4839
	inc R20
	.dbline 4840
L1575:
	.dbline 4837
;  
;  while (index < ALTERA_BUFFER){
	cpi R20,80
	brlo L1574
	.dbline -2
L1573:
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
	.dbline 4849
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
	.dbline 4850
;  unsigned char i, data_in = 0;
	clr R22
	.dbline 4852
;  
;  ALTERA_CLOCK_LOW;		  	  	  // have clock low
	cbi 0x15,6
	.dbline 4854
;  
;  for (i = 0; i < BIT_COUNTER; i++) 	  //BIT COUNTER = 8
	clr R20
	xjmp L1581
L1578:
	.dbline 4855
;  {
	.dbline 4856
;   if ((data_out & 0x80) == 0)
	sbrc R16,7
	rjmp L1582
	.dbline 4857
;   	 ALTERA_WRITE_LOW;		   	  // send 0 for data
	cbi 0x15,5
	xjmp L1583
L1582:
	.dbline 4859
;   else
;   	 ALTERA_WRITE_HIGH;			  // send 1 for data
	sbi 0x15,5
L1583:
	.dbline 4861
;   
;   data_out = data_out << 1;	 	  // left shift 1 place
	lsl R16
	.dbline 4863
;   
;   ALTERA_CLOCK_HIGH;
	sbi 0x15,6
	.dbline 4865
;   
;   data_in = data_in << 1;	 	  // left shift 1 place
	lsl R22
	.dbline 4867
;   
;   if ((DATA_READ) != 0)
	sbis 0x13,4
	rjmp L1584
	.dbline 4868
;   	 data_in |= 0x01;  	 		  // received 1 for data
	ori R22,1
	xjmp L1585
L1584:
	.dbline 4870
;   else
;   	 data_in &= ~0x01;			  // received 0 for data
	andi R22,254
L1585:
	.dbline 4872
	cbi 0x15,6
	.dbline 4874
	cbi 0x15,7
	.dbline 4876
L1579:
	.dbline 4854
	inc R20
L1581:
	.dbline 4854
	cpi R20,8
	brlo L1578
	.dbline 4878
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
L1577:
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
	.dbline 4885
; }
; /******** THIS IS THE END OF THE ALTERA SUBROUTINES *************/
; /****************************************************************/
; /*  This is the section for the SPI								*/
; /****************************************************************/
; void SPI_translation(void)
; {
	.dbline 4886
;  if (buffer_full == YES){
	lds R24,_buffer_full
	cpi R24,1
	breq X61
	xjmp L1587
X61:
	.dbline 4886
	.dbline 4887
;  	SPI_disable();
	xcall _SPI_disable
	.dbline 4889
; 	
; 	RAW_bitstream_format = BITSTREAM_FORMAT_MASK & SPI_data_buffer[0];
	lds R24,_SPI_data_buffer
	andi R24,112
	sts _RAW_bitstream_format,R24
	.dbline 4890
; 	RAW_dolby_frame_rate = DOLBY_FRAME_RATE_MASK & SPI_data_buffer[0];
	lds R24,_SPI_data_buffer
	andi R24,7
	sts _RAW_dolby_frame_rate,R24
	.dbline 4891
; 	RAW_program_configuration = PROGRAM_CONFIGURATION_MASK & SPI_data_buffer[3];
	lds R24,_SPI_data_buffer+3
	andi R24,63
	sts _RAW_program_configuration,R24
	.dbline 4892
; 	RAW_dolby_digital_data_rate = DOLBY_DATA_RATE_MASK & SPI_data_buffer[29];
	lds R24,_SPI_data_buffer+29
	andi R24,31
	sts _RAW_dolby_digital_data_rate,R24
	.dbline 4893
; 	RAW_DD_program_configuration = PROGRAM_DD_CONFIGURATION_MASK & SPI_data_buffer[13];
	lds R24,_SPI_data_buffer+13
	andi R24,224
	sts _RAW_DD_program_configuration,R24
	.dbline 4894
; 	RAW_LFE_configuration = PROGRAM_LFE_MASK & SPI_data_buffer[12];
	lds R24,_SPI_data_buffer+12
	andi R24,128
	sts _RAW_LFE_configuration,R24
	.dbline 4895
; 	RAW_dolby_samplerate = SAMPLERATE_MASK & SPI_data_buffer[3];
	lds R24,_SPI_data_buffer+3
	andi R24,192
	sts _RAW_dolby_samplerate,R24
	.dbline 4897
; 	
; 	if (ProgramNumber == NO1){
	lds R24,_ProgramNumber
	cpi R24,49
	breq X62
	xjmp L1594
X62:
	.dbline 4897
	.dbline 4898
; 	   RAW_DD_dialogue_normalization1 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[13];
	lds R24,_SPI_data_buffer+13
	andi R24,31
	sts _RAW_DD_dialogue_normalization1,R24
	.dbline 4899
; 	   RAW_dolby_bitstream_mode1 = BITSTREAM_MODE_MASK & SPI_data_buffer[12];
	lds R24,_SPI_data_buffer+12
	andi R24,112
	sts _RAW_dolby_bitstream_mode1,R24
	.dbline 4900
; 	   RAW_center_mixlevel1 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[12];
	lds R24,_SPI_data_buffer+12
	andi R24,12
	sts _RAW_center_mixlevel1,R24
	.dbline 4901
; 	   RAW_surround_mixlevel1 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[12];
	lds R24,_SPI_data_buffer+12
	andi R24,3
	sts _RAW_surround_mixlevel1,R24
	.dbline 4902
; 	   RAW_rf_overmodulation1 = RF_OVERMODULATION_MASK & SPI_data_buffer[29];
	lds R24,_SPI_data_buffer+29
	andi R24,128
	sts _RAW_rf_overmodulation1,R24
	.dbline 4903
; 	   RAW_dolby_surround_mode1 = SURROUND_MODE_MASK & SPI_data_buffer[29];
	lds R24,_SPI_data_buffer+29
	andi R24,64
	sts _RAW_dolby_surround_mode1,R24
	.dbline 4905
; 	   
; 	   RAW_begin_gain1_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[92];
	lds R24,_SPI_data_buffer+92
	andi R24,255
	sts _RAW_begin_gain1_1,R24
	.dbline 4906
; 	   RAW_begin_gain1_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[93];
	lds R24,_SPI_data_buffer+93
	andi R24,3
	sts _RAW_begin_gain1_2,R24
	.dbline 4908
; 	   
; 	   RAW_end_gain1_1 = END_GAIN_MASK1 & SPI_data_buffer[110];
	lds R24,_SPI_data_buffer+110
	andi R24,255
	sts _RAW_end_gain1_1,R24
	.dbline 4909
; 	   RAW_end_gain1_2 = END_GAIN_MASK2 & SPI_data_buffer[111];
	lds R24,_SPI_data_buffer+111
	andi R24,3
	sts _RAW_end_gain1_2,R24
	.dbline 4911
; 	   
; 	   RAW_audio_production_info1 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[28];
	lds R24,_SPI_data_buffer+28
	andi R24,1
	sts _RAW_audio_production_info1,R24
	.dbline 4912
; 	   RAW_extra_bitstream_mode1_1 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[44];
	lds R24,_SPI_data_buffer+44
	andi R24,128
	sts _RAW_extra_bitstream_mode1_1,R24
	.dbline 4913
; 	   RAW_extra_bitstream_mode2_1 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[60];
	lds R24,_SPI_data_buffer+60
	andi R24,128
	sts _RAW_extra_bitstream_mode2_1,R24
	.dbline 4915
; 	   
; 	   RAW_original_bitstream1 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[61];
	lds R24,_SPI_data_buffer+61
	andi R24,64
	sts _RAW_original_bitstream1,R24
	.dbline 4916
; 	   RAW_copyright1 = COPYRIGHT_MASK & SPI_data_buffer[61];
	lds R24,_SPI_data_buffer+61
	andi R24,32
	sts _RAW_copyright1,R24
	.dbline 4917
; 	   RAW_DC_highpass_filter1 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[61];
	lds R24,_SPI_data_buffer+61
	andi R24,16
	sts _RAW_DC_highpass_filter1,R24
	.dbline 4918
; 	   RAW_bandwidth_lowpass_filter1 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[61];
	lds R24,_SPI_data_buffer+61
	andi R24,8
	sts _RAW_bandwidth_lowpass_filter1,R24
	.dbline 4919
; 	   RAW_LFE_lowpass_filter1 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[61];
	lds R24,_SPI_data_buffer+61
	andi R24,4
	sts _RAW_LFE_lowpass_filter1,R24
	.dbline 4920
; 	   RAW_surround_3db_attn1 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[61];
	lds R24,_SPI_data_buffer+61
	andi R24,2
	sts _RAW_surround_3db_attn1,R24
	.dbline 4921
; 	   RAW_surround_90_phase_shift1 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[61];
	lds R24,_SPI_data_buffer+61
	andi R24,1
	sts _RAW_surround_90_phase_shift1,R24
	.dbline 4923
; 		  
; 	   if (RAW_extra_bitstream_mode1_1 != 0){
	lds R2,_RAW_extra_bitstream_mode1_1
	tst R2
	breq L1616
	.dbline 4923
	.dbline 4925
; 	   	  // bitstream #1 information
; 		  RAW_DD_lt_rt_surround_mix1 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[44];
	lds R24,_SPI_data_buffer+44
	andi R24,56
	sts _RAW_DD_lt_rt_surround_mix1,R24
	.dbline 4926
; 	   	  RAW_DD_lt_rt_center_mix1 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[44];
	lds R24,_SPI_data_buffer+44
	andi R24,7
	sts _RAW_DD_lt_rt_center_mix1,R24
	.dbline 4927
; 	   	  RAW_DD_stereo_downmix1 = STEREO_DOWNMIX_MASK & SPI_data_buffer[45];
	lds R24,_SPI_data_buffer+45
	andi R24,192
	sts _RAW_DD_stereo_downmix1,R24
	.dbline 4928
; 	   	  RAW_DD_lo_ro_center_mix1 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[45];
	lds R24,_SPI_data_buffer+45
	andi R24,7
	sts _RAW_DD_lo_ro_center_mix1,R24
	.dbline 4929
; 	   	  RAW_DD_lo_ro_surround_mix1 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[45];
	lds R24,_SPI_data_buffer+45
	andi R24,56
	sts _RAW_DD_lo_ro_surround_mix1,R24
	.dbline 4930
; 	   	  }
L1616:
	.dbline 4931
; 	   if (RAW_extra_bitstream_mode2_1 != 0){
	lds R2,_RAW_extra_bitstream_mode2_1
	tst R2
	breq L1623
	.dbline 4931
	.dbline 4933
; 	   	  // bitstream #2 information
; 		  RAW_dolby_surround_ex1 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[60];
	lds R24,_SPI_data_buffer+60
	andi R24,96
	sts _RAW_dolby_surround_ex1,R24
	.dbline 4934
; 	   	  RAW_dolby_headphone1 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[60];
	lds R24,_SPI_data_buffer+60
	andi R24,24
	sts _RAW_dolby_headphone1,R24
	.dbline 4935
; 	   	  RAW_ad_converter1 = AD_CONVERTER_MASK & SPI_data_buffer[60];
	lds R24,_SPI_data_buffer+60
	andi R24,4
	sts _RAW_ad_converter1,R24
	.dbline 4936
; 	   	  RAW_dynamic_range_gain_exist1 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[60];
	lds R24,_SPI_data_buffer+60
	andi R24,2
	sts _RAW_dynamic_range_gain_exist1,R24
	.dbline 4937
; 	   	  RAW_compression_gain_exist1 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[60];
	lds R24,_SPI_data_buffer+60
	andi R24,1
	sts _RAW_compression_gain_exist1,R24
	.dbline 4938
; 	   	  RAW_dynamic_range_gain1 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[77];
	lds R24,_SPI_data_buffer+77
	andi R24,255
	sts _RAW_dynamic_range_gain1,R24
	.dbline 4939
; 	   	  RAW_compression_gain1 = COMPRESSION_GAIN_MASK & SPI_data_buffer[76];
	lds R24,_SPI_data_buffer+76
	andi R24,255
	sts _RAW_compression_gain1,R24
	.dbline 4940
; 	   	  }
L1623:
	.dbline 4941
; 	   if (RAW_audio_production_info1 != 0){
	lds R2,_RAW_audio_production_info1
	tst R2
	breq L1632
	.dbline 4941
	.dbline 4943
; 	   	  // audio production information
; 		  RAW_DD_mix_level1 = MIX_LEVEL_MASK & SPI_data_buffer[28];
	lds R24,_SPI_data_buffer+28
	andi R24,62
	sts _RAW_DD_mix_level1,R24
	.dbline 4944
; 	   	  RAW_DD_room_type1 = ROOM_TYPE_MASK & SPI_data_buffer[28];
	lds R24,_SPI_data_buffer+28
	andi R24,192
	sts _RAW_DD_room_type1,R24
	.dbline 4945
; 		  }
L1632:
	.dbline 4946
; 	   }
L1594:
	.dbline 4947
; 	if (ProgramNumber == NO2){
	lds R24,_ProgramNumber
	cpi R24,50
	breq X63
	xjmp L1636
X63:
	.dbline 4947
	.dbline 4948
; 	   RAW_DD_dialogue_normalization2 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[15];
	lds R24,_SPI_data_buffer+15
	andi R24,31
	sts _RAW_DD_dialogue_normalization2,R24
	.dbline 4949
; 	   RAW_dolby_bitstream_mode2 = BITSTREAM_MODE_MASK & SPI_data_buffer[14];
	lds R24,_SPI_data_buffer+14
	andi R24,112
	sts _RAW_dolby_bitstream_mode2,R24
	.dbline 4950
; 	   RAW_center_mixlevel2 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[14];
	lds R24,_SPI_data_buffer+14
	andi R24,12
	sts _RAW_center_mixlevel2,R24
	.dbline 4951
; 	   RAW_surround_mixlevel2 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[14];
	lds R24,_SPI_data_buffer+14
	andi R24,3
	sts _RAW_surround_mixlevel2,R24
	.dbline 4952
; 	   RAW_rf_overmodulation2 = RF_OVERMODULATION_MASK & SPI_data_buffer[31];
	lds R24,_SPI_data_buffer+31
	andi R24,128
	sts _RAW_rf_overmodulation2,R24
	.dbline 4953
; 	   RAW_dolby_surround_mode2 = SURROUND_MODE_MASK & SPI_data_buffer[31];
	lds R24,_SPI_data_buffer+31
	andi R24,64
	sts _RAW_dolby_surround_mode2,R24
	.dbline 4955
; 	   	   
; 	   RAW_begin_gain2_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[94];
	lds R24,_SPI_data_buffer+94
	andi R24,255
	sts _RAW_begin_gain2_1,R24
	.dbline 4956
; 	   RAW_begin_gain2_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[95];
	lds R24,_SPI_data_buffer+95
	andi R24,3
	sts _RAW_begin_gain2_2,R24
	.dbline 4958
; 	   
; 	   RAW_end_gain2_1 = END_GAIN_MASK1 & SPI_data_buffer[112];
	lds R24,_SPI_data_buffer+112
	andi R24,255
	sts _RAW_end_gain2_1,R24
	.dbline 4959
; 	   RAW_end_gain2_2 = END_GAIN_MASK2 & SPI_data_buffer[113];
	lds R24,_SPI_data_buffer+113
	andi R24,3
	sts _RAW_end_gain2_2,R24
	.dbline 4961
; 	   
; 	   RAW_audio_production_info2 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[30];
	lds R24,_SPI_data_buffer+30
	andi R24,1
	sts _RAW_audio_production_info2,R24
	.dbline 4962
; 	   RAW_extra_bitstream_mode1_2 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[46];
	lds R24,_SPI_data_buffer+46
	andi R24,128
	sts _RAW_extra_bitstream_mode1_2,R24
	.dbline 4963
; 	   RAW_extra_bitstream_mode2_2 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[62];
	lds R24,_SPI_data_buffer+62
	andi R24,128
	sts _RAW_extra_bitstream_mode2_2,R24
	.dbline 4965
; 	   
; 	   RAW_original_bitstream2 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[63];
	lds R24,_SPI_data_buffer+63
	andi R24,64
	sts _RAW_original_bitstream2,R24
	.dbline 4966
;    	   RAW_copyright2 = COPYRIGHT_MASK & SPI_data_buffer[63];
	lds R24,_SPI_data_buffer+63
	andi R24,32
	sts _RAW_copyright2,R24
	.dbline 4967
; 	   RAW_DC_highpass_filter2 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[63];
	lds R24,_SPI_data_buffer+63
	andi R24,16
	sts _RAW_DC_highpass_filter2,R24
	.dbline 4968
; 	   RAW_bandwidth_lowpass_filter2 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[63];
	lds R24,_SPI_data_buffer+63
	andi R24,8
	sts _RAW_bandwidth_lowpass_filter2,R24
	.dbline 4969
; 	   RAW_LFE_lowpass_filter2 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[63];
	lds R24,_SPI_data_buffer+63
	andi R24,4
	sts _RAW_LFE_lowpass_filter2,R24
	.dbline 4970
; 	   RAW_surround_3db_attn2 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[63];
	lds R24,_SPI_data_buffer+63
	andi R24,2
	sts _RAW_surround_3db_attn2,R24
	.dbline 4971
; 	   RAW_surround_90_phase_shift2 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[63];
	lds R24,_SPI_data_buffer+63
	andi R24,1
	sts _RAW_surround_90_phase_shift2,R24
	.dbline 4973
; 	   
; 	   if (RAW_extra_bitstream_mode1_2 != 0){
	lds R2,_RAW_extra_bitstream_mode1_2
	tst R2
	breq L1658
	.dbline 4973
	.dbline 4975
; 	   	  // bitstream information
; 		  RAW_DD_lt_rt_surround_mix2 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[46];
	lds R24,_SPI_data_buffer+46
	andi R24,56
	sts _RAW_DD_lt_rt_surround_mix2,R24
	.dbline 4976
; 	   	  RAW_DD_lt_rt_center_mix2 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[46];
	lds R24,_SPI_data_buffer+46
	andi R24,7
	sts _RAW_DD_lt_rt_center_mix2,R24
	.dbline 4977
; 	   	  RAW_DD_stereo_downmix2 = STEREO_DOWNMIX_MASK & SPI_data_buffer[47];
	lds R24,_SPI_data_buffer+47
	andi R24,192
	sts _RAW_DD_stereo_downmix2,R24
	.dbline 4978
; 	   	  RAW_DD_lo_ro_center_mix2 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[47];
	lds R24,_SPI_data_buffer+47
	andi R24,7
	sts _RAW_DD_lo_ro_center_mix2,R24
	.dbline 4979
; 	   	  RAW_DD_lo_ro_surround_mix2 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[47];
	lds R24,_SPI_data_buffer+47
	andi R24,56
	sts _RAW_DD_lo_ro_surround_mix2,R24
	.dbline 4980
; 	   	  }
L1658:
	.dbline 4981
; 	   if (RAW_extra_bitstream_mode2_2 != 0){
	lds R2,_RAW_extra_bitstream_mode2_2
	tst R2
	breq L1665
	.dbline 4981
	.dbline 4983
; 	   	  // bitstream #2 information
; 		  RAW_dolby_surround_ex2 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[62];
	lds R24,_SPI_data_buffer+62
	andi R24,96
	sts _RAW_dolby_surround_ex2,R24
	.dbline 4984
; 	   	  RAW_dolby_headphone2 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[62];
	lds R24,_SPI_data_buffer+62
	andi R24,24
	sts _RAW_dolby_headphone2,R24
	.dbline 4985
; 	   	  RAW_ad_converter2 = AD_CONVERTER_MASK & SPI_data_buffer[62];
	lds R24,_SPI_data_buffer+62
	andi R24,4
	sts _RAW_ad_converter2,R24
	.dbline 4986
; 	   	  RAW_dynamic_range_gain_exist2 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[62];
	lds R24,_SPI_data_buffer+62
	andi R24,2
	sts _RAW_dynamic_range_gain_exist2,R24
	.dbline 4987
; 	   	  RAW_compression_gain_exist2 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[62];
	lds R24,_SPI_data_buffer+62
	andi R24,1
	sts _RAW_compression_gain_exist2,R24
	.dbline 4988
; 	   	  RAW_dynamic_range_gain2 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[79];
	lds R24,_SPI_data_buffer+79
	andi R24,255
	sts _RAW_dynamic_range_gain2,R24
	.dbline 4989
; 	   	  RAW_compression_gain2 = COMPRESSION_GAIN_MASK & SPI_data_buffer[78];
	lds R24,_SPI_data_buffer+78
	andi R24,255
	sts _RAW_compression_gain2,R24
	.dbline 4990
; 	   	  }
L1665:
	.dbline 4991
; 	   if (RAW_audio_production_info2 != 0){
	lds R2,_RAW_audio_production_info2
	tst R2
	breq L1674
	.dbline 4991
	.dbline 4993
; 	   	  // audio production information
; 		  RAW_DD_mix_level2 = MIX_LEVEL_MASK & SPI_data_buffer[30];
	lds R24,_SPI_data_buffer+30
	andi R24,62
	sts _RAW_DD_mix_level2,R24
	.dbline 4994
; 	   	  RAW_DD_room_type2 = ROOM_TYPE_MASK & SPI_data_buffer[30];
	lds R24,_SPI_data_buffer+30
	andi R24,192
	sts _RAW_DD_room_type2,R24
	.dbline 4995
; 	   	  }
L1674:
	.dbline 4996
; 	   }
L1636:
	.dbline 4997
; 	if (ProgramNumber == NO3){
	lds R24,_ProgramNumber
	cpi R24,51
	breq X64
	xjmp L1678
X64:
	.dbline 4997
	.dbline 4998
; 	   RAW_DD_dialogue_normalization3 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[17];
	lds R24,_SPI_data_buffer+17
	andi R24,31
	sts _RAW_DD_dialogue_normalization3,R24
	.dbline 4999
; 	   RAW_dolby_bitstream_mode3 = BITSTREAM_MODE_MASK & SPI_data_buffer[16];
	lds R24,_SPI_data_buffer+16
	andi R24,112
	sts _RAW_dolby_bitstream_mode3,R24
	.dbline 5000
; 	   RAW_center_mixlevel3 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[16];
	lds R24,_SPI_data_buffer+16
	andi R24,12
	sts _RAW_center_mixlevel3,R24
	.dbline 5001
; 	   RAW_surround_mixlevel3 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[16];
	lds R24,_SPI_data_buffer+16
	andi R24,3
	sts _RAW_surround_mixlevel3,R24
	.dbline 5002
; 	   RAW_rf_overmodulation3 = RF_OVERMODULATION_MASK & SPI_data_buffer[33];
	lds R24,_SPI_data_buffer+33
	andi R24,128
	sts _RAW_rf_overmodulation3,R24
	.dbline 5003
; 	   RAW_dolby_surround_mode3 = SURROUND_MODE_MASK & SPI_data_buffer[33];
	lds R24,_SPI_data_buffer+33
	andi R24,64
	sts _RAW_dolby_surround_mode3,R24
	.dbline 5005
; 	   
; 	   RAW_begin_gain3_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[96];
	lds R24,_SPI_data_buffer+96
	andi R24,255
	sts _RAW_begin_gain3_1,R24
	.dbline 5006
; 	   RAW_begin_gain3_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[97];
	lds R24,_SPI_data_buffer+97
	andi R24,3
	sts _RAW_begin_gain3_2,R24
	.dbline 5008
; 	   
; 	   RAW_end_gain3_1 = END_GAIN_MASK1 & SPI_data_buffer[114];
	lds R24,_SPI_data_buffer+114
	andi R24,255
	sts _RAW_end_gain3_1,R24
	.dbline 5009
; 	   RAW_end_gain3_2 = END_GAIN_MASK2 & SPI_data_buffer[115];
	lds R24,_SPI_data_buffer+115
	andi R24,3
	sts _RAW_end_gain3_2,R24
	.dbline 5011
; 	   
; 	   RAW_audio_production_info3 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[32];
	lds R24,_SPI_data_buffer+32
	andi R24,1
	sts _RAW_audio_production_info3,R24
	.dbline 5012
; 	   RAW_extra_bitstream_mode1_3 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[48];
	lds R24,_SPI_data_buffer+48
	andi R24,128
	sts _RAW_extra_bitstream_mode1_3,R24
	.dbline 5013
; 	   RAW_extra_bitstream_mode2_3 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[64];
	lds R24,_SPI_data_buffer+64
	andi R24,128
	sts _RAW_extra_bitstream_mode2_3,R24
	.dbline 5015
; 	   
; 	   RAW_original_bitstream3 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[65];
	lds R24,_SPI_data_buffer+65
	andi R24,64
	sts _RAW_original_bitstream3,R24
	.dbline 5016
; 	   RAW_copyright3 = COPYRIGHT_MASK & SPI_data_buffer[65];
	lds R24,_SPI_data_buffer+65
	andi R24,32
	sts _RAW_copyright3,R24
	.dbline 5017
; 	   RAW_DC_highpass_filter3 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[65];
	lds R24,_SPI_data_buffer+65
	andi R24,16
	sts _RAW_DC_highpass_filter3,R24
	.dbline 5018
; 	   RAW_bandwidth_lowpass_filter3 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[65];
	lds R24,_SPI_data_buffer+65
	andi R24,8
	sts _RAW_bandwidth_lowpass_filter3,R24
	.dbline 5019
; 	   RAW_LFE_lowpass_filter3 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[65];
	lds R24,_SPI_data_buffer+65
	andi R24,4
	sts _RAW_LFE_lowpass_filter3,R24
	.dbline 5020
; 	   RAW_surround_3db_attn3 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[65];
	lds R24,_SPI_data_buffer+65
	andi R24,2
	sts _RAW_surround_3db_attn3,R24
	.dbline 5021
; 	   RAW_surround_90_phase_shift3 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[65];
	lds R24,_SPI_data_buffer+65
	andi R24,1
	sts _RAW_surround_90_phase_shift3,R24
	.dbline 5024
; 		  
; 	   
; 	   if (RAW_extra_bitstream_mode1_3 != 0){
	lds R2,_RAW_extra_bitstream_mode1_3
	tst R2
	breq L1700
	.dbline 5024
	.dbline 5026
; 	   	  // bitstream information
; 		  RAW_DD_lt_rt_surround_mix3 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[48];
	lds R24,_SPI_data_buffer+48
	andi R24,56
	sts _RAW_DD_lt_rt_surround_mix3,R24
	.dbline 5027
; 	   	  RAW_DD_lt_rt_center_mix3 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[48];
	lds R24,_SPI_data_buffer+48
	andi R24,7
	sts _RAW_DD_lt_rt_center_mix3,R24
	.dbline 5028
; 	   	  RAW_DD_stereo_downmix3 = STEREO_DOWNMIX_MASK & SPI_data_buffer[49];
	lds R24,_SPI_data_buffer+49
	andi R24,192
	sts _RAW_DD_stereo_downmix3,R24
	.dbline 5029
; 	   	  RAW_DD_lo_ro_center_mix3 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[49];
	lds R24,_SPI_data_buffer+49
	andi R24,7
	sts _RAW_DD_lo_ro_center_mix3,R24
	.dbline 5030
; 	   	  RAW_DD_lo_ro_surround_mix3 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[49];
	lds R24,_SPI_data_buffer+49
	andi R24,56
	sts _RAW_DD_lo_ro_surround_mix3,R24
	.dbline 5031
; 	   	  }
L1700:
	.dbline 5032
; 	   if (RAW_extra_bitstream_mode2_3 != 0){
	lds R2,_RAW_extra_bitstream_mode2_3
	tst R2
	breq L1707
	.dbline 5032
	.dbline 5034
; 	   	  // bitstream #2 information
; 		  RAW_dolby_surround_ex3 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[64];
	lds R24,_SPI_data_buffer+64
	andi R24,96
	sts _RAW_dolby_surround_ex3,R24
	.dbline 5035
; 	   	  RAW_dolby_headphone3 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[64];
	lds R24,_SPI_data_buffer+64
	andi R24,24
	sts _RAW_dolby_headphone3,R24
	.dbline 5036
; 	   	  RAW_ad_converter3 = AD_CONVERTER_MASK & SPI_data_buffer[64];
	lds R24,_SPI_data_buffer+64
	andi R24,4
	sts _RAW_ad_converter3,R24
	.dbline 5037
; 	   	  RAW_dynamic_range_gain_exist3 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[64];
	lds R24,_SPI_data_buffer+64
	andi R24,2
	sts _RAW_dynamic_range_gain_exist3,R24
	.dbline 5038
; 	   	  RAW_compression_gain_exist3 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[64];
	lds R24,_SPI_data_buffer+64
	andi R24,1
	sts _RAW_compression_gain_exist3,R24
	.dbline 5039
; 	   	  RAW_dynamic_range_gain3 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[81];
	lds R24,_SPI_data_buffer+81
	andi R24,255
	sts _RAW_dynamic_range_gain3,R24
	.dbline 5040
; 	   	  RAW_compression_gain3 = COMPRESSION_GAIN_MASK & SPI_data_buffer[80];
	lds R24,_SPI_data_buffer+80
	andi R24,255
	sts _RAW_compression_gain3,R24
	.dbline 5041
; 	   	  }
L1707:
	.dbline 5042
; 	   if (RAW_audio_production_info3 != 0){
	lds R2,_RAW_audio_production_info3
	tst R2
	breq L1716
	.dbline 5042
	.dbline 5044
; 	   	  // audio production information
; 		  RAW_DD_mix_level3 = MIX_LEVEL_MASK & SPI_data_buffer[32];
	lds R24,_SPI_data_buffer+32
	andi R24,62
	sts _RAW_DD_mix_level3,R24
	.dbline 5045
; 	   	  RAW_DD_room_type3 = ROOM_TYPE_MASK & SPI_data_buffer[32];
	lds R24,_SPI_data_buffer+32
	andi R24,192
	sts _RAW_DD_room_type3,R24
	.dbline 5046
; 	   	  }
L1716:
	.dbline 5047
; 	   }
L1678:
	.dbline 5048
; 	if (ProgramNumber == NO4){
	lds R24,_ProgramNumber
	cpi R24,52
	breq X65
	xjmp L1720
X65:
	.dbline 5048
	.dbline 5049
; 	   RAW_DD_dialogue_normalization4 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[19];
	lds R24,_SPI_data_buffer+19
	andi R24,31
	sts _RAW_DD_dialogue_normalization4,R24
	.dbline 5050
; 	   RAW_dolby_bitstream_mode4 = BITSTREAM_MODE_MASK & SPI_data_buffer[18];
	lds R24,_SPI_data_buffer+18
	andi R24,112
	sts _RAW_dolby_bitstream_mode4,R24
	.dbline 5051
; 	   RAW_center_mixlevel4 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[18];
	lds R24,_SPI_data_buffer+18
	andi R24,12
	sts _RAW_center_mixlevel4,R24
	.dbline 5052
; 	   RAW_surround_mixlevel4 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[18];
	lds R24,_SPI_data_buffer+18
	andi R24,3
	sts _RAW_surround_mixlevel4,R24
	.dbline 5053
; 	   RAW_rf_overmodulation4 = RF_OVERMODULATION_MASK & SPI_data_buffer[35];
	lds R24,_SPI_data_buffer+35
	andi R24,128
	sts _RAW_rf_overmodulation4,R24
	.dbline 5054
; 	   RAW_dolby_surround_mode4 = SURROUND_MODE_MASK & SPI_data_buffer[35];
	lds R24,_SPI_data_buffer+35
	andi R24,64
	sts _RAW_dolby_surround_mode4,R24
	.dbline 5056
; 	    
; 	   RAW_begin_gain4_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[98];
	lds R24,_SPI_data_buffer+98
	andi R24,255
	sts _RAW_begin_gain4_1,R24
	.dbline 5057
; 	   RAW_begin_gain4_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[99];
	lds R24,_SPI_data_buffer+99
	andi R24,3
	sts _RAW_begin_gain4_2,R24
	.dbline 5059
; 	   
; 	   RAW_end_gain4_1 = END_GAIN_MASK1 & SPI_data_buffer[116];
	lds R24,_SPI_data_buffer+116
	andi R24,255
	sts _RAW_end_gain4_1,R24
	.dbline 5060
; 	   RAW_end_gain4_2 = END_GAIN_MASK2 & SPI_data_buffer[117];
	lds R24,_SPI_data_buffer+117
	andi R24,3
	sts _RAW_end_gain4_2,R24
	.dbline 5062
; 	   
; 	   RAW_extra_bitstream_mode1_4 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[50];
	lds R24,_SPI_data_buffer+50
	andi R24,128
	sts _RAW_extra_bitstream_mode1_4,R24
	.dbline 5063
; 	   RAW_extra_bitstream_mode2_4 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[66];
	lds R24,_SPI_data_buffer+66
	andi R24,128
	sts _RAW_extra_bitstream_mode2_4,R24
	.dbline 5064
; 	   RAW_audio_production_info4 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[34];
	lds R24,_SPI_data_buffer+34
	andi R24,1
	sts _RAW_audio_production_info4,R24
	.dbline 5066
;   
;    	   RAW_original_bitstream4 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[67];
	lds R24,_SPI_data_buffer+67
	andi R24,64
	sts _RAW_original_bitstream4,R24
	.dbline 5067
; 	   RAW_copyright4 = COPYRIGHT_MASK & SPI_data_buffer[67];
	lds R24,_SPI_data_buffer+67
	andi R24,32
	sts _RAW_copyright4,R24
	.dbline 5068
; 	   RAW_DC_highpass_filter4 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[67];
	lds R24,_SPI_data_buffer+67
	andi R24,16
	sts _RAW_DC_highpass_filter4,R24
	.dbline 5069
; 	   RAW_bandwidth_lowpass_filter4 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[67];
	lds R24,_SPI_data_buffer+67
	andi R24,8
	sts _RAW_bandwidth_lowpass_filter4,R24
	.dbline 5070
; 	   RAW_LFE_lowpass_filter4 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[67];
	lds R24,_SPI_data_buffer+67
	andi R24,4
	sts _RAW_LFE_lowpass_filter4,R24
	.dbline 5071
; 	   RAW_surround_3db_attn4 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[67];
	lds R24,_SPI_data_buffer+67
	andi R24,2
	sts _RAW_surround_3db_attn4,R24
	.dbline 5072
; 	   RAW_surround_90_phase_shift4 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[67];
	lds R24,_SPI_data_buffer+67
	andi R24,1
	sts _RAW_surround_90_phase_shift4,R24
	.dbline 5074
; 	   	  
; 	   if (RAW_extra_bitstream_mode1_4 != 0){
	lds R2,_RAW_extra_bitstream_mode1_4
	tst R2
	breq L1742
	.dbline 5074
	.dbline 5076
; 	   	  // bitstream information
; 		  RAW_DD_lt_rt_surround_mix4 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[50];
	lds R24,_SPI_data_buffer+50
	andi R24,56
	sts _RAW_DD_lt_rt_surround_mix4,R24
	.dbline 5077
; 	   	  RAW_DD_lt_rt_center_mix4 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[50];
	lds R24,_SPI_data_buffer+50
	andi R24,7
	sts _RAW_DD_lt_rt_center_mix4,R24
	.dbline 5078
; 	   	  RAW_DD_stereo_downmix4 = STEREO_DOWNMIX_MASK & SPI_data_buffer[51];
	lds R24,_SPI_data_buffer+51
	andi R24,192
	sts _RAW_DD_stereo_downmix4,R24
	.dbline 5079
; 	   	  RAW_DD_lo_ro_center_mix4 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[51];
	lds R24,_SPI_data_buffer+51
	andi R24,7
	sts _RAW_DD_lo_ro_center_mix4,R24
	.dbline 5080
; 	   	  RAW_DD_lo_ro_surround_mix4 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[51];
	lds R24,_SPI_data_buffer+51
	andi R24,56
	sts _RAW_DD_lo_ro_surround_mix4,R24
	.dbline 5081
; 	   	  }
L1742:
	.dbline 5082
; 	   if (RAW_extra_bitstream_mode2_4 != 0){
	lds R2,_RAW_extra_bitstream_mode2_4
	tst R2
	breq L1749
	.dbline 5082
	.dbline 5084
; 	   	  // bitstream #2 information
; 		  RAW_dolby_surround_ex4 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[66];
	lds R24,_SPI_data_buffer+66
	andi R24,96
	sts _RAW_dolby_surround_ex4,R24
	.dbline 5085
; 	   	  RAW_dolby_headphone4 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[66];
	lds R24,_SPI_data_buffer+66
	andi R24,24
	sts _RAW_dolby_headphone4,R24
	.dbline 5086
; 	   	  RAW_ad_converter4 = AD_CONVERTER_MASK & SPI_data_buffer[66];
	lds R24,_SPI_data_buffer+66
	andi R24,4
	sts _RAW_ad_converter4,R24
	.dbline 5087
; 	   	  RAW_dynamic_range_gain_exist4 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[66];
	lds R24,_SPI_data_buffer+66
	andi R24,2
	sts _RAW_dynamic_range_gain_exist4,R24
	.dbline 5088
; 	   	  RAW_compression_gain_exist4 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[66];
	lds R24,_SPI_data_buffer+66
	andi R24,1
	sts _RAW_compression_gain_exist4,R24
	.dbline 5089
; 	   	  RAW_dynamic_range_gain4 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[83];
	lds R24,_SPI_data_buffer+83
	andi R24,255
	sts _RAW_dynamic_range_gain4,R24
	.dbline 5090
; 	   	  RAW_compression_gain4 = COMPRESSION_GAIN_MASK & SPI_data_buffer[82];
	lds R24,_SPI_data_buffer+82
	andi R24,255
	sts _RAW_compression_gain4,R24
	.dbline 5091
; 	   	  }
L1749:
	.dbline 5092
; 	   if (RAW_audio_production_info4 != 0){
	lds R2,_RAW_audio_production_info4
	tst R2
	breq L1758
	.dbline 5092
	.dbline 5094
; 	   	  // audio production information
; 		  RAW_DD_mix_level4 = MIX_LEVEL_MASK & SPI_data_buffer[34];
	lds R24,_SPI_data_buffer+34
	andi R24,62
	sts _RAW_DD_mix_level4,R24
	.dbline 5095
; 	   	  RAW_DD_room_type4 = ROOM_TYPE_MASK & SPI_data_buffer[34];
	lds R24,_SPI_data_buffer+34
	andi R24,192
	sts _RAW_DD_room_type4,R24
	.dbline 5096
; 	   	  }
L1758:
	.dbline 5097
; 	   }
L1720:
	.dbline 5098
; 	if (ProgramNumber == NO5){
	lds R24,_ProgramNumber
	cpi R24,53
	breq X66
	xjmp L1762
X66:
	.dbline 5098
	.dbline 5099
; 	   RAW_DD_dialogue_normalization5 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[21];
	lds R24,_SPI_data_buffer+21
	andi R24,31
	sts _RAW_DD_dialogue_normalization5,R24
	.dbline 5100
; 	   RAW_dolby_bitstream_mode5 = BITSTREAM_MODE_MASK & SPI_data_buffer[20];
	lds R24,_SPI_data_buffer+20
	andi R24,112
	sts _RAW_dolby_bitstream_mode5,R24
	.dbline 5101
; 	   RAW_center_mixlevel5 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[20];
	lds R24,_SPI_data_buffer+20
	andi R24,12
	sts _RAW_center_mixlevel5,R24
	.dbline 5102
; 	   RAW_surround_mixlevel5 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[20];
	lds R24,_SPI_data_buffer+20
	andi R24,3
	sts _RAW_surround_mixlevel5,R24
	.dbline 5103
; 	   RAW_rf_overmodulation5 = RF_OVERMODULATION_MASK & SPI_data_buffer[37];
	lds R24,_SPI_data_buffer+37
	andi R24,128
	sts _RAW_rf_overmodulation5,R24
	.dbline 5104
; 	   RAW_dolby_surround_mode5 = SURROUND_MODE_MASK & SPI_data_buffer[37];
	lds R24,_SPI_data_buffer+37
	andi R24,64
	sts _RAW_dolby_surround_mode5,R24
	.dbline 5106
; 	   
; 	   RAW_begin_gain5_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[100];
	lds R24,_SPI_data_buffer+100
	andi R24,255
	sts _RAW_begin_gain5_1,R24
	.dbline 5107
; 	   RAW_begin_gain5_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[101];
	lds R24,_SPI_data_buffer+101
	andi R24,3
	sts _RAW_begin_gain5_2,R24
	.dbline 5109
; 	   
; 	   RAW_end_gain5_1 = END_GAIN_MASK1 & SPI_data_buffer[118];
	lds R24,_SPI_data_buffer+118
	andi R24,255
	sts _RAW_end_gain5_1,R24
	.dbline 5110
; 	   RAW_end_gain5_2 = END_GAIN_MASK2 & SPI_data_buffer[119];
	lds R24,_SPI_data_buffer+119
	andi R24,3
	sts _RAW_end_gain5_2,R24
	.dbline 5112
; 	   
; 	   RAW_audio_production_info5 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[36];
	lds R24,_SPI_data_buffer+36
	andi R24,1
	sts _RAW_audio_production_info5,R24
	.dbline 5113
; 	   RAW_extra_bitstream_mode1_5 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[52];
	lds R24,_SPI_data_buffer+52
	andi R24,128
	sts _RAW_extra_bitstream_mode1_5,R24
	.dbline 5114
; 	   RAW_extra_bitstream_mode2_5 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[68];
	lds R24,_SPI_data_buffer+68
	andi R24,128
	sts _RAW_extra_bitstream_mode2_5,R24
	.dbline 5116
; 	   
; 	   RAW_original_bitstream5 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[69];
	lds R24,_SPI_data_buffer+69
	andi R24,64
	sts _RAW_original_bitstream5,R24
	.dbline 5117
; 	   RAW_copyright5 = COPYRIGHT_MASK & SPI_data_buffer[69];
	lds R24,_SPI_data_buffer+69
	andi R24,32
	sts _RAW_copyright5,R24
	.dbline 5118
; 	   RAW_DC_highpass_filter5 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[69];
	lds R24,_SPI_data_buffer+69
	andi R24,16
	sts _RAW_DC_highpass_filter5,R24
	.dbline 5119
; 	   RAW_bandwidth_lowpass_filter5 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[69];
	lds R24,_SPI_data_buffer+69
	andi R24,8
	sts _RAW_bandwidth_lowpass_filter5,R24
	.dbline 5120
; 	   RAW_LFE_lowpass_filter5 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[69];
	lds R24,_SPI_data_buffer+69
	andi R24,4
	sts _RAW_LFE_lowpass_filter5,R24
	.dbline 5121
; 	   RAW_surround_3db_attn5 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[69];
	lds R24,_SPI_data_buffer+69
	andi R24,2
	sts _RAW_surround_3db_attn5,R24
	.dbline 5122
; 	   RAW_surround_90_phase_shift5 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[69];
	lds R24,_SPI_data_buffer+69
	andi R24,1
	sts _RAW_surround_90_phase_shift5,R24
	.dbline 5124
; 	   
; 	   if (RAW_extra_bitstream_mode1_5 != 0){
	lds R2,_RAW_extra_bitstream_mode1_5
	tst R2
	breq L1784
	.dbline 5124
	.dbline 5126
; 	   	  // bitstream information
; 		  RAW_DD_lt_rt_surround_mix5 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[52];
	lds R24,_SPI_data_buffer+52
	andi R24,56
	sts _RAW_DD_lt_rt_surround_mix5,R24
	.dbline 5127
; 	   	  RAW_DD_lt_rt_center_mix5 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[52];
	lds R24,_SPI_data_buffer+52
	andi R24,7
	sts _RAW_DD_lt_rt_center_mix5,R24
	.dbline 5128
; 	   	  RAW_DD_stereo_downmix5 = STEREO_DOWNMIX_MASK & SPI_data_buffer[53];
	lds R24,_SPI_data_buffer+53
	andi R24,192
	sts _RAW_DD_stereo_downmix5,R24
	.dbline 5129
; 	   	  RAW_DD_lo_ro_center_mix5 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[53];
	lds R24,_SPI_data_buffer+53
	andi R24,7
	sts _RAW_DD_lo_ro_center_mix5,R24
	.dbline 5130
; 	   	  RAW_DD_lo_ro_surround_mix5 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[53];
	lds R24,_SPI_data_buffer+53
	andi R24,56
	sts _RAW_DD_lo_ro_surround_mix5,R24
	.dbline 5131
; 	   	  }
L1784:
	.dbline 5132
; 	   if (RAW_extra_bitstream_mode2_5 != 0){
	lds R2,_RAW_extra_bitstream_mode2_5
	tst R2
	breq L1791
	.dbline 5132
	.dbline 5134
; 	   	  // bitstream #2 information
; 		  RAW_dolby_surround_ex5 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[68];
	lds R24,_SPI_data_buffer+68
	andi R24,96
	sts _RAW_dolby_surround_ex5,R24
	.dbline 5135
; 	   	  RAW_dolby_headphone5 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[68];
	lds R24,_SPI_data_buffer+68
	andi R24,24
	sts _RAW_dolby_headphone5,R24
	.dbline 5136
; 	   	  RAW_ad_converter5 = AD_CONVERTER_MASK & SPI_data_buffer[68];
	lds R24,_SPI_data_buffer+68
	andi R24,4
	sts _RAW_ad_converter5,R24
	.dbline 5137
; 	   	  RAW_dynamic_range_gain_exist5 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[68];
	lds R24,_SPI_data_buffer+68
	andi R24,2
	sts _RAW_dynamic_range_gain_exist5,R24
	.dbline 5138
; 	   	  RAW_compression_gain_exist5 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[68];
	lds R24,_SPI_data_buffer+68
	andi R24,1
	sts _RAW_compression_gain_exist5,R24
	.dbline 5139
; 	   	  RAW_dynamic_range_gain5 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[85];
	lds R24,_SPI_data_buffer+85
	andi R24,255
	sts _RAW_dynamic_range_gain5,R24
	.dbline 5140
; 	   	  RAW_compression_gain5 = COMPRESSION_GAIN_MASK & SPI_data_buffer[84];
	lds R24,_SPI_data_buffer+84
	andi R24,255
	sts _RAW_compression_gain5,R24
	.dbline 5141
; 	   	  }
L1791:
	.dbline 5142
; 	   if (RAW_audio_production_info5 != 0){
	lds R2,_RAW_audio_production_info5
	tst R2
	breq L1800
	.dbline 5142
	.dbline 5144
; 	   	  // audio production information
; 		  RAW_DD_mix_level5 = MIX_LEVEL_MASK & SPI_data_buffer[36];
	lds R24,_SPI_data_buffer+36
	andi R24,62
	sts _RAW_DD_mix_level5,R24
	.dbline 5145
; 	   	  RAW_DD_room_type5 = ROOM_TYPE_MASK & SPI_data_buffer[36];
	lds R24,_SPI_data_buffer+36
	andi R24,192
	sts _RAW_DD_room_type5,R24
	.dbline 5146
; 	   	  }
L1800:
	.dbline 5147
; 	   }
L1762:
	.dbline 5148
; 	if (ProgramNumber == NO6){
	lds R24,_ProgramNumber
	cpi R24,54
	breq X67
	xjmp L1804
X67:
	.dbline 5148
	.dbline 5149
; 	   RAW_DD_dialogue_normalization6 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[23];
	lds R24,_SPI_data_buffer+23
	andi R24,31
	sts _RAW_DD_dialogue_normalization6,R24
	.dbline 5150
; 	   RAW_dolby_bitstream_mode6 = BITSTREAM_MODE_MASK & SPI_data_buffer[22];
	lds R24,_SPI_data_buffer+22
	andi R24,112
	sts _RAW_dolby_bitstream_mode6,R24
	.dbline 5151
; 	   RAW_center_mixlevel6 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[22];
	lds R24,_SPI_data_buffer+22
	andi R24,12
	sts _RAW_center_mixlevel6,R24
	.dbline 5152
; 	   RAW_surround_mixlevel6 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[22];
	lds R24,_SPI_data_buffer+22
	andi R24,3
	sts _RAW_surround_mixlevel6,R24
	.dbline 5153
; 	   RAW_rf_overmodulation6 = RF_OVERMODULATION_MASK & SPI_data_buffer[39];
	lds R24,_SPI_data_buffer+39
	andi R24,128
	sts _RAW_rf_overmodulation6,R24
	.dbline 5154
; 	   RAW_dolby_surround_mode6 = SURROUND_MODE_MASK & SPI_data_buffer[39];
	lds R24,_SPI_data_buffer+39
	andi R24,64
	sts _RAW_dolby_surround_mode6,R24
	.dbline 5156
; 	   
; 	   RAW_begin_gain6_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[102];
	lds R24,_SPI_data_buffer+102
	andi R24,255
	sts _RAW_begin_gain6_1,R24
	.dbline 5157
; 	   RAW_begin_gain6_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[103];
	lds R24,_SPI_data_buffer+103
	andi R24,3
	sts _RAW_begin_gain6_2,R24
	.dbline 5159
; 	   
; 	   RAW_end_gain6_1 = END_GAIN_MASK1 & SPI_data_buffer[120];
	lds R24,_SPI_data_buffer+120
	andi R24,255
	sts _RAW_end_gain6_1,R24
	.dbline 5160
; 	   RAW_end_gain6_2 = END_GAIN_MASK2 & SPI_data_buffer[121];
	lds R24,_SPI_data_buffer+121
	andi R24,3
	sts _RAW_end_gain6_2,R24
	.dbline 5162
; 	   
; 	   RAW_audio_production_info6 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[38];
	lds R24,_SPI_data_buffer+38
	andi R24,1
	sts _RAW_audio_production_info6,R24
	.dbline 5163
; 	   RAW_extra_bitstream_mode1_6 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[54];
	lds R24,_SPI_data_buffer+54
	andi R24,128
	sts _RAW_extra_bitstream_mode1_6,R24
	.dbline 5164
; 	   RAW_extra_bitstream_mode2_6 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[70];
	lds R24,_SPI_data_buffer+70
	andi R24,128
	sts _RAW_extra_bitstream_mode2_6,R24
	.dbline 5166
; 	   
; 	   RAW_original_bitstream6 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[71];
	lds R24,_SPI_data_buffer+71
	andi R24,64
	sts _RAW_original_bitstream6,R24
	.dbline 5167
; 	   RAW_copyright6 = COPYRIGHT_MASK & SPI_data_buffer[71];
	lds R24,_SPI_data_buffer+71
	andi R24,32
	sts _RAW_copyright6,R24
	.dbline 5168
; 	   RAW_DC_highpass_filter6 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[71];
	lds R24,_SPI_data_buffer+71
	andi R24,16
	sts _RAW_DC_highpass_filter6,R24
	.dbline 5169
; 	   RAW_bandwidth_lowpass_filter6 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[71];
	lds R24,_SPI_data_buffer+71
	andi R24,8
	sts _RAW_bandwidth_lowpass_filter6,R24
	.dbline 5170
; 	   RAW_LFE_lowpass_filter6 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[71];
	lds R24,_SPI_data_buffer+71
	andi R24,4
	sts _RAW_LFE_lowpass_filter6,R24
	.dbline 5171
; 	   RAW_surround_3db_attn6 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[71];
	lds R24,_SPI_data_buffer+71
	andi R24,2
	sts _RAW_surround_3db_attn6,R24
	.dbline 5172
; 	   RAW_surround_90_phase_shift6 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[71];
	lds R24,_SPI_data_buffer+71
	andi R24,1
	sts _RAW_surround_90_phase_shift6,R24
	.dbline 5174
; 		
; 	   if (RAW_extra_bitstream_mode1_6 != 0){
	lds R2,_RAW_extra_bitstream_mode1_6
	tst R2
	breq L1826
	.dbline 5174
	.dbline 5176
; 	   	  // bitstream information
; 		  RAW_DD_lt_rt_surround_mix6 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[54];
	lds R24,_SPI_data_buffer+54
	andi R24,56
	sts _RAW_DD_lt_rt_surround_mix6,R24
	.dbline 5177
; 	   	  RAW_DD_lt_rt_center_mix6 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[54];
	lds R24,_SPI_data_buffer+54
	andi R24,7
	sts _RAW_DD_lt_rt_center_mix6,R24
	.dbline 5178
; 	   	  RAW_DD_stereo_downmix6 = STEREO_DOWNMIX_MASK & SPI_data_buffer[55];
	lds R24,_SPI_data_buffer+55
	andi R24,192
	sts _RAW_DD_stereo_downmix6,R24
	.dbline 5179
; 	   	  RAW_DD_lo_ro_center_mix6 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[55];
	lds R24,_SPI_data_buffer+55
	andi R24,7
	sts _RAW_DD_lo_ro_center_mix6,R24
	.dbline 5180
; 	   	  RAW_DD_lo_ro_surround_mix6 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[55];
	lds R24,_SPI_data_buffer+55
	andi R24,56
	sts _RAW_DD_lo_ro_surround_mix6,R24
	.dbline 5181
; 	   	  }
L1826:
	.dbline 5182
; 	   if (RAW_extra_bitstream_mode2_6 != 0){
	lds R2,_RAW_extra_bitstream_mode2_6
	tst R2
	breq L1833
	.dbline 5182
	.dbline 5184
; 	   	  // bitstream #2 information
; 		  RAW_dolby_surround_ex6 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[70];
	lds R24,_SPI_data_buffer+70
	andi R24,96
	sts _RAW_dolby_surround_ex6,R24
	.dbline 5185
; 	   	  RAW_dolby_headphone6 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[70];
	lds R24,_SPI_data_buffer+70
	andi R24,24
	sts _RAW_dolby_headphone6,R24
	.dbline 5186
; 	   	  RAW_ad_converter6 = AD_CONVERTER_MASK & SPI_data_buffer[70];
	lds R24,_SPI_data_buffer+70
	andi R24,4
	sts _RAW_ad_converter6,R24
	.dbline 5187
; 	   	  RAW_dynamic_range_gain_exist6 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[70];
	lds R24,_SPI_data_buffer+70
	andi R24,2
	sts _RAW_dynamic_range_gain_exist6,R24
	.dbline 5188
; 	   	  RAW_compression_gain_exist6 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[70];
	lds R24,_SPI_data_buffer+70
	andi R24,1
	sts _RAW_compression_gain_exist6,R24
	.dbline 5189
; 	   	  RAW_dynamic_range_gain6 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[87];
	lds R24,_SPI_data_buffer+87
	andi R24,255
	sts _RAW_dynamic_range_gain6,R24
	.dbline 5190
; 	   	  RAW_compression_gain6 = COMPRESSION_GAIN_MASK & SPI_data_buffer[86];
	lds R24,_SPI_data_buffer+86
	andi R24,255
	sts _RAW_compression_gain6,R24
	.dbline 5191
; 	   	  }
L1833:
	.dbline 5192
; 	   if (RAW_audio_production_info6 != 0){
	lds R2,_RAW_audio_production_info6
	tst R2
	breq L1842
	.dbline 5192
	.dbline 5194
; 	   	  // audio production information
; 		  RAW_DD_mix_level6 = MIX_LEVEL_MASK & SPI_data_buffer[38];
	lds R24,_SPI_data_buffer+38
	andi R24,62
	sts _RAW_DD_mix_level6,R24
	.dbline 5195
; 	   	  RAW_DD_room_type6 = ROOM_TYPE_MASK & SPI_data_buffer[38];
	lds R24,_SPI_data_buffer+38
	andi R24,192
	sts _RAW_DD_room_type6,R24
	.dbline 5196
; 	   	  }
L1842:
	.dbline 5197
; 	   }
L1804:
	.dbline 5198
; 	if (ProgramNumber == NO7){
	lds R24,_ProgramNumber
	cpi R24,55
	breq X68
	xjmp L1846
X68:
	.dbline 5198
	.dbline 5199
; 	   RAW_DD_dialogue_normalization7 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[25];
	lds R24,_SPI_data_buffer+25
	andi R24,31
	sts _RAW_DD_dialogue_normalization7,R24
	.dbline 5200
; 	   RAW_dolby_bitstream_mode7 = BITSTREAM_MODE_MASK & SPI_data_buffer[24];
	lds R24,_SPI_data_buffer+24
	andi R24,112
	sts _RAW_dolby_bitstream_mode7,R24
	.dbline 5201
; 	   RAW_center_mixlevel7 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[24];
	lds R24,_SPI_data_buffer+24
	andi R24,12
	sts _RAW_center_mixlevel7,R24
	.dbline 5202
; 	   RAW_surround_mixlevel7 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[24];
	lds R24,_SPI_data_buffer+24
	andi R24,3
	sts _RAW_surround_mixlevel7,R24
	.dbline 5203
; 	   RAW_rf_overmodulation7 = RF_OVERMODULATION_MASK & SPI_data_buffer[41];
	lds R24,_SPI_data_buffer+41
	andi R24,128
	sts _RAW_rf_overmodulation7,R24
	.dbline 5204
; 	   RAW_dolby_surround_mode7 = SURROUND_MODE_MASK & SPI_data_buffer[41];
	lds R24,_SPI_data_buffer+41
	andi R24,64
	sts _RAW_dolby_surround_mode7,R24
	.dbline 5206
; 	   
; 	   RAW_begin_gain7_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[104];
	lds R24,_SPI_data_buffer+104
	andi R24,255
	sts _RAW_begin_gain7_1,R24
	.dbline 5207
; 	   RAW_begin_gain7_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[105];
	lds R24,_SPI_data_buffer+105
	andi R24,3
	sts _RAW_begin_gain7_2,R24
	.dbline 5209
; 	   
; 	   RAW_end_gain7_1 = END_GAIN_MASK1 & SPI_data_buffer[122];
	lds R24,_SPI_data_buffer+122
	andi R24,255
	sts _RAW_end_gain7_1,R24
	.dbline 5210
; 	   RAW_end_gain7_2 = END_GAIN_MASK2 & SPI_data_buffer[123];
	lds R24,_SPI_data_buffer+123
	andi R24,3
	sts _RAW_end_gain7_2,R24
	.dbline 5212
; 	   
; 	   RAW_audio_production_info7 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[40];
	lds R24,_SPI_data_buffer+40
	andi R24,1
	sts _RAW_audio_production_info7,R24
	.dbline 5213
; 	   RAW_extra_bitstream_mode1_7 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[56];
	lds R24,_SPI_data_buffer+56
	andi R24,128
	sts _RAW_extra_bitstream_mode1_7,R24
	.dbline 5214
; 	   RAW_extra_bitstream_mode2_7 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[72];
	lds R24,_SPI_data_buffer+72
	andi R24,128
	sts _RAW_extra_bitstream_mode2_7,R24
	.dbline 5216
; 	   
; 	   RAW_original_bitstream7 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[73];
	lds R24,_SPI_data_buffer+73
	andi R24,64
	sts _RAW_original_bitstream7,R24
	.dbline 5217
; 	   RAW_copyright7 = COPYRIGHT_MASK & SPI_data_buffer[73];
	lds R24,_SPI_data_buffer+73
	andi R24,32
	sts _RAW_copyright7,R24
	.dbline 5218
; 	   RAW_DC_highpass_filter7 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[73];
	lds R24,_SPI_data_buffer+73
	andi R24,16
	sts _RAW_DC_highpass_filter7,R24
	.dbline 5219
; 	   RAW_bandwidth_lowpass_filter7 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[73];
	lds R24,_SPI_data_buffer+73
	andi R24,8
	sts _RAW_bandwidth_lowpass_filter7,R24
	.dbline 5220
; 	   RAW_LFE_lowpass_filter7 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[73];
	lds R24,_SPI_data_buffer+73
	andi R24,4
	sts _RAW_LFE_lowpass_filter7,R24
	.dbline 5221
; 	   RAW_surround_3db_attn7 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[73];
	lds R24,_SPI_data_buffer+73
	andi R24,2
	sts _RAW_surround_3db_attn7,R24
	.dbline 5222
; 	   RAW_surround_90_phase_shift7 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[73];
	lds R24,_SPI_data_buffer+73
	andi R24,1
	sts _RAW_surround_90_phase_shift7,R24
	.dbline 5224
; 	   
; 	   if (RAW_extra_bitstream_mode1_7 != 0){
	lds R2,_RAW_extra_bitstream_mode1_7
	tst R2
	breq L1868
	.dbline 5224
	.dbline 5226
; 	   	  // bitstream information
; 		  RAW_DD_lt_rt_surround_mix7 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[56];
	lds R24,_SPI_data_buffer+56
	andi R24,56
	sts _RAW_DD_lt_rt_surround_mix7,R24
	.dbline 5227
; 	   	  RAW_DD_lt_rt_center_mix7 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[56];
	lds R24,_SPI_data_buffer+56
	andi R24,7
	sts _RAW_DD_lt_rt_center_mix7,R24
	.dbline 5228
; 	   	  RAW_DD_stereo_downmix7 = STEREO_DOWNMIX_MASK & SPI_data_buffer[57];
	lds R24,_SPI_data_buffer+57
	andi R24,192
	sts _RAW_DD_stereo_downmix7,R24
	.dbline 5229
; 	   	  RAW_DD_lo_ro_center_mix7 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[57];
	lds R24,_SPI_data_buffer+57
	andi R24,7
	sts _RAW_DD_lo_ro_center_mix7,R24
	.dbline 5230
; 	   	  RAW_DD_lo_ro_surround_mix7 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[57];
	lds R24,_SPI_data_buffer+57
	andi R24,56
	sts _RAW_DD_lo_ro_surround_mix7,R24
	.dbline 5231
; 	   	  }
L1868:
	.dbline 5232
; 	  if (RAW_extra_bitstream_mode2_7 != 0){
	lds R2,_RAW_extra_bitstream_mode2_7
	tst R2
	breq L1875
	.dbline 5232
	.dbline 5234
; 	   	  // bitstream #2 information
; 		  RAW_dolby_surround_ex7 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[72];
	lds R24,_SPI_data_buffer+72
	andi R24,96
	sts _RAW_dolby_surround_ex7,R24
	.dbline 5235
; 	   	  RAW_dolby_headphone7 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[72];
	lds R24,_SPI_data_buffer+72
	andi R24,24
	sts _RAW_dolby_headphone7,R24
	.dbline 5236
; 	   	  RAW_ad_converter7 = AD_CONVERTER_MASK & SPI_data_buffer[72];
	lds R24,_SPI_data_buffer+72
	andi R24,4
	sts _RAW_ad_converter7,R24
	.dbline 5237
; 	   	  RAW_dynamic_range_gain_exist7 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[72];
	lds R24,_SPI_data_buffer+72
	andi R24,2
	sts _RAW_dynamic_range_gain_exist7,R24
	.dbline 5238
; 	   	  RAW_compression_gain_exist7 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[72];
	lds R24,_SPI_data_buffer+72
	andi R24,1
	sts _RAW_compression_gain_exist7,R24
	.dbline 5239
; 	   	  RAW_dynamic_range_gain7 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[89];
	lds R24,_SPI_data_buffer+89
	andi R24,255
	sts _RAW_dynamic_range_gain7,R24
	.dbline 5240
; 	   	  RAW_compression_gain7 = COMPRESSION_GAIN_MASK & SPI_data_buffer[88];
	lds R24,_SPI_data_buffer+88
	andi R24,255
	sts _RAW_compression_gain7,R24
	.dbline 5241
; 	   	  }
L1875:
	.dbline 5242
; 	    if (RAW_audio_production_info7 != 0){
	lds R2,_RAW_audio_production_info7
	tst R2
	breq L1884
	.dbline 5242
	.dbline 5244
; 	   	  // audio production information
; 		  RAW_DD_mix_level7 = MIX_LEVEL_MASK & SPI_data_buffer[40];
	lds R24,_SPI_data_buffer+40
	andi R24,62
	sts _RAW_DD_mix_level7,R24
	.dbline 5245
; 	   	  RAW_DD_room_type7 = ROOM_TYPE_MASK & SPI_data_buffer[40];
	lds R24,_SPI_data_buffer+40
	andi R24,192
	sts _RAW_DD_room_type7,R24
	.dbline 5246
; 	   	  }
L1884:
	.dbline 5247
; 	   }
L1846:
	.dbline 5248
; 	if (ProgramNumber == NO8){
	lds R24,_ProgramNumber
	cpi R24,56
	breq X69
	xjmp L1888
X69:
	.dbline 5248
	.dbline 5249
; 	   RAW_DD_dialogue_normalization8 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[27];
	lds R24,_SPI_data_buffer+27
	andi R24,31
	sts _RAW_DD_dialogue_normalization8,R24
	.dbline 5250
; 	   RAW_dolby_bitstream_mode8 = BITSTREAM_MODE_MASK & SPI_data_buffer[26];
	lds R24,_SPI_data_buffer+26
	andi R24,112
	sts _RAW_dolby_bitstream_mode8,R24
	.dbline 5251
; 	   RAW_center_mixlevel8 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[26];
	lds R24,_SPI_data_buffer+26
	andi R24,12
	sts _RAW_center_mixlevel8,R24
	.dbline 5252
; 	   RAW_surround_mixlevel8 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[26];
	lds R24,_SPI_data_buffer+26
	andi R24,3
	sts _RAW_surround_mixlevel8,R24
	.dbline 5253
; 	   RAW_rf_overmodulation8 = RF_OVERMODULATION_MASK & SPI_data_buffer[43];
	lds R24,_SPI_data_buffer+43
	andi R24,128
	sts _RAW_rf_overmodulation8,R24
	.dbline 5254
; 	   RAW_dolby_surround_mode8 = SURROUND_MODE_MASK & SPI_data_buffer[43];
	lds R24,_SPI_data_buffer+43
	andi R24,64
	sts _RAW_dolby_surround_mode8,R24
	.dbline 5256
; 	   
; 	   RAW_begin_gain8_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[106];
	lds R24,_SPI_data_buffer+106
	andi R24,255
	sts _RAW_begin_gain8_1,R24
	.dbline 5257
; 	   RAW_begin_gain8_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[107];
	lds R24,_SPI_data_buffer+107
	andi R24,3
	sts _RAW_begin_gain8_2,R24
	.dbline 5259
; 	   
; 	   RAW_end_gain8_1 = END_GAIN_MASK1 & SPI_data_buffer[124];
	lds R24,_SPI_data_buffer+124
	andi R24,255
	sts _RAW_end_gain8_1,R24
	.dbline 5260
; 	   RAW_end_gain8_2 = END_GAIN_MASK2 & SPI_data_buffer[125];
	lds R24,_SPI_data_buffer+125
	andi R24,3
	sts _RAW_end_gain8_2,R24
	.dbline 5262
; 	   
; 	   RAW_audio_production_info8 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[42];
	lds R24,_SPI_data_buffer+42
	andi R24,1
	sts _RAW_audio_production_info8,R24
	.dbline 5263
; 	   RAW_extra_bitstream_mode1_8 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[58];
	lds R24,_SPI_data_buffer+58
	andi R24,128
	sts _RAW_extra_bitstream_mode1_8,R24
	.dbline 5264
; 	   RAW_extra_bitstream_mode2_8 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[74];
	lds R24,_SPI_data_buffer+74
	andi R24,128
	sts _RAW_extra_bitstream_mode2_8,R24
	.dbline 5266
; 	   
; 	   RAW_original_bitstream8 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[75];
	lds R24,_SPI_data_buffer+75
	andi R24,64
	sts _RAW_original_bitstream8,R24
	.dbline 5267
; 	   RAW_copyright8 = COPYRIGHT_MASK & SPI_data_buffer[75];
	lds R24,_SPI_data_buffer+75
	andi R24,32
	sts _RAW_copyright8,R24
	.dbline 5268
; 	   RAW_DC_highpass_filter8 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[75];
	lds R24,_SPI_data_buffer+75
	andi R24,16
	sts _RAW_DC_highpass_filter8,R24
	.dbline 5269
; 	   RAW_bandwidth_lowpass_filter8 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[75];
	lds R24,_SPI_data_buffer+75
	andi R24,8
	sts _RAW_bandwidth_lowpass_filter8,R24
	.dbline 5270
; 	   RAW_LFE_lowpass_filter8 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[75];
	lds R24,_SPI_data_buffer+75
	andi R24,4
	sts _RAW_LFE_lowpass_filter8,R24
	.dbline 5271
; 	   RAW_surround_3db_attn8 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[75];
	lds R24,_SPI_data_buffer+75
	andi R24,2
	sts _RAW_surround_3db_attn8,R24
	.dbline 5272
; 	   RAW_surround_90_phase_shift8 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[75];
	lds R24,_SPI_data_buffer+75
	andi R24,1
	sts _RAW_surround_90_phase_shift8,R24
	.dbline 5274
; 	   
; 	   if (RAW_extra_bitstream_mode1_8 != 0){
	lds R2,_RAW_extra_bitstream_mode1_8
	tst R2
	breq L1910
	.dbline 5274
	.dbline 5276
; 	   	  // bitstream information
; 		  RAW_DD_lt_rt_surround_mix8 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[58];
	lds R24,_SPI_data_buffer+58
	andi R24,56
	sts _RAW_DD_lt_rt_surround_mix8,R24
	.dbline 5277
; 	   	  RAW_DD_lt_rt_center_mix8 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[58];
	lds R24,_SPI_data_buffer+58
	andi R24,7
	sts _RAW_DD_lt_rt_center_mix8,R24
	.dbline 5278
; 	   	  RAW_DD_stereo_downmix8 = STEREO_DOWNMIX_MASK & SPI_data_buffer[59];
	lds R24,_SPI_data_buffer+59
	andi R24,192
	sts _RAW_DD_stereo_downmix8,R24
	.dbline 5279
; 	   	  RAW_DD_lo_ro_center_mix8 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[59];
	lds R24,_SPI_data_buffer+59
	andi R24,7
	sts _RAW_DD_lo_ro_center_mix8,R24
	.dbline 5280
; 	   	  RAW_DD_lo_ro_surround_mix8 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[59];
	lds R24,_SPI_data_buffer+59
	andi R24,56
	sts _RAW_DD_lo_ro_surround_mix8,R24
	.dbline 5281
; 	   	  }
L1910:
	.dbline 5282
; 	   if (RAW_extra_bitstream_mode2_8 != 0){
	lds R2,_RAW_extra_bitstream_mode2_8
	tst R2
	breq L1917
	.dbline 5282
	.dbline 5284
; 	   	  // bitstream #2 information
; 		  RAW_dolby_surround_ex8 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[74];
	lds R24,_SPI_data_buffer+74
	andi R24,96
	sts _RAW_dolby_surround_ex8,R24
	.dbline 5285
; 	   	  RAW_dolby_headphone8 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[74];
	lds R24,_SPI_data_buffer+74
	andi R24,24
	sts _RAW_dolby_headphone8,R24
	.dbline 5286
; 	   	  RAW_ad_converter8 = AD_CONVERTER_MASK & SPI_data_buffer[74];
	lds R24,_SPI_data_buffer+74
	andi R24,4
	sts _RAW_ad_converter8,R24
	.dbline 5287
; 	   	  RAW_dynamic_range_gain_exist8 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[74];
	lds R24,_SPI_data_buffer+74
	andi R24,2
	sts _RAW_dynamic_range_gain_exist8,R24
	.dbline 5288
; 	   	  RAW_compression_gain_exist8 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[74];
	lds R24,_SPI_data_buffer+74
	andi R24,1
	sts _RAW_compression_gain_exist8,R24
	.dbline 5289
; 	   	  RAW_dynamic_range_gain8 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[91];
	lds R24,_SPI_data_buffer+91
	andi R24,255
	sts _RAW_dynamic_range_gain8,R24
	.dbline 5290
; 	   	  RAW_compression_gain8 = COMPRESSION_GAIN_MASK & SPI_data_buffer[90];
	lds R24,_SPI_data_buffer+90
	andi R24,255
	sts _RAW_compression_gain8,R24
	.dbline 5291
; 	   	  }
L1917:
	.dbline 5292
; 	    if (RAW_audio_production_info8 != 0){
	lds R2,_RAW_audio_production_info8
	tst R2
	breq L1926
	.dbline 5292
	.dbline 5294
; 	   	  // audio production information
; 		  RAW_DD_mix_level8 = MIX_LEVEL_MASK & SPI_data_buffer[42];
	lds R24,_SPI_data_buffer+42
	andi R24,62
	sts _RAW_DD_mix_level8,R24
	.dbline 5295
; 	   	  RAW_DD_room_type8 = ROOM_TYPE_MASK & SPI_data_buffer[42];
	lds R24,_SPI_data_buffer+42
	andi R24,192
	sts _RAW_DD_room_type8,R24
	.dbline 5296
; 	   	  }
L1926:
	.dbline 5297
; 	   }
L1888:
	.dbline 5299
	lds R24,_SPI_data_buffer+4
	andi R24,127
	sts _RAW_DD_description1,R24
	.dbline 5300
	lds R24,_SPI_data_buffer+5
	andi R24,127
	sts _RAW_DD_description2,R24
	.dbline 5301
	lds R24,_SPI_data_buffer+6
	andi R24,127
	sts _RAW_DD_description3,R24
	.dbline 5302
	lds R24,_SPI_data_buffer+7
	andi R24,127
	sts _RAW_DD_description4,R24
	.dbline 5303
	lds R24,_SPI_data_buffer+8
	andi R24,127
	sts _RAW_DD_description5,R24
	.dbline 5304
	lds R24,_SPI_data_buffer+9
	andi R24,127
	sts _RAW_DD_description6,R24
	.dbline 5305
	lds R24,_SPI_data_buffer+10
	andi R24,127
	sts _RAW_DD_description7,R24
	.dbline 5306
	lds R24,_SPI_data_buffer+11
	andi R24,127
	sts _RAW_DD_description8,R24
	.dbline 5309
	clr R2
	sts _buffer_full,R2
	.dbline 5310
	lds R24,_buffer_count
	subi R24,255    ; addi 1
	sts _buffer_count,R24
	.dbline 5312
	xcall _SPI_enable
	.dbline 5313
L1587:
	.dbline -2
L1586:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Metadata_translation _Metadata_translation fV
	.even
_Metadata_translation::
	.dbline -1
	.dbline 5317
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
	.dbline 5318
;  Dolby_Bitstream_Format_Conversion();
	xcall _Dolby_Bitstream_Format_Conversion
	.dbline 5319
;  Dolby_Program_Configuration_Conversion();
	xcall _Dolby_Program_Configuration_Conversion
	.dbline 5320
;  Dolby_Digital_Program_Configuration_Conversion();
	xcall _Dolby_Digital_Program_Configuration_Conversion
	.dbline 5321
;  Dolby_Digital_Data_Rate_Conversion();
	xcall _Dolby_Digital_Data_Rate_Conversion
	.dbline 5322
;  Dolby_Frame_Rate_Conversion();
	xcall _Dolby_Frame_Rate_Conversion
	.dbline 5323
;  dolby_samplerate = Dolby_SampleRate_Conversion(RAW_dolby_samplerate);
	lds R16,_RAW_dolby_samplerate
	xcall _Dolby_SampleRate_Conversion
	sts _dolby_samplerate,R16
	.dbline 5324
;  bit_depth = RAW_bitstream_format;
	lds R2,_RAW_bitstream_format
	sts _bit_depth,R2
	.dbline 5326
;  
;  if (ProgramNumber == NO1){
	lds R24,_ProgramNumber
	cpi R24,49
	breq X70
	xjmp L1939
X70:
	.dbline 5326
	.dbline 5327
;  	Dolby_Dialogue_Normalization_Conversion1();
	xcall _Dolby_Dialogue_Normalization_Conversion1
	.dbline 5328
;  	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel1);
	lds R16,_RAW_center_mixlevel1
	xcall _Center_Mixlevel_Conversion
	sts _center_mixlevel,R16
	.dbline 5329
; 	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel1);
	lds R16,_RAW_surround_mixlevel1
	xcall _Surround_Mixlevel_Conversion
	sts _surround_mixlevel,R16
	.dbline 5330
; 	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode1);
	lds R16,_RAW_dolby_bitstream_mode1
	xcall _Dolby_Bitstream_Conversion
	sts _dolby_bitstream_mode,R16
	.dbline 5331
; 	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode1);
	lds R16,_RAW_dolby_surround_mode1
	xcall _Dolby_Surround_Conversion
	sts _dolby_surround_mode,R16
	.dbline 5332
; 	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation1);
	lds R16,_RAW_rf_overmodulation1
	xcall _RF_Overmodulation_Conversion
	sts _rf_overmodulation,R16
	.dbline 5333
; 	begin_gain = Begin_Gain_Conversion(RAW_begin_gain1_1, RAW_begin_gain1_2);
	lds R18,_RAW_begin_gain1_2
	lds R16,_RAW_begin_gain1_1
	xcall _Begin_Gain_Conversion
	sts _begin_gain+1,R17
	sts _begin_gain,R16
	.dbline 5334
; 	end_gain = End_Gain_Conversion(RAW_end_gain1_1, RAW_end_gain1_2);
	lds R18,_RAW_end_gain1_2
	lds R16,_RAW_end_gain1_1
	xcall _End_Gain_Conversion
	sts _end_gain+1,R17
	sts _end_gain,R16
	.dbline 5336
; 	
; 	original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream1);
	lds R16,_RAW_original_bitstream1
	xcall _Original_Bitstream_Conversion
	sts _original_bitstream,R16
	.dbline 5337
; 	copyright = Copyright_Conversion(RAW_copyright1);
	lds R16,_RAW_copyright1
	xcall _Copyright_Conversion
	sts _copyright,R16
	.dbline 5338
; 	DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter1);
	lds R16,_RAW_DC_highpass_filter1
	xcall _DC_Highpass_Filter_Conversion
	sts _DC_highpass_filter,R16
	.dbline 5339
; 	bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter1);
	lds R16,_RAW_bandwidth_lowpass_filter1
	xcall _Bandwidth_Lowpass_Filter_Conversion
	sts _bandwidth_lowpass_filter,R16
	.dbline 5340
; 	LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter1);
	lds R16,_RAW_LFE_lowpass_filter1
	xcall _LFE_Lowpass_Filter_Conversion
	sts _LFE_lowpass_filter,R16
	.dbline 5341
; 	surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn1);
	lds R16,_RAW_surround_3db_attn1
	xcall _Surround_3db_Attn_Conversion
	sts _surround_3db_attn,R16
	.dbline 5342
; 	surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift1);
	lds R16,_RAW_surround_90_phase_shift1
	xcall _Surround_Phase_Shift_Conversion
	sts _surround_90_phase_shift,R16
	.dbline 5344
; 	   
; 	if (RAW_extra_bitstream_mode1_1 != 0){
	lds R2,_RAW_extra_bitstream_mode1_1
	tst R2
	breq L1941
	.dbline 5344
	.dbline 5345
; 	   DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix1);
	lds R16,_RAW_DD_stereo_downmix1
	xcall _Dolby_Stereo_Downmix_Conversion
	sts _DD_stereo_downmix,R16
	.dbline 5346
; 	   if (DD_stereo_downmix != 0){
	tst R16
	breq L1943
	.dbline 5346
	.dbline 5347
; 	   	  DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix1);
	lds R16,_RAW_DD_lt_rt_surround_mix1
	xcall _Dolby_Lt_Rt_Surround_Conversion
	sts _DD_lt_rt_surround_mix,R16
	.dbline 5348
; 	   	  DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix1);
	lds R16,_RAW_DD_lt_rt_center_mix1
	xcall _Dolby_Lt_Rt_Center_Conversion
	sts _DD_lt_rt_center_mix,R16
	.dbline 5349
; 	   	  DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix1);
	lds R16,_RAW_DD_lo_ro_center_mix1
	xcall _Dolby_Lo_Ro_Center_Conversion
	sts _DD_lo_ro_center_mix,R16
	.dbline 5350
; 	   	  DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix1);
	lds R16,_RAW_DD_lo_ro_surround_mix1
	xcall _Dolby_Lo_Ro_Surround_Conversion
	sts _DD_lo_ro_surround_mix,R16
	.dbline 5351
; 		  }
	xjmp L1942
L1943:
	.dbline 5352
; 	   else{
	.dbline 5353
; 	   	  DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5354
; 	   	  DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5355
; 	   	  DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5356
; 	   	  DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5357
; 	   	  }
	.dbline 5358
; 	   }
	xjmp L1942
L1941:
	.dbline 5359
; 	else{
	.dbline 5360
; 	   DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5361
; 	   DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5362
; 	   DD_stereo_downmix = NOT_AVAILABLE;
	sts _DD_stereo_downmix,R24
	.dbline 5363
; 	   DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5364
; 	   DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5365
; 	   }
L1942:
	.dbline 5367
; 	   
; 	if (RAW_extra_bitstream_mode2_1 != 0){
	lds R2,_RAW_extra_bitstream_mode2_1
	tst R2
	breq L1945
	.dbline 5367
	.dbline 5368
; 	   dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex1);
	lds R16,_RAW_dolby_surround_ex1
	xcall _Dolby_Surround_Ex_Conversion
	sts _dolby_surround_ex,R16
	.dbline 5369
; 	   dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone1);
	lds R16,_RAW_dolby_headphone1
	xcall _Dolby_Headphone_Conversion
	sts _dolby_headphone,R16
	.dbline 5370
; 	   ad_converter = AD_Converter_Conversion(RAW_ad_converter1);
	lds R16,_RAW_ad_converter1
	xcall _AD_Converter_Conversion
	sts _ad_converter,R16
	.dbline 5371
; 	   if (RAW_dynamic_range_gain_exist1 != 0)
	lds R2,_RAW_dynamic_range_gain_exist1
	tst R2
	breq L1947
	.dbline 5372
; 	   	  dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain1);
	lds R16,_RAW_dynamic_range_gain1
	xcall _Dynamic_Range_Gain_Conversion
	sts _dynamic_range_gain,R16
	xjmp L1948
L1947:
	.dbline 5374
; 	   else
; 	   	  dynamic_range_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _dynamic_range_gain,R24
L1948:
	.dbline 5376
; 	   
; 	   if (RAW_compression_gain_exist1 != 0)
	lds R2,_RAW_compression_gain_exist1
	tst R2
	breq L1949
	.dbline 5377
; 	   	  compression_gain = Compression_Gain_Conversion(RAW_compression_gain1);
	lds R16,_RAW_compression_gain1
	xcall _Compression_Gain_Conversion
	sts _compression_gain,R16
	xjmp L1946
L1949:
	.dbline 5379
; 	   else
; 	   	  compression_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _compression_gain,R24
	.dbline 5380
; 	   }
	xjmp L1946
L1945:
	.dbline 5381
; 	else{
	.dbline 5382
; 	   dolby_surround_ex = NOT_AVAILABLE;
	ldi R24,255
	sts _dolby_surround_ex,R24
	.dbline 5383
; 	   dolby_headphone = NOT_AVAILABLE;
	sts _dolby_headphone,R24
	.dbline 5384
; 	   ad_converter = NOT_AVAILABLE;
	sts _ad_converter,R24
	.dbline 5385
; 	   dynamic_range_gain = NOT_AVAILABLE;
	sts _dynamic_range_gain,R24
	.dbline 5386
; 	   compression_gain = NOT_AVAILABLE;
	sts _compression_gain,R24
	.dbline 5387
; 	   }
L1946:
	.dbline 5389
; 	   
; 	if (RAW_audio_production_info1 != 0){
	lds R2,_RAW_audio_production_info1
	tst R2
	breq L1951
	.dbline 5389
	.dbline 5390
; 	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level1);
	lds R16,_RAW_DD_mix_level1
	xcall _Dolby_MixLevel_Conversion
	sts _mixlevel,R16
	.dbline 5391
; 	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type1);
	lds R16,_RAW_DD_room_type1
	xcall _Dolby_RoomType_Conversion
	sts _room_type,R16
	.dbline 5392
; 	   }
	xjmp L1952
L1951:
	.dbline 5393
; 	else{
	.dbline 5394
; 	   mixlevel = NOT_AVAILABLE;
	ldi R24,255
	sts _mixlevel,R24
	.dbline 5395
; 	   room_type = NOT_AVAILABLE;
	sts _room_type,R24
	.dbline 5396
; 	   }	
L1952:
	.dbline 5397
; 	}
L1939:
	.dbline 5398
;  if (ProgramNumber == NO2){
	lds R24,_ProgramNumber
	cpi R24,50
	breq X71
	xjmp L1953
X71:
	.dbline 5398
	.dbline 5399
;  	Dolby_Dialogue_Normalization_Conversion2();
	xcall _Dolby_Dialogue_Normalization_Conversion2
	.dbline 5400
; 	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel2);
	lds R16,_RAW_center_mixlevel2
	xcall _Center_Mixlevel_Conversion
	sts _center_mixlevel,R16
	.dbline 5401
; 	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel2);
	lds R16,_RAW_surround_mixlevel2
	xcall _Surround_Mixlevel_Conversion
	sts _surround_mixlevel,R16
	.dbline 5402
; 	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode2);
	lds R16,_RAW_dolby_bitstream_mode2
	xcall _Dolby_Bitstream_Conversion
	sts _dolby_bitstream_mode,R16
	.dbline 5403
; 	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode2);
	lds R16,_RAW_dolby_surround_mode2
	xcall _Dolby_Surround_Conversion
	sts _dolby_surround_mode,R16
	.dbline 5404
; 	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation2);
	lds R16,_RAW_rf_overmodulation2
	xcall _RF_Overmodulation_Conversion
	sts _rf_overmodulation,R16
	.dbline 5405
; 	begin_gain = Begin_Gain_Conversion(RAW_begin_gain2_1, RAW_begin_gain2_2);
	lds R18,_RAW_begin_gain2_2
	lds R16,_RAW_begin_gain2_1
	xcall _Begin_Gain_Conversion
	sts _begin_gain+1,R17
	sts _begin_gain,R16
	.dbline 5406
; 	end_gain = End_Gain_Conversion(RAW_end_gain2_1, RAW_end_gain2_2);
	lds R18,_RAW_end_gain2_2
	lds R16,_RAW_end_gain2_1
	xcall _End_Gain_Conversion
	sts _end_gain+1,R17
	sts _end_gain,R16
	.dbline 5407
; 	original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream2);
	lds R16,_RAW_original_bitstream2
	xcall _Original_Bitstream_Conversion
	sts _original_bitstream,R16
	.dbline 5408
; 	copyright = Copyright_Conversion(RAW_copyright2);
	lds R16,_RAW_copyright2
	xcall _Copyright_Conversion
	sts _copyright,R16
	.dbline 5409
; 	DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter2);
	lds R16,_RAW_DC_highpass_filter2
	xcall _DC_Highpass_Filter_Conversion
	sts _DC_highpass_filter,R16
	.dbline 5410
; 	bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter2);
	lds R16,_RAW_bandwidth_lowpass_filter2
	xcall _Bandwidth_Lowpass_Filter_Conversion
	sts _bandwidth_lowpass_filter,R16
	.dbline 5411
; 	LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter2);
	lds R16,_RAW_LFE_lowpass_filter2
	xcall _LFE_Lowpass_Filter_Conversion
	sts _LFE_lowpass_filter,R16
	.dbline 5412
; 	surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn2);
	lds R16,_RAW_surround_3db_attn2
	xcall _Surround_3db_Attn_Conversion
	sts _surround_3db_attn,R16
	.dbline 5413
; 	surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift2);
	lds R16,_RAW_surround_90_phase_shift2
	xcall _Surround_Phase_Shift_Conversion
	sts _surround_90_phase_shift,R16
	.dbline 5416
; 	 
; 	
; 	if (RAW_extra_bitstream_mode1_2 != 0){
	lds R2,_RAW_extra_bitstream_mode1_2
	tst R2
	breq L1955
	.dbline 5416
	.dbline 5417
; 	   DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix2);
	lds R16,_RAW_DD_stereo_downmix2
	xcall _Dolby_Stereo_Downmix_Conversion
	sts _DD_stereo_downmix,R16
	.dbline 5418
; 	   if (DD_stereo_downmix != 0){
	tst R16
	breq L1957
	.dbline 5418
	.dbline 5419
; 	   	  DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix2);
	lds R16,_RAW_DD_lt_rt_surround_mix2
	xcall _Dolby_Lt_Rt_Surround_Conversion
	sts _DD_lt_rt_surround_mix,R16
	.dbline 5420
; 	   	  DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix2);
	lds R16,_RAW_DD_lt_rt_center_mix2
	xcall _Dolby_Lt_Rt_Center_Conversion
	sts _DD_lt_rt_center_mix,R16
	.dbline 5421
; 	   	  DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix2);
	lds R16,_RAW_DD_lo_ro_center_mix2
	xcall _Dolby_Lo_Ro_Center_Conversion
	sts _DD_lo_ro_center_mix,R16
	.dbline 5422
; 	   	  DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix2);
	lds R16,_RAW_DD_lo_ro_surround_mix2
	xcall _Dolby_Lo_Ro_Surround_Conversion
	sts _DD_lo_ro_surround_mix,R16
	.dbline 5423
; 		  }
	xjmp L1956
L1957:
	.dbline 5424
; 	   else{
	.dbline 5425
; 	   	  DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5426
; 	   	  DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5427
; 	   	  DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5428
; 	   	  DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5429
; 	   	  }
	.dbline 5430
; 	   }
	xjmp L1956
L1955:
	.dbline 5431
; 	else{
	.dbline 5432
; 	   DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5433
; 	   DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5434
; 	   DD_stereo_downmix = NOT_AVAILABLE;
	sts _DD_stereo_downmix,R24
	.dbline 5435
; 	   DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5436
; 	   DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5437
; 	   }
L1956:
	.dbline 5439
; 	   
; 	if (RAW_extra_bitstream_mode2_2 != 0){
	lds R2,_RAW_extra_bitstream_mode2_2
	tst R2
	breq L1959
	.dbline 5439
	.dbline 5440
; 	   dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex2);
	lds R16,_RAW_dolby_surround_ex2
	xcall _Dolby_Surround_Ex_Conversion
	sts _dolby_surround_ex,R16
	.dbline 5441
; 	   dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone2);
	lds R16,_RAW_dolby_headphone2
	xcall _Dolby_Headphone_Conversion
	sts _dolby_headphone,R16
	.dbline 5442
; 	   ad_converter = AD_Converter_Conversion(RAW_ad_converter2);
	lds R16,_RAW_ad_converter2
	xcall _AD_Converter_Conversion
	sts _ad_converter,R16
	.dbline 5443
; 	   if (RAW_dynamic_range_gain_exist2 != 0)
	lds R2,_RAW_dynamic_range_gain_exist2
	tst R2
	breq L1961
	.dbline 5444
; 	   	  dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain2);
	lds R16,_RAW_dynamic_range_gain2
	xcall _Dynamic_Range_Gain_Conversion
	sts _dynamic_range_gain,R16
	xjmp L1962
L1961:
	.dbline 5446
; 	   else
; 	   	  dynamic_range_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _dynamic_range_gain,R24
L1962:
	.dbline 5448
; 		  
; 	   if (RAW_compression_gain_exist2 != 0)
	lds R2,_RAW_compression_gain_exist2
	tst R2
	breq L1963
	.dbline 5449
; 	   	  compression_gain = Compression_Gain_Conversion(RAW_compression_gain2);
	lds R16,_RAW_compression_gain2
	xcall _Compression_Gain_Conversion
	sts _compression_gain,R16
	xjmp L1960
L1963:
	.dbline 5451
; 	   else
; 	   	  compression_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _compression_gain,R24
	.dbline 5452
; 	   }
	xjmp L1960
L1959:
	.dbline 5453
; 	else{
	.dbline 5454
; 	   dolby_surround_ex = NOT_AVAILABLE;
	ldi R24,255
	sts _dolby_surround_ex,R24
	.dbline 5455
; 	   dolby_headphone = NOT_AVAILABLE;
	sts _dolby_headphone,R24
	.dbline 5456
; 	   ad_converter = NOT_AVAILABLE;
	sts _ad_converter,R24
	.dbline 5457
; 	   dynamic_range_gain = NOT_AVAILABLE;
	sts _dynamic_range_gain,R24
	.dbline 5458
; 	   compression_gain = NOT_AVAILABLE;
	sts _compression_gain,R24
	.dbline 5459
; 	   }
L1960:
	.dbline 5461
; 	   
; 	if (RAW_audio_production_info2 != 0){
	lds R2,_RAW_audio_production_info2
	tst R2
	breq L1965
	.dbline 5461
	.dbline 5462
; 	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level2);
	lds R16,_RAW_DD_mix_level2
	xcall _Dolby_MixLevel_Conversion
	sts _mixlevel,R16
	.dbline 5463
; 	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type2);
	lds R16,_RAW_DD_room_type2
	xcall _Dolby_RoomType_Conversion
	sts _room_type,R16
	.dbline 5464
; 	   }
	xjmp L1966
L1965:
	.dbline 5465
; 	else{
	.dbline 5466
; 	   mixlevel = NOT_AVAILABLE;
	ldi R24,255
	sts _mixlevel,R24
	.dbline 5467
; 	   room_type = NOT_AVAILABLE;
	sts _room_type,R24
	.dbline 5468
; 	   }
L1966:
	.dbline 5469
; 	}
L1953:
	.dbline 5470
;  if (ProgramNumber == NO3){
	lds R24,_ProgramNumber
	cpi R24,51
	breq X72
	xjmp L1967
X72:
	.dbline 5470
	.dbline 5471
;  	Dolby_Dialogue_Normalization_Conversion3();
	xcall _Dolby_Dialogue_Normalization_Conversion3
	.dbline 5472
; 	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel3);
	lds R16,_RAW_center_mixlevel3
	xcall _Center_Mixlevel_Conversion
	sts _center_mixlevel,R16
	.dbline 5473
; 	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel3);
	lds R16,_RAW_surround_mixlevel3
	xcall _Surround_Mixlevel_Conversion
	sts _surround_mixlevel,R16
	.dbline 5474
; 	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode3);
	lds R16,_RAW_dolby_bitstream_mode3
	xcall _Dolby_Bitstream_Conversion
	sts _dolby_bitstream_mode,R16
	.dbline 5475
; 	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode3);
	lds R16,_RAW_dolby_surround_mode3
	xcall _Dolby_Surround_Conversion
	sts _dolby_surround_mode,R16
	.dbline 5476
; 	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation3);
	lds R16,_RAW_rf_overmodulation3
	xcall _RF_Overmodulation_Conversion
	sts _rf_overmodulation,R16
	.dbline 5477
; 	begin_gain = Begin_Gain_Conversion(RAW_begin_gain3_1, RAW_begin_gain3_2);
	lds R18,_RAW_begin_gain3_2
	lds R16,_RAW_begin_gain3_1
	xcall _Begin_Gain_Conversion
	sts _begin_gain+1,R17
	sts _begin_gain,R16
	.dbline 5478
; 	end_gain = End_Gain_Conversion(RAW_end_gain3_1, RAW_end_gain3_2);
	lds R18,_RAW_end_gain3_2
	lds R16,_RAW_end_gain3_1
	xcall _End_Gain_Conversion
	sts _end_gain+1,R17
	sts _end_gain,R16
	.dbline 5479
; 	original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream3);
	lds R16,_RAW_original_bitstream3
	xcall _Original_Bitstream_Conversion
	sts _original_bitstream,R16
	.dbline 5480
; 	copyright = Copyright_Conversion(RAW_copyright3);
	lds R16,_RAW_copyright3
	xcall _Copyright_Conversion
	sts _copyright,R16
	.dbline 5481
; 	DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter3);
	lds R16,_RAW_DC_highpass_filter3
	xcall _DC_Highpass_Filter_Conversion
	sts _DC_highpass_filter,R16
	.dbline 5482
; 	bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter3);
	lds R16,_RAW_bandwidth_lowpass_filter3
	xcall _Bandwidth_Lowpass_Filter_Conversion
	sts _bandwidth_lowpass_filter,R16
	.dbline 5483
; 	LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter3);
	lds R16,_RAW_LFE_lowpass_filter3
	xcall _LFE_Lowpass_Filter_Conversion
	sts _LFE_lowpass_filter,R16
	.dbline 5484
; 	surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn3);
	lds R16,_RAW_surround_3db_attn3
	xcall _Surround_3db_Attn_Conversion
	sts _surround_3db_attn,R16
	.dbline 5485
; 	surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift3);
	lds R16,_RAW_surround_90_phase_shift3
	xcall _Surround_Phase_Shift_Conversion
	sts _surround_90_phase_shift,R16
	.dbline 5487
; 	   
; 	if (RAW_extra_bitstream_mode1_3 != 0){
	lds R2,_RAW_extra_bitstream_mode1_3
	tst R2
	breq L1969
	.dbline 5487
	.dbline 5488
; 	   DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix3);
	lds R16,_RAW_DD_stereo_downmix3
	xcall _Dolby_Stereo_Downmix_Conversion
	sts _DD_stereo_downmix,R16
	.dbline 5489
; 	   if (DD_stereo_downmix != 0){
	tst R16
	breq L1971
	.dbline 5489
	.dbline 5490
; 	   	  DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix3);
	lds R16,_RAW_DD_lt_rt_surround_mix3
	xcall _Dolby_Lt_Rt_Surround_Conversion
	sts _DD_lt_rt_surround_mix,R16
	.dbline 5491
; 	   	  DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix3);
	lds R16,_RAW_DD_lt_rt_center_mix3
	xcall _Dolby_Lt_Rt_Center_Conversion
	sts _DD_lt_rt_center_mix,R16
	.dbline 5492
; 	   	  DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix3);
	lds R16,_RAW_DD_lo_ro_center_mix3
	xcall _Dolby_Lo_Ro_Center_Conversion
	sts _DD_lo_ro_center_mix,R16
	.dbline 5493
; 	   	  DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix3);
	lds R16,_RAW_DD_lo_ro_surround_mix3
	xcall _Dolby_Lo_Ro_Surround_Conversion
	sts _DD_lo_ro_surround_mix,R16
	.dbline 5494
; 	   	  }
	xjmp L1970
L1971:
	.dbline 5495
; 	   else{
	.dbline 5496
; 	   	  DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5497
; 	   	  DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5498
; 	   	  DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5499
; 	   	  DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5500
; 	   	  }
	.dbline 5501
; 	   }	
	xjmp L1970
L1969:
	.dbline 5502
; 	else{
	.dbline 5503
; 	   DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5504
; 	   DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5505
; 	   DD_stereo_downmix = NOT_AVAILABLE;
	sts _DD_stereo_downmix,R24
	.dbline 5506
; 	   DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5507
; 	   DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5508
; 	   }
L1970:
	.dbline 5510
; 	   
; 	if (RAW_extra_bitstream_mode2_3 != 0){
	lds R2,_RAW_extra_bitstream_mode2_3
	tst R2
	breq L1973
	.dbline 5510
	.dbline 5511
; 	   dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex3);
	lds R16,_RAW_dolby_surround_ex3
	xcall _Dolby_Surround_Ex_Conversion
	sts _dolby_surround_ex,R16
	.dbline 5512
; 	   dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone3);
	lds R16,_RAW_dolby_headphone3
	xcall _Dolby_Headphone_Conversion
	sts _dolby_headphone,R16
	.dbline 5513
; 	   ad_converter = AD_Converter_Conversion(RAW_ad_converter3);
	lds R16,_RAW_ad_converter3
	xcall _AD_Converter_Conversion
	sts _ad_converter,R16
	.dbline 5514
; 	   if (RAW_dynamic_range_gain_exist3 != 0)
	lds R2,_RAW_dynamic_range_gain_exist3
	tst R2
	breq L1975
	.dbline 5515
; 	   	  dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain3);
	lds R16,_RAW_dynamic_range_gain3
	xcall _Dynamic_Range_Gain_Conversion
	sts _dynamic_range_gain,R16
	xjmp L1976
L1975:
	.dbline 5517
; 	   else
; 	   	  dynamic_range_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _dynamic_range_gain,R24
L1976:
	.dbline 5519
; 		  
; 	   if (RAW_compression_gain_exist3 != 0)
	lds R2,_RAW_compression_gain_exist3
	tst R2
	breq L1977
	.dbline 5520
; 	   	  compression_gain = Compression_Gain_Conversion(RAW_compression_gain3);
	lds R16,_RAW_compression_gain3
	xcall _Compression_Gain_Conversion
	sts _compression_gain,R16
	xjmp L1974
L1977:
	.dbline 5522
; 	   else
; 	   	  compression_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _compression_gain,R24
	.dbline 5523
; 	   }
	xjmp L1974
L1973:
	.dbline 5525
; 	
; 	else{
	.dbline 5526
; 	   dolby_surround_ex = NOT_AVAILABLE;
	ldi R24,255
	sts _dolby_surround_ex,R24
	.dbline 5527
; 	   dolby_headphone = NOT_AVAILABLE;
	sts _dolby_headphone,R24
	.dbline 5528
; 	   ad_converter = NOT_AVAILABLE;
	sts _ad_converter,R24
	.dbline 5529
; 	   dynamic_range_gain = NOT_AVAILABLE;
	sts _dynamic_range_gain,R24
	.dbline 5530
; 	   compression_gain = NOT_AVAILABLE;
	sts _compression_gain,R24
	.dbline 5531
; 	   }
L1974:
	.dbline 5532
; 	if (RAW_audio_production_info3 != 0){
	lds R2,_RAW_audio_production_info3
	tst R2
	breq L1979
	.dbline 5532
	.dbline 5533
; 	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level3);
	lds R16,_RAW_DD_mix_level3
	xcall _Dolby_MixLevel_Conversion
	sts _mixlevel,R16
	.dbline 5534
; 	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type3);
	lds R16,_RAW_DD_room_type3
	xcall _Dolby_RoomType_Conversion
	sts _room_type,R16
	.dbline 5535
; 	   }
	xjmp L1980
L1979:
	.dbline 5536
; 	else{
	.dbline 5537
; 	   mixlevel = NOT_AVAILABLE;
	ldi R24,255
	sts _mixlevel,R24
	.dbline 5538
; 	   room_type = NOT_AVAILABLE;
	sts _room_type,R24
	.dbline 5539
; 	   }
L1980:
	.dbline 5541
; 	
; 	}
L1967:
	.dbline 5542
;  if (ProgramNumber == NO4){
	lds R24,_ProgramNumber
	cpi R24,52
	breq X73
	xjmp L1981
X73:
	.dbline 5542
	.dbline 5543
;  	Dolby_Dialogue_Normalization_Conversion4();
	xcall _Dolby_Dialogue_Normalization_Conversion4
	.dbline 5544
; 	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel4);
	lds R16,_RAW_center_mixlevel4
	xcall _Center_Mixlevel_Conversion
	sts _center_mixlevel,R16
	.dbline 5545
; 	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel4);
	lds R16,_RAW_surround_mixlevel4
	xcall _Surround_Mixlevel_Conversion
	sts _surround_mixlevel,R16
	.dbline 5546
; 	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode4);
	lds R16,_RAW_dolby_bitstream_mode4
	xcall _Dolby_Bitstream_Conversion
	sts _dolby_bitstream_mode,R16
	.dbline 5547
; 	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode4);
	lds R16,_RAW_dolby_surround_mode4
	xcall _Dolby_Surround_Conversion
	sts _dolby_surround_mode,R16
	.dbline 5548
; 	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation4);
	lds R16,_RAW_rf_overmodulation4
	xcall _RF_Overmodulation_Conversion
	sts _rf_overmodulation,R16
	.dbline 5549
; 	begin_gain = Begin_Gain_Conversion(RAW_begin_gain4_1, RAW_begin_gain4_2);
	lds R18,_RAW_begin_gain4_2
	lds R16,_RAW_begin_gain4_1
	xcall _Begin_Gain_Conversion
	sts _begin_gain+1,R17
	sts _begin_gain,R16
	.dbline 5550
; 	end_gain = End_Gain_Conversion(RAW_end_gain4_1, RAW_end_gain4_2);
	lds R18,_RAW_end_gain4_2
	lds R16,_RAW_end_gain4_1
	xcall _End_Gain_Conversion
	sts _end_gain+1,R17
	sts _end_gain,R16
	.dbline 5551
; 	original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream4);
	lds R16,_RAW_original_bitstream4
	xcall _Original_Bitstream_Conversion
	sts _original_bitstream,R16
	.dbline 5552
; 	copyright = Copyright_Conversion(RAW_copyright4);
	lds R16,_RAW_copyright4
	xcall _Copyright_Conversion
	sts _copyright,R16
	.dbline 5553
; 	DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter4);
	lds R16,_RAW_DC_highpass_filter4
	xcall _DC_Highpass_Filter_Conversion
	sts _DC_highpass_filter,R16
	.dbline 5554
; 	bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter4);
	lds R16,_RAW_bandwidth_lowpass_filter4
	xcall _Bandwidth_Lowpass_Filter_Conversion
	sts _bandwidth_lowpass_filter,R16
	.dbline 5555
; 	LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter4);
	lds R16,_RAW_LFE_lowpass_filter4
	xcall _LFE_Lowpass_Filter_Conversion
	sts _LFE_lowpass_filter,R16
	.dbline 5556
; 	surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn4);
	lds R16,_RAW_surround_3db_attn4
	xcall _Surround_3db_Attn_Conversion
	sts _surround_3db_attn,R16
	.dbline 5557
; 	surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift4);
	lds R16,_RAW_surround_90_phase_shift4
	xcall _Surround_Phase_Shift_Conversion
	sts _surround_90_phase_shift,R16
	.dbline 5559
; 	   
; 	if (RAW_extra_bitstream_mode1_4 != 0){
	lds R2,_RAW_extra_bitstream_mode1_4
	tst R2
	breq L1983
	.dbline 5559
	.dbline 5560
; 	   DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix4);
	lds R16,_RAW_DD_stereo_downmix4
	xcall _Dolby_Stereo_Downmix_Conversion
	sts _DD_stereo_downmix,R16
	.dbline 5561
; 	   if (DD_stereo_downmix != 0){
	tst R16
	breq L1985
	.dbline 5561
	.dbline 5562
; 	   	  DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix4);
	lds R16,_RAW_DD_lt_rt_surround_mix4
	xcall _Dolby_Lt_Rt_Surround_Conversion
	sts _DD_lt_rt_surround_mix,R16
	.dbline 5563
; 	   	  DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix4);
	lds R16,_RAW_DD_lt_rt_center_mix4
	xcall _Dolby_Lt_Rt_Center_Conversion
	sts _DD_lt_rt_center_mix,R16
	.dbline 5564
; 	   	  DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix4);
	lds R16,_RAW_DD_lo_ro_center_mix4
	xcall _Dolby_Lo_Ro_Center_Conversion
	sts _DD_lo_ro_center_mix,R16
	.dbline 5565
; 	   	  DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix4);
	lds R16,_RAW_DD_lo_ro_surround_mix4
	xcall _Dolby_Lo_Ro_Surround_Conversion
	sts _DD_lo_ro_surround_mix,R16
	.dbline 5566
; 		  }
	xjmp L1984
L1985:
	.dbline 5567
; 	   else{
	.dbline 5568
; 	      DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5569
; 	   	  DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5570
; 	   	  DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5571
; 	   	  DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5572
; 	   	  }
	.dbline 5573
; 	   }
	xjmp L1984
L1983:
	.dbline 5574
; 	else{
	.dbline 5575
; 	   DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5576
; 	   DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5577
; 	   DD_stereo_downmix = NOT_AVAILABLE;
	sts _DD_stereo_downmix,R24
	.dbline 5578
; 	   DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5579
; 	   DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5580
; 	   }
L1984:
	.dbline 5582
; 	   
; 	if (RAW_extra_bitstream_mode2_4 != 0){
	lds R2,_RAW_extra_bitstream_mode2_4
	tst R2
	breq L1987
	.dbline 5582
	.dbline 5583
; 	   dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex4);
	lds R16,_RAW_dolby_surround_ex4
	xcall _Dolby_Surround_Ex_Conversion
	sts _dolby_surround_ex,R16
	.dbline 5584
; 	   dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone4);
	lds R16,_RAW_dolby_headphone4
	xcall _Dolby_Headphone_Conversion
	sts _dolby_headphone,R16
	.dbline 5585
; 	   ad_converter = AD_Converter_Conversion(RAW_ad_converter4);
	lds R16,_RAW_ad_converter4
	xcall _AD_Converter_Conversion
	sts _ad_converter,R16
	.dbline 5586
; 	   if (RAW_dynamic_range_gain_exist4 != 0)
	lds R2,_RAW_dynamic_range_gain_exist4
	tst R2
	breq L1989
	.dbline 5587
; 	   	  dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain4);
	lds R16,_RAW_dynamic_range_gain4
	xcall _Dynamic_Range_Gain_Conversion
	sts _dynamic_range_gain,R16
	xjmp L1990
L1989:
	.dbline 5589
; 	   else
; 	   	  dynamic_range_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _dynamic_range_gain,R24
L1990:
	.dbline 5591
; 		  
; 	   if (RAW_compression_gain_exist4 != 0)
	lds R2,_RAW_compression_gain_exist4
	tst R2
	breq L1991
	.dbline 5592
; 	   	  compression_gain = Compression_Gain_Conversion(RAW_compression_gain4);
	lds R16,_RAW_compression_gain4
	xcall _Compression_Gain_Conversion
	sts _compression_gain,R16
	xjmp L1988
L1991:
	.dbline 5594
; 	   else
; 	   	  compression_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _compression_gain,R24
	.dbline 5595
; 	   }
	xjmp L1988
L1987:
	.dbline 5596
; 	else{
	.dbline 5597
; 	   dolby_surround_ex = NOT_AVAILABLE;
	ldi R24,255
	sts _dolby_surround_ex,R24
	.dbline 5598
; 	   dolby_headphone = NOT_AVAILABLE;
	sts _dolby_headphone,R24
	.dbline 5599
; 	   ad_converter = NOT_AVAILABLE;
	sts _ad_converter,R24
	.dbline 5600
; 	   dynamic_range_gain = NOT_AVAILABLE;
	sts _dynamic_range_gain,R24
	.dbline 5601
; 	   compression_gain = NOT_AVAILABLE;
	sts _compression_gain,R24
	.dbline 5602
; 	   }
L1988:
	.dbline 5604
; 	
; 	if (RAW_audio_production_info4 != 0){
	lds R2,_RAW_audio_production_info4
	tst R2
	breq L1993
	.dbline 5604
	.dbline 5605
; 	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level4);
	lds R16,_RAW_DD_mix_level4
	xcall _Dolby_MixLevel_Conversion
	sts _mixlevel,R16
	.dbline 5606
; 	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type4);
	lds R16,_RAW_DD_room_type4
	xcall _Dolby_RoomType_Conversion
	sts _room_type,R16
	.dbline 5607
; 	   }
	xjmp L1994
L1993:
	.dbline 5608
; 	else{
	.dbline 5609
; 	   mixlevel = NOT_AVAILABLE;
	ldi R24,255
	sts _mixlevel,R24
	.dbline 5610
; 	   room_type = NOT_AVAILABLE;
	sts _room_type,R24
	.dbline 5611
; 	   }
L1994:
	.dbline 5612
; 	}
L1981:
	.dbline 5613
;  if (ProgramNumber == NO5){
	lds R24,_ProgramNumber
	cpi R24,53
	breq X74
	xjmp L1995
X74:
	.dbline 5613
	.dbline 5614
;  	Dolby_Dialogue_Normalization_Conversion5();
	xcall _Dolby_Dialogue_Normalization_Conversion5
	.dbline 5615
; 	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel5);
	lds R16,_RAW_center_mixlevel5
	xcall _Center_Mixlevel_Conversion
	sts _center_mixlevel,R16
	.dbline 5616
; 	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel5);
	lds R16,_RAW_surround_mixlevel5
	xcall _Surround_Mixlevel_Conversion
	sts _surround_mixlevel,R16
	.dbline 5617
; 	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode5);
	lds R16,_RAW_dolby_bitstream_mode5
	xcall _Dolby_Bitstream_Conversion
	sts _dolby_bitstream_mode,R16
	.dbline 5618
; 	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode5);
	lds R16,_RAW_dolby_surround_mode5
	xcall _Dolby_Surround_Conversion
	sts _dolby_surround_mode,R16
	.dbline 5619
; 	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation5);
	lds R16,_RAW_rf_overmodulation5
	xcall _RF_Overmodulation_Conversion
	sts _rf_overmodulation,R16
	.dbline 5620
; 	begin_gain = Begin_Gain_Conversion(RAW_begin_gain5_1, RAW_begin_gain5_2);
	lds R18,_RAW_begin_gain5_2
	lds R16,_RAW_begin_gain5_1
	xcall _Begin_Gain_Conversion
	sts _begin_gain+1,R17
	sts _begin_gain,R16
	.dbline 5621
; 	end_gain = End_Gain_Conversion(RAW_end_gain5_1, RAW_end_gain5_2);
	lds R18,_RAW_end_gain5_2
	lds R16,_RAW_end_gain5_1
	xcall _End_Gain_Conversion
	sts _end_gain+1,R17
	sts _end_gain,R16
	.dbline 5622
; 	original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream5);
	lds R16,_RAW_original_bitstream5
	xcall _Original_Bitstream_Conversion
	sts _original_bitstream,R16
	.dbline 5623
; 	copyright = Copyright_Conversion(RAW_copyright5);
	lds R16,_RAW_copyright5
	xcall _Copyright_Conversion
	sts _copyright,R16
	.dbline 5624
; 	DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter5);
	lds R16,_RAW_DC_highpass_filter5
	xcall _DC_Highpass_Filter_Conversion
	sts _DC_highpass_filter,R16
	.dbline 5625
; 	bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter5);
	lds R16,_RAW_bandwidth_lowpass_filter5
	xcall _Bandwidth_Lowpass_Filter_Conversion
	sts _bandwidth_lowpass_filter,R16
	.dbline 5626
; 	LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter5);
	lds R16,_RAW_LFE_lowpass_filter5
	xcall _LFE_Lowpass_Filter_Conversion
	sts _LFE_lowpass_filter,R16
	.dbline 5627
; 	surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn5);
	lds R16,_RAW_surround_3db_attn5
	xcall _Surround_3db_Attn_Conversion
	sts _surround_3db_attn,R16
	.dbline 5628
; 	surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift5);
	lds R16,_RAW_surround_90_phase_shift5
	xcall _Surround_Phase_Shift_Conversion
	sts _surround_90_phase_shift,R16
	.dbline 5630
; 	   
; 	if (RAW_extra_bitstream_mode1_5 != 0){
	lds R2,_RAW_extra_bitstream_mode1_5
	tst R2
	breq L1997
	.dbline 5630
	.dbline 5631
; 	   DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix5);
	lds R16,_RAW_DD_stereo_downmix5
	xcall _Dolby_Stereo_Downmix_Conversion
	sts _DD_stereo_downmix,R16
	.dbline 5632
; 	   if (DD_stereo_downmix != 0){
	tst R16
	breq L1999
	.dbline 5632
	.dbline 5633
; 	   	  DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix5);
	lds R16,_RAW_DD_lt_rt_surround_mix5
	xcall _Dolby_Lt_Rt_Surround_Conversion
	sts _DD_lt_rt_surround_mix,R16
	.dbline 5634
; 	   	  DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix5);
	lds R16,_RAW_DD_lt_rt_center_mix5
	xcall _Dolby_Lt_Rt_Center_Conversion
	sts _DD_lt_rt_center_mix,R16
	.dbline 5635
; 	   	  DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix5);
	lds R16,_RAW_DD_lo_ro_center_mix5
	xcall _Dolby_Lo_Ro_Center_Conversion
	sts _DD_lo_ro_center_mix,R16
	.dbline 5636
; 	   	  DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix5);
	lds R16,_RAW_DD_lo_ro_surround_mix5
	xcall _Dolby_Lo_Ro_Surround_Conversion
	sts _DD_lo_ro_surround_mix,R16
	.dbline 5637
; 	   	  }
	xjmp L1998
L1999:
	.dbline 5638
; 	   else{
	.dbline 5639
; 	      DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5640
; 	   	  DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5641
; 	   	  DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5642
; 	   	  DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5643
; 	   	  }
	.dbline 5644
; 	   }
	xjmp L1998
L1997:
	.dbline 5645
; 	else{
	.dbline 5646
; 	   DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5647
; 	   DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5648
; 	   DD_stereo_downmix = NOT_AVAILABLE;
	sts _DD_stereo_downmix,R24
	.dbline 5649
; 	   DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5650
; 	   DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5651
; 	   }
L1998:
	.dbline 5653
; 	   
; 	if (RAW_extra_bitstream_mode2_5 != 0){
	lds R2,_RAW_extra_bitstream_mode2_5
	tst R2
	breq L2001
	.dbline 5653
	.dbline 5654
; 	   dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex5);
	lds R16,_RAW_dolby_surround_ex5
	xcall _Dolby_Surround_Ex_Conversion
	sts _dolby_surround_ex,R16
	.dbline 5655
; 	   dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone5);
	lds R16,_RAW_dolby_headphone5
	xcall _Dolby_Headphone_Conversion
	sts _dolby_headphone,R16
	.dbline 5656
; 	   ad_converter = AD_Converter_Conversion(RAW_ad_converter5);
	lds R16,_RAW_ad_converter5
	xcall _AD_Converter_Conversion
	sts _ad_converter,R16
	.dbline 5657
; 	   if (RAW_dynamic_range_gain_exist5 != 0)
	lds R2,_RAW_dynamic_range_gain_exist5
	tst R2
	breq L2003
	.dbline 5658
; 	   	  dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain5);
	lds R16,_RAW_dynamic_range_gain5
	xcall _Dynamic_Range_Gain_Conversion
	sts _dynamic_range_gain,R16
	xjmp L2004
L2003:
	.dbline 5660
; 	   else
; 	   	  dynamic_range_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _dynamic_range_gain,R24
L2004:
	.dbline 5662
; 		  
; 	   if (RAW_compression_gain_exist5 != 0)
	lds R2,_RAW_compression_gain_exist5
	tst R2
	breq L2005
	.dbline 5663
; 	   	  compression_gain = Compression_Gain_Conversion(RAW_compression_gain5);
	lds R16,_RAW_compression_gain5
	xcall _Compression_Gain_Conversion
	sts _compression_gain,R16
	xjmp L2002
L2005:
	.dbline 5665
; 	   else
; 	   	  compression_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _compression_gain,R24
	.dbline 5666
; 	   }
	xjmp L2002
L2001:
	.dbline 5667
; 	else{
	.dbline 5668
; 	   dolby_surround_ex = NOT_AVAILABLE;
	ldi R24,255
	sts _dolby_surround_ex,R24
	.dbline 5669
; 	   dolby_headphone = NOT_AVAILABLE;
	sts _dolby_headphone,R24
	.dbline 5670
; 	   ad_converter = NOT_AVAILABLE;
	sts _ad_converter,R24
	.dbline 5671
; 	   dynamic_range_gain = NOT_AVAILABLE;
	sts _dynamic_range_gain,R24
	.dbline 5672
; 	   compression_gain = NOT_AVAILABLE;
	sts _compression_gain,R24
	.dbline 5673
; 	   }
L2002:
	.dbline 5675
; 	   
; 	if (RAW_audio_production_info5 != 0){
	lds R2,_RAW_audio_production_info5
	tst R2
	breq L2007
	.dbline 5675
	.dbline 5676
; 	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level5);
	lds R16,_RAW_DD_mix_level5
	xcall _Dolby_MixLevel_Conversion
	sts _mixlevel,R16
	.dbline 5677
; 	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type5);
	lds R16,_RAW_DD_room_type5
	xcall _Dolby_RoomType_Conversion
	sts _room_type,R16
	.dbline 5678
; 	   }
	xjmp L2008
L2007:
	.dbline 5679
; 	else{
	.dbline 5680
; 	   mixlevel = NOT_AVAILABLE;
	ldi R24,255
	sts _mixlevel,R24
	.dbline 5681
; 	   room_type = NOT_AVAILABLE;
	sts _room_type,R24
	.dbline 5682
; 	   }
L2008:
	.dbline 5683
; 	}
L1995:
	.dbline 5684
;  if (ProgramNumber == NO6){
	lds R24,_ProgramNumber
	cpi R24,54
	breq X75
	xjmp L2009
X75:
	.dbline 5684
	.dbline 5685
;  	Dolby_Dialogue_Normalization_Conversion6();
	xcall _Dolby_Dialogue_Normalization_Conversion6
	.dbline 5686
; 	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel6);
	lds R16,_RAW_center_mixlevel6
	xcall _Center_Mixlevel_Conversion
	sts _center_mixlevel,R16
	.dbline 5687
; 	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel6);
	lds R16,_RAW_surround_mixlevel6
	xcall _Surround_Mixlevel_Conversion
	sts _surround_mixlevel,R16
	.dbline 5688
; 	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode6);
	lds R16,_RAW_dolby_bitstream_mode6
	xcall _Dolby_Bitstream_Conversion
	sts _dolby_bitstream_mode,R16
	.dbline 5689
; 	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode6);
	lds R16,_RAW_dolby_surround_mode6
	xcall _Dolby_Surround_Conversion
	sts _dolby_surround_mode,R16
	.dbline 5690
; 	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation6);
	lds R16,_RAW_rf_overmodulation6
	xcall _RF_Overmodulation_Conversion
	sts _rf_overmodulation,R16
	.dbline 5691
; 	begin_gain = Begin_Gain_Conversion(RAW_begin_gain6_1, RAW_begin_gain6_2);
	lds R18,_RAW_begin_gain6_2
	lds R16,_RAW_begin_gain6_1
	xcall _Begin_Gain_Conversion
	sts _begin_gain+1,R17
	sts _begin_gain,R16
	.dbline 5692
; 	end_gain = End_Gain_Conversion(RAW_end_gain6_1, RAW_end_gain6_2);
	lds R18,_RAW_end_gain6_2
	lds R16,_RAW_end_gain6_1
	xcall _End_Gain_Conversion
	sts _end_gain+1,R17
	sts _end_gain,R16
	.dbline 5693
; 	original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream6);
	lds R16,_RAW_original_bitstream6
	xcall _Original_Bitstream_Conversion
	sts _original_bitstream,R16
	.dbline 5694
; 	copyright = Copyright_Conversion(RAW_copyright6);
	lds R16,_RAW_copyright6
	xcall _Copyright_Conversion
	sts _copyright,R16
	.dbline 5695
; 	DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter6);
	lds R16,_RAW_DC_highpass_filter6
	xcall _DC_Highpass_Filter_Conversion
	sts _DC_highpass_filter,R16
	.dbline 5696
; 	bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter6);
	lds R16,_RAW_bandwidth_lowpass_filter6
	xcall _Bandwidth_Lowpass_Filter_Conversion
	sts _bandwidth_lowpass_filter,R16
	.dbline 5697
; 	LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter6);
	lds R16,_RAW_LFE_lowpass_filter6
	xcall _LFE_Lowpass_Filter_Conversion
	sts _LFE_lowpass_filter,R16
	.dbline 5698
; 	surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn6);
	lds R16,_RAW_surround_3db_attn6
	xcall _Surround_3db_Attn_Conversion
	sts _surround_3db_attn,R16
	.dbline 5699
; 	surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift6);
	lds R16,_RAW_surround_90_phase_shift6
	xcall _Surround_Phase_Shift_Conversion
	sts _surround_90_phase_shift,R16
	.dbline 5701
; 	   
; 	if (RAW_extra_bitstream_mode1_6 != 0){
	lds R2,_RAW_extra_bitstream_mode1_6
	tst R2
	breq L2011
	.dbline 5701
	.dbline 5702
; 	   DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix6);
	lds R16,_RAW_DD_stereo_downmix6
	xcall _Dolby_Stereo_Downmix_Conversion
	sts _DD_stereo_downmix,R16
	.dbline 5703
; 	   if (DD_stereo_downmix != 0){
	tst R16
	breq L2013
	.dbline 5703
	.dbline 5704
; 	   	  DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix6);
	lds R16,_RAW_DD_lt_rt_surround_mix6
	xcall _Dolby_Lt_Rt_Surround_Conversion
	sts _DD_lt_rt_surround_mix,R16
	.dbline 5705
; 	   	  DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix6);
	lds R16,_RAW_DD_lt_rt_center_mix6
	xcall _Dolby_Lt_Rt_Center_Conversion
	sts _DD_lt_rt_center_mix,R16
	.dbline 5706
; 	   	  DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix6);
	lds R16,_RAW_DD_lo_ro_center_mix6
	xcall _Dolby_Lo_Ro_Center_Conversion
	sts _DD_lo_ro_center_mix,R16
	.dbline 5707
; 	   	  DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix6);
	lds R16,_RAW_DD_lo_ro_surround_mix6
	xcall _Dolby_Lo_Ro_Surround_Conversion
	sts _DD_lo_ro_surround_mix,R16
	.dbline 5708
; 		  }
	xjmp L2012
L2013:
	.dbline 5709
; 	   else{
	.dbline 5710
; 	      DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5711
; 	   	  DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5712
; 	   	  DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5713
; 	   	  DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5714
; 	   	  }
	.dbline 5715
; 	   }
	xjmp L2012
L2011:
	.dbline 5716
; 	else{
	.dbline 5717
; 	   DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5718
; 	   DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5719
; 	   DD_stereo_downmix = NOT_AVAILABLE;
	sts _DD_stereo_downmix,R24
	.dbline 5720
; 	   DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5721
; 	   DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5722
; 	   }
L2012:
	.dbline 5724
; 	   
; 	if (RAW_extra_bitstream_mode2_6 != 0){
	lds R2,_RAW_extra_bitstream_mode2_6
	tst R2
	breq L2015
	.dbline 5724
	.dbline 5725
; 	   dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex6);
	lds R16,_RAW_dolby_surround_ex6
	xcall _Dolby_Surround_Ex_Conversion
	sts _dolby_surround_ex,R16
	.dbline 5726
; 	   dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone6);
	lds R16,_RAW_dolby_headphone6
	xcall _Dolby_Headphone_Conversion
	sts _dolby_headphone,R16
	.dbline 5727
; 	   ad_converter = AD_Converter_Conversion(RAW_ad_converter6);
	lds R16,_RAW_ad_converter6
	xcall _AD_Converter_Conversion
	sts _ad_converter,R16
	.dbline 5728
; 	   if (RAW_dynamic_range_gain_exist6 != 0)
	lds R2,_RAW_dynamic_range_gain_exist6
	tst R2
	breq L2017
	.dbline 5729
; 	   	  dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain6);
	lds R16,_RAW_dynamic_range_gain6
	xcall _Dynamic_Range_Gain_Conversion
	sts _dynamic_range_gain,R16
	xjmp L2018
L2017:
	.dbline 5731
; 	   else
; 	   	  dynamic_range_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _dynamic_range_gain,R24
L2018:
	.dbline 5733
; 		  
; 	   if (RAW_compression_gain_exist6 != 0)
	lds R2,_RAW_compression_gain_exist6
	tst R2
	breq L2019
	.dbline 5734
; 	   	  compression_gain = Compression_Gain_Conversion(RAW_compression_gain6);
	lds R16,_RAW_compression_gain6
	xcall _Compression_Gain_Conversion
	sts _compression_gain,R16
	xjmp L2016
L2019:
	.dbline 5736
; 	   else
; 	   	  compression_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _compression_gain,R24
	.dbline 5737
; 	   }
	xjmp L2016
L2015:
	.dbline 5738
; 	else{
	.dbline 5739
; 	   dolby_surround_ex = NOT_AVAILABLE;
	ldi R24,255
	sts _dolby_surround_ex,R24
	.dbline 5740
; 	   dolby_headphone = NOT_AVAILABLE;
	sts _dolby_headphone,R24
	.dbline 5741
; 	   ad_converter = NOT_AVAILABLE;
	sts _ad_converter,R24
	.dbline 5742
; 	   dynamic_range_gain = NOT_AVAILABLE;
	sts _dynamic_range_gain,R24
	.dbline 5743
; 	   compression_gain = NOT_AVAILABLE;
	sts _compression_gain,R24
	.dbline 5744
; 	   }
L2016:
	.dbline 5745
; 	if (RAW_audio_production_info6 != 0){
	lds R2,_RAW_audio_production_info6
	tst R2
	breq L2021
	.dbline 5745
	.dbline 5746
; 	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level6);
	lds R16,_RAW_DD_mix_level6
	xcall _Dolby_MixLevel_Conversion
	sts _mixlevel,R16
	.dbline 5747
; 	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type6);
	lds R16,_RAW_DD_room_type6
	xcall _Dolby_RoomType_Conversion
	sts _room_type,R16
	.dbline 5748
; 	   }
	xjmp L2022
L2021:
	.dbline 5749
; 	else{
	.dbline 5750
; 	   mixlevel = NOT_AVAILABLE;
	ldi R24,255
	sts _mixlevel,R24
	.dbline 5751
; 	   room_type = NOT_AVAILABLE;
	sts _room_type,R24
	.dbline 5752
; 	   }
L2022:
	.dbline 5753
; 	}
L2009:
	.dbline 5754
;  if (ProgramNumber == NO7){
	lds R24,_ProgramNumber
	cpi R24,55
	breq X76
	xjmp L2023
X76:
	.dbline 5754
	.dbline 5755
;  	Dolby_Dialogue_Normalization_Conversion7();
	xcall _Dolby_Dialogue_Normalization_Conversion7
	.dbline 5756
; 	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel7);
	lds R16,_RAW_center_mixlevel7
	xcall _Center_Mixlevel_Conversion
	sts _center_mixlevel,R16
	.dbline 5757
; 	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel7);
	lds R16,_RAW_surround_mixlevel7
	xcall _Surround_Mixlevel_Conversion
	sts _surround_mixlevel,R16
	.dbline 5758
; 	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode7);
	lds R16,_RAW_dolby_bitstream_mode7
	xcall _Dolby_Bitstream_Conversion
	sts _dolby_bitstream_mode,R16
	.dbline 5759
; 	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode7);
	lds R16,_RAW_dolby_surround_mode7
	xcall _Dolby_Surround_Conversion
	sts _dolby_surround_mode,R16
	.dbline 5760
; 	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation7);
	lds R16,_RAW_rf_overmodulation7
	xcall _RF_Overmodulation_Conversion
	sts _rf_overmodulation,R16
	.dbline 5761
; 	begin_gain = Begin_Gain_Conversion(RAW_begin_gain7_1, RAW_begin_gain7_2);
	lds R18,_RAW_begin_gain7_2
	lds R16,_RAW_begin_gain7_1
	xcall _Begin_Gain_Conversion
	sts _begin_gain+1,R17
	sts _begin_gain,R16
	.dbline 5762
; 	end_gain = End_Gain_Conversion(RAW_end_gain7_1, RAW_end_gain7_2);
	lds R18,_RAW_end_gain7_2
	lds R16,_RAW_end_gain7_1
	xcall _End_Gain_Conversion
	sts _end_gain+1,R17
	sts _end_gain,R16
	.dbline 5763
; 	original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream7);
	lds R16,_RAW_original_bitstream7
	xcall _Original_Bitstream_Conversion
	sts _original_bitstream,R16
	.dbline 5764
; 	copyright = Copyright_Conversion(RAW_copyright7);
	lds R16,_RAW_copyright7
	xcall _Copyright_Conversion
	sts _copyright,R16
	.dbline 5765
; 	DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter7);
	lds R16,_RAW_DC_highpass_filter7
	xcall _DC_Highpass_Filter_Conversion
	sts _DC_highpass_filter,R16
	.dbline 5766
; 	bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter7);
	lds R16,_RAW_bandwidth_lowpass_filter7
	xcall _Bandwidth_Lowpass_Filter_Conversion
	sts _bandwidth_lowpass_filter,R16
	.dbline 5767
; 	LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter7);
	lds R16,_RAW_LFE_lowpass_filter7
	xcall _LFE_Lowpass_Filter_Conversion
	sts _LFE_lowpass_filter,R16
	.dbline 5768
; 	surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn7);
	lds R16,_RAW_surround_3db_attn7
	xcall _Surround_3db_Attn_Conversion
	sts _surround_3db_attn,R16
	.dbline 5769
; 	surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift7);
	lds R16,_RAW_surround_90_phase_shift7
	xcall _Surround_Phase_Shift_Conversion
	sts _surround_90_phase_shift,R16
	.dbline 5771
; 	   
; 	if (RAW_extra_bitstream_mode1_7 != 0){
	lds R2,_RAW_extra_bitstream_mode1_7
	tst R2
	breq L2025
	.dbline 5771
	.dbline 5772
; 	   DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix7);
	lds R16,_RAW_DD_stereo_downmix7
	xcall _Dolby_Stereo_Downmix_Conversion
	sts _DD_stereo_downmix,R16
	.dbline 5773
; 	   if (DD_stereo_downmix != 0){
	tst R16
	breq L2027
	.dbline 5773
	.dbline 5774
; 	   	  DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix7);
	lds R16,_RAW_DD_lt_rt_surround_mix7
	xcall _Dolby_Lt_Rt_Surround_Conversion
	sts _DD_lt_rt_surround_mix,R16
	.dbline 5775
; 	   	  DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix7);
	lds R16,_RAW_DD_lt_rt_center_mix7
	xcall _Dolby_Lt_Rt_Center_Conversion
	sts _DD_lt_rt_center_mix,R16
	.dbline 5776
; 	   	  DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix7);
	lds R16,_RAW_DD_lo_ro_center_mix7
	xcall _Dolby_Lo_Ro_Center_Conversion
	sts _DD_lo_ro_center_mix,R16
	.dbline 5777
; 	   	  DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix7);
	lds R16,_RAW_DD_lo_ro_surround_mix7
	xcall _Dolby_Lo_Ro_Surround_Conversion
	sts _DD_lo_ro_surround_mix,R16
	.dbline 5778
; 	   	  }
	xjmp L2026
L2027:
	.dbline 5779
; 	   else{
	.dbline 5780
; 	      DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5781
; 	   	  DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5782
; 	   	  DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5783
; 	   	  DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5784
; 	   	  }
	.dbline 5785
; 	   }
	xjmp L2026
L2025:
	.dbline 5786
; 	else{
	.dbline 5787
; 	   DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5788
; 	   DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5789
; 	   DD_stereo_downmix = NOT_AVAILABLE;
	sts _DD_stereo_downmix,R24
	.dbline 5790
; 	   DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5791
; 	   DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5792
; 	   }
L2026:
	.dbline 5794
; 	   
; 	if (RAW_extra_bitstream_mode2_7 != 0){
	lds R2,_RAW_extra_bitstream_mode2_7
	tst R2
	breq L2029
	.dbline 5794
	.dbline 5795
; 	   dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex7);
	lds R16,_RAW_dolby_surround_ex7
	xcall _Dolby_Surround_Ex_Conversion
	sts _dolby_surround_ex,R16
	.dbline 5796
; 	   dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone7);
	lds R16,_RAW_dolby_headphone7
	xcall _Dolby_Headphone_Conversion
	sts _dolby_headphone,R16
	.dbline 5797
; 	   ad_converter = AD_Converter_Conversion(RAW_ad_converter7);
	lds R16,_RAW_ad_converter7
	xcall _AD_Converter_Conversion
	sts _ad_converter,R16
	.dbline 5798
; 	   if (RAW_dynamic_range_gain_exist7 != 0)
	lds R2,_RAW_dynamic_range_gain_exist7
	tst R2
	breq L2031
	.dbline 5799
; 	   	  dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain7);
	lds R16,_RAW_dynamic_range_gain7
	xcall _Dynamic_Range_Gain_Conversion
	sts _dynamic_range_gain,R16
	xjmp L2032
L2031:
	.dbline 5801
; 	   else
; 	   	  dynamic_range_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _dynamic_range_gain,R24
L2032:
	.dbline 5803
; 		  
; 	   if (RAW_compression_gain_exist7 != 0)
	lds R2,_RAW_compression_gain_exist7
	tst R2
	breq L2033
	.dbline 5804
; 	   	  compression_gain = Compression_Gain_Conversion(RAW_compression_gain7);
	lds R16,_RAW_compression_gain7
	xcall _Compression_Gain_Conversion
	sts _compression_gain,R16
	xjmp L2030
L2033:
	.dbline 5806
; 	   else
; 	   	  compression_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _compression_gain,R24
	.dbline 5807
; 	   }
	xjmp L2030
L2029:
	.dbline 5808
; 	else{
	.dbline 5809
; 	   dolby_surround_ex = NOT_AVAILABLE;
	ldi R24,255
	sts _dolby_surround_ex,R24
	.dbline 5810
; 	   dolby_headphone = NOT_AVAILABLE;
	sts _dolby_headphone,R24
	.dbline 5811
; 	   ad_converter = NOT_AVAILABLE;
	sts _ad_converter,R24
	.dbline 5812
; 	   dynamic_range_gain = NOT_AVAILABLE;
	sts _dynamic_range_gain,R24
	.dbline 5813
; 	   compression_gain = NOT_AVAILABLE;
	sts _compression_gain,R24
	.dbline 5814
; 	   }
L2030:
	.dbline 5816
; 	   
; 	if (RAW_audio_production_info7 != 0){
	lds R2,_RAW_audio_production_info7
	tst R2
	breq L2035
	.dbline 5816
	.dbline 5817
; 	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level7);
	lds R16,_RAW_DD_mix_level7
	xcall _Dolby_MixLevel_Conversion
	sts _mixlevel,R16
	.dbline 5818
; 	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type7);
	lds R16,_RAW_DD_room_type7
	xcall _Dolby_RoomType_Conversion
	sts _room_type,R16
	.dbline 5819
; 	   }
	xjmp L2036
L2035:
	.dbline 5820
; 	else{
	.dbline 5821
; 	   mixlevel = NOT_AVAILABLE;
	ldi R24,255
	sts _mixlevel,R24
	.dbline 5822
; 	   room_type = NOT_AVAILABLE;
	sts _room_type,R24
	.dbline 5823
; 	   }
L2036:
	.dbline 5824
; 	}
L2023:
	.dbline 5825
;  if (ProgramNumber == NO8){
	lds R24,_ProgramNumber
	cpi R24,56
	breq X77
	xjmp L2037
X77:
	.dbline 5825
	.dbline 5826
;  	Dolby_Dialogue_Normalization_Conversion8();
	xcall _Dolby_Dialogue_Normalization_Conversion8
	.dbline 5827
; 	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel8);
	lds R16,_RAW_center_mixlevel8
	xcall _Center_Mixlevel_Conversion
	sts _center_mixlevel,R16
	.dbline 5828
; 	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel8);
	lds R16,_RAW_surround_mixlevel8
	xcall _Surround_Mixlevel_Conversion
	sts _surround_mixlevel,R16
	.dbline 5829
; 	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode8);
	lds R16,_RAW_dolby_bitstream_mode8
	xcall _Dolby_Bitstream_Conversion
	sts _dolby_bitstream_mode,R16
	.dbline 5830
; 	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode8);
	lds R16,_RAW_dolby_surround_mode8
	xcall _Dolby_Surround_Conversion
	sts _dolby_surround_mode,R16
	.dbline 5831
; 	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation8);
	lds R16,_RAW_rf_overmodulation8
	xcall _RF_Overmodulation_Conversion
	sts _rf_overmodulation,R16
	.dbline 5832
; 	begin_gain = Begin_Gain_Conversion(RAW_begin_gain8_1, RAW_begin_gain8_2);
	lds R18,_RAW_begin_gain8_2
	lds R16,_RAW_begin_gain8_1
	xcall _Begin_Gain_Conversion
	sts _begin_gain+1,R17
	sts _begin_gain,R16
	.dbline 5833
; 	end_gain = End_Gain_Conversion(RAW_end_gain8_1, RAW_end_gain8_2);
	lds R18,_RAW_end_gain8_2
	lds R16,_RAW_end_gain8_1
	xcall _End_Gain_Conversion
	sts _end_gain+1,R17
	sts _end_gain,R16
	.dbline 5834
; 	original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream8);
	lds R16,_RAW_original_bitstream8
	xcall _Original_Bitstream_Conversion
	sts _original_bitstream,R16
	.dbline 5835
; 	copyright = Copyright_Conversion(RAW_copyright8);
	lds R16,_RAW_copyright8
	xcall _Copyright_Conversion
	sts _copyright,R16
	.dbline 5836
; 	DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter8);
	lds R16,_RAW_DC_highpass_filter8
	xcall _DC_Highpass_Filter_Conversion
	sts _DC_highpass_filter,R16
	.dbline 5837
; 	bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter8);
	lds R16,_RAW_bandwidth_lowpass_filter8
	xcall _Bandwidth_Lowpass_Filter_Conversion
	sts _bandwidth_lowpass_filter,R16
	.dbline 5838
; 	LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter8);
	lds R16,_RAW_LFE_lowpass_filter8
	xcall _LFE_Lowpass_Filter_Conversion
	sts _LFE_lowpass_filter,R16
	.dbline 5839
; 	surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn8);
	lds R16,_RAW_surround_3db_attn8
	xcall _Surround_3db_Attn_Conversion
	sts _surround_3db_attn,R16
	.dbline 5840
; 	surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift8);
	lds R16,_RAW_surround_90_phase_shift8
	xcall _Surround_Phase_Shift_Conversion
	sts _surround_90_phase_shift,R16
	.dbline 5842
; 	   
; 	if (RAW_extra_bitstream_mode1_8 != 0){
	lds R2,_RAW_extra_bitstream_mode1_8
	tst R2
	breq L2039
	.dbline 5842
	.dbline 5843
; 	   DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix8);
	lds R16,_RAW_DD_stereo_downmix8
	xcall _Dolby_Stereo_Downmix_Conversion
	sts _DD_stereo_downmix,R16
	.dbline 5844
; 	   if (DD_stereo_downmix != 0){
	tst R16
	breq L2041
	.dbline 5844
	.dbline 5845
; 	   	  DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix8);
	lds R16,_RAW_DD_lt_rt_surround_mix8
	xcall _Dolby_Lt_Rt_Surround_Conversion
	sts _DD_lt_rt_surround_mix,R16
	.dbline 5846
; 	   	  DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix8);
	lds R16,_RAW_DD_lt_rt_center_mix8
	xcall _Dolby_Lt_Rt_Center_Conversion
	sts _DD_lt_rt_center_mix,R16
	.dbline 5847
; 	   	  DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix8);
	lds R16,_RAW_DD_lo_ro_center_mix8
	xcall _Dolby_Lo_Ro_Center_Conversion
	sts _DD_lo_ro_center_mix,R16
	.dbline 5848
; 	   	  DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix8);
	lds R16,_RAW_DD_lo_ro_surround_mix8
	xcall _Dolby_Lo_Ro_Surround_Conversion
	sts _DD_lo_ro_surround_mix,R16
	.dbline 5849
; 		  }
	xjmp L2040
L2041:
	.dbline 5850
; 	   else{
	.dbline 5851
; 	      DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5852
; 	   	  DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5853
; 	   	  DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5854
; 	   	  DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5855
; 	   	  }
	.dbline 5856
; 	   }
	xjmp L2040
L2039:
	.dbline 5857
; 	else{
	.dbline 5858
; 	   DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5859
; 	   DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5860
; 	   DD_stereo_downmix = NOT_AVAILABLE;
	sts _DD_stereo_downmix,R24
	.dbline 5861
; 	   DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5862
; 	   DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5863
; 	   }
L2040:
	.dbline 5865
; 	   
; 	if (RAW_extra_bitstream_mode2_8 != 0){
	lds R2,_RAW_extra_bitstream_mode2_8
	tst R2
	breq L2043
	.dbline 5865
	.dbline 5866
; 	   dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex8);
	lds R16,_RAW_dolby_surround_ex8
	xcall _Dolby_Surround_Ex_Conversion
	sts _dolby_surround_ex,R16
	.dbline 5867
; 	   dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone8);
	lds R16,_RAW_dolby_headphone8
	xcall _Dolby_Headphone_Conversion
	sts _dolby_headphone,R16
	.dbline 5868
; 	   ad_converter = AD_Converter_Conversion(RAW_ad_converter8);
	lds R16,_RAW_ad_converter8
	xcall _AD_Converter_Conversion
	sts _ad_converter,R16
	.dbline 5869
; 	   if (RAW_dynamic_range_gain_exist8 != 0)
	lds R2,_RAW_dynamic_range_gain_exist8
	tst R2
	breq L2045
	.dbline 5870
; 	   	  dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain8);
	lds R16,_RAW_dynamic_range_gain8
	xcall _Dynamic_Range_Gain_Conversion
	sts _dynamic_range_gain,R16
	xjmp L2046
L2045:
	.dbline 5872
; 	   else
; 	   	  dynamic_range_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _dynamic_range_gain,R24
L2046:
	.dbline 5874
; 		  
; 	   if (RAW_compression_gain_exist8 != 0)
	lds R2,_RAW_compression_gain_exist8
	tst R2
	breq L2047
	.dbline 5875
; 	   	  compression_gain = Compression_Gain_Conversion(RAW_compression_gain8);
	lds R16,_RAW_compression_gain8
	xcall _Compression_Gain_Conversion
	sts _compression_gain,R16
	xjmp L2044
L2047:
	.dbline 5877
; 	   else
; 	   	  compression_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _compression_gain,R24
	.dbline 5878
; 	   }
	xjmp L2044
L2043:
	.dbline 5879
; 	else{
	.dbline 5880
; 	   dolby_surround_ex = NOT_AVAILABLE;
	ldi R24,255
	sts _dolby_surround_ex,R24
	.dbline 5881
; 	   dolby_headphone = NOT_AVAILABLE;
	sts _dolby_headphone,R24
	.dbline 5882
; 	   ad_converter = NOT_AVAILABLE;
	sts _ad_converter,R24
	.dbline 5883
; 	   dynamic_range_gain = NOT_AVAILABLE;
	sts _dynamic_range_gain,R24
	.dbline 5884
; 	   compression_gain = NOT_AVAILABLE;
	sts _compression_gain,R24
	.dbline 5885
; 	   }
L2044:
	.dbline 5886
; 	if (RAW_audio_production_info8 != 0){
	lds R2,_RAW_audio_production_info8
	tst R2
	breq L2049
	.dbline 5886
	.dbline 5887
; 	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level8);
	lds R16,_RAW_DD_mix_level8
	xcall _Dolby_MixLevel_Conversion
	sts _mixlevel,R16
	.dbline 5888
; 	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type8);
	lds R16,_RAW_DD_room_type8
	xcall _Dolby_RoomType_Conversion
	sts _room_type,R16
	.dbline 5889
; 	   }
	xjmp L2050
L2049:
	.dbline 5890
; 	else{
	.dbline 5891
; 	   mixlevel = NOT_AVAILABLE;
	ldi R24,255
	sts _mixlevel,R24
	.dbline 5892
; 	   room_type = NOT_AVAILABLE;
	sts _room_type,R24
	.dbline 5893
; 	   }
L2050:
	.dbline 5894
L2037:
	.dbline -2
L1938:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Bitstream_Format_Conversion _Dolby_Bitstream_Format_Conversion fV
;           data -> R20
	.even
_Dolby_Bitstream_Format_Conversion::
	xcall push_gset1
	.dbline -1
	.dbline 5901
; 	}
;  
; }
; /****************************************************************/
; // format =  1 (PCM), 2 (Dolby Digital), 3 (Dolby E)
; /****************************************************************/
; void Dolby_Bitstream_Format_Conversion(void)
; {
	.dbline 5904
;  unsigned char data;
;  
;  if (mode != MODE4){
	lds R24,_mode
	cpi R24,4
	brne X82
	xjmp L2052
X82:
	.dbline 5904
	.dbline 5905
; 	if (lock_status == 0)
	lds R2,_lock_status
	tst R2
	brne L2054
	.dbline 5906
; 	   Dformat = 0;
	clr R2
	sts _Dformat,R2
	xjmp L2055
L2054:
	.dbline 5907
; 	else{
	.dbline 5908
; 	  switch(RAW_bitstream_format){
	lds R20,_RAW_bitstream_format
	clr R21
	cpi R20,48
	ldi R30,0
	cpc R21,R30
	breq L2062
	ldi R24,48
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brlt L2067
L2066:
	cpi R20,16
	ldi R30,0
	cpc R21,R30
	breq L2060
	ldi R24,16
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brlt L2069
L2068:
	cpi R20,0
	cpc R20,R21
	breq L2059
X78:
	xjmp L2056
L2069:
	cpi R20,32
	ldi R30,0
	cpc R21,R30
	breq L2061
	xjmp L2056
L2067:
	cpi R20,80
	ldi R30,0
	cpc R21,R30
	breq L2064
	ldi R24,80
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brlt L2071
L2070:
	cpi R20,64
	ldi R30,0
	cpc R21,R30
	breq L2063
	xjmp L2056
L2071:
	cpi R20,96
	ldi R30,0
	cpc R21,R30
	breq L2065
	xjmp L2056
X79:
	.dbline 5908
L2059:
	.dbline 5910
;  	  	 case 0:					  //Dolby Digital 32 bit
; 	  	   Dformat = 2;			  
	ldi R24,2
	sts _Dformat,R24
	.dbline 5911
; 		   break;
	xjmp L2057
L2060:
	.dbline 5913
; 	  	 case 0x10:					  //Dolby D 16-bit ch 1
; 	   	   Dformat = 2;			  
	ldi R24,2
	sts _Dformat,R24
	.dbline 5914
; 		   break;
	xjmp L2057
L2061:
	.dbline 5916
; 	  	 case 0x20:					  //Dolby D 16-bit ch 2
; 	  	   Dformat = 2;			  
	ldi R24,2
	sts _Dformat,R24
	.dbline 5917
; 		   break;
	xjmp L2057
L2062:
	.dbline 5919
; 	  	 case 0x30:					  //Dolby D 16-bit ch 1 & 2
; 	  	   Dformat = 2;			  
	ldi R24,2
	sts _Dformat,R24
	.dbline 5920
; 		   break;
	xjmp L2057
L2063:
	.dbline 5922
; 	  	 case 0x40:					  //Dolby E 24-bit 
; 	  	   Dformat = 3;
	ldi R24,3
	sts _Dformat,R24
	.dbline 5923
; 		   break;
	xjmp L2057
L2064:
	.dbline 5925
; 	  	 case 0x50:					  //Dolby E 20-bit 
; 	  	   Dformat = 3;
	ldi R24,3
	sts _Dformat,R24
	.dbline 5926
; 		   break;
	xjmp L2057
L2065:
	.dbline 5928
; 	   	 case 0x60:					  //Dolby E 16-bit 
; 	  	   Dformat = 3;
	ldi R24,3
	sts _Dformat,R24
	.dbline 5929
; 		   break;
	xjmp L2057
L2056:
	.dbline 5931
; 	  	 default:				  	  //PCM
; 	  	   Dformat = 1;
	ldi R24,1
	sts _Dformat,R24
	.dbline 5932
; 		   }
L2057:
	.dbline 5933
; 	 	}
L2055:
	.dbline 5934
; 	}
L2052:
	.dbline 5936
; 	
;  if (mode == MODE4){
	lds R24,_mode
	cpi R24,4
	breq X83
	xjmp L2072
X83:
	.dbline 5936
	.dbline 5937
; 	data = INVERT_DATA(Adata);
	lds R16,_Adata
	xcall _INVERT_DATA
	mov R20,R16
	.dbline 5938
; 	if (input != NO4){
	lds R24,_input
	cpi R24,52
	breq L2074
	.dbline 5938
	.dbline 5939
; 	   if ((data & 0x07) == 0)
	mov R24,R20
	andi R24,7
	brne L2076
	.dbline 5940
; 	   	  Dformat = 0;	   //No Lock
	clr R2
	sts _Dformat,R2
	xjmp L2075
L2076:
	.dbline 5942
; 	   else
; 	   	  Dformat = 1;	   //PCM
	ldi R24,1
	sts _Dformat,R24
	.dbline 5943
; 	   }
	xjmp L2075
L2074:
	.dbline 5944
; 	else{
	.dbline 5945
; 	   if (lock_status == 0)
	lds R2,_lock_status
	tst R2
	brne L2078
	.dbline 5946
; 	   	Dformat = 0;
	clr R2
	sts _Dformat,R2
	xjmp L2079
L2078:
	.dbline 5947
; 	   else{
	.dbline 5948
; 	    switch(RAW_bitstream_format){
	lds R20,_RAW_bitstream_format
	clr R21
	cpi R20,48
	ldi R30,0
	cpc R21,R30
	breq L2086
	ldi R24,48
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brlt L2091
L2090:
	cpi R20,16
	ldi R30,0
	cpc R21,R30
	breq L2084
	ldi R24,16
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brlt L2093
L2092:
	cpi R20,0
	cpc R20,R21
	breq L2083
X80:
	xjmp L2080
L2093:
	cpi R20,32
	ldi R30,0
	cpc R21,R30
	breq L2085
	xjmp L2080
L2091:
	cpi R20,80
	ldi R30,0
	cpc R21,R30
	breq L2088
	ldi R24,80
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brlt L2095
L2094:
	cpi R20,64
	ldi R30,0
	cpc R21,R30
	breq L2087
	xjmp L2080
L2095:
	cpi R20,96
	ldi R30,0
	cpc R21,R30
	breq L2089
	xjmp L2080
X81:
	.dbline 5948
L2083:
	.dbline 5950
;  	  	 case 0:					  //Dolby Digital
; 	  	   Dformat = 2;			  
	ldi R24,2
	sts _Dformat,R24
	.dbline 5951
; 		   break;
	xjmp L2081
L2084:
	.dbline 5953
; 	  	 case 0x10:					  //Dolby D 16-bit ch 1
; 	   	   Dformat = 2;			  
	ldi R24,2
	sts _Dformat,R24
	.dbline 5954
; 		   break;
	xjmp L2081
L2085:
	.dbline 5956
; 	  	 case 0x20:					  //Dolby D 16-bit ch 2
; 	  	   Dformat = 2;			  
	ldi R24,2
	sts _Dformat,R24
	.dbline 5957
; 		   break;
	xjmp L2081
L2086:
	.dbline 5959
; 	  	 case 0x30:					  //Dolby D 16-bit ch 1 & 2
; 	  	   Dformat = 2;			  
	ldi R24,2
	sts _Dformat,R24
	.dbline 5960
; 		   break;
	xjmp L2081
L2087:
	.dbline 5962
; 	  	 case 0x40:					  //Dolby E 24-bit 
; 	  	   Dformat = 3;
	ldi R24,3
	sts _Dformat,R24
	.dbline 5963
; 		   break;
	xjmp L2081
L2088:
	.dbline 5965
; 	  	 case 0x50:					  //Dolby E 20-bit 
; 	  	   Dformat = 3;
	ldi R24,3
	sts _Dformat,R24
	.dbline 5966
; 		   break;
	xjmp L2081
L2089:
	.dbline 5968
; 	   	 case 0x60:					  //Dolby E 16-bit 
; 	  	   Dformat = 3;
	ldi R24,3
	sts _Dformat,R24
	.dbline 5969
; 		   break;
	xjmp L2081
L2080:
	.dbline 5971
; 	  	 default:				  	  //PCM
; 	  	   Dformat = 1;
	ldi R24,1
	sts _Dformat,R24
	.dbline 5972
; 		   }
L2081:
	.dbline 5973
; 		 }
L2079:
	.dbline 5974
; 	   }
L2075:
	.dbline 5975
L2072:
	.dbline -2
L2051:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r data 20 c
	.dbend
	.dbfunc e Dolby_Frame_Rate_Conversion _Dolby_Frame_Rate_Conversion fV
	.even
_Dolby_Frame_Rate_Conversion::
	.dbline -1
	.dbline 5979
; 	}
; }
; /****************************************************************/
; void Dolby_Frame_Rate_Conversion(void)
; {
	.dbline 5981
;  //if (update_dolby_frame_rate == YES){
;  	if (Dformat == 3)	
	lds R24,_Dformat
	cpi R24,3
	brne L2097
	.dbline 5982
; 	  frame_rate = RAW_dolby_frame_rate;
	lds R2,_RAW_dolby_frame_rate
	sts _frame_rate,R2
	xjmp L2098
L2097:
	.dbline 5984
	ldi R24,255
	sts _frame_rate,R24
L2098:
	.dbline -2
L2096:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Program_Configuration_Conversion _Dolby_Program_Configuration_Conversion fV
	.even
_Dolby_Program_Configuration_Conversion::
	.dbline -1
	.dbline 6007
	.dbline 6009
	lds R24,_Dformat
	cpi R24,3
	brne L2100
	.dbline 6009
	.dbline 6010
	lds R2,_RAW_program_configuration
	sts _configuration,R2
	.dbline 6012
L2100:
	.dbline -2
L2099:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Digital_Program_Configuration_Conversion _Dolby_Digital_Program_Configuration_Conversion fV
	.even
_Dolby_Digital_Program_Configuration_Conversion::
	.dbline -1
	.dbline 6017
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
	.dbline 6019
;  //if (update_DD_program_configuration == YES){
;  	if (Dformat == 2){	// aslong as it is Dolby Digital
	lds R24,_Dformat
	cpi R24,2
	breq X86
	xjmp L2103
X86:
	.dbline 6019
	.dbline 6020
;  		switch(RAW_DD_program_configuration){
	lds R16,_RAW_DD_program_configuration
	clr R17
	cpi R16,96
	ldi R30,0
	cpc R17,R30
	breq L2111
	ldi R24,96
	ldi R25,0
	cp R24,R16
	cpc R25,R17
	brlt L2126
L2125:
	cpi R16,32
	ldi R30,0
	cpc R17,R30
	breq L2109
	ldi R24,32
	ldi R25,0
	cp R24,R16
	cpc R25,R17
	brlt L2128
L2127:
	cpi R16,0
	cpc R16,R17
	breq L2108
X84:
	xjmp L2105
L2128:
	cpi R16,64
	ldi R30,0
	cpc R17,R30
	breq L2110
	xjmp L2105
L2126:
	cpi R16,160
	ldi R30,0
	cpc R17,R30
	breq L2117
	ldi R24,160
	ldi R25,0
	cp R24,R16
	cpc R25,R17
	brlt L2130
L2129:
	cpi R16,128
	ldi R30,0
	cpc R17,R30
	breq L2114
	xjmp L2105
L2130:
	cpi R16,192
	ldi R30,0
	cpc R17,R30
	breq L2120
	xjmp L2105
X85:
	.dbline 6020
L2108:
	.dbline 6022
;  	  	   case 0x00:					  //1+1
; 	  	   		configuration = 0;
	clr R2
	sts _configuration,R2
	.dbline 6023
; 				break;
	xjmp L2106
L2109:
	.dbline 6025
; 	  	   case 0x20:					  //1/0
; 	       		configuration = 1;
	ldi R24,1
	sts _configuration,R24
	.dbline 6026
; 				break;
	xjmp L2106
L2110:
	.dbline 6028
; 	  	   case 0x40:					  //2/0
; 	  	   		configuration = 2;
	ldi R24,2
	sts _configuration,R24
	.dbline 6029
; 				break;
	xjmp L2106
L2111:
	.dbline 6031
; 	  	   case 0x60:					  //3/0
; 	  	   		configuration = 3;
	ldi R24,3
	sts _configuration,R24
	.dbline 6032
; 				if (RAW_LFE_configuration != 0)
	lds R2,_RAW_LFE_configuration
	tst R2
	breq L2106
	.dbline 6033
;   				   configuration = 12;
	ldi R24,12
	sts _configuration,R24
	.dbline 6034
; 				break;
	xjmp L2106
L2114:
	.dbline 6036
; 	  	   case 0x80:					  //2/1
; 	  	   		configuration = 4;
	ldi R24,4
	sts _configuration,R24
	.dbline 6037
; 				if (RAW_LFE_configuration != 0)
	lds R2,_RAW_LFE_configuration
	tst R2
	breq L2106
	.dbline 6038
;   				   configuration = 11;
	ldi R24,11
	sts _configuration,R24
	.dbline 6039
; 				break;
	xjmp L2106
L2117:
	.dbline 6041
; 	  	   case 0xA0:					  //3/1
; 	  	   		configuration = 5;
	ldi R24,5
	sts _configuration,R24
	.dbline 6042
; 				if (RAW_LFE_configuration != 0)
	lds R2,_RAW_LFE_configuration
	tst R2
	breq L2106
	.dbline 6043
;   				   configuration = 10;
	ldi R24,10
	sts _configuration,R24
	.dbline 6044
; 				break;
	xjmp L2106
L2120:
	.dbline 6046
; 	  	   case 0xC0:					  //2/2
; 	  	   		configuration = 6;
	ldi R24,6
	sts _configuration,R24
	.dbline 6047
; 				if (RAW_LFE_configuration != 0)
	lds R2,_RAW_LFE_configuration
	tst R2
	breq L2106
	.dbline 6048
;   				   configuration = 9;
	ldi R24,9
	sts _configuration,R24
	.dbline 6049
; 				break;
	xjmp L2106
L2105:
	.dbline 6051
; 	  	   default:				  		  //3/2
; 	  	   		configuration = 7;
	ldi R24,7
	sts _configuration,R24
	.dbline 6052
; 				if (RAW_LFE_configuration != 0)
	lds R2,_RAW_LFE_configuration
	tst R2
	breq L2123
	.dbline 6053
; 				   configuration = 8;
	ldi R24,8
	sts _configuration,R24
L2123:
	.dbline 6054
; 				}
L2106:
	.dbline 6058
L2103:
	.dbline -2
L2102:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Digital_Data_Rate_Conversion _Dolby_Digital_Data_Rate_Conversion fV
	.even
_Dolby_Digital_Data_Rate_Conversion::
	.dbline -1
	.dbline 6062
; 	   		//}
;        //update_DD_program_configuration = NO;
; 	   //update_LFE_configuration = NO;
; 	   }
; }
; /****************************************************************/
; void Dolby_Digital_Data_Rate_Conversion(void)
; {
	.dbline 6063
;  if (Dformat == 2)
	lds R24,_Dformat
	cpi R24,2
	brne L2132
	.dbline 6064
;  	data_rate = RAW_dolby_digital_data_rate;
	lds R2,_RAW_dolby_digital_data_rate
	sts _data_rate,R2
	xjmp L2133
L2132:
	.dbline 6066
	ldi R24,255
	sts _data_rate,R24
L2133:
	.dbline -2
L2131:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Dialogue_Normalization_Conversion1 _Dolby_Dialogue_Normalization_Conversion1 fV
	.even
_Dolby_Dialogue_Normalization_Conversion1::
	.dbline -1
	.dbline 6120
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
	.dbline 6122
;  	//if (update_dialogue_normalization1 == YES){
;  	   dialnorm1 = RAW_DD_dialogue_normalization1;
	lds R2,_RAW_DD_dialogue_normalization1
	sts _dialnorm1,R2
	.dbline 6123
; 	   dialnorm = dialnorm1;
	sts _dialnorm,R2
	.dbline -2
L2134:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Dialogue_Normalization_Conversion2 _Dolby_Dialogue_Normalization_Conversion2 fV
	.even
_Dolby_Dialogue_Normalization_Conversion2::
	.dbline -1
	.dbline 6130
; 	   //update_dialogue_normalization1 = NO;
; 	   //}
; 
; }
; /****************************************************************/
; void Dolby_Dialogue_Normalization_Conversion2(void)
; {
	.dbline 6132
;  	//if (update_dialogue_normalization2 == YES){
;  	   dialnorm2 = RAW_DD_dialogue_normalization2;
	lds R2,_RAW_DD_dialogue_normalization2
	sts _dialnorm2,R2
	.dbline 6133
; 	   dialnorm = dialnorm2;
	sts _dialnorm,R2
	.dbline -2
L2135:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Dialogue_Normalization_Conversion3 _Dolby_Dialogue_Normalization_Conversion3 fV
	.even
_Dolby_Dialogue_Normalization_Conversion3::
	.dbline -1
	.dbline 6139
; 	   //update_dialogue_normalization2 = NO;
; 	   //}
; 
; }/****************************************************************/
; void Dolby_Dialogue_Normalization_Conversion3(void)
; {
	.dbline 6141
;  	//if (update_dialogue_normalization3 == YES){
;  	   dialnorm3 = RAW_DD_dialogue_normalization3;
	lds R2,_RAW_DD_dialogue_normalization3
	sts _dialnorm3,R2
	.dbline 6142
; 	   dialnorm = dialnorm3;
	sts _dialnorm,R2
	.dbline -2
L2136:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Dialogue_Normalization_Conversion4 _Dolby_Dialogue_Normalization_Conversion4 fV
	.even
_Dolby_Dialogue_Normalization_Conversion4::
	.dbline -1
	.dbline 6148
; 	   //update_dialogue_normalization3 = NO;
; 	   //}
; 
; }/****************************************************************/
; void Dolby_Dialogue_Normalization_Conversion4(void)
; {
	.dbline 6150
;  	//if (update_dialogue_normalization4 == YES){
;  	   dialnorm4 = RAW_DD_dialogue_normalization4;
	lds R2,_RAW_DD_dialogue_normalization4
	sts _dialnorm4,R2
	.dbline 6151
; 	   dialnorm = dialnorm4;
	sts _dialnorm,R2
	.dbline -2
L2137:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Dialogue_Normalization_Conversion5 _Dolby_Dialogue_Normalization_Conversion5 fV
	.even
_Dolby_Dialogue_Normalization_Conversion5::
	.dbline -1
	.dbline 6157
; 	   //update_dialogue_normalization4 = NO;
; 	   //}
; 
; }/****************************************************************/
; void Dolby_Dialogue_Normalization_Conversion5(void)
; {
	.dbline 6159
;  	//if (update_dialogue_normalization5 == YES){
;  	   dialnorm5 = RAW_DD_dialogue_normalization5;
	lds R2,_RAW_DD_dialogue_normalization5
	sts _dialnorm5,R2
	.dbline 6160
; 	   dialnorm = dialnorm5;
	sts _dialnorm,R2
	.dbline -2
L2138:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Dialogue_Normalization_Conversion6 _Dolby_Dialogue_Normalization_Conversion6 fV
	.even
_Dolby_Dialogue_Normalization_Conversion6::
	.dbline -1
	.dbline 6166
; 	   //update_dialogue_normalization5 = NO;
; 	   //}
; 
; }/****************************************************************/
; void Dolby_Dialogue_Normalization_Conversion6(void)
; {
	.dbline 6168
;  	//if (update_dialogue_normalization6 == YES){
;  	   dialnorm6 = RAW_DD_dialogue_normalization6;
	lds R2,_RAW_DD_dialogue_normalization6
	sts _dialnorm6,R2
	.dbline 6169
; 	   dialnorm = dialnorm6;
	sts _dialnorm,R2
	.dbline -2
L2139:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Dialogue_Normalization_Conversion7 _Dolby_Dialogue_Normalization_Conversion7 fV
	.even
_Dolby_Dialogue_Normalization_Conversion7::
	.dbline -1
	.dbline 6175
; 	   //update_dialogue_normalization6 = NO;
; 	   //}
; 
; }/****************************************************************/
; void Dolby_Dialogue_Normalization_Conversion7(void)
; {
	.dbline 6177
;  	//if (update_dialogue_normalization7 == YES){
;  	   dialnorm7 = RAW_DD_dialogue_normalization7;
	lds R2,_RAW_DD_dialogue_normalization7
	sts _dialnorm7,R2
	.dbline 6178
; 	   dialnorm = dialnorm7;
	sts _dialnorm,R2
	.dbline -2
L2140:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Dialogue_Normalization_Conversion8 _Dolby_Dialogue_Normalization_Conversion8 fV
	.even
_Dolby_Dialogue_Normalization_Conversion8::
	.dbline -1
	.dbline 6184
; 	   //update_dialogue_normalization7 = NO;
; 	   //}
; 
; }/****************************************************************/
; void Dolby_Dialogue_Normalization_Conversion8(void)
; {
	.dbline 6186
;  	//if (update_dialogue_normalization8 == YES){
;  	   dialnorm8 = RAW_DD_dialogue_normalization8;
	lds R2,_RAW_DD_dialogue_normalization8
	sts _dialnorm8,R2
	.dbline 6187
; 	   dialnorm = dialnorm8;
	sts _dialnorm,R2
	.dbline -2
L2141:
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
	.dbline 6194
; 	   //update_dialogue_normalization8 = NO;
; 	   //}
; 
; }
; /****************************************************************/
; unsigned char Dolby_MixLevel_Conversion(unsigned char data)
; {
	.dbline 6197
; 	unsigned char data1;
; 	
; 	data = data >> 1;
	lsr R16
	.dbline 6198
; 	data1 = data + 80;
	mov R20,R16
	subi R20,176    ; addi 80
	.dbline 6200
; 	 
;     return data1;
	mov R16,R20
	.dbline -2
L2142:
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
	.dbline 6204
; }
; /****************************************************************/
; unsigned char Dolby_RoomType_Conversion(unsigned char data)
; {
	.dbline 6207
; 	unsigned char data1;
; 	
; 	data = data >> 6;
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	.dbline 6208
; 	data1 = data;
	mov R20,R16
	.dbline 6210
; 	 
;     return data1;
	.dbline -2
L2143:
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
	.dbline 6214
; }
; /****************************************************************/
; unsigned char Dolby_Lt_Rt_Surround_Conversion(unsigned char data)
; {
	.dbline 6215
;  unsigned char data1=0;
	clr R20
	.dbline 6217
;  
;  data = data >> 3;
	lsr R16
	lsr R16
	lsr R16
	.dbline 6218
;  data1 = data;
	mov R20,R16
	.dbline 6220
;  
;  return data1;
	.dbline -2
L2144:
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
	.dbline 6224
; }
; /****************************************************************/
; unsigned char Dolby_Lt_Rt_Center_Conversion(unsigned char data)
; {
	.dbline 6225
;  unsigned char data1=0;
	clr R20
	.dbline 6227
;  
;  data1 = data;
	mov R20,R16
	.dbline 6229
;  
;  return data1;
	.dbline -2
L2145:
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
	.dbline 6233
; }
; /****************************************************************/
; unsigned char Dolby_Stereo_Downmix_Conversion(unsigned char data)
; {
	.dbline 6234
;  unsigned char data1=0;
	clr R20
	.dbline 6236
;  
;  data1 = data1 >> 6;
	lsr R20
	lsr R20
	lsr R20
	lsr R20
	lsr R20
	lsr R20
	.dbline 6237
;  data = data1;
	mov R16,R20
	.dbline 6239
;  
;  return data1;
	.dbline -2
L2146:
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
	.dbline 6243
; }
; /****************************************************************/
; unsigned char Dolby_Lo_Ro_Center_Conversion(unsigned char data)
; {
	.dbline 6244
;  unsigned char data1=0;
	clr R20
	.dbline 6246
;  
;  data1 = data;
	mov R20,R16
	.dbline 6248
;  
;  return data1;
	.dbline -2
L2147:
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
	.dbline 6252
; }
; /****************************************************************/
; unsigned char Dolby_SampleRate_Conversion(unsigned char data)
; {
	.dbline 6253
;  unsigned char data1=0;
	clr R20
	.dbline 6255
;  
;  data = data >> 6;
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	.dbline 6256
;  data1 = data;
	mov R20,R16
	.dbline 6258
;  
;  return data1;
	.dbline -2
L2148:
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
	.dbline 6262
; }
; /****************************************************************/
; unsigned char Dolby_Lo_Ro_Surround_Conversion(unsigned char data)
; {
	.dbline 6263
;  unsigned char data1=0;
	clr R20
	.dbline 6265
;  
;  data = data >> 3;
	lsr R16
	lsr R16
	lsr R16
	.dbline 6266
;  data1 = data;
	mov R20,R16
	.dbline 6268
;  
;  return data1;
	.dbline -2
L2149:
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
	.dbline 6272
; }
; /****************************************************************/
; unsigned char Dolby_Surround_Ex_Conversion(unsigned char data)
; {
	.dbline 6273
;  unsigned char data1=0;
	clr R20
	.dbline 6275
;  
;  data = data >> 5;
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	.dbline 6276
;  data1 = data;
	mov R20,R16
	.dbline 6278
;  
;  return data1;
	.dbline -2
L2150:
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
	.dbline 6282
; }
; /****************************************************************/
; unsigned char Dolby_Headphone_Conversion(unsigned char data)
; {
	.dbline 6283
;  unsigned char data1=0;
	clr R20
	.dbline 6285
;  
;  data = data >> 3;
	lsr R16
	lsr R16
	lsr R16
	.dbline 6286
;  data1 = data;
	mov R20,R16
	.dbline 6288
;  
;  return data1;
	.dbline -2
L2151:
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
	.dbline 6292
; }
; /****************************************************************/
; unsigned char AD_Converter_Conversion(unsigned char data)
; {
	.dbline 6293
;  unsigned char data1=0;
	clr R20
	.dbline 6295
;  
;  data = data >> 2;
	lsr R16
	lsr R16
	.dbline 6296
;  data1 = data;
	mov R20,R16
	.dbline 6298
;  
;  return data1;
	.dbline -2
L2152:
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
	.dbline 6302
; }
; /****************************************************************/
; unsigned char Original_Bitstream_Conversion(unsigned char data)
; {
	.dbline 6303
;  unsigned char data1=0;
	clr R20
	.dbline 6305
;  
;  data = data >> 6;
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	.dbline 6306
;  data1 = data;
	mov R20,R16
	.dbline 6308
;  
;  return data1;
	.dbline -2
L2153:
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
	.dbline 6312
; }
; /****************************************************************/
; unsigned char Copyright_Conversion(unsigned char data)
; {
	.dbline 6313
;  unsigned char data1=0;
	clr R20
	.dbline 6315
;  
;  data = data >> 5;
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	.dbline 6316
;  data1 = data;
	mov R20,R16
	.dbline 6318
;  
;  return data1;
	.dbline -2
L2154:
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
	.dbline 6322
; }
; /****************************************************************/
; unsigned char DC_Highpass_Filter_Conversion(unsigned char data)
; {
	.dbline 6323
;  unsigned char data1=0;
	clr R20
	.dbline 6325
;  
;  data = data >> 4;
	mov R24,R16
	swap R24
	andi R24,#0x0F
	mov R16,R24
	.dbline 6326
;  data1 = data;
	mov R20,R24
	.dbline 6328
;  
;  return data1;
	.dbline -2
L2155:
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
	.dbline 6332
; }
; /****************************************************************/
; unsigned char Bandwidth_Lowpass_Filter_Conversion(unsigned char data)
; {
	.dbline 6333
;  unsigned char data1=0;
	clr R20
	.dbline 6335
;  
;  data = data >> 3;
	lsr R16
	lsr R16
	lsr R16
	.dbline 6336
;  data1 = data;
	mov R20,R16
	.dbline 6338
;  
;  return data1;
	.dbline -2
L2156:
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
	.dbline 6342
; }
; /****************************************************************/
; unsigned char LFE_Lowpass_Filter_Conversion(unsigned char data)
; {
	.dbline 6343
;  unsigned char data1=0;
	clr R20
	.dbline 6345
;  
;  data = data >> 2;
	lsr R16
	lsr R16
	.dbline 6346
;  data1 = data;
	mov R20,R16
	.dbline 6348
;  
;  return data1;
	.dbline -2
L2157:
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
	.dbline 6352
; }
; /****************************************************************/
; unsigned char Surround_3db_Attn_Conversion(unsigned char data)
; {
	.dbline 6353
;  unsigned char data1=0;
	clr R20
	.dbline 6355
;  
;  data = data >> 1;
	lsr R16
	.dbline 6356
;  data1 = data;
	mov R20,R16
	.dbline 6358
;  
;  return data1;
	.dbline -2
L2158:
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
	.dbline 6362
; }
; /****************************************************************/
; unsigned char Surround_Phase_Shift_Conversion(unsigned char data)
; {
	.dbline 6363
;  unsigned char data1=0;
	clr R20
	.dbline 6365
;  
;  data1 = data;
	mov R20,R16
	.dbline 6367
;  
;  return data1;
	.dbline -2
L2159:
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
	.dbline 6371
; }
; /****************************************************************/
; unsigned char Dynamic_Range_Gain_Conversion(unsigned char data)
; {
	.dbline 6372
;  unsigned char data1=0;
	clr R20
	.dbline 6374
;  
;  data1 = data;
	mov R20,R16
	.dbline 6376
;  
;  return data1;
	.dbline -2
L2160:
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
	.dbline 6380
; }
; /****************************************************************/
; unsigned char Compression_Gain_Conversion(unsigned char data)
; {
	.dbline 6381
;  unsigned char data1=0;
	clr R20
	.dbline 6383
;  
;  data1 = data;
	mov R20,R16
	.dbline 6385
;  
;  return data1;
	.dbline -2
L2161:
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
	.dbline 6389
; }
; /****************************************************************/
; unsigned char Center_Mixlevel_Conversion(unsigned char data)
; {
	.dbline 6390
;  unsigned char data1=0;
	clr R20
	.dbline 6392
;  
;  data = data >> 2;
	lsr R16
	lsr R16
	.dbline 6393
;  data1 = data;
	mov R20,R16
	.dbline 6395
;   
;  return data1;
	.dbline -2
L2162:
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
	.dbline 6399
; }
; /****************************************************************/
; unsigned char Surround_Mixlevel_Conversion(unsigned char data)
; {
	.dbline 6400
;  unsigned char data1=0;
	clr R20
	.dbline 6402
;  
;  data1 = data;
	mov R20,R16
	.dbline 6404
;  
;  return data1;
	.dbline -2
L2163:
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
	.dbline 6408
; }
; /****************************************************************/
; unsigned char Dolby_Bitstream_Conversion(unsigned char data)
; {
	.dbline 6409
;  unsigned char data1=0;
	clr R20
	.dbline 6411
;  
;  data = data >> 4;
	mov R24,R16
	swap R24
	andi R24,#0x0F
	mov R16,R24
	.dbline 6412
;  data1 = data;
	mov R20,R24
	.dbline 6414
;  
;  return data1;
	.dbline -2
L2164:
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
	.dbline 6418
; }
; /****************************************************************/
; unsigned char Dolby_Surround_Conversion(unsigned char data)
; {
	.dbline 6419
;  unsigned char data1=0;
	clr R20
	.dbline 6421
;  
;  data = data >> 6;
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	.dbline 6422
;  data1 = data;
	mov R20,R16
	.dbline 6424
;  
;  return data;
	.dbline -2
L2165:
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
	.dbline 6428
; }
; /****************************************************************/
; unsigned char RF_Overmodulation_Conversion(unsigned char data)
; {
	.dbline 6429
;  unsigned char data1=0;
	clr R20
	.dbline 6431
;  
;  data = data >> 7;
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	.dbline 6432
;  data1 = data;
	mov R20,R16
	.dbline 6434
;  
;  return data;
	.dbline -2
L2166:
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
	.dbline 6438
; }
; /****************************************************************/
; unsigned int Begin_Gain_Conversion(unsigned char data1, unsigned char data2)
; {
	.dbline 6439
;  unsigned int data3=0;
	clr R20
	clr R21
	.dbline 6441
;  
;  data3 = data1;
	mov R20,R16
	clr R21
	.dbline 6442
;  data3 = data3 << 8;
	mov R21,R20
	clr R20
	.dbline 6443
;  data3 = data3 | data2;
	mov R2,R18
	clr R3
	or R20,R2
	or R21,R3
	.dbline 6445
;  
;  return data3;
	movw R16,R20
	.dbline -2
L2167:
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
	.dbline 6449
; }
; /*****************************************************************/
; unsigned int End_Gain_Conversion(unsigned char data1, unsigned char data2)
; {
	.dbline 6450
;  unsigned int data3=0;
	clr R20
	clr R21
	.dbline 6452
;  
;  data3 = data1;
	mov R20,R16
	clr R21
	.dbline 6453
;  data3 = data3 << 8;
	mov R21,R20
	clr R20
	.dbline 6454
;  data3 = data3 | data2;
	mov R2,R18
	clr R3
	or R20,R2
	or R21,R3
	.dbline 6456
;  
;  return data3;
	movw R16,R20
	.dbline -2
L2168:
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
	.dbline 6461
; }
; /************* END OF THE DOLBY METADATA ROUTINES ****************/
; /*****************************************************************/
; unsigned char INVERT_DATA(unsigned char data)
; {
	.dbline 6464
;  unsigned char i;
;  
;  i = data ^ 0xFF;				   //invert data
	ldi R24,255
	ldi R25,0
	mov R20,R16
	clr R21
	eor R20,R24
	eor R21,R25
	.dbline 6466
; 
;  return i;
	mov R16,R20
	.dbline -2
L2169:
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
	.dbline 6470
; }  
; /**************************************************************/
; void TRANSLATE_AUDIO_INPUT_TYPE(void)
; {
	.dbline 6473
;  unsigned char i;
;  
;  i = INVERT_DATA(Astatus);					// invert status register
	lds R16,_Astatus
	xcall _INVERT_DATA
	mov R20,R16
	.dbline 6474
;  i = i & Adata;								// 1 = DATA, 0 = PCM
	lds R2,_Adata
	and R20,R2
	.dbline 6475
;  PORTC = PORTC & CS8416_AUDIO_TYPE_MASK | i;
	in R24,0x15
	andi R24,240
	or R24,R20
	out 0x15,R24
	.dbline -2
L2170:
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
	.dbline 6480
;  //PORTC = PORTC | i;
; }
; /*****************************************************************/
; unsigned char ISOLATE_INPUT_STATUS(unsigned char data)
; {
	.dbline 6481
;  data = INVERT_DATA(data);			// from the CS8416 locked = 0, not locked = 1
	mov R16,R20
	xcall _INVERT_DATA
	mov R20,R16
	.dbline 6483
;   
;  if (mode == MODE2){
	lds R24,_mode
	cpi R24,2
	brne L2172
	.dbline 6483
	.dbline 6484
;  	data = data & INPUT_MASK_MODE2;
	andi R20,15
	.dbline 6485
; 	}
	xjmp L2173
L2172:
	.dbline 6489
;  //else if ((input_type == SDI12) || (input_type == SDI34)){
;  //   data = data & (INPUT1_MASK || INPUT2_MASK);		// need to isolate for input1 and input2
;  //	}	
;  else{
	.dbline 6490
;  	if (input == NO1)
	lds R24,_input
	cpi R24,49
	brne L2174
	.dbline 6491
;  	   data = data & INPUT1_MASK;		// need to isolate for input1
	andi R20,1
L2174:
	.dbline 6492
;     if (input == NO2)
	lds R24,_input
	cpi R24,50
	brne L2176
	.dbline 6493
;  	   data = data & INPUT2_MASK;		// need to isolate for input2
	andi R20,2
L2176:
	.dbline 6494
;     if (input == NO3)
	lds R24,_input
	cpi R24,51
	brne L2178
	.dbline 6495
;  	   data = data & INPUT3_MASK;		// need to isolate for input3
	andi R20,4
L2178:
	.dbline 6496
;     if (input == NO4)
	lds R24,_input
	cpi R24,52
	brne L2180
	.dbline 6497
;  	   data = data & INPUT4_MASK;		// need to isolate for input4
	andi R20,8
L2180:
	.dbline 6498
; 	}
L2173:
	.dbline 6500
; 	
;  return data;
	mov R16,R20
	.dbline -2
L2171:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r data 20 c
	.dbend
	.dbfunc e TRANSLATE_AUDIO_REFERENCE_INPUT _TRANSLATE_AUDIO_REFERENCE_INPUT fV
	.even
_TRANSLATE_AUDIO_REFERENCE_INPUT::
	.dbline -1
	.dbline 6504
; }
; /*****************************************************************/
; void TRANSLATE_AUDIO_REFERENCE_INPUT(void)
; {
	.dbline 6505
;  if (reference == INTERNAL)
	lds R2,_reference
	tst R2
	brne L2183
	.dbline 6506
;   	CS8416_write5(0x04,0x80); 		// internal reference
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write5
L2183:
	.dbline 6507
;  if (reference == AES75)
	lds R24,_reference
	cpi R24,1
	brne L2185
	.dbline 6508
;  	CS8416_write5(0x04,0x88); 		// AES75 reference
	ldi R18,136
	ldi R16,4
	xcall _CS8416_write5
L2185:
	.dbline 6509
	lds R24,_reference
	cpi R24,2
	brne L2187
	.dbline 6510
	ldi R18,146
	ldi R16,4
	xcall _CS8416_write5
L2187:
	.dbline -2
L2182:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e DATA_initialization _DATA_initialization fV
;              i -> R16
	.even
_DATA_initialization::
	.dbline -1
	.dbline 6516
;  if (reference == AES110)
;  	CS8416_write5(0x04,0x92); 		// AES110 reference
; }
; /*****************************************************************/
; /* 			EEPROM FUNCTIONS									 */
; /*****************************************************************/
; void DATA_initialization(void)
; {
	.dbline 6519
;  unsigned char i;
;  
;  i=0;
	clr R16
	xjmp L2191
L2190:
	.dbline 6520
	.dbline 6521
	ldi R24,<_mix_gainA
	ldi R25,>_mix_gainA
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,61
	std z+0,R24
	.dbline 6522
	inc R16
	.dbline 6523
L2191:
	.dbline 6520
;  while (i<8){
	cpi R16,8
	brlo L2190
	.dbline 6524
;  	   mix_gainA[i] = 61;
; 	   i++;
; 	   }
;  i=0;
	clr R16
	xjmp L2194
L2193:
	.dbline 6525
	.dbline 6526
	ldi R24,<_mix_gainB
	ldi R25,>_mix_gainB
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,61
	std z+0,R24
	.dbline 6527
	inc R16
	.dbline 6528
L2194:
	.dbline 6525
;  while (i<8){
	cpi R16,8
	brlo L2193
	.dbline 6529
;  	   mix_gainB[i] = 61;
; 	   i++;
; 	   }
;  i=0;
	clr R16
	xjmp L2197
L2196:
	.dbline 6530
	.dbline 6531
	ldi R24,<_mix_gainC
	ldi R25,>_mix_gainC
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,61
	std z+0,R24
	.dbline 6532
	inc R16
	.dbline 6533
L2197:
	.dbline 6530
;  while (i<8){
	cpi R16,8
	brlo L2196
	.dbline 6534
;  	   mix_gainC[i] = 61;
; 	   i++;
; 	   }
;  i=0;
	clr R16
	xjmp L2200
L2199:
	.dbline 6535
	.dbline 6536
	ldi R24,<_mix_gainD
	ldi R25,>_mix_gainD
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,61
	std z+0,R24
	.dbline 6537
	inc R16
	.dbline 6538
L2200:
	.dbline 6535
;  while (i<8){
	cpi R16,8
	brlo L2199
	.dbline 6539
;  	   mix_gainD[i] = 61;
; 	   i++;
; 	   }
;  i=0;
	clr R16
	xjmp L2203
L2202:
	.dbline 6540
	.dbline 6541
	ldi R24,<_mix_gainA_R
	ldi R25,>_mix_gainA_R
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,61
	std z+0,R24
	.dbline 6542
	inc R16
	.dbline 6543
L2203:
	.dbline 6540
;  while (i<8){
	cpi R16,8
	brlo L2202
	.dbline 6544
;  	   mix_gainA_R[i] = 61;
; 	   i++;
; 	   }
;  i=0;
	clr R16
	xjmp L2206
L2205:
	.dbline 6545
	.dbline 6546
	ldi R24,<_mix_gainB_R
	ldi R25,>_mix_gainB_R
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,61
	std z+0,R24
	.dbline 6547
	inc R16
	.dbline 6548
L2206:
	.dbline 6545
;  while (i<8){
	cpi R16,8
	brlo L2205
	.dbline 6549
;  	   mix_gainB_R[i] = 61;
; 	   i++;
; 	   }
;  i=0;
	clr R16
	xjmp L2209
L2208:
	.dbline 6550
	.dbline 6551
	ldi R24,<_mix_gainC_R
	ldi R25,>_mix_gainC_R
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,61
	std z+0,R24
	.dbline 6552
	inc R16
	.dbline 6553
L2209:
	.dbline 6550
;  while (i<8){
	cpi R16,8
	brlo L2208
	.dbline 6554
;  	   mix_gainC_R[i] = 61;
; 	   i++;
; 	   }
;  i=0;
	clr R16
	xjmp L2212
L2211:
	.dbline 6555
	.dbline 6556
	ldi R24,<_mix_gainD_R
	ldi R25,>_mix_gainD_R
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,61
	std z+0,R24
	.dbline 6557
	inc R16
	.dbline 6558
L2212:
	.dbline 6555
;  while (i<8){
	cpi R16,8
	brlo L2211
	.dbline 6560
;  	   mix_gainD_R[i] = 61;
; 	   i++;
; 	   }
; 	   
;  ALTERA_BUFFER_in[0] = ALIGNED_DATA0;
	ldi R24,86
	sts _ALTERA_BUFFER_in,R24
	.dbline 6561
;  ALTERA_BUFFER_in[1] = ALIGNED_DATA1;
	ldi R24,50
	sts _ALTERA_BUFFER_in+1,R24
	.dbline 6562
;  ALTERA_BUFFER_in[2] = ALIGNED_DATA2;
	ldi R24,48
	sts _ALTERA_BUFFER_in+2,R24
	.dbline 6563
;  ALTERA_BUFFER_in[3] = ALIGNED_DATA3;
	ldi R24,49
	sts _ALTERA_BUFFER_in+3,R24
	.dbline -2
L2189:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.dbfunc e SAVE_MIX_IN_EEPROM _SAVE_MIX_IN_EEPROM fV
	.even
_SAVE_MIX_IN_EEPROM::
	sbiw R28,4
	.dbline -1
	.dbline 6568
;  
; }
; /*************************************************************/
; void SAVE_MIX_IN_EEPROM(void)
; {
	.dbline 6569
;  if ((save_data == YES) && (preset_gain_receive != YES)){
	lds R24,_save_data
	cpi R24,1
	breq X91
	xjmp L2218
X91:
	lds R24,_preset_gain_receive
	cpi R24,1
	brne X92
	xjmp L2218
X92:
	.dbline 6569
	.dbline 6570
;  	UART0_disable();
	xcall _UART0_disable
	.dbline 6571
; 	SPI_disable();
	xcall _SPI_disable
	.dbline 6573
; 	
;  	save_data = NO;
	clr R2
	sts _save_data,R2
	.dbline 6574
;     current_preset = NO_PRESET;
	ldi R24,255
	sts _current_preset,R24
	.dbline 6576
; 	
;  	if (save_preset == PRESETA){
	lds R2,_save_preset
	tst R2
	brne L2220
	.dbline 6576
	xjmp L2223
L2222:
	.dbline 6579
	wdr
L2223:
	.dbline 6578
;   	   // Store key information, if startup does not read 0xAA at address 64 do not allow information to be read from EEPROM
;    	   while (EEPROMwrite(KEY_ADDRESS, KEY))
	ldi R18,170
	ldi R16,255
	ldi R17,0
	xcall _EEPROMwrite
	cpi R16,0
	cpc R16,R17
	brne L2222
X87:
	.dbline 6581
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
	.dbline 6582
; 	   }
	xjmp L2221
L2220:
	.dbline 6584
; 	   
;  	else if (save_preset == PRESETB){
	lds R24,_save_preset
	cpi R24,1
	brne L2225
	.dbline 6584
	xjmp L2228
L2227:
	.dbline 6587
	wdr
L2228:
	.dbline 6586
;        // Store key information, if startup does not read 0xAA at address 64 do not allow information to be read from EEPROM
;   	   while (EEPROMwrite(KEY_ADDRESS-1, KEY))
	ldi R18,170
	ldi R16,254
	ldi R17,0
	xcall _EEPROMwrite
	cpi R16,0
	cpc R16,R17
	brne L2227
X88:
	.dbline 6589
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
	.dbline 6590
; 	   }
	xjmp L2226
L2225:
	.dbline 6592
; 	   
;  	else if (save_preset == PRESETC){
	lds R24,_save_preset
	cpi R24,2
	brne L2230
	.dbline 6592
	xjmp L2233
L2232:
	.dbline 6595
	wdr
L2233:
	.dbline 6594
;        // Store key information, if startup does not read 0xAA at address 64 do not allow information to be read from EEPROM
;        while (EEPROMwrite(KEY_ADDRESS-2, KEY))
	ldi R18,170
	ldi R16,253
	ldi R17,0
	xcall _EEPROMwrite
	cpi R16,0
	cpc R16,R17
	brne L2232
X89:
	.dbline 6597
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
	.dbline 6598
; 	   }
	xjmp L2231
L2230:
	.dbline 6600
; 	   
;  	else if (save_preset == PRESETD){
	lds R24,_save_preset
	cpi R24,3
	brne L2235
	.dbline 6600
	xjmp L2238
L2237:
	.dbline 6603
	wdr
L2238:
	.dbline 6602
;        // Store key information, if startup does not read 0xAA at address 64 do not allow information to be read from EEPROM
;        while (EEPROMwrite(KEY_ADDRESS-3, KEY))
	ldi R18,170
	ldi R16,252
	ldi R17,0
	xcall _EEPROMwrite
	cpi R16,0
	cpc R16,R17
	brne L2237
X90:
	.dbline 6605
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
	.dbline 6606
; 	   }
L2235:
L2231:
L2226:
L2221:
	.dbline 6608
	xcall _UART0_enable
	.dbline 6609
	xcall _SPI_enable
	.dbline 6611
L2218:
	.dbline -2
L2217:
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
	.dbline 6615
; 	   
; 	UART0_enable();
; 	SPI_enable();
; 	
;  	}
; }
; /*************************************************************/
; void SAVE(unsigned char data1, unsigned char data2, unsigned char *data3, unsigned char *data4)
; {
	.dbline 6616
;  int index = 0;
	clr R20
	clr R21
	xjmp L2242
L2241:
	.dbline 6619
	wdr
L2242:
	.dbline 6618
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
	brne L2241
X93:
	.dbline 6622
; 		WDR();
; 		
; 	// clear watchdog timer, just in case
;  	WDR();
	wdr
	.dbline 6623
;  	index++;
	subi R20,255  ; offset = 1
	sbci R21,255
	xjmp L2245
L2244:
	.dbline 6626
	wdr
L2245:
	.dbline 6625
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
	brne L2244
X94:
	.dbline 6629
; 		WDR();
; 	 
; 	// clear watchdog timer, just in case
; 	WDR();
	wdr
	.dbline 6630
; 	index++;
	subi R20,255  ; offset = 1
	sbci R21,255
	xjmp L2248
X95:
	.dbline 6632
; 	
;  while (index < 10){
L2250:
	.dbline 6634
	wdr
L2251:
	.dbline 6633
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
	brne L2250
X96:
	.dbline 6637
	wdr
	.dbline 6639
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 6640
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 6641
L2248:
	.dbline 6632
	cpi R20,10
	ldi R30,0
	cpc R21,R30
	brlt L2251
	xjmp L2254
X97:
	.dbline 6643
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
L2256:
	.dbline 6645
	wdr
L2257:
	.dbline 6644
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
	brne L2256
X98:
	.dbline 6648
	wdr
	.dbline 6650
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 6651
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 6652
L2254:
	.dbline 6643
	cpi R20,18
	ldi R30,0
	cpc R21,R30
	brlt L2257
	.dbline -2
L2240:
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
	.dbline 6657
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
	.dbline 6658
;  unsigned char data, index=1, array_index=0;
	ldi R20,1
	.dbline 6658
	clr R22
	.dbline 6660
;  
;  UART0_disable();
	xcall _UART0_disable
	.dbline 6661
;  SPI_disable();
	xcall _SPI_disable
	.dbline 6663
; 	
;  data = EEPROMread(KEY_ADDRESS);		// check if valid data has been stored in EEPROM
	ldi R16,255
	ldi R17,0
	xcall _EEPROMread
	mov R10,R16
	.dbline 6665
;  
;  if (data == KEY){
	cpi R16,170
	brne L2260
	.dbline 6665
	.dbline 6666
;  	index = 1;
	.dbline 6667
; 	mix_channelsA_Ldata = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	sts _mix_channelsA_Ldata,R16
	.dbline 6669
; 	// clear watchdog timer, just in case
;  	index++;
	inc R20
	.dbline 6670
; 	WDR();
	wdr
	.dbline 6672
; 	
; 	mix_channelsA_Rdata = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	sts _mix_channelsA_Rdata,R16
	.dbline 6673
; 	index++;
	inc R20
	.dbline 6675
; 	
; 	array_index = 0;
	.dbline 6677
;  	// clear watchdog timer, just in case
;  	WDR();
	wdr
	xjmp L2263
L2262:
	.dbline 6679
	.dbline 6680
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
	.dbline 6681
	inc R20
	.dbline 6682
	inc R22
	.dbline 6683
L2263:
	.dbline 6679
; 	  
; 	while (array_index < 8){
	cpi R22,8
	brlo L2262
	.dbline 6685
; 	  mix_gainA[array_index] = EEPROMread(index);
; 	  index++;
; 	  array_index++;
; 	  }
; 	 
; 	  array_index = 0;
	clr R22
	.dbline 6687
;  	  // clear watchdog timer, just in case
;  	  WDR();
	wdr
	xjmp L2266
L2265:
	.dbline 6689
	.dbline 6690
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
	.dbline 6691
	inc R20
	.dbline 6692
	inc R22
	.dbline 6693
L2266:
	.dbline 6689
; 	  
; 	while (array_index < 8){
	cpi R22,8
	brlo L2265
	.dbline 6694
; 	  mix_gainA_R[array_index] = EEPROMread(index);
; 	  index++;
; 	  array_index++;
; 	  }
;  }
L2260:
	.dbline 6696
;  
;  data = EEPROMread(KEY_ADDRESS-1);		// check if valid data has been stored in EEPROM
	ldi R16,254
	ldi R17,0
	xcall _EEPROMread
	mov R10,R16
	.dbline 6697
;  array_index=0
	clr R22
	wdr
	.dbline 6700
;  // clear watchdog timer, just in case
;  WDR();
;  if (data == KEY){
	cpi R16,170
	breq X99
	xjmp L2268
X99:
	.dbline 6700
	.dbline 6701
; 	index = 19;
	ldi R20,19
	.dbline 6702
; 	mix_channelsB_Ldata = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	sts _mix_channelsB_Ldata,R16
	.dbline 6704
; 	// clear watchdog timer, just in case
;  	index++;
	inc R20
	.dbline 6705
; 	WDR();
	wdr
	.dbline 6707
; 	
; 	mix_channelsB_Rdata = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	sts _mix_channelsB_Rdata,R16
	.dbline 6708
; 	index++;
	inc R20
	.dbline 6710
; 	
; 	array_index = 0;
	.dbline 6712
;  	// clear watchdog timer, just in case
;  	WDR();
	wdr
	xjmp L2271
L2270:
	.dbline 6714
	.dbline 6715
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
	.dbline 6716
	inc R20
	.dbline 6717
	inc R22
	.dbline 6718
L2271:
	.dbline 6714
; 	  
; 	while (array_index < 8){
	cpi R22,8
	brlo L2270
	.dbline 6720
; 	  mix_gainB[array_index] = EEPROMread(index);
; 	  index++;
; 	  array_index++;
; 	  }
; 	  
; 	  array_index=0;
	clr R22
	.dbline 6722
;  	  // clear watchdog timer, just in case
;  	  WDR();
	wdr
	xjmp L2274
L2273:
	.dbline 6724
	.dbline 6725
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
	.dbline 6726
	inc R20
	.dbline 6727
	inc R22
	.dbline 6728
L2274:
	.dbline 6724
; 	  
; 	while (array_index < 8){
	cpi R22,8
	brlo L2273
	.dbline 6729
; 	  mix_gainB_R[array_index] = EEPROMread(index);
; 	  index++;
; 	  array_index++;
; 	  }
;   }
L2268:
	.dbline 6731
;   
;   data = EEPROMread(KEY_ADDRESS-2);		// check if valid data has been stored in EEPROM
	ldi R16,253
	ldi R17,0
	xcall _EEPROMread
	mov R10,R16
	.dbline 6732
;   array_index=0;
	clr R22
	.dbline 6734
;   // clear watchdog timer, just in case
;   WDR();
	wdr
	.dbline 6735
;   if (data == KEY){
	cpi R16,170
	breq X100
	xjmp L2276
X100:
	.dbline 6735
	.dbline 6736
; 	index = 37;
	ldi R20,37
	.dbline 6737
; 	mix_channelsC_Ldata = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	sts _mix_channelsC_Ldata,R16
	.dbline 6739
; 	// clear watchdog timer, just in case
;  	index++;
	inc R20
	.dbline 6740
; 	WDR();
	wdr
	.dbline 6742
; 	
; 	mix_channelsC_Rdata = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	sts _mix_channelsC_Rdata,R16
	.dbline 6743
; 	index++;
	inc R20
	.dbline 6745
; 	
; 	array_index=0;
	.dbline 6747
; 	// clear watchdog timer, just in case
; 	WDR();
	wdr
	xjmp L2279
L2278:
	.dbline 6749
	.dbline 6750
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
	.dbline 6751
	inc R20
	.dbline 6752
	inc R22
	.dbline 6753
L2279:
	.dbline 6749
; 	
; 	while (array_index < 8){
	cpi R22,8
	brlo L2278
	.dbline 6755
; 	  mix_gainC[array_index] = EEPROMread(index);
; 	  index++;
; 	  array_index++;
; 	  }
; 	  
; 	  array_index=0;
	clr R22
	.dbline 6757
; 	  // clear watchdog timer, just in case
; 	  WDR();
	wdr
	xjmp L2282
L2281:
	.dbline 6759
	.dbline 6760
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
	.dbline 6761
	inc R20
	.dbline 6762
	inc R22
	.dbline 6763
L2282:
	.dbline 6759
; 	
; 	while (array_index < 8){
	cpi R22,8
	brlo L2281
	.dbline 6764
; 	  mix_gainC_R[array_index] = EEPROMread(index);
; 	  index++;
; 	  array_index++;
; 	  }
;    }
L2276:
	.dbline 6766
;    
;    data = EEPROMread(KEY_ADDRESS-3);		// check if valid data has been stored in EEPROM
	ldi R16,252
	ldi R17,0
	xcall _EEPROMread
	mov R10,R16
	.dbline 6767
;    array_index=0;
	clr R22
	.dbline 6769
;    // clear watchdog timer, just in case
;    WDR();
	wdr
	.dbline 6770
;    if (data == KEY){
	cpi R16,170
	breq X101
	xjmp L2284
X101:
	.dbline 6770
	.dbline 6771
;    	 index = 55;
	ldi R20,55
	.dbline 6772
; 	 mix_channelsD_Ldata = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	sts _mix_channelsD_Ldata,R16
	.dbline 6774
; 	// clear watchdog timer, just in case
;  	index++;
	inc R20
	.dbline 6775
; 	WDR();
	wdr
	.dbline 6777
; 	
; 	mix_channelsD_Rdata = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	sts _mix_channelsD_Rdata,R16
	.dbline 6778
; 	index++;
	inc R20
	.dbline 6780
; 		
; 	array_index=0;
	.dbline 6782
; 	// clear watchdog timer, just in case
; 	WDR();
	wdr
	xjmp L2287
L2286:
	.dbline 6784
	.dbline 6785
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
	.dbline 6786
	inc R20
	.dbline 6787
	inc R22
	.dbline 6788
L2287:
	.dbline 6784
; 	    
; 	while (array_index < 8){
	cpi R22,8
	brlo L2286
	.dbline 6790
; 	  mix_gainD[array_index] = EEPROMread(index);
; 	  index++;
; 	  array_index++;
; 	  }
; 	  
; 	  array_index=0;
	clr R22
	.dbline 6792
; 	  // clear watchdog timer, just in case
; 	  WDR();
	wdr
	xjmp L2290
L2289:
	.dbline 6794
	.dbline 6795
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
	.dbline 6796
	inc R20
	.dbline 6797
	inc R22
	.dbline 6798
L2290:
	.dbline 6794
; 	    
; 	while (array_index < 8){
	cpi R22,8
	brlo L2289
	.dbline 6799
; 	  mix_gainD_R[array_index] = EEPROMread(index);
; 	  index++;
; 	  array_index++;
; 	  }
; 	}
L2284:
	.dbline 6801
; 	
;   UART0_enable();
	xcall _UART0_enable
	.dbline 6802
;   SPI_enable();
	xcall _SPI_enable
	.dbline -2
L2259:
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
	.dbline 6807
; 	
; }
; /*************************************************************/
; unsigned char RECALL(unsigned char offset)
; {
	.dbline 6808
;  unsigned char index = offset, array_index = 0;
	mov R22,R10
	.dbline 6808
	clr R20
	xjmp L2294
L2293:
	.dbline 6811
	.dbline 6812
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
	.dbline 6813
	inc R22
	.dbline 6814
	inc R20
	.dbline 6817
	wdr
	.dbline 6818
L2294:
	.dbline 6811
;  unsigned char data1[CHANNELS];
;  
;  while (index < (offset + 8)){
	mov R24,R10
	subi R24,248    ; addi 8
	cp R22,R24
	brlo L2293
	.dbline 6820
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
L2292:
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
	.dbline 6824
; }
; /*************************************************************/
; void SAVE_MODE_IN_EEPROM(void)
; {
	.dbline 6826
;  
;  UART0_disable();
	xcall _UART0_disable
	.dbline 6827
;  SPI_disable();
	xcall _SPI_disable
	xjmp L2299
L2298:
	.dbline 6831
	wdr
L2299:
	.dbline 6830
;  
;  // Store key information, if startup does not read 0xAA at address 64 do not allow information to be read from EEPROM
;    	while (EEPROMwrite(KEY_ADDRESS_MODE, KEY))
	ldi R18,170
	ldi R16,230
	ldi R17,0
	xcall _EEPROMwrite
	cpi R16,0
	cpc R16,R17
	brne L2298
X102:
	.dbline 6833
; 		WDR();
; 	
; 	WDR();
	wdr
	.dbline 6834
;  	SAVE_DATA(MODE_ADDRESS, mode);
	lds R18,_mode
	ldi R16,229
	xcall _SAVE_DATA
	.dbline 6835
; 	WDR();
	wdr
	.dbline 6836
; 	SAVE_DATA(OUTPUT_ADDRESS, output);
	lds R18,_output
	ldi R16,228
	xcall _SAVE_DATA
	.dbline 6837
; 	WDR();
	wdr
	.dbline 6838
; 	SAVE_DATA(DIM_ADDRESS, dim);
	lds R18,_dim
	ldi R16,227
	xcall _SAVE_DATA
	.dbline 6839
; 	WDR();
	wdr
	.dbline 6840
; 	SAVE_DATA(SPEAKER_ADDRESS, speaker_enabled);
	lds R18,_speaker_enabled
	ldi R16,226
	xcall _SAVE_DATA
	.dbline 6841
; 	WDR();
	wdr
	.dbline 6842
; 	SAVE_DATA(MONITOR_ADDRESS, monitor_output);
	lds R18,_monitor_output
	ldi R16,225
	xcall _SAVE_DATA
	.dbline 6843
; 	WDR();
	wdr
	.dbline 6844
; 	SAVE_DATA(REFERENCE_ADDRESS, reference);
	lds R18,_reference
	ldi R16,224
	xcall _SAVE_DATA
	.dbline 6845
; 	WDR();
	wdr
	.dbline 6846
; 	SAVE_DATA(CALIBRATION_ADDRESS, calibration);
	lds R18,_calibration
	ldi R16,222
	xcall _SAVE_DATA
	.dbline 6847
; 	WDR();
	wdr
	.dbline 6849
; 			
;  UART0_enable();
	xcall _UART0_enable
	.dbline 6850
;  SPI_enable();
	xcall _SPI_enable
	.dbline -2
L2297:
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
	.dbline 6855
;  	
; }
; /*************************************************************/
; void SAVE_DATA(unsigned char address1, unsigned char data1)
; {
	xjmp L2303
L2302:
	.dbline 6857
	wdr
L2303:
	.dbline 6856
;  while (EEPROMwrite(address1, data1))
	mov R18,R20
	mov R16,R22
	clr R17
	xcall _EEPROMwrite
	cpi R16,0
	cpc R16,R17
	brne L2302
X103:
	.dbline -2
L2301:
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
	.dbline 6861
; 	WDR();
; }
; /*************************************************************/
; void RECALL_MODE_FROM_EEPROM(void)
; {
	.dbline 6864
;  unsigned char data;
;  
;  UART0_disable();
	xcall _UART0_disable
	.dbline 6865
;  SPI_disable();
	xcall _SPI_disable
	.dbline 6867
; 	
;  data = EEPROMread(KEY_ADDRESS_MODE);		// check if valid data has been stored in EEPROM
	ldi R16,230
	ldi R17,0
	xcall _EEPROMread
	mov R20,R16
	.dbline 6869
;  
;  if (data == KEY){
	cpi R16,170
	breq X104
	xjmp L2306
X104:
	.dbline 6869
	.dbline 6870
;  	WDR();
	wdr
	.dbline 6871
; 	mode = EEPROMread(MODE_ADDRESS);
	ldi R16,229
	ldi R17,0
	xcall _EEPROMread
	sts _mode,R16
	.dbline 6872
; 	setup_temp_mode = mode;
	mov R2,R16
	sts _setup_temp_mode,R2
	.dbline 6873
; 	WDR();
	wdr
	.dbline 6874
; 	output = EEPROMread(OUTPUT_ADDRESS);
	ldi R16,228
	ldi R17,0
	xcall _EEPROMread
	sts _output,R16
	.dbline 6875
; 	WDR();
	wdr
	.dbline 6876
; 	dim = EEPROMread(DIM_ADDRESS);
	ldi R16,227
	ldi R17,0
	xcall _EEPROMread
	sts _dim,R16
	.dbline 6877
; 	WDR();
	wdr
	.dbline 6878
; 	speaker_enabled = EEPROMread(SPEAKER_ADDRESS);
	ldi R16,226
	ldi R17,0
	xcall _EEPROMread
	sts _speaker_enabled,R16
	.dbline 6879
; 	WDR();
	wdr
	.dbline 6880
; 	monitor_output = EEPROMread(MONITOR_ADDRESS);
	ldi R16,225
	ldi R17,0
	xcall _EEPROMread
	sts _monitor_output,R16
	.dbline 6881
; 	WDR();
	wdr
	.dbline 6882
; 	reference = EEPROMread(REFERENCE_ADDRESS);
	ldi R16,224
	ldi R17,0
	xcall _EEPROMread
	sts _reference,R16
	.dbline 6883
; 	WDR();
	wdr
	.dbline 6884
; 	input_type = EEPROMread(SOURCE_ADDRESS);
	ldi R16,223
	ldi R17,0
	xcall _EEPROMread
	sts _input_type,R16
	.dbline 6885
; 	WDR();
	wdr
	.dbline 6886
; 	calibration = EEPROMread(CALIBRATION_ADDRESS);
	ldi R16,222
	ldi R17,0
	xcall _EEPROMread
	sts _calibration,R16
	.dbline 6887
; 	WDR();
	wdr
	.dbline 6888
; 	}
L2306:
	.dbline 6890
; 
;  UART0_enable();
	xcall _UART0_enable
	.dbline 6891
;  SPI_enable();
	xcall _SPI_enable
	.dbline -2
L2305:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r data 20 c
	.dbend
	.dbfunc e CALIBRATION_SETUP _CALIBRATION_SETUP fV
	.even
_CALIBRATION_SETUP::
	.dbline -1
	.dbline 6896
; 	
; }
; /*****************************************************************/
; void CALIBRATION_SETUP(void)
; {
	.dbline 6900
	lds R16,_calibration
	clr R17
	cpi R16,39
	ldi R30,0
	cpc R17,R30
	breq L2312
	cpi R16,41
	ldi R30,0
	cpc R17,R30
	breq L2313
	cpi R16,43
	ldi R30,0
	cpc R17,R30
	breq L2314
	cpi R16,45
	ldi R30,0
	cpc R17,R30
	breq L2315
	cpi R16,47
	ldi R30,0
	cpc R17,R30
	breq L2316
	cpi R16,49
	ldi R30,0
	cpc R17,R30
	breq L2317
	cpi R16,51
	ldi R30,0
	cpc R17,R30
	breq L2318
	xjmp L2309
X105:
	.dbline 6900
; 
;  //calibration_data = calibration;
;  
;  switch(calibration){
L2312:
	.dbline 6902
;   case 39:			  	// -22 reference
;   	   calibration_data = 0;
	clr R2
	sts _calibration_data,R2
	.dbline 6903
; 	   break;
	xjmp L2310
L2313:
	.dbline 6905
;   case 41:	 			// -20
;   	   calibration_data = 1;
	ldi R24,1
	sts _calibration_data,R24
	.dbline 6906
; 	   break;
	xjmp L2310
L2314:
	.dbline 6908
;   case 43:	 			// -18
;   	   calibration_data = 2;
	ldi R24,2
	sts _calibration_data,R24
	.dbline 6909
; 	   break;
	xjmp L2310
L2315:
	.dbline 6911
;   case 45:	 			// -16
;   	   calibration_data = 3;
	ldi R24,3
	sts _calibration_data,R24
	.dbline 6912
; 	   break;
	xjmp L2310
L2316:
	.dbline 6914
;   case 47:	 			// -14
;   	   calibration_data = 4;
	ldi R24,4
	sts _calibration_data,R24
	.dbline 6915
; 	   break;
	xjmp L2310
L2317:
	.dbline 6917
;   case 49:	 			// -12
;   	   calibration_data = 5;
	ldi R24,5
	sts _calibration_data,R24
	.dbline 6918
; 	   break;
	xjmp L2310
L2318:
	.dbline 6920
;   case 51:	 			// -10
;   	   calibration_data = 6;
	ldi R24,6
	sts _calibration_data,R24
	.dbline 6921
; 	   break;
	xjmp L2310
L2309:
	.dbline 6923
	nop
	.dbline 6924
L2310:
	.dbline -2
L2308:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e ANALOG_CHECK _ANALOG_CHECK fV
	.even
_ANALOG_CHECK::
	.dbline -1
	.dbline 6928
;   default:	 
;   	   NOP();
; 	   }
; } 
; /*************************************************************/
; void ANALOG_CHECK(void)
; {
	.dbline 6929
;  if ((PORTF & BIT3) == 0)
	lds R2,98
	sbrc R2,3
	rjmp L2320
	.dbline 6930
;  	analog_available = YES;
	ldi R24,1
	sts _analog_available,R24
	xjmp L2321
L2320:
	.dbline 6932
	clr R2
	sts _analog_available,R2
L2321:
	.dbline -2
L2319:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e main _main fV
	.even
_main::
	.dbline -1
	.dbline 6939
;  else
;  	 analog_available = NO;
; }
; 
; /*****************************************************************/
; /*			MAIN PROGRAM STARTS HERE							 */
; /*****************************************************************/
; void main()
; {
	.dbline 6940
;  	initialization();
	xcall _initialization
	.dbline 6942
;  	
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 6943
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 6944
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 6946
; 	
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 6947
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 6948
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 6950
; 	
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 6951
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 6952
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 6954
; 	
; 	CONFIGURE_ALTERA();
	xcall _CONFIGURE_ALTERA
	.dbline 6960
; 	//LOAD_ALTERA();
; /*	//initialize the audio reciever
;  	init_CS8416();
;  	//initialize the DSP
; 	RESET_SHARC();*/
; 	RECALL_MODE_FROM_EEPROM();
	xcall _RECALL_MODE_FROM_EEPROM
	.dbline 6961
; 	RECALL_MIX_FROM_EEPROM();
	xcall _RECALL_MIX_FROM_EEPROM
	.dbline 6963
; 	
; 	ALTERA_TRANSLATE_UART0();  			 	 	   		   // sort data from UART for ALTERA
	xcall _ALTERA_TRANSLATE_UART0
	.dbline 6964
; 	ALTERA_SORT();		  	   			 	 	   		   // sort data to be sent to ALTERA
	xcall _ALTERA_SORT
	.dbline 6965
; 	ALTERA_read_write();		  	   			 	 	   // reads and writes data to the Altera
	xcall _ALTERA_read_write
	.dbline 6968
; 	
; 	//initialize the audio reciever
;  	init_CS8416();
	xcall _init_CS8416
	.dbline 6970
;  	//initialize the DSP
; 	RESET_SHARC();
	xcall _RESET_SHARC
	xjmp L2324
L2323:
	.dbline 6973
	.dbline 6974
	wdr
	.dbline 6978
	xcall _CS8416_READ_LOCK_ALL
	sts _Astatus,R16
	.dbline 6979
	xcall _RESET_CS8416_REF
	.dbline 6980
	lds R2,_Astatus
	sts _Adata,R2
	.dbline 6981
	xcall _TRANSLATE_AUDIO_INPUT_TYPE
	.dbline 6982
	lds R16,_Astatus
	xcall _ISOLATE_INPUT_STATUS
	sts _Astatus,R16
	.dbline 6983
	xcall _TRANSLATE_AUDIO_REFERENCE_INPUT
	.dbline 6984
	xcall _RESET_CS8416
	.dbline 6986
	wdr
	.dbline 7005
	xcall _ALTERA_TRANSLATE_UART0
	.dbline 7006
	xcall _ALTERA_SORT
	.dbline 7007
	xcall _ALTERA_read_write
	.dbline 7008
	xcall _ALIGNMENT_CHECK
	sts _error0,R16
	.dbline 7032
	in R16,0x1
	xcall _DOLBY_error
	sts _Dstatus,R16
	.dbline 7033
	xcall _SPI_translation
	.dbline 7034
	xcall _Metadata_translation
	.dbline 7036
	wdr
	.dbline 7042
	ldi R16,<_uart_rx_buffer0
	ldi R17,>_uart_rx_buffer0
	xcall _UART0_translate
	.dbline 7043
	xcall _UART0_setup
	.dbline 7044
	xcall _UART0_transmit_counter
	.dbline 7046
	wdr
	.dbline 7050
	xcall _UART1_translate
	.dbline 7052
	wdr
	.dbline 7055
	xcall _SAVE_MIX_IN_EEPROM
	.dbline 7056
	xcall _SPI_control
	.dbline 7058
	xcall _DOLBY_RESET
	.dbline 7061
L2324:
	.dbline 6972
	xjmp L2323
X106:
	.dbline -2
L2322:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\v200w\mode5\v200w.c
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
