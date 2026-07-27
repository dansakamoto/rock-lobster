;  
;  Rock Lobster!
;  The Game
;
;  This program implements a simple one player game on the IBM PC.
;  Consists of side-scroller style gameplay in 0x13 VGA mode.
;
;  The goal is to get the player character, a dog, from the left side
;  of the stage to the right without getting hit by rocks being dropped
;  by the evil flying rock lobster.  Gameplay gets more difficult as
;  the elevation rises and the player therefore has less time to react
;  falling rocks
;
;  Movement/jumping is controlled via the key pad.  Pressing ESC at
;  anytime will quit back to DOS.  
;
        jmp     main
;
;
;  Background properties
;
STAGEW  EQU     320
STAGEWHALF      EQU     160
TOTALPXLS       EQU     64000
SKYC    EQU     9       ; blue sky
GRASSC  EQU     2       ; green grass
ELEVATION       DB      240 DUP(170)
        DB      60 DUP(165)
        DB      90 DUP(170)
        DB      60 DUP(155)
        DB      80 DUP(170)
        DB      100 DUP(145)
        DB      50 DUP(155)
        DB      250 DUP(130)
        DB      50 DUP(155)
        DB      60 DUP(130)
        DB      150 DUP(105)
        DB      140 DUP(90)
        DB      400 DUP(80)
        DB      10 DUP(0)
FINLOC  EQU     1420
;
;
; Rock properties
;
ROCKW   EQU     2       ; rock is 2x5
ROCKH   EQU     5
ROCKX   DW      ?
ROCKY   DB      10
ROCKSPT DW      ?
ROCKIN  DB      0
ROCKCNT DW      300
ROCKDAT DB      6 DUP(9),8,8,8,8
ROCKLIM DB      ?
UNROCKDAT       DB      10 DUP(9)
ROCKMOV DW      1
;
;
; Lobster properties
;
LOBW    EQU     30      ; lobster is 30x15
LOBH    EQU     15
LOBX    DW      150
LOBY    DB      10
LOBDIR  DB      1       ; 1 = right, 0 = left
LOBDAT  db      46 dup(9),12,2 dup(9),4 dup(12),24 dup(9),7 dup(12),23 dup(9)
        db      5 dup(12),18 dup(9),4 dup(12),2 dup(9),5 dup(12),17 dup(9)
        db      13 dup(12),17 dup(9),12,9,13 dup(12),14 dup(9)
        db      18 dup(12),12 dup(9)
        db      6 dup(12),9,7 dup(12),9,2 dup(12),12 dup(9),4 dup(12),3 dup(9)
        db      3 dup(12),9,5 dup(12),14 dup(9),4 dup(12),3 dup(9),2 dup(12)
        db      2 dup(9),5 dup(12),14 dup(9),5 dup(12),4 dup(9),12,9,5 dup(12)
        db      14 dup(9),6 dup(12),9,8 dup(12),16 dup(9),4 dup(12),2 dup(9)
        db      7 dup(12),24 dup(9),4 dup(12),12 dup(9)
;
FIHYW   EQU     25
FIHYH   EQU     55
FIHYDAT DB      1375 DUP(4);
;
;
; Dog properties
;
DOGW    EQU     40      ; dog is 40x30
DOGH    EQU     30
DOGX    DW      25     ; dog location
DOGY    DB      ?
JMPSTATE        DB      0
DOGELEV DB      170
JUMPH   EQU     5
CURLOC  DW      0
DOGDIR  DB      1       ; 1 = right, 0 = left
;
DOGDAT  db      32 dup(9),2 dup(6),38 dup(9),2 dup(6),37 dup(9),3 dup(6)
        db      36 dup(9),6 dup(6),32 dup(9),9 dup(6),4 dup(9),6,25 dup(9)
        db      10 dup(6),4 dup(9),2 dup(6),23 dup(9),13 dup(6),2 dup(9)
        db      2 dup(6),22 dup(9),15 dup(6),2 dup(9),2 dup(6),14 dup(9)
        db      21 dup(6),3 dup(9),3 dup(6),8 dup(9),20 dup(6),3 dup(9)
        db      2 dup(6),4 dup(9),30 dup(6),11 dup(9),28 dup(6),13 dup(9)
        db      27 dup(6),17 dup(9),22 dup(6),17 dup(9),23 dup(6),16 dup(9)
        db      24 dup(6),16 dup(9),23 dup(6),17 dup(9),25 dup(6),15 dup(9)
        db      25 dup(6),14 dup(9),5 dup(6),9,4 dup(6),6 dup(9),11 dup(6)
        db      12 dup(9),5 dup(6),2 dup(9),3 dup(6),8 dup(9),5 dup(6)
        db      9,5 dup(6),11 dup(9),4 dup(6),2 dup(9),3 dup(6),10 dup(9)
        db      4 dup(6),3 dup(9),3 dup(6),10 dup(9),3 dup(6),3 dup(9)
        db      3 dup(6),11 dup(9),4 dup(6),4 dup(9),3 dup(6),8 dup(9)
        db      3 dup(6),4 dup(9),2 dup(6),12 dup(9),4 dup(6),5 dup(9)
        db      3 dup(6),7 dup(9),2 dup(6),6 dup(9),6,12 dup(9),4 dup(6)
        db      6 dup(9),4 dup(6),5 dup(9),6,7 dup(9),2 dup(6),11 dup(9)
        db      4 dup(6),7 dup(9),4 dup(6),4 dup(9),6,8 dup(9),2 dup(6)
        db      11 dup(9),3 dup(6),8 dup(9),4 dup(6),2 dup(9),2 dup(6)
        db      9 dup(9),6,11 dup(9),3 dup(6),9 dup(9),4 dup(6),2 dup(9)
        db      2 dup(6),20 dup(9),4 dup(6),37 dup(9),3 dup(6),12 dup(9)
;
DOGDAT2 db      6 dup(9),2 dup(6),38 dup(9),2 dup(6),38 dup(9),3 dup(6)
        db      35 dup(9),6 dup(6),33 dup(9),9 dup(6),31 dup(9),10 dup(6)
        db      25 dup(9),6,2 dup(9),13 dup(6),23 dup(9),2 dup(6),9,15 dup(6)
        db      22 dup(9),2 dup(6),2 dup(9),21 dup(6),14 dup(9),2 dup(6)
        db      4 dup(9),2 dup(6),3 dup(9),20 dup(6),8 dup(9),3 dup(6)
        db      10 dup(9),30 dup(6),11 dup(9),28 dup(6),12 dup(9),27 dup(6)
        db      14 dup(9),22 dup(6),18 dup(9),23 dup(6),17 dup(9),24 dup(6)
        db      17 dup(9),23 dup(6),15 dup(9),25 dup(6),15 dup(9),25 dup(6)
        db      14 dup(9),11 dup(6),6 dup(9),4 dup(6),9,5 dup(6),12 dup(9)
        db      5 dup(6),9,5 dup(6),8 dup(9),3 dup(6),2 dup(9),5 dup(6)
        db      11 dup(9),3 dup(6),3 dup(9),4 dup(6),10 dup(9),3 dup(6)
        db      2 dup(9),4 dup(6),10 dup(9),3 dup(6),4 dup(9),4 dup(6)
        db      11 dup(9),3 dup(6),3 dup(9),3 dup(6),8 dup(9),3 dup(6)
        db      5 dup(9),4 dup(6),12 dup(9),2 dup(6),4 dup(9),3 dup(6)
        db      5 dup(9),4 dup(6),6 dup(9),4 dup(6),12 dup(9),6,6 dup(9)
        db      2 dup(6),4 dup(9),4 dup(6),7 dup(9),4 dup(6),11 dup(9)
        db      2 dup(6),7 dup(9),6,3 dup(9),4 dup(6),8 dup(9),3 dup(6)
        db      11 dup(9),2 dup(6),8 dup(9),6,2 dup(9),4 dup(6),9 dup(9)
        db      3 dup(6),11 dup(9),6,9 dup(9),2 dup(6),13 dup(9),4 dup(6)
        db      20 dup(9),2 dup(6),14 dup(9),3 dup(6),25 dup(9)
