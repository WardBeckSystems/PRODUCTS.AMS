NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   008C   0006 =      6. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       008C  __idata_start
       0092  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0092   05B4 =   1460. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0049  __start
       0049  __text_start
       0069  _exit
       006A  _initialization
       0080  _port_init
       009D  _watchdog_init
       00A1  _uart0_init
       00B8  _UART0_transmit
       00C3  _UART0_receive
       00CF  _UART0_flush
       00D4  _init_CS8416
       00E5  _CS8416_write
       00F6  _write_data
       0109  _CS8416_read
       011D  _read_data
       012E  _RESET_CS8416
       0189  _init_DOLBY_CAT552
       01A8  _DOLBY_CAT552
       01AA  _DOLBY_format
       01F0  _DOLBY_configuration
       0224  _DOLBY_video_sync
       022F  _DOLBY_error
       023A  _UART_setup
       0259  _UART_translate
       029E  _wait_ms
       02B2  _wait_us
       02C7  _main
       02FE  pop_gset2
       0301  pop_gset3
       0304  push_gset1
       0307  pop_gset1
       0308  pop
       031B  push_gset2
       031F  push_gset3
       0323  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0006 =      6. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  _lock_counter
       0100  __data_start
       0102  _buffer_free
       0103  _receive_byte1
       0104  _uart_new
       0105  _uart_valid
       0106  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0106   000D =     13. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0106  __bss_start
       0106  _volume
       0107  _type
       0108  _input
       0109  _uart_rx_data
       010A  _uart_tx_data
       010B  _Dvideo
       010C  _Dstatus
       010D  _Dformat
       010E  _Dflags
       010F  _Dconfig
       0110  _lock_status
       0111  _Astatus
       0112  _Aformat
       0113  __bss_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   0004 =      4. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\ICC\lib\crtatmega.o	[ crtatmega.s ]
ams4e-2.o	[ ams4e ]
<library>	[ gpop2.s, gpop3.s, gpush.s, gpush2.s, gpush3.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x8c
data = 0x100
eeprom:1.4096

