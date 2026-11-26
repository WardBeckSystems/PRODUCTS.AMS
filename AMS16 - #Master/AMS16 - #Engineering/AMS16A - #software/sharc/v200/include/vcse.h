/*
 * Copyright (C) 2001-2004 Analog Devices, Inc. All Rights Reserved.
 */
/******************************************************************************
 *
 * VCSE.h 
 *
 * Header file to define various utility macros and typedefs required for the
 * implementation of a VCSE project.
 *
 ******************************************************************************
 */

#ifndef __VCSE_H__
#define __VCSE_H__

#if !defined(__ADSP21000__) && !defined(__GENERIC__)
#error "Interface header file only supported for __ADSP21000__"
#endif

/*
 * -D__GENERIC__ allows non visualDSP compilers to be used.
 */
#if defined(__GENERIC__)
#if defined (__CPLUSPLUS)
#define __cplusplus
#else
#define _LANGUAGE_C
#endif
#endif
/*
 * Ensure only one of the preprocessor symbols __cplusplus, _LANGUAGE_C
 * and _LANGUAGE_ASM is set
 */
#if (defined(__cplusplus) + defined(_LANGUAGE_C) + defined(_LANGUAGE_ASM)) == 0
#error "one of __cplusplus, _LANGUAGE_C and _LANGUAGE_ASM must be defined"
#endif

#define __VCSE_REF_IID_SUBNUMBERS 4

/*
 * Macros to construct MRESULT values. V is a 7bit value & I is an 8bit value.
 *
 * MR_FAILURE_INDICATOR   sets the MSBs to 0 if the VCSE_MRESULT is a warning or
 *                        1 if it is an error.
 *
 * MR_VCSE_RESERVED       sets the bits 14 to 8. These bits are reserved and
 *                        should never set except by VCSE definitions.
 *
 * MR_USER_CODE           sets the bits 7 to 0. These bits are used by users
 *                        to create their own errors/warnings values.
 *
 * MR_CONSTRUCT           creates a VCSE_MRESULT value with the three fields
 *                        defined by the macros here above.
 *
 * MR_ICONSTRUCT          creates a VCSE_MRESULT value that is users specific
 *                        (this is the only macro users should use to create
 *                        new VCSE_MRESULT values).
 */
#define MR_FAILURE_INDICATOR(F) (((0 - ((F) & 1)) >> 15) << 15)
#define MR_VCSE_RESERVED(V)     (((V) & 0x7F) << 8)
#define MR_USER_CODE(I)         ((I) & 0xFF)

#define MR_CONSTRUCT(F,V,I) ( MR_FAILURE_INDICATOR(F) \
                            | MR_VCSE_RESERVED(V)      \
                            | MR_USER_CODE(I))
#define MR_ICONSTRUCT(F,I)  MR_CONSTRUCT(F,0,I)
                                         
/*
 * MRESULT values
 */
#define  MR_OK                MR_CONSTRUCT(0,0x0,0)
#define  MR_FAILED            MR_CONSTRUCT(1,0x0,0)
#define  MR_NOT_SUPPORTED     MR_CONSTRUCT(1,0x1,0)
#define  MR_NO_MEMORY         MR_CONSTRUCT(1,0x2,0)
#define  MR_NO_AGGREGATION    MR_CONSTRUCT(1,0x3,0)
#define  MR_BAD_AGGREGATION   MR_CONSTRUCT(1,0x4,0)
#define  MR_BAD_ALIGNMENT     MR_CONSTRUCT(1,0x5,0)
#define  MR_BAD_MEMTYPE       MR_CONSTRUCT(1,0x6,0)
#define  MR_BAD_MEMLIFE       MR_CONSTRUCT(1,0x7,0)
#define  MR_BAD_CONTEXT       MR_CONSTRUCT(1,0x8,0)
#define  MR_BAD_MEMBANK       MR_CONSTRUCT(1,0x9,0)
#define  MR_BAD_HANDLE        MR_CONSTRUCT(1,0xA,0)
#define  MR_NOT_COMPLETED     MR_CONSTRUCT(1,0xB,0)
#define  MR_NOT_ALLOCATED_MEM MR_CONSTRUCT(1,0xC,0)
#define  MR_INV_PARAM         MR_CONSTRUCT(1,0xD,0)
#define  MR_BAD_IFCE_PTR      MR_CONSTRUCT(1,0xE,0)
#define  MR_SINGLETON_EXISTS  MR_CONSTRUCT(1,0xF,0)
#define  MR_BAD_STACK_PTR     MR_CONSTRUCT(1,0x10,0)
#define  MR_DSR_REQUIRED      MR_CONSTRUCT(1,0x11,0)
#define  MR_NO_RESOURCES      MR_CONSTRUCT(1,0x12,0)

