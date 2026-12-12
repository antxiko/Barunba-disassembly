; ==========================================================================
; Barunba - Namcot (1990) - MSX2 - disquete - en1cc_com
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x00000


; ----------------------------------------------------------------------
; DATOS sin identificar  0x0000..0x0800  (2048 bytes)
DATA_0000:
	defb 070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,0a7h,072h,071h,070h,070h,0a7h	; 0000  pppppppppp.rqpp.
	defb 070h,070h,0a7h,0a2h,0c1h,021h,0c7h,071h,070h,070h,070h,070h,0a7h,072h,0a7h,072h	; 0010  pp...!.qpppp.r.r
	defb 021h,0c1h,071h,071h,071h,075h,075h,074h,0c7h,0c2h,051h,071h,0f1h,0c5h,075h,054h	; 0020  !.qqquut..Qq..uT
	defb 052h,052h,0c5h,0c5h,051h,0c5h,051h,041h,074h,075h,075h,075h,075h,074h,075h,074h	; 0030  RR..Q.QAtuuuutut
	defb 071h,0c7h,0c7h,072h,0c7h,072h,0c7h,0c7h,010h,0c2h,032h,032h,021h,0a1h,0f1h,031h	; 0040  q..r.r....22!..1
	defb 051h,041h,0c5h,042h,052h,0c4h,052h,0c5h,054h,054h,074h,054h,075h,054h,054h,074h	; 0050  QA.BR.R.TTtTuTTt
	defb 075h,075h,074h,075h,075h,074h,051h,041h,0c7h,072h,072h,0c7h,0c1h,021h,0c1h,0c0h	; 0060  uutuutQA.rr..!..
	defb 0c2h,020h,032h,032h,032h,032h,0c2h,0c2h,0c2h,0c2h,0c3h,0c2h,0c3h,021h,0c1h,010h	; 0070  . 2222.......!..
	defb 0c4h,0c1h,0c1h,0c2h,0c2h,0c2h,0c3h,0c2h,054h,050h,054h,051h,0c4h,0c5h,052h,0c4h	; 0080  ........TPTQ..R.
	defb 054h,054h,054h,054h,054h,054h,054h,074h,0c1h,071h,071h,071h,071h,071h,071h,071h	; 0090  TTTTTTTt.qqqqqqq
	defb 0c1h,0c1h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h	; 00a0  ..qqqqqqqqqqqqqq
	defb 0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,021h,0c5h,0c4h,0c5h,041h,054h,041h,071h,051h	; 00b0  .......!...ATAqQ
	defb 051h,051h,051h,041h,0e1h,0e1h,071h,051h,071h,071h,071h,071h,070h,070h,070h,070h	; 00c0  QQQA..qQqqqqpppp
	defb 0c1h,021h,021h,0c1h,0c7h,072h,071h,0c7h,021h,0c1h,0c1h,041h,071h,0c7h,071h,071h	; 00d0  .!!..rq.!..Aq.qq
	defb 041h,0c1h,021h,0a1h,021h,0a1h,0a1h,021h,041h,0c1h,0c4h,021h,0a1h,042h,0a1h,0a1h	; 00e0  A.!.!..!A..!.B..
	defb 041h,051h,051h,051h,041h,051h,041h,041h,071h,071h,071h,070h,070h,070h,070h,070h	; 00f0  AQQQAQAAqqqppppp
	defb 071h,071h,071h,071h,071h,071h,071h,071h,0a1h,0a1h,021h,0a1h,0c1h,021h,0a1h,0c1h	; 0100  qqqqqqqq..!..!..
	defb 0a1h,021h,0a1h,021h,021h,021h,0a1h,021h,041h,041h,051h,041h,041h,041h,051h,041h	; 0110  .!.!!!.!AAQAAAQA
	defb 072h,0c7h,0c1h,0c1h,071h,071h,071h,0c7h,070h,072h,072h,0c7h,072h,0c7h,072h,0c1h	; 0120  r...qqq.prr.r.r.
	defb 071h,071h,071h,071h,071h,071h,071h,071h,0c1h,021h,0a1h,0a1h,0c1h,0c1h,021h,0a1h	; 0130  qqqqqqqq.!....!.
	defb 0c1h,021h,0c1h,010h,0c1h,071h,071h,071h,051h,041h,041h,041h,051h,041h,041h,041h	; 0140  .!...qqqQAAAQAAA
	defb 0c7h,071h,0c7h,071h,071h,070h,070h,070h,0c1h,072h,0c7h,0c7h,071h,0c7h,071h,071h	; 0150  .q.qqppp.r..q.qq
	defb 0c1h,021h,0c1h,021h,0c1h,0c1h,0c7h,0c1h,0c1h,0a2h,0c2h,0c1h,0c1h,041h,071h,071h	; 0160  .!.!.........Aqq
	defb 021h,0c7h,072h,0c7h,0c7h,071h,070h,070h,071h,0c7h,072h,0c1h,0c1h,0c7h,071h,071h	; 0170  !.r..qppq.r...qq
	defb 021h,0c1h,0c1h,021h,0c1h,0c1h,0c1h,071h,071h,071h,071h,0c1h,0c1h,071h,071h,071h	; 0180  !..!...qqqq..qqq
	defb 010h,071h,071h,071h,071h,071h,0c7h,071h,010h,0c1h,0c1h,010h,0c1h,021h,0c1h,0c1h	; 0190  .qqqqq.q.....!..
	defb 0c2h,0cah,0c2h,0a2h,0c2h,0c2h,0cah,0c2h,0c1h,0c2h,021h,0c2h,0c2h,021h,021h,021h	; 01a0  ..........!..!!!
	defb 071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h	; 01b0  qqqqqqqqqqqqqqqq
	defb 021h,021h,0c1h,021h,021h,021h,0c1h,021h,0c2h,0c2h,021h,0c1h,021h,0c1h,021h,0c1h	; 01c0  !!.!!!.!..!.!.!.
	defb 031h,0c1h,0c2h,0c2h,031h,031h,0c2h,0c2h,071h,071h,071h,071h,071h,0c7h,071h,0c7h	; 01d0  1...11..qqqqq.q.
	defb 0c1h,0c1h,071h,071h,071h,074h,071h,075h,071h,0c7h,071h,071h,074h,051h,041h,051h	; 01e0  ..qqqtquq.qqtQAQ
	defb 032h,0c2h,0c2h,0c1h,0c1h,071h,071h,071h,071h,0c7h,071h,0c1h,0c1h,041h,051h,071h	; 01f0  2....qqqq.q..AQq
	defb 070h,070h,070h,071h,071h,071h,0c1h,021h,041h,051h,074h,071h,0c7h,0c7h,072h,0c1h	; 0200  pppqqq.!AQtq..r.
	defb 0c1h,021h,0c7h,0c7h,0c7h,072h,0c7h,071h,054h,051h,074h,071h,074h,071h,074h,071h	; 0210  .!...r.qTQtqtqtq
	defb 041h,0c1h,041h,071h,071h,074h,0c7h,071h,071h,073h,072h,0c7h,071h,071h,071h,070h	; 0220  A.Aqqt.qqsr.qqqp
	defb 031h,0c2h,0c2h,0c1h,0c7h,072h,0c7h,0c7h,0c1h,0c7h,072h,0c7h,0c7h,071h,071h,070h	; 0230  1....r....r..qqp
	defb 0c7h,0c7h,071h,0c7h,071h,072h,0c7h,072h,071h,0c7h,071h,070h,070h,070h,070h,070h	; 0240  ..q.qr.rq.qppppp
	defb 071h,071h,0c7h,0c7h,072h,0c7h,072h,072h,0c7h,071h,072h,0c7h,071h,072h,0c7h,072h	; 0250  qq..r.rr.qr.qr.r
	defb 0c7h,071h,0c7h,071h,071h,070h,070h,070h,021h,031h,021h,0c1h,0c1h,071h,071h,070h	; 0260  .q.qqppp!1!..qqp
	defb 071h,071h,074h,071h,074h,054h,041h,054h,070h,071h,071h,074h,071h,074h,075h,074h	; 0270  qqtqtTATpqqtqtut
	defb 075h,075h,074h,075h,074h,0c7h,072h,073h,075h,074h,075h,074h,070h,070h,070h,070h	; 0280  uutut.rsututpppp
	defb 070h,071h,071h,071h,071h,071h,071h,071h,070h,070h,070h,0c7h,071h,073h,071h,0c7h	; 0290  pqqqqqqqppp.qsq.
	defb 0c7h,073h,072h,0c7h,071h,0c7h,071h,0c7h,074h,071h,071h,071h,021h,021h,0c1h,021h	; 02a0  .sr.q.q.tqqq!!.!
	defb 070h,0c7h,073h,072h,0c7h,0b1h,0c3h,021h,070h,0c7h,0b7h,072h,073h,0b2h,0c3h,021h	; 02b0  p.sr...!p..rs..!
	defb 0c7h,031h,021h,0c1h,021h,0c1h,0c7h,071h,0c7h,071h,0c7h,071h,071h,070h,070h,070h	; 02c0  .1!.!..q.q.qqppp
	defb 0c1h,021h,0c1h,021h,0c1h,0c1h,0c1h,0c1h,021h,0c1h,021h,0c1h,0c1h,0c1h,010h,010h	; 02d0  .!.!....!.!.....
	defb 0c1h,0c2h,0c1h,0c1h,0c1h,071h,071h,070h,0c7h,071h,0c7h,071h,071h,070h,070h,070h	; 02e0  .....qqp.q.qqppp
	defb 075h,074h,075h,074h,041h,071h,070h,070h,0f0h,074h,050h,054h,041h,071h,070h,070h	; 02f0  ututAqpp.tPTAqpp
	defb 0f7h,075h,074h,075h,041h,071h,074h,071h,070h,070h,070h,070h,070h,071h,074h,071h	; 0300  .utuAqtqpppppqtq
	defb 070h,070h,070h,071h,071h,071h,071h,071h,070h,070h,071h,010h,010h,010h,071h,071h	; 0310  pppqqqqqppq...qq
	defb 070h,070h,070h,071h,071h,074h,071h,074h,074h,074h,071h,074h,071h,071h,074h,071h	; 0320  pppqqtqtttqtqqtq
	defb 075h,075h,075h,074h,075h,074h,074h,075h,074h,071h,071h,074h,071h,074h,074h,051h	; 0330  uuututtutqqtqttQ
	defb 074h,071h,074h,074h,075h,074h,051h,051h,074h,074h,074h,051h,041h,041h,041h,041h	; 0340  tqttutQQtttQAAAA
	defb 075h,074h,075h,051h,051h,041h,051h,051h,041h,051h,051h,051h,071h,054h,074h,054h	; 0350  utuQQAQQAQQQqTtT
	defb 051h,051h,051h,051h,051h,041h,051h,041h,041h,041h,071h,041h,071h,071h,041h,071h	; 0360  QQQQQAQAAAqAqqAq
	defb 075h,075h,041h,054h,054h,054h,054h,054h,041h,051h,041h,051h,054h,054h,041h,041h	; 0370  uuATTTTTAQAQTTAA
	defb 074h,054h,051h,041h,041h,041h,041h,010h,041h,051h,071h,051h,051h,041h,051h,041h	; 0380  tTQAAAA.AQqQQAQA
	defb 054h,054h,054h,054h,054h,054h,054h,054h,051h,041h,0e4h,0e4h,0e1h,0f1h,0e4h,041h	; 0390  TTTTTTTTQA.....A
	defb 051h,041h,041h,051h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h	; 03a0  QAAQAAAAAAAAAAAA
	defb 051h,041h,010h,041h,051h,051h,071h,041h,0f4h,041h,0f4h,041h,041h,041h,041h,041h	; 03b0  QA.AQQqA.A.AAAAA
	defb 041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,0f1h,041h,071h,0f1h,0f1h,041h	; 03c0  AAAAAAAAAA.Aq..A
	defb 041h,041h,041h,031h,0c1h,0c3h,0c2h,0c2h,041h,041h,041h,041h,0c1h,0c1h,032h,0c1h	; 03d0  AAA1....AAAA..2.
	defb 070h,0f7h,075h,071h,074h,071h,071h,071h,0f7h,0f5h,054h,041h,010h,070h,070h,070h	; 03e0  p.uqtqqq..TA.ppp
	defb 0f7h,075h,054h,041h,041h,071h,074h,071h,070h,070h,0f7h,075h,074h,071h,041h,010h	; 03f0  .uTAAqtqpp.utqA.
	defb 070h,070h,070h,070h,070h,070h,075h,054h,070h,070h,070h,071h,071h,071h,071h,071h	; 0400  ppppppuTpppqqqqq
	defb 070h,070h,071h,010h,010h,010h,071h,071h,071h,071h,071h,071h,071h,010h,010h,041h	; 0410  ppq...qqqqqqq..A
	defb 050h,051h,050h,050h,050h,050h,051h,051h,050h,050h,051h,010h,051h,051h,051h,051h	; 0420  PQPPPPQQPPQ.QQQQ
	defb 075h,075h,050h,050h,051h,051h,010h,010h,070h,070h,075h,075h,051h,051h,051h,051h	; 0430  uuPPQQ..ppuuQQQQ
	defb 070h,070h,070h,070h,070h,075h,075h,075h,071h,071h,071h,071h,071h,070h,070h,070h	; 0440  pppppuuuqqqqqppp
	defb 041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h	; 0450  AAAAAAAAAAAAAAAA
	defb 041h,041h,041h,041h,010h,010h,010h,010h,010h,041h,041h,041h,041h,041h,041h,041h	; 0460  AAAA.....AAAAAAA
	defb 010h,010h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h	; 0470  ..AAAAAAAAAAAAAA
	defb 070h,075h,075h,074h,041h,041h,041h,041h,070h,070h,070h,070h,070h,071h,075h,074h	; 0480  puutAAAApppppqut
	defb 041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h	; 0490  AAAAAAAAAAAAAAAA
	defb 010h,041h,041h,041h,041h,041h,041h,041h,041h,010h,041h,041h,041h,041h,041h,041h	; 04a0  .AAAAAAAA.AAAAAA
	defb 041h,041h,041h,041h,041h,041h,041h,041h,040h,040h,041h,041h,041h,041h,051h,041h	; 04b0  AAAAAAAA@@AAAAQA
	defb 041h,041h,041h,040h,040h,054h,054h,054h,074h,041h,041h,041h,041h,041h,041h,040h	; 04c0  AAA@@TTTtAAAAAA@
	defb 070h,070h,074h,074h,071h,074h,074h,071h,041h,041h,051h,041h,041h,051h,051h,041h	; 04d0  ppttqttqAAQAAQQA
	defb 041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h	; 04e0  AAAAAAAAAAAAAAAA
	defb 041h,041h,041h,040h,040h,040h,040h,040h,010h,041h,041h,041h,041h,041h,041h,041h	; 04f0  AAA@@@@@.AAAAAAA
	defb 041h,041h,041h,041h,041h,041h,041h,041h,054h,054h,054h,054h,051h,041h,051h,041h	; 0500  AAAAAAAATTTTQAQA
	defb 054h,054h,054h,054h,054h,074h,075h,074h,041h,041h,074h,071h,074h,054h,041h,054h	; 0510  TTTTTtutAAtqtTAT
	defb 041h,041h,041h,041h,041h,051h,0f1h,0e1h,041h,041h,041h,041h,041h,041h,041h,0c1h	; 0520  AAAAAQ..AAAAAAA.
	defb 041h,041h,041h,040h,041h,041h,021h,0c2h,054h,054h,054h,054h,054h,041h,051h,031h	; 0530  AAA@AA!.TTTTTAQ1
	defb 040h,054h,054h,054h,054h,054h,054h,051h,041h,041h,041h,041h,041h,041h,054h,054h	; 0540  @TTTTTTQAAAAAATT
	defb 041h,041h,041h,041h,041h,041h,041h,041h,075h,075h,074h,075h,074h,075h,074h,075h	; 0550  AAAAAAAAuutututu
	defb 041h,051h,040h,051h,041h,051h,051h,041h,0c2h,0c1h,0c1h,051h,051h,041h,051h,041h	; 0560  AQ@QAQQA...QQAQA
	defb 021h,021h,0c1h,021h,0c1h,0c2h,0c2h,0c1h,054h,054h,071h,071h,070h,070h,070h,070h	; 0570  !!.!....TTqqpppp
	defb 041h,041h,051h,041h,071h,070h,070h,070h,074h,075h,075h,074h,071h,0f7h,071h,0c7h	; 0580  AAQAqppptuutq.q.
	defb 041h,051h,051h,041h,051h,051h,041h,051h,051h,051h,041h,051h,041h,071h,051h,041h	; 0590  AQQAQQAQQQAQAqQA
	defb 010h,070h,054h,041h,041h,071h,051h,041h,041h,051h,051h,041h,041h,051h,041h,041h	; 05a0  .pTAAqQAAQQAAQAA
	defb 0c1h,042h,0c1h,0c1h,021h,0c2h,021h,0c2h,0c1h,021h,0c1h,0c2h,021h,0c1h,0c2h,0c2h	; 05b0  .B..!.!..!..!...
	defb 070h,070h,073h,072h,071h,070h,070h,073h,070h,070h,073h,032h,0c1h,021h,0c7h,071h	; 05c0  ppsrqppspps2.!.q
	defb 070h,070h,070h,070h,073h,072h,073h,072h,021h,0c1h,071h,071h,071h,075h,075h,074h	; 05d0  ppppsrsr!.qqquut
	defb 0c7h,0c2h,051h,071h,0f1h,0c5h,075h,054h,052h,052h,0c5h,0c5h,051h,0c5h,051h,041h	; 05e0  ..Qq..uTRR..Q.QA
	defb 074h,075h,075h,075h,075h,074h,075h,074h,071h,0c7h,0c7h,072h,0c7h,072h,0c7h,0c7h	; 05f0  tuuuututq..r.r..
	defb 010h,0c2h,032h,032h,021h,0a1h,0f1h,031h,051h,041h,0c5h,042h,052h,0c4h,052h,0c5h	; 0600  ..22!..1QA.BR.R.
	defb 054h,054h,074h,054h,075h,054h,054h,074h,075h,075h,074h,075h,075h,074h,051h,041h	; 0610  TTtTuTTtuutuutQA
	defb 0c7h,072h,072h,0c7h,0c1h,021h,0c1h,0c0h,0c2h,020h,032h,032h,032h,032h,0c2h,0c2h	; 0620  .rr..!... 2222..
	defb 0c2h,0c2h,0c3h,0c2h,0c3h,021h,0c1h,010h,0c4h,0c1h,0c1h,0c2h,0c2h,0c2h,0c3h,0c2h	; 0630  .....!..........
	defb 054h,050h,054h,051h,0c4h,0c5h,052h,0c4h,054h,054h,054h,054h,054h,054h,054h,074h	; 0640  TPTQ..R.TTTTTTTt
	defb 0c1h,071h,071h,071h,071h,071h,071h,071h,0c1h,0c1h,071h,071h,071h,071h,071h,071h	; 0650  .qqqqqqq..qqqqqq
	defb 071h,071h,071h,071h,071h,071h,071h,071h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,021h	; 0660  qqqqqqqq.......!
	defb 0c5h,0c4h,0c5h,041h,054h,041h,071h,051h,051h,051h,051h,041h,0e1h,0e1h,071h,051h	; 0670  ...ATAqQQQQA..qQ
	defb 071h,071h,071h,071h,070h,070h,070h,070h,0c1h,021h,021h,0c1h,0c7h,072h,071h,0c7h	; 0680  qqqqpppp.!!..rq.
	defb 021h,0c1h,0c1h,041h,071h,0c7h,071h,071h,041h,0c1h,021h,031h,021h,031h,031h,021h	; 0690  !..Aq.qqA.!1!11!
	defb 041h,0c1h,0c4h,021h,031h,042h,031h,031h,041h,051h,051h,051h,041h,051h,041h,041h	; 06a0  A..!1B11AQQQAQAA
	defb 071h,071h,071h,070h,070h,070h,070h,070h,071h,071h,071h,071h,071h,071h,071h,071h	; 06b0  qqqpppppqqqqqqqq
	defb 031h,031h,021h,031h,0c1h,021h,031h,0c1h,031h,021h,031h,021h,021h,021h,031h,021h	; 06c0  11!1.!1.1!1!!!1!
	defb 041h,041h,051h,041h,041h,041h,051h,041h,072h,0c7h,0c1h,0c1h,071h,071h,071h,0c7h	; 06d0  AAQAAAQAr...qqq.
	defb 070h,072h,072h,0c7h,072h,0c7h,072h,0c1h,071h,071h,071h,071h,071h,071h,071h,071h	; 06e0  prr.r.r.qqqqqqqq
	defb 0c1h,021h,031h,031h,0c1h,0c1h,021h,031h,0c1h,021h,0c1h,010h,0c1h,071h,071h,071h	; 06f0  .!11..!1.!...qqq
	defb 051h,041h,041h,041h,051h,041h,041h,041h,0c7h,071h,0c7h,071h,071h,070h,070h,070h	; 0700  QAAAQAAA.q.qqppp
	defb 0c1h,072h,0c7h,0c7h,071h,0c7h,071h,071h,0c1h,021h,0c1h,021h,0c1h,0c1h,0c7h,0c1h	; 0710  .r..q.qq.!.!....
	defb 0c1h,032h,0c2h,0c1h,0c1h,041h,071h,071h,021h,0c7h,072h,0c7h,0c7h,071h,070h,070h	; 0720  .2...Aqq!.r..qpp
	defb 071h,0c7h,072h,0c1h,0c1h,0c7h,071h,071h,021h,0c1h,0c1h,021h,0c1h,0c1h,0c1h,071h	; 0730  q.r...qq!..!...q
	defb 071h,071h,071h,0c1h,0c1h,071h,071h,071h,010h,071h,071h,071h,071h,071h,0c7h,071h	; 0740  qqq..qqq.qqqqq.q
	defb 010h,0c1h,0c1h,010h,0c1h,021h,0c1h,0c1h,0c2h,0c3h,0c2h,032h,0c2h,0c2h,0c3h,0c2h	; 0750  .....!.....2....
	defb 0c1h,0c2h,021h,0c2h,0c2h,021h,021h,021h,071h,071h,071h,071h,071h,071h,071h,071h	; 0760  ..!..!!!qqqqqqqq
	defb 071h,071h,071h,071h,071h,071h,071h,071h,021h,021h,0c1h,021h,021h,021h,0c1h,021h	; 0770  qqqqqqqq!!.!!!.!
	defb 0c2h,0c2h,021h,0c1h,021h,0c1h,021h,0c1h,000h,000h,000h,000h,000h,000h,000h,000h	; 0780  ..!.!.!.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0790  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 07a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 07b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 07c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 07d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 07e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,051h,041h,0e5h,0e4h,0e1h,0f4h,0e4h,041h	; 07f0  ........QA.....A
