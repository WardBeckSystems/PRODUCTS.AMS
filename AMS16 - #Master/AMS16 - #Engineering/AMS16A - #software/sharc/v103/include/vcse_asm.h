/*
 * Copyright (C) 2001-2004 Analog Devices, Inc. All Rights Reserved.
 */
/******************************************************************************
 * vcse_asm.h
 *
 * Header file to define various utility macros and types required for the
 * implementation of an ADSP21000 Assembler VCSE project.
 *
 ****************************************************************************** 
 */
#ifndef __VCSE_ASM_H__
#define __VCSE_ASM_H__

#if !defined(__ADSP21000__) 
#error "Header file only supported for __ADSP21000__"
#endif

#if defined(_LANGUAGE_ASM)

// Use predefined macros 
#include <asm_sprt.h>


//////////////////////////////////////////////////////////////////////////////
// Weak entry macro to indicate that the required variable can be defined in
// multiple places. (useful for vars in #include files such as interface IID
// values).
//
#define VCSE_WEAK .weak

//////////////////////////////////////////////////////////////////////////////
// MRESULT macro for defining MRESULT variables
//
#ifndef _typedef___VCSE_MRESULT
#define _typedef___VCSE_MRESULT
#define VCSE_MRESULT .var
#endif /* _typedef___VCSE_MRESULT */

//////////////////////////////////////////////////////////////////////////////
// 'code' and 'data' section macros
// open the section into which VCSE-generated code should be placed
//
#define __CODE_SECTION  .section/pm seg_pmco;
#define __CONST_SECTION .section/dm seg_dmda;

//////////////////////////////////////////////////////////////////////////////
// Arbitrary Section placement macro
//
#define __VCSESECTION(S)  .section/pm S;

//////////////////////////////////////////////////////////////////////////////////
// return value directive macro
//
#ifndef __VCSE_BACK_COMPAT__
#define __VCSERETURNS(FUNC,VAL) .vcse_returns FUNC,VAL;
#else
#define __VCSERETURNS(FUNC,VAL) 
#endif

//////////////////////////////////////////////////////////////////////////////////
// macros to mark a VCSE method call
//
#ifndef __VCSE_BACK_COMPAT__
#define __VCSE_METHODCALL_START(T,M) .vcse_methodcall_start(T,M);
#define __VCSE_METHODCALL_END        .vcse_methodcall_end;
#else
#define __VCSE_METHODCALL_START(T,M)
#define __VCSE_METHODCALL_END
#endif

/*
 ******************************************************************************
 * VCSE Library prototypes
 * -----------------------
 * VCSE_printf, VCSE_fprintf, VCSE_sprintf, VCSE_vprintf, VCSE_vsprintf
 *              - simple replacements for C lib equivalents
 *              or programs which need to print out strings and numbers, 
 *              but which do not wish to pay the cost of a full stdio printf.
 *              This only supports %s, %d, %x, %p, %c. %i is treated as %x.
 *              No field widths, padding, or anything like that. No %g or %f.
 *              To use this in existing code, use something like 
 *              -Dprintf=VCSE_printf or -Dfprintf=VCSE_fprintf
 * 
 * iid_index  - returns index into table of interface IIDs for the given IID 
 *              value
 * 
 * iid_lookup - returns interface pointer for given IID. Uses an IID table 
 *              containing offsets. If base is zero, it can be used to test 
 *              for VCSE_IBase_IID.
 *
 * VCSE_ShellMessage, VCSE_PrintShellMessage
 *            - For use in conjunction with test shell components to either
 *              return or print a pre-defined test message.
 *
 * VCSE_GetStackEnd, VCSE_FillStack, VCSE_MeasureStack
 *            - For use in conjunction with test shell components to measure 
 *              the amount of stack used in a method call.
 *
 * VCSE_TestAlgoModel
 *            - For use in conjunction with test shell components to check 
 *              that an application invokes the IAlgorithm methods in the 
 *              correct order.
 *
 ******************************************************************************
 */
__CODE_SECTION
// int VCSE_printf(const char *fmt, ...);
  .extern _VCSE_printf; .type _VCSE_printf,STT_FUNC;
// int VCSE_fprintf(const char *fmt, ...);
  .extern _VCSE_fprintf; .type _VCSE_fprintf,STT_FUNC;
// int VCSE_sprintf(const char *fmt, ...);
  .extern _VCSE_sprintf; .type _VCSE_sprintf,STT_FUNC;
// int iid_index(const VCSE_RefIID iid, const VCSE_RefIID **iidtab);
  .extern _iid_index; .type _iid_index,STT_FUNC;
// VCSE_MRESULT iid_lookup(VCSE_IBase_ptr base,const VCSE_RefIID iid,VCSE_IBase_ptr *iptr,const int *iidtab);
  .extern _iid_lookup; .type _iid_lookup,STT_FUNC;