;
;
;
;
TITW    EQU     100
TITH    EQU     66
TITX    EQU     110
TITY    EQU     67
TITDAT  db      402 dup(9),5 dup(15),2 dup(9),6 dup(15),9,15,4 dup(9)
        db      15,2 dup(9),4 dup(15),2 dup(9),5 dup(15),2 dup(9)
        db      6 dup(15),8 dup(9),6 dup(15),9,15,4 dup(9),15,9,6 dup(15)
        db      31 dup(9),15,4 dup(9),15,9,15,6 dup(9),15,4 dup(9)
        db      15,9,15,4 dup(9),15,9,15,4 dup(9),15,9,15,15 dup(9),15
        db      4 dup(9),15,4 dup(9),15,9,15,36 dup(9),15,4 dup(9)
        db      15,9,15,6 dup(9),15,4 dup(9),15,9,15,4 dup(9),15,9,15
        db      4 dup(9),15,9,15,15 dup(9),15,4 dup(9),15,4 dup(9)
        db      15,9,15,36 dup(9),5 dup(15),2 dup(9),4 dup(15),3 dup(9)
        db      15,2 dup(9),15,9,15,9,6 dup(15),9,5 dup(15),2 dup(9)
        db      4 dup(15),12 dup(9),15,4 dup(9),6 dup(15),9,4 dup(15)
        db      33 dup(9),15,4 dup(9),15,9,15,6 dup(9),15,2 dup(9)
        db      15,9,15,9,15,4 dup(9),15,9,15,2 dup(9),15,3 dup(9),15
        db      15 dup(9),15,4 dup(9),15,4 dup(9),15,9,15,36 dup(9)
        db      6 dup(15),9,6 dup(15),9,6 dup(15),9,15,4 dup(9),15
        db      9,15,3 dup(9),15,2 dup(9),6 dup(15),10 dup(9),15,4 dup(9)
        db      15,4 dup(9),15,9,6 dup(15),431 dup(9),5 dup(15),3 dup(9)
        db      4 dup(15),3 dup(9),5 dup(15),9,15,3 dup(9),2 dup(15)
        db      8 dup(9),15,7 dup(9),4 dup(15),2 dup(9),5 dup(15)
        db      3 dup(9),5 dup(15),9,6 dup(15),9,6 dup(15),9,5 dup(15)
        db      2 dup(9),15,15 dup(9),15,4 dup(9),15,9,15,4 dup(9)
        db      15,9,15,6 dup(9),15,2 dup(9),15,10 dup(9),15,6 dup(9)
        db      15,4 dup(9),15,9,15,4 dup(9),15,9,15,8 dup(9),15,4 dup(9)
        db      15,6 dup(9),15,4 dup(9),15,9,15,15 dup(9),15,4 dup(9)
        db      15,9,15,4 dup(9),15,9,15,6 dup(9),15,9,15,11 dup(9),15
        db      6 dup(9),15,4 dup(9),15,9,15,4 dup(9),15,9,15,8 dup(9)
        db      15,4 dup(9),15,6 dup(9),15,4 dup(9),15,9,15,15 dup(9)
        db      5 dup(15),2 dup(9),15,4 dup(9),15,9,15,6 dup(9),3 dup(15)
        db      11 dup(9),15,6 dup(9),15,4 dup(9),15,9,5 dup(15),2 dup(9)
        db      5 dup(15),4 dup(9),15,4 dup(9),4 dup(15),3 dup(9)
        db      5 dup(15),2 dup(9),15,15 dup(9),15,2 dup(9),15,3 dup(9)
        db      15,4 dup(9),15,9,15,6 dup(9),15,2 dup(9),15,10 dup(9)
        db      15,6 dup(9),15,4 dup(9),15,9,15,4 dup(9),15,6 dup(9)
        db      15,3 dup(9),15,4 dup(9),15,6 dup(9),15,2 dup(9),15
        db      19 dup(9),15,3 dup(9),15,2 dup(9),5 dup(15),2 dup(9)
        db      6 dup(15),9,15,3 dup(9),2 dup(15),8 dup(9),6 dup(15)
        db      9,5 dup(15),2 dup(9),6 dup(15),9,6 dup(15),3 dup(9)
        db      15,4 dup(9),6 dup(15),9,15,3 dup(9),15,2 dup(9),15
        db      1246 dup(9),15,99 dup(9),15,99 dup(9),15,26 dup(9),15,43 dup(9)
        db      2 dup(15),3 dup(9),15,9,15,9,15,9,15,2 dup(9),2 dup(15)
        db      3 dup(9),15,3 dup(9),15,5 dup(9),15,2 dup(9),15,3 dup(9)
        db      2 dup(15),3 dup(9),15,2 dup(9),15,3 dup(9),3 dup(15)
        db      4 dup(9),4 dup(15),2 dup(9),2 dup(15),6 dup(9)
        db      3 dup(15),9,2 dup(15),4 dup(9),2 dup(15),3 dup(9)
        db      15,2 dup(9),15,3 dup(9),2 dup(15),9 dup(9),15,2 dup(9)
        db      2 dup(15),2 dup(9),2 dup(15),2 dup(9),15,2 dup(9)
        db      15,2 dup(9),15,9,15,9,15,5 dup(9),15,9,15,3 dup(9),15
        db      2 dup(9),15,2 dup(9),15,2 dup(9),15,2 dup(9),15,8 dup(9)
        db      15,3 dup(9),15,2 dup(9),15,5 dup(9),15,2 dup(9),15
        db      2 dup(9),15,2 dup(9),15,2 dup(9),15,2 dup(9),15,2 dup(9)
        db      15,2 dup(9),15,2 dup(9),15,6 dup(9),3 dup(15),2 dup(9)
        db      15,3 dup(9),15,3 dup(9),15,2 dup(9),15,2 dup(9),15
        db      9,15,9,15,5 dup(9),2 dup(15),4 dup(9),4 dup(15),2 dup(9)
        db      15,2 dup(9),15,3 dup(9),2 dup(15),6 dup(9),15,3 dup(9)
        db      15,2 dup(9),15,5 dup(9),15,2 dup(9),15,2 dup(9),15
        db      2 dup(9),15,2 dup(9),15,2 dup(9),15,2 dup(9),15,2 dup(9)
        db      4 dup(15),5 dup(9),15,2 dup(9),15,2 dup(9),15,3 dup(9)
        db      15,3 dup(9),15,2 dup(9),15,3 dup(9),15,9,15,6 dup(9)
        db      15,9,15,3 dup(9),15,6 dup(9),2 dup(15),6 dup(9),15
        db      5 dup(9),15,3 dup(9),15,2 dup(9),15,5 dup(9),15,2 dup(9)
        db      15,2 dup(9),15,2 dup(9),15,2 dup(9),15,3 dup(9),2 dup(15)
        db      3 dup(9),15,9 dup(9),3 dup(15),2 dup(9),15,3 dup(9)
        db      15,4 dup(9),2 dup(15),4 dup(9),15,9,15,6 dup(9),15
        db      2 dup(9),15,3 dup(9),3 dup(15),4 dup(9),15,3 dup(9)
        db      3 dup(15),7 dup(9),2 dup(15),2 dup(9),2 dup(15)
        db      6 dup(9),15,2 dup(9),15,2 dup(9),15,3 dup(9),2 dup(15)
        db      4 dup(9),2 dup(15),4 dup(9),3 dup(15),48 dup(9)
        db      15,99 dup(9),15,302 dup(9),15,74 dup(9),15,27 dup(9),15
        db      51 dup(9),2 dup(15),4 dup(9),3 dup(15),3 dup(9)
        db      3 dup(15),4 dup(9),4 dup(15),2 dup(9),2 dup(15)
        db      7 dup(9),3 dup(15),2 dup(9),15,2 dup(9),15,2 dup(9)
        db      15,9,4 dup(15),48 dup(9),15,2 dup(9),15,2 dup(9),15
        db      5 dup(9),15,8 dup(9),15,3 dup(9),15,2 dup(9),15,5 dup(9)
        db      15,2 dup(9),15,2 dup(9),15,2 dup(9),15,2 dup(9),15
        db      2 dup(9),15,50 dup(9),4 dup(15),3 dup(9),2 dup(15)
        db      3 dup(9),15,8 dup(9),15,3 dup(9),15,2 dup(9),15,5 dup(9)
        db      15,2 dup(9),15,2 dup(9),15,2 dup(9),15,2 dup(9),15
        db      2 dup(9),15,50 dup(9),15,8 dup(9),15,2 dup(9),15,8 dup(9)
        db      15,3 dup(9),15,2 dup(9),15,5 dup(9),15,2 dup(9),15
        db      2 dup(9),15,2 dup(9),15,2 dup(9),15,2 dup(9),15,51 dup(9)
        db      3 dup(15),2 dup(9),3 dup(15),4 dup(9),3 dup(15)
        db      6 dup(9),2 dup(15),2 dup(9),2 dup(15),7 dup(9)
        db      3 dup(15),3 dup(9),3 dup(15),2 dup(9),15,3 dup(9)
        db      2 dup(15),85 dup(9),15,99 dup(9),15,183 dup(9),15,99 dup(9)
        db      15,99 dup(9),15,20 dup(9),15,18 dup(9),15,13 dup(9),15
        db      25 dup(9),2 dup(15),3 dup(9),3 dup(15),3 dup(9)
        db      15,2 dup(9),15,5 dup(9),15,2 dup(9),15,3 dup(9),2 dup(15)
        db      3 dup(9),15,2 dup(9),15,4 dup(9),4 dup(15),2 dup(9)
        db      2 dup(15),7 dup(9),3 dup(15),9,4 dup(15),2 dup(9)
        db      2 dup(15),3 dup(9),15,9,5 dup(15),25 dup(9),15,2 dup(9)
        db      15,2 dup(9),15,2 dup(9),15,2 dup(9),15,5 dup(9),15
        db      9,15,3 dup(9),15,2 dup(9),15,2 dup(9),15,2 dup(9)
        db      15,5 dup(9),15,3 dup(9),15,2 dup(9),15,5 dup(9),15
        db      5 dup(9),15,6 dup(9),15,2 dup(9),2 dup(15),2 dup(9)
        db      15,25 dup(9),3 dup(15),2 dup(9),15,2 dup(9),15,2 dup(9)
        db      15,2 dup(9),15,5 dup(9),2 dup(15),4 dup(9),4 dup(15)
        db      2 dup(9),15,2 dup(9),15,5 dup(9),15,3 dup(9),15,2 dup(9)
        db      15,6 dup(9),2 dup(15),3 dup(9),15,4 dup(9),3 dup(15)
        db      2 dup(9),15,3 dup(9),15,24 dup(9),15,2 dup(9),15,2 dup(9)
        db      15,2 dup(9),15,3 dup(9),2 dup(15),6 dup(9),15,9,15
        db      3 dup(9),15,6 dup(9),2 dup(15),6 dup(9),15,3 dup(9)
        db      15,2 dup(9),15,8 dup(9),15,2 dup(9),15,3 dup(9),15
        db      2 dup(9),15,2 dup(9),15,3 dup(9),15,25 dup(9),3 dup(15)
        db      2 dup(9),15,2 dup(9),15,4 dup(9),15,6 dup(9),15,2 dup(9)
        db      15,3 dup(9),3 dup(15),4 dup(9),15,7 dup(9),2 dup(15)
        db      2 dup(9),2 dup(15),6 dup(9),3 dup(15),4 dup(9)
        db      2 dup(15),2 dup(9),3 dup(15),2 dup(9),15,4 dup(9)
        db      2 dup(15),35 dup(9),15,20 dup(9),15,78 dup(9),15,20 dup(9)
        db      15,262 dup(9)
