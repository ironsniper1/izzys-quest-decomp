
; ==== anim_UpdateMotion ====
1020:0000  c86c0000         ENTER 0x6c,0x0
1020:0004  57               PUSH DI
1020:0005  56               PUSH SI
1020:0006  c45e06           LES BX,[BP + 0x6]
1020:0009  2683bf040500     CMP word ptr ES:[BX + 0x504],0x0
1020:000f  7509             JNZ 0x1020:001a
1020:0011  33c0             XOR AX,AX
1020:0013  5e               POP SI
1020:0014  5f               POP DI
1020:0015  c9               LEAVE
1020:0016  ca0600           RETF 0x6
LAB_1020_001a:
1020:001a  81c3a84e         ADD BX,0x4ea8
1020:001e  8b760a           MOV SI,word ptr [BP + 0xa]
1020:0021  03f6             ADD SI,SI
1020:0023  26f6400110       TEST byte ptr ES:[BX + SI + 0x1],0x10
1020:0028  756a             JNZ 0x1020:0094
1020:002a  8b5e06           MOV BX,word ptr [BP + 0x6]
1020:002d  81c36865         ADD BX,0x6568
1020:0031  8b760a           MOV SI,word ptr [BP + 0xa]
1020:0034  c1e602           SHL SI,0x2
1020:0037  66268b00         MOV EAX,dword ptr ES:[BX + SI]
1020:003b  66c1f80a         SAR EAX,0xa
1020:003f  99               CWD
1020:0040  8bce             MOV CX,SI
1020:0042  037606           ADD SI,word ptr [BP + 0x6]
1020:0045  2689842855       MOV word ptr ES:[SI + 0x5528],AX
1020:004a  2689942a55       MOV word ptr ES:[SI + 0x552a],DX
1020:004f  8cc0             MOV AX,ES
1020:0051  c45e06           LES BX,[BP + 0x6]
1020:0054  81c30867         ADD BX,0x6708
1020:0058  8bf9             MOV DI,CX
1020:005a  8976b4           MOV word ptr [BP + -0x4c],SI
1020:005d  8946b6           MOV word ptr [BP + -0x4a],AX
1020:0060  66268b01         MOV EAX,dword ptr ES:[BX + DI]
1020:0064  66c1f80a         SAR EAX,0xa
1020:0068  99               CWD
1020:0069  c45eb4           LES BX,[BP + -0x4c]
1020:006c  268987c856       MOV word ptr ES:[BX + 0x56c8],AX
1020:0071  268997ca56       MOV word ptr ES:[BX + 0x56ca],DX
1020:0076  c45e06           LES BX,[BP + 0x6]
1020:0079  81c36858         ADD BX,0x5868
1020:007d  268b01           MOV AX,word ptr ES:[BX + DI]
1020:0080  268b5102         MOV DX,word ptr ES:[BX + DI + 0x2]
1020:0084  c45eb4           LES BX,[BP + -0x4c]
LAB_1020_0087:
1020:0087  268987e86b       MOV word ptr ES:[BX + 0x6be8],AX
1020:008c  268997ea6b       MOV word ptr ES:[BX + 0x6bea],DX
1020:0091  e9a802           JMP 0x1020:033c
LAB_1020_0094:
1020:0094  8b5e06           MOV BX,word ptr [BP + 0x6]
1020:0097  2683bfcc0400     CMP word ptr ES:[BX + 0x4cc],0x0
1020:009d  746f             JZ 0x1020:010e
1020:009f  81c36865         ADD BX,0x6568
1020:00a3  8b760a           MOV SI,word ptr [BP + 0xa]
1020:00a6  c1e602           SHL SI,0x2
1020:00a9  66268b00         MOV EAX,dword ptr ES:[BX + SI]
1020:00ad  66c1f80a         SAR EAX,0xa
1020:00b1  99               CWD
1020:00b2  8bce             MOV CX,SI
1020:00b4  037606           ADD SI,word ptr [BP + 0x6]
1020:00b7  2689842855       MOV word ptr ES:[SI + 0x5528],AX
1020:00bc  2689942a55       MOV word ptr ES:[SI + 0x552a],DX
1020:00c1  8cc0             MOV AX,ES
1020:00c3  c45e06           LES BX,[BP + 0x6]
1020:00c6  81c30867         ADD BX,0x6708
1020:00ca  8bf9             MOV DI,CX
1020:00cc  8976b0           MOV word ptr [BP + -0x50],SI
1020:00cf  8946b2           MOV word ptr [BP + -0x4e],AX
1020:00d2  66268b01         MOV EAX,dword ptr ES:[BX + DI]
1020:00d6  66c1f80a         SAR EAX,0xa
1020:00da  99               CWD
1020:00db  c45eb0           LES BX,[BP + -0x50]
1020:00de  268987c856       MOV word ptr ES:[BX + 0x56c8],AX
1020:00e3  268997ca56       MOV word ptr ES:[BX + 0x56ca],DX
1020:00e8  c45e06           LES BX,[BP + 0x6]
1020:00eb  81c32862         ADD BX,0x6228
1020:00ef  8b760a           MOV SI,word ptr [BP + 0xa]
1020:00f2  c1e603           SHL SI,0x3
1020:00f5  9b               WAIT
1020:00f6  26dd00           FLD double ptr ES:[BX + SI]
1020:00f9  8b5e06           MOV BX,word ptr [BP + 0x6]
1020:00fc  9b               WAIT
1020:00fd  26dc8fbc04       FMUL double ptr ES:[BX + 0x4bc]
1020:0102  9ae0130010       CALLF 0x1000:13e0
1020:0107  c45eb0           LES BX,[BP + -0x50]
1020:010a  e97aff           JMP 0x1020:0087
LAB_1020_010e:
1020:010e  81c36865         ADD BX,0x6568
1020:0112  8b760a           MOV SI,word ptr [BP + 0xa]
1020:0115  c1e602           SHL SI,0x2
1020:0118  8976ae           MOV word ptr [BP + -0x52],SI
1020:011b  9b               WAIT
1020:011c  26db00           FILD dword ptr ES:[BX + SI]
1020:011f  9b               WAIT
1020:0120  dd5eb8           FSTP double ptr [BP + -0x48]
1020:0123  90               NOP
1020:0124  9b               WAIT
1020:0125  8b5e06           MOV BX,word ptr [BP + 0x6]
1020:0128  81c30867         ADD BX,0x6708
1020:012c  9b               WAIT
1020:012d  26db00           FILD dword ptr ES:[BX + SI]
1020:0130  9b               WAIT
1020:0131  dd5ee8           FSTP double ptr [BP + -0x18]
1020:0134  90               NOP
1020:0135  9b               WAIT
1020:0136  8b5e06           MOV BX,word ptr [BP + 0x6]
1020:0139  9b               WAIT
1020:013a  26dd87a404       FLD double ptr ES:[BX + 0x4a4]
1020:013f  9b               WAIT
1020:0140  26dd878c04       FLD double ptr ES:[BX + 0x48c]
1020:0145  9b               WAIT
1020:0146  dd56a6           FST double ptr [BP + -0x5a]
1020:0149  9b               WAIT
1020:014a  dee9             FSUBP
1020:014c  9b               WAIT
1020:014d  dd5ed0           FSTP double ptr [BP + -0x30]
1020:0150  9b               WAIT
1020:0151  dd46e8           FLD double ptr [BP + -0x18]
1020:0154  9b               WAIT
1020:0155  dc66a6           FSUB double ptr [BP + -0x5a]
1020:0158  9b               WAIT
1020:0159  dc76d0           FDIV double ptr [BP + -0x30]
1020:015c  9b               WAIT
1020:015d  dd5ec0           FSTP double ptr [BP + -0x40]
1020:0160  9b               WAIT
1020:0161  d9e8             FLD1
1020:0163  9b               WAIT
1020:0164  dc66c0           FSUB double ptr [BP + -0x40]
1020:0167  9b               WAIT
1020:0168  dd5ef8           FSTP double ptr [BP + -0x8]
1020:016b  9b               WAIT
1020:016c  26dd877c04       FLD double ptr ES:[BX + 0x47c]
1020:0171  9b               WAIT
1020:0172  dc4ef8           FMUL double ptr [BP + -0x8]
1020:0175  9b               WAIT
1020:0176  26dd879404       FLD double ptr ES:[BX + 0x494]
1020:017b  9b               WAIT
1020:017c  dc4ec0           FMUL double ptr [BP + -0x40]
1020:017f  9b               WAIT
1020:0180  dec1             FADDP
1020:0182  9b               WAIT
1020:0183  dd5ee0           FSTP double ptr [BP + -0x20]
1020:0186  9b               WAIT
1020:0187  26dd878404       FLD double ptr ES:[BX + 0x484]
1020:018c  9b               WAIT
1020:018d  dc4ef8           FMUL double ptr [BP + -0x8]
1020:0190  9b               WAIT
1020:0191  26dd879c04       FLD double ptr ES:[BX + 0x49c]
1020:0196  9b               WAIT
1020:0197  dc4ec0           FMUL double ptr [BP + -0x40]
1020:019a  9b               WAIT
1020:019b  dec1             FADDP
1020:019d  9b               WAIT
1020:019e  dd5ec8           FSTP double ptr [BP + -0x38]
1020:01a1  9b               WAIT
1020:01a2  26dd87ac04       FLD double ptr ES:[BX + 0x4ac]
1020:01a7  9b               WAIT
1020:01a8  dc4ef8           FMUL double ptr [BP + -0x8]
1020:01ab  9b               WAIT
1020:01ac  26dd87bc04       FLD double ptr ES:[BX + 0x4bc]
1020:01b1  9b               WAIT
1020:01b2  dc4ec0           FMUL double ptr [BP + -0x40]
1020:01b5  9b               WAIT
1020:01b6  dec1             FADDP
1020:01b8  9b               WAIT
1020:01b9  dd5ef0           FSTP double ptr [BP + -0x10]
1020:01bc  9b               WAIT
1020:01bd  dd46c8           FLD double ptr [BP + -0x38]
1020:01c0  9b               WAIT
1020:01c1  dc66e0           FSUB double ptr [BP + -0x20]
1020:01c4  9b               WAIT
1020:01c5  dd5ed8           FSTP double ptr [BP + -0x28]
1020:01c8  9b               WAIT
1020:01c9  d9ee             FLDZ
1020:01cb  9b               WAIT
1020:01cc  dc56d8           FCOM double ptr [BP + -0x28]
1020:01cf  9b               WAIT
1020:01d0  ddd8             FSTP ST0
1020:01d2  9bdfe0           FSTSW AX
1020:01d5  9e               SAHF
1020:01d6  7510             JNZ 0x1020:01e8
1020:01d8  8d7ed0           LEA DI,[BP + -0x30]
1020:01db  be3611           MOV SI,0x1136
1020:01de  8cd0             MOV AX,SS
1020:01e0  8ec0             MOV ES,AX
1020:01e2  66a5             MOVSD ES:DI,SI
1020:01e4  66a5             MOVSD ES:DI,SI
1020:01e6  eb12             JMP 0x1020:01fa
LAB_1020_01e8:
1020:01e8  9b               WAIT
1020:01e9  dd46b8           FLD double ptr [BP + -0x48]
1020:01ec  9b               WAIT
1020:01ed  dc66e0           FSUB double ptr [BP + -0x20]
1020:01f0  9b               WAIT
1020:01f1  dc76d8           FDIV double ptr [BP + -0x28]
1020:01f4  9b               WAIT
1020:01f5  dd5ed0           FSTP double ptr [BP + -0x30]
1020:01f8  90               NOP
1020:01f9  9b               WAIT
LAB_1020_01fa:
1020:01fa  c45e06           LES BX,[BP + 0x6]
1020:01fd  2683bfce0400     CMP word ptr ES:[BX + 0x4ce],0x0
1020:0203  7456             JZ 0x1020:025b
1020:0205  9b               WAIT
1020:0206  26dd87c404       FLD double ptr ES:[BX + 0x4c4]
1020:020b  9b               WAIT
1020:020c  26dd87b404       FLD double ptr ES:[BX + 0x4b4]
1020:0211  9b               WAIT
1020:0212  dd569e           FST double ptr [BP + -0x62]
1020:0215  9b               WAIT
1020:0216  dee9             FSUBP
1020:0218  9b               WAIT
1020:0219  dc4ef8           FMUL double ptr [BP + -0x8]
1020:021c  9b               WAIT
1020:021d  dc469e           FADD double ptr [BP + -0x62]
1020:0220  9b               WAIT
1020:0221  dd5ee8           FSTP double ptr [BP + -0x18]
1020:0224  9b               WAIT
1020:0225  dd46e8           FLD double ptr [BP + -0x18]
1020:0228  9adb130010       CALLF 0x1000:13db
1020:022d  c45e06           LES BX,[BP + 0x6]
1020:0230  9b               WAIT
1020:0231  26dd87ac04       FLD double ptr ES:[BX + 0x4ac]
1020:0236  9b               WAIT
1020:0237  dd5696           FST double ptr [BP + -0x6a]
1020:023a  9b               WAIT
1020:023b  dee9             FSUBP
1020:023d  9b               WAIT
1020:023e  26dd87bc04       FLD double ptr ES:[BX + 0x4bc]
1020:0243  9b               WAIT
1020:0244  dc6696           FSUB double ptr [BP + -0x6a]
1020:0247  9b               WAIT
1020:0248  def9             FDIVP
1020:024a  9b               WAIT
1020:024b  dd5ef8           FSTP double ptr [BP + -0x8]
1020:024e  9b               WAIT
1020:024f  d9e8             FLD1
1020:0251  9b               WAIT
1020:0252  dc66f8           FSUB double ptr [BP + -0x8]
1020:0255  9b               WAIT
1020:0256  dd5ec0           FSTP double ptr [BP + -0x40]
1020:0259  90               NOP
1020:025a  9b               WAIT
LAB_1020_025b:
1020:025b  81c32862         ADD BX,0x6228
1020:025f  8b760a           MOV SI,word ptr [BP + 0xa]
1020:0262  c1e603           SHL SI,0x3
1020:0265  897694           MOV word ptr [BP + -0x6c],SI
1020:0268  9b               WAIT
1020:0269  26dd00           FLD double ptr ES:[BX + SI]
1020:026c  9b               WAIT
1020:026d  dc4ef0           FMUL double ptr [BP + -0x10]
1020:0270  9b               WAIT
1020:0271  dd5ef0           FSTP double ptr [BP + -0x10]
1020:0274  9b               WAIT
1020:0275  d9ee             FLDZ
1020:0277  9b               WAIT
1020:0278  dc56f0           FCOM double ptr [BP + -0x10]
1020:027b  9b               WAIT
1020:027c  ddd8             FSTP ST0
1020:027e  9bdfe0           FSTSW AX
1020:0281  9e               SAHF
1020:0282  760e             JBE 0x1020:0292
1020:0284  8d7ef0           LEA DI,[BP + -0x10]
1020:0287  be2611           MOV SI,0x1126
1020:028a  8cd0             MOV AX,SS
1020:028c  8ec0             MOV ES,AX
1020:028e  66a5             MOVSD ES:DI,SI
1020:0290  66a5             MOVSD ES:DI,SI
LAB_1020_0292:
1020:0292  9b               WAIT
1020:0293  dd062e11         FLD double ptr [0x112e]
1020:0297  9b               WAIT
1020:0298  dc56f0           FCOM double ptr [BP + -0x10]
1020:029b  9b               WAIT
1020:029c  ddd8             FSTP ST0
1020:029e  9bdfe0           FSTSW AX
1020:02a1  9e               SAHF
1020:02a2  730e             JNC 0x1020:02b2
1020:02a4  8d7ef0           LEA DI,[BP + -0x10]
1020:02a7  be2e11           MOV SI,0x112e
1020:02aa  8cd0             MOV AX,SS
1020:02ac  8ec0             MOV ES,AX
1020:02ae  66a5             MOVSD ES:DI,SI
1020:02b0  66a5             MOVSD ES:DI,SI
LAB_1020_02b2:
1020:02b2  c45e06           LES BX,[BP + 0x6]
1020:02b5  9b               WAIT
1020:02b6  26dd876c04       FLD double ptr ES:[BX + 0x46c]
1020:02bb  9b               WAIT
1020:02bc  dc4ed0           FMUL double ptr [BP + -0x30]
1020:02bf  9b               WAIT
1020:02c0  dd5eb8           FSTP double ptr [BP + -0x48]
1020:02c3  9b               WAIT
1020:02c4  26dd877404       FLD double ptr ES:[BX + 0x474]
1020:02c9  9b               WAIT
1020:02ca  dc4ec0           FMUL double ptr [BP + -0x40]
1020:02cd  9b               WAIT
1020:02ce  dd5ee8           FSTP double ptr [BP + -0x18]
1020:02d1  90               NOP
1020:02d2  9b               WAIT
1020:02d3  035e94           ADD BX,word ptr [BP + -0x6c]
1020:02d6  8bc3             MOV AX,BX
1020:02d8  8cc2             MOV DX,ES
1020:02da  8dbfa85b         LEA DI,[BX + 0x5ba8]
1020:02de  8d76b8           LEA SI,[BP + -0x48]
1020:02e1  66a5             MOVSD ES:DI,SI
1020:02e3  66a5             MOVSD ES:DI,SI
1020:02e5  8bd8             MOV BX,AX
1020:02e7  8dbfe85e         LEA DI,[BX + 0x5ee8]
1020:02eb  8d76e8           LEA SI,[BP + -0x18]
1020:02ee  66a5             MOVSD ES:DI,SI
1020:02f0  66a5             MOVSD ES:DI,SI
1020:02f2  9b               WAIT
1020:02f3  dd46b8           FLD double ptr [BP + -0x48]
1020:02f6  9ae0130010       CALLF 0x1000:13e0
1020:02fb  8b5eae           MOV BX,word ptr [BP + -0x52]
1020:02fe  035e06           ADD BX,word ptr [BP + 0x6]
1020:0301  8e4608           MOV ES,word ptr [BP + 0x8]
1020:0304  2689872855       MOV word ptr ES:[BX + 0x5528],AX
1020:0309  2689972a55       MOV word ptr ES:[BX + 0x552a],DX
1020:030e  9b               WAIT
1020:030f  dd46e8           FLD double ptr [BP + -0x18]
1020:0312  8bf3             MOV SI,BX
1020:0314  8cc7             MOV DI,ES
1020:0316  9ae0130010       CALLF 0x1000:13e0
1020:031b  8ec7             MOV ES,DI
1020:031d  268984c856       MOV word ptr ES:[SI + 0x56c8],AX
1020:0322  268994ca56       MOV word ptr ES:[SI + 0x56ca],DX
1020:0327  9b               WAIT
1020:0328  dd46f0           FLD double ptr [BP + -0x10]
1020:032b  9ae0130010       CALLF 0x1000:13e0
1020:0330  8ec7             MOV ES,DI
1020:0332  268984e86b       MOV word ptr ES:[SI + 0x6be8],AX
1020:0337  268994ea6b       MOV word ptr ES:[SI + 0x6bea],DX
LAB_1020_033c:
1020:033c  b80100           MOV AX,0x1
1020:033f  5e               POP SI
1020:0340  5f               POP DI
1020:0341  c9               LEAVE
1020:0342  ca0600           RETF 0x6

