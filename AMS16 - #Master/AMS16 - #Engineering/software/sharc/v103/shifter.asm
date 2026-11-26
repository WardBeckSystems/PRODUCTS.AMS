
//#include "shifter.h"
//#include "asm_sprt.h"
#include "stddef.h"
//#include "math.h"
#include "sysdef.h"
//.extern _mux_sel;
.section/pm seg_pmco;

// ---------------------------------------------------------------------------
// 0:ROUTINE - void shifter (sfift count , shift data1 , shift data2);
//               r0                 R4			r8			r12
//

// ---------------------------------------------------------------------------
#define LN0_I0          1
#define LN0_R14         2
#define LN0_LOCALS      2
.global _shifter;
_shifter:
    leaf_entry;
    alter(-LN0_LOCALS);
    pushi(i0,LN0_I0);
    pushr(r14,LN0_R14);
//	ustat4=0;
	r1=r4-1;
	r0=r8;//shift data1
//	r2=r12;//shift data2
	//shift count=r4
lcntr=r4,do shifter1 until lce;
		bit clr FLAGS FLG12|FLG11;//assume 0 data and clock=0
		btst r0 by r1;
		if  sz  jump(pc,2);	
		bit set FLAGS FLG12;	//data=1 
		
	
	//	btst r2 by r1;
	//	if  sz  jump(pc,2);	
	//	bit set FLAGS FLG2;	//data=2 not used in ams16
		nop;nop;nop;
			nop;nop;nop;
				nop;nop;nop;
					nop;nop;nop;
		nop;nop;nop;
			nop;nop;nop;
				nop;nop;nop;
		bit set FLAGS FLG11;	//clock=1
		nop;nop;nop;
		nop;nop;nop;
			nop;nop;nop;
				nop;nop;nop;
					nop;nop;nop;
		nop;nop;nop;
			nop;nop;nop;
				nop;nop;nop;
shifter1:	r1=r1-1;	//increment pointer
	
      

    popr(r14,LN0_R14);        
    popi(i0,LN0_I0);    
    alter(LN0_LOCALS);
    leaf_exit;
_shifter.end:
