G04*
G04  File:            AMS8E-9ISS3.BST, Mon Nov 09 09:14:18 2009*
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
X185296Y40750*
Y60750D1*
X92796Y40750D2*
Y60750D1*
X139046Y40750D2*
Y60750D1*
X119858Y50849D2*
X119903Y50894D1*
X119972Y50917*
X120063*
X120132Y50894*
X120178Y50849*
Y50803*
X120155Y50757*
X120132Y50734*
X120086Y50711*
X119949Y50666*
X119903Y50643*
X119880Y50620*
X119858Y50574*
Y50505*
X119903Y50460*
X119972Y50437*
X120063*
X120132Y50460*
X120178Y50505*
X119606Y50917D2*
Y50437D1*
X119766Y50917D2*
X119446D1*
X119034D2*
X119331D1*
Y50437*
X119034*
X119331Y50688D2*
X119148D1*
X118897Y50666D2*
X118691D1*
X118622Y50688*
X118600Y50711*
X118577Y50757*
Y50826*
X118600Y50871*
X118622Y50894*
X118691Y50917*
X118897*
Y50437*
X117822D2*
X118005Y50917D1*
X118188Y50437*
X118119Y50597D2*
X117890D1*
X117387Y50917D2*
Y50437D1*
X117708Y50917*
Y50437*
X117204Y50917D2*
Y50437D1*
X117044*
X116976Y50460*
X116930Y50505*
X116907Y50551*
X116884Y50620*
Y50734*
X116907Y50803*
X116930Y50849*
X116976Y50894*
X117044Y50917*
X117204*
X116427Y50688D2*
X116221D1*
X116152Y50711*
X116129Y50734*
X116106Y50780*
Y50826*
X116129Y50871*
X116152Y50894*
X116221Y50917*
X116427*
Y50437*
X116267Y50688D2*
X116106Y50437D1*
X115649Y50917D2*
X115946D1*
Y50437*
X115649*
X115946Y50688D2*
X115763D1*
X115512Y50666D2*
X115306D1*
X115237Y50688*
X115214Y50711*
X115192Y50757*
Y50826*
X115214Y50871*
X115237Y50894*
X115306Y50917*
X115512*
Y50437*
X114734Y50917D2*
X115031D1*
Y50437*
X114734*
X115031Y50688D2*
X114848D1*
X114299Y50437D2*
X114482Y50917D1*
X114665Y50437*
X114597Y50597D2*
X114368D1*
X114094Y50917D2*
Y50437D1*
X114254Y50917D2*
X113934D1*
X113522D2*
Y50437D1*
X112973D2*
Y50917D1*
X113156Y50437*
X113339Y50917*
Y50437*
X112493D2*
X112676Y50917D1*
X112859Y50437*
X112790Y50597D2*
X112561D1*
X112058Y50803D2*
X112081Y50849D1*
X112127Y50894*
X112172Y50917*
X112264*
X112310Y50894*
X112355Y50849*
X112378Y50803*
X112401Y50734*
Y50620*
X112378Y50551*
X112355Y50505*
X112310Y50460*
X112264Y50437*
X112172*
X112127Y50460*
X112081Y50505*
X112058Y50551*
Y50620*
X112172*
X111601Y50917D2*
X111898D1*
Y50437*
X111601*
X111898Y50688D2*
X111715D1*
X185296Y40750D2*
X139046D1*
X92796*
X185296Y60750D2*
X139046D1*
X92796*
%LNBot Paste*%
D2*
D40*
X183246Y53050D3*
Y52300D3*
X174246Y53050D3*
Y52300D3*
D41*
X164846Y49700D3*
X165596D3*
X164846Y52600D3*
X165596D3*
D40*
X183496Y45250D3*
Y44500D3*
X182796Y45450D3*
Y46200D3*
X183246Y51250D3*
Y50500D3*
X178946Y45850D3*
Y45100D3*
X173696Y45450D3*
Y46200D3*
X174396Y44750D3*
Y45500D3*
X174246Y51250D3*
Y50500D3*
X169796Y44800D3*
Y45550D3*
D41*
X164846Y46800D3*
X165596D3*
X164846Y43900D3*
X165596D3*
D26*
X141046Y60000D3*
D40*
X178746Y53050D3*
Y52300D3*
X169896Y53050D3*
Y52300D3*
X144746Y57800D3*
Y58550D3*
D26*
X184296Y41750D3*
D40*
X178146Y45450D3*
Y46200D3*
X178746Y51250D3*
Y50500D3*
X169046Y45450D3*
Y46200D3*
X169896Y51250D3*
Y50500D3*
D41*
X163646Y56700D3*
X162896D3*
D40*
X144736Y50980D3*
Y51730D3*
X172546Y49350D3*
Y48600D3*
D36*
X176346Y47150D3*
X176846D3*
X175846D3*
X174846D3*
X175346D3*
X173846D3*
X173346D3*
X176346Y49350D3*
X176846D3*
X175846D3*
X174846D3*
X175346D3*
X173346D3*
X173846D3*
X174346Y47150D3*
Y49350D3*
D02M02*
