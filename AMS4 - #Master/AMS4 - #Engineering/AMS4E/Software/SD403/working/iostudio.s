	.module iostudio.s
	.area text
	.dbfile iostudio.s
	.dbfunc e ?C_GETCHAR _getchar fI
_getchar::
	clr R17
	.dbline -1
	.dbline 10
L1:
	.dbline -2
	.dbline 11
	ret
	.dbfunc e ?C_PUTCHAR _putchar fI
_putchar::
	.dbline -1
	.dbline 17
	ret
	.dbline -2
	.dbline 18
