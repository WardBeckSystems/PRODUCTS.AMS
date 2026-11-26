/************************************************************************
 *
 * stdio.h
 *
 * (c) Copyright 2002-2004 Analog Devices, Inc.  All rights reserved.
 * $Revision: 1.11 $
 ************************************************************************/

#pragma once
#ifndef __NO_BUILTIN
#pragma system_header /* stdio.h */
#endif

#ifndef __STDIO_DEFINED
#define __STDIO_DEFINED

#ifndef NULL
# if defined(__cplusplus)
#  define NULL  0
# else
#  define NULL  ((void *)0)
# endif
#endif

# if defined(__cplusplus)
#include <yvals.h>
# endif

#define BUFSIZ          64
#define EOF             (-1)
#define FILENAME_MAX    32
#define FOPEN_MAX       10
#define L_tmpnam        32
#define TMP_MAX         10

/* C Standard names for setvbuf arg */
#define _IOFBF          0
#define _IOLBF          1
#define _IONBF          2

#define SEEK_SET        0
#define SEEK_CUR        1
#define SEEK_END        2

#ifdef __cplusplus
typedef _Fpost fpos_t;
#else
typedef unsigned long fpos_t;
#endif

#ifndef __SIZE_T_DEFINED
#define __SIZE_T_DEFINED
typedef long unsigned int size_t;
#endif

typedef struct {
    unsigned int    mode;
    int             fileID;
    unsigned long   next;   /* always considered valid */
    unsigned long   rend;   /* always considered valid */
    unsigned long   wend;   /* always considered valid */
    unsigned char   c0;     /* scratch location for macros */
/* even more private: */
    unsigned char*  bufadr;
    unsigned long   buf;
    unsigned char*  bend;
    unsigned long   rsave;
    unsigned char   backbuf[2];
    unsigned char   onechar;
    int             nback;
}
	FILE;

#if defined(__cplusplus)
extern "C" {
#endif

extern FILE*    _files[FOPEN_MAX];
#define stdin   _files[0]
#define stdout  _files[1]
#define stderr  _files[2]

#ifdef __DOUBLES_ARE_FLOATS__
  #define printf   _printf32
  #define sprintf  _sprintf32
  #define fprintf  _fprintf32
  #define scanf    _scanf32
  #define sscanf   _sscanf32
  #define fscanf   _fscan32
  #define vfprintf _vfprintf32
  #define vprintf  _vprintf32
  #define vsprintf _vsprintf32
#else
  #define printf   _printf64
  #define sprintf  _sprintf64
  #define fprintf  _fprintf64
  #define scanf    _scanf64
  #define sscanf   _sscanf64
  #define fscanf   _fscan64
  #define vfprintf _vfprintf64
  #define vprintf  _vprintf64
  #define vsprintf _vsprintf64
#endif /* __DOUBLES_ARE_FLOATS__ */

void clearerr(FILE*);
int fclose(FILE*);
int feof(FILE*);
int ferror(FILE*);
int fflush(FILE*);
int fgetc(FILE*);
int fgetpos(FILE*, fpos_t*);
char* fgets(char*, int, FILE*);
FILE* fopen(const char*, const char* _mods);
int fprintf(FILE* _stream, const char* _format, ...);
int fputc(int, FILE*);
int fputs(const char*, FILE*);
size_t fread(void* _buf, size_t _sz, size_t _nElem, FILE*);
FILE* freopen(const char*, const char* _mods, FILE*);
int fscanf(FILE*, const char* _fmt, ...);
int fseek(FILE*, long _off, int _smode);
int fsetpos(FILE*, const fpos_t*);
long ftell(FILE*);
size_t fwrite(const void* _buf, size_t _sz, size_t _nElem, FILE*);
int getc(FILE*);
int getchar(void);
char* gets(char*);
void perror(const char*);
int printf(const char* _fmt, ...);
int putc(int, FILE*);
int putchar(int);
int puts(const char*);
int remove(const char*);
int rename(const char* _oldname, const char* _newname);
void rewind(FILE*);
int scanf(const char* _fmt, ...);
void setbuf(FILE*, char*);
int setvbuf(FILE*, char*, int, size_t);
int sprintf(char* _buf, const char* _fmt, ...);
int sscanf(const char* _buf, const char* _fmt, ...);
int ungetc(int, FILE*);
int vfprintf(FILE*, const char*, char*);
int vprintf(const char*, char*);
int vsprintf(char*, const char*, char*);

#if 0  /* stdio functions not supported */
  FILE* tmpfile(void);
  char* tmpnam(char*);
#endif

#if defined(__cplusplus)
}
#endif

#endif