; ==== anim_UpdatePath ====
1020:0346  c8580000         ENTER 0x58,0x0
1020:034a  57               PUSH DI
1020:034b  56               PUSH SI
1020:034c  c746f4ffff       MOV word ptr [BP + -0xc],0xffff
1020:0351  c45e06           LES BX,[BP + 0x6]
1020:0354  268b87d004       MOV AX,word ptr ES:[BX + 0x4d0]
1020:0359  268b97d204       MOV DX,word ptr ES:[BX + 0x4d2]
1020:035e  81c3088e         ADD BX,0x8e08
1020:0362  8b760a           MOV SI,word ptr [BP + 0xa]
1020:0365  c1e602           SHL SI,0x2
1020:0368  8976b6           MOV word ptr [BP + -0x4a],SI
1020:036b  262b00           SUB AX,word ptr ES:[BX + SI]
1020:036e  261b5002         SBB DX,word ptr ES:[BX + SI + 0x2]
1020:0372  8946f0           MOV word ptr [BP + -0x10],AX
1020:0375  8956f2           MOV word ptr [BP + -0xe],DX
1020:0378  0bd2             OR DX,DX
1020:037a  0f8c1601         JL 0x1020:0494
1020:037e  8b5e06           MOV BX,word ptr [BP + 0x6]
1020:0381  81eb5870         SUB BX,0x7058
1020:0385  66268b00         MOV EAX,dword ptr ES:[BX + SI]
1020:0389  668946b2         MOV dword ptr [BP + -0x4e],EAX
1020:038d  8b56b4           MOV DX,word ptr [BP + -0x4c]
1020:0390  663b46f0         CMP EAX,dword ptr [BP + -0x10]
1020:0394  0f8efc00         JLE 0x1020:0494
1020:0398  9b               WAIT
1020:0399  db46f0           FILD dword ptr [BP + -0x10]
1020:039c  9b               WAIT
1020:039d  da76b2           FIDIV dword ptr [BP + -0x4e]
1020:03a0  9b               WAIT
1020:03a1  dd5ed8           FSTP double ptr [BP + -0x28]
1020:03a4  9b               WAIT
1020:03a5  d9e8             FLD1
1020:03a7  9b               WAIT
1020:03a8  dc66d8           FSUB double ptr [BP + -0x28]
1020:03ab  9b               WAIT
1020:03ac  dd5ed0           FSTP double ptr [BP + -0x30]
1020:03af  90               NOP
1020:03b0  9b               WAIT
1020:03b1  8b5e06           MOV BX,word ptr [BP + 0x6]
1020:03b4  81eb187a         SUB BX,0x7a18
1020:03b8  9b               WAIT
1020:03b9  26db00           FILD dword ptr ES:[BX + SI]
1020:03bc  9b               WAIT
1020:03bd  dd5ee8           FSTP double ptr [BP + -0x18]
1020:03c0  90               NOP
1020:03c1  9b               WAIT
1020:03c2  8b5e06           MOV BX,word ptr [BP + 0x6]
1020:03c5  81eb0876         SUB BX,0x7608
1020:03c9  9b               WAIT
1020:03ca  26db00           FILD dword ptr ES:[BX + SI]
1020:03cd  9b               WAIT
1020:03ce  dd5ee0           FSTP double ptr [BP + -0x20]
1020:03d1  9b               WAIT
1020:03d2  dd46d0           FLD double ptr [BP + -0x30]
1020:03d5  9b               WAIT
1020:03d6  dc4ee8           FMUL double ptr [BP + -0x18]
1020:03d9  9b               WAIT
1020:03da  dd46d8           FLD double ptr [BP + -0x28]
1020:03dd  9b               WAIT
1020:03de  dc4ee0           FMUL double ptr [BP + -0x20]
1020:03e1  9b               WAIT
1020:03e2  dec1             FADDP
1020:03e4  9b               WAIT
1020:03e5  dd5ec0           FSTP double ptr [BP + -0x40]
1020:03e8  9b               WAIT
1020:03e9  dd46c0           FLD double ptr [BP + -0x40]
1020:03ec  9ae0130010       CALLF 0x1000:13e0
1020:03f1  8946fc           MOV word ptr [BP + -0x4],AX
1020:03f4  8956fe           MOV word ptr [BP + -0x2],DX
1020:03f7  c45e06           LES BX,[BP + 0x6]
1020:03fa  81eb7878         SUB BX,0x7878
1020:03fe  9b               WAIT
1020:03ff  26db00           FILD dword ptr ES:[BX + SI]
1020:0402  9b               WAIT
1020:0403  dd5ee8           FSTP double ptr [BP + -0x18]
1020:0406  90               NOP
1020:0407  9b               WAIT
1020:0408  8b5e06           MOV BX,word ptr [BP + 0x6]
1020:040b  81eb6874         SUB BX,0x7468
1020:040f  9b               WAIT
1020:0410  26db00           FILD dword ptr ES:[BX + SI]
1020:0413  9b               WAIT
1020:0414  dd5ee0           FSTP double ptr [BP + -0x20]
1020:0417  9b               WAIT
1020:0418  dd46d0           FLD double ptr [BP + -0x30]
1020:041b  9b               WAIT
1020:041c  dc4ee8           FMUL double ptr [BP + -0x18]
1020:041f  9b               WAIT
1020:0420  dd46d8           FLD double ptr [BP + -0x28]
1020:0423  9b               WAIT
1020:0424  dc4ee0           FMUL double ptr [BP + -0x20]
1020:0427  9b               WAIT
1020:0428  dec1             FADDP
1020:042a  9b               WAIT
1020:042b  dd5eb8           FSTP double ptr [BP + -0x48]
1020:042e  9b               WAIT
1020:042f  dd46b8           FLD double ptr [BP + -0x48]
1020:0432  9ae0130010       CALLF 0x1000:13e0
1020:0437  8946f8           MOV word ptr [BP + -0x8],AX
1020:043a  8956fa           MOV word ptr [BP + -0x6],DX
1020:043d  c45e06           LES BX,[BP + 0x6]
1020:0440  81ebd876         SUB BX,0x76d8
1020:0444  8b760a           MOV SI,word ptr [BP + 0xa]
1020:0447  03f6             ADD SI,SI
1020:0449  9b               WAIT
1020:044a  26df00           FILD word ptr ES:[BX + SI]
1020:044d  9b               WAIT
1020:044e  dd5ee8           FSTP double ptr [BP + -0x18]
1020:0451  90               NOP
1020:0452  9b               WAIT
1020:0453  8b5e06           MOV BX,word ptr [BP + 0x6]
1020:0456  81ebc872         SUB BX,0x72c8
1020:045a  9b               WAIT
1020:045b  26df00           FILD word ptr ES:[BX + SI]
1020:045e  9b               WAIT
1020:045f  dd5ee0           FSTP double ptr [BP + -0x20]
1020:0462  9b               WAIT
1020:0463  dd46d0           FLD double ptr [BP + -0x30]
1020:0466  9b               WAIT
1020:0467  dc4ee8           FMUL double ptr [BP + -0x18]
1020:046a  9b               WAIT
1020:046b  dd46d8           FLD double ptr [BP + -0x28]
1020:046e  9b               WAIT
1020:046f  dc4ee0           FMUL double ptr [BP + -0x20]
1020:0472  9b               WAIT
1020:0473  dec1             FADDP
1020:0475  9ae0130010       CALLF 0x1000:13e0
1020:047a  8946b0           MOV word ptr [BP + -0x50],AX
1020:047d  9b               WAIT
1020:047e  df46b0           FILD word ptr [BP + -0x50]
1020:0481  9b               WAIT
1020:0482  dd5ec8           FSTP double ptr [BP + -0x38]
1020:0485  9b               WAIT
1020:0486  dd46c8           FLD double ptr [BP + -0x38]
1020:0489  9ae0130010       CALLF 0x1000:13e0
1020:048e  8946f6           MOV word ptr [BP + -0xa],AX
1020:0491  eb6e             JMP 0x1020:0501
LAB_1020_0494:
1020:0494  8b5e06           MOV BX,word ptr [BP + 0x6]
1020:0497  81eb0876         SUB BX,0x7608
1020:049b  66268b00         MOV EAX,dword ptr ES:[BX + SI]
1020:049f  268b5002         MOV DX,word ptr ES:[BX + SI + 0x2]
1020:04a3  668946fc         MOV dword ptr [BP + -0x4],EAX
1020:04a7  8b5e06           MOV BX,word ptr [BP + 0x6]
1020:04aa  81eb6874         SUB BX,0x7468
1020:04ae  66268b08         MOV ECX,dword ptr ES:[BX + SI]
1020:04b2  268b7802         MOV DI,word ptr ES:[BX + SI + 0x2]
1020:04b6  66894ef8         MOV dword ptr [BP + -0x8],ECX
1020:04ba  8b5e06           MOV BX,word ptr [BP + 0x6]
1020:04bd  81ebc872         SUB BX,0x72c8
1020:04c1  8b760a           MOV SI,word ptr [BP + 0xa]
1020:04c4  03f6             ADD SI,SI
1020:04c6  8946ac           MOV word ptr [BP + -0x54],AX
1020:04c9  8956ae           MOV word ptr [BP + -0x52],DX
1020:04cc  268b00           MOV AX,word ptr ES:[BX + SI]
1020:04cf  8946f6           MOV word ptr [BP + -0xa],AX
1020:04d2  9b               WAIT
1020:04d3  db46ac           FILD dword ptr [BP + -0x54]
1020:04d6  9b               WAIT
1020:04d7  dd5ec0           FSTP double ptr [BP + -0x40]
1020:04da  90               NOP
1020:04db  9b               WAIT
1020:04dc  897eaa           MOV word ptr [BP + -0x56],DI
1020:04df  894ea8           MOV word ptr [BP + -0x58],CX
1020:04e2  9b               WAIT
1020:04e3  db46a8           FILD dword ptr [BP + -0x58]
1020:04e6  9b               WAIT
1020:04e7  dd5eb8           FSTP double ptr [BP + -0x48]
1020:04ea  90               NOP
1020:04eb  9b               WAIT
1020:04ec  8b5e06           MOV BX,word ptr [BP + 0x6]
1020:04ef  81c3a84e         ADD BX,0x4ea8
1020:04f3  268b00           MOV AX,word ptr ES:[BX + SI]
1020:04f6  8b5e06           MOV BX,word ptr [BP + 0x6]
1020:04f9  80e4bf           AND AH,0xbf
1020:04fc  268980a84e       MOV word ptr ES:[BX + SI + 0x4ea8],AX
LAB_1020_0501:
1020:0501  668b46fc         MOV EAX,dword ptr [BP + -0x4]
1020:0505  c45e06           LES BX,[BP + 0x6]
1020:0508  81c32855         ADD BX,0x5528
1020:050c  8b76b6           MOV SI,word ptr [BP + -0x4a]
1020:050f  66263900         CMP dword ptr ES:[BX + SI],EAX
1020:0513  7525             JNZ 0x1020:053a
1020:0515  668b46f8         MOV EAX,dword ptr [BP + -0x8]
1020:0519  8b5e06           MOV BX,word ptr [BP + 0x6]
1020:051c  81c3c856         ADD BX,0x56c8
1020:0520  66263900         CMP dword ptr ES:[BX + SI],EAX
1020:0524  7514             JNZ 0x1020:053a
1020:0526  8b46f6           MOV AX,word ptr [BP + -0xa]
1020:0529  8b5e06           MOV BX,word ptr [BP + 0x6]
1020:052c  81c35854         ADD BX,0x5458
1020:0530  8b760a           MOV SI,word ptr [BP + 0xa]
1020:0533  03f6             ADD SI,SI
1020:0535  263900           CMP word ptr ES:[BX + SI],AX
1020:0538  7452             JZ 0x1020:058c
LAB_1020_053a:
1020:053a  8b5e0a           MOV BX,word ptr [BP + 0xa]
1020:053d  c1e303           SHL BX,0x3
1020:0540  035e06           ADD BX,word ptr [BP + 0x6]
1020:0543  8bc3             MOV AX,BX
1020:0545  8dbfa85b         LEA DI,[BX + 0x5ba8]
1020:0549  8d76c0           LEA SI,[BP + -0x40]
1020:054c  66a5             MOVSD ES:DI,SI
1020:054e  66a5             MOVSD ES:DI,SI
1020:0550  8bd8             MOV BX,AX
1020:0552  8dbfe85e         LEA DI,[BX + 0x5ee8]
1020:0556  8d76b8           LEA SI,[BP + -0x48]
1020:0559  66a5             MOVSD ES:DI,SI
1020:055b  66a5             MOVSD ES:DI,SI
1020:055d  668b46fc         MOV EAX,dword ptr [BP + -0x4]
1020:0561  8b5eb6           MOV BX,word ptr [BP + -0x4a]
1020:0564  035e06           ADD BX,word ptr [BP + 0x6]
1020:0567  662689872855     MOV dword ptr ES:[BX + 0x5528],EAX
1020:056d  668b46f8         MOV EAX,dword ptr [BP + -0x8]
1020:0571  66268987c856     MOV dword ptr ES:[BX + 0x56c8],EAX
1020:0577  8b46f6           MOV AX,word ptr [BP + -0xa]
1020:057a  8b760a           MOV SI,word ptr [BP + 0xa]
1020:057d  03f6             ADD SI,SI
1020:057f  c45e06           LES BX,[BP + 0x6]
1020:0582  2689805854       MOV word ptr ES:[BX + SI + 0x5458],AX
1020:0587  c746f40100       MOV word ptr [BP + -0xc],0x1
LAB_1020_058c:
1020:058c  8b46f4           MOV AX,word ptr [BP + -0xc]
1020:058f  5e               POP SI
1020:0590  5f               POP DI
1020:0591  c9               LEAVE
1020:0592  ca0600           RETF 0x6

; ==== anim_NextFrame ====
1020:0596  c8120000         ENTER 0x12,0x0
1020:059a  57               PUSH DI
1020:059b  56               PUSH SI
1020:059c  c47e06           LES DI,[BP + 0x6]
1020:059f  8b760c           MOV SI,word ptr [BP + 0xc]
1020:05a2  8bc6             MOV AX,SI
1020:05a4  03c6             ADD AX,SI
1020:05a6  8946f4           MOV word ptr [BP + -0xc],AX
1020:05a9  8d9d8894         LEA BX,[DI + 0x9488]
1020:05ad  03d8             ADD BX,AX
1020:05af  268b07           MOV AX,word ptr ES:[BX]
1020:05b2  8946f6           MOV word ptr [BP + -0xa],AX
1020:05b5  0bc0             OR AX,AX
1020:05b7  0f84da00         JZ 0x1020:0695
1020:05bb  8d9d389a         LEA BX,[DI + 0x9a38]
1020:05bf  035ef4           ADD BX,word ptr [BP + -0xc]
1020:05c2  263907           CMP word ptr ES:[BX],AX
1020:05c5  7413             JZ 0x1020:05da
1020:05c7  8bdf             MOV BX,DI
1020:05c9  035ef4           ADD BX,word ptr [BP + -0xc]
1020:05cc  268987389a       MOV word ptr ES:[BX + 0x9a38],AX
1020:05d1  c746fc0000       MOV word ptr [BP + -0x4],0x0
1020:05d6  e9b900           JMP 0x1020:0692
LAB_1020_05da:
1020:05da  8d9db893         LEA BX,[DI + 0x93b8]
1020:05de  035ef4           ADD BX,word ptr [BP + -0xc]
1020:05e1  268b07           MOV AX,word ptr ES:[BX]
1020:05e4  8946f2           MOV word ptr [BP + -0xe],AX
1020:05e7  8946fa           MOV word ptr [BP + -0x6],AX
1020:05ea  8b4e0a           MOV CX,word ptr [BP + 0xa]
1020:05ed  894efc           MOV word ptr [BP + -0x4],CX
1020:05f0  8d9d8894         LEA BX,[DI + 0x9488]
1020:05f4  035ef4           ADD BX,word ptr [BP + -0xc]
1020:05f7  268b0f           MOV CX,word ptr ES:[BX]
1020:05fa  8d9d4891         LEA BX,[DI + 0x9148]
1020:05fe  035ef4           ADD BX,word ptr [BP + -0xc]
1020:0601  268b17           MOV DX,word ptr ES:[BX]
1020:0604  8d9d5895         LEA BX,[DI + 0x9558]
1020:0608  035ef4           ADD BX,word ptr [BP + -0xc]
1020:060b  268b07           MOV AX,word ptr ES:[BX]
1020:060e  8bda             MOV BX,DX
1020:0610  f7eb             IMUL BX
1020:0612  03c1             ADD AX,CX
1020:0614  f76ef2           IMUL word ptr [BP + -0xe]
1020:0617  8946f0           MOV word ptr [BP + -0x10],AX
1020:061a  8d9de892         LEA BX,[DI + 0x92e8]
1020:061e  035ef4           ADD BX,word ptr [BP + -0xc]
1020:0621  268b07           MOV AX,word ptr ES:[BX]
1020:0624  8946ee           MOV word ptr [BP + -0x12],AX
1020:0627  8b56f8           MOV DX,word ptr [BP + -0x8]
LAB_1020_062a:
1020:062a  ff46fc           INC word ptr [BP + -0x4]
1020:062d  7855             JS 0x1020:0684
1020:062f  8b46fc           MOV AX,word ptr [BP + -0x4]
1020:0632  3946fa           CMP word ptr [BP + -0x6],AX
1020:0635  7e4d             JLE 0x1020:0684
1020:0637  837ef600         CMP word ptr [BP + -0xa],0x0
1020:063b  7505             JNZ 0x1020:0642
1020:063d  33d2             XOR DX,DX
1020:063f  eb48             JMP 0x1020:0689
LAB_1020_0642:
1020:0642  8bc6             MOV AX,SI
1020:0644  c1e002           SHL AX,0x2
1020:0647  8bdf             MOV BX,DI
1020:0649  8e4608           MOV ES,word ptr [BP + 0x8]
1020:064c  81eb485f         SUB BX,0x5f48
1020:0650  03d8             ADD BX,AX
1020:0652  8b46f0           MOV AX,word ptr [BP + -0x10]
1020:0655  0346fc           ADD AX,word ptr [BP + -0x4]
1020:0658  99               CWD
1020:0659  03c0             ADD AX,AX
1020:065b  13d2             ADC DX,DX
1020:065d  260307           ADD AX,word ptr ES:[BX]
1020:0660  83d200           ADC DX,0x0
1020:0663  b96800           MOV CX,0x68
1020:0666  d3e2             SHL DX,CL
1020:0668  26035702         ADD DX,word ptr ES:[BX + 0x2]
1020:066c  8bd8             MOV BX,AX
1020:066e  8ec2             MOV ES,DX
1020:0670  268b07           MOV AX,word ptr ES:[BX]
1020:0673  0bc0             OR AX,AX
1020:0675  7c09             JL 0x1020:0680
1020:0677  3946ee           CMP word ptr [BP + -0x12],AX
1020:067a  7e04             JLE 0x1020:0680
1020:067c  8bd0             MOV DX,AX
1020:067e  eb02             JMP 0x1020:0682
LAB_1020_0680:
1020:0680  33d2             XOR DX,DX
LAB_1020_0682:
1020:0682  eb05             JMP 0x1020:0689
LAB_1020_0684:
1020:0684  c746fc0000       MOV word ptr [BP + -0x4],0x0
LAB_1020_0689:
1020:0689  0bd2             OR DX,DX
1020:068b  7505             JNZ 0x1020:0692
1020:068d  3956fc           CMP word ptr [BP + -0x4],DX
1020:0690  7598             JNZ 0x1020:062a
LAB_1020_0692:
1020:0692  8b46fc           MOV AX,word ptr [BP + -0x4]
LAB_1020_0695:
1020:0695  5e               POP SI
1020:0696  5f               POP DI
1020:0697  c9               LEAVE
1020:0698  ca0800           RETF 0x8

