/************************************************************************
 *
 * setjmp.h
 *
 * (c) Copyright 2001-2004 Analog Devices, Inc.  All rights reserved.
 * $Revision: 1.10 $
 ************************************************************************/

/* This is the include file for the setjmp and longjmp routines */

#ifndef __SETJMP_DEFINED
#define __SETJMP_DEFINED

#define __J_d_regs	12		/* Exclude R0,R4,R8,R12 */
#define __J_dag_regs	(4*4 + 3 + 2)	/* IMBL(0-3), not I4, IBL(5), I(6-7) */
#define __J_special	8		/* MRF(3),MRB(3), USTAT1, USTAT2 */
#define __J_hardware	6		/* PCSTKP, LADDR, PX(2), MODE1, PC */

/*
 * Define this if you want guard words bracketing the JMPBUF.  This will
 * detect uninitialized jmpbuf's (not calling setjmp()) and some jmpbuf's
 * that get stomped (typically by being on deallocated stack.)
 *
 * You MUST rebuild all users of the setjmp.h header, including the
 * runtime library routines setjmp.asm and longjmp.asm.
 */
#define __JMP_DEBUG

#ifdef __JMP_DEBUG
#define __J_guards	2
#else
#define __J_guards	0
#endif

#define __JMPBUF_SIZE   (__J_guards + __J_d_regs + __J_dag_regs*2 \
			 + __J_special + __J_hardware)

/* The struct jmpbuf looks like:

   The guard words are to detect uninitialized or stomped jmpbuf's
   so that longjmp can complain

   struct jmpbuf {
      int guard;
      int dregs[__J_d_regs];
      int dags[2*__J_dag_regs];
      int mrf[3];
      int mrb[3]
      int ustat1,ustat2;
      int pcstkp,laddr,px[2],mode1,pc;
      int guard2;
   };
*/

#if defined(__cplusplus)
extern "C" {
#endif

#if defined (__ECC__)
typedef	int jmp_buf[__JMPBUF_SIZE];

int 	setjmp(jmp_buf _env);
void 	longjmp(jmp_buf _env, int _return_value);
#endif
   
#if defined(__cplusplus)
}
#endif

#endif /* __SETJMP_DEFINED */

