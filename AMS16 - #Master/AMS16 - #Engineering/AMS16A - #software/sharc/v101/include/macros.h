/************************************************************************
 *
 * macros.h
 *
 * (c) Copyright 1998-2004 Analog Devices, Inc.  All rights reserved.
 * $Revision: 1.9 $
 ************************************************************************/

/* Analog Devices 21k (SHARC family) DSP.

 This file contains a collection of macros and other definitions which
 allow some access to special computational features of the underlying
 hardware.
  Some portions of this file are present for compatibility with previous
 releases of the toolset.  In these cases, newer implementations provide
 equal or better access to the underlying functionality.  These have been
 noted at each place.

 */

#ifndef __MACROS_H
#define __MACROS_H


/* inline "asm" feature.
 *
 * The following is the list of extensions used to define
 * the extended macros for cc21k Compiler environment.
 *
 * asm(      )
 *	assembler instructions in C program
 *
 *      template : output : input_list : clobbered_list
 *
 * Register allocation Constraints.
 *  a -- pm b
 *  b -- r4-r7 
 *  c -- r8-r11
 *  d -- r0-r15
 *  F -- f0-f15
 *  e -- pm l
 *  f -- mrf/mrb
 *  h -- dm b
 *  j -- dm l
 *  k -- r0-r3
 *  l -- r12-r15
 *  t -- system-regs
 *  u -- ustat
 *  w -- DAG1 (dm) i reg
 *  x -- DAG1 (dm) m reg
 *  y -- DAG2 (pm or dm) i reg
 *  z -- DAG2 (pm or dm) m reg
 *   
 *   Assembler template control sequences: ?_.!S#LMjJubDmfr
 *   'u' upper part of a double word
 *   'b' lower part of a double word
 *   'f' use the floating point name of the dreg
 *   'r' use the fixed point name of the dreg
 */


/***********************
 Circular buffer support
  These macros correspond to those given in the C Tools Manual (Aug 1995).
  For new programs, it is suggested that you do direct access to the circular
buffers (rather than using CIRC_READ etc) and use the equivalent of CIRC_MODIFY 
to increment the index variable.
**/

#define CIRCULAR_BUFFER(TYPE,DAGREG,name)\
        TYPE *name;\
        int  __length_##name;\
        TYPE *__base_##name;
 /* note: "DAGREG" arg is not used; 
  * provided for compatibility with earlier asm impl. 
  */

#define BASE(name) __base_##name = name
#define LENGTH(name) __length_##name

#define CIRC_READ(ptr, step, variable, memory)\
        variable = *ptr;\
	CIRC_MODIFY(ptr, step);
 /* note: "memory" arg is not used; 
  * provided for compatibility with earlier asm impl.
  */

#define CIRC_WRITE(ptr, step, variable, memory)\
        *ptr = variable;\
	CIRC_MODIFY(ptr, step);

#define CIRC_MODIFY(ptr, step)\
	ptr += step; \
	if (ptr - __length_##ptr >= __base_##ptr) \
	   ptr = ptr - __length_##ptr;


/**************
  MAX MIN ABS CLIP COPYSIGN AVG

 The following are included for historical purposed.
 Better definitions can be found in <math.h> using the builtin functions,
 which generate, usually, the specific machine instructions appropriate to
 the task.
 */  
#define MIN(X,Y) ((X)<(Y)?(X):(Y))

#define MAX(X,Y) ((X)>(Y)?(X):(Y))

#define ABS(X)   ((X)<0?-(X):(X))



#define CLIP clip
/* Builtin available
   X <-- CLIP Y BY Z :
   |Rx| < |Ry| then Rx
               else if Rx < 0 then -Ry
	                      else  Ry
 */


#define AVG(Y,Z)  (((Y)+(Z))/2)
 /* X <-- AVG Y, Z
    X = (Y+Z)/2;
  Picked up by compiler from that code sequence.  Don't need an intrinsic
  */


#define COPYSIGN copysign
/*  Available as a builtin */



 /**************
 The following don't appear in the standard library, as it's not clear
 how widely they would be used.
  See the SHARC user's manual for a definition of these functions.
 */
 
__inline float SCALB(float x, int y) {
  float n;
  __asm("%0=SCALB %1 BY %2;"
	: "=F" (n)		
        : "F" (x), "d" (y));
  return n;
}

__inline int MANT(float x) {
  int n;
  __asm("%0=MANT %1;"	
	: "=d" (n)	
	: "F" (x));	
  return n;
}

__inline int LOGB(float x){
  	int n;
     __asm("%0=LOGB %1;"	
	 : "=d" (n)	
	 : "F" (x));	
     return n; 
}

__inline int FIXBY(float x, int y){
  	int n;
       __asm("%0=FIX %1 BY %2;"		
	   : "=d" (n)			
	   : "F" (x), "d" (y));	
       return n; 
}

__inline float FLOATBY(int x, int y){
  	float n;
       __asm("%0=FLOAT %1 BY %2;"		
	   : "=F" (n)			
	   : "d" (x), "d" (y));	
       return n; 
}

__inline float RECIPS(float x){
  	float n;
     __asm("%0=RECIPS %1;"
	 : "=F" (n)	
	 : "F" (x));	
	 return n; 
}

__inline float RSQRTS(float x){
  	float n;
     __asm("%0=RSQRTS %1;"
	 : "=F" (n)	
	 : "F" (x));	
     return n; 
}


/*  BCLR, BSET, BTGL, BTST should be found automatically.
 *  Use of __asm will not get any advantage -- these special opcodes
 *  only save one instruction anyway, and more will be lost by going thru
 *  the asm interface.
 *
 *  Macros provided for backward compatibility with previous releases
 */

#define BCLR(X,Y)  ((X) & ~(Y))
#define BSET(X,Y)  ((X) |  (Y))
#define BTGL(X,Y)  ((X) ^  (Y))
#define BTST(X,Y)  ((X) &  (Y))



__inline int EXP(int x){
     int n;
     __asm("%0=EXP %1;"
	 : "=d" (n)	
	 : "d" (x));	
     return n; 
}

/* Left zeros */

__inline int LEFTZ(int x){
     int n;
     __asm("%0=LEFTZ %1;"
	 : "=d" (n)	
	 : "d" (x));	
	 return n;
 }

/* Left Ones */
__inline int LEFTO(int x){
  	int n;
     __asm("%0=LEFTO %1;"
	 : "=d" (n)	
	 : "d" (x));	
	 return n; 
}


/* Calculate log base 2 of a number (int) */

__inline int LOG2I(int a) {
     return LOGB((float) a);	/* first float input arg... */
}

#endif