; ==== anim_Step ====
1020:069c  c8600000         ENTER 0x60,0x0
1020:06a0  57               PUSH DI
1020:06a1  56               PUSH SI
1020:06a2  c47606           LES SI,[BP + 0x6]
1020:06a5  2683bc040500     CMP word ptr ES:[SI + 0x504],0x0
1020:06ab  0f841f07         JZ 0x1020:0dce
1020:06af  8b7e0a           MOV DI,word ptr [BP + 0xa]
1020:06b2  0bff             OR DI,DI
1020:06b4  0f8c1607         JL 0x1020:0dce
1020:06b8  83ff68           CMP DI,0x68
1020:06bb  0f8d0f07         JGE 0x1020:0dce
1020:06bf  8bde             MOV BX,SI
1020:06c1  8bc7             MOV AX,DI
1020:06c3  03c7             ADD AX,DI
1020:06c5  8946e6           MOV word ptr [BP + -0x1a],AX
1020:06c8  03d8             ADD BX,AX
1020:06ca  26f687a84e04     TEST byte ptr ES:[BX + 0x4ea8],0x4
1020:06d0  750a             JNZ 0x1020:06dc
1020:06d2  b8ffff           MOV AX,0xffff
1020:06d5  5e               POP SI
1020:06d6  5f               POP DI
1020:06d7  c9               LEAVE
1020:06d8  ca0600           RETF 0x6
LAB_1020_06dc:
1020:06dc  33c0             XOR AX,AX
1020:06de  8946ea           MOV word ptr [BP + -0x16],AX
1020:06e1  8946ee           MOV word ptr [BP + -0x12],AX
1020:06e4  8946e8           MOV word ptr [BP + -0x18],AX
1020:06e7  c746ecffff       MOV word ptr [BP + -0x14],0xffff
1020:06ec  8d9c2896         LEA BX,[SI + 0x9628]
1020:06f0  035ee6           ADD BX,word ptr [BP + -0x1a]
1020:06f3  268b0f           MOV CX,word ptr ES:[BX]
1020:06f6  894ef6           MOV word ptr [BP + -0xa],CX
1020:06f9  8bde             MOV BX,SI
1020:06fb  035ee6           ADD BX,word ptr [BP + -0x1a]
1020:06fe  81eb786b         SUB BX,0x6b78
1020:0702  895ee2           MOV word ptr [BP + -0x1e],BX
1020:0705  8c46e4           MOV word ptr [BP + -0x1c],ES
1020:0708  263907           CMP word ptr ES:[BX],AX
1020:070b  7507             JNZ 0x1020:0714
1020:070d  33c9             XOR CX,CX
1020:070f  e98100           JMP 0x1020:0793
LAB_1020_0714:
1020:0714  8bc7             MOV AX,DI
1020:0716  c1e002           SHL AX,0x2
1020:0719  8d9cb8a0         LEA BX,[SI + 0xa0b8]
1020:071d  03d8             ADD BX,AX
1020:071f  268b07           MOV AX,word ptr ES:[BX]
1020:0722  268b5702         MOV DX,word ptr ES:[BX + 0x2]
1020:0726  8d9cb893         LEA BX,[SI + 0x93b8]
1020:072a  035ee6           ADD BX,word ptr [BP + -0x1a]
1020:072d  268b0f           MOV CX,word ptr ES:[BX]
1020:0730  8d9c4891         LEA BX,[SI + 0x9148]
1020:0734  035ee6           ADD BX,word ptr [BP + -0x1a]
1020:0737  50               PUSH AX
1020:0738  268b07           MOV AX,word ptr ES:[BX]
1020:073b  8946e0           MOV word ptr [BP + -0x20],AX
1020:073e  58               POP AX
1020:073f  8d9c5895         LEA BX,[SI + 0x9558]
1020:0743  035ee6           ADD BX,word ptr [BP + -0x1a]
1020:0746  8946dc           MOV word ptr [BP + -0x24],AX
1020:0749  8956de           MOV word ptr [BP + -0x22],DX
1020:074c  268b07           MOV AX,word ptr ES:[BX]
1020:074f  f76ee0           IMUL word ptr [BP + -0x20]
1020:0752  c45ee2           LES BX,[BP + -0x1e]
1020:0755  260307           ADD AX,word ptr ES:[BX]
1020:0758  f7e9             IMUL CX
1020:075a  0346f6           ADD AX,word ptr [BP + -0xa]
1020:075d  99               CWD
1020:075e  03c0             ADD AX,AX
1020:0760  13d2             ADC DX,DX
1020:0762  0346dc           ADD AX,word ptr [BP + -0x24]
1020:0765  83d200           ADC DX,0x0
1020:0768  b96800           MOV CX,0x68
1020:076b  d3e2             SHL DX,CL
1020:076d  0356de           ADD DX,word ptr [BP + -0x22]
1020:0770  8bd8             MOV BX,AX
1020:0772  8ec2             MOV ES,DX
1020:0774  268b07           MOV AX,word ptr ES:[BX]
1020:0777  8946fe           MOV word ptr [BP + -0x2],AX
1020:077a  0bc0             OR AX,AX
1020:077c  7c11             JL 0x1020:078f
1020:077e  8bde             MOV BX,SI
1020:0780  8e4608           MOV ES,word ptr [BP + 0x8]
1020:0783  81eb186d         SUB BX,0x6d18
1020:0787  035ee6           ADD BX,word ptr [BP + -0x1a]
1020:078a  263907           CMP word ptr ES:[BX],AX
1020:078d  7f39             JG 0x1020:07c8
LAB_1020_078f:
1020:078f  33d2             XOR DX,DX
LAB_1020_0791:
1020:0791  8bca             MOV CX,DX
LAB_1020_0793:
1020:0793  894ef0           MOV word ptr [BP + -0x10],CX
1020:0796  0bc9             OR CX,CX
1020:0798  0f85b500         JNZ 0x1020:0851
1020:079c  c45ee2           LES BX,[BP + -0x1e]
1020:079f  26390f           CMP word ptr ES:[BX],CX
1020:07a2  0f84ab00         JZ 0x1020:0851
1020:07a6  57               PUSH DI
1020:07a7  ff76f6           PUSH word ptr [BP + -0xa]
1020:07aa  ff7608           PUSH word ptr [BP + 0x8]
1020:07ad  56               PUSH SI
1020:07ae  9a96052010       CALLF 0x1020:0596
1020:07b3  8946f6           MOV word ptr [BP + -0xa],AX
1020:07b6  c45ee2           LES BX,[BP + -0x1e]
1020:07b9  26833f00         CMP word ptr ES:[BX],0x0
1020:07bd  750d             JNZ 0x1020:07cc
1020:07bf  c746f00000       MOV word ptr [BP + -0x10],0x0
1020:07c4  e98a00           JMP 0x1020:0851
LAB_1020_07c8:
1020:07c8  8bd0             MOV DX,AX
1020:07ca  ebc5             JMP 0x1020:0791
LAB_1020_07cc:
1020:07cc  8bc7             MOV AX,DI
1020:07ce  c1e002           SHL AX,0x2
1020:07d1  8bde             MOV BX,SI
1020:07d3  8e4608           MOV ES,word ptr [BP + 0x8]
1020:07d6  81c3b8a0         ADD BX,0xa0b8
1020:07da  03d8             ADD BX,AX
1020:07dc  268b07           MOV AX,word ptr ES:[BX]
1020:07df  268b5702         MOV DX,word ptr ES:[BX + 0x2]
1020:07e3  8d9cb893         LEA BX,[SI + 0x93b8]
1020:07e7  035ee6           ADD BX,word ptr [BP + -0x1a]
1020:07ea  268b0f           MOV CX,word ptr ES:[BX]
1020:07ed  8d9c4891         LEA BX,[SI + 0x9148]
1020:07f1  035ee6           ADD BX,word ptr [BP + -0x1a]
1020:07f4  50               PUSH AX
1020:07f5  268b07           MOV AX,word ptr ES:[BX]
1020:07f8  8946da           MOV word ptr [BP + -0x26],AX
1020:07fb  58               POP AX
1020:07fc  8d9c5895         LEA BX,[SI + 0x9558]
1020:0800  035ee6           ADD BX,word ptr [BP + -0x1a]
1020:0803  8946d6           MOV word ptr [BP + -0x2a],AX
1020:0806  8956d8           MOV word ptr [BP + -0x28],DX
1020:0809  268b07           MOV AX,word ptr ES:[BX]
1020:080c  f76eda           IMUL word ptr [BP + -0x26]
1020:080f  c45ee2           LES BX,[BP + -0x1e]
1020:0812  260307           ADD AX,word ptr ES:[BX]
1020:0815  f7e9             IMUL CX
1020:0817  0346f6           ADD AX,word ptr [BP + -0xa]
1020:081a  99               CWD
1020:081b  03c0             ADD AX,AX
1020:081d  13d2             ADC DX,DX
1020:081f  0346d6           ADD AX,word ptr [BP + -0x2a]
1020:0822  83d200           ADC DX,0x0
1020:0825  b96800           MOV CX,0x68
1020:0828  d3e2             SHL DX,CL
1020:082a  0356d8           ADD DX,word ptr [BP + -0x28]
1020:082d  8bd8             MOV BX,AX
1020:082f  8ec2             MOV ES,DX
1020:0831  268b07           MOV AX,word ptr ES:[BX]
1020:0834  8946fe           MOV word ptr [BP + -0x2],AX
1020:0837  0bc0             OR AX,AX
1020:0839  7c11             JL 0x1020:084c
1020:083b  8bde             MOV BX,SI
1020:083d  8e4608           MOV ES,word ptr [BP + 0x8]
1020:0840  81eb186d         SUB BX,0x6d18
1020:0844  035ee6           ADD BX,word ptr [BP + -0x1a]
1020:0847  263907           CMP word ptr ES:[BX],AX
1020:084a  7f18             JG 0x1020:0864
LAB_1020_084c:
1020:084c  33d2             XOR DX,DX
LAB_1020_084e:
1020:084e  8956f0           MOV word ptr [BP + -0x10],DX
LAB_1020_0851:
1020:0851  c45ee2           LES BX,[BP + -0x1e]
1020:0854  26833f00         CMP word ptr ES:[BX],0x0
1020:0858  750e             JNZ 0x1020:0868
1020:085a  662bc0           SUB EAX,EAX
1020:085d  668946f2         MOV dword ptr [BP + -0xe],EAX
1020:0861  eb58             JMP 0x1020:08bb
LAB_1020_0864:
1020:0864  8bd0             MOV DX,AX
1020:0866  ebe6             JMP 0x1020:084e
LAB_1020_0868:
1020:0868  8bc7             MOV AX,DI
1020:086a  c1e002           SHL AX,0x2
1020:086d  8bde             MOV BX,SI
1020:086f  8e4608           MOV ES,word ptr [BP + 0x8]
1020:0872  81c3189f         ADD BX,0x9f18
1020:0876  03d8             ADD BX,AX
1020:0878  268b07           MOV AX,word ptr ES:[BX]
1020:087b  268b5702         MOV DX,word ptr ES:[BX + 0x2]
1020:087f  c45ee2           LES BX,[BP + -0x1e]
1020:0882  8bc8             MOV CX,AX
1020:0884  268b07           MOV AX,word ptr ES:[BX]
1020:0887  8bde             MOV BX,SI
1020:0889  8e4608           MOV ES,word ptr [BP + 0x8]
1020:088c  81eb486c         SUB BX,0x6c48
1020:0890  035ee6           ADD BX,word ptr [BP + -0x1a]
1020:0893  8956d4           MOV word ptr [BP + -0x2c],DX
1020:0896  26f72f           IMUL word ptr ES:[BX]
1020:0899  0346f6           ADD AX,word ptr [BP + -0xa]
1020:089c  99               CWD
1020:089d  03c0             ADD AX,AX
1020:089f  13d2             ADC DX,DX
1020:08a1  03c1             ADD AX,CX
1020:08a3  83d200           ADC DX,0x0
1020:08a6  b96800           MOV CX,0x68
1020:08a9  d3e2             SHL DX,CL
1020:08ab  0356d4           ADD DX,word ptr [BP + -0x2c]
1020:08ae  8bd8             MOV BX,AX
1020:08b0  8ec2             MOV ES,DX
1020:08b2  66260fbf07       MOVSX EAX,word ptr ES:[BX]
1020:08b7  668946f2         MOV dword ptr [BP + -0xe],EAX
LAB_1020_08bb:
1020:08bb  8bde             MOV BX,SI
1020:08bd  8e4608           MOV ES,word ptr [BP + 0x8]
1020:08c0  035ee6           ADD BX,word ptr [BP + -0x1a]
1020:08c3  26f687a94e80     TEST byte ptr ES:[BX + 0x4ea9],0x80
1020:08c9  7415             JZ 0x1020:08e0
1020:08cb  8bde             MOV BX,SI
1020:08cd  035ee6           ADD BX,word ptr [BP + -0x1a]
1020:08d0  268aa7a94e       MOV AH,byte ptr ES:[BX + 0x4ea9]
1020:08d5  250040           AND AX,0x4000
1020:08d8  3d0100           CMP AX,0x1
1020:08db  1bc9             SBB CX,CX
1020:08dd  41               INC CX
1020:08de  eb0e             JMP 0x1020:08ee
LAB_1020_08e0:
1020:08e0  66837ef200       CMP dword ptr [BP + -0xe],0x0
1020:08e5  7e05             JLE 0x1020:08ec
1020:08e7  b90100           MOV CX,0x1
1020:08ea  eb02             JMP 0x1020:08ee
LAB_1020_08ec:
1020:08ec  33c9             XOR CX,CX
LAB_1020_08ee:
1020:08ee  0bc9             OR CX,CX
1020:08f0  751c             JNZ 0x1020:090e
1020:08f2  8e4608           MOV ES,word ptr [BP + 0x8]
1020:08f5  268b84d004       MOV AX,word ptr ES:[SI + 0x4d0]
1020:08fa  268b94d204       MOV DX,word ptr ES:[SI + 0x4d2]
1020:08ff  8bdf             MOV BX,DI
1020:0901  c1e302           SHL BX,0x2
1020:0904  2689809898       MOV word ptr ES:[BX + SI + 0x9898],AX
1020:0909  2689909a98       MOV word ptr ES:[BX + SI + 0x989a],DX
LAB_1020_090e:
1020:090e  0bc9             OR CX,CX
1020:0910  0f84ce02         JZ 0x1020:0be2
1020:0914  8bc6             MOV AX,SI
1020:0916  8b5608           MOV DX,word ptr [BP + 0x8]
1020:0919  8bcf             MOV CX,DI
1020:091b  c1e102           SHL CX,0x2
1020:091e  894ecc           MOV word ptr [BP + -0x34],CX
1020:0921  03c1             ADD AX,CX
1020:0923  2d6867           SUB AX,0x6768
1020:0926  8946ce           MOV word ptr [BP + -0x32],AX
1020:0929  8956d0           MOV word ptr [BP + -0x30],DX
1020:092c  8bdf             MOV BX,DI
1020:092e  03df             ADD BX,DI
1020:0930  8bc6             MOV AX,SI
1020:0932  03c3             ADD AX,BX
1020:0934  2d486c           SUB AX,0x6c48
1020:0937  8946c8           MOV word ptr [BP + -0x38],AX
1020:093a  8956ca           MOV word ptr [BP + -0x36],DX
1020:093d  8bc6             MOV AX,SI
1020:093f  03c1             ADD AX,CX
1020:0941  2da85d           SUB AX,0x5da8
1020:0944  8946c4           MOV word ptr [BP + -0x3c],AX
1020:0947  8956c6           MOV word ptr [BP + -0x3a],DX
LAB_1020_094a:
1020:094a  8e4608           MOV ES,word ptr [BP + 0x8]
1020:094d  268b84d004       MOV AX,word ptr ES:[SI + 0x4d0]
1020:0952  268b94d204       MOV DX,word ptr ES:[SI + 0x4d2]
1020:0957  c45ece           LES BX,[BP + -0x32]
1020:095a  262b07           SUB AX,word ptr ES:[BX]
1020:095d  261b5702         SBB DX,word ptr ES:[BX + 0x2]
1020:0961  83fa00           CMP DX,0x0
1020:0964  0f8c7202         JL 0x1020:0bda
1020:0968  66837ef200       CMP dword ptr [BP + -0xe],0x0
1020:096d  0f8ee700         JLE 0x1020:0a58
1020:0971  57               PUSH DI
1020:0972  ff76f6           PUSH word ptr [BP + -0xa]
1020:0975  ff7608           PUSH word ptr [BP + 0x8]
1020:0978  56               PUSH SI
1020:0979  9a96052010       CALLF 0x1020:0596
1020:097e  8946f6           MOV word ptr [BP + -0xa],AX
1020:0981  c45ee2           LES BX,[BP + -0x1e]
1020:0984  26833f00         CMP word ptr ES:[BX],0x0
1020:0988  7508             JNZ 0x1020:0992
1020:098a  c746f00000       MOV word ptr [BP + -0x10],0x0
1020:098f  eb77             JMP 0x1020:0a08
LAB_1020_0992:
1020:0992  8bde             MOV BX,SI
1020:0994  8e4608           MOV ES,word ptr [BP + 0x8]
1020:0997  035ecc           ADD BX,word ptr [BP + -0x34]
1020:099a  8d87b8a0         LEA AX,[BX + 0xa0b8]
1020:099e  8946c0           MOV word ptr [BP + -0x40],AX
1020:09a1  8c46c2           MOV word ptr [BP + -0x3e],ES
1020:09a4  8bde             MOV BX,SI
1020:09a6  035ee6           ADD BX,word ptr [BP + -0x1a]
1020:09a9  8d874891         LEA AX,[BX + 0x9148]
1020:09ad  8946bc           MOV word ptr [BP + -0x44],AX
1020:09b0  8bde             MOV BX,SI
1020:09b2  035ee6           ADD BX,word ptr [BP + -0x1a]
1020:09b5  268b875895       MOV AX,word ptr ES:[BX + 0x9558]
1020:09ba  8b5ebc           MOV BX,word ptr [BP + -0x44]
1020:09bd  26f72f           IMUL word ptr ES:[BX]
1020:09c0  c45ee2           LES BX,[BP + -0x1e]
1020:09c3  260307           ADD AX,word ptr ES:[BX]
1020:09c6  c45ec8           LES BX,[BP + -0x38]
1020:09c9  26f72f           IMUL word ptr ES:[BX]
1020:09cc  0346f6           ADD AX,word ptr [BP + -0xa]
1020:09cf  99               CWD
1020:09d0  03c0             ADD AX,AX
1020:09d2  13d2             ADC DX,DX
1020:09d4  c45ec0           LES BX,[BP + -0x40]
1020:09d7  260307           ADD AX,word ptr ES:[BX]
1020:09da  83d200           ADC DX,0x0
1020:09dd  b96800           MOV CX,0x68
1020:09e0  d3e2             SHL DX,CL
1020:09e2  26035702         ADD DX,word ptr ES:[BX + 0x2]
1020:09e6  8bd8             MOV BX,AX
1020:09e8  8ec2             MOV ES,DX
1020:09ea  268b07           MOV AX,word ptr ES:[BX]
1020:09ed  8946fe           MOV word ptr [BP + -0x2],AX
1020:09f0  0bc0             OR AX,AX
1020:09f2  7c0f             JL 0x1020:0a03
1020:09f4  8bde             MOV BX,SI
1020:09f6  8e4608           MOV ES,word ptr [BP + 0x8]
1020:09f9  035ee6           ADD BX,word ptr [BP + -0x1a]
1020:09fc  263987e892       CMP word ptr ES:[BX + 0x92e8],AX
1020:0a01  7f19             JG 0x1020:0a1c
LAB_1020_0a03:
1020:0a03  33d2             XOR DX,DX
LAB_1020_0a05:
1020:0a05  8956f0           MOV word ptr [BP + -0x10],DX
LAB_1020_0a08:
1020:0a08  c45ee2           LES BX,[BP + -0x1e]
1020:0a0b  26833f00         CMP word ptr ES:[BX],0x0
1020:0a0f  750f             JNZ 0x1020:0a20
1020:0a11  66c746f200000000 MOV dword ptr [BP + -0xe],0x0
1020:0a19  eb3d             JMP 0x1020:0a58
LAB_1020_0a1c:
1020:0a1c  8bd0             MOV DX,AX
1020:0a1e  ebe5             JMP 0x1020:0a05
LAB_1020_0a20:
1020:0a20  268b07           MOV AX,word ptr ES:[BX]
1020:0a23  c45ec8           LES BX,[BP + -0x38]
1020:0a26  26f72f           IMUL word ptr ES:[BX]
1020:0a29  0346f6           ADD AX,word ptr [BP + -0xa]
1020:0a2c  99               CWD
1020:0a2d  03c0             ADD AX,AX
1020:0a2f  13d2             ADC DX,DX
1020:0a31  8bde             MOV BX,SI
1020:0a33  035ecc           ADD BX,word ptr [BP + -0x34]
1020:0a36  8e4608           MOV ES,word ptr [BP + 0x8]
1020:0a39  260387189f       ADD AX,word ptr ES:[BX + 0x9f18]
1020:0a3e  83d200           ADC DX,0x0
1020:0a41  b96800           MOV CX,0x68
1020:0a44  d3e2             SHL DX,CL
1020:0a46  2603971a9f       ADD DX,word ptr ES:[BX + 0x9f1a]
1020:0a4b  8bd8             MOV BX,AX
1020:0a4d  8ec2             MOV ES,DX
1020:0a4f  66260fbf07       MOVSX EAX,word ptr ES:[BX]
1020:0a54  668946f2         MOV dword ptr [BP + -0xe],EAX
LAB_1020_0a58:
1020:0a58  8bde             MOV BX,SI
1020:0a5a  8e4608           MOV ES,word ptr [BP + 0x8]
1020:0a5d  035ee6           ADD BX,word ptr [BP + -0x1a]
1020:0a60  26f687a94e40     TEST byte ptr ES:[BX + 0x4ea9],0x40
1020:0a66  0f84fe00         JZ 0x1020:0b68
1020:0a6a  8bde             MOV BX,SI
1020:0a6c  035ee6           ADD BX,word ptr [BP + -0x1a]
1020:0a6f  26f687a94e20     TEST byte ptr ES:[BX + 0x4ea9],0x20
1020:0a75  7415             JZ 0x1020:0a8c
1020:0a77  57               PUSH DI
1020:0a78  06               PUSH ES
1020:0a79  56               PUSH SI
1020:0a7a  9a46032010       CALLF 0x1020:0346
1020:0a7f  48               DEC AX
1020:0a80  0f85e400         JNZ 0x1020:0b68
1020:0a84  c746e80100       MOV word ptr [BP + -0x18],0x1
1020:0a89  e9dc00           JMP 0x1020:0b68
LAB_1020_0a8c:
1020:0a8c  8d9ce86b         LEA BX,[SI + 0x6be8]
1020:0a90  035ecc           ADD BX,word ptr [BP + -0x34]
1020:0a93  6626ff37         PUSH dword ptr ES:[BX]
1020:0a97  8b46f0           MOV AX,word ptr [BP + -0x10]
1020:0a9a  99               CWD
1020:0a9b  03c0             ADD AX,AX
1020:0a9d  13d2             ADC DX,DX
1020:0a9f  268b0f           MOV CX,word ptr ES:[BX]
1020:0aa2  894eb8           MOV word ptr [BP + -0x48],CX
1020:0aa5  268b4f02         MOV CX,word ptr ES:[BX + 0x2]
1020:0aa9  894eba           MOV word ptr [BP + -0x46],CX
1020:0aac  c45ec4           LES BX,[BP + -0x3c]
1020:0aaf  8946b4           MOV word ptr [BP + -0x4c],AX
1020:0ab2  8956b6           MOV word ptr [BP + -0x4a],DX
1020:0ab5  260307           ADD AX,word ptr ES:[BX]
1020:0ab8  83d200           ADC DX,0x0
1020:0abb  b96800           MOV CX,0x68
1020:0abe  d3e2             SHL DX,CL
1020:0ac0  26035702         ADD DX,word ptr ES:[BX + 0x2]
1020:0ac4  8bd8             MOV BX,AX
1020:0ac6  8ec2             MOV ES,DX
1020:0ac8  66260fbf07       MOVSX EAX,word ptr ES:[BX]
1020:0acd  6659             POP ECX
1020:0acf  66f7e9           IMUL ECX
1020:0ad2  668946f8         MOV dword ptr [BP + -0x8],EAX
1020:0ad6  8bde             MOV BX,SI
1020:0ad8  8e4608           MOV ES,word ptr [BP + 0x8]
1020:0adb  035ecc           ADD BX,word ptr [BP + -0x34]
1020:0ade  668946b0         MOV dword ptr [BP + -0x50],EAX
1020:0ae2  8b46b4           MOV AX,word ptr [BP + -0x4c]
1020:0ae5  8b56b6           MOV DX,word ptr [BP + -0x4a]
1020:0ae8  260387f8a3       ADD AX,word ptr ES:[BX + 0xa3f8]
1020:0aed  83d200           ADC DX,0x0
1020:0af0  b96800           MOV CX,0x68
1020:0af3  d3e2             SHL DX,CL
1020:0af5  260397faa3       ADD DX,word ptr ES:[BX + 0xa3fa]
1020:0afa  8bd8             MOV BX,AX
1020:0afc  8ec2             MOV ES,DX
1020:0afe  66260fbf07       MOVSX EAX,word ptr ES:[BX]
1020:0b03  66f76eb8         IMUL dword ptr [BP + -0x48]
1020:0b07  668946fc         MOV dword ptr [BP + -0x4],EAX
1020:0b0b  8b56fe           MOV DX,word ptr [BP + -0x2]
1020:0b0e  8b46b2           MOV AX,word ptr [BP + -0x4e]
1020:0b11  0b46b0           OR AX,word ptr [BP + -0x50]
1020:0b14  7507             JNZ 0x1020:0b1d
1020:0b16  8bc2             MOV AX,DX
1020:0b18  0b46fc           OR AX,word ptr [BP + -0x4]
1020:0b1b  744b             JZ 0x1020:0b68
LAB_1020_0b1d:
1020:0b1d  8bde             MOV BX,SI
1020:0b1f  8e4608           MOV ES,word ptr [BP + 0x8]
1020:0b22  81c36865         ADD BX,0x6568
1020:0b26  035ecc           ADD BX,word ptr [BP + -0x34]
1020:0b29  66268b07         MOV EAX,dword ptr ES:[BX]
1020:0b2d  660346f8         ADD EAX,dword ptr [BP + -0x8]
1020:0b31  8bde             MOV BX,SI
1020:0b33  035ecc           ADD BX,word ptr [BP + -0x34]
1020:0b36  662689876865     MOV dword ptr ES:[BX + 0x6568],EAX
1020:0b3c  8bc3             MOV AX,BX
1020:0b3e  8bde             MOV BX,SI
1020:0b40  8cc1             MOV CX,ES
1020:0b42  8e4608           MOV ES,word ptr [BP + 0x8]
1020:0b45  81c30867         ADD BX,0x6708
1020:0b49  035ecc           ADD BX,word ptr [BP + -0x34]
1020:0b4c  8946ac           MOV word ptr [BP + -0x54],AX
1020:0b4f  894eae           MOV word ptr [BP + -0x52],CX
1020:0b52  66268b07         MOV EAX,dword ptr ES:[BX]
1020:0b56  660346fc         ADD EAX,dword ptr [BP + -0x4]
1020:0b5a  c45eac           LES BX,[BP + -0x54]
1020:0b5d  662689870867     MOV dword ptr ES:[BX + 0x6708],EAX
1020:0b63  c746ee0100       MOV word ptr [BP + -0x12],0x1
LAB_1020_0b68:
1020:0b68  66837ef200       CMP dword ptr [BP + -0xe],0x0
1020:0b6d  7e05             JLE 0x1020:0b74
1020:0b6f  b90100           MOV CX,0x1
1020:0b72  eb02             JMP 0x1020:0b76
LAB_1020_0b74:
1020:0b74  33c9             XOR CX,CX
LAB_1020_0b76:
1020:0b76  0bc9             OR CX,CX
1020:0b78  7424             JZ 0x1020:0b9e
1020:0b7a  c45ece           LES BX,[BP + -0x32]
1020:0b7d  268b07           MOV AX,word ptr ES:[BX]
1020:0b80  268b5702         MOV DX,word ptr ES:[BX + 0x2]
1020:0b84  0346f2           ADD AX,word ptr [BP + -0xe]
1020:0b87  1356f4           ADC DX,word ptr [BP + -0xc]
LAB_1020_0b8a:
1020:0b8a  8bde             MOV BX,SI
1020:0b8c  035ecc           ADD BX,word ptr [BP + -0x34]
1020:0b8f  8e4608           MOV ES,word ptr [BP + 0x8]
1020:0b92  2689879898       MOV word ptr ES:[BX + 0x9898],AX
1020:0b97  2689979a98       MOV word ptr ES:[BX + 0x989a],DX
1020:0b9c  eb3e             JMP 0x1020:0bdc
LAB_1020_0b9e:
1020:0b9e  8bde             MOV BX,SI
1020:0ba0  8e4608           MOV ES,word ptr [BP + 0x8]
1020:0ba3  035ee6           ADD BX,word ptr [BP + -0x1a]
1020:0ba6  26f687a94e80     TEST byte ptr ES:[BX + 0x4ea9],0x80
1020:0bac  7412             JZ 0x1020:0bc0
1020:0bae  c45ece           LES BX,[BP + -0x32]
1020:0bb1  268b07           MOV AX,word ptr ES:[BX]
1020:0bb4  268b5702         MOV DX,word ptr ES:[BX + 0x2]
1020:0bb8  050500           ADD AX,0x5
1020:0bbb  83d200           ADC DX,0x0
1020:0bbe  ebca             JMP 0x1020:0b8a
LAB_1020_0bc0:
1020:0bc0  268b84d004       MOV AX,word ptr ES:[SI + 0x4d0]
1020:0bc5  8b5ecc           MOV BX,word ptr [BP + -0x34]
1020:0bc8  268b94d204       MOV DX,word ptr ES:[SI + 0x4d2]
1020:0bcd  2689809898       MOV word ptr ES:[BX + SI + 0x9898],AX
1020:0bd2  2689909a98       MOV word ptr ES:[BX + SI + 0x989a],DX
1020:0bd7  eb03             JMP 0x1020:0bdc
LAB_1020_0bda:
1020:0bda  33c9             XOR CX,CX
LAB_1020_0bdc:
1020:0bdc  0bc9             OR CX,CX
1020:0bde  0f8568fd         JNZ 0x1020:094a
LAB_1020_0be2:
1020:0be2  8b46f6           MOV AX,word ptr [BP + -0xa]
1020:0be5  8b5ee6           MOV BX,word ptr [BP + -0x1a]
1020:0be8  035e06           ADD BX,word ptr [BP + 0x6]
1020:0beb  8e4608           MOV ES,word ptr [BP + 0x8]
1020:0bee  2689872896       MOV word ptr ES:[BX + 0x9628],AX
1020:0bf3  8b7ef0           MOV DI,word ptr [BP + -0x10]
1020:0bf6  c45e06           LES BX,[BP + 0x6]
1020:0bf9  81eb0869         SUB BX,0x6908
1020:0bfd  8b76e6           MOV SI,word ptr [BP + -0x1a]
1020:0c00  263938           CMP word ptr ES:[BX + SI],DI
1020:0c03  0f847b01         JZ 0x1020:0d82
1020:0c07  8bde             MOV BX,SI
1020:0c09  035e06           ADD BX,word ptr [BP + 0x6]
1020:0c0c  2689bff896       MOV word ptr ES:[BX + 0x96f8],DI
1020:0c11  8b760a           MOV SI,word ptr [BP + 0xa]
1020:0c14  c1e602           SHL SI,0x2
1020:0c17  8976cc           MOV word ptr [BP + -0x34],SI
1020:0c1a  8cc0             MOV AX,ES
1020:0c1c  8bcb             MOV CX,BX
1020:0c1e  c45e06           LES BX,[BP + 0x6]
1020:0c21  81c3d8a8         ADD BX,0xa8d8
1020:0c25  8bd0             MOV DX,AX
1020:0c27  8bc7             MOV AX,DI
1020:0c29  8bf2             MOV SI,DX
1020:0c2b  99               CWD
1020:0c2c  894ea8           MOV word ptr [BP + -0x58],CX
1020:0c2f  8976aa           MOV word ptr [BP + -0x56],SI
1020:0c32  8b76cc           MOV SI,word ptr [BP + -0x34]
1020:0c35  03c7             ADD AX,DI
1020:0c37  13d2             ADC DX,DX
1020:0c39  8946a4           MOV word ptr [BP + -0x5c],AX
1020:0c3c  8956a6           MOV word ptr [BP + -0x5a],DX
1020:0c3f  260300           ADD AX,word ptr ES:[BX + SI]
1020:0c42  83d200           ADC DX,0x0
1020:0c45  b96800           MOV CX,0x68
1020:0c48  d3e2             SHL DX,CL
1020:0c4a  26035002         ADD DX,word ptr ES:[BX + SI + 0x2]
1020:0c4e  8bd8             MOV BX,AX
1020:0c50  8ec2             MOV ES,DX
1020:0c52  268b07           MOV AX,word ptr ES:[BX]
1020:0c55  c45ea8           LES BX,[BP + -0x58]
1020:0c58  268987c897       MOV word ptr ES:[BX + 0x97c8],AX
1020:0c5d  8b46a4           MOV AX,word ptr [BP + -0x5c]
1020:0c60  8b56a6           MOV DX,word ptr [BP + -0x5a]
1020:0c63  c45e06           LES BX,[BP + 0x6]
1020:0c66  81ebc858         SUB BX,0x58c8
1020:0c6a  035ecc           ADD BX,word ptr [BP + -0x34]
1020:0c6d  260307           ADD AX,word ptr ES:[BX]
1020:0c70  83d200           ADC DX,0x0
1020:0c73  d3e2             SHL DX,CL
1020:0c75  26035702         ADD DX,word ptr ES:[BX + 0x2]
1020:0c79  8bd8             MOV BX,AX
1020:0c7b  8ec2             MOV ES,DX
1020:0c7d  268b37           MOV SI,word ptr ES:[BX]
1020:0c80  8b46a4           MOV AX,word ptr [BP + -0x5c]
1020:0c83  8b56a6           MOV DX,word ptr [BP + -0x5a]
1020:0c86  c45e06           LES BX,[BP + 0x6]
1020:0c89  81eb685a         SUB BX,0x5a68
1020:0c8d  035ecc           ADD BX,word ptr [BP + -0x34]
1020:0c90  260307           ADD AX,word ptr ES:[BX]
1020:0c93  83d200           ADC DX,0x0
1020:0c96  d3e2             SHL DX,CL
1020:0c98  26035702         ADD DX,word ptr ES:[BX + 0x2]
1020:0c9c  8bd8             MOV BX,AX
1020:0c9e  8ec2             MOV ES,DX
1020:0ca0  268b07           MOV AX,word ptr ES:[BX]
1020:0ca3  f7d8             NEG AX
1020:0ca5  c45ea8           LES BX,[BP + -0x58]
1020:0ca8  268987b852       MOV word ptr ES:[BX + 0x52b8],AX
1020:0cad  f7de             NEG SI
1020:0caf  2689b78853       MOV word ptr ES:[BX + 0x5388],SI
1020:0cb4  66c746f800000000 MOV dword ptr [BP + -0x8],0x0
1020:0cbc  0bff             OR DI,DI
1020:0cbe  745d             JZ 0x1020:0d1d
1020:0cc0  c45e06           LES BX,[BP + 0x6]
1020:0cc3  81eb2864         SUB BX,0x6428
1020:0cc7  8b76cc           MOV SI,word ptr [BP + -0x34]
1020:0cca  66268b00         MOV EAX,dword ptr ES:[BX + SI]
1020:0cce  668946a0         MOV dword ptr [BP + -0x60],EAX
1020:0cd2  660bc0           OR EAX,EAX
1020:0cd5  7446             JZ 0x1020:0d1d
1020:0cd7  8b5e06           MOV BX,word ptr [BP + 0x6]
1020:0cda  81eb8855         SUB BX,0x5588
1020:0cde  8bc7             MOV AX,DI
1020:0ce0  99               CWD
1020:0ce1  03c7             ADD AX,DI
1020:0ce3  13d2             ADC DX,DX
1020:0ce5  03c0             ADD AX,AX
1020:0ce7  13d2             ADC DX,DX
1020:0ce9  260300           ADD AX,word ptr ES:[BX + SI]
1020:0cec  83d200           ADC DX,0x0
1020:0cef  d3e2             SHL DX,CL
1020:0cf1  26035002         ADD DX,word ptr ES:[BX + SI + 0x2]
1020:0cf5  8bd8             MOV BX,AX
1020:0cf7  8ec2             MOV ES,DX
1020:0cf9  66268b07         MOV EAX,dword ptr ES:[BX]
1020:0cfd  668946fc         MOV dword ptr [BP + -0x4],EAX
1020:0d01  8b56fe           MOV DX,word ptr [BP + -0x2]
1020:0d04  663d00000000     CMP EAX,0x0
1020:0d0a  7e11             JLE 0x1020:0d1d
1020:0d0c  0346a0           ADD AX,word ptr [BP + -0x60]
1020:0d0f  83d200           ADC DX,0x0
1020:0d12  d3e2             SHL DX,CL
1020:0d14  0356a2           ADD DX,word ptr [BP + -0x5e]
1020:0d17  8946f8           MOV word ptr [BP + -0x8],AX
1020:0d1a  8956fa           MOV word ptr [BP + -0x6],DX
LAB_1020_0d1d:
1020:0d1d  668b46f8         MOV EAX,dword ptr [BP + -0x8]
1020:0d21  668946fc         MOV dword ptr [BP + -0x4],EAX
1020:0d25  c45e06           LES BX,[BP + 0x6]
1020:0d28  81c3084d         ADD BX,0x4d08
1020:0d2c  8b76cc           MOV SI,word ptr [BP + -0x34]
1020:0d2f  66263900         CMP dword ptr ES:[BX + SI],EAX
1020:0d33  7413             JZ 0x1020:0d48
1020:0d35  ff760a           PUSH word ptr [BP + 0xa]
1020:0d38  666a00           PUSH 0x0
1020:0d3b  66ff76fc         PUSH dword ptr [BP + -0x4]
1020:0d3f  06               PUSH ES
1020:0d40  ff7606           PUSH word ptr [BP + 0x6]
1020:0d43  9a72911810       CALLF 0x1018:9172
LAB_1020_0d48:
1020:0d48  c45e06           LES BX,[BP + 0x6]
1020:0d4b  8b76e6           MOV SI,word ptr [BP + -0x1a]
1020:0d4e  268b80a84e       MOV AX,word ptr ES:[BX + SI + 0x4ea8]
1020:0d53  0c02             OR AL,0x2
1020:0d55  03f3             ADD SI,BX
1020:0d57  bf0100           MOV DI,0x1
1020:0d5a  268984a84e       MOV word ptr ES:[SI + 0x4ea8],AX
1020:0d5f  8bdf             MOV BX,DI
LAB_1020_0d61:
1020:0d61  837ee800         CMP word ptr [BP + -0x18],0x0
1020:0d65  7506             JNZ 0x1020:0d6d
1020:0d67  837eee00         CMP word ptr [BP + -0x12],0x0
1020:0d6b  7448             JZ 0x1020:0db5
LAB_1020_0d6d:
1020:0d6d  837ee800         CMP word ptr [BP + -0x18],0x0
1020:0d71  7417             JZ 0x1020:0d8a
1020:0d73  66ff7608         PUSH dword ptr [BP + 0x8]
1020:0d77  ff7606           PUSH word ptr [BP + 0x6]
1020:0d7a  9a64eb1810       CALLF 0x1018:eb64
1020:0d7f  eb1b             JMP 0x1020:0d9c
LAB_1020_0d82:
1020:0d82  8b5eea           MOV BX,word ptr [BP + -0x16]
1020:0d85  8b7eec           MOV DI,word ptr [BP + -0x14]
1020:0d88  ebd7             JMP 0x1020:0d61
LAB_1020_0d8a:
1020:0d8a  837eee00         CMP word ptr [BP + -0x12],0x0
1020:0d8e  740c             JZ 0x1020:0d9c
1020:0d90  66ff7608         PUSH dword ptr [BP + 0x8]
1020:0d94  ff7606           PUSH word ptr [BP + 0x6]
1020:0d97  9a00002010       CALLF 0x1020:0000
LAB_1020_0d9c:
1020:0d9c  c45e06           LES BX,[BP + 0x6]
1020:0d9f  8b76e6           MOV SI,word ptr [BP + -0x1a]
1020:0da2  268b80a84e       MOV AX,word ptr ES:[BX + SI + 0x4ea8]
1020:0da7  0c02             OR AL,0x2
1020:0da9  03f3             ADD SI,BX
1020:0dab  bf0100           MOV DI,0x1
1020:0dae  268984a84e       MOV word ptr ES:[SI + 0x4ea8],AX
1020:0db3  8bdf             MOV BX,DI
LAB_1020_0db5:
1020:0db5  0bdb             OR BX,BX
1020:0db7  740c             JZ 0x1020:0dc5
1020:0db9  66ff7608         PUSH dword ptr [BP + 0x8]
1020:0dbd  ff7606           PUSH word ptr [BP + 0x6]
1020:0dc0  9a50c31810       CALLF 0x1018:c350
LAB_1020_0dc5:
1020:0dc5  8bc7             MOV AX,DI
1020:0dc7  5e               POP SI
1020:0dc8  5f               POP DI
1020:0dc9  c9               LEAVE
1020:0dca  ca0600           RETF 0x6
LAB_1020_0dce:
1020:0dce  33c0             XOR AX,AX
1020:0dd0  5e               POP SI
1020:0dd1  5f               POP DI
1020:0dd2  c9               LEAVE
1020:0dd3  ca0600           RETF 0x6

