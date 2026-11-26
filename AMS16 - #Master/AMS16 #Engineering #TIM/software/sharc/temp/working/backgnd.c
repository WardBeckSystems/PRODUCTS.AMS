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

extern long altera_data_out[10];
extern long altera_data_in[10];
//extern long altera_data[10];

float output_gain = 1.0, output_gain_target;
float speaker_gain = 1.0, speaker_gain_target;
int audio_status, input_selected;
extern float volume[256];
int interrupt_flag = 1;

extern float RampAudioCalc(float current, float target, int type);
void refresh_data(void);

//ulong	shifter_d0;
//	void shifter(unsigned short) ;

// ----------------------------------------------------
// This is the entry point for the program. 
// ----------------------------------------------------
void main()

{
    short k;
    int val=0;
	int i=0;
	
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

        for (i=0; i<10; i++){
		
			altera_data_out[i] = altera_data_in[i];
		}

    	if (interrupt_flag == 1){
    		interrupt_flag = 0;
    		refresh_data();
    		}
   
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
     if (TimerExpired(GP_TIMER1))
		{
		
			SetTimer(GP_TIMER1,1);
	
			mux_count=mux_count-1;
			mux_sel>>=1;
//	/*		

long swap1;
long swap2;
swap1=vu_results[10];
swap2=vu_results[12];
vu_results[10]=swap2;
vu_results[12]=swap1;
 
 swap1=vu_results[11];
 swap2=vu_results[13];
 vu_results[11]=swap2;
 vu_results[13]=swap1;
 
 swap1=pk_results[10];
swap2=pk_results[12];
pk_results[10]=swap2;
pk_results[12]=swap1;
 
 swap1=pk_results[11];
 swap2=pk_results[13];
 pk_results[11]=swap2;
 vu_results[13]=swap1;
	//	*/	
			refresh() ;
			
			if (mux_count==0){		
						mux_sel=256;// select mask for display board 1:8
						mux_count=8;// index into mux results data for muxing	
							}
		}
                   
    }//while(1)
}//main



/////    DISPLAY  REFRESH ROUTINE ////////////////
///// translate results data and refresh both displays
////  1:8 muxing 
void refresh(void) 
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

/*****************************************************/
void refresh_data(void)
{
	int i=0,j;
	int temp = 0;
	//float temp_float;

  	
	if (altera_data_in[0] == 0x56323031){
		interrupt_flag = 0;
		
		audio_status    = ((altera_data_in[1] & 0xFF000000) >> 24);
		
		speaker_gain_target = volume[((altera_data_in[1] & 0x00FF0000) >> 16)];
		speaker_gain = RampAudioCalc(speaker_gain, speaker_gain_target, 0);
		
		output_gain_target = volume[((altera_data_in[1] & 0x0000FF00) >> 8)];
		output_gain = RampAudioCalc(output_gain, output_gain_target, 0);
		
		input_selected	 = ((altera_data_in[1] & 0x000000FF) >> 0);
						
		}
		
}



