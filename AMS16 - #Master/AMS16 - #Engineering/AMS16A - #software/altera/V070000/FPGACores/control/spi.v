//
//
//     simple SPI register interfaceinterface
//     CPOl = 1  
//     CPHA = 1
//      Description;  First bit recieved is the rw bit
//                              rw = 1 : atmel requests data from FPGA
//                              rw = 0 : atmel writes data to FPGA

module spi(
       //global
       input  wire       sclk,    // serial clock rising edge
       input  wire       sdin,    // serial input data mosi
       input  wire       cs,      // chip select
       input  wire       gs2962_sdout,  // serial data from gs2962 to micro
       input  wire       gs2970_sdout,  // serial data from gs2970 to micro    
       
       input  wire       reset_n, // active low reset
       input wire [7:0]  dolby_stat,
       input wire [31:0] audioFormat,
        input wire [15:0] audio_present_sd,
       output reg        sdout,   // serial data output to micro 
       
       output reg        gs2962_cs,  
       output reg        gs2970_cs, 
       output reg        gs2962_sdin,
       output reg        gs2970_sdin,   //
       output reg        gs2962_sclk,      
       output reg        gs2970_sclk,

       output reg        led11,
       output reg        led10,   
       output reg        led9,     
       output reg        led8,
       output reg        led7,
       output reg        led6,
       output reg        led5,   
       output reg        led4,     
       output reg        led3,
       output reg        led2,
       output reg        led1,
       output reg        led0,
       
       output reg        SERIALIZER_STANDBY     ,    
       output reg        SERIALIZER_TIM_861     , 
       output reg        SERIALIZER_20BIT_10BIT , 
       output reg        SERIALIZER_DETECT_TRS  , 
       output reg        SERIALIZER_DVB_ASI     , 
       output reg        SERIALIZER_SEL0        , 
       output reg        SERIALIZER_SEL1        , 
       output reg        SERIALIZER_SDO_EN      , 
       output reg        SERIALIZER_ANC_BLANK   , 
       output reg        SERIALIZER_IOPROC      ,
       output reg        SERIALIZER_RESET_N     ,

       output reg        SERIALIZER_PHASE1      ,
       output reg        SERIALIZER_PHASE2      ,
                                         
       output reg        RECEIVER_SDO_EN        ,   
       output reg        RECEIVER_AUDIO_EN      ,  
       output reg        RECEIVER_STANDBY       , 
       output reg        RECEIVER_IPROC_EN      ,  
       output reg        RECEIVER_20BIT_10BIT   , 
       output reg        RECEIVER_TIM_861       , 
       output reg        RECEIVER_SW_EN     , 
       output reg        RECEIVER_DVB_ASI       ,
       
       output reg        RECEIVER_RESET_N       ,

       output reg        CS8416_SEL2            ,

       output reg        loopback               ,
       output reg        powerMeter             ,
       output reg        detSel1                ,
       output reg        detSel2                ,
       
       
       output reg [7:0]  audio_aes, 
       output reg [7:0]  audio_sdi,
       output reg [7:0]  audio_dolby,
       output reg [7:0]  dialnorm_dolby,
       output reg [7:0]  sel_dolby,
       output reg [7:0] dts_upmix,
       output reg [7:0] control_status,
        
       output reg [7:0]  AESvolume,


       output reg [31:0]  i2s_select,
       
//      output reg [7:0]    line_std_xlnx,
       output reg        sd_hd,
       output reg        hd_lock,
       output reg        lock59,
        output reg          lock50,
        output reg          lock_3g,
        output reg        lock_3GB, //Adam Add.  Sets flag to disable audio and video when 3GB signal is detected.  High when 3GB is detected.
        output reg          sdi_source_select,
        output reg [7:0]    video_xlnx_hdemb,
        input wire [7:0]    audio_present,
        
        
        output reg          aes_out_sel
       
       );
   
   
   // registers general
   reg [7:0]      deviceID;    //R  00
   reg [7:0]      versionID;   //R  01 
   reg [7:0]      scratch1;    //RW 02
   reg [7:0]      scratch2;    //RW 03

   reg [7:0]      MODE;        //RW 0d
   reg [7:0]      led_l;       //RW 0f
   reg [7:0]      led_h;       //RW 0e
   
   reg [7:0]      gennum1;     //RW 11
   reg [7:0]      RECEIVER1;   //RW 12
   reg [7:0]      SERIALIZER1; //RW 13
   reg [7:0]      SERIALIZER2; //RW 14
   reg [7:0]      audio1;      //RW 15
   reg [7:0]      RECEIVER2;   //RW 16
   //reg [7:0]    audio_aes;   //RW 17
   //reg [7:0]    audio_sdi;   //RW 18
   //reg [7:0]    dolby_stat;  //RW 19

   // registers video control
   reg [7:0]      video1;     //RW 10
   reg [7:0]      video2; // line standard info for xilinx embed core
    
   // registers status and error
   reg [7:0]      status1;   //RW
   reg [7:0]      test1;      //RW
          
   
   reg [7:0]      shift_in;  //Data from micro
   reg [7:0]      shift_out; //Data to micro
   reg [3:0]      cnt;       // count 8 bits
   reg        rw;        // read 1   write 0
   reg        da;        // data 1   address 0         
   reg [6:0]      address;   // address
   reg        ack;       // ack anck error         
   reg            fpga_sdout;
   
    
    
   assign     sd_hd  = video1[0]; // 15
   assign         lock59 = video1[1]; // 15
   assign         hd_lock = video1[2];// 15
    assign    lock50 = video1[3];
    assign    lock_3g = video1[4];
    assign    sdi_source_select = video1[6];
    assign     lock_3GB = video1[7];  //Adam Add.   3GB detect flag.  High when 3GB is detected.
    
    assign      aes_out_sel = audio_aes[0];
   
   assign     gs2970_sclk = sclk;
   assign     gs2962_sclk = sclk;
   
   assign     led0 = led_l[0];
   assign     led1 = led_l[1];
   assign     led2 = led_l[2];
   assign     led3 = led_l[3];    
   assign     led4 = led_l[4];
   assign     led5 = led_l[5];
   assign     led6 = led_l[6];
   assign     led7 = led_l[7];
   assign     led8 = led_h[0];    
   assign     led9 = led_h[1];
   assign     led10 = led_h[2];
