G04*
G04  File:            AMS8E-9ISS3.BST, Mon Nov 09 10:23:29 2009*
G04  Source:          P-CAD 2002 PCB, Version 17.01.22, (H:\AMS8\pcb\Ams8e-9\Ams8e-9iss3.pcb)*
G04  Format:          Gerber Format (RS-274-D), ASCII*
G04*
G04  Format Options:  Absolute Positioning*
G04                   Leading-Zero Suppression*
G04                   Scale Factor 1:1*
G04                   NO Circular Interpolation*
G04                   Inch Units*
G04                   Numeric Format: 4.4 (XXXX.XXXX)*
G04                   G54 NOT Used for Aperture Change*
G04                   Apertures Embedded*
G04*
G04  File Options:    Offset = (0.0mil,0.0mil)*
G04                   Drill Symbol Size = 80.0mil*
G04                   Mirror Image*
G04                   No Pad/Via Holes*
G04*
G04  File Contents:   Pads*
G04                   No Vias*
G04                   No Designators*
G04                   No Types*
G04                   No Values*
G04                   No Drill Symbols*
G04                   Board*
G04                   Bot Paste*
G04*
%INAMS8E-9ISS3.BST*%
%ICAS*%
%MOIN*%
G04*
G04  Aperture MACROs for general use --- invoked via D-code assignment *
G04*
G04  General MACRO for flashed round with rotation and/or offset hole *
%AMROTOFFROUND*
1,1,$1,0.0000,0.0000*
1,0,$2,$3,$4*%
G04*
G04  General MACRO for flashed oval (obround) with rotation and/or offset hole *
%AMROTOFFOVAL*
21,1,$1,$2,0.0000,0.0000,$3*
1,1,$4,$5,$6*
1,1,$4,0-$5,0-$6*
1,0,$7,$8,$9*%
G04*
G04  General MACRO for flashed oval (obround) with rotation and no hole *
%AMROTOVALNOHOLE*
21,1,$1,$2,0.0000,0.0000,$3*
1,1,$4,$5,$6*
1,1,$4,0-$5,0-$6*%
G04*
G04  General MACRO for flashed rectangle with rotation and/or offset hole *
%AMROTOFFRECT*
21,1,$1,$2,0.0000,0.0000,$3*
1,0,$4,$5,$6*%
G04*
G04  General MACRO for flashed rectangle with rotation and no hole *
%AMROTRECTNOHOLE*
21,1,$1,$2,0.0000,0.0000,$3*%
G04*
G04  General MACRO for flashed rounded-rectangle *
%AMROUNDRECT*
21,1,$1,$2-$4,0.0000,0.0000,$3*
21,1,$1-$4,$2,0.0000,0.0000,$3*
1,1,$4,$5,$6*
1,1,$4,$7,$8*
1,1,$4,0-$5,0-$6*
1,1,$4,0-$7,0-$8*
1,0,$9,$10,$11*%
G04*
G04  General MACRO for flashed rounded-rectangle with rotation and no hole *
%AMROUNDRECTNOHOLE*
21,1,$1,$2-$4,0.0000,0.0000,$3*
21,1,$1-$4,$2,0.0000,0.0000,$3*
1,1,$4,$5,$6*
1,1,$4,$7,$8*
1,1,$4,0-$5,0-$6*
1,1,$4,0-$7,0-$8*%
G04*
G04  General MACRO for flashed regular polygon *
%AMREGPOLY*
5,1,$1,0.0000,0.0000,$2,$3+$4*
1,0,$5,$6,$7*%
G04*
G04  General MACRO for flashed regular polygon with no hole *
%AMREGPOLYNOHOLE*
5,1,$1,0.0000,0.0000,$2,$3+$4*%
G04*
G04  General MACRO for target *
%AMTARGET*
6,0,0,$1,$2,$3,4,$4,$5,$6*%
G04*
G04  General MACRO for mounting hole *
%AMMTHOLE*
1,1,$1,0,0*
1,0,$2,0,0*
$1=$1-$2*
$1=$1/2*
21,1,$2+$1,$3,0,0,$4*
21,1,$3,$2+$1,0,0,$4*%
G04*
G04*
G04  D10 : "Ellipse X10.0mil Y10.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0100*
%ADD10C, 0.0100*%
G04  D11 : "Ellipse X1.0mil Y1.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0010*
%ADD11C, 0.0010*%
G04  D12 : "Ellipse X12.0mil Y12.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0120*
%ADD12C, 0.0120*%
G04  D13 : "Ellipse X14.0mil Y14.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0140*
%ADD13C, 0.0140*%
G04  D14 : "Ellipse X15.0mil Y15.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0150*
%ADD14C, 0.0150*%
G04  D15 : "Ellipse X2.0mil Y2.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0020*
%ADD15C, 0.0020*%
G04  D16 : "Ellipse X20.0mil Y20.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0200*
%ADD16C, 0.0200*%
G04  D17 : "Ellipse X24.0mil Y24.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0240*
%ADD17C, 0.0240*%
G04  D18 : "Ellipse X40.0mil Y40.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0400*
%ADD18C, 0.0400*%
G04  D19 : "Ellipse X5.0mil Y5.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0050*
%ADD19C, 0.0050*%
G04  D20 : "Ellipse X6.0mil Y6.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0060*
%ADD20C, 0.0060*%
G04  D21 : "Ellipse X7.0mil Y7.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0070*
%ADD21C, 0.0070*%
G04  D22 : "Ellipse X7.9mil Y7.9mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0079*
%ADD22C, 0.0079*%
G04  D23 : "Ellipse X8.0mil Y8.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Draw"*
G04  Disc: OuterDia=0.0080*
%ADD23C, 0.0080*%
G04  D24 : "Ellipse X104.0mil Y104.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.1040*
%ADD24C, 0.1040*%
G04  D25 : "Ellipse X279.0mil Y279.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.2790*
%ADD25C, 0.2790*%
G04  D26 : "Ellipse X50.0mil Y50.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0500*
%ADD26C, 0.0500*%
G04  D27 : "Ellipse X54.0mil Y54.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0540*
%ADD27C, 0.0540*%
G04  D28 : "Ellipse X60.0mil Y60.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0600*
%ADD28C, 0.0600*%
G04  D29 : "Ellipse X64.0mil Y64.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0640*
%ADD29C, 0.0640*%
G04  D30 : "Mounting Hole X100.0mil Y100.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Mounting Hole: Diameter=0.1000, Rotation=0.0, LineWidth=0.0050 *
%ADD30MTHOLE, 0.1000 X0.0800 X0.0050 X0.0*%
G04  D31 : "Mounting Hole X275.0mil Y275.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Mounting Hole: Diameter=0.2750, Rotation=0.0, LineWidth=0.0050 *
%ADD31MTHOLE, 0.2750 X0.2550 X0.0050 X0.0*%
G04  D32 : "Oval X50.0mil Y100.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Obround: DimX=0.0500, DimY=0.1000, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD32O, 0.0500 X0.1000*%
G04  D33 : "Oval X54.0mil Y104.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Obround: DimX=0.0540, DimY=0.1040, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD33O, 0.0540 X0.1040*%
G04  D34 : "Oval X70.0mil Y60.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Obround: DimX=0.0700, DimY=0.0600, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD34O, 0.0700 X0.0600*%
G04  D35 : "Oval X74.0mil Y64.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Obround: DimX=0.0740, DimY=0.0640, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD35O, 0.0740 X0.0640*%
G04  D36 : "Rounded Rectangle X26.0mil Y80.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0260, DimY=0.0800, CornerRad=0.0065, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD36ROUNDRECTNOHOLE, 0.0260 X0.0800 X0.0 X0.0130 X-0.0065 X-0.0335 X-0.0065 X0.0335*%
G04  D37 : "Rounded Rectangle X30.0mil Y84.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  RoundRct: DimX=0.0300, DimY=0.0840, CornerRad=0.0075, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD37ROUNDRECTNOHOLE, 0.0300 X0.0840 X0.0 X0.0150 X-0.0075 X-0.0345 X-0.0075 X0.0345*%
G04  D38 : "Rectangle X50.0mil Y100.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0500, DimY=0.1000, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD38R, 0.0500 X0.1000*%
G04  D39 : "Rectangle X54.0mil Y104.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0540, DimY=0.1040, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD39R, 0.0540 X0.1040*%
G04  D40 : "Rectangle X52.0mil Y40.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0520, DimY=0.0400, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD40R, 0.0520 X0.0400*%
G04  D41 : "Rectangle X40.0mil Y52.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0400, DimY=0.0520, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD41R, 0.0400 X0.0520*%
G04  D42 : "Rectangle X56.0mil Y44.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0560, DimY=0.0440, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD42R, 0.0560 X0.0440*%
G04  D43 : "Rectangle X44.0mil Y56.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Rectangular: DimX=0.0440, DimY=0.0560, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000 *
%ADD43R, 0.0440 X0.0560*%
G04  D44 : "Rectangle X60.0mil Y60.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Square: Side=0.0600, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000*
%ADD44R, 0.0600 X0.0600*%
G04  D45 : "Rectangle X64.0mil Y64.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Square: Side=0.0640, Rotation=0.0, OffsetX=0.0000, OffsetY=0.0000, HoleDia=0.0000*
%ADD45R, 0.0640 X0.0640*%
G04  D46 : "Ellipse X30.0mil Y30.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0300*
%ADD46C, 0.0300*%
G04  D47 : "Ellipse X34.0mil Y34.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0340*
%ADD47C, 0.0340*%
G04  D48 : "Ellipse X40.0mil Y40.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0400*
%ADD48C, 0.0400*%
G04  D49 : "Ellipse X44.0mil Y44.0mil H0.0mil 0.0deg (0.0mil,0.0mil) Flash"*
G04  Disc: OuterDia=0.0440*
%ADD49C, 0.0440*%
G04*
%FSLAX44Y44*%
%SFA1B1*%
%OFA0.0000B0.0000*%
G04*
G70*
G90*
G01*
D2*
%LNBoard*%
D10*
X138666Y61350*
X137166D1*
X92816Y60950D2*
Y61000D1*
Y61250*
X185316Y40750D2*
Y60750D1*
X92816Y40750D2*
Y60750D1*
Y40750D2*
Y60750D1*
X139066Y60950D2*
X138666Y61350D1*
X139066Y60950D2*
Y61000D1*
Y61250*
Y60950D2*
X138766D1*
D2*
D21*
X136656Y61448*
X136679Y61492D1*
X136745Y61514*
X136811*
X136878Y61492*
X136900Y61448*
X136878Y61404*
X136834Y61382*
X136723Y61359*
X136679Y61337*
X136656Y61293*
Y61271*
X136679Y61227*
X136745Y61204*
X136811*
X136878Y61227*
X136900Y61271*
X136258Y61448D2*
X136302Y61492D1*
X136347Y61514*
X136413*
X136457Y61492*
X136502Y61448*
X136524Y61382*
Y61337*
X136502Y61271*
X136457Y61227*
X136413Y61204*
X136347*
X136302Y61227*
X136258Y61271*
X136015Y61514D2*
X136059Y61492D1*
X136103Y61448*
X136125Y61382*
Y61337*
X136103Y61271*
X136059Y61227*
X136015Y61204*
X135948*
X135904Y61227*
X135860Y61271*
X135837Y61337*
Y61382*
X135860Y61448*
X135904Y61492*
X135948Y61514*
X136015*
X135683D2*
Y61204D1*
Y61382D2*
X135660Y61448D1*
X135616Y61492*
X135572Y61514*
X135505*
X135417Y61382D2*
X135151D1*
Y61426*
X135173Y61470*
X135196Y61492*
X135240Y61514*
X135306*
X135350Y61492*
X135395Y61448*
X135417Y61382*
Y61337*
X135395Y61271*
X135350Y61227*
X135306Y61204*
X135240*
X135196Y61227*
X135151Y61271*
D2*
D10*
X139066Y40750*
Y60750D1*
Y40750D2*
Y60750D1*
X185316Y40750D2*
X139066D1*
X92816*
X139066D2*
X92816D1*
X185316Y60750D2*
X139066D1*
X92816*
X139066D2*
X92816D1*
%LNBot Paste*%
D2*
D40*
X183266Y53050D3*
Y52300D3*
X174266Y53050D3*
Y52300D3*
D41*
X164866Y49700D3*
X165616D3*
X164866Y52600D3*
X165616D3*
D40*
X132516Y53050D3*
Y52300D3*
D41*
X118616Y49700D3*
X119366D3*
X118616Y52600D3*
X119366D3*
D40*
X98516Y57800D3*
Y58550D3*
X183516Y45250D3*
Y44500D3*
X182816Y45450D3*
Y46200D3*
X183266Y51250D3*
Y50500D3*
X178966Y45850D3*
Y45100D3*
X173716Y45450D3*
Y46200D3*
X174466Y44750D3*
Y45500D3*
X174266Y51250D3*
Y50500D3*
X169816Y44800D3*
Y45550D3*
D41*
X164866Y46800D3*
X165616D3*
X164866Y43900D3*
X165616D3*
D26*
X141066Y60000D3*
D40*
X137266Y45250D3*
Y44500D3*
D26*
X138066Y41750D3*
D40*
X131916Y45450D3*
Y46200D3*
X132516Y51250D3*
Y50500D3*
X128216Y44750D3*
Y45500D3*
X123566Y44800D3*
Y45550D3*
X122816Y45450D3*
Y46200D3*
D41*
X118616Y46800D3*
X119366D3*
X118616Y43900D3*
X119366D3*
X117416Y56700D3*
X116666D3*
D40*
X98506Y50980D3*
Y51730D3*
D26*
X94816Y60000D3*
D40*
X126316Y49350D3*
Y48600D3*
X178766Y53050D3*
Y52300D3*
X169916Y53050D3*
Y52300D3*
X144766Y57800D3*
Y58550D3*
X137016Y53050D3*
Y52300D3*
X128016Y53050D3*
Y52300D3*
X123666Y53050D3*
Y52300D3*
D26*
X184316Y41750D3*
D40*
X178166Y45450D3*
Y46200D3*
X178766Y51250D3*
Y50500D3*
X169066Y45450D3*
Y46200D3*
X169916Y51250D3*
Y50500D3*
D41*
X163666Y56700D3*
X162916D3*
D40*
X144756Y50980D3*
Y51730D3*
X136566Y45450D3*
Y46200D3*
X132716Y45850D3*
Y45100D3*
X137016Y51250D3*
Y50500D3*
X127466Y45450D3*
Y46200D3*
X128016Y51250D3*
Y50500D3*
X123666Y51250D3*
Y50500D3*
X172566Y49350D3*
Y48600D3*
D36*
X176366Y47150D3*
X176866D3*
X175866D3*
X174866D3*
X175366D3*
X173866D3*
X173366D3*
X176366Y49350D3*
X176866D3*
X175866D3*
X174866D3*
X175366D3*
X173366D3*
X173866D3*
X174366Y47150D3*
Y49350D3*
X130116Y47150D3*
X130616D3*
X129616D3*
X128616D3*
X129116D3*
X127616D3*
X127116D3*
X130116Y49350D3*
X130616D3*
X129616D3*
X128616D3*
X129116D3*
X127116D3*
X127616D3*
X128116Y47150D3*
Y49350D3*
D02M02*