; ==== stage_ComputeDirtyRects ====
1020:0dd6  c85a0000         ENTER 0x5a,0x0
1020:0dda  57               PUSH DI
1020:0ddb  56               PUSH SI
1020:0ddc  8b7606           MOV SI,word ptr [BP + 0x6]
1020:0ddf  8e4608           MOV ES,word ptr [BP + 0x8]
1020:0de2  2683bc040500     CMP word ptr ES:[SI + 0x504],0x0
1020:0de8  7508             JNZ 0x1020:0df2
1020:0dea  33c0             XOR AX,AX
1020:0dec  5e               POP SI
1020:0ded  5f               POP DI
1020:0dee  c9               LEAVE
1020:0def  ca0400           RETF 0x4
LAB_1020_0df2:
1020:0df2  c746e60100       MOV word ptr [BP + -0x1a],0x1
1020:0df7  33ff             XOR DI,DI
1020:0df9  8d849898         LEA AX,[SI + 0x9898]
1020:0dfd  8946f8           MOV word ptr [BP + -0x8],AX
1020:0e00  8c46fa           MOV word ptr [BP + -0x6],ES
1020:0e03  8d84a84e         LEA AX,[SI + 0x4ea8]
1020:0e07  8c46fe           MOV word ptr [BP + -0x2],ES
1020:0e0a  8946fc           MOV word ptr [BP + -0x4],AX
1020:0e0d  8bf0             MOV SI,AX
LAB_1020_0e0f:
1020:0e0f  8e46fe           MOV ES,word ptr [BP + -0x2]
1020:0e12  26f60404         TEST byte ptr ES:[SI],0x4
1020:0e16  7414             JZ 0x1020:0e2c
1020:0e18  57               PUSH DI
1020:0e19  66ff7606         PUSH dword ptr [BP + 0x6]
1020:0e1d  9a9c062010       CALLF 0x1020:069c
1020:0e22  48               DEC AX
1020:0e23  7517             JNZ 0x1020:0e3c
1020:0e25  c746e60000       MOV word ptr [BP + -0x1a],0x0
1020:0e2a  eb10             JMP 0x1020:0e3c
LAB_1020_0e2c:
1020:0e2c  c45e06           LES BX,[BP + 0x6]
1020:0e2f  66268b87d004     MOV EAX,dword ptr ES:[BX + 0x4d0]
1020:0e35  c45ef8           LES BX,[BP + -0x8]
1020:0e38  66268907         MOV dword ptr ES:[BX],EAX
LAB_1020_0e3c:
1020:0e3c  8e46fe           MOV ES,word ptr [BP + -0x2]
1020:0e3f  26f60402         TEST byte ptr ES:[SI],0x2
1020:0e43  7405             JZ 0x1020:0e4a
1020:0e45  c746e60000       MOV word ptr [BP + -0x1a],0x0
LAB_1020_0e4a:
1020:0e4a  8346f804         ADD word ptr [BP + -0x8],0x4
1020:0e4e  83c602           ADD SI,0x2
1020:0e51  47               INC DI
1020:0e52  83ff65           CMP DI,0x65
1020:0e55  7cb8             JL 0x1020:0e0f
1020:0e57  c47606           LES SI,[BP + 0x6]
1020:0e5a  2683bcf60400     CMP word ptr ES:[SI + 0x4f6],0x0
1020:0e60  7524             JNZ 0x1020:0e86
1020:0e62  2683bcfa0400     CMP word ptr ES:[SI + 0x4fa],0x0
1020:0e68  751c             JNZ 0x1020:0e86
1020:0e6a  2683bcfc0400     CMP word ptr ES:[SI + 0x4fc],0x0
1020:0e70  7514             JNZ 0x1020:0e86
1020:0e72  2683bcfe0400     CMP word ptr ES:[SI + 0x4fe],0x0
1020:0e78  750c             JNZ 0x1020:0e86
1020:0e7a  268b84f004       MOV AX,word ptr ES:[SI + 0x4f0]
1020:0e7f  263984ee04       CMP word ptr ES:[SI + 0x4ee],AX
1020:0e84  743b             JZ 0x1020:0ec1
LAB_1020_0e86:
1020:0e86  26f684a84e01     TEST byte ptr ES:[SI + 0x4ea8],0x1
1020:0e8c  740e             JZ 0x1020:0e9c
1020:0e8e  26f684a84e08     TEST byte ptr ES:[SI + 0x4ea8],0x8
1020:0e94  7406             JZ 0x1020:0e9c
1020:0e96  26808ca84e02     OR byte ptr ES:[SI + 0x4ea8],0x2
LAB_1020_0e9c:
1020:0e9c  26f684e84e01     TEST byte ptr ES:[SI + 0x4ee8],0x1
1020:0ea2  740e             JZ 0x1020:0eb2
1020:0ea4  26f684e84e08     TEST byte ptr ES:[SI + 0x4ee8],0x8
1020:0eaa  7406             JZ 0x1020:0eb2
1020:0eac  26808ce84e02     OR byte ptr ES:[SI + 0x4ee8],0x2
LAB_1020_0eb2:
1020:0eb2  268b84ee04       MOV AX,word ptr ES:[SI + 0x4ee]
1020:0eb7  268984f004       MOV word ptr ES:[SI + 0x4f0],AX
1020:0ebc  c746e60000       MOV word ptr [BP + -0x1a],0x0
LAB_1020_0ec1:
1020:0ec1  837ee600         CMP word ptr [BP + -0x1a],0x0
1020:0ec5  0f852f05         JNZ 0x1020:13f8
1020:0ec9  8d46de           LEA AX,[BP + -0x22]
1020:0ecc  16               PUSH SS
1020:0ecd  50               PUSH AX
1020:0ece  8bc6             MOV AX,SI
1020:0ed0  8b5608           MOV DX,word ptr [BP + 0x8]
1020:0ed3  054004           ADD AX,0x440
1020:0ed6  52               PUSH DX
1020:0ed7  50               PUSH AX
1020:0ed8  9a4c01f012       CALLF 0x12f0:014c
1020:0edd  c746fa6700       MOV word ptr [BP + -0x6],0x67
1020:0ee2  8bc6             MOV AX,SI
1020:0ee4  8b5608           MOV DX,word ptr [BP + 0x8]
1020:0ee7  05a675           ADD AX,0x75a6
1020:0eea  8946fc           MOV word ptr [BP + -0x4],AX
1020:0eed  8956fe           MOV word ptr [BP + -0x2],DX
1020:0ef0  8b7efa           MOV DI,word ptr [BP + -0x6]
LAB_1020_0ef3:
1020:0ef3  c45efc           LES BX,[BP + -0x4]
1020:0ef6  268b07           MOV AX,word ptr ES:[BX]
1020:0ef9  8946f2           MOV word ptr [BP + -0xe],AX
1020:0efc  c1e003           SHL AX,0x3
1020:0eff  8b5608           MOV DX,word ptr [BP + 0x8]
1020:0f02  03c6             ADD AX,SI
1020:0f04  2d587d           SUB AX,0x7d58
1020:0f07  52               PUSH DX
1020:0f08  50               PUSH AX
1020:0f09  8d46de           LEA AX,[BP + -0x22]
1020:0f0c  16               PUSH SS
1020:0f0d  50               PUSH AX
1020:0f0e  9a4c01f012       CALLF 0x12f0:014c
1020:0f13  837ef265         CMP word ptr [BP + -0xe],0x65
1020:0f17  7d4d             JGE 0x1020:0f66
1020:0f19  8e4608           MOV ES,word ptr [BP + 0x8]
1020:0f1c  8d9ca84e         LEA BX,[SI + 0x4ea8]
1020:0f20  8b46f2           MOV AX,word ptr [BP + -0xe]
1020:0f23  03c0             ADD AX,AX
1020:0f25  8946bc           MOV word ptr [BP + -0x44],AX
1020:0f28  03d8             ADD BX,AX
1020:0f2a  26f60701         TEST byte ptr ES:[BX],0x1
1020:0f2e  7436             JZ 0x1020:0f66
1020:0f30  8d9ca84e         LEA BX,[SI + 0x4ea8]
1020:0f34  03d8             ADD BX,AX
1020:0f36  26f60708         TEST byte ptr ES:[BX],0x8
1020:0f3a  742a             JZ 0x1020:0f66
1020:0f3c  8d9ca84e         LEA BX,[SI + 0x4ea8]
1020:0f40  03d8             ADD BX,AX
1020:0f42  26f60780         TEST byte ptr ES:[BX],0x80
1020:0f46  741e             JZ 0x1020:0f66
1020:0f48  8bc6             MOV AX,SI
1020:0f4a  8b4ef2           MOV CX,word ptr [BP + -0xe]
1020:0f4d  c1e103           SHL CX,0x3
1020:0f50  03c1             ADD AX,CX
1020:0f52  05a875           ADD AX,0x75a8
1020:0f55  06               PUSH ES
1020:0f56  50               PUSH AX
1020:0f57  8d46de           LEA AX,[BP + -0x22]
1020:0f5a  16               PUSH SS
1020:0f5b  50               PUSH AX
1020:0f5c  16               PUSH SS
1020:0f5d  50               PUSH AX
1020:0f5e  9ab4da1010       CALLF 0x1010:dab4
1020:0f63  83c40c           ADD SP,0xc
LAB_1020_0f66:
1020:0f66  836efc02         SUB word ptr [BP + -0x4],0x2
1020:0f6a  4f               DEC DI
1020:0f6b  7986             JNS 0x1020:0ef3
1020:0f6d  8bc6             MOV AX,SI
1020:0f6f  8b5608           MOV DX,word ptr [BP + 0x8]
1020:0f72  053804           ADD AX,0x438
1020:0f75  52               PUSH DX
1020:0f76  50               PUSH AX
1020:0f77  9a4801f012       CALLF 0x12f0:0148
1020:0f7c  8bc6             MOV AX,SI
1020:0f7e  8b5608           MOV DX,word ptr [BP + 0x8]
1020:0f81  05d874           ADD AX,0x74d8
1020:0f84  8946fc           MOV word ptr [BP + -0x4],AX
1020:0f87  8956fe           MOV word ptr [BP + -0x2],DX
1020:0f8a  c746f86800       MOV word ptr [BP + -0x8],0x68
LAB_1020_0f8f:
1020:0f8f  c45efc           LES BX,[BP + -0x4]
1020:0f92  268b3f           MOV DI,word ptr ES:[BX]
1020:0f95  83ff65           CMP DI,0x65
1020:0f98  0f8d9b01         JGE 0x1020:1137
1020:0f9c  8bde             MOV BX,SI
1020:0f9e  8e4608           MOV ES,word ptr [BP + 0x8]
1020:0fa1  81c3a84e         ADD BX,0x4ea8
1020:0fa5  8bc7             MOV AX,DI
1020:0fa7  03c7             ADD AX,DI
1020:0fa9  8946bc           MOV word ptr [BP + -0x44],AX
1020:0fac  03d8             ADD BX,AX
1020:0fae  26f60702         TEST byte ptr ES:[BX],0x2
1020:0fb2  0f848101         JZ 0x1020:1137
1020:0fb6  8d46d6           LEA AX,[BP + -0x2a]
1020:0fb9  16               PUSH SS
1020:0fba  50               PUSH AX
1020:0fbb  8bc6             MOV AX,SI
1020:0fbd  8bcf             MOV CX,DI
1020:0fbf  c1e103           SHL CX,0x3
1020:0fc2  03c1             ADD AX,CX
1020:0fc4  8946b8           MOV word ptr [BP + -0x48],AX
1020:0fc7  8c46ba           MOV word ptr [BP + -0x46],ES
1020:0fca  2d587d           SUB AX,0x7d58
1020:0fcd  06               PUSH ES
1020:0fce  50               PUSH AX
1020:0fcf  8b4eb8           MOV CX,word ptr [BP + -0x48]
1020:0fd2  81c1e878         ADD CX,0x78e8
1020:0fd6  06               PUSH ES
1020:0fd7  51               PUSH CX
1020:0fd8  8946b4           MOV word ptr [BP + -0x4c],AX
1020:0fdb  8c46b6           MOV word ptr [BP + -0x4a],ES
1020:0fde  9a5801f012       CALLF 0x12f0:0158
1020:0fe3  8d46ce           LEA AX,[BP + -0x32]
1020:0fe6  16               PUSH SS
1020:0fe7  50               PUSH AX
1020:0fe8  66ff76b4         PUSH dword ptr [BP + -0x4c]
1020:0fec  668b46b8         MOV EAX,dword ptr [BP + -0x48]
1020:0ff0  05687f           ADD AX,0x7f68
1020:0ff3  6650             PUSH EAX
1020:0ff5  9a5801f012       CALLF 0x12f0:0158
1020:0ffa  8d46c6           LEA AX,[BP + -0x3a]
1020:0ffd  16               PUSH SS
1020:0ffe  50               PUSH AX
1020:0fff  8d46d6           LEA AX,[BP + -0x2a]
1020:1002  16               PUSH SS
1020:1003  50               PUSH AX
1020:1004  8d46ce           LEA AX,[BP + -0x32]
1020:1007  16               PUSH SS
1020:1008  50               PUSH AX
1020:1009  9a5c01f012       CALLF 0x12f0:015c
1020:100e  0bc0             OR AX,AX
1020:1010  744a             JZ 0x1020:105c
1020:1012  8bde             MOV BX,SI
1020:1014  8e4608           MOV ES,word ptr [BP + 0x8]
1020:1017  81c3a84e         ADD BX,0x4ea8
1020:101b  035ebc           ADD BX,word ptr [BP + -0x44]
1020:101e  26f60780         TEST byte ptr ES:[BX],0x80
1020:1022  750f             JNZ 0x1020:1033
1020:1024  8066c6fc         AND byte ptr [BP + -0x3a],0xfc
1020:1028  8b46ca           MOV AX,word ptr [BP + -0x36]
1020:102b  050300           ADD AX,0x3
1020:102e  24fc             AND AL,0xfc
1020:1030  8946ca           MOV word ptr [BP + -0x36],AX
LAB_1020_1033:
1020:1033  8d4ebe           LEA CX,[BP + -0x42]
1020:1036  16               PUSH SS
1020:1037  51               PUSH CX
1020:1038  8d943804         LEA DX,[SI + 0x438]
1020:103c  06               PUSH ES
1020:103d  52               PUSH DX
1020:103e  8d46c6           LEA AX,[BP + -0x3a]
1020:1041  16               PUSH SS
1020:1042  50               PUSH AX
1020:1043  8956b0           MOV word ptr [BP + -0x50],DX
1020:1046  8c46b2           MOV word ptr [BP + -0x4e],ES
1020:1049  9a5c01f012       CALLF 0x12f0:015c
1020:104e  66ff76b0         PUSH dword ptr [BP + -0x50]
1020:1052  8d46be           LEA AX,[BP + -0x42]
1020:1055  16               PUSH SS
1020:1056  50               PUSH AX
1020:1057  9a4c01f012       CALLF 0x12f0:014c
LAB_1020_105c:
1020:105c  8bde             MOV BX,SI
1020:105e  8e4608           MOV ES,word ptr [BP + 0x8]
1020:1061  81c3a84e         ADD BX,0x4ea8
1020:1065  035ebc           ADD BX,word ptr [BP + -0x44]
1020:1068  26f60701         TEST byte ptr ES:[BX],0x1
1020:106c  0f84c700         JZ 0x1020:1137
1020:1070  8d9ca84e         LEA BX,[SI + 0x4ea8]
1020:1074  035ebc           ADD BX,word ptr [BP + -0x44]
1020:1077  26f60708         TEST byte ptr ES:[BX],0x8
1020:107b  0f84b800         JZ 0x1020:1137
1020:107f  8d46d6           LEA AX,[BP + -0x2a]
1020:1082  16               PUSH SS
1020:1083  50               PUSH AX
1020:1084  8b46b8           MOV AX,word ptr [BP + -0x48]
1020:1087  8b56ba           MOV DX,word ptr [BP + -0x46]
1020:108a  2d587d           SUB AX,0x7d58
1020:108d  52               PUSH DX
1020:108e  50               PUSH AX
1020:108f  8b4eb8           MOV CX,word ptr [BP + -0x48]
1020:1092  81c1a875         ADD CX,0x75a8
1020:1096  52               PUSH DX
1020:1097  51               PUSH CX
1020:1098  8946ac           MOV word ptr [BP + -0x54],AX
1020:109b  8956ae           MOV word ptr [BP + -0x52],DX
1020:109e  9a5801f012       CALLF 0x12f0:0158
1020:10a3  8d46ce           LEA AX,[BP + -0x32]
1020:10a6  16               PUSH SS
1020:10a7  50               PUSH AX
1020:10a8  66ff76ac         PUSH dword ptr [BP + -0x54]
1020:10ac  668b46b8         MOV EAX,dword ptr [BP + -0x48]
1020:10b0  05287c           ADD AX,0x7c28
1020:10b3  6650             PUSH EAX
1020:10b5  9a5801f012       CALLF 0x12f0:0158
1020:10ba  8d46c6           LEA AX,[BP + -0x3a]
1020:10bd  16               PUSH SS
1020:10be  50               PUSH AX
1020:10bf  8d46d6           LEA AX,[BP + -0x2a]
1020:10c2  16               PUSH SS
1020:10c3  50               PUSH AX
1020:10c4  8d46ce           LEA AX,[BP + -0x32]
1020:10c7  16               PUSH SS
1020:10c8  50               PUSH AX
1020:10c9  9a5c01f012       CALLF 0x12f0:015c
1020:10ce  0bc0             OR AX,AX
1020:10d0  7465             JZ 0x1020:1137
1020:10d2  8bde             MOV BX,SI
1020:10d4  8e4608           MOV ES,word ptr [BP + 0x8]
1020:10d7  81c3a84e         ADD BX,0x4ea8
1020:10db  035ebc           ADD BX,word ptr [BP + -0x44]
1020:10de  26f60780         TEST byte ptr ES:[BX],0x80
1020:10e2  750f             JNZ 0x1020:10f3
1020:10e4  8066c6fc         AND byte ptr [BP + -0x3a],0xfc
1020:10e8  8b46ca           MOV AX,word ptr [BP + -0x36]
1020:10eb  050300           ADD AX,0x3
1020:10ee  24fc             AND AL,0xfc
1020:10f0  8946ca           MOV word ptr [BP + -0x36],AX
LAB_1020_10f3:
1020:10f3  8d4ebe           LEA CX,[BP + -0x42]
1020:10f6  16               PUSH SS
1020:10f7  51               PUSH CX
1020:10f8  8d943804         LEA DX,[SI + 0x438]
1020:10fc  06               PUSH ES
1020:10fd  52               PUSH DX
1020:10fe  8d46c6           LEA AX,[BP + -0x3a]
1020:1101  16               PUSH SS
1020:1102  50               PUSH AX
1020:1103  8956a8           MOV word ptr [BP + -0x58],DX
1020:1106  8c46aa           MOV word ptr [BP + -0x56],ES
1020:1109  9a5c01f012       CALLF 0x12f0:015c
1020:110e  66ff76a8         PUSH dword ptr [BP + -0x58]
1020:1112  8d46be           LEA AX,[BP + -0x42]
1020:1115  16               PUSH SS
1020:1116  50               PUSH AX
1020:1117  9a4c01f012       CALLF 0x12f0:014c
1020:111c  8bde             MOV BX,SI
1020:111e  8e4608           MOV ES,word ptr [BP + 0x8]
1020:1121  81c3a84e         ADD BX,0x4ea8
1020:1125  035ebc           ADD BX,word ptr [BP + -0x44]
1020:1128  268b07           MOV AX,word ptr ES:[BX]
1020:112b  0c10             OR AL,0x10
1020:112d  8bde             MOV BX,SI
1020:112f  035ebc           ADD BX,word ptr [BP + -0x44]
1020:1132  268987a84e       MOV word ptr ES:[BX + 0x4ea8],AX
LAB_1020_1137:
1020:1137  8346fc02         ADD word ptr [BP + -0x4],0x2
1020:113b  ff4ef8           DEC word ptr [BP + -0x8]
1020:113e  0f854dfe         JNZ 0x1020:0f8f
1020:1142  8d46de           LEA AX,[BP + -0x22]
1020:1145  16               PUSH SS
1020:1146  50               PUSH AX
1020:1147  8bc6             MOV AX,SI
1020:1149  8b5608           MOV DX,word ptr [BP + 0x8]
1020:114c  053804           ADD AX,0x438
1020:114f  52               PUSH DX
1020:1150  50               PUSH AX
1020:1151  9a4c01f012       CALLF 0x12f0:014c
1020:1156  bf6700           MOV DI,0x67
1020:1159  8bc6             MOV AX,SI
1020:115b  8b5608           MOV DX,word ptr [BP + 0x8]
1020:115e  05a675           ADD AX,0x75a6
1020:1161  8946fc           MOV word ptr [BP + -0x4],AX
1020:1164  8956fe           MOV word ptr [BP + -0x2],DX
LAB_1020_1167:
1020:1167  c45efc           LES BX,[BP + -0x4]
1020:116a  268b07           MOV AX,word ptr ES:[BX]
1020:116d  8946f2           MOV word ptr [BP + -0xe],AX
1020:1170  c1e003           SHL AX,0x3
1020:1173  8b5608           MOV DX,word ptr [BP + 0x8]
1020:1176  03c6             ADD AX,SI
1020:1178  2d587d           SUB AX,0x7d58
1020:117b  52               PUSH DX
1020:117c  50               PUSH AX
1020:117d  8d46de           LEA AX,[BP + -0x22]
1020:1180  16               PUSH SS
1020:1181  50               PUSH AX
1020:1182  9a4c01f012       CALLF 0x12f0:014c
1020:1187  837ef265         CMP word ptr [BP + -0xe],0x65
1020:118b  7d4d             JGE 0x1020:11da
1020:118d  8e4608           MOV ES,word ptr [BP + 0x8]
1020:1190  8d9ca84e         LEA BX,[SI + 0x4ea8]
1020:1194  8b46f2           MOV AX,word ptr [BP + -0xe]
1020:1197  03c0             ADD AX,AX
1020:1199  8946bc           MOV word ptr [BP + -0x44],AX
1020:119c  03d8             ADD BX,AX
1020:119e  26f60701         TEST byte ptr ES:[BX],0x1
1020:11a2  7436             JZ 0x1020:11da
1020:11a4  8d9ca84e         LEA BX,[SI + 0x4ea8]
1020:11a8  03d8             ADD BX,AX
1020:11aa  26f60708         TEST byte ptr ES:[BX],0x8
1020:11ae  742a             JZ 0x1020:11da
1020:11b0  8d9ca84e         LEA BX,[SI + 0x4ea8]
1020:11b4  03d8             ADD BX,AX
1020:11b6  26f60780         TEST byte ptr ES:[BX],0x80
1020:11ba  741e             JZ 0x1020:11da
1020:11bc  8bc6             MOV AX,SI
1020:11be  8b4ef2           MOV CX,word ptr [BP + -0xe]
1020:11c1  c1e103           SHL CX,0x3
1020:11c4  03c1             ADD AX,CX
1020:11c6  05a875           ADD AX,0x75a8
1020:11c9  06               PUSH ES
1020:11ca  50               PUSH AX
1020:11cb  8d46de           LEA AX,[BP + -0x22]
1020:11ce  16               PUSH SS
1020:11cf  50               PUSH AX
1020:11d0  16               PUSH SS
1020:11d1  50               PUSH AX
1020:11d2  9ab4da1010       CALLF 0x1010:dab4
1020:11d7  83c40c           ADD SP,0xc
LAB_1020_11da:
1020:11da  836efc02         SUB word ptr [BP + -0x4],0x2
1020:11de  4f               DEC DI
1020:11df  7986             JNS 0x1020:1167
1020:11e1  8d46de           LEA AX,[BP + -0x22]
1020:11e4  16               PUSH SS
1020:11e5  50               PUSH AX
1020:11e6  8bc6             MOV AX,SI
1020:11e8  8b5608           MOV DX,word ptr [BP + 0x8]
1020:11eb  053804           ADD AX,0x438
1020:11ee  52               PUSH DX
1020:11ef  50               PUSH AX
1020:11f0  8d844804         LEA AX,[SI + 0x448]
1020:11f4  52               PUSH DX
1020:11f5  50               PUSH AX
1020:11f6  9ab4da1010       CALLF 0x1010:dab4
1020:11fb  83c40c           ADD SP,0xc
LAB_1020_11fe:
1020:11fe  33c0             XOR AX,AX
1020:1200  8946f0           MOV word ptr [BP + -0x10],AX
1020:1203  8946f2           MOV word ptr [BP + -0xe],AX
1020:1206  8bc6             MOV AX,SI
1020:1208  8b5608           MOV DX,word ptr [BP + 0x8]
1020:120b  2d587d           SUB AX,0x7d58
1020:120e  8bc8             MOV CX,AX
1020:1210  8956ea           MOV word ptr [BP + -0x16],DX
1020:1213  8d84a84e         LEA AX,[SI + 0x4ea8]
1020:1217  8bf8             MOV DI,AX
1020:1219  8956ee           MOV word ptr [BP + -0x12],DX
1020:121c  894ee8           MOV word ptr [BP + -0x18],CX
1020:121f  8bf1             MOV SI,CX
LAB_1020_1221:
1020:1221  8e46ee           MOV ES,word ptr [BP + -0x12]
1020:1224  26f60501         TEST byte ptr ES:[DI],0x1
1020:1228  0f843a01         JZ 0x1020:1366
1020:122c  26f60508         TEST byte ptr ES:[DI],0x8
1020:1230  0f843201         JZ 0x1020:1366
1020:1234  26f60510         TEST byte ptr ES:[DI],0x10
1020:1238  0f852a01         JNZ 0x1020:1366
1020:123c  8d46d6           LEA AX,[BP + -0x2a]
1020:123f  16               PUSH SS
1020:1240  50               PUSH AX
1020:1241  ff76ea           PUSH word ptr [BP + -0x16]
1020:1244  56               PUSH SI
1020:1245  8d8400f3         LEA AX,[SI + 0xf300]
1020:1249  ff76ea           PUSH word ptr [BP + -0x16]
1020:124c  50               PUSH AX
1020:124d  9a5801f012       CALLF 0x12f0:0158
1020:1252  8d46ce           LEA AX,[BP + -0x32]
1020:1255  16               PUSH SS
1020:1256  50               PUSH AX
1020:1257  ff76ea           PUSH word ptr [BP + -0x16]
1020:125a  56               PUSH SI
1020:125b  8d8480f9         LEA AX,[SI + 0xf980]
1020:125f  ff76ea           PUSH word ptr [BP + -0x16]
1020:1262  50               PUSH AX
1020:1263  9a5801f012       CALLF 0x12f0:0158
1020:1268  8d46c6           LEA AX,[BP + -0x3a]
1020:126b  16               PUSH SS
1020:126c  50               PUSH AX
1020:126d  8d46d6           LEA AX,[BP + -0x2a]
1020:1270  16               PUSH SS
1020:1271  50               PUSH AX
1020:1272  8d46ce           LEA AX,[BP + -0x32]
1020:1275  16               PUSH SS
1020:1276  50               PUSH AX
1020:1277  9a5c01f012       CALLF 0x12f0:015c
1020:127c  0bc0             OR AX,AX
1020:127e  0f84e400         JZ 0x1020:1366
1020:1282  897eec           MOV word ptr [BP + -0x14],DI
1020:1285  8976e8           MOV word ptr [BP + -0x18],SI
1020:1288  c746f40000       MOV word ptr [BP + -0xc],0x0
1020:128d  8b4606           MOV AX,word ptr [BP + 0x6]
1020:1290  8b5608           MOV DX,word ptr [BP + 0x8]
1020:1293  2d587d           SUB AX,0x7d58
1020:1296  8bc8             MOV CX,AX
1020:1298  8956fe           MOV word ptr [BP + -0x2],DX
1020:129b  8b4606           MOV AX,word ptr [BP + 0x6]
1020:129e  05a84e           ADD AX,0x4ea8
1020:12a1  8946f6           MOV word ptr [BP + -0xa],AX
1020:12a4  8956f8           MOV word ptr [BP + -0x8],DX
1020:12a7  894efc           MOV word ptr [BP + -0x4],CX
1020:12aa  8bf1             MOV SI,CX
LAB_1020_12ac:
1020:12ac  8b46f4           MOV AX,word ptr [BP + -0xc]
1020:12af  3946f2           CMP word ptr [BP + -0xe],AX
1020:12b2  0f842901         JZ 0x1020:13df
1020:12b6  c45ef6           LES BX,[BP + -0xa]
1020:12b9  268b07           MOV AX,word ptr ES:[BX]
1020:12bc  8946a6           MOV word ptr [BP + -0x5a],AX
1020:12bf  a802             TEST AL,0x2
1020:12c1  0f84bf00         JZ 0x1020:1384
1020:12c5  8d46de           LEA AX,[BP + -0x22]
1020:12c8  16               PUSH SS
1020:12c9  50               PUSH AX
1020:12ca  8d46c6           LEA AX,[BP + -0x3a]
1020:12cd  16               PUSH SS
1020:12ce  50               PUSH AX
1020:12cf  ff76fe           PUSH word ptr [BP + -0x2]
1020:12d2  56               PUSH SI
1020:12d3  9a5801f012       CALLF 0x12f0:0158
1020:12d8  0bc0             OR AX,AX
1020:12da  0f840101         JZ 0x1020:13df
1020:12de  8d46d6           LEA AX,[BP + -0x2a]
1020:12e1  16               PUSH SS
1020:12e2  50               PUSH AX
1020:12e3  8d46de           LEA AX,[BP + -0x22]
1020:12e6  16               PUSH SS
1020:12e7  50               PUSH AX
1020:12e8  8d8400f3         LEA AX,[SI + 0xf300]
1020:12ec  ff76fe           PUSH word ptr [BP + -0x2]
1020:12ef  50               PUSH AX
1020:12f0  9a5801f012       CALLF 0x12f0:0158
1020:12f5  8bf8             MOV DI,AX
1020:12f7  0bf8             OR DI,AX
1020:12f9  7519             JNZ 0x1020:1314
1020:12fb  8d46d6           LEA AX,[BP + -0x2a]
1020:12fe  16               PUSH SS
1020:12ff  50               PUSH AX
1020:1300  8d46de           LEA AX,[BP + -0x22]
1020:1303  16               PUSH SS
1020:1304  50               PUSH AX
1020:1305  8d8440f6         LEA AX,[SI + 0xf640]
1020:1309  ff76fe           PUSH word ptr [BP + -0x2]
1020:130c  50               PUSH AX
1020:130d  9a5801f012       CALLF 0x12f0:0158
1020:1312  8bf8             MOV DI,AX
LAB_1020_1314:
1020:1314  0bff             OR DI,DI
1020:1316  7519             JNZ 0x1020:1331
1020:1318  8d46d6           LEA AX,[BP + -0x2a]
1020:131b  16               PUSH SS
1020:131c  50               PUSH AX
1020:131d  8d46de           LEA AX,[BP + -0x22]
1020:1320  16               PUSH SS
1020:1321  50               PUSH AX
1020:1322  8d8480f9         LEA AX,[SI + 0xf980]
1020:1326  ff76fe           PUSH word ptr [BP + -0x2]
1020:1329  50               PUSH AX
1020:132a  9a5801f012       CALLF 0x12f0:0158
1020:132f  8bf8             MOV DI,AX
LAB_1020_1331:
1020:1331  0bff             OR DI,DI
1020:1333  7519             JNZ 0x1020:134e
1020:1335  8d46d6           LEA AX,[BP + -0x2a]
1020:1338  16               PUSH SS
1020:1339  50               PUSH AX
1020:133a  8d46de           LEA AX,[BP + -0x22]
1020:133d  16               PUSH SS
1020:133e  50               PUSH AX
1020:133f  8d84c0fc         LEA AX,[SI + 0xfcc0]
1020:1343  ff76fe           PUSH word ptr [BP + -0x2]
1020:1346  50               PUSH AX
1020:1347  9a5801f012       CALLF 0x12f0:0158
1020:134c  8bf8             MOV DI,AX
LAB_1020_134e:
1020:134e  0bff             OR DI,DI
1020:1350  0f848b00         JZ 0x1020:13df
LAB_1020_1354:
1020:1354  8b7eec           MOV DI,word ptr [BP + -0x14]
1020:1357  8e46ee           MOV ES,word ptr [BP + -0x12]
1020:135a  26800d10         OR byte ptr ES:[DI],0x10
1020:135e  c746f00100       MOV word ptr [BP + -0x10],0x1
LAB_1020_1363:
1020:1363  8b76e8           MOV SI,word ptr [BP + -0x18]
LAB_1020_1366:
1020:1366  83c608           ADD SI,0x8
1020:1369  83c702           ADD DI,0x2
1020:136c  ff46f2           INC word ptr [BP + -0xe]
1020:136f  837ef265         CMP word ptr [BP + -0xe],0x65
1020:1373  0f8caafe         JL 0x1020:1221
1020:1377  837ef000         CMP word ptr [BP + -0x10],0x0
1020:137b  747b             JZ 0x1020:13f8
1020:137d  8b7606           MOV SI,word ptr [BP + 0x6]
1020:1380  e97bfe           JMP 0x1020:11fe
LAB_1020_1384:
1020:1384  f646a610         TEST byte ptr [BP + -0x5a],0x10
1020:1388  7455             JZ 0x1020:13df
1020:138a  8d46de           LEA AX,[BP + -0x22]
1020:138d  16               PUSH SS
1020:138e  50               PUSH AX
1020:138f  8d46c6           LEA AX,[BP + -0x3a]
1020:1392  16               PUSH SS
1020:1393  50               PUSH AX
1020:1394  ff76fe           PUSH word ptr [BP + -0x2]
1020:1397  56               PUSH SI
1020:1398  9a5801f012       CALLF 0x12f0:0158
1020:139d  0bc0             OR AX,AX
1020:139f  743e             JZ 0x1020:13df
1020:13a1  8d46d6           LEA AX,[BP + -0x2a]
1020:13a4  16               PUSH SS
1020:13a5  50               PUSH AX
1020:13a6  8d46de           LEA AX,[BP + -0x22]
1020:13a9  16               PUSH SS
1020:13aa  50               PUSH AX
1020:13ab  8d8400f3         LEA AX,[SI + 0xf300]
1020:13af  ff76fe           PUSH word ptr [BP + -0x2]
1020:13b2  50               PUSH AX
1020:13b3  9a5801f012       CALLF 0x12f0:0158
1020:13b8  8946fa           MOV word ptr [BP + -0x6],AX
1020:13bb  0bc0             OR AX,AX
1020:13bd  751a             JNZ 0x1020:13d9
1020:13bf  8d46d6           LEA AX,[BP + -0x2a]
1020:13c2  16               PUSH SS
1020:13c3  50               PUSH AX
1020:13c4  8d46de           LEA AX,[BP + -0x22]
1020:13c7  16               PUSH SS
1020:13c8  50               PUSH AX
1020:13c9  8d8480f9         LEA AX,[SI + 0xf980]
1020:13cd  ff76fe           PUSH word ptr [BP + -0x2]
1020:13d0  50               PUSH AX
1020:13d1  9a5801f012       CALLF 0x12f0:0158
1020:13d6  8946fa           MOV word ptr [BP + -0x6],AX
LAB_1020_13d9:
1020:13d9  0bc0             OR AX,AX
1020:13db  0f8575ff         JNZ 0x1020:1354
LAB_1020_13df:
1020:13df  83c608           ADD SI,0x8
1020:13e2  8346f602         ADD word ptr [BP + -0xa],0x2
1020:13e6  ff46f4           INC word ptr [BP + -0xc]
1020:13e9  837ef465         CMP word ptr [BP + -0xc],0x65
1020:13ed  0f8cbbfe         JL 0x1020:12ac
1020:13f1  8b7eec           MOV DI,word ptr [BP + -0x14]
1020:13f4  e96cff           JMP 0x1020:1363
LAB_1020_13f8:
1020:13f8  837ee601         CMP word ptr [BP + -0x1a],0x1
1020:13fc  1bc0             SBB AX,AX
1020:13fe  250200           AND AX,0x2
1020:1401  48               DEC AX
1020:1402  5e               POP SI
1020:1403  5f               POP DI
1020:1404  c9               LEAVE
1020:1405  ca0400           RETF 0x4