#if !defined(_LANGUAGE_ASM)
/*
 * Macros to determine whether an MRESULT value represents success or failure,
 * to extract the VCSE reserved and Interface specific codes 
 */
#define MR_FAILURE(mr)      (mr<0)
#define MR_SUCCESS(mr)      (mr>=0)
#define MR_VCODE(mr)        ((mr>>8)&0x7f)
#define MR_ICODE(mr)        (mr&0xff)

#endif

#if defined(_LANGUAGE_ASM)

#define __VCSEMETHOD(S)
#include <VCSE_asm.h>

#else // C or C++

/*
 * standard headers for C++ and C
 */
#include <string.h>
#include <stddef.h>
#include <stdlib.h>
#include <stdio.h>
#include <stdarg.h>

/*
 * Math Builtins are only applicable to DSP architectures
 */
#if !defined(__GENERIC__)
// Nothing to go here - maybe not required
#endif

/*
 * FRACT data types are only applicable to DSP architectures
 */
#if !defined(__GENERIC__)
typedef int fract;
#endif

/*
 * COMPLEX data types are only applicable to DSP architectures
 */
#if !defined(__GENERIC__)
#include <complex.h>
#endif

/*
 * weak variable definition to enable Interface IID's to work
 */
#if !defined(__GENERIC__) 
#define VCSE_WEAK     _Pragma("weak_entry")
#endif

/*
 * VCSE Method qualifier
 */
#if !defined(__GENERIC__) 
#define __VCSEMETHOD  __declspec(vcsemethod)
#endif

/*
 * VCSE Section qualifier
 */
#if !defined(__GENERIC__) 
#define __VCSESECTION_DEF(S) section(S)
#define __VCSESECTION
#endif

#ifdef __VCSE_BACK_COMPAT__
#define __VCSETABLE_DEF(...)
#define __VCSETABLE
#define __VCSEIFCE(...)  
#else

/*
 * VCSE vtable qualifier
 */
#if !defined(__GENERIC__)
#define __VCSETABLE_DEF(...)   __declspec(vcsetable(__VA_ARGS__))
#define __VCSETABLE
#endif

/*
 * VCSE interface qualifier
 */
#if !defined(__GENERIC__)
#define __VCSEIFCE(I)   __declspec(vcseifce(I))
#endif

#endif

/*
 * If the above MACROS are not defined we define them as blank
 */
#ifndef VCSE_WEAK
#define VCSE_WEAK 
#endif

#ifndef __VCSEMETHOD
#define __VCSEMETHOD
#endif

#ifndef __VCSETABLE
#define __VCSETABLE
#endif

#ifndef __VCSETABLE_DEF
#define __VCSETABLE_DEF(...)
#endif

#ifndef __VCSESECTION
#define __VCSESECTION
#endif

#ifndef __VCSESECTION_DEF
#define __VCSESECTION_DEF(...)
#endif

#ifndef __VCSEIFCE
#define __VCSEIFCE
#endif
/*
 * if compiler passes -D__VCSE_DEBUG_HARNESS_MODE__ then
 * the libc malloc & free can be used. Should only be used
 * for initial testing.
 */
#if defined(__VCSE_DEBUG_HARNESS_MODE__)
#define __VCSE_malloc(S) malloc(S)
#define __VCSE_free(S) free(S)
#endif

/*
 ******************************************************************************
 * Macros to get an IBase pointer from a component
 *
 * Can only be used in component member methods and class factory
 * functions or other user-defined friends of the component.
 *
 * They cannot be used in client applications, since an instance of the
 * component is required.
 ******************************************************************************
 */
#if defined(__cplusplus)

#define __GETIBASE(C1,P)   C1##::GetInterface(VCSE_IBase_IID,P)
#define __GETNDIBASE(C1,P) C1##::NonDelegatingGetInterface(VCSE_IBase_IID,P)

/*
 * Example Usage:
 *
 *   VCSE::MRESULT mr = __GETIBASE(ACME::CFir::CFir, &pIBase);
 */

#else // C