// char *VCSE_vsprintf(char *fmt,va_list args);
  .extern _VCSE_vsprintf; .type _VCSE_vsprintf,STT_FUNC;
// int VCSE_vprintf(const char *fmt, va_list args);
  .extern _VCSE_vprintf; .type _VCSE_vprintf,STT_FUNC;
// char *VCSE_ShellMessage(enum VCSE_Shell_MsgNo_e msgno, ...);
  .extern _VCSE_ShellMessage; .type _VCSE_ShellMessage,STT_FUNC;
// void VCSE_PrintShellMessage(enum VCSE_Shell_MsgNo_e msgno, ...);
  .extern _VCSE_PrintShellMessage; .type _VCSE_PrintShellMessage,STT_FUNC;
// char* VCSE_TestAlgoModel(int* state, int cur_operation);
  .extern _VCSE_TestAlgoModel; .type _VCSE_TestAlgoModel,STT_FUNC;
// int* VCSE_GetStackEnd();
  .extern _VCSE_GetStackEnd; .type _VCSE_GetStackEnd,STT_FUNC;
// VCSE_MRESULT VCSE_FillStack(int* end);
  .extern _VCSE_FillStack; .type _VCSE_FillStack,STT_FUNC;
// VCSE_MRESULT VCSE_MeasureStack(int* end, int* size);
  .extern _VCSE_MeasureStack; .type _VCSE_MeasureStack,STT_FUNC;

////////////////////////////////////////////////////////////////////////////////
// Define a few handy mnenomics for ADSP21000
//
#define SP              i7      // Stack Pointer
#define FP              i6      // Frame Pointer
#define zero            m5      // Zero value (DAG 1)
#define zero2           m13     // Zero value (DAG 2)
#define one             m6      // 1 value (DAG 1)
#define one2            m14     // 1 value (DAG 2)
#define minus_one       m7      // -1 value (DAG 1)
#define minus_one2      m15     // -1 value (DAG 2)

///////////////////////////////////////////////////////////////////////////////
// In the following two macros mr is a method result code. It must be specified 
// in keeping with the rules governing Ureg assigment
// 
// Each macro sets the condition code to true if its test succeeds and to
// false otherwise --
//      MR_FAILURE:   BTF set if mr represents a failure
//      MR_SUCCESS:   BTF set if mr does not represent a failure
//                    (both overwrite ustat1)
// To check the result of a method call use code such as 
//      MR_FAILURE(r0)
//      IF TF JUMP .error_label;
// immediately after the call.
//
#define MR_FAILURE(mr)			           \
			r1 = ustat1; __PUSH(r1)    \
			ustat1 = mr;               \
			bit tst ustat1 0x00008000; \
			__POP(ustat1)

#define MR_SUCCESS(mr)                                    \
			r1 = ustat1; __PUSH(r1)           \
			ustat1 = mr;                      \
			bit tgl ustat1 0x00008000;        \
			bit tst ustat1 0x00008000;        \
			__POP(ustat1)

///////////////////////////////////////////////////////////////////////////////
// A set of macros to assist in the production of assembler-written VCSE 
// components and client applications for TigerSHARC targets.
//
// Note that in the following, most macros do not contain end of statement 
// semi-colons, thus enabling them to be combined with other instructions
// to faciliate parallelism. 
//
// In some cases where a macro expands to several lines of assembler, 
// terminating semi-colons are included in the macro.
//

// helper macros for name construction
//
#define __JOIN(A1,A2)       A1 ## _ ## A2
#define __PJOIN(A1,A2)      _ ## A1 ## _ ## A2
#define __TYPE(N1,N2)       __JOIN(N1,N2)
#define __IID(I)            __PJOIN(I,IID)
#define __CREATOR(C)        __PJOIN(C,Create)
#define __DESTROYER(C)      __PJOIN(C,Destroy)
#define __SIZEOF(C)         __PJOIN(C,SizeOf)

//////////////////////////////////////////////////////////////////////////////
// 'register push' macro
//     generates instruction to push Reg onto the runtime stack.
//
//     the actual argument supplied for Reg can be anything that is valid for
//     a push instruction such as a register name.
//
#define __PUSH(Reg)  \
	puts = Reg;

//////////////////////////////////////////////////////////////////////////////
// 'register pop' macro
//     generates instruction to pop Reg from the runtime stack.
//     accepts same actual argument forms as __PUSH
//
#define __POP(Reg)      \
	Reg = gets(one);  \
	alter(1);

//////////////////////////////////////////////////////////////////////////////
// 'allocate stack space' macro
//     generates instruction to adjust SP downwards by N words to create new
//     space on the runtime stack.
//
//     a common use of __ALLOCSTACK is to create the stack slots needed for
//     holding the arguments of calls made from a function
//
#define __ALLOCSTACK(N)  \
	alter(-N);
 
