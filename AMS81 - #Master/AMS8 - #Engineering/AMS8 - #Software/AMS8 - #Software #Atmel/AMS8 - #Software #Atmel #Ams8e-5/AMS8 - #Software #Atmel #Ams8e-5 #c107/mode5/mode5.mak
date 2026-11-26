CC = iccavr
CFLAGS =  -IC:\icc\include\ -e -D__ICC_VERSION="7.15" -DATMEGA -DATMega128  -l -g -Wa-IC:\icc\include -MLongJump -MEnhanced -MHasMul -Wf-use_elpm 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -LC:\icc\lib\ -g -e:0x20000 -ucrtatmega.o -bfunc_lit:0x8c.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:0.4096 -fihx_coff -bbootloader:0x1F800.0x20000 -S2
FILES = v200w.o common.o SIEMENS8-3.o control.o AMS8-5.o mode5.o 

MODE5:	$(FILES)
	$(CC) -o MODE5 $(LFLAGS) @MODE5.lk   -lstudio -lcatm128
v200w.o: C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h S:\Ali\AMS81\V2120\mode5\AMS8-5.h
v200w.o:	S:\Ali\AMS81\V2120\mode5\v200w.c
	$(CC) -c $(CFLAGS) S:\Ali\AMS81\V2120\mode5\v200w.c
common.o: C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h
common.o:	S:\Ali\AMS81\V2120\mode5\common.c
	$(CC) -c $(CFLAGS) S:\Ali\AMS81\V2120\mode5\common.c
SIEMENS8-3.o: C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h
SIEMENS8-3.o:	S:\Ali\AMS81\V2120\mode5\SIEMENS8-3.c
	$(CC) -c $(CFLAGS) S:\Ali\AMS81\V2120\mode5\SIEMENS8-3.c
control.o: C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h
control.o:	S:\Ali\AMS81\V2120\mode5\control.c
	$(CC) -c $(CFLAGS) S:\Ali\AMS81\V2120\mode5\control.c
AMS8-5.o: C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h S:\Ali\AMS81\V2120\mode5\AMS8-5.h
AMS8-5.o:	S:\Ali\AMS81\V2120\mode5\AMS8-5.c
	$(CC) -c $(CFLAGS) S:\Ali\AMS81\V2120\mode5\AMS8-5.c
mode5.o: C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h
mode5.o:	S:\Ali\AMS81\V2120\mode5\mode5.c
	$(CC) -c $(CFLAGS) S:\Ali\AMS81\V2120\mode5\mode5.c