;
;
;
WINDAT  db      902 dup(9),2 dup(15),23 dup(9),2 dup(15),4 dup(9)
        db      26 dup(15),6 dup(9),2 dup(15),22 dup(9),3 dup(15)
        db      4 dup(9),2 dup(15),4 dup(9),2 dup(15),23 dup(9)
        db      2 dup(15),4 dup(9),26 dup(15),6 dup(9),2 dup(15)
        db      22 dup(9),3 dup(15),4 dup(9),2 dup(15),4 dup(9)
        db      2 dup(15),23 dup(9),2 dup(15),4 dup(9),26 dup(15)
        db      6 dup(9),2 dup(15),22 dup(9),3 dup(15),4 dup(9)
        db      2 dup(15),4 dup(9),2 dup(15),23 dup(9),2 dup(15)
        db      15 dup(9),2 dup(15),19 dup(9),2 dup(15),22 dup(9)
        db      3 dup(15),4 dup(9),2 dup(15),4 dup(9),2 dup(15)
        db      23 dup(9),2 dup(15),15 dup(9),2 dup(15),19 dup(9)
        db      5 dup(15),19 dup(9),3 dup(15),4 dup(9),2 dup(15)
        db      4 dup(9),2 dup(15),23 dup(9),2 dup(15),15 dup(9)
        db      2 dup(15),19 dup(9),5 dup(15),19 dup(9),3 dup(15)
        db      4 dup(9),2 dup(15),4 dup(9),2 dup(15),23 dup(9)
        db      2 dup(15),15 dup(9),2 dup(15),19 dup(9),5 dup(15)
        db      19 dup(9),3 dup(15),4 dup(9),2 dup(15),4 dup(9)
        db      2 dup(15),23 dup(9),2 dup(15),15 dup(9),2 dup(15)
        db      19 dup(9),2 dup(15),3 dup(9),2 dup(15),17 dup(9)
        db      3 dup(15),4 dup(9),2 dup(15),4 dup(9),2 dup(15)
        db      23 dup(9),2 dup(15),15 dup(9),2 dup(15),19 dup(9)
        db      2 dup(15),3 dup(9),2 dup(15),17 dup(9),3 dup(15)
        db      4 dup(9),2 dup(15),4 dup(9),2 dup(15),23 dup(9)
        db      2 dup(15),15 dup(9),2 dup(15),19 dup(9),2 dup(15)
        db      3 dup(9),2 dup(15),17 dup(9),3 dup(15),4 dup(9)
        db      2 dup(15),4 dup(9),2 dup(15),23 dup(9),2 dup(15)
        db      15 dup(9),2 dup(15),19 dup(9),2 dup(15),5 dup(9)
        db      2 dup(15),15 dup(9),3 dup(15),4 dup(9),2 dup(15)
        db      4 dup(9),2 dup(15),23 dup(9),2 dup(15),15 dup(9)
        db      2 dup(15),19 dup(9),2 dup(15),5 dup(9),2 dup(15)
        db      15 dup(9),3 dup(15),4 dup(9),2 dup(15),4 dup(9)
        db      2 dup(15),23 dup(9),2 dup(15),15 dup(9),2 dup(15)
        db      19 dup(9),2 dup(15),5 dup(9),2 dup(15),15 dup(9)
        db      3 dup(15),4 dup(9),2 dup(15),4 dup(9),2 dup(15)
        db      23 dup(9),2 dup(15),15 dup(9),2 dup(15),19 dup(9)
        db      2 dup(15),7 dup(9),2 dup(15),13 dup(9),3 dup(15)
        db      4 dup(9),2 dup(15),4 dup(9),2 dup(15),23 dup(9)
        db      2 dup(15),15 dup(9),2 dup(15),19 dup(9),2 dup(15)
        db      7 dup(9),2 dup(15),13 dup(9),3 dup(15),4 dup(9)
        db      2 dup(15),4 dup(9),2 dup(15),23 dup(9),2 dup(15)
        db      15 dup(9),2 dup(15),19 dup(9),2 dup(15),7 dup(9)
        db      2 dup(15),13 dup(9),3 dup(15),4 dup(9),2 dup(15)
        db      4 dup(9),2 dup(15),23 dup(9),2 dup(15),15 dup(9)
        db      2 dup(15),19 dup(9),2 dup(15),7 dup(9),2 dup(15)
        db      13 dup(9),3 dup(15),4 dup(9),2 dup(15),4 dup(9)
        db      2 dup(15),23 dup(9),2 dup(15),15 dup(9),2 dup(15)
        db      19 dup(9),2 dup(15),9 dup(9),3 dup(15),10 dup(9)
        db      3 dup(15),4 dup(9),2 dup(15),4 dup(9),2 dup(15)
        db      23 dup(9),2 dup(15),15 dup(9),2 dup(15),19 dup(9)
        db      2 dup(15),9 dup(9),3 dup(15),10 dup(9),3 dup(15)
        db      4 dup(9),2 dup(15),4 dup(9),2 dup(15),23 dup(9)
        db      2 dup(15),15 dup(9),2 dup(15),19 dup(9),2 dup(15)
        db      9 dup(9),3 dup(15),10 dup(9),3 dup(15),4 dup(9)
        db      2 dup(15),4 dup(9),2 dup(15),12 dup(9),2 dup(15)
        db      9 dup(9),2 dup(15),15 dup(9),2 dup(15),19 dup(9)
        db      2 dup(15),12 dup(9),2 dup(15),8 dup(9),3 dup(15)
        db      4 dup(9),2 dup(15),4 dup(9),2 dup(15),12 dup(9)
        db      2 dup(15),9 dup(9),2 dup(15),15 dup(9),2 dup(15)
        db      19 dup(9),2 dup(15),12 dup(9),2 dup(15),8 dup(9)
        db      3 dup(15),4 dup(9),2 dup(15),4 dup(9),2 dup(15)
        db      12 dup(9),2 dup(15),9 dup(9),2 dup(15),15 dup(9)
        db      2 dup(15),19 dup(9),2 dup(15),12 dup(9),2 dup(15)
        db      8 dup(9),3 dup(15),4 dup(9),2 dup(15),4 dup(9)
        db      2 dup(15),12 dup(9),2 dup(15),9 dup(9),2 dup(15)
        db      15 dup(9),2 dup(15),19 dup(9),2 dup(15),12 dup(9)
        db      2 dup(15),8 dup(9),3 dup(15),10 dup(9),2 dup(15)
        db      12 dup(9),2 dup(15),9 dup(9),2 dup(15),15 dup(9)
        db      2 dup(15),19 dup(9),2 dup(15),14 dup(9),2 dup(15)
        db      6 dup(9),3 dup(15),10 dup(9),2 dup(15),12 dup(9)
        db      2 dup(15),9 dup(9),2 dup(15),15 dup(9),2 dup(15)
        db      19 dup(9),2 dup(15),14 dup(9),2 dup(15),6 dup(9)
        db      3 dup(15),10 dup(9),2 dup(15),12 dup(9),2 dup(15)
        db      9 dup(9),2 dup(15),15 dup(9),2 dup(15),19 dup(9)
        db      2 dup(15),14 dup(9),2 dup(15),6 dup(9),3 dup(15)
        db      10 dup(9),2 dup(15),12 dup(9),2 dup(15),9 dup(9)
        db      2 dup(15),15 dup(9),2 dup(15),19 dup(9),2 dup(15)
        db      16 dup(9),2 dup(15),4 dup(9),3 dup(15),10 dup(9)
        db      2 dup(15),12 dup(9),2 dup(15),9 dup(9),2 dup(15)
        db      15 dup(9),2 dup(15),19 dup(9),2 dup(15),16 dup(9)
        db      2 dup(15),4 dup(9),3 dup(15),10 dup(9),2 dup(15)
        db      12 dup(9),2 dup(15),9 dup(9),2 dup(15),15 dup(9)
        db      2 dup(15),19 dup(9),2 dup(15),16 dup(9),2 dup(15)
        db      4 dup(9),3 dup(15),10 dup(9),2 dup(15),12 dup(9)
        db      2 dup(15),9 dup(9),2 dup(15),15 dup(9),2 dup(15)
        db      19 dup(9),2 dup(15),18 dup(9),2 dup(15),2 dup(9)
        db      3 dup(15),10 dup(9),2 dup(15),12 dup(9),2 dup(15)
        db      9 dup(9),2 dup(15),15 dup(9),2 dup(15),19 dup(9)
        db      2 dup(15),18 dup(9),2 dup(15),2 dup(9),3 dup(15)
        db      10 dup(9),2 dup(15),12 dup(9),2 dup(15),9 dup(9)
        db      2 dup(15),15 dup(9),2 dup(15),19 dup(9),2 dup(15)
        db      18 dup(9),2 dup(15),2 dup(9),3 dup(15),10 dup(9)
        db      2 dup(15),12 dup(9),2 dup(15),9 dup(9),2 dup(15)
        db      15 dup(9),2 dup(15),19 dup(9),2 dup(15),20 dup(9)
        db      5 dup(15),4 dup(9),2 dup(15),6 dup(9),2 dup(15)
        db      10 dup(9),2 dup(15),7 dup(9),2 dup(15),17 dup(9)
        db      2 dup(15),19 dup(9),2 dup(15),20 dup(9),5 dup(15)
        db      4 dup(9),2 dup(15),6 dup(9),2 dup(15),10 dup(9)
        db      2 dup(15),7 dup(9),2 dup(15),17 dup(9),2 dup(15)
        db      19 dup(9),2 dup(15),20 dup(9),5 dup(15),4 dup(9)
        db      2 dup(15),6 dup(9),2 dup(15),10 dup(9),2 dup(15)
        db      7 dup(9),2 dup(15),17 dup(9),2 dup(15),19 dup(9)
        db      2 dup(15),20 dup(9),5 dup(15),4 dup(9),2 dup(15)
        db      8 dup(9),19 dup(15),8 dup(9),26 dup(15),6 dup(9)
        db      2 dup(15),22 dup(9),3 dup(15),4 dup(9),2 dup(15)
        db      8 dup(9),19 dup(15),8 dup(9),26 dup(15),6 dup(9)
        db      2 dup(15),22 dup(9),3 dup(15),4 dup(9),2 dup(15)
        db      8 dup(9),19 dup(15),8 dup(9),26 dup(15),6 dup(9)
        db      2 dup(15),22 dup(9),3 dup(15),4 dup(9),2 dup(15)
        db      1702 dup(9)
