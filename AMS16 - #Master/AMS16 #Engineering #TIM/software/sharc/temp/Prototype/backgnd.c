// ------------------------------------------------------------------------
// This is the entry point and background task.
// ------------------------------------------------------------------------

#include    "backgnd.h"
#include    "timer.h"
#include    "sample.h"
#include    "stddef.h"
#include    "stdlib.h"
#include    "version.h"
#include    "vumeter.h"
#include    "phasemeter.h"
#include    "ssensor.h"
incasm("def21262.h");
#include "def2126x.h"
void    InitDAI();
void 	refresh(void) ;//pass mux_count

// Externals
extern  VUMeter     vumeter_info;
extern  PhaseMeter  phmeter_info;
extern  SSensor     ssensor_info;
extern  int shifter    (ushort ,ushort ,ushort ) ;//count,data1,data2
extern  SS_tallies (void) ;
//.global mux_sel;
// Results arrays.
ushort  vu_results[NUM_INPUTS];
ushort  pk_results[NUM_INPUTS];
ushort  phase_results[NUM_INPUTS];
ushort  ss_results[NUM_INPUTS];

ushort mux_sel={128};//display mux use for display select
ushort mux_count={7};//display mux counter use for index into results
ulong shift_data1[6];
ulong shift_data2[6];
ulong shift_sel;
ulong test={1};
ulong test2={1};
ulong pb_data_in;

 ushort cal=0;

extern unsigned long pb_ack[6];
unsigned long pb_mask[6];

extern long altera_data_out[20];
extern long altera_data_in[20];
extern long altera_data[20];

float L_gain[NUM_INPUTS];
float R_gain[NUM_INPUTS];
float output_gain[AES_INPUTS];
float voiceover_gain, dim_gain, mode;
float voiceover_active;
float pcm_mode;
float voiceover_mix;
int voiceover_ramping_type;
extern float volume[256];

//ulong	shifter_d0;
//	void shifter(unsigned short) ;

// ----------------------------------------------------
// This is the entry point for the program. 
// ----------------------------------------------------
void main()

{
    short k;
    int val=0;

    // --------------------------------------------------
    // Initialize processor modes 
    // --------------------------------------------------
    asm("bit set mode1 CBUFEN|NESTM;");   // Enable interrupt nesting.
 /////////////increase core speed by incresing PLLM and enable clockout
    asm("ustat1=dm(PMCTL);");
  	asm("bit set ustat1 CLKOUTEN|PLLM16|PLLBP;");
  	asm("bit clr ustat1 PLLM8|PLLM4|PLLM2;");
    asm("dm(PMCTL)=ustat1;");
   asm("r0=0xffffff;lcntr=r0,do pllwait until lce; pllwait:nop;");
  	asm("ustat1=dm(PMCTL);");
  	asm("bit clr ustat1 PLLBP;");
    asm("dm(PMCTL)=ustat1;");
 ////////////////
    asm("bit set FLAGS FLG10O|FLG11O|FLG12O|FLG15O;");//flags 10,11,12,15 are outputs
 //FLG13O|FLG14O|
    // ----------------------------
    // Initialize modules
    // ----------------------------
   
      asm("bit clr FLAGS FLG15;");//disable sport fsynch until sportsenabled
    	
    
   InitDAI();
   TimerInit();
   SampleInit();

   // SSensorEdit(&ssensor_info,1,SSENSOR_THRESHOLD,20);
    //SSensorEdit(&ssensor_info,1,SSENSOR_DET_TIME,3);
    
        
 	asm("bit set FLAGS FLG15;");//enable sport fsynch 
    
    // -----------------------------
    // Background loop.
    // -----------------------------
    while(1)
    {
        // -------------------------------------
        // Do background processing of modules
        // -------------------------------------

        // Get results
        for(k=0;k < NUM_INPUTS;k++)
        {
            // VU/Peak 
            vu_results[k] =max (VUMeterGet(&vumeter_info,k,VUMETER_PARM_VU),6);
            pk_results[k] =max (VUMeterGet(&vumeter_info,k,VUMETER_PARM_PPMPEAK),2);
		//	refresh();
			
         // Silence sensor
         //  ss_results[k] = SSensorGet(&ssensor_info,k,0);
         // Phase meter
         //   phase_results[k] = PhaseMeterGet(&phmeter_info,k);
        }
         // display mux counter       
     if (TimerExpired(GP_TIMER1)){
		
		SetTimer(GP_TIMER1,1);
	
		mux_count=mux_count-1;
		mux_sel>>=1;
		refresh() ;
			
		if (mux_count==0){		
			mux_sel=256;// select mask for display board 1:8
			mux_count=8;// index into mux results data for muxing	
					}
		}
                   
    }
}



