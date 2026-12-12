; ==========================================================================
; Barunba - Namcot (1990) - MSX2 - disquete - en_mac
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x00000


; ----------------------------------------------------------------------
; DATOS sin identificar  0x0000..0x611f  (24863 bytes)
DATA_0000:
	defb 03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0000  .---------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0010  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0020  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0030  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh	; 0040  --------...-----
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,081h,05eh,081h,05eh,081h,05eh	; 0050  ----------.^.^.^
	defb 009h,082h,061h,082h,06eh,082h,071h,082h,06dh,081h,040h,082h,06ch,082h,060h,082h	; 0060  ..a.n.q.m.@.l.`.
	defb 062h,082h,071h,082h,06eh,081h,05eh,081h,05eh,081h,05eh,02dh,02dh,02dh,02dh,02dh	; 0070  b.q.n.^.^.^-----
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0080  ----------------
	defb 02dh,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0090  -...------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 00a0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 00b0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 00c0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,03bh,009h,009h	; 00d0  -----------.....
	defb 04dh,061h,070h,05fh,058h,02ch,04dh,061h,070h,05fh,059h,02ch,056h,063h,074h,02ch	; 00e0  Map_X,Map_Y,Vct,
	defb 042h,075h,066h,02ch,041h,070h,070h,05fh,058h,02ch,041h,070h,070h,05fh,059h,00dh	; 00f0  Buf,App_X,App_Y.
	defb 00ah,03bh,009h,024h,042h,04fh,052h,04eh,009h,030h,030h,030h,038h,048h,02ch,030h	; 0100  ...$BORN.0008H,0
	defb 030h,030h,030h,048h,02ch,030h,030h,048h,02ch,020h,02dh,031h,02ch,020h,020h,020h	; 0110  000H,00H, -1,
	defb 033h,031h,02ch,020h,020h,020h,030h,032h,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh	; 0120  31,   02...-----
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0130  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0140  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0150  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0160  ----------------
	defb 02dh,02dh,00dh,00ah,024h,042h,04fh,052h,04eh,03ah,009h,04dh,041h,043h,052h,04fh	; 0170  --..$BORN:.MACRO
	defb 009h,058h,030h,02ch,058h,031h,02ch,058h,032h,02ch,058h,033h,02ch,058h,034h,02ch	; 0180  .X0,X1,X2,X3,X4,
	defb 058h,035h,00dh,00ah,009h,044h,057h,009h,058h,031h,02ch,058h,030h,00dh,00ah,009h	; 0190  X5...DW.X1,X0...
	defb 044h,042h,009h,058h,032h,02ch,058h,033h,00dh,00ah,009h,044h,042h,009h,058h,035h	; 01a0  DB.X2,X3...DB.X5
	defb 02ch,058h,034h,00dh,00ah,009h,045h,04eh,044h,04dh,00dh,00ah,00dh,00ah,03bh,02dh	; 01b0  ,X4...ENDM.....-
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 01c0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 01d0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 01e0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 01f0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0200  ------...-------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,081h,05eh,081h,05eh,081h,05eh,009h,082h	; 0210  --------.^.^.^..
	defb 065h,082h,06eh,082h,071h,082h,06ch,081h,040h,082h,06ch,082h,060h,082h,062h,082h	; 0220  e.n.q.l.@.l.`.b.
	defb 071h,082h,06eh,081h,05eh,081h,05eh,081h,05eh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0230  q.n.^.^.^-------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh	; 0240  ---------------.
	defb 00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0250  ..--------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0260  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0270  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0280  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,03bh,009h,009h,04ch,065h	; 0290  ---------.....Le
	defb 06eh,020h,058h,02ch,04ch,065h,06eh,020h,059h,02ch,020h,020h,020h,020h,04fh,066h	; 02a0  n X,Len Y,    Of
	defb 066h,073h,065h,074h,020h,058h,02ch,04fh,066h,066h,073h,065h,074h,020h,059h,02ch	; 02b0  fset X,Offset Y,
	defb 020h,020h,020h,020h,04ah,075h,064h,067h,065h,020h,076h,065h,063h,06fh,074h,072h	; 02c0      Judge vecotr
	defb 00dh,00ah,03bh,009h,024h,046h,04fh,052h,04dh,042h,009h,030h,030h,020h,020h,020h	; 02d0  ....$FORMB.00
	defb 02ch,030h,030h,020h,020h,020h,02ch,020h,020h,020h,020h,030h,030h,020h,020h,020h	; 02e0  ,00   ,    00
	defb 020h,020h,020h,02ch,030h,030h,020h,020h,020h,020h,020h,020h,02ch,020h,020h,020h	; 02f0     ,00      ,
	defb 020h,030h,030h,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0300   00...----------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0310  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0320  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0330  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,024h	; 0340  -------------..$
	defb 046h,04fh,052h,04dh,042h,03ah,009h,009h,04dh,041h,043h,052h,04fh,009h,058h,030h	; 0350  FORMB:..MACRO.X0
	defb 02ch,058h,031h,02ch,058h,032h,02ch,058h,033h,02ch,058h,034h,00dh,00ah,009h,009h	; 0360  ,X1,X2,X3,X4....
	defb 044h,042h,009h,058h,031h,02ch,058h,030h,00dh,00ah,009h,009h,044h,042h,009h,058h	; 0370  DB.X1,X0....DB.X
	defb 033h,02ch,058h,032h,00dh,00ah,009h,009h,044h,042h,009h,058h,034h,00dh,00ah,009h	; 0380  3,X2....DB.X4...
	defb 009h,045h,04eh,044h,04dh,00dh,00ah,00dh,00ah,024h,046h,04fh,052h,04dh,053h,03ah	; 0390  .ENDM....$FORMS:
	defb 009h,009h,04dh,041h,043h,052h,04fh,009h,058h,030h,02ch,058h,031h,02ch,058h,032h	; 03a0  ..MACRO.X0,X1,X2
	defb 00dh,00ah,009h,009h,044h,042h,009h,058h,031h,02ch,058h,030h,00dh,00ah,009h,009h	; 03b0  ....DB.X1,X0....
	defb 044h,042h,009h,058h,032h,00dh,00ah,009h,009h,045h,04eh,044h,04dh,00dh,00ah,00dh	; 03c0  DB.X2....ENDM...
	defb 00ah,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 03d0  ....------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 03e0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 03f0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0400  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,03bh,009h,009h	; 0410  -----------.....
	defb 009h,082h,063h,082h,060h,082h,073h,082h,060h,009h,082h,065h,082h,06eh,082h,071h	; 0420  ..c.`.s.`..e.n.q
	defb 082h,06ch,082h,060h,082h,073h,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0430  .l.`.s...-------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0440  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0450  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0460  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0470  ----------------
	defb 00dh,00ah,03bh,009h,009h,009h,082h,086h,082h,08fh,082h,092h,009h,009h,082h,061h	; 0480  ...............a
	defb 082h,066h,009h,009h,009h,081h,069h,092h,050h,088h,0cah,081h,06ah,00dh,00ah,03bh	; 0490  .f....i.P...j...
	defb 009h,009h,009h,082h,086h,082h,08fh,082h,092h,009h,009h,082h,072h,082h,090h,082h	; 04a0  ............r...
	defb 092h,082h,089h,082h,094h,082h,085h,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh	; 04b0  ..........------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 04c0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 04d0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 04e0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 04f0  ----------------
	defb 02dh,00dh,00ah,03bh,009h,044h,042h,009h,04ah,06eh,009h,009h,03bh,04ah,075h,064h	; 0500  -....DB.Jn...Jud
	defb 067h,065h,020h,076h,065h,063h,074h,06fh,072h,00dh,00ah,03bh,009h,044h,042h,009h	; 0510  ge vector....DB.
	defb 06eh,009h,009h,03bh,095h,05ch,08eh,0a6h,082h,0b7h,082h,0e9h,081h,040h,082h,06eh	; 0520  n....\.......@.n
	defb 082h,061h,082h,069h,082h,0cch,081h,040h,096h,087h,090h,094h,00dh,00ah,03bh,00dh	; 0530  .a.i...@........
	defb 00ah,03bh,009h,044h,042h,009h,059h,02ch,058h,009h,009h,03bh,092h,086h,090h,053h	; 0540  ...DB.Y,X......S
	defb 08dh,0c0h,095h,057h,082h,0a9h,082h,0e7h,082h,0cch,081h,041h,095h,05ch,08eh,0a6h	; 0550  ...W.......A.\..
	defb 088h,0cah,092h,075h,083h,049h,083h,074h,083h,05ah,083h,062h,083h,067h,00dh,00ah	; 0560  ...u.I.t.Z.b.g..
	defb 03bh,009h,044h,042h,009h,056h,06eh,009h,009h,03bh,053h,070h,072h,020h,070h,061h	; 0570  ..DB.Vn...Spr pa
	defb 074h,020h,06eh,075h,06dh,020h,020h,06fh,072h,020h,020h,043h,068h,072h,020h,076h	; 0580  t num  or  Chr v
	defb 065h,063h,074h,06fh,072h,020h,06eh,075h,06dh,062h,065h,072h,00dh,00ah,03bh,009h	; 0590  ector number....
	defb 02eh,02eh,02eh,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 05a0  ......----------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 05b0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 05c0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 05d0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,03bh	; 05e0  -------------...
	defb 063h,068h,072h,020h,076h,065h,063h,074h,06fh,072h,020h,074h,061h,062h,06ch,065h	; 05f0  chr vector table
	defb 00dh,00ah,03bh,009h,044h,057h,009h,03fh,03fh,03fh,05fh,046h,052h,04dh,030h,030h	; 0600  ....DW.???_FRM00
	defb 009h,03bh,06eh,020h,02bh,020h,030h,00dh,00ah,03bh,009h,044h,057h,009h,03fh,03fh	; 0610  ..n + 0....DW.??
	defb 03fh,05fh,046h,052h,04dh,030h,031h,009h,03bh,06eh,020h,02bh,020h,031h,00dh,00ah	; 0620  ?_FRM01..n + 1..
	defb 03bh,009h,02eh,02eh,02eh,00dh,00ah,03bh,00dh,00ah,03bh,03fh,03fh,03fh,05fh,046h	; 0630  ...........???_F
	defb 052h,04dh,030h,030h,03ah,00dh,00ah,03bh,009h,044h,042h,009h,033h,02ch,033h,009h	; 0640  RM00:....DB.3,3.
	defb 009h,03bh,063h,068h,072h,020h,06ch,065h,06eh,067h,074h,068h,020h,059h,02ch,058h	; 0650  ..chr length Y,X
	defb 00dh,00ah,03bh,009h,044h,042h,009h,030h,030h,030h,02ch,030h,030h,030h,02ch,030h	; 0660  ....DB.000,000,0
	defb 030h,030h,009h,03bh,063h,068h,072h,020h,066h,06fh,072h,06dh,061h,074h,00dh,00ah	; 0670  00..chr format..
	defb 03bh,009h,044h,042h,009h,030h,030h,030h,02ch,030h,030h,030h,02ch,030h,030h,030h	; 0680  ..DB.000,000,000
	defb 00dh,00ah,03bh,009h,044h,042h,009h,030h,030h,030h,02ch,030h,030h,030h,02ch,030h	; 0690  ....DB.000,000,0
	defb 030h,030h,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 06a0  00...-----------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 06b0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 06c0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 06d0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,00dh,00ah	; 06e0  ------------....
	defb 00dh,00ah,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 06f0  .....-----------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0700  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0710  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0720  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,03bh,02dh	; 0730  ------------...-
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,081h,05eh	; 0740  --------------.^
	defb 081h,05eh,081h,05eh,009h,082h,062h,082h,06eh,082h,074h,082h,071h,082h,072h,082h	; 0750  .^.^..b.n.t.q.r.
	defb 064h,081h,040h,082h,06ch,082h,060h,082h,062h,082h,071h,082h,06eh,081h,05eh,081h	; 0760  d.@.l.`.b.q.n.^.
	defb 05eh,081h,05eh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0770  ^.^-------------
	defb 02dh,02dh,02dh,02dh,02dh,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0780  -----...--------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0790  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 07a0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 07b0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh	; 07c0  ---------------.
	defb 00ah,00dh,00ah,03bh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 07d0  ....////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 07e0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 07f0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 0800  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 0810  ////////////////
	defb 00dh,00ah,03bh,009h,009h,082h,066h,082h,06eh,082h,073h,082h,06eh,00dh,00ah,03bh	; 0820  ......f.n.s.n...
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0830  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0840  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0850  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0860  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,03bh,009h	; 0870  ------------....
	defb 047h,06fh,074h,06fh,009h,063h,06fh,06dh,06dh,061h,06eh,064h,009h,009h,009h,03ah	; 0880  Goto.command...:
	defb 009h,064h,065h,066h,062h,009h,067h,06fh,074h,06fh,00dh,00ah,03bh,009h,020h,020h	; 0890  .defb.goto....
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,009h,009h,009h,03ah,009h,064h	; 08a0            ...:.d
	defb 065h,066h,077h,009h,06ch,061h,062h,065h,06ch,00dh,00ah,03bh,02dh,02dh,02dh,02dh	; 08b0  efw.label...----
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 08c0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 08d0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 08e0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 08f0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,024h,047h,04fh,054h,04fh,03ah	; 0900  --------..$GOTO:
	defb 009h,009h,04dh,041h,043h,052h,04fh,009h,058h,030h,00dh,00ah,009h,009h,044h,042h	; 0910  ..MACRO.X0....DB
	defb 009h,047h,04fh,054h,04fh,00dh,00ah,009h,009h,044h,057h,009h,058h,030h,00dh,00ah	; 0920  .GOTO....DW.X0..
	defb 009h,009h,045h,04eh,044h,04dh,00dh,00ah,00dh,00ah,03bh,02fh,02fh,02fh,02fh,02fh	; 0930  ..ENDM...../////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 0940  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 0950  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 0960  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 0970  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,00dh,00ah,03bh,009h,009h,082h,066h,082h,06eh	; 0980  ///////......f.n
	defb 082h,072h,082h,074h,082h,061h,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0990  .r.t.a...-------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 09a0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 09b0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 09c0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 09d0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,00dh,00ah,03bh,009h,047h,06fh,073h,075h,062h,009h,063h	; 09e0  -----....Gosub.c
	defb 06fh,06dh,06dh,061h,06eh,064h,009h,009h,009h,03ah,009h,064h,065h,066h,062h,009h	; 09f0  ommand...:.defb.
	defb 067h,06fh,073h,075h,062h,00dh,00ah,03bh,009h,020h,020h,020h,020h,020h,020h,020h	; 0a00  gosub....
	defb 020h,020h,020h,020h,020h,020h,009h,009h,009h,03ah,009h,064h,065h,066h,077h,009h	; 0a10        ...:.defw.
	defb 06ch,061h,062h,065h,06ch,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0a20  label...--------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0a30  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0a40  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0a50  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0a60  ----------------
	defb 02dh,02dh,02dh,02dh,00dh,00ah,03bh,092h,08dh,081h,040h,081h,069h,082h,050h,081h	; 0a70  ----......@.i.P.
	defb 040h,083h,06ch,083h,058h,083h,065h,083h,042h,083h,093h,083h,04fh,081h,040h,082h	; 0a80  @.l.X.e.B...O.@.
	defb 0cch,082h,0ddh,081h,040h,089h,0c2h,081h,06ah,00dh,00ah,024h,047h,04fh,053h,055h	; 0a90  ....@...j..$GOSU
	defb 042h,03ah,009h,009h,04dh,041h,043h,052h,04fh,009h,058h,030h,00dh,00ah,009h,009h	; 0aa0  B:..MACRO.X0....
	defb 044h,042h,009h,047h,04fh,053h,055h,042h,00dh,00ah,009h,009h,044h,057h,009h,058h	; 0ab0  DB.GOSUB....DW.X
	defb 030h,00dh,00ah,009h,009h,045h,04eh,044h,04dh,00dh,00ah,00dh,00ah,03bh,02fh,02fh	; 0ac0  0....ENDM.....//
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 0ad0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 0ae0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 0af0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 0b00  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,00dh,00ah,03bh,009h,009h,082h	; 0b10  //////////......
	defb 071h,082h,064h,082h,073h,082h,074h,082h,071h,082h,06dh,00dh,00ah,03bh,02dh,02dh	; 0b20  q.d.s.t.q.m...--
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0b30  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0b40  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0b50  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0b60  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,03bh,009h,052h,065h	; 0b70  ----------....Re
	defb 072h,074h,075h,072h,06eh,009h,020h,063h,06fh,06dh,06dh,061h,06eh,064h,009h,009h	; 0b80  rturn. command..
	defb 009h,03ah,009h,064h,065h,066h,062h,009h,072h,065h,074h,075h,072h,06eh,00dh,00ah	; 0b90  .:.defb.return..
	defb 03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0ba0  .---------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0bb0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0bc0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0bd0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,024h	; 0be0  -------------..$
	defb 052h,045h,054h,055h,052h,04eh,03ah,009h,04dh,041h,043h,052h,04fh,00dh,00ah,009h	; 0bf0  RETURN:.MACRO...
	defb 009h,044h,042h,009h,052h,045h,054h,055h,052h,04eh,00dh,00ah,009h,009h,045h,04eh	; 0c00  .DB.RETURN....EN
	defb 044h,04dh,00dh,00ah,00dh,00ah,03bh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 0c10  DM...../////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 0c20  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 0c30  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 0c40  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 0c50  ////////////////
	defb 02fh,02fh,02fh,00dh,00ah,03bh,009h,009h,089h,0bdh,082h,0e0h,081h,040h,08dh,073h	; 0c60  ///..........@.s
	defb 082h,0edh,082h,0c8h,082h,0a2h,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0c70  .........-------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0c80  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0c90  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0ca0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0cb0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,00dh,00ah,03bh,009h,04eh,04fh,04eh,009h,009h,009h,009h	; 0cc0  -----....NON....
	defb 03bh,009h,064h,065h,066h,062h,009h,06eh,06fh,06eh,00dh,00ah,03bh,02dh,02dh,02dh	; 0cd0  ..defb.non...---
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0ce0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0cf0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0d00  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0d10  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,024h,04eh,04fh,04eh,03ah	; 0d20  ---------..$NON:
	defb 009h,009h,04dh,041h,043h,052h,04fh,00dh,00ah,009h,009h,044h,042h,009h,04eh,04fh	; 0d30  ..MACRO....DB.NO
	defb 04eh,00dh,00ah,009h,009h,045h,04eh,044h,04dh,00dh,00ah,00dh,00ah,03bh,02fh,02fh	; 0d40  N....ENDM.....//
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 0d50  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 0d60  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 0d70  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 0d80  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,00dh,00ah,03bh,009h,009h,083h	; 0d90  //////////......
	defb 08fh,081h,05bh,083h,04eh,081h,040h,082h,0f0h,081h,040h,092h,0bch,090h,0dah,081h	; 0da0  ..[.N.@...@.....
	defb 040h,08fh,091h,082h,0abh,08ah,0b7h,082h,0a6h,082h,0e9h,009h,081h,069h,082h,050h	; 0db0  @............i.P
	defb 081h,040h,082h,082h,082h,099h,082h,094h,082h,085h,081h,040h,083h,05eh,083h,043h	; 0dc0  .@.........@.^.C
	defb 083h,076h,081h,06ah,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0dd0  .v.j...---------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0de0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0df0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0e00  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0e10  ----------------
	defb 02dh,02dh,02dh,00dh,00ah,03bh,009h,04ch,044h,05fh,049h,058h,042h,009h,009h,009h	; 0e20  ---....LD_IXB...
	defb 009h,03bh,009h,064h,065h,066h,062h,009h,04ch,044h,05fh,069h,078h,062h,00dh,00ah	; 0e30  ...defb.LD_ixb..
	defb 03bh,009h,009h,009h,009h,009h,03bh,009h,064h,065h,066h,062h,009h,062h,075h,066h	; 0e40  ........defb.buf
	defb 066h,065h,072h,020h,06eh,075h,06dh,062h,065h,072h,00dh,00ah,03bh,009h,009h,009h	; 0e50  fer number......
	defb 009h,009h,03bh,009h,064h,065h,066h,062h,009h,065h,071h,075h,020h,06ch,061h,062h	; 0e60  ....defb.equ lab
	defb 065h,06ch,00dh,00ah,03bh,009h,009h,009h,009h,009h,03bh,009h,064h,065h,066h,062h	; 0e70  el..........defb
	defb 009h,06eh,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0e80  .n...-----------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0e90  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0ea0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0eb0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 0ec0  ----------------
	defb 02dh,00dh,00ah,03bh,009h,069h,066h,009h,042h,075h,066h,066h,065h,072h,020h,06eh	; 0ed0  -....if.Buffer n
	defb 075h,06dh,062h,065h,072h,020h,03dh,020h,02dh,031h,020h,009h,074h,068h,065h,06eh	; 0ee0  umber = -1 .then
	defb 009h,079h,06fh,075h,072h,073h,065h,06ch,066h,00dh,00ah,03bh,092h,08dh,081h,046h	; 0ef0  .yourself......F
	defb 009h,082h,08dh,082h,083h,082h,081h,082h,08ch,081h,041h,082h,088h,081h,040h,082h	; 0f00  ..........A...@.
	defb 0cdh,081h,040h,095h,073h,089h,0c2h,081h,049h,009h,081h,069h,082h,087h,082h,08fh	; 0f10  ..@.s...I..i....
	defb 082h,094h,082h,08fh,081h,040h,082h,0f0h,081h,040h,08eh,067h,097h,070h,082h,0b7h	; 0f20  .....@...@.g.p..
	defb 082h,0d7h,082h,0b5h,081h,06ah,00dh,00ah,024h,04ch,044h,05fh,049h,058h,042h,03ah	; 0f30  .....j..$LD_IXB:
	defb 009h,04dh,041h,043h,052h,04fh,009h,058h,030h,02ch,058h,031h,02ch,058h,032h,00dh	; 0f40  .MACRO.X0,X1,X2.
	defb 00ah,009h,009h,044h,042h,009h,04ch,044h,05fh,049h,058h,042h,00dh,00ah,009h,009h	; 0f50  ...DB.LD_IXB....
	defb 044h,042h,009h,058h,030h,00dh,00ah,009h,009h,044h,042h,009h,058h,031h,00dh,00ah	; 0f60  DB.X0....DB.X1..
	defb 009h,009h,044h,042h,009h,058h,032h,00dh,00ah,009h,009h,045h,04eh,044h,04dh,00dh	; 0f70  ..DB.X2....ENDM.
	defb 00ah,00dh,00ah,03bh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 0f80  ....////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 0f90  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 0fa0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 0fb0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 0fc0  ////////////////
	defb 00dh,00ah,03bh,009h,009h,083h,08fh,081h,05bh,083h,04eh,081h,040h,082h,0f0h,081h	; 0fd0  ........[.N.@...
	defb 040h,092h,0bch,090h,0dah,081h,040h,08fh,091h,082h,0abh,08ah,0b7h,082h,0a6h,082h	; 0fe0  @.....@.........
	defb 0e9h,009h,081h,069h,082h,050h,081h,040h,082h,097h,082h,08fh,082h,092h,082h,084h	; 0ff0  ...i.P.@........
	defb 081h,040h,083h,05eh,083h,043h,083h,076h,081h,06ah,00dh,00ah,03bh,02dh,02dh,02dh	; 1000  .@.^.C.v.j...---
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1010  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1020  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1030  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1040  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,03bh,009h,04ch,044h,05fh	; 1050  ---------....LD_
	defb 049h,058h,057h,009h,009h,009h,009h,03bh,009h,064h,065h,066h,062h,009h,04ch,044h	; 1060  IXW......defb.LD
	defb 05fh,069h,078h,077h,00dh,00ah,03bh,009h,009h,009h,009h,009h,03bh,009h,064h,065h	; 1070  _ixw..........de
	defb 066h,062h,009h,062h,075h,066h,066h,065h,072h,020h,06eh,075h,06dh,062h,065h,072h	; 1080  fb.buffer number
	defb 00dh,00ah,03bh,009h,009h,009h,009h,009h,03bh,009h,064h,065h,066h,062h,009h,065h	; 1090  ..........defb.e
	defb 071h,075h,020h,06ch,061h,062h,065h,06ch,020h,020h,020h,020h,06ch,06fh,077h,00dh	; 10a0  qu label    low.
	defb 00ah,03bh,009h,009h,009h,009h,009h,03bh,009h,064h,065h,066h,077h,009h,061h,064h	; 10b0  .........defw.ad
	defb 072h,065h,073h,073h,009h,028h,064h,062h,009h,079h,02ch,078h,029h,00dh,00ah,03bh	; 10c0  ress.(db.y,x)...
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 10d0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 10e0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 10f0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1100  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,03bh,009h	; 1110  ------------....
	defb 069h,066h,009h,042h,075h,066h,066h,065h,072h,020h,06eh,075h,06dh,062h,065h,072h	; 1120  if.Buffer number
	defb 020h,03dh,020h,02dh,031h,020h,009h,074h,068h,065h,06eh,009h,079h,06fh,075h,072h	; 1130   = -1 .then.your
	defb 073h,065h,06ch,066h,00dh,00ah,03bh,092h,08dh,081h,046h,009h,08eh,0a9h,095h,0aah	; 1140  self......F.....
	defb 082h,0cch,081h,040h,082h,08dh,082h,083h,082h,081h,082h,08ch,081h,041h,082h,088h	; 1150  ...@.........A..
	defb 081h,040h,082h,0cdh,081h,040h,095h,073h,089h,0c2h,081h,049h,009h,081h,069h,082h	; 1160  .@...@.s...I..i.
	defb 087h,082h,08fh,082h,094h,082h,08fh,081h,040h,082h,0f0h,081h,040h,08eh,067h,097h	; 1170  ........@...@.g.
	defb 070h,082h,0b7h,082h,0d7h,082h,0b5h,081h,06ah,00dh,00ah,024h,04ch,044h,05fh,049h	; 1180  p.......j..$LD_I
	defb 058h,057h,03ah,009h,04dh,041h,043h,052h,04fh,009h,058h,030h,02ch,058h,031h,02ch	; 1190  XW:.MACRO.X0,X1,
	defb 058h,032h,00dh,00ah,009h,009h,044h,042h,009h,04ch,044h,05fh,049h,058h,057h,00dh	; 11a0  X2....DB.LD_IXW.
	defb 00ah,009h,009h,044h,042h,009h,058h,030h,00dh,00ah,009h,009h,044h,042h,009h,058h	; 11b0  ...DB.X0....DB.X
	defb 031h,00dh,00ah,009h,009h,044h,057h,009h,058h,032h,00dh,00ah,009h,009h,045h,04eh	; 11c0  1....DW.X2....EN
	defb 044h,04dh,00dh,00ah,00dh,00ah,03bh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 11d0  DM...../////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 11e0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 11f0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 1200  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 1210  ////////////////
	defb 02fh,02fh,02fh,00dh,00ah,03bh,009h,009h,083h,08fh,081h,05bh,083h,04eh,081h,040h	; 1220  ///........[.N.@
	defb 082h,0cch,081h,040h,083h,072h,083h,062h,083h,067h,082h,0f0h,081h,040h,092h,0bch	; 1230  ...@.r.b.g...@..
	defb 090h,0dah,081h,040h,08fh,091h,082h,0abh,08ah,0b7h,082h,0a6h,082h,0e9h,009h,00dh	; 1240  ...@............
	defb 00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1250  ..--------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1260  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1270  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1280  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah	; 1290  --------------..
	defb 03bh,009h,053h,045h,054h,05fh,049h,058h,042h,009h,009h,009h,009h,03bh,009h,064h	; 12a0  ..SET_IXB......d
	defb 065h,066h,062h,009h,073h,065h,074h,05fh,069h,078h,062h,020h,06fh,072h,020h,072h	; 12b0  efb.set_ixb or r
	defb 065h,073h,05fh,069h,078h,062h,00dh,00ah,03bh,009h,052h,045h,053h,05fh,049h,058h	; 12c0  es_ixb....RES_IX
	defb 042h,009h,009h,009h,009h,03bh,009h,064h,065h,066h,062h,009h,062h,075h,066h,066h	; 12d0  B......defb.buff
	defb 065h,072h,020h,06eh,075h,06dh,062h,065h,072h,00dh,00ah,03bh,009h,009h,009h,009h	; 12e0  er number.......
	defb 009h,03bh,009h,064h,065h,066h,062h,009h,065h,071h,075h,020h,06ch,061h,062h,065h	; 12f0  ...defb.equ labe
	defb 06ch,00dh,00ah,03bh,009h,009h,009h,009h,009h,03bh,009h,064h,065h,066h,062h,009h	; 1300  l..........defb.
	defb 062h,069h,074h,020h,06eh,075h,06dh,062h,065h,072h,020h,05bh,030h,07eh,037h,05dh	; 1310  bit number [0~7]
	defb 00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1320  ...-------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1330  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1340  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1350  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh	; 1360  ---------------.
	defb 00ah,03bh,009h,069h,066h,009h,042h,075h,066h,066h,065h,072h,020h,06eh,075h,06dh	; 1370  ...if.Buffer num
	defb 062h,065h,072h,020h,03dh,020h,02dh,031h,020h,009h,074h,068h,065h,06eh,009h,079h	; 1380  ber = -1 .then.y
	defb 06fh,075h,072h,073h,065h,06ch,066h,00dh,00ah,03bh,092h,08dh,081h,046h,009h,082h	; 1390  ourself......F..
	defb 08dh,082h,083h,082h,081h,082h,08ch,081h,041h,082h,088h,081h,040h,082h,0cdh,081h	; 13a0  ........A...@...
	defb 040h,095h,073h,089h,0c2h,081h,049h,009h,081h,069h,082h,087h,082h,08fh,082h,094h	; 13b0  @.s...I..i......
	defb 082h,08fh,081h,040h,082h,0f0h,081h,040h,08eh,067h,097h,070h,082h,0b7h,082h,0d7h	; 13c0  ...@...@.g.p....
	defb 082h,0b5h,081h,06ah,00dh,00ah,00dh,00ah,024h,053h,045h,054h,05fh,049h,058h,042h	; 13d0  ...j....$SET_IXB
	defb 03ah,009h,04dh,041h,043h,052h,04fh,009h,058h,030h,02ch,058h,031h,02ch,058h,032h	; 13e0  :.MACRO.X0,X1,X2
	defb 00dh,00ah,009h,009h,044h,042h,009h,053h,045h,054h,05fh,049h,058h,042h,00dh,00ah	; 13f0  ....DB.SET_IXB..
	defb 009h,009h,044h,042h,009h,058h,030h,00dh,00ah,009h,009h,044h,042h,009h,058h,031h	; 1400  ..DB.X0....DB.X1
	defb 00dh,00ah,009h,009h,044h,042h,009h,058h,032h,00dh,00ah,009h,009h,045h,04eh,044h	; 1410  ....DB.X2....END
	defb 04dh,00dh,00ah,00dh,00ah,024h,052h,045h,053h,05fh,049h,058h,042h,03ah,009h,04dh	; 1420  M....$RES_IXB:.M
	defb 041h,043h,052h,04fh,009h,058h,030h,02ch,058h,031h,02ch,058h,032h,00dh,00ah,009h	; 1430  ACRO.X0,X1,X2...
	defb 009h,044h,042h,009h,052h,045h,053h,05fh,049h,058h,042h,00dh,00ah,009h,009h,044h	; 1440  .DB.RES_IXB....D
	defb 042h,009h,058h,030h,00dh,00ah,009h,009h,044h,042h,009h,058h,031h,00dh,00ah,009h	; 1450  B.X0....DB.X1...
	defb 009h,044h,042h,009h,058h,032h,00dh,00ah,009h,009h,045h,04eh,044h,04dh,00dh,00ah	; 1460  .DB.X2....ENDM..
	defb 00dh,00ah,03bh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 1470  .../////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 1480  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 1490  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 14a0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,00dh	; 14b0  ///////////////.
	defb 00ah,03bh,009h,009h,083h,076h,083h,08dh,083h,04fh,083h,089h,083h,080h,081h,040h	; 14c0  .....v...O.....@
	defb 083h,054h,083h,075h,083h,08bh,081h,05bh,083h,060h,083h,093h,081h,040h,082h,0f0h	; 14d0  .T.u...[.`...@..
	defb 081h,040h,081h,040h,081h,040h,083h,052h,081h,05bh,083h,08bh,00dh,00ah,03bh,02dh	; 14e0  .@.@.@.R.[.....-
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 14f0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1500  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1510  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1520  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,03bh,009h,04ah	; 1530  -----------....J
	defb 055h,04dh,050h,009h,009h,009h,009h,03bh,009h,064h,065h,066h,062h,009h,06ah,075h	; 1540  UMP......defb.ju
	defb 06dh,070h,00dh,00ah,03bh,009h,009h,009h,009h,009h,03bh,009h,064h,065h,066h,077h	; 1550  mp..........defw
	defb 009h,061h,064h,072h,065h,073h,073h,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh	; 1560  .adress...------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1570  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1580  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1590  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 15a0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,024h,04ah,055h,04dh,050h,03ah,009h,009h	; 15b0  ------..$JUMP:..
	defb 04dh,041h,043h,052h,04fh,009h,058h,030h,00dh,00ah,009h,009h,044h,042h,009h,04ah	; 15c0  MACRO.X0....DB.J
	defb 055h,04dh,050h,00dh,00ah,009h,009h,044h,057h,009h,058h,030h,00dh,00ah,009h,009h	; 15d0  UMP....DW.X0....
	defb 045h,04eh,044h,04dh,00dh,00ah,00dh,00ah,00dh,00ah,03bh,02fh,02fh,02fh,02fh,02fh	; 15e0  ENDM......./////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 15f0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 1600  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 1610  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 1620  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,00dh,00ah,03bh,009h,082h,072h,082h,064h,082h	; 1630  ///////.....r.d.
	defb 073h,082h,076h,009h,009h,082h,072h,082h,064h,082h,073h,009h,009h,082h,061h,082h	; 1640  s.v...r.d.s...a.
	defb 068h,082h,073h,081h,043h,081h,069h,082h,076h,082h,06eh,082h,071h,082h,06ah,082h	; 1650  h.s.C.i.v.n.q.j.
	defb 04fh,081h,06ah,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1660  O.j...----------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1670  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1680  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1690  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 16a0  ----------------
	defb 02dh,02dh,00dh,00ah,03bh,009h,073h,065h,074h,077h,009h,009h,009h,009h,03bh,009h	; 16b0  --....setw......
	defb 064h,065h,066h,062h,009h,073h,065h,074h,077h,02ch,062h,069h,074h,00dh,00ah,03bh	; 16c0  defb.setw,bit...
	defb 009h,009h,009h,009h,009h,03bh,009h,064h,065h,066h,077h,009h,077h,06fh,072h,06bh	; 16d0  .......defw.work
	defb 020h,061h,064h,072h,065h,073h,073h,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh	; 16e0   adress...------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 16f0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1700  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1710  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1720  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,024h,053h,045h,054h,057h,03ah,009h,009h	; 1730  ------..$SETW:..
	defb 04dh,041h,043h,052h,04fh,009h,058h,030h,00dh,00ah,009h,009h,044h,042h,009h,053h	; 1740  MACRO.X0....DB.S
	defb 045h,054h,057h,00dh,00ah,009h,009h,044h,057h,009h,058h,030h,00dh,00ah,009h,009h	; 1750  ETW....DW.X0....
	defb 045h,04eh,044h,04dh,00dh,00ah,00dh,00ah,03bh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 1760  ENDM.....///////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 1770  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 1780  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 1790  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 17a0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,00dh,00ah,03bh,009h,082h,071h,082h,064h,082h,072h,082h	; 17b0  /////.....q.d.r.
	defb 076h,009h,009h,082h,071h,082h,064h,082h,072h,009h,009h,082h,061h,082h,068h,082h	; 17c0  v...q.d.r...a.h.
	defb 073h,081h,043h,081h,069h,082h,076h,082h,06eh,082h,071h,082h,06ah,082h,04fh,081h	; 17d0  s.C.i.v.n.q.j.O.
	defb 06ah,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 17e0  j...------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 17f0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1800  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1810  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1820  ----------------
	defb 00dh,00ah,03bh,009h,072h,065h,073h,077h,009h,009h,009h,009h,03bh,009h,064h,065h	; 1830  ....resw......de
	defb 066h,062h,009h,072h,065h,073h,077h,02ch,062h,069h,074h,00dh,00ah,03bh,009h,009h	; 1840  fb.resw,bit.....
	defb 009h,009h,009h,03bh,009h,064h,065h,066h,077h,009h,077h,06fh,072h,06bh,020h,061h	; 1850  .....defw.work a
	defb 064h,072h,065h,073h,073h,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1860  dress...--------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1870  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1880  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1890  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 18a0  ----------------
	defb 02dh,02dh,02dh,02dh,00dh,00ah,024h,052h,045h,053h,057h,03ah,009h,009h,04dh,041h	; 18b0  ----..$RESW:..MA
	defb 043h,052h,04fh,009h,058h,030h,00dh,00ah,009h,009h,044h,042h,009h,052h,045h,053h	; 18c0  CRO.X0....DB.RES
	defb 057h,00dh,00ah,009h,009h,044h,057h,009h,058h,030h,00dh,00ah,009h,009h,045h,04eh	; 18d0  W....DW.X0....EN
	defb 044h,04dh,00dh,00ah,00dh,00ah,03bh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 18e0  DM...../////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 18f0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 1900  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 1910  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 1920  ////////////////
	defb 02fh,02fh,02fh,00dh,00ah,03bh,009h,069h,066h,05fh,068h,072h,064h,073h,020h,009h	; 1930  ///....if_hrds .
	defb 063h,06fh,06dh,06dh,061h,06eh,064h,009h,009h,03ah,009h,064h,065h,066h,062h,009h	; 1940  command..:.defb.
	defb 069h,066h,05fh,068h,072h,064h,073h,00dh,00ah,03bh,009h,009h,009h,009h,009h,03ah	; 1950  if_hrds........:
	defb 009h,064h,065h,066h,062h,009h,062h,075h,066h,066h,065h,072h,020h,06eh,075h,06dh	; 1960  .defb.buffer num
	defb 062h,065h,072h,00dh,00ah,03bh,009h,009h,009h,009h,009h,03ah,009h,064h,065h,066h	; 1970  ber........:.def
	defb 062h,009h,059h,020h,06fh,066h,066h,073h,065h,074h,020h,028h,063h,068h,072h,029h	; 1980  b.Y offset (chr)
	defb 00dh,00ah,03bh,009h,009h,009h,009h,009h,03ah,009h,064h,065h,066h,062h,009h,058h	; 1990  ........:.defb.X
	defb 020h,06fh,066h,066h,073h,065h,074h,020h,028h,063h,068h,072h,029h,00dh,00ah,03bh	; 19a0   offset (chr)...
	defb 009h,009h,009h,009h,009h,03ah,009h,064h,065h,066h,062h,009h,044h,069h,073h,074h	; 19b0  .....:.defb.Dist
	defb 061h,06eh,063h,065h,020h,028h,063h,068h,072h,029h,00dh,00ah,03bh,009h,009h,009h	; 19c0  ance (chr)......
	defb 009h,009h,03ah,009h,064h,065h,066h,077h,009h,074h,072h,075h,065h,020h,061h,064h	; 19d0  ..:.defw.true ad
	defb 072h,065h,073h,073h,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 19e0  ress...---------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 19f0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1a00  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1a10  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1a20  ----------------
	defb 02dh,02dh,02dh,00dh,00ah,03bh,082h,0e0h,082h,0b5h,081h,040h,08eh,077h,092h,0e8h	; 1a30  ---........@.w..
	defb 083h,06fh,083h,062h,083h,074h,083h,040h,082h,0cch,081h,06dh,08eh,0e5h,090h,06ch	; 1a40  .o.b.t.@...m...l
	defb 08ch,0f6h,081h,06eh,082h,0c6h,082h,0cch,08bh,097h,097h,0a3h,082h,0aah,081h,041h	; 1a50  ...n...........A
	defb 08eh,077h,092h,0e8h,092h,06ch,088h,0c8h,089h,0bah,082h,0c5h,082h,0a0h,082h,0eah	; 1a60  .w...l..........
	defb 082h,0ceh,081h,041h,082h,069h,082h,074h,082h,06ch,082h,06fh,082h,0b7h,082h,0e9h	; 1a70  ...A.i.t.l.o....
	defb 081h,042h,00dh,00ah,03bh,009h,069h,066h,009h,042h,075h,066h,066h,065h,072h,020h	; 1a80  .B....if.Buffer
	defb 06eh,075h,06dh,062h,065h,072h,020h,03dh,020h,02dh,031h,020h,009h,074h,068h,065h	; 1a90  number = -1 .the
	defb 06eh,009h,079h,06fh,075h,072h,073h,065h,06ch,066h,00dh,00ah,024h,049h,046h,05fh	; 1aa0  n.yourself..$IF_
	defb 048h,052h,044h,053h,03ah,009h,04dh,041h,043h,052h,04fh,009h,058h,030h,02ch,058h	; 1ab0  HRDS:.MACRO.X0,X
	defb 031h,02ch,058h,032h,02ch,058h,033h,02ch,058h,034h,00dh,00ah,009h,009h,044h,042h	; 1ac0  1,X2,X3,X4....DB
	defb 009h,049h,046h,05fh,048h,052h,044h,053h,00dh,00ah,009h,009h,044h,042h,009h,058h	; 1ad0  .IF_HRDS....DB.X
	defb 030h,00dh,00ah,009h,009h,044h,042h,009h,058h,032h,00dh,00ah,009h,009h,044h,042h	; 1ae0  0....DB.X2....DB
	defb 009h,058h,031h,00dh,00ah,009h,009h,044h,042h,009h,058h,033h,00dh,00ah,009h,009h	; 1af0  .X1....DB.X3....
	defb 044h,057h,009h,058h,034h,00dh,00ah,009h,009h,045h,04eh,044h,04dh,00dh,00ah,00dh	; 1b00  DW.X4....ENDM...
	defb 00ah,03bh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 1b10  ..//////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 1b20  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 1b30  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 1b40  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,00dh,00ah	; 1b50  //////////////..
	defb 03bh,009h,069h,066h,05fh,062h,075h,066h,06eh,063h,020h,009h,063h,06fh,06dh,06dh	; 1b60  ..if_bufnc .comm
	defb 061h,06eh,064h,009h,009h,03ah,009h,064h,065h,066h,062h,009h,069h,066h,062h,075h	; 1b70  and..:.defb.ifbu
	defb 066h,06eh,063h,00dh,00ah,03bh,009h,009h,009h,009h,009h,03ah,009h,064h,065h,066h	; 1b80  fnc........:.def
	defb 062h,009h,062h,075h,066h,066h,065h,072h,020h,06eh,075h,06dh,062h,065h,072h,00dh	; 1b90  b.buffer number.
	defb 00ah,03bh,009h,009h,009h,009h,009h,03ah,009h,064h,065h,066h,077h,009h,074h,072h	; 1ba0  .......:.defw.tr
	defb 075h,065h,020h,061h,064h,072h,065h,073h,073h,00dh,00ah,03bh,02dh,02dh,02dh,02dh	; 1bb0  ue adress...----
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1bc0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1bd0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1be0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1bf0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,03bh,082h,0e0h,082h,0b5h,081h	; 1c00  --------........
	defb 040h,083h,06fh,083h,062h,083h,074h,083h,040h,082h,0aah,081h,040h,082h,06dh,082h	; 1c10  @.o.b.t.@...@.m.
	defb 06eh,082h,073h,081h,040h,082h,062h,082h,06bh,082h,064h,082h,060h,082h,071h,082h	; 1c20  n.s.@.b.k.d.`.q.
	defb 0c5h,081h,040h,082h,0a0h,082h,0eah,082h,0ceh,081h,041h,082h,069h,082h,074h,082h	; 1c30  ..@.......A.i.t.
	defb 06ch,082h,06fh,082h,0b7h,082h,0e9h,081h,042h,00dh,00ah,024h,049h,046h,05fh,042h	; 1c40  l.o.....B..$IF_B
	defb 055h,046h,04eh,043h,03ah,009h,04dh,041h,043h,052h,04fh,009h,058h,030h,02ch,058h	; 1c50  UFNC:.MACRO.X0,X
	defb 031h,00dh,00ah,009h,009h,044h,042h,009h,049h,046h,05fh,042h,055h,046h,04eh,043h	; 1c60  1....DB.IF_BUFNC
	defb 00dh,00ah,009h,009h,044h,042h,009h,058h,030h,00dh,00ah,009h,009h,044h,057h,009h	; 1c70  ....DB.X0....DW.
	defb 058h,031h,00dh,00ah,009h,009h,045h,04eh,044h,04dh,00dh,00ah,00dh,00ah,03bh,02fh	; 1c80  X1....ENDM...../
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 1c90  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 1ca0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 1cb0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 1cc0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,00dh,00ah,03bh,009h,069h	; 1cd0  ///////////....i
	defb 066h,077h,069h,020h,009h,009h,063h,06fh,06dh,06dh,061h,06eh,064h,009h,009h,03ah	; 1ce0  fwi ..command..:
	defb 009h,064h,065h,066h,062h,009h,069h,066h,077h,069h,00dh,00ah,03bh,009h,009h,009h	; 1cf0  .defb.ifwi......
	defb 009h,009h,03ah,009h,064h,065h,066h,077h,009h,077h,06fh,072h,06bh,020h,061h,064h	; 1d00  ..:.defw.work ad
	defb 072h,065h,073h,073h,00dh,00ah,03bh,009h,009h,009h,009h,009h,03ah,009h,064h,065h	; 1d10  ress........:.de
	defb 066h,062h,009h,069h,06dh,064h,00dh,00ah,03bh,009h,009h,009h,009h,009h,03ah,009h	; 1d20  fb.imd........:.
	defb 064h,065h,066h,077h,009h,06eh,065h,078h,074h,020h,061h,064h,072h,065h,073h,073h	; 1d30  defw.next adress
	defb 00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1d40  ...-------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1d50  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1d60  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1d70  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh	; 1d80  ---------------.
	defb 00ah,03bh,009h,069h,066h,009h,028h,077h,06fh,072h,06bh,029h,020h,03dh,020h,069h	; 1d90  ...if.(work) = i
	defb 06dh,064h,074h,00dh,00ah,03bh,009h,009h,074h,068h,065h,06eh,009h,009h,067h,06fh	; 1da0  mdt.....then..go
	defb 074h,06fh,009h,06eh,065h,078h,074h,009h,061h,064h,072h,065h,073h,073h,00dh,00ah	; 1db0  to.next.adress..
	defb 03bh,009h,009h,065h,06ch,073h,065h,009h,009h,073h,06bh,069h,070h,00dh,00ah,03bh	; 1dc0  ...else..skip...
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1dd0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1de0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1df0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1e00  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,024h,049h	; 1e10  ------------..$I
	defb 046h,057h,049h,03ah,009h,009h,04dh,041h,043h,052h,04fh,009h,058h,030h,02ch,058h	; 1e20  FWI:..MACRO.X0,X
	defb 031h,02ch,058h,032h,00dh,00ah,009h,009h,044h,042h,009h,049h,046h,057h,049h,00dh	; 1e30  1,X2....DB.IFWI.
	defb 00ah,009h,009h,044h,057h,009h,058h,030h,00dh,00ah,009h,009h,044h,042h,009h,058h	; 1e40  ...DW.X0....DB.X
	defb 031h,00dh,00ah,009h,009h,044h,057h,009h,058h,032h,00dh,00ah,009h,009h,045h,04eh	; 1e50  1....DW.X2....EN
	defb 044h,04dh,00dh,00ah,00dh,00ah,00dh,00ah,03bh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 1e60  DM.......///////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 1e70  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 1e80  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 1e90  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 1ea0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,00dh,00ah,03bh,009h,06fh,06eh,05fh,06ah,06dh,070h,077h	; 1eb0  /////....on_jmpw
	defb 009h,020h,009h,063h,06fh,06dh,06dh,061h,06eh,064h,009h,009h,03ah,009h,064h,065h	; 1ec0  . .command..:.de
	defb 066h,062h,009h,06fh,06eh,05fh,06ah,06dh,070h,077h,00dh,00ah,03bh,009h,009h,009h	; 1ed0  fb.on_jmpw......
	defb 009h,009h,03ah,009h,064h,065h,066h,077h,009h,077h,06fh,072h,06bh,020h,061h,064h	; 1ee0  ..:.defw.work ad
	defb 072h,065h,073h,073h,00dh,00ah,03bh,009h,009h,009h,009h,009h,03ah,009h,064h,065h	; 1ef0  ress........:.de
	defb 066h,077h,009h,06dh,061h,063h,072h,06fh,020h,061h,064h,072h,065h,073h,073h,020h	; 1f00  fw.macro adress
	defb 074h,061h,062h,06ch,065h,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1f10  table...--------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1f20  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1f30  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1f40  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1f50  ----------------
	defb 02dh,02dh,02dh,02dh,00dh,00ah,03bh,009h,06fh,06eh,009h,028h,077h,06fh,072h,06bh	; 1f60  ----....on.(work
	defb 029h,009h,009h,067h,06fh,074h,06fh,009h,061h,064h,072h,065h,073h,073h,009h,074h	; 1f70  )..goto.adress.t
	defb 061h,062h,06ch,065h,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1f80  able...---------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1f90  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1fa0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1fb0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 1fc0  ----------------
	defb 02dh,02dh,02dh,00dh,00ah,024h,04fh,04eh,05fh,04ah,04dh,050h,057h,03ah,009h,04dh	; 1fd0  ---..$ON_JMPW:.M
	defb 041h,043h,052h,04fh,009h,058h,030h,02ch,058h,031h,00dh,00ah,009h,009h,044h,042h	; 1fe0  ACRO.X0,X1....DB
	defb 009h,04fh,04eh,05fh,04ah,04dh,050h,057h,00dh,00ah,009h,009h,044h,057h,009h,058h	; 1ff0  .ON_JMPW....DW.X
	defb 030h,00dh,00ah,009h,009h,044h,057h,009h,058h,031h,00dh,00ah,009h,009h,045h,04eh	; 2000  0....DW.X1....EN
	defb 044h,04dh,00dh,00ah,00dh,00ah,03bh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 2010  DM...../////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 2020  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 2030  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 2040  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 2050  ////////////////
	defb 02fh,02fh,02fh,00dh,00ah,03bh,009h,06fh,06eh,05fh,06ah,06dh,070h,063h,009h,020h	; 2060  ///....on_jmpc.
	defb 009h,063h,06fh,06dh,06dh,061h,06eh,064h,009h,009h,03ah,009h,064h,065h,066h,062h	; 2070  .command..:.defb
	defb 009h,06fh,06eh,05fh,06ah,06dh,070h,063h,00dh,00ah,03bh,009h,009h,009h,009h,009h	; 2080  .on_jmpc........
	defb 03ah,009h,064h,065h,066h,077h,009h,063h,061h,06ch,06ch,05fh,061h,064h,072h,065h	; 2090  :.defw.call_adre
	defb 073h,073h,00dh,00ah,03bh,009h,009h,009h,009h,009h,03ah,009h,064h,065h,066h,077h	; 20a0  ss........:.defw
	defb 009h,06dh,061h,063h,072h,06fh,020h,061h,064h,072h,065h,073h,073h,020h,074h,061h	; 20b0  .macro adress ta
	defb 062h,06ch,065h,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 20c0  ble...----------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 20d0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 20e0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 20f0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2100  ----------------
	defb 02dh,02dh,00dh,00ah,03bh,009h,06fh,06eh,009h,028h,063h,061h,06ch,06ch,020h,061h	; 2110  --....on.(call a
	defb 064h,072h,065h,073h,073h,029h,009h,067h,06fh,074h,06fh,009h,061h,064h,072h,065h	; 2120  dress).goto.adre
	defb 073h,073h,009h,074h,061h,062h,06ch,065h,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh	; 2130  ss.table...-----
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2140  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2150  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2160  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2170  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,024h,04fh,04eh,05fh,04ah,04dh,050h	; 2180  -------..$ON_JMP
	defb 043h,03ah,009h,04dh,041h,043h,052h,04fh,009h,058h,030h,02ch,058h,031h,00dh,00ah	; 2190  C:.MACRO.X0,X1..
	defb 009h,009h,044h,042h,009h,04fh,04eh,05fh,04ah,04dh,050h,043h,00dh,00ah,009h,009h	; 21a0  ..DB.ON_JMPC....
	defb 044h,057h,009h,058h,030h,00dh,00ah,009h,009h,044h,057h,009h,058h,031h,00dh,00ah	; 21b0  DW.X0....DW.X1..
	defb 009h,009h,045h,04eh,044h,04dh,00dh,00ah,00dh,00ah,03bh,02fh,02fh,02fh,02fh,02fh	; 21c0  ..ENDM...../////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 21d0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 21e0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 21f0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 2200  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,00dh,00ah,03bh,009h,06fh,06eh,05fh,063h,061h	; 2210  ///////....on_ca
	defb 06ch,077h,009h,020h,009h,063h,06fh,06dh,06dh,061h,06eh,064h,009h,009h,03ah,009h	; 2220  lw. .command..:.
	defb 064h,065h,066h,062h,009h,06fh,06eh,05fh,063h,061h,06ch,077h,00dh,00ah,03bh,009h	; 2230  defb.on_calw....
	defb 009h,009h,009h,009h,03ah,009h,064h,065h,066h,077h,009h,077h,06fh,072h,06bh,020h	; 2240  ....:.defw.work
	defb 061h,064h,072h,065h,073h,073h,00dh,00ah,03bh,009h,009h,009h,009h,009h,03ah,009h	; 2250  adress........:.
	defb 064h,065h,066h,077h,009h,06dh,061h,063h,072h,06fh,020h,061h,064h,072h,065h,073h	; 2260  defw.macro adres
	defb 073h,020h,074h,061h,062h,06ch,065h,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh	; 2270  s table...------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2280  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2290  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 22a0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 22b0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,03bh,009h,06fh,06eh,009h,028h,077h,06fh	; 22c0  ------....on.(wo
	defb 072h,06bh,029h,009h,009h,067h,06fh,073h,075h,062h,009h,061h,064h,072h,065h,073h	; 22d0  rk)..gosub.adres
	defb 073h,009h,074h,061h,062h,06ch,065h,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh	; 22e0  s.table...------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 22f0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2300  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2310  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2320  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,024h,04fh,04eh,05fh,043h,041h,04ch,057h	; 2330  ------..$ON_CALW
	defb 03ah,009h,04dh,041h,043h,052h,04fh,009h,058h,030h,02ch,058h,031h,00dh,00ah,009h	; 2340  :.MACRO.X0,X1...
	defb 009h,044h,042h,009h,04fh,04eh,05fh,043h,041h,04ch,057h,00dh,00ah,009h,009h,044h	; 2350  .DB.ON_CALW....D
	defb 057h,009h,058h,030h,00dh,00ah,009h,009h,044h,057h,009h,058h,031h,00dh,00ah,009h	; 2360  W.X0....DW.X1...
	defb 009h,045h,04eh,044h,04dh,00dh,00ah,00dh,00ah,03bh,02fh,02fh,02fh,02fh,02fh,02fh	; 2370  .ENDM.....//////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 2380  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 2390  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 23a0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 23b0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,00dh,00ah,03bh,009h,06fh,06eh,05fh,063h,061h,06ch	; 23c0  //////....on_cal
	defb 063h,009h,020h,009h,063h,06fh,06dh,06dh,061h,06eh,064h,009h,009h,03ah,009h,064h	; 23d0  c. .command..:.d
	defb 065h,066h,062h,009h,06fh,06eh,05fh,063h,061h,06ch,063h,00dh,00ah,03bh,009h,009h	; 23e0  efb.on_calc.....
	defb 009h,009h,009h,03ah,009h,064h,065h,066h,077h,009h,063h,061h,06ch,06ch,05fh,061h	; 23f0  ...:.defw.call_a
	defb 064h,072h,065h,073h,073h,00dh,00ah,03bh,009h,009h,009h,009h,009h,03ah,009h,064h	; 2400  dress........:.d
	defb 065h,066h,077h,009h,06dh,061h,063h,072h,06fh,020h,061h,064h,072h,065h,073h,073h	; 2410  efw.macro adress
	defb 020h,074h,061h,062h,06ch,065h,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2420   table...-------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2430  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2440  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2450  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2460  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,00dh,00ah,03bh,009h,06fh,06eh,009h,028h,063h,061h,06ch	; 2470  -----....on.(cal
	defb 06ch,020h,061h,064h,072h,065h,073h,073h,029h,009h,067h,06fh,073h,075h,062h,009h	; 2480  l adress).gosub.
	defb 061h,064h,072h,065h,073h,073h,009h,074h,061h,062h,06ch,065h,00dh,00ah,03bh,02dh	; 2490  adress.table...-
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 24a0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 24b0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 24c0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 24d0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,024h,04fh,04eh	; 24e0  -----------..$ON
	defb 05fh,043h,041h,04ch,043h,03ah,009h,04dh,041h,043h,052h,04fh,009h,058h,030h,02ch	; 24f0  _CALC:.MACRO.X0,
	defb 058h,031h,00dh,00ah,009h,009h,044h,042h,009h,04fh,04eh,05fh,043h,041h,04ch,043h	; 2500  X1....DB.ON_CALC
	defb 00dh,00ah,009h,009h,044h,057h,009h,058h,030h,00dh,00ah,009h,009h,044h,057h,009h	; 2510  ....DW.X0....DW.
	defb 058h,031h,00dh,00ah,009h,009h,045h,04eh,044h,04dh,00dh,00ah,00dh,00ah,03bh,02fh	; 2520  X1....ENDM...../
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 2530  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 2540  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 2550  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 2560  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,00dh,00ah,03bh,009h,06ch	; 2570  ///////////....l
	defb 064h,077h,063h,009h,020h,009h,063h,06fh,06dh,06dh,061h,06eh,064h,009h,009h,03ah	; 2580  dwc. .command..:
	defb 009h,064h,065h,066h,062h,009h,06ch,064h,077h,063h,00dh,00ah,03bh,009h,009h,009h	; 2590  .defb.ldwc......
	defb 009h,009h,03ah,009h,064h,065h,066h,077h,009h,077h,06fh,072h,06bh,020h,061h,064h	; 25a0  ..:.defw.work ad
	defb 072h,065h,073h,073h,00dh,00ah,03bh,009h,009h,009h,009h,009h,03ah,009h,064h,065h	; 25b0  ress........:.de
	defb 066h,077h,009h,063h,061h,06ch,06ch,05fh,061h,064h,072h,065h,073h,073h,00dh,00ah	; 25c0  fw.call_adress..
	defb 03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 25d0  .---------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 25e0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 25f0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2600  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,03bh	; 2610  -------------...
	defb 009h,06ch,064h,009h,028h,077h,06fh,072h,06bh,020h,061h,064h,072h,065h,073h,073h	; 2620  .ld.(work adress
	defb 029h,020h,03dh,03dh,020h,028h,063h,061h,06ch,06ch,020h,061h,064h,072h,065h,073h	; 2630  ) == (call adres
	defb 073h,029h,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2640  s)...-----------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2650  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2660  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2670  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2680  ----------------
	defb 02dh,00dh,00ah,024h,04ch,044h,057h,043h,03ah,009h,009h,04dh,041h,043h,052h,04fh	; 2690  -..$LDWC:..MACRO
	defb 009h,058h,030h,02ch,058h,031h,00dh,00ah,009h,009h,044h,042h,009h,04ch,044h,057h	; 26a0  .X0,X1....DB.LDW
	defb 043h,00dh,00ah,009h,009h,044h,057h,009h,058h,030h,00dh,00ah,009h,009h,044h,057h	; 26b0  C....DW.X0....DW
	defb 009h,058h,031h,00dh,00ah,009h,009h,045h,04eh,044h,04dh,00dh,00ah,00dh,00ah,03bh	; 26c0  .X1....ENDM.....
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 26d0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 26e0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 26f0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 2700  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,00dh,00ah,03bh,009h	; 2710  ////////////....
	defb 06ch,064h,077h,077h,009h,020h,009h,063h,06fh,06dh,06dh,061h,06eh,064h,009h,009h	; 2720  ldww. .command..
	defb 03ah,009h,064h,065h,066h,062h,009h,06ch,064h,077h,077h,00dh,00ah,03bh,009h,009h	; 2730  :.defb.ldww.....
	defb 009h,009h,009h,03ah,009h,064h,065h,066h,077h,009h,077h,06fh,072h,06bh,020h,061h	; 2740  ...:.defw.work a
	defb 064h,072h,065h,073h,073h,030h,00dh,00ah,03bh,009h,009h,009h,009h,009h,03ah,009h	; 2750  dress0........:.
	defb 064h,065h,066h,077h,009h,077h,06fh,072h,06bh,05fh,061h,064h,072h,065h,073h,073h	; 2760  defw.work_adress
	defb 031h,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2770  1...------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2780  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2790  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 27a0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 27b0  ----------------
	defb 00dh,00ah,03bh,009h,06ch,064h,009h,028h,077h,06fh,072h,06bh,020h,061h,064h,072h	; 27c0  ....ld.(work adr
	defb 065h,073h,073h,020h,030h,029h,020h,03dh,03dh,020h,028h,077h,06fh,072h,06bh,020h	; 27d0  ess 0) == (work
	defb 061h,064h,072h,065h,073h,073h,020h,031h,029h,00dh,00ah,03bh,02dh,02dh,02dh,02dh	; 27e0  adress 1)...----
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 27f0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2800  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2810  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2820  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,024h,04ch,044h,057h,057h,03ah	; 2830  --------..$LDWW:
	defb 009h,009h,04dh,041h,043h,052h,04fh,009h,058h,030h,02ch,058h,031h,00dh,00ah,009h	; 2840  ..MACRO.X0,X1...
	defb 009h,044h,042h,009h,04ch,044h,057h,057h,00dh,00ah,009h,009h,044h,057h,009h,058h	; 2850  .DB.LDWW....DW.X
	defb 030h,00dh,00ah,009h,009h,044h,057h,009h,058h,031h,00dh,00ah,009h,009h,045h,04eh	; 2860  0....DW.X1....EN
	defb 044h,04dh,00dh,00ah,00dh,00ah,03bh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 2870  DM...../////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 2880  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 2890  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 28a0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 28b0  ////////////////
	defb 02fh,02fh,02fh,00dh,00ah,03bh,009h,06ch,064h,077h,069h,009h,020h,009h,063h,06fh	; 28c0  ///....ldwi. .co
	defb 06dh,06dh,061h,06eh,064h,009h,009h,03ah,009h,064h,065h,066h,062h,009h,06ch,064h	; 28d0  mmand..:.defb.ld
	defb 077h,069h,00dh,00ah,03bh,009h,009h,009h,009h,009h,03ah,009h,064h,065h,066h,077h	; 28e0  wi........:.defw
	defb 009h,077h,06fh,072h,06bh,020h,061h,064h,072h,065h,073h,073h,00dh,00ah,03bh,009h	; 28f0  .work adress....
	defb 009h,009h,009h,009h,03ah,009h,064h,065h,066h,062h,009h,069h,06dh,064h,074h,00dh	; 2900  ....:.defb.imdt.
	defb 00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2910  ..--------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2920  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2930  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2940  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah	; 2950  --------------..
	defb 03bh,009h,06ch,064h,009h,028h,077h,06fh,072h,06bh,020h,061h,064h,072h,065h,073h	; 2960  ..ld.(work adres
	defb 073h,029h,020h,03dh,03dh,020h,069h,06dh,064h,074h,00dh,00ah,03bh,02dh,02dh,02dh	; 2970  s) == imdt...---
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2980  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2990  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 29a0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 29b0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,024h,04ch,044h,057h,049h	; 29c0  ---------..$LDWI
	defb 03ah,009h,009h,04dh,041h,043h,052h,04fh,009h,058h,030h,02ch,058h,031h,00dh,00ah	; 29d0  :..MACRO.X0,X1..
	defb 009h,009h,044h,042h,009h,04ch,044h,057h,049h,00dh,00ah,009h,009h,044h,057h,009h	; 29e0  ..DB.LDWI....DW.
	defb 058h,030h,00dh,00ah,009h,009h,044h,042h,009h,058h,031h,00dh,00ah,009h,009h,045h	; 29f0  X0....DB.X1....E
	defb 04eh,044h,04dh,00dh,00ah,00dh,00ah,03bh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 2a00  NDM.....////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 2a10  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 2a20  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 2a30  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 2a40  ////////////////
	defb 02fh,02fh,02fh,02fh,00dh,00ah,03bh,009h,009h,083h,058h,083h,065h,081h,05bh,083h	; 2a50  ////......X.e.[.
	defb 05eh,083h,058h,081h,040h,082h,0f0h,081h,040h,095h,0cfh,08dh,058h,082h,0b7h,082h	; 2a60  ^.X.@...@...X...
	defb 0e9h,081h,042h,081h,040h,081h,040h,082h,061h,082h,066h,081h,040h,081h,040h,081h	; 2a70  ..B.@.@.a.f.@.@.
	defb 07ch,081h,084h,081h,040h,082h,072h,082h,06fh,082h,071h,00dh,00ah,03bh,02dh,02dh	; 2a80  |...@.r.o.q...--
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2a90  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2aa0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2ab0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2ac0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,03bh,009h,042h,047h	; 2ad0  ----------....BG
	defb 020h,074h,06fh,020h,053h,050h,052h,009h,009h,009h,009h,03bh,009h,064h,065h,066h	; 2ae0   to SPR......def
	defb 062h,009h,062h,067h,032h,073h,070h,072h,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh	; 2af0  b.bg2spr...-----
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2b00  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2b10  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2b20  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2b30  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,024h,042h,047h,032h,053h,050h,052h	; 2b40  -------..$BG2SPR
	defb 03ah,009h,04dh,041h,043h,052h,04fh,00dh,00ah,009h,009h,044h,042h,009h,042h,047h	; 2b50  :.MACRO....DB.BG
	defb 032h,053h,050h,052h,00dh,00ah,009h,009h,045h,04eh,044h,04dh,00dh,00ah,00dh,00ah	; 2b60  2SPR....ENDM....
	defb 03bh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 2b70  .///////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 2b80  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 2b90  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 2ba0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,00dh,00ah,03bh	; 2bb0  /////////////...
	defb 009h,009h,083h,058h,083h,065h,081h,05bh,083h,05eh,083h,058h,081h,040h,082h,0f0h	; 2bc0  ...X.e.[.^.X.@..
	defb 081h,040h,095h,0cfh,08dh,058h,082h,0b7h,082h,0e9h,081h,042h,081h,040h,081h,040h	; 2bd0  .@...X.....B.@.@
	defb 082h,072h,082h,06fh,082h,071h,081h,040h,081h,07ch,081h,084h,081h,040h,082h,061h	; 2be0  .r.o.q.@.|...@.a
	defb 082h,066h,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2bf0  .f...-----------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2c00  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2c10  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2c20  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2c30  ----------------
	defb 02dh,00dh,00ah,03bh,009h,053h,050h,052h,020h,074h,06fh,020h,042h,047h,009h,009h	; 2c40  -....SPR to BG..
	defb 009h,009h,03bh,009h,064h,065h,066h,062h,009h,073h,070h,072h,032h,062h,067h,00dh	; 2c50  ....defb.spr2bg.
	defb 00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2c60  ..--------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2c70  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2c80  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2c90  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah	; 2ca0  --------------..
	defb 024h,053h,050h,052h,032h,042h,047h,03ah,009h,04dh,041h,043h,052h,04fh,00dh,00ah	; 2cb0  $SPR2BG:.MACRO..
	defb 009h,009h,044h,042h,009h,053h,050h,052h,032h,042h,047h,00dh,00ah,009h,009h,045h	; 2cc0  ..DB.SPR2BG....E
	defb 04eh,044h,04dh,00dh,00ah,00dh,00ah,03bh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 2cd0  NDM.....////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 2ce0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 2cf0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 2d00  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 2d10  ////////////////
	defb 02fh,02fh,02fh,02fh,00dh,00ah,03bh,009h,009h,083h,058h,083h,076h,083h,089h,083h	; 2d20  ////......X.v...
	defb 043h,083h,067h,082h,0cch,081h,040h,093h,06fh,098h,05eh,082h,0f0h,081h,040h,096h	; 2d30  C.g...@.o.^...@.
	defb 095h,08fh,0c1h,082h,0b7h,082h,0e9h,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh	; 2d40  ..........------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2d50  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2d60  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2d70  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2d80  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,03bh,009h,044h,045h,04ch,05fh,053h,050h	; 2d90  ------....DEL_SP
	defb 052h,009h,009h,009h,009h,03bh,009h,064h,065h,066h,062h,009h,064h,065h,06ch,05fh	; 2da0  R......defb.del_
	defb 073h,070h,072h,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2db0  spr...----------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2dc0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2dd0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2de0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2df0  ----------------
	defb 02dh,02dh,00dh,00ah,024h,044h,04ch,05fh,053h,050h,052h,03ah,009h,04dh,041h,043h	; 2e00  --..$DL_SPR:.MAC
	defb 052h,04fh,00dh,00ah,009h,009h,044h,042h,009h,044h,04ch,05fh,053h,050h,052h,00dh	; 2e10  RO....DB.DL_SPR.
	defb 00ah,009h,009h,045h,04eh,044h,04dh,00dh,00ah,00dh,00ah,024h,053h,054h,05fh,053h	; 2e20  ...ENDM....$ST_S
	defb 050h,052h,03ah,009h,04dh,041h,043h,052h,04fh,00dh,00ah,009h,009h,044h,042h,009h	; 2e30  PR:.MACRO....DB.
	defb 053h,054h,05fh,053h,050h,052h,00dh,00ah,009h,009h,045h,04eh,044h,04dh,00dh,00ah	; 2e40  ST_SPR....ENDM..
	defb 00dh,00ah,03bh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 2e50  .../////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 2e60  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 2e70  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 2e80  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,00dh	; 2e90  ///////////////.
	defb 00ah,03bh,009h,009h,083h,057h,083h,046h,083h,06ch,083h,08ch,081h,05bh,083h,05eh	; 2ea0  .....W.F.l...[.^
	defb 081h,05bh,082h,0f0h,081h,040h,081h,040h,08fh,091h,082h,0abh,08ah,0b7h,082h,0a6h	; 2eb0  .[...@.@........
	defb 082h,0e9h,081h,042h,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2ec0  ...B...---------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2ed0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2ee0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2ef0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2f00  ----------------
	defb 02dh,02dh,02dh,00dh,00ah,03bh,009h,043h,047h,054h,052h,053h,046h,009h,009h,009h	; 2f10  ---....CGTRSF...
	defb 009h,03ah,009h,064h,065h,066h,062h,009h,063h,067h,074h,072h,073h,066h,00dh,00ah	; 2f20  .:.defb.cgtrsf..
	defb 03bh,009h,009h,009h,009h,009h,03ah,009h,064h,065h,066h,062h,009h,066h,069h,06ch	; 2f30  ......:.defb.fil
	defb 065h,020h,076h,065h,063h,074h,06fh,072h,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh	; 2f40  e vector...-----
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2f50  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2f60  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2f70  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 2f80  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,03bh,092h,08dh,081h,046h,009h,083h	; 2f90  -------......F..
	defb 058h,083h,04eh,083h,08dh,081h,05bh,083h,08bh,081h,040h,083h,058h,083h,067h,083h	; 2fa0  X.N...[...@.X.g.
	defb 062h,083h,076h,08ch,0e3h,082h,0c9h,081h,041h,08eh,067h,097h,070h,082h,0b5h,082h	; 2fb0  b.v.....A.g.p...
	defb 0c4h,082h,0adh,082h,0beh,082h,0b3h,082h,0a2h,081h,042h,00dh,00ah,024h,043h,047h	; 2fc0  ..........B..$CG
	defb 054h,052h,053h,046h,03ah,009h,04dh,041h,043h,052h,04fh,009h,058h,030h,00dh,00ah	; 2fd0  TRSF:.MACRO.X0..
	defb 009h,009h,044h,042h,009h,043h,047h,054h,052h,053h,046h,00dh,00ah,009h,009h,044h	; 2fe0  ..DB.CGTRSF....D
	defb 042h,009h,058h,030h,00dh,00ah,009h,009h,045h,04eh,044h,04dh,00dh,00ah,00dh,00ah	; 2ff0  B.X0....ENDM....
	defb 03bh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 3000  .///////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 3010  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 3020  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 3030  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,00dh,00ah,03bh	; 3040  /////////////...
	defb 009h,009h,083h,057h,083h,046h,083h,06ch,083h,08ch,081h,05bh,083h,05eh,081h,05bh	; 3050  ...W.F.l...[.^.[
	defb 082h,0f0h,081h,040h,081h,040h,08fh,091h,082h,0abh,08ah,0b7h,082h,0a6h,082h,0e9h	; 3060  ...@.@..........
	defb 081h,042h,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3070  .B...-----------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3080  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3090  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 30a0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 30b0  ----------------
	defb 02dh,00dh,00ah,03bh,009h,043h,047h,054h,052h,053h,046h,056h,009h,009h,009h,009h	; 30c0  -....CGTRSFV....
	defb 03ah,009h,064h,065h,066h,062h,009h,063h,067h,074h,072h,073h,066h,076h,00dh,00ah	; 30d0  :.defb.cgtrsfv..
	defb 03bh,009h,009h,009h,009h,009h,03ah,009h,064h,065h,066h,062h,009h,076h,072h,061h	; 30e0  ......:.defb.vra
	defb 06dh,020h,062h,061h,06eh,06bh,00dh,00ah,03bh,009h,009h,009h,009h,009h,03ah,009h	; 30f0  m bank........:.
	defb 064h,065h,066h,077h,009h,076h,072h,061h,06dh,020h,061h,064h,072h,065h,073h,073h	; 3100  defw.vram adress
	defb 00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3110  ...-------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3120  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3130  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3140  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh	; 3150  ---------------.
	defb 00ah,03bh,092h,08dh,081h,046h,009h,083h,058h,083h,04eh,083h,08dh,081h,05bh,083h	; 3160  .....F..X.N...[.
	defb 08bh,081h,040h,083h,058h,083h,067h,083h,062h,083h,076h,08ch,0e3h,082h,0c9h,081h	; 3170  ..@.X.g.b.v.....
	defb 041h,08eh,067h,097h,070h,082h,0b5h,082h,0c4h,082h,0adh,082h,0beh,082h,0b3h,082h	; 3180  A.g.p...........
	defb 0a2h,081h,042h,00dh,00ah,024h,043h,047h,054h,052h,053h,046h,056h,03ah,009h,04dh	; 3190  ..B..$CGTRSFV:.M
	defb 041h,043h,052h,04fh,009h,058h,030h,02ch,058h,031h,00dh,00ah,009h,009h,044h,042h	; 31a0  ACRO.X0,X1....DB
	defb 009h,043h,047h,054h,052h,053h,046h,056h,00dh,00ah,009h,009h,044h,042h,009h,058h	; 31b0  .CGTRSFV....DB.X
	defb 030h,00dh,00ah,009h,009h,044h,057h,009h,058h,031h,00dh,00ah,009h,009h,045h,04eh	; 31c0  0....DW.X1....EN
	defb 044h,04dh,00dh,00ah,00dh,00ah,03bh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 31d0  DM...../////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 31e0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 31f0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 3200  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 3210  ////////////////
	defb 02fh,02fh,02fh,00dh,00ah,03bh,009h,009h,082h,050h,081h,040h,083h,04ch,083h,083h	; 3220  ///......P.@.L..
	defb 083h,089h,081h,040h,083h,057h,083h,046h,083h,06ch,083h,08ch,081h,05bh,083h,05eh	; 3230  ...@.W.F.l...[.^
	defb 081h,05bh,082h,0f0h,081h,040h,081h,040h,08fh,091h,082h,0abh,08ah,0b7h,082h,0a6h	; 3240  .[...@.@........
	defb 082h,0e9h,081h,042h,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3250  ...B...---------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3260  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3270  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3280  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3290  ----------------
	defb 02dh,02dh,02dh,00dh,00ah,03bh,009h,050h,055h,054h,05fh,043h,047h,045h,04eh,009h	; 32a0  ---....PUT_CGEN.
	defb 009h,009h,03ah,009h,064h,065h,066h,062h,009h,070h,075h,074h,05fh,063h,067h,065h	; 32b0  ..:.defb.put_cge
	defb 06eh,00dh,00ah,03bh,009h,009h,009h,009h,009h,03ah,009h,064h,065h,066h,062h,009h	; 32c0  n........:.defb.
	defb 06eh,020h,020h,028h,068h,075h,063h,06bh,020h,06eh,075h,06dh,062h,065h,072h,020h	; 32d0  n  (huck number
	defb 05bh,030h,07eh,037h,05dh,029h,00dh,00ah,03bh,009h,009h,009h,009h,009h,03ah,009h	; 32e0  [0~7])........:.
	defb 064h,065h,066h,062h,009h,06eh,020h,020h,028h,043h,068h,061h,06eh,067h,065h,020h	; 32f0  defb.n  (Change
	defb 031h,020h,02fh,020h,06eh,02fh,036h,030h,029h,00dh,00ah,03bh,009h,009h,009h,009h	; 3300  1 / n/60).......
	defb 009h,03ah,009h,064h,065h,066h,062h,009h,06eh,020h,020h,028h,043h,068h,061h,06eh	; 3310  .:.defb.n  (Chan
	defb 067h,065h,020h,063h,068h,061h,072h,020h,06ch,065h,06eh,067h,074h,068h,029h,00dh	; 3320  ge char length).
	defb 00ah,03bh,009h,009h,009h,009h,009h,03ah,009h,064h,065h,066h,062h,009h,06eh,020h	; 3330  .......:.defb.n
	defb 020h,028h,064h,069h,073h,074h,069h,06eh,061h,074h,069h,06fh,06eh,020h,063h,068h	; 3340   (distination ch
	defb 072h,020h,06eh,075h,06dh,029h,00dh,00ah,03bh,009h,009h,009h,009h,009h,03ah,009h	; 3350  r num)........:.
	defb 064h,065h,066h,057h,009h,043h,068h,061h,06eh,067h,065h,020h,063h,068h,072h,020h	; 3360  defW.Change chr
	defb 06eh,075h,06dh,062h,065h,072h,020h,074h,061h,062h,06ch,065h,00dh,00ah,03bh,02dh	; 3370  number table...-
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3380  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3390  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 33a0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 33b0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,024h,050h,055h	; 33c0  -----------..$PU
	defb 054h,05fh,043h,047h,045h,04eh,03ah,009h,04dh,041h,043h,052h,04fh,009h,058h,030h	; 33d0  T_CGEN:.MACRO.X0
	defb 02ch,058h,031h,02ch,058h,032h,02ch,058h,033h,02ch,058h,034h,00dh,00ah,009h,009h	; 33e0  ,X1,X2,X3,X4....
	defb 044h,042h,009h,050h,055h,054h,05fh,043h,047h,045h,04eh,00dh,00ah,009h,009h,044h	; 33f0  DB.PUT_CGEN....D
	defb 042h,009h,058h,030h,00dh,00ah,009h,009h,044h,042h,009h,058h,031h,00dh,00ah,009h	; 3400  B.X0....DB.X1...
	defb 009h,044h,042h,009h,058h,032h,00dh,00ah,009h,009h,044h,042h,009h,058h,033h,00dh	; 3410  .DB.X2....DB.X3.
	defb 00ah,009h,009h,044h,057h,009h,058h,034h,00dh,00ah,009h,009h,045h,04eh,044h,04dh	; 3420  ...DW.X4....ENDM
	defb 00dh,00ah,00dh,00ah,03bh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 3430  .....///////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 3440  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 3450  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 3460  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 3470  ////////////////
	defb 02fh,00dh,00ah,03bh,009h,009h,082h,050h,081h,040h,083h,04ch,083h,083h,083h,089h	; 3480  /......P.@.L....
	defb 081h,040h,083h,057h,083h,046h,083h,06ch,083h,08ch,081h,05bh,083h,05eh,081h,05bh	; 3490  .@.W.F.l...[.^.[
	defb 082h,0f0h,081h,040h,081h,040h,08fh,091h,082h,0abh,08ah,0b7h,082h,0a6h,082h,0e9h	; 34a0  ...@.@..........
	defb 081h,042h,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 34b0  .B...-----------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 34c0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 34d0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 34e0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 34f0  ----------------
	defb 02dh,00dh,00ah,03bh,009h,04fh,046h,046h,05fh,043h,047h,045h,04eh,009h,009h,009h	; 3500  -....OFF_CGEN...
	defb 03ah,009h,064h,065h,066h,062h,009h,06fh,066h,066h,05fh,063h,067h,065h,06eh,00dh	; 3510  :.defb.off_cgen.
	defb 00ah,03bh,009h,009h,009h,009h,009h,03ah,009h,064h,065h,066h,062h,009h,068h,075h	; 3520  .......:.defb.hu
	defb 063h,06bh,020h,06eh,075h,06dh,062h,065h,072h,00dh,00ah,03bh,02dh,02dh,02dh,02dh	; 3530  ck number...----
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3540  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3550  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3560  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3570  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,024h,04fh,046h,046h,05fh,043h	; 3580  --------..$OFF_C
	defb 047h,045h,04eh,03ah,009h,04dh,041h,043h,052h,04fh,009h,058h,030h,00dh,00ah,009h	; 3590  GEN:.MACRO.X0...
	defb 009h,044h,042h,009h,04fh,046h,046h,05fh,043h,047h,045h,04eh,00dh,00ah,009h,009h	; 35a0  .DB.OFF_CGEN....
	defb 044h,042h,009h,058h,030h,00dh,00ah,009h,009h,045h,04eh,044h,04dh,00dh,00ah,00dh	; 35b0  DB.X0....ENDM...
	defb 00ah,03bh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 35c0  ..//////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 35d0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 35e0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 35f0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,00dh,00ah	; 3600  //////////////..
	defb 03bh,009h,009h,083h,04ch,083h,083h,083h,089h,081h,040h,083h,074h,083h,048h,081h	; 3610  ....L.....@.t.H.
	defb 05bh,083h,080h,081h,040h,083h,041h,083h,068h,083h,08ch,083h,058h,081h,040h,082h	; 3620  [...@.A.h...X.@.
	defb 0f0h,081h,040h,083h,060h,083h,046h,083h,093h,083h,057h,00dh,00ah,03bh,02dh,02dh	; 3630  ..@.`.F...W...--
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3640  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3650  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3660  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3670  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,00dh,00ah,03bh,009h	; 3680  ----------......
	defb 043h,04eh,047h,05fh,043h,048h,052h,009h,009h,009h,009h,03bh,009h,064h,065h,066h	; 3690  CNG_CHR......def
	defb 062h,009h,063h,06eh,067h,05fh,063h,068h,072h,00dh,00ah,03bh,009h,009h,009h,009h	; 36a0  b.cng_chr.......
	defb 009h,03bh,009h,064h,065h,066h,077h,009h,061h,064h,072h,065h,073h,073h,00dh,00ah	; 36b0  ...defw.adress..
	defb 03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 36c0  .---------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 36d0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 36e0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 36f0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,024h	; 3700  -------------..$
	defb 043h,04eh,047h,05fh,043h,048h,052h,03ah,009h,04dh,041h,043h,052h,04fh,009h,058h	; 3710  CNG_CHR:.MACRO.X
	defb 030h,00dh,00ah,009h,009h,044h,042h,009h,043h,04eh,047h,05fh,043h,048h,052h,00dh	; 3720  0....DB.CNG_CHR.
	defb 00ah,009h,009h,044h,057h,009h,058h,030h,00dh,00ah,009h,009h,045h,04eh,044h,04dh	; 3730  ...DW.X0....ENDM
	defb 00dh,00ah,00dh,00ah,03bh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 3740  .....///////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 3750  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 3760  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 3770  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 3780  ////////////////
	defb 02fh,00dh,00ah,03bh,009h,083h,058h,083h,076h,083h,089h,083h,043h,083h,067h,083h	; 3790  /.....X.v...C.g.
	defb 04ch,083h,083h,083h,089h,081h,040h,083h,074h,083h,048h,081h,05bh,083h,080h,081h	; 37a0  L.....@.t.H.[...
	defb 040h,083h,041h,083h,068h,083h,08ch,083h,058h,081h,040h,082h,0f0h,081h,040h,083h	; 37b0  @.A.h...X.@...@.
	defb 060h,083h,046h,083h,093h,083h,057h,081h,040h,081h,069h,083h,04ah,083h,089h,081h	; 37c0  `.F...W.@.i.J...
	defb 05bh,093h,05dh,091h,097h,082h,0c8h,082h,0b5h,081h,06ah,00dh,00ah,03bh,02dh,02dh	; 37d0  [.].......j...--
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 37e0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 37f0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3800  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3810  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,00dh,00ah,03bh,009h	; 3820  ----------......
	defb 043h,04eh,047h,05fh,043h,048h,052h,032h,009h,009h,009h,03bh,009h,064h,065h,066h	; 3830  CNG_CHR2.....def
	defb 062h,009h,063h,06eh,067h,05fh,063h,068h,072h,032h,00dh,00ah,03bh,009h,009h,009h	; 3840  b.cng_chr2......
	defb 009h,009h,03bh,009h,064h,065h,066h,077h,009h,061h,064h,072h,065h,073h,073h,00dh	; 3850  ....defw.adress.
	defb 00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3860  ..--------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3870  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3880  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3890  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah	; 38a0  --------------..
	defb 024h,043h,04eh,047h,05fh,043h,048h,052h,032h,03ah,009h,04dh,041h,043h,052h,04fh	; 38b0  $CNG_CHR2:.MACRO
	defb 009h,058h,030h,00dh,00ah,009h,009h,044h,042h,009h,043h,04eh,047h,05fh,043h,048h	; 38c0  .X0....DB.CNG_CH
	defb 052h,032h,00dh,00ah,009h,009h,044h,057h,009h,058h,030h,00dh,00ah,009h,009h,045h	; 38d0  R2....DW.X0....E
	defb 04eh,044h,04dh,00dh,00ah,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 38e0  NDM.....--------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 38f0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3900  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3910  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3920  ----------------
	defb 02dh,02dh,02dh,02dh,00dh,00ah,03bh,009h,04ch,06fh,061h,064h,020h,062h,079h,074h	; 3930  ----....Load byt
	defb 065h,009h,063h,06fh,06dh,06dh,061h,06eh,064h,009h,009h,009h,03ah,009h,064h,065h	; 3940  e.command...:.de
	defb 066h,062h,009h,06ch,064h,00dh,00ah,03bh,009h,020h,020h,020h,020h,020h,020h,020h	; 3950  fb.ld....
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,009h,009h,009h,03ah,009h,064h	; 3960            ...:.d
	defb 065h,066h,077h,009h,061h,064h,072h,00dh,00ah,03bh,009h,020h,020h,020h,020h,020h	; 3970  efw.adr....
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,009h,009h,009h,03ah	; 3980              ...:
	defb 009h,064h,065h,066h,062h,009h,06eh,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh	; 3990  .defb.n...------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 39a0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 39b0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 39c0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 39d0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,024h,04ch,044h,042h,03ah,009h,009h,04dh	; 39e0  ------..$LDB:..M
	defb 041h,043h,052h,04fh,009h,058h,030h,02ch,058h,031h,00dh,00ah,009h,009h,044h,057h	; 39f0  ACRO.X0,X1....DW
	defb 009h,058h,030h,00dh,00ah,009h,009h,044h,042h,009h,058h,031h,00dh,00ah,009h,009h	; 3a00  .X0....DB.X1....
	defb 045h,04eh,044h,04dh,00dh,00ah,00dh,00ah,03bh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 3a10  ENDM.....///////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 3a20  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 3a30  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 3a40  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 3a50  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,00dh,00ah,03bh,009h,053h,06fh,075h,06eh	; 3a60  ////////....Soun
	defb 064h,009h,063h,06fh,06dh,06dh,061h,06eh,064h,009h,009h,009h,03ah,009h,064h,065h	; 3a70  d.command...:.de
	defb 066h,062h,009h,00dh,00ah,03bh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 3a80  fb....//////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 3a90  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 3aa0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 3ab0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 3ac0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3ad0  /////...--------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3ae0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3af0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3b00  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3b10  ----------------
	defb 02dh,02dh,02dh,02dh,00dh,00ah,03bh,009h,053h,06fh,075h,06eh,064h,009h,065h,066h	; 3b20  ----....Sound.ef
	defb 066h,065h,063h,074h,009h,063h,06fh,06dh,06dh,061h,06eh,064h,009h,009h,009h,03ah	; 3b30  fect.command...:
	defb 009h,064h,065h,066h,062h,009h,073h,065h,02ch,076h,065h,063h,074h,06fh,072h,00dh	; 3b40  .defb.se,vector.
	defb 00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3b50  ..--------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3b60  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3b70  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3b80  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah	; 3b90  --------------..
	defb 024h,053h,045h,03ah,009h,009h,04dh,041h,043h,052h,04fh,009h,058h,030h,00dh,00ah	; 3ba0  $SE:..MACRO.X0..
	defb 009h,009h,044h,042h,009h,053h,045h,00dh,00ah,009h,009h,044h,042h,009h,058h,030h	; 3bb0  ..DB.SE....DB.X0
	defb 00dh,00ah,009h,009h,045h,04eh,044h,04dh,00dh,00ah,00dh,00ah,03bh,02dh,02dh,02dh	; 3bc0  ....ENDM.....---
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3bd0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3be0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3bf0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3c00  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,03bh,009h,042h,067h,06dh	; 3c10  ---------....Bgm
	defb 020h,053h,074h,061h,072h,074h,009h,009h,063h,06fh,06dh,06dh,061h,06eh,064h,009h	; 3c20   Start..command.
	defb 009h,03ah,009h,064h,065h,066h,062h,009h,062h,06dh,02ch,076h,065h,063h,074h,06fh	; 3c30  .:.defb.bm,vecto
	defb 072h,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3c40  r...------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3c50  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3c60  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3c70  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3c80  ----------------
	defb 00dh,00ah,024h,042h,04dh,03ah,009h,009h,04dh,041h,043h,052h,04fh,009h,058h,030h	; 3c90  ..$BM:..MACRO.X0
	defb 00dh,00ah,009h,009h,044h,042h,009h,042h,04dh,00dh,00ah,009h,009h,044h,042h,009h	; 3ca0  ....DB.BM....DB.
	defb 058h,030h,00dh,00ah,009h,009h,045h,04eh,044h,04dh,00dh,00ah,00dh,00ah,03bh,02dh	; 3cb0  X0....ENDM.....-
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3cc0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3cd0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3ce0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3cf0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,03bh,009h,042h	; 3d00  -----------....B
	defb 067h,06dh,020h,053h,074h,06fh,070h,009h,009h,063h,06fh,06dh,06dh,061h,06eh,064h	; 3d10  gm Stop..command
	defb 009h,009h,03ah,009h,064h,065h,066h,062h,009h,073h,074h,06fh,070h,05fh,062h,06dh	; 3d20  ..:.defb.stop_bm
	defb 00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3d30  ...-------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3d40  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3d50  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3d60  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh	; 3d70  ---------------.
	defb 00ah,024h,053h,054h,04fh,050h,05fh,042h,04dh,03ah,009h,04dh,041h,043h,052h,04fh	; 3d80  .$STOP_BM:.MACRO
	defb 00dh,00ah,009h,009h,044h,042h,009h,053h,054h,04fh,050h,05fh,042h,04dh,00dh,00ah	; 3d90  ....DB.STOP_BM..
	defb 009h,009h,045h,04eh,044h,04dh,00dh,00ah,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh	; 3da0  ..ENDM.....-----
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3db0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3dc0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3dd0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3de0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,03bh,009h,046h,061h,064h,065h,020h	; 3df0  -------....Fade
	defb 06fh,075h,074h,020h,062h,067h,06dh,009h,009h,063h,06fh,06dh,06dh,061h,06eh,064h	; 3e00  out bgm..command
	defb 009h,009h,03ah,009h,064h,065h,066h,062h,009h,066h,064h,06fh,075h,074h,05fh,062h	; 3e10  ..:.defb.fdout_b
	defb 06dh,00dh,00ah,03bh,009h,009h,009h,009h,009h,009h,03bh,009h,064h,065h,066h,077h	; 3e20  m...........defw
	defb 009h,06eh,06eh,020h,028h,066h,061h,064h,065h,020h,073h,070h,065h,065h,064h,029h	; 3e30  .nn (fade speed)
	defb 00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3e40  ...-------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3e50  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3e60  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3e70  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh	; 3e80  ---------------.
	defb 00ah,03bh,020h,046h,041h,044h,045h,020h,04fh,055h,054h,020h,073h,070h,065h,065h	; 3e90  .. FADE OUT spee
	defb 064h,020h,028h,06eh,06fh,072h,06dh,061h,06ch,020h,02dh,038h,029h,020h,08fh,0ach	; 3ea0  d (normal -8) ..
	defb 082h,0b3h,082h,0a2h,092h,0f6h,081h,041h,091h,0ach,082h,0adh,083h,074h,083h,046h	; 3eb0  .......A.....t.F
	defb 081h,05bh,083h,068h,083h,041h,083h,045h,083h,067h,082h,0b7h,082h,0e9h,081h,042h	; 3ec0  .[.h.A.E.g.....B
	defb 00dh,00ah,024h,046h,044h,04fh,055h,054h,05fh,042h,04dh,03ah,009h,04dh,041h,043h	; 3ed0  ..$FDOUT_BM:.MAC
	defb 052h,04fh,009h,058h,030h,00dh,00ah,009h,009h,044h,042h,009h,046h,044h,04fh,055h	; 3ee0  RO.X0....DB.FDOU
	defb 054h,05fh,042h,04dh,00dh,00ah,009h,009h,044h,057h,009h,058h,030h,00dh,00ah,009h	; 3ef0  T_BM....DW.X0...
	defb 009h,045h,04eh,044h,04dh,00dh,00ah,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh	; 3f00  .ENDM.....------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3f10  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3f20  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3f30  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3f40  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,03bh,009h,057h,041h,049h,054h	; 3f50  --------....WAIT
	defb 020h,046h,041h,044h,045h,020h,04fh,055h,054h,00dh,00ah,03bh,02dh,02dh,02dh,02dh	; 3f60   FADE OUT...----
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3f70  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3f80  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3f90  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3fa0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,024h,057h,05fh,046h	; 3fb0  ----------..$W_F
	defb 044h,04fh,055h,054h,03ah,009h,04dh,041h,043h,052h,04fh,00dh,00ah,009h,009h,044h	; 3fc0  DOUT:.MACRO....D
	defb 042h,009h,057h,05fh,046h,044h,04fh,055h,054h,00dh,00ah,009h,009h,045h,04eh,044h	; 3fd0  B.W_FDOUT....END
	defb 04dh,00dh,00ah,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3fe0  M.....----------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 3ff0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4000  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4010  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4020  ----------------
	defb 02dh,02dh,00dh,00ah,03bh,009h,046h,061h,064h,065h,020h,069h,06eh,020h,062h,067h	; 4030  --....Fade in bg
	defb 06dh,009h,009h,063h,06fh,06dh,06dh,061h,06eh,064h,009h,009h,03ah,009h,064h,065h	; 4040  m..command..:.de
	defb 066h,062h,009h,066h,064h,06fh,075h,074h,05fh,062h,06dh,00dh,00ah,03bh,009h,009h	; 4050  fb.fdout_bm.....
	defb 009h,009h,009h,009h,03bh,009h,064h,065h,066h,077h,009h,06eh,06eh,020h,028h,066h	; 4060  ......defw.nn (f
	defb 061h,064h,065h,020h,073h,070h,065h,065h,064h,029h,00dh,00ah,03bh,009h,009h,009h	; 4070  ade speed)......
	defb 009h,009h,009h,03bh,009h,064h,065h,066h,062h,009h,06eh,020h,028h,076h,065h,063h	; 4080  .....defb.n (vec
	defb 074h,06fh,072h,029h,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4090  tor)...---------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 40a0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 40b0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 40c0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 40d0  ----------------
	defb 02dh,02dh,02dh,00dh,00ah,03bh,020h,046h,041h,044h,045h,020h,049h,04eh,020h,073h	; 40e0  ---... FADE IN s
	defb 070h,065h,065h,064h,020h,028h,06eh,06fh,072h,06dh,061h,06ch,020h,02dh,038h,029h	; 40f0  peed (normal -8)
	defb 020h,08fh,0ach,082h,0b3h,082h,0a2h,092h,0f6h,081h,041h,091h,0ach,082h,0adh,083h	; 4100   .........A.....
	defb 074h,083h,046h,081h,05bh,083h,068h,083h,043h,083h,093h,082h,0b7h,082h,0e9h,081h	; 4110  t.F.[.h.C.......
	defb 042h,00dh,00ah,024h,046h,044h,049h,04eh,05fh,042h,04dh,03ah,009h,04dh,041h,043h	; 4120  B..$FDIN_BM:.MAC
	defb 052h,04fh,009h,058h,030h,02ch,058h,031h,00dh,00ah,009h,009h,044h,042h,009h,040h	; 4130  RO.X0,X1....DB.@
	defb 046h,044h,049h,04eh,05fh,042h,04dh,00dh,00ah,009h,009h,044h,057h,009h,058h,030h	; 4140  FDIN_BM....DW.X0
	defb 00dh,00ah,009h,009h,044h,042h,009h,058h,031h,00dh,00ah,009h,009h,045h,04eh,044h	; 4150  ....DB.X1....END
	defb 04dh,00dh,00ah,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4160  M.....----------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4170  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4180  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4190  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 41a0  ----------------
	defb 02dh,02dh,00dh,00ah,03bh,009h,057h,061h,069h,074h,009h,063h,06fh,06dh,06dh,061h	; 41b0  --....Wait.comma
	defb 06eh,064h,009h,009h,009h,03ah,009h,064h,065h,066h,062h,009h,077h,061h,069h,074h	; 41c0  nd...:.defb.wait
	defb 02ch,06eh,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 41d0  ,n...-----------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 41e0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 41f0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4200  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4210  ----------------
	defb 02dh,00dh,00ah,024h,057h,041h,049h,054h,03ah,009h,009h,04dh,041h,043h,052h,04fh	; 4220  -..$WAIT:..MACRO
	defb 009h,058h,030h,00dh,00ah,009h,009h,044h,042h,009h,057h,041h,049h,054h,00dh,00ah	; 4230  .X0....DB.WAIT..
	defb 009h,009h,044h,042h,009h,058h,030h,00dh,00ah,009h,009h,045h,04eh,044h,04dh,00dh	; 4240  ..DB.X0....ENDM.
	defb 00ah,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4250  ....------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4260  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4270  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4280  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4290  ----------------
	defb 00dh,00ah,03bh,009h,046h,06fh,072h,041h,009h,063h,06fh,06dh,06dh,061h,06eh,064h	; 42a0  ....ForA.command
	defb 009h,009h,009h,03ah,009h,064h,065h,066h,062h,009h,066h,06fh,072h,061h,02ch,063h	; 42b0  ...:.defb.fora,c
	defb 074h,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 42c0  t...------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 42d0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 42e0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 42f0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4300  ----------------
	defb 00dh,00ah,024h,046h,04fh,052h,041h,03ah,009h,009h,04dh,041h,043h,052h,04fh,009h	; 4310  ..$FORA:..MACRO.
	defb 058h,030h,00dh,00ah,009h,009h,044h,042h,009h,046h,04fh,052h,041h,00dh,00ah,009h	; 4320  X0....DB.FORA...
	defb 009h,044h,042h,009h,058h,030h,00dh,00ah,009h,009h,045h,04eh,044h,04dh,00dh,00ah	; 4330  .DB.X0....ENDM..
	defb 00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4340  ...-------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4350  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4360  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4370  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh	; 4380  ---------------.
	defb 00ah,03bh,009h,046h,06fh,072h,042h,009h,063h,06fh,06dh,06dh,061h,06eh,064h,009h	; 4390  ...ForB.command.
	defb 009h,009h,03ah,009h,064h,065h,066h,062h,009h,066h,06fh,072h,062h,02ch,063h,074h	; 43a0  ..:.defb.forb,ct
	defb 00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 43b0  ...-------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 43c0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 43d0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 43e0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh	; 43f0  ---------------.
	defb 00ah,024h,046h,04fh,052h,042h,03ah,009h,009h,04dh,041h,043h,052h,04fh,009h,058h	; 4400  .$FORB:..MACRO.X
	defb 030h,00dh,00ah,009h,009h,044h,042h,009h,046h,04fh,052h,042h,00dh,00ah,009h,009h	; 4410  0....DB.FORB....
	defb 044h,042h,009h,058h,030h,00dh,00ah,009h,009h,045h,04eh,044h,04dh,00dh,00ah,00dh	; 4420  DB.X0....ENDM...
	defb 00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4430  ..--------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4440  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4450  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4460  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah	; 4470  --------------..
	defb 03bh,009h,04eh,065h,078h,074h,041h,009h,063h,06fh,06dh,06dh,061h,06eh,064h,009h	; 4480  ..NextA.command.
	defb 009h,009h,03ah,009h,064h,065h,066h,062h,009h,06eh,065h,078h,074h,061h,00dh,00ah	; 4490  ..:.defb.nexta..
	defb 03bh,009h,009h,009h,009h,009h,03ah,009h,064h,065h,066h,077h,009h,061h,064h,072h	; 44a0  ......:.defw.adr
	defb 065h,073h,073h,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 44b0  ess...----------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 44c0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 44d0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 44e0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 44f0  ----------------
	defb 02dh,02dh,00dh,00ah,024h,04eh,045h,058h,054h,041h,03ah,009h,009h,04dh,041h,043h	; 4500  --..$NEXTA:..MAC
	defb 052h,04fh,009h,058h,030h,00dh,00ah,009h,009h,044h,042h,009h,04eh,045h,058h,054h	; 4510  RO.X0....DB.NEXT
	defb 041h,00dh,00ah,009h,009h,044h,057h,009h,058h,030h,00dh,00ah,009h,009h,045h,04eh	; 4520  A....DW.X0....EN
	defb 044h,04dh,00dh,00ah,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4530  DM.....---------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4540  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4550  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4560  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4570  ----------------
	defb 02dh,02dh,02dh,00dh,00ah,03bh,009h,04eh,065h,078h,074h,042h,009h,063h,06fh,06dh	; 4580  ---....NextB.com
	defb 06dh,061h,06eh,064h,009h,009h,009h,03ah,009h,064h,065h,066h,062h,009h,06eh,065h	; 4590  mand...:.defb.ne
	defb 078h,074h,062h,00dh,00ah,03bh,009h,009h,009h,009h,009h,03ah,009h,064h,065h,066h	; 45a0  xtb........:.def
	defb 077h,009h,061h,064h,072h,065h,073h,073h,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh	; 45b0  w.adress...-----
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 45c0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 45d0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 45e0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 45f0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,024h,04eh,045h,058h,054h,042h,03ah	; 4600  -------..$NEXTB:
	defb 009h,009h,04dh,041h,043h,052h,04fh,009h,058h,030h,00dh,00ah,009h,009h,044h,042h	; 4610  ..MACRO.X0....DB
	defb 009h,04eh,045h,058h,054h,042h,00dh,00ah,009h,009h,044h,057h,009h,058h,030h,00dh	; 4620  .NEXTB....DW.X0.
	defb 00ah,009h,009h,045h,04eh,044h,04dh,00dh,00ah,00dh,00ah,03bh,02dh,02dh,02dh,02dh	; 4630  ...ENDM.....----
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4640  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4650  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4660  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4670  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,03bh,009h,052h,065h,070h,065h	; 4680  --------....Repe
	defb 061h,074h,009h,063h,06fh,06dh,06dh,061h,06eh,064h,009h,009h,009h,03ah,009h,064h	; 4690  at.command...:.d
	defb 065h,066h,062h,009h,072h,065h,070h,02ch,06eh,02ch,063h,06dh,064h,00dh,00ah,03bh	; 46a0  efb.rep,n,cmd...
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 46b0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 46c0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 46d0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 46e0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,024h,052h	; 46f0  ------------..$R
	defb 045h,050h,03ah,009h,009h,04dh,041h,043h,052h,04fh,009h,058h,030h,00dh,00ah,009h	; 4700  EP:..MACRO.X0...
	defb 009h,044h,042h,009h,052h,045h,050h,00dh,00ah,009h,009h,044h,042h,009h,058h,030h	; 4710  .DB.REP....DB.X0
	defb 00dh,00ah,009h,009h,045h,04eh,044h,04dh,00dh,00ah,00dh,00ah,03bh,02dh,02dh,02dh	; 4720  ....ENDM.....---
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4730  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4740  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4750  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4760  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,03bh,009h,04dh,06fh,076h	; 4770  ---------....Mov
	defb 065h,009h,063h,06fh,06dh,06dh,061h,06eh,064h,009h,009h,009h,03ah,009h,064h,065h	; 4780  e.command...:.de
	defb 066h,062h,009h,063h,06dh,064h,020h,028h,03dh,064h,069h,072h,065h,063h,074h,069h	; 4790  fb.cmd (=directi
	defb 06fh,06eh,029h,00dh,00ah,03bh,009h,009h,009h,028h,066h,06fh,072h,020h,042h,047h	; 47a0  on)......(for BG
	defb 020h,063h,068h,072h,029h,009h,03ah,009h,009h,009h,009h,00dh,00ah,03bh,02dh,02dh	; 47b0   chr).:.......--
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 47c0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 47d0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 47e0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 47f0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,024h,043h,043h,03ah	; 4800  ----------..$CC:
	defb 009h,009h,04dh,041h,043h,052h,04fh,00dh,00ah,009h,009h,044h,042h,009h,043h,043h	; 4810  ..MACRO....DB.CC
	defb 00dh,00ah,009h,009h,045h,04eh,044h,04dh,00dh,00ah,00dh,00ah,024h,055h,055h,03ah	; 4820  ....ENDM....$UU:
	defb 009h,009h,04dh,041h,043h,052h,04fh,00dh,00ah,009h,009h,044h,042h,009h,055h,055h	; 4830  ..MACRO....DB.UU
	defb 00dh,00ah,009h,009h,045h,04eh,044h,04dh,00dh,00ah,00dh,00ah,024h,052h,055h,03ah	; 4840  ....ENDM....$RU:
	defb 009h,009h,04dh,041h,043h,052h,04fh,00dh,00ah,009h,009h,044h,042h,009h,052h,055h	; 4850  ..MACRO....DB.RU
	defb 00dh,00ah,009h,009h,045h,04eh,044h,04dh,00dh,00ah,00dh,00ah,024h,052h,052h,03ah	; 4860  ....ENDM....$RR:
	defb 009h,009h,04dh,041h,043h,052h,04fh,00dh,00ah,009h,009h,044h,042h,009h,052h,052h	; 4870  ..MACRO....DB.RR
	defb 00dh,00ah,009h,009h,045h,04eh,044h,04dh,00dh,00ah,00dh,00ah,024h,052h,044h,03ah	; 4880  ....ENDM....$RD:
	defb 009h,009h,04dh,041h,043h,052h,04fh,00dh,00ah,009h,009h,044h,042h,009h,052h,044h	; 4890  ..MACRO....DB.RD
	defb 00dh,00ah,009h,009h,045h,04eh,044h,04dh,00dh,00ah,00dh,00ah,024h,044h,044h,03ah	; 48a0  ....ENDM....$DD:
	defb 009h,009h,04dh,041h,043h,052h,04fh,00dh,00ah,009h,009h,044h,042h,009h,044h,044h	; 48b0  ..MACRO....DB.DD
	defb 00dh,00ah,009h,009h,045h,04eh,044h,04dh,00dh,00ah,00dh,00ah,024h,04ch,044h,03ah	; 48c0  ....ENDM....$LD:
	defb 009h,009h,04dh,041h,043h,052h,04fh,00dh,00ah,009h,009h,044h,042h,009h,04ch,044h	; 48d0  ..MACRO....DB.LD
	defb 00dh,00ah,009h,009h,045h,04eh,044h,04dh,00dh,00ah,00dh,00ah,024h,04ch,04ch,03ah	; 48e0  ....ENDM....$LL:
	defb 009h,009h,04dh,041h,043h,052h,04fh,00dh,00ah,009h,009h,044h,042h,009h,04ch,04ch	; 48f0  ..MACRO....DB.LL
	defb 00dh,00ah,009h,009h,045h,04eh,044h,04dh,00dh,00ah,00dh,00ah,024h,04ch,055h,03ah	; 4900  ....ENDM....$LU:
	defb 009h,009h,04dh,041h,043h,052h,04fh,00dh,00ah,009h,009h,044h,042h,009h,04ch,055h	; 4910  ..MACRO....DB.LU
	defb 00dh,00ah,009h,009h,045h,04eh,044h,04dh,00dh,00ah,00dh,00ah,03bh,02dh,02dh,02dh	; 4920  ....ENDM.....---
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4930  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4940  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4950  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4960  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,03bh,009h,049h,074h,065h	; 4970  ---------....Ite
	defb 06dh,020h,042h,06fh,072h,06eh,009h,020h,020h,020h,063h,06fh,06dh,06dh,061h,06eh	; 4980  m Born.   comman
	defb 064h,009h,03ah,009h,064h,065h,066h,062h,009h,069h,062h,06fh,072h,06eh,00dh,00ah	; 4990  d.:.defb.iborn..
	defb 03bh,009h,009h,009h,009h,009h,03ah,009h,064h,065h,066h,062h,009h,069h,074h,065h	; 49a0  ......:.defb.ite
	defb 06dh,020h,06eh,075h,06dh,062h,065h,072h,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh	; 49b0  m number...-----
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 49c0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 49d0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 49e0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 49f0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,024h,049h,042h,04fh,052h,04eh,03ah	; 4a00  -------..$IBORN:
	defb 009h,009h,04dh,041h,043h,052h,04fh,009h,058h,030h,00dh,00ah,009h,009h,044h,042h	; 4a10  ..MACRO.X0....DB
	defb 009h,049h,042h,04fh,052h,04eh,00dh,00ah,009h,009h,044h,042h,009h,058h,030h,00dh	; 4a20  .IBORN....DB.X0.
	defb 00ah,009h,009h,045h,04eh,044h,04dh,00dh,00ah,00dh,00ah,03bh,02dh,02dh,02dh,02dh	; 4a30  ...ENDM.....----
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4a40  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4a50  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4a60  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4a70  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,03bh,009h,041h,070h,070h,065h	; 4a80  --------....Appe
	defb 061h,072h,020h,028h,065h,06eh,065h,06dh,079h,029h,009h,020h,020h,020h,063h,06fh	; 4a90  ar (enemy).   co
	defb 06dh,06dh,061h,06eh,064h,009h,03ah,009h,064h,065h,066h,062h,009h,061h,070h,070h	; 4aa0  mmand.:.defb.app
	defb 00dh,00ah,03bh,009h,009h,009h,009h,009h,03ah,009h,064h,065h,066h,062h,009h,070h	; 4ab0  ........:.defb.p
	defb 072h,06fh,062h,061h,062h,069h,06ch,069h,074h,079h,00dh,00ah,03bh,009h,009h,009h	; 4ac0  robability......
	defb 009h,009h,03ah,009h,064h,065h,066h,062h,009h,06dh,06fh,064h,065h,00dh,00ah,03bh	; 4ad0  ..:.defb.mode...
	defb 009h,009h,009h,009h,009h,03ah,009h,064h,065h,066h,062h,009h,079h,06fh,066h,066h	; 4ae0  .....:.defb.yoff
	defb 02ch,078h,06fh,066h,066h,00dh,00ah,03bh,009h,009h,009h,009h,009h,03ah,009h,064h	; 4af0  ,xoff........:.d
	defb 065h,066h,077h,009h,065h,06eh,074h,072h,079h,020h,064h,061h,074h,061h,020h,061h	; 4b00  efw.entry data a
	defb 064h,072h,065h,073h,073h,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4b10  dress...--------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4b20  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4b30  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4b40  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4b50  ----------------
	defb 02dh,02dh,02dh,02dh,00dh,00ah,03bh,009h,06dh,06fh,064h,065h,009h,03ah,00dh,00ah	; 4b60  ----....mode.:..
	defb 03bh,009h,009h,03ah,009h,078h,078h,078h,078h,020h,078h,078h,078h,031h,020h,062h	; 4b70  ...:.xxxx xxx1 b
	defb 009h,090h,0e2h,091h,0ceh,08dh,0c0h,095h,057h,00dh,00ah,03bh,00dh,00ah,03bh,00dh	; 4b80  ........W.......
	defb 00ah,03bh,009h,070h,072h,06fh,062h,009h,03ah,009h,094h,0adh,08eh,0cbh,08ah,06dh	; 4b90  ...prob.:......m
	defb 097h,0a6h,081h,069h,081h,093h,081h,06ah,009h,030h,07eh,031h,032h,037h,020h,025h	; 4ba0  ...i...j.0~127 %
	defb 00dh,00ah,03bh,009h,009h,03ah,009h,020h,020h,030h,020h,03dh,020h,020h,090h,0e2h	; 4bb0  .....:.  0 =  ..
	defb 091h,0ceh,081h,040h,08fh,06fh,08ch,0bbh,081h,040h,082h,0b9h,082h,0b8h,00dh,00ah	; 4bc0  ...@.o...@......
	defb 03bh,009h,009h,03ah,009h,020h,02dh,031h,020h,03dh,020h,020h,090h,0e2h,091h,0ceh	; 4bd0  ...:. -1 =  ....
	defb 081h,040h,08fh,06fh,08ch,0bbh,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4be0  .@.o.....-------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4bf0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4c00  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4c10  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4c20  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,00dh,00ah,024h,041h,050h,050h,03ah,009h,009h,04dh,041h	; 4c30  -----..$APP:..MA
	defb 043h,052h,04fh,009h,058h,030h,02ch,058h,031h,02ch,058h,032h,02ch,058h,033h,02ch	; 4c40  CRO.X0,X1,X2,X3,
	defb 058h,034h,00dh,00ah,009h,009h,044h,042h,009h,041h,050h,050h,00dh,00ah,009h,009h	; 4c50  X4....DB.APP....
	defb 044h,042h,009h,058h,030h,00dh,00ah,009h,009h,044h,042h,009h,058h,031h,00dh,00ah	; 4c60  DB.X0....DB.X1..
	defb 009h,009h,044h,042h,009h,058h,033h,02ch,058h,032h,00dh,00ah,009h,009h,044h,057h	; 4c70  ..DB.X3,X2....DW
	defb 009h,058h,034h,00dh,00ah,009h,009h,045h,04eh,044h,04dh,00dh,00ah,00dh,00ah,03bh	; 4c80  .X4....ENDM.....
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4c90  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4ca0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4cb0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4cc0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,03bh,009h,009h,08bh	; 4cd0  ----------......
	defb 0adh,090h,0a7h,081h,040h,08eh,0a9h,08ch,0c8h,081h,040h,08fh,0c1h,08bh,08eh,00dh	; 4ce0  ....@.....@.....
	defb 00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4cf0  ..--------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4d00  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4d10  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4d20  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,024h,045h	; 4d30  ------------..$E
	defb 053h,054h,04fh,050h,03ah,009h,009h,04dh,041h,043h,052h,04fh,00dh,00ah,009h,009h	; 4d40  STOP:..MACRO....
	defb 044h,042h,009h,045h,053h,054h,04fh,050h,00dh,00ah,009h,009h,045h,04eh,044h,04dh	; 4d50  DB.ESTOP....ENDM
	defb 00dh,00ah,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4d60  .....-----------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4d70  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4d80  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4d90  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4da0  ----------------
	defb 02dh,00dh,00ah,03bh,009h,044h,06fh,074h,020h,04dh,06fh,076h,065h,009h,063h,06fh	; 4db0  -....Dot Move.co
	defb 06dh,06dh,061h,06eh,064h,009h,009h,03ah,009h,064h,065h,066h,062h,009h,06dh,076h	; 4dc0  mmand..:.defb.mv
	defb 02ch,079h,02ch,078h,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4dd0  ,y,x...---------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4de0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4df0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4e00  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4e10  ----------------
	defb 02dh,02dh,02dh,00dh,00ah,03bh,009h,009h,009h,028h,069h,06eh,020h,063h,061h,073h	; 4e20  ---......(in cas
	defb 065h,020h,073h,070h,072h,069h,074h,065h,029h,03ah,009h,079h,020h,03dh,020h,078h	; 4e30  e sprite):.y = x
	defb 020h,03dh,020h,064h,06fh,074h,00dh,00ah,03bh,009h,009h,009h,028h,069h,06eh,020h	; 4e40   = dot......(in
	defb 063h,061h,073h,065h,020h,062h,067h,029h,020h,020h,020h,020h,03ah,009h,079h,020h	; 4e50  case bg)    :.y
	defb 03dh,020h,078h,020h,03dh,020h,063h,068h,072h,00dh,00ah,03bh,02dh,02dh,02dh,02dh	; 4e60  = x = chr...----
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4e70  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4e80  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4e90  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4ea0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,024h,04dh,056h,03ah,009h,009h	; 4eb0  --------..$MV:..
	defb 04dh,041h,043h,052h,04fh,009h,058h,030h,02ch,058h,031h,00dh,00ah,009h,009h,044h	; 4ec0  MACRO.X0,X1....D
	defb 042h,009h,04dh,056h,00dh,00ah,009h,009h,044h,042h,009h,058h,031h,02ch,058h,030h	; 4ed0  B.MV....DB.X1,X0
	defb 00dh,00ah,009h,009h,045h,04eh,044h,04dh,00dh,00ah,00dh,00ah,03bh,02dh,02dh,02dh	; 4ee0  ....ENDM.....---
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4ef0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4f00  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4f10  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4f20  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,03bh,009h,04dh,06fh,076h	; 4f30  ---------....Mov
	defb 065h,020h,020h,046h,069h,078h,020h,048h,065h,072h,06fh,020h,020h,020h,020h,063h	; 4f40  e  Fix Hero    c
	defb 06fh,06dh,06dh,061h,06eh,064h,009h,03ah,009h,064h,065h,066h,062h,009h,06dh,076h	; 4f50  ommand.:.defb.mv
	defb 02ch,061h,079h,02ch,061h,078h,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4f60  ,ay,ax...-------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4f70  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4f80  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4f90  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 4fa0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,00dh,00ah,03bh,009h,009h,009h,028h,069h,06eh,020h,063h	; 4fb0  -----......(in c
	defb 061h,073h,065h,020h,073h,070h,072h,069h,074h,065h,029h,03ah,009h,079h,020h,03dh	; 4fc0  ase sprite):.y =
	defb 020h,078h,020h,03dh,020h,064h,06fh,074h,00dh,00ah,03bh,009h,009h,009h,028h,069h	; 4fd0   x = dot......(i
	defb 06eh,020h,063h,061h,073h,065h,020h,062h,067h,029h,020h,020h,020h,020h,03ah,009h	; 4fe0  n case bg)    :.
	defb 079h,020h,03dh,020h,078h,020h,03dh,020h,063h,068h,072h,00dh,00ah,03bh,02dh,02dh	; 4ff0  y = x = chr...--
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5000  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5010  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5020  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5030  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,024h,046h,048h,03ah	; 5040  ----------..$FH:
	defb 009h,009h,04dh,041h,043h,052h,04fh,009h,058h,030h,02ch,058h,031h,00dh,00ah,009h	; 5050  ..MACRO.X0,X1...
	defb 009h,044h,042h,009h,046h,048h,00dh,00ah,009h,009h,044h,042h,009h,058h,031h,02ch	; 5060  .DB.FH....DB.X1,
	defb 058h,030h,00dh,00ah,009h,009h,045h,04eh,044h,04dh,00dh,00ah,00dh,00ah,03bh,02fh	; 5070  X0....ENDM...../
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 5080  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 5090  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 50a0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 50b0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,00dh,00ah,03bh,009h,009h,093h	; 50c0  //////////......
	defb 047h,082h,0cch,092h,065h,082h,0cch,081h,040h,094h,0adh,08eh,0cbh,082h,0cch,081h	; 50d0  G...e...@.......
	defb 040h,090h,0a7h,08ch,0e4h,00dh,00ah,03bh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 50e0  @.......////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 50f0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 5100  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 5110  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 5120  ////////////////
	defb 02fh,02fh,02fh,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5130  ///...----------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5140  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5150  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5160  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5170  ----------------
	defb 02dh,02dh,00dh,00ah,03bh,009h,053h,068h,06fh,074h,020h,028h,065h,06eh,065h,06dh	; 5180  --....Shot (enem
	defb 079h,029h,009h,020h,020h,020h,063h,06fh,06dh,06dh,061h,06eh,064h,009h,03ah,009h	; 5190  y).   command.:.
	defb 064h,065h,066h,062h,009h,073h,068h,06fh,074h,00dh,00ah,03bh,009h,009h,009h,009h	; 51a0  defb.shot.......
	defb 009h,03ah,009h,064h,065h,066h,062h,009h,070h,072h,06fh,062h,061h,062h,069h,06ch	; 51b0  .:.defb.probabil
	defb 069h,074h,079h,00dh,00ah,03bh,009h,009h,009h,009h,009h,03ah,009h,064h,065h,066h	; 51c0  ity........:.def
	defb 062h,009h,06dh,06fh,064h,065h,00dh,00ah,03bh,009h,009h,009h,009h,009h,03ah,009h	; 51d0  b.mode........:.
	defb 064h,065h,066h,062h,009h,073h,070h,065h,065h,064h,00dh,00ah,03bh,009h,009h,009h	; 51e0  defb.speed......
	defb 009h,009h,03ah,009h,064h,065h,066h,062h,009h,079h,06fh,066h,066h,02ch,078h,06fh	; 51f0  ..:.defb.yoff,xo
	defb 066h,066h,00dh,00ah,03bh,009h,009h,009h,009h,009h,03ah,009h,064h,065h,066h,077h	; 5200  ff........:.defw
	defb 009h,065h,06eh,074h,072h,079h,020h,064h,061h,074h,061h,020h,061h,064h,072h,065h	; 5210  .entry data adre
	defb 073h,073h,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5220  ss...-----------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5230  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5240  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5250  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5260  ----------------
	defb 02dh,00dh,00ah,03bh,009h,070h,072h,06fh,062h,009h,03ah,009h,094h,0adh,08eh,0cbh	; 5270  -....prob.:.....
	defb 08ah,06dh,097h,0a6h,081h,069h,081h,093h,081h,06ah,009h,030h,07eh,031h,032h,037h	; 5280  .m...i...j.0~127
	defb 020h,025h,00dh,00ah,03bh,009h,009h,03ah,009h,020h,020h,030h,020h,03dh,020h,020h	; 5290   %.....:.  0 =
	defb 090h,0e2h,091h,0ceh,081h,040h,094h,0adh,08eh,0cbh,081h,040h,082h,0b9h,082h,0b8h	; 52a0  .....@.....@....
	defb 00dh,00ah,03bh,009h,009h,03ah,009h,020h,02dh,031h,020h,03dh,020h,020h,090h,0e2h	; 52b0  .....:. -1 =  ..
	defb 091h,0ceh,081h,040h,094h,0adh,08eh,0cbh,00dh,00ah,03bh,00dh,00ah,03bh,009h,06dh	; 52c0  ...@...........m
	defb 06fh,064h,065h,009h,03ah,009h,030h,07eh,046h,020h,03dh,020h,020h,094h,0adh,08eh	; 52d0  ode.:.0~F =  ...
	defb 0cbh,095h,0fbh,08ch,0fch,00dh,00ah,03bh,009h,009h,03ah,009h,020h,02dh,031h,020h	; 52e0  ..........:. -1
	defb 03dh,020h,020h,083h,047h,083h,093h,083h,067h,083h,08ah,081h,05bh,081h,040h,082h	; 52f0  =  .G...g...[.@.
	defb 0cch,081h,040h,083h,052h,081h,05bh,083h,058h,081h,040h,083h,066h,081h,05bh,083h	; 5300  ..@.R.[.X.@.f.[.
	defb 05eh,081h,040h,082h,0c9h,081h,040h,08fh,05dh,082h,0a4h,081h,042h,00dh,00ah,03bh	; 5310  ^.@...@.]...B...
	defb 00dh,00ah,03bh,009h,073h,070h,065h,065h,064h,009h,03ah,009h,083h,058h,083h,073h	; 5320  ....speed.:..X.s
	defb 081h,05bh,083h,068h,00dh,00ah,03bh,009h,009h,03ah,009h,020h,02dh,031h,020h,03dh	; 5330  .[.h.....:. -1 =
	defb 020h,020h,083h,047h,083h,093h,083h,067h,083h,08ah,081h,05bh,081h,040h,082h,0cch	; 5340    .G...g...[.@..
	defb 081h,040h,083h,058h,083h,073h,081h,05bh,083h,068h,081h,040h,081h,040h,081h,040h	; 5350  .@.X.s.[.h.@.@.@
	defb 081h,040h,082h,0c9h,081h,040h,08fh,05dh,082h,0a4h,081h,042h,00dh,00ah,03bh,009h	; 5360  .@...@.]...B....
	defb 009h,03ah,009h,020h,020h,06eh,020h,03dh,020h,020h,083h,058h,083h,073h,081h,05bh	; 5370  .:.  n =  .X.s.[
	defb 083h,068h,081h,040h,081h,040h,082h,0f0h,081h,040h,090h,0ddh,092h,0e8h,082h,0b7h	; 5380  .h.@.@...@......
	defb 082h,0e9h,00dh,00ah,03bh,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5390  ........--------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 53a0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 53b0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 53c0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 53d0  ----------------
	defb 02dh,02dh,02dh,02dh,00dh,00ah,024h,053h,048h,04fh,054h,03ah,009h,009h,04dh,041h	; 53e0  ----..$SHOT:..MA
	defb 043h,052h,04fh,009h,058h,030h,02ch,058h,031h,02ch,058h,032h,02ch,058h,033h,02ch	; 53f0  CRO.X0,X1,X2,X3,
	defb 058h,034h,02ch,058h,035h,00dh,00ah,009h,009h,044h,042h,009h,053h,048h,04fh,054h	; 5400  X4,X5....DB.SHOT
	defb 00dh,00ah,009h,009h,044h,042h,009h,058h,030h,00dh,00ah,009h,009h,044h,042h,009h	; 5410  ....DB.X0....DB.
	defb 058h,031h,00dh,00ah,009h,009h,044h,042h,009h,058h,032h,00dh,00ah,009h,009h,044h	; 5420  X1....DB.X2....D
	defb 042h,009h,058h,034h,02ch,058h,033h,00dh,00ah,009h,009h,044h,057h,009h,058h,035h	; 5430  B.X4,X3....DW.X5
	defb 00dh,00ah,009h,009h,045h,04eh,044h,04dh,00dh,00ah,00dh,00ah,03bh,02dh,02dh,02dh	; 5440  ....ENDM.....---
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5450  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5460  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5470  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5480  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,03bh,009h,053h,063h,072h	; 5490  ---------....Scr
	defb 06fh,06ch,06ch,020h,053h,074h,061h,072h,074h,009h,063h,06fh,06dh,06dh,061h,06eh	; 54a0  oll Start.comman
	defb 064h,009h,009h,03ah,009h,064h,065h,066h,062h,009h,073h,063h,072h,073h,074h,072h	; 54b0  d..:.defb.scrstr
	defb 00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 54c0  ...-------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 54d0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 54e0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 54f0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh	; 5500  ---------------.
	defb 00ah,024h,053h,043h,052h,053h,054h,052h,03ah,009h,04dh,041h,043h,052h,04fh,00dh	; 5510  .$SCRSTR:.MACRO.
	defb 00ah,009h,009h,044h,042h,009h,053h,043h,052h,053h,054h,052h,00dh,00ah,009h,009h	; 5520  ...DB.SCRSTR....
	defb 045h,04eh,044h,04dh,00dh,00ah,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5530  ENDM.....-------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5540  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5550  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5560  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5570  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,00dh,00ah,03bh,009h,053h,063h,072h,06fh,06ch,06ch,020h	; 5580  -----....Scroll
	defb 053h,074h,06fh,070h,009h,063h,06fh,06dh,06dh,061h,06eh,064h,009h,009h,03ah,009h	; 5590  Stop.command..:.
	defb 064h,065h,066h,062h,009h,073h,063h,072h,073h,074h,070h,00dh,00ah,03bh,02dh,02dh	; 55a0  defb.scrstp...--
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 55b0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 55c0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 55d0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 55e0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,024h,053h,043h,052h	; 55f0  ----------..$SCR
	defb 053h,054h,050h,03ah,009h,04dh,041h,043h,052h,04fh,00dh,00ah,009h,009h,044h,042h	; 5600  STP:.MACRO....DB
	defb 009h,053h,043h,052h,053h,054h,050h,00dh,00ah,009h,009h,045h,04eh,044h,04dh,00dh	; 5610  .SCRSTP....ENDM.
	defb 00ah,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5620  ....------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5630  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5640  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5650  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5660  ----------------
	defb 00dh,00ah,03bh,009h,044h,069h,073h,070h,06ch,061h,079h,020h,053h,074h,06fh,070h	; 5670  ....Display Stop
	defb 009h,063h,06fh,06dh,06dh,061h,06eh,064h,009h,009h,03ah,009h,064h,065h,066h,062h	; 5680  .command..:.defb
	defb 009h,064h,073h,070h,073h,074h,070h,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh	; 5690  .dspstp...------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 56a0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 56b0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 56c0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 56d0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,024h,044h,053h,050h,053h,054h,050h,03ah	; 56e0  ------..$DSPSTP:
	defb 009h,04dh,041h,043h,052h,04fh,00dh,00ah,009h,009h,044h,042h,009h,044h,053h,050h	; 56f0  .MACRO....DB.DSP
	defb 053h,054h,050h,00dh,00ah,009h,009h,045h,04eh,044h,04dh,00dh,00ah,00dh,00ah,03bh	; 5700  STP....ENDM.....
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5710  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5720  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5730  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5740  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,03bh,009h	; 5750  ------------....
	defb 041h,06ch,06ch,020h,043h,072h,061h,073h,068h,009h,063h,06fh,06dh,06dh,061h,06eh	; 5760  All Crash.comman
	defb 064h,009h,009h,03ah,009h,064h,065h,066h,062h,009h,061h,06ch,06ch,063h,072h,061h	; 5770  d..:.defb.allcra
	defb 073h,068h,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5780  sh...-----------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5790  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 57a0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 57b0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 57c0  ----------------
	defb 02dh,00dh,00ah,03bh,009h,083h,07bh,083h,058h,088h,0c8h,08ah,04fh,082h,0cch,081h	; 57d0  -.....{.X...O...
	defb 041h,091h,053h,082h,0c4h,082h,0cch,082h,064h,082h,06dh,082h,064h,082h,06ch,082h	; 57e0  A.S.....d.m.d.l.
	defb 078h,082h,0f0h,081h,041h,094h,06ah,089h,0f3h,082h,0b7h,082h,0e9h,081h,042h,00dh	; 57f0  x...A.j.......B.
	defb 00ah,024h,041h,04ch,04ch,043h,052h,041h,053h,048h,03ah,009h,04dh,041h,043h,052h	; 5800  .$ALLCRASH:.MACR
	defb 04fh,00dh,00ah,009h,009h,044h,042h,009h,041h,04ch,04ch,043h,052h,041h,053h,048h	; 5810  O....DB.ALLCRASH
	defb 00dh,00ah,009h,009h,045h,04eh,044h,04dh,00dh,00ah,00dh,00ah,03bh,02fh,02fh,02fh	; 5820  ....ENDM.....///
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 5830  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 5840  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 5850  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 5860  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,00dh,00ah,03bh,009h,009h,083h,08fh	; 5870  /////////.......
	defb 081h,05bh,083h,04eh,081h,040h,082h,0f0h,081h,040h,092h,0bch,090h,0dah,081h,040h	; 5880  .[.N.@...@.....@
	defb 08fh,091h,082h,0abh,08ah,0b7h,082h,0a6h,082h,0e9h,009h,081h,069h,082h,050h,081h	; 5890  ............i.P.
	defb 040h,082h,082h,082h,099h,082h,094h,082h,085h,081h,040h,083h,05eh,083h,043h,083h	; 58a0  @.........@.^.C.
	defb 076h,081h,06ah,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 58b0  v.j...----------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 58c0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 58d0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 58e0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 58f0  ----------------
	defb 02dh,02dh,00dh,00ah,03bh,009h,041h,044h,044h,05fh,049h,058h,042h,009h,009h,009h	; 5900  --....ADD_IXB...
	defb 009h,03bh,009h,064h,065h,066h,062h,009h,061h,064h,064h,05fh,069h,078h,062h,00dh	; 5910  ...defb.add_ixb.
	defb 00ah,03bh,009h,053h,055h,042h,05fh,049h,058h,042h,009h,009h,009h,009h,03bh,009h	; 5920  ...SUB_IXB......
	defb 064h,065h,066h,062h,009h,062h,075h,066h,066h,065h,072h,020h,06eh,075h,06dh,062h	; 5930  defb.buffer numb
	defb 065h,072h,00dh,00ah,03bh,009h,009h,009h,009h,009h,03bh,009h,064h,065h,066h,062h	; 5940  er..........defb
	defb 009h,065h,071h,075h,020h,06ch,061h,062h,065h,06ch,00dh,00ah,03bh,009h,009h,009h	; 5950  .equ label......
	defb 009h,009h,03bh,009h,064h,065h,066h,062h,009h,06eh,00dh,00ah,03bh,02dh,02dh,02dh	; 5960  ....defb.n...---
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5970  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5980  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5990  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 59a0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,03bh,009h,069h,066h,009h	; 59b0  ---------....if.
	defb 042h,075h,066h,066h,065h,072h,020h,06eh,075h,06dh,062h,065h,072h,020h,03dh,020h	; 59c0  Buffer number =
	defb 02dh,031h,020h,009h,074h,068h,065h,06eh,009h,079h,06fh,075h,072h,073h,065h,06ch	; 59d0  -1 .then.yoursel
	defb 066h,00dh,00ah,03bh,092h,08dh,081h,046h,009h,08eh,0a9h,095h,0aah,082h,0cch,081h	; 59e0  f......F........
	defb 040h,082h,08dh,082h,083h,082h,081h,082h,08ch,081h,041h,082h,088h,081h,040h,082h	; 59f0  @.........A...@.
	defb 0cdh,081h,040h,095h,073h,089h,0c2h,081h,049h,009h,081h,069h,082h,087h,082h,08fh	; 5a00  ..@.s...I..i....
	defb 082h,094h,082h,08fh,081h,040h,082h,0f0h,081h,040h,08eh,067h,097h,070h,082h,0b7h	; 5a10  .....@...@.g.p..
	defb 082h,0d7h,082h,0b5h,081h,06ah,00dh,00ah,024h,041h,044h,044h,05fh,049h,058h,042h	; 5a20  .....j..$ADD_IXB
	defb 03ah,009h,04dh,041h,043h,052h,04fh,009h,058h,030h,02ch,058h,031h,02ch,058h,032h	; 5a30  :.MACRO.X0,X1,X2
	defb 00dh,00ah,009h,009h,044h,042h,009h,041h,044h,044h,05fh,049h,058h,042h,00dh,00ah	; 5a40  ....DB.ADD_IXB..
	defb 009h,009h,044h,042h,009h,058h,030h,00dh,00ah,009h,009h,044h,042h,009h,058h,031h	; 5a50  ..DB.X0....DB.X1
	defb 00dh,00ah,009h,009h,044h,042h,009h,058h,032h,00dh,00ah,009h,009h,045h,04eh,044h	; 5a60  ....DB.X2....END
	defb 04dh,00dh,00ah,00dh,00ah,024h,053h,055h,042h,05fh,049h,058h,042h,03ah,009h,04dh	; 5a70  M....$SUB_IXB:.M
	defb 041h,043h,052h,04fh,009h,058h,030h,02ch,058h,031h,02ch,058h,032h,00dh,00ah,009h	; 5a80  ACRO.X0,X1,X2...
	defb 009h,044h,042h,009h,053h,055h,042h,05fh,049h,058h,042h,00dh,00ah,009h,009h,044h	; 5a90  .DB.SUB_IXB....D
	defb 042h,009h,058h,030h,00dh,00ah,009h,009h,044h,042h,009h,058h,031h,00dh,00ah,009h	; 5aa0  B.X0....DB.X1...
	defb 009h,044h,042h,009h,058h,032h,00dh,00ah,009h,009h,045h,04eh,044h,04dh,00dh,00ah	; 5ab0  .DB.X2....ENDM..
	defb 00dh,00ah,03bh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 5ac0  .../////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 5ad0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 5ae0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 5af0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,00dh	; 5b00  ///////////////.
	defb 00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5b10  ..--------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5b20  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5b30  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5b40  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah	; 5b50  --------------..
	defb 03bh,009h,049h,046h,049h,058h,049h,009h,009h,009h,009h,03bh,009h,064h,065h,066h	; 5b60  ..IFIXI......def
	defb 062h,009h,069h,066h,069h,078h,069h,00dh,00ah,03bh,009h,009h,009h,009h,009h,03bh	; 5b70  b.ifixi.........
	defb 009h,064h,065h,066h,062h,009h,062h,075h,066h,066h,065h,072h,020h,06eh,075h,06dh	; 5b80  .defb.buffer num
	defb 062h,065h,072h,00dh,00ah,03bh,009h,009h,009h,009h,009h,03bh,009h,064h,065h,066h	; 5b90  ber..........def
	defb 062h,009h,065h,071h,075h,020h,06ch,061h,062h,065h,06ch,00dh,00ah,03bh,009h,009h	; 5ba0  b.equ label.....
	defb 009h,009h,009h,03bh,009h,064h,065h,066h,062h,009h,06eh,020h,028h,063h,06fh,06dh	; 5bb0  .....defb.n (com
	defb 070h,065h,072h,065h,020h,06eh,075h,06dh,062h,065h,072h,029h,00dh,00ah,03bh,009h	; 5bc0  pere number)....
	defb 009h,009h,009h,009h,03ah,009h,064h,065h,066h,077h,009h,06eh,065h,078h,074h,020h	; 5bd0  ....:.defw.next
	defb 061h,064h,072h,065h,073h,073h,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5be0  adress...-------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5bf0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5c00  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5c10  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5c20  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,00dh,00ah,03bh,009h,069h,066h,009h,042h,075h,066h,066h	; 5c30  -----....if.Buff
	defb 065h,072h,020h,06eh,075h,06dh,062h,065h,072h,020h,03dh,020h,02dh,031h,020h,009h	; 5c40  er number = -1 .
	defb 074h,068h,065h,06eh,009h,079h,06fh,075h,072h,073h,065h,06ch,066h,00dh,00ah,024h	; 5c50  then.yourself..$
	defb 049h,046h,049h,058h,049h,03ah,009h,04dh,041h,043h,052h,04fh,009h,058h,030h,02ch	; 5c60  IFIXI:.MACRO.X0,
	defb 058h,031h,02ch,058h,032h,02ch,058h,033h,00dh,00ah,009h,009h,044h,042h,009h,049h	; 5c70  X1,X2,X3....DB.I
	defb 046h,049h,058h,049h,00dh,00ah,009h,009h,044h,042h,009h,058h,030h,00dh,00ah,009h	; 5c80  FIXI....DB.X0...
	defb 009h,044h,042h,009h,058h,031h,00dh,00ah,009h,009h,044h,042h,009h,058h,032h,00dh	; 5c90  .DB.X1....DB.X2.
	defb 00ah,009h,009h,044h,057h,009h,058h,033h,00dh,00ah,009h,009h,045h,04eh,044h,04dh	; 5ca0  ...DW.X3....ENDM
	defb 00dh,00ah,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5cb0  .....-----------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5cc0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5cd0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5ce0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5cf0  ----------------
	defb 02dh,00dh,00ah,03bh,009h,04dh,06fh,076h,065h,020h,054h,061h,062h,06ch,065h,009h	; 5d00  -....Move Table.
	defb 063h,06fh,06dh,06dh,061h,06eh,064h,009h,009h,03ah,009h,064h,065h,066h,062h,009h	; 5d10  command..:.defb.
	defb 06dh,076h,074h,00dh,00ah,03bh,009h,009h,009h,009h,009h,03ah,009h,064h,065h,066h	; 5d20  mvt........:.def
	defb 062h,009h,062h,075h,066h,066h,065h,072h,020h,06eh,075h,06dh,062h,065h,072h,00dh	; 5d30  b.buffer number.
	defb 00ah,03bh,009h,009h,009h,009h,009h,03ah,009h,064h,065h,066h,062h,009h,065h,071h	; 5d40  .......:.defb.eq
	defb 075h,020h,06ch,061h,062h,065h,06ch,00dh,00ah,03bh,009h,009h,009h,009h,009h,03ah	; 5d50  u label........:
	defb 009h,064h,065h,066h,077h,009h,074h,061h,062h,06ch,065h,020h,074h,06fh,070h,020h	; 5d60  .defw.table top
	defb 061h,064h,072h,065h,073h,073h,00dh,00ah,03bh,009h,009h,009h,009h,009h,03ah,009h	; 5d70  adress........:.
	defb 064h,065h,066h,062h,009h,073h,069h,067h,06eh,020h,064h,061h,074h,061h,00dh,00ah	; 5d80  defb.sign data..
	defb 03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5d90  .---------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5da0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5db0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5dc0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,03bh	; 5dd0  -------------...
	defb 009h,009h,009h,028h,069h,06eh,020h,063h,061h,073h,065h,020h,073h,070h,072h,069h	; 5de0  ...(in case spri
	defb 074h,065h,029h,03ah,009h,079h,020h,03dh,020h,078h,020h,03dh,020h,064h,06fh,074h	; 5df0  te):.y = x = dot
	defb 00dh,00ah,03bh,009h,009h,009h,028h,069h,06eh,020h,063h,061h,073h,065h,020h,062h	; 5e00  ......(in case b
	defb 067h,029h,020h,020h,020h,020h,03ah,009h,079h,020h,03dh,020h,078h,020h,03dh,020h	; 5e10  g)    :.y = x =
	defb 063h,068h,072h,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5e20  chr...----------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5e30  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5e40  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5e50  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5e60  ----------------
	defb 02dh,02dh,00dh,00ah,024h,04dh,056h,054h,03ah,009h,009h,04dh,041h,043h,052h,04fh	; 5e70  --..$MVT:..MACRO
	defb 009h,058h,030h,02ch,058h,031h,02ch,058h,032h,02ch,058h,033h,00dh,00ah,009h,009h	; 5e80  .X0,X1,X2,X3....
	defb 044h,042h,009h,04dh,056h,054h,00dh,00ah,009h,009h,044h,042h,009h,058h,030h,00dh	; 5e90  DB.MVT....DB.X0.
	defb 00ah,009h,009h,044h,042h,009h,058h,031h,00dh,00ah,009h,009h,044h,057h,009h,058h	; 5ea0  ...DB.X1....DW.X
	defb 032h,00dh,00ah,009h,009h,044h,042h,009h,058h,033h,00dh,00ah,009h,009h,045h,04eh	; 5eb0  2....DB.X3....EN
	defb 044h,04dh,00dh,00ah,00dh,00ah,00dh,00ah,00dh,00ah,03bh,02fh,02fh,02fh,02fh,02fh	; 5ec0  DM........./////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 5ed0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 5ee0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 5ef0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 5f00  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,00dh,00ah,03bh,009h,009h,082h,063h,082h,064h	; 5f10  ///////......c.d
	defb 082h,062h,009h,081h,040h,081h,069h,082h,076h,082h,06eh,082h,071h,082h,06ah,081h	; 5f20  .b..@.i.v.n.q.j.
	defb 06ah,00dh,00ah,03bh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5f30  j...------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5f40  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5f50  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5f60  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5f70  ----------------
	defb 00dh,00ah,03bh,009h,064h,065h,063h,077h,009h,009h,009h,009h,03bh,009h,064h,065h	; 5f80  ....decw......de
	defb 066h,062h,009h,064h,065h,063h,077h,00dh,00ah,03bh,009h,009h,009h,009h,009h,03bh	; 5f90  fb.decw.........
	defb 009h,064h,065h,066h,077h,009h,061h,064h,072h,065h,073h,073h,00dh,00ah,03bh,02dh	; 5fa0  .defw.adress...-
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5fb0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5fc0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5fd0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh	; 5fe0  ----------------
	defb 02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,00dh,00ah,024h,044h,045h	; 5ff0  -----------..$DE
	defb 043h,057h,03ah,009h,009h,04dh,041h,043h,052h,04fh,009h,058h,030h,00dh,00ah,009h	; 6000  CW:..MACRO.X0...
	defb 009h,044h,042h,009h,044h,045h,043h,057h,00dh,00ah,009h,009h,044h,057h,009h,058h	; 6010  .DB.DECW....DW.X
	defb 030h,00dh,00ah,009h,009h,045h,04eh,044h,04dh,00dh,00ah,00dh,00ah,00dh,00ah,00dh	; 6020  0....ENDM.......
	defb 00ah,00dh,00ah,03bh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 6030  ....////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 6040  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 6050  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 6060  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 6070  ////////////////
	defb 00dh,00ah,03bh,009h,009h,095h,095h,088h,0f3h,081h,040h,082h,062h,082h,08fh,082h	; 6080  ..........@.b...
	defb 08dh,082h,08dh,082h,081h,082h,08eh,082h,084h,082h,093h,081h,040h,081h,069h,083h	; 6090  ............@.i.
	defb 081h,083h,082h,083h,08ah,090h,0dfh,096h,0f1h,082h,0cch,088h,0d7h,081h,06ah,00dh	; 60a0  ..............j.
	defb 00ah,03bh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 60b0  ..//////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 60c0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 60d0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 60e0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,00dh,00ah	; 60f0  //////////////..
	defb 03bh,072h,065h,06dh,009h,009h,009h,069h,06eh,063h,06ch,075h,064h,065h,009h,065h	; 6100  .rem...include.e
	defb 06eh,065h,02eh,06dh,061h,063h,00dh,00ah,00dh,00ah,00dh,00ah,00dh,00ah,01ah	; 6110  ne.mac.........