;
;  Count lives
;
LIVES   DB      3
;
;  Initial notes of Rock Lobster
;  See TUNE routine for definition of the format of this list
;
ROCKLOB1        DW      26,262,6,0
        DW      26,294,6,0
        DW      26,311,6,0
        DW      10,294,6,0
        DW      10,262,6,0
        DW      10,420,6,0
        DW      10,350,6,0
        DW      10,420,6,0
        DW      36,390,6,0
;        DW      10,0,6,0
;        DW      10,390,6,0
;        DW      26,262,6,0
;        DW      26,294,6,0
;        DW      26,311,6,0
;        DW      10,294,6,0
;        DW      10,262,6,0
;        DW      10,420,6,0
;        DW      10,350,6,0
;        DW      10,420,6,0
;        DW      36,390,6,0
        DW      0
;
;  Here is the main program. We use a top down approach in which
;  the functions are distributed to lower level modules. The first step
;  is to initialize the screen (playing field and wall display).
;
MAIN:   CALL    INIT
;
        CALL  PAINT          ; initialize screen
        CALL    TITLE
MAIN1:  CALL    PAINT
        CALL    PLAY            ; play one round
;
        CALL    NEGGY
        LEA     SI, ROCKLOB1
        CALL    TUNE
        SUB     LIVES, 1
        JNZ     MAIN1