; ==== stage_BuildClipRegion ====
1020:1408  c8180000         ENTER 0x18,0x0
1020:140c  57               PUSH DI
1020:140d  56               PUSH SI
1020:140e  8b7e06           MOV DI,word ptr [BP + 0x6]
1020:1411  8e4608           MOV ES,word ptr [BP + 0x8]
1020:1414  2683bd040500     CMP word ptr ES:[DI + 0x504],0x0
1020:141a  7508             JNZ 0x1020:1424
1020:141c  33c0             XOR AX,AX
1020:141e  5e               POP SI
1020:141f  5f               POP DI
1020:1420  c9               LEAVE
1020:1421  ca0400           RETF 0x4
LAB_1020_1424:
1020:1424  26ffb53404       PUSH word ptr ES:[DI + 0x434]
1020:1429  666a00           PUSH 0x0
1020:142c  666a00           PUSH 0x0
1020:142f  9adc00f012       CALLF 0x12f0:00dc
1020:1434  c746f60000       MOV word ptr [BP + -0xa],0x0
1020:1439  8bc7             MOV AX,DI
1020:143b  8b5608           MOV DX,word ptr [BP + 0x8]
1020:143e  2d587d           SUB AX,0x7d58
1020:1441  8bf0             MOV SI,AX
1020:1443  8956f4           MOV word ptr [BP + -0xc],DX
1020:1446  8d85a84e         LEA AX,[DI + 0x4ea8]
1020:144a  8946fc           MOV word ptr [BP + -0x4],AX
1020:144d  8956fe           MOV word ptr [BP + -0x2],DX
1020:1450  c746f86500       MOV word ptr [BP + -0x8],0x65
LAB_1020_1455:
1020:1455  c45efc           LES BX,[BP + -0x4]
1020:1458  26f60702         TEST byte ptr ES:[BX],0x2
1020:145c  0f84a901         JZ 0x1020:1609
1020:1460  8d46ea           LEA AX,[BP + -0x16]
1020:1463  16               PUSH SS
1020:1464  50               PUSH AX
1020:1465  ff76f4           PUSH word ptr [BP + -0xc]
1020:1468  56               PUSH SI
1020:1469  8d8440f6         LEA AX,[SI + 0xf640]
1020:146d  ff76f4           PUSH word ptr [BP + -0xc]
1020:1470  50               PUSH AX
1020:1471  9a5801f012       CALLF 0x12f0:0158
1020:1476  0bc0             OR AX,AX
1020:1478  7437             JZ 0x1020:14b1
1020:147a  8e4608           MOV ES,word ptr [BP + 0x8]
1020:147d  26ffb53604       PUSH word ptr ES:[DI + 0x436]
1020:1482  ff76ea           PUSH word ptr [BP + -0x16]
1020:1485  ff76ec           PUSH word ptr [BP + -0x14]
1020:1488  ff76ee           PUSH word ptr [BP + -0x12]
1020:148b  ff76f0           PUSH word ptr [BP + -0x10]
1020:148e  9adc00f012       CALLF 0x12f0:00dc
1020:1493  8e4608           MOV ES,word ptr [BP + 0x8]
1020:1496  26ffb53404       PUSH word ptr ES:[DI + 0x434]
1020:149b  26ffb53404       PUSH word ptr ES:[DI + 0x434]
1020:14a0  26ffb53604       PUSH word ptr ES:[DI + 0x436]
1020:14a5  6a02             PUSH 0x2
1020:14a7  9ab000f012       CALLF 0x12f0:00b0
1020:14ac  c746f60100       MOV word ptr [BP + -0xa],0x1
LAB_1020_14b1:
1020:14b1  8d46ea           LEA AX,[BP + -0x16]
1020:14b4  16               PUSH SS
1020:14b5  50               PUSH AX
1020:14b6  ff76f4           PUSH word ptr [BP + -0xc]
1020:14b9  56               PUSH SI
1020:14ba  8d84c0fc         LEA AX,[SI + 0xfcc0]
1020:14be  ff76f4           PUSH word ptr [BP + -0xc]
1020:14c1  50               PUSH AX
1020:14c2  9a5801f012       CALLF 0x12f0:0158
1020:14c7  0bc0             OR AX,AX
1020:14c9  7437             JZ 0x1020:1502
1020:14cb  8e4608           MOV ES,word ptr [BP + 0x8]
1020:14ce  26ffb53604       PUSH word ptr ES:[DI + 0x436]
1020:14d3  ff76ea           PUSH word ptr [BP + -0x16]
1020:14d6  ff76ec           PUSH word ptr [BP + -0x14]
1020:14d9  ff76ee           PUSH word ptr [BP + -0x12]
1020:14dc  ff76f0           PUSH word ptr [BP + -0x10]
1020:14df  9adc00f012       CALLF 0x12f0:00dc
1020:14e4  8e4608           MOV ES,word ptr [BP + 0x8]
1020:14e7  26ffb53404       PUSH word ptr ES:[DI + 0x434]
1020:14ec  26ffb53404       PUSH word ptr ES:[DI + 0x434]
1020:14f1  26ffb53604       PUSH word ptr ES:[DI + 0x436]
1020:14f6  6a02             PUSH 0x2
1020:14f8  9ab000f012       CALLF 0x12f0:00b0
1020:14fd  c746f60100       MOV word ptr [BP + -0xa],0x1
LAB_1020_1502:
1020:1502  c45efc           LES BX,[BP + -0x4]
1020:1505  268b07           MOV AX,word ptr ES:[BX]
1020:1508  8946e8           MOV word ptr [BP + -0x18],AX
1020:150b  a801             TEST AL,0x1
1020:150d  0f84d700         JZ 0x1020:15e8
1020:1511  f646e808         TEST byte ptr [BP + -0x18],0x8
1020:1515  0f84cf00         JZ 0x1020:15e8
1020:1519  8d8440f6         LEA AX,[SI + 0xf640]
1020:151d  ff76f4           PUSH word ptr [BP + -0xc]
1020:1520  50               PUSH AX
1020:1521  8d8400f3         LEA AX,[SI + 0xf300]
1020:1525  ff76f4           PUSH word ptr [BP + -0xc]
1020:1528  50               PUSH AX
1020:1529  9a4c01f012       CALLF 0x12f0:014c
1020:152e  8d46ea           LEA AX,[BP + -0x16]
1020:1531  16               PUSH SS
1020:1532  50               PUSH AX
1020:1533  ff76f4           PUSH word ptr [BP + -0xc]
1020:1536  56               PUSH SI
1020:1537  8d8400f3         LEA AX,[SI + 0xf300]
1020:153b  ff76f4           PUSH word ptr [BP + -0xc]
1020:153e  50               PUSH AX
1020:153f  9a5801f012       CALLF 0x12f0:0158
1020:1544  0bc0             OR AX,AX
1020:1546  7437             JZ 0x1020:157f
1020:1548  8e4608           MOV ES,word ptr [BP + 0x8]
1020:154b  26ffb53604       PUSH word ptr ES:[DI + 0x436]
1020:1550  ff76ea           PUSH word ptr [BP + -0x16]
1020:1553  ff76ec           PUSH word ptr [BP + -0x14]
1020:1556  ff76ee           PUSH word ptr [BP + -0x12]
1020:1559  ff76f0           PUSH word ptr [BP + -0x10]
1020:155c  9adc00f012       CALLF 0x12f0:00dc
1020:1561  8e4608           MOV ES,word ptr [BP + 0x8]
1020:1564  26ffb53404       PUSH word ptr ES:[DI + 0x434]
1020:1569  26ffb53404       PUSH word ptr ES:[DI + 0x434]
1020:156e  26ffb53604       PUSH word ptr ES:[DI + 0x436]
1020:1573  6a02             PUSH 0x2
1020:1575  9ab000f012       CALLF 0x12f0:00b0
1020:157a  c746f60100       MOV word ptr [BP + -0xa],0x1
LAB_1020_157f:
1020:157f  8d84c0fc         LEA AX,[SI + 0xfcc0]
1020:1583  ff76f4           PUSH word ptr [BP + -0xc]
1020:1586  50               PUSH AX
1020:1587  8d8480f9         LEA AX,[SI + 0xf980]
1020:158b  ff76f4           PUSH word ptr [BP + -0xc]
1020:158e  50               PUSH AX
1020:158f  9a4c01f012       CALLF 0x12f0:014c
1020:1594  8d46ea           LEA AX,[BP + -0x16]
1020:1597  16               PUSH SS
1020:1598  50               PUSH AX
1020:1599  ff76f4           PUSH word ptr [BP + -0xc]
1020:159c  56               PUSH SI
1020:159d  8d8480f9         LEA AX,[SI + 0xf980]
1020:15a1  ff76f4           PUSH word ptr [BP + -0xc]
1020:15a4  50               PUSH AX
1020:15a5  9a5801f012       CALLF 0x12f0:0158
1020:15aa  0bc0             OR AX,AX
1020:15ac  7454             JZ 0x1020:1602
1020:15ae  8e4608           MOV ES,word ptr [BP + 0x8]
1020:15b1  26ffb53604       PUSH word ptr ES:[DI + 0x436]
1020:15b6  ff76ea           PUSH word ptr [BP + -0x16]
1020:15b9  ff76ec           PUSH word ptr [BP + -0x14]
1020:15bc  ff76ee           PUSH word ptr [BP + -0x12]
1020:15bf  ff76f0           PUSH word ptr [BP + -0x10]
1020:15c2  9adc00f012       CALLF 0x12f0:00dc
1020:15c7  8e4608           MOV ES,word ptr [BP + 0x8]
1020:15ca  26ffb53404       PUSH word ptr ES:[DI + 0x434]
1020:15cf  26ffb53404       PUSH word ptr ES:[DI + 0x434]
1020:15d4  26ffb53604       PUSH word ptr ES:[DI + 0x436]
1020:15d9  6a02             PUSH 0x2
1020:15db  9ab000f012       CALLF 0x12f0:00b0
1020:15e0  c746f60100       MOV word ptr [BP + -0xa],0x1
1020:15e5  eb1b             JMP 0x1020:1602
LAB_1020_15e8:
1020:15e8  8d8440f6         LEA AX,[SI + 0xf640]
1020:15ec  ff76f4           PUSH word ptr [BP + -0xc]
1020:15ef  50               PUSH AX
1020:15f0  9a4801f012       CALLF 0x12f0:0148
1020:15f5  8d84c0fc         LEA AX,[SI + 0xfcc0]
1020:15f9  ff76f4           PUSH word ptr [BP + -0xc]
1020:15fc  50               PUSH AX
1020:15fd  9a4801f012       CALLF 0x12f0:0148
LAB_1020_1602:
1020:1602  c45efc           LES BX,[BP + -0x4]
1020:1605  268027fd         AND byte ptr ES:[BX],0xfd
LAB_1020_1609:
1020:1609  83c608           ADD SI,0x8
1020:160c  8346fc02         ADD word ptr [BP + -0x4],0x2
1020:1610  ff4ef8           DEC word ptr [BP + -0x8]
1020:1613  0f853efe         JNZ 0x1020:1455
1020:1617  8b46f6           MOV AX,word ptr [BP + -0xa]
1020:161a  5e               POP SI
1020:161b  5f               POP DI
1020:161c  c9               LEAVE
1020:161d  ca0400           RETF 0x4

