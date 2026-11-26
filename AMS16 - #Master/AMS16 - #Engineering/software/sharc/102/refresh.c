void 	refresh(void) ;//pass mux_count
extern  shifter    (unsigned short ,unsigned short ,unsigned short ) ;//count,data1,data2
/////    DISPLAY  REFRESH ROUTINE ////////////////
///// translate results data and refresh both displays
////  1:8 muxing 
void refresh() 
	{
extern	long rlm24_vu_data1	;
extern	long rlm24_vu_data2	;
extern	long rlm24_pk_data1	;
extern	long rlm24_pk_data2	;
extern	long vu_results	;
extern	long pk_results	;
extern	long mux_count	;
extern	long test2	;
extern	long mux_sel	;
extern	unsigned short pbdata;
//int pbdata;

//translate VU and pk results data
//	pbdata=0;	
//	if (mux_count==0)
//	pbdata=test2;
///blank disply before changing			
	shifter(160,0,0);	//blank display 
	asm("bit set FLAGS FLG10;	nop;nop;nop;");
	asm("bit clr FLAGS FLG10;");
/////////////////			
	shifter(6,*(&pbdata+0),test2);	//push button data
	shifter(16,
		*(&rlm24_vu_data2+vu_results[mux_count]-6)|*(&rlm24_pk_data2+pk_results[mux_count]-2),
		*(&rlm24_vu_data2+vu_results[mux_count+24]-6)|*(&rlm24_pk_data2+pk_results[mux_count+24]-2)
		);	//top 16 leds in bar data
	shifter(26,
		*(&rlm24_vu_data1+vu_results[mux_count]-6)|*(&rlm24_pk_data1+pk_results[mux_count]-2),
		*(&rlm24_vu_data1+vu_results[mux_count+24]-6)|*(&rlm24_pk_data1+pk_results[mux_count+24]-2)
		);	//bottom 26 leds in bar data

////////////////////////

		shifter(6,*(&pbdata+1),test2);	//push button data
		shifter(16,
			*(&rlm24_vu_data2+vu_results[mux_count+8]-6)|*(&rlm24_pk_data2+pk_results[mux_count+8]-2),
			*(&rlm24_vu_data2+vu_results[mux_count+24+8]-6)|*(&rlm24_pk_data2+pk_results[mux_count+24+8]-2)
			);//top 16 leds in bar data
		shifter(26,
			*(&rlm24_vu_data1+vu_results[mux_count+8]-6)|*(&rlm24_pk_data1+pk_results[mux_count+8]-2),
			*(&rlm24_vu_data1+vu_results[mux_count+24+8]-6)|*(&rlm24_pk_data1+pk_results[mux_count+24+8]-2)
			);	//bottom 26 leds in bar data

//////////////////////
	
	shifter(6,*(&pbdata+2),test2);	//push button data
	shifter(16,
		*(&rlm24_vu_data2+vu_results[mux_count+16]-6)|*(&rlm24_pk_data2+pk_results[mux_count+16]-2),
		*(&rlm24_vu_data2+vu_results[mux_count+24+16]-6)|*(&rlm24_pk_data2+pk_results[mux_count+24+16]-2)
		);	//top 16 leds in bar data
	shifter(26,
		*(&rlm24_vu_data1+vu_results[mux_count+16]-6)|*(&rlm24_pk_data1+pk_results[mux_count+16]-2),
		*(&rlm24_vu_data1+vu_results[mux_count+24+16]-6)|*(&rlm24_pk_data1+pk_results[mux_count+24+16]-2)
		);	//bottom 26 leds in bar data

	shifter(8,0,0);	//0 data for unused	bits
	shifter(8,mux_sel,mux_sel);	//select data
	
	asm("bit set FLAGS FLG10;	nop;nop;nop;nop;nop;nop;");
	asm("bit clr FLAGS FLG10;");	
	asm("nop;nop;nop;nop;nop;nop;bit clr FLAGS FLG11;");//enable display drivers
	}

