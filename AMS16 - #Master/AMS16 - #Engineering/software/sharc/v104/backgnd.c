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
ushort get_phase_data(void);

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
ushort  phase_results[NUM_INPUTS/2];
ushort  ss_results[NUM_INPUTS];
ushort phase_shift_data;//shifting data
ushort ushort_temp;

ushort mux_sel={128};//display mux use for display select
ushort mux_count={7};//display mux counter use for index into results
ulong shift_data1[6];
ulong shift_data2[6];
ulong shift_sel;
ulong test={1};
ulong test2={1};
ulong pb_data_in;



ushort cal=0;
ulong monitor=0;
ulong pb1_4=0;
ulong pb5_8=0;
ulong pb_dim=1;
//ulong pbmask1[8]={4,8,16,32,0,0,0,0};//used for pb tally look up
//ulong pbmask2[8]={0,0,0,0,4,8,16,32};//used for pb tally look up
extern unsigned long pb_ack[6];
unsigned long pb_mask[6];
unsigned long phase_data;//shifting data

extern long altera_data_out[10];
extern long altera_data_in[10];
extern int multi_mask;


float output_gain = 1.0, output_gain_target;
float speaker_gain = 1.0, speaker_gain_target;
int audio_status,  channel_monitor, summing_mode, multi_mode;//input_selected,
int interrupt_flag = 1, input_count = 0;
int number_of_inputs_selected = 0;

extern float volume[256];
extern float RampAudioCalc(float current, float target, int type);
void refresh_data(void);



// ----------------------------------------------------
// This is the entry point for the program. 
// ----------------------------------------------------
void main()