; ==== stage_SortDrawOrder ====
1020:1620  c83a0000         ENTER 0x3a,0x0
1020:1624  57               PUSH DI
1020:1625  56               PUSH SI
1020:1626  c47606           LES SI,[BP + 0x6]
1020:1629  2683bc140500     CMP word ptr ES:[SI + 0x514],0x0
1020:162f  0f846e01         JZ 0x1020:17a1
1020:1633  268b9c1605       MOV BX,word ptr ES:[SI + 0x516]
1020:1638  268b841a05       MOV AX,word ptr ES:[SI + 0x51a]
1020:163d  2bc3             SUB AX,BX
1020:163f  3d4000           CMP AX,0x40
1020:1642  7e08             JLE 0x1020:164c
1020:1644  8d4740           LEA AX,[BX + 0x40]
1020:1647  2689841a05       MOV word ptr ES:[SI + 0x51a],AX
LAB_1020_164c:
1020:164c  268b841c05       MOV AX,word ptr ES:[SI + 0x51c]
1020:1651  262b841805       SUB AX,word ptr ES:[SI + 0x518]
1020:1656  3d4000           CMP AX,0x40
1020:1659  7e0d             JLE 0x1020:1668
1020:165b  268b841805       MOV AX,word ptr ES:[SI + 0x518]
1020:1660  054000           ADD AX,0x40
1020:1663  2689841c05       MOV word ptr ES:[SI + 0x51c],AX
LAB_1020_1668:
1020:1668  662683bcfc4c00   CMP dword ptr ES:[SI + 0x4cfc],0x0
1020:166f  7509             JNZ 0x1020:167a
LAB_1020_1671:
1020:1671  b8ffff           MOV AX,0xffff
1020:1674  5e               POP SI
1020:1675  5f               POP DI
1020:1676  c9               LEAVE
1020:1677  ca0400           RETF 0x4
LAB_1020_167a:
1020:167a  66268b845604     MOV EAX,dword ptr ES:[SI + 0x456]
1020:1680  668946e4         MOV dword ptr [BP + -0x1c],EAX
1020:1684  268b9c1605       MOV BX,word ptr ES:[SI + 0x516]
1020:1689  8bc3             MOV AX,BX
1020:168b  99               CWD
1020:168c  895eec           MOV word ptr [BP + -0x14],BX
1020:168f  8956ee           MOV word ptr [BP + -0x12],DX
1020:1692  268b8c1a05       MOV CX,word ptr ES:[SI + 0x51a]
1020:1697  8bc1             MOV AX,CX
1020:1699  8956d8           MOV word ptr [BP + -0x28],DX
1020:169c  99               CWD
1020:169d  894ee0           MOV word ptr [BP + -0x20],CX
1020:16a0  8956e2           MOV word ptr [BP + -0x1e],DX
1020:16a3  8956d4           MOV word ptr [BP + -0x2c],DX
1020:16a6  66260fbf841c05   MOVSX EAX,word ptr ES:[SI + 0x51c]
1020:16ad  668946ce         MOV dword ptr [BP + -0x32],EAX
1020:16b1  66b8e0010000     MOV EAX,0x1e0
1020:16b7  662b46ce         SUB EAX,dword ptr [BP + -0x32]
1020:16bb  668946f0         MOV dword ptr [BP + -0x10],EAX
1020:16bf  66260fbf841805   MOVSX EAX,word ptr ES:[SI + 0x518]
1020:16c6  668946ca         MOV dword ptr [BP + -0x36],EAX
1020:16ca  66b8e0010000     MOV EAX,0x1e0
1020:16d0  662b46ca         SUB EAX,dword ptr [BP + -0x36]
1020:16d4  668946e8         MOV dword ptr [BP + -0x18],EAX
1020:16d8  8b56d8           MOV DX,word ptr [BP + -0x28]
1020:16db  3956d4           CMP word ptr [BP + -0x2c],DX
1020:16de  7c91             JL 0x1020:1671
1020:16e0  7f04             JG 0x1020:16e6
1020:16e2  3bcb             CMP CX,BX
1020:16e4  768b             JBE 0x1020:1671
LAB_1020_16e6:
1020:16e6  668b46f0         MOV EAX,dword ptr [BP + -0x10]
1020:16ea  663946e8         CMP dword ptr [BP + -0x18],EAX
1020:16ee  7e81             JLE 0x1020:1671
1020:16f0  8b46e0           MOV AX,word ptr [BP + -0x20]
1020:16f3  8b56e2           MOV DX,word ptr [BP + -0x1e]
1020:16f6  2b46ec           SUB AX,word ptr [BP + -0x14]
1020:16f9  1b56ee           SBB DX,word ptr [BP + -0x12]
1020:16fc  8946de           MOV word ptr [BP + -0x22],AX
1020:16ff  8b7ee8           MOV DI,word ptr [BP + -0x18]
1020:1702  2b7ef0           SUB DI,word ptr [BP + -0x10]
1020:1705  8946c6           MOV word ptr [BP + -0x3a],AX
1020:1708  8956c8           MOV word ptr [BP + -0x38],DX
1020:170b  668b46e4         MOV EAX,dword ptr [BP + -0x1c]
1020:170f  66f76ef0         IMUL dword ptr [BP + -0x10]
1020:1713  660346ec         ADD EAX,dword ptr [BP + -0x14]
1020:1717  668bd0           MOV EDX,EAX
1020:171a  66c1ea10         SHR EDX,0x10
1020:171e  2603845204       ADD AX,word ptr ES:[SI + 0x452]
1020:1723  83d200           ADC DX,0x0
1020:1726  b96800           MOV CX,0x68
1020:1729  d3e2             SHL DX,CL
1020:172b  2603945404       ADD DX,word ptr ES:[SI + 0x454]
1020:1730  8946fc           MOV word ptr [BP + -0x4],AX
1020:1733  8956fe           MOV word ptr [BP + -0x2],DX
1020:1736  668b46e4         MOV EAX,dword ptr [BP + -0x1c]
1020:173a  662b46c6         SUB EAX,dword ptr [BP + -0x3a]
1020:173e  668946f4         MOV dword ptr [BP + -0xc],EAX
1020:1742  66268b845c04     MOV EAX,dword ptr ES:[SI + 0x45c]
1020:1748  668946f8         MOV dword ptr [BP + -0x8],EAX
1020:174c  0bff             OR DI,DI
1020:174e  7e51             JLE 0x1020:17a1
1020:1750  897ef0           MOV word ptr [BP + -0x10],DI
LAB_1020_1753:
1020:1753  c746f20000       MOV word ptr [BP + -0xe],0x0
1020:1758  837ede00         CMP word ptr [BP + -0x22],0x0
1020:175c  7e2b             JLE 0x1020:1789
1020:175e  8b76de           MOV SI,word ptr [BP + -0x22]
LAB_1020_1761:
1020:1761  c45ef8           LES BX,[BP + -0x8]
1020:1764  8346f801         ADD word ptr [BP + -0x8],0x1
1020:1768  7305             JNC 0x1020:176f
1020:176a  8146fa6c00       ADD word ptr [BP + -0x6],0x6c
LAB_1020_176f:
1020:176f  268a07           MOV AL,byte ptr ES:[BX]
1020:1772  c45efc           LES BX,[BP + -0x4]
1020:1775  8346fc01         ADD word ptr [BP + -0x4],0x1
1020:1779  7305             JNC 0x1020:1780
1020:177b  8146fe6c00       ADD word ptr [BP + -0x2],0x6c
LAB_1020_1780:
1020:1780  268807           MOV byte ptr ES:[BX],AL
1020:1783  4e               DEC SI
1020:1784  75db             JNZ 0x1020:1761
1020:1786  8e4608           MOV ES,word ptr [BP + 0x8]
LAB_1020_1789:
1020:1789  2bc0             SUB AX,AX
1020:178b  8b4ef4           MOV CX,word ptr [BP + -0xc]
1020:178e  014efc           ADD word ptr [BP + -0x4],CX
1020:1791  1346f6           ADC AX,word ptr [BP + -0xa]
1020:1794  b96800           MOV CX,0x68
1020:1797  d3e0             SHL AX,CL
1020:1799  0146fe           ADD word ptr [BP + -0x2],AX
1020:179c  ff4ef0           DEC word ptr [BP + -0x10]
1020:179f  75b2             JNZ 0x1020:1753
LAB_1020_17a1:
1020:17a1  8b5e06           MOV BX,word ptr [BP + 0x6]
1020:17a4  b80100           MOV AX,0x1
1020:17a7  26c78714050000   MOV word ptr ES:[BX + 0x514],0x0
1020:17ae  5e               POP SI
1020:17af  5f               POP DI
1020:17b0  c9               LEAVE
1020:17b1  ca0400           RETF 0x4

