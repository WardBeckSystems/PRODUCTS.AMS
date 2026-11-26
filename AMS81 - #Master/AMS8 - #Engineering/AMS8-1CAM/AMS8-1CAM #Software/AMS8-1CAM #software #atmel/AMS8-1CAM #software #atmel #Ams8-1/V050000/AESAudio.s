	.module AESAudio.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\AMS8-1B\ATMEL\AMS8E-1\v1000\AESAudio.c
	.dbfunc e aesReadLockStatus _aesReadLockStatus fc
	.even
_aesReadLockStatus::
	.dbline -1
	.dbline 14
; #include "AESAudio.h"
; 
; 
; /******************************************************************************/
; /* Name: aesAudioLockStatus
; /* Desc: 
; /*
; /*
; /*
; /*
; /*
; /******************************************************************************/
; unsigned char aesReadLockStatus(void)
; {
	.dbline 16
;  		
; 		return alteraRead(AESLOCKADDRESS);
	clr R16
	xcall _alteraRead
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
; 
; }
