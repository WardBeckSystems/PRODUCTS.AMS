/* ************************************************************************/
/*                        AMS81    Ward-Beck Systems                       */
/*                        ADSP-21065L INTERRUPT VECTOR TABLE               */
/*                               DSB March 7,2002                          */
/* ************************************************************************/
#include "def21065L.h"
#include "new65Ldefs.h"

// Define the system stacks. Note: A primary and alternate stack is used so
// that the interrupt routines can use a full register context switch. 
#define STACK_SIZE      100
.section /DM dmblock1;
.var    _stack[STACK_SIZE];
.var    _alt_stack[STACK_SIZE];

.section /PM pmblock0;
.GLOBAL 	Init_dsp;

//#define sdram_size 0xfffff

.section /PM pmblock0;
.GLOBAL 	Init_dsp;

Init_dsp:
	r0=0xffffffff;
	r1=-23;
	f0=float r0 by r1;
	r0=0xffffff00;
	r1=-31;
	f0=float r0 by r1;
	
	bit set mode1 RND32|ALUSAT;nop;//ROUND32,SATURATE ALU OPERATIONS,
    // Init secondary registers.
    bit set mode1 SRD1H|SRD1L|SRD2H|SRD2L|SRRFL|SRRFH;nop;
    call init_registers;

    // Init the stack registers.
    l7 = STACK_SIZE;
    b7 = _alt_stack;
    i7 = _alt_stack+STACK_SIZE-1;
    i6 = i7;

    // Init primary registers.
    bit clr mode1 SRD1H|SRD1L|SRD2H|SRD2L|SRRFL|SRRFH;nop; //main DAGS/registers
    call init_registers;

    // Init the stack registers.
    l7 = STACK_SIZE;
    b7 = _stack;
    i7 = _stack+STACK_SIZE-1;
    i6 = i7;

    // set stack
    
	bit clr mode1 SRD1H|SRD1L|SRD2H|SRD2L;nop; //main DAGS
	bit clr mode1 SRRFL|SRRFH; //restore registers 
	nop;



// timer 0 setup,generates MCLK for Internal reference
r0=4;
dm(TPERIOD0)=r0;
r0=2 ;
dm(TPWIDTH0)=r0;	
	bit set mode2 PWMOUT0;NOP;
	bit set mode2 TIMEN0;NOP;
		
// timer 1 setup,generates mux rate
r0=153600/2;
dm(TPERIOD1)=r0;
r0=50000/2;
dm(TPWIDTH1)=r0;	
	bit set mode2 PWMOUT1;NOP;
	bit set mode2 TIMEN1|INT_HI0;NOP; 
	bit clr mode2 INT_HI1;	//low priority interrupt

	
///////////////// sport0 initialization ////////////////////////////////////////
/*dont care for serial port slave mode.	
		dm(RDIV0) = R0;			// sport0 receive frame sync divide register	
		dm(TDIV0) = R0;			// sport0 transmit frame sync divide register	
*/ 
// sport0 is Multi channel Mode
	r0=0x00003ff;dm(MRCS0)=r0;dm(MTCS0)=r0;	//select all channels in multi mode
	r0=0;dm(MRCCS0)=r0;	dm(MTCCS0)=r0;		//disable companding
	bit set imask SPR0I; 				//masks 1=unmasked
	r0=0x098C1172;dm(SRCTL0) = R0;		/* sport0 receive control register */	
	r0=0x000C1170;dm(STCTL0) = R0;		/* sport 0 transmit control register */

///////////////// sport1 initialization /////////////////////////////////////////
// configure sport1 in multi channel mode,dma chaining enabled.
// use rx1a and tx1a only
// 16 channels starting at 'output_select'
// each word is 10 bits wide
/*  dont care for serial port slave mode.	
		dm(RDIV1) = R0;			// sport1 receive frame sync divide register
		dm(TDIV1) = R0;			// sport1 transmit frame sync divide register
*/ 
bit clr imask SPR1I; 	//masks 1=unmasked
r0=0x00fffff;dm(MRCS1)=r0;dm(MTCS1)=r0;	//select all channels in multi mode
r0=0;dm(MRCCS1)=r0;	dm(MTCCS1)=r0;		//disable companding
r0=0x138C11f0;dm(SRCTL1) = R0;			/* sport1 receive control register */	
r0=0x000C11f0;dm(STCTL1) = R0;			/* sport1 transmit control register */

///////////////// DMA initialization for sport0 /////////////////////////

r0=tcb0_rx0a+7;dm(CP0)=r0;	//serial port 0 receive a
//r0=tcb1_rx0b+7;dm(CP1)=r0;	//serial port 0 receive b
r0=tcb4_tx0a+7;dm(CP4)=r0;	//serial port 0 transmit a
//r0=tcb5_tx0b+7;dm(CP5)=r0;	//serial port 0 transmit b

///////////////// DMA initialization for sport1 /////////////////////////
r0=tcb2_rx1a+7;dm(CP2)=r0;	//serial port 1 receive a
r0=tcb6_tx1a+7;dm(CP6)=r0;	//serial port 1 transmit a
///////////////// mode one regisrer /////////////////////////////////////
	

	bit set mode2 FLG3O|FLG2O|FLG1O|FLG0O;	//flag3-0=outputs
	bit clr astat FLG3|FLG2|FLG1|FLG0;	//preset to 0
	//set flag direction
//	USTAT1=DM(IOCTL)  ;
//	BIT SET USTAT1 FLG8O|FLG9O|FLG10O|FLG11O;
//	DM(IOCTL)=USTAT1;

	IRPTL = 0x00000000;		/* clear pending interrupts */
	USTAT1=DM(IOSTAT);
	BIT CLR USTAT1 FLG8O|FLG9O|FLG10O|FLG11O; 
	DM(IOSTAT)=USTAT1;
	
	rts;
	
	
// ---------------------------------------------------------
// Initialize 'C' envir registers.
// ---------------------------------------------------------
init_registers:
    m5  = 0;
    m13 = 0;
    m6  = 1;
    m14 = 1;
    m7  = -1;
    m15 = -1;

    l0 = 0;
    l1 = 0;
    l2 = 0;
    l3 = 0;
    l4 = 0;
    l5 = 0;
    l6 = 0;
    l7 = 0;
    l8 = 0;
    l9 = 0;
    l10 = 0;
    l11 = 0;
    l12 = 0;
    l13 = 0;
    l14 = 0;
    l15 = 0;

    b0	= 0;
	b1	= 0;
	b2	= 0;
	b3	= 0;
	b4	= 0;
	b5	= 0;
	b6	= 0;
	b8	= 0;
	b9	= 0;
	b10	= 0;
	b11	= 0;
	b12	= 0;
	b13	= 0;
	rts (db);
	b14	= 0;
	b15	= 0;