; ==== stage_CollectOverlaps ====
1020:17b4  c8380000         ENTER 0x38,0x0
1020:17b8  57               PUSH DI
1020:17b9  56               PUSH SI
1020:17ba  c47e06           LES DI,[BP + 0x6]
1020:17bd  662683bdfc4c00   CMP dword ptr ES:[DI + 0x4cfc],0x0
1020:17c4  7406             JZ 0x1020:17cc
1020:17c6  b80100           MOV AX,0x1
1020:17c9  eb03             JMP 0x1020:17ce
LAB_1020_17cc:
1020:17cc  33c0             XOR AX,AX
LAB_1020_17ce:
1020:17ce  8946dc           MOV word ptr [BP + -0x24],AX
1020:17d1  0bc0             OR AX,AX
1020:17d3  741d             JZ 0x1020:17f2
1020:17d5  8d851605         LEA AX,[DI + 0x516]
1020:17d9  06               PUSH ES
1020:17da  50               PUSH AX
1020:17db  8d854004         LEA AX,[DI + 0x440]
1020:17df  06               PUSH ES
1020:17e0  50               PUSH AX
1020:17e1  8d85d078         LEA AX,[DI + 0x78d0]
1020:17e5  06               PUSH ES
1020:17e6  50               PUSH AX
1020:17e7  9a5801f012       CALLF 0x12f0:0158
1020:17ec  8946dc           MOV word ptr [BP + -0x24],AX
1020:17ef  8e4608           MOV ES,word ptr [BP + 0x8]
LAB_1020_17f2:
1020:17f2  0bc0             OR AX,AX
1020:17f4  0f846601         JZ 0x1020:195e
1020:17f8  268b851a05       MOV AX,word ptr ES:[DI + 0x51a]
1020:17fd  262b851605       SUB AX,word ptr ES:[DI + 0x516]
1020:1802  3d4000           CMP AX,0x40
1020:1805  7e0d             JLE 0x1020:1814
1020:1807  268b851605       MOV AX,word ptr ES:[DI + 0x516]
1020:180c  054000           ADD AX,0x40
1020:180f  2689851a05       MOV word ptr ES:[DI + 0x51a],AX
LAB_1020_1814:
1020:1814  268b851c05       MOV AX,word ptr ES:[DI + 0x51c]
1020:1819  262b851805       SUB AX,word ptr ES:[DI + 0x518]
1020:181e  3d4000           CMP AX,0x40
1020:1821  7e0d             JLE 0x1020:1830
1020:1823  268b851805       MOV AX,word ptr ES:[DI + 0x518]
1020:1828  054000           ADD AX,0x40
1020:182b  2689851c05       MOV word ptr ES:[DI + 0x51c],AX
LAB_1020_1830:
1020:1830  66268b855604     MOV EAX,dword ptr ES:[DI + 0x456]
1020:1836  668946e4         MOV dword ptr [BP + -0x1c],EAX
1020:183a  268b851605       MOV AX,word ptr ES:[DI + 0x516]
1020:183f  99               CWD
1020:1840  8946ec           MOV word ptr [BP + -0x14],AX
1020:1843  8956ee           MOV word ptr [BP + -0x12],DX
1020:1846  8bc8             MOV CX,AX
1020:1848  268b851a05       MOV AX,word ptr ES:[DI + 0x51a]
1020:184d  8bda             MOV BX,DX
1020:184f  99               CWD
1020:1850  8946e0           MOV word ptr [BP + -0x20],AX
1020:1853  8956e2           MOV word ptr [BP + -0x1e],DX
1020:1856  8bf0             MOV SI,AX
1020:1858  8956d6           MOV word ptr [BP + -0x2a],DX
1020:185b  66260fbf851c05   MOVSX EAX,word ptr ES:[DI + 0x51c]
1020:1862  668946d0         MOV dword ptr [BP + -0x30],EAX
1020:1866  66b8e0010000     MOV EAX,0x1e0
1020:186c  662b46d0         SUB EAX,dword ptr [BP + -0x30]
1020:1870  668946f0         MOV dword ptr [BP + -0x10],EAX
1020:1874  66260fbf851805   MOVSX EAX,word ptr ES:[DI + 0x518]
1020:187b  668946cc         MOV dword ptr [BP + -0x34],EAX
1020:187f  66b8e0010000     MOV EAX,0x1e0
1020:1885  662b46cc         SUB EAX,dword ptr [BP + -0x34]
1020:1889  668946e8         MOV dword ptr [BP + -0x18],EAX
1020:188d  3b5ed6           CMP BX,word ptr [BP + -0x2a]
1020:1890  0f8fc000         JG 0x1020:1954
1020:1894  7c06             JL 0x1020:189c
1020:1896  3bce             CMP CX,SI
1020:1898  0f83b800         JNC 0x1020:1954
LAB_1020_189c:
1020:189c  668b46f0         MOV EAX,dword ptr [BP + -0x10]
1020:18a0  663946e8         CMP dword ptr [BP + -0x18],EAX
1020:18a4  0f8eac00         JLE 0x1020:1954
1020:18a8  8b46e0           MOV AX,word ptr [BP + -0x20]
1020:18ab  8b56e2           MOV DX,word ptr [BP + -0x1e]
1020:18ae  2bc1             SUB AX,CX
1020:18b0  1bd3             SBB DX,BX
1020:18b2  8946de           MOV word ptr [BP + -0x22],AX
1020:18b5  8b76e8           MOV SI,word ptr [BP + -0x18]
1020:18b8  2b76f0           SUB SI,word ptr [BP + -0x10]
1020:18bb  8946c8           MOV word ptr [BP + -0x38],AX
1020:18be  8956ca           MOV word ptr [BP + -0x36],DX
1020:18c1  668b46e4         MOV EAX,dword ptr [BP + -0x1c]
1020:18c5  66f76ef0         IMUL dword ptr [BP + -0x10]
1020:18c9  660346ec         ADD EAX,dword ptr [BP + -0x14]
1020:18cd  668bd0           MOV EDX,EAX
1020:18d0  66c1ea10         SHR EDX,0x10
1020:18d4  2603855204       ADD AX,word ptr ES:[DI + 0x452]
1020:18d9  83d200           ADC DX,0x0
1020:18dc  b96800           MOV CX,0x68
1020:18df  d3e2             SHL DX,CL
1020:18e1  2603955404       ADD DX,word ptr ES:[DI + 0x454]
1020:18e6  8946fc           MOV word ptr [BP + -0x4],AX
1020:18e9  8956fe           MOV word ptr [BP + -0x2],DX
1020:18ec  668b46e4         MOV EAX,dword ptr [BP + -0x1c]
1020:18f0  662b46c8         SUB EAX,dword ptr [BP + -0x38]
1020:18f4  668946f4         MOV dword ptr [BP + -0xc],EAX
1020:18f8  66268b855c04     MOV EAX,dword ptr ES:[DI + 0x45c]
1020:18fe  668946f8         MOV dword ptr [BP + -0x8],EAX
1020:1902  0bf6             OR SI,SI
1020:1904  7e58             JLE 0x1020:195e
1020:1906  8976f0           MOV word ptr [BP + -0x10],SI
LAB_1020_1909:
1020:1909  837ede00         CMP word ptr [BP + -0x22],0x0
1020:190d  7e2b             JLE 0x1020:193a
1020:190f  8b76de           MOV SI,word ptr [BP + -0x22]
LAB_1020_1912:
1020:1912  c45efc           LES BX,[BP + -0x4]
1020:1915  8346fc01         ADD word ptr [BP + -0x4],0x1
1020:1919  7305             JNC 0x1020:1920
1020:191b  8146fe6c00       ADD word ptr [BP + -0x2],0x6c
LAB_1020_1920:
1020:1920  268a07           MOV AL,byte ptr ES:[BX]
1020:1923  c45ef8           LES BX,[BP + -0x8]
1020:1926  8346f801         ADD word ptr [BP + -0x8],0x1
1020:192a  7305             JNC 0x1020:1931
1020:192c  8146fa6c00       ADD word ptr [BP + -0x6],0x6c
LAB_1020_1931:
1020:1931  268807           MOV byte ptr ES:[BX],AL
1020:1934  4e               DEC SI
1020:1935  75db             JNZ 0x1020:1912
1020:1937  8e4608           MOV ES,word ptr [BP + 0x8]
LAB_1020_193a:
1020:193a  2bc0             SUB AX,AX
1020:193c  8b4ef4           MOV CX,word ptr [BP + -0xc]
1020:193f  014efc           ADD word ptr [BP + -0x4],CX
1020:1942  1346f6           ADC AX,word ptr [BP + -0xa]
1020:1945  b96800           MOV CX,0x68
1020:1948  d3e0             SHL AX,CL
1020:194a  0146fe           ADD word ptr [BP + -0x2],AX
1020:194d  ff4ef0           DEC word ptr [BP + -0x10]
1020:1950  75b7             JNZ 0x1020:1909
1020:1952  eb0a             JMP 0x1020:195e
LAB_1020_1954:
1020:1954  b8ffff           MOV AX,0xffff
1020:1957  5e               POP SI
1020:1958  5f               POP DI
1020:1959  c9               LEAVE
1020:195a  ca0400           RETF 0x4
LAB_1020_195e:
1020:195e  8b5e06           MOV BX,word ptr [BP + 0x6]
1020:1961  8b46dc           MOV AX,word ptr [BP + -0x24]
1020:1964  2689871405       MOV word ptr ES:[BX + 0x514],AX
1020:1969  b80100           MOV AX,0x1
1020:196c  5e               POP SI
1020:196d  5f               POP DI
1020:196e  c9               LEAVE
1020:196f  ca0400           RETF 0x4

