/*
 * Copyright (C) 2001-2004 Analog Devices, Inc. All Rights Reserved.
 */

/******************************************************************************
 *
 * VCSE Interface header file (C/C++): VCSE_ITestReport.h
 * provides C/C++ and assembler declarations for the interface
 * and macros that facilitate calling the interface's methods.
 *
 * Generated on Mon Mar 08 11:28:45 2004
 * by VIDL Back-end for SHARC Release 1.1.1.0
 *
 ******************************************************************************
*/

/*
 !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
 ! WARNING!                                                         !
 ! The contents of this file contain no user-alterable sections.    !
 ! Alterations made to this file will render its use incompatible   !
 ! with VCSE components. Any alterations will not be retained if    !
 ! the VIDL compiler is rerun with the same IDL definitions.        !
 !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
*/

#ifndef __VCSE_ITestReport_H__
#define __VCSE_ITestReport_H__


#if !defined(__ADSP21000__) && !defined(__GENERIC__)
#error "Interface header file only supported for __ADSP21000__"
#endif

#include "VCSE_IBase.h"

// Interface IID declaration 
#ifndef _IID___VCSE_ITestReport
#define _IID___VCSE_ITestReport
#if defined(_LANGUAGE_ASM)

__CONST_SECTION
    .weak _VCSE_ITestReport_IID;
    .type _VCSE_ITestReport_IID,STT_OBJECT;
    .var _VCSE_ITestReport_IID[4] = 0x2B43F626,0x3526244B,0x9EC2D43E,0x88219B23;
    .previous;

#else

#ifdef __cplusplus
extern "C" {
#endif

VCSE_WEAK const VCSE_RefIID VCSE_ITestReport_IID = {0x2B43F626,0x3526244B,0x9EC2D43E,0x88219B23};

#ifdef __cplusplus
}
#endif

#endif //defined(_LANGUAGE_ASM)
#endif /* _IID___VCSE_ITestReport */

#ifdef __cplusplus

namespace VCSE {

  interface ITestReport;

  #ifndef _typedef___VCSE_ITestReport_ptr
  #define _typedef___VCSE_ITestReport_ptr
  typedef ITestReport *ITestReport_ptr;
  #endif /* _typedef___VCSE_ITestReport_ptr */

  interface 
          __VCSEIFCE(VCSE_ITestReport)
          __VCSETABLE_DEF(
              (VCSE_IBase,2),
              (VCSE_ITestReport,6))
  ITestReport : 
          public ::VCSE::IBase
  {
  public:
        virtual __VCSEMETHOD VCSE::MRESULT DumpAllMessages(
                ) = 0;
        virtual __VCSEMETHOD VCSE::MRESULT AddStringWithNumbers(
                const char *fmt,
                unsigned short numVals,
                const int *Values) = 0;
        virtual __VCSEMETHOD VCSE::MRESULT AddStringWithNumber(
                const char *fmt,
                int Value) = 0;
        virtual __VCSEMETHOD VCSE::MRESULT AddString(
                const char *msg) = 0;
};

}

#elif defined(_LANGUAGE_ASM)

    #define VCSE_ITestReport_AddString(P) \
    __INVOKE(P,VCSE_ITestReport,AddString)
    #define VCSE_ITestReport_AddStringWithNumber(P) \
    __INVOKE(P,VCSE_ITestReport,AddStringWithNumber)
    #define VCSE_ITestReport_AddStringWithNumbers(P) \
    __INVOKE(P,VCSE_ITestReport,AddStringWithNumbers)
    #define VCSE_ITestReport_DumpAllMessages(P) \
    __INVOKE(P,VCSE_ITestReport,DumpAllMessages)
    #define VCSE_ITestReport_GetInterface(P) \
    __INVOKE(P,VCSE_ITestReport,GetInterface)


