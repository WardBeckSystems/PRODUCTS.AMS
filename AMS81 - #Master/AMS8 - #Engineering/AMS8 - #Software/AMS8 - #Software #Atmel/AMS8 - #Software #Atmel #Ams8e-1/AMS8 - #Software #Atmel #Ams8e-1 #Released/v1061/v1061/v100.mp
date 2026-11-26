NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   008C   001C =     28. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       008C  __idata_start
       00A8  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   00A8   090C =   2316. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0054  __start
       0054  __text_start
       0074  _exit
       0075  _port_init
       0093  _watchdog_init
       0097  _timer0_init
       00A1  _timer0_ovf_isr
       00AA  _uart0_init
       00B7  _uart0_rx_isr
       00D6  _process_uart
       00FF  _init_devices
       0114  _ALTERA_RESET
       0129  _ALTERA_write
       0137  _write_data
       014A  _ALTERA_read
       0160  _read_data
       0171  _READ_GS1560_STATUS
       0183  _PROCESS_SDI_LOCK_STATUS
       019B  _PROCESS_HD_SD_CONTROL
       01AD  _TRANSLATE_RESET_VECTOR
       01CD  _PROCESS_RESET_VECTOR
       01D4  _ALIGNMENT_CHECK
       01E0  _PROCESS_ALIGNMENT_CHECK
       021C  _PROCESS_SAMPLE12_COMPARE
       025D  _PROCESS_SAMPLE34_COMPARE
       029E  _Audio1_Detect
       02AF  _PROCESS_AUDIO1_DETECT
       02BF  _Audio2_Detect
       02D0  _PROCESS_AUDIO2_DETECT
       02E0  _COMPARE_AUDIO1_AUDIO2
       0300  _COMPARE_AUDIO3_AUDIO4
       0320  _PROCESS_AUDIO_INFORMATION
       0336  _SAMPLE_COUNT
       0341  _SAMPLE_COMPARE
       0356  _TRANSLATE_INPUT
       036C  _DEBOUNCE_INPUT
       0389  _TRANSLATE_ERROR2
       03A7  _DEBOUNCE_ERROR2
       03C4  _TRANSLATE_ERROR3
       03E2  _DEBOUNCE_ERROR3
       03FF  _TRANSLATE_ERROR4
       041D  _DEBOUNCE_ERROR4
       043A  _INVERT_DATA
       0446  _main
       048E  pop_gset2
       0491  push_gset1
       0494  pop_gset1
       0495  pop
       04A8  push_gset2
       04AC  push_lset
       04C3  pop_lset
       04DA  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   001C =     28. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  __data_start
       0100  _rc_byp
       0101  _smpte
       0102  _sd_hd
       0103  _lock60
       0104  _group_sel
       0105  _uart0_pntr
       0107  _DIP_SWITCH
       0108  _AUDIO_INFORMATION
       0109  _ERROR_CHECK3
       010A  _ERROR_CHECK4
       010B  _ERROR_CHECK5
       010C  _ERROR_CHECK6
       010D  _ERROR1
       010E  _ERROR2
       010F  _ERROR3
       0110  _ERROR4
       0111  _ERROR5
       0112  _ERROR6
       0113  _RESET1
       0114  _RESET2
       0115  _RESET3
       0116  _RESET4
       0117  _CD
       0118  _AUDIO1
       0119  _AUDIO2
       011A  _AUDIO3
       011B  _AUDIO4
       011C  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   011C   0027 =     39. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       011C  __bss_start
       011C  _error4_counter
       011E  _error3_counter
       0120  _error2_counter
       0122  _switch4_counter
       0124  _switch3_counter
       0126  _switch2_counter
       0128  _switch1_counter
       012A  _switch4
       012B  _switch3
       012C  _switch2
       012D  _switch1
       012E  _release4
       012F  _release3
       0130  _release2
       0131  _release1
       0132  _RESET_VECTOR
       0133  _uart0_rx
       013D  _ALTERA6
       013E  _ALTERA5
       013F  _ALTERA4
       0140  _ALTERA3
       0141  _ALTERA2
       0142  _ALTERA1
       0143  __bss_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\icc\lib\crtatmega.o	[ crtatmega.s ]
demux3_main.o	[ demux3_main.c ]
<library>	[ gpop2.s, gpush.s, gpush2.s, lpush.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x8c
data = 0x100
eeprom:1.4096
bootloader:0x1F800.0x20000