; ==== stage_DrawSprite ====
1020:1972  55               PUSH BP
1020:1973  8bec             MOV BP,SP
1020:1975  56               PUSH SI
1020:1976  c47606           LES SI,[BP + 0x6]
1020:1979  2683bc140500     CMP word ptr ES:[SI + 0x514],0x0
1020:197f  745a             JZ 0x1020:19db
1020:1981  26f684724f01     TEST byte ptr ES:[SI + 0x4f72],0x1
1020:1987  7449             JZ 0x1020:19d2
1020:1989  26f684724f08     TEST byte ptr ES:[SI + 0x4f72],0x8
1020:198f  7441             JZ 0x1020:19d2
1020:1991  26808c724f10     OR byte ptr ES:[SI + 0x4f72],0x10
1020:1997  662683bc5c4b00   CMP dword ptr ES:[SI + 0x4b5c],0x0
1020:199e  7416             JZ 0x1020:19b6
1020:19a0  6a65             PUSH 0x65
1020:19a2  8bc6             MOV AX,SI
1020:19a4  8b5608           MOV DX,word ptr [BP + 0x8]
1020:19a7  051605           ADD AX,0x516
1020:19aa  52               PUSH DX
1020:19ab  50               PUSH AX
1020:19ac  52               PUSH DX
1020:19ad  56               PUSH SI
1020:19ae  9a6abf1810       CALLF 0x1018:bf6a
1020:19b3  eb1d             JMP 0x1020:19d2
LAB_1020_19b6:
1020:19b6  662683bc9c4e00   CMP dword ptr ES:[SI + 0x4e9c],0x0
1020:19bd  7413             JZ 0x1020:19d2
1020:19bf  6a65             PUSH 0x65
1020:19c1  8bc6             MOV AX,SI
1020:19c3  8b5608           MOV DX,word ptr [BP + 0x8]
1020:19c6  051605           ADD AX,0x516
1020:19c9  52               PUSH DX
1020:19ca  50               PUSH AX
1020:19cb  52               PUSH DX
1020:19cc  56               PUSH SI
1020:19cd  9ad8e11810       CALLF 0x1018:e1d8
LAB_1020_19d2:
1020:19d2  8e4608           MOV ES,word ptr [BP + 0x8]
1020:19d5  2680a4724fef     AND byte ptr ES:[SI + 0x4f72],0xef
LAB_1020_19db:
1020:19db  b80100           MOV AX,0x1
1020:19de  5e               POP SI
1020:19df  c9               LEAVE
1020:19e0  ca0400           RETF 0x4
