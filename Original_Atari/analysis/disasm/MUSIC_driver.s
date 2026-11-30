00000: 47fafffe             lea.l $0(pc), a3
00004: 4a2b0134             tst.b $134(a3)
00008: 666e                 bne.b $78
0000a: 40eb00c0             move.w sr, $c0(a3)
0000e: 46fc2700             move.w #$2700, sr
00012: 41fa0a4a             lea.l $a5e(pc), a0
00016: 10f9fffffa07         move.b $fffffa07.l, (a0)+
0001c: 10f9fffffa09         move.b $fffffa09.l, (a0)+
00022: 10f9fffffa13         move.b $fffffa13.l, (a0)+
00028: 10f9fffffa15         move.b $fffffa15.l, (a0)+
0002e: 10f9fffffa1f         move.b $fffffa1f.l, (a0)+
00034: 10f9fffffa19         move.b $fffffa19.l, (a0)+
0003a: 10b9fffffa17         move.b $fffffa17.l, (a0)
00040: 13fc0020fffffa13     move.b #$20, $fffffa13.l
00048: 13fc0000fffffa15     move.b #$0, $fffffa15.l
00050: 13fc0020fffffa07     move.b #$20, $fffffa07.l
00058: 13fc0000fffffa09     move.b #$0, $fffffa09.l
00060: 08b90003fffffa17     bclr.b #$3, $fffffa17.l
00068: 13fc0000fffffa19     move.b #$0, $fffffa19.l
00070: 46fc2300             move.w #$2300, sr
00074: 50eb0134             st.b $134(a3)
00078: 4e75                 rts 
0007a: 47faff84             lea.l $0(pc), a3
0007e: 4a2b0134             tst.b $134(a3)
00082: 67f4                 beq.b $78
00084: 46fc2700             move.w #$2700, sr
00088: 41fa09db             lea.l $a65(pc), a0
0008c: 13e0fffffa17         move.b -(a0), $fffffa17.l
00092: 13e0fffffa19         move.b -(a0), $fffffa19.l
00098: 13e0fffffa1f         move.b -(a0), $fffffa1f.l
0009e: 13e0fffffa15         move.b -(a0), $fffffa15.l
000a4: 13e0fffffa13         move.b -(a0), $fffffa13.l
000aa: 13e0fffffa09         move.b -(a0), $fffffa09.l
000b0: 13e0fffffa07         move.b -(a0), $fffffa07.l
000b6: 51eb0134             sf.b $134(a3)
000ba: 46eb00c0             move.w $c0(a3), sr
000be: 4e75                 rts 
000c0: 000047fa             ori.b #$fa, d0
000c4: ff3c                 dc.w $ff3c
000c6: 51eb0135             sf.b $135(a3)
000ca: 024000ff             andi.w #$ff, d0
000ce: 3200                 move.w d0, d1
000d0: 4841                 swap d1
000d2: 3200                 move.w d0, d1
000d4: e748                 lsl.w #$3, d0
000d6: 41fa098e             lea.l $a66(pc), a0
000da: 43fa1b18             lea.l $1bf4(pc), a1
000de: 13fc0000fffffa19     move.b #$0, $fffffa19.l
000e6: 24700000             movea.l (a0, d0.w), a2
000ea: d5c9                 adda.l a1, a2
000ec: 274a01b8             move.l a2, $1b8(a3)
000f0: 274a01c0             move.l a2, $1c0(a3)
000f4: d3f00004             adda.l $4(a0, d0.w), a1
000f8: 274901bc             move.l a1, $1bc(a3)
000fc: 41fa0070             lea.l $16e(pc), a0
00100: 23c800000134         move.l a0, $134.l
00106: 123b102f             move.b $137(pc, d1.w), d1
0010a: d241                 add.w d1, d1
0010c: 13fb1020fffffa1f     move.b $12e(pc, d1.w), $fffffa1f.l
00114: 13fb1019fffffa19     move.b $12f(pc, d1.w), $fffffa19.l
0011c: 4841                 swap d1
0011e: 177b10230136         move.b $143(pc, d1.w), $136(a3)
00124: 610008a0             bsr.w $9c6
00128: 50eb0135             st.b $135(a3)
0012c: 4e75                 rts 
0012e: 0505                 btst.l d2, d5
00130: 04051f01             subi.b #$1, d5
00134: 00000001             ori.b #$1, d0
00138: 0100                 btst.l d0, d0
0013a: 0101                 btst.l d0, d1
0013c: 02010100             andi.b #$0, d1
00140: 0101                 btst.l d0, d1
00142: 00000000             ori.b #$0, d0
00146: 00000000             ori.b #$0, d0
0014a: 0101                 btst.l d0, d1
0014c: 00000000             ori.b #$0, d0
00150: 4bfa0072             lea.l $1c4(pc), a5
00154: 23cd00000134         move.l a5, $134.l
0015a: 13fc0000fffffa19     move.b #$0, $fffffa19.l
00162: 4bfaffd1             lea.l $135(pc), a5
00166: 51d5                 sf.b (a5)
00168: 4cdf30e0             movem.l (a7)+, d5-d7/a4-a5
0016c: 4e73                 rte 
0016e: 48e7070c             movem.l d5-d7/a4-a5, -(a7)
00172: 2c3a0048             move.l $1bc(pc), d6
00176: 2a7a0040             movea.l $1b8(pc), a5
0017a: 1e1d                 move.b (a5)+, d7
0017c: bc8d                 cmp.l a5, d6
0017e: 640a                 bcc.b $18a
00180: 1a3affb4             move.b $136(pc), d5
00184: 67ca                 beq.b $150
00186: 2a7a0038             movea.l $1c0(pc), a5
0018a: 024700ff             andi.w #$ff, d7
0018e: 06070080             addi.b #$80, d7
00192: e74f                 lsl.w #$3, d7
00194: 2a3b7030             move.l $1c6(pc, d7.w), d5
00198: 3e3b7030             move.w $1ca(pc, d7.w), d7
0019c: 49f9ffff8800         lea.l $ffff8800.l, a4
001a2: 0bcc0000             movep.l d5, $0(a4)
001a6: 0f8c0000             movep.w d7, $0(a4)
001aa: 49fa000c             lea.l $1b8(pc), a4
001ae: 28cd                 move.l a5, (a4)+
001b0: 2886                 move.l d6, (a4)
001b2: 4cdf30e0             movem.l (a7)+, d5-d7/a4-a5
001b6: 4e73                 rte 
001b8: 00000000             ori.b #$0, d0
001bc: 00000000             ori.b #$0, d0
001c0: 00000000             ori.b #$0, d0
001c4: 4e73                 rte 
001c6: 080c dc.w
001c8: 090b0a09             movep.w $a09(a3), d4
001cc: 0000080c             ori.b #$c, d0
001d0: 090b0a09             movep.w $a09(a3), d4
001d4: 0000080d             ori.b #$d, d0
001d8: 09080a08             movep.w $a08(a0), d4
001dc: 0000080b             ori.b #$b, d0
001e0: 090b0a0b             movep.w $a0b(a3), d4
001e4: 0000080d             ori.b #$d, d0
001e8: 09090a05             movep.w $a05(a1), d4
001ec: 0000080c             ori.b #$c, d0
001f0: 090b0a08             movep.w $a08(a3), d4
001f4: 0000080d             ori.b #$d, d0
001f8: 09090a02             movep.w $a02(a1), d4
001fc: 0000080d             ori.b #$d, d0
00200: 09080a06             movep.w $a06(a0), d4
00204: 0000080c             ori.b #$c, d0
00208: 090b0a07             movep.w $a07(a3), d4
0020c: 0000080d             ori.b #$d, d0
00210: 0907                 btst.l d4, d7
00212: 0a070000             eori.b #$0, d7
00216: 080c dc.w
00218: 090b0a06             movep.w $a06(a3), d4
0021c: 0000080c             ori.b #$c, d0
00220: 090a0a09             movep.w $a09(a2), d4
00224: 0000080b             ori.b #$b, d0
00228: 090b0a0a             movep.w $a0a(a3), d4
0022c: 0000080c             ori.b #$c, d0
00230: 090b0a02             movep.w $a02(a3), d4
00234: 0000080c             ori.b #$c, d0
00238: 090b0a00             movep.w $a00(a3), d4
0023c: 0000080c             ori.b #$c, d0
00240: 090a0a08             movep.w $a08(a2), d4
00244: 0000080d             ori.b #$d, d0
00248: 0906                 btst.l d4, d6
0024a: 0a040000             eori.b #$0, d4
0024e: 080d dc.w
00250: 0905                 btst.l d4, d5
00252: 0a050000             eori.b #$0, d5
00256: 080d dc.w
00258: 0905                 btst.l d4, d5
0025a: 0a040000             eori.b #$0, d4
0025e: 080c dc.w
00260: 09090a09             movep.w $a09(a1), d4
00264: 0000080d             ori.b #$d, d0
00268: 0904                 btst.l d4, d4
0026a: 0a030000             eori.b #$0, d3
0026e: 080b dc.w
00270: 090b0a09             movep.w $a09(a3), d4
00274: 0000080c             ori.b #$c, d0
00278: 090a0a05             movep.w $a05(a2), d4
0027c: 0000080b             ori.b #$b, d0
00280: 090a0a0a             movep.w $a0a(a2), d4
00284: 0000080c             ori.b #$c, d0
00288: 09090a08             movep.w $a08(a1), d4
0028c: 0000080b             ori.b #$b, d0
00290: 090b0a08             movep.w $a08(a3), d4
00294: 0000080c             ori.b #$c, d0
00298: 090a0a00             movep.w $a00(a2), d4
0029c: 0000080c             ori.b #$c, d0
002a0: 090a0a00             movep.w $a00(a2), d4
002a4: 0000080c             ori.b #$c, d0
002a8: 09090a07             movep.w $a07(a1), d4
002ac: 0000080b             ori.b #$b, d0
002b0: 090b0a07             movep.w $a07(a3), d4
002b4: 0000080c             ori.b #$c, d0
002b8: 09090a06             movep.w $a06(a1), d4
002bc: 0000080b             ori.b #$b, d0
002c0: 090b0a06             movep.w $a06(a3), d4
002c4: 0000080b             ori.b #$b, d0
002c8: 090a0a09             movep.w $a09(a2), d4
002cc: 0000080b             ori.b #$b, d0
002d0: 090b0a05             movep.w $a05(a3), d4
002d4: 0000080a             ori.b #$a, d0
002d8: 090a0a0a             movep.w $a0a(a2), d4
002dc: 0000080b             ori.b #$b, d0
002e0: 090b0a02             movep.w $a02(a3), d4
002e4: 0000080b             ori.b #$b, d0
002e8: 090a0a08             movep.w $a08(a2), d4
002ec: 0000080c             ori.b #$c, d0
002f0: 0907                 btst.l d4, d7
002f2: 0a070000             eori.b #$0, d7
002f6: 080c dc.w
002f8: 09080a04             movep.w $a04(a0), d4
002fc: 0000080c             ori.b #$c, d0
00300: 0907                 btst.l d4, d7
00302: 0a060000             eori.b #$0, d6
00306: 080b dc.w
00308: 09090a09             movep.w $a09(a1), d4
0030c: 0000080c             ori.b #$c, d0
00310: 0906                 btst.l d4, d6
00312: 0a060000             eori.b #$0, d6
00316: 080a dc.w
00318: 090a0a09             movep.w $a09(a2), d4
0031c: 0000080c             ori.b #$c, d0
00320: 0907                 btst.l d4, d7
00322: 0a030000             eori.b #$0, d3
00326: 080b dc.w
00328: 090a0a05             movep.w $a05(a2), d4
0032c: 0000080b             ori.b #$b, d0
00330: 09090a08             movep.w $a08(a1), d4
00334: 0000080b             ori.b #$b, d0
00338: 090a0a03             movep.w $a03(a2), d4
0033c: 0000080a             ori.b #$a, d0
00340: 090a0a08             movep.w $a08(a2), d4
00344: 0000080b             ori.b #$b, d0
00348: 090a0a00             movep.w $a00(a2), d4
0034c: 0000080b             ori.b #$b, d0
00350: 09090a07             movep.w $a07(a1), d4
00354: 0000080b             ori.b #$b, d0
00358: 09080a08             movep.w $a08(a0), d4
0035c: 0000080a             ori.b #$a, d0
00360: 090a0a07             movep.w $a07(a2), d4
00364: 0000080a             ori.b #$a, d0
00368: 09090a09             movep.w $a09(a1), d4
0036c: 0000080c             ori.b #$c, d0
00370: 0901                 btst.l d4, d1
00372: 0a010000             eori.b #$0, d1
00376: 080a dc.w
00378: 090a0a06             movep.w $a06(a2), d4
0037c: 0000080b             ori.b #$b, d0
00380: 09080a07             movep.w $a07(a0), d4
00384: 0000080a             ori.b #$a, d0
00388: 090a0a05             movep.w $a05(a2), d4
0038c: 0000080a             ori.b #$a, d0
00390: 09090a08             movep.w $a08(a1), d4
00394: 0000080a             ori.b #$a, d0
00398: 090a0a02             movep.w $a02(a2), d4
0039c: 0000080a             ori.b #$a, d0
003a0: 090a0a01             movep.w $a01(a2), d4
003a4: 0000080a             ori.b #$a, d0
003a8: 090a0a00             movep.w $a00(a2), d4
003ac: 00000809             ori.b #$9, d0
003b0: 09090a09             movep.w $a09(a1), d4
003b4: 0000080a             ori.b #$a, d0
003b8: 09080a08             movep.w $a08(a0), d4
003bc: 0000080b             ori.b #$b, d0
003c0: 09080a01             movep.w $a01(a0), d4
003c4: 0000080a             ori.b #$a, d0
003c8: 09090a06             movep.w $a06(a1), d4
003cc: 0000080b             ori.b #$b, d0
003d0: 0907                 btst.l d4, d7
003d2: 0a040000             eori.b #$0, d4
003d6: 080a dc.w
003d8: 09090a05             movep.w $a05(a1), d4
003dc: 00000809             ori.b #$9, d0
003e0: 09090a08             movep.w $a08(a1), d4
003e4: 0000080a             ori.b #$a, d0
003e8: 09090a03             movep.w $a03(a1), d4
003ec: 0000080a             ori.b #$a, d0
003f0: 09080a06             movep.w $a06(a0), d4
003f4: 0000080a             ori.b #$a, d0
003f8: 09090a00             movep.w $a00(a1), d4
003fc: 00000809             ori.b #$9, d0
00400: 09090a07             movep.w $a07(a1), d4
00404: 00000809             ori.b #$9, d0
00408: 09080a08             movep.w $a08(a0), d4
0040c: 0000080a             ori.b #$a, d0
00410: 09080a04             movep.w $a04(a0), d4
00414: 00000809             ori.b #$9, d0
00418: 09090a06             movep.w $a06(a1), d4
0041c: 0000080a             ori.b #$a, d0
00420: 09080a01             movep.w $a01(a0), d4
00424: 00000809             ori.b #$9, d0
00428: 09090a05             movep.w $a05(a1), d4
0042c: 00000809             ori.b #$9, d0
00430: 09080a07             movep.w $a07(a0), d4
00434: 00000808             ori.b #$8, d0
00438: 09080a08             movep.w $a08(a0), d4
0043c: 00000809             ori.b #$9, d0
00440: 09090a02             movep.w $a02(a1), d4
00444: 00000809             ori.b #$9, d0
00448: 09080a06             movep.w $a06(a0), d4
0044c: 00000809             ori.b #$9, d0
00450: 09090a00             movep.w $a00(a1), d4
00454: 00000809             ori.b #$9, d0
00458: 0907                 btst.l d4, d7
0045a: 0a070000             eori.b #$0, d7
0045e: 0808 dc.w
00460: 09080a07             movep.w $a07(a0), d4
00464: 00000809             ori.b #$9, d0
00468: 0907                 btst.l d4, d7
0046a: 0a060000             eori.b #$0, d6
0046e: 0809 dc.w
00470: 09080a02             movep.w $a02(a0), d4
00474: 00000808             ori.b #$8, d0
00478: 09080a06             movep.w $a06(a0), d4
0047c: 00000809             ori.b #$9, d0
00480: 0906                 btst.l d4, d6
00482: 0a060000             eori.b #$0, d6
00486: 0808 dc.w
00488: 0907                 btst.l d4, d7
0048a: 0a070000             eori.b #$0, d7
0048e: 0808 dc.w
00490: 09080a04             movep.w $a04(a0), d4
00494: 00000808             ori.b #$8, d0
00498: 0907                 btst.l d4, d7
0049a: 0a060000             eori.b #$0, d6
0049e: 0808 dc.w
004a0: 09080a02             movep.w $a02(a0), d4
004a4: 00000807             ori.b #$7, d0
004a8: 0907                 btst.l d4, d7
004aa: 0a070000             eori.b #$0, d7
004ae: 0808 dc.w
004b0: 0906                 btst.l d4, d6
004b2: 0a060000             eori.b #$0, d6
004b6: 0808 dc.w
004b8: 0907                 btst.l d4, d7
004ba: 0a040000             eori.b #$0, d4
004be: 0807 dc.w
004c0: 0907                 btst.l d4, d7
004c2: 0a060000             eori.b #$0, d6
004c6: 0808 dc.w
004c8: 0906                 btst.l d4, d6
004ca: 0a050000             eori.b #$0, d5
004ce: 0808 dc.w
004d0: 0906                 btst.l d4, d6
004d2: 0a040000             eori.b #$0, d4
004d6: 0807 dc.w
004d8: 0906                 btst.l d4, d6
004da: 0a060000             eori.b #$0, d6
004de: 0807 dc.w
004e0: 0907                 btst.l d4, d7
004e2: 0a040000             eori.b #$0, d4
004e6: 0808 dc.w
004e8: 0905                 btst.l d4, d5
004ea: 0a040000             eori.b #$0, d4
004ee: 0806 dc.w
004f0: 0906                 btst.l d4, d6
004f2: 0a060000             eori.b #$0, d6
004f6: 0807 dc.w
004f8: 0906                 btst.l d4, d6
004fa: 0a040000             eori.b #$0, d4
004fe: 0807 dc.w
00500: 0905                 btst.l d4, d5
00502: 0a050000             eori.b #$0, d5
00506: 0806 dc.w
00508: 0906                 btst.l d4, d6
0050a: 0a050000             eori.b #$0, d5
0050e: 0806 dc.w
00510: 0906                 btst.l d4, d6
00512: 0a040000             eori.b #$0, d4
00516: 0806 dc.w
00518: 0905                 btst.l d4, d5
0051a: 0a050000             eori.b #$0, d5
0051e: 0806 dc.w
00520: 0906                 btst.l d4, d6
00522: 0a020000             eori.b #$0, d2
00526: 0806 dc.w
00528: 0905                 btst.l d4, d5
0052a: 0a040000             eori.b #$0, d4
0052e: 0805 dc.w
00530: 0905                 btst.l d4, d5
00532: 0a050000             eori.b #$0, d5
00536: 0806 dc.w
00538: 0905                 btst.l d4, d5
0053a: 0a020000             eori.b #$0, d2
0053e: 0805 dc.w
00540: 0905                 btst.l d4, d5
00542: 0a040000             eori.b #$0, d4
00546: 0805 dc.w
00548: 0904                 btst.l d4, d4
0054a: 0a040000             eori.b #$0, d4
0054e: 0805 dc.w
00550: 0905                 btst.l d4, d5
00552: 0a020000             eori.b #$0, d2
00556: 0804 dc.w
00558: 0904                 btst.l d4, d4
0055a: 0a040000             eori.b #$0, d4
0055e: 0804 dc.w
00560: 0904                 btst.l d4, d4
00562: 0a030000             eori.b #$0, d3
00566: 0804 dc.w
00568: 0904                 btst.l d4, d4
0056a: 0a020000             eori.b #$0, d2
0056e: 0804 dc.w
00570: 0903                 btst.l d4, d3
00572: 0a030000             eori.b #$0, d3
00576: 0803 dc.w
00578: 0903                 btst.l d4, d3
0057a: 0a030000             eori.b #$0, d3
0057e: 0803 dc.w
00580: 0903                 btst.l d4, d3
00582: 0a020000             eori.b #$0, d2
00586: 0803 dc.w
00588: 0902                 btst.l d4, d2
0058a: 0a020000             eori.b #$0, d2
0058e: 0802 dc.w
00590: 0902                 btst.l d4, d2
00592: 0a020000             eori.b #$0, d2
00596: 0802 dc.w
00598: 0902                 btst.l d4, d2
0059a: 0a010000             eori.b #$0, d1
0059e: 0801 dc.w
005a0: 0901                 btst.l d4, d1
005a2: 0a010000             eori.b #$0, d1
005a6: 0802 dc.w
005a8: 0901                 btst.l d4, d1
005aa: 0a000000             eori.b #$0, d0
005ae: 0801 dc.w
005b0: 0901                 btst.l d4, d1
005b2: 0a000000             eori.b #$0, d0
005b6: 0801 dc.w
005b8: 0900                 btst.l d4, d0
005ba: 0a000000             eori.b #$0, d0
005be: 0800 dc.w
005c0: 0900                 btst.l d4, d0
005c2: 0a000000             eori.b #$0, d0
005c6: 080e dc.w
005c8: 090d0a0c             movep.w $a0c(a5), d4
005cc: 0000080f             ori.b #$f, d0
005d0: 0903                 btst.l d4, d3
005d2: 0a000000             eori.b #$0, d0
005d6: 080f dc.w
005d8: 0903                 btst.l d4, d3
005da: 0a000000             eori.b #$0, d0
005de: 080f dc.w
005e0: 0903                 btst.l d4, d3
005e2: 0a000000             eori.b #$0, d0
005e6: 080f dc.w
005e8: 0903                 btst.l d4, d3
005ea: 0a000000             eori.b #$0, d0
005ee: 080f dc.w
005f0: 0903                 btst.l d4, d3
005f2: 0a000000             eori.b #$0, d0
005f6: 080f dc.w
005f8: 0903                 btst.l d4, d3
005fa: 0a000000             eori.b #$0, d0
005fe: 080e dc.w
00600: 090d0a0b             movep.w $a0b(a5), d4
00604: 0000080e             ori.b #$e, d0
00608: 090d0a0b             movep.w $a0b(a5), d4
0060c: 0000080e             ori.b #$e, d0
00610: 090d0a0b             movep.w $a0b(a5), d4
00614: 0000080e             ori.b #$e, d0
00618: 090d0a0b             movep.w $a0b(a5), d4
0061c: 0000080e             ori.b #$e, d0
00620: 090d0a0b             movep.w $a0b(a5), d4
00624: 0000080e             ori.b #$e, d0
00628: 090d0a0b             movep.w $a0b(a5), d4
0062c: 0000080e             ori.b #$e, d0
00630: 090d0a0b             movep.w $a0b(a5), d4
00634: 0000080e             ori.b #$e, d0
00638: 090d0a0a             movep.w $a0a(a5), d4
0063c: 0000080e             ori.b #$e, d0
00640: 090d0a0a             movep.w $a0a(a5), d4
00644: 0000080e             ori.b #$e, d0
00648: 090d0a0a             movep.w $a0a(a5), d4
0064c: 0000080e             ori.b #$e, d0
00650: 090d0a0a             movep.w $a0a(a5), d4
00654: 0000080e             ori.b #$e, d0
00658: 090c0a0c             movep.w $a0c(a4), d4
0065c: 0000080e             ori.b #$e, d0
00660: 090d0a00             movep.w $a00(a5), d4
00664: 0000080d             ori.b #$d, d0
00668: 090d0a0d             movep.w $a0d(a5), d4
0066c: 0000080d             ori.b #$d, d0
00670: 090d0a0d             movep.w $a0d(a5), d4
00674: 0000080d             ori.b #$d, d0
00678: 090d0a0d             movep.w $a0d(a5), d4
0067c: 0000080d             ori.b #$d, d0
00680: 090d0a0d             movep.w $a0d(a5), d4
00684: 0000080d             ori.b #$d, d0
00688: 090d0a0d             movep.w $a0d(a5), d4
0068c: 0000080d             ori.b #$d, d0
00690: 090d0a0d             movep.w $a0d(a5), d4
00694: 0000080e             ori.b #$e, d0
00698: 090c0a0b             movep.w $a0b(a4), d4
0069c: 0000080e             ori.b #$e, d0
006a0: 090c0a0b             movep.w $a0b(a4), d4
006a4: 0000080e             ori.b #$e, d0
006a8: 090c0a0b             movep.w $a0b(a4), d4
006ac: 0000080e             ori.b #$e, d0
006b0: 090c0a0b             movep.w $a0b(a4), d4
006b4: 0000080e             ori.b #$e, d0
006b8: 090c0a0b             movep.w $a0b(a4), d4
006bc: 0000080e             ori.b #$e, d0
006c0: 090c0a0b             movep.w $a0b(a4), d4
006c4: 0000080e             ori.b #$e, d0
006c8: 090c0a0b             movep.w $a0b(a4), d4
006cc: 0000080e             ori.b #$e, d0
006d0: 090c0a0b             movep.w $a0b(a4), d4
006d4: 0000080e             ori.b #$e, d0
006d8: 090c0a0a             movep.w $a0a(a4), d4
006dc: 0000080e             ori.b #$e, d0
006e0: 090c0a0a             movep.w $a0a(a4), d4
006e4: 0000080e             ori.b #$e, d0
006e8: 090c0a0a             movep.w $a0a(a4), d4
006ec: 0000080e             ori.b #$e, d0
006f0: 090c0a0a             movep.w $a0a(a4), d4
006f4: 0000080d             ori.b #$d, d0
006f8: 090d0a0c             movep.w $a0c(a5), d4
006fc: 0000080d             ori.b #$d, d0
00700: 090d0a0c             movep.w $a0c(a5), d4
00704: 0000080e             ori.b #$e, d0
00708: 090c0a09             movep.w $a09(a4), d4
0070c: 0000080e             ori.b #$e, d0
00710: 090c0a09             movep.w $a09(a4), d4
00714: 0000080e             ori.b #$e, d0
00718: 090c0a05             movep.w $a05(a4), d4
0071c: 0000080e             ori.b #$e, d0
00720: 090c0a00             movep.w $a00(a4), d4
00724: 0000080e             ori.b #$e, d0
00728: 090c0a00             movep.w $a00(a4), d4
0072c: 0000080e             ori.b #$e, d0
00730: 090b0a0b             movep.w $a0b(a3), d4
00734: 0000080e             ori.b #$e, d0
00738: 090b0a0b             movep.w $a0b(a3), d4
0073c: 0000080e             ori.b #$e, d0
00740: 090b0a0b             movep.w $a0b(a3), d4
00744: 0000080e             ori.b #$e, d0
00748: 090b0a0b             movep.w $a0b(a3), d4
0074c: 0000080e             ori.b #$e, d0
00750: 090b0a0a             movep.w $a0a(a3), d4
00754: 0000080e             ori.b #$e, d0
00758: 090b0a0a             movep.w $a0a(a3), d4
0075c: 0000080e             ori.b #$e, d0
00760: 090b0a0a             movep.w $a0a(a3), d4
00764: 0000080d             ori.b #$d, d0
00768: 090d0a0b             movep.w $a0b(a5), d4
0076c: 0000080d             ori.b #$d, d0
00770: 090d0a0b             movep.w $a0b(a5), d4
00774: 0000080d             ori.b #$d, d0
00778: 090d0a0b             movep.w $a0b(a5), d4
0077c: 0000080e             ori.b #$e, d0
00780: 090b0a09             movep.w $a09(a3), d4
00784: 0000080e             ori.b #$e, d0
00788: 090b0a09             movep.w $a09(a3), d4
0078c: 0000080e             ori.b #$e, d0
00790: 090b0a09             movep.w $a09(a3), d4
00794: 0000080d             ori.b #$d, d0
00798: 090c0a0c             movep.w $a0c(a4), d4
0079c: 0000080d             ori.b #$d, d0
007a0: 090d0a0a             movep.w $a0a(a5), d4
007a4: 0000080e             ori.b #$e, d0
007a8: 090b0a07             movep.w $a07(a3), d4
007ac: 0000080e             ori.b #$e, d0
007b0: 090b0a00             movep.w $a00(a3), d4
007b4: 0000080e             ori.b #$e, d0
007b8: 090b0a00             movep.w $a00(a3), d4
007bc: 0000080d             ori.b #$d, d0
007c0: 090d0a09             movep.w $a09(a5), d4
007c4: 0000080d             ori.b #$d, d0
007c8: 090d0a09             movep.w $a09(a5), d4
007cc: 0000080e             ori.b #$e, d0
007d0: 090a0a09             movep.w $a09(a2), d4
007d4: 0000080d             ori.b #$d, d0
007d8: 090d0a08             movep.w $a08(a5), d4
007dc: 0000080d             ori.b #$d, d0
007e0: 090d0a07             movep.w $a07(a5), d4
007e4: 0000080d             ori.b #$d, d0
007e8: 090d0a04             movep.w $a04(a5), d4
007ec: 0000080d             ori.b #$d, d0
007f0: 090d0a00             movep.w $a00(a5), d4
007f4: 0000080e             ori.b #$e, d0
007f8: 090a0a04             movep.w $a04(a2), d4
007fc: 0000080e             ori.b #$e, d0
00800: 09090a09             movep.w $a09(a1), d4
00804: 0000080e             ori.b #$e, d0
00808: 09090a09             movep.w $a09(a1), d4
0080c: 0000080d             ori.b #$d, d0
00810: 090c0a0b             movep.w $a0b(a4), d4
00814: 0000080e             ori.b #$e, d0
00818: 09090a08             movep.w $a08(a1), d4
0081c: 0000080e             ori.b #$e, d0
00820: 09090a08             movep.w $a08(a1), d4
00824: 0000080e             ori.b #$e, d0
00828: 09090a07             movep.w $a07(a1), d4
0082c: 0000080e             ori.b #$e, d0
00830: 09080a08             movep.w $a08(a0), d4
00834: 0000080e             ori.b #$e, d0
00838: 09090a01             movep.w $a01(a1), d4
0083c: 0000080c             ori.b #$c, d0
00840: 090c0a0c             movep.w $a0c(a4), d4
00844: 0000080d             ori.b #$d, d0
00848: 090c0a0a             movep.w $a0a(a4), d4
0084c: 0000080e             ori.b #$e, d0
00850: 09080a06             movep.w $a06(a0), d4
00854: 0000080e             ori.b #$e, d0
00858: 0907                 btst.l d4, d7
0085a: 0a070000             eori.b #$0, d7
0085e: 080e dc.w
00860: 09080a00             movep.w $a00(a0), d4
00864: 0000080e             ori.b #$e, d0
00868: 0907                 btst.l d4, d7
0086a: 0a050000             eori.b #$0, d5
0086e: 080e dc.w
00870: 0906                 btst.l d4, d6
00872: 0a060000             eori.b #$0, d6
00876: 080d dc.w
00878: 090c0a09             movep.w $a09(a4), d4
0087c: 0000080e             ori.b #$e, d0
00880: 0905                 btst.l d4, d5
00882: 0a050000             eori.b #$0, d5
00886: 080e dc.w
00888: 0904                 btst.l d4, d4
0088a: 0a040000             eori.b #$0, d4
0088e: 080d dc.w
00890: 090c0a08             movep.w $a08(a4), d4
00894: 0000080d             ori.b #$d, d0
00898: 090b0a0b             movep.w $a0b(a3), d4
0089c: 0000080e             ori.b #$e, d0
008a0: 0900                 btst.l d4, d0
008a2: 0a000000             eori.b #$0, d0
008a6: 080d dc.w
008a8: 090c0a06             movep.w $a06(a4), d4
008ac: 0000080d             ori.b #$d, d0
008b0: 090c0a05             movep.w $a05(a4), d4
008b4: 0000080d             ori.b #$d, d0
008b8: 090c0a02             movep.w $a02(a4), d4
008bc: 0000080c             ori.b #$c, d0
008c0: 090c0a0b             movep.w $a0b(a4), d4
008c4: 0000080c             ori.b #$c, d0
008c8: 090c0a0b             movep.w $a0b(a4), d4
008cc: 0000080d             ori.b #$d, d0
008d0: 090b0a0a             movep.w $a0a(a3), d4
008d4: 0000080d             ori.b #$d, d0
008d8: 090b0a0a             movep.w $a0a(a3), d4
008dc: 0000080d             ori.b #$d, d0
008e0: 090b0a0a             movep.w $a0a(a3), d4
008e4: 0000080d             ori.b #$d, d0
008e8: 090b0a0a             movep.w $a0a(a3), d4
008ec: 0000080c             ori.b #$c, d0
008f0: 090c0a0a             movep.w $a0a(a4), d4
008f4: 0000080c             ori.b #$c, d0
008f8: 090c0a0a             movep.w $a0a(a4), d4
008fc: 0000080c             ori.b #$c, d0
00900: 090c0a0a             movep.w $a0a(a4), d4
00904: 0000080d             ori.b #$d, d0
00908: 090b0a09             movep.w $a09(a3), d4
0090c: 0000080d             ori.b #$d, d0
00910: 090b0a09             movep.w $a09(a3), d4
00914: 0000080d             ori.b #$d, d0
00918: 090a0a0a             movep.w $a0a(a2), d4
0091c: 0000080d             ori.b #$d, d0
00920: 090a0a0a             movep.w $a0a(a2), d4
00924: 0000080d             ori.b #$d, d0
00928: 090a0a0a             movep.w $a0a(a2), d4
0092c: 0000080c             ori.b #$c, d0
00930: 090c0a09             movep.w $a09(a4), d4
00934: 0000080c             ori.b #$c, d0
00938: 090c0a09             movep.w $a09(a4), d4
0093c: 0000080c             ori.b #$c, d0
00940: 090c0a09             movep.w $a09(a4), d4
00944: 0000080d             ori.b #$d, d0
00948: 090b0a06             movep.w $a06(a3), d4
0094c: 0000080c             ori.b #$c, d0
00950: 090b0a0b             movep.w $a0b(a3), d4
00954: 0000080c             ori.b #$c, d0
00958: 090c0a08             movep.w $a08(a4), d4
0095c: 0000080d             ori.b #$d, d0
00960: 090b0a00             movep.w $a00(a3), d4
00964: 0000080d             ori.b #$d, d0
00968: 090b0a00             movep.w $a00(a3), d4
0096c: 0000080c             ori.b #$c, d0
00970: 090c0a07             movep.w $a07(a4), d4
00974: 0000080c             ori.b #$c, d0
00978: 090c0a06             movep.w $a06(a4), d4
0097c: 0000080c             ori.b #$c, d0
00980: 090c0a05             movep.w $a05(a4), d4
00984: 0000080c             ori.b #$c, d0
00988: 090c0a03             movep.w $a03(a4), d4
0098c: 0000080c             ori.b #$c, d0
00990: 090c0a01             movep.w $a01(a4), d4
00994: 0000080c             ori.b #$c, d0
00998: 090b0a0a             movep.w $a0a(a3), d4
0099c: 0000080d             ori.b #$d, d0
009a0: 090a0a05             movep.w $a05(a2), d4
009a4: 0000080d             ori.b #$d, d0
009a8: 090a0a04             movep.w $a04(a2), d4
009ac: 0000080d             ori.b #$d, d0
009b0: 090a0a02             movep.w $a02(a2), d4
009b4: 0000080d             ori.b #$d, d0
009b8: 09090a08             movep.w $a08(a1), d4
009bc: 0000080d             ori.b #$d, d0
009c0: 09090a08             movep.w $a08(a1), d4
009c4: 00004200             ori.b #$0, d0
009c8: 13fc0008ffff8800     move.b #$8, $ffff8800.l
009d0: 13c0ffff8802         move.b d0, $ffff8802.l
009d6: 13fc0009ffff8800     move.b #$9, $ffff8800.l
009de: 13c0ffff8802         move.b d0, $ffff8802.l
009e4: 13fc000affff8800     move.b #$a, $ffff8800.l
009ec: 13c0ffff8802         move.b d0, $ffff8802.l
009f2: 13c0ffff8800         move.b d0, $ffff8800.l
009f8: 13c0ffff8802         move.b d0, $ffff8802.l
009fe: 13fc0001ffff8800     move.b #$1, $ffff8800.l
00a06: 13c0ffff8802         move.b d0, $ffff8802.l
00a0c: 13fc0002ffff8800     move.b #$2, $ffff8800.l
00a14: 13c0ffff8802         move.b d0, $ffff8802.l
00a1a: 13fc0003ffff8800     move.b #$3, $ffff8800.l
00a22: 13c0ffff8802         move.b d0, $ffff8802.l
00a28: 13fc0004ffff8800     move.b #$4, $ffff8800.l
00a30: 13c0ffff8802         move.b d0, $ffff8802.l
00a36: 13fc0005ffff8800     move.b #$5, $ffff8800.l
00a3e: 13c0ffff8802         move.b d0, $ffff8802.l
00a44: 13fc0007ffff8800     move.b #$7, $ffff8800.l
00a4c: 1039ffff8800         move.b $ffff8800.l, d0
00a52: 0000003f             ori.b #$3f, d0
00a56: 13c0ffff8802         move.b d0, $ffff8802.l
00a5c: 4e75                 rts 
00a5e: 00000000             ori.b #$0, d0
00a62: 00000000             ori.b #$0, d0
00a66: 00000000             ori.b #$0, d0
00a6a: 00000f44             ori.b #$44, d0
00a6e: 00001b25             ori.b #$25, d0
00a72: 000029db             ori.b #$db, d0
00a76: 000029db             ori.b #$db, d0
00a7a: 00004985             ori.b #$85, d0
00a7e: 00004985             ori.b #$85, d0
00a82: 00005ba5             ori.b #$a5, d0
00a86: 00005ba5             ori.b #$a5, d0
00a8a: 00006837             ori.b #$37, d0
00a8e: 00006837             ori.b #$37, d0
00a92: 00007255             ori.b #$55, d0
00a96: 00007255             ori.b #$55, d0
00a9a: 0000788d             ori.b #$8d, d0
00a9e: 0000788d             ori.b #$8d, d0
00aa2: 000092f3             ori.b #$f3, d0
00aa6: 000092f3             ori.b #$f3, d0
00aaa: 0000b019             ori.b #$19, d0
00aae: 00000000             ori.b #$0, d0
00ab2: 000002be             ori.b #$be, d0
00ab6: 00000f3c             ori.b #$3c, d0
00aba: 00001b25             ori.b #$25, d0
00abe: 00004055             ori.b #$55, d0
00ac2: 00004985             ori.b #$85, d0
00ac6: 47faf538             lea.l $0(pc), a3
00aca: 422b117a             clr.b $117a(a3)
00ace: 422b117b             clr.b $117b(a3)
00ad2: 43eb0b30             lea.l $b30(a3), a1
00ad6: 024000ff             andi.w #$ff, d0
00ada: c0fc0008             mulu.w #$8, d0
00ade: 41eb117e             lea.l $117e(a3), a0
00ae2: 177000010baf         move.b $1(a0, d0.w), $baf(a3)
00ae8: 5440                 addq.w #$2, d0
00aea: 7e02                 moveq #$2, d7
00aec: 137c00010017         move.b #$1, $17(a1)
00af2: 42290000             clr.b $0(a1)
00af6: 42290027             clr.b $27(a1)
00afa: 41eb117e             lea.l $117e(a3), a0
00afe: 30700000             movea.w (a0, d0.w), a0
00b02: 33480006             move.w a0, $6(a1)
00b06: 337c00020008         move.w #$2, $8(a1)
00b0c: 30738000             movea.w (a3, a0.w), a0
00b10: d1cb                 adda.l a3, a0
00b12: 23480002             move.l a0, $2(a1)
00b16: d3fc0000002a         adda.l #$2a, a1
00b1c: 5440                 addq.w #$2, d0
00b1e: 51cfffcc             dbra d7, $aec
00b22: 177c00010bae         move.b #$1, $bae(a3)
00b28: 177c0001117a         move.b #$1, $117a(a3)
00b2e: 4e75                 rts 
00b30: 00000000             ori.b #$0, d0
00b34: 00000000             ori.b #$0, d0
00b38: 00000000             ori.b #$0, d0
00b3c: 00000000             ori.b #$0, d0
00b40: 00000000             ori.b #$0, d0
00b44: 00000000             ori.b #$0, d0
00b48: 00000000             ori.b #$0, d0
00b4c: 00000000             ori.b #$0, d0
00b50: 00000000             ori.b #$0, d0
00b54: 00000000             ori.b #$0, d0
00b58: 0900                 btst.l d4, d0
00b5a: 00000000             ori.b #$0, d0
00b5e: 00000000             ori.b #$0, d0
00b62: 00000000             ori.b #$0, d0
00b66: 00000000             ori.b #$0, d0
00b6a: 00000000             ori.b #$0, d0
00b6e: 00000000             ori.b #$0, d0
00b72: 00000000             ori.b #$0, d0
00b76: 00000000             ori.b #$0, d0
00b7a: 00000000             ori.b #$0, d0
00b7e: 00000000             ori.b #$0, d0
00b82: 1200                 move.b d0, d1
00b84: 00000000             ori.b #$0, d0
00b88: 00000000             ori.b #$0, d0
00b8c: 00000000             ori.b #$0, d0
00b90: 00000000             ori.b #$0, d0
00b94: 00000000             ori.b #$0, d0
00b98: 00000000             ori.b #$0, d0
00b9c: 00000000             ori.b #$0, d0
00ba0: 00000000             ori.b #$0, d0
00ba4: 00000000             ori.b #$0, d0
00ba8: 00000000             ori.b #$0, d0
00bac: 2400                 move.l d0, d2
00bae: 00000000             ori.b #$0, d0
00bb2: ff06                 dc.w $ff06
00bb4: 4e75                 rts 
00bb6: 47faf448             lea.l $0(pc), a3
00bba: 4a2b117a             tst.b $117a(a3)
00bbe: 67f4                 beq.b $bb4
00bc0: 08390001ffff820a     btst.b #$1, $ffff820a.l
00bc8: 660e                 bne.b $bd8
00bca: 532b0bb3             subq.b #$1, $bb3(a3)
00bce: 6608                 bne.b $bd8
00bd0: 177c00060bb3         move.b #$6, $bb3(a3)
00bd6: 60dc                 bra.b $bb4
00bd8: 176b0bb00bb1         move.b $bb0(a3), $bb1(a3)
00bde: 532b0bae             subq.b #$1, $bae(a3)
00be2: 661e                 bne.b $c02
00be4: 41eb0b30             lea.l $b30(a3), a0
00be8: 6100020e             bsr.w $df8
00bec: 41eb0b5a             lea.l $b5a(a3), a0
00bf0: 61000206             bsr.w $df8
00bf4: 41eb0b84             lea.l $b84(a3), a0
00bf8: 610001fe             bsr.w $df8
00bfc: 176b0baf0bae         move.b $baf(a3), $bae(a3)
00c02: 41eb0b30             lea.l $b30(a3), a0
00c06: 610002b0             bsr.w $eb8
00c0a: 3740117c             move.w d0, $117c(a3)
00c0e: 17400fd0             move.b d0, $fd0(a3)
00c12: 176b117c0fd1         move.b $117c(a3), $fd1(a3)
00c18: 04010001             subi.b #$1, d1
00c1c: 6402                 bcc.b $c20
00c1e: 4201                 clr.b d1
00c20: 17410fd8             move.b d1, $fd8(a3)
00c24: 41eb0b5a             lea.l $b5a(a3), a0
00c28: 6100028e             bsr.w $eb8
00c2c: 3740117c             move.w d0, $117c(a3)
00c30: 17400fd2             move.b d0, $fd2(a3)
00c34: 176b117c0fd3         move.b $117c(a3), $fd3(a3)
00c3a: 04010001             subi.b #$1, d1
00c3e: 6402                 bcc.b $c42
00c40: 4201                 clr.b d1
00c42: 17410fd9             move.b d1, $fd9(a3)
00c46: 41eb0b84             lea.l $b84(a3), a0
00c4a: 6100026c             bsr.w $eb8
00c4e: 3740117c             move.w d0, $117c(a3)
00c52: 17400fd4             move.b d0, $fd4(a3)
00c56: 176b117c0fd5         move.b $117c(a3), $fd5(a3)
00c5c: 04010001             subi.b #$1, d1
00c60: 6402                 bcc.b $c64
00c62: 4201                 clr.b d1
00c64: 17410fda             move.b d1, $fda(a3)
00c68: 176b0bb10fd6         move.b $bb1(a3), $fd6(a3)
00c6e: 4a2b0135             tst.b $135(a3)
00c72: 6600ff40             bne.w $bb4
00c76: 13fc0007ffff8800     move.b #$7, $ffff8800.l
00c7e: 1039ffff8800         move.b $ffff8800.l, d0
00c84: 020000c0             andi.b #$c0, d0
00c88: 022b003f0fd7         andi.b #$3f, $fd7(a3)
00c8e: 812b0fd7             or.b d0, $fd7(a3)
00c92: 41eb0fdb             lea.l $fdb(a3), a0
00c96: 303c000a             move.w #$a, d0
00c9a: 13c0ffff8800         move.b d0, $ffff8800.l
00ca0: 13e0ffff8802         move.b -(a0), $ffff8802.l
00ca6: 51c8fff2             dbra d0, $c9a
00caa: 6000ff08             bra.w $bb4
00cae: 47faf350             lea.l $0(pc), a3
00cb2: 51eb0135             sf.b $135(a3)
00cb6: 13fc0000fffffa19     move.b #$0, $fffffa19.l
00cbe: 4e75                 rts 
00cc0: 47faf33e             lea.l $0(pc), a3
00cc4: 422b117a             clr.b $117a(a3)
00cc8: 40e7                 move.w sr, -(a7)
00cca: 46fc2700             move.w #$2700, sr
00cce: 13fc0007ffff8800     move.b #$7, $ffff8800.l
00cd6: 1239ffff8800         move.b $ffff8800.l, d1
00cdc: 0001003f             ori.b #$3f, d1
00ce0: 303c000a             move.w #$a, d0
00ce4: 13c0ffff8800         move.b d0, $ffff8800.l
00cea: 13fc0000ffff8802     move.b #$0, $ffff8802.l
00cf2: 51c8fff0             dbra d0, $ce4
00cf6: 13fc0007ffff8800     move.b #$7, $ffff8800.l
00cfe: 13c1ffff8802         move.b d1, $ffff8802.l
00d04: 46df                 move.w (a7)+, sr
00d06: 4e75                 rts 
00d08: 0df20dd4             bset.b d6, (invalid.w)
00d0c: 0dda                 bset.b d6, (a2)+
00d0e: 0de2                 bset.b d6, -(a2)
00d10: 0d9e                 bclr.b d6, (a6)+
00d12: 0dcc0dc6             movep.l d6, $dc6(a4)
00d16: 0d2e0db8             btst.l d6, $db8(a6)
00d1a: 0db20d700d540d8a     bclr.b d6, $d540d8a(a2, invalid.w)
00d22: 0dea0d28             bset.b d6, $d28(a2)
00d26: 0df6588f             bset.b d6, -$71(a6, d5.l)
00d2a: 6000ff94             bra.w $cc0
00d2e: 30280008             move.w $8(a0), d0
00d32: 34680006             movea.w $6(a0), a2
00d36: d4c0                 adda.w d0, a2
00d38: 5440                 addq.w #$2, d0
00d3a: 4a73a000             tst.w (a3, a2.w)
00d3e: 6606                 bne.b $d46
00d40: 34680006             movea.w $6(a0), a2
00d44: 7002                 moveq #$2, d0
00d46: 3273a000             movea.w (a3, a2.w), a1
00d4a: d3cb                 adda.l a3, a1
00d4c: 31400008             move.w d0, $8(a0)
00d50: 600000b4             bra.w $e06
00d54: 10280028             move.b $28(a0), d0
00d58: 1200                 move.b d0, d1
00d5a: 02000007             andi.b #$7, d0
00d5e: 142b0bb2             move.b $bb2(a3), d2
00d62: b500                 eor.b d2, d0
00d64: c001                 and.b d1, d0
00d66: b500                 eor.b d2, d0
00d68: 17400bb2             move.b d0, $bb2(a3)
00d6c: 60000098             bra.w $e06
00d70: 10280028             move.b $28(a0), d0
00d74: 1200                 move.b d0, d1
00d76: 02000038             andi.b #$38, d0
00d7a: 142b0bb2             move.b $bb2(a3), d2
00d7e: b500                 eor.b d2, d0
00d80: c001                 and.b d1, d0
00d82: b500                 eor.b d2, d0
00d84: 17400bb2             move.b d0, $bb2(a3)
00d88: 607c                 bra.b $e06
00d8a: 10280028             move.b $28(a0), d0
00d8e: 0a0000ff             eori.b #$ff, d0
00d92: 142b0bb2             move.b $bb2(a3), d2
00d96: c002                 and.b d2, d0
00d98: c12b0bb2             and.b d0, $bb2(a3)
00d9c: 6068                 bra.b $e06
00d9e: 4268000a             clr.w $a(a0)
00da2: 08e800020000         bset.b #$2, $0(a0)
00da8: 11590014             move.b (a1)+, $14(a0)
00dac: 11590015             move.b (a1)+, $15(a0)
00db0: 6054                 bra.b $e06
00db2: 1759117b             move.b (a1)+, $117b(a3)
00db6: 604e                 bra.b $e06
00db8: 11590025             move.b (a1)+, $25(a0)
00dbc: 11510024             move.b (a1), $24(a0)
00dc0: 11590026             move.b (a1)+, $26(a0)
00dc4: 6040                 bra.b $e06
00dc6: 08e800070000         bset.b #$7, $0(a0)
00dcc: 08e800030000         bset.b #$3, $0(a0)
00dd2: 6032                 bra.b $e06
00dd4: 42280027             clr.b $27(a0)
00dd8: 602c                 bra.b $e06
00dda: 117c00400027         move.b #$40, $27(a0)
00de0: 6024                 bra.b $e06
00de2: 117c00c00027         move.b #$c0, $27(a0)
00de8: 601c                 bra.b $e06
00dea: 08e800010000         bset.b #$1, $0(a0)
00df0: 6014                 bra.b $e06
00df2: 4228001a             clr.b $1a(a0)
00df6: 602a                 bra.b $e22
00df8: 53280017             subq.b #$1, $17(a0)
00dfc: 6630                 bne.b $e2e
00dfe: 42280000             clr.b $0(a0)
00e02: 22680002             movea.l $2(a0), a1
00e06: 7000                 moveq #$0, d0
00e08: 1019                 move.b (a1)+, d0
00e0a: 6b40                 bmi.b $e4c
00e0c: 11400019             move.b d0, $19(a0)
00e10: 24680020             movea.l $20(a0), a2
00e14: 214a001c             move.l a2, $1c(a0)
00e18: 1152001a             move.b (a2), $1a(a0)
00e1c: 11680016001b         move.b $16(a0), $1b(a0)
00e22: 116800180017         move.b $18(a0), $17(a0)
00e28: 21490002             move.l a1, $2(a0)
00e2c: 4e75                 rts 
00e2e: 082800030000         btst.b #$3, $0(a0)
00e34: 6602                 bne.b $e38
00e36: 4e75                 rts 
00e38: 082800070000         btst.b #$7, $0(a0)
00e3e: 6706                 beq.b $e46
00e40: 52280019             addq.b #$1, $19(a0)
00e44: 4e75                 rts 
00e46: 53280019             subq.b #$1, $19(a0)
00e4a: 4e75                 rts 
00e4c: b03c00a0             cmp.b #$a0, d0
00e50: 6554                 bcs.b $ea6
00e52: 06000020             addi.b #$20, d0
00e56: 652c                 bcs.b $e84
00e58: 06000010             addi.b #$10, d0
00e5c: 6530                 bcs.b $e8e
00e5e: 06000020             addi.b #$20, d0
00e62: 650a                 bcs.b $e6e
00e64: 06000011             addi.b #$11, d0
00e68: 17400baf             move.b d0, $baf(a3)
00e6c: 6098                 bra.b $e06
00e6e: e308                 lsl.b #$1, d0
00e70: 45eb109c             lea.l $109c(a3), a2
00e74: 34720000             movea.w (a2, d0.w), a2
00e78: d5cb                 adda.l a3, a2
00e7a: 214a0010             move.l a2, $10(a0)
00e7e: 214a000c             move.l a2, $c(a0)
00e82: 6082                 bra.b $e06
00e84: 5200                 addq.b #$1, d0
00e86: 11400018             move.b d0, $18(a0)
00e8a: 6000ff7a             bra.w $e06
00e8e: e348                 lsl.w #$1, d0
00e90: 45eb10ec             lea.l $10ec(a3), a2
00e94: 34720000             movea.w (a2, d0.w), a2
00e98: d5cb                 adda.l a3, a2
00e9a: 214a0020             move.l a2, $20(a0)
00e9e: 11620016             move.b -(a2), $16(a0)
00ea2: 6000ff62             bra.w $e06
00ea6: 0240007f             andi.w #$7f, d0
00eaa: e348                 lsl.w #$1, d0
00eac: 45eb0d08             lea.l $d08(a3), a2
00eb0: 34720000             movea.w (a2, d0.w), a2
00eb4: 4ef3a000             jmp (a3, a2.w)
00eb8: 1e280000             move.b $0(a0), d7
00ebc: 5328001b             subq.b #$1, $1b(a0)
00ec0: 6416                 bcc.b $ed8
00ec2: 11680016001b         move.b $16(a0), $1b(a0)
00ec8: 2468001c             movea.l $1c(a0), a2
00ecc: 101a                 move.b (a2)+, d0
00ece: 6b08                 bmi.b $ed8
00ed0: 1140001a             move.b d0, $1a(a0)
00ed4: 214a001c             move.l a2, $1c(a0)
00ed8: 10280019             move.b $19(a0), d0
00edc: d02b117b             add.b $117b(a3), d0
00ee0: 22680010             movea.l $10(a0), a1
00ee4: 1219                 move.b (a1)+, d1
00ee6: 6a08                 bpl.b $ef0
00ee8: 2268000c             movea.l $c(a0), a1
00eec: 0201007f             andi.b #$7f, d1
00ef0: 21490010             move.l a1, $10(a0)
00ef4: d001                 add.b d1, d0
00ef6: d000                 add.b d0, d0
00ef8: 7200                 moveq #$0, d1
00efa: 1200                 move.b d0, d1
00efc: 43eb0fdc             lea.l $fdc(a3), a1
00f00: 30311000             move.w (a1, d1.w), d0
00f04: 1c280027             move.b $27(a0), d6
00f08: 08060006             btst.b #$6, d6
00f0c: 675c                 beq.b $f6a
00f0e: 1a01                 move.b d1, d5
00f10: 18280024             move.b $24(a0), d4
00f14: e30c                 lsl.b #$1, d4
00f16: 12280026             move.b $26(a0), d1
00f1a: 08060007             btst.b #$7, d6
00f1e: 6706                 beq.b $f26
00f20: 08070000             btst.b #$0, d7
00f24: 662a                 bne.b $f50
00f26: 08060005             btst.b #$5, d6
00f2a: 6610                 bne.b $f3c
00f2c: 92280025             sub.b $25(a0), d1
00f30: 641a                 bcc.b $f4c
00f32: 08e800050027         bset.b #$5, $27(a0)
00f38: 7200                 moveq #$0, d1
00f3a: 6010                 bra.b $f4c
00f3c: d2280025             add.b $25(a0), d1
00f40: b204                 cmp.b d4, d1
00f42: 6508                 bcs.b $f4c
00f44: 08a800050027         bclr.b #$5, $27(a0)
00f4a: 1204                 move.b d4, d1
00f4c: 11410026             move.b d1, $26(a0)
00f50: e20c                 lsr.b #$1, d4
00f52: 9204                 sub.b d4, d1
00f54: 6404                 bcc.b $f5a
00f56: 04410100             subi.w #$100, d1
00f5a: 060500a0             addi.b #$a0, d5
00f5e: 6508                 bcs.b $f68
00f60: e349                 lsl.w #$1, d1
00f62: 06050018             addi.b #$18, d5
00f66: 64f8                 bcc.b $f60
00f68: d041                 add.w d1, d0
00f6a: 0a070001             eori.b #$1, d7
00f6e: 11470000             move.b d7, $0(a0)
00f72: 08070002             btst.b #$2, d7
00f76: 6724                 beq.b $f9c
00f78: 18280015             move.b $15(a0), d4
00f7c: 5304                 subq.b #$1, d4
00f7e: 6618                 bne.b $f98
00f80: 4246                 clr.w d6
00f82: 1c280014             move.b $14(a0), d6
00f86: 6a04                 bpl.b $f8c
00f88: 0646ff00             addi.w #$ff00, d6
00f8c: dc68000a             add.w $a(a0), d6
00f90: 3146000a             move.w d6, $a(a0)
00f94: d046                 add.w d6, d0
00f96: 6004                 bra.b $f9c
00f98: 11440015             move.b d4, $15(a0)
00f9c: 0a0700ff             eori.b #$ff, d7
00fa0: 162b0bb2             move.b $bb2(a3), d3
00fa4: 02070003             andi.b #$3, d7
00fa8: 6610                 bne.b $fba
00faa: 162b0bb0             move.b $bb0(a3), d3
00fae: 0a030008             eori.b #$8, d3
00fb2: 17430bb1             move.b d3, $bb1(a3)
00fb6: 163c0007             move.b #$7, d3
00fba: 142b0fd7             move.b $fd7(a3), d2
00fbe: b503                 eor.b d2, d3
00fc0: c6280028             and.b $28(a0), d3
00fc4: b503                 eor.b d2, d3
00fc6: 17430fd7             move.b d3, $fd7(a3)
00fca: 1228001a             move.b $1a(a0), d1
00fce: 4e75                 rts 
00fd0: 00000000             ori.b #$0, d0
00fd4: 0000003f             ori.b #$3f, d0
00fd8: 0f0f0f00             movep.w $f00(a7), d7
00fdc: 0eee dc.w
00fde: 0e17 dc.w
00fe0: 0d4d0c8e             movep.l $c8e(a5), d6
00fe4: 0bd9                 bset.b d5, (a1)+
00fe6: 0b2f0a8e             btst.l d5, $a8e(a7)
00fea: 09f7096708e0         bset.b d4, ([$8e0, a7])
00ff0: 0861 dc.w
00ff2: 07e80777             bset.b d3, $777(a0)
00ff6: 070b06a6             movep.w $6a6(a3), d3
00ffa: 064705ec             addi.w #$5ec, d7
00ffe: 0597                 bclr.b d2, (a7)