/////    DISPLAY  REFRESH ROUTINE ////////////////
///// translate results data and refresh both displays
////  1:8 muxing 
void refresh() 
	{
extern	long rlm24_vu_data1	;
extern	long rlm24_vu_data2	;
extern	long rlm24_pk_data1	;
extern	long rlm24_pk_data2	;
extern ushort pbdata;
int pbdata_mask;

//translate VU and pk results data
//
/*	pbdata_mask=0;	//dim push button leds
	pb_mask[0]=	0;
	pb_mask[1]=	0;
	pb_mask[2]=	0;
	pb_mask[3]=	0;
	pb_mask[4]=	0;
	pb_mask[5]=	0;
		
	if (mux_count==0)
	{
		
	pb_mask[0]=	test2 | pb_ack[0];//don't flash if alarm acknowledged
	pb_mask[1]=	test2 | pb_ack[1];
	pb_mask[2]=	test2 | pb_ack[2];
	pb_mask[3]=	test2 | pb_ack[3];		
	pb_mask[4]=	test2 | pb_ack[4];
	pb_mask[5]=	test2 | pb_ack[5];
	}
 // test for NO Lock status.
 // and flash pr LEDs if no Lock.
 
*/
    	shifter(96,0,0);
	shifter(8,0,0);	//0 data for unused	bits
	shifter(8,mux_sel,mux_sel);	//select data

	asm("bit set FLAGS FLG10;	nop;nop;nop;nop;nop;nop;");//latch display data
	asm("bit clr FLAGS FLG10;");
//	asm("bit clr FLAGS FLG13;");	
//	asm("bit clr FLAGS FLG11;");//dis-enable hardware zero shift 

////////////////////////

		shifter(6,0,0);	//push button data
		shifter(16,
			*(&rlm24_vu_data2+vu_results[mux_count+8]-6+cal)|*(&rlm24_pk_data2+pk_results[mux_count+8]+cal),
			*(&rlm24_vu_data2+vu_results[mux_count+24+8]-6+cal)|*(&rlm24_pk_data2+pk_results[mux_count+24+8]+cal)
			);//top 16 leds in bar data
		shifter(26,
			*(&rlm24_vu_data1+vu_results[mux_count+8]-6+cal)|*(&rlm24_pk_data1+pk_results[mux_count+8]+cal),
			*(&rlm24_vu_data1+vu_results[mux_count+24+8]-6+cal)|*(&rlm24_pk_data1+pk_results[mux_count+24+8]+cal)
			);	//bottom 26 leds in bar data
	
/////////////////			
	shifter(6,0,0);	//push button data(12,11,10,9,0,0),(24,23,22,20,0,0),
	shifter(16,
		*(&rlm24_vu_data2+vu_results[mux_count]-6+cal)|*(&rlm24_pk_data2+pk_results[mux_count]+cal),
		*(&rlm24_vu_data2+vu_results[mux_count+24]-6+cal)|*(&rlm24_pk_data2+pk_results[mux_count+24]+cal)
		);	//top 16 leds in bar data
	shifter(26,
		*(&rlm24_vu_data1+vu_results[mux_count]-6+cal)|*(&rlm24_pk_data1+pk_results[mux_count]+cal),
		*(&rlm24_vu_data1+vu_results[mux_count+24]-6+cal)|*(&rlm24_pk_data1+pk_results[mux_count+24]+cal)
		);	//bottom 26 leds in bar data


//////////////////////
	
//	shifter(6,*(&pbdata+2)&pb_mask[2],*(&pbdata+5)&pb_mask[5]);	//push button data
//	shifter(16,
//		*(&rlm24_vu_data2+vu_results[mux_count+16]-6+cal)|*(&rlm24_pk_data2+pk_results[mux_count+16]+cal),
//		*(&rlm24_vu_data2+vu_results[mux_count+24+16]-6+cal)|*(&rlm24_pk_data2+pk_results[mux_count+24+16]+cal)
//		);	//top 16 leds in bar data
//	shifter(26,
//		*(&rlm24_vu_data1+vu_results[mux_count+16]-6+cal)|*(&rlm24_pk_data1+pk_results[mux_count+16]+cal),
//		*(&rlm24_vu_data1+vu_results[mux_count+24+16]-6+cal)|*(&rlm24_pk_data1+pk_results[mux_count+24+16]+cal)
//		);	//bottom 26 leds in bar data

	shifter(8,0,0);	//0 data for unused	bits
	shifter(8,mux_sel,mux_sel);	//select data

    asm("ustat4=imask;imask=0x3;nop;");
 //   asm("bit SET FLAGS FLG13;");
	asm("bit set FLAGS FLG10;	nop;nop;nop;nop;nop;nop;");//latch display data
	asm("bit clr FLAGS FLG10;nop;");
	asm("bit clr FLAGS FLG13;");



//	asm("bit set FLAGS FLG11;");//enable hardware zero shift 


//SS_tallies();
asm("	imask=ustat4;nop;");

	}



