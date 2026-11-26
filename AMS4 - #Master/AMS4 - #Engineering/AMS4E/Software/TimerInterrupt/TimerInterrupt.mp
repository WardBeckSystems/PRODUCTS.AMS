NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   008C   004A =     74. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       008C  __idata_start
       00D6  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   00D6   05B2 =   1458. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       006B  __text_start
       006B  __start
       008B  _exit
       008C  _wait_ms
       00A0  _wait_us
       00B5  _timer1_init
       00D1  _timer1_ovf_isr
       00E3  _initialization
       00F9  _port_init
       0114  _watchdog_init
       0118  _OPTREX_lcd_initialization
       0135  _OPTREX_lcd_display
       0154  _OPTREX_lcd_write_init
       015D  _OPTREX_lcd_write_address
       0177  _OPTREX_lcd_write_data
       0194  _OPTREX_lcd_read
       019C  _OPTREX_busy_check
       01AF  _update_ms
       01D2  _update_sec
       0210  _update_minute
       024E  _update_hour
       0277  _update_display
       02CA  _duty_cycle
       02F7  _main
       0326  pop_gset2
       0329  push_gset1
       032C  pop_gset1
       032D  pop
       0340  push_gset2
       0344  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   004A =     74. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  _hour
       0100  __data_start
       0101  _min
       0102  _sec
       0103  _ms
       0105  _backlight
       0106  _sec_change
       0107  _sec_ch2
       0108  _sec_ch1
       0109  _min_change
       010A  _min_ch2
       010B  _min_ch1
       010C  _hour_change
       010D  _hour_ch2
       010E  _hour_ch1
       010F  _time_of_day_ch2
       0110  _time_of_day_ch1
       0111  _line1
       0113  _line2
       0115  _line3
       014A  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   014A   0009 =      9. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       014A  __bss_start
       014A  _day
       014B  _BusyFlag
       014C  _temp
       014D  _hour_flag
       014E  _min_flag
       014F  _sec_flag
       0150  _Timer1_interrupt
       0151  _backlight_counter
       0152  _display
       0153  __bss_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   003C =     60. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\icc\lib\crtatmega.o	[ crtatmega.s ]
Timer.o	[ Timer.c ]
<library>	[ gpop2.s, gpush.s, gpush2.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x8c
data = 0x100
eeprom:1.4096

