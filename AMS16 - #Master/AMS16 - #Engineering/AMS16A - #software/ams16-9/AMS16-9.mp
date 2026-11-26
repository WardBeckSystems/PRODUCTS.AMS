NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   00E4   0001 =      1. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       00E4  __idata_start
       00E5  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   00E6   0296 =    662. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0073  __start
       0073  __text_start
       0095  _exit
       0096  _port_init
       00AB  _watchdog_init
       00B2  _init_devices
       00C4  _main
       00CD  _ALTERA_RESET
       00DF  _write_data
       00F0  _read_data
       0100  _read_data1
       0110  _read_data2
       0120  _ALTERA_read_write
       014D  _ALTERA_read
       01A3  _ALTERA_read_write_data
       01BE  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0200   0001 =      1. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0200  __data_start
       0200  _pALTERA13
       0201  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0201   00B3 =    179. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0201  __bss_start
       0201  _ALTERA19
       0202  _ALTERA18
       0203  _ALTERA17
       0204  _ALTERA16
       0205  _ALTERA15
       0206  _ALTERA14
       0207  _ALTERA13
       0208  _ALTERA12
       0209  _ALTERA11
       020A  _ALTERA10
       020B  _ALTERA9
       020C  _ALTERA8
       020D  _ALTERA7
       020E  _ALTERA6
       020F  _ALTERA5
       0210  _ALTERA4
       0211  _ALTERA3
       0212  _ALTERA2
       0213  _ALTERA1
       0214  _ALTERA_BUFFER_in
       0264  _ALTERA_BUFFER_out
       02B4  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   0004 =      4. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
ams16-9test.o	[ ams16 ]
altera.o	[ altera.c ]
<library>	

User Global Definitions

ram_end = 0x21ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0xe4
data = 0x200
eeprom:0.4096