{
    short k;

    int val=0, temp, temp_number_of_inputs_selected, temp_input_count;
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
       cal=altera_data_in[2]&0x1f;
    	// -------------------------------------
        // Do background processing of modules
        // -------------------------------------

        for (i=0; i<8; i++){
			altera_data_out[i] = altera_data_in[i];
			}
		int temp;
		temp=(altera_data_in[4]&0x00040000)<<3;
		altera_data_out[9] = ((altera_data_in[3]&0xffdf0000)|temp)|(altera_data_in[4]&0x0000ffff);
    
   
        // Get results
        i=0;
        for(k=0;k < NUM_INPUTS;k++){
            // VU/Peak 
            vu_results[k] =max ( min((VUMeterGet(&vumeter_info,k,VUMETER_PARM_VU)+cal),255),6 );
            pk_results[k] =max ( min((VUMeterGet(&vumeter_info,k,VUMETER_PARM_PPMPEAK)+cal),255),2);
			
			
         	// Silence sensor
         	//  ss_results[k] = SSensorGet(&ssensor_info,k,0);
         	// Phase meter
         	if ((k & 1)==0){
         	   phase_results[i] = PhaseMeterGet(&phmeter_info,k);
         	   i=i+1;
         	   }
        	}
         	
		if (interrupt_flag == 1){
			refresh_data();
    		}
    		
        // display mux counter       
     	if (TimerExpired(GP_TIMER1)){
		
			SetTimer(GP_TIMER1,1);
	
			mux_count=mux_count-1;
			mux_sel>>=1;
				
			//	swap results to match  LED board routing	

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
			pk_results[13]=swap1;

 
			//get monitor source number
			//input_selected = (altera_data_in[1]&0xff);
			//monitor=(((altera_data_in[1]&0xf)-1)*2);
			//monitor = (altera_data_in[1]&0xff);
			channel_monitor=((altera_data_in[2] & 0x0000FF00) >> 8) ;
			multi_mode=((altera_data_in[2] & 0xFF000000) >> 24);
			summing_mode=((altera_data_in[2] & 0x00FF0000) >> 16);
			
			
			pb1_4=0;
			pb5_8=0;
			
			if (mux_sel==128){
				if (pb_dim==0){
					pb_dim=4;
					
					if ((altera_data_in[3]&0x1)==1)
					pb1_4=pb1_4 +4;
					if ((altera_data_in[3]&0x2)==2)
					pb1_4=pb1_4 +8;
					if ((altera_data_in[3]&0x4)==4)
					pb1_4=pb1_4 +16;
					if ((altera_data_in[3]&0x8)==8)
					pb1_4=pb1_4 +32;
					
					if ((altera_data_in[3]&0x10)==16)
					pb5_8=pb5_8 +4;
					if ((altera_data_in[3]&0x20)==32)
					pb5_8=pb5_8 +8;
					if ((altera_data_in[3]&0x40)==64)
					pb5_8=pb5_8 +16;
					if ((altera_data_in[3]&0x80)==128)
					pb5_8=pb5_8 +32;
					
					}

				pb_dim=pb_dim-1;
			}
	 
    	
    	
		   // turn on error led when no embedded aes		
testlbl:					
		   if ((mux_count==0) && ((altera_data_in[6]&0x1)==0)){
				pb1_4=pb1_4 |2;//no lock 1
				}
testlbl2:						
		   if ((mux_count==2) && ((altera_data_in[6]&0x2)==0)){
				pb1_4=pb1_4 |2;//no lock 2
				}
		   
		   if ((mux_count==4) && ((altera_data_in[6]&0x4)==0)){
				pb1_4=pb1_4 |2;//no lock 3
				}
		   
		   if ((mux_count==6) && ((altera_data_in[6]&0x8)==0)){
				pb1_4=pb1_4 |2;//no lock 4
				}
				
		   if ((mux_count==0) && ((altera_data_in[6]&16)==0)){
				pb5_8=pb5_8 |2;//no lock 5
				}
		
		   if ((mux_count==4) && ((altera_data_in[6]&32)==0)){
				pb5_8=pb5_8 |2;//no lock 6
				}
		
		   if ((mux_count==2) && ((altera_data_in[6]&64)==0)){
				pb5_8=pb5_8 |2;//no lock 7
				}
		
		   if ((mux_count==6) && ((altera_data_in[6]&128)==0)){
				pb5_8=pb5_8 |2;//no lock 8
				}
				
		   // turn on dolby led when detected		
		   if ((mux_count==0) && ((altera_data_in[6]&0x1)==1) && ((altera_data_in[8]&0x1)==1)){
				pb1_4=pb1_4 |1;//dd 1
				}
						
		   if ((mux_count==2) && ((altera_data_in[6]&0x2)==2) && ((altera_data_in[8]&0x2)==2)){
				pb1_4=pb1_4 |1;//dd 2
				}
			
		   if ((mux_count==4) && ((altera_data_in[6]&0x4)==4) && ((altera_data_in[8]&0x4)==4)){
				pb1_4=pb1_4 |1;//dd 3
				}
		
		   if ((mux_count==6) && ((altera_data_in[6]&0x8)==8) && ((altera_data_in[8]&0x8)==8)){
				pb1_4=pb1_4 |1;//dd 4
				}
			
		   if ((mux_count==0) && ((altera_data_in[6]&16)==16) && ((altera_data_in[8]&16)==16)){
				pb5_8=pb5_8 |1;//dd 5
				}
		
		   if ((mux_count==4) && ((altera_data_in[6]&32)==32) && ((altera_data_in[8]&32)==32)){
				pb5_8=pb5_8 |1;//dd 6
				}
		
		   if ((mux_count==2) && ((altera_data_in[6]&64)==64) && ((altera_data_in[8]&64)==64)){
				pb5_8=pb5_8 |1;//dd 7
				}
	
		   if ((mux_count==6) && ((altera_data_in[6]&128)==128) && ((altera_data_in[8]&128)==128)){
				pb5_8=pb5_8 |1;//dd 8
				}	
							
	///////////////////////////////////////////
	
		
		   refresh() ;//refresh led display
			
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
	asm("bit clr FLAGS FLG10;");
    shifter(120,0,0);
    	
	shifter(8,0,0);	//0 data for unused	bits
	shifter(8,mux_sel,0);	//select data

	asm("bit set FLAGS FLG10;	nop;nop;nop;nop;nop;nop;");//latch display data

	asm("nop;nop;nop;nop;nop;nop;nop;nop;nop;nop;nop;nop;");
	asm("bit clr FLAGS FLG10;");
//	asm("bit clr FLAGS FLG13;");	
//	asm("bit clr FLAGS FLG11;");//dis-enable hardware zero shift 

////////////////////////


	ushort_temp = get_phase_data();//update shifting data	
//	ushort_temp = ushort_temp ^ 0xFFFF;
	
if (mux_sel==1)	
//shifter(16,phase_shift_data,0);	//phase meter
shifter(16, ushort_temp, 0); //phase meter
else
shifter(16,0,0);	//phase meter
	
	shifter(6,pb5_8,0);	//push button data
	shifter(16,
		*(&rlm24_vu_data2+vu_results[mux_count+8]-6)|*(&rlm24_pk_data2+pk_results[mux_count+8]),
		0	);//top 16 leds in bar data
	shifter(26,
		*(&rlm24_vu_data1+vu_results[mux_count+8]-6)|*(&rlm24_pk_data1+pk_results[mux_count+8]),
		0);	//bottom 26 leds in bar data
	
/////////////////			
	shifter(6,pb1_4,0);	//push button data(12,11,10,9,0,0),(24,23,22,20,0,0),
	shifter(16,
		*(&rlm24_vu_data2+vu_results[mux_count]-6)|*(&rlm24_pk_data2+pk_results[mux_count]),
		0);	//top 16 leds in bar data
	shifter(26,
		*(&rlm24_vu_data1+vu_results[mux_count]-6)|*(&rlm24_pk_data1+pk_results[mux_count]),
		0);	//bottom 26 leds in bar data

	shifter(8,0,0);	//0 data for unused	bits
	shifter(8,mux_sel,0);	//select data

//  asm("ustat4=imask;imask=0x3;nop;");
//  asm("bit SET FLAGS FLG13;");
	asm("bit set FLAGS FLG10;	nop;nop;nop;nop;nop;nop;");//latch display data
	asm("nop;nop;nop;nop;nop;nop;nop;nop;nop;nop;nop;nop;");
	asm("bit clr FLAGS FLG10;nop;");
	asm("bit clr FLAGS FLG13;");

//	asm("bit set FLAGS FLG11;");//enable hardware zero shift 


//SS_tallies();
//asm("	imask=ustat4;nop;");

}

/*****************************************************/
void refresh_data(void)
{

		interrupt_flag = 0;
			
		speaker_gain_target = volume[((altera_data_in[1] & 0x00FF0000) >> 16)];
		speaker_gain = RampAudioCalc(speaker_gain, speaker_gain_target, 1);
		
		output_gain_target = volume[((altera_data_in[1] & 0x0000FF00) >> 8)];
		output_gain = RampAudioCalc(output_gain, output_gain_target, 1);
		
		
}
//*************************************************************
int phase_result_select;
ushort get_phase_data(void)
{

			
			
		if (summing_mode == 1)
			phase_result_select=phase_results[8];	//sum phase summing mode
		
		//else if ((altera_data_in[3]&0xff)==0x7)  //is it multi mode?
		else if (((altera_data_in[3]&0xff)==(multi_mask)) && ((altera_data_in[4]&0x00020000)!=0)) //is it multi mode?
    		//phase_result_select=phase_results[0];//force to l/r for mix down
		 	phase_result_select=phase_results[7];//force to l/r for mix down
		 
   		else
   		//	phase_result_select=phase_results[input_count];		
		{			
		if ((altera_data_in[3]&0xff)==0x1)
			phase_result_select=phase_results[0];		
		if ((altera_data_in[3]&0xff)==0x2)
			phase_result_select=phase_results[1];	
		if ((altera_data_in[3]&0xff)==0x4)
			phase_result_select=phase_results[2];	
		if ((altera_data_in[3]&0xff)==0x8)
			phase_result_select=phase_results[3];	
		if ((altera_data_in[3]&0xff)==0x10)
			phase_result_select=phase_results[4];	
		if ((altera_data_in[3]&0xff)==0x20)
			phase_result_select=phase_results[5];	
		if ((altera_data_in[3]&0xff)==0x40)
			phase_result_select=phase_results[6];
		if ((altera_data_in[3]&0xff)==0x80)
			phase_result_select=phase_results[7];	
		
		}
		
	
	if (phase_result_select<17)
		phase_shift_data=0x7fff;
	else if (phase_result_select<34)
		phase_shift_data=0x3fff;
	else if (phase_result_select<51)
		phase_shift_data=0x1fff;
	else if (phase_result_select<68)
		phase_shift_data=0xfff;
	else if (phase_result_select<85)
		phase_shift_data=0x7ff;
	else if (phase_result_select<102)
		phase_shift_data=0x3ff;
	else if (phase_result_select<119)
		phase_shift_data=0x1ff;
	else if (phase_result_select<136)
		phase_shift_data=0xff;
	else if (phase_result_select<153)
		phase_shift_data=0x7f;
	else if (phase_result_select<170)
		phase_shift_data=0x3f;
		
	else if (phase_result_select<187)
		phase_shift_data=0x1f;
	else if (phase_result_select<204)
		phase_shift_data=0xf;
	else if (phase_result_select<221)
		phase_shift_data=0x7;
	else if (phase_result_select<238)
		phase_shift_data=0x3;
	else  
		phase_shift_data=0x1;
	

	return phase_shift_data;
}

