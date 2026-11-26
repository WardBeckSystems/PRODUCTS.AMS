CC = iccavr
CFLAGS =  -e -D__ICC_VERSION="7.15" -DATMEGA -DATMega128  -l -g -MLongJump -MEnhanced -MHasMul -Wf-use_elpm 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -g -e:0x20000 -ucrtatmega.o -bfunc_lit:0x8c.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:0.4096 -fihx_coff -bbootloader:0x1F800.0x20000 -S2
FILES = v200w.o common.o SIEMENS8.o control.o AMS8-5.o mode5.o uart.o mode6.o 

V200W:	$(FILES)
	$(CC) -o V200W $(LFLAGS) @V200W.lk   -lstudio -lcatm128
v200w.o: C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELF~1\C040000\common.h C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\iccv715avr\include\eeprom.h C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELF~1\C040000\AMS8-5.h
v200w.o:	C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELF~1\C040000\v200w.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELF~1\C040000\v200w.c
common.o: C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELF~1\C040000\common.h C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\iccv715avr\include\eeprom.h C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELF~1\C040000\AMS8-5.h
common.o:	C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELF~1\C040000\common.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELF~1\C040000\common.c
SIEMENS8.o: C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\iccv715avr\include\eeprom.h
SIEMENS8.o:	C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELF~1\C040000\SIEMENS8.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELF~1\C040000\SIEMENS8.c
control.o: C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELF~1\C040000\common.h C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\iccv715avr\include\eeprom.h C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELF~1\C040000\AMS8-5.h
control.o:	C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELF~1\C040000\control.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELF~1\C040000\control.c
AMS8-5.o: C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELF~1\C040000\common.h C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\iccv715avr\include\eeprom.h C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELF~1\C040000\AMS8-5.h
AMS8-5.o:	C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELF~1\C040000\AMS8-5.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELF~1\C040000\AMS8-5.c
mode5.o: C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELF~1\C040000\common.h C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\iccv715avr\include\eeprom.h C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELF~1\C040000\AMS8-5.h
mode5.o:	C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELF~1\C040000\mode5.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELF~1\C040000\mode5.c
uart.o: C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELF~1\C040000\common.h C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\iccv715avr\include\eeprom.h C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELF~1\C040000\AMS8-5.h
uart.o:	C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELF~1\C040000\uart.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELF~1\C040000\uart.c
mode6.o: C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELF~1\C040000\common.h C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\iccv715avr\include\eeprom.h C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELF~1\C040000\AMS8-5.h
mode6.o:	C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELF~1\C040000\mode6.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELF~1\C040000\mode6.c
