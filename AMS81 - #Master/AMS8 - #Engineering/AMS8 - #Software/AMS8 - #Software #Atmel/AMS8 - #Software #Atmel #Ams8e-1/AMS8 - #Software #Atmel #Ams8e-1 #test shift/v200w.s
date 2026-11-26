	.module v200w.c
	.area data(ram, con, rel)
_lock_status::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e lock_status _lock_status c
_lock_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e lock_counter _lock_counter i
_ref_lock_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e ref_lock_counter _ref_lock_counter i
_ref_lock_status::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e ref_lock_status _ref_lock_status c
_input::
	.blkb 1
	.area idata
	.byte 49
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e input _input c
_input_type::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e input_type _input_type c
_pinput_type::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e pinput_type _pinput_type c
_information_refresh::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e information_refresh _information_refresh c
_data_available0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e data_available0 _data_available0 c
_uart_received0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e uart_received0 _uart_received0 c
_uart_rx_index0::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e uart_rx_index0 _uart_rx_index0 c
_uart_tx_index0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e uart_tx_index0 _uart_tx_index0 c
_tx_send_data0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e tx_send_data0 _tx_send_data0 c
_rx_index0::
	.blkb 1
	.area idata
	.byte 32
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e rx_index0 _rx_index0 c
_rx_index_temp0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e rx_index_temp0 _rx_index_temp0 c
_uart_sort_data0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e uart_sort_data0 _uart_sort_data0 c
_uart_new_data_sorted0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e uart_new_data_sorted0 _uart_new_data_sorted0 c
_uart_received_POUND0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e uart_received_POUND0 _uart_received_POUND0 c
_uart_received_DOLLAR0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e uart_received_DOLLAR0 _uart_received_DOLLAR0 c
_translate_index0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e translate_index0 _translate_index0 c
_POUND_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e POUND_index _POUND_index c
_DOLLAR_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e DOLLAR_index _DOLLAR_index c
_uart_byte0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e uart_byte0 _uart_byte0 c
_uart_byte0_next::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e uart_byte0_next _uart_byte0_next c
_uart_received1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e uart_received1 _uart_received1 c
_uart_rx_index1::
	.blkb 1
	.area idata
	.byte 9
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e uart_rx_index1 _uart_rx_index1 c
_uart_tx_index1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e uart_tx_index1 _uart_tx_index1 c
_uart_tx_data1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e uart_tx_data1 _uart_tx_data1 c
_tx_send_data1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e tx_send_data1 _tx_send_data1 c
_rx_index1::
	.blkb 1
	.area idata
	.byte 32
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e rx_index1 _rx_index1 c
_rx_index_temp1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e rx_index_temp1 _rx_index_temp1 c
_uart_sort_data1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e uart_sort_data1 _uart_sort_data1 c
_uart_new_data_sorted1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e uart_new_data_sorted1 _uart_new_data_sorted1 c
_uart_received_POUND1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e uart_received_POUND1 _uart_received_POUND1 c
_uart_received_DOLLAR1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e uart_received_DOLLAR1 _uart_received_DOLLAR1 c
_translate_index1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e translate_index1 _translate_index1 c
_uart_byte1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e uart_byte1 _uart_byte1 c
_uart_byte1_next::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e uart_byte1_next _uart_byte1_next c
_mode1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e mode1 _mode1 c
_mode2::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e mode2 _mode2 c
_ProgramNumber::
	.blkb 1
	.area idata
	.byte 49
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e ProgramNumber _ProgramNumber c
_reference::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e reference _reference c
_speaker_mute::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e speaker_mute _speaker_mute c
_volume_level::
	.blkb 1
	.area idata
	.byte 30
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e volume_level _volume_level c
_audio_monitor::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e audio_monitor _audio_monitor c
_preset_index::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e preset_index _preset_index c
_current_preset::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e current_preset _current_preset c
_save_preset::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e save_preset _save_preset c
_preset_selector::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e preset_selector _preset_selector c
_save_data::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e save_data _save_data c
_setup_mode::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e setup_mode _setup_mode c
_setup_temp_mode::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e setup_temp_mode _setup_temp_mode c
_PLEenable::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e PLEenable _PLEenable c
_PLE::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e PLE _PLE c
_pPLEenable::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e pPLEenable _pPLEenable c
_monitor::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e monitor _monitor c
_mode::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e mode _mode c
_output::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e output _output c
_monitorON::
	.blkb 1
	.area idata
	.byte 16
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e monitorON _monitorON c
_voiceover::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e voiceover _voiceover c
_VoiceoverEnable::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e VoiceoverEnable _VoiceoverEnable c
_swap::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e swap _swap c
_DimEnable::
	.blkb 1
	.area idata
	.byte 61
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e DimEnable _DimEnable c
_dim::
	.blkb 1
	.area idata
	.byte 61
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e dim _dim c
_bypass4::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e bypass4 _bypass4 c
_bypass3::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e bypass3 _bypass3 c
_bypass2::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e bypass2 _bypass2 c
_bypass1::
	.blkb 1
	.area idata
	.byte 16
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e bypass1 _bypass1 c
_DialNormEnabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e DialNormEnabled _DialNormEnabled c
_MixLevelEnabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e MixLevelEnabled _MixLevelEnabled c
_DataRateEnabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e DataRateEnabled _DataRateEnabled c
_FrameRateEnabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e FrameRateEnabled _FrameRateEnabled c
_ext_volume_level::
	.blkb 1
	.area idata
	.byte 30
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e ext_volume_level _ext_volume_level c
_error0::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e error0 _error0 c
_mode2volume::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e mode2volume _mode2volume c
_altera_aes4_input::
	.blkb 1
	.area idata
	.byte 3
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e altera_aes4_input _altera_aes4_input c
_altera_aes3_input_MSB::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e altera_aes3_input_MSB _altera_aes3_input_MSB c
_altera_aes3_input_LSB::
	.blkb 1
	.area idata
	.byte 2
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e altera_aes3_input_LSB _altera_aes3_input_LSB c
_altera_aes2_input::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e altera_aes2_input _altera_aes2_input c
_altera_aes1_input::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e altera_aes1_input _altera_aes1_input c
_altera_audio_input::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e altera_audio_input _altera_audio_input c
_altera_reference_input::
	.blkb 1
	.area idata
	.byte 5
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e altera_reference_input _altera_reference_input c
_demuxselect::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e demuxselect _demuxselect c
_demux12select::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e demux12select _demux12select c
_monitor_output::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e monitor_output _monitor_output c
_monitor_select::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e monitor_select _monitor_select c
_monitor_individual_channels::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e monitor_individual_channels _monitor_individual_channels c
_RAW_bitstream_format1::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e RAW_bitstream_format1 _RAW_bitstream_format1 c
_RAW_bitstream_format::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e RAW_bitstream_format _RAW_bitstream_format c
_buffer_count::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e buffer_count _buffer_count c
_loop_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e loop_counter _loop_counter i
_bit_depth::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e bit_depth _bit_depth c
_dolby_reset::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e dolby_reset _dolby_reset c
_bootloader::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e bootloader _bootloader c
_mode4_flag::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e mode4_flag _mode4_flag c
_mode4_non_input4_select::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e mode4_non_input4_select _mode4_non_input4_select c
_preset_gain_receive::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e preset_gain_receive _preset_gain_receive c
_error_checker::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e error_checker _error_checker c
_speaker_enabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e speaker_enabled _speaker_enabled c
_mute_speaker_flag::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e mute_speaker_flag _mute_speaker_flag c
_calibration_data::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e calibration_data _calibration_data c
_calibration::
	.blkb 1
	.area idata
	.byte 61
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e calibration _calibration c
_dialnorm_enabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e dialnorm_enabled _dialnorm_enabled c
_dialnorm_settings::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e dialnorm_settings _dialnorm_settings c
_analog_available::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e analog_available _analog_available c
_mode6_aes_or_analog_input_flag::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.dbsym e mode6_aes_or_analog_input_flag _mode6_aes_or_analog_input_flag c
	.area bootloader(rom, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
	.area text(rom, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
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
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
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
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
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
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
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
; 	   	  UART0_transmit(DOLLAR);
	ldi R16,36
	xcall _UART0_transmit
	.dbline 1263
; 		  }
	xjmp L152
L151:
	.dbline 1266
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
	.dbline 1268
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
	.dbline 1272
; 		  //}
; 	   }
; }
; /****************************************************************/
; unsigned char UART0_receive(void)
; {
	.dbline 1277
;  unsigned char i;
;  unsigned char dummy;
;  
; 	/* wait for data to be recieved */
; 	if ((UCSR0A & 0x80) != 0){	//RXC0 is bit 7
	sbis 0xb,7
	rjmp L154
	.dbline 1277
	.dbline 1279
; 		/* get and return received data from buffer */
; 		if ((UCSR0A & 0x1C) == 0){ //Checking for Parity, Framing and Buffer Errors
	in R24,0xb
	andi R24,28
	brne L156
	.dbline 1279
	.dbline 1280
; 		   i = UDR0;
	in R20,0xc
	.dbline 1281
; 		   uart_received0++;
	lds R24,_uart_received0
	subi R24,255    ; addi 1
	sts _uart_received0,R24
	.dbline 1282
; 		   }
	xjmp L157
L156:
	.dbline 1283
; 		else{
	.dbline 1284
; 			dummy = UDR0;
	in R22,0xc
	.dbline 1285
; 			UART0_RX_RESET();			//restart UART0 receiver
	xcall _UART0_RX_RESET
	.dbline 1286
; 			}
L157:
	.dbline 1287
; 	}
L154:
	.dbline 1288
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
	.dbline 1292
; }
; /****************************************************************/
; void UART0_RX_RESET(void)
; {
	.dbline 1293
;  UCSR0B &= ~0x10;			//disable RXEN
	cbi 0xa,4
	.dbline 1294
;  wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 1295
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
	.dbline 1299
	.dbline 1300
	sbis 0xb,5
	rjmp L160
	.dbline 1300
	.dbline 1301
	out 0xc,R16
	.dbline 1302
	lds R24,_uart_tx_data0
	subi R24,255    ; addi 1
	sts _uart_tx_data0,R24
	.dbline 1303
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
	.dbline 1307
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
	.dbline 1308
;  if (uart_received0 != 0){
	lds R2,_uart_received0
	tst R2
	breq L163
	.dbline 1308
	.dbline 1309
;  	uart_received0--;
	mov R24,R2
	subi R24,1
	sts _uart_received0,R24
	.dbline 1310
; 	uart_new_data_sorted0++;
	lds R24,_uart_new_data_sorted0
	subi R24,255    ; addi 1
	sts _uart_new_data_sorted0,R24
	.dbline 1311
;  	if (uart_rx_index0 == UART_RECEIVE_BUFFER){
	lds R24,_uart_rx_index0
	cpi R24,255
	brne L165
	.dbline 1311
	.dbline 1312
;  	   uart_rx_index0 = 0;
	clr R2
	sts _uart_rx_index0,R2
	.dbline 1313
; 	   uart_rx_buffer0[uart_rx_index0] = data;
	ldi R24,<_uart_rx_buffer0
	ldi R25,>_uart_rx_buffer0
	mov R30,R2
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 1314
; 	   }
	xjmp L166
L165:
	.dbline 1315
;  	else{
	.dbline 1316
;  	   uart_rx_index0++;
	lds R24,_uart_rx_index0
	subi R24,255    ; addi 1
	sts _uart_rx_index0,R24
	.dbline 1317
; 	   uart_rx_buffer0[uart_rx_index0] = data;
	ldi R24,<_uart_rx_buffer0
	ldi R25,>_uart_rx_buffer0
	lds R30,_uart_rx_index0
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 1318
; 	   }
L166:
	.dbline 1319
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
	.dbline 1323
; 	}
; }
; /*************************************************************/
; void UART0_translate(unsigned char *data_buffer)
; {
	.dbline 1324
;   unsigned char index2=0;
	clr R22
	.dbline 1325
;   unsigned char i = 0;
	clr R20
	.dbline 1328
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
	.dbline 1328
	.dbline 1329
;  	uart_new_data_sorted0--;
	lds R24,_uart_new_data_sorted0
	subi R24,1
	sts _uart_new_data_sorted0,R24
	.dbline 1330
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
	.dbline 1330
	.dbline 1332
; 		//POUND_index = data_buffer + translate_index0;	   // hold index for sorting purposes
; 		uart_received_POUND0 = YES;
	ldi R24,1
	sts _uart_received_POUND0,R24
	.dbline 1333
; 		rx_index_temp0 = 0;
	clr R2
	sts _rx_index_temp0,R2
	.dbline 1335
; 		//rx_buffer[7] = 0;  	   // erase content in rx_buffer in case of small data packet
; 		if (translate_index0 == UART_RECEIVE_BUFFER)
	lds R24,_translate_index0
	cpi R24,255
	brne L172
	.dbline 1336
; 		   translate_index0 = 0;
	sts _translate_index0,R2
	xjmp L169
L172:
	.dbline 1338
; 		else
; 		   translate_index0++;
	lds R24,_translate_index0
	subi R24,255    ; addi 1
	sts _translate_index0,R24
	.dbline 1339
; 	   }
	xjmp L169
L170:
	.dbline 1341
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
	.dbline 1341
	.dbline 1342
; 	   if (*(data_buffer + translate_index0) == DOLLAR){
	lds R30,_translate_index0
	clr R31
	add R30,R10
	adc R31,R11
	ldd R24,z+0
	cpi R24,36
	brne L176
	.dbline 1342
	.dbline 1344
; 		 	//DOLLAR_index = data_buffer + translate_index0;	   // hold index for sorting purposes
; 			uart_received_DOLLAR0 = YES;
	ldi R24,1
	sts _uart_received_DOLLAR0,R24
	.dbline 1345
; 			uart_sort_data0 = YES;		 					   // dollar has been received sort data
	sts _uart_sort_data0,R24
	.dbline 1346
; 			if (translate_index0 == UART_RECEIVE_BUFFER)
	lds R24,_translate_index0
	cpi R24,255
	brne L178
	.dbline 1347
; 			   translate_index0 = 0;
	clr R2
	sts _translate_index0,R2
	xjmp L169
L178:
	.dbline 1349
; 			else
; 			   translate_index0++;
	lds R24,_translate_index0
	subi R24,255    ; addi 1
	sts _translate_index0,R24
	.dbline 1350
; 			}
	xjmp L169
L176:
	.dbline 1351
; 		else{
	.dbline 1352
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
	.dbline 1353
; 			rx_index_temp0++;
	lds R24,_rx_index_temp0
	subi R24,255    ; addi 1
	sts _rx_index_temp0,R24
	.dbline 1354
; 			if (translate_index0 == UART_RECEIVE_BUFFER)
	lds R24,_translate_index0
	cpi R24,255
	brne L180
	.dbline 1355
; 			   translate_index0 = 0;
	clr R2
	sts _translate_index0,R2
	xjmp L169
L180:
	.dbline 1357
; 			else
; 			   translate_index0++;
	lds R24,_translate_index0
	subi R24,255    ; addi 1
	sts _translate_index0,R24
	.dbline 1358
; 			}
	.dbline 1359
;     	}
	xjmp L169
L174:
	.dbline 1361
; 	
; 	else{
	.dbline 1362
; 		 if (translate_index0 == UART_RECEIVE_BUFFER)
	lds R24,_translate_index0
	cpi R24,255
	brne L182
	.dbline 1363
; 	   	 	translate_index0 = 0;
	clr R2
	sts _translate_index0,R2
	xjmp L169
L182:
	.dbline 1365
; 		else
; 	   		translate_index0++;
	lds R24,_translate_index0
	subi R24,255    ; addi 1
	sts _translate_index0,R24
	.dbline 1366
; 		}
	.dbline 1368
; 	
; 	}
	xjmp L169
L168:
	.dbline 1371
;     
;   
;   else{
	.dbline 1374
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
	.dbline 1374
	.dbline 1378
; 	 
; 	 
; 	 /************************************************************/
; 	   if (setup_temp_mode != MODE4){
	lds R24,_setup_temp_mode
	cpi R24,4
	brne X9
	xjmp L186
X9:
	.dbline 1378
	.dbline 1381
; 	   	// check if general response A, B, C, E, F, G or A, B, C
; 		// check if A command reception
;   		if ((rx_buffer[0] == chA) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,65
	brne L188
	tst R22
	brne L188
	.dbline 1381
	.dbline 1382
; 		  	 index2++;
	inc R22
	.dbline 1383
; 			 }
L188:
	.dbline 1385
;         // check if B command reception
;   	    if ((rx_buffer[1] == chB) && (index2 == 1)){
	lds R24,_rx_buffer+1
	cpi R24,66
	brne L190
	cpi R22,1
	brne L190
	.dbline 1385
	.dbline 1386
; 		  	 index2++;
	inc R22
	.dbline 1387
; 			 }
L190:
	.dbline 1390
;         
; 		// check if C command reception
;   	    if ((rx_buffer[2] == chC) && (index2 == 2)){
	lds R24,_rx_buffer+2
	cpi R24,67
	brne L193
	cpi R22,2
	brne L193
	.dbline 1390
	.dbline 1391
; 		  	 index2++;
	inc R22
	.dbline 1392
; 			 }
L193:
	.dbline 1394
;         
; 		if ((rx_buffer[2] == chC) && (index2 == 3)){
	lds R24,_rx_buffer+2
	cpi R24,67
	brne L196
	cpi R22,3
	brne L196
	.dbline 1394
	.dbline 1395
; 			 index2++;
	inc R22
	.dbline 1396
; 			 ProgramNumber = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _ProgramNumber,R2
	.dbline 1397
; 			 }		
L196:
	.dbline 1409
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
	.dbline 1409
	.dbline 1410
; 		  	 index2++;
	inc R22
	.dbline 1411
; 			 }
L200:
	.dbline 1413
;     
; 	    if ((rx_buffer[4] == chE) && (index2 == 5)){
	lds R24,_rx_buffer+4
	cpi R24,69
	brne L203
	cpi R22,5
	brne L203
	.dbline 1413
	.dbline 1414
; 		  	 index2++;
	inc R22
	.dbline 1415
; 			 input_type = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _input_type,R2
	.dbline 1416
; 			 if (input_type != pinput_type){
	lds R2,_pinput_type
	lds R3,_input_type
	cp R3,R2
	breq L207
	.dbline 1416
	.dbline 1417
; 			 	SAVE_DATA(SOURCE_ADDRESS, input_type);
	mov R18,R3
	ldi R16,223
	xcall _SAVE_DATA
	.dbline 1418
; 				WDR();
	wdr
	.dbline 1419
; 				pinput_type = input_type;
	lds R2,_input_type
	sts _pinput_type,R2
	.dbline 1420
; 				dolby_reset = YES;
	ldi R24,1
	sts _dolby_reset,R24
	.dbline 1421
; 				}
L207:
	.dbline 1422
; 			 }
L203:
	.dbline 1423
;   	    if ((rx_buffer[4] == chE) && (index2 == 6)){
	lds R24,_rx_buffer+4
	cpi R24,69
	brne L209
	cpi R22,6
	brne L209
	.dbline 1423
	.dbline 1424
; 			 index2++;
	inc R22
	.dbline 1425
; 			 if (input != rx_buffer[6])
	lds R2,_rx_buffer+6
	lds R3,_input
	cp R3,R2
	breq L212
	.dbline 1426
; 			 	dolby_reset = YES;
	ldi R24,1
	sts _dolby_reset,R24
L212:
	.dbline 1427
; 			 input = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _input,R2
	.dbline 1428
; 			 }
L209:
	.dbline 1431
;         
; 		// check if F command reception
;   	    if ((rx_buffer[7] == chF) && (index2 == 7)){
	lds R24,_rx_buffer+7
	cpi R24,70
	brne L216
	cpi R22,7
	brne L216
	.dbline 1431
	.dbline 1432
; 		  	 index2++;
	inc R22
	.dbline 1433
; 			 }
L216:
	.dbline 1434
;   	    if ((rx_buffer[7] == chF) && (index2 == 8)){
	lds R24,_rx_buffer+7
	cpi R24,70
	brne L219
	cpi R22,8
	brne L219
	.dbline 1434
	.dbline 1436
; 			 //index2++;
; 			 index2 = 11;
	ldi R22,11
	.dbline 1437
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
	.dbline 1437
	.dbline 1438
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
	.dbline 1440
; 				//mute_enabled = NO;
; 				monitor = YES;
	ldi R24,1
	sts _monitor,R24
	.dbline 1441
; 				}
	xjmp L223
L222:
	.dbline 1442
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
	.dbline 1444
; 			 	  //mute_enabled = YES;
; 				  monitor = NO;
	clr R2
	sts _monitor,R2
L230:
L223:
	.dbline 1445
; 			 }
L219:
	.dbline 1448
; 		
; 		// check if G command reception
; 		if ((rx_buffer[11] == chG) && (index2 == 11)){
	lds R24,_rx_buffer+11
	cpi R24,71
	brne L235
	cpi R22,11
	brne L235
	.dbline 1448
	.dbline 1449
; 			 index2++;
	inc R22
	.dbline 1450
; 			 }
L235:
	.dbline 1451
; 		if ((rx_buffer[11] == chG) && (index2 == 12)){
	lds R24,_rx_buffer+11
	cpi R24,71
	brne L238
	cpi R22,12
	brne L238
	.dbline 1451
	.dbline 1452
; 		  	 index2++;
	inc R22
	.dbline 1453
; 			 audio_monitor = rx_buffer[12];
	lds R2,_rx_buffer+12
	sts _audio_monitor,R2
	.dbline 1455
; 			 
; 			 preset_index = NO_PRESET;
	ldi R24,255
	sts _preset_index,R24
	.dbline 1456
; 			 if (mode == MODE2){
	lds R24,_mode
	cpi R24,2
	brne L242
	.dbline 1456
	.dbline 1457
; 			 	if (preset_index != current_preset)
	lds R2,_current_preset
	lds R3,_preset_index
	cp R3,R2
	breq L244
	.dbline 1458
; 				   save_data = YES;
	ldi R24,1
	sts _save_data,R24
	xjmp L245
L244:
	.dbline 1460
; 				else
; 				   save_data = NO;
	clr R2
	sts _save_data,R2
L245:
	.dbline 1462
; 			 
; 			 	save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1463
; 			 	current_preset = preset_index;
	lds R2,_preset_index
	sts _current_preset,R2
	.dbline 1464
; 			 	}
L242:
	.dbline 1465
; 			 }
L238:
	.dbline 1467
; 		
; 		if ((rx_buffer[11] == chG) && (index2 == 13)){
	lds R24,_rx_buffer+11
	cpi R24,71
	brne L246
	cpi R22,13
	brne L246
	.dbline 1467
	.dbline 1468
; 			 index2++;
	inc R22
	.dbline 1469
; 			 preset_selector = rx_buffer[13];
	lds R2,_rx_buffer+13
	sts _preset_selector,R2
	.dbline 1470
; 			 } 	
L246:
	.dbline 1472
; 		// check if P command reception
; 		if ((rx_buffer[14] == chP) && (index2 == 14)){
	lds R24,_rx_buffer+14
	cpi R24,80
	brne L250
	cpi R22,14
	brne L250
	.dbline 1472
	.dbline 1473
; 			 index2++;
	inc R22
	.dbline 1474
; 			 }
L250:
	.dbline 1475
; 		if ((rx_buffer[14] == chP) && (index2 == 15)){
	lds R24,_rx_buffer+14
	cpi R24,80
	brne L253
	cpi R22,15
	brne L253
	.dbline 1475
	.dbline 1476
; 		  	 index2++;
	inc R22
	.dbline 1477
; 			 PLEenable = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _PLEenable,R2
	.dbline 1478
; 			 }
L253:
	.dbline 1481
; 		
; 		// check if V command reception
; 		if ((rx_buffer[16] == chV) && (index2 == 16)){
	lds R24,_rx_buffer+16
	cpi R24,86
	brne L257
	cpi R22,16
	brne L257
	.dbline 1481
	.dbline 1482
; 			 index2++;
	inc R22
	.dbline 1483
; 			 }
L257:
	.dbline 1484
; 		if ((rx_buffer[16] == chV) && (index2 == 17)){
	lds R24,_rx_buffer+16
	cpi R24,86
	brne L260
	cpi R22,17
	brne L260
	.dbline 1484
	.dbline 1485
; 		  	 index2++;
	inc R22
	.dbline 1486
; 			 voiceover = rx_buffer[17];
	lds R2,_rx_buffer+17
	sts _voiceover,R2
	.dbline 1487
; 			 }
L260:
	.dbline 1490
; 		 
; 		// check if X command reception
; 		if ((rx_buffer[18] == chX) && (index2 == 18)){
	lds R24,_rx_buffer+18
	cpi R24,88
	brne L264
	cpi R22,18
	brne L264
	.dbline 1490
	.dbline 1491
; 			 index2++;
	inc R22
	.dbline 1492
; 			 }
L264:
	.dbline 1493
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
	.dbline 1493
	.dbline 1494
; 		  	 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 1495
; 			 index2 = 0;
	clr R22
	.dbline 1496
; 			 extended_bitstream_request = rx_buffer[19];
	lds R2,_rx_buffer+19
	sts _extended_bitstream_request,R2
	.dbline 1498
; 			 
; 			 preset_gain_receive = NO;
	clr R2
	sts _preset_gain_receive,R2
	xjmp L272
L271:
	.dbline 1500
	.dbline 1501
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1502
	inc R20
	.dbline 1503
L272:
	.dbline 1500
; 	 		 
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L271
	.dbline 1505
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
	.dbline 1505
	.dbline 1506
; 			 	mode = setup_temp_mode;		  //change mode to mode from User
	lds R2,_setup_temp_mode
	sts _mode,R2
	.dbline 1507
; 				SAVE_MODE_IN_EEPROM();
	xcall _SAVE_MODE_IN_EEPROM
	.dbline 1508
; 			  	setup_mode = NO;
	clr R2
	sts _setup_mode,R2
	.dbline 1509
; 				}
	.dbline 1510
; 			 }
	.dbline 1511
; 		  }
	xjmp L187
L186:
	.dbline 1512
; 	 else{
	.dbline 1516
; 	  /************************************************************/
; 	 	// check if general response A, B, C, E, F, G or A, B, C
; 		// check if A command reception
;   		if ((rx_buffer[0] == chA) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,65
	brne L276
	tst R22
	brne L276
	.dbline 1516
	.dbline 1517
; 		  	 index2++;
	inc R22
	.dbline 1518
; 			 }
L276:
	.dbline 1520
;         // check if B command reception
;   	    if ((rx_buffer[1] == chB) && (index2 == 1)){
	lds R24,_rx_buffer+1
	cpi R24,66
	brne L278
	cpi R22,1
	brne L278
	.dbline 1520
	.dbline 1521
; 		  	 index2++;
	inc R22
	.dbline 1522
; 			 }
L278:
	.dbline 1525
;         
; 		// check if C command reception
;   	    if ((rx_buffer[2] == chC) && (index2 == 2)){
	lds R24,_rx_buffer+2
	cpi R24,67
	brne L281
	cpi R22,2
	brne L281
	.dbline 1525
	.dbline 1526
; 		  	 index2++;
	inc R22
	.dbline 1527
; 			 }
L281:
	.dbline 1529
;         
; 		if ((rx_buffer[2] == chC) && (index2 == 3)){
	lds R24,_rx_buffer+2
	cpi R24,67
	brne L284
	cpi R22,3
	brne L284
	.dbline 1529
	.dbline 1530
; 			 index2++;
	inc R22
	.dbline 1531
; 			 ProgramNumber = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _ProgramNumber,R2
	.dbline 1532
; 			 }		
L284:
	.dbline 1544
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
	.dbline 1544
	.dbline 1545
; 		  	 index2++;
	inc R22
	.dbline 1546
; 			 }
L288:
	.dbline 1548
;     
; 	    if ((rx_buffer[4] == chE) && (index2 == 5)){
	lds R24,_rx_buffer+4
	cpi R24,69
	brne L291
	cpi R22,5
	brne L291
	.dbline 1548
	.dbline 1549
; 		  	 index2++;
	inc R22
	.dbline 1550
; 			 input_type = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _input_type,R2
	.dbline 1551
; 			 if (input_type != pinput_type){
	lds R2,_pinput_type
	lds R3,_input_type
	cp R3,R2
	breq L295
	.dbline 1551
	.dbline 1552
; 			 	SAVE_DATA(SOURCE_ADDRESS, input_type);
	mov R18,R3
	ldi R16,223
	xcall _SAVE_DATA
	.dbline 1553
; 				WDR();
	wdr
	.dbline 1554
; 				pinput_type = input_type;
	lds R2,_input_type
	sts _pinput_type,R2
	.dbline 1555
; 				dolby_reset = YES;
	ldi R24,1
	sts _dolby_reset,R24
	.dbline 1556
; 				}
L295:
	.dbline 1557
; 			 }
L291:
	.dbline 1558
;   	    if ((rx_buffer[4] == chE) && (index2 == 6)){
	lds R24,_rx_buffer+4
	cpi R24,69
	brne L297
	cpi R22,6
	brne L297
	.dbline 1558
	.dbline 1559
; 			 index2++;
	inc R22
	.dbline 1560
; 			 if (input != rx_buffer[6])
	lds R2,_rx_buffer+6
	lds R3,_input
	cp R3,R2
	breq L300
	.dbline 1561
; 			 	dolby_reset = YES;
	ldi R24,1
	sts _dolby_reset,R24
L300:
	.dbline 1562
; 			 input = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _input,R2
	.dbline 1563
; 			 }
L297:
	.dbline 1566
;         
; 		// check if F command reception
;   	    if ((rx_buffer[7] == chF) && (index2 == 7)){
	lds R24,_rx_buffer+7
	cpi R24,70
	brne L304
	cpi R22,7
	brne L304
	.dbline 1566
	.dbline 1567
; 		  	 index2++;
	inc R22
	.dbline 1568
; 			 }
L304:
	.dbline 1569
;   	    if ((rx_buffer[7] == chF) && (index2 == 8)){
	lds R24,_rx_buffer+7
	cpi R24,70
	brne L307
	cpi R22,8
	brne L307
	.dbline 1569
	.dbline 1571
; 			 //index2++;
; 			 index2 = 11;
	ldi R22,11
	.dbline 1572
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
	.dbline 1572
	.dbline 1573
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
	.dbline 1574
; 				monitor = YES;
	ldi R24,1
	sts _monitor,R24
	.dbline 1575
; 				}
L310:
	.dbline 1576
; 			 }
L307:
	.dbline 1577
; 		if ((rx_buffer[7] == chF) && (index2 == 11)){
	lds R24,_rx_buffer+7
	cpi R24,70
	brne L318
	cpi R22,11
	brne L318
	.dbline 1577
	.dbline 1578
; 		     index2 = 14;
	ldi R22,14
	.dbline 1581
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
	.dbline 1581
	.dbline 1582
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
	.dbline 1583
; 				monitor = YES;
	ldi R24,1
	sts _monitor,R24
	.dbline 1584
; 				}
L321:
	.dbline 1585
; 			 }
L318:
	.dbline 1587
; 		// check if G command reception
; 		if ((rx_buffer[14] == chG) && (index2 == 14)){
	lds R24,_rx_buffer+14
	cpi R24,71
	brne L329
	cpi R22,14
	brne L329
	.dbline 1587
	.dbline 1588
; 			 index2++;
	inc R22
	.dbline 1589
; 			 }
L329:
	.dbline 1590
; 		if ((rx_buffer[14] == chG) && (index2 == 15)){
	lds R24,_rx_buffer+14
	cpi R24,71
	brne L332
	cpi R22,15
	brne L332
	.dbline 1590
	.dbline 1591
; 		  	 index2++;
	inc R22
	.dbline 1592
; 			 audio_monitor = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _audio_monitor,R2
	.dbline 1594
; 			 
; 			 preset_index = NO_PRESET;
	ldi R24,255
	sts _preset_index,R24
	.dbline 1595
; 			 if (mode == MODE2){
	lds R24,_mode
	cpi R24,2
	brne L336
	.dbline 1595
	.dbline 1596
; 			 	if (preset_index != current_preset)
	lds R2,_current_preset
	lds R3,_preset_index
	cp R3,R2
	breq L338
	.dbline 1597
; 				   save_data = YES;
	ldi R24,1
	sts _save_data,R24
	xjmp L339
L338:
	.dbline 1599
; 				else
; 				   save_data = NO;
	clr R2
	sts _save_data,R2
L339:
	.dbline 1601
; 			 
; 			 	save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1602
; 			 	current_preset = preset_index;
	lds R2,_preset_index
	sts _current_preset,R2
	.dbline 1603
; 			 	}
L336:
	.dbline 1604
; 			 }
L332:
	.dbline 1606
; 		
; 		if ((rx_buffer[14] == chG) && (index2 == 16)){
	lds R24,_rx_buffer+14
	cpi R24,71
	brne L340
	cpi R22,16
	brne L340
	.dbline 1606
	.dbline 1607
; 			 index2++;
	inc R22
	.dbline 1608
; 			 preset_selector = rx_buffer[16];
	lds R2,_rx_buffer+16
	sts _preset_selector,R2
	.dbline 1609
; 			 } 	
L340:
	.dbline 1611
; 		// check if P command reception
; 		if ((rx_buffer[17] == chP) && (index2 == 17)){
	lds R24,_rx_buffer+17
	cpi R24,80
	brne L344
	cpi R22,17
	brne L344
	.dbline 1611
	.dbline 1612
; 			 index2++;
	inc R22
	.dbline 1613
; 			 }
L344:
	.dbline 1614
; 		if ((rx_buffer[17] == chP) && (index2 == 18)){
	lds R24,_rx_buffer+17
	cpi R24,80
	brne L347
	cpi R22,18
	brne L347
	.dbline 1614
	.dbline 1615
; 		  	 index2++;
	inc R22
	.dbline 1616
; 			 PLEenable = rx_buffer[18];
	lds R2,_rx_buffer+18
	sts _PLEenable,R2
	.dbline 1617
; 			 }
L347:
	.dbline 1620
; 				 
; 		// check if X command reception
; 		if ((rx_buffer[19] == chX) && (index2 == 19)){
	lds R24,_rx_buffer+19
	cpi R24,88
	brne L351
	cpi R22,19
	brne L351
	.dbline 1620
	.dbline 1621
; 			 index2++;
	inc R22
	.dbline 1622
; 			 }
L351:
	.dbline 1623
; 		if ((rx_buffer[19] == chX) && (index2 == 20)){
	lds R24,_rx_buffer+19
	cpi R24,88
	brne L354
	cpi R22,20
	brne L354
	.dbline 1623
	.dbline 1624
; 		  	 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 1625
; 			 index2 = 0;
	clr R22
	.dbline 1626
; 			 extended_bitstream_request = rx_buffer[20];
	lds R2,_rx_buffer+20
	sts _extended_bitstream_request,R2
	.dbline 1628
; 		
; 			 preset_gain_receive = NO;
	clr R2
	sts _preset_gain_receive,R2
	xjmp L359
L358:
	.dbline 1630
	.dbline 1631
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1632
	inc R20
	.dbline 1633
L359:
	.dbline 1630
; 	 		 
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L358
	.dbline 1635
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 
; 			 if (setup_mode == YES){
	lds R24,_setup_mode
	cpi R24,1
	brne L361
	.dbline 1635
	.dbline 1636
; 			 	mode = setup_temp_mode;		  //change mode to mode from User
	lds R2,_setup_temp_mode
	sts _mode,R2
	.dbline 1637
; 				SAVE_MODE_IN_EEPROM();
	xcall _SAVE_MODE_IN_EEPROM
	.dbline 1638
; 			  	setup_mode = NO;
	clr R2
	sts _setup_mode,R2
	.dbline 1639
; 				}
L361:
	.dbline 1640
; 			 }
L354:
	.dbline 1641
; 		}
L187:
	.dbline 1643
; 	/***********************************************************/
; 	  if (setup_temp_mode != MODE4){
	lds R24,_setup_temp_mode
	cpi R24,4
	brne X13
	xjmp L363
X13:
	.dbline 1643
	.dbline 1645
; 	  // check if F command reception
;   	    if ((rx_buffer[0] == chF) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,70
	brne L365
	tst R22
	brne L365
	.dbline 1645
	.dbline 1646
; 		  	index2++;
	inc R22
	.dbline 1647
; 			 }
L365:
	.dbline 1648
;         if ((rx_buffer[0] == chF) && (index2 == 1)){
	lds R24,_rx_buffer
	cpi R24,70
	brne L367
	cpi R22,1
	brne L367
	.dbline 1648
	.dbline 1650
; 		  	 //index2++;
; 			 index2 = 4;
	ldi R22,4
	.dbline 1651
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
	.dbline 1651
	.dbline 1652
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
	.dbline 1654
; 				//mute_enabled = NO;
; 				monitor = YES;
	ldi R24,1
	sts _monitor,R24
	.dbline 1655
; 				}
	xjmp L370
L369:
	.dbline 1656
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
	.dbline 1658
; 			 	  //mute_enabled = YES;
; 				  monitor = NO;
	clr R2
	sts _monitor,R2
L377:
L370:
	.dbline 1660
; 			 //volume_level = rx_buffer[1]*100 + rx_buffer[2]*10 + rx_buffer[3];
; 			 }
L367:
	.dbline 1663
;   	    
; 		// check if E command reception
;   	    if ((rx_buffer[4] == chE) && (index2 == 4)){
	lds R24,_rx_buffer+4
	cpi R24,69
	brne L382
	cpi R22,4
	brne L382
	.dbline 1663
	.dbline 1664
; 		  	 index2++;
	inc R22
	.dbline 1665
; 			 }
L382:
	.dbline 1667
;     
; 	    if ((rx_buffer[4] == chE) && (index2 == 5)){
	lds R24,_rx_buffer+4
	cpi R24,69
	brne L385
	cpi R22,5
	brne L385
	.dbline 1667
	.dbline 1668
; 		  	 index2++;
	inc R22
	.dbline 1669
; 			 input_type = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _input_type,R2
	.dbline 1670
; 			 if (input_type != pinput_type){
	lds R2,_pinput_type
	lds R3,_input_type
	cp R3,R2
	breq L389
	.dbline 1670
	.dbline 1671
; 			 	SAVE_DATA(SOURCE_ADDRESS, input_type);
	mov R18,R3
	ldi R16,223
	xcall _SAVE_DATA
	.dbline 1672
; 				WDR();
	wdr
	.dbline 1673
; 				pinput_type = input_type;
	lds R2,_input_type
	sts _pinput_type,R2
	.dbline 1674
; 				dolby_reset = YES;
	ldi R24,1
	sts _dolby_reset,R24
	.dbline 1675
; 				}
L389:
	.dbline 1676
; 			 }
L385:
	.dbline 1677
;   	    if ((rx_buffer[4] == chE) && (index2 == 6)){
	lds R24,_rx_buffer+4
	cpi R24,69
	brne L391
	cpi R22,6
	brne L391
	.dbline 1677
	.dbline 1678
; 			 index2++;
	inc R22
	.dbline 1679
; 			 if (input != rx_buffer[6])
	lds R2,_rx_buffer+6
	lds R3,_input
	cp R3,R2
	breq L394
	.dbline 1680
; 			 	dolby_reset = YES;
	ldi R24,1
	sts _dolby_reset,R24
L394:
	.dbline 1681
; 			 input = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _input,R2
	.dbline 1682
; 			 }
L391:
	.dbline 1684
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
	.dbline 1684
	.dbline 1685
; 			 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 1686
; 			 index2 = 0;
	clr R22
	.dbline 1688
; 			 
; 			 SPI_disable();	   // if volume change disable metadata reads
	xcall _SPI_disable
	xjmp L401
L400:
	.dbline 1690
	.dbline 1691
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1692
	inc R20
	.dbline 1693
L401:
	.dbline 1690
; 			 
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L400
	.dbline 1694
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 }
	.dbline 1695
; 		}
	xjmp L364
L363:
	.dbline 1696
; 	  else{
	.dbline 1698
; 	  	// check if F command reception
;   	    if ((rx_buffer[0] == chF) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,70
	brne L403
	tst R22
	brne L403
	.dbline 1698
	.dbline 1699
; 		  	index2++;
	inc R22
	.dbline 1700
; 			 }
L403:
	.dbline 1701
;         if ((rx_buffer[0] == chF) && (index2 == 1)){
	lds R24,_rx_buffer
	cpi R24,70
	brne L405
	cpi R22,1
	brne L405
	.dbline 1701
	.dbline 1703
; 		  	 //index2++;
; 			 index2 = 4;
	ldi R22,4
	.dbline 1704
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
	.dbline 1704
	.dbline 1705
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
	.dbline 1706
; 				monitor = YES;
	ldi R24,1
	sts _monitor,R24
	.dbline 1707
; 				}
L407:
	.dbline 1708
; 			 }
L405:
	.dbline 1709
;   	    if ((rx_buffer[0] == chF) && (index2 = 4)){
	lds R24,_rx_buffer
	cpi R24,70
	brne L415
	ldi R22,4
	ldi R24,4
	tst R24
	breq L415
	.dbline 1709
	.dbline 1710
; 		     index2 = 7;
	ldi R22,7
	.dbline 1713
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
	.dbline 1713
	.dbline 1714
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
	.dbline 1715
; 				monitor = YES;
	ldi R24,1
	sts _monitor,R24
	.dbline 1716
; 				}				
L417:
	.dbline 1717
; 			 }
L415:
	.dbline 1719
; 		// check if E command reception
;   	    if ((rx_buffer[7] == chE) && (index2 == 7)){
	lds R24,_rx_buffer+7
	cpi R24,69
	brne L425
	cpi R22,7
	brne L425
	.dbline 1719
	.dbline 1720
; 		  	 index2++;
	inc R22
	.dbline 1721
; 			 }
L425:
	.dbline 1723
;     
; 	    if ((rx_buffer[7] == chE) && (index2 == 8)){
	lds R24,_rx_buffer+7
	cpi R24,69
	brne L428
	cpi R22,8
	brne L428
	.dbline 1723
	.dbline 1724
; 		  	 index2++;
	inc R22
	.dbline 1725
; 			 input_type = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _input_type,R2
	.dbline 1726
; 			 if (input_type != pinput_type){
	lds R2,_pinput_type
	lds R3,_input_type
	cp R3,R2
	breq L432
	.dbline 1726
	.dbline 1727
; 			 	SAVE_DATA(SOURCE_ADDRESS, input_type);
	mov R18,R3
	ldi R16,223
	xcall _SAVE_DATA
	.dbline 1728
; 				WDR();
	wdr
	.dbline 1729
; 				pinput_type = input_type;
	lds R2,_input_type
	sts _pinput_type,R2
	.dbline 1730
; 				dolby_reset = YES;
	ldi R24,1
	sts _dolby_reset,R24
	.dbline 1731
; 				}
L432:
	.dbline 1732
; 			 }
L428:
	.dbline 1733
;   	    if ((rx_buffer[9] == chE) && (index2 == 9)){
	lds R24,_rx_buffer+9
	cpi R24,69
	brne L434
	cpi R22,9
	brne L434
	.dbline 1733
	.dbline 1734
; 			 index2++;
	inc R22
	.dbline 1735
; 			 if (input != rx_buffer[9])
	lds R3,_input
	cp R3,R24
	breq L437
	.dbline 1736
; 			 	dolby_reset = YES;
	ldi R24,1
	sts _dolby_reset,R24
L437:
	.dbline 1737
; 			 input = rx_buffer[9];
	lds R2,_rx_buffer+9
	sts _input,R2
	.dbline 1738
; 			 }
L434:
	.dbline 1740
;         
; 		if ((rx_buffer[0] == chF) && (index2 == 10)){
	lds R24,_rx_buffer
	cpi R24,70
	brne L441
	cpi R22,10
	brne L441
	.dbline 1740
	.dbline 1741
; 			 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 1742
; 			 index2 = 0;
	clr R22
	.dbline 1744
; 			 
; 			 SPI_disable();	   // if volume change disable metadata reads
	xcall _SPI_disable
	xjmp L444
L443:
	.dbline 1746
	.dbline 1747
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1748
	inc R20
	.dbline 1749
L444:
	.dbline 1746
; 			 
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L443
	.dbline 1750
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 }
L441:
	.dbline 1751
; 		}
L364:
	.dbline 1755
; 			
; 	/***********************************************************/
; 	    // check if P command reception
;   	    if ((rx_buffer[0] == chP) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,80
	brne L446
	tst R22
	brne L446
	.dbline 1755
	.dbline 1756
; 		  	index2++;
	inc R22
	.dbline 1757
; 			 }
L446:
	.dbline 1758
;         if ((rx_buffer[0] == chP) && (index2 == 1)){
	lds R24,_rx_buffer
	cpi R24,80
	brne L448
	cpi R22,1
	brne L448
	.dbline 1758
	.dbline 1759
; 		  	 index2++;
	inc R22
	.dbline 1760
; 			 PLEenable = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _PLEenable,R2
	.dbline 1761
; 			 }
L448:
	.dbline 1762
;   	    if ((rx_buffer[0] == chP) && (index2 == 2)){
	lds R24,_rx_buffer
	cpi R24,80
	brne L451
	cpi R22,2
	brne L451
	.dbline 1762
	.dbline 1763
; 			 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 1764
; 			 index2 = 0;
	clr R22
	xjmp L454
L453:
	.dbline 1766
	.dbline 1767
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1768
	inc R20
	.dbline 1769
L454:
	.dbline 1766
; 			 
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L453
	.dbline 1770
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 }
L451:
	.dbline 1774
; 	
; 	/***********************************************************/
; 	    // check if K command reception
;   	    if ((rx_buffer[0] == chK) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,75
	brne L456
	tst R22
	brne L456
	.dbline 1774
	.dbline 1775
; 		  	 index2++;
	inc R22
	.dbline 1776
; 			 }
L456:
	.dbline 1777
;         if ((rx_buffer[0] == chK) && (index2 == 1)){
	lds R24,_rx_buffer
	cpi R24,75
	brne L458
	cpi R22,1
	brne L458
	.dbline 1777
	.dbline 1778
; 		  	 index2++;
	inc R22
	.dbline 1779
; 			 DialNormEnabled = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _DialNormEnabled,R2
	.dbline 1780
; 			 }
L458:
	.dbline 1781
; 	    if ((rx_buffer[0] == chK) && (index2 == 2)){
	lds R24,_rx_buffer
	cpi R24,75
	brne L461
	cpi R22,2
	brne L461
	.dbline 1781
	.dbline 1782
; 		  	 index2++;
	inc R22
	.dbline 1783
; 			 MixLevelEnabled = rx_buffer[2];
	lds R2,_rx_buffer+2
	sts _MixLevelEnabled,R2
	.dbline 1784
; 			 }
L461:
	.dbline 1785
; 	    if ((rx_buffer[0] == chK) && (index2 == 3)){
	lds R24,_rx_buffer
	cpi R24,75
	brne L464
	cpi R22,3
	brne L464
	.dbline 1785
	.dbline 1786
; 		  	 index2++;
	inc R22
	.dbline 1787
; 			 DataRateEnabled = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _DataRateEnabled,R2
	.dbline 1788
; 			 }
L464:
	.dbline 1789
; 		if ((rx_buffer[0] == chK) && (index2 == 4)){
	lds R24,_rx_buffer
	cpi R24,75
	brne L467
	cpi R22,4
	brne L467
	.dbline 1789
	.dbline 1790
; 		  	 index2++;
	inc R22
	.dbline 1791
; 			 FrameRateEnabled = rx_buffer[4];
	lds R2,_rx_buffer+4
	sts _FrameRateEnabled,R2
	.dbline 1792
; 			 }
L467:
	.dbline 1793
;   	    if ((rx_buffer[0] == chK) && (index2 == 5)){
	lds R24,_rx_buffer
	cpi R24,75
	brne L470
	cpi R22,5
	brne L470
	.dbline 1793
	.dbline 1794
; 			 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 1795
; 			 index2 = 0;
	clr R22
	xjmp L473
L472:
	.dbline 1797
	.dbline 1798
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1799
	inc R20
	.dbline 1800
L473:
	.dbline 1797
; 			 
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L472
	.dbline 1801
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 }
L470:
	.dbline 1805
; 			 		 
; 	/************************************************************/
; 	 	// check if H command reception
;   		if ((rx_buffer[0] == chH) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,72
	brne L475
	tst R22
	brne L475
	.dbline 1805
	.dbline 1806
; 		  	 index2++;
	inc R22
	.dbline 1807
; 			 }
L475:
	.dbline 1808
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
	.dbline 1808
	.dbline 1809
; 			 if (rx_buffer[1] == PRESETA){
	lds R2,_rx_buffer+1
	tst R2
	brne L479
	.dbline 1809
	.dbline 1810
; 			 	preset_index = rx_buffer[1];
	sts _preset_index,R2
	.dbline 1811
; 				preset_gain_receive = YES;
	ldi R24,1
	sts _preset_gain_receive,R24
	.dbline 1812
; 				if (preset_index != current_preset)
	lds R2,_current_preset
	lds R3,_preset_index
	cp R3,R2
	breq L483
	.dbline 1813
; 				   save_data = YES;
	sts _save_data,R24
L483:
	.dbline 1816
; 				//else
; 				//   save_data = NO;
; 				save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1817
; 				current_preset = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _current_preset,R2
	.dbline 1818
; 				mix_channelsA_Rdata = rx_buffer[2];
	lds R2,_rx_buffer+2
	sts _mix_channelsA_Rdata,R2
	.dbline 1819
; 				mix_gainA_R[0] = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _mix_gainA_R,R2
	.dbline 1820
; 				mix_gainA_R[1] = rx_buffer[4];
	lds R2,_rx_buffer+4
	sts _mix_gainA_R+1,R2
	.dbline 1821
; 				mix_gainA_R[2] = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _mix_gainA_R+2,R2
	.dbline 1822
; 				mix_gainA_R[3] = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _mix_gainA_R+3,R2
	.dbline 1823
; 				mix_gainA_R[4] = rx_buffer[7];
	lds R2,_rx_buffer+7
	sts _mix_gainA_R+4,R2
	.dbline 1824
; 				mix_gainA_R[5] = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _mix_gainA_R+5,R2
	.dbline 1825
; 				mix_gainA_R[6] = rx_buffer[9];
	lds R2,_rx_buffer+9
	sts _mix_gainA_R+6,R2
	.dbline 1826
; 				mix_gainA_R[7] = rx_buffer[10];
	lds R2,_rx_buffer+10
	sts _mix_gainA_R+7,R2
	.dbline 1827
; 				}
	xjmp L480
L479:
	.dbline 1828
; 			 else if (rx_buffer[1] == PRESETB){
	lds R24,_rx_buffer+1
	cpi R24,1
	brne L502
	.dbline 1828
	.dbline 1829
; 			 	preset_index = rx_buffer[1];
	mov R2,R24
	sts _preset_index,R2
	.dbline 1830
; 				preset_gain_receive = YES;
	ldi R24,1
	sts _preset_gain_receive,R24
	.dbline 1831
; 				if (preset_index != current_preset)
	lds R2,_current_preset
	lds R3,_preset_index
	cp R3,R2
	breq L506
	.dbline 1832
; 				   save_data = YES;
	sts _save_data,R24
L506:
	.dbline 1835
; 				//else
; 				//   save_data = NO;
; 				save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1836
; 				current_preset = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _current_preset,R2
	.dbline 1837
; 				mix_channelsB_Rdata = rx_buffer[2];
	lds R2,_rx_buffer+2
	sts _mix_channelsB_Rdata,R2
	.dbline 1838
; 				mix_gainB_R[0] = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _mix_gainB_R,R2
	.dbline 1839
; 				mix_gainB_R[1] = rx_buffer[4];
	lds R2,_rx_buffer+4
	sts _mix_gainB_R+1,R2
	.dbline 1840
; 				mix_gainB_R[2] = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _mix_gainB_R+2,R2
	.dbline 1841
; 				mix_gainB_R[3] = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _mix_gainB_R+3,R2
	.dbline 1842
; 				mix_gainB_R[4] = rx_buffer[7];
	lds R2,_rx_buffer+7
	sts _mix_gainB_R+4,R2
	.dbline 1843
; 				mix_gainB_R[5] = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _mix_gainB_R+5,R2
	.dbline 1844
; 				mix_gainB_R[6] = rx_buffer[9];
	lds R2,_rx_buffer+9
	sts _mix_gainB_R+6,R2
	.dbline 1845
; 				mix_gainB_R[7] = rx_buffer[10];
	lds R2,_rx_buffer+10
	sts _mix_gainB_R+7,R2
	.dbline 1846
; 				}
	xjmp L503
L502:
	.dbline 1847
; 			 else if (rx_buffer[1] == PRESETC){
	lds R24,_rx_buffer+1
	cpi R24,2
	brne L525
	.dbline 1847
	.dbline 1848
; 			 	preset_index = rx_buffer[1];
	mov R2,R24
	sts _preset_index,R2
	.dbline 1849
; 				preset_gain_receive = YES;
	ldi R24,1
	sts _preset_gain_receive,R24
	.dbline 1850
; 				if (preset_index != current_preset)
	lds R2,_current_preset
	lds R3,_preset_index
	cp R3,R2
	breq L529
	.dbline 1851
; 				   save_data = YES;
	sts _save_data,R24
L529:
	.dbline 1854
; 				//else
; 				//   save_data = NO;
; 				save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1855
; 				current_preset = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _current_preset,R2
	.dbline 1856
; 				mix_channelsC_Rdata = rx_buffer[2];
	lds R2,_rx_buffer+2
	sts _mix_channelsC_Rdata,R2
	.dbline 1857
; 				mix_gainC_R[0] = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _mix_gainC_R,R2
	.dbline 1858
; 				mix_gainC_R[1] = rx_buffer[4];
	lds R2,_rx_buffer+4
	sts _mix_gainC_R+1,R2
	.dbline 1859
; 				mix_gainC_R[2] = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _mix_gainC_R+2,R2
	.dbline 1860
; 				mix_gainC_R[3] = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _mix_gainC_R+3,R2
	.dbline 1861
; 				mix_gainC_R[4] = rx_buffer[7];
	lds R2,_rx_buffer+7
	sts _mix_gainC_R+4,R2
	.dbline 1862
; 				mix_gainC_R[5] = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _mix_gainC_R+5,R2
	.dbline 1863
; 				mix_gainC_R[6] = rx_buffer[9];
	lds R2,_rx_buffer+9
	sts _mix_gainC_R+6,R2
	.dbline 1864
; 				mix_gainC_R[7] = rx_buffer[10];
	lds R2,_rx_buffer+10
	sts _mix_gainC_R+7,R2
	.dbline 1865
; 				}
	xjmp L526
L525:
	.dbline 1866
; 			 else if (rx_buffer[1] == PRESETD){
	lds R24,_rx_buffer+1
	cpi R24,3
	brne L548
	.dbline 1866
	.dbline 1867
; 			 	preset_index = rx_buffer[1];
	mov R2,R24
	sts _preset_index,R2
	.dbline 1868
; 				preset_gain_receive = YES;
	ldi R24,1
	sts _preset_gain_receive,R24
	.dbline 1869
; 				if (preset_index != current_preset)
	lds R2,_current_preset
	lds R3,_preset_index
	cp R3,R2
	breq L552
	.dbline 1870
; 				   save_data = YES;
	sts _save_data,R24
L552:
	.dbline 1873
; 				//else
; 				//   save_data = NO;
; 				save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1874
; 				current_preset = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _current_preset,R2
	.dbline 1875
; 				mix_channelsD_Rdata = rx_buffer[2];
	lds R2,_rx_buffer+2
	sts _mix_channelsD_Rdata,R2
	.dbline 1876
; 				mix_gainD_R[0] = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _mix_gainD_R,R2
	.dbline 1877
; 				mix_gainD_R[1] = rx_buffer[4];
	lds R2,_rx_buffer+4
	sts _mix_gainD_R+1,R2
	.dbline 1878
; 				mix_gainD_R[2] = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _mix_gainD_R+2,R2
	.dbline 1879
; 				mix_gainD_R[3] = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _mix_gainD_R+3,R2
	.dbline 1880
; 				mix_gainD_R[4] = rx_buffer[7];
	lds R2,_rx_buffer+7
	sts _mix_gainD_R+4,R2
	.dbline 1881
; 				mix_gainD_R[5] = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _mix_gainD_R+5,R2
	.dbline 1882
; 				mix_gainD_R[6] = rx_buffer[9];
	lds R2,_rx_buffer+9
	sts _mix_gainD_R+6,R2
	.dbline 1883
; 				mix_gainD_R[7] = rx_buffer[10];
	lds R2,_rx_buffer+10
	sts _mix_gainD_R+7,R2
	.dbline 1884
; 				}
L548:
L526:
L503:
L480:
	.dbline 1886
; 			 
; 			 SPI_disable();	   // if volume change disable metadata reads
	xcall _SPI_disable
	.dbline 1888
; 			 
; 			 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 1889
; 			 index2 = 0;
	clr R22
	xjmp L572
L571:
	.dbline 1890
	.dbline 1891
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1892
	inc R20
	.dbline 1893
L572:
	.dbline 1890
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L571
	.dbline 1894
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 }
L477:
	.dbline 1899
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
	.dbline 1899
	.dbline 1900
; 		  	 index2++;
	inc R22
	.dbline 1901
; 			 }
L574:
	.dbline 1902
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
	.dbline 1902
	.dbline 1903
; 			 if (rx_buffer[1] == PRESETA){
	lds R2,_rx_buffer+1
	tst R2
	brne L578
	.dbline 1903
	.dbline 1904
; 			 	preset_index = rx_buffer[1];
	sts _preset_index,R2
	.dbline 1905
; 				preset_gain_receive = YES;
	ldi R24,1
	sts _preset_gain_receive,R24
	.dbline 1906
; 				if (preset_index != current_preset)
	lds R2,_current_preset
	lds R3,_preset_index
	cp R3,R2
	breq L582
	.dbline 1907
; 				   save_data = YES;
	sts _save_data,R24
L582:
	.dbline 1910
; 				//else
; 				//   save_data = NO;
; 				save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1911
; 				current_preset = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _current_preset,R2
	.dbline 1912
; 				mix_channelsA_Ldata = rx_buffer[2];
	lds R2,_rx_buffer+2
	sts _mix_channelsA_Ldata,R2
	.dbline 1913
; 				mix_gainA[0] = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _mix_gainA,R2
	.dbline 1914
; 				mix_gainA[1] = rx_buffer[4];
	lds R2,_rx_buffer+4
	sts _mix_gainA+1,R2
	.dbline 1915
; 				mix_gainA[2] = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _mix_gainA+2,R2
	.dbline 1916
; 				mix_gainA[3] = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _mix_gainA+3,R2
	.dbline 1917
; 				mix_gainA[4] = rx_buffer[7];
	lds R2,_rx_buffer+7
	sts _mix_gainA+4,R2
	.dbline 1918
; 				mix_gainA[5] = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _mix_gainA+5,R2
	.dbline 1919
; 				mix_gainA[6] = rx_buffer[9];
	lds R2,_rx_buffer+9
	sts _mix_gainA+6,R2
	.dbline 1920
; 				mix_gainA[7] = rx_buffer[10];
	lds R2,_rx_buffer+10
	sts _mix_gainA+7,R2
	.dbline 1921
; 				}
	xjmp L579
L578:
	.dbline 1922
; 			 else if (rx_buffer[1] == PRESETB){
	lds R24,_rx_buffer+1
	cpi R24,1
	brne L601
	.dbline 1922
	.dbline 1923
; 			 	preset_index = rx_buffer[1];
	mov R2,R24
	sts _preset_index,R2
	.dbline 1924
; 				preset_gain_receive = YES;
	ldi R24,1
	sts _preset_gain_receive,R24
	.dbline 1925
; 				if (preset_index != current_preset)
	lds R2,_current_preset
	lds R3,_preset_index
	cp R3,R2
	breq L605
	.dbline 1926
; 				   save_data = YES;
	sts _save_data,R24
L605:
	.dbline 1929
; 				//else
; 				//   save_data = NO;
; 				save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1930
; 				current_preset = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _current_preset,R2
	.dbline 1931
; 				mix_channelsB_Ldata = rx_buffer[2];
	lds R2,_rx_buffer+2
	sts _mix_channelsB_Ldata,R2
	.dbline 1932
; 				mix_gainB[0] = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _mix_gainB,R2
	.dbline 1933
; 				mix_gainB[1] = rx_buffer[4];
	lds R2,_rx_buffer+4
	sts _mix_gainB+1,R2
	.dbline 1934
; 				mix_gainB[2] = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _mix_gainB+2,R2
	.dbline 1935
; 				mix_gainB[3] = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _mix_gainB+3,R2
	.dbline 1936
; 				mix_gainB[4] = rx_buffer[7];
	lds R2,_rx_buffer+7
	sts _mix_gainB+4,R2
	.dbline 1937
; 				mix_gainB[5] = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _mix_gainB+5,R2
	.dbline 1938
; 				mix_gainB[6] = rx_buffer[9];
	lds R2,_rx_buffer+9
	sts _mix_gainB+6,R2
	.dbline 1939
; 				mix_gainB[7] = rx_buffer[10];
	lds R2,_rx_buffer+10
	sts _mix_gainB+7,R2
	.dbline 1940
; 				}
	xjmp L602
L601:
	.dbline 1941
; 			 else if (rx_buffer[1] == PRESETC){
	lds R24,_rx_buffer+1
	cpi R24,2
	brne L624
	.dbline 1941
	.dbline 1942
; 			 	preset_index = rx_buffer[1];
	mov R2,R24
	sts _preset_index,R2
	.dbline 1943
; 				if (preset_index != current_preset)
	lds R2,_current_preset
	cp R24,R2
	breq L628
	.dbline 1944
; 				   save_data = YES;
	ldi R24,1
	sts _save_data,R24
L628:
	.dbline 1947
; 				//else
; 				//   save_data = NO;
; 				save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1948
; 				current_preset = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _current_preset,R2
	.dbline 1949
; 				mix_channelsC_Ldata = rx_buffer[2];
	lds R2,_rx_buffer+2
	sts _mix_channelsC_Ldata,R2
	.dbline 1950
; 				mix_gainC[0] = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _mix_gainC,R2
	.dbline 1951
; 				mix_gainC[1] = rx_buffer[4];
	lds R2,_rx_buffer+4
	sts _mix_gainC+1,R2
	.dbline 1952
; 				mix_gainC[2] = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _mix_gainC+2,R2
	.dbline 1953
; 				mix_gainC[3] = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _mix_gainC+3,R2
	.dbline 1954
; 				mix_gainC[4] = rx_buffer[7];
	lds R2,_rx_buffer+7
	sts _mix_gainC+4,R2
	.dbline 1955
; 				mix_gainC[5] = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _mix_gainC+5,R2
	.dbline 1956
; 				mix_gainC[6] = rx_buffer[9];
	lds R2,_rx_buffer+9
	sts _mix_gainC+6,R2
	.dbline 1957
; 				mix_gainC[7] = rx_buffer[10];
	lds R2,_rx_buffer+10
	sts _mix_gainC+7,R2
	.dbline 1958
; 				}
	xjmp L625
L624:
	.dbline 1959
; 			 else if (rx_buffer[1] == PRESETD){
	lds R24,_rx_buffer+1
	cpi R24,3
	brne L647
	.dbline 1959
	.dbline 1960
; 			 	preset_index = rx_buffer[1];
	mov R2,R24
	sts _preset_index,R2
	.dbline 1961
; 				if (preset_index != current_preset)
	lds R2,_current_preset
	cp R24,R2
	breq L651
	.dbline 1962
; 				   save_data = YES;
	ldi R24,1
	sts _save_data,R24
L651:
	.dbline 1965
; 				//else
; 				//   save_data = NO;
; 				save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1966
; 				current_preset = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _current_preset,R2
	.dbline 1967
; 				mix_channelsD_Ldata = rx_buffer[2];
	lds R2,_rx_buffer+2
	sts _mix_channelsD_Ldata,R2
	.dbline 1968
; 				mix_gainD[0] = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _mix_gainD,R2
	.dbline 1969
; 				mix_gainD[1] = rx_buffer[4];
	lds R2,_rx_buffer+4
	sts _mix_gainD+1,R2
	.dbline 1970
; 				mix_gainD[2] = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _mix_gainD+2,R2
	.dbline 1971
; 				mix_gainD[3] = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _mix_gainD+3,R2
	.dbline 1972
; 				mix_gainD[4] = rx_buffer[7];
	lds R2,_rx_buffer+7
	sts _mix_gainD+4,R2
	.dbline 1973
; 				mix_gainD[5] = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _mix_gainD+5,R2
	.dbline 1974
; 				mix_gainD[6] = rx_buffer[9];
	lds R2,_rx_buffer+9
	sts _mix_gainD+6,R2
	.dbline 1975
; 				mix_gainD[7] = rx_buffer[10];
	lds R2,_rx_buffer+10
	sts _mix_gainD+7,R2
	.dbline 1976
; 				}
L647:
L625:
L602:
L579:
	.dbline 1978
; 			 
; 			 SPI_disable();	   // if volume change disable metadata reads
	xcall _SPI_disable
	.dbline 1980
; 			 
; 			 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 1981
; 			 index2 = 0;
	clr R22
	xjmp L671
L670:
	.dbline 1982
	.dbline 1983
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1984
	inc R20
	.dbline 1985
L671:
	.dbline 1982
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L670
	.dbline 1986
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 }
L576:
	.dbline 1990
; 		
; 	/**********************************************************/
; 	    // check for L M O S command reception
;         if ((rx_buffer[0] == chL) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,76
	brne L673
	tst R22
	brne L673
	.dbline 1990
	.dbline 1991
; 		  	 index2++;
	inc R22
	.dbline 1992
; 			 setup_mode = YES;
	ldi R24,1
	sts _setup_mode,R24
	.dbline 1993
; 			 }
L673:
	.dbline 1994
;         if ((rx_buffer[0] == chL) && (index2 == 1)){
	lds R24,_rx_buffer
	cpi R24,76
	brne L675
	cpi R22,1
	brne L675
	.dbline 1994
	.dbline 1995
; 			 index2 = 4;
	ldi R22,4
	.dbline 1996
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
	.dbline 1997
; 			 }	
L675:
	.dbline 1998
; 		if ((rx_buffer[4] == chM) && (index2 == 4)){
	lds R24,_rx_buffer+4
	cpi R24,77
	brne L680
	cpi R22,4
	brne L680
	.dbline 1998
	.dbline 1999
; 		  	 index2++;
	inc R22
	.dbline 2000
; 			 }
L680:
	.dbline 2001
;         if ((rx_buffer[4] == chM) && (index2 == 5)){
	lds R24,_rx_buffer+4
	cpi R24,77
	brne L683
	cpi R22,5
	brne L683
	.dbline 2001
	.dbline 2002
; 			 index2++;
	inc R22
	.dbline 2003
; 			 setup_temp_mode = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _setup_temp_mode,R2
	.dbline 2007
; 			 //if (setup_temp_mode == MODE4)
; 			 //	mode = setup_temp_mode;	  //make an immediate transition
; 				
; 			 }	
L683:
	.dbline 2008
;         if ((rx_buffer[6] == chO) && (index2 == 6)){
	lds R24,_rx_buffer+6
	cpi R24,79
	brne L687
	cpi R22,6
	brne L687
	.dbline 2008
	.dbline 2009
; 		  	 index2++;
	inc R22
	.dbline 2010
; 			 }
L687:
	.dbline 2011
;         if ((rx_buffer[6] == chO) && (index2 == 7)){
	lds R24,_rx_buffer+6
	cpi R24,79
	brne L690
	cpi R22,7
	brne L690
	.dbline 2011
	.dbline 2012
; 			 index2++;
	inc R22
	.dbline 2013
; 			 output = rx_buffer[7];
	lds R2,_rx_buffer+7
	sts _output,R2
	.dbline 2014
; 			 }	
L690:
	.dbline 2015
;         if ((rx_buffer[8] == chI) && (index2 == 8)){
	lds R24,_rx_buffer+8
	cpi R24,73
	brne L694
	cpi R22,8
	brne L694
	.dbline 2015
	.dbline 2016
; 		  	 index2++;
	inc R22
	.dbline 2017
; 			 }
L694:
	.dbline 2018
;         if ((rx_buffer[8] == chI) && (index2 == 9)){
	lds R24,_rx_buffer+8
	cpi R24,73
	brne L697
	cpi R22,9
	brne L697
	.dbline 2018
	.dbline 2019
; 			 index2++;
	inc R22
	.dbline 2020
; 			 reference = rx_buffer[9] - 0x30;
	lds R24,_rx_buffer+9
	subi R24,48
	sts _reference,R24
	.dbline 2021
; 			 }	
L697:
	.dbline 2022
; 		if ((rx_buffer[10] == chS) && (index2 == 10)){
	lds R24,_rx_buffer+10
	cpi R24,83
	brne L701
	cpi R22,10
	brne L701
	.dbline 2022
	.dbline 2023
; 		  	 index2++;
	inc R22
	.dbline 2024
; 			 }
L701:
	.dbline 2025
;         if ((rx_buffer[10] == chS) && (index2 == 11)){
	lds R24,_rx_buffer+10
	cpi R24,83
	brne L704
	cpi R22,11
	brne L704
	.dbline 2025
	.dbline 2026
; 			 index2++;
	inc R22
	.dbline 2028
; 			 //speaker = rx_buffer[11];
; 			 speaker_enabled = rx_buffer[11];
	lds R2,_rx_buffer+11
	sts _speaker_enabled,R2
	.dbline 2029
; 			 }	
L704:
	.dbline 2030
;         if ((rx_buffer[12] == chN) && (index2 == 12)){
	lds R24,_rx_buffer+12
	cpi R24,78
	brne L708
	cpi R22,12
	brne L708
	.dbline 2030
	.dbline 2031
; 		  	 index2++;
	inc R22
	.dbline 2032
; 			 }
L708:
	.dbline 2033
;         if ((rx_buffer[12] == chN) && (index2 == 13)){
	lds R24,_rx_buffer+12
	cpi R24,78
	brne L711
	cpi R22,13
	brne L711
	.dbline 2033
	.dbline 2034
; 			 index2++;
	inc R22
	.dbline 2035
; 			 monitor_output = rx_buffer[13];
	lds R2,_rx_buffer+13
	sts _monitor_output,R2
	.dbline 2036
; 			 }
L711:
	.dbline 2037
; 		if ((rx_buffer[14] == chY) && (index2 == 14)){
	lds R24,_rx_buffer+14
	cpi R24,89
	brne L715
	cpi R22,14
	brne L715
	.dbline 2037
	.dbline 2038
; 		   	 index2++;
	inc R22
	.dbline 2039
; 			 }
L715:
	.dbline 2040
; 		if ((rx_buffer[14] == chY) && (index2 == 15)){
	lds R24,_rx_buffer+14
	cpi R24,89
	brne L718
	cpi R22,15
	brne L718
	.dbline 2040
	.dbline 2041
; 		   	 index2 = 17;
	ldi R22,17
	.dbline 2042
; 			 if ((rx_buffer[15] < 10) && (rx_buffer[16] < 10))
	lds R24,_rx_buffer+15
	cpi R24,10
	brsh L721
	lds R24,_rx_buffer+16
	cpi R24,10
	brsh L721
	.dbline 2043
; 			 	calibration = (rx_buffer[15]*10) + rx_buffer[16];
	lds R2,_rx_buffer+15
	ldi R24,10
	mul R24,R2
	lds R2,_rx_buffer+16
	mov R3,R0
	add R3,R2
	sts _calibration,R3
L721:
	.dbline 2044
; 			 }
L718:
	.dbline 2046
; 		
; 		if ((rx_buffer[17] == chQ) && (index2 == 17)){
	lds R24,_rx_buffer+17
	cpi R24,81
	brne L727
	cpi R22,17
	brne L727
	.dbline 2046
	.dbline 2047
; 		     index2++;
	inc R22
	.dbline 2048
; 			 }
L727:
	.dbline 2049
; 		if ((rx_buffer[17] == chQ) && (index2 == 18)){
	lds R24,_rx_buffer+17
	cpi R24,81
	brne L730
	cpi R22,18
	brne L730
	.dbline 2049
	.dbline 2050
; 		   	 index2++;
	inc R22
	.dbline 2051
; 			 if (rx_buffer[18] != dialnorm_enabled)
	lds R2,_dialnorm_enabled
	lds R3,_rx_buffer+18
	cp R3,R2
	breq L733
	.dbline 2052
; 			 	dolby_reset = YES;
	ldi R24,1
	sts _dolby_reset,R24
L733:
	.dbline 2053
; 			 dialnorm_enabled = rx_buffer[18];
	lds R2,_rx_buffer+18
	sts _dialnorm_enabled,R2
	.dbline 2054
; 			 }
L730:
	.dbline 2056
; 			 
; 		if ((rx_buffer[14] == chY) && (index2 == 17)){
	lds R24,_rx_buffer+14
	cpi R24,89
	brne L737
	cpi R22,17
	brne L737
	.dbline 2056
	.dbline 2057
; 		  	 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 2058
; 			 index2 = 0;
	clr R22
	xjmp L741
L740:
	.dbline 2059
	.dbline 2060
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2061
	inc R20
	.dbline 2062
L741:
	.dbline 2059
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L740
	.dbline 2063
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 }
L737:
	.dbline 2065
; 			 	   
; 		if ((rx_buffer[0] == chM) && (index2 == 19)){
	lds R24,_rx_buffer
	cpi R24,77
	brne L743
	cpi R22,19
	brne L743
	.dbline 2065
	.dbline 2066
; 		  	 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 2067
; 			 index2 = 0;
	clr R22
	xjmp L746
L745:
	.dbline 2068
	.dbline 2069
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2070
	inc R20
	.dbline 2071
L746:
	.dbline 2068
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L745
	.dbline 2072
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 }
L743:
	.dbline 2076
; 	
; 	/**********************************************************/
; 	    // check for I command reception
;         if ((rx_buffer[0] == chI) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,73
	brne L748
	tst R22
	brne L748
	.dbline 2076
	.dbline 2077
; 		  	 index2++;
	inc R22
	.dbline 2078
; 			 }
L748:
	.dbline 2079
;         if ((rx_buffer[0] == chI) && (index2 == 1)){
	lds R24,_rx_buffer
	cpi R24,73
	brne L750
	cpi R22,1
	brne L750
	.dbline 2079
	.dbline 2080
; 			 index2++;
	inc R22
	.dbline 2081
; 			 reference = rx_buffer[1] - 0x30;
	lds R24,_rx_buffer+1
	subi R24,48
	sts _reference,R24
	.dbline 2082
; 			 }	
L750:
	.dbline 2083
;         if ((rx_buffer[0] == chI) && (index2 == 0)){
	lds R24,_rx_buffer
	cpi R24,73
	brne L753
	tst R22
	brne L753
	.dbline 2083
	.dbline 2084
; 		  	 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 2085
; 			 index2 = 0;
	clr R22
	xjmp L756
L755:
	.dbline 2086
	.dbline 2087
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2088
	inc R20
	.dbline 2089
L756:
	.dbline 2086
; 			 while (i < RX_BUFFER){
	cpi R20,23
	brlo L755
	.dbline 2090
; 			 	   rx_buffer[i] = 0;
; 				   i++;
; 				   }
; 			 }
	xjmp L185
L753:
	.dbline 2091
; 	    else{
	.dbline 2092
; 		 uart_received_POUND0 = NO;
	clr R2
	sts _uart_received_POUND0,R2
	.dbline 2093
; 		 uart_received_DOLLAR0 = NO;
	sts _uart_received_DOLLAR0,R2
	.dbline 2094
; 		 uart_sort_data0 = NO;
	sts _uart_sort_data0,R2
	.dbline 2095
; 		 }
	.dbline 2096
; 	   }
	xjmp L185
L184:
	.dbline 2097
; 	 else if (uart_received_POUND0 != YES){
	lds R24,_uart_received_POUND0
	cpi R24,1
	breq L758
	.dbline 2097
	.dbline 2098
; 	   uart_received_POUND0 = NO;
	clr R2
	sts _uart_received_POUND0,R2
	.dbline 2099
; 	   uart_received_DOLLAR0 = NO;
	sts _uart_received_DOLLAR0,R2
	.dbline 2100
; 	   uart_sort_data0 = NO;
	sts _uart_sort_data0,R2
	.dbline 2101
; 	   }
L758:
L185:
	.dbline 2102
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
	.dbline 2106
;   }
; }
; /*****************************************************************/
; unsigned char DOLBY_error(unsigned char data)
; {
	.dbline 2109
;  unsigned char i;
;  
;  if ((data & 0x80) == 0)
	sbrc R16,7
	rjmp L761
	.dbline 2110
;  	i = 0; 	 	   // Module Error
	clr R20
	xjmp L762
L761:
	.dbline 2112
;  else
;  	i = 1;		   // Normal Operation
	ldi R20,1
L762:
	.dbline 2114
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
	.dbline 2118
	.dbline 2119
	lds R2,_dolby_reset
	tst R2
	breq L764
	.dbline 2119
	.dbline 2120
	clr R2
	sts _dolby_reset,R2
	.dbline 2121
	cbi 0x3,2
	.dbline 2122
	ldi R16,5
	ldi R17,0
	xcall _wait_us
	.dbline 2123
	sbi 0x3,2
	.dbline 2124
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
	.dbline 2128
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
	.dbline 2129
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
	.dbline 2134
; }
; 
; /*****************************************************************/
; void RESET_SHARC(void)
; {
	.dbline 2135
;  PORTE &= ~0x40;	  // reset the SHARC
	cbi 0x3,6
	.dbline 2136
;  wait_ms(10);
	ldi R16,10
	ldi R17,0
	xcall _wait_ms
	.dbline 2137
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
	.dbline 2142
; }
; /*****************************************************************/
; // call this routine to initialise the audio receiver
; void init_CS8416(void)
; {
	.dbline 2143
;  PORTG |= 0x04;		  // take CS8416 out of reset
	lds R24,101
	ori R24,4
	sts 101,R24
	.dbline 2145
;  
;  CS8416_write_ALL(0x00,0x00); // send to address 0
	clr R18
	clr R16
	xcall _CS8416_write_ALL
	.dbline 2146
;  CS8416_write_ALL(0x01,0x14); // send to address 1
	ldi R18,20
	ldi R16,1
	xcall _CS8416_write_ALL
	.dbline 2147
;  CS8416_write_ALL(0x04,0x80); // send to address 4
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write_ALL
	.dbline 2148
;  CS8416_write_ALL(0x05,0x85); // send to address 5
	ldi R18,133
	ldi R16,5
	xcall _CS8416_write_ALL
	.dbline 2149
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
	.dbline 2154
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write_ALL(unsigned char address, unsigned char data)
; {
	.dbline 2157
;  unsigned char header;
;  
;  PORTA &= ~0xF0;	 	  // CS low 
	in R24,0x1b
	andi R24,15
	out 0x1b,R24
	.dbline 2158
;  PORTD &= ~0x80;	 	  // CS low 
	cbi 0x12,7
	.dbline 2160
;  
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R24,32
	mov R10,R24
	.dbline 2161
;  CS8416_write_data(header);	
	mov R16,R24
	xcall _CS8416_write_data
	.dbline 2162
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 2163
;  CS8416_write_data(data);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2165
; 
;  PORTA |= 0xF0;		 	// CS high
	in R24,0x1b
	ori R24,240
	out 0x1b,R24
	.dbline 2166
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
	.dbline 2171
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write1(unsigned char address, unsigned char data)
; {
	.dbline 2174
;  unsigned char header;
;  
;  PORTA &= ~0x10;	 	  // CS low 
	cbi 0x1b,4
	.dbline 2175
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R24,32
	mov R10,R24
	.dbline 2176
;  CS8416_write_data(header);	
	mov R16,R24
	xcall _CS8416_write_data
	.dbline 2177
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 2178
;  CS8416_write_data(data);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2179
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
	.dbline 2184
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write2(unsigned char address, unsigned char data)
; {
	.dbline 2187
;  unsigned char header;
;  
;  PORTA &= ~0x20;	 	  // CS low 
	cbi 0x1b,5
	.dbline 2188
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R24,32
	mov R10,R24
	.dbline 2189
;  CS8416_write_data(header);	
	mov R16,R24
	xcall _CS8416_write_data
	.dbline 2190
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 2191
;  CS8416_write_data(data);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2192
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
	.dbline 2197
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write3(unsigned char address, unsigned char data)
; {
	.dbline 2200
;  unsigned char header;
;  
;  PORTA &= ~0x40;	 	  // CS low 
	cbi 0x1b,6
	.dbline 2201
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R24,32
	mov R10,R24
	.dbline 2202
;  CS8416_write_data(header);	
	mov R16,R24
	xcall _CS8416_write_data
	.dbline 2203
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 2204
;  CS8416_write_data(data);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2205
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
	.dbline 2210
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write4(unsigned char address, unsigned char data)
; {
	.dbline 2213
;  unsigned char header;
;  
;  PORTA &= ~0x80;	 	  // CS low 
	cbi 0x1b,7
	.dbline 2214
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R24,32
	mov R10,R24
	.dbline 2215
;  CS8416_write_data(header);	
	mov R16,R24
	xcall _CS8416_write_data
	.dbline 2216
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 2217
;  CS8416_write_data(data);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2218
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
	.dbline 2223
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write5(unsigned char address, unsigned char data)
; {
	.dbline 2226
;  unsigned char header;
;  
;  PORTD &= ~0x80;	 	  // CS low 
	cbi 0x12,7
	.dbline 2227
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R24,32
	mov R10,R24
	.dbline 2228
;  CS8416_write_data(header);	
	mov R16,R24
	xcall _CS8416_write_data
	.dbline 2229
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 2230
;  CS8416_write_data(data);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2231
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
	.dbline 2236
; }
; /*****************************************************************/
; // call this routine to write data  
; void CS8416_write_data(unsigned char data_out)
; {
	.dbline 2239
;  unsigned char i;
;  
;  PORTD &= ~0x02;		  // have clock low
	cbi 0x12,1
	.dbline 2240
;  for (i=0;i<BIT_COUNTER;i++)
	clr R20
	xjmp L779
L776:
	.dbline 2241
;  {
	.dbline 2242
;   if ((data_out & 0x80) == 0) 
	sbrc R16,7
	rjmp L780
	.dbline 2243
;   	 PORTD &= ~0x01;	  	   // send 0 for data
	cbi 0x12,0
	xjmp L781
L780:
	.dbline 2245
;   else
;   	 PORTD |= 0x01;	   		   // send 1 for data
	sbi 0x12,0
L781:
	.dbline 2247
	lsl R16
	.dbline 2249
	sbi 0x12,1
	.dbline 2250
	cbi 0x12,1
	.dbline 2251
L777:
	.dbline 2240
	inc R20
L779:
	.dbline 2240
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
	.dbline 2256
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
	.dbline 2260
;  unsigned char header;
;  unsigned char data;
;  
;  PORTA &= ~0x10;	 	  // CS low 
	cbi 0x1b,4
	.dbline 2261
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 2262
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2263
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 2264
;  PORTA |= 0x10;		 	// CS high
	sbi 0x1b,4
	.dbline 2266
;  
;  PORTA &= ~0x10;	 	  // CS low 
	cbi 0x1b,4
	.dbline 2267
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 2268
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2269
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R20,R16
	.dbline 2270
;  PORTA |= 0x10;		 	// CS high
	sbi 0x1b,4
	.dbline 2272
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
	.dbline 2277
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read2(unsigned char address)
; {
	.dbline 2281
;  unsigned char header;
;  unsigned char data;
;  
;  PORTA &= ~0x20;	 	  // CS low 
	cbi 0x1b,5
	.dbline 2282
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 2283
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2284
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 2285
;  PORTA |= 0x20;		 	// CS high
	sbi 0x1b,5
	.dbline 2287
;  
;  PORTA &= ~0x20;	 	  // CS low 
	cbi 0x1b,5
	.dbline 2288
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 2289
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2290
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R20,R16
	.dbline 2291
;  PORTA |= 0x20;		 	// CS high
	sbi 0x1b,5
	.dbline 2293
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
	.dbline 2298
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read3(unsigned char address)
; {
	.dbline 2302
;  unsigned char header;
;  unsigned char data;
;  
;  PORTA &= ~0x40;	 	  // CS low 
	cbi 0x1b,6
	.dbline 2303
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 2304
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2305
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 2306
;  PORTA |= 0x40;		 	// CS high
	sbi 0x1b,6
	.dbline 2308
;  
;  PORTA &= ~0x40;	 	  // CS low 
	cbi 0x1b,6
	.dbline 2309
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 2310
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2311
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R20,R16
	.dbline 2312
;  PORTA |= 0x40;		 	// CS high
	sbi 0x1b,6
	.dbline 2314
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
	.dbline 2319
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read4(unsigned char address)
; {
	.dbline 2323
;  unsigned char header;
;  unsigned char data;
;  
;  PORTA &= ~0x80;	 	  // CS low 
	cbi 0x1b,7
	.dbline 2324
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 2325
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2326
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 2327
;  PORTA |= 0x80;		 	// CS high
	sbi 0x1b,7
	.dbline 2329
;  
;  PORTA &= ~0x80;	 	  // CS low 
	cbi 0x1b,7
	.dbline 2330
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 2331
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2332
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R20,R16
	.dbline 2333
;  PORTA |= 0x80;		 	// CS high
	sbi 0x1b,7
	.dbline 2335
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
	.dbline 2340
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read5(unsigned char address)
; {
	.dbline 2344
;  unsigned char header;
;  unsigned char data;
;  
;  PORTD &= ~0x80;	 	  // CS low 
	cbi 0x12,7
	.dbline 2345
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 2346
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2347
;  CS8416_write_data(address);
	mov R16,R22
	xcall _CS8416_write_data
	.dbline 2348
;  PORTD |= 0x80;		 	// CS high
	sbi 0x12,7
	.dbline 2350
;  
;  PORTD &= ~0x80;	 	  // CS low 
	cbi 0x12,7
	.dbline 2351
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 2352
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 2353
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R20,R16
	.dbline 2354
;  PORTD |= 0x80;		 	// CS high
	sbi 0x12,7
	.dbline 2356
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
	.dbline 2361
; }
; /*****************************************************************/
; // call this routine to write data  
; unsigned char CS8416_read_data(void)
; {
	.dbline 2364
;  unsigned char i,data_in;
; 
;  PORTD &= ~0x02;		  // have clock low
	cbi 0x12,1
	.dbline 2365
;  data_in = 0;			  // reset the data register
	clr R18
	.dbline 2367
;  
;  for (i=0;i<BIT_COUNTER;i++)
	clr R16
	xjmp L791
L788:
	.dbline 2368
;  {
	.dbline 2370
;  
;   data_in = data_in << 1;	 // left shift 1 place
	lsl R18
	.dbline 2372
; 
;   if ((PIND & 0x40) == 0) 
	sbic 0x10,6
	rjmp L792
	.dbline 2373
;   	 data_in &= ~0x01;	  // read 0 for data
	andi R18,254
	xjmp L793
L792:
	.dbline 2375
;   else
;   	 data_in |= 0x01;	  // read 1 for data
	ori R18,1
L793:
	.dbline 2377
	sbi 0x12,1
	.dbline 2378
	cbi 0x12,1
	.dbline 2379
L789:
	.dbline 2367
	inc R16
L791:
	.dbline 2367
	cpi R16,8
	brlo L788
	.dbline 2380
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
	.dbline 2384
; }
; /*****************************************************************/
; void RESET_CS8416(void)
; {
	.dbline 2385
;  if ((Astatus == 0) && lock_status != LOCKED){ 
	lds R2,_Astatus
	tst R2
	brne L795
	lds R24,_lock_status
	cpi R24,1
	breq L795
	.dbline 2385
	.dbline 2387
;     //system is not locked and was previously not locked
;     lock_status = NO_LOCK;	  	  // system is not locked
	clr R2
	sts _lock_status,R2
	.dbline 2389
; 	
; 	PLEenable = YES;
	ldi R24,1
	sts _PLEenable,R24
	.dbline 2391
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
	.dbline 2392
; 	   lock_counter++;			  // increment counter
	movw R24,R2
	adiw R24,1
	sts _lock_counter+1,R25
	sts _lock_counter,R24
	.dbline 2393
; 	}
	xjmp L796
L795:
	.dbline 2395
;  
;  else if ((Astatus == 0) && lock_status == LOCKED){ 
	lds R2,_Astatus
	tst R2
	brne L799
	lds R24,_lock_status
	cpi R24,1
	brne L799
	.dbline 2395
	.dbline 2397
;     //system is not locked and was previously locked
;     lock_status = NO_LOCK;	  	  // system is not locked
	clr R2
	sts _lock_status,R2
	.dbline 2398
; 	}
	xjmp L800
L799:
	.dbline 2400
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
	.dbline 2400
	.dbline 2402
;  	//system is locked and was previously not locked
;     CS8416_write1(0x04,0x00); // stop operation of CS8416 RUN=0 
	clr R18
	ldi R16,4
	xcall _CS8416_write1
	.dbline 2403
;  	CS8416_write2(0x04,0x00); // stop operation of CS8416 RUN=0 
	clr R18
	ldi R16,4
	xcall _CS8416_write2
	.dbline 2404
;  	CS8416_write3(0x04,0x00); // stop operation of CS8416 RUN=0 
	clr R18
	ldi R16,4
	xcall _CS8416_write3
	.dbline 2405
;  	CS8416_write4(0x04,0x00); // stop operation of CS8416 RUN=0 
	clr R18
	ldi R16,4
	xcall _CS8416_write4
	.dbline 2407
;  	
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 2409
; 	
; 	CS8416_write1(0x04,0x80); // normal operation of CS8416 RUN=1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write1
	.dbline 2410
;  	CS8416_write2(0x04,0x80); // normal operation of CS8416 RUN=1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write2
	.dbline 2411
;  	CS8416_write3(0x04,0x80); // normal operation of CS8416 RUN=1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write3
	.dbline 2412
;  	CS8416_write4(0x04,0x80); // normal operation of CS8416 RUN=1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write4
	.dbline 2414
;  	
; 	PORTE &= ~0x04;		 		 // reset the DOLBY card (RST)
	cbi 0x3,2
	.dbline 2415
;  	wait_us(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_us
	.dbline 2416
; 	lock_status = LOCKED;	  	 //system is locked
	ldi R24,1
	sts _lock_status,R24
	.dbline 2417
; 	lock_counter = 0;	  		 //restart counter
	clr R2
	clr R3
	sts _lock_counter+1,R3
	sts _lock_counter,R2
	.dbline 2418
; 	PORTE |= 0x04;		 		 // take the DOLBY card out of reset (RST)
	sbi 0x3,2
	.dbline 2421
; 
; 	//reset METADATA buffer
; 	frame_sync = NO;	 
	sts _frame_sync,R2
	.dbline 2422
; 	buffer_full = NO;	 
	sts _buffer_full,R2
	.dbline 2423
;  	}
	xjmp L802
L801:
	.dbline 2425
; 
;   else { 
	.dbline 2427
;   	//system is locked and was already locked
;   	PORTE |= 0x10;		  		// take CS8416 out of reset
	sbi 0x3,4
	.dbline 2428
; 	lock_status = LOCKED;	  	// system is locked
	ldi R24,1
	sts _lock_status,R24
	.dbline 2429
; 	lock_counter = 0;	  		//restart counter
	clr R2
	clr R3
	sts _lock_counter+1,R3
	sts _lock_counter,R2
	.dbline 2430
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
	.dbline 2434
; }
; /*****************************************************************/
; void RESET_CS8416_REF(void)
; {
	.dbline 2435
;  if (((Astatus & 0x10) != 0) && (ref_lock_status != LOCKED)){ 
	lds R2,_Astatus
	sbrs R2,4
	rjmp L804
	lds R24,_ref_lock_status
	cpi R24,1
	breq L804
	.dbline 2435
	.dbline 2437
;     //system is not locked and was previously not locked
;     ref_lock_status = NO_LOCK;	  	  // system is not locked
	clr R2
	sts _ref_lock_status,R2
	.dbline 2438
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
	.dbline 2439
; 	   ref_lock_counter++;			  // increment counter
	movw R24,R2
	adiw R24,1
	sts _ref_lock_counter+1,R25
	sts _ref_lock_counter,R24
	.dbline 2440
; 	}
	xjmp L805
L804:
	.dbline 2442
;  
;  else if (((Astatus & 0x10) != 0) && (ref_lock_status == LOCKED)){ 
	lds R2,_Astatus
	sbrs R2,4
	rjmp L808
	lds R24,_ref_lock_status
	cpi R24,1
	brne L808
	.dbline 2442
	.dbline 2444
;     //system is not locked and was previously locked
;     ref_lock_status = NO_LOCK;	  	  // system is not locked
	clr R2
	sts _ref_lock_status,R2
	.dbline 2445
;  	}
	xjmp L809
L808:
	.dbline 2447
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
	.dbline 2447
	.dbline 2453
;  	//system is locked and was previously not locked
;     //CS8416_write_ALL(0x04,0x00); // stop operation of CS8416 RUN=0 
;  	//wait_ms(500);
; 	//CS8416_write_ALL(0x04,0x80); // normal operation of CS8416 RUN=1
;  	
; 	PORTE &= ~0x04;		 		 // reset the DOLBY card (RST)
	cbi 0x3,2
	.dbline 2454
;  	wait_us(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_us
	.dbline 2455
; 	ref_lock_status = LOCKED;	 // system is locked
	ldi R24,1
	sts _ref_lock_status,R24
	.dbline 2456
; 	ref_lock_counter = 0;	  	 // restart counter
	clr R2
	clr R3
	sts _ref_lock_counter+1,R3
	sts _ref_lock_counter,R2
	.dbline 2457
; 	PORTE |= 0x04;		 		 // take the DOLBY card out of reset (RST)
	sbi 0x3,2
	.dbline 2460
; 
; 	//reset METADATA buffer
; 	frame_sync = NO;	 
	sts _frame_sync,R2
	.dbline 2461
; 	buffer_full = NO;	 
	sts _buffer_full,R2
	.dbline 2462
;  	}
	xjmp L811
L810:
	.dbline 2464
; 
;   else { 
	.dbline 2466
;   	//system is locked and was already locked
;   	PORTE |= 0x10;		  		// take CS8416 out of reset
	sbi 0x3,4
	.dbline 2467
; 	ref_lock_status = LOCKED;	  	// system is locked
	ldi R24,1
	sts _ref_lock_status,R24
	.dbline 2468
; 	ref_lock_counter = 0;	  		//restart counter
	clr R2
	clr R3
	sts _ref_lock_counter+1,R3
	sts _ref_lock_counter,R2
	.dbline 2469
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
	.dbline 2473
; }
; /*****************************************************************/
; unsigned char CS8416_READ_LOCK_ALL(void)
; {
	.dbline 2474
;  unsigned char status=0;
	clr R20
	.dbline 2475
;  unsigned char i=0;
	clr R22
	.dbline 2477
;  
;  i = CS8416_read1(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read1
	mov R22,R16
	.dbline 2478
;  if (i == 0)
	tst R16
	brne L813
	.dbline 2479
;  	status &= ~0x01;				// signal is locked
	andi R20,254
	xjmp L814
L813:
	.dbline 2481
;  else
;  	status |= 0x01;					// signal is not locked
	ori R20,1
L814:
	.dbline 2483
; 
;  i = CS8416_read2(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read2
	mov R22,R16
	.dbline 2484
;  if (i == 0)
	tst R16
	brne L815
	.dbline 2485
;  	status &= ~0x02;				// signal is locked
	andi R20,253
	xjmp L816
L815:
	.dbline 2487
;  else
;  	status |= 0x02;					// signal is not locked
	ori R20,2
L816:
	.dbline 2489
; 	
;  i = CS8416_read3(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read3
	mov R22,R16
	.dbline 2490
;  if (i == 0)
	tst R16
	brne L817
	.dbline 2491
;  	status &= ~0x04;				// signal is locked
	andi R20,251
	xjmp L818
L817:
	.dbline 2493
;  else
;  	status |= 0x04;					// signal is not locked
	ori R20,4
L818:
	.dbline 2495
; 	
;  i = CS8416_read4(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read4
	mov R22,R16
	.dbline 2496
;  if (i == 0)
	tst R16
	brne L819
	.dbline 2497
;  	status &= ~0x08;				// signal is locked
	andi R20,247
	xjmp L820
L819:
	.dbline 2499
;  else
;  	status |= 0x08;					// signal is not locked
	ori R20,8
L820:
	.dbline 2501
; 	
;  i = CS8416_read5(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read5
	mov R22,R16
	.dbline 2502
;  if (i == 0)
	tst R16
	brne L821
	.dbline 2503
;  	status &= ~0x10;				// signal is locked
	andi R20,239
	xjmp L822
L821:
	.dbline 2505
;  else
;  	status |= 0x10;					// signal is not locked
	ori R20,16
L822:
	.dbline 2507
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
	.dbline 2511
; }
; /*****************************************************************/
; unsigned char CS8416_READ_AUDIO_ALL(void)
; {
	.dbline 2512
;  unsigned char status=0;
	clr R20
	.dbline 2513
;  unsigned char i=0;
	clr R22
	.dbline 2515
;  
;  i = CS8416_read1(0x0B);	   		// read the pcm bit
	ldi R16,11
	xcall _CS8416_read1
	mov R22,R16
	.dbline 2516
;  if ((i & PCM_MASK) == 0)
	sbrc R16,6
	rjmp L824
	.dbline 2517
;  	status |= 0x01;					// signal is not PCM audio
	ori R20,1
	xjmp L825
L824:
	.dbline 2519
;  else
;  	status &= ~0x01;				// signal is PCM audio
	andi R20,254
L825:
	.dbline 2521
; 
;  i = CS8416_read2(0x0B);	   		// read the pcm bit
	ldi R16,11
	xcall _CS8416_read2
	mov R22,R16
	.dbline 2522
;  if ((i & PCM_MASK) == 0)
	sbrc R16,6
	rjmp L826
	.dbline 2523
;  	status |= 0x02;					// signal is not PCM audio
	ori R20,2
	xjmp L827
L826:
	.dbline 2525
;  else
;  	status &= ~0x02;				// signal is PCM audio
	andi R20,253
L827:
	.dbline 2527
; 	
;  i = CS8416_read3(0x0B);	   		// read the pcm bit
	ldi R16,11
	xcall _CS8416_read3
	mov R22,R16
	.dbline 2528
;  if ((i & PCM_MASK) == 0)
	sbrc R16,6
	rjmp L828
	.dbline 2529
;  	status |= 0x04;					// signal is not PCM audio
	ori R20,4
	xjmp L829
L828:
	.dbline 2531
;  else
;  	status &= ~0x04;				// signal is PCM audio
	andi R20,251
L829:
	.dbline 2533
; 	
;  i = CS8416_read4(0x0B);	   		// read the pcm bit
	ldi R16,11
	xcall _CS8416_read4
	mov R22,R16
	.dbline 2534
;  if ((i & PCM_MASK) == 0)
	sbrc R16,6
	rjmp L830
	.dbline 2535
;   	status |= 0x08;					// signal is not PCM audio
	ori R20,8
	xjmp L831
L830:
	.dbline 2537
;  else
;  	status &= ~0x08;				// signal is PCM audio
	andi R20,247
L831:
	.dbline 2545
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
	.dbline 2550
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
	.dbline 2576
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
	.dbline 2577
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
	.dbline 2581
; }
; /*********************************************************************/
; void ALTERA_IN_NORMAL_OPERATION(void)
; {
	.dbline 2582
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
	.dbline 2585
;  }
; void ALTERA_IN_RESET(void)
; {
	.dbline 2586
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
	.dbline 2589
; }
; void CD_DETECTED_ALTERA_IN_NORMAL_OPERATION(void)
; {
	.dbline 2590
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
	.dbline 2593
; }
; void CD_NOT_DETECTED_ALTERA_IN_RESET(void)
; {
	.dbline 2594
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
	.dbline 2597
; }
; void RESET_VECTOR_init(void)
; {
	.dbline 2598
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
	.dbline 2628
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
	.dbline 2629
;  ALTERA_IN_RESET();
	xcall _ALTERA_IN_RESET
	.dbline 2630
;  CD_NOT_DETECTED_ALTERA_IN_RESET();
	xcall _CD_NOT_DETECTED_ALTERA_IN_RESET
	.dbline 2632
;  //RESET_VECTOR_init();
;  wait_ms(100);
	ldi R16,100
	ldi R17,0
	xcall _wait_ms
	.dbline 2633
;  wait_ms(100);
	ldi R16,100
	ldi R17,0
	xcall _wait_ms
	.dbline 2634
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
	.dbline 2642
; }
; /*********************************************************************/
; // data = the current status of the REGISTER that contains the ALIGNMENT DATA
; // returns the 1 if data is correct, 0 if incorrect
; // e.g. ERROR=ALIGNMENT_CHECK();
; 
; unsigned char ALIGNMENT_CHECK(void)
; {
	.dbline 2643
;  unsigned char i = 1;
	ldi R16,1
	.dbline 2645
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
	.dbline 2645
	.dbline 2646
;  	i = 1;
	.dbline 2647
; 	error_checker = 0;
	clr R2
	sts _error_checker,R2
	.dbline 2648
; 	} 	 				 
	xjmp L842
L841:
	.dbline 2649
;  else if (error_checker != ERROR_COUNTER)
	lds R24,_error_checker
	cpi R24,200
	breq L846
	.dbline 2650
;  	error_checker++;
	subi R24,255    ; addi 1
	sts _error_checker,R24
	xjmp L847
L846:
	.dbline 2652
;  else
;  	i = 0;					 // an error has occurred
	clr R16
L847:
L842:
	.dbline 2654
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
	.dbline 2658
; }
; /*****************************************************************/
; void LOAD_ALTERA(void)
; {
	.dbline 2659
;  unsigned char index=0;
	clr R18
	.dbline 2660
;  unsigned char even=YES;
	ldi R16,1
	xjmp L850
L849:
	.dbline 2662
;  
;  while (index < ALTERA_BUFFER){
	.dbline 2663
;  	if (even == YES){
	cpi R16,1
	brne L852
	.dbline 2663
	.dbline 2664
; 	   ALTERA_BUFFER_out[index] = 0x81;
	ldi R24,<_ALTERA_BUFFER_out
	ldi R25,>_ALTERA_BUFFER_out
	mov R30,R18
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,129
	std z+0,R24
	.dbline 2665
; 	   even = NO;
	clr R16
	.dbline 2666
; 	   index++;
	inc R18
	.dbline 2667
; 	   }
	xjmp L853
L852:
	.dbline 2668
; 	else{
	.dbline 2669
; 	   ALTERA_BUFFER_out[index] = 0x7E;
	ldi R24,<_ALTERA_BUFFER_out
	ldi R25,>_ALTERA_BUFFER_out
	mov R30,R18
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,126
	std z+0,R24
	.dbline 2670
; 	   even = YES;
	ldi R16,1
	.dbline 2671
; 	   index++;
	inc R18
	.dbline 2672
; 	   }
L853:
	.dbline 2673
L850:
	.dbline 2662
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
	.dbline 2677
; 	 }
; }
; /*****************************************************************/
; void ALTERA_SORT(void)
; {
	.dbline 2679
;  // 32 BITS (REG 1)	  		RESERVED
;  ALTERA_BUFFER_out[0] = 0;
	clr R2
	sts _ALTERA_BUFFER_out,R2
	.dbline 2680
;  ALTERA_BUFFER_out[1] = 0;
	sts _ALTERA_BUFFER_out+1,R2
	.dbline 2681
;  ALTERA_BUFFER_out[2] = 0;
	sts _ALTERA_BUFFER_out+2,R2
	.dbline 2682
;  ALTERA_BUFFER_out[3] = mode_select;
	lds R2,_mode_select
	sts _ALTERA_BUFFER_out+3,R2
	.dbline 2685
;  
;  // 32 BITS (REG 2)	  	  	RESERVED
;  ALTERA_BUFFER_out[4] = 0;
	clr R2
	sts _ALTERA_BUFFER_out+4,R2
	.dbline 2686
;  ALTERA_BUFFER_out[5] = 0;
	sts _ALTERA_BUFFER_out+5,R2
	.dbline 2687
;  ALTERA_BUFFER_out[6] = 0;
	sts _ALTERA_BUFFER_out+6,R2
	.dbline 2688
;  ALTERA_BUFFER_out[7] = 0;
	sts _ALTERA_BUFFER_out+7,R2
	.dbline 2691
;  
;  // 32 BITS (REG 3)	  		RESERVED
;  ALTERA_BUFFER_out[8] = 0;
	sts _ALTERA_BUFFER_out+8,R2
	.dbline 2692
;  ALTERA_BUFFER_out[9] = 0;
	sts _ALTERA_BUFFER_out+9,R2
	.dbline 2693
;  ALTERA_BUFFER_out[10] = 0;
	sts _ALTERA_BUFFER_out+10,R2
	.dbline 2694
;  ALTERA_BUFFER_out[11] = 0;
	sts _ALTERA_BUFFER_out+11,R2
	.dbline 2697
;  
;  // 32 BITS (REG 4)	  	  	RESERVED
;  ALTERA_BUFFER_out[12] = 0;
	sts _ALTERA_BUFFER_out+12,R2
	.dbline 2698
;  ALTERA_BUFFER_out[13] = 0;
	sts _ALTERA_BUFFER_out+13,R2
	.dbline 2699
;  ALTERA_BUFFER_out[14] = 0;
	sts _ALTERA_BUFFER_out+14,R2
	.dbline 2700
;  ALTERA_BUFFER_out[15] = 0;
	sts _ALTERA_BUFFER_out+15,R2
	.dbline 2703
;  
;  // 32 BITS (REG 5)	  		RESERVED
;  ALTERA_BUFFER_out[16] = 0;
	sts _ALTERA_BUFFER_out+16,R2
	.dbline 2704
;  ALTERA_BUFFER_out[17] = 0;
	sts _ALTERA_BUFFER_out+17,R2
	.dbline 2705
;  ALTERA_BUFFER_out[18] = 0;
	sts _ALTERA_BUFFER_out+18,R2
	.dbline 2706
;  ALTERA_BUFFER_out[19] = 0;
	sts _ALTERA_BUFFER_out+19,R2
	.dbline 2709
;  
;  // 32 BITS (REG 6)	  	  	RESERVED
;  ALTERA_BUFFER_out[20] = 0;
	sts _ALTERA_BUFFER_out+20,R2
	.dbline 2710
;  ALTERA_BUFFER_out[21] = 0;
	sts _ALTERA_BUFFER_out+21,R2
	.dbline 2711
;  ALTERA_BUFFER_out[22] = 0;
	sts _ALTERA_BUFFER_out+22,R2
	.dbline 2712
;  ALTERA_BUFFER_out[23] = 0;
	sts _ALTERA_BUFFER_out+23,R2
	.dbline 2715
;  
;  // 32 BITS (REG 7)	  		RESERVED
;  ALTERA_BUFFER_out[24] = 0;
	sts _ALTERA_BUFFER_out+24,R2
	.dbline 2716
;  ALTERA_BUFFER_out[25] = 0;
	sts _ALTERA_BUFFER_out+25,R2
	.dbline 2717
;  ALTERA_BUFFER_out[26] = 0;
	sts _ALTERA_BUFFER_out+26,R2
	.dbline 2718
;  ALTERA_BUFFER_out[27] = 0;
	sts _ALTERA_BUFFER_out+27,R2
	.dbline 2721
;  
;  // 32 BITS (REG 8)	  	  	RESERVED
;  ALTERA_BUFFER_out[28] = 0;
	sts _ALTERA_BUFFER_out+28,R2
	.dbline 2722
;  ALTERA_BUFFER_out[29] = 0;
	sts _ALTERA_BUFFER_out+29,R2
	.dbline 2723
;  ALTERA_BUFFER_out[30] = 0;
	sts _ALTERA_BUFFER_out+30,R2
	.dbline 2724
;  ALTERA_BUFFER_out[31] = 0;
	sts _ALTERA_BUFFER_out+31,R2
	.dbline 2727
;  
;  // 32 BITS (REG 9)	  		RESERVED
;  ALTERA_BUFFER_out[32] = 0;
	sts _ALTERA_BUFFER_out+32,R2
	.dbline 2728
;  ALTERA_BUFFER_out[33] = 0;
	sts _ALTERA_BUFFER_out+33,R2
	.dbline 2729
;  ALTERA_BUFFER_out[34] = 0;
	sts _ALTERA_BUFFER_out+34,R2
	.dbline 2730
;  ALTERA_BUFFER_out[35] = 0;
	sts _ALTERA_BUFFER_out+35,R2
	.dbline 2733
;  
;  // 32 BITS (REG 10)	  	RESERVED
;  ALTERA_BUFFER_out[36] = 0;
	sts _ALTERA_BUFFER_out+36,R2
	.dbline 2734
;  ALTERA_BUFFER_out[37] = 0;
	sts _ALTERA_BUFFER_out+37,R2
	.dbline 2735
;  ALTERA_BUFFER_out[38] = 0;
	sts _ALTERA_BUFFER_out+38,R2
	.dbline 2736
;  ALTERA_BUFFER_out[39] = 0;
	sts _ALTERA_BUFFER_out+39,R2
	.dbline 2739
;  
;  // 32 BITS (REG 11)	  	OUTPUT MIX
;  ALTERA_BUFFER_out[40] = output1;	// OUT 1 GAIN
	lds R2,_output1
	sts _ALTERA_BUFFER_out+40,R2
	.dbline 2740
;  ALTERA_BUFFER_out[41] = output2;	// OUT 2 GAIN
	lds R2,_output2
	sts _ALTERA_BUFFER_out+41,R2
	.dbline 2741
;  ALTERA_BUFFER_out[42] = output3;	// OUT 3 GAIN
	lds R2,_output3
	sts _ALTERA_BUFFER_out+42,R2
	.dbline 2742
;  ALTERA_BUFFER_out[43] = output4;	// OUT 4 GAIN
	lds R2,_output4
	sts _ALTERA_BUFFER_out+43,R2
	.dbline 2745
;  
;  // 32 BITS (REG 12)	   	LEFT SPEAKER MONITOR OUTPUT
;  ALTERA_BUFFER_out[44] = volume1L;	// CH 1 MIX GAIN
	lds R2,_volume1L
	sts _ALTERA_BUFFER_out+44,R2
	.dbline 2746
;  ALTERA_BUFFER_out[45] = volume2L;  // CH 2 MIX GAIN
	lds R2,_volume2L
	sts _ALTERA_BUFFER_out+45,R2
	.dbline 2747
;  ALTERA_BUFFER_out[46] = volume3L;  // CH 3 MIX GAIN
	lds R2,_volume3L
	sts _ALTERA_BUFFER_out+46,R2
	.dbline 2748
;  ALTERA_BUFFER_out[47] = volume4L;  // CH 4 MIX GAIN
	lds R2,_volume4L
	sts _ALTERA_BUFFER_out+47,R2
	.dbline 2751
;  
;  // 32 BITS (REG 13)	   	LEFT SPEAKER MONITOR OUTPUT
;  ALTERA_BUFFER_out[48] = volume5L;	// CH 5 MIX GAIN
	lds R2,_volume5L
	sts _ALTERA_BUFFER_out+48,R2
	.dbline 2752
;  ALTERA_BUFFER_out[49] = volume6L;  // CH 6 MIX GAIN
	lds R2,_volume6L
	sts _ALTERA_BUFFER_out+49,R2
	.dbline 2753
;  ALTERA_BUFFER_out[50] = volume7L;  // CH 7 MIX GAIN
	lds R2,_volume7L
	sts _ALTERA_BUFFER_out+50,R2
	.dbline 2754
;  ALTERA_BUFFER_out[51] = volume8L;  // CH 8 MIX GAIN
	lds R2,_volume8L
	sts _ALTERA_BUFFER_out+51,R2
	.dbline 2757
;  
;  // 32 BITS (REG 14)	   	LEFT SPEAKER MONITOR OUTPUT
;  ALTERA_BUFFER_out[52] = volume9L;	// CH 9 MIX GAIN
	lds R2,_volume9L
	sts _ALTERA_BUFFER_out+52,R2
	.dbline 2758
;  ALTERA_BUFFER_out[53] = volume10L; // CH 10 MIX GAIN
	lds R2,_volume10L
	sts _ALTERA_BUFFER_out+53,R2
	.dbline 2759
;  ALTERA_BUFFER_out[54] = VoiceoverEnable; // VOICE OVER GAIN
	lds R2,_VoiceoverEnable
	sts _ALTERA_BUFFER_out+54,R2
	.dbline 2760
;  ALTERA_BUFFER_out[55] = DimEnable; // MAIN PROGRAM DIM GAIN
	lds R2,_DimEnable
	sts _ALTERA_BUFFER_out+55,R2
	.dbline 2763
;  
;  // 32 BITS (REG 15)	   	RIGHT SPEAKER MONITOR OUTPUT
;  ALTERA_BUFFER_out[56] = volume1R;  // CH 1 MIX GAIN
	lds R2,_volume1R
	sts _ALTERA_BUFFER_out+56,R2
	.dbline 2764
;  ALTERA_BUFFER_out[57] = volume2R;	// CH 2 MIX GAIN
	lds R2,_volume2R
	sts _ALTERA_BUFFER_out+57,R2
	.dbline 2765
;  ALTERA_BUFFER_out[58] = volume3R;  // CH 3 MIX GAIN
	lds R2,_volume3R
	sts _ALTERA_BUFFER_out+58,R2
	.dbline 2766
;  ALTERA_BUFFER_out[59] = volume4R;  // CH 4 MIX GAIN
	lds R2,_volume4R
	sts _ALTERA_BUFFER_out+59,R2
	.dbline 2769
;  
;  // 32 BITS (REG 16)	   	RIGHT SPEAKER MONITOR OUTPUT
;  ALTERA_BUFFER_out[60] = volume5R;  // CH 5 MIX GAIN
	lds R2,_volume5R
	sts _ALTERA_BUFFER_out+60,R2
	.dbline 2770
;  ALTERA_BUFFER_out[61] = volume6R;  // CH 6 MIX GAIN
	lds R2,_volume6R
	sts _ALTERA_BUFFER_out+61,R2
	.dbline 2771
;  ALTERA_BUFFER_out[62] = volume7R;  // CH 7 MIX GAIN
	lds R2,_volume7R
	sts _ALTERA_BUFFER_out+62,R2
	.dbline 2772
;  ALTERA_BUFFER_out[63] = volume8R;  // CH 8 MIX GAIN
	lds R2,_volume8R
	sts _ALTERA_BUFFER_out+63,R2
	.dbline 2775
;   
;  // 32 BITS (REG 17)	   	RIGHT SPEAKER MONITOR OUTPUT
;  ALTERA_BUFFER_out[64] = volume9R;  // CH 9 MIX GAIN
	lds R2,_volume9R
	sts _ALTERA_BUFFER_out+64,R2
	.dbline 2776
;  ALTERA_BUFFER_out[65] = volume10R; // CH 10 MIX GAIN
	lds R2,_volume10R
	sts _ALTERA_BUFFER_out+65,R2
	.dbline 2777
;  ALTERA_BUFFER_out[66] = 0; // CH X MIX GAIN
	clr R2
	sts _ALTERA_BUFFER_out+66,R2
	.dbline 2778
;  ALTERA_BUFFER_out[67] = mode2volume; // MODE 2 VOLUME LEVEL
	lds R2,_mode2volume
	sts _ALTERA_BUFFER_out+67,R2
	.dbline 2781
;  
;  // 32 BITS (REG 18)   	 	RESERVED
;  if (input_type == ANALOG)
	lds R24,_input_type
	cpi R24,3
	brne L922
	.dbline 2782
;  	ALTERA_BUFFER_out[68] = ANALOG_CALIBRATION; 
	ldi R24,7
	sts _ALTERA_BUFFER_out+68,R24
	xjmp L923
L922:
	.dbline 2784
;  else
;  	 ALTERA_BUFFER_out[68] = calibration_data; 
	lds R2,_calibration_data
	sts _ALTERA_BUFFER_out+68,R2
L923:
	.dbline 2785
;  ALTERA_BUFFER_out[69] = 0;	
	clr R2
	sts _ALTERA_BUFFER_out+69,R2
	.dbline 2786
;  ALTERA_BUFFER_out[70] = 0; 
	sts _ALTERA_BUFFER_out+70,R2
	.dbline 2787
;  ALTERA_BUFFER_out[71] = 0; 
	sts _ALTERA_BUFFER_out+71,R2
	.dbline 2793
;  
;  // 32 BITS (REG 19)   	 	ROUTING CONTROL 2
;  // [73] bit 4-2 analog-sdi input to 8416-4, bit 1-0 analog-sdi input to 8416-3 MSB
;  // [74] bit 7 LSB analog-sdi to 8416-3, bit 6-4 analog-sdi input to 8416-2, bit 3-1 analog-sdi input to 8416-1, bit 0 mode6 aes or analog input flag
;  // [75] bit 7-5 dialnorm settings (111 disable, 001 enable), bit 4 mute flag, bit 3 mode4 flag, bit 2 non-input 4 flag for mode 4, bit 1-0 solo selection
;  ALTERA_BUFFER_out[72] = 0; // RESERVED
	sts _ALTERA_BUFFER_out+72,R2
	.dbline 2794
;  ALTERA_BUFFER_out[73] = (analog_sdi_4 << 2) | (analog_sdi_3_MSB);
	lds R2,_analog_sdi_3_MSB
	lds R3,_analog_sdi_4
	lsl R3
	lsl R3
	or R3,R2
	sts _ALTERA_BUFFER_out+73,R3
	.dbline 2795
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
	.dbline 2796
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
	.dbline 2803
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
	.dbline 2804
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
	.dbline 2805
;  ALTERA_BUFFER_out[78] = swap | 0x40 | altera_aes4_input | altera_aes3_input_MSB;		
	lds R2,_altera_aes4_input
	lds R24,_swap
	ori R24,64
	or R24,R2
	lds R2,_altera_aes3_input_MSB
	or R24,R2
	sts _ALTERA_BUFFER_out+78,R24
	.dbline 2806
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
	.dbline 2811
; 
; }
; /*****************************************************************/
; void ALTERA_TRANSLATE_UART0(void)
; {
	.dbline 2813
;  // volume adjustments for monitoring MODE1
;  if (mode == MODE5)
	lds R24,_mode
	cpi R24,5
	brne L938
	.dbline 2814
;  	mode_select = MODE1;
	ldi R24,1
	sts _mode_select,R24
	xjmp L939
L938:
	.dbline 2816
;  else
;  	 mode_select = mode;
	lds R2,_mode
	sts _mode_select,R2
L939:
	.dbline 2818
; 
;  mode4_flag = NO;
	clr R2
	sts _mode4_flag,R2
	.dbline 2819
;  mode6_aes_or_analog_input_flag = NO;
	sts _mode6_aes_or_analog_input_flag,R2
	.dbline 2820
;  analog_sdi_4 = 3;
	ldi R24,3
	sts _analog_sdi_4,R24
	.dbline 2821
;  analog_sdi_3_MSB = 1;
	ldi R24,1
	sts _analog_sdi_3_MSB,R24
	.dbline 2822
;  analog_sdi_3_LSB = 0;
	sts _analog_sdi_3_LSB,R2
	.dbline 2823
;  analog_sdi_2 = 1;
	sts _analog_sdi_2,R24
	.dbline 2824
;  analog_sdi_1 = 0;
	sts _analog_sdi_1,R2
	.dbline 2826
;     
;  if (mode == MODE2){
	lds R24,_mode
	cpi R24,2
	breq X24
	xjmp L940
X24:
	.dbline 2826
	.dbline 2827
;  	mode2volume = volume_level;
	lds R2,_volume_level
	sts _mode2volume,R2
	.dbline 2829
; 	
; 	if (audio_monitor == 0){
	lds R2,_audio_monitor
	tst R2
	breq X25
	xjmp L942
X25:
	.dbline 2829
	.dbline 2830
;  	  if (input == NO1){
	lds R24,_input
	cpi R24,49
	brne L944
	.dbline 2830
	.dbline 2831
; 	  	 volume1L = FIXED_OUTPUT_GAIN;
	ldi R24,61
	sts _volume1L,R24
	.dbline 2832
; 	  	 volume2L = 0;
	clr R2
	sts _volume2L,R2
	.dbline 2833
; 	  	 volume3L = 0;
	sts _volume3L,R2
	.dbline 2834
; 	  	 volume4L = 0;
	sts _volume4L,R2
	.dbline 2835
; 	  	 volume5L = 0;
	sts _volume5L,R2
	.dbline 2836
; 	  	 volume6L = 0;
	sts _volume6L,R2
	.dbline 2837
; 	  	 volume7L = 0;
	sts _volume7L,R2
	.dbline 2838
; 	  	 volume8L = 0;
	sts _volume8L,R2
	.dbline 2839
; 	  	 volume9L = 0;
	sts _volume9L,R2
	.dbline 2840
; 	  	 volume10L = 0;
	sts _volume10L,R2
	.dbline 2842
; 	
; 	  	 volume1R = 0;
	sts _volume1R,R2
	.dbline 2843
; 	  	 volume2R = FIXED_OUTPUT_GAIN;
	sts _volume2R,R24
	.dbline 2844
; 	  	 volume3R = 0;
	sts _volume3R,R2
	.dbline 2845
; 	  	 volume4R = 0;
	sts _volume4R,R2
	.dbline 2846
; 	  	 volume5R = 0;
	sts _volume5R,R2
	.dbline 2847
; 	  	 volume6R = 0;
	sts _volume6R,R2
	.dbline 2848
; 	  	 volume7R = 0;
	sts _volume7R,R2
	.dbline 2849
; 	  	 volume8R = 0;
	sts _volume8R,R2
	.dbline 2850
; 	  	 volume9R = 0;
	sts _volume9R,R2
	.dbline 2851
; 	  	 volume10R = 0;
	sts _volume10R,R2
	.dbline 2852
; 	  	 }
	xjmp L941
L944:
	.dbline 2853
; 	   else if (input == NO2){
	lds R24,_input
	cpi R24,50
	brne L946
	.dbline 2853
	.dbline 2854
; 	  	 volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 2855
; 	  	 volume2L = 0;
	sts _volume2L,R2
	.dbline 2856
; 	  	 volume3L = FIXED_OUTPUT_GAIN;
	ldi R24,61
	sts _volume3L,R24
	.dbline 2857
; 	  	 volume4L = 0;
	sts _volume4L,R2
	.dbline 2858
; 	  	 volume5L = 0;
	sts _volume5L,R2
	.dbline 2859
; 	  	 volume6L = 0;
	sts _volume6L,R2
	.dbline 2860
; 	  	 volume7L = 0;
	sts _volume7L,R2
	.dbline 2861
; 	  	 volume8L = 0;
	sts _volume8L,R2
	.dbline 2862
; 	  	 volume9L = 0;
	sts _volume9L,R2
	.dbline 2863
; 	  	 volume10L = 0;
	sts _volume10L,R2
	.dbline 2865
; 	
; 	  	 volume1R = 0;
	sts _volume1R,R2
	.dbline 2866
; 	  	 volume2R = 0;
	sts _volume2R,R2
	.dbline 2867
; 	  	 volume3R = 0;
	sts _volume3R,R2
	.dbline 2868
; 	  	 volume4R = FIXED_OUTPUT_GAIN;
	sts _volume4R,R24
	.dbline 2869
; 	  	 volume5R = 0;
	sts _volume5R,R2
	.dbline 2870
; 	  	 volume6R = 0;
	sts _volume6R,R2
	.dbline 2871
; 	  	 volume7R = 0;
	sts _volume7R,R2
	.dbline 2872
; 	  	 volume8R = 0;
	sts _volume8R,R2
	.dbline 2873
; 	  	 volume9R = 0;
	sts _volume9R,R2
	.dbline 2874
; 	  	 volume10R = 0;
	sts _volume10R,R2
	.dbline 2875
; 	  	 }
	xjmp L941
L946:
	.dbline 2876
; 	  else if (input == NO3){
	lds R24,_input
	cpi R24,51
	brne L948
	.dbline 2876
	.dbline 2877
; 	  	 volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 2878
; 	  	 volume2L = 0;
	sts _volume2L,R2
	.dbline 2879
; 	  	 volume3L = 0;
	sts _volume3L,R2
	.dbline 2880
; 	  	 volume4L = 0;
	sts _volume4L,R2
	.dbline 2881
; 	  	 volume5L = FIXED_OUTPUT_GAIN;
	ldi R24,61
	sts _volume5L,R24
	.dbline 2882
; 	  	 volume6L = 0;
	sts _volume6L,R2
	.dbline 2883
; 	  	 volume7L = 0;
	sts _volume7L,R2
	.dbline 2884
; 	  	 volume8L = 0;
	sts _volume8L,R2
	.dbline 2885
; 	  	 volume9L = 0;
	sts _volume9L,R2
	.dbline 2886
; 	  	 volume10L = 0;
	sts _volume10L,R2
	.dbline 2888
; 	
; 	  	 volume1R = 0;
	sts _volume1R,R2
	.dbline 2889
; 	  	 volume2R = 0;
	sts _volume2R,R2
	.dbline 2890
; 	  	 volume3R = 0;
	sts _volume3R,R2
	.dbline 2891
; 	  	 volume4R = 0;
	sts _volume4R,R2
	.dbline 2892
; 	  	 volume5R = 0;
	sts _volume5R,R2
	.dbline 2893
; 	  	 volume6R = FIXED_OUTPUT_GAIN;
	sts _volume6R,R24
	.dbline 2894
; 	  	 volume7R = 0;
	sts _volume7R,R2
	.dbline 2895
; 	  	 volume8R = 0;
	sts _volume8R,R2
	.dbline 2896
; 	  	 volume9R = 0;
	sts _volume9R,R2
	.dbline 2897
; 	  	 volume10R = 0;
	sts _volume10R,R2
	.dbline 2898
; 	  	 }
	xjmp L941
L948:
	.dbline 2899
; 	  else if (input == NO4){
	lds R24,_input
	cpi R24,52
	breq X26
	xjmp L941
X26:
	.dbline 2899
	.dbline 2900
; 	  	 volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 2901
; 	  	 volume2L = 0;
	sts _volume2L,R2
	.dbline 2902
; 	  	 volume3L = 0;
	sts _volume3L,R2
	.dbline 2903
; 	  	 volume4L = 0;
	sts _volume4L,R2
	.dbline 2904
; 	  	 volume5L = 0;
	sts _volume5L,R2
	.dbline 2905
; 	  	 volume6L = 0;
	sts _volume6L,R2
	.dbline 2906
; 	  	 volume7L = FIXED_OUTPUT_GAIN;
	ldi R24,61
	sts _volume7L,R24
	.dbline 2907
; 	  	 volume8L = 0;
	sts _volume8L,R2
	.dbline 2908
; 	  	 volume9L = 0;
	sts _volume9L,R2
	.dbline 2909
; 	  	 volume10L = 0;
	sts _volume10L,R2
	.dbline 2911
; 	
; 	  	 volume1R = 0;
	sts _volume1R,R2
	.dbline 2912
; 	  	 volume2R = 0;
	sts _volume2R,R2
	.dbline 2913
; 	  	 volume3R = 0;
	sts _volume3R,R2
	.dbline 2914
; 	  	 volume4R = 0;
	sts _volume4R,R2
	.dbline 2915
; 	  	 volume5R = 0;
	sts _volume5R,R2
	.dbline 2916
; 	  	 volume6R = 0;
	sts _volume6R,R2
	.dbline 2917
; 	  	 volume7R = 0;
	sts _volume7R,R2
	.dbline 2918
; 	  	 volume8R = FIXED_OUTPUT_GAIN;
	sts _volume8R,R24
	.dbline 2919
; 	  	 volume9R = 0;
	sts _volume9R,R2
	.dbline 2920
; 	  	 volume10R = 0;
	sts _volume10R,R2
	.dbline 2921
; 	  	 }
	.dbline 2922
; 	 }
	xjmp L941
L942:
	.dbline 2924
; 	  
;   else if (audio_monitor == chA){
	lds R24,_audio_monitor
	cpi R24,65
	breq X27
	xjmp L952
X27:
	.dbline 2924
	.dbline 2925
;  	if ((mix_channelsA_Ldata & 0x02) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,1
	rjmp L954
	.dbline 2926
; 	   volume1L = mix_gainA[0];
	lds R2,_mix_gainA
	sts _volume1L,R2
	xjmp L955
L954:
	.dbline 2928
; 	else
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
L955:
	.dbline 2930
; 	
; 	if ((mix_channelsA_Ldata & 0x04) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,2
	rjmp L956
	.dbline 2931
; 	   volume2L = mix_gainA[1];
	lds R2,_mix_gainA+1
	sts _volume2L,R2
	xjmp L957
L956:
	.dbline 2933
; 	else
; 	   volume2L = 0;
	clr R2
	sts _volume2L,R2
L957:
	.dbline 2935
; 	
; 	if ((mix_channelsA_Ldata & 0x10) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,4
	rjmp L959
	.dbline 2936
; 	   volume3L = mix_gainA[2];
	lds R2,_mix_gainA+2
	sts _volume3L,R2
	xjmp L960
L959:
	.dbline 2938
; 	else
; 	   volume3L = 0;
	clr R2
	sts _volume3L,R2
L960:
	.dbline 2940
; 	   
; 	if ((mix_channelsA_Ldata & 0x40) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,6
	rjmp L962
	.dbline 2941
; 	   volume4L = mix_gainA[3];
	lds R2,_mix_gainA+3
	sts _volume4L,R2
	xjmp L963
L962:
	.dbline 2943
; 	else
; 	   volume4L = 0;
	clr R2
	sts _volume4L,R2
L963:
	.dbline 2945
; 	   
; 	if ((mix_channelsA_Ldata & 0x01) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,0
	rjmp L965
	.dbline 2946
; 	   volume5L = mix_gainA[4];
	lds R2,_mix_gainA+4
	sts _volume5L,R2
	xjmp L966
L965:
	.dbline 2948
; 	else
; 	   volume5L = 0;
	clr R2
	sts _volume5L,R2
L966:
	.dbline 2950
; 	   
; 	if ((mix_channelsA_Ldata & 0x08) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,3
	rjmp L968
	.dbline 2951
; 	   volume6L = mix_gainA[5];
	lds R2,_mix_gainA+5
	sts _volume6L,R2
	xjmp L969
L968:
	.dbline 2953
; 	else
; 	   volume6L = 0;
	clr R2
	sts _volume6L,R2
L969:
	.dbline 2955
; 	   
; 	if ((mix_channelsA_Ldata & 0x20) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,5
	rjmp L971
	.dbline 2956
; 	   volume7L = mix_gainA[6];
	lds R2,_mix_gainA+6
	sts _volume7L,R2
	xjmp L972
L971:
	.dbline 2958
; 	else
; 	   volume7L = 0;
	clr R2
	sts _volume7L,R2
L972:
	.dbline 2960
; 	   
; 	if ((mix_channelsA_Ldata & 0x80) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,7
	rjmp L974
	.dbline 2961
; 	   volume8L = mix_gainA[7];
	lds R2,_mix_gainA+7
	sts _volume8L,R2
	xjmp L975
L974:
	.dbline 2963
; 	else
; 	   volume8L = 0;
	clr R2
	sts _volume8L,R2
L975:
	.dbline 2965
; 	   
; 	volume9L = 0;
	clr R2
	sts _volume9L,R2
	.dbline 2966
; 	volume10L = 0;
	sts _volume10L,R2
	.dbline 2968
; 	
; 	if ((mix_channelsA_Rdata & 0x02) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,1
	rjmp L977
	.dbline 2969
; 	   volume1R = mix_gainA_R[0];
	lds R2,_mix_gainA_R
	sts _volume1R,R2
	xjmp L978
L977:
	.dbline 2971
; 	else
; 	   volume1R = 0;
	clr R2
	sts _volume1R,R2
L978:
	.dbline 2973
; 	
; 	if ((mix_channelsA_Rdata & 0x04) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,2
	rjmp L979
	.dbline 2974
; 	   volume2R = mix_gainA_R[1];
	lds R2,_mix_gainA_R+1
	sts _volume2R,R2
	xjmp L980
L979:
	.dbline 2976
; 	else
; 	   volume2R = 0;
	clr R2
	sts _volume2R,R2
L980:
	.dbline 2978
; 	
; 	if ((mix_channelsA_Rdata & 0x10) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,4
	rjmp L982
	.dbline 2979
; 	   volume3R = mix_gainA_R[2];
	lds R2,_mix_gainA_R+2
	sts _volume3R,R2
	xjmp L983
L982:
	.dbline 2981
; 	else
; 	   volume3R = 0;
	clr R2
	sts _volume3R,R2
L983:
	.dbline 2983
; 	   
; 	if ((mix_channelsA_Rdata & 0x40) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,6
	rjmp L985
	.dbline 2984
; 	   volume4R = mix_gainA_R[3];
	lds R2,_mix_gainA_R+3
	sts _volume4R,R2
	xjmp L986
L985:
	.dbline 2986
; 	else
; 	   volume4R = 0;
	clr R2
	sts _volume4R,R2
L986:
	.dbline 2988
; 	   
; 	if ((mix_channelsA_Rdata & 0x01) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,0
	rjmp L988
	.dbline 2989
; 	   volume5R = mix_gainA_R[4];
	lds R2,_mix_gainA_R+4
	sts _volume5R,R2
	xjmp L989
L988:
	.dbline 2991
; 	else
; 	   volume5R = 0;
	clr R2
	sts _volume5R,R2
L989:
	.dbline 2993
; 	   
; 	if ((mix_channelsA_Rdata & 0x08) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,3
	rjmp L991
	.dbline 2994
; 	   volume6R = mix_gainA_R[5];
	lds R2,_mix_gainA_R+5
	sts _volume6R,R2
	xjmp L992
L991:
	.dbline 2996
; 	else
; 	   volume6R = 0;
	clr R2
	sts _volume6R,R2
L992:
	.dbline 2998
; 	   
; 	if ((mix_channelsA_Rdata & 0x20) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,5
	rjmp L994
	.dbline 2999
; 	   volume7R = mix_gainA_R[6];
	lds R2,_mix_gainA_R+6
	sts _volume7R,R2
	xjmp L995
L994:
	.dbline 3001
; 	else
; 	   volume7R = 0;
	clr R2
	sts _volume7R,R2
L995:
	.dbline 3003
; 	   
; 	if ((mix_channelsA_Rdata & 0x80) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,7
	rjmp L997
	.dbline 3004
; 	   volume8R = mix_gainA_R[7];
	lds R2,_mix_gainA_R+7
	sts _volume8R,R2
	xjmp L998
L997:
	.dbline 3006
; 	else
; 	   volume8R = 0;
	clr R2
	sts _volume8R,R2
L998:
	.dbline 3008
; 	   
; 	volume9R = 0;
	clr R2
	sts _volume9R,R2
	.dbline 3009
; 	volume10R = 0;
	sts _volume10R,R2
	.dbline 3010
; 	}
	xjmp L941
L952:
	.dbline 3011
;   else if (audio_monitor == chB){
	lds R24,_audio_monitor
	cpi R24,66
	breq X28
	xjmp L1000
X28:
	.dbline 3011
	.dbline 3012
;  	if ((mix_channelsB_Ldata & 0x02) != 0)
	lds R2,_mix_channelsB_Ldata
	sbrs R2,1
	rjmp L1002
	.dbline 3013
; 	   volume1L = mix_gainB[0];
	lds R2,_mix_gainB
	sts _volume1L,R2
	xjmp L1003
L1002:
	.dbline 3015
; 	else
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
L1003:
	.dbline 3017
; 	
; 	if ((mix_channelsB_Ldata & 0x04) != 0)
	lds R2,_mix_channelsB_Ldata
	sbrs R2,2
	rjmp L1004
	.dbline 3018
; 	   volume2L = mix_gainB[1];
	lds R2,_mix_gainB+1
	sts _volume2L,R2
	xjmp L1005
L1004:
	.dbline 3020
; 	else
; 	   volume2L = 0;
	clr R2
	sts _volume2L,R2
L1005:
	.dbline 3022
; 	
; 	if ((mix_channelsB_Ldata & 0x10) != 0)
	lds R2,_mix_channelsB_Ldata
	sbrs R2,4
	rjmp L1007
	.dbline 3023
; 	   volume3L = mix_gainB[2];
	lds R2,_mix_gainB+2
	sts _volume3L,R2
	xjmp L1008
L1007:
	.dbline 3025
; 	else
; 	   volume3L = 0;
	clr R2
	sts _volume3L,R2
L1008:
	.dbline 3027
; 	   
; 	if ((mix_channelsB_Ldata & 0x40) != 0)
	lds R2,_mix_channelsB_Ldata
	sbrs R2,6
	rjmp L1010
	.dbline 3028
; 	   volume4L = mix_gainB[3];
	lds R2,_mix_gainB+3
	sts _volume4L,R2
	xjmp L1011
L1010:
	.dbline 3030
; 	else
; 	   volume4L = 0;
	clr R2
	sts _volume4L,R2
L1011:
	.dbline 3032
; 	   
; 	if ((mix_channelsB_Ldata & 0x01) != 0)
	lds R2,_mix_channelsB_Ldata
	sbrs R2,0
	rjmp L1013
	.dbline 3033
; 	   volume5L = mix_gainB[4];
	lds R2,_mix_gainB+4
	sts _volume5L,R2
	xjmp L1014
L1013:
	.dbline 3035
; 	else
; 	   volume5L = 0;
	clr R2
	sts _volume5L,R2
L1014:
	.dbline 3037
; 	   
; 	if ((mix_channelsB_Ldata & 0x08) != 0)
	lds R2,_mix_channelsB_Ldata
	sbrs R2,3
	rjmp L1016
	.dbline 3038
; 	   volume6L = mix_gainB[5];
	lds R2,_mix_gainB+5
	sts _volume6L,R2
	xjmp L1017
L1016:
	.dbline 3040
; 	else
; 	   volume6L = 0;
	clr R2
	sts _volume6L,R2
L1017:
	.dbline 3042
; 	   
; 	if ((mix_channelsB_Ldata & 0x20) != 0)
	lds R2,_mix_channelsB_Ldata
	sbrs R2,5
	rjmp L1019
	.dbline 3043
; 	   volume7L = mix_gainB[6];
	lds R2,_mix_gainB+6
	sts _volume7L,R2
	xjmp L1020
L1019:
	.dbline 3045
; 	else
; 	   volume7L = 0;
	clr R2
	sts _volume7L,R2
L1020:
	.dbline 3047
; 	   
; 	if ((mix_channelsB_Ldata & 0x80) != 0)
	lds R2,_mix_channelsB_Ldata
	sbrs R2,7
	rjmp L1022
	.dbline 3048
; 	   volume8L = mix_gainB[7];
	lds R2,_mix_gainB+7
	sts _volume8L,R2
	xjmp L1023
L1022:
	.dbline 3050
; 	else
; 	   volume8L = 0;
	clr R2
	sts _volume8L,R2
L1023:
	.dbline 3052
; 	
; 	volume9L = 0;
	clr R2
	sts _volume9L,R2
	.dbline 3053
; 	volume10L = 0;
	sts _volume10L,R2
	.dbline 3055
; 	
; 	if ((mix_channelsB_Rdata & 0x02) != 0)
	lds R2,_mix_channelsB_Rdata
	sbrs R2,1
	rjmp L1025
	.dbline 3056
; 	   volume1R = mix_gainB_R[0];
	lds R2,_mix_gainB_R
	sts _volume1R,R2
	xjmp L1026
L1025:
	.dbline 3058
; 	else
; 	   volume1R = 0;
	clr R2
	sts _volume1R,R2
L1026:
	.dbline 3060
; 	
; 	if ((mix_channelsB_Rdata & 0x04) != 0)
	lds R2,_mix_channelsB_Rdata
	sbrs R2,2
	rjmp L1027
	.dbline 3061
; 	   volume2R = mix_gainB_R[1];
	lds R2,_mix_gainB_R+1
	sts _volume2R,R2
	xjmp L1028
L1027:
	.dbline 3063
; 	else
; 	   volume2R = 0;
	clr R2
	sts _volume2R,R2
L1028:
	.dbline 3065
; 	
; 	if ((mix_channelsB_Rdata & 0x10) != 0)
	lds R2,_mix_channelsB_Rdata
	sbrs R2,4
	rjmp L1030
	.dbline 3066
; 	   volume3R = mix_gainB_R[2];
	lds R2,_mix_gainB_R+2
	sts _volume3R,R2
	xjmp L1031
L1030:
	.dbline 3068
; 	else
; 	   volume3R = 0;
	clr R2
	sts _volume3R,R2
L1031:
	.dbline 3070
; 	   
; 	if ((mix_channelsB_Rdata & 0x40) != 0)
	lds R2,_mix_channelsB_Rdata
	sbrs R2,6
	rjmp L1033
	.dbline 3071
; 	   volume4R = mix_gainB_R[3];
	lds R2,_mix_gainB_R+3
	sts _volume4R,R2
	xjmp L1034
L1033:
	.dbline 3073
; 	else
; 	   volume4R = 0;
	clr R2
	sts _volume4R,R2
L1034:
	.dbline 3075
; 	   
; 	if ((mix_channelsB_Rdata & 0x01) != 0)
	lds R2,_mix_channelsB_Rdata
	sbrs R2,0
	rjmp L1036
	.dbline 3076
; 	   volume5R = mix_gainB_R[4];
	lds R2,_mix_gainB_R+4
	sts _volume5R,R2
	xjmp L1037
L1036:
	.dbline 3078
; 	else
; 	   volume5R = 0;
	clr R2
	sts _volume5R,R2
L1037:
	.dbline 3080
; 	   
; 	if ((mix_channelsB_Rdata & 0x08) != 0)
	lds R2,_mix_channelsB_Rdata
	sbrs R2,3
	rjmp L1039
	.dbline 3081
; 	   volume6R = mix_gainB_R[5];
	lds R2,_mix_gainB_R+5
	sts _volume6R,R2
	xjmp L1040
L1039:
	.dbline 3083
; 	else
; 	   volume6R = 0;
	clr R2
	sts _volume6R,R2
L1040:
	.dbline 3085
; 	   
; 	if ((mix_channelsB_Rdata & 0x20) != 0)
	lds R2,_mix_channelsB_Rdata
	sbrs R2,5
	rjmp L1042
	.dbline 3086
; 	   volume7R = mix_gainB_R[6];
	lds R2,_mix_gainB_R+6
	sts _volume7R,R2
	xjmp L1043
L1042:
	.dbline 3088
; 	else
; 	   volume7R = 0;
	clr R2
	sts _volume7R,R2
L1043:
	.dbline 3090
; 	   
; 	if ((mix_channelsB_Rdata & 0x80) != 0)
	lds R2,_mix_channelsB_Rdata
	sbrs R2,7
	rjmp L1045
	.dbline 3091
; 	   volume8R = mix_gainB_R[7];
	lds R2,_mix_gainB_R+7
	sts _volume8R,R2
	xjmp L1046
L1045:
	.dbline 3093
; 	else
; 	   volume8R = 0;
	clr R2
	sts _volume8R,R2
L1046:
	.dbline 3095
; 	
; 	volume9R = 0;
	clr R2
	sts _volume9R,R2
	.dbline 3096
; 	volume10R = 0;
	sts _volume10R,R2
	.dbline 3097
; 	}
	xjmp L941
L1000:
	.dbline 3098
;   else if (audio_monitor == chC){
	lds R24,_audio_monitor
	cpi R24,67
	breq X29
	xjmp L1048
X29:
	.dbline 3098
	.dbline 3099
;  	if ((mix_channelsC_Ldata & 0x02) != 0)
	lds R2,_mix_channelsC_Ldata
	sbrs R2,1
	rjmp L1050
	.dbline 3100
; 	   volume1L = mix_gainC[0];
	lds R2,_mix_gainC
	sts _volume1L,R2
	xjmp L1051
L1050:
	.dbline 3102
; 	else
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
L1051:
	.dbline 3104
; 	
; 	if ((mix_channelsC_Ldata & 0x04) != 0)
	lds R2,_mix_channelsC_Ldata
	sbrs R2,2
	rjmp L1052
	.dbline 3105
; 	   volume2L = mix_gainC[1];
	lds R2,_mix_gainC+1
	sts _volume2L,R2
	xjmp L1053
L1052:
	.dbline 3107
; 	else
; 	   volume2L = 0;
	clr R2
	sts _volume2L,R2
L1053:
	.dbline 3109
; 	
; 	if ((mix_channelsC_Ldata & 0x10) != 0)
	lds R2,_mix_channelsC_Ldata
	sbrs R2,4
	rjmp L1055
	.dbline 3110
; 	   volume3L = mix_gainC[2];
	lds R2,_mix_gainC+2
	sts _volume3L,R2
	xjmp L1056
L1055:
	.dbline 3112
; 	else
; 	   volume3L = 0;
	clr R2
	sts _volume3L,R2
L1056:
	.dbline 3114
; 	   
; 	if ((mix_channelsC_Ldata & 0x40) != 0)
	lds R2,_mix_channelsC_Ldata
	sbrs R2,6
	rjmp L1058
	.dbline 3115
; 	   volume4L = mix_gainC[3];
	lds R2,_mix_gainC+3
	sts _volume4L,R2
	xjmp L1059
L1058:
	.dbline 3117
; 	else
; 	   volume4L = 0;
	clr R2
	sts _volume4L,R2
L1059:
	.dbline 3119
; 	   
; 	if ((mix_channelsC_Ldata & 0x01) != 0)
	lds R2,_mix_channelsC_Ldata
	sbrs R2,0
	rjmp L1061
	.dbline 3120
; 	   volume5L = mix_gainC[4];
	lds R2,_mix_gainC+4
	sts _volume5L,R2
	xjmp L1062
L1061:
	.dbline 3122
; 	else
; 	   volume5L = 0;
	clr R2
	sts _volume5L,R2
L1062:
	.dbline 3124
; 	   
; 	if ((mix_channelsC_Ldata & 0x08) != 0)
	lds R2,_mix_channelsC_Ldata
	sbrs R2,3
	rjmp L1064
	.dbline 3125
; 	   volume6L = mix_gainC[5];
	lds R2,_mix_gainC+5
	sts _volume6L,R2
	xjmp L1065
L1064:
	.dbline 3127
; 	else
; 	   volume6L = 0;
	clr R2
	sts _volume6L,R2
L1065:
	.dbline 3129
; 	   
; 	if ((mix_channelsC_Ldata & 0x20) != 0)
	lds R2,_mix_channelsC_Ldata
	sbrs R2,5
	rjmp L1067
	.dbline 3130
; 	   volume7L = mix_gainC[6];
	lds R2,_mix_gainC+6
	sts _volume7L,R2
	xjmp L1068
L1067:
	.dbline 3132
; 	else
; 	   volume7L = 0;
	clr R2
	sts _volume7L,R2
L1068:
	.dbline 3134
; 	   
; 	if ((mix_channelsC_Ldata & 0x80) != 0)
	lds R2,_mix_channelsC_Ldata
	sbrs R2,7
	rjmp L1070
	.dbline 3135
; 	   volume8L = mix_gainC[7];
	lds R2,_mix_gainC+7
	sts _volume8L,R2
	xjmp L1071
L1070:
	.dbline 3137
; 	else
; 	   volume8L = 0;
	clr R2
	sts _volume8L,R2
L1071:
	.dbline 3139
; 	
; 	volume9L = 0;
	clr R2
	sts _volume9L,R2
	.dbline 3140
; 	volume10L = 0;
	sts _volume10L,R2
	.dbline 3142
; 	
; 	if ((mix_channelsC_Rdata & 0x02) != 0)
	lds R2,_mix_channelsC_Rdata
	sbrs R2,1
	rjmp L1073
	.dbline 3143
; 	   volume1R = mix_gainC_R[0];
	lds R2,_mix_gainC_R
	sts _volume1R,R2
	xjmp L1074
L1073:
	.dbline 3145
; 	else
; 	   volume1R = 0;
	clr R2
	sts _volume1R,R2
L1074:
	.dbline 3147
; 	
; 	if ((mix_channelsC_Rdata & 0x04) != 0)
	lds R2,_mix_channelsC_Rdata
	sbrs R2,2
	rjmp L1075
	.dbline 3148
; 	   volume2R = mix_gainC_R[1];
	lds R2,_mix_gainC_R+1
	sts _volume2R,R2
	xjmp L1076
L1075:
	.dbline 3150
; 	else
; 	   volume2R = 0;
	clr R2
	sts _volume2R,R2
L1076:
	.dbline 3152
; 	
; 	if ((mix_channelsC_Rdata & 0x10) != 0)
	lds R2,_mix_channelsC_Rdata
	sbrs R2,4
	rjmp L1078
	.dbline 3153
; 	   volume3R = mix_gainC_R[2];
	lds R2,_mix_gainC_R+2
	sts _volume3R,R2
	xjmp L1079
L1078:
	.dbline 3155
; 	else
; 	   volume3R = 0;
	clr R2
	sts _volume3R,R2
L1079:
	.dbline 3157
; 	   
; 	if ((mix_channelsC_Rdata & 0x40) != 0)
	lds R2,_mix_channelsC_Rdata
	sbrs R2,6
	rjmp L1081
	.dbline 3158
; 	   volume4R = mix_gainC_R[3];
	lds R2,_mix_gainC_R+3
	sts _volume4R,R2
	xjmp L1082
L1081:
	.dbline 3160
; 	else
; 	   volume4R = 0;
	clr R2
	sts _volume4R,R2
L1082:
	.dbline 3162
; 	   
; 	if ((mix_channelsC_Rdata & 0x01) != 0)
	lds R2,_mix_channelsC_Rdata
	sbrs R2,0
	rjmp L1084
	.dbline 3163
; 	   volume5R = mix_gainC_R[4];
	lds R2,_mix_gainC_R+4
	sts _volume5R,R2
	xjmp L1085
L1084:
	.dbline 3165
; 	else
; 	   volume5R = 0;
	clr R2
	sts _volume5R,R2
L1085:
	.dbline 3167
; 	   
; 	if ((mix_channelsC_Rdata & 0x08) != 0)
	lds R2,_mix_channelsC_Rdata
	sbrs R2,3
	rjmp L1087
	.dbline 3168
; 	   volume6R = mix_gainC_R[5];
	lds R2,_mix_gainC_R+5
	sts _volume6R,R2
	xjmp L1088
L1087:
	.dbline 3170
; 	else
; 	   volume6R = 0;
	clr R2
	sts _volume6R,R2
L1088:
	.dbline 3172
; 	   
; 	if ((mix_channelsC_Rdata & 0x20) != 0)
	lds R2,_mix_channelsC_Rdata
	sbrs R2,5
	rjmp L1090
	.dbline 3173
; 	   volume7R = mix_gainC_R[6];
	lds R2,_mix_gainC_R+6
	sts _volume7R,R2
	xjmp L1091
L1090:
	.dbline 3175
; 	else
; 	   volume7R = 0;
	clr R2
	sts _volume7R,R2
L1091:
	.dbline 3177
; 	   
; 	if ((mix_channelsC_Rdata & 0x80) != 0)
	lds R2,_mix_channelsC_Rdata
	sbrs R2,7
	rjmp L1093
	.dbline 3178
; 	   volume8R = mix_gainC_R[7];
	lds R2,_mix_gainC_R+7
	sts _volume8R,R2
	xjmp L1094
L1093:
	.dbline 3180
; 	else
; 	   volume8R = 0;
	clr R2
	sts _volume8R,R2
L1094:
	.dbline 3182
; 	
; 	volume9R = 0;
	clr R2
	sts _volume9R,R2
	.dbline 3183
; 	volume10R = 0;
	sts _volume10R,R2
	.dbline 3184
; 	}
	xjmp L941
L1048:
	.dbline 3185
;   else if (audio_monitor == chD){
	lds R24,_audio_monitor
	cpi R24,68
	breq X30
	xjmp L941
X30:
	.dbline 3185
	.dbline 3186
;  	if ((mix_channelsD_Ldata & 0x02) != 0)
	lds R2,_mix_channelsD_Ldata
	sbrs R2,1
	rjmp L1098
	.dbline 3187
; 	   volume1L = mix_gainD[0];
	lds R2,_mix_gainD
	sts _volume1L,R2
	xjmp L1099
L1098:
	.dbline 3189
; 	else
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
L1099:
	.dbline 3191
; 	
; 	if ((mix_channelsD_Ldata & 0x04) != 0)
	lds R2,_mix_channelsD_Ldata
	sbrs R2,2
	rjmp L1100
	.dbline 3192
; 	   volume2L = mix_gainD[1];
	lds R2,_mix_gainD+1
	sts _volume2L,R2
	xjmp L1101
L1100:
	.dbline 3194
; 	else
; 	   volume2L = 0;
	clr R2
	sts _volume2L,R2
L1101:
	.dbline 3196
; 	
; 	if ((mix_channelsD_Ldata & 0x10) != 0)
	lds R2,_mix_channelsD_Ldata
	sbrs R2,4
	rjmp L1103
	.dbline 3197
; 	   volume3L = mix_gainD[2];
	lds R2,_mix_gainD+2
	sts _volume3L,R2
	xjmp L1104
L1103:
	.dbline 3199
; 	else
; 	   volume3L = 0;
	clr R2
	sts _volume3L,R2
L1104:
	.dbline 3201
; 	   
; 	if ((mix_channelsD_Ldata & 0x40) != 0)
	lds R2,_mix_channelsD_Ldata
	sbrs R2,6
	rjmp L1106
	.dbline 3202
; 	   volume4L = mix_gainD[3];
	lds R2,_mix_gainD+3
	sts _volume4L,R2
	xjmp L1107
L1106:
	.dbline 3204
; 	else
; 	   volume4L = 0;
	clr R2
	sts _volume4L,R2
L1107:
	.dbline 3206
; 	   
; 	if ((mix_channelsD_Ldata & 0x01) != 0)
	lds R2,_mix_channelsD_Ldata
	sbrs R2,0
	rjmp L1109
	.dbline 3207
; 	   volume5L = mix_gainD[4];
	lds R2,_mix_gainD+4
	sts _volume5L,R2
	xjmp L1110
L1109:
	.dbline 3209
; 	else
; 	   volume5L = 0;
	clr R2
	sts _volume5L,R2
L1110:
	.dbline 3211
; 	   
; 	if ((mix_channelsD_Ldata & 0x08) != 0)
	lds R2,_mix_channelsD_Ldata
	sbrs R2,3
	rjmp L1112
	.dbline 3212
; 	   volume6L = mix_gainD[5];
	lds R2,_mix_gainD+5
	sts _volume6L,R2
	xjmp L1113
L1112:
	.dbline 3214
; 	else
; 	   volume6L = 0;
	clr R2
	sts _volume6L,R2
L1113:
	.dbline 3216
; 	   
; 	if ((mix_channelsD_Ldata & 0x20) != 0)
	lds R2,_mix_channelsD_Ldata
	sbrs R2,5
	rjmp L1115
	.dbline 3217
; 	   volume7L = mix_gainD[6];
	lds R2,_mix_gainD+6
	sts _volume7L,R2
	xjmp L1116
L1115:
	.dbline 3219
; 	else
; 	   volume7L = 0;
	clr R2
	sts _volume7L,R2
L1116:
	.dbline 3221
; 	   
; 	if ((mix_channelsD_Ldata & 0x80) != 0)
	lds R2,_mix_channelsD_Ldata
	sbrs R2,7
	rjmp L1118
	.dbline 3222
; 	   volume8L = mix_gainD[7];
	lds R2,_mix_gainD+7
	sts _volume8L,R2
	xjmp L1119
L1118:
	.dbline 3224
; 	else
; 	   volume8L = 0;
	clr R2
	sts _volume8L,R2
L1119:
	.dbline 3226
; 	
; 	volume9L = 0;
	clr R2
	sts _volume9L,R2
	.dbline 3227
; 	volume10L = 0;
	sts _volume10L,R2
	.dbline 3229
; 	
; 	if ((mix_channelsD_Rdata & 0x02) != 0)
	lds R2,_mix_channelsD_Rdata
	sbrs R2,1
	rjmp L1121
	.dbline 3230
; 	   volume1R = mix_gainD_R[0];
	lds R2,_mix_gainD_R
	sts _volume1R,R2
	xjmp L1122
L1121:
	.dbline 3232
; 	else
; 	   volume1R = 0;
	clr R2
	sts _volume1R,R2
L1122:
	.dbline 3234
; 	
; 	if ((mix_channelsD_Rdata & 0x04) != 0)
	lds R2,_mix_channelsD_Rdata
	sbrs R2,2
	rjmp L1123
	.dbline 3235
; 	   volume2R = mix_gainD_R[1];
	lds R2,_mix_gainD_R+1
	sts _volume2R,R2
	xjmp L1124
L1123:
	.dbline 3237
; 	else
; 	   volume2R = 0;
	clr R2
	sts _volume2R,R2
L1124:
	.dbline 3239
; 	
; 	if ((mix_channelsD_Rdata & 0x10) != 0)
	lds R2,_mix_channelsD_Rdata
	sbrs R2,4
	rjmp L1126
	.dbline 3240
; 	   volume3R = mix_gainD_R[2];
	lds R2,_mix_gainD_R+2
	sts _volume3R,R2
	xjmp L1127
L1126:
	.dbline 3242
; 	else
; 	   volume3R = 0;
	clr R2
	sts _volume3R,R2
L1127:
	.dbline 3244
; 	   
; 	if ((mix_channelsD_Rdata & 0x40) != 0)
	lds R2,_mix_channelsD_Rdata
	sbrs R2,6
	rjmp L1129
	.dbline 3245
; 	   volume4R = mix_gainD_R[3];
	lds R2,_mix_gainD_R+3
	sts _volume4R,R2
	xjmp L1130
L1129:
	.dbline 3247
; 	else
; 	   volume4R = 0;
	clr R2
	sts _volume4R,R2
L1130:
	.dbline 3249
; 	   
; 	if ((mix_channelsD_Rdata & 0x01) != 0)
	lds R2,_mix_channelsD_Rdata
	sbrs R2,0
	rjmp L1132
	.dbline 3250
; 	   volume5R = mix_gainD_R[4];
	lds R2,_mix_gainD_R+4
	sts _volume5R,R2
	xjmp L1133
L1132:
	.dbline 3252
; 	else
; 	   volume5R = 0;
	clr R2
	sts _volume5R,R2
L1133:
	.dbline 3254
; 	   
; 	if ((mix_channelsD_Rdata & 0x08) != 0)
	lds R2,_mix_channelsD_Rdata
	sbrs R2,3
	rjmp L1135
	.dbline 3255
; 	   volume6R = mix_gainD_R[5];
	lds R2,_mix_gainD_R+5
	sts _volume6R,R2
	xjmp L1136
L1135:
	.dbline 3257
; 	else
; 	   volume6R = 0;
	clr R2
	sts _volume6R,R2
L1136:
	.dbline 3259
; 	   
; 	if ((mix_channelsD_Rdata & 0x20) != 0)
	lds R2,_mix_channelsD_Rdata
	sbrs R2,5
	rjmp L1138
	.dbline 3260
; 	   volume7R = mix_gainD_R[6];
	lds R2,_mix_gainD_R+6
	sts _volume7R,R2
	xjmp L1139
L1138:
	.dbline 3262
; 	else
; 	   volume7R = 0;
	clr R2
	sts _volume7R,R2
L1139:
	.dbline 3264
; 	   
; 	if ((mix_channelsD_Rdata & 0x80) != 0)
	lds R2,_mix_channelsD_Rdata
	sbrs R2,7
	rjmp L1141
	.dbline 3265
; 	   volume8R = mix_gainD_R[7];
	lds R2,_mix_gainD_R+7
	sts _volume8R,R2
	xjmp L1142
L1141:
	.dbline 3267
; 	else
; 	   volume8R = 0;
	clr R2
	sts _volume8R,R2
L1142:
	.dbline 3269
; 	
; 	volume9R = 0;
	clr R2
	sts _volume9R,R2
	.dbline 3270
; 	volume10R = 0;
	sts _volume10R,R2
	.dbline 3271
; 	}
	.dbline 3272
;    }
	xjmp L941
L940:
	.dbline 3274
;    
;  else{
	.dbline 3275
;    mode2volume = volume_level;
	lds R2,_volume_level
	sts _mode2volume,R2
	.dbline 3277
;    
;    if (audio_monitor == 0){		 //LoRo
	lds R2,_audio_monitor
	tst R2
	breq X31
	xjmp L1144
X31:
	.dbline 3277
	.dbline 3278
;  	if ((mode == MODE4) && (input != NO4)){
	lds R24,_mode
	cpi R24,4
	breq X32
	xjmp L1146
X32:
	lds R24,_input
	cpi R24,52
	brne X33
	xjmp L1146
X33:
	.dbline 3278
	.dbline 3279
; 	   mode_select = MODE4;
	ldi R24,4
	sts _mode_select,R24
	.dbline 3280
; 	   mode2volume = volume_level;
	lds R2,_volume_level
	sts _mode2volume,R2
	.dbline 3281
; 	   if ((mix_channelsA_Ldata & 0x02) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,1
	rjmp L1148
	.dbline 3282
; 	   	  volume1L = mix_gainA[0];
	lds R2,_mix_gainA
	sts _volume1L,R2
	xjmp L1149
L1148:
	.dbline 3284
; 	   else
; 	   	  volume1L = 0;
	clr R2
	sts _volume1L,R2
L1149:
	.dbline 3286
; 	
; 	   if ((mix_channelsA_Ldata & 0x04) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,2
	rjmp L1150
	.dbline 3287
; 	   	  volume2L = mix_gainA[1];
	lds R2,_mix_gainA+1
	sts _volume2L,R2
	xjmp L1151
L1150:
	.dbline 3289
; 	   else
; 	   	  volume2L = 0;
	clr R2
	sts _volume2L,R2
L1151:
	.dbline 3291
; 	
; 	   if ((mix_channelsA_Ldata & 0x10) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,4
	rjmp L1153
	.dbline 3292
; 	   	  volume3L = mix_gainA[2];
	lds R2,_mix_gainA+2
	sts _volume3L,R2
	xjmp L1154
L1153:
	.dbline 3294
; 	   else
; 	   	  volume3L = 0;
	clr R2
	sts _volume3L,R2
L1154:
	.dbline 3296
; 	   
; 	   if ((mix_channelsA_Ldata & 0x40) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,6
	rjmp L1156
	.dbline 3297
; 	   	  volume4L = mix_gainA[3];
	lds R2,_mix_gainA+3
	sts _volume4L,R2
	xjmp L1157
L1156:
	.dbline 3299
; 	   else
; 	   	  volume4L = 0;
	clr R2
	sts _volume4L,R2
L1157:
	.dbline 3301
; 	   
; 	   if ((mix_channelsA_Ldata & 0x01) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,0
	rjmp L1159
	.dbline 3302
; 	   	  volume5L = mix_gainA[4];
	lds R2,_mix_gainA+4
	sts _volume5L,R2
	xjmp L1160
L1159:
	.dbline 3304
; 	   else
; 	   	  volume5L = 0;
	clr R2
	sts _volume5L,R2
L1160:
	.dbline 3306
; 	   
; 	   if ((mix_channelsA_Ldata & 0x08) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,3
	rjmp L1162
	.dbline 3307
; 	   	  volume6L = mix_gainA[5];
	lds R2,_mix_gainA+5
	sts _volume6L,R2
	xjmp L1163
L1162:
	.dbline 3309
; 	   else
; 	      volume6L = 0;
	clr R2
	sts _volume6L,R2
L1163:
	.dbline 3311
; 	   
; 	   if ((mix_channelsA_Ldata & 0x20) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,5
	rjmp L1165
	.dbline 3312
; 	   	  volume7L = mix_gainA[6];
	lds R2,_mix_gainA+6
	sts _volume7L,R2
	xjmp L1166
L1165:
	.dbline 3314
; 	   else
; 	   	  volume7L = 0;
	clr R2
	sts _volume7L,R2
L1166:
	.dbline 3316
; 	   
; 	   if ((mix_channelsA_Ldata & 0x80) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,7
	rjmp L1168
	.dbline 3317
; 	   	  volume8L = mix_gainA[7];
	lds R2,_mix_gainA+7
	sts _volume8L,R2
	xjmp L1169
L1168:
	.dbline 3319
; 	   else
; 	   	  volume8L = 0;
	clr R2
	sts _volume8L,R2
L1169:
	.dbline 3321
; 	   
; 	   volume9L = 0;
	clr R2
	sts _volume9L,R2
	.dbline 3322
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3324
; 	
; 	   if ((mix_channelsA_Rdata & 0x02) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,1
	rjmp L1171
	.dbline 3325
; 	   	  volume1R = mix_gainA_R[0];
	lds R2,_mix_gainA_R
	sts _volume1R,R2
	xjmp L1172
L1171:
	.dbline 3327
; 	   else
; 	   	  volume1R = 0;
	clr R2
	sts _volume1R,R2
L1172:
	.dbline 3329
; 	
; 	   if ((mix_channelsA_Rdata & 0x04) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,2
	rjmp L1173
	.dbline 3330
; 	   	  volume2R = mix_gainA_R[1];
	lds R2,_mix_gainA_R+1
	sts _volume2R,R2
	xjmp L1174
L1173:
	.dbline 3332
; 	   else
; 	   	  volume2R = 0;
	clr R2
	sts _volume2R,R2
L1174:
	.dbline 3334
; 	
; 	   if ((mix_channelsA_Rdata & 0x10) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,4
	rjmp L1176
	.dbline 3335
; 	   	  volume3R = mix_gainA_R[2];
	lds R2,_mix_gainA_R+2
	sts _volume3R,R2
	xjmp L1177
L1176:
	.dbline 3337
; 	   else
; 	   	  volume3R = 0;
	clr R2
	sts _volume3R,R2
L1177:
	.dbline 3339
; 	   
; 	   if ((mix_channelsA_Rdata & 0x40) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,6
	rjmp L1179
	.dbline 3340
; 	   	  volume4R = mix_gainA_R[3];
	lds R2,_mix_gainA_R+3
	sts _volume4R,R2
	xjmp L1180
L1179:
	.dbline 3342
; 	   else
; 	   	  volume4R = 0;
	clr R2
	sts _volume4R,R2
L1180:
	.dbline 3344
; 	   
; 	   if ((mix_channelsA_Rdata & 0x01) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,0
	rjmp L1182
	.dbline 3345
; 	   	  volume5R = mix_gainA_R[4];
	lds R2,_mix_gainA_R+4
	sts _volume5R,R2
	xjmp L1183
L1182:
	.dbline 3347
; 	   else
; 	   	  volume5R = 0;
	clr R2
	sts _volume5R,R2
L1183:
	.dbline 3349
; 	   
; 	   if ((mix_channelsA_Rdata & 0x08) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,3
	rjmp L1185
	.dbline 3350
; 	   	  volume6R = mix_gainA_R[5];
	lds R2,_mix_gainA_R+5
	sts _volume6R,R2
	xjmp L1186
L1185:
	.dbline 3352
; 	   else
; 	   	  volume6R = 0;
	clr R2
	sts _volume6R,R2
L1186:
	.dbline 3354
; 	   
; 	   if ((mix_channelsA_Rdata & 0x20) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,5
	rjmp L1188
	.dbline 3355
; 	   	  volume7R = mix_gainA_R[6];
	lds R2,_mix_gainA_R+6
	sts _volume7R,R2
	xjmp L1189
L1188:
	.dbline 3357
; 	   else
; 	   	  volume7R = 0;
	clr R2
	sts _volume7R,R2
L1189:
	.dbline 3359
; 	   
; 	   if ((mix_channelsA_Rdata & 0x80) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,7
	rjmp L1191
	.dbline 3360
; 	   	  volume8R = mix_gainA_R[7];
	lds R2,_mix_gainA_R+7
	sts _volume8R,R2
	xjmp L1192
L1191:
	.dbline 3362
; 	   else
; 	   	  volume8R = 0;
	clr R2
	sts _volume8R,R2
L1192:
	.dbline 3364
; 	   
; 	   volume9R = 0;
	clr R2
	sts _volume9R,R2
	.dbline 3365
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3367
; 	   
; 	   monitor_individual_channels = NO;
	sts _monitor_individual_channels,R2
	.dbline 3368
; 	   }
	xjmp L1145
L1146:
	.dbline 3370
; 	
; 	else if ((mode == MODE4) && (input == NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1194
	lds R24,_input
	cpi R24,52
	brne L1194
	.dbline 3370
	.dbline 3371
; 	   mode_select = MODE4;
	ldi R24,4
	sts _mode_select,R24
	.dbline 3372
; 	   mode2volume = volume_level;
	lds R2,_volume_level
	sts _mode2volume,R2
	.dbline 3374
; 	   
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3375
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3376
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3377
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3378
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3379
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3380
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3381
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3382
; 	   volume9L = volume_level;
	lds R2,_volume_level
	sts _volume9L,R2
	.dbline 3383
; 	   volume10L = 0;
	clr R2
	sts _volume10L,R2
	.dbline 3385
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3386
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3387
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3388
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3389
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3390
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3391
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3392
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3393
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3394
; 	   volume10R = volume_level;
	lds R2,_volume_level
	sts _volume10R,R2
	.dbline 3396
; 	
; 	   monitor_individual_channels = NO;
	clr R2
	sts _monitor_individual_channels,R2
	.dbline 3397
; 	   }
	xjmp L1145
L1194:
	.dbline 3399
; 	
; 	else if ((mode == MODE5) && (input_type < SET2_ANALOG) && (input == NO1)){
	lds R24,_mode
	cpi R24,5
	brne L1196
	lds R24,_input_type
	cpi R24,15
	brsh L1196
	lds R24,_input
	cpi R24,49
	brne L1196
	.dbline 3399
	.dbline 3400
; 	   mode2volume = volume_level;
	lds R2,_volume_level
	sts _mode2volume,R2
	.dbline 3402
; 	   
; 	   volume1L = volume_level;
	sts _volume1L,R2
	.dbline 3403
; 	   volume2L = 0;
	clr R2
	sts _volume2L,R2
	.dbline 3404
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3405
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3406
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3407
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3408
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3409
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3410
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3411
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3413
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3414
; 	   volume2R = volume_level;
	lds R2,_volume_level
	sts _volume2R,R2
	.dbline 3415
; 	   volume3R = 0;
	clr R2
	sts _volume3R,R2
	.dbline 3416
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3417
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3418
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3419
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3420
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3421
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3422
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3424
; 	
; 	   monitor_individual_channels = NO;
	sts _monitor_individual_channels,R2
	.dbline 3425
; 	   }
	xjmp L1145
L1196:
	.dbline 3427
; 	
; 	else if ((mode == MODE5) && (input_type < SET2_ANALOG) && (input == NO2)){
	lds R24,_mode
	cpi R24,5
	brne L1198
	lds R24,_input_type
	cpi R24,15
	brsh L1198
	lds R24,_input
	cpi R24,50
	brne L1198
	.dbline 3427
	.dbline 3428
; 	   mode2volume = volume_level;
	lds R2,_volume_level
	sts _mode2volume,R2
	.dbline 3430
; 	   
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3431
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3432
; 	   volume3L = volume_level;
	lds R2,_volume_level
	sts _volume3L,R2
	.dbline 3433
; 	   volume4L = 0;
	clr R2
	sts _volume4L,R2
	.dbline 3434
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3435
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3436
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3437
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3438
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3439
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3441
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3442
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3443
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3444
; 	   volume4R = volume_level;
	lds R2,_volume_level
	sts _volume4R,R2
	.dbline 3445
; 	   volume5R = 0;
	clr R2
	sts _volume5R,R2
	.dbline 3446
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3447
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3448
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3449
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3450
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3452
; 	
; 	   monitor_individual_channels = NO;
	sts _monitor_individual_channels,R2
	.dbline 3453
; 	   }
	xjmp L1145
L1198:
	.dbline 3455
; 	
; 	else if ((mode == MODE5) && (input_type < SET2_ANALOG) && (input == NO3)){
	lds R24,_mode
	cpi R24,5
	brne L1200
	lds R24,_input_type
	cpi R24,15
	brsh L1200
	lds R24,_input
	cpi R24,51
	brne L1200
	.dbline 3455
	.dbline 3456
; 	   mode2volume = volume_level;
	lds R2,_volume_level
	sts _mode2volume,R2
	.dbline 3458
; 	   
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3459
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3460
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3461
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3462
; 	   volume5L = volume_level;
	lds R2,_volume_level
	sts _volume5L,R2
	.dbline 3463
; 	   volume6L = 0;
	clr R2
	sts _volume6L,R2
	.dbline 3464
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3465
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3466
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3467
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3469
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3470
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3471
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3472
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3473
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3474
; 	   volume6R = volume_level;
	lds R2,_volume_level
	sts _volume6R,R2
	.dbline 3475
; 	   volume7R = 0;
	clr R2
	sts _volume7R,R2
	.dbline 3476
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3477
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3478
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3480
; 	
; 	   monitor_individual_channels = NO;
	sts _monitor_individual_channels,R2
	.dbline 3481
; 	   }
	xjmp L1145
L1200:
	.dbline 3483
; 	
; 	else if ((mode == MODE5) && (input_type < SET2_ANALOG) && (input == NO4)){
	lds R24,_mode
	cpi R24,5
	brne L1202
	lds R24,_input_type
	cpi R24,15
	brsh L1202
	lds R24,_input
	cpi R24,52
	brne L1202
	.dbline 3483
	.dbline 3484
; 	   mode2volume = volume_level;
	lds R2,_volume_level
	sts _mode2volume,R2
	.dbline 3486
; 	   
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3487
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3488
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3489
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3490
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3491
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3492
; 	   volume7L = volume_level;
	lds R2,_volume_level
	sts _volume7L,R2
	.dbline 3493
; 	   volume8L = 0;
	clr R2
	sts _volume8L,R2
	.dbline 3494
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3495
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3497
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3498
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3499
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3500
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3501
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3502
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3503
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3504
; 	   volume8R = volume_level;
	lds R2,_volume_level
	sts _volume8R,R2
	.dbline 3505
; 	   volume9R = 0;
	clr R2
	sts _volume9R,R2
	.dbline 3506
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3508
; 	
; 	   monitor_individual_channels = NO;
	sts _monitor_individual_channels,R2
	.dbline 3509
; 	   }
	xjmp L1145
L1202:
	.dbline 3511
; 	
; 	else if (mode == MODE6){
	lds R24,_mode
	cpi R24,6
	brne L1204
	.dbline 3511
	.dbline 3512
; 	   volume1L = volume_level;
	lds R2,_volume_level
	sts _volume1L,R2
	.dbline 3513
; 	   volume2L = 0;
	clr R2
	sts _volume2L,R2
	.dbline 3514
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3515
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3516
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3517
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3518
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3519
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3520
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3521
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3523
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3524
; 	   volume2R = volume_level;
	lds R2,_volume_level
	sts _volume2R,R2
	.dbline 3525
; 	   volume3R = 0;
	clr R2
	sts _volume3R,R2
	.dbline 3526
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3527
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3528
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3529
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3530
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3531
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3532
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3534
; 	
; 	   monitor_individual_channels = NO;
	sts _monitor_individual_channels,R2
	.dbline 3535
; 	   }
	xjmp L1145
L1204:
	.dbline 3538
; 	
; 	   
; 	else{
	.dbline 3539
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3540
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3541
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3542
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3543
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3544
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3545
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3546
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3547
; 	   volume9L = volume_level;
	lds R2,_volume_level
	sts _volume9L,R2
	.dbline 3548
; 	   volume10L = 0;
	clr R2
	sts _volume10L,R2
	.dbline 3550
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3551
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3552
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3553
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3554
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3555
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3556
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3557
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3558
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3559
; 	   volume10R = volume_level;
	lds R2,_volume_level
	sts _volume10R,R2
	.dbline 3561
; 	
; 	   monitor_individual_channels = NO;
	clr R2
	sts _monitor_individual_channels,R2
	.dbline 3562
; 	   }
	.dbline 3563
; 	}
	xjmp L1145
L1144:
	.dbline 3565
; 	
;   else if (audio_monitor == chA){
	lds R24,_audio_monitor
	cpi R24,65
	breq X34
	xjmp L1206
X34:
	.dbline 3565
	.dbline 3566
;   	if ((mode == MODE1) || (mode == MODE4) || (mode == MODE5) || (mode == MODE6))
	lds R24,_mode
	cpi R24,1
	breq L1212
	cpi R24,4
	breq L1212
	cpi R24,5
	breq L1212
	cpi R24,6
	brne L1208
L1212:
	.dbline 3567
; 	   monitor_individual_channels = YES;  // MONITOR INDIVIDUAL CHANNELS FROM PRESETS 
	ldi R24,1
	sts _monitor_individual_channels,R24
L1208:
	.dbline 3570
; 	   							   	 	   // THROUGH MONITOR OUTS. TURN OFF AES OUTS
; 										   
;  	if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	breq X35
	xjmp L1213
X35:
	.dbline 3570
	.dbline 3571
; 	   if ((mode == MODE4) && (input != NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1215
	lds R24,_input
	cpi R24,52
	breq L1215
	.dbline 3571
	.dbline 3572
; 	   	  if ((mix_channelsA_Ldata & 0x02) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,1
	rjmp L1217
	.dbline 3573
; 	   	  	 volume1L = mix_gainA[0];
	lds R2,_mix_gainA
	sts _volume1L,R2
	xjmp L1218
L1217:
	.dbline 3575
; 	   	  else
; 	   	  	 volume1L = 0;
	clr R2
	sts _volume1L,R2
L1218:
	.dbline 3577
; 	
; 	   	  if ((mix_channelsA_Rdata & 0x04) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,2
	rjmp L1219
	.dbline 3578
; 	   	     volume2R = mix_gainA_R[1];
	lds R2,_mix_gainA_R+1
	sts _volume2R,R2
	xjmp L1216
L1219:
	.dbline 3580
; 	      else
; 	   	  	 volume2R = 0;
	clr R2
	sts _volume2R,R2
	.dbline 3581
; 		  }
	xjmp L1216
L1215:
	.dbline 3583
; 	   
; 	   else if ((mode == MODE4) && (input == NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1222
	lds R24,_input
	cpi R24,52
	brne L1222
	.dbline 3583
	.dbline 3584
; 	   	  volume1L = ext_volume_level;
	lds R2,_ext_volume_level
	sts _volume1L,R2
	.dbline 3585
; 	   	  volume2R = ext_volume_level;
	sts _volume2R,R2
	.dbline 3586
; 	      }
	xjmp L1223
L1222:
	.dbline 3588
; 		  
; 	   else{
	.dbline 3589
; 	   	  volume1L = volume_level;
	lds R2,_volume_level
	sts _volume1L,R2
	.dbline 3590
; 	   	  volume2R = volume_level;
	sts _volume2R,R2
	.dbline 3591
; 	      }
L1223:
L1216:
	.dbline 3593
; 	   
; 	   volume2L = 0;
	clr R2
	sts _volume2L,R2
	.dbline 3594
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3595
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3596
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3597
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3598
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3599
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3600
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3601
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3603
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3604
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3605
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3606
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3607
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3608
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3609
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3610
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3611
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3612
; 	   }
	xjmp L1207
L1213:
	.dbline 3614
; 	
; 	else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X36
	xjmp L1224
X36:
	.dbline 3614
	.dbline 3615
; 	   if ((mode == MODE4) && (input != NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1226
	lds R24,_input
	cpi R24,52
	breq L1226
	.dbline 3615
	.dbline 3616
; 	   	  if ((mix_channelsA_Ldata & 0x02) != 0){
	lds R2,_mix_channelsA_Ldata
	sbrs R2,1
	rjmp L1228
	.dbline 3616
	.dbline 3617
; 	   	  	 volume1L = mix_gainA[0];
	lds R2,_mix_gainA
	sts _volume1L,R2
	.dbline 3618
; 			 volume1R = mix_gainA[0];
	sts _volume1R,R2
	.dbline 3619
; 			 }
	xjmp L1229
L1228:
	.dbline 3620
; 	   	  else{
	.dbline 3621
; 	   	  	 volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3622
; 			 volume1R = 0;
	sts _volume1R,R2
	.dbline 3623
; 			 }
L1229:
	.dbline 3625
; 			 
; 	   	  if ((mix_channelsA_Rdata & 0x04) != 0){
	lds R2,_mix_channelsA_Rdata
	sbrs R2,2
	rjmp L1230
	.dbline 3625
	.dbline 3626
; 	   	     volume2R = mix_gainA_R[1];
	lds R2,_mix_gainA_R+1
	sts _volume2R,R2
	.dbline 3627
; 			 volume2L = mix_gainA_R[1];
	sts _volume2L,R2
	.dbline 3628
; 			 }
	xjmp L1227
L1230:
	.dbline 3629
; 	      else{
	.dbline 3630
; 	   	  	 volume2R = 0;
	clr R2
	sts _volume2R,R2
	.dbline 3631
; 			 volume2L = 0;
	sts _volume2L,R2
	.dbline 3632
; 			 }
	.dbline 3633
; 		  }
	xjmp L1227
L1226:
	.dbline 3635
; 	   
; 	   else if ((mode == MODE4) && (input == NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1234
	lds R24,_input
	cpi R24,52
	brne L1234
	.dbline 3635
	.dbline 3636
; 	   	  if (ext_volume_level < 6){
	lds R24,_ext_volume_level
	cpi R24,6
	brsh L1236
	.dbline 3636
	.dbline 3637
; 	   	  	 volume1L = ext_volume_level;
	mov R2,R24
	sts _volume1L,R2
	.dbline 3638
; 	   	  	 volume2L = ext_volume_level;
	sts _volume2L,R2
	.dbline 3639
; 		  	 }
	xjmp L1237
L1236:
	.dbline 3640
; 	   	  else{
	.dbline 3641
; 	   	  	 volume1L = ext_volume_level - 6;
	lds R24,_ext_volume_level
	subi R24,6
	sts _volume1L,R24
	.dbline 3642
; 	   	  	 volume2L = ext_volume_level - 6;
	lds R24,_ext_volume_level
	subi R24,6
	sts _volume2L,R24
	.dbline 3643
; 		  	 }
L1237:
	.dbline 3645
; 	      
; 		  if (ext_volume_level < 6){
	lds R24,_ext_volume_level
	cpi R24,6
	brsh L1238
	.dbline 3645
	.dbline 3646
; 	   	  	 volume1R = ext_volume_level;
	mov R2,R24
	sts _volume1R,R2
	.dbline 3647
; 	   	  	 volume2R = ext_volume_level;
	sts _volume2R,R2
	.dbline 3648
; 		  	 }
	xjmp L1235
L1238:
	.dbline 3650
; 	   
; 	      else{
	.dbline 3651
; 	   	  	 volume1R = ext_volume_level - 6;
	lds R24,_ext_volume_level
	subi R24,6
	sts _volume1R,R24
	.dbline 3652
; 	   	  	 volume2R = ext_volume_level - 6;
	lds R24,_ext_volume_level
	subi R24,6
	sts _volume2R,R24
	.dbline 3653
; 		  	 }
	.dbline 3654
; 		  }
	xjmp L1235
L1234:
	.dbline 3656
; 		
; 	   else{
	.dbline 3657
; 	   	  if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L1240
	.dbline 3657
	.dbline 3658
; 	   	  	 volume1L = volume_level;
	mov R2,R24
	sts _volume1L,R2
	.dbline 3659
; 	   	  	 volume2L = volume_level;
	sts _volume2L,R2
	.dbline 3660
; 		  	 }
	xjmp L1241
L1240:
	.dbline 3661
; 	   	  else{
	.dbline 3662
; 	   	  	 volume1L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume1L,R24
	.dbline 3663
; 	   	  	 volume2L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume2L,R24
	.dbline 3664
; 		  	 }
L1241:
	.dbline 3666
; 	      
; 		  if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L1242
	.dbline 3666
	.dbline 3667
; 	   	  	 volume1R = volume_level;
	mov R2,R24
	sts _volume1R,R2
	.dbline 3668
; 	   	  	 volume2R = volume_level;
	sts _volume2R,R2
	.dbline 3669
; 		  	 }
	xjmp L1243
L1242:
	.dbline 3671
; 	   
; 	      else{
	.dbline 3672
; 	   	  	 volume1R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume1R,R24
	.dbline 3673
; 	   	  	 volume2R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume2R,R24
	.dbline 3674
; 		  	 }
L1243:
	.dbline 3675
; 		}
L1235:
L1227:
	.dbline 3677
; 		  
; 	   volume3L = 0;
	clr R2
	sts _volume3L,R2
	.dbline 3678
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3679
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3680
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3681
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3682
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3683
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3684
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3686
; 	     
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3687
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3688
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3689
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3690
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3691
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3692
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3693
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3694
; 	   }
	xjmp L1207
L1224:
	.dbline 3696
; 	
; 	else if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	breq X37
	xjmp L1244
X37:
	.dbline 3696
	.dbline 3697
; 	   if ((mode == MODE4) && (input != NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1246
	lds R24,_input
	cpi R24,52
	breq L1246
	.dbline 3697
	.dbline 3698
; 	   	  if ((mix_channelsA_Ldata & 0x02) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,1
	rjmp L1248
	.dbline 3699
; 	   	  	 volume1L = mix_gainA[0];
	lds R2,_mix_gainA
	sts _volume1L,R2
	xjmp L1249
L1248:
	.dbline 3701
; 	   	  else
; 	   	  	 volume1L = 0;
	clr R2
	sts _volume1L,R2
L1249:
	.dbline 3703
; 	
; 	   	  if ((mix_channelsA_Rdata & 0x04) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,2
	rjmp L1250
	.dbline 3704
; 	   	  	 volume1R = mix_gainA_R[1];
	lds R2,_mix_gainA_R+1
	sts _volume1R,R2
	xjmp L1247
L1250:
	.dbline 3706
; 	      else
; 	   	  	 volume1R = 0;
	clr R2
	sts _volume1R,R2
	.dbline 3707
; 	   }
	xjmp L1247
L1246:
	.dbline 3709
; 	   
; 	   else if ((mode == MODE4) && (input == NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1253
	lds R24,_input
	cpi R24,52
	brne L1253
	.dbline 3709
	.dbline 3710
; 	     volume1L = ext_volume_level;
	lds R2,_ext_volume_level
	sts _volume1L,R2
	.dbline 3711
; 	   	 volume1R = ext_volume_level;
	sts _volume1R,R2
	.dbline 3712
; 	   	 }
	xjmp L1254
L1253:
	.dbline 3713
; 	   else{
	.dbline 3714
; 	     volume1L = volume_level;
	lds R2,_volume_level
	sts _volume1L,R2
	.dbline 3715
; 	   	 volume1R = volume_level;
	sts _volume1R,R2
	.dbline 3716
; 	   	 }
L1254:
L1247:
	.dbline 3718
; 		 
; 	   volume2L = 0;
	clr R2
	sts _volume2L,R2
	.dbline 3719
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3720
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3721
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3722
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3723
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3724
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3725
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3726
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3728
; 	
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3729
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3730
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3731
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3732
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3733
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3734
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3735
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3736
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3737
; 	   }
	xjmp L1207
L1244:
	.dbline 3738
; 	else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	breq X38
	xjmp L1207
X38:
	.dbline 3738
	.dbline 3739
; 	   if ((mode == MODE4) && (input != NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1257
	lds R24,_input
	cpi R24,52
	breq L1257
	.dbline 3739
	.dbline 3740
; 	   	  if ((mix_channelsA_Ldata & 0x02) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,1
	rjmp L1259
	.dbline 3741
; 	   	  	 volume2L = mix_gainA[0];
	lds R2,_mix_gainA
	sts _volume2L,R2
	xjmp L1260
L1259:
	.dbline 3743
; 	   	  else
; 	   	  	 volume2L = 0;
	clr R2
	sts _volume2L,R2
L1260:
	.dbline 3745
; 	
; 	   	  if ((mix_channelsA_Rdata & 0x04) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,2
	rjmp L1261
	.dbline 3746
; 	   	  	 volume2R = mix_gainA_R[1];
	lds R2,_mix_gainA_R+1
	sts _volume2R,R2
	xjmp L1258
L1261:
	.dbline 3748
; 	      else
; 	   	  	 volume2R = 0;
	clr R2
	sts _volume2R,R2
	.dbline 3749
; 		}
	xjmp L1258
L1257:
	.dbline 3751
; 	   
; 	   else if ((mode == MODE4) && (input == NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1264
	lds R24,_input
	cpi R24,52
	brne L1264
	.dbline 3751
	.dbline 3752
; 	      volume2L = ext_volume_level;
	lds R2,_ext_volume_level
	sts _volume2L,R2
	.dbline 3753
; 	      volume2R = ext_volume_level;
	sts _volume2R,R2
	.dbline 3754
; 	      }
	xjmp L1265
L1264:
	.dbline 3755
; 	   else{
	.dbline 3756
; 	   	  volume2L = volume_level;
	lds R2,_volume_level
	sts _volume2L,R2
	.dbline 3757
; 	      volume2R = volume_level;
	sts _volume2R,R2
	.dbline 3758
; 	      }
L1265:
L1258:
	.dbline 3760
; 	   
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3761
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3762
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3763
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3764
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3765
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3766
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3767
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3768
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3770
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3771
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3772
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3773
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3774
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3775
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3776
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3777
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3778
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3779
; 	   }
	.dbline 3780
; 	 }
	xjmp L1207
L1206:
	.dbline 3782
; 	
;   else if (audio_monitor == chB){
	lds R24,_audio_monitor
	cpi R24,66
	breq X39
	xjmp L1266
X39:
	.dbline 3782
	.dbline 3783
;  	if ((mode == MODE1) || (mode == MODE4) || (mode == MODE5) || (mode == MODE6))
	lds R24,_mode
	cpi R24,1
	breq L1272
	cpi R24,4
	breq L1272
	cpi R24,5
	breq L1272
	cpi R24,6
	brne L1268
L1272:
	.dbline 3784
; 	   monitor_individual_channels = YES;  // MONITOR INDIVIDUAL CHANNELS FROM PRESETS 
	ldi R24,1
	sts _monitor_individual_channels,R24
L1268:
	.dbline 3787
; 	   							   	 	   // THROUGH MONITOR OUTS. TURN OFF AES OUTS
; 	
; 	if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	breq X40
	xjmp L1273
X40:
	.dbline 3787
	.dbline 3788
; 	   if ((mode == MODE4) && (input != NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1275
	lds R24,_input
	cpi R24,52
	breq L1275
	.dbline 3788
	.dbline 3789
; 	   	  if ((mix_channelsA_Ldata & 0x10) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,4
	rjmp L1277
	.dbline 3790
; 	   	  	 volume3L = mix_gainA[2];
	lds R2,_mix_gainA+2
	sts _volume3L,R2
	xjmp L1278
L1277:
	.dbline 3792
; 	   	  else
; 	   	  	 volume3L = 0;
	clr R2
	sts _volume3L,R2
L1278:
	.dbline 3794
; 	
; 	   	  if ((mix_channelsA_Rdata & 0x40) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,6
	rjmp L1280
	.dbline 3795
; 	   	     volume4R = mix_gainA_R[3];
	lds R2,_mix_gainA_R+3
	sts _volume4R,R2
	xjmp L1276
L1280:
	.dbline 3797
; 	      else
; 	   	  	 volume4R = 0;
	clr R2
	sts _volume4R,R2
	.dbline 3798
; 		  }
	xjmp L1276
L1275:
	.dbline 3799
; 	   else if ((mode == MODE4) && (input == NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1283
	lds R24,_input
	cpi R24,52
	brne L1283
	.dbline 3799
	.dbline 3800
; 	     volume3L = ext_volume_level;
	lds R2,_ext_volume_level
	sts _volume3L,R2
	.dbline 3801
; 	     volume4R = ext_volume_level;
	sts _volume4R,R2
	.dbline 3802
; 	     }
	xjmp L1284
L1283:
	.dbline 3803
; 	   else{
	.dbline 3804
; 	     volume3L = volume_level;
	lds R2,_volume_level
	sts _volume3L,R2
	.dbline 3805
; 	     volume4R = volume_level;
	sts _volume4R,R2
	.dbline 3806
; 	     }
L1284:
L1276:
	.dbline 3808
; 		 
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3809
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3810
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3811
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3812
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3813
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3814
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3815
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3816
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3818
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3819
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3820
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3821
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3822
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3823
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3824
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3825
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3826
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3827
; 	   }
	xjmp L1267
L1273:
	.dbline 3828
; 	else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X41
	xjmp L1285
X41:
	.dbline 3828
	.dbline 3829
; 	   if ((mode == MODE4) && (input != NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1287
	lds R24,_input
	cpi R24,52
	breq L1287
	.dbline 3829
	.dbline 3830
; 	   	  if ((mix_channelsA_Ldata & 0x10) != 0){
	lds R2,_mix_channelsA_Ldata
	sbrs R2,4
	rjmp L1289
	.dbline 3830
	.dbline 3831
; 	   	  	 volume3L = mix_gainA[2];
	lds R2,_mix_gainA+2
	sts _volume3L,R2
	.dbline 3832
; 			 volume3R = mix_gainA[2];
	sts _volume3R,R2
	.dbline 3833
; 			 }
	xjmp L1290
L1289:
	.dbline 3834
; 	   	  else{
	.dbline 3835
; 	   	  	 volume3L = 0;
	clr R2
	sts _volume3L,R2
	.dbline 3836
; 			 volume3R = 0;
	sts _volume3R,R2
	.dbline 3837
; 			 }
L1290:
	.dbline 3839
; 			 
; 	   	  if ((mix_channelsA_Rdata & 0x40) != 0){
	lds R2,_mix_channelsA_Rdata
	sbrs R2,6
	rjmp L1293
	.dbline 3839
	.dbline 3840
; 	   	     volume4R = mix_gainA_R[3];
	lds R2,_mix_gainA_R+3
	sts _volume4R,R2
	.dbline 3841
; 			 volume4L = mix_gainA_R[3];
	sts _volume4L,R2
	.dbline 3842
; 			 }
	xjmp L1288
L1293:
	.dbline 3843
; 	      else{
	.dbline 3844
; 	   	  	 volume4R = 0;
	clr R2
	sts _volume4R,R2
	.dbline 3845
; 			 volume4L = 0;
	sts _volume4L,R2
	.dbline 3846
; 			 }
	.dbline 3847
; 		  }
	xjmp L1288
L1287:
	.dbline 3849
; 	   
; 	   else if ((mode == MODE4) && (input == NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1297
	lds R24,_input
	cpi R24,52
	brne L1297
	.dbline 3849
	.dbline 3850
; 	     if (ext_volume_level < 6){
	lds R24,_ext_volume_level
	cpi R24,6
	brsh L1299
	.dbline 3850
	.dbline 3851
; 	   	  	volume3L = ext_volume_level;
	mov R2,R24
	sts _volume3L,R2
	.dbline 3852
; 	   	  	volume4L = ext_volume_level;
	sts _volume4L,R2
	.dbline 3853
; 		  	}
	xjmp L1300
L1299:
	.dbline 3854
; 	     else{
	.dbline 3855
; 	   	  	volume3L = ext_volume_level - 6;
	lds R24,_ext_volume_level
	subi R24,6
	sts _volume3L,R24
	.dbline 3856
; 	   	  	volume4L = ext_volume_level - 6;
	lds R24,_ext_volume_level
	subi R24,6
	sts _volume4L,R24
	.dbline 3857
; 		  	}       
L1300:
	.dbline 3858
; 	     if (ext_volume_level < 6){
	lds R24,_ext_volume_level
	cpi R24,6
	brsh L1301
	.dbline 3858
	.dbline 3859
; 	   	    volume3R = ext_volume_level;
	mov R2,R24
	sts _volume3R,R2
	.dbline 3860
; 	   	  	volume4R = ext_volume_level;
	sts _volume4R,R2
	.dbline 3861
; 		  	}
	xjmp L1298
L1301:
	.dbline 3862
; 	     else{
	.dbline 3863
; 	   	    volume3R = ext_volume_level - 6;
	lds R24,_ext_volume_level
	subi R24,6
	sts _volume3R,R24
	.dbline 3864
; 	   	  	volume4R = ext_volume_level - 6;
	lds R24,_ext_volume_level
	subi R24,6
	sts _volume4R,R24
	.dbline 3865
; 		  	}
	.dbline 3866
; 	     }
	xjmp L1298
L1297:
	.dbline 3867
; 	   else{
	.dbline 3868
; 	     if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L1303
	.dbline 3868
	.dbline 3869
; 	   	  volume3L = volume_level;
	mov R2,R24
	sts _volume3L,R2
	.dbline 3870
; 	   	  volume4L = volume_level;
	sts _volume4L,R2
	.dbline 3871
; 		  }
	xjmp L1304
L1303:
	.dbline 3872
; 	   else{
	.dbline 3873
; 	   	  volume3L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume3L,R24
	.dbline 3874
; 	   	  volume4L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume4L,R24
	.dbline 3875
; 		  }       
L1304:
	.dbline 3876
; 	   if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L1305
	.dbline 3876
	.dbline 3877
; 	   	  volume3R = volume_level;
	mov R2,R24
	sts _volume3R,R2
	.dbline 3878
; 	   	  volume4R = volume_level;
	sts _volume4R,R2
	.dbline 3879
; 		  }
	xjmp L1306
L1305:
	.dbline 3880
; 	   else{
	.dbline 3881
; 	   	  volume3R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume3R,R24
	.dbline 3882
; 	   	  volume4R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume4R,R24
	.dbline 3883
; 		  }
L1306:
	.dbline 3884
; 	   }
L1298:
L1288:
	.dbline 3886
; 	   
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3887
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3888
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3889
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3890
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3891
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3892
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3893
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3895
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3896
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3897
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3898
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3899
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3900
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3901
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3902
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3903
; 	   }
	xjmp L1267
L1285:
	.dbline 3904
; 	else if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	breq X42
	xjmp L1307
X42:
	.dbline 3904
	.dbline 3905
; 	   if ((mode == MODE4) && (input != NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1309
	lds R24,_input
	cpi R24,52
	breq L1309
	.dbline 3905
	.dbline 3906
; 	   	  if ((mix_channelsA_Ldata & 0x10) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,4
	rjmp L1311
	.dbline 3907
; 	   	  	 volume3L = mix_gainA[2];
	lds R2,_mix_gainA+2
	sts _volume3L,R2
	xjmp L1312
L1311:
	.dbline 3909
; 	   	  else
; 	   	  	 volume3L = 0;
	clr R2
	sts _volume3L,R2
L1312:
	.dbline 3911
; 	
; 	   	  if ((mix_channelsA_Rdata & 0x40) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,6
	rjmp L1314
	.dbline 3912
; 	   	  	 volume3R = mix_gainA_R[3];
	lds R2,_mix_gainA_R+3
	sts _volume3R,R2
	xjmp L1310
L1314:
	.dbline 3914
; 	      else
; 	   	  	 volume3R = 0;
	clr R2
	sts _volume3R,R2
	.dbline 3915
; 	   }
	xjmp L1310
L1309:
	.dbline 3916
; 	   else if ((mode == MODE4) && (input == NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1317
	lds R24,_input
	cpi R24,52
	brne L1317
	.dbline 3916
	.dbline 3917
; 	     volume3L = ext_volume_level;
	lds R2,_ext_volume_level
	sts _volume3L,R2
	.dbline 3918
; 	     volume3R = ext_volume_level;
	sts _volume3R,R2
	.dbline 3919
; 	     }
	xjmp L1318
L1317:
	.dbline 3920
; 	   else{
	.dbline 3921
; 	     volume3L = volume_level;
	lds R2,_volume_level
	sts _volume3L,R2
	.dbline 3922
; 	     volume3R = volume_level;
	sts _volume3R,R2
	.dbline 3923
; 	     }
L1318:
L1310:
	.dbline 3925
; 		 
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3926
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3927
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 3928
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3929
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3930
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3931
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3932
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3933
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3935
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3936
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3937
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 3938
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3939
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3940
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3941
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3942
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3943
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3944
; 	   }
	xjmp L1267
L1307:
	.dbline 3945
; 	else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	breq X43
	xjmp L1267
X43:
	.dbline 3945
	.dbline 3946
; 	   if ((mode == MODE4) && (input != NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1321
	lds R24,_input
	cpi R24,52
	breq L1321
	.dbline 3946
	.dbline 3947
; 	   	  if ((mix_channelsA_Ldata & 0x10) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,4
	rjmp L1323
	.dbline 3948
; 	   	  	 volume4L = mix_gainA[2];
	lds R2,_mix_gainA+2
	sts _volume4L,R2
	xjmp L1324
L1323:
	.dbline 3950
; 	   	  else
; 	   	  	 volume4L = 0;
	clr R2
	sts _volume4L,R2
L1324:
	.dbline 3952
; 	
; 	   	  if ((mix_channelsA_Rdata & 0x40) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,6
	rjmp L1326
	.dbline 3953
; 	   	  	 volume4R = mix_gainA_R[3];
	lds R2,_mix_gainA_R+3
	sts _volume4R,R2
	xjmp L1322
L1326:
	.dbline 3955
; 	      else
; 	   	  	 volume4R = 0;
	clr R2
	sts _volume4R,R2
	.dbline 3956
; 		}
	xjmp L1322
L1321:
	.dbline 3957
; 		else if ((mode == MODE4) && (input == NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1329
	lds R24,_input
	cpi R24,52
	brne L1329
	.dbline 3957
	.dbline 3958
; 	      volume4L = ext_volume_level;
	lds R2,_ext_volume_level
	sts _volume4L,R2
	.dbline 3959
; 	      volume4R = ext_volume_level;
	sts _volume4R,R2
	.dbline 3960
; 	      }
	xjmp L1330
L1329:
	.dbline 3961
; 		else{
	.dbline 3962
; 		  volume4L = volume_level;
	lds R2,_volume_level
	sts _volume4L,R2
	.dbline 3963
; 	      volume4R = volume_level;
	sts _volume4R,R2
	.dbline 3964
; 	      }
L1330:
L1322:
	.dbline 3966
; 		  
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 3967
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 3968
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 3969
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 3970
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 3971
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 3972
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 3973
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 3974
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 3976
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 3977
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 3978
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 3979
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 3980
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 3981
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 3982
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 3983
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 3984
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 3985
; 	   }
	.dbline 3986
; 	}
	xjmp L1267
L1266:
	.dbline 3987
;   else if (audio_monitor == chC){
	lds R24,_audio_monitor
	cpi R24,67
	breq X44
	xjmp L1331
X44:
	.dbline 3987
	.dbline 3988
;  	if ((mode == MODE1) || (mode == MODE4) || (mode == MODE5) || (mode == MODE6))
	lds R24,_mode
	cpi R24,1
	breq L1337
	cpi R24,4
	breq L1337
	cpi R24,5
	breq L1337
	cpi R24,6
	brne L1333
L1337:
	.dbline 3989
; 	   monitor_individual_channels = YES;  // MONITOR INDIVIDUAL CHANNELS FROM PRESETS 
	ldi R24,1
	sts _monitor_individual_channels,R24
L1333:
	.dbline 3992
; 	   							   	 	   // THROUGH MONITOR OUTS. TURN OFF AES OUTS
; 	
; 	if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	breq X45
	xjmp L1338
X45:
	.dbline 3992
	.dbline 3993
; 	   if ((mode == MODE4) && (input != NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1340
	lds R24,_input
	cpi R24,52
	breq L1340
	.dbline 3993
	.dbline 3994
; 	   	  if ((mix_channelsA_Ldata & 0x01) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,0
	rjmp L1342
	.dbline 3995
; 	   	  	 volume5L = mix_gainA[4];
	lds R2,_mix_gainA+4
	sts _volume5L,R2
	xjmp L1343
L1342:
	.dbline 3997
; 	   	  else
; 	   	  	 volume5L = 0;
	clr R2
	sts _volume5L,R2
L1343:
	.dbline 3999
; 	
; 	   	  if ((mix_channelsA_Rdata & 0x08) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,3
	rjmp L1345
	.dbline 4000
; 	   	     volume6R = mix_gainA_R[5];
	lds R2,_mix_gainA_R+5
	sts _volume6R,R2
	xjmp L1341
L1345:
	.dbline 4002
; 	      else
; 	   	  	 volume6R = 0;
	clr R2
	sts _volume6R,R2
	.dbline 4003
; 		  }
	xjmp L1341
L1340:
	.dbline 4004
; 	   else if ((mode == MODE4) && (input == NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1348
	lds R24,_input
	cpi R24,52
	brne L1348
	.dbline 4004
	.dbline 4005
; 	      volume5L = ext_volume_level;
	lds R2,_ext_volume_level
	sts _volume5L,R2
	.dbline 4006
; 	      volume6R = ext_volume_level;
	sts _volume6R,R2
	.dbline 4007
; 	      }
	xjmp L1349
L1348:
	.dbline 4008
; 	   else{
	.dbline 4009
; 	   	  volume5L = volume_level;
	lds R2,_volume_level
	sts _volume5L,R2
	.dbline 4010
; 	      volume6R = volume_level;
	sts _volume6R,R2
	.dbline 4011
; 	      }
L1349:
L1341:
	.dbline 4013
; 		  
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 4014
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 4015
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 4016
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 4017
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 4018
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 4019
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 4020
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 4021
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 4023
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 4024
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 4025
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 4026
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 4027
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 4028
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 4029
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 4030
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 4031
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 4032
; 	   }
	xjmp L1332
L1338:
	.dbline 4033
; 	else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X46
	xjmp L1350
X46:
	.dbline 4033
	.dbline 4034
; 	   if ((mode == MODE4) && (input != NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1352
	lds R24,_input
	cpi R24,52
	breq L1352
	.dbline 4034
	.dbline 4035
; 	   	  if ((mix_channelsA_Ldata & 0x01) != 0){
	lds R2,_mix_channelsA_Ldata
	sbrs R2,0
	rjmp L1354
	.dbline 4035
	.dbline 4036
; 	   	  	 volume5L = mix_gainA[2];
	lds R2,_mix_gainA+2
	sts _volume5L,R2
	.dbline 4037
; 			 volume6R = mix_gainA[2];
	sts _volume6R,R2
	.dbline 4038
; 			 }
	xjmp L1355
L1354:
	.dbline 4039
; 	   	  else{
	.dbline 4040
; 	   	  	 volume5L = 0;
	clr R2
	sts _volume5L,R2
	.dbline 4041
; 			 volume6R = 0;
	sts _volume6R,R2
	.dbline 4042
; 			 }
L1355:
	.dbline 4044
; 			 
; 	   	  if ((mix_channelsA_Rdata & 0x08) != 0){
	lds R2,_mix_channelsA_Rdata
	sbrs R2,3
	rjmp L1358
	.dbline 4044
	.dbline 4045
; 	   	     volume5R = mix_gainA_R[3];
	lds R2,_mix_gainA_R+3
	sts _volume5R,R2
	.dbline 4046
; 			 volume6L = mix_gainA_R[3];
	sts _volume6L,R2
	.dbline 4047
; 			 }
	xjmp L1353
L1358:
	.dbline 4048
; 	      else{
	.dbline 4049
; 	   	  	 volume5R = 0;
	clr R2
	sts _volume5R,R2
	.dbline 4050
; 			 volume6L = 0;
	sts _volume6L,R2
	.dbline 4051
; 			 }
	.dbline 4052
; 		  }
	xjmp L1353
L1352:
	.dbline 4053
; 	   else if ((mode == MODE4) && (input == NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1362
	lds R24,_input
	cpi R24,52
	brne L1362
	.dbline 4053
	.dbline 4054
; 	     if (ext_volume_level < 6){
	lds R24,_ext_volume_level
	cpi R24,6
	brsh L1364
	.dbline 4054
	.dbline 4055
; 	   	    volume5L = ext_volume_level;
	mov R2,R24
	sts _volume5L,R2
	.dbline 4056
; 	   	  	volume6L = ext_volume_level;
	sts _volume6L,R2
	.dbline 4057
; 		  	}
	xjmp L1365
L1364:
	.dbline 4058
; 	     else{
	.dbline 4059
; 	   	    volume5L = ext_volume_level - 6;
	lds R24,_ext_volume_level
	subi R24,6
	sts _volume5L,R24
	.dbline 4060
; 	   	  	volume6L = ext_volume_level - 6;
	lds R24,_ext_volume_level
	subi R24,6
	sts _volume6L,R24
	.dbline 4061
; 		  	}
L1365:
	.dbline 4062
; 	     if (ext_volume_level < 6){
	lds R24,_ext_volume_level
	cpi R24,6
	brsh L1366
	.dbline 4062
	.dbline 4063
; 	   	    volume5R = ext_volume_level;
	mov R2,R24
	sts _volume5R,R2
	.dbline 4064
; 	   	  	volume6R = ext_volume_level;
	sts _volume6R,R2
	.dbline 4065
; 		  	}
	xjmp L1363
L1366:
	.dbline 4066
; 	     else{
	.dbline 4067
; 	        volume5R = ext_volume_level - 6;
	lds R24,_ext_volume_level
	subi R24,6
	sts _volume5R,R24
	.dbline 4068
; 	   	  	volume6R = ext_volume_level - 6;
	lds R24,_ext_volume_level
	subi R24,6
	sts _volume6R,R24
	.dbline 4069
; 		    }
	.dbline 4070
; 	     }
	xjmp L1363
L1362:
	.dbline 4072
; 		 
; 	   else{
	.dbline 4073
; 	     if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L1368
	.dbline 4073
	.dbline 4074
; 	   	    volume5L = volume_level;
	mov R2,R24
	sts _volume5L,R2
	.dbline 4075
; 	   	  	volume6L = volume_level;
	sts _volume6L,R2
	.dbline 4076
; 		  	}
	xjmp L1369
L1368:
	.dbline 4077
; 	     else{
	.dbline 4078
; 	   	    volume5L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume5L,R24
	.dbline 4079
; 	   	  	volume6L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume6L,R24
	.dbline 4080
; 		  	}
L1369:
	.dbline 4081
; 	     if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L1370
	.dbline 4081
	.dbline 4082
; 	   	    volume5R = volume_level;
	mov R2,R24
	sts _volume5R,R2
	.dbline 4083
; 	   	  	volume6R = volume_level;
	sts _volume6R,R2
	.dbline 4084
; 		  	}
	xjmp L1371
L1370:
	.dbline 4085
; 	     else{
	.dbline 4086
; 	        volume5R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume5R,R24
	.dbline 4087
; 	   	  	volume6R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume6R,R24
	.dbline 4088
; 		    }
L1371:
	.dbline 4089
; 	     }
L1363:
L1353:
	.dbline 4091
; 		 
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 4092
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 4093
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 4094
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 4095
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 4096
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 4097
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 4098
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 4100
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 4101
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 4102
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 4103
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 4104
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 4105
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 4106
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 4107
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 4108
; 	   }
	xjmp L1332
L1350:
	.dbline 4109
; 	else if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	breq X47
	xjmp L1372
X47:
	.dbline 4109
	.dbline 4110
; 	   if ((mode == MODE4) && (input != NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1374
	lds R24,_input
	cpi R24,52
	breq L1374
	.dbline 4110
	.dbline 4111
; 	   	  if ((mix_channelsA_Ldata & 0x01) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,0
	rjmp L1376
	.dbline 4112
; 	   	  	 volume5L = mix_gainA[4];
	lds R2,_mix_gainA+4
	sts _volume5L,R2
	xjmp L1377
L1376:
	.dbline 4114
; 	   	  else
; 	   	  	 volume5L = 0;
	clr R2
	sts _volume5L,R2
L1377:
	.dbline 4116
; 	
; 	   	  if ((mix_channelsA_Rdata & 0x08) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,3
	rjmp L1379
	.dbline 4117
; 	   	  	 volume5R = mix_gainA_R[5];
	lds R2,_mix_gainA_R+5
	sts _volume5R,R2
	xjmp L1375
L1379:
	.dbline 4119
; 	      else
; 	   	  	 volume5R = 0;
	clr R2
	sts _volume5R,R2
	.dbline 4120
; 	   }
	xjmp L1375
L1374:
	.dbline 4121
; 	   else if ((mode == MODE4) && (input == NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1382
	lds R24,_input
	cpi R24,52
	brne L1382
	.dbline 4121
	.dbline 4122
; 	     volume5L = ext_volume_level;
	lds R2,_ext_volume_level
	sts _volume5L,R2
	.dbline 4123
; 	     volume5R = ext_volume_level;
	sts _volume5R,R2
	.dbline 4124
; 	   	 }
	xjmp L1383
L1382:
	.dbline 4125
; 	   else{
	.dbline 4126
; 	     volume5L = volume_level;
	lds R2,_volume_level
	sts _volume5L,R2
	.dbline 4127
; 	     volume5R = volume_level;
	sts _volume5R,R2
	.dbline 4128
; 	   	 }
L1383:
L1375:
	.dbline 4130
; 		 
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 4131
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 4132
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 4133
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 4134
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 4135
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 4136
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 4137
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 4138
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 4140
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 4141
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 4142
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 4143
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 4144
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 4145
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 4146
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 4147
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 4148
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 4149
; 	   }
	xjmp L1332
L1372:
	.dbline 4150
; 	else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	breq X48
	xjmp L1332
X48:
	.dbline 4150
	.dbline 4151
; 	   if ((mode == MODE4) && (input != NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1386
	lds R24,_input
	cpi R24,52
	breq L1386
	.dbline 4151
	.dbline 4152
; 	   	  if ((mix_channelsA_Ldata & 0x01) != 0)
	lds R2,_mix_channelsA_Ldata
	sbrs R2,0
	rjmp L1388
	.dbline 4153
; 	   	  	 volume6L = mix_gainA[4];
	lds R2,_mix_gainA+4
	sts _volume6L,R2
	xjmp L1389
L1388:
	.dbline 4155
; 	   	  else
; 	   	  	 volume6L = 0;
	clr R2
	sts _volume6L,R2
L1389:
	.dbline 4157
; 	
; 	   	  if ((mix_channelsA_Rdata & 0x08) != 0)
	lds R2,_mix_channelsA_Rdata
	sbrs R2,3
	rjmp L1391
	.dbline 4158
; 	   	  	 volume6R = mix_gainA_R[5];
	lds R2,_mix_gainA_R+5
	sts _volume6R,R2
	xjmp L1387
L1391:
	.dbline 4160
; 	      else
; 	   	  	 volume6R = 0;
	clr R2
	sts _volume6R,R2
	.dbline 4161
; 		}
	xjmp L1387
L1386:
	.dbline 4162
; 	   else if ((mode == MODE4) && (input == NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1394
	lds R24,_input
	cpi R24,52
	brne L1394
	.dbline 4162
	.dbline 4163
; 	     volume6L = ext_volume_level;
	lds R2,_ext_volume_level
	sts _volume6L,R2
	.dbline 4164
; 	     volume6R = ext_volume_level;
	sts _volume6R,R2
	.dbline 4165
; 	   	 }
	xjmp L1395
L1394:
	.dbline 4166
; 	   else{
	.dbline 4167
; 	     volume6L = volume_level;
	lds R2,_volume_level
	sts _volume6L,R2
	.dbline 4168
; 	     volume6R = volume_level;
	sts _volume6R,R2
	.dbline 4169
; 	   	 }
L1395:
L1387:
	.dbline 4171
; 		 
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 4172
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 4173
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 4174
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 4175
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 4176
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 4177
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 4178
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 4179
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 4181
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 4182
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 4183
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 4184
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 4185
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 4186
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 4187
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 4188
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 4189
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 4190
; 	   }
	.dbline 4191
;     }
	xjmp L1332
L1331:
	.dbline 4192
;   else if (audio_monitor == chD){
	lds R24,_audio_monitor
	cpi R24,68
	breq X49
	xjmp L1396
X49:
	.dbline 4192
	.dbline 4193
;  	if ((mode == MODE1) || (mode == MODE4) || (mode == MODE5) || (mode == MODE6))
	lds R24,_mode
	cpi R24,1
	breq L1402
	cpi R24,4
	breq L1402
	cpi R24,5
	breq L1402
	cpi R24,6
	brne L1398
L1402:
	.dbline 4194
; 	   monitor_individual_channels = YES;  // MONITOR INDIVIDUAL CHANNELS FROM PRESETS 
	ldi R24,1
	sts _monitor_individual_channels,R24
L1398:
	.dbline 4197
; 	   							   	 	   // THROUGH MONITOR OUTS. TURN OFF AES OUTS
; 	
; 	if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L1403
	.dbline 4197
	.dbline 4198
; 	   if ((mode == MODE4) && (input == NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1405
	lds R24,_input
	cpi R24,52
	brne L1405
	.dbline 4198
	.dbline 4199
; 	     volume7L = ext_volume_level;
	lds R2,_ext_volume_level
	sts _volume7L,R2
	.dbline 4200
; 	     volume8R = ext_volume_level;
	sts _volume8R,R2
	.dbline 4201
; 	     }
	xjmp L1406
L1405:
	.dbline 4202
; 	   else{
	.dbline 4203
; 	     volume7L = volume_level;
	lds R2,_volume_level
	sts _volume7L,R2
	.dbline 4204
; 	     volume8R = volume_level;
	sts _volume8R,R2
	.dbline 4205
; 	   	 }
L1406:
	.dbline 4207
; 		 
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 4208
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 4209
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 4210
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 4211
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 4212
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 4213
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 4214
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 4215
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 4217
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 4218
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 4219
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 4220
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 4221
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 4222
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 4223
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 4224
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 4225
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 4226
; 	   }
	xjmp L1404
L1403:
	.dbline 4227
; 	else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X50
	xjmp L1407
X50:
	.dbline 4227
	.dbline 4228
; 	   if ((mode == MODE4) && (input == NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1409
	lds R24,_input
	cpi R24,52
	brne L1409
	.dbline 4228
	.dbline 4229
; 	     if (ext_volume_level < 6){
	lds R24,_ext_volume_level
	cpi R24,6
	brsh L1411
	.dbline 4229
	.dbline 4230
; 	   	  	volume7L = ext_volume_level;
	mov R2,R24
	sts _volume7L,R2
	.dbline 4231
; 	   	  	volume8L = ext_volume_level;
	sts _volume8L,R2
	.dbline 4232
; 		  	}
	xjmp L1412
L1411:
	.dbline 4233
; 	     else{
	.dbline 4234
; 	   	    volume7L = ext_volume_level - 6;
	lds R24,_ext_volume_level
	subi R24,6
	sts _volume7L,R24
	.dbline 4235
; 	   	  	volume8L = ext_volume_level - 6;
	lds R24,_ext_volume_level
	subi R24,6
	sts _volume8L,R24
	.dbline 4236
; 		    }
L1412:
	.dbline 4237
; 	     if (ext_volume_level < 6){
	lds R24,_ext_volume_level
	cpi R24,6
	brsh L1413
	.dbline 4237
	.dbline 4238
; 	   	  	volume7R = ext_volume_level;
	mov R2,R24
	sts _volume7R,R2
	.dbline 4239
; 	   	  	volume8R = ext_volume_level;
	sts _volume8R,R2
	.dbline 4240
; 		  	}
	xjmp L1410
L1413:
	.dbline 4241
; 	     else{
	.dbline 4242
; 	   	  	volume7R = ext_volume_level - 6;
	lds R24,_ext_volume_level
	subi R24,6
	sts _volume7R,R24
	.dbline 4243
; 	   	  	volume8R = ext_volume_level - 6;
	lds R24,_ext_volume_level
	subi R24,6
	sts _volume8R,R24
	.dbline 4244
; 		  	}
	.dbline 4245
; 		 }
	xjmp L1410
L1409:
	.dbline 4246
; 	   else{
	.dbline 4247
; 	      if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L1415
	.dbline 4247
	.dbline 4248
; 	   	  	 volume7L = volume_level;
	mov R2,R24
	sts _volume7L,R2
	.dbline 4249
; 	   	  	 volume8L = volume_level;
	sts _volume8L,R2
	.dbline 4250
; 		  	 }
	xjmp L1416
L1415:
	.dbline 4251
; 	      else{
	.dbline 4252
; 	   	     volume7L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume7L,R24
	.dbline 4253
; 	   	  	 volume8L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume8L,R24
	.dbline 4254
; 		  	 }
L1416:
	.dbline 4255
; 	      if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L1417
	.dbline 4255
	.dbline 4256
; 	   	     volume7R = volume_level;
	mov R2,R24
	sts _volume7R,R2
	.dbline 4257
; 	   	     volume8R = volume_level;
	sts _volume8R,R2
	.dbline 4258
; 		  	 }
	xjmp L1418
L1417:
	.dbline 4259
; 	      else{
	.dbline 4260
; 	   	  	 volume7R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume7R,R24
	.dbline 4261
; 	   	  	 volume8R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume8R,R24
	.dbline 4262
; 		  	 }
L1418:
	.dbline 4263
; 		  }
L1410:
	.dbline 4265
; 	   
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 4266
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 4267
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 4268
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 4269
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 4270
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 4271
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 4272
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 4274
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 4275
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 4276
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 4277
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 4278
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 4279
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 4280
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 4281
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 4282
; 	   }
	xjmp L1408
L1407:
	.dbline 4283
; 	else if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L1419
	.dbline 4283
	.dbline 4284
; 	   if ((mode == MODE4) && (input == NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1421
	lds R24,_input
	cpi R24,52
	brne L1421
	.dbline 4284
	.dbline 4285
; 	   	  volume7L = ext_volume_level;
	lds R2,_ext_volume_level
	sts _volume7L,R2
	.dbline 4286
; 	      volume7R = ext_volume_level;
	sts _volume7R,R2
	.dbline 4287
; 	   	  }
	xjmp L1422
L1421:
	.dbline 4288
; 	  else{
	.dbline 4289
; 	      volume7L = volume_level;
	lds R2,_volume_level
	sts _volume7L,R2
	.dbline 4290
; 	      volume7R = volume_level;
	sts _volume7R,R2
	.dbline 4291
; 	   	  }
L1422:
	.dbline 4293
; 		  	  
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 4294
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 4295
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 4296
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 4297
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 4298
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 4299
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 4300
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 4301
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 4303
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 4304
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 4305
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 4306
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 4307
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 4308
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 4309
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 4310
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 4311
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 4312
; 	   }
	xjmp L1420
L1419:
	.dbline 4313
; 	else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L1423
	.dbline 4313
	.dbline 4314
; 	   if ((mode == MODE4) && (input == NO4)){
	lds R24,_mode
	cpi R24,4
	brne L1425
	lds R24,_input
	cpi R24,52
	brne L1425
	.dbline 4314
	.dbline 4315
; 	     volume8L = ext_volume_level;
	lds R2,_ext_volume_level
	sts _volume8L,R2
	.dbline 4316
; 	     volume8R = ext_volume_level;
	sts _volume8R,R2
	.dbline 4317
; 	   	 }
	xjmp L1426
L1425:
	.dbline 4318
; 	   else{
	.dbline 4319
; 	   	 volume8L = volume_level;
	lds R2,_volume_level
	sts _volume8L,R2
	.dbline 4320
; 	     volume8R = volume_level;
	sts _volume8R,R2
	.dbline 4321
; 	   	 }
L1426:
	.dbline 4323
; 		 
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 4324
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 4325
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 4326
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 4327
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 4328
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 4329
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 4330
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 4331
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 4333
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 4334
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 4335
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 4336
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 4337
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 4338
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 4339
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 4340
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 4341
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 4342
; 	   }
L1423:
L1420:
L1408:
L1404:
	.dbline 4343
; 	 }
L1396:
L1332:
L1267:
L1207:
L1145:
	.dbline 4344
;   }
L941:
	.dbline 4347
; 
;  // calibration setup
;  CALIBRATION_SETUP();
	xcall _CALIBRATION_SETUP
	.dbline 4350
;  
;  // input selector for CAT552
;  if (mode == MODE3){
	lds R24,_mode
	cpi R24,3
	brne L1427
	.dbline 4350
	.dbline 4352
;  	//if (input == NO1)				 
;  		 altera_audio_input = 0x01;
	ldi R24,1
	sts _altera_audio_input,R24
	.dbline 4359
;  	/*else if (input == NO2)
;   		 altera_audio_input = 0x02;
;  	else if (input == NO3)
;  		 altera_audio_input = 0x04;
;  	else if (input == NO4)
;  		 altera_audio_input = 0x08;*/
; 	}
	xjmp L1428
L1427:
	.dbline 4361
	lds R24,_mode
	cpi R24,1
	breq L1431
	cpi R24,5
	brne L1429
	ldi R24,14
	lds R2,_input_type
	cp R24,R2
	brsh L1429
L1431:
	.dbline 4361
;  
;  else if ((mode == MODE1) || ((mode == MODE5) && (input_type > SET1_SDI34))){
	.dbline 4362
;  	if (input == NO1)				 
	lds R24,_input
	cpi R24,49
	brne L1432
	.dbline 4363
;  	   altera_audio_input = 0x01;
	ldi R24,1
	sts _altera_audio_input,R24
	xjmp L1430
L1432:
	.dbline 4364
;  	else if (input == NO2)
	lds R24,_input
	cpi R24,50
	brne L1434
	.dbline 4365
;   	   altera_audio_input = 0x02;
	ldi R24,2
	sts _altera_audio_input,R24
	xjmp L1430
L1434:
	.dbline 4366
;  	else if (input == NO3)
	lds R24,_input
	cpi R24,51
	brne L1436
	.dbline 4367
;  	   altera_audio_input = 0x04;
	ldi R24,4
	sts _altera_audio_input,R24
	xjmp L1430
L1436:
	.dbline 4368
;  	else if (input == NO4)
	lds R24,_input
	cpi R24,52
	brne L1430
	.dbline 4369
;  	   altera_audio_input = 0x08;
	ldi R24,8
	sts _altera_audio_input,R24
	.dbline 4370
; 	}
	xjmp L1430
L1429:
	.dbline 4372
	lds R24,_mode
	cpi R24,2
	breq L1443
	cpi R24,6
	breq L1443
	cpi R24,5
	brne L1440
	lds R24,_input_type
	cpi R24,15
	brsh L1440
L1443:
	.dbline 4372
;  
;  else if ((mode == MODE2) || (mode == MODE6) || ((mode == MODE5) && (input_type < SET2_ANALOG))){
	.dbline 4373
;  	altera_audio_input = 0;
	clr R2
	sts _altera_audio_input,R2
	.dbline 4374
; 	RAW_bitstream_format = 255;
	ldi R24,255
	sts _RAW_bitstream_format,R24
	.dbline 4375
; 	}
	xjmp L1441
L1440:
	.dbline 4377
;   
;   else if (mode == MODE4){
	lds R24,_mode
	cpi R24,4
	brne L1444
	.dbline 4377
	.dbline 4378
; 	mode4_flag |= BIT2;
	lds R24,_mode4_flag
	ori R24,4
	sts _mode4_flag,R24
	.dbline 4379
; 	if (input == NO4){
	lds R24,_input
	cpi R24,52
	brne L1446
	.dbline 4379
	.dbline 4380
;  	   altera_audio_input = 0x08;
	ldi R24,8
	sts _altera_audio_input,R24
	.dbline 4381
; 	   mode4_non_input4_select &= ~BIT3;
	lds R24,_mode4_non_input4_select
	andi R24,247
	sts _mode4_non_input4_select,R24
	.dbline 4382
; 	   }
	xjmp L1447
L1446:
	.dbline 4383
; 	else{
	.dbline 4384
; 	   mode4_non_input4_select |= BIT3;
	lds R24,_mode4_non_input4_select
	ori R24,8
	sts _mode4_non_input4_select,R24
	.dbline 4385
; 	   altera_audio_input = 0;
	clr R2
	sts _altera_audio_input,R2
	.dbline 4386
; 	   RAW_bitstream_format = 255;
	ldi R24,255
	sts _RAW_bitstream_format,R24
	.dbline 4387
; 	   }
L1447:
	.dbline 4388
; 	}
L1444:
L1441:
L1430:
L1428:
	.dbline 4391
;  
;   // SRC bypass mode
;  if (mode == MODE3){
	lds R24,_mode
	cpi R24,3
	brne L1448
	.dbline 4391
	.dbline 4392
;  	bypass4 = 0;
	clr R2
	sts _bypass4,R2
	.dbline 4393
; 	bypass3 = 0;
	sts _bypass3,R2
	.dbline 4394
; 	bypass2 = 0;
	sts _bypass2,R2
	.dbline 4395
; 	bypass1 = 0x10;
	ldi R24,16
	sts _bypass1,R24
	.dbline 4396
; 	}
	xjmp L1449
L1448:
	.dbline 4398
	lds R24,_mode
	cpi R24,2
	breq L1453
	cpi R24,6
	breq L1453
	cpi R24,5
	brne L1450
	lds R24,_input_type
	cpi R24,15
	brsh L1450
L1453:
	.dbline 4398
;  
;  else if ((mode == MODE2) || (mode == MODE6) || ((mode == MODE5) && (input_type < SET2_ANALOG))){
	.dbline 4399
;  	bypass4 = 0;
	clr R2
	sts _bypass4,R2
	.dbline 4400
; 	bypass3 = 0;
	sts _bypass3,R2
	.dbline 4401
; 	bypass2 = 0;
	sts _bypass2,R2
	.dbline 4402
; 	bypass1 = 0;
	sts _bypass1,R2
	.dbline 4403
; 	}
	xjmp L1451
L1450:
	.dbline 4405
	lds R24,_mode
	cpi R24,1
	breq L1456
	cpi R24,5
	brne L1454
	ldi R24,14
	lds R2,_input_type
	cp R24,R2
	brsh L1454
L1456:
	.dbline 4405
;  
;  else if ((mode == MODE1) || ((mode == MODE5) && (input_type > SET1_SDI34))){
	.dbline 4406
;  	bypass4 = 0x80;
	ldi R24,128
	sts _bypass4,R24
	.dbline 4407
; 	bypass3 = 0x40;
	ldi R24,64
	sts _bypass3,R24
	.dbline 4408
; 	bypass2 = 0x20;
	ldi R24,32
	sts _bypass2,R24
	.dbline 4409
; 	bypass1 = 0x10;
	ldi R24,16
	sts _bypass1,R24
	.dbline 4410
; 	}
	xjmp L1455
L1454:
	.dbline 4412
;  
;  else if (mode == MODE4){
	lds R24,_mode
	cpi R24,4
	brne L1457
	.dbline 4412
	.dbline 4413
;  	bypass4 = 0x80;
	ldi R24,128
	sts _bypass4,R24
	.dbline 4414
; 	bypass3 = 0;
	clr R2
	sts _bypass3,R2
	.dbline 4415
; 	bypass2 = 0;
	sts _bypass2,R2
	.dbline 4416
; 	bypass1 = 0;
	sts _bypass1,R2
	.dbline 4417
; 	}
L1457:
L1455:
L1451:
L1449:
	.dbline 4420
; 	
;  // reference selector
;  if ((reference != INTERNAL) && (ref_lock_status == LOCKED))
	lds R2,_reference
	tst R2
	breq L1459
	lds R24,_ref_lock_status
	cpi R24,1
	brne L1459
	.dbline 4421
;     altera_reference_input = RMCK5;		// RMCK = 101
	ldi R24,4
	sts _altera_reference_input,R24
	xjmp L1460
L1459:
	.dbline 4423
;  else
;  	altera_reference_input = RMCK6;		// RMCK = 110
	ldi R24,5
	sts _altera_reference_input,R24
L1460:
	.dbline 4426
; 
; // monitor output selector, either L/R output or Speaker output
;  if (monitor_output == SPEAKER)
	lds R24,_monitor_output
	cpi R24,1
	brne L1461
	.dbline 4427
;  	monitor_select = 0x80;		// allow presets speaker selects to be routed to monitor outputs
	ldi R24,128
	sts _monitor_select,R24
	xjmp L1462
L1461:
	.dbline 4429
;  else
;  	monitor_select = 0;
	clr R2
	sts _monitor_select,R2
L1462:
	.dbline 4431
;  
;  if (mode == MODE1)
	lds R24,_mode
	cpi R24,1
	brne L1463
	.dbline 4432
;  	monitor_select = 0;			// do not allow for the speaker outputs from aes1
	clr R2
	sts _monitor_select,R2
L1463:
	.dbline 4434
; 
;  if (mode == MODE2)
	lds R24,_mode
	cpi R24,2
	brne L1465
	.dbline 4435
;  	monitor_select = 0;			// do not allow for the speaker outputs from aes1
	clr R2
	sts _monitor_select,R2
L1465:
	.dbline 4437
; 
;  if (mode == MODE4)
	lds R24,_mode
	cpi R24,4
	brne L1467
	.dbline 4438
;  	monitor_select = 0;			// do not allow for the speaker outputs from aes1
	clr R2
	sts _monitor_select,R2
L1467:
	.dbline 4440
; 
;  if (mode == MODE5)
	lds R24,_mode
	cpi R24,5
	brne L1469
	.dbline 4441
;  	monitor_select = 0;
	clr R2
	sts _monitor_select,R2
L1469:
	.dbline 4443
;  
;  if (mode == MODE6)
	lds R24,_mode
	cpi R24,6
	brne L1471
	.dbline 4444
;  	monitor_select = 0;			// do not allow for the speaker outputs from aes1
	clr R2
	sts _monitor_select,R2
L1471:
	.dbline 4449
; 		
;  // Pro Logic enabled
;  // in build 2 check if previously in pro logic if not reset 552
;  // when initially in prologic
;  if ((mode == MODE5) && (input_type > SET2_SDI34)){
	lds R24,_mode
	cpi R24,5
	brne L1473
	ldi R24,19
	lds R2,_input_type
	cp R24,R2
	brsh L1473
	.dbline 4449
	.dbline 4450
;  	  PLE = 0;
	clr R2
	sts _PLE,R2
	.dbline 4451
; 	  if (pPLEenable == YES){
	lds R24,_pPLEenable
	cpi R24,1
	brne L1475
	.dbline 4451
	.dbline 4452
; 	   	 PORTE &= ~0x04;	  // reset the DOLBY card
	cbi 0x3,2
	.dbline 4453
; 	   	 wait_us(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_us
	.dbline 4454
; 	   	 PORTE |= 0x04;
	sbi 0x3,2
	.dbline 4455
; 	   	 }
L1475:
	.dbline 4456
; 	  pPLEenable = NO;
	clr R2
	sts _pPLEenable,R2
	.dbline 4458
; 
; 	  monitor_select = 0;			// do not allow for the speaker outputs from aes1
	sts _monitor_select,R2
	.dbline 4459
; 	  }
	xjmp L1474
L1473:
	.dbline 4461
; 
;  else if (PLEenable == YES){  //disable Pro Logic
	lds R24,_PLEenable
	cpi R24,1
	brne L1477
	.dbline 4461
	.dbline 4462
;  	PLE = 0x08;
	ldi R24,8
	sts _PLE,R24
	.dbline 4463
; 	pPLEenable = YES;
	ldi R24,1
	sts _pPLEenable,R24
	.dbline 4464
; 	}
	xjmp L1478
L1477:
	.dbline 4465
;  else{		   	 	 	  //enabled Pro Logic
	.dbline 4466
;  	PLE = 0;
	clr R2
	sts _PLE,R2
	.dbline 4467
; 	if (pPLEenable == YES){
	lds R24,_pPLEenable
	cpi R24,1
	brne L1479
	.dbline 4467
	.dbline 4468
; 	   PORTE &= ~0x04;	  // reset the DOLBY card
	cbi 0x3,2
	.dbline 4469
; 	   wait_us(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_us
	.dbline 4470
; 	   PORTE |= 0x04;
	sbi 0x3,2
	.dbline 4471
; 	   }
L1479:
	.dbline 4473
; 	
;     monitor_select = 0;			// do not allow for the speaker outputs from aes1
	clr R2
	sts _monitor_select,R2
	.dbline 4475
; 	
; 	pPLEenable = NO;
	sts _pPLEenable,R2
	.dbline 4476
; 	}
L1478:
L1474:
	.dbline 4483
;  
;  // Speaker on or off (in build 2 now becomes monitoring ON/OFF)
;  //if (speaker == OFF)
;  	//speakerON = 0;
;  //else
;  	//speakerON = 0x10;
;  if (monitor == OFF)
	lds R2,_monitor
	tst R2
	brne L1481
	.dbline 4484
;  	monitorON = 0;
	clr R2
	sts _monitorON,R2
	xjmp L1482
L1481:
	.dbline 4486
;  else
;  	monitorON = 0x10;
	ldi R24,16
	sts _monitorON,R24
L1482:
	.dbline 4489
; 	
;  // Speaker on or off
;  if (speaker_enabled == NO)
	lds R2,_speaker_enabled
	tst R2
	brne L1483
	.dbline 4490
;  	mute_speaker_flag |= BIT4;
	lds R24,_mute_speaker_flag
	ori R24,16
	sts _mute_speaker_flag,R24
	xjmp L1484
L1483:
	.dbline 4492
;  else
;     mute_speaker_flag &= ~BIT4;
	lds R24,_mute_speaker_flag
	andi R24,239
	sts _mute_speaker_flag,R24
L1484:
	.dbline 4495
; 	
;  // Outputs variable or fixed
;  if (output == FIXED){
	lds R24,_output
	cpi R24,1
	brne L1485
	.dbline 4495
	.dbline 4496
;  	output1 = FIXED_OUTPUT_GAIN;
	ldi R24,61
	sts _output1,R24
	.dbline 4497
; 	output2 = FIXED_OUTPUT_GAIN;
	sts _output2,R24
	.dbline 4498
; 	output3 = FIXED_OUTPUT_GAIN;
	sts _output3,R24
	.dbline 4499
; 	output4 = FIXED_OUTPUT_GAIN;
	sts _output4,R24
	.dbline 4500
; 	}
	xjmp L1486
L1485:
	.dbline 4501
;  else if (output == VARIABLE){
	lds R2,_output
	tst R2
	brne L1487
	.dbline 4501
	.dbline 4502
;  	if (mode != MODE4){
	lds R24,_mode
	cpi R24,4
	breq L1489
	.dbline 4502
	.dbline 4503
; 	   output1 = volume_level;
	lds R2,_volume_level
	sts _output1,R2
	.dbline 4504
;  	   output2 = volume_level;
	sts _output2,R2
	.dbline 4505
;  	   output3 = volume_level;
	sts _output3,R2
	.dbline 4506
;  	   output4 = volume_level;
	sts _output4,R2
	.dbline 4507
; 	   }
	xjmp L1490
L1489:
	.dbline 4508
; 	else{
	.dbline 4509
; 	   output1 = ext_volume_level;
	lds R2,_ext_volume_level
	sts _output1,R2
	.dbline 4510
;  	   output2 = ext_volume_level;
	sts _output2,R2
	.dbline 4511
;  	   output3 = ext_volume_level;
	sts _output3,R2
	.dbline 4512
;  	   output4 = ext_volume_level;
	sts _output4,R2
	.dbline 4513
; 	   }
L1490:
	.dbline 4514
;  	}
L1487:
L1486:
	.dbline 4517
;  
;  // Voice Over enabled
;  if (mode == MODE3){
	lds R24,_mode
	cpi R24,3
	brne L1491
	.dbline 4517
	.dbline 4518
;   	if (voiceover == YES){
	lds R24,_voiceover
	cpi R24,1
	brne L1493
	.dbline 4518
	.dbline 4520
;  	   //VoiceoverEnable = FIXED_OUTPUT_GAIN;
; 	   VoiceoverEnable = output1;
	lds R2,_output1
	sts _VoiceoverEnable,R2
	.dbline 4521
; 	   swap = 0x80;
	ldi R24,128
	sts _swap,R24
	.dbline 4523
; 	   //DimEnable = FIXED_DIM_GAIN;			//-20 right now
; 	   DimEnable = dim;			
	lds R2,_dim
	sts _DimEnable,R2
	.dbline 4524
; 	   }
	xjmp L1492
L1493:
	.dbline 4525
;  	else{		   				//voiceover disable
	.dbline 4526
;  	   VoiceoverEnable = 0;
	clr R2
	sts _VoiceoverEnable,R2
	.dbline 4527
; 	   swap = 0x80;
	ldi R24,128
	sts _swap,R24
	.dbline 4528
; 	   DimEnable = UNITY_DIM_GAIN;
	ldi R24,61
	sts _DimEnable,R24
	.dbline 4529
; 	   }
	.dbline 4530
; 	}
	xjmp L1492
L1491:
	.dbline 4531
;  else{ 			   				//voiceover disable
	.dbline 4532
;  	VoiceoverEnable = 0;
	clr R2
	sts _VoiceoverEnable,R2
	.dbline 4533
; 	swap = 0;
	sts _swap,R2
	.dbline 4534
; 	DimEnable = UNITY_DIM_GAIN;
	ldi R24,61
	sts _DimEnable,R24
	.dbline 4535
; 	}
L1492:
	.dbline 4538
; 	  
;  // dialnorm enabled
;  if (dialnorm_enabled == YES)
	lds R24,_dialnorm_enabled
	cpi R24,1
	brne L1495
	.dbline 4539
;  	dialnorm_settings = (0xFF) & (BIT5);
	ldi R24,32
	sts _dialnorm_settings,R24
	xjmp L1496
L1495:
	.dbline 4541
;  else
;  	 dialnorm_settings = (0xFF) & (BIT7 & BIT6 & BIT5);
	clr R2
	sts _dialnorm_settings,R2
L1496:
	.dbline 4544
	lds R24,_mode
	cpi R24,1
	breq L1499
	cpi R24,5
	breq X51
	xjmp L1497
X51:
	ldi R24,14
	lds R2,_input_type
	cp R24,R2
	brlo X52
	xjmp L1497
X52:
L1499:
	.dbline 4544
; 	 			
;  // source type selector for AES inputs
;  if ((mode == MODE1) || ((mode == MODE5) && (input_type > SET1_SDI34))){
	.dbline 4545
;  	CS8416_write4(0x01,0x14); // send to address 1
	ldi R18,20
	ldi R16,1
	xcall _CS8416_write4
	.dbline 4546
; 	if (monitor_individual_channels == YES){
	lds R24,_monitor_individual_channels
	cpi R24,1
	brne L1500
	.dbline 4546
	.dbline 4547
; 	   monitor_select = 0x80;	// allow presets speaker selects to be routed to monitor outputs
	ldi R24,128
	sts _monitor_select,R24
	.dbline 4548
; 	   output1 = 0;
	clr R2
	sts _output1,R2
	.dbline 4549
;  	   output2 = 0;
	sts _output2,R2
	.dbline 4550
;  	   output3 = 0;
	sts _output3,R2
	.dbline 4551
;  	   output4 = 0;
	sts _output4,R2
	.dbline 4552
;  	   }
L1500:
	.dbline 4553
	lds R24,_input_type
	cpi R24,1
	breq L1505
	cpi R24,16
	breq L1505
	cpi R24,21
	brne L1502
L1505:
	.dbline 4553
; 	if ((input_type == AES75) || (input_type == SET2_AES75) || (input_type == SET3_AES75)){
	.dbline 4554
;  	   altera_aes4_input = 0x0E;
	ldi R24,14
	sts _altera_aes4_input,R24
	.dbline 4555
; 	   altera_aes3_input_MSB = 0x01;
	ldi R24,1
	sts _altera_aes3_input_MSB,R24
	.dbline 4556
; 	   altera_aes3_input_LSB = 0x80;
	ldi R24,128
	sts _altera_aes3_input_LSB,R24
	.dbline 4557
; 	   altera_aes2_input = 0x28;
	ldi R24,40
	sts _altera_aes2_input,R24
	.dbline 4558
; 	   altera_aes1_input = 0x04;
	ldi R24,4
	sts _altera_aes1_input,R24
	.dbline 4559
; 	   demuxselect = 0;
	clr R2
	sts _demuxselect,R2
	.dbline 4560
; 	   demux12select = 0;
	sts _demux12select,R2
	.dbline 4561
; 	   }
	xjmp L1498
L1502:
	.dbline 4562
	lds R24,_input_type
	cpi R24,2
	breq L1509
	cpi R24,17
	breq L1509
	cpi R24,22
	brne L1506
L1509:
	.dbline 4562
;     else if ((input_type == AES110) || (input_type == SET2_AES110) || (input_type == SET3_AES110)){
	.dbline 4563
;  	   altera_aes4_input = 0x06;
	ldi R24,6
	sts _altera_aes4_input,R24
	.dbline 4564
; 	   altera_aes3_input_MSB = 0x00;
	clr R2
	sts _altera_aes3_input_MSB,R2
	.dbline 4565
; 	   altera_aes3_input_LSB = 0x80;
	ldi R24,128
	sts _altera_aes3_input_LSB,R24
	.dbline 4566
; 	   altera_aes2_input = 0x08;
	ldi R24,8
	sts _altera_aes2_input,R24
	.dbline 4567
; 	   altera_aes1_input = 0x00;
	sts _altera_aes1_input,R2
	.dbline 4568
; 	   demuxselect = 0;
	sts _demuxselect,R2
	.dbline 4569
; 	   demux12select = 0;
	sts _demux12select,R2
	.dbline 4570
; 	   }
	xjmp L1498
L1506:
	.dbline 4571
	lds R24,_input_type
	cpi R24,4
	breq L1513
	cpi R24,18
	breq L1513
	cpi R24,23
	brne L1510
L1513:
	.dbline 4571
;     else if ((input_type == SDI12) || (input_type == SET2_SDI12) || (input_type == SET3_SDI12)){
	.dbline 4572
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 4573
; 	   demux12select = 0x40;
	ldi R24,64
	sts _demux12select,R24
	.dbline 4576
; 	   //altera_audio_input = 0x01;
; 	   
; 	   if (input == NO1)				 
	lds R24,_input
	cpi R24,49
	brne L1514
	.dbline 4577
;  	   	  altera_audio_input = 0x01;
	ldi R24,1
	sts _altera_audio_input,R24
	xjmp L1498
L1514:
	.dbline 4578
;  	   else if (input == NO2)
	lds R24,_input
	cpi R24,50
	brne L1516
	.dbline 4579
;   	   		altera_audio_input = 0x02;
	ldi R24,2
	sts _altera_audio_input,R24
	xjmp L1498
L1516:
	.dbline 4580
;  	   else if (input == NO3)
	lds R24,_input
	cpi R24,51
	brne L1518
	.dbline 4581
;  	   		altera_audio_input = 0x04;
	ldi R24,4
	sts _altera_audio_input,R24
	xjmp L1498
L1518:
	.dbline 4582
;  	   else if (input == NO4)
	lds R24,_input
	cpi R24,52
	breq X53
	xjmp L1498
X53:
	.dbline 4583
;  	   		altera_audio_input = 0x08;
	ldi R24,8
	sts _altera_audio_input,R24
	.dbline 4601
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
	xjmp L1498
L1510:
	.dbline 4602
	lds R24,_input_type
	cpi R24,3
	breq L1525
	cpi R24,15
	breq L1525
	cpi R24,20
	brne L1522
L1525:
	.dbline 4602
; 	else if ((input_type == ANALOG) || (input_type == SET2_ANALOG) || (input_type == SET3_ANALOG)){
	.dbline 4603
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 4604
; 	   demux12select = 0x00;
	clr R2
	sts _demux12select,R2
	.dbline 4607
; 	   //altera_audio_input = 0x01;
; 	   
; 	   if (input == NO1)				 
	lds R24,_input
	cpi R24,49
	brne L1526
	.dbline 4608
;  	   	  altera_audio_input = 0x01;
	ldi R24,1
	sts _altera_audio_input,R24
	xjmp L1498
L1526:
	.dbline 4609
;  	   else if (input == NO2)
	lds R24,_input
	cpi R24,50
	brne L1528
	.dbline 4610
;   	   		altera_audio_input = 0x02;
	ldi R24,2
	sts _altera_audio_input,R24
	xjmp L1498
L1528:
	.dbline 4611
;  	   else if (input == NO3)
	lds R24,_input
	cpi R24,51
	brne L1530
	.dbline 4612
;  	   		altera_audio_input = 0x04;
	ldi R24,4
	sts _altera_audio_input,R24
	xjmp L1498
L1530:
	.dbline 4613
;  	   else if (input == NO4)
	lds R24,_input
	cpi R24,52
	breq X54
	xjmp L1498
X54:
	.dbline 4614
;  	   		altera_audio_input = 0x08;
	ldi R24,8
	sts _altera_audio_input,R24
	.dbline 4632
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
	xjmp L1498
L1522:
	.dbline 4633
	lds R24,_input_type
	cpi R24,5
	breq L1537
	cpi R24,19
	breq L1537
	cpi R24,24
	breq X55
	xjmp L1498
X55:
L1537:
	.dbline 4633
;     else if ((input_type == SDI34) || (input_type == SET2_SDI34) || (input_type == SET3_SDI34)){
	.dbline 4634
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 4635
; 	   demux12select = 0x40;
	ldi R24,64
	sts _demux12select,R24
	.dbline 4637
; 	   //altera_audio_input = 0x01;
; 	   if (input == NO1)				 
	lds R24,_input
	cpi R24,49
	brne L1538
	.dbline 4638
;  	   	  altera_audio_input = 0x01;
	ldi R24,1
	sts _altera_audio_input,R24
	xjmp L1498
L1538:
	.dbline 4639
;  	   else if (input == NO2)
	lds R24,_input
	cpi R24,50
	brne L1540
	.dbline 4640
;   	   		altera_audio_input = 0x02;
	ldi R24,2
	sts _altera_audio_input,R24
	xjmp L1498
L1540:
	.dbline 4641
;  	   else if (input == NO3)
	lds R24,_input
	cpi R24,51
	brne L1542
	.dbline 4642
;  	   		altera_audio_input = 0x04;
	ldi R24,4
	sts _altera_audio_input,R24
	xjmp L1498
L1542:
	.dbline 4643
;  	   else if (input == NO4)
	lds R24,_input
	cpi R24,52
	breq X56
	xjmp L1498
X56:
	.dbline 4644
;  	   		altera_audio_input = 0x08;
	ldi R24,8
	sts _altera_audio_input,R24
	.dbline 4662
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
	.dbline 4663
; 	}
	xjmp L1498
L1497:
	.dbline 4664
;   else if (mode == MODE4){
	lds R24,_mode
	cpi R24,4
	breq X57
	xjmp L1546
X57:
	.dbline 4664
	.dbline 4665
;  	if (monitor_individual_channels == YES){
	lds R24,_monitor_individual_channels
	cpi R24,1
	brne L1548
	.dbline 4665
	.dbline 4667
; 	   //monitor_select = 0x80;	// allow presets speaker selects to be routed to monitor outputs
; 	   monitor_select = 0x00;	// allow presets speaker selects to be routed to monitor outputs
	clr R2
	sts _monitor_select,R2
	.dbline 4668
; 	   output1 = ext_volume_level;
	lds R2,_ext_volume_level
	sts _output1,R2
	.dbline 4669
;  	   output2 = ext_volume_level;
	sts _output2,R2
	.dbline 4670
;  	   output3 = ext_volume_level;
	sts _output3,R2
	.dbline 4671
;  	   output4 = ext_volume_level;
	sts _output4,R2
	.dbline 4672
;  	   if (audio_monitor == chA)
	lds R24,_audio_monitor
	cpi R24,65
	brne L1550
	.dbline 4673
; 	   	  solo_selection = CH12;
	ldi R24,1
	sts _solo_selection,R24
	xjmp L1549
L1550:
	.dbline 4674
; 	   else if (audio_monitor == chB)
	lds R24,_audio_monitor
	cpi R24,66
	brne L1552
	.dbline 4675
; 	   	  solo_selection = CH34;
	ldi R24,2
	sts _solo_selection,R24
	xjmp L1549
L1552:
	.dbline 4676
; 	   else if (audio_monitor == chC)
	lds R24,_audio_monitor
	cpi R24,67
	brne L1554
	.dbline 4677
; 	   	  solo_selection = CH56;
	ldi R24,3
	sts _solo_selection,R24
	xjmp L1549
L1554:
	.dbline 4678
; 	   else if (audio_monitor == chD)
	lds R24,_audio_monitor
	cpi R24,68
	brne L1549
	.dbline 4679
; 	   	  solo_selection = CH78;
	ldi R24,1
	sts _solo_selection,R24
	.dbline 4680
; 	   }
	xjmp L1549
L1548:
	.dbline 4682
; 	else
; 	   solo_selection = ALL_ON;
	clr R2
	sts _solo_selection,R2
L1549:
	.dbline 4684
; 	   
; 	if (input_type == AES75){
	lds R24,_input_type
	cpi R24,1
	brne L1558
	.dbline 4684
	.dbline 4692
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
	.dbline 4693
; 	   altera_aes3_input_MSB = 0x01;
	ldi R24,1
	sts _altera_aes3_input_MSB,R24
	.dbline 4694
; 	   altera_aes3_input_LSB = 0x80;
	ldi R24,128
	sts _altera_aes3_input_LSB,R24
	.dbline 4695
; 	   altera_aes2_input = 0x28;
	ldi R24,40
	sts _altera_aes2_input,R24
	.dbline 4696
; 	   altera_aes1_input = 0x04;
	ldi R24,4
	sts _altera_aes1_input,R24
	.dbline 4697
; 	   demuxselect = 0;
	clr R2
	sts _demuxselect,R2
	.dbline 4698
; 	   demux12select = 0;
	sts _demux12select,R2
	.dbline 4699
; 	   }
	xjmp L1547
L1558:
	.dbline 4700
;     else if (input_type == AES110){
	lds R24,_input_type
	cpi R24,2
	brne L1560
	.dbline 4700
	.dbline 4710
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
	.dbline 4711
; 	   altera_aes3_input_MSB = 0x00;
	clr R2
	sts _altera_aes3_input_MSB,R2
	.dbline 4712
; 	   altera_aes3_input_LSB = 0x80;
	ldi R24,128
	sts _altera_aes3_input_LSB,R24
	.dbline 4713
; 	   altera_aes2_input = 0x08;
	ldi R24,8
	sts _altera_aes2_input,R24
	.dbline 4714
; 	   altera_aes1_input = 0x00;
	sts _altera_aes1_input,R2
	.dbline 4715
; 	   demuxselect = 0;
	sts _demuxselect,R2
	.dbline 4716
; 	   demux12select = 0;
	sts _demux12select,R2
	.dbline 4717
; 	   }
	xjmp L1547
L1560:
	.dbline 4718
;     else if (input_type == SDI12){
	lds R24,_input_type
	cpi R24,4
	brne L1562
	.dbline 4718
	.dbline 4719
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 4720
; 	   demux12select = 0x40;
	ldi R24,64
	sts _demux12select,R24
	.dbline 4737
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
	xjmp L1547
L1562:
	.dbline 4738
; 	else if (input_type == ANALOG){
	lds R24,_input_type
	cpi R24,3
	brne L1564
	.dbline 4738
	.dbline 4739
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 4740
; 	   demux12select = 0x00;
	clr R2
	sts _demux12select,R2
	.dbline 4757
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
	xjmp L1547
L1564:
	.dbline 4758
;     else if (input_type == SDI34){
	lds R24,_input_type
	cpi R24,5
	breq X58
	xjmp L1547
X58:
	.dbline 4758
	.dbline 4759
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 4760
; 	   demux12select = 0x40;
	ldi R24,64
	sts _demux12select,R24
	.dbline 4777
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
	.dbline 4778
; 	}
	xjmp L1547
L1546:
	.dbline 4779
	lds R24,_mode
	cpi R24,2
	breq L1570
	cpi R24,5
	breq X59
	xjmp L1568
X59:
	lds R24,_input_type
	cpi R24,15
	brlo X60
	xjmp L1568
X60:
L1570:
	.dbline 4779
;   else if ((mode == MODE2) || ((mode == MODE5) && (input_type < SET2_ANALOG))){
	.dbline 4780
;  	CS8416_write4(0x01,0x14); // send to address 1
	ldi R18,20
	ldi R16,1
	xcall _CS8416_write4
	.dbline 4781
	lds R24,_input_type
	cpi R24,1
	breq L1573
	cpi R24,11
	brne L1571
L1573:
	.dbline 4781
; 	if ((input_type == AES75) || (input_type == SET1_AES75)){
	.dbline 4782
;  	   altera_aes4_input = 0x0E;
	ldi R24,14
	sts _altera_aes4_input,R24
	.dbline 4783
; 	   altera_aes3_input_MSB = 0x01;
	ldi R24,1
	sts _altera_aes3_input_MSB,R24
	.dbline 4784
; 	   altera_aes3_input_LSB = 0x80;
	ldi R24,128
	sts _altera_aes3_input_LSB,R24
	.dbline 4785
; 	   altera_aes2_input = 0x28;
	ldi R24,40
	sts _altera_aes2_input,R24
	.dbline 4786
; 	   altera_aes1_input = 0x04;
	ldi R24,4
	sts _altera_aes1_input,R24
	.dbline 4787
; 	   demuxselect = 0;
	clr R2
	sts _demuxselect,R2
	.dbline 4788
; 	   demux12select = 0;
	sts _demux12select,R2
	.dbline 4789
; 	   }
	xjmp L1569
L1571:
	.dbline 4790
	lds R24,_input_type
	cpi R24,2
	breq L1576
	cpi R24,12
	brne L1574
L1576:
	.dbline 4790
;     else if ((input_type == AES110) || (input_type == SET1_AES110)){
	.dbline 4791
;  	   altera_aes4_input = 0x06;
	ldi R24,6
	sts _altera_aes4_input,R24
	.dbline 4792
; 	   altera_aes3_input_MSB = 0x00;
	clr R2
	sts _altera_aes3_input_MSB,R2
	.dbline 4793
; 	   altera_aes3_input_LSB = 0x80;
	ldi R24,128
	sts _altera_aes3_input_LSB,R24
	.dbline 4794
; 	   altera_aes2_input = 0x08;
	ldi R24,8
	sts _altera_aes2_input,R24
	.dbline 4795
; 	   altera_aes1_input = 0x00;
	sts _altera_aes1_input,R2
	.dbline 4796
; 	   demuxselect = 0;
	sts _demuxselect,R2
	.dbline 4797
; 	   demux12select = 0;
	sts _demux12select,R2
	.dbline 4798
; 	   }
	xjmp L1569
L1574:
	.dbline 4799
	lds R24,_input_type
	cpi R24,4
	breq L1579
	cpi R24,13
	brne L1577
L1579:
	.dbline 4799
;     else if ((input_type == SDI12) || (input_type == SET1_SDI12)){
	.dbline 4800
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 4801
; 	   demux12select = 0x40;
	ldi R24,64
	sts _demux12select,R24
	.dbline 4803
; 	   //altera_audio_input = 0x01;
; 	   altera_audio_input = 0;
	clr R2
	sts _altera_audio_input,R2
	.dbline 4818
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
	xjmp L1569
L1577:
	.dbline 4819
	lds R24,_input_type
	cpi R24,3
	breq L1582
	cpi R24,10
	brne L1580
L1582:
	.dbline 4819
; 	else if ((input_type == ANALOG) || (input_type == SET1_ANALOG)){
	.dbline 4820
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 4821
; 	   demux12select = 0x00;
	clr R2
	sts _demux12select,R2
	.dbline 4823
; 	   //altera_audio_input = 0x01;
; 	   altera_audio_input = 0;
	sts _altera_audio_input,R2
	.dbline 4838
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
	xjmp L1569
L1580:
	.dbline 4839
	lds R24,_input_type
	cpi R24,5
	breq L1585
	cpi R24,14
	breq X61
	xjmp L1569
X61:
L1585:
	.dbline 4839
;     else if ((input_type == SDI34) || (input_type == SET1_SDI34)){
	.dbline 4840
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 4841
; 	   demux12select = 0x40;
	ldi R24,64
	sts _demux12select,R24
	.dbline 4843
; 	   //altera_audio_input = 0x01;
; 	   altera_audio_input = 0;
	clr R2
	sts _altera_audio_input,R2
	.dbline 4858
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
	.dbline 4859
; 	}  
	xjmp L1569
L1568:
	.dbline 4860
;   else if (mode == MODE6){
	lds R24,_mode
	cpi R24,6
	breq X62
	xjmp L1586
X62:
	.dbline 4860
	.dbline 4861
;  	CS8416_write4(0x01,0x14); // send to address 1
	ldi R18,20
	ldi R16,1
	xcall _CS8416_write4
	.dbline 4862
; 	if (monitor_individual_channels == YES){
	lds R24,_monitor_individual_channels
	cpi R24,1
	brne L1588
	.dbline 4862
	.dbline 4863
; 	   monitor_select = 0x80;	// allow presets speaker selects to be routed to monitor outputs
	ldi R24,128
	sts _monitor_select,R24
	.dbline 4864
; 	   output1 = 0;
	clr R2
	sts _output1,R2
	.dbline 4865
;  	   output2 = 0;
	sts _output2,R2
	.dbline 4866
;  	   output3 = 0;
	sts _output3,R2
	.dbline 4867
;  	   output4 = 0;
	sts _output4,R2
	.dbline 4868
;  	   }
L1588:
	.dbline 4869
; 	if (input_type == AES75){
	lds R24,_input_type
	cpi R24,1
	brne L1590
	.dbline 4869
	.dbline 4870
;  	   altera_aes4_input = 0x0E;
	ldi R24,14
	sts _altera_aes4_input,R24
	.dbline 4871
; 	   altera_aes3_input_MSB = 0x01;
	ldi R24,1
	sts _altera_aes3_input_MSB,R24
	.dbline 4872
; 	   altera_aes3_input_LSB = 0x80;
	ldi R24,128
	sts _altera_aes3_input_LSB,R24
	.dbline 4873
; 	   altera_aes2_input = 0x28;
	ldi R24,40
	sts _altera_aes2_input,R24
	.dbline 4874
; 	   altera_aes1_input = 0x04;
	ldi R24,4
	sts _altera_aes1_input,R24
	.dbline 4876
; 	   
; 	   mode6_aes_or_analog_input_flag = YES;
	ldi R24,1
	sts _mode6_aes_or_analog_input_flag,R24
	.dbline 4877
; 	   if (input == NO1)
	lds R24,_input
	cpi R24,49
	brne L1592
	.dbline 4878
; 	   	  altera_aes1_input = 0x04;
	ldi R24,4
	sts _altera_aes1_input,R24
	xjmp L1593
L1592:
	.dbline 4879
; 	   else if (input == NO2)
	lds R24,_input
	cpi R24,50
	brne L1594
	.dbline 4880
; 	      altera_aes1_input = 0x05;
	ldi R24,5
	sts _altera_aes1_input,R24
	xjmp L1595
L1594:
	.dbline 4881
; 	   else if (input == NO3)
	lds R24,_input
	cpi R24,51
	brne L1596
	.dbline 4882
; 	      altera_aes1_input = 0x06;
	ldi R24,6
	sts _altera_aes1_input,R24
	xjmp L1597
L1596:
	.dbline 4883
; 	   else if (input == NO4)
	lds R24,_input
	cpi R24,52
	brne L1598
	.dbline 4884
; 	      altera_aes1_input = 0x07;
	ldi R24,7
	sts _altera_aes1_input,R24
L1598:
L1597:
L1595:
L1593:
	.dbline 4886
; 	   
; 	   demuxselect = 0;
	clr R2
	sts _demuxselect,R2
	.dbline 4887
; 	   demux12select = 0;
	sts _demux12select,R2
	.dbline 4888
; 	   }
	xjmp L1591
L1590:
	.dbline 4889
;     else if (input_type == AES110){
	lds R24,_input_type
	cpi R24,2
	brne L1600
	.dbline 4889
	.dbline 4890
; 	   altera_aes4_input = 0x06;
	ldi R24,6
	sts _altera_aes4_input,R24
	.dbline 4891
; 	   altera_aes3_input_MSB = 0x00;
	clr R2
	sts _altera_aes3_input_MSB,R2
	.dbline 4892
; 	   altera_aes3_input_LSB = 0x80;
	ldi R24,128
	sts _altera_aes3_input_LSB,R24
	.dbline 4893
; 	   altera_aes2_input = 0x08;
	ldi R24,8
	sts _altera_aes2_input,R24
	.dbline 4894
; 	   altera_aes1_input = 0x00;
	sts _altera_aes1_input,R2
	.dbline 4896
; 	   
; 	   mode6_aes_or_analog_input_flag = YES;
	ldi R24,1
	sts _mode6_aes_or_analog_input_flag,R24
	.dbline 4897
; 	   if (input == NO1)
	lds R24,_input
	cpi R24,49
	brne L1602
	.dbline 4898
; 	   	  altera_aes1_input = 0x00;
	sts _altera_aes1_input,R2
	xjmp L1603
L1602:
	.dbline 4899
; 	   else if (input == NO2)
	lds R24,_input
	cpi R24,50
	brne L1604
	.dbline 4900
; 	      altera_aes1_input = 0x01;
	ldi R24,1
	sts _altera_aes1_input,R24
	xjmp L1605
L1604:
	.dbline 4901
; 	   else if (input == NO3)
	lds R24,_input
	cpi R24,51
	brne L1606
	.dbline 4902
; 	      altera_aes1_input = 0x02;
	ldi R24,2
	sts _altera_aes1_input,R24
	xjmp L1607
L1606:
	.dbline 4903
; 	   else if (input == NO4)
	lds R24,_input
	cpi R24,52
	brne L1608
	.dbline 4904
; 	      altera_aes1_input = 0x03;
	ldi R24,3
	sts _altera_aes1_input,R24
L1608:
L1607:
L1605:
L1603:
	.dbline 4906
; 	   
; 	   demuxselect = 0;
	clr R2
	sts _demuxselect,R2
	.dbline 4907
; 	   demux12select = 0;
	sts _demux12select,R2
	.dbline 4908
; 	   }
	xjmp L1601
L1600:
	.dbline 4909
;     else if (input_type == SDI12){
	lds R24,_input_type
	cpi R24,4
	brne L1610
	.dbline 4909
	.dbline 4910
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 4911
; 	   demux12select = 0x40;
	ldi R24,64
	sts _demux12select,R24
	.dbline 4912
; 	   altera_audio_input = 0;
	clr R2
	sts _altera_audio_input,R2
	.dbline 4920
; 	   
; 	   //analog_sdi_4 = 4;
;  	   //analog_sdi_3_MSB = 1;
;  	   //analog_sdi_3_LSB = 1;
;  	   //analog_sdi_2 = 2;
;  	   //analog_sdi_1 = 1;
; 
; 	   }
	xjmp L1611
L1610:
	.dbline 4921
; 	else if (input_type == ANALOG){
	lds R24,_input_type
	cpi R24,3
	brne L1612
	.dbline 4921
	.dbline 4922
;  	   mode6_aes_or_analog_input_flag = YES;
	ldi R24,1
	sts _mode6_aes_or_analog_input_flag,R24
	.dbline 4923
; 	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 4924
; 	   demux12select = 0x00;
	clr R2
	sts _demux12select,R2
	.dbline 4925
; 	   altera_audio_input = 0;
	sts _altera_audio_input,R2
	.dbline 4927
; 	   
; 	   if (input == NO1)
	lds R24,_input
	cpi R24,49
	brne L1614
	.dbline 4928
; 	   	  analog_sdi_1 = 0;
	sts _analog_sdi_1,R2
	xjmp L1613
L1614:
	.dbline 4929
;        else if (input == NO2)
	lds R24,_input
	cpi R24,50
	brne L1616
	.dbline 4930
; 	   	  analog_sdi_1 = 1;
	ldi R24,1
	sts _analog_sdi_1,R24
	xjmp L1613
L1616:
	.dbline 4931
; 	   else if (input == NO3)
	lds R24,_input
	cpi R24,51
	brne L1618
	.dbline 4932
; 	   	  analog_sdi_1 = 2;
	ldi R24,2
	sts _analog_sdi_1,R24
	xjmp L1613
L1618:
	.dbline 4933
; 	   else if (input == NO4)
	lds R24,_input
	cpi R24,52
	brne L1613
	.dbline 4934
; 	   	  analog_sdi_1 = 3;
	ldi R24,3
	sts _analog_sdi_1,R24
	.dbline 4936
;  	   
; 	   }
	xjmp L1613
L1612:
	.dbline 4937
;     else if (input_type == SDI34){
	lds R24,_input_type
	cpi R24,5
	brne L1622
	.dbline 4937
	.dbline 4938
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 4939
; 	   demux12select = 0x40;
	ldi R24,64
	sts _demux12select,R24
	.dbline 4940
; 	   altera_audio_input = 0;
	clr R2
	sts _altera_audio_input,R2
	.dbline 4948
; 	   
; 	   //analog_sdi_4 = 4;
;  	   //analog_sdi_3_MSB = 1;
;  	   //analog_sdi_3_LSB = 1;
;  	   //analog_sdi_2 = 2;
;  	   //analog_sdi_1 = 1;
; 
; 	   } 	
L1622:
L1613:
L1611:
L1601:
L1591:
	.dbline 4949
; 	} 
L1586:
L1569:
L1547:
L1498:
	.dbline -2
L937:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e ALTERA_read_write _ALTERA_read_write fV
;          index -> R20
	.even
_ALTERA_read_write::
	xcall push_gset1
	.dbline -1
	.dbline 4956
; }
; /*****************************************************************/
; // This is a multi byte write routine to the ALTERA that also reads
; // data at the same time from the ALTERA.
; 
; void ALTERA_read_write(void)
; {
	.dbline 4957
;  unsigned char index = 0;
	clr R20
	.dbline 4959
;  
;  ALTERA_FSYNCH_HIGH;
	sbi 0x15,7
	xjmp L1626
L1625:
	.dbline 4961
	.dbline 4962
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
	.dbline 4963
	inc R20
	.dbline 4964
L1626:
	.dbline 4961
;  
;  while (index < ALTERA_BUFFER){
	cpi R20,80
	brlo L1625
	.dbline -2
L1624:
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
	.dbline 4973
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
	.dbline 4974
;  unsigned char i, data_in = 0;
	clr R22
	.dbline 4976
;  
;  ALTERA_CLOCK_LOW;		  	  	  // have clock low
	cbi 0x15,6
	.dbline 4978
;  
;  for (i = 0; i < BIT_COUNTER; i++) 	  //BIT COUNTER = 8
	clr R20
	xjmp L1632
L1629:
	.dbline 4979
;  {
	.dbline 4980
;   if ((data_out & 0x80) == 0)
	sbrc R16,7
	rjmp L1633
	.dbline 4981
;   	 ALTERA_WRITE_LOW;		   	  // send 0 for data
	cbi 0x15,5
	xjmp L1634
L1633:
	.dbline 4983
;   else
;   	 ALTERA_WRITE_HIGH;			  // send 1 for data
	sbi 0x15,5
L1634:
	.dbline 4985
;   
;   data_out = data_out << 1;	 	  // left shift 1 place
	lsl R16
	.dbline 4987
;   
;   ALTERA_CLOCK_HIGH;
	sbi 0x15,6
	.dbline 4989
;   
;   data_in = data_in << 1;	 	  // left shift 1 place
	lsl R22
	.dbline 4991
;   
;   if ((DATA_READ) != 0)
	sbis 0x13,4
	rjmp L1635
	.dbline 4992
;   	 data_in |= 0x01;  	 		  // received 1 for data
	ori R22,1
	xjmp L1636
L1635:
	.dbline 4994
;   else
;   	 data_in &= ~0x01;			  // received 0 for data
	andi R22,254
L1636:
	.dbline 4996
	cbi 0x15,6
	.dbline 4998
	cbi 0x15,7
	.dbline 5000
L1630:
	.dbline 4978
	inc R20
L1632:
	.dbline 4978
	cpi R20,8
	brlo L1629
	.dbline 5002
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
L1628:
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
	.dbline 5009
; }
; /******** THIS IS THE END OF THE ALTERA SUBROUTINES *************/
; /****************************************************************/
; /*  This is the section for the SPI								*/
; /****************************************************************/
; void SPI_translation(void)
; {
	.dbline 5010
;  if (buffer_full == YES){
	lds R24,_buffer_full
	cpi R24,1
	breq X63
	xjmp L1638
X63:
	.dbline 5010
	.dbline 5011
;  	SPI_disable();
	xcall _SPI_disable
	.dbline 5013
; 	
; 	RAW_bitstream_format = BITSTREAM_FORMAT_MASK & SPI_data_buffer[0];
	lds R24,_SPI_data_buffer
	andi R24,112
	sts _RAW_bitstream_format,R24
	.dbline 5014
; 	RAW_dolby_frame_rate = DOLBY_FRAME_RATE_MASK & SPI_data_buffer[0];
	lds R24,_SPI_data_buffer
	andi R24,7
	sts _RAW_dolby_frame_rate,R24
	.dbline 5015
; 	RAW_program_configuration = PROGRAM_CONFIGURATION_MASK & SPI_data_buffer[3];
	lds R24,_SPI_data_buffer+3
	andi R24,63
	sts _RAW_program_configuration,R24
	.dbline 5016
; 	RAW_dolby_digital_data_rate = DOLBY_DATA_RATE_MASK & SPI_data_buffer[29];
	lds R24,_SPI_data_buffer+29
	andi R24,31
	sts _RAW_dolby_digital_data_rate,R24
	.dbline 5017
; 	RAW_DD_program_configuration = PROGRAM_DD_CONFIGURATION_MASK & SPI_data_buffer[13];
	lds R24,_SPI_data_buffer+13
	andi R24,224
	sts _RAW_DD_program_configuration,R24
	.dbline 5018
; 	RAW_LFE_configuration = PROGRAM_LFE_MASK & SPI_data_buffer[12];
	lds R24,_SPI_data_buffer+12
	andi R24,128
	sts _RAW_LFE_configuration,R24
	.dbline 5019
; 	RAW_dolby_samplerate = SAMPLERATE_MASK & SPI_data_buffer[3];
	lds R24,_SPI_data_buffer+3
	andi R24,192
	sts _RAW_dolby_samplerate,R24
	.dbline 5021
; 	
; 	if (ProgramNumber == NO1){
	lds R24,_ProgramNumber
	cpi R24,49
	breq X64
	xjmp L1645
X64:
	.dbline 5021
	.dbline 5022
; 	   RAW_DD_dialogue_normalization1 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[13];
	lds R24,_SPI_data_buffer+13
	andi R24,31
	sts _RAW_DD_dialogue_normalization1,R24
	.dbline 5023
; 	   RAW_dolby_bitstream_mode1 = BITSTREAM_MODE_MASK & SPI_data_buffer[12];
	lds R24,_SPI_data_buffer+12
	andi R24,112
	sts _RAW_dolby_bitstream_mode1,R24
	.dbline 5024
; 	   RAW_center_mixlevel1 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[12];
	lds R24,_SPI_data_buffer+12
	andi R24,12
	sts _RAW_center_mixlevel1,R24
	.dbline 5025
; 	   RAW_surround_mixlevel1 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[12];
	lds R24,_SPI_data_buffer+12
	andi R24,3
	sts _RAW_surround_mixlevel1,R24
	.dbline 5026
; 	   RAW_rf_overmodulation1 = RF_OVERMODULATION_MASK & SPI_data_buffer[29];
	lds R24,_SPI_data_buffer+29
	andi R24,128
	sts _RAW_rf_overmodulation1,R24
	.dbline 5027
; 	   RAW_dolby_surround_mode1 = SURROUND_MODE_MASK & SPI_data_buffer[29];
	lds R24,_SPI_data_buffer+29
	andi R24,64
	sts _RAW_dolby_surround_mode1,R24
	.dbline 5029
; 	   
; 	   RAW_begin_gain1_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[92];
	lds R24,_SPI_data_buffer+92
	andi R24,255
	sts _RAW_begin_gain1_1,R24
	.dbline 5030
; 	   RAW_begin_gain1_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[93];
	lds R24,_SPI_data_buffer+93
	andi R24,3
	sts _RAW_begin_gain1_2,R24
	.dbline 5032
; 	   
; 	   RAW_end_gain1_1 = END_GAIN_MASK1 & SPI_data_buffer[110];
	lds R24,_SPI_data_buffer+110
	andi R24,255
	sts _RAW_end_gain1_1,R24
	.dbline 5033
; 	   RAW_end_gain1_2 = END_GAIN_MASK2 & SPI_data_buffer[111];
	lds R24,_SPI_data_buffer+111
	andi R24,3
	sts _RAW_end_gain1_2,R24
	.dbline 5035
; 	   
; 	   RAW_audio_production_info1 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[28];
	lds R24,_SPI_data_buffer+28
	andi R24,1
	sts _RAW_audio_production_info1,R24
	.dbline 5036
; 	   RAW_extra_bitstream_mode1_1 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[44];
	lds R24,_SPI_data_buffer+44
	andi R24,128
	sts _RAW_extra_bitstream_mode1_1,R24
	.dbline 5037
; 	   RAW_extra_bitstream_mode2_1 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[60];
	lds R24,_SPI_data_buffer+60
	andi R24,128
	sts _RAW_extra_bitstream_mode2_1,R24
	.dbline 5039
; 	   
; 	   RAW_original_bitstream1 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[61];
	lds R24,_SPI_data_buffer+61
	andi R24,64
	sts _RAW_original_bitstream1,R24
	.dbline 5040
; 	   RAW_copyright1 = COPYRIGHT_MASK & SPI_data_buffer[61];
	lds R24,_SPI_data_buffer+61
	andi R24,32
	sts _RAW_copyright1,R24
	.dbline 5041
; 	   RAW_DC_highpass_filter1 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[61];
	lds R24,_SPI_data_buffer+61
	andi R24,16
	sts _RAW_DC_highpass_filter1,R24
	.dbline 5042
; 	   RAW_bandwidth_lowpass_filter1 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[61];
	lds R24,_SPI_data_buffer+61
	andi R24,8
	sts _RAW_bandwidth_lowpass_filter1,R24
	.dbline 5043
; 	   RAW_LFE_lowpass_filter1 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[61];
	lds R24,_SPI_data_buffer+61
	andi R24,4
	sts _RAW_LFE_lowpass_filter1,R24
	.dbline 5044
; 	   RAW_surround_3db_attn1 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[61];
	lds R24,_SPI_data_buffer+61
	andi R24,2
	sts _RAW_surround_3db_attn1,R24
	.dbline 5045
; 	   RAW_surround_90_phase_shift1 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[61];
	lds R24,_SPI_data_buffer+61
	andi R24,1
	sts _RAW_surround_90_phase_shift1,R24
	.dbline 5047
; 		  
; 	   if (RAW_extra_bitstream_mode1_1 != 0){
	lds R2,_RAW_extra_bitstream_mode1_1
	tst R2
	breq L1667
	.dbline 5047
	.dbline 5049
; 	   	  // bitstream #1 information
; 		  RAW_DD_lt_rt_surround_mix1 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[44];
	lds R24,_SPI_data_buffer+44
	andi R24,56
	sts _RAW_DD_lt_rt_surround_mix1,R24
	.dbline 5050
; 	   	  RAW_DD_lt_rt_center_mix1 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[44];
	lds R24,_SPI_data_buffer+44
	andi R24,7
	sts _RAW_DD_lt_rt_center_mix1,R24
	.dbline 5051
; 	   	  RAW_DD_stereo_downmix1 = STEREO_DOWNMIX_MASK & SPI_data_buffer[45];
	lds R24,_SPI_data_buffer+45
	andi R24,192
	sts _RAW_DD_stereo_downmix1,R24
	.dbline 5052
; 	   	  RAW_DD_lo_ro_center_mix1 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[45];
	lds R24,_SPI_data_buffer+45
	andi R24,7
	sts _RAW_DD_lo_ro_center_mix1,R24
	.dbline 5053
; 	   	  RAW_DD_lo_ro_surround_mix1 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[45];
	lds R24,_SPI_data_buffer+45
	andi R24,56
	sts _RAW_DD_lo_ro_surround_mix1,R24
	.dbline 5054
; 	   	  }
L1667:
	.dbline 5055
; 	   if (RAW_extra_bitstream_mode2_1 != 0){
	lds R2,_RAW_extra_bitstream_mode2_1
	tst R2
	breq L1674
	.dbline 5055
	.dbline 5057
; 	   	  // bitstream #2 information
; 		  RAW_dolby_surround_ex1 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[60];
	lds R24,_SPI_data_buffer+60
	andi R24,96
	sts _RAW_dolby_surround_ex1,R24
	.dbline 5058
; 	   	  RAW_dolby_headphone1 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[60];
	lds R24,_SPI_data_buffer+60
	andi R24,24
	sts _RAW_dolby_headphone1,R24
	.dbline 5059
; 	   	  RAW_ad_converter1 = AD_CONVERTER_MASK & SPI_data_buffer[60];
	lds R24,_SPI_data_buffer+60
	andi R24,4
	sts _RAW_ad_converter1,R24
	.dbline 5060
; 	   	  RAW_dynamic_range_gain_exist1 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[60];
	lds R24,_SPI_data_buffer+60
	andi R24,2
	sts _RAW_dynamic_range_gain_exist1,R24
	.dbline 5061
; 	   	  RAW_compression_gain_exist1 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[60];
	lds R24,_SPI_data_buffer+60
	andi R24,1
	sts _RAW_compression_gain_exist1,R24
	.dbline 5062
; 	   	  RAW_dynamic_range_gain1 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[77];
	lds R24,_SPI_data_buffer+77
	andi R24,255
	sts _RAW_dynamic_range_gain1,R24
	.dbline 5063
; 	   	  RAW_compression_gain1 = COMPRESSION_GAIN_MASK & SPI_data_buffer[76];
	lds R24,_SPI_data_buffer+76
	andi R24,255
	sts _RAW_compression_gain1,R24
	.dbline 5064
; 	   	  }
L1674:
	.dbline 5065
; 	   if (RAW_audio_production_info1 != 0){
	lds R2,_RAW_audio_production_info1
	tst R2
	breq L1683
	.dbline 5065
	.dbline 5067
; 	   	  // audio production information
; 		  RAW_DD_mix_level1 = MIX_LEVEL_MASK & SPI_data_buffer[28];
	lds R24,_SPI_data_buffer+28
	andi R24,62
	sts _RAW_DD_mix_level1,R24
	.dbline 5068
; 	   	  RAW_DD_room_type1 = ROOM_TYPE_MASK & SPI_data_buffer[28];
	lds R24,_SPI_data_buffer+28
	andi R24,192
	sts _RAW_DD_room_type1,R24
	.dbline 5069
; 		  }
L1683:
	.dbline 5070
; 	   }
L1645:
	.dbline 5071
; 	if (ProgramNumber == NO2){
	lds R24,_ProgramNumber
	cpi R24,50
	breq X65
	xjmp L1687
X65:
	.dbline 5071
	.dbline 5072
; 	   RAW_DD_dialogue_normalization2 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[15];
	lds R24,_SPI_data_buffer+15
	andi R24,31
	sts _RAW_DD_dialogue_normalization2,R24
	.dbline 5073
; 	   RAW_dolby_bitstream_mode2 = BITSTREAM_MODE_MASK & SPI_data_buffer[14];
	lds R24,_SPI_data_buffer+14
	andi R24,112
	sts _RAW_dolby_bitstream_mode2,R24
	.dbline 5074
; 	   RAW_center_mixlevel2 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[14];
	lds R24,_SPI_data_buffer+14
	andi R24,12
	sts _RAW_center_mixlevel2,R24
	.dbline 5075
; 	   RAW_surround_mixlevel2 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[14];
	lds R24,_SPI_data_buffer+14
	andi R24,3
	sts _RAW_surround_mixlevel2,R24
	.dbline 5076
; 	   RAW_rf_overmodulation2 = RF_OVERMODULATION_MASK & SPI_data_buffer[31];
	lds R24,_SPI_data_buffer+31
	andi R24,128
	sts _RAW_rf_overmodulation2,R24
	.dbline 5077
; 	   RAW_dolby_surround_mode2 = SURROUND_MODE_MASK & SPI_data_buffer[31];
	lds R24,_SPI_data_buffer+31
	andi R24,64
	sts _RAW_dolby_surround_mode2,R24
	.dbline 5079
; 	   	   
; 	   RAW_begin_gain2_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[94];
	lds R24,_SPI_data_buffer+94
	andi R24,255
	sts _RAW_begin_gain2_1,R24
	.dbline 5080
; 	   RAW_begin_gain2_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[95];
	lds R24,_SPI_data_buffer+95
	andi R24,3
	sts _RAW_begin_gain2_2,R24
	.dbline 5082
; 	   
; 	   RAW_end_gain2_1 = END_GAIN_MASK1 & SPI_data_buffer[112];
	lds R24,_SPI_data_buffer+112
	andi R24,255
	sts _RAW_end_gain2_1,R24
	.dbline 5083
; 	   RAW_end_gain2_2 = END_GAIN_MASK2 & SPI_data_buffer[113];
	lds R24,_SPI_data_buffer+113
	andi R24,3
	sts _RAW_end_gain2_2,R24
	.dbline 5085
; 	   
; 	   RAW_audio_production_info2 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[30];
	lds R24,_SPI_data_buffer+30
	andi R24,1
	sts _RAW_audio_production_info2,R24
	.dbline 5086
; 	   RAW_extra_bitstream_mode1_2 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[46];
	lds R24,_SPI_data_buffer+46
	andi R24,128
	sts _RAW_extra_bitstream_mode1_2,R24
	.dbline 5087
; 	   RAW_extra_bitstream_mode2_2 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[62];
	lds R24,_SPI_data_buffer+62
	andi R24,128
	sts _RAW_extra_bitstream_mode2_2,R24
	.dbline 5089
; 	   
; 	   RAW_original_bitstream2 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[63];
	lds R24,_SPI_data_buffer+63
	andi R24,64
	sts _RAW_original_bitstream2,R24
	.dbline 5090
;    	   RAW_copyright2 = COPYRIGHT_MASK & SPI_data_buffer[63];
	lds R24,_SPI_data_buffer+63
	andi R24,32
	sts _RAW_copyright2,R24
	.dbline 5091
; 	   RAW_DC_highpass_filter2 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[63];
	lds R24,_SPI_data_buffer+63
	andi R24,16
	sts _RAW_DC_highpass_filter2,R24
	.dbline 5092
; 	   RAW_bandwidth_lowpass_filter2 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[63];
	lds R24,_SPI_data_buffer+63
	andi R24,8
	sts _RAW_bandwidth_lowpass_filter2,R24
	.dbline 5093
; 	   RAW_LFE_lowpass_filter2 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[63];
	lds R24,_SPI_data_buffer+63
	andi R24,4
	sts _RAW_LFE_lowpass_filter2,R24
	.dbline 5094
; 	   RAW_surround_3db_attn2 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[63];
	lds R24,_SPI_data_buffer+63
	andi R24,2
	sts _RAW_surround_3db_attn2,R24
	.dbline 5095
; 	   RAW_surround_90_phase_shift2 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[63];
	lds R24,_SPI_data_buffer+63
	andi R24,1
	sts _RAW_surround_90_phase_shift2,R24
	.dbline 5097
; 	   
; 	   if (RAW_extra_bitstream_mode1_2 != 0){
	lds R2,_RAW_extra_bitstream_mode1_2
	tst R2
	breq L1709
	.dbline 5097
	.dbline 5099
; 	   	  // bitstream information
; 		  RAW_DD_lt_rt_surround_mix2 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[46];
	lds R24,_SPI_data_buffer+46
	andi R24,56
	sts _RAW_DD_lt_rt_surround_mix2,R24
	.dbline 5100
; 	   	  RAW_DD_lt_rt_center_mix2 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[46];
	lds R24,_SPI_data_buffer+46
	andi R24,7
	sts _RAW_DD_lt_rt_center_mix2,R24
	.dbline 5101
; 	   	  RAW_DD_stereo_downmix2 = STEREO_DOWNMIX_MASK & SPI_data_buffer[47];
	lds R24,_SPI_data_buffer+47
	andi R24,192
	sts _RAW_DD_stereo_downmix2,R24
	.dbline 5102
; 	   	  RAW_DD_lo_ro_center_mix2 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[47];
	lds R24,_SPI_data_buffer+47
	andi R24,7
	sts _RAW_DD_lo_ro_center_mix2,R24
	.dbline 5103
; 	   	  RAW_DD_lo_ro_surround_mix2 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[47];
	lds R24,_SPI_data_buffer+47
	andi R24,56
	sts _RAW_DD_lo_ro_surround_mix2,R24
	.dbline 5104
; 	   	  }
L1709:
	.dbline 5105
; 	   if (RAW_extra_bitstream_mode2_2 != 0){
	lds R2,_RAW_extra_bitstream_mode2_2
	tst R2
	breq L1716
	.dbline 5105
	.dbline 5107
; 	   	  // bitstream #2 information
; 		  RAW_dolby_surround_ex2 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[62];
	lds R24,_SPI_data_buffer+62
	andi R24,96
	sts _RAW_dolby_surround_ex2,R24
	.dbline 5108
; 	   	  RAW_dolby_headphone2 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[62];
	lds R24,_SPI_data_buffer+62
	andi R24,24
	sts _RAW_dolby_headphone2,R24
	.dbline 5109
; 	   	  RAW_ad_converter2 = AD_CONVERTER_MASK & SPI_data_buffer[62];
	lds R24,_SPI_data_buffer+62
	andi R24,4
	sts _RAW_ad_converter2,R24
	.dbline 5110
; 	   	  RAW_dynamic_range_gain_exist2 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[62];
	lds R24,_SPI_data_buffer+62
	andi R24,2
	sts _RAW_dynamic_range_gain_exist2,R24
	.dbline 5111
; 	   	  RAW_compression_gain_exist2 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[62];
	lds R24,_SPI_data_buffer+62
	andi R24,1
	sts _RAW_compression_gain_exist2,R24
	.dbline 5112
; 	   	  RAW_dynamic_range_gain2 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[79];
	lds R24,_SPI_data_buffer+79
	andi R24,255
	sts _RAW_dynamic_range_gain2,R24
	.dbline 5113
; 	   	  RAW_compression_gain2 = COMPRESSION_GAIN_MASK & SPI_data_buffer[78];
	lds R24,_SPI_data_buffer+78
	andi R24,255
	sts _RAW_compression_gain2,R24
	.dbline 5114
; 	   	  }
L1716:
	.dbline 5115
; 	   if (RAW_audio_production_info2 != 0){
	lds R2,_RAW_audio_production_info2
	tst R2
	breq L1725
	.dbline 5115
	.dbline 5117
; 	   	  // audio production information
; 		  RAW_DD_mix_level2 = MIX_LEVEL_MASK & SPI_data_buffer[30];
	lds R24,_SPI_data_buffer+30
	andi R24,62
	sts _RAW_DD_mix_level2,R24
	.dbline 5118
; 	   	  RAW_DD_room_type2 = ROOM_TYPE_MASK & SPI_data_buffer[30];
	lds R24,_SPI_data_buffer+30
	andi R24,192
	sts _RAW_DD_room_type2,R24
	.dbline 5119
; 	   	  }
L1725:
	.dbline 5120
; 	   }
L1687:
	.dbline 5121
; 	if (ProgramNumber == NO3){
	lds R24,_ProgramNumber
	cpi R24,51
	breq X66
	xjmp L1729
X66:
	.dbline 5121
	.dbline 5122
; 	   RAW_DD_dialogue_normalization3 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[17];
	lds R24,_SPI_data_buffer+17
	andi R24,31
	sts _RAW_DD_dialogue_normalization3,R24
	.dbline 5123
; 	   RAW_dolby_bitstream_mode3 = BITSTREAM_MODE_MASK & SPI_data_buffer[16];
	lds R24,_SPI_data_buffer+16
	andi R24,112
	sts _RAW_dolby_bitstream_mode3,R24
	.dbline 5124
; 	   RAW_center_mixlevel3 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[16];
	lds R24,_SPI_data_buffer+16
	andi R24,12
	sts _RAW_center_mixlevel3,R24
	.dbline 5125
; 	   RAW_surround_mixlevel3 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[16];
	lds R24,_SPI_data_buffer+16
	andi R24,3
	sts _RAW_surround_mixlevel3,R24
	.dbline 5126
; 	   RAW_rf_overmodulation3 = RF_OVERMODULATION_MASK & SPI_data_buffer[33];
	lds R24,_SPI_data_buffer+33
	andi R24,128
	sts _RAW_rf_overmodulation3,R24
	.dbline 5127
; 	   RAW_dolby_surround_mode3 = SURROUND_MODE_MASK & SPI_data_buffer[33];
	lds R24,_SPI_data_buffer+33
	andi R24,64
	sts _RAW_dolby_surround_mode3,R24
	.dbline 5129
; 	   
; 	   RAW_begin_gain3_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[96];
	lds R24,_SPI_data_buffer+96
	andi R24,255
	sts _RAW_begin_gain3_1,R24
	.dbline 5130
; 	   RAW_begin_gain3_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[97];
	lds R24,_SPI_data_buffer+97
	andi R24,3
	sts _RAW_begin_gain3_2,R24
	.dbline 5132
; 	   
; 	   RAW_end_gain3_1 = END_GAIN_MASK1 & SPI_data_buffer[114];
	lds R24,_SPI_data_buffer+114
	andi R24,255
	sts _RAW_end_gain3_1,R24
	.dbline 5133
; 	   RAW_end_gain3_2 = END_GAIN_MASK2 & SPI_data_buffer[115];
	lds R24,_SPI_data_buffer+115
	andi R24,3
	sts _RAW_end_gain3_2,R24
	.dbline 5135
; 	   
; 	   RAW_audio_production_info3 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[32];
	lds R24,_SPI_data_buffer+32
	andi R24,1
	sts _RAW_audio_production_info3,R24
	.dbline 5136
; 	   RAW_extra_bitstream_mode1_3 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[48];
	lds R24,_SPI_data_buffer+48
	andi R24,128
	sts _RAW_extra_bitstream_mode1_3,R24
	.dbline 5137
; 	   RAW_extra_bitstream_mode2_3 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[64];
	lds R24,_SPI_data_buffer+64
	andi R24,128
	sts _RAW_extra_bitstream_mode2_3,R24
	.dbline 5139
; 	   
; 	   RAW_original_bitstream3 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[65];
	lds R24,_SPI_data_buffer+65
	andi R24,64
	sts _RAW_original_bitstream3,R24
	.dbline 5140
; 	   RAW_copyright3 = COPYRIGHT_MASK & SPI_data_buffer[65];
	lds R24,_SPI_data_buffer+65
	andi R24,32
	sts _RAW_copyright3,R24
	.dbline 5141
; 	   RAW_DC_highpass_filter3 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[65];
	lds R24,_SPI_data_buffer+65
	andi R24,16
	sts _RAW_DC_highpass_filter3,R24
	.dbline 5142
; 	   RAW_bandwidth_lowpass_filter3 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[65];
	lds R24,_SPI_data_buffer+65
	andi R24,8
	sts _RAW_bandwidth_lowpass_filter3,R24
	.dbline 5143
; 	   RAW_LFE_lowpass_filter3 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[65];
	lds R24,_SPI_data_buffer+65
	andi R24,4
	sts _RAW_LFE_lowpass_filter3,R24
	.dbline 5144
; 	   RAW_surround_3db_attn3 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[65];
	lds R24,_SPI_data_buffer+65
	andi R24,2
	sts _RAW_surround_3db_attn3,R24
	.dbline 5145
; 	   RAW_surround_90_phase_shift3 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[65];
	lds R24,_SPI_data_buffer+65
	andi R24,1
	sts _RAW_surround_90_phase_shift3,R24
	.dbline 5148
; 		  
; 	   
; 	   if (RAW_extra_bitstream_mode1_3 != 0){
	lds R2,_RAW_extra_bitstream_mode1_3
	tst R2
	breq L1751
	.dbline 5148
	.dbline 5150
; 	   	  // bitstream information
; 		  RAW_DD_lt_rt_surround_mix3 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[48];
	lds R24,_SPI_data_buffer+48
	andi R24,56
	sts _RAW_DD_lt_rt_surround_mix3,R24
	.dbline 5151
; 	   	  RAW_DD_lt_rt_center_mix3 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[48];
	lds R24,_SPI_data_buffer+48
	andi R24,7
	sts _RAW_DD_lt_rt_center_mix3,R24
	.dbline 5152
; 	   	  RAW_DD_stereo_downmix3 = STEREO_DOWNMIX_MASK & SPI_data_buffer[49];
	lds R24,_SPI_data_buffer+49
	andi R24,192
	sts _RAW_DD_stereo_downmix3,R24
	.dbline 5153
; 	   	  RAW_DD_lo_ro_center_mix3 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[49];
	lds R24,_SPI_data_buffer+49
	andi R24,7
	sts _RAW_DD_lo_ro_center_mix3,R24
	.dbline 5154
; 	   	  RAW_DD_lo_ro_surround_mix3 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[49];
	lds R24,_SPI_data_buffer+49
	andi R24,56
	sts _RAW_DD_lo_ro_surround_mix3,R24
	.dbline 5155
; 	   	  }
L1751:
	.dbline 5156
; 	   if (RAW_extra_bitstream_mode2_3 != 0){
	lds R2,_RAW_extra_bitstream_mode2_3
	tst R2
	breq L1758
	.dbline 5156
	.dbline 5158
; 	   	  // bitstream #2 information
; 		  RAW_dolby_surround_ex3 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[64];
	lds R24,_SPI_data_buffer+64
	andi R24,96
	sts _RAW_dolby_surround_ex3,R24
	.dbline 5159
; 	   	  RAW_dolby_headphone3 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[64];
	lds R24,_SPI_data_buffer+64
	andi R24,24
	sts _RAW_dolby_headphone3,R24
	.dbline 5160
; 	   	  RAW_ad_converter3 = AD_CONVERTER_MASK & SPI_data_buffer[64];
	lds R24,_SPI_data_buffer+64
	andi R24,4
	sts _RAW_ad_converter3,R24
	.dbline 5161
; 	   	  RAW_dynamic_range_gain_exist3 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[64];
	lds R24,_SPI_data_buffer+64
	andi R24,2
	sts _RAW_dynamic_range_gain_exist3,R24
	.dbline 5162
; 	   	  RAW_compression_gain_exist3 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[64];
	lds R24,_SPI_data_buffer+64
	andi R24,1
	sts _RAW_compression_gain_exist3,R24
	.dbline 5163
; 	   	  RAW_dynamic_range_gain3 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[81];
	lds R24,_SPI_data_buffer+81
	andi R24,255
	sts _RAW_dynamic_range_gain3,R24
	.dbline 5164
; 	   	  RAW_compression_gain3 = COMPRESSION_GAIN_MASK & SPI_data_buffer[80];
	lds R24,_SPI_data_buffer+80
	andi R24,255
	sts _RAW_compression_gain3,R24
	.dbline 5165
; 	   	  }
L1758:
	.dbline 5166
; 	   if (RAW_audio_production_info3 != 0){
	lds R2,_RAW_audio_production_info3
	tst R2
	breq L1767
	.dbline 5166
	.dbline 5168
; 	   	  // audio production information
; 		  RAW_DD_mix_level3 = MIX_LEVEL_MASK & SPI_data_buffer[32];
	lds R24,_SPI_data_buffer+32
	andi R24,62
	sts _RAW_DD_mix_level3,R24
	.dbline 5169
; 	   	  RAW_DD_room_type3 = ROOM_TYPE_MASK & SPI_data_buffer[32];
	lds R24,_SPI_data_buffer+32
	andi R24,192
	sts _RAW_DD_room_type3,R24
	.dbline 5170
; 	   	  }
L1767:
	.dbline 5171
; 	   }
L1729:
	.dbline 5172
; 	if (ProgramNumber == NO4){
	lds R24,_ProgramNumber
	cpi R24,52
	breq X67
	xjmp L1771
X67:
	.dbline 5172
	.dbline 5173
; 	   RAW_DD_dialogue_normalization4 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[19];
	lds R24,_SPI_data_buffer+19
	andi R24,31
	sts _RAW_DD_dialogue_normalization4,R24
	.dbline 5174
; 	   RAW_dolby_bitstream_mode4 = BITSTREAM_MODE_MASK & SPI_data_buffer[18];
	lds R24,_SPI_data_buffer+18
	andi R24,112
	sts _RAW_dolby_bitstream_mode4,R24
	.dbline 5175
; 	   RAW_center_mixlevel4 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[18];
	lds R24,_SPI_data_buffer+18
	andi R24,12
	sts _RAW_center_mixlevel4,R24
	.dbline 5176
; 	   RAW_surround_mixlevel4 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[18];
	lds R24,_SPI_data_buffer+18
	andi R24,3
	sts _RAW_surround_mixlevel4,R24
	.dbline 5177
; 	   RAW_rf_overmodulation4 = RF_OVERMODULATION_MASK & SPI_data_buffer[35];
	lds R24,_SPI_data_buffer+35
	andi R24,128
	sts _RAW_rf_overmodulation4,R24
	.dbline 5178
; 	   RAW_dolby_surround_mode4 = SURROUND_MODE_MASK & SPI_data_buffer[35];
	lds R24,_SPI_data_buffer+35
	andi R24,64
	sts _RAW_dolby_surround_mode4,R24
	.dbline 5180
; 	    
; 	   RAW_begin_gain4_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[98];
	lds R24,_SPI_data_buffer+98
	andi R24,255
	sts _RAW_begin_gain4_1,R24
	.dbline 5181
; 	   RAW_begin_gain4_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[99];
	lds R24,_SPI_data_buffer+99
	andi R24,3
	sts _RAW_begin_gain4_2,R24
	.dbline 5183
; 	   
; 	   RAW_end_gain4_1 = END_GAIN_MASK1 & SPI_data_buffer[116];
	lds R24,_SPI_data_buffer+116
	andi R24,255
	sts _RAW_end_gain4_1,R24
	.dbline 5184
; 	   RAW_end_gain4_2 = END_GAIN_MASK2 & SPI_data_buffer[117];
	lds R24,_SPI_data_buffer+117
	andi R24,3
	sts _RAW_end_gain4_2,R24
	.dbline 5186
; 	   
; 	   RAW_extra_bitstream_mode1_4 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[50];
	lds R24,_SPI_data_buffer+50
	andi R24,128
	sts _RAW_extra_bitstream_mode1_4,R24
	.dbline 5187
; 	   RAW_extra_bitstream_mode2_4 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[66];
	lds R24,_SPI_data_buffer+66
	andi R24,128
	sts _RAW_extra_bitstream_mode2_4,R24
	.dbline 5188
; 	   RAW_audio_production_info4 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[34];
	lds R24,_SPI_data_buffer+34
	andi R24,1
	sts _RAW_audio_production_info4,R24
	.dbline 5190
;   
;    	   RAW_original_bitstream4 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[67];
	lds R24,_SPI_data_buffer+67
	andi R24,64
	sts _RAW_original_bitstream4,R24
	.dbline 5191
; 	   RAW_copyright4 = COPYRIGHT_MASK & SPI_data_buffer[67];
	lds R24,_SPI_data_buffer+67
	andi R24,32
	sts _RAW_copyright4,R24
	.dbline 5192
; 	   RAW_DC_highpass_filter4 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[67];
	lds R24,_SPI_data_buffer+67
	andi R24,16
	sts _RAW_DC_highpass_filter4,R24
	.dbline 5193
; 	   RAW_bandwidth_lowpass_filter4 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[67];
	lds R24,_SPI_data_buffer+67
	andi R24,8
	sts _RAW_bandwidth_lowpass_filter4,R24
	.dbline 5194
; 	   RAW_LFE_lowpass_filter4 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[67];
	lds R24,_SPI_data_buffer+67
	andi R24,4
	sts _RAW_LFE_lowpass_filter4,R24
	.dbline 5195
; 	   RAW_surround_3db_attn4 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[67];
	lds R24,_SPI_data_buffer+67
	andi R24,2
	sts _RAW_surround_3db_attn4,R24
	.dbline 5196
; 	   RAW_surround_90_phase_shift4 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[67];
	lds R24,_SPI_data_buffer+67
	andi R24,1
	sts _RAW_surround_90_phase_shift4,R24
	.dbline 5198
; 	   	  
; 	   if (RAW_extra_bitstream_mode1_4 != 0){
	lds R2,_RAW_extra_bitstream_mode1_4
	tst R2
	breq L1793
	.dbline 5198
	.dbline 5200
; 	   	  // bitstream information
; 		  RAW_DD_lt_rt_surround_mix4 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[50];
	lds R24,_SPI_data_buffer+50
	andi R24,56
	sts _RAW_DD_lt_rt_surround_mix4,R24
	.dbline 5201
; 	   	  RAW_DD_lt_rt_center_mix4 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[50];
	lds R24,_SPI_data_buffer+50
	andi R24,7
	sts _RAW_DD_lt_rt_center_mix4,R24
	.dbline 5202
; 	   	  RAW_DD_stereo_downmix4 = STEREO_DOWNMIX_MASK & SPI_data_buffer[51];
	lds R24,_SPI_data_buffer+51
	andi R24,192
	sts _RAW_DD_stereo_downmix4,R24
	.dbline 5203
; 	   	  RAW_DD_lo_ro_center_mix4 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[51];
	lds R24,_SPI_data_buffer+51
	andi R24,7
	sts _RAW_DD_lo_ro_center_mix4,R24
	.dbline 5204
; 	   	  RAW_DD_lo_ro_surround_mix4 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[51];
	lds R24,_SPI_data_buffer+51
	andi R24,56
	sts _RAW_DD_lo_ro_surround_mix4,R24
	.dbline 5205
; 	   	  }
L1793:
	.dbline 5206
; 	   if (RAW_extra_bitstream_mode2_4 != 0){
	lds R2,_RAW_extra_bitstream_mode2_4
	tst R2
	breq L1800
	.dbline 5206
	.dbline 5208
; 	   	  // bitstream #2 information
; 		  RAW_dolby_surround_ex4 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[66];
	lds R24,_SPI_data_buffer+66
	andi R24,96
	sts _RAW_dolby_surround_ex4,R24
	.dbline 5209
; 	   	  RAW_dolby_headphone4 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[66];
	lds R24,_SPI_data_buffer+66
	andi R24,24
	sts _RAW_dolby_headphone4,R24
	.dbline 5210
; 	   	  RAW_ad_converter4 = AD_CONVERTER_MASK & SPI_data_buffer[66];
	lds R24,_SPI_data_buffer+66
	andi R24,4
	sts _RAW_ad_converter4,R24
	.dbline 5211
; 	   	  RAW_dynamic_range_gain_exist4 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[66];
	lds R24,_SPI_data_buffer+66
	andi R24,2
	sts _RAW_dynamic_range_gain_exist4,R24
	.dbline 5212
; 	   	  RAW_compression_gain_exist4 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[66];
	lds R24,_SPI_data_buffer+66
	andi R24,1
	sts _RAW_compression_gain_exist4,R24
	.dbline 5213
; 	   	  RAW_dynamic_range_gain4 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[83];
	lds R24,_SPI_data_buffer+83
	andi R24,255
	sts _RAW_dynamic_range_gain4,R24
	.dbline 5214
; 	   	  RAW_compression_gain4 = COMPRESSION_GAIN_MASK & SPI_data_buffer[82];
	lds R24,_SPI_data_buffer+82
	andi R24,255
	sts _RAW_compression_gain4,R24
	.dbline 5215
; 	   	  }
L1800:
	.dbline 5216
; 	   if (RAW_audio_production_info4 != 0){
	lds R2,_RAW_audio_production_info4
	tst R2
	breq L1809
	.dbline 5216
	.dbline 5218
; 	   	  // audio production information
; 		  RAW_DD_mix_level4 = MIX_LEVEL_MASK & SPI_data_buffer[34];
	lds R24,_SPI_data_buffer+34
	andi R24,62
	sts _RAW_DD_mix_level4,R24
	.dbline 5219
; 	   	  RAW_DD_room_type4 = ROOM_TYPE_MASK & SPI_data_buffer[34];
	lds R24,_SPI_data_buffer+34
	andi R24,192
	sts _RAW_DD_room_type4,R24
	.dbline 5220
; 	   	  }
L1809:
	.dbline 5221
; 	   }
L1771:
	.dbline 5222
; 	if (ProgramNumber == NO5){
	lds R24,_ProgramNumber
	cpi R24,53
	breq X68
	xjmp L1813
X68:
	.dbline 5222
	.dbline 5223
; 	   RAW_DD_dialogue_normalization5 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[21];
	lds R24,_SPI_data_buffer+21
	andi R24,31
	sts _RAW_DD_dialogue_normalization5,R24
	.dbline 5224
; 	   RAW_dolby_bitstream_mode5 = BITSTREAM_MODE_MASK & SPI_data_buffer[20];
	lds R24,_SPI_data_buffer+20
	andi R24,112
	sts _RAW_dolby_bitstream_mode5,R24
	.dbline 5225
; 	   RAW_center_mixlevel5 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[20];
	lds R24,_SPI_data_buffer+20
	andi R24,12
	sts _RAW_center_mixlevel5,R24
	.dbline 5226
; 	   RAW_surround_mixlevel5 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[20];
	lds R24,_SPI_data_buffer+20
	andi R24,3
	sts _RAW_surround_mixlevel5,R24
	.dbline 5227
; 	   RAW_rf_overmodulation5 = RF_OVERMODULATION_MASK & SPI_data_buffer[37];
	lds R24,_SPI_data_buffer+37
	andi R24,128
	sts _RAW_rf_overmodulation5,R24
	.dbline 5228
; 	   RAW_dolby_surround_mode5 = SURROUND_MODE_MASK & SPI_data_buffer[37];
	lds R24,_SPI_data_buffer+37
	andi R24,64
	sts _RAW_dolby_surround_mode5,R24
	.dbline 5230
; 	   
; 	   RAW_begin_gain5_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[100];
	lds R24,_SPI_data_buffer+100
	andi R24,255
	sts _RAW_begin_gain5_1,R24
	.dbline 5231
; 	   RAW_begin_gain5_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[101];
	lds R24,_SPI_data_buffer+101
	andi R24,3
	sts _RAW_begin_gain5_2,R24
	.dbline 5233
; 	   
; 	   RAW_end_gain5_1 = END_GAIN_MASK1 & SPI_data_buffer[118];
	lds R24,_SPI_data_buffer+118
	andi R24,255
	sts _RAW_end_gain5_1,R24
	.dbline 5234
; 	   RAW_end_gain5_2 = END_GAIN_MASK2 & SPI_data_buffer[119];
	lds R24,_SPI_data_buffer+119
	andi R24,3
	sts _RAW_end_gain5_2,R24
	.dbline 5236
; 	   
; 	   RAW_audio_production_info5 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[36];
	lds R24,_SPI_data_buffer+36
	andi R24,1
	sts _RAW_audio_production_info5,R24
	.dbline 5237
; 	   RAW_extra_bitstream_mode1_5 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[52];
	lds R24,_SPI_data_buffer+52
	andi R24,128
	sts _RAW_extra_bitstream_mode1_5,R24
	.dbline 5238
; 	   RAW_extra_bitstream_mode2_5 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[68];
	lds R24,_SPI_data_buffer+68
	andi R24,128
	sts _RAW_extra_bitstream_mode2_5,R24
	.dbline 5240
; 	   
; 	   RAW_original_bitstream5 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[69];
	lds R24,_SPI_data_buffer+69
	andi R24,64
	sts _RAW_original_bitstream5,R24
	.dbline 5241
; 	   RAW_copyright5 = COPYRIGHT_MASK & SPI_data_buffer[69];
	lds R24,_SPI_data_buffer+69
	andi R24,32
	sts _RAW_copyright5,R24
	.dbline 5242
; 	   RAW_DC_highpass_filter5 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[69];
	lds R24,_SPI_data_buffer+69
	andi R24,16
	sts _RAW_DC_highpass_filter5,R24
	.dbline 5243
; 	   RAW_bandwidth_lowpass_filter5 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[69];
	lds R24,_SPI_data_buffer+69
	andi R24,8
	sts _RAW_bandwidth_lowpass_filter5,R24
	.dbline 5244
; 	   RAW_LFE_lowpass_filter5 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[69];
	lds R24,_SPI_data_buffer+69
	andi R24,4
	sts _RAW_LFE_lowpass_filter5,R24
	.dbline 5245
; 	   RAW_surround_3db_attn5 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[69];
	lds R24,_SPI_data_buffer+69
	andi R24,2
	sts _RAW_surround_3db_attn5,R24
	.dbline 5246
; 	   RAW_surround_90_phase_shift5 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[69];
	lds R24,_SPI_data_buffer+69
	andi R24,1
	sts _RAW_surround_90_phase_shift5,R24
	.dbline 5248
; 	   
; 	   if (RAW_extra_bitstream_mode1_5 != 0){
	lds R2,_RAW_extra_bitstream_mode1_5
	tst R2
	breq L1835
	.dbline 5248
	.dbline 5250
; 	   	  // bitstream information
; 		  RAW_DD_lt_rt_surround_mix5 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[52];
	lds R24,_SPI_data_buffer+52
	andi R24,56
	sts _RAW_DD_lt_rt_surround_mix5,R24
	.dbline 5251
; 	   	  RAW_DD_lt_rt_center_mix5 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[52];
	lds R24,_SPI_data_buffer+52
	andi R24,7
	sts _RAW_DD_lt_rt_center_mix5,R24
	.dbline 5252
; 	   	  RAW_DD_stereo_downmix5 = STEREO_DOWNMIX_MASK & SPI_data_buffer[53];
	lds R24,_SPI_data_buffer+53
	andi R24,192
	sts _RAW_DD_stereo_downmix5,R24
	.dbline 5253
; 	   	  RAW_DD_lo_ro_center_mix5 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[53];
	lds R24,_SPI_data_buffer+53
	andi R24,7
	sts _RAW_DD_lo_ro_center_mix5,R24
	.dbline 5254
; 	   	  RAW_DD_lo_ro_surround_mix5 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[53];
	lds R24,_SPI_data_buffer+53
	andi R24,56
	sts _RAW_DD_lo_ro_surround_mix5,R24
	.dbline 5255
; 	   	  }
L1835:
	.dbline 5256
; 	   if (RAW_extra_bitstream_mode2_5 != 0){
	lds R2,_RAW_extra_bitstream_mode2_5
	tst R2
	breq L1842
	.dbline 5256
	.dbline 5258
; 	   	  // bitstream #2 information
; 		  RAW_dolby_surround_ex5 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[68];
	lds R24,_SPI_data_buffer+68
	andi R24,96
	sts _RAW_dolby_surround_ex5,R24
	.dbline 5259
; 	   	  RAW_dolby_headphone5 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[68];
	lds R24,_SPI_data_buffer+68
	andi R24,24
	sts _RAW_dolby_headphone5,R24
	.dbline 5260
; 	   	  RAW_ad_converter5 = AD_CONVERTER_MASK & SPI_data_buffer[68];
	lds R24,_SPI_data_buffer+68
	andi R24,4
	sts _RAW_ad_converter5,R24
	.dbline 5261
; 	   	  RAW_dynamic_range_gain_exist5 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[68];
	lds R24,_SPI_data_buffer+68
	andi R24,2
	sts _RAW_dynamic_range_gain_exist5,R24
	.dbline 5262
; 	   	  RAW_compression_gain_exist5 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[68];
	lds R24,_SPI_data_buffer+68
	andi R24,1
	sts _RAW_compression_gain_exist5,R24
	.dbline 5263
; 	   	  RAW_dynamic_range_gain5 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[85];
	lds R24,_SPI_data_buffer+85
	andi R24,255
	sts _RAW_dynamic_range_gain5,R24
	.dbline 5264
; 	   	  RAW_compression_gain5 = COMPRESSION_GAIN_MASK & SPI_data_buffer[84];
	lds R24,_SPI_data_buffer+84
	andi R24,255
	sts _RAW_compression_gain5,R24
	.dbline 5265
; 	   	  }
L1842:
	.dbline 5266
; 	   if (RAW_audio_production_info5 != 0){
	lds R2,_RAW_audio_production_info5
	tst R2
	breq L1851
	.dbline 5266
	.dbline 5268
; 	   	  // audio production information
; 		  RAW_DD_mix_level5 = MIX_LEVEL_MASK & SPI_data_buffer[36];
	lds R24,_SPI_data_buffer+36
	andi R24,62
	sts _RAW_DD_mix_level5,R24
	.dbline 5269
; 	   	  RAW_DD_room_type5 = ROOM_TYPE_MASK & SPI_data_buffer[36];
	lds R24,_SPI_data_buffer+36
	andi R24,192
	sts _RAW_DD_room_type5,R24
	.dbline 5270
; 	   	  }
L1851:
	.dbline 5271
; 	   }
L1813:
	.dbline 5272
; 	if (ProgramNumber == NO6){
	lds R24,_ProgramNumber
	cpi R24,54
	breq X69
	xjmp L1855
X69:
	.dbline 5272
	.dbline 5273
; 	   RAW_DD_dialogue_normalization6 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[23];
	lds R24,_SPI_data_buffer+23
	andi R24,31
	sts _RAW_DD_dialogue_normalization6,R24
	.dbline 5274
; 	   RAW_dolby_bitstream_mode6 = BITSTREAM_MODE_MASK & SPI_data_buffer[22];
	lds R24,_SPI_data_buffer+22
	andi R24,112
	sts _RAW_dolby_bitstream_mode6,R24
	.dbline 5275
; 	   RAW_center_mixlevel6 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[22];
	lds R24,_SPI_data_buffer+22
	andi R24,12
	sts _RAW_center_mixlevel6,R24
	.dbline 5276
; 	   RAW_surround_mixlevel6 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[22];
	lds R24,_SPI_data_buffer+22
	andi R24,3
	sts _RAW_surround_mixlevel6,R24
	.dbline 5277
; 	   RAW_rf_overmodulation6 = RF_OVERMODULATION_MASK & SPI_data_buffer[39];
	lds R24,_SPI_data_buffer+39
	andi R24,128
	sts _RAW_rf_overmodulation6,R24
	.dbline 5278
; 	   RAW_dolby_surround_mode6 = SURROUND_MODE_MASK & SPI_data_buffer[39];
	lds R24,_SPI_data_buffer+39
	andi R24,64
	sts _RAW_dolby_surround_mode6,R24
	.dbline 5280
; 	   
; 	   RAW_begin_gain6_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[102];
	lds R24,_SPI_data_buffer+102
	andi R24,255
	sts _RAW_begin_gain6_1,R24
	.dbline 5281
; 	   RAW_begin_gain6_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[103];
	lds R24,_SPI_data_buffer+103
	andi R24,3
	sts _RAW_begin_gain6_2,R24
	.dbline 5283
; 	   
; 	   RAW_end_gain6_1 = END_GAIN_MASK1 & SPI_data_buffer[120];
	lds R24,_SPI_data_buffer+120
	andi R24,255
	sts _RAW_end_gain6_1,R24
	.dbline 5284
; 	   RAW_end_gain6_2 = END_GAIN_MASK2 & SPI_data_buffer[121];
	lds R24,_SPI_data_buffer+121
	andi R24,3
	sts _RAW_end_gain6_2,R24
	.dbline 5286
; 	   
; 	   RAW_audio_production_info6 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[38];
	lds R24,_SPI_data_buffer+38
	andi R24,1
	sts _RAW_audio_production_info6,R24
	.dbline 5287
; 	   RAW_extra_bitstream_mode1_6 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[54];
	lds R24,_SPI_data_buffer+54
	andi R24,128
	sts _RAW_extra_bitstream_mode1_6,R24
	.dbline 5288
; 	   RAW_extra_bitstream_mode2_6 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[70];
	lds R24,_SPI_data_buffer+70
	andi R24,128
	sts _RAW_extra_bitstream_mode2_6,R24
	.dbline 5290
; 	   
; 	   RAW_original_bitstream6 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[71];
	lds R24,_SPI_data_buffer+71
	andi R24,64
	sts _RAW_original_bitstream6,R24
	.dbline 5291
; 	   RAW_copyright6 = COPYRIGHT_MASK & SPI_data_buffer[71];
	lds R24,_SPI_data_buffer+71
	andi R24,32
	sts _RAW_copyright6,R24
	.dbline 5292
; 	   RAW_DC_highpass_filter6 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[71];
	lds R24,_SPI_data_buffer+71
	andi R24,16
	sts _RAW_DC_highpass_filter6,R24
	.dbline 5293
; 	   RAW_bandwidth_lowpass_filter6 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[71];
	lds R24,_SPI_data_buffer+71
	andi R24,8
	sts _RAW_bandwidth_lowpass_filter6,R24
	.dbline 5294
; 	   RAW_LFE_lowpass_filter6 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[71];
	lds R24,_SPI_data_buffer+71
	andi R24,4
	sts _RAW_LFE_lowpass_filter6,R24
	.dbline 5295
; 	   RAW_surround_3db_attn6 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[71];
	lds R24,_SPI_data_buffer+71
	andi R24,2
	sts _RAW_surround_3db_attn6,R24
	.dbline 5296
; 	   RAW_surround_90_phase_shift6 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[71];
	lds R24,_SPI_data_buffer+71
	andi R24,1
	sts _RAW_surround_90_phase_shift6,R24
	.dbline 5298
; 		
; 	   if (RAW_extra_bitstream_mode1_6 != 0){
	lds R2,_RAW_extra_bitstream_mode1_6
	tst R2
	breq L1877
	.dbline 5298
	.dbline 5300
; 	   	  // bitstream information
; 		  RAW_DD_lt_rt_surround_mix6 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[54];
	lds R24,_SPI_data_buffer+54
	andi R24,56
	sts _RAW_DD_lt_rt_surround_mix6,R24
	.dbline 5301
; 	   	  RAW_DD_lt_rt_center_mix6 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[54];
	lds R24,_SPI_data_buffer+54
	andi R24,7
	sts _RAW_DD_lt_rt_center_mix6,R24
	.dbline 5302
; 	   	  RAW_DD_stereo_downmix6 = STEREO_DOWNMIX_MASK & SPI_data_buffer[55];
	lds R24,_SPI_data_buffer+55
	andi R24,192
	sts _RAW_DD_stereo_downmix6,R24
	.dbline 5303
; 	   	  RAW_DD_lo_ro_center_mix6 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[55];
	lds R24,_SPI_data_buffer+55
	andi R24,7
	sts _RAW_DD_lo_ro_center_mix6,R24
	.dbline 5304
; 	   	  RAW_DD_lo_ro_surround_mix6 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[55];
	lds R24,_SPI_data_buffer+55
	andi R24,56
	sts _RAW_DD_lo_ro_surround_mix6,R24
	.dbline 5305
; 	   	  }
L1877:
	.dbline 5306
; 	   if (RAW_extra_bitstream_mode2_6 != 0){
	lds R2,_RAW_extra_bitstream_mode2_6
	tst R2
	breq L1884
	.dbline 5306
	.dbline 5308
; 	   	  // bitstream #2 information
; 		  RAW_dolby_surround_ex6 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[70];
	lds R24,_SPI_data_buffer+70
	andi R24,96
	sts _RAW_dolby_surround_ex6,R24
	.dbline 5309
; 	   	  RAW_dolby_headphone6 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[70];
	lds R24,_SPI_data_buffer+70
	andi R24,24
	sts _RAW_dolby_headphone6,R24
	.dbline 5310
; 	   	  RAW_ad_converter6 = AD_CONVERTER_MASK & SPI_data_buffer[70];
	lds R24,_SPI_data_buffer+70
	andi R24,4
	sts _RAW_ad_converter6,R24
	.dbline 5311
; 	   	  RAW_dynamic_range_gain_exist6 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[70];
	lds R24,_SPI_data_buffer+70
	andi R24,2
	sts _RAW_dynamic_range_gain_exist6,R24
	.dbline 5312
; 	   	  RAW_compression_gain_exist6 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[70];
	lds R24,_SPI_data_buffer+70
	andi R24,1
	sts _RAW_compression_gain_exist6,R24
	.dbline 5313
; 	   	  RAW_dynamic_range_gain6 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[87];
	lds R24,_SPI_data_buffer+87
	andi R24,255
	sts _RAW_dynamic_range_gain6,R24
	.dbline 5314
; 	   	  RAW_compression_gain6 = COMPRESSION_GAIN_MASK & SPI_data_buffer[86];
	lds R24,_SPI_data_buffer+86
	andi R24,255
	sts _RAW_compression_gain6,R24
	.dbline 5315
; 	   	  }
L1884:
	.dbline 5316
; 	   if (RAW_audio_production_info6 != 0){
	lds R2,_RAW_audio_production_info6
	tst R2
	breq L1893
	.dbline 5316
	.dbline 5318
; 	   	  // audio production information
; 		  RAW_DD_mix_level6 = MIX_LEVEL_MASK & SPI_data_buffer[38];
	lds R24,_SPI_data_buffer+38
	andi R24,62
	sts _RAW_DD_mix_level6,R24
	.dbline 5319
; 	   	  RAW_DD_room_type6 = ROOM_TYPE_MASK & SPI_data_buffer[38];
	lds R24,_SPI_data_buffer+38
	andi R24,192
	sts _RAW_DD_room_type6,R24
	.dbline 5320
; 	   	  }
L1893:
	.dbline 5321
; 	   }
L1855:
	.dbline 5322
; 	if (ProgramNumber == NO7){
	lds R24,_ProgramNumber
	cpi R24,55
	breq X70
	xjmp L1897
X70:
	.dbline 5322
	.dbline 5323
; 	   RAW_DD_dialogue_normalization7 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[25];
	lds R24,_SPI_data_buffer+25
	andi R24,31
	sts _RAW_DD_dialogue_normalization7,R24
	.dbline 5324
; 	   RAW_dolby_bitstream_mode7 = BITSTREAM_MODE_MASK & SPI_data_buffer[24];
	lds R24,_SPI_data_buffer+24
	andi R24,112
	sts _RAW_dolby_bitstream_mode7,R24
	.dbline 5325
; 	   RAW_center_mixlevel7 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[24];
	lds R24,_SPI_data_buffer+24
	andi R24,12
	sts _RAW_center_mixlevel7,R24
	.dbline 5326
; 	   RAW_surround_mixlevel7 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[24];
	lds R24,_SPI_data_buffer+24
	andi R24,3
	sts _RAW_surround_mixlevel7,R24
	.dbline 5327
; 	   RAW_rf_overmodulation7 = RF_OVERMODULATION_MASK & SPI_data_buffer[41];
	lds R24,_SPI_data_buffer+41
	andi R24,128
	sts _RAW_rf_overmodulation7,R24
	.dbline 5328
; 	   RAW_dolby_surround_mode7 = SURROUND_MODE_MASK & SPI_data_buffer[41];
	lds R24,_SPI_data_buffer+41
	andi R24,64
	sts _RAW_dolby_surround_mode7,R24
	.dbline 5330
; 	   
; 	   RAW_begin_gain7_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[104];
	lds R24,_SPI_data_buffer+104
	andi R24,255
	sts _RAW_begin_gain7_1,R24
	.dbline 5331
; 	   RAW_begin_gain7_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[105];
	lds R24,_SPI_data_buffer+105
	andi R24,3
	sts _RAW_begin_gain7_2,R24
	.dbline 5333
; 	   
; 	   RAW_end_gain7_1 = END_GAIN_MASK1 & SPI_data_buffer[122];
	lds R24,_SPI_data_buffer+122
	andi R24,255
	sts _RAW_end_gain7_1,R24
	.dbline 5334
; 	   RAW_end_gain7_2 = END_GAIN_MASK2 & SPI_data_buffer[123];
	lds R24,_SPI_data_buffer+123
	andi R24,3
	sts _RAW_end_gain7_2,R24
	.dbline 5336
; 	   
; 	   RAW_audio_production_info7 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[40];
	lds R24,_SPI_data_buffer+40
	andi R24,1
	sts _RAW_audio_production_info7,R24
	.dbline 5337
; 	   RAW_extra_bitstream_mode1_7 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[56];
	lds R24,_SPI_data_buffer+56
	andi R24,128
	sts _RAW_extra_bitstream_mode1_7,R24
	.dbline 5338
; 	   RAW_extra_bitstream_mode2_7 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[72];
	lds R24,_SPI_data_buffer+72
	andi R24,128
	sts _RAW_extra_bitstream_mode2_7,R24
	.dbline 5340
; 	   
; 	   RAW_original_bitstream7 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[73];
	lds R24,_SPI_data_buffer+73
	andi R24,64
	sts _RAW_original_bitstream7,R24
	.dbline 5341
; 	   RAW_copyright7 = COPYRIGHT_MASK & SPI_data_buffer[73];
	lds R24,_SPI_data_buffer+73
	andi R24,32
	sts _RAW_copyright7,R24
	.dbline 5342
; 	   RAW_DC_highpass_filter7 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[73];
	lds R24,_SPI_data_buffer+73
	andi R24,16
	sts _RAW_DC_highpass_filter7,R24
	.dbline 5343
; 	   RAW_bandwidth_lowpass_filter7 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[73];
	lds R24,_SPI_data_buffer+73
	andi R24,8
	sts _RAW_bandwidth_lowpass_filter7,R24
	.dbline 5344
; 	   RAW_LFE_lowpass_filter7 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[73];
	lds R24,_SPI_data_buffer+73
	andi R24,4
	sts _RAW_LFE_lowpass_filter7,R24
	.dbline 5345
; 	   RAW_surround_3db_attn7 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[73];
	lds R24,_SPI_data_buffer+73
	andi R24,2
	sts _RAW_surround_3db_attn7,R24
	.dbline 5346
; 	   RAW_surround_90_phase_shift7 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[73];
	lds R24,_SPI_data_buffer+73
	andi R24,1
	sts _RAW_surround_90_phase_shift7,R24
	.dbline 5348
; 	   
; 	   if (RAW_extra_bitstream_mode1_7 != 0){
	lds R2,_RAW_extra_bitstream_mode1_7
	tst R2
	breq L1919
	.dbline 5348
	.dbline 5350
; 	   	  // bitstream information
; 		  RAW_DD_lt_rt_surround_mix7 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[56];
	lds R24,_SPI_data_buffer+56
	andi R24,56
	sts _RAW_DD_lt_rt_surround_mix7,R24
	.dbline 5351
; 	   	  RAW_DD_lt_rt_center_mix7 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[56];
	lds R24,_SPI_data_buffer+56
	andi R24,7
	sts _RAW_DD_lt_rt_center_mix7,R24
	.dbline 5352
; 	   	  RAW_DD_stereo_downmix7 = STEREO_DOWNMIX_MASK & SPI_data_buffer[57];
	lds R24,_SPI_data_buffer+57
	andi R24,192
	sts _RAW_DD_stereo_downmix7,R24
	.dbline 5353
; 	   	  RAW_DD_lo_ro_center_mix7 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[57];
	lds R24,_SPI_data_buffer+57
	andi R24,7
	sts _RAW_DD_lo_ro_center_mix7,R24
	.dbline 5354
; 	   	  RAW_DD_lo_ro_surround_mix7 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[57];
	lds R24,_SPI_data_buffer+57
	andi R24,56
	sts _RAW_DD_lo_ro_surround_mix7,R24
	.dbline 5355
; 	   	  }
L1919:
	.dbline 5356
; 	  if (RAW_extra_bitstream_mode2_7 != 0){
	lds R2,_RAW_extra_bitstream_mode2_7
	tst R2
	breq L1926
	.dbline 5356
	.dbline 5358
; 	   	  // bitstream #2 information
; 		  RAW_dolby_surround_ex7 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[72];
	lds R24,_SPI_data_buffer+72
	andi R24,96
	sts _RAW_dolby_surround_ex7,R24
	.dbline 5359
; 	   	  RAW_dolby_headphone7 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[72];
	lds R24,_SPI_data_buffer+72
	andi R24,24
	sts _RAW_dolby_headphone7,R24
	.dbline 5360
; 	   	  RAW_ad_converter7 = AD_CONVERTER_MASK & SPI_data_buffer[72];
	lds R24,_SPI_data_buffer+72
	andi R24,4
	sts _RAW_ad_converter7,R24
	.dbline 5361
; 	   	  RAW_dynamic_range_gain_exist7 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[72];
	lds R24,_SPI_data_buffer+72
	andi R24,2
	sts _RAW_dynamic_range_gain_exist7,R24
	.dbline 5362
; 	   	  RAW_compression_gain_exist7 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[72];
	lds R24,_SPI_data_buffer+72
	andi R24,1
	sts _RAW_compression_gain_exist7,R24
	.dbline 5363
; 	   	  RAW_dynamic_range_gain7 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[89];
	lds R24,_SPI_data_buffer+89
	andi R24,255
	sts _RAW_dynamic_range_gain7,R24
	.dbline 5364
; 	   	  RAW_compression_gain7 = COMPRESSION_GAIN_MASK & SPI_data_buffer[88];
	lds R24,_SPI_data_buffer+88
	andi R24,255
	sts _RAW_compression_gain7,R24
	.dbline 5365
; 	   	  }
L1926:
	.dbline 5366
; 	    if (RAW_audio_production_info7 != 0){
	lds R2,_RAW_audio_production_info7
	tst R2
	breq L1935
	.dbline 5366
	.dbline 5368
; 	   	  // audio production information
; 		  RAW_DD_mix_level7 = MIX_LEVEL_MASK & SPI_data_buffer[40];
	lds R24,_SPI_data_buffer+40
	andi R24,62
	sts _RAW_DD_mix_level7,R24
	.dbline 5369
; 	   	  RAW_DD_room_type7 = ROOM_TYPE_MASK & SPI_data_buffer[40];
	lds R24,_SPI_data_buffer+40
	andi R24,192
	sts _RAW_DD_room_type7,R24
	.dbline 5370
; 	   	  }
L1935:
	.dbline 5371
; 	   }
L1897:
	.dbline 5372
; 	if (ProgramNumber == NO8){
	lds R24,_ProgramNumber
	cpi R24,56
	breq X71
	xjmp L1939
X71:
	.dbline 5372
	.dbline 5373
; 	   RAW_DD_dialogue_normalization8 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[27];
	lds R24,_SPI_data_buffer+27
	andi R24,31
	sts _RAW_DD_dialogue_normalization8,R24
	.dbline 5374
; 	   RAW_dolby_bitstream_mode8 = BITSTREAM_MODE_MASK & SPI_data_buffer[26];
	lds R24,_SPI_data_buffer+26
	andi R24,112
	sts _RAW_dolby_bitstream_mode8,R24
	.dbline 5375
; 	   RAW_center_mixlevel8 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[26];
	lds R24,_SPI_data_buffer+26
	andi R24,12
	sts _RAW_center_mixlevel8,R24
	.dbline 5376
; 	   RAW_surround_mixlevel8 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[26];
	lds R24,_SPI_data_buffer+26
	andi R24,3
	sts _RAW_surround_mixlevel8,R24
	.dbline 5377
; 	   RAW_rf_overmodulation8 = RF_OVERMODULATION_MASK & SPI_data_buffer[43];
	lds R24,_SPI_data_buffer+43
	andi R24,128
	sts _RAW_rf_overmodulation8,R24
	.dbline 5378
; 	   RAW_dolby_surround_mode8 = SURROUND_MODE_MASK & SPI_data_buffer[43];
	lds R24,_SPI_data_buffer+43
	andi R24,64
	sts _RAW_dolby_surround_mode8,R24
	.dbline 5380
; 	   
; 	   RAW_begin_gain8_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[106];
	lds R24,_SPI_data_buffer+106
	andi R24,255
	sts _RAW_begin_gain8_1,R24
	.dbline 5381
; 	   RAW_begin_gain8_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[107];
	lds R24,_SPI_data_buffer+107
	andi R24,3
	sts _RAW_begin_gain8_2,R24
	.dbline 5383
; 	   
; 	   RAW_end_gain8_1 = END_GAIN_MASK1 & SPI_data_buffer[124];
	lds R24,_SPI_data_buffer+124
	andi R24,255
	sts _RAW_end_gain8_1,R24
	.dbline 5384
; 	   RAW_end_gain8_2 = END_GAIN_MASK2 & SPI_data_buffer[125];
	lds R24,_SPI_data_buffer+125
	andi R24,3
	sts _RAW_end_gain8_2,R24
	.dbline 5386
; 	   
; 	   RAW_audio_production_info8 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[42];
	lds R24,_SPI_data_buffer+42
	andi R24,1
	sts _RAW_audio_production_info8,R24
	.dbline 5387
; 	   RAW_extra_bitstream_mode1_8 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[58];
	lds R24,_SPI_data_buffer+58
	andi R24,128
	sts _RAW_extra_bitstream_mode1_8,R24
	.dbline 5388
; 	   RAW_extra_bitstream_mode2_8 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[74];
	lds R24,_SPI_data_buffer+74
	andi R24,128
	sts _RAW_extra_bitstream_mode2_8,R24
	.dbline 5390
; 	   
; 	   RAW_original_bitstream8 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[75];
	lds R24,_SPI_data_buffer+75
	andi R24,64
	sts _RAW_original_bitstream8,R24
	.dbline 5391
; 	   RAW_copyright8 = COPYRIGHT_MASK & SPI_data_buffer[75];
	lds R24,_SPI_data_buffer+75
	andi R24,32
	sts _RAW_copyright8,R24
	.dbline 5392
; 	   RAW_DC_highpass_filter8 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[75];
	lds R24,_SPI_data_buffer+75
	andi R24,16
	sts _RAW_DC_highpass_filter8,R24
	.dbline 5393
; 	   RAW_bandwidth_lowpass_filter8 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[75];
	lds R24,_SPI_data_buffer+75
	andi R24,8
	sts _RAW_bandwidth_lowpass_filter8,R24
	.dbline 5394
; 	   RAW_LFE_lowpass_filter8 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[75];
	lds R24,_SPI_data_buffer+75
	andi R24,4
	sts _RAW_LFE_lowpass_filter8,R24
	.dbline 5395
; 	   RAW_surround_3db_attn8 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[75];
	lds R24,_SPI_data_buffer+75
	andi R24,2
	sts _RAW_surround_3db_attn8,R24
	.dbline 5396
; 	   RAW_surround_90_phase_shift8 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[75];
	lds R24,_SPI_data_buffer+75
	andi R24,1
	sts _RAW_surround_90_phase_shift8,R24
	.dbline 5398
; 	   
; 	   if (RAW_extra_bitstream_mode1_8 != 0){
	lds R2,_RAW_extra_bitstream_mode1_8
	tst R2
	breq L1961
	.dbline 5398
	.dbline 5400
; 	   	  // bitstream information
; 		  RAW_DD_lt_rt_surround_mix8 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[58];
	lds R24,_SPI_data_buffer+58
	andi R24,56
	sts _RAW_DD_lt_rt_surround_mix8,R24
	.dbline 5401
; 	   	  RAW_DD_lt_rt_center_mix8 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[58];
	lds R24,_SPI_data_buffer+58
	andi R24,7
	sts _RAW_DD_lt_rt_center_mix8,R24
	.dbline 5402
; 	   	  RAW_DD_stereo_downmix8 = STEREO_DOWNMIX_MASK & SPI_data_buffer[59];
	lds R24,_SPI_data_buffer+59
	andi R24,192
	sts _RAW_DD_stereo_downmix8,R24
	.dbline 5403
; 	   	  RAW_DD_lo_ro_center_mix8 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[59];
	lds R24,_SPI_data_buffer+59
	andi R24,7
	sts _RAW_DD_lo_ro_center_mix8,R24
	.dbline 5404
; 	   	  RAW_DD_lo_ro_surround_mix8 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[59];
	lds R24,_SPI_data_buffer+59
	andi R24,56
	sts _RAW_DD_lo_ro_surround_mix8,R24
	.dbline 5405
; 	   	  }
L1961:
	.dbline 5406
; 	   if (RAW_extra_bitstream_mode2_8 != 0){
	lds R2,_RAW_extra_bitstream_mode2_8
	tst R2
	breq L1968
	.dbline 5406
	.dbline 5408
; 	   	  // bitstream #2 information
; 		  RAW_dolby_surround_ex8 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[74];
	lds R24,_SPI_data_buffer+74
	andi R24,96
	sts _RAW_dolby_surround_ex8,R24
	.dbline 5409
; 	   	  RAW_dolby_headphone8 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[74];
	lds R24,_SPI_data_buffer+74
	andi R24,24
	sts _RAW_dolby_headphone8,R24
	.dbline 5410
; 	   	  RAW_ad_converter8 = AD_CONVERTER_MASK & SPI_data_buffer[74];
	lds R24,_SPI_data_buffer+74
	andi R24,4
	sts _RAW_ad_converter8,R24
	.dbline 5411
; 	   	  RAW_dynamic_range_gain_exist8 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[74];
	lds R24,_SPI_data_buffer+74
	andi R24,2
	sts _RAW_dynamic_range_gain_exist8,R24
	.dbline 5412
; 	   	  RAW_compression_gain_exist8 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[74];
	lds R24,_SPI_data_buffer+74
	andi R24,1
	sts _RAW_compression_gain_exist8,R24
	.dbline 5413
; 	   	  RAW_dynamic_range_gain8 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[91];
	lds R24,_SPI_data_buffer+91
	andi R24,255
	sts _RAW_dynamic_range_gain8,R24
	.dbline 5414
; 	   	  RAW_compression_gain8 = COMPRESSION_GAIN_MASK & SPI_data_buffer[90];
	lds R24,_SPI_data_buffer+90
	andi R24,255
	sts _RAW_compression_gain8,R24
	.dbline 5415
; 	   	  }
L1968:
	.dbline 5416
; 	    if (RAW_audio_production_info8 != 0){
	lds R2,_RAW_audio_production_info8
	tst R2
	breq L1977
	.dbline 5416
	.dbline 5418
; 	   	  // audio production information
; 		  RAW_DD_mix_level8 = MIX_LEVEL_MASK & SPI_data_buffer[42];
	lds R24,_SPI_data_buffer+42
	andi R24,62
	sts _RAW_DD_mix_level8,R24
	.dbline 5419
; 	   	  RAW_DD_room_type8 = ROOM_TYPE_MASK & SPI_data_buffer[42];
	lds R24,_SPI_data_buffer+42
	andi R24,192
	sts _RAW_DD_room_type8,R24
	.dbline 5420
; 	   	  }
L1977:
	.dbline 5421
; 	   }
L1939:
	.dbline 5423
	lds R24,_SPI_data_buffer+4
	andi R24,127
	sts _RAW_DD_description1,R24
	.dbline 5424
	lds R24,_SPI_data_buffer+5
	andi R24,127
	sts _RAW_DD_description2,R24
	.dbline 5425
	lds R24,_SPI_data_buffer+6
	andi R24,127
	sts _RAW_DD_description3,R24
	.dbline 5426
	lds R24,_SPI_data_buffer+7
	andi R24,127
	sts _RAW_DD_description4,R24
	.dbline 5427
	lds R24,_SPI_data_buffer+8
	andi R24,127
	sts _RAW_DD_description5,R24
	.dbline 5428
	lds R24,_SPI_data_buffer+9
	andi R24,127
	sts _RAW_DD_description6,R24
	.dbline 5429
	lds R24,_SPI_data_buffer+10
	andi R24,127
	sts _RAW_DD_description7,R24
	.dbline 5430
	lds R24,_SPI_data_buffer+11
	andi R24,127
	sts _RAW_DD_description8,R24
	.dbline 5433
	clr R2
	sts _buffer_full,R2
	.dbline 5434
	lds R24,_buffer_count
	subi R24,255    ; addi 1
	sts _buffer_count,R24
	.dbline 5436
	xcall _SPI_enable
	.dbline 5437
L1638:
	.dbline -2
L1637:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Metadata_translation _Metadata_translation fV
	.even
_Metadata_translation::
	.dbline -1
	.dbline 5441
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
	.dbline 5442
;  Dolby_Bitstream_Format_Conversion();
	xcall _Dolby_Bitstream_Format_Conversion
	.dbline 5443
;  Dolby_Program_Configuration_Conversion();
	xcall _Dolby_Program_Configuration_Conversion
	.dbline 5444
;  Dolby_Digital_Program_Configuration_Conversion();
	xcall _Dolby_Digital_Program_Configuration_Conversion
	.dbline 5445
;  Dolby_Digital_Data_Rate_Conversion();
	xcall _Dolby_Digital_Data_Rate_Conversion
	.dbline 5446
;  Dolby_Frame_Rate_Conversion();
	xcall _Dolby_Frame_Rate_Conversion
	.dbline 5447
;  dolby_samplerate = Dolby_SampleRate_Conversion(RAW_dolby_samplerate);
	lds R16,_RAW_dolby_samplerate
	xcall _Dolby_SampleRate_Conversion
	sts _dolby_samplerate,R16
	.dbline 5448
;  bit_depth = RAW_bitstream_format;
	lds R2,_RAW_bitstream_format
	sts _bit_depth,R2
	.dbline 5450
;  
;  if (ProgramNumber == NO1){
	lds R24,_ProgramNumber
	cpi R24,49
	breq X72
	xjmp L1990
X72:
	.dbline 5450
	.dbline 5451
;  	Dolby_Dialogue_Normalization_Conversion1();
	xcall _Dolby_Dialogue_Normalization_Conversion1
	.dbline 5452
;  	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel1);
	lds R16,_RAW_center_mixlevel1
	xcall _Center_Mixlevel_Conversion
	sts _center_mixlevel,R16
	.dbline 5453
; 	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel1);
	lds R16,_RAW_surround_mixlevel1
	xcall _Surround_Mixlevel_Conversion
	sts _surround_mixlevel,R16
	.dbline 5454
; 	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode1);
	lds R16,_RAW_dolby_bitstream_mode1
	xcall _Dolby_Bitstream_Conversion
	sts _dolby_bitstream_mode,R16
	.dbline 5455
; 	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode1);
	lds R16,_RAW_dolby_surround_mode1
	xcall _Dolby_Surround_Conversion
	sts _dolby_surround_mode,R16
	.dbline 5456
; 	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation1);
	lds R16,_RAW_rf_overmodulation1
	xcall _RF_Overmodulation_Conversion
	sts _rf_overmodulation,R16
	.dbline 5457
; 	begin_gain = Begin_Gain_Conversion(RAW_begin_gain1_1, RAW_begin_gain1_2);
	lds R18,_RAW_begin_gain1_2
	lds R16,_RAW_begin_gain1_1
	xcall _Begin_Gain_Conversion
	sts _begin_gain+1,R17
	sts _begin_gain,R16
	.dbline 5458
; 	end_gain = End_Gain_Conversion(RAW_end_gain1_1, RAW_end_gain1_2);
	lds R18,_RAW_end_gain1_2
	lds R16,_RAW_end_gain1_1
	xcall _End_Gain_Conversion
	sts _end_gain+1,R17
	sts _end_gain,R16
	.dbline 5460
; 	
; 	original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream1);
	lds R16,_RAW_original_bitstream1
	xcall _Original_Bitstream_Conversion
	sts _original_bitstream,R16
	.dbline 5461
; 	copyright = Copyright_Conversion(RAW_copyright1);
	lds R16,_RAW_copyright1
	xcall _Copyright_Conversion
	sts _copyright,R16
	.dbline 5462
; 	DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter1);
	lds R16,_RAW_DC_highpass_filter1
	xcall _DC_Highpass_Filter_Conversion
	sts _DC_highpass_filter,R16
	.dbline 5463
; 	bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter1);
	lds R16,_RAW_bandwidth_lowpass_filter1
	xcall _Bandwidth_Lowpass_Filter_Conversion
	sts _bandwidth_lowpass_filter,R16
	.dbline 5464
; 	LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter1);
	lds R16,_RAW_LFE_lowpass_filter1
	xcall _LFE_Lowpass_Filter_Conversion
	sts _LFE_lowpass_filter,R16
	.dbline 5465
; 	surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn1);
	lds R16,_RAW_surround_3db_attn1
	xcall _Surround_3db_Attn_Conversion
	sts _surround_3db_attn,R16
	.dbline 5466
; 	surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift1);
	lds R16,_RAW_surround_90_phase_shift1
	xcall _Surround_Phase_Shift_Conversion
	sts _surround_90_phase_shift,R16
	.dbline 5468
; 	   
; 	if (RAW_extra_bitstream_mode1_1 != 0){
	lds R2,_RAW_extra_bitstream_mode1_1
	tst R2
	breq L1992
	.dbline 5468
	.dbline 5469
; 	   DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix1);
	lds R16,_RAW_DD_stereo_downmix1
	xcall _Dolby_Stereo_Downmix_Conversion
	sts _DD_stereo_downmix,R16
	.dbline 5470
; 	   if (DD_stereo_downmix != 0){
	tst R16
	breq L1994
	.dbline 5470
	.dbline 5471
; 	   	  DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix1);
	lds R16,_RAW_DD_lt_rt_surround_mix1
	xcall _Dolby_Lt_Rt_Surround_Conversion
	sts _DD_lt_rt_surround_mix,R16
	.dbline 5472
; 	   	  DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix1);
	lds R16,_RAW_DD_lt_rt_center_mix1
	xcall _Dolby_Lt_Rt_Center_Conversion
	sts _DD_lt_rt_center_mix,R16
	.dbline 5473
; 	   	  DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix1);
	lds R16,_RAW_DD_lo_ro_center_mix1
	xcall _Dolby_Lo_Ro_Center_Conversion
	sts _DD_lo_ro_center_mix,R16
	.dbline 5474
; 	   	  DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix1);
	lds R16,_RAW_DD_lo_ro_surround_mix1
	xcall _Dolby_Lo_Ro_Surround_Conversion
	sts _DD_lo_ro_surround_mix,R16
	.dbline 5475
; 		  }
	xjmp L1993
L1994:
	.dbline 5476
; 	   else{
	.dbline 5477
; 	   	  DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5478
; 	   	  DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5479
; 	   	  DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5480
; 	   	  DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5481
; 	   	  }
	.dbline 5482
; 	   }
	xjmp L1993
L1992:
	.dbline 5483
; 	else{
	.dbline 5484
; 	   DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5485
; 	   DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5486
; 	   DD_stereo_downmix = NOT_AVAILABLE;
	sts _DD_stereo_downmix,R24
	.dbline 5487
; 	   DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5488
; 	   DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5489
; 	   }
L1993:
	.dbline 5491
; 	   
; 	if (RAW_extra_bitstream_mode2_1 != 0){
	lds R2,_RAW_extra_bitstream_mode2_1
	tst R2
	breq L1996
	.dbline 5491
	.dbline 5492
; 	   dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex1);
	lds R16,_RAW_dolby_surround_ex1
	xcall _Dolby_Surround_Ex_Conversion
	sts _dolby_surround_ex,R16
	.dbline 5493
; 	   dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone1);
	lds R16,_RAW_dolby_headphone1
	xcall _Dolby_Headphone_Conversion
	sts _dolby_headphone,R16
	.dbline 5494
; 	   ad_converter = AD_Converter_Conversion(RAW_ad_converter1);
	lds R16,_RAW_ad_converter1
	xcall _AD_Converter_Conversion
	sts _ad_converter,R16
	.dbline 5495
; 	   if (RAW_dynamic_range_gain_exist1 != 0)
	lds R2,_RAW_dynamic_range_gain_exist1
	tst R2
	breq L1998
	.dbline 5496
; 	   	  dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain1);
	lds R16,_RAW_dynamic_range_gain1
	xcall _Dynamic_Range_Gain_Conversion
	sts _dynamic_range_gain,R16
	xjmp L1999
L1998:
	.dbline 5498
; 	   else
; 	   	  dynamic_range_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _dynamic_range_gain,R24
L1999:
	.dbline 5500
; 	   
; 	   if (RAW_compression_gain_exist1 != 0)
	lds R2,_RAW_compression_gain_exist1
	tst R2
	breq L2000
	.dbline 5501
; 	   	  compression_gain = Compression_Gain_Conversion(RAW_compression_gain1);
	lds R16,_RAW_compression_gain1
	xcall _Compression_Gain_Conversion
	sts _compression_gain,R16
	xjmp L1997
L2000:
	.dbline 5503
; 	   else
; 	   	  compression_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _compression_gain,R24
	.dbline 5504
; 	   }
	xjmp L1997
L1996:
	.dbline 5505
; 	else{
	.dbline 5506
; 	   dolby_surround_ex = NOT_AVAILABLE;
	ldi R24,255
	sts _dolby_surround_ex,R24
	.dbline 5507
; 	   dolby_headphone = NOT_AVAILABLE;
	sts _dolby_headphone,R24
	.dbline 5508
; 	   ad_converter = NOT_AVAILABLE;
	sts _ad_converter,R24
	.dbline 5509
; 	   dynamic_range_gain = NOT_AVAILABLE;
	sts _dynamic_range_gain,R24
	.dbline 5510
; 	   compression_gain = NOT_AVAILABLE;
	sts _compression_gain,R24
	.dbline 5511
; 	   }
L1997:
	.dbline 5513
; 	   
; 	if (RAW_audio_production_info1 != 0){
	lds R2,_RAW_audio_production_info1
	tst R2
	breq L2002
	.dbline 5513
	.dbline 5514
; 	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level1);
	lds R16,_RAW_DD_mix_level1
	xcall _Dolby_MixLevel_Conversion
	sts _mixlevel,R16
	.dbline 5515
; 	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type1);
	lds R16,_RAW_DD_room_type1
	xcall _Dolby_RoomType_Conversion
	sts _room_type,R16
	.dbline 5516
; 	   }
	xjmp L2003
L2002:
	.dbline 5517
; 	else{
	.dbline 5518
; 	   mixlevel = NOT_AVAILABLE;
	ldi R24,255
	sts _mixlevel,R24
	.dbline 5519
; 	   room_type = NOT_AVAILABLE;
	sts _room_type,R24
	.dbline 5520
; 	   }	
L2003:
	.dbline 5521
; 	}
L1990:
	.dbline 5522
;  if (ProgramNumber == NO2){
	lds R24,_ProgramNumber
	cpi R24,50
	breq X73
	xjmp L2004
X73:
	.dbline 5522
	.dbline 5523
;  	Dolby_Dialogue_Normalization_Conversion2();
	xcall _Dolby_Dialogue_Normalization_Conversion2
	.dbline 5524
; 	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel2);
	lds R16,_RAW_center_mixlevel2
	xcall _Center_Mixlevel_Conversion
	sts _center_mixlevel,R16
	.dbline 5525
; 	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel2);
	lds R16,_RAW_surround_mixlevel2
	xcall _Surround_Mixlevel_Conversion
	sts _surround_mixlevel,R16
	.dbline 5526
; 	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode2);
	lds R16,_RAW_dolby_bitstream_mode2
	xcall _Dolby_Bitstream_Conversion
	sts _dolby_bitstream_mode,R16
	.dbline 5527
; 	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode2);
	lds R16,_RAW_dolby_surround_mode2
	xcall _Dolby_Surround_Conversion
	sts _dolby_surround_mode,R16
	.dbline 5528
; 	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation2);
	lds R16,_RAW_rf_overmodulation2
	xcall _RF_Overmodulation_Conversion
	sts _rf_overmodulation,R16
	.dbline 5529
; 	begin_gain = Begin_Gain_Conversion(RAW_begin_gain2_1, RAW_begin_gain2_2);
	lds R18,_RAW_begin_gain2_2
	lds R16,_RAW_begin_gain2_1
	xcall _Begin_Gain_Conversion
	sts _begin_gain+1,R17
	sts _begin_gain,R16
	.dbline 5530
; 	end_gain = End_Gain_Conversion(RAW_end_gain2_1, RAW_end_gain2_2);
	lds R18,_RAW_end_gain2_2
	lds R16,_RAW_end_gain2_1
	xcall _End_Gain_Conversion
	sts _end_gain+1,R17
	sts _end_gain,R16
	.dbline 5531
; 	original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream2);
	lds R16,_RAW_original_bitstream2
	xcall _Original_Bitstream_Conversion
	sts _original_bitstream,R16
	.dbline 5532
; 	copyright = Copyright_Conversion(RAW_copyright2);
	lds R16,_RAW_copyright2
	xcall _Copyright_Conversion
	sts _copyright,R16
	.dbline 5533
; 	DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter2);
	lds R16,_RAW_DC_highpass_filter2
	xcall _DC_Highpass_Filter_Conversion
	sts _DC_highpass_filter,R16
	.dbline 5534
; 	bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter2);
	lds R16,_RAW_bandwidth_lowpass_filter2
	xcall _Bandwidth_Lowpass_Filter_Conversion
	sts _bandwidth_lowpass_filter,R16
	.dbline 5535
; 	LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter2);
	lds R16,_RAW_LFE_lowpass_filter2
	xcall _LFE_Lowpass_Filter_Conversion
	sts _LFE_lowpass_filter,R16
	.dbline 5536
; 	surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn2);
	lds R16,_RAW_surround_3db_attn2
	xcall _Surround_3db_Attn_Conversion
	sts _surround_3db_attn,R16
	.dbline 5537
; 	surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift2);
	lds R16,_RAW_surround_90_phase_shift2
	xcall _Surround_Phase_Shift_Conversion
	sts _surround_90_phase_shift,R16
	.dbline 5540
; 	 
; 	
; 	if (RAW_extra_bitstream_mode1_2 != 0){
	lds R2,_RAW_extra_bitstream_mode1_2
	tst R2
	breq L2006
	.dbline 5540
	.dbline 5541
; 	   DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix2);
	lds R16,_RAW_DD_stereo_downmix2
	xcall _Dolby_Stereo_Downmix_Conversion
	sts _DD_stereo_downmix,R16
	.dbline 5542
; 	   if (DD_stereo_downmix != 0){
	tst R16
	breq L2008
	.dbline 5542
	.dbline 5543
; 	   	  DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix2);
	lds R16,_RAW_DD_lt_rt_surround_mix2
	xcall _Dolby_Lt_Rt_Surround_Conversion
	sts _DD_lt_rt_surround_mix,R16
	.dbline 5544
; 	   	  DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix2);
	lds R16,_RAW_DD_lt_rt_center_mix2
	xcall _Dolby_Lt_Rt_Center_Conversion
	sts _DD_lt_rt_center_mix,R16
	.dbline 5545
; 	   	  DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix2);
	lds R16,_RAW_DD_lo_ro_center_mix2
	xcall _Dolby_Lo_Ro_Center_Conversion
	sts _DD_lo_ro_center_mix,R16
	.dbline 5546
; 	   	  DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix2);
	lds R16,_RAW_DD_lo_ro_surround_mix2
	xcall _Dolby_Lo_Ro_Surround_Conversion
	sts _DD_lo_ro_surround_mix,R16
	.dbline 5547
; 		  }
	xjmp L2007
L2008:
	.dbline 5548
; 	   else{
	.dbline 5549
; 	   	  DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5550
; 	   	  DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5551
; 	   	  DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5552
; 	   	  DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5553
; 	   	  }
	.dbline 5554
; 	   }
	xjmp L2007
L2006:
	.dbline 5555
; 	else{
	.dbline 5556
; 	   DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5557
; 	   DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5558
; 	   DD_stereo_downmix = NOT_AVAILABLE;
	sts _DD_stereo_downmix,R24
	.dbline 5559
; 	   DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5560
; 	   DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5561
; 	   }
L2007:
	.dbline 5563
; 	   
; 	if (RAW_extra_bitstream_mode2_2 != 0){
	lds R2,_RAW_extra_bitstream_mode2_2
	tst R2
	breq L2010
	.dbline 5563
	.dbline 5564
; 	   dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex2);
	lds R16,_RAW_dolby_surround_ex2
	xcall _Dolby_Surround_Ex_Conversion
	sts _dolby_surround_ex,R16
	.dbline 5565
; 	   dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone2);
	lds R16,_RAW_dolby_headphone2
	xcall _Dolby_Headphone_Conversion
	sts _dolby_headphone,R16
	.dbline 5566
; 	   ad_converter = AD_Converter_Conversion(RAW_ad_converter2);
	lds R16,_RAW_ad_converter2
	xcall _AD_Converter_Conversion
	sts _ad_converter,R16
	.dbline 5567
; 	   if (RAW_dynamic_range_gain_exist2 != 0)
	lds R2,_RAW_dynamic_range_gain_exist2
	tst R2
	breq L2012
	.dbline 5568
; 	   	  dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain2);
	lds R16,_RAW_dynamic_range_gain2
	xcall _Dynamic_Range_Gain_Conversion
	sts _dynamic_range_gain,R16
	xjmp L2013
L2012:
	.dbline 5570
; 	   else
; 	   	  dynamic_range_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _dynamic_range_gain,R24
L2013:
	.dbline 5572
; 		  
; 	   if (RAW_compression_gain_exist2 != 0)
	lds R2,_RAW_compression_gain_exist2
	tst R2
	breq L2014
	.dbline 5573
; 	   	  compression_gain = Compression_Gain_Conversion(RAW_compression_gain2);
	lds R16,_RAW_compression_gain2
	xcall _Compression_Gain_Conversion
	sts _compression_gain,R16
	xjmp L2011
L2014:
	.dbline 5575
; 	   else
; 	   	  compression_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _compression_gain,R24
	.dbline 5576
; 	   }
	xjmp L2011
L2010:
	.dbline 5577
; 	else{
	.dbline 5578
; 	   dolby_surround_ex = NOT_AVAILABLE;
	ldi R24,255
	sts _dolby_surround_ex,R24
	.dbline 5579
; 	   dolby_headphone = NOT_AVAILABLE;
	sts _dolby_headphone,R24
	.dbline 5580
; 	   ad_converter = NOT_AVAILABLE;
	sts _ad_converter,R24
	.dbline 5581
; 	   dynamic_range_gain = NOT_AVAILABLE;
	sts _dynamic_range_gain,R24
	.dbline 5582
; 	   compression_gain = NOT_AVAILABLE;
	sts _compression_gain,R24
	.dbline 5583
; 	   }
L2011:
	.dbline 5585
; 	   
; 	if (RAW_audio_production_info2 != 0){
	lds R2,_RAW_audio_production_info2
	tst R2
	breq L2016
	.dbline 5585
	.dbline 5586
; 	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level2);
	lds R16,_RAW_DD_mix_level2
	xcall _Dolby_MixLevel_Conversion
	sts _mixlevel,R16
	.dbline 5587
; 	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type2);
	lds R16,_RAW_DD_room_type2
	xcall _Dolby_RoomType_Conversion
	sts _room_type,R16
	.dbline 5588
; 	   }
	xjmp L2017
L2016:
	.dbline 5589
; 	else{
	.dbline 5590
; 	   mixlevel = NOT_AVAILABLE;
	ldi R24,255
	sts _mixlevel,R24
	.dbline 5591
; 	   room_type = NOT_AVAILABLE;
	sts _room_type,R24
	.dbline 5592
; 	   }
L2017:
	.dbline 5593
; 	}
L2004:
	.dbline 5594
;  if (ProgramNumber == NO3){
	lds R24,_ProgramNumber
	cpi R24,51
	breq X74
	xjmp L2018
X74:
	.dbline 5594
	.dbline 5595
;  	Dolby_Dialogue_Normalization_Conversion3();
	xcall _Dolby_Dialogue_Normalization_Conversion3
	.dbline 5596
; 	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel3);
	lds R16,_RAW_center_mixlevel3
	xcall _Center_Mixlevel_Conversion
	sts _center_mixlevel,R16
	.dbline 5597
; 	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel3);
	lds R16,_RAW_surround_mixlevel3
	xcall _Surround_Mixlevel_Conversion
	sts _surround_mixlevel,R16
	.dbline 5598
; 	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode3);
	lds R16,_RAW_dolby_bitstream_mode3
	xcall _Dolby_Bitstream_Conversion
	sts _dolby_bitstream_mode,R16
	.dbline 5599
; 	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode3);
	lds R16,_RAW_dolby_surround_mode3
	xcall _Dolby_Surround_Conversion
	sts _dolby_surround_mode,R16
	.dbline 5600
; 	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation3);
	lds R16,_RAW_rf_overmodulation3
	xcall _RF_Overmodulation_Conversion
	sts _rf_overmodulation,R16
	.dbline 5601
; 	begin_gain = Begin_Gain_Conversion(RAW_begin_gain3_1, RAW_begin_gain3_2);
	lds R18,_RAW_begin_gain3_2
	lds R16,_RAW_begin_gain3_1
	xcall _Begin_Gain_Conversion
	sts _begin_gain+1,R17
	sts _begin_gain,R16
	.dbline 5602
; 	end_gain = End_Gain_Conversion(RAW_end_gain3_1, RAW_end_gain3_2);
	lds R18,_RAW_end_gain3_2
	lds R16,_RAW_end_gain3_1
	xcall _End_Gain_Conversion
	sts _end_gain+1,R17
	sts _end_gain,R16
	.dbline 5603
; 	original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream3);
	lds R16,_RAW_original_bitstream3
	xcall _Original_Bitstream_Conversion
	sts _original_bitstream,R16
	.dbline 5604
; 	copyright = Copyright_Conversion(RAW_copyright3);
	lds R16,_RAW_copyright3
	xcall _Copyright_Conversion
	sts _copyright,R16
	.dbline 5605
; 	DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter3);
	lds R16,_RAW_DC_highpass_filter3
	xcall _DC_Highpass_Filter_Conversion
	sts _DC_highpass_filter,R16
	.dbline 5606
; 	bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter3);
	lds R16,_RAW_bandwidth_lowpass_filter3
	xcall _Bandwidth_Lowpass_Filter_Conversion
	sts _bandwidth_lowpass_filter,R16
	.dbline 5607
; 	LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter3);
	lds R16,_RAW_LFE_lowpass_filter3
	xcall _LFE_Lowpass_Filter_Conversion
	sts _LFE_lowpass_filter,R16
	.dbline 5608
; 	surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn3);
	lds R16,_RAW_surround_3db_attn3
	xcall _Surround_3db_Attn_Conversion
	sts _surround_3db_attn,R16
	.dbline 5609
; 	surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift3);
	lds R16,_RAW_surround_90_phase_shift3
	xcall _Surround_Phase_Shift_Conversion
	sts _surround_90_phase_shift,R16
	.dbline 5611
; 	   
; 	if (RAW_extra_bitstream_mode1_3 != 0){
	lds R2,_RAW_extra_bitstream_mode1_3
	tst R2
	breq L2020
	.dbline 5611
	.dbline 5612
; 	   DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix3);
	lds R16,_RAW_DD_stereo_downmix3
	xcall _Dolby_Stereo_Downmix_Conversion
	sts _DD_stereo_downmix,R16
	.dbline 5613
; 	   if (DD_stereo_downmix != 0){
	tst R16
	breq L2022
	.dbline 5613
	.dbline 5614
; 	   	  DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix3);
	lds R16,_RAW_DD_lt_rt_surround_mix3
	xcall _Dolby_Lt_Rt_Surround_Conversion
	sts _DD_lt_rt_surround_mix,R16
	.dbline 5615
; 	   	  DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix3);
	lds R16,_RAW_DD_lt_rt_center_mix3
	xcall _Dolby_Lt_Rt_Center_Conversion
	sts _DD_lt_rt_center_mix,R16
	.dbline 5616
; 	   	  DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix3);
	lds R16,_RAW_DD_lo_ro_center_mix3
	xcall _Dolby_Lo_Ro_Center_Conversion
	sts _DD_lo_ro_center_mix,R16
	.dbline 5617
; 	   	  DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix3);
	lds R16,_RAW_DD_lo_ro_surround_mix3
	xcall _Dolby_Lo_Ro_Surround_Conversion
	sts _DD_lo_ro_surround_mix,R16
	.dbline 5618
; 	   	  }
	xjmp L2021
L2022:
	.dbline 5619
; 	   else{
	.dbline 5620
; 	   	  DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5621
; 	   	  DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5622
; 	   	  DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5623
; 	   	  DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5624
; 	   	  }
	.dbline 5625
; 	   }	
	xjmp L2021
L2020:
	.dbline 5626
; 	else{
	.dbline 5627
; 	   DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5628
; 	   DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5629
; 	   DD_stereo_downmix = NOT_AVAILABLE;
	sts _DD_stereo_downmix,R24
	.dbline 5630
; 	   DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5631
; 	   DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5632
; 	   }
L2021:
	.dbline 5634
; 	   
; 	if (RAW_extra_bitstream_mode2_3 != 0){
	lds R2,_RAW_extra_bitstream_mode2_3
	tst R2
	breq L2024
	.dbline 5634
	.dbline 5635
; 	   dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex3);
	lds R16,_RAW_dolby_surround_ex3
	xcall _Dolby_Surround_Ex_Conversion
	sts _dolby_surround_ex,R16
	.dbline 5636
; 	   dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone3);
	lds R16,_RAW_dolby_headphone3
	xcall _Dolby_Headphone_Conversion
	sts _dolby_headphone,R16
	.dbline 5637
; 	   ad_converter = AD_Converter_Conversion(RAW_ad_converter3);
	lds R16,_RAW_ad_converter3
	xcall _AD_Converter_Conversion
	sts _ad_converter,R16
	.dbline 5638
; 	   if (RAW_dynamic_range_gain_exist3 != 0)
	lds R2,_RAW_dynamic_range_gain_exist3
	tst R2
	breq L2026
	.dbline 5639
; 	   	  dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain3);
	lds R16,_RAW_dynamic_range_gain3
	xcall _Dynamic_Range_Gain_Conversion
	sts _dynamic_range_gain,R16
	xjmp L2027
L2026:
	.dbline 5641
; 	   else
; 	   	  dynamic_range_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _dynamic_range_gain,R24
L2027:
	.dbline 5643
; 		  
; 	   if (RAW_compression_gain_exist3 != 0)
	lds R2,_RAW_compression_gain_exist3
	tst R2
	breq L2028
	.dbline 5644
; 	   	  compression_gain = Compression_Gain_Conversion(RAW_compression_gain3);
	lds R16,_RAW_compression_gain3
	xcall _Compression_Gain_Conversion
	sts _compression_gain,R16
	xjmp L2025
L2028:
	.dbline 5646
; 	   else
; 	   	  compression_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _compression_gain,R24
	.dbline 5647
; 	   }
	xjmp L2025
L2024:
	.dbline 5649
; 	
; 	else{
	.dbline 5650
; 	   dolby_surround_ex = NOT_AVAILABLE;
	ldi R24,255
	sts _dolby_surround_ex,R24
	.dbline 5651
; 	   dolby_headphone = NOT_AVAILABLE;
	sts _dolby_headphone,R24
	.dbline 5652
; 	   ad_converter = NOT_AVAILABLE;
	sts _ad_converter,R24
	.dbline 5653
; 	   dynamic_range_gain = NOT_AVAILABLE;
	sts _dynamic_range_gain,R24
	.dbline 5654
; 	   compression_gain = NOT_AVAILABLE;
	sts _compression_gain,R24
	.dbline 5655
; 	   }
L2025:
	.dbline 5656
; 	if (RAW_audio_production_info3 != 0){
	lds R2,_RAW_audio_production_info3
	tst R2
	breq L2030
	.dbline 5656
	.dbline 5657
; 	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level3);
	lds R16,_RAW_DD_mix_level3
	xcall _Dolby_MixLevel_Conversion
	sts _mixlevel,R16
	.dbline 5658
; 	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type3);
	lds R16,_RAW_DD_room_type3
	xcall _Dolby_RoomType_Conversion
	sts _room_type,R16
	.dbline 5659
; 	   }
	xjmp L2031
L2030:
	.dbline 5660
; 	else{
	.dbline 5661
; 	   mixlevel = NOT_AVAILABLE;
	ldi R24,255
	sts _mixlevel,R24
	.dbline 5662
; 	   room_type = NOT_AVAILABLE;
	sts _room_type,R24
	.dbline 5663
; 	   }
L2031:
	.dbline 5665
; 	
; 	}
L2018:
	.dbline 5666
;  if (ProgramNumber == NO4){
	lds R24,_ProgramNumber
	cpi R24,52
	breq X75
	xjmp L2032
X75:
	.dbline 5666
	.dbline 5667
;  	Dolby_Dialogue_Normalization_Conversion4();
	xcall _Dolby_Dialogue_Normalization_Conversion4
	.dbline 5668
; 	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel4);
	lds R16,_RAW_center_mixlevel4
	xcall _Center_Mixlevel_Conversion
	sts _center_mixlevel,R16
	.dbline 5669
; 	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel4);
	lds R16,_RAW_surround_mixlevel4
	xcall _Surround_Mixlevel_Conversion
	sts _surround_mixlevel,R16
	.dbline 5670
; 	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode4);
	lds R16,_RAW_dolby_bitstream_mode4
	xcall _Dolby_Bitstream_Conversion
	sts _dolby_bitstream_mode,R16
	.dbline 5671
; 	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode4);
	lds R16,_RAW_dolby_surround_mode4
	xcall _Dolby_Surround_Conversion
	sts _dolby_surround_mode,R16
	.dbline 5672
; 	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation4);
	lds R16,_RAW_rf_overmodulation4
	xcall _RF_Overmodulation_Conversion
	sts _rf_overmodulation,R16
	.dbline 5673
; 	begin_gain = Begin_Gain_Conversion(RAW_begin_gain4_1, RAW_begin_gain4_2);
	lds R18,_RAW_begin_gain4_2
	lds R16,_RAW_begin_gain4_1
	xcall _Begin_Gain_Conversion
	sts _begin_gain+1,R17
	sts _begin_gain,R16
	.dbline 5674
; 	end_gain = End_Gain_Conversion(RAW_end_gain4_1, RAW_end_gain4_2);
	lds R18,_RAW_end_gain4_2
	lds R16,_RAW_end_gain4_1
	xcall _End_Gain_Conversion
	sts _end_gain+1,R17
	sts _end_gain,R16
	.dbline 5675
; 	original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream4);
	lds R16,_RAW_original_bitstream4
	xcall _Original_Bitstream_Conversion
	sts _original_bitstream,R16
	.dbline 5676
; 	copyright = Copyright_Conversion(RAW_copyright4);
	lds R16,_RAW_copyright4
	xcall _Copyright_Conversion
	sts _copyright,R16
	.dbline 5677
; 	DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter4);
	lds R16,_RAW_DC_highpass_filter4
	xcall _DC_Highpass_Filter_Conversion
	sts _DC_highpass_filter,R16
	.dbline 5678
; 	bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter4);
	lds R16,_RAW_bandwidth_lowpass_filter4
	xcall _Bandwidth_Lowpass_Filter_Conversion
	sts _bandwidth_lowpass_filter,R16
	.dbline 5679
; 	LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter4);
	lds R16,_RAW_LFE_lowpass_filter4
	xcall _LFE_Lowpass_Filter_Conversion
	sts _LFE_lowpass_filter,R16
	.dbline 5680
; 	surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn4);
	lds R16,_RAW_surround_3db_attn4
	xcall _Surround_3db_Attn_Conversion
	sts _surround_3db_attn,R16
	.dbline 5681
; 	surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift4);
	lds R16,_RAW_surround_90_phase_shift4
	xcall _Surround_Phase_Shift_Conversion
	sts _surround_90_phase_shift,R16
	.dbline 5683
; 	   
; 	if (RAW_extra_bitstream_mode1_4 != 0){
	lds R2,_RAW_extra_bitstream_mode1_4
	tst R2
	breq L2034
	.dbline 5683
	.dbline 5684
; 	   DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix4);
	lds R16,_RAW_DD_stereo_downmix4
	xcall _Dolby_Stereo_Downmix_Conversion
	sts _DD_stereo_downmix,R16
	.dbline 5685
; 	   if (DD_stereo_downmix != 0){
	tst R16
	breq L2036
	.dbline 5685
	.dbline 5686
; 	   	  DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix4);
	lds R16,_RAW_DD_lt_rt_surround_mix4
	xcall _Dolby_Lt_Rt_Surround_Conversion
	sts _DD_lt_rt_surround_mix,R16
	.dbline 5687
; 	   	  DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix4);
	lds R16,_RAW_DD_lt_rt_center_mix4
	xcall _Dolby_Lt_Rt_Center_Conversion
	sts _DD_lt_rt_center_mix,R16
	.dbline 5688
; 	   	  DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix4);
	lds R16,_RAW_DD_lo_ro_center_mix4
	xcall _Dolby_Lo_Ro_Center_Conversion
	sts _DD_lo_ro_center_mix,R16
	.dbline 5689
; 	   	  DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix4);
	lds R16,_RAW_DD_lo_ro_surround_mix4
	xcall _Dolby_Lo_Ro_Surround_Conversion
	sts _DD_lo_ro_surround_mix,R16
	.dbline 5690
; 		  }
	xjmp L2035
L2036:
	.dbline 5691
; 	   else{
	.dbline 5692
; 	      DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5693
; 	   	  DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5694
; 	   	  DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5695
; 	   	  DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5696
; 	   	  }
	.dbline 5697
; 	   }
	xjmp L2035
L2034:
	.dbline 5698
; 	else{
	.dbline 5699
; 	   DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5700
; 	   DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5701
; 	   DD_stereo_downmix = NOT_AVAILABLE;
	sts _DD_stereo_downmix,R24
	.dbline 5702
; 	   DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5703
; 	   DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5704
; 	   }
L2035:
	.dbline 5706
; 	   
; 	if (RAW_extra_bitstream_mode2_4 != 0){
	lds R2,_RAW_extra_bitstream_mode2_4
	tst R2
	breq L2038
	.dbline 5706
	.dbline 5707
; 	   dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex4);
	lds R16,_RAW_dolby_surround_ex4
	xcall _Dolby_Surround_Ex_Conversion
	sts _dolby_surround_ex,R16
	.dbline 5708
; 	   dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone4);
	lds R16,_RAW_dolby_headphone4
	xcall _Dolby_Headphone_Conversion
	sts _dolby_headphone,R16
	.dbline 5709
; 	   ad_converter = AD_Converter_Conversion(RAW_ad_converter4);
	lds R16,_RAW_ad_converter4
	xcall _AD_Converter_Conversion
	sts _ad_converter,R16
	.dbline 5710
; 	   if (RAW_dynamic_range_gain_exist4 != 0)
	lds R2,_RAW_dynamic_range_gain_exist4
	tst R2
	breq L2040
	.dbline 5711
; 	   	  dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain4);
	lds R16,_RAW_dynamic_range_gain4
	xcall _Dynamic_Range_Gain_Conversion
	sts _dynamic_range_gain,R16
	xjmp L2041
L2040:
	.dbline 5713
; 	   else
; 	   	  dynamic_range_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _dynamic_range_gain,R24
L2041:
	.dbline 5715
; 		  
; 	   if (RAW_compression_gain_exist4 != 0)
	lds R2,_RAW_compression_gain_exist4
	tst R2
	breq L2042
	.dbline 5716
; 	   	  compression_gain = Compression_Gain_Conversion(RAW_compression_gain4);
	lds R16,_RAW_compression_gain4
	xcall _Compression_Gain_Conversion
	sts _compression_gain,R16
	xjmp L2039
L2042:
	.dbline 5718
; 	   else
; 	   	  compression_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _compression_gain,R24
	.dbline 5719
; 	   }
	xjmp L2039
L2038:
	.dbline 5720
; 	else{
	.dbline 5721
; 	   dolby_surround_ex = NOT_AVAILABLE;
	ldi R24,255
	sts _dolby_surround_ex,R24
	.dbline 5722
; 	   dolby_headphone = NOT_AVAILABLE;
	sts _dolby_headphone,R24
	.dbline 5723
; 	   ad_converter = NOT_AVAILABLE;
	sts _ad_converter,R24
	.dbline 5724
; 	   dynamic_range_gain = NOT_AVAILABLE;
	sts _dynamic_range_gain,R24
	.dbline 5725
; 	   compression_gain = NOT_AVAILABLE;
	sts _compression_gain,R24
	.dbline 5726
; 	   }
L2039:
	.dbline 5728
; 	
; 	if (RAW_audio_production_info4 != 0){
	lds R2,_RAW_audio_production_info4
	tst R2
	breq L2044
	.dbline 5728
	.dbline 5729
; 	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level4);
	lds R16,_RAW_DD_mix_level4
	xcall _Dolby_MixLevel_Conversion
	sts _mixlevel,R16
	.dbline 5730
; 	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type4);
	lds R16,_RAW_DD_room_type4
	xcall _Dolby_RoomType_Conversion
	sts _room_type,R16
	.dbline 5731
; 	   }
	xjmp L2045
L2044:
	.dbline 5732
; 	else{
	.dbline 5733
; 	   mixlevel = NOT_AVAILABLE;
	ldi R24,255
	sts _mixlevel,R24
	.dbline 5734
; 	   room_type = NOT_AVAILABLE;
	sts _room_type,R24
	.dbline 5735
; 	   }
L2045:
	.dbline 5736
; 	}
L2032:
	.dbline 5737
;  if (ProgramNumber == NO5){
	lds R24,_ProgramNumber
	cpi R24,53
	breq X76
	xjmp L2046
X76:
	.dbline 5737
	.dbline 5738
;  	Dolby_Dialogue_Normalization_Conversion5();
	xcall _Dolby_Dialogue_Normalization_Conversion5
	.dbline 5739
; 	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel5);
	lds R16,_RAW_center_mixlevel5
	xcall _Center_Mixlevel_Conversion
	sts _center_mixlevel,R16
	.dbline 5740
; 	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel5);
	lds R16,_RAW_surround_mixlevel5
	xcall _Surround_Mixlevel_Conversion
	sts _surround_mixlevel,R16
	.dbline 5741
; 	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode5);
	lds R16,_RAW_dolby_bitstream_mode5
	xcall _Dolby_Bitstream_Conversion
	sts _dolby_bitstream_mode,R16
	.dbline 5742
; 	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode5);
	lds R16,_RAW_dolby_surround_mode5
	xcall _Dolby_Surround_Conversion
	sts _dolby_surround_mode,R16
	.dbline 5743
; 	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation5);
	lds R16,_RAW_rf_overmodulation5
	xcall _RF_Overmodulation_Conversion
	sts _rf_overmodulation,R16
	.dbline 5744
; 	begin_gain = Begin_Gain_Conversion(RAW_begin_gain5_1, RAW_begin_gain5_2);
	lds R18,_RAW_begin_gain5_2
	lds R16,_RAW_begin_gain5_1
	xcall _Begin_Gain_Conversion
	sts _begin_gain+1,R17
	sts _begin_gain,R16
	.dbline 5745
; 	end_gain = End_Gain_Conversion(RAW_end_gain5_1, RAW_end_gain5_2);
	lds R18,_RAW_end_gain5_2
	lds R16,_RAW_end_gain5_1
	xcall _End_Gain_Conversion
	sts _end_gain+1,R17
	sts _end_gain,R16
	.dbline 5746
; 	original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream5);
	lds R16,_RAW_original_bitstream5
	xcall _Original_Bitstream_Conversion
	sts _original_bitstream,R16
	.dbline 5747
; 	copyright = Copyright_Conversion(RAW_copyright5);
	lds R16,_RAW_copyright5
	xcall _Copyright_Conversion
	sts _copyright,R16
	.dbline 5748
; 	DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter5);
	lds R16,_RAW_DC_highpass_filter5
	xcall _DC_Highpass_Filter_Conversion
	sts _DC_highpass_filter,R16
	.dbline 5749
; 	bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter5);
	lds R16,_RAW_bandwidth_lowpass_filter5
	xcall _Bandwidth_Lowpass_Filter_Conversion
	sts _bandwidth_lowpass_filter,R16
	.dbline 5750
; 	LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter5);
	lds R16,_RAW_LFE_lowpass_filter5
	xcall _LFE_Lowpass_Filter_Conversion
	sts _LFE_lowpass_filter,R16
	.dbline 5751
; 	surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn5);
	lds R16,_RAW_surround_3db_attn5
	xcall _Surround_3db_Attn_Conversion
	sts _surround_3db_attn,R16
	.dbline 5752
; 	surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift5);
	lds R16,_RAW_surround_90_phase_shift5
	xcall _Surround_Phase_Shift_Conversion
	sts _surround_90_phase_shift,R16
	.dbline 5754
; 	   
; 	if (RAW_extra_bitstream_mode1_5 != 0){
	lds R2,_RAW_extra_bitstream_mode1_5
	tst R2
	breq L2048
	.dbline 5754
	.dbline 5755
; 	   DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix5);
	lds R16,_RAW_DD_stereo_downmix5
	xcall _Dolby_Stereo_Downmix_Conversion
	sts _DD_stereo_downmix,R16
	.dbline 5756
; 	   if (DD_stereo_downmix != 0){
	tst R16
	breq L2050
	.dbline 5756
	.dbline 5757
; 	   	  DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix5);
	lds R16,_RAW_DD_lt_rt_surround_mix5
	xcall _Dolby_Lt_Rt_Surround_Conversion
	sts _DD_lt_rt_surround_mix,R16
	.dbline 5758
; 	   	  DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix5);
	lds R16,_RAW_DD_lt_rt_center_mix5
	xcall _Dolby_Lt_Rt_Center_Conversion
	sts _DD_lt_rt_center_mix,R16
	.dbline 5759
; 	   	  DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix5);
	lds R16,_RAW_DD_lo_ro_center_mix5
	xcall _Dolby_Lo_Ro_Center_Conversion
	sts _DD_lo_ro_center_mix,R16
	.dbline 5760
; 	   	  DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix5);
	lds R16,_RAW_DD_lo_ro_surround_mix5
	xcall _Dolby_Lo_Ro_Surround_Conversion
	sts _DD_lo_ro_surround_mix,R16
	.dbline 5761
; 	   	  }
	xjmp L2049
L2050:
	.dbline 5762
; 	   else{
	.dbline 5763
; 	      DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5764
; 	   	  DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5765
; 	   	  DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5766
; 	   	  DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5767
; 	   	  }
	.dbline 5768
; 	   }
	xjmp L2049
L2048:
	.dbline 5769
; 	else{
	.dbline 5770
; 	   DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5771
; 	   DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5772
; 	   DD_stereo_downmix = NOT_AVAILABLE;
	sts _DD_stereo_downmix,R24
	.dbline 5773
; 	   DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5774
; 	   DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5775
; 	   }
L2049:
	.dbline 5777
; 	   
; 	if (RAW_extra_bitstream_mode2_5 != 0){
	lds R2,_RAW_extra_bitstream_mode2_5
	tst R2
	breq L2052
	.dbline 5777
	.dbline 5778
; 	   dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex5);
	lds R16,_RAW_dolby_surround_ex5
	xcall _Dolby_Surround_Ex_Conversion
	sts _dolby_surround_ex,R16
	.dbline 5779
; 	   dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone5);
	lds R16,_RAW_dolby_headphone5
	xcall _Dolby_Headphone_Conversion
	sts _dolby_headphone,R16
	.dbline 5780
; 	   ad_converter = AD_Converter_Conversion(RAW_ad_converter5);
	lds R16,_RAW_ad_converter5
	xcall _AD_Converter_Conversion
	sts _ad_converter,R16
	.dbline 5781
; 	   if (RAW_dynamic_range_gain_exist5 != 0)
	lds R2,_RAW_dynamic_range_gain_exist5
	tst R2
	breq L2054
	.dbline 5782
; 	   	  dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain5);
	lds R16,_RAW_dynamic_range_gain5
	xcall _Dynamic_Range_Gain_Conversion
	sts _dynamic_range_gain,R16
	xjmp L2055
L2054:
	.dbline 5784
; 	   else
; 	   	  dynamic_range_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _dynamic_range_gain,R24
L2055:
	.dbline 5786
; 		  
; 	   if (RAW_compression_gain_exist5 != 0)
	lds R2,_RAW_compression_gain_exist5
	tst R2
	breq L2056
	.dbline 5787
; 	   	  compression_gain = Compression_Gain_Conversion(RAW_compression_gain5);
	lds R16,_RAW_compression_gain5
	xcall _Compression_Gain_Conversion
	sts _compression_gain,R16
	xjmp L2053
L2056:
	.dbline 5789
; 	   else
; 	   	  compression_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _compression_gain,R24
	.dbline 5790
; 	   }
	xjmp L2053
L2052:
	.dbline 5791
; 	else{
	.dbline 5792
; 	   dolby_surround_ex = NOT_AVAILABLE;
	ldi R24,255
	sts _dolby_surround_ex,R24
	.dbline 5793
; 	   dolby_headphone = NOT_AVAILABLE;
	sts _dolby_headphone,R24
	.dbline 5794
; 	   ad_converter = NOT_AVAILABLE;
	sts _ad_converter,R24
	.dbline 5795
; 	   dynamic_range_gain = NOT_AVAILABLE;
	sts _dynamic_range_gain,R24
	.dbline 5796
; 	   compression_gain = NOT_AVAILABLE;
	sts _compression_gain,R24
	.dbline 5797
; 	   }
L2053:
	.dbline 5799
; 	   
; 	if (RAW_audio_production_info5 != 0){
	lds R2,_RAW_audio_production_info5
	tst R2
	breq L2058
	.dbline 5799
	.dbline 5800
; 	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level5);
	lds R16,_RAW_DD_mix_level5
	xcall _Dolby_MixLevel_Conversion
	sts _mixlevel,R16
	.dbline 5801
; 	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type5);
	lds R16,_RAW_DD_room_type5
	xcall _Dolby_RoomType_Conversion
	sts _room_type,R16
	.dbline 5802
; 	   }
	xjmp L2059
L2058:
	.dbline 5803
; 	else{
	.dbline 5804
; 	   mixlevel = NOT_AVAILABLE;
	ldi R24,255
	sts _mixlevel,R24
	.dbline 5805
; 	   room_type = NOT_AVAILABLE;
	sts _room_type,R24
	.dbline 5806
; 	   }
L2059:
	.dbline 5807
; 	}
L2046:
	.dbline 5808
;  if (ProgramNumber == NO6){
	lds R24,_ProgramNumber
	cpi R24,54
	breq X77
	xjmp L2060
X77:
	.dbline 5808
	.dbline 5809
;  	Dolby_Dialogue_Normalization_Conversion6();
	xcall _Dolby_Dialogue_Normalization_Conversion6
	.dbline 5810
; 	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel6);
	lds R16,_RAW_center_mixlevel6
	xcall _Center_Mixlevel_Conversion
	sts _center_mixlevel,R16
	.dbline 5811
; 	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel6);
	lds R16,_RAW_surround_mixlevel6
	xcall _Surround_Mixlevel_Conversion
	sts _surround_mixlevel,R16
	.dbline 5812
; 	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode6);
	lds R16,_RAW_dolby_bitstream_mode6
	xcall _Dolby_Bitstream_Conversion
	sts _dolby_bitstream_mode,R16
	.dbline 5813
; 	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode6);
	lds R16,_RAW_dolby_surround_mode6
	xcall _Dolby_Surround_Conversion
	sts _dolby_surround_mode,R16
	.dbline 5814
; 	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation6);
	lds R16,_RAW_rf_overmodulation6
	xcall _RF_Overmodulation_Conversion
	sts _rf_overmodulation,R16
	.dbline 5815
; 	begin_gain = Begin_Gain_Conversion(RAW_begin_gain6_1, RAW_begin_gain6_2);
	lds R18,_RAW_begin_gain6_2
	lds R16,_RAW_begin_gain6_1
	xcall _Begin_Gain_Conversion
	sts _begin_gain+1,R17
	sts _begin_gain,R16
	.dbline 5816
; 	end_gain = End_Gain_Conversion(RAW_end_gain6_1, RAW_end_gain6_2);
	lds R18,_RAW_end_gain6_2
	lds R16,_RAW_end_gain6_1
	xcall _End_Gain_Conversion
	sts _end_gain+1,R17
	sts _end_gain,R16
	.dbline 5817
; 	original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream6);
	lds R16,_RAW_original_bitstream6
	xcall _Original_Bitstream_Conversion
	sts _original_bitstream,R16
	.dbline 5818
; 	copyright = Copyright_Conversion(RAW_copyright6);
	lds R16,_RAW_copyright6
	xcall _Copyright_Conversion
	sts _copyright,R16
	.dbline 5819
; 	DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter6);
	lds R16,_RAW_DC_highpass_filter6
	xcall _DC_Highpass_Filter_Conversion
	sts _DC_highpass_filter,R16
	.dbline 5820
; 	bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter6);
	lds R16,_RAW_bandwidth_lowpass_filter6
	xcall _Bandwidth_Lowpass_Filter_Conversion
	sts _bandwidth_lowpass_filter,R16
	.dbline 5821
; 	LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter6);
	lds R16,_RAW_LFE_lowpass_filter6
	xcall _LFE_Lowpass_Filter_Conversion
	sts _LFE_lowpass_filter,R16
	.dbline 5822
; 	surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn6);
	lds R16,_RAW_surround_3db_attn6
	xcall _Surround_3db_Attn_Conversion
	sts _surround_3db_attn,R16
	.dbline 5823
; 	surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift6);
	lds R16,_RAW_surround_90_phase_shift6
	xcall _Surround_Phase_Shift_Conversion
	sts _surround_90_phase_shift,R16
	.dbline 5825
; 	   
; 	if (RAW_extra_bitstream_mode1_6 != 0){
	lds R2,_RAW_extra_bitstream_mode1_6
	tst R2
	breq L2062
	.dbline 5825
	.dbline 5826
; 	   DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix6);
	lds R16,_RAW_DD_stereo_downmix6
	xcall _Dolby_Stereo_Downmix_Conversion
	sts _DD_stereo_downmix,R16
	.dbline 5827
; 	   if (DD_stereo_downmix != 0){
	tst R16
	breq L2064
	.dbline 5827
	.dbline 5828
; 	   	  DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix6);
	lds R16,_RAW_DD_lt_rt_surround_mix6
	xcall _Dolby_Lt_Rt_Surround_Conversion
	sts _DD_lt_rt_surround_mix,R16
	.dbline 5829
; 	   	  DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix6);
	lds R16,_RAW_DD_lt_rt_center_mix6
	xcall _Dolby_Lt_Rt_Center_Conversion
	sts _DD_lt_rt_center_mix,R16
	.dbline 5830
; 	   	  DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix6);
	lds R16,_RAW_DD_lo_ro_center_mix6
	xcall _Dolby_Lo_Ro_Center_Conversion
	sts _DD_lo_ro_center_mix,R16
	.dbline 5831
; 	   	  DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix6);
	lds R16,_RAW_DD_lo_ro_surround_mix6
	xcall _Dolby_Lo_Ro_Surround_Conversion
	sts _DD_lo_ro_surround_mix,R16
	.dbline 5832
; 		  }
	xjmp L2063
L2064:
	.dbline 5833
; 	   else{
	.dbline 5834
; 	      DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5835
; 	   	  DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5836
; 	   	  DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5837
; 	   	  DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5838
; 	   	  }
	.dbline 5839
; 	   }
	xjmp L2063
L2062:
	.dbline 5840
; 	else{
	.dbline 5841
; 	   DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5842
; 	   DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5843
; 	   DD_stereo_downmix = NOT_AVAILABLE;
	sts _DD_stereo_downmix,R24
	.dbline 5844
; 	   DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5845
; 	   DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5846
; 	   }
L2063:
	.dbline 5848
; 	   
; 	if (RAW_extra_bitstream_mode2_6 != 0){
	lds R2,_RAW_extra_bitstream_mode2_6
	tst R2
	breq L2066
	.dbline 5848
	.dbline 5849
; 	   dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex6);
	lds R16,_RAW_dolby_surround_ex6
	xcall _Dolby_Surround_Ex_Conversion
	sts _dolby_surround_ex,R16
	.dbline 5850
; 	   dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone6);
	lds R16,_RAW_dolby_headphone6
	xcall _Dolby_Headphone_Conversion
	sts _dolby_headphone,R16
	.dbline 5851
; 	   ad_converter = AD_Converter_Conversion(RAW_ad_converter6);
	lds R16,_RAW_ad_converter6
	xcall _AD_Converter_Conversion
	sts _ad_converter,R16
	.dbline 5852
; 	   if (RAW_dynamic_range_gain_exist6 != 0)
	lds R2,_RAW_dynamic_range_gain_exist6
	tst R2
	breq L2068
	.dbline 5853
; 	   	  dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain6);
	lds R16,_RAW_dynamic_range_gain6
	xcall _Dynamic_Range_Gain_Conversion
	sts _dynamic_range_gain,R16
	xjmp L2069
L2068:
	.dbline 5855
; 	   else
; 	   	  dynamic_range_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _dynamic_range_gain,R24
L2069:
	.dbline 5857
; 		  
; 	   if (RAW_compression_gain_exist6 != 0)
	lds R2,_RAW_compression_gain_exist6
	tst R2
	breq L2070
	.dbline 5858
; 	   	  compression_gain = Compression_Gain_Conversion(RAW_compression_gain6);
	lds R16,_RAW_compression_gain6
	xcall _Compression_Gain_Conversion
	sts _compression_gain,R16
	xjmp L2067
L2070:
	.dbline 5860
; 	   else
; 	   	  compression_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _compression_gain,R24
	.dbline 5861
; 	   }
	xjmp L2067
L2066:
	.dbline 5862
; 	else{
	.dbline 5863
; 	   dolby_surround_ex = NOT_AVAILABLE;
	ldi R24,255
	sts _dolby_surround_ex,R24
	.dbline 5864
; 	   dolby_headphone = NOT_AVAILABLE;
	sts _dolby_headphone,R24
	.dbline 5865
; 	   ad_converter = NOT_AVAILABLE;
	sts _ad_converter,R24
	.dbline 5866
; 	   dynamic_range_gain = NOT_AVAILABLE;
	sts _dynamic_range_gain,R24
	.dbline 5867
; 	   compression_gain = NOT_AVAILABLE;
	sts _compression_gain,R24
	.dbline 5868
; 	   }
L2067:
	.dbline 5869
; 	if (RAW_audio_production_info6 != 0){
	lds R2,_RAW_audio_production_info6
	tst R2
	breq L2072
	.dbline 5869
	.dbline 5870
; 	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level6);
	lds R16,_RAW_DD_mix_level6
	xcall _Dolby_MixLevel_Conversion
	sts _mixlevel,R16
	.dbline 5871
; 	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type6);
	lds R16,_RAW_DD_room_type6
	xcall _Dolby_RoomType_Conversion
	sts _room_type,R16
	.dbline 5872
; 	   }
	xjmp L2073
L2072:
	.dbline 5873
; 	else{
	.dbline 5874
; 	   mixlevel = NOT_AVAILABLE;
	ldi R24,255
	sts _mixlevel,R24
	.dbline 5875
; 	   room_type = NOT_AVAILABLE;
	sts _room_type,R24
	.dbline 5876
; 	   }
L2073:
	.dbline 5877
; 	}
L2060:
	.dbline 5878
;  if (ProgramNumber == NO7){
	lds R24,_ProgramNumber
	cpi R24,55
	breq X78
	xjmp L2074
X78:
	.dbline 5878
	.dbline 5879
;  	Dolby_Dialogue_Normalization_Conversion7();
	xcall _Dolby_Dialogue_Normalization_Conversion7
	.dbline 5880
; 	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel7);
	lds R16,_RAW_center_mixlevel7
	xcall _Center_Mixlevel_Conversion
	sts _center_mixlevel,R16
	.dbline 5881
; 	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel7);
	lds R16,_RAW_surround_mixlevel7
	xcall _Surround_Mixlevel_Conversion
	sts _surround_mixlevel,R16
	.dbline 5882
; 	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode7);
	lds R16,_RAW_dolby_bitstream_mode7
	xcall _Dolby_Bitstream_Conversion
	sts _dolby_bitstream_mode,R16
	.dbline 5883
; 	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode7);
	lds R16,_RAW_dolby_surround_mode7
	xcall _Dolby_Surround_Conversion
	sts _dolby_surround_mode,R16
	.dbline 5884
; 	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation7);
	lds R16,_RAW_rf_overmodulation7
	xcall _RF_Overmodulation_Conversion
	sts _rf_overmodulation,R16
	.dbline 5885
; 	begin_gain = Begin_Gain_Conversion(RAW_begin_gain7_1, RAW_begin_gain7_2);
	lds R18,_RAW_begin_gain7_2
	lds R16,_RAW_begin_gain7_1
	xcall _Begin_Gain_Conversion
	sts _begin_gain+1,R17
	sts _begin_gain,R16
	.dbline 5886
; 	end_gain = End_Gain_Conversion(RAW_end_gain7_1, RAW_end_gain7_2);
	lds R18,_RAW_end_gain7_2
	lds R16,_RAW_end_gain7_1
	xcall _End_Gain_Conversion
	sts _end_gain+1,R17
	sts _end_gain,R16
	.dbline 5887
; 	original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream7);
	lds R16,_RAW_original_bitstream7
	xcall _Original_Bitstream_Conversion
	sts _original_bitstream,R16
	.dbline 5888
; 	copyright = Copyright_Conversion(RAW_copyright7);
	lds R16,_RAW_copyright7
	xcall _Copyright_Conversion
	sts _copyright,R16
	.dbline 5889
; 	DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter7);
	lds R16,_RAW_DC_highpass_filter7
	xcall _DC_Highpass_Filter_Conversion
	sts _DC_highpass_filter,R16
	.dbline 5890
; 	bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter7);
	lds R16,_RAW_bandwidth_lowpass_filter7
	xcall _Bandwidth_Lowpass_Filter_Conversion
	sts _bandwidth_lowpass_filter,R16
	.dbline 5891
; 	LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter7);
	lds R16,_RAW_LFE_lowpass_filter7
	xcall _LFE_Lowpass_Filter_Conversion
	sts _LFE_lowpass_filter,R16
	.dbline 5892
; 	surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn7);
	lds R16,_RAW_surround_3db_attn7
	xcall _Surround_3db_Attn_Conversion
	sts _surround_3db_attn,R16
	.dbline 5893
; 	surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift7);
	lds R16,_RAW_surround_90_phase_shift7
	xcall _Surround_Phase_Shift_Conversion
	sts _surround_90_phase_shift,R16
	.dbline 5895
; 	   
; 	if (RAW_extra_bitstream_mode1_7 != 0){
	lds R2,_RAW_extra_bitstream_mode1_7
	tst R2
	breq L2076
	.dbline 5895
	.dbline 5896
; 	   DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix7);
	lds R16,_RAW_DD_stereo_downmix7
	xcall _Dolby_Stereo_Downmix_Conversion
	sts _DD_stereo_downmix,R16
	.dbline 5897
; 	   if (DD_stereo_downmix != 0){
	tst R16
	breq L2078
	.dbline 5897
	.dbline 5898
; 	   	  DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix7);
	lds R16,_RAW_DD_lt_rt_surround_mix7
	xcall _Dolby_Lt_Rt_Surround_Conversion
	sts _DD_lt_rt_surround_mix,R16
	.dbline 5899
; 	   	  DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix7);
	lds R16,_RAW_DD_lt_rt_center_mix7
	xcall _Dolby_Lt_Rt_Center_Conversion
	sts _DD_lt_rt_center_mix,R16
	.dbline 5900
; 	   	  DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix7);
	lds R16,_RAW_DD_lo_ro_center_mix7
	xcall _Dolby_Lo_Ro_Center_Conversion
	sts _DD_lo_ro_center_mix,R16
	.dbline 5901
; 	   	  DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix7);
	lds R16,_RAW_DD_lo_ro_surround_mix7
	xcall _Dolby_Lo_Ro_Surround_Conversion
	sts _DD_lo_ro_surround_mix,R16
	.dbline 5902
; 	   	  }
	xjmp L2077
L2078:
	.dbline 5903
; 	   else{
	.dbline 5904
; 	      DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5905
; 	   	  DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5906
; 	   	  DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5907
; 	   	  DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5908
; 	   	  }
	.dbline 5909
; 	   }
	xjmp L2077
L2076:
	.dbline 5910
; 	else{
	.dbline 5911
; 	   DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5912
; 	   DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5913
; 	   DD_stereo_downmix = NOT_AVAILABLE;
	sts _DD_stereo_downmix,R24
	.dbline 5914
; 	   DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5915
; 	   DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5916
; 	   }
L2077:
	.dbline 5918
; 	   
; 	if (RAW_extra_bitstream_mode2_7 != 0){
	lds R2,_RAW_extra_bitstream_mode2_7
	tst R2
	breq L2080
	.dbline 5918
	.dbline 5919
; 	   dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex7);
	lds R16,_RAW_dolby_surround_ex7
	xcall _Dolby_Surround_Ex_Conversion
	sts _dolby_surround_ex,R16
	.dbline 5920
; 	   dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone7);
	lds R16,_RAW_dolby_headphone7
	xcall _Dolby_Headphone_Conversion
	sts _dolby_headphone,R16
	.dbline 5921
; 	   ad_converter = AD_Converter_Conversion(RAW_ad_converter7);
	lds R16,_RAW_ad_converter7
	xcall _AD_Converter_Conversion
	sts _ad_converter,R16
	.dbline 5922
; 	   if (RAW_dynamic_range_gain_exist7 != 0)
	lds R2,_RAW_dynamic_range_gain_exist7
	tst R2
	breq L2082
	.dbline 5923
; 	   	  dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain7);
	lds R16,_RAW_dynamic_range_gain7
	xcall _Dynamic_Range_Gain_Conversion
	sts _dynamic_range_gain,R16
	xjmp L2083
L2082:
	.dbline 5925
; 	   else
; 	   	  dynamic_range_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _dynamic_range_gain,R24
L2083:
	.dbline 5927
; 		  
; 	   if (RAW_compression_gain_exist7 != 0)
	lds R2,_RAW_compression_gain_exist7
	tst R2
	breq L2084
	.dbline 5928
; 	   	  compression_gain = Compression_Gain_Conversion(RAW_compression_gain7);
	lds R16,_RAW_compression_gain7
	xcall _Compression_Gain_Conversion
	sts _compression_gain,R16
	xjmp L2081
L2084:
	.dbline 5930
; 	   else
; 	   	  compression_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _compression_gain,R24
	.dbline 5931
; 	   }
	xjmp L2081
L2080:
	.dbline 5932
; 	else{
	.dbline 5933
; 	   dolby_surround_ex = NOT_AVAILABLE;
	ldi R24,255
	sts _dolby_surround_ex,R24
	.dbline 5934
; 	   dolby_headphone = NOT_AVAILABLE;
	sts _dolby_headphone,R24
	.dbline 5935
; 	   ad_converter = NOT_AVAILABLE;
	sts _ad_converter,R24
	.dbline 5936
; 	   dynamic_range_gain = NOT_AVAILABLE;
	sts _dynamic_range_gain,R24
	.dbline 5937
; 	   compression_gain = NOT_AVAILABLE;
	sts _compression_gain,R24
	.dbline 5938
; 	   }
L2081:
	.dbline 5940
; 	   
; 	if (RAW_audio_production_info7 != 0){
	lds R2,_RAW_audio_production_info7
	tst R2
	breq L2086
	.dbline 5940
	.dbline 5941
; 	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level7);
	lds R16,_RAW_DD_mix_level7
	xcall _Dolby_MixLevel_Conversion
	sts _mixlevel,R16
	.dbline 5942
; 	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type7);
	lds R16,_RAW_DD_room_type7
	xcall _Dolby_RoomType_Conversion
	sts _room_type,R16
	.dbline 5943
; 	   }
	xjmp L2087
L2086:
	.dbline 5944
; 	else{
	.dbline 5945
; 	   mixlevel = NOT_AVAILABLE;
	ldi R24,255
	sts _mixlevel,R24
	.dbline 5946
; 	   room_type = NOT_AVAILABLE;
	sts _room_type,R24
	.dbline 5947
; 	   }
L2087:
	.dbline 5948
; 	}
L2074:
	.dbline 5949
;  if (ProgramNumber == NO8){
	lds R24,_ProgramNumber
	cpi R24,56
	breq X79
	xjmp L2088
X79:
	.dbline 5949
	.dbline 5950
;  	Dolby_Dialogue_Normalization_Conversion8();
	xcall _Dolby_Dialogue_Normalization_Conversion8
	.dbline 5951
; 	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel8);
	lds R16,_RAW_center_mixlevel8
	xcall _Center_Mixlevel_Conversion
	sts _center_mixlevel,R16
	.dbline 5952
; 	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel8);
	lds R16,_RAW_surround_mixlevel8
	xcall _Surround_Mixlevel_Conversion
	sts _surround_mixlevel,R16
	.dbline 5953
; 	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode8);
	lds R16,_RAW_dolby_bitstream_mode8
	xcall _Dolby_Bitstream_Conversion
	sts _dolby_bitstream_mode,R16
	.dbline 5954
; 	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode8);
	lds R16,_RAW_dolby_surround_mode8
	xcall _Dolby_Surround_Conversion
	sts _dolby_surround_mode,R16
	.dbline 5955
; 	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation8);
	lds R16,_RAW_rf_overmodulation8
	xcall _RF_Overmodulation_Conversion
	sts _rf_overmodulation,R16
	.dbline 5956
; 	begin_gain = Begin_Gain_Conversion(RAW_begin_gain8_1, RAW_begin_gain8_2);
	lds R18,_RAW_begin_gain8_2
	lds R16,_RAW_begin_gain8_1
	xcall _Begin_Gain_Conversion
	sts _begin_gain+1,R17
	sts _begin_gain,R16
	.dbline 5957
; 	end_gain = End_Gain_Conversion(RAW_end_gain8_1, RAW_end_gain8_2);
	lds R18,_RAW_end_gain8_2
	lds R16,_RAW_end_gain8_1
	xcall _End_Gain_Conversion
	sts _end_gain+1,R17
	sts _end_gain,R16
	.dbline 5958
; 	original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream8);
	lds R16,_RAW_original_bitstream8
	xcall _Original_Bitstream_Conversion
	sts _original_bitstream,R16
	.dbline 5959
; 	copyright = Copyright_Conversion(RAW_copyright8);
	lds R16,_RAW_copyright8
	xcall _Copyright_Conversion
	sts _copyright,R16
	.dbline 5960
; 	DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter8);
	lds R16,_RAW_DC_highpass_filter8
	xcall _DC_Highpass_Filter_Conversion
	sts _DC_highpass_filter,R16
	.dbline 5961
; 	bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter8);
	lds R16,_RAW_bandwidth_lowpass_filter8
	xcall _Bandwidth_Lowpass_Filter_Conversion
	sts _bandwidth_lowpass_filter,R16
	.dbline 5962
; 	LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter8);
	lds R16,_RAW_LFE_lowpass_filter8
	xcall _LFE_Lowpass_Filter_Conversion
	sts _LFE_lowpass_filter,R16
	.dbline 5963
; 	surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn8);
	lds R16,_RAW_surround_3db_attn8
	xcall _Surround_3db_Attn_Conversion
	sts _surround_3db_attn,R16
	.dbline 5964
; 	surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift8);
	lds R16,_RAW_surround_90_phase_shift8
	xcall _Surround_Phase_Shift_Conversion
	sts _surround_90_phase_shift,R16
	.dbline 5966
; 	   
; 	if (RAW_extra_bitstream_mode1_8 != 0){
	lds R2,_RAW_extra_bitstream_mode1_8
	tst R2
	breq L2090
	.dbline 5966
	.dbline 5967
; 	   DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix8);
	lds R16,_RAW_DD_stereo_downmix8
	xcall _Dolby_Stereo_Downmix_Conversion
	sts _DD_stereo_downmix,R16
	.dbline 5968
; 	   if (DD_stereo_downmix != 0){
	tst R16
	breq L2092
	.dbline 5968
	.dbline 5969
; 	   	  DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix8);
	lds R16,_RAW_DD_lt_rt_surround_mix8
	xcall _Dolby_Lt_Rt_Surround_Conversion
	sts _DD_lt_rt_surround_mix,R16
	.dbline 5970
; 	   	  DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix8);
	lds R16,_RAW_DD_lt_rt_center_mix8
	xcall _Dolby_Lt_Rt_Center_Conversion
	sts _DD_lt_rt_center_mix,R16
	.dbline 5971
; 	   	  DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix8);
	lds R16,_RAW_DD_lo_ro_center_mix8
	xcall _Dolby_Lo_Ro_Center_Conversion
	sts _DD_lo_ro_center_mix,R16
	.dbline 5972
; 	   	  DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix8);
	lds R16,_RAW_DD_lo_ro_surround_mix8
	xcall _Dolby_Lo_Ro_Surround_Conversion
	sts _DD_lo_ro_surround_mix,R16
	.dbline 5973
; 		  }
	xjmp L2091
L2092:
	.dbline 5974
; 	   else{
	.dbline 5975
; 	      DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5976
; 	   	  DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5977
; 	   	  DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5978
; 	   	  DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5979
; 	   	  }
	.dbline 5980
; 	   }
	xjmp L2091
L2090:
	.dbline 5981
; 	else{
	.dbline 5982
; 	   DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 5983
; 	   DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 5984
; 	   DD_stereo_downmix = NOT_AVAILABLE;
	sts _DD_stereo_downmix,R24
	.dbline 5985
; 	   DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 5986
; 	   DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 5987
; 	   }
L2091:
	.dbline 5989
; 	   
; 	if (RAW_extra_bitstream_mode2_8 != 0){
	lds R2,_RAW_extra_bitstream_mode2_8
	tst R2
	breq L2094
	.dbline 5989
	.dbline 5990
; 	   dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex8);
	lds R16,_RAW_dolby_surround_ex8
	xcall _Dolby_Surround_Ex_Conversion
	sts _dolby_surround_ex,R16
	.dbline 5991
; 	   dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone8);
	lds R16,_RAW_dolby_headphone8
	xcall _Dolby_Headphone_Conversion
	sts _dolby_headphone,R16
	.dbline 5992
; 	   ad_converter = AD_Converter_Conversion(RAW_ad_converter8);
	lds R16,_RAW_ad_converter8
	xcall _AD_Converter_Conversion
	sts _ad_converter,R16
	.dbline 5993
; 	   if (RAW_dynamic_range_gain_exist8 != 0)
	lds R2,_RAW_dynamic_range_gain_exist8
	tst R2
	breq L2096
	.dbline 5994
; 	   	  dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain8);
	lds R16,_RAW_dynamic_range_gain8
	xcall _Dynamic_Range_Gain_Conversion
	sts _dynamic_range_gain,R16
	xjmp L2097
L2096:
	.dbline 5996
; 	   else
; 	   	  dynamic_range_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _dynamic_range_gain,R24
L2097:
	.dbline 5998
; 		  
; 	   if (RAW_compression_gain_exist8 != 0)
	lds R2,_RAW_compression_gain_exist8
	tst R2
	breq L2098
	.dbline 5999
; 	   	  compression_gain = Compression_Gain_Conversion(RAW_compression_gain8);
	lds R16,_RAW_compression_gain8
	xcall _Compression_Gain_Conversion
	sts _compression_gain,R16
	xjmp L2095
L2098:
	.dbline 6001
; 	   else
; 	   	  compression_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _compression_gain,R24
	.dbline 6002
; 	   }
	xjmp L2095
L2094:
	.dbline 6003
; 	else{
	.dbline 6004
; 	   dolby_surround_ex = NOT_AVAILABLE;
	ldi R24,255
	sts _dolby_surround_ex,R24
	.dbline 6005
; 	   dolby_headphone = NOT_AVAILABLE;
	sts _dolby_headphone,R24
	.dbline 6006
; 	   ad_converter = NOT_AVAILABLE;
	sts _ad_converter,R24
	.dbline 6007
; 	   dynamic_range_gain = NOT_AVAILABLE;
	sts _dynamic_range_gain,R24
	.dbline 6008
; 	   compression_gain = NOT_AVAILABLE;
	sts _compression_gain,R24
	.dbline 6009
; 	   }
L2095:
	.dbline 6010
; 	if (RAW_audio_production_info8 != 0){
	lds R2,_RAW_audio_production_info8
	tst R2
	breq L2100
	.dbline 6010
	.dbline 6011
; 	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level8);
	lds R16,_RAW_DD_mix_level8
	xcall _Dolby_MixLevel_Conversion
	sts _mixlevel,R16
	.dbline 6012
; 	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type8);
	lds R16,_RAW_DD_room_type8
	xcall _Dolby_RoomType_Conversion
	sts _room_type,R16
	.dbline 6013
; 	   }
	xjmp L2101
L2100:
	.dbline 6014
; 	else{
	.dbline 6015
; 	   mixlevel = NOT_AVAILABLE;
	ldi R24,255
	sts _mixlevel,R24
	.dbline 6016
; 	   room_type = NOT_AVAILABLE;
	sts _room_type,R24
	.dbline 6017
; 	   }
L2101:
	.dbline 6018
L2088:
	.dbline -2
L1989:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Bitstream_Format_Conversion _Dolby_Bitstream_Format_Conversion fV
;           data -> R20
	.even
_Dolby_Bitstream_Format_Conversion::
	xcall push_gset1
	.dbline -1
	.dbline 6025
; 	}
;  
; }
; /****************************************************************/
; // format =  1 (PCM), 2 (Dolby Digital), 3 (Dolby E)
; /****************************************************************/
; void Dolby_Bitstream_Format_Conversion(void)
; {
	.dbline 6028
;  unsigned char data;
;  
;  if (mode != MODE4){
	lds R24,_mode
	cpi R24,4
	brne X84
	xjmp L2103
X84:
	.dbline 6028
	.dbline 6029
; 	if (lock_status == 0)
	lds R2,_lock_status
	tst R2
	brne L2105
	.dbline 6030
; 	   Dformat = 0;
	clr R2
	sts _Dformat,R2
	xjmp L2106
L2105:
	.dbline 6031
; 	else{
	.dbline 6032
; 	  switch(RAW_bitstream_format){
	lds R20,_RAW_bitstream_format
	clr R21
	cpi R20,48
	ldi R30,0
	cpc R21,R30
	breq L2113
	ldi R24,48
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brlt L2118
L2117:
	cpi R20,16
	ldi R30,0
	cpc R21,R30
	breq L2111
	ldi R24,16
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brlt L2120
L2119:
	cpi R20,0
	cpc R20,R21
	breq L2110
X80:
	xjmp L2107
L2120:
	cpi R20,32
	ldi R30,0
	cpc R21,R30
	breq L2112
	xjmp L2107
L2118:
	cpi R20,80
	ldi R30,0
	cpc R21,R30
	breq L2115
	ldi R24,80
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brlt L2122
L2121:
	cpi R20,64
	ldi R30,0
	cpc R21,R30
	breq L2114
	xjmp L2107
L2122:
	cpi R20,96
	ldi R30,0
	cpc R21,R30
	breq L2116
	xjmp L2107
X81:
	.dbline 6032
L2110:
	.dbline 6034
;  	  	 case 0:					  //Dolby Digital 32 bit
; 	  	   Dformat = 2;			  
	ldi R24,2
	sts _Dformat,R24
	.dbline 6035
; 		   break;
	xjmp L2108
L2111:
	.dbline 6037
; 	  	 case 0x10:					  //Dolby D 16-bit ch 1
; 	   	   Dformat = 2;			  
	ldi R24,2
	sts _Dformat,R24
	.dbline 6038
; 		   break;
	xjmp L2108
L2112:
	.dbline 6040
; 	  	 case 0x20:					  //Dolby D 16-bit ch 2
; 	  	   Dformat = 2;			  
	ldi R24,2
	sts _Dformat,R24
	.dbline 6041
; 		   break;
	xjmp L2108
L2113:
	.dbline 6043
; 	  	 case 0x30:					  //Dolby D 16-bit ch 1 & 2
; 	  	   Dformat = 2;			  
	ldi R24,2
	sts _Dformat,R24
	.dbline 6044
; 		   break;
	xjmp L2108
L2114:
	.dbline 6046
; 	  	 case 0x40:					  //Dolby E 24-bit 
; 	  	   Dformat = 3;
	ldi R24,3
	sts _Dformat,R24
	.dbline 6047
; 		   break;
	xjmp L2108
L2115:
	.dbline 6049
; 	  	 case 0x50:					  //Dolby E 20-bit 
; 	  	   Dformat = 3;
	ldi R24,3
	sts _Dformat,R24
	.dbline 6050
; 		   break;
	xjmp L2108
L2116:
	.dbline 6052
; 	   	 case 0x60:					  //Dolby E 16-bit 
; 	  	   Dformat = 3;
	ldi R24,3
	sts _Dformat,R24
	.dbline 6053
; 		   break;
	xjmp L2108
L2107:
	.dbline 6055
; 	  	 default:				  	  //PCM
; 	  	   Dformat = 1;
	ldi R24,1
	sts _Dformat,R24
	.dbline 6056
; 		   }
L2108:
	.dbline 6057
; 	 	}
L2106:
	.dbline 6058
; 	}
L2103:
	.dbline 6060
; 	
;  if (mode == MODE4){
	lds R24,_mode
	cpi R24,4
	breq X85
	xjmp L2123
X85:
	.dbline 6060
	.dbline 6061
; 	data = INVERT_DATA(Adata);
	lds R16,_Adata
	xcall _INVERT_DATA
	mov R20,R16
	.dbline 6062
; 	if (input != NO4){
	lds R24,_input
	cpi R24,52
	breq L2125
	.dbline 6062
	.dbline 6063
; 	   if ((data & 0x07) == 0)
	mov R24,R20
	andi R24,7
	brne L2127
	.dbline 6064
; 	   	  Dformat = 0;	   //No Lock
	clr R2
	sts _Dformat,R2
	xjmp L2126
L2127:
	.dbline 6066
; 	   else
; 	   	  Dformat = 1;	   //PCM
	ldi R24,1
	sts _Dformat,R24
	.dbline 6067
; 	   }
	xjmp L2126
L2125:
	.dbline 6068
; 	else{
	.dbline 6069
; 	   if (lock_status == 0)
	lds R2,_lock_status
	tst R2
	brne L2129
	.dbline 6070
; 	   	Dformat = 0;
	clr R2
	sts _Dformat,R2
	xjmp L2130
L2129:
	.dbline 6071
; 	   else{
	.dbline 6072
; 	    switch(RAW_bitstream_format){
	lds R20,_RAW_bitstream_format
	clr R21
	cpi R20,48
	ldi R30,0
	cpc R21,R30
	breq L2137
	ldi R24,48
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brlt L2142
L2141:
	cpi R20,16
	ldi R30,0
	cpc R21,R30
	breq L2135
	ldi R24,16
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brlt L2144
L2143:
	cpi R20,0
	cpc R20,R21
	breq L2134
X82:
	xjmp L2131
L2144:
	cpi R20,32
	ldi R30,0
	cpc R21,R30
	breq L2136
	xjmp L2131
L2142:
	cpi R20,80
	ldi R30,0
	cpc R21,R30
	breq L2139
	ldi R24,80
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brlt L2146
L2145:
	cpi R20,64
	ldi R30,0
	cpc R21,R30
	breq L2138
	xjmp L2131
L2146:
	cpi R20,96
	ldi R30,0
	cpc R21,R30
	breq L2140
	xjmp L2131
X83:
	.dbline 6072
L2134:
	.dbline 6074
;  	  	 case 0:					  //Dolby Digital
; 	  	   Dformat = 2;			  
	ldi R24,2
	sts _Dformat,R24
	.dbline 6075
; 		   break;
	xjmp L2132
L2135:
	.dbline 6077
; 	  	 case 0x10:					  //Dolby D 16-bit ch 1
; 	   	   Dformat = 2;			  
	ldi R24,2
	sts _Dformat,R24
	.dbline 6078
; 		   break;
	xjmp L2132
L2136:
	.dbline 6080
; 	  	 case 0x20:					  //Dolby D 16-bit ch 2
; 	  	   Dformat = 2;			  
	ldi R24,2
	sts _Dformat,R24
	.dbline 6081
; 		   break;
	xjmp L2132
L2137:
	.dbline 6083
; 	  	 case 0x30:					  //Dolby D 16-bit ch 1 & 2
; 	  	   Dformat = 2;			  
	ldi R24,2
	sts _Dformat,R24
	.dbline 6084
; 		   break;
	xjmp L2132
L2138:
	.dbline 6086
; 	  	 case 0x40:					  //Dolby E 24-bit 
; 	  	   Dformat = 3;
	ldi R24,3
	sts _Dformat,R24
	.dbline 6087
; 		   break;
	xjmp L2132
L2139:
	.dbline 6089
; 	  	 case 0x50:					  //Dolby E 20-bit 
; 	  	   Dformat = 3;
	ldi R24,3
	sts _Dformat,R24
	.dbline 6090
; 		   break;
	xjmp L2132
L2140:
	.dbline 6092
; 	   	 case 0x60:					  //Dolby E 16-bit 
; 	  	   Dformat = 3;
	ldi R24,3
	sts _Dformat,R24
	.dbline 6093
; 		   break;
	xjmp L2132
L2131:
	.dbline 6095
; 	  	 default:				  	  //PCM
; 	  	   Dformat = 1;
	ldi R24,1
	sts _Dformat,R24
	.dbline 6096
; 		   }
L2132:
	.dbline 6097
; 		 }
L2130:
	.dbline 6098
; 	   }
L2126:
	.dbline 6099
L2123:
	.dbline -2
L2102:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r data 20 c
	.dbend
	.dbfunc e Dolby_Frame_Rate_Conversion _Dolby_Frame_Rate_Conversion fV
	.even
_Dolby_Frame_Rate_Conversion::
	.dbline -1
	.dbline 6103
; 	}
; }
; /****************************************************************/
; void Dolby_Frame_Rate_Conversion(void)
; {
	.dbline 6105
;  //if (update_dolby_frame_rate == YES){
;  	if (Dformat == 3)	
	lds R24,_Dformat
	cpi R24,3
	brne L2148
	.dbline 6106
; 	  frame_rate = RAW_dolby_frame_rate;
	lds R2,_RAW_dolby_frame_rate
	sts _frame_rate,R2
	xjmp L2149
L2148:
	.dbline 6108
	ldi R24,255
	sts _frame_rate,R24
L2149:
	.dbline -2
L2147:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Program_Configuration_Conversion _Dolby_Program_Configuration_Conversion fV
	.even
_Dolby_Program_Configuration_Conversion::
	.dbline -1
	.dbline 6131
	.dbline 6133
	lds R24,_Dformat
	cpi R24,3
	brne L2151
	.dbline 6133
	.dbline 6134
	lds R2,_RAW_program_configuration
	sts _configuration,R2
	.dbline 6136
L2151:
	.dbline -2
L2150:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Digital_Program_Configuration_Conversion _Dolby_Digital_Program_Configuration_Conversion fV
	.even
_Dolby_Digital_Program_Configuration_Conversion::
	.dbline -1
	.dbline 6141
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
	.dbline 6143
;  //if (update_DD_program_configuration == YES){
;  	if (Dformat == 2){	// aslong as it is Dolby Digital
	lds R24,_Dformat
	cpi R24,2
	breq X88
	xjmp L2154
X88:
	.dbline 6143
	.dbline 6144
;  		switch(RAW_DD_program_configuration){
	lds R16,_RAW_DD_program_configuration
	clr R17
	cpi R16,96
	ldi R30,0
	cpc R17,R30
	breq L2162
	ldi R24,96
	ldi R25,0
	cp R24,R16
	cpc R25,R17
	brlt L2177
L2176:
	cpi R16,32
	ldi R30,0
	cpc R17,R30
	breq L2160
	ldi R24,32
	ldi R25,0
	cp R24,R16
	cpc R25,R17
	brlt L2179
L2178:
	cpi R16,0
	cpc R16,R17
	breq L2159
X86:
	xjmp L2156
L2179:
	cpi R16,64
	ldi R30,0
	cpc R17,R30
	breq L2161
	xjmp L2156
L2177:
	cpi R16,160
	ldi R30,0
	cpc R17,R30
	breq L2168
	ldi R24,160
	ldi R25,0
	cp R24,R16
	cpc R25,R17
	brlt L2181
L2180:
	cpi R16,128
	ldi R30,0
	cpc R17,R30
	breq L2165
	xjmp L2156
L2181:
	cpi R16,192
	ldi R30,0
	cpc R17,R30
	breq L2171
	xjmp L2156
X87:
	.dbline 6144
L2159:
	.dbline 6146
;  	  	   case 0x00:					  //1+1
; 	  	   		configuration = 0;
	clr R2
	sts _configuration,R2
	.dbline 6147
; 				break;
	xjmp L2157
L2160:
	.dbline 6149
; 	  	   case 0x20:					  //1/0
; 	       		configuration = 1;
	ldi R24,1
	sts _configuration,R24
	.dbline 6150
; 				break;
	xjmp L2157
L2161:
	.dbline 6152
; 	  	   case 0x40:					  //2/0
; 	  	   		configuration = 2;
	ldi R24,2
	sts _configuration,R24
	.dbline 6153
; 				break;
	xjmp L2157
L2162:
	.dbline 6155
; 	  	   case 0x60:					  //3/0
; 	  	   		configuration = 3;
	ldi R24,3
	sts _configuration,R24
	.dbline 6156
; 				if (RAW_LFE_configuration != 0)
	lds R2,_RAW_LFE_configuration
	tst R2
	breq L2157
	.dbline 6157
;   				   configuration = 12;
	ldi R24,12
	sts _configuration,R24
	.dbline 6158
; 				break;
	xjmp L2157
L2165:
	.dbline 6160
; 	  	   case 0x80:					  //2/1
; 	  	   		configuration = 4;
	ldi R24,4
	sts _configuration,R24
	.dbline 6161
; 				if (RAW_LFE_configuration != 0)
	lds R2,_RAW_LFE_configuration
	tst R2
	breq L2157
	.dbline 6162
;   				   configuration = 11;
	ldi R24,11
	sts _configuration,R24
	.dbline 6163
; 				break;
	xjmp L2157
L2168:
	.dbline 6165
; 	  	   case 0xA0:					  //3/1
; 	  	   		configuration = 5;
	ldi R24,5
	sts _configuration,R24
	.dbline 6166
; 				if (RAW_LFE_configuration != 0)
	lds R2,_RAW_LFE_configuration
	tst R2
	breq L2157
	.dbline 6167
;   				   configuration = 10;
	ldi R24,10
	sts _configuration,R24
	.dbline 6168
; 				break;
	xjmp L2157
L2171:
	.dbline 6170
; 	  	   case 0xC0:					  //2/2
; 	  	   		configuration = 6;
	ldi R24,6
	sts _configuration,R24
	.dbline 6171
; 				if (RAW_LFE_configuration != 0)
	lds R2,_RAW_LFE_configuration
	tst R2
	breq L2157
	.dbline 6172
;   				   configuration = 9;
	ldi R24,9
	sts _configuration,R24
	.dbline 6173
; 				break;
	xjmp L2157
L2156:
	.dbline 6175
; 	  	   default:				  		  //3/2
; 	  	   		configuration = 7;
	ldi R24,7
	sts _configuration,R24
	.dbline 6176
; 				if (RAW_LFE_configuration != 0)
	lds R2,_RAW_LFE_configuration
	tst R2
	breq L2174
	.dbline 6177
; 				   configuration = 8;
	ldi R24,8
	sts _configuration,R24
L2174:
	.dbline 6178
; 				}
L2157:
	.dbline 6182
L2154:
	.dbline -2
L2153:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Digital_Data_Rate_Conversion _Dolby_Digital_Data_Rate_Conversion fV
	.even
_Dolby_Digital_Data_Rate_Conversion::
	.dbline -1
	.dbline 6186
; 	   		//}
;        //update_DD_program_configuration = NO;
; 	   //update_LFE_configuration = NO;
; 	   }
; }
; /****************************************************************/
; void Dolby_Digital_Data_Rate_Conversion(void)
; {
	.dbline 6187
;  if (Dformat == 2)
	lds R24,_Dformat
	cpi R24,2
	brne L2183
	.dbline 6188
;  	data_rate = RAW_dolby_digital_data_rate;
	lds R2,_RAW_dolby_digital_data_rate
	sts _data_rate,R2
	xjmp L2184
L2183:
	.dbline 6190
	ldi R24,255
	sts _data_rate,R24
L2184:
	.dbline -2
L2182:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Dialogue_Normalization_Conversion1 _Dolby_Dialogue_Normalization_Conversion1 fV
	.even
_Dolby_Dialogue_Normalization_Conversion1::
	.dbline -1
	.dbline 6244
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
	.dbline 6246
;  	//if (update_dialogue_normalization1 == YES){
;  	   dialnorm1 = RAW_DD_dialogue_normalization1;
	lds R2,_RAW_DD_dialogue_normalization1
	sts _dialnorm1,R2
	.dbline 6247
; 	   dialnorm = dialnorm1;
	sts _dialnorm,R2
	.dbline -2
L2185:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Dialogue_Normalization_Conversion2 _Dolby_Dialogue_Normalization_Conversion2 fV
	.even
_Dolby_Dialogue_Normalization_Conversion2::
	.dbline -1
	.dbline 6254
; 	   //update_dialogue_normalization1 = NO;
; 	   //}
; 
; }
; /****************************************************************/
; void Dolby_Dialogue_Normalization_Conversion2(void)
; {
	.dbline 6256
;  	//if (update_dialogue_normalization2 == YES){
;  	   dialnorm2 = RAW_DD_dialogue_normalization2;
	lds R2,_RAW_DD_dialogue_normalization2
	sts _dialnorm2,R2
	.dbline 6257
; 	   dialnorm = dialnorm2;
	sts _dialnorm,R2
	.dbline -2
L2186:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Dialogue_Normalization_Conversion3 _Dolby_Dialogue_Normalization_Conversion3 fV
	.even
_Dolby_Dialogue_Normalization_Conversion3::
	.dbline -1
	.dbline 6263
; 	   //update_dialogue_normalization2 = NO;
; 	   //}
; 
; }/****************************************************************/
; void Dolby_Dialogue_Normalization_Conversion3(void)
; {
	.dbline 6265
;  	//if (update_dialogue_normalization3 == YES){
;  	   dialnorm3 = RAW_DD_dialogue_normalization3;
	lds R2,_RAW_DD_dialogue_normalization3
	sts _dialnorm3,R2
	.dbline 6266
; 	   dialnorm = dialnorm3;
	sts _dialnorm,R2
	.dbline -2
L2187:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Dialogue_Normalization_Conversion4 _Dolby_Dialogue_Normalization_Conversion4 fV
	.even
_Dolby_Dialogue_Normalization_Conversion4::
	.dbline -1
	.dbline 6272
; 	   //update_dialogue_normalization3 = NO;
; 	   //}
; 
; }/****************************************************************/
; void Dolby_Dialogue_Normalization_Conversion4(void)
; {
	.dbline 6274
;  	//if (update_dialogue_normalization4 == YES){
;  	   dialnorm4 = RAW_DD_dialogue_normalization4;
	lds R2,_RAW_DD_dialogue_normalization4
	sts _dialnorm4,R2
	.dbline 6275
; 	   dialnorm = dialnorm4;
	sts _dialnorm,R2
	.dbline -2
L2188:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Dialogue_Normalization_Conversion5 _Dolby_Dialogue_Normalization_Conversion5 fV
	.even
_Dolby_Dialogue_Normalization_Conversion5::
	.dbline -1
	.dbline 6281
; 	   //update_dialogue_normalization4 = NO;
; 	   //}
; 
; }/****************************************************************/
; void Dolby_Dialogue_Normalization_Conversion5(void)
; {
	.dbline 6283
;  	//if (update_dialogue_normalization5 == YES){
;  	   dialnorm5 = RAW_DD_dialogue_normalization5;
	lds R2,_RAW_DD_dialogue_normalization5
	sts _dialnorm5,R2
	.dbline 6284
; 	   dialnorm = dialnorm5;
	sts _dialnorm,R2
	.dbline -2
L2189:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Dialogue_Normalization_Conversion6 _Dolby_Dialogue_Normalization_Conversion6 fV
	.even
_Dolby_Dialogue_Normalization_Conversion6::
	.dbline -1
	.dbline 6290
; 	   //update_dialogue_normalization5 = NO;
; 	   //}
; 
; }/****************************************************************/
; void Dolby_Dialogue_Normalization_Conversion6(void)
; {
	.dbline 6292
;  	//if (update_dialogue_normalization6 == YES){
;  	   dialnorm6 = RAW_DD_dialogue_normalization6;
	lds R2,_RAW_DD_dialogue_normalization6
	sts _dialnorm6,R2
	.dbline 6293
; 	   dialnorm = dialnorm6;
	sts _dialnorm,R2
	.dbline -2
L2190:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Dialogue_Normalization_Conversion7 _Dolby_Dialogue_Normalization_Conversion7 fV
	.even
_Dolby_Dialogue_Normalization_Conversion7::
	.dbline -1
	.dbline 6299
; 	   //update_dialogue_normalization6 = NO;
; 	   //}
; 
; }/****************************************************************/
; void Dolby_Dialogue_Normalization_Conversion7(void)
; {
	.dbline 6301
;  	//if (update_dialogue_normalization7 == YES){
;  	   dialnorm7 = RAW_DD_dialogue_normalization7;
	lds R2,_RAW_DD_dialogue_normalization7
	sts _dialnorm7,R2
	.dbline 6302
; 	   dialnorm = dialnorm7;
	sts _dialnorm,R2
	.dbline -2
L2191:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Dialogue_Normalization_Conversion8 _Dolby_Dialogue_Normalization_Conversion8 fV
	.even
_Dolby_Dialogue_Normalization_Conversion8::
	.dbline -1
	.dbline 6308
; 	   //update_dialogue_normalization7 = NO;
; 	   //}
; 
; }/****************************************************************/
; void Dolby_Dialogue_Normalization_Conversion8(void)
; {
	.dbline 6310
;  	//if (update_dialogue_normalization8 == YES){
;  	   dialnorm8 = RAW_DD_dialogue_normalization8;
	lds R2,_RAW_DD_dialogue_normalization8
	sts _dialnorm8,R2
	.dbline 6311
; 	   dialnorm = dialnorm8;
	sts _dialnorm,R2
	.dbline -2
L2192:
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
	.dbline 6318
; 	   //update_dialogue_normalization8 = NO;
; 	   //}
; 
; }
; /****************************************************************/
; unsigned char Dolby_MixLevel_Conversion(unsigned char data)
; {
	.dbline 6321
; 	unsigned char data1;
; 	
; 	data = data >> 1;
	lsr R16
	.dbline 6322
; 	data1 = data + 80;
	mov R20,R16
	subi R20,176    ; addi 80
	.dbline 6324
; 	 
;     return data1;
	mov R16,R20
	.dbline -2
L2193:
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
	.dbline 6328
; }
; /****************************************************************/
; unsigned char Dolby_RoomType_Conversion(unsigned char data)
; {
	.dbline 6331
; 	unsigned char data1;
; 	
; 	data = data >> 6;
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	.dbline 6332
; 	data1 = data;
	mov R20,R16
	.dbline 6334
; 	 
;     return data1;
	.dbline -2
L2194:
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
	.dbline 6338
; }
; /****************************************************************/
; unsigned char Dolby_Lt_Rt_Surround_Conversion(unsigned char data)
; {
	.dbline 6339
;  unsigned char data1=0;
	clr R20
	.dbline 6341
;  
;  data = data >> 3;
	lsr R16
	lsr R16
	lsr R16
	.dbline 6342
;  data1 = data;
	mov R20,R16
	.dbline 6344
;  
;  return data1;
	.dbline -2
L2195:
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
	.dbline 6348
; }
; /****************************************************************/
; unsigned char Dolby_Lt_Rt_Center_Conversion(unsigned char data)
; {
	.dbline 6349
;  unsigned char data1=0;
	clr R20
	.dbline 6351
;  
;  data1 = data;
	mov R20,R16
	.dbline 6353
;  
;  return data1;
	.dbline -2
L2196:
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
	.dbline 6357
; }
; /****************************************************************/
; unsigned char Dolby_Stereo_Downmix_Conversion(unsigned char data)
; {
	.dbline 6358
;  unsigned char data1=0;
	clr R20
	.dbline 6360
;  
;  data1 = data1 >> 6;
	lsr R20
	lsr R20
	lsr R20
	lsr R20
	lsr R20
	lsr R20
	.dbline 6361
;  data = data1;
	mov R16,R20
	.dbline 6363
;  
;  return data1;
	.dbline -2
L2197:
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
	.dbline 6367
; }
; /****************************************************************/
; unsigned char Dolby_Lo_Ro_Center_Conversion(unsigned char data)
; {
	.dbline 6368
;  unsigned char data1=0;
	clr R20
	.dbline 6370
;  
;  data1 = data;
	mov R20,R16
	.dbline 6372
;  
;  return data1;
	.dbline -2
L2198:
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
	.dbline 6376
; }
; /****************************************************************/
; unsigned char Dolby_SampleRate_Conversion(unsigned char data)
; {
	.dbline 6377
;  unsigned char data1=0;
	clr R20
	.dbline 6379
;  
;  data = data >> 6;
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	.dbline 6380
;  data1 = data;
	mov R20,R16
	.dbline 6382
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
	.dbfunc e Dolby_Lo_Ro_Surround_Conversion _Dolby_Lo_Ro_Surround_Conversion fc
;          data1 -> R20
;           data -> R16
	.even
_Dolby_Lo_Ro_Surround_Conversion::
	xcall push_gset1
	.dbline -1
	.dbline 6386
; }
; /****************************************************************/
; unsigned char Dolby_Lo_Ro_Surround_Conversion(unsigned char data)
; {
	.dbline 6387
;  unsigned char data1=0;
	clr R20
	.dbline 6389
;  
;  data = data >> 3;
	lsr R16
	lsr R16
	lsr R16
	.dbline 6390
;  data1 = data;
	mov R20,R16
	.dbline 6392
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
	.dbfunc e Dolby_Surround_Ex_Conversion _Dolby_Surround_Ex_Conversion fc
;          data1 -> R20
;           data -> R16
	.even
_Dolby_Surround_Ex_Conversion::
	xcall push_gset1
	.dbline -1
	.dbline 6396
; }
; /****************************************************************/
; unsigned char Dolby_Surround_Ex_Conversion(unsigned char data)
; {
	.dbline 6397
;  unsigned char data1=0;
	clr R20
	.dbline 6399
;  
;  data = data >> 5;
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	.dbline 6400
;  data1 = data;
	mov R20,R16
	.dbline 6402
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
	.dbfunc e Dolby_Headphone_Conversion _Dolby_Headphone_Conversion fc
;          data1 -> R20
;           data -> R16
	.even
_Dolby_Headphone_Conversion::
	xcall push_gset1
	.dbline -1
	.dbline 6406
; }
; /****************************************************************/
; unsigned char Dolby_Headphone_Conversion(unsigned char data)
; {
	.dbline 6407
;  unsigned char data1=0;
	clr R20
	.dbline 6409
;  
;  data = data >> 3;
	lsr R16
	lsr R16
	lsr R16
	.dbline 6410
;  data1 = data;
	mov R20,R16
	.dbline 6412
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
	.dbfunc e AD_Converter_Conversion _AD_Converter_Conversion fc
;          data1 -> R20
;           data -> R16
	.even
_AD_Converter_Conversion::
	xcall push_gset1
	.dbline -1
	.dbline 6416
; }
; /****************************************************************/
; unsigned char AD_Converter_Conversion(unsigned char data)
; {
	.dbline 6417
;  unsigned char data1=0;
	clr R20
	.dbline 6419
;  
;  data = data >> 2;
	lsr R16
	lsr R16
	.dbline 6420
;  data1 = data;
	mov R20,R16
	.dbline 6422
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
	.dbfunc e Original_Bitstream_Conversion _Original_Bitstream_Conversion fc
;          data1 -> R20
;           data -> R16
	.even
_Original_Bitstream_Conversion::
	xcall push_gset1
	.dbline -1
	.dbline 6426
; }
; /****************************************************************/
; unsigned char Original_Bitstream_Conversion(unsigned char data)
; {
	.dbline 6427
;  unsigned char data1=0;
	clr R20
	.dbline 6429
;  
;  data = data >> 6;
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	.dbline 6430
;  data1 = data;
	mov R20,R16
	.dbline 6432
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
	.dbfunc e Copyright_Conversion _Copyright_Conversion fc
;          data1 -> R20
;           data -> R16
	.even
_Copyright_Conversion::
	xcall push_gset1
	.dbline -1
	.dbline 6436
; }
; /****************************************************************/
; unsigned char Copyright_Conversion(unsigned char data)
; {
	.dbline 6437
;  unsigned char data1=0;
	clr R20
	.dbline 6439
;  
;  data = data >> 5;
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	.dbline 6440
;  data1 = data;
	mov R20,R16
	.dbline 6442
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
	.dbfunc e DC_Highpass_Filter_Conversion _DC_Highpass_Filter_Conversion fc
;          data1 -> R20
;           data -> R16
	.even
_DC_Highpass_Filter_Conversion::
	xcall push_gset1
	.dbline -1
	.dbline 6446
; }
; /****************************************************************/
; unsigned char DC_Highpass_Filter_Conversion(unsigned char data)
; {
	.dbline 6447
;  unsigned char data1=0;
	clr R20
	.dbline 6449
;  
;  data = data >> 4;
	mov R24,R16
	swap R24
	andi R24,#0x0F
	mov R16,R24
	.dbline 6450
;  data1 = data;
	mov R20,R24
	.dbline 6452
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
	.dbfunc e Bandwidth_Lowpass_Filter_Conversion _Bandwidth_Lowpass_Filter_Conversion fc
;          data1 -> R20
;           data -> R16
	.even
_Bandwidth_Lowpass_Filter_Conversion::
	xcall push_gset1
	.dbline -1
	.dbline 6456
; }
; /****************************************************************/
; unsigned char Bandwidth_Lowpass_Filter_Conversion(unsigned char data)
; {
	.dbline 6457
;  unsigned char data1=0;
	clr R20
	.dbline 6459
;  
;  data = data >> 3;
	lsr R16
	lsr R16
	lsr R16
	.dbline 6460
;  data1 = data;
	mov R20,R16
	.dbline 6462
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
	.dbfunc e LFE_Lowpass_Filter_Conversion _LFE_Lowpass_Filter_Conversion fc
;          data1 -> R20
;           data -> R16
	.even
_LFE_Lowpass_Filter_Conversion::
	xcall push_gset1
	.dbline -1
	.dbline 6466
; }
; /****************************************************************/
; unsigned char LFE_Lowpass_Filter_Conversion(unsigned char data)
; {
	.dbline 6467
;  unsigned char data1=0;
	clr R20
	.dbline 6469
;  
;  data = data >> 2;
	lsr R16
	lsr R16
	.dbline 6470
;  data1 = data;
	mov R20,R16
	.dbline 6472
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
	.dbfunc e Surround_3db_Attn_Conversion _Surround_3db_Attn_Conversion fc
;          data1 -> R20
;           data -> R16
	.even
_Surround_3db_Attn_Conversion::
	xcall push_gset1
	.dbline -1
	.dbline 6476
; }
; /****************************************************************/
; unsigned char Surround_3db_Attn_Conversion(unsigned char data)
; {
	.dbline 6477
;  unsigned char data1=0;
	clr R20
	.dbline 6479
;  
;  data = data >> 1;
	lsr R16
	.dbline 6480
;  data1 = data;
	mov R20,R16
	.dbline 6482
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
	.dbfunc e Surround_Phase_Shift_Conversion _Surround_Phase_Shift_Conversion fc
;          data1 -> R20
;           data -> R16
	.even
_Surround_Phase_Shift_Conversion::
	xcall push_gset1
	.dbline -1
	.dbline 6486
; }
; /****************************************************************/
; unsigned char Surround_Phase_Shift_Conversion(unsigned char data)
; {
	.dbline 6487
;  unsigned char data1=0;
	clr R20
	.dbline 6489
;  
;  data1 = data;
	mov R20,R16
	.dbline 6491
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
	.dbfunc e Dynamic_Range_Gain_Conversion _Dynamic_Range_Gain_Conversion fc
;          data1 -> R20
;           data -> R16
	.even
_Dynamic_Range_Gain_Conversion::
	xcall push_gset1
	.dbline -1
	.dbline 6495
; }
; /****************************************************************/
; unsigned char Dynamic_Range_Gain_Conversion(unsigned char data)
; {
	.dbline 6496
;  unsigned char data1=0;
	clr R20
	.dbline 6498
;  
;  data1 = data;
	mov R20,R16
	.dbline 6500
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
	.dbfunc e Compression_Gain_Conversion _Compression_Gain_Conversion fc
;          data1 -> R20
;           data -> R16
	.even
_Compression_Gain_Conversion::
	xcall push_gset1
	.dbline -1
	.dbline 6504
; }
; /****************************************************************/
; unsigned char Compression_Gain_Conversion(unsigned char data)
; {
	.dbline 6505
;  unsigned char data1=0;
	clr R20
	.dbline 6507
;  
;  data1 = data;
	mov R20,R16
	.dbline 6509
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
	.dbfunc e Center_Mixlevel_Conversion _Center_Mixlevel_Conversion fc
;          data1 -> R20
;           data -> R16
	.even
_Center_Mixlevel_Conversion::
	xcall push_gset1
	.dbline -1
	.dbline 6513
; }
; /****************************************************************/
; unsigned char Center_Mixlevel_Conversion(unsigned char data)
; {
	.dbline 6514
;  unsigned char data1=0;
	clr R20
	.dbline 6516
;  
;  data = data >> 2;
	lsr R16
	lsr R16
	.dbline 6517
;  data1 = data;
	mov R20,R16
	.dbline 6519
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
	.dbfunc e Surround_Mixlevel_Conversion _Surround_Mixlevel_Conversion fc
;          data1 -> R20
;           data -> R16
	.even
_Surround_Mixlevel_Conversion::
	xcall push_gset1
	.dbline -1
	.dbline 6523
; }
; /****************************************************************/
; unsigned char Surround_Mixlevel_Conversion(unsigned char data)
; {
	.dbline 6524
;  unsigned char data1=0;
	clr R20
	.dbline 6526
;  
;  data1 = data;
	mov R20,R16
	.dbline 6528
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
	.dbfunc e Dolby_Bitstream_Conversion _Dolby_Bitstream_Conversion fc
;          data1 -> R20
;           data -> R16
	.even
_Dolby_Bitstream_Conversion::
	xcall push_gset1
	.dbline -1
	.dbline 6532
; }
; /****************************************************************/
; unsigned char Dolby_Bitstream_Conversion(unsigned char data)
; {
	.dbline 6533
;  unsigned char data1=0;
	clr R20
	.dbline 6535
;  
;  data = data >> 4;
	mov R24,R16
	swap R24
	andi R24,#0x0F
	mov R16,R24
	.dbline 6536
;  data1 = data;
	mov R20,R24
	.dbline 6538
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
	.dbfunc e Dolby_Surround_Conversion _Dolby_Surround_Conversion fc
;          data1 -> R20
;           data -> R16
	.even
_Dolby_Surround_Conversion::
	xcall push_gset1
	.dbline -1
	.dbline 6542
; }
; /****************************************************************/
; unsigned char Dolby_Surround_Conversion(unsigned char data)
; {
	.dbline 6543
;  unsigned char data1=0;
	clr R20
	.dbline 6545
;  
;  data = data >> 6;
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	.dbline 6546
;  data1 = data;
	mov R20,R16
	.dbline 6548
;  
;  return data;
	.dbline -2
L2216:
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
	.dbline 6552
; }
; /****************************************************************/
; unsigned char RF_Overmodulation_Conversion(unsigned char data)
; {
	.dbline 6553
;  unsigned char data1=0;
	clr R20
	.dbline 6555
;  
;  data = data >> 7;
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	.dbline 6556
;  data1 = data;
	mov R20,R16
	.dbline 6558
;  
;  return data;
	.dbline -2
L2217:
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
	.dbline 6562
; }
; /****************************************************************/
; unsigned int Begin_Gain_Conversion(unsigned char data1, unsigned char data2)
; {
	.dbline 6563
;  unsigned int data3=0;
	clr R20
	clr R21
	.dbline 6565
;  
;  data3 = data1;
	mov R20,R16
	clr R21
	.dbline 6566
;  data3 = data3 << 8;
	mov R21,R20
	clr R20
	.dbline 6567
;  data3 = data3 | data2;
	mov R2,R18
	clr R3
	or R20,R2
	or R21,R3
	.dbline 6569
;  
;  return data3;
	movw R16,R20
	.dbline -2
L2218:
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
	.dbline 6573
; }
; /*****************************************************************/
; unsigned int End_Gain_Conversion(unsigned char data1, unsigned char data2)
; {
	.dbline 6574
;  unsigned int data3=0;
	clr R20
	clr R21
	.dbline 6576
;  
;  data3 = data1;
	mov R20,R16
	clr R21
	.dbline 6577
;  data3 = data3 << 8;
	mov R21,R20
	clr R20
	.dbline 6578
;  data3 = data3 | data2;
	mov R2,R18
	clr R3
	or R20,R2
	or R21,R3
	.dbline 6580
;  
;  return data3;
	movw R16,R20
	.dbline -2
L2219:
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
	.dbline 6585
; }
; /************* END OF THE DOLBY METADATA ROUTINES ****************/
; /*****************************************************************/
; unsigned char INVERT_DATA(unsigned char data)
; {
	.dbline 6588
;  unsigned char i;
;  
;  i = data ^ 0xFF;				   //invert data
	ldi R24,255
	ldi R25,0
	mov R20,R16
	clr R21
	eor R20,R24
	eor R21,R25
	.dbline 6590
; 
;  return i;
	mov R16,R20
	.dbline -2
L2220:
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
	.dbline 6594
; }  
; /**************************************************************/
; void TRANSLATE_AUDIO_INPUT_TYPE(void)
; {
	.dbline 6597
;  unsigned char i;
;  
;  i = INVERT_DATA(Astatus);					// invert status register
	lds R16,_Astatus
	xcall _INVERT_DATA
	mov R20,R16
	.dbline 6598
;  i = i & Adata;								// 1 = DATA, 0 = PCM
	lds R2,_Adata
	and R20,R2
	.dbline 6599
;  PORTC = PORTC & CS8416_AUDIO_TYPE_MASK | i;
	in R24,0x15
	andi R24,240
	or R24,R20
	out 0x15,R24
	.dbline -2
L2221:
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
	.dbline 6604
;  //PORTC = PORTC | i;
; }
; /*****************************************************************/
; unsigned char ISOLATE_INPUT_STATUS(unsigned char data)
; {
	.dbline 6605
;  data = INVERT_DATA(data);			// from the CS8416 locked = 0, not locked = 1
	mov R16,R20
	xcall _INVERT_DATA
	mov R20,R16
	.dbline 6607
;   
;  if (mode == MODE2){
	lds R24,_mode
	cpi R24,2
	brne L2223
	.dbline 6607
	.dbline 6608
;  	data = data & INPUT_MASK_MODE2;
	andi R20,15
	.dbline 6609
; 	}
	xjmp L2224
L2223:
	.dbline 6614
; // else if ((mode == MODE6) && ((input_type == SDI12) || (input_type == SDI34))){
; //    //data = data & (INPUT1_MASK || INPUT2_MASK || INPUT3_MASK || INPUT4_MASK);		// need to isolate for input1 and input2
; //	data = data & INPUT_MASK_MODE2;
; //	}	
;  else if (mode == MODE6){
	lds R24,_mode
	cpi R24,6
	brne L2225
	.dbline 6614
	.dbline 6615
;  	data = data & INPUT_MASK_MODE2;
	andi R20,15
	.dbline 6616
; 	}
	xjmp L2226
L2225:
	.dbline 6617
;  else{
	.dbline 6618
;  	if (input == NO1)
	lds R24,_input
	cpi R24,49
	brne L2227
	.dbline 6619
;  	   data = data & INPUT1_MASK;		// need to isolate for input1
	andi R20,1
L2227:
	.dbline 6620
;     if (input == NO2)
	lds R24,_input
	cpi R24,50
	brne L2229
	.dbline 6621
;  	   data = data & INPUT2_MASK;		// need to isolate for input2
	andi R20,2
L2229:
	.dbline 6622
;     if (input == NO3)
	lds R24,_input
	cpi R24,51
	brne L2231
	.dbline 6623
;  	   data = data & INPUT3_MASK;		// need to isolate for input3
	andi R20,4
L2231:
	.dbline 6624
;     if (input == NO4)
	lds R24,_input
	cpi R24,52
	brne L2233
	.dbline 6625
;  	   data = data & INPUT4_MASK;		// need to isolate for input4
	andi R20,8
L2233:
	.dbline 6626
; 	}
L2226:
L2224:
	.dbline 6628
; 	
;  return data;
	mov R16,R20
	.dbline -2
L2222:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r data 20 c
	.dbend
	.dbfunc e TRANSLATE_AUDIO_REFERENCE_INPUT _TRANSLATE_AUDIO_REFERENCE_INPUT fV
	.even
_TRANSLATE_AUDIO_REFERENCE_INPUT::
	.dbline -1
	.dbline 6632
; }
; /*****************************************************************/
; void TRANSLATE_AUDIO_REFERENCE_INPUT(void)
; {
	.dbline 6633
;  if (reference == INTERNAL)
	lds R2,_reference
	tst R2
	brne L2236
	.dbline 6634
;   	CS8416_write5(0x04,0x80); 		// internal reference
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write5
L2236:
	.dbline 6635
;  if (reference == AES75)
	lds R24,_reference
	cpi R24,1
	brne L2238
	.dbline 6636
;  	CS8416_write5(0x04,0x88); 		// AES75 reference
	ldi R18,136
	ldi R16,4
	xcall _CS8416_write5
L2238:
	.dbline 6637
	lds R24,_reference
	cpi R24,2
	brne L2240
	.dbline 6638
	ldi R18,146
	ldi R16,4
	xcall _CS8416_write5
L2240:
	.dbline -2
L2235:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e DATA_initialization _DATA_initialization fV
;              i -> R16
	.even
_DATA_initialization::
	.dbline -1
	.dbline 6644
;  if (reference == AES110)
;  	CS8416_write5(0x04,0x92); 		// AES110 reference
; }
; /*****************************************************************/
; /* 			EEPROM FUNCTIONS									 */
; /*****************************************************************/
; void DATA_initialization(void)
; {
	.dbline 6647
;  unsigned char i;
;  
;  i=0;
	clr R16
	xjmp L2244
L2243:
	.dbline 6648
	.dbline 6649
	ldi R24,<_mix_gainA
	ldi R25,>_mix_gainA
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,61
	std z+0,R24
	.dbline 6650
	inc R16
	.dbline 6651
L2244:
	.dbline 6648
;  while (i<8){
	cpi R16,8
	brlo L2243
	.dbline 6652
;  	   mix_gainA[i] = 61;
; 	   i++;
; 	   }
;  i=0;
	clr R16
	xjmp L2247
L2246:
	.dbline 6653
	.dbline 6654
	ldi R24,<_mix_gainB
	ldi R25,>_mix_gainB
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,61
	std z+0,R24
	.dbline 6655
	inc R16
	.dbline 6656
L2247:
	.dbline 6653
;  while (i<8){
	cpi R16,8
	brlo L2246
	.dbline 6657
;  	   mix_gainB[i] = 61;
; 	   i++;
; 	   }
;  i=0;
	clr R16
	xjmp L2250
L2249:
	.dbline 6658
	.dbline 6659
	ldi R24,<_mix_gainC
	ldi R25,>_mix_gainC
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,61
	std z+0,R24
	.dbline 6660
	inc R16
	.dbline 6661
L2250:
	.dbline 6658
;  while (i<8){
	cpi R16,8
	brlo L2249
	.dbline 6662
;  	   mix_gainC[i] = 61;
; 	   i++;
; 	   }
;  i=0;
	clr R16
	xjmp L2253
L2252:
	.dbline 6663
	.dbline 6664
	ldi R24,<_mix_gainD
	ldi R25,>_mix_gainD
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,61
	std z+0,R24
	.dbline 6665
	inc R16
	.dbline 6666
L2253:
	.dbline 6663
;  while (i<8){
	cpi R16,8
	brlo L2252
	.dbline 6667
;  	   mix_gainD[i] = 61;
; 	   i++;
; 	   }
;  i=0;
	clr R16
	xjmp L2256
L2255:
	.dbline 6668
	.dbline 6669
	ldi R24,<_mix_gainA_R
	ldi R25,>_mix_gainA_R
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,61
	std z+0,R24
	.dbline 6670
	inc R16
	.dbline 6671
L2256:
	.dbline 6668
;  while (i<8){
	cpi R16,8
	brlo L2255
	.dbline 6672
;  	   mix_gainA_R[i] = 61;
; 	   i++;
; 	   }
;  i=0;
	clr R16
	xjmp L2259
L2258:
	.dbline 6673
	.dbline 6674
	ldi R24,<_mix_gainB_R
	ldi R25,>_mix_gainB_R
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,61
	std z+0,R24
	.dbline 6675
	inc R16
	.dbline 6676
L2259:
	.dbline 6673
;  while (i<8){
	cpi R16,8
	brlo L2258
	.dbline 6677
;  	   mix_gainB_R[i] = 61;
; 	   i++;
; 	   }
;  i=0;
	clr R16
	xjmp L2262
L2261:
	.dbline 6678
	.dbline 6679
	ldi R24,<_mix_gainC_R
	ldi R25,>_mix_gainC_R
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,61
	std z+0,R24
	.dbline 6680
	inc R16
	.dbline 6681
L2262:
	.dbline 6678
;  while (i<8){
	cpi R16,8
	brlo L2261
	.dbline 6682
;  	   mix_gainC_R[i] = 61;
; 	   i++;
; 	   }
;  i=0;
	clr R16
	xjmp L2265
L2264:
	.dbline 6683
	.dbline 6684
	ldi R24,<_mix_gainD_R
	ldi R25,>_mix_gainD_R
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,61
	std z+0,R24
	.dbline 6685
	inc R16
	.dbline 6686
L2265:
	.dbline 6683
;  while (i<8){
	cpi R16,8
	brlo L2264
	.dbline 6688
;  	   mix_gainD_R[i] = 61;
; 	   i++;
; 	   }
; 	   
;  ALTERA_BUFFER_in[0] = ALIGNED_DATA0;
	ldi R24,86
	sts _ALTERA_BUFFER_in,R24
	.dbline 6689
;  ALTERA_BUFFER_in[1] = ALIGNED_DATA1;
	ldi R24,50
	sts _ALTERA_BUFFER_in+1,R24
	.dbline 6690
;  ALTERA_BUFFER_in[2] = ALIGNED_DATA2;
	ldi R24,48
	sts _ALTERA_BUFFER_in+2,R24
	.dbline 6691
;  ALTERA_BUFFER_in[3] = ALIGNED_DATA3;
	ldi R24,49
	sts _ALTERA_BUFFER_in+3,R24
	.dbline -2
L2242:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.dbfunc e SAVE_MIX_IN_EEPROM _SAVE_MIX_IN_EEPROM fV
	.even
_SAVE_MIX_IN_EEPROM::
	sbiw R28,4
	.dbline -1
	.dbline 6696
;  
; }
; /*************************************************************/
; void SAVE_MIX_IN_EEPROM(void)
; {
	.dbline 6697
;  if ((save_data == YES) && (preset_gain_receive != YES)){
	lds R24,_save_data
	cpi R24,1
	breq X93
	xjmp L2271
X93:
	lds R24,_preset_gain_receive
	cpi R24,1
	brne X94
	xjmp L2271
X94:
	.dbline 6697
	.dbline 6698
;  	UART0_disable();
	xcall _UART0_disable
	.dbline 6699
; 	SPI_disable();
	xcall _SPI_disable
	.dbline 6701
; 	
;  	save_data = NO;
	clr R2
	sts _save_data,R2
	.dbline 6702
;     current_preset = NO_PRESET;
	ldi R24,255
	sts _current_preset,R24
	.dbline 6704
; 	
;  	if (save_preset == PRESETA){
	lds R2,_save_preset
	tst R2
	brne L2273
	.dbline 6704
	xjmp L2276
L2275:
	.dbline 6707
	wdr
L2276:
	.dbline 6706
;   	   // Store key information, if startup does not read 0xAA at address 64 do not allow information to be read from EEPROM
;    	   while (EEPROMwrite(KEY_ADDRESS, KEY))
	ldi R18,170
	ldi R16,255
	ldi R17,0
	xcall _EEPROMwrite
	cpi R16,0
	cpc R16,R17
	brne L2275
X89:
	.dbline 6708
; 			WDR();
; 	   WDR();
	wdr
	.dbline 6709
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
	.dbline 6710
; 	   }
	xjmp L2274
L2273:
	.dbline 6712
; 	   
;  	else if (save_preset == PRESETB){
	lds R24,_save_preset
	cpi R24,1
	brne L2278
	.dbline 6712
	xjmp L2281
L2280:
	.dbline 6715
	wdr
L2281:
	.dbline 6714
;        // Store key information, if startup does not read 0xAA at address 64 do not allow information to be read from EEPROM
;   	   while (EEPROMwrite(KEY_ADDRESS-1, KEY))
	ldi R18,170
	ldi R16,254
	ldi R17,0
	xcall _EEPROMwrite
	cpi R16,0
	cpc R16,R17
	brne L2280
X90:
	.dbline 6716
; 			WDR();
; 	   WDR();
	wdr
	.dbline 6717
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
	.dbline 6718
; 	   }
	xjmp L2279
L2278:
	.dbline 6720
; 	   
;  	else if (save_preset == PRESETC){
	lds R24,_save_preset
	cpi R24,2
	brne L2283
	.dbline 6720
	xjmp L2286
L2285:
	.dbline 6723
	wdr
L2286:
	.dbline 6722
;        // Store key information, if startup does not read 0xAA at address 64 do not allow information to be read from EEPROM
;        while (EEPROMwrite(KEY_ADDRESS-2, KEY))
	ldi R18,170
	ldi R16,253
	ldi R17,0
	xcall _EEPROMwrite
	cpi R16,0
	cpc R16,R17
	brne L2285
X91:
	.dbline 6724
; 			WDR();
; 	   WDR();
	wdr
	.dbline 6725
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
	.dbline 6726
; 	   }
	xjmp L2284
L2283:
	.dbline 6728
; 	   
;  	else if (save_preset == PRESETD){
	lds R24,_save_preset
	cpi R24,3
	brne L2288
	.dbline 6728
	xjmp L2291
L2290:
	.dbline 6731
	wdr
L2291:
	.dbline 6730
;        // Store key information, if startup does not read 0xAA at address 64 do not allow information to be read from EEPROM
;        while (EEPROMwrite(KEY_ADDRESS-3, KEY))
	ldi R18,170
	ldi R16,252
	ldi R17,0
	xcall _EEPROMwrite
	cpi R16,0
	cpc R16,R17
	brne L2290
X92:
	.dbline 6732
; 			WDR();
; 	   WDR();
	wdr
	.dbline 6733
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
	.dbline 6734
; 	   }
L2288:
L2284:
L2279:
L2274:
	.dbline 6736
	xcall _UART0_enable
	.dbline 6737
	xcall _SPI_enable
	.dbline 6739
L2271:
	.dbline -2
L2270:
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
	.dbline 6743
; 	   
; 	UART0_enable();
; 	SPI_enable();
; 	
;  	}
; }
; /*************************************************************/
; void SAVE(unsigned char data1, unsigned char data2, unsigned char *data3, unsigned char *data4)
; {
	.dbline 6744
;  int index = 0;
	clr R20
	clr R21
	xjmp L2295
L2294:
	.dbline 6747
	wdr
L2295:
	.dbline 6746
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
	brne L2294
X95:
	.dbline 6750
; 		WDR();
; 		
; 	// clear watchdog timer, just in case
;  	WDR();
	wdr
	.dbline 6751
;  	index++;
	subi R20,255  ; offset = 1
	sbci R21,255
	xjmp L2298
L2297:
	.dbline 6754
	wdr
L2298:
	.dbline 6753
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
	brne L2297
X96:
	.dbline 6757
; 		WDR();
; 	 
; 	// clear watchdog timer, just in case
; 	WDR();
	wdr
	.dbline 6758
; 	index++;
	subi R20,255  ; offset = 1
	sbci R21,255
	xjmp L2301
X97:
	.dbline 6760
; 	
;  while (index < 10){
L2303:
	.dbline 6762
	wdr
L2304:
	.dbline 6761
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
	brne L2303
X98:
	.dbline 6765
	wdr
	.dbline 6767
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 6768
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 6769
L2301:
	.dbline 6760
	cpi R20,10
	ldi R30,0
	cpc R21,R30
	brlt L2304
	xjmp L2307
X99:
	.dbline 6771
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
L2309:
	.dbline 6773
	wdr
L2310:
	.dbline 6772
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
	brne L2309
X100:
	.dbline 6776
	wdr
	.dbline 6778
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 6779
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 6780
L2307:
	.dbline 6771
	cpi R20,18
	ldi R30,0
	cpc R21,R30
	brlt L2310
	.dbline -2
L2293:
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
	.dbline 6785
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
	.dbline 6786
;  unsigned char data, index=1, array_index=0;
	ldi R20,1
	.dbline 6786
	clr R22
	.dbline 6788
;  
;  UART0_disable();
	xcall _UART0_disable
	.dbline 6789
;  SPI_disable();
	xcall _SPI_disable
	.dbline 6791
; 	
;  data = EEPROMread(KEY_ADDRESS);		// check if valid data has been stored in EEPROM
	ldi R16,255
	ldi R17,0
	xcall _EEPROMread
	mov R10,R16
	.dbline 6793
;  
;  if (data == KEY){
	cpi R16,170
	brne L2313
	.dbline 6793
	.dbline 6794
;  	index = 1;
	.dbline 6795
; 	mix_channelsA_Ldata = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	sts _mix_channelsA_Ldata,R16
	.dbline 6797
; 	// clear watchdog timer, just in case
;  	index++;
	inc R20
	.dbline 6798
; 	WDR();
	wdr
	.dbline 6800
; 	
; 	mix_channelsA_Rdata = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	sts _mix_channelsA_Rdata,R16
	.dbline 6801
; 	index++;
	inc R20
	.dbline 6803
; 	
; 	array_index = 0;
	.dbline 6805
;  	// clear watchdog timer, just in case
;  	WDR();
	wdr
	xjmp L2316
L2315:
	.dbline 6807
	.dbline 6808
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
	.dbline 6809
	inc R20
	.dbline 6810
	inc R22
	.dbline 6811
L2316:
	.dbline 6807
; 	  
; 	while (array_index < 8){
	cpi R22,8
	brlo L2315
	.dbline 6813
; 	  mix_gainA[array_index] = EEPROMread(index);
; 	  index++;
; 	  array_index++;
; 	  }
; 	 
; 	  array_index = 0;
	clr R22
	.dbline 6815
;  	  // clear watchdog timer, just in case
;  	  WDR();
	wdr
	xjmp L2319
L2318:
	.dbline 6817
	.dbline 6818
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
	.dbline 6819
	inc R20
	.dbline 6820
	inc R22
	.dbline 6821
L2319:
	.dbline 6817
; 	  
; 	while (array_index < 8){
	cpi R22,8
	brlo L2318
	.dbline 6822
; 	  mix_gainA_R[array_index] = EEPROMread(index);
; 	  index++;
; 	  array_index++;
; 	  }
;  }
L2313:
	.dbline 6824
;  
;  data = EEPROMread(KEY_ADDRESS-1);		// check if valid data has been stored in EEPROM
	ldi R16,254
	ldi R17,0
	xcall _EEPROMread
	mov R10,R16
	.dbline 6825
;  array_index=0
	clr R22
	wdr
	.dbline 6828
;  // clear watchdog timer, just in case
;  WDR();
;  if (data == KEY){
	cpi R16,170
	breq X101
	xjmp L2321
X101:
	.dbline 6828
	.dbline 6829
; 	index = 19;
	ldi R20,19
	.dbline 6830
; 	mix_channelsB_Ldata = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	sts _mix_channelsB_Ldata,R16
	.dbline 6832
; 	// clear watchdog timer, just in case
;  	index++;
	inc R20
	.dbline 6833
; 	WDR();
	wdr
	.dbline 6835
; 	
; 	mix_channelsB_Rdata = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	sts _mix_channelsB_Rdata,R16
	.dbline 6836
; 	index++;
	inc R20
	.dbline 6838
; 	
; 	array_index = 0;
	.dbline 6840
;  	// clear watchdog timer, just in case
;  	WDR();
	wdr
	xjmp L2324
L2323:
	.dbline 6842
	.dbline 6843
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
	.dbline 6844
	inc R20
	.dbline 6845
	inc R22
	.dbline 6846
L2324:
	.dbline 6842
; 	  
; 	while (array_index < 8){
	cpi R22,8
	brlo L2323
	.dbline 6848
; 	  mix_gainB[array_index] = EEPROMread(index);
; 	  index++;
; 	  array_index++;
; 	  }
; 	  
; 	  array_index=0;
	clr R22
	.dbline 6850
;  	  // clear watchdog timer, just in case
;  	  WDR();
	wdr
	xjmp L2327
L2326:
	.dbline 6852
	.dbline 6853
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
	.dbline 6854
	inc R20
	.dbline 6855
	inc R22
	.dbline 6856
L2327:
	.dbline 6852
; 	  
; 	while (array_index < 8){
	cpi R22,8
	brlo L2326
	.dbline 6857
; 	  mix_gainB_R[array_index] = EEPROMread(index);
; 	  index++;
; 	  array_index++;
; 	  }
;   }
L2321:
	.dbline 6859
;   
;   data = EEPROMread(KEY_ADDRESS-2);		// check if valid data has been stored in EEPROM
	ldi R16,253
	ldi R17,0
	xcall _EEPROMread
	mov R10,R16
	.dbline 6860
;   array_index=0;
	clr R22
	.dbline 6862
;   // clear watchdog timer, just in case
;   WDR();
	wdr
	.dbline 6863
;   if (data == KEY){
	cpi R16,170
	breq X102
	xjmp L2329
X102:
	.dbline 6863
	.dbline 6864
; 	index = 37;
	ldi R20,37
	.dbline 6865
; 	mix_channelsC_Ldata = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	sts _mix_channelsC_Ldata,R16
	.dbline 6867
; 	// clear watchdog timer, just in case
;  	index++;
	inc R20
	.dbline 6868
; 	WDR();
	wdr
	.dbline 6870
; 	
; 	mix_channelsC_Rdata = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	sts _mix_channelsC_Rdata,R16
	.dbline 6871
; 	index++;
	inc R20
	.dbline 6873
; 	
; 	array_index=0;
	.dbline 6875
; 	// clear watchdog timer, just in case
; 	WDR();
	wdr
	xjmp L2332
L2331:
	.dbline 6877
	.dbline 6878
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
	.dbline 6879
	inc R20
	.dbline 6880
	inc R22
	.dbline 6881
L2332:
	.dbline 6877
; 	
; 	while (array_index < 8){
	cpi R22,8
	brlo L2331
	.dbline 6883
; 	  mix_gainC[array_index] = EEPROMread(index);
; 	  index++;
; 	  array_index++;
; 	  }
; 	  
; 	  array_index=0;
	clr R22
	.dbline 6885
; 	  // clear watchdog timer, just in case
; 	  WDR();
	wdr
	xjmp L2335
L2334:
	.dbline 6887
	.dbline 6888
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
	.dbline 6889
	inc R20
	.dbline 6890
	inc R22
	.dbline 6891
L2335:
	.dbline 6887
; 	
; 	while (array_index < 8){
	cpi R22,8
	brlo L2334
	.dbline 6892
; 	  mix_gainC_R[array_index] = EEPROMread(index);
; 	  index++;
; 	  array_index++;
; 	  }
;    }
L2329:
	.dbline 6894
;    
;    data = EEPROMread(KEY_ADDRESS-3);		// check if valid data has been stored in EEPROM
	ldi R16,252
	ldi R17,0
	xcall _EEPROMread
	mov R10,R16
	.dbline 6895
;    array_index=0;
	clr R22
	.dbline 6897
;    // clear watchdog timer, just in case
;    WDR();
	wdr
	.dbline 6898
;    if (data == KEY){
	cpi R16,170
	breq X103
	xjmp L2337
X103:
	.dbline 6898
	.dbline 6899
;    	 index = 55;
	ldi R20,55
	.dbline 6900
; 	 mix_channelsD_Ldata = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	sts _mix_channelsD_Ldata,R16
	.dbline 6902
; 	// clear watchdog timer, just in case
;  	index++;
	inc R20
	.dbline 6903
; 	WDR();
	wdr
	.dbline 6905
; 	
; 	mix_channelsD_Rdata = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	sts _mix_channelsD_Rdata,R16
	.dbline 6906
; 	index++;
	inc R20
	.dbline 6908
; 		
; 	array_index=0;
	.dbline 6910
; 	// clear watchdog timer, just in case
; 	WDR();
	wdr
	xjmp L2340
L2339:
	.dbline 6912
	.dbline 6913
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
	.dbline 6914
	inc R20
	.dbline 6915
	inc R22
	.dbline 6916
L2340:
	.dbline 6912
; 	    
; 	while (array_index < 8){
	cpi R22,8
	brlo L2339
	.dbline 6918
; 	  mix_gainD[array_index] = EEPROMread(index);
; 	  index++;
; 	  array_index++;
; 	  }
; 	  
; 	  array_index=0;
	clr R22
	.dbline 6920
; 	  // clear watchdog timer, just in case
; 	  WDR();
	wdr
	xjmp L2343
L2342:
	.dbline 6922
	.dbline 6923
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
	.dbline 6924
	inc R20
	.dbline 6925
	inc R22
	.dbline 6926
L2343:
	.dbline 6922
; 	    
; 	while (array_index < 8){
	cpi R22,8
	brlo L2342
	.dbline 6927
; 	  mix_gainD_R[array_index] = EEPROMread(index);
; 	  index++;
; 	  array_index++;
; 	  }
; 	}
L2337:
	.dbline 6929
; 	
;   UART0_enable();
	xcall _UART0_enable
	.dbline 6930
;   SPI_enable();
	xcall _SPI_enable
	.dbline -2
L2312:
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
	.dbline 6935
; 	
; }
; /*************************************************************/
; unsigned char RECALL(unsigned char offset)
; {
	.dbline 6936
;  unsigned char index = offset, array_index = 0;
	mov R22,R10
	.dbline 6936
	clr R20
	xjmp L2347
L2346:
	.dbline 6939
	.dbline 6940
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
	.dbline 6941
	inc R22
	.dbline 6942
	inc R20
	.dbline 6945
	wdr
	.dbline 6946
L2347:
	.dbline 6939
;  unsigned char data1[CHANNELS];
;  
;  while (index < (offset + 8)){
	mov R24,R10
	subi R24,248    ; addi 8
	cp R22,R24
	brlo L2346
	.dbline 6948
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
L2345:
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
	.dbline 6952
; }
; /*************************************************************/
; void SAVE_MODE_IN_EEPROM(void)
; {
	.dbline 6954
;  
;  UART0_disable();
	xcall _UART0_disable
	.dbline 6955
;  SPI_disable();
	xcall _SPI_disable
	xjmp L2352
L2351:
	.dbline 6959
	wdr
L2352:
	.dbline 6958
;  
;  // Store key information, if startup does not read 0xAA at address 64 do not allow information to be read from EEPROM
;    	while (EEPROMwrite(KEY_ADDRESS_MODE, KEY))
	ldi R18,170
	ldi R16,230
	ldi R17,0
	xcall _EEPROMwrite
	cpi R16,0
	cpc R16,R17
	brne L2351
X104:
	.dbline 6961
; 		WDR();
; 	
; 	WDR();
	wdr
	.dbline 6962
;  	SAVE_DATA(MODE_ADDRESS, mode);
	lds R18,_mode
	ldi R16,229
	xcall _SAVE_DATA
	.dbline 6963
; 	WDR();
	wdr
	.dbline 6964
; 	SAVE_DATA(OUTPUT_ADDRESS, output);
	lds R18,_output
	ldi R16,228
	xcall _SAVE_DATA
	.dbline 6965
; 	WDR();
	wdr
	.dbline 6966
; 	SAVE_DATA(DIM_ADDRESS, dim);
	lds R18,_dim
	ldi R16,227
	xcall _SAVE_DATA
	.dbline 6967
; 	WDR();
	wdr
	.dbline 6968
; 	SAVE_DATA(SPEAKER_ADDRESS, speaker_enabled);
	lds R18,_speaker_enabled
	ldi R16,226
	xcall _SAVE_DATA
	.dbline 6969
; 	WDR();
	wdr
	.dbline 6970
; 	SAVE_DATA(MONITOR_ADDRESS, monitor_output);
	lds R18,_monitor_output
	ldi R16,225
	xcall _SAVE_DATA
	.dbline 6971
; 	WDR();
	wdr
	.dbline 6972
; 	SAVE_DATA(REFERENCE_ADDRESS, reference);
	lds R18,_reference
	ldi R16,224
	xcall _SAVE_DATA
	.dbline 6973
; 	WDR();
	wdr
	.dbline 6974
; 	SAVE_DATA(CALIBRATION_ADDRESS, calibration);
	lds R18,_calibration
	ldi R16,222
	xcall _SAVE_DATA
	.dbline 6975
; 	WDR();
	wdr
	.dbline 6977
; 			
;  UART0_enable();
	xcall _UART0_enable
	.dbline 6978
;  SPI_enable();
	xcall _SPI_enable
	.dbline -2
L2350:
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
	.dbline 6983
;  	
; }
; /*************************************************************/
; void SAVE_DATA(unsigned char address1, unsigned char data1)
; {
	xjmp L2356
L2355:
	.dbline 6985
	wdr
L2356:
	.dbline 6984
;  while (EEPROMwrite(address1, data1))
	mov R18,R20
	mov R16,R22
	clr R17
	xcall _EEPROMwrite
	cpi R16,0
	cpc R16,R17
	brne L2355
X105:
	.dbline -2
L2354:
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
	.dbline 6989
; 	WDR();
; }
; /*************************************************************/
; void RECALL_MODE_FROM_EEPROM(void)
; {
	.dbline 6992
;  unsigned char data;
;  
;  UART0_disable();
	xcall _UART0_disable
	.dbline 6993
;  SPI_disable();
	xcall _SPI_disable
	.dbline 6995
; 	
;  data = EEPROMread(KEY_ADDRESS_MODE);		// check if valid data has been stored in EEPROM
	ldi R16,230
	ldi R17,0
	xcall _EEPROMread
	mov R20,R16
	.dbline 6997
;  
;  if (data == KEY){
	cpi R16,170
	breq X106
	xjmp L2359
X106:
	.dbline 6997
	.dbline 6998
;  	WDR();
	wdr
	.dbline 6999
; 	mode = EEPROMread(MODE_ADDRESS);
	ldi R16,229
	ldi R17,0
	xcall _EEPROMread
	sts _mode,R16
	.dbline 7000
; 	setup_temp_mode = mode;
	mov R2,R16
	sts _setup_temp_mode,R2
	.dbline 7001
; 	WDR();
	wdr
	.dbline 7002
; 	output = EEPROMread(OUTPUT_ADDRESS);
	ldi R16,228
	ldi R17,0
	xcall _EEPROMread
	sts _output,R16
	.dbline 7003
; 	WDR();
	wdr
	.dbline 7004
; 	dim = EEPROMread(DIM_ADDRESS);
	ldi R16,227
	ldi R17,0
	xcall _EEPROMread
	sts _dim,R16
	.dbline 7005
; 	WDR();
	wdr
	.dbline 7006
; 	speaker_enabled = EEPROMread(SPEAKER_ADDRESS);
	ldi R16,226
	ldi R17,0
	xcall _EEPROMread
	sts _speaker_enabled,R16
	.dbline 7007
; 	WDR();
	wdr
	.dbline 7008
; 	monitor_output = EEPROMread(MONITOR_ADDRESS);
	ldi R16,225
	ldi R17,0
	xcall _EEPROMread
	sts _monitor_output,R16
	.dbline 7009
; 	WDR();
	wdr
	.dbline 7010
; 	reference = EEPROMread(REFERENCE_ADDRESS);
	ldi R16,224
	ldi R17,0
	xcall _EEPROMread
	sts _reference,R16
	.dbline 7011
; 	WDR();
	wdr
	.dbline 7012
; 	input_type = EEPROMread(SOURCE_ADDRESS);
	ldi R16,223
	ldi R17,0
	xcall _EEPROMread
	sts _input_type,R16
	.dbline 7013
; 	WDR();
	wdr
	.dbline 7014
; 	calibration = EEPROMread(CALIBRATION_ADDRESS);
	ldi R16,222
	ldi R17,0
	xcall _EEPROMread
	sts _calibration,R16
	.dbline 7015
; 	WDR();
	wdr
	.dbline 7016
; 	}
L2359:
	.dbline 7018
; 
;  UART0_enable();
	xcall _UART0_enable
	.dbline 7019
;  SPI_enable();
	xcall _SPI_enable
	.dbline -2
L2358:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r data 20 c
	.dbend
	.dbfunc e CALIBRATION_SETUP _CALIBRATION_SETUP fV
	.even
_CALIBRATION_SETUP::
	.dbline -1
	.dbline 7024
; 	
; }
; /*****************************************************************/
; void CALIBRATION_SETUP(void)
; {
	.dbline 7028
	lds R16,_calibration
	clr R17
	cpi R16,39
	ldi R30,0
	cpc R17,R30
	breq L2365
	cpi R16,41
	ldi R30,0
	cpc R17,R30
	breq L2366
	cpi R16,43
	ldi R30,0
	cpc R17,R30
	breq L2367
	cpi R16,45
	ldi R30,0
	cpc R17,R30
	breq L2368
	cpi R16,47
	ldi R30,0
	cpc R17,R30
	breq L2369
	cpi R16,49
	ldi R30,0
	cpc R17,R30
	breq L2370
	cpi R16,51
	ldi R30,0
	cpc R17,R30
	breq L2371
	xjmp L2362
X107:
	.dbline 7028
; 
;  //calibration_data = calibration;
;  
;  switch(calibration){
L2365:
	.dbline 7030
;   case 39:			  	// -22 reference
;   	   calibration_data = 0;
	clr R2
	sts _calibration_data,R2
	.dbline 7031
; 	   break;
	xjmp L2363
L2366:
	.dbline 7033
;   case 41:	 			// -20
;   	   calibration_data = 1;
	ldi R24,1
	sts _calibration_data,R24
	.dbline 7034
; 	   break;
	xjmp L2363
L2367:
	.dbline 7036
;   case 43:	 			// -18
;   	   calibration_data = 2;
	ldi R24,2
	sts _calibration_data,R24
	.dbline 7037
; 	   break;
	xjmp L2363
L2368:
	.dbline 7039
;   case 45:	 			// -16
;   	   calibration_data = 3;
	ldi R24,3
	sts _calibration_data,R24
	.dbline 7040
; 	   break;
	xjmp L2363
L2369:
	.dbline 7042
;   case 47:	 			// -14
;   	   calibration_data = 4;
	ldi R24,4
	sts _calibration_data,R24
	.dbline 7043
; 	   break;
	xjmp L2363
L2370:
	.dbline 7045
;   case 49:	 			// -12
;   	   calibration_data = 5;
	ldi R24,5
	sts _calibration_data,R24
	.dbline 7046
; 	   break;
	xjmp L2363
L2371:
	.dbline 7048
;   case 51:	 			// -10
;   	   calibration_data = 6;
	ldi R24,6
	sts _calibration_data,R24
	.dbline 7049
; 	   break;
	xjmp L2363
L2362:
	.dbline 7051
	nop
	.dbline 7052
L2363:
	.dbline -2
L2361:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e ANALOG_CHECK _ANALOG_CHECK fV
	.even
_ANALOG_CHECK::
	.dbline -1
	.dbline 7056
;   default:	 
;   	   NOP();
; 	   }
; } 
; /*************************************************************/
; void ANALOG_CHECK(void)
; {
	.dbline 7057
;  if ((PORTF & BIT3) == 0)
	lds R2,98
	sbrc R2,3
	rjmp L2373
	.dbline 7058
;  	analog_available = YES;
	ldi R24,1
	sts _analog_available,R24
	xjmp L2374
L2373:
	.dbline 7060
	clr R2
	sts _analog_available,R2
L2374:
	.dbline -2
L2372:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e main _main fV
	.even
_main::
	.dbline -1
	.dbline 7067
;  else
;  	 analog_available = NO;
; }
; 
; /*****************************************************************/
; /*			MAIN PROGRAM STARTS HERE							 */
; /*****************************************************************/
; void main()
; {
	.dbline 7068
;  	initialization();
	xcall _initialization
	.dbline 7070
;  	
; 	PORTG &= ~BIT0;  //HOLD THE TDM FSYNCH LOW
	lds R24,101
	andi R24,254
	sts 101,R24
	.dbline 7072
; 	
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 7073
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 7074
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 7076
; 	
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 7077
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 7078
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 7080
; 	
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 7081
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 7082
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 7085
; 	
; 	//CONFIGURE_ALTERA();
; 	RECALL_MODE_FROM_EEPROM();
	xcall _RECALL_MODE_FROM_EEPROM
	.dbline 7086
; 	RECALL_MIX_FROM_EEPROM();
	xcall _RECALL_MIX_FROM_EEPROM
	.dbline 7093
; 	
; 	//ALTERA_TRANSLATE_UART0();  			 	 	   		   // sort data from UART for ALTERA
; 	//ALTERA_SORT();		  	   			 	 	   		   // sort data to be sent to ALTERA
; 	//ALTERA_read_write();		  	   			 	 	   // reads and writes data to the Altera
; 	
; 	//initialize the audio reciever
;  	init_CS8416();
	xcall _init_CS8416
	.dbline 7095
;  	//initialize the DSP
; 	RESET_SHARC();
	xcall _RESET_SHARC
	.dbline 7097
; 	
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 7098
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 7099
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 7101
; 	
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 7102
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 7103
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 7105
; 	
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 7106
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 7107
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 7109
; 		
; 	CONFIGURE_ALTERA();
	xcall _CONFIGURE_ALTERA
	.dbline 7111
; 	
; 	ALTERA_TRANSLATE_UART0();  			 	 	   		   // sort data from UART for ALTERA
	xcall _ALTERA_TRANSLATE_UART0
	.dbline 7112
; 	ALTERA_SORT();		  	   			 	 	   		   // sort data to be sent to ALTERA
	xcall _ALTERA_SORT
	.dbline 7113
; 	ALTERA_read_write();		  	   			 	 	   // reads and writes data to the Altera
	xcall _ALTERA_read_write
	.dbline 7115
; 	
; 	PORTG |= BIT0;  //ALLOW THE TDM FSYNCH TO FUNCTION
	lds R24,101
	ori R24,1
	sts 101,R24
	xjmp L2377
L2376:
	.dbline 7118
	.dbline 7119
	wdr
	.dbline 7123
	xcall _CS8416_READ_LOCK_ALL
	sts _Astatus,R16
	.dbline 7124
	xcall _RESET_CS8416_REF
	.dbline 7125
	lds R2,_Astatus
	sts _Adata,R2
	.dbline 7126
	xcall _TRANSLATE_AUDIO_INPUT_TYPE
	.dbline 7127
	lds R16,_Astatus
	xcall _ISOLATE_INPUT_STATUS
	sts _Astatus,R16
	.dbline 7128
	xcall _TRANSLATE_AUDIO_REFERENCE_INPUT
	.dbline 7129
	xcall _RESET_CS8416
	.dbline 7131
	wdr
	.dbline 7150
	xcall _ALTERA_TRANSLATE_UART0
	.dbline 7151
	xcall _ALTERA_SORT
	.dbline 7152
	xcall _ALTERA_read_write
	.dbline 7153
	xcall _ALIGNMENT_CHECK
	sts _error0,R16
	.dbline 7177
	in R16,0x1
	xcall _DOLBY_error
	sts _Dstatus,R16
	.dbline 7178
	xcall _SPI_translation
	.dbline 7179
	xcall _Metadata_translation
	.dbline 7181
	wdr
	.dbline 7187
	ldi R16,<_uart_rx_buffer0
	ldi R17,>_uart_rx_buffer0
	xcall _UART0_translate
	.dbline 7188
	xcall _UART0_setup
	.dbline 7189
	xcall _UART0_transmit_counter
	.dbline 7191
	wdr
	.dbline 7195
	xcall _UART1_translate
	.dbline 7197
	wdr
	.dbline 7200
	xcall _SAVE_MIX_IN_EEPROM
	.dbline 7201
	xcall _SPI_control
	.dbline 7203
	xcall _DOLBY_RESET
	.dbline 7206
L2377:
	.dbline 7117
	xjmp L2376
X108:
	.dbline -2
L2375:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-1\TESTSH~1\v200w.c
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