;
CLEANUP:        CALL    ABRT
;
;
;
TITLE   PROC
        PUSH    AX
        PUSH    BX
        PUSH    CX
        PUSH    DX
;
        MOV     AL, TITY
        MOV     BL, STAGEWHALF
        MUL     BL
        SHL     AX, 1
        ADD     AX, TITX
        MOV     DI, AX
        MOV     BX, 0
;
        MOV     AL, TITDAT[BX]
;
        MOV     DL, TITH
TI1:    MOV     CL, TITW
TI2:    STOSB
        INC     BX
        MOV     AL, TITDAT[BX]
        CMP     AL, 0
        JNE     TI2A
        MOV     AL, SKYC
TI2A:   LOOP    TI2
        SUB     DL, 1
        JZ      TI3
        ADD     DI, STAGEW
        SUB     DI, TITW
        JMP     TI1
;
;
TI3:    MOV     AH, 1   ; check for button press
        INT     16H
        JZ      TI3
        MOV     AH, 0
        INT     16H
        CMP     AL, 1bh ; check for quitting
        JNE     TI4
        CALL    ABRT
;
TI4:    POP     DX
        POP     CX
        POP     BX
        POP     AX
        RET
TITLE   ENDP
;
;
;
WIN   PROC
        PUSH    AX
        PUSH    BX
        PUSH    CX
        PUSH    DX
;
        MOV     AL, TITY
        MOV     BL, STAGEWHALF
        MUL     BL
        SHL     AX, 1
        ADD     AX, TITX
        MOV     DI, AX
        MOV     BX, 0
;
        MOV     AL, WINDAT[BX]
;
        MOV     DL, TITH
WIN1:    MOV     CL, TITW
WIN2:    STOSB
        INC     BX
        MOV     AL, WINDAT[BX]
        CMP     AL, 0
        JNE     WIN2A
        MOV     AL, SKYC
WIN2A:   LOOP    WIN2
        SUB     DL, 1
        JZ      WIN3
        ADD     DI, STAGEW
        SUB     DI, TITW
        JMP     WIN1
;
WIN3:   LEA     SI, ROCKLOB1
        CALL    TUNE
        CALL    ABRT
;
        POP     DX
        POP     CX
        POP     BX
        POP     AX
        RET
WIN   ENDP
;
;
;
ABRT   PROC
        XOR     AH, AH
        MOV     AL, 3
        INT     10H
;
        INT     21H
ABRT   ENDP
;
;
; Routine to add the hydrant image into scene
;
;
;
;  Initialization subroutine.  Paint the initial screen.
;
INIT      PROC
      PUSH  AX          ; save registers
      PUSH  BX
      PUSH  CX
      PUSH  DX
;
        MOV     AX, 0   ; vga mode
        MOV     AL, 13H
        INT     10H
;
      POP   DX          ; restore registers
      POP   CX
      POP   BX
      POP   AX
      RET               ; then return to caller
INIT      ENDP
;
;
;
PAINT   PROC
        PUSH    AX
        PUSH    BX      ; current column
        PUSH    CX
        PUSH    DX      ; DL = current row
;
        MOV     ROCKX, 0
        MOV     ROCKY, 0
        MOV     ROCKIN, 0
;
        MOV     DI, 0A000H
        MOV     ES, DI
        MOV     DI, 0
        MOV     BX, CURLOC
        MOV     CX, CURLOC
        ADD     CX, 320
        MOV     DL, 0
PAINT1: CMP     DL, ELEVATION[BX]
        JAE     P1B
        MOV     AL, SKYC
        JMP     P1C
P1B:    MOV     AL, GRASSC
P1C:    STOSB
        ADD     BX, 1
        CMP     BX, CX
        JB      PAINT1A
        MOV     BX, CURLOC
        ADD     DL, 1
PAINT1A:
        CMP     DI, TOTALPXLS
        JB      PAINT1
;
        CALL    PAINTDOG
        CALL    PAINTLOB
;
        POP     DX      ; current row
        POP     CX
        POP     BX
        POP     AX
        RET
PAINT   ENDP
;
;
; neggy
;
NEGGY   PROC
        PUSH    AX
        PUSH    BX
        PUSH    CX
        PUSH    DX
;
        MOV     DI, 0A000H
        MOV     ES, DI
        MOV     DI, 0
        MOV     BX, 0
NN1:    MOV     AL, ES:[BX]
        CMP     AL, 9
        JNE     NN2
        MOV     AL, 0
        MOV     ES:[BX], AL
        JMP     NN3
NN2:    CMP     AL, 2
        JNE     NN4
        MOV     AL, 4
        MOV     ES:[BX], AL
        JMP     NN3
NN4:    CMP     AL, 6
        JNE     NN5
        JMP     NN3
NN5:    MOV     AL, 1
        MOV     ES:[BX], AL
;
NN3:    INC     BX
        CMP     BX, TOTALPXLS
        JB      NN1
;
        POP     DX
        POP     CX
        POP     BX
        POP     AX
        RET
NEGGY   ENDP
;
;
; routine to place dog on screen
; 
PAINTDOG        PROC
        PUSH    AX
        PUSH    BX
        PUSH    CX
        PUSH    DX
;
        MOV     DI, 0A000H
        MOV     ES, DI
        MOV     DI, 0
        MOV     CH, 0
;
        MOV     AL, DOGELEV
        SUB     AL, DOGH
        MOV     DOGY, AL
        MOV     BL, STAGEWHALF
        MUL     BL
        SHL     AX, 1
        ADD     AX, DOGX
        MOV     DI, AX
        MOV     BX, 0
;
        CMP     DOGDIR, 0
        JE      DFL
        MOV     AL, DOGDAT[BX]
        JMP     DFR
DFL:    MOV     AL, DOGDAT2[BX]
;
DFR:    MOV     AL, SKYC
;
        MOV     DL, DOGH
PD1:    MOV     CL, DOGW
PD2:    STOSB
        INC     BX
        CMP     DOGDIR, 0
        JE      DFL2
        MOV     AL, DOGDAT[BX]
        JMP     DFR2
DFL2:   MOV     AL, DOGDAT2[BX]
DFR2:   CMP     AL, 0
        JNE     PD2A
        MOV     AL, SKYC
PD2A:   LOOP    PD2
        SUB     DL, 1
        JZ      PD3
        ADD     DI, STAGEW
        SUB     DI, DOGW
        JMP     PD1
;
PD3:    MOV     AL, DOGY                ; Repaint scene next to dog
        MOV     BL, STAGEWHALF
        MUL     BL
        SHL     AX, 1
        ADD     AX, DOGX
        SUB     AX, 1
        MOV     DI, AX
        MOV     CL, DOGH
PD4:    MOV     AL, SKYC
        STOSB
        ADD     DI, DOGW
        MOV     AL, SKYC
        STOSB
        SUB     DI, DOGW
        SUB     DI, 2
        ADD     DI, STAGEW
        LOOP    PD4
;
        POP     DX
        POP     CX
        POP     BX
        POP     AX
        RET