//   assign       led11 = led_h[3];
   
 
   assign SERIALIZER_STANDBY     = SERIALIZER1[0]; // rw 13
   assign SERIALIZER_TIM_861     = SERIALIZER1[1]; 
   assign SERIALIZER_20BIT_10BIT = SERIALIZER1[2]; 
   assign SERIALIZER_DETECT_TRS  = SERIALIZER1[3]; 
   assign SERIALIZER_DVB_ASI     = SERIALIZER1[4]; 
   assign SERIALIZER_SEL0        = SERIALIZER1[5]; 
   assign SERIALIZER_SEL1        = SERIALIZER1[6]; 
   assign SERIALIZER_SDO_EN      = SERIALIZER1[7];
 
   assign SERIALIZER_ANC_BLANK   = SERIALIZER2[0]; 
   assign SERIALIZER_IOPROC      = SERIALIZER2[1];
   assign SERIALIZER_PHASE1      = SERIALIZER2[2];
   assign SERIALIZER_PHASE2      = SERIALIZER2[3];
   assign SERIALIZER_RESET_N     = SERIALIZER2[4];


   assign RECEIVER_SDO_EN    = RECEIVER1[0];   
   assign RECEIVER_AUDIO_EN  = RECEIVER1[1];  
   assign RECEIVER_STANDBY   = RECEIVER1[2]; 
   assign RECEIVER_IPROC_EN  = RECEIVER1[3];  
   assign RECEIVER_20BIT_10BIT   = RECEIVER1[4]; 
   assign RECEIVER_TIM_861   = RECEIVER1[5]; 
   assign RECEIVER_SW_EN     = RECEIVER1[6]; 
   assign RECEIVER_DVB_ASI   = RECEIVER1[7];


   assign RECEIVER_RESET_N   = RECEIVER2[4]; 
  
 
   assign CS8416_SEL2        = audio1[1]; //rw 15
   assign loopback               = MODE[0];   //rw 0d
   assign bypass_dsp             = MODE[1];   //rw 0d
   assign powerMeter             = MODE[2];   //rw 0d
  
   assign detSel1                = MODE[4];   //rw 0d
   assign detSel2                = MODE[5];   //rw 0d


   assign sdout = ((gennum1[0] & gs2970_sdout) | (gennum1[1] & gs2962_sdout) |( cs & fpga_sdout) );
   assign gs2970_sdin = (~gs2970_cs & sdin);
    assign gs2962_sdin = (gennum1[1] & sdin);
   assign gs2970_cs   = ~(gennum1[0] & ~cs);
   assign gs2962_cs   = ~(gennum1[1] & ~cs);
      
   
   always @(posedge sclk or negedge reset_n) begin  // all logic scynchronized to clk
      if (reset_n == 0) begin                      // except or reset_n
     //reset state
     deviceID  <= 8'h01;
     versionID <= 8'h00;
     scratch1  <= 8'h00;
     scratch2  <= 8'hFF;

     video1    <= 8'h00;
     video2    <= 8'h00;
     gennum1   <= 8'h00;
     status1   <= 8'h00;
     control_status <= 8'h00;
     
     test1     <= 8'b10101100;

     rw        <= 1'b0;
     da        <= 1'b0;
     address   <= 7'h00;
         ack       <= 1'b0;

     cnt       <= 4'h0;
     
     //gs296There is no movement on ant pin at any time.ancellary data is passed2_cs <= 1'b1;
     //gs2970_cs <= 1'b1;
