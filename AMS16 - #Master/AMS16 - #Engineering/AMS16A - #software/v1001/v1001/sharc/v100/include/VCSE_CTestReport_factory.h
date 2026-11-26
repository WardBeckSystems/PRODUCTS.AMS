/*
 * Copyright (C) 2001-2004 Analog Devices, Inc. All Rights Reserved.
 */

/******************************************************************************
 *
 * VCSE Component Class Factory header file (C/C++): VCSE_CTestReport_factory.h
 * provides C/C++ and assembler declarations for the
 * Create, Destroy and SizeOf functions for the component.
 *
 * Generated on Mon Mar 08 11:28:58 2004
 * by VIDL Back-end for SHARC Release 1.1.1.0
 *
 ******************************************************************************
*/

/*
 * This file contains user-alterable sections within which additions 
 * and alterations can be made which will be retained if the VIDL 
 * compiler is rerun with the same IDL definitions.
 *
 !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
 ! WARNING!                                                         !
 ! Alterations made to this file outside of these sections          !
 ! will render its use incompatible as part of a VCSE component.    !
 !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
*/

#ifndef __VCSE_CTestReport_factory_H__
#define __VCSE_CTestReport_factory_H__


#if !defined(__ADSP21000__) && !defined(__GENERIC__)
#error "Component Factory header file only supported for __ADSP21000__"
#endif

//####SCF Start of component size definition, VCSE::CTestReport::SIZEOFDEF

// MRESULT code
#define VCSE_CTestReport_BAD_MEMORY   MR_CONSTRUCT( \
                        MR_FAILURE_INDICATOR(1), \
                        MR_VCSE_RESERVED(0), \
                        MR_USER_CODE(1) )

//####ECF End of component size definition, VCSE::CTestReport::SIZEOFDEF

#include "VCSE_ITestReport.h"

#ifdef _LANGUAGE_ASM

  .extern _VCSE_CTestReport_CID;
  .type _VCSE_CTestReport_CID,STT_OBJECT;
  .extern _VCSE_CTestReport_INSTANCESIZE;
  .type _VCSE_CTestReport_INSTANCESIZE,STT_OBJECT;


#else  // C, C++ 
#ifdef __cplusplus
  extern "C" ::VCSE::CID VCSE_CTestReport_CID;
  extern "C" size_t VCSE_CTestReport_INSTANCESIZE;
#else  // C
  extern VCSE_CID VCSE_CTestReport_CID;
  extern size_t VCSE_CTestReport_INSTANCESIZE;
#endif

#endif /* _LANGUAGE_ASM */

#ifdef __cplusplus

    extern "C" VCSE_IBase_ptr p_VCSE_CTestReport_IBase;
    #define VCSE_CTestReport_Create(OUTER,IID,IPTR,IENVP,TOKEN) \
        p_VCSE_CTestReport_IBase->GetInterface((IID),(::VCSE::IBase_ptr*)(IPTR))
    #define VCSE_CTestReport_Destroy(IPTR) MR_OK;

#elif defined(_LANGUAGE_ASM) /* Assembler */

    .extern _p_VCSE_CTestReport_IBase;
    .type _p_VCSE_CTestReport_IBase,STT_OBJECT;

#else /* C */

    extern  VCSE_IBase_ptr p_VCSE_CTestReport_IBase;
    #define VCSE_CTestReport_Create(OUTER,IID,IPTR,IENVP,TOKEN) \
        VCSE_IBase_GetInterface((p_VCSE_CTestReport_IBase),(IID),(VCSE_IBase_ptr*)(IPTR))
    #define VCSE_CTestReport_Destroy(IPTR) MR_OK;

#endif /* __cplusplus */

#endif /* __VCSE_CTestReport_factory_H__ */