PAINTDOG        ENDP
;
;
;
; Routine for repainting area under dog
;
PAINTDOGU       PROC
        PUSH    AX
        PUSH    BX
        PUSH    CX
        PUSH    DX
;
        MOV     AL, DOGY                ; Repaint scene next to dog
        MOV     BL, STAGEWHALF
        MUL     BL
        SHL     AX, 1
        ADD     AX, DOGX
        MOV     CX, AX
        MOV     AL, DOGH
        MOV     BL, STAGEWHALF
        MUL     BL
        SHL     AX, 1
        ADD     AX, CX
;
        MOV     DI, AX
        MOV     DL, JUMPH
        MOV     AL, SKYC
PDU2:   MOV     CX, DOGW
PDU1:   STOSB
        LOOP    PDU1
        ADD     DI, STAGEW
        SUB     DI, DOGW
        SUB     DL, 1
        JNZ     PDU2
;
        POP     DX
        POP     CX
        POP     BX
        POP     AX
        RET
PAINTDOGU       ENDP
;
;
; Routine for repainting area abov dog
;
PAINTDOGA       PROC
        PUSH    AX
        PUSH    BX
        PUSH    CX
        PUSH    DX
;
        MOV     AL, DOGY
        MOV     BL, STAGEWHALF
        MUL     BL
        SHL     AX, 1
        ADD     AX, DOGX
        MOV     CX, AX
        MOV     AL, JUMPH
        MOV     BL, STAGEWHALF
        MUL     BL
        SHL     AX, 1
        SUB     CX, AX
        MOV     AX, CX
;
        MOV     DI, AX
        MOV     DL, JUMPH
        MOV     AL, SKYC
PDA2:   MOV     CX, DOGW
PDA1:   STOSB
        LOOP    PDA1
        ADD     DI, STAGEW
        SUB     DI, DOGW
        SUB     DL, 1
        JNZ     PDA2
;
        POP     DX
        POP     CX
        POP     BX
        POP     AX
        RET
PAINTDOGA       ENDP
;
;
; routine to place lobster on screen
; 
PAINTLOB        PROC
        PUSH    AX
        PUSH    BX
        PUSH    CX
        PUSH    DX
;
        MOV     CH, 0
        MOV     AL, LOBY
        MOV     BL, STAGEWHALF
        MUL     BL
        SHL     AX, 1
        ADD     AX, LOBX
        MOV     DI, AX
        MOV     BX, 0
;
        MOV     AL, LOBDAT[BX]
;
;        MOV     AL, SKYC
;
        MOV     DL, LOBH
PL1:    MOV     CL, LOBW
PL2:    STOSB
        INC     BX
        MOV     AL, LOBDAT[BX]
        CMP     AL, 0
        JNE     PL2A
        MOV     AL, SKYC
PL2A:   LOOP    PL2
        SUB     DL, 1
        JZ      PL3
        ADD     DI, STAGEW
        SUB     DI, LOBW
        JMP     PL1
;
PL3:    MOV     AL, LOBY                ; Repaint scene next to dog
        MOV     BL, STAGEWHALF
        MUL     BL
        SHL     AX, 1
        ADD     AX, LOBX
        SUB     AX, 1
        MOV     DI, AX
        MOV     CL, LOBH
PL4:    MOV     AL, SKYC
        STOSB
        ADD     DI, LOBW
        MOV     AL, SKYC
        STOSB
        SUB     DI, LOBW
        SUB     DI, 2
        ADD     DI, STAGEW
        LOOP    PL4
;
        POP     DX
        POP     CX
        POP     BX
        POP     AX
        RET
PAINTLOB        ENDP
;
;
; routine to place rock on screen
; 
PAINTROCK        PROC
        PUSH    AX
        PUSH    BX
        PUSH    CX
        PUSH    DX
;
        MOV     AL, ROCKY
        MOV     BL, STAGEWHALF
        MUL     BL
        SHL     AX, 1
        ADD     AX, ROCKX
        MOV     DI, AX
        MOV     BX, 0
;
        MOV     AL, ROCKDAT[BX]
;
;        MOV     AL, SKYC
;
        MOV     DL, ROCKH
PR1:    MOV     CL, ROCKW
PR2:    STOSB
        INC     BX
        MOV     AL, ROCKDAT[BX]
        CMP     AL, 0
        JNE     PR2A
        MOV     AL, SKYC
PR2A:   LOOP    PR2
        SUB     DL, 1
        JZ      PR3
        ADD     DI, STAGEW
        SUB     DI, ROCKW
        JMP     PR1
;
PR3:    MOV     AL, ROCKY                ; Repaint scene next to dog
        MOV     BL, STAGEWHALF
        MUL     BL
        SHL     AX, 1
        ADD     AX, ROCKX
        SUB     AX, 1
        MOV     DI, AX
        MOV     CL, ROCKH
PR4:    MOV     AL, SKYC
        STOSB
        ADD     DI, ROCKW
        MOV     AL, SKYC
        STOSB
        SUB     DI, ROCKW
        SUB     DI, 2
        ADD     DI, STAGEW
        LOOP    PR4
;
        POP     DX
        POP     CX
        POP     BX
        POP     AX
        RET
PAINTROCK        ENDP
;
;
; routine to clear rock from screen
; 
UNROCK        PROC
        PUSH    AX
        PUSH    BX
        PUSH    CX
        PUSH    DX
;
        MOV     AL, ROCKY
        MOV     BL, STAGEWHALF
        MUL     BL
        SHL     AX, 1
        ADD     AX, ROCKX
        MOV     DI, AX
        MOV     BX, 0
;
        MOV     AL, UNROCKDAT[BX]
;
;        MOV     AL, SKYC
;
        MOV     DL, ROCKH
UR1:    MOV     CL, ROCKW
UR2:    STOSB
        INC     BX
        MOV     AL, UNROCKDAT[BX]
        CMP     AL, 0
        JNE     UR2A
        MOV     AL, SKYC
UR2A:   LOOP    UR2
        SUB     DL, 1
        JZ      UR3
        ADD     DI, STAGEW
        SUB     DI, ROCKW
        JMP     UR1
;
UR3:    MOV     AL, ROCKY                ; Repaint scene next to dog
        MOV     BL, STAGEWHALF
        MUL     BL
        SHL     AX, 1
        ADD     AX, ROCKX
        SUB     AX, 1
        MOV     DI, AX
        MOV     CL, ROCKH
UR4:    MOV     AL, SKYC
        STOSB
        ADD     DI, ROCKW
        MOV     AL, SKYC
        STOSB
        SUB     DI, ROCKW
        SUB     DI, 2
        ADD     DI, STAGEW
        LOOP    UR4
;
        POP     DX
        POP     CX
        POP     BX
        POP     AX
        RET
UNROCK        ENDP
;
;
;  Main controlling routine for playing one round
;
PLAY    PROC
        PUSH    AX
        PUSH    BX
        PUSH    CX
        PUSH    DX
;
PLAY1:  CALL    DELAY
        CALL    MOVLOB
        CMP     JMPSTATE, 0
        JE      PLAY1E
PLAY1E: MOV     AH, 1   ; check for button press
        INT     16H
        JZ      PLAY1A
        MOV     AH, 0
        INT     16H
        CMP     AL, 1bh ; check for quitting
        JNE     PLAY1B
        CALL    ABRT
;
PLAY1B: CMP     AH, 48H ; check for jumping (up arrow)
        JNE     PLAY1C
        CMP     JMPSTATE, 0
        JA      PLAY1C
        MOV     JMPSTATE, 1
;
PLAY1C: CMP     AH, 4DH         ; check for moving right (right arrow)
        JNE     PLAY1D
        CALL    MOVRIGHT
