	.module v200w.c
	.area text(rom, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
_Astatus_mode2::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e Astatus_mode2 _Astatus_mode2 c
_lock_status::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e lock_status _lock_status c
_lock_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e lock_counter _lock_counter i
_ref_lock_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e ref_lock_counter _ref_lock_counter i
_ref_lock_status::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e ref_lock_status _ref_lock_status c
_input::
	.blkb 1
	.area idata
	.byte 49
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e input _input c
_input_type::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e input_type _input_type c
_pinput_type::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e pinput_type _pinput_type c
_information_refresh::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e information_refresh _information_refresh c
_data_available0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e data_available0 _data_available0 c
_uart_received0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e uart_received0 _uart_received0 c
_uart_rx_index0::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e uart_rx_index0 _uart_rx_index0 c
_uart_tx_index0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e uart_tx_index0 _uart_tx_index0 c
_tx_send_data0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e tx_send_data0 _tx_send_data0 c
_rx_index0::
	.blkb 1
	.area idata
	.byte 32
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e rx_index0 _rx_index0 c
_rx_index_temp0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e rx_index_temp0 _rx_index_temp0 c
_uart_sort_data0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e uart_sort_data0 _uart_sort_data0 c
_uart_new_data_sorted0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e uart_new_data_sorted0 _uart_new_data_sorted0 c
_uart_received_POUND0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e uart_received_POUND0 _uart_received_POUND0 c
_uart_received_DOLLAR0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e uart_received_DOLLAR0 _uart_received_DOLLAR0 c
_translate_index0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e translate_index0 _translate_index0 c
_POUND_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e POUND_index _POUND_index c
_DOLLAR_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e DOLLAR_index _DOLLAR_index c
_uart_byte0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e uart_byte0 _uart_byte0 c
_uart_byte0_next::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e uart_byte0_next _uart_byte0_next c
_uart_received1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e uart_received1 _uart_received1 c
_uart_rx_index1::
	.blkb 1
	.area idata
	.byte 9
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e uart_rx_index1 _uart_rx_index1 c
_uart_tx_index1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e uart_tx_index1 _uart_tx_index1 c
_uart_tx_data1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e uart_tx_data1 _uart_tx_data1 c
_tx_send_data1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e tx_send_data1 _tx_send_data1 c
_rx_index1::
	.blkb 1
	.area idata
	.byte 32
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e rx_index1 _rx_index1 c
_rx_index_temp1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e rx_index_temp1 _rx_index_temp1 c
_uart_sort_data1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e uart_sort_data1 _uart_sort_data1 c
_uart_new_data_sorted1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e uart_new_data_sorted1 _uart_new_data_sorted1 c
_uart_received_POUND1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e uart_received_POUND1 _uart_received_POUND1 c
_uart_received_DOLLAR1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e uart_received_DOLLAR1 _uart_received_DOLLAR1 c
_translate_index1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e translate_index1 _translate_index1 c
_uart_byte1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e uart_byte1 _uart_byte1 c
_uart_byte1_next::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e uart_byte1_next _uart_byte1_next c
_mode1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e mode1 _mode1 c
_mode2::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e mode2 _mode2 c
_ProgramNumber::
	.blkb 1
	.area idata
	.byte 49
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e ProgramNumber _ProgramNumber c
_reference::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e reference _reference c
_speaker_mute::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e speaker_mute _speaker_mute c
_volume_level::
	.blkb 1
	.area idata
	.byte 30
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e volume_level _volume_level c
_audio_monitor::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e audio_monitor _audio_monitor c
_preset_index::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e preset_index _preset_index c
_current_preset::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e current_preset _current_preset c
_save_preset::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e save_preset _save_preset c
_preset_selector::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e preset_selector _preset_selector c
_save_data::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e save_data _save_data c
_setup_mode::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e setup_mode _setup_mode c
_setup_temp_mode::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e setup_temp_mode _setup_temp_mode c
_PLEenable::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e PLEenable _PLEenable c
_PLE::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e PLE _PLE c
_pPLEenable::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e pPLEenable _pPLEenable c
_monitor::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e monitor _monitor c
_mode::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e mode _mode c
_output::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e output _output c
_monitorON::
	.blkb 1
	.area idata
	.byte 16
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e monitorON _monitorON c
_voiceover::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e voiceover _voiceover c
_VoiceoverEnable::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e VoiceoverEnable _VoiceoverEnable c
_swap::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e swap _swap c
_DimEnable::
	.blkb 1
	.area idata
	.byte 61
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e DimEnable _DimEnable c
_dim::
	.blkb 1
	.area idata
	.byte 61
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e dim _dim c
_bypass4::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e bypass4 _bypass4 c
_bypass3::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e bypass3 _bypass3 c
_bypass2::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e bypass2 _bypass2 c
_bypass1::
	.blkb 1
	.area idata
	.byte 16
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e bypass1 _bypass1 c
_DialNormEnabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e DialNormEnabled _DialNormEnabled c
_MixLevelEnabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e MixLevelEnabled _MixLevelEnabled c
_DataRateEnabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e DataRateEnabled _DataRateEnabled c
_FrameRateEnabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e FrameRateEnabled _FrameRateEnabled c
_ext_volume_level::
	.blkb 1
	.area idata
	.byte 30
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e ext_volume_level _ext_volume_level c
_output4_settings::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e output4_settings _output4_settings c
_multi_mode::
	.blkb 1
	.area idata
	.byte 49
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e multi_mode _multi_mode c
_error0::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e error0 _error0 c
_mode2volume::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e mode2volume _mode2volume c
_altera_aes4_input::
	.blkb 1
	.area idata
	.byte 3
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e altera_aes4_input _altera_aes4_input c
_altera_aes3_input_MSB::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e altera_aes3_input_MSB _altera_aes3_input_MSB c
_altera_aes3_input_LSB::
	.blkb 1
	.area idata
	.byte 2
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e altera_aes3_input_LSB _altera_aes3_input_LSB c
_altera_aes2_input::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e altera_aes2_input _altera_aes2_input c
_altera_aes1_input::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e altera_aes1_input _altera_aes1_input c
_altera_audio_input::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e altera_audio_input _altera_audio_input c
_altera_reference_input::
	.blkb 1
	.area idata
	.byte 5
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e altera_reference_input _altera_reference_input c
_demuxselect::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e demuxselect _demuxselect c
_demux12select::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e demux12select _demux12select c
_monitor_output::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e monitor_output _monitor_output c
_monitor_select::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e monitor_select _monitor_select c
_monitor_individual_channels::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e monitor_individual_channels _monitor_individual_channels c
_RAW_bitstream_format1::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e RAW_bitstream_format1 _RAW_bitstream_format1 c
_RAW_bitstream_format::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e RAW_bitstream_format _RAW_bitstream_format c
_buffer_count::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e buffer_count _buffer_count c
_loop_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e loop_counter _loop_counter i
_bit_depth::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e bit_depth _bit_depth c
_dolby_reset::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e dolby_reset _dolby_reset c
_bootloader::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e bootloader _bootloader c
_mode4_flag::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e mode4_flag _mode4_flag c
_mode4_non_input4_select::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e mode4_non_input4_select _mode4_non_input4_select c
_preset_gain_receive::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e preset_gain_receive _preset_gain_receive c
_error_checker::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e error_checker _error_checker c
_speaker_enabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e speaker_enabled _speaker_enabled c
_mute_speaker_flag::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e mute_speaker_flag _mute_speaker_flag c
_calibration_data::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e calibration_data _calibration_data c
_calibration::
	.blkb 1
	.area idata
	.byte 61
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e calibration _calibration c
_dialnorm_enabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e dialnorm_enabled _dialnorm_enabled c
_dialnorm_settings::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e dialnorm_settings _dialnorm_settings c
_analog_available::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e analog_available _analog_available c
_mode6_aes_or_analog_input_flag::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e mode6_aes_or_analog_input_flag _mode6_aes_or_analog_input_flag c
_multi_mode_active::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbsym e multi_mode_active _multi_mode_active c
	.area text(rom, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbfunc e wait_ms _wait_ms fV
;              i -> R20,R21
;           time -> R16,R17
	.even
_wait_ms::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 532
; //Ams8E-1 C1.01 for Issue 2 PCB (2 Group Demux Working)
; //April 20, 2006
; //128K of Program Flash
; //4k of EEPROM and SRAM
; 
; #include "common.h"
; 
; /*******************************************************************/
; /*	These are declarations 		 								   */		   	   				   
; /*******************************************************************/
; 
; /* variable declarations */
; 
; unsigned char Aformat, Astatus, Astatus_mode2=0, Adata, lock_status=0;
; unsigned int lock_counter=0;
; unsigned int ref_lock_counter = 0;
; unsigned char ref_lock_status = 0;
; unsigned char dialnorm, dialnorm1, dialnorm2, dialnorm3, dialnorm4, dialnorm5, dialnorm6, dialnorm7, dialnorm8;
; unsigned char configuration, Dflags, Dformat, Dstatus, Dvideo, pDformat;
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
; unsigned char output4_settings = IN4;
; unsigned char multi_mode = NO1;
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
; unsigned char multi_mode_active = NO;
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
; unsigned char ISOLATE_INPUT_STATUS_MODE2(unsigned char data);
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
; //#pragma text:bootloader
; //extern void loader(void);
; //#pragma text:text
; 
; /****************************************************************/
; /*	This section for initialization and useful subroutines  	*/
; /****************************************************************/
; void wait_ms(int time)
; {
	xjmp L3
L2:
	.dbline 535
; 	int i;
; 	
; 	while(time){
	.dbline 536
; 	 		  for(i=0;i<100;i++)
	clr R20
	clr R21
L5:
	.dbline 537
; 			  	  WDR();		  // this loop equals one ms
	wdr
L6:
	.dbline 536
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 536
	cpi R20,100
	ldi R30,0
	cpc R21,R30
	brlt L5
X0:
	.dbline 539
; 	 		  
; 			  --time;
	subi R16,1
	sbci R17,0
	.dbline 540
; 			  }
L3:
	.dbline 535
	cpi R16,0
	cpc R16,R17
	brne L2
X1:
	.dbline -2
L1:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r i 20 I
	.dbsym r time 16 I
	.dbend
	.dbfunc e wait_us _wait_us fV
;              i -> R20,R21
;           time -> R16,R17
	.even
_wait_us::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 545
; 			  
; }	 
; /*************************************************************/
; void wait_us(int time)
; {
	xjmp L11
L10:
	.dbline 548
; 	int i;
; 	
; 	while(time){
	.dbline 549
; 	 		  for(i=0;i<=1;i++)
	clr R20
	clr R21
L13:
	.dbline 550
; 			  	  WDR();		  // this loop equals one us
	wdr
L14:
	.dbline 549
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 549
	ldi R24,1
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge L13
X2:
	.dbline 552
; 	 		  
; 			  --time;
	subi R16,1
	sbci R17,0
	.dbline 553
; 			  }
L11:
	.dbline 548
	cpi R16,0
	cpc R16,R17
	brne L10
X3:
	.dbline -2
L9:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r i 20 I
	.dbsym r time 16 I
	.dbend
	.dbfunc e initialization _initialization fV
	.even
_initialization::
	.dbline -1
	.dbline 559
; 			  
; }	 		
; /**************************************************************/
; //call this routine to initialise all peripherals
; void initialization(void)
; {
	.dbline 562
;  //stop errant interrupts until set up
; 
;  CLI(); 	   			  //disable all interrupts
	cli
	.dbline 563
;  XDIV  = 0x00; 			  //xtal divider
	clr R2
	out 0x3c,R2
	.dbline 564
;  XMCRA = 0x00; 			  //external memory
	sts 109,R2
	.dbline 565
;  port_init();
	xcall _port_init
	.dbline 566
;  spi_init();
	xcall _spi_init
	.dbline 567
;  watchdog_init();
	xcall _watchdog_init
	.dbline 568
;  uart0_init();
	xcall _uart0_init
	.dbline 569
;  uart1_init();
	xcall _uart1_init
	.dbline 571
;  
;  MCUCR = 0x00;
	clr R2
	out 0x35,R2
	.dbline 572
;  MCUCSR = 0x00;	 		  //JTAG enabled
	out 0x34,R2
	.dbline 573
;  EICRA = 0x00; 	 		  //extended ext ints
	sts 106,R2
	.dbline 574
;  EICRB = 0x00; 			  //extended ext ints
	out 0x3a,R2
	.dbline 575
;  EIMSK = 0x00;
	out 0x39,R2
	.dbline 576
;  TIMSK = 0x00; 			  //timer interrupt sources
	out 0x37,R2
	.dbline 577
;  ETIMSK = 0x00; 		  //extended timer interrupt sources
	sts 125,R2
	.dbline 578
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
	.dbline 586
; 
;  //all peripherals are now initialised
; }
; /*********************************************************************/
; // in the data direction registers 1 = output, 0 = input
; 
; void port_init(void)
; {
	.dbline 587
;  PORTA = 0xFF;
	ldi R24,255
	out 0x1b,R24
	.dbline 588
;  DDRA  = 0xF0;
	ldi R24,240
	out 0x1a,R24
	.dbline 590
;  
;  PORTB = 0xF4;
	ldi R24,244
	out 0x18,R24
	.dbline 591
;  DDRB  = 0xFB;
	ldi R24,251
	out 0x17,R24
	.dbline 593
;  
;  PORTC = 0xBF; //m103 output only
	ldi R24,191
	out 0x15,R24
	.dbline 594
;  DDRC  = 0xEF;
	ldi R24,239
	out 0x14,R24
	.dbline 596
;  
;  PORTD = 0xFF;
	ldi R24,255
	out 0x12,R24
	.dbline 597
;  DDRD  = 0xBF;
	ldi R24,191
	out 0x11,R24
	.dbline 599
;  
;  PORTE = 0xAF;
	ldi R24,175
	out 0x3,R24
	.dbline 600
;  DDRE  = 0x47;
	ldi R24,71
	out 0x2,R24
	.dbline 602
;  
;  PORTF = 0xFF;
	ldi R24,255
	sts 98,R24
	.dbline 604
;  //DDRF  = 0xFC;
;  DDRF  = 0xF4;
	ldi R24,244
	sts 97,R24
	.dbline 606
;  
;  PORTG = 0x1B;
	ldi R24,27
	sts 101,R24
	.dbline 607
;  DDRG  = 0xFD;
	ldi R24,253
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
	.dbline 614
;  
; }
; /******************************************************************/
; //Watchdog initialisation
; // prescale: 16K cycles
; void watchdog_init(void)
; {
	.dbline 615
;  WDR(); //this prevents a timout on enabling
	wdr
	.dbline 616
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
	.dbline 622
; }
; /*******************************************************************/
; //SPI initialisation
; // clock rate: 1228799hz
; void spi_init(void)
; {
	.dbline 623
;  SPCR = 0xCC; //setup SPI
	ldi R24,204
	out 0xd,R24
	.dbline 624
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
	.dbline 628
; }
; /*****************************************************************/
; void SPI_control(void)
; {
	.dbline 629
;  if (buffer_count >= SPI_BUFFER_CONSTANT){
	lds R24,_buffer_count
	cpi R24,3
	brlo L22
X4:
	.dbline 629
	.dbline 630
;  	SPI_disable1();
	xcall _SPI_disable1
	.dbline 631
; 	}
	xjmp L23
L22:
	.dbline 632
;  else if (loop_counter == LOOP_CONSTANT){
	lds R24,_loop_counter
	lds R25,_loop_counter+1
	cpi R24,144
	ldi R30,1
	cpc R25,R30
	brne L24
X5:
	.dbline 632
	.dbline 633
; 	SPI_enable1();
	xcall _SPI_enable1
	.dbline 634
; 	}
	xjmp L25
L24:
	.dbline 636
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
	.dbline 642
; 	
; }
; 
; 	
; void SPI_disable1(void)
; {
	.dbline 643
;  SPCR &= ~0x80;		  // disable the SPI interrupt
	cbi 0xd,7
	.dbline 644
;  buffer_full = NO;
	clr R2
	sts _buffer_full,R2
	.dbline 645
;  loop_counter = 0;
	clr R3
	sts _loop_counter+1,R3
	sts _loop_counter,R2
	.dbline 646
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
	.dbline 650
; }
; 
; void SPI_enable1(void)
; {
	.dbline 651
;  SPCR |= 0x80;		 // enable the SPI interrupt
	sbi 0xd,7
	.dbline 652
;  buffer_full = NO;
	clr R2
	sts _buffer_full,R2
	.dbline 653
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
	.dbline 658
; }
; 
; 	
; void SPI_disable(void)
; {
	.dbline 659
;  SPCR &= ~0x80;		  // disable the SPI interrupt
	cbi 0xd,7
	.dbline 660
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
	.dbline 666
;  //loop_counter = 0;
;  //buffer_count = 0;
; }
; 
; void SPI_enable(void)
; {
	.dbline 667
;  SPCR |= 0x80;		 // enable the SPI interrupt
	sbi 0xd,7
	.dbline 668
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
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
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
	.dbline 674
;  //loop_counter = 0;
; }
; /*****************************************************************/
; #pragma interrupt_handler spi_stc_isr:18
; void spi_stc_isr(void)
; {
	.dbline 678
;  
;  //byte in SPDR has been sent/received
; 
;  if (frame_sync == NO){
	lds R2,_frame_sync
	tst R2
	brne L31
X6:
	.dbline 678
	.dbline 679
;  	frame_sync2 = frame_sync1;		  		//move the previous byte to the MSByte
	lds R2,_frame_sync1
	sts _frame_sync2,R2
	.dbline 680
; 	frame_sync1 = SPDR;						//move the new byte to the LSByte
	in R2,0xf
	sts _frame_sync1,R2
	.dbline 682
; 	
; 	if (frame_sync2 == 0x02 && frame_sync1 == 0xCF){
	lds R24,_frame_sync2
	cpi R24,2
	brne L32
X7:
	mov R24,R2
	cpi R24,207
	brne L32
X8:
	.dbline 682
	.dbline 683
; 	   frame_sync = YES;	   			   //if frame sync has been received, put the rest of data in the array
	ldi R24,1
	sts _frame_sync,R24
	.dbline 684
; 	   receive_in = 0;					   //reset index
	clr R2
	sts _receive_in,R2
	.dbline 685
; 	   }
	.dbline 686
; 	 }   
	xjmp L32
L31:
	.dbline 688
;  
;  else if (frame_sync == YES){
	lds R24,_frame_sync
	cpi R24,1
	brne L35
X9:
	.dbline 688
	.dbline 689
;  	if (receive_in < 134){
	lds R24,_receive_in
	cpi R24,134
	brsh L37
X10:
	.dbline 689
	.dbline 690
; 	   SPI_data_buffer[receive_in] = SPDR;		//if frame sync has been received load buffer
	ldi R24,<_SPI_data_buffer
	ldi R25,>_SPI_data_buffer
	lds R30,_receive_in
	clr R31
	add R30,R24
	adc R31,R25
	in R2,0xf
	std z+0,R2
	.dbline 691
; 	   receive_in++;				  			//increment index
	lds R24,_receive_in
	subi R24,255    ; addi 1
	sts _receive_in,R24
	.dbline 692
; 	   }
	xjmp L38
L37:
	.dbline 693
; 	else{
	.dbline 694
; 	   SPI_data_buffer[135] = SPDR;				//if frame sync has been received load buffer
	in R2,0xf
	sts _SPI_data_buffer+135,R2
	.dbline 695
; 	   frame_sync = NO;		  					//look for next frame sync
	clr R2
	sts _frame_sync,R2
	.dbline 696
; 	   buffer_full = YES;						//buffer is full, allow for translation
	ldi R24,1
	sts _buffer_full,R24
	.dbline 697
; 	   }
L38:
	.dbline 698
; 	}
L35:
L32:
	.dbline -2
L30:
	.dbline 0 ; func end
	ld R2,y+
	out 0x3f,R2
	ld R31,y+
	ld R30,y+
	ld R25,y+
	ld R24,y+
	ld R2,y+
	reti
	.dbend
	.dbfunc e uart0_init _uart0_init fV
	.even
_uart0_init::
	.dbline -1
	.dbline 709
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
	.dbline 710
;  UCSR0B = 0x00; 	 //disable while setting baud rate
	clr R2
	out 0xa,R2
	.dbline 711
;  UCSR0A = 0x00;
	out 0xb,R2
	.dbline 712
;  UCSR0C = 0x06;
	ldi R24,6
	sts 149,R24
	.dbline 713
;  UBRR0L = 0x1F; 	 //set baud rate lo
	ldi R24,31
	out 0x9,R24
	.dbline 714
;  UBRR0H = 0x00; 	 //set baud rate hi
	sts 144,R2
	.dbline 715
;  UCSR0B = 0x98;
	ldi R24,152
	out 0xa,R24
	.dbline 717
; 
;  PORTF |= 0x08; 	 //set U10 to be TX
	lds R24,98
	ori R24,8
	sts 98,R24
	.dbline 718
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
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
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
	.dbline 724
;  
; }
; 
; #pragma interrupt_handler uart0_rx_isr:19
; void uart0_rx_isr(void)
; {
	.dbline 725
;   uart_rx_data0 = UDR0;
	in R2,0xc
	sts _uart_rx_data0,R2
	.dbline 727
;  
;   uart_new_data_sorted0++;
	lds R24,_uart_new_data_sorted0
	subi R24,255    ; addi 1
	sts _uart_new_data_sorted0,R24
	.dbline 728
;   if (uart_rx_index0 == UART_RECEIVE_BUFFER){
	lds R24,_uart_rx_index0
	cpi R24,255
	brne L42
X11:
	.dbline 728
	.dbline 729
;  	   uart_rx_index0 = 0;
	clr R2
	sts _uart_rx_index0,R2
	.dbline 730
; 	   uart_rx_buffer0[uart_rx_index0] = uart_rx_data0;
	ldi R24,<_uart_rx_buffer0
	ldi R25,>_uart_rx_buffer0
	mov R30,R2
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_uart_rx_data0
	std z+0,R2
	.dbline 731
; 	   }
	xjmp L43
L42:
	.dbline 732
;  	else{
	.dbline 733
;  	   uart_rx_index0++;
	lds R24,_uart_rx_index0
	subi R24,255    ; addi 1
	sts _uart_rx_index0,R24
	.dbline 734
; 	   uart_rx_buffer0[uart_rx_index0] = uart_rx_data0;
	ldi R24,<_uart_rx_buffer0
	ldi R25,>_uart_rx_buffer0
	lds R30,_uart_rx_index0
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_uart_rx_data0
	std z+0,R2
	.dbline 735
; 	   }
L43:
	.dbline -2
L41:
	.dbline 0 ; func end
	ld R2,y+
	out 0x3f,R2
	ld R31,y+
	ld R30,y+
	ld R25,y+
	ld R24,y+
	ld R2,y+
	reti
	.dbend
	.dbfunc e UART0_disable _UART0_disable fV
	.even
_UART0_disable::
	.dbline -1
	.dbline 739
; }
; 
; void UART0_disable(void)
; {
	.dbline 740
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
	.dbline 744
; }
; 
; void UART0_enable(void)
; {
	.dbline 745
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
	.dbline 754
; }
; /***************************************************************/
; //UART1 initialisation
; // desired baud rate:38400
; // actual baud rate:38400 (0.0%)
; // char size: 8 bit
; // parity: Disabled
; void uart1_init(void)
; {
	.dbline 755
;  UCSR1B = 0x00; //disable while setting baud rate
	clr R2
	sts 154,R2
	.dbline 756
;  UCSR1A = 0x00;
	sts 155,R2
	.dbline 757
;  UCSR1C = 0x06;
	ldi R24,6
	sts 157,R24
	.dbline 758
;  UBRR1L = 0x07; //set baud rate lo
	ldi R24,7
	sts 153,R24
	.dbline 759
;  UBRR1H = 0x00; //set baud rate hi
	sts 152,R2
	.dbline 760
;  UCSR1B = 0x98;
	ldi R24,152
	sts 154,R24
	.dbline 762
;  
;  PORTD |= 0x20; 	 //set U10 to be TX
	sbi 0x12,5
	.dbline 763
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
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
	.dbfunc e uart1_rx_isr _uart1_rx_isr fV
	.even
_uart1_rx_isr::
	st -y,R2
	in R2,0x3f
	st -y,R2
	.dbline -1
	.dbline 769
;  
; }
; 
; #pragma interrupt_handler uart1_rx_isr:31
; void uart1_rx_isr(void)
; {
	.dbline 770
;   uart_rx_data1 = UDR1;
	lds R2,156
	sts _uart_rx_data1,R2
	.dbline -2
L47:
	.dbline 0 ; func end
	ld R2,y+
	out 0x3f,R2
	ld R2,y+
	reti
	.dbend
	.dbfunc e UART1_translate _UART1_translate fV
	.even
_UART1_translate::
	.dbline -1
	.dbline 780
; //  if (uart_rx_data1 == chP)
; //  	 bootloader = YES;
; }
; 
; /*************************************************************/
; /* 			This section is for the UART					 */
; /*************************************************************/
; /*************************************************************/
; void UART1_translate(void)
; {
	.dbline 781
;  if (bootloader == YES){
	lds R24,_bootloader
	cpi R24,1
	brne L49
X12:
	.dbline 781
	.dbline 782
;  	SPI_disable();
	xcall _SPI_disable
	.dbline 783
; 	UART0_disable();
	xcall _UART0_disable
	xjmp L52
L51:
	.dbline 786
; 	//asm("jmp 0x1F800");
; 	
; 	while (uart_tx_data1 == 0){
	.dbline 787
; 		WDR();
	wdr
	.dbline 788
; 		UART1_transmit(0x0D);
	ldi R16,13
	xcall _UART1_transmit
	.dbline 789
; 		}
L52:
	.dbline 786
	lds R2,_uart_tx_data1
	tst R2
	breq L51
X13:
	.dbline 794
; 	
; 	//asm("jmp loader");
; 	//asm("jmp 0x1f000");
; 	
; 	}
L49:
	.dbline -2
L48:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART1_transmit _UART1_transmit fV
;           data -> R16
	.even
_UART1_transmit::
	.dbline -1
	.dbline 798
; }
; /****************************************************************/
; void UART1_transmit(unsigned char data)
; {
	.dbline 799
;  if ((UCSR1A & 0x20) != 0){	  // UDRE0 is bit 5, buffer is empty?
	lds R2,155
	sbrs R2,5
	rjmp L55
X14:
	.dbline 799
	.dbline 800
; 	UDR1 = data;
	sts 156,R16
	.dbline 801
; 	uart_tx_data1++;
	lds R24,_uart_tx_data1
	subi R24,255    ; addi 1
	sts _uart_tx_data1,R24
	.dbline 802
; 	}
L55:
	.dbline -2
L54:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e UART0_setup _UART0_setup fV
	.even
_UART0_setup::
	.dbline -1
	.dbline 806
; }
; /***************************************************************/
; void UART0_setup(void)
; {
	.dbline 807
;  NOP();
	nop
	.dbline -2
L57:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART0_transmit_counter _UART0_transmit_counter fV
	.even
_UART0_transmit_counter::
	.dbline -1
	.dbline 811
; }
; /***************************************************************/
; void UART0_transmit_counter(void)
; {
	.dbline 812
;  	if (transmit_counter0 != Transmit_Counter)
	lds R24,_transmit_counter0
	cpi R24,2
	breq L59
X15:
	.dbline 813
; 	   transmit_counter0++;
	subi R24,255    ; addi 1
	sts _transmit_counter0,R24
	xjmp L60
L59:
	.dbline 814
; 	else{
	.dbline 815
; 	   transmit_counter0 = 0;	   //start the transmit counter
	clr R2
	sts _transmit_counter0,R2
	.dbline 816
; 	   if (uart_tx_data0 == 0){
	lds R2,_uart_tx_data0
	tst R2
	brne L61
X16:
	.dbline 816
	.dbline 817
; 	   	  UART0_transmit(POUND);
	ldi R16,35
	xcall _UART0_transmit
	.dbline 818
; 		  }
	xjmp L62
L61:
	.dbline 819
; 	   else if (uart_tx_data0 == 1){
	lds R24,_uart_tx_data0
	cpi R24,1
	brne L63
X17:
	.dbline 819
	.dbline 820
; 		  UART0_transmit(chA);
	ldi R16,65
	xcall _UART0_transmit
	.dbline 821
; 		  }
	xjmp L64
L63:
	.dbline 822
; 	   else if (uart_tx_data0 == 2){
	lds R24,_uart_tx_data0
	cpi R24,2
	brne L65
X18:
	.dbline 822
	.dbline 823
; 		  UART0_transmit(Dformat);
	lds R16,_Dformat
	xcall _UART0_transmit
	.dbline 824
; 		  }
	xjmp L66
L65:
	.dbline 825
; 	   else if (uart_tx_data0 == 3){
	lds R24,_uart_tx_data0
	cpi R24,3
	brne L67
X19:
	.dbline 825
	.dbline 826
; 	   	  UART0_transmit(chB);
	ldi R16,66
	xcall _UART0_transmit
	.dbline 827
; 		  }
	xjmp L68
L67:
	.dbline 828
; 	   else if (uart_tx_data0 == 4){
	lds R24,_uart_tx_data0
	cpi R24,4
	brne L69
X20:
	.dbline 828
	.dbline 829
; 	   	  UART0_transmit(configuration);
	lds R16,_configuration
	xcall _UART0_transmit
	.dbline 830
; 		  }
	xjmp L70
L69:
	.dbline 831
; 	   else if (uart_tx_data0 == 5){
	lds R24,_uart_tx_data0
	cpi R24,5
	brne L71
X21:
	.dbline 831
	.dbline 832
; 	   	  UART0_transmit(chC);	  
	ldi R16,67
	xcall _UART0_transmit
	.dbline 833
; 		  }
	xjmp L72
L71:
	.dbline 834
; 	   else if (uart_tx_data0 == 6){
	lds R24,_uart_tx_data0
	cpi R24,6
	brne L73
X22:
	.dbline 834
	.dbline 835
; 	   	  UART0_transmit(ProgramNumber);
	lds R16,_ProgramNumber
	xcall _UART0_transmit
	.dbline 836
; 		  }
	xjmp L74
L73:
	.dbline 837
; 	   else if (uart_tx_data0 == 7){
	lds R24,_uart_tx_data0
	cpi R24,7
	brne L75
X23:
	.dbline 837
	.dbline 838
; 	   	  UART0_transmit(dialnorm);
	lds R16,_dialnorm
	xcall _UART0_transmit
	.dbline 839
; 		  }
	xjmp L76
L75:
	.dbline 840
; 	   else if (uart_tx_data0 == 8){
	lds R24,_uart_tx_data0
	cpi R24,8
	brne L77
X24:
	.dbline 840
	.dbline 841
; 	   	  UART0_transmit(chD);
	ldi R16,68
	xcall _UART0_transmit
	.dbline 842
; 		  }
	xjmp L78
L77:
	.dbline 843
; 	   else if (uart_tx_data0 == 9){
	lds R24,_uart_tx_data0
	cpi R24,9
	brne L79
X25:
	.dbline 843
	.dbline 844
; 	   	  UART0_transmit(mixlevel);
	lds R16,_mixlevel
	xcall _UART0_transmit
	.dbline 845
; 		  }
	xjmp L80
L79:
	.dbline 846
; 	   else if (uart_tx_data0 == 10){
	lds R24,_uart_tx_data0
	cpi R24,10
	brne L81
X26:
	.dbline 846
	.dbline 847
; 	   	  UART0_transmit(chR);
	ldi R16,82
	xcall _UART0_transmit
	.dbline 848
; 		  }
	xjmp L82
L81:
	.dbline 849
; 	   else if (uart_tx_data0 == 11){
	lds R24,_uart_tx_data0
	cpi R24,11
	brne L83
X27:
	.dbline 849
	.dbline 850
; 	   	  UART0_transmit(frame_rate);
	lds R16,_frame_rate
	xcall _UART0_transmit
	.dbline 851
; 		  }
	xjmp L84
L83:
	.dbline 852
; 	   else if (uart_tx_data0 == 12){
	lds R24,_uart_tx_data0
	cpi R24,12
	brne L85
X28:
	.dbline 852
	.dbline 853
; 	   	  UART0_transmit(chT);
	ldi R16,84
	xcall _UART0_transmit
	.dbline 854
; 		  }
	xjmp L86
L85:
	.dbline 855
; 	   else if (uart_tx_data0 == 13){
	lds R24,_uart_tx_data0
	cpi R24,13
	brne L87
X29:
	.dbline 855
	.dbline 856
; 	   	  UART0_transmit(data_rate);
	lds R16,_data_rate
	xcall _UART0_transmit
	.dbline 857
; 		  }
	xjmp L88
L87:
	.dbline 858
; 	   else if (uart_tx_data0 == 14){
	lds R24,_uart_tx_data0
	cpi R24,14
	brne L89
X30:
	.dbline 858
	.dbline 859
; 	   	  UART0_transmit(chX);
	ldi R16,88
	xcall _UART0_transmit
	.dbline 860
; 	   	  }
	xjmp L90
L89:
	.dbline 861
; 	   else if (uart_tx_data0 == 15){
	lds R24,_uart_tx_data0
	cpi R24,15
	brne L91
X31:
	.dbline 861
	.dbline 862
; 	   	  UART0_transmit(extended_bitstream_request);
	lds R16,_extended_bitstream_request
	xcall _UART0_transmit
	.dbline 863
; 		  }
	xjmp L92
L91:
	.dbline 864
; 	   else if (uart_tx_data0 == 16){
	lds R24,_uart_tx_data0
	cpi R24,16
	breq X63
	xjmp L93
X63:
X32:
	.dbline 864
	.dbline 865
; 	   	  if (extended_bitstream_request == chA)
	lds R24,_extended_bitstream_request
	cpi R24,65
	brne L95
X33:
	.dbline 866
; 		  	 UART0_transmit(dolby_bitstream_mode);
	lds R16,_dolby_bitstream_mode
	xcall _UART0_transmit
	xjmp L94
L95:
	.dbline 867
; 		  else if (extended_bitstream_request == chB)
	lds R24,_extended_bitstream_request
	cpi R24,66
	brne L97
X34:
	.dbline 868
; 		  	 UART0_transmit(dolby_surround_mode);
	lds R16,_dolby_surround_mode
	xcall _UART0_transmit
	xjmp L94
L97:
	.dbline 869
; 		  else if (extended_bitstream_request == chC)
	lds R24,_extended_bitstream_request
	cpi R24,67
	brne L99
X35:
	.dbline 870
; 		  	 UART0_transmit(center_mixlevel);
	lds R16,_center_mixlevel
	xcall _UART0_transmit
	xjmp L94
L99:
	.dbline 871
; 		  else if (extended_bitstream_request == chD)
	lds R24,_extended_bitstream_request
	cpi R24,68
	brne L101
X36:
	.dbline 872
; 		  	 UART0_transmit(surround_mixlevel);
	lds R16,_surround_mixlevel
	xcall _UART0_transmit
	xjmp L94
L101:
	.dbline 873
; 		  else if (extended_bitstream_request == chE)
	lds R24,_extended_bitstream_request
	cpi R24,69
	brne L103
X37:
	.dbline 874
; 		  	 UART0_transmit(rf_overmodulation);
	lds R16,_rf_overmodulation
	xcall _UART0_transmit
	xjmp L94
L103:
	.dbline 879
; 		  //else if (extended_bitstream_request == chF)
; 		  //	 UART0_transmit(begin_gain);
; 		  //else if (extended_bitstream_request == chG)
; 		  //	 UART0_transmit(end_gain);
; 		  else if (extended_bitstream_request == chH)
	lds R24,_extended_bitstream_request
	cpi R24,72
	brne L105
X38:
	.dbline 880
; 		  	 UART0_transmit(room_type);
	lds R16,_room_type
	xcall _UART0_transmit
	xjmp L94
L105:
	.dbline 881
; 		  else if (extended_bitstream_request == chI)
	lds R24,_extended_bitstream_request
	cpi R24,73
	brne L107
X39:
	.dbline 882
; 		  	 UART0_transmit(dolby_samplerate);
	lds R16,_dolby_samplerate
	xcall _UART0_transmit
	xjmp L94
L107:
	.dbline 883
; 		  else if (extended_bitstream_request == chJ)
	lds R24,_extended_bitstream_request
	cpi R24,74
	brne L109
X40:
	.dbline 884
; 		  	 UART0_transmit(bit_depth);
	lds R16,_bit_depth
	xcall _UART0_transmit
	xjmp L94
L109:
	.dbline 886
; 		  
; 		  else if (extended_bitstream_request == chK)
	lds R24,_extended_bitstream_request
	cpi R24,75
	brne L111
X41:
	.dbline 887
; 		  	 UART0_transmit(DD_lt_rt_surround_mix);
	lds R16,_DD_lt_rt_surround_mix
	xcall _UART0_transmit
	xjmp L94
L111:
	.dbline 888
; 		  else if (extended_bitstream_request == chL)
	lds R24,_extended_bitstream_request
	cpi R24,76
	brne L113
X42:
	.dbline 889
; 		  	 UART0_transmit(DD_lt_rt_center_mix);
	lds R16,_DD_lt_rt_center_mix
	xcall _UART0_transmit
	xjmp L94
L113:
	.dbline 890
; 		  else if (extended_bitstream_request == chM)
	lds R24,_extended_bitstream_request
	cpi R24,77
	brne L115
X43:
	.dbline 891
; 		  	 UART0_transmit(DD_stereo_downmix);
	lds R16,_DD_stereo_downmix
	xcall _UART0_transmit
	xjmp L94
L115:
	.dbline 892
; 		  else if (extended_bitstream_request == chN)
	lds R24,_extended_bitstream_request
	cpi R24,78
	brne L117
X44:
	.dbline 893
; 		  	 UART0_transmit(DD_lo_ro_center_mix);
	lds R16,_DD_lo_ro_center_mix
	xcall _UART0_transmit
	xjmp L94
L117:
	.dbline 894
; 		  else if (extended_bitstream_request == chO)
	lds R24,_extended_bitstream_request
	cpi R24,79
	brne L119
X45:
	.dbline 895
; 		  	 UART0_transmit(DD_lo_ro_surround_mix);
	lds R16,_DD_lo_ro_surround_mix
	xcall _UART0_transmit
	xjmp L94
L119:
	.dbline 897
; 		  
; 		  else if (extended_bitstream_request == chP)
	lds R24,_extended_bitstream_request
	cpi R24,80
	brne L121
X46:
	.dbline 898
; 		  	 UART0_transmit(dolby_surround_ex);
	lds R16,_dolby_surround_ex
	xcall _UART0_transmit
	xjmp L94
L121:
	.dbline 899
; 		  else if (extended_bitstream_request == chQ)
	lds R24,_extended_bitstream_request
	cpi R24,81
	brne L123
X47:
	.dbline 900
; 		  	 UART0_transmit(dolby_headphone);
	lds R16,_dolby_headphone
	xcall _UART0_transmit
	xjmp L94
L123:
	.dbline 901
; 		  else if (extended_bitstream_request == chR)
	lds R24,_extended_bitstream_request
	cpi R24,82
	brne L125
X48:
	.dbline 902
; 		  	 UART0_transmit(ad_converter);
	lds R16,_ad_converter
	xcall _UART0_transmit
	xjmp L94
L125:
	.dbline 903
; 		  else if (extended_bitstream_request == chS)
	lds R24,_extended_bitstream_request
	cpi R24,83
	brne L127
X49:
	.dbline 904
; 		  	 UART0_transmit(dynamic_range_gain);
	lds R16,_dynamic_range_gain
	xcall _UART0_transmit
	xjmp L94
L127:
	.dbline 905
; 		  else if (extended_bitstream_request == chT)
	lds R24,_extended_bitstream_request
	cpi R24,84
	brne L129
X50:
	.dbline 906
; 		  	 UART0_transmit(compression_gain);
	lds R16,_compression_gain
	xcall _UART0_transmit
	xjmp L94
L129:
	.dbline 907
; 		  else if (extended_bitstream_request == chU)
	lds R24,_extended_bitstream_request
	cpi R24,85
	brne L131
X51:
	.dbline 908
; 		  	 UART0_transmit(original_bitstream);
	lds R16,_original_bitstream
	xcall _UART0_transmit
	xjmp L94
L131:
	.dbline 909
; 		  else if (extended_bitstream_request == chV)
	lds R24,_extended_bitstream_request
	cpi R24,86
	brne L133
X52:
	.dbline 910
; 		  	 UART0_transmit(copyright);
	lds R16,_copyright
	xcall _UART0_transmit
	xjmp L94
L133:
	.dbline 911
; 		  else if (extended_bitstream_request == chW)
	lds R24,_extended_bitstream_request
	cpi R24,87
	brne L135
X53:
	.dbline 912
; 		  	 UART0_transmit(DC_highpass_filter);
	lds R16,_DC_highpass_filter
	xcall _UART0_transmit
	xjmp L94
L135:
	.dbline 913
; 		  else if (extended_bitstream_request == chX)
	lds R24,_extended_bitstream_request
	cpi R24,88
	brne L137
X54:
	.dbline 914
; 		  	 UART0_transmit(bandwidth_lowpass_filter);
	lds R16,_bandwidth_lowpass_filter
	xcall _UART0_transmit
	xjmp L94
L137:
	.dbline 915
; 		  else if (extended_bitstream_request == chY)
	lds R24,_extended_bitstream_request
	cpi R24,89
	brne L139
X55:
	.dbline 916
; 		  	 UART0_transmit(LFE_lowpass_filter);
	lds R16,_LFE_lowpass_filter
	xcall _UART0_transmit
	xjmp L94
L139:
	.dbline 917
; 		  else if (extended_bitstream_request == chZ)
	lds R24,_extended_bitstream_request
	cpi R24,90
	brne L141
X56:
	.dbline 918
; 		  	 UART0_transmit(surround_3db_attn);
	lds R16,_surround_3db_attn
	xcall _UART0_transmit
	xjmp L94
L141:
	.dbline 919
; 		  else if (extended_bitstream_request == chF)
	lds R24,_extended_bitstream_request
	cpi R24,70
	brne L143
X57:
	.dbline 920
; 		  	 UART0_transmit(surround_90_phase_shift);
	lds R16,_surround_90_phase_shift
	xcall _UART0_transmit
	xjmp L94
L143:
	.dbline 922
; 	   	 
; 		  else if (uart_tx_data0 == 17){
	lds R24,_uart_tx_data0
	cpi R24,17
	brne L145
X58:
	.dbline 922
	.dbline 923
; 		  	 UART0_transmit(chK);
	ldi R16,75
	xcall _UART0_transmit
	.dbline 924
; 			 }
	xjmp L94
L145:
	.dbline 925
; 		  else if (uart_tx_data0 == 18){
	lds R24,_uart_tx_data0
	cpi R24,18
	brne L147
X59:
	.dbline 925
	.dbline 926
; 		  	 UART0_transmit(analog_available);
	lds R16,_analog_available
	xcall _UART0_transmit
	.dbline 927
; 			 }
	xjmp L94
L147:
	.dbline 929
; 		  else
; 		  	 UART0_transmit(NOT_AVAILABLE);
	ldi R16,255
	xcall _UART0_transmit
	.dbline 930
; 		  }
	xjmp L94
L93:
	.dbline 931
; 	   else if (uart_tx_data0 == 17){
	lds R24,_uart_tx_data0
	cpi R24,17
	brne L149
X60:
	.dbline 931
	.dbline 932
; 	   	  UART0_transmit(chM);
	ldi R16,77
	xcall _UART0_transmit
	.dbline 933
; 		  }
	xjmp L150
L149:
	.dbline 934
; 	   else if (uart_tx_data0 == 18){
	lds R24,_uart_tx_data0
	cpi R24,18
	brne L151
X61:
	.dbline 934
	.dbline 935
; 	      UART0_transmit(mode_select);
	lds R16,_mode_select
	xcall _UART0_transmit
	.dbline 936
; 		  }
	xjmp L152
L151:
	.dbline 937
; 	   else if (uart_tx_data0 == 19){
	lds R24,_uart_tx_data0
	cpi R24,19
	brne L153
X62:
	.dbline 937
	.dbline 938
; 	   	  UART0_transmit(DOLLAR);
	ldi R16,36
	xcall _UART0_transmit
	.dbline 939
; 		  }
	xjmp L154
L153:
	.dbline 942
; 	   //else if (uart_tx_data0 == 9){
; 	   else
; 	   	  uart_tx_data0 = 0;
	clr R2
	sts _uart_tx_data0,R2
L154:
L152:
L150:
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
L62:
	.dbline 944
; 		  //}
; 	   }
L60:
	.dbline -2
L58:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART0_receive _UART0_receive fc
;          dummy -> R12
;              i -> R10
	.even
_UART0_receive::
	st -y,R10
	st -y,R12
	.dbline -1
	.dbline 948
; }
; /****************************************************************/
; unsigned char UART0_receive(void)
; {
	.dbline 953
;  unsigned char i;
;  unsigned char dummy;
;  
; 	/* wait for data to be recieved */
; 	if ((UCSR0A & 0x80) != 0){	//RXC0 is bit 7
	sbis 0xb,7
	rjmp L156
X64:
	.dbline 953
	.dbline 955
; 		/* get and return received data from buffer */
; 		if ((UCSR0A & 0x1C) == 0){ //Checking for Parity, Framing and Buffer Errors
	in R24,0xb
	andi R24,28
	brne L158
X65:
	.dbline 955
	.dbline 956
; 		   i = UDR0;
	in R10,0xc
	.dbline 957
; 		   uart_received0++;
	lds R24,_uart_received0
	subi R24,255    ; addi 1
	sts _uart_received0,R24
	.dbline 958
; 		   }
	xjmp L159
L158:
	.dbline 959
; 		else{
	.dbline 960
; 			dummy = UDR0;
	in R12,0xc
	.dbline 961
; 			UART0_RX_RESET();			//restart UART0 receiver
	xcall _UART0_RX_RESET
	.dbline 962
; 			}
L159:
	.dbline 963
; 	}
L156:
	.dbline 964
;  return i;
	mov R16,R10
	.dbline -2
L155:
	.dbline 0 ; func end
	ld R12,y+
	ld R10,y+
	ret
	.dbsym r dummy 12 c
	.dbsym r i 10 c
	.dbend
	.dbfunc e UART0_RX_RESET _UART0_RX_RESET fV
	.even
_UART0_RX_RESET::
	.dbline -1
	.dbline 968
; }
; /****************************************************************/
; void UART0_RX_RESET(void)
; {
	.dbline 969
;  UCSR0B &= ~0x10;			//disable RXEN
	cbi 0xa,4
	.dbline 970
;  wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 971
;  UCSR0B |= 0x10;			//enable RXEN
	sbi 0xa,4
	.dbline -2
L160:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART0_transmit _UART0_transmit fV
;           data -> R16
	.even
_UART0_transmit::
	.dbline -1
	.dbline 975
; }		
; /****************************************************************/
; void UART0_transmit(unsigned char data)
; {
	.dbline 976
;  if ((UCSR0A & 0x20) != 0){	  // UDRE0 is bit 5, buffer is empty?
	sbis 0xb,5
	rjmp L162
X66:
	.dbline 976
	.dbline 977
; 	UDR0 = data;
	out 0xc,R16
	.dbline 978
; 	uart_tx_data0++;
	lds R24,_uart_tx_data0
	subi R24,255    ; addi 1
	sts _uart_tx_data0,R24
	.dbline 979
; 	}
L162:
	.dbline -2
L161:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e UART0_receive_buffer _UART0_receive_buffer fV
;           data -> R16
	.even
_UART0_receive_buffer::
	.dbline -1
	.dbline 983
; }
; /*************************************************************/
; void UART0_receive_buffer(unsigned char data)
; {
	.dbline 984
;  if (uart_received0 != 0){
	lds R2,_uart_received0
	tst R2
	breq L165
X67:
	.dbline 984
	.dbline 985
;  	uart_received0--;
	mov R24,R2
	subi R24,1
	sts _uart_received0,R24
	.dbline 986
; 	uart_new_data_sorted0++;
	lds R24,_uart_new_data_sorted0
	subi R24,255    ; addi 1
	sts _uart_new_data_sorted0,R24
	.dbline 987
;  	if (uart_rx_index0 == UART_RECEIVE_BUFFER){
	lds R24,_uart_rx_index0
	cpi R24,255
	brne L167
X68:
	.dbline 987
	.dbline 988
;  	   uart_rx_index0 = 0;
	clr R2
	sts _uart_rx_index0,R2
	.dbline 989
; 	   uart_rx_buffer0[uart_rx_index0] = data;
	ldi R24,<_uart_rx_buffer0
	ldi R25,>_uart_rx_buffer0
	mov R30,R2
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 990
; 	   }
	xjmp L168
L167:
	.dbline 991
;  	else{
	.dbline 992
;  	   uart_rx_index0++;
	lds R24,_uart_rx_index0
	subi R24,255    ; addi 1
	sts _uart_rx_index0,R24
	.dbline 993
; 	   uart_rx_buffer0[uart_rx_index0] = data;
	ldi R24,<_uart_rx_buffer0
	ldi R25,>_uart_rx_buffer0
	lds R30,_uart_rx_index0
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 994
; 	   }
L168:
	.dbline 995
; 	}
L165:
	.dbline -2
L164:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e UART0_translate _UART0_translate fV
;      data_temp -> <dead>
;         index2 -> R10
;              i -> R20
;    data_buffer -> R12,R13
	.even
_UART0_translate::
	xcall push_xgset303C
	movw R12,R16
	.dbline -1
	.dbline 999
; }
; /*************************************************************/
; void UART0_translate(unsigned char *data_buffer)
; {
	.dbline 1000
;   unsigned char index2=0;
	clr R10
	.dbline 1001
;   unsigned char i = 0;
	clr R20
	.dbline 1004
;   unsigned char data_temp;
;     
;   if ((uart_new_data_sorted0 != 0) && (uart_sort_data0 == NO)){
	lds R2,_uart_new_data_sorted0
	tst R2
	brne X131
	xjmp L170
X131:
X69:
	lds R2,_uart_sort_data0
	tst R2
	breq X132
	xjmp L170
X132:
X70:
	.dbline 1004
	.dbline 1005
;  	uart_new_data_sorted0--;
	lds R24,_uart_new_data_sorted0
	subi R24,1
	sts _uart_new_data_sorted0,R24
	.dbline 1006
; 	if ((uart_received_POUND0 == NO) && (*(data_buffer + translate_index0) == POUND)){
	lds R2,_uart_received_POUND0
	tst R2
	brne L172
X71:
	lds R30,_translate_index0
	clr R31
	add R30,R12
	adc R31,R13
	ldd R24,z+0
	cpi R24,35
	brne L172
X72:
	.dbline 1006
	.dbline 1008
; 		//POUND_index = data_buffer + translate_index0;	   // hold index for sorting purposes
; 		uart_received_POUND0 = YES;
	ldi R24,1
	sts _uart_received_POUND0,R24
	.dbline 1009
; 		rx_index_temp0 = 0;
	clr R2
	sts _rx_index_temp0,R2
	.dbline 1011
; 		//rx_buffer[7] = 0;  	   // erase content in rx_buffer in case of small data packet
; 		if (translate_index0 == UART_RECEIVE_BUFFER)
	lds R24,_translate_index0
	cpi R24,255
	brne L174
X73:
	.dbline 1012
; 		   translate_index0 = 0;
	sts _translate_index0,R2
	xjmp L171
L174:
	.dbline 1014
; 		else
; 		   translate_index0++;
	lds R24,_translate_index0
	subi R24,255    ; addi 1
	sts _translate_index0,R24
	.dbline 1015
; 	   }
	xjmp L171
L172:
	.dbline 1017
; 
; 	else if ((uart_received_DOLLAR0 == NO) && (uart_received_POUND0 == YES)){
	lds R2,_uart_received_DOLLAR0
	tst R2
	breq X133
	xjmp L176
X133:
X74:
	lds R24,_uart_received_POUND0
	cpi R24,1
	breq X134
	xjmp L176
X134:
X75:
	.dbline 1017
	.dbline 1018
; 	   if (*(data_buffer + translate_index0) == DOLLAR){
	lds R30,_translate_index0
	clr R31
	add R30,R12
	adc R31,R13
	ldd R24,z+0
	cpi R24,36
	brne L178
X76:
	.dbline 1018
	.dbline 1020
; 		 	//DOLLAR_index = data_buffer + translate_index0;	   // hold index for sorting purposes
; 			uart_received_DOLLAR0 = YES;
	ldi R24,1
	sts _uart_received_DOLLAR0,R24
	.dbline 1021
; 			uart_sort_data0 = YES;		 					   // dollar has been received sort data
	sts _uart_sort_data0,R24
	.dbline 1022
; 			if (translate_index0 == UART_RECEIVE_BUFFER)
	lds R24,_translate_index0
	cpi R24,255
	brne L180
X77:
	.dbline 1023
; 			   translate_index0 = 0;
	clr R2
	sts _translate_index0,R2
	xjmp L171
L180:
	.dbline 1025
; 			else
; 			   translate_index0++;
	lds R24,_translate_index0
	subi R24,255    ; addi 1
	sts _translate_index0,R24
	.dbline 1026
; 			}
	xjmp L171
L178:
	.dbline 1027
; 		else{
	.dbline 1028
; 			rx_buffer[rx_index_temp0] = *(data_buffer + translate_index0);
	lds R30,_translate_index0
	clr R31
	add R30,R12
	adc R31,R13
	ldd R2,z+0
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	lds R30,_rx_index_temp0
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1029
; 			rx_index_temp0++;
	lds R24,_rx_index_temp0
	subi R24,255    ; addi 1
	sts _rx_index_temp0,R24
	.dbline 1030
; 			if (translate_index0 == UART_RECEIVE_BUFFER)
	lds R24,_translate_index0
	cpi R24,255
	brne L182
X78:
	.dbline 1031
; 			   translate_index0 = 0;
	clr R2
	sts _translate_index0,R2
	xjmp L171
L182:
	.dbline 1033
; 			else
; 			   translate_index0++;
	lds R24,_translate_index0
	subi R24,255    ; addi 1
	sts _translate_index0,R24
	.dbline 1034
; 			}
	.dbline 1035
;     	}
	xjmp L171
L176:
	.dbline 1037
; 	
; 	else{
	.dbline 1038
; 		 if (translate_index0 == UART_RECEIVE_BUFFER)
	lds R24,_translate_index0
	cpi R24,255
	brne L184
X79:
	.dbline 1039
; 	   	 	translate_index0 = 0;
	clr R2
	sts _translate_index0,R2
	xjmp L171
L184:
	.dbline 1041
; 		else
; 	   		translate_index0++;
	lds R24,_translate_index0
	subi R24,255    ; addi 1
	sts _translate_index0,R24
	.dbline 1042
; 		}
	.dbline 1044
; 	
; 	}
	xjmp L171
L170:
	.dbline 1047
;     
;   
;   else{
	.dbline 1050
;   
;   	 // if dollar and pound has been received then begin to process data
;   	 if ((uart_received_POUND0 == YES) && (uart_received_DOLLAR0 == YES)){
	lds R24,_uart_received_POUND0
	cpi R24,1
	breq X135
	xjmp L186
X135:
X80:
	lds R24,_uart_received_DOLLAR0
	cpi R24,1
	breq X136
	xjmp L186
X136:
X81:
	.dbline 1050
	.dbline 1053
; 	 /************************************************************/
; 	   // check if A command reception
;   		if ((rx_buffer[0] == chA) && (rx_buffer[1] == chB) && (rx_buffer[2] == chC) && (rx_buffer[4] == chE) && (rx_buffer[7] == chF) && (rx_buffer[11] == chG) && (rx_buffer[14] == chP) && (rx_buffer[16] == chM) && (rx_buffer[18] == chX) && (rx_index_temp0 == 20)){
	lds R24,_rx_buffer
	cpi R24,65
	breq X137
	xjmp L188
X137:
X82:
	lds R24,_rx_buffer+1
	cpi R24,66
	breq X138
	xjmp L188
X138:
X83:
	lds R24,_rx_buffer+2
	cpi R24,67
	breq X139
	xjmp L188
X139:
X84:
	lds R24,_rx_buffer+4
	cpi R24,69
	breq X140
	xjmp L188
X140:
X85:
	lds R24,_rx_buffer+7
	cpi R24,70
	breq X141
	xjmp L188
X141:
X86:
	lds R24,_rx_buffer+11
	cpi R24,71
	breq X142
	xjmp L188
X142:
X87:
	lds R24,_rx_buffer+14
	cpi R24,80
	breq X143
	xjmp L188
X143:
X88:
	lds R24,_rx_buffer+16
	cpi R24,77
	breq X144
	xjmp L188
X144:
X89:
	lds R24,_rx_buffer+18
	cpi R24,88
	breq X145
	xjmp L188
X145:
X90:
	lds R24,_rx_index_temp0
	cpi R24,20
	breq X146
	xjmp L188
X146:
X91:
	.dbline 1053
	.dbline 1054
; 		   ProgramNumber = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _ProgramNumber,R2
	.dbline 1055
; 		   input_type = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _input_type,R2
	.dbline 1056
; 		   if (input_type != pinput_type){
	lds R2,_pinput_type
	lds R3,_input_type
	cp R3,R2
	breq L200
X92:
	.dbline 1056
	.dbline 1057
; 			 	SAVE_DATA(SOURCE_ADDRESS, input_type);
	mov R18,R3
	ldi R16,223
	xcall _SAVE_DATA
	.dbline 1058
; 				WDR();
	wdr
	.dbline 1059
; 				pinput_type = input_type;
	lds R2,_input_type
	sts _pinput_type,R2
	.dbline 1060
; 				dolby_reset = YES;
	ldi R24,1
	sts _dolby_reset,R24
	.dbline 1061
; 				dolby_error_check_complete = NO;
	clr R2
	sts _dolby_error_check_complete,R2
	.dbline 1062
; 				}
L200:
	.dbline 1063
;   	        if (input != rx_buffer[6]){
	lds R2,_rx_buffer+6
	lds R3,_input
	cp R3,R2
	breq L202
X93:
	.dbline 1063
	.dbline 1064
; 			 	dolby_reset = YES;
	ldi R24,1
	sts _dolby_reset,R24
	.dbline 1065
; 				dolby_error_check_complete = NO;
	clr R2
	sts _dolby_error_check_complete,R2
	.dbline 1066
; 				}
L202:
	.dbline 1067
; 			 input = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _input,R2
	.dbline 1069
;         
; 			 if ((rx_buffer[8] < VOL_HUND_MAX) && (rx_buffer[9] < VOL_TENS_MAX) && (rx_buffer[10] < VOL_ONES_MAX)){
	lds R24,_rx_buffer+8
	cpi R24,1
	brsh L206
X94:
	lds R24,_rx_buffer+9
	cpi R24,10
	brsh L206
X95:
	lds R24,_rx_buffer+10
	cpi R24,10
	brsh L206
X96:
	.dbline 1069
	.dbline 1070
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
	.dbline 1071
; 				monitor = YES;
	ldi R24,1
	sts _monitor,R24
	.dbline 1072
; 				}
	xjmp L207
L206:
	.dbline 1073
;  			 else if ((rx_buffer[8] == chF) && (rx_buffer[9] == chF) && (rx_buffer[10] == chF))
	lds R24,_rx_buffer+8
	cpi R24,70
	brne L214
X97:
	lds R24,_rx_buffer+9
	cpi R24,70
	brne L214
X98:
	lds R24,_rx_buffer+10
	cpi R24,70
	brne L214
X99:
	.dbline 1074
; 				monitor = NO;
	clr R2
	sts _monitor,R2
L214:
L207:
	.dbline 1076
; 		
; 		 	 audio_monitor = rx_buffer[12];
	lds R2,_rx_buffer+12
	sts _audio_monitor,R2
	.dbline 1078
; 			 
; 			 preset_index = NO_PRESET;
	ldi R24,255
	sts _preset_index,R24
	.dbline 1079
; 			 if (mode == MODE2){
	lds R24,_mode
	cpi R24,2
	brne L220
X100:
	.dbline 1079
	.dbline 1080
; 			 	if (preset_index != current_preset)
	lds R2,_current_preset
	lds R3,_preset_index
	cp R3,R2
	breq L222
X101:
	.dbline 1081
; 				   save_data = YES;
	ldi R24,1
	sts _save_data,R24
	xjmp L223
L222:
	.dbline 1083
; 				else
; 				   save_data = NO;
	clr R2
	sts _save_data,R2
L223:
	.dbline 1085
; 			 
; 			 	save_preset = current_preset;	   // save current previous preset parameters
	lds R2,_current_preset
	sts _save_preset,R2
	.dbline 1086
; 			 	current_preset = preset_index;
	lds R2,_preset_index
	sts _current_preset,R2
	.dbline 1087
; 			 	}
L220:
	.dbline 1089
; 		
; 			preset_selector = rx_buffer[13];
	lds R2,_rx_buffer+13
	sts _preset_selector,R2
	.dbline 1090
; 			multi_mode = rx_buffer[15] & 0x0F;
	lds R24,_rx_buffer+15
	andi R24,15
	sts _multi_mode,R24
	.dbline 1091
; 			multi_mode_active = (rx_buffer[15] & BIT7) >> 7;
	lds R24,_rx_buffer+15
	andi R24,128
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	sts _multi_mode_active,R24
	.dbline 1092
; 			mode = rx_buffer[17];
	lds R2,_rx_buffer+17
	sts _mode,R2
	.dbline 1093
; 		    uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 1094
; 			extended_bitstream_request = rx_buffer[19];
	lds R2,_rx_buffer+19
	sts _extended_bitstream_request,R2
	.dbline 1095
; 			preset_gain_receive = NO;
	clr R2
	sts _preset_gain_receive,R2
	xjmp L230
L229:
	.dbline 1097
; 	 		 
; 			 while (i < RX_BUFFER){
	.dbline 1098
; 			 	   rx_buffer[i] = 0;
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1099
; 				   i++;
	inc R20
	.dbline 1100
; 				   }
L230:
	.dbline 1097
	cpi R20,25
	brlo L229
X102:
	.dbline 1102
; 			 
; 			 if (setup_mode == YES){
	lds R24,_setup_mode
	cpi R24,1
	breq X147
	xjmp L187
X147:
X103:
	.dbline 1102
	.dbline 1103
; 			 	mode = setup_temp_mode;		  //change mode to mode from User
	lds R2,_setup_temp_mode
	sts _mode,R2
	.dbline 1104
; 				SAVE_MODE_IN_EEPROM();
	xcall _SAVE_MODE_IN_EEPROM
	.dbline 1105
; 			  	setup_mode = NO;
	clr R2
	sts _setup_mode,R2
	.dbline 1106
; 				}
	.dbline 1107
; 			 }
	xjmp L187
L188:
	.dbline 1111
; 
; 	 /***********************************************************/
; 	  // check if F command reception
;   	    else if ((rx_buffer[0] == chF) && (rx_buffer[4] == chE) && (rx_index_temp0 == 7)){
	lds R24,_rx_buffer
	cpi R24,70
	breq X148
	xjmp L234
X148:
X104:
	lds R24,_rx_buffer+4
	cpi R24,69
	breq X149
	xjmp L234
X149:
X105:
	lds R24,_rx_index_temp0
	cpi R24,7
	breq X150
	xjmp L234
X150:
X106:
	.dbline 1111
	.dbline 1112
; 		  	 if ((rx_buffer[1] < VOL_HUND_MAX) && (rx_buffer[2] < VOL_TENS_MAX) && (rx_buffer[3] < VOL_ONES_MAX)){
	lds R24,_rx_buffer+1
	cpi R24,1
	brsh L237
X107:
	lds R24,_rx_buffer+2
	cpi R24,10
	brsh L237
X108:
	lds R24,_rx_buffer+3
	cpi R24,10
	brsh L237
X109:
	.dbline 1112
	.dbline 1113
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
	.dbline 1114
; 				monitor = YES;
	ldi R24,1
	sts _monitor,R24
	.dbline 1115
; 				}
	xjmp L238
L237:
	.dbline 1116
; 			 else if ((rx_buffer[1] == chF) && (rx_buffer[2] == chF) && (rx_buffer[3] == chF))
	lds R24,_rx_buffer+1
	cpi R24,70
	brne L245
X110:
	lds R24,_rx_buffer+2
	cpi R24,70
	brne L245
X111:
	lds R24,_rx_buffer+3
	cpi R24,70
	brne L245
X112:
	.dbline 1117
; 				  monitor = NO;
	clr R2
	sts _monitor,R2
L245:
L238:
	.dbline 1119
;   	    
; 			 input_type = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _input_type,R2
	.dbline 1120
; 			 if (input_type != pinput_type){
	lds R2,_pinput_type
	lds R3,_input_type
	cp R3,R2
	breq L251
X113:
	.dbline 1120
	.dbline 1121
; 			 	SAVE_DATA(SOURCE_ADDRESS, input_type);
	mov R18,R3
	ldi R16,223
	xcall _SAVE_DATA
	.dbline 1122
; 				WDR();
	wdr
	.dbline 1123
; 				pinput_type = input_type;
	lds R2,_input_type
	sts _pinput_type,R2
	.dbline 1124
; 				dolby_reset = YES;
	ldi R24,1
	sts _dolby_reset,R24
	.dbline 1125
; 				}
L251:
	.dbline 1126
; 			 if (input != rx_buffer[6])
	lds R2,_rx_buffer+6
	lds R3,_input
	cp R3,R2
	breq L253
X114:
	.dbline 1127
; 			 	dolby_reset = YES;
	ldi R24,1
	sts _dolby_reset,R24
L253:
	.dbline 1128
; 			 input = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _input,R2
	.dbline 1130
;         
; 			 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 1131
; 			 index2 = 0;
	clr R10
	.dbline 1133
; 			 
; 			 SPI_disable();	   // if volume change disable metadata reads
	xcall _SPI_disable
	xjmp L258
L257:
	.dbline 1135
; 			 
; 			 while (i < RX_BUFFER){
	.dbline 1136
; 			 	   rx_buffer[i] = 0;
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1137
; 				   i++;
	inc R20
	.dbline 1138
; 				   }
L258:
	.dbline 1135
	cpi R20,25
	brlo L257
X115:
	.dbline 1139
; 			 }
	xjmp L187
L234:
	.dbline 1143
; 		 		 
; 	/**********************************************************/
; 	    // check for L M O S command reception
;         else if ((rx_buffer[0] == chL) && (rx_buffer[4] == chM) && (rx_buffer[6] == chO) && (rx_buffer[8] == chI) && (rx_buffer[10] == chS) && (rx_buffer[12] == chN) && (rx_buffer[14] == chY) && (rx_buffer[17] == chQ) && (rx_buffer[19] == chZ) && (rx_index_temp0 == 21)){
	lds R24,_rx_buffer
	cpi R24,76
	breq X151
	xjmp L260
X151:
X116:
	lds R24,_rx_buffer+4
	cpi R24,77
	breq X152
	xjmp L260
X152:
X117:
	lds R24,_rx_buffer+6
	cpi R24,79
	breq X153
	xjmp L260
X153:
X118:
	lds R24,_rx_buffer+8
	cpi R24,73
	breq X154
	xjmp L260
X154:
X119:
	lds R24,_rx_buffer+10
	cpi R24,83
	breq X155
	xjmp L260
X155:
X120:
	lds R24,_rx_buffer+12
	cpi R24,78
	breq X156
	xjmp L260
X156:
X121:
	lds R24,_rx_buffer+14
	cpi R24,89
	breq X157
	xjmp L260
X157:
X122:
	lds R24,_rx_buffer+17
	cpi R24,81
	breq X158
	xjmp L260
X158:
X123:
	lds R24,_rx_buffer+19
	cpi R24,90
	breq X159
	xjmp L260
X159:
X124:
	lds R24,_rx_index_temp0
	cpi R24,21
	breq X160
	xjmp L260
X160:
X125:
	.dbline 1143
	.dbline 1144
; 		  	 setup_mode = YES;
	ldi R24,1
	sts _setup_mode,R24
	.dbline 1145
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
	.dbline 1146
; 			 setup_temp_mode = rx_buffer[5];
	lds R2,_rx_buffer+5
	sts _setup_temp_mode,R2
	.dbline 1147
; 			 output = rx_buffer[7];
	lds R2,_rx_buffer+7
	sts _output,R2
	.dbline 1148
; 			 reference = rx_buffer[9] - 0x30;
	lds R24,_rx_buffer+9
	subi R24,48
	sts _reference,R24
	.dbline 1149
; 			 speaker_enabled = rx_buffer[11];
	lds R2,_rx_buffer+11
	sts _speaker_enabled,R2
	.dbline 1150
; 			 monitor_output = rx_buffer[13];
	lds R2,_rx_buffer+13
	sts _monitor_output,R2
	.dbline 1151
; 			 if ((rx_buffer[15] < 10) && (rx_buffer[16] < 10))
	lds R24,_rx_buffer+15
	cpi R24,10
	brsh L278
X126:
	lds R24,_rx_buffer+16
	cpi R24,10
	brsh L278
X127:
	.dbline 1152
; 			 	calibration = (rx_buffer[15]*10) + rx_buffer[16];
	lds R2,_rx_buffer+15
	ldi R24,10
	mul R24,R2
	lds R2,_rx_buffer+16
	mov R3,R0
	add R3,R2
	sts _calibration,R3
L278:
	.dbline 1153
; 			 if (rx_buffer[18] != dialnorm_enabled)
	lds R2,_dialnorm_enabled
	lds R3,_rx_buffer+18
	cp R3,R2
	breq L284
X128:
	.dbline 1154
; 			 	dolby_reset = YES;
	ldi R24,1
	sts _dolby_reset,R24
L284:
	.dbline 1155
; 			 dialnorm_enabled = rx_buffer[18];
	lds R2,_rx_buffer+18
	sts _dialnorm_enabled,R2
	.dbline 1156
; 			 output4_settings = rx_buffer[20];
	lds R2,_rx_buffer+20
	sts _output4_settings,R2
	.dbline 1157
; 			 uart_sort_data0 = NO;
	clr R2
	sts _uart_sort_data0,R2
	.dbline 1158
; 			 index2 = 0;
	clr R10
	xjmp L290
L289:
	.dbline 1159
; 			 while (i < RX_BUFFER){
	.dbline 1160
; 			 	   rx_buffer[i] = 0;
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1161
; 				   i++;
	inc R20
	.dbline 1162
; 				   }
L290:
	.dbline 1159
	cpi R20,25
	brlo L289
X129:
	.dbline 1163
; 			 }
	xjmp L187
L260:
	.dbline 1165
; 	
; 	    else{
	.dbline 1166
; 		 uart_received_POUND0 = NO;
	clr R2
	sts _uart_received_POUND0,R2
	.dbline 1167
; 		 uart_received_DOLLAR0 = NO;
	sts _uart_received_DOLLAR0,R2
	.dbline 1168
; 		 uart_sort_data0 = NO;
	sts _uart_sort_data0,R2
	.dbline 1169
; 		 }
	.dbline 1170
; 	   }
	xjmp L187
L186:
	.dbline 1171
; 	 else if (uart_received_POUND0 != YES){
	lds R24,_uart_received_POUND0
	cpi R24,1
	breq L292
X130:
	.dbline 1171
	.dbline 1172
; 	   uart_received_POUND0 = NO;
	clr R2
	sts _uart_received_POUND0,R2
	.dbline 1173
; 	   uart_received_DOLLAR0 = NO;
	sts _uart_received_DOLLAR0,R2
	.dbline 1174
; 	   uart_sort_data0 = NO;
	sts _uart_sort_data0,R2
	.dbline 1175
; 	   }
L292:
L187:
	.dbline 1176
;   }
L171:
	.dbline -2
L169:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym l data_temp 1 c
	.dbsym r index2 10 c
	.dbsym r i 20 c
	.dbsym r data_buffer 12 pc
	.dbend
	.dbfunc e init_SHARC _init_SHARC fV
	.even
_init_SHARC::
	.dbline -1
	.dbline 1202
; }
; /*****************************************************************
; unsigned char DOLBY_error(unsigned char data)
; {
;  unsigned char i;
;  
;  if ((data & 0x80) == 0)
;  	i = 0; 	 	   // Module Error
;  else
;  	i = 1;		   // Normal Operation
; 
;  return i;
; }  
; /******************************************************************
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
	.dbline 1203
;  PORTE |= 0x40;		 // take the SHARC out of reset
	sbi 0x3,6
	.dbline -2
L294:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e RESET_SHARC _RESET_SHARC fV
	.even
_RESET_SHARC::
	.dbline -1
	.dbline 1208
; }
; 
; /*****************************************************************/
; void RESET_SHARC(void)
; {
	.dbline 1209
;  PORTE &= ~0x40;	  // reset the SHARC
	cbi 0x3,6
	.dbline 1210
;  wait_ms(10);
	ldi R16,10
	ldi R17,0
	xcall _wait_ms
	.dbline 1211
;  PORTE |= 0x40;		  // take the SHARC out of reset
	sbi 0x3,6
	.dbline -2
L295:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e init_CS8416 _init_CS8416 fV
	.even
_init_CS8416::
	.dbline -1
	.dbline 1216
; }
; /*****************************************************************/
; // call this routine to initialise the audio receiver
; void init_CS8416(void)
; {
	.dbline 1217
;  PORTG |= 0x04;		  // take CS8416 out of reset
	lds R24,101
	ori R24,4
	sts 101,R24
	.dbline 1219
;  
;  CS8416_write_ALL(0x00,0x00); // send to address 0
	clr R18
	clr R16
	xcall _CS8416_write_ALL
	.dbline 1220
;  CS8416_write_ALL(0x01,0x14); // send to address 1
	ldi R18,20
	ldi R16,1
	xcall _CS8416_write_ALL
	.dbline 1221
;  CS8416_write_ALL(0x04,0x80); // send to address 4
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write_ALL
	.dbline 1222
;  CS8416_write_ALL(0x05,0x85); // send to address 5
	ldi R18,133
	ldi R16,5
	xcall _CS8416_write_ALL
	.dbline 1223
;  CS8416_write_ALL(0x06,0x10); // send to address 6
	ldi R18,16
	ldi R16,6
	xcall _CS8416_write_ALL
	.dbline -2
L296:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e CS8416_write_ALL _CS8416_write_ALL fV
;         header -> R20
;           data -> R10
;        address -> R12
	.even
_CS8416_write_ALL::
	xcall push_xgset303C
	mov R10,R18
	mov R12,R16
	.dbline -1
	.dbline 1228
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write_ALL(unsigned char address, unsigned char data)
; {
	.dbline 1231
;  unsigned char header;
;  
;  PORTA &= ~0xF0;	 	  // CS low 
	in R24,0x1b
	andi R24,15
	out 0x1b,R24
	.dbline 1232
;  PORTD &= ~0x80;	 	  // CS low 
	cbi 0x12,7
	.dbline 1234
;  
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 1235
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 1236
;  CS8416_write_data(address);
	mov R16,R12
	xcall _CS8416_write_data
	.dbline 1237
;  CS8416_write_data(data);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 1239
; 
;  PORTA |= 0xF0;		 	// CS high
	in R24,0x1b
	ori R24,240
	out 0x1b,R24
	.dbline 1240
;  PORTD |= 0x80;		 	// CS high
	sbi 0x12,7
	.dbline -2
L297:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r header 20 c
	.dbsym r data 10 c
	.dbsym r address 12 c
	.dbend
	.dbfunc e CS8416_write1 _CS8416_write1 fV
;         header -> R20
;           data -> R10
;        address -> R12
	.even
_CS8416_write1::
	xcall push_xgset303C
	mov R10,R18
	mov R12,R16
	.dbline -1
	.dbline 1245
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write1(unsigned char address, unsigned char data)
; {
	.dbline 1248
;  unsigned char header;
;  
;  PORTA &= ~0x10;	 	  // CS low 
	cbi 0x1b,4
	.dbline 1249
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 1250
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 1251
;  CS8416_write_data(address);
	mov R16,R12
	xcall _CS8416_write_data
	.dbline 1252
;  CS8416_write_data(data);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 1253
;  PORTA |= 0x10;		 	// CS high
	sbi 0x1b,4
	.dbline -2
L298:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r header 20 c
	.dbsym r data 10 c
	.dbsym r address 12 c
	.dbend
	.dbfunc e CS8416_write2 _CS8416_write2 fV
;         header -> R20
;           data -> R10
;        address -> R12
	.even
_CS8416_write2::
	xcall push_xgset303C
	mov R10,R18
	mov R12,R16
	.dbline -1
	.dbline 1258
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write2(unsigned char address, unsigned char data)
; {
	.dbline 1261
;  unsigned char header;
;  
;  PORTA &= ~0x20;	 	  // CS low 
	cbi 0x1b,5
	.dbline 1262
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 1263
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 1264
;  CS8416_write_data(address);
	mov R16,R12
	xcall _CS8416_write_data
	.dbline 1265
;  CS8416_write_data(data);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 1266
;  PORTA |= 0x20;		 	// CS high
	sbi 0x1b,5
	.dbline -2
L299:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r header 20 c
	.dbsym r data 10 c
	.dbsym r address 12 c
	.dbend
	.dbfunc e CS8416_write3 _CS8416_write3 fV
;         header -> R20
;           data -> R10
;        address -> R12
	.even
_CS8416_write3::
	xcall push_xgset303C
	mov R10,R18
	mov R12,R16
	.dbline -1
	.dbline 1271
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write3(unsigned char address, unsigned char data)
; {
	.dbline 1274
;  unsigned char header;
;  
;  PORTA &= ~0x40;	 	  // CS low 
	cbi 0x1b,6
	.dbline 1275
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 1276
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 1277
;  CS8416_write_data(address);
	mov R16,R12
	xcall _CS8416_write_data
	.dbline 1278
;  CS8416_write_data(data);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 1279
;  PORTA |= 0x40;		 	// CS high
	sbi 0x1b,6
	.dbline -2
L300:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r header 20 c
	.dbsym r data 10 c
	.dbsym r address 12 c
	.dbend
	.dbfunc e CS8416_write4 _CS8416_write4 fV
;         header -> R20
;           data -> R10
;        address -> R12
	.even
_CS8416_write4::
	xcall push_xgset303C
	mov R10,R18
	mov R12,R16
	.dbline -1
	.dbline 1284
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write4(unsigned char address, unsigned char data)
; {
	.dbline 1287
;  unsigned char header;
;  
;  PORTA &= ~0x80;	 	  // CS low 
	cbi 0x1b,7
	.dbline 1288
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 1289
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 1290
;  CS8416_write_data(address);
	mov R16,R12
	xcall _CS8416_write_data
	.dbline 1291
;  CS8416_write_data(data);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 1292
;  PORTA |= 0x80;		 	// CS high
	sbi 0x1b,7
	.dbline -2
L301:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r header 20 c
	.dbsym r data 10 c
	.dbsym r address 12 c
	.dbend
	.dbfunc e CS8416_write5 _CS8416_write5 fV
;         header -> R20
;           data -> R10
;        address -> R12
	.even
_CS8416_write5::
	xcall push_xgset303C
	mov R10,R18
	mov R12,R16
	.dbline -1
	.dbline 1297
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write5(unsigned char address, unsigned char data)
; {
	.dbline 1300
;  unsigned char header;
;  
;  PORTD &= ~0x80;	 	  // CS low 
	cbi 0x12,7
	.dbline 1301
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 1302
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 1303
;  CS8416_write_data(address);
	mov R16,R12
	xcall _CS8416_write_data
	.dbline 1304
;  CS8416_write_data(data);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 1305
;  PORTD |= 0x80;		 	// CS high
	sbi 0x12,7
	.dbline -2
L302:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r header 20 c
	.dbsym r data 10 c
	.dbsym r address 12 c
	.dbend
	.dbfunc e CS8416_write_data _CS8416_write_data fV
;              i -> R20
;       data_out -> R16
	.even
_CS8416_write_data::
	st -y,R20
	.dbline -1
	.dbline 1310
; }
; /*****************************************************************/
; // call this routine to write data  
; void CS8416_write_data(unsigned char data_out)
; {
	.dbline 1313
;  unsigned char i;
;  
;  PORTD &= ~0x02;		  // have clock low
	cbi 0x12,1
	.dbline 1314
;  for (i=0;i<BIT_COUNTER;i++)
	clr R20
	xjmp L307
L304:
	.dbline 1315
;  {
	.dbline 1316
;   if ((data_out & 0x80) == 0) 
	sbrc R16,7
	rjmp L308
X161:
	.dbline 1317
;   	 PORTD &= ~0x01;	  	   // send 0 for data
	cbi 0x12,0
	xjmp L309
L308:
	.dbline 1319
;   else
;   	 PORTD |= 0x01;	   		   // send 1 for data
	sbi 0x12,0
L309:
	.dbline 1321
;   
;   data_out = data_out << 1;	 // left shift 1 place
	lsl R16
	.dbline 1323
; 
;   PORTD |= 0x02;  	  	 	 // clock high
	sbi 0x12,1
	.dbline 1324
;   PORTD &= ~0x02; 		 	// clock low
	cbi 0x12,1
	.dbline 1325
;  }
L305:
	.dbline 1314
	inc R20
L307:
	.dbline 1314
	cpi R20,8
	brlo L304
X162:
	.dbline -2
L303:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r i 20 c
	.dbsym r data_out 16 c
	.dbend
	.dbfunc e CS8416_read1 _CS8416_read1 fc
;           data -> R10
;         header -> R20
;        address -> R10
	.even
_CS8416_read1::
	st -y,R10
	st -y,R20
	mov R10,R16
	.dbline -1
	.dbline 1330
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read1(unsigned char address)
; {
	.dbline 1334
;  unsigned char header;
;  unsigned char data;
;  
;  PORTA &= ~0x10;	 	  // CS low 
	cbi 0x1b,4
	.dbline 1335
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 1336
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 1337
;  CS8416_write_data(address);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 1338
;  PORTA |= 0x10;		 	// CS high
	sbi 0x1b,4
	.dbline 1340
;  
;  PORTA &= ~0x10;	 	  // CS low 
	cbi 0x1b,4
	.dbline 1341
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 1342
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 1343
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R10,R16
	.dbline 1344
;  PORTA |= 0x10;		 	// CS high
	sbi 0x1b,4
	.dbline 1346
;  
;  return data;
	.dbline -2
L310:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r data 10 c
	.dbsym r header 20 c
	.dbsym r address 10 c
	.dbend
	.dbfunc e CS8416_read2 _CS8416_read2 fc
;           data -> R10
;         header -> R20
;        address -> R10
	.even
_CS8416_read2::
	st -y,R10
	st -y,R20
	mov R10,R16
	.dbline -1
	.dbline 1351
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read2(unsigned char address)
; {
	.dbline 1355
;  unsigned char header;
;  unsigned char data;
;  
;  PORTA &= ~0x20;	 	  // CS low 
	cbi 0x1b,5
	.dbline 1356
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 1357
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 1358
;  CS8416_write_data(address);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 1359
;  PORTA |= 0x20;		 	// CS high
	sbi 0x1b,5
	.dbline 1361
;  
;  PORTA &= ~0x20;	 	  // CS low 
	cbi 0x1b,5
	.dbline 1362
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 1363
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 1364
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R10,R16
	.dbline 1365
;  PORTA |= 0x20;		 	// CS high
	sbi 0x1b,5
	.dbline 1367
;  
;  return data;
	.dbline -2
L311:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r data 10 c
	.dbsym r header 20 c
	.dbsym r address 10 c
	.dbend
	.dbfunc e CS8416_read3 _CS8416_read3 fc
;           data -> R10
;         header -> R20
;        address -> R10
	.even
_CS8416_read3::
	st -y,R10
	st -y,R20
	mov R10,R16
	.dbline -1
	.dbline 1372
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read3(unsigned char address)
; {
	.dbline 1376
;  unsigned char header;
;  unsigned char data;
;  
;  PORTA &= ~0x40;	 	  // CS low 
	cbi 0x1b,6
	.dbline 1377
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 1378
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 1379
;  CS8416_write_data(address);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 1380
;  PORTA |= 0x40;		 	// CS high
	sbi 0x1b,6
	.dbline 1382
;  
;  PORTA &= ~0x40;	 	  // CS low 
	cbi 0x1b,6
	.dbline 1383
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 1384
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 1385
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R10,R16
	.dbline 1386
;  PORTA |= 0x40;		 	// CS high
	sbi 0x1b,6
	.dbline 1388
;  
;  return data;
	.dbline -2
L312:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r data 10 c
	.dbsym r header 20 c
	.dbsym r address 10 c
	.dbend
	.dbfunc e CS8416_read4 _CS8416_read4 fc
;           data -> R10
;         header -> R20
;        address -> R10
	.even
_CS8416_read4::
	st -y,R10
	st -y,R20
	mov R10,R16
	.dbline -1
	.dbline 1393
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read4(unsigned char address)
; {
	.dbline 1397
;  unsigned char header;
;  unsigned char data;
;  
;  PORTA &= ~0x80;	 	  // CS low 
	cbi 0x1b,7
	.dbline 1398
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 1399
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 1400
;  CS8416_write_data(address);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 1401
;  PORTA |= 0x80;		 	// CS high
	sbi 0x1b,7
	.dbline 1403
;  
;  PORTA &= ~0x80;	 	  // CS low 
	cbi 0x1b,7
	.dbline 1404
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 1405
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 1406
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R10,R16
	.dbline 1407
;  PORTA |= 0x80;		 	// CS high
	sbi 0x1b,7
	.dbline 1409
;  
;  return data;
	.dbline -2
L313:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r data 10 c
	.dbsym r header 20 c
	.dbsym r address 10 c
	.dbend
	.dbfunc e CS8416_read5 _CS8416_read5 fc
;           data -> R10
;         header -> R20
;        address -> R10
	.even
_CS8416_read5::
	st -y,R10
	st -y,R20
	mov R10,R16
	.dbline -1
	.dbline 1414
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read5(unsigned char address)
; {
	.dbline 1418
;  unsigned char header;
;  unsigned char data;
;  
;  PORTD &= ~0x80;	 	  // CS low 
	cbi 0x12,7
	.dbline 1419
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 1420
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 1421
;  CS8416_write_data(address);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 1422
;  PORTD |= 0x80;		 	// CS high
	sbi 0x12,7
	.dbline 1424
;  
;  PORTD &= ~0x80;	 	  // CS low 
	cbi 0x12,7
	.dbline 1425
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 1426
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 1427
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R10,R16
	.dbline 1428
;  PORTD |= 0x80;		 	// CS high
	sbi 0x12,7
	.dbline 1430
;  
;  return data;
	.dbline -2
L314:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r data 10 c
	.dbsym r header 20 c
	.dbsym r address 10 c
	.dbend
	.dbfunc e CS8416_read_data _CS8416_read_data fc
;              i -> R18
;        data_in -> R16
	.even
_CS8416_read_data::
	.dbline -1
	.dbline 1435
; }
; /*****************************************************************/
; // call this routine to write data  
; unsigned char CS8416_read_data(void)
; {
	.dbline 1438
;  unsigned char i,data_in;
; 
;  PORTD &= ~0x02;		  // have clock low
	cbi 0x12,1
	.dbline 1439
;  data_in = 0;			  // reset the data register
	clr R16
	.dbline 1441
;  
;  for (i=0;i<BIT_COUNTER;i++)
	clr R18
	xjmp L319
L316:
	.dbline 1442
;  {
	.dbline 1444
;  
;   data_in = data_in << 1;	 // left shift 1 place
	lsl R16
	.dbline 1446
; 
;   if ((PIND & 0x40) == 0) 
	sbic 0x10,6
	rjmp L320
X163:
	.dbline 1447
;   	 data_in &= ~0x01;	  // read 0 for data
	andi R16,254
	xjmp L321
L320:
	.dbline 1449
;   else
;   	 data_in |= 0x01;	  // read 1 for data
	ori R16,1
L321:
	.dbline 1451
;   
;   PORTD |= 0x02;  // clock high
	sbi 0x12,1
	.dbline 1452
;   PORTD &= ~0x02; // clock low
	cbi 0x12,1
	.dbline 1453
;  }
L317:
	.dbline 1441
	inc R18
L319:
	.dbline 1441
	cpi R18,8
	brlo L316
X164:
	.dbline 1454
;  return data_in;
	.dbline -2
L315:
	.dbline 0 ; func end
	ret
	.dbsym r i 18 c
	.dbsym r data_in 16 c
	.dbend
	.dbfunc e RESET_CS8416 _RESET_CS8416 fV
	.even
_RESET_CS8416::
	.dbline -1
	.dbline 1458
; }
; /*****************************************************************/
; void RESET_CS8416(void)
; {
	.dbline 1459
;  if (mode != MODE2){
	lds R24,_mode
	cpi R24,2
	brne X182
	xjmp L323
X182:
X165:
	.dbline 1459
	.dbline 1460
;   if ((Astatus == 0) && lock_status != LOCKED){ 
	lds R2,_Astatus
	tst R2
	brne L325
X166:
	lds R24,_lock_status
	cpi R24,1
	breq L325
X167:
	.dbline 1460
	.dbline 1462
;     //system is not locked and was previously not locked
;     lock_status = NO_LOCK;	  	  // system is not locked
	clr R2
	sts _lock_status,R2
	.dbline 1464
; 	
; 	PLEenable = YES;
	ldi R24,1
	sts _PLEenable,R24
	.dbline 1466
; 	
; 	if (lock_counter <= (3*LOCK_COUNTER))  //increment counter, the value that is important is that it is greater than LOCK_COUNTER
	ldi R24,75
	ldi R25,0
	lds R2,_lock_counter
	lds R3,_lock_counter+1
	cp R24,R2
	cpc R25,R3
	brsh X183
	xjmp L324
X183:
X168:
	.dbline 1467
; 	   lock_counter++;			  // increment counter
	movw R24,R2
	adiw R24,1
	sts _lock_counter+1,R25
	sts _lock_counter,R24
	.dbline 1468
; 	}
	xjmp L324
L325:
	.dbline 1470
;  
;   else if ((Astatus == 0) && lock_status == LOCKED){ 
	lds R2,_Astatus
	tst R2
	brne L329
X169:
	lds R24,_lock_status
	cpi R24,1
	brne L329
X170:
	.dbline 1470
	.dbline 1472
;     //system is not locked and was previously locked
;     lock_status = NO_LOCK;	  	  // system is not locked
	clr R2
	sts _lock_status,R2
	.dbline 1473
; 	}
	xjmp L324
L329:
	.dbline 1475
;  
;   else if ((Astatus != 0) && lock_status != LOCKED && lock_counter >= LOCK_COUNTER){ 
	lds R2,_Astatus
	tst R2
	brne X184
	xjmp L331
X184:
X171:
	lds R24,_lock_status
	cpi R24,1
	brne X185
	xjmp L331
X185:
X172:
	lds R24,_lock_counter
	lds R25,_lock_counter+1
	cpi R24,25
	ldi R30,0
	cpc R25,R30
	brlo L331
X173:
	.dbline 1475
	.dbline 1477
;  	//system is locked and was previously not locked
;     CS8416_write1(0x04,0x00); // stop operation of CS8416 RUN=0 
	clr R18
	ldi R16,4
	xcall _CS8416_write1
	.dbline 1478
;  	CS8416_write2(0x04,0x00); // stop operation of CS8416 RUN=0 
	clr R18
	ldi R16,4
	xcall _CS8416_write2
	.dbline 1479
;  	CS8416_write3(0x04,0x00); // stop operation of CS8416 RUN=0 
	clr R18
	ldi R16,4
	xcall _CS8416_write3
	.dbline 1480
;  	CS8416_write4(0x04,0x00); // stop operation of CS8416 RUN=0 
	clr R18
	ldi R16,4
	xcall _CS8416_write4
	.dbline 1482
;  	
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 1484
; 	
; 	CS8416_write1(0x04,0x80); // normal operation of CS8416 RUN=1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write1
	.dbline 1485
;  	CS8416_write2(0x04,0x80); // normal operation of CS8416 RUN=1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write2
	.dbline 1486
;  	CS8416_write3(0x04,0x80); // normal operation of CS8416 RUN=1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write3
	.dbline 1487
;  	CS8416_write4(0x04,0x80); // normal operation of CS8416 RUN=1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write4
	.dbline 1489
;  	
; 	PORTE &= ~0x04;		 		 // reset the DOLBY card (RST)
	cbi 0x3,2
	.dbline 1490
;  	wait_us(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_us
	.dbline 1491
; 	lock_status = LOCKED;	  	 //system is locked
	ldi R24,1
	sts _lock_status,R24
	.dbline 1492
; 	lock_counter = 0;	  		 //restart counter
	clr R2
	clr R3
	sts _lock_counter+1,R3
	sts _lock_counter,R2
	.dbline 1493
; 	PORTE |= 0x04;		 		 // take the DOLBY card out of reset (RST)
	sbi 0x3,2
	.dbline 1496
; 
; 	//reset METADATA buffer
; 	frame_sync = NO;	 
	sts _frame_sync,R2
	.dbline 1497
; 	buffer_full = NO;	 
	sts _buffer_full,R2
	.dbline 1498
;  	}
	xjmp L324
L331:
	.dbline 1500
; 
;    else { 
	.dbline 1502
;   	//system is locked and was already locked
;   	PORTE |= 0x10;		  		// take CS8416 out of reset
	sbi 0x3,4
	.dbline 1503
; 	lock_status = LOCKED;	  	// system is locked
	ldi R24,1
	sts _lock_status,R24
	.dbline 1504
; 	lock_counter = 0;	  		//restart counter
	clr R2
	clr R3
	sts _lock_counter+1,R3
	sts _lock_counter,R2
	.dbline 1505
; 	}	
	.dbline 1506
;    }
	xjmp L324
L323:
	.dbline 1507
;  else{
	.dbline 1508
;   if ((Astatus_mode2 == 0) && lock_status != LOCKED){ 
	lds R2,_Astatus_mode2
	tst R2
	brne L333
X174:
	lds R24,_lock_status
	cpi R24,1
	breq L333
X175:
	.dbline 1508
	.dbline 1510
;     //system is not locked and was previously not locked
;     lock_status = NO_LOCK;	  	  // system is not locked
	clr R2
	sts _lock_status,R2
	.dbline 1512
; 	
; 	PLEenable = YES;
	ldi R24,1
	sts _PLEenable,R24
	.dbline 1514
; 	
; 	if (lock_counter <= (3*LOCK_COUNTER))  //increment counter, the value that is important is that it is greater than LOCK_COUNTER
	ldi R24,75
	ldi R25,0
	lds R2,_lock_counter
	lds R3,_lock_counter+1
	cp R24,R2
	cpc R25,R3
	brsh X186
	xjmp L334
X186:
X176:
	.dbline 1515
; 	   lock_counter++;			  // increment counter
	movw R24,R2
	adiw R24,1
	sts _lock_counter+1,R25
	sts _lock_counter,R24
	.dbline 1516
; 	}
	xjmp L334
L333:
	.dbline 1518
;  
;  else if ((Astatus_mode2 == 0) && lock_status == LOCKED){ 
	lds R2,_Astatus_mode2
	tst R2
	brne L337
X177:
	lds R24,_lock_status
	cpi R24,1
	brne L337
X178:
	.dbline 1518
	.dbline 1520
;     //system is not locked and was previously locked
;     lock_status = NO_LOCK;	  	  // system is not locked
	clr R2
	sts _lock_status,R2
	.dbline 1521
; 	}
	xjmp L338
L337:
	.dbline 1523
;  
;  else if ((Astatus_mode2 != 0) && lock_status != LOCKED && lock_counter >= LOCK_COUNTER){ 
	lds R2,_Astatus_mode2
	tst R2
	brne X187
	xjmp L339
X187:
X179:
	lds R24,_lock_status
	cpi R24,1
	brne X188
	xjmp L339
X188:
X180:
	lds R24,_lock_counter
	lds R25,_lock_counter+1
	cpi R24,25
	ldi R30,0
	cpc R25,R30
	brlo L339
X181:
	.dbline 1523
	.dbline 1525
;  	//system is locked and was previously not locked
;     CS8416_write1(0x04,0x00); // stop operation of CS8416 RUN=0 
	clr R18
	ldi R16,4
	xcall _CS8416_write1
	.dbline 1526
;  	CS8416_write2(0x04,0x00); // stop operation of CS8416 RUN=0 
	clr R18
	ldi R16,4
	xcall _CS8416_write2
	.dbline 1527
;  	CS8416_write3(0x04,0x00); // stop operation of CS8416 RUN=0 
	clr R18
	ldi R16,4
	xcall _CS8416_write3
	.dbline 1528
;  	CS8416_write4(0x04,0x00); // stop operation of CS8416 RUN=0 
	clr R18
	ldi R16,4
	xcall _CS8416_write4
	.dbline 1530
;  	
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 1532
; 	
; 	CS8416_write1(0x04,0x80); // normal operation of CS8416 RUN=1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write1
	.dbline 1533
;  	CS8416_write2(0x04,0x80); // normal operation of CS8416 RUN=1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write2
	.dbline 1534
;  	CS8416_write3(0x04,0x80); // normal operation of CS8416 RUN=1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write3
	.dbline 1535
;  	CS8416_write4(0x04,0x80); // normal operation of CS8416 RUN=1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write4
	.dbline 1537
;  	
; 	PORTE &= ~0x04;		 		 // reset the DOLBY card (RST)
	cbi 0x3,2
	.dbline 1538
;  	wait_us(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_us
	.dbline 1539
; 	lock_status = LOCKED;	  	 //system is locked
	ldi R24,1
	sts _lock_status,R24
	.dbline 1540
; 	lock_counter = 0;	  		 //restart counter
	clr R2
	clr R3
	sts _lock_counter+1,R3
	sts _lock_counter,R2
	.dbline 1541
; 	PORTE |= 0x04;		 		 // take the DOLBY card out of reset (RST)
	sbi 0x3,2
	.dbline 1544
; 
; 	//reset METADATA buffer
; 	frame_sync = NO;	 
	sts _frame_sync,R2
	.dbline 1545
; 	buffer_full = NO;	 
	sts _buffer_full,R2
	.dbline 1546
;  	}
	xjmp L340
L339:
	.dbline 1548
; 
;   else{ 
	.dbline 1550
;   	//system is locked and was already locked
;   	PORTE |= 0x10;		  		// take CS8416 out of reset
	sbi 0x3,4
	.dbline 1551
; 	lock_status = LOCKED;	  	// system is locked
	ldi R24,1
	sts _lock_status,R24
	.dbline 1552
; 	lock_counter = 0;	  		//restart counter
	clr R2
	clr R3
	sts _lock_counter+1,R3
	sts _lock_counter,R2
	.dbline 1553
; 	}	
L340:
L338:
L334:
	.dbline 1554
;   }
L324:
	.dbline -2
L322:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e RESET_CS8416_REF _RESET_CS8416_REF fV
	.even
_RESET_CS8416_REF::
	.dbline -1
	.dbline 1558
; }
; /*****************************************************************/
; void RESET_CS8416_REF(void)
; {
	.dbline 1559
;  if (((Astatus & 0x10) != 0) && (ref_lock_status != LOCKED)){ 
	lds R2,_Astatus
	sbrs R2,4
	rjmp L342
X189:
	lds R24,_ref_lock_status
	cpi R24,1
	breq L342
X190:
	.dbline 1559
	.dbline 1561
;     //system is not locked and was previously not locked
;     ref_lock_status = NO_LOCK;	  	  // system is not locked
	clr R2
	sts _ref_lock_status,R2
	.dbline 1562
; 	if (ref_lock_counter <= (3*LOCK_COUNTER))  //increment counter, the value that is important is that it is greater than LOCK_COUNTER
	ldi R24,75
	ldi R25,0
	lds R2,_ref_lock_counter
	lds R3,_ref_lock_counter+1
	cp R24,R2
	cpc R25,R3
	brsh X197
	xjmp L343
X197:
X191:
	.dbline 1563
; 	   ref_lock_counter++;			  // increment counter
	movw R24,R2
	adiw R24,1
	sts _ref_lock_counter+1,R25
	sts _ref_lock_counter,R24
	.dbline 1564
; 	}
	xjmp L343
L342:
	.dbline 1566
;  
;  else if (((Astatus & 0x10) != 0) && (ref_lock_status == LOCKED)){ 
	lds R2,_Astatus
	sbrs R2,4
	rjmp L346
X192:
	lds R24,_ref_lock_status
	cpi R24,1
	brne L346
X193:
	.dbline 1566
	.dbline 1568
;     //system is not locked and was previously locked
;     ref_lock_status = NO_LOCK;	  	  // system is not locked
	clr R2
	sts _ref_lock_status,R2
	.dbline 1569
;  	}
	xjmp L347
L346:
	.dbline 1571
;  
;  else if (((Astatus & 0x10) == 0) && (ref_lock_status != LOCKED) && (ref_lock_counter >= LOCK_COUNTER)){ 
	lds R2,_Astatus
	sbrc R2,4
	rjmp L348
X194:
	lds R24,_ref_lock_status
	cpi R24,1
	breq L348
X195:
	lds R24,_ref_lock_counter
	lds R25,_ref_lock_counter+1
	cpi R24,25
	ldi R30,0
	cpc R25,R30
	brlo L348
X196:
	.dbline 1571
	.dbline 1577
;  	//system is locked and was previously not locked
;     //CS8416_write_ALL(0x04,0x00); // stop operation of CS8416 RUN=0 
;  	//wait_ms(500);
; 	//CS8416_write_ALL(0x04,0x80); // normal operation of CS8416 RUN=1
;  	
; 	PORTE &= ~0x04;		 		 // reset the DOLBY card (RST)
	cbi 0x3,2
	.dbline 1578
;  	wait_us(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_us
	.dbline 1579
; 	ref_lock_status = LOCKED;	 // system is locked
	ldi R24,1
	sts _ref_lock_status,R24
	.dbline 1580
; 	ref_lock_counter = 0;	  	 // restart counter
	clr R2
	clr R3
	sts _ref_lock_counter+1,R3
	sts _ref_lock_counter,R2
	.dbline 1581
; 	PORTE |= 0x04;		 		 // take the DOLBY card out of reset (RST)
	sbi 0x3,2
	.dbline 1584
; 
; 	//reset METADATA buffer
; 	frame_sync = NO;	 
	sts _frame_sync,R2
	.dbline 1585
; 	buffer_full = NO;	 
	sts _buffer_full,R2
	.dbline 1586
;  	}
	xjmp L349
L348:
	.dbline 1588
; 
;   else { 
	.dbline 1590
;   	//system is locked and was already locked
;   	PORTE |= 0x10;		  		// take CS8416 out of reset
	sbi 0x3,4
	.dbline 1591
; 	ref_lock_status = LOCKED;	  	// system is locked
	ldi R24,1
	sts _ref_lock_status,R24
	.dbline 1592
; 	ref_lock_counter = 0;	  		//restart counter
	clr R2
	clr R3
	sts _ref_lock_counter+1,R3
	sts _ref_lock_counter,R2
	.dbline 1593
; 	}	
L349:
L347:
L343:
	.dbline -2
L341:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e CS8416_READ_LOCK_ALL _CS8416_READ_LOCK_ALL fc
;         status -> R20
;              i -> R10
	.even
_CS8416_READ_LOCK_ALL::
	xcall push_xgset303C
	.dbline -1
	.dbline 1597
; }
; /*****************************************************************/
; unsigned char CS8416_READ_LOCK_ALL(void)
; {
	.dbline 1598
;  unsigned char status=0;
	clr R20
	.dbline 1599
;  unsigned char i=0;
	.dbline 1601
;  
;  i = CS8416_read1(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read1
	mov R10,R16
	.dbline 1602
;  if (i == 0)
	tst R16
	brne L351
X198:
	.dbline 1603
;  	status &= ~0x01;				// signal is locked
	andi R20,254
	xjmp L352
L351:
	.dbline 1605
;  else
;  	status |= 0x01;					// signal is not locked
	ori R20,1
L352:
	.dbline 1607
; 
;  i = CS8416_read2(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read2
	mov R10,R16
	.dbline 1608
;  if (i == 0)
	tst R16
	brne L353
X199:
	.dbline 1609
;  	status &= ~0x02;				// signal is locked
	andi R20,253
	xjmp L354
L353:
	.dbline 1611
;  else
;  	status |= 0x02;					// signal is not locked
	ori R20,2
L354:
	.dbline 1613
; 	
;  i = CS8416_read3(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read3
	mov R12,R16
	mov R10,R12
	.dbline 1614
;  if (i == 0)
	tst R16
	brne L355
X200:
	.dbline 1615
;  	status &= ~0x04;				// signal is locked
	andi R20,251
	xjmp L356
L355:
	.dbline 1617
;  else
;  	status |= 0x04;					// signal is not locked
	ori R20,4
L356:
	.dbline 1619
; 	
;  i = CS8416_read4(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read4
	mov R12,R16
	mov R10,R12
	.dbline 1620
;  if (i == 0)
	tst R16
	brne L357
X201:
	.dbline 1621
;  	status &= ~0x08;				// signal is locked
	andi R20,247
	xjmp L358
L357:
	.dbline 1623
;  else
;  	status |= 0x08;					// signal is not locked
	ori R20,8
L358:
	.dbline 1625
; 	
;  i = CS8416_read5(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read5
	mov R12,R16
	mov R10,R12
	.dbline 1626
;  if (i == 0)
	tst R16
	brne L359
X202:
	.dbline 1627
;  	status &= ~0x10;				// signal is locked
	andi R20,239
	xjmp L360
L359:
	.dbline 1629
;  else
;  	status |= 0x10;					// signal is not locked
	ori R20,16
L360:
	.dbline 1631
;  
;  return status;
	mov R16,R20
	.dbline -2
L350:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r status 20 c
	.dbsym r i 10 c
	.dbend
	.dbfunc e CS8416_READ_AUDIO_ALL _CS8416_READ_AUDIO_ALL fc
;         status -> R20
;              i -> R10
	.even
_CS8416_READ_AUDIO_ALL::
	xcall push_xgset303C
	.dbline -1
	.dbline 1635
; }
; /*****************************************************************/
; unsigned char CS8416_READ_AUDIO_ALL(void)
; {
	.dbline 1636
;  unsigned char status=0;
	clr R20
	.dbline 1637
;  unsigned char i=0;
	.dbline 1639
;  
;  i = CS8416_read1(0x0B);	   		// read the pcm bit
	ldi R16,11
	xcall _CS8416_read1
	mov R10,R16
	.dbline 1640
;  if ((i & PCM_MASK) == 0)
	sbrc R16,6
	rjmp L362
X203:
	.dbline 1641
;  	status |= 0x01;					// signal is not PCM audio
	ori R20,1
	xjmp L363
L362:
	.dbline 1643
;  else
;  	status &= ~0x01;				// signal is PCM audio
	andi R20,254
L363:
	.dbline 1645
; 
;  i = CS8416_read2(0x0B);	   		// read the pcm bit
	ldi R16,11
	xcall _CS8416_read2
	mov R10,R16
	.dbline 1646
;  if ((i & PCM_MASK) == 0)
	sbrc R16,6
	rjmp L364
X204:
	.dbline 1647
;  	status |= 0x02;					// signal is not PCM audio
	ori R20,2
	xjmp L365
L364:
	.dbline 1649
;  else
;  	status &= ~0x02;				// signal is PCM audio
	andi R20,253
L365:
	.dbline 1651
; 	
;  i = CS8416_read3(0x0B);	   		// read the pcm bit
	ldi R16,11
	xcall _CS8416_read3
	mov R12,R16
	mov R10,R12
	.dbline 1652
;  if ((i & PCM_MASK) == 0)
	sbrc R16,6
	rjmp L366
X205:
	.dbline 1653
;  	status |= 0x04;					// signal is not PCM audio
	ori R20,4
	xjmp L367
L366:
	.dbline 1655
;  else
;  	status &= ~0x04;				// signal is PCM audio
	andi R20,251
L367:
	.dbline 1657
; 	
;  i = CS8416_read4(0x0B);	   		// read the pcm bit
	ldi R16,11
	xcall _CS8416_read4
	mov R12,R16
	mov R10,R12
	.dbline 1658
;  if ((i & PCM_MASK) == 0)
	sbrc R16,6
	rjmp L368
X206:
	.dbline 1659
;   	status |= 0x08;					// signal is not PCM audio
	ori R20,8
	xjmp L369
L368:
	.dbline 1661
;  else
;  	status &= ~0x08;				// signal is PCM audio
	andi R20,247
L369:
	.dbline 1669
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
L361:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r status 20 c
	.dbsym r i 10 c
	.dbend
	.dbfunc e init_DOLBY_CAT552 _init_DOLBY_CAT552 fV
	.even
_init_DOLBY_CAT552::
	.dbline -1
	.dbline 1674
; }
; 
; /*****************************************************************/
; void init_DOLBY_CAT552(void)
; {
	.dbline -2
L370:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e altera_init _altera_init fV
	.even
_altera_init::
	.dbline -1
	.dbline 1700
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
	.dbline 1701
;  PORTB |= 0x80;		  //ALTERA RESET
	sbi 0x18,7
	.dbline -2
L371:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e ALTERA_IN_NORMAL_OPERATION _ALTERA_IN_NORMAL_OPERATION fV
	.even
_ALTERA_IN_NORMAL_OPERATION::
	.dbline -1
	.dbline 1705
; }
; /*********************************************************************/
; void ALTERA_IN_NORMAL_OPERATION(void)
; {
	.dbline 1706
;  PORTB &= ~0x80;		  //ALTERA NOT IN CONFIG MODE (ALTERA_RESET = 0)
	cbi 0x18,7
	.dbline -2
L372:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e ALTERA_IN_RESET _ALTERA_IN_RESET fV
	.even
_ALTERA_IN_RESET::
	.dbline -1
	.dbline 1709
;  }
; void ALTERA_IN_RESET(void)
; {
	.dbline 1710
;  PORTB |= 0x80;		  	  //ALTERA IN CONFIG MODE (ALTERA_RESET = 1)
	sbi 0x18,7
	.dbline -2
L373:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e CD_DETECTED_ALTERA_IN_NORMAL_OPERATION _CD_DETECTED_ALTERA_IN_NORMAL_OPERATION fV
	.even
_CD_DETECTED_ALTERA_IN_NORMAL_OPERATION::
	.dbline -1
	.dbline 1713
; }
; void CD_DETECTED_ALTERA_IN_NORMAL_OPERATION(void)
; {
	.dbline 1714
;  PORTB |= 0x20;			  //ALTERA10 SWITCH CONTROLLED (ALTERA10 = 1)
	sbi 0x18,5
	.dbline -2
L374:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e CD_NOT_DETECTED_ALTERA_IN_RESET _CD_NOT_DETECTED_ALTERA_IN_RESET fV
	.even
_CD_NOT_DETECTED_ALTERA_IN_RESET::
	.dbline -1
	.dbline 1717
; }
; void CD_NOT_DETECTED_ALTERA_IN_RESET(void)
; {
	.dbline 1718
;  PORTB &= ~0x20;		  //ALTERA10 SWITCH CONTROLLED (ALTERA10 = 0)
	cbi 0x18,5
	.dbline -2
L375:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e RESET_VECTOR_init _RESET_VECTOR_init fV
	.even
_RESET_VECTOR_init::
	.dbline -1
	.dbline 1721
; }
; void RESET_VECTOR_init(void)
; {
	.dbline 1722
;  PORTC = PORTC & RESET_MASK;		// SET RESET VECTORS TO 0
	in R24,0x15
	andi R24,240
	out 0x15,R24
	.dbline -2
L376:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e CONFIGURE_ALTERA _CONFIGURE_ALTERA fV
	.even
_CONFIGURE_ALTERA::
	.dbline -1
	.dbline 1752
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
	.dbline 1753
;  ALTERA_IN_RESET();
	xcall _ALTERA_IN_RESET
	.dbline 1754
;  CD_NOT_DETECTED_ALTERA_IN_RESET();
	xcall _CD_NOT_DETECTED_ALTERA_IN_RESET
	.dbline 1756
;  //RESET_VECTOR_init();
;  wait_ms(100);
	ldi R16,100
	ldi R17,0
	xcall _wait_ms
	.dbline 1757
;  wait_ms(100);
	ldi R16,100
	ldi R17,0
	xcall _wait_ms
	.dbline 1758
;  ALTERA_IN_NORMAL_OPERATION();
	xcall _ALTERA_IN_NORMAL_OPERATION
	.dbline -2
L377:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e ALIGNMENT_CHECK _ALIGNMENT_CHECK fc
;              i -> R16
	.even
_ALIGNMENT_CHECK::
	.dbline -1
	.dbline 1766
; }
; /*********************************************************************/
; // data = the current status of the REGISTER that contains the ALIGNMENT DATA
; // returns the 1 if data is correct, 0 if incorrect
; // e.g. ERROR=ALIGNMENT_CHECK();
; 
; unsigned char ALIGNMENT_CHECK(void)
; {
	.dbline 1767
;  unsigned char i = 1;
	ldi R16,1
	.dbline 1769
;  
;  if ((ALTERA_BUFFER_in[0] == ALIGNED_DATA0) && (ALTERA_BUFFER_in[1] == ALIGNED_DATA1) && (ALTERA_BUFFER_in[2] == ALIGNED_DATA2) && (ALTERA_BUFFER_in[3] == ALIGNED_DATA3)){
	lds R24,_ALTERA_BUFFER_in
	cpi R24,86
	brne L379
X207:
	lds R24,_ALTERA_BUFFER_in+1
	cpi R24,50
	brne L379
X208:
	lds R24,_ALTERA_BUFFER_in+2
	cpi R24,48
	brne L379
X209:
	lds R24,_ALTERA_BUFFER_in+3
	cpi R24,49
	brne L379
X210:
	.dbline 1769
	.dbline 1770
;  	i = 1;
	.dbline 1771
; 	error_checker = 0;
	clr R2
	sts _error_checker,R2
	.dbline 1772
; 	} 	 				 
	xjmp L380
L379:
	.dbline 1773
;  else if (error_checker != ERROR_COUNTER)
	lds R24,_error_checker
	cpi R24,200
	breq L384
X211:
	.dbline 1774
;  	error_checker++;
	subi R24,255    ; addi 1
	sts _error_checker,R24
	xjmp L385
L384:
	.dbline 1776
;  else
;  	i = 0;					 // an error has occurred
	clr R16
L385:
L380:
	.dbline 1778
; 	
;  return i;
	.dbline -2
L378:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.dbfunc e LOAD_ALTERA _LOAD_ALTERA fV
;           even -> R18
;          index -> R16
	.even
_LOAD_ALTERA::
	.dbline -1
	.dbline 1782
; }
; /*****************************************************************/
; void LOAD_ALTERA(void)
; {
	.dbline 1783
;  unsigned char index=0;
	clr R16
	.dbline 1784
;  unsigned char even=YES;
	ldi R18,1
	xjmp L388
L387:
	.dbline 1786
;  
;  while (index < ALTERA_BUFFER){
	.dbline 1787
;  	if (even == YES){
	cpi R18,1
	brne L390
X212:
	.dbline 1787
	.dbline 1788
; 	   ALTERA_BUFFER_out[index] = 0x81;
	ldi R24,<_ALTERA_BUFFER_out
	ldi R25,>_ALTERA_BUFFER_out
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,129
	std z+0,R24
	.dbline 1789
; 	   even = NO;
	clr R18
	.dbline 1790
; 	   index++;
	inc R16
	.dbline 1791
; 	   }
	xjmp L391
L390:
	.dbline 1792
; 	else{
	.dbline 1793
; 	   ALTERA_BUFFER_out[index] = 0x7E;
	ldi R24,<_ALTERA_BUFFER_out
	ldi R25,>_ALTERA_BUFFER_out
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,126
	std z+0,R24
	.dbline 1794
; 	   even = YES;
	ldi R18,1
	.dbline 1795
; 	   index++;
	inc R16
	.dbline 1796
; 	   }
L391:
	.dbline 1797
; 	 }
L388:
	.dbline 1786
	cpi R16,80
	brlo L387
X213:
	.dbline -2
L386:
	.dbline 0 ; func end
	ret
	.dbsym r even 18 c
	.dbsym r index 16 c
	.dbend
	.dbfunc e ALTERA_SORT _ALTERA_SORT fV
	.even
_ALTERA_SORT::
	.dbline -1
	.dbline 1801
; }
; /*****************************************************************/
; void ALTERA_SORT(void)
; {
	.dbline 1803
;  // 32 BITS (REG 1)	  		RESERVED
;  ALTERA_BUFFER_out[0] = 0;
	clr R2
	sts _ALTERA_BUFFER_out,R2
	.dbline 1804
;  ALTERA_BUFFER_out[1] = 0;
	sts _ALTERA_BUFFER_out+1,R2
	.dbline 1805
;  ALTERA_BUFFER_out[2] = 0;
	sts _ALTERA_BUFFER_out+2,R2
	.dbline 1806
;  ALTERA_BUFFER_out[3] = mode_select;
	lds R2,_mode_select
	sts _ALTERA_BUFFER_out+3,R2
	.dbline 1809
;  
;  // 32 BITS (REG 2)	  	  	RESERVED
;  ALTERA_BUFFER_out[4] = 0;
	clr R2
	sts _ALTERA_BUFFER_out+4,R2
	.dbline 1810
;  ALTERA_BUFFER_out[5] = 0;
	sts _ALTERA_BUFFER_out+5,R2
	.dbline 1811
;  ALTERA_BUFFER_out[6] = 0;
	sts _ALTERA_BUFFER_out+6,R2
	.dbline 1812
;  ALTERA_BUFFER_out[7] = multi_mode_active;
	lds R2,_multi_mode_active
	sts _ALTERA_BUFFER_out+7,R2
	.dbline 1815
;  
;  // 32 BITS (REG 3)	  		RESERVED
;  ALTERA_BUFFER_out[8] = 0;
	clr R2
	sts _ALTERA_BUFFER_out+8,R2
	.dbline 1816
;  ALTERA_BUFFER_out[9] = 0;
	sts _ALTERA_BUFFER_out+9,R2
	.dbline 1817
;  ALTERA_BUFFER_out[10] = 0;
	sts _ALTERA_BUFFER_out+10,R2
	.dbline 1818
;  ALTERA_BUFFER_out[11] = multi_mode;
	lds R2,_multi_mode
	sts _ALTERA_BUFFER_out+11,R2
	.dbline 1821
;  
;  // 32 BITS (REG 4)	  	  	RESERVED
;  ALTERA_BUFFER_out[12] = 0;
	clr R2
	sts _ALTERA_BUFFER_out+12,R2
	.dbline 1822
;  ALTERA_BUFFER_out[13] = 0;
	sts _ALTERA_BUFFER_out+13,R2
	.dbline 1823
;  ALTERA_BUFFER_out[14] = 0;
	sts _ALTERA_BUFFER_out+14,R2
	.dbline 1824
;  ALTERA_BUFFER_out[15] = 0;
	sts _ALTERA_BUFFER_out+15,R2
	.dbline 1827
;  
;  // 32 BITS (REG 5)	  		RESERVED
;  ALTERA_BUFFER_out[16] = 0;
	sts _ALTERA_BUFFER_out+16,R2
	.dbline 1828
;  ALTERA_BUFFER_out[17] = 0;
	sts _ALTERA_BUFFER_out+17,R2
	.dbline 1829
;  ALTERA_BUFFER_out[18] = 0;
	sts _ALTERA_BUFFER_out+18,R2
	.dbline 1830
;  ALTERA_BUFFER_out[19] = 0;
	sts _ALTERA_BUFFER_out+19,R2
	.dbline 1833
;  
;  // 32 BITS (REG 6)	  	  	RESERVED
;  ALTERA_BUFFER_out[20] = 0;
	sts _ALTERA_BUFFER_out+20,R2
	.dbline 1834
;  ALTERA_BUFFER_out[21] = 0;
	sts _ALTERA_BUFFER_out+21,R2
	.dbline 1835
;  ALTERA_BUFFER_out[22] = 0;
	sts _ALTERA_BUFFER_out+22,R2
	.dbline 1836
;  ALTERA_BUFFER_out[23] = 0;
	sts _ALTERA_BUFFER_out+23,R2
	.dbline 1839
;  
;  // 32 BITS (REG 7)	  		RESERVED
;  ALTERA_BUFFER_out[24] = 0;
	sts _ALTERA_BUFFER_out+24,R2
	.dbline 1840
;  ALTERA_BUFFER_out[25] = 0;
	sts _ALTERA_BUFFER_out+25,R2
	.dbline 1841
;  ALTERA_BUFFER_out[26] = 0;
	sts _ALTERA_BUFFER_out+26,R2
	.dbline 1842
;  ALTERA_BUFFER_out[27] = 0;
	sts _ALTERA_BUFFER_out+27,R2
	.dbline 1845
;  
;  // 32 BITS (REG 8)	  	  	RESERVED
;  ALTERA_BUFFER_out[28] = 0;
	sts _ALTERA_BUFFER_out+28,R2
	.dbline 1846
;  ALTERA_BUFFER_out[29] = 0;
	sts _ALTERA_BUFFER_out+29,R2
	.dbline 1847
;  ALTERA_BUFFER_out[30] = 0;
	sts _ALTERA_BUFFER_out+30,R2
	.dbline 1848
;  ALTERA_BUFFER_out[31] = 0;
	sts _ALTERA_BUFFER_out+31,R2
	.dbline 1851
;  
;  // 32 BITS (REG 9)	  		RESERVED
;  ALTERA_BUFFER_out[32] = 0;
	sts _ALTERA_BUFFER_out+32,R2
	.dbline 1852
;  ALTERA_BUFFER_out[33] = 0;
	sts _ALTERA_BUFFER_out+33,R2
	.dbline 1853
;  ALTERA_BUFFER_out[34] = 0;
	sts _ALTERA_BUFFER_out+34,R2
	.dbline 1854
;  ALTERA_BUFFER_out[35] = 0;
	sts _ALTERA_BUFFER_out+35,R2
	.dbline 1857
;  
;  // 32 BITS (REG 10)	  	RESERVED
;  ALTERA_BUFFER_out[36] = 0;
	sts _ALTERA_BUFFER_out+36,R2
	.dbline 1858
;  ALTERA_BUFFER_out[37] = 0;
	sts _ALTERA_BUFFER_out+37,R2
	.dbline 1859
;  ALTERA_BUFFER_out[38] = 0;
	sts _ALTERA_BUFFER_out+38,R2
	.dbline 1860
;  ALTERA_BUFFER_out[39] = 0;
	sts _ALTERA_BUFFER_out+39,R2
	.dbline 1863
;  
;  // 32 BITS (REG 11)	  	OUTPUT MIX
;  ALTERA_BUFFER_out[40] = output1;	// OUT 1 GAIN
	lds R2,_output1
	sts _ALTERA_BUFFER_out+40,R2
	.dbline 1864
;  ALTERA_BUFFER_out[41] = output2;	// OUT 2 GAIN
	lds R2,_output2
	sts _ALTERA_BUFFER_out+41,R2
	.dbline 1865
;  ALTERA_BUFFER_out[42] = output3;	// OUT 3 GAIN
	lds R2,_output3
	sts _ALTERA_BUFFER_out+42,R2
	.dbline 1866
;  ALTERA_BUFFER_out[43] = output4;	// OUT 4 GAIN
	lds R2,_output4
	sts _ALTERA_BUFFER_out+43,R2
	.dbline 1869
;  
;  // 32 BITS (REG 12)	   	LEFT SPEAKER MONITOR OUTPUT
;  ALTERA_BUFFER_out[44] = volume1L;	// CH 1 MIX GAIN
	lds R2,_volume1L
	sts _ALTERA_BUFFER_out+44,R2
	.dbline 1870
;  ALTERA_BUFFER_out[45] = volume2L;  // CH 2 MIX GAIN
	lds R2,_volume2L
	sts _ALTERA_BUFFER_out+45,R2
	.dbline 1871
;  ALTERA_BUFFER_out[46] = volume3L;  // CH 3 MIX GAIN
	lds R2,_volume3L
	sts _ALTERA_BUFFER_out+46,R2
	.dbline 1872
;  ALTERA_BUFFER_out[47] = volume4L;  // CH 4 MIX GAIN
	lds R2,_volume4L
	sts _ALTERA_BUFFER_out+47,R2
	.dbline 1875
;  
;  // 32 BITS (REG 13)	   	LEFT SPEAKER MONITOR OUTPUT
;  ALTERA_BUFFER_out[48] = volume5L;	// CH 5 MIX GAIN
	lds R2,_volume5L
	sts _ALTERA_BUFFER_out+48,R2
	.dbline 1876
;  ALTERA_BUFFER_out[49] = volume6L;  // CH 6 MIX GAIN
	lds R2,_volume6L
	sts _ALTERA_BUFFER_out+49,R2
	.dbline 1877
;  ALTERA_BUFFER_out[50] = volume7L;  // CH 7 MIX GAIN
	lds R2,_volume7L
	sts _ALTERA_BUFFER_out+50,R2
	.dbline 1878
;  ALTERA_BUFFER_out[51] = volume8L;  // CH 8 MIX GAIN
	lds R2,_volume8L
	sts _ALTERA_BUFFER_out+51,R2
	.dbline 1881
;  
;  // 32 BITS (REG 14)	   	LEFT SPEAKER MONITOR OUTPUT
;  ALTERA_BUFFER_out[52] = volume9L;	// CH 9 MIX GAIN
	lds R2,_volume9L
	sts _ALTERA_BUFFER_out+52,R2
	.dbline 1882
;  ALTERA_BUFFER_out[53] = volume10L; // CH 10 MIX GAIN
	lds R2,_volume10L
	sts _ALTERA_BUFFER_out+53,R2
	.dbline 1883
;  ALTERA_BUFFER_out[54] = VoiceoverEnable; // VOICE OVER GAIN
	lds R2,_VoiceoverEnable
	sts _ALTERA_BUFFER_out+54,R2
	.dbline 1884
;  ALTERA_BUFFER_out[55] = DimEnable; // MAIN PROGRAM DIM GAIN
	lds R2,_DimEnable
	sts _ALTERA_BUFFER_out+55,R2
	.dbline 1887
;  
;  // 32 BITS (REG 15)	   	RIGHT SPEAKER MONITOR OUTPUT
;  ALTERA_BUFFER_out[56] = volume1R;  // CH 1 MIX GAIN
	lds R2,_volume1R
	sts _ALTERA_BUFFER_out+56,R2
	.dbline 1888
;  ALTERA_BUFFER_out[57] = volume2R;	// CH 2 MIX GAIN
	lds R2,_volume2R
	sts _ALTERA_BUFFER_out+57,R2
	.dbline 1889
;  ALTERA_BUFFER_out[58] = volume3R;  // CH 3 MIX GAIN
	lds R2,_volume3R
	sts _ALTERA_BUFFER_out+58,R2
	.dbline 1890
;  ALTERA_BUFFER_out[59] = volume4R;  // CH 4 MIX GAIN
	lds R2,_volume4R
	sts _ALTERA_BUFFER_out+59,R2
	.dbline 1893
;  
;  // 32 BITS (REG 16)	   	RIGHT SPEAKER MONITOR OUTPUT
;  ALTERA_BUFFER_out[60] = volume5R;  // CH 5 MIX GAIN
	lds R2,_volume5R
	sts _ALTERA_BUFFER_out+60,R2
	.dbline 1894
;  ALTERA_BUFFER_out[61] = volume6R;  // CH 6 MIX GAIN
	lds R2,_volume6R
	sts _ALTERA_BUFFER_out+61,R2
	.dbline 1895
;  ALTERA_BUFFER_out[62] = volume7R;  // CH 7 MIX GAIN
	lds R2,_volume7R
	sts _ALTERA_BUFFER_out+62,R2
	.dbline 1896
;  ALTERA_BUFFER_out[63] = volume8R;  // CH 8 MIX GAIN
	lds R2,_volume8R
	sts _ALTERA_BUFFER_out+63,R2
	.dbline 1899
;   
;  // 32 BITS (REG 17)	   	RIGHT SPEAKER MONITOR OUTPUT
;  ALTERA_BUFFER_out[64] = volume9R;  // CH 9 MIX GAIN
	lds R2,_volume9R
	sts _ALTERA_BUFFER_out+64,R2
	.dbline 1900
;  ALTERA_BUFFER_out[65] = volume10R; // CH 10 MIX GAIN
	lds R2,_volume10R
	sts _ALTERA_BUFFER_out+65,R2
	.dbline 1901
;  ALTERA_BUFFER_out[66] = 0; // CH X MIX GAIN
	clr R2
	sts _ALTERA_BUFFER_out+66,R2
	.dbline 1902
;  ALTERA_BUFFER_out[67] = mode2volume; // MODE 2 VOLUME LEVEL
	lds R2,_mode2volume
	sts _ALTERA_BUFFER_out+67,R2
	.dbline 1905
;  
;  // 32 BITS (REG 18)   	 	RESERVED
;  if (input_type == ANALOG)
	lds R24,_input_type
	cpi R24,3
	brne L460
X214:
	.dbline 1906
;  	ALTERA_BUFFER_out[68] = ANALOG_CALIBRATION; 
	ldi R24,7
	sts _ALTERA_BUFFER_out+68,R24
	xjmp L461
L460:
	.dbline 1908
;  else
;  	 ALTERA_BUFFER_out[68] = calibration_data; 
	lds R2,_calibration_data
	sts _ALTERA_BUFFER_out+68,R2
L461:
	.dbline 1909
;  ALTERA_BUFFER_out[69] = 0;	
	clr R2
	sts _ALTERA_BUFFER_out+69,R2
	.dbline 1910
;  ALTERA_BUFFER_out[70] = 0; 
	sts _ALTERA_BUFFER_out+70,R2
	.dbline 1911
;  ALTERA_BUFFER_out[71] = output4_settings; 
	lds R2,_output4_settings
	sts _ALTERA_BUFFER_out+71,R2
	.dbline 1917
;  
;  // 32 BITS (REG 19)   	 	ROUTING CONTROL 2
;  // [73] bit 4-2 analog-sdi input to 8416-4, bit 1-0 analog-sdi input to 8416-3 MSB
;  // [74] bit 7 LSB analog-sdi to 8416-3, bit 6-4 analog-sdi input to 8416-2, bit 3-1 analog-sdi input to 8416-1, bit 0 mode6 aes or analog input flag
;  // [75] bit 7-5 dialnorm settings (111 disable, 001 enable), bit 4 mute flag, bit 3 mode4 flag, bit 2 non-input 4 flag for mode 4, bit 1-0 solo selection
;  ALTERA_BUFFER_out[72] = (output4_settings << 7) | ((mode_select & BIT0) << 6); // RESERVED
	lds R24,_mode_select
	andi R24,1
	lsl R24
	lsl R24
	lsl R24
	lsl R24
	lsl R24
	lsl R24
	lsl R2
	lsl R2
	lsl R2
	lsl R2
	lsl R2
	lsl R2
	lsl R2
	or R2,R24
	sts _ALTERA_BUFFER_out+72,R2
	.dbline 1918
;  ALTERA_BUFFER_out[73] = (analog_sdi_4 << 2) | (analog_sdi_3_MSB);
	lds R2,_analog_sdi_3_MSB
	lds R3,_analog_sdi_4
	lsl R3
	lsl R3
	or R3,R2
	sts _ALTERA_BUFFER_out+73,R3
	.dbline 1919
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
	.dbline 1920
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
	.dbline 1927
;  
;   // 32 BITS (REG 20)   	ROUTING CONTROL 1
;  // [76] bit 31 monitor out, bit 30 demux 1/2 select, bit 29 demux select, bit 28 monitoring on/off, bit 27 PLE enable, bits 26-24 Reference
;  // [77] bits 23-20 SRC bypass(=1), bits 19-16 CAT552 input(=1 only 1 input can be set)
;  // [78] bit 15 Swap (activated by voiceover), 14-12 Ref, 11-9 AES4, 8 MSB AES3)
;  // [79] bits 7-6 AES3, 5-3 AES2, 2-0 AES1
;  ALTERA_BUFFER_out[76] = monitor_select | demux12select | demuxselect | monitorON | BIT3 | altera_reference_input;		
	lds R2,_demux12select
	lds R24,_monitor_select
	or R24,R2
	lds R2,_demuxselect
	or R24,R2
	lds R2,_monitorON
	or R24,R2
	ori R24,8
	lds R2,_altera_reference_input
	or R24,R2
	sts _ALTERA_BUFFER_out+76,R24
	.dbline 1928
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
	.dbline 1929
;  ALTERA_BUFFER_out[78] = swap | 0x40 | altera_aes4_input | altera_aes3_input_MSB;		
	lds R2,_altera_aes4_input
	lds R24,_swap
	ori R24,64
	or R24,R2
	lds R2,_altera_aes3_input_MSB
	or R24,R2
	sts _ALTERA_BUFFER_out+78,R24
	.dbline 1930
;  ALTERA_BUFFER_out[79] = altera_aes3_input_LSB | altera_aes2_input | altera_aes1_input; 		
	lds R2,_altera_aes2_input
	lds R3,_altera_aes3_input_LSB
	or R3,R2
	lds R2,_altera_aes1_input
	or R3,R2
	sts _ALTERA_BUFFER_out+79,R3
	.dbline -2
L392:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e ALTERA_TRANSLATE_UART0 _ALTERA_TRANSLATE_UART0 fV
	.even
_ALTERA_TRANSLATE_UART0::
	st -y,R20
	.dbline -1
	.dbline 1935
; 
; }
; /*****************************************************************/
; void ALTERA_TRANSLATE_UART0(void)
; {
	.dbline 1937
;  // volume adjustments for monitoring MODE1
;  mode_select = mode;
	lds R2,_mode
	sts _mode_select,R2
	.dbline 1939
; 
;  mode4_flag = NO;
	clr R2
	sts _mode4_flag,R2
	.dbline 1940
;  mode6_aes_or_analog_input_flag = NO;
	sts _mode6_aes_or_analog_input_flag,R2
	.dbline 1941
;  analog_sdi_4 = 3;
	ldi R24,3
	sts _analog_sdi_4,R24
	.dbline 1942
;  analog_sdi_3_MSB = 1;
	ldi R24,1
	sts _analog_sdi_3_MSB,R24
	.dbline 1943
;  analog_sdi_3_LSB = 0;
	sts _analog_sdi_3_LSB,R2
	.dbline 1944
;  analog_sdi_2 = 1;
	sts _analog_sdi_2,R24
	.dbline 1945
;  analog_sdi_1 = 0;
	sts _analog_sdi_1,R2
	.dbline 1947
;     
;  if (mode == MODE2){
	lds R24,_mode
	cpi R24,2
	breq X326
	xjmp L476
X326:
X215:
	.dbline 1947
	.dbline 1948
;  	mode2volume = volume_level;
	lds R2,_volume_level
	sts _mode2volume,R2
	.dbline 1950
; 	
; 	if (audio_monitor == 0){
	lds R2,_audio_monitor
	tst R2
	breq X327
	xjmp L478
X327:
X216:
	.dbline 1950
	.dbline 1951
;  	  if (input == NO1){
	lds R24,_input
	cpi R24,49
	brne L480
X217:
	.dbline 1951
	.dbline 1952
; 	  	 volume1L = FIXED_OUTPUT_GAIN;
	ldi R24,61
	sts _volume1L,R24
	.dbline 1953
; 	  	 volume2L = 0;
	clr R2
	sts _volume2L,R2
	.dbline 1954
; 	  	 volume3L = 0;
	sts _volume3L,R2
	.dbline 1955
; 	  	 volume4L = 0;
	sts _volume4L,R2
	.dbline 1956
; 	  	 volume5L = 0;
	sts _volume5L,R2
	.dbline 1957
; 	  	 volume6L = 0;
	sts _volume6L,R2
	.dbline 1958
; 	  	 volume7L = 0;
	sts _volume7L,R2
	.dbline 1959
; 	  	 volume8L = 0;
	sts _volume8L,R2
	.dbline 1960
; 	  	 volume9L = 0;
	sts _volume9L,R2
	.dbline 1961
; 	  	 volume10L = 0;
	sts _volume10L,R2
	.dbline 1963
; 	
; 	  	 volume1R = 0;
	sts _volume1R,R2
	.dbline 1964
; 	  	 volume2R = FIXED_OUTPUT_GAIN;
	sts _volume2R,R24
	.dbline 1965
; 	  	 volume3R = 0;
	sts _volume3R,R2
	.dbline 1966
; 	  	 volume4R = 0;
	sts _volume4R,R2
	.dbline 1967
; 	  	 volume5R = 0;
	sts _volume5R,R2
	.dbline 1968
; 	  	 volume6R = 0;
	sts _volume6R,R2
	.dbline 1969
; 	  	 volume7R = 0;
	sts _volume7R,R2
	.dbline 1970
; 	  	 volume8R = 0;
	sts _volume8R,R2
	.dbline 1971
; 	  	 volume9R = 0;
	sts _volume9R,R2
	.dbline 1972
; 	  	 volume10R = 0;
	sts _volume10R,R2
	.dbline 1973
; 	  	 }
	xjmp L477
L480:
	.dbline 1974
; 	   else if (input == NO2){
	lds R24,_input
	cpi R24,50
	brne L482
X218:
	.dbline 1974
	.dbline 1975
; 	  	 volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 1976
; 	  	 volume2L = 0;
	sts _volume2L,R2
	.dbline 1977
; 	  	 volume3L = FIXED_OUTPUT_GAIN;
	ldi R24,61
	sts _volume3L,R24
	.dbline 1978
; 	  	 volume4L = 0;
	sts _volume4L,R2
	.dbline 1979
; 	  	 volume5L = 0;
	sts _volume5L,R2
	.dbline 1980
; 	  	 volume6L = 0;
	sts _volume6L,R2
	.dbline 1981
; 	  	 volume7L = 0;
	sts _volume7L,R2
	.dbline 1982
; 	  	 volume8L = 0;
	sts _volume8L,R2
	.dbline 1983
; 	  	 volume9L = 0;
	sts _volume9L,R2
	.dbline 1984
; 	  	 volume10L = 0;
	sts _volume10L,R2
	.dbline 1986
; 	
; 	  	 volume1R = 0;
	sts _volume1R,R2
	.dbline 1987
; 	  	 volume2R = 0;
	sts _volume2R,R2
	.dbline 1988
; 	  	 volume3R = 0;
	sts _volume3R,R2
	.dbline 1989
; 	  	 volume4R = FIXED_OUTPUT_GAIN;
	sts _volume4R,R24
	.dbline 1990
; 	  	 volume5R = 0;
	sts _volume5R,R2
	.dbline 1991
; 	  	 volume6R = 0;
	sts _volume6R,R2
	.dbline 1992
; 	  	 volume7R = 0;
	sts _volume7R,R2
	.dbline 1993
; 	  	 volume8R = 0;
	sts _volume8R,R2
	.dbline 1994
; 	  	 volume9R = 0;
	sts _volume9R,R2
	.dbline 1995
; 	  	 volume10R = 0;
	sts _volume10R,R2
	.dbline 1996
; 	  	 }
	xjmp L477
L482:
	.dbline 1997
; 	  else if (input == NO3){
	lds R24,_input
	cpi R24,51
	brne L484
X219:
	.dbline 1997
	.dbline 1998
; 	  	 volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 1999
; 	  	 volume2L = 0;
	sts _volume2L,R2
	.dbline 2000
; 	  	 volume3L = 0;
	sts _volume3L,R2
	.dbline 2001
; 	  	 volume4L = 0;
	sts _volume4L,R2
	.dbline 2002
; 	  	 volume5L = FIXED_OUTPUT_GAIN;
	ldi R24,61
	sts _volume5L,R24
	.dbline 2003
; 	  	 volume6L = 0;
	sts _volume6L,R2
	.dbline 2004
; 	  	 volume7L = 0;
	sts _volume7L,R2
	.dbline 2005
; 	  	 volume8L = 0;
	sts _volume8L,R2
	.dbline 2006
; 	  	 volume9L = 0;
	sts _volume9L,R2
	.dbline 2007
; 	  	 volume10L = 0;
	sts _volume10L,R2
	.dbline 2009
; 	
; 	  	 volume1R = 0;
	sts _volume1R,R2
	.dbline 2010
; 	  	 volume2R = 0;
	sts _volume2R,R2
	.dbline 2011
; 	  	 volume3R = 0;
	sts _volume3R,R2
	.dbline 2012
; 	  	 volume4R = 0;
	sts _volume4R,R2
	.dbline 2013
; 	  	 volume5R = 0;
	sts _volume5R,R2
	.dbline 2014
; 	  	 volume6R = FIXED_OUTPUT_GAIN;
	sts _volume6R,R24
	.dbline 2015
; 	  	 volume7R = 0;
	sts _volume7R,R2
	.dbline 2016
; 	  	 volume8R = 0;
	sts _volume8R,R2
	.dbline 2017
; 	  	 volume9R = 0;
	sts _volume9R,R2
	.dbline 2018
; 	  	 volume10R = 0;
	sts _volume10R,R2
	.dbline 2019
; 	  	 }
	xjmp L477
L484:
	.dbline 2020
; 	  else if (input == NO4){
	lds R24,_input
	cpi R24,52
	breq X328
	xjmp L477
X328:
X220:
	.dbline 2020
	.dbline 2021
; 	  	 volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 2022
; 	  	 volume2L = 0;
	sts _volume2L,R2
	.dbline 2023
; 	  	 volume3L = 0;
	sts _volume3L,R2
	.dbline 2024
; 	  	 volume4L = 0;
	sts _volume4L,R2
	.dbline 2025
; 	  	 volume5L = 0;
	sts _volume5L,R2
	.dbline 2026
; 	  	 volume6L = 0;
	sts _volume6L,R2
	.dbline 2027
; 	  	 volume7L = FIXED_OUTPUT_GAIN;
	ldi R24,61
	sts _volume7L,R24
	.dbline 2028
; 	  	 volume8L = 0;
	sts _volume8L,R2
	.dbline 2029
; 	  	 volume9L = 0;
	sts _volume9L,R2
	.dbline 2030
; 	  	 volume10L = 0;
	sts _volume10L,R2
	.dbline 2032
; 	
; 	  	 volume1R = 0;
	sts _volume1R,R2
	.dbline 2033
; 	  	 volume2R = 0;
	sts _volume2R,R2
	.dbline 2034
; 	  	 volume3R = 0;
	sts _volume3R,R2
	.dbline 2035
; 	  	 volume4R = 0;
	sts _volume4R,R2
	.dbline 2036
; 	  	 volume5R = 0;
	sts _volume5R,R2
	.dbline 2037
; 	  	 volume6R = 0;
	sts _volume6R,R2
	.dbline 2038
; 	  	 volume7R = 0;
	sts _volume7R,R2
	.dbline 2039
; 	  	 volume8R = FIXED_OUTPUT_GAIN;
	sts _volume8R,R24
	.dbline 2040
; 	  	 volume9R = 0;
	sts _volume9R,R2
	.dbline 2041
; 	  	 volume10R = 0;
	sts _volume10R,R2
	.dbline 2042
; 	  	 }
	.dbline 2043
; 	 }
	xjmp L477
L478:
	.dbline 2044
; 	else if (audio_monitor == chA){
	lds R24,_audio_monitor
	cpi R24,65
	breq X329
	xjmp L488
X329:
X221:
	.dbline 2044
	.dbline 2045
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 2046
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 2047
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 2048
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 2049
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 2050
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 2051
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 2052
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 2053
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 2054
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 2056
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 2057
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 2058
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 2059
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 2060
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 2061
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 2062
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 2063
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 2064
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 2065
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 2066
; 	   if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L490
X222:
	.dbline 2066
	.dbline 2067
; 		 	volume1L = FIXED_OUTPUT_GAIN;
	ldi R24,61
	sts _volume1L,R24
	.dbline 2068
; 	   	 	volume1R = FIXED_OUTPUT_GAIN;
	sts _volume1R,R24
	.dbline 2069
; 		 	}
	xjmp L477
L490:
	.dbline 2070
; 	   else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	breq X330
	xjmp L477
X330:
X223:
	.dbline 2070
	.dbline 2071
; 		 	volume2L = FIXED_OUTPUT_GAIN;
	ldi R24,61
	sts _volume2L,R24
	.dbline 2072
; 	   	 	volume2R = FIXED_OUTPUT_GAIN;
	sts _volume2R,R24
	.dbline 2073
; 		 	}
	.dbline 2074
; 	   }
	xjmp L477
L488:
	.dbline 2075
; 	 else if (audio_monitor == chB){
	lds R24,_audio_monitor
	cpi R24,66
	breq X331
	xjmp L494
X331:
X224:
	.dbline 2075
	.dbline 2076
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 2077
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 2078
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 2079
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 2080
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 2081
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 2082
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 2083
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 2084
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 2085
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 2087
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 2088
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 2089
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 2090
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 2091
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 2092
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 2093
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 2094
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 2095
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 2096
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 2097
; 	   if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L496
X225:
	.dbline 2097
	.dbline 2098
; 		 	volume3L = FIXED_OUTPUT_GAIN;
	ldi R24,61
	sts _volume3L,R24
	.dbline 2099
; 	   	 	volume3R = FIXED_OUTPUT_GAIN;
	sts _volume3R,R24
	.dbline 2100
; 		 	}
	xjmp L477
L496:
	.dbline 2101
; 	   else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	breq X332
	xjmp L477
X332:
X226:
	.dbline 2101
	.dbline 2102
; 		 	volume4L = FIXED_OUTPUT_GAIN;
	ldi R24,61
	sts _volume4L,R24
	.dbline 2103
; 	   	 	volume4R = FIXED_OUTPUT_GAIN;
	sts _volume4R,R24
	.dbline 2104
; 		 	}
	.dbline 2105
; 		}
	xjmp L477
L494:
	.dbline 2107
; 	    
;   	else if (audio_monitor == chC){
	lds R24,_audio_monitor
	cpi R24,67
	breq X333
	xjmp L500
X333:
X227:
	.dbline 2107
	.dbline 2108
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 2109
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 2110
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 2111
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 2112
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 2113
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 2114
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 2115
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 2116
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 2117
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 2119
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 2120
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 2121
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 2122
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 2123
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 2124
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 2125
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 2126
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 2127
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 2128
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 2129
; 	   if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L502
X228:
	.dbline 2129
	.dbline 2130
; 		 	volume5L = FIXED_OUTPUT_GAIN;
	ldi R24,61
	sts _volume5L,R24
	.dbline 2131
; 	   	 	volume5R = FIXED_OUTPUT_GAIN;
	sts _volume5R,R24
	.dbline 2132
; 		 	}
	xjmp L477
L502:
	.dbline 2133
; 	   else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	breq X334
	xjmp L477
X334:
X229:
	.dbline 2133
	.dbline 2134
; 		 	volume6L = FIXED_OUTPUT_GAIN;
	ldi R24,61
	sts _volume6L,R24
	.dbline 2135
; 	   	 	volume6R = FIXED_OUTPUT_GAIN;
	sts _volume6R,R24
	.dbline 2136
; 		 	}
	.dbline 2137
; 		}
	xjmp L477
L500:
	.dbline 2138
; 	else if (audio_monitor == chD){
	lds R24,_audio_monitor
	cpi R24,68
	breq X335
	xjmp L477
X335:
X230:
	.dbline 2138
	.dbline 2139
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 2140
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 2141
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 2142
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 2143
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 2144
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 2145
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 2146
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 2147
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 2148
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 2150
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 2151
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 2152
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 2153
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 2154
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 2155
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 2156
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 2157
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 2158
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 2159
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 2160
; 	   if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L508
X231:
	.dbline 2160
	.dbline 2161
; 		 	volume7L = FIXED_OUTPUT_GAIN;
	ldi R24,61
	sts _volume7L,R24
	.dbline 2162
; 	   	 	volume7R = FIXED_OUTPUT_GAIN;
	sts _volume7R,R24
	.dbline 2163
; 		 	}
	xjmp L477
L508:
	.dbline 2164
; 	   else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	breq X336
	xjmp L477
X336:
X232:
	.dbline 2164
	.dbline 2165
; 		 	volume8L = FIXED_OUTPUT_GAIN;
	ldi R24,61
	sts _volume8L,R24
	.dbline 2166
; 	   	 	volume8R = FIXED_OUTPUT_GAIN;
	sts _volume8R,R24
	.dbline 2167
; 		 	}
	.dbline 2168
; 	    }
	.dbline 2169
;   }
	xjmp L477
L476:
	.dbline 2171
;    
;  else{
	.dbline 2172
;    mode2volume = volume_level;
	lds R2,_volume_level
	sts _mode2volume,R2
	.dbline 2174
;    
;    if (audio_monitor == 0){		 //LoRo
	lds R2,_audio_monitor
	tst R2
	breq X337
	xjmp L512
X337:
X233:
	.dbline 2174
	.dbline 2176
;  	  
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 2177
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 2178
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 2179
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 2180
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 2181
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 2182
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 2183
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 2184
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 2185
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 2187
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 2188
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 2189
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 2190
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 2191
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 2192
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 2193
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 2194
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 2195
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 2196
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 2198
; 	
; 	   monitor_individual_channels = NO;
	sts _monitor_individual_channels,R2
	.dbline 2199
; 	   if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L514
X234:
	.dbline 2199
	.dbline 2200
; 	   	  volume9L = volume_level;
	lds R2,_volume_level
	sts _volume9L,R2
	.dbline 2201
; 	   	  volume9R = volume_level;
	sts _volume9R,R2
	.dbline 2202
; 	   	  }
	xjmp L513
L514:
	.dbline 2203
; 	   else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L516
X235:
	.dbline 2203
	.dbline 2204
; 	   	  volume10L = volume_level;
	lds R2,_volume_level
	sts _volume10L,R2
	.dbline 2205
; 	   	  volume10R = volume_level;
	sts _volume10R,R2
	.dbline 2206
; 	   	  }
	xjmp L513
L516:
	.dbline 2207
; 	   else{
	.dbline 2208
; 	      volume9L = volume_level;
	lds R2,_volume_level
	sts _volume9L,R2
	.dbline 2209
; 	      volume10R = volume_level;
	sts _volume10R,R2
	.dbline 2210
; 		  }
	.dbline 2211
; 	}
	xjmp L513
L512:
	.dbline 2213
; 	
;   else if (audio_monitor == chA){
	lds R24,_audio_monitor
	cpi R24,65
	breq X338
	xjmp L518
X338:
X236:
	.dbline 2213
	.dbline 2214
;   	if (mode == MODE1)
	lds R24,_mode
	cpi R24,1
	brne L520
X237:
	.dbline 2215
; 	   monitor_individual_channels = YES;  // MONITOR INDIVIDUAL CHANNELS FROM PRESETS 
	ldi R24,1
	sts _monitor_individual_channels,R24
L520:
	.dbline 2218
; 	   							   	 	   // THROUGH MONITOR OUTS. TURN OFF AES OUTS
; 										   
;  	if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L522
X238:
	.dbline 2218
	.dbline 2219
; 	   volume1L = volume_level;
	lds R2,_volume_level
	sts _volume1L,R2
	.dbline 2220
; 	   volume2R = volume_level;
	sts _volume2R,R2
	.dbline 2222
; 
; 	   volume2L = 0;
	clr R2
	sts _volume2L,R2
	.dbline 2223
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 2224
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 2225
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 2226
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 2227
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 2228
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 2229
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 2230
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 2232
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 2233
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 2234
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 2235
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 2236
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 2237
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 2238
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 2239
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 2240
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 2241
; 	   }
	xjmp L519
L522:
	.dbline 2243
; 	
; 	else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X339
	xjmp L524
X339:
X239:
	.dbline 2243
	.dbline 2244
; 	      if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L526
X240:
	.dbline 2244
	.dbline 2245
; 	   	  	 volume1L = volume_level;
	mov R2,R24
	sts _volume1L,R2
	.dbline 2246
; 	   	  	 volume2L = volume_level;
	sts _volume2L,R2
	.dbline 2247
; 		  	 }
	xjmp L527
L526:
	.dbline 2248
; 	   	  else{
	.dbline 2249
; 	   	  	 volume1L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume1L,R24
	.dbline 2250
; 	   	  	 volume2L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume2L,R24
	.dbline 2251
; 		  	 }
L527:
	.dbline 2253
; 	      
; 		  if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L528
X241:
	.dbline 2253
	.dbline 2254
; 	   	  	 volume1R = volume_level;
	mov R2,R24
	sts _volume1R,R2
	.dbline 2255
; 	   	  	 volume2R = volume_level;
	sts _volume2R,R2
	.dbline 2256
; 		  	 }
	xjmp L529
L528:
	.dbline 2258
; 	   
; 	      else{
	.dbline 2259
; 	   	  	 volume1R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume1R,R24
	.dbline 2260
; 	   	  	 volume2R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume2R,R24
	.dbline 2261
; 		  	 }
L529:
	.dbline 2263
; 		  
; 	   volume3L = 0;
	clr R2
	sts _volume3L,R2
	.dbline 2264
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 2265
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 2266
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 2267
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 2268
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 2269
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 2270
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 2272
; 	     
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 2273
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 2274
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 2275
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 2276
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 2277
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 2278
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 2279
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 2280
; 	   }
	xjmp L519
L524:
	.dbline 2282
; 	
; 	else if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L530
X242:
	.dbline 2282
	.dbline 2283
; 	   volume1L = volume_level;
	lds R2,_volume_level
	sts _volume1L,R2
	.dbline 2284
; 	   	 volume1R = volume_level;
	sts _volume1R,R2
	.dbline 2286
; 		 
; 	   volume2L = 0;
	clr R2
	sts _volume2L,R2
	.dbline 2287
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 2288
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 2289
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 2290
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 2291
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 2292
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 2293
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 2294
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 2296
; 	
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 2297
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 2298
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 2299
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 2300
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 2301
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 2302
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 2303
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 2304
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 2305
; 	   }
	xjmp L519
L530:
	.dbline 2306
; 	else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	breq X340
	xjmp L519
X340:
X243:
	.dbline 2306
	.dbline 2307
; 	   volume2L = volume_level;
	lds R2,_volume_level
	sts _volume2L,R2
	.dbline 2308
; 	      volume2R = volume_level;
	sts _volume2R,R2
	.dbline 2310
; 	   
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 2311
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 2312
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 2313
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 2314
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 2315
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 2316
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 2317
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 2318
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 2320
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 2321
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 2322
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 2323
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 2324
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 2325
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 2326
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 2327
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 2328
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 2329
; 	   }
	.dbline 2330
; 	 }
	xjmp L519
L518:
	.dbline 2332
; 	
;   else if (audio_monitor == chB){
	lds R24,_audio_monitor
	cpi R24,66
	breq X341
	xjmp L534
X341:
X244:
	.dbline 2332
	.dbline 2333
;  	if (mode == MODE1)
	lds R24,_mode
	cpi R24,1
	brne L536
X245:
	.dbline 2334
; 	   monitor_individual_channels = YES;  // MONITOR INDIVIDUAL CHANNELS FROM PRESETS 
	ldi R24,1
	sts _monitor_individual_channels,R24
L536:
	.dbline 2337
; 	   							   	 	   // THROUGH MONITOR OUTS. TURN OFF AES OUTS
; 	
; 	if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L538
X246:
	.dbline 2337
	.dbline 2338
; 	     volume3L = volume_level;
	lds R2,_volume_level
	sts _volume3L,R2
	.dbline 2339
; 	     volume4R = volume_level;
	sts _volume4R,R2
	.dbline 2341
; 	    
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 2342
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 2343
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 2344
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 2345
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 2346
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 2347
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 2348
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 2349
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 2351
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 2352
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 2353
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 2354
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 2355
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 2356
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 2357
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 2358
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 2359
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 2360
; 	   }
	xjmp L535
L538:
	.dbline 2361
; 	else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X342
	xjmp L540
X342:
X247:
	.dbline 2361
	.dbline 2362
; 	     if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L542
X248:
	.dbline 2362
	.dbline 2363
; 	   	  volume3L = volume_level;
	mov R2,R24
	sts _volume3L,R2
	.dbline 2364
; 	   	  volume4L = volume_level;
	sts _volume4L,R2
	.dbline 2365
; 		  }
	xjmp L543
L542:
	.dbline 2366
; 	   else{
	.dbline 2367
; 	   	  volume3L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume3L,R24
	.dbline 2368
; 	   	  volume4L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume4L,R24
	.dbline 2369
; 		  }       
L543:
	.dbline 2370
; 	   if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L544
X249:
	.dbline 2370
	.dbline 2371
; 	   	  volume3R = volume_level;
	mov R2,R24
	sts _volume3R,R2
	.dbline 2372
; 	   	  volume4R = volume_level;
	sts _volume4R,R2
	.dbline 2373
; 		  }
	xjmp L545
L544:
	.dbline 2374
; 	   else{
	.dbline 2375
; 	   	  volume3R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume3R,R24
	.dbline 2376
; 	   	  volume4R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume4R,R24
	.dbline 2377
; 		  }
L545:
	.dbline 2379
; 	   
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 2380
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 2381
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 2382
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 2383
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 2384
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 2385
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 2386
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 2388
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 2389
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 2390
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 2391
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 2392
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 2393
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 2394
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 2395
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 2396
; 	   }
	xjmp L535
L540:
	.dbline 2397
; 	else if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L546
X250:
	.dbline 2397
	.dbline 2398
; 	    volume3L = volume_level;
	lds R2,_volume_level
	sts _volume3L,R2
	.dbline 2399
; 	     volume3R = volume_level;
	sts _volume3R,R2
	.dbline 2401
; 	    
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 2402
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 2403
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 2404
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 2405
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 2406
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 2407
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 2408
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 2409
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 2411
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 2412
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 2413
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 2414
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 2415
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 2416
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 2417
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 2418
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 2419
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 2420
; 	   }
	xjmp L535
L546:
	.dbline 2421
; 	else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	breq X343
	xjmp L535
X343:
X251:
	.dbline 2421
	.dbline 2422
; 	     volume4L = volume_level;
	lds R2,_volume_level
	sts _volume4L,R2
	.dbline 2423
; 	      volume4R = volume_level;
	sts _volume4R,R2
	.dbline 2425
; 	     
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 2426
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 2427
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 2428
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 2429
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 2430
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 2431
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 2432
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 2433
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 2435
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 2436
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 2437
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 2438
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 2439
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 2440
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 2441
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 2442
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 2443
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 2444
; 	   }
	.dbline 2445
; 	}
	xjmp L535
L534:
	.dbline 2446
;   else if (audio_monitor == chC){
	lds R24,_audio_monitor
	cpi R24,67
	breq X344
	xjmp L550
X344:
X252:
	.dbline 2446
	.dbline 2447
;  	if (mode == MODE1)
	lds R24,_mode
	cpi R24,1
	brne L552
X253:
	.dbline 2448
; 	   monitor_individual_channels = YES;  // MONITOR INDIVIDUAL CHANNELS FROM PRESETS 
	ldi R24,1
	sts _monitor_individual_channels,R24
L552:
	.dbline 2451
; 	   							   	 	   // THROUGH MONITOR OUTS. TURN OFF AES OUTS
; 	
; 	if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L554
X254:
	.dbline 2451
	.dbline 2452
; 	     volume5L = volume_level;
	lds R2,_volume_level
	sts _volume5L,R2
	.dbline 2453
; 	      volume6R = volume_level;
	sts _volume6R,R2
	.dbline 2455
; 	     
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 2456
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 2457
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 2458
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 2459
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 2460
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 2461
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 2462
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 2463
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 2465
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 2466
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 2467
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 2468
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 2469
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 2470
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 2471
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 2472
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 2473
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 2474
; 	   }
	xjmp L551
L554:
	.dbline 2475
; 	else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X345
	xjmp L556
X345:
X255:
	.dbline 2475
	.dbline 2476
; 	     if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L558
X256:
	.dbline 2476
	.dbline 2477
; 	   	    volume5L = volume_level;
	mov R2,R24
	sts _volume5L,R2
	.dbline 2478
; 	   	  	volume6L = volume_level;
	sts _volume6L,R2
	.dbline 2479
; 		  	}
	xjmp L559
L558:
	.dbline 2480
; 	     else{
	.dbline 2481
; 	   	    volume5L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume5L,R24
	.dbline 2482
; 	   	  	volume6L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume6L,R24
	.dbline 2483
; 		  	}
L559:
	.dbline 2484
; 	     if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L560
X257:
	.dbline 2484
	.dbline 2485
; 	   	    volume5R = volume_level;
	mov R2,R24
	sts _volume5R,R2
	.dbline 2486
; 	   	  	volume6R = volume_level;
	sts _volume6R,R2
	.dbline 2487
; 		  	}
	xjmp L561
L560:
	.dbline 2488
; 	     else{
	.dbline 2489
; 	        volume5R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume5R,R24
	.dbline 2490
; 	   	  	volume6R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume6R,R24
	.dbline 2491
; 		    }
L561:
	.dbline 2493
; 	    
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 2494
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 2495
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 2496
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 2497
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 2498
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 2499
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 2500
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 2502
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 2503
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 2504
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 2505
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 2506
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 2507
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 2508
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 2509
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 2510
; 	   }
	xjmp L551
L556:
	.dbline 2511
; 	else if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L562
X258:
	.dbline 2511
	.dbline 2512
; 	     volume5L = volume_level;
	lds R2,_volume_level
	sts _volume5L,R2
	.dbline 2513
; 	     volume5R = volume_level;
	sts _volume5R,R2
	.dbline 2515
; 	    
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 2516
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 2517
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 2518
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 2519
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 2520
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 2521
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 2522
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 2523
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 2525
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 2526
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 2527
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 2528
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 2529
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 2530
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 2531
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 2532
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 2533
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 2534
; 	   }
	xjmp L551
L562:
	.dbline 2535
; 	else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	breq X346
	xjmp L551
X346:
X259:
	.dbline 2535
	.dbline 2536
; 	    volume6L = volume_level;
	lds R2,_volume_level
	sts _volume6L,R2
	.dbline 2537
; 	     volume6R = volume_level;
	sts _volume6R,R2
	.dbline 2539
; 	   
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 2540
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 2541
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 2542
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 2543
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 2544
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 2545
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 2546
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 2547
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 2549
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 2550
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 2551
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 2552
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 2553
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 2554
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 2555
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 2556
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 2557
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 2558
; 	   }
	.dbline 2559
;     }
	xjmp L551
L550:
	.dbline 2560
;   else if (audio_monitor == chD){
	lds R24,_audio_monitor
	cpi R24,68
	breq X347
	xjmp L566
X347:
X260:
	.dbline 2560
	.dbline 2561
;  	   monitor_individual_channels = YES;  // MONITOR INDIVIDUAL CHANNELS FROM PRESETS 
	ldi R24,1
	sts _monitor_individual_channels,R24
	.dbline 2564
; 	   							   	 	   // THROUGH MONITOR OUTS. TURN OFF AES OUTS
; 	
; 	if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L568
X261:
	.dbline 2564
	.dbline 2565
; 	     volume7L = volume_level;
	lds R2,_volume_level
	sts _volume7L,R2
	.dbline 2566
; 	     volume8R = volume_level;
	sts _volume8R,R2
	.dbline 2568
; 	    
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 2569
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 2570
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 2571
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 2572
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 2573
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 2574
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 2575
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 2576
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 2578
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 2579
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 2580
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 2581
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 2582
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 2583
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 2584
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 2585
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 2586
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 2587
; 	   }
	xjmp L569
L568:
	.dbline 2588
; 	else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X348
	xjmp L570
X348:
X262:
	.dbline 2588
	.dbline 2589
; 	    if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L572
X263:
	.dbline 2589
	.dbline 2590
; 	   	  	 volume7L = volume_level;
	mov R2,R24
	sts _volume7L,R2
	.dbline 2591
; 	   	  	 volume8L = volume_level;
	sts _volume8L,R2
	.dbline 2592
; 		  	 }
	xjmp L573
L572:
	.dbline 2593
; 	      else{
	.dbline 2594
; 	   	     volume7L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume7L,R24
	.dbline 2595
; 	   	  	 volume8L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume8L,R24
	.dbline 2596
; 		  	 }
L573:
	.dbline 2597
; 	      if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L574
X264:
	.dbline 2597
	.dbline 2598
; 	   	     volume7R = volume_level;
	mov R2,R24
	sts _volume7R,R2
	.dbline 2599
; 	   	     volume8R = volume_level;
	sts _volume8R,R2
	.dbline 2600
; 		  	 }
	xjmp L575
L574:
	.dbline 2601
; 	      else{
	.dbline 2602
; 	   	  	 volume7R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume7R,R24
	.dbline 2603
; 	   	  	 volume8R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume8R,R24
	.dbline 2604
; 		  	 }
L575:
	.dbline 2606
; 		
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 2607
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 2608
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 2609
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 2610
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 2611
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 2612
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 2613
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 2615
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 2616
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 2617
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 2618
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 2619
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 2620
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 2621
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 2622
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 2623
; 	   }
	xjmp L571
L570:
	.dbline 2624
; 	else if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L576
X265:
	.dbline 2624
	.dbline 2625
; 	       volume7L = volume_level;
	lds R2,_volume_level
	sts _volume7L,R2
	.dbline 2626
; 	      volume7R = volume_level;
	sts _volume7R,R2
	.dbline 2628
; 	     	  
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 2629
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 2630
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 2631
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 2632
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 2633
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 2634
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 2635
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 2636
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 2638
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 2639
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 2640
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 2641
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 2642
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 2643
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 2644
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 2645
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 2646
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 2647
; 	   }
	xjmp L577
L576:
	.dbline 2648
; 	else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L578
X266:
	.dbline 2648
	.dbline 2649
; 	     	 volume8L = volume_level;
	lds R2,_volume_level
	sts _volume8L,R2
	.dbline 2650
; 	     volume8R = volume_level;
	sts _volume8R,R2
	.dbline 2652
; 	    
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 2653
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 2654
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 2655
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 2656
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 2657
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 2658
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 2659
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 2660
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 2662
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 2663
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 2664
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 2665
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 2666
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 2667
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 2668
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 2669
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 2670
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 2671
; 	   }
L578:
L577:
L571:
L569:
	.dbline 2672
; 	 }
L566:
L551:
L535:
L519:
L513:
	.dbline 2673
;   }
L477:
	.dbline 2676
; 
;  // calibration setup
;  CALIBRATION_SETUP();
	xcall _CALIBRATION_SETUP
	.dbline 2679
;  
;  // input selector for CAT552
;  if (mode == MODE1){
	lds R24,_mode
	cpi R24,1
	brne L580
X267:
	.dbline 2679
	.dbline 2680
;  	if (input == NO1)				 
	lds R24,_input
	cpi R24,49
	brne L582
X268:
	.dbline 2681
;  	   altera_audio_input = 0x01;
	ldi R24,1
	sts _altera_audio_input,R24
	xjmp L581
L582:
	.dbline 2682
;  	else if (input == NO2)
	lds R24,_input
	cpi R24,50
	brne L584
X269:
	.dbline 2683
;   	   altera_audio_input = 0x02;
	ldi R24,2
	sts _altera_audio_input,R24
	xjmp L581
L584:
	.dbline 2684
;  	else if (input == NO3)
	lds R24,_input
	cpi R24,51
	brne L586
X270:
	.dbline 2685
;  	   altera_audio_input = 0x04;
	ldi R24,4
	sts _altera_audio_input,R24
	xjmp L581
L586:
	.dbline 2686
;  	else if (input == NO4)
	lds R24,_input
	cpi R24,52
	brne L581
X271:
	.dbline 2687
;  	   altera_audio_input = 0x08;
	ldi R24,8
	sts _altera_audio_input,R24
	.dbline 2688
; 	}
	xjmp L581
L580:
	.dbline 2690
;  
;  else if (mode == MODE2){
	lds R24,_mode
	cpi R24,2
	brne L590
X272:
	.dbline 2690
	.dbline 2691
;  	altera_audio_input = 0;
	clr R2
	sts _altera_audio_input,R2
	.dbline 2692
; 	RAW_bitstream_format = 255;
	ldi R24,255
	sts _RAW_bitstream_format,R24
	.dbline 2693
; 	}
L590:
L581:
	.dbline 2696
;  
;   // SRC bypass mode
;  if (mode == MODE2){
	lds R24,_mode
	cpi R24,2
	brne L592
X273:
	.dbline 2696
	.dbline 2697
;  	bypass4 = 0;
	clr R2
	sts _bypass4,R2
	.dbline 2698
; 	bypass3 = 0;
	sts _bypass3,R2
	.dbline 2699
; 	bypass2 = 0;
	sts _bypass2,R2
	.dbline 2700
; 	bypass1 = 0;
	sts _bypass1,R2
	.dbline 2701
; 	}
	xjmp L593
L592:
	.dbline 2703
;  
;  else if (mode == MODE1){
	lds R24,_mode
	cpi R24,1
	brne L594
X274:
	.dbline 2703
	.dbline 2704
;  	bypass4 = 0x80;
	ldi R24,128
	sts _bypass4,R24
	.dbline 2705
; 	bypass3 = 0x40;
	ldi R24,64
	sts _bypass3,R24
	.dbline 2706
; 	bypass2 = 0x20;
	ldi R24,32
	sts _bypass2,R24
	.dbline 2707
; 	bypass1 = 0x10;
	ldi R24,16
	sts _bypass1,R24
	.dbline 2708
; 	}
L594:
L593:
	.dbline 2712
;  
;  	
;  // reference selector
;  if ((reference != INTERNAL) && (ref_lock_status == LOCKED))
	lds R2,_reference
	tst R2
	breq L596
X275:
	lds R24,_ref_lock_status
	cpi R24,1
	brne L596
X276:
	.dbline 2713
;     altera_reference_input = RMCK5;		// RMCK = 101
	ldi R24,4
	sts _altera_reference_input,R24
	xjmp L597
L596:
	.dbline 2715
;  else
;  	altera_reference_input = RMCK6;		// RMCK = 110
	ldi R24,5
	sts _altera_reference_input,R24
L597:
	.dbline 2718
; 
; // monitor output selector, either L/R output or Speaker output
;  if (monitor_output == SPEAKER)
	lds R24,_monitor_output
	cpi R24,1
	brne L598
X277:
	.dbline 2719
;  	monitor_select = 0x80;		// allow presets speaker selects to be routed to monitor outputs
	ldi R24,128
	sts _monitor_select,R24
	xjmp L599
L598:
	.dbline 2721
;  else
;  	monitor_select = 0;
	clr R2
	sts _monitor_select,R2
L599:
	.dbline 2723
;  
;  if (mode == MODE1)
	lds R24,_mode
	cpi R24,1
	brne L600
X278:
	.dbline 2724
;  	monitor_select = 0;			// do not allow for the speaker outputs from aes1
	clr R2
	sts _monitor_select,R2
L600:
	.dbline 2726
; 
;  if (mode == MODE2)
	lds R24,_mode
	cpi R24,2
	brne L602
X279:
	.dbline 2727
;  	monitor_select = 0;			// do not allow for the speaker outputs from aes1
	clr R2
	sts _monitor_select,R2
L602:
	.dbline 2732
;  	
;  // Pro Logic enabled
;  // in build 2 check if previously in pro logic if not reset 552
;  // when initially in prologic
;  PLE = 0;
	clr R2
	sts _PLE,R2
	.dbline 2733
; 	if (pPLEenable == YES){
	lds R24,_pPLEenable
	cpi R24,1
	brne L604
X280:
	.dbline 2733
	.dbline 2734
; 	   PORTE &= ~0x04;	  // reset the DOLBY card
	cbi 0x3,2
	.dbline 2735
; 	   wait_us(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_us
	.dbline 2736
; 	   PORTE |= 0x04;
	sbi 0x3,2
	.dbline 2737
; 	   }
L604:
	.dbline 2739
; 	
;     monitor_select = 0;			// do not allow for the speaker outputs from aes1
	clr R2
	sts _monitor_select,R2
	.dbline 2741
; 	
; 	pPLEenable = NO;
	sts _pPLEenable,R2
	.dbline 2748
; 	
;  // Speaker on or off (in build 2 now becomes monitoring ON/OFF)
;  //if (speaker == OFF)
;  	//speakerON = 0;
;  //else
;  	//speakerON = 0x10;
;  if (monitor == OFF)
	lds R2,_monitor
	tst R2
	brne L606
X281:
	.dbline 2749
;  	monitorON = 0;
	clr R2
	sts _monitorON,R2
	xjmp L607
L606:
	.dbline 2751
;  else
;  	monitorON = 0x10;
	ldi R24,16
	sts _monitorON,R24
L607:
	.dbline 2754
; 	
;  // Speaker on or off
;  if (speaker_enabled == NO)
	lds R2,_speaker_enabled
	tst R2
	brne L608
X282:
	.dbline 2755
;  	mute_speaker_flag |= BIT4;
	lds R24,_mute_speaker_flag
	ori R24,16
	sts _mute_speaker_flag,R24
	xjmp L609
L608:
	.dbline 2757
;  else
;     mute_speaker_flag &= ~BIT4;
	lds R24,_mute_speaker_flag
	andi R24,239
	sts _mute_speaker_flag,R24
L609:
	.dbline 2760
; 	
;  // Outputs variable or fixed
;  if (output == FIXED){
	lds R24,_output
	cpi R24,1
	brne L610
X283:
	.dbline 2760
	.dbline 2761
;  	output1 = FIXED_OUTPUT_GAIN;
	ldi R24,61
	sts _output1,R24
	.dbline 2762
; 	output2 = FIXED_OUTPUT_GAIN;
	sts _output2,R24
	.dbline 2763
; 	output3 = FIXED_OUTPUT_GAIN;
	sts _output3,R24
	.dbline 2764
; 	output4 = FIXED_OUTPUT_GAIN;
	sts _output4,R24
	.dbline 2765
; 	}
	xjmp L611
L610:
	.dbline 2766
;  else if (output == VARIABLE){
	lds R2,_output
	tst R2
	brne L612
X284:
	.dbline 2766
	.dbline 2767
;  	   output1 = volume_level;
	lds R2,_volume_level
	sts _output1,R2
	.dbline 2768
;  	   output2 = volume_level;
	sts _output2,R2
	.dbline 2769
;  	   output3 = volume_level;
	sts _output3,R2
	.dbline 2770
;  	   output4 = volume_level;
	sts _output4,R2
	.dbline 2771
; 	}
L612:
L611:
	.dbline 2774
;  
;  // Voice Over enabled
;  VoiceoverEnable = 0;
	clr R2
	sts _VoiceoverEnable,R2
	.dbline 2775
;  swap = 0;
	sts _swap,R2
	.dbline 2776
;  DimEnable = UNITY_DIM_GAIN;
	ldi R24,61
	sts _DimEnable,R24
	.dbline 2779
; 	  
;  // dialnorm enabled
;  if (dialnorm_enabled == YES)
	lds R24,_dialnorm_enabled
	cpi R24,1
	brne L614
X285:
	.dbline 2782
;  	//dialnorm_settings = (0xFF) & (BIT5);
; 	//dialnorm_settings = BIT5;
; 	dialnorm_settings = 0;
	sts _dialnorm_settings,R2
	xjmp L615
L614:
	.dbline 2785
;  else
;  	 //dialnorm_settings = (0xFF) & (BIT7 | BIT6 | BIT5);
; 	 dialnorm_settings = 0xE0;
	ldi R24,224
	sts _dialnorm_settings,R24
L615:
	.dbline 2788
; 	 			
;  // source type selector for AES inputs
;  if (mode == MODE1){
	lds R24,_mode
	cpi R24,1
	breq X349
	xjmp L616
X349:
X286:
	.dbline 2788
	.dbline 2789
;  	CS8416_write4(0x01,0x14); // send to address 1
	ldi R18,20
	ldi R16,1
	xcall _CS8416_write4
	.dbline 2790
; 	if (monitor_individual_channels == YES){
	lds R24,_monitor_individual_channels
	cpi R24,1
	brne L618
X287:
	.dbline 2790
	.dbline 2791
; 	   monitor_select = 0x80;	// allow presets speaker selects to be routed to monitor outputs
	ldi R24,128
	sts _monitor_select,R24
	.dbline 2792
; 	   output1 = 0;
	clr R2
	sts _output1,R2
	.dbline 2793
;  	   output2 = 0;
	sts _output2,R2
	.dbline 2794
;  	   output3 = 0;
	sts _output3,R2
	.dbline 2795
;  	   output4 = 0;
	sts _output4,R2
	.dbline 2796
;  	   }
L618:
	.dbline 2797
; 	if ((input_type == AES75) || (input_type == SET2_AES75) || (input_type == SET3_AES75)){
	lds R2,_input_type
	mov R24,R2
	cpi R24,1
	breq L623
X288:
	cpi R24,16
	breq L623
X289:
	cpi R24,21
	brne L620
X290:
L623:
	.dbline 2797
	.dbline 2798
;  	   altera_aes4_input = 0x0E;
	ldi R24,14
	sts _altera_aes4_input,R24
	.dbline 2799
; 	   altera_aes3_input_MSB = 0x01;
	ldi R24,1
	sts _altera_aes3_input_MSB,R24
	.dbline 2800
; 	   altera_aes3_input_LSB = 0x80;
	ldi R24,128
	sts _altera_aes3_input_LSB,R24
	.dbline 2801
; 	   altera_aes2_input = 0x28;
	ldi R24,40
	sts _altera_aes2_input,R24
	.dbline 2802
; 	   altera_aes1_input = 0x04;
	ldi R24,4
	sts _altera_aes1_input,R24
	.dbline 2803
; 	   demuxselect = 0;
	clr R2
	sts _demuxselect,R2
	.dbline 2804
; 	   demux12select = 0;
	sts _demux12select,R2
	.dbline 2805
; 	   }
	xjmp L617
L620:
	.dbline 2806
;     else if ((input_type == AES110) || (input_type == SET2_AES110) || (input_type == SET3_AES110)){
	lds R2,_input_type
	mov R24,R2
	cpi R24,2
	breq L627
X291:
	cpi R24,17
	breq L627
X292:
	cpi R24,22
	brne L624
X293:
L627:
	.dbline 2806
	.dbline 2807
;  	   altera_aes4_input = 0x06;
	ldi R24,6
	sts _altera_aes4_input,R24
	.dbline 2808
; 	   altera_aes3_input_MSB = 0x00;
	clr R2
	sts _altera_aes3_input_MSB,R2
	.dbline 2809
; 	   altera_aes3_input_LSB = 0x80;
	ldi R24,128
	sts _altera_aes3_input_LSB,R24
	.dbline 2810
; 	   altera_aes2_input = 0x08;
	ldi R24,8
	sts _altera_aes2_input,R24
	.dbline 2811
; 	   altera_aes1_input = 0x00;
	sts _altera_aes1_input,R2
	.dbline 2812
; 	   demuxselect = 0;
	sts _demuxselect,R2
	.dbline 2813
; 	   demux12select = 0;
	sts _demux12select,R2
	.dbline 2814
; 	   }
	xjmp L617
L624:
	.dbline 2815
;     else if ((input_type == SDI12) || (input_type == SET2_SDI12) || (input_type == SET3_SDI12)){
	lds R20,_input_type
	cpi R20,4
	breq L631
X294:
	cpi R20,18
	breq L631
X295:
	cpi R20,23
	brne L628
X296:
L631:
	.dbline 2815
	.dbline 2816
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 2817
; 	   demux12select = 0x40;
	ldi R24,64
	sts _demux12select,R24
	.dbline 2820
; 	   //altera_audio_input = 0x01;
; 	   
; 	   if (input == NO1)				 
	lds R24,_input
	cpi R24,49
	brne L632
X297:
	.dbline 2821
;  	   	  altera_audio_input = 0x01;
	ldi R24,1
	sts _altera_audio_input,R24
	xjmp L617
L632:
	.dbline 2822
;  	   else if (input == NO2)
	lds R24,_input
	cpi R24,50
	brne L634
X298:
	.dbline 2823
;   	   		altera_audio_input = 0x02;
	ldi R24,2
	sts _altera_audio_input,R24
	xjmp L617
L634:
	.dbline 2824
;  	   else if (input == NO3)
	lds R24,_input
	cpi R24,51
	brne L636
X299:
	.dbline 2825
;  	   		altera_audio_input = 0x04;
	ldi R24,4
	sts _altera_audio_input,R24
	xjmp L617
L636:
	.dbline 2826
;  	   else if (input == NO4)
	lds R24,_input
	cpi R24,52
	breq X350
	xjmp L617
X350:
X300:
	.dbline 2827
;  	   		altera_audio_input = 0x08;
	ldi R24,8
	sts _altera_audio_input,R24
	.dbline 2845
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
	xjmp L617
L628:
	.dbline 2846
; 	else if ((input_type == ANALOG) || (input_type == SET2_ANALOG) || (input_type == SET3_ANALOG)){
	lds R20,_input_type
	cpi R20,3
	breq L643
X301:
	cpi R20,15
	breq L643
X302:
	cpi R20,20
	brne L640
X303:
L643:
	.dbline 2846
	.dbline 2847
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 2848
; 	   demux12select = 0x00;
	clr R2
	sts _demux12select,R2
	.dbline 2851
; 	   //altera_audio_input = 0x01;
; 	   
; 	   if (input == NO1)				 
	lds R24,_input
	cpi R24,49
	brne L644
X304:
	.dbline 2852
;  	   	  altera_audio_input = 0x01;
	ldi R24,1
	sts _altera_audio_input,R24
	xjmp L617
L644:
	.dbline 2853
;  	   else if (input == NO2)
	lds R24,_input
	cpi R24,50
	brne L646
X305:
	.dbline 2854
;   	   		altera_audio_input = 0x02;
	ldi R24,2
	sts _altera_audio_input,R24
	xjmp L617
L646:
	.dbline 2855
;  	   else if (input == NO3)
	lds R24,_input
	cpi R24,51
	brne L648
X306:
	.dbline 2856
;  	   		altera_audio_input = 0x04;
	ldi R24,4
	sts _altera_audio_input,R24
	xjmp L617
L648:
	.dbline 2857
;  	   else if (input == NO4)
	lds R24,_input
	cpi R24,52
	breq X351
	xjmp L617
X351:
X307:
	.dbline 2858
;  	   		altera_audio_input = 0x08;
	ldi R24,8
	sts _altera_audio_input,R24
	.dbline 2876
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
	xjmp L617
L640:
	.dbline 2877
;     else if ((input_type == SDI34) || (input_type == SET2_SDI34) || (input_type == SET3_SDI34)){
	lds R20,_input_type
	cpi R20,5
	breq L655
X308:
	cpi R20,19
	breq L655
X309:
	cpi R20,24
	breq X352
	xjmp L617
X352:
X310:
L655:
	.dbline 2877
	.dbline 2878
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 2879
; 	   demux12select = 0x40;
	ldi R24,64
	sts _demux12select,R24
	.dbline 2881
; 	   //altera_audio_input = 0x01;
; 	   if (input == NO1)				 
	lds R24,_input
	cpi R24,49
	brne L656
X311:
	.dbline 2882
;  	   	  altera_audio_input = 0x01;
	ldi R24,1
	sts _altera_audio_input,R24
	xjmp L617
L656:
	.dbline 2883
;  	   else if (input == NO2)
	lds R24,_input
	cpi R24,50
	brne L658
X312:
	.dbline 2884
;   	   		altera_audio_input = 0x02;
	ldi R24,2
	sts _altera_audio_input,R24
	xjmp L617
L658:
	.dbline 2885
;  	   else if (input == NO3)
	lds R24,_input
	cpi R24,51
	brne L660
X313:
	.dbline 2886
;  	   		altera_audio_input = 0x04;
	ldi R24,4
	sts _altera_audio_input,R24
	xjmp L617
L660:
	.dbline 2887
;  	   else if (input == NO4)
	lds R24,_input
	cpi R24,52
	breq X353
	xjmp L617
X353:
X314:
	.dbline 2888
;  	   		altera_audio_input = 0x08;
	ldi R24,8
	sts _altera_audio_input,R24
	.dbline 2906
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
	.dbline 2907
; 	}
	xjmp L617
L616:
	.dbline 2908
;   else if (mode == MODE2){
	lds R24,_mode
	cpi R24,2
	breq X354
	xjmp L664
X354:
X315:
	.dbline 2908
	.dbline 2909
;  	CS8416_write4(0x01,0x14); // send to address 1
	ldi R18,20
	ldi R16,1
	xcall _CS8416_write4
	.dbline 2910
; 	if ((input_type == AES75) || (input_type == SET1_AES75)){
	lds R20,_input_type
	cpi R20,1
	breq L668
X316:
	cpi R20,11
	brne L666
X317:
L668:
	.dbline 2910
	.dbline 2911
;  	   altera_aes4_input = 0x0E;
	ldi R24,14
	sts _altera_aes4_input,R24
	.dbline 2912
; 	   altera_aes3_input_MSB = 0x01;
	ldi R24,1
	sts _altera_aes3_input_MSB,R24
	.dbline 2913
; 	   altera_aes3_input_LSB = 0x80;
	ldi R24,128
	sts _altera_aes3_input_LSB,R24
	.dbline 2914
; 	   altera_aes2_input = 0x28;
	ldi R24,40
	sts _altera_aes2_input,R24
	.dbline 2915
; 	   altera_aes1_input = 0x04;
	ldi R24,4
	sts _altera_aes1_input,R24
	.dbline 2916
; 	   demuxselect = 0;
	clr R2
	sts _demuxselect,R2
	.dbline 2917
; 	   demux12select = 0;
	sts _demux12select,R2
	.dbline 2918
; 	   }
	xjmp L667
L666:
	.dbline 2919
;     else if ((input_type == AES110) || (input_type == SET1_AES110)){
	lds R20,_input_type
	cpi R20,2
	breq L671
X318:
	cpi R20,12
	brne L669
X319:
L671:
	.dbline 2919
	.dbline 2920
;  	   altera_aes4_input = 0x06;
	ldi R24,6
	sts _altera_aes4_input,R24
	.dbline 2921
; 	   altera_aes3_input_MSB = 0x00;
	clr R2
	sts _altera_aes3_input_MSB,R2
	.dbline 2922
; 	   altera_aes3_input_LSB = 0x80;
	ldi R24,128
	sts _altera_aes3_input_LSB,R24
	.dbline 2923
; 	   altera_aes2_input = 0x08;
	ldi R24,8
	sts _altera_aes2_input,R24
	.dbline 2924
; 	   altera_aes1_input = 0x00;
	sts _altera_aes1_input,R2
	.dbline 2925
; 	   demuxselect = 0;
	sts _demuxselect,R2
	.dbline 2926
; 	   demux12select = 0;
	sts _demux12select,R2
	.dbline 2927
; 	   }
	xjmp L670
L669:
	.dbline 2928
;     else if ((input_type == SDI12) || (input_type == SET1_SDI12)){
	lds R20,_input_type
	cpi R20,4
	breq L674
X320:
	cpi R20,13
	brne L672
X321:
L674:
	.dbline 2928
	.dbline 2929
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 2930
; 	   demux12select = 0x40;
	ldi R24,64
	sts _demux12select,R24
	.dbline 2932
; 	   //altera_audio_input = 0x01;
; 	   altera_audio_input = 0;
	clr R2
	sts _altera_audio_input,R2
	.dbline 2947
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
	xjmp L673
L672:
	.dbline 2948
; 	else if ((input_type == ANALOG) || (input_type == SET1_ANALOG)){
	lds R20,_input_type
	cpi R20,3
	breq L677
X322:
	cpi R20,10
	brne L675
X323:
L677:
	.dbline 2948
	.dbline 2949
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 2950
; 	   demux12select = 0x00;
	clr R2
	sts _demux12select,R2
	.dbline 2952
; 	   //altera_audio_input = 0x01;
; 	   altera_audio_input = 0;
	sts _altera_audio_input,R2
	.dbline 2967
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
	xjmp L676
L675:
	.dbline 2968
;     else if ((input_type == SDI34) || (input_type == SET1_SDI34)){
	lds R20,_input_type
	cpi R20,5
	breq L680
X324:
	cpi R20,14
	brne L678
X325:
L680:
	.dbline 2968
	.dbline 2969
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 2970
; 	   demux12select = 0x40;
	ldi R24,64
	sts _demux12select,R24
	.dbline 2972
; 	   //altera_audio_input = 0x01;
; 	   altera_audio_input = 0;
	clr R2
	sts _altera_audio_input,R2
	.dbline 2987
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
L678:
L676:
L673:
L670:
L667:
	.dbline 2988
; 	}  
L664:
L617:
	.dbline -2
L475:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbend
	.dbfunc e ALTERA_read_write _ALTERA_read_write fV
;          index -> R20
	.even
_ALTERA_read_write::
	st -y,R20
	.dbline -1
	.dbline 2995
; }
; /*****************************************************************/
; // This is a multi byte write routine to the ALTERA that also reads
; // data at the same time from the ALTERA.
; 
; void ALTERA_read_write(void)
; {
	.dbline 2996
;  unsigned char index = 0;
	clr R20
	.dbline 2998
;  
;  ALTERA_FSYNCH_HIGH;
	sbi 0x15,7
	xjmp L683
L682:
	.dbline 3000
;  
;  while (index < ALTERA_BUFFER){
	.dbline 3001
;  	   ALTERA_BUFFER_in[index] = ALTERA_read_write_data(ALTERA_BUFFER_out[index]);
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
	.dbline 3002
;  	   index++;
	inc R20
	.dbline 3003
; 	   }
L683:
	.dbline 3000
	cpi R20,80
	brlo L682
X355:
	.dbline -2
L681:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r index 20 c
	.dbend
	.dbfunc e ALTERA_read_write_data _ALTERA_read_write_data fc
;              i -> R22
;        data_in -> R20
;       data_out -> R16
	.even
_ALTERA_read_write_data::
	st -y,R20
	st -y,R22
	.dbline -1
	.dbline 3012
; }
; /*****************************************************************/
; // Call this routine to write data to the ALTERA one bit at a time.
; // The number of bit shifted in are limited by constant BIT_COUNTER.
; // MSB is shifted out first.
; // e.g. write_data(DIP_SWITCHES);
;  
; unsigned char ALTERA_read_write_data(unsigned char data_out)
; {
	.dbline 3013
;  unsigned char i, data_in = 0;
	clr R20
	.dbline 3015
;  
;  ALTERA_CLOCK_LOW;		  	  	  // have clock low
	cbi 0x15,6
	.dbline 3017
;  
;  for (i = 0; i < BIT_COUNTER; i++) 	  //BIT COUNTER = 8
	clr R22
	xjmp L689
L686:
	.dbline 3018
;  {
	.dbline 3019
;   if ((data_out & 0x80) == 0)
	sbrc R16,7
	rjmp L690
X356:
	.dbline 3020
;   	 ALTERA_WRITE_LOW;		   	  // send 0 for data
	cbi 0x15,5
	xjmp L691
L690:
	.dbline 3022
;   else
;   	 ALTERA_WRITE_HIGH;			  // send 1 for data
	sbi 0x15,5
L691:
	.dbline 3024
;   
;   data_out = data_out << 1;	 	  // left shift 1 place
	lsl R16
	.dbline 3026
;   
;   ALTERA_CLOCK_HIGH;
	sbi 0x15,6
	.dbline 3028
;   
;   data_in = data_in << 1;	 	  // left shift 1 place
	lsl R20
	.dbline 3030
;   
;   if ((DATA_READ) != 0)
	sbis 0x13,4
	rjmp L692
X357:
	.dbline 3031
;   	 data_in |= 0x01;  	 		  // received 1 for data
	ori R20,1
	xjmp L693
L692:
	.dbline 3033
;   else
;   	 data_in &= ~0x01;			  // received 0 for data
	andi R20,254
L693:
	.dbline 3035
;   
;   ALTERA_CLOCK_LOW;
	cbi 0x15,6
	.dbline 3037
;   
;   ALTERA_FSYNCH_LOW;
	cbi 0x15,7
	.dbline 3039
;   
;    }
L687:
	.dbline 3017
	inc R22
L689:
	.dbline 3017
	cpi R22,8
	brlo L686
X358:
	.dbline 3041
; 
;  return data_in;
	mov R16,R20
	.dbline -2
L685:
	.dbline 0 ; func end
	ld R22,y+
	ld R20,y+
	ret
	.dbsym r i 22 c
	.dbsym r data_in 20 c
	.dbsym r data_out 16 c
	.dbend
	.dbfunc e SPI_translation _SPI_translation fV
	.even
_SPI_translation::
	.dbline -1
	.dbline 3048
; }
; /******** THIS IS THE END OF THE ALTERA SUBROUTINES *************/
; /****************************************************************/
; /*  This is the section for the SPI								*/
; /****************************************************************/
; void SPI_translation(void)
; {
	.dbline 3049
;  if (buffer_full == YES){
	lds R24,_buffer_full
	cpi R24,1
	breq X392
	xjmp L695
X392:
X359:
	.dbline 3049
	.dbline 3050
;  	SPI_disable();
	xcall _SPI_disable
	.dbline 3052
; 	
; 	RAW_bitstream_format = BITSTREAM_FORMAT_MASK & SPI_data_buffer[0];
	lds R24,_SPI_data_buffer
	andi R24,112
	sts _RAW_bitstream_format,R24
	.dbline 3053
; 	RAW_dolby_frame_rate = DOLBY_FRAME_RATE_MASK & SPI_data_buffer[0];
	lds R24,_SPI_data_buffer
	andi R24,7
	sts _RAW_dolby_frame_rate,R24
	.dbline 3054
; 	RAW_program_configuration = PROGRAM_CONFIGURATION_MASK & SPI_data_buffer[3];
	lds R24,_SPI_data_buffer+3
	andi R24,63
	sts _RAW_program_configuration,R24
	.dbline 3055
; 	RAW_dolby_digital_data_rate = DOLBY_DATA_RATE_MASK & SPI_data_buffer[29];
	lds R24,_SPI_data_buffer+29
	andi R24,31
	sts _RAW_dolby_digital_data_rate,R24
	.dbline 3056
; 	RAW_DD_program_configuration = PROGRAM_DD_CONFIGURATION_MASK & SPI_data_buffer[13];
	lds R24,_SPI_data_buffer+13
	andi R24,224
	sts _RAW_DD_program_configuration,R24
	.dbline 3057
; 	RAW_LFE_configuration = PROGRAM_LFE_MASK & SPI_data_buffer[12];
	lds R24,_SPI_data_buffer+12
	andi R24,128
	sts _RAW_LFE_configuration,R24
	.dbline 3058
; 	RAW_dolby_samplerate = SAMPLERATE_MASK & SPI_data_buffer[3];
	lds R24,_SPI_data_buffer+3
	andi R24,192
	sts _RAW_dolby_samplerate,R24
	.dbline 3060
; 	
; 	if (ProgramNumber == NO1){
	lds R24,_ProgramNumber
	cpi R24,49
	breq X393
	xjmp L702
X393:
X360:
	.dbline 3060
	.dbline 3061
; 	   RAW_DD_dialogue_normalization1 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[13];
	lds R24,_SPI_data_buffer+13
	andi R24,31
	sts _RAW_DD_dialogue_normalization1,R24
	.dbline 3062
; 	   RAW_dolby_bitstream_mode1 = BITSTREAM_MODE_MASK & SPI_data_buffer[12];
	lds R24,_SPI_data_buffer+12
	andi R24,112
	sts _RAW_dolby_bitstream_mode1,R24
	.dbline 3063
; 	   RAW_center_mixlevel1 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[12];
	lds R24,_SPI_data_buffer+12
	andi R24,12
	sts _RAW_center_mixlevel1,R24
	.dbline 3064
; 	   RAW_surround_mixlevel1 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[12];
	lds R24,_SPI_data_buffer+12
	andi R24,3
	sts _RAW_surround_mixlevel1,R24
	.dbline 3065
; 	   RAW_rf_overmodulation1 = RF_OVERMODULATION_MASK & SPI_data_buffer[29];
	lds R24,_SPI_data_buffer+29
	andi R24,128
	sts _RAW_rf_overmodulation1,R24
	.dbline 3066
; 	   RAW_dolby_surround_mode1 = SURROUND_MODE_MASK & SPI_data_buffer[29];
	lds R24,_SPI_data_buffer+29
	andi R24,64
	sts _RAW_dolby_surround_mode1,R24
	.dbline 3068
; 	   
; 	   RAW_begin_gain1_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[92];
	lds R24,_SPI_data_buffer+92
	andi R24,255
	sts _RAW_begin_gain1_1,R24
	.dbline 3069
; 	   RAW_begin_gain1_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[93];
	lds R24,_SPI_data_buffer+93
	andi R24,3
	sts _RAW_begin_gain1_2,R24
	.dbline 3071
; 	   
; 	   RAW_end_gain1_1 = END_GAIN_MASK1 & SPI_data_buffer[110];
	lds R24,_SPI_data_buffer+110
	andi R24,255
	sts _RAW_end_gain1_1,R24
	.dbline 3072
; 	   RAW_end_gain1_2 = END_GAIN_MASK2 & SPI_data_buffer[111];
	lds R24,_SPI_data_buffer+111
	andi R24,3
	sts _RAW_end_gain1_2,R24
	.dbline 3074
; 	   
; 	   RAW_audio_production_info1 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[28];
	lds R24,_SPI_data_buffer+28
	andi R24,1
	sts _RAW_audio_production_info1,R24
	.dbline 3075
; 	   RAW_extra_bitstream_mode1_1 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[44];
	lds R24,_SPI_data_buffer+44
	andi R24,128
	sts _RAW_extra_bitstream_mode1_1,R24
	.dbline 3076
; 	   RAW_extra_bitstream_mode2_1 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[60];
	lds R24,_SPI_data_buffer+60
	andi R24,128
	sts _RAW_extra_bitstream_mode2_1,R24
	.dbline 3078
; 	   
; 	   RAW_original_bitstream1 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[61];
	lds R24,_SPI_data_buffer+61
	andi R24,64
	sts _RAW_original_bitstream1,R24
	.dbline 3079
; 	   RAW_copyright1 = COPYRIGHT_MASK & SPI_data_buffer[61];
	lds R24,_SPI_data_buffer+61
	andi R24,32
	sts _RAW_copyright1,R24
	.dbline 3080
; 	   RAW_DC_highpass_filter1 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[61];
	lds R24,_SPI_data_buffer+61
	andi R24,16
	sts _RAW_DC_highpass_filter1,R24
	.dbline 3081
; 	   RAW_bandwidth_lowpass_filter1 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[61];
	lds R24,_SPI_data_buffer+61
	andi R24,8
	sts _RAW_bandwidth_lowpass_filter1,R24
	.dbline 3082
; 	   RAW_LFE_lowpass_filter1 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[61];
	lds R24,_SPI_data_buffer+61
	andi R24,4
	sts _RAW_LFE_lowpass_filter1,R24
	.dbline 3083
; 	   RAW_surround_3db_attn1 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[61];
	lds R24,_SPI_data_buffer+61
	andi R24,2
	sts _RAW_surround_3db_attn1,R24
	.dbline 3084
; 	   RAW_surround_90_phase_shift1 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[61];
	lds R24,_SPI_data_buffer+61
	andi R24,1
	sts _RAW_surround_90_phase_shift1,R24
	.dbline 3086
; 		  
; 	   if (RAW_extra_bitstream_mode1_1 != 0){
	lds R2,_RAW_extra_bitstream_mode1_1
	tst R2
	breq L724
X361:
	.dbline 3086
	.dbline 3088
; 	   	  // bitstream #1 information
; 		  RAW_DD_lt_rt_surround_mix1 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[44];
	lds R24,_SPI_data_buffer+44
	andi R24,56
	sts _RAW_DD_lt_rt_surround_mix1,R24
	.dbline 3089
; 	   	  RAW_DD_lt_rt_center_mix1 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[44];
	lds R24,_SPI_data_buffer+44
	andi R24,7
	sts _RAW_DD_lt_rt_center_mix1,R24
	.dbline 3090
; 	   	  RAW_DD_stereo_downmix1 = STEREO_DOWNMIX_MASK & SPI_data_buffer[45];
	lds R24,_SPI_data_buffer+45
	andi R24,192
	sts _RAW_DD_stereo_downmix1,R24
	.dbline 3091
; 	   	  RAW_DD_lo_ro_center_mix1 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[45];
	lds R24,_SPI_data_buffer+45
	andi R24,7
	sts _RAW_DD_lo_ro_center_mix1,R24
	.dbline 3092
; 	   	  RAW_DD_lo_ro_surround_mix1 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[45];
	lds R24,_SPI_data_buffer+45
	andi R24,56
	sts _RAW_DD_lo_ro_surround_mix1,R24
	.dbline 3093
; 	   	  }
L724:
	.dbline 3094
; 	   if (RAW_extra_bitstream_mode2_1 != 0){
	lds R2,_RAW_extra_bitstream_mode2_1
	tst R2
	breq L731
X362:
	.dbline 3094
	.dbline 3096
; 	   	  // bitstream #2 information
; 		  RAW_dolby_surround_ex1 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[60];
	lds R24,_SPI_data_buffer+60
	andi R24,96
	sts _RAW_dolby_surround_ex1,R24
	.dbline 3097
; 	   	  RAW_dolby_headphone1 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[60];
	lds R24,_SPI_data_buffer+60
	andi R24,24
	sts _RAW_dolby_headphone1,R24
	.dbline 3098
; 	   	  RAW_ad_converter1 = AD_CONVERTER_MASK & SPI_data_buffer[60];
	lds R24,_SPI_data_buffer+60
	andi R24,4
	sts _RAW_ad_converter1,R24
	.dbline 3099
; 	   	  RAW_dynamic_range_gain_exist1 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[60];
	lds R24,_SPI_data_buffer+60
	andi R24,2
	sts _RAW_dynamic_range_gain_exist1,R24
	.dbline 3100
; 	   	  RAW_compression_gain_exist1 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[60];
	lds R24,_SPI_data_buffer+60
	andi R24,1
	sts _RAW_compression_gain_exist1,R24
	.dbline 3101
; 	   	  RAW_dynamic_range_gain1 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[77];
	lds R24,_SPI_data_buffer+77
	andi R24,255
	sts _RAW_dynamic_range_gain1,R24
	.dbline 3102
; 	   	  RAW_compression_gain1 = COMPRESSION_GAIN_MASK & SPI_data_buffer[76];
	lds R24,_SPI_data_buffer+76
	andi R24,255
	sts _RAW_compression_gain1,R24
	.dbline 3103
; 	   	  }
L731:
	.dbline 3104
; 	   if (RAW_audio_production_info1 != 0){
	lds R2,_RAW_audio_production_info1
	tst R2
	breq L740
X363:
	.dbline 3104
	.dbline 3106
; 	   	  // audio production information
; 		  RAW_DD_mix_level1 = MIX_LEVEL_MASK & SPI_data_buffer[28];
	lds R24,_SPI_data_buffer+28
	andi R24,62
	sts _RAW_DD_mix_level1,R24
	.dbline 3107
; 	   	  RAW_DD_room_type1 = ROOM_TYPE_MASK & SPI_data_buffer[28];
	lds R24,_SPI_data_buffer+28
	andi R24,192
	sts _RAW_DD_room_type1,R24
	.dbline 3108
; 		  }
L740:
	.dbline 3109
; 	   }
L702:
	.dbline 3110
; 	if (ProgramNumber == NO2){
	lds R24,_ProgramNumber
	cpi R24,50
	breq X394
	xjmp L744
X394:
X364:
	.dbline 3110
	.dbline 3111
; 	   RAW_DD_dialogue_normalization2 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[15];
	lds R24,_SPI_data_buffer+15
	andi R24,31
	sts _RAW_DD_dialogue_normalization2,R24
	.dbline 3112
; 	   RAW_dolby_bitstream_mode2 = BITSTREAM_MODE_MASK & SPI_data_buffer[14];
	lds R24,_SPI_data_buffer+14
	andi R24,112
	sts _RAW_dolby_bitstream_mode2,R24
	.dbline 3113
; 	   RAW_center_mixlevel2 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[14];
	lds R24,_SPI_data_buffer+14
	andi R24,12
	sts _RAW_center_mixlevel2,R24
	.dbline 3114
; 	   RAW_surround_mixlevel2 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[14];
	lds R24,_SPI_data_buffer+14
	andi R24,3
	sts _RAW_surround_mixlevel2,R24
	.dbline 3115
; 	   RAW_rf_overmodulation2 = RF_OVERMODULATION_MASK & SPI_data_buffer[31];
	lds R24,_SPI_data_buffer+31
	andi R24,128
	sts _RAW_rf_overmodulation2,R24
	.dbline 3116
; 	   RAW_dolby_surround_mode2 = SURROUND_MODE_MASK & SPI_data_buffer[31];
	lds R24,_SPI_data_buffer+31
	andi R24,64
	sts _RAW_dolby_surround_mode2,R24
	.dbline 3118
; 	   	   
; 	   RAW_begin_gain2_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[94];
	lds R24,_SPI_data_buffer+94
	andi R24,255
	sts _RAW_begin_gain2_1,R24
	.dbline 3119
; 	   RAW_begin_gain2_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[95];
	lds R24,_SPI_data_buffer+95
	andi R24,3
	sts _RAW_begin_gain2_2,R24
	.dbline 3121
; 	   
; 	   RAW_end_gain2_1 = END_GAIN_MASK1 & SPI_data_buffer[112];
	lds R24,_SPI_data_buffer+112
	andi R24,255
	sts _RAW_end_gain2_1,R24
	.dbline 3122
; 	   RAW_end_gain2_2 = END_GAIN_MASK2 & SPI_data_buffer[113];
	lds R24,_SPI_data_buffer+113
	andi R24,3
	sts _RAW_end_gain2_2,R24
	.dbline 3124
; 	   
; 	   RAW_audio_production_info2 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[30];
	lds R24,_SPI_data_buffer+30
	andi R24,1
	sts _RAW_audio_production_info2,R24
	.dbline 3125
; 	   RAW_extra_bitstream_mode1_2 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[46];
	lds R24,_SPI_data_buffer+46
	andi R24,128
	sts _RAW_extra_bitstream_mode1_2,R24
	.dbline 3126
; 	   RAW_extra_bitstream_mode2_2 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[62];
	lds R24,_SPI_data_buffer+62
	andi R24,128
	sts _RAW_extra_bitstream_mode2_2,R24
	.dbline 3128
; 	   
; 	   RAW_original_bitstream2 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[63];
	lds R24,_SPI_data_buffer+63
	andi R24,64
	sts _RAW_original_bitstream2,R24
	.dbline 3129
;    	   RAW_copyright2 = COPYRIGHT_MASK & SPI_data_buffer[63];
	lds R24,_SPI_data_buffer+63
	andi R24,32
	sts _RAW_copyright2,R24
	.dbline 3130
; 	   RAW_DC_highpass_filter2 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[63];
	lds R24,_SPI_data_buffer+63
	andi R24,16
	sts _RAW_DC_highpass_filter2,R24
	.dbline 3131
; 	   RAW_bandwidth_lowpass_filter2 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[63];
	lds R24,_SPI_data_buffer+63
	andi R24,8
	sts _RAW_bandwidth_lowpass_filter2,R24
	.dbline 3132
; 	   RAW_LFE_lowpass_filter2 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[63];
	lds R24,_SPI_data_buffer+63
	andi R24,4
	sts _RAW_LFE_lowpass_filter2,R24
	.dbline 3133
; 	   RAW_surround_3db_attn2 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[63];
	lds R24,_SPI_data_buffer+63
	andi R24,2
	sts _RAW_surround_3db_attn2,R24
	.dbline 3134
; 	   RAW_surround_90_phase_shift2 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[63];
	lds R24,_SPI_data_buffer+63
	andi R24,1
	sts _RAW_surround_90_phase_shift2,R24
	.dbline 3136
; 	   
; 	   if (RAW_extra_bitstream_mode1_2 != 0){
	lds R2,_RAW_extra_bitstream_mode1_2
	tst R2
	breq L766
X365:
	.dbline 3136
	.dbline 3138
; 	   	  // bitstream information
; 		  RAW_DD_lt_rt_surround_mix2 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[46];
	lds R24,_SPI_data_buffer+46
	andi R24,56
	sts _RAW_DD_lt_rt_surround_mix2,R24
	.dbline 3139
; 	   	  RAW_DD_lt_rt_center_mix2 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[46];
	lds R24,_SPI_data_buffer+46
	andi R24,7
	sts _RAW_DD_lt_rt_center_mix2,R24
	.dbline 3140
; 	   	  RAW_DD_stereo_downmix2 = STEREO_DOWNMIX_MASK & SPI_data_buffer[47];
	lds R24,_SPI_data_buffer+47
	andi R24,192
	sts _RAW_DD_stereo_downmix2,R24
	.dbline 3141
; 	   	  RAW_DD_lo_ro_center_mix2 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[47];
	lds R24,_SPI_data_buffer+47
	andi R24,7
	sts _RAW_DD_lo_ro_center_mix2,R24
	.dbline 3142
; 	   	  RAW_DD_lo_ro_surround_mix2 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[47];
	lds R24,_SPI_data_buffer+47
	andi R24,56
	sts _RAW_DD_lo_ro_surround_mix2,R24
	.dbline 3143
; 	   	  }
L766:
	.dbline 3144
; 	   if (RAW_extra_bitstream_mode2_2 != 0){
	lds R2,_RAW_extra_bitstream_mode2_2
	tst R2
	breq L773
X366:
	.dbline 3144
	.dbline 3146
; 	   	  // bitstream #2 information
; 		  RAW_dolby_surround_ex2 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[62];
	lds R24,_SPI_data_buffer+62
	andi R24,96
	sts _RAW_dolby_surround_ex2,R24
	.dbline 3147
; 	   	  RAW_dolby_headphone2 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[62];
	lds R24,_SPI_data_buffer+62
	andi R24,24
	sts _RAW_dolby_headphone2,R24
	.dbline 3148
; 	   	  RAW_ad_converter2 = AD_CONVERTER_MASK & SPI_data_buffer[62];
	lds R24,_SPI_data_buffer+62
	andi R24,4
	sts _RAW_ad_converter2,R24
	.dbline 3149
; 	   	  RAW_dynamic_range_gain_exist2 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[62];
	lds R24,_SPI_data_buffer+62
	andi R24,2
	sts _RAW_dynamic_range_gain_exist2,R24
	.dbline 3150
; 	   	  RAW_compression_gain_exist2 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[62];
	lds R24,_SPI_data_buffer+62
	andi R24,1
	sts _RAW_compression_gain_exist2,R24
	.dbline 3151
; 	   	  RAW_dynamic_range_gain2 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[79];
	lds R24,_SPI_data_buffer+79
	andi R24,255
	sts _RAW_dynamic_range_gain2,R24
	.dbline 3152
; 	   	  RAW_compression_gain2 = COMPRESSION_GAIN_MASK & SPI_data_buffer[78];
	lds R24,_SPI_data_buffer+78
	andi R24,255
	sts _RAW_compression_gain2,R24
	.dbline 3153
; 	   	  }
L773:
	.dbline 3154
; 	   if (RAW_audio_production_info2 != 0){
	lds R2,_RAW_audio_production_info2
	tst R2
	breq L782
X367:
	.dbline 3154
	.dbline 3156
; 	   	  // audio production information
; 		  RAW_DD_mix_level2 = MIX_LEVEL_MASK & SPI_data_buffer[30];
	lds R24,_SPI_data_buffer+30
	andi R24,62
	sts _RAW_DD_mix_level2,R24
	.dbline 3157
; 	   	  RAW_DD_room_type2 = ROOM_TYPE_MASK & SPI_data_buffer[30];
	lds R24,_SPI_data_buffer+30
	andi R24,192
	sts _RAW_DD_room_type2,R24
	.dbline 3158
; 	   	  }
L782:
	.dbline 3159
; 	   }
L744:
	.dbline 3160
; 	if (ProgramNumber == NO3){
	lds R24,_ProgramNumber
	cpi R24,51
	breq X395
	xjmp L786
X395:
X368:
	.dbline 3160
	.dbline 3161
; 	   RAW_DD_dialogue_normalization3 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[17];
	lds R24,_SPI_data_buffer+17
	andi R24,31
	sts _RAW_DD_dialogue_normalization3,R24
	.dbline 3162
; 	   RAW_dolby_bitstream_mode3 = BITSTREAM_MODE_MASK & SPI_data_buffer[16];
	lds R24,_SPI_data_buffer+16
	andi R24,112
	sts _RAW_dolby_bitstream_mode3,R24
	.dbline 3163
; 	   RAW_center_mixlevel3 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[16];
	lds R24,_SPI_data_buffer+16
	andi R24,12
	sts _RAW_center_mixlevel3,R24
	.dbline 3164
; 	   RAW_surround_mixlevel3 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[16];
	lds R24,_SPI_data_buffer+16
	andi R24,3
	sts _RAW_surround_mixlevel3,R24
	.dbline 3165
; 	   RAW_rf_overmodulation3 = RF_OVERMODULATION_MASK & SPI_data_buffer[33];
	lds R24,_SPI_data_buffer+33
	andi R24,128
	sts _RAW_rf_overmodulation3,R24
	.dbline 3166
; 	   RAW_dolby_surround_mode3 = SURROUND_MODE_MASK & SPI_data_buffer[33];
	lds R24,_SPI_data_buffer+33
	andi R24,64
	sts _RAW_dolby_surround_mode3,R24
	.dbline 3168
; 	   
; 	   RAW_begin_gain3_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[96];
	lds R24,_SPI_data_buffer+96
	andi R24,255
	sts _RAW_begin_gain3_1,R24
	.dbline 3169
; 	   RAW_begin_gain3_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[97];
	lds R24,_SPI_data_buffer+97
	andi R24,3
	sts _RAW_begin_gain3_2,R24
	.dbline 3171
; 	   
; 	   RAW_end_gain3_1 = END_GAIN_MASK1 & SPI_data_buffer[114];
	lds R24,_SPI_data_buffer+114
	andi R24,255
	sts _RAW_end_gain3_1,R24
	.dbline 3172
; 	   RAW_end_gain3_2 = END_GAIN_MASK2 & SPI_data_buffer[115];
	lds R24,_SPI_data_buffer+115
	andi R24,3
	sts _RAW_end_gain3_2,R24
	.dbline 3174
; 	   
; 	   RAW_audio_production_info3 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[32];
	lds R24,_SPI_data_buffer+32
	andi R24,1
	sts _RAW_audio_production_info3,R24
	.dbline 3175
; 	   RAW_extra_bitstream_mode1_3 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[48];
	lds R24,_SPI_data_buffer+48
	andi R24,128
	sts _RAW_extra_bitstream_mode1_3,R24
	.dbline 3176
; 	   RAW_extra_bitstream_mode2_3 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[64];
	lds R24,_SPI_data_buffer+64
	andi R24,128
	sts _RAW_extra_bitstream_mode2_3,R24
	.dbline 3178
; 	   
; 	   RAW_original_bitstream3 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[65];
	lds R24,_SPI_data_buffer+65
	andi R24,64
	sts _RAW_original_bitstream3,R24
	.dbline 3179
; 	   RAW_copyright3 = COPYRIGHT_MASK & SPI_data_buffer[65];
	lds R24,_SPI_data_buffer+65
	andi R24,32
	sts _RAW_copyright3,R24
	.dbline 3180
; 	   RAW_DC_highpass_filter3 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[65];
	lds R24,_SPI_data_buffer+65
	andi R24,16
	sts _RAW_DC_highpass_filter3,R24
	.dbline 3181
; 	   RAW_bandwidth_lowpass_filter3 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[65];
	lds R24,_SPI_data_buffer+65
	andi R24,8
	sts _RAW_bandwidth_lowpass_filter3,R24
	.dbline 3182
; 	   RAW_LFE_lowpass_filter3 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[65];
	lds R24,_SPI_data_buffer+65
	andi R24,4
	sts _RAW_LFE_lowpass_filter3,R24
	.dbline 3183
; 	   RAW_surround_3db_attn3 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[65];
	lds R24,_SPI_data_buffer+65
	andi R24,2
	sts _RAW_surround_3db_attn3,R24
	.dbline 3184
; 	   RAW_surround_90_phase_shift3 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[65];
	lds R24,_SPI_data_buffer+65
	andi R24,1
	sts _RAW_surround_90_phase_shift3,R24
	.dbline 3187
; 		  
; 	   
; 	   if (RAW_extra_bitstream_mode1_3 != 0){
	lds R2,_RAW_extra_bitstream_mode1_3
	tst R2
	breq L808
X369:
	.dbline 3187
	.dbline 3189
; 	   	  // bitstream information
; 		  RAW_DD_lt_rt_surround_mix3 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[48];
	lds R24,_SPI_data_buffer+48
	andi R24,56
	sts _RAW_DD_lt_rt_surround_mix3,R24
	.dbline 3190
; 	   	  RAW_DD_lt_rt_center_mix3 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[48];
	lds R24,_SPI_data_buffer+48
	andi R24,7
	sts _RAW_DD_lt_rt_center_mix3,R24
	.dbline 3191
; 	   	  RAW_DD_stereo_downmix3 = STEREO_DOWNMIX_MASK & SPI_data_buffer[49];
	lds R24,_SPI_data_buffer+49
	andi R24,192
	sts _RAW_DD_stereo_downmix3,R24
	.dbline 3192
; 	   	  RAW_DD_lo_ro_center_mix3 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[49];
	lds R24,_SPI_data_buffer+49
	andi R24,7
	sts _RAW_DD_lo_ro_center_mix3,R24
	.dbline 3193
; 	   	  RAW_DD_lo_ro_surround_mix3 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[49];
	lds R24,_SPI_data_buffer+49
	andi R24,56
	sts _RAW_DD_lo_ro_surround_mix3,R24
	.dbline 3194
; 	   	  }
L808:
	.dbline 3195
; 	   if (RAW_extra_bitstream_mode2_3 != 0){
	lds R2,_RAW_extra_bitstream_mode2_3
	tst R2
	breq L815
X370:
	.dbline 3195
	.dbline 3197
; 	   	  // bitstream #2 information
; 		  RAW_dolby_surround_ex3 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[64];
	lds R24,_SPI_data_buffer+64
	andi R24,96
	sts _RAW_dolby_surround_ex3,R24
	.dbline 3198
; 	   	  RAW_dolby_headphone3 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[64];
	lds R24,_SPI_data_buffer+64
	andi R24,24
	sts _RAW_dolby_headphone3,R24
	.dbline 3199
; 	   	  RAW_ad_converter3 = AD_CONVERTER_MASK & SPI_data_buffer[64];
	lds R24,_SPI_data_buffer+64
	andi R24,4
	sts _RAW_ad_converter3,R24
	.dbline 3200
; 	   	  RAW_dynamic_range_gain_exist3 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[64];
	lds R24,_SPI_data_buffer+64
	andi R24,2
	sts _RAW_dynamic_range_gain_exist3,R24
	.dbline 3201
; 	   	  RAW_compression_gain_exist3 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[64];
	lds R24,_SPI_data_buffer+64
	andi R24,1
	sts _RAW_compression_gain_exist3,R24
	.dbline 3202
; 	   	  RAW_dynamic_range_gain3 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[81];
	lds R24,_SPI_data_buffer+81
	andi R24,255
	sts _RAW_dynamic_range_gain3,R24
	.dbline 3203
; 	   	  RAW_compression_gain3 = COMPRESSION_GAIN_MASK & SPI_data_buffer[80];
	lds R24,_SPI_data_buffer+80
	andi R24,255
	sts _RAW_compression_gain3,R24
	.dbline 3204
; 	   	  }
L815:
	.dbline 3205
; 	   if (RAW_audio_production_info3 != 0){
	lds R2,_RAW_audio_production_info3
	tst R2
	breq L824
X371:
	.dbline 3205
	.dbline 3207
; 	   	  // audio production information
; 		  RAW_DD_mix_level3 = MIX_LEVEL_MASK & SPI_data_buffer[32];
	lds R24,_SPI_data_buffer+32
	andi R24,62
	sts _RAW_DD_mix_level3,R24
	.dbline 3208
; 	   	  RAW_DD_room_type3 = ROOM_TYPE_MASK & SPI_data_buffer[32];
	lds R24,_SPI_data_buffer+32
	andi R24,192
	sts _RAW_DD_room_type3,R24
	.dbline 3209
; 	   	  }
L824:
	.dbline 3210
; 	   }
L786:
	.dbline 3211
; 	if (ProgramNumber == NO4){
	lds R24,_ProgramNumber
	cpi R24,52
	breq X396
	xjmp L828
X396:
X372:
	.dbline 3211
	.dbline 3212
; 	   RAW_DD_dialogue_normalization4 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[19];
	lds R24,_SPI_data_buffer+19
	andi R24,31
	sts _RAW_DD_dialogue_normalization4,R24
	.dbline 3213
; 	   RAW_dolby_bitstream_mode4 = BITSTREAM_MODE_MASK & SPI_data_buffer[18];
	lds R24,_SPI_data_buffer+18
	andi R24,112
	sts _RAW_dolby_bitstream_mode4,R24
	.dbline 3214
; 	   RAW_center_mixlevel4 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[18];
	lds R24,_SPI_data_buffer+18
	andi R24,12
	sts _RAW_center_mixlevel4,R24
	.dbline 3215
; 	   RAW_surround_mixlevel4 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[18];
	lds R24,_SPI_data_buffer+18
	andi R24,3
	sts _RAW_surround_mixlevel4,R24
	.dbline 3216
; 	   RAW_rf_overmodulation4 = RF_OVERMODULATION_MASK & SPI_data_buffer[35];
	lds R24,_SPI_data_buffer+35
	andi R24,128
	sts _RAW_rf_overmodulation4,R24
	.dbline 3217
; 	   RAW_dolby_surround_mode4 = SURROUND_MODE_MASK & SPI_data_buffer[35];
	lds R24,_SPI_data_buffer+35
	andi R24,64
	sts _RAW_dolby_surround_mode4,R24
	.dbline 3219
; 	    
; 	   RAW_begin_gain4_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[98];
	lds R24,_SPI_data_buffer+98
	andi R24,255
	sts _RAW_begin_gain4_1,R24
	.dbline 3220
; 	   RAW_begin_gain4_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[99];
	lds R24,_SPI_data_buffer+99
	andi R24,3
	sts _RAW_begin_gain4_2,R24
	.dbline 3222
; 	   
; 	   RAW_end_gain4_1 = END_GAIN_MASK1 & SPI_data_buffer[116];
	lds R24,_SPI_data_buffer+116
	andi R24,255
	sts _RAW_end_gain4_1,R24
	.dbline 3223
; 	   RAW_end_gain4_2 = END_GAIN_MASK2 & SPI_data_buffer[117];
	lds R24,_SPI_data_buffer+117
	andi R24,3
	sts _RAW_end_gain4_2,R24
	.dbline 3225
; 	   
; 	   RAW_extra_bitstream_mode1_4 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[50];
	lds R24,_SPI_data_buffer+50
	andi R24,128
	sts _RAW_extra_bitstream_mode1_4,R24
	.dbline 3226
; 	   RAW_extra_bitstream_mode2_4 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[66];
	lds R24,_SPI_data_buffer+66
	andi R24,128
	sts _RAW_extra_bitstream_mode2_4,R24
	.dbline 3227
; 	   RAW_audio_production_info4 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[34];
	lds R24,_SPI_data_buffer+34
	andi R24,1
	sts _RAW_audio_production_info4,R24
	.dbline 3229
;   
;    	   RAW_original_bitstream4 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[67];
	lds R24,_SPI_data_buffer+67
	andi R24,64
	sts _RAW_original_bitstream4,R24
	.dbline 3230
; 	   RAW_copyright4 = COPYRIGHT_MASK & SPI_data_buffer[67];
	lds R24,_SPI_data_buffer+67
	andi R24,32
	sts _RAW_copyright4,R24
	.dbline 3231
; 	   RAW_DC_highpass_filter4 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[67];
	lds R24,_SPI_data_buffer+67
	andi R24,16
	sts _RAW_DC_highpass_filter4,R24
	.dbline 3232
; 	   RAW_bandwidth_lowpass_filter4 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[67];
	lds R24,_SPI_data_buffer+67
	andi R24,8
	sts _RAW_bandwidth_lowpass_filter4,R24
	.dbline 3233
; 	   RAW_LFE_lowpass_filter4 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[67];
	lds R24,_SPI_data_buffer+67
	andi R24,4
	sts _RAW_LFE_lowpass_filter4,R24
	.dbline 3234
; 	   RAW_surround_3db_attn4 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[67];
	lds R24,_SPI_data_buffer+67
	andi R24,2
	sts _RAW_surround_3db_attn4,R24
	.dbline 3235
; 	   RAW_surround_90_phase_shift4 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[67];
	lds R24,_SPI_data_buffer+67
	andi R24,1
	sts _RAW_surround_90_phase_shift4,R24
	.dbline 3237
; 	   	  
; 	   if (RAW_extra_bitstream_mode1_4 != 0){
	lds R2,_RAW_extra_bitstream_mode1_4
	tst R2
	breq L850
X373:
	.dbline 3237
	.dbline 3239
; 	   	  // bitstream information
; 		  RAW_DD_lt_rt_surround_mix4 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[50];
	lds R24,_SPI_data_buffer+50
	andi R24,56
	sts _RAW_DD_lt_rt_surround_mix4,R24
	.dbline 3240
; 	   	  RAW_DD_lt_rt_center_mix4 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[50];
	lds R24,_SPI_data_buffer+50
	andi R24,7
	sts _RAW_DD_lt_rt_center_mix4,R24
	.dbline 3241
; 	   	  RAW_DD_stereo_downmix4 = STEREO_DOWNMIX_MASK & SPI_data_buffer[51];
	lds R24,_SPI_data_buffer+51
	andi R24,192
	sts _RAW_DD_stereo_downmix4,R24
	.dbline 3242
; 	   	  RAW_DD_lo_ro_center_mix4 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[51];
	lds R24,_SPI_data_buffer+51
	andi R24,7
	sts _RAW_DD_lo_ro_center_mix4,R24
	.dbline 3243
; 	   	  RAW_DD_lo_ro_surround_mix4 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[51];
	lds R24,_SPI_data_buffer+51
	andi R24,56
	sts _RAW_DD_lo_ro_surround_mix4,R24
	.dbline 3244
; 	   	  }
L850:
	.dbline 3245
; 	   if (RAW_extra_bitstream_mode2_4 != 0){
	lds R2,_RAW_extra_bitstream_mode2_4
	tst R2
	breq L857
X374:
	.dbline 3245
	.dbline 3247
; 	   	  // bitstream #2 information
; 		  RAW_dolby_surround_ex4 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[66];
	lds R24,_SPI_data_buffer+66
	andi R24,96
	sts _RAW_dolby_surround_ex4,R24
	.dbline 3248
; 	   	  RAW_dolby_headphone4 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[66];
	lds R24,_SPI_data_buffer+66
	andi R24,24
	sts _RAW_dolby_headphone4,R24
	.dbline 3249
; 	   	  RAW_ad_converter4 = AD_CONVERTER_MASK & SPI_data_buffer[66];
	lds R24,_SPI_data_buffer+66
	andi R24,4
	sts _RAW_ad_converter4,R24
	.dbline 3250
; 	   	  RAW_dynamic_range_gain_exist4 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[66];
	lds R24,_SPI_data_buffer+66
	andi R24,2
	sts _RAW_dynamic_range_gain_exist4,R24
	.dbline 3251
; 	   	  RAW_compression_gain_exist4 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[66];
	lds R24,_SPI_data_buffer+66
	andi R24,1
	sts _RAW_compression_gain_exist4,R24
	.dbline 3252
; 	   	  RAW_dynamic_range_gain4 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[83];
	lds R24,_SPI_data_buffer+83
	andi R24,255
	sts _RAW_dynamic_range_gain4,R24
	.dbline 3253
; 	   	  RAW_compression_gain4 = COMPRESSION_GAIN_MASK & SPI_data_buffer[82];
	lds R24,_SPI_data_buffer+82
	andi R24,255
	sts _RAW_compression_gain4,R24
	.dbline 3254
; 	   	  }
L857:
	.dbline 3255
; 	   if (RAW_audio_production_info4 != 0){
	lds R2,_RAW_audio_production_info4
	tst R2
	breq L866
X375:
	.dbline 3255
	.dbline 3257
; 	   	  // audio production information
; 		  RAW_DD_mix_level4 = MIX_LEVEL_MASK & SPI_data_buffer[34];
	lds R24,_SPI_data_buffer+34
	andi R24,62
	sts _RAW_DD_mix_level4,R24
	.dbline 3258
; 	   	  RAW_DD_room_type4 = ROOM_TYPE_MASK & SPI_data_buffer[34];
	lds R24,_SPI_data_buffer+34
	andi R24,192
	sts _RAW_DD_room_type4,R24
	.dbline 3259
; 	   	  }
L866:
	.dbline 3260
; 	   }
L828:
	.dbline 3261
; 	if (ProgramNumber == NO5){
	lds R24,_ProgramNumber
	cpi R24,53
	breq X397
	xjmp L870
X397:
X376:
	.dbline 3261
	.dbline 3262
; 	   RAW_DD_dialogue_normalization5 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[21];
	lds R24,_SPI_data_buffer+21
	andi R24,31
	sts _RAW_DD_dialogue_normalization5,R24
	.dbline 3263
; 	   RAW_dolby_bitstream_mode5 = BITSTREAM_MODE_MASK & SPI_data_buffer[20];
	lds R24,_SPI_data_buffer+20
	andi R24,112
	sts _RAW_dolby_bitstream_mode5,R24
	.dbline 3264
; 	   RAW_center_mixlevel5 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[20];
	lds R24,_SPI_data_buffer+20
	andi R24,12
	sts _RAW_center_mixlevel5,R24
	.dbline 3265
; 	   RAW_surround_mixlevel5 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[20];
	lds R24,_SPI_data_buffer+20
	andi R24,3
	sts _RAW_surround_mixlevel5,R24
	.dbline 3266
; 	   RAW_rf_overmodulation5 = RF_OVERMODULATION_MASK & SPI_data_buffer[37];
	lds R24,_SPI_data_buffer+37
	andi R24,128
	sts _RAW_rf_overmodulation5,R24
	.dbline 3267
; 	   RAW_dolby_surround_mode5 = SURROUND_MODE_MASK & SPI_data_buffer[37];
	lds R24,_SPI_data_buffer+37
	andi R24,64
	sts _RAW_dolby_surround_mode5,R24
	.dbline 3269
; 	   
; 	   RAW_begin_gain5_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[100];
	lds R24,_SPI_data_buffer+100
	andi R24,255
	sts _RAW_begin_gain5_1,R24
	.dbline 3270
; 	   RAW_begin_gain5_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[101];
	lds R24,_SPI_data_buffer+101
	andi R24,3
	sts _RAW_begin_gain5_2,R24
	.dbline 3272
; 	   
; 	   RAW_end_gain5_1 = END_GAIN_MASK1 & SPI_data_buffer[118];
	lds R24,_SPI_data_buffer+118
	andi R24,255
	sts _RAW_end_gain5_1,R24
	.dbline 3273
; 	   RAW_end_gain5_2 = END_GAIN_MASK2 & SPI_data_buffer[119];
	lds R24,_SPI_data_buffer+119
	andi R24,3
	sts _RAW_end_gain5_2,R24
	.dbline 3275
; 	   
; 	   RAW_audio_production_info5 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[36];
	lds R24,_SPI_data_buffer+36
	andi R24,1
	sts _RAW_audio_production_info5,R24
	.dbline 3276
; 	   RAW_extra_bitstream_mode1_5 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[52];
	lds R24,_SPI_data_buffer+52
	andi R24,128
	sts _RAW_extra_bitstream_mode1_5,R24
	.dbline 3277
; 	   RAW_extra_bitstream_mode2_5 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[68];
	lds R24,_SPI_data_buffer+68
	andi R24,128
	sts _RAW_extra_bitstream_mode2_5,R24
	.dbline 3279
; 	   
; 	   RAW_original_bitstream5 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[69];
	lds R24,_SPI_data_buffer+69
	andi R24,64
	sts _RAW_original_bitstream5,R24
	.dbline 3280
; 	   RAW_copyright5 = COPYRIGHT_MASK & SPI_data_buffer[69];
	lds R24,_SPI_data_buffer+69
	andi R24,32
	sts _RAW_copyright5,R24
	.dbline 3281
; 	   RAW_DC_highpass_filter5 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[69];
	lds R24,_SPI_data_buffer+69
	andi R24,16
	sts _RAW_DC_highpass_filter5,R24
	.dbline 3282
; 	   RAW_bandwidth_lowpass_filter5 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[69];
	lds R24,_SPI_data_buffer+69
	andi R24,8
	sts _RAW_bandwidth_lowpass_filter5,R24
	.dbline 3283
; 	   RAW_LFE_lowpass_filter5 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[69];
	lds R24,_SPI_data_buffer+69
	andi R24,4
	sts _RAW_LFE_lowpass_filter5,R24
	.dbline 3284
; 	   RAW_surround_3db_attn5 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[69];
	lds R24,_SPI_data_buffer+69
	andi R24,2
	sts _RAW_surround_3db_attn5,R24
	.dbline 3285
; 	   RAW_surround_90_phase_shift5 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[69];
	lds R24,_SPI_data_buffer+69
	andi R24,1
	sts _RAW_surround_90_phase_shift5,R24
	.dbline 3287
; 	   
; 	   if (RAW_extra_bitstream_mode1_5 != 0){
	lds R2,_RAW_extra_bitstream_mode1_5
	tst R2
	breq L892
X377:
	.dbline 3287
	.dbline 3289
; 	   	  // bitstream information
; 		  RAW_DD_lt_rt_surround_mix5 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[52];
	lds R24,_SPI_data_buffer+52
	andi R24,56
	sts _RAW_DD_lt_rt_surround_mix5,R24
	.dbline 3290
; 	   	  RAW_DD_lt_rt_center_mix5 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[52];
	lds R24,_SPI_data_buffer+52
	andi R24,7
	sts _RAW_DD_lt_rt_center_mix5,R24
	.dbline 3291
; 	   	  RAW_DD_stereo_downmix5 = STEREO_DOWNMIX_MASK & SPI_data_buffer[53];
	lds R24,_SPI_data_buffer+53
	andi R24,192
	sts _RAW_DD_stereo_downmix5,R24
	.dbline 3292
; 	   	  RAW_DD_lo_ro_center_mix5 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[53];
	lds R24,_SPI_data_buffer+53
	andi R24,7
	sts _RAW_DD_lo_ro_center_mix5,R24
	.dbline 3293
; 	   	  RAW_DD_lo_ro_surround_mix5 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[53];
	lds R24,_SPI_data_buffer+53
	andi R24,56
	sts _RAW_DD_lo_ro_surround_mix5,R24
	.dbline 3294
; 	   	  }
L892:
	.dbline 3295
; 	   if (RAW_extra_bitstream_mode2_5 != 0){
	lds R2,_RAW_extra_bitstream_mode2_5
	tst R2
	breq L899
X378:
	.dbline 3295
	.dbline 3297
; 	   	  // bitstream #2 information
; 		  RAW_dolby_surround_ex5 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[68];
	lds R24,_SPI_data_buffer+68
	andi R24,96
	sts _RAW_dolby_surround_ex5,R24
	.dbline 3298
; 	   	  RAW_dolby_headphone5 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[68];
	lds R24,_SPI_data_buffer+68
	andi R24,24
	sts _RAW_dolby_headphone5,R24
	.dbline 3299
; 	   	  RAW_ad_converter5 = AD_CONVERTER_MASK & SPI_data_buffer[68];
	lds R24,_SPI_data_buffer+68
	andi R24,4
	sts _RAW_ad_converter5,R24
	.dbline 3300
; 	   	  RAW_dynamic_range_gain_exist5 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[68];
	lds R24,_SPI_data_buffer+68
	andi R24,2
	sts _RAW_dynamic_range_gain_exist5,R24
	.dbline 3301
; 	   	  RAW_compression_gain_exist5 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[68];
	lds R24,_SPI_data_buffer+68
	andi R24,1
	sts _RAW_compression_gain_exist5,R24
	.dbline 3302
; 	   	  RAW_dynamic_range_gain5 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[85];
	lds R24,_SPI_data_buffer+85
	andi R24,255
	sts _RAW_dynamic_range_gain5,R24
	.dbline 3303
; 	   	  RAW_compression_gain5 = COMPRESSION_GAIN_MASK & SPI_data_buffer[84];
	lds R24,_SPI_data_buffer+84
	andi R24,255
	sts _RAW_compression_gain5,R24
	.dbline 3304
; 	   	  }
L899:
	.dbline 3305
; 	   if (RAW_audio_production_info5 != 0){
	lds R2,_RAW_audio_production_info5
	tst R2
	breq L908
X379:
	.dbline 3305
	.dbline 3307
; 	   	  // audio production information
; 		  RAW_DD_mix_level5 = MIX_LEVEL_MASK & SPI_data_buffer[36];
	lds R24,_SPI_data_buffer+36
	andi R24,62
	sts _RAW_DD_mix_level5,R24
	.dbline 3308
; 	   	  RAW_DD_room_type5 = ROOM_TYPE_MASK & SPI_data_buffer[36];
	lds R24,_SPI_data_buffer+36
	andi R24,192
	sts _RAW_DD_room_type5,R24
	.dbline 3309
; 	   	  }
L908:
	.dbline 3310
; 	   }
L870:
	.dbline 3311
; 	if (ProgramNumber == NO6){
	lds R24,_ProgramNumber
	cpi R24,54
	breq X398
	xjmp L912
X398:
X380:
	.dbline 3311
	.dbline 3312
; 	   RAW_DD_dialogue_normalization6 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[23];
	lds R24,_SPI_data_buffer+23
	andi R24,31
	sts _RAW_DD_dialogue_normalization6,R24
	.dbline 3313
; 	   RAW_dolby_bitstream_mode6 = BITSTREAM_MODE_MASK & SPI_data_buffer[22];
	lds R24,_SPI_data_buffer+22
	andi R24,112
	sts _RAW_dolby_bitstream_mode6,R24
	.dbline 3314
; 	   RAW_center_mixlevel6 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[22];
	lds R24,_SPI_data_buffer+22
	andi R24,12
	sts _RAW_center_mixlevel6,R24
	.dbline 3315
; 	   RAW_surround_mixlevel6 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[22];
	lds R24,_SPI_data_buffer+22
	andi R24,3
	sts _RAW_surround_mixlevel6,R24
	.dbline 3316
; 	   RAW_rf_overmodulation6 = RF_OVERMODULATION_MASK & SPI_data_buffer[39];
	lds R24,_SPI_data_buffer+39
	andi R24,128
	sts _RAW_rf_overmodulation6,R24
	.dbline 3317
; 	   RAW_dolby_surround_mode6 = SURROUND_MODE_MASK & SPI_data_buffer[39];
	lds R24,_SPI_data_buffer+39
	andi R24,64
	sts _RAW_dolby_surround_mode6,R24
	.dbline 3319
; 	   
; 	   RAW_begin_gain6_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[102];
	lds R24,_SPI_data_buffer+102
	andi R24,255
	sts _RAW_begin_gain6_1,R24
	.dbline 3320
; 	   RAW_begin_gain6_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[103];
	lds R24,_SPI_data_buffer+103
	andi R24,3
	sts _RAW_begin_gain6_2,R24
	.dbline 3322
; 	   
; 	   RAW_end_gain6_1 = END_GAIN_MASK1 & SPI_data_buffer[120];
	lds R24,_SPI_data_buffer+120
	andi R24,255
	sts _RAW_end_gain6_1,R24
	.dbline 3323
; 	   RAW_end_gain6_2 = END_GAIN_MASK2 & SPI_data_buffer[121];
	lds R24,_SPI_data_buffer+121
	andi R24,3
	sts _RAW_end_gain6_2,R24
	.dbline 3325
; 	   
; 	   RAW_audio_production_info6 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[38];
	lds R24,_SPI_data_buffer+38
	andi R24,1
	sts _RAW_audio_production_info6,R24
	.dbline 3326
; 	   RAW_extra_bitstream_mode1_6 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[54];
	lds R24,_SPI_data_buffer+54
	andi R24,128
	sts _RAW_extra_bitstream_mode1_6,R24
	.dbline 3327
; 	   RAW_extra_bitstream_mode2_6 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[70];
	lds R24,_SPI_data_buffer+70
	andi R24,128
	sts _RAW_extra_bitstream_mode2_6,R24
	.dbline 3329
; 	   
; 	   RAW_original_bitstream6 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[71];
	lds R24,_SPI_data_buffer+71
	andi R24,64
	sts _RAW_original_bitstream6,R24
	.dbline 3330
; 	   RAW_copyright6 = COPYRIGHT_MASK & SPI_data_buffer[71];
	lds R24,_SPI_data_buffer+71
	andi R24,32
	sts _RAW_copyright6,R24
	.dbline 3331
; 	   RAW_DC_highpass_filter6 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[71];
	lds R24,_SPI_data_buffer+71
	andi R24,16
	sts _RAW_DC_highpass_filter6,R24
	.dbline 3332
; 	   RAW_bandwidth_lowpass_filter6 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[71];
	lds R24,_SPI_data_buffer+71
	andi R24,8
	sts _RAW_bandwidth_lowpass_filter6,R24
	.dbline 3333
; 	   RAW_LFE_lowpass_filter6 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[71];
	lds R24,_SPI_data_buffer+71
	andi R24,4
	sts _RAW_LFE_lowpass_filter6,R24
	.dbline 3334
; 	   RAW_surround_3db_attn6 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[71];
	lds R24,_SPI_data_buffer+71
	andi R24,2
	sts _RAW_surround_3db_attn6,R24
	.dbline 3335
; 	   RAW_surround_90_phase_shift6 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[71];
	lds R24,_SPI_data_buffer+71
	andi R24,1
	sts _RAW_surround_90_phase_shift6,R24
	.dbline 3337
; 		
; 	   if (RAW_extra_bitstream_mode1_6 != 0){
	lds R2,_RAW_extra_bitstream_mode1_6
	tst R2
	breq L934
X381:
	.dbline 3337
	.dbline 3339
; 	   	  // bitstream information
; 		  RAW_DD_lt_rt_surround_mix6 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[54];
	lds R24,_SPI_data_buffer+54
	andi R24,56
	sts _RAW_DD_lt_rt_surround_mix6,R24
	.dbline 3340
; 	   	  RAW_DD_lt_rt_center_mix6 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[54];
	lds R24,_SPI_data_buffer+54
	andi R24,7
	sts _RAW_DD_lt_rt_center_mix6,R24
	.dbline 3341
; 	   	  RAW_DD_stereo_downmix6 = STEREO_DOWNMIX_MASK & SPI_data_buffer[55];
	lds R24,_SPI_data_buffer+55
	andi R24,192
	sts _RAW_DD_stereo_downmix6,R24
	.dbline 3342
; 	   	  RAW_DD_lo_ro_center_mix6 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[55];
	lds R24,_SPI_data_buffer+55
	andi R24,7
	sts _RAW_DD_lo_ro_center_mix6,R24
	.dbline 3343
; 	   	  RAW_DD_lo_ro_surround_mix6 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[55];
	lds R24,_SPI_data_buffer+55
	andi R24,56
	sts _RAW_DD_lo_ro_surround_mix6,R24
	.dbline 3344
; 	   	  }
L934:
	.dbline 3345
; 	   if (RAW_extra_bitstream_mode2_6 != 0){
	lds R2,_RAW_extra_bitstream_mode2_6
	tst R2
	breq L941
X382:
	.dbline 3345
	.dbline 3347
; 	   	  // bitstream #2 information
; 		  RAW_dolby_surround_ex6 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[70];
	lds R24,_SPI_data_buffer+70
	andi R24,96
	sts _RAW_dolby_surround_ex6,R24
	.dbline 3348
; 	   	  RAW_dolby_headphone6 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[70];
	lds R24,_SPI_data_buffer+70
	andi R24,24
	sts _RAW_dolby_headphone6,R24
	.dbline 3349
; 	   	  RAW_ad_converter6 = AD_CONVERTER_MASK & SPI_data_buffer[70];
	lds R24,_SPI_data_buffer+70
	andi R24,4
	sts _RAW_ad_converter6,R24
	.dbline 3350
; 	   	  RAW_dynamic_range_gain_exist6 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[70];
	lds R24,_SPI_data_buffer+70
	andi R24,2
	sts _RAW_dynamic_range_gain_exist6,R24
	.dbline 3351
; 	   	  RAW_compression_gain_exist6 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[70];
	lds R24,_SPI_data_buffer+70
	andi R24,1
	sts _RAW_compression_gain_exist6,R24
	.dbline 3352
; 	   	  RAW_dynamic_range_gain6 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[87];
	lds R24,_SPI_data_buffer+87
	andi R24,255
	sts _RAW_dynamic_range_gain6,R24
	.dbline 3353
; 	   	  RAW_compression_gain6 = COMPRESSION_GAIN_MASK & SPI_data_buffer[86];
	lds R24,_SPI_data_buffer+86
	andi R24,255
	sts _RAW_compression_gain6,R24
	.dbline 3354
; 	   	  }
L941:
	.dbline 3355
; 	   if (RAW_audio_production_info6 != 0){
	lds R2,_RAW_audio_production_info6
	tst R2
	breq L950
X383:
	.dbline 3355
	.dbline 3357
; 	   	  // audio production information
; 		  RAW_DD_mix_level6 = MIX_LEVEL_MASK & SPI_data_buffer[38];
	lds R24,_SPI_data_buffer+38
	andi R24,62
	sts _RAW_DD_mix_level6,R24
	.dbline 3358
; 	   	  RAW_DD_room_type6 = ROOM_TYPE_MASK & SPI_data_buffer[38];
	lds R24,_SPI_data_buffer+38
	andi R24,192
	sts _RAW_DD_room_type6,R24
	.dbline 3359
; 	   	  }
L950:
	.dbline 3360
; 	   }
L912:
	.dbline 3361
; 	if (ProgramNumber == NO7){
	lds R24,_ProgramNumber
	cpi R24,55
	breq X399
	xjmp L954
X399:
X384:
	.dbline 3361
	.dbline 3362
; 	   RAW_DD_dialogue_normalization7 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[25];
	lds R24,_SPI_data_buffer+25
	andi R24,31
	sts _RAW_DD_dialogue_normalization7,R24
	.dbline 3363
; 	   RAW_dolby_bitstream_mode7 = BITSTREAM_MODE_MASK & SPI_data_buffer[24];
	lds R24,_SPI_data_buffer+24
	andi R24,112
	sts _RAW_dolby_bitstream_mode7,R24
	.dbline 3364
; 	   RAW_center_mixlevel7 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[24];
	lds R24,_SPI_data_buffer+24
	andi R24,12
	sts _RAW_center_mixlevel7,R24
	.dbline 3365
; 	   RAW_surround_mixlevel7 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[24];
	lds R24,_SPI_data_buffer+24
	andi R24,3
	sts _RAW_surround_mixlevel7,R24
	.dbline 3366
; 	   RAW_rf_overmodulation7 = RF_OVERMODULATION_MASK & SPI_data_buffer[41];
	lds R24,_SPI_data_buffer+41
	andi R24,128
	sts _RAW_rf_overmodulation7,R24
	.dbline 3367
; 	   RAW_dolby_surround_mode7 = SURROUND_MODE_MASK & SPI_data_buffer[41];
	lds R24,_SPI_data_buffer+41
	andi R24,64
	sts _RAW_dolby_surround_mode7,R24
	.dbline 3369
; 	   
; 	   RAW_begin_gain7_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[104];
	lds R24,_SPI_data_buffer+104
	andi R24,255
	sts _RAW_begin_gain7_1,R24
	.dbline 3370
; 	   RAW_begin_gain7_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[105];
	lds R24,_SPI_data_buffer+105
	andi R24,3
	sts _RAW_begin_gain7_2,R24
	.dbline 3372
; 	   
; 	   RAW_end_gain7_1 = END_GAIN_MASK1 & SPI_data_buffer[122];
	lds R24,_SPI_data_buffer+122
	andi R24,255
	sts _RAW_end_gain7_1,R24
	.dbline 3373
; 	   RAW_end_gain7_2 = END_GAIN_MASK2 & SPI_data_buffer[123];
	lds R24,_SPI_data_buffer+123
	andi R24,3
	sts _RAW_end_gain7_2,R24
	.dbline 3375
; 	   
; 	   RAW_audio_production_info7 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[40];
	lds R24,_SPI_data_buffer+40
	andi R24,1
	sts _RAW_audio_production_info7,R24
	.dbline 3376
; 	   RAW_extra_bitstream_mode1_7 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[56];
	lds R24,_SPI_data_buffer+56
	andi R24,128
	sts _RAW_extra_bitstream_mode1_7,R24
	.dbline 3377
; 	   RAW_extra_bitstream_mode2_7 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[72];
	lds R24,_SPI_data_buffer+72
	andi R24,128
	sts _RAW_extra_bitstream_mode2_7,R24
	.dbline 3379
; 	   
; 	   RAW_original_bitstream7 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[73];
	lds R24,_SPI_data_buffer+73
	andi R24,64
	sts _RAW_original_bitstream7,R24
	.dbline 3380
; 	   RAW_copyright7 = COPYRIGHT_MASK & SPI_data_buffer[73];
	lds R24,_SPI_data_buffer+73
	andi R24,32
	sts _RAW_copyright7,R24
	.dbline 3381
; 	   RAW_DC_highpass_filter7 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[73];
	lds R24,_SPI_data_buffer+73
	andi R24,16
	sts _RAW_DC_highpass_filter7,R24
	.dbline 3382
; 	   RAW_bandwidth_lowpass_filter7 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[73];
	lds R24,_SPI_data_buffer+73
	andi R24,8
	sts _RAW_bandwidth_lowpass_filter7,R24
	.dbline 3383
; 	   RAW_LFE_lowpass_filter7 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[73];
	lds R24,_SPI_data_buffer+73
	andi R24,4
	sts _RAW_LFE_lowpass_filter7,R24
	.dbline 3384
; 	   RAW_surround_3db_attn7 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[73];
	lds R24,_SPI_data_buffer+73
	andi R24,2
	sts _RAW_surround_3db_attn7,R24
	.dbline 3385
; 	   RAW_surround_90_phase_shift7 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[73];
	lds R24,_SPI_data_buffer+73
	andi R24,1
	sts _RAW_surround_90_phase_shift7,R24
	.dbline 3387
; 	   
; 	   if (RAW_extra_bitstream_mode1_7 != 0){
	lds R2,_RAW_extra_bitstream_mode1_7
	tst R2
	breq L976
X385:
	.dbline 3387
	.dbline 3389
; 	   	  // bitstream information
; 		  RAW_DD_lt_rt_surround_mix7 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[56];
	lds R24,_SPI_data_buffer+56
	andi R24,56
	sts _RAW_DD_lt_rt_surround_mix7,R24
	.dbline 3390
; 	   	  RAW_DD_lt_rt_center_mix7 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[56];
	lds R24,_SPI_data_buffer+56
	andi R24,7
	sts _RAW_DD_lt_rt_center_mix7,R24
	.dbline 3391
; 	   	  RAW_DD_stereo_downmix7 = STEREO_DOWNMIX_MASK & SPI_data_buffer[57];
	lds R24,_SPI_data_buffer+57
	andi R24,192
	sts _RAW_DD_stereo_downmix7,R24
	.dbline 3392
; 	   	  RAW_DD_lo_ro_center_mix7 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[57];
	lds R24,_SPI_data_buffer+57
	andi R24,7
	sts _RAW_DD_lo_ro_center_mix7,R24
	.dbline 3393
; 	   	  RAW_DD_lo_ro_surround_mix7 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[57];
	lds R24,_SPI_data_buffer+57
	andi R24,56
	sts _RAW_DD_lo_ro_surround_mix7,R24
	.dbline 3394
; 	   	  }
L976:
	.dbline 3395
; 	  if (RAW_extra_bitstream_mode2_7 != 0){
	lds R2,_RAW_extra_bitstream_mode2_7
	tst R2
	breq L983
X386:
	.dbline 3395
	.dbline 3397
; 	   	  // bitstream #2 information
; 		  RAW_dolby_surround_ex7 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[72];
	lds R24,_SPI_data_buffer+72
	andi R24,96
	sts _RAW_dolby_surround_ex7,R24
	.dbline 3398
; 	   	  RAW_dolby_headphone7 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[72];
	lds R24,_SPI_data_buffer+72
	andi R24,24
	sts _RAW_dolby_headphone7,R24
	.dbline 3399
; 	   	  RAW_ad_converter7 = AD_CONVERTER_MASK & SPI_data_buffer[72];
	lds R24,_SPI_data_buffer+72
	andi R24,4
	sts _RAW_ad_converter7,R24
	.dbline 3400
; 	   	  RAW_dynamic_range_gain_exist7 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[72];
	lds R24,_SPI_data_buffer+72
	andi R24,2
	sts _RAW_dynamic_range_gain_exist7,R24
	.dbline 3401
; 	   	  RAW_compression_gain_exist7 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[72];
	lds R24,_SPI_data_buffer+72
	andi R24,1
	sts _RAW_compression_gain_exist7,R24
	.dbline 3402
; 	   	  RAW_dynamic_range_gain7 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[89];
	lds R24,_SPI_data_buffer+89
	andi R24,255
	sts _RAW_dynamic_range_gain7,R24
	.dbline 3403
; 	   	  RAW_compression_gain7 = COMPRESSION_GAIN_MASK & SPI_data_buffer[88];
	lds R24,_SPI_data_buffer+88
	andi R24,255
	sts _RAW_compression_gain7,R24
	.dbline 3404
; 	   	  }
L983:
	.dbline 3405
; 	    if (RAW_audio_production_info7 != 0){
	lds R2,_RAW_audio_production_info7
	tst R2
	breq L992
X387:
	.dbline 3405
	.dbline 3407
; 	   	  // audio production information
; 		  RAW_DD_mix_level7 = MIX_LEVEL_MASK & SPI_data_buffer[40];
	lds R24,_SPI_data_buffer+40
	andi R24,62
	sts _RAW_DD_mix_level7,R24
	.dbline 3408
; 	   	  RAW_DD_room_type7 = ROOM_TYPE_MASK & SPI_data_buffer[40];
	lds R24,_SPI_data_buffer+40
	andi R24,192
	sts _RAW_DD_room_type7,R24
	.dbline 3409
; 	   	  }
L992:
	.dbline 3410
; 	   }
L954:
	.dbline 3411
; 	if (ProgramNumber == NO8){
	lds R24,_ProgramNumber
	cpi R24,56
	breq X400
	xjmp L996
X400:
X388:
	.dbline 3411
	.dbline 3412
; 	   RAW_DD_dialogue_normalization8 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[27];
	lds R24,_SPI_data_buffer+27
	andi R24,31
	sts _RAW_DD_dialogue_normalization8,R24
	.dbline 3413
; 	   RAW_dolby_bitstream_mode8 = BITSTREAM_MODE_MASK & SPI_data_buffer[26];
	lds R24,_SPI_data_buffer+26
	andi R24,112
	sts _RAW_dolby_bitstream_mode8,R24
	.dbline 3414
; 	   RAW_center_mixlevel8 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[26];
	lds R24,_SPI_data_buffer+26
	andi R24,12
	sts _RAW_center_mixlevel8,R24
	.dbline 3415
; 	   RAW_surround_mixlevel8 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[26];
	lds R24,_SPI_data_buffer+26
	andi R24,3
	sts _RAW_surround_mixlevel8,R24
	.dbline 3416
; 	   RAW_rf_overmodulation8 = RF_OVERMODULATION_MASK & SPI_data_buffer[43];
	lds R24,_SPI_data_buffer+43
	andi R24,128
	sts _RAW_rf_overmodulation8,R24
	.dbline 3417
; 	   RAW_dolby_surround_mode8 = SURROUND_MODE_MASK & SPI_data_buffer[43];
	lds R24,_SPI_data_buffer+43
	andi R24,64
	sts _RAW_dolby_surround_mode8,R24
	.dbline 3419
; 	   
; 	   RAW_begin_gain8_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[106];
	lds R24,_SPI_data_buffer+106
	andi R24,255
	sts _RAW_begin_gain8_1,R24
	.dbline 3420
; 	   RAW_begin_gain8_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[107];
	lds R24,_SPI_data_buffer+107
	andi R24,3
	sts _RAW_begin_gain8_2,R24
	.dbline 3422
; 	   
; 	   RAW_end_gain8_1 = END_GAIN_MASK1 & SPI_data_buffer[124];
	lds R24,_SPI_data_buffer+124
	andi R24,255
	sts _RAW_end_gain8_1,R24
	.dbline 3423
; 	   RAW_end_gain8_2 = END_GAIN_MASK2 & SPI_data_buffer[125];
	lds R24,_SPI_data_buffer+125
	andi R24,3
	sts _RAW_end_gain8_2,R24
	.dbline 3425
; 	   
; 	   RAW_audio_production_info8 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[42];
	lds R24,_SPI_data_buffer+42
	andi R24,1
	sts _RAW_audio_production_info8,R24
	.dbline 3426
; 	   RAW_extra_bitstream_mode1_8 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[58];
	lds R24,_SPI_data_buffer+58
	andi R24,128
	sts _RAW_extra_bitstream_mode1_8,R24
	.dbline 3427
; 	   RAW_extra_bitstream_mode2_8 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[74];
	lds R24,_SPI_data_buffer+74
	andi R24,128
	sts _RAW_extra_bitstream_mode2_8,R24
	.dbline 3429
; 	   
; 	   RAW_original_bitstream8 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[75];
	lds R24,_SPI_data_buffer+75
	andi R24,64
	sts _RAW_original_bitstream8,R24
	.dbline 3430
; 	   RAW_copyright8 = COPYRIGHT_MASK & SPI_data_buffer[75];
	lds R24,_SPI_data_buffer+75
	andi R24,32
	sts _RAW_copyright8,R24
	.dbline 3431
; 	   RAW_DC_highpass_filter8 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[75];
	lds R24,_SPI_data_buffer+75
	andi R24,16
	sts _RAW_DC_highpass_filter8,R24
	.dbline 3432
; 	   RAW_bandwidth_lowpass_filter8 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[75];
	lds R24,_SPI_data_buffer+75
	andi R24,8
	sts _RAW_bandwidth_lowpass_filter8,R24
	.dbline 3433
; 	   RAW_LFE_lowpass_filter8 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[75];
	lds R24,_SPI_data_buffer+75
	andi R24,4
	sts _RAW_LFE_lowpass_filter8,R24
	.dbline 3434
; 	   RAW_surround_3db_attn8 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[75];
	lds R24,_SPI_data_buffer+75
	andi R24,2
	sts _RAW_surround_3db_attn8,R24
	.dbline 3435
; 	   RAW_surround_90_phase_shift8 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[75];
	lds R24,_SPI_data_buffer+75
	andi R24,1
	sts _RAW_surround_90_phase_shift8,R24
	.dbline 3437
; 	   
; 	   if (RAW_extra_bitstream_mode1_8 != 0){
	lds R2,_RAW_extra_bitstream_mode1_8
	tst R2
	breq L1018
X389:
	.dbline 3437
	.dbline 3439
; 	   	  // bitstream information
; 		  RAW_DD_lt_rt_surround_mix8 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[58];
	lds R24,_SPI_data_buffer+58
	andi R24,56
	sts _RAW_DD_lt_rt_surround_mix8,R24
	.dbline 3440
; 	   	  RAW_DD_lt_rt_center_mix8 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[58];
	lds R24,_SPI_data_buffer+58
	andi R24,7
	sts _RAW_DD_lt_rt_center_mix8,R24
	.dbline 3441
; 	   	  RAW_DD_stereo_downmix8 = STEREO_DOWNMIX_MASK & SPI_data_buffer[59];
	lds R24,_SPI_data_buffer+59
	andi R24,192
	sts _RAW_DD_stereo_downmix8,R24
	.dbline 3442
; 	   	  RAW_DD_lo_ro_center_mix8 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[59];
	lds R24,_SPI_data_buffer+59
	andi R24,7
	sts _RAW_DD_lo_ro_center_mix8,R24
	.dbline 3443
; 	   	  RAW_DD_lo_ro_surround_mix8 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[59];
	lds R24,_SPI_data_buffer+59
	andi R24,56
	sts _RAW_DD_lo_ro_surround_mix8,R24
	.dbline 3444
; 	   	  }
L1018:
	.dbline 3445
; 	   if (RAW_extra_bitstream_mode2_8 != 0){
	lds R2,_RAW_extra_bitstream_mode2_8
	tst R2
	breq L1025
X390:
	.dbline 3445
	.dbline 3447
; 	   	  // bitstream #2 information
; 		  RAW_dolby_surround_ex8 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[74];
	lds R24,_SPI_data_buffer+74
	andi R24,96
	sts _RAW_dolby_surround_ex8,R24
	.dbline 3448
; 	   	  RAW_dolby_headphone8 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[74];
	lds R24,_SPI_data_buffer+74
	andi R24,24
	sts _RAW_dolby_headphone8,R24
	.dbline 3449
; 	   	  RAW_ad_converter8 = AD_CONVERTER_MASK & SPI_data_buffer[74];
	lds R24,_SPI_data_buffer+74
	andi R24,4
	sts _RAW_ad_converter8,R24
	.dbline 3450
; 	   	  RAW_dynamic_range_gain_exist8 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[74];
	lds R24,_SPI_data_buffer+74
	andi R24,2
	sts _RAW_dynamic_range_gain_exist8,R24
	.dbline 3451
; 	   	  RAW_compression_gain_exist8 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[74];
	lds R24,_SPI_data_buffer+74
	andi R24,1
	sts _RAW_compression_gain_exist8,R24
	.dbline 3452
; 	   	  RAW_dynamic_range_gain8 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[91];
	lds R24,_SPI_data_buffer+91
	andi R24,255
	sts _RAW_dynamic_range_gain8,R24
	.dbline 3453
; 	   	  RAW_compression_gain8 = COMPRESSION_GAIN_MASK & SPI_data_buffer[90];
	lds R24,_SPI_data_buffer+90
	andi R24,255
	sts _RAW_compression_gain8,R24
	.dbline 3454
; 	   	  }
L1025:
	.dbline 3455
; 	    if (RAW_audio_production_info8 != 0){
	lds R2,_RAW_audio_production_info8
	tst R2
	breq L1034
X391:
	.dbline 3455
	.dbline 3457
; 	   	  // audio production information
; 		  RAW_DD_mix_level8 = MIX_LEVEL_MASK & SPI_data_buffer[42];
	lds R24,_SPI_data_buffer+42
	andi R24,62
	sts _RAW_DD_mix_level8,R24
	.dbline 3458
; 	   	  RAW_DD_room_type8 = ROOM_TYPE_MASK & SPI_data_buffer[42];
	lds R24,_SPI_data_buffer+42
	andi R24,192
	sts _RAW_DD_room_type8,R24
	.dbline 3459
; 	   	  }
L1034:
	.dbline 3460
; 	   }
L996:
	.dbline 3462
; 	   
; 	RAW_DD_description1 = DESCRIPTION_MASK & SPI_data_buffer[4];
	lds R24,_SPI_data_buffer+4
	andi R24,127
	sts _RAW_DD_description1,R24
	.dbline 3463
; 	RAW_DD_description2 = DESCRIPTION_MASK & SPI_data_buffer[5];
	lds R24,_SPI_data_buffer+5
	andi R24,127
	sts _RAW_DD_description2,R24
	.dbline 3464
; 	RAW_DD_description3 = DESCRIPTION_MASK & SPI_data_buffer[6];
	lds R24,_SPI_data_buffer+6
	andi R24,127
	sts _RAW_DD_description3,R24
	.dbline 3465
; 	RAW_DD_description4 = DESCRIPTION_MASK & SPI_data_buffer[7];
	lds R24,_SPI_data_buffer+7
	andi R24,127
	sts _RAW_DD_description4,R24
	.dbline 3466
; 	RAW_DD_description5 = DESCRIPTION_MASK & SPI_data_buffer[8];
	lds R24,_SPI_data_buffer+8
	andi R24,127
	sts _RAW_DD_description5,R24
	.dbline 3467
; 	RAW_DD_description6 = DESCRIPTION_MASK & SPI_data_buffer[9];
	lds R24,_SPI_data_buffer+9
	andi R24,127
	sts _RAW_DD_description6,R24
	.dbline 3468
; 	RAW_DD_description7 = DESCRIPTION_MASK & SPI_data_buffer[10];
	lds R24,_SPI_data_buffer+10
	andi R24,127
	sts _RAW_DD_description7,R24
	.dbline 3469
; 	RAW_DD_description8 = DESCRIPTION_MASK & SPI_data_buffer[11];
	lds R24,_SPI_data_buffer+11
	andi R24,127
	sts _RAW_DD_description8,R24
	.dbline 3472
; 
; 	
;  	buffer_full = NO;
	clr R2
	sts _buffer_full,R2
	.dbline 3473
; 	buffer_count++;
	lds R24,_buffer_count
	subi R24,255    ; addi 1
	sts _buffer_count,R24
	.dbline 3475
; 	
; 	SPI_enable();
	xcall _SPI_enable
	.dbline 3476
; 	}
L695:
	.dbline -2
L694:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Metadata_translation _Metadata_translation fV
	.even
_Metadata_translation::
	st -y,R10
	st -y,R11
	.dbline -1
	.dbline 3480
; }
; /****************************************************************/
; void Metadata_translation(void)
; {
	.dbline 3481
;  Dolby_Bitstream_Format_Conversion();
	xcall _Dolby_Bitstream_Format_Conversion
	.dbline 3482
;  Dolby_Program_Configuration_Conversion();
	xcall _Dolby_Program_Configuration_Conversion
	.dbline 3483
;  Dolby_Digital_Program_Configuration_Conversion();
	xcall _Dolby_Digital_Program_Configuration_Conversion
	.dbline 3484
;  Dolby_Digital_Data_Rate_Conversion();
	xcall _Dolby_Digital_Data_Rate_Conversion
	.dbline 3485
;  Dolby_Frame_Rate_Conversion();
	xcall _Dolby_Frame_Rate_Conversion
	.dbline 3486
;  dolby_samplerate = Dolby_SampleRate_Conversion(RAW_dolby_samplerate);
	lds R16,_RAW_dolby_samplerate
	xcall _Dolby_SampleRate_Conversion
	sts _dolby_samplerate,R16
	.dbline 3487
;  bit_depth = RAW_bitstream_format;
	lds R2,_RAW_bitstream_format
	sts _bit_depth,R2
	.dbline 3489
;  
;  if (ProgramNumber == NO1){
	lds R24,_ProgramNumber
	cpi R24,49
	breq X457
	xjmp L1047
X457:
X401:
	.dbline 3489
	.dbline 3490
;  	Dolby_Dialogue_Normalization_Conversion1();
	xcall _Dolby_Dialogue_Normalization_Conversion1
	.dbline 3491
;  	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel1);
	lds R16,_RAW_center_mixlevel1
	xcall _Center_Mixlevel_Conversion
	sts _center_mixlevel,R16
	.dbline 3492
; 	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel1);
	lds R16,_RAW_surround_mixlevel1
	xcall _Surround_Mixlevel_Conversion
	mov R10,R16
	sts _surround_mixlevel,R10
	.dbline 3493
; 	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode1);
	lds R16,_RAW_dolby_bitstream_mode1
	xcall _Dolby_Bitstream_Conversion
	mov R10,R16
	sts _dolby_bitstream_mode,R10
	.dbline 3494
; 	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode1);
	lds R16,_RAW_dolby_surround_mode1
	xcall _Dolby_Surround_Conversion
	mov R10,R16
	sts _dolby_surround_mode,R10
	.dbline 3495
; 	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation1);
	lds R16,_RAW_rf_overmodulation1
	xcall _RF_Overmodulation_Conversion
	mov R10,R16
	sts _rf_overmodulation,R10
	.dbline 3496
; 	begin_gain = Begin_Gain_Conversion(RAW_begin_gain1_1, RAW_begin_gain1_2);
	lds R18,_RAW_begin_gain1_2
	lds R16,_RAW_begin_gain1_1
	xcall _Begin_Gain_Conversion
	movw R10,R16
	sts _begin_gain+1,R11
	sts _begin_gain,R10
	.dbline 3497
; 	end_gain = End_Gain_Conversion(RAW_end_gain1_1, RAW_end_gain1_2);
	lds R18,_RAW_end_gain1_2
	lds R16,_RAW_end_gain1_1
	xcall _End_Gain_Conversion
	movw R10,R16
	sts _end_gain+1,R11
	sts _end_gain,R10
	.dbline 3499
; 	
; 	original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream1);
	lds R16,_RAW_original_bitstream1
	xcall _Original_Bitstream_Conversion
	mov R10,R16
	sts _original_bitstream,R10
	.dbline 3500
; 	copyright = Copyright_Conversion(RAW_copyright1);
	lds R16,_RAW_copyright1
	xcall _Copyright_Conversion
	mov R10,R16
	sts _copyright,R10
	.dbline 3501
; 	DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter1);
	lds R16,_RAW_DC_highpass_filter1
	xcall _DC_Highpass_Filter_Conversion
	mov R10,R16
	sts _DC_highpass_filter,R10
	.dbline 3502
; 	bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter1);
	lds R16,_RAW_bandwidth_lowpass_filter1
	xcall _Bandwidth_Lowpass_Filter_Conversion
	mov R10,R16
	sts _bandwidth_lowpass_filter,R10
	.dbline 3503
; 	LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter1);
	lds R16,_RAW_LFE_lowpass_filter1
	xcall _LFE_Lowpass_Filter_Conversion
	mov R10,R16
	sts _LFE_lowpass_filter,R10
	.dbline 3504
; 	surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn1);
	lds R16,_RAW_surround_3db_attn1
	xcall _Surround_3db_Attn_Conversion
	mov R10,R16
	sts _surround_3db_attn,R10
	.dbline 3505
; 	surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift1);
	lds R16,_RAW_surround_90_phase_shift1
	xcall _Surround_Phase_Shift_Conversion
	mov R10,R16
	sts _surround_90_phase_shift,R10
	.dbline 3507
; 	   
; 	if (RAW_extra_bitstream_mode1_1 != 0){
	lds R2,_RAW_extra_bitstream_mode1_1
	tst R2
	breq L1049
X402:
	.dbline 3507
	.dbline 3508
; 	   DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix1);
	lds R16,_RAW_DD_stereo_downmix1
	xcall _Dolby_Stereo_Downmix_Conversion
	mov R10,R16
	sts _DD_stereo_downmix,R10
	.dbline 3509
; 	   if (DD_stereo_downmix != 0){
	tst R16
	breq L1051
X403:
	.dbline 3509
	.dbline 3510
; 	   	  DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix1);
	lds R16,_RAW_DD_lt_rt_surround_mix1
	xcall _Dolby_Lt_Rt_Surround_Conversion
	mov R10,R16
	sts _DD_lt_rt_surround_mix,R10
	.dbline 3511
; 	   	  DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix1);
	lds R16,_RAW_DD_lt_rt_center_mix1
	xcall _Dolby_Lt_Rt_Center_Conversion
	mov R10,R16
	sts _DD_lt_rt_center_mix,R10
	.dbline 3512
; 	   	  DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix1);
	lds R16,_RAW_DD_lo_ro_center_mix1
	xcall _Dolby_Lo_Ro_Center_Conversion
	mov R10,R16
	sts _DD_lo_ro_center_mix,R10
	.dbline 3513
; 	   	  DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix1);
	lds R16,_RAW_DD_lo_ro_surround_mix1
	xcall _Dolby_Lo_Ro_Surround_Conversion
	mov R10,R16
	sts _DD_lo_ro_surround_mix,R10
	.dbline 3514
; 		  }
	xjmp L1050
L1051:
	.dbline 3515
; 	   else{
	.dbline 3516
; 	   	  DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 3517
; 	   	  DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 3518
; 	   	  DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 3519
; 	   	  DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 3520
; 	   	  }
	.dbline 3521
; 	   }
	xjmp L1050
L1049:
	.dbline 3522
; 	else{
	.dbline 3523
; 	   DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 3524
; 	   DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 3525
; 	   DD_stereo_downmix = NOT_AVAILABLE;
	sts _DD_stereo_downmix,R24
	.dbline 3526
; 	   DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 3527
; 	   DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 3528
; 	   }
L1050:
	.dbline 3530
; 	   
; 	if (RAW_extra_bitstream_mode2_1 != 0){
	lds R2,_RAW_extra_bitstream_mode2_1
	tst R2
	breq L1053
X404:
	.dbline 3530
	.dbline 3531
; 	   dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex1);
	lds R16,_RAW_dolby_surround_ex1
	xcall _Dolby_Surround_Ex_Conversion
	mov R10,R16
	sts _dolby_surround_ex,R10
	.dbline 3532
; 	   dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone1);
	lds R16,_RAW_dolby_headphone1
	xcall _Dolby_Headphone_Conversion
	mov R10,R16
	sts _dolby_headphone,R10
	.dbline 3533
; 	   ad_converter = AD_Converter_Conversion(RAW_ad_converter1);
	lds R16,_RAW_ad_converter1
	xcall _AD_Converter_Conversion
	mov R10,R16
	sts _ad_converter,R10
	.dbline 3534
; 	   if (RAW_dynamic_range_gain_exist1 != 0)
	lds R2,_RAW_dynamic_range_gain_exist1
	tst R2
	breq L1055
X405:
	.dbline 3535
; 	   	  dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain1);
	lds R16,_RAW_dynamic_range_gain1
	xcall _Dynamic_Range_Gain_Conversion
	mov R10,R16
	sts _dynamic_range_gain,R10
	xjmp L1056
L1055:
	.dbline 3537
; 	   else
; 	   	  dynamic_range_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _dynamic_range_gain,R24
L1056:
	.dbline 3539
; 	   
; 	   if (RAW_compression_gain_exist1 != 0)
	lds R2,_RAW_compression_gain_exist1
	tst R2
	breq L1057
X406:
	.dbline 3540
; 	   	  compression_gain = Compression_Gain_Conversion(RAW_compression_gain1);
	lds R16,_RAW_compression_gain1
	xcall _Compression_Gain_Conversion
	mov R10,R16
	sts _compression_gain,R10
	xjmp L1054
L1057:
	.dbline 3542
; 	   else
; 	   	  compression_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _compression_gain,R24
	.dbline 3543
; 	   }
	xjmp L1054
L1053:
	.dbline 3544
; 	else{
	.dbline 3545
; 	   dolby_surround_ex = NOT_AVAILABLE;
	ldi R24,255
	sts _dolby_surround_ex,R24
	.dbline 3546
; 	   dolby_headphone = NOT_AVAILABLE;
	sts _dolby_headphone,R24
	.dbline 3547
; 	   ad_converter = NOT_AVAILABLE;
	sts _ad_converter,R24
	.dbline 3548
; 	   dynamic_range_gain = NOT_AVAILABLE;
	sts _dynamic_range_gain,R24
	.dbline 3549
; 	   compression_gain = NOT_AVAILABLE;
	sts _compression_gain,R24
	.dbline 3550
; 	   }
L1054:
	.dbline 3552
; 	   
; 	if (RAW_audio_production_info1 != 0){
	lds R2,_RAW_audio_production_info1
	tst R2
	breq L1059
X407:
	.dbline 3552
	.dbline 3553
; 	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level1);
	lds R16,_RAW_DD_mix_level1
	xcall _Dolby_MixLevel_Conversion
	mov R10,R16
	sts _mixlevel,R10
	.dbline 3554
; 	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type1);
	lds R16,_RAW_DD_room_type1
	xcall _Dolby_RoomType_Conversion
	mov R10,R16
	sts _room_type,R10
	.dbline 3555
; 	   }
	xjmp L1060
L1059:
	.dbline 3556
; 	else{
	.dbline 3557
; 	   mixlevel = NOT_AVAILABLE;
	ldi R24,255
	sts _mixlevel,R24
	.dbline 3558
; 	   room_type = NOT_AVAILABLE;
	sts _room_type,R24
	.dbline 3559
; 	   }	
L1060:
	.dbline 3560
; 	}
L1047:
	.dbline 3561
;  if (ProgramNumber == NO2){
	lds R24,_ProgramNumber
	cpi R24,50
	breq X458
	xjmp L1061
X458:
X408:
	.dbline 3561
	.dbline 3562
;  	Dolby_Dialogue_Normalization_Conversion2();
	xcall _Dolby_Dialogue_Normalization_Conversion2
	.dbline 3563
; 	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel2);
	lds R16,_RAW_center_mixlevel2
	xcall _Center_Mixlevel_Conversion
	mov R10,R16
	sts _center_mixlevel,R10
	.dbline 3564
; 	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel2);
	lds R16,_RAW_surround_mixlevel2
	xcall _Surround_Mixlevel_Conversion
	mov R10,R16
	sts _surround_mixlevel,R10
	.dbline 3565
; 	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode2);
	lds R16,_RAW_dolby_bitstream_mode2
	xcall _Dolby_Bitstream_Conversion
	mov R10,R16
	sts _dolby_bitstream_mode,R10
	.dbline 3566
; 	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode2);
	lds R16,_RAW_dolby_surround_mode2
	xcall _Dolby_Surround_Conversion
	mov R10,R16
	sts _dolby_surround_mode,R10
	.dbline 3567
; 	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation2);
	lds R16,_RAW_rf_overmodulation2
	xcall _RF_Overmodulation_Conversion
	mov R10,R16
	sts _rf_overmodulation,R10
	.dbline 3568
; 	begin_gain = Begin_Gain_Conversion(RAW_begin_gain2_1, RAW_begin_gain2_2);
	lds R18,_RAW_begin_gain2_2
	lds R16,_RAW_begin_gain2_1
	xcall _Begin_Gain_Conversion
	movw R10,R16
	sts _begin_gain+1,R11
	sts _begin_gain,R10
	.dbline 3569
; 	end_gain = End_Gain_Conversion(RAW_end_gain2_1, RAW_end_gain2_2);
	lds R18,_RAW_end_gain2_2
	lds R16,_RAW_end_gain2_1
	xcall _End_Gain_Conversion
	movw R10,R16
	sts _end_gain+1,R11
	sts _end_gain,R10
	.dbline 3570
; 	original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream2);
	lds R16,_RAW_original_bitstream2
	xcall _Original_Bitstream_Conversion
	mov R10,R16
	sts _original_bitstream,R10
	.dbline 3571
; 	copyright = Copyright_Conversion(RAW_copyright2);
	lds R16,_RAW_copyright2
	xcall _Copyright_Conversion
	mov R10,R16
	sts _copyright,R10
	.dbline 3572
; 	DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter2);
	lds R16,_RAW_DC_highpass_filter2
	xcall _DC_Highpass_Filter_Conversion
	mov R10,R16
	sts _DC_highpass_filter,R10
	.dbline 3573
; 	bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter2);
	lds R16,_RAW_bandwidth_lowpass_filter2
	xcall _Bandwidth_Lowpass_Filter_Conversion
	mov R10,R16
	sts _bandwidth_lowpass_filter,R10
	.dbline 3574
; 	LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter2);
	lds R16,_RAW_LFE_lowpass_filter2
	xcall _LFE_Lowpass_Filter_Conversion
	mov R10,R16
	sts _LFE_lowpass_filter,R10
	.dbline 3575
; 	surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn2);
	lds R16,_RAW_surround_3db_attn2
	xcall _Surround_3db_Attn_Conversion
	mov R10,R16
	sts _surround_3db_attn,R10
	.dbline 3576
; 	surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift2);
	lds R16,_RAW_surround_90_phase_shift2
	xcall _Surround_Phase_Shift_Conversion
	mov R10,R16
	sts _surround_90_phase_shift,R10
	.dbline 3579
; 	 
; 	
; 	if (RAW_extra_bitstream_mode1_2 != 0){
	lds R2,_RAW_extra_bitstream_mode1_2
	tst R2
	breq L1063
X409:
	.dbline 3579
	.dbline 3580
; 	   DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix2);
	lds R16,_RAW_DD_stereo_downmix2
	xcall _Dolby_Stereo_Downmix_Conversion
	mov R10,R16
	sts _DD_stereo_downmix,R10
	.dbline 3581
; 	   if (DD_stereo_downmix != 0){
	tst R16
	breq L1065
X410:
	.dbline 3581
	.dbline 3582
; 	   	  DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix2);
	lds R16,_RAW_DD_lt_rt_surround_mix2
	xcall _Dolby_Lt_Rt_Surround_Conversion
	mov R10,R16
	sts _DD_lt_rt_surround_mix,R10
	.dbline 3583
; 	   	  DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix2);
	lds R16,_RAW_DD_lt_rt_center_mix2
	xcall _Dolby_Lt_Rt_Center_Conversion
	mov R10,R16
	sts _DD_lt_rt_center_mix,R10
	.dbline 3584
; 	   	  DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix2);
	lds R16,_RAW_DD_lo_ro_center_mix2
	xcall _Dolby_Lo_Ro_Center_Conversion
	mov R10,R16
	sts _DD_lo_ro_center_mix,R10
	.dbline 3585
; 	   	  DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix2);
	lds R16,_RAW_DD_lo_ro_surround_mix2
	xcall _Dolby_Lo_Ro_Surround_Conversion
	mov R10,R16
	sts _DD_lo_ro_surround_mix,R10
	.dbline 3586
; 		  }
	xjmp L1064
L1065:
	.dbline 3587
; 	   else{
	.dbline 3588
; 	   	  DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 3589
; 	   	  DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 3590
; 	   	  DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 3591
; 	   	  DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 3592
; 	   	  }
	.dbline 3593
; 	   }
	xjmp L1064
L1063:
	.dbline 3594
; 	else{
	.dbline 3595
; 	   DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 3596
; 	   DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 3597
; 	   DD_stereo_downmix = NOT_AVAILABLE;
	sts _DD_stereo_downmix,R24
	.dbline 3598
; 	   DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 3599
; 	   DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 3600
; 	   }
L1064:
	.dbline 3602
; 	   
; 	if (RAW_extra_bitstream_mode2_2 != 0){
	lds R2,_RAW_extra_bitstream_mode2_2
	tst R2
	breq L1067
X411:
	.dbline 3602
	.dbline 3603
; 	   dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex2);
	lds R16,_RAW_dolby_surround_ex2
	xcall _Dolby_Surround_Ex_Conversion
	mov R10,R16
	sts _dolby_surround_ex,R10
	.dbline 3604
; 	   dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone2);
	lds R16,_RAW_dolby_headphone2
	xcall _Dolby_Headphone_Conversion
	mov R10,R16
	sts _dolby_headphone,R10
	.dbline 3605
; 	   ad_converter = AD_Converter_Conversion(RAW_ad_converter2);
	lds R16,_RAW_ad_converter2
	xcall _AD_Converter_Conversion
	mov R10,R16
	sts _ad_converter,R10
	.dbline 3606
; 	   if (RAW_dynamic_range_gain_exist2 != 0)
	lds R2,_RAW_dynamic_range_gain_exist2
	tst R2
	breq L1069
X412:
	.dbline 3607
; 	   	  dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain2);
	lds R16,_RAW_dynamic_range_gain2
	xcall _Dynamic_Range_Gain_Conversion
	mov R10,R16
	sts _dynamic_range_gain,R10
	xjmp L1070
L1069:
	.dbline 3609
; 	   else
; 	   	  dynamic_range_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _dynamic_range_gain,R24
L1070:
	.dbline 3611
; 		  
; 	   if (RAW_compression_gain_exist2 != 0)
	lds R2,_RAW_compression_gain_exist2
	tst R2
	breq L1071
X413:
	.dbline 3612
; 	   	  compression_gain = Compression_Gain_Conversion(RAW_compression_gain2);
	lds R16,_RAW_compression_gain2
	xcall _Compression_Gain_Conversion
	mov R10,R16
	sts _compression_gain,R10
	xjmp L1068
L1071:
	.dbline 3614
; 	   else
; 	   	  compression_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _compression_gain,R24
	.dbline 3615
; 	   }
	xjmp L1068
L1067:
	.dbline 3616
; 	else{
	.dbline 3617
; 	   dolby_surround_ex = NOT_AVAILABLE;
	ldi R24,255
	sts _dolby_surround_ex,R24
	.dbline 3618
; 	   dolby_headphone = NOT_AVAILABLE;
	sts _dolby_headphone,R24
	.dbline 3619
; 	   ad_converter = NOT_AVAILABLE;
	sts _ad_converter,R24
	.dbline 3620
; 	   dynamic_range_gain = NOT_AVAILABLE;
	sts _dynamic_range_gain,R24
	.dbline 3621
; 	   compression_gain = NOT_AVAILABLE;
	sts _compression_gain,R24
	.dbline 3622
; 	   }
L1068:
	.dbline 3624
; 	   
; 	if (RAW_audio_production_info2 != 0){
	lds R2,_RAW_audio_production_info2
	tst R2
	breq L1073
X414:
	.dbline 3624
	.dbline 3625
; 	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level2);
	lds R16,_RAW_DD_mix_level2
	xcall _Dolby_MixLevel_Conversion
	mov R10,R16
	sts _mixlevel,R10
	.dbline 3626
; 	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type2);
	lds R16,_RAW_DD_room_type2
	xcall _Dolby_RoomType_Conversion
	mov R10,R16
	sts _room_type,R10
	.dbline 3627
; 	   }
	xjmp L1074
L1073:
	.dbline 3628
; 	else{
	.dbline 3629
; 	   mixlevel = NOT_AVAILABLE;
	ldi R24,255
	sts _mixlevel,R24
	.dbline 3630
; 	   room_type = NOT_AVAILABLE;
	sts _room_type,R24
	.dbline 3631
; 	   }
L1074:
	.dbline 3632
; 	}
L1061:
	.dbline 3633
;  if (ProgramNumber == NO3){
	lds R24,_ProgramNumber
	cpi R24,51
	breq X459
	xjmp L1075
X459:
X415:
	.dbline 3633
	.dbline 3634
;  	Dolby_Dialogue_Normalization_Conversion3();
	xcall _Dolby_Dialogue_Normalization_Conversion3
	.dbline 3635
; 	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel3);
	lds R16,_RAW_center_mixlevel3
	xcall _Center_Mixlevel_Conversion
	mov R10,R16
	sts _center_mixlevel,R10
	.dbline 3636
; 	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel3);
	lds R16,_RAW_surround_mixlevel3
	xcall _Surround_Mixlevel_Conversion
	mov R10,R16
	sts _surround_mixlevel,R10
	.dbline 3637
; 	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode3);
	lds R16,_RAW_dolby_bitstream_mode3
	xcall _Dolby_Bitstream_Conversion
	mov R10,R16
	sts _dolby_bitstream_mode,R10
	.dbline 3638
; 	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode3);
	lds R16,_RAW_dolby_surround_mode3
	xcall _Dolby_Surround_Conversion
	mov R10,R16
	sts _dolby_surround_mode,R10
	.dbline 3639
; 	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation3);
	lds R16,_RAW_rf_overmodulation3
	xcall _RF_Overmodulation_Conversion
	mov R10,R16
	sts _rf_overmodulation,R10
	.dbline 3640
; 	begin_gain = Begin_Gain_Conversion(RAW_begin_gain3_1, RAW_begin_gain3_2);
	lds R18,_RAW_begin_gain3_2
	lds R16,_RAW_begin_gain3_1
	xcall _Begin_Gain_Conversion
	movw R10,R16
	sts _begin_gain+1,R11
	sts _begin_gain,R10
	.dbline 3641
; 	end_gain = End_Gain_Conversion(RAW_end_gain3_1, RAW_end_gain3_2);
	lds R18,_RAW_end_gain3_2
	lds R16,_RAW_end_gain3_1
	xcall _End_Gain_Conversion
	movw R10,R16
	sts _end_gain+1,R11
	sts _end_gain,R10
	.dbline 3642
; 	original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream3);
	lds R16,_RAW_original_bitstream3
	xcall _Original_Bitstream_Conversion
	mov R10,R16
	sts _original_bitstream,R10
	.dbline 3643
; 	copyright = Copyright_Conversion(RAW_copyright3);
	lds R16,_RAW_copyright3
	xcall _Copyright_Conversion
	mov R10,R16
	sts _copyright,R10
	.dbline 3644
; 	DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter3);
	lds R16,_RAW_DC_highpass_filter3
	xcall _DC_Highpass_Filter_Conversion
	mov R10,R16
	sts _DC_highpass_filter,R10
	.dbline 3645
; 	bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter3);
	lds R16,_RAW_bandwidth_lowpass_filter3
	xcall _Bandwidth_Lowpass_Filter_Conversion
	mov R10,R16
	sts _bandwidth_lowpass_filter,R10
	.dbline 3646
; 	LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter3);
	lds R16,_RAW_LFE_lowpass_filter3
	xcall _LFE_Lowpass_Filter_Conversion
	mov R10,R16
	sts _LFE_lowpass_filter,R10
	.dbline 3647
; 	surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn3);
	lds R16,_RAW_surround_3db_attn3
	xcall _Surround_3db_Attn_Conversion
	mov R10,R16
	sts _surround_3db_attn,R10
	.dbline 3648
; 	surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift3);
	lds R16,_RAW_surround_90_phase_shift3
	xcall _Surround_Phase_Shift_Conversion
	mov R10,R16
	sts _surround_90_phase_shift,R10
	.dbline 3650
; 	   
; 	if (RAW_extra_bitstream_mode1_3 != 0){
	lds R2,_RAW_extra_bitstream_mode1_3
	tst R2
	breq L1077
X416:
	.dbline 3650
	.dbline 3651
; 	   DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix3);
	lds R16,_RAW_DD_stereo_downmix3
	xcall _Dolby_Stereo_Downmix_Conversion
	mov R10,R16
	sts _DD_stereo_downmix,R10
	.dbline 3652
; 	   if (DD_stereo_downmix != 0){
	tst R16
	breq L1079
X417:
	.dbline 3652
	.dbline 3653
; 	   	  DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix3);
	lds R16,_RAW_DD_lt_rt_surround_mix3
	xcall _Dolby_Lt_Rt_Surround_Conversion
	mov R10,R16
	sts _DD_lt_rt_surround_mix,R10
	.dbline 3654
; 	   	  DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix3);
	lds R16,_RAW_DD_lt_rt_center_mix3
	xcall _Dolby_Lt_Rt_Center_Conversion
	mov R10,R16
	sts _DD_lt_rt_center_mix,R10
	.dbline 3655
; 	   	  DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix3);
	lds R16,_RAW_DD_lo_ro_center_mix3
	xcall _Dolby_Lo_Ro_Center_Conversion
	mov R10,R16
	sts _DD_lo_ro_center_mix,R10
	.dbline 3656
; 	   	  DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix3);
	lds R16,_RAW_DD_lo_ro_surround_mix3
	xcall _Dolby_Lo_Ro_Surround_Conversion
	mov R10,R16
	sts _DD_lo_ro_surround_mix,R10
	.dbline 3657
; 	   	  }
	xjmp L1078
L1079:
	.dbline 3658
; 	   else{
	.dbline 3659
; 	   	  DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 3660
; 	   	  DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 3661
; 	   	  DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 3662
; 	   	  DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 3663
; 	   	  }
	.dbline 3664
; 	   }	
	xjmp L1078
L1077:
	.dbline 3665
; 	else{
	.dbline 3666
; 	   DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 3667
; 	   DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 3668
; 	   DD_stereo_downmix = NOT_AVAILABLE;
	sts _DD_stereo_downmix,R24
	.dbline 3669
; 	   DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 3670
; 	   DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 3671
; 	   }
L1078:
	.dbline 3673
; 	   
; 	if (RAW_extra_bitstream_mode2_3 != 0){
	lds R2,_RAW_extra_bitstream_mode2_3
	tst R2
	breq L1081
X418:
	.dbline 3673
	.dbline 3674
; 	   dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex3);
	lds R16,_RAW_dolby_surround_ex3
	xcall _Dolby_Surround_Ex_Conversion
	mov R10,R16
	sts _dolby_surround_ex,R10
	.dbline 3675
; 	   dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone3);
	lds R16,_RAW_dolby_headphone3
	xcall _Dolby_Headphone_Conversion
	mov R10,R16
	sts _dolby_headphone,R10
	.dbline 3676
; 	   ad_converter = AD_Converter_Conversion(RAW_ad_converter3);
	lds R16,_RAW_ad_converter3
	xcall _AD_Converter_Conversion
	mov R10,R16
	sts _ad_converter,R10
	.dbline 3677
; 	   if (RAW_dynamic_range_gain_exist3 != 0)
	lds R2,_RAW_dynamic_range_gain_exist3
	tst R2
	breq L1083
X419:
	.dbline 3678
; 	   	  dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain3);
	lds R16,_RAW_dynamic_range_gain3
	xcall _Dynamic_Range_Gain_Conversion
	mov R10,R16
	sts _dynamic_range_gain,R10
	xjmp L1084
L1083:
	.dbline 3680
; 	   else
; 	   	  dynamic_range_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _dynamic_range_gain,R24
L1084:
	.dbline 3682
; 		  
; 	   if (RAW_compression_gain_exist3 != 0)
	lds R2,_RAW_compression_gain_exist3
	tst R2
	breq L1085
X420:
	.dbline 3683
; 	   	  compression_gain = Compression_Gain_Conversion(RAW_compression_gain3);
	lds R16,_RAW_compression_gain3
	xcall _Compression_Gain_Conversion
	mov R10,R16
	sts _compression_gain,R10
	xjmp L1082
L1085:
	.dbline 3685
; 	   else
; 	   	  compression_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _compression_gain,R24
	.dbline 3686
; 	   }
	xjmp L1082
L1081:
	.dbline 3688
; 	
; 	else{
	.dbline 3689
; 	   dolby_surround_ex = NOT_AVAILABLE;
	ldi R24,255
	sts _dolby_surround_ex,R24
	.dbline 3690
; 	   dolby_headphone = NOT_AVAILABLE;
	sts _dolby_headphone,R24
	.dbline 3691
; 	   ad_converter = NOT_AVAILABLE;
	sts _ad_converter,R24
	.dbline 3692
; 	   dynamic_range_gain = NOT_AVAILABLE;
	sts _dynamic_range_gain,R24
	.dbline 3693
; 	   compression_gain = NOT_AVAILABLE;
	sts _compression_gain,R24
	.dbline 3694
; 	   }
L1082:
	.dbline 3695
; 	if (RAW_audio_production_info3 != 0){
	lds R2,_RAW_audio_production_info3
	tst R2
	breq L1087
X421:
	.dbline 3695
	.dbline 3696
; 	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level3);
	lds R16,_RAW_DD_mix_level3
	xcall _Dolby_MixLevel_Conversion
	mov R10,R16
	sts _mixlevel,R10
	.dbline 3697
; 	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type3);
	lds R16,_RAW_DD_room_type3
	xcall _Dolby_RoomType_Conversion
	mov R10,R16
	sts _room_type,R10
	.dbline 3698
; 	   }
	xjmp L1088
L1087:
	.dbline 3699
; 	else{
	.dbline 3700
; 	   mixlevel = NOT_AVAILABLE;
	ldi R24,255
	sts _mixlevel,R24
	.dbline 3701
; 	   room_type = NOT_AVAILABLE;
	sts _room_type,R24
	.dbline 3702
; 	   }
L1088:
	.dbline 3704
; 	
; 	}
L1075:
	.dbline 3705
;  if (ProgramNumber == NO4){
	lds R24,_ProgramNumber
	cpi R24,52
	breq X460
	xjmp L1089
X460:
X422:
	.dbline 3705
	.dbline 3706
;  	Dolby_Dialogue_Normalization_Conversion4();
	xcall _Dolby_Dialogue_Normalization_Conversion4
	.dbline 3707
; 	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel4);
	lds R16,_RAW_center_mixlevel4
	xcall _Center_Mixlevel_Conversion
	mov R10,R16
	sts _center_mixlevel,R10
	.dbline 3708
; 	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel4);
	lds R16,_RAW_surround_mixlevel4
	xcall _Surround_Mixlevel_Conversion
	mov R10,R16
	sts _surround_mixlevel,R10
	.dbline 3709
; 	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode4);
	lds R16,_RAW_dolby_bitstream_mode4
	xcall _Dolby_Bitstream_Conversion
	mov R10,R16
	sts _dolby_bitstream_mode,R10
	.dbline 3710
; 	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode4);
	lds R16,_RAW_dolby_surround_mode4
	xcall _Dolby_Surround_Conversion
	mov R10,R16
	sts _dolby_surround_mode,R10
	.dbline 3711
; 	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation4);
	lds R16,_RAW_rf_overmodulation4
	xcall _RF_Overmodulation_Conversion
	mov R10,R16
	sts _rf_overmodulation,R10
	.dbline 3712
; 	begin_gain = Begin_Gain_Conversion(RAW_begin_gain4_1, RAW_begin_gain4_2);
	lds R18,_RAW_begin_gain4_2
	lds R16,_RAW_begin_gain4_1
	xcall _Begin_Gain_Conversion
	movw R10,R16
	sts _begin_gain+1,R11
	sts _begin_gain,R10
	.dbline 3713
; 	end_gain = End_Gain_Conversion(RAW_end_gain4_1, RAW_end_gain4_2);
	lds R18,_RAW_end_gain4_2
	lds R16,_RAW_end_gain4_1
	xcall _End_Gain_Conversion
	movw R10,R16
	sts _end_gain+1,R11
	sts _end_gain,R10
	.dbline 3714
; 	original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream4);
	lds R16,_RAW_original_bitstream4
	xcall _Original_Bitstream_Conversion
	mov R10,R16
	sts _original_bitstream,R10
	.dbline 3715
; 	copyright = Copyright_Conversion(RAW_copyright4);
	lds R16,_RAW_copyright4
	xcall _Copyright_Conversion
	mov R10,R16
	sts _copyright,R10
	.dbline 3716
; 	DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter4);
	lds R16,_RAW_DC_highpass_filter4
	xcall _DC_Highpass_Filter_Conversion
	mov R10,R16
	sts _DC_highpass_filter,R10
	.dbline 3717
; 	bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter4);
	lds R16,_RAW_bandwidth_lowpass_filter4
	xcall _Bandwidth_Lowpass_Filter_Conversion
	mov R10,R16
	sts _bandwidth_lowpass_filter,R10
	.dbline 3718
; 	LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter4);
	lds R16,_RAW_LFE_lowpass_filter4
	xcall _LFE_Lowpass_Filter_Conversion
	mov R10,R16
	sts _LFE_lowpass_filter,R10
	.dbline 3719
; 	surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn4);
	lds R16,_RAW_surround_3db_attn4
	xcall _Surround_3db_Attn_Conversion
	mov R10,R16
	sts _surround_3db_attn,R10
	.dbline 3720
; 	surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift4);
	lds R16,_RAW_surround_90_phase_shift4
	xcall _Surround_Phase_Shift_Conversion
	mov R10,R16
	sts _surround_90_phase_shift,R10
	.dbline 3722
; 	   
; 	if (RAW_extra_bitstream_mode1_4 != 0){
	lds R2,_RAW_extra_bitstream_mode1_4
	tst R2
	breq L1091
X423:
	.dbline 3722
	.dbline 3723
; 	   DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix4);
	lds R16,_RAW_DD_stereo_downmix4
	xcall _Dolby_Stereo_Downmix_Conversion
	mov R10,R16
	sts _DD_stereo_downmix,R10
	.dbline 3724
; 	   if (DD_stereo_downmix != 0){
	tst R16
	breq L1093
X424:
	.dbline 3724
	.dbline 3725
; 	   	  DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix4);
	lds R16,_RAW_DD_lt_rt_surround_mix4
	xcall _Dolby_Lt_Rt_Surround_Conversion
	mov R10,R16
	sts _DD_lt_rt_surround_mix,R10
	.dbline 3726
; 	   	  DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix4);
	lds R16,_RAW_DD_lt_rt_center_mix4
	xcall _Dolby_Lt_Rt_Center_Conversion
	mov R10,R16
	sts _DD_lt_rt_center_mix,R10
	.dbline 3727
; 	   	  DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix4);
	lds R16,_RAW_DD_lo_ro_center_mix4
	xcall _Dolby_Lo_Ro_Center_Conversion
	mov R10,R16
	sts _DD_lo_ro_center_mix,R10
	.dbline 3728
; 	   	  DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix4);
	lds R16,_RAW_DD_lo_ro_surround_mix4
	xcall _Dolby_Lo_Ro_Surround_Conversion
	mov R10,R16
	sts _DD_lo_ro_surround_mix,R10
	.dbline 3729
; 		  }
	xjmp L1092
L1093:
	.dbline 3730
; 	   else{
	.dbline 3731
; 	      DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 3732
; 	   	  DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 3733
; 	   	  DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 3734
; 	   	  DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 3735
; 	   	  }
	.dbline 3736
; 	   }
	xjmp L1092
L1091:
	.dbline 3737
; 	else{
	.dbline 3738
; 	   DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 3739
; 	   DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 3740
; 	   DD_stereo_downmix = NOT_AVAILABLE;
	sts _DD_stereo_downmix,R24
	.dbline 3741
; 	   DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 3742
; 	   DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 3743
; 	   }
L1092:
	.dbline 3745
; 	   
; 	if (RAW_extra_bitstream_mode2_4 != 0){
	lds R2,_RAW_extra_bitstream_mode2_4
	tst R2
	breq L1095
X425:
	.dbline 3745
	.dbline 3746
; 	   dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex4);
	lds R16,_RAW_dolby_surround_ex4
	xcall _Dolby_Surround_Ex_Conversion
	mov R10,R16
	sts _dolby_surround_ex,R10
	.dbline 3747
; 	   dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone4);
	lds R16,_RAW_dolby_headphone4
	xcall _Dolby_Headphone_Conversion
	mov R10,R16
	sts _dolby_headphone,R10
	.dbline 3748
; 	   ad_converter = AD_Converter_Conversion(RAW_ad_converter4);
	lds R16,_RAW_ad_converter4
	xcall _AD_Converter_Conversion
	mov R10,R16
	sts _ad_converter,R10
	.dbline 3749
; 	   if (RAW_dynamic_range_gain_exist4 != 0)
	lds R2,_RAW_dynamic_range_gain_exist4
	tst R2
	breq L1097
X426:
	.dbline 3750
; 	   	  dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain4);
	lds R16,_RAW_dynamic_range_gain4
	xcall _Dynamic_Range_Gain_Conversion
	mov R10,R16
	sts _dynamic_range_gain,R10
	xjmp L1098
L1097:
	.dbline 3752
; 	   else
; 	   	  dynamic_range_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _dynamic_range_gain,R24
L1098:
	.dbline 3754
; 		  
; 	   if (RAW_compression_gain_exist4 != 0)
	lds R2,_RAW_compression_gain_exist4
	tst R2
	breq L1099
X427:
	.dbline 3755
; 	   	  compression_gain = Compression_Gain_Conversion(RAW_compression_gain4);
	lds R16,_RAW_compression_gain4
	xcall _Compression_Gain_Conversion
	mov R10,R16
	sts _compression_gain,R10
	xjmp L1096
L1099:
	.dbline 3757
; 	   else
; 	   	  compression_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _compression_gain,R24
	.dbline 3758
; 	   }
	xjmp L1096
L1095:
	.dbline 3759
; 	else{
	.dbline 3760
; 	   dolby_surround_ex = NOT_AVAILABLE;
	ldi R24,255
	sts _dolby_surround_ex,R24
	.dbline 3761
; 	   dolby_headphone = NOT_AVAILABLE;
	sts _dolby_headphone,R24
	.dbline 3762
; 	   ad_converter = NOT_AVAILABLE;
	sts _ad_converter,R24
	.dbline 3763
; 	   dynamic_range_gain = NOT_AVAILABLE;
	sts _dynamic_range_gain,R24
	.dbline 3764
; 	   compression_gain = NOT_AVAILABLE;
	sts _compression_gain,R24
	.dbline 3765
; 	   }
L1096:
	.dbline 3767
; 	
; 	if (RAW_audio_production_info4 != 0){
	lds R2,_RAW_audio_production_info4
	tst R2
	breq L1101
X428:
	.dbline 3767
	.dbline 3768
; 	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level4);
	lds R16,_RAW_DD_mix_level4
	xcall _Dolby_MixLevel_Conversion
	mov R10,R16
	sts _mixlevel,R10
	.dbline 3769
; 	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type4);
	lds R16,_RAW_DD_room_type4
	xcall _Dolby_RoomType_Conversion
	mov R10,R16
	sts _room_type,R10
	.dbline 3770
; 	   }
	xjmp L1102
L1101:
	.dbline 3771
; 	else{
	.dbline 3772
; 	   mixlevel = NOT_AVAILABLE;
	ldi R24,255
	sts _mixlevel,R24
	.dbline 3773
; 	   room_type = NOT_AVAILABLE;
	sts _room_type,R24
	.dbline 3774
; 	   }
L1102:
	.dbline 3775
; 	}
L1089:
	.dbline 3776
;  if (ProgramNumber == NO5){
	lds R24,_ProgramNumber
	cpi R24,53
	breq X461
	xjmp L1103
X461:
X429:
	.dbline 3776
	.dbline 3777
;  	Dolby_Dialogue_Normalization_Conversion5();
	xcall _Dolby_Dialogue_Normalization_Conversion5
	.dbline 3778
; 	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel5);
	lds R16,_RAW_center_mixlevel5
	xcall _Center_Mixlevel_Conversion
	mov R10,R16
	sts _center_mixlevel,R10
	.dbline 3779
; 	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel5);
	lds R16,_RAW_surround_mixlevel5
	xcall _Surround_Mixlevel_Conversion
	mov R10,R16
	sts _surround_mixlevel,R10
	.dbline 3780
; 	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode5);
	lds R16,_RAW_dolby_bitstream_mode5
	xcall _Dolby_Bitstream_Conversion
	mov R10,R16
	sts _dolby_bitstream_mode,R10
	.dbline 3781
; 	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode5);
	lds R16,_RAW_dolby_surround_mode5
	xcall _Dolby_Surround_Conversion
	mov R10,R16
	sts _dolby_surround_mode,R10
	.dbline 3782
; 	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation5);
	lds R16,_RAW_rf_overmodulation5
	xcall _RF_Overmodulation_Conversion
	mov R10,R16
	sts _rf_overmodulation,R10
	.dbline 3783
; 	begin_gain = Begin_Gain_Conversion(RAW_begin_gain5_1, RAW_begin_gain5_2);
	lds R18,_RAW_begin_gain5_2
	lds R16,_RAW_begin_gain5_1
	xcall _Begin_Gain_Conversion
	movw R10,R16
	sts _begin_gain+1,R11
	sts _begin_gain,R10
	.dbline 3784
; 	end_gain = End_Gain_Conversion(RAW_end_gain5_1, RAW_end_gain5_2);
	lds R18,_RAW_end_gain5_2
	lds R16,_RAW_end_gain5_1
	xcall _End_Gain_Conversion
	movw R10,R16
	sts _end_gain+1,R11
	sts _end_gain,R10
	.dbline 3785
; 	original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream5);
	lds R16,_RAW_original_bitstream5
	xcall _Original_Bitstream_Conversion
	mov R10,R16
	sts _original_bitstream,R10
	.dbline 3786
; 	copyright = Copyright_Conversion(RAW_copyright5);
	lds R16,_RAW_copyright5
	xcall _Copyright_Conversion
	mov R10,R16
	sts _copyright,R10
	.dbline 3787
; 	DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter5);
	lds R16,_RAW_DC_highpass_filter5
	xcall _DC_Highpass_Filter_Conversion
	mov R10,R16
	sts _DC_highpass_filter,R10
	.dbline 3788
; 	bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter5);
	lds R16,_RAW_bandwidth_lowpass_filter5
	xcall _Bandwidth_Lowpass_Filter_Conversion
	mov R10,R16
	sts _bandwidth_lowpass_filter,R10
	.dbline 3789
; 	LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter5);
	lds R16,_RAW_LFE_lowpass_filter5
	xcall _LFE_Lowpass_Filter_Conversion
	mov R10,R16
	sts _LFE_lowpass_filter,R10
	.dbline 3790
; 	surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn5);
	lds R16,_RAW_surround_3db_attn5
	xcall _Surround_3db_Attn_Conversion
	mov R10,R16
	sts _surround_3db_attn,R10
	.dbline 3791
; 	surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift5);
	lds R16,_RAW_surround_90_phase_shift5
	xcall _Surround_Phase_Shift_Conversion
	mov R10,R16
	sts _surround_90_phase_shift,R10
	.dbline 3793
; 	   
; 	if (RAW_extra_bitstream_mode1_5 != 0){
	lds R2,_RAW_extra_bitstream_mode1_5
	tst R2
	breq L1105
X430:
	.dbline 3793
	.dbline 3794
; 	   DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix5);
	lds R16,_RAW_DD_stereo_downmix5
	xcall _Dolby_Stereo_Downmix_Conversion
	mov R10,R16
	sts _DD_stereo_downmix,R10
	.dbline 3795
; 	   if (DD_stereo_downmix != 0){
	tst R16
	breq L1107
X431:
	.dbline 3795
	.dbline 3796
; 	   	  DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix5);
	lds R16,_RAW_DD_lt_rt_surround_mix5
	xcall _Dolby_Lt_Rt_Surround_Conversion
	mov R10,R16
	sts _DD_lt_rt_surround_mix,R10
	.dbline 3797
; 	   	  DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix5);
	lds R16,_RAW_DD_lt_rt_center_mix5
	xcall _Dolby_Lt_Rt_Center_Conversion
	mov R10,R16
	sts _DD_lt_rt_center_mix,R10
	.dbline 3798
; 	   	  DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix5);
	lds R16,_RAW_DD_lo_ro_center_mix5
	xcall _Dolby_Lo_Ro_Center_Conversion
	mov R10,R16
	sts _DD_lo_ro_center_mix,R10
	.dbline 3799
; 	   	  DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix5);
	lds R16,_RAW_DD_lo_ro_surround_mix5
	xcall _Dolby_Lo_Ro_Surround_Conversion
	mov R10,R16
	sts _DD_lo_ro_surround_mix,R10
	.dbline 3800
; 	   	  }
	xjmp L1106
L1107:
	.dbline 3801
; 	   else{
	.dbline 3802
; 	      DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 3803
; 	   	  DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 3804
; 	   	  DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 3805
; 	   	  DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 3806
; 	   	  }
	.dbline 3807
; 	   }
	xjmp L1106
L1105:
	.dbline 3808
; 	else{
	.dbline 3809
; 	   DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 3810
; 	   DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 3811
; 	   DD_stereo_downmix = NOT_AVAILABLE;
	sts _DD_stereo_downmix,R24
	.dbline 3812
; 	   DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 3813
; 	   DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 3814
; 	   }
L1106:
	.dbline 3816
; 	   
; 	if (RAW_extra_bitstream_mode2_5 != 0){
	lds R2,_RAW_extra_bitstream_mode2_5
	tst R2
	breq L1109
X432:
	.dbline 3816
	.dbline 3817
; 	   dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex5);
	lds R16,_RAW_dolby_surround_ex5
	xcall _Dolby_Surround_Ex_Conversion
	mov R10,R16
	sts _dolby_surround_ex,R10
	.dbline 3818
; 	   dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone5);
	lds R16,_RAW_dolby_headphone5
	xcall _Dolby_Headphone_Conversion
	mov R10,R16
	sts _dolby_headphone,R10
	.dbline 3819
; 	   ad_converter = AD_Converter_Conversion(RAW_ad_converter5);
	lds R16,_RAW_ad_converter5
	xcall _AD_Converter_Conversion
	mov R10,R16
	sts _ad_converter,R10
	.dbline 3820
; 	   if (RAW_dynamic_range_gain_exist5 != 0)
	lds R2,_RAW_dynamic_range_gain_exist5
	tst R2
	breq L1111
X433:
	.dbline 3821
; 	   	  dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain5);
	lds R16,_RAW_dynamic_range_gain5
	xcall _Dynamic_Range_Gain_Conversion
	mov R10,R16
	sts _dynamic_range_gain,R10
	xjmp L1112
L1111:
	.dbline 3823
; 	   else
; 	   	  dynamic_range_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _dynamic_range_gain,R24
L1112:
	.dbline 3825
; 		  
; 	   if (RAW_compression_gain_exist5 != 0)
	lds R2,_RAW_compression_gain_exist5
	tst R2
	breq L1113
X434:
	.dbline 3826
; 	   	  compression_gain = Compression_Gain_Conversion(RAW_compression_gain5);
	lds R16,_RAW_compression_gain5
	xcall _Compression_Gain_Conversion
	mov R10,R16
	sts _compression_gain,R10
	xjmp L1110
L1113:
	.dbline 3828
; 	   else
; 	   	  compression_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _compression_gain,R24
	.dbline 3829
; 	   }
	xjmp L1110
L1109:
	.dbline 3830
; 	else{
	.dbline 3831
; 	   dolby_surround_ex = NOT_AVAILABLE;
	ldi R24,255
	sts _dolby_surround_ex,R24
	.dbline 3832
; 	   dolby_headphone = NOT_AVAILABLE;
	sts _dolby_headphone,R24
	.dbline 3833
; 	   ad_converter = NOT_AVAILABLE;
	sts _ad_converter,R24
	.dbline 3834
; 	   dynamic_range_gain = NOT_AVAILABLE;
	sts _dynamic_range_gain,R24
	.dbline 3835
; 	   compression_gain = NOT_AVAILABLE;
	sts _compression_gain,R24
	.dbline 3836
; 	   }
L1110:
	.dbline 3838
; 	   
; 	if (RAW_audio_production_info5 != 0){
	lds R2,_RAW_audio_production_info5
	tst R2
	breq L1115
X435:
	.dbline 3838
	.dbline 3839
; 	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level5);
	lds R16,_RAW_DD_mix_level5
	xcall _Dolby_MixLevel_Conversion
	mov R10,R16
	sts _mixlevel,R10
	.dbline 3840
; 	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type5);
	lds R16,_RAW_DD_room_type5
	xcall _Dolby_RoomType_Conversion
	mov R10,R16
	sts _room_type,R10
	.dbline 3841
; 	   }
	xjmp L1116
L1115:
	.dbline 3842
; 	else{
	.dbline 3843
; 	   mixlevel = NOT_AVAILABLE;
	ldi R24,255
	sts _mixlevel,R24
	.dbline 3844
; 	   room_type = NOT_AVAILABLE;
	sts _room_type,R24
	.dbline 3845
; 	   }
L1116:
	.dbline 3846
; 	}
L1103:
	.dbline 3847
;  if (ProgramNumber == NO6){
	lds R24,_ProgramNumber
	cpi R24,54
	breq X462
	xjmp L1117
X462:
X436:
	.dbline 3847
	.dbline 3848
;  	Dolby_Dialogue_Normalization_Conversion6();
	xcall _Dolby_Dialogue_Normalization_Conversion6
	.dbline 3849
; 	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel6);
	lds R16,_RAW_center_mixlevel6
	xcall _Center_Mixlevel_Conversion
	mov R10,R16
	sts _center_mixlevel,R10
	.dbline 3850
; 	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel6);
	lds R16,_RAW_surround_mixlevel6
	xcall _Surround_Mixlevel_Conversion
	mov R10,R16
	sts _surround_mixlevel,R10
	.dbline 3851
; 	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode6);
	lds R16,_RAW_dolby_bitstream_mode6
	xcall _Dolby_Bitstream_Conversion
	mov R10,R16
	sts _dolby_bitstream_mode,R10
	.dbline 3852
; 	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode6);
	lds R16,_RAW_dolby_surround_mode6
	xcall _Dolby_Surround_Conversion
	mov R10,R16
	sts _dolby_surround_mode,R10
	.dbline 3853
; 	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation6);
	lds R16,_RAW_rf_overmodulation6
	xcall _RF_Overmodulation_Conversion
	mov R10,R16
	sts _rf_overmodulation,R10
	.dbline 3854
; 	begin_gain = Begin_Gain_Conversion(RAW_begin_gain6_1, RAW_begin_gain6_2);
	lds R18,_RAW_begin_gain6_2
	lds R16,_RAW_begin_gain6_1
	xcall _Begin_Gain_Conversion
	movw R10,R16
	sts _begin_gain+1,R11
	sts _begin_gain,R10
	.dbline 3855
; 	end_gain = End_Gain_Conversion(RAW_end_gain6_1, RAW_end_gain6_2);
	lds R18,_RAW_end_gain6_2
	lds R16,_RAW_end_gain6_1
	xcall _End_Gain_Conversion
	movw R10,R16
	sts _end_gain+1,R11
	sts _end_gain,R10
	.dbline 3856
; 	original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream6);
	lds R16,_RAW_original_bitstream6
	xcall _Original_Bitstream_Conversion
	mov R10,R16
	sts _original_bitstream,R10
	.dbline 3857
; 	copyright = Copyright_Conversion(RAW_copyright6);
	lds R16,_RAW_copyright6
	xcall _Copyright_Conversion
	mov R10,R16
	sts _copyright,R10
	.dbline 3858
; 	DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter6);
	lds R16,_RAW_DC_highpass_filter6
	xcall _DC_Highpass_Filter_Conversion
	mov R10,R16
	sts _DC_highpass_filter,R10
	.dbline 3859
; 	bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter6);
	lds R16,_RAW_bandwidth_lowpass_filter6
	xcall _Bandwidth_Lowpass_Filter_Conversion
	mov R10,R16
	sts _bandwidth_lowpass_filter,R10
	.dbline 3860
; 	LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter6);
	lds R16,_RAW_LFE_lowpass_filter6
	xcall _LFE_Lowpass_Filter_Conversion
	mov R10,R16
	sts _LFE_lowpass_filter,R10
	.dbline 3861
; 	surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn6);
	lds R16,_RAW_surround_3db_attn6
	xcall _Surround_3db_Attn_Conversion
	mov R10,R16
	sts _surround_3db_attn,R10
	.dbline 3862
; 	surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift6);
	lds R16,_RAW_surround_90_phase_shift6
	xcall _Surround_Phase_Shift_Conversion
	mov R10,R16
	sts _surround_90_phase_shift,R10
	.dbline 3864
; 	   
; 	if (RAW_extra_bitstream_mode1_6 != 0){
	lds R2,_RAW_extra_bitstream_mode1_6
	tst R2
	breq L1119
X437:
	.dbline 3864
	.dbline 3865
; 	   DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix6);
	lds R16,_RAW_DD_stereo_downmix6
	xcall _Dolby_Stereo_Downmix_Conversion
	mov R10,R16
	sts _DD_stereo_downmix,R10
	.dbline 3866
; 	   if (DD_stereo_downmix != 0){
	tst R16
	breq L1121
X438:
	.dbline 3866
	.dbline 3867
; 	   	  DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix6);
	lds R16,_RAW_DD_lt_rt_surround_mix6
	xcall _Dolby_Lt_Rt_Surround_Conversion
	mov R10,R16
	sts _DD_lt_rt_surround_mix,R10
	.dbline 3868
; 	   	  DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix6);
	lds R16,_RAW_DD_lt_rt_center_mix6
	xcall _Dolby_Lt_Rt_Center_Conversion
	mov R10,R16
	sts _DD_lt_rt_center_mix,R10
	.dbline 3869
; 	   	  DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix6);
	lds R16,_RAW_DD_lo_ro_center_mix6
	xcall _Dolby_Lo_Ro_Center_Conversion
	mov R10,R16
	sts _DD_lo_ro_center_mix,R10
	.dbline 3870
; 	   	  DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix6);
	lds R16,_RAW_DD_lo_ro_surround_mix6
	xcall _Dolby_Lo_Ro_Surround_Conversion
	mov R10,R16
	sts _DD_lo_ro_surround_mix,R10
	.dbline 3871
; 		  }
	xjmp L1120
L1121:
	.dbline 3872
; 	   else{
	.dbline 3873
; 	      DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 3874
; 	   	  DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 3875
; 	   	  DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 3876
; 	   	  DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 3877
; 	   	  }
	.dbline 3878
; 	   }
	xjmp L1120
L1119:
	.dbline 3879
; 	else{
	.dbline 3880
; 	   DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 3881
; 	   DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 3882
; 	   DD_stereo_downmix = NOT_AVAILABLE;
	sts _DD_stereo_downmix,R24
	.dbline 3883
; 	   DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 3884
; 	   DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 3885
; 	   }
L1120:
	.dbline 3887
; 	   
; 	if (RAW_extra_bitstream_mode2_6 != 0){
	lds R2,_RAW_extra_bitstream_mode2_6
	tst R2
	breq L1123
X439:
	.dbline 3887
	.dbline 3888
; 	   dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex6);
	lds R16,_RAW_dolby_surround_ex6
	xcall _Dolby_Surround_Ex_Conversion
	mov R10,R16
	sts _dolby_surround_ex,R10
	.dbline 3889
; 	   dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone6);
	lds R16,_RAW_dolby_headphone6
	xcall _Dolby_Headphone_Conversion
	mov R10,R16
	sts _dolby_headphone,R10
	.dbline 3890
; 	   ad_converter = AD_Converter_Conversion(RAW_ad_converter6);
	lds R16,_RAW_ad_converter6
	xcall _AD_Converter_Conversion
	mov R10,R16
	sts _ad_converter,R10
	.dbline 3891
; 	   if (RAW_dynamic_range_gain_exist6 != 0)
	lds R2,_RAW_dynamic_range_gain_exist6
	tst R2
	breq L1125
X440:
	.dbline 3892
; 	   	  dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain6);
	lds R16,_RAW_dynamic_range_gain6
	xcall _Dynamic_Range_Gain_Conversion
	mov R10,R16
	sts _dynamic_range_gain,R10
	xjmp L1126
L1125:
	.dbline 3894
; 	   else
; 	   	  dynamic_range_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _dynamic_range_gain,R24
L1126:
	.dbline 3896
; 		  
; 	   if (RAW_compression_gain_exist6 != 0)
	lds R2,_RAW_compression_gain_exist6
	tst R2
	breq L1127
X441:
	.dbline 3897
; 	   	  compression_gain = Compression_Gain_Conversion(RAW_compression_gain6);
	lds R16,_RAW_compression_gain6
	xcall _Compression_Gain_Conversion
	mov R10,R16
	sts _compression_gain,R10
	xjmp L1124
L1127:
	.dbline 3899
; 	   else
; 	   	  compression_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _compression_gain,R24
	.dbline 3900
; 	   }
	xjmp L1124
L1123:
	.dbline 3901
; 	else{
	.dbline 3902
; 	   dolby_surround_ex = NOT_AVAILABLE;
	ldi R24,255
	sts _dolby_surround_ex,R24
	.dbline 3903
; 	   dolby_headphone = NOT_AVAILABLE;
	sts _dolby_headphone,R24
	.dbline 3904
; 	   ad_converter = NOT_AVAILABLE;
	sts _ad_converter,R24
	.dbline 3905
; 	   dynamic_range_gain = NOT_AVAILABLE;
	sts _dynamic_range_gain,R24
	.dbline 3906
; 	   compression_gain = NOT_AVAILABLE;
	sts _compression_gain,R24
	.dbline 3907
; 	   }
L1124:
	.dbline 3908
; 	if (RAW_audio_production_info6 != 0){
	lds R2,_RAW_audio_production_info6
	tst R2
	breq L1129
X442:
	.dbline 3908
	.dbline 3909
; 	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level6);
	lds R16,_RAW_DD_mix_level6
	xcall _Dolby_MixLevel_Conversion
	mov R10,R16
	sts _mixlevel,R10
	.dbline 3910
; 	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type6);
	lds R16,_RAW_DD_room_type6
	xcall _Dolby_RoomType_Conversion
	mov R10,R16
	sts _room_type,R10
	.dbline 3911
; 	   }
	xjmp L1130
L1129:
	.dbline 3912
; 	else{
	.dbline 3913
; 	   mixlevel = NOT_AVAILABLE;
	ldi R24,255
	sts _mixlevel,R24
	.dbline 3914
; 	   room_type = NOT_AVAILABLE;
	sts _room_type,R24
	.dbline 3915
; 	   }
L1130:
	.dbline 3916
; 	}
L1117:
	.dbline 3917
;  if (ProgramNumber == NO7){
	lds R24,_ProgramNumber
	cpi R24,55
	breq X463
	xjmp L1131
X463:
X443:
	.dbline 3917
	.dbline 3918
;  	Dolby_Dialogue_Normalization_Conversion7();
	xcall _Dolby_Dialogue_Normalization_Conversion7
	.dbline 3919
; 	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel7);
	lds R16,_RAW_center_mixlevel7
	xcall _Center_Mixlevel_Conversion
	mov R10,R16
	sts _center_mixlevel,R10
	.dbline 3920
; 	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel7);
	lds R16,_RAW_surround_mixlevel7
	xcall _Surround_Mixlevel_Conversion
	mov R10,R16
	sts _surround_mixlevel,R10
	.dbline 3921
; 	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode7);
	lds R16,_RAW_dolby_bitstream_mode7
	xcall _Dolby_Bitstream_Conversion
	mov R10,R16
	sts _dolby_bitstream_mode,R10
	.dbline 3922
; 	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode7);
	lds R16,_RAW_dolby_surround_mode7
	xcall _Dolby_Surround_Conversion
	mov R10,R16
	sts _dolby_surround_mode,R10
	.dbline 3923
; 	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation7);
	lds R16,_RAW_rf_overmodulation7
	xcall _RF_Overmodulation_Conversion
	mov R10,R16
	sts _rf_overmodulation,R10
	.dbline 3924
; 	begin_gain = Begin_Gain_Conversion(RAW_begin_gain7_1, RAW_begin_gain7_2);
	lds R18,_RAW_begin_gain7_2
	lds R16,_RAW_begin_gain7_1
	xcall _Begin_Gain_Conversion
	movw R10,R16
	sts _begin_gain+1,R11
	sts _begin_gain,R10
	.dbline 3925
; 	end_gain = End_Gain_Conversion(RAW_end_gain7_1, RAW_end_gain7_2);
	lds R18,_RAW_end_gain7_2
	lds R16,_RAW_end_gain7_1
	xcall _End_Gain_Conversion
	movw R10,R16
	sts _end_gain+1,R11
	sts _end_gain,R10
	.dbline 3926
; 	original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream7);
	lds R16,_RAW_original_bitstream7
	xcall _Original_Bitstream_Conversion
	mov R10,R16
	sts _original_bitstream,R10
	.dbline 3927
; 	copyright = Copyright_Conversion(RAW_copyright7);
	lds R16,_RAW_copyright7
	xcall _Copyright_Conversion
	mov R10,R16
	sts _copyright,R10
	.dbline 3928
; 	DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter7);
	lds R16,_RAW_DC_highpass_filter7
	xcall _DC_Highpass_Filter_Conversion
	mov R10,R16
	sts _DC_highpass_filter,R10
	.dbline 3929
; 	bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter7);
	lds R16,_RAW_bandwidth_lowpass_filter7
	xcall _Bandwidth_Lowpass_Filter_Conversion
	mov R10,R16
	sts _bandwidth_lowpass_filter,R10
	.dbline 3930
; 	LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter7);
	lds R16,_RAW_LFE_lowpass_filter7
	xcall _LFE_Lowpass_Filter_Conversion
	mov R10,R16
	sts _LFE_lowpass_filter,R10
	.dbline 3931
; 	surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn7);
	lds R16,_RAW_surround_3db_attn7
	xcall _Surround_3db_Attn_Conversion
	mov R10,R16
	sts _surround_3db_attn,R10
	.dbline 3932
; 	surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift7);
	lds R16,_RAW_surround_90_phase_shift7
	xcall _Surround_Phase_Shift_Conversion
	mov R10,R16
	sts _surround_90_phase_shift,R10
	.dbline 3934
; 	   
; 	if (RAW_extra_bitstream_mode1_7 != 0){
	lds R2,_RAW_extra_bitstream_mode1_7
	tst R2
	breq L1133
X444:
	.dbline 3934
	.dbline 3935
; 	   DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix7);
	lds R16,_RAW_DD_stereo_downmix7
	xcall _Dolby_Stereo_Downmix_Conversion
	mov R10,R16
	sts _DD_stereo_downmix,R10
	.dbline 3936
; 	   if (DD_stereo_downmix != 0){
	tst R16
	breq L1135
X445:
	.dbline 3936
	.dbline 3937
; 	   	  DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix7);
	lds R16,_RAW_DD_lt_rt_surround_mix7
	xcall _Dolby_Lt_Rt_Surround_Conversion
	mov R10,R16
	sts _DD_lt_rt_surround_mix,R10
	.dbline 3938
; 	   	  DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix7);
	lds R16,_RAW_DD_lt_rt_center_mix7
	xcall _Dolby_Lt_Rt_Center_Conversion
	mov R10,R16
	sts _DD_lt_rt_center_mix,R10
	.dbline 3939
; 	   	  DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix7);
	lds R16,_RAW_DD_lo_ro_center_mix7
	xcall _Dolby_Lo_Ro_Center_Conversion
	mov R10,R16
	sts _DD_lo_ro_center_mix,R10
	.dbline 3940
; 	   	  DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix7);
	lds R16,_RAW_DD_lo_ro_surround_mix7
	xcall _Dolby_Lo_Ro_Surround_Conversion
	mov R10,R16
	sts _DD_lo_ro_surround_mix,R10
	.dbline 3941
; 	   	  }
	xjmp L1134
L1135:
	.dbline 3942
; 	   else{
	.dbline 3943
; 	      DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 3944
; 	   	  DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 3945
; 	   	  DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 3946
; 	   	  DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 3947
; 	   	  }
	.dbline 3948
; 	   }
	xjmp L1134
L1133:
	.dbline 3949
; 	else{
	.dbline 3950
; 	   DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 3951
; 	   DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 3952
; 	   DD_stereo_downmix = NOT_AVAILABLE;
	sts _DD_stereo_downmix,R24
	.dbline 3953
; 	   DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 3954
; 	   DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 3955
; 	   }
L1134:
	.dbline 3957
; 	   
; 	if (RAW_extra_bitstream_mode2_7 != 0){
	lds R2,_RAW_extra_bitstream_mode2_7
	tst R2
	breq L1137
X446:
	.dbline 3957
	.dbline 3958
; 	   dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex7);
	lds R16,_RAW_dolby_surround_ex7
	xcall _Dolby_Surround_Ex_Conversion
	mov R10,R16
	sts _dolby_surround_ex,R10
	.dbline 3959
; 	   dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone7);
	lds R16,_RAW_dolby_headphone7
	xcall _Dolby_Headphone_Conversion
	mov R10,R16
	sts _dolby_headphone,R10
	.dbline 3960
; 	   ad_converter = AD_Converter_Conversion(RAW_ad_converter7);
	lds R16,_RAW_ad_converter7
	xcall _AD_Converter_Conversion
	mov R10,R16
	sts _ad_converter,R10
	.dbline 3961
; 	   if (RAW_dynamic_range_gain_exist7 != 0)
	lds R2,_RAW_dynamic_range_gain_exist7
	tst R2
	breq L1139
X447:
	.dbline 3962
; 	   	  dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain7);
	lds R16,_RAW_dynamic_range_gain7
	xcall _Dynamic_Range_Gain_Conversion
	mov R10,R16
	sts _dynamic_range_gain,R10
	xjmp L1140
L1139:
	.dbline 3964
; 	   else
; 	   	  dynamic_range_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _dynamic_range_gain,R24
L1140:
	.dbline 3966
; 		  
; 	   if (RAW_compression_gain_exist7 != 0)
	lds R2,_RAW_compression_gain_exist7
	tst R2
	breq L1141
X448:
	.dbline 3967
; 	   	  compression_gain = Compression_Gain_Conversion(RAW_compression_gain7);
	lds R16,_RAW_compression_gain7
	xcall _Compression_Gain_Conversion
	mov R10,R16
	sts _compression_gain,R10
	xjmp L1138
L1141:
	.dbline 3969
; 	   else
; 	   	  compression_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _compression_gain,R24
	.dbline 3970
; 	   }
	xjmp L1138
L1137:
	.dbline 3971
; 	else{
	.dbline 3972
; 	   dolby_surround_ex = NOT_AVAILABLE;
	ldi R24,255
	sts _dolby_surround_ex,R24
	.dbline 3973
; 	   dolby_headphone = NOT_AVAILABLE;
	sts _dolby_headphone,R24
	.dbline 3974
; 	   ad_converter = NOT_AVAILABLE;
	sts _ad_converter,R24
	.dbline 3975
; 	   dynamic_range_gain = NOT_AVAILABLE;
	sts _dynamic_range_gain,R24
	.dbline 3976
; 	   compression_gain = NOT_AVAILABLE;
	sts _compression_gain,R24
	.dbline 3977
; 	   }
L1138:
	.dbline 3979
; 	   
; 	if (RAW_audio_production_info7 != 0){
	lds R2,_RAW_audio_production_info7
	tst R2
	breq L1143
X449:
	.dbline 3979
	.dbline 3980
; 	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level7);
	lds R16,_RAW_DD_mix_level7
	xcall _Dolby_MixLevel_Conversion
	mov R10,R16
	sts _mixlevel,R10
	.dbline 3981
; 	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type7);
	lds R16,_RAW_DD_room_type7
	xcall _Dolby_RoomType_Conversion
	mov R10,R16
	sts _room_type,R10
	.dbline 3982
; 	   }
	xjmp L1144
L1143:
	.dbline 3983
; 	else{
	.dbline 3984
; 	   mixlevel = NOT_AVAILABLE;
	ldi R24,255
	sts _mixlevel,R24
	.dbline 3985
; 	   room_type = NOT_AVAILABLE;
	sts _room_type,R24
	.dbline 3986
; 	   }
L1144:
	.dbline 3987
; 	}
L1131:
	.dbline 3988
;  if (ProgramNumber == NO8){
	lds R24,_ProgramNumber
	cpi R24,56
	breq X464
	xjmp L1145
X464:
X450:
	.dbline 3988
	.dbline 3989
;  	Dolby_Dialogue_Normalization_Conversion8();
	xcall _Dolby_Dialogue_Normalization_Conversion8
	.dbline 3990
; 	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel8);
	lds R16,_RAW_center_mixlevel8
	xcall _Center_Mixlevel_Conversion
	mov R10,R16
	sts _center_mixlevel,R10
	.dbline 3991
; 	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel8);
	lds R16,_RAW_surround_mixlevel8
	xcall _Surround_Mixlevel_Conversion
	mov R10,R16
	sts _surround_mixlevel,R10
	.dbline 3992
; 	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode8);
	lds R16,_RAW_dolby_bitstream_mode8
	xcall _Dolby_Bitstream_Conversion
	mov R10,R16
	sts _dolby_bitstream_mode,R10
	.dbline 3993
; 	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode8);
	lds R16,_RAW_dolby_surround_mode8
	xcall _Dolby_Surround_Conversion
	mov R10,R16
	sts _dolby_surround_mode,R10
	.dbline 3994
; 	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation8);
	lds R16,_RAW_rf_overmodulation8
	xcall _RF_Overmodulation_Conversion
	mov R10,R16
	sts _rf_overmodulation,R10
	.dbline 3995
; 	begin_gain = Begin_Gain_Conversion(RAW_begin_gain8_1, RAW_begin_gain8_2);
	lds R18,_RAW_begin_gain8_2
	lds R16,_RAW_begin_gain8_1
	xcall _Begin_Gain_Conversion
	movw R10,R16
	sts _begin_gain+1,R11
	sts _begin_gain,R10
	.dbline 3996
; 	end_gain = End_Gain_Conversion(RAW_end_gain8_1, RAW_end_gain8_2);
	lds R18,_RAW_end_gain8_2
	lds R16,_RAW_end_gain8_1
	xcall _End_Gain_Conversion
	movw R10,R16
	sts _end_gain+1,R11
	sts _end_gain,R10
	.dbline 3997
; 	original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream8);
	lds R16,_RAW_original_bitstream8
	xcall _Original_Bitstream_Conversion
	mov R10,R16
	sts _original_bitstream,R10
	.dbline 3998
; 	copyright = Copyright_Conversion(RAW_copyright8);
	lds R16,_RAW_copyright8
	xcall _Copyright_Conversion
	mov R10,R16
	sts _copyright,R10
	.dbline 3999
; 	DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter8);
	lds R16,_RAW_DC_highpass_filter8
	xcall _DC_Highpass_Filter_Conversion
	mov R10,R16
	sts _DC_highpass_filter,R10
	.dbline 4000
; 	bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter8);
	lds R16,_RAW_bandwidth_lowpass_filter8
	xcall _Bandwidth_Lowpass_Filter_Conversion
	mov R10,R16
	sts _bandwidth_lowpass_filter,R10
	.dbline 4001
; 	LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter8);
	lds R16,_RAW_LFE_lowpass_filter8
	xcall _LFE_Lowpass_Filter_Conversion
	mov R10,R16
	sts _LFE_lowpass_filter,R10
	.dbline 4002
; 	surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn8);
	lds R16,_RAW_surround_3db_attn8
	xcall _Surround_3db_Attn_Conversion
	mov R10,R16
	sts _surround_3db_attn,R10
	.dbline 4003
; 	surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift8);
	lds R16,_RAW_surround_90_phase_shift8
	xcall _Surround_Phase_Shift_Conversion
	mov R10,R16
	sts _surround_90_phase_shift,R10
	.dbline 4005
; 	   
; 	if (RAW_extra_bitstream_mode1_8 != 0){
	lds R2,_RAW_extra_bitstream_mode1_8
	tst R2
	breq L1147
X451:
	.dbline 4005
	.dbline 4006
; 	   DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix8);
	lds R16,_RAW_DD_stereo_downmix8
	xcall _Dolby_Stereo_Downmix_Conversion
	mov R10,R16
	sts _DD_stereo_downmix,R10
	.dbline 4007
; 	   if (DD_stereo_downmix != 0){
	tst R16
	breq L1149
X452:
	.dbline 4007
	.dbline 4008
; 	   	  DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix8);
	lds R16,_RAW_DD_lt_rt_surround_mix8
	xcall _Dolby_Lt_Rt_Surround_Conversion
	mov R10,R16
	sts _DD_lt_rt_surround_mix,R10
	.dbline 4009
; 	   	  DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix8);
	lds R16,_RAW_DD_lt_rt_center_mix8
	xcall _Dolby_Lt_Rt_Center_Conversion
	mov R10,R16
	sts _DD_lt_rt_center_mix,R10
	.dbline 4010
; 	   	  DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix8);
	lds R16,_RAW_DD_lo_ro_center_mix8
	xcall _Dolby_Lo_Ro_Center_Conversion
	mov R10,R16
	sts _DD_lo_ro_center_mix,R10
	.dbline 4011
; 	   	  DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix8);
	lds R16,_RAW_DD_lo_ro_surround_mix8
	xcall _Dolby_Lo_Ro_Surround_Conversion
	mov R10,R16
	sts _DD_lo_ro_surround_mix,R10
	.dbline 4012
; 		  }
	xjmp L1148
L1149:
	.dbline 4013
; 	   else{
	.dbline 4014
; 	      DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 4015
; 	   	  DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 4016
; 	   	  DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 4017
; 	   	  DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 4018
; 	   	  }
	.dbline 4019
; 	   }
	xjmp L1148
L1147:
	.dbline 4020
; 	else{
	.dbline 4021
; 	   DD_lt_rt_surround_mix = NOT_AVAILABLE;
	ldi R24,255
	sts _DD_lt_rt_surround_mix,R24
	.dbline 4022
; 	   DD_lt_rt_center_mix = NOT_AVAILABLE;
	sts _DD_lt_rt_center_mix,R24
	.dbline 4023
; 	   DD_stereo_downmix = NOT_AVAILABLE;
	sts _DD_stereo_downmix,R24
	.dbline 4024
; 	   DD_lo_ro_center_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_center_mix,R24
	.dbline 4025
; 	   DD_lo_ro_surround_mix = NOT_AVAILABLE;
	sts _DD_lo_ro_surround_mix,R24
	.dbline 4026
; 	   }
L1148:
	.dbline 4028
; 	   
; 	if (RAW_extra_bitstream_mode2_8 != 0){
	lds R2,_RAW_extra_bitstream_mode2_8
	tst R2
	breq L1151
X453:
	.dbline 4028
	.dbline 4029
; 	   dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex8);
	lds R16,_RAW_dolby_surround_ex8
	xcall _Dolby_Surround_Ex_Conversion
	mov R10,R16
	sts _dolby_surround_ex,R10
	.dbline 4030
; 	   dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone8);
	lds R16,_RAW_dolby_headphone8
	xcall _Dolby_Headphone_Conversion
	mov R10,R16
	sts _dolby_headphone,R10
	.dbline 4031
; 	   ad_converter = AD_Converter_Conversion(RAW_ad_converter8);
	lds R16,_RAW_ad_converter8
	xcall _AD_Converter_Conversion
	mov R10,R16
	sts _ad_converter,R10
	.dbline 4032
; 	   if (RAW_dynamic_range_gain_exist8 != 0)
	lds R2,_RAW_dynamic_range_gain_exist8
	tst R2
	breq L1153
X454:
	.dbline 4033
; 	   	  dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain8);
	lds R16,_RAW_dynamic_range_gain8
	xcall _Dynamic_Range_Gain_Conversion
	mov R10,R16
	sts _dynamic_range_gain,R10
	xjmp L1154
L1153:
	.dbline 4035
; 	   else
; 	   	  dynamic_range_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _dynamic_range_gain,R24
L1154:
	.dbline 4037
; 		  
; 	   if (RAW_compression_gain_exist8 != 0)
	lds R2,_RAW_compression_gain_exist8
	tst R2
	breq L1155
X455:
	.dbline 4038
; 	   	  compression_gain = Compression_Gain_Conversion(RAW_compression_gain8);
	lds R16,_RAW_compression_gain8
	xcall _Compression_Gain_Conversion
	mov R10,R16
	sts _compression_gain,R10
	xjmp L1152
L1155:
	.dbline 4040
; 	   else
; 	   	  compression_gain = NOT_AVAILABLE;
	ldi R24,255
	sts _compression_gain,R24
	.dbline 4041
; 	   }
	xjmp L1152
L1151:
	.dbline 4042
; 	else{
	.dbline 4043
; 	   dolby_surround_ex = NOT_AVAILABLE;
	ldi R24,255
	sts _dolby_surround_ex,R24
	.dbline 4044
; 	   dolby_headphone = NOT_AVAILABLE;
	sts _dolby_headphone,R24
	.dbline 4045
; 	   ad_converter = NOT_AVAILABLE;
	sts _ad_converter,R24
	.dbline 4046
; 	   dynamic_range_gain = NOT_AVAILABLE;
	sts _dynamic_range_gain,R24
	.dbline 4047
; 	   compression_gain = NOT_AVAILABLE;
	sts _compression_gain,R24
	.dbline 4048
; 	   }
L1152:
	.dbline 4049
; 	if (RAW_audio_production_info8 != 0){
	lds R2,_RAW_audio_production_info8
	tst R2
	breq L1157
X456:
	.dbline 4049
	.dbline 4050
; 	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level8);
	lds R16,_RAW_DD_mix_level8
	xcall _Dolby_MixLevel_Conversion
	mov R10,R16
	sts _mixlevel,R10
	.dbline 4051
; 	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type8);
	lds R16,_RAW_DD_room_type8
	xcall _Dolby_RoomType_Conversion
	mov R10,R16
	sts _room_type,R10
	.dbline 4052
; 	   }
	xjmp L1158
L1157:
	.dbline 4053
; 	else{
	.dbline 4054
; 	   mixlevel = NOT_AVAILABLE;
	ldi R24,255
	sts _mixlevel,R24
	.dbline 4055
; 	   room_type = NOT_AVAILABLE;
	sts _room_type,R24
	.dbline 4056
; 	   }
L1158:
	.dbline 4057
; 	}
L1145:
	.dbline -2
L1046:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbend
	.dbfunc e Dolby_Bitstream_Format_Conversion _Dolby_Bitstream_Format_Conversion fV
;           data -> <dead>
	.even
_Dolby_Bitstream_Format_Conversion::
	.dbline -1
	.dbline 4064
;  
; }
; /****************************************************************/
; // format =  1 (PCM), 2 (Dolby Digital), 3 (Dolby E)
; /****************************************************************/
; void Dolby_Bitstream_Format_Conversion(void)
; {
	.dbline 4067
;  unsigned char data;
;  
;  if (mode == MODE1){
	lds R24,_mode
	cpi R24,1
	breq X480
	xjmp L1160
X480:
X465:
	.dbline 4067
	.dbline 4068
; 	if (lock_status == 0)
	lds R2,_lock_status
	tst R2
	brne L1162
X466:
	.dbline 4069
; 	   Dformat = 0;
	clr R2
	sts _Dformat,R2
	xjmp L1161
L1162:
	.dbline 4070
; 	else{
	.dbline 4071
; 	  switch(RAW_bitstream_format){
	lds R16,_RAW_bitstream_format
	clr R17
	cpi R16,48
	ldi R30,0
	cpc R17,R30
	breq L1170
X467:
	ldi R24,48
	ldi R25,0
	cp R24,R16
	cpc R25,R17
	brlt L1175
X468:
L1174:
	cpi R16,16
	ldi R30,0
	cpc R17,R30
	breq L1168
X469:
	ldi R24,16
	ldi R25,0
	cp R24,R16
	cpc R25,R17
	brlt L1177
X470:
L1176:
	cpi R16,0
	cpc R16,R17
	breq L1167
X471:
	xjmp L1164
L1177:
	cpi R16,32
	ldi R30,0
	cpc R17,R30
	breq L1169
X472:
	xjmp L1164
L1175:
	cpi R16,80
	ldi R30,0
	cpc R17,R30
	breq L1172
X473:
	ldi R24,80
	ldi R25,0
	cp R24,R16
	cpc R25,R17
	brlt L1179
X474:
L1178:
	cpi R16,64
	ldi R30,0
	cpc R17,R30
	breq L1171
X475:
	xjmp L1164
L1179:
	cpi R16,96
	ldi R30,0
	cpc R17,R30
	breq L1173
X476:
	xjmp L1164
L1167:
	.dbline 4073
;  	  	 case 0:					  //Dolby Digital 32 bit
; 	  	   Dformat = 2;			  
	ldi R24,2
	sts _Dformat,R24
	.dbline 4074
; 		   break;
	xjmp L1161
L1168:
	.dbline 4076
; 	  	 case 0x10:					  //Dolby D 16-bit ch 1
; 	   	   Dformat = 2;			  
	ldi R24,2
	sts _Dformat,R24
	.dbline 4077
; 		   break;
	xjmp L1161
L1169:
	.dbline 4079
; 	  	 case 0x20:					  //Dolby D 16-bit ch 2
; 	  	   Dformat = 2;			  
	ldi R24,2
	sts _Dformat,R24
	.dbline 4080
; 		   break;
	xjmp L1161
L1170:
	.dbline 4082
; 	  	 case 0x30:					  //Dolby D 16-bit ch 1 & 2
; 	  	   Dformat = 2;			  
	ldi R24,2
	sts _Dformat,R24
	.dbline 4083
; 		   break;
	xjmp L1161
L1171:
	.dbline 4085
; 	  	 case 0x40:					  //Dolby E 24-bit 
; 	  	   Dformat = 3;
	ldi R24,3
	sts _Dformat,R24
	.dbline 4086
; 		   break;
	xjmp L1161
L1172:
	.dbline 4088
; 	  	 case 0x50:					  //Dolby E 20-bit 
; 	  	   Dformat = 3;
	ldi R24,3
	sts _Dformat,R24
	.dbline 4089
; 		   break;
	xjmp L1161
L1173:
	.dbline 4091
; 	   	 case 0x60:					  //Dolby E 16-bit 
; 	  	   Dformat = 3;
	ldi R24,3
	sts _Dformat,R24
	.dbline 4092
; 		   break;
	xjmp L1161
L1164:
	.dbline 4094
; 	  	 default:				  	  //PCM
; 	  	   Dformat = 1;
	ldi R24,1
	sts _Dformat,R24
	.dbline 4095
; 		   }
	.dbline 4096
; 	 	}
	.dbline 4097
; 	}
	xjmp L1161
L1160:
	.dbline 4099
; 	
;  else{
	.dbline 4100
;     if (multi_mode_active){
	lds R2,_multi_mode_active
	tst R2
	breq L1180
X477:
	.dbline 4100
	.dbline 4101
; 	   if (Astatus_mode2 == 0)
	lds R2,_Astatus_mode2
	tst R2
	brne L1182
X478:
	.dbline 4102
; 	   	  Dformat = 0;   //No Lock
	clr R2
	sts _Dformat,R2
	xjmp L1181
L1182:
	.dbline 4104
; 	   else
; 	      Dformat = 1;   //PCM
	ldi R24,1
	sts _Dformat,R24
	.dbline 4105
; 	   }
	xjmp L1181
L1180:
	.dbline 4106
; 	else{
	.dbline 4107
; 	   if (Astatus == 0)
	lds R2,_Astatus
	tst R2
	brne L1184
X479:
	.dbline 4108
; 	   	  Dformat = 0;   //No Lock
	clr R2
	sts _Dformat,R2
	xjmp L1185
L1184:
	.dbline 4110
; 	   else
; 	      Dformat = 1;   //PCM
	ldi R24,1
	sts _Dformat,R24
L1185:
	.dbline 4111
; 	   }
L1181:
	.dbline 4112
; 	}
L1161:
	.dbline -2
L1159:
	.dbline 0 ; func end
	ret
	.dbsym l data 1 c
	.dbend
	.dbfunc e Dolby_Frame_Rate_Conversion _Dolby_Frame_Rate_Conversion fV
	.even
_Dolby_Frame_Rate_Conversion::
	.dbline -1
	.dbline 4118
;   
;    
; }
; /****************************************************************/
; void Dolby_Frame_Rate_Conversion(void)
; {
	.dbline 4120
;  //if (update_dolby_frame_rate == YES){
;  	if (Dformat == 3)	
	lds R24,_Dformat
	cpi R24,3
	brne L1187
X481:
	.dbline 4121
; 	  frame_rate = RAW_dolby_frame_rate;
	lds R2,_RAW_dolby_frame_rate
	sts _frame_rate,R2
	xjmp L1188
L1187:
	.dbline 4123
; 	else
; 	  frame_rate = 255;
	ldi R24,255
	sts _frame_rate,R24
L1188:
	.dbline -2
L1186:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Program_Configuration_Conversion _Dolby_Program_Configuration_Conversion fV
	.even
_Dolby_Program_Configuration_Conversion::
	.dbline -1
	.dbline 4146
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
	.dbline 4148
;  //if (update_program_configuration == YES){
; 	if (Dformat == 3){
	lds R24,_Dformat
	cpi R24,3
	brne L1190
X482:
	.dbline 4148
	.dbline 4149
; 	   configuration = RAW_program_configuration;
	lds R2,_RAW_program_configuration
	sts _configuration,R2
	.dbline 4151
; 	   //update_program_configuration = NO;
; 	   }
L1190:
	.dbline -2
L1189:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Digital_Program_Configuration_Conversion _Dolby_Digital_Program_Configuration_Conversion fV
	.even
_Dolby_Digital_Program_Configuration_Conversion::
	.dbline -1
	.dbline 4156
; 	//}
; }
; /****************************************************************/
; void Dolby_Digital_Program_Configuration_Conversion(void)
; {
	.dbline 4158
;  //if (update_DD_program_configuration == YES){
;  	if (Dformat == 2){	// aslong as it is Dolby Digital
	lds R24,_Dformat
	cpi R24,2
	breq X499
	xjmp L1193
X499:
X483:
	.dbline 4158
	.dbline 4159
;  		switch(RAW_DD_program_configuration){
	lds R16,_RAW_DD_program_configuration
	clr R17
	cpi R16,96
	ldi R30,0
	cpc R17,R30
	breq L1201
X484:
	ldi R24,96
	ldi R25,0
	cp R24,R16
	cpc R25,R17
	brlt L1216
X485:
L1215:
	cpi R16,32
	ldi R30,0
	cpc R17,R30
	breq L1199
X486:
	ldi R24,32
	ldi R25,0
	cp R24,R16
	cpc R25,R17
	brlt L1218
X487:
L1217:
	cpi R16,0
	cpc R16,R17
	breq L1198
X488:
	xjmp L1195
L1218:
	cpi R16,64
	ldi R30,0
	cpc R17,R30
	breq L1200
X489:
	xjmp L1195
L1216:
	cpi R16,160
	ldi R30,0
	cpc R17,R30
	breq L1207
X490:
	ldi R24,160
	ldi R25,0
	cp R24,R16
	cpc R25,R17
	brlt L1220
X491:
L1219:
	cpi R16,128
	ldi R30,0
	cpc R17,R30
	breq L1204
X492:
	xjmp L1195
L1220:
	cpi R16,192
	ldi R30,0
	cpc R17,R30
	breq L1210
X493:
	xjmp L1195
L1198:
	.dbline 4161
;  	  	   case 0x00:					  //1+1
; 	  	   		configuration = 0;
	clr R2
	sts _configuration,R2
	.dbline 4162
; 				break;
	xjmp L1196
L1199:
	.dbline 4164
; 	  	   case 0x20:					  //1/0
; 	       		configuration = 1;
	ldi R24,1
	sts _configuration,R24
	.dbline 4165
; 				break;
	xjmp L1196
L1200:
	.dbline 4167
; 	  	   case 0x40:					  //2/0
; 	  	   		configuration = 2;
	ldi R24,2
	sts _configuration,R24
	.dbline 4168
; 				break;
	xjmp L1196
L1201:
	.dbline 4170
; 	  	   case 0x60:					  //3/0
; 	  	   		configuration = 3;
	ldi R24,3
	sts _configuration,R24
	.dbline 4171
; 				if (RAW_LFE_configuration != 0)
	lds R2,_RAW_LFE_configuration
	tst R2
	breq L1196
X494:
	.dbline 4172
;   				   configuration = 12;
	ldi R24,12
	sts _configuration,R24
	.dbline 4173
; 				break;
	xjmp L1196
L1204:
	.dbline 4175
; 	  	   case 0x80:					  //2/1
; 	  	   		configuration = 4;
	ldi R24,4
	sts _configuration,R24
	.dbline 4176
; 				if (RAW_LFE_configuration != 0)
	lds R2,_RAW_LFE_configuration
	tst R2
	breq L1196
X495:
	.dbline 4177
;   				   configuration = 11;
	ldi R24,11
	sts _configuration,R24
	.dbline 4178
; 				break;
	xjmp L1196
L1207:
	.dbline 4180
; 	  	   case 0xA0:					  //3/1
; 	  	   		configuration = 5;
	ldi R24,5
	sts _configuration,R24
	.dbline 4181
; 				if (RAW_LFE_configuration != 0)
	lds R2,_RAW_LFE_configuration
	tst R2
	breq L1196
X496:
	.dbline 4182
;   				   configuration = 10;
	ldi R24,10
	sts _configuration,R24
	.dbline 4183
; 				break;
	xjmp L1196
L1210:
	.dbline 4185
; 	  	   case 0xC0:					  //2/2
; 	  	   		configuration = 6;
	ldi R24,6
	sts _configuration,R24
	.dbline 4186
; 				if (RAW_LFE_configuration != 0)
	lds R2,_RAW_LFE_configuration
	tst R2
	breq L1196
X497:
	.dbline 4187
;   				   configuration = 9;
	ldi R24,9
	sts _configuration,R24
	.dbline 4188
; 				break;
	xjmp L1196
L1195:
	.dbline 4190
; 	  	   default:				  		  //3/2
; 	  	   		configuration = 7;
	ldi R24,7
	sts _configuration,R24
	.dbline 4191
; 				if (RAW_LFE_configuration != 0)
	lds R2,_RAW_LFE_configuration
	tst R2
	breq L1213
X498:
	.dbline 4192
; 				   configuration = 8;
	ldi R24,8
	sts _configuration,R24
L1213:
	.dbline 4193
; 				}
L1196:
	.dbline 4197
; 	   		//}
;        //update_DD_program_configuration = NO;
; 	   //update_LFE_configuration = NO;
; 	   }
L1193:
	.dbline -2
L1192:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Digital_Data_Rate_Conversion _Dolby_Digital_Data_Rate_Conversion fV
	.even
_Dolby_Digital_Data_Rate_Conversion::
	.dbline -1
	.dbline 4201
; }
; /****************************************************************/
; void Dolby_Digital_Data_Rate_Conversion(void)
; {
	.dbline 4202
;  if (Dformat == 2)
	lds R24,_Dformat
	cpi R24,2
	brne L1222
X500:
	.dbline 4203
;  	data_rate = RAW_dolby_digital_data_rate;
	lds R2,_RAW_dolby_digital_data_rate
	sts _data_rate,R2
	xjmp L1223
L1222:
	.dbline 4205
;  else
;  	data_rate = 255;
	ldi R24,255
	sts _data_rate,R24
L1223:
	.dbline -2
L1221:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Dialogue_Normalization_Conversion1 _Dolby_Dialogue_Normalization_Conversion1 fV
	.even
_Dolby_Dialogue_Normalization_Conversion1::
	.dbline -1
	.dbline 4259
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
	.dbline 4261
;  	//if (update_dialogue_normalization1 == YES){
;  	   dialnorm1 = RAW_DD_dialogue_normalization1;
	lds R2,_RAW_DD_dialogue_normalization1
	sts _dialnorm1,R2
	.dbline 4262
; 	   dialnorm = dialnorm1;
	sts _dialnorm,R2
	.dbline -2
L1224:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Dialogue_Normalization_Conversion2 _Dolby_Dialogue_Normalization_Conversion2 fV
	.even
_Dolby_Dialogue_Normalization_Conversion2::
	.dbline -1
	.dbline 4269
; 	   //update_dialogue_normalization1 = NO;
; 	   //}
; 
; }
; /****************************************************************/
; void Dolby_Dialogue_Normalization_Conversion2(void)
; {
	.dbline 4271
;  	//if (update_dialogue_normalization2 == YES){
;  	   dialnorm2 = RAW_DD_dialogue_normalization2;
	lds R2,_RAW_DD_dialogue_normalization2
	sts _dialnorm2,R2
	.dbline 4272
; 	   dialnorm = dialnorm2;
	sts _dialnorm,R2
	.dbline -2
L1225:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Dialogue_Normalization_Conversion3 _Dolby_Dialogue_Normalization_Conversion3 fV
	.even
_Dolby_Dialogue_Normalization_Conversion3::
	.dbline -1
	.dbline 4278
; 	   //update_dialogue_normalization2 = NO;
; 	   //}
; 
; }/****************************************************************/
; void Dolby_Dialogue_Normalization_Conversion3(void)
; {
	.dbline 4280
;  	//if (update_dialogue_normalization3 == YES){
;  	   dialnorm3 = RAW_DD_dialogue_normalization3;
	lds R2,_RAW_DD_dialogue_normalization3
	sts _dialnorm3,R2
	.dbline 4281
; 	   dialnorm = dialnorm3;
	sts _dialnorm,R2
	.dbline -2
L1226:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Dialogue_Normalization_Conversion4 _Dolby_Dialogue_Normalization_Conversion4 fV
	.even
_Dolby_Dialogue_Normalization_Conversion4::
	.dbline -1
	.dbline 4287
; 	   //update_dialogue_normalization3 = NO;
; 	   //}
; 
; }/****************************************************************/
; void Dolby_Dialogue_Normalization_Conversion4(void)
; {
	.dbline 4289
;  	//if (update_dialogue_normalization4 == YES){
;  	   dialnorm4 = RAW_DD_dialogue_normalization4;
	lds R2,_RAW_DD_dialogue_normalization4
	sts _dialnorm4,R2
	.dbline 4290
; 	   dialnorm = dialnorm4;
	sts _dialnorm,R2
	.dbline -2
L1227:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Dialogue_Normalization_Conversion5 _Dolby_Dialogue_Normalization_Conversion5 fV
	.even
_Dolby_Dialogue_Normalization_Conversion5::
	.dbline -1
	.dbline 4296
; 	   //update_dialogue_normalization4 = NO;
; 	   //}
; 
; }/****************************************************************/
; void Dolby_Dialogue_Normalization_Conversion5(void)
; {
	.dbline 4298
;  	//if (update_dialogue_normalization5 == YES){
;  	   dialnorm5 = RAW_DD_dialogue_normalization5;
	lds R2,_RAW_DD_dialogue_normalization5
	sts _dialnorm5,R2
	.dbline 4299
; 	   dialnorm = dialnorm5;
	sts _dialnorm,R2
	.dbline -2
L1228:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Dialogue_Normalization_Conversion6 _Dolby_Dialogue_Normalization_Conversion6 fV
	.even
_Dolby_Dialogue_Normalization_Conversion6::
	.dbline -1
	.dbline 4305
; 	   //update_dialogue_normalization5 = NO;
; 	   //}
; 
; }/****************************************************************/
; void Dolby_Dialogue_Normalization_Conversion6(void)
; {
	.dbline 4307
;  	//if (update_dialogue_normalization6 == YES){
;  	   dialnorm6 = RAW_DD_dialogue_normalization6;
	lds R2,_RAW_DD_dialogue_normalization6
	sts _dialnorm6,R2
	.dbline 4308
; 	   dialnorm = dialnorm6;
	sts _dialnorm,R2
	.dbline -2
L1229:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Dialogue_Normalization_Conversion7 _Dolby_Dialogue_Normalization_Conversion7 fV
	.even
_Dolby_Dialogue_Normalization_Conversion7::
	.dbline -1
	.dbline 4314
; 	   //update_dialogue_normalization6 = NO;
; 	   //}
; 
; }/****************************************************************/
; void Dolby_Dialogue_Normalization_Conversion7(void)
; {
	.dbline 4316
;  	//if (update_dialogue_normalization7 == YES){
;  	   dialnorm7 = RAW_DD_dialogue_normalization7;
	lds R2,_RAW_DD_dialogue_normalization7
	sts _dialnorm7,R2
	.dbline 4317
; 	   dialnorm = dialnorm7;
	sts _dialnorm,R2
	.dbline -2
L1230:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_Dialogue_Normalization_Conversion8 _Dolby_Dialogue_Normalization_Conversion8 fV
	.even
_Dolby_Dialogue_Normalization_Conversion8::
	.dbline -1
	.dbline 4323
; 	   //update_dialogue_normalization7 = NO;
; 	   //}
; 
; }/****************************************************************/
; void Dolby_Dialogue_Normalization_Conversion8(void)
; {
	.dbline 4325
;  	//if (update_dialogue_normalization8 == YES){
;  	   dialnorm8 = RAW_DD_dialogue_normalization8;
	lds R2,_RAW_DD_dialogue_normalization8
	sts _dialnorm8,R2
	.dbline 4326
; 	   dialnorm = dialnorm8;
	sts _dialnorm,R2
	.dbline -2
L1231:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e Dolby_MixLevel_Conversion _Dolby_MixLevel_Conversion fc
;          data1 -> R20
;           data -> R16
	.even
_Dolby_MixLevel_Conversion::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 4333
; 	   //update_dialogue_normalization8 = NO;
; 	   //}
; 
; }
; /****************************************************************/
; unsigned char Dolby_MixLevel_Conversion(unsigned char data)
; {
	.dbline 4336
; 	unsigned char data1;
; 	
; 	data = data >> 1;
	lsr R16
	.dbline 4337
; 	data1 = data + 80;
	mov R20,R16
	subi R20,176    ; addi 80
	.dbline 4339
; 	 
;     return data1;
	mov R16,R20
	.dbline -2
L1232:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r data1 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e Dolby_RoomType_Conversion _Dolby_RoomType_Conversion fc
;          data1 -> R10
;           data -> R16
	.even
_Dolby_RoomType_Conversion::
	st -y,R10
	.dbline -1
	.dbline 4343
; }
; /****************************************************************/
; unsigned char Dolby_RoomType_Conversion(unsigned char data)
; {
	.dbline 4346
; 	unsigned char data1;
; 	
; 	data = data >> 6;
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	.dbline 4347
; 	data1 = data;
	mov R10,R16
	.dbline 4349
; 	 
;     return data1;
	.dbline -2
L1233:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data1 10 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e Dolby_Lt_Rt_Surround_Conversion _Dolby_Lt_Rt_Surround_Conversion fc
;          data1 -> R10
;           data -> R16
	.even
_Dolby_Lt_Rt_Surround_Conversion::
	st -y,R10
	.dbline -1
	.dbline 4353
; }
; /****************************************************************/
; unsigned char Dolby_Lt_Rt_Surround_Conversion(unsigned char data)
; {
	.dbline 4354
;  unsigned char data1=0;
	.dbline 4356
;  
;  data = data >> 3;
	lsr R16
	lsr R16
	lsr R16
	.dbline 4357
;  data1 = data;
	mov R10,R16
	.dbline 4359
;  
;  return data1;
	.dbline -2
L1234:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data1 10 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e Dolby_Lt_Rt_Center_Conversion _Dolby_Lt_Rt_Center_Conversion fc
;          data1 -> R10
;           data -> R16
	.even
_Dolby_Lt_Rt_Center_Conversion::
	st -y,R10
	.dbline -1
	.dbline 4363
; }
; /****************************************************************/
; unsigned char Dolby_Lt_Rt_Center_Conversion(unsigned char data)
; {
	.dbline 4364
;  unsigned char data1=0;
	.dbline 4366
;  
;  data1 = data;
	mov R10,R16
	.dbline 4368
;  
;  return data1;
	.dbline -2
L1235:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data1 10 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e Dolby_Stereo_Downmix_Conversion _Dolby_Stereo_Downmix_Conversion fc
;          data1 -> R10
;           data -> R16
	.even
_Dolby_Stereo_Downmix_Conversion::
	st -y,R10
	.dbline -1
	.dbline 4372
; }
; /****************************************************************/
; unsigned char Dolby_Stereo_Downmix_Conversion(unsigned char data)
; {
	.dbline 4373
;  unsigned char data1=0;
	clr R10
	.dbline 4375
;  
;  data1 = data1 >> 6;
	lsr R10
	lsr R10
	lsr R10
	lsr R10
	lsr R10
	lsr R10
	.dbline 4376
;  data = data1;
	.dbline 4378
;  
;  return data1;
	mov R16,R10
	.dbline -2
L1236:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data1 10 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e Dolby_Lo_Ro_Center_Conversion _Dolby_Lo_Ro_Center_Conversion fc
;          data1 -> R10
;           data -> R16
	.even
_Dolby_Lo_Ro_Center_Conversion::
	st -y,R10
	.dbline -1
	.dbline 4382
; }
; /****************************************************************/
; unsigned char Dolby_Lo_Ro_Center_Conversion(unsigned char data)
; {
	.dbline 4383
;  unsigned char data1=0;
	.dbline 4385
;  
;  data1 = data;
	mov R10,R16
	.dbline 4387
;  
;  return data1;
	.dbline -2
L1237:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data1 10 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e Dolby_SampleRate_Conversion _Dolby_SampleRate_Conversion fc
;          data1 -> R10
;           data -> R16
	.even
_Dolby_SampleRate_Conversion::
	st -y,R10
	.dbline -1
	.dbline 4391
; }
; /****************************************************************/
; unsigned char Dolby_SampleRate_Conversion(unsigned char data)
; {
	.dbline 4392
;  unsigned char data1=0;
	.dbline 4394
;  
;  data = data >> 6;
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	.dbline 4395
;  data1 = data;
	mov R10,R16
	.dbline 4397
;  
;  return data1;
	.dbline -2
L1238:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data1 10 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e Dolby_Lo_Ro_Surround_Conversion _Dolby_Lo_Ro_Surround_Conversion fc
;          data1 -> R10
;           data -> R16
	.even
_Dolby_Lo_Ro_Surround_Conversion::
	st -y,R10
	.dbline -1
	.dbline 4401
; }
; /****************************************************************/
; unsigned char Dolby_Lo_Ro_Surround_Conversion(unsigned char data)
; {
	.dbline 4402
;  unsigned char data1=0;
	.dbline 4404
;  
;  data = data >> 3;
	lsr R16
	lsr R16
	lsr R16
	.dbline 4405
;  data1 = data;
	mov R10,R16
	.dbline 4407
;  
;  return data1;
	.dbline -2
L1239:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data1 10 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e Dolby_Surround_Ex_Conversion _Dolby_Surround_Ex_Conversion fc
;          data1 -> R10
;           data -> R16
	.even
_Dolby_Surround_Ex_Conversion::
	st -y,R10
	.dbline -1
	.dbline 4411
; }
; /****************************************************************/
; unsigned char Dolby_Surround_Ex_Conversion(unsigned char data)
; {
	.dbline 4412
;  unsigned char data1=0;
	.dbline 4414
;  
;  data = data >> 5;
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	.dbline 4415
;  data1 = data;
	mov R10,R16
	.dbline 4417
;  
;  return data1;
	.dbline -2
L1240:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data1 10 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e Dolby_Headphone_Conversion _Dolby_Headphone_Conversion fc
;          data1 -> R10
;           data -> R16
	.even
_Dolby_Headphone_Conversion::
	st -y,R10
	.dbline -1
	.dbline 4421
; }
; /****************************************************************/
; unsigned char Dolby_Headphone_Conversion(unsigned char data)
; {
	.dbline 4422
;  unsigned char data1=0;
	.dbline 4424
;  
;  data = data >> 3;
	lsr R16
	lsr R16
	lsr R16
	.dbline 4425
;  data1 = data;
	mov R10,R16
	.dbline 4427
;  
;  return data1;
	.dbline -2
L1241:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data1 10 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e AD_Converter_Conversion _AD_Converter_Conversion fc
;          data1 -> R10
;           data -> R16
	.even
_AD_Converter_Conversion::
	st -y,R10
	.dbline -1
	.dbline 4431
; }
; /****************************************************************/
; unsigned char AD_Converter_Conversion(unsigned char data)
; {
	.dbline 4432
;  unsigned char data1=0;
	.dbline 4434
;  
;  data = data >> 2;
	lsr R16
	lsr R16
	.dbline 4435
;  data1 = data;
	mov R10,R16
	.dbline 4437
;  
;  return data1;
	.dbline -2
L1242:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data1 10 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e Original_Bitstream_Conversion _Original_Bitstream_Conversion fc
;          data1 -> R10
;           data -> R16
	.even
_Original_Bitstream_Conversion::
	st -y,R10
	.dbline -1
	.dbline 4441
; }
; /****************************************************************/
; unsigned char Original_Bitstream_Conversion(unsigned char data)
; {
	.dbline 4442
;  unsigned char data1=0;
	.dbline 4444
;  
;  data = data >> 6;
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	.dbline 4445
;  data1 = data;
	mov R10,R16
	.dbline 4447
;  
;  return data1;
	.dbline -2
L1243:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data1 10 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e Copyright_Conversion _Copyright_Conversion fc
;          data1 -> R10
;           data -> R16
	.even
_Copyright_Conversion::
	st -y,R10
	.dbline -1
	.dbline 4451
; }
; /****************************************************************/
; unsigned char Copyright_Conversion(unsigned char data)
; {
	.dbline 4452
;  unsigned char data1=0;
	.dbline 4454
;  
;  data = data >> 5;
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	.dbline 4455
;  data1 = data;
	mov R10,R16
	.dbline 4457
;  
;  return data1;
	.dbline -2
L1244:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data1 10 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e DC_Highpass_Filter_Conversion _DC_Highpass_Filter_Conversion fc
;          data1 -> R10
;           data -> R16
	.even
_DC_Highpass_Filter_Conversion::
	st -y,R10
	.dbline -1
	.dbline 4461
; }
; /****************************************************************/
; unsigned char DC_Highpass_Filter_Conversion(unsigned char data)
; {
	.dbline 4462
;  unsigned char data1=0;
	.dbline 4464
;  
;  data = data >> 4;
	mov R24,R16
	swap R24
	andi R24,#0x0F
	mov R16,R24
	.dbline 4465
;  data1 = data;
	mov R10,R24
	.dbline 4467
;  
;  return data1;
	.dbline -2
L1245:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data1 10 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e Bandwidth_Lowpass_Filter_Conversion _Bandwidth_Lowpass_Filter_Conversion fc
;          data1 -> R10
;           data -> R16
	.even
_Bandwidth_Lowpass_Filter_Conversion::
	st -y,R10
	.dbline -1
	.dbline 4471
; }
; /****************************************************************/
; unsigned char Bandwidth_Lowpass_Filter_Conversion(unsigned char data)
; {
	.dbline 4472
;  unsigned char data1=0;
	.dbline 4474
;  
;  data = data >> 3;
	lsr R16
	lsr R16
	lsr R16
	.dbline 4475
;  data1 = data;
	mov R10,R16
	.dbline 4477
;  
;  return data1;
	.dbline -2
L1246:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data1 10 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e LFE_Lowpass_Filter_Conversion _LFE_Lowpass_Filter_Conversion fc
;          data1 -> R10
;           data -> R16
	.even
_LFE_Lowpass_Filter_Conversion::
	st -y,R10
	.dbline -1
	.dbline 4481
; }
; /****************************************************************/
; unsigned char LFE_Lowpass_Filter_Conversion(unsigned char data)
; {
	.dbline 4482
;  unsigned char data1=0;
	.dbline 4484
;  
;  data = data >> 2;
	lsr R16
	lsr R16
	.dbline 4485
;  data1 = data;
	mov R10,R16
	.dbline 4487
;  
;  return data1;
	.dbline -2
L1247:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data1 10 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e Surround_3db_Attn_Conversion _Surround_3db_Attn_Conversion fc
;          data1 -> R10
;           data -> R16
	.even
_Surround_3db_Attn_Conversion::
	st -y,R10
	.dbline -1
	.dbline 4491
; }
; /****************************************************************/
; unsigned char Surround_3db_Attn_Conversion(unsigned char data)
; {
	.dbline 4492
;  unsigned char data1=0;
	.dbline 4494
;  
;  data = data >> 1;
	lsr R16
	.dbline 4495
;  data1 = data;
	mov R10,R16
	.dbline 4497
;  
;  return data1;
	.dbline -2
L1248:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data1 10 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e Surround_Phase_Shift_Conversion _Surround_Phase_Shift_Conversion fc
;          data1 -> R10
;           data -> R16
	.even
_Surround_Phase_Shift_Conversion::
	st -y,R10
	.dbline -1
	.dbline 4501
; }
; /****************************************************************/
; unsigned char Surround_Phase_Shift_Conversion(unsigned char data)
; {
	.dbline 4502
;  unsigned char data1=0;
	.dbline 4504
;  
;  data1 = data;
	mov R10,R16
	.dbline 4506
;  
;  return data1;
	.dbline -2
L1249:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data1 10 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e Dynamic_Range_Gain_Conversion _Dynamic_Range_Gain_Conversion fc
;          data1 -> R10
;           data -> R16
	.even
_Dynamic_Range_Gain_Conversion::
	st -y,R10
	.dbline -1
	.dbline 4510
; }
; /****************************************************************/
; unsigned char Dynamic_Range_Gain_Conversion(unsigned char data)
; {
	.dbline 4511
;  unsigned char data1=0;
	.dbline 4513
;  
;  data1 = data;
	mov R10,R16
	.dbline 4515
;  
;  return data1;
	.dbline -2
L1250:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data1 10 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e Compression_Gain_Conversion _Compression_Gain_Conversion fc
;          data1 -> R10
;           data -> R16
	.even
_Compression_Gain_Conversion::
	st -y,R10
	.dbline -1
	.dbline 4519
; }
; /****************************************************************/
; unsigned char Compression_Gain_Conversion(unsigned char data)
; {
	.dbline 4520
;  unsigned char data1=0;
	.dbline 4522
;  
;  data1 = data;
	mov R10,R16
	.dbline 4524
;  
;  return data1;
	.dbline -2
L1251:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data1 10 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e Center_Mixlevel_Conversion _Center_Mixlevel_Conversion fc
;          data1 -> R10
;           data -> R16
	.even
_Center_Mixlevel_Conversion::
	st -y,R10
	.dbline -1
	.dbline 4528
; }
; /****************************************************************/
; unsigned char Center_Mixlevel_Conversion(unsigned char data)
; {
	.dbline 4529
;  unsigned char data1=0;
	.dbline 4531
;  
;  data = data >> 2;
	lsr R16
	lsr R16
	.dbline 4532
;  data1 = data;
	mov R10,R16
	.dbline 4534
;   
;  return data1;
	.dbline -2
L1252:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data1 10 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e Surround_Mixlevel_Conversion _Surround_Mixlevel_Conversion fc
;          data1 -> R10
;           data -> R16
	.even
_Surround_Mixlevel_Conversion::
	st -y,R10
	.dbline -1
	.dbline 4538
; }
; /****************************************************************/
; unsigned char Surround_Mixlevel_Conversion(unsigned char data)
; {
	.dbline 4539
;  unsigned char data1=0;
	.dbline 4541
;  
;  data1 = data;
	mov R10,R16
	.dbline 4543
;  
;  return data1;
	.dbline -2
L1253:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data1 10 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e Dolby_Bitstream_Conversion _Dolby_Bitstream_Conversion fc
;          data1 -> R10
;           data -> R16
	.even
_Dolby_Bitstream_Conversion::
	st -y,R10
	.dbline -1
	.dbline 4547
; }
; /****************************************************************/
; unsigned char Dolby_Bitstream_Conversion(unsigned char data)
; {
	.dbline 4548
;  unsigned char data1=0;
	.dbline 4550
;  
;  data = data >> 4;
	mov R24,R16
	swap R24
	andi R24,#0x0F
	mov R16,R24
	.dbline 4551
;  data1 = data;
	mov R10,R24
	.dbline 4553
;  
;  return data1;
	.dbline -2
L1254:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data1 10 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e Dolby_Surround_Conversion _Dolby_Surround_Conversion fc
;          data1 -> R10
;           data -> R16
	.even
_Dolby_Surround_Conversion::
	st -y,R10
	.dbline -1
	.dbline 4557
; }
; /****************************************************************/
; unsigned char Dolby_Surround_Conversion(unsigned char data)
; {
	.dbline 4558
;  unsigned char data1=0;
	.dbline 4560
;  
;  data = data >> 6;
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	.dbline 4561
;  data1 = data;
	mov R10,R16
	.dbline 4563
;  
;  return data;
	.dbline -2
L1255:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data1 10 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e RF_Overmodulation_Conversion _RF_Overmodulation_Conversion fc
;          data1 -> R10
;           data -> R16
	.even
_RF_Overmodulation_Conversion::
	st -y,R10
	.dbline -1
	.dbline 4567
; }
; /****************************************************************/
; unsigned char RF_Overmodulation_Conversion(unsigned char data)
; {
	.dbline 4568
;  unsigned char data1=0;
	.dbline 4570
;  
;  data = data >> 7;
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	.dbline 4571
;  data1 = data;
	mov R10,R16
	.dbline 4573
;  
;  return data;
	.dbline -2
L1256:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data1 10 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e Begin_Gain_Conversion _Begin_Gain_Conversion fi
;          data3 -> R10,R11
;          data2 -> R18
;          data1 -> R16
	.even
_Begin_Gain_Conversion::
	st -y,R10
	st -y,R11
	.dbline -1
	.dbline 4577
; }
; /****************************************************************/
; unsigned int Begin_Gain_Conversion(unsigned char data1, unsigned char data2)
; {
	.dbline 4578
;  unsigned int data3=0;
	.dbline 4580
;  
;  data3 = data1;
	mov R10,R16
	clr R11
	.dbline 4581
;  data3 = data3 << 8;
	mov R11,R10
	clr R10
	.dbline 4582
;  data3 = data3 | data2;
	mov R2,R18
	clr R3
	or R10,R2
	or R11,R3
	.dbline 4584
;  
;  return data3;
	movw R16,R10
	.dbline -2
L1257:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r data3 10 i
	.dbsym r data2 18 c
	.dbsym r data1 16 c
	.dbend
	.dbfunc e End_Gain_Conversion _End_Gain_Conversion fi
;          data3 -> R10,R11
;          data2 -> R18
;          data1 -> R16
	.even
_End_Gain_Conversion::
	st -y,R10
	st -y,R11
	.dbline -1
	.dbline 4588
; }
; /*****************************************************************/
; unsigned int End_Gain_Conversion(unsigned char data1, unsigned char data2)
; {
	.dbline 4589
;  unsigned int data3=0;
	.dbline 4591
;  
;  data3 = data1;
	mov R10,R16
	clr R11
	.dbline 4592
;  data3 = data3 << 8;
	mov R11,R10
	clr R10
	.dbline 4593
;  data3 = data3 | data2;
	mov R2,R18
	clr R3
	or R10,R2
	or R11,R3
	.dbline 4595
;  
;  return data3;
	movw R16,R10
	.dbline -2
L1258:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r data3 10 i
	.dbsym r data2 18 c
	.dbsym r data1 16 c
	.dbend
	.dbfunc e INVERT_DATA _INVERT_DATA fc
;              i -> R10
;           data -> R16
	.even
_INVERT_DATA::
	st -y,R10
	st -y,R11
	.dbline -1
	.dbline 4600
; }
; /************* END OF THE DOLBY METADATA ROUTINES ****************/
; /*****************************************************************/
; unsigned char INVERT_DATA(unsigned char data)
; {
	.dbline 4603
;  unsigned char i;
;  
;  i = data ^ 0xFF;				   //invert data
	ldi R24,255
	ldi R25,0
	mov R10,R16
	clr R11
	eor R10,R24
	eor R11,R25
	.dbline 4605
; 
;  return i;
	mov R16,R10
	.dbline -2
L1259:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r i 10 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e TRANSLATE_AUDIO_INPUT_TYPE _TRANSLATE_AUDIO_INPUT_TYPE fV
;              i -> R10
	.even
_TRANSLATE_AUDIO_INPUT_TYPE::
	st -y,R10
	.dbline -1
	.dbline 4609
; }  
; /**************************************************************/
; void TRANSLATE_AUDIO_INPUT_TYPE(void)
; {
	.dbline 4612
;  unsigned char i;
;  
;  i = INVERT_DATA(Astatus);					// invert status register
	lds R16,_Astatus
	xcall _INVERT_DATA
	mov R10,R16
	.dbline 4613
;  i = i & Adata;								// 1 = DATA, 0 = PCM
	lds R2,_Adata
	and R10,R2
	.dbline 4614
;  PORTC = PORTC & CS8416_AUDIO_TYPE_MASK | i;
	in R24,0x15
	andi R24,240
	or R24,R10
	out 0x15,R24
	.dbline -2
L1260:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r i 10 c
	.dbend
	.dbfunc e ISOLATE_INPUT_STATUS _ISOLATE_INPUT_STATUS fc
;           data -> R20
	.even
_ISOLATE_INPUT_STATUS::
	st -y,R20
	mov R20,R16
	.dbline -1
	.dbline 4619
;  //PORTC = PORTC | i;
; }
; /*****************************************************************/
; unsigned char ISOLATE_INPUT_STATUS(unsigned char data)
; {
	.dbline 4620
;  data = INVERT_DATA(data);			// from the CS8416 locked = 0, not locked = 1
	mov R16,R20
	xcall _INVERT_DATA
	mov R20,R16
	.dbline 4634
;   
;  //if (mode == MODE2){
;  //	data = data & INPUT_MASK_MODE2;
; //	}
; // else if ((mode == MODE6) && ((input_type == SDI12) || (input_type == SDI34))){
; //    //data = data & (INPUT1_MASK || INPUT2_MASK || INPUT3_MASK || INPUT4_MASK);		// need to isolate for input1 and input2
; //	data = data & INPUT_MASK_MODE2;
; //	}	
; /* if (mode == MODE6){
;  	data = data & INPUT_MASK_MODE2;
; 	}
;  else{*/
;  	
; 	if (input == NO1)
	lds R24,_input
	cpi R24,49
	brne L1262
X501:
	.dbline 4635
;  	   data = data & INPUT1_MASK;		// need to isolate for input1
	andi R20,1
L1262:
	.dbline 4636
;     if (input == NO2)
	lds R24,_input
	cpi R24,50
	brne L1264
X502:
	.dbline 4637
;  	   data = data & INPUT2_MASK;		// need to isolate for input2
	andi R20,2
L1264:
	.dbline 4638
;     if (input == NO3)
	lds R24,_input
	cpi R24,51
	brne L1266
X503:
	.dbline 4639
;  	   data = data & INPUT3_MASK;		// need to isolate for input3
	andi R20,4
L1266:
	.dbline 4640
;     if (input == NO4)
	lds R24,_input
	cpi R24,52
	brne L1268
X504:
	.dbline 4641
;  	   data = data & INPUT4_MASK;		// need to isolate for input4
	andi R20,8
L1268:
	.dbline 4644
; //	}
; 	
;  return data;
	mov R16,R20
	.dbline -2
L1261:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r data 20 c
	.dbend
	.dbfunc e ISOLATE_INPUT_STATUS_MODE2 _ISOLATE_INPUT_STATUS_MODE2 fc
;           data -> R20
	.even
_ISOLATE_INPUT_STATUS_MODE2::
	st -y,R20
	mov R20,R16
	.dbline -1
	.dbline 4648
; }
; /*****************************************************************/
; unsigned char ISOLATE_INPUT_STATUS_MODE2(unsigned char data)
; {
	.dbline 4649
;  if (mode == MODE2){
	lds R24,_mode
	cpi R24,2
	brne L1271
X505:
	.dbline 4649
	.dbline 4650
;   data = INVERT_DATA(data);			// from the CS8416 locked = 0, not locked = 1
	mov R16,R20
	xcall _INVERT_DATA
	mov R20,R16
	.dbline 4651
;   if (multi_mode == 1)
	lds R24,_multi_mode
	cpi R24,1
	brne L1273
X506:
	.dbline 4652
;   	 data = data & 0x07;
	andi R20,7
	xjmp L1274
L1273:
	.dbline 4653
;   else if (multi_mode == 2)
	lds R24,_multi_mode
	cpi R24,2
	brne L1275
X507:
	.dbline 4654
;   	 data = data & 0xE0;
	andi R20,224
L1275:
L1274:
	.dbline 4655
;   }
L1271:
	.dbline 4657
;  
;  return data;
	mov R16,R20
	.dbline -2
L1270:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r data 20 c
	.dbend
	.dbfunc e TRANSLATE_AUDIO_REFERENCE_INPUT _TRANSLATE_AUDIO_REFERENCE_INPUT fV
	.even
_TRANSLATE_AUDIO_REFERENCE_INPUT::
	.dbline -1
	.dbline 4661
; }
; /*****************************************************************/
; void TRANSLATE_AUDIO_REFERENCE_INPUT(void)
; {
	.dbline 4662
;  if (reference == INTERNAL)
	lds R2,_reference
	tst R2
	brne L1278
X508:
	.dbline 4663
;   	CS8416_write5(0x04,0x80); 		// internal reference
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write5
L1278:
	.dbline 4664
;  if (reference == AES75)
	lds R24,_reference
	cpi R24,1
	brne L1280
X509:
	.dbline 4665
;  	CS8416_write5(0x04,0x88); 		// AES75 reference
	ldi R18,136
	ldi R16,4
	xcall _CS8416_write5
L1280:
	.dbline 4666
;  if (reference == AES110)
	lds R24,_reference
	cpi R24,2
	brne L1282
X510:
	.dbline 4667
;  	CS8416_write5(0x04,0x92); 		// AES110 reference
	ldi R18,146
	ldi R16,4
	xcall _CS8416_write5
L1282:
	.dbline -2
L1277:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e DATA_initialization _DATA_initialization fV
;              i -> R16
	.even
_DATA_initialization::
	.dbline -1
	.dbline 4673
; }
; /*****************************************************************/
; /* 			EEPROM FUNCTIONS									 */
; /*****************************************************************/
; void DATA_initialization(void)
; {
	.dbline 4676
;  unsigned char i;
;  
;  i=0;
	clr R16
	xjmp L1286
L1285:
	.dbline 4677
;  while (i<8){
	.dbline 4678
;  	   mix_gainA[i] = 61;
	ldi R24,<_mix_gainA
	ldi R25,>_mix_gainA
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,61
	std z+0,R24
	.dbline 4679
; 	   i++;
	inc R16
	.dbline 4680
; 	   }
L1286:
	.dbline 4677
	cpi R16,8
	brlo L1285
X511:
	.dbline 4681
;  i=0;
	clr R16
	xjmp L1289
L1288:
	.dbline 4682
;  while (i<8){
	.dbline 4683
;  	   mix_gainB[i] = 61;
	ldi R24,<_mix_gainB
	ldi R25,>_mix_gainB
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,61
	std z+0,R24
	.dbline 4684
; 	   i++;
	inc R16
	.dbline 4685
; 	   }
L1289:
	.dbline 4682
	cpi R16,8
	brlo L1288
X512:
	.dbline 4686
;  i=0;
	clr R16
	xjmp L1292
L1291:
	.dbline 4687
;  while (i<8){
	.dbline 4688
;  	   mix_gainC[i] = 61;
	ldi R24,<_mix_gainC
	ldi R25,>_mix_gainC
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,61
	std z+0,R24
	.dbline 4689
; 	   i++;
	inc R16
	.dbline 4690
; 	   }
L1292:
	.dbline 4687
	cpi R16,8
	brlo L1291
X513:
	.dbline 4691
;  i=0;
	clr R16
	xjmp L1295
L1294:
	.dbline 4692
;  while (i<8){
	.dbline 4693
;  	   mix_gainD[i] = 61;
	ldi R24,<_mix_gainD
	ldi R25,>_mix_gainD
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,61
	std z+0,R24
	.dbline 4694
; 	   i++;
	inc R16
	.dbline 4695
; 	   }
L1295:
	.dbline 4692
	cpi R16,8
	brlo L1294
X514:
	.dbline 4696
;  i=0;
	clr R16
	xjmp L1298
L1297:
	.dbline 4697
;  while (i<8){
	.dbline 4698
;  	   mix_gainA_R[i] = 61;
	ldi R24,<_mix_gainA_R
	ldi R25,>_mix_gainA_R
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,61
	std z+0,R24
	.dbline 4699
; 	   i++;
	inc R16
	.dbline 4700
; 	   }
L1298:
	.dbline 4697
	cpi R16,8
	brlo L1297
X515:
	.dbline 4701
;  i=0;
	clr R16
	xjmp L1301
L1300:
	.dbline 4702
;  while (i<8){
	.dbline 4703
;  	   mix_gainB_R[i] = 61;
	ldi R24,<_mix_gainB_R
	ldi R25,>_mix_gainB_R
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,61
	std z+0,R24
	.dbline 4704
; 	   i++;
	inc R16
	.dbline 4705
; 	   }
L1301:
	.dbline 4702
	cpi R16,8
	brlo L1300
X516:
	.dbline 4706
;  i=0;
	clr R16
	xjmp L1304
L1303:
	.dbline 4707
;  while (i<8){
	.dbline 4708
;  	   mix_gainC_R[i] = 61;
	ldi R24,<_mix_gainC_R
	ldi R25,>_mix_gainC_R
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,61
	std z+0,R24
	.dbline 4709
; 	   i++;
	inc R16
	.dbline 4710
; 	   }
L1304:
	.dbline 4707
	cpi R16,8
	brlo L1303
X517:
	.dbline 4711
;  i=0;
	clr R16
	xjmp L1307
L1306:
	.dbline 4712
;  while (i<8){
	.dbline 4713
;  	   mix_gainD_R[i] = 61;
	ldi R24,<_mix_gainD_R
	ldi R25,>_mix_gainD_R
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,61
	std z+0,R24
	.dbline 4714
; 	   i++;
	inc R16
	.dbline 4715
; 	   }
L1307:
	.dbline 4712
	cpi R16,8
	brlo L1306
X518:
	.dbline 4717
; 	   
;  ALTERA_BUFFER_in[0] = ALIGNED_DATA0;
	ldi R24,86
	sts _ALTERA_BUFFER_in,R24
	.dbline 4718
;  ALTERA_BUFFER_in[1] = ALIGNED_DATA1;
	ldi R24,50
	sts _ALTERA_BUFFER_in+1,R24
	.dbline 4719
;  ALTERA_BUFFER_in[2] = ALIGNED_DATA2;
	ldi R24,48
	sts _ALTERA_BUFFER_in+2,R24
	.dbline 4720
;  ALTERA_BUFFER_in[3] = ALIGNED_DATA3;
	ldi R24,49
	sts _ALTERA_BUFFER_in+3,R24
	.dbline -2
L1284:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.dbfunc e SAVE_MIX_IN_EEPROM _SAVE_MIX_IN_EEPROM fV
	.even
_SAVE_MIX_IN_EEPROM::
	st -y,R10
	st -y,R11
	sbiw R28,4
	.dbline -1
	.dbline 4725
;  
; }
; /*************************************************************/
; void SAVE_MIX_IN_EEPROM(void)
; {
	.dbline 4726
;  if ((save_data == YES) && (preset_gain_receive != YES)){
	lds R24,_save_data
	cpi R24,1
	breq X529
	xjmp L1313
X529:
X519:
	lds R24,_preset_gain_receive
	cpi R24,1
	brne X530
	xjmp L1313
X530:
X520:
	.dbline 4726
	.dbline 4727
;  	UART0_disable();
	xcall _UART0_disable
	.dbline 4728
; 	SPI_disable();
	xcall _SPI_disable
	.dbline 4730
; 	
;  	save_data = NO;
	clr R2
	sts _save_data,R2
	.dbline 4731
;     current_preset = NO_PRESET;
	ldi R24,255
	sts _current_preset,R24
	.dbline 4733
; 	
;  	if (save_preset == PRESETA){
	lds R2,_save_preset
	tst R2
	brne L1315
X521:
	.dbline 4733
	xjmp L1318
L1317:
	.dbline 4736
;   	   // Store key information, if startup does not read 0xAA at address 64 do not allow information to be read from EEPROM
;    	   while (EEPROMwrite(KEY_ADDRESS, KEY))
; 			WDR();
	wdr
L1318:
	.dbline 4735
	ldi R18,170
	ldi R16,255
	ldi R17,0
	xcall _EEPROMwrite
	cpi R16,0
	cpc R16,R17
	brne L1317
X522:
	.dbline 4737
; 	   WDR();
	wdr
	.dbline 4738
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
	.dbline 4739
; 	   }
	xjmp L1316
L1315:
	.dbline 4741
; 	   
;  	else if (save_preset == PRESETB){
	lds R24,_save_preset
	cpi R24,1
	brne L1320
X523:
	.dbline 4741
	xjmp L1323
L1322:
	.dbline 4744
;        // Store key information, if startup does not read 0xAA at address 64 do not allow information to be read from EEPROM
;   	   while (EEPROMwrite(KEY_ADDRESS-1, KEY))
; 			WDR();
	wdr
L1323:
	.dbline 4743
	ldi R18,170
	ldi R16,254
	ldi R17,0
	xcall _EEPROMwrite
	cpi R16,0
	cpc R16,R17
	brne L1322
X524:
	.dbline 4745
; 	   WDR();
	wdr
	.dbline 4746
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
	.dbline 4747
; 	   }
	xjmp L1321
L1320:
	.dbline 4749
; 	   
;  	else if (save_preset == PRESETC){
	lds R24,_save_preset
	cpi R24,2
	brne L1325
X525:
	.dbline 4749
	xjmp L1328
L1327:
	.dbline 4752
;        // Store key information, if startup does not read 0xAA at address 64 do not allow information to be read from EEPROM
;        while (EEPROMwrite(KEY_ADDRESS-2, KEY))
; 			WDR();
	wdr
L1328:
	.dbline 4751
	ldi R18,170
	ldi R16,253
	ldi R17,0
	xcall _EEPROMwrite
	movw R10,R16
	cpi R16,0
	cpc R16,R17
	brne L1327
X526:
	.dbline 4753
; 	   WDR();
	wdr
	.dbline 4754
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
	.dbline 4755
; 	   }
	xjmp L1326
L1325:
	.dbline 4757
; 	   
;  	else if (save_preset == PRESETD){
	lds R24,_save_preset
	cpi R24,3
	brne L1330
X527:
	.dbline 4757
	xjmp L1333
L1332:
	.dbline 4760
;        // Store key information, if startup does not read 0xAA at address 64 do not allow information to be read from EEPROM
;        while (EEPROMwrite(KEY_ADDRESS-3, KEY))
; 			WDR();
	wdr
L1333:
	.dbline 4759
	ldi R18,170
	ldi R16,252
	ldi R17,0
	xcall _EEPROMwrite
	movw R10,R16
	cpi R16,0
	cpc R16,R17
	brne L1332
X528:
	.dbline 4761
; 	   WDR();
	wdr
	.dbline 4762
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
	.dbline 4763
; 	   }
L1330:
L1326:
L1321:
L1316:
	.dbline 4765
; 	   
; 	UART0_enable();
	xcall _UART0_enable
	.dbline 4766
; 	SPI_enable();
	xcall _SPI_enable
	.dbline 4768
; 	
;  	}
L1313:
	.dbline -2
L1312:
	.dbline 0 ; func end
	adiw R28,4
	ld R11,y+
	ld R10,y+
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
	xcall push_xgsetF0FC
	mov R12,R18
	mov R14,R16
	ldd R10,y+10
	ldd R11,y+11
	ldd R22,y+12
	ldd R23,y+13
	.dbline -1
	.dbline 4772
; }
; /*************************************************************/
; void SAVE(unsigned char data1, unsigned char data2, unsigned char *data3, unsigned char *data4)
; {
	.dbline 4773
;  int index = 0;
	clr R20
	clr R21
	xjmp L1337
L1336:
	.dbline 4776
;   
;  	while (EEPROMwrite((save_preset*18)+index+1, data1))
; 		WDR();
	wdr
L1337:
	.dbline 4775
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
	brne L1336
X531:
	.dbline 4779
; 		
; 	// clear watchdog timer, just in case
;  	WDR();
	wdr
	.dbline 4780
;  	index++;
	subi R20,255  ; offset = 1
	sbci R21,255
	xjmp L1340
L1339:
	.dbline 4783
; 	
;  	while (EEPROMwrite((save_preset*18)+index+1, data2))
; 		WDR();
	wdr
L1340:
	.dbline 4782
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
	brne L1339
X532:
	.dbline 4786
; 	 
; 	// clear watchdog timer, just in case
; 	WDR();
	wdr
	.dbline 4787
; 	index++;
	subi R20,255  ; offset = 1
	sbci R21,255
	xjmp L1343
L1345:
	.dbline 4791
; 	
;  while (index < 10){
;  	while (EEPROMwrite((save_preset*18)+index+1, *data3))
; 		WDR();
	wdr
L1346:
	.dbline 4790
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
	movw R12,R16
	cpi R16,0
	cpc R16,R17
	brne L1345
X533:
	.dbline 4794
; 	 
; 	// clear watchdog timer, just in case
; 	WDR();
	wdr
	.dbline 4796
; 	
; 	index++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 4797
; 	data3++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 4798
; 	}
L1343:
	.dbline 4789
	cpi R20,10
	ldi R30,0
	cpc R21,R30
	brlt L1346
X534:
	xjmp L1349
L1351:
	.dbline 4802
;  
;  while (index < 18){
;  	while (EEPROMwrite((save_preset*18)+index+1, *data4))
; 		WDR();
	wdr
L1352:
	.dbline 4801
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
	movw R10,R16
	cpi R16,0
	cpc R16,R17
	brne L1351
X535:
	.dbline 4805
; 	 
; 	// clear watchdog timer, just in case
; 	WDR();
	wdr
	.dbline 4807
; 	
; 	index++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 4808
; 	data4++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4809
; 	}
L1349:
	.dbline 4800
	cpi R20,18
	ldi R30,0
	cpc R21,R30
	brlt L1352
X536:
	.dbline -2
L1335:
	.dbline 0 ; func end
	xjmp pop_xgsetF0FC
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
	xcall push_xgsetF03C
	.dbline -1
	.dbline 4814
;  
; }
; /*************************************************************/
; void RECALL_MIX_FROM_EEPROM(void)
; {
	.dbline 4815
;  unsigned char data, index=1, array_index=0;
	ldi R20,1
	.dbline 4815
	clr R22
	.dbline 4817
;  
;  UART0_disable();
	xcall _UART0_disable
	.dbline 4818
;  SPI_disable();
	xcall _SPI_disable
	.dbline 4820
; 	
;  data = EEPROMread(KEY_ADDRESS);		// check if valid data has been stored in EEPROM
	ldi R16,255
	ldi R17,0
	xcall _EEPROMread
	mov R10,R16
	.dbline 4822
;  
;  if (data == KEY){
	cpi R16,170
	breq X549
	xjmp L1355
X549:
X537:
	.dbline 4822
	.dbline 4823
;  	index = 1;
	.dbline 4824
; 	mix_channelsA_Ldata = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	sts _mix_channelsA_Ldata,R16
	.dbline 4826
; 	// clear watchdog timer, just in case
;  	index++;
	inc R20
	.dbline 4827
; 	WDR();
	wdr
	.dbline 4829
; 	
; 	mix_channelsA_Rdata = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	mov R12,R16
	sts _mix_channelsA_Rdata,R12
	.dbline 4830
; 	index++;
	inc R20
	.dbline 4832
; 	
; 	array_index = 0;
	.dbline 4834
;  	// clear watchdog timer, just in case
;  	WDR();
	wdr
	xjmp L1358
L1357:
	.dbline 4836
; 	  
; 	while (array_index < 8){
	.dbline 4837
; 	  mix_gainA[array_index] = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	mov R12,R16
	ldi R24,<_mix_gainA
	ldi R25,>_mix_gainA
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R12
	.dbline 4838
; 	  index++;
	inc R20
	.dbline 4839
; 	  array_index++;
	inc R22
	.dbline 4840
; 	  }
L1358:
	.dbline 4836
	cpi R22,8
	brlo L1357
X538:
	.dbline 4842
; 	 
; 	  array_index = 0;
	clr R22
	.dbline 4844
;  	  // clear watchdog timer, just in case
;  	  WDR();
	wdr
	xjmp L1361
L1360:
	.dbline 4846
; 	  
; 	while (array_index < 8){
	.dbline 4847
; 	  mix_gainA_R[array_index] = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	mov R12,R16
	ldi R24,<_mix_gainA_R
	ldi R25,>_mix_gainA_R
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R12
	.dbline 4848
; 	  index++;
	inc R20
	.dbline 4849
; 	  array_index++;
	inc R22
	.dbline 4850
; 	  }
L1361:
	.dbline 4846
	cpi R22,8
	brlo L1360
X539:
	.dbline 4851
;  }
L1355:
	.dbline 4853
;  
;  data = EEPROMread(KEY_ADDRESS-1);		// check if valid data has been stored in EEPROM
	ldi R16,254
	ldi R17,0
	xcall _EEPROMread
	mov R12,R16
	mov R10,R12
	.dbline 4854
;  array_index=0
	clr R22
	wdr
	.dbline 4857
;  // clear watchdog timer, just in case
;  WDR();
;  if (data == KEY){
	cpi R16,170
	breq X550
	xjmp L1363
X550:
X540:
	.dbline 4857
	.dbline 4858
; 	index = 19;
	ldi R20,19
	.dbline 4859
; 	mix_channelsB_Ldata = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	mov R12,R16
	sts _mix_channelsB_Ldata,R12
	.dbline 4861
; 	// clear watchdog timer, just in case
;  	index++;
	inc R20
	.dbline 4862
; 	WDR();
	wdr
	.dbline 4864
; 	
; 	mix_channelsB_Rdata = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	mov R12,R16
	sts _mix_channelsB_Rdata,R12
	.dbline 4865
; 	index++;
	inc R20
	.dbline 4867
; 	
; 	array_index = 0;
	.dbline 4869
;  	// clear watchdog timer, just in case
;  	WDR();
	wdr
	xjmp L1366
L1365:
	.dbline 4871
; 	  
; 	while (array_index < 8){
	.dbline 4872
; 	  mix_gainB[array_index] = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	mov R12,R16
	ldi R24,<_mix_gainB
	ldi R25,>_mix_gainB
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R12
	.dbline 4873
; 	  index++;
	inc R20
	.dbline 4874
; 	  array_index++;
	inc R22
	.dbline 4875
; 	  }
L1366:
	.dbline 4871
	cpi R22,8
	brlo L1365
X541:
	.dbline 4877
; 	  
; 	  array_index=0;
	clr R22
	.dbline 4879
;  	  // clear watchdog timer, just in case
;  	  WDR();
	wdr
	xjmp L1369
L1368:
	.dbline 4881
; 	  
; 	while (array_index < 8){
	.dbline 4882
; 	  mix_gainB_R[array_index] = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	mov R12,R16
	ldi R24,<_mix_gainB_R
	ldi R25,>_mix_gainB_R
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R12
	.dbline 4883
; 	  index++;
	inc R20
	.dbline 4884
; 	  array_index++;
	inc R22
	.dbline 4885
; 	  }
L1369:
	.dbline 4881
	cpi R22,8
	brlo L1368
X542:
	.dbline 4886
;   }
L1363:
	.dbline 4888
;   
;   data = EEPROMread(KEY_ADDRESS-2);		// check if valid data has been stored in EEPROM
	ldi R16,253
	ldi R17,0
	xcall _EEPROMread
	mov R12,R16
	mov R10,R12
	.dbline 4889
;   array_index=0;
	clr R22
	.dbline 4891
;   // clear watchdog timer, just in case
;   WDR();
	wdr
	.dbline 4892
;   if (data == KEY){
	cpi R16,170
	breq X551
	xjmp L1371
X551:
X543:
	.dbline 4892
	.dbline 4893
; 	index = 37;
	ldi R20,37
	.dbline 4894
; 	mix_channelsC_Ldata = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	mov R12,R16
	sts _mix_channelsC_Ldata,R12
	.dbline 4896
; 	// clear watchdog timer, just in case
;  	index++;
	inc R20
	.dbline 4897
; 	WDR();
	wdr
	.dbline 4899
; 	
; 	mix_channelsC_Rdata = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	mov R12,R16
	sts _mix_channelsC_Rdata,R12
	.dbline 4900
; 	index++;
	inc R20
	.dbline 4902
; 	
; 	array_index=0;
	.dbline 4904
; 	// clear watchdog timer, just in case
; 	WDR();
	wdr
	xjmp L1374
L1373:
	.dbline 4906
; 	
; 	while (array_index < 8){
	.dbline 4907
; 	  mix_gainC[array_index] = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	mov R12,R16
	ldi R24,<_mix_gainC
	ldi R25,>_mix_gainC
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R12
	.dbline 4908
; 	  index++;
	inc R20
	.dbline 4909
; 	  array_index++;
	inc R22
	.dbline 4910
; 	  }
L1374:
	.dbline 4906
	cpi R22,8
	brlo L1373
X544:
	.dbline 4912
; 	  
; 	  array_index=0;
	clr R22
	.dbline 4914
; 	  // clear watchdog timer, just in case
; 	  WDR();
	wdr
	xjmp L1377
L1376:
	.dbline 4916
; 	
; 	while (array_index < 8){
	.dbline 4917
; 	  mix_gainC_R[array_index] = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	mov R12,R16
	ldi R24,<_mix_gainC_R
	ldi R25,>_mix_gainC_R
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R12
	.dbline 4918
; 	  index++;
	inc R20
	.dbline 4919
; 	  array_index++;
	inc R22
	.dbline 4920
; 	  }
L1377:
	.dbline 4916
	cpi R22,8
	brlo L1376
X545:
	.dbline 4921
;    }
L1371:
	.dbline 4923
;    
;    data = EEPROMread(KEY_ADDRESS-3);		// check if valid data has been stored in EEPROM
	ldi R16,252
	ldi R17,0
	xcall _EEPROMread
	mov R12,R16
	mov R10,R12
	.dbline 4924
;    array_index=0;
	clr R22
	.dbline 4926
;    // clear watchdog timer, just in case
;    WDR();
	wdr
	.dbline 4927
;    if (data == KEY){
	cpi R16,170
	breq X552
	xjmp L1379
X552:
X546:
	.dbline 4927
	.dbline 4928
;    	 index = 55;
	ldi R20,55
	.dbline 4929
; 	 mix_channelsD_Ldata = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	mov R10,R16
	sts _mix_channelsD_Ldata,R10
	.dbline 4931
; 	// clear watchdog timer, just in case
;  	index++;
	inc R20
	.dbline 4932
; 	WDR();
	wdr
	.dbline 4934
; 	
; 	mix_channelsD_Rdata = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	mov R10,R16
	sts _mix_channelsD_Rdata,R10
	.dbline 4935
; 	index++;
	inc R20
	.dbline 4937
; 		
; 	array_index=0;
	.dbline 4939
; 	// clear watchdog timer, just in case
; 	WDR();
	wdr
	xjmp L1382
L1381:
	.dbline 4941
; 	    
; 	while (array_index < 8){
	.dbline 4942
; 	  mix_gainD[array_index] = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	mov R10,R16
	ldi R24,<_mix_gainD
	ldi R25,>_mix_gainD
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R10
	.dbline 4943
; 	  index++;
	inc R20
	.dbline 4944
; 	  array_index++;
	inc R22
	.dbline 4945
; 	  }
L1382:
	.dbline 4941
	cpi R22,8
	brlo L1381
X547:
	.dbline 4947
; 	  
; 	  array_index=0;
	clr R22
	.dbline 4949
; 	  // clear watchdog timer, just in case
; 	  WDR();
	wdr
	xjmp L1385
L1384:
	.dbline 4951
; 	    
; 	while (array_index < 8){
	.dbline 4952
; 	  mix_gainD_R[array_index] = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread
	mov R10,R16
	ldi R24,<_mix_gainD_R
	ldi R25,>_mix_gainD_R
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R10
	.dbline 4953
; 	  index++;
	inc R20
	.dbline 4954
; 	  array_index++;
	inc R22
	.dbline 4955
; 	  }
L1385:
	.dbline 4951
	cpi R22,8
	brlo L1384
X548:
	.dbline 4956
; 	}
L1379:
	.dbline 4958
; 	
;   UART0_enable();
	xcall _UART0_enable
	.dbline 4959
;   SPI_enable();
	xcall _SPI_enable
	.dbline -2
L1354:
	.dbline 0 ; func end
	xjmp pop_xgsetF03C
	.dbsym r data 10 c
	.dbsym r index 20 c
	.dbsym r array_index 22 c
	.dbend
	.dbfunc e RECALL _RECALL fc
;          data1 -> y+0
;    array_index -> R12
;          index -> R10
;         offset -> R20
	.even
_RECALL::
	xcall push_xgset303C
	mov R20,R16
	sbiw R28,8
	.dbline -1
	.dbline 4964
; 	
; }
; /*************************************************************/
; unsigned char RECALL(unsigned char offset)
; {
	.dbline 4965
;  unsigned char index = offset, array_index = 0;
	mov R10,R20
	.dbline 4965
	clr R12
	xjmp L1389
L1388:
	.dbline 4968
;  unsigned char data1[CHANNELS];
;  
;  while (index < (offset + 8)){
	.dbline 4969
;  	data1[array_index] = EEPROMread(offset+index);
	mov R2,R10
	clr R3
	mov R16,R20
	clr R17
	add R16,R2
	adc R17,R3
	xcall _EEPROMread
	movw R24,R28
	mov R30,R12
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 4970
; 	index++;
	inc R10
	.dbline 4971
; 	array_index++;
	inc R12
	.dbline 4974
; 	
; 	// clear watchdog timer, just in case
; 	WDR();
	wdr
	.dbline 4975
; 	}
L1389:
	.dbline 4968
	mov R24,R20
	subi R24,248    ; addi 8
	cp R10,R24
	brlo L1388
X553:
	.dbline 4977
; 
;  return data1[CHANNELS];
	ldd R16,y+8
	.dbline -2
L1387:
	.dbline 0 ; func end
	adiw R28,8
	xjmp pop_xgset303C
	.dbsym l data1 0 A[8:8]c
	.dbsym r array_index 12 c
	.dbsym r index 10 c
	.dbsym r offset 20 c
	.dbend
	.dbfunc e SAVE_MODE_IN_EEPROM _SAVE_MODE_IN_EEPROM fV
	.even
_SAVE_MODE_IN_EEPROM::
	.dbline -1
	.dbline 4981
; }
; /*************************************************************/
; void SAVE_MODE_IN_EEPROM(void)
; {
	.dbline 4983
;  
;  UART0_disable();
	xcall _UART0_disable
	.dbline 4984
;  SPI_disable();
	xcall _SPI_disable
	xjmp L1394
L1393:
	.dbline 4988
;  
;  // Store key information, if startup does not read 0xAA at address 64 do not allow information to be read from EEPROM
;    	while (EEPROMwrite(KEY_ADDRESS_MODE, KEY))
; 		WDR();
	wdr
L1394:
	.dbline 4987
	ldi R18,170
	ldi R16,230
	ldi R17,0
	xcall _EEPROMwrite
	cpi R16,0
	cpc R16,R17
	brne L1393
X554:
	.dbline 4990
; 	
; 	WDR();
	wdr
	.dbline 4991
;  	SAVE_DATA(MODE_ADDRESS, mode);
	lds R18,_mode
	ldi R16,229
	xcall _SAVE_DATA
	.dbline 4992
; 	WDR();
	wdr
	.dbline 4993
; 	SAVE_DATA(OUTPUT_ADDRESS, output);
	lds R18,_output
	ldi R16,228
	xcall _SAVE_DATA
	.dbline 4994
; 	WDR();
	wdr
	.dbline 4995
; 	SAVE_DATA(DIALNORM_ADDRESS, dialnorm_enabled);
	lds R18,_dialnorm_enabled
	ldi R16,227
	xcall _SAVE_DATA
	.dbline 4996
; 	WDR();
	wdr
	.dbline 4997
; 	SAVE_DATA(SPEAKER_ADDRESS, speaker_enabled);
	lds R18,_speaker_enabled
	ldi R16,226
	xcall _SAVE_DATA
	.dbline 4998
; 	WDR();
	wdr
	.dbline 4999
; 	SAVE_DATA(OUTPUT4_ADDRESS, output4_settings);
	lds R18,_output4_settings
	ldi R16,225
	xcall _SAVE_DATA
	.dbline 5000
; 	WDR();
	wdr
	.dbline 5001
; 	SAVE_DATA(REFERENCE_ADDRESS, reference);
	lds R18,_reference
	ldi R16,224
	xcall _SAVE_DATA
	.dbline 5002
; 	WDR();
	wdr
	.dbline 5003
; 	SAVE_DATA(CALIBRATION_ADDRESS, calibration);
	lds R18,_calibration
	ldi R16,222
	xcall _SAVE_DATA
	.dbline 5004
; 	WDR();
	wdr
	.dbline 5006
; 			
;  UART0_enable();
	xcall _UART0_enable
	.dbline 5007
;  SPI_enable();
	xcall _SPI_enable
	.dbline -2
L1392:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e SAVE_DATA _SAVE_DATA fV
;          data1 -> R10
;       address1 -> R12
	.even
_SAVE_DATA::
	st -y,R10
	st -y,R12
	mov R10,R18
	mov R12,R16
	.dbline -1
	.dbline 5012
;  	
; }
; /*************************************************************/
; void SAVE_DATA(unsigned char address1, unsigned char data1)
; {
	xjmp L1398
L1397:
	.dbline 5014
;  while (EEPROMwrite(address1, data1))
; 	WDR();
	wdr
L1398:
	.dbline 5013
	mov R18,R10
	mov R16,R12
	clr R17
	xcall _EEPROMwrite
	cpi R16,0
	cpc R16,R17
	brne L1397
X555:
	.dbline -2
L1396:
	.dbline 0 ; func end
	ld R12,y+
	ld R10,y+
	ret
	.dbsym r data1 10 c
	.dbsym r address1 12 c
	.dbend
	.dbfunc e RECALL_MODE_FROM_EEPROM _RECALL_MODE_FROM_EEPROM fV
;           data -> R20
	.even
_RECALL_MODE_FROM_EEPROM::
	st -y,R10
	st -y,R20
	.dbline -1
	.dbline 5018
; }
; /*************************************************************/
; void RECALL_MODE_FROM_EEPROM(void)
; {
	.dbline 5021
;  unsigned char data;
;  
;  UART0_disable();
	xcall _UART0_disable
	.dbline 5022
;  SPI_disable();
	xcall _SPI_disable
	.dbline 5024
; 	
;  data = EEPROMread(KEY_ADDRESS_MODE);		// check if valid data has been stored in EEPROM
	ldi R16,230
	ldi R17,0
	xcall _EEPROMread
	mov R20,R16
	.dbline 5026
;  
;  if (data == KEY){
	cpi R16,170
	breq X557
	xjmp L1401
X557:
X556:
	.dbline 5026
	.dbline 5027
;  	WDR();
	wdr
	.dbline 5028
; 	mode = EEPROMread(MODE_ADDRESS);
	ldi R16,229
	ldi R17,0
	xcall _EEPROMread
	sts _mode,R16
	.dbline 5029
; 	setup_temp_mode = mode;
	mov R2,R16
	sts _setup_temp_mode,R2
	.dbline 5030
; 	WDR();
	wdr
	.dbline 5031
; 	output = EEPROMread(OUTPUT_ADDRESS);
	ldi R16,228
	ldi R17,0
	xcall _EEPROMread
	mov R10,R16
	sts _output,R10
	.dbline 5032
; 	WDR();
	wdr
	.dbline 5033
; 	dialnorm_enabled = EEPROMread(DIALNORM_ADDRESS);
	ldi R16,227
	ldi R17,0
	xcall _EEPROMread
	mov R10,R16
	sts _dialnorm_enabled,R10
	.dbline 5034
; 	WDR();
	wdr
	.dbline 5035
; 	speaker_enabled = EEPROMread(SPEAKER_ADDRESS);
	ldi R16,226
	ldi R17,0
	xcall _EEPROMread
	mov R10,R16
	sts _speaker_enabled,R10
	.dbline 5036
; 	WDR();
	wdr
	.dbline 5037
; 	output4_settings = EEPROMread(OUTPUT4_ADDRESS);
	ldi R16,225
	ldi R17,0
	xcall _EEPROMread
	mov R10,R16
	sts _output4_settings,R10
	.dbline 5038
; 	WDR();
	wdr
	.dbline 5039
; 	reference = EEPROMread(REFERENCE_ADDRESS);
	ldi R16,224
	ldi R17,0
	xcall _EEPROMread
	mov R10,R16
	sts _reference,R10
	.dbline 5040
; 	WDR();
	wdr
	.dbline 5041
; 	input_type = EEPROMread(SOURCE_ADDRESS);
	ldi R16,223
	ldi R17,0
	xcall _EEPROMread
	mov R10,R16
	sts _input_type,R10
	.dbline 5042
; 	WDR();
	wdr
	.dbline 5043
; 	calibration = EEPROMread(CALIBRATION_ADDRESS);
	ldi R16,222
	ldi R17,0
	xcall _EEPROMread
	mov R10,R16
	sts _calibration,R10
	.dbline 5044
; 	WDR();
	wdr
	.dbline 5045
; 	}
L1401:
	.dbline 5047
; 
;  UART0_enable();
	xcall _UART0_enable
	.dbline 5048
;  SPI_enable();
	xcall _SPI_enable
	.dbline -2
L1400:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r data 20 c
	.dbend
	.dbfunc e CALIBRATION_SETUP _CALIBRATION_SETUP fV
	.even
_CALIBRATION_SETUP::
	.dbline -1
	.dbline 5053
; 	
; }
; /*****************************************************************/
; void CALIBRATION_SETUP(void)
; {
	.dbline 5057
; 
;  //calibration_data = calibration;
;  
;  switch(calibration){
	lds R16,_calibration
	clr R17
	cpi R16,39
	ldi R30,0
	cpc R17,R30
	breq L1407
X558:
	cpi R16,41
	ldi R30,0
	cpc R17,R30
	breq L1408
X559:
	cpi R16,43
	ldi R30,0
	cpc R17,R30
	breq L1409
X560:
	cpi R16,45
	ldi R30,0
	cpc R17,R30
	breq L1410
X561:
	cpi R16,47
	ldi R30,0
	cpc R17,R30
	breq L1411
X562:
	cpi R16,49
	ldi R30,0
	cpc R17,R30
	breq L1412
X563:
	cpi R16,51
	ldi R30,0
	cpc R17,R30
	breq L1413
X564:
	xjmp L1404
L1407:
	.dbline 5059
;   case 39:			  	// -22 reference
;   	   calibration_data = 0;
	clr R2
	sts _calibration_data,R2
	.dbline 5060
; 	   break;
	xjmp L1405
L1408:
	.dbline 5062
;   case 41:	 			// -20
;   	   calibration_data = 1;
	ldi R24,1
	sts _calibration_data,R24
	.dbline 5063
; 	   break;
	xjmp L1405
L1409:
	.dbline 5065
;   case 43:	 			// -18
;   	   calibration_data = 2;
	ldi R24,2
	sts _calibration_data,R24
	.dbline 5066
; 	   break;
	xjmp L1405
L1410:
	.dbline 5068
;   case 45:	 			// -16
;   	   calibration_data = 3;
	ldi R24,3
	sts _calibration_data,R24
	.dbline 5069
; 	   break;
	xjmp L1405
L1411:
	.dbline 5071
;   case 47:	 			// -14
;   	   calibration_data = 4;
	ldi R24,4
	sts _calibration_data,R24
	.dbline 5072
; 	   break;
	xjmp L1405
L1412:
	.dbline 5074
;   case 49:	 			// -12
;   	   calibration_data = 5;
	ldi R24,5
	sts _calibration_data,R24
	.dbline 5075
; 	   break;
	xjmp L1405
L1413:
	.dbline 5077
;   case 51:	 			// -10
;   	   calibration_data = 6;
	ldi R24,6
	sts _calibration_data,R24
	.dbline 5078
; 	   break;
	xjmp L1405
L1404:
	.dbline 5080
;   default:	 
;   	   NOP();
	nop
	.dbline 5081
; 	   }
L1405:
	.dbline -2
L1403:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e ANALOG_CHECK _ANALOG_CHECK fV
	.even
_ANALOG_CHECK::
	.dbline -1
	.dbline 5085
; } 
; /*************************************************************/
; void ANALOG_CHECK(void)
; {
	.dbline 5086
;  if ((PORTF & BIT3) == 0)
	lds R2,98
	sbrc R2,3
	rjmp L1415
X565:
	.dbline 5087
;  	analog_available = YES;
	ldi R24,1
	sts _analog_available,R24
	xjmp L1416
L1415:
	.dbline 5089
;  else
;  	 analog_available = NO;
	clr R2
	sts _analog_available,R2
L1416:
	.dbline -2
L1414:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e main _main fV
	.even
_main::
	.dbline -1
	.dbline 5096
; }
; 
; /*****************************************************************/
; /*			MAIN PROGRAM STARTS HERE							 */
; /*****************************************************************/
; void main()
; {
	.dbline 5097
;  	initialization();
	xcall _initialization
	.dbline 5099
;  	
; 	PORTG &= ~BIT0;  //HOLD THE TDM FSYNCH LOW
	lds R24,101
	andi R24,254
	sts 101,R24
	.dbline 5101
; 	
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 5102
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 5103
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 5105
; 	
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 5106
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 5107
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 5109
; 	
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 5110
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 5111
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 5113
; 	
; 	CONFIGURE_ALTERA();
	xcall _CONFIGURE_ALTERA
	.dbline 5119
; 	//LOAD_ALTERA();
; /*	//initialize the audio reciever
;  	init_CS8416();
;  	//initialize the DSP
; 	RESET_SHARC();*/
; 	RECALL_MODE_FROM_EEPROM();
	xcall _RECALL_MODE_FROM_EEPROM
	.dbline 5120
; 	RECALL_MIX_FROM_EEPROM();
	xcall _RECALL_MIX_FROM_EEPROM
	.dbline 5122
; 	
; 	ALTERA_TRANSLATE_UART0();  			 	 	   		   // sort data from UART for ALTERA
	xcall _ALTERA_TRANSLATE_UART0
	.dbline 5123
; 	ALTERA_SORT();		  	   			 	 	   		   // sort data to be sent to ALTERA
	xcall _ALTERA_SORT
	.dbline 5124
; 	ALTERA_read_write();		  	   			 	 	   // reads and writes data to the Altera
	xcall _ALTERA_read_write
	.dbline 5127
; 	
; 	//initialize the audio reciever
;  	init_CS8416();
	xcall _init_CS8416
	.dbline 5129
;  	//initialize the DSP
; 	RESET_SHARC();
	xcall _RESET_SHARC
	.dbline 5131
;     
; 	PORTG |= BIT0;  //ALLOW THE TDM FSYNCH TO FUNCTION
	lds R24,101
	ori R24,1
	sts 101,R24
	xjmp L1419
L1418:
	.dbline 5134
; 				
;  	while(1)
;  			{
	.dbline 5135
;    	 		WDR();
	wdr
	.dbline 5139
; 			
; 			// These are routines that deal with the CS8416
; 			
;    	 		Astatus = CS8416_READ_LOCK_ALL();
	xcall _CS8416_READ_LOCK_ALL
	sts _Astatus,R16
	.dbline 5140
; 			RESET_CS8416_REF();								// reset the CS8416 if reacquired lock
	xcall _RESET_CS8416_REF
	.dbline 5141
; 			Adata = Astatus;
	lds R2,_Astatus
	sts _Adata,R2
	.dbline 5142
; 			TRANSLATE_AUDIO_INPUT_TYPE();
	xcall _TRANSLATE_AUDIO_INPUT_TYPE
	.dbline 5143
; 			Astatus_mode2 = ISOLATE_INPUT_STATUS_MODE2(Astatus);
	lds R16,_Astatus
	xcall _ISOLATE_INPUT_STATUS_MODE2
	sts _Astatus_mode2,R16
	.dbline 5144
; 			Astatus = ISOLATE_INPUT_STATUS(Astatus);
	lds R16,_Astatus
	xcall _ISOLATE_INPUT_STATUS
	mov R10,R16
	sts _Astatus,R10
	.dbline 5145
; 			TRANSLATE_AUDIO_REFERENCE_INPUT();
	xcall _TRANSLATE_AUDIO_REFERENCE_INPUT
	.dbline 5146
; 			RESET_CS8416();								    // reset the CS8416 if reacquired lock
	xcall _RESET_CS8416
	.dbline 5148
; 			
; 			WDR();
	wdr
	.dbline 5167
; 			
; 			/*uart_rx_data0 = UART0_receive();					   // check if the main board has asked for any data
; 			UART0_receive_buffer(uart_rx_data0);				   // place data in a receiver buffer
; 											  
; 			WDR();
; 			
; 			uart_rx_data0 = UART0_receive();					   // check if the main board has asked for any data
; 			UART0_receive_buffer(uart_rx_data0);				   // place data in a receiver buffer
; 			
; 			WDR();
; 			
; 			uart_rx_data0 = UART0_receive();					   // check if the main board has asked for any data
; 			UART0_receive_buffer(uart_rx_data0);				   // place data in a receiver buffer
; 			
; 			WDR();*/
; 			
; 			// These are routines that deal with the Altera
; 			
; 			ALTERA_TRANSLATE_UART0();  			 	 	   		   // sort data from UART for ALTERA
	xcall _ALTERA_TRANSLATE_UART0
	.dbline 5168
; 			ALTERA_SORT();		  	   			 	 	   		   // sort data to be sent to ALTERA
	xcall _ALTERA_SORT
	.dbline 5169
; 			ALTERA_read_write();		  	   			 	 	   // reads and writes data to the Altera
	xcall _ALTERA_read_write
	.dbline 5170
; 			error0 = ALIGNMENT_CHECK();							   // checks if ALTERA is running smoothly
	xcall _ALIGNMENT_CHECK
	mov R10,R16
	sts _error0,R10
	.dbline 5195
; 			//while (error0 == 0)
; 			//   NOP();
; 			   
; 			   
; 			/*WDR();
; 			
; 			uart_rx_data0 = UART0_receive();					   // check if the main board has asked for any data
; 			UART0_receive_buffer(uart_rx_data0);				   // place data in a receiver buffer
; 			
; 			WDR();
; 			
; 			uart_rx_data0 = UART0_receive();					   // check if the main board has asked for any data
; 			UART0_receive_buffer(uart_rx_data0);				   // place data in a receiver buffer
; 			
; 			WDR();
; 			
; 			uart_rx_data0 = UART0_receive();					   // check if the main board has asked for any data
; 			UART0_receive_buffer(uart_rx_data0);				   // place data in a receiver buffer
; 			
; 			WDR();*/
; 			
; 			// These are routines that deal with the Dolby Card
; 			
; 			//Dstatus = DOLBY_error(PINE);			   			   // read the Dolby error flag
; 			SPI_translation();									   //this routine translates the data for the SPI
	xcall _SPI_translation
	.dbline 5196
; 			Metadata_translation();								   //this routine translates the metadata
	xcall _Metadata_translation
	.dbline 5198
; 			
; 			WDR();
	wdr
	.dbline 5204
; 			
; 			// These are routines that deal with the UART0
; 			
; 			//uart_rx_data0 = UART0_receive();					   // check if the main board has asked for any data
; 			//UART0_receive_buffer(uart_rx_data0);				   // place data in a receiver buffer
; 			UART0_translate(uart_rx_buffer0);			 		   // translate data from main board and return that data is valid and allow for tranmission to occur
	ldi R16,<_uart_rx_buffer0
	ldi R17,>_uart_rx_buffer0
	xcall _UART0_translate
	.dbline 5205
; 			UART0_setup();		   								   // prepares data for Uart Transmission
	xcall _UART0_setup
	.dbline 5206
; 			UART0_transmit_counter();							   // transmit the data to the main board only if it is asking for a response
	xcall _UART0_transmit_counter
	.dbline 5208
; 			
; 			WDR();
	wdr
	.dbline 5212
; 			
; 			// These are routines that deal with the UART1
; 			
; 			UART1_translate();			 		   // translate data from main board and return that data is valid and allow for tranmission to occur
	xcall _UART1_translate
	.dbline 5214
; 			
; 			WDR();
	wdr
	.dbline 5217
; 			
; 			// These are routines that deal with the EEPROM
; 			SAVE_MIX_IN_EEPROM(); 								   // save data in EEPROM
	xcall _SAVE_MIX_IN_EEPROM
	.dbline 5218
; 			SPI_control();										   // controls the SPI control
	xcall _SPI_control
	.dbline 5222
;  			
; 			//DOLBY_RESET();
; 			//ANALOG_CHECK();
; 			if (mode == MODE1){
	lds R24,_mode
	cpi R24,1
	brne L1421
X566:
	.dbline 5222
	.dbline 5223
; 			   if (Dformat != pDformat)
	lds R2,_pDformat
	lds R3,_Dformat
	cp R3,R2
	breq L1423
X567:
	.dbline 5224
;   	 		   	  dolby_error_check_complete = NO;
	clr R2
	sts _dolby_error_check_complete,R2
L1423:
	.dbline 5225
;   			   pDformat = Dformat;
	lds R2,_Dformat
	sts _pDformat,R2
	.dbline 5227
;  
; 			   DOLBY_DECODER_STATUS();
	xcall _DOLBY_DECODER_STATUS
	.dbline 5228
; 			   DOLBY_CAT552_AUDIO_ERROR_CHECK();
	xcall _DOLBY_CAT552_AUDIO_ERROR_CHECK
	.dbline 5229
; 			   }
L1421:
	.dbline 5231
; 			   
; 			}
L1419:
	.dbline 5133
	xjmp L1418
X568:
	.dbline -2
L1417:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-1\test\v200w.c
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
	.blkb 26
	.dbsym e rx_buffer1 _rx_buffer1 A[26:26]c
_uart_rx_data1::
	.blkb 1
	.dbsym e uart_rx_data1 _uart_rx_data1 c
_uart_rx_buffer1::
	.blkb 10
	.dbsym e uart_rx_buffer1 _uart_rx_buffer1 A[10:10]c
_rx_buffer::
	.blkb 26
	.dbsym e rx_buffer _rx_buffer A[26:26]c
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
_pDformat::
	.blkb 1
	.dbsym e pDformat _pDformat c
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
; }
; 
; 