//   led_l[11]     <= 1'b1; // light off
     //led_l[10]     <= 1'b0; // light on
     //led_l[9]      <= 1'b1; // light off
     //led_l[8]      <= 1'b0; // light on    
     led_l[7]      <= 1'b1; // ligh  
     led_l[6]      <= 1'b0; // light on
     led_l[5]      <= 1'b1; // light off
     led_l[4]      <= 1'b0; // light on  
     led_l[3]      <= 1'b1; // light off     
     led_l[2]      <= 1'b0; // light on  
     led_l[1]      <= 1'b1; // light off
     led_l[0]      <= 1'b0; // light on  

         SERIALIZER1[0] <= 1'b0;   
         SERIALIZER1[1] <= 1'b0; // extract tmming from signal
         SERIALIZER1[2] <= 1'b1; // 20 bit mode 
         SERIALIZER1[3] <= 1'b1; // extract tmming from signal
         SERIALIZER1[4] <= 1'b0; // DVB_ASI mode not use  // bufif0   tri1(CS8416_OUT1, CS8416_OUT2, CS8416_SEL2);

         SERIALIZER1[5] <= 1'b0;      
         SERIALIZER1[6] <= 1'b1;// input to the FPGA from the micro 
         SERIALIZER1[7] <= 1'b1; // output enabled  
     //  
         SERIALIZER2[0] <= 1'b1; // not functioning. 
         SERIALIZER2[1] <= 1'b1; // not functioning.
         SERIALIZER2[2] <= 1'b0; //  
         SERIALIZER2[3] <= 1'b0; //      
         SERIALIZER2[4] <= 1'b0; // serializer reset.    
  
     
         RECEIVER1[0]   <= 1'b0; // output disabled
         RECEIVER1[1]   <= 1'b1; // audio enabled
         RECEIVER1[2]   <= 1'b0;
         RECEIVER1[3]   <= 1'b1; // audio and video processing enabled
         RECEIVER1[4]   <= 1'b1;
         RECEIVER1[5]   <= 1'b0;
         RECEIVER1[6]   <= 1'b0; // switch line locking turned off
         RECEIVER1[7]   <= 1'b0;

         RECEIVER2[0]   <= 1'b0; //
         RECEIVER2[1]   <= 1'b0; // 
         RECEIVER2[2]   <= 1'b0;
         RECEIVER2[3]   <= 1'b0; // 
         RECEIVER2[4]   <= 1'b0; // reset
         RECEIVER2[5]   <= 1'b0;
         RECEIVER2[6]   <= 1'b0; // 
         RECEIVER2[7]   <= 1'b0;


     
         audio1[1]        <= 1'b1;
     audio_aes[7:0]   <= 8'h00;
     audio_sdi[7:0]   <= 8'h00;
     audio_dolby[7:0] <= 8'h00;
     sel_dolby[7:0]   <= 8'h03;
     dialnorm_dolby[7:0] <= 8'h07;
     
         MODE[7:0]        <= 8'h00;
     
     i2s_select[31:0]  <= 8'h00000000;

     AESvolume[7:0]    <= 8'h18;
     
     
      end else begin
     // out of reset ( mission mode)
     test1 <= 8'hff;
     if (cs == 1'b1) begin
        //cnt[3:0] <= cnt[3:0] +1 ;
        //gs2970_cs <= 1'b1;
        //gs2962_cs <= 1'b1;        
        if (cnt[3:0] == 4'b0000) begin
           rw <= sdin;
           cnt[3:0] <= cnt [3:0] + 1;   
        end else 
        if (cnt[3:0] == 4'b0111) begin
           address[6:0]   <= {shift_in[5:0],sdin};
           cnt[3:0] <= cnt [3:0] + 1;
           if (rw == 1'b1) begin  // read
          case ( {shift_in[5:0],sdin} )
            7'h00: shift_out[7:0] <= deviceID[7:0];
            7'h01: shift_out[7:0] <= versionID[7:0];
            7'h02: shift_out[7:0] <= scratch1[7:0];
            7'h03: shift_out[7:0] <= scratch2[7:0];
            7'h05: shift_out[7:0] <= audio_present[7:0];
             7'h07: shift_out[7:0] <= audio_present_sd[7:0];
             7'h08: shift_out[7:0] <= audio_present_sd[15:8];
            7'h0d: shift_out[7:0] <= MODE[7:0];
            7'h0e: shift_out[7:0] <= led_h[7:0];               
            7'h0f: shift_out[7:0] <= led_l[7:0];
            7'h10: shift_out[7:0] <= video1[7:0];
            
            7'h11: shift_out[7:0] <= gennum1[7:0];
            7'h12: shift_out[7:0] <= RECEIVER1[7:0];
            7'h13: shift_out[7:0] <= SERIALIZER1[7:0];
            7'h14: shift_out[7:0] <= SERIALIZER2[7:0];
            7'h15: shift_out[7:0] <= audio1[7:0];
            7'h16: shift_out[7:0] <= RECEIVER2[7:0];
            7'h17: shift_out[7:0] <= audio_aes[7:0];
            7'h18: shift_out[7:0] <= audio_sdi[7:0];
            7'h19: shift_out[7:0] <= audio_dolby[7:0];
            7'h20: shift_out[7:0] <= dolby_stat[7:0];
            7'h21: shift_out[7:0] <= dialnorm_dolby[7:0];
            7'h22: shift_out[7:0] <= sel_dolby[7:0];
            //7'h23: shift_out[7:0] <= i2s_select[7:0];
            7'h30: shift_out[7:0] <= audioFormat[7:0];
            7'h31: shift_out[7:0] <= audioFormat[15:8];
            7'h32: shift_out[7:0] <= audioFormat[23:16];
            7'h33: shift_out[7:0] <= audioFormat[31:24];            
            7'h34: shift_out[7:0] <= i2s_select[7:0];
            7'h35: shift_out[7:0] <= i2s_select[15:8];
            7'h36: shift_out[7:0] <= i2s_select[23:16];
            7'h37: shift_out[7:0] <= i2s_select[31:24];         
            //7'h20: shift_out[7:0] <= status1[7:0];
            7'h40: shift_out[7:0] <= AESvolume[7:0];            
            
          endcase //
           end // if (rw == 1'b1)
        end else  // if (cnt[3:0] == 4'b0111)
          // bufif0   tri1(CS8416_OUT1, CS8416_OUT2, CS8416_SEL2);

        if (cnt[3:0] == 4'b1111) begin
           cnt[3:0] <= 4'b0000;
           if (rw == 1'b0) begin // write
             case (address)
            7'h02: scratch1[7:0]     <= {shift_in[6:0],sdin} ;
            7'h03: scratch2[7:0]     <= {shift_in[6:0],sdin} ;
            7'h04: video_xlnx_hdemb[7:0]     <= {shift_in[6:0],sdin} ;
             7'h06: dts_upmix[7:0]    <= {shift_in[6:0],sdin} ;
            7'h09: control_status[7:0]  <= {shift_in[6:0],sdin} ;
            7'h0d: MODE[7:0]         <= {shift_in[6:0],sdin} ;     
            7'h0e: led_h[7:0]        <= {shift_in[6:0],sdin} ;     
            7'h0f: led_l[7:0]        <= {shift_in[6:0],sdin} ;     
            7'h10: video1[7:0]       <= {shift_in[6:0],sdin} ;
            7'h11: gennum1[7:0]      <= {shift_in[6:0],sdin} ;
            7'h12: RECEIVER1[7:0]    <= {shift_in[6:0],sdin} ;
            7'h13: SERIALIZER1[7:0]  <= {shift_in[6:0],sdin} ;
            7'h14: SERIALIZER2[7:0]  <= {shift_in[6:0],sdin} ;
            7'h15: audio1[7:0]       <= {shift_in[6:0],sdin} ;
            7'h16: RECEIVER2[7:0]    <= {shift_in[6:0],sdin} ;
            7'h17: audio_aes[7:0]    <= {shift_in[6:0],sdin} ;
            7'h18: audio_sdi[7:0]    <= {shift_in[6:0],sdin} ;
            7'h19: audio_dolby[7:0]  <= {shift_in[6:0],sdin} ;
            7'h21: dialnorm_dolby[7:0] <= {shift_in[6:0],sdin} ;
            7'h22: sel_dolby[7:0]    <= {shift_in[6:0],sdin} ;
            //7'h23: i2s_select[7:0]   <= {shift_in[6:0],sdin} ;
            7'h34: i2s_select[7:0]   <= {shift_in[6:0],sdin} ;
            7'h35: i2s_select[15:8]  <= {shift_in[6:0],sdin} ;
            7'h36: i2s_select[23:16] <= {shift_in[6:0],sdin} ;
            7'h37: i2s_select[31:24] <= {shift_in[6:0],sdin} ;
            7'h40: AESvolume[7:0]    <= {shift_in[6:0],sdin} ;
            
              endcase // case(address)
           end // if (rw == 1'b0)
           else if (rw == 1'b1) begin
          fpga_sdout          <= shift_out[7];
           end
           
        end // if (cnt[3:0] == 4'b1111)
        
        
        else begin
           shift_in[0]    <= sdin;
           shift_in[7:1]  <= shift_in[6:0];
           fpga_sdout     <= shift_out[7];
           shift_out[7:1] <= shift_out[6:0];
           shift_out[0]   <= 1'b0;
           cnt[3:0] <= cnt[3:0] + 1;
        end // else: !if(rw == 1'b0)
        
     end // if (cs == 1'b1)
     else if (cs == 1'b0) begin
        cnt[3:0] <= 4'h0;
        //gs2970_cs <= ~gennum1[0];
        //gs2962_cs <= ~gennum1[1];
        if (gennum1[0] == 1'b1) begin
           //sdout <= gs2970_sdout;
           
               //gs2970_cs   <= cs  ;   
           //gs2970_sdin <= sdin;   
           //gs2970_sclk <= sclk; 
           
        end else if (gennum1[1] == 1'b1) begin
           //sdout <= gs2962_sdout;
           
               //gs2962_cs   <=  cs; 
               //gs2962_sdin <=  sdin;     
               //gs2962_sclk <=  sclk; 
          
        end 
     end // else: !if(cs)
      end // else: !if(reset_n == 0)
   end // always @ (posedge sclk or negedge reset_n)          
endmodule // spi

     

        