;
PLAY1D: CMP     AH, 4BH         ; check for moving left (left arrow)
        JNE     PLAY1A
        CALL    MOVLEFT
;
PLAY1A: CMP     JMPSTATE, 0     ; check for mid-jump state
        JE      PLAY2
        CMP     JMPSTATE, 5
        JA      PLAY2
        INC     JMPSTATE
        SUB     DOGELEV, 5
        CMP     DOGDIR, 0
        JE      PLAYML
        CALL    MOVRIGHT
        JMP     PLAYMR
PLAYML: CALL    MOVLEFT
PLAYMR: CALL    PAINTDOG
        CALL    PAINTDOGU
        JMP     PLAY3
;       
PLAY2:  CALL    FALLCHECK       ; check for falling state
        CMP     AL, 1
        JNE     PLAY3
        ADD     DOGELEV, 5
        CALL    PAINTDOG
        CALL    PAINTDOGA
;
PLAY3:  CMP     ROCKIN, 0       ; and what's going on with the rock
        JE      PLAY4
PLAY3B: ADD     ROCKY, 2
        MOV     AH, ROCKY
        MOV     AL, ROCKLIM
        CMP     AH, AL
        JB      PLAY3A
        CALL    UNROCK
        MOV     ROCKIN, 0
        JMP     PLAY5
PLAY3A: CALL    PAINTROCK
        JMP     PLAY5
;
PLAYX:  JMP     PLAY1
;
PLAY4:  MOV     ROCKIN, 1
        MOV     AX, LOBX
        ADD     AX, 15
        MOV     ROCKX, AX
        MOV     AX, CURLOC
        ADD     AX, LOBX
        ADD     AX, 15
        MOV     ROCKSPT, AX
        MOV     AL, LOBY
        ADD     AL, LOBH
        MOV     ROCKY, AL
        MOV     BX, CURLOC
        ADD     BX, LOBX
        ADD     BX, 15
        MOV     AL, ELEVATION[BX]
        SUB     AL, 8
        MOV     ROCKLIM, AL
        CALL    PAINTROCK
;
PLAY5:  XOR     DX, DX
        CALL    DEATHCHK
        CMP     DL, 1
        JE      ENDPL
;
PLAY6:  CMP     CURLOC, FINLOC
        JNE     PLAYX
        CALL    WIN
;
ENDPL:  POP     DX
        POP     CX
        POP     BX
        POP     AX
        RET
PLAY    ENDP
;
;
; Routine to see if the rock has hit the player
;
DEATHCHK        PROC
        PUSH    AX
        PUSH    BX
        PUSH    CX
;
        MOV     AX, ROCKX
        CMP     AX, DOGX
        JNA     ALIVE
        XOR     BX, BX
        MOV     BL, DOGW
        ADD     BX, DOGX
        CMP     AX, BX
        JNB     ALIVE
;
        MOV     AL, ROCKY
        MOV     BL, DOGELEV
        SUB     BL, DOGH
        CMP     AL, BL
        JB      ALIVE
;
        MOV     DL, 1
;
ALIVE:  POP     CX
        POP     BX
        POP     AX
        RET
DEATHCHK        ENDP
;
;
; Routine to move the lobster around
;
MOVLOB  PROC
        PUSH    AX
        PUSH    BX
        PUSH    CX
        PUSH    DX
;
        CMP     LOBDIR, 0
        JE      MLL
        ADD     LOBX, 5
        CMP     LOBX, 280
        JB      ML2
        MOV     LOBDIR, 0
        JMP     ML2
MLL:    SUB     LOBX, 5
        CMP     LOBX, 5
        JA      ML2
        MOV     LOBDIR, 1
ML2:    CALL    PAINTLOB
;
        POP     DX
        POP     CX
        POP     BX
        POP     AX
        RET
MOVLOB  ENDP
;
;
;
MOVRIGHT        PROC
        PUSH    AX              ; ax represents screen col
        PUSH    BX              ; bx represents an old value/current col
        PUSH    CX              ; cx represents the row
        PUSH    DX              ; dx represents a new value
;
        MOV     DOGDIR, 1
        CALL    PAINTDOG
        CMP     CURLOC, FINLOC
        JE      MOVRX
        MOV     BX, CURLOC
        ADD     BX, DOGX
        ADD     BX, DOGW
        ADD     BX, 1
        MOV     CL, ELEVATION[BX]
        MOV     AL, DOGELEV
        CMP     AL, CL  
        JA      MOVR3
;
        MOV     BX, CURLOC      ; init to current scene location
        MOV     AX, 0     ; init to 0
MOVR1:  PUSH    AX
        MOV     AH, ELEVATION[BX]
        INC     BX
        MOV     AL, ELEVATION[BX]
        DEC     BX
        CMP     AL, AH
        JNE     MOVR1A
        POP     AX
MOVR1B: INC     AX
        CMP     AX, 319
        JE      MOVR2
        INC     BX
        JMP     MOVR1
MOVR1A: POP     AX
        MOV     DI, AX
        INC     BX
        CALL    PRINTCOL
        DEC     BX
        JMP     MOVR1B
;
MOVR2:  INC     BX
        MOV     DI, AX
        CALL    PRINTCOL
        INC     CURLOC
        CMP     LOBX, 5
        JBE     MOVRA
        SUB     LOBX, 1
MOVRA:  CALL    PAINTLOB
;
        CMP     ROCKIN, 0
        JA      MOVRY
        JE      MOVR3    
;
MOVRX:  JMP     MOVR3
MOVRY:  SUB     ROCKX, 1
        CMP     ROCKX, 0
        JNE     MOVRB
        MOV     ROCKIN, 0
        CALL    UNROCK
        JMP     MOVR3
MOVRB:  CALL    PAINTROCK
;
MOVR3:  POP     DX
        POP     CX
        POP     BX
        POP     AX
        RET
MOVRIGHT        ENDP
;
;
;
MOVLEFT        PROC
        PUSH    AX              ; ax represents screen col
        PUSH    BX              ; bx represents an old value/current col
        PUSH    CX              ; cx represents the row
        PUSH    DX              ; dx represents a new value
;
        MOV     DOGDIR, 0
        CALL    PAINTDOG
        MOV     BX, CURLOC
        CMP     CURLOC, 0
        JE      MOVLX
        MOV     BX, CURLOC
        ADD     BX, DOGX
        SUB     BX, 2
        MOV     CL, ELEVATION[BX]
        MOV     AL, DOGELEV
        CMP     AL, CL  
        JA      MOVL3
        MOV     BX, CURLOC      ; init to current scene location
        MOV     AX, 0     ; init to 0 (will be incremented)
MOVL1:  PUSH    AX
        MOV     AH, ELEVATION[BX]
        DEC     BX
        MOV     AL, ELEVATION[BX]
        INC     BX
        CMP     AL, AH
        JNE     MOVL1A
        POP     AX
MOVL1B: INC     AX
        CMP     AX, 319
        JE      MOVL2
        INC     BX
        JMP     MOVL1
MOVL1A: POP     AX
        MOV     DI, AX
        DEC     BX
        CALL    PRINTCOL
        INC     BX
        JMP     MOVL1B
;
MOVL2:  DEC     BX
        MOV     DI, AX
        CALL    PRINTCOL
        DEC     CURLOC
        CMP     LOBX, 285
        JAE     MOVL2A
        ADD     LOBX, 1
MOVL2A: CALL    PAINTLOB
;
        CMP     ROCKIN, 0
        JA      MOVLY
        JE      MOVL3    
;
MOVLX:  JMP     MOVL3
MOVLY:  ADD     ROCKX, 1
        CMP     ROCKX, 319
        JNE     MOVLB
        MOV     ROCKIN, 0
        CALL    UNROCK
        JMP     MOVL3