//////////////////////////////////////////////////////////////////////////////
// 'free stack space' macro
//     generates instruction to adjust SP upwards by N words to free up space 
//     on the runtime stack
//
#define __FREESTACK(N)   \
	alter(N);

//////////////////////////////////////////////////////////////////////////////
// 'start function' macros
//     generates the boilerplate code for entry point of function Name;
//
#define __GLOBAL 1
#define __LOCAL  0

#define __STARTFUNC(Name,Visibility)           \
  __CODE_SECTION                               \
.IF (Visibility == __GLOBAL);                  \
  .global Name;                                \
.ENDIF;                                        \
Name:                                          

//////////////////////////////////////////////////////////////////////////////
// 'link' macro
//     Allocates N words of stack space for local variables;
//
#define __LINK(N)     \
.IF (N != 0);         \
	alter(-N);        \
.ENDIF;       

//////////////////////////////////////////////////////////////////////////////
// 'end function' macro
//     generates the boilerplate directives for the end of a function
//
//     Name should match the Name supplied in the previous __STARTFUNC and
//     __STARTFUNC/__ENDFUNC pairs should not be nested or overlapped
//
#define __ENDFUNC(Name)     \
.##Name##.end:              \
  .type Name,STT_FUNC;              

//////////////////////////////////////////////////////////////////////////////
// 'get_method' macro 
//     returns call information for method M on interface pointer P of type T
//
//     puts method's address in CJMP and method's first argument (interface
//     pointer) in R4; if you call this member of this interface frequently you 
//     may wish to copy I12 & R4 to preserved registers or the stack in
//     order to avoid re-accessing its method table entry on every call.
//
//     Also overwrites I0 and R0
//
#define __GET_METHOD(P,T,M)                                             \
.IF (offsetof(__TYPE(T,methods), __##M) <= (32767*2));                  \
i0 = P; r0 = P;                                                         \
i0 = dm(offsetof(T,mtable),i0);                                         \
r4 = dm(offsetof(__TYPE(T,methods),__##M),i0);                          \
r4 = r4 + r0;                                                           \
i12 = dm(offsetof(T##_##methods,__##M) + 2,i0);                         \
.ELSE;                                                                  \
  "offset of method table entry is too large"                           \
.ENDIF;

//////////////////////////////////////////////////////////////////////////////
// 'invoke' macro
//     performs indirect call of method M on interface pointer P of type T
//
//     assumes M's user arguments are already in the appropriate locations 
//     and puts M's first (VCSE-required) argument in R4 before performing 
//     the indirect call
//
//     Also overwrites I0
//
#define __INVOKE(P,T,M)                                                   \
  .IF (offsetof(__TYPE(T,methods), __##M) <= (32767*2));                  \
  i0 = P;  	                                                          \
__VCSE_METHODCALL_START(T,offsetof(__TYPE(T,methods), __##M));            \
  r0 = i0;                                                                \
  i0 = dm(0,i0);                    /* load interface's mtable pointer */ \
  r4 = dm(offsetof(__TYPE(T,methods),__##M),i0);                          \
  r4 = r4 + r0;                     /* adjust the this pointer */         \
  i12 = dm(offsetof(T##_##methods,__##M) + 2,i0); /* load fn address */   \
  r2=FP; FP=SP;         /* set up stack and frame pointer  */             \
  jump (zero2,i12) (db); puts=r2; puts=PC; /* call member function */     \
__VCSE_METHODCALL_END;                                                    \
  .ELSE;                                                                  \
    "offset of method table entry is too large"                           \
  .ENDIF;             

//////////////////////////////////////////////////////////////////////////////
// check_vcse_response macro
//
//     checks the result of an interface or Create call (assumed to be in J8)
//     and calls 'handler' if it is not MR_OK.
//     Also assumes that space is allocated on stack for call to handler
//     prior to the invocation of macro
//
#if (MR_OK==0)
#define __CHECK_VCSE_RESPONSE(handler)                          \
  r0 = pass r0;                                                 \
  if eq jump .noerror?;                                         \
  __arg0 = r0;                                                  \
  ccall(handler);                                               \
.noerror?:
#else
#define __CHECK_VCSE_RESPONSE(handler)                          \
  r2=MR_OK; comp(r0,r2);                                        \
  if eq jump .noerror?;                                         \
  __arg0 = r0;                                                  \
  ccall(handler);                                               \
.noerror?:
#endif

//////////////////////////////////////////////////////////////////////////////
// 'exit function' macro
//     generates instructions to exit a non-leaf function
//
//  restores the stack and frame pointers and jumps to the instruction beyond
//  the stored PC address.
//
#define __EXIT exit;	

//////////////////////////////////////////////////////////////////////////////
// 'leaf exit function' macro
//     generates instructions to exit a leaf function
//
//     Assumes Frame & Stack pointers are the same as __STARTFUNC left them.
//     You will either need to restore them or use 
//        if Cond, CJMP (ABS); j27:24 = q[jFP + 0x44]; k27:24 = q[kFP + 0x44];;
//     or 
//        if Cond, CJMP (ABS); j27:24 = q[jFP + 0x4]; k27:24 = q[kFP + 0x4];;
//     directly. Which you use depends on whether you have adjusted the frame
//     pointers by -0x40 as maintained in the C runtime model.
//
#define __LEAF_EXIT leaf_exit;
			
//////////////////////////////////////////////////////////////////////////////
// 'return value' macro
//     generates instructions to assign Value to the integer result register and exit
//     the function (using __EXIT macro); same assumptions as __EXIT
//     N.B. Only MRESULT return values are catered for
//
//     the actual argument used for Value can be anything that can be directly
//     assigned to the J8 register, such as another register, an immediate value or
//     the contents of a location.
//
#define __RETURN(Value)   \
	r0 = Value;           \
	__EXIT
  
//////////////////////////////////////////////////////////////////////////////
// 'leaf return value' macro
//     generates instructions to assign Value to the result register and exit
//     the function (using __LEAF_EXIT macro); same assumptions as __EXIT
//     N.B. Only MRESULT return values are catered for
//
//     the actual argument used for Value can be anything that can be directly
//     assigned to the J8 register, such as another register, an immediate value or
//     the contents of a location.
//
#define __LEAF_RETURN(Value)     \
	r0 = Value;          \
	__LEAF_EXIT


////////////////////////////////////////////////////////////////////////////////
// define the stack locations for outgoing arguments (numbered from 0)
//
#define __arg(n) dm(n+1,SP)
#define __arg0   r4				// usually in r4 for ints and pointers
#define __arg1   r8				// usually in j5 for ints and pointers
#define __arg2   r12			// usually in j6 for ints and pointers
#define __arg3 __arg(3)			// remaining args in stack locations
#define __arg4 __arg(4)
#define __arg5 __arg(5)
#define __arg6 __arg(6)
#define __arg7 __arg(7)
#define __arg8 __arg(8)
#define __arg9 __arg(9)

//////////////////////////////////////////////////////////////////////////////
// 'load address' macro
//     get address of variable V into register R
//
#define __LA(Reg,V)  Reg = V;

//////////////////////////////////////////////////////////////////////////////
// tracing macro
//
//     builds up message from supplied parameters A1 & A2 and calls 
//	   _VCSE_printf to output it; 
//     After the call the stack pointer is readjusted to remove the arguments
//     Uses r4.
//     (Any preserving of registers is the responsibility of the callee).
//
#define __VCSE_ASM_TRACE(A1,A2)                           \
  __PUSH(r4)                                              \
  __CONST_SECTION                                         \
  .var .tracev?[] =  A1, A2, 13, 10, 0 ;                  \
  .previous;                                              \
  __ALLOCSTACK(1);                                        \
  __arg0 = .tracev?;                                      \
  __arg(0) = __arg0;                                      \
  ccall (_VCSE_printf);                                   \
  __FREESTACK(1);                                         \
  __POP(r4)


//////////////////////////////////////////////////////////////////////////////
// printing macro
//
//     builds up message from supplied parameters A1 and A2 and calls 
//     _VCSE_printf to print both the message and the value of V; 
//     V must be an expression that fits the syntax Reg = V;
//     After the call the stack pointer is readjusted to remove the arguments
//
#define __VCSE_PRINT_VAR(A1,A2,V)                         \
  __PUSH(r4)                                              \
  __CONST_SECTION                                         \
  .var .tracev?[] =  A1, A2, 13, 10, 0 ;                  \
  .previous;                                              \
  __ALLOCSTACK(2);                                        \
  __arg0 = .tracev?;                                      \
  __arg(0) = __arg0;                                      \
  __arg1 = V;                                             \
  __arg(1) = __arg1;                                      \
  ccall (_VCSE_printf);                                   \
  __FREESTACK(2);	                                  \
  __POP(r4)

//////////////////////////////////////////////////////////////////////////////////
// INonDelegatingGetinterface macro
// This macro is defined as it is needed internally for aggregatable VCSE
// components. It need never be used directly by the end user.
//
#define VCSE_INonDelegatingIBase_NonDelegatingGetInterface(P)   \
    __INVOKE(P,VCSE_INonDelegatingIBase,NonDelegatingGetInterface)

#endif // _LANGUAGE_ASM

#endif // __VCSE_ASM_H__