#define __GETIBASE(C1,C2,P)   C1##_GetInterface(C2,VCSE_IBase_IID,P)
#define __GETNDIBASE(C1,C2,P) C1##_NonDelegatingGetInterface(C2,VCSE_IBase_IID,P)

/*
 * Example Usage:
 *
 *  VCSE_MRESULT mr = __GETIBASE(ACME_CFir, __this, &pIBase);
 */

#define __ASSIGN_THIS_POINTER(P,C) component C *P = (component C *)base

#endif // __cplusplus

#if defined(_LANGUAGE_C)

/*
 * Method table delta structure
 */
typedef struct {
        short delta;
        short unused1;
} VCSE_DELTA;

/*
 * Macros to invoke Interface methods
 *
 * These should never be used directly, but are only used implicitly with
 * the macros defined for each interface.
 */
#if !defined(__GENERIC__)
#define __INVOKE_VARARGS(P,M,...)   \
  ((P)->mtable->M)                  \
      ((VCSE_IBase_ptr)((char*)P + ((P)->mtable->__##M).delta),__VA_ARGS__)
#endif
#define __INVOKE_NOARGS(P,M)        \
  ((P)->mtable->M)                  \
      ((VCSE_IBase_ptr)((char*)P + ((P)->mtable->__##M).delta))

#define __UPCAST(P,T)               \
  ((T)((char*)P + ((P)->mtable->__##GetInterface).delta))

/*
 * C macros to demonstrate semantic equivalence with C++
 *     (used in GetInterface methods)
 */
#define REINTERPRET_CAST(T,Obj)  (T)(Obj)
#define STATIC_CAST(P,Obj)       &((Obj)->P)

/*
 ******************************************************************************
 * Gets the offset between the address of a component instance
 * of type CType and its member CMember.
 *
 * @param  CType    is the name of the class/structure which 
 *                  represent the component implementation 
 *
 * @param  CMember  is the name of the CType member which 
 *                  offset is being calculated
 ******************************************************************************
 */
#define GET_MEMBER_OFFSET(CType,CMember) ((long) &(((CType*)0)->CMember))

#endif // _LANGUAGE_C

#if defined(__cplusplus)
  #define interface class
  #define component class
#else
  #define interface struct
  #define component struct
#endif
////////////////////////////////////////////////////////////////////////////
/*
 * VCSE data types
 */
#if defined(__cplusplus)

  // C++ definitions

  namespace VCSE {

    #ifndef _typedef___VCSE_MRESULT
    #define _typedef___VCSE_MRESULT
    typedef short MRESULT;
    #endif /* _typedef___VCSE_MRESULT */
    #define VCSE_MRESULT ::VCSE::MRESULT

    #ifndef _typedef___VCSE_RefIID
    #define _typedef___VCSE_RefIID
    typedef unsigned int RefIID[__VCSE_REF_IID_SUBNUMBERS];
    #endif /* _typedef___VCSE_RefIID */
    #define VCSE_RefIID ::VCSE::RefIID

    #ifndef _typedef___VCSE_ADDRESS
    #define _typedef___VCSE_ADDRESS
    typedef void *ADDRESS;
    #endif /* _typedef___VCSE_ADDRESS */
    #define VCSE_ADDRESS VCSE::ADDRESS

    #ifndef _typedef___VCSE_HANDLE
    #define _typedef___VCSE_HANDLE
    typedef void *HANDLE;
    #endif /* _typedef___VCSE_HANDLE */
    #define VCSE_HANDLE VCSE::HANDLE

    #ifndef _typedef___VCSE_CID
    #define _typedef___VCSE_CID
    typedef HANDLE CID;
    #endif /* _typedef___VCSE_CID */
    #define VCSE_CID VCSE::CID

// Complex typedefs (and fracts implicitly)
#if !defined(__GENERIC__)
    typedef complex_float   complex_fract;
    typedef complex_float   complex_long_fract;
    typedef complex_float   complex_float;
    typedef complex_float   complex_double;
    typedef complex_float   complex_long_double;
#endif

  }

#else

  // C definitions

    #ifndef _typedef___VCSE_MRESULT
    #define _typedef___VCSE_MRESULT
    typedef short VCSE_MRESULT;
    #endif /* _typedef___VCSE_MRESULT */

    #ifndef _typedef___VCSE_RefIID
    #define _typedef___VCSE_RefIID
    typedef unsigned int VCSE_RefIID[__VCSE_REF_IID_SUBNUMBERS];
    #endif /* _typedef___VCSE_RefIID */

    #ifndef _typedef___VCSE_ADDRESS
    #define _typedef___VCSE_ADDRESS
    typedef void *VCSE_ADDRESS;
    #endif /* _typedef___VCSE_ADDRESS */

    #ifndef _typedef___VCSE_HANDLE
    #define _typedef___VCSE_HANDLE
    typedef void *VCSE_HANDLE;
    #endif /* _typedef___VCSE_HANDLE */

    #ifndef _typedef___VCSE_CID
    #define _typedef___VCSE_CID
    typedef VCSE_HANDLE VCSE_CID;
    #endif /* _typedef___VCSE_CID */

// Complex typedefs (and fracts implicitly)
#if !defined(__GENERIC__)
    typedef complex_float   VCSE_complex_fract;
    typedef complex_float   VCSE_complex_long_fract;
    typedef complex_float   VCSE_complex_float;
    typedef complex_float   VCSE_complex_double;
    typedef complex_float   VCSE_complex_long_double;
#endif

#endif

/////////////////////////////////////////////////////////////////////////////////
/*
 ******************************************************************************
 * INondelegatingBase definition
 *
 * The following interface is not directly usable as an interface in its 
 * own right, and it has no IID value. It exists for the purposes of 
 * aggregation where it masquerades as an IBase interface.
 ******************************************************************************
 */
#if defined(__cplusplus)

// C++ Definition

namespace VCSE {

  interface IBase; 
  
  #ifndef _typedef___VCSE_IBase_ptr
  #define _typedef___VCSE_IBase_ptr
  typedef ::VCSE::IBase *IBase_ptr;
  #define VCSE_IBase_ptr VCSE::IBase_ptr
  #endif /* _typedef___VCSE_IBase_ptr */

  interface INonDelegatingBase;

  #ifndef _typedef___VCSE_INonDelegatingBase_ptr
  #define _typedef___VCSE_INonDelegatingBase_ptr
  typedef ::VCSE::INonDelegatingBase *INonDelegatingBase_ptr;
  #endif /* _typedef___VCSE_INonDelegatingBase_ptr */

  interface   __VCSEIFCE(VCSE_IBase)
              __VCSETABLE_DEF((VCSE_IBase,3))
  INonDelegatingBase
  {
  public:
        virtual ::VCSE::MRESULT NonDelegatingGetInterface(const ::VCSE::RefIID iid, ::VCSE::IBase_ptr *iptr) = 0;
        virtual INonDelegatingBase_ptr GetThisPointer()=0;
  };

}

#else

// C Definition 

interface VCSE_IBase;

#ifndef _typedef___VCSE_IBase_ptr
#define _typedef___VCSE_IBase_ptr
typedef interface VCSE_IBase *VCSE_IBase_ptr;
#endif /* _typedef___VCSE_IBase_ptr */

interface VCSE_INonDelegatingBase;

#ifndef _typedef___VCSE_INonDelegatingBase_ptr
#define _typedef___VCSE_INonDelegatingBase_ptr
typedef interface VCSE_INonDelegatingBase *VCSE_INonDelegatingBase_ptr;
#endif /* _typedef___VCSE_INonDelegatingBase_ptr */


struct VCSE_INonDelegatingBase_methods;
typedef interface __VCSEIFCE(VCSE_IBase) VCSE_INonDelegatingBase {
    struct VCSE_INonDelegatingBase_methods *mtable;
} VCSE_INonDelegatingBase;

struct __VCSETABLE_DEF((VCSE_IBase,3)) VCSE_INonDelegatingBase_methods {
    VCSE_DELTA unused1;
    void (*unused2)();
    VCSE_DELTA __NonDelegatingGetInterface;
    VCSE_MRESULT (*NonDelegatingGetInterface)(VCSE_IBase_ptr base, const VCSE_RefIID iid, VCSE_IBase_ptr *iptr);
    VCSE_DELTA unused3;
    void (*unused4)();
};

#endif
/////////////////////////////////////////////////////////////////////////////////

/*
 *****************************************************************************
 *
 * Enumerators for Test Component Shells
 *
 *****************************************************************************
*/
#if defined(__cplusplus)

    namespace VCSE {
    	
        enum Algo_Methods_e {
            ALGO_MTHD_GET_IFACE=0,  
            ALGO_MTHD_SET_IERROR,  
            ALGO_MTHD_RESET, 
            ALGO_MTHD_ACTIVATE, 
            ALGO_MTHD_DEACTIVATE, 
            ALGO_MTHD_PROCESS
        };
        
	    enum Shell_MsgNo_e {
	    	Shell_Msg_UNKNOWN = 0,
	    	Shell_Msg_ALIASING_CHECK,
	    	Shell_Msg_ARRAY_CHECK,
	        Shell_Msg_INVALID_BOUNDS,
	        Shell_Msg_BOUNDS_EXCEEDED,
	    	Shell_Msg_IN_ASSERT,
	    	Shell_Msg_OUT_ASSERT,
	    	Shell_Msg_USE_STATES,
	    	Shell_Msg_INIT_STATE,
	    	Shell_Msg_REQUIRED_STATE,
	    	Shell_Msg_SET_STATE,
	    	Shell_Msg_RESET_TO_STATE,
	    	Shell_Msg_CLEAR_STATE,
	    	Shell_Msg_TIMING,
	    	Shell_Msg_STACK_USAGE,
	        Shell_Msg_MEM_USAGE,
	        Shell_Msg_MEM_INVALID,
	    	Shell_Msg_USER_DEFINED
	    };

    }

#else

    enum VCSE_Algo_Methods_e {
        VCSE_ALGO_MTHD_GET_IFACE=0,  
        VCSE_ALGO_MTHD_SET_IERROR,  
        VCSE_ALGO_MTHD_RESET, 
        VCSE_ALGO_MTHD_ACTIVATE, 
        VCSE_ALGO_MTHD_DEACTIVATE, 
        VCSE_ALGO_MTHD_PROCESS
    };

       
    enum VCSE_Shell_MsgNo_e {
	    VCSE_Shell_Msg_UNKNOWN = 0,
	    VCSE_Shell_Msg_ALIASING_CHECK,
	    VCSE_Shell_Msg_ARRAY_CHECK,
	    VCSE_Shell_Msg_INVALID_BOUNDS,
	    VCSE_Shell_Msg_BOUNDS_EXCEEDED,
	    VCSE_Shell_Msg_IN_ASSERT,
	    VCSE_Shell_Msg_OUT_ASSERT,
	    VCSE_Shell_Msg_USE_STATES,
	    VCSE_Shell_Msg_INIT_STATE,
	    VCSE_Shell_Msg_REQUIRED_STATE,
	    VCSE_Shell_Msg_SET_STATE,
	    VCSE_Shell_Msg_RESET_TO_STATE,
	    VCSE_Shell_Msg_CLEAR_STATE,
	    VCSE_Shell_Msg_TIMING,
	    VCSE_Shell_Msg_STACK_USAGE,
	    VCSE_Shell_Msg_MEM_USAGE,
	    VCSE_Shell_Msg_MEM_INVALID,
	    VCSE_Shell_Msg_USER_DEFINED
    };
    
#endif    
    
/////////////////////////////////////////////////////////////////////////////////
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
#if !defined(__GENERIC__)

#if defined(__cplusplus)
extern "C" {
#endif

int VCSE_printf(const char *fmt, ...);
int VCSE_vprintf(const char *fmt, va_list args);
int VCSE_fprintf(void *ptr, const char *fmt, ...);
char *VCSE_sprintf(char *fmt,...);
char *VCSE_vsprintf(char *fmt,va_list args);
char *VCSE_ShellMessage(int msgno, ...);
void VCSE_PrintShellMessage(int msgno, ...);

int iid_index(const VCSE_RefIID iid, const VCSE_RefIID **iidtab);
VCSE_MRESULT iid_lookup(VCSE_IBase_ptr base,const VCSE_RefIID iid,VCSE_IBase_ptr *iptr,const int *iidtab);
char* VCSE_TestAlgoModel(int* state, int cur_operation);
int *VCSE_GetStackEnd();
VCSE_MRESULT VCSE_FillStack(int *end);
VCSE_MRESULT VCSE_MeasureStack(int *end, int* size);

#if defined(__cplusplus)
}
#endif

#else  // __GENERIC__

#define VCSE_printf printf
#define VCSE_vprintf vprintf
#define VCSE_sprintf sprintf
#define VCSE_vsprintf vsprintf
#define VCSE_fprintf fprintf

#if defined(__cplusplus)
extern "C" {
#endif

int iid_index(const VCSE_RefIID iid, const VCSE_RefIID **iidtab);
VCSE_MRESULT iid_lookup(VCSE_IBase_ptr base,const VCSE_RefIID iid,VCSE_IBase_ptr *iptr,const int *iidtab);
char *VCSE_ShellMessage(int msgno, ...);
char* VCSE_TestAlgoModel(int* state, int cur_operation);

#if defined(__cplusplus)
}
#endif

#endif  //!defined(__GENERIC__)

/////////////////////////////////////////////////////////////////////////////////
/*
 ******************************************************************************
 * IThis interface definition
 *
 * IThis is an internal interface and as such should not be requested by client
 * applications. It has one method whose function is to return a pointer to the 
 * instance data of a component. It is used in the 'Destroy' factory function  
 * of C++ components with an arbitary set of distinct methods.
 *
 * It does not supply GetInterface. 
 ******************************************************************************
 */
#ifdef __cplusplus

extern "C" {
    VCSE_WEAK const VCSE_RefIID VCSE_IThis_IID = {0xC49B15E2,0xC5F42144,0x9A794165,0xB82B1F60};
}

namespace VCSE {

    interface IThis;

    #ifndef _typedef___VCSE_IThis_ptr
    #define _typedef___VCSE_IThis_ptr
    typedef ::VCSE::IThis *IThis_ptr;
    #endif /* _typedef___VCSE_IThis_ptr */

    interface __VCSEIFCE(VCSE_IThis) 
              __VCSETABLE_DEF((VCSE_IThis,2)) 
    IThis
    {
    public:
        virtual ::VCSE::IBase_ptr ComponentPointer() = 0;
    };

}
#endif
/////////////////////////////////////////////////////////////////////////////////
/*
 ******************************************************************************
 * IVCSETEST interface definition
 *
 * IVCSETEST is an internal interface and as such should not be requested by 
 * client applications. It has one method whose function is to return an IBase
 * pointer to the actual component under test. It is used in the 'Create' 
 * factory function of the component test shells of aggregatable components to 
 * enable the cacheing of interface pointers supplied by the outermost 
 * aggregator component under test.
 *
 * It does not supply GetInterface. 
 ******************************************************************************
 */
#ifdef __cplusplus
extern "C" {
#endif
VCSE_WEAK const VCSE_RefIID VCSE_IVCSETEST_IID = {0x6ec57b9c,0x935c684d,0x97a0f7f1,0x0382dafe};
#ifdef __cplusplus
}
#endif

#ifdef __cplusplus

// C++ definition

namespace VCSE {

    interface IVCSETEST;

    #ifndef _typedef___VCSE_IVCSETEST_ptr
    #define _typedef___VCSE_IVCSETEST_ptr
    typedef ::VCSE::IVCSETEST *IVCSETEST_ptr;
    #endif /* _typedef___VCSE_IVCSETEST_ptr */

    interface __VCSEIFCE(VCSE_IVCSETEST) 
              __VCSETABLE_DEF((VCSE_IVCSETEST,2)) 
    IVCSETEST 
    {
    public:
        virtual ::VCSE::IBase_ptr GetIBasePtrToActual() = 0;
    };
}

#else

// C definition

interface VCSE_IVCSETEST;

#ifndef _typedef___VCSE_IVCSETEST_ptr
#define _typedef___VCSE_IVCSETEST_ptr
typedef interface VCSE_IVCSETEST *VCSE_IVCSETEST_ptr;
#endif /* _typedef___VCSE_IVCSETEST_ptr */

struct VCSE_IVCSETEST_methods;
typedef interface __VCSEIFCE(VCSE_IVCSETEST) VCSE_IVCSETEST {
    struct VCSE_IVCSETEST_methods *mtable;
} VCSE_IVCSETEST;

struct __VCSETABLE_DEF((VCSE_IVCSETEST,2)) VCSE_IVCSETEST_methods {
    VCSE_DELTA unused1;
    void (*unused2)();
    VCSE_DELTA __GetIBasePtrToActual;
    __VCSEMETHOD VCSE_IBase_ptr (*GetIBasePtrToActual)(
            VCSE_IBase_ptr base);
};

#define VCSE_IVCSETEST_GetIBasePtrToActual(P) \
    __INVOKE_NOARGS((VCSE_IVCSETEST_ptr)(P),GetIBasePtrToActual)

#endif

#endif // end of C/C++ section

#endif // __VCSE_H__
