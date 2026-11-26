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
                            text   0092   05FA =   1530. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0049  __start
       0049  __text_start
       0069  _exit
       006A  _initialization
       0080  _port_init
       009F  _watchdog_init
       00A3  _uart0_init
       00BA  _UART0_transmit
       00C5  _UART0_receive
       00D1  _UART0_flush
       00D6  _init_CS8416
       00EA  _CS8416_write
       00FB  _write_data
       010E  _CS8416_read
       0122  _read_data
       0133  _RESET_CS8416
       018E  _init_DOLBY_CAT552
       01AD  _DOLBY_CAT552
       01AF  _DOLBY_format
       01F5  _DOLBY_configuration
       0229  _DOLBY_video_sync
       0234  _DOLBY_error
       023F  _UART_setup
       025E  _UART_translate
       02A3  _wait_ms
       02B7  _wait_us
       02CC  _main
       0321  pop_gset2
       0324  pop_gset3
       0327  push_gset1
       032A  pop_gset1
       032B  pop
       033E  push_gset2
       0342  push_gset3
       0346  __text_end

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
                             bss   0106   0014 =     20. bytes (rel,con,ram)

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
       0110  _ChStA
       0111  _AdataReg3
       0112  _AdataReg2
       0113  _AdataReg1
       0114  _AdataReg0
       0115  _AdataReg
       0116  _AdataPin
       0117  _lock_status
       0118  _Astatus
       0119  _Aformat
       011A  __bss_end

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