#else // C

    interface VCSE_ITestReport;

    #ifndef _typedef___VCSE_ITestReport_ptr
    #define _typedef___VCSE_ITestReport_ptr
    typedef interface VCSE_ITestReport *VCSE_ITestReport_ptr;
    #endif /* _typedef___VCSE_ITestReport_ptr */

    struct VCSE_ITestReport_methods;
    typedef interface __VCSEIFCE(VCSE_ITestReport) VCSE_ITestReport {
        struct VCSE_ITestReport_methods *mtable;
    } VCSE_ITestReport;

    typedef struct VCSE_ITestReport_VCSEPROPS
    {
        void *m;
    } VCSE_ITestReport_VCSEPROPS;



    struct 
            __VCSETABLE_DEF(
                (VCSE_IBase,2),
                (VCSE_ITestReport,6))
    VCSE_ITestReport_methods {
        VCSE_DELTA unused1;
        void (*unused2)();
        VCSE_DELTA __GetInterface;
        __VCSEMETHOD VCSE_MRESULT (*GetInterface)(
                VCSE_IBase_ptr base,
                const VCSE_RefIID iid,
                VCSE_IBase_ptr *iptr);
        VCSE_DELTA __DumpAllMessages;
        __VCSEMETHOD VCSE_MRESULT (*DumpAllMessages)(
                VCSE_IBase_ptr base);
        VCSE_DELTA __AddStringWithNumbers;
        __VCSEMETHOD VCSE_MRESULT (*AddStringWithNumbers)(
                VCSE_IBase_ptr base,
                const char fmt[],
                unsigned short numVals,
                const int Values[numVals]);
        VCSE_DELTA __AddStringWithNumber;
        __VCSEMETHOD VCSE_MRESULT (*AddStringWithNumber)(
                VCSE_IBase_ptr base,
                const char fmt[],
                int Value);
        VCSE_DELTA __AddString;
        __VCSEMETHOD VCSE_MRESULT (*AddString)(
                VCSE_IBase_ptr base,
                const char msg[]);
    };

    #if !defined(__GENERIC__)
        #define VCSE_ITestReport_AddString(P,A1) \
        __INVOKE_VARARGS((VCSE_ITestReport_ptr)(P),AddString,A1)
    #else
        #define VCSE_ITestReport_AddString(P,A1) \
        (((VCSE_ITestReport_ptr)(P))->mtable->AddString)((VCSE_IBase_ptr)((char*)(P) + (((VCSE_ITestReport_ptr)(P))->mtable->__AddString).delta),A1)
    #endif

    #if !defined(__GENERIC__)
        #define VCSE_ITestReport_AddStringWithNumber(P,A1,A2) \
        __INVOKE_VARARGS((VCSE_ITestReport_ptr)(P),AddStringWithNumber,A1,A2)
    #else
        #define VCSE_ITestReport_AddStringWithNumber(P,A1,A2) \
        (((VCSE_ITestReport_ptr)(P))->mtable->AddStringWithNumber)((VCSE_IBase_ptr)((char*)(P) + (((VCSE_ITestReport_ptr)(P))->mtable->__AddStringWithNumber).delta),A1,A2)
    #endif

    #if !defined(__GENERIC__)
        #define VCSE_ITestReport_AddStringWithNumbers(P,A1,A2,A3) \
        __INVOKE_VARARGS((VCSE_ITestReport_ptr)(P),AddStringWithNumbers,A1,A2,A3)
    #else
        #define VCSE_ITestReport_AddStringWithNumbers(P,A1,A2,A3) \
        (((VCSE_ITestReport_ptr)(P))->mtable->AddStringWithNumbers)((VCSE_IBase_ptr)((char*)(P) + (((VCSE_ITestReport_ptr)(P))->mtable->__AddStringWithNumbers).delta),A1,A2,A3)
    #endif

    #define VCSE_ITestReport_DumpAllMessages(P) \
    __INVOKE_NOARGS((VCSE_ITestReport_ptr)(P),DumpAllMessages)

    #if !defined(__GENERIC__)
        #define VCSE_ITestReport_GetInterface(P,A1,A2) \
        __INVOKE_VARARGS((VCSE_ITestReport_ptr)(P),GetInterface,A1,A2)
    #else
        #define VCSE_ITestReport_GetInterface(P,A1,A2) \
        (((VCSE_ITestReport_ptr)(P))->mtable->GetInterface)((VCSE_IBase_ptr)((char*)(P) + (((VCSE_ITestReport_ptr)(P))->mtable->__GetInterface).delta),A1,A2)
    #endif


#endif // __cplusplus

#endif /* __VCSE_ITestReport_H__ */

