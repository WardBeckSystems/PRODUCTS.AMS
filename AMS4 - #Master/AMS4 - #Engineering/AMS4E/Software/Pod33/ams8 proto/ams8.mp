NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   008C   000F =     15. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       008C  __idata_start
       009B  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   009C   06A4 =   1700. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       004E  __text_start
       004E  __start
       006E  _exit
       006F  _initialization
       0085  _port_init
       00A2  _watchdog_init
       00A6  _uart0_init
       00BD  _UART0_setup
       00BE  _UART0_transmit_counter
       00D4  _UART0_receive
       00E2  _UART0_transmit
       00E6  _UART0_translate
       01BF  _init_CS8416
       01D0  _CS8416_write
       01E1  _write_data
       01F4  _CS8416_read
       0208  _read_data
       0219  _RESET_CS8416
       0274  _init_DOLBY_CAT552
       0293  _DOLBY_CAT552
       0295  _DOLBY_format
       02E1  _DOLBY_configuration
       0315  _DOLBY_video_sync
       0320  _DOLBY_error
       032B  _wait_ms
       033F  _wait_us
       0354  _main
       037B  pop_gset2
       037E  pop_gset3
       0381  push_gset1
       0384  pop_gset1
       0385  pop
       0398  push_gset2
       039C  push_gset3
       03A0  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   000F =     15. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  __data_start
       0100  _lock_counter
       0102  _buffer_free
       0103  _receive_byte1
       0104  _uart_new
       0105  _uart_valid
       0106  _information_refresh
       0107  _data_available0
       0108  _uart_received0
       0109  _uart_received_dollar
       010A  _mode1
       010B  _mode2
       010C  _ProgramNumber
       010D  _dialnorm
       010E  _uart_rx_index
       010F  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   010F   001A =     26. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       010F  __bss_start
       010F  _uart_rx_data0
       0110  _uart_tx_data0
       0111  _uart_rx_buffer0
       011B  _transmit_counter0
       011C  _volume
       011D  _type
       011E  _input
       011F  _uart_rx_data
       0120  _uart_tx_data
       0121  _Dvideo
       0122  _Dstatus
       0123  _Dformat
       0124  _Dflags
       0125  _Dconfig
       0126  _lock_status
       0127  _Astatus
       0128  _Aformat
       0129  __bss_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   0004 =      4. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\icc\lib\crtatmega.o	[ crtatmega.s ]
ams4e-2.o	[ ams4e ]
<library>	[ gpop2.s, gpop3.s, gpush.s, gpush2.s, gpush3.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x8c
data = 0x100
eeprom:1.4096

