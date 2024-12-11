10 CLEAR1000:COLOR=NEW:COLOR15,4,4:SCREEN7:SETPAGE0,1:COLOR 15,4,4:CLS:SET PAGE 0,0:CLS:OPEN"grp:"FOR OUTPUT AS#1:VDP(1)=VDP(1)AND&B10111111:DEFUSR=&HBF03:D=USR(0):COPY(0,0)-(512,212),0 TO (0,0),1:SET PAGE1,0:VDP(1)=VDP(1)OR&B01000000
20 COLOR ,1:CLS:LINE(4,20)-(507,208),5,BF:LINE(8,24)-(503,81),1,B:PAINT(10,26),4,1:LINE(8,87)-(503,204),1,B:PAINT(10,90),4,1:LINE(4,84)-(507,84),1:LINE(4,1)-(507,20),3,B:PAINT(46,8),2,3:FORI=0TO1000:NEXT I
30 DEFFNH(X$)=VAL("&H"+HEX$(ASC(X$))):DEFFNC(X$,Q)=ASC(MID$(X$,Q,1))-65:SET PAGE 0,0:FORI=0TO500:NEXTI:READB$:L=LEN(B$):GOSUB5000
40 SETPAGE0,1:COLOR,4,4:CLS:COLOR1,8:FORI=50TO190STEP22:READB$:A=LEN(B$):LINE(260,I)-(260+A*9,I+20),1,B:PAINT(272,I+1),8,1:PRESET(272,I+2):PRINT#1,B$:NEXTI:LINE(0,0)-(300,47),14,BF:LINE(0,0)-(282,44),1,B
50 READA,B:PSET(A,B)
60 READA,B:IFA=50THEN50
70 IFA=100THEN80ELSELINE-STEP(A,B):GOTO60
80 READA,B:IFA=0THENPAINT(2,2),5,1 ELSEPAINT(A,B),15,1:GOTO80
90 SETPAGE0,0:A$="":FORI=1TO8:A$=A$+CHR$(&HF0):NEXTI:SPRITE$(0)=A$:ONINTERVAL=60GOSUB9200
100 READB$:IFB$="**"THEN 10ELSES=ASC(MID$(B$,1,1))-48:B$=MID$(B$,2,LEN(B$)-1):L=LEN(B$)
110 ON S GOSUB 1000,2000,3000,4000,5000,6000,7000,8000
120 GOTO100
1000 LINE(6,3)-(505,18),2,BF:COLOR1,2:PRESET(16,4):PRINT#1,B$:LINE(10,26)-(501,79),4,BF:V=0:W=0:PUT SPRITE0,(0,212),15:RETURN
2000 LINE(10,26)-(501,79),4,BF:V=0:W=0
3000 SETHAN0,1:COLOR15,4:B=15:FORI=1TOL:A$=MID$(B$,I,1):IFA$="}"THENV=0:W=W+1 ELSE IF A$="{"THENCOLOR8,4:B=8 ELSE PRESET(V*8+32,W*8+29):PRINT#1,A$;:V=V+1
3010 PUTSPRITE0,(V*4+16,W*8+28),B:NEXTI:RETURN
4000 FORN=93TO203:LINE(8,N+1)-(500,N+1),1:LINE(9,N)-(500,N),4:NEXTN:X=0:Y=0
5000 SETHAN1,1:COLOR15,4:K=0:FORI=1TOL:A$=MID$(B$,I,1):A=FNH(A$)
5010 IF((A>34)AND(A<40)AND(K=0)) THENGOSUB 5050
5020 PRESET(X*8+16,Y*18+93):PRINT#1,A$;:IF(A>128)AND(K=0)THEN K=1 ELSE IF K=1 THEN K=0:X=X+2 ELSE X=X+LEN(A$)
5030 IF((A>128)AND(X=59))OR(X=60)THENX=0:Y=Y+1
5040 NEXTI:RETURN
5050 IFA$="#"THENX=0:Y=Y+1ELSE IFA$="$"THEN E=0:GOSUB9000:GOSUB9600:GOSUB9100ELSEIFA$="%"THENFORD=0TO2500:NEXTDELSEIFA$="&"THENA$="  ":RETURN ELSE IF A$="'"THENCOLOR FNC(B$,I+1),FNC(B$,I+2):I=I+2
5060 RETURN5040
6000 PUTSPRITE0,(0,212),15:LINE(10,26)-(501,79),4,BF:V=0:W=0
7000 SETHAN0,0:COLOR15,4:E=0:GOSUB9000:FORI=1TOL:C$=MID$(B$,I,1):IF C$="|" AND CC=1 THEN PUT SPRITE0,(0,212),15 ELSE PUTSPRITE0,(V*4+16,W*8+28),15
7010 IFC$="|"AND (CC=0)THEN  CC=1:GOSUB9400:GOTO 7050 ELSE IF C$="|"AND (CC=1) THEN GOSUB9400:GOTO 7050 ELSE IF C$="^"THEN I=I+1:C$=MID$(B$,I,1):GOSUB 9700:GOTO7030
7020 GOSUB9600:IFA$=CHR$(13)THENA$="}"
7030 IFA$=C$THENGOSUB9100ELSEGOSUB7500:GOTO7020
7040 IF C$="}"THENW=W+1:V=0 ELSE PRESET(V*8+32,W*8+29):PRINT#1,A$;:V=V+1
7050 PUTSPRITE0,(V*4+16,W*8+28),15:NEXTI:RETURN
7500 OUT&HA0,15:U=INP(&HA2)AND(&H80):Z1=FNH(A$):Z2=FNH(C$):IF U=0 THEN E=2:GOTO7510ELSE IF (PEEK(&HFCAB)<>0)THENE=1:GOTO7510ELSE IF C$="}"THENE=5:GOTO7510ELSE IF C$=" "THEN E=3:GOTO7510 ELSE IF((Z1AND&HDF)=Z2)THEN E=6:GOTO7510 ELSEE=4
7510 GOSUB9000:RETURN
8000 A$=MID$(B$,1,1):IFA$="K"THENCOPY(0,0)-(280,44),1TO(105,30),0:RETURN ELSE IFA$="P"THEN LINE(16,28)-(400,76),4,BF:COPY(320,8)-(370,35),1TO(380,37),0:V=0:W=0:RETURN ELSE PUTSPRITE0,(0,212),15:LINE(10,26)-(501,79),4,BF:PSET (80,60),15:PRINT#1,".":RETURN
9000 IF F=1THEN RETURN ELSE COPY(152,41)-(372,63),0 TO(0,62),1:INTERVAL ON:RETURN
9100 F=0:INTERVAL OFF:COPY(0,62)-(220,84),1 TO(152,41),0:RETURN
9200 OUT&HA0,15:U=INP(&HA2)AND(&H80):IF(((U<>0)AND(E=2))OR((PEEK(&HFCAB)=0)AND(E=1)))THEN E=0
9210 IFT=0THENCOPY(0,62)-(220,84),1TO(152,41),0:T=2ELSEIF E=0 THEN COPY(260,50)-(422,70),1TO(152,41),0:T=0 ELSE COPY(260,E*22+50)-(480,E*22+70),1TO(152,41),0:T=0
9220 F=1:RETURN
9400 A$=INKEY$:IF A$<>"" THEN 9400
9500 A$=INKEY$:IF A$=""THEN 9500 ELSE IF A$=CHR$(3) THEN GOSUB9100:RETURN ELSE 9500
9600 A$=INKEY$:IF A$<>"" THEN 9600
9610 A$=INKEY$:IF A$="" THEN 9610 ELSE RETURN
9700 POKE&HFCAB,0:OUT&HAB,13:A$=INKEY$:IFA$=""THEN9700 ELSE IFA$=C$THEN RETURN ELSE GOSUB7500:GOTO9700
10000 DATA"'PE&´a·¡ÇA&Ša¯©·e&&ÄñÏAÈáŸi&Àá·q&¤¶“e&¦…·i&¶áÐaµa#&ÄñÏAÈá·&&‹¡Á¡¸â·¥&&¬a¶w&&¤w¤ó·i&&¬é¡wÐq·a¡°á,#&´a·¡ÇA&2000·i&¥¡”a&®ó‰A&¬a¶wÐi&®&·¶•¡¢&Ðaµv·s“¡”a"
10010 DATA Ç¡Ÿi ·³bÐa¯³¯¡µ¡.
10020 DATA CAPSÇ¡Ÿi Ð¹AÐa¯³¯¡µ¡.
10030 DATA Ðe‹iÇ¡Ÿi Ð¹AÐa¯³¯¡µ¡.
10040 DATA ¯aÍA·¡¯aÇ¡Ÿi ’Ÿa¯³¯¡µ¡.
10050 DATA ”aŸeÇ¡Ÿi ’‰œö·s“¡”a.
10060 DATA Ÿ¡ÈåÇ¡Ÿi ’Ÿa¯³¯¡µ¡.
10065 DATA SHIFTÇ¡µÁ ÐqA ’Ÿa¯³¯¡µ¡.
10070 DATA 6,2,80,0,0,4,-80,0,0,-4,50,0,22,2,0,4,50,0,38,2,0,4,50,0,54,2,0,4,50,0,70,2,0,4,50,0
10080 DATA 123,2,32,0,0,4,-32,0,0,-4,50,0,139,2,0,4,50,0
10090 DATA 168,2,48,0,0,4,-48,0,0,-4,50,0,184,2,0,4,50,0,200,2,0,4,50,0
10100 DATA 228,2,48,0,0,24,-48,0,0,-24,50,0
10110 DATA 6,11,210,0,0,24,-210,0,0,-24,50,0,20,11,0,6,50,0,6,17,20,0,0,6,50,0,6,23,24,0,0,6,50,0,6,29,32,0,0,6,50,0,215,29,-26,0,0,6,50,0,202,11,0,6,50,0,216,17,-22,0,0,6,8,0,0,6,50,0
10120 DATA 34,35,0,6,154,0,0,-6,50,0,48,35,0,6,50,0,62,35,0,6,50,0,174,35,0,6,50,0
10130 DATA 230,32,14,0,0,-4,16,0,0,4,14,0,0,6,-14,0,0,4,-16,0,0,-4,-14,0,0,-6,50,0,244,32,4,3,-4,3,50,0,260,32,-4,3,4,3,50,0,249,35,7,0,50,0
10140 DATA 320,10,0,24,5,2,37,0,5,-2,0,-24,-5,-2,-37,0,-5,2,50,0,323,9,4,3,0,20,-4,3,50,0,327,32,33,0,4,3,50,0,327,12,33,0,4,-3,50,0,360,12,0,20,50,0
10150 DATA 332,27,0,-10,8,0,3,2,0,1,-3,2,-8,0,50,0,355,15,0,6,50,0,352,15,0,5,50,0,355,23,0,6,50,0,352,23,0,5,50,0,349,17,3,0,50,0,349,19,3,0,50,0,349,26,3,0,100,0
10160 DATA 22,13,229,4,322,15,330,15,330,9,363,15,330,34,335,20,0,0
10170 DATA "4'PE& e´¢&·¡£¡&ÄñÏAÈáµA&·¢®‚Ðe&¦…·¡œa¡e, ÄñÏAÈá·&¬w”eµA#&·¶“e&'BK SELECT'PE (­IBËa)Ç¡Ÿi&’Ÿa—e»¡, &¥A·¡»¢&¡¡—aµA¬á#&'BK SET SYSTEM 1 'PE&·¡œa‰¡&¡wwÐa¡e, ·¡&´a·¡ÇA&Ša¯©·i#&ˆáÃ¡»¡&´g‰¡&¤a¡&¥A·¡»¢&¡¡—a¡&ˆi&®&·¶·s“¡”a.#"
10175 DATA"5&”a·q&ÑÁ¡e·a¡&ñ´á&ˆaa¡e&´a¢&Ç¡a&’Ÿa¯³¯¡µ¡.$"
10180 DATA "4&µa‹¡¬á&¬é¡wÐi&¶w·e&´a·¡ÇA&2000&¬é¡w¬á·&‹¡Á¡Íe&£¹&Ð¬éÍeµA& xÂ´ö·a£a¡, &ÐqA&·ª·a¡e¬á&‰·¦Ða¡e&”á¶‚#&·¡ÐÐa‹¡&®á¶‰&ˆõ·³“¡”a.$"
10185 DATA"4&´a·¡ÇA&Ša¯©·e&”a·q‰Á&ˆ{·¡&Š¬÷–A´á&·¶·s“¡”a.#&&ÄñÏAÈá·&”ÑÁ& ...&ÄñÏAÈáµA&”Ðaµa#&&Ç¡¥¡—a&&&&& ...&Ç¡Ÿi&¬a¶wÐa“e&¤w¤ó#&&¥A·¡»¢&´å´á&& ...&ˆe”eÐe&¡ww´á—i·&¬a¶w¤ó#&&Ïa¡‹aœ‘& e—i‹¡ ...&Ïa¡‹aœ‘·i& e—a“e&¤w¤ó$"
10190 DATA "1‹¡Á¡Íe     1.  ÄñÏAÈáµÁ·  ”ÑÁ"
10200 DATA "4'PE&ÄñÏAÈá“e#&&&&&¶Ÿ¡—i·¡&&'BK ¡ww 'PE&·i  º¡e,#&&&&&‹a&¡ww·i&'BI ÀáŸ¡ 'PE&Ðaµa,#&&&&&¡¡“¡ÈáµA&&'BK ‰i‰Á 'PE&Ÿi&Îa¯¡Ða“e&¸wÃ¡·³“¡”a.$"
10210 DATA "4&‹aœá£a¡&¶Ÿ¡—i·¡&ÄñÏAÈáŸi&¬a¶wÐaa¡e, &Ç¡¥¡—aŸi#&·¡¶wÐaµa&ÄñÏAÈáµA‰A&¡ww·i&º´á´¡&Ðs“¡”a.#&·¡¹A, &‹¡Á¡Íe·&ÄñÏAÈáµÁ·&”ÑÁŸi&·ª´á&¥¥&–á#&´a¢&Ç¡a&’Ÿa¯³¯¡µ¡.$"
10220 DATA "1Ð¬éÍe    1.  Ç¡¥¡—a"
10230 DATA 8K,"4&Ç¡¥¡—a“e&¶Ÿ¡ˆa&ÄñÏAÈáµA‰A&¡ww·i&º“e&¸wÃ¡¡°á,#&Ça‰A&'BP ¢…¸aÇ¡ 'PE µÁ&'BO Ëb®Ç¡ 'PE ¡&Š¬÷–S“¡”a.$"
10240 DATA 8K,"4&Ëb®Ç¡“e 'BC ÄñÏAÈáµA‰A&´á˜å&·©·i&»¢¸ó&»¡¯¡Ði&˜#'PE&'BC ¬a¶wÐs“¡”a.#'PE&¢…¸aÇ¡“e 'BC ”a e&Ç¡µA&Îa¯¡–E&‹¡Ñ¡ e·i&¡¡“¡ÈáµA#'PE&'BC aÈa““¡”a.#"
10250 DATA"5'PE&¶¬å&Ð¬éÍe·&1.&Ç¡¥¡—a&Ðw·i&·ª·s¯¡”a.#&”a&·ª´ö·a¡e, &´a¢&Ç¡a&’Ÿa¯³¯¡µ¡.$"
10260 DATA "4&·¡¹A, &¯©¯s·i&Ða‰V·s“¡”a.#",8P,"5&'BP p 'PE Ç¡Ÿi&’‰œá&¥¡¯³¯¡µ¡.#","7^p","5&´iÌa¥U·&­¡¢…¸a&p ˆa&Îa¯¡–S“¡”a.#&·¡¤åµA“e&'BP SHIFT 'PE (®áÏaËa)Ç¡µÁ&'BP p 'PE Ç¡Ÿi&ÐqA&’‰œá#&¥¡¯³¯¡µ¡.#","7^P"
10270 DATA "5&´iÌa¥U·&”¢…¸a&P ˆa&Îa¯¡–S“¡”a.$"
10280 DATA "4&»b&ˆbˆb·&¢…¸aÇ¡“e&Ëb®Ç¡µÁ&¹¡ÐsÐaµa&µaœá&¹·ŸA·#&¢…¸aŸi&Îa¯¡Ði&®&·¶·s“¡”a.#&·¡¹A&Ç¡¥¡—a·&¬a¶w&¤w¤ó·i&”ˆw&·¢Ñv·a£a¡,&”a¯¡#&ÄñÏAÈáµA‰A&¡ww·i&º“e&¤w¤ó·i&‰·¦Ðs¯¡”a.$"
10290 DATA "1‹¡Á¡Íe    2.  ¥A·¡»¢  ´å´áº—  ÄñÏAÈá·  ´å´á","3Ok}"
10300 DATA "4'PE&·¡¹A&Ç¡¥¡—aŸi&¬a¶wÐaµa&ÄñÏAÈáµA‰A&¡ww·i&º“e&¤w¤ó·i&‰·¦Ðs¯¡”a.#&ÄñÏAÈá“e&¡ww·i&¤h´a—i·©&®&·¶“e&¬wÈµÁ&‹aœý»¡´g·e#&¬wÈˆa&·¶·s“¡”a.#"
10310 DATA "5&»b&ÑÁ¡eµA&OkµÁ&Äá¬á(Ó‰¡ ‘A¡¡e ˆõ)ˆa&Îa¯¡–A´ö·i&˜ˆa&¤a¡&¡ww·i&¤h´a—i·©&®&·¶“e&¬wÈ·³“¡”a.$"
10320 DATA "4&Ç¡¥¡—aµA¬á 'BP hand 'PE Ÿi&Àx´a&Àa”¡&’Ÿa¯³¯¡µ¡.#","7hand","5&Äá¬áˆa&µ¡Ÿe½¢·a¡&·¡•·Ða¡e¬á, ¢…¸a·& a»¡ bµA&¶áÃ¡Ða‰¡&·¶·s“¡”a.#&»b&Äá¬á“e&Ðw¬w&”a·qµA&Îa¯¡–I&¢…¸a·&¶áÃ¡Ÿi#&ˆaŸ¡Ç³“¡”a.$"
10330 DATA"4·¡¤åµA“e 'BP CTRL 'PE (ÄåËa©)Ç¡µÁ &'BP STOP 'PE (¯aÉ³)Ç¡Ÿi&ÐqA#’Ÿa¯³¯¡µ¡.#","7|","3}","5Äá¬áˆa&ÑÁ¡e·&Ðe&º‰&´aœ& …&¶E½¢·a¡&·¡•·Ð–·s“¡”a.$"
10340 DATA"4·¡œý‰A, 'BP CTRL 'PE&Ç¡µÁ&'BP STOP 'PE&Ç¡Ÿi&ÐqA&’Ÿa¡e&ÄñÏAÈá“e&»¡‹qŒa»¡&º´á»¥&¡ww·i&´ô´ö”å&ˆõ·a¡&Ða‰¡, ”a¯¡&¡ww·i¤h´a—i·©&®&·¶“e&¬wÈ¡&–S“¡”a.#‹aœá£a¡&ÄñÏAÈá“e&´a»¢&handœa“e&¡ww·i&¸å”i&¤h»¡#¡µÐ–·s“¡”a.$"
10350 DATA"4&”a¯¡&ÄñÏAÈáµA‰A&handœa“e&¡ww·i&Ð&¥³¯¡”a.#","6hand"
10360 DATA"5&·¡&¡ww·i&ÄñÏAÈáµA‰A&¸å”iÐa‹¡&¶áÐ¬á“e&'BP RETURN 'PE&Ç¡Ÿi&’‰œá´¡&Ðs“¡”a.#&»b&'BP RETURN 'PE&(Ÿ¡Èå)Ç¡“e&ÄñÏAÈáµA‰A 'BC ·¡¹A&¡ww·i&{“¡'PE&'BC »b¯¡&·¡&¡ww·i&¯©Ð—Ðaœa 'PE&“e&›u·³“¡”a.$"
10370 DATA"4&'BP RETURN 'PE Ç¡Ÿi&Áa&¥¡¯³¯¡µ¡.#"
10380 DATA "7}","3Syntax error}Ok}","5&ÑÁ¡eµA&aÈae&'BI Syntax error 'PE (¯¥ÉB¯a µAœá) “e&ÄñÏAÈáˆa#&'BC ·¡&¡ww·e&·¡ÐÐi&®&´ô·s“¡”a. »b ¡¡Ÿa“e&¡ww·³“¡”a.#'PE&œa‰¡&´ia&º“e&ˆõ·³“¡”a.$"
10390 DATA "4»b&ÄñÏAÈáµA‰A“e&·¡ÐÐi&®&·¶“e&¡ww‰Á&·¡ÐÐa»¡&¡µÐa“e¡ww·¡&·¶·s“¡”a.#ÄñÏAÈáˆa&·¡ÐÐi&®&·¶“e&¡ww&»b&´i´a—i·i&®&·¶“e# i·i&¶Ÿ¡“e 'BC ¥A·¡»¢&´å´á 'PE œa‰¡&Ðs“¡”a.$"
10400 DATA "4&»b&ÄñÏAÈá“e&handœa“e&¡ww·i&¸å”i&¤h´v»¡ e,#&·¡&¡ww·i&·¡ÐÐa»¡&¡µÐa‹¡&˜¢…µA&handœa“e&¡ww·i#&¯©Ð—Ða»¡&¡µÐa“e&ˆõ·³“¡”a.#"
10410 DATA "5&·¡¹A¦Èá&¥A·¡»¢&´å´áŸi&¬a¶wÐaµa&ÄñÏAÈáµA‰A&¡ww·i#&¯©Ð—¯¡Åa&¥³¯¡”a.$"
10420  DATA"4& å¸á&COLOR (Äiœa) œa“e&¡ww·i&‰·¦&Ð¥³¯¡”a.#&'BP color 8 'PE&·i&Àa”¡&Ã¡¯³¯¡µ¡.#","6color 8","5&'BP RETURN 'PE Ç¡Ÿi&Áa¬á&¡ww·i&¯©Ð—&¯¡Ç¡¯³¯¡µ¡.#"
10430 DATA"5&·¡Ò¦Èá“e&'BP RETURN 'PE Ç¡Ÿi&¬—œ¢Ða‰V·a“¡, ¡ww·i&Ã¡‰¡&e#&–áµA“e&¤e—a¯¡&'BP RETURN 'PE Ç¡Ÿi&Áa&º¯³¯¡µ¡.","7}","2{color 8}Ok}"
10440 DATA"4&ÑÁ¡e·&‹i¸aˆa&¡¡–&¨iˆ}‰A&–A´ö·s“¡”a.#&»b&color 8 ·¡œe&¡ww·e&‹i¸a·&¬‚·i&¡¡–&¨iˆ}‰A#&Ðaœa“e&¡ww·³“¡”a.#&COLOR “e&'BC ÑÁ¡e· ‹i¸a ¬‚·i »¡¸÷Ðe”a. 'PE&œa“e&¡ww·³“¡”a.#"
10450 DATA"5&‹aŸ¡‰¡&8 ·e&'BC Îa¯¡Ði&¬‚·&¬‚¤åÑ¡¡°á&¨iˆe¬‚·i#'PE&'BC ·£¡Ðs“¡”a.$"
10460 DATA"4&·¡¤åµA“e&'BP color 1000 'PE ·¡œa“e&¡ww·i&Ð&¥¡¯³¯¡µ¡.#","6color 1000}","3Illegal function call}Ok}"
10470 DATA "5&ÑÁ¡eµA&'BI Illegal function call 'PE (·©Aˆi&Ì÷­e&Å©) ·¡#&aÈav·s“¡”a.#&·¡ˆõ·e&'BC ¡ww·i&¯©Ð—Ði&®&´ô”a. 'PE&œa“e&›u·³“¡”a.#&ÄñÏAÈá“e&colorœa“e&¡ww·e&·¡ÐÐa»¡ e, &1000&·¡œa“e#&¬‚¤åÑ¡ˆa &´ô‹¡&˜¢…·³“¡”a.$"
10480 DATA"4&color ¡ww·a¡&º‰&®&·¶“e&¬‚·&¹·ŸA“e&¹AÐe–A´á#&·¶·s“¡”a.#&‹aœñ, &ÄñÏAÈá·&´å´áÍe·i&·ª‰¡&e&ÒµA, &´a¢&Ç¡a#&’Ÿa¯³¯¡µ¡.$"
10490 DATA"1‹¡Á¡Íe    2.  ¥A·¡»¢  ´å´áº—  ÄñÏAÈá·  ‰¬e"
10500 DATA "4&¬¡¶…&¡ww·i&‰·¦&Ð¥³¯¡”a.#&'BP print 3+5 'PE œa‰¡&¡ww&Ð¥¡¯³¯¡µ¡.#","6print 3+5}","3 8}Ok}","5&ÑÁ¡eµA&8 ·¡œa“e&ˆt·¡&Îa¯¡–A´ö·s“¡”a.$"
10510 DATA "4&‹aœñ&·¡¤åµA“e&'BP print 7*9 'PE œa‰¡&¡wwÐ&¥¡¯³¯¡µ¡.#&µa‹¡¬á&[ * ] ·e&ÄñÏAÈáµA¬á&¬a¶w–A“e&‰³­Q·&µe¬e‹¡Ñ¡#&·³“¡”a.#"
10520 DATA "6print 7*9}","3 63}Ok}","5&63&·¡œa“e&ˆt·¡&ÑÁ¡eµA&Îa¯¡–A´ö·s“¡”a.$"
10530 DATA "4&print(ÏaŸ¥Ëa) ¡ww·e 'BC print ”a·qµA&aµi–E&¯¢·i&‰¬eÐaµa'PE&'BC ‹a&ˆt·i&ÑÁ¡eµA &Îa¯¡Ðaœa 'PE “e&¡ww·³“¡”a.#&ÄñÏAÈá·&‰¬eÍe·i&”a&·ª‰¡&e&ÒµA, &´a¢&Ç¡a#&’Ÿa¯³¯¡µ¡.$"
10540 DATA"1‹¡Á¡Íe    2.  ¥A·¡»¢  ´å´áº—  ÄñÏAÈá·  ­A‰¡"
10550 DATA4&'BP print "JOHN AND MARY" 'PE œa‰¡&¡ww&Ð¥¡¯³¯¡µ¡.#&µa‹¡¬á&["] ·e&·¥¶w&¦Ñ¡,"5¡°á, &'BP SHIFT 'PE Ç¡µÁ&'BP 2 'PE Ç¡Ÿi#&ÐqA&’Ÿs“¡”a.#",6print "JOHN AND MARY"},"3JOHN AND MARY}Ok}"
10560 DATA 5&ÑÁ¡eµA&JOHN AND MARY œa“e&‹i³¡ˆa&aÈav·s“¡”a.#&print " " œa“e&¡ww·e&'BC " "&´eµA&·¶“e&‹i¸aŸi&ÑÁ¡eµA#'PE&'BC aÈaœa'PE “e&¡ww·³“¡”a.$
10570 DATA"4‹aœñ&‰¬e¯¢·i&·¥¶w&¦Ñ¡¡&¢ƒ´á&¡ww&Ð¥³¯¡”a.#",5'BP print "3+5" 'PE Ÿi&¡ww&Ð¥¡¯³¯¡µ¡.#,6print "3+5"},"33+5}Ok}","5·¥¶w&¦Ñ¡¡&¢ƒ´á»¥&¯¢·¡&‹a”¡&ÑÁ¡eµA&aÈav·s“¡”a.#ÄñÏAÈá“e&·¥¶w&¦Ñ¡&´eµA&·¶“e&3+5 Ÿi&‰¬e¯¢·¡&´a“¡œa#"
10580 DATA"5a,b —w‰Á&ˆ{·e&­A&ˆ·&¢…¸a¡&¬—ˆbÐa‰¡&ÑÁ¡eµA&‹a”¡&aÈa…&ˆõ·³“¡”a.$"
10590 DATA"4&·¡µÁˆ{·¡&print ¡ww·e&®¯¢·i&‰¬eÐaµa&‹a&‰i‰ÁŸi#&ÑÁ¡eµA&Îa¯¡Ðaˆáa&·¥¶w&¦Ñ¡&´eµA&·¶“e&¢…¸aŸi#&Îa¯¡Ða“e&¡ww·³“¡”a.#&‹¡Á¡Íe&8 ½¢·i&·ª‰¡&e&–á,&´a¢&Ç¡a&’Ÿa¯³¯¡µ¡.$"
10600 DATA"4·¡¤åµA“e&¥e®µA&”Ð¬á&‰·¦&Ð¥³¯¡”a.#"
10610 DATA"5¥e®œe 'BC ´á˜å&ˆt·¡—e&¸a·A³‰A&ý·i&®&·¶“e&¢…¸a 'PE œa“e#›u·³“¡”a.#"
10620 DATA"5'BP let a=3 'PE ·¡œa‰¡&¡ww&Ð¥¡¯³¯¡µ¡.#","6let a=3}","3Ok}"
10630 DATA "5ÑÁ¡e¬wµA“e&´a¢œå&¥eÑÁ•¡&aÈaa»¡&´g´v·s“¡”a.$","4let a=3 ·¡œa“e&¡ww·e&'BC a&œa“e&¥e®µA&3 ·¡œa“e ˆt·i# ý´á&ºœa'PE “e&›u·³“¡”a.#"
10640 DATA "5»b&µa‹¡µA¬á·&[ = ] ‹¡Ñ¡“e 'BC µ¡Ÿe½¢·&ˆt·i&¶E½¢·&¥e®µA ý·aœa'PE “e&›u·³“¡”a.#"
10650 DATA "5·¡ˆõ·i&ÑÂ·¥Ða‹¡&¶áÐ¬á&'BP print a 'PE œa‰¡&¡wwÐa¯³¯¡µ¡.#","7print a}","3 3}Ok}"
10660 DATA "5ÑÁ¡eµA&3 ·¡œa“e&®•¸aˆa&aÈav·s“¡”a.$","4‹aœñ&”a¯¡&'BP let a=379 'PE œa‰¡&¡ww&Ð¥¡¯³¯¡µ¡.#","6let a=379}","3Ok}","5'BP print a'PE&œa‰¡&¡ww&Ð¥¡¯³¯¡µ¡.#","7print a}","3 379}Ok}"
10670 DATA"5ÑÁ¡eµA&379 ˆa&aÈav·s“¡”a.#·¡µÁ&ˆ{·¡&¥e®µA&´á˜å&ˆt·i&º¡e& å¸á&ý·e&ˆt·e#´ô´á»¡‰¡&¹A·©&aº—µA&ý·e&ˆt·¡&q´a·¶‰A&–S“¡”a.$"
10680 DATA "4let ¡ww· 'BC let ·e&¬—œ¢Ði&®&·¶·s“¡”a. #'PElet ·i&¬—œ¢Ðe”a“e&ˆõ·e 'BC [ a = 3 ] ·¡œa‰¡ e&Ð•¡&¹½”a'PE “e#›u·³“¡”a.#‹aœñ&¥e®µÁ&print ¡ww·i&¬a¶wÐ¬á&¥e®·&¬a¶w&¤w¤ó·i#·¢Ña&¥³¯¡”a.$"
10690 DATA"4'BP a=100 'PE ·¡œa‰¡&¡wwÐa‰¡&e&Ò, &'BP b=50 'PE&·¡œa‰¡&¡ww#Ð¥³¯¡”a.#","6a=100}","3Ok}","7b=50}","3Ok}","5¥e®&a µA“e&100 ·¡, &¥e®&b µA“e&50·¡&—i´áˆv·s“¡”a.#"
10700 DATA"5'BP print a+b 'PE Ÿi&¡ww&Ð¥¡¯³¯¡µ¡.#",6print a+b},3 150}Ok},"5ÑÁ¡eµA&150 ·¡&Îa¯¡–A´ö·s“¡”a. &»b&¥e®µA&—i´á&·¶“e#ˆt·i&¬á¡&”áÐe&‰i‰Áˆa&aÈae&ˆõ·³“¡”a.$"
10710 DATA"4&ÄñÏAÈá·&­A‰¡Ÿi&”a&·ª‰¡&e&–á, &´a¢&Ç¡a#&’Ÿa¯³¯¡µ¡.$"
10720 DATA "1‹¡Á¡Íe    3.  Ïa¡‹aœ‘   e—i‹¡"
10730 DATA 4'PE ´|µA¬á&¤¶… 'BP print 'PE&¡ww·a¡&Ïa¡‹aœ‘·i& e—i´á&¥³¯¡”a. 'BP 10 print "JOHN" 'PE ·i&·³b&Ð¥¡¯³¯¡µ¡.#
10740 DATA 610 print "JOHN"}
10750 DATA "5 ´|µA¬á“e 'BP RETURN 'PE Ç¡Ÿi&Ã©&˜ a”a&¯©Ð—·¡&–Aˆáa&Okˆa# aÈav“e•A&´a¢œå&·©•¡&·©´áa»¡&´g´v·s“¡”a.# ‰­¢Ð¬á&ˆ{·e&¤w",5¤ó·a¡ 'BP 20 print "AND" 'PE µÁ# 'BP 30 print "MARY" 'PE Ÿi&·³bÐa¯³¯¡µ¡.
10760 DATA 720 print "AND"}30 print "MARY"}
10770 DATA 4 ·¡œý‰A&¤åÑ¡ˆa&¦›·e&¡ww—i·i 'BC Ïa¡‹aœ‘ 'PE ·¡œa‰¡&Ðs“¡”a.#,"5 µa‹¡¬á&ˆbˆb·&¡ww&´|µA&¦›µa»¥&10,20,30,...‰Á&ˆ{·e# ¤åÑ¡—i·i",5 'BC Ð—¤åÑ¡ 'PE œa‰¡&Ðs“¡”a.# ·¡&Ïa¡‹aœ‘·i&¯©Ð—¯¡Ç¡‹¡&¶áÐ&”a·q·a¡&ñ´áˆa&¥³¯¡”a.$
10780 DATA 4&”a·q‰Á&ˆ{·e&¬¡¶…&¡ww·i&Ð&¥¡¯³¯¡µ¡.#&'BP run 'PE ·i&·³bÐa¯³¯¡µ¡.#,"6run}","3JOHN}AND}MARY}Ok}"
10790 DATA "5&run (œå)·e&'BC ‹¡´âÐe&¡ww·i&Ïa¡‹aœ‘·&¤åÑ¡&®…·a¡#'PE&'BC ¯©Ð—Ðaœa. 'PE “e&›u·³“¡”a.$"
10800 DATA "4 run ¡ww·a¡&ˆ{·e&Ïa¡‹aœ‘·i&¡y&¤å·¡‰¡&–AÎ‰·¡Ðaµa# ¯©Ð—¯¡Ç©&®&·¶·s“¡”a.# ÄñÏAÈá&¦µA&Ïa¡‹aœ‘·¡&‹¡´â–A´á&·¶‹¡&˜¢…·³“¡”a.$",4 ‹aœñ&”a¯¡&Ðe&¤å&'BP run 'PE ·i&¯©Ð—¯¡Ç¡¯³¯¡µ¡.#,"6run}","3JOHN}AND}MARY}Ok}"
10810 DATA "5 ·¡µÁ&ˆ{·¡&'BC ÄñÏAÈá“e&¤åÑ¡ˆa&¦›·e&¡ww—i·i&‹¡´âÐ#'PE 'BC –´ö”aˆa run ¡ww·i&¤h·a¡e&‹aˆõ·i&¯©Ð—Ða“e&ˆõ'PE&·³“¡”a.$"
10820 DATA"4&ÄñÏAÈáˆa&Ïa¡‹aœ‘·i&‹¡´âÐa‰¡&·¶”a“e&»wˆáŸi&¥¡‹¡&¶áÐ&'BP list 'PE œa“e &¡ww·i&Ð&¥³¯¡”a.#","6list}",310 PRINT "JOHN"}20 PRINT "AND"}30 PRINT "MARY"}Ok}
10830 DATA "5&·¡œý‰A&list(Ÿ¡¯aËa)œa“e&¡ww·e 'BC ÄñÏAÈáˆa&‹¡´âÐa‰¡&·¶“e'PE&'BC Ïa¡‹aœ‘·i&ÑÁ¡eµA&aÈaœa. 'PE “e&ˆõ·³“¡”a.#"
10840 DATA "5&‹aœå•A&·¡¬wÐa»¡¶a. &¦…¡wÓ¡&'BP print 'PE ¡ww—i·i&­¡¢…¸a¡#&·³b&Ðaµv“e•A&¡¡–&”¢…¸a¡&Îa¯¡–A´á¹v·s“¡”a.$"
10850 DATA 4&¥A·¡»¢&¡ww·e&´iÌa¥U·&”¢…¸aa&­¡¢…¸a¡&·³bÐ•¡#&‰Å‰´ô·s“¡”a.#&ÄñÏAÈá·&¦µA¬á“e&¡¡–&”¢…¸a¡&¤aŽá´á&ÀáŸ¡–S“¡”a.#
10860 DATA "5&¸a­AÐe&ˆõ·e&Ð¬éÍe·&4 ½¢·i&·ª´á&¥¡¯³¯¡µ¡.#&”a&·ª·a¯¥&ÒµA“e&´a¢&Ç¡a&’Ÿa¯³¯¡µ¡.$"
10870 DATA "4·¡¹A 'BP new 'PE œa“e ¡ww·i&Ð&¥¡¯³¯¡µ¡.#","6new}","3Ok}","5·¡ˆõ·e 'BC ‹¡´âÐa‰¡&·¶”å&Ïa¡‹aœ‘·i&»¡¶“e&¡ww 'PE ·³“¡”a#'BP run 'PE ¡ww·i&Ð&¥¡¯³¯¡µ¡.#"
10880 DATA "7run}","3Ok}","5´a¢&·©•¡&·©´áa»¡&´g·s“¡”a.#new ¡ww&¶AµA•¡&[RESET] ¯a¶áÃ¡Ÿi&’Ÿaˆáa&¸å¶¥·i&a¡e#Ïa¡‹aœ‘·i&µÅ¸åÓ¡&·¸‰A&–A“¡&º·Ða¯³¯¡µ¡.$"
10890 DATA"4&‹aœñ&™¡&”aŸe&Ïa¡‹aœ‘·i& e—i´á&¥³¯¡”a.#&”a·q‰Á&ˆ{·e&Ïa¡‹aœ‘·i&·³b&Ð¥¡¯³¯¡µ¡.#&&&&&'BP 10 screen 2   #'PE&&&&&'BP 20 x=50:y=130 #'PE&&&&&'BP 30 pset (x,y) #'PE&&&&&'BP 40 goto 30    "
10900 DATA"610 screen 2}20 x=50:y=130}30 pset (x,y)}40 goto 30}"
10910 DATA"4&·¡&Ïa¡‹aœ‘·e&¥e®Ÿi&¬a¶wÐ¬á&ÑÁ¡eµA&¸ñ·i&¿¢“e#&Ïa¡‹aœ‘·³“¡”a.#'PE&'BP run 'PE ·i&·³bÐaµa&Ïa¡‹aœ‘·i&¯©Ð—¯¡Ç¡¯³¯¡µ¡.#","6run}","8G"
10920 DATA"5&ÑÁ¡eµA&·¶”å&¢…¸a—i‰Á&Äá¬áˆa&¡¡–&»¡¶¡»¡‰¡&¸ñ·¡#&¿¢Ñv·s“¡”a.$"
10930 DATA"4'PE&'BP CTRL 'PE Ç¡µÁ&'BP STOP 'PE Ç¡Ÿi&ÐqA&’‰œá&Ïa¡‹aœ‘·&¯©Ð—·i#&¸q¯¡&º—”e¯¡Ç¡¯³¯¡µ¡.#","7|","2Break in 30}Ok}"
10940 DATA"5&·¡µÁˆ{·¡&Ïa¡‹aœ‘&¯©Ð—&º—µA 'BP CTRL 'PE Ç¡µÁ 'BP STOP 'PE Ç¡Ÿi#&’Ÿa¡e&ÄñÏAÈá“e&»¡‹q&»¥Ð—&º—·¥&Ïa¡‹aœ‘·i&º—»¡Ða‰¡#&¥A·¡»¢&¡¡—a¡&•©´aµ³“¡”a.$"
10950 DATA"4&·¡&Ïa¡‹aœ‘·&·£¡Ÿi&¬—ˆb&Ð¥³¯¡”a.#& å¸á&'BP list 'PE ¡ww·a¡&Ïa¡‹aœ‘·i&ÑÁ¡eµA&aÈa¯³¯¡µ¡.#","6list}","210 SCREEN 2}20 X=50:Y=130}30 PSET (X,Y)}40 GOTO 30}Ok}"
10960 DATA"5&10 SCREEN 2&“e'BC ÑÁ¡eµA&¸ñ·¡a&¬å, ¶¥—w·i&‹aŸ©&‰w¶#'PE&'BC £¡Ÿ¡&º´á´¡ 'PE Ða“e&¡ww·³“¡”a.$"
10970 DATA"4¸ñ, ¬å, ¶¥&—w·i&ÐsÁa¬á& e—e&‹aŸ±·i 'BC ‹aœÏ¢'PE ·¡œa‰¡&Ða¡a SCREEN 2 œa“e&¡ww·e&'BC »¡‹q¦Èá&‹aœÏ¢·i&ÑÁ¡eµA&aÈa‰# º…§¡Ÿi&Ðaœa 'PE ‰¡&ÄñÏAÈáµA‰A&£¡Ÿ¡&´iaº“e&ˆõ·³“¡”a.$"
10980 DATA"4Ð—¤åÑ¡&20·i&¥¡¯³¯¡µ¡.#20 X=50:Y=130 ·e&´|µA¬á&¤¶…&ˆõ‰Á&ˆ{·¡&¥e®&X µA“e 50,¥e®&Y µA“e 130&·¡œa“e&ˆt·i&ý´á&ºœa“e&›u·³“¡”a.#X=50‰Á&Y=130 ¬a·¡µA&·¶“e&: (Å©¥) ·e&Ðe&Ð—µA&µaœáˆ·¡ww·i&ÐqA&¬a¶wÐi&˜&³a·¡“e&‹¡Ñ¡·³“¡”a.$"
10990 DATA"4&Ð—¤åÑ¡&30·&PSET(Ï¡­AËa) œa“e&¡ww·e 'BC ÑÁ¡eµA&¸ñ·i#'PE&'BC aÈa‰A&Ða“e&¡ww·¡¡a, ´á—¡µA&¸ñ·i&aÈa“eˆa“e#'PE&'BC ‰ÉÑ¡&­¢·&ˆt·a¡&»¡¸÷Ðs“¡”a.#'PE&X ·&ˆt·¡&50·¡‰¡, Y ·&ˆt·¡&130 ·¡£a¡&(50,130)·#&¶áÃ¡µA&¸ñ·i&¿¢·aœa“e&ˆõ·³“¡”a.$"
11000 DATA "4 a»¡ bµA&·¶“e&Ð—¤åÑ¡&40·e&º—¶aÐe&¡ww·³“¡”a.#GOTO(‰¡Ê)œa“e&¡ww·¡&aµ¡¡e, 'BC ÄñÏAÈá“e&GOTO&”a·q· # Ð—¤åÑ¡Ÿi  ¯©Ð—Ðs“¡”a. #'PEµa‹¡¬á“e&GOTO 30 ·¡£a¡&30 PSET (X,Y) ¡&–A•©´a&µ³“¡”a.#"
11010 DATA "5·¡&Ïa¡‹aœ‘·i&‹a”¡&‘Á–¡e&´å¹AŒa»¡a&ÑÁ¡eµA&Ðeˆ·#¸ñ·i&‰­¢&aÈa‰A&–S“¡”a.$"
11020 DATA"4&Ïa¡‹aœ‘& e—i‹¡Ÿi&”a&·ª‰¡&e&–á&´a¢&Ç¡a#&’Ÿa¯³¯¡µ¡.##$","5&&&&&»¡‹qŒa»¡&´a·¡ÇA&Ša¯©‰Á&ÐqA&Ða¯¥#&&&&&µaœá¦…A&ˆq¬a—aŸ³“¡”a.%%","**"
20000 LPRINT CHR$(2)
20010 FORI=&H8000TO&HBEFF
20020 A$=RIGHT$("00"+HEX$(PEEK(I)),2)+" "
20030 LPRINT A$;
20040 NEXTI
20050 LPRINT CHR$(3)