MOVLB:  CALL    PAINTROCK
;
MOVL3:  POP     DX
        POP     CX
        POP     BX
        POP     AX
        RET
MOVLEFT        ENDP
;
;
;
; Routine to print a single column
; input: scene column offset in BX, screen column in DI
;
PRINTCOL        PROC
        PUSH    AX
        PUSH    BX
        PUSH    CX
        PUSH    DX
;
        MOV     DL, 0
PCOL1:  CMP     DL, ELEVATION[BX]
        JAE     PCOL1B
        MOV     AL, SKYC
        JMP     PCOL1C
PCOL1B:    MOV     AL, GRASSC
PCOL1C:    STOSB
        DEC     DI
        ADD     DI, STAGEW
        INC     DL
        CMP     DL, 200
        JB      PCOL1
;
        CALL    PAINTDOG
        POP     DX
        POP     CX
        POP     BX
        POP     AX
        RET
PRINTCOL        ENDP
;
;
;
; Routine to check if the dog is falling
; Return 1 in al if falling and 0 in all if not
;
FALLCHECK       PROC
        PUSH    BX
        PUSH    CX
        PUSH    DX
;
        MOV     BX, CURLOC
        ADD     BX, DOGX
        DEC     BX
        MOV     CL, DOGW
        ADD     CL, 2
        MOV     AL, 1
        MOV     DH, DOGELEV
FCLP:   MOV     DL, ELEVATION[BX]
        CMP     DH, DL
        JNB     NOFALL
        INC     BX
        LOOP    FCLP
        MOV     JMPSTATE, 6
        JMP     FCEND
NOFALL: MOV     AL, 0
        MOV     JMPSTATE, 0
;
FCEND:  POP     DX
        POP     CX
        POP     BX
        RET
FALLCHECK       ENDP
;
;
;
;  Routine to read count, returns current timer 2 count in AX
;
RCTR      PROC
      MOV   AL,LATCH         ; latch the counter
      OUT   TCTL,AL          ; latch counter
      IN    AL,TCTR          ; read lsb of count
      MOV   AH,AL
      IN    AL,TCTR          ; read msb of count
      XCHG  AH,AL            ; count is in AX
      RET                    ; return to caller
RCTR      ENDP
;
;  Delay routine, if we had no delay, then things would move so rapidly
;  we could not tell what was going on, and could not move the paddle
;  fast enough to keep up with the play!
;
DELAY      PROC
      PUSH  AX             ; save registers
      PUSH  DX
      MOV   DH,25          ; get cursor off screen area
      MOV   DL,0           ;      (cleaner appearence)
;      CALL  SETPOS
      SUB   AX,AX          ; zero frequency for rest
      MOV   DX,6           ; delay of 0.06 secs is reasonable
      CALL  NOTE           ; execute delay
      POP   DX             ; restore registers
      POP   AX
      RET                  ; return to caller
DELAY      ENDP
;
;  Routine to play tune on speaker
;
;      (SI)               Pointer to tune list
;      CALL TUNE
;
;  The tune list is a series of word pairs. The first word is the
;  duration in units of 1/100th of a second, and the second word
;  is the frequency. An entry with zero duration ends the tune list
;  and a zero frequency is a rest (period of silence).
;
TUNE      PROC
      PUSH  AX          ; save registers
      PUSH  DX
;
;  Loop through notes of the tune
;
TUN1: LODSW                ; load duration
      OR    AX,AX          ; test zero duration ending the list
      JZ    TUN2           ; if so, end of tune
;
;  Play next note
;
      XCHG  AX,DX          ; put duration in DX
      LODSW                ; load frequency
      CALL  NOTE           ; play the note
      JMP   TUN1           ; and loop back
;
;  Here at end of tune
;
TUN2: POP   DX             ; restore registers
      POP   AX
      RET                  ; return to caller
TUNE      ENDP
;
;  Routine to play note on speaker
;
;      (AX)           Frequency in Hz (32 - 32000)
;      (DX)           Duration in units of 1/100 second
;      CALL  NOTE
;
;  Note: a frequency of zero, means rest (silence) for the indicated
;  time, allowing this routine to be used simply as a timing delay.
;
;  Definitions for timer gate control
;
CTRL      EQU   61H           ; timer gate control port
TIMR      EQU   00000001B     ; bit to turn timer on
SPKR      EQU   00000010B     ; bit to turn speaker on
;
;  Definitions of input/output ports to access timer chip
;
TCTL      EQU   043H          ; port for timer control
TCTR      EQU   042H          ; port for timer count values
;
;  Definitions of timer control values (to send to control port)
;
TSQW      EQU   10110110B     ; timer 2, 2 bytes, sq wave, binary
LATCH     EQU   10000000B     ; latch timer 2
;
;  Define 32 bit value used to set timer frequency
;
FRHI      EQU   0012H          ; timer frequency high (1193180 / 256)
FRLO      EQU   34DCH          ; timer low (1193180 mod 256)
;
NOTE      PROC
      PUSH  AX          ; save registers
      PUSH  BX
      PUSH  CX
      PUSH  DX
      PUSH  SI
      MOV   BX,AX          ; save frequency in BX
      MOV   CX,DX          ; save duration in CX
;
;  We handle the rest (silence) case by using an arbitrary frequency to
;  program the clock so that the normal approach for getting the right
;  delay functions, but we will leave the speaker off in this case.
;
      MOV   SI,BX          ; copy frequency to BX
      OR    BX,BX          ; test zero frequency (rest)
      JNZ   NOT1           ; jump if not
      MOV   BX,256         ; else reset to arbitrary non-zero
;
;  Initialize timer and set desired frequency
;
NOT1: MOV   AL,TSQW          ; set timer 2 in square wave mode
      OUT   TCTL,AL
      MOV   DX,FRHI          ; set DX:AX = 1193180 decimal
      MOV   AX,FRLO          ;      = clock frequency
      DIV   BX               ; divide by desired frequency
      OUT   TCTR,AL          ; output low order of divisor
      MOV   AL,AH            ; output high order of divisor
      OUT   TCTR,AL
;
;  Turn the timer on, and also the speaker (unless frequency 0 = rest)
;
      IN    AL,CTRL          ; read current contents of control port
      OR    AL,TIMR          ; turn timer on
      OR    SI,SI            ; test zero frequency
      JZ    NOT2             ; skip if so (leave speaker off)
      OR    AL,SPKR          ; else turn speaker on as well
;
;  Compute number of clock cycles required at this frequency
;
NOT2: OUT   CTRL,AL          ; rewrite control port
      XCHG  AX,BX            ; frequency to AX
      MUL   CX               ; frequency times secs/100 to DX:AX
      MOV   CX,100           ; divide by 100 to get number of beats
      DIV   CX
      SHL   AX,1             ; times 2 because two clocks/beat
      XCHG  AX,CX            ; count of clock cycles to CX
;
;  Loop through clock cycles
;
NOT3:      CALL  RCTR          ; read initial count
;
;  Loop to wait for clock count to get reset. The count goes from the
;  value we set down to 0, and then is reset back to the set value
;
NOT4: MOV   DX,AX          ; save previous count in DX
      CALL  RCTR           ; read count again
      CMP   AX,DX          ; compare new count : old count
      JB    NOT4           ; loop if new count is lower
      LOOP  NOT3           ; else reset, count down cycles
;
;  Wait is complete, so turn off clock and return
;
      IN    AL,CTRL           ; read current contents of port
      AND   AL,0FFH-TIMR-SPKR ; reset timer/speaker control bits
; note that the above statement is an equation
      OUT   CTRL,AL           ; rewrite control port
      POP   SI                ; restore registers
      POP   DX
      POP   CX
      POP   BX
      POP   AX
      RET               ; return to caller
NOTE      ENDP
;
;
        end
;        endD