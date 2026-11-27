
; ==== LoadGridCmnd ====
1010:0000  c80a0000         ENTER 0xa,0x0
1010:0004  57               PUSH DI
1010:0005  56               PUSH SI
1010:0006  8b7606           MOV SI,word ptr [BP + 0x6]
1010:0009  6633c0           XOR EAX,EAX
1010:000c  8946fc           MOV word ptr [BP + -0x4],AX
1010:000f  8bde             MOV BX,SI
1010:0011  8b5608           MOV DX,word ptr [BP + 0x8]
1010:0014  83c33e           ADD BX,0x3e
1010:0017  66b906000000     MOV ECX,0x6
1010:001d  8bfb             MOV DI,BX
1010:001f  8ec2             MOV ES,DX
1010:0021  f366ab           STOSD.REP ES:DI
1010:0024  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1010:0028  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1010:002c  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1010:0031  7306             JNC 0x1010:0039
1010:0033  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1010_0039:
1010:0039  8bd8             MOV BX,AX
1010:003b  8ec2             MOV ES,DX
1010:003d  268a07           MOV AL,byte ptr ES:[BX]
1010:0040  8846ff           MOV byte ptr [BP + -0x1],AL
1010:0043  3cfe             CMP AL,0xfe
1010:0045  0f842c02         JZ 0x1010:0275
1010:0049  8b7efc           MOV DI,word ptr [BP + -0x4]
LAB_1010_004c:
1010:004c  807effff         CMP byte ptr [BP + -0x1],0xff
1010:0050  7428             JZ 0x1010:007a
1010:0052  8e4608           MOV ES,word ptr [BP + 0x8]
1010:0055  6626ff742a       PUSH dword ptr ES:[SI + 0x2a]
1010:005a  6626ff742e       PUSH dword ptr ES:[SI + 0x2e]
1010:005f  9aa6070010       CALLF 0x1000:07a6
1010:0064  8e4608           MOV ES,word ptr [BP + 0x8]
1010:0067  263b5434         CMP DX,word ptr ES:[SI + 0x34]
1010:006b  770d             JA 0x1010:007a
1010:006d  7206             JC 0x1010:0075
1010:006f  263b4432         CMP AX,word ptr ES:[SI + 0x32]
1010:0073  7305             JNC 0x1010:007a
LAB_1010_0075:
1010:0075  33d2             XOR DX,DX
1010:0077  eb04             JMP 0x1010:007d
LAB_1010_007a:
1010:007a  ba0100           MOV DX,0x1
LAB_1010_007d:
1010:007d  0bd2             OR DX,DX
1010:007f  0f85fd01         JNZ 0x1010:0280
1010:0083  807eff81         CMP byte ptr [BP + -0x1],0x81
1010:0087  7217             JC 0x1010:00a0
1010:0089  807eff89         CMP byte ptr [BP + -0x1],0x89
1010:008d  7711             JA 0x1010:00a0
LAB_1010_008f:
1010:008f  c646fe03         MOV byte ptr [BP + -0x2],0x3
LAB_1010_0093:
1010:0093  8a46fe           MOV AL,byte ptr [BP + -0x2]
1010:0096  2ae4             SUB AH,AH
1010:0098  2d0300           SUB AX,0x3
1010:009b  7457             JZ 0x1010:00f4
1010:009d  e90002           JMP 0x1010:02a0
LAB_1010_00a0:
1010:00a0  807eff8a         CMP byte ptr [BP + -0x1],0x8a
1010:00a4  74e9             JZ 0x1010:008f
1010:00a6  807eff8b         CMP byte ptr [BP + -0x1],0x8b
1010:00aa  74e3             JZ 0x1010:008f
1010:00ac  807eff8d         CMP byte ptr [BP + -0x1],0x8d
1010:00b0  74dd             JZ 0x1010:008f
1010:00b2  807eff91         CMP byte ptr [BP + -0x1],0x91
1010:00b6  7436             JZ 0x1010:00ee
1010:00b8  807eff92         CMP byte ptr [BP + -0x1],0x92
1010:00bc  7430             JZ 0x1010:00ee
1010:00be  807eff9a         CMP byte ptr [BP + -0x1],0x9a
1010:00c2  7506             JNZ 0x1010:00ca
1010:00c4  c646fe05         MOV byte ptr [BP + -0x2],0x5
1010:00c8  ebc9             JMP 0x1010:0093
LAB_1010_00ca:
1010:00ca  807eff9c         CMP byte ptr [BP + -0x1],0x9c
1010:00ce  74bf             JZ 0x1010:008f
1010:00d0  807eff90         CMP byte ptr [BP + -0x1],0x90
1010:00d4  7506             JNZ 0x1010:00dc
1010:00d6  c646fe07         MOV byte ptr [BP + -0x2],0x7
1010:00da  ebb7             JMP 0x1010:0093
LAB_1010_00dc:
1010:00dc  807efffe         CMP byte ptr [BP + -0x1],0xfe
1010:00e0  7504             JNZ 0x1010:00e6
1010:00e2  b001             MOV AL,0x1
1010:00e4  eb02             JMP 0x1010:00e8
LAB_1010_00e6:
1010:00e6  32c0             XOR AL,AL
LAB_1010_00e8:
1010:00e8  8846fe           MOV byte ptr [BP + -0x2],AL
1010:00eb  eba6             JMP 0x1010:0093
LAB_1010_00ee:
1010:00ee  c646fe04         MOV byte ptr [BP + -0x2],0x4
1010:00f2  eb9f             JMP 0x1010:0093
LAB_1010_00f4:
1010:00f4  807eff81         CMP byte ptr [BP + -0x1],0x81
1010:00f8  7215             JC 0x1010:010f
1010:00fa  807eff89         CMP byte ptr [BP + -0x1],0x89
1010:00fe  770f             JA 0x1010:010f
1010:0100  8a46ff           MOV AL,byte ptr [BP + -0x1]
1010:0103  2ae4             SUB AH,AH
1010:0105  2d8000           SUB AX,0x80
1010:0108  99               CWD
1010:0109  8946f6           MOV word ptr [BP + -0xa],AX
1010:010c  8956f8           MOV word ptr [BP + -0x8],DX
LAB_1010_010f:
1010:010f  807eff8a         CMP byte ptr [BP + -0x1],0x8a
1010:0113  7529             JNZ 0x1010:013e
1010:0115  8e4608           MOV ES,word ptr [BP + 0x8]
1010:0118  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1010:011c  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1010:0120  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1010:0125  7306             JNC 0x1010:012d
1010:0127  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1010_012d:
1010:012d  8bd8             MOV BX,AX
1010:012f  8ec2             MOV ES,DX
1010:0131  268a07           MOV AL,byte ptr ES:[BX]
1010:0134  2ae4             SUB AH,AH
1010:0136  8946f6           MOV word ptr [BP + -0xa],AX
1010:0139  c746f80000       MOV word ptr [BP + -0x8],0x0
LAB_1010_013e:
1010:013e  807eff8b         CMP byte ptr [BP + -0x1],0x8b
1010:0142  754b             JNZ 0x1010:018f
1010:0144  8e4608           MOV ES,word ptr [BP + 0x8]
1010:0147  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1010:014b  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1010:014f  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1010:0154  7306             JNC 0x1010:015c
1010:0156  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1010_015c:
1010:015c  8bd8             MOV BX,AX
1010:015e  8ec2             MOV ES,DX
1010:0160  268a07           MOV AL,byte ptr ES:[BX]
1010:0163  8846fe           MOV byte ptr [BP + -0x2],AL
1010:0166  8e4608           MOV ES,word ptr [BP + 0x8]
1010:0169  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1010:016d  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1010:0171  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1010:0176  7306             JNC 0x1010:017e
1010:0178  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1010_017e:
1010:017e  8ec2             MOV ES,DX
1010:0180  8bd8             MOV BX,AX
1010:0182  8a46fe           MOV AL,byte ptr [BP + -0x2]
1010:0185  268a27           MOV AH,byte ptr ES:[BX]
1010:0188  99               CWD
1010:0189  8946f6           MOV word ptr [BP + -0xa],AX
1010:018c  8956f8           MOV word ptr [BP + -0x8],DX
LAB_1010_018f:
1010:018f  807eff8d         CMP byte ptr [BP + -0x1],0x8d
1010:0193  750f             JNZ 0x1010:01a4
1010:0195  ff7608           PUSH word ptr [BP + 0x8]
1010:0198  56               PUSH SI
1010:0199  9a52d10810       CALLF 0x1008:d152
1010:019e  8946f6           MOV word ptr [BP + -0xa],AX
1010:01a1  8956f8           MOV word ptr [BP + -0x8],DX
LAB_1010_01a4:
1010:01a4  807eff9c         CMP byte ptr [BP + -0x1],0x9c
1010:01a8  7519             JNZ 0x1010:01c3
1010:01aa  8d46fa           LEA AX,[BP + -0x6]
1010:01ad  16               PUSH SS
1010:01ae  50               PUSH AX
1010:01af  ff7608           PUSH word ptr [BP + 0x8]
1010:01b2  56               PUSH SI
1010:01b3  9a5ad20810       CALLF 0x1008:d25a
1010:01b8  8b46fa           MOV AX,word ptr [BP + -0x6]
1010:01bb  8946f6           MOV word ptr [BP + -0xa],AX
1010:01be  c746f80000       MOV word ptr [BP + -0x8],0x0
LAB_1010_01c3:
1010:01c3  0bff             OR DI,DI
1010:01c5  750a             JNZ 0x1010:01d1
1010:01c7  8b46f6           MOV AX,word ptr [BP + -0xa]
1010:01ca  8e4608           MOV ES,word ptr [BP + 0x8]
1010:01cd  2689443e         MOV word ptr ES:[SI + 0x3e],AX
LAB_1010_01d1:
1010:01d1  83ff01           CMP DI,0x1
1010:01d4  750a             JNZ 0x1010:01e0
1010:01d6  8b46f6           MOV AX,word ptr [BP + -0xa]
1010:01d9  8e4608           MOV ES,word ptr [BP + 0x8]
1010:01dc  26894440         MOV word ptr ES:[SI + 0x40],AX
LAB_1010_01e0:
1010:01e0  83ff02           CMP DI,0x2
1010:01e3  750a             JNZ 0x1010:01ef
1010:01e5  8b46f6           MOV AX,word ptr [BP + -0xa]
1010:01e8  8e4608           MOV ES,word ptr [BP + 0x8]
1010:01eb  26894442         MOV word ptr ES:[SI + 0x42],AX
LAB_1010_01ef:
1010:01ef  83ff03           CMP DI,0x3
1010:01f2  750a             JNZ 0x1010:01fe
1010:01f4  8b46f6           MOV AX,word ptr [BP + -0xa]
1010:01f7  8e4608           MOV ES,word ptr [BP + 0x8]
1010:01fa  26894444         MOV word ptr ES:[SI + 0x44],AX
LAB_1010_01fe:
1010:01fe  83ff04           CMP DI,0x4
1010:0201  750a             JNZ 0x1010:020d
1010:0203  8b46f6           MOV AX,word ptr [BP + -0xa]
1010:0206  8e4608           MOV ES,word ptr [BP + 0x8]
1010:0209  26894446         MOV word ptr ES:[SI + 0x46],AX
LAB_1010_020d:
1010:020d  83ff05           CMP DI,0x5
1010:0210  750a             JNZ 0x1010:021c
1010:0212  8b46f6           MOV AX,word ptr [BP + -0xa]
1010:0215  8e4608           MOV ES,word ptr [BP + 0x8]
1010:0218  26894448         MOV word ptr ES:[SI + 0x48],AX
LAB_1010_021c:
1010:021c  83ff06           CMP DI,0x6
1010:021f  750a             JNZ 0x1010:022b
1010:0221  8b46f6           MOV AX,word ptr [BP + -0xa]
1010:0224  8e4608           MOV ES,word ptr [BP + 0x8]
1010:0227  2689444a         MOV word ptr ES:[SI + 0x4a],AX
LAB_1010_022b:
1010:022b  83ff07           CMP DI,0x7
1010:022e  750a             JNZ 0x1010:023a
1010:0230  8b46f6           MOV AX,word ptr [BP + -0xa]
1010:0233  8e4608           MOV ES,word ptr [BP + 0x8]
1010:0236  2689444c         MOV word ptr ES:[SI + 0x4c],AX
LAB_1010_023a:
1010:023a  83ff08           CMP DI,0x8
1010:023d  750a             JNZ 0x1010:0249
1010:023f  8b46f6           MOV AX,word ptr [BP + -0xa]
1010:0242  8e4608           MOV ES,word ptr [BP + 0x8]
1010:0245  2689444e         MOV word ptr ES:[SI + 0x4e],AX
LAB_1010_0249:
1010:0249  47               INC DI
1010:024a  8e4608           MOV ES,word ptr [BP + 0x8]
1010:024d  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1010:0251  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1010:0255  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1010:025a  7306             JNC 0x1010:0262
1010:025c  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1010_0262:
1010:0262  8bd8             MOV BX,AX
1010:0264  8ec2             MOV ES,DX
1010:0266  268a07           MOV AL,byte ptr ES:[BX]
1010:0269  8846fe           MOV byte ptr [BP + -0x2],AL
1010:026c  8846ff           MOV byte ptr [BP + -0x1],AL
1010:026f  3cfe             CMP AL,0xfe
1010:0271  0f85d7fd         JNZ 0x1010:004c
LAB_1010_0275:
1010:0275  807efffe         CMP byte ptr [BP + -0x1],0xfe
1010:0279  7517             JNZ 0x1010:0292
1010:027b  ba0100           MOV DX,0x1
1010:027e  eb14             JMP 0x1010:0294
LAB_1010_0280:
1010:0280  833e740200       CMP word ptr [0x274],0x0
1010:0285  7433             JZ 0x1010:02ba
1010:0287  6a00             PUSH 0x0
1010:0289  681010           PUSH 0x1010
1010:028c  68202b           PUSH 0x2b20
1010:028f  eb1e             JMP 0x1010:02af
LAB_1010_0292:
1010:0292  33d2             XOR DX,DX
LAB_1010_0294:
1010:0294  0bd2             OR DX,DX
1010:0296  7408             JZ 0x1010:02a0
1010:0298  b001             MOV AL,0x1
1010:029a  5e               POP SI
1010:029b  5f               POP DI
1010:029c  c9               LEAVE
1010:029d  ca0400           RETF 0x4
LAB_1010_02a0:
1010:02a0  833e740200       CMP word ptr [0x274],0x0
1010:02a5  7413             JZ 0x1010:02ba
1010:02a7  6a00             PUSH 0x0
1010:02a9  681010           PUSH 0x1010
1010:02ac  68422b           PUSH 0x2b42
LAB_1010_02af:
1010:02af  666a00           PUSH 0x0
1010:02b2  681020           PUSH 0x2010
1010:02b5  9aec00f012       CALLF 0x12f0:00ec
LAB_1010_02ba:
1010:02ba  32c0             XOR AL,AL
1010:02bc  5e               POP SI
1010:02bd  5f               POP DI
1010:02be  c9               LEAVE
1010:02bf  ca0400           RETF 0x4

; ==== LoadCelCmnd ====
1010:02c2  c80a0000         ENTER 0xa,0x0
1010:02c6  57               PUSH DI
1010:02c7  56               PUSH SI
1010:02c8  8b7606           MOV SI,word ptr [BP + 0x6]
1010:02cb  6633c0           XOR EAX,EAX
1010:02ce  8946fc           MOV word ptr [BP + -0x4],AX
1010:02d1  8e4608           MOV ES,word ptr [BP + 0x8]
1010:02d4  66b906000000     MOV ECX,0x6
1010:02da  8d7c3e           LEA DI,[SI + 0x3e]
1010:02dd  f366ab           STOSD.REP ES:DI
1010:02e0  26c7444e0004     MOV word ptr ES:[SI + 0x4e],0x400
1010:02e6  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1010:02ea  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1010:02ee  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1010:02f3  7306             JNC 0x1010:02fb
1010:02f5  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1010_02fb:
1010:02fb  8bd8             MOV BX,AX
1010:02fd  8ec2             MOV ES,DX
1010:02ff  268a07           MOV AL,byte ptr ES:[BX]
1010:0302  8846ff           MOV byte ptr [BP + -0x1],AL
1010:0305  3cfe             CMP AL,0xfe
1010:0307  0f846602         JZ 0x1010:0571
1010:030b  8b7e06           MOV DI,word ptr [BP + 0x6]
LAB_1010_030e:
1010:030e  807effff         CMP byte ptr [BP + -0x1],0xff
1010:0312  7428             JZ 0x1010:033c
1010:0314  8e4608           MOV ES,word ptr [BP + 0x8]
1010:0317  6626ff752a       PUSH dword ptr ES:[DI + 0x2a]
1010:031c  6626ff752e       PUSH dword ptr ES:[DI + 0x2e]
1010:0321  9aa6070010       CALLF 0x1000:07a6
1010:0326  8e4608           MOV ES,word ptr [BP + 0x8]
1010:0329  263b5534         CMP DX,word ptr ES:[DI + 0x34]
1010:032d  770d             JA 0x1010:033c
1010:032f  7206             JC 0x1010:0337
1010:0331  263b4532         CMP AX,word ptr ES:[DI + 0x32]
1010:0335  7305             JNC 0x1010:033c
LAB_1010_0337:
1010:0337  33d2             XOR DX,DX
1010:0339  eb04             JMP 0x1010:033f
LAB_1010_033c:
1010:033c  ba0100           MOV DX,0x1
LAB_1010_033f:
1010:033f  0bd2             OR DX,DX
1010:0341  0f853702         JNZ 0x1010:057c
1010:0345  807eff81         CMP byte ptr [BP + -0x1],0x81
1010:0349  722f             JC 0x1010:037a
1010:034b  807eff89         CMP byte ptr [BP + -0x1],0x89
1010:034f  7729             JA 0x1010:037a
LAB_1010_0351:
1010:0351  c646fe03         MOV byte ptr [BP + -0x2],0x3
LAB_1010_0355:
1010:0355  8a46fe           MOV AL,byte ptr [BP + -0x2]
1010:0358  2ae4             SUB AH,AH
1010:035a  2d0300           SUB AX,0x3
1010:035d  746f             JZ 0x1010:03ce
1010:035f  48               DEC AX
1010:0360  48               DEC AX
1010:0361  0f845f01         JZ 0x1010:04c4
1010:0365  833e740200       CMP word ptr [0x274],0x0
1010:036a  0f844802         JZ 0x1010:05b6
1010:036e  6a00             PUSH 0x0
1010:0370  681010           PUSH 0x1010
1010:0373  68fc27           PUSH 0x27fc
1010:0376  e93202           JMP 0x1010:05ab
LAB_1010_037a:
1010:037a  807eff8a         CMP byte ptr [BP + -0x1],0x8a
1010:037e  74d1             JZ 0x1010:0351
1010:0380  807eff8b         CMP byte ptr [BP + -0x1],0x8b
1010:0384  74cb             JZ 0x1010:0351
1010:0386  807eff8d         CMP byte ptr [BP + -0x1],0x8d
1010:038a  74c5             JZ 0x1010:0351
1010:038c  807eff91         CMP byte ptr [BP + -0x1],0x91
1010:0390  7436             JZ 0x1010:03c8
1010:0392  807eff92         CMP byte ptr [BP + -0x1],0x92
1010:0396  7430             JZ 0x1010:03c8
1010:0398  807eff9a         CMP byte ptr [BP + -0x1],0x9a
1010:039c  7506             JNZ 0x1010:03a4
1010:039e  c646fe05         MOV byte ptr [BP + -0x2],0x5
1010:03a2  ebb1             JMP 0x1010:0355
LAB_1010_03a4:
1010:03a4  807eff9c         CMP byte ptr [BP + -0x1],0x9c
1010:03a8  74a7             JZ 0x1010:0351
1010:03aa  807eff90         CMP byte ptr [BP + -0x1],0x90
1010:03ae  7506             JNZ 0x1010:03b6
1010:03b0  c646fe07         MOV byte ptr [BP + -0x2],0x7
1010:03b4  eb9f             JMP 0x1010:0355
LAB_1010_03b6:
1010:03b6  807efffe         CMP byte ptr [BP + -0x1],0xfe
1010:03ba  7504             JNZ 0x1010:03c0
1010:03bc  b001             MOV AL,0x1
1010:03be  eb02             JMP 0x1010:03c2
LAB_1010_03c0:
1010:03c0  32c0             XOR AL,AL
LAB_1010_03c2:
1010:03c2  8846fe           MOV byte ptr [BP + -0x2],AL
1010:03c5  eb8e             JMP 0x1010:0355
LAB_1010_03c8:
1010:03c8  c646fe04         MOV byte ptr [BP + -0x2],0x4
1010:03cc  eb87             JMP 0x1010:0355
LAB_1010_03ce:
1010:03ce  807eff81         CMP byte ptr [BP + -0x1],0x81
1010:03d2  7215             JC 0x1010:03e9
1010:03d4  807eff89         CMP byte ptr [BP + -0x1],0x89
1010:03d8  770f             JA 0x1010:03e9
1010:03da  8a46ff           MOV AL,byte ptr [BP + -0x1]
1010:03dd  2ae4             SUB AH,AH
1010:03df  2d8000           SUB AX,0x80
1010:03e2  99               CWD
1010:03e3  8946f6           MOV word ptr [BP + -0xa],AX
1010:03e6  8956f8           MOV word ptr [BP + -0x8],DX
LAB_1010_03e9:
1010:03e9  807eff8a         CMP byte ptr [BP + -0x1],0x8a
1010:03ed  7529             JNZ 0x1010:0418
1010:03ef  8e4608           MOV ES,word ptr [BP + 0x8]
1010:03f2  268b452e         MOV AX,word ptr ES:[DI + 0x2e]
1010:03f6  268b5530         MOV DX,word ptr ES:[DI + 0x30]
1010:03fa  2683452e01       ADD word ptr ES:[DI + 0x2e],0x1
1010:03ff  7306             JNC 0x1010:0407
1010:0401  268145306c00     ADD word ptr ES:[DI + 0x30],0x6c
LAB_1010_0407:
1010:0407  8bd8             MOV BX,AX
1010:0409  8ec2             MOV ES,DX
1010:040b  268a07           MOV AL,byte ptr ES:[BX]
1010:040e  2ae4             SUB AH,AH
1010:0410  8946f6           MOV word ptr [BP + -0xa],AX
1010:0413  c746f80000       MOV word ptr [BP + -0x8],0x0
LAB_1010_0418:
1010:0418  807eff8b         CMP byte ptr [BP + -0x1],0x8b
1010:041c  754b             JNZ 0x1010:0469
1010:041e  8e4608           MOV ES,word ptr [BP + 0x8]
1010:0421  268b452e         MOV AX,word ptr ES:[DI + 0x2e]
1010:0425  268b5530         MOV DX,word ptr ES:[DI + 0x30]
1010:0429  2683452e01       ADD word ptr ES:[DI + 0x2e],0x1
1010:042e  7306             JNC 0x1010:0436
1010:0430  268145306c00     ADD word ptr ES:[DI + 0x30],0x6c
LAB_1010_0436:
1010:0436  8bd8             MOV BX,AX
1010:0438  8ec2             MOV ES,DX
1010:043a  268a07           MOV AL,byte ptr ES:[BX]
1010:043d  8846fe           MOV byte ptr [BP + -0x2],AL
1010:0440  8e4608           MOV ES,word ptr [BP + 0x8]
1010:0443  268b452e         MOV AX,word ptr ES:[DI + 0x2e]
1010:0447  268b5530         MOV DX,word ptr ES:[DI + 0x30]
1010:044b  2683452e01       ADD word ptr ES:[DI + 0x2e],0x1
1010:0450  7306             JNC 0x1010:0458
1010:0452  268145306c00     ADD word ptr ES:[DI + 0x30],0x6c
LAB_1010_0458:
1010:0458  8ec2             MOV ES,DX
1010:045a  8bd8             MOV BX,AX
1010:045c  8a46fe           MOV AL,byte ptr [BP + -0x2]
1010:045f  268a27           MOV AH,byte ptr ES:[BX]
1010:0462  99               CWD
1010:0463  8946f6           MOV word ptr [BP + -0xa],AX
1010:0466  8956f8           MOV word ptr [BP + -0x8],DX
LAB_1010_0469:
1010:0469  807eff8d         CMP byte ptr [BP + -0x1],0x8d
1010:046d  750f             JNZ 0x1010:047e
1010:046f  ff7608           PUSH word ptr [BP + 0x8]
1010:0472  57               PUSH DI
1010:0473  9a52d10810       CALLF 0x1008:d152
1010:0478  8946f6           MOV word ptr [BP + -0xa],AX
1010:047b  8956f8           MOV word ptr [BP + -0x8],DX
LAB_1010_047e:
1010:047e  807eff9c         CMP byte ptr [BP + -0x1],0x9c
1010:0482  7519             JNZ 0x1010:049d
1010:0484  8d46fa           LEA AX,[BP + -0x6]
1010:0487  16               PUSH SS
1010:0488  50               PUSH AX
1010:0489  ff7608           PUSH word ptr [BP + 0x8]
1010:048c  57               PUSH DI
1010:048d  9a5ad20810       CALLF 0x1008:d25a
1010:0492  8b46fa           MOV AX,word ptr [BP + -0x6]
1010:0495  8946f6           MOV word ptr [BP + -0xa],AX
1010:0498  c746f80000       MOV word ptr [BP + -0x8],0x0
LAB_1010_049d:
1010:049d  837efc00         CMP word ptr [BP + -0x4],0x0
1010:04a1  750a             JNZ 0x1010:04ad
1010:04a3  8b46f6           MOV AX,word ptr [BP + -0xa]
1010:04a6  8e4608           MOV ES,word ptr [BP + 0x8]
1010:04a9  2689454c         MOV word ptr ES:[DI + 0x4c],AX
LAB_1010_04ad:
1010:04ad  837efc01         CMP word ptr [BP + -0x4],0x1
1010:04b1  750a             JNZ 0x1010:04bd
1010:04b3  8b46f6           MOV AX,word ptr [BP + -0xa]
1010:04b6  8e4608           MOV ES,word ptr [BP + 0x8]
1010:04b9  2689454e         MOV word ptr ES:[DI + 0x4e],AX
LAB_1010_04bd:
1010:04bd  ff46fc           INC word ptr [BP + -0x4]
1010:04c0  e98300           JMP 0x1010:0546
LAB_1010_04c4:
1010:04c4  33f6             XOR SI,SI
1010:04c6  8e4608           MOV ES,word ptr [BP + 0x8]
1010:04c9  26c45d2e         LES BX,ES:[DI + 0x2e]
1010:04cd  26803f9b         CMP byte ptr ES:[BX],0x9b
1010:04d1  7431             JZ 0x1010:0504
LAB_1010_04d3:
1010:04d3  83fe0d           CMP SI,0xd
1010:04d6  732c             JNC 0x1010:0504
1010:04d8  8e4608           MOV ES,word ptr [BP + 0x8]
1010:04db  26c45d2e         LES BX,ES:[DI + 0x2e]
1010:04df  268a07           MOV AL,byte ptr ES:[BX]
1010:04e2  8bdf             MOV BX,DI
1010:04e4  8e4608           MOV ES,word ptr [BP + 0x8]
1010:04e7  2688403e         MOV byte ptr ES:[BX + SI + 0x3e],AL
1010:04eb  46               INC SI
1010:04ec  2683472e01       ADD word ptr ES:[BX + 0x2e],0x1
1010:04f1  1bc0             SBB AX,AX
1010:04f3  256c00           AND AX,0x6c
1010:04f6  26014730         ADD word ptr ES:[BX + 0x30],AX
1010:04fa  26c45f2e         LES BX,ES:[BX + 0x2e]
1010:04fe  26803f9b         CMP byte ptr ES:[BX],0x9b
1010:0502  75cf             JNZ 0x1010:04d3
LAB_1010_0504:
1010:0504  8e4608           MOV ES,word ptr [BP + 0x8]
1010:0507  26c45d2e         LES BX,ES:[DI + 0x2e]
1010:050b  26803f9b         CMP byte ptr ES:[BX],0x9b
1010:050f  751b             JNZ 0x1010:052c
1010:0511  8bdf             MOV BX,DI
1010:0513  8e4608           MOV ES,word ptr [BP + 0x8]
1010:0516  26c6403e00       MOV byte ptr ES:[BX + SI + 0x3e],0x0
1010:051b  2683472e01       ADD word ptr ES:[BX + 0x2e],0x1
1010:0520  1bc0             SBB AX,AX
1010:0522  256c00           AND AX,0x6c
1010:0525  26014730         ADD word ptr ES:[BX + 0x30],AX
1010:0529  eb1b             JMP 0x1010:0546
LAB_1010_052c:
1010:052c  833e740200       CMP word ptr [0x274],0x0
1010:0531  7413             JZ 0x1010:0546
1010:0533  6a00             PUSH 0x0
1010:0535  681010           PUSH 0x1010
1010:0538  68ec27           PUSH 0x27ec
1010:053b  666a00           PUSH 0x0
1010:053e  681020           PUSH 0x2010
1010:0541  9aec00f012       CALLF 0x12f0:00ec
LAB_1010_0546:
1010:0546  8e4608           MOV ES,word ptr [BP + 0x8]
1010:0549  268b452e         MOV AX,word ptr ES:[DI + 0x2e]
1010:054d  268b5530         MOV DX,word ptr ES:[DI + 0x30]
1010:0551  2683452e01       ADD word ptr ES:[DI + 0x2e],0x1
1010:0556  7306             JNC 0x1010:055e
1010:0558  268145306c00     ADD word ptr ES:[DI + 0x30],0x6c
LAB_1010_055e:
1010:055e  8bd8             MOV BX,AX
1010:0560  8ec2             MOV ES,DX
1010:0562  268a07           MOV AL,byte ptr ES:[BX]
1010:0565  8846fe           MOV byte ptr [BP + -0x2],AL
1010:0568  8846ff           MOV byte ptr [BP + -0x1],AL
1010:056b  3cfe             CMP AL,0xfe
1010:056d  0f859dfd         JNZ 0x1010:030e
LAB_1010_0571:
1010:0571  807efffe         CMP byte ptr [BP + -0x1],0xfe
1010:0575  7517             JNZ 0x1010:058e
1010:0577  ba0100           MOV DX,0x1
1010:057a  eb14             JMP 0x1010:0590
LAB_1010_057c:
1010:057c  833e740200       CMP word ptr [0x274],0x0
1010:0581  7433             JZ 0x1010:05b6
1010:0583  6a00             PUSH 0x0
1010:0585  681010           PUSH 0x1010
1010:0588  68622b           PUSH 0x2b62
1010:058b  eb1e             JMP 0x1010:05ab
LAB_1010_058e:
1010:058e  33d2             XOR DX,DX
LAB_1010_0590:
1010:0590  0bd2             OR DX,DX
1010:0592  7408             JZ 0x1010:059c
1010:0594  b001             MOV AL,0x1
1010:0596  5e               POP SI
1010:0597  5f               POP DI
1010:0598  c9               LEAVE
1010:0599  ca0400           RETF 0x4
LAB_1010_059c:
1010:059c  833e740200       CMP word ptr [0x274],0x0
1010:05a1  7413             JZ 0x1010:05b6
1010:05a3  6a00             PUSH 0x0
1010:05a5  681010           PUSH 0x1010
1010:05a8  68842b           PUSH 0x2b84
LAB_1010_05ab:
1010:05ab  666a00           PUSH 0x0
1010:05ae  681020           PUSH 0x2010
1010:05b1  9aec00f012       CALLF 0x12f0:00ec
LAB_1010_05b6:
1010:05b6  32c0             XOR AL,AL
1010:05b8  5e               POP SI
1010:05b9  5f               POP DI
1010:05ba  c9               LEAVE
1010:05bb  ca0400           RETF 0x4

; ==== LoadPathCmnd ====
1010:05be  c8100000         ENTER 0x10,0x0
1010:05c2  57               PUSH DI
1010:05c3  56               PUSH SI
1010:05c4  8b7606           MOV SI,word ptr [BP + 0x6]
1010:05c7  6633c0           XOR EAX,EAX
1010:05ca  8946fc           MOV word ptr [BP + -0x4],AX
1010:05cd  8946f6           MOV word ptr [BP + -0xa],AX
1010:05d0  8bde             MOV BX,SI
1010:05d2  8b5608           MOV DX,word ptr [BP + 0x8]
1010:05d5  83c33e           ADD BX,0x3e
1010:05d8  66b906000000     MOV ECX,0x6
1010:05de  8bfb             MOV DI,BX
1010:05e0  8ec2             MOV ES,DX
1010:05e2  f366ab           STOSD.REP ES:DI
1010:05e5  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1010:05e9  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1010:05ed  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1010:05f2  7306             JNC 0x1010:05fa
1010:05f4  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1010_05fa:
1010:05fa  8bd8             MOV BX,AX
1010:05fc  8ec2             MOV ES,DX
1010:05fe  268a07           MOV AL,byte ptr ES:[BX]
1010:0601  8846ff           MOV byte ptr [BP + -0x1],AL
1010:0604  3cfe             CMP AL,0xfe
1010:0606  0f84ed02         JZ 0x1010:08f7
1010:060a  8b7efc           MOV DI,word ptr [BP + -0x4]
LAB_1010_060d:
1010:060d  807effff         CMP byte ptr [BP + -0x1],0xff
1010:0611  7427             JZ 0x1010:063a
1010:0613  8e4608           MOV ES,word ptr [BP + 0x8]
1010:0616  6626ff742a       PUSH dword ptr ES:[SI + 0x2a]
1010:061b  6626ff742e       PUSH dword ptr ES:[SI + 0x2e]
1010:0620  9aa6070010       CALLF 0x1000:07a6
1010:0625  8e4608           MOV ES,word ptr [BP + 0x8]
1010:0628  263b5434         CMP DX,word ptr ES:[SI + 0x34]
1010:062c  770c             JA 0x1010:063a
1010:062e  7206             JC 0x1010:0636
1010:0630  263b4432         CMP AX,word ptr ES:[SI + 0x32]
1010:0634  7304             JNC 0x1010:063a
LAB_1010_0636:
1010:0636  33d2             XOR DX,DX
1010:0638  eb03             JMP 0x1010:063d
LAB_1010_063a:
1010:063a  ba0100           MOV DX,0x1
LAB_1010_063d:
1010:063d  0bd2             OR DX,DX
1010:063f  0f85bf02         JNZ 0x1010:0902
1010:0643  807eff81         CMP byte ptr [BP + -0x1],0x81
1010:0647  7223             JC 0x1010:066c
1010:0649  807eff89         CMP byte ptr [BP + -0x1],0x89
1010:064d  771d             JA 0x1010:066c
LAB_1010_064f:
1010:064f  c646fe03         MOV byte ptr [BP + -0x2],0x3
LAB_1010_0653:
1010:0653  8a46fe           MOV AL,byte ptr [BP + -0x2]
1010:0656  2ae4             SUB AH,AH
1010:0658  2d0300           SUB AX,0x3
1010:065b  7463             JZ 0x1010:06c0
1010:065d  48               DEC AX
1010:065e  0f847c01         JZ 0x1010:07de
1010:0662  2d0300           SUB AX,0x3
1010:0665  0f840702         JZ 0x1010:0870
1010:0669  e9b602           JMP 0x1010:0922
LAB_1010_066c:
1010:066c  807eff8a         CMP byte ptr [BP + -0x1],0x8a
1010:0670  74dd             JZ 0x1010:064f
1010:0672  807eff8b         CMP byte ptr [BP + -0x1],0x8b
1010:0676  74d7             JZ 0x1010:064f
1010:0678  807eff8d         CMP byte ptr [BP + -0x1],0x8d
1010:067c  74d1             JZ 0x1010:064f
1010:067e  807eff91         CMP byte ptr [BP + -0x1],0x91
1010:0682  7436             JZ 0x1010:06ba
1010:0684  807eff92         CMP byte ptr [BP + -0x1],0x92
1010:0688  7430             JZ 0x1010:06ba
1010:068a  807eff9a         CMP byte ptr [BP + -0x1],0x9a
1010:068e  7506             JNZ 0x1010:0696
1010:0690  c646fe05         MOV byte ptr [BP + -0x2],0x5
1010:0694  ebbd             JMP 0x1010:0653
LAB_1010_0696:
1010:0696  807eff9c         CMP byte ptr [BP + -0x1],0x9c
1010:069a  74b3             JZ 0x1010:064f
1010:069c  807eff90         CMP byte ptr [BP + -0x1],0x90
1010:06a0  7506             JNZ 0x1010:06a8
1010:06a2  c646fe07         MOV byte ptr [BP + -0x2],0x7
1010:06a6  ebab             JMP 0x1010:0653
LAB_1010_06a8:
1010:06a8  807efffe         CMP byte ptr [BP + -0x1],0xfe
1010:06ac  7504             JNZ 0x1010:06b2
1010:06ae  b001             MOV AL,0x1
1010:06b0  eb02             JMP 0x1010:06b4
LAB_1010_06b2:
1010:06b2  32c0             XOR AL,AL
LAB_1010_06b4:
1010:06b4  8846fe           MOV byte ptr [BP + -0x2],AL
1010:06b7  eb9a             JMP 0x1010:0653
LAB_1010_06ba:
1010:06ba  c646fe04         MOV byte ptr [BP + -0x2],0x4
1010:06be  eb93             JMP 0x1010:0653
LAB_1010_06c0:
1010:06c0  807eff81         CMP byte ptr [BP + -0x1],0x81
1010:06c4  7215             JC 0x1010:06db
1010:06c6  807eff89         CMP byte ptr [BP + -0x1],0x89
1010:06ca  770f             JA 0x1010:06db
1010:06cc  8a46ff           MOV AL,byte ptr [BP + -0x1]
1010:06cf  2ae4             SUB AH,AH
1010:06d1  2d8000           SUB AX,0x80
1010:06d4  99               CWD
1010:06d5  8946f0           MOV word ptr [BP + -0x10],AX
1010:06d8  8956f2           MOV word ptr [BP + -0xe],DX
LAB_1010_06db:
1010:06db  807eff8a         CMP byte ptr [BP + -0x1],0x8a
1010:06df  7529             JNZ 0x1010:070a
1010:06e1  8e4608           MOV ES,word ptr [BP + 0x8]
1010:06e4  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1010:06e8  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1010:06ec  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1010:06f1  7306             JNC 0x1010:06f9
1010:06f3  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1010_06f9:
1010:06f9  8bd8             MOV BX,AX
1010:06fb  8ec2             MOV ES,DX
1010:06fd  268a07           MOV AL,byte ptr ES:[BX]
1010:0700  2ae4             SUB AH,AH
1010:0702  8946f0           MOV word ptr [BP + -0x10],AX
1010:0705  c746f20000       MOV word ptr [BP + -0xe],0x0
LAB_1010_070a:
1010:070a  807eff8b         CMP byte ptr [BP + -0x1],0x8b
1010:070e  754b             JNZ 0x1010:075b
1010:0710  8e4608           MOV ES,word ptr [BP + 0x8]
1010:0713  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1010:0717  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1010:071b  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1010:0720  7306             JNC 0x1010:0728
1010:0722  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1010_0728:
1010:0728  8bd8             MOV BX,AX
1010:072a  8ec2             MOV ES,DX
1010:072c  268a07           MOV AL,byte ptr ES:[BX]
1010:072f  8846fe           MOV byte ptr [BP + -0x2],AL
1010:0732  8e4608           MOV ES,word ptr [BP + 0x8]
1010:0735  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1010:0739  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1010:073d  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1010:0742  7306             JNC 0x1010:074a
1010:0744  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1010_074a:
1010:074a  8ec2             MOV ES,DX
1010:074c  8bd8             MOV BX,AX
1010:074e  8a46fe           MOV AL,byte ptr [BP + -0x2]
1010:0751  268a27           MOV AH,byte ptr ES:[BX]
1010:0754  99               CWD
1010:0755  8946f0           MOV word ptr [BP + -0x10],AX
1010:0758  8956f2           MOV word ptr [BP + -0xe],DX
LAB_1010_075b:
1010:075b  807eff8d         CMP byte ptr [BP + -0x1],0x8d
1010:075f  750f             JNZ 0x1010:0770
1010:0761  ff7608           PUSH word ptr [BP + 0x8]
1010:0764  56               PUSH SI
1010:0765  9a52d10810       CALLF 0x1008:d152
1010:076a  8946f0           MOV word ptr [BP + -0x10],AX
1010:076d  8956f2           MOV word ptr [BP + -0xe],DX
LAB_1010_0770:
1010:0770  807eff9c         CMP byte ptr [BP + -0x1],0x9c
1010:0774  7519             JNZ 0x1010:078f
1010:0776  8d46fa           LEA AX,[BP + -0x6]
1010:0779  16               PUSH SS
1010:077a  50               PUSH AX
1010:077b  ff7608           PUSH word ptr [BP + 0x8]
1010:077e  56               PUSH SI
1010:077f  9a5ad20810       CALLF 0x1008:d25a
1010:0784  8b46fa           MOV AX,word ptr [BP + -0x6]
1010:0787  8946f0           MOV word ptr [BP + -0x10],AX
1010:078a  c746f20000       MOV word ptr [BP + -0xe],0x0
LAB_1010_078f:
1010:078f  8e4608           MOV ES,word ptr [BP + 0x8]
1010:0792  0bff             OR DI,DI
1010:0794  7507             JNZ 0x1010:079d
1010:0796  8b46f0           MOV AX,word ptr [BP + -0x10]
1010:0799  2689443e         MOV word ptr ES:[SI + 0x3e],AX
LAB_1010_079d:
1010:079d  83ff01           CMP DI,0x1
1010:07a0  7507             JNZ 0x1010:07a9
1010:07a2  8b46f0           MOV AX,word ptr [BP + -0x10]
1010:07a5  26894440         MOV word ptr ES:[SI + 0x40],AX
LAB_1010_07a9:
1010:07a9  83ff02           CMP DI,0x2
1010:07ac  7507             JNZ 0x1010:07b5
1010:07ae  8b46f0           MOV AX,word ptr [BP + -0x10]
1010:07b1  26894442         MOV word ptr ES:[SI + 0x42],AX
LAB_1010_07b5:
1010:07b5  83ff03           CMP DI,0x3
1010:07b8  7507             JNZ 0x1010:07c1
1010:07ba  8b46f0           MOV AX,word ptr [BP + -0x10]
1010:07bd  26894444         MOV word ptr ES:[SI + 0x44],AX
LAB_1010_07c1:
1010:07c1  83ff04           CMP DI,0x4
1010:07c4  7507             JNZ 0x1010:07cd
1010:07c6  8b46f0           MOV AX,word ptr [BP + -0x10]
1010:07c9  26894446         MOV word ptr ES:[SI + 0x46],AX
LAB_1010_07cd:
1010:07cd  83ff05           CMP DI,0x5
1010:07d0  7507             JNZ 0x1010:07d9
1010:07d2  8b46f0           MOV AX,word ptr [BP + -0x10]
1010:07d5  26894448         MOV word ptr ES:[SI + 0x48],AX
LAB_1010_07d9:
1010:07d9  47               INC DI
1010:07da  e9ef00           JMP 0x1010:08cc
LAB_1010_07de:
1010:07de  807eff91         CMP byte ptr [BP + -0x1],0x91
1010:07e2  752a             JNZ 0x1010:080e
1010:07e4  8e4608           MOV ES,word ptr [BP + 0x8]
1010:07e7  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1010:07eb  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1010:07ef  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1010:07f4  7306             JNC 0x1010:07fc
1010:07f6  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1010_07fc:
1010:07fc  8bd8             MOV BX,AX
1010:07fe  8ec2             MOV ES,DX
1010:0800  268a07           MOV AL,byte ptr ES:[BX]
1010:0803  8846fe           MOV byte ptr [BP + -0x2],AL
1010:0806  8846fb           MOV byte ptr [BP + -0x5],AL
1010:0809  2ae4             SUB AH,AH
1010:080b  8946f4           MOV word ptr [BP + -0xc],AX
LAB_1010_080e:
1010:080e  807eff92         CMP byte ptr [BP + -0x1],0x92
1010:0812  754f             JNZ 0x1010:0863
1010:0814  8e4608           MOV ES,word ptr [BP + 0x8]
1010:0817  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1010:081b  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1010:081f  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1010:0824  7306             JNC 0x1010:082c
1010:0826  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1010_082c:
1010:082c  8bd8             MOV BX,AX
1010:082e  8ec2             MOV ES,DX
1010:0830  268a07           MOV AL,byte ptr ES:[BX]
1010:0833  8846ff           MOV byte ptr [BP + -0x1],AL
1010:0836  8e4608           MOV ES,word ptr [BP + 0x8]
1010:0839  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1010:083d  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1010:0841  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1010:0846  7306             JNC 0x1010:084e
1010:0848  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1010_084e:
1010:084e  8bd8             MOV BX,AX
1010:0850  8ec2             MOV ES,DX
1010:0852  268a07           MOV AL,byte ptr ES:[BX]
1010:0855  8846fe           MOV byte ptr [BP + -0x2],AL
1010:0858  8a4eff           MOV CL,byte ptr [BP + -0x1]
1010:085b  8ae8             MOV CH,AL
1010:085d  894ef8           MOV word ptr [BP + -0x8],CX
1010:0860  894ef4           MOV word ptr [BP + -0xc],CX
LAB_1010_0863:
1010:0863  8b46f4           MOV AX,word ptr [BP + -0xc]
1010:0866  8e4608           MOV ES,word ptr [BP + 0x8]
1010:0869  2689444e         MOV word ptr ES:[SI + 0x4e],AX
1010:086d  eb5d             JMP 0x1010:08cc
LAB_1010_0870:
1010:0870  8e4608           MOV ES,word ptr [BP + 0x8]
1010:0873  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1010:0877  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1010:087b  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1010:0880  7306             JNC 0x1010:0888
1010:0882  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1010_0888:
1010:0888  8bd8             MOV BX,AX
1010:088a  8ec2             MOV ES,DX
1010:088c  268a07           MOV AL,byte ptr ES:[BX]
1010:088f  8846ff           MOV byte ptr [BP + -0x1],AL
1010:0892  8e4608           MOV ES,word ptr [BP + 0x8]
1010:0895  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1010:0899  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1010:089d  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1010:08a2  7306             JNC 0x1010:08aa
1010:08a4  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1010_08aa:
1010:08aa  8bd8             MOV BX,AX
1010:08ac  8ec2             MOV ES,DX
1010:08ae  268a07           MOV AL,byte ptr ES:[BX]
1010:08b1  8846fe           MOV byte ptr [BP + -0x2],AL
1010:08b4  8a4eff           MOV CL,byte ptr [BP + -0x1]
1010:08b7  8ae8             MOV CH,AL
1010:08b9  894efa           MOV word ptr [BP + -0x6],CX
1010:08bc  894ef4           MOV word ptr [BP + -0xc],CX
1010:08bf  8e4608           MOV ES,word ptr [BP + 0x8]
1010:08c2  26894c4a         MOV word ptr ES:[SI + 0x4a],CX
1010:08c6  26c7444c0000     MOV word ptr ES:[SI + 0x4c],0x0
LAB_1010_08cc:
1010:08cc  8e4608           MOV ES,word ptr [BP + 0x8]
1010:08cf  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1010:08d3  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1010:08d7  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1010:08dc  7306             JNC 0x1010:08e4
1010:08de  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1010_08e4:
1010:08e4  8bd8             MOV BX,AX
1010:08e6  8ec2             MOV ES,DX
1010:08e8  268a07           MOV AL,byte ptr ES:[BX]
1010:08eb  8846fe           MOV byte ptr [BP + -0x2],AL
1010:08ee  8846ff           MOV byte ptr [BP + -0x1],AL
1010:08f1  3cfe             CMP AL,0xfe
1010:08f3  0f8516fd         JNZ 0x1010:060d
LAB_1010_08f7:
1010:08f7  807efffe         CMP byte ptr [BP + -0x1],0xfe
1010:08fb  7517             JNZ 0x1010:0914
1010:08fd  ba0100           MOV DX,0x1
1010:0900  eb14             JMP 0x1010:0916
LAB_1010_0902:
1010:0902  833e740200       CMP word ptr [0x274],0x0
1010:0907  7433             JZ 0x1010:093c
1010:0909  6a00             PUSH 0x0
1010:090b  681010           PUSH 0x1010
1010:090e  68a22b           PUSH 0x2ba2
1010:0911  eb1e             JMP 0x1010:0931
LAB_1010_0914:
1010:0914  33d2             XOR DX,DX
LAB_1010_0916:
1010:0916  0bd2             OR DX,DX
1010:0918  7408             JZ 0x1010:0922
1010:091a  b001             MOV AL,0x1
1010:091c  5e               POP SI
1010:091d  5f               POP DI
1010:091e  c9               LEAVE
1010:091f  ca0400           RETF 0x4
LAB_1010_0922:
1010:0922  833e740200       CMP word ptr [0x274],0x0
1010:0927  7413             JZ 0x1010:093c
1010:0929  6a00             PUSH 0x0
1010:092b  681010           PUSH 0x1010
1010:092e  68c42b           PUSH 0x2bc4
LAB_1010_0931:
1010:0931  666a00           PUSH 0x0
1010:0934  681020           PUSH 0x2010
1010:0937  9aec00f012       CALLF 0x12f0:00ec
LAB_1010_093c:
1010:093c  32c0             XOR AL,AL
1010:093e  5e               POP SI
1010:093f  5f               POP DI
1010:0940  c9               LEAVE
1010:0941  ca0400           RETF 0x4

; ==== take_ParseStatement ====
1010:0944  c8060000         ENTER 0x6,0x0
1010:0948  57               PUSH DI
1010:0949  56               PUSH SI
1010:094a  8b7606           MOV SI,word ptr [BP + 0x6]
1010:094d  bf0100           MOV DI,0x1
1010:0950  8e4608           MOV ES,word ptr [BP + 0x8]
1010:0953  26837c3600       CMP word ptr ES:[SI + 0x36],0x0
1010:0958  7408             JZ 0x1010:0962
LAB_1010_095a:
1010:095a  33c0             XOR AX,AX
1010:095c  5e               POP SI
1010:095d  5f               POP DI
1010:095e  c9               LEAVE
1010:095f  ca0400           RETF 0x4
LAB_1010_0962:
1010:0962  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1010:0966  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1010:096a  26017c2e         ADD word ptr ES:[SI + 0x2e],DI
1010:096e  7306             JNC 0x1010:0976
1010:0970  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1010_0976:
1010:0976  8bd8             MOV BX,AX
1010:0978  8ec2             MOV ES,DX
1010:097a  268a07           MOV AL,byte ptr ES:[BX]
1010:097d  8846fe           MOV byte ptr [BP + -0x2],AL
1010:0980  8846ff           MOV byte ptr [BP + -0x1],AL
1010:0983  3c90             CMP AL,0x90
1010:0985  7579             JNZ 0x1010:0a00
1010:0987  8e4608           MOV ES,word ptr [BP + 0x8]
1010:098a  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1010:098e  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1010:0992  26017c2e         ADD word ptr ES:[SI + 0x2e],DI
1010:0996  7306             JNC 0x1010:099e
1010:0998  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1010_099e:
1010:099e  8bd8             MOV BX,AX
1010:09a0  8ec2             MOV ES,DX
1010:09a2  268a07           MOV AL,byte ptr ES:[BX]
1010:09a5  8846ff           MOV byte ptr [BP + -0x1],AL
1010:09a8  8e4608           MOV ES,word ptr [BP + 0x8]
1010:09ab  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1010:09af  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1010:09b3  26017c2e         ADD word ptr ES:[SI + 0x2e],DI
1010:09b7  7306             JNC 0x1010:09bf
1010:09b9  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1010_09bf:
1010:09bf  8bd8             MOV BX,AX
1010:09c1  8ec2             MOV ES,DX
1010:09c3  268a07           MOV AL,byte ptr ES:[BX]
1010:09c6  8846fe           MOV byte ptr [BP + -0x2],AL
1010:09c9  8a4eff           MOV CL,byte ptr [BP + -0x1]
1010:09cc  8ae8             MOV CH,AL
1010:09ce  894efc           MOV word ptr [BP + -0x4],CX
1010:09d1  8bc1             MOV AX,CX
1010:09d3  99               CWD
1010:09d4  8e4608           MOV ES,word ptr [BP + 0x8]
1010:09d7  26894c38         MOV word ptr ES:[SI + 0x38],CX
1010:09db  2689543a         MOV word ptr ES:[SI + 0x3a],DX
1010:09df  8e4608           MOV ES,word ptr [BP + 0x8]
1010:09e2  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1010:09e6  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1010:09ea  26017c2e         ADD word ptr ES:[SI + 0x2e],DI
1010:09ee  7306             JNC 0x1010:09f6
1010:09f0  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1010_09f6:
1010:09f6  8bd8             MOV BX,AX
1010:09f8  8ec2             MOV ES,DX
1010:09fa  268a07           MOV AL,byte ptr ES:[BX]
1010:09fd  8846ff           MOV byte ptr [BP + -0x1],AL
LAB_1010_0a00:
1010:0a00  8a46ff           MOV AL,byte ptr [BP + -0x1]
1010:0a03  8e4608           MOV ES,word ptr [BP + 0x8]
1010:0a06  2688443c         MOV byte ptr ES:[SI + 0x3c],AL
1010:0a0a  897efc           MOV word ptr [BP + -0x4],DI
1010:0a0d  8d4438           LEA AX,[SI + 0x38]
1010:0a10  8a46ff           MOV AL,byte ptr [BP + -0x1]
1010:0a13  2ae4             SUB AH,AH
1010:0a15  3dff00           CMP AX,0xff
1010:0a18  0f842804         JZ 0x1010:0e44
1010:0a1c  7f58             JG 0x1010:0a76
1010:0a1e  2da000           SUB AX,0xa0
1010:0a21  3d2300           CMP AX,0x23
1010:0a24  7750             JA 0x1010:0a76
1010:0a26  03c0             ADD AX,AX
1010:0a28  93               XCHG AX,BX
switchD:
1010:0a29  2effa72e0a       JMP word ptr CS:[BX + 0xa2e]
caseD_a6:
1010:0a76  833e740200       CMP word ptr [0x274],0x0
1010:0a7b  0f84dbfe         JZ 0x1010:095a
1010:0a7f  6a00             PUSH 0x0
1010:0a81  681010           PUSH 0x1010
1010:0a84  680e2c           PUSH 0x2c0e
1010:0a87  681010           PUSH 0x1010
1010:0a8a  68082c           PUSH 0x2c08
1010:0a8d  681020           PUSH 0x2010
1010:0a90  9aec00f012       CALLF 0x12f0:00ec
1010:0a95  e9c2fe           JMP 0x1010:095a
caseD_a0:
1010:0a98  8e4608           MOV ES,word ptr [BP + 0x8]
1010:0a9b  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1010:0a9f  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1010:0aa3  26017c2e         ADD word ptr ES:[SI + 0x2e],DI
1010:0aa7  7306             JNC 0x1010:0aaf
1010:0aa9  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1010_0aaf:
1010:0aaf  8bd8             MOV BX,AX
1010:0ab1  8ec2             MOV ES,DX
1010:0ab3  268a07           MOV AL,byte ptr ES:[BX]
1010:0ab6  8846ff           MOV byte ptr [BP + -0x1],AL
1010:0ab9  50               PUSH AX
1010:0aba  ff7608           PUSH word ptr [BP + 0x8]
1010:0abd  56               PUSH SI
1010:0abe  9ae8d00810       CALLF 0x1008:d0e8
1010:0ac3  8846fe           MOV byte ptr [BP + -0x2],AL
1010:0ac6  6633c0           XOR EAX,EAX
1010:0ac9  8bde             MOV BX,SI
1010:0acb  8b5608           MOV DX,word ptr [BP + 0x8]
1010:0ace  83c33e           ADD BX,0x3e
1010:0ad1  66b906000000     MOV ECX,0x6
1010:0ad7  8bfb             MOV DI,BX
1010:0ad9  8ec2             MOV ES,DX
1010:0adb  f366ab           STOSD.REP ES:DI
1010:0ade  807efe07         CMP byte ptr [BP + -0x2],0x7
1010:0ae2  7558             JNZ 0x1010:0b3c
1010:0ae4  8d46fe           LEA AX,[BP + -0x2]
1010:0ae7  16               PUSH SS
1010:0ae8  50               PUSH AX
1010:0ae9  52               PUSH DX
1010:0aea  56               PUSH SI
1010:0aeb  9a00d20810       CALLF 0x1008:d200
1010:0af0  8b46fe           MOV AX,word ptr [BP + -0x2]
1010:0af3  8946fc           MOV word ptr [BP + -0x4],AX
1010:0af6  8e4608           MOV ES,word ptr [BP + 0x8]
1010:0af9  2689443e         MOV word ptr ES:[SI + 0x3e],AX
1010:0afd  26c744400000     MOV word ptr ES:[SI + 0x40],0x0
1010:0b03  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1010:0b07  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1010:0b0b  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1010:0b10  7306             JNC 0x1010:0b18
1010:0b12  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1010_0b18:
1010:0b18  8ec2             MOV ES,DX
1010:0b1a  8bd8             MOV BX,AX
1010:0b1c  26803ffe         CMP byte ptr ES:[BX],0xfe
1010:0b20  7506             JNZ 0x1010:0b28
1010:0b22  bf0100           MOV DI,0x1
1010:0b25  e92303           JMP 0x1010:0e4b
LAB_1010_0b28:
1010:0b28  833e740200       CMP word ptr [0x274],0x0
1010:0b2d  7424             JZ 0x1010:0b53
1010:0b2f  6a00             PUSH 0x0
1010:0b31  681010           PUSH 0x1010
1010:0b34  68fc27           PUSH 0x27fc
1010:0b37  666a00           PUSH 0x0
1010:0b3a  eb0f             JMP 0x1010:0b4b
LAB_1010_0b3c:
1010:0b3c  39067402         CMP word ptr [0x274],AX
1010:0b40  7411             JZ 0x1010:0b53
1010:0b42  50               PUSH AX
1010:0b43  681010           PUSH 0x1010
1010:0b46  68fc27           PUSH 0x27fc
1010:0b49  50               PUSH AX
1010:0b4a  50               PUSH AX
LAB_1010_0b4b:
1010:0b4b  681020           PUSH 0x2010
1010:0b4e  9aec00f012       CALLF 0x12f0:00ec
LAB_1010_0b53:
1010:0b53  33ff             XOR DI,DI
1010:0b55  e9f302           JMP 0x1010:0e4b
caseD_a1:
1010:0b58  ff7608           PUSH word ptr [BP + 0x8]
1010:0b5b  56               PUSH SI
1010:0b5c  9aaad30810       CALLF 0x1008:d3aa
1010:0b61  8946fa           MOV word ptr [BP + -0x6],AX
1010:0b64  0bc0             OR AX,AX
1010:0b66  7470             JZ 0x1010:0bd8
1010:0b68  8e4608           MOV ES,word ptr [BP + 0x8]
1010:0b6b  26837c3e03       CMP word ptr ES:[SI + 0x3e],0x3
1010:0b70  7766             JA 0x1010:0bd8
1010:0b72  26c49c4c01       LES BX,ES:[SI + 0x14c]
1010:0b77  6626ff771c       PUSH dword ptr ES:[BX + 0x1c]
1010:0b7c  9a3e8a1010       CALLF 0x1010:8a3e
1010:0b81  8bf8             MOV DI,AX
1010:0b83  8e4608           MOV ES,word ptr [BP + 0x8]
1010:0b86  26837c3e02       CMP word ptr ES:[SI + 0x3e],0x2
1010:0b8b  7551             JNZ 0x1010:0bde
1010:0b8d  2680bc840101     CMP byte ptr ES:[SI + 0x184],0x1
1010:0b93  7405             JZ 0x1010:0b9a
1010:0b95  83ff08           CMP DI,0x8
1010:0b98  7544             JNZ 0x1010:0bde
LAB_1010_0b9a:
1010:0b9a  06               PUSH ES
1010:0b9b  56               PUSH SI
1010:0b9c  9a44091010       CALLF 0x1010:0944
1010:0ba1  8bf8             MOV DI,AX
LAB_1010_0ba3:
1010:0ba3  8e4608           MOV ES,word ptr [BP + 0x8]
1010:0ba6  26f6445002       TEST byte ptr ES:[SI + 0x50],0x2
1010:0bab  0f849c02         JZ 0x1010:0e4b
1010:0baf  26837c3e02       CMP word ptr ES:[SI + 0x3e],0x2
1010:0bb4  0f849302         JZ 0x1010:0e4b
1010:0bb8  833e740200       CMP word ptr [0x274],0x0
1010:0bbd  740d             JZ 0x1010:0bcc
1010:0bbf  681010           PUSH 0x1010
1010:0bc2  68e42b           PUSH 0x2be4
1010:0bc5  06               PUSH ES
1010:0bc6  56               PUSH SI
1010:0bc7  9a94cf0810       CALLF 0x1008:cf94
LAB_1010_0bcc:
1010:0bcc  8e4608           MOV ES,word ptr [BP + 0x8]
1010:0bcf  26c7443e0200     MOV word ptr ES:[SI + 0x3e],0x2
1010:0bd5  e97302           JMP 0x1010:0e4b
LAB_1010_0bd8:
1010:0bd8  8b7efa           MOV DI,word ptr [BP + -0x6]
1010:0bdb  e96d02           JMP 0x1010:0e4b
LAB_1010_0bde:
1010:0bde  8b7efa           MOV DI,word ptr [BP + -0x6]
1010:0be1  ebc0             JMP 0x1010:0ba3
caseD_a2:
1010:0be4  66ff7606         PUSH dword ptr [BP + 0x6]
1010:0be8  9a0cd80810       CALLF 0x1008:d80c
1010:0bed  8bf8             MOV DI,AX
1010:0bef  0bf8             OR DI,AX
1010:0bf1  0f845602         JZ 0x1010:0e4b
1010:0bf5  c45e06           LES BX,[BP + 0x6]
1010:0bf8  2680bf840101     CMP byte ptr ES:[BX + 0x184],0x1
1010:0bfe  0f854902         JNZ 0x1010:0e4b
1010:0c02  06               PUSH ES
1010:0c03  53               PUSH BX
1010:0c04  9a44091010       CALLF 0x1010:0944
1010:0c09  e93302           JMP 0x1010:0e3f
caseD_a3:
1010:0c0c  6633c0           XOR EAX,EAX
1010:0c0f  8e4608           MOV ES,word ptr [BP + 0x8]
1010:0c12  66b906000000     MOV ECX,0x6
1010:0c18  8d7c3e           LEA DI,[SI + 0x3e]
1010:0c1b  f366ab           STOSD.REP ES:DI
1010:0c1e  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1010:0c22  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1010:0c26  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1010:0c2b  7306             JNC 0x1010:0c33
1010:0c2d  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1010_0c33:
1010:0c33  8bd8             MOV BX,AX
1010:0c35  8ec2             MOV ES,DX
1010:0c37  268a07           MOV AL,byte ptr ES:[BX]
1010:0c3a  8846ff           MOV byte ptr [BP + -0x1],AL
1010:0c3d  3cfe             CMP AL,0xfe
1010:0c3f  7505             JNZ 0x1010:0c46
1010:0c41  ba0100           MOV DX,0x1
1010:0c44  eb02             JMP 0x1010:0c48
LAB_1010_0c46:
1010:0c46  33d2             XOR DX,DX
LAB_1010_0c48:
1010:0c48  0bd2             OR DX,DX
1010:0c4a  0f85a400         JNZ 0x1010:0cf2
1010:0c4e  39167402         CMP word ptr [0x274],DX
1010:0c52  0f844501         JZ 0x1010:0d9b
1010:0c56  52               PUSH DX
1010:0c57  681010           PUSH 0x1010
1010:0c5a  689228           PUSH 0x2892
1010:0c5d  e93101           JMP 0x1010:0d91
caseD_a4:
1010:0c60  6633c0           XOR EAX,EAX
1010:0c63  8e4608           MOV ES,word ptr [BP + 0x8]
1010:0c66  66b906000000     MOV ECX,0x6
1010:0c6c  8d7c3e           LEA DI,[SI + 0x3e]
1010:0c6f  f366ab           STOSD.REP ES:DI
1010:0c72  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1010:0c76  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1010:0c7a  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1010:0c7f  7306             JNC 0x1010:0c87
1010:0c81  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1010_0c87:
1010:0c87  8bd8             MOV BX,AX
1010:0c89  8ec2             MOV ES,DX
1010:0c8b  268a07           MOV AL,byte ptr ES:[BX]
1010:0c8e  8846ff           MOV byte ptr [BP + -0x1],AL
1010:0c91  3cfe             CMP AL,0xfe
1010:0c93  7505             JNZ 0x1010:0c9a
1010:0c95  ba0100           MOV DX,0x1
1010:0c98  eb02             JMP 0x1010:0c9c
LAB_1010_0c9a:
1010:0c9a  33d2             XOR DX,DX
LAB_1010_0c9c:
1010:0c9c  0bd2             OR DX,DX
1010:0c9e  7552             JNZ 0x1010:0cf2
1010:0ca0  39167402         CMP word ptr [0x274],DX
1010:0ca4  0f84f300         JZ 0x1010:0d9b
1010:0ca8  52               PUSH DX
1010:0ca9  681010           PUSH 0x1010
1010:0cac  68b228           PUSH 0x28b2
1010:0caf  e9df00           JMP 0x1010:0d91
caseD_a5:
1010:0cb2  6633c0           XOR EAX,EAX
1010:0cb5  8e4608           MOV ES,word ptr [BP + 0x8]
1010:0cb8  66b906000000     MOV ECX,0x6
1010:0cbe  8d7c3e           LEA DI,[SI + 0x3e]
1010:0cc1  f366ab           STOSD.REP ES:DI
1010:0cc4  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1010:0cc8  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1010:0ccc  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1010:0cd1  7306             JNC 0x1010:0cd9
1010:0cd3  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1010_0cd9:
1010:0cd9  8bd8             MOV BX,AX
1010:0cdb  8ec2             MOV ES,DX
1010:0cdd  268a07           MOV AL,byte ptr ES:[BX]
1010:0ce0  8846ff           MOV byte ptr [BP + -0x1],AL
1010:0ce3  3cfe             CMP AL,0xfe
1010:0ce5  7505             JNZ 0x1010:0cec
1010:0ce7  ba0100           MOV DX,0x1
1010:0cea  eb02             JMP 0x1010:0cee
LAB_1010_0cec:
1010:0cec  33d2             XOR DX,DX
LAB_1010_0cee:
1010:0cee  0bd2             OR DX,DX
1010:0cf0  7408             JZ 0x1010:0cfa
LAB_1010_0cf2:
1010:0cf2  c646ff01         MOV byte ptr [BP + -0x1],0x1
1010:0cf6  e9a600           JMP 0x1010:0d9f
LAB_1010_0cfa:
1010:0cfa  833e740200       CMP word ptr [0x274],0x0
1010:0cff  0f849800         JZ 0x1010:0d9b
1010:0d03  6a00             PUSH 0x0
1010:0d05  681010           PUSH 0x1010
1010:0d08  689c29           PUSH 0x299c
1010:0d0b  666a00           PUSH 0x0
1010:0d0e  e98200           JMP 0x1010:0d93
caseD_b0:
1010:0d12  ff7608           PUSH word ptr [BP + 0x8]
1010:0d15  56               PUSH SI
1010:0d16  9ad8db0810       CALLF 0x1008:dbd8
1010:0d1b  e92101           JMP 0x1010:0e3f
caseD_b1:
1010:0d1e  ff7608           PUSH word ptr [BP + 0x8]
1010:0d21  56               PUSH SI
1010:0d22  9a80de0810       CALLF 0x1008:de80
1010:0d27  e91301           JMP 0x1010:0e3d
caseD_b2:
1010:0d2a  ff7608           PUSH word ptr [BP + 0x8]
1010:0d2d  56               PUSH SI
1010:0d2e  9a64e00810       CALLF 0x1008:e064
1010:0d33  e90701           JMP 0x1010:0e3d
caseD_b3:
1010:0d36  ff7608           PUSH word ptr [BP + 0x8]
1010:0d39  56               PUSH SI
1010:0d3a  9a20e20810       CALLF 0x1008:e220
1010:0d3f  e9fb00           JMP 0x1010:0e3d
caseD_b4:
1010:0d42  6633c0           XOR EAX,EAX
1010:0d45  8e4608           MOV ES,word ptr [BP + 0x8]
1010:0d48  66b906000000     MOV ECX,0x6
1010:0d4e  8d7c3e           LEA DI,[SI + 0x3e]
1010:0d51  f366ab           STOSD.REP ES:DI
1010:0d54  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1010:0d58  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1010:0d5c  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1010:0d61  7306             JNC 0x1010:0d69
1010:0d63  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1010_0d69:
1010:0d69  8bd8             MOV BX,AX
1010:0d6b  8ec2             MOV ES,DX
1010:0d6d  268a07           MOV AL,byte ptr ES:[BX]
1010:0d70  8846ff           MOV byte ptr [BP + -0x1],AL
1010:0d73  3cfe             CMP AL,0xfe
1010:0d75  7505             JNZ 0x1010:0d7c
1010:0d77  ba0100           MOV DX,0x1
1010:0d7a  eb02             JMP 0x1010:0d7e
LAB_1010_0d7c:
1010:0d7c  33d2             XOR DX,DX
LAB_1010_0d7e:
1010:0d7e  0bd2             OR DX,DX
1010:0d80  0f856eff         JNZ 0x1010:0cf2
1010:0d84  39167402         CMP word ptr [0x274],DX
1010:0d88  7411             JZ 0x1010:0d9b
1010:0d8a  52               PUSH DX
1010:0d8b  681010           PUSH 0x1010
1010:0d8e  68fc29           PUSH 0x29fc
LAB_1010_0d91:
1010:0d91  52               PUSH DX
1010:0d92  52               PUSH DX
LAB_1010_0d93:
1010:0d93  681020           PUSH 0x2010
1010:0d96  9aec00f012       CALLF 0x12f0:00ec
LAB_1010_0d9b:
1010:0d9b  c646ff00         MOV byte ptr [BP + -0x1],0x0
LAB_1010_0d9f:
1010:0d9f  8b7eff           MOV DI,word ptr [BP + -0x1]
1010:0da2  81e7ff00         AND DI,0xff
1010:0da6  e9a200           JMP 0x1010:0e4b
caseD_b5:
1010:0daa  ff7608           PUSH word ptr [BP + 0x8]
1010:0dad  56               PUSH SI
1010:0dae  9a88e50810       CALLF 0x1008:e588
1010:0db3  e98700           JMP 0x1010:0e3d
caseD_b6:
1010:0db6  ff7608           PUSH word ptr [BP + 0x8]
1010:0db9  56               PUSH SI
1010:0dba  9ac8e70810       CALLF 0x1008:e7c8
1010:0dbf  eb7c             JMP 0x1010:0e3d
caseD_b7:
1010:0dc2  ff7608           PUSH word ptr [BP + 0x8]
1010:0dc5  56               PUSH SI
1010:0dc6  9a6eea0810       CALLF 0x1008:ea6e
1010:0dcb  2ae4             SUB AH,AH
1010:0dcd  8bf8             MOV DI,AX
1010:0dcf  0bf8             OR DI,AX
1010:0dd1  7478             JZ 0x1010:0e4b
1010:0dd3  8e4608           MOV ES,word ptr [BP + 0x8]
1010:0dd6  26c49c4c01       LES BX,ES:[SI + 0x14c]
1010:0ddb  26837f3400       CMP word ptr ES:[BX + 0x34],0x0
1010:0de0  7469             JZ 0x1010:0e4b
1010:0de2  8e4608           MOV ES,word ptr [BP + 0x8]
1010:0de5  66268b4438       MOV EAX,dword ptr ES:[SI + 0x38]
1010:0dea  668946fc         MOV dword ptr [BP + -0x4],EAX
1010:0dee  06               PUSH ES
1010:0def  56               PUSH SI
1010:0df0  9a44091010       CALLF 0x1010:0944
1010:0df5  8bf8             MOV DI,AX
1010:0df7  0bf8             OR DI,AX
1010:0df9  7450             JZ 0x1010:0e4b
1010:0dfb  8e4608           MOV ES,word ptr [BP + 0x8]
1010:0dfe  26807c3ca3       CMP byte ptr ES:[SI + 0x3c],0xa3
1010:0e03  7546             JNZ 0x1010:0e4b
1010:0e05  668b46fc         MOV EAX,dword ptr [BP + -0x4]
1010:0e09  6626894438       MOV dword ptr ES:[SI + 0x38],EAX
1010:0e0e  eb3b             JMP 0x1010:0e4b
caseD_c0:
1010:0e10  ff7608           PUSH word ptr [BP + 0x8]
1010:0e13  56               PUSH SI
1010:0e14  9a98ed0810       CALLF 0x1008:ed98
1010:0e19  eb22             JMP 0x1010:0e3d
caseD_c1:
1010:0e1c  ff7608           PUSH word ptr [BP + 0x8]
1010:0e1f  56               PUSH SI
1010:0e20  9a00001010       CALLF 0x1010:0000
1010:0e25  eb16             JMP 0x1010:0e3d
caseD_c2:
1010:0e28  ff7608           PUSH word ptr [BP + 0x8]
1010:0e2b  56               PUSH SI
1010:0e2c  9ac2021010       CALLF 0x1010:02c2
1010:0e31  eb0a             JMP 0x1010:0e3d
caseD_c3:
1010:0e34  ff7608           PUSH word ptr [BP + 0x8]
1010:0e37  56               PUSH SI
1010:0e38  9abe051010       CALLF 0x1010:05be
LAB_1010_0e3d:
1010:0e3d  2ae4             SUB AH,AH
LAB_1010_0e3f:
1010:0e3f  8bf8             MOV DI,AX
1010:0e41  eb08             JMP 0x1010:0e4b
LAB_1010_0e44:
1010:0e44  8e4608           MOV ES,word ptr [BP + 0x8]
1010:0e47  26897c36         MOV word ptr ES:[SI + 0x36],DI
LAB_1010_0e4b:
1010:0e4b  8bc7             MOV AX,DI
1010:0e4d  5e               POP SI
1010:0e4e  5f               POP DI
1010:0e4f  c9               LEAVE
1010:0e50  ca0400           RETF 0x4

; ==== take_IsChannelReady ====
1010:0e54  c80c0000         ENTER 0xc,0x0
1010:0e58  57               PUSH DI
1010:0e59  56               PUSH SI
1010:0e5a  c47606           LES SI,[BP + 0x6]
1010:0e5d  2680bc840101     CMP byte ptr ES:[SI + 0x184],0x1
1010:0e63  7509             JNZ 0x1010:0e6e
LAB_1010_0e65:
1010:0e65  b80100           MOV AX,0x1
1010:0e68  5e               POP SI
1010:0e69  5f               POP DI
1010:0e6a  c9               LEAVE
1010:0e6b  ca0600           RETF 0x6
LAB_1010_0e6e:
1010:0e6e  837e0a01         CMP word ptr [BP + 0xa],0x1
1010:0e72  0f828e00         JC 0x1010:0f04
1010:0e76  837e0a10         CMP word ptr [BP + 0xa],0x10
1010:0e7a  0f878600         JA 0x1010:0f04
1010:0e7e  ff4e0a           DEC word ptr [BP + 0xa]
1010:0e81  8b5e0a           MOV BX,word ptr [BP + 0xa]
1010:0e84  8bc3             MOV AX,BX
1010:0e86  03db             ADD BX,BX
1010:0e88  03d8             ADD BX,AX
1010:0e8a  03db             ADD BX,BX
1010:0e8c  03d8             ADD BX,AX
1010:0e8e  03db             ADD BX,BX
1010:0e90  03de             ADD BX,SI
1010:0e92  66268b4772       MOV EAX,dword ptr ES:[BX + 0x72]
1010:0e97  668946fc         MOV dword ptr [BP + -0x4],EAX
1010:0e9b  660bc0           OR EAX,EAX
1010:0e9e  7464             JZ 0x1010:0f04
1010:0ea0  8bde             MOV BX,SI
1010:0ea2  8b460a           MOV AX,word ptr [BP + 0xa]
1010:0ea5  8bc8             MOV CX,AX
1010:0ea7  03c0             ADD AX,AX
1010:0ea9  03c1             ADD AX,CX
1010:0eab  03c0             ADD AX,AX
1010:0ead  03c1             ADD AX,CX
1010:0eaf  03c0             ADD AX,AX
1010:0eb1  03d8             ADD BX,AX
1010:0eb3  268b7f6c         MOV DI,word ptr ES:[BX + 0x6c]
1010:0eb7  268b476e         MOV AX,word ptr ES:[BX + 0x6e]
1010:0ebb  8946f6           MOV word ptr [BP + -0xa],AX
1010:0ebe  66268b4776       MOV EAX,dword ptr ES:[BX + 0x76]
1010:0ec3  668946f8         MOV dword ptr [BP + -0x8],EAX
1010:0ec7  268b4770         MOV AX,word ptr ES:[BX + 0x70]
1010:0ecb  48               DEC AX
1010:0ecc  8946f4           MOV word ptr [BP + -0xc],AX
1010:0ecf  8a460a           MOV AL,byte ptr [BP + 0xa]
1010:0ed2  50               PUSH AX
1010:0ed3  26c49c4c01       LES BX,ES:[SI + 0x14c]
1010:0ed8  6626ff770c       PUSH dword ptr ES:[BX + 0xc]
1010:0edd  9a185b1010       CALLF 0x1010:5b18
1010:0ee2  57               PUSH DI
1010:0ee3  66ff76f4         PUSH dword ptr [BP + -0xc]
1010:0ee7  66ff76fc         PUSH dword ptr [BP + -0x4]
1010:0eeb  66ff76f8         PUSH dword ptr [BP + -0x8]
1010:0eef  8e4608           MOV ES,word ptr [BP + 0x8]
1010:0ef2  26c49c4c01       LES BX,ES:[SI + 0x14c]
1010:0ef7  6626ff771c       PUSH dword ptr ES:[BX + 0x1c]
1010:0efc  9a808e1010       CALLF 0x1010:8e80
1010:0f01  e961ff           JMP 0x1010:0e65
LAB_1010_0f04:
1010:0f04  33c0             XOR AX,AX
1010:0f06  5e               POP SI
1010:0f07  5f               POP DI
1010:0f08  c9               LEAVE
1010:0f09  ca0600           RETF 0x6

; ==== ExecuteNextVepCmnd ====
1010:0f0c  c8120000         ENTER 0x12,0x0
1010:0f10  57               PUSH DI
1010:0f11  56               PUSH SI
1010:0f12  c47606           LES SI,[BP + 0x6]
1010:0f15  26f6847e0101     TEST byte ptr ES:[SI + 0x17e],0x1
1010:0f1b  7429             JZ 0x1010:0f46
1010:0f1d  2680bc700100     CMP byte ptr ES:[SI + 0x170],0x0
1010:0f23  7407             JZ 0x1010:0f2c
1010:0f25  c6069c0501       MOV byte ptr [0x59c],0x1
1010:0f2a  eb1a             JMP 0x1010:0f46
LAB_1010_0f2c:
1010:0f2c  c6069c0500       MOV byte ptr [0x59c],0x0
1010:0f31  666800000800     PUSH 0x80000
1010:0f37  26c49c4c01       LES BX,ES:[SI + 0x14c]
1010:0f3c  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:0f41  9a52601810       CALLF 0x1018:6052
LAB_1010_0f46:
1010:0f46  803e9c0501       CMP byte ptr [0x59c],0x1
1010:0f4b  0f859000         JNZ 0x1010:0fdf
1010:0f4f  8bc6             MOV AX,SI
1010:0f51  8b5608           MOV DX,word ptr [BP + 0x8]
1010:0f54  057001           ADD AX,0x170
1010:0f57  52               PUSH DX
1010:0f58  50               PUSH AX
1010:0f59  8d46f6           LEA AX,[BP + -0xa]
1010:0f5c  16               PUSH SS
1010:0f5d  50               PUSH AX
1010:0f5e  8d46f2           LEA AX,[BP + -0xe]
1010:0f61  16               PUSH SS
1010:0f62  50               PUSH AX
1010:0f63  8d46ee           LEA AX,[BP + -0x12]
1010:0f66  16               PUSH SS
1010:0f67  50               PUSH AX
1010:0f68  8ec2             MOV ES,DX
1010:0f6a  6626ffb45001     PUSH dword ptr ES:[SI + 0x150]
1010:0f70  9a8c4f1010       CALLF 0x1010:4f8c
1010:0f75  3c08             CMP AL,0x8
1010:0f77  7566             JNZ 0x1010:0fdf
1010:0f79  ff76f6           PUSH word ptr [BP + -0xa]
1010:0f7c  8e4608           MOV ES,word ptr [BP + 0x8]
1010:0f7f  26c49c4c01       LES BX,ES:[SI + 0x14c]
1010:0f84  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1010:0f89  9a8a4a0810       CALLF 0x1008:4a8a
1010:0f8e  6a01             PUSH 0x1
1010:0f90  8e4608           MOV ES,word ptr [BP + 0x8]
1010:0f93  26c49c4c01       LES BX,ES:[SI + 0x14c]
1010:0f98  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1010:0f9d  9ac4540810       CALLF 0x1008:54c4
1010:0fa2  c6069c0502       MOV byte ptr [0x59c],0x2
1010:0fa7  8e4608           MOV ES,word ptr [BP + 0x8]
1010:0faa  26c49c4c01       LES BX,ES:[SI + 0x14c]
1010:0faf  26c45f14         LES BX,ES:[BX + 0x14]
1010:0fb3  26c78790010100   MOV word ptr ES:[BX + 0x190],0x1
1010:0fba  8e4608           MOV ES,word ptr [BP + 0x8]
1010:0fbd  26c49c4c01       LES BX,ES:[SI + 0x14c]
1010:0fc2  6626ff7714       PUSH dword ptr ES:[BX + 0x14]
1010:0fc7  26c45f14         LES BX,ES:[BX + 0x14]
1010:0fcb  26c41f           LES BX,ES:[BX]
1010:0fce  26ff9fa000       CALLF [BX + 0xa0]
1010:0fd3  9a1c02f012       CALLF 0x12f0:021c
1010:0fd8  a34824           MOV [0x2448],AX
1010:0fdb  89164a24         MOV word ptr [0x244a],DX
LAB_1010_0fdf:
1010:0fdf  803e9c0502       CMP byte ptr [0x59c],0x2
1010:0fe4  7539             JNZ 0x1010:101f
1010:0fe6  9a1c02f012       CALLF 0x12f0:021c
1010:0feb  8946f8           MOV word ptr [BP + -0x8],AX
1010:0fee  8956fa           MOV word ptr [BP + -0x6],DX
1010:0ff1  2b064824         SUB AX,word ptr [0x2448]
1010:0ff5  1b164a24         SBB DX,word ptr [0x244a]
1010:0ff9  0bd2             OR DX,DX
1010:0ffb  7505             JNZ 0x1010:1002
1010:0ffd  3db80b           CMP AX,0xbb8
1010:1000  761d             JBE 0x1010:101f
LAB_1010_1002:
1010:1002  c6069c0500       MOV byte ptr [0x59c],0x0
1010:1007  666800000800     PUSH 0x80000
1010:100d  8e4608           MOV ES,word ptr [BP + 0x8]
1010:1010  26c49c4c01       LES BX,ES:[SI + 0x14c]
1010:1015  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:101a  9a52601810       CALLF 0x1018:6052
LAB_1010_101f:
1010:101f  8e4608           MOV ES,word ptr [BP + 0x8]
1010:1022  26f6847e0102     TEST byte ptr ES:[SI + 0x17e],0x2
1010:1028  742a             JZ 0x1010:1054
1010:102a  2680bc5e0100     CMP byte ptr ES:[SI + 0x15e],0x0
1010:1030  7408             JZ 0x1010:103a
1010:1032  c6069d0501       MOV byte ptr [0x59d],0x1
1010:1037  eb1b             JMP 0x1010:1054
LAB_1010_103a:
1010:103a  c6069d0500       MOV byte ptr [0x59d],0x0
1010:103f  666800000400     PUSH 0x40000
1010:1045  26c49c4c01       LES BX,ES:[SI + 0x14c]
1010:104a  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:104f  9a52601810       CALLF 0x1018:6052
LAB_1010_1054:
1010:1054  803e9d0501       CMP byte ptr [0x59d],0x1
1010:1059  0f850d01         JNZ 0x1010:116a
1010:105d  8bc6             MOV AX,SI
1010:105f  8b5608           MOV DX,word ptr [BP + 0x8]
1010:1062  055e01           ADD AX,0x15e
1010:1065  52               PUSH DX
1010:1066  50               PUSH AX
1010:1067  8d46f6           LEA AX,[BP + -0xa]
1010:106a  16               PUSH SS
1010:106b  50               PUSH AX
1010:106c  8d46f2           LEA AX,[BP + -0xe]
1010:106f  16               PUSH SS
1010:1070  50               PUSH AX
1010:1071  8d46ee           LEA AX,[BP + -0x12]
1010:1074  16               PUSH SS
1010:1075  50               PUSH AX
1010:1076  8ec2             MOV ES,DX
1010:1078  6626ffb45001     PUSH dword ptr ES:[SI + 0x150]
1010:107e  9a8c4f1010       CALLF 0x1010:4f8c
1010:1083  3c08             CMP AL,0x8
1010:1085  0f85e100         JNZ 0x1010:116a
1010:1089  8e4608           MOV ES,word ptr [BP + 0x8]
1010:108c  268bbc5c01       MOV DI,word ptr ES:[SI + 0x15c]
1010:1091  83ff01           CMP DI,0x1
1010:1094  0f82a400         JC 0x1010:113c
1010:1098  83ff03           CMP DI,0x3
1010:109b  0f879d00         JA 0x1010:113c
1010:109f  c746fa0800       MOV word ptr [BP + -0x6],0x8
1010:10a4  268b846e01       MOV AX,word ptr ES:[SI + 0x16e]
1010:10a9  8946fe           MOV word ptr [BP + -0x2],AX
1010:10ac  8b46f2           MOV AX,word ptr [BP + -0xe]
1010:10af  8b56f4           MOV DX,word ptr [BP + -0xc]
1010:10b2  051400           ADD AX,0x14
1010:10b5  1bc9             SBB CX,CX
1010:10b7  81e16c00         AND CX,0x6c
1010:10bb  03d1             ADD DX,CX
1010:10bd  8ec2             MOV ES,DX
1010:10bf  8bd8             MOV BX,AX
1010:10c1  26837f0202       CMP word ptr ES:[BX + 0x2],0x2
1010:10c6  7304             JNC 0x1010:10cc
1010:10c8  804efe01         OR byte ptr [BP + -0x2],0x1
LAB_1010_10cc:
1010:10cc  8bc6             MOV AX,SI
1010:10ce  8b5608           MOV DX,word ptr [BP + 0x8]
1010:10d1  055e01           ADD AX,0x15e
1010:10d4  52               PUSH DX
1010:10d5  50               PUSH AX
1010:10d6  8d45ff           LEA AX,[DI + -0x1]
1010:10d9  50               PUSH AX
1010:10da  8ec2             MOV ES,DX
1010:10dc  6626ffb45001     PUSH dword ptr ES:[SI + 0x150]
1010:10e2  9aa05b1010       CALLF 0x1010:5ba0
1010:10e7  8d45ff           LEA AX,[DI + -0x1]
1010:10ea  50               PUSH AX
1010:10eb  ff76fe           PUSH word ptr [BP + -0x2]
1010:10ee  6a08             PUSH 0x8
1010:10f0  8b46f2           MOV AX,word ptr [BP + -0xe]
1010:10f3  8b56f4           MOV DX,word ptr [BP + -0xc]
1010:10f6  052c00           ADD AX,0x2c
1010:10f9  1bc9             SBB CX,CX
1010:10fb  81e16c00         AND CX,0x6c
1010:10ff  03d1             ADD DX,CX
1010:1101  52               PUSH DX
1010:1102  50               PUSH AX
1010:1103  668b46ee         MOV EAX,dword ptr [BP + -0x12]
1010:1107  662d2c000000     SUB EAX,0x2c
1010:110d  6650             PUSH EAX
1010:110f  8e4608           MOV ES,word ptr [BP + 0x8]
1010:1112  26c49c4c01       LES BX,ES:[SI + 0x14c]
1010:1117  6626ff771c       PUSH dword ptr ES:[BX + 0x1c]
1010:111c  9a808e1010       CALLF 0x1010:8e80
1010:1121  8e4608           MOV ES,word ptr [BP + 0x8]
1010:1124  26c49c4c01       LES BX,ES:[SI + 0x14c]
1010:1129  26c45f14         LES BX,ES:[BX + 0x14]
1010:112d  26c78790010100   MOV word ptr ES:[BX + 0x190],0x1
1010:1134  c6069d0502       MOV byte ptr [0x59d],0x2
1010:1139  eb2f             JMP 0x1010:116a
LAB_1010_113c:
1010:113c  833e740200       CMP word ptr [0x274],0x0
1010:1141  7416             JZ 0x1010:1159
1010:1143  6a00             PUSH 0x0
1010:1145  681010           PUSH 0x1010
1010:1148  68462c           PUSH 0x2c46
1010:114b  681010           PUSH 0x1010
1010:114e  68082c           PUSH 0x2c08
1010:1151  681020           PUSH 0x2010
1010:1154  9aec00f012       CALLF 0x12f0:00ec
LAB_1010_1159:
1010:1159  8e4608           MOV ES,word ptr [BP + 0x8]
1010:115c  33c0             XOR AX,AX
1010:115e  2688847e01       MOV byte ptr ES:[SI + 0x17e],AL
1010:1163  5e               POP SI
1010:1164  5f               POP DI
1010:1165  c9               LEAVE
1010:1166  ca0800           RETF 0x8
LAB_1010_116a:
1010:116a  803e9d0502       CMP byte ptr [0x59d],0x2
1010:116f  754a             JNZ 0x1010:11bb
1010:1171  8bc6             MOV AX,SI
1010:1173  8b5608           MOV DX,word ptr [BP + 0x8]
1010:1176  055e01           ADD AX,0x15e
1010:1179  52               PUSH DX
1010:117a  50               PUSH AX
1010:117b  8d46fd           LEA AX,[BP + -0x3]
1010:117e  16               PUSH SS
1010:117f  50               PUSH AX
1010:1180  8d4efc           LEA CX,[BP + -0x4]
1010:1183  16               PUSH SS
1010:1184  51               PUSH CX
1010:1185  8ec2             MOV ES,DX
1010:1187  6626ffb45001     PUSH dword ptr ES:[SI + 0x150]
1010:118d  9a64461010       CALLF 0x1010:4664
1010:1192  807efd00         CMP byte ptr [BP + -0x3],0x0
1010:1196  7406             JZ 0x1010:119e
1010:1198  807efd06         CMP byte ptr [BP + -0x3],0x6
1010:119c  751d             JNZ 0x1010:11bb
LAB_1010_119e:
1010:119e  c6069d0500       MOV byte ptr [0x59d],0x0
1010:11a3  666800000400     PUSH 0x40000
1010:11a9  8e4608           MOV ES,word ptr [BP + 0x8]
1010:11ac  26c49c4c01       LES BX,ES:[SI + 0x14c]
1010:11b1  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:11b6  9a52601810       CALLF 0x1018:6052
LAB_1010_11bb:
1010:11bb  803e9d0500       CMP byte ptr [0x59d],0x0
1010:11c0  752f             JNZ 0x1010:11f1
1010:11c2  803e9c0500       CMP byte ptr [0x59c],0x0
1010:11c7  7528             JNZ 0x1010:11f1
1010:11c9  8e4608           MOV ES,word ptr [BP + 0x8]
1010:11cc  26c744360100     MOV word ptr ES:[SI + 0x36],0x1
1010:11d2  26807c5c01       CMP byte ptr ES:[SI + 0x5c],0x1
1010:11d7  7518             JNZ 0x1010:11f1
1010:11d9  666800000c00     PUSH 0xc0000
1010:11df  8e4608           MOV ES,word ptr [BP + 0x8]
1010:11e2  26c49c4c01       LES BX,ES:[SI + 0x14c]
1010:11e7  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:11ec  9a52601810       CALLF 0x1018:6052
LAB_1010_11f1:
1010:11f1  8e4608           MOV ES,word ptr [BP + 0x8]
1010:11f4  26c6847e0100     MOV byte ptr ES:[SI + 0x17e],0x0
1010:11fa  b80100           MOV AX,0x1
1010:11fd  5e               POP SI
1010:11fe  5f               POP DI
1010:11ff  c9               LEAVE
1010:1200  ca0800           RETF 0x8

; ==== take_IsSlotUsedLater ====
1010:1204  c8040000         ENTER 0x4,0x0
1010:1208  57               PUSH DI
1010:1209  56               PUSH SI
1010:120a  837e0a00         CMP word ptr [BP + 0xa],0x0
1010:120e  7408             JZ 0x1010:1218
LAB_1010_1210:
1010:1210  33c0             XOR AX,AX
1010:1212  5e               POP SI
1010:1213  5f               POP DI
1010:1214  c9               LEAVE
1010:1215  ca0800           RETF 0x8
LAB_1010_1218:
1010:1218  8b7606           MOV SI,word ptr [BP + 0x6]
1010:121b  8e4608           MOV ES,word ptr [BP + 0x8]
1010:121e  66268b442e       MOV EAX,dword ptr ES:[SI + 0x2e]
1010:1223  668946fc         MOV dword ptr [BP + -0x4],EAX
1010:1227  8b7e0c           MOV DI,word ptr [BP + 0xc]
LAB_1010_122a:
1010:122a  ff7608           PUSH word ptr [BP + 0x8]
1010:122d  56               PUSH SI
1010:122e  9a44091010       CALLF 0x1010:0944
1010:1233  0bc0             OR AX,AX
1010:1235  743d             JZ 0x1010:1274
1010:1237  8e4608           MOV ES,word ptr [BP + 0x8]
1010:123a  268a443c         MOV AL,byte ptr ES:[SI + 0x3c]
1010:123e  2ae4             SUB AH,AH
1010:1240  2da400           SUB AX,0xa4
1010:1243  7438             JZ 0x1010:127d
1010:1245  2d1e00           SUB AX,0x1e
1010:1248  740a             JZ 0x1010:1254
1010:124a  48               DEC AX
1010:124b  740f             JZ 0x1010:125c
1010:124d  2d3c00           SUB AX,0x3c
1010:1250  7425             JZ 0x1010:1277
1010:1252  ebd6             JMP 0x1010:122a
LAB_1010_1254:
1010:1254  26397c4c         CMP word ptr ES:[SI + 0x4c],DI
1010:1258  75d0             JNZ 0x1010:122a
1010:125a  eb21             JMP 0x1010:127d
LAB_1010_125c:
1010:125c  26397c3e         CMP word ptr ES:[SI + 0x3e],DI
1010:1260  75c8             JNZ 0x1010:122a
1010:1262  26837c4000       CMP word ptr ES:[SI + 0x40],0x0
1010:1267  74c1             JZ 0x1010:122a
1010:1269  668b46fc         MOV EAX,dword ptr [BP + -0x4]
1010:126d  662689442e       MOV dword ptr ES:[SI + 0x2e],EAX
1010:1272  eb9c             JMP 0x1010:1210
LAB_1010_1274:
1010:1274  8e4608           MOV ES,word ptr [BP + 0x8]
LAB_1010_1277:
1010:1277  26c744360000     MOV word ptr ES:[SI + 0x36],0x0
LAB_1010_127d:
1010:127d  668b46fc         MOV EAX,dword ptr [BP + -0x4]
1010:1281  662689442e       MOV dword ptr ES:[SI + 0x2e],EAX
1010:1286  b80100           MOV AX,0x1
1010:1289  5e               POP SI
1010:128a  5f               POP DI
1010:128b  c9               LEAVE
1010:128c  ca0800           RETF 0x8

; ==== take_SetMusicMode ====
1010:1290  55               PUSH BP
1010:1291  8bec             MOV BP,SP
1010:1293  57               PUSH DI
1010:1294  56               PUSH SI
1010:1295  8b7e0a           MOV DI,word ptr [BP + 0xa]
1010:1298  8b7606           MOV SI,word ptr [BP + 0x6]
1010:129b  83ff01           CMP DI,0x1
1010:129e  7536             JNZ 0x1010:12d6
1010:12a0  8e4608           MOV ES,word ptr [BP + 0x8]
1010:12a3  2639bc8601       CMP word ptr ES:[SI + 0x186],DI
1010:12a8  742c             JZ 0x1010:12d6
1010:12aa  666a00           PUSH 0x0
1010:12ad  26c49c4c01       LES BX,ES:[SI + 0x14c]
1010:12b2  6626ff7710       PUSH dword ptr ES:[BX + 0x10]
1010:12b7  9ad6871010       CALLF 0x1010:87d6
1010:12bc  8e4608           MOV ES,word ptr [BP + 0x8]
1010:12bf  26c49c4c01       LES BX,ES:[SI + 0x14c]
1010:12c4  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1010:12c9  9a704d0810       CALLF 0x1008:4d70
1010:12ce  8e4608           MOV ES,word ptr [BP + 0x8]
1010:12d1  2689bc8201       MOV word ptr ES:[SI + 0x182],DI
LAB_1010_12d6:
1010:12d6  8e4608           MOV ES,word ptr [BP + 0x8]
1010:12d9  2689bc8601       MOV word ptr ES:[SI + 0x186],DI
1010:12de  5e               POP SI
1010:12df  5f               POP DI
1010:12e0  c9               LEAVE
1010:12e1  ca0600           RETF 0x6

; ==== take_ExecuteStatement ====
1010:12e4  c8a00100         ENTER 0x1a0,0x0
1010:12e8  57               PUSH DI
1010:12e9  56               PUSH SI
1010:12ea  8b7606           MOV SI,word ptr [BP + 0x6]
1010:12ed  8e4608           MOV ES,word ptr [BP + 0x8]
1010:12f0  2683bc860101     CMP word ptr ES:[SI + 0x186],0x1
1010:12f6  0f857008         JNZ 0x1010:1b6a
1010:12fa  8b460a           MOV AX,word ptr [BP + 0xa]
1010:12fd  8b560c           MOV DX,word ptr [BP + 0xc]
1010:1300  262b4438         SUB AX,word ptr ES:[SI + 0x38]
1010:1304  261b543a         SBB DX,word ptr ES:[SI + 0x3a]
1010:1308  83fa00           CMP DX,0x0
1010:130b  0f8c5b08         JL 0x1010:1b6a
1010:130f  833e9a0500       CMP word ptr [0x59a],0x0
1010:1314  7442             JZ 0x1010:1358
1010:1316  6626837c3200     CMP dword ptr ES:[SI + 0x32],0x0
1010:131c  743a             JZ 0x1010:1358
1010:131e  26c49c4c01       LES BX,ES:[SI + 0x14c]
1010:1323  26c45f14         LES BX,ES:[BX + 0x14]
1010:1327  81c39001         ADD BX,0x190
1010:132b  899e64fe         MOV word ptr [BP + 0xfe64],BX
1010:132f  8c8666fe         MOV word ptr [BP + 0xfe66],ES
1010:1333  26833f00         CMP word ptr ES:[BX],0x0
1010:1337  751f             JNZ 0x1010:1358
1010:1339  26c7070100       MOV word ptr ES:[BX],0x1
1010:133e  6a05             PUSH 0x5
1010:1340  8e4608           MOV ES,word ptr [BP + 0x8]
1010:1343  26c49c4c01       LES BX,ES:[SI + 0x14c]
1010:1348  6626ff7714       PUSH dword ptr ES:[BX + 0x14]
1010:134d  26c45f14         LES BX,ES:[BX + 0x14]
1010:1351  26c41f           LES BX,ES:[BX]
1010:1354  26ff5f28         CALLF [BX + 0x28]
LAB_1010_1358:
1010:1358  833e740200       CMP word ptr [0x274],0x0
1010:135d  7411             JZ 0x1010:1370
1010:135f  8bc6             MOV AX,SI
1010:1361  8b5608           MOV DX,word ptr [BP + 0x8]
1010:1364  055e00           ADD AX,0x5e
1010:1367  52               PUSH DX
1010:1368  50               PUSH AX
1010:1369  52               PUSH DX
1010:136a  56               PUSH SI
1010:136b  9a94cf0810       CALLF 0x1008:cf94
LAB_1010_1370:
1010:1370  8e4608           MOV ES,word ptr [BP + 0x8]
1010:1373  268a443c         MOV AL,byte ptr ES:[SI + 0x3c]
1010:1377  2ae4             SUB AH,AH
1010:1379  2da000           SUB AX,0xa0
1010:137c  3d2300           CMP AX,0x23
1010:137f  7751             JA 0x1010:13d2
1010:1381  03c0             ADD AX,AX
1010:1383  93               XCHG AX,BX
switchD:
1010:1384  2effa78a13       JMP word ptr CS:[BX + 0x138a]
caseD_a6:
1010:13d2  833e740200       CMP word ptr [0x274],0x0
1010:13d7  7416             JZ 0x1010:13ef
1010:13d9  6a00             PUSH 0x0
1010:13db  681010           PUSH 0x1010
1010:13de  68a82c           PUSH 0x2ca8
LAB_1010_13e1:
1010:13e1  681010           PUSH 0x1010
1010:13e4  68082c           PUSH 0x2c08
1010:13e7  681020           PUSH 0x2010
1010:13ea  9aec00f012       CALLF 0x12f0:00ec
LAB_1010_13ef:
1010:13ef  33c0             XOR AX,AX
1010:13f1  5e               POP SI
1010:13f2  5f               POP DI
1010:13f3  c9               LEAVE
1010:13f4  ca0800           RETF 0x8
caseD_a1:
1010:13f8  26837c3e03       CMP word ptr ES:[SI + 0x3e],0x3
1010:13fd  764b             JBE 0x1010:144a
1010:13ff  26807c4000       CMP byte ptr ES:[SI + 0x40],0x0
1010:1404  0f841707         JZ 0x1010:1b1f
1010:1408  6a02             PUSH 0x2
1010:140a  8d4440           LEA AX,[SI + 0x40]
1010:140d  06               PUSH ES
1010:140e  50               PUSH AX
1010:140f  26c49c4c01       LES BX,ES:[SI + 0x14c]
1010:1414  6626ff7714       PUSH dword ptr ES:[BX + 0x14]
1010:1419  26c45f14         LES BX,ES:[BX + 0x14]
1010:141d  26c41f           LES BX,ES:[BX]
1010:1420  26ff5f20         CALLF [BX + 0x20]
1010:1424  8e4608           MOV ES,word ptr [BP + 0x8]
1010:1427  26f6445002       TEST byte ptr ES:[SI + 0x50],0x2
1010:142c  0f84ef06         JZ 0x1010:1b1f
1010:1430  6a06             PUSH 0x6
1010:1432  26c49c4c01       LES BX,ES:[SI + 0x14c]
1010:1437  6626ff7714       PUSH dword ptr ES:[BX + 0x14]
1010:143c  26c45f14         LES BX,ES:[BX + 0x14]
1010:1440  26c41f           LES BX,ES:[BX]
1010:1443  26ff5f24         CALLF [BX + 0x24]
1010:1447  e9d506           JMP 0x1010:1b1f
LAB_1010_144a:
1010:144a  26807c4000       CMP byte ptr ES:[SI + 0x40],0x0
1010:144f  7519             JNZ 0x1010:146a
1010:1451  268b443e         MOV AX,word ptr ES:[SI + 0x3e]
1010:1455  48               DEC AX
1010:1456  50               PUSH AX
1010:1457  26c49c4c01       LES BX,ES:[SI + 0x14c]
1010:145c  6626ff771c       PUSH dword ptr ES:[BX + 0x1c]
1010:1461  9a9e911010       CALLF 0x1010:919e
1010:1466  e9b606           JMP 0x1010:1b1f
LAB_1010_146a:
1010:146a  8d4440           LEA AX,[SI + 0x40]
1010:146d  06               PUSH ES
1010:146e  50               PUSH AX
1010:146f  8d46f4           LEA AX,[BP + -0xc]
1010:1472  16               PUSH SS
1010:1473  50               PUSH AX
1010:1474  8d46f0           LEA AX,[BP + -0x10]
1010:1477  16               PUSH SS
1010:1478  50               PUSH AX
1010:1479  8d46ec           LEA AX,[BP + -0x14]
1010:147c  16               PUSH SS
1010:147d  50               PUSH AX
1010:147e  6626ffb45001     PUSH dword ptr ES:[SI + 0x150]
1010:1484  9a8c4f1010       CALLF 0x1010:4f8c
1010:1489  3c08             CMP AL,0x8
1010:148b  0f85db06         JNZ 0x1010:1b6a
1010:148f  8e4608           MOV ES,word ptr [BP + 0x8]
1010:1492  2683bc820100     CMP word ptr ES:[SI + 0x182],0x0
1010:1498  7424             JZ 0x1010:14be
1010:149a  26837c3e01       CMP word ptr ES:[SI + 0x3e],0x1
1010:149f  751d             JNZ 0x1010:14be
1010:14a1  6626ff7438       PUSH dword ptr ES:[SI + 0x38]
1010:14a6  6626ffb45401     PUSH dword ptr ES:[SI + 0x154]
1010:14ac  9ad6871010       CALLF 0x1010:87d6
1010:14b1  8e4608           MOV ES,word ptr [BP + 0x8]
1010:14b4  26c78482010000   MOV word ptr ES:[SI + 0x182],0x0
1010:14bb  8e4608           MOV ES,word ptr [BP + 0x8]
LAB_1010_14be:
1010:14be  268b443e         MOV AX,word ptr ES:[SI + 0x3e]
1010:14c2  8946fe           MOV word ptr [BP + -0x2],AX
1010:14c5  3d0100           CMP AX,0x1
1010:14c8  0f820801         JC 0x1010:15d4
1010:14cc  3d0300           CMP AX,0x3
1010:14cf  0f870101         JA 0x1010:15d4
1010:14d3  2683bc800100     CMP word ptr ES:[SI + 0x180],0x0
1010:14d9  740d             JZ 0x1010:14e8
1010:14db  3d0100           CMP AX,0x1
1010:14de  0f853d06         JNZ 0x1010:1b1f
1010:14e2  26c7444e0800     MOV word ptr ES:[SI + 0x4e],0x8
LAB_1010_14e8:
1010:14e8  268b444e         MOV AX,word ptr ES:[SI + 0x4e]
1010:14ec  8946f6           MOV word ptr [BP + -0xa],AX
1010:14ef  268b5c50         MOV BX,word ptr ES:[SI + 0x50]
1010:14f3  c746fc0000       MOV word ptr [BP + -0x4],0x0
1010:14f8  f6c302           TEST BL,0x2
1010:14fb  7407             JZ 0x1010:1504
1010:14fd  c746fc0600       MOV word ptr [BP + -0x4],0x6
1010:1502  eb1a             JMP 0x1010:151e
LAB_1010_1504:
1010:1504  f6c301           TEST BL,0x1
1010:1507  7405             JZ 0x1010:150e
1010:1509  c746fc0800       MOV word ptr [BP + -0x4],0x8
LAB_1010_150e:
1010:150e  8ac3             MOV AL,BL
1010:1510  250400           AND AX,0x4
1010:1513  3d0100           CMP AX,0x1
1010:1516  1bc0             SBB AX,AX
1010:1518  050200           ADD AX,0x2
1010:151b  0946fc           OR word ptr [BP + -0x4],AX
LAB_1010_151e:
1010:151e  837efe02         CMP word ptr [BP + -0x2],0x2
1010:1522  751d             JNZ 0x1010:1541
1010:1524  8bc6             MOV AX,SI
1010:1526  8b5608           MOV DX,word ptr [BP + 0x8]
1010:1529  054000           ADD AX,0x40
1010:152c  52               PUSH DX
1010:152d  50               PUSH AX
1010:152e  8ec2             MOV ES,DX
1010:1530  6626ffb45001     PUSH dword ptr ES:[SI + 0x150]
1010:1536  9a625b1010       CALLF 0x1010:5b62
1010:153b  0bc0             OR AX,AX
1010:153d  0f85de05         JNZ 0x1010:1b1f
LAB_1010_1541:
1010:1541  8bc6             MOV AX,SI
1010:1543  8b5608           MOV DX,word ptr [BP + 0x8]
1010:1546  054000           ADD AX,0x40
1010:1549  52               PUSH DX
1010:154a  50               PUSH AX
1010:154b  8a46fe           MOV AL,byte ptr [BP + -0x2]
1010:154e  fec8             DEC AL
1010:1550  50               PUSH AX
1010:1551  8ec2             MOV ES,DX
1010:1553  6626ffb45001     PUSH dword ptr ES:[SI + 0x150]
1010:1559  9aa05b1010       CALLF 0x1010:5ba0
1010:155e  c45ef0           LES BX,[BP + -0x10]
1010:1561  26803f52         CMP byte ptr ES:[BX],0x52
1010:1565  7445             JZ 0x1010:15ac
1010:1567  26803f72         CMP byte ptr ES:[BX],0x72
1010:156b  743f             JZ 0x1010:15ac
1010:156d  8b46fe           MOV AX,word ptr [BP + -0x2]
1010:1570  48               DEC AX
1010:1571  50               PUSH AX
1010:1572  ff76fc           PUSH word ptr [BP + -0x4]
1010:1575  ff76f6           PUSH word ptr [BP + -0xa]
1010:1578  8bc3             MOV AX,BX
1010:157a  8cc2             MOV DX,ES
1010:157c  050800           ADD AX,0x8
1010:157f  1bc9             SBB CX,CX
1010:1581  81e16c00         AND CX,0x6c
1010:1585  03d1             ADD DX,CX
1010:1587  52               PUSH DX
1010:1588  50               PUSH AX
1010:1589  8b46ec           MOV AX,word ptr [BP + -0x14]
1010:158c  8b56ee           MOV DX,word ptr [BP + -0x12]
1010:158f  2d0800           SUB AX,0x8
LAB_1010_1592:
1010:1592  83da00           SBB DX,0x0
1010:1595  52               PUSH DX
1010:1596  50               PUSH AX
1010:1597  8e4608           MOV ES,word ptr [BP + 0x8]
1010:159a  26c49c4c01       LES BX,ES:[SI + 0x14c]
1010:159f  6626ff771c       PUSH dword ptr ES:[BX + 0x1c]
1010:15a4  9a808e1010       CALLF 0x1010:8e80
1010:15a9  e97305           JMP 0x1010:1b1f
LAB_1010_15ac:
1010:15ac  8b46fe           MOV AX,word ptr [BP + -0x2]
1010:15af  48               DEC AX
1010:15b0  50               PUSH AX
1010:15b1  ff76fc           PUSH word ptr [BP + -0x4]
1010:15b4  ff76f6           PUSH word ptr [BP + -0xa]
1010:15b7  8bc3             MOV AX,BX
1010:15b9  8cc2             MOV DX,ES
1010:15bb  052c00           ADD AX,0x2c
1010:15be  1bc9             SBB CX,CX
1010:15c0  81e16c00         AND CX,0x6c
1010:15c4  03d1             ADD DX,CX
1010:15c6  52               PUSH DX
1010:15c7  50               PUSH AX
1010:15c8  8b46ec           MOV AX,word ptr [BP + -0x14]
1010:15cb  8b56ee           MOV DX,word ptr [BP + -0x12]
1010:15ce  2d2c00           SUB AX,0x2c
1010:15d1  ebbf             JMP 0x1010:1592
LAB_1010_15d4:
1010:15d4  833e740200       CMP word ptr [0x274],0x0
1010:15d9  0f8412fe         JZ 0x1010:13ef
1010:15dd  6a00             PUSH 0x0
1010:15df  681010           PUSH 0x1010
1010:15e2  68902c           PUSH 0x2c90
1010:15e5  e9f9fd           JMP 0x1010:13e1
caseD_a2:
1010:15e8  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:15eb  26807f4000       CMP byte ptr ES:[BX + 0x40],0x0
1010:15f0  0f842b05         JZ 0x1010:1b1f
1010:15f4  8d4740           LEA AX,[BX + 0x40]
1010:15f7  06               PUSH ES
1010:15f8  50               PUSH AX
1010:15f9  8d46f4           LEA AX,[BP + -0xc]
1010:15fc  16               PUSH SS
1010:15fd  50               PUSH AX
1010:15fe  8d46f0           LEA AX,[BP + -0x10]
1010:1601  16               PUSH SS
1010:1602  50               PUSH AX
1010:1603  8d46ec           LEA AX,[BP + -0x14]
1010:1606  16               PUSH SS
1010:1607  50               PUSH AX
1010:1608  6626ffb75001     PUSH dword ptr ES:[BX + 0x150]
1010:160e  9a8c4f1010       CALLF 0x1010:4f8c
1010:1613  3c08             CMP AL,0x8
1010:1615  0f855105         JNZ 0x1010:1b6a
1010:1619  8e4608           MOV ES,word ptr [BP + 0x8]
1010:161c  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:161f  26837f3e01       CMP word ptr ES:[BX + 0x3e],0x1
1010:1624  0f823401         JC 0x1010:175c
1010:1628  26837f3e10       CMP word ptr ES:[BX + 0x3e],0x10
1010:162d  0f872b01         JA 0x1010:175c
1010:1631  268b774e         MOV SI,word ptr ES:[BX + 0x4e]
1010:1635  8d4740           LEA AX,[BX + 0x40]
1010:1638  06               PUSH ES
1010:1639  50               PUSH AX
1010:163a  268a473e         MOV AL,byte ptr ES:[BX + 0x3e]
1010:163e  50               PUSH AX
1010:163f  6626ffb75001     PUSH dword ptr ES:[BX + 0x150]
1010:1645  9a6a5a1010       CALLF 0x1010:5a6a
1010:164a  c45ef0           LES BX,[BP + -0x10]
1010:164d  26803f52         CMP byte ptr ES:[BX],0x52
1010:1651  7479             JZ 0x1010:16cc
1010:1653  26803f72         CMP byte ptr ES:[BX],0x72
1010:1657  7473             JZ 0x1010:16cc
1010:1659  c45e06           LES BX,[BP + 0x6]
1010:165c  8b46ec           MOV AX,word ptr [BP + -0x14]
1010:165f  268b7f3e         MOV DI,word ptr ES:[BX + 0x3e]
1010:1663  8b56ee           MOV DX,word ptr [BP + -0x12]
1010:1666  2d0800           SUB AX,0x8
1010:1669  83da00           SBB DX,0x0
1010:166c  8946fc           MOV word ptr [BP + -0x4],AX
1010:166f  8956fe           MOV word ptr [BP + -0x2],DX
1010:1672  8b46f0           MOV AX,word ptr [BP + -0x10]
1010:1675  8b56f2           MOV DX,word ptr [BP + -0xe]
1010:1678  050800           ADD AX,0x8
1010:167b  1bc9             SBB CX,CX
1010:167d  81e16c00         AND CX,0x6c
1010:1681  03d1             ADD DX,CX
1010:1683  8946f8           MOV word ptr [BP + -0x8],AX
1010:1686  8956fa           MOV word ptr [BP + -0x6],DX
1010:1689  26837f3e01       CMP word ptr ES:[BX + 0x3e],0x1
1010:168e  0f82a800         JC 0x1010:173a
1010:1692  83ff10           CMP DI,0x10
1010:1695  0f87a100         JA 0x1010:173a
1010:1699  8bc7             MOV AX,DI
1010:169b  03ff             ADD DI,DI
1010:169d  03f8             ADD DI,AX
1010:169f  03ff             ADD DI,DI
1010:16a1  03f8             ADD DI,AX
1010:16a3  03ff             ADD DI,DI
1010:16a5  03fb             ADD DI,BX
1010:16a7  83ef0e           SUB DI,0xe
1010:16aa  6626c7456c02000100 MOV dword ptr ES:[DI + 0x6c],0x10002
1010:16b3  26897570         MOV word ptr ES:[DI + 0x70],SI
1010:16b7  668b46f8         MOV EAX,dword ptr [BP + -0x8]
1010:16bb  6626894572       MOV dword ptr ES:[DI + 0x72],EAX
1010:16c0  668b46fc         MOV EAX,dword ptr [BP + -0x4]
1010:16c4  6626894576       MOV dword ptr ES:[DI + 0x76],EAX
1010:16c9  e95304           JMP 0x1010:1b1f
LAB_1010_16cc:
1010:16cc  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:16cf  8e4608           MOV ES,word ptr [BP + 0x8]
1010:16d2  268b7f3e         MOV DI,word ptr ES:[BX + 0x3e]
1010:16d6  668b46ec         MOV EAX,dword ptr [BP + -0x14]
1010:16da  662d2c000000     SUB EAX,0x2c
1010:16e0  668946fc         MOV dword ptr [BP + -0x4],EAX
1010:16e4  8b46f0           MOV AX,word ptr [BP + -0x10]
1010:16e7  8b56f2           MOV DX,word ptr [BP + -0xe]
1010:16ea  052c00           ADD AX,0x2c
1010:16ed  1bc9             SBB CX,CX
1010:16ef  81e16c00         AND CX,0x6c
1010:16f3  03d1             ADD DX,CX
1010:16f5  8946f8           MOV word ptr [BP + -0x8],AX
1010:16f8  8956fa           MOV word ptr [BP + -0x6],DX
1010:16fb  26837f3e01       CMP word ptr ES:[BX + 0x3e],0x1
1010:1700  7238             JC 0x1010:173a
1010:1702  83ff10           CMP DI,0x10
1010:1705  7733             JA 0x1010:173a
1010:1707  8bc7             MOV AX,DI
1010:1709  03ff             ADD DI,DI
1010:170b  03f8             ADD DI,AX
1010:170d  03ff             ADD DI,DI
1010:170f  03f8             ADD DI,AX
1010:1711  03ff             ADD DI,DI
1010:1713  03df             ADD BX,DI
1010:1715  83eb0e           SUB BX,0xe
1010:1718  6626c7476c02000100 MOV dword ptr ES:[BX + 0x6c],0x10002
1010:1721  26897770         MOV word ptr ES:[BX + 0x70],SI
1010:1725  668b46f8         MOV EAX,dword ptr [BP + -0x8]
1010:1729  6626894772       MOV dword ptr ES:[BX + 0x72],EAX
1010:172e  668b46fc         MOV EAX,dword ptr [BP + -0x4]
1010:1732  6626894776       MOV dword ptr ES:[BX + 0x76],EAX
1010:1737  e9e503           JMP 0x1010:1b1f
LAB_1010_173a:
1010:173a  833e740200       CMP word ptr [0x274],0x0
1010:173f  0f84dc03         JZ 0x1010:1b1f
1010:1743  6a00             PUSH 0x0
1010:1745  681010           PUSH 0x1010
1010:1748  68242c           PUSH 0x2c24
1010:174b  681010           PUSH 0x1010
1010:174e  68082c           PUSH 0x2c08
1010:1751  681020           PUSH 0x2010
1010:1754  9aec00f012       CALLF 0x12f0:00ec
1010:1759  e9c303           JMP 0x1010:1b1f
LAB_1010_175c:
1010:175c  833e740200       CMP word ptr [0x274],0x0
1010:1761  0f848afc         JZ 0x1010:13ef
1010:1765  26ff773e         PUSH word ptr ES:[BX + 0x3e]
1010:1769  681010           PUSH 0x1010
1010:176c  68742c           PUSH 0x2c74
1010:176f  8d8668fe         LEA AX,[BP + 0xfe68]
1010:1773  16               PUSH SS
1010:1774  50               PUSH AX
1010:1775  9ac6070010       CALLF 0x1000:07c6
1010:177a  83c40a           ADD SP,0xa
1010:177d  6a00             PUSH 0x0
1010:177f  8d8668fe         LEA AX,[BP + 0xfe68]
1010:1783  16               PUSH SS
1010:1784  50               PUSH AX
1010:1785  e959fc           JMP 0x1010:13e1
caseD_a3:
1010:1788  666800000d00     PUSH 0xd0000
1010:178e  26c49c4c01       LES BX,ES:[SI + 0x14c]
1010:1793  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:1798  9a52601810       CALLF 0x1018:6052
1010:179d  e97f03           JMP 0x1010:1b1f
caseD_a4:
1010:17a0  26c49c4c01       LES BX,ES:[SI + 0x14c]
1010:17a5  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1010:17aa  9a86450810       CALLF 0x1008:4586
1010:17af  6a00             PUSH 0x0
1010:17b1  8e4608           MOV ES,word ptr [BP + 0x8]
LAB_1010_17b4:
1010:17b4  26c49c4c01       LES BX,ES:[SI + 0x14c]
1010:17b9  6626ff7714       PUSH dword ptr ES:[BX + 0x14]
1010:17be  26c45f14         LES BX,ES:[BX + 0x14]
1010:17c2  26c41f           LES BX,ES:[BX]
1010:17c5  26ff5f1c         CALLF [BX + 0x1c]
1010:17c9  e95303           JMP 0x1010:1b1f
caseD_b0:
1010:17cc  8e4608           MOV ES,word ptr [BP + 0x8]
1010:17cf  6626ff7440       PUSH dword ptr ES:[SI + 0x40]
1010:17d4  26ff743e         PUSH word ptr ES:[SI + 0x3e]
1010:17d8  26c49c4c01       LES BX,ES:[SI + 0x14c]
1010:17dd  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1010:17e2  9a6e490810       CALLF 0x1008:496e
1010:17e7  e93503           JMP 0x1010:1b1f
caseD_b1:
1010:17ea  26807c3e00       CMP byte ptr ES:[SI + 0x3e],0x0
1010:17ef  0f842c03         JZ 0x1010:1b1f
1010:17f3  8d443e           LEA AX,[SI + 0x3e]
1010:17f6  06               PUSH ES
1010:17f7  50               PUSH AX
1010:17f8  8d46f4           LEA AX,[BP + -0xc]
1010:17fb  16               PUSH SS
1010:17fc  50               PUSH AX
1010:17fd  8d46f0           LEA AX,[BP + -0x10]
1010:1800  16               PUSH SS
1010:1801  50               PUSH AX
1010:1802  8d46ec           LEA AX,[BP + -0x14]
1010:1805  16               PUSH SS
1010:1806  50               PUSH AX
1010:1807  6626ffb45001     PUSH dword ptr ES:[SI + 0x150]
1010:180d  9a8c4f1010       CALLF 0x1010:4f8c
1010:1812  3c08             CMP AL,0x8
1010:1814  0f855203         JNZ 0x1010:1b6a
1010:1818  ff76f4           PUSH word ptr [BP + -0xc]
1010:181b  8e4608           MOV ES,word ptr [BP + 0x8]
1010:181e  26c49c4c01       LES BX,ES:[SI + 0x14c]
1010:1823  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1010:1828  9ada490810       CALLF 0x1008:49da
1010:182d  e9ef02           JMP 0x1010:1b1f
caseD_b2:
1010:1830  6626ff743e       PUSH dword ptr ES:[SI + 0x3e]
1010:1835  26c49c4c01       LES BX,ES:[SI + 0x14c]
1010:183a  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1010:183f  9a32490810       CALLF 0x1008:4932
1010:1844  6a01             PUSH 0x1
1010:1846  8e4608           MOV ES,word ptr [BP + 0x8]
1010:1849  26c49c4c01       LES BX,ES:[SI + 0x14c]
1010:184e  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1010:1853  9ac4540810       CALLF 0x1008:54c4
1010:1858  8e4608           MOV ES,word ptr [BP + 0x8]
1010:185b  2683bc820100     CMP word ptr ES:[SI + 0x182],0x0
1010:1861  0f84ba02         JZ 0x1010:1b1f
1010:1865  6626ff7438       PUSH dword ptr ES:[SI + 0x38]
1010:186a  6626ffb45401     PUSH dword ptr ES:[SI + 0x154]
1010:1870  9ad6871010       CALLF 0x1010:87d6
1010:1875  8e4608           MOV ES,word ptr [BP + 0x8]
1010:1878  26c78482010000   MOV word ptr ES:[SI + 0x182],0x0
1010:187f  e99d02           JMP 0x1010:1b1f
caseD_b3:
1010:1882  26837c4000       CMP word ptr ES:[SI + 0x40],0x0
1010:1887  7441             JZ 0x1010:18ca
1010:1889  26ff743e         PUSH word ptr ES:[SI + 0x3e]
1010:188d  26ff7442         PUSH word ptr ES:[SI + 0x42]
1010:1891  26ff7446         PUSH word ptr ES:[SI + 0x46]
1010:1895  26ff7448         PUSH word ptr ES:[SI + 0x48]
1010:1899  26ff744a         PUSH word ptr ES:[SI + 0x4a]
1010:189d  26ff744c         PUSH word ptr ES:[SI + 0x4c]
1010:18a1  26ff744e         PUSH word ptr ES:[SI + 0x4e]
1010:18a5  26ff7450         PUSH word ptr ES:[SI + 0x50]
1010:18a9  26ff7452         PUSH word ptr ES:[SI + 0x52]
1010:18ad  26ff7454         PUSH word ptr ES:[SI + 0x54]
1010:18b1  26c49c4c01       LES BX,ES:[SI + 0x14c]
1010:18b6  6626ff7714       PUSH dword ptr ES:[BX + 0x14]
1010:18bb  26c45f14         LES BX,ES:[BX + 0x14]
1010:18bf  26c41f           LES BX,ES:[BX]
1010:18c2  26ff5f18         CALLF [BX + 0x18]
1010:18c6  e95602           JMP 0x1010:1b1f
LAB_1010_18ca:
1010:18ca  26ff743e         PUSH word ptr ES:[SI + 0x3e]
1010:18ce  e9e3fe           JMP 0x1010:17b4
caseD_b4:
1010:18d2  6a00             PUSH 0x0
1010:18d4  26c49c4c01       LES BX,ES:[SI + 0x14c]
1010:18d9  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1010:18de  9ac4540810       CALLF 0x1008:54c4
1010:18e3  e93902           JMP 0x1010:1b1f
caseD_b7:
1010:18e6  8d8668ff         LEA AX,[BP + 0xff68]
1010:18ea  16               PUSH SS
1010:18eb  50               PUSH AX
1010:18ec  8b4606           MOV AX,word ptr [BP + 0x6]
1010:18ef  8cc2             MOV DX,ES
1010:18f1  054600           ADD AX,0x46
1010:18f4  06               PUSH ES
1010:18f5  50               PUSH AX
1010:18f6  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:18f9  26c49f5001       LES BX,ES:[BX + 0x150]
1010:18fe  6626ffb7ba03     PUSH dword ptr ES:[BX + 0x3ba]
1010:1904  8bf0             MOV SI,AX
1010:1906  8bfa             MOV DI,DX
1010:1908  9a1a821010       CALLF 0x1010:821a
1010:190d  bbac39           MOV BX,0x39ac
1010:1910  b80810           MOV AX,0x1008
1010:1913  899e60fe         MOV word ptr [BP + 0xfe60],BX
1010:1917  898662fe         MOV word ptr [BP + 0xfe62],AX
1010:191b  57               PUSH DI
1010:191c  56               PUSH SI
1010:191d  8db668ff         LEA SI,[BP + 0xff68]
1010:1921  1e               PUSH DS
1010:1922  c4be60fe         LES DI,[BP + 0xfe60]
1010:1926  b9ffff           MOV CX,0xffff
1010:1929  33c0             XOR AX,AX
1010:192b  f2ae             SCASB.REPNE ES:DI
1010:192d  f7d1             NOT CX
1010:192f  2bf9             SUB DI,CX
1010:1931  8bd9             MOV BX,CX
1010:1933  87fe             XCHG SI,DI
1010:1935  1e               PUSH DS
1010:1936  06               PUSH ES
1010:1937  1f               POP DS
1010:1938  07               POP ES
1010:1939  b9ffff           MOV CX,0xffff
1010:193c  f2ae             SCASB.REPNE ES:DI
1010:193e  4f               DEC DI
1010:193f  8bcb             MOV CX,BX
1010:1941  d1e9             SHR CX,0x1
1010:1943  f3a5             MOVSW.REP ES:DI,SI
1010:1945  13c9             ADC CX,CX
1010:1947  f3a4             MOVSB.REP ES:DI,SI
1010:1949  1f               POP DS
1010:194a  5e               POP SI
1010:194b  5f               POP DI
1010:194c  8bcf             MOV CX,DI
1010:194e  8bfe             MOV DI,SI
1010:1950  8db668ff         LEA SI,[BP + 0xff68]
1010:1954  8ec1             MOV ES,CX
1010:1956  1e               PUSH DS
1010:1957  b9ffff           MOV CX,0xffff
1010:195a  f2ae             SCASB.REPNE ES:DI
1010:195c  f7d1             NOT CX
1010:195e  2bf9             SUB DI,CX
1010:1960  8bd9             MOV BX,CX
1010:1962  87fe             XCHG SI,DI
1010:1964  1e               PUSH DS
1010:1965  06               PUSH ES
1010:1966  1f               POP DS
1010:1967  07               POP ES
1010:1968  b9ffff           MOV CX,0xffff
1010:196b  f2ae             SCASB.REPNE ES:DI
1010:196d  4f               DEC DI
1010:196e  8bcb             MOV CX,BX
1010:1970  d1e9             SHR CX,0x1
1010:1972  f3a5             MOVSW.REP ES:DI,SI
1010:1974  13c9             ADC CX,CX
1010:1976  f3a4             MOVSB.REP ES:DI,SI
1010:1978  1f               POP DS
1010:1979  8d8668ff         LEA AX,[BP + 0xff68]
1010:197d  16               PUSH SS
1010:197e  50               PUSH AX
1010:197f  c45e06           LES BX,[BP + 0x6]
1010:1982  26ff773e         PUSH word ptr ES:[BX + 0x3e]
1010:1986  26ff7740         PUSH word ptr ES:[BX + 0x40]
1010:198a  26ff7742         PUSH word ptr ES:[BX + 0x42]
1010:198e  26ff7744         PUSH word ptr ES:[BX + 0x44]
1010:1992  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:1997  6626ff7714       PUSH dword ptr ES:[BX + 0x14]
1010:199c  26c45f14         LES BX,ES:[BX + 0x14]
1010:19a0  26c41f           LES BX,ES:[BX]
1010:19a3  26ff9fac00       CALLF [BX + 0xac]
1010:19a8  e97401           JMP 0x1010:1b1f
caseD_c1:
1010:19ac  66260fbf443e     MOVSX EAX,word ptr ES:[SI + 0x3e]
1010:19b2  6650             PUSH EAX
1010:19b4  66260fbf4440     MOVSX EAX,word ptr ES:[SI + 0x40]
1010:19ba  6650             PUSH EAX
1010:19bc  66260fbf4442     MOVSX EAX,word ptr ES:[SI + 0x42]
1010:19c2  66c1e00a         SHL EAX,0xa
1010:19c6  6650             PUSH EAX
1010:19c8  66260fbf4444     MOVSX EAX,word ptr ES:[SI + 0x44]
1010:19ce  66c1e00a         SHL EAX,0xa
1010:19d2  6650             PUSH EAX
1010:19d4  66260fbf4446     MOVSX EAX,word ptr ES:[SI + 0x46]
1010:19da  66c1e00a         SHL EAX,0xa
1010:19de  6650             PUSH EAX
1010:19e0  66260fbf4448     MOVSX EAX,word ptr ES:[SI + 0x48]
1010:19e6  66c1e00a         SHL EAX,0xa
1010:19ea  6650             PUSH EAX
1010:19ec  66260fbf444a     MOVSX EAX,word ptr ES:[SI + 0x4a]
1010:19f2  66c1e00a         SHL EAX,0xa
1010:19f6  6650             PUSH EAX
1010:19f8  66260fbf444c     MOVSX EAX,word ptr ES:[SI + 0x4c]
1010:19fe  66c1e00a         SHL EAX,0xa
1010:1a02  6650             PUSH EAX
1010:1a04  66260fbf444e     MOVSX EAX,word ptr ES:[SI + 0x4e]
1010:1a0a  6650             PUSH EAX
1010:1a0c  26c49c4c01       LES BX,ES:[SI + 0x14c]
1010:1a11  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1010:1a16  9a644c0810       CALLF 0x1008:4c64
1010:1a1b  e90101           JMP 0x1010:1b1f
caseD_c2:
1010:1a1e  26807c3e00       CMP byte ptr ES:[SI + 0x3e],0x0
1010:1a23  0f84f800         JZ 0x1010:1b1f
1010:1a27  8d443e           LEA AX,[SI + 0x3e]
1010:1a2a  06               PUSH ES
1010:1a2b  50               PUSH AX
1010:1a2c  8d46f4           LEA AX,[BP + -0xc]
1010:1a2f  16               PUSH SS
1010:1a30  50               PUSH AX
1010:1a31  8d46f0           LEA AX,[BP + -0x10]
1010:1a34  16               PUSH SS
1010:1a35  50               PUSH AX
1010:1a36  8d46ec           LEA AX,[BP + -0x14]
1010:1a39  16               PUSH SS
1010:1a3a  50               PUSH AX
1010:1a3b  6626ffb45001     PUSH dword ptr ES:[SI + 0x150]
1010:1a41  9a8c4f1010       CALLF 0x1010:4f8c
1010:1a46  3c08             CMP AL,0x8
1010:1a48  0f851e01         JNZ 0x1010:1b6a
1010:1a4c  8e4608           MOV ES,word ptr [BP + 0x8]
1010:1a4f  26ff744c         PUSH word ptr ES:[SI + 0x4c]
1010:1a53  ff76f4           PUSH word ptr [BP + -0xc]
1010:1a56  26c49c4c01       LES BX,ES:[SI + 0x14c]
1010:1a5b  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1010:1a60  9aae4d0810       CALLF 0x1008:4dae
1010:1a65  8e4608           MOV ES,word ptr [BP + 0x8]
1010:1a68  26ff744c         PUSH word ptr ES:[SI + 0x4c]
1010:1a6c  6a00             PUSH 0x0
1010:1a6e  26ff744e         PUSH word ptr ES:[SI + 0x4e]
1010:1a72  26c49c4c01       LES BX,ES:[SI + 0x14c]
1010:1a77  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1010:1a7c  9afe500810       CALLF 0x1008:50fe
1010:1a81  e99b00           JMP 0x1010:1b1f
caseD_c3:
1010:1a84  66c746fc00000000 MOV dword ptr [BP + -0x4],0x0
1010:1a8c  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:1a8f  26f6474e01       TEST byte ptr ES:[BX + 0x4e],0x1
1010:1a94  7405             JZ 0x1010:1a9b
1010:1a96  c746fc0010       MOV word ptr [BP + -0x4],0x1000
LAB_1010_1a9b:
1010:1a9b  26f6474e02       TEST byte ptr ES:[BX + 0x4e],0x2
1010:1aa0  7404             JZ 0x1010:1aa6
1010:1aa2  804efd20         OR byte ptr [BP + -0x3],0x20
LAB_1010_1aa6:
1010:1aa6  26ff773e         PUSH word ptr ES:[BX + 0x3e]
1010:1aaa  66260fbf4744     MOVSX EAX,word ptr ES:[BX + 0x44]
1010:1ab0  6650             PUSH EAX
1010:1ab2  66260fbf4746     MOVSX EAX,word ptr ES:[BX + 0x46]
1010:1ab8  6650             PUSH EAX
1010:1aba  26ff7748         PUSH word ptr ES:[BX + 0x48]
1010:1abe  6626ff774a       PUSH dword ptr ES:[BX + 0x4a]
1010:1ac3  ff76fc           PUSH word ptr [BP + -0x4]
1010:1ac6  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:1acb  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1010:1ad0  9ac24e0810       CALLF 0x1008:4ec2
1010:1ad5  c45e06           LES BX,[BP + 0x6]
1010:1ad8  26ff773e         PUSH word ptr ES:[BX + 0x3e]
1010:1adc  26ff7740         PUSH word ptr ES:[BX + 0x40]
1010:1ae0  26ff7742         PUSH word ptr ES:[BX + 0x42]
1010:1ae4  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:1ae9  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1010:1aee  9a764e0810       CALLF 0x1008:4e76
1010:1af3  c45e06           LES BX,[BP + 0x6]
1010:1af6  268b7f3e         MOV DI,word ptr ES:[BX + 0x3e]
1010:1afa  57               PUSH DI
1010:1afb  26ff7740         PUSH word ptr ES:[BX + 0x40]
1010:1aff  06               PUSH ES
1010:1b00  53               PUSH BX
1010:1b01  9a04121010       CALLF 0x1010:1204
1010:1b06  0bc0             OR AX,AX
1010:1b08  7415             JZ 0x1010:1b1f
1010:1b0a  57               PUSH DI
1010:1b0b  6a00             PUSH 0x0
1010:1b0d  c45e06           LES BX,[BP + 0x6]
1010:1b10  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:1b15  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1010:1b1a  9aae4d0810       CALLF 0x1008:4dae
caseD_a0:
1010:1b1f  66ff7606         PUSH dword ptr [BP + 0x6]
1010:1b23  9a44091010       CALLF 0x1010:0944
1010:1b28  8bf8             MOV DI,AX
1010:1b2a  c45e06           LES BX,[BP + 0x6]
1010:1b2d  26837f3600       CMP word ptr ES:[BX + 0x36],0x0
1010:1b32  742e             JZ 0x1010:1b62
1010:1b34  26807f5c02       CMP byte ptr ES:[BX + 0x5c],0x2
1010:1b39  740f             JZ 0x1010:1b4a
1010:1b3b  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:1b40  6626ff7718       PUSH dword ptr ES:[BX + 0x18]
1010:1b45  9aa6971010       CALLF 0x1010:97a6
LAB_1010_1b4a:
1010:1b4a  666800000d00     PUSH 0xd0000
1010:1b50  c45e06           LES BX,[BP + 0x6]
1010:1b53  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:1b58  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:1b5d  9a52601810       CALLF 0x1018:6052
LAB_1010_1b62:
1010:1b62  8bc7             MOV AX,DI
1010:1b64  5e               POP SI
1010:1b65  5f               POP DI
1010:1b66  c9               LEAVE
1010:1b67  ca0800           RETF 0x8
LAB_1010_1b6a:
1010:1b6a  b80100           MOV AX,0x1
1010:1b6d  5e               POP SI
1010:1b6e  5f               POP DI
1010:1b6f  c9               LEAVE
1010:1b70  ca0800           RETF 0x8

; ==== take_PrefetchAssets ====
1010:1b74  55               PUSH BP
1010:1b75  8bec             MOV BP,SP
1010:1b77  57               PUSH DI
1010:1b78  56               PUSH SI
1010:1b79  8b7606           MOV SI,word ptr [BP + 0x6]
LAB_1010_1b7c:
1010:1b7c  ff7608           PUSH word ptr [BP + 0x8]
1010:1b7f  56               PUSH SI
1010:1b80  9a44091010       CALLF 0x1010:0944
1010:1b85  8bf8             MOV DI,AX
1010:1b87  0bf8             OR DI,AX
1010:1b89  745b             JZ 0x1010:1be6
1010:1b8b  8e4608           MOV ES,word ptr [BP + 0x8]
1010:1b8e  268a443c         MOV AL,byte ptr ES:[SI + 0x3c]
1010:1b92  2ae4             SUB AH,AH
1010:1b94  2da100           SUB AX,0xa1
1010:1b97  740f             JZ 0x1010:1ba8
1010:1b99  48               DEC AX
1010:1b9a  7413             JZ 0x1010:1baf
1010:1b9c  2d0f00           SUB AX,0xf
1010:1b9f  7433             JZ 0x1010:1bd4
1010:1ba1  2d1100           SUB AX,0x11
1010:1ba4  742e             JZ 0x1010:1bd4
1010:1ba6  ebd4             JMP 0x1010:1b7c
LAB_1010_1ba8:
1010:1ba8  26837c3e03       CMP word ptr ES:[SI + 0x3e],0x3
1010:1bad  77cd             JA 0x1010:1b7c
LAB_1010_1baf:
1010:1baf  26807c4000       CMP byte ptr ES:[SI + 0x40],0x0
1010:1bb4  74c6             JZ 0x1010:1b7c
1010:1bb6  8bc6             MOV AX,SI
1010:1bb8  8b5608           MOV DX,word ptr [BP + 0x8]
1010:1bbb  054000           ADD AX,0x40
LAB_1010_1bbe:
1010:1bbe  52               PUSH DX
1010:1bbf  50               PUSH AX
1010:1bc0  8ec2             MOV ES,DX
1010:1bc2  6626ff7438       PUSH dword ptr ES:[SI + 0x38]
1010:1bc7  6626ffb45001     PUSH dword ptr ES:[SI + 0x150]
1010:1bcd  9a5e491010       CALLF 0x1010:495e
1010:1bd2  eba8             JMP 0x1010:1b7c
LAB_1010_1bd4:
1010:1bd4  26807c3e00       CMP byte ptr ES:[SI + 0x3e],0x0
1010:1bd9  74a1             JZ 0x1010:1b7c
1010:1bdb  8bc6             MOV AX,SI
1010:1bdd  8b5608           MOV DX,word ptr [BP + 0x8]
1010:1be0  053e00           ADD AX,0x3e
1010:1be3  ebd9             JMP 0x1010:1bbe
LAB_1010_1be6:
1010:1be6  8e4608           MOV ES,word ptr [BP + 0x8]
1010:1be9  0bff             OR DI,DI
1010:1beb  752f             JNZ 0x1010:1c1c
1010:1bed  26397c36         CMP word ptr ES:[SI + 0x36],DI
1010:1bf1  7421             JZ 0x1010:1c14
1010:1bf3  26897c36         MOV word ptr ES:[SI + 0x36],DI
1010:1bf7  268b442a         MOV AX,word ptr ES:[SI + 0x2a]
1010:1bfb  268b542c         MOV DX,word ptr ES:[SI + 0x2c]
1010:1bff  050800           ADD AX,0x8
1010:1c02  1bc9             SBB CX,CX
1010:1c04  81e16c00         AND CX,0x6c
1010:1c08  03d1             ADD DX,CX
1010:1c0a  2689442e         MOV word ptr ES:[SI + 0x2e],AX
1010:1c0e  26895430         MOV word ptr ES:[SI + 0x30],DX
1010:1c12  eb08             JMP 0x1010:1c1c
LAB_1010_1c14:
1010:1c14  33c0             XOR AX,AX
1010:1c16  5e               POP SI
1010:1c17  5f               POP DI
1010:1c18  c9               LEAVE
1010:1c19  ca0400           RETF 0x4
LAB_1010_1c1c:
1010:1c1c  b80100           MOV AX,0x1
1010:1c1f  5e               POP SI
1010:1c20  5f               POP DI
1010:1c21  c9               LEAVE
1010:1c22  ca0400           RETF 0x4

; ==== FUN_1010_1c26 ====
1010:1c26  55               PUSH BP
1010:1c27  8bec             MOV BP,SP
1010:1c29  56               PUSH SI
1010:1c2a  8b7606           MOV SI,word ptr [BP + 0x6]
1010:1c2d  8e4608           MOV ES,word ptr [BP + 0x8]
1010:1c30  26c49c4c01       LES BX,ES:[SI + 0x14c]
1010:1c35  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:1c3a  9a82601810       CALLF 0x1018:6082
1010:1c3f  a801             TEST AL,0x1
1010:1c41  7428             JZ 0x1010:1c6b
1010:1c43  6a00             PUSH 0x0
1010:1c45  8e4608           MOV ES,word ptr [BP + 0x8]
1010:1c48  26c49c4c01       LES BX,ES:[SI + 0x14c]
1010:1c4d  6626ff771c       PUSH dword ptr ES:[BX + 0x1c]
1010:1c52  9a9e911010       CALLF 0x1010:919e
1010:1c57  6a01             PUSH 0x1
1010:1c59  8e4608           MOV ES,word ptr [BP + 0x8]
1010:1c5c  26c49c4c01       LES BX,ES:[SI + 0x14c]
1010:1c61  6626ff771c       PUSH dword ptr ES:[BX + 0x1c]
1010:1c66  9a9e911010       CALLF 0x1010:919e
LAB_1010_1c6b:
1010:1c6b  c7069a050000     MOV word ptr [0x59a],0x0
1010:1c71  8e4608           MOV ES,word ptr [BP + 0x8]
1010:1c74  26c49c4c01       LES BX,ES:[SI + 0x14c]
1010:1c79  26c45f14         LES BX,ES:[BX + 0x14]
1010:1c7d  b80100           MOV AX,0x1
1010:1c80  26c78790010000   MOV word ptr ES:[BX + 0x190],0x0
1010:1c87  5e               POP SI
1010:1c88  c9               LEAVE
1010:1c89  ca0800           RETF 0x8

; ==== take_JumpToTake ====
1010:1c8c  c8060000         ENTER 0x6,0x0
1010:1c90  57               PUSH DI
1010:1c91  56               PUSH SI
1010:1c92  8b4606           MOV AX,word ptr [BP + 0x6]
1010:1c95  8b5608           MOV DX,word ptr [BP + 0x8]
1010:1c98  057200           ADD AX,0x72
1010:1c9b  8bd8             MOV BX,AX
1010:1c9d  8eda             MOV DS,DX
1010:1c9f  b91000           MOV CX,0x10
LAB_1010_1ca2:
1010:1ca2  66c70700000000   MOV dword ptr [BX],0x0
1010:1ca9  83c30e           ADD BX,0xe
1010:1cac  49               DEC CX
1010:1cad  75f3             JNZ 0x1010:1ca2
1010:1caf  16               PUSH SS
1010:1cb0  1f               POP DS
1010:1cb1  c45e06           LES BX,[BP + 0x6]
1010:1cb4  26c78780010000   MOV word ptr ES:[BX + 0x180],0x0
1010:1cbb  66268b472a       MOV EAX,dword ptr ES:[BX + 0x2a]
1010:1cc0  662689472e       MOV dword ptr ES:[BX + 0x2e],EAX
1010:1cc5  662bc0           SUB EAX,EAX
1010:1cc8  6626894732       MOV dword ptr ES:[BX + 0x32],EAX
1010:1ccd  26894736         MOV word ptr ES:[BX + 0x36],AX
1010:1cd1  662689472a       MOV dword ptr ES:[BX + 0x2a],EAX
1010:1cd6  c7069a050100     MOV word ptr [0x59a],0x1
1010:1cdc  8cc2             MOV DX,ES
1010:1cde  1e               PUSH DS
1010:1cdf  8d775e           LEA SI,[BX + 0x5e]
1010:1ce2  8eda             MOV DS,DX
1010:1ce4  c47e0a           LES DI,[BP + 0xa]
1010:1ce7  b9ffff           MOV CX,0xffff
1010:1cea  f2ae             SCASB.REPNE ES:DI
1010:1cec  f7d1             NOT CX
1010:1cee  2bf9             SUB DI,CX
1010:1cf0  87fe             XCHG SI,DI
1010:1cf2  52               PUSH DX
1010:1cf3  06               PUSH ES
1010:1cf4  1f               POP DS
1010:1cf5  07               POP ES
1010:1cf6  d1e9             SHR CX,0x1
1010:1cf8  f3a5             MOVSW.REP ES:DI,SI
1010:1cfa  13c9             ADC CX,CX
1010:1cfc  f3a4             MOVSB.REP ES:DI,SI
1010:1cfe  1f               POP DS
1010:1cff  66ff760a         PUSH dword ptr [BP + 0xa]
1010:1d03  8ec2             MOV ES,DX
1010:1d05  26c4b75001       LES SI,ES:[BX + 0x150]
1010:1d0a  6626ffb4ba03     PUSH dword ptr ES:[SI + 0x3ba]
1010:1d10  9ae0851010       CALLF 0x1010:85e0
1010:1d15  8846ff           MOV byte ptr [BP + -0x1],AL
1010:1d18  668b4606         MOV EAX,dword ptr [BP + 0x6]
1010:1d1c  055e00           ADD AX,0x5e
1010:1d1f  6650             PUSH EAX
1010:1d21  c45e06           LES BX,[BP + 0x6]
1010:1d24  6626ffb75001     PUSH dword ptr ES:[BX + 0x150]
1010:1d2a  9afe3a1010       CALLF 0x1010:3afe
1010:1d2f  8846fe           MOV byte ptr [BP + -0x2],AL
1010:1d32  3c06             CMP AL,0x6
1010:1d34  754c             JNZ 0x1010:1d82
1010:1d36  6a02             PUSH 0x2
1010:1d38  c45e06           LES BX,[BP + 0x6]
1010:1d3b  6626ffb75001     PUSH dword ptr ES:[BX + 0x150]
1010:1d41  9a50321010       CALLF 0x1010:3250
1010:1d46  c45e06           LES BX,[BP + 0x6]
1010:1d49  26c6475d00       MOV byte ptr ES:[BX + 0x5d],0x0
1010:1d4e  8d46fa           LEA AX,[BP + -0x6]
1010:1d51  16               PUSH SS
1010:1d52  50               PUSH AX
1010:1d53  6626ffb74c01     PUSH dword ptr ES:[BX + 0x14c]
1010:1d59  9a665e0810       CALLF 0x1008:5e66
1010:1d5e  66ff76fa         PUSH dword ptr [BP + -0x6]
1010:1d62  c45e06           LES BX,[BP + 0x6]
1010:1d65  6626ffb75401     PUSH dword ptr ES:[BX + 0x154]
1010:1d6b  9aba871010       CALLF 0x1010:87ba
1010:1d70  c45e06           LES BX,[BP + 0x6]
1010:1d73  26c747360100     MOV word ptr ES:[BX + 0x36],0x1
1010:1d79  26c6877e0100     MOV byte ptr ES:[BX + 0x17e],0x0
1010:1d7f  eb3f             JMP 0x1010:1dc0
LAB_1010_1d82:
1010:1d82  807efe00         CMP byte ptr [BP + -0x2],0x0
1010:1d86  7438             JZ 0x1010:1dc0
1010:1d88  807eff05         CMP byte ptr [BP + -0x1],0x5
1010:1d8c  750a             JNZ 0x1010:1d98
1010:1d8e  c45e06           LES BX,[BP + 0x6]
1010:1d91  26c78780010100   MOV word ptr ES:[BX + 0x180],0x1
LAB_1010_1d98:
1010:1d98  c45e06           LES BX,[BP + 0x6]
1010:1d9b  26c6475d01       MOV byte ptr ES:[BX + 0x5d],0x1
1010:1da0  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:1da5  6626ff7714       PUSH dword ptr ES:[BX + 0x14]
1010:1daa  26c45f14         LES BX,ES:[BX + 0x14]
1010:1dae  26c41f           LES BX,ES:[BX]
1010:1db1  26ff9fa400       CALLF [BX + 0xa4]
1010:1db6  b80100           MOV AX,0x1
1010:1db9  5e               POP SI
1010:1dba  5f               POP DI
1010:1dbb  c9               LEAVE
1010:1dbc  ca0800           RETF 0x8
LAB_1010_1dc0:
1010:1dc0  33c0             XOR AX,AX
1010:1dc2  5e               POP SI
1010:1dc3  5f               POP DI
1010:1dc4  c9               LEAVE
1010:1dc5  ca0800           RETF 0x8

; ==== FUN_1010_1dc8 ====
1010:1dc8  c8060100         ENTER 0x106,0x0
1010:1dcc  57               PUSH DI
1010:1dcd  56               PUSH SI
1010:1dce  8e5e10           MOV DS,word ptr [BP + 0x10]
1010:1dd1  33db             XOR BX,BX
1010:1dd3  895efe           MOV word ptr [BP + -0x2],BX
1010:1dd6  eb13             JMP 0x1010:1deb
LAB_1010_1dd8:
1010:1dd8  8b4612           MOV AX,word ptr [BP + 0x12]
1010:1ddb  3946fe           CMP word ptr [BP + -0x2],AX
1010:1dde  7d24             JGE 0x1010:1e04
1010:1de0  8bf2             MOV SI,DX
1010:1de2  80380a           CMP byte ptr [BX + SI],0xa
1010:1de5  7503             JNZ 0x1010:1dea
1010:1de7  ff46fe           INC word ptr [BP + -0x2]
LAB_1010_1dea:
1010:1dea  43               INC BX
LAB_1010_1deb:
1010:1deb  8b460e           MOV AX,word ptr [BP + 0xe]
1010:1dee  8bd0             MOV DX,AX
1010:1df0  8bf8             MOV DI,AX
1010:1df2  8cd8             MOV AX,DS
1010:1df4  8ec0             MOV ES,AX
1010:1df6  b9ffff           MOV CX,0xffff
1010:1df9  33c0             XOR AX,AX
1010:1dfb  f2ae             SCASB.REPNE ES:DI
1010:1dfd  f7d1             NOT CX
1010:1dff  49               DEC CX
1010:1e00  3bcb             CMP CX,BX
1010:1e02  7fd4             JG 0x1010:1dd8
LAB_1010_1e04:
1010:1e04  8bc2             MOV AX,DX
1010:1e06  8bf8             MOV DI,AX
1010:1e08  b9ffff           MOV CX,0xffff
1010:1e0b  33c0             XOR AX,AX
1010:1e0d  f2ae             SCASB.REPNE ES:DI
1010:1e0f  f7d1             NOT CX
1010:1e11  49               DEC CX
1010:1e12  3bcb             CMP CX,BX
1010:1e14  0f848c00         JZ 0x1010:1ea4
1010:1e18  895efa           MOV word ptr [BP + -0x6],BX
1010:1e1b  8bda             MOV BX,DX
1010:1e1d  8b76fa           MOV SI,word ptr [BP + -0x6]
1010:1e20  80380d           CMP byte ptr [BX + SI],0xd
1010:1e23  7503             JNZ 0x1010:1e28
1010:1e25  ff46fa           INC word ptr [BP + -0x6]
LAB_1010_1e28:
1010:1e28  035efa           ADD BX,word ptr [BP + -0x6]
1010:1e2b  8cda             MOV DX,DS
1010:1e2d  1e               PUSH DS
1010:1e2e  8bfb             MOV DI,BX
1010:1e30  8db6fafe         LEA SI,[BP + 0xfefa]
1010:1e34  8cd1             MOV CX,SS
1010:1e36  8ed9             MOV DS,CX
1010:1e38  b9ffff           MOV CX,0xffff
1010:1e3b  f2ae             SCASB.REPNE ES:DI
1010:1e3d  f7d1             NOT CX
1010:1e3f  2bf9             SUB DI,CX
1010:1e41  87fe             XCHG SI,DI
1010:1e43  1e               PUSH DS
1010:1e44  52               PUSH DX
1010:1e45  1f               POP DS
1010:1e46  07               POP ES
1010:1e47  d1e9             SHR CX,0x1
1010:1e49  f3a5             MOVSW.REP ES:DI,SI
1010:1e4b  13c9             ADC CX,CX
1010:1e4d  f3a4             MOVSB.REP ES:DI,SI
1010:1e4f  1f               POP DS
1010:1e50  8d86fafe         LEA AX,[BP + 0xfefa]
1010:1e54  8946fc           MOV word ptr [BP + -0x4],AX
1010:1e57  8c56fe           MOV word ptr [BP + -0x2],SS
1010:1e5a  8bd8             MOV BX,AX
1010:1e5c  36803f00         CMP byte ptr SS:[BX],0x0
1010:1e60  7419             JZ 0x1010:1e7b
1010:1e62  8e5efe           MOV DS,word ptr [BP + -0x2]
LAB_1010_1e65:
1010:1e65  803f0a           CMP byte ptr [BX],0xa
1010:1e68  740e             JZ 0x1010:1e78
1010:1e6a  803f0d           CMP byte ptr [BX],0xd
1010:1e6d  7409             JZ 0x1010:1e78
1010:1e6f  43               INC BX
1010:1e70  803f00           CMP byte ptr [BX],0x0
1010:1e73  75f0             JNZ 0x1010:1e65
1010:1e75  eb04             JMP 0x1010:1e7b
LAB_1010_1e78:
1010:1e78  c60700           MOV byte ptr [BX],0x0
LAB_1010_1e7b:
1010:1e7b  8dbefafe         LEA DI,[BP + 0xfefa]
1010:1e7f  8cd1             MOV CX,SS
1010:1e81  8ec1             MOV ES,CX
1010:1e83  1e               PUSH DS
1010:1e84  c5760a           LDS SI,[BP + 0xa]
1010:1e87  b9ffff           MOV CX,0xffff
1010:1e8a  33c0             XOR AX,AX
1010:1e8c  f2ae             SCASB.REPNE ES:DI
1010:1e8e  f7d1             NOT CX
1010:1e90  2bf9             SUB DI,CX
1010:1e92  87fe             XCHG SI,DI
1010:1e94  1e               PUSH DS
1010:1e95  06               PUSH ES
1010:1e96  1f               POP DS
1010:1e97  07               POP ES
1010:1e98  d1e9             SHR CX,0x1
1010:1e9a  f3a5             MOVSW.REP ES:DI,SI
1010:1e9c  13c9             ADC CX,CX
1010:1e9e  f3a4             MOVSB.REP ES:DI,SI
1010:1ea0  1f               POP DS
1010:1ea1  b80100           MOV AX,0x1
LAB_1010_1ea4:
1010:1ea4  16               PUSH SS
1010:1ea5  1f               POP DS
1010:1ea6  5e               POP SI
1010:1ea7  5f               POP DI
1010:1ea8  c9               LEAVE
1010:1ea9  ca0e00           RETF 0xe

; ==== FUN_1010_1eac ====
1010:1eac  c8640100         ENTER 0x164,0x0
1010:1eb0  57               PUSH DI
1010:1eb1  56               PUSH SI
1010:1eb2  8b7e06           MOV DI,word ptr [BP + 0x6]
1010:1eb5  c746f20000       MOV word ptr [BP + -0xe],0x0
1010:1eba  8d4572           LEA AX,[DI + 0x72]
1010:1ebd  8b4e08           MOV CX,word ptr [BP + 0x8]
1010:1ec0  8bd8             MOV BX,AX
1010:1ec2  8ed9             MOV DS,CX
1010:1ec4  b91000           MOV CX,0x10
LAB_1010_1ec7:
1010:1ec7  66c70700000000   MOV dword ptr [BX],0x0
1010:1ece  83c30e           ADD BX,0xe
1010:1ed1  49               DEC CX
1010:1ed2  75f3             JNZ 0x1010:1ec7
1010:1ed4  16               PUSH SS
1010:1ed5  1f               POP DS
1010:1ed6  c746f40000       MOV word ptr [BP + -0xc],0x0
1010:1edb  b8ac39           MOV AX,0x39ac
1010:1ede  b90810           MOV CX,0x1008
1010:1ee1  8986a4fe         MOV word ptr [BP + 0xfea4],AX
1010:1ee5  898ea6fe         MOV word ptr [BP + 0xfea6],CX
1010:1ee9  e99304           JMP 0x1010:237f
LAB_1010_1eec:
1010:1eec  8d46a8           LEA AX,[BP + -0x58]
1010:1eef  16               PUSH SS
1010:1ef0  50               PUSH AX
1010:1ef1  c45e06           LES BX,[BP + 0x6]
1010:1ef4  26c49f5001       LES BX,ES:[BX + 0x150]
1010:1ef9  6626ffb7ba03     PUSH dword ptr ES:[BX + 0x3ba]
1010:1eff  9ae0851010       CALLF 0x1010:85e0
1010:1f04  8846ff           MOV byte ptr [BP + -0x1],AL
1010:1f07  8d46ee           LEA AX,[BP + -0x12]
1010:1f0a  16               PUSH SS
1010:1f0b  50               PUSH AX
1010:1f0c  c45e06           LES BX,[BP + 0x6]
1010:1f0f  6626ffb74c01     PUSH dword ptr ES:[BX + 0x14c]
1010:1f15  9a665e0810       CALLF 0x1008:5e66
1010:1f1a  66ff76ee         PUSH dword ptr [BP + -0x12]
1010:1f1e  c45e06           LES BX,[BP + 0x6]
1010:1f21  6626ffb75401     PUSH dword ptr ES:[BX + 0x154]
1010:1f27  9ae8871010       CALLF 0x1010:87e8
1010:1f2c  8946f6           MOV word ptr [BP + -0xa],AX
1010:1f2f  8956f8           MOV word ptr [BP + -0x8],DX
1010:1f32  8a46ff           MOV AL,byte ptr [BP + -0x1]
1010:1f35  2ae4             SUB AH,AH
1010:1f37  3d0700           CMP AX,0x7
1010:1f3a  0f84ee03         JZ 0x1010:232c
1010:1f3e  770a             JA 0x1010:1f4a
1010:1f40  0ac0             OR AL,AL
1010:1f42  7430             JZ 0x1010:1f74
1010:1f44  fec8             DEC AL
1010:1f46  0f84ba01         JZ 0x1010:2104
LAB_1010_1f4a:
1010:1f4a  833e740200       CMP word ptr [0x274],0x0
1010:1f4f  7416             JZ 0x1010:1f67
1010:1f51  6a00             PUSH 0x0
1010:1f53  681010           PUSH 0x1010
1010:1f56  68e22c           PUSH 0x2ce2
1010:1f59  681010           PUSH 0x1010
1010:1f5c  68b82c           PUSH 0x2cb8
1010:1f5f  681020           PUSH 0x2010
1010:1f62  9aec00f012       CALLF 0x12f0:00ec
LAB_1010_1f67:
1010:1f67  c45e06           LES BX,[BP + 0x6]
1010:1f6a  26c747360100     MOV word ptr ES:[BX + 0x36],0x1
1010:1f70  e92a04           JMP 0x1010:239d
LAB_1010_1f74:
1010:1f74  6a5c             PUSH 0x5c
1010:1f76  8d46a8           LEA AX,[BP + -0x58]
1010:1f79  16               PUSH SS
1010:1f7a  50               PUSH AX
1010:1f7b  9afe120010       CALLF 0x1000:12fe
1010:1f80  83c406           ADD SP,0x6
1010:1f83  8bf0             MOV SI,AX
1010:1f85  8956fe           MOV word ptr [BP + -0x2],DX
1010:1f88  0bd0             OR DX,AX
1010:1f8a  7406             JZ 0x1010:1f92
1010:1f8c  b80100           MOV AX,0x1
1010:1f8f  eb03             JMP 0x1010:1f94
LAB_1010_1f92:
1010:1f92  33c0             XOR AX,AX
LAB_1010_1f94:
1010:1f94  8946fa           MOV word ptr [BP + -0x6],AX
1010:1f97  0bc0             OR AX,AX
1010:1f99  7407             JZ 0x1010:1fa2
1010:1f9b  46               INC SI
1010:1f9c  8976fc           MOV word ptr [BP + -0x4],SI
1010:1f9f  eb0a             JMP 0x1010:1fab
LAB_1010_1fa2:
1010:1fa2  8d46a8           LEA AX,[BP + -0x58]
1010:1fa5  8946fc           MOV word ptr [BP + -0x4],AX
1010:1fa8  8c56fe           MOV word ptr [BP + -0x2],SS
LAB_1010_1fab:
1010:1fab  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:1fae  8b4e08           MOV CX,word ptr [BP + 0x8]
1010:1fb1  81c35e01         ADD BX,0x15e
1010:1fb5  1e               PUSH DS
1010:1fb6  8bf3             MOV SI,BX
1010:1fb8  8ed9             MOV DS,CX
1010:1fba  c47efc           LES DI,[BP + -0x4]
1010:1fbd  b9ffff           MOV CX,0xffff
1010:1fc0  33c0             XOR AX,AX
1010:1fc2  f2ae             SCASB.REPNE ES:DI
1010:1fc4  f7d1             NOT CX
1010:1fc6  2bf9             SUB DI,CX
1010:1fc8  87fe             XCHG SI,DI
1010:1fca  1e               PUSH DS
1010:1fcb  06               PUSH ES
1010:1fcc  1f               POP DS
1010:1fcd  07               POP ES
1010:1fce  d1e9             SHR CX,0x1
1010:1fd0  f3a5             MOVSW.REP ES:DI,SI
1010:1fd2  13c9             ADC CX,CX
1010:1fd4  f3a4             MOVSB.REP ES:DI,SI
1010:1fd6  1f               POP DS
1010:1fd7  3946fa           CMP word ptr [BP + -0x6],AX
1010:1fda  740e             JZ 0x1010:1fea
1010:1fdc  c45efc           LES BX,[BP + -0x4]
1010:1fdf  268847ff         MOV byte ptr ES:[BX + -0x1],AL
1010:1fe3  8d46a8           LEA AX,[BP + -0x58]
1010:1fe6  16               PUSH SS
1010:1fe7  50               PUSH AX
1010:1fe8  eb06             JMP 0x1010:1ff0
LAB_1010_1fea:
1010:1fea  680810           PUSH 0x1008
1010:1fed  680436           PUSH 0x3604
LAB_1010_1ff0:
1010:1ff0  c45e06           LES BX,[BP + 0x6]
1010:1ff3  6626ffb75001     PUSH dword ptr ES:[BX + 0x150]
1010:1ff9  9a04311010       CALLF 0x1010:3104
1010:1ffe  8d86a8fe         LEA AX,[BP + 0xfea8]
1010:2002  16               PUSH SS
1010:2003  50               PUSH AX
1010:2004  8b4606           MOV AX,word ptr [BP + 0x6]
1010:2007  8b5608           MOV DX,word ptr [BP + 0x8]
1010:200a  055e01           ADD AX,0x15e
1010:200d  52               PUSH DX
1010:200e  50               PUSH AX
1010:200f  c45e06           LES BX,[BP + 0x6]
1010:2012  26c49f5001       LES BX,ES:[BX + 0x150]
1010:2017  6626ffb7ba03     PUSH dword ptr ES:[BX + 0x3ba]
1010:201d  8bf0             MOV SI,AX
1010:201f  8bfa             MOV DI,DX
1010:2021  9a1a821010       CALLF 0x1010:821a
1010:2026  bbac39           MOV BX,0x39ac
1010:2029  b80810           MOV AX,0x1008
1010:202c  899ea0fe         MOV word ptr [BP + 0xfea0],BX
1010:2030  8986a2fe         MOV word ptr [BP + 0xfea2],AX
1010:2034  57               PUSH DI
1010:2035  56               PUSH SI
1010:2036  8db6a8fe         LEA SI,[BP + 0xfea8]
1010:203a  1e               PUSH DS
1010:203b  c4bea0fe         LES DI,[BP + 0xfea0]
1010:203f  b9ffff           MOV CX,0xffff
1010:2042  33c0             XOR AX,AX
1010:2044  f2ae             SCASB.REPNE ES:DI
1010:2046  f7d1             NOT CX
1010:2048  2bf9             SUB DI,CX
1010:204a  8bd9             MOV BX,CX
1010:204c  87fe             XCHG SI,DI
1010:204e  1e               PUSH DS
1010:204f  06               PUSH ES
1010:2050  1f               POP DS
1010:2051  07               POP ES
1010:2052  b9ffff           MOV CX,0xffff
1010:2055  f2ae             SCASB.REPNE ES:DI
1010:2057  4f               DEC DI
1010:2058  8bcb             MOV CX,BX
1010:205a  d1e9             SHR CX,0x1
1010:205c  f3a5             MOVSW.REP ES:DI,SI
1010:205e  13c9             ADC CX,CX
1010:2060  f3a4             MOVSB.REP ES:DI,SI
1010:2062  1f               POP DS
1010:2063  5e               POP SI
1010:2064  5f               POP DI
1010:2065  8bcf             MOV CX,DI
1010:2067  8bfe             MOV DI,SI
1010:2069  8db6a8fe         LEA SI,[BP + 0xfea8]
1010:206d  8ec1             MOV ES,CX
1010:206f  1e               PUSH DS
1010:2070  b9ffff           MOV CX,0xffff
1010:2073  f2ae             SCASB.REPNE ES:DI
1010:2075  f7d1             NOT CX
1010:2077  2bf9             SUB DI,CX
1010:2079  8bd9             MOV BX,CX
1010:207b  87fe             XCHG SI,DI
1010:207d  1e               PUSH DS
1010:207e  06               PUSH ES
1010:207f  1f               POP DS
1010:2080  07               POP ES
1010:2081  b9ffff           MOV CX,0xffff
1010:2084  f2ae             SCASB.REPNE ES:DI
1010:2086  4f               DEC DI
1010:2087  8bcb             MOV CX,BX
1010:2089  d1e9             SHR CX,0x1
1010:208b  f3a5             MOVSW.REP ES:DI,SI
1010:208d  13c9             ADC CX,CX
1010:208f  f3a4             MOVSB.REP ES:DI,SI
1010:2091  1f               POP DS
1010:2092  8d46d0           LEA AX,[BP + -0x30]
1010:2095  16               PUSH SS
1010:2096  50               PUSH AX
1010:2097  8d86a8fe         LEA AX,[BP + 0xfea8]
1010:209b  16               PUSH SS
1010:209c  50               PUSH AX
1010:209d  9a520e0010       CALLF 0x1000:0e52
1010:20a2  83c408           ADD SP,0x8
1010:20a5  0bc0             OR AX,AX
1010:20a7  0f85d402         JNZ 0x1010:237f
1010:20ab  c45e06           LES BX,[BP + 0x6]
1010:20ae  26c7875c010100   MOV word ptr ES:[BX + 0x15c],0x1
1010:20b5  26c7876c010800   MOV word ptr ES:[BX + 0x16c],0x8
1010:20bc  2689876e01       MOV word ptr ES:[BX + 0x16e],AX
1010:20c1  8d875e01         LEA AX,[BX + 0x15e]
1010:20c5  06               PUSH ES
1010:20c6  50               PUSH AX
1010:20c7  66ff76f6         PUSH dword ptr [BP + -0xa]
1010:20cb  6626ffb75001     PUSH dword ptr ES:[BX + 0x150]
1010:20d1  9a5e491010       CALLF 0x1010:495e
1010:20d6  c45e06           LES BX,[BP + 0x6]
1010:20d9  26c747360000     MOV word ptr ES:[BX + 0x36],0x0
1010:20df  26808f7e0102     OR byte ptr ES:[BX + 0x17e],0x2
1010:20e5  6a04             PUSH 0x4
LAB_1010_20e7:
1010:20e7  6a01             PUSH 0x1
1010:20e9  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:20ee  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:20f3  9a52601810       CALLF 0x1018:6052
1010:20f8  b80100           MOV AX,0x1
1010:20fb  a39a05           MOV [0x59a],AX
1010:20fe  8946f2           MOV word ptr [BP + -0xe],AX
1010:2101  e97b02           JMP 0x1010:237f
LAB_1010_2104:
1010:2104  6a5c             PUSH 0x5c
1010:2106  8d46a8           LEA AX,[BP + -0x58]
1010:2109  16               PUSH SS
1010:210a  50               PUSH AX
1010:210b  9afe120010       CALLF 0x1000:12fe
1010:2110  83c406           ADD SP,0x6
1010:2113  8bf0             MOV SI,AX
1010:2115  8956fe           MOV word ptr [BP + -0x2],DX
1010:2118  0bd0             OR DX,AX
1010:211a  7406             JZ 0x1010:2122
1010:211c  b80100           MOV AX,0x1
1010:211f  eb03             JMP 0x1010:2124
LAB_1010_2122:
1010:2122  33c0             XOR AX,AX
LAB_1010_2124:
1010:2124  8946fa           MOV word ptr [BP + -0x6],AX
1010:2127  0bc0             OR AX,AX
1010:2129  7407             JZ 0x1010:2132
1010:212b  46               INC SI
1010:212c  8976fc           MOV word ptr [BP + -0x4],SI
1010:212f  eb0a             JMP 0x1010:213b
LAB_1010_2132:
1010:2132  8d46a8           LEA AX,[BP + -0x58]
1010:2135  8946fc           MOV word ptr [BP + -0x4],AX
1010:2138  8c56fe           MOV word ptr [BP + -0x2],SS
LAB_1010_213b:
1010:213b  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:213e  8b4e08           MOV CX,word ptr [BP + 0x8]
1010:2141  81c37001         ADD BX,0x170
1010:2145  1e               PUSH DS
1010:2146  8bf3             MOV SI,BX
1010:2148  8ed9             MOV DS,CX
1010:214a  c47efc           LES DI,[BP + -0x4]
1010:214d  b9ffff           MOV CX,0xffff
1010:2150  33c0             XOR AX,AX
1010:2152  f2ae             SCASB.REPNE ES:DI
1010:2154  f7d1             NOT CX
1010:2156  2bf9             SUB DI,CX
1010:2158  87fe             XCHG SI,DI
1010:215a  1e               PUSH DS
1010:215b  06               PUSH ES
1010:215c  1f               POP DS
1010:215d  07               POP ES
1010:215e  d1e9             SHR CX,0x1
1010:2160  f3a5             MOVSW.REP ES:DI,SI
1010:2162  13c9             ADC CX,CX
1010:2164  f3a4             MOVSB.REP ES:DI,SI
1010:2166  1f               POP DS
1010:2167  3946fa           CMP word ptr [BP + -0x6],AX
1010:216a  740e             JZ 0x1010:217a
1010:216c  c45efc           LES BX,[BP + -0x4]
1010:216f  268847ff         MOV byte ptr ES:[BX + -0x1],AL
1010:2173  8d46a8           LEA AX,[BP + -0x58]
1010:2176  16               PUSH SS
1010:2177  50               PUSH AX
1010:2178  eb06             JMP 0x1010:2180
LAB_1010_217a:
1010:217a  680810           PUSH 0x1008
1010:217d  680436           PUSH 0x3604
LAB_1010_2180:
1010:2180  c45e06           LES BX,[BP + 0x6]
1010:2183  6626ffb75001     PUSH dword ptr ES:[BX + 0x150]
1010:2189  9aa4311010       CALLF 0x1010:31a4
1010:218e  8d86a8fe         LEA AX,[BP + 0xfea8]
1010:2192  16               PUSH SS
1010:2193  50               PUSH AX
1010:2194  8b4606           MOV AX,word ptr [BP + 0x6]
1010:2197  8b5608           MOV DX,word ptr [BP + 0x8]
1010:219a  057001           ADD AX,0x170
1010:219d  52               PUSH DX
1010:219e  50               PUSH AX
1010:219f  c45e06           LES BX,[BP + 0x6]
1010:21a2  26c49f5001       LES BX,ES:[BX + 0x150]
1010:21a7  6626ffb7ba03     PUSH dword ptr ES:[BX + 0x3ba]
1010:21ad  8bf0             MOV SI,AX
1010:21af  8bfa             MOV DI,DX
1010:21b1  9a1a821010       CALLF 0x1010:821a
1010:21b6  57               PUSH DI
1010:21b7  56               PUSH SI
1010:21b8  8db6a8fe         LEA SI,[BP + 0xfea8]
1010:21bc  1e               PUSH DS
1010:21bd  c4bea4fe         LES DI,[BP + 0xfea4]
1010:21c1  b9ffff           MOV CX,0xffff
1010:21c4  33c0             XOR AX,AX
1010:21c6  f2ae             SCASB.REPNE ES:DI
1010:21c8  f7d1             NOT CX
1010:21ca  2bf9             SUB DI,CX
1010:21cc  8bd9             MOV BX,CX
1010:21ce  87fe             XCHG SI,DI
1010:21d0  1e               PUSH DS
1010:21d1  06               PUSH ES
1010:21d2  1f               POP DS
1010:21d3  07               POP ES
1010:21d4  b9ffff           MOV CX,0xffff
1010:21d7  f2ae             SCASB.REPNE ES:DI
1010:21d9  4f               DEC DI
1010:21da  8bcb             MOV CX,BX
1010:21dc  d1e9             SHR CX,0x1
1010:21de  f3a5             MOVSW.REP ES:DI,SI
1010:21e0  13c9             ADC CX,CX
1010:21e2  f3a4             MOVSB.REP ES:DI,SI
1010:21e4  1f               POP DS
1010:21e5  5e               POP SI
1010:21e6  5f               POP DI
1010:21e7  8bcf             MOV CX,DI
1010:21e9  8bfe             MOV DI,SI
1010:21eb  8db6a8fe         LEA SI,[BP + 0xfea8]
1010:21ef  8ec1             MOV ES,CX
1010:21f1  1e               PUSH DS
1010:21f2  b9ffff           MOV CX,0xffff
1010:21f5  f2ae             SCASB.REPNE ES:DI
1010:21f7  f7d1             NOT CX
1010:21f9  2bf9             SUB DI,CX
1010:21fb  8bd9             MOV BX,CX
1010:21fd  87fe             XCHG SI,DI
1010:21ff  1e               PUSH DS
1010:2200  06               PUSH ES
1010:2201  1f               POP DS
1010:2202  07               POP ES
1010:2203  b9ffff           MOV CX,0xffff
1010:2206  f2ae             SCASB.REPNE ES:DI
1010:2208  4f               DEC DI
1010:2209  8bcb             MOV CX,BX
1010:220b  d1e9             SHR CX,0x1
1010:220d  f3a5             MOVSW.REP ES:DI,SI
1010:220f  13c9             ADC CX,CX
1010:2211  f3a4             MOVSB.REP ES:DI,SI
1010:2213  1f               POP DS
1010:2214  8d46d0           LEA AX,[BP + -0x30]
1010:2217  16               PUSH SS
1010:2218  50               PUSH AX
1010:2219  8d86a8fe         LEA AX,[BP + 0xfea8]
1010:221d  16               PUSH SS
1010:221e  50               PUSH AX
1010:221f  9a520e0010       CALLF 0x1000:0e52
1010:2224  83c408           ADD SP,0x8
1010:2227  8946fe           MOV word ptr [BP + -0x2],AX
1010:222a  0bc0             OR AX,AX
1010:222c  0f84c700         JZ 0x1010:22f7
1010:2230  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:2233  8b4e08           MOV CX,word ptr [BP + 0x8]
1010:2236  81c37001         ADD BX,0x170
1010:223a  bed62c           MOV SI,0x2cd6
1010:223d  b81010           MOV AX,0x1010
1010:2240  899e9cfe         MOV word ptr [BP + 0xfe9c],BX
1010:2244  898e9efe         MOV word ptr [BP + 0xfe9e],CX
1010:2248  1e               PUSH DS
1010:2249  51               PUSH CX
1010:224a  8bfe             MOV DI,SI
1010:224c  8bf3             MOV SI,BX
1010:224e  8ec0             MOV ES,AX
1010:2250  1f               POP DS
1010:2251  b9ffff           MOV CX,0xffff
1010:2254  33c0             XOR AX,AX
1010:2256  f2ae             SCASB.REPNE ES:DI
1010:2258  f7d1             NOT CX
1010:225a  2bf9             SUB DI,CX
1010:225c  87fe             XCHG SI,DI
1010:225e  1e               PUSH DS
1010:225f  06               PUSH ES
1010:2260  1f               POP DS
1010:2261  07               POP ES
1010:2262  d1e9             SHR CX,0x1
1010:2264  f3a5             MOVSW.REP ES:DI,SI
1010:2266  13c9             ADC CX,CX
1010:2268  f3a4             MOVSB.REP ES:DI,SI
1010:226a  1f               POP DS
1010:226b  8d86a8fe         LEA AX,[BP + 0xfea8]
1010:226f  16               PUSH SS
1010:2270  50               PUSH AX
1010:2271  66ffb69cfe       PUSH dword ptr [BP + 0xfe9c]
1010:2276  c45e06           LES BX,[BP + 0x6]
1010:2279  26c49f5001       LES BX,ES:[BX + 0x150]
1010:227e  6626ffb7ba03     PUSH dword ptr ES:[BX + 0x3ba]
1010:2284  9a1a821010       CALLF 0x1010:821a
1010:2289  8db6a8fe         LEA SI,[BP + 0xfea8]
1010:228d  1e               PUSH DS
1010:228e  c4bea4fe         LES DI,[BP + 0xfea4]
1010:2292  b9ffff           MOV CX,0xffff
1010:2295  33c0             XOR AX,AX
1010:2297  f2ae             SCASB.REPNE ES:DI
1010:2299  f7d1             NOT CX
1010:229b  2bf9             SUB DI,CX
1010:229d  8bd9             MOV BX,CX
1010:229f  87fe             XCHG SI,DI
1010:22a1  1e               PUSH DS
1010:22a2  06               PUSH ES
1010:22a3  1f               POP DS
1010:22a4  07               POP ES
1010:22a5  b9ffff           MOV CX,0xffff
1010:22a8  f2ae             SCASB.REPNE ES:DI
1010:22aa  4f               DEC DI
1010:22ab  8bcb             MOV CX,BX
1010:22ad  d1e9             SHR CX,0x1
1010:22af  f3a5             MOVSW.REP ES:DI,SI
1010:22b1  13c9             ADC CX,CX
1010:22b3  f3a4             MOVSB.REP ES:DI,SI
1010:22b5  1f               POP DS
1010:22b6  8db6a8fe         LEA SI,[BP + 0xfea8]
1010:22ba  1e               PUSH DS
1010:22bb  c4be9cfe         LES DI,[BP + 0xfe9c]
1010:22bf  b9ffff           MOV CX,0xffff
1010:22c2  f2ae             SCASB.REPNE ES:DI
1010:22c4  f7d1             NOT CX
1010:22c6  2bf9             SUB DI,CX
1010:22c8  8bd9             MOV BX,CX
1010:22ca  87fe             XCHG SI,DI
1010:22cc  1e               PUSH DS
1010:22cd  06               PUSH ES
1010:22ce  1f               POP DS
1010:22cf  07               POP ES
1010:22d0  b9ffff           MOV CX,0xffff
1010:22d3  f2ae             SCASB.REPNE ES:DI
1010:22d5  4f               DEC DI
1010:22d6  8bcb             MOV CX,BX
1010:22d8  d1e9             SHR CX,0x1
1010:22da  f3a5             MOVSW.REP ES:DI,SI
1010:22dc  13c9             ADC CX,CX
1010:22de  f3a4             MOVSB.REP ES:DI,SI
1010:22e0  1f               POP DS
1010:22e1  8d46d0           LEA AX,[BP + -0x30]
1010:22e4  16               PUSH SS
1010:22e5  50               PUSH AX
1010:22e6  8d86a8fe         LEA AX,[BP + 0xfea8]
1010:22ea  16               PUSH SS
1010:22eb  50               PUSH AX
1010:22ec  9a520e0010       CALLF 0x1000:0e52
1010:22f1  83c408           ADD SP,0x8
1010:22f4  8946fe           MOV word ptr [BP + -0x2],AX
LAB_1010_22f7:
1010:22f7  0bc0             OR AX,AX
1010:22f9  0f858200         JNZ 0x1010:237f
1010:22fd  668b4606         MOV EAX,dword ptr [BP + 0x6]
1010:2301  057001           ADD AX,0x170
1010:2304  6650             PUSH EAX
1010:2306  66ff76f6         PUSH dword ptr [BP + -0xa]
1010:230a  c45e06           LES BX,[BP + 0x6]
1010:230d  6626ffb75001     PUSH dword ptr ES:[BX + 0x150]
1010:2313  9a5e491010       CALLF 0x1010:495e
1010:2318  c45e06           LES BX,[BP + 0x6]
1010:231b  26c747360000     MOV word ptr ES:[BX + 0x36],0x0
1010:2321  26808f7e0101     OR byte ptr ES:[BX + 0x17e],0x1
1010:2327  6a08             PUSH 0x8
1010:2329  e9bbfd           JMP 0x1010:20e7
LAB_1010_232c:
1010:232c  8d8ea8fe         LEA CX,[BP + 0xfea8]
1010:2330  16               PUSH SS
1010:2331  51               PUSH CX
1010:2332  8d56a8           LEA DX,[BP + -0x58]
1010:2335  16               PUSH SS
1010:2336  52               PUSH DX
1010:2337  c45e06           LES BX,[BP + 0x6]
1010:233a  6626ffb75001     PUSH dword ptr ES:[BX + 0x150]
1010:2340  9a52311010       CALLF 0x1010:3152
1010:2345  6a02             PUSH 0x2
1010:2347  8d86a8fe         LEA AX,[BP + 0xfea8]
1010:234b  16               PUSH SS
1010:234c  50               PUSH AX
1010:234d  c45e06           LES BX,[BP + 0x6]
1010:2350  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:2355  6626ff7714       PUSH dword ptr ES:[BX + 0x14]
1010:235a  26c45f14         LES BX,ES:[BX + 0x14]
1010:235e  26c41f           LES BX,ES:[BX]
1010:2361  26ff5f20         CALLF [BX + 0x20]
1010:2365  6a06             PUSH 0x6
1010:2367  c45e06           LES BX,[BP + 0x6]
1010:236a  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:236f  6626ff7714       PUSH dword ptr ES:[BX + 0x14]
1010:2374  26c45f14         LES BX,ES:[BX + 0x14]
1010:2378  26c41f           LES BX,ES:[BX]
1010:237b  26ff5f24         CALLF [BX + 0x24]
LAB_1010_237f:
1010:237f  ff76f4           PUSH word ptr [BP + -0xc]
1010:2382  ff46f4           INC word ptr [BP + -0xc]
1010:2385  66ff760a         PUSH dword ptr [BP + 0xa]
1010:2389  8d46a8           LEA AX,[BP + -0x58]
1010:238c  16               PUSH SS
1010:238d  50               PUSH AX
1010:238e  66ff7606         PUSH dword ptr [BP + 0x6]
1010:2392  9ac81d1010       CALLF 0x1010:1dc8
1010:2397  0bc0             OR AX,AX
1010:2399  0f854ffb         JNZ 0x1010:1eec
LAB_1010_239d:
1010:239d  8b46f2           MOV AX,word ptr [BP + -0xe]
1010:23a0  5e               POP SI
1010:23a1  5f               POP DI
1010:23a2  c9               LEAVE
1010:23a3  ca0800           RETF 0x8

; ==== dat_GetByte5d ====
1010:23a6  55               PUSH BP
1010:23a7  8bec             MOV BP,SP
1010:23a9  c45e06           LES BX,[BP + 0x6]
1010:23ac  268a475d         MOV AL,byte ptr ES:[BX + 0x5d]
1010:23b0  c9               LEAVE
1010:23b1  ca0400           RETF 0x4

; ==== app_RestartGame ====
1010:23b4  c8040000         ENTER 0x4,0x0
1010:23b8  56               PUSH SI
1010:23b9  8b7606           MOV SI,word ptr [BP + 0x6]
1010:23bc  8a460a           MOV AL,byte ptr [BP + 0xa]
1010:23bf  8e4608           MOV ES,word ptr [BP + 0x8]
1010:23c2  2688445c         MOV byte ptr ES:[SI + 0x5c],AL
1010:23c6  0ac0             OR AL,AL
1010:23c8  7552             JNZ 0x1010:241c
1010:23ca  8d46fc           LEA AX,[BP + -0x4]
1010:23cd  16               PUSH SS
1010:23ce  50               PUSH AX
1010:23cf  8e4608           MOV ES,word ptr [BP + 0x8]
1010:23d2  6626ffb44c01     PUSH dword ptr ES:[SI + 0x14c]
1010:23d8  9a665e0810       CALLF 0x1008:5e66
1010:23dd  8e4608           MOV ES,word ptr [BP + 0x8]
1010:23e0  26c49c4c01       LES BX,ES:[SI + 0x14c]
1010:23e5  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1010:23ea  9a86450810       CALLF 0x1008:4586
1010:23ef  6a01             PUSH 0x1
1010:23f1  8e4608           MOV ES,word ptr [BP + 0x8]
1010:23f4  26c49c4c01       LES BX,ES:[SI + 0x14c]
1010:23f9  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1010:23fe  9ac4540810       CALLF 0x1008:54c4
LAB_1010_2403:
1010:2403  66ff76fc         PUSH dword ptr [BP + -0x4]
1010:2407  8e4608           MOV ES,word ptr [BP + 0x8]
1010:240a  26c49c4c01       LES BX,ES:[SI + 0x14c]
1010:240f  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1010:2414  9a02560810       CALLF 0x1008:5602
1010:2419  48               DEC AX
1010:241a  74e7             JZ 0x1010:2403
LAB_1010_241c:
1010:241c  6a00             PUSH 0x0
1010:241e  8e4608           MOV ES,word ptr [BP + 0x8]
1010:2421  26c49c4c01       LES BX,ES:[SI + 0x14c]
1010:2426  6626ff7714       PUSH dword ptr ES:[BX + 0x14]
1010:242b  26c45f14         LES BX,ES:[BX + 0x14]
1010:242f  26c41f           LES BX,ES:[BX]
1010:2432  26ff5f1c         CALLF [BX + 0x1c]
1010:2436  8e4608           MOV ES,word ptr [BP + 0x8]
1010:2439  26c49c4c01       LES BX,ES:[SI + 0x14c]
1010:243e  6626ff771c       PUSH dword ptr ES:[BX + 0x1c]
1010:2443  9ac88a1010       CALLF 0x1010:8ac8
1010:2448  8e4608           MOV ES,word ptr [BP + 0x8]
1010:244b  26c49c4c01       LES BX,ES:[SI + 0x14c]
1010:2450  6626ff7718       PUSH dword ptr ES:[BX + 0x18]
1010:2455  9aa6971010       CALLF 0x1010:97a6
1010:245a  666a00           PUSH 0x0
1010:245d  8e4608           MOV ES,word ptr [BP + 0x8]
1010:2460  6626ffb45001     PUSH dword ptr ES:[SI + 0x150]
1010:2466  9a24581010       CALLF 0x1010:5824
1010:246b  8e4608           MOV ES,word ptr [BP + 0x8]
1010:246e  268a445c         MOV AL,byte ptr ES:[SI + 0x5c]
1010:2472  5e               POP SI
1010:2473  c9               LEAVE
1010:2474  ca0600           RETF 0x6

; ==== dat_GetByte5c ====
1010:2478  55               PUSH BP
1010:2479  8bec             MOV BP,SP
1010:247b  c45e06           LES BX,[BP + 0x6]
1010:247e  268a475c         MOV AL,byte ptr ES:[BX + 0x5c]
1010:2482  c9               LEAVE
1010:2483  ca0400           RETF 0x4

; ==== game_ProcessStep ====
1010:2486  c8080000         ENTER 0x8,0x0
1010:248a  57               PUSH DI
1010:248b  56               PUSH SI
1010:248c  8b7606           MOV SI,word ptr [BP + 0x6]
1010:248f  bf0100           MOV DI,0x1
1010:2492  8e4608           MOV ES,word ptr [BP + 0x8]
1010:2495  6626ffb45001     PUSH dword ptr ES:[SI + 0x150]
1010:249b  9a40321010       CALLF 0x1010:3240
1010:24a0  8846ff           MOV byte ptr [BP + -0x1],AL
1010:24a3  0ac0             OR AL,AL
1010:24a5  0f849101         JZ 0x1010:263a
1010:24a9  3c01             CMP AL,0x1
1010:24ab  0f848b01         JZ 0x1010:263a
1010:24af  3c04             CMP AL,0x4
1010:24b1  7509             JNZ 0x1010:24bc
LAB_1010_24b3:
1010:24b3  b80100           MOV AX,0x1
1010:24b6  5e               POP SI
1010:24b7  5f               POP DI
1010:24b8  c9               LEAVE
1010:24b9  ca0800           RETF 0x8
LAB_1010_24bc:
1010:24bc  8e4608           MOV ES,word ptr [BP + 0x8]
1010:24bf  26837c3600       CMP word ptr ES:[SI + 0x36],0x0
1010:24c4  0f857201         JNZ 0x1010:263a
1010:24c8  66837e0a00       CMP dword ptr [BP + 0xa],0x0
1010:24cd  7514             JNZ 0x1010:24e3
1010:24cf  6626ffb45401     PUSH dword ptr ES:[SI + 0x154]
1010:24d5  9a18881010       CALLF 0x1010:8818
1010:24da  89460a           MOV word ptr [BP + 0xa],AX
1010:24dd  89560c           MOV word ptr [BP + 0xc],DX
1010:24e0  8e4608           MOV ES,word ptr [BP + 0x8]
LAB_1010_24e3:
1010:24e3  26807c5d01       CMP byte ptr ES:[SI + 0x5d],0x1
1010:24e8  0f85c200         JNZ 0x1010:25ae
1010:24ec  6626837c2a00     CMP dword ptr ES:[SI + 0x2a],0x0
1010:24f2  0f85b800         JNZ 0x1010:25ae
1010:24f6  807eff05         CMP byte ptr [BP + -0x1],0x5
1010:24fa  0f853c01         JNZ 0x1010:263a
1010:24fe  8d46f8           LEA AX,[BP + -0x8]
1010:2501  16               PUSH SS
1010:2502  50               PUSH AX
1010:2503  8d4432           LEA AX,[SI + 0x32]
1010:2506  06               PUSH ES
1010:2507  50               PUSH AX
1010:2508  6626ffb45001     PUSH dword ptr ES:[SI + 0x150]
1010:250e  9ae8511010       CALLF 0x1010:51e8
1010:2513  0bc0             OR AX,AX
1010:2515  0f842101         JZ 0x1010:263a
1010:2519  668b46f8         MOV EAX,dword ptr [BP + -0x8]
1010:251d  8b56fa           MOV DX,word ptr [BP + -0x6]
1010:2520  8e4608           MOV ES,word ptr [BP + 0x8]
1010:2523  662689442a       MOV dword ptr ES:[SI + 0x2a],EAX
1010:2528  050800           ADD AX,0x8
1010:252b  1bc9             SBB CX,CX
1010:252d  81e16c00         AND CX,0x6c
1010:2531  03d1             ADD DX,CX
1010:2533  2689442e         MOV word ptr ES:[SI + 0x2e],AX
1010:2537  26895430         MOV word ptr ES:[SI + 0x30],DX
1010:253b  26c744360000     MOV word ptr ES:[SI + 0x36],0x0
1010:2541  6626ffb45001     PUSH dword ptr ES:[SI + 0x150]
1010:2547  9a98371010       CALLF 0x1010:3798
1010:254c  8e4608           MOV ES,word ptr [BP + 0x8]
1010:254f  6626ffb45001     PUSH dword ptr ES:[SI + 0x150]
1010:2555  9a5c391010       CALLF 0x1010:395c
1010:255a  8e4608           MOV ES,word ptr [BP + 0x8]
1010:255d  6626ffb45001     PUSH dword ptr ES:[SI + 0x150]
1010:2563  9aae3a1010       CALLF 0x1010:3aae
1010:2568  ff7608           PUSH word ptr [BP + 0x8]
1010:256b  56               PUSH SI
1010:256c  9a741b1010       CALLF 0x1010:1b74
1010:2571  ff7608           PUSH word ptr [BP + 0x8]
1010:2574  56               PUSH SI
1010:2575  9a44091010       CALLF 0x1010:0944
1010:257a  66ff760a         PUSH dword ptr [BP + 0xa]
1010:257e  8e4608           MOV ES,word ptr [BP + 0x8]
1010:2581  6626ffb45401     PUSH dword ptr ES:[SI + 0x154]
1010:2587  9aba871010       CALLF 0x1010:87ba
1010:258c  8e4608           MOV ES,word ptr [BP + 0x8]
1010:258f  6626ffb45001     PUSH dword ptr ES:[SI + 0x150]
1010:2595  9a2a4d1010       CALLF 0x1010:4d2a
1010:259a  6a02             PUSH 0x2
1010:259c  8e4608           MOV ES,word ptr [BP + 0x8]
1010:259f  6626ffb45001     PUSH dword ptr ES:[SI + 0x150]
1010:25a5  9a50321010       CALLF 0x1010:3250
1010:25aa  e906ff           JMP 0x1010:24b3
LAB_1010_25ae:
1010:25ae  66ff760a         PUSH dword ptr [BP + 0xa]
1010:25b2  6626ffb45401     PUSH dword ptr ES:[SI + 0x154]
1010:25b8  9ae8871010       CALLF 0x1010:87e8
1010:25bd  8946fc           MOV word ptr [BP + -0x4],AX
1010:25c0  8956fe           MOV word ptr [BP + -0x2],DX
1010:25c3  8e4608           MOV ES,word ptr [BP + 0x8]
1010:25c6  26807c5d01       CMP byte ptr ES:[SI + 0x5d],0x1
1010:25cb  752b             JNZ 0x1010:25f8
1010:25cd  26807c5c01       CMP byte ptr ES:[SI + 0x5c],0x1
1010:25d2  7515             JNZ 0x1010:25e9
1010:25d4  26c49c4c01       LES BX,ES:[SI + 0x14c]
1010:25d9  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:25de  9a82601810       CALLF 0x1018:6082
1010:25e3  0bc0             OR AX,AX
1010:25e5  0f84cafe         JZ 0x1010:24b3
LAB_1010_25e9:
1010:25e9  66ff76fc         PUSH dword ptr [BP + -0x4]
1010:25ed  ff7608           PUSH word ptr [BP + 0x8]
1010:25f0  56               PUSH SI
1010:25f1  9ae4121010       CALLF 0x1010:12e4
1010:25f6  eb10             JMP 0x1010:2608
LAB_1010_25f8:
1010:25f8  26807c5d00       CMP byte ptr ES:[SI + 0x5d],0x0
1010:25fd  750b             JNZ 0x1010:260a
1010:25ff  52               PUSH DX
1010:2600  50               PUSH AX
1010:2601  06               PUSH ES
1010:2602  56               PUSH SI
1010:2603  9a0c0f1010       CALLF 0x1010:0f0c
LAB_1010_2608:
1010:2608  8bf8             MOV DI,AX
LAB_1010_260a:
1010:260a  0bff             OR DI,DI
1010:260c  7524             JNZ 0x1010:2632
1010:260e  393e7402         CMP word ptr [0x274],DI
1010:2612  7415             JZ 0x1010:2629
1010:2614  57               PUSH DI
1010:2615  681010           PUSH 0x1010
1010:2618  68fe2c           PUSH 0x2cfe
1010:261b  681010           PUSH 0x1010
1010:261e  68b82c           PUSH 0x2cb8
1010:2621  681020           PUSH 0x2010
1010:2624  9aec00f012       CALLF 0x12f0:00ec
LAB_1010_2629:
1010:2629  8e4608           MOV ES,word ptr [BP + 0x8]
1010:262c  26c744360100     MOV word ptr ES:[SI + 0x36],0x1
LAB_1010_2632:
1010:2632  8bc7             MOV AX,DI
1010:2634  5e               POP SI
1010:2635  5f               POP DI
1010:2636  c9               LEAVE
1010:2637  ca0800           RETF 0x8
LAB_1010_263a:
1010:263a  33c0             XOR AX,AX
1010:263c  5e               POP SI
1010:263d  5f               POP DI
1010:263e  c9               LEAVE
1010:263f  ca0800           RETF 0x8

; ==== Object_DeletingDtor ====
1010:2642  55               PUSH BP
1010:2643  8bec             MOV BP,SP
1010:2645  56               PUSH SI
1010:2646  8b7606           MOV SI,word ptr [BP + 0x6]
1010:2649  8e4608           MOV ES,word ptr [BP + 0x8]
1010:264c  26c704122d       MOV word ptr ES:[SI],0x2d12
1010:2651  26c744021010     MOV word ptr ES:[SI + 0x2],0x1010
1010:2657  f6460a01         TEST byte ptr [BP + 0xa],0x1
1010:265b  740c             JZ 0x1010:2669
1010:265d  ff7608           PUSH word ptr [BP + 0x8]
1010:2660  56               PUSH SI
1010:2661  9aa4830010       CALLF 0x1000:83a4
1010:2666  83c404           ADD SP,0x4
LAB_1010_2669:
1010:2669  8bc6             MOV AX,SI
1010:266b  8b5608           MOV DX,word ptr [BP + 0x8]
1010:266e  5e               POP SI
1010:266f  c9               LEAVE
1010:2670  ca0600           RETF 0x6

; ==== FUN_1010_2674 ====
1010:2674  55               PUSH BP
1010:2675  8bec             MOV BP,SP
1010:2677  56               PUSH SI
1010:2678  8b7606           MOV SI,word ptr [BP + 0x6]
1010:267b  8e4608           MOV ES,word ptr [BP + 0x8]
1010:267e  26c704122d       MOV word ptr ES:[SI],0x2d12
1010:2683  26c744021010     MOV word ptr ES:[SI + 0x2],0x1010
1010:2689  f6460a01         TEST byte ptr [BP + 0xa],0x1
1010:268d  740c             JZ 0x1010:269b
1010:268f  ff7608           PUSH word ptr [BP + 0x8]
1010:2692  56               PUSH SI
1010:2693  9aa4830010       CALLF 0x1000:83a4
1010:2698  83c404           ADD SP,0x4
LAB_1010_269b:
1010:269b  8bc6             MOV AX,SI
1010:269d  8b5608           MOV DX,word ptr [BP + 0x8]
1010:26a0  5e               POP SI
1010:26a1  c9               LEAVE
1010:26a2  ca0600           RETF 0x6

; ==== take_Player_ctor ====
1010:2d1a  c80a0000         ENTER 0xa,0x0
1010:2d1e  57               PUSH DI
1010:2d1f  56               PUSH SI
1010:2d20  668b4606         MOV EAX,dword ptr [BP + 0x6]
1010:2d24  058003           ADD AX,0x380
1010:2d27  6650             PUSH EAX
1010:2d29  9aca721010       CALLF 0x1010:72ca
1010:2d2e  668b4606         MOV EAX,dword ptr [BP + 0x6]
1010:2d32  059603           ADD AX,0x396
1010:2d35  6650             PUSH EAX
1010:2d37  9aca721010       CALLF 0x1010:72ca
1010:2d3c  668b4606         MOV EAX,dword ptr [BP + 0x6]
1010:2d40  05a203           ADD AX,0x3a2
1010:2d43  6650             PUSH EAX
1010:2d45  9aca721010       CALLF 0x1010:72ca
1010:2d4a  668b4606         MOV EAX,dword ptr [BP + 0x6]
1010:2d4e  05ae03           ADD AX,0x3ae
1010:2d51  6650             PUSH EAX
1010:2d53  9aca721010       CALLF 0x1010:72ca
1010:2d58  c45e06           LES BX,[BP + 0x6]
1010:2d5b  26c707be72       MOV word ptr ES:[BX],0x72be
1010:2d60  26c747021010     MOV word ptr ES:[BX + 0x2],0x1010
1010:2d66  668b460e         MOV EAX,dword ptr [BP + 0xe]
1010:2d6a  6626894708       MOV dword ptr ES:[BX + 0x8],EAX
1010:2d6f  668b460a         MOV EAX,dword ptr [BP + 0xa]
1010:2d73  6626894704       MOV dword ptr ES:[BX + 0x4],EAX
1010:2d78  26c7470c0000     MOV word ptr ES:[BX + 0xc],0x0
1010:2d7e  662bc0           SUB EAX,EAX
1010:2d81  662689470e       MOV dword ptr ES:[BX + 0xe],EAX
1010:2d86  6626894712       MOV dword ptr ES:[BX + 0x12],EAX
1010:2d8b  26c6875c0201     MOV byte ptr ES:[BX + 0x25c],0x1
1010:2d91  26c6875d0202     MOV byte ptr ES:[BX + 0x25d],0x2
1010:2d97  6626c787600200c00300 MOV dword ptr ES:[BX + 0x260],0x3c000
1010:2da1  bea86d           MOV SI,0x6da8
1010:2da4  b81010           MOV AX,0x1010
1010:2da7  1e               PUSH DS
1010:2da8  06               PUSH ES
1010:2da9  8bfe             MOV DI,SI
1010:2dab  8db76402         LEA SI,[BX + 0x264]
1010:2daf  8ec0             MOV ES,AX
1010:2db1  1f               POP DS
1010:2db2  b9ffff           MOV CX,0xffff
1010:2db5  33c0             XOR AX,AX
1010:2db7  f2ae             SCASB.REPNE ES:DI
1010:2db9  f7d1             NOT CX
1010:2dbb  2bf9             SUB DI,CX
1010:2dbd  87fe             XCHG SI,DI
1010:2dbf  1e               PUSH DS
1010:2dc0  06               PUSH ES
1010:2dc1  1f               POP DS
1010:2dc2  07               POP ES
1010:2dc3  d1e9             SHR CX,0x1
1010:2dc5  f3a5             MOVSW.REP ES:DI,SI
1010:2dc7  13c9             ADC CX,CX
1010:2dc9  f3a4             MOVSB.REP ES:DI,SI
1010:2dcb  1f               POP DS
1010:2dcc  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:2dcf  8b4e08           MOV CX,word ptr [BP + 0x8]
1010:2dd2  81c3e802         ADD BX,0x2e8
1010:2dd6  beb46d           MOV SI,0x6db4
1010:2dd9  b81010           MOV AX,0x1010
1010:2ddc  1e               PUSH DS
1010:2ddd  51               PUSH CX
1010:2dde  8bfe             MOV DI,SI
1010:2de0  8bf3             MOV SI,BX
1010:2de2  8ec0             MOV ES,AX
1010:2de4  1f               POP DS
1010:2de5  b9ffff           MOV CX,0xffff
1010:2de8  33c0             XOR AX,AX
1010:2dea  f2ae             SCASB.REPNE ES:DI
1010:2dec  f7d1             NOT CX
1010:2dee  2bf9             SUB DI,CX
1010:2df0  87fe             XCHG SI,DI
1010:2df2  1e               PUSH DS
1010:2df3  06               PUSH ES
1010:2df4  1f               POP DS
1010:2df5  07               POP ES
1010:2df6  d1e9             SHR CX,0x1
1010:2df8  f3a5             MOVSW.REP ES:DI,SI
1010:2dfa  13c9             ADC CX,CX
1010:2dfc  f3a4             MOVSB.REP ES:DI,SI
1010:2dfe  1f               POP DS
1010:2dff  c45e06           LES BX,[BP + 0x6]
1010:2e02  2689877e03       MOV word ptr ES:[BX + 0x37e],AX
1010:2e07  2689877c03       MOV word ptr ES:[BX + 0x37c],AX
1010:2e0c  2689877a03       MOV word ptr ES:[BX + 0x37a],AX
1010:2e11  2689877803       MOV word ptr ES:[BX + 0x378],AX
1010:2e16  2689878c03       MOV word ptr ES:[BX + 0x38c],AX
1010:2e1b  2689878a03       MOV word ptr ES:[BX + 0x38a],AX
1010:2e20  2689878803       MOV word ptr ES:[BX + 0x388],AX
1010:2e25  2689879403       MOV word ptr ES:[BX + 0x394],AX
1010:2e2a  2689879203       MOV word ptr ES:[BX + 0x392],AX
1010:2e2f  268987a003       MOV word ptr ES:[BX + 0x3a0],AX
1010:2e34  2689879e03       MOV word ptr ES:[BX + 0x39e],AX
1010:2e39  268987ac03       MOV word ptr ES:[BX + 0x3ac],AX
1010:2e3e  268987aa03       MOV word ptr ES:[BX + 0x3aa],AX
1010:2e43  2689874002       MOV word ptr ES:[BX + 0x240],AX
1010:2e48  26c6875e0202     MOV byte ptr ES:[BX + 0x25e],0x2
1010:2e4e  8d4716           LEA AX,[BX + 0x16]
1010:2e51  8946fc           MOV word ptr [BP + -0x4],AX
1010:2e54  8c46fe           MOV word ptr [BP + -0x2],ES
1010:2e57  c746fa0a00       MOV word ptr [BP + -0x6],0xa
LAB_1010_2e5c:
1010:2e5c  bb0436           MOV BX,0x3604
1010:2e5f  b80810           MOV AX,0x1008
1010:2e62  8bd0             MOV DX,AX
1010:2e64  8bfb             MOV DI,BX
1010:2e66  8ec0             MOV ES,AX
1010:2e68  1e               PUSH DS
1010:2e69  c576fc           LDS SI,[BP + -0x4]
1010:2e6c  b9ffff           MOV CX,0xffff
1010:2e6f  33c0             XOR AX,AX
1010:2e71  f2ae             SCASB.REPNE ES:DI
1010:2e73  f7d1             NOT CX
1010:2e75  2bf9             SUB DI,CX
1010:2e77  87fe             XCHG SI,DI
1010:2e79  1e               PUSH DS
1010:2e7a  06               PUSH ES
1010:2e7b  1f               POP DS
1010:2e7c  07               POP ES
1010:2e7d  d1e9             SHR CX,0x1
1010:2e7f  f3a5             MOVSW.REP ES:DI,SI
1010:2e81  13c9             ADC CX,CX
1010:2e83  f3a4             MOVSB.REP ES:DI,SI
1010:2e85  1f               POP DS
1010:2e86  8b76fc           MOV SI,word ptr [BP + -0x4]
1010:2e89  8b4efe           MOV CX,word ptr [BP + -0x2]
1010:2e8c  81c69000         ADD SI,0x90
1010:2e90  1e               PUSH DS
1010:2e91  51               PUSH CX
1010:2e92  8bfb             MOV DI,BX
1010:2e94  8ec2             MOV ES,DX
1010:2e96  1f               POP DS
1010:2e97  b9ffff           MOV CX,0xffff
1010:2e9a  f2ae             SCASB.REPNE ES:DI
1010:2e9c  f7d1             NOT CX
1010:2e9e  2bf9             SUB DI,CX
1010:2ea0  87fe             XCHG SI,DI
1010:2ea2  1e               PUSH DS
1010:2ea3  52               PUSH DX
1010:2ea4  1f               POP DS
1010:2ea5  07               POP ES
1010:2ea6  d1e9             SHR CX,0x1
1010:2ea8  f3a5             MOVSW.REP ES:DI,SI
1010:2eaa  13c9             ADC CX,CX
1010:2eac  f3a4             MOVSB.REP ES:DI,SI
1010:2eae  1f               POP DS
1010:2eaf  8346fc0e         ADD word ptr [BP + -0x4],0xe
1010:2eb3  ff4efa           DEC word ptr [BP + -0x6]
1010:2eb6  75a4             JNZ 0x1010:2e5c
1010:2eb8  668b4606         MOV EAX,dword ptr [BP + 0x6]
1010:2ebc  053601           ADD AX,0x136
1010:2ebf  668946fc         MOV dword ptr [BP + -0x4],EAX
1010:2ec3  c746fa1100       MOV word ptr [BP + -0x6],0x11
LAB_1010_2ec8:
1010:2ec8  bb0436           MOV BX,0x3604
1010:2ecb  b80810           MOV AX,0x1008
1010:2ece  8bd0             MOV DX,AX
1010:2ed0  8bfb             MOV DI,BX
1010:2ed2  8ec0             MOV ES,AX
1010:2ed4  1e               PUSH DS
1010:2ed5  c576fc           LDS SI,[BP + -0x4]
1010:2ed8  b9ffff           MOV CX,0xffff
1010:2edb  33c0             XOR AX,AX
1010:2edd  f2ae             SCASB.REPNE ES:DI
1010:2edf  f7d1             NOT CX
1010:2ee1  2bf9             SUB DI,CX
1010:2ee3  87fe             XCHG SI,DI
1010:2ee5  1e               PUSH DS
1010:2ee6  06               PUSH ES
1010:2ee7  1f               POP DS
1010:2ee8  07               POP ES
1010:2ee9  d1e9             SHR CX,0x1
1010:2eeb  f3a5             MOVSW.REP ES:DI,SI
1010:2eed  13c9             ADC CX,CX
1010:2eef  f3a4             MOVSB.REP ES:DI,SI
1010:2ef1  1f               POP DS
1010:2ef2  8346fc0e         ADD word ptr [BP + -0x4],0xe
1010:2ef6  ff4efa           DEC word ptr [BP + -0x6]
1010:2ef9  75cd             JNZ 0x1010:2ec8
1010:2efb  c45e06           LES BX,[BP + 0x6]
1010:2efe  268987a200       MOV word ptr ES:[BX + 0xa2],AX
1010:2f03  2689873201       MOV word ptr ES:[BX + 0x132],AX
1010:2f08  268987a400       MOV word ptr ES:[BX + 0xa4],AX
1010:2f0d  2689873401       MOV word ptr ES:[BX + 0x134],AX
1010:2f12  be0436           MOV SI,0x3604
1010:2f15  8bc2             MOV AX,DX
1010:2f17  8976f6           MOV word ptr [BP + -0xa],SI
1010:2f1a  8946f8           MOV word ptr [BP + -0x8],AX
1010:2f1d  1e               PUSH DS
1010:2f1e  06               PUSH ES
1010:2f1f  8bfe             MOV DI,SI
1010:2f21  8db72402         LEA SI,[BX + 0x224]
1010:2f25  8ec0             MOV ES,AX
1010:2f27  1f               POP DS
1010:2f28  b9ffff           MOV CX,0xffff
1010:2f2b  33c0             XOR AX,AX
1010:2f2d  f2ae             SCASB.REPNE ES:DI
1010:2f2f  f7d1             NOT CX
1010:2f31  2bf9             SUB DI,CX
1010:2f33  87fe             XCHG SI,DI
1010:2f35  1e               PUSH DS
1010:2f36  52               PUSH DX
1010:2f37  1f               POP DS
1010:2f38  07               POP ES
1010:2f39  d1e9             SHR CX,0x1
1010:2f3b  f3a5             MOVSW.REP ES:DI,SI
1010:2f3d  13c9             ADC CX,CX
1010:2f3f  f3a4             MOVSB.REP ES:DI,SI
1010:2f41  1f               POP DS
1010:2f42  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:2f45  8b4e08           MOV CX,word ptr [BP + 0x8]
1010:2f48  81c33202         ADD BX,0x232
1010:2f4c  1e               PUSH DS
1010:2f4d  8bf3             MOV SI,BX
1010:2f4f  8ed9             MOV DS,CX
1010:2f51  c47ef6           LES DI,[BP + -0xa]
1010:2f54  b9ffff           MOV CX,0xffff
1010:2f57  f2ae             SCASB.REPNE ES:DI
1010:2f59  f7d1             NOT CX
1010:2f5b  2bf9             SUB DI,CX
1010:2f5d  87fe             XCHG SI,DI
1010:2f5f  1e               PUSH DS
1010:2f60  06               PUSH ES
1010:2f61  1f               POP DS
1010:2f62  07               POP ES
1010:2f63  d1e9             SHR CX,0x1
1010:2f65  f3a5             MOVSW.REP ES:DI,SI
1010:2f67  13c9             ADC CX,CX
1010:2f69  f3a4             MOVSB.REP ES:DI,SI
1010:2f6b  1f               POP DS
1010:2f6c  68be05           PUSH 0x5be
1010:2f6f  9a76830010       CALLF 0x1000:8376
1010:2f74  83c402           ADD SP,0x2
1010:2f77  8946fc           MOV word ptr [BP + -0x4],AX
1010:2f7a  8956fe           MOV word ptr [BP + -0x2],DX
1010:2f7d  0bd0             OR DX,AX
1010:2f7f  7435             JZ 0x1010:2fb6
1010:2f81  66ff760e         PUSH dword ptr [BP + 0xe]
1010:2f85  680810           PUSH 0x1008
1010:2f88  680436           PUSH 0x3604
1010:2f8b  680810           PUSH 0x1008
1010:2f8e  680436           PUSH 0x3604
1010:2f91  c45e06           LES BX,[BP + 0x6]
1010:2f94  6626ffb76002     PUSH dword ptr ES:[BX + 0x260]
1010:2f9a  ff76fe           PUSH word ptr [BP + -0x2]
1010:2f9d  50               PUSH AX
1010:2f9e  9a74781010       CALLF 0x1010:7874
1010:2fa3  c45e06           LES BX,[BP + 0x6]
1010:2fa6  268987ba03       MOV word ptr ES:[BX + 0x3ba],AX
1010:2fab  268997bc03       MOV word ptr ES:[BX + 0x3bc],DX
1010:2fb0  8e4608           MOV ES,word ptr [BP + 0x8]
1010:2fb3  eb11             JMP 0x1010:2fc6
LAB_1010_2fb6:
1010:2fb6  8e4608           MOV ES,word ptr [BP + 0x8]
1010:2fb9  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:2fbc  6626c787ba0300000000 MOV dword ptr ES:[BX + 0x3ba],0x0
LAB_1010_2fc6:
1010:2fc6  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:2fc9  662bc0           SUB EAX,EAX
1010:2fcc  662689876c03     MOV dword ptr ES:[BX + 0x36c],EAX
1010:2fd2  662689877003     MOV dword ptr ES:[BX + 0x370],EAX
1010:2fd8  662689877403     MOV dword ptr ES:[BX + 0x374],EAX
1010:2fde  8bc3             MOV AX,BX
1010:2fe0  8cc2             MOV DX,ES
1010:2fe2  5e               POP SI
1010:2fe3  5f               POP DI
1010:2fe4  c9               LEAVE
1010:2fe5  ca0c00           RETF 0xc

; ==== TakePlayer_dtor ====
1010:2fe8  c8080000         ENTER 0x8,0x0
1010:2fec  57               PUSH DI
1010:2fed  56               PUSH SI
1010:2fee  c47606           LES SI,[BP + 0x6]
1010:2ff1  26c704be72       MOV word ptr ES:[SI],0x72be
1010:2ff6  26c744021010     MOV word ptr ES:[SI + 0x2],0x1010
1010:2ffc  662683bc880300   CMP dword ptr ES:[SI + 0x388],0x0
1010:3003  7431             JZ 0x1010:3036
1010:3005  8e4608           MOV ES,word ptr [BP + 0x8]
1010:3008  26ffb48c03       PUSH word ptr ES:[SI + 0x38c]
1010:300d  9a2800f012       CALLF 0x12f0:0028
1010:3012  8e4608           MOV ES,word ptr [BP + 0x8]
1010:3015  26ffb48c03       PUSH word ptr ES:[SI + 0x38c]
1010:301a  9a2000f012       CALLF 0x12f0:0020
1010:301f  8e4608           MOV ES,word ptr [BP + 0x8]
1010:3022  26c7848c030000   MOV word ptr ES:[SI + 0x38c],0x0
1010:3029  6626c784880300000000 MOV dword ptr ES:[SI + 0x388],0x0
1010:3033  8e4608           MOV ES,word ptr [BP + 0x8]
LAB_1010_3036:
1010:3036  2683bc400200     CMP word ptr ES:[SI + 0x240],0x0
1010:303c  7410             JZ 0x1010:304e
1010:303e  8e4608           MOV ES,word ptr [BP + 0x8]
1010:3041  26ffb44002       PUSH word ptr ES:[SI + 0x240]
1010:3046  9a5400f012       CALLF 0x12f0:0054
1010:304b  8e4608           MOV ES,word ptr [BP + 0x8]
LAB_1010_304e:
1010:304e  662683bcba0300   CMP dword ptr ES:[SI + 0x3ba],0x0
1010:3055  742f             JZ 0x1010:3086
1010:3057  268b84ba03       MOV AX,word ptr ES:[SI + 0x3ba]
1010:305c  268b94bc03       MOV DX,word ptr ES:[SI + 0x3bc]
1010:3061  8bf8             MOV DI,AX
1010:3063  8956fe           MOV word ptr [BP + -0x2],DX
1010:3066  0bd0             OR DX,AX
1010:3068  741c             JZ 0x1010:3086
1010:306a  8b46fe           MOV AX,word ptr [BP + -0x2]
1010:306d  50               PUSH AX
1010:306e  57               PUSH DI
1010:306f  897ef8           MOV word ptr [BP + -0x8],DI
1010:3072  8946fa           MOV word ptr [BP + -0x6],AX
1010:3075  9a42791010       CALLF 0x1010:7942
1010:307a  66ff76f8         PUSH dword ptr [BP + -0x8]
1010:307e  9aa4830010       CALLF 0x1000:83a4
1010:3083  83c404           ADD SP,0x4
LAB_1010_3086:
1010:3086  8e4608           MOV ES,word ptr [BP + 0x8]
1010:3089  6626837c0e00     CMP dword ptr ES:[SI + 0xe],0x0
1010:308f  7431             JZ 0x1010:30c2
1010:3091  26ff740c         PUSH word ptr ES:[SI + 0xc]
1010:3095  9a2800f012       CALLF 0x12f0:0028
1010:309a  8e4608           MOV ES,word ptr [BP + 0x8]
1010:309d  26ff740c         PUSH word ptr ES:[SI + 0xc]
1010:30a1  9a2000f012       CALLF 0x12f0:0020
1010:30a6  8e4608           MOV ES,word ptr [BP + 0x8]
1010:30a9  26c7440c0000     MOV word ptr ES:[SI + 0xc],0x0
1010:30af  662bc0           SUB EAX,EAX
1010:30b2  662689440e       MOV dword ptr ES:[SI + 0xe],EAX
1010:30b7  6626894412       MOV dword ptr ES:[SI + 0x12],EAX
1010:30bc  26c6845c0202     MOV byte ptr ES:[SI + 0x25c],0x2
LAB_1010_30c2:
1010:30c2  8bc6             MOV AX,SI
1010:30c4  8b5608           MOV DX,word ptr [BP + 0x8]
1010:30c7  05ae03           ADD AX,0x3ae
1010:30ca  52               PUSH DX
1010:30cb  50               PUSH AX
1010:30cc  9ae4721010       CALLF 0x1010:72e4
1010:30d1  8bc6             MOV AX,SI
1010:30d3  8b5608           MOV DX,word ptr [BP + 0x8]
1010:30d6  05a203           ADD AX,0x3a2
1010:30d9  52               PUSH DX
1010:30da  50               PUSH AX
1010:30db  9ae4721010       CALLF 0x1010:72e4
1010:30e0  8bc6             MOV AX,SI
1010:30e2  8b5608           MOV DX,word ptr [BP + 0x8]
1010:30e5  059603           ADD AX,0x396
1010:30e8  52               PUSH DX
1010:30e9  50               PUSH AX
1010:30ea  9ae4721010       CALLF 0x1010:72e4
1010:30ef  8bc6             MOV AX,SI
1010:30f1  8b5608           MOV DX,word ptr [BP + 0x8]
1010:30f4  058003           ADD AX,0x380
1010:30f7  52               PUSH DX
1010:30f8  50               PUSH AX
1010:30f9  9ae4721010       CALLF 0x1010:72e4
1010:30fe  5e               POP SI
1010:30ff  5f               POP DI
1010:3100  c9               LEAVE
1010:3101  ca0400           RETF 0x4

; ==== dlg_SetPathA ====
1010:3104  55               PUSH BP
1010:3105  8bec             MOV BP,SP
1010:3107  66ff760a         PUSH dword ptr [BP + 0xa]
1010:310b  c45e06           LES BX,[BP + 0x6]
1010:310e  6626ffb7ba03     PUSH dword ptr ES:[BX + 0x3ba]
1010:3114  9a767f1010       CALLF 0x1010:7f76
1010:3119  c9               LEAVE
1010:311a  ca0800           RETF 0x8

; ==== dlg_SetPath218 ====
1010:311e  55               PUSH BP
1010:311f  8bec             MOV BP,SP
1010:3121  66ff760a         PUSH dword ptr [BP + 0xa]
1010:3125  c45e06           LES BX,[BP + 0x6]
1010:3128  6626ffb7ba03     PUSH dword ptr ES:[BX + 0x3ba]
1010:312e  9aea7f1010       CALLF 0x1010:7fea
1010:3133  c9               LEAVE
1010:3134  ca0800           RETF 0x8

; ==== dlg_SetPathB ====
1010:3138  55               PUSH BP
1010:3139  8bec             MOV BP,SP
1010:313b  66ff760a         PUSH dword ptr [BP + 0xa]
1010:313f  c45e06           LES BX,[BP + 0x6]
1010:3142  6626ffb7ba03     PUSH dword ptr ES:[BX + 0x3ba]
1010:3148  9a3c7f1010       CALLF 0x1010:7f3c
1010:314d  c9               LEAVE
1010:314e  ca0800           RETF 0x8

; ==== FUN_1010_3152 ====
1010:3152  55               PUSH BP
1010:3153  8bec             MOV BP,SP
1010:3155  66ff760e         PUSH dword ptr [BP + 0xe]
1010:3159  66ff760a         PUSH dword ptr [BP + 0xa]
1010:315d  c45e06           LES BX,[BP + 0x6]
1010:3160  6626ffb7ba03     PUSH dword ptr ES:[BX + 0x3ba]
1010:3166  9a447e1010       CALLF 0x1010:7e44
1010:316b  c9               LEAVE
1010:316c  ca0c00           RETF 0xc

; ==== dlg_SetPathC ====
1010:3170  55               PUSH BP
1010:3171  8bec             MOV BP,SP
1010:3173  66ff760a         PUSH dword ptr [BP + 0xa]
1010:3177  c45e06           LES BX,[BP + 0x6]
1010:317a  6626ffb7ba03     PUSH dword ptr ES:[BX + 0x3ba]
1010:3180  9a027f1010       CALLF 0x1010:7f02
1010:3185  c9               LEAVE
1010:3186  ca0800           RETF 0x8

; ==== dlg_SetPath110 ====
1010:318a  55               PUSH BP
1010:318b  8bec             MOV BP,SP
1010:318d  66ff760a         PUSH dword ptr [BP + 0xa]
1010:3191  c45e06           LES BX,[BP + 0x6]
1010:3194  6626ffb7ba03     PUSH dword ptr ES:[BX + 0x3ba]
1010:319a  9a24801010       CALLF 0x1010:8024
1010:319f  c9               LEAVE
1010:31a0  ca0800           RETF 0x8

; ==== FUN_1010_31a4 ====
1010:31a4  55               PUSH BP
1010:31a5  8bec             MOV BP,SP
1010:31a7  66ff760a         PUSH dword ptr [BP + 0xa]
1010:31ab  c45e06           LES BX,[BP + 0x6]
1010:31ae  6626ffb7ba03     PUSH dword ptr ES:[BX + 0x3ba]
1010:31b4  9ab07f1010       CALLF 0x1010:7fb0
1010:31b9  c9               LEAVE
1010:31ba  ca0800           RETF 0x8

; ==== dlg_SetPath194 ====
1010:31be  55               PUSH BP
1010:31bf  8bec             MOV BP,SP
1010:31c1  66ff760a         PUSH dword ptr [BP + 0xa]
1010:31c5  c45e06           LES BX,[BP + 0x6]
1010:31c8  6626ffb7ba03     PUSH dword ptr ES:[BX + 0x3ba]
1010:31ce  9a5e801010       CALLF 0x1010:805e
1010:31d3  c9               LEAVE
1010:31d4  ca0800           RETF 0x8

; ==== dlg_SetPath29c ====
1010:31d8  55               PUSH BP
1010:31d9  8bec             MOV BP,SP
1010:31db  66ff760a         PUSH dword ptr [BP + 0xa]
1010:31df  c45e06           LES BX,[BP + 0x6]
1010:31e2  6626ffb7ba03     PUSH dword ptr ES:[BX + 0x3ba]
1010:31e8  9a98801010       CALLF 0x1010:8098
1010:31ed  c9               LEAVE
1010:31ee  ca0800           RETF 0x8

; ==== dlg_SetPath320 ====
1010:31f2  55               PUSH BP
1010:31f3  8bec             MOV BP,SP
1010:31f5  66ff760a         PUSH dword ptr [BP + 0xa]
1010:31f9  c45e06           LES BX,[BP + 0x6]
1010:31fc  6626ffb7ba03     PUSH dword ptr ES:[BX + 0x3ba]
1010:3202  9ad2801010       CALLF 0x1010:80d2
1010:3207  c9               LEAVE
1010:3208  ca0800           RETF 0x8

; ==== dlg_SetPathD ====
1010:320c  55               PUSH BP
1010:320d  8bec             MOV BP,SP
1010:320f  66ff760a         PUSH dword ptr [BP + 0xa]
1010:3213  c45e06           LES BX,[BP + 0x6]
1010:3216  6626ffb7ba03     PUSH dword ptr ES:[BX + 0x3ba]
1010:321c  9a34811010       CALLF 0x1010:8134
1010:3221  c9               LEAVE
1010:3222  ca0800           RETF 0x8

; ==== dlg_SetPath08c ====
1010:3226  55               PUSH BP
1010:3227  8bec             MOV BP,SP
1010:3229  66ff760a         PUSH dword ptr [BP + 0xa]
1010:322d  c45e06           LES BX,[BP + 0x6]
1010:3230  6626ffb7ba03     PUSH dword ptr ES:[BX + 0x3ba]
1010:3236  9aa6811010       CALLF 0x1010:81a6
1010:323b  c9               LEAVE
1010:323c  ca0800           RETF 0x8

; ==== take_GetLoaded ====
1010:3240  55               PUSH BP
1010:3241  8bec             MOV BP,SP
1010:3243  c45e06           LES BX,[BP + 0x6]
1010:3246  268a875c02       MOV AL,byte ptr ES:[BX + 0x25c]
1010:324b  c9               LEAVE
1010:324c  ca0400           RETF 0x4

; ==== take_SetLoaded ====
1010:3250  55               PUSH BP
1010:3251  8bec             MOV BP,SP
1010:3253  8a460a           MOV AL,byte ptr [BP + 0xa]
1010:3256  c45e06           LES BX,[BP + 0x6]
1010:3259  2688875c02       MOV byte ptr ES:[BX + 0x25c],AL
1010:325e  c9               LEAVE
1010:325f  ca0600           RETF 0x6

; ==== take_UnloadTake ====
1010:3262  55               PUSH BP
1010:3263  8bec             MOV BP,SP
1010:3265  56               PUSH SI
1010:3266  8b7606           MOV SI,word ptr [BP + 0x6]
1010:3269  8e4608           MOV ES,word ptr [BP + 0x8]
1010:326c  26c6845c0200     MOV byte ptr ES:[SI + 0x25c],0x0
1010:3272  26c45c08         LES BX,ES:[SI + 0x8]
1010:3276  6626ff7718       PUSH dword ptr ES:[BX + 0x18]
1010:327b  9aa6971010       CALLF 0x1010:97a6
1010:3280  8e4608           MOV ES,word ptr [BP + 0x8]
1010:3283  6626837c0e00     CMP dword ptr ES:[SI + 0xe],0x0
1010:3289  7431             JZ 0x1010:32bc
1010:328b  26ff740c         PUSH word ptr ES:[SI + 0xc]
1010:328f  9a2800f012       CALLF 0x12f0:0028
1010:3294  8e4608           MOV ES,word ptr [BP + 0x8]
1010:3297  26ff740c         PUSH word ptr ES:[SI + 0xc]
1010:329b  9a2000f012       CALLF 0x12f0:0020
1010:32a0  8e4608           MOV ES,word ptr [BP + 0x8]
1010:32a3  26c7440c0000     MOV word ptr ES:[SI + 0xc],0x0
1010:32a9  662bc0           SUB EAX,EAX
1010:32ac  662689440e       MOV dword ptr ES:[SI + 0xe],EAX
1010:32b1  6626894412       MOV dword ptr ES:[SI + 0x12],EAX
1010:32b6  26c6845c0202     MOV byte ptr ES:[SI + 0x25c],0x2
LAB_1010_32bc:
1010:32bc  8b460c           MOV AX,word ptr [BP + 0xc]
1010:32bf  0b460a           OR AX,word ptr [BP + 0xa]
1010:32c2  741c             JZ 0x1010:32e0
1010:32c4  66ff760a         PUSH dword ptr [BP + 0xa]
1010:32c8  8e4608           MOV ES,word ptr [BP + 0x8]
1010:32cb  26c45c08         LES BX,ES:[SI + 0x8]
1010:32cf  6626ff7714       PUSH dword ptr ES:[BX + 0x14]
1010:32d4  26c45f14         LES BX,ES:[BX + 0x14]
1010:32d8  26c41f           LES BX,ES:[BX]
1010:32db  26ff9fec00       CALLF [BX + 0xec]
LAB_1010_32e0:
1010:32e0  5e               POP SI
1010:32e1  c9               LEAVE
1010:32e2  ca0800           RETF 0x8

; ==== FUN_1010_32e6 ====
1010:32e6  c8160000         ENTER 0x16,0x0
1010:32ea  57               PUSH DI
1010:32eb  56               PUSH SI
1010:32ec  8b7606           MOV SI,word ptr [BP + 0x6]
1010:32ef  c646f700         MOV byte ptr [BP + -0x9],0x0
1010:32f3  8e4608           MOV ES,word ptr [BP + 0x8]
1010:32f6  662683bc780300   CMP dword ptr ES:[SI + 0x378],0x0
1010:32fd  753d             JNZ 0x1010:333c
1010:32ff  8d848003         LEA AX,[SI + 0x380]
1010:3303  06               PUSH ES
1010:3304  50               PUSH AX
1010:3305  9a1c731010       CALLF 0x1010:731c
1010:330a  8e4608           MOV ES,word ptr [BP + 0x8]
1010:330d  2689847803       MOV word ptr ES:[SI + 0x378],AX
1010:3312  2689947a03       MOV word ptr ES:[SI + 0x37a],DX
1010:3317  8bc2             MOV AX,DX
1010:3319  260b847803       OR AX,word ptr ES:[SI + 0x378]
1010:331e  751c             JNZ 0x1010:333c
1010:3320  6a01             PUSH 0x1
1010:3322  8e4608           MOV ES,word ptr [BP + 0x8]
1010:3325  26c45c08         LES BX,ES:[SI + 0x8]
1010:3329  6626ff7708       PUSH dword ptr ES:[BX + 0x8]
1010:332e  9a90121010       CALLF 0x1010:1290
1010:3333  b001             MOV AL,0x1
1010:3335  5e               POP SI
1010:3336  5f               POP DI
1010:3337  c9               LEAVE
1010:3338  ca1000           RETF 0x10
LAB_1010_333c:
1010:333c  8e4608           MOV ES,word ptr [BP + 0x8]
1010:333f  6626ffb47803     PUSH dword ptr ES:[SI + 0x378]
1010:3345  8d848003         LEA AX,[SI + 0x380]
1010:3349  06               PUSH ES
1010:334a  50               PUSH AX
1010:334b  9a58771010       CALLF 0x1010:7758
1010:3350  8946f2           MOV word ptr [BP + -0xe],AX
1010:3353  8956f4           MOV word ptr [BP + -0xc],DX
1010:3356  0bd0             OR DX,AX
1010:3358  0f858200         JNZ 0x1010:33de
1010:335c  8e4608           MOV ES,word ptr [BP + 0x8]
1010:335f  26c6845c0200     MOV byte ptr ES:[SI + 0x25c],0x0
1010:3365  26c45c08         LES BX,ES:[SI + 0x8]
1010:3369  6626ff7718       PUSH dword ptr ES:[BX + 0x18]
1010:336e  9aa6971010       CALLF 0x1010:97a6
1010:3373  8e4608           MOV ES,word ptr [BP + 0x8]
1010:3376  6626837c0e00     CMP dword ptr ES:[SI + 0xe],0x0
1010:337c  7431             JZ 0x1010:33af
1010:337e  26ff740c         PUSH word ptr ES:[SI + 0xc]
1010:3382  9a2800f012       CALLF 0x12f0:0028
1010:3387  8e4608           MOV ES,word ptr [BP + 0x8]
1010:338a  26ff740c         PUSH word ptr ES:[SI + 0xc]
1010:338e  9a2000f012       CALLF 0x12f0:0020
1010:3393  8e4608           MOV ES,word ptr [BP + 0x8]
1010:3396  26c7440c0000     MOV word ptr ES:[SI + 0xc],0x0
1010:339c  662bc0           SUB EAX,EAX
1010:339f  662689440e       MOV dword ptr ES:[SI + 0xe],EAX
1010:33a4  6626894412       MOV dword ptr ES:[SI + 0x12],EAX
1010:33a9  26c6845c0202     MOV byte ptr ES:[SI + 0x25c],0x2
LAB_1010_33af:
1010:33af  b8b86d           MOV AX,0x6db8
1010:33b2  b91010           MOV CX,0x1010
1010:33b5  0bc8             OR CX,AX
1010:33b7  741c             JZ 0x1010:33d5
1010:33b9  681010           PUSH 0x1010
1010:33bc  50               PUSH AX
1010:33bd  8e4608           MOV ES,word ptr [BP + 0x8]
1010:33c0  26c45c08         LES BX,ES:[SI + 0x8]
1010:33c4  6626ff7714       PUSH dword ptr ES:[BX + 0x14]
1010:33c9  26c45f14         LES BX,ES:[BX + 0x14]
1010:33cd  26c41f           LES BX,ES:[BX]
1010:33d0  26ff9fec00       CALLF [BX + 0xec]
LAB_1010_33d5:
1010:33d5  32c0             XOR AL,AL
1010:33d7  5e               POP SI
1010:33d8  5f               POP DI
1010:33d9  c9               LEAVE
1010:33da  ca1000           RETF 0x10
LAB_1010_33de:
1010:33de  c45ef2           LES BX,[BP + -0xe]
1010:33e1  66268b4716       MOV EAX,dword ptr ES:[BX + 0x16]
1010:33e6  8e4608           MOV ES,word ptr [BP + 0x8]
1010:33e9  66263984b603     CMP dword ptr ES:[SI + 0x3b6],EAX
1010:33ef  7d10             JGE 0x1010:3401
1010:33f1  6a01             PUSH 0x1
1010:33f3  26c45c08         LES BX,ES:[SI + 0x8]
1010:33f7  6626ff7708       PUSH dword ptr ES:[BX + 0x8]
1010:33fc  9a90121010       CALLF 0x1010:1290
LAB_1010_3401:
1010:3401  668b460e         MOV EAX,dword ptr [BP + 0xe]
1010:3405  c45ef2           LES BX,[BP + -0xe]
1010:3408  6626394712       CMP dword ptr ES:[BX + 0x12],EAX
1010:340d  0f8f2102         JG 0x1010:3632
1010:3411  8d4704           LEA AX,[BX + 0x4]
1010:3414  06               PUSH ES
1010:3415  50               PUSH AX
1010:3416  8e4608           MOV ES,word ptr [BP + 0x8]
1010:3419  6626ffb4ba03     PUSH dword ptr ES:[SI + 0x3ba]
1010:341f  9ae0851010       CALLF 0x1010:85e0
1010:3424  8846ff           MOV byte ptr [BP + -0x1],AL
1010:3427  662bc0           SUB EAX,EAX
1010:342a  668946ee         MOV dword ptr [BP + -0x12],EAX
1010:342e  668946f8         MOV dword ptr [BP + -0x8],EAX
1010:3432  8bf8             MOV DI,AX
1010:3434  807eff02         CMP byte ptr [BP + -0x1],0x2
1010:3438  750d             JNZ 0x1010:3447
1010:343a  8bc6             MOV AX,SI
1010:343c  8b5608           MOV DX,word ptr [BP + 0x8]
1010:343f  05a203           ADD AX,0x3a2
1010:3442  8bf8             MOV DI,AX
1010:3444  8956fa           MOV word ptr [BP + -0x6],DX
LAB_1010_3447:
1010:3447  807eff00         CMP byte ptr [BP + -0x1],0x0
1010:344b  750d             JNZ 0x1010:345a
1010:344d  8bc6             MOV AX,SI
1010:344f  8b5608           MOV DX,word ptr [BP + 0x8]
1010:3452  059603           ADD AX,0x396
1010:3455  8bf8             MOV DI,AX
1010:3457  8956fa           MOV word ptr [BP + -0x6],DX
LAB_1010_345a:
1010:345a  807eff01         CMP byte ptr [BP + -0x1],0x1
1010:345e  750d             JNZ 0x1010:346d
1010:3460  8bc6             MOV AX,SI
1010:3462  8b5608           MOV DX,word ptr [BP + 0x8]
1010:3465  05ae03           ADD AX,0x3ae
1010:3468  8bf8             MOV DI,AX
1010:346a  8956fa           MOV word ptr [BP + -0x6],DX
LAB_1010_346d:
1010:346d  8b46fa           MOV AX,word ptr [BP + -0x6]
1010:3470  0bc7             OR AX,DI
1010:3472  7462             JZ 0x1010:34d6
1010:3474  897ef8           MOV word ptr [BP + -0x8],DI
1010:3477  ff76fa           PUSH word ptr [BP + -0x6]
1010:347a  57               PUSH DI
1010:347b  9a1c731010       CALLF 0x1010:731c
1010:3480  8946ee           MOV word ptr [BP + -0x12],AX
1010:3483  8956f0           MOV word ptr [BP + -0x10],DX
1010:3486  8bc2             MOV AX,DX
1010:3488  0b46ee           OR AX,word ptr [BP + -0x12]
1010:348b  7449             JZ 0x1010:34d6
1010:348d  8b7ef8           MOV DI,word ptr [BP + -0x8]
1010:3490  8b76f2           MOV SI,word ptr [BP + -0xe]
LAB_1010_3493:
1010:3493  8bc6             MOV AX,SI
1010:3495  8b56f4           MOV DX,word ptr [BP + -0xc]
1010:3498  050400           ADD AX,0x4
1010:349b  52               PUSH DX
1010:349c  50               PUSH AX
1010:349d  66ff76ee         PUSH dword ptr [BP + -0x12]
1010:34a1  ff76fa           PUSH word ptr [BP + -0x6]
1010:34a4  57               PUSH DI
1010:34a5  9a58771010       CALLF 0x1010:7758
1010:34aa  8946fc           MOV word ptr [BP + -0x4],AX
1010:34ad  8956fe           MOV word ptr [BP + -0x2],DX
1010:34b0  050400           ADD AX,0x4
1010:34b3  52               PUSH DX
1010:34b4  50               PUSH AX
1010:34b5  9a52120010       CALLF 0x1000:1252
1010:34ba  83c408           ADD SP,0x8
1010:34bd  0bc0             OR AX,AX
1010:34bf  742f             JZ 0x1010:34f0
1010:34c1  8d46ee           LEA AX,[BP + -0x12]
1010:34c4  16               PUSH SS
1010:34c5  50               PUSH AX
1010:34c6  ff76fa           PUSH word ptr [BP + -0x6]
1010:34c9  57               PUSH DI
1010:34ca  9a7a731010       CALLF 0x1010:737a
1010:34cf  66837eee00       CMP dword ptr [BP + -0x12],0x0
1010:34d4  75bd             JNZ 0x1010:3493
LAB_1010_34d6:
1010:34d6  33c0             XOR AX,AX
1010:34d8  99               CWD
LAB_1010_34d9:
1010:34d9  8bd8             MOV BX,AX
1010:34db  8956fa           MOV word ptr [BP + -0x6],DX
1010:34de  8bc2             MOV AX,DX
1010:34e0  8bf3             MOV SI,BX
1010:34e2  8ec2             MOV ES,DX
1010:34e4  0bc3             OR AX,BX
1010:34e6  7510             JNZ 0x1010:34f8
1010:34e8  b006             MOV AL,0x6
1010:34ea  8846f7           MOV byte ptr [BP + -0x9],AL
1010:34ed  eb1b             JMP 0x1010:350a
LAB_1010_34f0:
1010:34f0  8b46fc           MOV AX,word ptr [BP + -0x4]
1010:34f3  8b56fe           MOV DX,word ptr [BP + -0x2]
1010:34f6  ebe1             JMP 0x1010:34d9
LAB_1010_34f8:
1010:34f8  268a4420         MOV AL,byte ptr ES:[SI + 0x20]
1010:34fc  8846f7           MOV byte ptr [BP + -0x9],AL
1010:34ff  268a4421         MOV AL,byte ptr ES:[SI + 0x21]
1010:3503  8846f6           MOV byte ptr [BP + -0xa],AL
1010:3506  268a4420         MOV AL,byte ptr ES:[SI + 0x20]
LAB_1010_350a:
1010:350a  8846ff           MOV byte ptr [BP + -0x1],AL
1010:350d  3c06             CMP AL,0x6
1010:350f  0f85e300         JNZ 0x1010:35f6
1010:3513  c45e06           LES BX,[BP + 0x6]
1010:3516  2680bf5d0201     CMP byte ptr ES:[BX + 0x25d],0x1
1010:351c  7530             JNZ 0x1010:354e
1010:351e  8b5ef2           MOV BX,word ptr [BP + -0xe]
1010:3521  8b4ef4           MOV CX,word ptr [BP + -0xc]
1010:3524  83c304           ADD BX,0x4
1010:3527  8bfb             MOV DI,BX
1010:3529  8ec1             MOV ES,CX
1010:352b  1e               PUSH DS
1010:352c  c57612           LDS SI,[BP + 0x12]
1010:352f  b9ffff           MOV CX,0xffff
1010:3532  33c0             XOR AX,AX
1010:3534  f2ae             SCASB.REPNE ES:DI
1010:3536  f7d1             NOT CX
1010:3538  2bf9             SUB DI,CX
1010:353a  87fe             XCHG SI,DI
1010:353c  1e               PUSH DS
1010:353d  06               PUSH ES
1010:353e  1f               POP DS
1010:353f  07               POP ES
1010:3540  d1e9             SHR CX,0x1
1010:3542  f3a5             MOVSW.REP ES:DI,SI
1010:3544  13c9             ADC CX,CX
1010:3546  f3a4             MOVSB.REP ES:DI,SI
1010:3548  1f               POP DS
1010:3549  16               PUSH SS
1010:354a  e98700           JMP 0x1010:35d4
LAB_1010_354e:
1010:354e  16               PUSH SS
1010:354f  1f               POP DS
1010:3550  66ff7612         PUSH dword ptr [BP + 0x12]
1010:3554  8b46f2           MOV AX,word ptr [BP + -0xe]
1010:3557  8b56f4           MOV DX,word ptr [BP + -0xc]
1010:355a  050400           ADD AX,0x4
1010:355d  52               PUSH DX
1010:355e  50               PUSH AX
1010:355f  6626ffb7ba03     PUSH dword ptr ES:[BX + 0x3ba]
1010:3565  8bf0             MOV SI,AX
1010:3567  8bfa             MOV DI,DX
1010:3569  9a1a821010       CALLF 0x1010:821a
1010:356e  bbac39           MOV BX,0x39ac
1010:3571  b80810           MOV AX,0x1008
1010:3574  895eea           MOV word ptr [BP + -0x16],BX
1010:3577  8946ec           MOV word ptr [BP + -0x14],AX
1010:357a  57               PUSH DI
1010:357b  56               PUSH SI
1010:357c  c47eea           LES DI,[BP + -0x16]
1010:357f  1e               PUSH DS
1010:3580  c57612           LDS SI,[BP + 0x12]
1010:3583  b9ffff           MOV CX,0xffff
1010:3586  33c0             XOR AX,AX
1010:3588  f2ae             SCASB.REPNE ES:DI
1010:358a  f7d1             NOT CX
1010:358c  2bf9             SUB DI,CX
1010:358e  8bd9             MOV BX,CX
1010:3590  87fe             XCHG SI,DI
1010:3592  1e               PUSH DS
1010:3593  06               PUSH ES
1010:3594  1f               POP DS
1010:3595  07               POP ES
1010:3596  b9ffff           MOV CX,0xffff
1010:3599  f2ae             SCASB.REPNE ES:DI
1010:359b  4f               DEC DI
1010:359c  8bcb             MOV CX,BX
1010:359e  d1e9             SHR CX,0x1
1010:35a0  f3a5             MOVSW.REP ES:DI,SI
1010:35a2  13c9             ADC CX,CX
1010:35a4  f3a4             MOVSB.REP ES:DI,SI
1010:35a6  1f               POP DS
1010:35a7  5e               POP SI
1010:35a8  5f               POP DI
1010:35a9  8bcf             MOV CX,DI
1010:35ab  8bfe             MOV DI,SI
1010:35ad  8ec1             MOV ES,CX
1010:35af  1e               PUSH DS
1010:35b0  c57612           LDS SI,[BP + 0x12]
1010:35b3  b9ffff           MOV CX,0xffff
1010:35b6  f2ae             SCASB.REPNE ES:DI
1010:35b8  f7d1             NOT CX
1010:35ba  2bf9             SUB DI,CX
1010:35bc  8bd9             MOV BX,CX
1010:35be  87fe             XCHG SI,DI
1010:35c0  1e               PUSH DS
1010:35c1  06               PUSH ES
1010:35c2  1f               POP DS
1010:35c3  07               POP ES
1010:35c4  b9ffff           MOV CX,0xffff
1010:35c7  f2ae             SCASB.REPNE ES:DI
1010:35c9  4f               DEC DI
1010:35ca  8bcb             MOV CX,BX
1010:35cc  d1e9             SHR CX,0x1
1010:35ce  f3a5             MOVSW.REP ES:DI,SI
1010:35d0  13c9             ADC CX,CX
1010:35d2  f3a4             MOVSB.REP ES:DI,SI
LAB_1010_35d4:
1010:35d4  1f               POP DS
1010:35d5  8b4606           MOV AX,word ptr [BP + 0x6]
1010:35d8  8b5608           MOV DX,word ptr [BP + 0x8]
1010:35db  057803           ADD AX,0x378
1010:35de  52               PUSH DX
1010:35df  50               PUSH AX
1010:35e0  8b4606           MOV AX,word ptr [BP + 0x6]
1010:35e3  058003           ADD AX,0x380
1010:35e6  52               PUSH DX
1010:35e7  50               PUSH AX
1010:35e8  9a7a731010       CALLF 0x1010:737a
1010:35ed  b002             MOV AL,0x2
1010:35ef  5e               POP SI
1010:35f0  5f               POP DI
1010:35f1  c9               LEAVE
1010:35f2  ca1000           RETF 0x10
LAB_1010_35f6:
1010:35f6  16               PUSH SS
1010:35f7  1f               POP DS
1010:35f8  807ef700         CMP byte ptr [BP + -0x9],0x0
1010:35fc  7514             JNZ 0x1010:3612
1010:35fe  668b46f2         MOV EAX,dword ptr [BP + -0xe]
1010:3602  050400           ADD AX,0x4
1010:3605  6650             PUSH EAX
1010:3607  6a01             PUSH 0x1
1010:3609  66ff7606         PUSH dword ptr [BP + 0x6]
1010:360d  9a68471010       CALLF 0x1010:4768
LAB_1010_3612:
1010:3612  8b4606           MOV AX,word ptr [BP + 0x6]
1010:3615  8b5608           MOV DX,word ptr [BP + 0x8]
1010:3618  057803           ADD AX,0x378
1010:361b  52               PUSH DX
1010:361c  50               PUSH AX
1010:361d  8b4606           MOV AX,word ptr [BP + 0x6]
1010:3620  058003           ADD AX,0x380
1010:3623  52               PUSH DX
1010:3624  50               PUSH AX
1010:3625  9a7a731010       CALLF 0x1010:737a
1010:362a  b004             MOV AL,0x4
1010:362c  5e               POP SI
1010:362d  5f               POP DI
1010:362e  c9               LEAVE
1010:362f  ca1000           RETF 0x10
LAB_1010_3632:
1010:3632  b005             MOV AL,0x5
1010:3634  5e               POP SI
1010:3635  5f               POP DI
1010:3636  c9               LEAVE
1010:3637  ca1000           RETF 0x10

; ==== assetmgr_Find ====
1010:363a  c8100000         ENTER 0x10,0x0
1010:363e  57               PUSH DI
1010:363f  56               PUSH SI
1010:3640  8b7606           MOV SI,word ptr [BP + 0x6]
1010:3643  66c746f000000000 MOV dword ptr [BP + -0x10],0x0
1010:364b  66ff760a         PUSH dword ptr [BP + 0xa]
1010:364f  8e4608           MOV ES,word ptr [BP + 0x8]
1010:3652  6626ffb4ba03     PUSH dword ptr ES:[SI + 0x3ba]
1010:3658  9ae0851010       CALLF 0x1010:85e0
1010:365d  2ae4             SUB AH,AH
1010:365f  0bc0             OR AX,AX
1010:3661  0f848900         JZ 0x1010:36ee
1010:3665  48               DEC AX
1010:3666  0f849200         JZ 0x1010:36fc
1010:366a  48               DEC AX
1010:366b  0f849b00         JZ 0x1010:370a
1010:366f  8e4608           MOV ES,word ptr [BP + 0x8]
1010:3672  26c6845c0200     MOV byte ptr ES:[SI + 0x25c],0x0
1010:3678  26c45c08         LES BX,ES:[SI + 0x8]
1010:367c  6626ff7718       PUSH dword ptr ES:[BX + 0x18]
1010:3681  9aa6971010       CALLF 0x1010:97a6
1010:3686  8e4608           MOV ES,word ptr [BP + 0x8]
1010:3689  6626837c0e00     CMP dword ptr ES:[SI + 0xe],0x0
1010:368f  7431             JZ 0x1010:36c2
1010:3691  26ff740c         PUSH word ptr ES:[SI + 0xc]
1010:3695  9a2800f012       CALLF 0x12f0:0028
1010:369a  8e4608           MOV ES,word ptr [BP + 0x8]
1010:369d  26ff740c         PUSH word ptr ES:[SI + 0xc]
1010:36a1  9a2000f012       CALLF 0x12f0:0020
1010:36a6  8e4608           MOV ES,word ptr [BP + 0x8]
1010:36a9  26c7440c0000     MOV word ptr ES:[SI + 0xc],0x0
1010:36af  662bc0           SUB EAX,EAX
1010:36b2  662689440e       MOV dword ptr ES:[SI + 0xe],EAX
1010:36b7  6626894412       MOV dword ptr ES:[SI + 0x12],EAX
1010:36bc  26c6845c0202     MOV byte ptr ES:[SI + 0x25c],0x2
LAB_1010_36c2:
1010:36c2  b8da6d           MOV AX,0x6dda
1010:36c5  b91010           MOV CX,0x1010
1010:36c8  0bc8             OR CX,AX
1010:36ca  0f84c200         JZ 0x1010:3790
1010:36ce  681010           PUSH 0x1010
1010:36d1  50               PUSH AX
1010:36d2  8e4608           MOV ES,word ptr [BP + 0x8]
1010:36d5  26c45c08         LES BX,ES:[SI + 0x8]
1010:36d9  6626ff7714       PUSH dword ptr ES:[BX + 0x14]
1010:36de  26c45f14         LES BX,ES:[BX + 0x14]
1010:36e2  26c41f           LES BX,ES:[BX]
1010:36e5  26ff9fec00       CALLF [BX + 0xec]
1010:36ea  e9a300           JMP 0x1010:3790
LAB_1010_36ee:
1010:36ee  8b7e06           MOV DI,word ptr [BP + 0x6]
1010:36f1  8bc7             MOV AX,DI
1010:36f3  8b5608           MOV DX,word ptr [BP + 0x8]
1010:36f6  059603           ADD AX,0x396
1010:36f9  eb1a             JMP 0x1010:3715
LAB_1010_36fc:
1010:36fc  8b7e06           MOV DI,word ptr [BP + 0x6]
1010:36ff  8bc7             MOV AX,DI
1010:3701  8b5608           MOV DX,word ptr [BP + 0x8]
1010:3704  05ae03           ADD AX,0x3ae
1010:3707  eb0c             JMP 0x1010:3715
LAB_1010_370a:
1010:370a  8b7e06           MOV DI,word ptr [BP + 0x6]
1010:370d  8bc7             MOV AX,DI
1010:370f  8b5608           MOV DX,word ptr [BP + 0x8]
1010:3712  05a203           ADD AX,0x3a2
LAB_1010_3715:
1010:3715  8bf0             MOV SI,AX
1010:3717  8956fa           MOV word ptr [BP + -0x6],DX
1010:371a  52               PUSH DX
1010:371b  50               PUSH AX
1010:371c  9a1c731010       CALLF 0x1010:731c
1010:3721  8946f0           MOV word ptr [BP + -0x10],AX
1010:3724  8956f2           MOV word ptr [BP + -0xe],DX
1010:3727  8976f8           MOV word ptr [BP + -0x8],SI
LAB_1010_372a:
1010:372a  8b46f2           MOV AX,word ptr [BP + -0xe]
1010:372d  0b46f0           OR AX,word ptr [BP + -0x10]
1010:3730  745e             JZ 0x1010:3790
1010:3732  66ff76f0         PUSH dword ptr [BP + -0x10]
1010:3736  ff76fa           PUSH word ptr [BP + -0x6]
1010:3739  56               PUSH SI
1010:373a  9a58771010       CALLF 0x1010:7758
1010:373f  8bf8             MOV DI,AX
1010:3741  8956fe           MOV word ptr [BP + -0x2],DX
1010:3744  668b46f0         MOV EAX,dword ptr [BP + -0x10]
1010:3748  668946f4         MOV dword ptr [BP + -0xc],EAX
1010:374c  8d46f0           LEA AX,[BP + -0x10]
1010:374f  16               PUSH SS
1010:3750  50               PUSH AX
1010:3751  ff76fa           PUSH word ptr [BP + -0x6]
1010:3754  56               PUSH SI
1010:3755  9a7a731010       CALLF 0x1010:737a
1010:375a  66ff760a         PUSH dword ptr [BP + 0xa]
1010:375e  8d4504           LEA AX,[DI + 0x4]
1010:3761  ff76fe           PUSH word ptr [BP + -0x2]
1010:3764  50               PUSH AX
1010:3765  9a52120010       CALLF 0x1000:1252
1010:376a  83c408           ADD SP,0x8
1010:376d  0bc0             OR AX,AX
1010:376f  75b9             JNZ 0x1010:372a
1010:3771  66ff76f4         PUSH dword ptr [BP + -0xc]
1010:3775  ff76fa           PUSH word ptr [BP + -0x6]
1010:3778  56               PUSH SI
1010:3779  9a92771010       CALLF 0x1010:7792
1010:377e  66ff7606         PUSH dword ptr [BP + 0x6]
1010:3782  9a26521010       CALLF 0x1010:5226
1010:3787  b001             MOV AL,0x1
1010:3789  5e               POP SI
1010:378a  5f               POP DI
1010:378b  c9               LEAVE
1010:378c  ca0800           RETF 0x8
LAB_1010_3790:
1010:3790  32c0             XOR AL,AL
1010:3792  5e               POP SI
1010:3793  5f               POP DI
1010:3794  c9               LEAVE
1010:3795  ca0800           RETF 0x8

; ==== assetmgr_UpdateLoads ====
1010:3798  c8120000         ENTER 0x12,0x0
1010:379c  57               PUSH DI
1010:379d  56               PUSH SI
1010:379e  662bc0           SUB EAX,EAX
1010:37a1  668946ee         MOV dword ptr [BP + -0x12],EAX
1010:37a5  99               CWD
1010:37a6  8bf8             MOV DI,AX
1010:37a8  8956f4           MOV word ptr [BP + -0xc],DX
1010:37ab  c646f701         MOV byte ptr [BP + -0x9],0x1
LAB_1010_37af:
1010:37af  8a46f7           MOV AL,byte ptr [BP + -0x9]
1010:37b2  2ae4             SUB AH,AH
1010:37b4  48               DEC AX
1010:37b5  7409             JZ 0x1010:37c0
1010:37b7  48               DEC AX
1010:37b8  7410             JZ 0x1010:37ca
1010:37ba  48               DEC AX
1010:37bb  7417             JZ 0x1010:37d4
1010:37bd  eb24             JMP 0x1010:37e3
LAB_1010_37c0:
1010:37c0  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:37c3  8d879603         LEA AX,[BX + 0x396]
1010:37c7  eb12             JMP 0x1010:37db
LAB_1010_37ca:
1010:37ca  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:37cd  8d87ae03         LEA AX,[BX + 0x3ae]
1010:37d1  eb08             JMP 0x1010:37db
LAB_1010_37d4:
1010:37d4  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:37d7  8d87a203         LEA AX,[BX + 0x3a2]
LAB_1010_37db:
1010:37db  8b4e08           MOV CX,word ptr [BP + 0x8]
1010:37de  8bf8             MOV DI,AX
1010:37e0  894ef4           MOV word ptr [BP + -0xc],CX
LAB_1010_37e3:
1010:37e3  ff76f4           PUSH word ptr [BP + -0xc]
1010:37e6  57               PUSH DI
1010:37e7  9a1c731010       CALLF 0x1010:731c
1010:37ec  8946ee           MOV word ptr [BP + -0x12],AX
1010:37ef  8956f0           MOV word ptr [BP + -0x10],DX
1010:37f2  8bc2             MOV AX,DX
1010:37f4  0b46ee           OR AX,word ptr [BP + -0x12]
1010:37f7  7457             JZ 0x1010:3850
1010:37f9  897ef2           MOV word ptr [BP + -0xe],DI
LAB_1010_37fc:
1010:37fc  66ff76ee         PUSH dword ptr [BP + -0x12]
1010:3800  ff76f4           PUSH word ptr [BP + -0xc]
1010:3803  57               PUSH DI
1010:3804  9a58771010       CALLF 0x1010:7758
1010:3809  8bf0             MOV SI,AX
1010:380b  8956fe           MOV word ptr [BP + -0x2],DX
1010:380e  668b46ee         MOV EAX,dword ptr [BP + -0x12]
1010:3812  668946f8         MOV dword ptr [BP + -0x8],EAX
1010:3816  8d46ee           LEA AX,[BP + -0x12]
1010:3819  16               PUSH SS
1010:381a  50               PUSH AX
1010:381b  ff76f4           PUSH word ptr [BP + -0xc]
1010:381e  57               PUSH DI
1010:381f  9a7a731010       CALLF 0x1010:737a
1010:3824  8e46fe           MOV ES,word ptr [BP + -0x2]
1010:3827  26807c2000       CMP byte ptr ES:[SI + 0x20],0x0
1010:382c  751b             JNZ 0x1010:3849
1010:382e  26807c2203       CMP byte ptr ES:[SI + 0x22],0x3
1010:3833  7307             JNC 0x1010:383c
1010:3835  26fe4422         INC byte ptr ES:[SI + 0x22]
1010:3839  eb0e             JMP 0x1010:3849
LAB_1010_383c:
1010:383c  66ff76f8         PUSH dword ptr [BP + -0x8]
1010:3840  ff76f4           PUSH word ptr [BP + -0xc]
1010:3843  57               PUSH DI
1010:3844  9a92771010       CALLF 0x1010:7792
LAB_1010_3849:
1010:3849  66837eee00       CMP dword ptr [BP + -0x12],0x0
1010:384e  75ac             JNZ 0x1010:37fc
LAB_1010_3850:
1010:3850  8046f702         ADD byte ptr [BP + -0x9],0x2
1010:3854  807ef704         CMP byte ptr [BP + -0x9],0x4
1010:3858  0f8253ff         JC 0x1010:37af
1010:385c  b80100           MOV AX,0x1
1010:385f  5e               POP SI
1010:3860  5f               POP DI
1010:3861  c9               LEAVE
1010:3862  ca0400           RETF 0x4

; ==== assetmgr_EvictIfNeeded ====
1010:3866  c8140000         ENTER 0x14,0x0
1010:386a  57               PUSH DI
1010:386b  56               PUSH SI
1010:386c  662bc0           SUB EAX,EAX
1010:386f  668946ec         MOV dword ptr [BP + -0x14],EAX
1010:3873  99               CWD
1010:3874  8bf8             MOV DI,AX
1010:3876  8956f4           MOV word ptr [BP + -0xc],DX
1010:3879  8946fe           MOV word ptr [BP + -0x2],AX
1010:387c  8946fc           MOV word ptr [BP + -0x4],AX
1010:387f  c646f701         MOV byte ptr [BP + -0x9],0x1
1010:3883  8946f0           MOV word ptr [BP + -0x10],AX
1010:3886  eb11             JMP 0x1010:3899
LAB_1010_3888:
1010:3888  837ef000         CMP word ptr [BP + -0x10],0x0
1010:388c  0f84c200         JZ 0x1010:3952
1010:3890  c646f701         MOV byte ptr [BP + -0x9],0x1
1010:3894  c746f00000       MOV word ptr [BP + -0x10],0x0
LAB_1010_3899:
1010:3899  807ef704         CMP byte ptr [BP + -0x9],0x4
1010:389d  74e9             JZ 0x1010:3888
1010:389f  8a46f7           MOV AL,byte ptr [BP + -0x9]
1010:38a2  2ae4             SUB AH,AH
1010:38a4  48               DEC AX
1010:38a5  7409             JZ 0x1010:38b0
1010:38a7  48               DEC AX
1010:38a8  7410             JZ 0x1010:38ba
1010:38aa  48               DEC AX
1010:38ab  7417             JZ 0x1010:38c4
1010:38ad  eb24             JMP 0x1010:38d3
LAB_1010_38b0:
1010:38b0  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:38b3  8d879603         LEA AX,[BX + 0x396]
1010:38b7  eb12             JMP 0x1010:38cb
LAB_1010_38ba:
1010:38ba  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:38bd  8d87ae03         LEA AX,[BX + 0x3ae]
1010:38c1  eb08             JMP 0x1010:38cb
LAB_1010_38c4:
1010:38c4  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:38c7  8d87a203         LEA AX,[BX + 0x3a2]
LAB_1010_38cb:
1010:38cb  8b4e08           MOV CX,word ptr [BP + 0x8]
1010:38ce  8bf8             MOV DI,AX
1010:38d0  894ef4           MOV word ptr [BP + -0xc],CX
LAB_1010_38d3:
1010:38d3  fe46f7           INC byte ptr [BP + -0x9]
1010:38d6  ff76f4           PUSH word ptr [BP + -0xc]
1010:38d9  57               PUSH DI
1010:38da  9a1c731010       CALLF 0x1010:731c
1010:38df  8946ec           MOV word ptr [BP + -0x14],AX
1010:38e2  8956ee           MOV word ptr [BP + -0x12],DX
1010:38e5  8bc2             MOV AX,DX
1010:38e7  0b46ec           OR AX,word ptr [BP + -0x14]
1010:38ea  74ad             JZ 0x1010:3899
1010:38ec  897ef2           MOV word ptr [BP + -0xe],DI
LAB_1010_38ef:
1010:38ef  66ff76ec         PUSH dword ptr [BP + -0x14]
1010:38f3  ff76f4           PUSH word ptr [BP + -0xc]
1010:38f6  57               PUSH DI
1010:38f7  9a58771010       CALLF 0x1010:7758
1010:38fc  8bf0             MOV SI,AX
1010:38fe  8956fa           MOV word ptr [BP + -0x6],DX
1010:3901  668b46ec         MOV EAX,dword ptr [BP + -0x14]
1010:3905  668946fc         MOV dword ptr [BP + -0x4],EAX
1010:3909  8d46ec           LEA AX,[BP + -0x14]
1010:390c  16               PUSH SS
1010:390d  50               PUSH AX
1010:390e  ff76f4           PUSH word ptr [BP + -0xc]
1010:3911  57               PUSH DI
1010:3912  9a7a731010       CALLF 0x1010:737a
1010:3917  8e46fa           MOV ES,word ptr [BP + -0x6]
1010:391a  26807c2000       CMP byte ptr ES:[SI + 0x20],0x0
1010:391f  7526             JNZ 0x1010:3947
1010:3921  66ff76fc         PUSH dword ptr [BP + -0x4]
1010:3925  ff76f4           PUSH word ptr [BP + -0xc]
1010:3928  57               PUSH DI
1010:3929  9a92771010       CALLF 0x1010:7792
1010:392e  8b460a           MOV AX,word ptr [BP + 0xa]
1010:3931  8b560c           MOV DX,word ptr [BP + 0xc]
1010:3934  80c404           ADD AH,0x4
1010:3937  83d200           ADC DX,0x0
1010:393a  c746f00100       MOV word ptr [BP + -0x10],0x1
1010:393f  66c746ec00000000 MOV dword ptr [BP + -0x14],0x0
LAB_1010_3947:
1010:3947  66837eec00       CMP dword ptr [BP + -0x14],0x0
1010:394c  75a1             JNZ 0x1010:38ef
1010:394e  e948ff           JMP 0x1010:3899
LAB_1010_3952:
1010:3952  33c0             XOR AX,AX
1010:3954  99               CWD
1010:3955  5e               POP SI
1010:3956  5f               POP DI
1010:3957  c9               LEAVE
1010:3958  ca0800           RETF 0x8

; ==== assetmgr_PurgeFlagged ====
1010:395c  c80c0000         ENTER 0xc,0x0
1010:3960  57               PUSH DI
1010:3961  56               PUSH SI
1010:3962  8b7e06           MOV DI,word ptr [BP + 0x6]
1010:3965  8bc7             MOV AX,DI
1010:3967  8b5608           MOV DX,word ptr [BP + 0x8]
1010:396a  05a203           ADD AX,0x3a2
1010:396d  8bf0             MOV SI,AX
1010:396f  8956fa           MOV word ptr [BP + -0x6],DX
1010:3972  52               PUSH DX
1010:3973  50               PUSH AX
1010:3974  9a1c731010       CALLF 0x1010:731c
1010:3979  8946f4           MOV word ptr [BP + -0xc],AX
1010:397c  8956f6           MOV word ptr [BP + -0xa],DX
1010:397f  8bc2             MOV AX,DX
1010:3981  0b46f4           OR AX,word ptr [BP + -0xc]
1010:3984  7445             JZ 0x1010:39cb
1010:3986  8976f8           MOV word ptr [BP + -0x8],SI
LAB_1010_3989:
1010:3989  66ff76f4         PUSH dword ptr [BP + -0xc]
1010:398d  ff76fa           PUSH word ptr [BP + -0x6]
1010:3990  56               PUSH SI
1010:3991  9a58771010       CALLF 0x1010:7758
1010:3996  8946fc           MOV word ptr [BP + -0x4],AX
1010:3999  8956fe           MOV word ptr [BP + -0x2],DX
1010:399c  8d46f4           LEA AX,[BP + -0xc]
1010:399f  16               PUSH SS
1010:39a0  50               PUSH AX
1010:39a1  ff76fa           PUSH word ptr [BP + -0x6]
1010:39a4  56               PUSH SI
1010:39a5  9a7a731010       CALLF 0x1010:737a
1010:39aa  c45efc           LES BX,[BP + -0x4]
1010:39ad  26807f2001       CMP byte ptr ES:[BX + 0x20],0x1
1010:39b2  7510             JNZ 0x1010:39c4
1010:39b4  8d4704           LEA AX,[BX + 0x4]
1010:39b7  06               PUSH ES
1010:39b8  50               PUSH AX
1010:39b9  6a00             PUSH 0x0
1010:39bb  ff7608           PUSH word ptr [BP + 0x8]
1010:39be  57               PUSH DI
1010:39bf  9a68471010       CALLF 0x1010:4768
LAB_1010_39c4:
1010:39c4  66837ef400       CMP dword ptr [BP + -0xc],0x0
1010:39c9  75be             JNZ 0x1010:3989
LAB_1010_39cb:
1010:39cb  66c746f400000000 MOV dword ptr [BP + -0xc],0x0
1010:39d3  8bc7             MOV AX,DI
1010:39d5  8b5608           MOV DX,word ptr [BP + 0x8]
1010:39d8  059603           ADD AX,0x396
1010:39db  8bf0             MOV SI,AX
1010:39dd  8956fa           MOV word ptr [BP + -0x6],DX
1010:39e0  52               PUSH DX
1010:39e1  50               PUSH AX
1010:39e2  9a1c731010       CALLF 0x1010:731c
1010:39e7  8946f4           MOV word ptr [BP + -0xc],AX
1010:39ea  8956f6           MOV word ptr [BP + -0xa],DX
1010:39ed  8bc2             MOV AX,DX
1010:39ef  0b46f4           OR AX,word ptr [BP + -0xc]
1010:39f2  7445             JZ 0x1010:3a39
1010:39f4  8976f8           MOV word ptr [BP + -0x8],SI
LAB_1010_39f7:
1010:39f7  66ff76f4         PUSH dword ptr [BP + -0xc]
1010:39fb  ff76fa           PUSH word ptr [BP + -0x6]
1010:39fe  56               PUSH SI
1010:39ff  9a58771010       CALLF 0x1010:7758
1010:3a04  8946fc           MOV word ptr [BP + -0x4],AX
1010:3a07  8956fe           MOV word ptr [BP + -0x2],DX
1010:3a0a  8d46f4           LEA AX,[BP + -0xc]
1010:3a0d  16               PUSH SS
1010:3a0e  50               PUSH AX
1010:3a0f  ff76fa           PUSH word ptr [BP + -0x6]
1010:3a12  56               PUSH SI
1010:3a13  9a7a731010       CALLF 0x1010:737a
1010:3a18  c45efc           LES BX,[BP + -0x4]
1010:3a1b  26807f2001       CMP byte ptr ES:[BX + 0x20],0x1
1010:3a20  7510             JNZ 0x1010:3a32
1010:3a22  8d4704           LEA AX,[BX + 0x4]
1010:3a25  06               PUSH ES
1010:3a26  50               PUSH AX
1010:3a27  6a00             PUSH 0x0
1010:3a29  ff7608           PUSH word ptr [BP + 0x8]
1010:3a2c  57               PUSH DI
1010:3a2d  9a68471010       CALLF 0x1010:4768
LAB_1010_3a32:
1010:3a32  66837ef400       CMP dword ptr [BP + -0xc],0x0
1010:3a37  75be             JNZ 0x1010:39f7
LAB_1010_3a39:
1010:3a39  66c746f400000000 MOV dword ptr [BP + -0xc],0x0
1010:3a41  8bc7             MOV AX,DI
1010:3a43  8b5608           MOV DX,word ptr [BP + 0x8]
1010:3a46  05ae03           ADD AX,0x3ae
1010:3a49  8bf0             MOV SI,AX
1010:3a4b  8956fa           MOV word ptr [BP + -0x6],DX
1010:3a4e  52               PUSH DX
1010:3a4f  50               PUSH AX
1010:3a50  9a1c731010       CALLF 0x1010:731c
1010:3a55  8946f4           MOV word ptr [BP + -0xc],AX
1010:3a58  8956f6           MOV word ptr [BP + -0xa],DX
1010:3a5b  8bc2             MOV AX,DX
1010:3a5d  0b46f4           OR AX,word ptr [BP + -0xc]
1010:3a60  7445             JZ 0x1010:3aa7
1010:3a62  8976f8           MOV word ptr [BP + -0x8],SI
LAB_1010_3a65:
1010:3a65  66ff76f4         PUSH dword ptr [BP + -0xc]
1010:3a69  ff76fa           PUSH word ptr [BP + -0x6]
1010:3a6c  56               PUSH SI
1010:3a6d  9a58771010       CALLF 0x1010:7758
1010:3a72  8946fc           MOV word ptr [BP + -0x4],AX
1010:3a75  8956fe           MOV word ptr [BP + -0x2],DX
1010:3a78  8d46f4           LEA AX,[BP + -0xc]
1010:3a7b  16               PUSH SS
1010:3a7c  50               PUSH AX
1010:3a7d  ff76fa           PUSH word ptr [BP + -0x6]
1010:3a80  56               PUSH SI
1010:3a81  9a7a731010       CALLF 0x1010:737a
1010:3a86  c45efc           LES BX,[BP + -0x4]
1010:3a89  26807f2001       CMP byte ptr ES:[BX + 0x20],0x1
1010:3a8e  7510             JNZ 0x1010:3aa0
1010:3a90  8d4704           LEA AX,[BX + 0x4]
1010:3a93  06               PUSH ES
1010:3a94  50               PUSH AX
1010:3a95  6a00             PUSH 0x0
1010:3a97  ff7608           PUSH word ptr [BP + 0x8]
1010:3a9a  57               PUSH DI
1010:3a9b  9a68471010       CALLF 0x1010:4768
LAB_1010_3aa0:
1010:3aa0  66837ef400       CMP dword ptr [BP + -0xc],0x0
1010:3aa5  75be             JNZ 0x1010:3a65
LAB_1010_3aa7:
1010:3aa7  5e               POP SI
1010:3aa8  5f               POP DI
1010:3aa9  c9               LEAVE
1010:3aaa  ca0400           RETF 0x4

; ==== take_ClearCueList ====
1010:3aae  c8040000         ENTER 0x4,0x0
1010:3ab2  56               PUSH SI
1010:3ab3  8b7606           MOV SI,word ptr [BP + 0x6]
1010:3ab6  8bc6             MOV AX,SI
1010:3ab8  8b5608           MOV DX,word ptr [BP + 0x8]
1010:3abb  058003           ADD AX,0x380
1010:3abe  52               PUSH DX
1010:3abf  50               PUSH AX
1010:3ac0  9a1c731010       CALLF 0x1010:731c
1010:3ac5  0bd0             OR DX,AX
1010:3ac7  7422             JZ 0x1010:3aeb
LAB_1010_3ac9:
1010:3ac9  8bc6             MOV AX,SI
1010:3acb  8b5608           MOV DX,word ptr [BP + 0x8]
1010:3ace  058003           ADD AX,0x380
1010:3ad1  52               PUSH DX
1010:3ad2  50               PUSH AX
1010:3ad3  8946fc           MOV word ptr [BP + -0x4],AX
1010:3ad6  8956fe           MOV word ptr [BP + -0x2],DX
1010:3ad9  9a78771010       CALLF 0x1010:7778
1010:3ade  66ff76fc         PUSH dword ptr [BP + -0x4]
1010:3ae2  9a1c731010       CALLF 0x1010:731c
1010:3ae7  0bd0             OR DX,AX
1010:3ae9  75de             JNZ 0x1010:3ac9
LAB_1010_3aeb:
1010:3aeb  8e4608           MOV ES,word ptr [BP + 0x8]
1010:3aee  6626c784780300000000 MOV dword ptr ES:[SI + 0x378],0x0
1010:3af8  5e               POP SI
1010:3af9  c9               LEAVE
1010:3afa  ca0400           RETF 0x4

; ==== take_LoadTake ====
1010:3afe  c8ce0200         ENTER 0x2ce,0x0
1010:3b02  57               PUSH DI
1010:3b03  56               PUSH SI
1010:3b04  8d76e6           LEA SI,[BP + -0x1a]
1010:3b07  1e               PUSH DS
1010:3b08  c47e0a           LES DI,[BP + 0xa]
1010:3b0b  b9ffff           MOV CX,0xffff
1010:3b0e  33c0             XOR AX,AX
1010:3b10  f2ae             SCASB.REPNE ES:DI
1010:3b12  f7d1             NOT CX
1010:3b14  2bf9             SUB DI,CX
1010:3b16  87fe             XCHG SI,DI
1010:3b18  1e               PUSH DS
1010:3b19  06               PUSH ES
1010:3b1a  1f               POP DS
1010:3b1b  07               POP ES
1010:3b1c  d1e9             SHR CX,0x1
1010:3b1e  f3a5             MOVSW.REP ES:DI,SI
1010:3b20  13c9             ADC CX,CX
1010:3b22  f3a4             MOVSB.REP ES:DI,SI
1010:3b24  1f               POP DS
1010:3b25  8d46e6           LEA AX,[BP + -0x1a]
1010:3b28  8946fc           MOV word ptr [BP + -0x4],AX
1010:3b2b  8c56fe           MOV word ptr [BP + -0x2],SS
1010:3b2e  6a2e             PUSH 0x2e
1010:3b30  16               PUSH SS
1010:3b31  50               PUSH AX
1010:3b32  9afe120010       CALLF 0x1000:12fe
1010:3b37  83c406           ADD SP,0x6
1010:3b3a  0bd0             OR DX,AX
1010:3b3c  7530             JNZ 0x1010:3b6e
1010:3b3e  bbf86d           MOV BX,0x6df8
1010:3b41  b81010           MOV AX,0x1010
1010:3b44  8bfb             MOV DI,BX
1010:3b46  8d76e6           LEA SI,[BP + -0x1a]
1010:3b49  8ec0             MOV ES,AX
1010:3b4b  1e               PUSH DS
1010:3b4c  b9ffff           MOV CX,0xffff
1010:3b4f  33c0             XOR AX,AX
1010:3b51  f2ae             SCASB.REPNE ES:DI
1010:3b53  f7d1             NOT CX
1010:3b55  2bf9             SUB DI,CX
1010:3b57  51               PUSH CX
1010:3b58  87fe             XCHG SI,DI
1010:3b5a  1e               PUSH DS
1010:3b5b  06               PUSH ES
1010:3b5c  1f               POP DS
1010:3b5d  07               POP ES
1010:3b5e  b9ffff           MOV CX,0xffff
1010:3b61  f2ae             SCASB.REPNE ES:DI
1010:3b63  4f               DEC DI
1010:3b64  59               POP CX
1010:3b65  d1e9             SHR CX,0x1
1010:3b67  f3a5             MOVSW.REP ES:DI,SI
1010:3b69  13c9             ADC CX,CX
1010:3b6b  f3a4             MOVSB.REP ES:DI,SI
1010:3b6d  1f               POP DS
LAB_1010_3b6e:
1010:3b6e  8b7606           MOV SI,word ptr [BP + 0x6]
1010:3b71  8e4608           MOV ES,word ptr [BP + 0x8]
1010:3b74  662bc0           SUB EAX,EAX
1010:3b77  662689846c03     MOV dword ptr ES:[SI + 0x36c],EAX
1010:3b7d  662689847003     MOV dword ptr ES:[SI + 0x370],EAX
1010:3b83  662689847403     MOV dword ptr ES:[SI + 0x374],EAX
1010:3b89  39067402         CMP word ptr [0x274],AX
1010:3b8d  7436             JZ 0x1010:3bc5
1010:3b8f  50               PUSH AX
1010:3b90  50               PUSH AX
1010:3b91  8e4608           MOV ES,word ptr [BP + 0x8]
1010:3b94  6626ffb46c03     PUSH dword ptr ES:[SI + 0x36c]
1010:3b9a  681010           PUSH 0x1010
1010:3b9d  68fe6d           PUSH 0x6dfe
1010:3ba0  8d8642fe         LEA AX,[BP + 0xfe42]
1010:3ba4  16               PUSH SS
1010:3ba5  50               PUSH AX
1010:3ba6  9ac6070010       CALLF 0x1000:07c6
1010:3bab  83c410           ADD SP,0x10
1010:3bae  8d8642fe         LEA AX,[BP + 0xfe42]
1010:3bb2  16               PUSH SS
1010:3bb3  50               PUSH AX
1010:3bb4  8e4608           MOV ES,word ptr [BP + 0x8]
1010:3bb7  26c45c08         LES BX,ES:[SI + 0x8]
1010:3bbb  6626ff7708       PUSH dword ptr ES:[BX + 0x8]
1010:3bc0  9a94cf0810       CALLF 0x1008:cf94
LAB_1010_3bc5:
1010:3bc5  c746f40100       MOV word ptr [BP + -0xc],0x1
1010:3bca  8e4608           MOV ES,word ptr [BP + 0x8]
1010:3bcd  26c45c08         LES BX,ES:[SI + 0x8]
1010:3bd1  6626ff7708       PUSH dword ptr ES:[BX + 0x8]
1010:3bd6  9a78241010       CALLF 0x1010:2478
1010:3bdb  8846f7           MOV byte ptr [BP + -0x9],AL
1010:3bde  8d46e6           LEA AX,[BP + -0x1a]
1010:3be1  16               PUSH SS
1010:3be2  50               PUSH AX
1010:3be3  8e4608           MOV ES,word ptr [BP + 0x8]
1010:3be6  6626ffb4ba03     PUSH dword ptr ES:[SI + 0x3ba]
1010:3bec  9ae0851010       CALLF 0x1010:85e0
1010:3bf1  8846f6           MOV byte ptr [BP + -0xa],AL
1010:3bf4  8e4608           MOV ES,word ptr [BP + 0x8]
1010:3bf7  26c6845e0202     MOV byte ptr ES:[SI + 0x25e],0x2
1010:3bfd  662bc0           SUB EAX,EAX
1010:3c00  66268984b603     MOV dword ptr ES:[SI + 0x3b6],EAX
1010:3c06  50               PUSH AX
1010:3c07  26c45c08         LES BX,ES:[SI + 0x8]
1010:3c0b  6626ff7708       PUSH dword ptr ES:[BX + 0x8]
1010:3c10  9a90121010       CALLF 0x1010:1290
1010:3c15  8bc6             MOV AX,SI
1010:3c17  8b5608           MOV DX,word ptr [BP + 0x8]
1010:3c1a  053601           ADD AX,0x136
1010:3c1d  8946fc           MOV word ptr [BP + -0x4],AX
1010:3c20  8956fe           MOV word ptr [BP + -0x2],DX
1010:3c23  c746f81000       MOV word ptr [BP + -0x8],0x10
LAB_1010_3c28:
1010:3c28  c45efc           LES BX,[BP + -0x4]
1010:3c2b  26803f00         CMP byte ptr ES:[BX],0x0
1010:3c2f  7464             JZ 0x1010:3c95
1010:3c31  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:3c34  8b4e08           MOV CX,word ptr [BP + 0x8]
1010:3c37  81c31602         ADD BX,0x216
1010:3c3b  8bd1             MOV DX,CX
1010:3c3d  8bfb             MOV DI,BX
1010:3c3f  8ec1             MOV ES,CX
1010:3c41  1e               PUSH DS
1010:3c42  c576fc           LDS SI,[BP + -0x4]
1010:3c45  b9ffff           MOV CX,0xffff
1010:3c48  33c0             XOR AX,AX
1010:3c4a  f2ae             SCASB.REPNE ES:DI
1010:3c4c  f7d1             NOT CX
1010:3c4e  2bf9             SUB DI,CX
1010:3c50  f3a6             CMPSB.REPE ES:DI,SI
1010:3c52  7405             JZ 0x1010:3c59
1010:3c54  1bc0             SBB AX,AX
1010:3c56  1dffff           SBB AX,0xffff
LAB_1010_3c59:
1010:3c59  1f               POP DS
1010:3c5a  0bc0             OR AX,AX
1010:3c5c  7437             JZ 0x1010:3c95
1010:3c5e  66ff76fc         PUSH dword ptr [BP + -0x4]
1010:3c62  6a01             PUSH 0x1
1010:3c64  52               PUSH DX
1010:3c65  ff7606           PUSH word ptr [BP + 0x6]
1010:3c68  9a68471010       CALLF 0x1010:4768
1010:3c6d  bb0436           MOV BX,0x3604
1010:3c70  b80810           MOV AX,0x1008
1010:3c73  8bfb             MOV DI,BX
1010:3c75  8ec0             MOV ES,AX
1010:3c77  1e               PUSH DS
1010:3c78  c576fc           LDS SI,[BP + -0x4]
1010:3c7b  b9ffff           MOV CX,0xffff
1010:3c7e  33c0             XOR AX,AX
1010:3c80  f2ae             SCASB.REPNE ES:DI
1010:3c82  f7d1             NOT CX
1010:3c84  2bf9             SUB DI,CX
1010:3c86  87fe             XCHG SI,DI
1010:3c88  1e               PUSH DS
1010:3c89  06               PUSH ES
1010:3c8a  1f               POP DS
1010:3c8b  07               POP ES
1010:3c8c  d1e9             SHR CX,0x1
1010:3c8e  f3a5             MOVSW.REP ES:DI,SI
1010:3c90  13c9             ADC CX,CX
1010:3c92  f3a4             MOVSB.REP ES:DI,SI
1010:3c94  1f               POP DS
LAB_1010_3c95:
1010:3c95  8346fc0e         ADD word ptr [BP + -0x4],0xe
1010:3c99  ff4ef8           DEC word ptr [BP + -0x8]
1010:3c9c  758a             JNZ 0x1010:3c28
1010:3c9e  807ef702         CMP byte ptr [BP + -0x9],0x2
1010:3ca2  0f85b202         JNZ 0x1010:3f58
1010:3ca6  807ef604         CMP byte ptr [BP + -0xa],0x4
1010:3caa  744a             JZ 0x1010:3cf6
1010:3cac  833e700200       CMP word ptr [0x270],0x0
1010:3cb1  7507             JNZ 0x1010:3cba
1010:3cb3  833e740200       CMP word ptr [0x274],0x0
1010:3cb8  7414             JZ 0x1010:3cce
LAB_1010_3cba:
1010:3cba  6a00             PUSH 0x0
1010:3cbc  8d46e6           LEA AX,[BP + -0x1a]
1010:3cbf  16               PUSH SS
1010:3cc0  50               PUSH AX
1010:3cc1  681010           PUSH 0x1010
1010:3cc4  68366e           PUSH 0x6e36
1010:3cc7  6a00             PUSH 0x0
1010:3cc9  9aec00f012       CALLF 0x12f0:00ec
LAB_1010_3cce:
1010:3cce  bb446e           MOV BX,0x6e44
1010:3cd1  b81010           MOV AX,0x1010
1010:3cd4  8bfb             MOV DI,BX
1010:3cd6  8d76e6           LEA SI,[BP + -0x1a]
1010:3cd9  8ec0             MOV ES,AX
1010:3cdb  1e               PUSH DS
1010:3cdc  b9ffff           MOV CX,0xffff
1010:3cdf  33c0             XOR AX,AX
1010:3ce1  f2ae             SCASB.REPNE ES:DI
1010:3ce3  f7d1             NOT CX
1010:3ce5  2bf9             SUB DI,CX
1010:3ce7  87fe             XCHG SI,DI
1010:3ce9  1e               PUSH DS
1010:3cea  06               PUSH ES
1010:3ceb  1f               POP DS
1010:3cec  07               POP ES
1010:3ced  d1e9             SHR CX,0x1
1010:3cef  f3a5             MOVSW.REP ES:DI,SI
1010:3cf1  13c9             ADC CX,CX
1010:3cf3  f3a4             MOVSB.REP ES:DI,SI
1010:3cf5  1f               POP DS
LAB_1010_3cf6:
1010:3cf6  8d46e6           LEA AX,[BP + -0x1a]
1010:3cf9  16               PUSH SS
1010:3cfa  50               PUSH AX
1010:3cfb  8d46c6           LEA AX,[BP + -0x3a]
1010:3cfe  16               PUSH SS
1010:3cff  50               PUSH AX
1010:3d00  c45e06           LES BX,[BP + 0x6]
1010:3d03  6626ffb7ba03     PUSH dword ptr ES:[BX + 0x3ba]
1010:3d09  9a8e791010       CALLF 0x1010:798e
1010:3d0e  8946f4           MOV word ptr [BP + -0xc],AX
1010:3d11  8d7ec6           LEA DI,[BP + -0x3a]
1010:3d14  8cd1             MOV CX,SS
1010:3d16  8ec1             MOV ES,CX
1010:3d18  1e               PUSH DS
1010:3d19  c5760a           LDS SI,[BP + 0xa]
1010:3d1c  b9ffff           MOV CX,0xffff
1010:3d1f  33c0             XOR AX,AX
1010:3d21  f2ae             SCASB.REPNE ES:DI
1010:3d23  f7d1             NOT CX
1010:3d25  2bf9             SUB DI,CX
1010:3d27  87fe             XCHG SI,DI
1010:3d29  1e               PUSH DS
1010:3d2a  06               PUSH ES
1010:3d2b  1f               POP DS
1010:3d2c  07               POP ES
1010:3d2d  d1e9             SHR CX,0x1
1010:3d2f  f3a5             MOVSW.REP ES:DI,SI
1010:3d31  13c9             ADC CX,CX
1010:3d33  f3a4             MOVSB.REP ES:DI,SI
1010:3d35  1f               POP DS
1010:3d36  3946f4           CMP word ptr [BP + -0xc],AX
1010:3d39  0f85cb01         JNZ 0x1010:3f08
1010:3d3d  c45e06           LES BX,[BP + 0x6]
1010:3d40  26c45f08         LES BX,ES:[BX + 0x8]
1010:3d44  6626ff7718       PUSH dword ptr ES:[BX + 0x18]
1010:3d49  9af69b1010       CALLF 0x1010:9bf6
1010:3d4e  8846ff           MOV byte ptr [BP + -0x1],AL
1010:3d51  8d7ee6           LEA DI,[BP + -0x1a]
1010:3d54  8db642ff         LEA SI,[BP + 0xff42]
1010:3d58  8cd1             MOV CX,SS
1010:3d5a  8ec1             MOV ES,CX
1010:3d5c  1e               PUSH DS
1010:3d5d  b9ffff           MOV CX,0xffff
1010:3d60  33c0             XOR AX,AX
1010:3d62  f2ae             SCASB.REPNE ES:DI
1010:3d64  f7d1             NOT CX
1010:3d66  2bf9             SUB DI,CX
1010:3d68  87fe             XCHG SI,DI
1010:3d6a  1e               PUSH DS
1010:3d6b  06               PUSH ES
1010:3d6c  1f               POP DS
1010:3d6d  07               POP ES
1010:3d6e  d1e9             SHR CX,0x1
1010:3d70  f3a5             MOVSW.REP ES:DI,SI
1010:3d72  13c9             ADC CX,CX
1010:3d74  f3a4             MOVSB.REP ES:DI,SI
1010:3d76  1f               POP DS
1010:3d77  807effff         CMP byte ptr [BP + -0x1],0xff
1010:3d7b  0f842a03         JZ 0x1010:40a9
1010:3d7f  8a46ff           MOV AL,byte ptr [BP + -0x1]
1010:3d82  8446d3           TEST byte ptr [BP + -0x2d],AL
1010:3d85  0f852003         JNZ 0x1010:40a9
1010:3d89  f646d304         TEST byte ptr [BP + -0x2d],0x4
1010:3d8d  0f851301         JNZ 0x1010:3ea4
1010:3d91  3c01             CMP AL,0x1
1010:3d93  7557             JNZ 0x1010:3dec
1010:3d95  bb4c6e           MOV BX,0x6e4c
1010:3d98  b81010           MOV AX,0x1010
1010:3d9b  8bfb             MOV DI,BX
1010:3d9d  8d76d8           LEA SI,[BP + -0x28]
1010:3da0  8ec0             MOV ES,AX
1010:3da2  1e               PUSH DS
1010:3da3  b9ffff           MOV CX,0xffff
1010:3da6  33c0             XOR AX,AX
1010:3da8  f2ae             SCASB.REPNE ES:DI
1010:3daa  f7d1             NOT CX
1010:3dac  2bf9             SUB DI,CX
1010:3dae  87fe             XCHG SI,DI
1010:3db0  1e               PUSH DS
1010:3db1  06               PUSH ES
1010:3db2  1f               POP DS
1010:3db3  07               POP ES
1010:3db4  d1e9             SHR CX,0x1
1010:3db6  f3a5             MOVSW.REP ES:DI,SI
1010:3db8  13c9             ADC CX,CX
1010:3dba  f3a4             MOVSB.REP ES:DI,SI
1010:3dbc  1f               POP DS
1010:3dbd  8d46d8           LEA AX,[BP + -0x28]
1010:3dc0  16               PUSH SS
1010:3dc1  50               PUSH AX
1010:3dc2  c45e06           LES BX,[BP + 0x6]
1010:3dc5  26c45f08         LES BX,ES:[BX + 0x8]
1010:3dc9  6626ff7718       PUSH dword ptr ES:[BX + 0x18]
1010:3dce  9a849a1010       CALLF 0x1010:9a84
1010:3dd3  8946fe           MOV word ptr [BP + -0x2],AX
1010:3dd6  0bc0             OR AX,AX
1010:3dd8  0f84cd02         JZ 0x1010:40a9
1010:3ddc  3d0400           CMP AX,0x4
1010:3ddf  0f846908         JZ 0x1010:464c
1010:3de3  3d0200           CMP AX,0x2
1010:3de6  7559             JNZ 0x1010:3e41
1010:3de8  e96108           JMP 0x1010:464c
LAB_1010_3dec:
1010:3dec  bbf839           MOV BX,0x39f8
1010:3def  b80810           MOV AX,0x1008
1010:3df2  8bfb             MOV DI,BX
1010:3df4  8d76d8           LEA SI,[BP + -0x28]
1010:3df7  8ec0             MOV ES,AX
1010:3df9  1e               PUSH DS
1010:3dfa  b9ffff           MOV CX,0xffff
1010:3dfd  33c0             XOR AX,AX
1010:3dff  f2ae             SCASB.REPNE ES:DI
1010:3e01  f7d1             NOT CX
1010:3e03  2bf9             SUB DI,CX
1010:3e05  87fe             XCHG SI,DI
1010:3e07  1e               PUSH DS
1010:3e08  06               PUSH ES
1010:3e09  1f               POP DS
1010:3e0a  07               POP ES
1010:3e0b  d1e9             SHR CX,0x1
1010:3e0d  f3a5             MOVSW.REP ES:DI,SI
1010:3e0f  13c9             ADC CX,CX
1010:3e11  f3a4             MOVSB.REP ES:DI,SI
1010:3e13  1f               POP DS
1010:3e14  8d46d8           LEA AX,[BP + -0x28]
1010:3e17  16               PUSH SS
1010:3e18  50               PUSH AX
1010:3e19  c45e06           LES BX,[BP + 0x6]
1010:3e1c  26c45f08         LES BX,ES:[BX + 0x8]
1010:3e20  6626ff7718       PUSH dword ptr ES:[BX + 0x18]
1010:3e25  9a849a1010       CALLF 0x1010:9a84
1010:3e2a  8946fe           MOV word ptr [BP + -0x2],AX
1010:3e2d  0bc0             OR AX,AX
1010:3e2f  0f847602         JZ 0x1010:40a9
1010:3e33  3d0400           CMP AX,0x4
1010:3e36  0f841208         JZ 0x1010:464c
1010:3e3a  3d0200           CMP AX,0x2
1010:3e3d  0f840b08         JZ 0x1010:464c
LAB_1010_3e41:
1010:3e41  c45e06           LES BX,[BP + 0x6]
1010:3e44  26c6875c0200     MOV byte ptr ES:[BX + 0x25c],0x0
1010:3e4a  26c45f08         LES BX,ES:[BX + 0x8]
1010:3e4e  6626ff7718       PUSH dword ptr ES:[BX + 0x18]
1010:3e53  9aa6971010       CALLF 0x1010:97a6
1010:3e58  c45e06           LES BX,[BP + 0x6]
1010:3e5b  6626837f0e00     CMP dword ptr ES:[BX + 0xe],0x0
1010:3e61  742f             JZ 0x1010:3e92
1010:3e63  26ff770c         PUSH word ptr ES:[BX + 0xc]
1010:3e67  9a2800f012       CALLF 0x12f0:0028
1010:3e6c  c45e06           LES BX,[BP + 0x6]
1010:3e6f  26ff770c         PUSH word ptr ES:[BX + 0xc]
1010:3e73  9a2000f012       CALLF 0x12f0:0020
1010:3e78  c45e06           LES BX,[BP + 0x6]
1010:3e7b  662bc0           SUB EAX,EAX
1010:3e7e  2689470c         MOV word ptr ES:[BX + 0xc],AX
1010:3e82  662689470e       MOV dword ptr ES:[BX + 0xe],EAX
1010:3e87  6626894712       MOV dword ptr ES:[BX + 0x12],EAX
1010:3e8c  26c6875c0202     MOV byte ptr ES:[BX + 0x25c],0x2
LAB_1010_3e92:
1010:3e92  b8586e           MOV AX,0x6e58
1010:3e95  b91010           MOV CX,0x1010
1010:3e98  0bc8             OR CX,AX
1010:3e9a  0f84b707         JZ 0x1010:4655
1010:3e9e  681010           PUSH 0x1010
1010:3ea1  e90c07           JMP 0x1010:45b0
LAB_1010_3ea4:
1010:3ea4  c45e06           LES BX,[BP + 0x6]
1010:3ea7  26c6875c0200     MOV byte ptr ES:[BX + 0x25c],0x0
1010:3ead  26c45f08         LES BX,ES:[BX + 0x8]
1010:3eb1  6626ff7718       PUSH dword ptr ES:[BX + 0x18]
1010:3eb6  9aa6971010       CALLF 0x1010:97a6
1010:3ebb  c45e06           LES BX,[BP + 0x6]
1010:3ebe  6626837f0e00     CMP dword ptr ES:[BX + 0xe],0x0
1010:3ec4  742f             JZ 0x1010:3ef5
1010:3ec6  26ff770c         PUSH word ptr ES:[BX + 0xc]
1010:3eca  9a2800f012       CALLF 0x12f0:0028
1010:3ecf  c45e06           LES BX,[BP + 0x6]
1010:3ed2  26ff770c         PUSH word ptr ES:[BX + 0xc]
1010:3ed6  9a2000f012       CALLF 0x12f0:0020
1010:3edb  c45e06           LES BX,[BP + 0x6]
1010:3ede  662bc0           SUB EAX,EAX
1010:3ee1  2689470c         MOV word ptr ES:[BX + 0xc],AX
1010:3ee5  662689470e       MOV dword ptr ES:[BX + 0xe],EAX
1010:3eea  6626894712       MOV dword ptr ES:[BX + 0x12],EAX
1010:3eef  26c6875c0202     MOV byte ptr ES:[BX + 0x25c],0x2
LAB_1010_3ef5:
1010:3ef5  b88a6e           MOV AX,0x6e8a
1010:3ef8  b91010           MOV CX,0x1010
1010:3efb  0bc8             OR CX,AX
1010:3efd  0f845407         JZ 0x1010:4655
1010:3f01  681010           PUSH 0x1010
1010:3f04  e9a906           JMP 0x1010:45b0
LAB_1010_3f08:
1010:3f08  39067002         CMP word ptr [0x270],AX
1010:3f0c  7506             JNZ 0x1010:3f14
1010:3f0e  39067402         CMP word ptr [0x274],AX
1010:3f12  7413             JZ 0x1010:3f27
LAB_1010_3f14:
1010:3f14  50               PUSH AX
1010:3f15  8d46e6           LEA AX,[BP + -0x1a]
1010:3f18  16               PUSH SS
1010:3f19  50               PUSH AX
1010:3f1a  681010           PUSH 0x1010
1010:3f1d  68366e           PUSH 0x6e36
1010:3f20  6a00             PUSH 0x0
1010:3f22  9aec00f012       CALLF 0x12f0:00ec
LAB_1010_3f27:
1010:3f27  bb446e           MOV BX,0x6e44
1010:3f2a  b81010           MOV AX,0x1010
1010:3f2d  8bfb             MOV DI,BX
1010:3f2f  8d76e6           LEA SI,[BP + -0x1a]
1010:3f32  8ec0             MOV ES,AX
1010:3f34  1e               PUSH DS
1010:3f35  b9ffff           MOV CX,0xffff
1010:3f38  33c0             XOR AX,AX
1010:3f3a  f2ae             SCASB.REPNE ES:DI
1010:3f3c  f7d1             NOT CX
1010:3f3e  2bf9             SUB DI,CX
1010:3f40  87fe             XCHG SI,DI
1010:3f42  1e               PUSH DS
1010:3f43  06               PUSH ES
1010:3f44  1f               POP DS
1010:3f45  07               POP ES
1010:3f46  d1e9             SHR CX,0x1
1010:3f48  f3a5             MOVSW.REP ES:DI,SI
1010:3f4a  13c9             ADC CX,CX
1010:3f4c  f3a4             MOVSB.REP ES:DI,SI
1010:3f4e  1f               POP DS
1010:3f4f  c746f40100       MOV word ptr [BP + -0xc],0x1
1010:3f54  e95201           JMP 0x1010:40a9
LAB_1010_3f58:
1010:3f58  807ef700         CMP byte ptr [BP + -0x9],0x0
1010:3f5c  0f854901         JNZ 0x1010:40a9
1010:3f60  668b4606         MOV EAX,dword ptr [BP + 0x6]
1010:3f64  051600           ADD AX,0x16
1010:3f67  668946fc         MOV dword ptr [BP + -0x4],EAX
1010:3f6b  c746fa0a00       MOV word ptr [BP + -0x6],0xa
LAB_1010_3f70:
1010:3f70  bb0436           MOV BX,0x3604
1010:3f73  b80810           MOV AX,0x1008
1010:3f76  8bd0             MOV DX,AX
1010:3f78  8bfb             MOV DI,BX
1010:3f7a  8ec0             MOV ES,AX
1010:3f7c  1e               PUSH DS
1010:3f7d  c576fc           LDS SI,[BP + -0x4]
1010:3f80  b9ffff           MOV CX,0xffff
1010:3f83  33c0             XOR AX,AX
1010:3f85  f2ae             SCASB.REPNE ES:DI
1010:3f87  f7d1             NOT CX
1010:3f89  2bf9             SUB DI,CX
1010:3f8b  87fe             XCHG SI,DI
1010:3f8d  1e               PUSH DS
1010:3f8e  06               PUSH ES
1010:3f8f  1f               POP DS
1010:3f90  07               POP ES
1010:3f91  d1e9             SHR CX,0x1
1010:3f93  f3a5             MOVSW.REP ES:DI,SI
1010:3f95  13c9             ADC CX,CX
1010:3f97  f3a4             MOVSB.REP ES:DI,SI
1010:3f99  1f               POP DS
1010:3f9a  8b76fc           MOV SI,word ptr [BP + -0x4]
1010:3f9d  8b4efe           MOV CX,word ptr [BP + -0x2]
1010:3fa0  81c69000         ADD SI,0x90
1010:3fa4  1e               PUSH DS
1010:3fa5  51               PUSH CX
1010:3fa6  8bfb             MOV DI,BX
1010:3fa8  8ec2             MOV ES,DX
1010:3faa  1f               POP DS
1010:3fab  b9ffff           MOV CX,0xffff
1010:3fae  f2ae             SCASB.REPNE ES:DI
1010:3fb0  f7d1             NOT CX
1010:3fb2  2bf9             SUB DI,CX
1010:3fb4  87fe             XCHG SI,DI
1010:3fb6  1e               PUSH DS
1010:3fb7  52               PUSH DX
1010:3fb8  1f               POP DS
1010:3fb9  07               POP ES
1010:3fba  d1e9             SHR CX,0x1
1010:3fbc  f3a5             MOVSW.REP ES:DI,SI
1010:3fbe  13c9             ADC CX,CX
1010:3fc0  f3a4             MOVSB.REP ES:DI,SI
1010:3fc2  1f               POP DS
1010:3fc3  8346fc0e         ADD word ptr [BP + -0x4],0xe
1010:3fc7  ff4efa           DEC word ptr [BP + -0x6]
1010:3fca  75a4             JNZ 0x1010:3f70
1010:3fcc  8b7606           MOV SI,word ptr [BP + 0x6]
1010:3fcf  8e4608           MOV ES,word ptr [BP + 0x8]
1010:3fd2  268984a200       MOV word ptr ES:[SI + 0xa2],AX
1010:3fd7  2689843201       MOV word ptr ES:[SI + 0x132],AX
1010:3fdc  268984a400       MOV word ptr ES:[SI + 0xa4],AX
1010:3fe1  2689843401       MOV word ptr ES:[SI + 0x134],AX
1010:3fe6  8d84a203         LEA AX,[SI + 0x3a2]
1010:3fea  06               PUSH ES
1010:3feb  50               PUSH AX
1010:3fec  9a1c731010       CALLF 0x1010:731c
1010:3ff1  0bd0             OR DX,AX
1010:3ff3  7425             JZ 0x1010:401a
LAB_1010_3ff5:
1010:3ff5  8bc6             MOV AX,SI
1010:3ff7  8b5608           MOV DX,word ptr [BP + 0x8]
1010:3ffa  05a203           ADD AX,0x3a2
1010:3ffd  52               PUSH DX
1010:3ffe  50               PUSH AX
1010:3fff  89863efd         MOV word ptr [BP + 0xfd3e],AX
1010:4003  899640fd         MOV word ptr [BP + 0xfd40],DX
1010:4007  9a78771010       CALLF 0x1010:7778
1010:400c  66ffb63efd       PUSH dword ptr [BP + 0xfd3e]
1010:4011  9a1c731010       CALLF 0x1010:731c
1010:4016  0bd0             OR DX,AX
1010:4018  75db             JNZ 0x1010:3ff5
LAB_1010_401a:
1010:401a  8e4608           MOV ES,word ptr [BP + 0x8]
1010:401d  6626c7849e0300000000 MOV dword ptr ES:[SI + 0x39e],0x0
1010:4027  8d849603         LEA AX,[SI + 0x396]
1010:402b  06               PUSH ES
1010:402c  50               PUSH AX
1010:402d  9a1c731010       CALLF 0x1010:731c
1010:4032  0bd0             OR DX,AX
1010:4034  7425             JZ 0x1010:405b
LAB_1010_4036:
1010:4036  8bc6             MOV AX,SI
1010:4038  8b5608           MOV DX,word ptr [BP + 0x8]
1010:403b  059603           ADD AX,0x396
1010:403e  52               PUSH DX
1010:403f  50               PUSH AX
1010:4040  89863afd         MOV word ptr [BP + 0xfd3a],AX
1010:4044  89963cfd         MOV word ptr [BP + 0xfd3c],DX
1010:4048  9a78771010       CALLF 0x1010:7778
1010:404d  66ffb63afd       PUSH dword ptr [BP + 0xfd3a]
1010:4052  9a1c731010       CALLF 0x1010:731c
1010:4057  0bd0             OR DX,AX
1010:4059  75db             JNZ 0x1010:4036
LAB_1010_405b:
1010:405b  8e4608           MOV ES,word ptr [BP + 0x8]
1010:405e  6626c784920300000000 MOV dword ptr ES:[SI + 0x392],0x0
1010:4068  8d84ae03         LEA AX,[SI + 0x3ae]
1010:406c  06               PUSH ES
1010:406d  50               PUSH AX
1010:406e  9a1c731010       CALLF 0x1010:731c
1010:4073  0bd0             OR DX,AX
1010:4075  7425             JZ 0x1010:409c
LAB_1010_4077:
1010:4077  8bc6             MOV AX,SI
1010:4079  8b5608           MOV DX,word ptr [BP + 0x8]
1010:407c  05ae03           ADD AX,0x3ae
1010:407f  52               PUSH DX
1010:4080  50               PUSH AX
1010:4081  898636fd         MOV word ptr [BP + 0xfd36],AX
1010:4085  899638fd         MOV word ptr [BP + 0xfd38],DX
1010:4089  9a78771010       CALLF 0x1010:7778
1010:408e  66ffb636fd       PUSH dword ptr [BP + 0xfd36]
1010:4093  9a1c731010       CALLF 0x1010:731c
1010:4098  0bd0             OR DX,AX
1010:409a  75db             JNZ 0x1010:4077
LAB_1010_409c:
1010:409c  c45e06           LES BX,[BP + 0x6]
1010:409f  6626c787aa0300000000 MOV dword ptr ES:[BX + 0x3aa],0x0
LAB_1010_40a9:
1010:40a9  c45e06           LES BX,[BP + 0x6]
1010:40ac  6626837f0e00     CMP dword ptr ES:[BX + 0xe],0x0
1010:40b2  742f             JZ 0x1010:40e3
1010:40b4  26ff770c         PUSH word ptr ES:[BX + 0xc]
1010:40b8  9a2800f012       CALLF 0x12f0:0028
1010:40bd  c45e06           LES BX,[BP + 0x6]
1010:40c0  26ff770c         PUSH word ptr ES:[BX + 0xc]
1010:40c4  9a2000f012       CALLF 0x12f0:0020
1010:40c9  c45e06           LES BX,[BP + 0x6]
1010:40cc  662bc0           SUB EAX,EAX
1010:40cf  2689470c         MOV word ptr ES:[BX + 0xc],AX
1010:40d3  662689470e       MOV dword ptr ES:[BX + 0xe],EAX
1010:40d8  6626894712       MOV dword ptr ES:[BX + 0x12],EAX
1010:40dd  26c6875c0202     MOV byte ptr ES:[BX + 0x25c],0x2
LAB_1010_40e3:
1010:40e3  668b4606         MOV EAX,dword ptr [BP + 0x6]
1010:40e7  058003           ADD AX,0x380
1010:40ea  6650             PUSH EAX
1010:40ec  9a1c731010       CALLF 0x1010:731c
1010:40f1  0bd0             OR DX,AX
1010:40f3  7428             JZ 0x1010:411d
1010:40f5  8b7606           MOV SI,word ptr [BP + 0x6]
LAB_1010_40f8:
1010:40f8  8bc6             MOV AX,SI
1010:40fa  8b5608           MOV DX,word ptr [BP + 0x8]
1010:40fd  058003           ADD AX,0x380
1010:4100  52               PUSH DX
1010:4101  50               PUSH AX
1010:4102  898632fd         MOV word ptr [BP + 0xfd32],AX
1010:4106  899634fd         MOV word ptr [BP + 0xfd34],DX
1010:410a  9a78771010       CALLF 0x1010:7778
1010:410f  66ffb632fd       PUSH dword ptr [BP + 0xfd32]
1010:4114  9a1c731010       CALLF 0x1010:731c
1010:4119  0bd0             OR DX,AX
1010:411b  75db             JNZ 0x1010:40f8
LAB_1010_411d:
1010:411d  c45e06           LES BX,[BP + 0x6]
1010:4120  6626c787780300000000 MOV dword ptr ES:[BX + 0x378],0x0
1010:412a  26c6875d0201     MOV byte ptr ES:[BX + 0x25d],0x1
1010:4130  6a04             PUSH 0x4
1010:4132  6626ffb7ba03     PUSH dword ptr ES:[BX + 0x3ba]
1010:4138  9a0c811010       CALLF 0x1010:810c
1010:413d  6a01             PUSH 0x1
1010:413f  c45e06           LES BX,[BP + 0x6]
1010:4142  6626ffb7ba03     PUSH dword ptr ES:[BX + 0x3ba]
1010:4148  9a20811010       CALLF 0x1010:8120
1010:414d  c45e06           LES BX,[BP + 0x6]
1010:4150  662683bf880300   CMP dword ptr ES:[BX + 0x388],0x0
1010:4157  7428             JZ 0x1010:4181
1010:4159  26ffb78c03       PUSH word ptr ES:[BX + 0x38c]
1010:415e  9a2800f012       CALLF 0x12f0:0028
1010:4163  c45e06           LES BX,[BP + 0x6]
1010:4166  26ffb78c03       PUSH word ptr ES:[BX + 0x38c]
1010:416b  9a2000f012       CALLF 0x12f0:0020
1010:4170  c45e06           LES BX,[BP + 0x6]
1010:4173  662bc0           SUB EAX,EAX
1010:4176  2689878c03       MOV word ptr ES:[BX + 0x38c],AX
1010:417b  662689878803     MOV dword ptr ES:[BX + 0x388],EAX
LAB_1010_4181:
1010:4181  807ef605         CMP byte ptr [BP + -0xa],0x5
1010:4185  7448             JZ 0x1010:41cf
1010:4187  6a2e             PUSH 0x2e
1010:4189  8d46e6           LEA AX,[BP + -0x1a]
1010:418c  16               PUSH SS
1010:418d  50               PUSH AX
1010:418e  9afe120010       CALLF 0x1000:12fe
1010:4193  83c406           ADD SP,0x6
1010:4196  8bd8             MOV BX,AX
1010:4198  8ec2             MOV ES,DX
1010:419a  26c6470100       MOV byte ptr ES:[BX + 0x1],0x0
1010:419f  bba66e           MOV BX,0x6ea6
1010:41a2  b81010           MOV AX,0x1010
1010:41a5  8bfb             MOV DI,BX
1010:41a7  8d76e6           LEA SI,[BP + -0x1a]
1010:41aa  8ec0             MOV ES,AX
1010:41ac  1e               PUSH DS
1010:41ad  b9ffff           MOV CX,0xffff
1010:41b0  33c0             XOR AX,AX
1010:41b2  f2ae             SCASB.REPNE ES:DI
1010:41b4  f7d1             NOT CX
1010:41b6  2bf9             SUB DI,CX
1010:41b8  51               PUSH CX
1010:41b9  87fe             XCHG SI,DI
1010:41bb  1e               PUSH DS
1010:41bc  06               PUSH ES
1010:41bd  1f               POP DS
1010:41be  07               POP ES
1010:41bf  b9ffff           MOV CX,0xffff
1010:41c2  f2ae             SCASB.REPNE ES:DI
1010:41c4  4f               DEC DI
1010:41c5  59               POP CX
1010:41c6  d1e9             SHR CX,0x1
1010:41c8  f3a5             MOVSW.REP ES:DI,SI
1010:41ca  13c9             ADC CX,CX
1010:41cc  f3a4             MOVSB.REP ES:DI,SI
1010:41ce  1f               POP DS
LAB_1010_41cf:
1010:41cf  837ef400         CMP word ptr [BP + -0xc],0x0
1010:41d3  0f840d02         JZ 0x1010:43e4
1010:41d7  8d8642ff         LEA AX,[BP + 0xff42]
1010:41db  16               PUSH SS
1010:41dc  50               PUSH AX
1010:41dd  8d46e6           LEA AX,[BP + -0x1a]
1010:41e0  16               PUSH SS
1010:41e1  50               PUSH AX
1010:41e2  c45e06           LES BX,[BP + 0x6]
1010:41e5  6626ffb7ba03     PUSH dword ptr ES:[BX + 0x3ba]
1010:41eb  9a1a821010       CALLF 0x1010:821a
1010:41f0  8846ff           MOV byte ptr [BP + -0x1],AL
1010:41f3  fec8             DEC AL
1010:41f5  0f848301         JZ 0x1010:437c
1010:41f9  807eff02         CMP byte ptr [BP + -0x1],0x2
1010:41fd  0f847b01         JZ 0x1010:437c
1010:4201  807ef605         CMP byte ptr [BP + -0xa],0x5
1010:4205  7563             JNZ 0x1010:426a
1010:4207  c45e06           LES BX,[BP + 0x6]
1010:420a  26c6875c0200     MOV byte ptr ES:[BX + 0x25c],0x0
1010:4210  26c45f08         LES BX,ES:[BX + 0x8]
1010:4214  6626ff7718       PUSH dword ptr ES:[BX + 0x18]
1010:4219  9aa6971010       CALLF 0x1010:97a6
1010:421e  c45e06           LES BX,[BP + 0x6]
1010:4221  6626837f0e00     CMP dword ptr ES:[BX + 0xe],0x0
1010:4227  742f             JZ 0x1010:4258
1010:4229  26ff770c         PUSH word ptr ES:[BX + 0xc]
1010:422d  9a2800f012       CALLF 0x12f0:0028
1010:4232  c45e06           LES BX,[BP + 0x6]
1010:4235  26ff770c         PUSH word ptr ES:[BX + 0xc]
1010:4239  9a2000f012       CALLF 0x12f0:0020
1010:423e  c45e06           LES BX,[BP + 0x6]
1010:4241  662bc0           SUB EAX,EAX
1010:4244  2689470c         MOV word ptr ES:[BX + 0xc],AX
1010:4248  662689470e       MOV dword ptr ES:[BX + 0xe],EAX
1010:424d  6626894712       MOV dword ptr ES:[BX + 0x12],EAX
1010:4252  26c6875c0202     MOV byte ptr ES:[BX + 0x25c],0x2
LAB_1010_4258:
1010:4258  b8aa6e           MOV AX,0x6eaa
1010:425b  b91010           MOV CX,0x1010
1010:425e  0bc8             OR CX,AX
1010:4260  0f84f103         JZ 0x1010:4655
1010:4264  681010           PUSH 0x1010
1010:4267  e94603           JMP 0x1010:45b0
LAB_1010_426a:
1010:426a  6a02             PUSH 0x2
1010:426c  c45e06           LES BX,[BP + 0x6]
1010:426f  6626ffb7ba03     PUSH dword ptr ES:[BX + 0x3ba]
1010:4275  9a20811010       CALLF 0x1010:8120
1010:427a  6a2e             PUSH 0x2e
1010:427c  8d46e6           LEA AX,[BP + -0x1a]
1010:427f  16               PUSH SS
1010:4280  50               PUSH AX
1010:4281  9afe120010       CALLF 0x1000:12fe
1010:4286  83c406           ADD SP,0x6
1010:4289  8bd8             MOV BX,AX
1010:428b  8ec2             MOV ES,DX
1010:428d  26c6470100       MOV byte ptr ES:[BX + 0x1],0x0
1010:4292  bbce6e           MOV BX,0x6ece
1010:4295  b81010           MOV AX,0x1010
1010:4298  8bfb             MOV DI,BX
1010:429a  8d76e6           LEA SI,[BP + -0x1a]
1010:429d  8ec0             MOV ES,AX
1010:429f  1e               PUSH DS
1010:42a0  b9ffff           MOV CX,0xffff
1010:42a3  33c0             XOR AX,AX
1010:42a5  f2ae             SCASB.REPNE ES:DI
1010:42a7  f7d1             NOT CX
1010:42a9  2bf9             SUB DI,CX
1010:42ab  51               PUSH CX
1010:42ac  87fe             XCHG SI,DI
1010:42ae  1e               PUSH DS
1010:42af  06               PUSH ES
1010:42b0  1f               POP DS
1010:42b1  07               POP ES
1010:42b2  b9ffff           MOV CX,0xffff
1010:42b5  f2ae             SCASB.REPNE ES:DI
1010:42b7  4f               DEC DI
1010:42b8  59               POP CX
1010:42b9  d1e9             SHR CX,0x1
1010:42bb  f3a5             MOVSW.REP ES:DI,SI
1010:42bd  13c9             ADC CX,CX
1010:42bf  f3a4             MOVSB.REP ES:DI,SI
1010:42c1  1f               POP DS
1010:42c2  8d8642ff         LEA AX,[BP + 0xff42]
1010:42c6  16               PUSH SS
1010:42c7  50               PUSH AX
1010:42c8  8d46e6           LEA AX,[BP + -0x1a]
1010:42cb  16               PUSH SS
1010:42cc  50               PUSH AX
1010:42cd  c45e06           LES BX,[BP + 0x6]
1010:42d0  6626ffb7ba03     PUSH dword ptr ES:[BX + 0x3ba]
1010:42d6  9a1a821010       CALLF 0x1010:821a
1010:42db  0ac0             OR AL,AL
1010:42dd  7523             JNZ 0x1010:4302
1010:42df  c45e06           LES BX,[BP + 0x6]
1010:42e2  26c6875c0206     MOV byte ptr ES:[BX + 0x25c],0x6
1010:42e8  6a03             PUSH 0x3
1010:42ea  6626ffb7ba03     PUSH dword ptr ES:[BX + 0x3ba]
1010:42f0  9a0c811010       CALLF 0x1010:810c
1010:42f5  c45e06           LES BX,[BP + 0x6]
1010:42f8  26c6875d0202     MOV byte ptr ES:[BX + 0x25d],0x2
1010:42fe  e95703           JMP 0x1010:4658
LAB_1010_4302:
1010:4302  6a04             PUSH 0x4
1010:4304  c45e06           LES BX,[BP + 0x6]
1010:4307  6626ffb7ba03     PUSH dword ptr ES:[BX + 0x3ba]
1010:430d  9a0c811010       CALLF 0x1010:810c
1010:4312  bbac39           MOV BX,0x39ac
1010:4315  b80810           MOV AX,0x1008
1010:4318  8bfb             MOV DI,BX
1010:431a  8db642ff         LEA SI,[BP + 0xff42]
1010:431e  8ec0             MOV ES,AX
1010:4320  1e               PUSH DS
1010:4321  b9ffff           MOV CX,0xffff
1010:4324  33c0             XOR AX,AX
1010:4326  f2ae             SCASB.REPNE ES:DI
1010:4328  f7d1             NOT CX
1010:432a  2bf9             SUB DI,CX
1010:432c  51               PUSH CX
1010:432d  87fe             XCHG SI,DI
1010:432f  1e               PUSH DS
1010:4330  06               PUSH ES
1010:4331  1f               POP DS
1010:4332  07               POP ES
1010:4333  b9ffff           MOV CX,0xffff
1010:4336  f2ae             SCASB.REPNE ES:DI
1010:4338  4f               DEC DI
1010:4339  59               POP CX
1010:433a  d1e9             SHR CX,0x1
1010:433c  f3a5             MOVSW.REP ES:DI,SI
1010:433e  13c9             ADC CX,CX
1010:4340  f3a4             MOVSB.REP ES:DI,SI
1010:4342  1f               POP DS
1010:4343  8d7ee6           LEA DI,[BP + -0x1a]
1010:4346  8db642ff         LEA SI,[BP + 0xff42]
1010:434a  8cd1             MOV CX,SS
1010:434c  8ec1             MOV ES,CX
1010:434e  1e               PUSH DS
1010:434f  b9ffff           MOV CX,0xffff
1010:4352  f2ae             SCASB.REPNE ES:DI
1010:4354  f7d1             NOT CX
1010:4356  2bf9             SUB DI,CX
1010:4358  8bd9             MOV BX,CX
1010:435a  87fe             XCHG SI,DI
1010:435c  1e               PUSH DS
1010:435d  06               PUSH ES
1010:435e  1f               POP DS
1010:435f  07               POP ES
1010:4360  b9ffff           MOV CX,0xffff
1010:4363  f2ae             SCASB.REPNE ES:DI
1010:4365  4f               DEC DI
1010:4366  8bcb             MOV CX,BX
1010:4368  d1e9             SHR CX,0x1
1010:436a  f3a5             MOVSW.REP ES:DI,SI
1010:436c  13c9             ADC CX,CX
1010:436e  f3a4             MOVSB.REP ES:DI,SI
1010:4370  1f               POP DS
1010:4371  c45e06           LES BX,[BP + 0x6]
1010:4374  26c6875d0202     MOV byte ptr ES:[BX + 0x25d],0x2
1010:437a  eb68             JMP 0x1010:43e4
LAB_1010_437c:
1010:437c  bbac39           MOV BX,0x39ac
1010:437f  b80810           MOV AX,0x1008
1010:4382  8bfb             MOV DI,BX
1010:4384  8db642ff         LEA SI,[BP + 0xff42]
1010:4388  8ec0             MOV ES,AX
1010:438a  1e               PUSH DS
1010:438b  b9ffff           MOV CX,0xffff
1010:438e  33c0             XOR AX,AX
1010:4390  f2ae             SCASB.REPNE ES:DI
1010:4392  f7d1             NOT CX
1010:4394  2bf9             SUB DI,CX
1010:4396  51               PUSH CX
1010:4397  87fe             XCHG SI,DI
1010:4399  1e               PUSH DS
1010:439a  06               PUSH ES
1010:439b  1f               POP DS
1010:439c  07               POP ES
1010:439d  b9ffff           MOV CX,0xffff
1010:43a0  f2ae             SCASB.REPNE ES:DI
1010:43a2  4f               DEC DI
1010:43a3  59               POP CX
1010:43a4  d1e9             SHR CX,0x1
1010:43a6  f3a5             MOVSW.REP ES:DI,SI
1010:43a8  13c9             ADC CX,CX
1010:43aa  f3a4             MOVSB.REP ES:DI,SI
1010:43ac  1f               POP DS
1010:43ad  8d7ee6           LEA DI,[BP + -0x1a]
1010:43b0  8db642ff         LEA SI,[BP + 0xff42]
1010:43b4  8cd1             MOV CX,SS
1010:43b6  8ec1             MOV ES,CX
1010:43b8  1e               PUSH DS
1010:43b9  b9ffff           MOV CX,0xffff
1010:43bc  f2ae             SCASB.REPNE ES:DI
1010:43be  f7d1             NOT CX
1010:43c0  2bf9             SUB DI,CX
1010:43c2  8bd9             MOV BX,CX
1010:43c4  87fe             XCHG SI,DI
1010:43c6  1e               PUSH DS
1010:43c7  06               PUSH ES
1010:43c8  1f               POP DS
1010:43c9  07               POP ES
1010:43ca  b9ffff           MOV CX,0xffff
1010:43cd  f2ae             SCASB.REPNE ES:DI
1010:43cf  4f               DEC DI
1010:43d0  8bcb             MOV CX,BX
1010:43d2  d1e9             SHR CX,0x1
1010:43d4  f3a5             MOVSW.REP ES:DI,SI
1010:43d6  13c9             ADC CX,CX
1010:43d8  f3a4             MOVSB.REP ES:DI,SI
1010:43da  1f               POP DS
1010:43db  c45e06           LES BX,[BP + 0x6]
1010:43de  26c6875d0201     MOV byte ptr ES:[BX + 0x25d],0x1
LAB_1010_43e4:
1010:43e4  c45e06           LES BX,[BP + 0x6]
1010:43e7  2680bf5d0201     CMP byte ptr ES:[BX + 0x25d],0x1
1010:43ed  0f85b300         JNZ 0x1010:44a4
1010:43f1  837ef400         CMP word ptr [BP + -0xc],0x0
1010:43f5  0f849f00         JZ 0x1010:4498
1010:43f9  8d8642ff         LEA AX,[BP + 0xff42]
1010:43fd  16               PUSH SS
1010:43fe  50               PUSH AX
1010:43ff  666aff           PUSH -0x1
LAB_1010_4402:
1010:4402  26c45f08         LES BX,ES:[BX + 0x8]
1010:4406  6626ff7718       PUSH dword ptr ES:[BX + 0x18]
1010:440b  9a069c1010       CALLF 0x1010:9c06
1010:4410  8bf0             MOV SI,AX
1010:4412  0bf0             OR SI,AX
1010:4414  0f848c00         JZ 0x1010:44a4
1010:4418  83fe04           CMP SI,0x4
1010:441b  0f842d02         JZ 0x1010:464c
1010:441f  83fe02           CMP SI,0x2
1010:4422  0f842602         JZ 0x1010:464c
1010:4426  8d8642ff         LEA AX,[BP + 0xff42]
1010:442a  16               PUSH SS
1010:442b  50               PUSH AX
1010:442c  681010           PUSH 0x1010
1010:442f  68d26e           PUSH 0x6ed2
1010:4432  8d8642fd         LEA AX,[BP + 0xfd42]
1010:4436  16               PUSH SS
1010:4437  50               PUSH AX
1010:4438  9ac6070010       CALLF 0x1000:07c6
1010:443d  83c40c           ADD SP,0xc
1010:4440  c45e06           LES BX,[BP + 0x6]
1010:4443  26c6875c0200     MOV byte ptr ES:[BX + 0x25c],0x0
1010:4449  26c45f08         LES BX,ES:[BX + 0x8]
1010:444d  6626ff7718       PUSH dword ptr ES:[BX + 0x18]
1010:4452  9aa6971010       CALLF 0x1010:97a6
1010:4457  c45e06           LES BX,[BP + 0x6]
1010:445a  6626837f0e00     CMP dword ptr ES:[BX + 0xe],0x0
1010:4460  742f             JZ 0x1010:4491
1010:4462  26ff770c         PUSH word ptr ES:[BX + 0xc]
1010:4466  9a2800f012       CALLF 0x12f0:0028
1010:446b  c45e06           LES BX,[BP + 0x6]
1010:446e  26ff770c         PUSH word ptr ES:[BX + 0xc]
1010:4472  9a2000f012       CALLF 0x12f0:0020
1010:4477  c45e06           LES BX,[BP + 0x6]
1010:447a  662bc0           SUB EAX,EAX
1010:447d  2689470c         MOV word ptr ES:[BX + 0xc],AX
1010:4481  662689470e       MOV dword ptr ES:[BX + 0xe],EAX
1010:4486  6626894712       MOV dword ptr ES:[BX + 0x12],EAX
1010:448b  26c6875c0202     MOV byte ptr ES:[BX + 0x25c],0x2
LAB_1010_4491:
1010:4491  8d8642fd         LEA AX,[BP + 0xfd42]
1010:4495  e90f01           JMP 0x1010:45a7
LAB_1010_4498:
1010:4498  8d46e6           LEA AX,[BP + -0x1a]
1010:449b  16               PUSH SS
1010:449c  50               PUSH AX
1010:449d  66ff76d4         PUSH dword ptr [BP + -0x2c]
1010:44a1  e95eff           JMP 0x1010:4402
LAB_1010_44a4:
1010:44a4  c45e06           LES BX,[BP + 0x6]
1010:44a7  26c6875c0204     MOV byte ptr ES:[BX + 0x25c],0x4
1010:44ad  6a2e             PUSH 0x2e
1010:44af  8d8642ff         LEA AX,[BP + 0xff42]
1010:44b3  16               PUSH SS
1010:44b4  50               PUSH AX
1010:44b5  9afe120010       CALLF 0x1000:12fe
1010:44ba  83c406           ADD SP,0x6
1010:44bd  8bd8             MOV BX,AX
1010:44bf  8ec2             MOV ES,DX
1010:44c1  26c6470100       MOV byte ptr ES:[BX + 0x1],0x0
1010:44c6  bbce6e           MOV BX,0x6ece
1010:44c9  b81010           MOV AX,0x1010
1010:44cc  8bfb             MOV DI,BX
1010:44ce  8db642ff         LEA SI,[BP + 0xff42]
1010:44d2  8ec0             MOV ES,AX
1010:44d4  1e               PUSH DS
1010:44d5  b9ffff           MOV CX,0xffff
1010:44d8  33c0             XOR AX,AX
1010:44da  f2ae             SCASB.REPNE ES:DI
1010:44dc  f7d1             NOT CX
1010:44de  2bf9             SUB DI,CX
1010:44e0  8bd9             MOV BX,CX
1010:44e2  87fe             XCHG SI,DI
1010:44e4  1e               PUSH DS
1010:44e5  06               PUSH ES
1010:44e6  1f               POP DS
1010:44e7  07               POP ES
1010:44e8  b9ffff           MOV CX,0xffff
1010:44eb  f2ae             SCASB.REPNE ES:DI
1010:44ed  4f               DEC DI
1010:44ee  8bcb             MOV CX,BX
1010:44f0  d1e9             SHR CX,0x1
1010:44f2  f3a5             MOVSW.REP ES:DI,SI
1010:44f4  13c9             ADC CX,CX
1010:44f6  f3a4             MOVSB.REP ES:DI,SI
1010:44f8  1f               POP DS
1010:44f9  c45e06           LES BX,[BP + 0x6]
1010:44fc  2680bf5d0202     CMP byte ptr ES:[BX + 0x25d],0x2
1010:4502  0f85c600         JNZ 0x1010:45cc
1010:4506  8d8642ff         LEA AX,[BP + 0xff42]
1010:450a  16               PUSH SS
1010:450b  50               PUSH AX
1010:450c  2ae4             SUB AH,AH
1010:450e  268a875d02       MOV AL,byte ptr ES:[BX + 0x25d]
1010:4513  50               PUSH AX
1010:4514  26c45f08         LES BX,ES:[BX + 0x8]
1010:4518  6626ff7718       PUSH dword ptr ES:[BX + 0x18]
1010:451d  9a5ca11010       CALLF 0x1010:a15c
1010:4522  8bf0             MOV SI,AX
1010:4524  0bf0             OR SI,AX
1010:4526  0f842b01         JZ 0x1010:4655
1010:452a  83fe04           CMP SI,0x4
1010:452d  0f841b01         JZ 0x1010:464c
1010:4531  83fe02           CMP SI,0x2
1010:4534  0f841401         JZ 0x1010:464c
1010:4538  8d8642ff         LEA AX,[BP + 0xff42]
LAB_1010_453c:
1010:453c  16               PUSH SS
1010:453d  50               PUSH AX
1010:453e  681010           PUSH 0x1010
1010:4541  68f86e           PUSH 0x6ef8
1010:4544  8d8642fe         LEA AX,[BP + 0xfe42]
1010:4548  16               PUSH SS
1010:4549  50               PUSH AX
1010:454a  9ac6070010       CALLF 0x1000:07c6
1010:454f  83c40c           ADD SP,0xc
1010:4552  c45e06           LES BX,[BP + 0x6]
1010:4555  26c6875c0200     MOV byte ptr ES:[BX + 0x25c],0x0
1010:455b  26c45f08         LES BX,ES:[BX + 0x8]
1010:455f  6626ff7718       PUSH dword ptr ES:[BX + 0x18]
1010:4564  9aa6971010       CALLF 0x1010:97a6
1010:4569  c45e06           LES BX,[BP + 0x6]
1010:456c  6626837f0e00     CMP dword ptr ES:[BX + 0xe],0x0
1010:4572  742f             JZ 0x1010:45a3
1010:4574  26ff770c         PUSH word ptr ES:[BX + 0xc]
1010:4578  9a2800f012       CALLF 0x12f0:0028
1010:457d  c45e06           LES BX,[BP + 0x6]
1010:4580  26ff770c         PUSH word ptr ES:[BX + 0xc]
1010:4584  9a2000f012       CALLF 0x12f0:0020
1010:4589  c45e06           LES BX,[BP + 0x6]
1010:458c  662bc0           SUB EAX,EAX
1010:458f  2689470c         MOV word ptr ES:[BX + 0xc],AX
1010:4593  662689470e       MOV dword ptr ES:[BX + 0xe],EAX
1010:4598  6626894712       MOV dword ptr ES:[BX + 0x12],EAX
1010:459d  26c6875c0202     MOV byte ptr ES:[BX + 0x25c],0x2
LAB_1010_45a3:
1010:45a3  8d8642fe         LEA AX,[BP + 0xfe42]
LAB_1010_45a7:
1010:45a7  8cd1             MOV CX,SS
1010:45a9  0bc8             OR CX,AX
1010:45ab  0f84a600         JZ 0x1010:4655
1010:45af  16               PUSH SS
LAB_1010_45b0:
1010:45b0  50               PUSH AX
1010:45b1  c45e06           LES BX,[BP + 0x6]
1010:45b4  26c45f08         LES BX,ES:[BX + 0x8]
1010:45b8  6626ff7714       PUSH dword ptr ES:[BX + 0x14]
1010:45bd  26c45f14         LES BX,ES:[BX + 0x14]
1010:45c1  26c41f           LES BX,ES:[BX]
1010:45c4  26ff9fec00       CALLF [BX + 0xec]
1010:45c9  e98900           JMP 0x1010:4655
LAB_1010_45cc:
1010:45cc  6a2e             PUSH 0x2e
1010:45ce  8d46e6           LEA AX,[BP + -0x1a]
1010:45d1  16               PUSH SS
1010:45d2  50               PUSH AX
1010:45d3  9afe120010       CALLF 0x1000:12fe
1010:45d8  83c406           ADD SP,0x6
1010:45db  8bd8             MOV BX,AX
1010:45dd  8ec2             MOV ES,DX
1010:45df  26c6470100       MOV byte ptr ES:[BX + 0x1],0x0
1010:45e4  bbce6e           MOV BX,0x6ece
1010:45e7  b81010           MOV AX,0x1010
1010:45ea  8bfb             MOV DI,BX
1010:45ec  8d76e6           LEA SI,[BP + -0x1a]
1010:45ef  8ec0             MOV ES,AX
1010:45f1  1e               PUSH DS
1010:45f2  b9ffff           MOV CX,0xffff
1010:45f5  33c0             XOR AX,AX
1010:45f7  f2ae             SCASB.REPNE ES:DI
1010:45f9  f7d1             NOT CX
1010:45fb  2bf9             SUB DI,CX
1010:45fd  8bd9             MOV BX,CX
1010:45ff  87fe             XCHG SI,DI
1010:4601  1e               PUSH DS
1010:4602  06               PUSH ES
1010:4603  1f               POP DS
1010:4604  07               POP ES
1010:4605  b9ffff           MOV CX,0xffff
1010:4608  f2ae             SCASB.REPNE ES:DI
1010:460a  4f               DEC DI
1010:460b  8bcb             MOV CX,BX
1010:460d  d1e9             SHR CX,0x1
1010:460f  f3a5             MOVSW.REP ES:DI,SI
1010:4611  13c9             ADC CX,CX
1010:4613  f3a4             MOVSB.REP ES:DI,SI
1010:4615  1f               POP DS
1010:4616  8d46e6           LEA AX,[BP + -0x1a]
1010:4619  16               PUSH SS
1010:461a  50               PUSH AX
1010:461b  c45e06           LES BX,[BP + 0x6]
1010:461e  2ae4             SUB AH,AH
1010:4620  268a875d02       MOV AL,byte ptr ES:[BX + 0x25d]
1010:4625  50               PUSH AX
1010:4626  26c45f08         LES BX,ES:[BX + 0x8]
1010:462a  6626ff7718       PUSH dword ptr ES:[BX + 0x18]
1010:462f  9a5ca11010       CALLF 0x1010:a15c
1010:4634  8946fe           MOV word ptr [BP + -0x2],AX
1010:4637  0bc0             OR AX,AX
1010:4639  741a             JZ 0x1010:4655
1010:463b  3d0400           CMP AX,0x4
1010:463e  740c             JZ 0x1010:464c
1010:4640  3d0200           CMP AX,0x2
1010:4643  7407             JZ 0x1010:464c
1010:4645  8d46e6           LEA AX,[BP + -0x1a]
1010:4648  e9f1fe           JMP 0x1010:453c
LAB_1010_464c:
1010:464c  c45e06           LES BX,[BP + 0x6]
1010:464f  26c6875c0200     MOV byte ptr ES:[BX + 0x25c],0x0
LAB_1010_4655:
1010:4655  c45e06           LES BX,[BP + 0x6]
LAB_1010_4658:
1010:4658  268a875c02       MOV AL,byte ptr ES:[BX + 0x25c]
1010:465d  5e               POP SI
1010:465e  5f               POP DI
1010:465f  c9               LEAVE
1010:4660  ca0800           RETF 0x8

; ==== assetmgr_Query ====
1010:4664  c80c0000         ENTER 0xc,0x0
1010:4668  57               PUSH DI
1010:4669  56               PUSH SI
1010:466a  8b7e06           MOV DI,word ptr [BP + 0x6]
1010:466d  66ff7612         PUSH dword ptr [BP + 0x12]
1010:4671  8e4608           MOV ES,word ptr [BP + 0x8]
1010:4674  6626ffb5ba03     PUSH dword ptr ES:[DI + 0x3ba]
1010:467a  9ae0851010       CALLF 0x1010:85e0
1010:467f  8846fb           MOV byte ptr [BP + -0x5],AL
1010:4682  662bc0           SUB EAX,EAX
1010:4685  668946f4         MOV dword ptr [BP + -0xc],EAX
1010:4689  99               CWD
1010:468a  8bf0             MOV SI,AX
1010:468c  8956fe           MOV word ptr [BP + -0x2],DX
1010:468f  807efb02         CMP byte ptr [BP + -0x5],0x2
1010:4693  750d             JNZ 0x1010:46a2
1010:4695  8bc7             MOV AX,DI
1010:4697  8b5608           MOV DX,word ptr [BP + 0x8]
1010:469a  05a203           ADD AX,0x3a2
1010:469d  8bf0             MOV SI,AX
1010:469f  8956fe           MOV word ptr [BP + -0x2],DX
LAB_1010_46a2:
1010:46a2  807efb00         CMP byte ptr [BP + -0x5],0x0
1010:46a6  750d             JNZ 0x1010:46b5
1010:46a8  8bc7             MOV AX,DI
1010:46aa  8b5608           MOV DX,word ptr [BP + 0x8]
1010:46ad  059603           ADD AX,0x396
1010:46b0  8bf0             MOV SI,AX
1010:46b2  8956fe           MOV word ptr [BP + -0x2],DX
LAB_1010_46b5:
1010:46b5  807efb01         CMP byte ptr [BP + -0x5],0x1
1010:46b9  750d             JNZ 0x1010:46c8
1010:46bb  8bc7             MOV AX,DI
1010:46bd  8b5608           MOV DX,word ptr [BP + 0x8]
1010:46c0  05ae03           ADD AX,0x3ae
1010:46c3  8bf0             MOV SI,AX
1010:46c5  8956fe           MOV word ptr [BP + -0x2],DX
LAB_1010_46c8:
1010:46c8  8bc2             MOV AX,DX
1010:46ca  0bc6             OR AX,SI
1010:46cc  7457             JZ 0x1010:4725
1010:46ce  52               PUSH DX
1010:46cf  56               PUSH SI
1010:46d0  9a1c731010       CALLF 0x1010:731c
1010:46d5  8946f4           MOV word ptr [BP + -0xc],AX
1010:46d8  8956f6           MOV word ptr [BP + -0xa],DX
1010:46db  8bc2             MOV AX,DX
1010:46dd  0b46f4           OR AX,word ptr [BP + -0xc]
1010:46e0  7443             JZ 0x1010:4725
1010:46e2  8b7e12           MOV DI,word ptr [BP + 0x12]
1010:46e5  8976fc           MOV word ptr [BP + -0x4],SI
LAB_1010_46e8:
1010:46e8  ff7614           PUSH word ptr [BP + 0x14]
1010:46eb  57               PUSH DI
1010:46ec  66ff76f4         PUSH dword ptr [BP + -0xc]
1010:46f0  ff76fe           PUSH word ptr [BP + -0x2]
1010:46f3  56               PUSH SI
1010:46f4  9a58771010       CALLF 0x1010:7758
1010:46f9  8946f8           MOV word ptr [BP + -0x8],AX
1010:46fc  8956fa           MOV word ptr [BP + -0x6],DX
1010:46ff  050400           ADD AX,0x4
1010:4702  52               PUSH DX
1010:4703  50               PUSH AX
1010:4704  9a52120010       CALLF 0x1000:1252
1010:4709  83c408           ADD SP,0x8
1010:470c  0bc0             OR AX,AX
1010:470e  7432             JZ 0x1010:4742
1010:4710  8d46f4           LEA AX,[BP + -0xc]
1010:4713  16               PUSH SS
1010:4714  50               PUSH AX
1010:4715  ff76fe           PUSH word ptr [BP + -0x2]
1010:4718  56               PUSH SI
1010:4719  9a7a731010       CALLF 0x1010:737a
1010:471e  66837ef400       CMP dword ptr [BP + -0xc],0x0
1010:4723  75c3             JNZ 0x1010:46e8
LAB_1010_4725:
1010:4725  33c0             XOR AX,AX
1010:4727  99               CWD
LAB_1010_4728:
1010:4728  8bd8             MOV BX,AX
1010:472a  8956fe           MOV word ptr [BP + -0x2],DX
1010:472d  8bc2             MOV AX,DX
1010:472f  8bf3             MOV SI,BX
1010:4731  8ec2             MOV ES,DX
1010:4733  0bc3             OR AX,BX
1010:4735  7513             JNZ 0x1010:474a
1010:4737  b006             MOV AL,0x6
1010:4739  c45e0e           LES BX,[BP + 0xe]
1010:473c  268807           MOV byte ptr ES:[BX],AL
1010:473f  eb1f             JMP 0x1010:4760
LAB_1010_4742:
1010:4742  8b46f8           MOV AX,word ptr [BP + -0x8]
1010:4745  8b56fa           MOV DX,word ptr [BP + -0x6]
1010:4748  ebde             JMP 0x1010:4728
LAB_1010_474a:
1010:474a  268a4420         MOV AL,byte ptr ES:[SI + 0x20]
1010:474e  c55e0e           LDS BX,[BP + 0xe]
1010:4751  8807             MOV byte ptr [BX],AL
1010:4753  268a4421         MOV AL,byte ptr ES:[SI + 0x21]
1010:4757  c55e0a           LDS BX,[BP + 0xa]
1010:475a  8807             MOV byte ptr [BX],AL
1010:475c  268a4420         MOV AL,byte ptr ES:[SI + 0x20]
LAB_1010_4760:
1010:4760  16               PUSH SS
1010:4761  1f               POP DS
1010:4762  5e               POP SI
1010:4763  5f               POP DI
1010:4764  c9               LEAVE
1010:4765  ca1000           RETF 0x10

; ==== assetmgr_Release ====
1010:4768  c80e0000         ENTER 0xe,0x0
1010:476c  57               PUSH DI
1010:476d  56               PUSH SI
1010:476e  8b7e06           MOV DI,word ptr [BP + 0x6]
1010:4771  66ff760c         PUSH dword ptr [BP + 0xc]
1010:4775  8e4608           MOV ES,word ptr [BP + 0x8]
1010:4778  6626ffb5ba03     PUSH dword ptr ES:[DI + 0x3ba]
1010:477e  9ae0851010       CALLF 0x1010:85e0
1010:4783  8846f7           MOV byte ptr [BP + -0x9],AL
1010:4786  662bc0           SUB EAX,EAX
1010:4789  668946f2         MOV dword ptr [BP + -0xe],EAX
1010:478d  99               CWD
1010:478e  8bf0             MOV SI,AX
1010:4790  8956fe           MOV word ptr [BP + -0x2],DX
1010:4793  807ef702         CMP byte ptr [BP + -0x9],0x2
1010:4797  750d             JNZ 0x1010:47a6
1010:4799  8bc7             MOV AX,DI
1010:479b  8b5608           MOV DX,word ptr [BP + 0x8]
1010:479e  05a203           ADD AX,0x3a2
1010:47a1  8bf0             MOV SI,AX
1010:47a3  8956fe           MOV word ptr [BP + -0x2],DX
LAB_1010_47a6:
1010:47a6  807ef700         CMP byte ptr [BP + -0x9],0x0
1010:47aa  750d             JNZ 0x1010:47b9
1010:47ac  8bc7             MOV AX,DI
1010:47ae  8b5608           MOV DX,word ptr [BP + 0x8]
1010:47b1  059603           ADD AX,0x396
1010:47b4  8bf0             MOV SI,AX
1010:47b6  8956fe           MOV word ptr [BP + -0x2],DX
LAB_1010_47b9:
1010:47b9  807ef701         CMP byte ptr [BP + -0x9],0x1
1010:47bd  750d             JNZ 0x1010:47cc
1010:47bf  8bc7             MOV AX,DI
1010:47c1  8b5608           MOV DX,word ptr [BP + 0x8]
1010:47c4  05ae03           ADD AX,0x3ae
1010:47c7  8bf0             MOV SI,AX
1010:47c9  8956fe           MOV word ptr [BP + -0x2],DX
LAB_1010_47cc:
1010:47cc  8bc2             MOV AX,DX
1010:47ce  0bc6             OR AX,SI
1010:47d0  751e             JNZ 0x1010:47f0
LAB_1010_47d2:
1010:47d2  33c0             XOR AX,AX
1010:47d4  99               CWD
1010:47d5  8bc8             MOV CX,AX
1010:47d7  8956fe           MOV word ptr [BP + -0x2],DX
LAB_1010_47da:
1010:47da  8b46fe           MOV AX,word ptr [BP + -0x2]
1010:47dd  8bf1             MOV SI,CX
1010:47df  8ec0             MOV ES,AX
1010:47e1  0bc1             OR AX,CX
1010:47e3  756b             JNZ 0x1010:4850
1010:47e5  b006             MOV AL,0x6
LAB_1010_47e7:
1010:47e7  16               PUSH SS
1010:47e8  1f               POP DS
1010:47e9  5e               POP SI
1010:47ea  5f               POP DI
1010:47eb  c9               LEAVE
1010:47ec  ca0a00           RETF 0xa
LAB_1010_47f0:
1010:47f0  52               PUSH DX
1010:47f1  56               PUSH SI
1010:47f2  9a1c731010       CALLF 0x1010:731c
1010:47f7  8946f2           MOV word ptr [BP + -0xe],AX
1010:47fa  8956f4           MOV word ptr [BP + -0xc],DX
1010:47fd  8bc2             MOV AX,DX
1010:47ff  0b46f2           OR AX,word ptr [BP + -0xe]
1010:4802  74ce             JZ 0x1010:47d2
1010:4804  8976fc           MOV word ptr [BP + -0x4],SI
LAB_1010_4807:
1010:4807  66ff760c         PUSH dword ptr [BP + 0xc]
1010:480b  66ff76f2         PUSH dword ptr [BP + -0xe]
1010:480f  ff76fe           PUSH word ptr [BP + -0x2]
1010:4812  56               PUSH SI
1010:4813  9a58771010       CALLF 0x1010:7758
1010:4818  8bf8             MOV DI,AX
1010:481a  8956fa           MOV word ptr [BP + -0x6],DX
1010:481d  050400           ADD AX,0x4
1010:4820  52               PUSH DX
1010:4821  50               PUSH AX
1010:4822  9a52120010       CALLF 0x1000:1252
1010:4827  83c408           ADD SP,0x8
1010:482a  0bc0             OR AX,AX
1010:482c  7418             JZ 0x1010:4846
1010:482e  8d46f2           LEA AX,[BP + -0xe]
1010:4831  16               PUSH SS
1010:4832  50               PUSH AX
1010:4833  ff76fe           PUSH word ptr [BP + -0x2]
1010:4836  56               PUSH SI
1010:4837  9a7a731010       CALLF 0x1010:737a
1010:483c  66837ef200       CMP dword ptr [BP + -0xe],0x0
1010:4841  75c4             JNZ 0x1010:4807
1010:4843  eb8d             JMP 0x1010:47d2
LAB_1010_4846:
1010:4846  8b46fa           MOV AX,word ptr [BP + -0x6]
1010:4849  8bcf             MOV CX,DI
1010:484b  8946fe           MOV word ptr [BP + -0x2],AX
1010:484e  eb8a             JMP 0x1010:47da
LAB_1010_4850:
1010:4850  8a460a           MOV AL,byte ptr [BP + 0xa]
1010:4853  26384420         CMP byte ptr ES:[SI + 0x20],AL
1010:4857  7505             JNZ 0x1010:485e
1010:4859  b008             MOV AL,0x8
1010:485b  eb8a             JMP 0x1010:47e7
LAB_1010_485e:
1010:485e  807e0a02         CMP byte ptr [BP + 0xa],0x2
1010:4862  7406             JZ 0x1010:486a
LAB_1010_4864:
1010:4864  16               PUSH SS
1010:4865  1f               POP DS
1010:4866  e9b200           JMP 0x1010:491b
LAB_1010_486a:
1010:486a  807ef700         CMP byte ptr [BP + -0x9],0x0
1010:486e  75f4             JNZ 0x1010:4864
1010:4870  8c46fa           MOV word ptr [BP + -0x6],ES
1010:4873  16               PUSH SS
1010:4874  1f               POP DS
1010:4875  26ff7412         PUSH word ptr ES:[SI + 0x12]
1010:4879  9a2400f012       CALLF 0x12f0:0024
1010:487e  8e46fa           MOV ES,word ptr [BP + -0x6]
1010:4881  26894414         MOV word ptr ES:[SI + 0x14],AX
1010:4885  26895416         MOV word ptr ES:[SI + 0x16],DX
1010:4889  8bc2             MOV AX,DX
1010:488b  260b4414         OR AX,word ptr ES:[SI + 0x14]
1010:488f  0f858500         JNZ 0x1010:4918
1010:4893  8b7e06           MOV DI,word ptr [BP + 0x6]
1010:4896  8e4608           MOV ES,word ptr [BP + 0x8]
1010:4899  26c6855c0200     MOV byte ptr ES:[DI + 0x25c],0x0
1010:489f  26c45d08         LES BX,ES:[DI + 0x8]
1010:48a3  6626ff7718       PUSH dword ptr ES:[BX + 0x18]
1010:48a8  9aa6971010       CALLF 0x1010:97a6
1010:48ad  8e4608           MOV ES,word ptr [BP + 0x8]
1010:48b0  6626837d0e00     CMP dword ptr ES:[DI + 0xe],0x0
1010:48b6  7431             JZ 0x1010:48e9
1010:48b8  26ff750c         PUSH word ptr ES:[DI + 0xc]
1010:48bc  9a2800f012       CALLF 0x12f0:0028
1010:48c1  8e4608           MOV ES,word ptr [BP + 0x8]
1010:48c4  26ff750c         PUSH word ptr ES:[DI + 0xc]
1010:48c8  9a2000f012       CALLF 0x12f0:0020
1010:48cd  8e4608           MOV ES,word ptr [BP + 0x8]
1010:48d0  26c7450c0000     MOV word ptr ES:[DI + 0xc],0x0
1010:48d6  662bc0           SUB EAX,EAX
1010:48d9  662689450e       MOV dword ptr ES:[DI + 0xe],EAX
1010:48de  6626894512       MOV dword ptr ES:[DI + 0x12],EAX
1010:48e3  26c6855c0202     MOV byte ptr ES:[DI + 0x25c],0x2
LAB_1010_48e9:
1010:48e9  b81e6f           MOV AX,0x6f1e
1010:48ec  b91010           MOV CX,0x1010
1010:48ef  0bc8             OR CX,AX
1010:48f1  741c             JZ 0x1010:490f
1010:48f3  681010           PUSH 0x1010
1010:48f6  50               PUSH AX
1010:48f7  8e4608           MOV ES,word ptr [BP + 0x8]
1010:48fa  26c45d08         LES BX,ES:[DI + 0x8]
1010:48fe  6626ff7714       PUSH dword ptr ES:[BX + 0x14]
1010:4903  26c45f14         LES BX,ES:[BX + 0x14]
1010:4907  26c41f           LES BX,ES:[BX]
1010:490a  26ff9fec00       CALLF [BX + 0xec]
LAB_1010_490f:
1010:490f  b007             MOV AL,0x7
1010:4911  5e               POP SI
1010:4912  5f               POP DI
1010:4913  c9               LEAVE
1010:4914  ca0a00           RETF 0xa
LAB_1010_4918:
1010:4918  8e46fa           MOV ES,word ptr [BP + -0x6]
LAB_1010_491b:
1010:491b  26807c2002       CMP byte ptr ES:[SI + 0x20],0x2
1010:4920  7520             JNZ 0x1010:4942
1010:4922  807ef700         CMP byte ptr [BP + -0x9],0x0
1010:4926  751a             JNZ 0x1010:4942
1010:4928  8c46fa           MOV word ptr [BP + -0x6],ES
1010:492b  26ff7412         PUSH word ptr ES:[SI + 0x12]
1010:492f  9a2800f012       CALLF 0x12f0:0028
1010:4934  8e46fa           MOV ES,word ptr [BP + -0x6]
1010:4937  662bc0           SUB EAX,EAX
1010:493a  6626894414       MOV dword ptr ES:[SI + 0x14],EAX
1010:493f  8e46fa           MOV ES,word ptr [BP + -0x6]
LAB_1010_4942:
1010:4942  26807c2000       CMP byte ptr ES:[SI + 0x20],0x0
1010:4947  7405             JZ 0x1010:494e
1010:4949  26c6442200       MOV byte ptr ES:[SI + 0x22],0x0
LAB_1010_494e:
1010:494e  8a460a           MOV AL,byte ptr [BP + 0xa]
1010:4951  26884420         MOV byte ptr ES:[SI + 0x20],AL
1010:4955  b008             MOV AL,0x8
1010:4957  5e               POP SI
1010:4958  5f               POP DI
1010:4959  c9               LEAVE
1010:495a  ca0a00           RETF 0xa

; ==== assetmgr_LoadAsset72c2 ====
1010:495e  c8100000         ENTER 0x10,0x0
1010:4962  57               PUSH DI
1010:4963  56               PUSH SI
1010:4964  8b7606           MOV SI,word ptr [BP + 0x6]
1010:4967  32c0             XOR AL,AL
1010:4969  8846f3           MOV byte ptr [BP + -0xd],AL
1010:496c  8846f2           MOV byte ptr [BP + -0xe],AL
1010:496f  66ff760e         PUSH dword ptr [BP + 0xe]
1010:4973  8e4608           MOV ES,word ptr [BP + 0x8]
1010:4976  6626ffb4ba03     PUSH dword ptr ES:[SI + 0x3ba]
1010:497c  9ae0851010       CALLF 0x1010:85e0
1010:4981  8846ff           MOV byte ptr [BP + -0x1],AL
1010:4984  662bc0           SUB EAX,EAX
1010:4987  668946f4         MOV dword ptr [BP + -0xc],EAX
1010:498b  99               CWD
1010:498c  8bf8             MOV DI,AX
1010:498e  8956fa           MOV word ptr [BP + -0x6],DX
1010:4991  807eff02         CMP byte ptr [BP + -0x1],0x2
1010:4995  750d             JNZ 0x1010:49a4
1010:4997  8bc6             MOV AX,SI
1010:4999  8b5608           MOV DX,word ptr [BP + 0x8]
1010:499c  05a203           ADD AX,0x3a2
1010:499f  8bf8             MOV DI,AX
1010:49a1  8956fa           MOV word ptr [BP + -0x6],DX
LAB_1010_49a4:
1010:49a4  807eff00         CMP byte ptr [BP + -0x1],0x0
1010:49a8  750d             JNZ 0x1010:49b7
1010:49aa  8bc6             MOV AX,SI
1010:49ac  8b5608           MOV DX,word ptr [BP + 0x8]
1010:49af  059603           ADD AX,0x396
1010:49b2  8bf8             MOV DI,AX
1010:49b4  8956fa           MOV word ptr [BP + -0x6],DX
LAB_1010_49b7:
1010:49b7  807eff01         CMP byte ptr [BP + -0x1],0x1
1010:49bb  750d             JNZ 0x1010:49ca
1010:49bd  8bc6             MOV AX,SI
1010:49bf  8b5608           MOV DX,word ptr [BP + 0x8]
1010:49c2  05ae03           ADD AX,0x3ae
1010:49c5  8bf8             MOV DI,AX
1010:49c7  8956fa           MOV word ptr [BP + -0x6],DX
LAB_1010_49ca:
1010:49ca  8bc2             MOV AX,DX
1010:49cc  0bc7             OR AX,DI
1010:49ce  7457             JZ 0x1010:4a27
1010:49d0  52               PUSH DX
1010:49d1  57               PUSH DI
1010:49d2  9a1c731010       CALLF 0x1010:731c
1010:49d7  8946f4           MOV word ptr [BP + -0xc],AX
1010:49da  8956f6           MOV word ptr [BP + -0xa],DX
1010:49dd  8bc2             MOV AX,DX
1010:49df  0b46f4           OR AX,word ptr [BP + -0xc]
1010:49e2  7443             JZ 0x1010:4a27
1010:49e4  8b760e           MOV SI,word ptr [BP + 0xe]
1010:49e7  897ef8           MOV word ptr [BP + -0x8],DI
LAB_1010_49ea:
1010:49ea  ff7610           PUSH word ptr [BP + 0x10]
1010:49ed  56               PUSH SI
1010:49ee  66ff76f4         PUSH dword ptr [BP + -0xc]
1010:49f2  ff76fa           PUSH word ptr [BP + -0x6]
1010:49f5  57               PUSH DI
1010:49f6  9a58771010       CALLF 0x1010:7758
1010:49fb  8946fc           MOV word ptr [BP + -0x4],AX
1010:49fe  8956fe           MOV word ptr [BP + -0x2],DX
1010:4a01  050400           ADD AX,0x4
1010:4a04  52               PUSH DX
1010:4a05  50               PUSH AX
1010:4a06  9a52120010       CALLF 0x1000:1252
1010:4a0b  83c408           ADD SP,0x8
1010:4a0e  0bc0             OR AX,AX
1010:4a10  742c             JZ 0x1010:4a3e
1010:4a12  8d46f4           LEA AX,[BP + -0xc]
1010:4a15  16               PUSH SS
1010:4a16  50               PUSH AX
1010:4a17  ff76fa           PUSH word ptr [BP + -0x6]
1010:4a1a  57               PUSH DI
1010:4a1b  9a7a731010       CALLF 0x1010:737a
1010:4a20  66837ef400       CMP dword ptr [BP + -0xc],0x0
1010:4a25  75c3             JNZ 0x1010:49ea
LAB_1010_4a27:
1010:4a27  33c0             XOR AX,AX
1010:4a29  99               CWD
LAB_1010_4a2a:
1010:4a2a  8bd8             MOV BX,AX
1010:4a2c  8956fa           MOV word ptr [BP + -0x6],DX
1010:4a2f  8bc2             MOV AX,DX
1010:4a31  8bf3             MOV SI,BX
1010:4a33  8ec2             MOV ES,DX
1010:4a35  0bc3             OR AX,BX
1010:4a37  750d             JNZ 0x1010:4a46
1010:4a39  b006             MOV AL,0x6
1010:4a3b  eb1b             JMP 0x1010:4a58
LAB_1010_4a3e:
1010:4a3e  8b46fc           MOV AX,word ptr [BP + -0x4]
1010:4a41  8b56fe           MOV DX,word ptr [BP + -0x2]
1010:4a44  ebe4             JMP 0x1010:4a2a
LAB_1010_4a46:
1010:4a46  268a4420         MOV AL,byte ptr ES:[SI + 0x20]
1010:4a4a  8846f3           MOV byte ptr [BP + -0xd],AL
1010:4a4d  268a4421         MOV AL,byte ptr ES:[SI + 0x21]
1010:4a51  8846f2           MOV byte ptr [BP + -0xe],AL
1010:4a54  268a4420         MOV AL,byte ptr ES:[SI + 0x20]
LAB_1010_4a58:
1010:4a58  8846f3           MOV byte ptr [BP + -0xd],AL
1010:4a5b  0ac0             OR AL,AL
1010:4a5d  0f848900         JZ 0x1010:4aea
1010:4a61  3c01             CMP AL,0x1
1010:4a63  0f848300         JZ 0x1010:4aea
1010:4a67  16               PUSH SS
1010:4a68  1f               POP DS
1010:4a69  66c746fa00000000 MOV dword ptr [BP + -0x6],0x0
1010:4a71  668b4606         MOV EAX,dword ptr [BP + 0x6]
1010:4a75  058003           ADD AX,0x380
1010:4a78  6650             PUSH EAX
1010:4a7a  9a1c731010       CALLF 0x1010:731c
1010:4a7f  8946fa           MOV word ptr [BP + -0x6],AX
1010:4a82  8956fc           MOV word ptr [BP + -0x4],DX
1010:4a85  8bc2             MOV AX,DX
1010:4a87  0b46fa           OR AX,word ptr [BP + -0x6]
1010:4a8a  744a             JZ 0x1010:4ad6
1010:4a8c  8b7606           MOV SI,word ptr [BP + 0x6]
1010:4a8f  8b7e0e           MOV DI,word ptr [BP + 0xe]
LAB_1010_4a92:
1010:4a92  ff7610           PUSH word ptr [BP + 0x10]
1010:4a95  57               PUSH DI
1010:4a96  66ff76fa         PUSH dword ptr [BP + -0x6]
1010:4a9a  8bc6             MOV AX,SI
1010:4a9c  8b5608           MOV DX,word ptr [BP + 0x8]
1010:4a9f  058003           ADD AX,0x380
1010:4aa2  52               PUSH DX
1010:4aa3  50               PUSH AX
1010:4aa4  9a58771010       CALLF 0x1010:7758
1010:4aa9  050400           ADD AX,0x4
1010:4aac  52               PUSH DX
1010:4aad  50               PUSH AX
1010:4aae  9a52120010       CALLF 0x1000:1252
1010:4ab3  83c408           ADD SP,0x8
1010:4ab6  0bc0             OR AX,AX
1010:4ab8  742a             JZ 0x1010:4ae4
1010:4aba  8d46fa           LEA AX,[BP + -0x6]
1010:4abd  16               PUSH SS
1010:4abe  50               PUSH AX
1010:4abf  8bce             MOV CX,SI
1010:4ac1  8b5608           MOV DX,word ptr [BP + 0x8]
1010:4ac4  81c18003         ADD CX,0x380
1010:4ac8  52               PUSH DX
1010:4ac9  51               PUSH CX
1010:4aca  9a7a731010       CALLF 0x1010:737a
1010:4acf  66837efa00       CMP dword ptr [BP + -0x6],0x0
1010:4ad4  75bc             JNZ 0x1010:4a92
LAB_1010_4ad6:
1010:4ad6  c646ff00         MOV byte ptr [BP + -0x1],0x0
LAB_1010_4ada:
1010:4ada  8a46ff           MOV AL,byte ptr [BP + -0x1]
1010:4add  2ae4             SUB AH,AH
1010:4adf  8946f0           MOV word ptr [BP + -0x10],AX
1010:4ae2  eb22             JMP 0x1010:4b06
LAB_1010_4ae4:
1010:4ae4  c646ff01         MOV byte ptr [BP + -0x1],0x1
1010:4ae8  ebf0             JMP 0x1010:4ada
LAB_1010_4aea:
1010:4aea  16               PUSH SS
1010:4aeb  1f               POP DS
1010:4aec  807ef300         CMP byte ptr [BP + -0xd],0x0
1010:4af0  750f             JNZ 0x1010:4b01
1010:4af2  66ff760e         PUSH dword ptr [BP + 0xe]
1010:4af6  6a01             PUSH 0x1
1010:4af8  66ff7606         PUSH dword ptr [BP + 0x6]
1010:4afc  9a68471010       CALLF 0x1010:4768
LAB_1010_4b01:
1010:4b01  c746f00100       MOV word ptr [BP + -0x10],0x1
LAB_1010_4b06:
1010:4b06  6a20             PUSH 0x20
1010:4b08  9a76830010       CALLF 0x1000:8376
1010:4b0d  83c402           ADD SP,0x2
1010:4b10  8bf0             MOV SI,AX
1010:4b12  8956fe           MOV word ptr [BP + -0x2],DX
1010:4b15  0bd0             OR DX,AX
1010:4b17  7437             JZ 0x1010:4b50
1010:4b19  8e5efe           MOV DS,word ptr [BP + -0x2]
1010:4b1c  c704122d         MOV word ptr [SI],0x2d12
1010:4b20  c744021010       MOV word ptr [SI + 0x2],0x1010
1010:4b25  c704c272         MOV word ptr [SI],0x72c2
1010:4b29  c744021010       MOV word ptr [SI + 0x2],0x1010
1010:4b2e  c6440400         MOV byte ptr [SI + 0x4],0x0
1010:4b32  662bc0           SUB EAX,EAX
1010:4b35  66894412         MOV dword ptr [SI + 0x12],EAX
1010:4b39  66894416         MOV dword ptr [SI + 0x16],EAX
1010:4b3d  6689441a         MOV dword ptr [SI + 0x1a],EAX
1010:4b41  c7441effff       MOV word ptr [SI + 0x1e],0xffff
1010:4b46  8bfe             MOV DI,SI
1010:4b48  8c5ef6           MOV word ptr [BP + -0xa],DS
1010:4b4b  16               PUSH SS
1010:4b4c  1f               POP DS
1010:4b4d  eb09             JMP 0x1010:4b58
LAB_1010_4b50:
1010:4b50  33c0             XOR AX,AX
1010:4b52  99               CWD
1010:4b53  8bf8             MOV DI,AX
1010:4b55  8956f6           MOV word ptr [BP + -0xa],DX
LAB_1010_4b58:
1010:4b58  8b46f6           MOV AX,word ptr [BP + -0xa]
1010:4b5b  0bc7             OR AX,DI
1010:4b5d  0f852101         JNZ 0x1010:4c82
1010:4b61  666a20           PUSH 0x20
1010:4b64  66ff7606         PUSH dword ptr [BP + 0x6]
1010:4b68  9a66381010       CALLF 0x1010:3866
1010:4b6d  8946f8           MOV word ptr [BP + -0x8],AX
1010:4b70  8956fa           MOV word ptr [BP + -0x6],DX
1010:4b73  0bd2             OR DX,DX
1010:4b75  7504             JNZ 0x1010:4b7b
1010:4b77  0bc0             OR AX,AX
1010:4b79  7479             JZ 0x1010:4bf4
LAB_1010_4b7b:
1010:4b7b  8b46f6           MOV AX,word ptr [BP + -0xa]
1010:4b7e  0bc7             OR AX,DI
1010:4b80  7572             JNZ 0x1010:4bf4
1010:4b82  6a20             PUSH 0x20
1010:4b84  9a76830010       CALLF 0x1000:8376
1010:4b89  83c402           ADD SP,0x2
1010:4b8c  8bf0             MOV SI,AX
1010:4b8e  8956fe           MOV word ptr [BP + -0x2],DX
1010:4b91  0bd0             OR DX,AX
1010:4b93  7437             JZ 0x1010:4bcc
1010:4b95  8e5efe           MOV DS,word ptr [BP + -0x2]
1010:4b98  c704122d         MOV word ptr [SI],0x2d12
1010:4b9c  c744021010       MOV word ptr [SI + 0x2],0x1010
1010:4ba1  c704c272         MOV word ptr [SI],0x72c2
1010:4ba5  c744021010       MOV word ptr [SI + 0x2],0x1010
1010:4baa  c6440400         MOV byte ptr [SI + 0x4],0x0
1010:4bae  662bc0           SUB EAX,EAX
1010:4bb1  66894412         MOV dword ptr [SI + 0x12],EAX
1010:4bb5  66894416         MOV dword ptr [SI + 0x16],EAX
1010:4bb9  6689441a         MOV dword ptr [SI + 0x1a],EAX
1010:4bbd  c7441effff       MOV word ptr [SI + 0x1e],0xffff
1010:4bc2  8bfe             MOV DI,SI
1010:4bc4  8c5ef6           MOV word ptr [BP + -0xa],DS
1010:4bc7  16               PUSH SS
1010:4bc8  1f               POP DS
1010:4bc9  eb09             JMP 0x1010:4bd4
LAB_1010_4bcc:
1010:4bcc  33c0             XOR AX,AX
1010:4bce  99               CWD
1010:4bcf  8bf8             MOV DI,AX
1010:4bd1  8956f6           MOV word ptr [BP + -0xa],DX
LAB_1010_4bd4:
1010:4bd4  8b46f6           MOV AX,word ptr [BP + -0xa]
1010:4bd7  0bc7             OR AX,DI
1010:4bd9  7512             JNZ 0x1010:4bed
1010:4bdb  666a20           PUSH 0x20
1010:4bde  66ff7606         PUSH dword ptr [BP + 0x6]
1010:4be2  9a66381010       CALLF 0x1010:3866
1010:4be7  8946f8           MOV word ptr [BP + -0x8],AX
1010:4bea  8956fa           MOV word ptr [BP + -0x6],DX
LAB_1010_4bed:
1010:4bed  66837ef800       CMP dword ptr [BP + -0x8],0x0
1010:4bf2  7587             JNZ 0x1010:4b7b
LAB_1010_4bf4:
1010:4bf4  8b46f6           MOV AX,word ptr [BP + -0xa]
1010:4bf7  0bc7             OR AX,DI
1010:4bf9  0f858500         JNZ 0x1010:4c82
1010:4bfd  8b7606           MOV SI,word ptr [BP + 0x6]
1010:4c00  8e4608           MOV ES,word ptr [BP + 0x8]
1010:4c03  26c6845c0200     MOV byte ptr ES:[SI + 0x25c],0x0
1010:4c09  26c45c08         LES BX,ES:[SI + 0x8]
1010:4c0d  6626ff7718       PUSH dword ptr ES:[BX + 0x18]
1010:4c12  9aa6971010       CALLF 0x1010:97a6
1010:4c17  8e4608           MOV ES,word ptr [BP + 0x8]
1010:4c1a  6626837c0e00     CMP dword ptr ES:[SI + 0xe],0x0
1010:4c20  7431             JZ 0x1010:4c53
1010:4c22  26ff740c         PUSH word ptr ES:[SI + 0xc]
1010:4c26  9a2800f012       CALLF 0x12f0:0028
1010:4c2b  8e4608           MOV ES,word ptr [BP + 0x8]
1010:4c2e  26ff740c         PUSH word ptr ES:[SI + 0xc]
1010:4c32  9a2000f012       CALLF 0x12f0:0020
1010:4c37  8e4608           MOV ES,word ptr [BP + 0x8]
1010:4c3a  26c7440c0000     MOV word ptr ES:[SI + 0xc],0x0
1010:4c40  662bc0           SUB EAX,EAX
1010:4c43  662689440e       MOV dword ptr ES:[SI + 0xe],EAX
1010:4c48  6626894412       MOV dword ptr ES:[SI + 0x12],EAX
1010:4c4d  26c6845c0202     MOV byte ptr ES:[SI + 0x25c],0x2
LAB_1010_4c53:
1010:4c53  b8526f           MOV AX,0x6f52
1010:4c56  b91010           MOV CX,0x1010
1010:4c59  0bc8             OR CX,AX
1010:4c5b  741c             JZ 0x1010:4c79
1010:4c5d  681010           PUSH 0x1010
1010:4c60  50               PUSH AX
1010:4c61  8e4608           MOV ES,word ptr [BP + 0x8]
1010:4c64  26c45c08         LES BX,ES:[SI + 0x8]
1010:4c68  6626ff7714       PUSH dword ptr ES:[BX + 0x14]
1010:4c6d  26c45f14         LES BX,ES:[BX + 0x14]
1010:4c71  26c41f           LES BX,ES:[BX]
1010:4c74  26ff9fec00       CALLF [BX + 0xec]
LAB_1010_4c79:
1010:4c79  b009             MOV AL,0x9
1010:4c7b  5e               POP SI
1010:4c7c  5f               POP DI
1010:4c7d  c9               LEAVE
1010:4c7e  ca0c00           RETF 0xc
LAB_1010_4c82:
1010:4c82  897ef4           MOV word ptr [BP + -0xc],DI
1010:4c85  8bdf             MOV BX,DI
1010:4c87  8b4ef6           MOV CX,word ptr [BP + -0xa]
1010:4c8a  83c304           ADD BX,0x4
1010:4c8d  1e               PUSH DS
1010:4c8e  8bf3             MOV SI,BX
1010:4c90  8ed9             MOV DS,CX
1010:4c92  c47e0e           LES DI,[BP + 0xe]
1010:4c95  b9ffff           MOV CX,0xffff
1010:4c98  33c0             XOR AX,AX
1010:4c9a  f2ae             SCASB.REPNE ES:DI
1010:4c9c  f7d1             NOT CX
1010:4c9e  2bf9             SUB DI,CX
1010:4ca0  87fe             XCHG SI,DI
1010:4ca2  1e               PUSH DS
1010:4ca3  06               PUSH ES
1010:4ca4  1f               POP DS
1010:4ca5  07               POP ES
1010:4ca6  d1e9             SHR CX,0x1
1010:4ca8  f3a5             MOVSW.REP ES:DI,SI
1010:4caa  13c9             ADC CX,CX
1010:4cac  f3a4             MOVSB.REP ES:DI,SI
1010:4cae  1f               POP DS
1010:4caf  668b460a         MOV EAX,dword ptr [BP + 0xa]
1010:4cb3  c45ef4           LES BX,[BP + -0xc]
1010:4cb6  6626894716       MOV dword ptr ES:[BX + 0x16],EAX
1010:4cbb  6626894712       MOV dword ptr ES:[BX + 0x12],EAX
1010:4cc0  26c7471effff     MOV word ptr ES:[BX + 0x1e],0xffff
1010:4cc6  837ef000         CMP word ptr [BP + -0x10],0x0
1010:4cca  740e             JZ 0x1010:4cda
1010:4ccc  c45ef4           LES BX,[BP + -0xc]
1010:4ccf  6626c7471a00000000 MOV dword ptr ES:[BX + 0x1a],0x0
1010:4cd8  eb0c             JMP 0x1010:4ce6
LAB_1010_4cda:
1010:4cda  c45ef4           LES BX,[BP + -0xc]
1010:4cdd  6626c7471a01000000 MOV dword ptr ES:[BX + 0x1a],0x1
LAB_1010_4ce6:
1010:4ce6  66ff76f4         PUSH dword ptr [BP + -0xc]
1010:4cea  8b4606           MOV AX,word ptr [BP + 0x6]
1010:4ced  8b5608           MOV DX,word ptr [BP + 0x8]
1010:4cf0  058003           ADD AX,0x380
1010:4cf3  52               PUSH DX
1010:4cf4  50               PUSH AX
1010:4cf5  8bf0             MOV SI,AX
1010:4cf7  8bfa             MOV DI,DX
1010:4cf9  9a6c761010       CALLF 0x1010:766c
1010:4cfe  57               PUSH DI
1010:4cff  56               PUSH SI
1010:4d00  9a1c731010       CALLF 0x1010:731c
1010:4d05  c45e06           LES BX,[BP + 0x6]
1010:4d08  2689877803       MOV word ptr ES:[BX + 0x378],AX
1010:4d0d  2689977a03       MOV word ptr ES:[BX + 0x37a],DX
1010:4d12  268b877803       MOV AX,word ptr ES:[BX + 0x378]
1010:4d17  2689877c03       MOV word ptr ES:[BX + 0x37c],AX
1010:4d1c  2689977e03       MOV word ptr ES:[BX + 0x37e],DX
1010:4d21  b008             MOV AL,0x8
1010:4d23  5e               POP SI
1010:4d24  5f               POP DI
1010:4d25  c9               LEAVE
1010:4d26  ca0c00           RETF 0xc

; ==== take_ProcessCueList ====
1010:4d2a  c81e0000         ENTER 0x1e,0x0
1010:4d2e  57               PUSH DI
1010:4d2f  56               PUSH SI
1010:4d30  8b7606           MOV SI,word ptr [BP + 0x6]
1010:4d33  8bc6             MOV AX,SI
1010:4d35  8b5608           MOV DX,word ptr [BP + 0x8]
1010:4d38  058003           ADD AX,0x380
1010:4d3b  52               PUSH DX
1010:4d3c  50               PUSH AX
1010:4d3d  9a2e731010       CALLF 0x1010:732e
1010:4d42  8946e2           MOV word ptr [BP + -0x1e],AX
1010:4d45  8956e4           MOV word ptr [BP + -0x1c],DX
1010:4d48  66c746f0ffffff7f MOV dword ptr [BP + -0x10],0x7fffffff
1010:4d50  8bc2             MOV AX,DX
1010:4d52  0b46e2           OR AX,word ptr [BP + -0x1e]
1010:4d55  0f84d701         JZ 0x1010:4f30
LAB_1010_4d59:
1010:4d59  8b7e06           MOV DI,word ptr [BP + 0x6]
1010:4d5c  66c746fc00000000 MOV dword ptr [BP + -0x4],0x0
1010:4d64  66ff76e2         PUSH dword ptr [BP + -0x1e]
1010:4d68  8bc7             MOV AX,DI
1010:4d6a  8b5608           MOV DX,word ptr [BP + 0x8]
1010:4d6d  058003           ADD AX,0x380
1010:4d70  52               PUSH DX
1010:4d71  50               PUSH AX
1010:4d72  9a58771010       CALLF 0x1010:7758
1010:4d77  8ec2             MOV ES,DX
1010:4d79  8bd8             MOV BX,AX
1010:4d7b  8946ea           MOV word ptr [BP + -0x16],AX
1010:4d7e  8c46ec           MOV word ptr [BP + -0x14],ES
1010:4d81  6626837f1a00     CMP dword ptr ES:[BX + 0x1a],0x0
1010:4d87  0f8e2101         JLE 0x1010:4eac
1010:4d8b  050400           ADD AX,0x4
1010:4d8e  52               PUSH DX
1010:4d8f  50               PUSH AX
1010:4d90  8e4608           MOV ES,word ptr [BP + 0x8]
1010:4d93  6626ffb5ba03     PUSH dword ptr ES:[DI + 0x3ba]
1010:4d99  9ae0851010       CALLF 0x1010:85e0
1010:4d9e  8846fb           MOV byte ptr [BP + -0x5],AL
1010:4da1  662bc0           SUB EAX,EAX
1010:4da4  668946e6         MOV dword ptr [BP + -0x1a],EAX
1010:4da8  668946f4         MOV dword ptr [BP + -0xc],EAX
1010:4dac  8bf0             MOV SI,AX
1010:4dae  807efb02         CMP byte ptr [BP + -0x5],0x2
1010:4db2  750d             JNZ 0x1010:4dc1
1010:4db4  8bc7             MOV AX,DI
1010:4db6  8b5608           MOV DX,word ptr [BP + 0x8]
1010:4db9  05a203           ADD AX,0x3a2
1010:4dbc  8bf0             MOV SI,AX
1010:4dbe  8956f6           MOV word ptr [BP + -0xa],DX
LAB_1010_4dc1:
1010:4dc1  807efb00         CMP byte ptr [BP + -0x5],0x0
1010:4dc5  750d             JNZ 0x1010:4dd4
1010:4dc7  8bc7             MOV AX,DI
1010:4dc9  8b5608           MOV DX,word ptr [BP + 0x8]
1010:4dcc  059603           ADD AX,0x396
1010:4dcf  8bf0             MOV SI,AX
1010:4dd1  8956f6           MOV word ptr [BP + -0xa],DX
LAB_1010_4dd4:
1010:4dd4  807efb01         CMP byte ptr [BP + -0x5],0x1
1010:4dd8  750d             JNZ 0x1010:4de7
1010:4dda  8bc7             MOV AX,DI
1010:4ddc  8b5608           MOV DX,word ptr [BP + 0x8]
1010:4ddf  05ae03           ADD AX,0x3ae
1010:4de2  8bf0             MOV SI,AX
1010:4de4  8956f6           MOV word ptr [BP + -0xa],DX
LAB_1010_4de7:
1010:4de7  8b46f6           MOV AX,word ptr [BP + -0xa]
1010:4dea  0bc6             OR AX,SI
1010:4dec  7462             JZ 0x1010:4e50
1010:4dee  8976f4           MOV word ptr [BP + -0xc],SI
1010:4df1  ff76f6           PUSH word ptr [BP + -0xa]
1010:4df4  56               PUSH SI
1010:4df5  9a1c731010       CALLF 0x1010:731c
1010:4dfa  8946e6           MOV word ptr [BP + -0x1a],AX
1010:4dfd  8956e8           MOV word ptr [BP + -0x18],DX
1010:4e00  8bc2             MOV AX,DX
1010:4e02  0b46e6           OR AX,word ptr [BP + -0x1a]
1010:4e05  7449             JZ 0x1010:4e50
1010:4e07  8b76f4           MOV SI,word ptr [BP + -0xc]
1010:4e0a  8b7eea           MOV DI,word ptr [BP + -0x16]
LAB_1010_4e0d:
1010:4e0d  8bc7             MOV AX,DI
1010:4e0f  8b56ec           MOV DX,word ptr [BP + -0x14]
1010:4e12  050400           ADD AX,0x4
1010:4e15  52               PUSH DX
1010:4e16  50               PUSH AX
1010:4e17  66ff76e6         PUSH dword ptr [BP + -0x1a]
1010:4e1b  ff76f6           PUSH word ptr [BP + -0xa]
1010:4e1e  56               PUSH SI
1010:4e1f  9a58771010       CALLF 0x1010:7758
1010:4e24  8946f8           MOV word ptr [BP + -0x8],AX
1010:4e27  8956fa           MOV word ptr [BP + -0x6],DX
1010:4e2a  050400           ADD AX,0x4
1010:4e2d  52               PUSH DX
1010:4e2e  50               PUSH AX
1010:4e2f  9a52120010       CALLF 0x1000:1252
1010:4e34  83c408           ADD SP,0x8
1010:4e37  0bc0             OR AX,AX
1010:4e39  742b             JZ 0x1010:4e66
1010:4e3b  8d46e6           LEA AX,[BP + -0x1a]
1010:4e3e  16               PUSH SS
1010:4e3f  50               PUSH AX
1010:4e40  ff76f6           PUSH word ptr [BP + -0xa]
1010:4e43  56               PUSH SI
1010:4e44  9a7a731010       CALLF 0x1010:737a
1010:4e49  66837ee600       CMP dword ptr [BP + -0x1a],0x0
1010:4e4e  75bd             JNZ 0x1010:4e0d
LAB_1010_4e50:
1010:4e50  33c0             XOR AX,AX
1010:4e52  99               CWD
LAB_1010_4e53:
1010:4e53  8bc8             MOV CX,AX
1010:4e55  8956f6           MOV word ptr [BP + -0xa],DX
1010:4e58  8bc2             MOV AX,DX
1010:4e5a  8bf1             MOV SI,CX
1010:4e5c  8ec2             MOV ES,DX
1010:4e5e  0bc1             OR AX,CX
1010:4e60  750c             JNZ 0x1010:4e6e
1010:4e62  b006             MOV AL,0x6
1010:4e64  eb1a             JMP 0x1010:4e80
LAB_1010_4e66:
1010:4e66  8b46f8           MOV AX,word ptr [BP + -0x8]
1010:4e69  8b56fa           MOV DX,word ptr [BP + -0x6]
1010:4e6c  ebe5             JMP 0x1010:4e53
LAB_1010_4e6e:
1010:4e6e  268a4420         MOV AL,byte ptr ES:[SI + 0x20]
1010:4e72  8846ef           MOV byte ptr [BP + -0x11],AL
1010:4e75  268a4421         MOV AL,byte ptr ES:[SI + 0x21]
1010:4e79  8846ee           MOV byte ptr [BP + -0x12],AL
1010:4e7c  268a4420         MOV AL,byte ptr ES:[SI + 0x20]
LAB_1010_4e80:
1010:4e80  8846ef           MOV byte ptr [BP + -0x11],AL
1010:4e83  3c06             CMP AL,0x6
1010:4e85  755b             JNZ 0x1010:4ee2
1010:4e87  16               PUSH SS
1010:4e88  1f               POP DS
1010:4e89  668b46ea         MOV EAX,dword ptr [BP + -0x16]
1010:4e8d  050400           ADD AX,0x4
1010:4e90  6650             PUSH EAX
1010:4e92  c45e06           LES BX,[BP + 0x6]
1010:4e95  268a875d02       MOV AL,byte ptr ES:[BX + 0x25d]
1010:4e9a  50               PUSH AX
1010:4e9b  6626ffb7ba03     PUSH dword ptr ES:[BX + 0x3ba]
1010:4ea1  9a887c1010       CALLF 0x1010:7c88
1010:4ea6  8946fc           MOV word ptr [BP + -0x4],AX
1010:4ea9  8956fe           MOV word ptr [BP + -0x2],DX
LAB_1010_4eac:
1010:4eac  8b46f0           MOV AX,word ptr [BP + -0x10]
1010:4eaf  8b56f2           MOV DX,word ptr [BP + -0xe]
1010:4eb2  2b46fc           SUB AX,word ptr [BP + -0x4]
1010:4eb5  1b56fe           SBB DX,word ptr [BP + -0x2]
1010:4eb8  c45eea           LES BX,[BP + -0x16]
1010:4ebb  268b4f12         MOV CX,word ptr ES:[BX + 0x12]
1010:4ebf  268b7714         MOV SI,word ptr ES:[BX + 0x14]
1010:4ec3  2b4efc           SUB CX,word ptr [BP + -0x4]
1010:4ec6  1b76fe           SBB SI,word ptr [BP + -0x2]
1010:4ec9  3bf2             CMP SI,DX
1010:4ecb  7c19             JL 0x1010:4ee6
1010:4ecd  7f04             JG 0x1010:4ed3
1010:4ecf  3bc8             CMP CX,AX
1010:4ed1  7613             JBE 0x1010:4ee6
LAB_1010_4ed3:
1010:4ed3  8b46f0           MOV AX,word ptr [BP + -0x10]
1010:4ed6  8b56f2           MOV DX,word ptr [BP + -0xe]
1010:4ed9  2b46fc           SUB AX,word ptr [BP + -0x4]
1010:4edc  1b56fe           SBB DX,word ptr [BP + -0x2]
1010:4edf  eb1b             JMP 0x1010:4efc
LAB_1010_4ee2:
1010:4ee2  16               PUSH SS
1010:4ee3  1f               POP DS
1010:4ee4  ebc6             JMP 0x1010:4eac
LAB_1010_4ee6:
1010:4ee6  66268b4716       MOV EAX,dword ptr ES:[BX + 0x16]
1010:4eeb  662b46fc         SUB EAX,dword ptr [BP + -0x4]
1010:4eef  662d1e000000     SUB EAX,0x1e
1010:4ef5  668bd0           MOV EDX,EAX
1010:4ef8  66c1ea10         SHR EDX,0x10
LAB_1010_4efc:
1010:4efc  26894712         MOV word ptr ES:[BX + 0x12],AX
1010:4f00  26895714         MOV word ptr ES:[BX + 0x14],DX
1010:4f04  c45eea           LES BX,[BP + -0x16]
1010:4f07  66268b4712       MOV EAX,dword ptr ES:[BX + 0x12]
1010:4f0c  668946f0         MOV dword ptr [BP + -0x10],EAX
1010:4f10  8d46e2           LEA AX,[BP + -0x1e]
1010:4f13  16               PUSH SS
1010:4f14  50               PUSH AX
1010:4f15  668b4e06         MOV ECX,dword ptr [BP + 0x6]
1010:4f19  81c18003         ADD CX,0x380
1010:4f1d  6651             PUSH ECX
1010:4f1f  9a40731010       CALLF 0x1010:7340
1010:4f24  66837ee200       CMP dword ptr [BP + -0x1e],0x0
1010:4f29  0f852cfe         JNZ 0x1010:4d59
1010:4f2d  8b7606           MOV SI,word ptr [BP + 0x6]
LAB_1010_4f30:
1010:4f30  8bc6             MOV AX,SI
1010:4f32  8b5608           MOV DX,word ptr [BP + 0x8]
1010:4f35  058003           ADD AX,0x380
1010:4f38  52               PUSH DX
1010:4f39  50               PUSH AX
1010:4f3a  9a1c731010       CALLF 0x1010:731c
1010:4f3f  8e4608           MOV ES,word ptr [BP + 0x8]
1010:4f42  2689847803       MOV word ptr ES:[SI + 0x378],AX
1010:4f47  2689947a03       MOV word ptr ES:[SI + 0x37a],DX
1010:4f4c  268b847803       MOV AX,word ptr ES:[SI + 0x378]
1010:4f51  2689847c03       MOV word ptr ES:[SI + 0x37c],AX
1010:4f56  2689947e03       MOV word ptr ES:[SI + 0x37e],DX
1010:4f5b  668b46f0         MOV EAX,dword ptr [BP + -0x10]
1010:4f5f  8b56f2           MOV DX,word ptr [BP + -0xe]
1010:4f62  66268984b603     MOV dword ptr ES:[SI + 0x3b6],EAX
1010:4f68  83fa00           CMP DX,0x0
1010:4f6b  7d07             JGE 0x1010:4f74
1010:4f6d  66ff76f0         PUSH dword ptr [BP + -0x10]
1010:4f71  eb04             JMP 0x1010:4f77
LAB_1010_4f74:
1010:4f74  666a00           PUSH 0x0
LAB_1010_4f77:
1010:4f77  8e4608           MOV ES,word ptr [BP + 0x8]
1010:4f7a  6626ff7404       PUSH dword ptr ES:[SI + 0x4]
1010:4f7f  9ad6871010       CALLF 0x1010:87d6
1010:4f84  b001             MOV AL,0x1
1010:4f86  5e               POP SI
1010:4f87  5f               POP DI
1010:4f88  c9               LEAVE
1010:4f89  ca0400           RETF 0x4

; ==== audio_LoadTrack ====
1010:4f8c  c8120000         ENTER 0x12,0x0
1010:4f90  57               PUSH DI
1010:4f91  56               PUSH SI
1010:4f92  8b7606           MOV SI,word ptr [BP + 0x6]
1010:4f95  66ff7616         PUSH dword ptr [BP + 0x16]
1010:4f99  8e4608           MOV ES,word ptr [BP + 0x8]
1010:4f9c  6626ffb4ba03     PUSH dword ptr ES:[SI + 0x3ba]
1010:4fa2  9ae0851010       CALLF 0x1010:85e0
1010:4fa7  8846fb           MOV byte ptr [BP + -0x5],AL
1010:4faa  662bc0           SUB EAX,EAX
1010:4fad  668946f2         MOV dword ptr [BP + -0xe],EAX
1010:4fb1  99               CWD
1010:4fb2  8bf8             MOV DI,AX
1010:4fb4  8956fe           MOV word ptr [BP + -0x2],DX
1010:4fb7  807efb02         CMP byte ptr [BP + -0x5],0x2
1010:4fbb  750d             JNZ 0x1010:4fca
1010:4fbd  8bc6             MOV AX,SI
1010:4fbf  8b5608           MOV DX,word ptr [BP + 0x8]
1010:4fc2  05a203           ADD AX,0x3a2
1010:4fc5  8bf8             MOV DI,AX
1010:4fc7  8956fe           MOV word ptr [BP + -0x2],DX
LAB_1010_4fca:
1010:4fca  807efb00         CMP byte ptr [BP + -0x5],0x0
1010:4fce  750d             JNZ 0x1010:4fdd
1010:4fd0  8bc6             MOV AX,SI
1010:4fd2  8b5608           MOV DX,word ptr [BP + 0x8]
1010:4fd5  059603           ADD AX,0x396
1010:4fd8  8bf8             MOV DI,AX
1010:4fda  8956fe           MOV word ptr [BP + -0x2],DX
LAB_1010_4fdd:
1010:4fdd  807efb01         CMP byte ptr [BP + -0x5],0x1
1010:4fe1  750d             JNZ 0x1010:4ff0
1010:4fe3  8bc6             MOV AX,SI
1010:4fe5  8b5608           MOV DX,word ptr [BP + 0x8]
1010:4fe8  05ae03           ADD AX,0x3ae
1010:4feb  8bf8             MOV DI,AX
1010:4fed  8956fe           MOV word ptr [BP + -0x2],DX
LAB_1010_4ff0:
1010:4ff0  8bc2             MOV AX,DX
1010:4ff2  0bc7             OR AX,DI
1010:4ff4  7453             JZ 0x1010:5049
1010:4ff6  52               PUSH DX
1010:4ff7  57               PUSH DI
1010:4ff8  9a1c731010       CALLF 0x1010:731c
1010:4ffd  8946f2           MOV word ptr [BP + -0xe],AX
1010:5000  8956f4           MOV word ptr [BP + -0xc],DX
1010:5003  8bc2             MOV AX,DX
1010:5005  0b46f2           OR AX,word ptr [BP + -0xe]
1010:5008  743f             JZ 0x1010:5049
1010:500a  897efc           MOV word ptr [BP + -0x4],DI
LAB_1010_500d:
1010:500d  66ff7616         PUSH dword ptr [BP + 0x16]
1010:5011  66ff76f2         PUSH dword ptr [BP + -0xe]
1010:5015  ff76fe           PUSH word ptr [BP + -0x2]
1010:5018  57               PUSH DI
1010:5019  9a58771010       CALLF 0x1010:7758
1010:501e  8bf0             MOV SI,AX
1010:5020  8956f8           MOV word ptr [BP + -0x8],DX
1010:5023  050400           ADD AX,0x4
1010:5026  52               PUSH DX
1010:5027  50               PUSH AX
1010:5028  9a52120010       CALLF 0x1000:1252
1010:502d  83c408           ADD SP,0x8
1010:5030  0bc0             OR AX,AX
1010:5032  7440             JZ 0x1010:5074
1010:5034  8d46f2           LEA AX,[BP + -0xe]
1010:5037  16               PUSH SS
1010:5038  50               PUSH AX
1010:5039  ff76fe           PUSH word ptr [BP + -0x2]
1010:503c  57               PUSH DI
1010:503d  9a7a731010       CALLF 0x1010:737a
1010:5042  66837ef200       CMP dword ptr [BP + -0xe],0x0
1010:5047  75c4             JNZ 0x1010:500d
LAB_1010_5049:
1010:5049  33c0             XOR AX,AX
1010:504b  99               CWD
1010:504c  8bc8             MOV CX,AX
1010:504e  8956fe           MOV word ptr [BP + -0x2],DX
LAB_1010_5051:
1010:5051  8b46fe           MOV AX,word ptr [BP + -0x2]
1010:5054  8bf9             MOV DI,CX
1010:5056  8946f8           MOV word ptr [BP + -0x8],AX
1010:5059  0bc1             OR AX,CX
1010:505b  7521             JNZ 0x1010:507e
1010:505d  c45e12           LES BX,[BP + 0x12]
1010:5060  26c7070000       MOV word ptr ES:[BX],0x0
1010:5065  c45e0e           LES BX,[BP + 0xe]
1010:5068  662bc0           SUB EAX,EAX
1010:506b  66268907         MOV dword ptr ES:[BX],EAX
1010:506f  b006             MOV AL,0x6
1010:5071  e96c01           JMP 0x1010:51e0
LAB_1010_5074:
1010:5074  8b46f8           MOV AX,word ptr [BP + -0x8]
1010:5077  8bce             MOV CX,SI
1010:5079  8946fe           MOV word ptr [BP + -0x2],AX
1010:507c  ebd3             JMP 0x1010:5051
LAB_1010_507e:
1010:507e  c47606           LES SI,[BP + 0x6]
1010:5081  66268b847c03     MOV EAX,dword ptr ES:[SI + 0x37c]
1010:5087  268b947e03       MOV DX,word ptr ES:[SI + 0x37e]
1010:508c  662639847803     CMP dword ptr ES:[SI + 0x378],EAX
1010:5092  747c             JZ 0x1010:5110
1010:5094  16               PUSH SS
1010:5095  1f               POP DS
1010:5096  8946fc           MOV word ptr [BP + -0x4],AX
1010:5099  8956fe           MOV word ptr [BP + -0x2],DX
1010:509c  8d847c03         LEA AX,[SI + 0x37c]
1010:50a0  06               PUSH ES
1010:50a1  50               PUSH AX
1010:50a2  8d848003         LEA AX,[SI + 0x380]
1010:50a6  06               PUSH ES
1010:50a7  50               PUSH AX
1010:50a8  8946ee           MOV word ptr [BP + -0x12],AX
1010:50ab  8c46f0           MOV word ptr [BP + -0x10],ES
1010:50ae  9a7a731010       CALLF 0x1010:737a
1010:50b3  66ff76fc         PUSH dword ptr [BP + -0x4]
1010:50b7  66ff76ee         PUSH dword ptr [BP + -0x12]
1010:50bb  9a92771010       CALLF 0x1010:7792
LAB_1010_50c0:
1010:50c0  8e46f8           MOV ES,word ptr [BP + -0x8]
1010:50c3  26807d2002       CMP byte ptr ES:[DI + 0x20],0x2
1010:50c8  0f84ec00         JZ 0x1010:51b8
1010:50cc  807efb00         CMP byte ptr [BP + -0x5],0x0
1010:50d0  0f85be00         JNZ 0x1010:5192
1010:50d4  26ff7512         PUSH word ptr ES:[DI + 0x12]
1010:50d8  9a2400f012       CALLF 0x12f0:0024
1010:50dd  8e46f8           MOV ES,word ptr [BP + -0x8]
1010:50e0  26894514         MOV word ptr ES:[DI + 0x14],AX
1010:50e4  26895516         MOV word ptr ES:[DI + 0x16],DX
1010:50e8  8bc2             MOV AX,DX
1010:50ea  260b4514         OR AX,word ptr ES:[DI + 0x14]
1010:50ee  7424             JZ 0x1010:5114
1010:50f0  8e46f8           MOV ES,word ptr [BP + -0x8]
1010:50f3  26c6452002       MOV byte ptr ES:[DI + 0x20],0x2
1010:50f8  268b4512         MOV AX,word ptr ES:[DI + 0x12]
1010:50fc  c55e12           LDS BX,[BP + 0x12]
1010:50ff  8907             MOV word ptr [BX],AX
LAB_1010_5101:
1010:5101  66268b4514       MOV EAX,dword ptr ES:[DI + 0x14]
1010:5106  c55e0e           LDS BX,[BP + 0xe]
1010:5109  668907           MOV dword ptr [BX],EAX
1010:510c  e9c400           JMP 0x1010:51d3
LAB_1010_5110:
1010:5110  16               PUSH SS
1010:5111  1f               POP DS
1010:5112  ebac             JMP 0x1010:50c0
LAB_1010_5114:
1010:5114  8e4608           MOV ES,word ptr [BP + 0x8]
1010:5117  26c6845c0200     MOV byte ptr ES:[SI + 0x25c],0x0
1010:511d  26c45c08         LES BX,ES:[SI + 0x8]
1010:5121  6626ff7718       PUSH dword ptr ES:[BX + 0x18]
1010:5126  9aa6971010       CALLF 0x1010:97a6
1010:512b  8e4608           MOV ES,word ptr [BP + 0x8]
1010:512e  6626837c0e00     CMP dword ptr ES:[SI + 0xe],0x0
1010:5134  7431             JZ 0x1010:5167
1010:5136  26ff740c         PUSH word ptr ES:[SI + 0xc]
1010:513a  9a2800f012       CALLF 0x12f0:0028
1010:513f  8e4608           MOV ES,word ptr [BP + 0x8]
1010:5142  26ff740c         PUSH word ptr ES:[SI + 0xc]
1010:5146  9a2000f012       CALLF 0x12f0:0020
1010:514b  8e4608           MOV ES,word ptr [BP + 0x8]
1010:514e  26c7440c0000     MOV word ptr ES:[SI + 0xc],0x0
1010:5154  662bc0           SUB EAX,EAX
1010:5157  662689440e       MOV dword ptr ES:[SI + 0xe],EAX
1010:515c  6626894412       MOV dword ptr ES:[SI + 0x12],EAX
1010:5161  26c6845c0202     MOV byte ptr ES:[SI + 0x25c],0x2
LAB_1010_5167:
1010:5167  b8866f           MOV AX,0x6f86
1010:516a  b91010           MOV CX,0x1010
1010:516d  0bc8             OR CX,AX
1010:516f  741c             JZ 0x1010:518d
1010:5171  681010           PUSH 0x1010
1010:5174  50               PUSH AX
1010:5175  8e4608           MOV ES,word ptr [BP + 0x8]
1010:5178  26c45c08         LES BX,ES:[SI + 0x8]
1010:517c  6626ff7714       PUSH dword ptr ES:[BX + 0x14]
1010:5181  26c45f14         LES BX,ES:[BX + 0x14]
1010:5185  26c41f           LES BX,ES:[BX]
1010:5188  26ff9fec00       CALLF [BX + 0xec]
LAB_1010_518d:
1010:518d  b007             MOV AL,0x7
1010:518f  eb4f             JMP 0x1010:51e0
LAB_1010_5192:
1010:5192  26c6452002       MOV byte ptr ES:[DI + 0x20],0x2
1010:5197  268b4512         MOV AX,word ptr ES:[DI + 0x12]
1010:519b  c55e12           LDS BX,[BP + 0x12]
1010:519e  8907             MOV word ptr [BX],AX
1010:51a0  66268b4518       MOV EAX,dword ptr ES:[DI + 0x18]
1010:51a5  c55e0a           LDS BX,[BP + 0xa]
1010:51a8  668907           MOV dword ptr [BX],EAX
1010:51ab  c45e0e           LES BX,[BP + 0xe]
1010:51ae  662bc0           SUB EAX,EAX
1010:51b1  66268907         MOV dword ptr ES:[BX],EAX
1010:51b5  eb27             JMP 0x1010:51de
LAB_1010_51b8:
1010:51b8  268b4512         MOV AX,word ptr ES:[DI + 0x12]
1010:51bc  c55e12           LDS BX,[BP + 0x12]
1010:51bf  8907             MOV word ptr [BX],AX
1010:51c1  807efb00         CMP byte ptr [BP + -0x5],0x0
1010:51c5  0f8438ff         JZ 0x1010:5101
1010:51c9  c55e0e           LDS BX,[BP + 0xe]
1010:51cc  66c70700000000   MOV dword ptr [BX],0x0
LAB_1010_51d3:
1010:51d3  66268b4518       MOV EAX,dword ptr ES:[DI + 0x18]
1010:51d8  c55e0a           LDS BX,[BP + 0xa]
1010:51db  668907           MOV dword ptr [BX],EAX
LAB_1010_51de:
1010:51de  b008             MOV AL,0x8
LAB_1010_51e0:
1010:51e0  16               PUSH SS
1010:51e1  1f               POP DS
1010:51e2  5e               POP SI
1010:51e3  5f               POP DI
1010:51e4  c9               LEAVE
1010:51e5  ca1400           RETF 0x14

; ==== assetmgr_GetCurrentBuffer ====
1010:51e8  55               PUSH BP
1010:51e9  8bec             MOV BP,SP
1010:51eb  56               PUSH SI
1010:51ec  c55e06           LDS BX,[BP + 0x6]
1010:51ef  6683bf880300     CMP dword ptr [BX + 0x388],0x0
1010:51f5  7425             JZ 0x1010:521c
1010:51f7  83bf8c0300       CMP word ptr [BX + 0x38c],0x0
1010:51fc  741e             JZ 0x1010:521c
1010:51fe  668b878803       MOV EAX,dword ptr [BX + 0x388]
1010:5203  c4760e           LES SI,[BP + 0xe]
1010:5206  66268904         MOV dword ptr ES:[SI],EAX
1010:520a  668b878e03       MOV EAX,dword ptr [BX + 0x38e]
1010:520f  c4760a           LES SI,[BP + 0xa]
1010:5212  66268904         MOV dword ptr ES:[SI],EAX
1010:5216  b80100           MOV AX,0x1
1010:5219  eb03             JMP 0x1010:521e
LAB_1010_521c:
1010:521c  33c0             XOR AX,AX
LAB_1010_521e:
1010:521e  16               PUSH SS
1010:521f  1f               POP DS
1010:5220  5e               POP SI
1010:5221  c9               LEAVE
1010:5222  ca0c00           RETF 0xc

; ==== take_ResetCounters ====
1010:5226  c8960000         ENTER 0x96,0x0
1010:522a  57               PUSH DI
1010:522b  56               PUSH SI
1010:522c  8b7e06           MOV DI,word ptr [BP + 0x6]
1010:522f  662bc0           SUB EAX,EAX
1010:5232  668946ee         MOV dword ptr [BP + -0x12],EAX
1010:5236  99               CWD
1010:5237  8bf0             MOV SI,AX
1010:5239  8956f8           MOV word ptr [BP + -0x8],DX
1010:523c  8946f2           MOV word ptr [BP + -0xe],AX
1010:523f  8946f4           MOV word ptr [BP + -0xc],AX
1010:5242  8e4608           MOV ES,word ptr [BP + 0x8]
1010:5245  66268b857003     MOV EAX,dword ptr ES:[DI + 0x370]
1010:524b  662639856c03     CMP dword ptr ES:[DI + 0x36c],EAX
1010:5251  7e0c             JLE 0x1010:525f
1010:5253  66268b856c03     MOV EAX,dword ptr ES:[DI + 0x36c]
1010:5259  662689857003     MOV dword ptr ES:[DI + 0x370],EAX
LAB_1010_525f:
1010:525f  8e4608           MOV ES,word ptr [BP + 0x8]
1010:5262  662bc0           SUB EAX,EAX
1010:5265  662689856c03     MOV dword ptr ES:[DI + 0x36c],EAX
1010:526b  662689857403     MOV dword ptr ES:[DI + 0x374],EAX
1010:5271  8946fa           MOV word ptr [BP + -0x6],AX
LAB_1010_5274:
1010:5274  8b46fa           MOV AX,word ptr [BP + -0x6]
1010:5277  0bc0             OR AX,AX
1010:5279  7409             JZ 0x1010:5284
1010:527b  48               DEC AX
1010:527c  7410             JZ 0x1010:528e
1010:527e  48               DEC AX
1010:527f  7417             JZ 0x1010:5298
1010:5281  eb22             JMP 0x1010:52a5
LAB_1010_5284:
1010:5284  8bc7             MOV AX,DI
1010:5286  8b5608           MOV DX,word ptr [BP + 0x8]
1010:5289  05a203           ADD AX,0x3a2
1010:528c  eb12             JMP 0x1010:52a0
LAB_1010_528e:
1010:528e  8bc7             MOV AX,DI
1010:5290  8b5608           MOV DX,word ptr [BP + 0x8]
1010:5293  059603           ADD AX,0x396
1010:5296  eb08             JMP 0x1010:52a0
LAB_1010_5298:
1010:5298  8bc7             MOV AX,DI
1010:529a  8b5608           MOV DX,word ptr [BP + 0x8]
1010:529d  05ae03           ADD AX,0x3ae
LAB_1010_52a0:
1010:52a0  8bf0             MOV SI,AX
1010:52a2  8956f8           MOV word ptr [BP + -0x8],DX
LAB_1010_52a5:
1010:52a5  ff76f8           PUSH word ptr [BP + -0x8]
1010:52a8  56               PUSH SI
1010:52a9  9a1c731010       CALLF 0x1010:731c
1010:52ae  8946ee           MOV word ptr [BP + -0x12],AX
1010:52b1  8956f0           MOV word ptr [BP + -0x10],DX
1010:52b4  8bc2             MOV AX,DX
1010:52b6  0b46ee           OR AX,word ptr [BP + -0x12]
1010:52b9  0f849c00         JZ 0x1010:5359
1010:52bd  8976f6           MOV word ptr [BP + -0xa],SI
LAB_1010_52c0:
1010:52c0  66ff76ee         PUSH dword ptr [BP + -0x12]
1010:52c4  66ff76f6         PUSH dword ptr [BP + -0xa]
1010:52c8  9a58771010       CALLF 0x1010:7758
1010:52cd  8bf8             MOV DI,AX
1010:52cf  8956f4           MOV word ptr [BP + -0xc],DX
1010:52d2  8d46ee           LEA AX,[BP + -0x12]
1010:52d5  16               PUSH SS
1010:52d6  50               PUSH AX
1010:52d7  66ff76f6         PUSH dword ptr [BP + -0xa]
1010:52db  9a7a731010       CALLF 0x1010:737a
1010:52e0  8e46f4           MOV ES,word ptr [BP + -0xc]
1010:52e3  66268b4518       MOV EAX,dword ptr ES:[DI + 0x18]
1010:52e8  c45e06           LES BX,[BP + 0x6]
1010:52eb  662601876c03     ADD dword ptr ES:[BX + 0x36c],EAX
1010:52f1  837efa01         CMP word ptr [BP + -0x6],0x1
1010:52f5  7553             JNZ 0x1010:534a
1010:52f7  6a2e             PUSH 0x2e
1010:52f9  8bc7             MOV AX,DI
1010:52fb  8b56f4           MOV DX,word ptr [BP + -0xc]
1010:52fe  050400           ADD AX,0x4
1010:5301  52               PUSH DX
1010:5302  50               PUSH AX
1010:5303  9afe120010       CALLF 0x1000:12fe
1010:5308  83c406           ADD SP,0x6
1010:530b  8bf0             MOV SI,AX
1010:530d  8956fe           MOV word ptr [BP + -0x2],DX
1010:5310  0bd0             OR DX,AX
1010:5312  7436             JZ 0x1010:534a
1010:5314  8e46fe           MOV ES,word ptr [BP + -0x2]
1010:5317  268a4401         MOV AL,byte ptr ES:[SI + 0x1]
1010:531b  98               CBW
1010:531c  8bd8             MOV BX,AX
1010:531e  f687870a04       TEST byte ptr [BX + 0xa87],0x4
1010:5323  7425             JZ 0x1010:534a
1010:5325  268a4402         MOV AL,byte ptr ES:[SI + 0x2]
1010:5329  98               CBW
1010:532a  8bd8             MOV BX,AX
1010:532c  f687870a04       TEST byte ptr [BX + 0xa87],0x4
1010:5331  7417             JZ 0x1010:534a
1010:5333  268a4403         MOV AL,byte ptr ES:[SI + 0x3]
1010:5337  98               CBW
1010:5338  8bd8             MOV BX,AX
1010:533a  f687870a04       TEST byte ptr [BX + 0xa87],0x4
1010:533f  7409             JZ 0x1010:534a
1010:5341  c45e06           LES BX,[BP + 0x6]
1010:5344  6626ff877403     INC dword ptr ES:[BX + 0x374]
LAB_1010_534a:
1010:534a  66837eee00       CMP dword ptr [BP + -0x12],0x0
1010:534f  0f856dff         JNZ 0x1010:52c0
1010:5353  897ef2           MOV word ptr [BP + -0xe],DI
1010:5356  8b76f6           MOV SI,word ptr [BP + -0xa]
LAB_1010_5359:
1010:5359  ff46fa           INC word ptr [BP + -0x6]
1010:535c  837efa03         CMP word ptr [BP + -0x6],0x3
1010:5360  7c7c             JL 0x1010:53de
1010:5362  833e740200       CMP word ptr [0x274],0x0
1010:5367  0f84c100         JZ 0x1010:542c
1010:536b  c45e06           LES BX,[BP + 0x6]
1010:536e  66268b877003     MOV EAX,dword ptr ES:[BX + 0x370]
1010:5374  268b977203       MOV DX,word ptr ES:[BX + 0x372]
1010:5379  662639876c03     CMP dword ptr ES:[BX + 0x36c],EAX
1010:537f  7c63             JL 0x1010:53e4
1010:5381  66837ef200       CMP dword ptr [BP + -0xe],0x0
1010:5386  0f84a200         JZ 0x1010:542c
1010:538a  8b5ef2           MOV BX,word ptr [BP + -0xe]
1010:538d  8b4ef4           MOV CX,word ptr [BP + -0xc]
1010:5390  83c304           ADD BX,0x4
1010:5393  8bfb             MOV DI,BX
1010:5395  bea005           MOV SI,0x5a0
1010:5398  8ec1             MOV ES,CX
1010:539a  1e               PUSH DS
1010:539b  b9ffff           MOV CX,0xffff
1010:539e  33c0             XOR AX,AX
1010:53a0  f2ae             SCASB.REPNE ES:DI
1010:53a2  f7d1             NOT CX
1010:53a4  2bf9             SUB DI,CX
1010:53a6  87fe             XCHG SI,DI
1010:53a8  1e               PUSH DS
1010:53a9  06               PUSH ES
1010:53aa  1f               POP DS
1010:53ab  07               POP ES
1010:53ac  d1e9             SHR CX,0x1
1010:53ae  f3a5             MOVSW.REP ES:DI,SI
1010:53b0  13c9             ADC CX,CX
1010:53b2  f3a4             MOVSB.REP ES:DI,SI
1010:53b4  1f               POP DS
1010:53b5  1e               PUSH DS
1010:53b6  68a005           PUSH 0x5a0
1010:53b9  c45e06           LES BX,[BP + 0x6]
1010:53bc  6626ffb77403     PUSH dword ptr ES:[BX + 0x374]
1010:53c2  50               PUSH AX
1010:53c3  680004           PUSH 0x400
1010:53c6  66268b876c03     MOV EAX,dword ptr ES:[BX + 0x36c]
1010:53cc  6659             POP ECX
1010:53ce  6699             CDQ
1010:53d0  66f7f9           IDIV ECX
1010:53d3  6650             PUSH EAX
1010:53d5  681010           PUSH 0x1010
1010:53d8  68ba6f           PUSH 0x6fba
1010:53db  eb2a             JMP 0x1010:5407
LAB_1010_53de:
1010:53de  8b7e06           MOV DI,word ptr [BP + 0x6]
1010:53e1  e990fe           JMP 0x1010:5274
LAB_1010_53e4:
1010:53e4  1e               PUSH DS
1010:53e5  68a005           PUSH 0x5a0
1010:53e8  6626ffb77403     PUSH dword ptr ES:[BX + 0x374]
1010:53ee  666800040000     PUSH 0x400
1010:53f4  52               PUSH DX
1010:53f5  50               PUSH AX
1010:53f6  6658             POP EAX
1010:53f8  6659             POP ECX
1010:53fa  6699             CDQ
1010:53fc  66f7f9           IDIV ECX
1010:53ff  6650             PUSH EAX
1010:5401  681010           PUSH 0x1010
1010:5404  680070           PUSH 0x7000
LAB_1010_5407:
1010:5407  8d866aff         LEA AX,[BP + 0xff6a]
1010:540b  16               PUSH SS
1010:540c  50               PUSH AX
1010:540d  9ac6070010       CALLF 0x1000:07c6
1010:5412  83c414           ADD SP,0x14
1010:5415  8d866aff         LEA AX,[BP + 0xff6a]
1010:5419  16               PUSH SS
1010:541a  50               PUSH AX
1010:541b  c45e06           LES BX,[BP + 0x6]
1010:541e  26c45f08         LES BX,ES:[BX + 0x8]
1010:5422  6626ff7708       PUSH dword ptr ES:[BX + 0x8]
1010:5427  9a94cf0810       CALLF 0x1008:cf94
LAB_1010_542c:
1010:542c  5e               POP SI
1010:542d  5f               POP DI
1010:542e  c9               LEAVE
1010:542f  ca0400           RETF 0x4

; ==== assetmgr_LoadFile ====
1010:5432  c8120000         ENTER 0x12,0x0
1010:5436  57               PUSH DI
1010:5437  56               PUSH SI
1010:5438  8b7e0e           MOV DI,word ptr [BP + 0xe]
1010:543b  6a5c             PUSH 0x5c
1010:543d  ff7610           PUSH word ptr [BP + 0x10]
1010:5440  57               PUSH DI
1010:5441  9afe120010       CALLF 0x1000:12fe
1010:5446  83c406           ADD SP,0x6
1010:5449  8bf0             MOV SI,AX
1010:544b  8956f0           MOV word ptr [BP + -0x10],DX
1010:544e  0bd0             OR DX,AX
1010:5450  750a             JNZ 0x1010:545c
1010:5452  8b4610           MOV AX,word ptr [BP + 0x10]
1010:5455  8bf7             MOV SI,DI
1010:5457  8946f0           MOV word ptr [BP + -0x10],AX
1010:545a  eb01             JMP 0x1010:545d
LAB_1010_545c:
1010:545c  46               INC SI
LAB_1010_545d:
1010:545d  8b7e06           MOV DI,word ptr [BP + 0x6]
1010:5460  ff76f0           PUSH word ptr [BP + -0x10]
1010:5463  56               PUSH SI
1010:5464  8e4608           MOV ES,word ptr [BP + 0x8]
1010:5467  6626ffb5ba03     PUSH dword ptr ES:[DI + 0x3ba]
1010:546d  9ae0851010       CALLF 0x1010:85e0
1010:5472  8846f3           MOV byte ptr [BP + -0xd],AL
1010:5475  3c03             CMP AL,0x3
1010:5477  755f             JNZ 0x1010:54d8
1010:5479  8e4608           MOV ES,word ptr [BP + 0x8]
1010:547c  268b450c         MOV AX,word ptr ES:[DI + 0xc]
1010:5480  2689858c03       MOV word ptr ES:[DI + 0x38c],AX
1010:5485  66268b450e       MOV EAX,dword ptr ES:[DI + 0xe]
1010:548a  662689858803     MOV dword ptr ES:[DI + 0x388],EAX
1010:5490  668b460a         MOV EAX,dword ptr [BP + 0xa]
1010:5494  662689858e03     MOV dword ptr ES:[DI + 0x38e],EAX
1010:549a  26c7450c0000     MOV word ptr ES:[DI + 0xc],0x0
1010:54a0  662bc0           SUB EAX,EAX
1010:54a3  662689450e       MOV dword ptr ES:[DI + 0xe],EAX
1010:54a8  6626894512       MOV dword ptr ES:[DI + 0x12],EAX
1010:54ad  26c6855c0205     MOV byte ptr ES:[DI + 0x25c],0x5
1010:54b3  2680bd5d0202     CMP byte ptr ES:[DI + 0x25d],0x2
1010:54b9  7511             JNZ 0x1010:54cc
1010:54bb  8e4608           MOV ES,word ptr [BP + 0x8]
1010:54be  26c45d08         LES BX,ES:[DI + 0x8]
1010:54c2  6626ff7718       PUSH dword ptr ES:[BX + 0x18]
1010:54c7  9aa6971010       CALLF 0x1010:97a6
LAB_1010_54cc:
1010:54cc  8e4608           MOV ES,word ptr [BP + 0x8]
1010:54cf  26c6855e0202     MOV byte ptr ES:[DI + 0x25e],0x2
1010:54d5  e94403           JMP 0x1010:581c
LAB_1010_54d8:
1010:54d8  8976ee           MOV word ptr [BP + -0x12],SI
1010:54db  6a28             PUSH 0x28
1010:54dd  9a76830010       CALLF 0x1000:8376
1010:54e2  83c402           ADD SP,0x2
1010:54e5  8bf0             MOV SI,AX
1010:54e7  8956fe           MOV word ptr [BP + -0x2],DX
1010:54ea  0bd0             OR DX,AX
1010:54ec  7444             JZ 0x1010:5532
1010:54ee  8e5efe           MOV DS,word ptr [BP + -0x2]
1010:54f1  c704122d         MOV word ptr [SI],0x2d12
1010:54f5  c744021010       MOV word ptr [SI + 0x2],0x1010
1010:54fa  c704c672         MOV word ptr [SI],0x72c6
1010:54fe  c744021010       MOV word ptr [SI + 0x2],0x1010
1010:5503  c6440400         MOV byte ptr [SI + 0x4],0x0
1010:5507  c744120000       MOV word ptr [SI + 0x12],0x0
1010:550c  662bc0           SUB EAX,EAX
1010:550f  66894414         MOV dword ptr [SI + 0x14],EAX
1010:5513  884420           MOV byte ptr [SI + 0x20],AL
1010:5516  89441a           MOV word ptr [SI + 0x1a],AX
1010:5519  894418           MOV word ptr [SI + 0x18],AX
1010:551c  89441e           MOV word ptr [SI + 0x1e],AX
1010:551f  89441c           MOV word ptr [SI + 0x1c],AX
1010:5522  884421           MOV byte ptr [SI + 0x21],AL
1010:5525  884422           MOV byte ptr [SI + 0x22],AL
1010:5528  8c5ef6           MOV word ptr [BP + -0xa],DS
1010:552b  8976f4           MOV word ptr [BP + -0xc],SI
1010:552e  16               PUSH SS
1010:552f  1f               POP DS
1010:5530  eb08             JMP 0x1010:553a
LAB_1010_5532:
1010:5532  33c0             XOR AX,AX
1010:5534  99               CWD
1010:5535  8bf0             MOV SI,AX
1010:5537  8956f6           MOV word ptr [BP + -0xa],DX
LAB_1010_553a:
1010:553a  8b46f6           MOV AX,word ptr [BP + -0xa]
1010:553d  0bc6             OR AX,SI
1010:553f  0f857b01         JNZ 0x1010:56be
1010:5543  666a28           PUSH 0x28
1010:5546  ff7608           PUSH word ptr [BP + 0x8]
1010:5549  57               PUSH DI
1010:554a  9a66381010       CALLF 0x1010:3866
1010:554f  8946f8           MOV word ptr [BP + -0x8],AX
1010:5552  8956fa           MOV word ptr [BP + -0x6],DX
1010:5555  0bd2             OR DX,DX
1010:5557  7506             JNZ 0x1010:555f
1010:5559  0bc0             OR AX,AX
1010:555b  0f849800         JZ 0x1010:55f7
LAB_1010_555f:
1010:555f  8976f4           MOV word ptr [BP + -0xc],SI
1010:5562  8bfe             MOV DI,SI
LAB_1010_5564:
1010:5564  8b46f6           MOV AX,word ptr [BP + -0xa]
1010:5567  0bc7             OR AX,DI
1010:5569  0f858100         JNZ 0x1010:55ee
1010:556d  6a28             PUSH 0x28
1010:556f  9a76830010       CALLF 0x1000:8376
1010:5574  83c402           ADD SP,0x2
1010:5577  8bf0             MOV SI,AX
1010:5579  8956fe           MOV word ptr [BP + -0x2],DX
1010:557c  0bd0             OR DX,AX
1010:557e  7444             JZ 0x1010:55c4
1010:5580  8e5efe           MOV DS,word ptr [BP + -0x2]
1010:5583  c704122d         MOV word ptr [SI],0x2d12
1010:5587  c744021010       MOV word ptr [SI + 0x2],0x1010
1010:558c  c704c672         MOV word ptr [SI],0x72c6
1010:5590  c744021010       MOV word ptr [SI + 0x2],0x1010
1010:5595  c6440400         MOV byte ptr [SI + 0x4],0x0
1010:5599  c744120000       MOV word ptr [SI + 0x12],0x0
1010:559e  662bc0           SUB EAX,EAX
1010:55a1  66894414         MOV dword ptr [SI + 0x14],EAX
1010:55a5  884420           MOV byte ptr [SI + 0x20],AL
1010:55a8  89441a           MOV word ptr [SI + 0x1a],AX
1010:55ab  894418           MOV word ptr [SI + 0x18],AX
1010:55ae  89441e           MOV word ptr [SI + 0x1e],AX
1010:55b1  89441c           MOV word ptr [SI + 0x1c],AX
1010:55b4  884421           MOV byte ptr [SI + 0x21],AL
1010:55b7  884422           MOV byte ptr [SI + 0x22],AL
1010:55ba  8bfe             MOV DI,SI
1010:55bc  8c5ef6           MOV word ptr [BP + -0xa],DS
1010:55bf  16               PUSH SS
1010:55c0  1f               POP DS
1010:55c1  eb09             JMP 0x1010:55cc
LAB_1010_55c4:
1010:55c4  33c0             XOR AX,AX
1010:55c6  99               CWD
1010:55c7  8bf8             MOV DI,AX
1010:55c9  8956f6           MOV word ptr [BP + -0xa],DX
LAB_1010_55cc:
1010:55cc  8b46f6           MOV AX,word ptr [BP + -0xa]
1010:55cf  0bc7             OR AX,DI
1010:55d1  7512             JNZ 0x1010:55e5
1010:55d3  666a28           PUSH 0x28
1010:55d6  66ff7606         PUSH dword ptr [BP + 0x6]
1010:55da  9a66381010       CALLF 0x1010:3866
1010:55df  8946f8           MOV word ptr [BP + -0x8],AX
1010:55e2  8956fa           MOV word ptr [BP + -0x6],DX
LAB_1010_55e5:
1010:55e5  66837ef800       CMP dword ptr [BP + -0x8],0x0
1010:55ea  0f8576ff         JNZ 0x1010:5564
LAB_1010_55ee:
1010:55ee  897ef4           MOV word ptr [BP + -0xc],DI
1010:55f1  8b7e06           MOV DI,word ptr [BP + 0x6]
1010:55f4  8b76f4           MOV SI,word ptr [BP + -0xc]
LAB_1010_55f7:
1010:55f7  8b46f6           MOV AX,word ptr [BP + -0xa]
1010:55fa  0bc6             OR AX,SI
1010:55fc  0f85be00         JNZ 0x1010:56be
1010:5600  8e4608           MOV ES,word ptr [BP + 0x8]
1010:5603  6626837d0e00     CMP dword ptr ES:[DI + 0xe],0x0
1010:5609  7431             JZ 0x1010:563c
1010:560b  26ff750c         PUSH word ptr ES:[DI + 0xc]
1010:560f  9a2800f012       CALLF 0x12f0:0028
1010:5614  8e4608           MOV ES,word ptr [BP + 0x8]
1010:5617  26ff750c         PUSH word ptr ES:[DI + 0xc]
1010:561b  9a2000f012       CALLF 0x12f0:0020
1010:5620  8e4608           MOV ES,word ptr [BP + 0x8]
1010:5623  26c7450c0000     MOV word ptr ES:[DI + 0xc],0x0
1010:5629  662bc0           SUB EAX,EAX
1010:562c  662689450e       MOV dword ptr ES:[DI + 0xe],EAX
1010:5631  6626894512       MOV dword ptr ES:[DI + 0x12],EAX
1010:5636  26c6855c0202     MOV byte ptr ES:[DI + 0x25c],0x2
LAB_1010_563c:
1010:563c  8e4608           MOV ES,word ptr [BP + 0x8]
1010:563f  26c6855c0200     MOV byte ptr ES:[DI + 0x25c],0x0
1010:5645  26c45d08         LES BX,ES:[DI + 0x8]
1010:5649  6626ff7718       PUSH dword ptr ES:[BX + 0x18]
1010:564e  9aa6971010       CALLF 0x1010:97a6
1010:5653  8e4608           MOV ES,word ptr [BP + 0x8]
1010:5656  6626837d0e00     CMP dword ptr ES:[DI + 0xe],0x0
1010:565c  7431             JZ 0x1010:568f
1010:565e  26ff750c         PUSH word ptr ES:[DI + 0xc]
1010:5662  9a2800f012       CALLF 0x12f0:0028
1010:5667  8e4608           MOV ES,word ptr [BP + 0x8]
1010:566a  26ff750c         PUSH word ptr ES:[DI + 0xc]
1010:566e  9a2000f012       CALLF 0x12f0:0020
1010:5673  8e4608           MOV ES,word ptr [BP + 0x8]
1010:5676  26c7450c0000     MOV word ptr ES:[DI + 0xc],0x0
1010:567c  662bc0           SUB EAX,EAX
1010:567f  662689450e       MOV dword ptr ES:[DI + 0xe],EAX
1010:5684  6626894512       MOV dword ptr ES:[DI + 0x12],EAX
1010:5689  26c6855c0202     MOV byte ptr ES:[DI + 0x25c],0x2
LAB_1010_568f:
1010:568f  b84670           MOV AX,0x7046
1010:5692  b91010           MOV CX,0x1010
1010:5695  0bc8             OR CX,AX
1010:5697  741c             JZ 0x1010:56b5
1010:5699  681010           PUSH 0x1010
1010:569c  50               PUSH AX
1010:569d  8e4608           MOV ES,word ptr [BP + 0x8]
1010:56a0  26c45d08         LES BX,ES:[DI + 0x8]
1010:56a4  6626ff7714       PUSH dword ptr ES:[BX + 0x14]
1010:56a9  26c45f14         LES BX,ES:[BX + 0x14]
1010:56ad  26c41f           LES BX,ES:[BX]
1010:56b0  26ff9fec00       CALLF [BX + 0xec]
LAB_1010_56b5:
1010:56b5  b009             MOV AL,0x9
1010:56b7  5e               POP SI
1010:56b8  5f               POP DI
1010:56b9  c9               LEAVE
1010:56ba  ca0c00           RETF 0xc
LAB_1010_56be:
1010:56be  8976f4           MOV word ptr [BP + -0xc],SI
1010:56c1  8bde             MOV BX,SI
1010:56c3  8b4ef6           MOV CX,word ptr [BP + -0xa]
1010:56c6  83c304           ADD BX,0x4
1010:56c9  1e               PUSH DS
1010:56ca  8bf3             MOV SI,BX
1010:56cc  8ed9             MOV DS,CX
1010:56ce  c47eee           LES DI,[BP + -0x12]
1010:56d1  b9ffff           MOV CX,0xffff
1010:56d4  33c0             XOR AX,AX
1010:56d6  f2ae             SCASB.REPNE ES:DI
1010:56d8  f7d1             NOT CX
1010:56da  2bf9             SUB DI,CX
1010:56dc  87fe             XCHG SI,DI
1010:56de  1e               PUSH DS
1010:56df  06               PUSH ES
1010:56e0  1f               POP DS
1010:56e1  07               POP ES
1010:56e2  d1e9             SHR CX,0x1
1010:56e4  f3a5             MOVSW.REP ES:DI,SI
1010:56e6  13c9             ADC CX,CX
1010:56e8  f3a4             MOVSB.REP ES:DI,SI
1010:56ea  1f               POP DS
1010:56eb  c45e06           LES BX,[BP + 0x6]
1010:56ee  268b470c         MOV AX,word ptr ES:[BX + 0xc]
1010:56f2  c45ef4           LES BX,[BP + -0xc]
1010:56f5  26894712         MOV word ptr ES:[BX + 0x12],AX
1010:56f9  6626c7471400000000 MOV dword ptr ES:[BX + 0x14],0x0
1010:5702  26c6472001       MOV byte ptr ES:[BX + 0x20],0x1
1010:5707  668b460a         MOV EAX,dword ptr [BP + 0xa]
1010:570b  6626894718       MOV dword ptr ES:[BX + 0x18],EAX
1010:5710  6626c7471c00000000 MOV dword ptr ES:[BX + 0x1c],0x0
1010:5719  c45e06           LES BX,[BP + 0x6]
1010:571c  26ff770c         PUSH word ptr ES:[BX + 0xc]
1010:5720  9a2800f012       CALLF 0x12f0:0028
1010:5725  c45e06           LES BX,[BP + 0x6]
1010:5728  662bc0           SUB EAX,EAX
1010:572b  2689470c         MOV word ptr ES:[BX + 0xc],AX
1010:572f  662689470e       MOV dword ptr ES:[BX + 0xe],EAX
1010:5734  6626894712       MOV dword ptr ES:[BX + 0x12],EAX
1010:5739  26c6875c0202     MOV byte ptr ES:[BX + 0x25c],0x2
1010:573f  8a46f3           MOV AL,byte ptr [BP + -0xd]
1010:5742  0bc0             OR AX,AX
1010:5744  0f848a00         JZ 0x1010:57d2
1010:5748  48               DEC AX
1010:5749  0f849700         JZ 0x1010:57e4
1010:574d  48               DEC AX
1010:574e  0f84a400         JZ 0x1010:57f6
1010:5752  c45e06           LES BX,[BP + 0x6]
1010:5755  26c6875c0200     MOV byte ptr ES:[BX + 0x25c],0x0
1010:575b  26c45f08         LES BX,ES:[BX + 0x8]
1010:575f  6626ff7718       PUSH dword ptr ES:[BX + 0x18]
1010:5764  9aa6971010       CALLF 0x1010:97a6
1010:5769  c45e06           LES BX,[BP + 0x6]
1010:576c  6626837f0e00     CMP dword ptr ES:[BX + 0xe],0x0
1010:5772  742f             JZ 0x1010:57a3
1010:5774  26ff770c         PUSH word ptr ES:[BX + 0xc]
1010:5778  9a2800f012       CALLF 0x12f0:0028
1010:577d  c45e06           LES BX,[BP + 0x6]
1010:5780  26ff770c         PUSH word ptr ES:[BX + 0xc]
1010:5784  9a2000f012       CALLF 0x12f0:0020
1010:5789  c45e06           LES BX,[BP + 0x6]
1010:578c  662bc0           SUB EAX,EAX
1010:578f  2689470c         MOV word ptr ES:[BX + 0xc],AX
1010:5793  662689470e       MOV dword ptr ES:[BX + 0xe],EAX
1010:5798  6626894712       MOV dword ptr ES:[BX + 0x12],EAX
1010:579d  26c6875c0202     MOV byte ptr ES:[BX + 0x25c],0x2
LAB_1010_57a3:
1010:57a3  b87a70           MOV AX,0x707a
1010:57a6  b91010           MOV CX,0x1010
1010:57a9  0bc8             OR CX,AX
1010:57ab  741c             JZ 0x1010:57c9
1010:57ad  681010           PUSH 0x1010
1010:57b0  50               PUSH AX
1010:57b1  c45e06           LES BX,[BP + 0x6]
1010:57b4  26c45f08         LES BX,ES:[BX + 0x8]
1010:57b8  6626ff7714       PUSH dword ptr ES:[BX + 0x14]
1010:57bd  26c45f14         LES BX,ES:[BX + 0x14]
1010:57c1  26c41f           LES BX,ES:[BX]
1010:57c4  26ff9fec00       CALLF [BX + 0xec]
LAB_1010_57c9:
1010:57c9  b00a             MOV AL,0xa
1010:57cb  5e               POP SI
1010:57cc  5f               POP DI
1010:57cd  c9               LEAVE
1010:57ce  ca0c00           RETF 0xc
LAB_1010_57d2:
1010:57d2  8b7e06           MOV DI,word ptr [BP + 0x6]
1010:57d5  66ff76f4         PUSH dword ptr [BP + -0xc]
1010:57d9  8bc7             MOV AX,DI
1010:57db  8b5608           MOV DX,word ptr [BP + 0x8]
1010:57de  059603           ADD AX,0x396
1010:57e1  eb22             JMP 0x1010:5805
LAB_1010_57e4:
1010:57e4  8b7e06           MOV DI,word ptr [BP + 0x6]
1010:57e7  66ff76f4         PUSH dword ptr [BP + -0xc]
1010:57eb  8bc7             MOV AX,DI
1010:57ed  8b5608           MOV DX,word ptr [BP + 0x8]
1010:57f0  05ae03           ADD AX,0x3ae
1010:57f3  eb10             JMP 0x1010:5805
LAB_1010_57f6:
1010:57f6  8b7e06           MOV DI,word ptr [BP + 0x6]
1010:57f9  66ff76f4         PUSH dword ptr [BP + -0xc]
1010:57fd  8bc7             MOV AX,DI
1010:57ff  8b5608           MOV DX,word ptr [BP + 0x8]
1010:5802  05a203           ADD AX,0x3a2
LAB_1010_5805:
1010:5805  52               PUSH DX
1010:5806  50               PUSH AX
1010:5807  9a6c761010       CALLF 0x1010:766c
1010:580c  8e4608           MOV ES,word ptr [BP + 0x8]
1010:580f  26c6855e0202     MOV byte ptr ES:[DI + 0x25e],0x2
1010:5815  06               PUSH ES
1010:5816  57               PUSH DI
1010:5817  9a26521010       CALLF 0x1010:5226
LAB_1010_581c:
1010:581c  b008             MOV AL,0x8
1010:581e  5e               POP SI
1010:581f  5f               POP DI
1010:5820  c9               LEAVE
1010:5821  ca0c00           RETF 0xc

; ==== asset_UnlockData ====
1010:5824  55               PUSH BP
1010:5825  8bec             MOV BP,SP
1010:5827  56               PUSH SI
1010:5828  8b7606           MOV SI,word ptr [BP + 0x6]
1010:582b  8e4608           MOV ES,word ptr [BP + 0x8]
1010:582e  268b4410         MOV AX,word ptr ES:[SI + 0x10]
1010:5832  260b440e         OR AX,word ptr ES:[SI + 0xe]
1010:5836  7431             JZ 0x1010:5869
1010:5838  26ff740c         PUSH word ptr ES:[SI + 0xc]
1010:583c  9a2800f012       CALLF 0x12f0:0028
1010:5841  8e4608           MOV ES,word ptr [BP + 0x8]
1010:5844  26ff740c         PUSH word ptr ES:[SI + 0xc]
1010:5848  9a2000f012       CALLF 0x12f0:0020
1010:584d  8e4608           MOV ES,word ptr [BP + 0x8]
1010:5850  26c7440c0000     MOV word ptr ES:[SI + 0xc],0x0
1010:5856  662bc0           SUB EAX,EAX
1010:5859  662689440e       MOV dword ptr ES:[SI + 0xe],EAX
1010:585e  6626894412       MOV dword ptr ES:[SI + 0x12],EAX
1010:5863  26c6845c0202     MOV byte ptr ES:[SI + 0x25c],0x2
LAB_1010_5869:
1010:5869  b008             MOV AL,0x8
1010:586b  5e               POP SI
1010:586c  c9               LEAVE
1010:586d  ca0800           RETF 0x8

; ==== dat_ReadToGlobal ====
1010:5870  c8040000         ENTER 0x4,0x0
1010:5874  56               PUSH SI
1010:5875  8b7606           MOV SI,word ptr [BP + 0x6]
1010:5878  6a42             PUSH 0x42
1010:587a  66ff760e         PUSH dword ptr [BP + 0xe]
1010:587e  9a1800f012       CALLF 0x12f0:0018
1010:5883  8e4608           MOV ES,word ptr [BP + 0x8]
1010:5886  2689440c         MOV word ptr ES:[SI + 0xc],AX
1010:588a  0bc0             OR AX,AX
1010:588c  0f85f200         JNZ 0x1010:5982
1010:5890  66ff760e         PUSH dword ptr [BP + 0xe]
1010:5894  ff7608           PUSH word ptr [BP + 0x8]
1010:5897  56               PUSH SI
1010:5898  9a66381010       CALLF 0x1010:3866
1010:589d  8946fc           MOV word ptr [BP + -0x4],AX
1010:58a0  8956fe           MOV word ptr [BP + -0x2],DX
1010:58a3  0bd2             OR DX,DX
1010:58a5  7504             JNZ 0x1010:58ab
1010:58a7  0bc0             OR AX,AX
1010:58a9  743a             JZ 0x1010:58e5
LAB_1010_58ab:
1010:58ab  8e4608           MOV ES,word ptr [BP + 0x8]
1010:58ae  26837c0c00       CMP word ptr ES:[SI + 0xc],0x0
1010:58b3  7530             JNZ 0x1010:58e5
1010:58b5  6a42             PUSH 0x42
1010:58b7  66ff760e         PUSH dword ptr [BP + 0xe]
1010:58bb  9a1800f012       CALLF 0x12f0:0018
1010:58c0  8e4608           MOV ES,word ptr [BP + 0x8]
1010:58c3  2689440c         MOV word ptr ES:[SI + 0xc],AX
1010:58c7  0bc0             OR AX,AX
1010:58c9  7513             JNZ 0x1010:58de
1010:58cb  66ff760e         PUSH dword ptr [BP + 0xe]
1010:58cf  ff7608           PUSH word ptr [BP + 0x8]
1010:58d2  56               PUSH SI
1010:58d3  9a66381010       CALLF 0x1010:3866
1010:58d8  8946fc           MOV word ptr [BP + -0x4],AX
1010:58db  8956fe           MOV word ptr [BP + -0x2],DX
LAB_1010_58de:
1010:58de  66837efc00       CMP dword ptr [BP + -0x4],0x0
1010:58e3  75c6             JNZ 0x1010:58ab
LAB_1010_58e5:
1010:58e5  8e4608           MOV ES,word ptr [BP + 0x8]
1010:58e8  26837c0c00       CMP word ptr ES:[SI + 0xc],0x0
1010:58ed  0f859100         JNZ 0x1010:5982
1010:58f1  c45e0a           LES BX,[BP + 0xa]
1010:58f4  662bc0           SUB EAX,EAX
1010:58f7  66268907         MOV dword ptr ES:[BX],EAX
1010:58fb  8e4608           MOV ES,word ptr [BP + 0x8]
1010:58fe  26894414         MOV word ptr ES:[SI + 0x14],AX
1010:5902  26894412         MOV word ptr ES:[SI + 0x12],AX
1010:5906  2688845c02       MOV byte ptr ES:[SI + 0x25c],AL
1010:590b  26c45c08         LES BX,ES:[SI + 0x8]
1010:590f  6626ff7718       PUSH dword ptr ES:[BX + 0x18]
1010:5914  9aa6971010       CALLF 0x1010:97a6
1010:5919  8e4608           MOV ES,word ptr [BP + 0x8]
1010:591c  6626837c0e00     CMP dword ptr ES:[SI + 0xe],0x0
1010:5922  7431             JZ 0x1010:5955
1010:5924  26ff740c         PUSH word ptr ES:[SI + 0xc]
1010:5928  9a2800f012       CALLF 0x12f0:0028
1010:592d  8e4608           MOV ES,word ptr [BP + 0x8]
1010:5930  26ff740c         PUSH word ptr ES:[SI + 0xc]
1010:5934  9a2000f012       CALLF 0x12f0:0020
1010:5939  8e4608           MOV ES,word ptr [BP + 0x8]
1010:593c  26c7440c0000     MOV word ptr ES:[SI + 0xc],0x0
1010:5942  662bc0           SUB EAX,EAX
1010:5945  662689440e       MOV dword ptr ES:[SI + 0xe],EAX
1010:594a  6626894412       MOV dword ptr ES:[SI + 0x12],EAX
1010:594f  26c6845c0202     MOV byte ptr ES:[SI + 0x25c],0x2
LAB_1010_5955:
1010:5955  b8a270           MOV AX,0x70a2
1010:5958  b91010           MOV CX,0x1010
1010:595b  0bc8             OR CX,AX
1010:595d  741c             JZ 0x1010:597b
1010:595f  681010           PUSH 0x1010
1010:5962  50               PUSH AX
1010:5963  8e4608           MOV ES,word ptr [BP + 0x8]
1010:5966  26c45c08         LES BX,ES:[SI + 0x8]
1010:596a  6626ff7714       PUSH dword ptr ES:[BX + 0x14]
1010:596f  26c45f14         LES BX,ES:[BX + 0x14]
1010:5973  26c41f           LES BX,ES:[BX]
1010:5976  26ff9fec00       CALLF [BX + 0xec]
LAB_1010_597b:
1010:597b  b009             MOV AL,0x9
1010:597d  5e               POP SI
1010:597e  c9               LEAVE
1010:597f  ca0c00           RETF 0xc
LAB_1010_5982:
1010:5982  8e4608           MOV ES,word ptr [BP + 0x8]
1010:5985  26c6845e0202     MOV byte ptr ES:[SI + 0x25e],0x2
1010:598b  26ff740c         PUSH word ptr ES:[SI + 0xc]
1010:598f  9a2400f012       CALLF 0x12f0:0024
1010:5994  8e4608           MOV ES,word ptr [BP + 0x8]
1010:5997  2689440e         MOV word ptr ES:[SI + 0xe],AX
1010:599b  26895410         MOV word ptr ES:[SI + 0x10],DX
1010:599f  8bc2             MOV AX,DX
1010:59a1  260b440e         OR AX,word ptr ES:[SI + 0xe]
1010:59a5  741f             JZ 0x1010:59c6
1010:59a7  668b460e         MOV EAX,dword ptr [BP + 0xe]
1010:59ab  8e4608           MOV ES,word ptr [BP + 0x8]
1010:59ae  6626894412       MOV dword ptr ES:[SI + 0x12],EAX
1010:59b3  66268b440e       MOV EAX,dword ptr ES:[SI + 0xe]
1010:59b8  c45e0a           LES BX,[BP + 0xa]
1010:59bb  66268907         MOV dword ptr ES:[BX],EAX
1010:59bf  b008             MOV AL,0x8
1010:59c1  5e               POP SI
1010:59c2  c9               LEAVE
1010:59c3  ca0c00           RETF 0xc
LAB_1010_59c6:
1010:59c6  c45e0a           LES BX,[BP + 0xa]
1010:59c9  662bc0           SUB EAX,EAX
1010:59cc  66268907         MOV dword ptr ES:[BX],EAX
1010:59d0  8e4608           MOV ES,word ptr [BP + 0x8]
1010:59d3  26894414         MOV word ptr ES:[SI + 0x14],AX
1010:59d7  26894412         MOV word ptr ES:[SI + 0x12],AX
1010:59db  26ff740c         PUSH word ptr ES:[SI + 0xc]
1010:59df  9a2800f012       CALLF 0x12f0:0028
1010:59e4  8e4608           MOV ES,word ptr [BP + 0x8]
1010:59e7  26c7440c0000     MOV word ptr ES:[SI + 0xc],0x0
1010:59ed  26c6845c0200     MOV byte ptr ES:[SI + 0x25c],0x0
1010:59f3  26c45c08         LES BX,ES:[SI + 0x8]
1010:59f7  6626ff7718       PUSH dword ptr ES:[BX + 0x18]
1010:59fc  9aa6971010       CALLF 0x1010:97a6
1010:5a01  8e4608           MOV ES,word ptr [BP + 0x8]
1010:5a04  6626837c0e00     CMP dword ptr ES:[SI + 0xe],0x0
1010:5a0a  7431             JZ 0x1010:5a3d
1010:5a0c  26ff740c         PUSH word ptr ES:[SI + 0xc]
1010:5a10  9a2800f012       CALLF 0x12f0:0028
1010:5a15  8e4608           MOV ES,word ptr [BP + 0x8]
1010:5a18  26ff740c         PUSH word ptr ES:[SI + 0xc]
1010:5a1c  9a2000f012       CALLF 0x12f0:0020
1010:5a21  8e4608           MOV ES,word ptr [BP + 0x8]
1010:5a24  26c7440c0000     MOV word ptr ES:[SI + 0xc],0x0
1010:5a2a  662bc0           SUB EAX,EAX
1010:5a2d  662689440e       MOV dword ptr ES:[SI + 0xe],EAX
1010:5a32  6626894412       MOV dword ptr ES:[SI + 0x12],EAX
1010:5a37  26c6845c0202     MOV byte ptr ES:[SI + 0x25c],0x2
LAB_1010_5a3d:
1010:5a3d  b8d470           MOV AX,0x70d4
1010:5a40  b91010           MOV CX,0x1010
1010:5a43  0bc8             OR CX,AX
1010:5a45  741c             JZ 0x1010:5a63
1010:5a47  681010           PUSH 0x1010
1010:5a4a  50               PUSH AX
1010:5a4b  8e4608           MOV ES,word ptr [BP + 0x8]
1010:5a4e  26c45c08         LES BX,ES:[SI + 0x8]
1010:5a52  6626ff7714       PUSH dword ptr ES:[BX + 0x14]
1010:5a57  26c45f14         LES BX,ES:[BX + 0x14]
1010:5a5b  26c41f           LES BX,ES:[BX]
1010:5a5e  26ff9fec00       CALLF [BX + 0xec]
LAB_1010_5a63:
1010:5a63  b007             MOV AL,0x7
1010:5a65  5e               POP SI
1010:5a66  c9               LEAVE
1010:5a67  ca0c00           RETF 0xc

; ==== sfx_Register ====
1010:5a6a  c8040000         ENTER 0x4,0x0
1010:5a6e  57               PUSH DI
1010:5a6f  56               PUSH SI
1010:5a70  8b760c           MOV SI,word ptr [BP + 0xc]
1010:5a73  fe4e0a           DEC byte ptr [BP + 0xa]
1010:5a76  8b460e           MOV AX,word ptr [BP + 0xe]
1010:5a79  0bc6             OR AX,SI
1010:5a7b  742c             JZ 0x1010:5aa9
1010:5a7d  ff760e           PUSH word ptr [BP + 0xe]
1010:5a80  56               PUSH SI
1010:5a81  8a460a           MOV AL,byte ptr [BP + 0xa]
1010:5a84  2ae4             SUB AH,AH
1010:5a86  8bc8             MOV CX,AX
1010:5a88  03c0             ADD AX,AX
1010:5a8a  03c1             ADD AX,CX
1010:5a8c  03c0             ADD AX,AX
1010:5a8e  03c1             ADD AX,CX
1010:5a90  03c0             ADD AX,AX
1010:5a92  034606           ADD AX,word ptr [BP + 0x6]
1010:5a95  8b5608           MOV DX,word ptr [BP + 0x8]
1010:5a98  053601           ADD AX,0x136
1010:5a9b  52               PUSH DX
1010:5a9c  50               PUSH AX
1010:5a9d  9a52120010       CALLF 0x1000:1252
1010:5aa2  83c408           ADD SP,0x8
1010:5aa5  0bc0             OR AX,AX
1010:5aa7  7468             JZ 0x1010:5b11
LAB_1010_5aa9:
1010:5aa9  8a5e0a           MOV BL,byte ptr [BP + 0xa]
1010:5aac  2aff             SUB BH,BH
1010:5aae  8bc3             MOV AX,BX
1010:5ab0  03db             ADD BX,BX
1010:5ab2  03d8             ADD BX,AX
1010:5ab4  03db             ADD BX,BX
1010:5ab6  03d8             ADD BX,AX
1010:5ab8  03db             ADD BX,BX
1010:5aba  8e4608           MOV ES,word ptr [BP + 0x8]
1010:5abd  035e06           ADD BX,word ptr [BP + 0x6]
1010:5ac0  81c33601         ADD BX,0x136
1010:5ac4  895efc           MOV word ptr [BP + -0x4],BX
1010:5ac7  8c46fe           MOV word ptr [BP + -0x2],ES
1010:5aca  263827           CMP byte ptr ES:[BX],AH
1010:5acd  740d             JZ 0x1010:5adc
1010:5acf  06               PUSH ES
1010:5ad0  53               PUSH BX
1010:5ad1  6a01             PUSH 0x1
1010:5ad3  06               PUSH ES
1010:5ad4  ff7606           PUSH word ptr [BP + 0x6]
1010:5ad7  9a68471010       CALLF 0x1010:4768
LAB_1010_5adc:
1010:5adc  8b460e           MOV AX,word ptr [BP + 0xe]
1010:5adf  0bc6             OR AX,SI
1010:5ae1  750d             JNZ 0x1010:5af0
1010:5ae3  c45efc           LES BX,[BP + -0x4]
1010:5ae6  26c60700         MOV byte ptr ES:[BX],0x0
1010:5aea  5e               POP SI
1010:5aeb  5f               POP DI
1010:5aec  c9               LEAVE
1010:5aed  ca0a00           RETF 0xa
LAB_1010_5af0:
1010:5af0  c47e0c           LES DI,[BP + 0xc]
1010:5af3  1e               PUSH DS
1010:5af4  c576fc           LDS SI,[BP + -0x4]
1010:5af7  b9ffff           MOV CX,0xffff
1010:5afa  33c0             XOR AX,AX
1010:5afc  f2ae             SCASB.REPNE ES:DI
1010:5afe  f7d1             NOT CX
1010:5b00  2bf9             SUB DI,CX
1010:5b02  87fe             XCHG SI,DI
1010:5b04  1e               PUSH DS
1010:5b05  06               PUSH ES
1010:5b06  1f               POP DS
1010:5b07  07               POP ES
1010:5b08  d1e9             SHR CX,0x1
1010:5b0a  f3a5             MOVSW.REP ES:DI,SI
1010:5b0c  13c9             ADC CX,CX
1010:5b0e  f3a4             MOVSB.REP ES:DI,SI
1010:5b10  1f               POP DS
LAB_1010_5b11:
1010:5b11  5e               POP SI
1010:5b12  5f               POP DI
1010:5b13  c9               LEAVE
1010:5b14  ca0a00           RETF 0xa

; ==== sfx_Lookup ====
1010:5b18  55               PUSH BP
1010:5b19  8bec             MOV BP,SP
1010:5b1b  57               PUSH DI
1010:5b1c  56               PUSH SI
1010:5b1d  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:5b20  8b4e08           MOV CX,word ptr [BP + 0x8]
1010:5b23  8a460a           MOV AL,byte ptr [BP + 0xa]
1010:5b26  2ae4             SUB AH,AH
1010:5b28  8bd0             MOV DX,AX
1010:5b2a  03c0             ADD AX,AX
1010:5b2c  03c2             ADD AX,DX
1010:5b2e  03c0             ADD AX,AX
1010:5b30  03c2             ADD AX,DX
1010:5b32  03c0             ADD AX,AX
1010:5b34  03d8             ADD BX,AX
1010:5b36  8b7606           MOV SI,word ptr [BP + 0x6]
1010:5b39  81c61602         ADD SI,0x216
1010:5b3d  1e               PUSH DS
1010:5b3e  8dbf3601         LEA DI,[BX + 0x136]
1010:5b42  8ec1             MOV ES,CX
1010:5b44  8ed9             MOV DS,CX
1010:5b46  b9ffff           MOV CX,0xffff
1010:5b49  33c0             XOR AX,AX
1010:5b4b  f2ae             SCASB.REPNE ES:DI
1010:5b4d  f7d1             NOT CX
1010:5b4f  2bf9             SUB DI,CX
1010:5b51  87fe             XCHG SI,DI
1010:5b53  d1e9             SHR CX,0x1
1010:5b55  f3a5             MOVSW.REP ES:DI,SI
1010:5b57  13c9             ADC CX,CX
1010:5b59  f3a4             MOVSB.REP ES:DI,SI
1010:5b5b  1f               POP DS
1010:5b5c  5e               POP SI
1010:5b5d  5f               POP DI
1010:5b5e  c9               LEAVE
1010:5b5f  ca0600           RETF 0x6

; ==== audio_GetChannelLimit ====
1010:5b62  55               PUSH BP
1010:5b63  8bec             MOV BP,SP
1010:5b65  c45e06           LES BX,[BP + 0x6]
1010:5b68  268b8f3201       MOV CX,word ptr ES:[BX + 0x132]
1010:5b6d  0bc9             OR CX,CX
1010:5b6f  7505             JNZ 0x1010:5b76
1010:5b71  b90a00           MOV CX,0xa
1010:5b74  eb01             JMP 0x1010:5b77
LAB_1010_5b76:
1010:5b76  49               DEC CX
LAB_1010_5b77:
1010:5b77  8bc1             MOV AX,CX
1010:5b79  03c9             ADD CX,CX
1010:5b7b  03c8             ADD CX,AX
1010:5b7d  03c9             ADD CX,CX
1010:5b7f  03c8             ADD CX,AX
1010:5b81  03c9             ADD CX,CX
1010:5b83  03cb             ADD CX,BX
1010:5b85  81c1a600         ADD CX,0xa6
1010:5b89  06               PUSH ES
1010:5b8a  51               PUSH CX
1010:5b8b  66ff760a         PUSH dword ptr [BP + 0xa]
1010:5b8f  9a52120010       CALLF 0x1000:1252
1010:5b94  3d0100           CMP AX,0x1
1010:5b97  1bc0             SBB AX,AX
1010:5b99  f7d8             NEG AX
1010:5b9b  c9               LEAVE
1010:5b9c  ca0800           RETF 0x8

; ==== audio_SetChannelFile ====
1010:5ba0  c8080000         ENTER 0x8,0x0
1010:5ba4  57               PUSH DI
1010:5ba5  56               PUSH SI
1010:5ba6  8a460a           MOV AL,byte ptr [BP + 0xa]
1010:5ba9  2ae4             SUB AH,AH
1010:5bab  0bc0             OR AX,AX
1010:5bad  7411             JZ 0x1010:5bc0
1010:5baf  48               DEC AX
1010:5bb0  0f84d000         JZ 0x1010:5c84
1010:5bb4  48               DEC AX
1010:5bb5  0f849701         JZ 0x1010:5d50
1010:5bb9  5e               POP SI
1010:5bba  5f               POP DI
1010:5bbb  c9               LEAVE
1010:5bbc  ca0a00           RETF 0xa
LAB_1010_5bc0:
1010:5bc0  c45e06           LES BX,[BP + 0x6]
1010:5bc3  268bb7a200       MOV SI,word ptr ES:[BX + 0xa2]
1010:5bc8  8bc6             MOV AX,SI
1010:5bca  03f6             ADD SI,SI
1010:5bcc  03f0             ADD SI,AX
1010:5bce  03f6             ADD SI,SI
1010:5bd0  03f0             ADD SI,AX
1010:5bd2  03f6             ADD SI,SI
1010:5bd4  03f3             ADD SI,BX
1010:5bd6  83c616           ADD SI,0x16
1010:5bd9  8c46fe           MOV word ptr [BP + -0x2],ES
1010:5bdc  26803c00         CMP byte ptr ES:[SI],0x0
1010:5be0  7542             JNZ 0x1010:5c24
1010:5be2  c47e0c           LES DI,[BP + 0xc]
1010:5be5  1e               PUSH DS
1010:5be6  8e5efe           MOV DS,word ptr [BP + -0x2]
1010:5be9  b9ffff           MOV CX,0xffff
1010:5bec  33c0             XOR AX,AX
1010:5bee  f2ae             SCASB.REPNE ES:DI
1010:5bf0  f7d1             NOT CX
1010:5bf2  2bf9             SUB DI,CX
1010:5bf4  87fe             XCHG SI,DI
1010:5bf6  1e               PUSH DS
1010:5bf7  06               PUSH ES
1010:5bf8  1f               POP DS
1010:5bf9  07               POP ES
1010:5bfa  d1e9             SHR CX,0x1
1010:5bfc  f3a5             MOVSW.REP ES:DI,SI
1010:5bfe  13c9             ADC CX,CX
1010:5c00  f3a4             MOVSB.REP ES:DI,SI
1010:5c02  1f               POP DS
1010:5c03  c45e06           LES BX,[BP + 0x6]
1010:5c06  26ff87a200       INC word ptr ES:[BX + 0xa2]
1010:5c0b  2683bfa2000a     CMP word ptr ES:[BX + 0xa2],0xa
1010:5c11  0f85b701         JNZ 0x1010:5dcc
1010:5c15  c45e06           LES BX,[BP + 0x6]
1010:5c18  268987a200       MOV word ptr ES:[BX + 0xa2],AX
1010:5c1d  5e               POP SI
1010:5c1e  5f               POP DI
1010:5c1f  c9               LEAVE
1010:5c20  ca0a00           RETF 0xa
LAB_1010_5c24:
1010:5c24  26c6875c0200     MOV byte ptr ES:[BX + 0x25c],0x0
1010:5c2a  26c45f08         LES BX,ES:[BX + 0x8]
1010:5c2e  6626ff7718       PUSH dword ptr ES:[BX + 0x18]
1010:5c33  9aa6971010       CALLF 0x1010:97a6
1010:5c38  c45e06           LES BX,[BP + 0x6]
1010:5c3b  6626837f0e00     CMP dword ptr ES:[BX + 0xe],0x0
1010:5c41  742f             JZ 0x1010:5c72
1010:5c43  26ff770c         PUSH word ptr ES:[BX + 0xc]
1010:5c47  9a2800f012       CALLF 0x12f0:0028
1010:5c4c  c45e06           LES BX,[BP + 0x6]
1010:5c4f  26ff770c         PUSH word ptr ES:[BX + 0xc]
1010:5c53  9a2000f012       CALLF 0x12f0:0020
1010:5c58  c45e06           LES BX,[BP + 0x6]
1010:5c5b  662bc0           SUB EAX,EAX
1010:5c5e  2689470c         MOV word ptr ES:[BX + 0xc],AX
1010:5c62  662689470e       MOV dword ptr ES:[BX + 0xe],EAX
1010:5c67  6626894712       MOV dword ptr ES:[BX + 0x12],EAX
1010:5c6c  26c6875c0202     MOV byte ptr ES:[BX + 0x25c],0x2
LAB_1010_5c72:
1010:5c72  b80871           MOV AX,0x7108
1010:5c75  b91010           MOV CX,0x1010
1010:5c78  0bc8             OR CX,AX
1010:5c7a  0f844e01         JZ 0x1010:5dcc
1010:5c7e  681010           PUSH 0x1010
1010:5c81  e9c100           JMP 0x1010:5d45
LAB_1010_5c84:
1010:5c84  c45e06           LES BX,[BP + 0x6]
1010:5c87  268bb73201       MOV SI,word ptr ES:[BX + 0x132]
1010:5c8c  8bc6             MOV AX,SI
1010:5c8e  03f6             ADD SI,SI
1010:5c90  03f0             ADD SI,AX
1010:5c92  03f6             ADD SI,SI
1010:5c94  03f0             ADD SI,AX
1010:5c96  03f6             ADD SI,SI
1010:5c98  03f3             ADD SI,BX
1010:5c9a  81c6a600         ADD SI,0xa6
1010:5c9e  8c46fa           MOV word ptr [BP + -0x6],ES
1010:5ca1  26803c00         CMP byte ptr ES:[SI],0x0
1010:5ca5  7541             JNZ 0x1010:5ce8
1010:5ca7  c47e0c           LES DI,[BP + 0xc]
1010:5caa  1e               PUSH DS
1010:5cab  8e5efa           MOV DS,word ptr [BP + -0x6]
1010:5cae  b9ffff           MOV CX,0xffff
1010:5cb1  33c0             XOR AX,AX
1010:5cb3  f2ae             SCASB.REPNE ES:DI
1010:5cb5  f7d1             NOT CX
1010:5cb7  2bf9             SUB DI,CX
1010:5cb9  87fe             XCHG SI,DI
1010:5cbb  1e               PUSH DS
1010:5cbc  06               PUSH ES
1010:5cbd  1f               POP DS
1010:5cbe  07               POP ES
1010:5cbf  d1e9             SHR CX,0x1
1010:5cc1  f3a5             MOVSW.REP ES:DI,SI
1010:5cc3  13c9             ADC CX,CX
1010:5cc5  f3a4             MOVSB.REP ES:DI,SI
1010:5cc7  1f               POP DS
1010:5cc8  c45e06           LES BX,[BP + 0x6]
1010:5ccb  26ff873201       INC word ptr ES:[BX + 0x132]
1010:5cd0  2683bf32010a     CMP word ptr ES:[BX + 0x132],0xa
1010:5cd6  0f85f200         JNZ 0x1010:5dcc
1010:5cda  c45e06           LES BX,[BP + 0x6]
1010:5cdd  2689873201       MOV word ptr ES:[BX + 0x132],AX
1010:5ce2  5e               POP SI
1010:5ce3  5f               POP DI
1010:5ce4  c9               LEAVE
1010:5ce5  ca0a00           RETF 0xa
LAB_1010_5ce8:
1010:5ce8  26c6875c0200     MOV byte ptr ES:[BX + 0x25c],0x0
1010:5cee  26c45f08         LES BX,ES:[BX + 0x8]
1010:5cf2  6626ff7718       PUSH dword ptr ES:[BX + 0x18]
1010:5cf7  9aa6971010       CALLF 0x1010:97a6
1010:5cfc  c45e06           LES BX,[BP + 0x6]
1010:5cff  6626837f0e00     CMP dword ptr ES:[BX + 0xe],0x0
1010:5d05  742f             JZ 0x1010:5d36
1010:5d07  26ff770c         PUSH word ptr ES:[BX + 0xc]
1010:5d0b  9a2800f012       CALLF 0x12f0:0028
1010:5d10  c45e06           LES BX,[BP + 0x6]
1010:5d13  26ff770c         PUSH word ptr ES:[BX + 0xc]
1010:5d17  9a2000f012       CALLF 0x12f0:0020
1010:5d1c  c45e06           LES BX,[BP + 0x6]
1010:5d1f  662bc0           SUB EAX,EAX
1010:5d22  2689470c         MOV word ptr ES:[BX + 0xc],AX
1010:5d26  662689470e       MOV dword ptr ES:[BX + 0xe],EAX
1010:5d2b  6626894712       MOV dword ptr ES:[BX + 0x12],EAX
1010:5d30  26c6875c0202     MOV byte ptr ES:[BX + 0x25c],0x2
LAB_1010_5d36:
1010:5d36  b81c71           MOV AX,0x711c
1010:5d39  b91010           MOV CX,0x1010
1010:5d3c  0bc8             OR CX,AX
1010:5d3e  0f848a00         JZ 0x1010:5dcc
1010:5d42  681010           PUSH 0x1010
LAB_1010_5d45:
1010:5d45  50               PUSH AX
1010:5d46  c45e06           LES BX,[BP + 0x6]
1010:5d49  26c45f08         LES BX,ES:[BX + 0x8]
1010:5d4d  eb6c             JMP 0x1010:5dbb
LAB_1010_5d50:
1010:5d50  8b7606           MOV SI,word ptr [BP + 0x6]
1010:5d53  8e4608           MOV ES,word ptr [BP + 0x8]
1010:5d56  26c6845c0200     MOV byte ptr ES:[SI + 0x25c],0x0
1010:5d5c  26c45c08         LES BX,ES:[SI + 0x8]
1010:5d60  6626ff7718       PUSH dword ptr ES:[BX + 0x18]
1010:5d65  9aa6971010       CALLF 0x1010:97a6
1010:5d6a  8e4608           MOV ES,word ptr [BP + 0x8]
1010:5d6d  6626837c0e00     CMP dword ptr ES:[SI + 0xe],0x0
1010:5d73  7431             JZ 0x1010:5da6
1010:5d75  26ff740c         PUSH word ptr ES:[SI + 0xc]
1010:5d79  9a2800f012       CALLF 0x12f0:0028
1010:5d7e  8e4608           MOV ES,word ptr [BP + 0x8]
1010:5d81  26ff740c         PUSH word ptr ES:[SI + 0xc]
1010:5d85  9a2000f012       CALLF 0x12f0:0020
1010:5d8a  8e4608           MOV ES,word ptr [BP + 0x8]
1010:5d8d  26c7440c0000     MOV word ptr ES:[SI + 0xc],0x0
1010:5d93  662bc0           SUB EAX,EAX
1010:5d96  662689440e       MOV dword ptr ES:[SI + 0xe],EAX
1010:5d9b  6626894412       MOV dword ptr ES:[SI + 0x12],EAX
1010:5da0  26c6845c0202     MOV byte ptr ES:[SI + 0x25c],0x2
LAB_1010_5da6:
1010:5da6  b83071           MOV AX,0x7130
1010:5da9  b91010           MOV CX,0x1010
1010:5dac  0bc8             OR CX,AX
1010:5dae  741c             JZ 0x1010:5dcc
1010:5db0  681010           PUSH 0x1010
1010:5db3  50               PUSH AX
1010:5db4  8e4608           MOV ES,word ptr [BP + 0x8]
1010:5db7  26c45c08         LES BX,ES:[SI + 0x8]
LAB_1010_5dbb:
1010:5dbb  6626ff7714       PUSH dword ptr ES:[BX + 0x14]
1010:5dc0  26c45f14         LES BX,ES:[BX + 0x14]
1010:5dc4  26c41f           LES BX,ES:[BX]
1010:5dc7  26ff9fec00       CALLF [BX + 0xec]
LAB_1010_5dcc:
1010:5dcc  5e               POP SI
1010:5dcd  5f               POP DI
1010:5dce  c9               LEAVE
1010:5dcf  ca0a00           RETF 0xa

; ==== audio_ReleaseChannel ====
1010:5dd2  c8080000         ENTER 0x8,0x0
1010:5dd6  57               PUSH DI
1010:5dd7  56               PUSH SI
1010:5dd8  8a460c           MOV AL,byte ptr [BP + 0xc]
1010:5ddb  2ae4             SUB AH,AH
1010:5ddd  0bc0             OR AX,AX
1010:5ddf  740d             JZ 0x1010:5dee
1010:5de1  48               DEC AX
1010:5de2  0f84ea01         JZ 0x1010:5fd0
1010:5de6  48               DEC AX
1010:5de7  0f849703         JZ 0x1010:6182
1010:5deb  e9ea03           JMP 0x1010:61d8
LAB_1010_5dee:
1010:5dee  c47606           LES SI,[BP + 0x6]
1010:5df1  268b9ca400       MOV BX,word ptr ES:[SI + 0xa4]
1010:5df6  8bc3             MOV AX,BX
1010:5df8  03db             ADD BX,BX
1010:5dfa  03d8             ADD BX,AX
1010:5dfc  03db             ADD BX,BX
1010:5dfe  03d8             ADD BX,AX
1010:5e00  03db             ADD BX,BX
1010:5e02  2680781600       CMP byte ptr ES:[BX + SI + 0x16],0x0
1010:5e07  0f844101         JZ 0x1010:5f4c
1010:5e0b  8bc8             MOV CX,AX
1010:5e0d  03c0             ADD AX,AX
1010:5e0f  03c1             ADD AX,CX
1010:5e11  03c0             ADD AX,AX
1010:5e13  03c1             ADD AX,CX
1010:5e15  03c0             ADD AX,AX
1010:5e17  03c6             ADD AX,SI
1010:5e19  051600           ADD AX,0x16
1010:5e1c  8946f8           MOV word ptr [BP + -0x8],AX
1010:5e1f  8c46fa           MOV word ptr [BP + -0x6],ES
1010:5e22  33c0             XOR AX,AX
1010:5e24  741a             JZ 0x1010:5e40
1010:5e26  48               DEC AX
1010:5e27  7425             JZ 0x1010:5e4e
1010:5e29  48               DEC AX
1010:5e2a  746c             JZ 0x1010:5e98
1010:5e2c  8b7efe           MOV DI,word ptr [BP + -0x2]
1010:5e2f  8b4efc           MOV CX,word ptr [BP + -0x4]
LAB_1010_5e32:
1010:5e32  83ff0a           CMP DI,0xa
1010:5e35  7502             JNZ 0x1010:5e39
1010:5e37  33ff             XOR DI,DI
LAB_1010_5e39:
1010:5e39  3bf9             CMP DI,CX
1010:5e3b  751f             JNZ 0x1010:5e5c
1010:5e3d  eb59             JMP 0x1010:5e98
LAB_1010_5e40:
1010:5e40  268bbca400       MOV DI,word ptr ES:[SI + 0xa4]
1010:5e45  47               INC DI
1010:5e46  268b8ca200       MOV CX,word ptr ES:[SI + 0xa2]
1010:5e4b  ebe5             JMP 0x1010:5e32
LAB_1010_5e4e:
1010:5e4e  268bbc3401       MOV DI,word ptr ES:[SI + 0x134]
1010:5e53  47               INC DI
1010:5e54  268b8c3201       MOV CX,word ptr ES:[SI + 0x132]
1010:5e59  ebd7             JMP 0x1010:5e32
LAB_1010_5e5c:
1010:5e5c  3bf9             CMP DI,CX
1010:5e5e  7438             JZ 0x1010:5e98
1010:5e60  894efc           MOV word ptr [BP + -0x4],CX
LAB_1010_5e63:
1010:5e63  8bc6             MOV AX,SI
1010:5e65  8b5608           MOV DX,word ptr [BP + 0x8]
1010:5e68  8bcf             MOV CX,DI
1010:5e6a  03cf             ADD CX,DI
1010:5e6c  03cf             ADD CX,DI
1010:5e6e  03c9             ADD CX,CX
1010:5e70  03cf             ADD CX,DI
1010:5e72  03c9             ADD CX,CX
1010:5e74  03c1             ADD AX,CX
1010:5e76  051600           ADD AX,0x16
1010:5e79  52               PUSH DX
1010:5e7a  50               PUSH AX
1010:5e7b  66ff76f8         PUSH dword ptr [BP + -0x8]
1010:5e7f  9a52120010       CALLF 0x1000:1252
1010:5e84  83c408           ADD SP,0x8
1010:5e87  0bc0             OR AX,AX
1010:5e89  7439             JZ 0x1010:5ec4
1010:5e8b  47               INC DI
1010:5e8c  83ff0a           CMP DI,0xa
1010:5e8f  7502             JNZ 0x1010:5e93
1010:5e91  33ff             XOR DI,DI
LAB_1010_5e93:
1010:5e93  397efc           CMP word ptr [BP + -0x4],DI
1010:5e96  75cb             JNZ 0x1010:5e63
LAB_1010_5e98:
1010:5e98  33d2             XOR DX,DX
LAB_1010_5e9a:
1010:5e9a  0bd2             OR DX,DX
1010:5e9c  742c             JZ 0x1010:5eca
1010:5e9e  c45e06           LES BX,[BP + 0x6]
1010:5ea1  268b87a400       MOV AX,word ptr ES:[BX + 0xa4]
1010:5ea6  8bc8             MOV CX,AX
1010:5ea8  03c0             ADD AX,AX
1010:5eaa  03c1             ADD AX,CX
1010:5eac  03c0             ADD AX,AX
1010:5eae  03c1             ADD AX,CX
1010:5eb0  03c0             ADD AX,AX
1010:5eb2  03c3             ADD AX,BX
1010:5eb4  051600           ADD AX,0x16
1010:5eb7  06               PUSH ES
1010:5eb8  50               PUSH AX
1010:5eb9  6a02             PUSH 0x2
1010:5ebb  06               PUSH ES
1010:5ebc  53               PUSH BX
1010:5ebd  9a68471010       CALLF 0x1010:4768
1010:5ec2  eb28             JMP 0x1010:5eec
LAB_1010_5ec4:
1010:5ec4  ba0100           MOV DX,0x1
1010:5ec7  ebd1             JMP 0x1010:5e9a
LAB_1010_5eca:
1010:5eca  c45e06           LES BX,[BP + 0x6]
1010:5ecd  268b87a400       MOV AX,word ptr ES:[BX + 0xa4]
1010:5ed2  8bc8             MOV CX,AX
1010:5ed4  03c0             ADD AX,AX
1010:5ed6  03c1             ADD AX,CX
1010:5ed8  03c0             ADD AX,AX
1010:5eda  03c1             ADD AX,CX
1010:5edc  03c0             ADD AX,AX
1010:5ede  03c3             ADD AX,BX
1010:5ee0  051600           ADD AX,0x16
1010:5ee3  06               PUSH ES
1010:5ee4  50               PUSH AX
1010:5ee5  06               PUSH ES
1010:5ee6  53               PUSH BX
1010:5ee7  9a3a361010       CALLF 0x1010:363a
LAB_1010_5eec:
1010:5eec  c45e06           LES BX,[BP + 0x6]
1010:5eef  268b87a400       MOV AX,word ptr ES:[BX + 0xa4]
1010:5ef4  8bc8             MOV CX,AX
1010:5ef6  03c0             ADD AX,AX
1010:5ef8  03c1             ADD AX,CX
1010:5efa  03c0             ADD AX,AX
1010:5efc  03c1             ADD AX,CX
1010:5efe  03c0             ADD AX,AX
1010:5f00  03d8             ADD BX,AX
1010:5f02  83c316           ADD BX,0x16
1010:5f05  be0436           MOV SI,0x3604
1010:5f08  b80810           MOV AX,0x1008
1010:5f0b  1e               PUSH DS
1010:5f0c  06               PUSH ES
1010:5f0d  8bfe             MOV DI,SI
1010:5f0f  8bf3             MOV SI,BX
1010:5f11  8ec0             MOV ES,AX
1010:5f13  1f               POP DS
1010:5f14  b9ffff           MOV CX,0xffff
1010:5f17  33c0             XOR AX,AX
1010:5f19  f2ae             SCASB.REPNE ES:DI
1010:5f1b  f7d1             NOT CX
1010:5f1d  2bf9             SUB DI,CX
1010:5f1f  87fe             XCHG SI,DI
1010:5f21  1e               PUSH DS
1010:5f22  06               PUSH ES
1010:5f23  1f               POP DS
1010:5f24  07               POP ES
1010:5f25  d1e9             SHR CX,0x1
1010:5f27  f3a5             MOVSW.REP ES:DI,SI
1010:5f29  13c9             ADC CX,CX
1010:5f2b  f3a4             MOVSB.REP ES:DI,SI
1010:5f2d  1f               POP DS
1010:5f2e  c45e06           LES BX,[BP + 0x6]
1010:5f31  26ff87a400       INC word ptr ES:[BX + 0xa4]
1010:5f36  2683bfa4000a     CMP word ptr ES:[BX + 0xa4],0xa
1010:5f3c  0f859802         JNZ 0x1010:61d8
1010:5f40  c45e06           LES BX,[BP + 0x6]
1010:5f43  268987a400       MOV word ptr ES:[BX + 0xa4],AX
1010:5f48  e98d02           JMP 0x1010:61d8
LAB_1010_5f4c:
1010:5f4c  26c6845c0200     MOV byte ptr ES:[SI + 0x25c],0x0
1010:5f52  26c45c08         LES BX,ES:[SI + 0x8]
1010:5f56  6626ff7718       PUSH dword ptr ES:[BX + 0x18]
1010:5f5b  9aa6971010       CALLF 0x1010:97a6
1010:5f60  8e4608           MOV ES,word ptr [BP + 0x8]
1010:5f63  6626837c0e00     CMP dword ptr ES:[SI + 0xe],0x0
1010:5f69  7431             JZ 0x1010:5f9c
1010:5f6b  26ff740c         PUSH word ptr ES:[SI + 0xc]
1010:5f6f  9a2800f012       CALLF 0x12f0:0028
1010:5f74  8e4608           MOV ES,word ptr [BP + 0x8]
1010:5f77  26ff740c         PUSH word ptr ES:[SI + 0xc]
1010:5f7b  9a2000f012       CALLF 0x12f0:0020
1010:5f80  8e4608           MOV ES,word ptr [BP + 0x8]
1010:5f83  26c7440c0000     MOV word ptr ES:[SI + 0xc],0x0
1010:5f89  662bc0           SUB EAX,EAX
1010:5f8c  662689440e       MOV dword ptr ES:[SI + 0xe],EAX
1010:5f91  6626894412       MOV dword ptr ES:[SI + 0x12],EAX
1010:5f96  26c6845c0202     MOV byte ptr ES:[SI + 0x25c],0x2
LAB_1010_5f9c:
1010:5f9c  b85a71           MOV AX,0x715a
1010:5f9f  b91010           MOV CX,0x1010
1010:5fa2  0bc8             OR CX,AX
1010:5fa4  741c             JZ 0x1010:5fc2
1010:5fa6  681010           PUSH 0x1010
LAB_1010_5fa9:
1010:5fa9  50               PUSH AX
1010:5faa  8e4608           MOV ES,word ptr [BP + 0x8]
1010:5fad  26c45c08         LES BX,ES:[SI + 0x8]
1010:5fb1  6626ff7714       PUSH dword ptr ES:[BX + 0x14]
1010:5fb6  26c45f14         LES BX,ES:[BX + 0x14]
1010:5fba  26c41f           LES BX,ES:[BX]
1010:5fbd  26ff9fec00       CALLF [BX + 0xec]
LAB_1010_5fc2:
1010:5fc2  8e4608           MOV ES,word ptr [BP + 0x8]
1010:5fc5  268a845c02       MOV AL,byte ptr ES:[SI + 0x25c]
1010:5fca  5e               POP SI
1010:5fcb  5f               POP DI
1010:5fcc  c9               LEAVE
1010:5fcd  ca0800           RETF 0x8
LAB_1010_5fd0:
1010:5fd0  c47606           LES SI,[BP + 0x6]
1010:5fd3  268b9c3401       MOV BX,word ptr ES:[SI + 0x134]
1010:5fd8  8bc3             MOV AX,BX
1010:5fda  03db             ADD BX,BX
1010:5fdc  03d8             ADD BX,AX
1010:5fde  03db             ADD BX,BX
1010:5fe0  03d8             ADD BX,AX
1010:5fe2  03db             ADD BX,BX
1010:5fe4  2680b8a60000     CMP byte ptr ES:[BX + SI + 0xa6],0x0
1010:5fea  0f843201         JZ 0x1010:6120
1010:5fee  8bc8             MOV CX,AX
1010:5ff0  03c0             ADD AX,AX
1010:5ff2  03c1             ADD AX,CX
1010:5ff4  03c0             ADD AX,AX
1010:5ff6  03c1             ADD AX,CX
1010:5ff8  03c0             ADD AX,AX
1010:5ffa  03c6             ADD AX,SI
1010:5ffc  05a600           ADD AX,0xa6
1010:5fff  8946f8           MOV word ptr [BP + -0x8],AX
1010:6002  8c46fa           MOV word ptr [BP + -0x6],ES
1010:6005  b80100           MOV AX,0x1
1010:6008  48               DEC AX
1010:6009  7417             JZ 0x1010:6022
1010:600b  48               DEC AX
1010:600c  745e             JZ 0x1010:606c
1010:600e  8b7efe           MOV DI,word ptr [BP + -0x2]
1010:6011  8b4efc           MOV CX,word ptr [BP + -0x4]
LAB_1010_6014:
1010:6014  83ff0a           CMP DI,0xa
1010:6017  7502             JNZ 0x1010:601b
1010:6019  33ff             XOR DI,DI
LAB_1010_601b:
1010:601b  3bf9             CMP DI,CX
1010:601d  7511             JNZ 0x1010:6030
1010:601f  eb4b             JMP 0x1010:606c
LAB_1010_6022:
1010:6022  268bbc3401       MOV DI,word ptr ES:[SI + 0x134]
1010:6027  47               INC DI
1010:6028  268b8c3201       MOV CX,word ptr ES:[SI + 0x132]
1010:602d  ebe5             JMP 0x1010:6014
LAB_1010_6030:
1010:6030  3bf9             CMP DI,CX
1010:6032  7438             JZ 0x1010:606c
1010:6034  894efc           MOV word ptr [BP + -0x4],CX
LAB_1010_6037:
1010:6037  8bc6             MOV AX,SI
1010:6039  8b5608           MOV DX,word ptr [BP + 0x8]
1010:603c  8bcf             MOV CX,DI
1010:603e  03cf             ADD CX,DI
1010:6040  03cf             ADD CX,DI
1010:6042  03c9             ADD CX,CX
1010:6044  03cf             ADD CX,DI
1010:6046  03c9             ADD CX,CX
1010:6048  03c1             ADD AX,CX
1010:604a  05a600           ADD AX,0xa6
1010:604d  52               PUSH DX
1010:604e  50               PUSH AX
1010:604f  66ff76f8         PUSH dword ptr [BP + -0x8]
1010:6053  9a52120010       CALLF 0x1000:1252
1010:6058  83c408           ADD SP,0x8
1010:605b  0bc0             OR AX,AX
1010:605d  7439             JZ 0x1010:6098
1010:605f  47               INC DI
1010:6060  83ff0a           CMP DI,0xa
1010:6063  7502             JNZ 0x1010:6067
1010:6065  33ff             XOR DI,DI
LAB_1010_6067:
1010:6067  397efc           CMP word ptr [BP + -0x4],DI
1010:606a  75cb             JNZ 0x1010:6037
LAB_1010_606c:
1010:606c  33d2             XOR DX,DX
LAB_1010_606e:
1010:606e  0bd2             OR DX,DX
1010:6070  742c             JZ 0x1010:609e
1010:6072  c45e06           LES BX,[BP + 0x6]
1010:6075  268b873401       MOV AX,word ptr ES:[BX + 0x134]
1010:607a  8bc8             MOV CX,AX
1010:607c  03c0             ADD AX,AX
1010:607e  03c1             ADD AX,CX
1010:6080  03c0             ADD AX,AX
1010:6082  03c1             ADD AX,CX
1010:6084  03c0             ADD AX,AX
1010:6086  03c3             ADD AX,BX
1010:6088  05a600           ADD AX,0xa6
1010:608b  06               PUSH ES
1010:608c  50               PUSH AX
1010:608d  6a02             PUSH 0x2
1010:608f  06               PUSH ES
1010:6090  53               PUSH BX
1010:6091  9a68471010       CALLF 0x1010:4768
1010:6096  eb28             JMP 0x1010:60c0
LAB_1010_6098:
1010:6098  ba0100           MOV DX,0x1
1010:609b  ebd1             JMP 0x1010:606e
LAB_1010_609e:
1010:609e  c45e06           LES BX,[BP + 0x6]
1010:60a1  268b873401       MOV AX,word ptr ES:[BX + 0x134]
1010:60a6  8bc8             MOV CX,AX
1010:60a8  03c0             ADD AX,AX
1010:60aa  03c1             ADD AX,CX
1010:60ac  03c0             ADD AX,AX
1010:60ae  03c1             ADD AX,CX
1010:60b0  03c0             ADD AX,AX
1010:60b2  03c3             ADD AX,BX
1010:60b4  05a600           ADD AX,0xa6
1010:60b7  06               PUSH ES
1010:60b8  50               PUSH AX
1010:60b9  06               PUSH ES
1010:60ba  53               PUSH BX
1010:60bb  9a3a361010       CALLF 0x1010:363a
LAB_1010_60c0:
1010:60c0  c45e06           LES BX,[BP + 0x6]
1010:60c3  268b873401       MOV AX,word ptr ES:[BX + 0x134]
1010:60c8  8bc8             MOV CX,AX
1010:60ca  03c0             ADD AX,AX
1010:60cc  03c1             ADD AX,CX
1010:60ce  03c0             ADD AX,AX
1010:60d0  03c1             ADD AX,CX
1010:60d2  03c0             ADD AX,AX
1010:60d4  03d8             ADD BX,AX
1010:60d6  81c3a600         ADD BX,0xa6
1010:60da  be0436           MOV SI,0x3604
1010:60dd  b80810           MOV AX,0x1008
1010:60e0  1e               PUSH DS
1010:60e1  06               PUSH ES
1010:60e2  8bfe             MOV DI,SI
1010:60e4  8bf3             MOV SI,BX
1010:60e6  8ec0             MOV ES,AX
1010:60e8  1f               POP DS
1010:60e9  b9ffff           MOV CX,0xffff
1010:60ec  33c0             XOR AX,AX
1010:60ee  f2ae             SCASB.REPNE ES:DI
1010:60f0  f7d1             NOT CX
1010:60f2  2bf9             SUB DI,CX
1010:60f4  87fe             XCHG SI,DI
1010:60f6  1e               PUSH DS
1010:60f7  06               PUSH ES
1010:60f8  1f               POP DS
1010:60f9  07               POP ES
1010:60fa  d1e9             SHR CX,0x1
1010:60fc  f3a5             MOVSW.REP ES:DI,SI
1010:60fe  13c9             ADC CX,CX
1010:6100  f3a4             MOVSB.REP ES:DI,SI
1010:6102  1f               POP DS
1010:6103  c45e06           LES BX,[BP + 0x6]
1010:6106  26ff873401       INC word ptr ES:[BX + 0x134]
1010:610b  2683bf34010a     CMP word ptr ES:[BX + 0x134],0xa
1010:6111  0f85c300         JNZ 0x1010:61d8
1010:6115  c45e06           LES BX,[BP + 0x6]
1010:6118  2689873401       MOV word ptr ES:[BX + 0x134],AX
1010:611d  e9b800           JMP 0x1010:61d8
LAB_1010_6120:
1010:6120  26c6845c0200     MOV byte ptr ES:[SI + 0x25c],0x0
1010:6126  26c45c08         LES BX,ES:[SI + 0x8]
1010:612a  6626ff7718       PUSH dword ptr ES:[BX + 0x18]
1010:612f  9aa6971010       CALLF 0x1010:97a6
1010:6134  8e4608           MOV ES,word ptr [BP + 0x8]
1010:6137  6626837c0e00     CMP dword ptr ES:[SI + 0xe],0x0
1010:613d  7431             JZ 0x1010:6170
1010:613f  26ff740c         PUSH word ptr ES:[SI + 0xc]
1010:6143  9a2800f012       CALLF 0x12f0:0028
1010:6148  8e4608           MOV ES,word ptr [BP + 0x8]
1010:614b  26ff740c         PUSH word ptr ES:[SI + 0xc]
1010:614f  9a2000f012       CALLF 0x12f0:0020
1010:6154  8e4608           MOV ES,word ptr [BP + 0x8]
1010:6157  26c7440c0000     MOV word ptr ES:[SI + 0xc],0x0
1010:615d  662bc0           SUB EAX,EAX
1010:6160  662689440e       MOV dword ptr ES:[SI + 0xe],EAX
1010:6165  6626894412       MOV dword ptr ES:[SI + 0x12],EAX
1010:616a  26c6845c0202     MOV byte ptr ES:[SI + 0x25c],0x2
LAB_1010_6170:
1010:6170  b86e71           MOV AX,0x716e
1010:6173  b91010           MOV CX,0x1010
1010:6176  0bc8             OR CX,AX
1010:6178  0f8446fe         JZ 0x1010:5fc2
1010:617c  681010           PUSH 0x1010
1010:617f  e927fe           JMP 0x1010:5fa9
LAB_1010_6182:
1010:6182  8e4608           MOV ES,word ptr [BP + 0x8]
1010:6185  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:6188  2680bf160200     CMP byte ptr ES:[BX + 0x216],0x0
1010:618e  743c             JZ 0x1010:61cc
1010:6190  8d871602         LEA AX,[BX + 0x216]
1010:6194  06               PUSH ES
1010:6195  50               PUSH AX
1010:6196  6a01             PUSH 0x1
1010:6198  06               PUSH ES
1010:6199  53               PUSH BX
1010:619a  8bf0             MOV SI,AX
1010:619c  8cc7             MOV DI,ES
1010:619e  9a68471010       CALLF 0x1010:4768
1010:61a3  bb0436           MOV BX,0x3604
1010:61a6  b80810           MOV AX,0x1008
1010:61a9  1e               PUSH DS
1010:61aa  57               PUSH DI
1010:61ab  8bfb             MOV DI,BX
1010:61ad  8ec0             MOV ES,AX
1010:61af  1f               POP DS
1010:61b0  b9ffff           MOV CX,0xffff
1010:61b3  33c0             XOR AX,AX
1010:61b5  f2ae             SCASB.REPNE ES:DI
1010:61b7  f7d1             NOT CX
1010:61b9  2bf9             SUB DI,CX
1010:61bb  87fe             XCHG SI,DI
1010:61bd  1e               PUSH DS
1010:61be  06               PUSH ES
1010:61bf  1f               POP DS
1010:61c0  07               POP ES
1010:61c1  d1e9             SHR CX,0x1
1010:61c3  f3a5             MOVSW.REP ES:DI,SI
1010:61c5  13c9             ADC CX,CX
1010:61c7  f3a4             MOVSB.REP ES:DI,SI
1010:61c9  1f               POP DS
1010:61ca  eb0c             JMP 0x1010:61d8
LAB_1010_61cc:
1010:61cc  268a875c02       MOV AL,byte ptr ES:[BX + 0x25c]
1010:61d1  5e               POP SI
1010:61d2  5f               POP DI
1010:61d3  c9               LEAVE
1010:61d4  ca0800           RETF 0x8
LAB_1010_61d8:
1010:61d8  b008             MOV AL,0x8
1010:61da  5e               POP SI
1010:61db  5f               POP DI
1010:61dc  c9               LEAVE
1010:61dd  ca0800           RETF 0x8

; ==== asset_Release ====
1010:61e0  c8100000         ENTER 0x10,0x0
1010:61e4  57               PUSH DI
1010:61e5  56               PUSH SI
1010:61e6  66c746f000000000 MOV dword ptr [BP + -0x10],0x0
1010:61ee  807e0e02         CMP byte ptr [BP + 0xe],0x2
1010:61f2  750e             JNZ 0x1010:6202
1010:61f4  8b7606           MOV SI,word ptr [BP + 0x6]
1010:61f7  8bc6             MOV AX,SI
1010:61f9  8b5608           MOV DX,word ptr [BP + 0x8]
1010:61fc  05a203           ADD AX,0x3a2
1010:61ff  eb14             JMP 0x1010:6215
LAB_1010_6202:
1010:6202  807e0e01         CMP byte ptr [BP + 0xe],0x1
1010:6206  0f856002         JNZ 0x1010:646a
1010:620a  8b7606           MOV SI,word ptr [BP + 0x6]
1010:620d  8bc6             MOV AX,SI
1010:620f  8b5608           MOV DX,word ptr [BP + 0x8]
1010:6212  05ae03           ADD AX,0x3ae
LAB_1010_6215:
1010:6215  8bf8             MOV DI,AX
1010:6217  8956fe           MOV word ptr [BP + -0x2],DX
1010:621a  52               PUSH DX
1010:621b  50               PUSH AX
1010:621c  9a1c731010       CALLF 0x1010:731c
1010:6221  8946f0           MOV word ptr [BP + -0x10],AX
1010:6224  8956f2           MOV word ptr [BP + -0xe],DX
1010:6227  8bc2             MOV AX,DX
1010:6229  0b46f0           OR AX,word ptr [BP + -0x10]
1010:622c  743d             JZ 0x1010:626b
1010:622e  897efc           MOV word ptr [BP + -0x4],DI
LAB_1010_6231:
1010:6231  66ff76f0         PUSH dword ptr [BP + -0x10]
1010:6235  ff76fe           PUSH word ptr [BP + -0x2]
1010:6238  57               PUSH DI
1010:6239  9a58771010       CALLF 0x1010:7758
1010:623e  8ec2             MOV ES,DX
1010:6240  8bd8             MOV BX,AX
1010:6242  8bf0             MOV SI,AX
1010:6244  8c46fa           MOV word ptr [BP + -0x6],ES
1010:6247  8b460c           MOV AX,word ptr [BP + 0xc]
1010:624a  26394712         CMP word ptr ES:[BX + 0x12],AX
1010:624e  0f848600         JZ 0x1010:62d8
1010:6252  8d46f0           LEA AX,[BP + -0x10]
1010:6255  16               PUSH SS
1010:6256  50               PUSH AX
1010:6257  ff76fe           PUSH word ptr [BP + -0x2]
1010:625a  57               PUSH DI
1010:625b  9a7a731010       CALLF 0x1010:737a
1010:6260  8b46f2           MOV AX,word ptr [BP + -0xe]
1010:6263  0b46f0           OR AX,word ptr [BP + -0x10]
1010:6266  75c9             JNZ 0x1010:6231
1010:6268  8b7606           MOV SI,word ptr [BP + 0x6]
LAB_1010_626b:
1010:626b  837e0a01         CMP word ptr [BP + 0xa],0x1
1010:626f  0f85ee01         JNZ 0x1010:6461
1010:6273  8e4608           MOV ES,word ptr [BP + 0x8]
1010:6276  26c6845c0200     MOV byte ptr ES:[SI + 0x25c],0x0
1010:627c  26c45c08         LES BX,ES:[SI + 0x8]
1010:6280  6626ff7718       PUSH dword ptr ES:[BX + 0x18]
1010:6285  9aa6971010       CALLF 0x1010:97a6
1010:628a  8e4608           MOV ES,word ptr [BP + 0x8]
1010:628d  6626837c0e00     CMP dword ptr ES:[SI + 0xe],0x0
1010:6293  7431             JZ 0x1010:62c6
1010:6295  26ff740c         PUSH word ptr ES:[SI + 0xc]
1010:6299  9a2800f012       CALLF 0x12f0:0028
1010:629e  8e4608           MOV ES,word ptr [BP + 0x8]
1010:62a1  26ff740c         PUSH word ptr ES:[SI + 0xc]
1010:62a5  9a2000f012       CALLF 0x12f0:0020
1010:62aa  8e4608           MOV ES,word ptr [BP + 0x8]
1010:62ad  26c7440c0000     MOV word ptr ES:[SI + 0xc],0x0
1010:62b3  662bc0           SUB EAX,EAX
1010:62b6  662689440e       MOV dword ptr ES:[SI + 0xe],EAX
1010:62bb  6626894412       MOV dword ptr ES:[SI + 0x12],EAX
1010:62c0  26c6845c0202     MOV byte ptr ES:[SI + 0x25c],0x2
LAB_1010_62c6:
1010:62c6  b89c71           MOV AX,0x719c
1010:62c9  b91010           MOV CX,0x1010
1010:62cc  0bc8             OR CX,AX
1010:62ce  0f841402         JZ 0x1010:64e6
1010:62d2  681010           PUSH 0x1010
1010:62d5  e9f501           JMP 0x1010:64cd
LAB_1010_62d8:
1010:62d8  8b4e0a           MOV CX,word ptr [BP + 0xa]
1010:62db  83f901           CMP CX,0x1
1010:62de  7504             JNZ 0x1010:62e4
1010:62e0  26fe4421         INC byte ptr ES:[SI + 0x21]
LAB_1010_62e4:
1010:62e4  83f9ff           CMP CX,-0x1
1010:62e7  0f857601         JNZ 0x1010:6461
1010:62eb  8b7e06           MOV DI,word ptr [BP + 0x6]
1010:62ee  8e46fa           MOV ES,word ptr [BP + -0x6]
1010:62f1  26807c2100       CMP byte ptr ES:[SI + 0x21],0x0
1010:62f6  0f84b400         JZ 0x1010:63ae
1010:62fa  26fe4c21         DEC byte ptr ES:[SI + 0x21]
1010:62fe  0f855f01         JNZ 0x1010:6461
1010:6302  66c746f400000000 MOV dword ptr [BP + -0xc],0x0
1010:630a  8bc7             MOV AX,DI
1010:630c  8b5608           MOV DX,word ptr [BP + 0x8]
1010:630f  058003           ADD AX,0x380
1010:6312  52               PUSH DX
1010:6313  50               PUSH AX
1010:6314  9a1c731010       CALLF 0x1010:731c
1010:6319  8946f4           MOV word ptr [BP + -0xc],AX
1010:631c  8956f6           MOV word ptr [BP + -0xa],DX
1010:631f  8bc2             MOV AX,DX
1010:6321  0b46f4           OR AX,word ptr [BP + -0xc]
1010:6324  7457             JZ 0x1010:637d
1010:6326  8976f8           MOV word ptr [BP + -0x8],SI
1010:6329  8b7606           MOV SI,word ptr [BP + 0x6]
1010:632c  8b7ef8           MOV DI,word ptr [BP + -0x8]
LAB_1010_632f:
1010:632f  8bc7             MOV AX,DI
1010:6331  8b56fa           MOV DX,word ptr [BP + -0x6]
1010:6334  050400           ADD AX,0x4
1010:6337  52               PUSH DX
1010:6338  50               PUSH AX
1010:6339  66ff76f4         PUSH dword ptr [BP + -0xc]
1010:633d  8bc6             MOV AX,SI
1010:633f  8b5608           MOV DX,word ptr [BP + 0x8]
1010:6342  058003           ADD AX,0x380
1010:6345  52               PUSH DX
1010:6346  50               PUSH AX
1010:6347  9a58771010       CALLF 0x1010:7758
1010:634c  050400           ADD AX,0x4
1010:634f  52               PUSH DX
1010:6350  50               PUSH AX
1010:6351  9a52120010       CALLF 0x1000:1252
1010:6356  83c408           ADD SP,0x8
1010:6359  0bc0             OR AX,AX
1010:635b  7435             JZ 0x1010:6392
1010:635d  8d46f4           LEA AX,[BP + -0xc]
1010:6360  16               PUSH SS
1010:6361  50               PUSH AX
1010:6362  8bce             MOV CX,SI
1010:6364  8b5608           MOV DX,word ptr [BP + 0x8]
1010:6367  81c18003         ADD CX,0x380
1010:636b  52               PUSH DX
1010:636c  51               PUSH CX
1010:636d  9a7a731010       CALLF 0x1010:737a
1010:6372  8b46f6           MOV AX,word ptr [BP + -0xa]
1010:6375  0b46f4           OR AX,word ptr [BP + -0xc]
1010:6378  75b5             JNZ 0x1010:632f
1010:637a  8b76f8           MOV SI,word ptr [BP + -0x8]
LAB_1010_637d:
1010:637d  c646ff00         MOV byte ptr [BP + -0x1],0x0
LAB_1010_6381:
1010:6381  807eff00         CMP byte ptr [BP + -0x1],0x0
1010:6385  7415             JZ 0x1010:639c
1010:6387  8e46fa           MOV ES,word ptr [BP + -0x6]
1010:638a  26c6442001       MOV byte ptr ES:[SI + 0x20],0x1
1010:638f  e9cf00           JMP 0x1010:6461
LAB_1010_6392:
1010:6392  c646ff01         MOV byte ptr [BP + -0x1],0x1
1010:6396  8b76f8           MOV SI,word ptr [BP + -0x8]
1010:6399  ebe6             JMP 0x1010:6381
LAB_1010_639c:
1010:639c  8bc6             MOV AX,SI
1010:639e  8b56fa           MOV DX,word ptr [BP + -0x6]
1010:63a1  050400           ADD AX,0x4
1010:63a4  52               PUSH DX
1010:63a5  50               PUSH AX
1010:63a6  66ff7606         PUSH dword ptr [BP + 0x6]
1010:63aa  e9af00           JMP 0x1010:645c
LAB_1010_63ae:
1010:63ae  26c6442100       MOV byte ptr ES:[SI + 0x21],0x0
1010:63b3  66c746f400000000 MOV dword ptr [BP + -0xc],0x0
1010:63bb  8bc7             MOV AX,DI
1010:63bd  8b5608           MOV DX,word ptr [BP + 0x8]
1010:63c0  058003           ADD AX,0x380
1010:63c3  52               PUSH DX
1010:63c4  50               PUSH AX
1010:63c5  9a1c731010       CALLF 0x1010:731c
1010:63ca  8946f4           MOV word ptr [BP + -0xc],AX
1010:63cd  8956f6           MOV word ptr [BP + -0xa],DX
1010:63d0  8976f8           MOV word ptr [BP + -0x8],SI
1010:63d3  8bc2             MOV AX,DX
1010:63d5  0b46f4           OR AX,word ptr [BP + -0xc]
1010:63d8  751a             JNZ 0x1010:63f4
1010:63da  8bfe             MOV DI,SI
1010:63dc  8b7606           MOV SI,word ptr [BP + 0x6]
LAB_1010_63df:
1010:63df  c646ff00         MOV byte ptr [BP + -0x1],0x0
LAB_1010_63e3:
1010:63e3  807eff00         CMP byte ptr [BP + -0x1],0x0
1010:63e7  7465             JZ 0x1010:644e
1010:63e9  8e46fa           MOV ES,word ptr [BP + -0x6]
1010:63ec  26c6452001       MOV byte ptr ES:[DI + 0x20],0x1
1010:63f1  eb6e             JMP 0x1010:6461
LAB_1010_63f4:
1010:63f4  8b7606           MOV SI,word ptr [BP + 0x6]
1010:63f7  8b7ef8           MOV DI,word ptr [BP + -0x8]
LAB_1010_63fa:
1010:63fa  8bc7             MOV AX,DI
1010:63fc  8b56fa           MOV DX,word ptr [BP + -0x6]
1010:63ff  050400           ADD AX,0x4
1010:6402  52               PUSH DX
1010:6403  50               PUSH AX
1010:6404  66ff76f4         PUSH dword ptr [BP + -0xc]
1010:6408  8bc6             MOV AX,SI
1010:640a  8b5608           MOV DX,word ptr [BP + 0x8]
1010:640d  058003           ADD AX,0x380
1010:6410  52               PUSH DX
1010:6411  50               PUSH AX
1010:6412  9a58771010       CALLF 0x1010:7758
1010:6417  050400           ADD AX,0x4
1010:641a  52               PUSH DX
1010:641b  50               PUSH AX
1010:641c  9a52120010       CALLF 0x1000:1252
1010:6421  83c408           ADD SP,0x8
1010:6424  0bc0             OR AX,AX
1010:6426  7420             JZ 0x1010:6448
1010:6428  8d46f4           LEA AX,[BP + -0xc]
1010:642b  16               PUSH SS
1010:642c  50               PUSH AX
1010:642d  8bce             MOV CX,SI
1010:642f  8b5608           MOV DX,word ptr [BP + 0x8]
1010:6432  81c18003         ADD CX,0x380
1010:6436  52               PUSH DX
1010:6437  51               PUSH CX
1010:6438  9a7a731010       CALLF 0x1010:737a
1010:643d  8b46f6           MOV AX,word ptr [BP + -0xa]
1010:6440  0b46f4           OR AX,word ptr [BP + -0xc]
1010:6443  75b5             JNZ 0x1010:63fa
1010:6445  eb98             JMP 0x1010:63df
LAB_1010_6448:
1010:6448  c646ff01         MOV byte ptr [BP + -0x1],0x1
1010:644c  eb95             JMP 0x1010:63e3
LAB_1010_644e:
1010:644e  8bc7             MOV AX,DI
1010:6450  8b56fa           MOV DX,word ptr [BP + -0x6]
1010:6453  050400           ADD AX,0x4
1010:6456  52               PUSH DX
1010:6457  50               PUSH AX
1010:6458  ff7608           PUSH word ptr [BP + 0x8]
1010:645b  56               PUSH SI
LAB_1010_645c:
1010:645c  9a3a361010       CALLF 0x1010:363a
LAB_1010_6461:
1010:6461  b001             MOV AL,0x1
1010:6463  5e               POP SI
1010:6464  5f               POP DI
1010:6465  c9               LEAVE
1010:6466  ca0a00           RETF 0xa
LAB_1010_646a:
1010:646a  8b7606           MOV SI,word ptr [BP + 0x6]
1010:646d  8e4608           MOV ES,word ptr [BP + 0x8]
1010:6470  26c6845c0200     MOV byte ptr ES:[SI + 0x25c],0x0
1010:6476  26c45c08         LES BX,ES:[SI + 0x8]
1010:647a  6626ff7718       PUSH dword ptr ES:[BX + 0x18]
1010:647f  9aa6971010       CALLF 0x1010:97a6
1010:6484  8e4608           MOV ES,word ptr [BP + 0x8]
1010:6487  6626837c0e00     CMP dword ptr ES:[SI + 0xe],0x0
1010:648d  7431             JZ 0x1010:64c0
1010:648f  26ff740c         PUSH word ptr ES:[SI + 0xc]
1010:6493  9a2800f012       CALLF 0x12f0:0028
1010:6498  8e4608           MOV ES,word ptr [BP + 0x8]
1010:649b  26ff740c         PUSH word ptr ES:[SI + 0xc]
1010:649f  9a2000f012       CALLF 0x12f0:0020
1010:64a4  8e4608           MOV ES,word ptr [BP + 0x8]
1010:64a7  26c7440c0000     MOV word ptr ES:[SI + 0xc],0x0
1010:64ad  662bc0           SUB EAX,EAX
1010:64b0  662689440e       MOV dword ptr ES:[SI + 0xe],EAX
1010:64b5  6626894412       MOV dword ptr ES:[SI + 0x12],EAX
1010:64ba  26c6845c0202     MOV byte ptr ES:[SI + 0x25c],0x2
LAB_1010_64c0:
1010:64c0  b88871           MOV AX,0x7188
1010:64c3  b91010           MOV CX,0x1010
1010:64c6  0bc8             OR CX,AX
1010:64c8  741c             JZ 0x1010:64e6
1010:64ca  681010           PUSH 0x1010
LAB_1010_64cd:
1010:64cd  50               PUSH AX
1010:64ce  8e4608           MOV ES,word ptr [BP + 0x8]
1010:64d1  26c45c08         LES BX,ES:[SI + 0x8]
1010:64d5  6626ff7714       PUSH dword ptr ES:[BX + 0x14]
1010:64da  26c45f14         LES BX,ES:[BX + 0x14]
1010:64de  26c41f           LES BX,ES:[BX]
1010:64e1  26ff9fec00       CALLF [BX + 0xec]
LAB_1010_64e6:
1010:64e6  8e4608           MOV ES,word ptr [BP + 0x8]
1010:64e9  268a845c02       MOV AL,byte ptr ES:[SI + 0x25c]
1010:64ee  5e               POP SI
1010:64ef  5f               POP DI
1010:64f0  c9               LEAVE
1010:64f1  ca0a00           RETF 0xa

; ==== FUN_1010_64f4 ====
1010:64f4  c81a0100         ENTER 0x11a,0x0
1010:64f8  57               PUSH DI
1010:64f9  56               PUSH SI
1010:64fa  c45e06           LES BX,[BP + 0x6]
1010:64fd  2683bf400200     CMP word ptr ES:[BX + 0x240],0x0
1010:6503  0f857301         JNZ 0x1010:667a
1010:6507  8d876402         LEA AX,[BX + 0x264]
1010:650b  06               PUSH ES
1010:650c  50               PUSH AX
1010:650d  6626ffb7ba03     PUSH dword ptr ES:[BX + 0x3ba]
1010:6513  8bf0             MOV SI,AX
1010:6515  8cc7             MOV DI,ES
1010:6517  9a6c811010       CALLF 0x1010:816c
1010:651c  bbac39           MOV BX,0x39ac
1010:651f  b80810           MOV AX,0x1008
1010:6522  899eeefe         MOV word ptr [BP + 0xfeee],BX
1010:6526  8986f0fe         MOV word ptr [BP + 0xfef0],AX
1010:652a  89b6eafe         MOV word ptr [BP + 0xfeea],SI
1010:652e  89beecfe         MOV word ptr [BP + 0xfeec],DI
1010:6532  56               PUSH SI
1010:6533  1e               PUSH DS
1010:6534  57               PUSH DI
1010:6535  1f               POP DS
1010:6536  c4beeefe         LES DI,[BP + 0xfeee]
1010:653a  b9ffff           MOV CX,0xffff
1010:653d  33c0             XOR AX,AX
1010:653f  f2ae             SCASB.REPNE ES:DI
1010:6541  f7d1             NOT CX
1010:6543  2bf9             SUB DI,CX
1010:6545  8bd9             MOV BX,CX
1010:6547  87fe             XCHG SI,DI
1010:6549  1e               PUSH DS
1010:654a  06               PUSH ES
1010:654b  1f               POP DS
1010:654c  07               POP ES
1010:654d  b9ffff           MOV CX,0xffff
1010:6550  f2ae             SCASB.REPNE ES:DI
1010:6552  4f               DEC DI
1010:6553  8bcb             MOV CX,BX
1010:6555  d1e9             SHR CX,0x1
1010:6557  f3a5             MOVSW.REP ES:DI,SI
1010:6559  13c9             ADC CX,CX
1010:655b  f3a4             MOVSB.REP ES:DI,SI
1010:655d  1f               POP DS
1010:655e  5e               POP SI
1010:655f  bb2472           MOV BX,0x7224
1010:6562  b81010           MOV AX,0x1010
1010:6565  8bfb             MOV DI,BX
1010:6567  8ec0             MOV ES,AX
1010:6569  1e               PUSH DS
1010:656a  c5b6eafe         LDS SI,[BP + 0xfeea]
1010:656e  b9ffff           MOV CX,0xffff
1010:6571  33c0             XOR AX,AX
1010:6573  f2ae             SCASB.REPNE ES:DI
1010:6575  f7d1             NOT CX
1010:6577  2bf9             SUB DI,CX
1010:6579  51               PUSH CX
1010:657a  87fe             XCHG SI,DI
1010:657c  1e               PUSH DS
1010:657d  06               PUSH ES
1010:657e  1f               POP DS
1010:657f  07               POP ES
1010:6580  b9ffff           MOV CX,0xffff
1010:6583  f2ae             SCASB.REPNE ES:DI
1010:6585  4f               DEC DI
1010:6586  59               POP CX
1010:6587  d1e9             SHR CX,0x1
1010:6589  f3a5             MOVSW.REP ES:DI,SI
1010:658b  13c9             ADC CX,CX
1010:658d  f3a4             MOVSB.REP ES:DI,SI
1010:658f  1f               POP DS
1010:6590  66ffb6eafe       PUSH dword ptr [BP + 0xfeea]
1010:6595  8d86f2fe         LEA AX,[BP + 0xfef2]
1010:6599  16               PUSH SS
1010:659a  50               PUSH AX
1010:659b  6a40             PUSH 0x40
1010:659d  9a5000f012       CALLF 0x12f0:0050
1010:65a2  8946fe           MOV word ptr [BP + -0x2],AX
1010:65a5  40               INC AX
1010:65a6  7540             JNZ 0x1010:65e8
1010:65a8  668b4606         MOV EAX,dword ptr [BP + 0x6]
1010:65ac  056402           ADD AX,0x264
1010:65af  6650             PUSH EAX
1010:65b1  681010           PUSH 0x1010
1010:65b4  68be71           PUSH 0x71be
1010:65b7  8d867aff         LEA AX,[BP + 0xff7a]
1010:65bb  16               PUSH SS
1010:65bc  50               PUSH AX
1010:65bd  9ac6070010       CALLF 0x1000:07c6
1010:65c2  83c40c           ADD SP,0xc
1010:65c5  6a00             PUSH 0x0
1010:65c7  8d867aff         LEA AX,[BP + 0xff7a]
1010:65cb  16               PUSH SS
1010:65cc  50               PUSH AX
1010:65cd  681010           PUSH 0x1010
1010:65d0  68b82c           PUSH 0x2cb8
1010:65d3  681020           PUSH 0x2010
1010:65d6  9aec00f012       CALLF 0x12f0:00ec
1010:65db  c45e06           LES BX,[BP + 0x6]
1010:65de  26c78740020000   MOV word ptr ES:[BX + 0x240],0x0
1010:65e5  eb0c             JMP 0x1010:65f3
LAB_1010_65e8:
1010:65e8  8b46fe           MOV AX,word ptr [BP + -0x2]
1010:65eb  c45e06           LES BX,[BP + 0x6]
1010:65ee  2689874002       MOV word ptr ES:[BX + 0x240],AX
LAB_1010_65f3:
1010:65f3  c45e06           LES BX,[BP + 0x6]
1010:65f6  2683bf400200     CMP word ptr ES:[BX + 0x240],0x0
1010:65fc  757c             JNZ 0x1010:667a
1010:65fe  26c6875c0200     MOV byte ptr ES:[BX + 0x25c],0x0
1010:6604  26c45f08         LES BX,ES:[BX + 0x8]
1010:6608  6626ff7718       PUSH dword ptr ES:[BX + 0x18]
1010:660d  9aa6971010       CALLF 0x1010:97a6
1010:6612  c45e06           LES BX,[BP + 0x6]
1010:6615  6626837f0e00     CMP dword ptr ES:[BX + 0xe],0x0
1010:661b  742f             JZ 0x1010:664c
1010:661d  26ff770c         PUSH word ptr ES:[BX + 0xc]
1010:6621  9a2800f012       CALLF 0x12f0:0028
1010:6626  c45e06           LES BX,[BP + 0x6]
1010:6629  26ff770c         PUSH word ptr ES:[BX + 0xc]
1010:662d  9a2000f012       CALLF 0x12f0:0020
1010:6632  c45e06           LES BX,[BP + 0x6]
1010:6635  662bc0           SUB EAX,EAX
1010:6638  2689470c         MOV word ptr ES:[BX + 0xc],AX
1010:663c  662689470e       MOV dword ptr ES:[BX + 0xe],EAX
1010:6641  6626894712       MOV dword ptr ES:[BX + 0x12],EAX
1010:6646  26c6875c0202     MOV byte ptr ES:[BX + 0x25c],0x2
LAB_1010_664c:
1010:664c  b8da71           MOV AX,0x71da
1010:664f  b91010           MOV CX,0x1010
1010:6652  0bc8             OR CX,AX
1010:6654  741c             JZ 0x1010:6672
1010:6656  681010           PUSH 0x1010
1010:6659  50               PUSH AX
1010:665a  c45e06           LES BX,[BP + 0x6]
1010:665d  26c45f08         LES BX,ES:[BX + 0x8]
LAB_1010_6661:
1010:6661  6626ff7714       PUSH dword ptr ES:[BX + 0x14]
1010:6666  26c45f14         LES BX,ES:[BX + 0x14]
1010:666a  26c41f           LES BX,ES:[BX]
1010:666d  26ff9fec00       CALLF [BX + 0xec]
LAB_1010_6672:
1010:6672  33c0             XOR AX,AX
1010:6674  5e               POP SI
1010:6675  5f               POP DI
1010:6676  c9               LEAVE
1010:6677  ca0800           RETF 0x8
LAB_1010_667a:
1010:667a  8bf3             MOV SI,BX
1010:667c  6a00             PUSH 0x0
1010:667e  668b460a         MOV EAX,dword ptr [BP + 0xa]
1010:6682  660504000000     ADD EAX,0x4
1010:6688  6650             PUSH EAX
1010:668a  26ffb44002       PUSH word ptr ES:[SI + 0x240]
1010:668f  9aea050010       CALLF 0x1000:05ea
1010:6694  83c408           ADD SP,0x8
1010:6697  8e4608           MOV ES,word ptr [BP + 0x8]
1010:669a  26ffb44002       PUSH word ptr ES:[SI + 0x240]
1010:669f  8d844602         LEA AX,[SI + 0x246]
1010:66a3  06               PUSH ES
1010:66a4  50               PUSH AX
1010:66a5  666a04           PUSH 0x4
1010:66a8  8986e6fe         MOV word ptr [BP + 0xfee6],AX
1010:66ac  8c86e8fe         MOV word ptr [BP + 0xfee8],ES
1010:66b0  9a9c00f012       CALLF 0x12f0:009c
1010:66b5  6a00             PUSH 0x0
1010:66b7  66ff760a         PUSH dword ptr [BP + 0xa]
1010:66bb  8e4608           MOV ES,word ptr [BP + 0x8]
1010:66be  26ffb44002       PUSH word ptr ES:[SI + 0x240]
1010:66c3  9aea050010       CALLF 0x1000:05ea
1010:66c8  83c408           ADD SP,0x8
1010:66cb  c49ee6fe         LES BX,[BP + 0xfee6]
1010:66cf  6626ff37         PUSH dword ptr ES:[BX]
1010:66d3  8bc6             MOV AX,SI
1010:66d5  8b5608           MOV DX,word ptr [BP + 0x8]
1010:66d8  054202           ADD AX,0x242
1010:66db  52               PUSH DX
1010:66dc  50               PUSH AX
1010:66dd  52               PUSH DX
1010:66de  56               PUSH SI
1010:66df  9a70581010       CALLF 0x1010:5870
1010:66e4  3c08             CMP AL,0x8
1010:66e6  746e             JZ 0x1010:6756
1010:66e8  8e4608           MOV ES,word ptr [BP + 0x8]
1010:66eb  26c6845c0200     MOV byte ptr ES:[SI + 0x25c],0x0
1010:66f1  26c45c08         LES BX,ES:[SI + 0x8]
1010:66f5  6626ff7718       PUSH dword ptr ES:[BX + 0x18]
1010:66fa  9aa6971010       CALLF 0x1010:97a6
1010:66ff  8e4608           MOV ES,word ptr [BP + 0x8]
1010:6702  6626837c0e00     CMP dword ptr ES:[SI + 0xe],0x0
1010:6708  7431             JZ 0x1010:673b
1010:670a  26ff740c         PUSH word ptr ES:[SI + 0xc]
1010:670e  9a2800f012       CALLF 0x12f0:0028
1010:6713  8e4608           MOV ES,word ptr [BP + 0x8]
1010:6716  26ff740c         PUSH word ptr ES:[SI + 0xc]
1010:671a  9a2000f012       CALLF 0x12f0:0020
1010:671f  8e4608           MOV ES,word ptr [BP + 0x8]
1010:6722  26c7440c0000     MOV word ptr ES:[SI + 0xc],0x0
1010:6728  662bc0           SUB EAX,EAX
1010:672b  662689440e       MOV dword ptr ES:[SI + 0xe],EAX
1010:6730  6626894412       MOV dword ptr ES:[SI + 0x12],EAX
1010:6735  26c6845c0202     MOV byte ptr ES:[SI + 0x25c],0x2
LAB_1010_673b:
1010:673b  b82e72           MOV AX,0x722e
1010:673e  b91010           MOV CX,0x1010
1010:6741  0bc8             OR CX,AX
1010:6743  0f842bff         JZ 0x1010:6672
1010:6747  681010           PUSH 0x1010
1010:674a  50               PUSH AX
1010:674b  8e4608           MOV ES,word ptr [BP + 0x8]
1010:674e  26c45c08         LES BX,ES:[SI + 0x8]
1010:6752  e90cff           JMP 0x1010:6661
LAB_1010_6756:
1010:6756  8e4608           MOV ES,word ptr [BP + 0x8]
1010:6759  66268b844602     MOV EAX,dword ptr ES:[SI + 0x246]
1010:675f  662689844a02     MOV dword ptr ES:[SI + 0x24a],EAX
1010:6765  268b944c02       MOV DX,word ptr ES:[SI + 0x24c]
1010:676a  663d00c80000     CMP EAX,0xc800
1010:6770  760a             JBE 0x1010:677c
1010:6772  66c746fc00c80000 MOV dword ptr [BP + -0x4],0xc800
1010:677a  eb0b             JMP 0x1010:6787
LAB_1010_677c:
1010:677c  268b844a02       MOV AX,word ptr ES:[SI + 0x24a]
1010:6781  8946fc           MOV word ptr [BP + -0x4],AX
1010:6784  8956fe           MOV word ptr [BP + -0x2],DX
LAB_1010_6787:
1010:6787  8e4608           MOV ES,word ptr [BP + 0x8]
1010:678a  26ffb44002       PUSH word ptr ES:[SI + 0x240]
1010:678f  8d844202         LEA AX,[SI + 0x242]
1010:6793  06               PUSH ES
1010:6794  50               PUSH AX
1010:6795  66ff76fc         PUSH dword ptr [BP + -0x4]
1010:6799  9a9c00f012       CALLF 0x12f0:009c
1010:679e  8946f8           MOV word ptr [BP + -0x8],AX
1010:67a1  8956fa           MOV word ptr [BP + -0x6],DX
1010:67a4  3b46fc           CMP AX,word ptr [BP + -0x4]
1010:67a7  7505             JNZ 0x1010:67ae
1010:67a9  3b56fe           CMP DX,word ptr [BP + -0x2]
1010:67ac  747c             JZ 0x1010:682a
LAB_1010_67ae:
1010:67ae  8e4608           MOV ES,word ptr [BP + 0x8]
1010:67b1  26c6845c0200     MOV byte ptr ES:[SI + 0x25c],0x0
1010:67b7  26c45c08         LES BX,ES:[SI + 0x8]
1010:67bb  6626ff7718       PUSH dword ptr ES:[BX + 0x18]
1010:67c0  9aa6971010       CALLF 0x1010:97a6
1010:67c5  8e4608           MOV ES,word ptr [BP + 0x8]
1010:67c8  6626837c0e00     CMP dword ptr ES:[SI + 0xe],0x0
1010:67ce  7431             JZ 0x1010:6801
1010:67d0  26ff740c         PUSH word ptr ES:[SI + 0xc]
1010:67d4  9a2800f012       CALLF 0x12f0:0028
1010:67d9  8e4608           MOV ES,word ptr [BP + 0x8]
1010:67dc  26ff740c         PUSH word ptr ES:[SI + 0xc]
1010:67e0  9a2000f012       CALLF 0x12f0:0020
1010:67e5  8e4608           MOV ES,word ptr [BP + 0x8]
1010:67e8  26c7440c0000     MOV word ptr ES:[SI + 0xc],0x0
1010:67ee  662bc0           SUB EAX,EAX
1010:67f1  662689440e       MOV dword ptr ES:[SI + 0xe],EAX
1010:67f6  6626894412       MOV dword ptr ES:[SI + 0x12],EAX
1010:67fb  26c6845c0202     MOV byte ptr ES:[SI + 0x25c],0x2
LAB_1010_6801:
1010:6801  b80272           MOV AX,0x7202
1010:6804  b91010           MOV CX,0x1010
1010:6807  0bc8             OR CX,AX
1010:6809  747a             JZ 0x1010:6885
1010:680b  681010           PUSH 0x1010
1010:680e  50               PUSH AX
1010:680f  8e4608           MOV ES,word ptr [BP + 0x8]
1010:6812  26c45c08         LES BX,ES:[SI + 0x8]
1010:6816  6626ff7714       PUSH dword ptr ES:[BX + 0x14]
1010:681b  26c45f14         LES BX,ES:[BX + 0x14]
1010:681f  26c41f           LES BX,ES:[BX]
1010:6822  26ff9fec00       CALLF [BX + 0xec]
1010:6827  eb5c             JMP 0x1010:6885
LAB_1010_682a:
1010:682a  8e4608           MOV ES,word ptr [BP + 0x8]
1010:682d  2629844a02       SUB word ptr ES:[SI + 0x24a],AX
1010:6832  2619944c02       SBB word ptr ES:[SI + 0x24c],DX
1010:6837  662683bc4a0200   CMP dword ptr ES:[SI + 0x24a],0x0
1010:683e  752e             JNZ 0x1010:686e
1010:6840  8bc6             MOV AX,SI
1010:6842  8b5608           MOV DX,word ptr [BP + 0x8]
1010:6845  054e02           ADD AX,0x24e
1010:6848  52               PUSH DX
1010:6849  50               PUSH AX
1010:684a  8ec2             MOV ES,DX
1010:684c  6626ffb44602     PUSH dword ptr ES:[SI + 0x246]
1010:6852  52               PUSH DX
1010:6853  56               PUSH SI
1010:6854  9a32541010       CALLF 0x1010:5432
1010:6859  8e4608           MOV ES,word ptr [BP + 0x8]
1010:685c  26c6845c0202     MOV byte ptr ES:[SI + 0x25c],0x2
1010:6862  6626c784420200000000 MOV dword ptr ES:[SI + 0x242],0x0
1010:686c  eb17             JMP 0x1010:6885
LAB_1010_686e:
1010:686e  2bc0             SUB AX,AX
1010:6870  8b4ef8           MOV CX,word ptr [BP + -0x8]
1010:6873  26018c4202       ADD word ptr ES:[SI + 0x242],CX
1010:6878  1346fa           ADC AX,word ptr [BP + -0x6]
1010:687b  b96800           MOV CX,0x68
1010:687e  d3e0             SHL AX,CL
1010:6880  2601844402       ADD word ptr ES:[SI + 0x244],AX
LAB_1010_6885:
1010:6885  b80100           MOV AX,0x1
1010:6888  5e               POP SI
1010:6889  5f               POP DI
1010:688a  c9               LEAVE
1010:688b  ca0800           RETF 0x8

; ==== FUN_1010_688e ====
1010:688e  c89e0100         ENTER 0x19e,0x0
1010:6892  57               PUSH DI
1010:6893  56               PUSH SI
1010:6894  c47606           LES SI,[BP + 0x6]
1010:6897  2680bc5c0201     CMP byte ptr ES:[SI + 0x25c],0x1
1010:689d  0f847b03         JZ 0x1010:6c1c
1010:68a1  2680bc5c0200     CMP byte ptr ES:[SI + 0x25c],0x0
1010:68a7  0f847103         JZ 0x1010:6c1c
1010:68ab  2680bc5c0202     CMP byte ptr ES:[SI + 0x25c],0x2
1010:68b1  0f843f01         JZ 0x1010:69f4
1010:68b5  66ff760a         PUSH dword ptr [BP + 0xa]
1010:68b9  6626ff7404       PUSH dword ptr ES:[SI + 0x4]
1010:68be  9ae8871010       CALLF 0x1010:87e8
1010:68c3  8e4608           MOV ES,word ptr [BP + 0x8]
1010:68c6  2680bc5c0207     CMP byte ptr ES:[SI + 0x25c],0x7
1010:68cc  0f851b01         JNZ 0x1010:69eb
1010:68d0  662681bc4a0200c80000 CMP dword ptr ES:[SI + 0x24a],0xc800
1010:68da  760a             JBE 0x1010:68e6
1010:68dc  66c746fc00c80000 MOV dword ptr [BP + -0x4],0xc800
1010:68e4  eb0a             JMP 0x1010:68f0
LAB_1010_68e6:
1010:68e6  66268b844a02     MOV EAX,dword ptr ES:[SI + 0x24a]
1010:68ec  668946fc         MOV dword ptr [BP + -0x4],EAX
LAB_1010_68f0:
1010:68f0  26ffb44002       PUSH word ptr ES:[SI + 0x240]
1010:68f5  8d844202         LEA AX,[SI + 0x242]
1010:68f9  06               PUSH ES
1010:68fa  50               PUSH AX
1010:68fb  66ff76fc         PUSH dword ptr [BP + -0x4]
1010:68ff  9a9c00f012       CALLF 0x12f0:009c
1010:6904  8946f8           MOV word ptr [BP + -0x8],AX
1010:6907  8956fa           MOV word ptr [BP + -0x6],DX
1010:690a  3b46fc           CMP AX,word ptr [BP + -0x4]
1010:690d  7505             JNZ 0x1010:6914
1010:690f  3b56fe           CMP DX,word ptr [BP + -0x2]
1010:6912  747c             JZ 0x1010:6990
LAB_1010_6914:
1010:6914  8e4608           MOV ES,word ptr [BP + 0x8]
1010:6917  26c6845c0200     MOV byte ptr ES:[SI + 0x25c],0x0
1010:691d  26c45c08         LES BX,ES:[SI + 0x8]
1010:6921  6626ff7718       PUSH dword ptr ES:[BX + 0x18]
1010:6926  9aa6971010       CALLF 0x1010:97a6
1010:692b  8e4608           MOV ES,word ptr [BP + 0x8]
1010:692e  6626837c0e00     CMP dword ptr ES:[SI + 0xe],0x0
1010:6934  7431             JZ 0x1010:6967
1010:6936  26ff740c         PUSH word ptr ES:[SI + 0xc]
1010:693a  9a2800f012       CALLF 0x12f0:0028
1010:693f  8e4608           MOV ES,word ptr [BP + 0x8]
1010:6942  26ff740c         PUSH word ptr ES:[SI + 0xc]
1010:6946  9a2000f012       CALLF 0x12f0:0020
1010:694b  8e4608           MOV ES,word ptr [BP + 0x8]
1010:694e  26c7440c0000     MOV word ptr ES:[SI + 0xc],0x0
1010:6954  662bc0           SUB EAX,EAX
1010:6957  662689440e       MOV dword ptr ES:[SI + 0xe],EAX
1010:695c  6626894412       MOV dword ptr ES:[SI + 0x12],EAX
1010:6961  26c6845c0202     MOV byte ptr ES:[SI + 0x25c],0x2
LAB_1010_6967:
1010:6967  b80272           MOV AX,0x7202
1010:696a  b91010           MOV CX,0x1010
1010:696d  0bc8             OR CX,AX
1010:696f  747a             JZ 0x1010:69eb
1010:6971  681010           PUSH 0x1010
1010:6974  50               PUSH AX
1010:6975  8e4608           MOV ES,word ptr [BP + 0x8]
1010:6978  26c45c08         LES BX,ES:[SI + 0x8]
1010:697c  6626ff7714       PUSH dword ptr ES:[BX + 0x14]
1010:6981  26c45f14         LES BX,ES:[BX + 0x14]
1010:6985  26c41f           LES BX,ES:[BX]
1010:6988  26ff9fec00       CALLF [BX + 0xec]
1010:698d  eb5c             JMP 0x1010:69eb
LAB_1010_6990:
1010:6990  8e4608           MOV ES,word ptr [BP + 0x8]
1010:6993  2629844a02       SUB word ptr ES:[SI + 0x24a],AX
1010:6998  2619944c02       SBB word ptr ES:[SI + 0x24c],DX
1010:699d  662683bc4a0200   CMP dword ptr ES:[SI + 0x24a],0x0
1010:69a4  752e             JNZ 0x1010:69d4
1010:69a6  8bc6             MOV AX,SI
1010:69a8  8b5608           MOV DX,word ptr [BP + 0x8]
1010:69ab  054e02           ADD AX,0x24e
1010:69ae  52               PUSH DX
1010:69af  50               PUSH AX
1010:69b0  8ec2             MOV ES,DX
1010:69b2  6626ffb44602     PUSH dword ptr ES:[SI + 0x246]
1010:69b8  52               PUSH DX
1010:69b9  56               PUSH SI
1010:69ba  9a32541010       CALLF 0x1010:5432
1010:69bf  8e4608           MOV ES,word ptr [BP + 0x8]
1010:69c2  26c6845c0202     MOV byte ptr ES:[SI + 0x25c],0x2
1010:69c8  662bc0           SUB EAX,EAX
1010:69cb  662689844202     MOV dword ptr ES:[SI + 0x242],EAX
1010:69d1  eb18             JMP 0x1010:69eb
LAB_1010_69d4:
1010:69d4  2bc0             SUB AX,AX
1010:69d6  8b4ef8           MOV CX,word ptr [BP + -0x8]
1010:69d9  26018c4202       ADD word ptr ES:[SI + 0x242],CX
1010:69de  1346fa           ADC AX,word ptr [BP + -0x6]
1010:69e1  b96800           MOV CX,0x68
1010:69e4  d3e0             SHL AX,CL
1010:69e6  2601844402       ADD word ptr ES:[SI + 0x244],AX
LAB_1010_69eb:
1010:69eb  b001             MOV AL,0x1
1010:69ed  5e               POP SI
1010:69ee  5f               POP DI
1010:69ef  c9               LEAVE
1010:69f0  ca0800           RETF 0x8
LAB_1010_69f4:
1010:69f4  66837e0a00       CMP dword ptr [BP + 0xa],0x0
1010:69f9  7510             JNZ 0x1010:6a0b
1010:69fb  6626ff7404       PUSH dword ptr ES:[SI + 0x4]
1010:6a00  9a18881010       CALLF 0x1010:8818
1010:6a05  89460a           MOV word ptr [BP + 0xa],AX
1010:6a08  89560c           MOV word ptr [BP + 0xc],DX
LAB_1010_6a0b:
1010:6a0b  8d8662ff         LEA AX,[BP + 0xff62]
1010:6a0f  16               PUSH SS
1010:6a10  50               PUSH AX
1010:6a11  66ff760a         PUSH dword ptr [BP + 0xa]
1010:6a15  8e4608           MOV ES,word ptr [BP + 0x8]
1010:6a18  6626ff7404       PUSH dword ptr ES:[SI + 0x4]
1010:6a1d  9ae8871010       CALLF 0x1010:87e8
1010:6a22  89460a           MOV word ptr [BP + 0xa],AX
1010:6a25  89560c           MOV word ptr [BP + 0xc],DX
1010:6a28  52               PUSH DX
1010:6a29  50               PUSH AX
1010:6a2a  8d46e6           LEA AX,[BP + -0x1a]
1010:6a2d  16               PUSH SS
1010:6a2e  50               PUSH AX
1010:6a2f  ff7608           PUSH word ptr [BP + 0x8]
1010:6a32  56               PUSH SI
1010:6a33  9ae6321010       CALLF 0x1010:32e6
1010:6a38  8846ff           MOV byte ptr [BP + -0x1],AL
1010:6a3b  3c02             CMP AL,0x2
1010:6a3d  0f851101         JNZ 0x1010:6b52
1010:6a41  8e4608           MOV ES,word ptr [BP + 0x8]
1010:6a44  26c6845c0203     MOV byte ptr ES:[SI + 0x25c],0x3
1010:6a4a  8d8662ff         LEA AX,[BP + 0xff62]
1010:6a4e  16               PUSH SS
1010:6a4f  50               PUSH AX
1010:6a50  6626ffb4ba03     PUSH dword ptr ES:[SI + 0x3ba]
1010:6a56  9ae0851010       CALLF 0x1010:85e0
1010:6a5b  0ac0             OR AL,AL
1010:6a5d  750b             JNZ 0x1010:6a6a
1010:6a5f  8e4608           MOV ES,word ptr [BP + 0x8]
1010:6a62  26c6845e0201     MOV byte ptr ES:[SI + 0x25e],0x1
1010:6a68  eb09             JMP 0x1010:6a73
LAB_1010_6a6a:
1010:6a6a  8e4608           MOV ES,word ptr [BP + 0x8]
1010:6a6d  26c6845e0202     MOV byte ptr ES:[SI + 0x25e],0x2
LAB_1010_6a73:
1010:6a73  8d8662ff         LEA AX,[BP + 0xff62]
1010:6a77  16               PUSH SS
1010:6a78  50               PUSH AX
1010:6a79  8e4608           MOV ES,word ptr [BP + 0x8]
1010:6a7c  268a845d02       MOV AL,byte ptr ES:[SI + 0x25d]
1010:6a81  2ae4             SUB AH,AH
1010:6a83  50               PUSH AX
1010:6a84  26c45c08         LES BX,ES:[SI + 0x8]
1010:6a88  6626ff7718       PUSH dword ptr ES:[BX + 0x18]
1010:6a8d  9a5ca11010       CALLF 0x1010:a15c
1010:6a92  8846ff           MOV byte ptr [BP + -0x1],AL
1010:6a95  0ac0             OR AL,AL
1010:6a97  0f84b700         JZ 0x1010:6b52
1010:6a9b  3c02             CMP AL,0x2
1010:6a9d  0f849900         JZ 0x1010:6b3a
1010:6aa1  3c04             CMP AL,0x4
1010:6aa3  0f849300         JZ 0x1010:6b3a
LAB_1010_6aa7:
1010:6aa7  8d8662ff         LEA AX,[BP + 0xff62]
1010:6aab  16               PUSH SS
1010:6aac  50               PUSH AX
1010:6aad  681010           PUSH 0x1010
1010:6ab0  685c72           PUSH 0x725c
1010:6ab3  8d8662fe         LEA AX,[BP + 0xfe62]
1010:6ab7  16               PUSH SS
1010:6ab8  50               PUSH AX
1010:6ab9  9ac6070010       CALLF 0x1000:07c6
1010:6abe  83c40c           ADD SP,0xc
1010:6ac1  8e4608           MOV ES,word ptr [BP + 0x8]
1010:6ac4  26c6845c0200     MOV byte ptr ES:[SI + 0x25c],0x0
1010:6aca  26c45c08         LES BX,ES:[SI + 0x8]
1010:6ace  6626ff7718       PUSH dword ptr ES:[BX + 0x18]
1010:6ad3  9aa6971010       CALLF 0x1010:97a6
1010:6ad8  8e4608           MOV ES,word ptr [BP + 0x8]
1010:6adb  6626837c0e00     CMP dword ptr ES:[SI + 0xe],0x0
1010:6ae1  7431             JZ 0x1010:6b14
1010:6ae3  26ff740c         PUSH word ptr ES:[SI + 0xc]
1010:6ae7  9a2800f012       CALLF 0x12f0:0028
1010:6aec  8e4608           MOV ES,word ptr [BP + 0x8]
1010:6aef  26ff740c         PUSH word ptr ES:[SI + 0xc]
1010:6af3  9a2000f012       CALLF 0x12f0:0020
1010:6af8  8e4608           MOV ES,word ptr [BP + 0x8]
1010:6afb  26c7440c0000     MOV word ptr ES:[SI + 0xc],0x0
1010:6b01  662bc0           SUB EAX,EAX
1010:6b04  662689440e       MOV dword ptr ES:[SI + 0xe],EAX
1010:6b09  6626894412       MOV dword ptr ES:[SI + 0x12],EAX
1010:6b0e  26c6845c0202     MOV byte ptr ES:[SI + 0x25c],0x2
LAB_1010_6b14:
1010:6b14  8d8662fe         LEA AX,[BP + 0xfe62]
1010:6b18  8cd1             MOV CX,SS
1010:6b1a  0bc8             OR CX,AX
1010:6b1c  7425             JZ 0x1010:6b43
1010:6b1e  16               PUSH SS
LAB_1010_6b1f:
1010:6b1f  50               PUSH AX
1010:6b20  8e4608           MOV ES,word ptr [BP + 0x8]
1010:6b23  26c45c08         LES BX,ES:[SI + 0x8]
1010:6b27  6626ff7714       PUSH dword ptr ES:[BX + 0x14]
1010:6b2c  26c45f14         LES BX,ES:[BX + 0x14]
1010:6b30  26c41f           LES BX,ES:[BX]
1010:6b33  26ff9fec00       CALLF [BX + 0xec]
1010:6b38  eb09             JMP 0x1010:6b43
LAB_1010_6b3a:
1010:6b3a  8e4608           MOV ES,word ptr [BP + 0x8]
1010:6b3d  26c6845c0200     MOV byte ptr ES:[SI + 0x25c],0x0
LAB_1010_6b43:
1010:6b43  8e4608           MOV ES,word ptr [BP + 0x8]
1010:6b46  268a845c02       MOV AL,byte ptr ES:[SI + 0x25c]
1010:6b4b  5e               POP SI
1010:6b4c  5f               POP DI
1010:6b4d  c9               LEAVE
1010:6b4e  ca0800           RETF 0x8
LAB_1010_6b52:
1010:6b52  807eff03         CMP byte ptr [BP + -0x1],0x3
1010:6b56  0f85b400         JNZ 0x1010:6c0e
1010:6b5a  8e4608           MOV ES,word ptr [BP + 0x8]
1010:6b5d  26c6845c0207     MOV byte ptr ES:[SI + 0x25c],0x7
1010:6b63  8dbe62ff         LEA DI,[BP + 0xff62]
1010:6b67  8cd0             MOV AX,SS
1010:6b69  8ec0             MOV ES,AX
1010:6b6b  b9ffff           MOV CX,0xffff
1010:6b6e  33c0             XOR AX,AX
1010:6b70  f2ae             SCASB.REPNE ES:DI
1010:6b72  f7d1             NOT CX
1010:6b74  49               DEC CX
1010:6b75  83f90d           CMP CX,0xd
1010:6b78  732e             JNC 0x1010:6ba8
1010:6b7a  6a0e             PUSH 0xe
1010:6b7c  8d8662ff         LEA AX,[BP + 0xff62]
1010:6b80  16               PUSH SS
1010:6b81  50               PUSH AX
1010:6b82  8bc6             MOV AX,SI
1010:6b84  8b5608           MOV DX,word ptr [BP + 0x8]
1010:6b87  054e02           ADD AX,0x24e
1010:6b8a  52               PUSH DX
1010:6b8b  50               PUSH AX
1010:6b8c  9ad4120010       CALLF 0x1000:12d4
1010:6b91  83c40a           ADD SP,0xa
1010:6b94  66ff76f4         PUSH dword ptr [BP + -0xc]
1010:6b98  ff7608           PUSH word ptr [BP + 0x8]
1010:6b9b  56               PUSH SI
1010:6b9c  9af4641010       CALLF 0x1010:64f4
1010:6ba1  0bc0             OR AX,AX
1010:6ba3  7569             JNZ 0x1010:6c0e
1010:6ba5  e9fffe           JMP 0x1010:6aa7
LAB_1010_6ba8:
1010:6ba8  8e4608           MOV ES,word ptr [BP + 0x8]
1010:6bab  26c6845c0200     MOV byte ptr ES:[SI + 0x25c],0x0
1010:6bb1  26c45c08         LES BX,ES:[SI + 0x8]
1010:6bb5  6626ff7718       PUSH dword ptr ES:[BX + 0x18]
1010:6bba  9aa6971010       CALLF 0x1010:97a6
1010:6bbf  8e4608           MOV ES,word ptr [BP + 0x8]
1010:6bc2  6626837c0e00     CMP dword ptr ES:[SI + 0xe],0x0
1010:6bc8  7431             JZ 0x1010:6bfb
1010:6bca  26ff740c         PUSH word ptr ES:[SI + 0xc]
1010:6bce  9a2800f012       CALLF 0x12f0:0028
1010:6bd3  8e4608           MOV ES,word ptr [BP + 0x8]
1010:6bd6  26ff740c         PUSH word ptr ES:[SI + 0xc]
1010:6bda  9a2000f012       CALLF 0x12f0:0020
1010:6bdf  8e4608           MOV ES,word ptr [BP + 0x8]
1010:6be2  26c7440c0000     MOV word ptr ES:[SI + 0xc],0x0
1010:6be8  662bc0           SUB EAX,EAX
1010:6beb  662689440e       MOV dword ptr ES:[SI + 0xe],EAX
1010:6bf0  6626894412       MOV dword ptr ES:[SI + 0x12],EAX
1010:6bf5  26c6845c0202     MOV byte ptr ES:[SI + 0x25c],0x2
LAB_1010_6bfb:
1010:6bfb  b88c72           MOV AX,0x728c
1010:6bfe  b91010           MOV CX,0x1010
1010:6c01  0bc8             OR CX,AX
1010:6c03  0f843cff         JZ 0x1010:6b43
1010:6c07  681010           PUSH 0x1010
1010:6c0a  e912ff           JMP 0x1010:6b1f
LAB_1010_6c0e:
1010:6c0e  807eff01         CMP byte ptr [BP + -0x1],0x1
1010:6c12  1ac0             SBB AL,AL
1010:6c14  fec0             INC AL
1010:6c16  5e               POP SI
1010:6c17  5f               POP DI
1010:6c18  c9               LEAVE
1010:6c19  ca0800           RETF 0x8
LAB_1010_6c1c:
1010:6c1c  32c0             XOR AL,AL
1010:6c1e  5e               POP SI
1010:6c1f  5f               POP DI
1010:6c20  c9               LEAVE
1010:6c21  ca0800           RETF 0x8

; ==== Asset72c2_DeletingDtor ====
1010:6c24  55               PUSH BP
1010:6c25  8bec             MOV BP,SP
1010:6c27  56               PUSH SI
1010:6c28  c47606           LES SI,[BP + 0x6]
1010:6c2b  26c704c272       MOV word ptr ES:[SI],0x72c2
1010:6c30  26c744021010     MOV word ptr ES:[SI + 0x2],0x1010
1010:6c36  26c704122d       MOV word ptr ES:[SI],0x2d12
1010:6c3b  26c744021010     MOV word ptr ES:[SI + 0x2],0x1010
1010:6c41  f6460a01         TEST byte ptr [BP + 0xa],0x1
1010:6c45  740c             JZ 0x1010:6c53
1010:6c47  ff7608           PUSH word ptr [BP + 0x8]
1010:6c4a  56               PUSH SI
1010:6c4b  9aa4830010       CALLF 0x1000:83a4
1010:6c50  83c404           ADD SP,0x4
LAB_1010_6c53:
1010:6c53  8bc6             MOV AX,SI
1010:6c55  8b5608           MOV DX,word ptr [BP + 0x8]
1010:6c58  5e               POP SI
1010:6c59  c9               LEAVE
1010:6c5a  ca0600           RETF 0x6

; ==== FUN_1010_6c5e ====
1010:6c5e  55               PUSH BP
1010:6c5f  8bec             MOV BP,SP
1010:6c61  56               PUSH SI
1010:6c62  c47606           LES SI,[BP + 0x6]
1010:6c65  26c704c672       MOV word ptr ES:[SI],0x72c6
1010:6c6a  26c744021010     MOV word ptr ES:[SI + 0x2],0x1010
1010:6c70  26837c1200       CMP word ptr ES:[SI + 0x12],0x0
1010:6c75  0f84c900         JZ 0x1010:6d42
1010:6c79  26807c2002       CMP byte ptr ES:[SI + 0x20],0x2
1010:6c7e  0f85a200         JNZ 0x1010:6d24
1010:6c82  6a2e             PUSH 0x2e
1010:6c84  8bc6             MOV AX,SI
1010:6c86  8b5608           MOV DX,word ptr [BP + 0x8]
1010:6c89  050400           ADD AX,0x4
1010:6c8c  52               PUSH DX
1010:6c8d  50               PUSH AX
1010:6c8e  9afe120010       CALLF 0x1000:12fe
1010:6c93  83c406           ADD SP,0x6
1010:6c96  8e4608           MOV ES,word ptr [BP + 0x8]
1010:6c99  26894424         MOV word ptr ES:[SI + 0x24],AX
1010:6c9d  26895426         MOV word ptr ES:[SI + 0x26],DX
1010:6ca1  6a02             PUSH 0x2
1010:6ca3  681010           PUSH 0x1010
1010:6ca6  68986d           PUSH 0x6d98
1010:6ca9  52               PUSH DX
1010:6caa  26ff7424         PUSH word ptr ES:[SI + 0x24]
1010:6cae  9a32130010       CALLF 0x1000:1332
1010:6cb3  83c40a           ADD SP,0xa
1010:6cb6  0bc0             OR AX,AX
1010:6cb8  745e             JZ 0x1010:6d18
1010:6cba  6a02             PUSH 0x2
1010:6cbc  681010           PUSH 0x1010
1010:6cbf  689c6d           PUSH 0x6d9c
1010:6cc2  8e4608           MOV ES,word ptr [BP + 0x8]
1010:6cc5  6626ff7424       PUSH dword ptr ES:[SI + 0x24]
1010:6cca  9a32130010       CALLF 0x1000:1332
1010:6ccf  83c40a           ADD SP,0xa
1010:6cd2  0bc0             OR AX,AX
1010:6cd4  7442             JZ 0x1010:6d18
1010:6cd6  6a02             PUSH 0x2
1010:6cd8  681010           PUSH 0x1010
1010:6cdb  68a06d           PUSH 0x6da0
1010:6cde  8e4608           MOV ES,word ptr [BP + 0x8]
1010:6ce1  6626ff7424       PUSH dword ptr ES:[SI + 0x24]
1010:6ce6  9a32130010       CALLF 0x1000:1332
1010:6ceb  83c40a           ADD SP,0xa
1010:6cee  0bc0             OR AX,AX
1010:6cf0  7426             JZ 0x1010:6d18
1010:6cf2  6a02             PUSH 0x2
1010:6cf4  681010           PUSH 0x1010
1010:6cf7  68a46d           PUSH 0x6da4
1010:6cfa  8e4608           MOV ES,word ptr [BP + 0x8]
1010:6cfd  6626ff7424       PUSH dword ptr ES:[SI + 0x24]
1010:6d02  9a32130010       CALLF 0x1000:1332
1010:6d07  83c40a           ADD SP,0xa
1010:6d0a  0bc0             OR AX,AX
1010:6d0c  740a             JZ 0x1010:6d18
1010:6d0e  8e4608           MOV ES,word ptr [BP + 0x8]
1010:6d11  26807c2100       CMP byte ptr ES:[SI + 0x21],0x0
1010:6d16  740c             JZ 0x1010:6d24
LAB_1010_6d18:
1010:6d18  8e4608           MOV ES,word ptr [BP + 0x8]
1010:6d1b  26ff7412         PUSH word ptr ES:[SI + 0x12]
1010:6d1f  9a2800f012       CALLF 0x12f0:0028
LAB_1010_6d24:
1010:6d24  8e4608           MOV ES,word ptr [BP + 0x8]
1010:6d27  26ff7412         PUSH word ptr ES:[SI + 0x12]
1010:6d2b  9a2000f012       CALLF 0x12f0:0020
1010:6d30  8e4608           MOV ES,word ptr [BP + 0x8]
1010:6d33  26c744120000     MOV word ptr ES:[SI + 0x12],0x0
1010:6d39  6626c7441400000000 MOV dword ptr ES:[SI + 0x14],0x0
LAB_1010_6d42:
1010:6d42  8e4608           MOV ES,word ptr [BP + 0x8]
1010:6d45  26c704122d       MOV word ptr ES:[SI],0x2d12
1010:6d4a  26c744021010     MOV word ptr ES:[SI + 0x2],0x1010
1010:6d50  f6460a01         TEST byte ptr [BP + 0xa],0x1
1010:6d54  740c             JZ 0x1010:6d62
1010:6d56  ff7608           PUSH word ptr [BP + 0x8]
1010:6d59  56               PUSH SI
1010:6d5a  9aa4830010       CALLF 0x1000:83a4
1010:6d5f  83c404           ADD SP,0x4
LAB_1010_6d62:
1010:6d62  8bc6             MOV AX,SI
1010:6d64  8b5608           MOV DX,word ptr [BP + 0x8]
1010:6d67  5e               POP SI
1010:6d68  c9               LEAVE
1010:6d69  ca0600           RETF 0x6

; ==== TakePlayer_DeletingDtor ====
1010:6d6c  55               PUSH BP
1010:6d6d  8bec             MOV BP,SP
1010:6d6f  56               PUSH SI
1010:6d70  8b7606           MOV SI,word ptr [BP + 0x6]
1010:6d73  ff7608           PUSH word ptr [BP + 0x8]
1010:6d76  56               PUSH SI
1010:6d77  9ae82f1010       CALLF 0x1010:2fe8
1010:6d7c  f6460a01         TEST byte ptr [BP + 0xa],0x1
1010:6d80  740c             JZ 0x1010:6d8e
1010:6d82  ff7608           PUSH word ptr [BP + 0x8]
1010:6d85  56               PUSH SI
1010:6d86  9aa4830010       CALLF 0x1000:83a4
1010:6d8b  83c404           ADD SP,0x4
LAB_1010_6d8e:
1010:6d8e  8bc6             MOV AX,SI
1010:6d90  8b5608           MOV DX,word ptr [BP + 0x8]
1010:6d93  5e               POP SI
1010:6d94  c9               LEAVE
1010:6d95  ca0600           RETF 0x6

; ==== list_ctor ====
1010:72ca  55               PUSH BP
1010:72cb  8bec             MOV BP,SP
1010:72cd  c45e06           LES BX,[BP + 0x6]
1010:72d0  662bc0           SUB EAX,EAX
1010:72d3  66268907         MOV dword ptr ES:[BX],EAX
1010:72d7  6626894704       MOV dword ptr ES:[BX + 0x4],EAX
1010:72dc  8bc3             MOV AX,BX
1010:72de  8cc2             MOV DX,ES
1010:72e0  c9               LEAVE
1010:72e1  ca0400           RETF 0x4

; ==== list_RemoveAll ====
1010:72e4  55               PUSH BP
1010:72e5  8bec             MOV BP,SP
1010:72e7  56               PUSH SI
1010:72e8  8b7606           MOV SI,word ptr [BP + 0x6]
1010:72eb  8e4608           MOV ES,word ptr [BP + 0x8]
1010:72ee  6626833c00       CMP dword ptr ES:[SI],0x0
1010:72f3  7415             JZ 0x1010:730a
LAB_1010_72f5:
1010:72f5  6626ff34         PUSH dword ptr ES:[SI]
1010:72f9  06               PUSH ES
1010:72fa  56               PUSH SI
1010:72fb  9a92771010       CALLF 0x1010:7792
1010:7300  8e4608           MOV ES,word ptr [BP + 0x8]
1010:7303  6626833c00       CMP dword ptr ES:[SI],0x0
1010:7308  75eb             JNZ 0x1010:72f5
LAB_1010_730a:
1010:730a  662bc0           SUB EAX,EAX
1010:730d  66268904         MOV dword ptr ES:[SI],EAX
1010:7311  6626894404       MOV dword ptr ES:[SI + 0x4],EAX
1010:7316  5e               POP SI
1010:7317  c9               LEAVE
1010:7318  ca0400           RETF 0x4

; ==== list_RemoveHead ====
1010:731c  55               PUSH BP
1010:731d  8bec             MOV BP,SP
1010:731f  c45e06           LES BX,[BP + 0x6]
1010:7322  268b07           MOV AX,word ptr ES:[BX]
1010:7325  268b5702         MOV DX,word ptr ES:[BX + 0x2]
1010:7329  c9               LEAVE
1010:732a  ca0400           RETF 0x4

; ==== list_GetHead ====
1010:732e  55               PUSH BP
1010:732f  8bec             MOV BP,SP
1010:7331  c45e06           LES BX,[BP + 0x6]
1010:7334  268b4704         MOV AX,word ptr ES:[BX + 0x4]
1010:7338  268b5706         MOV DX,word ptr ES:[BX + 0x6]
1010:733c  c9               LEAVE
1010:733d  ca0400           RETF 0x4

; ==== list_Prev ====
1010:7340  c8040000         ENTER 0x4,0x0
1010:7344  56               PUSH SI
1010:7345  8b5e0a           MOV BX,word ptr [BP + 0xa]
1010:7348  8e460c           MOV ES,word ptr [BP + 0xc]
1010:734b  26c437           LES SI,ES:[BX]
1010:734e  66268b4404       MOV EAX,dword ptr ES:[SI + 0x4]
1010:7353  8e460c           MOV ES,word ptr [BP + 0xc]
1010:7356  66268907         MOV dword ptr ES:[BX],EAX
1010:735a  668946fc         MOV dword ptr [BP + -0x4],EAX
1010:735e  660bc0           OR EAX,EAX
1010:7361  740f             JZ 0x1010:7372
1010:7363  c476fc           LES SI,[BP + -0x4]
1010:7366  268b04           MOV AX,word ptr ES:[SI]
1010:7369  268b5402         MOV DX,word ptr ES:[SI + 0x2]
1010:736d  5e               POP SI
1010:736e  c9               LEAVE
1010:736f  ca0800           RETF 0x8
LAB_1010_7372:
1010:7372  33c0             XOR AX,AX
1010:7374  99               CWD
1010:7375  5e               POP SI
1010:7376  c9               LEAVE
1010:7377  ca0800           RETF 0x8

; ==== list_Next ====
1010:737a  c8040000         ENTER 0x4,0x0
1010:737e  56               PUSH SI
1010:737f  8b5e0a           MOV BX,word ptr [BP + 0xa]
1010:7382  8e460c           MOV ES,word ptr [BP + 0xc]
1010:7385  26c437           LES SI,ES:[BX]
1010:7388  66268b4408       MOV EAX,dword ptr ES:[SI + 0x8]
1010:738d  8e460c           MOV ES,word ptr [BP + 0xc]
1010:7390  66268907         MOV dword ptr ES:[BX],EAX
1010:7394  668946fc         MOV dword ptr [BP + -0x4],EAX
1010:7398  660bc0           OR EAX,EAX
1010:739b  740f             JZ 0x1010:73ac
1010:739d  c476fc           LES SI,[BP + -0x4]
1010:73a0  268b04           MOV AX,word ptr ES:[SI]
1010:73a3  268b5402         MOV DX,word ptr ES:[SI + 0x2]
1010:73a7  5e               POP SI
1010:73a8  c9               LEAVE
1010:73a9  ca0800           RETF 0x8
LAB_1010_73ac:
1010:73ac  33c0             XOR AX,AX
1010:73ae  99               CWD
1010:73af  5e               POP SI
1010:73b0  c9               LEAVE
1010:73b1  ca0800           RETF 0x8

; ==== list_InsertBefore ====
1010:73b4  c8080000         ENTER 0x8,0x0
1010:73b8  57               PUSH DI
1010:73b9  56               PUSH SI
1010:73ba  66837e0a00       CMP dword ptr [BP + 0xa],0x0
1010:73bf  7509             JNZ 0x1010:73ca
1010:73c1  33c0             XOR AX,AX
1010:73c3  99               CWD
1010:73c4  5e               POP SI
1010:73c5  5f               POP DI
1010:73c6  c9               LEAVE
1010:73c7  ca0c00           RETF 0xc
LAB_1010_73ca:
1010:73ca  8b7e0e           MOV DI,word ptr [BP + 0xe]
1010:73cd  8b4610           MOV AX,word ptr [BP + 0x10]
1010:73d0  0bc7             OR AX,DI
1010:73d2  0f84a000         JZ 0x1010:7476
1010:73d6  6a0c             PUSH 0xc
1010:73d8  9a76830010       CALLF 0x1000:8376
1010:73dd  83c402           ADD SP,0x2
1010:73e0  8bf0             MOV SI,AX
1010:73e2  8956fa           MOV word ptr [BP + -0x6],DX
1010:73e5  0bd0             OR DX,AX
1010:73e7  741b             JZ 0x1010:7404
1010:73e9  8e46fa           MOV ES,word ptr [BP + -0x6]
1010:73ec  662bc0           SUB EAX,EAX
1010:73ef  66268904         MOV dword ptr ES:[SI],EAX
1010:73f3  6626894404       MOV dword ptr ES:[SI + 0x4],EAX
1010:73f8  6626894408       MOV dword ptr ES:[SI + 0x8],EAX
1010:73fd  8bce             MOV CX,SI
1010:73ff  8c46fe           MOV word ptr [BP + -0x2],ES
1010:7402  eb08             JMP 0x1010:740c
LAB_1010_7404:
1010:7404  33c0             XOR AX,AX
1010:7406  99               CWD
1010:7407  8bc8             MOV CX,AX
1010:7409  8956fe           MOV word ptr [BP + -0x2],DX
LAB_1010_740c:
1010:740c  8b46fe           MOV AX,word ptr [BP + -0x2]
1010:740f  0bc1             OR AX,CX
1010:7411  7457             JZ 0x1010:746a
1010:7413  668b460a         MOV EAX,dword ptr [BP + 0xa]
1010:7417  8bd9             MOV BX,CX
1010:7419  8e46fe           MOV ES,word ptr [BP + -0x2]
1010:741c  66268907         MOV dword ptr ES:[BX],EAX
1010:7420  8b4610           MOV AX,word ptr [BP + 0x10]
1010:7423  26897f04         MOV word ptr ES:[BX + 0x4],DI
1010:7427  26894706         MOV word ptr ES:[BX + 0x6],AX
1010:742b  8ec0             MOV ES,AX
1010:742d  66268b4508       MOV EAX,dword ptr ES:[DI + 0x8]
1010:7432  8e46fe           MOV ES,word ptr [BP + -0x2]
1010:7435  6626894708       MOV dword ptr ES:[BX + 0x8],EAX
1010:743a  8e4610           MOV ES,word ptr [BP + 0x10]
1010:743d  6626837d0800     CMP dword ptr ES:[DI + 0x8],0x0
1010:7443  7409             JZ 0x1010:744e
1010:7445  8b46fe           MOV AX,word ptr [BP + -0x2]
1010:7448  26c45d08         LES BX,ES:[DI + 0x8]
1010:744c  eb06             JMP 0x1010:7454
LAB_1010_744e:
1010:744e  8b46fe           MOV AX,word ptr [BP + -0x2]
1010:7451  c45e06           LES BX,[BP + 0x6]
LAB_1010_7454:
1010:7454  26894f04         MOV word ptr ES:[BX + 0x4],CX
1010:7458  26894706         MOV word ptr ES:[BX + 0x6],AX
1010:745c  8b46fe           MOV AX,word ptr [BP + -0x2]
1010:745f  8e4610           MOV ES,word ptr [BP + 0x10]
1010:7462  26894d08         MOV word ptr ES:[DI + 0x8],CX
1010:7466  2689450a         MOV word ptr ES:[DI + 0xa],AX
LAB_1010_746a:
1010:746a  8bc1             MOV AX,CX
1010:746c  8b56fe           MOV DX,word ptr [BP + -0x2]
1010:746f  5e               POP SI
1010:7470  5f               POP DI
1010:7471  c9               LEAVE
1010:7472  ca0c00           RETF 0xc
LAB_1010_7476:
1010:7476  66ff760a         PUSH dword ptr [BP + 0xa]
1010:747a  66ff7606         PUSH dword ptr [BP + 0x6]
1010:747e  9a66751010       CALLF 0x1010:7566
1010:7483  5e               POP SI
1010:7484  5f               POP DI
1010:7485  c9               LEAVE
1010:7486  ca0c00           RETF 0xc

; ==== list_InsertAfter ====
1010:748a  c8080000         ENTER 0x8,0x0
1010:748e  57               PUSH DI
1010:748f  56               PUSH SI
1010:7490  66837e0a00       CMP dword ptr [BP + 0xa],0x0
1010:7495  7509             JNZ 0x1010:74a0
1010:7497  33c0             XOR AX,AX
1010:7499  99               CWD
1010:749a  5e               POP SI
1010:749b  5f               POP DI
1010:749c  c9               LEAVE
1010:749d  ca0c00           RETF 0xc
LAB_1010_74a0:
1010:74a0  8b7e0e           MOV DI,word ptr [BP + 0xe]
1010:74a3  8b4610           MOV AX,word ptr [BP + 0x10]
1010:74a6  0bc7             OR AX,DI
1010:74a8  0f84a600         JZ 0x1010:7552
1010:74ac  6a0c             PUSH 0xc
1010:74ae  9a76830010       CALLF 0x1000:8376
1010:74b3  83c402           ADD SP,0x2
1010:74b6  8bf0             MOV SI,AX
1010:74b8  8956fa           MOV word ptr [BP + -0x6],DX
1010:74bb  0bd0             OR DX,AX
1010:74bd  741b             JZ 0x1010:74da
1010:74bf  8e46fa           MOV ES,word ptr [BP + -0x6]
1010:74c2  662bc0           SUB EAX,EAX
1010:74c5  66268904         MOV dword ptr ES:[SI],EAX
1010:74c9  6626894404       MOV dword ptr ES:[SI + 0x4],EAX
1010:74ce  6626894408       MOV dword ptr ES:[SI + 0x8],EAX
1010:74d3  8bce             MOV CX,SI
1010:74d5  8c46fe           MOV word ptr [BP + -0x2],ES
1010:74d8  eb08             JMP 0x1010:74e2
LAB_1010_74da:
1010:74da  33c0             XOR AX,AX
1010:74dc  99               CWD
1010:74dd  8bc8             MOV CX,AX
1010:74df  8956fe           MOV word ptr [BP + -0x2],DX
LAB_1010_74e2:
1010:74e2  8b46fe           MOV AX,word ptr [BP + -0x2]
1010:74e5  0bc1             OR AX,CX
1010:74e7  745e             JZ 0x1010:7547
1010:74e9  668b460a         MOV EAX,dword ptr [BP + 0xa]
1010:74ed  8bd9             MOV BX,CX
1010:74ef  8e46fe           MOV ES,word ptr [BP + -0x2]
1010:74f2  66268907         MOV dword ptr ES:[BX],EAX
1010:74f6  8b4610           MOV AX,word ptr [BP + 0x10]
1010:74f9  26897f08         MOV word ptr ES:[BX + 0x8],DI
1010:74fd  2689470a         MOV word ptr ES:[BX + 0xa],AX
1010:7501  8ec0             MOV ES,AX
1010:7503  66268b4504       MOV EAX,dword ptr ES:[DI + 0x4]
1010:7508  8e46fe           MOV ES,word ptr [BP + -0x2]
1010:750b  6626894704       MOV dword ptr ES:[BX + 0x4],EAX
1010:7510  8e4610           MOV ES,word ptr [BP + 0x10]
1010:7513  6626837d0400     CMP dword ptr ES:[DI + 0x4],0x0
1010:7519  7411             JZ 0x1010:752c
1010:751b  8b46fe           MOV AX,word ptr [BP + -0x2]
1010:751e  26c45d04         LES BX,ES:[DI + 0x4]
1010:7522  26894f08         MOV word ptr ES:[BX + 0x8],CX
1010:7526  2689470a         MOV word ptr ES:[BX + 0xa],AX
1010:752a  eb0d             JMP 0x1010:7539
LAB_1010_752c:
1010:752c  8b46fe           MOV AX,word ptr [BP + -0x2]
1010:752f  c45e06           LES BX,[BP + 0x6]
1010:7532  26890f           MOV word ptr ES:[BX],CX
1010:7535  26894702         MOV word ptr ES:[BX + 0x2],AX
LAB_1010_7539:
1010:7539  8b46fe           MOV AX,word ptr [BP + -0x2]
1010:753c  8e4610           MOV ES,word ptr [BP + 0x10]
1010:753f  26894d04         MOV word ptr ES:[DI + 0x4],CX
1010:7543  26894506         MOV word ptr ES:[DI + 0x6],AX
LAB_1010_7547:
1010:7547  8bc1             MOV AX,CX
1010:7549  8b56fe           MOV DX,word ptr [BP + -0x2]
1010:754c  5e               POP SI
1010:754d  5f               POP DI
1010:754e  c9               LEAVE
1010:754f  ca0c00           RETF 0xc
LAB_1010_7552:
1010:7552  66ff760a         PUSH dword ptr [BP + 0xa]
1010:7556  66ff7606         PUSH dword ptr [BP + 0x6]
1010:755a  9a66751010       CALLF 0x1010:7566
1010:755f  5e               POP SI
1010:7560  5f               POP DI
1010:7561  c9               LEAVE
1010:7562  ca0c00           RETF 0xc

; ==== list_AddTail ====
1010:7566  c8080000         ENTER 0x8,0x0
1010:756a  57               PUSH DI
1010:756b  56               PUSH SI
1010:756c  8b7e06           MOV DI,word ptr [BP + 0x6]
1010:756f  8e4608           MOV ES,word ptr [BP + 0x8]
1010:7572  6626833d00       CMP dword ptr ES:[DI],0x0
1010:7577  747b             JZ 0x1010:75f4
1010:7579  6a0c             PUSH 0xc
1010:757b  9a76830010       CALLF 0x1000:8376
1010:7580  83c402           ADD SP,0x2
1010:7583  8bf0             MOV SI,AX
1010:7585  8956fa           MOV word ptr [BP + -0x6],DX
1010:7588  0bd0             OR DX,AX
1010:758a  741c             JZ 0x1010:75a8
1010:758c  8e46fa           MOV ES,word ptr [BP + -0x6]
1010:758f  662bc0           SUB EAX,EAX
1010:7592  66268904         MOV dword ptr ES:[SI],EAX
1010:7596  6626894404       MOV dword ptr ES:[SI + 0x4],EAX
1010:759b  6626894408       MOV dword ptr ES:[SI + 0x8],EAX
1010:75a0  8bce             MOV CX,SI
1010:75a2  8c46fe           MOV word ptr [BP + -0x2],ES
1010:75a5  eb09             JMP 0x1010:75b0
LAB_1010_75a8:
1010:75a8  33c0             XOR AX,AX
1010:75aa  99               CWD
1010:75ab  8bc8             MOV CX,AX
1010:75ad  8956fe           MOV word ptr [BP + -0x2],DX
LAB_1010_75b0:
1010:75b0  8b46fe           MOV AX,word ptr [BP + -0x2]
1010:75b3  0bc1             OR AX,CX
1010:75b5  0f84a700         JZ 0x1010:7660
1010:75b9  8bd9             MOV BX,CX
1010:75bb  8e46fe           MOV ES,word ptr [BP + -0x2]
1010:75be  6626c7470400000000 MOV dword ptr ES:[BX + 0x4],0x0
1010:75c7  668b460a         MOV EAX,dword ptr [BP + 0xa]
1010:75cb  66268907         MOV dword ptr ES:[BX],EAX
1010:75cf  8e4608           MOV ES,word ptr [BP + 0x8]
1010:75d2  66268b05         MOV EAX,dword ptr ES:[DI]
1010:75d6  8e46fe           MOV ES,word ptr [BP + -0x2]
1010:75d9  6626894708       MOV dword ptr ES:[BX + 0x8],EAX
1010:75de  8e4608           MOV ES,word ptr [BP + 0x8]
1010:75e1  26c41d           LES BX,ES:[DI]
1010:75e4  8b46fe           MOV AX,word ptr [BP + -0x2]
1010:75e7  26894f04         MOV word ptr ES:[BX + 0x4],CX
1010:75eb  26894706         MOV word ptr ES:[BX + 0x6],AX
1010:75ef  8e4608           MOV ES,word ptr [BP + 0x8]
1010:75f2  eb65             JMP 0x1010:7659
LAB_1010_75f4:
1010:75f4  6a0c             PUSH 0xc
1010:75f6  9a76830010       CALLF 0x1000:8376
1010:75fb  83c402           ADD SP,0x2
1010:75fe  8bf0             MOV SI,AX
1010:7600  8956fa           MOV word ptr [BP + -0x6],DX
1010:7603  0bd0             OR DX,AX
1010:7605  741b             JZ 0x1010:7622
1010:7607  8e46fa           MOV ES,word ptr [BP + -0x6]
1010:760a  662bc0           SUB EAX,EAX
1010:760d  66268904         MOV dword ptr ES:[SI],EAX
1010:7611  6626894404       MOV dword ptr ES:[SI + 0x4],EAX
1010:7616  6626894408       MOV dword ptr ES:[SI + 0x8],EAX
1010:761b  8bce             MOV CX,SI
1010:761d  8c46fe           MOV word ptr [BP + -0x2],ES
1010:7620  eb08             JMP 0x1010:762a
LAB_1010_7622:
1010:7622  33c0             XOR AX,AX
1010:7624  99               CWD
1010:7625  8bc8             MOV CX,AX
1010:7627  8956fe           MOV word ptr [BP + -0x2],DX
LAB_1010_762a:
1010:762a  8b46fe           MOV AX,word ptr [BP + -0x2]
1010:762d  0bc1             OR AX,CX
1010:762f  742f             JZ 0x1010:7660
1010:7631  8bd9             MOV BX,CX
1010:7633  8e46fe           MOV ES,word ptr [BP + -0x2]
1010:7636  662bc0           SUB EAX,EAX
1010:7639  6626894704       MOV dword ptr ES:[BX + 0x4],EAX
1010:763e  6626894708       MOV dword ptr ES:[BX + 0x8],EAX
1010:7643  668b460a         MOV EAX,dword ptr [BP + 0xa]
1010:7647  66268907         MOV dword ptr ES:[BX],EAX
1010:764b  8e4608           MOV ES,word ptr [BP + 0x8]
1010:764e  8b46fe           MOV AX,word ptr [BP + -0x2]
1010:7651  26894d04         MOV word ptr ES:[DI + 0x4],CX
1010:7655  26894506         MOV word ptr ES:[DI + 0x6],AX
LAB_1010_7659:
1010:7659  26890d           MOV word ptr ES:[DI],CX
1010:765c  26894502         MOV word ptr ES:[DI + 0x2],AX
LAB_1010_7660:
1010:7660  8bc1             MOV AX,CX
1010:7662  8b56fe           MOV DX,word ptr [BP + -0x2]
1010:7665  5e               POP SI
1010:7666  5f               POP DI
1010:7667  c9               LEAVE
1010:7668  ca0800           RETF 0x8

; ==== list_Find ====
1010:766c  c80c0000         ENTER 0xc,0x0
1010:7670  57               PUSH DI
1010:7671  56               PUSH SI
1010:7672  c45e06           LES BX,[BP + 0x6]
1010:7675  268b7f04         MOV DI,word ptr ES:[BX + 0x4]
1010:7679  268b5706         MOV DX,word ptr ES:[BX + 0x6]
1010:767d  8956f6           MOV word ptr [BP + -0xa],DX
1010:7680  66837e0a00       CMP dword ptr [BP + 0xa],0x0
1010:7685  750b             JNZ 0x1010:7692
1010:7687  66c746fc00000000 MOV dword ptr [BP + -0x4],0x0
1010:768f  e9b900           JMP 0x1010:774b
LAB_1010_7692:
1010:7692  8bc2             MOV AX,DX
1010:7694  0bc7             OR AX,DI
1010:7696  0f84a000         JZ 0x1010:773a
1010:769a  6a0c             PUSH 0xc
1010:769c  9a76830010       CALLF 0x1000:8376
1010:76a1  83c402           ADD SP,0x2
1010:76a4  8bf0             MOV SI,AX
1010:76a6  8956fe           MOV word ptr [BP + -0x2],DX
1010:76a9  0bd0             OR DX,AX
1010:76ab  741b             JZ 0x1010:76c8
1010:76ad  8e46fe           MOV ES,word ptr [BP + -0x2]
1010:76b0  662bc0           SUB EAX,EAX
1010:76b3  66268904         MOV dword ptr ES:[SI],EAX
1010:76b7  6626894404       MOV dword ptr ES:[SI + 0x4],EAX
1010:76bc  6626894408       MOV dword ptr ES:[SI + 0x8],EAX
1010:76c1  8bce             MOV CX,SI
1010:76c3  8c46fa           MOV word ptr [BP + -0x6],ES
1010:76c6  eb08             JMP 0x1010:76d0
LAB_1010_76c8:
1010:76c8  33c0             XOR AX,AX
1010:76ca  99               CWD
1010:76cb  8bc8             MOV CX,AX
1010:76cd  8956fa           MOV word ptr [BP + -0x6],DX
LAB_1010_76d0:
1010:76d0  8b46fa           MOV AX,word ptr [BP + -0x6]
1010:76d3  0bc1             OR AX,CX
1010:76d5  7457             JZ 0x1010:772e
1010:76d7  668b460a         MOV EAX,dword ptr [BP + 0xa]
1010:76db  8bd9             MOV BX,CX
1010:76dd  8e46fa           MOV ES,word ptr [BP + -0x6]
1010:76e0  66268907         MOV dword ptr ES:[BX],EAX
1010:76e4  8b46f6           MOV AX,word ptr [BP + -0xa]
1010:76e7  26897f04         MOV word ptr ES:[BX + 0x4],DI
1010:76eb  26894706         MOV word ptr ES:[BX + 0x6],AX
1010:76ef  8ec0             MOV ES,AX
1010:76f1  66268b4508       MOV EAX,dword ptr ES:[DI + 0x8]
1010:76f6  8e46fa           MOV ES,word ptr [BP + -0x6]
1010:76f9  6626894708       MOV dword ptr ES:[BX + 0x8],EAX
1010:76fe  8e46f6           MOV ES,word ptr [BP + -0xa]
1010:7701  6626837d0800     CMP dword ptr ES:[DI + 0x8],0x0
1010:7707  7409             JZ 0x1010:7712
1010:7709  8b46fa           MOV AX,word ptr [BP + -0x6]
1010:770c  26c45d08         LES BX,ES:[DI + 0x8]
1010:7710  eb06             JMP 0x1010:7718
LAB_1010_7712:
1010:7712  8b46fa           MOV AX,word ptr [BP + -0x6]
1010:7715  c45e06           LES BX,[BP + 0x6]
LAB_1010_7718:
1010:7718  26894f04         MOV word ptr ES:[BX + 0x4],CX
1010:771c  26894706         MOV word ptr ES:[BX + 0x6],AX
1010:7720  8b46fa           MOV AX,word ptr [BP + -0x6]
1010:7723  8e46f6           MOV ES,word ptr [BP + -0xa]
1010:7726  26894d08         MOV word ptr ES:[DI + 0x8],CX
1010:772a  2689450a         MOV word ptr ES:[DI + 0xa],AX
LAB_1010_772e:
1010:772e  8b46fa           MOV AX,word ptr [BP + -0x6]
1010:7731  894efc           MOV word ptr [BP + -0x4],CX
1010:7734  8946fe           MOV word ptr [BP + -0x2],AX
1010:7737  eb12             JMP 0x1010:774b
LAB_1010_773a:
1010:773a  66ff760a         PUSH dword ptr [BP + 0xa]
1010:773e  06               PUSH ES
1010:773f  53               PUSH BX
1010:7740  9a66751010       CALLF 0x1010:7566
1010:7745  8946fc           MOV word ptr [BP + -0x4],AX
1010:7748  8956fe           MOV word ptr [BP + -0x2],DX
LAB_1010_774b:
1010:774b  8b46fc           MOV AX,word ptr [BP + -0x4]
1010:774e  8b56fe           MOV DX,word ptr [BP + -0x2]
1010:7751  5e               POP SI
1010:7752  5f               POP DI
1010:7753  c9               LEAVE
1010:7754  ca0800           RETF 0x8

; ==== list_GetData ====
1010:7758  55               PUSH BP
1010:7759  8bec             MOV BP,SP
1010:775b  c45e0a           LES BX,[BP + 0xa]
1010:775e  8cc0             MOV AX,ES
1010:7760  0bc3             OR AX,BX
1010:7762  740c             JZ 0x1010:7770
1010:7764  268b07           MOV AX,word ptr ES:[BX]
1010:7767  268b5702         MOV DX,word ptr ES:[BX + 0x2]
1010:776b  c9               LEAVE
1010:776c  ca0800           RETF 0x8
LAB_1010_7770:
1010:7770  33c0             XOR AX,AX
1010:7772  99               CWD
1010:7773  c9               LEAVE
1010:7774  ca0800           RETF 0x8

; ==== list_DeleteHead ====
1010:7778  55               PUSH BP
1010:7779  8bec             MOV BP,SP
1010:777b  56               PUSH SI
1010:777c  8b7606           MOV SI,word ptr [BP + 0x6]
1010:777f  8e4608           MOV ES,word ptr [BP + 0x8]
1010:7782  6626ff34         PUSH dword ptr ES:[SI]
1010:7786  06               PUSH ES
1010:7787  56               PUSH SI
1010:7788  9a92771010       CALLF 0x1010:7792
1010:778d  5e               POP SI
1010:778e  c9               LEAVE
1010:778f  ca0400           RETF 0x4

; ==== list_RemoveNode ====
1010:7792  c8040000         ENTER 0x4,0x0
1010:7796  57               PUSH DI
1010:7797  56               PUSH SI
1010:7798  c4760a           LES SI,[BP + 0xa]
1010:779b  8cc0             MOV AX,ES
1010:779d  0bc6             OR AX,SI
1010:779f  0f84cb00         JZ 0x1010:786e
1010:77a3  6626833c00       CMP dword ptr ES:[SI],0x0
1010:77a8  742a             JZ 0x1010:77d4
1010:77aa  268b04           MOV AX,word ptr ES:[SI]
1010:77ad  268b5402         MOV DX,word ptr ES:[SI + 0x2]
1010:77b1  8bf8             MOV DI,AX
1010:77b3  8956fe           MOV word ptr [BP + -0x2],DX
1010:77b6  0bd0             OR DX,AX
1010:77b8  740f             JZ 0x1010:77c9
1010:77ba  6a01             PUSH 0x1
1010:77bc  8b46fe           MOV AX,word ptr [BP + -0x2]
1010:77bf  50               PUSH AX
1010:77c0  57               PUSH DI
1010:77c1  8ec0             MOV ES,AX
1010:77c3  26c41d           LES BX,ES:[DI]
1010:77c6  26ff1f           CALLF [BX]
LAB_1010_77c9:
1010:77c9  8e460c           MOV ES,word ptr [BP + 0xc]
1010:77cc  6626c70400000000 MOV dword ptr ES:[SI],0x0
LAB_1010_77d4:
1010:77d4  8e460c           MOV ES,word ptr [BP + 0xc]
1010:77d7  6626837c0400     CMP dword ptr ES:[SI + 0x4],0x0
1010:77dd  7535             JNZ 0x1010:7814
1010:77df  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:77e2  66268b4408       MOV EAX,dword ptr ES:[SI + 0x8]
1010:77e7  8e4608           MOV ES,word ptr [BP + 0x8]
1010:77ea  66268907         MOV dword ptr ES:[BX],EAX
1010:77ee  660bc0           OR EAX,EAX
1010:77f1  750f             JNZ 0x1010:7802
1010:77f3  8e4608           MOV ES,word ptr [BP + 0x8]
1010:77f6  6626c7470400000000 MOV dword ptr ES:[BX + 0x4],0x0
1010:77ff  eb5a             JMP 0x1010:785b
LAB_1010_7802:
1010:7802  8e4608           MOV ES,word ptr [BP + 0x8]
1010:7805  26c43f           LES DI,ES:[BX]
1010:7808  6626c7450400000000 MOV dword ptr ES:[DI + 0x4],0x0
1010:7811  eb48             JMP 0x1010:785b
LAB_1010_7814:
1010:7814  6626837c0800     CMP dword ptr ES:[SI + 0x8],0x0
1010:781a  7520             JNZ 0x1010:783c
1010:781c  66268b4404       MOV EAX,dword ptr ES:[SI + 0x4]
1010:7821  c45e06           LES BX,[BP + 0x6]
1010:7824  6626894704       MOV dword ptr ES:[BX + 0x4],EAX
1010:7829  8e460c           MOV ES,word ptr [BP + 0xc]
1010:782c  26c45c04         LES BX,ES:[SI + 0x4]
1010:7830  6626c7470800000000 MOV dword ptr ES:[BX + 0x8],0x0
1010:7839  eb20             JMP 0x1010:785b
LAB_1010_783c:
1010:783c  66268b4404       MOV EAX,dword ptr ES:[SI + 0x4]
1010:7841  26c45c08         LES BX,ES:[SI + 0x8]
1010:7845  6626894704       MOV dword ptr ES:[BX + 0x4],EAX
1010:784a  8e460c           MOV ES,word ptr [BP + 0xc]
1010:784d  66268b4408       MOV EAX,dword ptr ES:[SI + 0x8]
1010:7852  26c45c04         LES BX,ES:[SI + 0x4]
1010:7856  6626894708       MOV dword ptr ES:[BX + 0x8],EAX
LAB_1010_785b:
1010:785b  8b460c           MOV AX,word ptr [BP + 0xc]
1010:785e  8bd0             MOV DX,AX
1010:7860  0bd6             OR DX,SI
1010:7862  740a             JZ 0x1010:786e
1010:7864  50               PUSH AX
1010:7865  56               PUSH SI
1010:7866  9aa4830010       CALLF 0x1000:83a4
1010:786b  83c404           ADD SP,0x4
LAB_1010_786e:
1010:786e  5e               POP SI
1010:786f  5f               POP DI
1010:7870  c9               LEAVE
1010:7871  ca0800           RETF 0x8

; ==== cue_ctor ====
1010:7874  c8040000         ENTER 0x4,0x0
1010:7878  57               PUSH DI
1010:7879  56               PUSH SI
1010:787a  8e5e08           MOV DS,word ptr [BP + 0x8]
1010:787d  8b4616           MOV AX,word ptr [BP + 0x16]
1010:7880  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:7883  8b5618           MOV DX,word ptr [BP + 0x18]
1010:7886  8907             MOV word ptr [BX],AX
1010:7888  895702           MOV word ptr [BX + 0x2],DX
1010:788b  895efc           MOV word ptr [BP + -0x4],BX
1010:788e  8c5efe           MOV word ptr [BP + -0x2],DS
1010:7891  83c308           ADD BX,0x8
1010:7894  8cda             MOV DX,DS
1010:7896  1e               PUSH DS
1010:7897  8bf3             MOV SI,BX
1010:7899  c47e12           LES DI,[BP + 0x12]
1010:789c  b9ffff           MOV CX,0xffff
1010:789f  33c0             XOR AX,AX
1010:78a1  f2ae             SCASB.REPNE ES:DI
1010:78a3  f7d1             NOT CX
1010:78a5  2bf9             SUB DI,CX
1010:78a7  87fe             XCHG SI,DI
1010:78a9  1e               PUSH DS
1010:78aa  06               PUSH ES
1010:78ab  1f               POP DS
1010:78ac  07               POP ES
1010:78ad  d1e9             SHR CX,0x1
1010:78af  f3a5             MOVSW.REP ES:DI,SI
1010:78b1  13c9             ADC CX,CX
1010:78b3  f3a4             MOVSB.REP ES:DI,SI
1010:78b5  1f               POP DS
1010:78b6  8b5efc           MOV BX,word ptr [BP + -0x4]
1010:78b9  81c38c00         ADD BX,0x8c
1010:78bd  1e               PUSH DS
1010:78be  8bf3             MOV SI,BX
1010:78c0  8eda             MOV DS,DX
1010:78c2  c47e0e           LES DI,[BP + 0xe]
1010:78c5  b9ffff           MOV CX,0xffff
1010:78c8  f2ae             SCASB.REPNE ES:DI
1010:78ca  f7d1             NOT CX
1010:78cc  2bf9             SUB DI,CX
1010:78ce  87fe             XCHG SI,DI
1010:78d0  1e               PUSH DS
1010:78d1  06               PUSH ES
1010:78d2  1f               POP DS
1010:78d3  07               POP ES
1010:78d4  d1e9             SHR CX,0x1
1010:78d6  f3a5             MOVSW.REP ES:DI,SI
1010:78d8  13c9             ADC CX,CX
1010:78da  f3a4             MOVSB.REP ES:DI,SI
1010:78dc  1f               POP DS
1010:78dd  668b460a         MOV EAX,dword ptr [BP + 0xa]
1010:78e1  c45efc           LES BX,[BP + -0x4]
1010:78e4  6626894704       MOV dword ptr ES:[BX + 0x4],EAX
1010:78e9  26c687b60501     MOV byte ptr ES:[BX + 0x5b6],0x1
1010:78ef  32c0             XOR AL,AL
1010:78f1  268887b505       MOV byte ptr ES:[BX + 0x5b5],AL
1010:78f6  268887b405       MOV byte ptr ES:[BX + 0x5b4],AL
1010:78fb  662bc0           SUB EAX,EAX
1010:78fe  66268987b805     MOV dword ptr ES:[BX + 0x5b8],EAX
1010:7904  2688871001       MOV byte ptr ES:[BX + 0x110],AL
1010:7909  2688879401       MOV byte ptr ES:[BX + 0x194],AL
1010:790e  2688871802       MOV byte ptr ES:[BX + 0x218],AL
1010:7913  2688879c02       MOV byte ptr ES:[BX + 0x29c],AL
1010:7918  2688872003       MOV byte ptr ES:[BX + 0x320],AL
1010:791d  2688872804       MOV byte ptr ES:[BX + 0x428],AL
1010:7922  268887a403       MOV byte ptr ES:[BX + 0x3a4],AL
1010:7927  268887ac04       MOV byte ptr ES:[BX + 0x4ac],AL
1010:792c  2688873005       MOV byte ptr ES:[BX + 0x530],AL
1010:7931  268987bc05       MOV word ptr ES:[BX + 0x5bc],AX
1010:7936  8bc3             MOV AX,BX
1010:7938  8cc2             MOV DX,ES
1010:793a  16               PUSH SS
1010:793b  1f               POP DS
1010:793c  5e               POP SI
1010:793d  5f               POP DI
1010:793e  c9               LEAVE
1010:793f  ca1400           RETF 0x14

; ==== take_FreeBuffer5bc ====
1010:7942  55               PUSH BP
1010:7943  8bec             MOV BP,SP
1010:7945  57               PUSH DI
1010:7946  56               PUSH SI
1010:7947  8b7606           MOV SI,word ptr [BP + 0x6]
1010:794a  8e4608           MOV ES,word ptr [BP + 0x8]
1010:794d  268bbcbc05       MOV DI,word ptr ES:[SI + 0x5bc]
1010:7952  0bff             OR DI,DI
1010:7954  742a             JZ 0x1010:7980
1010:7956  57               PUSH DI
1010:7957  9a2800f012       CALLF 0x12f0:0028
1010:795c  57               PUSH DI
1010:795d  9a2000f012       CALLF 0x12f0:0020
1010:7962  33ff             XOR DI,DI
1010:7964  8e4608           MOV ES,word ptr [BP + 0x8]
1010:7967  6626c784b80500000000 MOV dword ptr ES:[SI + 0x5b8],0x0
1010:7971  8e4608           MOV ES,word ptr [BP + 0x8]
1010:7974  2689bcbc05       MOV word ptr ES:[SI + 0x5bc],DI
1010:7979  5e               POP SI
1010:797a  5f               POP DI
1010:797b  c9               LEAVE
1010:797c  ca0400           RETF 0x4
LAB_1010_7980:
1010:7980  8bde             MOV BX,SI
1010:7982  2689bfbc05       MOV word ptr ES:[BX + 0x5bc],DI
1010:7987  5e               POP SI
1010:7988  5f               POP DI
1010:7989  c9               LEAVE
1010:798a  ca0400           RETF 0x4

; ==== dat_LookupTake ====
1010:798e  c88a0000         ENTER 0x8a,0x0
1010:7992  57               PUSH DI
1010:7993  56               PUSH SI
1010:7994  c45e06           LES BX,[BP + 0x6]
1010:7997  662683bfb80500   CMP dword ptr ES:[BX + 0x5b8],0x0
1010:799e  0f854401         JNZ 0x1010:7ae6
1010:79a2  81c38c00         ADD BX,0x8c
1010:79a6  8bfb             MOV DI,BX
1010:79a8  8db678ff         LEA SI,[BP + 0xff78]
1010:79ac  1e               PUSH DS
1010:79ad  b9ffff           MOV CX,0xffff
1010:79b0  33c0             XOR AX,AX
1010:79b2  f2ae             SCASB.REPNE ES:DI
1010:79b4  f7d1             NOT CX
1010:79b6  2bf9             SUB DI,CX
1010:79b8  87fe             XCHG SI,DI
1010:79ba  1e               PUSH DS
1010:79bb  06               PUSH ES
1010:79bc  1f               POP DS
1010:79bd  07               POP ES
1010:79be  d1e9             SHR CX,0x1
1010:79c0  f3a5             MOVSW.REP ES:DI,SI
1010:79c2  13c9             ADC CX,CX
1010:79c4  f3a4             MOVSB.REP ES:DI,SI
1010:79c6  1f               POP DS
1010:79c7  bbac39           MOV BX,0x39ac
1010:79ca  b80810           MOV AX,0x1008
1010:79cd  8bfb             MOV DI,BX
1010:79cf  8db678ff         LEA SI,[BP + 0xff78]
1010:79d3  8ec0             MOV ES,AX
1010:79d5  1e               PUSH DS
1010:79d6  b9ffff           MOV CX,0xffff
1010:79d9  33c0             XOR AX,AX
1010:79db  f2ae             SCASB.REPNE ES:DI
1010:79dd  f7d1             NOT CX
1010:79df  2bf9             SUB DI,CX
1010:79e1  51               PUSH CX
1010:79e2  87fe             XCHG SI,DI
1010:79e4  1e               PUSH DS
1010:79e5  06               PUSH ES
1010:79e6  1f               POP DS
1010:79e7  07               POP ES
1010:79e8  b9ffff           MOV CX,0xffff
1010:79eb  f2ae             SCASB.REPNE ES:DI
1010:79ed  4f               DEC DI
1010:79ee  59               POP CX
1010:79ef  d1e9             SHR CX,0x1
1010:79f1  f3a5             MOVSW.REP ES:DI,SI
1010:79f3  13c9             ADC CX,CX
1010:79f5  f3a4             MOVSB.REP ES:DI,SI
1010:79f7  1f               POP DS
1010:79f8  bba239           MOV BX,0x39a2
1010:79fb  b80810           MOV AX,0x1008
1010:79fe  8bfb             MOV DI,BX
1010:7a00  8db678ff         LEA SI,[BP + 0xff78]
1010:7a04  8ec0             MOV ES,AX
1010:7a06  1e               PUSH DS
1010:7a07  b9ffff           MOV CX,0xffff
1010:7a0a  33c0             XOR AX,AX
1010:7a0c  f2ae             SCASB.REPNE ES:DI
1010:7a0e  f7d1             NOT CX
1010:7a10  2bf9             SUB DI,CX
1010:7a12  51               PUSH CX
1010:7a13  87fe             XCHG SI,DI
1010:7a15  1e               PUSH DS
1010:7a16  06               PUSH ES
1010:7a17  1f               POP DS
1010:7a18  07               POP ES
1010:7a19  b9ffff           MOV CX,0xffff
1010:7a1c  f2ae             SCASB.REPNE ES:DI
1010:7a1e  4f               DEC DI
1010:7a1f  59               POP CX
1010:7a20  d1e9             SHR CX,0x1
1010:7a22  f3a5             MOVSW.REP ES:DI,SI
1010:7a24  13c9             ADC CX,CX
1010:7a26  f3a4             MOVSB.REP ES:DI,SI
1010:7a28  1f               POP DS
1010:7a29  8946fe           MOV word ptr [BP + -0x2],AX
1010:7a2c  8bf0             MOV SI,AX
LAB_1010_7a2e:
1010:7a2e  8d8678ff         LEA AX,[BP + 0xff78]
1010:7a32  16               PUSH SS
1010:7a33  50               PUSH AX
1010:7a34  6a40             PUSH 0x40
1010:7a36  9a5800f012       CALLF 0x12f0:0058
1010:7a3b  8bf8             MOV DI,AX
1010:7a3d  83ffff           CMP DI,-0x1
1010:7a40  7506             JNZ 0x1010:7a48
1010:7a42  46               INC SI
1010:7a43  83fe03           CMP SI,0x3
1010:7a46  7ce6             JL 0x1010:7a2e
LAB_1010_7a48:
1010:7a48  83ffff           CMP DI,-0x1
1010:7a4b  7509             JNZ 0x1010:7a56
LAB_1010_7a4d:
1010:7a4d  b80300           MOV AX,0x3
1010:7a50  5e               POP SI
1010:7a51  5f               POP DI
1010:7a52  c9               LEAVE
1010:7a53  ca0c00           RETF 0xc
LAB_1010_7a56:
1010:7a56  8b7606           MOV SI,word ptr [BP + 0x6]
1010:7a59  666a12           PUSH 0x12
1010:7a5c  50               PUSH AX
1010:7a5d  9a34080010       CALLF 0x1000:0834
1010:7a62  83c402           ADD SP,0x2
1010:7a65  99               CWD
1010:7a66  8946fc           MOV word ptr [BP + -0x4],AX
1010:7a69  8956fe           MOV word ptr [BP + -0x2],DX
1010:7a6c  52               PUSH DX
1010:7a6d  50               PUSH AX
1010:7a6e  6658             POP EAX
1010:7a70  6659             POP ECX
1010:7a72  6699             CDQ
1010:7a74  66f7f9           IDIV ECX
1010:7a77  66a3cc05         MOV [0x5cc],EAX
1010:7a7b  6a42             PUSH 0x42
1010:7a7d  66ff76fc         PUSH dword ptr [BP + -0x4]
1010:7a81  9a1800f012       CALLF 0x12f0:0018
1010:7a86  8e4608           MOV ES,word ptr [BP + 0x8]
1010:7a89  268984bc05       MOV word ptr ES:[SI + 0x5bc],AX
1010:7a8e  0bc0             OR AX,AX
1010:7a90  741a             JZ 0x1010:7aac
1010:7a92  8e4608           MOV ES,word ptr [BP + 0x8]
1010:7a95  26ffb4bc05       PUSH word ptr ES:[SI + 0x5bc]
1010:7a9a  9a2400f012       CALLF 0x12f0:0024
1010:7a9f  8e4608           MOV ES,word ptr [BP + 0x8]
1010:7aa2  268984b805       MOV word ptr ES:[SI + 0x5b8],AX
1010:7aa7  268994ba05       MOV word ptr ES:[SI + 0x5ba],DX
LAB_1010_7aac:
1010:7aac  8e4608           MOV ES,word ptr [BP + 0x8]
1010:7aaf  662683bcb80500   CMP dword ptr ES:[SI + 0x5b8],0x0
1010:7ab6  750a             JNZ 0x1010:7ac2
1010:7ab8  b80200           MOV AX,0x2
1010:7abb  5e               POP SI
1010:7abc  5f               POP DI
1010:7abd  c9               LEAVE
1010:7abe  ca0c00           RETF 0xc
LAB_1010_7ac2:
1010:7ac2  57               PUSH DI
1010:7ac3  6626ffb4b805     PUSH dword ptr ES:[SI + 0x5b8]
1010:7ac9  66ff76fc         PUSH dword ptr [BP + -0x4]
1010:7acd  9a9c00f012       CALLF 0x12f0:009c
1010:7ad2  3b46fc           CMP AX,word ptr [BP + -0x4]
1010:7ad5  0f8574ff         JNZ 0x1010:7a4d
1010:7ad9  3b56fe           CMP DX,word ptr [BP + -0x2]
1010:7adc  0f856dff         JNZ 0x1010:7a4d
1010:7ae0  57               PUSH DI
1010:7ae1  9a5400f012       CALLF 0x12f0:0054
LAB_1010_7ae6:
1010:7ae6  66c746fc00000000 MOV dword ptr [BP + -0x4],0x0
1010:7aee  a1cc05           MOV AX,[0x5cc]
1010:7af1  8b16ce05         MOV DX,word ptr [0x5ce]
1010:7af5  2d0100           SUB AX,0x1
1010:7af8  83da00           SBB DX,0x0
1010:7afb  8946f8           MOV word ptr [BP + -0x8],AX
1010:7afe  8956fa           MOV word ptr [BP + -0x6],DX
1010:7b01  83fa00           CMP DX,0x0
1010:7b04  0f8c7601         JL 0x1010:7c7e
1010:7b08  8b7606           MOV SI,word ptr [BP + 0x6]
LAB_1010_7b0b:
1010:7b0b  668b46fc         MOV EAX,dword ptr [BP + -0x4]
1010:7b0f  660346f8         ADD EAX,dword ptr [BP + -0x8]
1010:7b13  66d1f8           SAR EAX,0x1
1010:7b16  668946f0         MOV dword ptr [BP + -0x10],EAX
1010:7b1a  6bc012           IMUL AX,AX,0x12
1010:7b1d  8e4608           MOV ES,word ptr [BP + 0x8]
1010:7b20  260384b805       ADD AX,word ptr ES:[SI + 0x5b8]
1010:7b25  268b94ba05       MOV DX,word ptr ES:[SI + 0x5ba]
1010:7b2a  8946f4           MOV word ptr [BP + -0xc],AX
1010:7b2d  8956f6           MOV word ptr [BP + -0xa],DX
1010:7b30  52               PUSH DX
1010:7b31  50               PUSH AX
1010:7b32  66ff760e         PUSH dword ptr [BP + 0xe]
1010:7b36  9a52120010       CALLF 0x1000:1252
1010:7b3b  83c408           ADD SP,0x8
1010:7b3e  8bf8             MOV DI,AX
1010:7b40  0bf8             OR DI,AX
1010:7b42  7428             JZ 0x1010:7b6c
1010:7b44  0bff             OR DI,DI
1010:7b46  7d0c             JGE 0x1010:7b54
1010:7b48  668b46f0         MOV EAX,dword ptr [BP + -0x10]
1010:7b4c  6648             DEC EAX
1010:7b4e  668946f8         MOV dword ptr [BP + -0x8],EAX
1010:7b52  eb0a             JMP 0x1010:7b5e
LAB_1010_7b54:
1010:7b54  668b46f0         MOV EAX,dword ptr [BP + -0x10]
1010:7b58  6640             INC EAX
1010:7b5a  668946fc         MOV dword ptr [BP + -0x4],EAX
LAB_1010_7b5e:
1010:7b5e  668b46f8         MOV EAX,dword ptr [BP + -0x8]
1010:7b62  663946fc         CMP dword ptr [BP + -0x4],EAX
1010:7b66  7ea3             JLE 0x1010:7b0b
1010:7b68  e91301           JMP 0x1010:7c7e
LAB_1010_7b6c:
1010:7b6c  6a12             PUSH 0x12
1010:7b6e  66ff76f4         PUSH dword ptr [BP + -0xc]
1010:7b72  66ff760a         PUSH dword ptr [BP + 0xa]
1010:7b76  9a34090010       CALLF 0x1000:0934
1010:7b7b  83c40a           ADD SP,0xa
1010:7b7e  8e4608           MOV ES,word ptr [BP + 0x8]
1010:7b81  26c41c           LES BX,ES:[SI]
1010:7b84  6626ff7708       PUSH dword ptr ES:[BX + 0x8]
1010:7b89  9a92d00810       CALLF 0x1008:d092
1010:7b8e  fec8             DEC AL
1010:7b90  756b             JNZ 0x1010:7bfd
1010:7b92  66a1cc05         MOV EAX,[0x5cc]
1010:7b96  6648             DEC EAX
1010:7b98  663b46f0         CMP EAX,dword ptr [BP + -0x10]
1010:7b9c  7e5f             JLE 0x1010:7bfd
1010:7b9e  6a2e             PUSH 0x2e
1010:7ba0  8346f412         ADD word ptr [BP + -0xc],0x12
1010:7ba4  66ff76f4         PUSH dword ptr [BP + -0xc]
1010:7ba8  9afe120010       CALLF 0x1000:12fe
1010:7bad  83c406           ADD SP,0x6
1010:7bb0  8bf0             MOV SI,AX
1010:7bb2  8956fe           MOV word ptr [BP + -0x2],DX
1010:7bb5  681010           PUSH 0x1010
1010:7bb8  686687           PUSH -0x789a
1010:7bbb  8d4401           LEA AX,[SI + 0x1]
1010:7bbe  52               PUSH DX
1010:7bbf  50               PUSH AX
1010:7bc0  9a52120010       CALLF 0x1000:1252
1010:7bc5  83c408           ADD SP,0x8
1010:7bc8  0bc0             OR AX,AX
1010:7bca  7531             JNZ 0x1010:7bfd
1010:7bcc  c47ef4           LES DI,[BP + -0xc]
1010:7bcf  1e               PUSH DS
1010:7bd0  c5760e           LDS SI,[BP + 0xe]
1010:7bd3  b9ffff           MOV CX,0xffff
1010:7bd6  f2ae             SCASB.REPNE ES:DI
1010:7bd8  f7d1             NOT CX
1010:7bda  2bf9             SUB DI,CX
1010:7bdc  87fe             XCHG SI,DI
1010:7bde  1e               PUSH DS
1010:7bdf  06               PUSH ES
1010:7be0  1f               POP DS
1010:7be1  07               POP ES
1010:7be2  d1e9             SHR CX,0x1
1010:7be4  f3a5             MOVSW.REP ES:DI,SI
1010:7be6  13c9             ADC CX,CX
1010:7be8  f3a4             MOVSB.REP ES:DI,SI
1010:7bea  1f               POP DS
1010:7beb  6a12             PUSH 0x12
1010:7bed  66ff76f4         PUSH dword ptr [BP + -0xc]
1010:7bf1  66ff760a         PUSH dword ptr [BP + 0xa]
1010:7bf5  9a34090010       CALLF 0x1000:0934
1010:7bfa  83c40a           ADD SP,0xa
LAB_1010_7bfd:
1010:7bfd  33c9             XOR CX,CX
1010:7bff  894efe           MOV word ptr [BP + -0x2],CX
1010:7c02  8bd9             MOV BX,CX
1010:7c04  8bf1             MOV SI,CX
1010:7c06  c746fc0100       MOV word ptr [BP + -0x4],0x1
LAB_1010_7c0b:
1010:7c0b  8b7efe           MOV DI,word ptr [BP + -0x2]
1010:7c0e  03ff             ADD DI,DI
1010:7c10  8b85c405         MOV AX,word ptr [DI + 0x5c4]
1010:7c14  898676ff         MOV word ptr [BP + 0xff76],AX
1010:7c18  3b46f0           CMP AX,word ptr [BP + -0x10]
1010:7c1b  7529             JNZ 0x1010:7c46
1010:7c1d  ff46fe           INC word ptr [BP + -0x2]
1010:7c20  8b5efe           MOV BX,word ptr [BP + -0x2]
1010:7c23  03db             ADD BX,BX
1010:7c25  8b76fe           MOV SI,word ptr [BP + -0x2]
1010:7c28  8b9fc405         MOV BX,word ptr [BX + 0x5c4]
1010:7c2c  46               INC SI
1010:7c2d  8976fe           MOV word ptr [BP + -0x2],SI
1010:7c30  03f6             ADD SI,SI
1010:7c32  8b7efe           MOV DI,word ptr [BP + -0x2]
1010:7c35  8bb4c405         MOV SI,word ptr [SI + 0x5c4]
1010:7c39  47               INC DI
1010:7c3a  897efe           MOV word ptr [BP + -0x2],DI
1010:7c3d  03ff             ADD DI,DI
1010:7c3f  8b8dc405         MOV CX,word ptr [DI + 0x5c4]
1010:7c43  eb11             JMP 0x1010:7c56
LAB_1010_7c46:
1010:7c46  3dffff           CMP AX,0xffff
1010:7c49  7507             JNZ 0x1010:7c52
1010:7c4b  c746fc0000       MOV word ptr [BP + -0x4],0x0
1010:7c50  eb04             JMP 0x1010:7c56
LAB_1010_7c52:
1010:7c52  8346fe04         ADD word ptr [BP + -0x2],0x4
LAB_1010_7c56:
1010:7c56  837efc00         CMP word ptr [BP + -0x4],0x0
1010:7c5a  75af             JNZ 0x1010:7c0b
1010:7c5c  895efa           MOV word ptr [BP + -0x6],BX
1010:7c5f  8b46f0           MOV AX,word ptr [BP + -0x10]
1010:7c62  a3bc05           MOV [0x5bc],AX
1010:7c65  891ebe05         MOV word ptr [0x5be],BX
1010:7c69  8936c005         MOV word ptr [0x5c0],SI
1010:7c6d  890ec205         MOV word ptr [0x5c2],CX
1010:7c71  9ae2db1010       CALLF 0x1010:dbe2
1010:7c76  33c0             XOR AX,AX
1010:7c78  5e               POP SI
1010:7c79  5f               POP DI
1010:7c7a  c9               LEAVE
1010:7c7b  ca0c00           RETF 0xc
LAB_1010_7c7e:
1010:7c7e  b80100           MOV AX,0x1
1010:7c81  5e               POP SI
1010:7c82  5f               POP DI
1010:7c83  c9               LEAVE
1010:7c84  ca0c00           RETF 0xc

; ==== video_Prepare ====
1010:7c88  c8a60000         ENTER 0xa6,0x0
1010:7c8c  57               PUSH DI
1010:7c8d  56               PUSH SI
1010:7c8e  c746fe0300       MOV word ptr [BP + -0x2],0x3
1010:7c93  807e0a01         CMP byte ptr [BP + 0xa],0x1
1010:7c97  0f85c500         JNZ 0x1010:7d60
1010:7c9b  8b7e0c           MOV DI,word ptr [BP + 0xc]
1010:7c9e  8b7606           MOV SI,word ptr [BP + 0x6]
1010:7ca1  ff760e           PUSH word ptr [BP + 0xe]
1010:7ca4  57               PUSH DI
1010:7ca5  8e4608           MOV ES,word ptr [BP + 0x8]
1010:7ca8  26c41c           LES BX,ES:[SI]
1010:7cab  6626ff7718       PUSH dword ptr ES:[BX + 0x18]
1010:7cb0  9a80a61010       CALLF 0x1010:a680
1010:7cb5  8946fc           MOV word ptr [BP + -0x4],AX
1010:7cb8  8956fe           MOV word ptr [BP + -0x2],DX
1010:7cbb  3dffff           CMP AX,0xffff
1010:7cbe  0f854d01         JNZ 0x1010:7e0f
1010:7cc2  3bd0             CMP DX,AX
1010:7cc4  0f854701         JNZ 0x1010:7e0f
1010:7cc8  8d865aff         LEA AX,[BP + 0xff5a]
1010:7ccc  16               PUSH SS
1010:7ccd  50               PUSH AX
1010:7cce  ff760e           PUSH word ptr [BP + 0xe]
1010:7cd1  57               PUSH DI
1010:7cd2  ff7608           PUSH word ptr [BP + 0x8]
1010:7cd5  56               PUSH SI
1010:7cd6  9a1a821010       CALLF 0x1010:821a
1010:7cdb  0ac0             OR AL,AL
1010:7cdd  750b             JNZ 0x1010:7cea
LAB_1010_7cdf:
1010:7cdf  662bc0           SUB EAX,EAX
1010:7ce2  668946fc         MOV dword ptr [BP + -0x4],EAX
1010:7ce6  e92601           JMP 0x1010:7e0f
LAB_1010_7cea:
1010:7cea  bbac39           MOV BX,0x39ac
1010:7ced  b80810           MOV AX,0x1008
1010:7cf0  8bfb             MOV DI,BX
1010:7cf2  8db65aff         LEA SI,[BP + 0xff5a]
1010:7cf6  8ec0             MOV ES,AX
1010:7cf8  1e               PUSH DS
1010:7cf9  b9ffff           MOV CX,0xffff
1010:7cfc  33c0             XOR AX,AX
1010:7cfe  f2ae             SCASB.REPNE ES:DI
1010:7d00  f7d1             NOT CX
1010:7d02  2bf9             SUB DI,CX
1010:7d04  51               PUSH CX
1010:7d05  87fe             XCHG SI,DI
1010:7d07  1e               PUSH DS
1010:7d08  06               PUSH ES
1010:7d09  1f               POP DS
1010:7d0a  07               POP ES
1010:7d0b  b9ffff           MOV CX,0xffff
1010:7d0e  f2ae             SCASB.REPNE ES:DI
1010:7d10  4f               DEC DI
1010:7d11  59               POP CX
1010:7d12  d1e9             SHR CX,0x1
1010:7d14  f3a5             MOVSW.REP ES:DI,SI
1010:7d16  13c9             ADC CX,CX
1010:7d18  f3a4             MOVSB.REP ES:DI,SI
1010:7d1a  1f               POP DS
1010:7d1b  8db65aff         LEA SI,[BP + 0xff5a]
1010:7d1f  1e               PUSH DS
1010:7d20  c47e0c           LES DI,[BP + 0xc]
1010:7d23  b9ffff           MOV CX,0xffff
1010:7d26  f2ae             SCASB.REPNE ES:DI
1010:7d28  f7d1             NOT CX
1010:7d2a  2bf9             SUB DI,CX
1010:7d2c  8bd9             MOV BX,CX
1010:7d2e  87fe             XCHG SI,DI
1010:7d30  1e               PUSH DS
1010:7d31  06               PUSH ES
1010:7d32  1f               POP DS
1010:7d33  07               POP ES
1010:7d34  b9ffff           MOV CX,0xffff
1010:7d37  f2ae             SCASB.REPNE ES:DI
1010:7d39  4f               DEC DI
1010:7d3a  8bcb             MOV CX,BX
1010:7d3c  d1e9             SHR CX,0x1
1010:7d3e  f3a5             MOVSW.REP ES:DI,SI
1010:7d40  13c9             ADC CX,CX
1010:7d42  f3a4             MOVSB.REP ES:DI,SI
1010:7d44  1f               POP DS
1010:7d45  8d865aff         LEA AX,[BP + 0xff5a]
1010:7d49  16               PUSH SS
1010:7d4a  50               PUSH AX
1010:7d4b  6a40             PUSH 0x40
1010:7d4d  9a5800f012       CALLF 0x12f0:0058
1010:7d52  8946fe           MOV word ptr [BP + -0x2],AX
1010:7d55  40               INC AX
1010:7d56  0f858f00         JNZ 0x1010:7de9
LAB_1010_7d5a:
1010:7d5a  33f6             XOR SI,SI
1010:7d5c  e98d00           JMP 0x1010:7dec
LAB_1010_7d60:
1010:7d60  8d865aff         LEA AX,[BP + 0xff5a]
1010:7d64  16               PUSH SS
1010:7d65  50               PUSH AX
1010:7d66  66ff760c         PUSH dword ptr [BP + 0xc]
1010:7d6a  66ff7606         PUSH dword ptr [BP + 0x6]
1010:7d6e  9a1a821010       CALLF 0x1010:821a
1010:7d73  0ac0             OR AL,AL
1010:7d75  0f8466ff         JZ 0x1010:7cdf
1010:7d79  bbac39           MOV BX,0x39ac
1010:7d7c  b80810           MOV AX,0x1008
1010:7d7f  8bfb             MOV DI,BX
1010:7d81  8db65aff         LEA SI,[BP + 0xff5a]
1010:7d85  8ec0             MOV ES,AX
1010:7d87  1e               PUSH DS
1010:7d88  b9ffff           MOV CX,0xffff
1010:7d8b  33c0             XOR AX,AX
1010:7d8d  f2ae             SCASB.REPNE ES:DI
1010:7d8f  f7d1             NOT CX
1010:7d91  2bf9             SUB DI,CX
1010:7d93  51               PUSH CX
1010:7d94  87fe             XCHG SI,DI
1010:7d96  1e               PUSH DS
1010:7d97  06               PUSH ES
1010:7d98  1f               POP DS
1010:7d99  07               POP ES
1010:7d9a  b9ffff           MOV CX,0xffff
1010:7d9d  f2ae             SCASB.REPNE ES:DI
1010:7d9f  4f               DEC DI
1010:7da0  59               POP CX
1010:7da1  d1e9             SHR CX,0x1
1010:7da3  f3a5             MOVSW.REP ES:DI,SI
1010:7da5  13c9             ADC CX,CX
1010:7da7  f3a4             MOVSB.REP ES:DI,SI
1010:7da9  1f               POP DS
1010:7daa  8db65aff         LEA SI,[BP + 0xff5a]
1010:7dae  1e               PUSH DS
1010:7daf  c47e0c           LES DI,[BP + 0xc]
1010:7db2  b9ffff           MOV CX,0xffff
1010:7db5  f2ae             SCASB.REPNE ES:DI
1010:7db7  f7d1             NOT CX
1010:7db9  2bf9             SUB DI,CX
1010:7dbb  8bd9             MOV BX,CX
1010:7dbd  87fe             XCHG SI,DI
1010:7dbf  1e               PUSH DS
1010:7dc0  06               PUSH ES
1010:7dc1  1f               POP DS
1010:7dc2  07               POP ES
1010:7dc3  b9ffff           MOV CX,0xffff
1010:7dc6  f2ae             SCASB.REPNE ES:DI
1010:7dc8  4f               DEC DI
1010:7dc9  8bcb             MOV CX,BX
1010:7dcb  d1e9             SHR CX,0x1
1010:7dcd  f3a5             MOVSW.REP ES:DI,SI
1010:7dcf  13c9             ADC CX,CX
1010:7dd1  f3a4             MOVSB.REP ES:DI,SI
1010:7dd3  1f               POP DS
1010:7dd4  8d865aff         LEA AX,[BP + 0xff5a]
1010:7dd8  16               PUSH SS
1010:7dd9  50               PUSH AX
1010:7dda  6a40             PUSH 0x40
1010:7ddc  9a5800f012       CALLF 0x12f0:0058
1010:7de1  8946fe           MOV word ptr [BP + -0x2],AX
1010:7de4  40               INC AX
1010:7de5  0f8471ff         JZ 0x1010:7d5a
LAB_1010_7de9:
1010:7de9  8b76fe           MOV SI,word ptr [BP + -0x2]
LAB_1010_7dec:
1010:7dec  83feff           CMP SI,-0x1
1010:7def  0f84ecfe         JZ 0x1010:7cdf
1010:7df3  8d46de           LEA AX,[BP + -0x22]
1010:7df6  16               PUSH SS
1010:7df7  50               PUSH AX
1010:7df8  56               PUSH SI
1010:7df9  9a0c0c0010       CALLF 0x1000:0c0c
1010:7dfe  83c406           ADD SP,0x6
1010:7e01  56               PUSH SI
1010:7e02  9a5400f012       CALLF 0x12f0:0054
1010:7e07  668b46ec         MOV EAX,dword ptr [BP + -0x14]
1010:7e0b  668946fc         MOV dword ptr [BP + -0x4],EAX
LAB_1010_7e0f:
1010:7e0f  666800500000     PUSH 0x5000
1010:7e15  8b56fe           MOV DX,word ptr [BP + -0x2]
1010:7e18  8bc8             MOV CX,AX
1010:7e1a  8bda             MOV BX,DX
1010:7e1c  03c0             ADD AX,AX
1010:7e1e  13d2             ADC DX,DX
1010:7e20  03c0             ADD AX,AX
1010:7e22  13d2             ADC DX,DX
1010:7e24  03c1             ADD AX,CX
1010:7e26  13d3             ADC DX,BX
1010:7e28  52               PUSH DX
1010:7e29  50               PUSH AX
1010:7e2a  6658             POP EAX
1010:7e2c  6659             POP ECX
1010:7e2e  6633d2           XOR EDX,EDX
1010:7e31  66f7f1           DIV ECX
1010:7e34  6640             INC EAX
1010:7e36  668bd0           MOV EDX,EAX
1010:7e39  66c1ea10         SHR EDX,0x10
1010:7e3d  5e               POP SI
1010:7e3e  5f               POP DI
1010:7e3f  c9               LEAVE
1010:7e40  ca0a00           RETF 0xa

; ==== FUN_1010_7e44 ====
1010:7e44  55               PUSH BP
1010:7e45  8bec             MOV BP,SP
1010:7e47  57               PUSH DI
1010:7e48  56               PUSH SI
1010:7e49  6a3a             PUSH 0x3a
1010:7e4b  66ff760a         PUSH dword ptr [BP + 0xa]
1010:7e4f  9a20120010       CALLF 0x1000:1220
1010:7e54  83c406           ADD SP,0x6
1010:7e57  0bd0             OR DX,AX
1010:7e59  741b             JZ 0x1010:7e76
1010:7e5b  c47e0a           LES DI,[BP + 0xa]
1010:7e5e  1e               PUSH DS
1010:7e5f  c5760e           LDS SI,[BP + 0xe]
1010:7e62  b9ffff           MOV CX,0xffff
1010:7e65  33c0             XOR AX,AX
1010:7e67  f2ae             SCASB.REPNE ES:DI
1010:7e69  f7d1             NOT CX
1010:7e6b  2bf9             SUB DI,CX
1010:7e6d  87fe             XCHG SI,DI
1010:7e6f  1e               PUSH DS
1010:7e70  06               PUSH ES
1010:7e71  1f               POP DS
1010:7e72  07               POP ES
1010:7e73  eb7d             JMP 0x1010:7ef2
LAB_1010_7e76:
1010:7e76  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:7e79  8b4e08           MOV CX,word ptr [BP + 0x8]
1010:7e7c  81c32804         ADD BX,0x428
1010:7e80  8bfb             MOV DI,BX
1010:7e82  8ec1             MOV ES,CX
1010:7e84  1e               PUSH DS
1010:7e85  c5760e           LDS SI,[BP + 0xe]
1010:7e88  b9ffff           MOV CX,0xffff
1010:7e8b  33c0             XOR AX,AX
1010:7e8d  f2ae             SCASB.REPNE ES:DI
1010:7e8f  f7d1             NOT CX
1010:7e91  2bf9             SUB DI,CX
1010:7e93  87fe             XCHG SI,DI
1010:7e95  1e               PUSH DS
1010:7e96  06               PUSH ES
1010:7e97  1f               POP DS
1010:7e98  07               POP ES
1010:7e99  d1e9             SHR CX,0x1
1010:7e9b  f3a5             MOVSW.REP ES:DI,SI
1010:7e9d  13c9             ADC CX,CX
1010:7e9f  f3a4             MOVSB.REP ES:DI,SI
1010:7ea1  1f               POP DS
1010:7ea2  bbac39           MOV BX,0x39ac
1010:7ea5  b80810           MOV AX,0x1008
1010:7ea8  8bfb             MOV DI,BX
1010:7eaa  8ec0             MOV ES,AX
1010:7eac  1e               PUSH DS
1010:7ead  c5760e           LDS SI,[BP + 0xe]
1010:7eb0  b9ffff           MOV CX,0xffff
1010:7eb3  33c0             XOR AX,AX
1010:7eb5  f2ae             SCASB.REPNE ES:DI
1010:7eb7  f7d1             NOT CX
1010:7eb9  2bf9             SUB DI,CX
1010:7ebb  51               PUSH CX
1010:7ebc  87fe             XCHG SI,DI
1010:7ebe  1e               PUSH DS
1010:7ebf  06               PUSH ES
1010:7ec0  1f               POP DS
1010:7ec1  07               POP ES
1010:7ec2  b9ffff           MOV CX,0xffff
1010:7ec5  f2ae             SCASB.REPNE ES:DI
1010:7ec7  4f               DEC DI
1010:7ec8  59               POP CX
1010:7ec9  d1e9             SHR CX,0x1
1010:7ecb  f3a5             MOVSW.REP ES:DI,SI
1010:7ecd  13c9             ADC CX,CX
1010:7ecf  f3a4             MOVSB.REP ES:DI,SI
1010:7ed1  1f               POP DS
1010:7ed2  c47e0a           LES DI,[BP + 0xa]
1010:7ed5  1e               PUSH DS
1010:7ed6  c5760e           LDS SI,[BP + 0xe]
1010:7ed9  b9ffff           MOV CX,0xffff
1010:7edc  f2ae             SCASB.REPNE ES:DI
1010:7ede  f7d1             NOT CX
1010:7ee0  2bf9             SUB DI,CX
1010:7ee2  8bd9             MOV BX,CX
1010:7ee4  87fe             XCHG SI,DI
1010:7ee6  1e               PUSH DS
1010:7ee7  06               PUSH ES
1010:7ee8  1f               POP DS
1010:7ee9  07               POP ES
1010:7eea  b9ffff           MOV CX,0xffff
1010:7eed  f2ae             SCASB.REPNE ES:DI
1010:7eef  4f               DEC DI
1010:7ef0  8bcb             MOV CX,BX
LAB_1010_7ef2:
1010:7ef2  d1e9             SHR CX,0x1
1010:7ef4  f3a5             MOVSW.REP ES:DI,SI
1010:7ef6  13c9             ADC CX,CX
1010:7ef8  f3a4             MOVSB.REP ES:DI,SI
1010:7efa  1f               POP DS
1010:7efb  5e               POP SI
1010:7efc  5f               POP DI
1010:7efd  c9               LEAVE
1010:7efe  ca0c00           RETF 0xc

; ==== config_SetPathC ====
1010:7f02  55               PUSH BP
1010:7f03  8bec             MOV BP,SP
1010:7f05  57               PUSH DI
1010:7f06  56               PUSH SI
1010:7f07  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:7f0a  8b4e08           MOV CX,word ptr [BP + 0x8]
1010:7f0d  81c32804         ADD BX,0x428
1010:7f11  1e               PUSH DS
1010:7f12  8bf3             MOV SI,BX
1010:7f14  8ed9             MOV DS,CX
1010:7f16  c47e0a           LES DI,[BP + 0xa]
1010:7f19  b9ffff           MOV CX,0xffff
1010:7f1c  33c0             XOR AX,AX
1010:7f1e  f2ae             SCASB.REPNE ES:DI
1010:7f20  f7d1             NOT CX
1010:7f22  2bf9             SUB DI,CX
1010:7f24  87fe             XCHG SI,DI
1010:7f26  1e               PUSH DS
1010:7f27  06               PUSH ES
1010:7f28  1f               POP DS
1010:7f29  07               POP ES
1010:7f2a  d1e9             SHR CX,0x1
1010:7f2c  f3a5             MOVSW.REP ES:DI,SI
1010:7f2e  13c9             ADC CX,CX
1010:7f30  f3a4             MOVSB.REP ES:DI,SI
1010:7f32  1f               POP DS
1010:7f33  b001             MOV AL,0x1
1010:7f35  5e               POP SI
1010:7f36  5f               POP DI
1010:7f37  c9               LEAVE
1010:7f38  ca0800           RETF 0x8

; ==== config_SetPathB ====
1010:7f3c  55               PUSH BP
1010:7f3d  8bec             MOV BP,SP
1010:7f3f  57               PUSH DI
1010:7f40  56               PUSH SI
1010:7f41  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:7f44  8b4e08           MOV CX,word ptr [BP + 0x8]
1010:7f47  81c3a403         ADD BX,0x3a4
1010:7f4b  1e               PUSH DS
1010:7f4c  8bf3             MOV SI,BX
1010:7f4e  8ed9             MOV DS,CX
1010:7f50  c47e0a           LES DI,[BP + 0xa]
1010:7f53  b9ffff           MOV CX,0xffff
1010:7f56  33c0             XOR AX,AX
1010:7f58  f2ae             SCASB.REPNE ES:DI
1010:7f5a  f7d1             NOT CX
1010:7f5c  2bf9             SUB DI,CX
1010:7f5e  87fe             XCHG SI,DI
1010:7f60  1e               PUSH DS
1010:7f61  06               PUSH ES
1010:7f62  1f               POP DS
1010:7f63  07               POP ES
1010:7f64  d1e9             SHR CX,0x1
1010:7f66  f3a5             MOVSW.REP ES:DI,SI
1010:7f68  13c9             ADC CX,CX
1010:7f6a  f3a4             MOVSB.REP ES:DI,SI
1010:7f6c  1f               POP DS
1010:7f6d  b001             MOV AL,0x1
1010:7f6f  5e               POP SI
1010:7f70  5f               POP DI
1010:7f71  c9               LEAVE
1010:7f72  ca0800           RETF 0x8

; ==== config_SetPathA ====
1010:7f76  55               PUSH BP
1010:7f77  8bec             MOV BP,SP
1010:7f79  57               PUSH DI
1010:7f7a  56               PUSH SI
1010:7f7b  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:7f7e  8b4e08           MOV CX,word ptr [BP + 0x8]
1010:7f81  81c3ac04         ADD BX,0x4ac
1010:7f85  1e               PUSH DS
1010:7f86  8bf3             MOV SI,BX
1010:7f88  8ed9             MOV DS,CX
1010:7f8a  c47e0a           LES DI,[BP + 0xa]
1010:7f8d  b9ffff           MOV CX,0xffff
1010:7f90  33c0             XOR AX,AX
1010:7f92  f2ae             SCASB.REPNE ES:DI
1010:7f94  f7d1             NOT CX
1010:7f96  2bf9             SUB DI,CX
1010:7f98  87fe             XCHG SI,DI
1010:7f9a  1e               PUSH DS
1010:7f9b  06               PUSH ES
1010:7f9c  1f               POP DS
1010:7f9d  07               POP ES
1010:7f9e  d1e9             SHR CX,0x1
1010:7fa0  f3a5             MOVSW.REP ES:DI,SI
1010:7fa2  13c9             ADC CX,CX
1010:7fa4  f3a4             MOVSB.REP ES:DI,SI
1010:7fa6  1f               POP DS
1010:7fa7  b001             MOV AL,0x1
1010:7fa9  5e               POP SI
1010:7faa  5f               POP DI
1010:7fab  c9               LEAVE
1010:7fac  ca0800           RETF 0x8

; ==== FUN_1010_7fb0 ====
1010:7fb0  55               PUSH BP
1010:7fb1  8bec             MOV BP,SP
1010:7fb3  57               PUSH DI
1010:7fb4  56               PUSH SI
1010:7fb5  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:7fb8  8b4e08           MOV CX,word ptr [BP + 0x8]
1010:7fbb  81c33005         ADD BX,0x530
1010:7fbf  1e               PUSH DS
1010:7fc0  8bf3             MOV SI,BX
1010:7fc2  8ed9             MOV DS,CX
1010:7fc4  c47e0a           LES DI,[BP + 0xa]
1010:7fc7  b9ffff           MOV CX,0xffff
1010:7fca  33c0             XOR AX,AX
1010:7fcc  f2ae             SCASB.REPNE ES:DI
1010:7fce  f7d1             NOT CX
1010:7fd0  2bf9             SUB DI,CX
1010:7fd2  87fe             XCHG SI,DI
1010:7fd4  1e               PUSH DS
1010:7fd5  06               PUSH ES
1010:7fd6  1f               POP DS
1010:7fd7  07               POP ES
1010:7fd8  d1e9             SHR CX,0x1
1010:7fda  f3a5             MOVSW.REP ES:DI,SI
1010:7fdc  13c9             ADC CX,CX
1010:7fde  f3a4             MOVSB.REP ES:DI,SI
1010:7fe0  1f               POP DS
1010:7fe1  b001             MOV AL,0x1
1010:7fe3  5e               POP SI
1010:7fe4  5f               POP DI
1010:7fe5  c9               LEAVE
1010:7fe6  ca0800           RETF 0x8

; ==== config_SetPath218 ====
1010:7fea  55               PUSH BP
1010:7feb  8bec             MOV BP,SP
1010:7fed  57               PUSH DI
1010:7fee  56               PUSH SI
1010:7fef  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:7ff2  8b4e08           MOV CX,word ptr [BP + 0x8]
1010:7ff5  81c31802         ADD BX,0x218
1010:7ff9  1e               PUSH DS
1010:7ffa  8bf3             MOV SI,BX
1010:7ffc  8ed9             MOV DS,CX
1010:7ffe  c47e0a           LES DI,[BP + 0xa]
1010:8001  b9ffff           MOV CX,0xffff
1010:8004  33c0             XOR AX,AX
1010:8006  f2ae             SCASB.REPNE ES:DI
1010:8008  f7d1             NOT CX
1010:800a  2bf9             SUB DI,CX
1010:800c  87fe             XCHG SI,DI
1010:800e  1e               PUSH DS
1010:800f  06               PUSH ES
1010:8010  1f               POP DS
1010:8011  07               POP ES
1010:8012  d1e9             SHR CX,0x1
1010:8014  f3a5             MOVSW.REP ES:DI,SI
1010:8016  13c9             ADC CX,CX
1010:8018  f3a4             MOVSB.REP ES:DI,SI
1010:801a  1f               POP DS
1010:801b  b001             MOV AL,0x1
1010:801d  5e               POP SI
1010:801e  5f               POP DI
1010:801f  c9               LEAVE
1010:8020  ca0800           RETF 0x8

; ==== config_SetPath110 ====
1010:8024  55               PUSH BP
1010:8025  8bec             MOV BP,SP
1010:8027  57               PUSH DI
1010:8028  56               PUSH SI
1010:8029  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:802c  8b4e08           MOV CX,word ptr [BP + 0x8]
1010:802f  81c31001         ADD BX,0x110
1010:8033  1e               PUSH DS
1010:8034  8bf3             MOV SI,BX
1010:8036  8ed9             MOV DS,CX
1010:8038  c47e0a           LES DI,[BP + 0xa]
1010:803b  b9ffff           MOV CX,0xffff
1010:803e  33c0             XOR AX,AX
1010:8040  f2ae             SCASB.REPNE ES:DI
1010:8042  f7d1             NOT CX
1010:8044  2bf9             SUB DI,CX
1010:8046  87fe             XCHG SI,DI
1010:8048  1e               PUSH DS
1010:8049  06               PUSH ES
1010:804a  1f               POP DS
1010:804b  07               POP ES
1010:804c  d1e9             SHR CX,0x1
1010:804e  f3a5             MOVSW.REP ES:DI,SI
1010:8050  13c9             ADC CX,CX
1010:8052  f3a4             MOVSB.REP ES:DI,SI
1010:8054  1f               POP DS
1010:8055  b001             MOV AL,0x1
1010:8057  5e               POP SI
1010:8058  5f               POP DI
1010:8059  c9               LEAVE
1010:805a  ca0800           RETF 0x8

; ==== config_SetPath194 ====
1010:805e  55               PUSH BP
1010:805f  8bec             MOV BP,SP
1010:8061  57               PUSH DI
1010:8062  56               PUSH SI
1010:8063  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:8066  8b4e08           MOV CX,word ptr [BP + 0x8]
1010:8069  81c39401         ADD BX,0x194
1010:806d  1e               PUSH DS
1010:806e  8bf3             MOV SI,BX
1010:8070  8ed9             MOV DS,CX
1010:8072  c47e0a           LES DI,[BP + 0xa]
1010:8075  b9ffff           MOV CX,0xffff
1010:8078  33c0             XOR AX,AX
1010:807a  f2ae             SCASB.REPNE ES:DI
1010:807c  f7d1             NOT CX
1010:807e  2bf9             SUB DI,CX
1010:8080  87fe             XCHG SI,DI
1010:8082  1e               PUSH DS
1010:8083  06               PUSH ES
1010:8084  1f               POP DS
1010:8085  07               POP ES
1010:8086  d1e9             SHR CX,0x1
1010:8088  f3a5             MOVSW.REP ES:DI,SI
1010:808a  13c9             ADC CX,CX
1010:808c  f3a4             MOVSB.REP ES:DI,SI
1010:808e  1f               POP DS
1010:808f  b001             MOV AL,0x1
1010:8091  5e               POP SI
1010:8092  5f               POP DI
1010:8093  c9               LEAVE
1010:8094  ca0800           RETF 0x8

; ==== config_SetPath29c ====
1010:8098  55               PUSH BP
1010:8099  8bec             MOV BP,SP
1010:809b  57               PUSH DI
1010:809c  56               PUSH SI
1010:809d  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:80a0  8b4e08           MOV CX,word ptr [BP + 0x8]
1010:80a3  81c39c02         ADD BX,0x29c
1010:80a7  1e               PUSH DS
1010:80a8  8bf3             MOV SI,BX
1010:80aa  8ed9             MOV DS,CX
1010:80ac  c47e0a           LES DI,[BP + 0xa]
1010:80af  b9ffff           MOV CX,0xffff
1010:80b2  33c0             XOR AX,AX
1010:80b4  f2ae             SCASB.REPNE ES:DI
1010:80b6  f7d1             NOT CX
1010:80b8  2bf9             SUB DI,CX
1010:80ba  87fe             XCHG SI,DI
1010:80bc  1e               PUSH DS
1010:80bd  06               PUSH ES
1010:80be  1f               POP DS
1010:80bf  07               POP ES
1010:80c0  d1e9             SHR CX,0x1
1010:80c2  f3a5             MOVSW.REP ES:DI,SI
1010:80c4  13c9             ADC CX,CX
1010:80c6  f3a4             MOVSB.REP ES:DI,SI
1010:80c8  1f               POP DS
1010:80c9  b001             MOV AL,0x1
1010:80cb  5e               POP SI
1010:80cc  5f               POP DI
1010:80cd  c9               LEAVE
1010:80ce  ca0800           RETF 0x8

; ==== config_SetPath320 ====
1010:80d2  55               PUSH BP
1010:80d3  8bec             MOV BP,SP
1010:80d5  57               PUSH DI
1010:80d6  56               PUSH SI
1010:80d7  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:80da  8b4e08           MOV CX,word ptr [BP + 0x8]
1010:80dd  81c32003         ADD BX,0x320
1010:80e1  1e               PUSH DS
1010:80e2  8bf3             MOV SI,BX
1010:80e4  8ed9             MOV DS,CX
1010:80e6  c47e0a           LES DI,[BP + 0xa]
1010:80e9  b9ffff           MOV CX,0xffff
1010:80ec  33c0             XOR AX,AX
1010:80ee  f2ae             SCASB.REPNE ES:DI
1010:80f0  f7d1             NOT CX
1010:80f2  2bf9             SUB DI,CX
1010:80f4  87fe             XCHG SI,DI
1010:80f6  1e               PUSH DS
1010:80f7  06               PUSH ES
1010:80f8  1f               POP DS
1010:80f9  07               POP ES
1010:80fa  d1e9             SHR CX,0x1
1010:80fc  f3a5             MOVSW.REP ES:DI,SI
1010:80fe  13c9             ADC CX,CX
1010:8100  f3a4             MOVSB.REP ES:DI,SI
1010:8102  1f               POP DS
1010:8103  b001             MOV AL,0x1
1010:8105  5e               POP SI
1010:8106  5f               POP DI
1010:8107  c9               LEAVE
1010:8108  ca0800           RETF 0x8

; ==== take_SetFlag5b4 ====
1010:810c  55               PUSH BP
1010:810d  8bec             MOV BP,SP
1010:810f  8a460a           MOV AL,byte ptr [BP + 0xa]
1010:8112  c45e06           LES BX,[BP + 0x6]
1010:8115  268887b405       MOV byte ptr ES:[BX + 0x5b4],AL
1010:811a  b001             MOV AL,0x1
1010:811c  c9               LEAVE
1010:811d  ca0600           RETF 0x6

; ==== take_SetFlag5b5 ====
1010:8120  55               PUSH BP
1010:8121  8bec             MOV BP,SP
1010:8123  8a460a           MOV AL,byte ptr [BP + 0xa]
1010:8126  c45e06           LES BX,[BP + 0x6]
1010:8129  268887b505       MOV byte ptr ES:[BX + 0x5b5],AL
1010:812e  b001             MOV AL,0x1
1010:8130  c9               LEAVE
1010:8131  ca0600           RETF 0x6

; ==== config_SetPathD ====
1010:8134  55               PUSH BP
1010:8135  8bec             MOV BP,SP
1010:8137  57               PUSH DI
1010:8138  56               PUSH SI
1010:8139  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:813c  8b4e08           MOV CX,word ptr [BP + 0x8]
1010:813f  83c308           ADD BX,0x8
1010:8142  1e               PUSH DS
1010:8143  8bf3             MOV SI,BX
1010:8145  8ed9             MOV DS,CX
1010:8147  c47e0a           LES DI,[BP + 0xa]
1010:814a  b9ffff           MOV CX,0xffff
1010:814d  33c0             XOR AX,AX
1010:814f  f2ae             SCASB.REPNE ES:DI
1010:8151  f7d1             NOT CX
1010:8153  2bf9             SUB DI,CX
1010:8155  87fe             XCHG SI,DI
1010:8157  1e               PUSH DS
1010:8158  06               PUSH ES
1010:8159  1f               POP DS
1010:815a  07               POP ES
1010:815b  d1e9             SHR CX,0x1
1010:815d  f3a5             MOVSW.REP ES:DI,SI
1010:815f  13c9             ADC CX,CX
1010:8161  f3a4             MOVSB.REP ES:DI,SI
1010:8163  1f               POP DS
1010:8164  b001             MOV AL,0x1
1010:8166  5e               POP SI
1010:8167  5f               POP DI
1010:8168  c9               LEAVE
1010:8169  ca0800           RETF 0x8

; ==== config_SetPath29cB ====
1010:816c  55               PUSH BP
1010:816d  8bec             MOV BP,SP
1010:816f  57               PUSH DI
1010:8170  56               PUSH SI
1010:8171  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:8174  8b4e08           MOV CX,word ptr [BP + 0x8]
1010:8177  81c39c02         ADD BX,0x29c
1010:817b  8bfb             MOV DI,BX
1010:817d  8ec1             MOV ES,CX
1010:817f  1e               PUSH DS
1010:8180  c5760a           LDS SI,[BP + 0xa]
1010:8183  b9ffff           MOV CX,0xffff
1010:8186  33c0             XOR AX,AX
1010:8188  f2ae             SCASB.REPNE ES:DI
1010:818a  f7d1             NOT CX
1010:818c  2bf9             SUB DI,CX
1010:818e  87fe             XCHG SI,DI
1010:8190  1e               PUSH DS
1010:8191  06               PUSH ES
1010:8192  1f               POP DS
1010:8193  07               POP ES
1010:8194  d1e9             SHR CX,0x1
1010:8196  f3a5             MOVSW.REP ES:DI,SI
1010:8198  13c9             ADC CX,CX
1010:819a  f3a4             MOVSB.REP ES:DI,SI
1010:819c  1f               POP DS
1010:819d  b001             MOV AL,0x1
1010:819f  5e               POP SI
1010:81a0  5f               POP DI
1010:81a1  c9               LEAVE
1010:81a2  ca0800           RETF 0x8

; ==== config_SetPath08c ====
1010:81a6  55               PUSH BP
1010:81a7  8bec             MOV BP,SP
1010:81a9  57               PUSH DI
1010:81aa  56               PUSH SI
1010:81ab  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:81ae  8b4e08           MOV CX,word ptr [BP + 0x8]
1010:81b1  81c38c00         ADD BX,0x8c
1010:81b5  1e               PUSH DS
1010:81b6  8bf3             MOV SI,BX
1010:81b8  8ed9             MOV DS,CX
1010:81ba  c47e0a           LES DI,[BP + 0xa]
1010:81bd  b9ffff           MOV CX,0xffff
1010:81c0  33c0             XOR AX,AX
1010:81c2  f2ae             SCASB.REPNE ES:DI
1010:81c4  f7d1             NOT CX
1010:81c6  2bf9             SUB DI,CX
1010:81c8  87fe             XCHG SI,DI
1010:81ca  1e               PUSH DS
1010:81cb  06               PUSH ES
1010:81cc  1f               POP DS
1010:81cd  07               POP ES
1010:81ce  d1e9             SHR CX,0x1
1010:81d0  f3a5             MOVSW.REP ES:DI,SI
1010:81d2  13c9             ADC CX,CX
1010:81d4  f3a4             MOVSB.REP ES:DI,SI
1010:81d6  1f               POP DS
1010:81d7  b001             MOV AL,0x1
1010:81d9  5e               POP SI
1010:81da  5f               POP DI
1010:81db  c9               LEAVE
1010:81dc  ca0800           RETF 0x8

; ==== config_SetPath08cB ====
1010:81e0  55               PUSH BP
1010:81e1  8bec             MOV BP,SP
1010:81e3  57               PUSH DI
1010:81e4  56               PUSH SI
1010:81e5  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:81e8  8b4e08           MOV CX,word ptr [BP + 0x8]
1010:81eb  81c38c00         ADD BX,0x8c
1010:81ef  8bfb             MOV DI,BX
1010:81f1  8ec1             MOV ES,CX
1010:81f3  1e               PUSH DS
1010:81f4  c5760a           LDS SI,[BP + 0xa]
1010:81f7  b9ffff           MOV CX,0xffff
1010:81fa  33c0             XOR AX,AX
1010:81fc  f2ae             SCASB.REPNE ES:DI
1010:81fe  f7d1             NOT CX
1010:8200  2bf9             SUB DI,CX
1010:8202  87fe             XCHG SI,DI
1010:8204  1e               PUSH DS
1010:8205  06               PUSH ES
1010:8206  1f               POP DS
1010:8207  07               POP ES
1010:8208  d1e9             SHR CX,0x1
1010:820a  f3a5             MOVSW.REP ES:DI,SI
1010:820c  13c9             ADC CX,CX
1010:820e  f3a4             MOVSB.REP ES:DI,SI
1010:8210  1f               POP DS
1010:8211  b001             MOV AL,0x1
1010:8213  5e               POP SI
1010:8214  5f               POP DI
1010:8215  c9               LEAVE
1010:8216  ca0800           RETF 0x8

; ==== video_PlayAvi ====
1010:821a  c8860000         ENTER 0x86,0x0
1010:821e  57               PUSH DI
1010:821f  56               PUSH SI
1010:8220  66ff760a         PUSH dword ptr [BP + 0xa]
1010:8224  66ff7606         PUSH dword ptr [BP + 0x6]
1010:8228  9ae0851010       CALLF 0x1010:85e0
1010:822d  3c06             CMP AL,0x6
1010:822f  7555             JNZ 0x1010:8286
1010:8231  c45e06           LES BX,[BP + 0x6]
1010:8234  26c41f           LES BX,ES:[BX]
1010:8237  6626ff7708       PUSH dword ptr ES:[BX + 0x8]
1010:823c  9a78241010       CALLF 0x1010:2478
1010:8241  3c02             CMP AL,0x2
1010:8243  750d             JNZ 0x1010:8252
1010:8245  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:8248  8b4e08           MOV CX,word ptr [BP + 0x8]
1010:824b  81c38c00         ADD BX,0x8c
1010:824f  eb0b             JMP 0x1010:825c
LAB_1010_8252:
1010:8252  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:8255  8b4e08           MOV CX,word ptr [BP + 0x8]
1010:8258  81c39c02         ADD BX,0x29c
LAB_1010_825c:
1010:825c  8bfb             MOV DI,BX
1010:825e  8ec1             MOV ES,CX
1010:8260  1e               PUSH DS
1010:8261  c5760e           LDS SI,[BP + 0xe]
1010:8264  b9ffff           MOV CX,0xffff
1010:8267  33c0             XOR AX,AX
1010:8269  f2ae             SCASB.REPNE ES:DI
1010:826b  f7d1             NOT CX
1010:826d  2bf9             SUB DI,CX
1010:826f  87fe             XCHG SI,DI
1010:8271  1e               PUSH DS
1010:8272  06               PUSH ES
1010:8273  1f               POP DS
1010:8274  07               POP ES
LAB_1010_8275:
1010:8275  d1e9             SHR CX,0x1
1010:8277  f3a5             MOVSW.REP ES:DI,SI
1010:8279  13c9             ADC CX,CX
1010:827b  f3a4             MOVSB.REP ES:DI,SI
1010:827d  1f               POP DS
LAB_1010_827e:
1010:827e  b001             MOV AL,0x1
1010:8280  5e               POP SI
1010:8281  5f               POP DI
1010:8282  c9               LEAVE
1010:8283  ca0c00           RETF 0xc
LAB_1010_8286:
1010:8286  8e4608           MOV ES,word ptr [BP + 0x8]
1010:8289  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:828c  2680bfb40504     CMP byte ptr ES:[BX + 0x5b4],0x4
1010:8292  0f85aa00         JNZ 0x1010:8340
1010:8296  2680bfb50501     CMP byte ptr ES:[BX + 0x5b5],0x1
1010:829c  0f85de00         JNZ 0x1010:837e
1010:82a0  81c39c02         ADD BX,0x29c
1010:82a4  8bfb             MOV DI,BX
1010:82a6  8db67aff         LEA SI,[BP + 0xff7a]
1010:82aa  1e               PUSH DS
1010:82ab  b9ffff           MOV CX,0xffff
1010:82ae  33c0             XOR AX,AX
1010:82b0  f2ae             SCASB.REPNE ES:DI
1010:82b2  f7d1             NOT CX
1010:82b4  2bf9             SUB DI,CX
1010:82b6  87fe             XCHG SI,DI
1010:82b8  1e               PUSH DS
1010:82b9  06               PUSH ES
1010:82ba  1f               POP DS
1010:82bb  07               POP ES
1010:82bc  d1e9             SHR CX,0x1
1010:82be  f3a5             MOVSW.REP ES:DI,SI
1010:82c0  13c9             ADC CX,CX
1010:82c2  f3a4             MOVSB.REP ES:DI,SI
1010:82c4  1f               POP DS
1010:82c5  bbac39           MOV BX,0x39ac
1010:82c8  b80810           MOV AX,0x1008
1010:82cb  8bfb             MOV DI,BX
1010:82cd  8db67aff         LEA SI,[BP + 0xff7a]
1010:82d1  8ec0             MOV ES,AX
1010:82d3  1e               PUSH DS
1010:82d4  b9ffff           MOV CX,0xffff
1010:82d7  33c0             XOR AX,AX
1010:82d9  f2ae             SCASB.REPNE ES:DI
1010:82db  f7d1             NOT CX
1010:82dd  2bf9             SUB DI,CX
1010:82df  51               PUSH CX
1010:82e0  87fe             XCHG SI,DI
1010:82e2  1e               PUSH DS
1010:82e3  06               PUSH ES
1010:82e4  1f               POP DS
1010:82e5  07               POP ES
1010:82e6  b9ffff           MOV CX,0xffff
1010:82e9  f2ae             SCASB.REPNE ES:DI
1010:82eb  4f               DEC DI
1010:82ec  59               POP CX
1010:82ed  d1e9             SHR CX,0x1
1010:82ef  f3a5             MOVSW.REP ES:DI,SI
1010:82f1  13c9             ADC CX,CX
1010:82f3  f3a4             MOVSB.REP ES:DI,SI
1010:82f5  1f               POP DS
1010:82f6  8db67aff         LEA SI,[BP + 0xff7a]
1010:82fa  1e               PUSH DS
1010:82fb  c47e0a           LES DI,[BP + 0xa]
1010:82fe  b9ffff           MOV CX,0xffff
1010:8301  f2ae             SCASB.REPNE ES:DI
1010:8303  f7d1             NOT CX
1010:8305  2bf9             SUB DI,CX
1010:8307  8bd9             MOV BX,CX
1010:8309  87fe             XCHG SI,DI
1010:830b  1e               PUSH DS
1010:830c  06               PUSH ES
1010:830d  1f               POP DS
1010:830e  07               POP ES
1010:830f  b9ffff           MOV CX,0xffff
1010:8312  f2ae             SCASB.REPNE ES:DI
1010:8314  4f               DEC DI
1010:8315  8bcb             MOV CX,BX
1010:8317  d1e9             SHR CX,0x1
1010:8319  f3a5             MOVSW.REP ES:DI,SI
1010:831b  13c9             ADC CX,CX
1010:831d  f3a4             MOVSB.REP ES:DI,SI
1010:831f  1f               POP DS
1010:8320  8d867aff         LEA AX,[BP + 0xff7a]
1010:8324  16               PUSH SS
1010:8325  50               PUSH AX
1010:8326  6a40             PUSH 0x40
1010:8328  9a5800f012       CALLF 0x12f0:0058
1010:832d  8946fe           MOV word ptr [BP + -0x2],AX
1010:8330  40               INC AX
1010:8331  7435             JZ 0x1010:8368
1010:8333  ff76fe           PUSH word ptr [BP + -0x2]
1010:8336  9a5400f012       CALLF 0x12f0:0054
1010:833b  be0100           MOV SI,0x1
1010:833e  eb2a             JMP 0x1010:836a
LAB_1010_8340:
1010:8340  8bf3             MOV SI,BX
LAB_1010_8342:
1010:8342  2680bcb40503     CMP byte ptr ES:[SI + 0x5b4],0x3
1010:8348  0f858c02         JNZ 0x1010:85d8
1010:834c  66ff760a         PUSH dword ptr [BP + 0xa]
1010:8350  06               PUSH ES
1010:8351  56               PUSH SI
1010:8352  9ae0851010       CALLF 0x1010:85e0
1010:8357  2ae4             SUB AH,AH
1010:8359  0bc0             OR AX,AX
1010:835b  0f842501         JZ 0x1010:8484
1010:835f  48               DEC AX
1010:8360  0f84da01         JZ 0x1010:853e
1010:8364  e97102           JMP 0x1010:85d8
LAB_1010_8368:
1010:8368  33f6             XOR SI,SI
LAB_1010_836a:
1010:836a  0bf6             OR SI,SI
1010:836c  0f846802         JZ 0x1010:85d8
LAB_1010_8370:
1010:8370  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:8373  8b4e08           MOV CX,word ptr [BP + 0x8]
1010:8376  81c39c02         ADD BX,0x29c
1010:837a  e91902           JMP 0x1010:8596
LAB_1010_837e:
1010:837e  8bf3             MOV SI,BX
1010:8380  2680bcb50502     CMP byte ptr ES:[SI + 0x5b5],0x2
1010:8386  75ba             JNZ 0x1010:8342
1010:8388  66ff760a         PUSH dword ptr [BP + 0xa]
1010:838c  06               PUSH ES
1010:838d  53               PUSH BX
1010:838e  9ae0851010       CALLF 0x1010:85e0
1010:8393  2ae4             SUB AH,AH
1010:8395  0bc0             OR AX,AX
1010:8397  740d             JZ 0x1010:83a6
1010:8399  48               DEC AX
1010:839a  7418             JZ 0x1010:83b4
1010:839c  48               DEC AX
1010:839d  7423             JZ 0x1010:83c2
1010:839f  48               DEC AX
1010:83a0  742e             JZ 0x1010:83d0
1010:83a2  e93302           JMP 0x1010:85d8
LAB_1010_83a6:
1010:83a6  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:83a9  8b4e08           MOV CX,word ptr [BP + 0x8]
1010:83ac  81c31802         ADD BX,0x218
1010:83b0  e9e301           JMP 0x1010:8596
LAB_1010_83b4:
1010:83b4  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:83b7  8b4e08           MOV CX,word ptr [BP + 0x8]
1010:83ba  81c39401         ADD BX,0x194
1010:83be  e9d501           JMP 0x1010:8596
LAB_1010_83c2:
1010:83c2  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:83c5  8b4e08           MOV CX,word ptr [BP + 0x8]
1010:83c8  81c31001         ADD BX,0x110
1010:83cc  e98dfe           JMP 0x1010:825c
LAB_1010_83d0:
1010:83d0  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:83d3  8b4e08           MOV CX,word ptr [BP + 0x8]
1010:83d6  81c39c02         ADD BX,0x29c
1010:83da  8bfb             MOV DI,BX
1010:83dc  8db67aff         LEA SI,[BP + 0xff7a]
1010:83e0  8ec1             MOV ES,CX
1010:83e2  1e               PUSH DS
1010:83e3  b9ffff           MOV CX,0xffff
1010:83e6  33c0             XOR AX,AX
1010:83e8  f2ae             SCASB.REPNE ES:DI
1010:83ea  f7d1             NOT CX
1010:83ec  2bf9             SUB DI,CX
1010:83ee  87fe             XCHG SI,DI
1010:83f0  1e               PUSH DS
1010:83f1  06               PUSH ES
1010:83f2  1f               POP DS
1010:83f3  07               POP ES
1010:83f4  d1e9             SHR CX,0x1
1010:83f6  f3a5             MOVSW.REP ES:DI,SI
1010:83f8  13c9             ADC CX,CX
1010:83fa  f3a4             MOVSB.REP ES:DI,SI
1010:83fc  1f               POP DS
1010:83fd  bbac39           MOV BX,0x39ac
1010:8400  b80810           MOV AX,0x1008
1010:8403  8bfb             MOV DI,BX
1010:8405  8db67aff         LEA SI,[BP + 0xff7a]
1010:8409  8ec0             MOV ES,AX
1010:840b  1e               PUSH DS
1010:840c  b9ffff           MOV CX,0xffff
1010:840f  33c0             XOR AX,AX
1010:8411  f2ae             SCASB.REPNE ES:DI
1010:8413  f7d1             NOT CX
1010:8415  2bf9             SUB DI,CX
1010:8417  51               PUSH CX
1010:8418  87fe             XCHG SI,DI
1010:841a  1e               PUSH DS
1010:841b  06               PUSH ES
1010:841c  1f               POP DS
1010:841d  07               POP ES
1010:841e  b9ffff           MOV CX,0xffff
1010:8421  f2ae             SCASB.REPNE ES:DI
1010:8423  4f               DEC DI
1010:8424  59               POP CX
1010:8425  d1e9             SHR CX,0x1
1010:8427  f3a5             MOVSW.REP ES:DI,SI
1010:8429  13c9             ADC CX,CX
1010:842b  f3a4             MOVSB.REP ES:DI,SI
1010:842d  1f               POP DS
1010:842e  8db67aff         LEA SI,[BP + 0xff7a]
1010:8432  1e               PUSH DS
1010:8433  c47e0a           LES DI,[BP + 0xa]
1010:8436  b9ffff           MOV CX,0xffff
1010:8439  f2ae             SCASB.REPNE ES:DI
1010:843b  f7d1             NOT CX
1010:843d  2bf9             SUB DI,CX
1010:843f  8bd9             MOV BX,CX
1010:8441  87fe             XCHG SI,DI
1010:8443  1e               PUSH DS
1010:8444  06               PUSH ES
1010:8445  1f               POP DS
1010:8446  07               POP ES
1010:8447  b9ffff           MOV CX,0xffff
1010:844a  f2ae             SCASB.REPNE ES:DI
1010:844c  4f               DEC DI
1010:844d  8bcb             MOV CX,BX
1010:844f  d1e9             SHR CX,0x1
1010:8451  f3a5             MOVSW.REP ES:DI,SI
1010:8453  13c9             ADC CX,CX
1010:8455  f3a4             MOVSB.REP ES:DI,SI
1010:8457  1f               POP DS
1010:8458  8d867aff         LEA AX,[BP + 0xff7a]
1010:845c  16               PUSH SS
1010:845d  50               PUSH AX
1010:845e  6a40             PUSH 0x40
1010:8460  9a5800f012       CALLF 0x12f0:0058
1010:8465  8946fe           MOV word ptr [BP + -0x2],AX
1010:8468  40               INC AX
1010:8469  740d             JZ 0x1010:8478
1010:846b  ff76fe           PUSH word ptr [BP + -0x2]
1010:846e  9a5400f012       CALLF 0x12f0:0054
1010:8473  be0100           MOV SI,0x1
1010:8476  eb02             JMP 0x1010:847a
LAB_1010_8478:
1010:8478  33f6             XOR SI,SI
LAB_1010_847a:
1010:847a  0bf6             OR SI,SI
1010:847c  0f85f0fe         JNZ 0x1010:8370
1010:8480  e95501           JMP 0x1010:85d8
LAB_1010_8484:
1010:8484  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:8487  8b4e08           MOV CX,word ptr [BP + 0x8]
1010:848a  81c3a403         ADD BX,0x3a4
1010:848e  8bd1             MOV DX,CX
1010:8490  8bfb             MOV DI,BX
1010:8492  8ec1             MOV ES,CX
1010:8494  1e               PUSH DS
1010:8495  c5760e           LDS SI,[BP + 0xe]
1010:8498  b9ffff           MOV CX,0xffff
1010:849b  33c0             XOR AX,AX
1010:849d  f2ae             SCASB.REPNE ES:DI
1010:849f  f7d1             NOT CX
1010:84a1  2bf9             SUB DI,CX
1010:84a3  87fe             XCHG SI,DI
1010:84a5  1e               PUSH DS
1010:84a6  06               PUSH ES
1010:84a7  1f               POP DS
1010:84a8  07               POP ES
1010:84a9  d1e9             SHR CX,0x1
1010:84ab  f3a5             MOVSW.REP ES:DI,SI
1010:84ad  13c9             ADC CX,CX
1010:84af  f3a4             MOVSB.REP ES:DI,SI
1010:84b1  1f               POP DS
1010:84b2  c45e06           LES BX,[BP + 0x6]
1010:84b5  263887ac04       CMP byte ptr ES:[BX + 0x4ac],AL
1010:84ba  0f84c0fd         JZ 0x1010:827e
1010:84be  6a3a             PUSH 0x3a
1010:84c0  8d87ac04         LEA AX,[BX + 0x4ac]
1010:84c4  52               PUSH DX
1010:84c5  50               PUSH AX
1010:84c6  9a20120010       CALLF 0x1000:1220
1010:84cb  83c406           ADD SP,0x6
1010:84ce  0bd0             OR DX,AX
1010:84d0  740e             JZ 0x1010:84e0
1010:84d2  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:84d5  8b4e08           MOV CX,word ptr [BP + 0x8]
1010:84d8  81c3ac04         ADD BX,0x4ac
1010:84dc  e9b700           JMP 0x1010:8596
LAB_1010_84e0:
1010:84e0  bbac39           MOV BX,0x39ac
1010:84e3  b80810           MOV AX,0x1008
1010:84e6  8bfb             MOV DI,BX
1010:84e8  8ec0             MOV ES,AX
1010:84ea  1e               PUSH DS
1010:84eb  c5760e           LDS SI,[BP + 0xe]
1010:84ee  b9ffff           MOV CX,0xffff
1010:84f1  33c0             XOR AX,AX
1010:84f3  f2ae             SCASB.REPNE ES:DI
1010:84f5  f7d1             NOT CX
1010:84f7  2bf9             SUB DI,CX
1010:84f9  51               PUSH CX
1010:84fa  87fe             XCHG SI,DI
1010:84fc  1e               PUSH DS
1010:84fd  06               PUSH ES
1010:84fe  1f               POP DS
1010:84ff  07               POP ES
1010:8500  b9ffff           MOV CX,0xffff
1010:8503  f2ae             SCASB.REPNE ES:DI
1010:8505  4f               DEC DI
1010:8506  59               POP CX
1010:8507  d1e9             SHR CX,0x1
1010:8509  f3a5             MOVSW.REP ES:DI,SI
1010:850b  13c9             ADC CX,CX
1010:850d  f3a4             MOVSB.REP ES:DI,SI
1010:850f  1f               POP DS
1010:8510  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:8513  8b4e08           MOV CX,word ptr [BP + 0x8]
1010:8516  81c3ac04         ADD BX,0x4ac
LAB_1010_851a:
1010:851a  8bfb             MOV DI,BX
1010:851c  8ec1             MOV ES,CX
1010:851e  1e               PUSH DS
1010:851f  c5760e           LDS SI,[BP + 0xe]
1010:8522  b9ffff           MOV CX,0xffff
1010:8525  f2ae             SCASB.REPNE ES:DI
1010:8527  f7d1             NOT CX
1010:8529  2bf9             SUB DI,CX
1010:852b  8bd9             MOV BX,CX
1010:852d  87fe             XCHG SI,DI
1010:852f  1e               PUSH DS
1010:8530  06               PUSH ES
1010:8531  1f               POP DS
1010:8532  07               POP ES
1010:8533  b9ffff           MOV CX,0xffff
1010:8536  f2ae             SCASB.REPNE ES:DI
1010:8538  4f               DEC DI
1010:8539  8bcb             MOV CX,BX
1010:853b  e937fd           JMP 0x1010:8275
LAB_1010_853e:
1010:853e  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:8541  8b4e08           MOV CX,word ptr [BP + 0x8]
1010:8544  81c32003         ADD BX,0x320
1010:8548  8bd1             MOV DX,CX
1010:854a  8bfb             MOV DI,BX
1010:854c  8ec1             MOV ES,CX
1010:854e  1e               PUSH DS
1010:854f  c5760e           LDS SI,[BP + 0xe]
1010:8552  b9ffff           MOV CX,0xffff
1010:8555  33c0             XOR AX,AX
1010:8557  f2ae             SCASB.REPNE ES:DI
1010:8559  f7d1             NOT CX
1010:855b  2bf9             SUB DI,CX
1010:855d  87fe             XCHG SI,DI
1010:855f  1e               PUSH DS
1010:8560  06               PUSH ES
1010:8561  1f               POP DS
1010:8562  07               POP ES
1010:8563  d1e9             SHR CX,0x1
1010:8565  f3a5             MOVSW.REP ES:DI,SI
1010:8567  13c9             ADC CX,CX
1010:8569  f3a4             MOVSB.REP ES:DI,SI
1010:856b  1f               POP DS
1010:856c  c45e06           LES BX,[BP + 0x6]
1010:856f  2638873005       CMP byte ptr ES:[BX + 0x530],AL
1010:8574  0f8406fd         JZ 0x1010:827e
1010:8578  6a3a             PUSH 0x3a
1010:857a  8d87ac04         LEA AX,[BX + 0x4ac]
1010:857e  52               PUSH DX
1010:857f  50               PUSH AX
1010:8580  9a20120010       CALLF 0x1000:1220
1010:8585  83c406           ADD SP,0x6
1010:8588  0bd0             OR DX,AX
1010:858a  740e             JZ 0x1010:859a
1010:858c  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:858f  8b4e08           MOV CX,word ptr [BP + 0x8]
1010:8592  81c33005         ADD BX,0x530
LAB_1010_8596:
1010:8596  e9c3fc           JMP 0x1010:825c
LAB_1010_859a:
1010:859a  bbac39           MOV BX,0x39ac
1010:859d  b80810           MOV AX,0x1008
1010:85a0  8bfb             MOV DI,BX
1010:85a2  8ec0             MOV ES,AX
1010:85a4  1e               PUSH DS
1010:85a5  c5760e           LDS SI,[BP + 0xe]
1010:85a8  b9ffff           MOV CX,0xffff
1010:85ab  33c0             XOR AX,AX
1010:85ad  f2ae             SCASB.REPNE ES:DI
1010:85af  f7d1             NOT CX
1010:85b1  2bf9             SUB DI,CX
1010:85b3  51               PUSH CX
1010:85b4  87fe             XCHG SI,DI
1010:85b6  1e               PUSH DS
1010:85b7  06               PUSH ES
1010:85b8  1f               POP DS
1010:85b9  07               POP ES
1010:85ba  b9ffff           MOV CX,0xffff
1010:85bd  f2ae             SCASB.REPNE ES:DI
1010:85bf  4f               DEC DI
1010:85c0  59               POP CX
1010:85c1  d1e9             SHR CX,0x1
1010:85c3  f3a5             MOVSW.REP ES:DI,SI
1010:85c5  13c9             ADC CX,CX
1010:85c7  f3a4             MOVSB.REP ES:DI,SI
1010:85c9  1f               POP DS
1010:85ca  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:85cd  8b4e08           MOV CX,word ptr [BP + 0x8]
1010:85d0  81c33005         ADD BX,0x530
1010:85d4  e943ff           JMP 0x1010:851a
LAB_1010_85d8:
1010:85d8  32c0             XOR AL,AL
1010:85da  5e               POP SI
1010:85db  5f               POP DI
1010:85dc  c9               LEAVE
1010:85dd  ca0c00           RETF 0xc

; ==== path_Resolve ====
1010:85e0  c84a0000         ENTER 0x4a,0x0
1010:85e4  57               PUSH DI
1010:85e5  56               PUSH SI
1010:85e6  c746ba986d       MOV word ptr [BP + -0x46],0x6d98
1010:85eb  c746bc1010       MOV word ptr [BP + -0x44],0x1010
1010:85f0  c746be9c6d       MOV word ptr [BP + -0x42],0x6d9c
1010:85f5  c746c01010       MOV word ptr [BP + -0x40],0x1010
1010:85fa  c746c26a87       MOV word ptr [BP + -0x3e],0x876a
1010:85ff  c746c41010       MOV word ptr [BP + -0x3c],0x1010
1010:8604  c746c6a46d       MOV word ptr [BP + -0x3a],0x6da4
1010:8609  c746c81010       MOV word ptr [BP + -0x38],0x1010
1010:860e  c746ca6e87       MOV word ptr [BP + -0x36],0x876e
1010:8613  c746cc1010       MOV word ptr [BP + -0x34],0x1010
1010:8618  c746ce7287       MOV word ptr [BP + -0x32],0x8772
1010:861d  c746d01010       MOV word ptr [BP + -0x30],0x1010
1010:8622  c746d27687       MOV word ptr [BP + -0x2e],0x8776
1010:8627  c746d41010       MOV word ptr [BP + -0x2c],0x1010
1010:862c  c746d67a87       MOV word ptr [BP + -0x2a],0x877a
1010:8631  c746d81010       MOV word ptr [BP + -0x28],0x1010
1010:8636  c746da7e87       MOV word ptr [BP + -0x26],0x877e
1010:863b  c746dc1010       MOV word ptr [BP + -0x24],0x1010
1010:8640  c746de8287       MOV word ptr [BP + -0x22],0x8782
1010:8645  c746e01010       MOV word ptr [BP + -0x20],0x1010
1010:864a  c746e28687       MOV word ptr [BP + -0x1e],0x8786
1010:864f  c746e41010       MOV word ptr [BP + -0x1c],0x1010
1010:8654  662bc0           SUB EAX,EAX
1010:8657  668946e6         MOV dword ptr [BP + -0x1a],EAX
1010:865b  8846f7           MOV byte ptr [BP + -0x9],AL
1010:865e  8846ea           MOV byte ptr [BP + -0x16],AL
1010:8661  8846eb           MOV byte ptr [BP + -0x15],AL
1010:8664  8846ec           MOV byte ptr [BP + -0x14],AL
1010:8667  8846ed           MOV byte ptr [BP + -0x13],AL
1010:866a  c646ee01         MOV byte ptr [BP + -0x12],0x1
1010:866e  c646ef02         MOV byte ptr [BP + -0x11],0x2
1010:8672  c646f003         MOV byte ptr [BP + -0x10],0x3
1010:8676  c646f104         MOV byte ptr [BP + -0xf],0x4
1010:867a  c646f205         MOV byte ptr [BP + -0xe],0x5
1010:867e  c646f306         MOV byte ptr [BP + -0xd],0x6
1010:8682  c646f407         MOV byte ptr [BP + -0xc],0x7
1010:8686  c646f508         MOV byte ptr [BP + -0xb],0x8
1010:868a  6a2e             PUSH 0x2e
1010:868c  66ff760a         PUSH dword ptr [BP + 0xa]
1010:8690  9afe120010       CALLF 0x1000:12fe
1010:8695  83c406           ADD SP,0x6
1010:8698  8bf8             MOV DI,AX
1010:869a  8956fa           MOV word ptr [BP + -0x6],DX
1010:869d  0bd0             OR DX,AX
1010:869f  7509             JNZ 0x1010:86aa
1010:86a1  b008             MOV AL,0x8
1010:86a3  5e               POP SI
1010:86a4  5f               POP DI
1010:86a5  c9               LEAVE
1010:86a6  ca0800           RETF 0x8
LAB_1010_86aa:
1010:86aa  8e5efa           MOV DS,word ptr [BP + -0x6]
1010:86ad  8a4501           MOV AL,byte ptr [DI + 0x1]
1010:86b0  98               CBW
1010:86b1  8bd8             MOV BX,AX
1010:86b3  36f687870a04     TEST byte ptr SS:[BX + 0xa87],0x4
1010:86b9  7427             JZ 0x1010:86e2
1010:86bb  8a4502           MOV AL,byte ptr [DI + 0x2]
1010:86be  98               CBW
1010:86bf  8bd8             MOV BX,AX
1010:86c1  36f687870a04     TEST byte ptr SS:[BX + 0xa87],0x4
1010:86c7  7419             JZ 0x1010:86e2
1010:86c9  8a4503           MOV AL,byte ptr [DI + 0x3]
1010:86cc  98               CBW
1010:86cd  8bd8             MOV BX,AX
1010:86cf  36f687870a04     TEST byte ptr SS:[BX + 0xa87],0x4
1010:86d5  740b             JZ 0x1010:86e2
1010:86d7  32c0             XOR AL,AL
1010:86d9  16               PUSH SS
1010:86da  1f               POP DS
1010:86db  5e               POP SI
1010:86dc  5f               POP DI
1010:86dd  c9               LEAVE
1010:86de  ca0800           RETF 0x8
LAB_1010_86e2:
1010:86e2  8bc7             MOV AX,DI
1010:86e4  8b56fa           MOV DX,word ptr [BP + -0x6]
1010:86e7  40               INC AX
1010:86e8  8bf8             MOV DI,AX
1010:86ea  8bf0             MOV SI,AX
1010:86ec  8956fe           MOV word ptr [BP + -0x2],DX
1010:86ef  8ec2             MOV ES,DX
1010:86f1  8bd8             MOV BX,AX
1010:86f3  26803f00         CMP byte ptr ES:[BX],0x0
1010:86f7  741b             JZ 0x1010:8714
1010:86f9  8946f8           MOV word ptr [BP + -0x8],AX
1010:86fc  8eda             MOV DS,DX
LAB_1010_86fe:
1010:86fe  8a04             MOV AL,byte ptr [SI]
1010:8700  98               CBW
1010:8701  8bd8             MOV BX,AX
1010:8703  36f687870a02     TEST byte ptr SS:[BX + 0xa87],0x2
1010:8709  7403             JZ 0x1010:870e
1010:870b  802c20           SUB byte ptr [SI],0x20
LAB_1010_870e:
1010:870e  46               INC SI
1010:870f  803c00           CMP byte ptr [SI],0x0
1010:8712  75ea             JNZ 0x1010:86fe
LAB_1010_8714:
1010:8714  16               PUSH SS
1010:8715  1f               POP DS
1010:8716  668b46ba         MOV EAX,dword ptr [BP + -0x46]
1010:871a  668946b6         MOV dword ptr [BP + -0x4a],EAX
1010:871e  660bc0           OR EAX,EAX
1010:8721  7433             JZ 0x1010:8756
1010:8723  897ef8           MOV word ptr [BP + -0x8],DI
LAB_1010_8726:
1010:8726  6a02             PUSH 0x2
1010:8728  ff76b8           PUSH word ptr [BP + -0x48]
1010:872b  50               PUSH AX
1010:872c  ff76fa           PUSH word ptr [BP + -0x6]
1010:872f  57               PUSH DI
1010:8730  9a32130010       CALLF 0x1000:1332
1010:8735  83c40a           ADD SP,0xa
1010:8738  0bc0             OR AX,AX
1010:873a  741a             JZ 0x1010:8756
1010:873c  fe46f7           INC byte ptr [BP + -0x9]
1010:873f  8a46f7           MOV AL,byte ptr [BP + -0x9]
1010:8742  2ae4             SUB AH,AH
1010:8744  8bf0             MOV SI,AX
1010:8746  c1e602           SHL SI,0x2
1010:8749  668b42ba         MOV EAX,dword ptr [BP + SI + -0x46]
1010:874d  668946b6         MOV dword ptr [BP + -0x4a],EAX
1010:8751  660bc0           OR EAX,EAX
1010:8754  75d0             JNZ 0x1010:8726
LAB_1010_8756:
1010:8756  8b76f7           MOV SI,word ptr [BP + -0x9]
1010:8759  81e6ff00         AND SI,0xff
1010:875d  8a42ea           MOV AL,byte ptr [BP + SI + -0x16]
1010:8760  5e               POP SI
1010:8761  5f               POP DI
1010:8762  c9               LEAVE
1010:8763  ca0800           RETF 0x8

; ==== ref_ctor ====
1010:878a  55               PUSH BP
1010:878b  8bec             MOV BP,SP
1010:878d  c45e06           LES BX,[BP + 0x6]
1010:8790  662bc0           SUB EAX,EAX
1010:8793  6626894704       MOV dword ptr ES:[BX + 0x4],EAX
1010:8798  66268907         MOV dword ptr ES:[BX],EAX
1010:879c  8bc3             MOV AX,BX
1010:879e  8cc2             MOV DX,ES
1010:87a0  c9               LEAVE
1010:87a1  ca0400           RETF 0x4

; ==== ref_Clear ====
1010:87a4  55               PUSH BP
1010:87a5  8bec             MOV BP,SP
1010:87a7  c45e06           LES BX,[BP + 0x6]
1010:87aa  662bc0           SUB EAX,EAX
1010:87ad  6626894704       MOV dword ptr ES:[BX + 0x4],EAX
1010:87b2  66268907         MOV dword ptr ES:[BX],EAX
1010:87b6  c9               LEAVE
1010:87b7  ca0400           RETF 0x4

; ==== ref_SetSecond ====
1010:87ba  55               PUSH BP
1010:87bb  8bec             MOV BP,SP
1010:87bd  c45e06           LES BX,[BP + 0x6]
1010:87c0  668b460a         MOV EAX,dword ptr [BP + 0xa]
1010:87c4  6626894704       MOV dword ptr ES:[BX + 0x4],EAX
1010:87c9  6626c70700000000 MOV dword ptr ES:[BX],0x0
1010:87d1  c9               LEAVE
1010:87d2  ca0800           RETF 0x8

; ==== ref_SetFirst ====
1010:87d6  55               PUSH BP
1010:87d7  8bec             MOV BP,SP
1010:87d9  668b460a         MOV EAX,dword ptr [BP + 0xa]
1010:87dd  c45e06           LES BX,[BP + 0x6]
1010:87e0  66268907         MOV dword ptr ES:[BX],EAX
1010:87e4  c9               LEAVE
1010:87e5  ca0800           RETF 0x8

; ==== ref_SwapSecond ====
1010:87e8  c8040000         ENTER 0x4,0x0
1010:87ec  c45e06           LES BX,[BP + 0x6]
1010:87ef  668b460a         MOV EAX,dword ptr [BP + 0xa]
1010:87f3  66262b4704       SUB EAX,dword ptr ES:[BX + 0x4]
1010:87f8  668946fc         MOV dword ptr [BP + -0x4],EAX
1010:87fc  668b460a         MOV EAX,dword ptr [BP + 0xa]
1010:8800  6626894704       MOV dword ptr ES:[BX + 0x4],EAX
1010:8805  668b46fc         MOV EAX,dword ptr [BP + -0x4]
1010:8809  66260107         ADD dword ptr ES:[BX],EAX
1010:880d  268b07           MOV AX,word ptr ES:[BX]
1010:8810  268b5702         MOV DX,word ptr ES:[BX + 0x2]
1010:8814  c9               LEAVE
1010:8815  ca0800           RETF 0x8

; ==== timer_Ticks60 ====
1010:8818  666a32           PUSH 0x32
1010:881b  9a1c02f012       CALLF 0x12f0:021c
1010:8820  8bc8             MOV CX,AX
1010:8822  8bda             MOV BX,DX
1010:8824  03c0             ADD AX,AX
1010:8826  13d2             ADC DX,DX
1010:8828  03c1             ADD AX,CX
1010:882a  13d3             ADC DX,BX
1010:882c  52               PUSH DX
1010:882d  50               PUSH AX
1010:882e  6658             POP EAX
1010:8830  6659             POP ECX
1010:8832  6633d2           XOR EDX,EDX
1010:8835  66f7f1           DIV ECX
1010:8838  668bd0           MOV EDX,EAX
1010:883b  66c1ea10         SHR EDX,0x10
1010:883f  ca0400           RETF 0x4

; ==== wave_Init ====
1010:8842  c83e0000         ENTER 0x3e,0x0
1010:8846  57               PUSH DI
1010:8847  56               PUSH SI
1010:8848  8b7606           MOV SI,word ptr [BP + 0x6]
1010:884b  668b460a         MOV EAX,dword ptr [BP + 0xa]
1010:884f  8e4608           MOV ES,word ptr [BP + 0x8]
1010:8852  66268904         MOV dword ptr ES:[SI],EAX
1010:8856  26c78482100000   MOV word ptr ES:[SI + 0x1082],0x0
1010:885d  6626c78494100c000600 MOV dword ptr ES:[SI + 0x1094],0x6000c
1010:8867  6a00             PUSH 0x0
1010:8869  8d46c4           LEA AX,[BP + -0x3c]
1010:886c  16               PUSH SS
1010:886d  50               PUSH AX
1010:886e  6a30             PUSH 0x30
1010:8870  9af801f012       CALLF 0x12f0:01f8
1010:8875  f646eac0         TEST byte ptr [BP + -0x16],0xc0
1010:8879  751f             JNZ 0x1010:889a
1010:887b  f646ea30         TEST byte ptr [BP + -0x16],0x30
1010:887f  750d             JNZ 0x1010:888e
1010:8881  8e4608           MOV ES,word ptr [BP + 0x8]
1010:8884  26c78498100000   MOV word ptr ES:[SI + 0x1098],0x0
1010:888b  eb17             JMP 0x1010:88a4
LAB_1010_888e:
1010:888e  8e4608           MOV ES,word ptr [BP + 0x8]
1010:8891  26c78498100800   MOV word ptr ES:[SI + 0x1098],0x8
1010:8898  eb0a             JMP 0x1010:88a4
LAB_1010_889a:
1010:889a  8e4608           MOV ES,word ptr [BP + 0x8]
1010:889d  26c78498101000   MOV word ptr ES:[SI + 0x1098],0x10
LAB_1010_88a4:
1010:88a4  8e4608           MOV ES,word ptr [BP + 0x8]
1010:88a7  26c41c           LES BX,ES:[SI]
1010:88aa  26837f3400       CMP word ptr ES:[BX + 0x34],0x0
1010:88af  740a             JZ 0x1010:88bb
1010:88b1  8e4608           MOV ES,word ptr [BP + 0x8]
1010:88b4  26c78498100800   MOV word ptr ES:[SI + 0x1098],0x8
LAB_1010_88bb:
1010:88bb  33c0             XOR AX,AX
1010:88bd  8e4608           MOV ES,word ptr [BP + 0x8]
1010:88c0  b90300           MOV CX,0x3
1010:88c3  8d7c0e           LEA DI,[SI + 0xe]
1010:88c6  f3ab             STOSW.REP ES:DI
1010:88c8  8bc6             MOV AX,SI
1010:88ca  8cc2             MOV DX,ES
1010:88cc  055600           ADD AX,0x56
1010:88cf  8bc8             MOV CX,AX
1010:88d1  8eda             MOV DS,DX
1010:88d3  8d443e           LEA AX,[SI + 0x3e]
1010:88d6  8bd8             MOV BX,AX
1010:88d8  8c46f8           MOV word ptr [BP + -0x8],ES
1010:88db  c746fa0c00       MOV word ptr [BP + -0x6],0xc
1010:88e0  894efc           MOV word ptr [BP + -0x4],CX
1010:88e3  8bf1             MOV SI,CX
1010:88e5  8b4efa           MOV CX,word ptr [BP + -0x6]
LAB_1010_88e8:
1010:88e8  26c7070000       MOV word ptr ES:[BX],0x0
1010:88ed  662bc0           SUB EAX,EAX
1010:88f0  668904           MOV dword ptr [SI],EAX
1010:88f3  66894430         MOV dword ptr [SI + 0x30],EAX
1010:88f7  83c604           ADD SI,0x4
1010:88fa  83c302           ADD BX,0x2
1010:88fd  49               DEC CX
1010:88fe  75e8             JNZ 0x1010:88e8
1010:8900  16               PUSH SS
1010:8901  1f               POP DS
1010:8902  c746f80100       MOV word ptr [BP + -0x8],0x1
1010:8907  8946fa           MOV word ptr [BP + -0x6],AX
1010:890a  8b7606           MOV SI,word ptr [BP + 0x6]
1010:890d  8bc6             MOV AX,SI
1010:890f  8b5608           MOV DX,word ptr [BP + 0x8]
1010:8912  055600           ADD AX,0x56
1010:8915  8bf8             MOV DI,AX
1010:8917  8956f6           MOV word ptr [BP + -0xa],DX
1010:891a  8d443e           LEA AX,[SI + 0x3e]
1010:891d  8956fe           MOV word ptr [BP + -0x2],DX
1010:8920  8946fc           MOV word ptr [BP + -0x4],AX
1010:8923  8bf0             MOV SI,AX
LAB_1010_8925:
1010:8925  666800000220     PUSH 0x20020000
1010:892b  68b81c           PUSH 0x1cb8
1010:892e  9a1800f012       CALLF 0x12f0:0018
1010:8933  8e46fe           MOV ES,word ptr [BP + -0x2]
1010:8936  268904           MOV word ptr ES:[SI],AX
1010:8939  8e46fe           MOV ES,word ptr [BP + -0x2]
1010:893c  26833c00         CMP word ptr ES:[SI],0x0
1010:8940  741f             JZ 0x1010:8961
1010:8942  26ff34           PUSH word ptr ES:[SI]
1010:8945  9a2400f012       CALLF 0x12f0:0024
1010:894a  8e46f6           MOV ES,word ptr [BP + -0xa]
1010:894d  268905           MOV word ptr ES:[DI],AX
1010:8950  26895502         MOV word ptr ES:[DI + 0x2],DX
1010:8954  8b4ef8           MOV CX,word ptr [BP + -0x8]
1010:8957  8e46f6           MOV ES,word ptr [BP + -0xa]
1010:895a  6626833d00       CMP dword ptr ES:[DI],0x0
1010:895f  7502             JNZ 0x1010:8963
LAB_1010_8961:
1010:8961  33c9             XOR CX,CX
LAB_1010_8963:
1010:8963  0bc9             OR CX,CX
1010:8965  7412             JZ 0x1010:8979
1010:8967  83c704           ADD DI,0x4
1010:896a  83c602           ADD SI,0x2
1010:896d  894ef8           MOV word ptr [BP + -0x8],CX
1010:8970  ff46fa           INC word ptr [BP + -0x6]
1010:8973  837efa0c         CMP word ptr [BP + -0x6],0xc
1010:8977  7cac             JL 0x1010:8925
LAB_1010_8979:
1010:8979  8b7e06           MOV DI,word ptr [BP + 0x6]
1010:897c  0bc9             OR CX,CX
1010:897e  0f858600         JNZ 0x1010:8a08
1010:8982  8bc7             MOV AX,DI
1010:8984  8b5608           MOV DX,word ptr [BP + 0x8]
1010:8987  055600           ADD AX,0x56
1010:898a  8bc8             MOV CX,AX
1010:898c  8956fe           MOV word ptr [BP + -0x2],DX
1010:898f  8d453e           LEA AX,[DI + 0x3e]
1010:8992  8bf0             MOV SI,AX
1010:8994  8956f6           MOV word ptr [BP + -0xa],DX
1010:8997  c746f80c00       MOV word ptr [BP + -0x8],0xc
1010:899c  894efc           MOV word ptr [BP + -0x4],CX
1010:899f  8bf9             MOV DI,CX
LAB_1010_89a1:
1010:89a1  8e46f6           MOV ES,word ptr [BP + -0xa]
1010:89a4  268b04           MOV AX,word ptr ES:[SI]
1010:89a7  8946c2           MOV word ptr [BP + -0x3e],AX
1010:89aa  0bc0             OR AX,AX
1010:89ac  7430             JZ 0x1010:89de
1010:89ae  8e46fe           MOV ES,word ptr [BP + -0x2]
1010:89b1  6626833d00       CMP dword ptr ES:[DI],0x0
1010:89b6  7408             JZ 0x1010:89c0
1010:89b8  ff76c2           PUSH word ptr [BP + -0x3e]
1010:89bb  9a2800f012       CALLF 0x12f0:0028
LAB_1010_89c0:
1010:89c0  8e46f6           MOV ES,word ptr [BP + -0xa]
1010:89c3  26ff34           PUSH word ptr ES:[SI]
1010:89c6  9a2000f012       CALLF 0x12f0:0020
1010:89cb  8e46f6           MOV ES,word ptr [BP + -0xa]
1010:89ce  26c7040000       MOV word ptr ES:[SI],0x0
1010:89d3  8e46fe           MOV ES,word ptr [BP + -0x2]
1010:89d6  6626c70500000000 MOV dword ptr ES:[DI],0x0
LAB_1010_89de:
1010:89de  83c704           ADD DI,0x4
1010:89e1  83c602           ADD SI,0x2
1010:89e4  ff4ef8           DEC word ptr [BP + -0x8]
1010:89e7  75b8             JNZ 0x1010:89a1
1010:89e9  833e740200       CMP word ptr [0x274],0x0
1010:89ee  7412             JZ 0x1010:8a02
1010:89f0  6a00             PUSH 0x0
1010:89f2  681010           PUSH 0x1010
1010:89f5  686896           PUSH -0x6998
1010:89f8  666a00           PUSH 0x0
1010:89fb  6a10             PUSH 0x10
1010:89fd  9aec00f012       CALLF 0x12f0:00ec
LAB_1010_8a02:
1010:8a02  8b4606           MOV AX,word ptr [BP + 0x6]
1010:8a05  eb2e             JMP 0x1010:8a35
LAB_1010_8a08:
1010:8a08  8d858600         LEA AX,[DI + 0x86]
1010:8a0c  8b4e08           MOV CX,word ptr [BP + 0x8]
1010:8a0f  8bd8             MOV BX,AX
1010:8a11  8ed9             MOV DS,CX
1010:8a13  b90c00           MOV CX,0xc
LAB_1010_8a16:
1010:8a16  8d77d0           LEA SI,[BX + -0x30]
1010:8a19  668b04           MOV EAX,dword ptr [SI]
1010:8a1c  668907           MOV dword ptr [BX],EAX
1010:8a1f  83c304           ADD BX,0x4
1010:8a22  49               DEC CX
1010:8a23  75f1             JNZ 0x1010:8a16
1010:8a25  16               PUSH SS
1010:8a26  1f               POP DS
1010:8a27  8b7606           MOV SI,word ptr [BP + 0x6]
1010:8a2a  ff7608           PUSH word ptr [BP + 0x8]
1010:8a2d  56               PUSH SI
1010:8a2e  9ac88a1010       CALLF 0x1010:8ac8
1010:8a33  8bc6             MOV AX,SI
LAB_1010_8a35:
1010:8a35  8b5608           MOV DX,word ptr [BP + 0x8]
1010:8a38  5e               POP SI
1010:8a39  5f               POP DI
1010:8a3a  c9               LEAVE
1010:8a3b  ca0800           RETF 0x8

; ==== wave_GetState ====
1010:8a3e  55               PUSH BP
1010:8a3f  8bec             MOV BP,SP
1010:8a41  c45e06           LES BX,[BP + 0x6]
1010:8a44  268b879810       MOV AX,word ptr ES:[BX + 0x1098]
1010:8a49  c9               LEAVE
1010:8a4a  ca0400           RETF 0x4

; ==== wave_Shutdown ====
1010:8a4e  c80e0000         ENTER 0xe,0x0
1010:8a52  57               PUSH DI
1010:8a53  56               PUSH SI
1010:8a54  8b7606           MOV SI,word ptr [BP + 0x6]
1010:8a57  ff7608           PUSH word ptr [BP + 0x8]
1010:8a5a  56               PUSH SI
1010:8a5b  9ac88a1010       CALLF 0x1010:8ac8
1010:8a60  8bc6             MOV AX,SI
1010:8a62  8b5608           MOV DX,word ptr [BP + 0x8]
1010:8a65  055600           ADD AX,0x56
1010:8a68  8bf8             MOV DI,AX
1010:8a6a  8956f6           MOV word ptr [BP + -0xa],DX
1010:8a6d  8d443e           LEA AX,[SI + 0x3e]
1010:8a70  8956fe           MOV word ptr [BP + -0x2],DX
1010:8a73  c746f80c00       MOV word ptr [BP + -0x8],0xc
1010:8a78  8bf0             MOV SI,AX
LAB_1010_8a7a:
1010:8a7a  8e46fe           MOV ES,word ptr [BP + -0x2]
1010:8a7d  268b04           MOV AX,word ptr ES:[SI]
1010:8a80  8946f2           MOV word ptr [BP + -0xe],AX
1010:8a83  0bc0             OR AX,AX
1010:8a85  7430             JZ 0x1010:8ab7
1010:8a87  8e46f6           MOV ES,word ptr [BP + -0xa]
1010:8a8a  6626833d00       CMP dword ptr ES:[DI],0x0
1010:8a8f  7408             JZ 0x1010:8a99
1010:8a91  ff76f2           PUSH word ptr [BP + -0xe]
1010:8a94  9a2800f012       CALLF 0x12f0:0028
LAB_1010_8a99:
1010:8a99  8e46fe           MOV ES,word ptr [BP + -0x2]
1010:8a9c  26ff34           PUSH word ptr ES:[SI]
1010:8a9f  9a2000f012       CALLF 0x12f0:0020
1010:8aa4  8e46fe           MOV ES,word ptr [BP + -0x2]
1010:8aa7  26c7040000       MOV word ptr ES:[SI],0x0
1010:8aac  8e46f6           MOV ES,word ptr [BP + -0xa]
1010:8aaf  6626c70500000000 MOV dword ptr ES:[DI],0x0
LAB_1010_8ab7:
1010:8ab7  83c704           ADD DI,0x4
1010:8aba  83c602           ADD SI,0x2
1010:8abd  ff4ef8           DEC word ptr [BP + -0x8]
1010:8ac0  75b8             JNZ 0x1010:8a7a
1010:8ac2  5e               POP SI
1010:8ac3  5f               POP DI
1010:8ac4  c9               LEAVE
1010:8ac5  ca0400           RETF 0x4

; ==== wave_Stop ====
1010:8ac8  c8080000         ENTER 0x8,0x0
1010:8acc  57               PUSH DI
1010:8acd  56               PUSH SI
1010:8ace  8b7606           MOV SI,word ptr [BP + 0x6]
1010:8ad1  33ff             XOR DI,DI
1010:8ad3  8e4608           MOV ES,word ptr [BP + 0x8]
1010:8ad6  26897c08         MOV word ptr ES:[SI + 0x8],DI
1010:8ada  8d84f60e         LEA AX,[SI + 0xef6]
1010:8ade  8c46fc           MOV word ptr [BP + -0x4],ES
1010:8ae1  8946fa           MOV word ptr [BP + -0x6],AX
1010:8ae4  8bf0             MOV SI,AX
LAB_1010_8ae6:
1010:8ae6  8d9c18f1         LEA BX,[SI + 0xf118]
1010:8aea  26833f00         CMP word ptr ES:[BX],0x0
1010:8aee  745e             JZ 0x1010:8b4e
1010:8af0  83ff02           CMP DI,0x2
1010:8af3  7d43             JGE 0x1010:8b38
1010:8af5  268b04           MOV AX,word ptr ES:[SI]
1010:8af8  262b4406         SUB AX,word ptr ES:[SI + 0x6]
1010:8afc  0bc0             OR AX,AX
1010:8afe  7e2d             JLE 0x1010:8b2d
1010:8b00  897ef8           MOV word ptr [BP + -0x8],DI
1010:8b03  8976fa           MOV word ptr [BP + -0x6],SI
1010:8b06  8946fe           MOV word ptr [BP + -0x2],AX
1010:8b09  8bf8             MOV DI,AX
1010:8b0b  8b7606           MOV SI,word ptr [BP + 0x6]
LAB_1010_8b0e:
1010:8b0e  8a46f8           MOV AL,byte ptr [BP + -0x8]
1010:8b11  50               PUSH AX
1010:8b12  6a00             PUSH 0x0
1010:8b14  8e4608           MOV ES,word ptr [BP + 0x8]
1010:8b17  26c41c           LES BX,ES:[SI]
1010:8b1a  6626ff770c       PUSH dword ptr ES:[BX + 0xc]
1010:8b1f  9ad25d1010       CALLF 0x1010:5dd2
1010:8b24  4f               DEC DI
1010:8b25  75e7             JNZ 0x1010:8b0e
1010:8b27  c476fa           LES SI,[BP + -0x6]
1010:8b2a  8b7ef8           MOV DI,word ptr [BP + -0x8]
LAB_1010_8b2d:
1010:8b2d  33c0             XOR AX,AX
1010:8b2f  268904           MOV word ptr ES:[SI],AX
1010:8b32  26894406         MOV word ptr ES:[SI + 0x6],AX
1010:8b36  eb16             JMP 0x1010:8b4e
LAB_1010_8b38:
1010:8b38  57               PUSH DI
1010:8b39  6a00             PUSH 0x0
1010:8b3b  c45e06           LES BX,[BP + 0x6]
1010:8b3e  26c41f           LES BX,ES:[BX]
1010:8b41  6626ff770c       PUSH dword ptr ES:[BX + 0xc]
1010:8b46  9ad25d1010       CALLF 0x1010:5dd2
1010:8b4b  8e46fc           MOV ES,word ptr [BP + -0x4]
LAB_1010_8b4e:
1010:8b4e  8d9c18f1         LEA BX,[SI + 0xf118]
1010:8b52  83c602           ADD SI,0x2
1010:8b55  26c7070000       MOV word ptr ES:[BX],0x0
1010:8b5a  47               INC DI
1010:8b5b  83ff03           CMP DI,0x3
1010:8b5e  7c86             JL 0x1010:8ae6
1010:8b60  8b7606           MOV SI,word ptr [BP + 0x6]
1010:8b63  8e4608           MOV ES,word ptr [BP + 0x8]
1010:8b66  2683bc821000     CMP word ptr ES:[SI + 0x1082],0x0
1010:8b6c  745a             JZ 0x1010:8bc8
1010:8b6e  26ffb48210       PUSH word ptr ES:[SI + 0x1082]
1010:8b73  9a1802f012       CALLF 0x12f0:0218
1010:8b78  c746fe0000       MOV word ptr [BP + -0x2],0x0
1010:8b7d  8e4608           MOV ES,word ptr [BP + 0x8]
1010:8b80  2683bc941000     CMP word ptr ES:[SI + 0x1094],0x0
1010:8b86  7e2c             JLE 0x1010:8bb4
1010:8b88  8d84020f         LEA AX,[SI + 0xf02]
1010:8b8c  8bf8             MOV DI,AX
1010:8b8e  8c46fc           MOV word ptr [BP + -0x4],ES
LAB_1010_8b91:
1010:8b91  26ffb48210       PUSH word ptr ES:[SI + 0x1082]
1010:8b96  ff76fc           PUSH word ptr [BP + -0x4]
1010:8b99  57               PUSH DI
1010:8b9a  6a20             PUSH 0x20
1010:8b9c  9a0802f012       CALLF 0x12f0:0208
1010:8ba1  83c720           ADD DI,0x20
1010:8ba4  ff46fe           INC word ptr [BP + -0x2]
1010:8ba7  8b46fe           MOV AX,word ptr [BP + -0x2]
1010:8baa  8e4608           MOV ES,word ptr [BP + 0x8]
1010:8bad  2639849410       CMP word ptr ES:[SI + 0x1094],AX
1010:8bb2  7fdd             JG 0x1010:8b91
LAB_1010_8bb4:
1010:8bb4  26ffb48210       PUSH word ptr ES:[SI + 0x1082]
1010:8bb9  9a0002f012       CALLF 0x12f0:0200
1010:8bbe  8e4608           MOV ES,word ptr [BP + 0x8]
1010:8bc1  26c78482100000   MOV word ptr ES:[SI + 0x1082],0x0
LAB_1010_8bc8:
1010:8bc8  5e               POP SI
1010:8bc9  5f               POP DI
1010:8bca  c9               LEAVE
1010:8bcb  ca0400           RETF 0x4

; ==== wave_Pause ====
1010:8bce  c8080000         ENTER 0x8,0x0
1010:8bd2  57               PUSH DI
1010:8bd3  56               PUSH SI
1010:8bd4  c57e06           LDS DI,[BP + 0x6]
1010:8bd7  837d0800         CMP word ptr [DI + 0x8],0x0
1010:8bdb  752f             JNZ 0x1010:8c0c
1010:8bdd  83bd821000       CMP word ptr [DI + 0x1082],0x0
1010:8be2  7428             JZ 0x1010:8c0c
1010:8be4  16               PUSH SS
1010:8be5  1f               POP DS
1010:8be6  8e4608           MOV ES,word ptr [BP + 0x8]
1010:8be9  26c745080100     MOV word ptr ES:[DI + 0x8],0x1
1010:8bef  26ffb58210       PUSH word ptr ES:[DI + 0x1082]
1010:8bf4  9a1002f012       CALLF 0x12f0:0210
1010:8bf9  8e4608           MOV ES,word ptr [BP + 0x8]
1010:8bfc  26837d0400       CMP word ptr ES:[DI + 0x4],0x0
1010:8c01  7511             JNZ 0x1010:8c14
1010:8c03  8e5e08           MOV DS,word ptr [BP + 0x8]
1010:8c06  8b859410         MOV AX,word ptr [DI + 0x1094]
1010:8c0a  eb0e             JMP 0x1010:8c1a
LAB_1010_8c0c:
1010:8c0c  16               PUSH SS
1010:8c0d  1f               POP DS
1010:8c0e  5e               POP SI
1010:8c0f  5f               POP DI
1010:8c10  c9               LEAVE
1010:8c11  ca0400           RETF 0x4
LAB_1010_8c14:
1010:8c14  8e5e08           MOV DS,word ptr [BP + 0x8]
1010:8c17  8b4504           MOV AX,word ptr [DI + 0x4]
LAB_1010_8c1a:
1010:8c1a  48               DEC AX
1010:8c1b  89450c           MOV word ptr [DI + 0xc],AX
1010:8c1e  8bd8             MOV BX,AX
LAB_1010_8c20:
1010:8c20  8bf7             MOV SI,DI
1010:8c22  8bc3             MOV AX,BX
1010:8c24  c1e005           SHL AX,0x5
1010:8c27  03f0             ADD SI,AX
1010:8c29  f684120f10       TEST byte ptr [SI + 0xf12],0x10
1010:8c2e  740e             JZ 0x1010:8c3e
1010:8c30  0bdb             OR BX,BX
1010:8c32  7504             JNZ 0x1010:8c38
1010:8c34  8b9d9410         MOV BX,word ptr [DI + 0x1094]
LAB_1010_8c38:
1010:8c38  4b               DEC BX
1010:8c39  395d0c           CMP word ptr [DI + 0xc],BX
1010:8c3c  75e2             JNZ 0x1010:8c20
LAB_1010_8c3e:
1010:8c3e  895efc           MOV word ptr [BP + -0x4],BX
1010:8c41  16               PUSH SS
1010:8c42  1f               POP DS
1010:8c43  8e4608           MOV ES,word ptr [BP + 0x8]
1010:8c46  26ffb58210       PUSH word ptr ES:[DI + 0x1082]
1010:8c4b  9a1802f012       CALLF 0x12f0:0218
1010:8c50  c746fe0000       MOV word ptr [BP + -0x2],0x0
1010:8c55  8e4608           MOV ES,word ptr [BP + 0x8]
1010:8c58  2683bd941000     CMP word ptr ES:[DI + 0x1094],0x0
1010:8c5e  7e2f             JLE 0x1010:8c8f
1010:8c60  8d85020f         LEA AX,[DI + 0xf02]
1010:8c64  8bf0             MOV SI,AX
1010:8c66  8c46fa           MOV word ptr [BP + -0x6],ES
1010:8c69  8b7efe           MOV DI,word ptr [BP + -0x2]
LAB_1010_8c6c:
1010:8c6c  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:8c6f  26ffb78210       PUSH word ptr ES:[BX + 0x1082]
1010:8c74  ff76fa           PUSH word ptr [BP + -0x6]
1010:8c77  56               PUSH SI
1010:8c78  6a20             PUSH 0x20
1010:8c7a  9a0802f012       CALLF 0x12f0:0208
1010:8c7f  83c620           ADD SI,0x20
1010:8c82  47               INC DI
1010:8c83  c45e06           LES BX,[BP + 0x6]
1010:8c86  2639bf9410       CMP word ptr ES:[BX + 0x1094],DI
1010:8c8b  7fdf             JG 0x1010:8c6c
1010:8c8d  8bfb             MOV DI,BX
LAB_1010_8c8f:
1010:8c8f  26ffb58210       PUSH word ptr ES:[DI + 0x1082]
1010:8c94  9a0002f012       CALLF 0x12f0:0200
1010:8c99  8e4608           MOV ES,word ptr [BP + 0x8]
1010:8c9c  26c78582100000   MOV word ptr ES:[DI + 0x1082],0x0
1010:8ca3  268b859410       MOV AX,word ptr ES:[DI + 0x1094]
1010:8ca8  2b46fc           SUB AX,word ptr [BP + -0x4]
1010:8cab  48               DEC AX
1010:8cac  7510             JNZ 0x1010:8cbe
1010:8cae  8e4608           MOV ES,word ptr [BP + 0x8]
1010:8cb1  26c7450a0000     MOV word ptr ES:[DI + 0xa],0x0
1010:8cb7  5e               POP SI
1010:8cb8  5f               POP DI
1010:8cb9  c9               LEAVE
1010:8cba  ca0400           RETF 0x4
LAB_1010_8cbe:
1010:8cbe  8b46fc           MOV AX,word ptr [BP + -0x4]
1010:8cc1  8e4608           MOV ES,word ptr [BP + 0x8]
1010:8cc4  2689450a         MOV word ptr ES:[DI + 0xa],AX
1010:8cc8  5e               POP SI
1010:8cc9  5f               POP DI
1010:8cca  c9               LEAVE
1010:8ccb  ca0400           RETF 0x4

; ==== wave_PlayBuffer ====
1010:8cce  c80c0000         ENTER 0xc,0x0
1010:8cd2  57               PUSH DI
1010:8cd3  56               PUSH SI
1010:8cd4  c47e06           LES DI,[BP + 0x6]
1010:8cd7  26837d0800       CMP word ptr ES:[DI + 0x8],0x0
1010:8cdc  0f849a01         JZ 0x1010:8e7a
1010:8ce0  2683bd981008     CMP word ptr ES:[DI + 0x1098],0x8
1010:8ce6  752e             JNZ 0x1010:8d16
1010:8ce8  b80100           MOV AX,0x1
1010:8ceb  2689858410       MOV word ptr ES:[DI + 0x1084],AX
1010:8cf0  2689858610       MOV word ptr ES:[DI + 0x1086],AX
1010:8cf5  66b922560000     MOV ECX,0x5622
1010:8cfb  6626898d8810     MOV dword ptr ES:[DI + 0x1088],ECX
1010:8d01  6626898d8c10     MOV dword ptr ES:[DI + 0x108c],ECX
1010:8d07  2689859010       MOV word ptr ES:[DI + 0x1090],AX
1010:8d0c  26c78592100800   MOV word ptr ES:[DI + 0x1092],0x8
1010:8d13  eb29             JMP 0x1010:8d3e
LAB_1010_8d16:
1010:8d16  6626c785841001000200 MOV dword ptr ES:[DI + 0x1084],0x20001
1010:8d20  6626c785881022560000 MOV dword ptr ES:[DI + 0x1088],0x5622
1010:8d2a  6626c7858c1088580100 MOV dword ptr ES:[DI + 0x108c],0x15888
1010:8d34  6626c785901004001000 MOV dword ptr ES:[DI + 0x1090],0x100004
LAB_1010_8d3e:
1010:8d3e  8bc7             MOV AX,DI
1010:8d40  8b5608           MOV DX,word ptr [BP + 0x8]
1010:8d43  058210           ADD AX,0x1082
1010:8d46  52               PUSH DX
1010:8d47  50               PUSH AX
1010:8d48  6aff             PUSH -0x1
1010:8d4a  8d858410         LEA AX,[DI + 0x1084]
1010:8d4e  52               PUSH DX
1010:8d4f  50               PUSH AX
1010:8d50  666a00           PUSH 0x0
1010:8d53  666a00           PUSH 0x0
1010:8d56  666a00           PUSH 0x0
1010:8d59  9afc01f012       CALLF 0x12f0:01fc
1010:8d5e  0bc0             OR AX,AX
1010:8d60  7419             JZ 0x1010:8d7b
1010:8d62  833e740200       CMP word ptr [0x274],0x0
1010:8d67  7412             JZ 0x1010:8d7b
1010:8d69  6a00             PUSH 0x0
1010:8d6b  681010           PUSH 0x1010
1010:8d6e  689296           PUSH -0x696e
1010:8d71  666a00           PUSH 0x0
1010:8d74  6a10             PUSH 0x10
1010:8d76  9aec00f012       CALLF 0x12f0:00ec
LAB_1010_8d7b:
1010:8d7b  8e4608           MOV ES,word ptr [BP + 0x8]
1010:8d7e  26ffb58210       PUSH word ptr ES:[DI + 0x1082]
1010:8d83  9a1802f012       CALLF 0x12f0:0218
1010:8d88  8e4608           MOV ES,word ptr [BP + 0x8]
1010:8d8b  2683bd981010     CMP word ptr ES:[DI + 0x1098],0x10
1010:8d91  7505             JNZ 0x1010:8d98
1010:8d93  b8b81c           MOV AX,0x1cb8
1010:8d96  eb03             JMP 0x1010:8d9b
LAB_1010_8d98:
1010:8d98  b82e07           MOV AX,0x72e
LAB_1010_8d9b:
1010:8d9b  8946f4           MOV word ptr [BP + -0xc],AX
1010:8d9e  c746f60000       MOV word ptr [BP + -0xa],0x0
1010:8da3  2683bd941000     CMP word ptr ES:[DI + 0x1094],0x0
1010:8da9  7e71             JLE 0x1010:8e1c
1010:8dab  8d85020f         LEA AX,[DI + 0xf02]
1010:8daf  8bf0             MOV SI,AX
1010:8db1  8c46fe           MOV word ptr [BP + -0x2],ES
1010:8db4  8d858600         LEA AX,[DI + 0x86]
1010:8db8  8c46fa           MOV word ptr [BP + -0x6],ES
1010:8dbb  8bf8             MOV DI,AX
LAB_1010_8dbd:
1010:8dbd  8e46fa           MOV ES,word ptr [BP + -0x6]
1010:8dc0  66268b05         MOV EAX,dword ptr ES:[DI]
1010:8dc4  8e46fe           MOV ES,word ptr [BP + -0x2]
1010:8dc7  66268904         MOV dword ptr ES:[SI],EAX
1010:8dcb  8b46f4           MOV AX,word ptr [BP + -0xc]
1010:8dce  8e46fe           MOV ES,word ptr [BP + -0x2]
1010:8dd1  26894404         MOV word ptr ES:[SI + 0x4],AX
1010:8dd5  26c744060000     MOV word ptr ES:[SI + 0x6],0x0
1010:8ddb  8e46fe           MOV ES,word ptr [BP + -0x2]
1010:8dde  662bc0           SUB EAX,EAX
1010:8de1  6626894410       MOV dword ptr ES:[SI + 0x10],EAX
1010:8de6  8e46fe           MOV ES,word ptr [BP + -0x2]
1010:8de9  26894416         MOV word ptr ES:[SI + 0x16],AX
1010:8ded  26894414         MOV word ptr ES:[SI + 0x14],AX
1010:8df1  c45e06           LES BX,[BP + 0x6]
1010:8df4  26ffb78210       PUSH word ptr ES:[BX + 0x1082]
1010:8df9  ff76fe           PUSH word ptr [BP + -0x2]
1010:8dfc  56               PUSH SI
1010:8dfd  6a20             PUSH 0x20
1010:8dff  9a0402f012       CALLF 0x12f0:0204
1010:8e04  83c620           ADD SI,0x20
1010:8e07  83c704           ADD DI,0x4
1010:8e0a  ff46f6           INC word ptr [BP + -0xa]
1010:8e0d  8b46f6           MOV AX,word ptr [BP + -0xa]
1010:8e10  c45e06           LES BX,[BP + 0x6]
1010:8e13  2639879410       CMP word ptr ES:[BX + 0x1094],AX
1010:8e18  7fa3             JG 0x1010:8dbd
1010:8e1a  8bfb             MOV DI,BX
LAB_1010_8e1c:
1010:8e1c  26ffb58210       PUSH word ptr ES:[DI + 0x1082]
1010:8e21  9a1002f012       CALLF 0x12f0:0210
1010:8e26  8e4608           MOV ES,word ptr [BP + 0x8]
1010:8e29  268b450a         MOV AX,word ptr ES:[DI + 0xa]
1010:8e2d  8bf0             MOV SI,AX
1010:8e2f  26394504         CMP word ptr ES:[DI + 0x4],AX
1010:8e33  7432             JZ 0x1010:8e67
LAB_1010_8e35:
1010:8e35  26ffb58210       PUSH word ptr ES:[DI + 0x1082]
1010:8e3a  8bc7             MOV AX,DI
1010:8e3c  8bce             MOV CX,SI
1010:8e3e  c1e105           SHL CX,0x5
1010:8e41  03c1             ADD AX,CX
1010:8e43  05020f           ADD AX,0xf02
1010:8e46  06               PUSH ES
1010:8e47  50               PUSH AX
1010:8e48  6a20             PUSH 0x20
1010:8e4a  9a0c02f012       CALLF 0x12f0:020c
1010:8e4f  8e4608           MOV ES,word ptr [BP + 0x8]
1010:8e52  268b859410       MOV AX,word ptr ES:[DI + 0x1094]
1010:8e57  2bc6             SUB AX,SI
1010:8e59  48               DEC AX
1010:8e5a  7504             JNZ 0x1010:8e60
1010:8e5c  33f6             XOR SI,SI
1010:8e5e  eb01             JMP 0x1010:8e61
LAB_1010_8e60:
1010:8e60  46               INC SI
LAB_1010_8e61:
1010:8e61  26397504         CMP word ptr ES:[DI + 0x4],SI
1010:8e65  75ce             JNZ 0x1010:8e35
LAB_1010_8e67:
1010:8e67  26ffb58210       PUSH word ptr ES:[DI + 0x1082]
1010:8e6c  9a1402f012       CALLF 0x12f0:0214
1010:8e71  8e4608           MOV ES,word ptr [BP + 0x8]
1010:8e74  26c745080000     MOV word ptr ES:[DI + 0x8],0x0
LAB_1010_8e7a:
1010:8e7a  5e               POP SI
1010:8e7b  5f               POP DI
1010:8e7c  c9               LEAVE
1010:8e7d  ca0400           RETF 0x4

; ==== wave_PlayStream ====
1010:8e80  c8100000         ENTER 0x10,0x0
1010:8e84  57               PUSH DI
1010:8e85  56               PUSH SI
1010:8e86  8b7616           MOV SI,word ptr [BP + 0x16]
1010:8e89  83fe03           CMP SI,0x3
1010:8e8c  0f8d0803         JGE 0x1010:9198
1010:8e90  8b5e12           MOV BX,word ptr [BP + 0x12]
1010:8e93  83fb01           CMP BX,0x1
1010:8e96  7d06             JGE 0x1010:8e9e
1010:8e98  bb0100           MOV BX,0x1
1010:8e9b  eb09             JMP 0x1010:8ea6
LAB_1010_8e9e:
1010:8e9e  83fb08           CMP BX,0x8
1010:8ea1  7e03             JLE 0x1010:8ea6
1010:8ea3  bb0800           MOV BX,0x8
LAB_1010_8ea6:
1010:8ea6  8a4614           MOV AL,byte ptr [BP + 0x14]
1010:8ea9  2404             AND AL,0x4
1010:8eab  7405             JZ 0x1010:8eb2
1010:8ead  a1c005           MOV AX,[0x5c0]
1010:8eb0  eb03             JMP 0x1010:8eb5
LAB_1010_8eb2:
1010:8eb2  a1be05           MOV AX,[0x5be]
LAB_1010_8eb5:
1010:8eb5  03d8             ADD BX,AX
1010:8eb7  83fb08           CMP BX,0x8
1010:8eba  7e03             JLE 0x1010:8ebf
1010:8ebc  bb0800           MOV BX,0x8
LAB_1010_8ebf:
1010:8ebf  4b               DEC BX
1010:8ec0  895e12           MOV word ptr [BP + 0x12],BX
1010:8ec3  83fb01           CMP BX,0x1
1010:8ec6  7d05             JGE 0x1010:8ecd
1010:8ec8  c746120100       MOV word ptr [BP + 0x12],0x1
LAB_1010_8ecd:
1010:8ecd  8b7e06           MOV DI,word ptr [BP + 0x6]
1010:8ed0  8a4614           MOV AL,byte ptr [BP + 0x14]
1010:8ed3  2408             AND AL,0x8
1010:8ed5  7465             JZ 0x1010:8f3c
1010:8ed7  8e4608           MOV ES,word ptr [BP + 0x8]
1010:8eda  8d5d0e           LEA BX,[DI + 0xe]
1010:8edd  8bc6             MOV AX,SI
1010:8edf  03c6             ADD AX,SI
1010:8ee1  8946f2           MOV word ptr [BP + -0xe],AX
1010:8ee4  03d8             ADD BX,AX
1010:8ee6  26833f00         CMP word ptr ES:[BX],0x0
1010:8eea  7453             JZ 0x1010:8f3f
1010:8eec  69de9600         IMUL BX,SI,0x96
1010:8ef0  8bc3             MOV AX,BX
1010:8ef2  8bdf             MOV BX,DI
1010:8ef4  035ef2           ADD BX,word ptr [BP + -0xe]
1010:8ef7  8d8ff60e         LEA CX,[BX + 0xef6]
1010:8efb  268b9ff60e       MOV BX,word ptr ES:[BX + 0xef6]
1010:8f00  8946f0           MOV word ptr [BP + -0x10],AX
1010:8f03  03d8             ADD BX,AX
1010:8f05  c1e302           SHL BX,0x2
1010:8f08  03df             ADD BX,DI
1010:8f0a  668b460a         MOV EAX,dword ptr [BP + 0xa]
1010:8f0e  66268987e600     MOV dword ptr ES:[BX + 0xe6],EAX
1010:8f14  8bd9             MOV BX,CX
1010:8f16  268b1f           MOV BX,word ptr ES:[BX]
1010:8f19  035ef0           ADD BX,word ptr [BP + -0x10]
1010:8f1c  c1e302           SHL BX,0x2
1010:8f1f  668b460e         MOV EAX,dword ptr [BP + 0xe]
1010:8f23  66268981ee07     MOV dword ptr ES:[BX + DI + 0x7ee],EAX
1010:8f29  8bd9             MOV BX,CX
1010:8f2b  268b07           MOV AX,word ptr ES:[BX]
1010:8f2e  40               INC AX
1010:8f2f  8bdf             MOV BX,DI
1010:8f31  035ef2           ADD BX,word ptr [BP + -0xe]
1010:8f34  268987f60e       MOV word ptr ES:[BX + 0xef6],AX
1010:8f39  e9c400           JMP 0x1010:9000
LAB_1010_8f3c:
1010:8f3c  8e4608           MOV ES,word ptr [BP + 0x8]
LAB_1010_8f3f:
1010:8f3f  8d5d0e           LEA BX,[DI + 0xe]
1010:8f42  8bc6             MOV AX,SI
1010:8f44  03c6             ADD AX,SI
1010:8f46  8946f2           MOV word ptr [BP + -0xe],AX
1010:8f49  03d8             ADD BX,AX
1010:8f4b  26833f00         CMP word ptr ES:[BX],0x0
1010:8f4f  740b             JZ 0x1010:8f5c
1010:8f51  56               PUSH SI
1010:8f52  06               PUSH ES
1010:8f53  57               PUSH DI
1010:8f54  9a9e911010       CALLF 0x1010:919e
1010:8f59  8e4608           MOV ES,word ptr [BP + 0x8]
LAB_1010_8f5c:
1010:8f5c  8b460a           MOV AX,word ptr [BP + 0xa]
1010:8f5f  8b560c           MOV DX,word ptr [BP + 0xc]
1010:8f62  8bdf             MOV BX,DI
1010:8f64  8bce             MOV CX,SI
1010:8f66  c1e102           SHL CX,0x2
1010:8f69  03d9             ADD BX,CX
1010:8f6b  268987ce00       MOV word ptr ES:[BX + 0xce],AX
1010:8f70  268997d000       MOV word ptr ES:[BX + 0xd0],DX
1010:8f75  268987da00       MOV word ptr ES:[BX + 0xda],AX
1010:8f7a  268997dc00       MOV word ptr ES:[BX + 0xdc],DX
1010:8f7f  668b460e         MOV EAX,dword ptr [BP + 0xe]
1010:8f83  66268987b600     MOV dword ptr ES:[BX + 0xb6],EAX
1010:8f89  66268987c200     MOV dword ptr ES:[BX + 0xc2],EAX
1010:8f8f  2683bd981008     CMP word ptr ES:[DI + 0x1098],0x8
1010:8f95  750d             JNZ 0x1010:8fa4
1010:8f97  8bdf             MOV BX,DI
1010:8f99  035ef2           ADD BX,word ptr [BP + -0xe]
1010:8f9c  26c7472c0800     MOV word ptr ES:[BX + 0x2c],0x8
1010:8fa2  eb0c             JMP 0x1010:8fb0
LAB_1010_8fa4:
1010:8fa4  8b4612           MOV AX,word ptr [BP + 0x12]
1010:8fa7  8bdf             MOV BX,DI
1010:8fa9  035ef2           ADD BX,word ptr [BP + -0xe]
1010:8fac  2689472c         MOV word ptr ES:[BX + 0x2c],AX
LAB_1010_8fb0:
1010:8fb0  f6461401         TEST byte ptr [BP + 0x14],0x1
1010:8fb4  740e             JZ 0x1010:8fc4
1010:8fb6  8bdf             MOV BX,DI
1010:8fb8  035ef2           ADD BX,word ptr [BP + -0xe]
1010:8fbb  26c747260100     MOV word ptr ES:[BX + 0x26],0x1
1010:8fc1  eb0c             JMP 0x1010:8fcf
LAB_1010_8fc4:
1010:8fc4  8bdf             MOV BX,DI
1010:8fc6  035ef2           ADD BX,word ptr [BP + -0xe]
1010:8fc9  26c747260200     MOV word ptr ES:[BX + 0x26],0x2
LAB_1010_8fcf:
1010:8fcf  8a4614           MOV AL,byte ptr [BP + 0x14]
1010:8fd2  2404             AND AL,0x4
1010:8fd4  740e             JZ 0x1010:8fe4
1010:8fd6  8bdf             MOV BX,DI
1010:8fd8  035ef2           ADD BX,word ptr [BP + -0xe]
1010:8fdb  26c747320100     MOV word ptr ES:[BX + 0x32],0x1
1010:8fe1  eb0c             JMP 0x1010:8fef
LAB_1010_8fe4:
1010:8fe4  8bdf             MOV BX,DI
1010:8fe6  035ef2           ADD BX,word ptr [BP + -0xe]
1010:8fe9  26c747320000     MOV word ptr ES:[BX + 0x32],0x0
LAB_1010_8fef:
1010:8fef  33c0             XOR AX,AX
1010:8ff1  8bdf             MOV BX,DI
1010:8ff3  035ef2           ADD BX,word ptr [BP + -0xe]
1010:8ff6  268987f60e       MOV word ptr ES:[BX + 0xef6],AX
1010:8ffb  268987fc0e       MOV word ptr ES:[BX + 0xefc],AX
LAB_1010_9000:
1010:9000  c746f60000       MOV word ptr [BP + -0xa],0x0
1010:9005  8d450e           LEA AX,[DI + 0xe]
1010:9008  8cc2             MOV DX,ES
1010:900a  8eda             MOV DS,DX
1010:900c  c746f80300       MOV word ptr [BP + -0x8],0x3
1010:9011  8bf0             MOV SI,AX
1010:9013  8b4ef8           MOV CX,word ptr [BP + -0x8]
1010:9016  8b7ef6           MOV DI,word ptr [BP + -0xa]
LAB_1010_9019:
1010:9019  833c01           CMP word ptr [SI],0x1
1010:901c  7503             JNZ 0x1010:9021
1010:901e  bf0100           MOV DI,0x1
LAB_1010_9021:
1010:9021  83c602           ADD SI,0x2
1010:9024  49               DEC CX
1010:9025  75f2             JNZ 0x1010:9019
1010:9027  897ef6           MOV word ptr [BP + -0xa],DI
1010:902a  16               PUSH SS
1010:902b  1f               POP DS
1010:902c  8b7e06           MOV DI,word ptr [BP + 0x6]
1010:902f  8b56f6           MOV DX,word ptr [BP + -0xa]
1010:9032  0bd2             OR DX,DX
1010:9034  0f855501         JNZ 0x1010:918d
1010:9038  ff7608           PUSH word ptr [BP + 0x8]
1010:903b  57               PUSH DI
1010:903c  9ac88a1010       CALLF 0x1010:8ac8
1010:9041  8e4608           MOV ES,word ptr [BP + 0x8]
1010:9044  2683bd981008     CMP word ptr ES:[DI + 0x1098],0x8
1010:904a  752e             JNZ 0x1010:907a
1010:904c  b80100           MOV AX,0x1
1010:904f  2689858410       MOV word ptr ES:[DI + 0x1084],AX
1010:9054  2689858610       MOV word ptr ES:[DI + 0x1086],AX
1010:9059  66b922560000     MOV ECX,0x5622
1010:905f  6626898d8810     MOV dword ptr ES:[DI + 0x1088],ECX
1010:9065  6626898d8c10     MOV dword ptr ES:[DI + 0x108c],ECX
1010:906b  2689859010       MOV word ptr ES:[DI + 0x1090],AX
1010:9070  26c78592100800   MOV word ptr ES:[DI + 0x1092],0x8
1010:9077  eb29             JMP 0x1010:90a2
LAB_1010_907a:
1010:907a  6626c785841001000200 MOV dword ptr ES:[DI + 0x1084],0x20001
1010:9084  6626c785881022560000 MOV dword ptr ES:[DI + 0x1088],0x5622
1010:908e  6626c7858c1088580100 MOV dword ptr ES:[DI + 0x108c],0x15888
1010:9098  6626c785901004001000 MOV dword ptr ES:[DI + 0x1090],0x100004
LAB_1010_90a2:
1010:90a2  8bc7             MOV AX,DI
1010:90a4  8b5608           MOV DX,word ptr [BP + 0x8]
1010:90a7  058210           ADD AX,0x1082
1010:90aa  52               PUSH DX
1010:90ab  50               PUSH AX
1010:90ac  6aff             PUSH -0x1
1010:90ae  8d858410         LEA AX,[DI + 0x1084]
1010:90b2  52               PUSH DX
1010:90b3  50               PUSH AX
1010:90b4  666a00           PUSH 0x0
1010:90b7  666a00           PUSH 0x0
1010:90ba  666a00           PUSH 0x0
1010:90bd  9afc01f012       CALLF 0x12f0:01fc
1010:90c2  8e4608           MOV ES,word ptr [BP + 0x8]
1010:90c5  2683bd981010     CMP word ptr ES:[DI + 0x1098],0x10
1010:90cb  7505             JNZ 0x1010:90d2
1010:90cd  b8b81c           MOV AX,0x1cb8
1010:90d0  eb03             JMP 0x1010:90d5
LAB_1010_90d2:
1010:90d2  b82e07           MOV AX,0x72e
LAB_1010_90d5:
1010:90d5  8946f4           MOV word ptr [BP + -0xc],AX
1010:90d8  c746f60000       MOV word ptr [BP + -0xa],0x0
1010:90dd  2683bd941000     CMP word ptr ES:[DI + 0x1094],0x0
1010:90e3  7e71             JLE 0x1010:9156
1010:90e5  8d85020f         LEA AX,[DI + 0xf02]
1010:90e9  8bf0             MOV SI,AX
1010:90eb  8c46fe           MOV word ptr [BP + -0x2],ES
1010:90ee  8d858600         LEA AX,[DI + 0x86]
1010:90f2  8c46fa           MOV word ptr [BP + -0x6],ES
1010:90f5  8bf8             MOV DI,AX
LAB_1010_90f7:
1010:90f7  8e46fa           MOV ES,word ptr [BP + -0x6]
1010:90fa  66268b05         MOV EAX,dword ptr ES:[DI]
1010:90fe  8e46fe           MOV ES,word ptr [BP + -0x2]
1010:9101  66268904         MOV dword ptr ES:[SI],EAX
1010:9105  8b46f4           MOV AX,word ptr [BP + -0xc]
1010:9108  8e46fe           MOV ES,word ptr [BP + -0x2]
1010:910b  26894404         MOV word ptr ES:[SI + 0x4],AX
1010:910f  26c744060000     MOV word ptr ES:[SI + 0x6],0x0
1010:9115  8e46fe           MOV ES,word ptr [BP + -0x2]
1010:9118  662bc0           SUB EAX,EAX
1010:911b  6626894410       MOV dword ptr ES:[SI + 0x10],EAX
1010:9120  8e46fe           MOV ES,word ptr [BP + -0x2]
1010:9123  26894416         MOV word ptr ES:[SI + 0x16],AX
1010:9127  26894414         MOV word ptr ES:[SI + 0x14],AX
1010:912b  c45e06           LES BX,[BP + 0x6]
1010:912e  26ffb78210       PUSH word ptr ES:[BX + 0x1082]
1010:9133  ff76fe           PUSH word ptr [BP + -0x2]
1010:9136  56               PUSH SI
1010:9137  6a20             PUSH 0x20
1010:9139  9a0402f012       CALLF 0x12f0:0204
1010:913e  83c620           ADD SI,0x20
1010:9141  83c704           ADD DI,0x4
1010:9144  ff46f6           INC word ptr [BP + -0xa]
1010:9147  8b46f6           MOV AX,word ptr [BP + -0xa]
1010:914a  c45e06           LES BX,[BP + 0x6]
1010:914d  2639879410       CMP word ptr ES:[BX + 0x1094],AX
1010:9152  7fa3             JG 0x1010:90f7
1010:9154  8bfb             MOV DI,BX
LAB_1010_9156:
1010:9156  26ffb58210       PUSH word ptr ES:[DI + 0x1082]
1010:915b  9a1002f012       CALLF 0x12f0:0210
1010:9160  8e4608           MOV ES,word ptr [BP + 0x8]
1010:9163  26c745040000     MOV word ptr ES:[DI + 0x4],0x0
1010:9169  8a4614           MOV AL,byte ptr [BP + 0x14]
1010:916c  2408             AND AL,0x8
1010:916e  7514             JNZ 0x1010:9184
1010:9170  8e4608           MOV ES,word ptr [BP + 0x8]
1010:9173  837e1601         CMP word ptr [BP + 0x16],0x1
1010:9177  7f0e             JG 0x1010:9187
1010:9179  268b859610       MOV AX,word ptr ES:[DI + 0x1096]
1010:917e  26894506         MOV word ptr ES:[DI + 0x6],AX
1010:9182  eb09             JMP 0x1010:918d
LAB_1010_9184:
1010:9184  8e4608           MOV ES,word ptr [BP + 0x8]
LAB_1010_9187:
1010:9187  26c745060100     MOV word ptr ES:[DI + 0x6],0x1
LAB_1010_918d:
1010:918d  8bdf             MOV BX,DI
1010:918f  035ef2           ADD BX,word ptr [BP + -0xe]
1010:9192  26c7470e0100     MOV word ptr ES:[BX + 0xe],0x1
LAB_1010_9198:
1010:9198  5e               POP SI
1010:9199  5f               POP DI
1010:919a  c9               LEAVE
1010:919b  ca1200           RETF 0x12

; ==== audio_StopChannel ====
1010:919e  c8040000         ENTER 0x4,0x0
1010:91a2  57               PUSH DI
1010:91a3  56               PUSH SI
1010:91a4  8b7e0a           MOV DI,word ptr [BP + 0xa]
1010:91a7  83ffff           CMP DI,-0x1
1010:91aa  7510             JNZ 0x1010:91bc
1010:91ac  66ff7606         PUSH dword ptr [BP + 0x6]
1010:91b0  9ac88a1010       CALLF 0x1010:8ac8
1010:91b5  5e               POP SI
1010:91b6  5f               POP DI
1010:91b7  c9               LEAVE
1010:91b8  ca0600           RETF 0x6
LAB_1010_91bc:
1010:91bc  83ff03           CMP DI,0x3
1010:91bf  0f8d8000         JGE 0x1010:9243
1010:91c3  c47606           LES SI,[BP + 0x6]
1010:91c6  8bc7             MOV AX,DI
1010:91c8  03c7             ADD AX,DI
1010:91ca  8946fc           MOV word ptr [BP + -0x4],AX
1010:91cd  8d5c0e           LEA BX,[SI + 0xe]
1010:91d0  03d8             ADD BX,AX
1010:91d2  26833f00         CMP word ptr ES:[BX],0x0
1010:91d6  746b             JZ 0x1010:9243
1010:91d8  83ff02           CMP DI,0x2
1010:91db  7d45             JGE 0x1010:9222
1010:91dd  8d9cfc0e         LEA BX,[SI + 0xefc]
1010:91e1  03d8             ADD BX,AX
1010:91e3  268b07           MOV AX,word ptr ES:[BX]
1010:91e6  8d9cf60e         LEA BX,[SI + 0xef6]
1010:91ea  035efc           ADD BX,word ptr [BP + -0x4]
1010:91ed  262b07           SUB AX,word ptr ES:[BX]
1010:91f0  f7d8             NEG AX
1010:91f2  0bc0             OR AX,AX
1010:91f4  7e1b             JLE 0x1010:9211
1010:91f6  8bf0             MOV SI,AX
LAB_1010_91f8:
1010:91f8  57               PUSH DI
1010:91f9  6a00             PUSH 0x0
1010:91fb  c45e06           LES BX,[BP + 0x6]
1010:91fe  26c41f           LES BX,ES:[BX]
1010:9201  6626ff770c       PUSH dword ptr ES:[BX + 0xc]
1010:9206  9ad25d1010       CALLF 0x1010:5dd2
1010:920b  4e               DEC SI
1010:920c  75ea             JNZ 0x1010:91f8
1010:920e  c47606           LES SI,[BP + 0x6]
LAB_1010_9211:
1010:9211  8bde             MOV BX,SI
1010:9213  035efc           ADD BX,word ptr [BP + -0x4]
1010:9216  33c0             XOR AX,AX
1010:9218  268987f60e       MOV word ptr ES:[BX + 0xef6],AX
1010:921d  268987fc0e       MOV word ptr ES:[BX + 0xefc],AX
LAB_1010_9222:
1010:9222  8bde             MOV BX,SI
1010:9224  035efc           ADD BX,word ptr [BP + -0x4]
1010:9227  8e4608           MOV ES,word ptr [BP + 0x8]
1010:922a  26c7470e0000     MOV word ptr ES:[BX + 0xe],0x0
1010:9230  57               PUSH DI
1010:9231  6a00             PUSH 0x0
1010:9233  8e4608           MOV ES,word ptr [BP + 0x8]
1010:9236  26c41c           LES BX,ES:[SI]
1010:9239  6626ff770c       PUSH dword ptr ES:[BX + 0xc]
1010:923e  9ad25d1010       CALLF 0x1010:5dd2
LAB_1010_9243:
1010:9243  5e               POP SI
1010:9244  5f               POP DI
1010:9245  c9               LEAVE
1010:9246  ca0600           RETF 0x6

; ==== FUN_1010_924a ====
1010:924a  c8240000         ENTER 0x24,0x0
1010:924e  57               PUSH DI
1010:924f  56               PUSH SI
1010:9250  c746fe0000       MOV word ptr [BP + -0x2],0x0
1010:9255  8b4606           MOV AX,word ptr [BP + 0x6]
1010:9258  8b5608           MOV DX,word ptr [BP + 0x8]
1010:925b  050e00           ADD AX,0xe
1010:925e  8bd8             MOV BX,AX
1010:9260  8eda             MOV DS,DX
1010:9262  b90300           MOV CX,0x3
1010:9265  8b76fe           MOV SI,word ptr [BP + -0x2]
LAB_1010_9268:
1010:9268  833f01           CMP word ptr [BX],0x1
1010:926b  7503             JNZ 0x1010:9270
1010:926d  be0100           MOV SI,0x1
LAB_1010_9270:
1010:9270  83c302           ADD BX,0x2
1010:9273  49               DEC CX
1010:9274  75f2             JNZ 0x1010:9268
1010:9276  8976fe           MOV word ptr [BP + -0x2],SI
1010:9279  8bd6             MOV DX,SI
1010:927b  8e5e08           MOV DS,word ptr [BP + 0x8]
1010:927e  0bd6             OR DX,SI
1010:9280  0f84d803         JZ 0x1010:965c
1010:9284  8b7606           MOV SI,word ptr [BP + 0x6]
1010:9287  837c0800         CMP word ptr [SI + 0x8],0x0
1010:928b  0f85cd03         JNZ 0x1010:965c
1010:928f  33c9             XOR CX,CX
1010:9291  394c04           CMP word ptr [SI + 0x4],CX
1010:9294  7506             JNZ 0x1010:929c
1010:9296  8b9c9410         MOV BX,word ptr [SI + 0x1094]
1010:929a  eb03             JMP 0x1010:929f
LAB_1010_929c:
1010:929c  8b5c04           MOV BX,word ptr [SI + 0x4]
LAB_1010_929f:
1010:929f  4b               DEC BX
1010:92a0  895efc           MOV word ptr [BP + -0x4],BX
1010:92a3  895efe           MOV word ptr [BP + -0x2],BX
1010:92a6  8bfb             MOV DI,BX
LAB_1010_92a8:
1010:92a8  8bde             MOV BX,SI
1010:92aa  8bc7             MOV AX,DI
1010:92ac  c1e005           SHL AX,0x5
1010:92af  03d8             ADD BX,AX
1010:92b1  f687120f10       TEST byte ptr [BX + 0xf12],0x10
1010:92b6  740f             JZ 0x1010:92c7
1010:92b8  0bff             OR DI,DI
1010:92ba  7504             JNZ 0x1010:92c0
1010:92bc  8bbc9410         MOV DI,word ptr [SI + 0x1094]
LAB_1010_92c0:
1010:92c0  4f               DEC DI
1010:92c1  41               INC CX
1010:92c2  397efc           CMP word ptr [BP + -0x4],DI
1010:92c5  75e1             JNZ 0x1010:92a8
LAB_1010_92c7:
1010:92c7  398c9410         CMP word ptr [SI + 0x1094],CX
1010:92cb  750b             JNZ 0x1010:92d8
1010:92cd  b8ffff           MOV AX,0xffff
1010:92d0  16               PUSH SS
1010:92d1  1f               POP DS
1010:92d2  5e               POP SI
1010:92d3  5f               POP DI
1010:92d4  c9               LEAVE
1010:92d5  ca0800           RETF 0x8
LAB_1010_92d8:
1010:92d8  83bc981010       CMP word ptr [SI + 0x1098],0x10
1010:92dd  751d             JNZ 0x1010:92fc
1010:92df  16               PUSH SS
1010:92e0  1f               POP DS
1010:92e1  bfb81c           MOV DI,0x1cb8
1010:92e4  57               PUSH DI
1010:92e5  8e4608           MOV ES,word ptr [BP + 0x8]
1010:92e8  268b5c04         MOV BX,word ptr ES:[SI + 0x4]
1010:92ec  c1e302           SHL BX,0x2
1010:92ef  6626ffb08600     PUSH dword ptr ES:[BX + SI + 0x86]
1010:92f5  9a10000010       CALLF 0x1000:0010
1010:92fa  eb1b             JMP 0x1010:9317
LAB_1010_92fc:
1010:92fc  16               PUSH SS
1010:92fd  1f               POP DS
1010:92fe  bf2e07           MOV DI,0x72e
1010:9301  57               PUSH DI
1010:9302  8e4608           MOV ES,word ptr [BP + 0x8]
1010:9305  268b5c04         MOV BX,word ptr ES:[SI + 0x4]
1010:9309  c1e302           SHL BX,0x2
1010:930c  6626ffb08600     PUSH dword ptr ES:[BX + SI + 0x86]
1010:9312  9a08030010       CALLF 0x1000:0308
LAB_1010_9317:
1010:9317  83c406           ADD SP,0x6
1010:931a  8bc6             MOV AX,SI
1010:931c  8b5608           MOV DX,word ptr [BP + 0x8]
1010:931f  05fc0e           ADD AX,0xefc
1010:9322  8bc8             MOV CX,AX
1010:9324  8956f0           MOV word ptr [BP + -0x10],DX
1010:9327  8d84c200         LEA AX,[SI + 0xc2]
1010:932b  8946ea           MOV word ptr [BP + -0x16],AX
1010:932e  8956ec           MOV word ptr [BP + -0x14],DX
1010:9331  8d84e600         LEA AX,[SI + 0xe6]
1010:9335  8946e6           MOV word ptr [BP + -0x1a],AX
1010:9338  8956e8           MOV word ptr [BP + -0x18],DX
1010:933b  33c0             XOR AX,AX
1010:933d  8946f2           MOV word ptr [BP + -0xe],AX
1010:9340  8946e4           MOV word ptr [BP + -0x1c],AX
1010:9343  897ee2           MOV word ptr [BP + -0x1e],DI
1010:9346  894eee           MOV word ptr [BP + -0x12],CX
1010:9349  8bf9             MOV DI,CX
LAB_1010_934b:
1010:934b  8e46f0           MOV ES,word ptr [BP + -0x10]
1010:934e  8d9d12f1         LEA BX,[DI + 0xf112]
1010:9352  26833f01         CMP word ptr ES:[BX],0x1
1010:9356  0f854702         JNZ 0x1010:95a1
1010:935a  8e4608           MOV ES,word ptr [BP + 0x8]
1010:935d  268b5c04         MOV BX,word ptr ES:[SI + 0x4]
1010:9361  c1e302           SHL BX,0x2
1010:9364  66268b808600     MOV EAX,dword ptr ES:[BX + SI + 0x86]
1010:936a  668946fa         MOV dword ptr [BP + -0x6],EAX
1010:936e  8e46f0           MOV ES,word ptr [BP + -0x10]
1010:9371  8d9d2af1         LEA BX,[DI + 0xf12a]
1010:9375  26833f01         CMP word ptr ES:[BX],0x1
1010:9379  7505             JNZ 0x1010:9380
1010:937b  b82e07           MOV AX,0x72e
1010:937e  eb03             JMP 0x1010:9383
LAB_1010_9380:
1010:9380  b85c0e           MOV AX,0xe5c
LAB_1010_9383:
1010:9383  8946f4           MOV word ptr [BP + -0xc],AX
1010:9386  0bc0             OR AX,AX
1010:9388  0f8e1502         JLE 0x1010:95a1
1010:938c  8b76ea           MOV SI,word ptr [BP + -0x16]
1010:938f  897eee           MOV word ptr [BP + -0x12],DI
LAB_1010_9392:
1010:9392  8e46ec           MOV ES,word ptr [BP + -0x14]
1010:9395  66268b4418       MOV EAX,dword ptr ES:[SI + 0x18]
1010:939a  668946de         MOV dword ptr [BP + -0x22],EAX
1010:939e  660fbf46f4       MOVSX EAX,word ptr [BP + -0xc]
1010:93a3  663946de         CMP dword ptr [BP + -0x22],EAX
1010:93a7  7e05             JLE 0x1010:93ae
1010:93a9  8bc8             MOV CX,AX
1010:93ab  eb04             JMP 0x1010:93b1
LAB_1010_93ae:
1010:93ae  8b4ede           MOV CX,word ptr [BP + -0x22]
LAB_1010_93b1:
1010:93b1  894efe           MOV word ptr [BP + -0x2],CX
1010:93b4  33c0             XOR AX,AX
1010:93b6  ba0100           MOV DX,0x1
1010:93b9  262b04           SUB AX,word ptr ES:[SI]
1010:93bc  83da00           SBB DX,0x0
1010:93bf  8956f8           MOV word ptr [BP + -0x8],DX
1010:93c2  2bdb             SUB BX,BX
1010:93c4  3bd3             CMP DX,BX
1010:93c6  7f09             JG 0x1010:93d1
1010:93c8  7c04             JL 0x1010:93ce
1010:93ca  3bc1             CMP AX,CX
1010:93cc  7303             JNC 0x1010:93d1
LAB_1010_93ce:
1010:93ce  8946fe           MOV word ptr [BP + -0x2],AX
LAB_1010_93d1:
1010:93d1  8e46f0           MOV ES,word ptr [BP + -0x10]
1010:93d4  8d9d30f1         LEA BX,[DI + 0xf130]
1010:93d8  268b07           MOV AX,word ptr ES:[BX]
1010:93db  c45e06           LES BX,[BP + 0x6]
1010:93de  26c41f           LES BX,ES:[BX]
1010:93e1  26034730         ADD AX,word ptr ES:[BX + 0x30]
1010:93e5  8bc8             MOV CX,AX
1010:93e7  3d0800           CMP AX,0x8
1010:93ea  7e03             JLE 0x1010:93ef
1010:93ec  b90800           MOV CX,0x8
LAB_1010_93ef:
1010:93ef  894ef8           MOV word ptr [BP + -0x8],CX
1010:93f2  83f901           CMP CX,0x1
1010:93f5  7d05             JGE 0x1010:93fc
1010:93f7  c746f80100       MOV word ptr [BP + -0x8],0x1
LAB_1010_93fc:
1010:93fc  c45e06           LES BX,[BP + 0x6]
1010:93ff  2683bf981010     CMP word ptr ES:[BX + 0x1098],0x10
1010:9405  753d             JNZ 0x1010:9444
1010:9407  8e46f0           MOV ES,word ptr [BP + -0x10]
1010:940a  8d9d2af1         LEA BX,[DI + 0xf12a]
1010:940e  26833f01         CMP word ptr ES:[BX],0x1
1010:9412  7518             JNZ 0x1010:942c
1010:9414  ff76f8           PUSH word ptr [BP + -0x8]
1010:9417  66ff76fc         PUSH dword ptr [BP + -0x4]
1010:941b  ff76fa           PUSH word ptr [BP + -0x6]
1010:941e  8e46ec           MOV ES,word ptr [BP + -0x14]
1010:9421  6626ff34         PUSH dword ptr ES:[SI]
1010:9425  9a38000010       CALLF 0x1000:0038
1010:942a  eb54             JMP 0x1010:9480
LAB_1010_942c:
1010:942c  ff76f8           PUSH word ptr [BP + -0x8]
1010:942f  66ff76fc         PUSH dword ptr [BP + -0x4]
1010:9433  ff76fa           PUSH word ptr [BP + -0x6]
1010:9436  8e46ec           MOV ES,word ptr [BP + -0x14]
1010:9439  6626ff34         PUSH dword ptr ES:[SI]
1010:943d  9a70010010       CALLF 0x1000:0170
1010:9442  eb3c             JMP 0x1010:9480
LAB_1010_9444:
1010:9444  8e46f0           MOV ES,word ptr [BP + -0x10]
1010:9447  8d9d2af1         LEA BX,[DI + 0xf12a]
1010:944b  26833f01         CMP word ptr ES:[BX],0x1
1010:944f  7519             JNZ 0x1010:946a
1010:9451  ff76f8           PUSH word ptr [BP + -0x8]
1010:9454  66ff76fc         PUSH dword ptr [BP + -0x4]
1010:9458  ff76fa           PUSH word ptr [BP + -0x6]
1010:945b  8e46ec           MOV ES,word ptr [BP + -0x14]
1010:945e  6626ff34         PUSH dword ptr ES:[SI]
1010:9462  9a30030010       CALLF 0x1000:0330
1010:9467  eb17             JMP 0x1010:9480
LAB_1010_946a:
1010:946a  ff76f8           PUSH word ptr [BP + -0x8]
1010:946d  66ff76fc         PUSH dword ptr [BP + -0x4]
1010:9471  ff76fa           PUSH word ptr [BP + -0x6]
1010:9474  8e46ec           MOV ES,word ptr [BP + -0x14]
1010:9477  6626ff34         PUSH dword ptr ES:[SI]
1010:947b  9af8030010       CALLF 0x1000:03f8
LAB_1010_9480:
1010:9480  83c40c           ADD SP,0xc
1010:9483  8b46fe           MOV AX,word ptr [BP + -0x2]
1010:9486  99               CWD
1010:9487  8e46ec           MOV ES,word ptr [BP + -0x14]
1010:948a  26294418         SUB word ptr ES:[SI + 0x18],AX
1010:948e  2619541a         SBB word ptr ES:[SI + 0x1a],DX
1010:9492  8e46ec           MOV ES,word ptr [BP + -0x14]
1010:9495  2bdb             SUB BX,BX
1010:9497  8bc8             MOV CX,AX
1010:9499  26010c           ADD word ptr ES:[SI],CX
1010:949c  13da             ADC BX,DX
1010:949e  b96800           MOV CX,0x68
1010:94a1  d3e3             SHL BX,CL
1010:94a3  26015c02         ADD word ptr ES:[SI + 0x2],BX
1010:94a7  8b46fe           MOV AX,word ptr [BP + -0x2]
1010:94aa  2946f4           SUB word ptr [BP + -0xc],AX
1010:94ad  c45e06           LES BX,[BP + 0x6]
1010:94b0  2683bf981010     CMP word ptr ES:[BX + 0x1098],0x10
1010:94b6  7516             JNZ 0x1010:94ce
1010:94b8  8e46f0           MOV ES,word ptr [BP + -0x10]
1010:94bb  8d9d2af1         LEA BX,[DI + 0xf12a]
1010:94bf  26833f01         CMP word ptr ES:[BX],0x1
1010:94c3  7505             JNZ 0x1010:94ca
1010:94c5  c1e002           SHL AX,0x2
1010:94c8  eb13             JMP 0x1010:94dd
LAB_1010_94ca:
1010:94ca  03c0             ADD AX,AX
1010:94cc  eb0f             JMP 0x1010:94dd
LAB_1010_94ce:
1010:94ce  8e46f0           MOV ES,word ptr [BP + -0x10]
1010:94d1  8d9d2af1         LEA BX,[DI + 0xf12a]
1010:94d5  26833f01         CMP word ptr ES:[BX],0x1
1010:94d9  7402             JZ 0x1010:94dd
1010:94db  d1e8             SHR AX,0x1
LAB_1010_94dd:
1010:94dd  0146fa           ADD word ptr [BP + -0x6],AX
1010:94e0  8e46ec           MOV ES,word ptr [BP + -0x14]
1010:94e3  6626837c1800     CMP dword ptr ES:[SI + 0x18],0x0
1010:94e9  0f858800         JNZ 0x1010:9575
1010:94ed  8e46f0           MOV ES,word ptr [BP + -0x10]
1010:94f0  8d9d36f1         LEA BX,[DI + 0xf136]
1010:94f4  26833f01         CMP word ptr ES:[BX],0x1
1010:94f8  751e             JNZ 0x1010:9518
1010:94fa  8e46ec           MOV ES,word ptr [BP + -0x14]
1010:94fd  8d5cf4           LEA BX,[SI + -0xc]
1010:9500  66268b07         MOV EAX,dword ptr ES:[BX]
1010:9504  66268904         MOV dword ptr ES:[SI],EAX
1010:9508  8e46ec           MOV ES,word ptr [BP + -0x14]
1010:950b  66268b440c       MOV EAX,dword ptr ES:[SI + 0xc]
1010:9510  6626894418       MOV dword ptr ES:[SI + 0x18],EAX
1010:9515  eb5e             JMP 0x1010:9575
LAB_1010_9518:
1010:9518  268b05           MOV AX,word ptr ES:[DI]
1010:951b  8d5dfa           LEA BX,[DI + -0x6]
1010:951e  263907           CMP word ptr ES:[BX],AX
1010:9521  7e5f             JLE 0x1010:9582
1010:9523  8bd8             MOV BX,AX
1010:9525  035ee4           ADD BX,word ptr [BP + -0x1c]
1010:9528  c1e302           SHL BX,0x2
1010:952b  035e06           ADD BX,word ptr [BP + 0x6]
1010:952e  8e4608           MOV ES,word ptr [BP + 0x8]
1010:9531  66268b87ee07     MOV EAX,dword ptr ES:[BX + 0x7ee]
1010:9537  8e46ec           MOV ES,word ptr [BP + -0x14]
1010:953a  66268904         MOV dword ptr ES:[SI],EAX
1010:953e  8e46f0           MOV ES,word ptr [BP + -0x10]
1010:9541  268b1d           MOV BX,word ptr ES:[DI]
1010:9544  c1e302           SHL BX,0x2
1010:9547  035ee6           ADD BX,word ptr [BP + -0x1a]
1010:954a  8e46e8           MOV ES,word ptr [BP + -0x18]
1010:954d  66268b07         MOV EAX,dword ptr ES:[BX]
1010:9551  8e46ec           MOV ES,word ptr [BP + -0x14]
1010:9554  6626894418       MOV dword ptr ES:[SI + 0x18],EAX
1010:9559  8e46f0           MOV ES,word ptr [BP + -0x10]
1010:955c  26ff05           INC word ptr ES:[DI]
1010:955f  8a46f2           MOV AL,byte ptr [BP + -0xe]
1010:9562  50               PUSH AX
1010:9563  6a00             PUSH 0x0
1010:9565  c45e06           LES BX,[BP + 0x6]
1010:9568  26c41f           LES BX,ES:[BX]
1010:956b  6626ff770c       PUSH dword ptr ES:[BX + 0xc]
1010:9570  9ad25d1010       CALLF 0x1010:5dd2
LAB_1010_9575:
1010:9575  837ef400         CMP word ptr [BP + -0xc],0x0
1010:9579  0f8f15fe         JG 0x1010:9392
1010:957d  8b7eee           MOV DI,word ptr [BP + -0x12]
1010:9580  eb1f             JMP 0x1010:95a1
LAB_1010_9582:
1010:9582  8d9d12f1         LEA BX,[DI + 0xf112]
1010:9586  26c7070000       MOV word ptr ES:[BX],0x0
1010:958b  8a46f2           MOV AL,byte ptr [BP + -0xe]
1010:958e  50               PUSH AX
1010:958f  6a00             PUSH 0x0
1010:9591  c45e06           LES BX,[BP + 0x6]
1010:9594  26c41f           LES BX,ES:[BX]
1010:9597  6626ff770c       PUSH dword ptr ES:[BX + 0xc]
1010:959c  9ad25d1010       CALLF 0x1010:5dd2
LAB_1010_95a1:
1010:95a1  83c702           ADD DI,0x2
1010:95a4  8346ea04         ADD word ptr [BP + -0x16],0x4
1010:95a8  8146e65802       ADD word ptr [BP + -0x1a],0x258
1010:95ad  ff46f2           INC word ptr [BP + -0xe]
1010:95b0  8b7606           MOV SI,word ptr [BP + 0x6]
1010:95b3  8146e49600       ADD word ptr [BP + -0x1c],0x96
1010:95b8  817ee4c201       CMP word ptr [BP + -0x1c],0x1c2
1010:95bd  0f8c8afd         JL 0x1010:934b
1010:95c1  8e4608           MOV ES,word ptr [BP + 0x8]
1010:95c4  268b5c04         MOV BX,word ptr ES:[SI + 0x4]
1010:95c8  8bc3             MOV AX,BX
1010:95ca  c1e302           SHL BX,0x2
1010:95cd  268b888600       MOV CX,word ptr ES:[BX + SI + 0x86]
1010:95d2  268b908800       MOV DX,word ptr ES:[BX + SI + 0x88]
1010:95d7  8bd8             MOV BX,AX
1010:95d9  c1e305           SHL BX,0x5
1010:95dc  268988020f       MOV word ptr ES:[BX + SI + 0xf02],CX
1010:95e1  268990040f       MOV word ptr ES:[BX + SI + 0xf04],DX
1010:95e6  8b46e2           MOV AX,word ptr [BP + -0x1e]
1010:95e9  268b5c04         MOV BX,word ptr ES:[SI + 0x4]
1010:95ed  c1e305           SHL BX,0x5
1010:95f0  268980060f       MOV word ptr ES:[BX + SI + 0xf06],AX
1010:95f5  26c780080f0000   MOV word ptr ES:[BX + SI + 0xf08],0x0
1010:95fc  26ffb48210       PUSH word ptr ES:[SI + 0x1082]
1010:9601  268b4404         MOV AX,word ptr ES:[SI + 0x4]
1010:9605  c1e005           SHL AX,0x5
1010:9608  03c6             ADD AX,SI
1010:960a  05020f           ADD AX,0xf02
1010:960d  06               PUSH ES
1010:960e  50               PUSH AX
1010:960f  6a20             PUSH 0x20
1010:9611  9a0c02f012       CALLF 0x12f0:020c
1010:9616  8e4608           MOV ES,word ptr [BP + 0x8]
1010:9619  26ff4404         INC word ptr ES:[SI + 0x4]
1010:961d  268b849410       MOV AX,word ptr ES:[SI + 0x1094]
1010:9622  26394404         CMP word ptr ES:[SI + 0x4],AX
1010:9626  752a             JNZ 0x1010:9652
1010:9628  8e5e08           MOV DS,word ptr [BP + 0x8]
1010:962b  c744040000       MOV word ptr [SI + 0x4],0x0
LAB_1010_9630:
1010:9630  837c0600         CMP word ptr [SI + 0x6],0x0
1010:9634  7422             JZ 0x1010:9658
1010:9636  ff4c06           DEC word ptr [SI + 0x6]
1010:9639  751d             JNZ 0x1010:9658
1010:963b  16               PUSH SS
1010:963c  1f               POP DS
1010:963d  8e4608           MOV ES,word ptr [BP + 0x8]
1010:9640  26ffb48210       PUSH word ptr ES:[SI + 0x1082]
1010:9645  9a1402f012       CALLF 0x12f0:0214
LAB_1010_964a:
1010:964a  33c0             XOR AX,AX
1010:964c  5e               POP SI
1010:964d  5f               POP DI
1010:964e  c9               LEAVE
1010:964f  ca0800           RETF 0x8
LAB_1010_9652:
1010:9652  8e5e08           MOV DS,word ptr [BP + 0x8]
1010:9655  ebd9             JMP 0x1010:9630
LAB_1010_9658:
1010:9658  16               PUSH SS
1010:9659  1f               POP DS
1010:965a  ebee             JMP 0x1010:964a
LAB_1010_965c:
1010:965c  16               PUSH SS
1010:965d  1f               POP DS
1010:965e  b8ffff           MOV AX,0xffff
1010:9661  5e               POP SI
1010:9662  5f               POP DI
1010:9663  c9               LEAVE
1010:9664  ca0800           RETF 0x8

; ==== cd_CheckDrive ====
1010:96b0  55               PUSH BP
1010:96b1  8bec             MOV BP,SP
1010:96b3  57               PUSH DI
1010:96b4  56               PUSH SI
1010:96b5  8b7606           MOV SI,word ptr [BP + 0x6]
1010:96b8  668b460a         MOV EAX,dword ptr [BP + 0xa]
1010:96bc  8e4608           MOV ES,word ptr [BP + 0x8]
1010:96bf  66268904         MOV dword ptr ES:[SI],EAX
1010:96c3  662bc0           SUB EAX,EAX
1010:96c6  6626894404       MOV dword ptr ES:[SI + 0x4],EAX
1010:96cb  6626894408       MOV dword ptr ES:[SI + 0x8],EAX
1010:96d0  6626894410       MOV dword ptr ES:[SI + 0x10],EAX
1010:96d5  6626894414       MOV dword ptr ES:[SI + 0x14],EAX
1010:96da  26884418         MOV byte ptr ES:[SI + 0x18],AL
1010:96de  2689849e00       MOV word ptr ES:[SI + 0x9e],AX
1010:96e3  2689849c00       MOV word ptr ES:[SI + 0x9c],AX
1010:96e8  268984a000       MOV word ptr ES:[SI + 0xa0],AX
1010:96ed  268984a200       MOV word ptr ES:[SI + 0xa2],AX
1010:96f2  268984a400       MOV word ptr ES:[SI + 0xa4],AX
1010:96f7  680010           PUSH 0x1000
1010:96fa  8cc7             MOV DI,ES
1010:96fc  9a76830010       CALLF 0x1000:8376
1010:9701  83c402           ADD SP,0x2
1010:9704  8ec7             MOV ES,DI
1010:9706  268984a800       MOV word ptr ES:[SI + 0xa8],AX
1010:970b  268994aa00       MOV word ptr ES:[SI + 0xaa],DX
1010:9710  662bc0           SUB EAX,EAX
1010:9713  66268984ac00     MOV dword ptr ES:[SI + 0xac],EAX
1010:9719  6626c7440cffffffff MOV dword ptr ES:[SI + 0xc],0xffffffff
1010:9722  26c784a600ffff   MOV word ptr ES:[SI + 0xa6],0xffff
1010:9729  2689845a01       MOV word ptr ES:[SI + 0x15a],AX
1010:972e  662689845601     MOV dword ptr ES:[SI + 0x156],EAX
1010:9734  6a01             PUSH 0x1
1010:9736  9a6400f012       CALLF 0x12f0:0064
1010:973b  8bc6             MOV AX,SI
1010:973d  8bd7             MOV DX,DI
1010:973f  5e               POP SI
1010:9740  5f               POP DI
1010:9741  c9               LEAVE
1010:9742  ca0800           RETF 0x8

; ==== dat_FreeBuffers ====
1010:9746  55               PUSH BP
1010:9747  8bec             MOV BP,SP
1010:9749  56               PUSH SI
1010:974a  c47606           LES SI,[BP + 0x6]
1010:974d  662683bca80000   CMP dword ptr ES:[SI + 0xa8],0x0
1010:9754  7411             JZ 0x1010:9767
1010:9756  6626ffb4a800     PUSH dword ptr ES:[SI + 0xa8]
1010:975c  9aa4830010       CALLF 0x1000:83a4
1010:9761  83c404           ADD SP,0x4
1010:9764  8e4608           MOV ES,word ptr [BP + 0x8]
LAB_1010_9767:
1010:9767  26c784a2000000   MOV word ptr ES:[SI + 0xa2],0x0
1010:976e  2683bca40000     CMP word ptr ES:[SI + 0xa4],0x0
1010:9774  741a             JZ 0x1010:9790
1010:9776  8e4608           MOV ES,word ptr [BP + 0x8]
1010:9779  26ffb4a400       PUSH word ptr ES:[SI + 0xa4]
1010:977e  9a5400f012       CALLF 0x12f0:0054
1010:9783  8e4608           MOV ES,word ptr [BP + 0x8]
1010:9786  26c784a4000000   MOV word ptr ES:[SI + 0xa4],0x0
1010:978d  8e4608           MOV ES,word ptr [BP + 0x8]
LAB_1010_9790:
1010:9790  26c784a600ffff   MOV word ptr ES:[SI + 0xa6],0xffff
1010:9797  6626c7440cffffffff MOV dword ptr ES:[SI + 0xc],0xffffffff
1010:97a0  5e               POP SI
1010:97a1  c9               LEAVE
1010:97a2  ca0400           RETF 0x4

; ==== dat_Close ====
1010:97a6  55               PUSH BP
1010:97a7  8bec             MOV BP,SP
1010:97a9  56               PUSH SI
1010:97aa  c47606           LES SI,[BP + 0x6]
1010:97ad  26c784a2000000   MOV word ptr ES:[SI + 0xa2],0x0
1010:97b4  2683bca40000     CMP word ptr ES:[SI + 0xa4],0x0
1010:97ba  741a             JZ 0x1010:97d6
1010:97bc  8e4608           MOV ES,word ptr [BP + 0x8]
1010:97bf  26ffb4a400       PUSH word ptr ES:[SI + 0xa4]
1010:97c4  9a5400f012       CALLF 0x12f0:0054
1010:97c9  8e4608           MOV ES,word ptr [BP + 0x8]
1010:97cc  26c784a4000000   MOV word ptr ES:[SI + 0xa4],0x0
1010:97d3  8e4608           MOV ES,word ptr [BP + 0x8]
LAB_1010_97d6:
1010:97d6  26c784a600ffff   MOV word ptr ES:[SI + 0xa6],0xffff
1010:97dd  6626c7440cffffffff MOV dword ptr ES:[SI + 0xc],0xffffffff
1010:97e6  5e               POP SI
1010:97e7  c9               LEAVE
1010:97e8  ca0400           RETF 0x4

; ==== dat_FindDisc ====
1010:97ec  c86a0100         ENTER 0x16a,0x0
1010:97f0  57               PUSH DI
1010:97f1  56               PUSH SI
1010:97f2  b81010           MOV AX,0x1010
1010:97f5  1e               PUSH DS
1010:97f6  8d7ef6           LEA DI,[BP + -0xa]
1010:97f9  bea2aa           MOV SI,0xaaa2
1010:97fc  16               PUSH SS
1010:97fd  07               POP ES
1010:97fe  8ed8             MOV DS,AX
1010:9800  66a5             MOVSD ES:DI,SI
1010:9802  a5               MOVSW ES:DI,SI
1010:9803  1f               POP DS
1010:9804  c746fe0000       MOV word ptr [BP + -0x2],0x0
1010:9809  8d861aff         LEA AX,[BP + 0xff1a]
1010:980d  16               PUSH SS
1010:980e  50               PUSH AX
1010:980f  c45e06           LES BX,[BP + 0x6]
1010:9812  26c41f           LES BX,ES:[BX]
1010:9815  26c45f0c         LES BX,ES:[BX + 0xc]
1010:9819  6626ffb7ba03     PUSH dword ptr ES:[BX + 0x3ba]
1010:981f  9ae0811010       CALLF 0x1010:81e0
1010:9824  bbac39           MOV BX,0x39ac
1010:9827  b80810           MOV AX,0x1008
1010:982a  8bfb             MOV DI,BX
1010:982c  8db61aff         LEA SI,[BP + 0xff1a]
1010:9830  8ec0             MOV ES,AX
1010:9832  1e               PUSH DS
1010:9833  b9ffff           MOV CX,0xffff
1010:9836  33c0             XOR AX,AX
1010:9838  f2ae             SCASB.REPNE ES:DI
1010:983a  f7d1             NOT CX
1010:983c  2bf9             SUB DI,CX
1010:983e  8bd9             MOV BX,CX
1010:9840  87fe             XCHG SI,DI
1010:9842  1e               PUSH DS
1010:9843  06               PUSH ES
1010:9844  1f               POP DS
1010:9845  07               POP ES
1010:9846  b9ffff           MOV CX,0xffff
1010:9849  f2ae             SCASB.REPNE ES:DI
1010:984b  4f               DEC DI
1010:984c  8bcb             MOV CX,BX
1010:984e  d1e9             SHR CX,0x1
1010:9850  f3a5             MOVSW.REP ES:DI,SI
1010:9852  13c9             ADC CX,CX
1010:9854  f3a4             MOVSB.REP ES:DI,SI
1010:9856  1f               POP DS
1010:9857  bba8aa           MOV BX,0xaaa8
1010:985a  b81010           MOV AX,0x1010
1010:985d  8bfb             MOV DI,BX
1010:985f  8db61aff         LEA SI,[BP + 0xff1a]
1010:9863  8ec0             MOV ES,AX
1010:9865  1e               PUSH DS
1010:9866  b9ffff           MOV CX,0xffff
1010:9869  33c0             XOR AX,AX
1010:986b  f2ae             SCASB.REPNE ES:DI
1010:986d  f7d1             NOT CX
1010:986f  2bf9             SUB DI,CX
1010:9871  8bd9             MOV BX,CX
1010:9873  87fe             XCHG SI,DI
1010:9875  1e               PUSH DS
1010:9876  06               PUSH ES
1010:9877  1f               POP DS
1010:9878  07               POP ES
1010:9879  b9ffff           MOV CX,0xffff
1010:987c  f2ae             SCASB.REPNE ES:DI
1010:987e  4f               DEC DI
1010:987f  8bcb             MOV CX,BX
1010:9881  d1e9             SHR CX,0x1
1010:9883  f3a5             MOVSW.REP ES:DI,SI
1010:9885  13c9             ADC CX,CX
1010:9887  f3a4             MOVSB.REP ES:DI,SI
1010:9889  1f               POP DS
1010:988a  8d46ca           LEA AX,[BP + -0x36]
1010:988d  16               PUSH SS
1010:988e  50               PUSH AX
1010:988f  6a00             PUSH 0x0
1010:9891  8d861aff         LEA AX,[BP + 0xff1a]
1010:9895  16               PUSH SS
1010:9896  50               PUSH AX
1010:9897  9a7a100010       CALLF 0x1000:107a
1010:989c  83c40a           ADD SP,0xa
1010:989f  680810           PUSH 0x1008
1010:98a2  68f839           PUSH 0x39f8
1010:98a5  8d46e8           LEA AX,[BP + -0x18]
1010:98a8  16               PUSH SS
1010:98a9  50               PUSH AX
1010:98aa  9a52120010       CALLF 0x1000:1252
1010:98af  83c408           ADD SP,0x8
1010:98b2  0bc0             OR AX,AX
1010:98b4  0f845901         JZ 0x1010:9a11
1010:98b8  681010           PUSH 0x1010
1010:98bb  684c6e           PUSH 0x6e4c
1010:98be  8d46e8           LEA AX,[BP + -0x18]
LAB_1010_98c1:
1010:98c1  16               PUSH SS
1010:98c2  50               PUSH AX
1010:98c3  9a52120010       CALLF 0x1000:1252
1010:98c8  83c408           ADD SP,0x8
1010:98cb  0bc0             OR AX,AX
1010:98cd  7523             JNZ 0x1010:98f2
1010:98cf  bb0200           MOV BX,0x2
LAB_1010_98d2:
1010:98d2  895efc           MOV word ptr [BP + -0x4],BX
LAB_1010_98d5:
1010:98d5  8b46fc           MOV AX,word ptr [BP + -0x4]
1010:98d8  c45e06           LES BX,[BP + 0x6]
1010:98db  263987a600       CMP word ptr ES:[BX + 0xa6],AX
1010:98e0  0f849801         JZ 0x1010:9a7c
1010:98e4  2683bfa60001     CMP word ptr ES:[BX + 0xa6],0x1
1010:98ea  750c             JNZ 0x1010:98f8
1010:98ec  686b1b           PUSH 0x1b6b
1010:98ef  eb0a             JMP 0x1010:98fb
LAB_1010_98f2:
1010:98f2  8b5efe           MOV BX,word ptr [BP + -0x2]
1010:98f5  ebdb             JMP 0x1010:98d2
LAB_1010_98f8:
1010:98f8  686c1b           PUSH 0x1b6c
LAB_1010_98fb:
1010:98fb  6626ff37         PUSH dword ptr ES:[BX]
1010:98ff  9ace5b0810       CALLF 0x1008:5bce
1010:9904  8bf8             MOV DI,AX
1010:9906  8db696fe         LEA SI,[BP + 0xfe96]
1010:990a  8ec2             MOV ES,DX
1010:990c  1e               PUSH DS
1010:990d  b9ffff           MOV CX,0xffff
1010:9910  33c0             XOR AX,AX
1010:9912  f2ae             SCASB.REPNE ES:DI
1010:9914  f7d1             NOT CX
1010:9916  2bf9             SUB DI,CX
1010:9918  87fe             XCHG SI,DI
1010:991a  1e               PUSH DS
1010:991b  52               PUSH DX
1010:991c  1f               POP DS
1010:991d  07               POP ES
1010:991e  d1e9             SHR CX,0x1
1010:9920  f3a5             MOVSW.REP ES:DI,SI
1010:9922  13c9             ADC CX,CX
1010:9924  f3a4             MOVSB.REP ES:DI,SI
1010:9926  1f               POP DS
1010:9927  8d8696fe         LEA AX,[BP + 0xfe96]
1010:992b  16               PUSH SS
1010:992c  50               PUSH AX
1010:992d  c45e06           LES BX,[BP + 0x6]
1010:9930  26c41f           LES BX,ES:[BX]
1010:9933  6626ff7714       PUSH dword ptr ES:[BX + 0x14]
1010:9938  26c45f14         LES BX,ES:[BX + 0x14]
1010:993c  26c41f           LES BX,ES:[BX]
1010:993f  26ff9fe800       CALLF [BX + 0xe8]
1010:9944  8bf0             MOV SI,AX
1010:9946  83fe04           CMP SI,0x4
1010:9949  0f85d700         JNZ 0x1010:9a24
1010:994d  b81010           MOV AX,0x1010
1010:9950  1e               PUSH DS
1010:9951  8d7ef6           LEA DI,[BP + -0xa]
1010:9954  bea2aa           MOV SI,0xaaa2
1010:9957  16               PUSH SS
1010:9958  07               POP ES
1010:9959  8ed8             MOV DS,AX
1010:995b  66a5             MOVSD ES:DI,SI
1010:995d  a5               MOVSW ES:DI,SI
1010:995e  1f               POP DS
1010:995f  c746fe0000       MOV word ptr [BP + -0x2],0x0
1010:9964  8d861aff         LEA AX,[BP + 0xff1a]
1010:9968  16               PUSH SS
1010:9969  50               PUSH AX
1010:996a  c45e06           LES BX,[BP + 0x6]
1010:996d  26c41f           LES BX,ES:[BX]
1010:9970  26c45f0c         LES BX,ES:[BX + 0xc]
1010:9974  6626ffb7ba03     PUSH dword ptr ES:[BX + 0x3ba]
1010:997a  9ae0811010       CALLF 0x1010:81e0
1010:997f  bbac39           MOV BX,0x39ac
1010:9982  b80810           MOV AX,0x1008
1010:9985  8bfb             MOV DI,BX
1010:9987  8db61aff         LEA SI,[BP + 0xff1a]
1010:998b  8ec0             MOV ES,AX
1010:998d  1e               PUSH DS
1010:998e  b9ffff           MOV CX,0xffff
1010:9991  33c0             XOR AX,AX
1010:9993  f2ae             SCASB.REPNE ES:DI
1010:9995  f7d1             NOT CX
1010:9997  2bf9             SUB DI,CX
1010:9999  8bd9             MOV BX,CX
1010:999b  87fe             XCHG SI,DI
1010:999d  1e               PUSH DS
1010:999e  06               PUSH ES
1010:999f  1f               POP DS
1010:99a0  07               POP ES
1010:99a1  b9ffff           MOV CX,0xffff
1010:99a4  f2ae             SCASB.REPNE ES:DI
1010:99a6  4f               DEC DI
1010:99a7  8bcb             MOV CX,BX
1010:99a9  d1e9             SHR CX,0x1
1010:99ab  f3a5             MOVSW.REP ES:DI,SI
1010:99ad  13c9             ADC CX,CX
1010:99af  f3a4             MOVSB.REP ES:DI,SI
1010:99b1  1f               POP DS
1010:99b2  bba8aa           MOV BX,0xaaa8
1010:99b5  b81010           MOV AX,0x1010
1010:99b8  8bfb             MOV DI,BX
1010:99ba  8db61aff         LEA SI,[BP + 0xff1a]
1010:99be  8ec0             MOV ES,AX
1010:99c0  1e               PUSH DS
1010:99c1  b9ffff           MOV CX,0xffff
1010:99c4  33c0             XOR AX,AX
1010:99c6  f2ae             SCASB.REPNE ES:DI
1010:99c8  f7d1             NOT CX
1010:99ca  2bf9             SUB DI,CX
1010:99cc  8bd9             MOV BX,CX
1010:99ce  87fe             XCHG SI,DI
1010:99d0  1e               PUSH DS
1010:99d1  06               PUSH ES
1010:99d2  1f               POP DS
1010:99d3  07               POP ES
1010:99d4  b9ffff           MOV CX,0xffff
1010:99d7  f2ae             SCASB.REPNE ES:DI
1010:99d9  4f               DEC DI
1010:99da  8bcb             MOV CX,BX
1010:99dc  d1e9             SHR CX,0x1
1010:99de  f3a5             MOVSW.REP ES:DI,SI
1010:99e0  13c9             ADC CX,CX
1010:99e2  f3a4             MOVSB.REP ES:DI,SI
1010:99e4  1f               POP DS
1010:99e5  8d469e           LEA AX,[BP + -0x62]
1010:99e8  16               PUSH SS
1010:99e9  50               PUSH AX
1010:99ea  6a00             PUSH 0x0
1010:99ec  8d861aff         LEA AX,[BP + 0xff1a]
1010:99f0  16               PUSH SS
1010:99f1  50               PUSH AX
1010:99f2  9a7a100010       CALLF 0x1000:107a
1010:99f7  83c40a           ADD SP,0xa
1010:99fa  680810           PUSH 0x1008
1010:99fd  68f839           PUSH 0x39f8
1010:9a00  8d46bc           LEA AX,[BP + -0x44]
1010:9a03  16               PUSH SS
1010:9a04  50               PUSH AX
1010:9a05  9a52120010       CALLF 0x1000:1252
1010:9a0a  83c408           ADD SP,0x8
1010:9a0d  0bc0             OR AX,AX
1010:9a0f  7507             JNZ 0x1010:9a18
LAB_1010_9a11:
1010:9a11  bb0100           MOV BX,0x1
1010:9a14  e9bbfe           JMP 0x1010:98d2
LAB_1010_9a18:
1010:9a18  681010           PUSH 0x1010
1010:9a1b  684c6e           PUSH 0x6e4c
1010:9a1e  8d46bc           LEA AX,[BP + -0x44]
1010:9a21  e99dfe           JMP 0x1010:98c1
LAB_1010_9a24:
1010:9a24  83fe03           CMP SI,0x3
1010:9a27  742d             JZ 0x1010:9a56
1010:9a29  83fe02           CMP SI,0x2
1010:9a2c  0f85a5fe         JNZ 0x1010:98d5
1010:9a30  8b7606           MOV SI,word ptr [BP + 0x6]
1010:9a33  8e4608           MOV ES,word ptr [BP + 0x8]
1010:9a36  26c7845a010100   MOV word ptr ES:[SI + 0x15a],0x1
1010:9a3d  666a00           PUSH 0x0
1010:9a40  26c41c           LES BX,ES:[SI]
1010:9a43  6626ff770c       PUSH dword ptr ES:[BX + 0xc]
1010:9a48  9a62321010       CALLF 0x1010:3262
1010:9a4d  b80200           MOV AX,0x2
1010:9a50  5e               POP SI
1010:9a51  5f               POP DI
1010:9a52  c9               LEAVE
1010:9a53  ca0400           RETF 0x4
LAB_1010_9a56:
1010:9a56  8b7606           MOV SI,word ptr [BP + 0x6]
1010:9a59  8e4608           MOV ES,word ptr [BP + 0x8]
1010:9a5c  26c7845a010100   MOV word ptr ES:[SI + 0x15a],0x1
1010:9a63  666a00           PUSH 0x0
1010:9a66  26c41c           LES BX,ES:[SI]
1010:9a69  6626ff770c       PUSH dword ptr ES:[BX + 0xc]
1010:9a6e  9a62321010       CALLF 0x1010:3262
1010:9a73  b80400           MOV AX,0x4
1010:9a76  5e               POP SI
1010:9a77  5f               POP DI
1010:9a78  c9               LEAVE
1010:9a79  ca0400           RETF 0x4
LAB_1010_9a7c:
1010:9a7c  33c0             XOR AX,AX
1010:9a7e  5e               POP SI
1010:9a7f  5f               POP DI
1010:9a80  c9               LEAVE
1010:9a81  ca0400           RETF 0x4

; ==== dat_OpenByName ====
1010:9a84  c88c0000         ENTER 0x8c,0x0
1010:9a88  57               PUSH DI
1010:9a89  56               PUSH SI
1010:9a8a  8b7606           MOV SI,word ptr [BP + 0x6]
1010:9a8d  8e4608           MOV ES,word ptr [BP + 0x8]
1010:9a90  26c784a600ffff   MOV word ptr ES:[SI + 0xa6],0xffff
1010:9a97  6a2e             PUSH 0x2e
1010:9a99  66ff760a         PUSH dword ptr [BP + 0xa]
1010:9a9d  9afe120010       CALLF 0x1000:12fe
1010:9aa2  83c406           ADD SP,0x6
1010:9aa5  8bf8             MOV DI,AX
1010:9aa7  8956fe           MOV word ptr [BP + -0x2],DX
1010:9aaa  0bd0             OR DX,AX
1010:9aac  7416             JZ 0x1010:9ac4
1010:9aae  8e4608           MOV ES,word ptr [BP + 0x8]
1010:9ab1  8e5efe           MOV DS,word ptr [BP + -0x2]
1010:9ab4  4f               DEC DI
1010:9ab5  803d31           CMP byte ptr [DI],0x31
1010:9ab8  7510             JNZ 0x1010:9aca
1010:9aba  26c784a6000100   MOV word ptr ES:[SI + 0xa6],0x1
1010:9ac1  eb16             JMP 0x1010:9ad9
LAB_1010_9ac4:
1010:9ac4  8e4608           MOV ES,word ptr [BP + 0x8]
1010:9ac7  eb10             JMP 0x1010:9ad9
LAB_1010_9aca:
1010:9aca  8e5efe           MOV DS,word ptr [BP + -0x2]
1010:9acd  803d32           CMP byte ptr [DI],0x32
1010:9ad0  7507             JNZ 0x1010:9ad9
1010:9ad2  26c784a6000200   MOV word ptr ES:[SI + 0xa6],0x2
LAB_1010_9ad9:
1010:9ad9  2683bca60000     CMP word ptr ES:[SI + 0xa6],0x0
1010:9adf  7d0b             JGE 0x1010:9aec
1010:9ae1  b80800           MOV AX,0x8
1010:9ae4  16               PUSH SS
1010:9ae5  1f               POP DS
1010:9ae6  5e               POP SI
1010:9ae7  5f               POP DI
1010:9ae8  c9               LEAVE
1010:9ae9  ca0800           RETF 0x8
LAB_1010_9aec:
1010:9aec  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:9aef  2683bfa40000     CMP word ptr ES:[BX + 0xa4],0x0
1010:9af5  0f8ea900         JLE 0x1010:9ba2
1010:9af9  0f84ab00         JZ 0x1010:9ba8
1010:9afd  16               PUSH SS
1010:9afe  1f               POP DS
1010:9aff  8e4608           MOV ES,word ptr [BP + 0x8]
1010:9b02  26ffb7a400       PUSH word ptr ES:[BX + 0xa4]
1010:9b07  9a5400f012       CALLF 0x12f0:0054
LAB_1010_9b0c:
1010:9b0c  c45e06           LES BX,[BP + 0x6]
1010:9b0f  26c787a4000000   MOV word ptr ES:[BX + 0xa4],0x0
LAB_1010_9b16:
1010:9b16  8d8678ff         LEA AX,[BP + 0xff78]
1010:9b1a  16               PUSH SS
1010:9b1b  50               PUSH AX
1010:9b1c  c45e06           LES BX,[BP + 0x6]
1010:9b1f  26c41f           LES BX,ES:[BX]
1010:9b22  26c45f0c         LES BX,ES:[BX + 0xc]
1010:9b26  6626ffb7ba03     PUSH dword ptr ES:[BX + 0x3ba]
1010:9b2c  9ae0811010       CALLF 0x1010:81e0
1010:9b31  bbac39           MOV BX,0x39ac
1010:9b34  b80810           MOV AX,0x1008
1010:9b37  8bfb             MOV DI,BX
1010:9b39  8db678ff         LEA SI,[BP + 0xff78]
1010:9b3d  8ec0             MOV ES,AX
1010:9b3f  1e               PUSH DS
1010:9b40  b9ffff           MOV CX,0xffff
1010:9b43  33c0             XOR AX,AX
1010:9b45  f2ae             SCASB.REPNE ES:DI
1010:9b47  f7d1             NOT CX
1010:9b49  2bf9             SUB DI,CX
1010:9b4b  51               PUSH CX
1010:9b4c  87fe             XCHG SI,DI
1010:9b4e  1e               PUSH DS
1010:9b4f  06               PUSH ES
1010:9b50  1f               POP DS
1010:9b51  07               POP ES
1010:9b52  b9ffff           MOV CX,0xffff
1010:9b55  f2ae             SCASB.REPNE ES:DI
1010:9b57  4f               DEC DI
1010:9b58  59               POP CX
1010:9b59  d1e9             SHR CX,0x1
1010:9b5b  f3a5             MOVSW.REP ES:DI,SI
1010:9b5d  13c9             ADC CX,CX
1010:9b5f  f3a4             MOVSB.REP ES:DI,SI
1010:9b61  1f               POP DS
1010:9b62  8db678ff         LEA SI,[BP + 0xff78]
1010:9b66  1e               PUSH DS
1010:9b67  c47e0a           LES DI,[BP + 0xa]
1010:9b6a  b9ffff           MOV CX,0xffff
1010:9b6d  f2ae             SCASB.REPNE ES:DI
1010:9b6f  f7d1             NOT CX
1010:9b71  2bf9             SUB DI,CX
1010:9b73  8bd9             MOV BX,CX
1010:9b75  87fe             XCHG SI,DI
1010:9b77  1e               PUSH DS
1010:9b78  06               PUSH ES
1010:9b79  1f               POP DS
1010:9b7a  07               POP ES
1010:9b7b  b9ffff           MOV CX,0xffff
1010:9b7e  f2ae             SCASB.REPNE ES:DI
1010:9b80  4f               DEC DI
1010:9b81  8bcb             MOV CX,BX
1010:9b83  d1e9             SHR CX,0x1
1010:9b85  f3a5             MOVSW.REP ES:DI,SI
1010:9b87  13c9             ADC CX,CX
1010:9b89  f3a4             MOVSB.REP ES:DI,SI
1010:9b8b  1f               POP DS
1010:9b8c  66ff7606         PUSH dword ptr [BP + 0x6]
1010:9b90  9aec971010       CALLF 0x1010:97ec
1010:9b95  8946fe           MOV word ptr [BP + -0x2],AX
1010:9b98  0bc0             OR AX,AX
1010:9b9a  7412             JZ 0x1010:9bae
1010:9b9c  5e               POP SI
1010:9b9d  5f               POP DI
1010:9b9e  c9               LEAVE
1010:9b9f  ca0800           RETF 0x8
LAB_1010_9ba2:
1010:9ba2  16               PUSH SS
1010:9ba3  1f               POP DS
1010:9ba4  e96fff           JMP 0x1010:9b16
LAB_1010_9ba8:
1010:9ba8  16               PUSH SS
1010:9ba9  1f               POP DS
1010:9baa  e95fff           JMP 0x1010:9b0c
LAB_1010_9bae:
1010:9bae  8b7606           MOV SI,word ptr [BP + 0x6]
1010:9bb1  8d8678ff         LEA AX,[BP + 0xff78]
1010:9bb5  16               PUSH SS
1010:9bb6  50               PUSH AX
1010:9bb7  8bc6             MOV AX,SI
1010:9bb9  8b5608           MOV DX,word ptr [BP + 0x8]
1010:9bbc  05a400           ADD AX,0xa4
1010:9bbf  52               PUSH DX
1010:9bc0  50               PUSH AX
1010:9bc1  52               PUSH DX
1010:9bc2  56               PUSH SI
1010:9bc3  898674ff         MOV word ptr [BP + 0xff74],AX
1010:9bc7  899676ff         MOV word ptr [BP + 0xff76],DX
1010:9bcb  9af8a61010       CALLF 0x1010:a6f8
1010:9bd0  c49e74ff         LES BX,[BP + 0xff74]
1010:9bd4  26833fff         CMP word ptr ES:[BX],-0x1
1010:9bd8  7514             JNZ 0x1010:9bee
1010:9bda  8e4608           MOV ES,word ptr [BP + 0x8]
1010:9bdd  26c784a600ffff   MOV word ptr ES:[SI + 0xa6],0xffff
1010:9be4  b80800           MOV AX,0x8
1010:9be7  5e               POP SI
1010:9be8  5f               POP DI
1010:9be9  c9               LEAVE
1010:9bea  ca0800           RETF 0x8
LAB_1010_9bee:
1010:9bee  33c0             XOR AX,AX
1010:9bf0  5e               POP SI
1010:9bf1  5f               POP DI
1010:9bf2  c9               LEAVE
1010:9bf3  ca0800           RETF 0x8

; ==== dat_GetCurrentDisc ====
1010:9bf6  55               PUSH BP
1010:9bf7  8bec             MOV BP,SP
1010:9bf9  c45e06           LES BX,[BP + 0x6]
1010:9bfc  268b87a600       MOV AX,word ptr ES:[BX + 0xa6]
1010:9c01  c9               LEAVE
1010:9c02  ca0400           RETF 0x4

; ==== dat_OpenGroup ====
1010:9c06  c8060100         ENTER 0x106,0x0
1010:9c0a  57               PUSH DI
1010:9c0b  56               PUSH SI
1010:9c0c  c45e06           LES BX,[BP + 0x6]
1010:9c0f  26c41f           LES BX,ES:[BX]
1010:9c12  6626ff7708       PUSH dword ptr ES:[BX + 0x8]
1010:9c17  9a78241010       CALLF 0x1010:2478
1010:9c1c  8846fd           MOV byte ptr [BP + -0x3],AL
1010:9c1f  3c02             CMP AL,0x2
1010:9c21  0f85e102         JNZ 0x1010:9f06
1010:9c25  8e4608           MOV ES,word ptr [BP + 0x8]
1010:9c28  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:9c2b  2683bfa40000     CMP word ptr ES:[BX + 0xa4],0x0
1010:9c31  740a             JZ 0x1010:9c3d
1010:9c33  2683bfa400ff     CMP word ptr ES:[BX + 0xa4],-0x1
1010:9c39  0f85cc02         JNZ 0x1010:9f09
LAB_1010_9c3d:
1010:9c3d  2683bf5a0100     CMP word ptr ES:[BX + 0x15a],0x0
1010:9c43  0f847b03         JZ 0x1010:9fc2
1010:9c47  b81010           MOV AX,0x1010
1010:9c4a  1e               PUSH DS
1010:9c4b  8d7ef6           LEA DI,[BP + -0xa]
1010:9c4e  bea2aa           MOV SI,0xaaa2
1010:9c51  16               PUSH SS
1010:9c52  07               POP ES
1010:9c53  8ed8             MOV DS,AX
1010:9c55  66a5             MOVSD ES:DI,SI
1010:9c57  a5               MOVSW ES:DI,SI
1010:9c58  1f               POP DS
1010:9c59  c746fe0000       MOV word ptr [BP + -0x2],0x0
1010:9c5e  8d86fefe         LEA AX,[BP + 0xfefe]
1010:9c62  16               PUSH SS
1010:9c63  50               PUSH AX
1010:9c64  c45e06           LES BX,[BP + 0x6]
1010:9c67  26c41f           LES BX,ES:[BX]
1010:9c6a  26c45f0c         LES BX,ES:[BX + 0xc]
1010:9c6e  6626ffb7ba03     PUSH dword ptr ES:[BX + 0x3ba]
1010:9c74  9ae0811010       CALLF 0x1010:81e0
1010:9c79  bbac39           MOV BX,0x39ac
1010:9c7c  b80810           MOV AX,0x1008
1010:9c7f  8bfb             MOV DI,BX
1010:9c81  8db6fefe         LEA SI,[BP + 0xfefe]
1010:9c85  8ec0             MOV ES,AX
1010:9c87  1e               PUSH DS
1010:9c88  b9ffff           MOV CX,0xffff
1010:9c8b  33c0             XOR AX,AX
1010:9c8d  f2ae             SCASB.REPNE ES:DI
1010:9c8f  f7d1             NOT CX
1010:9c91  2bf9             SUB DI,CX
1010:9c93  8bd9             MOV BX,CX
1010:9c95  87fe             XCHG SI,DI
1010:9c97  1e               PUSH DS
1010:9c98  06               PUSH ES
1010:9c99  1f               POP DS
1010:9c9a  07               POP ES
1010:9c9b  b9ffff           MOV CX,0xffff
1010:9c9e  f2ae             SCASB.REPNE ES:DI
1010:9ca0  4f               DEC DI
1010:9ca1  8bcb             MOV CX,BX
1010:9ca3  d1e9             SHR CX,0x1
1010:9ca5  f3a5             MOVSW.REP ES:DI,SI
1010:9ca7  13c9             ADC CX,CX
1010:9ca9  f3a4             MOVSB.REP ES:DI,SI
1010:9cab  1f               POP DS
1010:9cac  bba8aa           MOV BX,0xaaa8
1010:9caf  b81010           MOV AX,0x1010
1010:9cb2  8bfb             MOV DI,BX
1010:9cb4  8db6fefe         LEA SI,[BP + 0xfefe]
1010:9cb8  8ec0             MOV ES,AX
1010:9cba  1e               PUSH DS
1010:9cbb  b9ffff           MOV CX,0xffff
1010:9cbe  33c0             XOR AX,AX
1010:9cc0  f2ae             SCASB.REPNE ES:DI
1010:9cc2  f7d1             NOT CX
1010:9cc4  2bf9             SUB DI,CX
1010:9cc6  8bd9             MOV BX,CX
1010:9cc8  87fe             XCHG SI,DI
1010:9cca  1e               PUSH DS
1010:9ccb  06               PUSH ES
1010:9ccc  1f               POP DS
1010:9ccd  07               POP ES
1010:9cce  b9ffff           MOV CX,0xffff
1010:9cd1  f2ae             SCASB.REPNE ES:DI
1010:9cd3  4f               DEC DI
1010:9cd4  8bcb             MOV CX,BX
1010:9cd6  d1e9             SHR CX,0x1
1010:9cd8  f3a5             MOVSW.REP ES:DI,SI
1010:9cda  13c9             ADC CX,CX
1010:9cdc  f3a4             MOVSB.REP ES:DI,SI
1010:9cde  1f               POP DS
1010:9cdf  8d46ae           LEA AX,[BP + -0x52]
1010:9ce2  16               PUSH SS
1010:9ce3  50               PUSH AX
1010:9ce4  6a00             PUSH 0x0
1010:9ce6  8d86fefe         LEA AX,[BP + 0xfefe]
1010:9cea  16               PUSH SS
1010:9ceb  50               PUSH AX
1010:9cec  9a7a100010       CALLF 0x1000:107a
1010:9cf1  83c40a           ADD SP,0xa
1010:9cf4  b8f839           MOV AX,0x39f8
1010:9cf7  b90810           MOV CX,0x1008
1010:9cfa  8986fafe         MOV word ptr [BP + 0xfefa],AX
1010:9cfe  898efcfe         MOV word ptr [BP + 0xfefc],CX
1010:9d02  51               PUSH CX
1010:9d03  50               PUSH AX
1010:9d04  8d46cc           LEA AX,[BP + -0x34]
1010:9d07  16               PUSH SS
1010:9d08  50               PUSH AX
1010:9d09  9a52120010       CALLF 0x1000:1252
1010:9d0e  83c408           ADD SP,0x8
1010:9d11  0bc0             OR AX,AX
1010:9d13  0f842001         JZ 0x1010:9e37
1010:9d17  681010           PUSH 0x1010
1010:9d1a  684c6e           PUSH 0x6e4c
1010:9d1d  8d46cc           LEA AX,[BP + -0x34]
LAB_1010_9d20:
1010:9d20  16               PUSH SS
1010:9d21  50               PUSH AX
1010:9d22  9a52120010       CALLF 0x1000:1252
1010:9d27  83c408           ADD SP,0x8
1010:9d2a  0bc0             OR AX,AX
1010:9d2c  0f850e01         JNZ 0x1010:9e3e
1010:9d30  bb0200           MOV BX,0x2
LAB_1010_9d33:
1010:9d33  8bfb             MOV DI,BX
LAB_1010_9d35:
1010:9d35  83ff01           CMP DI,0x1
1010:9d38  0f846c01         JZ 0x1010:9ea8
1010:9d3c  83ff02           CMP DI,0x2
1010:9d3f  0f846501         JZ 0x1010:9ea8
1010:9d43  68691b           PUSH 0x1b69
1010:9d46  c45e06           LES BX,[BP + 0x6]
1010:9d49  6626ff37         PUSH dword ptr ES:[BX]
1010:9d4d  9ace5b0810       CALLF 0x1008:5bce
1010:9d52  52               PUSH DX
1010:9d53  50               PUSH AX
1010:9d54  c45e06           LES BX,[BP + 0x6]
1010:9d57  26c41f           LES BX,ES:[BX]
1010:9d5a  6626ff7714       PUSH dword ptr ES:[BX + 0x14]
1010:9d5f  26c45f14         LES BX,ES:[BX + 0x14]
1010:9d63  26c41f           LES BX,ES:[BX]
1010:9d66  26ff9fe800       CALLF [BX + 0xe8]
1010:9d6b  8bf0             MOV SI,AX
1010:9d6d  83fe04           CMP SI,0x4
1010:9d70  0f85dc00         JNZ 0x1010:9e50
1010:9d74  b81010           MOV AX,0x1010
1010:9d77  1e               PUSH DS
1010:9d78  8d7ef6           LEA DI,[BP + -0xa]
1010:9d7b  bea2aa           MOV SI,0xaaa2
1010:9d7e  16               PUSH SS
1010:9d7f  07               POP ES
1010:9d80  8ed8             MOV DS,AX
1010:9d82  66a5             MOVSD ES:DI,SI
1010:9d84  a5               MOVSW ES:DI,SI
1010:9d85  1f               POP DS
1010:9d86  c746fe0000       MOV word ptr [BP + -0x2],0x0
1010:9d8b  8d86fefe         LEA AX,[BP + 0xfefe]
1010:9d8f  16               PUSH SS
1010:9d90  50               PUSH AX
1010:9d91  c45e06           LES BX,[BP + 0x6]
1010:9d94  26c41f           LES BX,ES:[BX]
1010:9d97  26c45f0c         LES BX,ES:[BX + 0xc]
1010:9d9b  6626ffb7ba03     PUSH dword ptr ES:[BX + 0x3ba]
1010:9da1  9ae0811010       CALLF 0x1010:81e0
1010:9da6  bbac39           MOV BX,0x39ac
1010:9da9  b80810           MOV AX,0x1008
1010:9dac  8bfb             MOV DI,BX
1010:9dae  8db6fefe         LEA SI,[BP + 0xfefe]
1010:9db2  8ec0             MOV ES,AX
1010:9db4  1e               PUSH DS
1010:9db5  b9ffff           MOV CX,0xffff
1010:9db8  33c0             XOR AX,AX
1010:9dba  f2ae             SCASB.REPNE ES:DI
1010:9dbc  f7d1             NOT CX
1010:9dbe  2bf9             SUB DI,CX
1010:9dc0  8bd9             MOV BX,CX
1010:9dc2  87fe             XCHG SI,DI
1010:9dc4  1e               PUSH DS
1010:9dc5  06               PUSH ES
1010:9dc6  1f               POP DS
1010:9dc7  07               POP ES
1010:9dc8  b9ffff           MOV CX,0xffff
1010:9dcb  f2ae             SCASB.REPNE ES:DI
1010:9dcd  4f               DEC DI
1010:9dce  8bcb             MOV CX,BX
1010:9dd0  d1e9             SHR CX,0x1
1010:9dd2  f3a5             MOVSW.REP ES:DI,SI
1010:9dd4  13c9             ADC CX,CX
1010:9dd6  f3a4             MOVSB.REP ES:DI,SI
1010:9dd8  1f               POP DS
1010:9dd9  bba8aa           MOV BX,0xaaa8
1010:9ddc  b81010           MOV AX,0x1010
1010:9ddf  8bfb             MOV DI,BX
1010:9de1  8db6fefe         LEA SI,[BP + 0xfefe]
1010:9de5  8ec0             MOV ES,AX
1010:9de7  1e               PUSH DS
1010:9de8  b9ffff           MOV CX,0xffff
1010:9deb  33c0             XOR AX,AX
1010:9ded  f2ae             SCASB.REPNE ES:DI
1010:9def  f7d1             NOT CX
1010:9df1  2bf9             SUB DI,CX
1010:9df3  8bd9             MOV BX,CX
1010:9df5  87fe             XCHG SI,DI
1010:9df7  1e               PUSH DS
1010:9df8  06               PUSH ES
1010:9df9  1f               POP DS
1010:9dfa  07               POP ES
1010:9dfb  b9ffff           MOV CX,0xffff
1010:9dfe  f2ae             SCASB.REPNE ES:DI
1010:9e00  4f               DEC DI
1010:9e01  8bcb             MOV CX,BX
1010:9e03  d1e9             SHR CX,0x1
1010:9e05  f3a5             MOVSW.REP ES:DI,SI
1010:9e07  13c9             ADC CX,CX
1010:9e09  f3a4             MOVSB.REP ES:DI,SI
1010:9e0b  1f               POP DS
1010:9e0c  8d4682           LEA AX,[BP + -0x7e]
1010:9e0f  16               PUSH SS
1010:9e10  50               PUSH AX
1010:9e11  6a00             PUSH 0x0
1010:9e13  8d86fefe         LEA AX,[BP + 0xfefe]
1010:9e17  16               PUSH SS
1010:9e18  50               PUSH AX
1010:9e19  9a7a100010       CALLF 0x1000:107a
1010:9e1e  83c40a           ADD SP,0xa
1010:9e21  66ffb6fafe       PUSH dword ptr [BP + 0xfefa]
1010:9e26  8d46a0           LEA AX,[BP + -0x60]
1010:9e29  16               PUSH SS
1010:9e2a  50               PUSH AX
1010:9e2b  9a52120010       CALLF 0x1000:1252
1010:9e30  83c408           ADD SP,0x8
1010:9e33  0bc0             OR AX,AX
1010:9e35  750d             JNZ 0x1010:9e44
LAB_1010_9e37:
1010:9e37  bb0100           MOV BX,0x1
1010:9e3a  e9f6fe           JMP 0x1010:9d33
LAB_1010_9e3e:
1010:9e3e  8b5efe           MOV BX,word ptr [BP + -0x2]
1010:9e41  e9effe           JMP 0x1010:9d33
LAB_1010_9e44:
1010:9e44  681010           PUSH 0x1010
1010:9e47  684c6e           PUSH 0x6e4c
1010:9e4a  8d46a0           LEA AX,[BP + -0x60]
1010:9e4d  e9d0fe           JMP 0x1010:9d20
LAB_1010_9e50:
1010:9e50  83fe03           CMP SI,0x3
1010:9e53  742d             JZ 0x1010:9e82
1010:9e55  83fe02           CMP SI,0x2
1010:9e58  0f85d9fe         JNZ 0x1010:9d35
1010:9e5c  8b7606           MOV SI,word ptr [BP + 0x6]
1010:9e5f  8e4608           MOV ES,word ptr [BP + 0x8]
1010:9e62  26c7845a010100   MOV word ptr ES:[SI + 0x15a],0x1
1010:9e69  666a00           PUSH 0x0
1010:9e6c  26c41c           LES BX,ES:[SI]
1010:9e6f  6626ff770c       PUSH dword ptr ES:[BX + 0xc]
1010:9e74  9a62321010       CALLF 0x1010:3262
1010:9e79  b80200           MOV AX,0x2
1010:9e7c  5e               POP SI
1010:9e7d  5f               POP DI
1010:9e7e  c9               LEAVE
1010:9e7f  ca0c00           RETF 0xc
LAB_1010_9e82:
1010:9e82  8b7606           MOV SI,word ptr [BP + 0x6]
1010:9e85  8e4608           MOV ES,word ptr [BP + 0x8]
1010:9e88  26c7845a010000   MOV word ptr ES:[SI + 0x15a],0x0
1010:9e8f  666a00           PUSH 0x0
1010:9e92  26c41c           LES BX,ES:[SI]
1010:9e95  6626ff770c       PUSH dword ptr ES:[BX + 0xc]
1010:9e9a  9a62321010       CALLF 0x1010:3262
1010:9e9f  b80400           MOV AX,0x4
1010:9ea2  5e               POP SI
1010:9ea3  5f               POP DI
1010:9ea4  c9               LEAVE
1010:9ea5  ca0c00           RETF 0xc
LAB_1010_9ea8:
1010:9ea8  c45e06           LES BX,[BP + 0x6]
1010:9eab  4f               DEC DI
1010:9eac  26c7875a010000   MOV word ptr ES:[BX + 0x15a],0x0
1010:9eb3  750b             JNZ 0x1010:9ec0
1010:9eb5  8d76da           LEA SI,[BP + -0x26]
1010:9eb8  1e               PUSH DS
1010:9eb9  c4befafe         LES DI,[BP + 0xfefa]
1010:9ebd  eb0f             JMP 0x1010:9ece
LAB_1010_9ec0:
1010:9ec0  bb4c6e           MOV BX,0x6e4c
1010:9ec3  b81010           MOV AX,0x1010
1010:9ec6  8bfb             MOV DI,BX
1010:9ec8  8d76da           LEA SI,[BP + -0x26]
1010:9ecb  8ec0             MOV ES,AX
1010:9ecd  1e               PUSH DS
LAB_1010_9ece:
1010:9ece  b9ffff           MOV CX,0xffff
1010:9ed1  33c0             XOR AX,AX
1010:9ed3  f2ae             SCASB.REPNE ES:DI
1010:9ed5  f7d1             NOT CX
1010:9ed7  2bf9             SUB DI,CX
1010:9ed9  87fe             XCHG SI,DI
1010:9edb  1e               PUSH DS
1010:9edc  06               PUSH ES
1010:9edd  1f               POP DS
1010:9ede  07               POP ES
1010:9edf  d1e9             SHR CX,0x1
1010:9ee1  f3a5             MOVSW.REP ES:DI,SI
1010:9ee3  13c9             ADC CX,CX
1010:9ee5  f3a4             MOVSB.REP ES:DI,SI
1010:9ee7  1f               POP DS
1010:9ee8  8d46da           LEA AX,[BP + -0x26]
1010:9eeb  16               PUSH SS
1010:9eec  50               PUSH AX
1010:9eed  66ff7606         PUSH dword ptr [BP + 0x6]
1010:9ef1  9a849a1010       CALLF 0x1010:9a84
1010:9ef6  8bf0             MOV SI,AX
1010:9ef8  83fe02           CMP SI,0x2
1010:9efb  0f845702         JZ 0x1010:a156
1010:9eff  83fe03           CMP SI,0x3
1010:9f02  0f845002         JZ 0x1010:a156
LAB_1010_9f06:
1010:9f06  8e4608           MOV ES,word ptr [BP + 0x8]
LAB_1010_9f09:
1010:9f09  8b7606           MOV SI,word ptr [BP + 0x6]
1010:9f0c  66837e0aff       CMP dword ptr [BP + 0xa],-0x1
1010:9f11  7539             JNZ 0x1010:9f4c
1010:9f13  26c784a2000000   MOV word ptr ES:[SI + 0xa2],0x0
1010:9f1a  2683bca40000     CMP word ptr ES:[SI + 0xa4],0x0
1010:9f20  741a             JZ 0x1010:9f3c
1010:9f22  8e4608           MOV ES,word ptr [BP + 0x8]
1010:9f25  26ffb4a400       PUSH word ptr ES:[SI + 0xa4]
1010:9f2a  9a5400f012       CALLF 0x12f0:0054
1010:9f2f  8e4608           MOV ES,word ptr [BP + 0x8]
1010:9f32  26c784a4000000   MOV word ptr ES:[SI + 0xa4],0x0
1010:9f39  8e4608           MOV ES,word ptr [BP + 0x8]
LAB_1010_9f3c:
1010:9f3c  26c784a600ffff   MOV word ptr ES:[SI + 0xa6],0xffff
1010:9f43  6626c7440cffffffff MOV dword ptr ES:[SI + 0xc],0xffffffff
LAB_1010_9f4c:
1010:9f4c  26c784a0000000   MOV word ptr ES:[SI + 0xa0],0x0
1010:9f53  662bc0           SUB EAX,EAX
1010:9f56  6626894414       MOV dword ptr ES:[SI + 0x14],EAX
1010:9f5b  6626894410       MOV dword ptr ES:[SI + 0x10],EAX
1010:9f60  66837e0aff       CMP dword ptr [BP + 0xa],-0x1
1010:9f65  7519             JNZ 0x1010:9f80
1010:9f67  66ff760e         PUSH dword ptr [BP + 0xe]
1010:9f6b  6a40             PUSH 0x40
1010:9f6d  9a5800f012       CALLF 0x12f0:0058
1010:9f72  8e4608           MOV ES,word ptr [BP + 0x8]
1010:9f75  268984a400       MOV word ptr ES:[SI + 0xa4],AX
1010:9f7a  0bc0             OR AX,AX
1010:9f7c  7d5c             JGE 0x1010:9fda
1010:9f7e  eb42             JMP 0x1010:9fc2
LAB_1010_9f80:
1010:9f80  263984a400       CMP word ptr ES:[SI + 0xa4],AX
1010:9f85  743b             JZ 0x1010:9fc2
1010:9f87  8e4608           MOV ES,word ptr [BP + 0x8]
1010:9f8a  6626c7440cffffffff MOV dword ptr ES:[SI + 0xc],0xffffffff
1010:9f93  06               PUSH ES
1010:9f94  56               PUSH SI
1010:9f95  9aec971010       CALLF 0x1010:97ec
1010:9f9a  8bf8             MOV DI,AX
1010:9f9c  0bf8             OR DI,AX
1010:9f9e  0f85b201         JNZ 0x1010:a154
1010:9fa2  6a00             PUSH 0x0
1010:9fa4  66ff760a         PUSH dword ptr [BP + 0xa]
1010:9fa8  8e4608           MOV ES,word ptr [BP + 0x8]
1010:9fab  26ffb4a400       PUSH word ptr ES:[SI + 0xa4]
1010:9fb0  9aea050010       CALLF 0x1000:05ea
1010:9fb5  83c408           ADD SP,0x8
1010:9fb8  3b460a           CMP AX,word ptr [BP + 0xa]
1010:9fbb  7505             JNZ 0x1010:9fc2
1010:9fbd  3b560c           CMP DX,word ptr [BP + 0xc]
1010:9fc0  740a             JZ 0x1010:9fcc
LAB_1010_9fc2:
1010:9fc2  b80100           MOV AX,0x1
1010:9fc5  5e               POP SI
1010:9fc6  5f               POP DI
1010:9fc7  c9               LEAVE
1010:9fc8  ca0c00           RETF 0xc
LAB_1010_9fcc:
1010:9fcc  8b560c           MOV DX,word ptr [BP + 0xc]
1010:9fcf  c45e06           LES BX,[BP + 0x6]
1010:9fd2  2689470c         MOV word ptr ES:[BX + 0xc],AX
1010:9fd6  2689570e         MOV word ptr ES:[BX + 0xe],DX
LAB_1010_9fda:
1010:9fda  807efd02         CMP byte ptr [BP + -0x3],0x2
1010:9fde  7434             JZ 0x1010:a014
1010:9fe0  c45e06           LES BX,[BP + 0x6]
1010:9fe3  66268b87a800     MOV EAX,dword ptr ES:[BX + 0xa8]
1010:9fe9  668946fc         MOV dword ptr [BP + -0x4],EAX
1010:9fed  26ffb7a400       PUSH word ptr ES:[BX + 0xa4]
1010:9ff2  6650             PUSH EAX
1010:9ff4  666800100000     PUSH 0x1000
1010:9ffa  9a9c00f012       CALLF 0x12f0:009c
1010:9fff  3d0010           CMP AX,0x1000
1010:a002  7504             JNZ 0x1010:a008
1010:a004  0bd2             OR DX,DX
1010:a006  7406             JZ 0x1010:a00e
LAB_1010_a008:
1010:a008  bf0200           MOV DI,0x2
1010:a00b  e92a01           JMP 0x1010:a138
LAB_1010_a00e:
1010:a00e  33ff             XOR DI,DI
1010:a010  e92501           JMP 0x1010:a138
LAB_1010_a014:
1010:a014  c45e06           LES BX,[BP + 0x6]
1010:a017  66268b87a800     MOV EAX,dword ptr ES:[BX + 0xa8]
1010:a01d  668946fc         MOV dword ptr [BP + -0x4],EAX
1010:a021  26ffb7a400       PUSH word ptr ES:[BX + 0xa4]
1010:a026  9a7a800010       CALLF 0x1000:807a
1010:a02b  83c402           ADD SP,0x2
1010:a02e  8946f8           MOV word ptr [BP + -0x8],AX
1010:a031  8956fa           MOV word ptr [BP + -0x6],DX
1010:a034  c45e06           LES BX,[BP + 0x6]
1010:a037  26ffb7a400       PUSH word ptr ES:[BX + 0xa4]
1010:a03c  66ff76fc         PUSH dword ptr [BP + -0x4]
1010:a040  666800100000     PUSH 0x1000
1010:a046  9a9c00f012       CALLF 0x12f0:009c
1010:a04b  3d0010           CMP AX,0x1000
1010:a04e  7504             JNZ 0x1010:a054
1010:a050  0bd2             OR DX,DX
1010:a052  7406             JZ 0x1010:a05a
LAB_1010_a054:
1010:a054  be0200           MOV SI,0x2
1010:a057  eb03             JMP 0x1010:a05c
LAB_1010_a05a:
1010:a05a  33f6             XOR SI,SI
LAB_1010_a05c:
1010:a05c  8bc6             MOV AX,SI
1010:a05e  8846f7           MOV byte ptr [BP + -0x9],AL
1010:a061  0ac0             OR AL,AL
1010:a063  0f84ca00         JZ 0x1010:a131
1010:a067  c45e06           LES BX,[BP + 0x6]
1010:a06a  2683bfa60001     CMP word ptr ES:[BX + 0xa6],0x1
1010:a070  7528             JNZ 0x1010:a09a
1010:a072  bbf839           MOV BX,0x39f8
1010:a075  b80810           MOV AX,0x1008
1010:a078  8bfb             MOV DI,BX
1010:a07a  8d76e8           LEA SI,[BP + -0x18]
1010:a07d  8ec0             MOV ES,AX
1010:a07f  1e               PUSH DS
1010:a080  b9ffff           MOV CX,0xffff
1010:a083  33c0             XOR AX,AX
1010:a085  f2ae             SCASB.REPNE ES:DI
1010:a087  f7d1             NOT CX
1010:a089  2bf9             SUB DI,CX
1010:a08b  87fe             XCHG SI,DI
1010:a08d  1e               PUSH DS
1010:a08e  06               PUSH ES
1010:a08f  1f               POP DS
1010:a090  07               POP ES
1010:a091  d1e9             SHR CX,0x1
1010:a093  f3a5             MOVSW.REP ES:DI,SI
1010:a095  13c9             ADC CX,CX
1010:a097  f3a4             MOVSB.REP ES:DI,SI
1010:a099  1f               POP DS
LAB_1010_a09a:
1010:a09a  c45e06           LES BX,[BP + 0x6]
1010:a09d  2683bfa60002     CMP word ptr ES:[BX + 0xa6],0x2
1010:a0a3  7528             JNZ 0x1010:a0cd
1010:a0a5  bb4c6e           MOV BX,0x6e4c
1010:a0a8  b81010           MOV AX,0x1010
1010:a0ab  8bfb             MOV DI,BX
1010:a0ad  8d76e8           LEA SI,[BP + -0x18]
1010:a0b0  8ec0             MOV ES,AX
1010:a0b2  1e               PUSH DS
1010:a0b3  b9ffff           MOV CX,0xffff
1010:a0b6  33c0             XOR AX,AX
1010:a0b8  f2ae             SCASB.REPNE ES:DI
1010:a0ba  f7d1             NOT CX
1010:a0bc  2bf9             SUB DI,CX
1010:a0be  87fe             XCHG SI,DI
1010:a0c0  1e               PUSH DS
1010:a0c1  06               PUSH ES
1010:a0c2  1f               POP DS
1010:a0c3  07               POP ES
1010:a0c4  d1e9             SHR CX,0x1
1010:a0c6  f3a5             MOVSW.REP ES:DI,SI
1010:a0c8  13c9             ADC CX,CX
1010:a0ca  f3a4             MOVSB.REP ES:DI,SI
1010:a0cc  1f               POP DS
LAB_1010_a0cd:
1010:a0cd  807ef700         CMP byte ptr [BP + -0x9],0x0
1010:a0d1  745e             JZ 0x1010:a131
1010:a0d3  8b7606           MOV SI,word ptr [BP + 0x6]
LAB_1010_a0d6:
1010:a0d6  8d46e8           LEA AX,[BP + -0x18]
1010:a0d9  16               PUSH SS
1010:a0da  50               PUSH AX
1010:a0db  ff7608           PUSH word ptr [BP + 0x8]
1010:a0de  56               PUSH SI
1010:a0df  9a849a1010       CALLF 0x1010:9a84
1010:a0e4  8846f7           MOV byte ptr [BP + -0x9],AL
1010:a0e7  0ac0             OR AL,AL
1010:a0e9  7546             JNZ 0x1010:a131
1010:a0eb  6a00             PUSH 0x0
1010:a0ed  66ff76f8         PUSH dword ptr [BP + -0x8]
1010:a0f1  8e4608           MOV ES,word ptr [BP + 0x8]
1010:a0f4  26ffb4a400       PUSH word ptr ES:[SI + 0xa4]
1010:a0f9  9aea050010       CALLF 0x1000:05ea
1010:a0fe  83c408           ADD SP,0x8
1010:a101  8e4608           MOV ES,word ptr [BP + 0x8]
1010:a104  26ffb4a400       PUSH word ptr ES:[SI + 0xa4]
1010:a109  66ff76fc         PUSH dword ptr [BP + -0x4]
1010:a10d  666800100000     PUSH 0x1000
1010:a113  9a9c00f012       CALLF 0x12f0:009c
1010:a118  3d0010           CMP AX,0x1000
1010:a11b  7504             JNZ 0x1010:a121
1010:a11d  0bd2             OR DX,DX
1010:a11f  7405             JZ 0x1010:a126
LAB_1010_a121:
1010:a121  bf0200           MOV DI,0x2
1010:a124  eb02             JMP 0x1010:a128
LAB_1010_a126:
1010:a126  33ff             XOR DI,DI
LAB_1010_a128:
1010:a128  8bc7             MOV AX,DI
1010:a12a  8846f7           MOV byte ptr [BP + -0x9],AL
1010:a12d  0ac0             OR AL,AL
1010:a12f  75a5             JNZ 0x1010:a0d6
LAB_1010_a131:
1010:a131  8b7ef7           MOV DI,word ptr [BP + -0x9]
1010:a134  81e7ff00         AND DI,0xff
LAB_1010_a138:
1010:a138  0bff             OR DI,DI
1010:a13a  7518             JNZ 0x1010:a154
1010:a13c  c47606           LES SI,[BP + 0x6]
1010:a13f  66268b84a800     MOV EAX,dword ptr ES:[SI + 0xa8]
1010:a145  66268984ac00     MOV dword ptr ES:[SI + 0xac],EAX
1010:a14b  33c0             XOR AX,AX
1010:a14d  5e               POP SI
1010:a14e  5f               POP DI
1010:a14f  c9               LEAVE
1010:a150  ca0c00           RETF 0xc
LAB_1010_a154:
1010:a154  8bc7             MOV AX,DI
LAB_1010_a156:
1010:a156  5e               POP SI
1010:a157  5f               POP DI
1010:a158  c9               LEAVE
1010:a159  ca0c00           RETF 0xc

; ==== dat_ReadFile ====
1010:a15c  c8200000         ENTER 0x20,0x0
1010:a160  57               PUSH DI
1010:a161  56               PUSH SI
1010:a162  8b7606           MOV SI,word ptr [BP + 0x6]
1010:a165  8e4608           MOV ES,word ptr [BP + 0x8]
1010:a168  26c41c           LES BX,ES:[SI]
1010:a16b  6626ff7708       PUSH dword ptr ES:[BX + 0x8]
1010:a170  9a78241010       CALLF 0x1010:2478
1010:a175  8846f3           MOV byte ptr [BP + -0xd],AL
1010:a178  3c02             CMP AL,0x2
1010:a17a  751e             JNZ 0x1010:a19a
1010:a17c  8e4608           MOV ES,word ptr [BP + 0x8]
1010:a17f  2683bca40000     CMP word ptr ES:[SI + 0xa4],0x0
1010:a185  7408             JZ 0x1010:a18f
1010:a187  2683bca400ff     CMP word ptr ES:[SI + 0xa4],-0x1
1010:a18d  750b             JNZ 0x1010:a19a
LAB_1010_a18f:
1010:a18f  b80100           MOV AX,0x1
1010:a192  16               PUSH SS
1010:a193  1f               POP DS
1010:a194  5e               POP SI
1010:a195  5f               POP DI
1010:a196  c9               LEAVE
1010:a197  ca0a00           RETF 0xa
LAB_1010_a19a:
1010:a19a  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:a19d  8b4e08           MOV CX,word ptr [BP + 0x8]
1010:a1a0  83c318           ADD BX,0x18
1010:a1a3  1e               PUSH DS
1010:a1a4  8bf3             MOV SI,BX
1010:a1a6  8ed9             MOV DS,CX
1010:a1a8  c47e0c           LES DI,[BP + 0xc]
1010:a1ab  b9ffff           MOV CX,0xffff
1010:a1ae  33c0             XOR AX,AX
1010:a1b0  f2ae             SCASB.REPNE ES:DI
1010:a1b2  f7d1             NOT CX
1010:a1b4  2bf9             SUB DI,CX
1010:a1b6  87fe             XCHG SI,DI
1010:a1b8  1e               PUSH DS
1010:a1b9  06               PUSH ES
1010:a1ba  1f               POP DS
1010:a1bb  07               POP ES
1010:a1bc  d1e9             SHR CX,0x1
1010:a1be  f3a5             MOVSW.REP ES:DI,SI
1010:a1c0  13c9             ADC CX,CX
1010:a1c2  f3a4             MOVSB.REP ES:DI,SI
1010:a1c4  1f               POP DS
1010:a1c5  8a460a           MOV AL,byte ptr [BP + 0xa]
1010:a1c8  2402             AND AL,0x2
1010:a1ca  0f843c01         JZ 0x1010:a30a
1010:a1ce  c45e06           LES BX,[BP + 0x6]
1010:a1d1  26c787a2000000   MOV word ptr ES:[BX + 0xa2],0x0
1010:a1d8  2683bfa40000     CMP word ptr ES:[BX + 0xa4],0x0
1010:a1de  7464             JZ 0x1010:a244
1010:a1e0  16               PUSH SS
1010:a1e1  1f               POP DS
1010:a1e2  c45e06           LES BX,[BP + 0x6]
1010:a1e5  26ffb7a400       PUSH word ptr ES:[BX + 0xa4]
1010:a1ea  9a5400f012       CALLF 0x12f0:0054
1010:a1ef  c45e06           LES BX,[BP + 0x6]
1010:a1f2  26c787a4000000   MOV word ptr ES:[BX + 0xa4],0x0
LAB_1010_a1f9:
1010:a1f9  c45e06           LES BX,[BP + 0x6]
1010:a1fc  26c787a600ffff   MOV word ptr ES:[BX + 0xa6],0xffff
1010:a203  6626c7470cffffffff MOV dword ptr ES:[BX + 0xc],0xffffffff
1010:a20c  8d4718           LEA AX,[BX + 0x18]
1010:a20f  06               PUSH ES
1010:a210  50               PUSH AX
1010:a211  8cc1             MOV CX,ES
1010:a213  26c437           LES SI,ES:[BX]
1010:a216  26c4740c         LES SI,ES:[SI + 0xc]
1010:a21a  6626ffb4ba03     PUSH dword ptr ES:[SI + 0x3ba]
1010:a220  8bf0             MOV SI,AX
1010:a222  8bf9             MOV DI,CX
1010:a224  9ae0851010       CALLF 0x1010:85e0
1010:a229  8846ff           MOV byte ptr [BP + -0x1],AL
1010:a22c  57               PUSH DI
1010:a22d  56               PUSH SI
1010:a22e  6a40             PUSH 0x40
1010:a230  9a5800f012       CALLF 0x12f0:0058
1010:a235  c45e06           LES BX,[BP + 0x6]
1010:a238  268987a400       MOV word ptr ES:[BX + 0xa4],AX
1010:a23d  0bc0             OR AX,AX
1010:a23f  7d07             JGE 0x1010:a248
1010:a241  e92a02           JMP 0x1010:a46e
LAB_1010_a244:
1010:a244  16               PUSH SS
1010:a245  1f               POP DS
1010:a246  ebb1             JMP 0x1010:a1f9
LAB_1010_a248:
1010:a248  807eff02         CMP byte ptr [BP + -0x1],0x2
1010:a24c  7552             JNZ 0x1010:a2a0
1010:a24e  8b7606           MOV SI,word ptr [BP + 0x6]
1010:a251  666a00           PUSH 0x0
1010:a254  6a04             PUSH 0x4
1010:a256  8e4608           MOV ES,word ptr [BP + 0x8]
1010:a259  26ffb4a400       PUSH word ptr ES:[SI + 0xa4]
1010:a25e  9aea050010       CALLF 0x1000:05ea
1010:a263  83c408           ADD SP,0x8
1010:a266  8e4608           MOV ES,word ptr [BP + 0x8]
1010:a269  26ffb4a400       PUSH word ptr ES:[SI + 0xa4]
1010:a26e  8d46fa           LEA AX,[BP + -0x6]
1010:a271  16               PUSH SS
1010:a272  50               PUSH AX
1010:a273  666a04           PUSH 0x4
1010:a276  9a9c00f012       CALLF 0x12f0:009c
1010:a27b  668b46fa         MOV EAX,dword ptr [BP + -0x6]
1010:a27f  8e4608           MOV ES,word ptr [BP + 0x8]
1010:a282  6626894410       MOV dword ptr ES:[SI + 0x10],EAX
1010:a287  6626894414       MOV dword ptr ES:[SI + 0x14],EAX
1010:a28c  666a00           PUSH 0x0
1010:a28f  6a00             PUSH 0x0
1010:a291  26ffb4a400       PUSH word ptr ES:[SI + 0xa4]
1010:a296  9aea050010       CALLF 0x1000:05ea
1010:a29b  83c408           ADD SP,0x8
1010:a29e  eb2f             JMP 0x1010:a2cf
LAB_1010_a2a0:
1010:a2a0  8b7606           MOV SI,word ptr [BP + 0x6]
1010:a2a3  8bc6             MOV AX,SI
1010:a2a5  8b5608           MOV DX,word ptr [BP + 0x8]
1010:a2a8  053801           ADD AX,0x138
1010:a2ab  52               PUSH DX
1010:a2ac  50               PUSH AX
1010:a2ad  8ec2             MOV ES,DX
1010:a2af  26ffb4a400       PUSH word ptr ES:[SI + 0xa4]
1010:a2b4  9a0c0c0010       CALLF 0x1000:0c0c
1010:a2b9  83c406           ADD SP,0x6
1010:a2bc  8e4608           MOV ES,word ptr [BP + 0x8]
1010:a2bf  66268b844601     MOV EAX,dword ptr ES:[SI + 0x146]
1010:a2c5  6626894410       MOV dword ptr ES:[SI + 0x10],EAX
1010:a2ca  6626894414       MOV dword ptr ES:[SI + 0x14],EAX
LAB_1010_a2cf:
1010:a2cf  8e4608           MOV ES,word ptr [BP + 0x8]
LAB_1010_a2d2:
1010:a2d2  26ff84a000       INC word ptr ES:[SI + 0xa0]
LAB_1010_a2d7:
1010:a2d7  8e4608           MOV ES,word ptr [BP + 0x8]
1010:a2da  6626c7849c0000000000 MOV dword ptr ES:[SI + 0x9c],0x0
1010:a2e4  6626ff7414       PUSH dword ptr ES:[SI + 0x14]
1010:a2e9  8d4404           LEA AX,[SI + 0x4]
1010:a2ec  06               PUSH ES
1010:a2ed  50               PUSH AX
1010:a2ee  26c41c           LES BX,ES:[SI]
1010:a2f1  6626ff770c       PUSH dword ptr ES:[BX + 0xc]
1010:a2f6  9a70581010       CALLF 0x1010:5870
1010:a2fb  3c08             CMP AL,0x8
1010:a2fd  0f849901         JZ 0x1010:a49a
1010:a301  b80400           MOV AX,0x4
1010:a304  5e               POP SI
1010:a305  5f               POP DI
1010:a306  c9               LEAVE
1010:a307  ca0a00           RETF 0xa
LAB_1010_a30a:
1010:a30a  c47606           LES SI,[BP + 0x6]
1010:a30d  f6460a01         TEST byte ptr [BP + 0xa],0x1
1010:a311  7505             JNZ 0x1010:a318
1010:a313  16               PUSH SS
1010:a314  1f               POP DS
1010:a315  ebc0             JMP 0x1010:a2d7
LAB_1010_a318:
1010:a318  8b460e           MOV AX,word ptr [BP + 0xe]
1010:a31b  0b460c           OR AX,word ptr [BP + 0xc]
1010:a31e  0f858600         JNZ 0x1010:a3a8
1010:a322  266b84a00018     IMUL AX,word ptr ES:[SI + 0xa0],0x18
1010:a328  260384ac00       ADD AX,word ptr ES:[SI + 0xac]
1010:a32d  268b94ae00       MOV DX,word ptr ES:[SI + 0xae]
1010:a332  8946e0           MOV word ptr [BP + -0x20],AX
1010:a335  8956e2           MOV word ptr [BP + -0x1e],DX
1010:a338  0bd0             OR DX,AX
1010:a33a  0f8451fe         JZ 0x1010:a18f
1010:a33e  8bde             MOV BX,SI
1010:a340  8cc1             MOV CX,ES
1010:a342  83c318           ADD BX,0x18
1010:a345  1e               PUSH DS
1010:a346  8bf3             MOV SI,BX
1010:a348  8ed9             MOV DS,CX
1010:a34a  c47ee0           LES DI,[BP + -0x20]
1010:a34d  b9ffff           MOV CX,0xffff
1010:a350  33c0             XOR AX,AX
1010:a352  f2ae             SCASB.REPNE ES:DI
1010:a354  f7d1             NOT CX
1010:a356  2bf9             SUB DI,CX
1010:a358  87fe             XCHG SI,DI
1010:a35a  1e               PUSH DS
1010:a35b  06               PUSH ES
1010:a35c  1f               POP DS
1010:a35d  07               POP ES
1010:a35e  d1e9             SHR CX,0x1
1010:a360  f3a5             MOVSW.REP ES:DI,SI
1010:a362  13c9             ADC CX,CX
1010:a364  f3a4             MOVSB.REP ES:DI,SI
1010:a366  1f               POP DS
1010:a367  8b7606           MOV SI,word ptr [BP + 0x6]
1010:a36a  16               PUSH SS
1010:a36b  1f               POP DS
LAB_1010_a36c:
1010:a36c  8e4608           MOV ES,word ptr [BP + 0x8]
1010:a36f  266bbca00018     IMUL DI,word ptr ES:[SI + 0xa0],0x18
1010:a375  26c49cac00       LES BX,ES:[SI + 0xac]
1010:a37a  66268b4110       MOV EAX,dword ptr ES:[BX + DI + 0x10]
1010:a37f  8e4608           MOV ES,word ptr [BP + 0x8]
1010:a382  6626894410       MOV dword ptr ES:[SI + 0x10],EAX
1010:a387  6605ff070000     ADD EAX,0x7ff
1010:a38d  66b900080000     MOV ECX,0x800
1010:a393  6699             CDQ
1010:a395  66f7f9           IDIV ECX
1010:a398  66c1e00b         SHL EAX,0xb
1010:a39c  8e4608           MOV ES,word ptr [BP + 0x8]
1010:a39f  6626894414       MOV dword ptr ES:[SI + 0x14],EAX
1010:a3a4  e92bff           JMP 0x1010:a2d2
LAB_1010_a3a8:
1010:a3a8  33f6             XOR SI,SI
1010:a3aa  8bfe             MOV DI,SI
1010:a3ac  16               PUSH SS
1010:a3ad  1f               POP DS
LAB_1010_a3ae:
1010:a3ae  c45e06           LES BX,[BP + 0x6]
1010:a3b1  66268b87ac00     MOV EAX,dword ptr ES:[BX + 0xac]
1010:a3b7  03c6             ADD AX,SI
1010:a3b9  6650             PUSH EAX
1010:a3bb  8d4718           LEA AX,[BX + 0x18]
1010:a3be  06               PUSH ES
1010:a3bf  50               PUSH AX
1010:a3c0  9a52120010       CALLF 0x1000:1252
1010:a3c5  83c408           ADD SP,0x8
1010:a3c8  0bc0             OR AX,AX
1010:a3ca  740a             JZ 0x1010:a3d6
1010:a3cc  47               INC DI
1010:a3cd  83c618           ADD SI,0x18
1010:a3d0  81fe4812         CMP SI,0x1248
1010:a3d4  7cd8             JL 0x1010:a3ae
LAB_1010_a3d6:
1010:a3d6  8b7606           MOV SI,word ptr [BP + 0x6]
1010:a3d9  8e4608           MOV ES,word ptr [BP + 0x8]
1010:a3dc  268b8ca000       MOV CX,word ptr ES:[SI + 0xa0]
1010:a3e1  49               DEC CX
1010:a3e2  81ffc300         CMP DI,0xc3
1010:a3e6  0f848400         JZ 0x1010:a46e
1010:a3ea  2689bca000       MOV word ptr ES:[SI + 0xa0],DI
1010:a3ef  8bc7             MOV AX,DI
1010:a3f1  2bc1             SUB AX,CX
1010:a3f3  48               DEC AX
1010:a3f4  0f8474ff         JZ 0x1010:a36c
1010:a3f8  8e4608           MOV ES,word ptr [BP + 0x8]
1010:a3fb  266bbca00018     IMUL DI,word ptr ES:[SI + 0xa0],0x18
1010:a401  26c49cac00       LES BX,ES:[SI + 0xac]
1010:a406  66268b4114       MOV EAX,dword ptr ES:[BX + DI + 0x14]
1010:a40b  268b5116         MOV DX,word ptr ES:[BX + DI + 0x16]
1010:a40f  668946fc         MOV dword ptr [BP + -0x4],EAX
1010:a413  8e4608           MOV ES,word ptr [BP + 0x8]
1010:a416  6626837c0cff     CMP dword ptr ES:[SI + 0xc],-0x1
1010:a41c  745a             JZ 0x1010:a478
1010:a41e  6a00             PUSH 0x0
1010:a420  66268b440c       MOV EAX,dword ptr ES:[SI + 0xc]
1010:a425  660346fc         ADD EAX,dword ptr [BP + -0x4]
1010:a429  6650             PUSH EAX
1010:a42b  26ffb4a400       PUSH word ptr ES:[SI + 0xa4]
1010:a430  9aea050010       CALLF 0x1000:05ea
1010:a435  83c408           ADD SP,0x8
1010:a438  8946f8           MOV word ptr [BP + -0x8],AX
1010:a43b  8956fa           MOV word ptr [BP + -0x6],DX
1010:a43e  8e4608           MOV ES,word ptr [BP + 0x8]
1010:a441  66268b440c       MOV EAX,dword ptr ES:[SI + 0xc]
1010:a446  660346fc         ADD EAX,dword ptr [BP + -0x4]
1010:a44a  663b46f8         CMP EAX,dword ptr [BP + -0x8]
1010:a44e  0f841aff         JZ 0x1010:a36c
LAB_1010_a452:
1010:a452  2683bca40000     CMP word ptr ES:[SI + 0xa4],0x0
1010:a458  740d             JZ 0x1010:a467
1010:a45a  26ffb4a400       PUSH word ptr ES:[SI + 0xa4]
1010:a45f  9a5400f012       CALLF 0x12f0:0054
1010:a464  8e4608           MOV ES,word ptr [BP + 0x8]
LAB_1010_a467:
1010:a467  33c0             XOR AX,AX
1010:a469  268984a400       MOV word ptr ES:[SI + 0xa4],AX
LAB_1010_a46e:
1010:a46e  b80100           MOV AX,0x1
1010:a471  5e               POP SI
1010:a472  5f               POP DI
1010:a473  c9               LEAVE
1010:a474  ca0a00           RETF 0xa
LAB_1010_a478:
1010:a478  6a00             PUSH 0x0
1010:a47a  52               PUSH DX
1010:a47b  50               PUSH AX
1010:a47c  26ffb4a400       PUSH word ptr ES:[SI + 0xa4]
1010:a481  9aea050010       CALLF 0x1000:05ea
1010:a486  83c408           ADD SP,0x8
1010:a489  3b46fc           CMP AX,word ptr [BP + -0x4]
1010:a48c  7507             JNZ 0x1010:a495
1010:a48e  3b56fe           CMP DX,word ptr [BP + -0x2]
1010:a491  0f84d7fe         JZ 0x1010:a36c
LAB_1010_a495:
1010:a495  8e4608           MOV ES,word ptr [BP + 0x8]
1010:a498  ebb8             JMP 0x1010:a452
LAB_1010_a49a:
1010:a49a  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:a49d  8e4608           MOV ES,word ptr [BP + 0x8]
1010:a4a0  66268b4704       MOV EAX,dword ptr ES:[BX + 0x4]
1010:a4a5  6626894708       MOV dword ptr ES:[BX + 0x8],EAX
1010:a4aa  6626817f1000080000 CMP dword ptr ES:[BX + 0x10],0x800
1010:a4b3  7315             JNC 0x1010:a4ca
1010:a4b5  8a460a           MOV AL,byte ptr [BP + 0xa]
1010:a4b8  2402             AND AL,0x2
1010:a4ba  740e             JZ 0x1010:a4ca
1010:a4bc  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:a4bf  66268b4714       MOV EAX,dword ptr ES:[BX + 0x14]
1010:a4c4  668946f4         MOV dword ptr [BP + -0xc],EAX
1010:a4c8  eb08             JMP 0x1010:a4d2
LAB_1010_a4ca:
1010:a4ca  66c746f400080000 MOV dword ptr [BP + -0xc],0x800
LAB_1010_a4d2:
1010:a4d2  807ef302         CMP byte ptr [BP + -0xd],0x2
1010:a4d6  7432             JZ 0x1010:a50a
1010:a4d8  c45e06           LES BX,[BP + 0x6]
1010:a4db  66268b4708       MOV EAX,dword ptr ES:[BX + 0x8]
1010:a4e0  668946fc         MOV dword ptr [BP + -0x4],EAX
1010:a4e4  26ffb7a400       PUSH word ptr ES:[BX + 0xa4]
1010:a4e9  6650             PUSH EAX
1010:a4eb  66ff76f4         PUSH dword ptr [BP + -0xc]
1010:a4ef  9a9c00f012       CALLF 0x12f0:009c
1010:a4f4  3b46f4           CMP AX,word ptr [BP + -0xc]
1010:a4f7  7505             JNZ 0x1010:a4fe
1010:a4f9  3b56f6           CMP DX,word ptr [BP + -0xa]
1010:a4fc  7406             JZ 0x1010:a504
LAB_1010_a4fe:
1010:a4fe  bf0200           MOV DI,0x2
1010:a501  e92801           JMP 0x1010:a62c
LAB_1010_a504:
1010:a504  33ff             XOR DI,DI
1010:a506  e92301           JMP 0x1010:a62c
LAB_1010_a50a:
1010:a50a  c45e06           LES BX,[BP + 0x6]
1010:a50d  66268b4708       MOV EAX,dword ptr ES:[BX + 0x8]
1010:a512  668946fc         MOV dword ptr [BP + -0x4],EAX
1010:a516  26ffb7a400       PUSH word ptr ES:[BX + 0xa4]
1010:a51b  9a7a800010       CALLF 0x1000:807a
1010:a520  83c402           ADD SP,0x2
1010:a523  8946f8           MOV word ptr [BP + -0x8],AX
1010:a526  8956fa           MOV word ptr [BP + -0x6],DX
1010:a529  c45e06           LES BX,[BP + 0x6]
1010:a52c  26ffb7a400       PUSH word ptr ES:[BX + 0xa4]
1010:a531  66ff76fc         PUSH dword ptr [BP + -0x4]
1010:a535  66ff76f4         PUSH dword ptr [BP + -0xc]
1010:a539  9a9c00f012       CALLF 0x12f0:009c
1010:a53e  3b46f4           CMP AX,word ptr [BP + -0xc]
1010:a541  7505             JNZ 0x1010:a548
1010:a543  3b56f6           CMP DX,word ptr [BP + -0xa]
1010:a546  7406             JZ 0x1010:a54e
LAB_1010_a548:
1010:a548  be0200           MOV SI,0x2
1010:a54b  eb03             JMP 0x1010:a550
LAB_1010_a54e:
1010:a54e  33f6             XOR SI,SI
LAB_1010_a550:
1010:a550  8bc6             MOV AX,SI
1010:a552  8846f3           MOV byte ptr [BP + -0xd],AL
1010:a555  0ac0             OR AL,AL
1010:a557  0f84ca00         JZ 0x1010:a625
1010:a55b  c45e06           LES BX,[BP + 0x6]
1010:a55e  2683bfa60001     CMP word ptr ES:[BX + 0xa6],0x1
1010:a564  7528             JNZ 0x1010:a58e
1010:a566  bbf839           MOV BX,0x39f8
1010:a569  b80810           MOV AX,0x1008
1010:a56c  8bfb             MOV DI,BX
1010:a56e  8d76e4           LEA SI,[BP + -0x1c]
1010:a571  8ec0             MOV ES,AX
1010:a573  1e               PUSH DS
1010:a574  b9ffff           MOV CX,0xffff
1010:a577  33c0             XOR AX,AX
1010:a579  f2ae             SCASB.REPNE ES:DI
1010:a57b  f7d1             NOT CX
1010:a57d  2bf9             SUB DI,CX
1010:a57f  87fe             XCHG SI,DI
1010:a581  1e               PUSH DS
1010:a582  06               PUSH ES
1010:a583  1f               POP DS
1010:a584  07               POP ES
1010:a585  d1e9             SHR CX,0x1
1010:a587  f3a5             MOVSW.REP ES:DI,SI
1010:a589  13c9             ADC CX,CX
1010:a58b  f3a4             MOVSB.REP ES:DI,SI
1010:a58d  1f               POP DS
LAB_1010_a58e:
1010:a58e  c45e06           LES BX,[BP + 0x6]
1010:a591  2683bfa60002     CMP word ptr ES:[BX + 0xa6],0x2
1010:a597  7528             JNZ 0x1010:a5c1
1010:a599  bb4c6e           MOV BX,0x6e4c
1010:a59c  b81010           MOV AX,0x1010
1010:a59f  8bfb             MOV DI,BX
1010:a5a1  8d76e4           LEA SI,[BP + -0x1c]
1010:a5a4  8ec0             MOV ES,AX
1010:a5a6  1e               PUSH DS
1010:a5a7  b9ffff           MOV CX,0xffff
1010:a5aa  33c0             XOR AX,AX
1010:a5ac  f2ae             SCASB.REPNE ES:DI
1010:a5ae  f7d1             NOT CX
1010:a5b0  2bf9             SUB DI,CX
1010:a5b2  87fe             XCHG SI,DI
1010:a5b4  1e               PUSH DS
1010:a5b5  06               PUSH ES
1010:a5b6  1f               POP DS
1010:a5b7  07               POP ES
1010:a5b8  d1e9             SHR CX,0x1
1010:a5ba  f3a5             MOVSW.REP ES:DI,SI
1010:a5bc  13c9             ADC CX,CX
1010:a5be  f3a4             MOVSB.REP ES:DI,SI
1010:a5c0  1f               POP DS
LAB_1010_a5c1:
1010:a5c1  807ef300         CMP byte ptr [BP + -0xd],0x0
1010:a5c5  745e             JZ 0x1010:a625
1010:a5c7  8b7606           MOV SI,word ptr [BP + 0x6]
LAB_1010_a5ca:
1010:a5ca  8d46e4           LEA AX,[BP + -0x1c]
1010:a5cd  16               PUSH SS
1010:a5ce  50               PUSH AX
1010:a5cf  ff7608           PUSH word ptr [BP + 0x8]
1010:a5d2  56               PUSH SI
1010:a5d3  9a849a1010       CALLF 0x1010:9a84
1010:a5d8  8846f3           MOV byte ptr [BP + -0xd],AL
1010:a5db  0ac0             OR AL,AL
1010:a5dd  7546             JNZ 0x1010:a625
1010:a5df  6a00             PUSH 0x0
1010:a5e1  66ff76f8         PUSH dword ptr [BP + -0x8]
1010:a5e5  8e4608           MOV ES,word ptr [BP + 0x8]
1010:a5e8  26ffb4a400       PUSH word ptr ES:[SI + 0xa4]
1010:a5ed  9aea050010       CALLF 0x1000:05ea
1010:a5f2  83c408           ADD SP,0x8
1010:a5f5  8e4608           MOV ES,word ptr [BP + 0x8]
1010:a5f8  26ffb4a400       PUSH word ptr ES:[SI + 0xa4]
1010:a5fd  66ff76fc         PUSH dword ptr [BP + -0x4]
1010:a601  66ff76f4         PUSH dword ptr [BP + -0xc]
1010:a605  9a9c00f012       CALLF 0x12f0:009c
1010:a60a  3b46f4           CMP AX,word ptr [BP + -0xc]
1010:a60d  7505             JNZ 0x1010:a614
1010:a60f  3b56f6           CMP DX,word ptr [BP + -0xa]
1010:a612  7406             JZ 0x1010:a61a
LAB_1010_a614:
1010:a614  bf0200           MOV DI,0x2
1010:a617  eb03             JMP 0x1010:a61c
LAB_1010_a61a:
1010:a61a  33ff             XOR DI,DI
LAB_1010_a61c:
1010:a61c  8bc7             MOV AX,DI
1010:a61e  8846f3           MOV byte ptr [BP + -0xd],AL
1010:a621  0ac0             OR AL,AL
1010:a623  75a5             JNZ 0x1010:a5ca
LAB_1010_a625:
1010:a625  8b7ef3           MOV DI,word ptr [BP + -0xd]
1010:a628  81e7ff00         AND DI,0xff
LAB_1010_a62c:
1010:a62c  0bff             OR DI,DI
1010:a62e  7408             JZ 0x1010:a638
1010:a630  8bc7             MOV AX,DI
1010:a632  5e               POP SI
1010:a633  5f               POP DI
1010:a634  c9               LEAVE
1010:a635  ca0a00           RETF 0xa
LAB_1010_a638:
1010:a638  8b7606           MOV SI,word ptr [BP + 0x6]
1010:a63b  8b46f4           MOV AX,word ptr [BP + -0xc]
1010:a63e  8b56f6           MOV DX,word ptr [BP + -0xa]
1010:a641  8e4608           MOV ES,word ptr [BP + 0x8]
1010:a644  2601849c00       ADD word ptr ES:[SI + 0x9c],AX
1010:a649  2611949e00       ADC word ptr ES:[SI + 0x9e],DX
1010:a64e  2bdb             SUB BX,BX
1010:a650  8bc8             MOV CX,AX
1010:a652  26014c08         ADD word ptr ES:[SI + 0x8],CX
1010:a656  13da             ADC BX,DX
1010:a658  b96800           MOV CX,0x68
1010:a65b  d3e3             SHL BX,CL
1010:a65d  26015c0a         ADD word ptr ES:[SI + 0xa],BX
1010:a661  26c784a2000100   MOV word ptr ES:[SI + 0xa2],0x1
1010:a668  8d845601         LEA AX,[SI + 0x156]
1010:a66c  06               PUSH ES
1010:a66d  50               PUSH AX
1010:a66e  6626ff34         PUSH dword ptr ES:[SI]
1010:a672  9a665e0810       CALLF 0x1008:5e66
1010:a677  33c0             XOR AX,AX
1010:a679  5e               POP SI
1010:a67a  5f               POP DI
1010:a67b  c9               LEAVE
1010:a67c  ca0a00           RETF 0xa

; ==== dat_FindEntry ====
1010:a680  c8020000         ENTER 0x2,0x0
1010:a684  57               PUSH DI
1010:a685  56               PUSH SI
1010:a686  c45e06           LES BX,[BP + 0x6]
1010:a689  2683bfa40000     CMP word ptr ES:[BX + 0xa4],0x0
1010:a68f  745d             JZ 0x1010:a6ee
1010:a691  2683bfa400ff     CMP word ptr ES:[BX + 0xa4],-0x1
1010:a697  7455             JZ 0x1010:a6ee
1010:a699  33d2             XOR DX,DX
1010:a69b  8bf2             MOV SI,DX
1010:a69d  8bfa             MOV DI,DX
LAB_1010_a69f:
1010:a69f  c45e06           LES BX,[BP + 0x6]
1010:a6a2  66268b87ac00     MOV EAX,dword ptr ES:[BX + 0xac]
1010:a6a8  03c7             ADD AX,DI
1010:a6aa  6650             PUSH EAX
1010:a6ac  66ff760a         PUSH dword ptr [BP + 0xa]
1010:a6b0  9a52120010       CALLF 0x1000:1252
1010:a6b5  83c408           ADD SP,0x8
1010:a6b8  0bc0             OR AX,AX
1010:a6ba  740a             JZ 0x1010:a6c6
1010:a6bc  46               INC SI
1010:a6bd  83c718           ADD DI,0x18
1010:a6c0  81ff4812         CMP DI,0x1248
1010:a6c4  7cd9             JL 0x1010:a69f
LAB_1010_a6c6:
1010:a6c6  81fec300         CMP SI,0xc3
1010:a6ca  7422             JZ 0x1010:a6ee
1010:a6cc  6bde18           IMUL BX,SI,0x18
1010:a6cf  c47e06           LES DI,[BP + 0x6]
1010:a6d2  26c4bdac00       LES DI,ES:[DI + 0xac]
1010:a6d7  268b4110         MOV AX,word ptr ES:[BX + DI + 0x10]
1010:a6db  268b5112         MOV DX,word ptr ES:[BX + DI + 0x12]
1010:a6df  05ff07           ADD AX,0x7ff
1010:a6e2  83d200           ADC DX,0x0
1010:a6e5  2500f8           AND AX,0xf800
1010:a6e8  5e               POP SI
1010:a6e9  5f               POP DI
1010:a6ea  c9               LEAVE
1010:a6eb  ca0800           RETF 0x8
LAB_1010_a6ee:
1010:a6ee  b8ffff           MOV AX,0xffff
1010:a6f1  99               CWD
1010:a6f2  5e               POP SI
1010:a6f3  5f               POP DI
1010:a6f4  c9               LEAVE
1010:a6f5  ca0800           RETF 0x8

; ==== dat_Open ====
1010:a6f8  c80a0100         ENTER 0x10a,0x0
1010:a6fc  57               PUSH DI
1010:a6fd  56               PUSH SI
1010:a6fe  66ff760e         PUSH dword ptr [BP + 0xe]
1010:a702  6a40             PUSH 0x40
1010:a704  9a5800f012       CALLF 0x12f0:0058
1010:a709  c45e0a           LES BX,[BP + 0xa]
1010:a70c  268907           MOV word ptr ES:[BX],AX
1010:a70f  3dffff           CMP AX,0xffff
1010:a712  0f85b800         JNZ 0x1010:a7ce
1010:a716  c45e06           LES BX,[BP + 0x6]
1010:a719  2683bfa60001     CMP word ptr ES:[BX + 0xa6],0x1
1010:a71f  7505             JNZ 0x1010:a726
1010:a721  686b1b           PUSH 0x1b6b
1010:a724  eb03             JMP 0x1010:a729
LAB_1010_a726:
1010:a726  686c1b           PUSH 0x1b6c
LAB_1010_a729:
1010:a729  6626ff37         PUSH dword ptr ES:[BX]
1010:a72d  9ace5b0810       CALLF 0x1008:5bce
1010:a732  8bf8             MOV DI,AX
1010:a734  8db6f6fe         LEA SI,[BP + 0xfef6]
1010:a738  8ec2             MOV ES,DX
1010:a73a  1e               PUSH DS
1010:a73b  b9ffff           MOV CX,0xffff
1010:a73e  33c0             XOR AX,AX
1010:a740  f2ae             SCASB.REPNE ES:DI
1010:a742  f7d1             NOT CX
1010:a744  2bf9             SUB DI,CX
1010:a746  87fe             XCHG SI,DI
1010:a748  1e               PUSH DS
1010:a749  52               PUSH DX
1010:a74a  1f               POP DS
1010:a74b  07               POP ES
1010:a74c  d1e9             SHR CX,0x1
1010:a74e  f3a5             MOVSW.REP ES:DI,SI
1010:a750  13c9             ADC CX,CX
1010:a752  f3a4             MOVSB.REP ES:DI,SI
1010:a754  1f               POP DS
1010:a755  8db6f6fe         LEA SI,[BP + 0xfef6]
1010:a759  1e               PUSH DS
1010:a75a  c47e0e           LES DI,[BP + 0xe]
1010:a75d  b9ffff           MOV CX,0xffff
1010:a760  f2ae             SCASB.REPNE ES:DI
1010:a762  f7d1             NOT CX
1010:a764  2bf9             SUB DI,CX
1010:a766  8bd9             MOV BX,CX
1010:a768  87fe             XCHG SI,DI
1010:a76a  1e               PUSH DS
1010:a76b  06               PUSH ES
1010:a76c  1f               POP DS
1010:a76d  07               POP ES
1010:a76e  b9ffff           MOV CX,0xffff
1010:a771  f2ae             SCASB.REPNE ES:DI
1010:a773  4f               DEC DI
1010:a774  8bcb             MOV CX,BX
1010:a776  d1e9             SHR CX,0x1
1010:a778  f3a5             MOVSW.REP ES:DI,SI
1010:a77a  13c9             ADC CX,CX
1010:a77c  f3a4             MOVSB.REP ES:DI,SI
1010:a77e  1f               POP DS
1010:a77f  c646ff04         MOV byte ptr [BP + -0x1],0x4
1010:a783  8b760a           MOV SI,word ptr [BP + 0xa]
1010:a786  8b7e06           MOV DI,word ptr [BP + 0x6]
LAB_1010_a789:
1010:a789  8e460c           MOV ES,word ptr [BP + 0xc]
1010:a78c  26833cff         CMP word ptr ES:[SI],-0x1
1010:a790  753c             JNZ 0x1010:a7ce
1010:a792  66ff760e         PUSH dword ptr [BP + 0xe]
1010:a796  6a40             PUSH 0x40
1010:a798  9a5800f012       CALLF 0x12f0:0058
1010:a79d  8e460c           MOV ES,word ptr [BP + 0xc]
1010:a7a0  268904           MOV word ptr ES:[SI],AX
1010:a7a3  3dffff           CMP AX,0xffff
1010:a7a6  7520             JNZ 0x1010:a7c8
1010:a7a8  8d86f6fe         LEA AX,[BP + 0xfef6]
1010:a7ac  16               PUSH SS
1010:a7ad  50               PUSH AX
1010:a7ae  8e4608           MOV ES,word ptr [BP + 0x8]
1010:a7b1  26c41d           LES BX,ES:[DI]
1010:a7b4  6626ff7714       PUSH dword ptr ES:[BX + 0x14]
1010:a7b9  26c45f14         LES BX,ES:[BX + 0x14]
1010:a7bd  26c41f           LES BX,ES:[BX]
1010:a7c0  26ff9fe800       CALLF [BX + 0xe8]
1010:a7c5  8846ff           MOV byte ptr [BP + -0x1],AL
LAB_1010_a7c8:
1010:a7c8  807eff04         CMP byte ptr [BP + -0x1],0x4
1010:a7cc  74bb             JZ 0x1010:a789
LAB_1010_a7ce:
1010:a7ce  807eff03         CMP byte ptr [BP + -0x1],0x3
1010:a7d2  740e             JZ 0x1010:a7e2
1010:a7d4  807eff02         CMP byte ptr [BP + -0x1],0x2
1010:a7d8  7408             JZ 0x1010:a7e2
1010:a7da  33c0             XOR AX,AX
1010:a7dc  5e               POP SI
1010:a7dd  5f               POP DI
1010:a7de  c9               LEAVE
1010:a7df  ca0c00           RETF 0xc
LAB_1010_a7e2:
1010:a7e2  8a46ff           MOV AL,byte ptr [BP + -0x1]
1010:a7e5  2ae4             SUB AH,AH
1010:a7e7  5e               POP SI
1010:a7e8  5f               POP DI
1010:a7e9  c9               LEAVE
1010:a7ea  ca0c00           RETF 0xc

; ==== FUN_1010_a7ee ====
1010:a7ee  c8200000         ENTER 0x20,0x0
1010:a7f2  57               PUSH DI
1010:a7f3  56               PUSH SI
1010:a7f4  8b7606           MOV SI,word ptr [BP + 0x6]
1010:a7f7  8e4608           MOV ES,word ptr [BP + 0x8]
1010:a7fa  26c41c           LES BX,ES:[SI]
1010:a7fd  6626ff770c       PUSH dword ptr ES:[BX + 0xc]
1010:a802  9a40321010       CALLF 0x1010:3240
1010:a807  0ac0             OR AL,AL
1010:a809  0f848b02         JZ 0x1010:aa98
1010:a80d  8e4608           MOV ES,word ptr [BP + 0x8]
1010:a810  2683bca40000     CMP word ptr ES:[SI + 0xa4],0x0
1010:a816  0f847e02         JZ 0x1010:aa98
1010:a81a  2683bca400ff     CMP word ptr ES:[SI + 0xa4],-0x1
1010:a820  0f847402         JZ 0x1010:aa98
1010:a824  2683bca20001     CMP word ptr ES:[SI + 0xa2],0x1
1010:a82a  0f856a02         JNZ 0x1010:aa98
1010:a82e  66268b845601     MOV EAX,dword ptr ES:[SI + 0x156]
1010:a834  660505000000     ADD EAX,0x5
1010:a83a  668946f8         MOV dword ptr [BP + -0x8],EAX
1010:a83e  26c41c           LES BX,ES:[SI]
1010:a841  6626ff7708       PUSH dword ptr ES:[BX + 0x8]
1010:a846  9aa6231010       CALLF 0x1010:23a6
1010:a84b  8846ff           MOV byte ptr [BP + -0x1],AL
1010:a84e  668b460a         MOV EAX,dword ptr [BP + 0xa]
1010:a852  8e4608           MOV ES,word ptr [BP + 0x8]
1010:a855  662639845601     CMP dword ptr ES:[SI + 0x156],EAX
1010:a85b  7608             JBE 0x1010:a865
1010:a85d  807eff01         CMP byte ptr [BP + -0x1],0x1
1010:a861  0f843302         JZ 0x1010:aa98
LAB_1010_a865:
1010:a865  8e4608           MOV ES,word ptr [BP + 0x8]
1010:a868  8b46f8           MOV AX,word ptr [BP + -0x8]
1010:a86b  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:a86e  8b56fa           MOV DX,word ptr [BP + -0x6]
1010:a871  2689875601       MOV word ptr ES:[BX + 0x156],AX
1010:a876  2689975801       MOV word ptr ES:[BX + 0x158],DX
1010:a87b  66268b4714       MOV EAX,dword ptr ES:[BX + 0x14]
1010:a880  66262b879c00     SUB EAX,dword ptr ES:[BX + 0x9c]
1010:a886  668946fc         MOV dword ptr [BP + -0x4],EAX
1010:a88a  663d00500000     CMP EAX,0x5000
1010:a890  7e03             JLE 0x1010:a895
1010:a892  b80050           MOV AX,0x5000
LAB_1010_a895:
1010:a895  8946f2           MOV word ptr [BP + -0xe],AX
1010:a898  0bc0             OR AX,AX
1010:a89a  0f849e01         JZ 0x1010:aa3c
1010:a89e  c45e06           LES BX,[BP + 0x6]
1010:a8a1  26c41f           LES BX,ES:[BX]
1010:a8a4  6626ff7708       PUSH dword ptr ES:[BX + 0x8]
1010:a8a9  9a78241010       CALLF 0x1010:2478
1010:a8ae  3c02             CMP AL,0x2
1010:a8b0  7434             JZ 0x1010:a8e6
1010:a8b2  c45e06           LES BX,[BP + 0x6]
1010:a8b5  66268b4708       MOV EAX,dword ptr ES:[BX + 0x8]
1010:a8ba  668946fc         MOV dword ptr [BP + -0x4],EAX
1010:a8be  26ffb7a400       PUSH word ptr ES:[BX + 0xa4]
1010:a8c3  6650             PUSH EAX
1010:a8c5  8b46f2           MOV AX,word ptr [BP + -0xe]
1010:a8c8  2bd2             SUB DX,DX
1010:a8ca  52               PUSH DX
1010:a8cb  50               PUSH AX
1010:a8cc  8bf0             MOV SI,AX
1010:a8ce  8bfa             MOV DI,DX
1010:a8d0  9a9c00f012       CALLF 0x12f0:009c
1010:a8d5  3bc6             CMP AX,SI
1010:a8d7  7506             JNZ 0x1010:a8df
1010:a8d9  3bd7             CMP DX,DI
1010:a8db  0f843601         JZ 0x1010:aa15
LAB_1010_a8df:
1010:a8df  bf0200           MOV DI,0x2
1010:a8e2  e93001           JMP 0x1010:aa15
LAB_1010_a8e6:
1010:a8e6  c45e06           LES BX,[BP + 0x6]
1010:a8e9  66268b4708       MOV EAX,dword ptr ES:[BX + 0x8]
1010:a8ee  668946fc         MOV dword ptr [BP + -0x4],EAX
1010:a8f2  26ffb7a400       PUSH word ptr ES:[BX + 0xa4]
1010:a8f7  9a7a800010       CALLF 0x1000:807a
1010:a8fc  83c402           ADD SP,0x2
1010:a8ff  8946f6           MOV word ptr [BP + -0xa],AX
1010:a902  8956f8           MOV word ptr [BP + -0x8],DX
1010:a905  c45e06           LES BX,[BP + 0x6]
1010:a908  26ffb7a400       PUSH word ptr ES:[BX + 0xa4]
1010:a90d  66ff76fc         PUSH dword ptr [BP + -0x4]
1010:a911  8b46f2           MOV AX,word ptr [BP + -0xe]
1010:a914  2bd2             SUB DX,DX
1010:a916  52               PUSH DX
1010:a917  50               PUSH AX
1010:a918  8bf0             MOV SI,AX
1010:a91a  8bfa             MOV DI,DX
1010:a91c  9a9c00f012       CALLF 0x12f0:009c
1010:a921  3bc6             CMP AX,SI
1010:a923  7504             JNZ 0x1010:a929
1010:a925  3bd7             CMP DX,DI
1010:a927  7405             JZ 0x1010:a92e
LAB_1010_a929:
1010:a929  be0200           MOV SI,0x2
1010:a92c  eb02             JMP 0x1010:a930
LAB_1010_a92e:
1010:a92e  33f6             XOR SI,SI
LAB_1010_a930:
1010:a930  8bc6             MOV AX,SI
1010:a932  8846f5           MOV byte ptr [BP + -0xb],AL
1010:a935  0ac0             OR AL,AL
1010:a937  0f84d300         JZ 0x1010:aa0e
1010:a93b  c45e06           LES BX,[BP + 0x6]
1010:a93e  2683bfa60001     CMP word ptr ES:[BX + 0xa6],0x1
1010:a944  7528             JNZ 0x1010:a96e
1010:a946  bbf839           MOV BX,0x39f8
1010:a949  b80810           MOV AX,0x1008
1010:a94c  8bfb             MOV DI,BX
1010:a94e  8d76e4           LEA SI,[BP + -0x1c]
1010:a951  8ec0             MOV ES,AX
1010:a953  1e               PUSH DS
1010:a954  b9ffff           MOV CX,0xffff
1010:a957  33c0             XOR AX,AX
1010:a959  f2ae             SCASB.REPNE ES:DI
1010:a95b  f7d1             NOT CX
1010:a95d  2bf9             SUB DI,CX
1010:a95f  87fe             XCHG SI,DI
1010:a961  1e               PUSH DS
1010:a962  06               PUSH ES
1010:a963  1f               POP DS
1010:a964  07               POP ES
1010:a965  d1e9             SHR CX,0x1
1010:a967  f3a5             MOVSW.REP ES:DI,SI
1010:a969  13c9             ADC CX,CX
1010:a96b  f3a4             MOVSB.REP ES:DI,SI
1010:a96d  1f               POP DS
LAB_1010_a96e:
1010:a96e  c45e06           LES BX,[BP + 0x6]
1010:a971  2683bfa60002     CMP word ptr ES:[BX + 0xa6],0x2
1010:a977  7528             JNZ 0x1010:a9a1
1010:a979  bb4c6e           MOV BX,0x6e4c
1010:a97c  b81010           MOV AX,0x1010
1010:a97f  8bfb             MOV DI,BX
1010:a981  8d76e4           LEA SI,[BP + -0x1c]
1010:a984  8ec0             MOV ES,AX
1010:a986  1e               PUSH DS
1010:a987  b9ffff           MOV CX,0xffff
1010:a98a  33c0             XOR AX,AX
1010:a98c  f2ae             SCASB.REPNE ES:DI
1010:a98e  f7d1             NOT CX
1010:a990  2bf9             SUB DI,CX
1010:a992  87fe             XCHG SI,DI
1010:a994  1e               PUSH DS
1010:a995  06               PUSH ES
1010:a996  1f               POP DS
1010:a997  07               POP ES
1010:a998  d1e9             SHR CX,0x1
1010:a99a  f3a5             MOVSW.REP ES:DI,SI
1010:a99c  13c9             ADC CX,CX
1010:a99e  f3a4             MOVSB.REP ES:DI,SI
1010:a9a0  1f               POP DS
LAB_1010_a9a1:
1010:a9a1  807ef500         CMP byte ptr [BP + -0xb],0x0
1010:a9a5  7467             JZ 0x1010:aa0e
1010:a9a7  8b7606           MOV SI,word ptr [BP + 0x6]
1010:a9aa  8b7ef2           MOV DI,word ptr [BP + -0xe]
LAB_1010_a9ad:
1010:a9ad  8d46e4           LEA AX,[BP + -0x1c]
1010:a9b0  16               PUSH SS
1010:a9b1  50               PUSH AX
1010:a9b2  ff7608           PUSH word ptr [BP + 0x8]
1010:a9b5  56               PUSH SI
1010:a9b6  9a849a1010       CALLF 0x1010:9a84
1010:a9bb  8846f5           MOV byte ptr [BP + -0xb],AL
1010:a9be  0ac0             OR AL,AL
1010:a9c0  754c             JNZ 0x1010:aa0e
1010:a9c2  6a00             PUSH 0x0
1010:a9c4  66ff76f6         PUSH dword ptr [BP + -0xa]
1010:a9c8  8e4608           MOV ES,word ptr [BP + 0x8]
1010:a9cb  26ffb4a400       PUSH word ptr ES:[SI + 0xa4]
1010:a9d0  9aea050010       CALLF 0x1000:05ea
1010:a9d5  83c408           ADD SP,0x8
1010:a9d8  8e4608           MOV ES,word ptr [BP + 0x8]
1010:a9db  26ffb4a400       PUSH word ptr ES:[SI + 0xa4]
1010:a9e0  66ff76fc         PUSH dword ptr [BP + -0x4]
1010:a9e4  2bc0             SUB AX,AX
1010:a9e6  50               PUSH AX
1010:a9e7  57               PUSH DI
1010:a9e8  897ee0           MOV word ptr [BP + -0x20],DI
1010:a9eb  8946e2           MOV word ptr [BP + -0x1e],AX
1010:a9ee  9a9c00f012       CALLF 0x12f0:009c
1010:a9f3  3b46e0           CMP AX,word ptr [BP + -0x20]
1010:a9f6  7505             JNZ 0x1010:a9fd
1010:a9f8  3b56e2           CMP DX,word ptr [BP + -0x1e]
1010:a9fb  7405             JZ 0x1010:aa02
LAB_1010_a9fd:
1010:a9fd  b80200           MOV AX,0x2
1010:aa00  eb02             JMP 0x1010:aa04
LAB_1010_aa02:
1010:aa02  33c0             XOR AX,AX
LAB_1010_aa04:
1010:aa04  8946fa           MOV word ptr [BP + -0x6],AX
1010:aa07  8846f5           MOV byte ptr [BP + -0xb],AL
1010:aa0a  0ac0             OR AL,AL
1010:aa0c  759f             JNZ 0x1010:a9ad
LAB_1010_aa0e:
1010:aa0e  8b7ef5           MOV DI,word ptr [BP + -0xb]
1010:aa11  81e7ff00         AND DI,0xff
LAB_1010_aa15:
1010:aa15  0bff             OR DI,DI
1010:aa17  741b             JZ 0x1010:aa34
1010:aa19  666a00           PUSH 0x0
1010:aa1c  c45e06           LES BX,[BP + 0x6]
1010:aa1f  26c41f           LES BX,ES:[BX]
1010:aa22  6626ff770c       PUSH dword ptr ES:[BX + 0xc]
1010:aa27  9a62321010       CALLF 0x1010:3262
1010:aa2c  8bc7             MOV AX,DI
1010:aa2e  5e               POP SI
1010:aa2f  5f               POP DI
1010:aa30  c9               LEAVE
1010:aa31  ca0800           RETF 0x8
LAB_1010_aa34:
1010:aa34  8b7ef2           MOV DI,word ptr [BP + -0xe]
1010:aa37  8e4608           MOV ES,word ptr [BP + 0x8]
1010:aa3a  eb02             JMP 0x1010:aa3e
LAB_1010_aa3c:
1010:aa3c  33ff             XOR DI,DI
LAB_1010_aa3e:
1010:aa3e  8b7606           MOV SI,word ptr [BP + 0x6]
1010:aa41  2bc9             SUB CX,CX
1010:aa43  2601bc9c00       ADD word ptr ES:[SI + 0x9c],DI
1010:aa48  26118c9e00       ADC word ptr ES:[SI + 0x9e],CX
1010:aa4d  8bc1             MOV AX,CX
1010:aa4f  2bd2             SUB DX,DX
1010:aa51  8bcf             MOV CX,DI
1010:aa53  26014c08         ADD word ptr ES:[SI + 0x8],CX
1010:aa57  13d0             ADC DX,AX
1010:aa59  b96800           MOV CX,0x68
1010:aa5c  d3e2             SHL DX,CL
1010:aa5e  2601540a         ADD word ptr ES:[SI + 0xa],DX
1010:aa62  66268b849c00     MOV EAX,dword ptr ES:[SI + 0x9c]
1010:aa68  6626394414       CMP dword ptr ES:[SI + 0x14],EAX
1010:aa6d  7521             JNZ 0x1010:aa90
1010:aa6f  8e4608           MOV ES,word ptr [BP + 0x8]
1010:aa72  26c784a2000000   MOV word ptr ES:[SI + 0xa2],0x0
1010:aa79  8d4418           LEA AX,[SI + 0x18]
1010:aa7c  06               PUSH ES
1010:aa7d  50               PUSH AX
1010:aa7e  6626ff7410       PUSH dword ptr ES:[SI + 0x10]
1010:aa83  26c41c           LES BX,ES:[SI]
1010:aa86  6626ff770c       PUSH dword ptr ES:[BX + 0xc]
1010:aa8b  9a32541010       CALLF 0x1010:5432
LAB_1010_aa90:
1010:aa90  33c0             XOR AX,AX
1010:aa92  5e               POP SI
1010:aa93  5f               POP DI
1010:aa94  c9               LEAVE
1010:aa95  ca0800           RETF 0x8
LAB_1010_aa98:
1010:aa98  b8ffff           MOV AX,0xffff
1010:aa9b  5e               POP SI
1010:aa9c  5f               POP DI
1010:aa9d  c9               LEAVE
1010:aa9e  ca0800           RETF 0x8

; ==== callback_Thunk0c ====
1010:aab4  55               PUSH BP
1010:aab5  8bec             MOV BP,SP
1010:aab7  66ff760a         PUSH dword ptr [BP + 0xa]
1010:aabb  66ff7606         PUSH dword ptr [BP + 0x6]
1010:aabf  ff5e0e           CALLF [BP + 0xe]
1010:aac2  c9               LEAVE
1010:aac3  ca0c00           RETF 0xc

; ==== callback_Thunk0e ====
1010:aac6  55               PUSH BP
1010:aac7  8bec             MOV BP,SP
1010:aac9  66ff760c         PUSH dword ptr [BP + 0xc]
1010:aacd  66ff7608         PUSH dword ptr [BP + 0x8]
1010:aad1  ff7606           PUSH word ptr [BP + 0x6]
1010:aad4  ff5e10           CALLF [BP + 0x10]
1010:aad7  c9               LEAVE
1010:aad8  ca0e00           RETF 0xe

; ==== callback_Thunk0a ====
1010:aadc  55               PUSH BP
1010:aadd  8bec             MOV BP,SP
1010:aadf  66ff7608         PUSH dword ptr [BP + 0x8]
1010:aae3  ff7606           PUSH word ptr [BP + 0x6]
1010:aae6  ff5e0c           CALLF [BP + 0xc]
1010:aae9  c9               LEAVE
1010:aaea  ca0a00           RETF 0xa

; ==== str_ctor ====
1010:aaee  c8060000         ENTER 0x6,0x0
1010:aaf2  57               PUSH DI
1010:aaf3  56               PUSH SI
1010:aaf4  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:aaf7  8e4608           MOV ES,word ptr [BP + 0x8]
1010:aafa  26c707d2b8       MOV word ptr ES:[BX],0xb8d2
1010:aaff  26c747021010     MOV word ptr ES:[BX + 0x2],0x1010
1010:ab05  662bc0           SUB EAX,EAX
1010:ab08  6626894704       MOV dword ptr ES:[BX + 0x4],EAX
1010:ab0d  26894708         MOV word ptr ES:[BX + 0x8],AX
1010:ab11  2689470a         MOV word ptr ES:[BX + 0xa],AX
1010:ab15  26394708         CMP word ptr ES:[BX + 0x8],AX
1010:ab19  7f77             JG 0x1010:ab92
1010:ab1b  6a10             PUSH 0x10
1010:ab1d  9a76830010       CALLF 0x1000:8376
1010:ab22  83c402           ADD SP,0x2
1010:ab25  8946fc           MOV word ptr [BP + -0x4],AX
1010:ab28  8956fe           MOV word ptr [BP + -0x2],DX
1010:ab2b  0bd0             OR DX,AX
1010:ab2d  7463             JZ 0x1010:ab92
1010:ab2f  c45e06           LES BX,[BP + 0x6]
1010:ab32  6626837f0400     CMP dword ptr ES:[BX + 0x4],0x0
1010:ab38  7428             JZ 0x1010:ab62
1010:ab3a  26837f0a00       CMP word ptr ES:[BX + 0xa],0x0
1010:ab3f  7e21             JLE 0x1010:ab62
1010:ab41  268b4704         MOV AX,word ptr ES:[BX + 0x4]
1010:ab45  268b5706         MOV DX,word ptr ES:[BX + 0x6]
1010:ab49  268b4f0a         MOV CX,word ptr ES:[BX + 0xa]
1010:ab4d  41               INC CX
1010:ab4e  1e               PUSH DS
1010:ab4f  8bf0             MOV SI,AX
1010:ab51  8eda             MOV DS,DX
1010:ab53  c47efc           LES DI,[BP + -0x4]
1010:ab56  d1e9             SHR CX,0x1
1010:ab58  f3a5             MOVSW.REP ES:DI,SI
1010:ab5a  13c9             ADC CX,CX
1010:ab5c  f3a4             MOVSB.REP ES:DI,SI
1010:ab5e  1f               POP DS
1010:ab5f  eb08             JMP 0x1010:ab69
LAB_1010_ab62:
1010:ab62  c45efc           LES BX,[BP + -0x4]
1010:ab65  26c60700         MOV byte ptr ES:[BX],0x0
LAB_1010_ab69:
1010:ab69  c45e06           LES BX,[BP + 0x6]
1010:ab6c  26837f0800       CMP word ptr ES:[BX + 0x8],0x0
1010:ab71  7e0d             JLE 0x1010:ab80
1010:ab73  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1010:ab78  9aa4830010       CALLF 0x1000:83a4
1010:ab7d  83c404           ADD SP,0x4
LAB_1010_ab80:
1010:ab80  668b46fc         MOV EAX,dword ptr [BP + -0x4]
1010:ab84  c45e06           LES BX,[BP + 0x6]
1010:ab87  6626894704       MOV dword ptr ES:[BX + 0x4],EAX
1010:ab8c  26c747081000     MOV word ptr ES:[BX + 0x8],0x10
LAB_1010_ab92:
1010:ab92  8b4606           MOV AX,word ptr [BP + 0x6]
1010:ab95  8b5608           MOV DX,word ptr [BP + 0x8]
1010:ab98  5e               POP SI
1010:ab99  5f               POP DI
1010:ab9a  c9               LEAVE
1010:ab9b  ca0400           RETF 0x4

; ==== vetnode_ctor ====
1010:ab9e  c8080000         ENTER 0x8,0x0
1010:aba2  57               PUSH DI
1010:aba3  56               PUSH SI
1010:aba4  c45e06           LES BX,[BP + 0x6]
1010:aba7  26c707122d       MOV word ptr ES:[BX],0x2d12
1010:abac  26c747021010     MOV word ptr ES:[BX + 0x2],0x1010
1010:abb2  26c707d2b8       MOV word ptr ES:[BX],0xb8d2
1010:abb7  26c747021010     MOV word ptr ES:[BX + 0x2],0x1010
1010:abbd  66837e0a00       CMP dword ptr [BP + 0xa],0x0
1010:abc2  7412             JZ 0x1010:abd6
1010:abc4  c47e0a           LES DI,[BP + 0xa]
1010:abc7  b9ffff           MOV CX,0xffff
1010:abca  33c0             XOR AX,AX
1010:abcc  f2ae             SCASB.REPNE ES:DI
1010:abce  f7d1             NOT CX
1010:abd0  49               DEC CX
1010:abd1  894efe           MOV word ptr [BP + -0x2],CX
1010:abd4  eb05             JMP 0x1010:abdb
LAB_1010_abd6:
1010:abd6  c746fe0000       MOV word ptr [BP + -0x2],0x0
LAB_1010_abdb:
1010:abdb  c45e06           LES BX,[BP + 0x6]
1010:abde  662bc0           SUB EAX,EAX
1010:abe1  6626894704       MOV dword ptr ES:[BX + 0x4],EAX
1010:abe6  26894708         MOV word ptr ES:[BX + 0x8],AX
1010:abea  2689470a         MOV word ptr ES:[BX + 0xa],AX
1010:abee  8b46fe           MOV AX,word ptr [BP + -0x2]
1010:abf1  26394708         CMP word ptr ES:[BX + 0x8],AX
1010:abf5  0f8f8200         JG 0x1010:ac7b
1010:abf9  051000           ADD AX,0x10
1010:abfc  24f0             AND AL,0xf0
1010:abfe  8946f8           MOV word ptr [BP + -0x8],AX
1010:ac01  50               PUSH AX
1010:ac02  9a76830010       CALLF 0x1000:8376
1010:ac07  83c402           ADD SP,0x2
1010:ac0a  8946fa           MOV word ptr [BP + -0x6],AX
1010:ac0d  8956fc           MOV word ptr [BP + -0x4],DX
1010:ac10  0bd0             OR DX,AX
1010:ac12  7504             JNZ 0x1010:ac18
1010:ac14  33d2             XOR DX,DX
1010:ac16  eb66             JMP 0x1010:ac7e
LAB_1010_ac18:
1010:ac18  c45e06           LES BX,[BP + 0x6]
1010:ac1b  6626837f0400     CMP dword ptr ES:[BX + 0x4],0x0
1010:ac21  7427             JZ 0x1010:ac4a
1010:ac23  26837f0a00       CMP word ptr ES:[BX + 0xa],0x0
1010:ac28  7e20             JLE 0x1010:ac4a
1010:ac2a  268b4704         MOV AX,word ptr ES:[BX + 0x4]
1010:ac2e  268b5706         MOV DX,word ptr ES:[BX + 0x6]
1010:ac32  268b4f0a         MOV CX,word ptr ES:[BX + 0xa]
1010:ac36  41               INC CX
1010:ac37  1e               PUSH DS
1010:ac38  8bf0             MOV SI,AX
1010:ac3a  8eda             MOV DS,DX
1010:ac3c  c47efa           LES DI,[BP + -0x6]
1010:ac3f  d1e9             SHR CX,0x1
1010:ac41  f3a5             MOVSW.REP ES:DI,SI
1010:ac43  13c9             ADC CX,CX
1010:ac45  f3a4             MOVSB.REP ES:DI,SI
1010:ac47  1f               POP DS
1010:ac48  eb07             JMP 0x1010:ac51
LAB_1010_ac4a:
1010:ac4a  c45efa           LES BX,[BP + -0x6]
1010:ac4d  26c60700         MOV byte ptr ES:[BX],0x0
LAB_1010_ac51:
1010:ac51  c45e06           LES BX,[BP + 0x6]
1010:ac54  26837f0800       CMP word ptr ES:[BX + 0x8],0x0
1010:ac59  7e0d             JLE 0x1010:ac68
1010:ac5b  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1010:ac60  9aa4830010       CALLF 0x1000:83a4
1010:ac65  83c404           ADD SP,0x4
LAB_1010_ac68:
1010:ac68  668b46fa         MOV EAX,dword ptr [BP + -0x6]
1010:ac6c  c45e06           LES BX,[BP + 0x6]
1010:ac6f  6626894704       MOV dword ptr ES:[BX + 0x4],EAX
1010:ac74  8b46f8           MOV AX,word ptr [BP + -0x8]
1010:ac77  26894708         MOV word ptr ES:[BX + 0x8],AX
LAB_1010_ac7b:
1010:ac7b  ba0100           MOV DX,0x1
LAB_1010_ac7e:
1010:ac7e  0bd2             OR DX,DX
1010:ac80  7435             JZ 0x1010:acb7
1010:ac82  837efe00         CMP word ptr [BP + -0x2],0x0
1010:ac86  742f             JZ 0x1010:acb7
1010:ac88  c45e06           LES BX,[BP + 0x6]
1010:ac8b  268b4704         MOV AX,word ptr ES:[BX + 0x4]
1010:ac8f  268b5706         MOV DX,word ptr ES:[BX + 0x6]
1010:ac93  8b760a           MOV SI,word ptr [BP + 0xa]
1010:ac96  8b7e0c           MOV DI,word ptr [BP + 0xc]
1010:ac99  8b4efe           MOV CX,word ptr [BP + -0x2]
1010:ac9c  41               INC CX
1010:ac9d  1e               PUSH DS
1010:ac9e  57               PUSH DI
1010:ac9f  8bf8             MOV DI,AX
1010:aca1  8ec2             MOV ES,DX
1010:aca3  1f               POP DS
1010:aca4  d1e9             SHR CX,0x1
1010:aca6  f3a5             MOVSW.REP ES:DI,SI
1010:aca8  13c9             ADC CX,CX
1010:acaa  f3a4             MOVSB.REP ES:DI,SI
1010:acac  1f               POP DS
1010:acad  8b46fe           MOV AX,word ptr [BP + -0x2]
1010:acb0  c45e06           LES BX,[BP + 0x6]
1010:acb3  2689470a         MOV word ptr ES:[BX + 0xa],AX
LAB_1010_acb7:
1010:acb7  8b4606           MOV AX,word ptr [BP + 0x6]
1010:acba  8b5608           MOV DX,word ptr [BP + 0x8]
1010:acbd  5e               POP SI
1010:acbe  5f               POP DI
1010:acbf  c9               LEAVE
1010:acc0  ca0800           RETF 0x8

; ==== vetnode_ctor_size ====
1010:acc4  c8060000         ENTER 0x6,0x0
1010:acc8  57               PUSH DI
1010:acc9  56               PUSH SI
1010:acca  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:accd  8e4608           MOV ES,word ptr [BP + 0x8]
1010:acd0  26c707122d       MOV word ptr ES:[BX],0x2d12
1010:acd5  26c747021010     MOV word ptr ES:[BX + 0x2],0x1010
1010:acdb  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:acde  26c707d2b8       MOV word ptr ES:[BX],0xb8d2
1010:ace3  26c747021010     MOV word ptr ES:[BX + 0x2],0x1010
1010:ace9  662bc0           SUB EAX,EAX
1010:acec  6626894704       MOV dword ptr ES:[BX + 0x4],EAX
1010:acf1  26894708         MOV word ptr ES:[BX + 0x8],AX
1010:acf5  2689470a         MOV word ptr ES:[BX + 0xa],AX
1010:acf9  8b460a           MOV AX,word ptr [BP + 0xa]
1010:acfc  26394708         CMP word ptr ES:[BX + 0x8],AX
1010:ad00  0f8f8300         JG 0x1010:ad87
1010:ad04  051000           ADD AX,0x10
1010:ad07  24f0             AND AL,0xf0
1010:ad09  8946fa           MOV word ptr [BP + -0x6],AX
1010:ad0c  50               PUSH AX
1010:ad0d  9a76830010       CALLF 0x1000:8376
1010:ad12  83c402           ADD SP,0x2
1010:ad15  8946fc           MOV word ptr [BP + -0x4],AX
1010:ad18  8956fe           MOV word ptr [BP + -0x2],DX
1010:ad1b  0bd0             OR DX,AX
1010:ad1d  7505             JNZ 0x1010:ad24
1010:ad1f  33d2             XOR DX,DX
1010:ad21  eb67             JMP 0x1010:ad8a
LAB_1010_ad24:
1010:ad24  c45e06           LES BX,[BP + 0x6]
1010:ad27  6626837f0400     CMP dword ptr ES:[BX + 0x4],0x0
1010:ad2d  7427             JZ 0x1010:ad56
1010:ad2f  26837f0a00       CMP word ptr ES:[BX + 0xa],0x0
1010:ad34  7e20             JLE 0x1010:ad56
1010:ad36  268b4704         MOV AX,word ptr ES:[BX + 0x4]
1010:ad3a  268b5706         MOV DX,word ptr ES:[BX + 0x6]
1010:ad3e  268b4f0a         MOV CX,word ptr ES:[BX + 0xa]
1010:ad42  41               INC CX
1010:ad43  1e               PUSH DS
1010:ad44  8bf0             MOV SI,AX
1010:ad46  8eda             MOV DS,DX
1010:ad48  c47efc           LES DI,[BP + -0x4]
1010:ad4b  d1e9             SHR CX,0x1
1010:ad4d  f3a5             MOVSW.REP ES:DI,SI
1010:ad4f  13c9             ADC CX,CX
1010:ad51  f3a4             MOVSB.REP ES:DI,SI
1010:ad53  1f               POP DS
1010:ad54  eb07             JMP 0x1010:ad5d
LAB_1010_ad56:
1010:ad56  c45efc           LES BX,[BP + -0x4]
1010:ad59  26c60700         MOV byte ptr ES:[BX],0x0
LAB_1010_ad5d:
1010:ad5d  c45e06           LES BX,[BP + 0x6]
1010:ad60  26837f0800       CMP word ptr ES:[BX + 0x8],0x0
1010:ad65  7e0d             JLE 0x1010:ad74
1010:ad67  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1010:ad6c  9aa4830010       CALLF 0x1000:83a4
1010:ad71  83c404           ADD SP,0x4
LAB_1010_ad74:
1010:ad74  668b46fc         MOV EAX,dword ptr [BP + -0x4]
1010:ad78  c45e06           LES BX,[BP + 0x6]
1010:ad7b  6626894704       MOV dword ptr ES:[BX + 0x4],EAX
1010:ad80  8b46fa           MOV AX,word ptr [BP + -0x6]
1010:ad83  26894708         MOV word ptr ES:[BX + 0x8],AX
LAB_1010_ad87:
1010:ad87  ba0100           MOV DX,0x1
LAB_1010_ad8a:
1010:ad8a  0bd2             OR DX,DX
1010:ad8c  7461             JZ 0x1010:adef
1010:ad8e  66837e0c00       CMP dword ptr [BP + 0xc],0x0
1010:ad93  745a             JZ 0x1010:adef
1010:ad95  c47e0c           LES DI,[BP + 0xc]
1010:ad98  b9ffff           MOV CX,0xffff
1010:ad9b  33c0             XOR AX,AX
1010:ad9d  f2ae             SCASB.REPNE ES:DI
1010:ad9f  f7d1             NOT CX
1010:ada1  49               DEC CX
1010:ada2  8bd9             MOV BX,CX
1010:ada4  0bd9             OR BX,CX
1010:ada6  7447             JZ 0x1010:adef
1010:ada8  895efe           MOV word ptr [BP + -0x2],BX
1010:adab  395e0a           CMP word ptr [BP + 0xa],BX
1010:adae  7d06             JGE 0x1010:adb6
1010:adb0  8b460a           MOV AX,word ptr [BP + 0xa]
1010:adb3  8946fe           MOV word ptr [BP + -0x2],AX
LAB_1010_adb6:
1010:adb6  c45e06           LES BX,[BP + 0x6]
1010:adb9  268b4704         MOV AX,word ptr ES:[BX + 0x4]
1010:adbd  268b5706         MOV DX,word ptr ES:[BX + 0x6]
1010:adc1  8b760c           MOV SI,word ptr [BP + 0xc]
1010:adc4  8b7e0e           MOV DI,word ptr [BP + 0xe]
1010:adc7  8b4efe           MOV CX,word ptr [BP + -0x2]
1010:adca  1e               PUSH DS
1010:adcb  57               PUSH DI
1010:adcc  8bf8             MOV DI,AX
1010:adce  8ec2             MOV ES,DX
1010:add0  1f               POP DS
1010:add1  d1e9             SHR CX,0x1
1010:add3  f3a5             MOVSW.REP ES:DI,SI
1010:add5  13c9             ADC CX,CX
1010:add7  f3a4             MOVSB.REP ES:DI,SI
1010:add9  1f               POP DS
1010:adda  c45e06           LES BX,[BP + 0x6]
1010:addd  26c45f04         LES BX,ES:[BX + 0x4]
1010:ade1  8b76fe           MOV SI,word ptr [BP + -0x2]
1010:ade4  26c60000         MOV byte ptr ES:[BX + SI],0x0
1010:ade8  c45e06           LES BX,[BP + 0x6]
1010:adeb  2689770a         MOV word ptr ES:[BX + 0xa],SI
LAB_1010_adef:
1010:adef  8b4606           MOV AX,word ptr [BP + 0x6]
1010:adf2  8b5608           MOV DX,word ptr [BP + 0x8]
1010:adf5  5e               POP SI
1010:adf6  5f               POP DI
1010:adf7  c9               LEAVE
1010:adf8  ca0a00           RETF 0xa

; ==== vetnode_copy_ctor ====
1010:adfc  c8080000         ENTER 0x8,0x0
1010:ae00  57               PUSH DI
1010:ae01  56               PUSH SI
1010:ae02  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:ae05  8e4608           MOV ES,word ptr [BP + 0x8]
1010:ae08  26c707122d       MOV word ptr ES:[BX],0x2d12
1010:ae0d  26c747021010     MOV word ptr ES:[BX + 0x2],0x1010
1010:ae13  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:ae16  26c707d2b8       MOV word ptr ES:[BX],0xb8d2
1010:ae1b  26c747021010     MOV word ptr ES:[BX + 0x2],0x1010
1010:ae21  662bc0           SUB EAX,EAX
1010:ae24  6626894704       MOV dword ptr ES:[BX + 0x4],EAX
1010:ae29  26894708         MOV word ptr ES:[BX + 0x8],AX
1010:ae2d  2689470a         MOV word ptr ES:[BX + 0xa],AX
1010:ae31  8e5e0c           MOV DS,word ptr [BP + 0xc]
1010:ae34  8b760a           MOV SI,word ptr [BP + 0xa]
1010:ae37  8b440a           MOV AX,word ptr [SI + 0xa]
1010:ae3a  26394708         CMP word ptr ES:[BX + 0x8],AX
1010:ae3e  7f22             JG 0x1010:ae62
1010:ae40  16               PUSH SS
1010:ae41  1f               POP DS
1010:ae42  051000           ADD AX,0x10
1010:ae45  24f0             AND AL,0xf0
1010:ae47  8946f8           MOV word ptr [BP + -0x8],AX
1010:ae4a  50               PUSH AX
1010:ae4b  9a76830010       CALLF 0x1000:8376
1010:ae50  83c402           ADD SP,0x2
1010:ae53  8946fc           MOV word ptr [BP + -0x4],AX
1010:ae56  8956fe           MOV word ptr [BP + -0x2],DX
1010:ae59  0bd0             OR DX,AX
1010:ae5b  7509             JNZ 0x1010:ae66
1010:ae5d  33d2             XOR DX,DX
1010:ae5f  eb6b             JMP 0x1010:aecc
LAB_1010_ae62:
1010:ae62  16               PUSH SS
1010:ae63  1f               POP DS
1010:ae64  eb63             JMP 0x1010:aec9
LAB_1010_ae66:
1010:ae66  c45e06           LES BX,[BP + 0x6]
1010:ae69  6626837f0400     CMP dword ptr ES:[BX + 0x4],0x0
1010:ae6f  7427             JZ 0x1010:ae98
1010:ae71  26837f0a00       CMP word ptr ES:[BX + 0xa],0x0
1010:ae76  7e20             JLE 0x1010:ae98
1010:ae78  268b4704         MOV AX,word ptr ES:[BX + 0x4]
1010:ae7c  268b5706         MOV DX,word ptr ES:[BX + 0x6]
1010:ae80  268b4f0a         MOV CX,word ptr ES:[BX + 0xa]
1010:ae84  41               INC CX
1010:ae85  1e               PUSH DS
1010:ae86  8bf0             MOV SI,AX
1010:ae88  8eda             MOV DS,DX
1010:ae8a  c47efc           LES DI,[BP + -0x4]
1010:ae8d  d1e9             SHR CX,0x1
1010:ae8f  f3a5             MOVSW.REP ES:DI,SI
1010:ae91  13c9             ADC CX,CX
1010:ae93  f3a4             MOVSB.REP ES:DI,SI
1010:ae95  1f               POP DS
1010:ae96  eb07             JMP 0x1010:ae9f
LAB_1010_ae98:
1010:ae98  c45efc           LES BX,[BP + -0x4]
1010:ae9b  26c60700         MOV byte ptr ES:[BX],0x0
LAB_1010_ae9f:
1010:ae9f  c45e06           LES BX,[BP + 0x6]
1010:aea2  26837f0800       CMP word ptr ES:[BX + 0x8],0x0
1010:aea7  7e0d             JLE 0x1010:aeb6
1010:aea9  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1010:aeae  9aa4830010       CALLF 0x1000:83a4
1010:aeb3  83c404           ADD SP,0x4
LAB_1010_aeb6:
1010:aeb6  668b46fc         MOV EAX,dword ptr [BP + -0x4]
1010:aeba  c45e06           LES BX,[BP + 0x6]
1010:aebd  6626894704       MOV dword ptr ES:[BX + 0x4],EAX
1010:aec2  8b46f8           MOV AX,word ptr [BP + -0x8]
1010:aec5  26894708         MOV word ptr ES:[BX + 0x8],AX
LAB_1010_aec9:
1010:aec9  ba0100           MOV DX,0x1
LAB_1010_aecc:
1010:aecc  0bd2             OR DX,DX
1010:aece  7443             JZ 0x1010:af13
1010:aed0  c45e0a           LES BX,[BP + 0xa]
1010:aed3  26837f0a00       CMP word ptr ES:[BX + 0xa],0x0
1010:aed8  7439             JZ 0x1010:af13
1010:aeda  c45e06           LES BX,[BP + 0x6]
1010:aedd  268b4704         MOV AX,word ptr ES:[BX + 0x4]
1010:aee1  268b5706         MOV DX,word ptr ES:[BX + 0x6]
1010:aee5  c45e0a           LES BX,[BP + 0xa]
1010:aee8  268b7704         MOV SI,word ptr ES:[BX + 0x4]
1010:aeec  268b7f06         MOV DI,word ptr ES:[BX + 0x6]
1010:aef0  268b4f0a         MOV CX,word ptr ES:[BX + 0xa]
1010:aef4  41               INC CX
1010:aef5  1e               PUSH DS
1010:aef6  57               PUSH DI
1010:aef7  8bf8             MOV DI,AX
1010:aef9  8ec2             MOV ES,DX
1010:aefb  1f               POP DS
1010:aefc  d1e9             SHR CX,0x1
1010:aefe  f3a5             MOVSW.REP ES:DI,SI
1010:af00  13c9             ADC CX,CX
1010:af02  f3a4             MOVSB.REP ES:DI,SI
1010:af04  1f               POP DS
1010:af05  c45e0a           LES BX,[BP + 0xa]
1010:af08  268b470a         MOV AX,word ptr ES:[BX + 0xa]
1010:af0c  c45e06           LES BX,[BP + 0x6]
1010:af0f  2689470a         MOV word ptr ES:[BX + 0xa],AX
LAB_1010_af13:
1010:af13  8b4606           MOV AX,word ptr [BP + 0x6]
1010:af16  8b5608           MOV DX,word ptr [BP + 0x8]
1010:af19  5e               POP SI
1010:af1a  5f               POP DI
1010:af1b  c9               LEAVE
1010:af1c  ca0800           RETF 0x8

; ==== str_CharAt ====
1010:af20  55               PUSH BP
1010:af21  8bec             MOV BP,SP
1010:af23  57               PUSH DI
1010:af24  56               PUSH SI
1010:af25  8b7e06           MOV DI,word ptr [BP + 0x6]
1010:af28  8e4608           MOV ES,word ptr [BP + 0x8]
1010:af2b  268b4506         MOV AX,word ptr ES:[DI + 0x6]
1010:af2f  260b4504         OR AX,word ptr ES:[DI + 0x4]
1010:af33  741b             JZ 0x1010:af50
1010:af35  8b5e0a           MOV BX,word ptr [BP + 0xa]
1010:af38  0bdb             OR BX,BX
1010:af3a  7c14             JL 0x1010:af50
1010:af3c  26395d0a         CMP word ptr ES:[DI + 0xa],BX
1010:af40  7e0e             JLE 0x1010:af50
1010:af42  26c47504         LES SI,ES:[DI + 0x4]
1010:af46  268a00           MOV AL,byte ptr ES:[BX + SI]
1010:af49  5e               POP SI
1010:af4a  5f               POP DI
1010:af4b  c9               LEAVE
1010:af4c  ca0600           RETF 0x6
LAB_1010_af50:
1010:af50  32c0             XOR AL,AL
1010:af52  5e               POP SI
1010:af53  5f               POP DI
1010:af54  c9               LEAVE
1010:af55  ca0600           RETF 0x6

; ==== str_GetData ====
1010:af58  55               PUSH BP
1010:af59  8bec             MOV BP,SP
1010:af5b  c45e06           LES BX,[BP + 0x6]
1010:af5e  268b4704         MOV AX,word ptr ES:[BX + 0x4]
1010:af62  268b5706         MOV DX,word ptr ES:[BX + 0x6]
1010:af66  c9               LEAVE
1010:af67  ca0400           RETF 0x4

; ==== str_Length ====
1010:af6a  55               PUSH BP
1010:af6b  8bec             MOV BP,SP
1010:af6d  c45e06           LES BX,[BP + 0x6]
1010:af70  268b470a         MOV AX,word ptr ES:[BX + 0xa]
1010:af74  c9               LEAVE
1010:af75  ca0400           RETF 0x4

; ==== str_IsEmpty ====
1010:af78  55               PUSH BP
1010:af79  8bec             MOV BP,SP
1010:af7b  c45e06           LES BX,[BP + 0x6]
1010:af7e  26837f0a01       CMP word ptr ES:[BX + 0xa],0x1
1010:af83  1bc0             SBB AX,AX
1010:af85  f7d8             NEG AX
1010:af87  c9               LEAVE
1010:af88  ca0400           RETF 0x4

; ==== str_Clear ====
1010:af8c  55               PUSH BP
1010:af8d  8bec             MOV BP,SP
1010:af8f  c45e06           LES BX,[BP + 0x6]
1010:af92  26c7470a0000     MOV word ptr ES:[BX + 0xa],0x0
1010:af98  c9               LEAVE
1010:af99  ca0400           RETF 0x4

; ==== str_Equals ====
1010:af9c  c8040000         ENTER 0x4,0x0
1010:afa0  57               PUSH DI
1010:afa1  56               PUSH SI
1010:afa2  c45e06           LES BX,[BP + 0x6]
1010:afa5  83c304           ADD BX,0x4
1010:afa8  895efc           MOV word ptr [BP + -0x4],BX
1010:afab  8c46fe           MOV word ptr [BP + -0x2],ES
1010:afae  6626833f00       CMP dword ptr ES:[BX],0x0
1010:afb3  7447             JZ 0x1010:affc
1010:afb5  c45e0a           LES BX,[BP + 0xa]
1010:afb8  6626837f0400     CMP dword ptr ES:[BX + 0x4],0x0
1010:afbe  743c             JZ 0x1010:affc
1010:afc0  c45efc           LES BX,[BP + -0x4]
1010:afc3  268b37           MOV SI,word ptr ES:[BX]
1010:afc6  268b4f02         MOV CX,word ptr ES:[BX + 0x2]
1010:afca  c45e0a           LES BX,[BP + 0xa]
1010:afcd  268b7f04         MOV DI,word ptr ES:[BX + 0x4]
1010:afd1  268b5706         MOV DX,word ptr ES:[BX + 0x6]
1010:afd5  1e               PUSH DS
1010:afd6  8ec2             MOV ES,DX
1010:afd8  8ed9             MOV DS,CX
1010:afda  b9ffff           MOV CX,0xffff
1010:afdd  33c0             XOR AX,AX
1010:afdf  f2ae             SCASB.REPNE ES:DI
1010:afe1  f7d1             NOT CX
1010:afe3  2bf9             SUB DI,CX
1010:afe5  f3a6             CMPSB.REPE ES:DI,SI
1010:afe7  7405             JZ 0x1010:afee
1010:afe9  1bc0             SBB AX,AX
1010:afeb  1dffff           SBB AX,0xffff
LAB_1010_afee:
1010:afee  1f               POP DS
1010:afef  3d0100           CMP AX,0x1
1010:aff2  1bc0             SBB AX,AX
1010:aff4  f7d8             NEG AX
1010:aff6  5e               POP SI
1010:aff7  5f               POP DI
1010:aff8  c9               LEAVE
1010:aff9  ca0800           RETF 0x8
LAB_1010_affc:
1010:affc  c45efc           LES BX,[BP + -0x4]
1010:afff  6626833f00       CMP dword ptr ES:[BX],0x0
1010:b004  7514             JNZ 0x1010:b01a
1010:b006  c45e0a           LES BX,[BP + 0xa]
1010:b009  6626837f0400     CMP dword ptr ES:[BX + 0x4],0x0
1010:b00f  7509             JNZ 0x1010:b01a
1010:b011  b80100           MOV AX,0x1
1010:b014  5e               POP SI
1010:b015  5f               POP DI
1010:b016  c9               LEAVE
1010:b017  ca0800           RETF 0x8
LAB_1010_b01a:
1010:b01a  33c0             XOR AX,AX
1010:b01c  5e               POP SI
1010:b01d  5f               POP DI
1010:b01e  c9               LEAVE
1010:b01f  ca0800           RETF 0x8

; ==== str_EqualsNoCase ====
1010:b022  c8040000         ENTER 0x4,0x0
1010:b026  57               PUSH DI
1010:b027  56               PUSH SI
1010:b028  c45e06           LES BX,[BP + 0x6]
1010:b02b  83c304           ADD BX,0x4
1010:b02e  8c46fe           MOV word ptr [BP + -0x2],ES
1010:b031  6626833f00       CMP dword ptr ES:[BX],0x0
1010:b036  7436             JZ 0x1010:b06e
1010:b038  66837e0a00       CMP dword ptr [BP + 0xa],0x0
1010:b03d  742f             JZ 0x1010:b06e
1010:b03f  268b37           MOV SI,word ptr ES:[BX]
1010:b042  268b4f02         MOV CX,word ptr ES:[BX + 0x2]
1010:b046  1e               PUSH DS
1010:b047  8ed9             MOV DS,CX
1010:b049  c47e0a           LES DI,[BP + 0xa]
1010:b04c  b9ffff           MOV CX,0xffff
1010:b04f  33c0             XOR AX,AX
1010:b051  f2ae             SCASB.REPNE ES:DI
1010:b053  f7d1             NOT CX
1010:b055  2bf9             SUB DI,CX
1010:b057  f3a6             CMPSB.REPE ES:DI,SI
1010:b059  7405             JZ 0x1010:b060
1010:b05b  1bc0             SBB AX,AX
1010:b05d  1dffff           SBB AX,0xffff
LAB_1010_b060:
1010:b060  1f               POP DS
1010:b061  3d0100           CMP AX,0x1
1010:b064  1bc0             SBB AX,AX
1010:b066  f7d8             NEG AX
1010:b068  5e               POP SI
1010:b069  5f               POP DI
1010:b06a  c9               LEAVE
1010:b06b  ca0800           RETF 0x8
LAB_1010_b06e:
1010:b06e  8e46fe           MOV ES,word ptr [BP + -0x2]
1010:b071  6626833f00       CMP dword ptr ES:[BX],0x0
1010:b076  7510             JNZ 0x1010:b088
1010:b078  66837e0a00       CMP dword ptr [BP + 0xa],0x0
1010:b07d  7509             JNZ 0x1010:b088
1010:b07f  b80100           MOV AX,0x1
1010:b082  5e               POP SI
1010:b083  5f               POP DI
1010:b084  c9               LEAVE
1010:b085  ca0800           RETF 0x8
LAB_1010_b088:
1010:b088  33c0             XOR AX,AX
1010:b08a  5e               POP SI
1010:b08b  5f               POP DI
1010:b08c  c9               LEAVE
1010:b08d  ca0800           RETF 0x8

; ==== str_EqualsAlt ====
1010:b090  c8040000         ENTER 0x4,0x0
1010:b094  57               PUSH DI
1010:b095  56               PUSH SI
1010:b096  c45e06           LES BX,[BP + 0x6]
1010:b099  83c304           ADD BX,0x4
1010:b09c  895efc           MOV word ptr [BP + -0x4],BX
1010:b09f  8c46fe           MOV word ptr [BP + -0x2],ES
1010:b0a2  6626833f00       CMP dword ptr ES:[BX],0x0
1010:b0a7  7447             JZ 0x1010:b0f0
1010:b0a9  c45e0a           LES BX,[BP + 0xa]
1010:b0ac  6626837f0400     CMP dword ptr ES:[BX + 0x4],0x0
1010:b0b2  743c             JZ 0x1010:b0f0
1010:b0b4  c45efc           LES BX,[BP + -0x4]
1010:b0b7  268b37           MOV SI,word ptr ES:[BX]
1010:b0ba  268b4f02         MOV CX,word ptr ES:[BX + 0x2]
1010:b0be  c45e0a           LES BX,[BP + 0xa]
1010:b0c1  268b7f04         MOV DI,word ptr ES:[BX + 0x4]
1010:b0c5  268b5706         MOV DX,word ptr ES:[BX + 0x6]
1010:b0c9  1e               PUSH DS
1010:b0ca  8ec2             MOV ES,DX
1010:b0cc  8ed9             MOV DS,CX
1010:b0ce  b9ffff           MOV CX,0xffff
1010:b0d1  33c0             XOR AX,AX
1010:b0d3  f2ae             SCASB.REPNE ES:DI
1010:b0d5  f7d1             NOT CX
1010:b0d7  2bf9             SUB DI,CX
1010:b0d9  f3a6             CMPSB.REPE ES:DI,SI
1010:b0db  7405             JZ 0x1010:b0e2
1010:b0dd  1bc0             SBB AX,AX
1010:b0df  1dffff           SBB AX,0xffff
LAB_1010_b0e2:
1010:b0e2  1f               POP DS
1010:b0e3  3d0100           CMP AX,0x1
1010:b0e6  1bc0             SBB AX,AX
1010:b0e8  40               INC AX
1010:b0e9  5e               POP SI
1010:b0ea  5f               POP DI
1010:b0eb  c9               LEAVE
1010:b0ec  ca0800           RETF 0x8
LAB_1010_b0f0:
1010:b0f0  c45efc           LES BX,[BP + -0x4]
1010:b0f3  6626833f00       CMP dword ptr ES:[BX],0x0
1010:b0f8  7514             JNZ 0x1010:b10e
1010:b0fa  c45e0a           LES BX,[BP + 0xa]
1010:b0fd  6626837f0400     CMP dword ptr ES:[BX + 0x4],0x0
1010:b103  7509             JNZ 0x1010:b10e
1010:b105  33c0             XOR AX,AX
1010:b107  5e               POP SI
1010:b108  5f               POP DI
1010:b109  c9               LEAVE
1010:b10a  ca0800           RETF 0x8
LAB_1010_b10e:
1010:b10e  b80100           MOV AX,0x1
1010:b111  5e               POP SI
1010:b112  5f               POP DI
1010:b113  c9               LEAVE
1010:b114  ca0800           RETF 0x8

; ==== str_Compare ====
1010:b118  c8040000         ENTER 0x4,0x0
1010:b11c  57               PUSH DI
1010:b11d  56               PUSH SI
1010:b11e  8e5e08           MOV DS,word ptr [BP + 0x8]
1010:b121  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:b124  83c304           ADD BX,0x4
1010:b127  895efc           MOV word ptr [BP + -0x4],BX
1010:b12a  66833f00         CMP dword ptr [BX],0x0
1010:b12e  7442             JZ 0x1010:b172
1010:b130  c45e0a           LES BX,[BP + 0xa]
1010:b133  6626837f0400     CMP dword ptr ES:[BX + 0x4],0x0
1010:b139  7437             JZ 0x1010:b172
1010:b13b  268b4704         MOV AX,word ptr ES:[BX + 0x4]
1010:b13f  268b5706         MOV DX,word ptr ES:[BX + 0x6]
1010:b143  8b5efc           MOV BX,word ptr [BP + -0x4]
1010:b146  8bc8             MOV CX,AX
1010:b148  8bf2             MOV SI,DX
1010:b14a  8b07             MOV AX,word ptr [BX]
1010:b14c  8b5702           MOV DX,word ptr [BX + 0x2]
1010:b14f  8bf9             MOV DI,CX
1010:b151  1e               PUSH DS
1010:b152  8bce             MOV CX,SI
1010:b154  8bf0             MOV SI,AX
1010:b156  8ec1             MOV ES,CX
1010:b158  8eda             MOV DS,DX
1010:b15a  b9ffff           MOV CX,0xffff
1010:b15d  33c0             XOR AX,AX
1010:b15f  f2ae             SCASB.REPNE ES:DI
1010:b161  f7d1             NOT CX
1010:b163  2bf9             SUB DI,CX
1010:b165  f3a6             CMPSB.REPE ES:DI,SI
1010:b167  7405             JZ 0x1010:b16e
1010:b169  1bc0             SBB AX,AX
1010:b16b  1dffff           SBB AX,0xffff
LAB_1010_b16e:
1010:b16e  1f               POP DS
1010:b16f  eb21             JMP 0x1010:b192
LAB_1010_b172:
1010:b172  8b5efc           MOV BX,word ptr [BP + -0x4]
1010:b175  66833f00         CMP dword ptr [BX],0x0
1010:b179  7405             JZ 0x1010:b180
1010:b17b  b80100           MOV AX,0x1
1010:b17e  eb12             JMP 0x1010:b192
LAB_1010_b180:
1010:b180  c45e0a           LES BX,[BP + 0xa]
1010:b183  6626837f0400     CMP dword ptr ES:[BX + 0x4],0x0
1010:b189  7405             JZ 0x1010:b190
1010:b18b  b8ffff           MOV AX,0xffff
1010:b18e  eb02             JMP 0x1010:b192
LAB_1010_b190:
1010:b190  33c0             XOR AX,AX
LAB_1010_b192:
1010:b192  16               PUSH SS
1010:b193  1f               POP DS
1010:b194  5e               POP SI
1010:b195  5f               POP DI
1010:b196  c9               LEAVE
1010:b197  ca0800           RETF 0x8

; ==== str_Assign ====
1010:b19a  c8080000         ENTER 0x8,0x0
1010:b19e  57               PUSH DI
1010:b19f  56               PUSH SI
1010:b1a0  c45e06           LES BX,[BP + 0x6]
1010:b1a3  26c7470a0000     MOV word ptr ES:[BX + 0xa],0x0
1010:b1a9  c45e0a           LES BX,[BP + 0xa]
1010:b1ac  268b470a         MOV AX,word ptr ES:[BX + 0xa]
1010:b1b0  c45e06           LES BX,[BP + 0x6]
1010:b1b3  26394708         CMP word ptr ES:[BX + 0x8],AX
1010:b1b7  0f8f8200         JG 0x1010:b23d
1010:b1bb  051000           ADD AX,0x10
1010:b1be  24f0             AND AL,0xf0
1010:b1c0  8946f8           MOV word ptr [BP + -0x8],AX
1010:b1c3  50               PUSH AX
1010:b1c4  9a76830010       CALLF 0x1000:8376
1010:b1c9  83c402           ADD SP,0x2
1010:b1cc  8946fc           MOV word ptr [BP + -0x4],AX
1010:b1cf  8956fe           MOV word ptr [BP + -0x2],DX
1010:b1d2  0bd0             OR DX,AX
1010:b1d4  7504             JNZ 0x1010:b1da
1010:b1d6  33d2             XOR DX,DX
1010:b1d8  eb66             JMP 0x1010:b240
LAB_1010_b1da:
1010:b1da  c45e06           LES BX,[BP + 0x6]
1010:b1dd  6626837f0400     CMP dword ptr ES:[BX + 0x4],0x0
1010:b1e3  7427             JZ 0x1010:b20c
1010:b1e5  26837f0a00       CMP word ptr ES:[BX + 0xa],0x0
1010:b1ea  7e20             JLE 0x1010:b20c
1010:b1ec  268b4704         MOV AX,word ptr ES:[BX + 0x4]
1010:b1f0  268b5706         MOV DX,word ptr ES:[BX + 0x6]
1010:b1f4  268b4f0a         MOV CX,word ptr ES:[BX + 0xa]
1010:b1f8  41               INC CX
1010:b1f9  1e               PUSH DS
1010:b1fa  8bf0             MOV SI,AX
1010:b1fc  8eda             MOV DS,DX
1010:b1fe  c47efc           LES DI,[BP + -0x4]
1010:b201  d1e9             SHR CX,0x1
1010:b203  f3a5             MOVSW.REP ES:DI,SI
1010:b205  13c9             ADC CX,CX
1010:b207  f3a4             MOVSB.REP ES:DI,SI
1010:b209  1f               POP DS
1010:b20a  eb07             JMP 0x1010:b213
LAB_1010_b20c:
1010:b20c  c45efc           LES BX,[BP + -0x4]
1010:b20f  26c60700         MOV byte ptr ES:[BX],0x0
LAB_1010_b213:
1010:b213  c45e06           LES BX,[BP + 0x6]
1010:b216  26837f0800       CMP word ptr ES:[BX + 0x8],0x0
1010:b21b  7e0d             JLE 0x1010:b22a
1010:b21d  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1010:b222  9aa4830010       CALLF 0x1000:83a4
1010:b227  83c404           ADD SP,0x4
LAB_1010_b22a:
1010:b22a  668b46fc         MOV EAX,dword ptr [BP + -0x4]
1010:b22e  c45e06           LES BX,[BP + 0x6]
1010:b231  6626894704       MOV dword ptr ES:[BX + 0x4],EAX
1010:b236  8b46f8           MOV AX,word ptr [BP + -0x8]
1010:b239  26894708         MOV word ptr ES:[BX + 0x8],AX
LAB_1010_b23d:
1010:b23d  ba0100           MOV DX,0x1
LAB_1010_b240:
1010:b240  0bd2             OR DX,DX
1010:b242  7443             JZ 0x1010:b287
1010:b244  c45e0a           LES BX,[BP + 0xa]
1010:b247  26837f0a00       CMP word ptr ES:[BX + 0xa],0x0
1010:b24c  7439             JZ 0x1010:b287
1010:b24e  c45e06           LES BX,[BP + 0x6]
1010:b251  268b4704         MOV AX,word ptr ES:[BX + 0x4]
1010:b255  268b5706         MOV DX,word ptr ES:[BX + 0x6]
1010:b259  c45e0a           LES BX,[BP + 0xa]
1010:b25c  268b7704         MOV SI,word ptr ES:[BX + 0x4]
1010:b260  268b7f06         MOV DI,word ptr ES:[BX + 0x6]
1010:b264  268b4f0a         MOV CX,word ptr ES:[BX + 0xa]
1010:b268  41               INC CX
1010:b269  1e               PUSH DS
1010:b26a  57               PUSH DI
1010:b26b  8bf8             MOV DI,AX
1010:b26d  8ec2             MOV ES,DX
1010:b26f  1f               POP DS
1010:b270  d1e9             SHR CX,0x1
1010:b272  f3a5             MOVSW.REP ES:DI,SI
1010:b274  13c9             ADC CX,CX
1010:b276  f3a4             MOVSB.REP ES:DI,SI
1010:b278  1f               POP DS
1010:b279  c45e0a           LES BX,[BP + 0xa]
1010:b27c  268b470a         MOV AX,word ptr ES:[BX + 0xa]
1010:b280  c45e06           LES BX,[BP + 0x6]
1010:b283  2689470a         MOV word ptr ES:[BX + 0xa],AX
LAB_1010_b287:
1010:b287  8b4606           MOV AX,word ptr [BP + 0x6]
1010:b28a  8b5608           MOV DX,word ptr [BP + 0x8]
1010:b28d  5e               POP SI
1010:b28e  5f               POP DI
1010:b28f  c9               LEAVE
1010:b290  ca0800           RETF 0x8

; ==== str_AppendCStr ====
1010:b294  c8080000         ENTER 0x8,0x0
1010:b298  57               PUSH DI
1010:b299  56               PUSH SI
1010:b29a  66837e0a00       CMP dword ptr [BP + 0xa],0x0
1010:b29f  7413             JZ 0x1010:b2b4
1010:b2a1  c47e0a           LES DI,[BP + 0xa]
1010:b2a4  b9ffff           MOV CX,0xffff
1010:b2a7  33c0             XOR AX,AX
1010:b2a9  f2ae             SCASB.REPNE ES:DI
1010:b2ab  f7d1             NOT CX
1010:b2ad  49               DEC CX
1010:b2ae  894efe           MOV word ptr [BP + -0x2],CX
1010:b2b1  eb06             JMP 0x1010:b2b9
LAB_1010_b2b4:
1010:b2b4  c746fe0000       MOV word ptr [BP + -0x2],0x0
LAB_1010_b2b9:
1010:b2b9  c45e06           LES BX,[BP + 0x6]
1010:b2bc  26c7470a0000     MOV word ptr ES:[BX + 0xa],0x0
1010:b2c2  8b46fe           MOV AX,word ptr [BP + -0x2]
1010:b2c5  26394708         CMP word ptr ES:[BX + 0x8],AX
1010:b2c9  0f8f8200         JG 0x1010:b34f
1010:b2cd  051000           ADD AX,0x10
1010:b2d0  24f0             AND AL,0xf0
1010:b2d2  8946f8           MOV word ptr [BP + -0x8],AX
1010:b2d5  50               PUSH AX
1010:b2d6  9a76830010       CALLF 0x1000:8376
1010:b2db  83c402           ADD SP,0x2
1010:b2de  8946fa           MOV word ptr [BP + -0x6],AX
1010:b2e1  8956fc           MOV word ptr [BP + -0x4],DX
1010:b2e4  0bd0             OR DX,AX
1010:b2e6  7504             JNZ 0x1010:b2ec
1010:b2e8  33d2             XOR DX,DX
1010:b2ea  eb66             JMP 0x1010:b352
LAB_1010_b2ec:
1010:b2ec  c45e06           LES BX,[BP + 0x6]
1010:b2ef  6626837f0400     CMP dword ptr ES:[BX + 0x4],0x0
1010:b2f5  7427             JZ 0x1010:b31e
1010:b2f7  26837f0a00       CMP word ptr ES:[BX + 0xa],0x0
1010:b2fc  7e20             JLE 0x1010:b31e
1010:b2fe  268b4704         MOV AX,word ptr ES:[BX + 0x4]
1010:b302  268b5706         MOV DX,word ptr ES:[BX + 0x6]
1010:b306  268b4f0a         MOV CX,word ptr ES:[BX + 0xa]
1010:b30a  41               INC CX
1010:b30b  1e               PUSH DS
1010:b30c  8bf0             MOV SI,AX
1010:b30e  8eda             MOV DS,DX
1010:b310  c47efa           LES DI,[BP + -0x6]
1010:b313  d1e9             SHR CX,0x1
1010:b315  f3a5             MOVSW.REP ES:DI,SI
1010:b317  13c9             ADC CX,CX
1010:b319  f3a4             MOVSB.REP ES:DI,SI
1010:b31b  1f               POP DS
1010:b31c  eb07             JMP 0x1010:b325
LAB_1010_b31e:
1010:b31e  c45efa           LES BX,[BP + -0x6]
1010:b321  26c60700         MOV byte ptr ES:[BX],0x0
LAB_1010_b325:
1010:b325  c45e06           LES BX,[BP + 0x6]
1010:b328  26837f0800       CMP word ptr ES:[BX + 0x8],0x0
1010:b32d  7e0d             JLE 0x1010:b33c
1010:b32f  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1010:b334  9aa4830010       CALLF 0x1000:83a4
1010:b339  83c404           ADD SP,0x4
LAB_1010_b33c:
1010:b33c  668b46fa         MOV EAX,dword ptr [BP + -0x6]
1010:b340  c45e06           LES BX,[BP + 0x6]
1010:b343  6626894704       MOV dword ptr ES:[BX + 0x4],EAX
1010:b348  8b46f8           MOV AX,word ptr [BP + -0x8]
1010:b34b  26894708         MOV word ptr ES:[BX + 0x8],AX
LAB_1010_b34f:
1010:b34f  ba0100           MOV DX,0x1
LAB_1010_b352:
1010:b352  0bd2             OR DX,DX
1010:b354  7435             JZ 0x1010:b38b
1010:b356  837efe00         CMP word ptr [BP + -0x2],0x0
1010:b35a  742f             JZ 0x1010:b38b
1010:b35c  c45e06           LES BX,[BP + 0x6]
1010:b35f  268b4704         MOV AX,word ptr ES:[BX + 0x4]
1010:b363  268b5706         MOV DX,word ptr ES:[BX + 0x6]
1010:b367  8b760a           MOV SI,word ptr [BP + 0xa]
1010:b36a  8b7e0c           MOV DI,word ptr [BP + 0xc]
1010:b36d  8b4efe           MOV CX,word ptr [BP + -0x2]
1010:b370  41               INC CX
1010:b371  1e               PUSH DS
1010:b372  57               PUSH DI
1010:b373  8bf8             MOV DI,AX
1010:b375  8ec2             MOV ES,DX
1010:b377  1f               POP DS
1010:b378  d1e9             SHR CX,0x1
1010:b37a  f3a5             MOVSW.REP ES:DI,SI
1010:b37c  13c9             ADC CX,CX
1010:b37e  f3a4             MOVSB.REP ES:DI,SI
1010:b380  1f               POP DS
1010:b381  8b46fe           MOV AX,word ptr [BP + -0x2]
1010:b384  c45e06           LES BX,[BP + 0x6]
1010:b387  2689470a         MOV word ptr ES:[BX + 0xa],AX
LAB_1010_b38b:
1010:b38b  8b4606           MOV AX,word ptr [BP + 0x6]
1010:b38e  8b5608           MOV DX,word ptr [BP + 0x8]
1010:b391  5e               POP SI
1010:b392  5f               POP DI
1010:b393  c9               LEAVE
1010:b394  ca0800           RETF 0x8

; ==== str_Concat ====
1010:b398  c8080000         ENTER 0x8,0x0
1010:b39c  57               PUSH DI
1010:b39d  56               PUSH SI
1010:b39e  8e5e0c           MOV DS,word ptr [BP + 0xc]
1010:b3a1  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:b3a4  8e4608           MOV ES,word ptr [BP + 0x8]
1010:b3a7  8b760a           MOV SI,word ptr [BP + 0xa]
1010:b3aa  268b470a         MOV AX,word ptr ES:[BX + 0xa]
1010:b3ae  03440a           ADD AX,word ptr [SI + 0xa]
1010:b3b1  8946fe           MOV word ptr [BP + -0x2],AX
1010:b3b4  263b4708         CMP AX,word ptr ES:[BX + 0x8]
1010:b3b8  7c22             JL 0x1010:b3dc
1010:b3ba  16               PUSH SS
1010:b3bb  1f               POP DS
1010:b3bc  051000           ADD AX,0x10
1010:b3bf  24f0             AND AL,0xf0
1010:b3c1  8946f8           MOV word ptr [BP + -0x8],AX
1010:b3c4  50               PUSH AX
1010:b3c5  9a76830010       CALLF 0x1000:8376
1010:b3ca  83c402           ADD SP,0x2
1010:b3cd  8946fa           MOV word ptr [BP + -0x6],AX
1010:b3d0  8956fc           MOV word ptr [BP + -0x4],DX
1010:b3d3  0bd0             OR DX,AX
1010:b3d5  7509             JNZ 0x1010:b3e0
1010:b3d7  33d2             XOR DX,DX
1010:b3d9  eb6b             JMP 0x1010:b446
LAB_1010_b3dc:
1010:b3dc  16               PUSH SS
1010:b3dd  1f               POP DS
1010:b3de  eb63             JMP 0x1010:b443
LAB_1010_b3e0:
1010:b3e0  c45e06           LES BX,[BP + 0x6]
1010:b3e3  6626837f0400     CMP dword ptr ES:[BX + 0x4],0x0
1010:b3e9  7427             JZ 0x1010:b412
1010:b3eb  26837f0a00       CMP word ptr ES:[BX + 0xa],0x0
1010:b3f0  7e20             JLE 0x1010:b412
1010:b3f2  268b4704         MOV AX,word ptr ES:[BX + 0x4]
1010:b3f6  268b5706         MOV DX,word ptr ES:[BX + 0x6]
1010:b3fa  268b4f0a         MOV CX,word ptr ES:[BX + 0xa]
1010:b3fe  41               INC CX
1010:b3ff  1e               PUSH DS
1010:b400  8bf0             MOV SI,AX
1010:b402  8eda             MOV DS,DX
1010:b404  c47efa           LES DI,[BP + -0x6]
1010:b407  d1e9             SHR CX,0x1
1010:b409  f3a5             MOVSW.REP ES:DI,SI
1010:b40b  13c9             ADC CX,CX
1010:b40d  f3a4             MOVSB.REP ES:DI,SI
1010:b40f  1f               POP DS
1010:b410  eb07             JMP 0x1010:b419
LAB_1010_b412:
1010:b412  c45efa           LES BX,[BP + -0x6]
1010:b415  26c60700         MOV byte ptr ES:[BX],0x0
LAB_1010_b419:
1010:b419  c45e06           LES BX,[BP + 0x6]
1010:b41c  26837f0800       CMP word ptr ES:[BX + 0x8],0x0
1010:b421  7e0d             JLE 0x1010:b430
1010:b423  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1010:b428  9aa4830010       CALLF 0x1000:83a4
1010:b42d  83c404           ADD SP,0x4
LAB_1010_b430:
1010:b430  668b46fa         MOV EAX,dword ptr [BP + -0x6]
1010:b434  c45e06           LES BX,[BP + 0x6]
1010:b437  6626894704       MOV dword ptr ES:[BX + 0x4],EAX
1010:b43c  8b46f8           MOV AX,word ptr [BP + -0x8]
1010:b43f  26894708         MOV word ptr ES:[BX + 0x8],AX
LAB_1010_b443:
1010:b443  ba0100           MOV DX,0x1
LAB_1010_b446:
1010:b446  0bd2             OR DX,DX
1010:b448  743b             JZ 0x1010:b485
1010:b44a  837efe00         CMP word ptr [BP + -0x2],0x0
1010:b44e  7435             JZ 0x1010:b485
1010:b450  c45e0a           LES BX,[BP + 0xa]
1010:b453  268b4704         MOV AX,word ptr ES:[BX + 0x4]
1010:b457  268b5706         MOV DX,word ptr ES:[BX + 0x6]
1010:b45b  268b4f0a         MOV CX,word ptr ES:[BX + 0xa]
1010:b45f  41               INC CX
1010:b460  c45e06           LES BX,[BP + 0x6]
1010:b463  268b770a         MOV SI,word ptr ES:[BX + 0xa]
1010:b467  26c45f04         LES BX,ES:[BX + 0x4]
1010:b46b  1e               PUSH DS
1010:b46c  8d38             LEA DI,[BX + SI]
1010:b46e  8bf0             MOV SI,AX
1010:b470  8eda             MOV DS,DX
1010:b472  d1e9             SHR CX,0x1
1010:b474  f3a5             MOVSW.REP ES:DI,SI
1010:b476  13c9             ADC CX,CX
1010:b478  f3a4             MOVSB.REP ES:DI,SI
1010:b47a  1f               POP DS
1010:b47b  8b46fe           MOV AX,word ptr [BP + -0x2]
1010:b47e  c45e06           LES BX,[BP + 0x6]
1010:b481  2689470a         MOV word ptr ES:[BX + 0xa],AX
LAB_1010_b485:
1010:b485  8b4606           MOV AX,word ptr [BP + 0x6]
1010:b488  8b5608           MOV DX,word ptr [BP + 0x8]
1010:b48b  5e               POP SI
1010:b48c  5f               POP DI
1010:b48d  c9               LEAVE
1010:b48e  ca0800           RETF 0x8

; ==== str_AssignCStr ====
1010:b492  c80a0000         ENTER 0xa,0x0
1010:b496  57               PUSH DI
1010:b497  56               PUSH SI
1010:b498  66837e0a00       CMP dword ptr [BP + 0xa],0x0
1010:b49d  7413             JZ 0x1010:b4b2
1010:b49f  c47e0a           LES DI,[BP + 0xa]
1010:b4a2  b9ffff           MOV CX,0xffff
1010:b4a5  33c0             XOR AX,AX
1010:b4a7  f2ae             SCASB.REPNE ES:DI
1010:b4a9  f7d1             NOT CX
1010:b4ab  49               DEC CX
1010:b4ac  894efe           MOV word ptr [BP + -0x2],CX
1010:b4af  eb06             JMP 0x1010:b4b7
LAB_1010_b4b2:
1010:b4b2  c746fe0000       MOV word ptr [BP + -0x2],0x0
LAB_1010_b4b7:
1010:b4b7  c45e06           LES BX,[BP + 0x6]
1010:b4ba  268b470a         MOV AX,word ptr ES:[BX + 0xa]
1010:b4be  0346fe           ADD AX,word ptr [BP + -0x2]
1010:b4c1  8946fc           MOV word ptr [BP + -0x4],AX
1010:b4c4  263b4708         CMP AX,word ptr ES:[BX + 0x8]
1010:b4c8  0f8c8300         JL 0x1010:b54f
1010:b4cc  051000           ADD AX,0x10
1010:b4cf  24f0             AND AL,0xf0
1010:b4d1  8946f6           MOV word ptr [BP + -0xa],AX
1010:b4d4  50               PUSH AX
1010:b4d5  9a76830010       CALLF 0x1000:8376
1010:b4da  83c402           ADD SP,0x2
1010:b4dd  8946f8           MOV word ptr [BP + -0x8],AX
1010:b4e0  8956fa           MOV word ptr [BP + -0x6],DX
1010:b4e3  0bd0             OR DX,AX
1010:b4e5  7505             JNZ 0x1010:b4ec
1010:b4e7  33d2             XOR DX,DX
1010:b4e9  eb67             JMP 0x1010:b552
LAB_1010_b4ec:
1010:b4ec  c45e06           LES BX,[BP + 0x6]
1010:b4ef  6626837f0400     CMP dword ptr ES:[BX + 0x4],0x0
1010:b4f5  7427             JZ 0x1010:b51e
1010:b4f7  26837f0a00       CMP word ptr ES:[BX + 0xa],0x0
1010:b4fc  7e20             JLE 0x1010:b51e
1010:b4fe  268b4704         MOV AX,word ptr ES:[BX + 0x4]
1010:b502  268b5706         MOV DX,word ptr ES:[BX + 0x6]
1010:b506  268b4f0a         MOV CX,word ptr ES:[BX + 0xa]
1010:b50a  41               INC CX
1010:b50b  1e               PUSH DS
1010:b50c  8bf0             MOV SI,AX
1010:b50e  8eda             MOV DS,DX
1010:b510  c47ef8           LES DI,[BP + -0x8]
1010:b513  d1e9             SHR CX,0x1
1010:b515  f3a5             MOVSW.REP ES:DI,SI
1010:b517  13c9             ADC CX,CX
1010:b519  f3a4             MOVSB.REP ES:DI,SI
1010:b51b  1f               POP DS
1010:b51c  eb07             JMP 0x1010:b525
LAB_1010_b51e:
1010:b51e  c45ef8           LES BX,[BP + -0x8]
1010:b521  26c60700         MOV byte ptr ES:[BX],0x0
LAB_1010_b525:
1010:b525  c45e06           LES BX,[BP + 0x6]
1010:b528  26837f0800       CMP word ptr ES:[BX + 0x8],0x0
1010:b52d  7e0d             JLE 0x1010:b53c
1010:b52f  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1010:b534  9aa4830010       CALLF 0x1000:83a4
1010:b539  83c404           ADD SP,0x4
LAB_1010_b53c:
1010:b53c  668b46f8         MOV EAX,dword ptr [BP + -0x8]
1010:b540  c45e06           LES BX,[BP + 0x6]
1010:b543  6626894704       MOV dword ptr ES:[BX + 0x4],EAX
1010:b548  8b46f6           MOV AX,word ptr [BP + -0xa]
1010:b54b  26894708         MOV word ptr ES:[BX + 0x8],AX
LAB_1010_b54f:
1010:b54f  ba0100           MOV DX,0x1
LAB_1010_b552:
1010:b552  0bd2             OR DX,DX
1010:b554  7435             JZ 0x1010:b58b
1010:b556  837efc00         CMP word ptr [BP + -0x4],0x0
1010:b55a  742f             JZ 0x1010:b58b
1010:b55c  c45e06           LES BX,[BP + 0x6]
1010:b55f  268b770a         MOV SI,word ptr ES:[BX + 0xa]
1010:b563  26c45f04         LES BX,ES:[BX + 0x4]
1010:b567  8b460a           MOV AX,word ptr [BP + 0xa]
1010:b56a  8b560c           MOV DX,word ptr [BP + 0xc]
1010:b56d  8b4efe           MOV CX,word ptr [BP + -0x2]
1010:b570  41               INC CX
1010:b571  1e               PUSH DS
1010:b572  8d38             LEA DI,[BX + SI]
1010:b574  8bf0             MOV SI,AX
1010:b576  8eda             MOV DS,DX
1010:b578  d1e9             SHR CX,0x1
1010:b57a  f3a5             MOVSW.REP ES:DI,SI
1010:b57c  13c9             ADC CX,CX
1010:b57e  f3a4             MOVSB.REP ES:DI,SI
1010:b580  1f               POP DS
1010:b581  8b46fc           MOV AX,word ptr [BP + -0x4]
1010:b584  c45e06           LES BX,[BP + 0x6]
1010:b587  2689470a         MOV word ptr ES:[BX + 0xa],AX
LAB_1010_b58b:
1010:b58b  8b4606           MOV AX,word ptr [BP + 0x6]
1010:b58e  8b5608           MOV DX,word ptr [BP + 0x8]
1010:b591  5e               POP SI
1010:b592  5f               POP DI
1010:b593  c9               LEAVE
1010:b594  ca0800           RETF 0x8

; ==== FUN_1010_b598 ====
1010:b598  c8080000         ENTER 0x8,0x0
1010:b59c  57               PUSH DI
1010:b59d  56               PUSH SI
1010:b59e  807e0a00         CMP byte ptr [BP + 0xa],0x0
1010:b5a2  0f84d100         JZ 0x1010:b677
1010:b5a6  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:b5a9  8e4608           MOV ES,word ptr [BP + 0x8]
1010:b5ac  268b470a         MOV AX,word ptr ES:[BX + 0xa]
1010:b5b0  40               INC AX
1010:b5b1  8946fa           MOV word ptr [BP + -0x6],AX
1010:b5b4  263b4708         CMP AX,word ptr ES:[BX + 0x8]
1010:b5b8  0f8c8300         JL 0x1010:b63f
1010:b5bc  051000           ADD AX,0x10
1010:b5bf  24f0             AND AL,0xf0
1010:b5c1  8946f8           MOV word ptr [BP + -0x8],AX
1010:b5c4  50               PUSH AX
1010:b5c5  9a76830010       CALLF 0x1000:8376
1010:b5ca  83c402           ADD SP,0x2
1010:b5cd  8946fc           MOV word ptr [BP + -0x4],AX
1010:b5d0  8956fe           MOV word ptr [BP + -0x2],DX
1010:b5d3  0bd0             OR DX,AX
1010:b5d5  7505             JNZ 0x1010:b5dc
1010:b5d7  33d2             XOR DX,DX
1010:b5d9  eb67             JMP 0x1010:b642
LAB_1010_b5dc:
1010:b5dc  c45e06           LES BX,[BP + 0x6]
1010:b5df  6626837f0400     CMP dword ptr ES:[BX + 0x4],0x0
1010:b5e5  7427             JZ 0x1010:b60e
1010:b5e7  26837f0a00       CMP word ptr ES:[BX + 0xa],0x0
1010:b5ec  7e20             JLE 0x1010:b60e
1010:b5ee  268b4704         MOV AX,word ptr ES:[BX + 0x4]
1010:b5f2  268b5706         MOV DX,word ptr ES:[BX + 0x6]
1010:b5f6  268b4f0a         MOV CX,word ptr ES:[BX + 0xa]
1010:b5fa  41               INC CX
1010:b5fb  1e               PUSH DS
1010:b5fc  8bf0             MOV SI,AX
1010:b5fe  8eda             MOV DS,DX
1010:b600  c47efc           LES DI,[BP + -0x4]
1010:b603  d1e9             SHR CX,0x1
1010:b605  f3a5             MOVSW.REP ES:DI,SI
1010:b607  13c9             ADC CX,CX
1010:b609  f3a4             MOVSB.REP ES:DI,SI
1010:b60b  1f               POP DS
1010:b60c  eb07             JMP 0x1010:b615
LAB_1010_b60e:
1010:b60e  c45efc           LES BX,[BP + -0x4]
1010:b611  26c60700         MOV byte ptr ES:[BX],0x0
LAB_1010_b615:
1010:b615  c45e06           LES BX,[BP + 0x6]
1010:b618  26837f0800       CMP word ptr ES:[BX + 0x8],0x0
1010:b61d  7e0d             JLE 0x1010:b62c
1010:b61f  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1010:b624  9aa4830010       CALLF 0x1000:83a4
1010:b629  83c404           ADD SP,0x4
LAB_1010_b62c:
1010:b62c  668b46fc         MOV EAX,dword ptr [BP + -0x4]
1010:b630  c45e06           LES BX,[BP + 0x6]
1010:b633  6626894704       MOV dword ptr ES:[BX + 0x4],EAX
1010:b638  8b46f8           MOV AX,word ptr [BP + -0x8]
1010:b63b  26894708         MOV word ptr ES:[BX + 0x8],AX
LAB_1010_b63f:
1010:b63f  ba0100           MOV DX,0x1
LAB_1010_b642:
1010:b642  0bd2             OR DX,DX
1010:b644  7431             JZ 0x1010:b677
1010:b646  8a460a           MOV AL,byte ptr [BP + 0xa]
1010:b649  c45e06           LES BX,[BP + 0x6]
1010:b64c  268b770a         MOV SI,word ptr ES:[BX + 0xa]
1010:b650  26c45f04         LES BX,ES:[BX + 0x4]
1010:b654  268800           MOV byte ptr ES:[BX + SI],AL
1010:b657  c45e06           LES BX,[BP + 0x6]
1010:b65a  8bf3             MOV SI,BX
1010:b65c  268b5f0a         MOV BX,word ptr ES:[BX + 0xa]
1010:b660  8bc3             MOV AX,BX
1010:b662  26c45c04         LES BX,ES:[SI + 0x4]
1010:b666  8bf0             MOV SI,AX
1010:b668  26c6400100       MOV byte ptr ES:[BX + SI + 0x1],0x0
1010:b66d  8b46fa           MOV AX,word ptr [BP + -0x6]
1010:b670  c45e06           LES BX,[BP + 0x6]
1010:b673  2689470a         MOV word ptr ES:[BX + 0xa],AX
LAB_1010_b677:
1010:b677  8b4606           MOV AX,word ptr [BP + 0x6]
1010:b67a  8b5608           MOV DX,word ptr [BP + 0x8]
1010:b67d  5e               POP SI
1010:b67e  5f               POP DI
1010:b67f  c9               LEAVE
1010:b680  ca0600           RETF 0x6

; ==== vetnode_dtor ====
1010:b684  55               PUSH BP
1010:b685  8bec             MOV BP,SP
1010:b687  56               PUSH SI
1010:b688  c47606           LES SI,[BP + 0x6]
1010:b68b  26c704d2b8       MOV word ptr ES:[SI],0xb8d2
1010:b690  26c744021010     MOV word ptr ES:[SI + 0x2],0x1010
1010:b696  6626837c0400     CMP dword ptr ES:[SI + 0x4],0x0
1010:b69c  7410             JZ 0x1010:b6ae
1010:b69e  8e4608           MOV ES,word ptr [BP + 0x8]
1010:b6a1  6626ff7404       PUSH dword ptr ES:[SI + 0x4]
1010:b6a6  9aa4830010       CALLF 0x1000:83a4
1010:b6ab  83c404           ADD SP,0x4
LAB_1010_b6ae:
1010:b6ae  8e4608           MOV ES,word ptr [BP + 0x8]
1010:b6b1  26c704122d       MOV word ptr ES:[SI],0x2d12
1010:b6b6  26c744021010     MOV word ptr ES:[SI + 0x2],0x1010
1010:b6bc  5e               POP SI
1010:b6bd  c9               LEAVE
1010:b6be  ca0400           RETF 0x4

; ==== str_AppendChar ====
1010:b6c2  c8020000         ENTER 0x2,0x0
1010:b6c6  57               PUSH DI
1010:b6c7  56               PUSH SI
1010:b6c8  8b7606           MOV SI,word ptr [BP + 0x6]
1010:b6cb  32c0             XOR AL,AL
1010:b6cd  8846fe           MOV byte ptr [BP + -0x2],AL
1010:b6d0  8846ff           MOV byte ptr [BP + -0x1],AL
1010:b6d3  8e4608           MOV ES,word ptr [BP + 0x8]
1010:b6d6  268b4406         MOV AX,word ptr ES:[SI + 0x6]
1010:b6da  260b4404         OR AX,word ptr ES:[SI + 0x4]
1010:b6de  7422             JZ 0x1010:b702
1010:b6e0  26ff7406         PUSH word ptr ES:[SI + 0x6]
1010:b6e4  268b4404         MOV AX,word ptr ES:[SI + 0x4]
1010:b6e8  50               PUSH AX
1010:b6e9  268b5406         MOV DX,word ptr ES:[SI + 0x6]
1010:b6ed  8bf8             MOV DI,AX
1010:b6ef  8ec2             MOV ES,DX
1010:b6f1  b9ffff           MOV CX,0xffff
1010:b6f4  33c0             XOR AX,AX
1010:b6f6  f2ae             SCASB.REPNE ES:DI
1010:b6f8  f7d1             NOT CX
1010:b6fa  49               DEC CX
1010:b6fb  034e0a           ADD CX,word ptr [BP + 0xa]
1010:b6fe  51               PUSH CX
1010:b6ff  eb0e             JMP 0x1010:b70f
LAB_1010_b702:
1010:b702  837e0a00         CMP word ptr [BP + 0xa],0x0
1010:b706  7410             JZ 0x1010:b718
1010:b708  8d46fe           LEA AX,[BP + -0x2]
1010:b70b  16               PUSH SS
1010:b70c  50               PUSH AX
1010:b70d  6a01             PUSH 0x1
LAB_1010_b70f:
1010:b70f  66ff760c         PUSH dword ptr [BP + 0xc]
1010:b713  9a461a0010       CALLF 0x1000:1a46
LAB_1010_b718:
1010:b718  5e               POP SI
1010:b719  5f               POP DI
1010:b71a  c9               LEAVE
1010:b71b  ca0a00           RETF 0xa

; ==== str_ReadFromStream ====
1010:b71e  c80c0200         ENTER 0x20c,0x0
1010:b722  57               PUSH DI
1010:b723  56               PUSH SI
1010:b724  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:b727  33c0             XOR AX,AX
1010:b729  8946f4           MOV word ptr [BP + -0xc],AX
1010:b72c  8e4608           MOV ES,word ptr [BP + 0x8]
1010:b72f  2689470a         MOV word ptr ES:[BX + 0xa],AX
LAB_1010_b733:
1010:b733  33f6             XOR SI,SI
1010:b735  8b7e0a           MOV DI,word ptr [BP + 0xa]
LAB_1010_b738:
1010:b738  ff760c           PUSH word ptr [BP + 0xc]
1010:b73b  57               PUSH DI
1010:b73c  9a36170010       CALLF 0x1000:1736
1010:b741  8882f4fd         MOV byte ptr [BP + SI + 0xfdf4],AL
1010:b745  8e460c           MOV ES,word ptr [BP + 0xc]
1010:b748  26c41d           LES BX,ES:[DI]
1010:b74b  8b460c           MOV AX,word ptr [BP + 0xc]
1010:b74e  268b5f02         MOV BX,word ptr ES:[BX + 0x2]
1010:b752  8ec0             MOV ES,AX
1010:b754  03df             ADD BX,DI
1010:b756  26f6470801       TEST byte ptr ES:[BX + 0x8],0x1
1010:b75b  7405             JZ 0x1010:b762
1010:b75d  c682f4fd00       MOV byte ptr [BP + SI + 0xfdf4],0x0
LAB_1010_b762:
1010:b762  80baf4fd00       CMP byte ptr [BP + SI + 0xfdf4],0x0
1010:b767  7409             JZ 0x1010:b772
1010:b769  46               INC SI
1010:b76a  81fe0002         CMP SI,0x200
1010:b76e  7cc8             JL 0x1010:b738
1010:b770  eb05             JMP 0x1010:b777
LAB_1010_b772:
1010:b772  c746f40100       MOV word ptr [BP + -0xc],0x1
LAB_1010_b777:
1010:b777  0bf6             OR SI,SI
1010:b779  0f84f200         JZ 0x1010:b86f
1010:b77d  8d86f4fd         LEA AX,[BP + 0xfdf4]
1010:b781  8cd1             MOV CX,SS
1010:b783  0bc8             OR CX,AX
1010:b785  7417             JZ 0x1010:b79e
1010:b787  8dbef4fd         LEA DI,[BP + 0xfdf4]
1010:b78b  8cd0             MOV AX,SS
1010:b78d  8ec0             MOV ES,AX
1010:b78f  b9ffff           MOV CX,0xffff
1010:b792  33c0             XOR AX,AX
1010:b794  f2ae             SCASB.REPNE ES:DI
1010:b796  f7d1             NOT CX
1010:b798  49               DEC CX
1010:b799  894efc           MOV word ptr [BP + -0x4],CX
1010:b79c  eb05             JMP 0x1010:b7a3
LAB_1010_b79e:
1010:b79e  c746fc0000       MOV word ptr [BP + -0x4],0x0
LAB_1010_b7a3:
1010:b7a3  c45e06           LES BX,[BP + 0x6]
1010:b7a6  268b470a         MOV AX,word ptr ES:[BX + 0xa]
1010:b7aa  0346fc           ADD AX,word ptr [BP + -0x4]
1010:b7ad  8946fe           MOV word ptr [BP + -0x2],AX
1010:b7b0  263b4708         CMP AX,word ptr ES:[BX + 0x8]
1010:b7b4  0f8c8300         JL 0x1010:b83b
1010:b7b8  051000           ADD AX,0x10
1010:b7bb  24f0             AND AL,0xf0
1010:b7bd  8946f6           MOV word ptr [BP + -0xa],AX
1010:b7c0  50               PUSH AX
1010:b7c1  9a76830010       CALLF 0x1000:8376
1010:b7c6  83c402           ADD SP,0x2
1010:b7c9  8946f8           MOV word ptr [BP + -0x8],AX
1010:b7cc  8956fa           MOV word ptr [BP + -0x6],DX
1010:b7cf  0bd0             OR DX,AX
1010:b7d1  7505             JNZ 0x1010:b7d8
1010:b7d3  33d2             XOR DX,DX
1010:b7d5  eb67             JMP 0x1010:b83e
LAB_1010_b7d8:
1010:b7d8  c45e06           LES BX,[BP + 0x6]
1010:b7db  6626837f0400     CMP dword ptr ES:[BX + 0x4],0x0
1010:b7e1  7427             JZ 0x1010:b80a
1010:b7e3  26837f0a00       CMP word ptr ES:[BX + 0xa],0x0
1010:b7e8  7e20             JLE 0x1010:b80a
1010:b7ea  268b4704         MOV AX,word ptr ES:[BX + 0x4]
1010:b7ee  268b5706         MOV DX,word ptr ES:[BX + 0x6]
1010:b7f2  268b4f0a         MOV CX,word ptr ES:[BX + 0xa]
1010:b7f6  41               INC CX
1010:b7f7  1e               PUSH DS
1010:b7f8  8bf0             MOV SI,AX
1010:b7fa  8eda             MOV DS,DX
1010:b7fc  c47ef8           LES DI,[BP + -0x8]
1010:b7ff  d1e9             SHR CX,0x1
1010:b801  f3a5             MOVSW.REP ES:DI,SI
1010:b803  13c9             ADC CX,CX
1010:b805  f3a4             MOVSB.REP ES:DI,SI
1010:b807  1f               POP DS
1010:b808  eb07             JMP 0x1010:b811
LAB_1010_b80a:
1010:b80a  c45ef8           LES BX,[BP + -0x8]
1010:b80d  26c60700         MOV byte ptr ES:[BX],0x0
LAB_1010_b811:
1010:b811  c45e06           LES BX,[BP + 0x6]
1010:b814  26837f0800       CMP word ptr ES:[BX + 0x8],0x0
1010:b819  7e0d             JLE 0x1010:b828
1010:b81b  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1010:b820  9aa4830010       CALLF 0x1000:83a4
1010:b825  83c404           ADD SP,0x4
LAB_1010_b828:
1010:b828  668b46f8         MOV EAX,dword ptr [BP + -0x8]
1010:b82c  c45e06           LES BX,[BP + 0x6]
1010:b82f  6626894704       MOV dword ptr ES:[BX + 0x4],EAX
1010:b834  8b46f6           MOV AX,word ptr [BP + -0xa]
1010:b837  26894708         MOV word ptr ES:[BX + 0x8],AX
LAB_1010_b83b:
1010:b83b  ba0100           MOV DX,0x1
LAB_1010_b83e:
1010:b83e  0bd2             OR DX,DX
1010:b840  742d             JZ 0x1010:b86f
1010:b842  837efe00         CMP word ptr [BP + -0x2],0x0
1010:b846  7427             JZ 0x1010:b86f
1010:b848  c45e06           LES BX,[BP + 0x6]
1010:b84b  268b770a         MOV SI,word ptr ES:[BX + 0xa]
1010:b84f  26c45f04         LES BX,ES:[BX + 0x4]
1010:b853  8b4efc           MOV CX,word ptr [BP + -0x4]
1010:b856  41               INC CX
1010:b857  8d38             LEA DI,[BX + SI]
1010:b859  8db6f4fd         LEA SI,[BP + 0xfdf4]
1010:b85d  d1e9             SHR CX,0x1
1010:b85f  f3a5             MOVSW.REP ES:DI,SI
1010:b861  13c9             ADC CX,CX
1010:b863  f3a4             MOVSB.REP ES:DI,SI
1010:b865  8b46fe           MOV AX,word ptr [BP + -0x2]
1010:b868  c45e06           LES BX,[BP + 0x6]
1010:b86b  2689470a         MOV word ptr ES:[BX + 0xa],AX
LAB_1010_b86f:
1010:b86f  837ef400         CMP word ptr [BP + -0xc],0x0
1010:b873  0f84bcfe         JZ 0x1010:b733
1010:b877  5e               POP SI
1010:b878  5f               POP DI
1010:b879  c9               LEAVE
1010:b87a  ca0800           RETF 0x8

; ==== FUN_1010_b87e ====
1010:b87e  55               PUSH BP
1010:b87f  8bec             MOV BP,SP
1010:b881  56               PUSH SI
1010:b882  c47606           LES SI,[BP + 0x6]
1010:b885  26c704d2b8       MOV word ptr ES:[SI],0xb8d2
1010:b88a  26c744021010     MOV word ptr ES:[SI + 0x2],0x1010
1010:b890  6626837c0400     CMP dword ptr ES:[SI + 0x4],0x0
1010:b896  7410             JZ 0x1010:b8a8
1010:b898  8e4608           MOV ES,word ptr [BP + 0x8]
1010:b89b  6626ff7404       PUSH dword ptr ES:[SI + 0x4]
1010:b8a0  9aa4830010       CALLF 0x1000:83a4
1010:b8a5  83c404           ADD SP,0x4
LAB_1010_b8a8:
1010:b8a8  8e4608           MOV ES,word ptr [BP + 0x8]
1010:b8ab  26c704122d       MOV word ptr ES:[SI],0x2d12
1010:b8b0  26c744021010     MOV word ptr ES:[SI + 0x2],0x1010
1010:b8b6  f6460a01         TEST byte ptr [BP + 0xa],0x1
1010:b8ba  740c             JZ 0x1010:b8c8
1010:b8bc  ff7608           PUSH word ptr [BP + 0x8]
1010:b8bf  56               PUSH SI
1010:b8c0  9aa4830010       CALLF 0x1000:83a4
1010:b8c5  83c404           ADD SP,0x4
LAB_1010_b8c8:
1010:b8c8  8bc6             MOV AX,SI
1010:b8ca  8b5608           MOV DX,word ptr [BP + 0x8]
1010:b8cd  5e               POP SI
1010:b8ce  c9               LEAVE
1010:b8cf  ca0600           RETF 0x6

; ==== vepfn_JumpTake ====
1010:b8ee  55               PUSH BP
1010:b8ef  8bec             MOV BP,SP
1010:b8f1  56               PUSH SI
1010:b8f2  8b7606           MOV SI,word ptr [BP + 0x6]
1010:b8f5  666800000100     PUSH 0x10000
1010:b8fb  8e4608           MOV ES,word ptr [BP + 0x8]
1010:b8fe  26c45c04         LES BX,ES:[SI + 0x4]
1010:b902  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:b907  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:b90c  9a52601810       CALLF 0x1018:6052
1010:b911  66ff760a         PUSH dword ptr [BP + 0xa]
1010:b915  8e4608           MOV ES,word ptr [BP + 0x8]
1010:b918  6626ff7404       PUSH dword ptr ES:[SI + 0x4]
1010:b91d  9a8c1c1010       CALLF 0x1010:1c8c
1010:b922  5e               POP SI
1010:b923  c9               LEAVE
1010:b924  ca0800           RETF 0x8

; ==== FUN_1010_b928 ====
1010:b928  55               PUSH BP
1010:b929  8bec             MOV BP,SP
1010:b92b  56               PUSH SI
1010:b92c  8b7606           MOV SI,word ptr [BP + 0x6]
1010:b92f  837e0e00         CMP word ptr [BP + 0xe],0x0
1010:b933  744b             JZ 0x1010:b980
1010:b935  8e4608           MOV ES,word ptr [BP + 0x8]
1010:b938  26c45c04         LES BX,ES:[SI + 0x4]
1010:b93c  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:b941  6626ff771c       PUSH dword ptr ES:[BX + 0x1c]
1010:b946  9ac88a1010       CALLF 0x1010:8ac8
1010:b94b  666800000d00     PUSH 0xd0000
1010:b951  8e4608           MOV ES,word ptr [BP + 0x8]
1010:b954  26c45c04         LES BX,ES:[SI + 0x4]
1010:b958  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:b95d  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:b962  9a52601810       CALLF 0x1018:6052
1010:b967  666a00           PUSH 0x0
1010:b96a  8e4608           MOV ES,word ptr [BP + 0x8]
1010:b96d  26c45c04         LES BX,ES:[SI + 0x4]
1010:b971  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:b976  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1010:b97b  9a32490810       CALLF 0x1008:4932
LAB_1010_b980:
1010:b980  66ff760a         PUSH dword ptr [BP + 0xa]
1010:b984  8e4608           MOV ES,word ptr [BP + 0x8]
1010:b987  6626ff7404       PUSH dword ptr ES:[SI + 0x4]
1010:b98c  9aac1e1010       CALLF 0x1010:1eac
1010:b991  5e               POP SI
1010:b992  c9               LEAVE
1010:b993  ca0a00           RETF 0xa

; ==== hotspot_RefreshAll ====
1010:b996  55               PUSH BP
1010:b997  8bec             MOV BP,SP
1010:b999  56               PUSH SI
1010:b99a  8b7606           MOV SI,word ptr [BP + 0x6]
1010:b99d  6a02             PUSH 0x2
1010:b99f  66ff760a         PUSH dword ptr [BP + 0xa]
1010:b9a3  8e4608           MOV ES,word ptr [BP + 0x8]
1010:b9a6  26c45c04         LES BX,ES:[SI + 0x4]
1010:b9aa  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:b9af  6626ff7714       PUSH dword ptr ES:[BX + 0x14]
1010:b9b4  26c45f14         LES BX,ES:[BX + 0x14]
1010:b9b8  26c41f           LES BX,ES:[BX]
1010:b9bb  26ff5f20         CALLF [BX + 0x20]
1010:b9bf  6a06             PUSH 0x6
1010:b9c1  8e4608           MOV ES,word ptr [BP + 0x8]
1010:b9c4  26c45c04         LES BX,ES:[SI + 0x4]
1010:b9c8  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:b9cd  6626ff7714       PUSH dword ptr ES:[BX + 0x14]
1010:b9d2  26c45f14         LES BX,ES:[BX + 0x14]
1010:b9d6  26c41f           LES BX,ES:[BX]
1010:b9d9  26ff5f24         CALLF [BX + 0x24]
1010:b9dd  b80100           MOV AX,0x1
1010:b9e0  5e               POP SI
1010:b9e1  c9               LEAVE
1010:b9e2  ca0a00           RETF 0xa

; ==== FUN_1010_b9e6 ====
1010:b9e6  55               PUSH BP
1010:b9e7  8bec             MOV BP,SP
1010:b9e9  56               PUSH SI
1010:b9ea  833e740200       CMP word ptr [0x274],0x0
1010:b9ef  7441             JZ 0x1010:ba32
1010:b9f1  8b7606           MOV SI,word ptr [BP + 0x6]
1010:b9f4  8e4608           MOV ES,word ptr [BP + 0x8]
1010:b9f7  26c45c04         LES BX,ES:[SI + 0x4]
1010:b9fb  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:ba00  6626ff7714       PUSH dword ptr ES:[BX + 0x14]
1010:ba05  26c45f14         LES BX,ES:[BX + 0x14]
1010:ba09  26c41f           LES BX,ES:[BX]
1010:ba0c  26ff9f8c00       CALLF [BX + 0x8c]
1010:ba11  66ff760a         PUSH dword ptr [BP + 0xa]
1010:ba15  8e4608           MOV ES,word ptr [BP + 0x8]
1010:ba18  26c45c04         LES BX,ES:[SI + 0x4]
1010:ba1c  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:ba21  6626ff7714       PUSH dword ptr ES:[BX + 0x14]
1010:ba26  26c45f14         LES BX,ES:[BX + 0x14]
1010:ba2a  26c41f           LES BX,ES:[BX]
1010:ba2d  26ff9f9400       CALLF [BX + 0x94]
LAB_1010_ba32:
1010:ba32  b80100           MOV AX,0x1
1010:ba35  5e               POP SI
1010:ba36  c9               LEAVE
1010:ba37  ca0a00           RETF 0xa

; ==== vepfn_BUSY ====
1010:ba3a  55               PUSH BP
1010:ba3b  8bec             MOV BP,SP
1010:ba3d  56               PUSH SI
1010:ba3e  33f6             XOR SI,SI
1010:ba40  c45e06           LES BX,[BP + 0x6]
1010:ba43  26c45f04         LES BX,ES:[BX + 0x4]
1010:ba47  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:ba4c  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:ba51  9a82601810       CALLF 0x1018:6082
1010:ba56  a803             TEST AL,0x3
1010:ba58  7403             JZ 0x1010:ba5d
1010:ba5a  be6400           MOV SI,0x64
LAB_1010_ba5d:
1010:ba5d  8bc6             MOV AX,SI
1010:ba5f  5e               POP SI
1010:ba60  c9               LEAVE
1010:ba61  ca0600           RETF 0x6

; ==== vepfn_CONTROL ====
1010:ba64  c8040000         ENTER 0x4,0x0
1010:ba68  57               PUSH DI
1010:ba69  56               PUSH SI
1010:ba6a  8b7606           MOV SI,word ptr [BP + 0x6]
1010:ba6d  33db             XOR BX,BX
1010:ba6f  8e4608           MOV ES,word ptr [BP + 0x8]
1010:ba72  26c47c04         LES DI,ES:[SI + 0x4]
1010:ba76  26c4bd4c01       LES DI,ES:[DI + 0x14c]
1010:ba7b  26c47d14         LES DI,ES:[DI + 0x14]
1010:ba7f  81c77e01         ADD DI,0x17e
1010:ba83  8b460a           MOV AX,word ptr [BP + 0xa]
1010:ba86  268505           TEST word ptr ES:[DI],AX
1010:ba89  7438             JZ 0x1010:bac3
1010:ba8b  8bdf             MOV BX,DI
1010:ba8d  26c7070000       MOV word ptr ES:[BX],0x0
1010:ba92  8e4608           MOV ES,word ptr [BP + 0x8]
1010:ba95  26c45c04         LES BX,ES:[SI + 0x4]
1010:ba99  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:ba9e  26c45f14         LES BX,ES:[BX + 0x14]
1010:baa2  26c78780010000   MOV word ptr ES:[BX + 0x180],0x0
1010:baa9  8e4608           MOV ES,word ptr [BP + 0x8]
1010:baac  26c45c04         LES BX,ES:[SI + 0x4]
1010:bab0  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:bab5  26c45f14         LES BX,ES:[BX + 0x14]
1010:bab9  26c78784010000   MOV word ptr ES:[BX + 0x184],0x0
1010:bac0  bb6400           MOV BX,0x64
LAB_1010_bac3:
1010:bac3  8bc3             MOV AX,BX
1010:bac5  5e               POP SI
1010:bac6  5f               POP DI
1010:bac7  c9               LEAVE
1010:bac8  ca0600           RETF 0x6

; ==== vepfn_HOTSPOT ====
1010:bacc  c8040000         ENTER 0x4,0x0
1010:bad0  57               PUSH DI
1010:bad1  56               PUSH SI
1010:bad2  8b7606           MOV SI,word ptr [BP + 0x6]
1010:bad5  33db             XOR BX,BX
1010:bad7  8e4608           MOV ES,word ptr [BP + 0x8]
1010:bada  26c47c04         LES DI,ES:[SI + 0x4]
1010:bade  26c4bd4c01       LES DI,ES:[DI + 0x14c]
1010:bae3  26c47d14         LES DI,ES:[DI + 0x14]
1010:bae7  8b460a           MOV AX,word ptr [BP + 0xa]
1010:baea  2685858001       TEST word ptr ES:[DI + 0x180],AX
1010:baef  743a             JZ 0x1010:bb2b
1010:baf1  8bdf             MOV BX,DI
1010:baf3  26c7877e010000   MOV word ptr ES:[BX + 0x17e],0x0
1010:bafa  8e4608           MOV ES,word ptr [BP + 0x8]
1010:bafd  26c45c04         LES BX,ES:[SI + 0x4]
1010:bb01  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:bb06  26c45f14         LES BX,ES:[BX + 0x14]
1010:bb0a  26c78780010000   MOV word ptr ES:[BX + 0x180],0x0
1010:bb11  8e4608           MOV ES,word ptr [BP + 0x8]
1010:bb14  26c45c04         LES BX,ES:[SI + 0x4]
1010:bb18  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:bb1d  26c45f14         LES BX,ES:[BX + 0x14]
1010:bb21  26c78784010000   MOV word ptr ES:[BX + 0x184],0x0
1010:bb28  bb6400           MOV BX,0x64
LAB_1010_bb2b:
1010:bb2b  8bc3             MOV AX,BX
1010:bb2d  5e               POP SI
1010:bb2e  5f               POP DI
1010:bb2f  c9               LEAVE
1010:bb30  ca0600           RETF 0x6

; ==== vepfn_INIT_IZZY_GAME ====
1010:bb34  55               PUSH BP
1010:bb35  8bec             MOV BP,SP
1010:bb37  57               PUSH DI
1010:bb38  56               PUSH SI
1010:bb39  8b7e06           MOV DI,word ptr [BP + 0x6]
1010:bb3c  6a00             PUSH 0x0
1010:bb3e  8e4608           MOV ES,word ptr [BP + 0x8]
1010:bb41  26c45d04         LES BX,ES:[DI + 0x4]
1010:bb45  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:bb4a  6626ff7714       PUSH dword ptr ES:[BX + 0x14]
1010:bb4f  26c45f14         LES BX,ES:[BX + 0x14]
1010:bb53  26c41f           LES BX,ES:[BX]
1010:bb56  26ff5f28         CALLF [BX + 0x28]
1010:bb5a  6a00             PUSH 0x0
1010:bb5c  8e4608           MOV ES,word ptr [BP + 0x8]
1010:bb5f  26c45d04         LES BX,ES:[DI + 0x4]
1010:bb63  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:bb68  6626ff7714       PUSH dword ptr ES:[BX + 0x14]
1010:bb6d  26c45f14         LES BX,ES:[BX + 0x14]
1010:bb71  26c41f           LES BX,ES:[BX]
1010:bb74  26ff5f44         CALLF [BX + 0x44]
1010:bb78  6a00             PUSH 0x0
1010:bb7a  8e4608           MOV ES,word ptr [BP + 0x8]
1010:bb7d  26c45d04         LES BX,ES:[DI + 0x4]
1010:bb81  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:bb86  6626ff7714       PUSH dword ptr ES:[BX + 0x14]
1010:bb8b  26c45f14         LES BX,ES:[BX + 0x14]
1010:bb8f  26c41f           LES BX,ES:[BX]
1010:bb92  26ff5f48         CALLF [BX + 0x48]
1010:bb96  8e4608           MOV ES,word ptr [BP + 0x8]
1010:bb99  26c45d04         LES BX,ES:[DI + 0x4]
1010:bb9d  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:bba2  26c45f14         LES BX,ES:[BX + 0x14]
1010:bba6  26c7877e010000   MOV word ptr ES:[BX + 0x17e],0x0
1010:bbad  8e4608           MOV ES,word ptr [BP + 0x8]
1010:bbb0  26c45d04         LES BX,ES:[DI + 0x4]
1010:bbb4  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:bbb9  26c45f14         LES BX,ES:[BX + 0x14]
1010:bbbd  26c78780010000   MOV word ptr ES:[BX + 0x180],0x0
1010:bbc4  8e4608           MOV ES,word ptr [BP + 0x8]
1010:bbc7  26c45d04         LES BX,ES:[DI + 0x4]
1010:bbcb  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:bbd0  26c45f14         LES BX,ES:[BX + 0x14]
1010:bbd4  26c78784010000   MOV word ptr ES:[BX + 0x184],0x0
1010:bbdb  8e4608           MOV ES,word ptr [BP + 0x8]
1010:bbde  26c45d04         LES BX,ES:[DI + 0x4]
1010:bbe2  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:bbe7  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:bbec  9a3c591810       CALLF 0x1018:593c
1010:bbf1  680810           PUSH 0x1008
1010:bbf4  68f8c6           PUSH -0x3908
1010:bbf7  1e               PUSH DS
1010:bbf8  68bc09           PUSH 0x9bc
1010:bbfb  8e4608           MOV ES,word ptr [BP + 0x8]
1010:bbfe  26c45d04         LES BX,ES:[DI + 0x4]
1010:bc02  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:bc07  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:bc0c  9ae63b1810       CALLF 0x1018:3be6
1010:bc11  680810           PUSH 0x1008
1010:bc14  68fec6           PUSH -0x3902
1010:bc17  1e               PUSH DS
1010:bc18  68be09           PUSH 0x9be
1010:bc1b  8e4608           MOV ES,word ptr [BP + 0x8]
1010:bc1e  26c45d04         LES BX,ES:[DI + 0x4]
1010:bc22  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:bc27  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:bc2c  9ae63b1810       CALLF 0x1018:3be6
1010:bc31  680810           PUSH 0x1008
1010:bc34  6806c7           PUSH -0x38fa
1010:bc37  1e               PUSH DS
1010:bc38  68c009           PUSH 0x9c0
1010:bc3b  8e4608           MOV ES,word ptr [BP + 0x8]
1010:bc3e  26c45d04         LES BX,ES:[DI + 0x4]
1010:bc42  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:bc47  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:bc4c  9ae63b1810       CALLF 0x1018:3be6
1010:bc51  680810           PUSH 0x1008
1010:bc54  680ec7           PUSH -0x38f2
1010:bc57  1e               PUSH DS
1010:bc58  68c209           PUSH 0x9c2
1010:bc5b  8e4608           MOV ES,word ptr [BP + 0x8]
1010:bc5e  26c45d04         LES BX,ES:[DI + 0x4]
1010:bc62  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:bc67  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:bc6c  9ae63b1810       CALLF 0x1018:3be6
1010:bc71  680810           PUSH 0x1008
1010:bc74  6814c7           PUSH -0x38ec
1010:bc77  1e               PUSH DS
1010:bc78  68c409           PUSH 0x9c4
1010:bc7b  8e4608           MOV ES,word ptr [BP + 0x8]
1010:bc7e  26c45d04         LES BX,ES:[DI + 0x4]
1010:bc82  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:bc87  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:bc8c  9ae63b1810       CALLF 0x1018:3be6
1010:bc91  680810           PUSH 0x1008
1010:bc94  6820c7           PUSH -0x38e0
1010:bc97  1e               PUSH DS
1010:bc98  68c609           PUSH 0x9c6
1010:bc9b  8e4608           MOV ES,word ptr [BP + 0x8]
1010:bc9e  26c45d04         LES BX,ES:[DI + 0x4]
1010:bca2  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:bca7  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:bcac  9ae63b1810       CALLF 0x1018:3be6
1010:bcb1  680810           PUSH 0x1008
1010:bcb4  682ec7           PUSH -0x38d2
1010:bcb7  1e               PUSH DS
1010:bcb8  68c809           PUSH 0x9c8
1010:bcbb  8e4608           MOV ES,word ptr [BP + 0x8]
1010:bcbe  26c45d04         LES BX,ES:[DI + 0x4]
1010:bcc2  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:bcc7  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:bccc  9ae63b1810       CALLF 0x1018:3be6
1010:bcd1  680810           PUSH 0x1008
1010:bcd4  683ac7           PUSH -0x38c6
1010:bcd7  1e               PUSH DS
1010:bcd8  68ca09           PUSH 0x9ca
1010:bcdb  8e4608           MOV ES,word ptr [BP + 0x8]
1010:bcde  26c45d04         LES BX,ES:[DI + 0x4]
1010:bce2  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:bce7  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:bcec  9ae63b1810       CALLF 0x1018:3be6
1010:bcf1  681010           PUSH 0x1010
1010:bcf4  6882d1           PUSH -0x2e7e
1010:bcf7  1e               PUSH DS
1010:bcf8  68d609           PUSH 0x9d6
1010:bcfb  8e4608           MOV ES,word ptr [BP + 0x8]
1010:bcfe  26c45d04         LES BX,ES:[DI + 0x4]
1010:bd02  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:bd07  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:bd0c  9ae63b1810       CALLF 0x1018:3be6
1010:bd11  681010           PUSH 0x1010
1010:bd14  688cd1           PUSH -0x2e74
1010:bd17  1e               PUSH DS
1010:bd18  68d809           PUSH 0x9d8
1010:bd1b  8e4608           MOV ES,word ptr [BP + 0x8]
1010:bd1e  26c45d04         LES BX,ES:[DI + 0x4]
1010:bd22  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:bd27  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:bd2c  9ae63b1810       CALLF 0x1018:3be6
1010:bd31  681010           PUSH 0x1010
1010:bd34  6898d1           PUSH -0x2e68
1010:bd37  1e               PUSH DS
1010:bd38  68da09           PUSH 0x9da
1010:bd3b  8e4608           MOV ES,word ptr [BP + 0x8]
1010:bd3e  26c45d04         LES BX,ES:[DI + 0x4]
1010:bd42  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:bd47  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:bd4c  9ae63b1810       CALLF 0x1018:3be6
1010:bd51  681010           PUSH 0x1010
1010:bd54  68a4d1           PUSH -0x2e5c
1010:bd57  1e               PUSH DS
1010:bd58  68dc09           PUSH 0x9dc
1010:bd5b  8e4608           MOV ES,word ptr [BP + 0x8]
1010:bd5e  26c45d04         LES BX,ES:[DI + 0x4]
1010:bd62  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:bd67  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:bd6c  9ae63b1810       CALLF 0x1018:3be6
1010:bd71  681010           PUSH 0x1010
1010:bd74  68b4d1           PUSH -0x2e4c
1010:bd77  1e               PUSH DS
1010:bd78  68de09           PUSH 0x9de
1010:bd7b  8e4608           MOV ES,word ptr [BP + 0x8]
1010:bd7e  26c45d04         LES BX,ES:[DI + 0x4]
1010:bd82  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:bd87  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:bd8c  9ae63b1810       CALLF 0x1018:3be6
1010:bd91  681010           PUSH 0x1010
1010:bd94  68c4d1           PUSH -0x2e3c
1010:bd97  1e               PUSH DS
1010:bd98  68e009           PUSH 0x9e0
1010:bd9b  8e4608           MOV ES,word ptr [BP + 0x8]
1010:bd9e  26c45d04         LES BX,ES:[DI + 0x4]
1010:bda2  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:bda7  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:bdac  9ae63b1810       CALLF 0x1018:3be6
1010:bdb1  33f6             XOR SI,SI
LAB_1010_bdb3:
1010:bdb3  ff36d609         PUSH word ptr [0x9d6]
1010:bdb7  666a00           PUSH 0x0
1010:bdba  56               PUSH SI
1010:bdbb  8e4608           MOV ES,word ptr [BP + 0x8]
1010:bdbe  26c45d04         LES BX,ES:[DI + 0x4]
1010:bdc2  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:bdc7  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:bdcc  9a445b1810       CALLF 0x1018:5b44
1010:bdd1  ff36d809         PUSH word ptr [0x9d8]
1010:bdd5  666a00           PUSH 0x0
1010:bdd8  56               PUSH SI
1010:bdd9  8e4608           MOV ES,word ptr [BP + 0x8]
1010:bddc  26c45d04         LES BX,ES:[DI + 0x4]
1010:bde0  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:bde5  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:bdea  9a445b1810       CALLF 0x1018:5b44
1010:bdef  ff36da09         PUSH word ptr [0x9da]
1010:bdf3  666a00           PUSH 0x0
1010:bdf6  56               PUSH SI
1010:bdf7  8e4608           MOV ES,word ptr [BP + 0x8]
1010:bdfa  26c45d04         LES BX,ES:[DI + 0x4]
1010:bdfe  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:be03  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:be08  9a445b1810       CALLF 0x1018:5b44
1010:be0d  46               INC SI
1010:be0e  83fe23           CMP SI,0x23
1010:be11  7ea0             JLE 0x1010:bdb3
1010:be13  33f6             XOR SI,SI
LAB_1010_be15:
1010:be15  ff36bc09         PUSH word ptr [0x9bc]
1010:be19  666a00           PUSH 0x0
1010:be1c  56               PUSH SI
1010:be1d  8e4608           MOV ES,word ptr [BP + 0x8]
1010:be20  26c45d04         LES BX,ES:[DI + 0x4]
1010:be24  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:be29  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:be2e  9a445b1810       CALLF 0x1018:5b44
1010:be33  ff36be09         PUSH word ptr [0x9be]
1010:be37  666a00           PUSH 0x0
1010:be3a  56               PUSH SI
1010:be3b  8e4608           MOV ES,word ptr [BP + 0x8]
1010:be3e  26c45d04         LES BX,ES:[DI + 0x4]
1010:be42  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:be47  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:be4c  9a445b1810       CALLF 0x1018:5b44
1010:be51  ff36c009         PUSH word ptr [0x9c0]
1010:be55  666a00           PUSH 0x0
1010:be58  56               PUSH SI
1010:be59  8e4608           MOV ES,word ptr [BP + 0x8]
1010:be5c  26c45d04         LES BX,ES:[DI + 0x4]
1010:be60  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:be65  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:be6a  9a445b1810       CALLF 0x1018:5b44
1010:be6f  ff36c209         PUSH word ptr [0x9c2]
1010:be73  666a00           PUSH 0x0
1010:be76  56               PUSH SI
1010:be77  8e4608           MOV ES,word ptr [BP + 0x8]
1010:be7a  26c45d04         LES BX,ES:[DI + 0x4]
1010:be7e  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:be83  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:be88  9a445b1810       CALLF 0x1018:5b44
1010:be8d  ff36c409         PUSH word ptr [0x9c4]
1010:be91  666a00           PUSH 0x0
1010:be94  56               PUSH SI
1010:be95  8e4608           MOV ES,word ptr [BP + 0x8]
1010:be98  26c45d04         LES BX,ES:[DI + 0x4]
1010:be9c  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:bea1  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:bea6  9a445b1810       CALLF 0x1018:5b44
1010:beab  ff36c609         PUSH word ptr [0x9c6]
1010:beaf  666a00           PUSH 0x0
1010:beb2  56               PUSH SI
1010:beb3  8e4608           MOV ES,word ptr [BP + 0x8]
1010:beb6  26c45d04         LES BX,ES:[DI + 0x4]
1010:beba  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:bebf  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:bec4  9a445b1810       CALLF 0x1018:5b44
1010:bec9  ff36c809         PUSH word ptr [0x9c8]
1010:becd  666a00           PUSH 0x0
1010:bed0  56               PUSH SI
1010:bed1  8e4608           MOV ES,word ptr [BP + 0x8]
1010:bed4  26c45d04         LES BX,ES:[DI + 0x4]
1010:bed8  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:bedd  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:bee2  9a445b1810       CALLF 0x1018:5b44
1010:bee7  ff36ca09         PUSH word ptr [0x9ca]
1010:beeb  666a00           PUSH 0x0
1010:beee  56               PUSH SI
1010:beef  8e4608           MOV ES,word ptr [BP + 0x8]
1010:bef2  26c45d04         LES BX,ES:[DI + 0x4]
1010:bef6  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:befb  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:bf00  9a445b1810       CALLF 0x1018:5b44
1010:bf05  46               INC SI
1010:bf06  83fe04           CMP SI,0x4
1010:bf09  0f8e08ff         JLE 0x1010:be15
1010:bf0d  c706e2093200     MOV word ptr [0x9e2],0x32
1010:bf13  b86400           MOV AX,0x64
1010:bf16  5e               POP SI
1010:bf17  5f               POP DI
1010:bf18  c9               LEAVE
1010:bf19  ca0600           RETF 0x6

; ==== vepfn_PLAYER_NAME_OK ====
1010:bf1c  55               PUSH BP
1010:bf1d  8bec             MOV BP,SP
1010:bf1f  56               PUSH SI
1010:bf20  8b5e0a           MOV BX,word ptr [BP + 0xa]
1010:bf23  83fb01           CMP BX,0x1
1010:bf26  7c18             JL 0x1010:bf40
1010:bf28  83fb04           CMP BX,0x4
1010:bf2b  7f13             JG 0x1010:bf40
1010:bf2d  8bf3             MOV SI,BX
1010:bf2f  03f3             ADD SI,BX
1010:bf31  83bc962000       CMP word ptr [SI + 0x2096],0x0
1010:bf36  7e08             JLE 0x1010:bf40
1010:bf38  b86400           MOV AX,0x64
1010:bf3b  5e               POP SI
1010:bf3c  c9               LEAVE
1010:bf3d  ca0600           RETF 0x6
LAB_1010_bf40:
1010:bf40  33c0             XOR AX,AX
1010:bf42  5e               POP SI
1010:bf43  c9               LEAVE
1010:bf44  ca0600           RETF 0x6

; ==== vepfn_HIDE_EASTER_EGGS ====
1010:bf48  c8d40100         ENTER 0x1d4,0x0
1010:bf4c  57               PUSH DI
1010:bf4d  56               PUSH SI
1010:bf4e  8b560a           MOV DX,word ptr [BP + 0xa]
1010:bf51  83fa01           CMP DX,0x1
1010:bf54  0f8c4804         JL 0x1010:c3a0
1010:bf58  83fa04           CMP DX,0x4
1010:bf5b  0f8f4104         JG 0x1010:c3a0
1010:bf5f  c746fe0100       MOV word ptr [BP + -0x2],0x1
1010:bf64  8bda             MOV BX,DX
1010:bf66  03da             ADD BX,DX
1010:bf68  8b87ec09         MOV AX,word ptr [BX + 0x9ec]
1010:bf6c  8946f8           MOV word ptr [BP + -0x8],AX
1010:bf6f  8b87f609         MOV AX,word ptr [BX + 0x9f6]
1010:bf73  8946f4           MOV word ptr [BP + -0xc],AX
1010:bf76  8bf3             MOV SI,BX
1010:bf78  8b9c000a         MOV BX,word ptr [SI + 0xa00]
1010:bf7c  8b8c0a0a         MOV CX,word ptr [SI + 0xa0a]
1010:bf80  894eee           MOV word ptr [BP + -0x12],CX
1010:bf83  8b8c1e0a         MOV CX,word ptr [SI + 0xa1e]
1010:bf87  894ef2           MOV word ptr [BP + -0xe],CX
1010:bf8a  83fa01           CMP DX,0x1
1010:bf8d  0f8eff03         JLE 0x1010:c390
1010:bf91  8bf2             MOV SI,DX
1010:bf93  03f2             ADD SI,DX
1010:bf95  8b84140a         MOV AX,word ptr [SI + 0xa14]
1010:bf99  8946f6           MOV word ptr [BP + -0xa],AX
LAB_1010_bf9c:
1010:bf9c  895ef0           MOV word ptr [BP + -0x10],BX
1010:bf9f  6633c0           XOR EAX,EAX
1010:bfa2  8946fa           MOV word ptr [BP + -0x6],AX
1010:bfa5  8946fe           MOV word ptr [BP + -0x2],AX
1010:bfa8  66b932000000     MOV ECX,0x32
1010:bfae  8dbef4fe         LEA DI,[BP + 0xfef4]
1010:bfb2  16               PUSH SS
1010:bfb3  07               POP ES
1010:bfb4  f366ab           STOSD.REP ES:DI
1010:bfb7  8b5efe           MOV BX,word ptr [BP + -0x2]
1010:bfba  8b56fa           MOV DX,word ptr [BP + -0x6]
LAB_1010_bfbd:
1010:bfbd  8bf3             MOV SI,BX
1010:bfbf  89922cfe         MOV word ptr [BP + SI + 0xfe2c],DX
1010:bfc3  42               INC DX
1010:bfc4  83c302           ADD BX,0x2
1010:bfc7  81fbc800         CMP BX,0xc8
1010:bfcb  7cf0             JL 0x1010:bfbd
1010:bfcd  8db62cfe         LEA SI,[BP + 0xfe2c]
LAB_1010_bfd1:
1010:bfd1  8b3c             MOV DI,word ptr [SI]
1010:bfd3  9af00a0010       CALLF 0x1000:0af0
1010:bfd8  80e47f           AND AH,0x7f
1010:bfdb  b96400           MOV CX,0x64
1010:bfde  f7e9             IMUL CX
1010:bfe0  8ac4             MOV AL,AH
1010:bfe2  8ae2             MOV AH,DL
1010:bfe4  8ad6             MOV DL,DH
1010:bfe6  02f6             ADD DH,DH
1010:bfe8  1af6             SBB DH,DH
1010:bfea  d1fa             SAR DX,0x1
1010:bfec  d1d8             RCR AX,0x1
1010:bfee  d1fa             SAR DX,0x1
1010:bff0  d1d8             RCR AX,0x1
1010:bff2  d1fa             SAR DX,0x1
1010:bff4  d1d8             RCR AX,0x1
1010:bff6  d1fa             SAR DX,0x1
1010:bff8  d1d8             RCR AX,0x1
1010:bffa  d1fa             SAR DX,0x1
1010:bffc  d1d8             RCR AX,0x1
1010:bffe  d1fa             SAR DX,0x1
1010:c000  d1d8             RCR AX,0x1
1010:c002  d1fa             SAR DX,0x1
1010:c004  d1d8             RCR AX,0x1
1010:c006  8bd8             MOV BX,AX
1010:c008  03d8             ADD BX,AX
1010:c00a  8d862cfe         LEA AX,[BP + 0xfe2c]
1010:c00e  03d8             ADD BX,AX
1010:c010  8b07             MOV AX,word ptr [BX]
1010:c012  8904             MOV word ptr [SI],AX
1010:c014  893f             MOV word ptr [BX],DI
1010:c016  83c602           ADD SI,0x2
1010:c019  8d86f4fe         LEA AX,[BP + 0xfef4]
1010:c01d  3bf0             CMP SI,AX
1010:c01f  72b0             JC 0x1010:bfd1
1010:c021  33d2             XOR DX,DX
1010:c023  8d9e2cfe         LEA BX,[BP + 0xfe2c]
1010:c027  b90100           MOV CX,0x1
LAB_1010_c02a:
1010:c02a  8d86f4fe         LEA AX,[BP + 0xfef4]
1010:c02e  3bd8             CMP BX,AX
1010:c030  730f             JNC 0x1010:c041
1010:c032  83c302           ADD BX,0x2
1010:c035  8b77fe           MOV SI,word ptr [BX + -0x2]
1010:c038  03f6             ADD SI,SI
1010:c03a  c782f4fe0600     MOV word ptr [BP + SI + 0xfef4],0x6
1010:c040  42               INC DX
LAB_1010_c041:
1010:c041  49               DEC CX
1010:c042  75e6             JNZ 0x1010:c02a
1010:c044  c746fa0000       MOV word ptr [BP + -0x6],0x0
1010:c049  8b4ef8           MOV CX,word ptr [BP + -0x8]
1010:c04c  0bc9             OR CX,CX
1010:c04e  7e25             JLE 0x1010:c075
1010:c050  8bf2             MOV SI,DX
1010:c052  03f2             ADD SI,DX
1010:c054  8d9a2cfe         LEA BX,[BP + SI + 0xfe2c]
1010:c058  894efc           MOV word ptr [BP + -0x4],CX
LAB_1010_c05b:
1010:c05b  8d86f4fe         LEA AX,[BP + 0xfef4]
1010:c05f  3bd8             CMP BX,AX
1010:c061  730f             JNC 0x1010:c072
1010:c063  83c302           ADD BX,0x2
1010:c066  8b77fe           MOV SI,word ptr [BX + -0x2]
1010:c069  03f6             ADD SI,SI
1010:c06b  c782f4fe0200     MOV word ptr [BP + SI + 0xfef4],0x2
1010:c071  42               INC DX
LAB_1010_c072:
1010:c072  49               DEC CX
1010:c073  75e6             JNZ 0x1010:c05b
LAB_1010_c075:
1010:c075  c746fa0000       MOV word ptr [BP + -0x6],0x0
1010:c07a  837ef400         CMP word ptr [BP + -0xc],0x0
1010:c07e  7e2a             JLE 0x1010:c0aa
1010:c080  8bf2             MOV SI,DX
1010:c082  03f2             ADD SI,DX
1010:c084  8d9a2cfe         LEA BX,[BP + SI + 0xfe2c]
1010:c088  8b46f4           MOV AX,word ptr [BP + -0xc]
1010:c08b  8946fc           MOV word ptr [BP + -0x4],AX
1010:c08e  8bc8             MOV CX,AX
LAB_1010_c090:
1010:c090  8d86f4fe         LEA AX,[BP + 0xfef4]
1010:c094  3bd8             CMP BX,AX
1010:c096  730f             JNC 0x1010:c0a7
1010:c098  83c302           ADD BX,0x2
1010:c09b  8b77fe           MOV SI,word ptr [BX + -0x2]
1010:c09e  03f6             ADD SI,SI
1010:c0a0  c782f4fe0300     MOV word ptr [BP + SI + 0xfef4],0x3
1010:c0a6  42               INC DX
LAB_1010_c0a7:
1010:c0a7  49               DEC CX
1010:c0a8  75e6             JNZ 0x1010:c090
LAB_1010_c0aa:
1010:c0aa  c746fa0000       MOV word ptr [BP + -0x6],0x0
1010:c0af  837ef600         CMP word ptr [BP + -0xa],0x0
1010:c0b3  7e2a             JLE 0x1010:c0df
1010:c0b5  8bf2             MOV SI,DX
1010:c0b7  03f2             ADD SI,DX
1010:c0b9  8d9a2cfe         LEA BX,[BP + SI + 0xfe2c]
1010:c0bd  8b46f6           MOV AX,word ptr [BP + -0xa]
1010:c0c0  8946fc           MOV word ptr [BP + -0x4],AX
1010:c0c3  8bc8             MOV CX,AX
LAB_1010_c0c5:
1010:c0c5  8d86f4fe         LEA AX,[BP + 0xfef4]
1010:c0c9  3bd8             CMP BX,AX
1010:c0cb  730f             JNC 0x1010:c0dc
1010:c0cd  83c302           ADD BX,0x2
1010:c0d0  8b77fe           MOV SI,word ptr [BX + -0x2]
1010:c0d3  03f6             ADD SI,SI
1010:c0d5  c782f4fe0100     MOV word ptr [BP + SI + 0xfef4],0x1
1010:c0db  42               INC DX
LAB_1010_c0dc:
1010:c0dc  49               DEC CX
1010:c0dd  75e6             JNZ 0x1010:c0c5
LAB_1010_c0df:
1010:c0df  c746fa0000       MOV word ptr [BP + -0x6],0x0
1010:c0e4  837ef200         CMP word ptr [BP + -0xe],0x0
1010:c0e8  7e2a             JLE 0x1010:c114
1010:c0ea  8bf2             MOV SI,DX
1010:c0ec  03f2             ADD SI,DX
1010:c0ee  8d9a2cfe         LEA BX,[BP + SI + 0xfe2c]
1010:c0f2  8b46f2           MOV AX,word ptr [BP + -0xe]
1010:c0f5  8946fc           MOV word ptr [BP + -0x4],AX
1010:c0f8  8bc8             MOV CX,AX
LAB_1010_c0fa:
1010:c0fa  8d86f4fe         LEA AX,[BP + 0xfef4]
1010:c0fe  3bd8             CMP BX,AX
1010:c100  730f             JNC 0x1010:c111
1010:c102  83c302           ADD BX,0x2
1010:c105  8b77fe           MOV SI,word ptr [BX + -0x2]
1010:c108  03f6             ADD SI,SI
1010:c10a  c782f4fe0500     MOV word ptr [BP + SI + 0xfef4],0x5
1010:c110  42               INC DX
LAB_1010_c111:
1010:c111  49               DEC CX
1010:c112  75e6             JNZ 0x1010:c0fa
LAB_1010_c114:
1010:c114  c746fa0000       MOV word ptr [BP + -0x6],0x0
1010:c119  837ef000         CMP word ptr [BP + -0x10],0x0
1010:c11d  7e2c             JLE 0x1010:c14b
1010:c11f  8bf2             MOV SI,DX
1010:c121  03f2             ADD SI,DX
1010:c123  8d9a2cfe         LEA BX,[BP + SI + 0xfe2c]
1010:c127  8b46f0           MOV AX,word ptr [BP + -0x10]
1010:c12a  8946fc           MOV word ptr [BP + -0x4],AX
1010:c12d  8956fe           MOV word ptr [BP + -0x2],DX
1010:c130  8bc8             MOV CX,AX
LAB_1010_c132:
1010:c132  8d86f4fe         LEA AX,[BP + 0xfef4]
1010:c136  3bd8             CMP BX,AX
1010:c138  730e             JNC 0x1010:c148
1010:c13a  83c302           ADD BX,0x2
1010:c13d  8b77fe           MOV SI,word ptr [BX + -0x2]
1010:c140  03f6             ADD SI,SI
1010:c142  c782f4fe0400     MOV word ptr [BP + SI + 0xfef4],0x4
LAB_1010_c148:
1010:c148  49               DEC CX
1010:c149  75e7             JNZ 0x1010:c132
LAB_1010_c14b:
1010:c14b  33f6             XOR SI,SI
1010:c14d  8976fe           MOV word ptr [BP + -0x2],SI
1010:c150  6633c0           XOR EAX,EAX
1010:c153  66b90c000000     MOV ECX,0xc
1010:c159  8d7ebc           LEA DI,[BP + -0x44]
1010:c15c  16               PUSH SS
1010:c15d  07               POP ES
1010:c15e  f366ab           STOSD.REP ES:DI
1010:c161  ab               STOSW ES:DI
1010:c162  8b5efe           MOV BX,word ptr [BP + -0x2]
1010:c165  8976fa           MOV word ptr [BP + -0x6],SI
1010:c168  8bd6             MOV DX,SI
LAB_1010_c16a:
1010:c16a  8bf3             MOV SI,BX
1010:c16c  89922cfe         MOV word ptr [BP + SI + 0xfe2c],DX
1010:c170  42               INC DX
1010:c171  83c302           ADD BX,0x2
1010:c174  83fb32           CMP BX,0x32
1010:c177  7cf1             JL 0x1010:c16a
1010:c179  8db62cfe         LEA SI,[BP + 0xfe2c]
LAB_1010_c17d:
1010:c17d  8b3c             MOV DI,word ptr [SI]
1010:c17f  9af00a0010       CALLF 0x1000:0af0
1010:c184  80e47f           AND AH,0x7f
1010:c187  b91900           MOV CX,0x19
1010:c18a  f7e9             IMUL CX
1010:c18c  8ac4             MOV AL,AH
1010:c18e  8ae2             MOV AH,DL
1010:c190  8ad6             MOV DL,DH
1010:c192  02f6             ADD DH,DH
1010:c194  1af6             SBB DH,DH
1010:c196  d1fa             SAR DX,0x1
1010:c198  d1d8             RCR AX,0x1
1010:c19a  d1fa             SAR DX,0x1
1010:c19c  d1d8             RCR AX,0x1
1010:c19e  d1fa             SAR DX,0x1
1010:c1a0  d1d8             RCR AX,0x1
1010:c1a2  d1fa             SAR DX,0x1
1010:c1a4  d1d8             RCR AX,0x1
1010:c1a6  d1fa             SAR DX,0x1
1010:c1a8  d1d8             RCR AX,0x1
1010:c1aa  d1fa             SAR DX,0x1
1010:c1ac  d1d8             RCR AX,0x1
1010:c1ae  d1fa             SAR DX,0x1
1010:c1b0  d1d8             RCR AX,0x1
1010:c1b2  8bd8             MOV BX,AX
1010:c1b4  03d8             ADD BX,AX
1010:c1b6  8d862cfe         LEA AX,[BP + 0xfe2c]
1010:c1ba  03d8             ADD BX,AX
1010:c1bc  8b07             MOV AX,word ptr [BX]
1010:c1be  8904             MOV word ptr [SI],AX
1010:c1c0  893f             MOV word ptr [BX],DI
1010:c1c2  83c602           ADD SI,0x2
1010:c1c5  8d865efe         LEA AX,[BP + 0xfe5e]
1010:c1c9  3bf0             CMP SI,AX
1010:c1cb  72b0             JC 0x1010:c17d
1010:c1cd  33c9             XOR CX,CX
1010:c1cf  894efa           MOV word ptr [BP + -0x6],CX
1010:c1d2  8b56ee           MOV DX,word ptr [BP + -0x12]
1010:c1d5  0bd2             OR DX,DX
1010:c1d7  7e22             JLE 0x1010:c1fb
1010:c1d9  8d9e2cfe         LEA BX,[BP + 0xfe2c]
1010:c1dd  8956fc           MOV word ptr [BP + -0x4],DX
1010:c1e0  894efe           MOV word ptr [BP + -0x2],CX
LAB_1010_c1e3:
1010:c1e3  8d865efe         LEA AX,[BP + 0xfe5e]
1010:c1e7  3bd8             CMP BX,AX
1010:c1e9  730d             JNC 0x1010:c1f8
1010:c1eb  83c302           ADD BX,0x2
1010:c1ee  8b77fe           MOV SI,word ptr [BX + -0x2]
1010:c1f1  03f6             ADD SI,SI
1010:c1f3  c742bc0100       MOV word ptr [BP + SI + -0x44],0x1
LAB_1010_c1f8:
1010:c1f8  4a               DEC DX
1010:c1f9  75e8             JNZ 0x1010:c1e3
LAB_1010_c1fb:
1010:c1fb  8b7e06           MOV DI,word ptr [BP + 0x6]
1010:c1fe  681010           PUSH 0x1010
1010:c201  68d0d1           PUSH -0x2e30
1010:c204  1e               PUSH DS
1010:c205  68cc09           PUSH 0x9cc
1010:c208  8e4608           MOV ES,word ptr [BP + 0x8]
1010:c20b  26c45d04         LES BX,ES:[DI + 0x4]
1010:c20f  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:c214  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:c219  9ae63b1810       CALLF 0x1018:3be6
1010:c21e  681010           PUSH 0x1010
1010:c221  68d8d1           PUSH -0x2e28
1010:c224  1e               PUSH DS
1010:c225  68ce09           PUSH 0x9ce
1010:c228  8e4608           MOV ES,word ptr [BP + 0x8]
1010:c22b  26c45d04         LES BX,ES:[DI + 0x4]
1010:c22f  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:c234  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:c239  9ae63b1810       CALLF 0x1018:3be6
1010:c23e  681010           PUSH 0x1010
1010:c241  68e0d1           PUSH -0x2e20
1010:c244  1e               PUSH DS
1010:c245  68d009           PUSH 0x9d0
1010:c248  8e4608           MOV ES,word ptr [BP + 0x8]
1010:c24b  26c45d04         LES BX,ES:[DI + 0x4]
1010:c24f  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:c254  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:c259  9ae63b1810       CALLF 0x1018:3be6
1010:c25e  681010           PUSH 0x1010
1010:c261  68e8d1           PUSH -0x2e18
1010:c264  1e               PUSH DS
1010:c265  68d209           PUSH 0x9d2
1010:c268  8e4608           MOV ES,word ptr [BP + 0x8]
1010:c26b  26c45d04         LES BX,ES:[DI + 0x4]
1010:c26f  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:c274  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:c279  9ae63b1810       CALLF 0x1018:3be6
1010:c27e  681010           PUSH 0x1010
1010:c281  68f0d1           PUSH -0x2e10
1010:c284  1e               PUSH DS
1010:c285  68d409           PUSH 0x9d4
1010:c288  8e4608           MOV ES,word ptr [BP + 0x8]
1010:c28b  26c45d04         LES BX,ES:[DI + 0x4]
1010:c28f  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:c294  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:c299  9ae63b1810       CALLF 0x1018:3be6
1010:c29e  33f6             XOR SI,SI
1010:c2a0  8976fc           MOV word ptr [BP + -0x4],SI
1010:c2a3  c746fe0100       MOV word ptr [BP + -0x2],0x1
1010:c2a8  8b7efe           MOV DI,word ptr [BP + -0x2]
LAB_1010_c2ab:
1010:c2ab  ff36cc09         PUSH word ptr [0x9cc]
1010:c2af  8bde             MOV BX,SI
1010:c2b1  46               INC SI
1010:c2b2  03db             ADD BX,BX
1010:c2b4  8d86f4fe         LEA AX,[BP + 0xfef4]
1010:c2b8  03d8             ADD BX,AX
1010:c2ba  ff37             PUSH word ptr [BX]
1010:c2bc  6a00             PUSH 0x0
1010:c2be  57               PUSH DI
1010:c2bf  c45e06           LES BX,[BP + 0x6]
1010:c2c2  26c45f04         LES BX,ES:[BX + 0x4]
1010:c2c6  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:c2cb  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:c2d0  9a445b1810       CALLF 0x1018:5b44
1010:c2d5  ff36ce09         PUSH word ptr [0x9ce]
1010:c2d9  8bde             MOV BX,SI
1010:c2db  46               INC SI
1010:c2dc  03db             ADD BX,BX
1010:c2de  8d86f4fe         LEA AX,[BP + 0xfef4]
1010:c2e2  03d8             ADD BX,AX
1010:c2e4  ff37             PUSH word ptr [BX]
1010:c2e6  6a00             PUSH 0x0
1010:c2e8  57               PUSH DI
1010:c2e9  c45e06           LES BX,[BP + 0x6]
1010:c2ec  26c45f04         LES BX,ES:[BX + 0x4]
1010:c2f0  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:c2f5  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:c2fa  9a445b1810       CALLF 0x1018:5b44
1010:c2ff  ff36d009         PUSH word ptr [0x9d0]
1010:c303  8bde             MOV BX,SI
1010:c305  46               INC SI
1010:c306  03db             ADD BX,BX
1010:c308  8d86f4fe         LEA AX,[BP + 0xfef4]
1010:c30c  03d8             ADD BX,AX
1010:c30e  ff37             PUSH word ptr [BX]
1010:c310  6a00             PUSH 0x0
1010:c312  57               PUSH DI
1010:c313  c45e06           LES BX,[BP + 0x6]
1010:c316  26c45f04         LES BX,ES:[BX + 0x4]
1010:c31a  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:c31f  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:c324  9a445b1810       CALLF 0x1018:5b44
1010:c329  ff36d209         PUSH word ptr [0x9d2]
1010:c32d  8bde             MOV BX,SI
1010:c32f  46               INC SI
1010:c330  03db             ADD BX,BX
1010:c332  8d86f4fe         LEA AX,[BP + 0xfef4]
1010:c336  03d8             ADD BX,AX
1010:c338  ff37             PUSH word ptr [BX]
1010:c33a  6a00             PUSH 0x0
1010:c33c  57               PUSH DI
1010:c33d  c45e06           LES BX,[BP + 0x6]
1010:c340  26c45f04         LES BX,ES:[BX + 0x4]
1010:c344  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:c349  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:c34e  9a445b1810       CALLF 0x1018:5b44
1010:c353  ff36d409         PUSH word ptr [0x9d4]
1010:c357  8b5efc           MOV BX,word ptr [BP + -0x4]
1010:c35a  ff46fc           INC word ptr [BP + -0x4]
1010:c35d  03db             ADD BX,BX
1010:c35f  8d46bc           LEA AX,[BP + -0x44]
1010:c362  03d8             ADD BX,AX
1010:c364  ff37             PUSH word ptr [BX]
1010:c366  6a00             PUSH 0x0
1010:c368  57               PUSH DI
1010:c369  c45e06           LES BX,[BP + 0x6]
1010:c36c  26c45f04         LES BX,ES:[BX + 0x4]
1010:c370  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:c375  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:c37a  9a445b1810       CALLF 0x1018:5b44
1010:c37f  47               INC DI
1010:c380  83ff19           CMP DI,0x19
1010:c383  0f8e24ff         JLE 0x1010:c2ab
1010:c387  b86400           MOV AX,0x64
1010:c38a  5e               POP SI
1010:c38b  5f               POP DI
1010:c38c  c9               LEAVE
1010:c38d  ca0600           RETF 0x6
LAB_1010_c390:
1010:c390  c746f60000       MOV word ptr [BP + -0xa],0x0
1010:c395  8bf2             MOV SI,DX
1010:c397  03f2             ADD SI,DX
1010:c399  039c140a         ADD BX,word ptr [SI + 0xa14]
1010:c39d  e9fcfb           JMP 0x1010:bf9c
LAB_1010_c3a0:
1010:c3a0  33c0             XOR AX,AX
1010:c3a2  5e               POP SI
1010:c3a3  5f               POP DI
1010:c3a4  c9               LEAVE
1010:c3a5  ca0600           RETF 0x6

; ==== vepfn_SET_CONTROL_PANEL ====
1010:c3a8  55               PUSH BP
1010:c3a9  8bec             MOV BP,SP
1010:c3ab  8b460a           MOV AX,word ptr [BP + 0xa]
1010:c3ae  48               DEC AX
1010:c3af  3d0900           CMP AX,0x9
1010:c3b2  771c             JA 0x1010:c3d0
1010:c3b4  03c0             ADD AX,AX
1010:c3b6  93               XCHG AX,BX
switchD:
1010:c3b7  2effa7bcc3       JMP word ptr CS:[BX + 0xc3bc]
default:
1010:c3d0  33c9             XOR CX,CX
1010:c3d2  eb39             JMP 0x1010:c40d
caseD_1:
1010:c3d4  b90200           MOV CX,0x2
1010:c3d7  eb34             JMP 0x1010:c40d
caseD_2:
1010:c3da  b90300           MOV CX,0x3
1010:c3dd  eb2e             JMP 0x1010:c40d
caseD_3:
1010:c3e0  b90400           MOV CX,0x4
1010:c3e3  eb28             JMP 0x1010:c40d
caseD_4:
1010:c3e6  b90700           MOV CX,0x7
1010:c3e9  eb22             JMP 0x1010:c40d
caseD_5:
1010:c3ec  b90800           MOV CX,0x8
1010:c3ef  eb1c             JMP 0x1010:c40d
caseD_6:
1010:c3f2  b90900           MOV CX,0x9
1010:c3f5  eb16             JMP 0x1010:c40d
caseD_7:
1010:c3f8  b90a00           MOV CX,0xa
1010:c3fb  eb10             JMP 0x1010:c40d
caseD_8:
1010:c3fe  b90b00           MOV CX,0xb
1010:c401  eb0a             JMP 0x1010:c40d
caseD_9:
1010:c404  b90c00           MOV CX,0xc
1010:c407  eb04             JMP 0x1010:c40d
caseD_a:
1010:c40a  b90d00           MOV CX,0xd
LAB_1010_c40d:
1010:c40d  51               PUSH CX
1010:c40e  c45e06           LES BX,[BP + 0x6]
1010:c411  26c45f04         LES BX,ES:[BX + 0x4]
1010:c415  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:c41a  6626ff7714       PUSH dword ptr ES:[BX + 0x14]
1010:c41f  26c45f14         LES BX,ES:[BX + 0x14]
1010:c423  26c41f           LES BX,ES:[BX]
1010:c426  26ff5f28         CALLF [BX + 0x28]
1010:c42a  c45e06           LES BX,[BP + 0x6]
1010:c42d  26c45f04         LES BX,ES:[BX + 0x4]
1010:c431  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:c436  26c45f14         LES BX,ES:[BX + 0x14]
1010:c43a  26c7877e010000   MOV word ptr ES:[BX + 0x17e],0x0
1010:c441  c45e06           LES BX,[BP + 0x6]
1010:c444  26c45f04         LES BX,ES:[BX + 0x4]
1010:c448  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:c44d  26c45f14         LES BX,ES:[BX + 0x14]
1010:c451  b86400           MOV AX,0x64
1010:c454  26c78780010000   MOV word ptr ES:[BX + 0x180],0x0
1010:c45b  c9               LEAVE
1010:c45c  ca0600           RETF 0x6

; ==== vepfn_SET_CONTROLS ====
1010:c460  55               PUSH BP
1010:c461  8bec             MOV BP,SP
1010:c463  56               PUSH SI
1010:c464  8b7606           MOV SI,word ptr [BP + 0x6]
1010:c467  ff760a           PUSH word ptr [BP + 0xa]
1010:c46a  8e4608           MOV ES,word ptr [BP + 0x8]
1010:c46d  26c45c04         LES BX,ES:[SI + 0x4]
1010:c471  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:c476  6626ff7714       PUSH dword ptr ES:[BX + 0x14]
1010:c47b  26c45f14         LES BX,ES:[BX + 0x14]
1010:c47f  26c41f           LES BX,ES:[BX]
1010:c482  26ff5f48         CALLF [BX + 0x48]
1010:c486  8e4608           MOV ES,word ptr [BP + 0x8]
1010:c489  26c45c04         LES BX,ES:[SI + 0x4]
1010:c48d  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:c492  26c45f14         LES BX,ES:[BX + 0x14]
1010:c496  26c7877e010000   MOV word ptr ES:[BX + 0x17e],0x0
1010:c49d  8e4608           MOV ES,word ptr [BP + 0x8]
1010:c4a0  26c45c04         LES BX,ES:[SI + 0x4]
1010:c4a4  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:c4a9  26c45f14         LES BX,ES:[BX + 0x14]
1010:c4ad  b86400           MOV AX,0x64
1010:c4b0  26c78780010000   MOV word ptr ES:[BX + 0x180],0x0
1010:c4b7  5e               POP SI
1010:c4b8  c9               LEAVE
1010:c4b9  ca0600           RETF 0x6

; ==== vepfn_SET_DEFAULT_CONTROLS ====
1010:c4bc  55               PUSH BP
1010:c4bd  8bec             MOV BP,SP
1010:c4bf  56               PUSH SI
1010:c4c0  8b7606           MOV SI,word ptr [BP + 0x6]
1010:c4c3  ff760a           PUSH word ptr [BP + 0xa]
1010:c4c6  8e4608           MOV ES,word ptr [BP + 0x8]
1010:c4c9  26c45c04         LES BX,ES:[SI + 0x4]
1010:c4cd  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:c4d2  6626ff7714       PUSH dword ptr ES:[BX + 0x14]
1010:c4d7  26c45f14         LES BX,ES:[BX + 0x14]
1010:c4db  26c41f           LES BX,ES:[BX]
1010:c4de  26ff5f44         CALLF [BX + 0x44]
1010:c4e2  8e4608           MOV ES,word ptr [BP + 0x8]
1010:c4e5  26c45c04         LES BX,ES:[SI + 0x4]
1010:c4e9  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:c4ee  26c45f14         LES BX,ES:[BX + 0x14]
1010:c4f2  26c7877e010000   MOV word ptr ES:[BX + 0x17e],0x0
1010:c4f9  8e4608           MOV ES,word ptr [BP + 0x8]
1010:c4fc  26c45c04         LES BX,ES:[SI + 0x4]
1010:c500  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:c505  26c45f14         LES BX,ES:[BX + 0x14]
1010:c509  b86400           MOV AX,0x64
1010:c50c  26c78780010000   MOV word ptr ES:[BX + 0x180],0x0
1010:c513  5e               POP SI
1010:c514  c9               LEAVE
1010:c515  ca0600           RETF 0x6

; ==== vepfn_SET_HOTSPOTS ====
1010:c518  55               PUSH BP
1010:c519  8bec             MOV BP,SP
1010:c51b  56               PUSH SI
1010:c51c  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:c51f  8b460a           MOV AX,word ptr [BP + 0xa]
1010:c522  8e4608           MOV ES,word ptr [BP + 0x8]
1010:c525  26c47704         LES SI,ES:[BX + 0x4]
1010:c529  26c4b44c01       LES SI,ES:[SI + 0x14c]
1010:c52e  26c47414         LES SI,ES:[SI + 0x14]
1010:c532  2689848401       MOV word ptr ES:[SI + 0x184],AX
1010:c537  8e4608           MOV ES,word ptr [BP + 0x8]
1010:c53a  26c45f04         LES BX,ES:[BX + 0x4]
1010:c53e  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:c543  26c45f14         LES BX,ES:[BX + 0x14]
1010:c547  b86400           MOV AX,0x64
1010:c54a  26c78780010000   MOV word ptr ES:[BX + 0x180],0x0
1010:c551  5e               POP SI
1010:c552  c9               LEAVE
1010:c553  ca0600           RETF 0x6

; ==== vepfn_SHOW_MESSAGE ====
1010:c556  55               PUSH BP
1010:c557  8bec             MOV BP,SP
1010:c559  8b460a           MOV AX,word ptr [BP + 0xa]
1010:c55c  c45e06           LES BX,[BP + 0x6]
1010:c55f  26c45f04         LES BX,ES:[BX + 0x4]
1010:c563  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:c568  26c45f14         LES BX,ES:[BX + 0x14]
1010:c56c  2689878a01       MOV word ptr ES:[BX + 0x18a],AX
1010:c571  b86400           MOV AX,0x64
1010:c574  c9               LEAVE
1010:c575  ca0600           RETF 0x6

; ==== vepfn_SETS_READY ====
1010:c578  c8020000         ENTER 0x2,0x0
1010:c57c  56               PUSH SI
1010:c57d  8b760a           MOV SI,word ptr [BP + 0xa]
1010:c580  83fe01           CMP SI,0x1
1010:c583  7c5f             JL 0x1010:c5e4
1010:c585  83fe04           CMP SI,0x4
1010:c588  7f5a             JG 0x1010:c5e4
1010:c58a  833ebc0900       CMP word ptr [0x9bc],0x0
1010:c58f  752b             JNZ 0x1010:c5bc
1010:c591  680810           PUSH 0x1008
1010:c594  68f8c6           PUSH -0x3908
1010:c597  8d46fe           LEA AX,[BP + -0x2]
1010:c59a  16               PUSH SS
1010:c59b  50               PUSH AX
1010:c59c  c45e06           LES BX,[BP + 0x6]
1010:c59f  26c45f04         LES BX,ES:[BX + 0x4]
1010:c5a3  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:c5a8  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:c5ad  9ae63b1810       CALLF 0x1018:3be6
1010:c5b2  0bc0             OR AX,AX
1010:c5b4  7406             JZ 0x1010:c5bc
1010:c5b6  8b46fe           MOV AX,word ptr [BP + -0x2]
1010:c5b9  a3bc09           MOV [0x9bc],AX
LAB_1010_c5bc:
1010:c5bc  ff36bc09         PUSH word ptr [0x9bc]
1010:c5c0  56               PUSH SI
1010:c5c1  c45e06           LES BX,[BP + 0x6]
1010:c5c4  26c45f04         LES BX,ES:[BX + 0x4]
1010:c5c8  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:c5cd  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:c5d2  9a4e5d1810       CALLF 0x1018:5d4e
1010:c5d7  3d0300           CMP AX,0x3
1010:c5da  7c08             JL 0x1010:c5e4
1010:c5dc  b86400           MOV AX,0x64
1010:c5df  5e               POP SI
1010:c5e0  c9               LEAVE
1010:c5e1  ca0600           RETF 0x6
LAB_1010_c5e4:
1010:c5e4  33c0             XOR AX,AX
1010:c5e6  5e               POP SI
1010:c5e7  c9               LEAVE
1010:c5e8  ca0600           RETF 0x6

; ==== vepfn_FUSE_SETS ====
1010:c5ec  c8080000         ENTER 0x8,0x0
1010:c5f0  57               PUSH DI
1010:c5f1  56               PUSH SI
1010:c5f2  8b7e0a           MOV DI,word ptr [BP + 0xa]
1010:c5f5  83ff01           CMP DI,0x1
1010:c5f8  0f8c3e01         JL 0x1010:c73a
1010:c5fc  83ff04           CMP DI,0x4
1010:c5ff  0f8f3701         JG 0x1010:c73a
1010:c603  8b7606           MOV SI,word ptr [BP + 0x6]
1010:c606  833ebc0900       CMP word ptr [0x9bc],0x0
1010:c60b  752b             JNZ 0x1010:c638
1010:c60d  680810           PUSH 0x1008
1010:c610  68f8c6           PUSH -0x3908
1010:c613  8d46f8           LEA AX,[BP + -0x8]
1010:c616  16               PUSH SS
1010:c617  50               PUSH AX
1010:c618  8e4608           MOV ES,word ptr [BP + 0x8]
1010:c61b  26c45c04         LES BX,ES:[SI + 0x4]
1010:c61f  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:c624  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:c629  9ae63b1810       CALLF 0x1018:3be6
1010:c62e  0bc0             OR AX,AX
1010:c630  7406             JZ 0x1010:c638
1010:c632  8b46f8           MOV AX,word ptr [BP + -0x8]
1010:c635  a3bc09           MOV [0x9bc],AX
LAB_1010_c638:
1010:c638  833ec40900       CMP word ptr [0x9c4],0x0
1010:c63d  752b             JNZ 0x1010:c66a
1010:c63f  680810           PUSH 0x1008
1010:c642  6814c7           PUSH -0x38ec
1010:c645  8d46f8           LEA AX,[BP + -0x8]
1010:c648  16               PUSH SS
1010:c649  50               PUSH AX
1010:c64a  8e4608           MOV ES,word ptr [BP + 0x8]
1010:c64d  26c45c04         LES BX,ES:[SI + 0x4]
1010:c651  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:c656  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:c65b  9ae63b1810       CALLF 0x1018:3be6
1010:c660  0bc0             OR AX,AX
1010:c662  7406             JZ 0x1010:c66a
1010:c664  8b46f8           MOV AX,word ptr [BP + -0x8]
1010:c667  a3c409           MOV [0x9c4],AX
LAB_1010_c66a:
1010:c66a  ff36c409         PUSH word ptr [0x9c4]
1010:c66e  8e4608           MOV ES,word ptr [BP + 0x8]
1010:c671  26c45c04         LES BX,ES:[SI + 0x4]
1010:c675  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:c67a  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:c67f  9ab25d1810       CALLF 0x1018:5db2
1010:c684  8946fe           MOV word ptr [BP + -0x2],AX
1010:c687  ff36c409         PUSH word ptr [0x9c4]
1010:c68b  57               PUSH DI
1010:c68c  8e4608           MOV ES,word ptr [BP + 0x8]
1010:c68f  26c45c04         LES BX,ES:[SI + 0x4]
1010:c693  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:c698  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:c69d  9a4e5d1810       CALLF 0x1018:5d4e
1010:c6a2  8946fc           MOV word ptr [BP + -0x4],AX
1010:c6a5  ff36bc09         PUSH word ptr [0x9bc]
1010:c6a9  57               PUSH DI
1010:c6aa  8e4608           MOV ES,word ptr [BP + 0x8]
1010:c6ad  26c45c04         LES BX,ES:[SI + 0x4]
1010:c6b1  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:c6b6  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:c6bb  9a4e5d1810       CALLF 0x1018:5d4e
1010:c6c0  8946fa           MOV word ptr [BP + -0x6],AX
1010:c6c3  3d0300           CMP AX,0x3
1010:c6c6  7c68             JL 0x1010:c730
1010:c6c8  ff36bc09         PUSH word ptr [0x9bc]
1010:c6cc  2d0300           SUB AX,0x3
1010:c6cf  50               PUSH AX
1010:c6d0  6a00             PUSH 0x0
1010:c6d2  57               PUSH DI
1010:c6d3  8e4608           MOV ES,word ptr [BP + 0x8]
1010:c6d6  26c45c04         LES BX,ES:[SI + 0x4]
1010:c6da  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:c6df  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:c6e4  9a445b1810       CALLF 0x1018:5b44
1010:c6e9  ff36c409         PUSH word ptr [0x9c4]
1010:c6ed  ff46fe           INC word ptr [BP + -0x2]
1010:c6f0  8b46fe           MOV AX,word ptr [BP + -0x2]
1010:c6f3  50               PUSH AX
1010:c6f4  6a00             PUSH 0x0
1010:c6f6  8e4608           MOV ES,word ptr [BP + 0x8]
1010:c6f9  26c45c04         LES BX,ES:[SI + 0x4]
1010:c6fd  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:c702  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:c707  9a645b1810       CALLF 0x1018:5b64
1010:c70c  ff36c409         PUSH word ptr [0x9c4]
1010:c710  8b46fe           MOV AX,word ptr [BP + -0x2]
1010:c713  0346fc           ADD AX,word ptr [BP + -0x4]
1010:c716  50               PUSH AX
1010:c717  6a00             PUSH 0x0
1010:c719  57               PUSH DI
1010:c71a  8e4608           MOV ES,word ptr [BP + 0x8]
1010:c71d  26c45c04         LES BX,ES:[SI + 0x4]
1010:c721  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:c726  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:c72b  9a445b1810       CALLF 0x1018:5b44
LAB_1010_c730:
1010:c730  8b46fe           MOV AX,word ptr [BP + -0x2]
1010:c733  5e               POP SI
1010:c734  5f               POP DI
1010:c735  c9               LEAVE
1010:c736  ca0600           RETF 0x6
LAB_1010_c73a:
1010:c73a  33c0             XOR AX,AX
1010:c73c  5e               POP SI
1010:c73d  5f               POP DI
1010:c73e  c9               LEAVE
1010:c73f  ca0600           RETF 0x6

; ==== vepfn_HAS_MEDALS ====
1010:c742  c8080000         ENTER 0x8,0x0
1010:c746  57               PUSH DI
1010:c747  56               PUSH SI
1010:c748  8b7e0a           MOV DI,word ptr [BP + 0xa]
1010:c74b  83ff01           CMP DI,0x1
1010:c74e  0f8c1401         JL 0x1010:c866
1010:c752  83ff04           CMP DI,0x4
1010:c755  0f8f0d01         JG 0x1010:c866
1010:c759  8b7606           MOV SI,word ptr [BP + 0x6]
1010:c75c  833ebc0900       CMP word ptr [0x9bc],0x0
1010:c761  752b             JNZ 0x1010:c78e
1010:c763  680810           PUSH 0x1008
1010:c766  68f8c6           PUSH -0x3908
1010:c769  8d46f8           LEA AX,[BP + -0x8]
1010:c76c  16               PUSH SS
1010:c76d  50               PUSH AX
1010:c76e  8e4608           MOV ES,word ptr [BP + 0x8]
1010:c771  26c45c04         LES BX,ES:[SI + 0x4]
1010:c775  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:c77a  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:c77f  9ae63b1810       CALLF 0x1018:3be6
1010:c784  0bc0             OR AX,AX
1010:c786  7406             JZ 0x1010:c78e
1010:c788  8b46f8           MOV AX,word ptr [BP + -0x8]
1010:c78b  a3bc09           MOV [0x9bc],AX
LAB_1010_c78e:
1010:c78e  833ebe0900       CMP word ptr [0x9be],0x0
1010:c793  752b             JNZ 0x1010:c7c0
1010:c795  680810           PUSH 0x1008
1010:c798  68fec6           PUSH -0x3902
1010:c79b  8d46f8           LEA AX,[BP + -0x8]
1010:c79e  16               PUSH SS
1010:c79f  50               PUSH AX
1010:c7a0  8e4608           MOV ES,word ptr [BP + 0x8]
1010:c7a3  26c45c04         LES BX,ES:[SI + 0x4]
1010:c7a7  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:c7ac  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:c7b1  9ae63b1810       CALLF 0x1018:3be6
1010:c7b6  0bc0             OR AX,AX
1010:c7b8  7406             JZ 0x1010:c7c0
1010:c7ba  8b46f8           MOV AX,word ptr [BP + -0x8]
1010:c7bd  a3be09           MOV [0x9be],AX
LAB_1010_c7c0:
1010:c7c0  833ec00900       CMP word ptr [0x9c0],0x0
1010:c7c5  752b             JNZ 0x1010:c7f2
1010:c7c7  680810           PUSH 0x1008
1010:c7ca  6806c7           PUSH -0x38fa
1010:c7cd  8d46f8           LEA AX,[BP + -0x8]
1010:c7d0  16               PUSH SS
1010:c7d1  50               PUSH AX
1010:c7d2  8e4608           MOV ES,word ptr [BP + 0x8]
1010:c7d5  26c45c04         LES BX,ES:[SI + 0x4]
1010:c7d9  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:c7de  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:c7e3  9ae63b1810       CALLF 0x1018:3be6
1010:c7e8  0bc0             OR AX,AX
1010:c7ea  7406             JZ 0x1010:c7f2
1010:c7ec  8b46f8           MOV AX,word ptr [BP + -0x8]
1010:c7ef  a3c009           MOV [0x9c0],AX
LAB_1010_c7f2:
1010:c7f2  ff36bc09         PUSH word ptr [0x9bc]
1010:c7f6  57               PUSH DI
1010:c7f7  8e4608           MOV ES,word ptr [BP + 0x8]
1010:c7fa  26c45c04         LES BX,ES:[SI + 0x4]
1010:c7fe  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:c803  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:c808  9a4e5d1810       CALLF 0x1018:5d4e
1010:c80d  8946fe           MOV word ptr [BP + -0x2],AX
1010:c810  ff36be09         PUSH word ptr [0x9be]
1010:c814  57               PUSH DI
1010:c815  8e4608           MOV ES,word ptr [BP + 0x8]
1010:c818  26c45c04         LES BX,ES:[SI + 0x4]
1010:c81c  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:c821  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:c826  9a4e5d1810       CALLF 0x1018:5d4e
1010:c82b  8946fc           MOV word ptr [BP + -0x4],AX
1010:c82e  ff36c009         PUSH word ptr [0x9c0]
1010:c832  57               PUSH DI
1010:c833  8e4608           MOV ES,word ptr [BP + 0x8]
1010:c836  26c45c04         LES BX,ES:[SI + 0x4]
1010:c83a  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:c83f  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:c844  9a4e5d1810       CALLF 0x1018:5d4e
1010:c849  8946fa           MOV word ptr [BP + -0x6],AX
1010:c84c  837efe00         CMP word ptr [BP + -0x2],0x0
1010:c850  750a             JNZ 0x1010:c85c
1010:c852  837efc00         CMP word ptr [BP + -0x4],0x0
1010:c856  7504             JNZ 0x1010:c85c
1010:c858  0bc0             OR AX,AX
1010:c85a  740a             JZ 0x1010:c866
LAB_1010_c85c:
1010:c85c  b86400           MOV AX,0x64
1010:c85f  5e               POP SI
1010:c860  5f               POP DI
1010:c861  c9               LEAVE
1010:c862  ca0600           RETF 0x6
LAB_1010_c866:
1010:c866  33c0             XOR AX,AX
1010:c868  5e               POP SI
1010:c869  5f               POP DI
1010:c86a  c9               LEAVE
1010:c86b  ca0600           RETF 0x6

; ==== vepfn_CAN_COMPETE ====
1010:c86e  c8060000         ENTER 0x6,0x0
1010:c872  57               PUSH DI
1010:c873  56               PUSH SI
1010:c874  8b7e06           MOV DI,word ptr [BP + 0x6]
1010:c877  833ec60900       CMP word ptr [0x9c6],0x0
1010:c87c  752b             JNZ 0x1010:c8a9
1010:c87e  680810           PUSH 0x1008
1010:c881  6820c7           PUSH -0x38e0
1010:c884  8d46fa           LEA AX,[BP + -0x6]
1010:c887  16               PUSH SS
1010:c888  50               PUSH AX
1010:c889  8e4608           MOV ES,word ptr [BP + 0x8]
1010:c88c  26c45d04         LES BX,ES:[DI + 0x4]
1010:c890  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:c895  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:c89a  9ae63b1810       CALLF 0x1018:3be6
1010:c89f  0bc0             OR AX,AX
1010:c8a1  7406             JZ 0x1010:c8a9
1010:c8a3  8b46fa           MOV AX,word ptr [BP + -0x6]
1010:c8a6  a3c609           MOV [0x9c6],AX
LAB_1010_c8a9:
1010:c8a9  ff36c609         PUSH word ptr [0x9c6]
1010:c8ad  ff760a           PUSH word ptr [BP + 0xa]
1010:c8b0  8e4608           MOV ES,word ptr [BP + 0x8]
1010:c8b3  26c45d04         LES BX,ES:[DI + 0x4]
1010:c8b7  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:c8bc  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:c8c1  9a4e5d1810       CALLF 0x1018:5d4e
1010:c8c6  0bc0             OR AX,AX
1010:c8c8  7448             JZ 0x1010:c912
1010:c8ca  33c0             XOR AX,AX
1010:c8cc  8946fc           MOV word ptr [BP + -0x4],AX
1010:c8cf  8946fe           MOV word ptr [BP + -0x2],AX
1010:c8d2  be0100           MOV SI,0x1
LAB_1010_c8d5:
1010:c8d5  39760a           CMP word ptr [BP + 0xa],SI
1010:c8d8  7510             JNZ 0x1010:c8ea
1010:c8da  56               PUSH SI
1010:c8db  ff7608           PUSH word ptr [BP + 0x8]
1010:c8de  57               PUSH DI
1010:c8df  9a42c71010       CALLF 0x1010:c742
1010:c8e4  0146fe           ADD word ptr [BP + -0x2],AX
1010:c8e7  eb0e             JMP 0x1010:c8f7
LAB_1010_c8ea:
1010:c8ea  56               PUSH SI
1010:c8eb  ff7608           PUSH word ptr [BP + 0x8]
1010:c8ee  57               PUSH DI
1010:c8ef  9a42c71010       CALLF 0x1010:c742
1010:c8f4  0146fc           ADD word ptr [BP + -0x4],AX
LAB_1010_c8f7:
1010:c8f7  46               INC SI
1010:c8f8  83fe04           CMP SI,0x4
1010:c8fb  7ed8             JLE 0x1010:c8d5
1010:c8fd  837efe00         CMP word ptr [BP + -0x2],0x0
1010:c901  740f             JZ 0x1010:c912
1010:c903  837efc00         CMP word ptr [BP + -0x4],0x0
1010:c907  7409             JZ 0x1010:c912
1010:c909  b86400           MOV AX,0x64
1010:c90c  5e               POP SI
1010:c90d  5f               POP DI
1010:c90e  c9               LEAVE
1010:c90f  ca0600           RETF 0x6
LAB_1010_c912:
1010:c912  33c0             XOR AX,AX
1010:c914  5e               POP SI
1010:c915  5f               POP DI
1010:c916  c9               LEAVE
1010:c917  ca0600           RETF 0x6

; ==== vepfn_MEDAL_TO_WIN ====
1010:c91a  c8080000         ENTER 0x8,0x0
1010:c91e  57               PUSH DI
1010:c91f  56               PUSH SI
1010:c920  8b7e0a           MOV DI,word ptr [BP + 0xa]
1010:c923  83ff01           CMP DI,0x1
1010:c926  0f8c2001         JL 0x1010:ca4a
1010:c92a  83ff04           CMP DI,0x4
1010:c92d  0f8f1901         JG 0x1010:ca4a
1010:c931  8b7606           MOV SI,word ptr [BP + 0x6]
1010:c934  833ebc0900       CMP word ptr [0x9bc],0x0
1010:c939  752b             JNZ 0x1010:c966
1010:c93b  680810           PUSH 0x1008
1010:c93e  68f8c6           PUSH -0x3908
1010:c941  8d46f8           LEA AX,[BP + -0x8]
1010:c944  16               PUSH SS
1010:c945  50               PUSH AX
1010:c946  8e4608           MOV ES,word ptr [BP + 0x8]
1010:c949  26c45c04         LES BX,ES:[SI + 0x4]
1010:c94d  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:c952  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:c957  9ae63b1810       CALLF 0x1018:3be6
1010:c95c  0bc0             OR AX,AX
1010:c95e  7406             JZ 0x1010:c966
1010:c960  8b46f8           MOV AX,word ptr [BP + -0x8]
1010:c963  a3bc09           MOV [0x9bc],AX
LAB_1010_c966:
1010:c966  833ebe0900       CMP word ptr [0x9be],0x0
1010:c96b  752b             JNZ 0x1010:c998
1010:c96d  680810           PUSH 0x1008
1010:c970  68fec6           PUSH -0x3902
1010:c973  8d46f8           LEA AX,[BP + -0x8]
1010:c976  16               PUSH SS
1010:c977  50               PUSH AX
1010:c978  8e4608           MOV ES,word ptr [BP + 0x8]
1010:c97b  26c45c04         LES BX,ES:[SI + 0x4]
1010:c97f  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:c984  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:c989  9ae63b1810       CALLF 0x1018:3be6
1010:c98e  0bc0             OR AX,AX
1010:c990  7406             JZ 0x1010:c998
1010:c992  8b46f8           MOV AX,word ptr [BP + -0x8]
1010:c995  a3be09           MOV [0x9be],AX
LAB_1010_c998:
1010:c998  833ec00900       CMP word ptr [0x9c0],0x0
1010:c99d  752b             JNZ 0x1010:c9ca
1010:c99f  680810           PUSH 0x1008
1010:c9a2  6806c7           PUSH -0x38fa
1010:c9a5  8d46f8           LEA AX,[BP + -0x8]
1010:c9a8  16               PUSH SS
1010:c9a9  50               PUSH AX
1010:c9aa  8e4608           MOV ES,word ptr [BP + 0x8]
1010:c9ad  26c45c04         LES BX,ES:[SI + 0x4]
1010:c9b1  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:c9b6  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:c9bb  9ae63b1810       CALLF 0x1018:3be6
1010:c9c0  0bc0             OR AX,AX
1010:c9c2  7406             JZ 0x1010:c9ca
1010:c9c4  8b46f8           MOV AX,word ptr [BP + -0x8]
1010:c9c7  a3c009           MOV [0x9c0],AX
LAB_1010_c9ca:
1010:c9ca  ff36bc09         PUSH word ptr [0x9bc]
1010:c9ce  57               PUSH DI
1010:c9cf  8e4608           MOV ES,word ptr [BP + 0x8]
1010:c9d2  26c45c04         LES BX,ES:[SI + 0x4]
1010:c9d6  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:c9db  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:c9e0  9a4e5d1810       CALLF 0x1018:5d4e
1010:c9e5  8946fe           MOV word ptr [BP + -0x2],AX
1010:c9e8  ff36be09         PUSH word ptr [0x9be]
1010:c9ec  57               PUSH DI
1010:c9ed  8e4608           MOV ES,word ptr [BP + 0x8]
1010:c9f0  26c45c04         LES BX,ES:[SI + 0x4]
1010:c9f4  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:c9f9  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:c9fe  9a4e5d1810       CALLF 0x1018:5d4e
1010:ca03  8946fc           MOV word ptr [BP + -0x4],AX
1010:ca06  ff36c009         PUSH word ptr [0x9c0]
1010:ca0a  57               PUSH DI
1010:ca0b  8e4608           MOV ES,word ptr [BP + 0x8]
1010:ca0e  26c45c04         LES BX,ES:[SI + 0x4]
1010:ca12  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:ca17  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:ca1c  9a4e5d1810       CALLF 0x1018:5d4e
1010:ca21  8946fa           MOV word ptr [BP + -0x6],AX
1010:ca24  837efe00         CMP word ptr [BP + -0x2],0x0
1010:ca28  7406             JZ 0x1010:ca30
1010:ca2a  ba0300           MOV DX,0x3
1010:ca2d  eb13             JMP 0x1010:ca42
LAB_1010_ca30:
1010:ca30  837efc00         CMP word ptr [BP + -0x4],0x0
1010:ca34  7406             JZ 0x1010:ca3c
1010:ca36  ba0200           MOV DX,0x2
1010:ca39  eb07             JMP 0x1010:ca42
LAB_1010_ca3c:
1010:ca3c  3d0100           CMP AX,0x1
1010:ca3f  1bd2             SBB DX,DX
1010:ca41  42               INC DX
LAB_1010_ca42:
1010:ca42  8bc2             MOV AX,DX
1010:ca44  5e               POP SI
1010:ca45  5f               POP DI
1010:ca46  c9               LEAVE
1010:ca47  ca0600           RETF 0x6
LAB_1010_ca4a:
1010:ca4a  33c0             XOR AX,AX
1010:ca4c  5e               POP SI
1010:ca4d  5f               POP DI
1010:ca4e  c9               LEAVE
1010:ca4f  ca0600           RETF 0x6

; ==== vepfn_MEDAL_TO_LOSE ====
1010:ca52  c8060000         ENTER 0x6,0x0
1010:ca56  57               PUSH DI
1010:ca57  56               PUSH SI
1010:ca58  8b7e0a           MOV DI,word ptr [BP + 0xa]
1010:ca5b  83ff01           CMP DI,0x1
1010:ca5e  0f8c1e01         JL 0x1010:cb80
1010:ca62  83ff04           CMP DI,0x4
1010:ca65  0f8f1701         JG 0x1010:cb80
1010:ca69  8b7606           MOV SI,word ptr [BP + 0x6]
1010:ca6c  833ebc0900       CMP word ptr [0x9bc],0x0
1010:ca71  752b             JNZ 0x1010:ca9e
1010:ca73  680810           PUSH 0x1008
1010:ca76  68f8c6           PUSH -0x3908
1010:ca79  8d46fa           LEA AX,[BP + -0x6]
1010:ca7c  16               PUSH SS
1010:ca7d  50               PUSH AX
1010:ca7e  8e4608           MOV ES,word ptr [BP + 0x8]
1010:ca81  26c45c04         LES BX,ES:[SI + 0x4]
1010:ca85  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:ca8a  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:ca8f  9ae63b1810       CALLF 0x1018:3be6
1010:ca94  0bc0             OR AX,AX
1010:ca96  7406             JZ 0x1010:ca9e
1010:ca98  8b46fa           MOV AX,word ptr [BP + -0x6]
1010:ca9b  a3bc09           MOV [0x9bc],AX
LAB_1010_ca9e:
1010:ca9e  833ebe0900       CMP word ptr [0x9be],0x0
1010:caa3  752b             JNZ 0x1010:cad0
1010:caa5  680810           PUSH 0x1008
1010:caa8  68fec6           PUSH -0x3902
1010:caab  8d46fa           LEA AX,[BP + -0x6]
1010:caae  16               PUSH SS
1010:caaf  50               PUSH AX
1010:cab0  8e4608           MOV ES,word ptr [BP + 0x8]
1010:cab3  26c45c04         LES BX,ES:[SI + 0x4]
1010:cab7  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:cabc  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:cac1  9ae63b1810       CALLF 0x1018:3be6
1010:cac6  0bc0             OR AX,AX
1010:cac8  7406             JZ 0x1010:cad0
1010:caca  8b46fa           MOV AX,word ptr [BP + -0x6]
1010:cacd  a3be09           MOV [0x9be],AX
LAB_1010_cad0:
1010:cad0  833ec00900       CMP word ptr [0x9c0],0x0
1010:cad5  752b             JNZ 0x1010:cb02
1010:cad7  680810           PUSH 0x1008
1010:cada  6806c7           PUSH -0x38fa
1010:cadd  8d46fa           LEA AX,[BP + -0x6]
1010:cae0  16               PUSH SS
1010:cae1  50               PUSH AX
1010:cae2  8e4608           MOV ES,word ptr [BP + 0x8]
1010:cae5  26c45c04         LES BX,ES:[SI + 0x4]
1010:cae9  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:caee  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:caf3  9ae63b1810       CALLF 0x1018:3be6
1010:caf8  0bc0             OR AX,AX
1010:cafa  7406             JZ 0x1010:cb02
1010:cafc  8b46fa           MOV AX,word ptr [BP + -0x6]
1010:caff  a3c009           MOV [0x9c0],AX
LAB_1010_cb02:
1010:cb02  ff36bc09         PUSH word ptr [0x9bc]
1010:cb06  57               PUSH DI
1010:cb07  8e4608           MOV ES,word ptr [BP + 0x8]
1010:cb0a  26c45c04         LES BX,ES:[SI + 0x4]
1010:cb0e  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:cb13  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:cb18  9a4e5d1810       CALLF 0x1018:5d4e
1010:cb1d  8946fc           MOV word ptr [BP + -0x4],AX
1010:cb20  ff36be09         PUSH word ptr [0x9be]
1010:cb24  57               PUSH DI
1010:cb25  8e4608           MOV ES,word ptr [BP + 0x8]
1010:cb28  26c45c04         LES BX,ES:[SI + 0x4]
1010:cb2c  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:cb31  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:cb36  9a4e5d1810       CALLF 0x1018:5d4e
1010:cb3b  8946fe           MOV word ptr [BP + -0x2],AX
1010:cb3e  ff36c009         PUSH word ptr [0x9c0]
1010:cb42  57               PUSH DI
1010:cb43  8e4608           MOV ES,word ptr [BP + 0x8]
1010:cb46  26c45c04         LES BX,ES:[SI + 0x4]
1010:cb4a  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:cb4f  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:cb54  9a4e5d1810       CALLF 0x1018:5d4e
1010:cb59  0bc0             OR AX,AX
1010:cb5b  7405             JZ 0x1010:cb62
1010:cb5d  ba0100           MOV DX,0x1
1010:cb60  eb16             JMP 0x1010:cb78
LAB_1010_cb62:
1010:cb62  837efe00         CMP word ptr [BP + -0x2],0x0
1010:cb66  7406             JZ 0x1010:cb6e
1010:cb68  ba0200           MOV DX,0x2
1010:cb6b  eb0b             JMP 0x1010:cb78
LAB_1010_cb6e:
1010:cb6e  837efc01         CMP word ptr [BP + -0x4],0x1
1010:cb72  f5               CMC
1010:cb73  1bd2             SBB DX,DX
1010:cb75  83e203           AND DX,0x3
LAB_1010_cb78:
1010:cb78  8bc2             MOV AX,DX
1010:cb7a  5e               POP SI
1010:cb7b  5f               POP DI
1010:cb7c  c9               LEAVE
1010:cb7d  ca0600           RETF 0x6
LAB_1010_cb80:
1010:cb80  33c0             XOR AX,AX
1010:cb82  5e               POP SI
1010:cb83  5f               POP DI
1010:cb84  c9               LEAVE
1010:cb85  ca0600           RETF 0x6

; ==== vepfn_NEXT_MEDAL ====
1010:cb88  c80a0000         ENTER 0xa,0x0
1010:cb8c  57               PUSH DI
1010:cb8d  56               PUSH SI
1010:cb8e  8b7e0a           MOV DI,word ptr [BP + 0xa]
1010:cb91  83ff01           CMP DI,0x1
1010:cb94  0f8cca00         JL 0x1010:cc62
1010:cb98  83ff03           CMP DI,0x3
1010:cb9b  0f8fc300         JG 0x1010:cc62
1010:cb9f  4f               DEC DI
1010:cba0  8bdf             MOV BX,DI
1010:cba2  03df             ADD BX,DI
1010:cba4  81c3e409         ADD BX,0x9e4
1010:cba8  895ef8           MOV word ptr [BP + -0x8],BX
1010:cbab  833f1e           CMP word ptr [BX],0x1e
1010:cbae  0f8c9600         JL 0x1010:cc48
1010:cbb2  33db             XOR BX,BX
1010:cbb4  6bc73c           IMUL AX,DI,0x3c
1010:cbb7  05d424           ADD AX,0x24d4
1010:cbba  897e0a           MOV word ptr [BP + 0xa],DI
1010:cbbd  8bf8             MOV DI,AX
LAB_1010_cbbf:
1010:cbbf  8bc3             MOV AX,BX
1010:cbc1  43               INC BX
1010:cbc2  8905             MOV word ptr [DI],AX
1010:cbc4  83c702           ADD DI,0x2
1010:cbc7  83fb1e           CMP BX,0x1e
1010:cbca  7cf3             JL 0x1010:cbbf
1010:cbcc  8b7e0a           MOV DI,word ptr [BP + 0xa]
1010:cbcf  6bf73c           IMUL SI,DI,0x3c
1010:cbd2  81c6d424         ADD SI,0x24d4
1010:cbd6  6bc71e           IMUL AX,DI,0x1e
1010:cbd9  8946f6           MOV word ptr [BP + -0xa],AX
1010:cbdc  c746fa1e00       MOV word ptr [BP + -0x6],0x1e
LAB_1010_cbe1:
1010:cbe1  9af00a0010       CALLF 0x1000:0af0
1010:cbe6  80e47f           AND AH,0x7f
1010:cbe9  99               CWD
1010:cbea  8b3c             MOV DI,word ptr [SI]
1010:cbec  666a1e           PUSH 0x1e
1010:cbef  52               PUSH DX
1010:cbf0  50               PUSH AX
1010:cbf1  6658             POP EAX
1010:cbf3  6659             POP ECX
1010:cbf5  66f7e9           IMUL ECX
1010:cbf8  668bd0           MOV EDX,EAX
1010:cbfb  66c1ea10         SHR EDX,0x10
1010:cbff  8ac4             MOV AL,AH
1010:cc01  8ae2             MOV AH,DL
1010:cc03  8ad6             MOV DL,DH
1010:cc05  02f6             ADD DH,DH
1010:cc07  1af6             SBB DH,DH
1010:cc09  d1fa             SAR DX,0x1
1010:cc0b  d1d8             RCR AX,0x1
1010:cc0d  d1fa             SAR DX,0x1
1010:cc0f  d1d8             RCR AX,0x1
1010:cc11  d1fa             SAR DX,0x1
1010:cc13  d1d8             RCR AX,0x1
1010:cc15  d1fa             SAR DX,0x1
1010:cc17  d1d8             RCR AX,0x1
1010:cc19  d1fa             SAR DX,0x1
1010:cc1b  d1d8             RCR AX,0x1
1010:cc1d  d1fa             SAR DX,0x1
1010:cc1f  d1d8             RCR AX,0x1
1010:cc21  d1fa             SAR DX,0x1
1010:cc23  d1d8             RCR AX,0x1
1010:cc25  8bd8             MOV BX,AX
1010:cc27  035ef6           ADD BX,word ptr [BP + -0xa]
1010:cc2a  03db             ADD BX,BX
1010:cc2c  8b87d424         MOV AX,word ptr [BX + 0x24d4]
1010:cc30  8904             MOV word ptr [SI],AX
1010:cc32  89bfd424         MOV word ptr [BX + 0x24d4],DI
1010:cc36  83c602           ADD SI,0x2
1010:cc39  ff4efa           DEC word ptr [BP + -0x6]
1010:cc3c  75a3             JNZ 0x1010:cbe1
1010:cc3e  8b5ef8           MOV BX,word ptr [BP + -0x8]
1010:cc41  8b7e0a           MOV DI,word ptr [BP + 0xa]
1010:cc44  c7070000         MOV word ptr [BX],0x0
LAB_1010_cc48:
1010:cc48  6bdf1e           IMUL BX,DI,0x1e
1010:cc4b  8b76f8           MOV SI,word ptr [BP + -0x8]
1010:cc4e  031c             ADD BX,word ptr [SI]
1010:cc50  03db             ADD BX,BX
1010:cc52  8b9fd424         MOV BX,word ptr [BX + 0x24d4]
1010:cc56  ff04             INC word ptr [SI]
1010:cc58  8d4701           LEA AX,[BX + 0x1]
1010:cc5b  5e               POP SI
1010:cc5c  5f               POP DI
1010:cc5d  c9               LEAVE
1010:cc5e  ca0600           RETF 0x6
LAB_1010_cc62:
1010:cc62  33c0             XOR AX,AX
1010:cc64  5e               POP SI
1010:cc65  5f               POP DI
1010:cc66  c9               LEAVE
1010:cc67  ca0600           RETF 0x6

; ==== vepfn_NEXT_COMPETITION ====
1010:cc6a  c8060000         ENTER 0x6,0x0
1010:cc6e  57               PUSH DI
1010:cc6f  56               PUSH SI
LAB_1010_cc70:
1010:cc70  833ee20932       CMP word ptr [0x9e2],0x32
1010:cc75  7c77             JL 0x1010:ccee
1010:cc77  33d2             XOR DX,DX
1010:cc79  bb7024           MOV BX,0x2470
LAB_1010_cc7c:
1010:cc7c  8bc2             MOV AX,DX
1010:cc7e  42               INC DX
1010:cc7f  8907             MOV word ptr [BX],AX
1010:cc81  83c302           ADD BX,0x2
1010:cc84  81fbd424         CMP BX,0x24d4
1010:cc88  72f2             JC 0x1010:cc7c
1010:cc8a  be7024           MOV SI,0x2470
LAB_1010_cc8d:
1010:cc8d  9af00a0010       CALLF 0x1000:0af0
1010:cc92  80e47f           AND AH,0x7f
1010:cc95  99               CWD
1010:cc96  8b3c             MOV DI,word ptr [SI]
1010:cc98  666a32           PUSH 0x32
1010:cc9b  52               PUSH DX
1010:cc9c  50               PUSH AX
1010:cc9d  6658             POP EAX
1010:cc9f  6659             POP ECX
1010:cca1  66f7e9           IMUL ECX
1010:cca4  668bd0           MOV EDX,EAX
1010:cca7  66c1ea10         SHR EDX,0x10
1010:ccab  8ac4             MOV AL,AH
1010:ccad  8ae2             MOV AH,DL
1010:ccaf  8ad6             MOV DL,DH
1010:ccb1  02f6             ADD DH,DH
1010:ccb3  1af6             SBB DH,DH
1010:ccb5  d1fa             SAR DX,0x1
1010:ccb7  d1d8             RCR AX,0x1
1010:ccb9  d1fa             SAR DX,0x1
1010:ccbb  d1d8             RCR AX,0x1
1010:ccbd  d1fa             SAR DX,0x1
1010:ccbf  d1d8             RCR AX,0x1
1010:ccc1  d1fa             SAR DX,0x1
1010:ccc3  d1d8             RCR AX,0x1
1010:ccc5  d1fa             SAR DX,0x1
1010:ccc7  d1d8             RCR AX,0x1
1010:ccc9  d1fa             SAR DX,0x1
1010:cccb  d1d8             RCR AX,0x1
1010:cccd  d1fa             SAR DX,0x1
1010:cccf  d1d8             RCR AX,0x1
1010:ccd1  8bd8             MOV BX,AX
1010:ccd3  03d8             ADD BX,AX
1010:ccd5  8b877024         MOV AX,word ptr [BX + 0x2470]
1010:ccd9  8904             MOV word ptr [SI],AX
1010:ccdb  89bf7024         MOV word ptr [BX + 0x2470],DI
1010:ccdf  83c602           ADD SI,0x2
1010:cce2  81fed424         CMP SI,0x24d4
1010:cce6  72a5             JC 0x1010:cc8d
1010:cce8  c706e2090000     MOV word ptr [0x9e2],0x0
LAB_1010_ccee:
1010:ccee  8b1ee209         MOV BX,word ptr [0x9e2]
1010:ccf2  03db             ADD BX,BX
1010:ccf4  8bb77024         MOV SI,word ptr [BX + 0x2470]
1010:ccf8  ff06e209         INC word ptr [0x9e2]
1010:ccfc  6bde14           IMUL BX,SI,0x14
1010:ccff  83bfda0501       CMP word ptr [BX + 0x5da],0x1
1010:cd04  0f8c68ff         JL 0x1010:cc70
1010:cd08  8b7e06           MOV DI,word ptr [BP + 0x6]
1010:cd0b  ff36dc09         PUSH word ptr [0x9dc]
1010:cd0f  6bde14           IMUL BX,SI,0x14
1010:cd12  ffb7dc05         PUSH word ptr [BX + 0x5dc]
1010:cd16  6a00             PUSH 0x0
1010:cd18  8e4608           MOV ES,word ptr [BP + 0x8]
1010:cd1b  8bc3             MOV AX,BX
1010:cd1d  26c45d04         LES BX,ES:[DI + 0x4]
1010:cd21  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:cd26  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:cd2b  8946fa           MOV word ptr [BP + -0x6],AX
1010:cd2e  9a645b1810       CALLF 0x1018:5b64
1010:cd33  ff36de09         PUSH word ptr [0x9de]
1010:cd37  8b5efa           MOV BX,word ptr [BP + -0x6]
1010:cd3a  ffb7de05         PUSH word ptr [BX + 0x5de]
1010:cd3e  6a00             PUSH 0x0
1010:cd40  8e4608           MOV ES,word ptr [BP + 0x8]
1010:cd43  26c45d04         LES BX,ES:[DI + 0x4]
1010:cd47  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:cd4c  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:cd51  9a645b1810       CALLF 0x1018:5b64
1010:cd56  ff36e009         PUSH word ptr [0x9e0]
1010:cd5a  8b5efa           MOV BX,word ptr [BP + -0x6]
1010:cd5d  ffb7da05         PUSH word ptr [BX + 0x5da]
1010:cd61  6a00             PUSH 0x0
1010:cd63  8e4608           MOV ES,word ptr [BP + 0x8]
1010:cd66  26c45d04         LES BX,ES:[DI + 0x4]
1010:cd6a  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:cd6f  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1010:cd74  9a645b1810       CALLF 0x1018:5b64
1010:cd79  8d4401           LEA AX,[SI + 0x1]
1010:cd7c  5e               POP SI
1010:cd7d  5f               POP DI
1010:cd7e  c9               LEAVE
1010:cd7f  ca0600           RETF 0x6

; ==== vepfn_PLAYED_INTRO ====
1010:cd82  55               PUSH BP
1010:cd83  8bec             MOV BP,SP
1010:cd85  837e0a00         CMP word ptr [BP + 0xa],0x0
1010:cd89  7e06             JLE 0x1010:cd91
1010:cd8b  c706ea096400     MOV word ptr [0x9ea],0x64
LAB_1010_cd91:
1010:cd91  a1ea09           MOV AX,[0x9ea]
1010:cd94  c9               LEAVE
1010:cd95  ca0600           RETF 0x6

; ==== vepfn_SAVE_GAME_OK ====
1010:cd98  55               PUSH BP
1010:cd99  8bec             MOV BP,SP
1010:cd9b  837e0a00         CMP word ptr [BP + 0xa],0x0
1010:cd9f  7e05             JLE 0x1010:cda6
1010:cda1  b80100           MOV AX,0x1
1010:cda4  eb02             JMP 0x1010:cda8
LAB_1010_cda6:
1010:cda6  33c0             XOR AX,AX
LAB_1010_cda8:
1010:cda8  c45e06           LES BX,[BP + 0x6]
1010:cdab  26c45f04         LES BX,ES:[BX + 0x4]
1010:cdaf  26c49f4c01       LES BX,ES:[BX + 0x14c]
1010:cdb4  26c45f14         LES BX,ES:[BX + 0x14]
1010:cdb8  2689879201       MOV word ptr ES:[BX + 0x192],AX
1010:cdbd  b86400           MOV AX,0x64
1010:cdc0  c9               LEAVE
1010:cdc1  ca0600           RETF 0x6

; ==== vepfn_RND ====
1010:cdc4  55               PUSH BP
1010:cdc5  8bec             MOV BP,SP
1010:cdc7  57               PUSH DI
1010:cdc8  56               PUSH SI
1010:cdc9  8b7e0a           MOV DI,word ptr [BP + 0xa]
1010:cdcc  33f6             XOR SI,SI
1010:cdce  83ff01           CMP DI,0x1
1010:cdd1  7e37             JLE 0x1010:ce0a
1010:cdd3  9af00a0010       CALLF 0x1000:0af0
1010:cdd8  80e47f           AND AH,0x7f
1010:cddb  8bcf             MOV CX,DI
1010:cddd  80e57f           AND CH,0x7f
1010:cde0  f7e9             IMUL CX
1010:cde2  8ac4             MOV AL,AH
1010:cde4  8ae2             MOV AH,DL
1010:cde6  8ad6             MOV DL,DH
1010:cde8  02f6             ADD DH,DH
1010:cdea  1af6             SBB DH,DH
1010:cdec  d1fa             SAR DX,0x1
1010:cdee  d1d8             RCR AX,0x1
1010:cdf0  d1fa             SAR DX,0x1
1010:cdf2  d1d8             RCR AX,0x1
1010:cdf4  d1fa             SAR DX,0x1
1010:cdf6  d1d8             RCR AX,0x1
1010:cdf8  d1fa             SAR DX,0x1
1010:cdfa  d1d8             RCR AX,0x1
1010:cdfc  d1fa             SAR DX,0x1
1010:cdfe  d1d8             RCR AX,0x1
1010:ce00  d1fa             SAR DX,0x1
1010:ce02  d1d8             RCR AX,0x1
1010:ce04  d1fa             SAR DX,0x1
1010:ce06  d1d8             RCR AX,0x1
1010:ce08  8bf0             MOV SI,AX
LAB_1010_ce0a:
1010:ce0a  8bc6             MOV AX,SI
1010:ce0c  5e               POP SI
1010:ce0d  5f               POP DI
1010:ce0e  c9               LEAVE
1010:ce0f  ca0600           RETF 0x6

; ==== code_ctor ====
1010:d1f8  55               PUSH BP
1010:d1f9  8bec             MOV BP,SP
1010:d1fb  c45e06           LES BX,[BP + 0x6]
1010:d1fe  26c707b0da       MOV word ptr ES:[BX],0xdab0
1010:d203  26c747021010     MOV word ptr ES:[BX + 0x2],0x1010
1010:d209  662bc0           SUB EAX,EAX
1010:d20c  6626894704       MOV dword ptr ES:[BX + 0x4],EAX
1010:d211  26894708         MOV word ptr ES:[BX + 0x8],AX
1010:d215  2689470a         MOV word ptr ES:[BX + 0xa],AX
1010:d219  2689470c         MOV word ptr ES:[BX + 0xc],AX
1010:d21d  8bc3             MOV AX,BX
1010:d21f  8cc2             MOV DX,ES
1010:d221  c9               LEAVE
1010:d222  ca0400           RETF 0x4

; ==== code_dtor ====
1010:d226  55               PUSH BP
1010:d227  8bec             MOV BP,SP
1010:d229  56               PUSH SI
1010:d22a  c47606           LES SI,[BP + 0x6]
1010:d22d  26c704b0da       MOV word ptr ES:[SI],0xdab0
1010:d232  26c744021010     MOV word ptr ES:[SI + 0x2],0x1010
1010:d238  26837c0800       CMP word ptr ES:[SI + 0x8],0x0
1010:d23d  7e10             JLE 0x1010:d24f
1010:d23f  8e4608           MOV ES,word ptr [BP + 0x8]
1010:d242  6626ff7404       PUSH dword ptr ES:[SI + 0x4]
1010:d247  9aa4830010       CALLF 0x1000:83a4
1010:d24c  83c404           ADD SP,0x4
LAB_1010_d24f:
1010:d24f  8e4608           MOV ES,word ptr [BP + 0x8]
1010:d252  26c704122d       MOV word ptr ES:[SI],0x2d12
1010:d257  26c744021010     MOV word ptr ES:[SI + 0x2],0x1010
1010:d25d  5e               POP SI
1010:d25e  c9               LEAVE
1010:d25f  ca0400           RETF 0x4

; ==== code_ctor_size ====
1010:d262  c8060000         ENTER 0x6,0x0
1010:d266  57               PUSH DI
1010:d267  56               PUSH SI
1010:d268  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:d26b  8e4608           MOV ES,word ptr [BP + 0x8]
1010:d26e  26c707122d       MOV word ptr ES:[BX],0x2d12
1010:d273  26c747021010     MOV word ptr ES:[BX + 0x2],0x1010
1010:d279  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:d27c  26c707b0da       MOV word ptr ES:[BX],0xdab0
1010:d281  26c747021010     MOV word ptr ES:[BX + 0x2],0x1010
1010:d287  662bc0           SUB EAX,EAX
1010:d28a  6626894704       MOV dword ptr ES:[BX + 0x4],EAX
1010:d28f  26894708         MOV word ptr ES:[BX + 0x8],AX
1010:d293  2689470a         MOV word ptr ES:[BX + 0xa],AX
1010:d297  2689470c         MOV word ptr ES:[BX + 0xc],AX
1010:d29b  8b460a           MOV AX,word ptr [BP + 0xa]
1010:d29e  26394708         CMP word ptr ES:[BX + 0x8],AX
1010:d2a2  7d79             JGE 0x1010:d31d
1010:d2a4  050f00           ADD AX,0xf
1010:d2a7  24f0             AND AL,0xf0
1010:d2a9  8946fa           MOV word ptr [BP + -0x6],AX
1010:d2ac  50               PUSH AX
1010:d2ad  9a76830010       CALLF 0x1000:8376
1010:d2b2  83c402           ADD SP,0x2
1010:d2b5  8946fc           MOV word ptr [BP + -0x4],AX
1010:d2b8  8956fe           MOV word ptr [BP + -0x2],DX
1010:d2bb  0bd0             OR DX,AX
1010:d2bd  7505             JNZ 0x1010:d2c4
1010:d2bf  33d2             XOR DX,DX
1010:d2c1  eb5d             JMP 0x1010:d320
LAB_1010_d2c4:
1010:d2c4  c45e06           LES BX,[BP + 0x6]
1010:d2c7  6626837f0400     CMP dword ptr ES:[BX + 0x4],0x0
1010:d2cd  7424             JZ 0x1010:d2f3
1010:d2cf  26837f0a00       CMP word ptr ES:[BX + 0xa],0x0
1010:d2d4  7e1d             JLE 0x1010:d2f3
1010:d2d6  268b4704         MOV AX,word ptr ES:[BX + 0x4]
1010:d2da  268b5706         MOV DX,word ptr ES:[BX + 0x6]
1010:d2de  268b4f0a         MOV CX,word ptr ES:[BX + 0xa]
1010:d2e2  1e               PUSH DS
1010:d2e3  8bf0             MOV SI,AX
1010:d2e5  8eda             MOV DS,DX
1010:d2e7  c47efc           LES DI,[BP + -0x4]
1010:d2ea  d1e9             SHR CX,0x1
1010:d2ec  f3a5             MOVSW.REP ES:DI,SI
1010:d2ee  13c9             ADC CX,CX
1010:d2f0  f3a4             MOVSB.REP ES:DI,SI
1010:d2f2  1f               POP DS
LAB_1010_d2f3:
1010:d2f3  c45e06           LES BX,[BP + 0x6]
1010:d2f6  26837f0800       CMP word ptr ES:[BX + 0x8],0x0
1010:d2fb  7e0d             JLE 0x1010:d30a
1010:d2fd  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1010:d302  9aa4830010       CALLF 0x1000:83a4
1010:d307  83c404           ADD SP,0x4
LAB_1010_d30a:
1010:d30a  668b46fc         MOV EAX,dword ptr [BP + -0x4]
1010:d30e  c45e06           LES BX,[BP + 0x6]
1010:d311  6626894704       MOV dword ptr ES:[BX + 0x4],EAX
1010:d316  8b46fa           MOV AX,word ptr [BP + -0x6]
1010:d319  26894708         MOV word ptr ES:[BX + 0x8],AX
LAB_1010_d31d:
1010:d31d  ba0100           MOV DX,0x1
LAB_1010_d320:
1010:d320  0bd2             OR DX,DX
1010:d322  743d             JZ 0x1010:d361
1010:d324  66837e0c00       CMP dword ptr [BP + 0xc],0x0
1010:d329  742c             JZ 0x1010:d357
1010:d32b  837e0a00         CMP word ptr [BP + 0xa],0x0
1010:d32f  7e26             JLE 0x1010:d357
1010:d331  c45e06           LES BX,[BP + 0x6]
1010:d334  268b4704         MOV AX,word ptr ES:[BX + 0x4]
1010:d338  268b5706         MOV DX,word ptr ES:[BX + 0x6]
1010:d33c  8b5e0c           MOV BX,word ptr [BP + 0xc]
1010:d33f  8b760e           MOV SI,word ptr [BP + 0xe]
1010:d342  8b4e0a           MOV CX,word ptr [BP + 0xa]
1010:d345  1e               PUSH DS
1010:d346  56               PUSH SI
1010:d347  8bf8             MOV DI,AX
1010:d349  8bf3             MOV SI,BX
1010:d34b  8ec2             MOV ES,DX
1010:d34d  1f               POP DS
1010:d34e  d1e9             SHR CX,0x1
1010:d350  f3a5             MOVSW.REP ES:DI,SI
1010:d352  13c9             ADC CX,CX
1010:d354  f3a4             MOVSB.REP ES:DI,SI
1010:d356  1f               POP DS
LAB_1010_d357:
1010:d357  8b460a           MOV AX,word ptr [BP + 0xa]
1010:d35a  c45e06           LES BX,[BP + 0x6]
1010:d35d  2689470a         MOV word ptr ES:[BX + 0xa],AX
LAB_1010_d361:
1010:d361  8b4606           MOV AX,word ptr [BP + 0x6]
1010:d364  8b5608           MOV DX,word ptr [BP + 0x8]
1010:d367  5e               POP SI
1010:d368  5f               POP DI
1010:d369  c9               LEAVE
1010:d36a  ca0a00           RETF 0xa

; ==== code_AppendWord ====
1010:d36e  c8080000         ENTER 0x8,0x0
1010:d372  57               PUSH DI
1010:d373  56               PUSH SI
1010:d374  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:d377  8e4608           MOV ES,word ptr [BP + 0x8]
1010:d37a  268b470a         MOV AX,word ptr ES:[BX + 0xa]
1010:d37e  050200           ADD AX,0x2
1010:d381  8946fe           MOV word ptr [BP + -0x2],AX
1010:d384  263b4708         CMP AX,word ptr ES:[BX + 0x8]
1010:d388  7e79             JLE 0x1010:d403
1010:d38a  050f00           ADD AX,0xf
1010:d38d  24f0             AND AL,0xf0
1010:d38f  8946f8           MOV word ptr [BP + -0x8],AX
1010:d392  50               PUSH AX
1010:d393  9a76830010       CALLF 0x1000:8376
1010:d398  83c402           ADD SP,0x2
1010:d39b  8946fa           MOV word ptr [BP + -0x6],AX
1010:d39e  8956fc           MOV word ptr [BP + -0x4],DX
1010:d3a1  0bd0             OR DX,AX
1010:d3a3  7505             JNZ 0x1010:d3aa
1010:d3a5  33d2             XOR DX,DX
1010:d3a7  eb5d             JMP 0x1010:d406
LAB_1010_d3aa:
1010:d3aa  c45e06           LES BX,[BP + 0x6]
1010:d3ad  6626837f0400     CMP dword ptr ES:[BX + 0x4],0x0
1010:d3b3  7424             JZ 0x1010:d3d9
1010:d3b5  26837f0a00       CMP word ptr ES:[BX + 0xa],0x0
1010:d3ba  7e1d             JLE 0x1010:d3d9
1010:d3bc  268b4704         MOV AX,word ptr ES:[BX + 0x4]
1010:d3c0  268b5706         MOV DX,word ptr ES:[BX + 0x6]
1010:d3c4  268b4f0a         MOV CX,word ptr ES:[BX + 0xa]
1010:d3c8  1e               PUSH DS
1010:d3c9  8bf0             MOV SI,AX
1010:d3cb  8eda             MOV DS,DX
1010:d3cd  c47efa           LES DI,[BP + -0x6]
1010:d3d0  d1e9             SHR CX,0x1
1010:d3d2  f3a5             MOVSW.REP ES:DI,SI
1010:d3d4  13c9             ADC CX,CX
1010:d3d6  f3a4             MOVSB.REP ES:DI,SI
1010:d3d8  1f               POP DS
LAB_1010_d3d9:
1010:d3d9  c45e06           LES BX,[BP + 0x6]
1010:d3dc  26837f0800       CMP word ptr ES:[BX + 0x8],0x0
1010:d3e1  7e0d             JLE 0x1010:d3f0
1010:d3e3  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1010:d3e8  9aa4830010       CALLF 0x1000:83a4
1010:d3ed  83c404           ADD SP,0x4
LAB_1010_d3f0:
1010:d3f0  668b46fa         MOV EAX,dword ptr [BP + -0x6]
1010:d3f4  c45e06           LES BX,[BP + 0x6]
1010:d3f7  6626894704       MOV dword ptr ES:[BX + 0x4],EAX
1010:d3fc  8b46f8           MOV AX,word ptr [BP + -0x8]
1010:d3ff  26894708         MOV word ptr ES:[BX + 0x8],AX
LAB_1010_d403:
1010:d403  ba0100           MOV DX,0x1
LAB_1010_d406:
1010:d406  0bd2             OR DX,DX
1010:d408  741b             JZ 0x1010:d425
1010:d40a  8b460a           MOV AX,word ptr [BP + 0xa]
1010:d40d  c45e06           LES BX,[BP + 0x6]
1010:d410  268b770a         MOV SI,word ptr ES:[BX + 0xa]
1010:d414  26c45f04         LES BX,ES:[BX + 0x4]
1010:d418  268900           MOV word ptr ES:[BX + SI],AX
1010:d41b  8b46fe           MOV AX,word ptr [BP + -0x2]
1010:d41e  c45e06           LES BX,[BP + 0x6]
1010:d421  2689470a         MOV word ptr ES:[BX + 0xa],AX
LAB_1010_d425:
1010:d425  8b4606           MOV AX,word ptr [BP + 0x6]
1010:d428  8b5608           MOV DX,word ptr [BP + 0x8]
1010:d42b  5e               POP SI
1010:d42c  5f               POP DI
1010:d42d  c9               LEAVE
1010:d42e  ca0600           RETF 0x6

; ==== code_AppendByte ====
1010:d432  c8080000         ENTER 0x8,0x0
1010:d436  57               PUSH DI
1010:d437  56               PUSH SI
1010:d438  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:d43b  8e4608           MOV ES,word ptr [BP + 0x8]
1010:d43e  268b470a         MOV AX,word ptr ES:[BX + 0xa]
1010:d442  40               INC AX
1010:d443  8946fe           MOV word ptr [BP + -0x2],AX
1010:d446  263b4708         CMP AX,word ptr ES:[BX + 0x8]
1010:d44a  7e79             JLE 0x1010:d4c5
1010:d44c  050f00           ADD AX,0xf
1010:d44f  24f0             AND AL,0xf0
1010:d451  8946f8           MOV word ptr [BP + -0x8],AX
1010:d454  50               PUSH AX
1010:d455  9a76830010       CALLF 0x1000:8376
1010:d45a  83c402           ADD SP,0x2
1010:d45d  8946fa           MOV word ptr [BP + -0x6],AX
1010:d460  8956fc           MOV word ptr [BP + -0x4],DX
1010:d463  0bd0             OR DX,AX
1010:d465  7505             JNZ 0x1010:d46c
1010:d467  33d2             XOR DX,DX
1010:d469  eb5d             JMP 0x1010:d4c8
LAB_1010_d46c:
1010:d46c  c45e06           LES BX,[BP + 0x6]
1010:d46f  6626837f0400     CMP dword ptr ES:[BX + 0x4],0x0
1010:d475  7424             JZ 0x1010:d49b
1010:d477  26837f0a00       CMP word ptr ES:[BX + 0xa],0x0
1010:d47c  7e1d             JLE 0x1010:d49b
1010:d47e  268b4704         MOV AX,word ptr ES:[BX + 0x4]
1010:d482  268b5706         MOV DX,word ptr ES:[BX + 0x6]
1010:d486  268b4f0a         MOV CX,word ptr ES:[BX + 0xa]
1010:d48a  1e               PUSH DS
1010:d48b  8bf0             MOV SI,AX
1010:d48d  8eda             MOV DS,DX
1010:d48f  c47efa           LES DI,[BP + -0x6]
1010:d492  d1e9             SHR CX,0x1
1010:d494  f3a5             MOVSW.REP ES:DI,SI
1010:d496  13c9             ADC CX,CX
1010:d498  f3a4             MOVSB.REP ES:DI,SI
1010:d49a  1f               POP DS
LAB_1010_d49b:
1010:d49b  c45e06           LES BX,[BP + 0x6]
1010:d49e  26837f0800       CMP word ptr ES:[BX + 0x8],0x0
1010:d4a3  7e0d             JLE 0x1010:d4b2
1010:d4a5  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1010:d4aa  9aa4830010       CALLF 0x1000:83a4
1010:d4af  83c404           ADD SP,0x4
LAB_1010_d4b2:
1010:d4b2  668b46fa         MOV EAX,dword ptr [BP + -0x6]
1010:d4b6  c45e06           LES BX,[BP + 0x6]
1010:d4b9  6626894704       MOV dword ptr ES:[BX + 0x4],EAX
1010:d4be  8b46f8           MOV AX,word ptr [BP + -0x8]
1010:d4c1  26894708         MOV word ptr ES:[BX + 0x8],AX
LAB_1010_d4c5:
1010:d4c5  ba0100           MOV DX,0x1
LAB_1010_d4c8:
1010:d4c8  0bd2             OR DX,DX
1010:d4ca  741b             JZ 0x1010:d4e7
1010:d4cc  c45e06           LES BX,[BP + 0x6]
1010:d4cf  268b770a         MOV SI,word ptr ES:[BX + 0xa]
1010:d4d3  26c45f04         LES BX,ES:[BX + 0x4]
1010:d4d7  8d38             LEA DI,[BX + SI]
1010:d4d9  8d760a           LEA SI,[BP + 0xa]
1010:d4dc  a4               MOVSB ES:DI,SI
1010:d4dd  8b46fe           MOV AX,word ptr [BP + -0x2]
1010:d4e0  c45e06           LES BX,[BP + 0x6]
1010:d4e3  2689470a         MOV word ptr ES:[BX + 0xa],AX
LAB_1010_d4e7:
1010:d4e7  8b4606           MOV AX,word ptr [BP + 0x6]
1010:d4ea  8b5608           MOV DX,word ptr [BP + 0x8]
1010:d4ed  5e               POP SI
1010:d4ee  5f               POP DI
1010:d4ef  c9               LEAVE
1010:d4f0  ca0600           RETF 0x6

; ==== code_Assign ====
1010:d4f4  c8080000         ENTER 0x8,0x0
1010:d4f8  57               PUSH DI
1010:d4f9  56               PUSH SI
1010:d4fa  c45e0a           LES BX,[BP + 0xa]
1010:d4fd  268b470a         MOV AX,word ptr ES:[BX + 0xa]
1010:d501  c45e06           LES BX,[BP + 0x6]
1010:d504  26394708         CMP word ptr ES:[BX + 0x8],AX
1010:d508  7d79             JGE 0x1010:d583
1010:d50a  050f00           ADD AX,0xf
1010:d50d  24f0             AND AL,0xf0
1010:d50f  8946f8           MOV word ptr [BP + -0x8],AX
1010:d512  50               PUSH AX
1010:d513  9a76830010       CALLF 0x1000:8376
1010:d518  83c402           ADD SP,0x2
1010:d51b  8946fc           MOV word ptr [BP + -0x4],AX
1010:d51e  8956fe           MOV word ptr [BP + -0x2],DX
1010:d521  0bd0             OR DX,AX
1010:d523  7505             JNZ 0x1010:d52a
1010:d525  33d2             XOR DX,DX
1010:d527  eb5d             JMP 0x1010:d586
LAB_1010_d52a:
1010:d52a  c45e06           LES BX,[BP + 0x6]
1010:d52d  6626837f0400     CMP dword ptr ES:[BX + 0x4],0x0
1010:d533  7424             JZ 0x1010:d559
1010:d535  26837f0a00       CMP word ptr ES:[BX + 0xa],0x0
1010:d53a  7e1d             JLE 0x1010:d559
1010:d53c  268b4704         MOV AX,word ptr ES:[BX + 0x4]
1010:d540  268b5706         MOV DX,word ptr ES:[BX + 0x6]
1010:d544  268b4f0a         MOV CX,word ptr ES:[BX + 0xa]
1010:d548  1e               PUSH DS
1010:d549  8bf0             MOV SI,AX
1010:d54b  8eda             MOV DS,DX
1010:d54d  c47efc           LES DI,[BP + -0x4]
1010:d550  d1e9             SHR CX,0x1
1010:d552  f3a5             MOVSW.REP ES:DI,SI
1010:d554  13c9             ADC CX,CX
1010:d556  f3a4             MOVSB.REP ES:DI,SI
1010:d558  1f               POP DS
LAB_1010_d559:
1010:d559  c45e06           LES BX,[BP + 0x6]
1010:d55c  26837f0800       CMP word ptr ES:[BX + 0x8],0x0
1010:d561  7e0d             JLE 0x1010:d570
1010:d563  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1010:d568  9aa4830010       CALLF 0x1000:83a4
1010:d56d  83c404           ADD SP,0x4
LAB_1010_d570:
1010:d570  668b46fc         MOV EAX,dword ptr [BP + -0x4]
1010:d574  c45e06           LES BX,[BP + 0x6]
1010:d577  6626894704       MOV dword ptr ES:[BX + 0x4],EAX
1010:d57c  8b46f8           MOV AX,word ptr [BP + -0x8]
1010:d57f  26894708         MOV word ptr ES:[BX + 0x8],AX
LAB_1010_d583:
1010:d583  ba0100           MOV DX,0x1
LAB_1010_d586:
1010:d586  0bd2             OR DX,DX
1010:d588  7455             JZ 0x1010:d5df
1010:d58a  c45e0a           LES BX,[BP + 0xa]
1010:d58d  6626837f0400     CMP dword ptr ES:[BX + 0x4],0x0
1010:d593  7441             JZ 0x1010:d5d6
1010:d595  26837f0a00       CMP word ptr ES:[BX + 0xa],0x0
1010:d59a  7e3a             JLE 0x1010:d5d6
1010:d59c  c45e06           LES BX,[BP + 0x6]
1010:d59f  268b4704         MOV AX,word ptr ES:[BX + 0x4]
1010:d5a3  268b5706         MOV DX,word ptr ES:[BX + 0x6]
1010:d5a7  c45e0a           LES BX,[BP + 0xa]
1010:d5aa  268b7704         MOV SI,word ptr ES:[BX + 0x4]
1010:d5ae  268b7f06         MOV DI,word ptr ES:[BX + 0x6]
1010:d5b2  268b4f0a         MOV CX,word ptr ES:[BX + 0xa]
1010:d5b6  1e               PUSH DS
1010:d5b7  57               PUSH DI
1010:d5b8  8bf8             MOV DI,AX
1010:d5ba  8ec2             MOV ES,DX
1010:d5bc  1f               POP DS
1010:d5bd  d1e9             SHR CX,0x1
1010:d5bf  f3a5             MOVSW.REP ES:DI,SI
1010:d5c1  13c9             ADC CX,CX
1010:d5c3  f3a4             MOVSB.REP ES:DI,SI
1010:d5c5  1f               POP DS
1010:d5c6  c45e0a           LES BX,[BP + 0xa]
1010:d5c9  268b470a         MOV AX,word ptr ES:[BX + 0xa]
1010:d5cd  c45e06           LES BX,[BP + 0x6]
1010:d5d0  2689470a         MOV word ptr ES:[BX + 0xa],AX
1010:d5d4  eb09             JMP 0x1010:d5df
LAB_1010_d5d6:
1010:d5d6  c45e06           LES BX,[BP + 0x6]
1010:d5d9  26c7470a0000     MOV word ptr ES:[BX + 0xa],0x0
LAB_1010_d5df:
1010:d5df  c45e06           LES BX,[BP + 0x6]
1010:d5e2  26c7470c0000     MOV word ptr ES:[BX + 0xc],0x0
1010:d5e8  8bc3             MOV AX,BX
1010:d5ea  8cc2             MOV DX,ES
1010:d5ec  5e               POP SI
1010:d5ed  5f               POP DI
1010:d5ee  c9               LEAVE
1010:d5ef  ca0800           RETF 0x8

; ==== code_SetBytes ====
1010:d5f2  c8060000         ENTER 0x6,0x0
1010:d5f6  57               PUSH DI
1010:d5f7  56               PUSH SI
1010:d5f8  8b460e           MOV AX,word ptr [BP + 0xe]
1010:d5fb  0b460c           OR AX,word ptr [BP + 0xc]
1010:d5fe  0f84c400         JZ 0x1010:d6c6
1010:d602  837e0a00         CMP word ptr [BP + 0xa],0x0
1010:d606  0f8ebc00         JLE 0x1010:d6c6
1010:d60a  8b460a           MOV AX,word ptr [BP + 0xa]
1010:d60d  c45e06           LES BX,[BP + 0x6]
1010:d610  26394708         CMP word ptr ES:[BX + 0x8],AX
1010:d614  7d79             JGE 0x1010:d68f
1010:d616  050f00           ADD AX,0xf
1010:d619  24f0             AND AL,0xf0
1010:d61b  8946fa           MOV word ptr [BP + -0x6],AX
1010:d61e  50               PUSH AX
1010:d61f  9a76830010       CALLF 0x1000:8376
1010:d624  83c402           ADD SP,0x2
1010:d627  8946fc           MOV word ptr [BP + -0x4],AX
1010:d62a  8956fe           MOV word ptr [BP + -0x2],DX
1010:d62d  0bd0             OR DX,AX
1010:d62f  7505             JNZ 0x1010:d636
1010:d631  33d2             XOR DX,DX
1010:d633  eb5d             JMP 0x1010:d692
LAB_1010_d636:
1010:d636  c45e06           LES BX,[BP + 0x6]
1010:d639  6626837f0400     CMP dword ptr ES:[BX + 0x4],0x0
1010:d63f  7424             JZ 0x1010:d665
1010:d641  26837f0a00       CMP word ptr ES:[BX + 0xa],0x0
1010:d646  7e1d             JLE 0x1010:d665
1010:d648  268b4704         MOV AX,word ptr ES:[BX + 0x4]
1010:d64c  268b5706         MOV DX,word ptr ES:[BX + 0x6]
1010:d650  268b4f0a         MOV CX,word ptr ES:[BX + 0xa]
1010:d654  1e               PUSH DS
1010:d655  8bf0             MOV SI,AX
1010:d657  8eda             MOV DS,DX
1010:d659  c47efc           LES DI,[BP + -0x4]
1010:d65c  d1e9             SHR CX,0x1
1010:d65e  f3a5             MOVSW.REP ES:DI,SI
1010:d660  13c9             ADC CX,CX
1010:d662  f3a4             MOVSB.REP ES:DI,SI
1010:d664  1f               POP DS
LAB_1010_d665:
1010:d665  c45e06           LES BX,[BP + 0x6]
1010:d668  26837f0800       CMP word ptr ES:[BX + 0x8],0x0
1010:d66d  7e0d             JLE 0x1010:d67c
1010:d66f  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1010:d674  9aa4830010       CALLF 0x1000:83a4
1010:d679  83c404           ADD SP,0x4
LAB_1010_d67c:
1010:d67c  668b46fc         MOV EAX,dword ptr [BP + -0x4]
1010:d680  c45e06           LES BX,[BP + 0x6]
1010:d683  6626894704       MOV dword ptr ES:[BX + 0x4],EAX
1010:d688  8b46fa           MOV AX,word ptr [BP + -0x6]
1010:d68b  26894708         MOV word ptr ES:[BX + 0x8],AX
LAB_1010_d68f:
1010:d68f  ba0100           MOV DX,0x1
LAB_1010_d692:
1010:d692  0bd2             OR DX,DX
1010:d694  7439             JZ 0x1010:d6cf
1010:d696  c45e06           LES BX,[BP + 0x6]
1010:d699  268b4704         MOV AX,word ptr ES:[BX + 0x4]
1010:d69d  268b5706         MOV DX,word ptr ES:[BX + 0x6]
1010:d6a1  8b760c           MOV SI,word ptr [BP + 0xc]
1010:d6a4  8b7e0e           MOV DI,word ptr [BP + 0xe]
1010:d6a7  8b4e0a           MOV CX,word ptr [BP + 0xa]
1010:d6aa  1e               PUSH DS
1010:d6ab  57               PUSH DI
1010:d6ac  8bf8             MOV DI,AX
1010:d6ae  8ec2             MOV ES,DX
1010:d6b0  1f               POP DS
1010:d6b1  d1e9             SHR CX,0x1
1010:d6b3  f3a5             MOVSW.REP ES:DI,SI
1010:d6b5  13c9             ADC CX,CX
1010:d6b7  f3a4             MOVSB.REP ES:DI,SI
1010:d6b9  1f               POP DS
1010:d6ba  8b460a           MOV AX,word ptr [BP + 0xa]
1010:d6bd  c45e06           LES BX,[BP + 0x6]
1010:d6c0  2689470a         MOV word ptr ES:[BX + 0xa],AX
1010:d6c4  eb09             JMP 0x1010:d6cf
LAB_1010_d6c6:
1010:d6c6  c45e06           LES BX,[BP + 0x6]
1010:d6c9  26c7470a0000     MOV word ptr ES:[BX + 0xa],0x0
LAB_1010_d6cf:
1010:d6cf  c45e06           LES BX,[BP + 0x6]
1010:d6d2  26c7470c0000     MOV word ptr ES:[BX + 0xc],0x0
1010:d6d8  5e               POP SI
1010:d6d9  5f               POP DI
1010:d6da  c9               LEAVE
1010:d6db  ca0a00           RETF 0xa

; ==== code_Reset ====
1010:d6de  55               PUSH BP
1010:d6df  8bec             MOV BP,SP
1010:d6e1  c45e06           LES BX,[BP + 0x6]
1010:d6e4  33c0             XOR AX,AX
1010:d6e6  2689470a         MOV word ptr ES:[BX + 0xa],AX
1010:d6ea  2689470c         MOV word ptr ES:[BX + 0xc],AX
1010:d6ee  c9               LEAVE
1010:d6ef  ca0400           RETF 0x4

; ==== code_CurrentPtr ====
1010:d6f2  55               PUSH BP
1010:d6f3  8bec             MOV BP,SP
1010:d6f5  c45e06           LES BX,[BP + 0x6]
1010:d6f8  268b4704         MOV AX,word ptr ES:[BX + 0x4]
1010:d6fc  268b5706         MOV DX,word ptr ES:[BX + 0x6]
1010:d700  2603470c         ADD AX,word ptr ES:[BX + 0xc]
1010:d704  c9               LEAVE
1010:d705  ca0400           RETF 0x4

; ==== code_ReadByte ====
1010:d708  55               PUSH BP
1010:d709  8bec             MOV BP,SP
1010:d70b  57               PUSH DI
1010:d70c  56               PUSH SI
1010:d70d  8b7e0a           MOV DI,word ptr [BP + 0xa]
1010:d710  8b7606           MOV SI,word ptr [BP + 0x6]
1010:d713  8e460c           MOV ES,word ptr [BP + 0xc]
1010:d716  26c60500         MOV byte ptr ES:[DI],0x0
1010:d71a  8e4608           MOV ES,word ptr [BP + 0x8]
1010:d71d  268b440c         MOV AX,word ptr ES:[SI + 0xc]
1010:d721  2639440a         CMP word ptr ES:[SI + 0xa],AX
1010:d725  7e3d             JLE 0x1010:d764
1010:d727  26837c0a00       CMP word ptr ES:[SI + 0xa],0x0
1010:d72c  7436             JZ 0x1010:d764
1010:d72e  0bc0             OR AX,AX
1010:d730  7c32             JL 0x1010:d764
1010:d732  26c45c04         LES BX,ES:[SI + 0x4]
1010:d736  8cc0             MOV AX,ES
1010:d738  8e4608           MOV ES,word ptr [BP + 0x8]
1010:d73b  268b4c0c         MOV CX,word ptr ES:[SI + 0xc]
1010:d73f  8cc2             MOV DX,ES
1010:d741  03d9             ADD BX,CX
1010:d743  8ec0             MOV ES,AX
1010:d745  268a07           MOV AL,byte ptr ES:[BX]
1010:d748  8e460c           MOV ES,word ptr [BP + 0xc]
1010:d74b  268805           MOV byte ptr ES:[DI],AL
1010:d74e  8ec2             MOV ES,DX
1010:d750  26ff440c         INC word ptr ES:[SI + 0xc]
1010:d754  8e460c           MOV ES,word ptr [BP + 0xc]
1010:d757  268a05           MOV AL,byte ptr ES:[DI]
1010:d75a  258000           AND AX,0x80
1010:d75d  5e               POP SI
1010:d75e  5f               POP DI
1010:d75f  c9               LEAVE
1010:d760  ca0800           RETF 0x8
LAB_1010_d764:
1010:d764  33c0             XOR AX,AX
1010:d766  5e               POP SI
1010:d767  5f               POP DI
1010:d768  c9               LEAVE
1010:d769  ca0800           RETF 0x8

; ==== code_ReadWordB ====
1010:d76c  55               PUSH BP
1010:d76d  8bec             MOV BP,SP
1010:d76f  56               PUSH SI
1010:d770  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:d773  8e4608           MOV ES,word ptr [BP + 0x8]
1010:d776  268b470a         MOV AX,word ptr ES:[BX + 0xa]
1010:d77a  2d0200           SUB AX,0x2
1010:d77d  263b470c         CMP AX,word ptr ES:[BX + 0xc]
1010:d781  7c39             JL 0x1010:d7bc
1010:d783  26837f0a00       CMP word ptr ES:[BX + 0xa],0x0
1010:d788  7432             JZ 0x1010:d7bc
1010:d78a  26837f0c00       CMP word ptr ES:[BX + 0xc],0x0
1010:d78f  7c2b             JL 0x1010:d7bc
1010:d791  26c47704         LES SI,ES:[BX + 0x4]
1010:d795  8cc0             MOV AX,ES
1010:d797  8e4608           MOV ES,word ptr [BP + 0x8]
1010:d79a  268b4f0c         MOV CX,word ptr ES:[BX + 0xc]
1010:d79e  8cc2             MOV DX,ES
1010:d7a0  03f1             ADD SI,CX
1010:d7a2  8ec0             MOV ES,AX
1010:d7a4  268b04           MOV AX,word ptr ES:[SI]
1010:d7a7  c4760a           LES SI,[BP + 0xa]
1010:d7aa  268904           MOV word ptr ES:[SI],AX
1010:d7ad  8ec2             MOV ES,DX
1010:d7af  2683470c02       ADD word ptr ES:[BX + 0xc],0x2
1010:d7b4  b80100           MOV AX,0x1
1010:d7b7  5e               POP SI
1010:d7b8  c9               LEAVE
1010:d7b9  ca0800           RETF 0x8
LAB_1010_d7bc:
1010:d7bc  33c0             XOR AX,AX
1010:d7be  5e               POP SI
1010:d7bf  c9               LEAVE
1010:d7c0  ca0800           RETF 0x8

; ==== code_ReadWordC ====
1010:d7c4  55               PUSH BP
1010:d7c5  8bec             MOV BP,SP
1010:d7c7  56               PUSH SI
1010:d7c8  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:d7cb  8e4608           MOV ES,word ptr [BP + 0x8]
1010:d7ce  268b470a         MOV AX,word ptr ES:[BX + 0xa]
1010:d7d2  2d0200           SUB AX,0x2
1010:d7d5  263b470c         CMP AX,word ptr ES:[BX + 0xc]
1010:d7d9  7c39             JL 0x1010:d814
1010:d7db  26837f0a00       CMP word ptr ES:[BX + 0xa],0x0
1010:d7e0  7432             JZ 0x1010:d814
1010:d7e2  26837f0c00       CMP word ptr ES:[BX + 0xc],0x0
1010:d7e7  7c2b             JL 0x1010:d814
1010:d7e9  26c47704         LES SI,ES:[BX + 0x4]
1010:d7ed  8cc0             MOV AX,ES
1010:d7ef  8e4608           MOV ES,word ptr [BP + 0x8]
1010:d7f2  268b4f0c         MOV CX,word ptr ES:[BX + 0xc]
1010:d7f6  8cc2             MOV DX,ES
1010:d7f8  03f1             ADD SI,CX
1010:d7fa  8ec0             MOV ES,AX
1010:d7fc  268b04           MOV AX,word ptr ES:[SI]
1010:d7ff  c4760a           LES SI,[BP + 0xa]
1010:d802  268904           MOV word ptr ES:[SI],AX
1010:d805  8ec2             MOV ES,DX
1010:d807  2683470c02       ADD word ptr ES:[BX + 0xc],0x2
1010:d80c  b80100           MOV AX,0x1
1010:d80f  5e               POP SI
1010:d810  c9               LEAVE
1010:d811  ca0800           RETF 0x8
LAB_1010_d814:
1010:d814  33c0             XOR AX,AX
1010:d816  5e               POP SI
1010:d817  c9               LEAVE
1010:d818  ca0800           RETF 0x8

; ==== code_ReadWordA ====
1010:d81c  55               PUSH BP
1010:d81d  8bec             MOV BP,SP
1010:d81f  56               PUSH SI
1010:d820  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:d823  8e4608           MOV ES,word ptr [BP + 0x8]
1010:d826  268b470a         MOV AX,word ptr ES:[BX + 0xa]
1010:d82a  2d0200           SUB AX,0x2
1010:d82d  263b470c         CMP AX,word ptr ES:[BX + 0xc]
1010:d831  7c39             JL 0x1010:d86c
1010:d833  26837f0a00       CMP word ptr ES:[BX + 0xa],0x0
1010:d838  7432             JZ 0x1010:d86c
1010:d83a  26837f0c00       CMP word ptr ES:[BX + 0xc],0x0
1010:d83f  7c2b             JL 0x1010:d86c
1010:d841  26c47704         LES SI,ES:[BX + 0x4]
1010:d845  8cc0             MOV AX,ES
1010:d847  8e4608           MOV ES,word ptr [BP + 0x8]
1010:d84a  268b4f0c         MOV CX,word ptr ES:[BX + 0xc]
1010:d84e  8cc2             MOV DX,ES
1010:d850  03f1             ADD SI,CX
1010:d852  8ec0             MOV ES,AX
1010:d854  268b04           MOV AX,word ptr ES:[SI]
1010:d857  c4760a           LES SI,[BP + 0xa]
1010:d85a  268904           MOV word ptr ES:[SI],AX
1010:d85d  8ec2             MOV ES,DX
1010:d85f  2683470c02       ADD word ptr ES:[BX + 0xc],0x2
1010:d864  b80100           MOV AX,0x1
1010:d867  5e               POP SI
1010:d868  c9               LEAVE
1010:d869  ca0800           RETF 0x8
LAB_1010_d86c:
1010:d86c  33c0             XOR AX,AX
1010:d86e  5e               POP SI
1010:d86f  c9               LEAVE
1010:d870  ca0800           RETF 0x8

; ==== code_Tell ====
1010:d874  55               PUSH BP
1010:d875  8bec             MOV BP,SP
1010:d877  c45e06           LES BX,[BP + 0x6]
1010:d87a  268b470c         MOV AX,word ptr ES:[BX + 0xc]
1010:d87e  c9               LEAVE
1010:d87f  ca0400           RETF 0x4

; ==== code_Length ====
1010:d882  55               PUSH BP
1010:d883  8bec             MOV BP,SP
1010:d885  c45e06           LES BX,[BP + 0x6]
1010:d888  268b470a         MOV AX,word ptr ES:[BX + 0xa]
1010:d88c  c9               LEAVE
1010:d88d  ca0400           RETF 0x4

; ==== code_Skip ====
1010:d890  55               PUSH BP
1010:d891  8bec             MOV BP,SP
1010:d893  c45e06           LES BX,[BP + 0x6]
1010:d896  8b460a           MOV AX,word ptr [BP + 0xa]
1010:d899  2601470c         ADD word ptr ES:[BX + 0xc],AX
1010:d89d  790b             JNS 0x1010:d8aa
1010:d89f  26c7470c0000     MOV word ptr ES:[BX + 0xc],0x0
1010:d8a5  c9               LEAVE
1010:d8a6  ca0600           RETF 0x6
LAB_1010_d8aa:
1010:d8aa  268b4f0a         MOV CX,word ptr ES:[BX + 0xa]
1010:d8ae  26394f0c         CMP word ptr ES:[BX + 0xc],CX
1010:d8b2  7e04             JLE 0x1010:d8b8
1010:d8b4  26894f0c         MOV word ptr ES:[BX + 0xc],CX
LAB_1010_d8b8:
1010:d8b8  c9               LEAVE
1010:d8b9  ca0600           RETF 0x6

; ==== code_Seek ====
1010:d8bc  55               PUSH BP
1010:d8bd  8bec             MOV BP,SP
1010:d8bf  57               PUSH DI
1010:d8c0  c45e06           LES BX,[BP + 0x6]
1010:d8c3  8b7e0a           MOV DI,word ptr [BP + 0xa]
1010:d8c6  0bff             OR DI,DI
1010:d8c8  7d0c             JGE 0x1010:d8d6
1010:d8ca  26c7470c0000     MOV word ptr ES:[BX + 0xc],0x0
1010:d8d0  5f               POP DI
1010:d8d1  c9               LEAVE
1010:d8d2  ca0600           RETF 0x6
LAB_1010_d8d6:
1010:d8d6  268b4f0a         MOV CX,word ptr ES:[BX + 0xa]
1010:d8da  26897f0c         MOV word ptr ES:[BX + 0xc],DI
1010:d8de  3bcf             CMP CX,DI
1010:d8e0  7d04             JGE 0x1010:d8e6
1010:d8e2  26894f0c         MOV word ptr ES:[BX + 0xc],CX
LAB_1010_d8e6:
1010:d8e6  5f               POP DI
1010:d8e7  c9               LEAVE
1010:d8e8  ca0600           RETF 0x6

; ==== code_SetLength ====
1010:d8ec  55               PUSH BP
1010:d8ed  8bec             MOV BP,SP
1010:d8ef  c45e06           LES BX,[BP + 0x6]
1010:d8f2  8b460a           MOV AX,word ptr [BP + 0xa]
1010:d8f5  2689470a         MOV word ptr ES:[BX + 0xa],AX
1010:d8f9  0bc0             OR AX,AX
1010:d8fb  7d06             JGE 0x1010:d903
1010:d8fd  26c7470a0000     MOV word ptr ES:[BX + 0xa],0x0
LAB_1010_d903:
1010:d903  c9               LEAVE
1010:d904  ca0600           RETF 0x6

; ==== code_WriteToStream ====
1010:d908  c8020000         ENTER 0x2,0x0
1010:d90c  57               PUSH DI
1010:d90d  56               PUSH SI
1010:d90e  8b7e0a           MOV DI,word ptr [BP + 0xa]
1010:d911  8b7606           MOV SI,word ptr [BP + 0x6]
1010:d914  8e4608           MOV ES,word ptr [BP + 0x8]
1010:d917  268b440a         MOV AX,word ptr ES:[SI + 0xa]
1010:d91b  8946fe           MOV word ptr [BP + -0x2],AX
1010:d91e  8d46fe           LEA AX,[BP + -0x2]
1010:d921  16               PUSH SS
1010:d922  50               PUSH AX
1010:d923  6a02             PUSH 0x2
1010:d925  ff760c           PUSH word ptr [BP + 0xc]
1010:d928  57               PUSH DI
1010:d929  9a461a0010       CALLF 0x1000:1a46
1010:d92e  8e4608           MOV ES,word ptr [BP + 0x8]
1010:d931  268b4406         MOV AX,word ptr ES:[SI + 0x6]
1010:d935  260b4404         OR AX,word ptr ES:[SI + 0x4]
1010:d939  7419             JZ 0x1010:d954
1010:d93b  26837c0a00       CMP word ptr ES:[SI + 0xa],0x0
1010:d940  7e12             JLE 0x1010:d954
1010:d942  6626ff7404       PUSH dword ptr ES:[SI + 0x4]
1010:d947  26ff740a         PUSH word ptr ES:[SI + 0xa]
1010:d94b  ff760c           PUSH word ptr [BP + 0xc]
1010:d94e  57               PUSH DI
1010:d94f  9a461a0010       CALLF 0x1000:1a46
LAB_1010_d954:
1010:d954  5e               POP SI
1010:d955  5f               POP DI
1010:d956  c9               LEAVE
1010:d957  ca0800           RETF 0x8

; ==== code_ReadFromStream ====
1010:d95a  c80a0000         ENTER 0xa,0x0
1010:d95e  57               PUSH DI
1010:d95f  56               PUSH SI
1010:d960  c45e06           LES BX,[BP + 0x6]
1010:d963  26837f0800       CMP word ptr ES:[BX + 0x8],0x0
1010:d968  7e1c             JLE 0x1010:d986
1010:d96a  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1010:d96f  9aa4830010       CALLF 0x1000:83a4
1010:d974  83c404           ADD SP,0x4
1010:d977  c45e06           LES BX,[BP + 0x6]
1010:d97a  662bc0           SUB EAX,EAX
1010:d97d  6626894704       MOV dword ptr ES:[BX + 0x4],EAX
1010:d982  26894708         MOV word ptr ES:[BX + 0x8],AX
LAB_1010_d986:
1010:d986  33c0             XOR AX,AX
1010:d988  c45e06           LES BX,[BP + 0x6]
1010:d98b  2689470a         MOV word ptr ES:[BX + 0xa],AX
1010:d98f  2689470c         MOV word ptr ES:[BX + 0xc],AX
1010:d993  8d46f6           LEA AX,[BP + -0xa]
1010:d996  16               PUSH SS
1010:d997  50               PUSH AX
1010:d998  6a02             PUSH 0x2
1010:d99a  66ff760a         PUSH dword ptr [BP + 0xa]
1010:d99e  9a04180010       CALLF 0x1000:1804
1010:d9a3  8b46f6           MOV AX,word ptr [BP + -0xa]
1010:d9a6  8946fe           MOV word ptr [BP + -0x2],AX
1010:d9a9  c45e06           LES BX,[BP + 0x6]
1010:d9ac  26394708         CMP word ptr ES:[BX + 0x8],AX
1010:d9b0  7d79             JGE 0x1010:da2b
1010:d9b2  050f00           ADD AX,0xf
1010:d9b5  24f0             AND AL,0xf0
1010:d9b7  8946f8           MOV word ptr [BP + -0x8],AX
1010:d9ba  50               PUSH AX
1010:d9bb  9a76830010       CALLF 0x1000:8376
1010:d9c0  83c402           ADD SP,0x2
1010:d9c3  8946fa           MOV word ptr [BP + -0x6],AX
1010:d9c6  8956fc           MOV word ptr [BP + -0x4],DX
1010:d9c9  0bd0             OR DX,AX
1010:d9cb  7505             JNZ 0x1010:d9d2
1010:d9cd  33d2             XOR DX,DX
1010:d9cf  eb5d             JMP 0x1010:da2e
LAB_1010_d9d2:
1010:d9d2  c45e06           LES BX,[BP + 0x6]
1010:d9d5  6626837f0400     CMP dword ptr ES:[BX + 0x4],0x0
1010:d9db  7424             JZ 0x1010:da01
1010:d9dd  26837f0a00       CMP word ptr ES:[BX + 0xa],0x0
1010:d9e2  7e1d             JLE 0x1010:da01
1010:d9e4  268b4704         MOV AX,word ptr ES:[BX + 0x4]
1010:d9e8  268b5706         MOV DX,word ptr ES:[BX + 0x6]
1010:d9ec  268b4f0a         MOV CX,word ptr ES:[BX + 0xa]
1010:d9f0  1e               PUSH DS
1010:d9f1  8bf0             MOV SI,AX
1010:d9f3  8eda             MOV DS,DX
1010:d9f5  c47efa           LES DI,[BP + -0x6]
1010:d9f8  d1e9             SHR CX,0x1
1010:d9fa  f3a5             MOVSW.REP ES:DI,SI
1010:d9fc  13c9             ADC CX,CX
1010:d9fe  f3a4             MOVSB.REP ES:DI,SI
1010:da00  1f               POP DS
LAB_1010_da01:
1010:da01  c45e06           LES BX,[BP + 0x6]
1010:da04  26837f0800       CMP word ptr ES:[BX + 0x8],0x0
1010:da09  7e0d             JLE 0x1010:da18
1010:da0b  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1010:da10  9aa4830010       CALLF 0x1000:83a4
1010:da15  83c404           ADD SP,0x4
LAB_1010_da18:
1010:da18  668b46fa         MOV EAX,dword ptr [BP + -0x6]
1010:da1c  c45e06           LES BX,[BP + 0x6]
1010:da1f  6626894704       MOV dword ptr ES:[BX + 0x4],EAX
1010:da24  8b46f8           MOV AX,word ptr [BP + -0x8]
1010:da27  26894708         MOV word ptr ES:[BX + 0x8],AX
LAB_1010_da2b:
1010:da2b  ba0100           MOV DX,0x1
LAB_1010_da2e:
1010:da2e  0bd2             OR DX,DX
1010:da30  7424             JZ 0x1010:da56
1010:da32  837ef600         CMP word ptr [BP + -0xa],0x0
1010:da36  7e14             JLE 0x1010:da4c
1010:da38  c45e06           LES BX,[BP + 0x6]
1010:da3b  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1010:da40  ff76f6           PUSH word ptr [BP + -0xa]
1010:da43  66ff760a         PUSH dword ptr [BP + 0xa]
1010:da47  9a04180010       CALLF 0x1000:1804
LAB_1010_da4c:
1010:da4c  8b46f6           MOV AX,word ptr [BP + -0xa]
1010:da4f  c45e06           LES BX,[BP + 0x6]
1010:da52  2689470a         MOV word ptr ES:[BX + 0xa],AX
LAB_1010_da56:
1010:da56  5e               POP SI
1010:da57  5f               POP DI
1010:da58  c9               LEAVE
1010:da59  ca0800           RETF 0x8

; ==== Code_DeletingDtor ====
1010:da5c  55               PUSH BP
1010:da5d  8bec             MOV BP,SP
1010:da5f  56               PUSH SI
1010:da60  c47606           LES SI,[BP + 0x6]
1010:da63  26c704b0da       MOV word ptr ES:[SI],0xdab0
1010:da68  26c744021010     MOV word ptr ES:[SI + 0x2],0x1010
1010:da6e  26837c0800       CMP word ptr ES:[SI + 0x8],0x0
1010:da73  7e10             JLE 0x1010:da85
1010:da75  8e4608           MOV ES,word ptr [BP + 0x8]
1010:da78  6626ff7404       PUSH dword ptr ES:[SI + 0x4]
1010:da7d  9aa4830010       CALLF 0x1000:83a4
1010:da82  83c404           ADD SP,0x4
LAB_1010_da85:
1010:da85  8e4608           MOV ES,word ptr [BP + 0x8]
1010:da88  26c704122d       MOV word ptr ES:[SI],0x2d12
1010:da8d  26c744021010     MOV word ptr ES:[SI + 0x2],0x1010
1010:da93  f6460a01         TEST byte ptr [BP + 0xa],0x1
1010:da97  740c             JZ 0x1010:daa5
1010:da99  ff7608           PUSH word ptr [BP + 0x8]
1010:da9c  56               PUSH SI
1010:da9d  9aa4830010       CALLF 0x1000:83a4
1010:daa2  83c404           ADD SP,0x4
LAB_1010_daa5:
1010:daa5  8bc6             MOV AX,SI
1010:daa7  8b5608           MOV DX,word ptr [BP + 0x8]
1010:daaa  5e               POP SI
1010:daab  c9               LEAVE
1010:daac  ca0600           RETF 0x6

; ==== rect_Subtract ====
1010:dab4  55               PUSH BP
1010:dab5  8bec             MOV BP,SP
1010:dab7  57               PUSH DI
1010:dab8  56               PUSH SI
1010:dab9  c45e0e           LES BX,[BP + 0xe]
1010:dabc  c57e0a           LDS DI,[BP + 0xa]
1010:dabf  8b05             MOV AX,word ptr [DI]
1010:dac1  263907           CMP word ptr ES:[BX],AX
1010:dac4  7f2e             JG 0x1010:daf4
1010:dac6  8b4504           MOV AX,word ptr [DI + 0x4]
1010:dac9  26394704         CMP word ptr ES:[BX + 0x4],AX
1010:dacd  7c25             JL 0x1010:daf4
1010:dacf  8b4502           MOV AX,word ptr [DI + 0x2]
1010:dad2  26394702         CMP word ptr ES:[BX + 0x2],AX
1010:dad6  7f1c             JG 0x1010:daf4
1010:dad8  8b4506           MOV AX,word ptr [DI + 0x6]
1010:dadb  26394706         CMP word ptr ES:[BX + 0x6],AX
1010:dadf  7c13             JL 0x1010:daf4
1010:dae1  c55e06           LDS BX,[BP + 0x6]
1010:dae4  33c0             XOR AX,AX
1010:dae6  894706           MOV word ptr [BX + 0x6],AX
1010:dae9  894702           MOV word ptr [BX + 0x2],AX
1010:daec  894704           MOV word ptr [BX + 0x4],AX
1010:daef  8907             MOV word ptr [BX],AX
1010:daf1  e9e800           JMP 0x1010:dbdc
LAB_1010_daf4:
1010:daf4  8b4e06           MOV CX,word ptr [BP + 0x6]
1010:daf7  8e5e0c           MOV DS,word ptr [BP + 0xc]
1010:dafa  8b05             MOV AX,word ptr [DI]
1010:dafc  8bf1             MOV SI,CX
1010:dafe  8e5e08           MOV DS,word ptr [BP + 0x8]
1010:db01  8904             MOV word ptr [SI],AX
1010:db03  8e5e0c           MOV DS,word ptr [BP + 0xc]
1010:db06  8b4504           MOV AX,word ptr [DI + 0x4]
1010:db09  8e5e08           MOV DS,word ptr [BP + 0x8]
1010:db0c  894404           MOV word ptr [SI + 0x4],AX
1010:db0f  8e5e0c           MOV DS,word ptr [BP + 0xc]
1010:db12  8b4502           MOV AX,word ptr [DI + 0x2]
1010:db15  8e5e08           MOV DS,word ptr [BP + 0x8]
1010:db18  894402           MOV word ptr [SI + 0x2],AX
1010:db1b  8e5e0c           MOV DS,word ptr [BP + 0xc]
1010:db1e  8b4506           MOV AX,word ptr [DI + 0x6]
1010:db21  8e5e08           MOV DS,word ptr [BP + 0x8]
1010:db24  894406           MOV word ptr [SI + 0x6],AX
1010:db27  268b07           MOV AX,word ptr ES:[BX]
1010:db2a  8e5e0c           MOV DS,word ptr [BP + 0xc]
1010:db2d  3905             CMP word ptr [DI],AX
1010:db2f  7c41             JL 0x1010:db72
1010:db31  268b4704         MOV AX,word ptr ES:[BX + 0x4]
1010:db35  394504           CMP word ptr [DI + 0x4],AX
1010:db38  7f38             JG 0x1010:db72
1010:db3a  268b4702         MOV AX,word ptr ES:[BX + 0x2]
1010:db3e  394502           CMP word ptr [DI + 0x2],AX
1010:db41  7c11             JL 0x1010:db54
1010:db43  268b4706         MOV AX,word ptr ES:[BX + 0x6]
1010:db47  394502           CMP word ptr [DI + 0x2],AX
1010:db4a  7d08             JGE 0x1010:db54
1010:db4c  8e5e08           MOV DS,word ptr [BP + 0x8]
1010:db4f  894402           MOV word ptr [SI + 0x2],AX
1010:db52  eb68             JMP 0x1010:dbbc
LAB_1010_db54:
1010:db54  268b4706         MOV AX,word ptr ES:[BX + 0x6]
1010:db58  8e5e0c           MOV DS,word ptr [BP + 0xc]
1010:db5b  394506           CMP word ptr [DI + 0x6],AX
1010:db5e  7f5c             JG 0x1010:dbbc
1010:db60  268b4702         MOV AX,word ptr ES:[BX + 0x2]
1010:db64  394506           CMP word ptr [DI + 0x6],AX
1010:db67  7e53             JLE 0x1010:dbbc
1010:db69  8e5e08           MOV DS,word ptr [BP + 0x8]
1010:db6c  894406           MOV word ptr [SI + 0x6],AX
1010:db6f  eb4b             JMP 0x1010:dbbc
LAB_1010_db72:
1010:db72  268b4702         MOV AX,word ptr ES:[BX + 0x2]
1010:db76  8e5e0c           MOV DS,word ptr [BP + 0xc]
1010:db79  394502           CMP word ptr [DI + 0x2],AX
1010:db7c  7c3e             JL 0x1010:dbbc
1010:db7e  268b4706         MOV AX,word ptr ES:[BX + 0x6]
1010:db82  394506           CMP word ptr [DI + 0x6],AX
1010:db85  7f35             JG 0x1010:dbbc
1010:db87  268b07           MOV AX,word ptr ES:[BX]
1010:db8a  3905             CMP word ptr [DI],AX
1010:db8c  7c14             JL 0x1010:dba2
1010:db8e  8b05             MOV AX,word ptr [DI]
1010:db90  26394704         CMP word ptr ES:[BX + 0x4],AX
1010:db94  7e0c             JLE 0x1010:dba2
1010:db96  268b4704         MOV AX,word ptr ES:[BX + 0x4]
1010:db9a  8e5e08           MOV DS,word ptr [BP + 0x8]
1010:db9d  8904             MOV word ptr [SI],AX
1010:db9f  eb1b             JMP 0x1010:dbbc
LAB_1010_dba2:
1010:dba2  268b4704         MOV AX,word ptr ES:[BX + 0x4]
1010:dba6  8e5e0c           MOV DS,word ptr [BP + 0xc]
1010:dba9  394504           CMP word ptr [DI + 0x4],AX
1010:dbac  7f0e             JG 0x1010:dbbc
1010:dbae  268b07           MOV AX,word ptr ES:[BX]
1010:dbb1  394504           CMP word ptr [DI + 0x4],AX
1010:dbb4  7e06             JLE 0x1010:dbbc
1010:dbb6  8e5e08           MOV DS,word ptr [BP + 0x8]
1010:dbb9  894404           MOV word ptr [SI + 0x4],AX
LAB_1010_dbbc:
1010:dbbc  8bd9             MOV BX,CX
1010:dbbe  8e4608           MOV ES,word ptr [BP + 0x8]
1010:dbc1  268b07           MOV AX,word ptr ES:[BX]
1010:dbc4  26394704         CMP word ptr ES:[BX + 0x4],AX
1010:dbc8  7e10             JLE 0x1010:dbda
1010:dbca  268b4706         MOV AX,word ptr ES:[BX + 0x6]
1010:dbce  26394702         CMP word ptr ES:[BX + 0x2],AX
1010:dbd2  7d06             JGE 0x1010:dbda
1010:dbd4  b80100           MOV AX,0x1
1010:dbd7  eb03             JMP 0x1010:dbdc
LAB_1010_dbda:
1010:dbda  33c0             XOR AX,AX
LAB_1010_dbdc:
1010:dbdc  16               PUSH SS
1010:dbdd  1f               POP DS
1010:dbde  5e               POP SI
1010:dbdf  5f               POP DI
1010:dbe0  c9               LEAVE
1010:dbe1  cb               RETF

; ==== util_Nop ====
1010:dbe2  cb               RETF

; ==== vet_SetCurrentNode ====
1010:dbe4  c8080000         ENTER 0x8,0x0
1010:dbe8  57               PUSH DI
1010:dbe9  56               PUSH SI
1010:dbea  66837e0c00       CMP dword ptr [BP + 0xc],0x0
1010:dbef  0f84e900         JZ 0x1010:dcdc
1010:dbf3  8b7606           MOV SI,word ptr [BP + 0x6]
1010:dbf6  66ff760c         PUSH dword ptr [BP + 0xc]
1010:dbfa  8b4e08           MOV CX,word ptr [BP + 0x8]
1010:dbfd  8d4408           LEA AX,[SI + 0x8]
1010:dc00  51               PUSH CX
1010:dc01  50               PUSH AX
1010:dc02  8976f8           MOV word ptr [BP + -0x8],SI
1010:dc05  894efa           MOV word ptr [BP + -0x6],CX
1010:dc08  9a58771010       CALLF 0x1010:7758
1010:dc0d  8bd8             MOV BX,AX
1010:dc0f  8d7704           LEA SI,[BX + 0x4]
1010:dc12  52               PUSH DX
1010:dc13  56               PUSH SI
1010:dc14  8b76f8           MOV SI,word ptr [BP + -0x8]
1010:dc17  8b7efa           MOV DI,word ptr [BP + -0x6]
1010:dc1a  83c618           ADD SI,0x18
1010:dc1d  57               PUSH DI
1010:dc1e  56               PUSH SI
1010:dc1f  8bf2             MOV SI,DX
1010:dc21  8bf8             MOV DI,AX
1010:dc23  9a9ab11010       CALLF 0x1010:b19a
1010:dc28  8d4510           LEA AX,[DI + 0x10]
1010:dc2b  56               PUSH SI
1010:dc2c  50               PUSH AX
1010:dc2d  668b46f8         MOV EAX,dword ptr [BP + -0x8]
1010:dc31  052400           ADD AX,0x24
1010:dc34  6650             PUSH EAX
1010:dc36  9a9ab11010       CALLF 0x1010:b19a
1010:dc3b  8d451c           LEA AX,[DI + 0x1c]
1010:dc3e  56               PUSH SI
1010:dc3f  50               PUSH AX
1010:dc40  668b46f8         MOV EAX,dword ptr [BP + -0x8]
1010:dc44  053000           ADD AX,0x30
1010:dc47  6650             PUSH EAX
1010:dc49  9a9ab11010       CALLF 0x1010:b19a
1010:dc4e  8d4528           LEA AX,[DI + 0x28]
1010:dc51  56               PUSH SI
1010:dc52  50               PUSH AX
1010:dc53  668b46f8         MOV EAX,dword ptr [BP + -0x8]
1010:dc57  053c00           ADD AX,0x3c
1010:dc5a  6650             PUSH EAX
1010:dc5c  9a9ab11010       CALLF 0x1010:b19a
1010:dc61  8d4534           LEA AX,[DI + 0x34]
1010:dc64  56               PUSH SI
1010:dc65  50               PUSH AX
1010:dc66  668b46f8         MOV EAX,dword ptr [BP + -0x8]
1010:dc6a  054800           ADD AX,0x48
1010:dc6d  6650             PUSH EAX
1010:dc6f  9a9ab11010       CALLF 0x1010:b19a
1010:dc74  8d4540           LEA AX,[DI + 0x40]
1010:dc77  56               PUSH SI
1010:dc78  50               PUSH AX
1010:dc79  668b46f8         MOV EAX,dword ptr [BP + -0x8]
1010:dc7d  055400           ADD AX,0x54
1010:dc80  6650             PUSH EAX
1010:dc82  9a9ab11010       CALLF 0x1010:b19a
1010:dc87  8d454c           LEA AX,[DI + 0x4c]
1010:dc8a  56               PUSH SI
1010:dc8b  50               PUSH AX
1010:dc8c  668b46f8         MOV EAX,dword ptr [BP + -0x8]
1010:dc90  056000           ADD AX,0x60
1010:dc93  6650             PUSH EAX
1010:dc95  9a9ab11010       CALLF 0x1010:b19a
1010:dc9a  8d4558           LEA AX,[DI + 0x58]
1010:dc9d  56               PUSH SI
1010:dc9e  50               PUSH AX
1010:dc9f  668b46f8         MOV EAX,dword ptr [BP + -0x8]
1010:dca3  056c00           ADD AX,0x6c
1010:dca6  6650             PUSH EAX
1010:dca8  9a9ab11010       CALLF 0x1010:b19a
1010:dcad  8ec6             MOV ES,SI
1010:dcaf  268b4566         MOV AX,word ptr ES:[DI + 0x66]
1010:dcb3  c45ef8           LES BX,[BP + -0x8]
1010:dcb6  26894778         MOV word ptr ES:[BX + 0x78],AX
1010:dcba  8ec6             MOV ES,SI
1010:dcbc  268b4568         MOV AX,word ptr ES:[DI + 0x68]
1010:dcc0  c45ef8           LES BX,[BP + -0x8]
1010:dcc3  2689477a         MOV word ptr ES:[BX + 0x7a],AX
1010:dcc7  26c787ea010000   MOV word ptr ES:[BX + 0x1ea],0x0
1010:dcce  26c787d8020100   MOV word ptr ES:[BX + 0x2d8],0x1
1010:dcd5  5e               POP SI
1010:dcd6  5f               POP DI
1010:dcd7  c9               LEAVE
1010:dcd8  ca0a00           RETF 0xa
LAB_1010_dcdc:
1010:dcdc  8b7606           MOV SI,word ptr [BP + 0x6]
1010:dcdf  8b4e08           MOV CX,word ptr [BP + 0x8]
1010:dce2  8d84de01         LEA AX,[SI + 0x1de]
1010:dce6  51               PUSH CX
1010:dce7  50               PUSH AX
1010:dce8  8d4418           LEA AX,[SI + 0x18]
1010:dceb  51               PUSH CX
1010:dcec  50               PUSH AX
1010:dced  8bf9             MOV DI,CX
1010:dcef  9a9ab11010       CALLF 0x1010:b19a
1010:dcf4  8d4424           LEA AX,[SI + 0x24]
1010:dcf7  57               PUSH DI
1010:dcf8  50               PUSH AX
1010:dcf9  9a8caf1010       CALLF 0x1010:af8c
1010:dcfe  8d840803         LEA AX,[SI + 0x308]
1010:dd02  57               PUSH DI
1010:dd03  50               PUSH AX
1010:dd04  9aded61010       CALLF 0x1010:d6de
1010:dd09  8d841603         LEA AX,[SI + 0x316]
1010:dd0d  57               PUSH DI
1010:dd0e  50               PUSH AX
1010:dd0f  9aded61010       CALLF 0x1010:d6de
1010:dd14  8d4448           LEA AX,[SI + 0x48]
1010:dd17  57               PUSH DI
1010:dd18  50               PUSH AX
1010:dd19  9a8caf1010       CALLF 0x1010:af8c
1010:dd1e  8d446c           LEA AX,[SI + 0x6c]
1010:dd21  57               PUSH DI
1010:dd22  50               PUSH AX
1010:dd23  9a8caf1010       CALLF 0x1010:af8c
1010:dd28  8ec7             MOV ES,DI
1010:dd2a  33c0             XOR AX,AX
1010:dd2c  26894478         MOV word ptr ES:[SI + 0x78],AX
1010:dd30  2689447a         MOV word ptr ES:[SI + 0x7a],AX
1010:dd34  26c784ea010100   MOV word ptr ES:[SI + 0x1ea],0x1
1010:dd3b  5e               POP SI
1010:dd3c  5f               POP DI
1010:dd3d  c9               LEAVE
1010:dd3e  ca0a00           RETF 0xa

; ==== vet_FlushPending ====
1010:dd42  c80c0000         ENTER 0xc,0x0
1010:dd46  57               PUSH DI
1010:dd47  56               PUSH SI
1010:dd48  8b7e06           MOV DI,word ptr [BP + 0x6]
1010:dd4b  8bc7             MOV AX,DI
1010:dd4d  8b5608           MOV DX,word ptr [BP + 0x8]
1010:dd50  051000           ADD AX,0x10
1010:dd53  52               PUSH DX
1010:dd54  50               PUSH AX
1010:dd55  9a1c731010       CALLF 0x1010:731c
1010:dd5a  8bf0             MOV SI,AX
1010:dd5c  8956fe           MOV word ptr [BP + -0x2],DX
1010:dd5f  0bd0             OR DX,AX
1010:dd61  7454             JZ 0x1010:ddb7
LAB_1010_dd63:
1010:dd63  8b46fe           MOV AX,word ptr [BP + -0x2]
1010:dd66  8976f8           MOV word ptr [BP + -0x8],SI
1010:dd69  8946fa           MOV word ptr [BP + -0x6],AX
1010:dd6c  8d4ef8           LEA CX,[BP + -0x8]
1010:dd6f  16               PUSH SS
1010:dd70  51               PUSH CX
1010:dd71  8bd7             MOV DX,DI
1010:dd73  8b5e08           MOV BX,word ptr [BP + 0x8]
1010:dd76  83c210           ADD DX,0x10
1010:dd79  53               PUSH BX
1010:dd7a  52               PUSH DX
1010:dd7b  8956f4           MOV word ptr [BP + -0xc],DX
1010:dd7e  895ef6           MOV word ptr [BP + -0xa],BX
1010:dd81  9a7a731010       CALLF 0x1010:737a
1010:dd86  ff76fe           PUSH word ptr [BP + -0x2]
1010:dd89  56               PUSH SI
1010:dd8a  66ff76f4         PUSH dword ptr [BP + -0xc]
1010:dd8e  9a58771010       CALLF 0x1010:7758
1010:dd93  ff76fe           PUSH word ptr [BP + -0x2]
1010:dd96  56               PUSH SI
1010:dd97  66ff76f4         PUSH dword ptr [BP + -0xc]
1010:dd9b  9a92771010       CALLF 0x1010:7792
1010:dda0  8e4608           MOV ES,word ptr [BP + 0x8]
1010:dda3  26ff8dd201       DEC word ptr ES:[DI + 0x1d2]
1010:dda8  8b46f8           MOV AX,word ptr [BP + -0x8]
1010:ddab  8b56fa           MOV DX,word ptr [BP + -0x6]
1010:ddae  8bf0             MOV SI,AX
1010:ddb0  8956fe           MOV word ptr [BP + -0x2],DX
1010:ddb3  0bd0             OR DX,AX
1010:ddb5  75ac             JNZ 0x1010:dd63
LAB_1010_ddb7:
1010:ddb7  5e               POP SI
1010:ddb8  5f               POP DI
1010:ddb9  c9               LEAVE
1010:ddba  ca0600           RETF 0x6

; ==== vet_BuildRuntime ====
1010:ddbe  c8340000         ENTER 0x34,0x0
1010:ddc2  57               PUSH DI
1010:ddc3  56               PUSH SI
1010:ddc4  8b7e0c           MOV DI,word ptr [BP + 0xc]
1010:ddc7  ff760e           PUSH word ptr [BP + 0xe]
1010:ddca  57               PUSH DI
1010:ddcb  9a6aaf1010       CALLF 0x1010:af6a
1010:ddd0  0bc0             OR AX,AX
1010:ddd2  0f848604         JZ 0x1010:e25c
1010:ddd6  66a1300a         MOV EAX,[0xa30]
1010:ddda  668946f4         MOV dword ptr [BP + -0xc],EAX
1010:ddde  660bc0           OR EAX,EAX
1010:dde1  7514             JNZ 0x1010:ddf7
1010:dde3  668b4606         MOV EAX,dword ptr [BP + 0x6]
1010:dde7  051000           ADD AX,0x10
1010:ddea  6650             PUSH EAX
1010:ddec  9a1c731010       CALLF 0x1010:731c
1010:ddf1  8946f4           MOV word ptr [BP + -0xc],AX
1010:ddf4  8956f6           MOV word ptr [BP + -0xa],DX
LAB_1010_ddf7:
1010:ddf7  66837ef400       CMP dword ptr [BP + -0xc],0x0
1010:ddfc  0f849e03         JZ 0x1010:e19e
1010:de00  66ff76f4         PUSH dword ptr [BP + -0xc]
1010:de04  668b4606         MOV EAX,dword ptr [BP + 0x6]
1010:de08  051000           ADD AX,0x10
1010:de0b  6650             PUSH EAX
1010:de0d  9a58771010       CALLF 0x1010:7758
1010:de12  050400           ADD AX,0x4
1010:de15  52               PUSH DX
1010:de16  50               PUSH AX
1010:de17  ff760e           PUSH word ptr [BP + 0xe]
1010:de1a  57               PUSH DI
1010:de1b  9a18b11010       CALLF 0x1010:b118
1010:de20  8946fa           MOV word ptr [BP + -0x6],AX
1010:de23  0bc0             OR AX,AX
1010:de25  0f8fc301         JG 0x1010:dfec
1010:de29  0bc0             OR AX,AX
1010:de2b  0f8d2504         JGE 0x1010:e254
1010:de2f  66837ef400       CMP dword ptr [BP + -0xc],0x0
1010:de34  7506             JNZ 0x1010:de3c
1010:de36  8b76fa           MOV SI,word ptr [BP + -0x6]
1010:de39  eb42             JMP 0x1010:de7d
LAB_1010_de3c:
1010:de3c  8b76fa           MOV SI,word ptr [BP + -0x6]
LAB_1010_de3f:
1010:de3f  0bf6             OR SI,SI
1010:de41  7d3a             JGE 0x1010:de7d
1010:de43  8d46f4           LEA AX,[BP + -0xc]
1010:de46  16               PUSH SS
1010:de47  50               PUSH AX
1010:de48  668b4e06         MOV ECX,dword ptr [BP + 0x6]
1010:de4c  83c110           ADD CX,0x10
1010:de4f  6651             PUSH ECX
1010:de51  9a40731010       CALLF 0x1010:7340
1010:de56  8946fc           MOV word ptr [BP + -0x4],AX
1010:de59  8956fe           MOV word ptr [BP + -0x2],DX
1010:de5c  66837ef400       CMP dword ptr [BP + -0xc],0x0
1010:de61  7413             JZ 0x1010:de76
1010:de63  8b46fc           MOV AX,word ptr [BP + -0x4]
1010:de66  050400           ADD AX,0x4
1010:de69  52               PUSH DX
1010:de6a  50               PUSH AX
1010:de6b  ff760e           PUSH word ptr [BP + 0xe]
1010:de6e  57               PUSH DI
1010:de6f  9a18b11010       CALLF 0x1010:b118
1010:de74  8bf0             MOV SI,AX
LAB_1010_de76:
1010:de76  66837ef400       CMP dword ptr [BP + -0xc],0x0
1010:de7b  75c2             JNZ 0x1010:de3f
LAB_1010_de7d:
1010:de7d  0bf6             OR SI,SI
1010:de7f  0f84d103         JZ 0x1010:e254
1010:de83  837e0a00         CMP word ptr [BP + 0xa],0x0
1010:de87  0f845701         JZ 0x1010:dfe2
1010:de8b  66837ef400       CMP dword ptr [BP + -0xc],0x0
1010:de90  0f84ac00         JZ 0x1010:df40
1010:de94  6a1a             PUSH 0x1a
1010:de96  9a76830010       CALLF 0x1000:8376
1010:de9b  83c402           ADD SP,0x2
1010:de9e  8bf0             MOV SI,AX
1010:dea0  8956fe           MOV word ptr [BP + -0x2],DX
1010:dea3  0bd0             OR DX,AX
1010:dea5  745d             JZ 0x1010:df04
1010:dea7  8e46fe           MOV ES,word ptr [BP + -0x2]
1010:deaa  26c704122d       MOV word ptr ES:[SI],0x2d12
1010:deaf  26c744021010     MOV word ptr ES:[SI + 0x2],0x1010
1010:deb5  050400           ADD AX,0x4
1010:deb8  06               PUSH ES
1010:deb9  50               PUSH AX
1010:deba  8946f0           MOV word ptr [BP + -0x10],AX
1010:debd  8c46f2           MOV word ptr [BP + -0xe],ES
1010:dec0  9aeeaa1010       CALLF 0x1010:aaee
1010:dec5  8e46fe           MOV ES,word ptr [BP + -0x2]
1010:dec8  26c7049e82       MOV word ptr ES:[SI],0x829e
1010:decd  26c744021810     MOV word ptr ES:[SI + 0x2],0x1018
1010:ded3  680810           PUSH 0x1008
1010:ded6  680436           PUSH 0x3604
1010:ded9  66ff76f0         PUSH dword ptr [BP + -0x10]
1010:dedd  9a94b21010       CALLF 0x1010:b294
1010:dee2  33c0             XOR AX,AX
1010:dee4  8e46fe           MOV ES,word ptr [BP + -0x2]
1010:dee7  26894410         MOV word ptr ES:[SI + 0x10],AX
1010:deeb  26894412         MOV word ptr ES:[SI + 0x12],AX
1010:deef  26894414         MOV word ptr ES:[SI + 0x14],AX
1010:def3  26894418         MOV word ptr ES:[SI + 0x18],AX
1010:def7  26894416         MOV word ptr ES:[SI + 0x16],AX
1010:defb  8976f8           MOV word ptr [BP + -0x8],SI
1010:defe  8c46fa           MOV word ptr [BP + -0x6],ES
1010:df01  eb09             JMP 0x1010:df0c
LAB_1010_df04:
1010:df04  33c0             XOR AX,AX
1010:df06  99               CWD
1010:df07  8bf0             MOV SI,AX
1010:df09  8956fa           MOV word ptr [BP + -0x6],DX
LAB_1010_df0c:
1010:df0c  66ff760c         PUSH dword ptr [BP + 0xc]
1010:df10  8b4efa           MOV CX,word ptr [BP + -0x6]
1010:df13  8976ec           MOV word ptr [BP + -0x14],SI
1010:df16  894eee           MOV word ptr [BP + -0x12],CX
1010:df19  83c604           ADD SI,0x4
1010:df1c  51               PUSH CX
1010:df1d  56               PUSH SI
1010:df1e  9a9ab11010       CALLF 0x1010:b19a
1010:df23  c45e06           LES BX,[BP + 0x6]
1010:df26  26ff87d201       INC word ptr ES:[BX + 0x1d2]
1010:df2b  66ff76f4         PUSH dword ptr [BP + -0xc]
1010:df2f  66ff76ec         PUSH dword ptr [BP + -0x14]
1010:df33  8d4710           LEA AX,[BX + 0x10]
1010:df36  06               PUSH ES
1010:df37  50               PUSH AX
1010:df38  9ab4731010       CALLF 0x1010:73b4
1010:df3d  e90e03           JMP 0x1010:e24e
LAB_1010_df40:
1010:df40  6a1a             PUSH 0x1a
1010:df42  9a76830010       CALLF 0x1000:8376
1010:df47  83c402           ADD SP,0x2
1010:df4a  8bf0             MOV SI,AX
1010:df4c  8956fe           MOV word ptr [BP + -0x2],DX
1010:df4f  0bd0             OR DX,AX
1010:df51  745d             JZ 0x1010:dfb0
1010:df53  8e46fe           MOV ES,word ptr [BP + -0x2]
1010:df56  26c704122d       MOV word ptr ES:[SI],0x2d12
1010:df5b  26c744021010     MOV word ptr ES:[SI + 0x2],0x1010
1010:df61  050400           ADD AX,0x4
1010:df64  06               PUSH ES
1010:df65  50               PUSH AX
1010:df66  8946e8           MOV word ptr [BP + -0x18],AX
1010:df69  8c46ea           MOV word ptr [BP + -0x16],ES
1010:df6c  9aeeaa1010       CALLF 0x1010:aaee
1010:df71  8e46fe           MOV ES,word ptr [BP + -0x2]
1010:df74  26c7049e82       MOV word ptr ES:[SI],0x829e
1010:df79  26c744021810     MOV word ptr ES:[SI + 0x2],0x1018
1010:df7f  680810           PUSH 0x1008
1010:df82  680436           PUSH 0x3604
1010:df85  66ff76e8         PUSH dword ptr [BP + -0x18]
1010:df89  9a94b21010       CALLF 0x1010:b294
1010:df8e  33c0             XOR AX,AX
1010:df90  8e46fe           MOV ES,word ptr [BP + -0x2]
1010:df93  26894410         MOV word ptr ES:[SI + 0x10],AX
1010:df97  26894412         MOV word ptr ES:[SI + 0x12],AX
1010:df9b  26894414         MOV word ptr ES:[SI + 0x14],AX
1010:df9f  26894418         MOV word ptr ES:[SI + 0x18],AX
1010:dfa3  26894416         MOV word ptr ES:[SI + 0x16],AX
1010:dfa7  8976f8           MOV word ptr [BP + -0x8],SI
1010:dfaa  8c46fa           MOV word ptr [BP + -0x6],ES
1010:dfad  eb09             JMP 0x1010:dfb8
LAB_1010_dfb0:
1010:dfb0  33c0             XOR AX,AX
1010:dfb2  99               CWD
1010:dfb3  8bf0             MOV SI,AX
1010:dfb5  8956fa           MOV word ptr [BP + -0x6],DX
LAB_1010_dfb8:
1010:dfb8  66ff760c         PUSH dword ptr [BP + 0xc]
1010:dfbc  8b4efa           MOV CX,word ptr [BP + -0x6]
1010:dfbf  8976e4           MOV word ptr [BP + -0x1c],SI
1010:dfc2  894ee6           MOV word ptr [BP + -0x1a],CX
1010:dfc5  83c604           ADD SI,0x4
1010:dfc8  51               PUSH CX
1010:dfc9  56               PUSH SI
1010:dfca  9a9ab11010       CALLF 0x1010:b19a
1010:dfcf  c45e06           LES BX,[BP + 0x6]
1010:dfd2  26ff87d201       INC word ptr ES:[BX + 0x1d2]
1010:dfd7  66ff76e4         PUSH dword ptr [BP + -0x1c]
1010:dfdb  8d4710           LEA AX,[BX + 0x10]
1010:dfde  e96602           JMP 0x1010:e247
LAB_1010_dfe2:
1010:dfe2  33c0             XOR AX,AX
1010:dfe4  99               CWD
1010:dfe5  5e               POP SI
1010:dfe6  5f               POP DI
1010:dfe7  c9               LEAVE
1010:dfe8  ca0a00           RETF 0xa
LAB_1010_dfec:
1010:dfec  8bf0             MOV SI,AX
1010:dfee  66837ef400       CMP dword ptr [BP + -0xc],0x0
1010:dff3  7441             JZ 0x1010:e036
1010:dff5  8b7e0c           MOV DI,word ptr [BP + 0xc]
LAB_1010_dff8:
1010:dff8  0bf6             OR SI,SI
1010:dffa  7e3a             JLE 0x1010:e036
1010:dffc  8d46f4           LEA AX,[BP + -0xc]
1010:dfff  16               PUSH SS
1010:e000  50               PUSH AX
1010:e001  668b4e06         MOV ECX,dword ptr [BP + 0x6]
1010:e005  83c110           ADD CX,0x10
1010:e008  6651             PUSH ECX
1010:e00a  9a7a731010       CALLF 0x1010:737a
1010:e00f  8946fc           MOV word ptr [BP + -0x4],AX
1010:e012  8956fe           MOV word ptr [BP + -0x2],DX
1010:e015  66837ef400       CMP dword ptr [BP + -0xc],0x0
1010:e01a  7413             JZ 0x1010:e02f
1010:e01c  8b46fc           MOV AX,word ptr [BP + -0x4]
1010:e01f  050400           ADD AX,0x4
1010:e022  52               PUSH DX
1010:e023  50               PUSH AX
1010:e024  ff760e           PUSH word ptr [BP + 0xe]
1010:e027  57               PUSH DI
1010:e028  9a18b11010       CALLF 0x1010:b118
1010:e02d  8bf0             MOV SI,AX
LAB_1010_e02f:
1010:e02f  66837ef400       CMP dword ptr [BP + -0xc],0x0
1010:e034  75c2             JNZ 0x1010:dff8
LAB_1010_e036:
1010:e036  0bf6             OR SI,SI
1010:e038  0f841802         JZ 0x1010:e254
1010:e03c  837e0a00         CMP word ptr [BP + 0xa],0x0
1010:e040  74a0             JZ 0x1010:dfe2
1010:e042  66837ef400       CMP dword ptr [BP + -0xc],0x0
1010:e047  0f84ab00         JZ 0x1010:e0f6
1010:e04b  6a1a             PUSH 0x1a
1010:e04d  9a76830010       CALLF 0x1000:8376
1010:e052  83c402           ADD SP,0x2
1010:e055  8bf0             MOV SI,AX
1010:e057  8956fe           MOV word ptr [BP + -0x2],DX
1010:e05a  0bd0             OR DX,AX
1010:e05c  745c             JZ 0x1010:e0ba
1010:e05e  8e46fe           MOV ES,word ptr [BP + -0x2]
1010:e061  26c704122d       MOV word ptr ES:[SI],0x2d12
1010:e066  26c744021010     MOV word ptr ES:[SI + 0x2],0x1010
1010:e06c  050400           ADD AX,0x4
1010:e06f  06               PUSH ES
1010:e070  50               PUSH AX
1010:e071  8946e0           MOV word ptr [BP + -0x20],AX
1010:e074  8c46e2           MOV word ptr [BP + -0x1e],ES
1010:e077  9aeeaa1010       CALLF 0x1010:aaee
1010:e07c  8e46fe           MOV ES,word ptr [BP + -0x2]
1010:e07f  26c7049e82       MOV word ptr ES:[SI],0x829e
1010:e084  26c744021810     MOV word ptr ES:[SI + 0x2],0x1018
1010:e08a  680810           PUSH 0x1008
1010:e08d  680436           PUSH 0x3604
1010:e090  66ff76e0         PUSH dword ptr [BP + -0x20]
1010:e094  9a94b21010       CALLF 0x1010:b294
1010:e099  33c0             XOR AX,AX
1010:e09b  8e46fe           MOV ES,word ptr [BP + -0x2]
1010:e09e  26894410         MOV word ptr ES:[SI + 0x10],AX
1010:e0a2  26894412         MOV word ptr ES:[SI + 0x12],AX
1010:e0a6  26894414         MOV word ptr ES:[SI + 0x14],AX
1010:e0aa  26894418         MOV word ptr ES:[SI + 0x18],AX
1010:e0ae  26894416         MOV word ptr ES:[SI + 0x16],AX
1010:e0b2  8976f8           MOV word ptr [BP + -0x8],SI
1010:e0b5  8c46fa           MOV word ptr [BP + -0x6],ES
1010:e0b8  eb08             JMP 0x1010:e0c2
LAB_1010_e0ba:
1010:e0ba  33c0             XOR AX,AX
1010:e0bc  99               CWD
1010:e0bd  8bf0             MOV SI,AX
1010:e0bf  8956fa           MOV word ptr [BP + -0x6],DX
LAB_1010_e0c2:
1010:e0c2  66ff760c         PUSH dword ptr [BP + 0xc]
1010:e0c6  8b4efa           MOV CX,word ptr [BP + -0x6]
1010:e0c9  8976dc           MOV word ptr [BP + -0x24],SI
1010:e0cc  894ede           MOV word ptr [BP + -0x22],CX
1010:e0cf  83c604           ADD SI,0x4
1010:e0d2  51               PUSH CX
1010:e0d3  56               PUSH SI
1010:e0d4  9a9ab11010       CALLF 0x1010:b19a
1010:e0d9  c45e06           LES BX,[BP + 0x6]
1010:e0dc  26ff87d201       INC word ptr ES:[BX + 0x1d2]
1010:e0e1  66ff76f4         PUSH dword ptr [BP + -0xc]
1010:e0e5  66ff76dc         PUSH dword ptr [BP + -0x24]
1010:e0e9  8d4710           LEA AX,[BX + 0x10]
1010:e0ec  06               PUSH ES
1010:e0ed  50               PUSH AX
1010:e0ee  9a8a741010       CALLF 0x1010:748a
1010:e0f3  e95801           JMP 0x1010:e24e
LAB_1010_e0f6:
1010:e0f6  6a1a             PUSH 0x1a
1010:e0f8  9a76830010       CALLF 0x1000:8376
1010:e0fd  83c402           ADD SP,0x2
1010:e100  8bf0             MOV SI,AX
1010:e102  8956fe           MOV word ptr [BP + -0x2],DX
1010:e105  0bd0             OR DX,AX
1010:e107  745d             JZ 0x1010:e166
1010:e109  8e46fe           MOV ES,word ptr [BP + -0x2]
1010:e10c  26c704122d       MOV word ptr ES:[SI],0x2d12
1010:e111  26c744021010     MOV word ptr ES:[SI + 0x2],0x1010
1010:e117  050400           ADD AX,0x4
1010:e11a  06               PUSH ES
1010:e11b  50               PUSH AX
1010:e11c  8946d8           MOV word ptr [BP + -0x28],AX
1010:e11f  8c46da           MOV word ptr [BP + -0x26],ES
1010:e122  9aeeaa1010       CALLF 0x1010:aaee
1010:e127  8e46fe           MOV ES,word ptr [BP + -0x2]
1010:e12a  26c7049e82       MOV word ptr ES:[SI],0x829e
1010:e12f  26c744021810     MOV word ptr ES:[SI + 0x2],0x1018
1010:e135  680810           PUSH 0x1008
1010:e138  680436           PUSH 0x3604
1010:e13b  66ff76d8         PUSH dword ptr [BP + -0x28]
1010:e13f  9a94b21010       CALLF 0x1010:b294
1010:e144  33c0             XOR AX,AX
1010:e146  8e46fe           MOV ES,word ptr [BP + -0x2]
1010:e149  26894410         MOV word ptr ES:[SI + 0x10],AX
1010:e14d  26894412         MOV word ptr ES:[SI + 0x12],AX
1010:e151  26894414         MOV word ptr ES:[SI + 0x14],AX
1010:e155  26894418         MOV word ptr ES:[SI + 0x18],AX
1010:e159  26894416         MOV word ptr ES:[SI + 0x16],AX
1010:e15d  8976f8           MOV word ptr [BP + -0x8],SI
1010:e160  8c46fa           MOV word ptr [BP + -0x6],ES
1010:e163  eb09             JMP 0x1010:e16e
LAB_1010_e166:
1010:e166  33c0             XOR AX,AX
1010:e168  99               CWD
1010:e169  8bf0             MOV SI,AX
1010:e16b  8956fa           MOV word ptr [BP + -0x6],DX
LAB_1010_e16e:
1010:e16e  66ff760c         PUSH dword ptr [BP + 0xc]
1010:e172  8b4efa           MOV CX,word ptr [BP + -0x6]
1010:e175  8976d4           MOV word ptr [BP + -0x2c],SI
1010:e178  894ed6           MOV word ptr [BP + -0x2a],CX
1010:e17b  83c604           ADD SI,0x4
1010:e17e  51               PUSH CX
1010:e17f  56               PUSH SI
1010:e180  9a9ab11010       CALLF 0x1010:b19a
1010:e185  c45e06           LES BX,[BP + 0x6]
1010:e188  26ff87d201       INC word ptr ES:[BX + 0x1d2]
1010:e18d  66ff76d4         PUSH dword ptr [BP + -0x2c]
1010:e191  8d4710           LEA AX,[BX + 0x10]
1010:e194  06               PUSH ES
1010:e195  50               PUSH AX
1010:e196  9a6c761010       CALLF 0x1010:766c
1010:e19b  e9b000           JMP 0x1010:e24e
LAB_1010_e19e:
1010:e19e  837e0a00         CMP word ptr [BP + 0xa],0x0
1010:e1a2  0f84ae00         JZ 0x1010:e254
1010:e1a6  6a1a             PUSH 0x1a
1010:e1a8  9a76830010       CALLF 0x1000:8376
1010:e1ad  83c402           ADD SP,0x2
1010:e1b0  8bf0             MOV SI,AX
1010:e1b2  8956fe           MOV word ptr [BP + -0x2],DX
1010:e1b5  0bd0             OR DX,AX
1010:e1b7  745d             JZ 0x1010:e216
1010:e1b9  8e46fe           MOV ES,word ptr [BP + -0x2]
1010:e1bc  26c704122d       MOV word ptr ES:[SI],0x2d12
1010:e1c1  26c744021010     MOV word ptr ES:[SI + 0x2],0x1010
1010:e1c7  050400           ADD AX,0x4
1010:e1ca  06               PUSH ES
1010:e1cb  50               PUSH AX
1010:e1cc  8946d0           MOV word ptr [BP + -0x30],AX
1010:e1cf  8c46d2           MOV word ptr [BP + -0x2e],ES
1010:e1d2  9aeeaa1010       CALLF 0x1010:aaee
1010:e1d7  8e46fe           MOV ES,word ptr [BP + -0x2]
1010:e1da  26c7049e82       MOV word ptr ES:[SI],0x829e
1010:e1df  26c744021810     MOV word ptr ES:[SI + 0x2],0x1018
1010:e1e5  680810           PUSH 0x1008
1010:e1e8  680436           PUSH 0x3604
1010:e1eb  66ff76d0         PUSH dword ptr [BP + -0x30]
1010:e1ef  9a94b21010       CALLF 0x1010:b294
1010:e1f4  33c0             XOR AX,AX
1010:e1f6  8e46fe           MOV ES,word ptr [BP + -0x2]
1010:e1f9  26894410         MOV word ptr ES:[SI + 0x10],AX
1010:e1fd  26894412         MOV word ptr ES:[SI + 0x12],AX
1010:e201  26894414         MOV word ptr ES:[SI + 0x14],AX
1010:e205  26894418         MOV word ptr ES:[SI + 0x18],AX
1010:e209  26894416         MOV word ptr ES:[SI + 0x16],AX
1010:e20d  8976f8           MOV word ptr [BP + -0x8],SI
1010:e210  8c46fa           MOV word ptr [BP + -0x6],ES
1010:e213  eb09             JMP 0x1010:e21e
LAB_1010_e216:
1010:e216  33c0             XOR AX,AX
1010:e218  99               CWD
1010:e219  8bf0             MOV SI,AX
1010:e21b  8956fa           MOV word ptr [BP + -0x6],DX
LAB_1010_e21e:
1010:e21e  8b7e06           MOV DI,word ptr [BP + 0x6]
1010:e221  66ff760c         PUSH dword ptr [BP + 0xc]
1010:e225  8b4efa           MOV CX,word ptr [BP + -0x6]
1010:e228  8976cc           MOV word ptr [BP + -0x34],SI
1010:e22b  894ece           MOV word ptr [BP + -0x32],CX
1010:e22e  83c604           ADD SI,0x4
1010:e231  51               PUSH CX
1010:e232  56               PUSH SI
1010:e233  9a9ab11010       CALLF 0x1010:b19a
1010:e238  8e4608           MOV ES,word ptr [BP + 0x8]
1010:e23b  26ff85d201       INC word ptr ES:[DI + 0x1d2]
1010:e240  66ff76cc         PUSH dword ptr [BP + -0x34]
1010:e244  8d4510           LEA AX,[DI + 0x10]
LAB_1010_e247:
1010:e247  06               PUSH ES
1010:e248  50               PUSH AX
1010:e249  9a66751010       CALLF 0x1010:7566
LAB_1010_e24e:
1010:e24e  8946f4           MOV word ptr [BP + -0xc],AX
1010:e251  8956f6           MOV word ptr [BP + -0xa],DX
LAB_1010_e254:
1010:e254  668b46f4         MOV EAX,dword ptr [BP + -0xc]
1010:e258  66a3300a         MOV [0xa30],EAX
LAB_1010_e25c:
1010:e25c  8b46f4           MOV AX,word ptr [BP + -0xc]
1010:e25f  8b56f6           MOV DX,word ptr [BP + -0xa]
1010:e262  5e               POP SI
1010:e263  5f               POP DI
1010:e264  c9               LEAVE
1010:e265  ca0a00           RETF 0xa

; ==== vep_ReadIdentifier ====
1010:e268  c82a0000         ENTER 0x2a,0x0
1010:e26c  57               PUSH DI
1010:e26d  56               PUSH SI
1010:e26e  8b760e           MOV SI,word ptr [BP + 0xe]
1010:e271  c746fa0100       MOV word ptr [BP + -0x6],0x1
1010:e276  c746f80000       MOV word ptr [BP + -0x8],0x0
1010:e27b  8b7e12           MOV DI,word ptr [BP + 0x12]
1010:e27e  eb13             JMP 0x1010:e293
LAB_1010_e280:
1010:e280  8a46ff           MOV AL,byte ptr [BP + -0x1]
1010:e283  98               CBW
1010:e284  8bd8             MOV BX,AX
1010:e286  f687870a08       TEST byte ptr [BX + 0xa87],0x8
1010:e28b  741c             JZ 0x1010:e2a9
1010:e28d  8e4610           MOV ES,word ptr [BP + 0x10]
1010:e290  26ff04           INC word ptr ES:[SI]
LAB_1010_e293:
1010:e293  8e4610           MOV ES,word ptr [BP + 0x10]
1010:e296  26ff34           PUSH word ptr ES:[SI]
1010:e299  ff7614           PUSH word ptr [BP + 0x14]
1010:e29c  57               PUSH DI
1010:e29d  9a20af1010       CALLF 0x1010:af20
1010:e2a2  8846ff           MOV byte ptr [BP + -0x1],AL
1010:e2a5  0ac0             OR AL,AL
1010:e2a7  75d7             JNZ 0x1010:e280
LAB_1010_e2a9:
1010:e2a9  33ff             XOR DI,DI
1010:e2ab  807eff00         CMP byte ptr [BP + -0x1],0x0
1010:e2af  744b             JZ 0x1010:e2fc
LAB_1010_e2b1:
1010:e2b1  8a46ff           MOV AL,byte ptr [BP + -0x1]
1010:e2b4  98               CBW
1010:e2b5  8bd8             MOV BX,AX
1010:e2b7  8a87870a         MOV AL,byte ptr [BX + 0xa87]
1010:e2bb  8846d6           MOV byte ptr [BP + -0x2a],AL
1010:e2be  a807             TEST AL,0x7
1010:e2c0  750a             JNZ 0x1010:e2cc
1010:e2c2  80fb2e           CMP BL,0x2e
1010:e2c5  7405             JZ 0x1010:e2cc
1010:e2c7  80fb5f           CMP BL,0x5f
1010:e2ca  7530             JNZ 0x1010:e2fc
LAB_1010_e2cc:
1010:e2cc  f646d604         TEST byte ptr [BP + -0x2a],0x4
1010:e2d0  7505             JNZ 0x1010:e2d7
1010:e2d2  c746fa0000       MOV word ptr [BP + -0x6],0x0
LAB_1010_e2d7:
1010:e2d7  83ff1f           CMP DI,0x1f
1010:e2da  7d07             JGE 0x1010:e2e3
1010:e2dc  8a46ff           MOV AL,byte ptr [BP + -0x1]
1010:e2df  8843d8           MOV byte ptr [BP + DI + -0x28],AL
1010:e2e2  47               INC DI
LAB_1010_e2e3:
1010:e2e3  8e4610           MOV ES,word ptr [BP + 0x10]
1010:e2e6  26ff04           INC word ptr ES:[SI]
1010:e2e9  26ff34           PUSH word ptr ES:[SI]
1010:e2ec  66ff7612         PUSH dword ptr [BP + 0x12]
1010:e2f0  9a20af1010       CALLF 0x1010:af20
1010:e2f5  8846ff           MOV byte ptr [BP + -0x1],AL
1010:e2f8  0ac0             OR AL,AL
1010:e2fa  75b5             JNZ 0x1010:e2b1
LAB_1010_e2fc:
1010:e2fc  897efc           MOV word ptr [BP + -0x4],DI
1010:e2ff  8b76f8           MOV SI,word ptr [BP + -0x8]
1010:e302  837efa00         CMP word ptr [BP + -0x6],0x0
1010:e306  750c             JNZ 0x1010:e314
1010:e308  0bff             OR DI,DI
1010:e30a  7e06             JLE 0x1010:e312
1010:e30c  be0100           MOV SI,0x1
1010:e30f  eb03             JMP 0x1010:e314
LAB_1010_e312:
1010:e312  33f6             XOR SI,SI
LAB_1010_e314:
1010:e314  c643d800         MOV byte ptr [BP + DI + -0x28],0x0
1010:e318  8d46d8           LEA AX,[BP + -0x28]
1010:e31b  16               PUSH SS
1010:e31c  50               PUSH AX
1010:e31d  66ff760a         PUSH dword ptr [BP + 0xa]
1010:e321  9a94b21010       CALLF 0x1010:b294
1010:e326  8bc6             MOV AX,SI
1010:e328  5e               POP SI
1010:e329  5f               POP DI
1010:e32a  c9               LEAVE
1010:e32b  ca1000           RETF 0x10

; ==== vep_ReadOperatorToken ====
1010:e32e  c8060000         ENTER 0x6,0x0
1010:e332  57               PUSH DI
1010:e333  56               PUSH SI
1010:e334  8b761a           MOV SI,word ptr [BP + 0x1a]
1010:e337  c45e16           LES BX,[BP + 0x16]
1010:e33a  33c0             XOR AX,AX
1010:e33c  268807           MOV byte ptr ES:[BX],AL
1010:e33f  c45e12           LES BX,[BP + 0x12]
1010:e342  268907           MOV word ptr ES:[BX],AX
1010:e345  c45e0e           LES BX,[BP + 0xe]
1010:e348  268907           MOV word ptr ES:[BX],AX
1010:e34b  c45e0a           LES BX,[BP + 0xa]
1010:e34e  268907           MOV word ptr ES:[BX],AX
1010:e351  8946fc           MOV word ptr [BP + -0x4],AX
1010:e354  8b7e1e           MOV DI,word ptr [BP + 0x1e]
1010:e357  eb14             JMP 0x1010:e36d
LAB_1010_e35a:
1010:e35a  8a46ff           MOV AL,byte ptr [BP + -0x1]
1010:e35d  98               CBW
1010:e35e  8bd8             MOV BX,AX
1010:e360  f687870a08       TEST byte ptr [BX + 0xa87],0x8
1010:e365  741c             JZ 0x1010:e383
1010:e367  8e461c           MOV ES,word ptr [BP + 0x1c]
1010:e36a  26ff04           INC word ptr ES:[SI]
LAB_1010_e36d:
1010:e36d  8e461c           MOV ES,word ptr [BP + 0x1c]
1010:e370  26ff34           PUSH word ptr ES:[SI]
1010:e373  ff7620           PUSH word ptr [BP + 0x20]
1010:e376  57               PUSH DI
1010:e377  9a20af1010       CALLF 0x1010:af20
1010:e37c  8846ff           MOV byte ptr [BP + -0x1],AL
1010:e37f  0ac0             OR AL,AL
1010:e381  75d7             JNZ 0x1010:e35a
LAB_1010_e383:
1010:e383  807eff00         CMP byte ptr [BP + -0x1],0x0
1010:e387  0f84b500         JZ 0x1010:e440
1010:e38b  8b7e16           MOV DI,word ptr [BP + 0x16]
1010:e38e  8b760e           MOV SI,word ptr [BP + 0xe]
LAB_1010_e391:
1010:e391  8a46ff           MOV AL,byte ptr [BP + -0x1]
1010:e394  98               CBW
1010:e395  8bd8             MOV BX,AX
1010:e397  8a87870a         MOV AL,byte ptr [BX + 0xa87]
1010:e39b  8846fa           MOV byte ptr [BP + -0x6],AL
1010:e39e  a807             TEST AL,0x7
1010:e3a0  0f859c00         JNZ 0x1010:e440
1010:e3a4  80fb28           CMP BL,0x28
1010:e3a7  7413             JZ 0x1010:e3bc
1010:e3a9  80fb29           CMP BL,0x29
1010:e3ac  740e             JZ 0x1010:e3bc
1010:e3ae  80fb5b           CMP BL,0x5b
1010:e3b1  7409             JZ 0x1010:e3bc
1010:e3b3  80fb5d           CMP BL,0x5d
1010:e3b6  7404             JZ 0x1010:e3bc
1010:e3b8  33d2             XOR DX,DX
1010:e3ba  eb03             JMP 0x1010:e3bf
LAB_1010_e3bc:
1010:e3bc  ba0100           MOV DX,0x1
LAB_1010_e3bf:
1010:e3bf  0bd2             OR DX,DX
1010:e3c1  757d             JNZ 0x1010:e440
1010:e3c3  f646fa08         TEST byte ptr [BP + -0x6],0x8
1010:e3c7  755c             JNZ 0x1010:e425
1010:e3c9  807eff25         CMP byte ptr [BP + -0x1],0x25
1010:e3cd  750f             JNZ 0x1010:e3de
1010:e3cf  b80100           MOV AX,0x1
1010:e3d2  c45e12           LES BX,[BP + 0x12]
LAB_1010_e3d5:
1010:e3d5  268907           MOV word ptr ES:[BX],AX
LAB_1010_e3d8:
1010:e3d8  8946fc           MOV word ptr [BP + -0x4],AX
1010:e3db  eb48             JMP 0x1010:e425
LAB_1010_e3de:
1010:e3de  807eff3d         CMP byte ptr [BP + -0x1],0x3d
1010:e3e2  750c             JNZ 0x1010:e3f0
1010:e3e4  b80100           MOV AX,0x1
1010:e3e7  8e4610           MOV ES,word ptr [BP + 0x10]
1010:e3ea  268904           MOV word ptr ES:[SI],AX
1010:e3ed  ebe9             JMP 0x1010:e3d8
LAB_1010_e3f0:
1010:e3f0  8e4618           MOV ES,word ptr [BP + 0x18]
1010:e3f3  26803d00         CMP byte ptr ES:[DI],0x0
1010:e3f7  7513             JNZ 0x1010:e40c
1010:e3f9  8e4610           MOV ES,word ptr [BP + 0x10]
1010:e3fc  263914           CMP word ptr ES:[SI],DX
1010:e3ff  750b             JNZ 0x1010:e40c
1010:e401  8a46ff           MOV AL,byte ptr [BP + -0x1]
1010:e404  8e4618           MOV ES,word ptr [BP + 0x18]
1010:e407  268805           MOV byte ptr ES:[DI],AL
1010:e40a  eb14             JMP 0x1010:e420
LAB_1010_e40c:
1010:e40c  807eff2d         CMP byte ptr [BP + -0x1],0x2d
1010:e410  7508             JNZ 0x1010:e41a
1010:e412  b80100           MOV AX,0x1
1010:e415  c45e0a           LES BX,[BP + 0xa]
1010:e418  ebbb             JMP 0x1010:e3d5
LAB_1010_e41a:
1010:e41a  807eff2b         CMP byte ptr [BP + -0x1],0x2b
1010:e41e  7505             JNZ 0x1010:e425
LAB_1010_e420:
1010:e420  c746fc0100       MOV word ptr [BP + -0x4],0x1
LAB_1010_e425:
1010:e425  c45e1a           LES BX,[BP + 0x1a]
1010:e428  26ff07           INC word ptr ES:[BX]
1010:e42b  26ff37           PUSH word ptr ES:[BX]
1010:e42e  66ff761e         PUSH dword ptr [BP + 0x1e]
1010:e432  9a20af1010       CALLF 0x1010:af20
1010:e437  8846ff           MOV byte ptr [BP + -0x1],AL
1010:e43a  0ac0             OR AL,AL
1010:e43c  0f8551ff         JNZ 0x1010:e391
LAB_1010_e440:
1010:e440  8b46fc           MOV AX,word ptr [BP + -0x4]
1010:e443  5e               POP SI
1010:e444  5f               POP DI
1010:e445  c9               LEAVE
1010:e446  ca1c00           RETF 0x1c

; ==== vep_NextToken ====
1010:e44a  c8080100         ENTER 0x108,0x0
1010:e44e  57               PUSH DI
1010:e44f  56               PUSH SI
1010:e450  8b760e           MOV SI,word ptr [BP + 0xe]
1010:e453  c746fa0000       MOV word ptr [BP + -0x6],0x0
1010:e458  8b7e12           MOV DI,word ptr [BP + 0x12]
1010:e45b  eb20             JMP 0x1010:e47d
LAB_1010_e45e:
1010:e45e  8a46ff           MOV AL,byte ptr [BP + -0x1]
1010:e461  98               CBW
1010:e462  8bd8             MOV BX,AX
1010:e464  8a87870a         MOV AL,byte ptr [BX + 0xa87]
1010:e468  8886f8fe         MOV byte ptr [BP + 0xfef8],AL
1010:e46c  a808             TEST AL,0x8
1010:e46e  7507             JNZ 0x1010:e477
1010:e470  f686f8fe20       TEST byte ptr [BP + 0xfef8],0x20
1010:e475  741c             JZ 0x1010:e493
LAB_1010_e477:
1010:e477  8e4610           MOV ES,word ptr [BP + 0x10]
1010:e47a  26ff04           INC word ptr ES:[SI]
LAB_1010_e47d:
1010:e47d  8e4610           MOV ES,word ptr [BP + 0x10]
1010:e480  26ff34           PUSH word ptr ES:[SI]
1010:e483  ff7614           PUSH word ptr [BP + 0x14]
1010:e486  57               PUSH DI
1010:e487  9a20af1010       CALLF 0x1010:af20
1010:e48c  8846ff           MOV byte ptr [BP + -0x1],AL
1010:e48f  0ac0             OR AL,AL
1010:e491  75cb             JNZ 0x1010:e45e
LAB_1010_e493:
1010:e493  807eff00         CMP byte ptr [BP + -0x1],0x0
1010:e497  741f             JZ 0x1010:e4b8
1010:e499  8a46ff           MOV AL,byte ptr [BP + -0x1]
1010:e49c  98               CBW
1010:e49d  8bd8             MOV BX,AX
1010:e49f  8a87870a         MOV AL,byte ptr [BX + 0xa87]
1010:e4a3  8886f8fe         MOV byte ptr [BP + 0xfef8],AL
1010:e4a7  a808             TEST AL,0x8
1010:e4a9  750d             JNZ 0x1010:e4b8
1010:e4ab  f686f8fe20       TEST byte ptr [BP + 0xfef8],0x20
1010:e4b0  7506             JNZ 0x1010:e4b8
1010:e4b2  ba0100           MOV DX,0x1
1010:e4b5  eb03             JMP 0x1010:e4ba
LAB_1010_e4b8:
1010:e4b8  33d2             XOR DX,DX
LAB_1010_e4ba:
1010:e4ba  0bd2             OR DX,DX
1010:e4bc  7470             JZ 0x1010:e52e
1010:e4be  8a46ff           MOV AL,byte ptr [BP + -0x1]
1010:e4c1  98               CBW
1010:e4c2  8bd8             MOV BX,AX
1010:e4c4  f687870a07       TEST byte ptr [BX + 0xa87],0x7
1010:e4c9  7511             JNZ 0x1010:e4dc
1010:e4cb  3c2e             CMP AL,0x2e
1010:e4cd  740d             JZ 0x1010:e4dc
1010:e4cf  3c5f             CMP AL,0x5f
1010:e4d1  7409             JZ 0x1010:e4dc
1010:e4d3  3c40             CMP AL,0x40
1010:e4d5  7405             JZ 0x1010:e4dc
1010:e4d7  33f6             XOR SI,SI
1010:e4d9  eb04             JMP 0x1010:e4df
LAB_1010_e4dc:
1010:e4dc  be0100           MOV SI,0x1
LAB_1010_e4df:
1010:e4df  0bd2             OR DX,DX
1010:e4e1  744b             JZ 0x1010:e52e
1010:e4e3  8b7efa           MOV DI,word ptr [BP + -0x6]
1010:e4e6  8976fc           MOV word ptr [BP + -0x4],SI
LAB_1010_e4e9:
1010:e4e9  81fffe00         CMP DI,0xfe
1010:e4ed  7d08             JGE 0x1010:e4f7
1010:e4ef  8a46ff           MOV AL,byte ptr [BP + -0x1]
1010:e4f2  8883fafe         MOV byte ptr [BP + DI + 0xfefa],AL
1010:e4f6  47               INC DI
LAB_1010_e4f7:
1010:e4f7  c45e0e           LES BX,[BP + 0xe]
1010:e4fa  26ff07           INC word ptr ES:[BX]
1010:e4fd  26ff37           PUSH word ptr ES:[BX]
1010:e500  66ff7612         PUSH dword ptr [BP + 0x12]
1010:e504  9a20af1010       CALLF 0x1010:af20
1010:e509  8846ff           MOV byte ptr [BP + -0x1],AL
1010:e50c  98               CBW
1010:e50d  8bd8             MOV BX,AX
1010:e50f  8a87870a         MOV AL,byte ptr [BX + 0xa87]
1010:e513  8886f8fe         MOV byte ptr [BP + 0xfef8],AL
1010:e517  a807             TEST AL,0x7
1010:e519  7519             JNZ 0x1010:e534
1010:e51b  80fb2e           CMP BL,0x2e
1010:e51e  7414             JZ 0x1010:e534
1010:e520  80fb5f           CMP BL,0x5f
1010:e523  740f             JZ 0x1010:e534
1010:e525  80fb40           CMP BL,0x40
1010:e528  740a             JZ 0x1010:e534
1010:e52a  33d2             XOR DX,DX
1010:e52c  eb09             JMP 0x1010:e537
LAB_1010_e52e:
1010:e52e  8b7efa           MOV DI,word ptr [BP + -0x6]
1010:e531  eb45             JMP 0x1010:e578
LAB_1010_e534:
1010:e534  ba0100           MOV DX,0x1
LAB_1010_e537:
1010:e537  807eff00         CMP byte ptr [BP + -0x1],0x0
1010:e53b  7433             JZ 0x1010:e570
1010:e53d  3bd6             CMP DX,SI
1010:e53f  752f             JNZ 0x1010:e570
1010:e541  f686f8fe28       TEST byte ptr [BP + 0xfef8],0x28
1010:e546  7528             JNZ 0x1010:e570
1010:e548  807eff28         CMP byte ptr [BP + -0x1],0x28
1010:e54c  7416             JZ 0x1010:e564
1010:e54e  807eff29         CMP byte ptr [BP + -0x1],0x29
1010:e552  7410             JZ 0x1010:e564
1010:e554  807eff5b         CMP byte ptr [BP + -0x1],0x5b
1010:e558  740a             JZ 0x1010:e564
1010:e55a  807eff5d         CMP byte ptr [BP + -0x1],0x5d
1010:e55e  7404             JZ 0x1010:e564
1010:e560  33d2             XOR DX,DX
1010:e562  eb03             JMP 0x1010:e567
LAB_1010_e564:
1010:e564  ba0100           MOV DX,0x1
LAB_1010_e567:
1010:e567  0bd2             OR DX,DX
1010:e569  7505             JNZ 0x1010:e570
1010:e56b  ba0100           MOV DX,0x1
1010:e56e  eb02             JMP 0x1010:e572
LAB_1010_e570:
1010:e570  33d2             XOR DX,DX
LAB_1010_e572:
1010:e572  0bd2             OR DX,DX
1010:e574  0f8571ff         JNZ 0x1010:e4e9
LAB_1010_e578:
1010:e578  8a46ff           MOV AL,byte ptr [BP + -0x1]
1010:e57b  98               CBW
1010:e57c  8bd8             MOV BX,AX
1010:e57e  f687870a20       TEST byte ptr [BX + 0xa87],0x20
1010:e583  7409             JZ 0x1010:e58e
1010:e585  3c09             CMP AL,0x9
1010:e587  7405             JZ 0x1010:e58e
1010:e589  33d2             XOR DX,DX
1010:e58b  eb04             JMP 0x1010:e591
LAB_1010_e58e:
1010:e58e  ba0100           MOV DX,0x1
LAB_1010_e591:
1010:e591  83fa01           CMP DX,0x1
1010:e594  f5               CMC
1010:e595  1ac0             SBB AL,AL
1010:e597  2420             AND AL,0x20
1010:e599  8846ff           MOV byte ptr [BP + -0x1],AL
1010:e59c  8883fafe         MOV byte ptr [BP + DI + 0xfefa],AL
1010:e5a0  47               INC DI
1010:e5a1  0ac0             OR AL,AL
1010:e5a3  7405             JZ 0x1010:e5aa
1010:e5a5  c683fafe00       MOV byte ptr [BP + DI + 0xfefa],0x0
LAB_1010_e5aa:
1010:e5aa  8d86fafe         LEA AX,[BP + 0xfefa]
1010:e5ae  16               PUSH SS
1010:e5af  50               PUSH AX
1010:e5b0  66ff760a         PUSH dword ptr [BP + 0xa]
1010:e5b4  9a94b21010       CALLF 0x1010:b294
1010:e5b9  8a46ff           MOV AL,byte ptr [BP + -0x1]
1010:e5bc  5e               POP SI
1010:e5bd  5f               POP DI
1010:e5be  c9               LEAVE
1010:e5bf  ca1000           RETF 0x10

; ==== vep_ClassifyStatement ====
1010:e5c2  c80a0000         ENTER 0xa,0x0
1010:e5c6  57               PUSH DI
1010:e5c7  56               PUSH SI
1010:e5c8  c746fc0000       MOV word ptr [BP + -0x4],0x0
1010:e5cd  f606962501       TEST byte ptr [0x2596],0x1
1010:e5d2  751e             JNZ 0x1010:e5f2
1010:e5d4  800e962501       OR byte ptr [0x2596],0x1
1010:e5d9  682810           PUSH 0x1028
1010:e5dc  684000           PUSH 0x40
1010:e5df  9aeeaa1010       CALLF 0x1010:aaee
1010:e5e4  681810           PUSH 0x1018
1010:e5e7  68c479           PUSH 0x79c4
1010:e5ea  9a2c3b0010       CALLF 0x1000:3b2c
1010:e5ef  83c404           ADD SP,0x4
LAB_1010_e5f2:
1010:e5f2  33f6             XOR SI,SI
1010:e5f4  8976fa           MOV word ptr [BP + -0x6],SI
1010:e5f7  66ff760e         PUSH dword ptr [BP + 0xe]
1010:e5fb  9a8caf1010       CALLF 0x1010:af8c
1010:e600  66ff7612         PUSH dword ptr [BP + 0x12]
1010:e604  9a8caf1010       CALLF 0x1010:af8c
1010:e609  66ff760a         PUSH dword ptr [BP + 0xa]
1010:e60d  9a8caf1010       CALLF 0x1010:af8c
1010:e612  b84000           MOV AX,0x40
1010:e615  b92810           MOV CX,0x1028
1010:e618  8946f6           MOV word ptr [BP + -0xa],AX
1010:e61b  894ef8           MOV word ptr [BP + -0x8],CX
LAB_1010_e61e:
1010:e61e  66ff761a         PUSH dword ptr [BP + 0x1a]
1010:e622  66ff7616         PUSH dword ptr [BP + 0x16]
1010:e626  66ff76f6         PUSH dword ptr [BP + -0xa]
1010:e62a  66ff7606         PUSH dword ptr [BP + 0x6]
1010:e62e  9a4ae41010       CALLF 0x1010:e44a
1010:e633  8846ff           MOV byte ptr [BP + -0x1],AL
1010:e636  66ff76f6         PUSH dword ptr [BP + -0xa]
1010:e63a  9a78af1010       CALLF 0x1010:af78
1010:e63f  3d0100           CMP AX,0x1
1010:e642  1bff             SBB DI,DI
1010:e644  f7df             NEG DI
1010:e646  0bff             OR DI,DI
1010:e648  0f843e02         JZ 0x1010:e88a
1010:e64c  807eff00         CMP byte ptr [BP + -0x1],0x0
1010:e650  0f847a01         JZ 0x1010:e7ce
1010:e654  681810           PUSH 0x1018
1010:e657  68707b           PUSH 0x7b70
1010:e65a  66ff76f6         PUSH dword ptr [BP + -0xa]
1010:e65e  9a22b01010       CALLF 0x1010:b022
1010:e663  0bc0             OR AX,AX
1010:e665  7411             JZ 0x1010:e678
LAB_1010_e667:
1010:e667  83ce04           OR SI,0x4
LAB_1010_e66a:
1010:e66a  c746fc0100       MOV word ptr [BP + -0x4],0x1
1010:e66f  33ff             XOR DI,DI
1010:e671  897efa           MOV word ptr [BP + -0x6],DI
1010:e674  e9d701           JMP 0x1010:e84e
LAB_1010_e678:
1010:e678  681810           PUSH 0x1018
1010:e67b  68747b           PUSH 0x7b74
1010:e67e  66ff76f6         PUSH dword ptr [BP + -0xa]
1010:e682  9a22b01010       CALLF 0x1010:b022
1010:e687  0bc0             OR AX,AX
1010:e689  75dc             JNZ 0x1010:e667
1010:e68b  681810           PUSH 0x1018
1010:e68e  68787b           PUSH 0x7b78
1010:e691  66ff76f6         PUSH dword ptr [BP + -0xa]
1010:e695  9a22b01010       CALLF 0x1010:b022
1010:e69a  0bc0             OR AX,AX
1010:e69c  75c9             JNZ 0x1010:e667
1010:e69e  681810           PUSH 0x1018
1010:e6a1  687e7b           PUSH 0x7b7e
1010:e6a4  66ff76f6         PUSH dword ptr [BP + -0xa]
1010:e6a8  9a22b01010       CALLF 0x1010:b022
1010:e6ad  0bc0             OR AX,AX
1010:e6af  75b6             JNZ 0x1010:e667
1010:e6b1  681810           PUSH 0x1018
1010:e6b4  68867b           PUSH 0x7b86
1010:e6b7  66ff76f6         PUSH dword ptr [BP + -0xa]
1010:e6bb  9a22b01010       CALLF 0x1010:b022
1010:e6c0  0bc0             OR AX,AX
1010:e6c2  7408             JZ 0x1010:e6cc
1010:e6c4  83ce04           OR SI,0x4
1010:e6c7  83f608           XOR SI,0x8
1010:e6ca  eb9e             JMP 0x1010:e66a
LAB_1010_e6cc:
1010:e6cc  681810           PUSH 0x1018
1010:e6cf  688e7b           PUSH 0x7b8e
1010:e6d2  66ff76f6         PUSH dword ptr [BP + -0xa]
1010:e6d6  9a22b01010       CALLF 0x1010:b022
1010:e6db  0bc0             OR AX,AX
1010:e6dd  7415             JZ 0x1010:e6f4
1010:e6df  681810           PUSH 0x1018
1010:e6e2  68947b           PUSH 0x7b94
LAB_1010_e6e5:
1010:e6e5  66ff76f6         PUSH dword ptr [BP + -0xa]
1010:e6e9  9a94b21010       CALLF 0x1010:b294
1010:e6ee  bf0100           MOV DI,0x1
1010:e6f1  e95a01           JMP 0x1010:e84e
LAB_1010_e6f4:
1010:e6f4  681810           PUSH 0x1018
1010:e6f7  689c7b           PUSH 0x7b9c
1010:e6fa  66ff76f6         PUSH dword ptr [BP + -0xa]
1010:e6fe  9a22b01010       CALLF 0x1010:b022
1010:e703  0bc0             OR AX,AX
1010:e705  740d             JZ 0x1010:e714
1010:e707  83ce10           OR SI,0x10
LAB_1010_e70a:
1010:e70a  c746fa0100       MOV word ptr [BP + -0x6],0x1
LAB_1010_e70f:
1010:e70f  33ff             XOR DI,DI
1010:e711  e93a01           JMP 0x1010:e84e
LAB_1010_e714:
1010:e714  681810           PUSH 0x1018
1010:e717  68a27b           PUSH 0x7ba2
1010:e71a  66ff76f6         PUSH dword ptr [BP + -0xa]
1010:e71e  9a22b01010       CALLF 0x1010:b022
1010:e723  0bc0             OR AX,AX
1010:e725  7405             JZ 0x1010:e72c
1010:e727  83ce20           OR SI,0x20
1010:e72a  ebde             JMP 0x1010:e70a
LAB_1010_e72c:
1010:e72c  681810           PUSH 0x1018
1010:e72f  68aa7b           PUSH 0x7baa
1010:e732  66ff76f6         PUSH dword ptr [BP + -0xa]
1010:e736  9a22b01010       CALLF 0x1010:b022
1010:e73b  0bc0             OR AX,AX
1010:e73d  7405             JZ 0x1010:e744
LAB_1010_e73f:
1010:e73f  83ce40           OR SI,0x40
1010:e742  ebcb             JMP 0x1010:e70f
LAB_1010_e744:
1010:e744  681810           PUSH 0x1018
1010:e747  68b27b           PUSH 0x7bb2
1010:e74a  66ff76f6         PUSH dword ptr [BP + -0xa]
1010:e74e  9a22b01010       CALLF 0x1010:b022
1010:e753  0bc0             OR AX,AX
1010:e755  7407             JZ 0x1010:e75e
LAB_1010_e757:
1010:e757  81ce8000         OR SI,0x80
1010:e75b  ebb2             JMP 0x1010:e70f
LAB_1010_e75e:
1010:e75e  681810           PUSH 0x1018
1010:e761  68b87b           PUSH 0x7bb8
1010:e764  66ff76f6         PUSH dword ptr [BP + -0xa]
1010:e768  9a22b01010       CALLF 0x1010:b022
1010:e76d  0bc0             OR AX,AX
1010:e76f  7407             JZ 0x1010:e778
LAB_1010_e771:
1010:e771  81ce0001         OR SI,0x100
1010:e775  eb98             JMP 0x1010:e70f
LAB_1010_e778:
1010:e778  681810           PUSH 0x1018
1010:e77b  68c47b           PUSH 0x7bc4
1010:e77e  66ff76f6         PUSH dword ptr [BP + -0xa]
1010:e782  9a22b01010       CALLF 0x1010:b022
1010:e787  0bc0             OR AX,AX
1010:e789  7425             JZ 0x1010:e7b0
1010:e78b  668b4606         MOV EAX,dword ptr [BP + 0x6]
1010:e78f  051800           ADD AX,0x18
1010:e792  6650             PUSH EAX
1010:e794  66ff76f6         PUSH dword ptr [BP + -0xa]
1010:e798  9a9ab11010       CALLF 0x1010:b19a
1010:e79d  680810           PUSH 0x1008
1010:e7a0  689ac8           PUSH -0x3766
1010:e7a3  66ff76f6         PUSH dword ptr [BP + -0xa]
1010:e7a7  9a92b41010       CALLF 0x1010:b492
1010:e7ac  e99f00           JMP 0x1010:e84e
LAB_1010_e7b0:
1010:e7b0  681810           PUSH 0x1018
1010:e7b3  68c87b           PUSH 0x7bc8
1010:e7b6  66ff76f6         PUSH dword ptr [BP + -0xa]
1010:e7ba  9a22b01010       CALLF 0x1010:b022
1010:e7bf  0bc0             OR AX,AX
1010:e7c1  0f848900         JZ 0x1010:e84e
1010:e7c5  33ff             XOR DI,DI
1010:e7c7  897efc           MOV word ptr [BP + -0x4],DI
1010:e7ca  e98100           JMP 0x1010:e84e
LAB_1010_e7ce:
1010:e7ce  681810           PUSH 0x1018
1010:e7d1  68ce7b           PUSH 0x7bce
1010:e7d4  66ff76f6         PUSH dword ptr [BP + -0xa]
1010:e7d8  9a22b01010       CALLF 0x1010:b022
1010:e7dd  0bc0             OR AX,AX
1010:e7df  7409             JZ 0x1010:e7ea
1010:e7e1  681810           PUSH 0x1018
1010:e7e4  68d27b           PUSH 0x7bd2
1010:e7e7  e9fbfe           JMP 0x1010:e6e5
LAB_1010_e7ea:
1010:e7ea  681810           PUSH 0x1018
1010:e7ed  68da7b           PUSH 0x7bda
1010:e7f0  66ff76f6         PUSH dword ptr [BP + -0xa]
1010:e7f4  9a22b01010       CALLF 0x1010:b022
1010:e7f9  0bc0             OR AX,AX
1010:e7fb  0f8540ff         JNZ 0x1010:e73f
1010:e7ff  681810           PUSH 0x1018
1010:e802  68e27b           PUSH 0x7be2
1010:e805  66ff76f6         PUSH dword ptr [BP + -0xa]
1010:e809  9a22b01010       CALLF 0x1010:b022
1010:e80e  0bc0             OR AX,AX
1010:e810  0f8543ff         JNZ 0x1010:e757
1010:e814  681810           PUSH 0x1018
1010:e817  68e87b           PUSH 0x7be8
1010:e81a  66ff76f6         PUSH dword ptr [BP + -0xa]
1010:e81e  9a22b01010       CALLF 0x1010:b022
1010:e823  0bc0             OR AX,AX
1010:e825  0f8548ff         JNZ 0x1010:e771
1010:e829  681810           PUSH 0x1018
1010:e82c  68f47b           PUSH 0x7bf4
1010:e82f  66ff76f6         PUSH dword ptr [BP + -0xa]
1010:e833  9a22b01010       CALLF 0x1010:b022
1010:e838  0bc0             OR AX,AX
1010:e83a  7412             JZ 0x1010:e84e
1010:e83c  668b4606         MOV EAX,dword ptr [BP + 0x6]
1010:e840  051800           ADD AX,0x18
1010:e843  6650             PUSH EAX
1010:e845  66ff76f6         PUSH dword ptr [BP + -0xa]
1010:e849  9a9ab11010       CALLF 0x1010:b19a
LAB_1010_e84e:
1010:e84e  0bff             OR DI,DI
1010:e850  7438             JZ 0x1010:e88a
1010:e852  837efa00         CMP word ptr [BP + -0x6],0x0
1010:e856  7412             JZ 0x1010:e86a
1010:e858  66ff76f6         PUSH dword ptr [BP + -0xa]
1010:e85c  66ff760a         PUSH dword ptr [BP + 0xa]
1010:e860  9a98b31010       CALLF 0x1010:b398
1010:e865  83ce02           OR SI,0x2
1010:e868  eb20             JMP 0x1010:e88a
LAB_1010_e86a:
1010:e86a  837efc00         CMP word ptr [BP + -0x4],0x0
1010:e86e  740a             JZ 0x1010:e87a
1010:e870  66ff76f6         PUSH dword ptr [BP + -0xa]
1010:e874  66ff7612         PUSH dword ptr [BP + 0x12]
1010:e878  eb08             JMP 0x1010:e882
LAB_1010_e87a:
1010:e87a  66ff76f6         PUSH dword ptr [BP + -0xa]
1010:e87e  66ff760e         PUSH dword ptr [BP + 0xe]
LAB_1010_e882:
1010:e882  9a98b31010       CALLF 0x1010:b398
1010:e887  83ce01           OR SI,0x1
LAB_1010_e88a:
1010:e88a  807eff00         CMP byte ptr [BP + -0x1],0x0
1010:e88e  0f858cfd         JNZ 0x1010:e61e
1010:e892  8bc6             MOV AX,SI
1010:e894  5e               POP SI
1010:e895  5f               POP DI
1010:e896  c9               LEAVE
1010:e897  ca1800           RETF 0x18

; ==== vetnode_GetName ====
1010:e89a  55               PUSH BP
1010:e89b  8bec             MOV BP,SP
1010:e89d  668b4606         MOV EAX,dword ptr [BP + 0x6]
1010:e8a1  051800           ADD AX,0x18
1010:e8a4  6650             PUSH EAX
1010:e8a6  9a58af1010       CALLF 0x1010:af58
1010:e8ab  c9               LEAVE
1010:e8ac  ca0400           RETF 0x4

; ==== vetnode_GetString1 ====
1010:e8b0  55               PUSH BP
1010:e8b1  8bec             MOV BP,SP
1010:e8b3  668b4606         MOV EAX,dword ptr [BP + 0x6]
1010:e8b7  054800           ADD AX,0x48
1010:e8ba  6650             PUSH EAX
1010:e8bc  9a58af1010       CALLF 0x1010:af58
1010:e8c1  c9               LEAVE
1010:e8c2  ca0400           RETF 0x4

; ==== FUN_1010_e8c6 ====
1010:e8c6  55               PUSH BP
1010:e8c7  8bec             MOV BP,SP
1010:e8c9  668b4606         MOV EAX,dword ptr [BP + 0x6]
1010:e8cd  056c00           ADD AX,0x6c
1010:e8d0  6650             PUSH EAX
1010:e8d2  9a58af1010       CALLF 0x1010:af58
1010:e8d7  c9               LEAVE
1010:e8d8  ca0400           RETF 0x4

; ==== vetnode_AppendName ====
1010:e8dc  55               PUSH BP
1010:e8dd  8bec             MOV BP,SP
1010:e8df  66ff760a         PUSH dword ptr [BP + 0xa]
1010:e8e3  668b4606         MOV EAX,dword ptr [BP + 0x6]
1010:e8e7  051800           ADD AX,0x18
1010:e8ea  6650             PUSH EAX
1010:e8ec  9a94b21010       CALLF 0x1010:b294
1010:e8f1  c9               LEAVE
1010:e8f2  ca0800           RETF 0x8

; ==== vep_TrimLine ====
1010:e8f6  c8060000         ENTER 0x6,0x0
1010:e8fa  57               PUSH DI
1010:e8fb  56               PUSH SI
1010:e8fc  c57e06           LDS DI,[BP + 0x6]
1010:e8ff  33f6             XOR SI,SI
1010:e901  80bdc40000       CMP byte ptr [DI + 0xc4],0x0
1010:e906  740f             JZ 0x1010:e917
LAB_1010_e908:
1010:e908  8d9dc400         LEA BX,[DI + 0xc4]
1010:e90c  803820           CMP byte ptr [BX + SI],0x20
1010:e90f  7d06             JGE 0x1010:e917
1010:e911  46               INC SI
1010:e912  803800           CMP byte ptr [BX + SI],0x0
1010:e915  75f1             JNZ 0x1010:e908
LAB_1010_e917:
1010:e917  8d9dc400         LEA BX,[DI + 0xc4]
1010:e91b  803800           CMP byte ptr [BX + SI],0x0
1010:e91e  7506             JNZ 0x1010:e926
LAB_1010_e920:
1010:e920  33c0             XOR AX,AX
1010:e922  e9a900           JMP 0x1010:e9ce
LAB_1010_e926:
1010:e926  8bce             MOV CX,SI
1010:e928  46               INC SI
1010:e929  03d9             ADD BX,CX
1010:e92b  803f40           CMP byte ptr [BX],0x40
1010:e92e  75f0             JNZ 0x1010:e920
1010:e930  8d9dc400         LEA BX,[DI + 0xc4]
1010:e934  803800           CMP byte ptr [BX + SI],0x0
1010:e937  740b             JZ 0x1010:e944
LAB_1010_e939:
1010:e939  803820           CMP byte ptr [BX + SI],0x20
1010:e93c  7d06             JGE 0x1010:e944
1010:e93e  46               INC SI
1010:e93f  803800           CMP byte ptr [BX + SI],0x0
1010:e942  75f5             JNZ 0x1010:e939
LAB_1010_e944:
1010:e944  803800           CMP byte ptr [BX + SI],0x0
1010:e947  74d7             JZ 0x1010:e920
1010:e949  8976fa           MOV word ptr [BP + -0x6],SI
LAB_1010_e94c:
1010:e94c  8d9dc400         LEA BX,[DI + 0xc4]
1010:e950  803800           CMP byte ptr [BX + SI],0x0
1010:e953  7421             JZ 0x1010:e976
1010:e955  803820           CMP byte ptr [BX + SI],0x20
1010:e958  7e1c             JLE 0x1010:e976
1010:e95a  8a00             MOV AL,byte ptr [BX + SI]
1010:e95c  8846ff           MOV byte ptr [BP + -0x1],AL
1010:e95f  46               INC SI
1010:e960  98               CBW
1010:e961  8bd8             MOV BX,AX
1010:e963  36f687870a07     TEST byte ptr SS:[BX + 0xa87],0x7
1010:e969  75e1             JNZ 0x1010:e94c
1010:e96b  3c5f             CMP AL,0x5f
1010:e96d  74dd             JZ 0x1010:e94c
1010:e96f  3c2e             CMP AL,0x2e
1010:e971  74d9             JZ 0x1010:e94c
1010:e973  ebab             JMP 0x1010:e920
LAB_1010_e976:
1010:e976  8976fc           MOV word ptr [BP + -0x4],SI
LAB_1010_e979:
1010:e979  8d9dc400         LEA BX,[DI + 0xc4]
1010:e97d  803800           CMP byte ptr [BX + SI],0x0
1010:e980  740c             JZ 0x1010:e98e
1010:e982  8bce             MOV CX,SI
1010:e984  46               INC SI
1010:e985  03d9             ADD BX,CX
1010:e987  803f20           CMP byte ptr [BX],0x20
1010:e98a  7eed             JLE 0x1010:e979
1010:e98c  eb92             JMP 0x1010:e920
LAB_1010_e98e:
1010:e98e  33f6             XOR SI,SI
1010:e990  8b4efa           MOV CX,word ptr [BP + -0x6]
1010:e993  394efc           CMP word ptr [BP + -0x4],CX
1010:e996  7e2d             JLE 0x1010:e9c5
LAB_1010_e998:
1010:e998  8d9dc400         LEA BX,[DI + 0xc4]
1010:e99c  03d9             ADD BX,CX
1010:e99e  8a07             MOV AL,byte ptr [BX]
1010:e9a0  8846ff           MOV byte ptr [BP + -0x1],AL
1010:e9a3  41               INC CX
1010:e9a4  98               CBW
1010:e9a5  8bd8             MOV BX,AX
1010:e9a7  36f687870a02     TEST byte ptr SS:[BX + 0xa87],0x2
1010:e9ad  7407             JZ 0x1010:e9b6
1010:e9af  8bdf             MOV BX,DI
1010:e9b1  2c20             SUB AL,0x20
1010:e9b3  eb06             JMP 0x1010:e9bb
LAB_1010_e9b6:
1010:e9b6  8bdf             MOV BX,DI
1010:e9b8  8a46ff           MOV AL,byte ptr [BP + -0x1]
LAB_1010_e9bb:
1010:e9bb  8880c400         MOV byte ptr [BX + SI + 0xc4],AL
1010:e9bf  46               INC SI
1010:e9c0  394efc           CMP word ptr [BP + -0x4],CX
1010:e9c3  7fd3             JG 0x1010:e998
LAB_1010_e9c5:
1010:e9c5  8bdf             MOV BX,DI
1010:e9c7  b80100           MOV AX,0x1
1010:e9ca  88a0c400         MOV byte ptr [BX + SI + 0xc4],AH
LAB_1010_e9ce:
1010:e9ce  16               PUSH SS
1010:e9cf  1f               POP DS
1010:e9d0  5e               POP SI
1010:e9d1  5f               POP DI
1010:e9d2  c9               LEAVE
1010:e9d3  ca0400           RETF 0x4

; ==== vep_ParseHeader ====
1010:e9d6  c8040100         ENTER 0x104,0x0
1010:e9da  57               PUSH DI
1010:e9db  56               PUSH SI
1010:e9dc  c44e06           LES CX,[BP + 0x6]
1010:e9df  33ff             XOR DI,DI
1010:e9e1  897efc           MOV word ptr [BP + -0x4],DI
1010:e9e4  8bd9             MOV BX,CX
1010:e9e6  2680bfc40000     CMP byte ptr ES:[BX + 0xc4],0x0
1010:e9ec  7423             JZ 0x1010:ea11
1010:e9ee  8db6fcfe         LEA SI,[BP + 0xfefc]
LAB_1010_e9f2:
1010:e9f2  8bd9             MOV BX,CX
1010:e9f4  81c3c400         ADD BX,0xc4
1010:e9f8  26803920         CMP byte ptr ES:[BX + DI],0x20
1010:e9fc  7e13             JLE 0x1010:ea11
1010:e9fe  8bd9             MOV BX,CX
1010:ea00  81c3c400         ADD BX,0xc4
1010:ea04  268a01           MOV AL,byte ptr ES:[BX + DI]
1010:ea07  8804             MOV byte ptr [SI],AL
1010:ea09  46               INC SI
1010:ea0a  47               INC DI
1010:ea0b  26803900         CMP byte ptr ES:[BX + DI],0x0
1010:ea0f  75e1             JNZ 0x1010:e9f2
LAB_1010_ea11:
1010:ea11  c683fcfe00       MOV byte ptr [BP + DI + 0xfefc],0x0
1010:ea16  8d86fcfe         LEA AX,[BP + 0xfefc]
1010:ea1a  8cd1             MOV CX,SS
1010:ea1c  8bf0             MOV SI,AX
1010:ea1e  8ed9             MOV DS,CX
1010:ea20  897efe           MOV word ptr [BP + -0x2],DI
1010:ea23  8bd8             MOV BX,AX
1010:ea25  803f00           CMP byte ptr [BX],0x0
1010:ea28  7416             JZ 0x1010:ea40
LAB_1010_ea2a:
1010:ea2a  8a04             MOV AL,byte ptr [SI]
1010:ea2c  98               CBW
1010:ea2d  8bd8             MOV BX,AX
1010:ea2f  36f687870a02     TEST byte ptr SS:[BX + 0xa87],0x2
1010:ea35  7403             JZ 0x1010:ea3a
1010:ea37  802c20           SUB byte ptr [SI],0x20
LAB_1010_ea3a:
1010:ea3a  46               INC SI
1010:ea3b  803c00           CMP byte ptr [SI],0x0
1010:ea3e  75ea             JNZ 0x1010:ea2a
LAB_1010_ea40:
1010:ea40  8e5e08           MOV DS,word ptr [BP + 0x8]
1010:ea43  bb4e7c           MOV BX,0x7c4e
1010:ea46  b81810           MOV AX,0x1018
1010:ea49  1e               PUSH DS
1010:ea4a  8bfb             MOV DI,BX
1010:ea4c  8db6fcfe         LEA SI,[BP + 0xfefc]
1010:ea50  8ec0             MOV ES,AX
1010:ea52  8cd1             MOV CX,SS
1010:ea54  8ed9             MOV DS,CX
1010:ea56  b9ffff           MOV CX,0xffff
1010:ea59  33c0             XOR AX,AX
1010:ea5b  f2ae             SCASB.REPNE ES:DI
1010:ea5d  f7d1             NOT CX
1010:ea5f  2bf9             SUB DI,CX
1010:ea61  f3a6             CMPSB.REPE ES:DI,SI
1010:ea63  7405             JZ 0x1010:ea6a
1010:ea65  1bc0             SBB AX,AX
1010:ea67  1dffff           SBB AX,0xffff
LAB_1010_ea6a:
1010:ea6a  1f               POP DS
1010:ea6b  0bc0             OR AX,AX
1010:ea6d  7507             JNZ 0x1010:ea76
1010:ea6f  b98000           MOV CX,0x80
1010:ea72  e95c01           JMP 0x1010:ebd1
LAB_1010_ea76:
1010:ea76  bb547c           MOV BX,0x7c54
1010:ea79  b81810           MOV AX,0x1018
1010:ea7c  1e               PUSH DS
1010:ea7d  8bfb             MOV DI,BX
1010:ea7f  8db6fcfe         LEA SI,[BP + 0xfefc]
1010:ea83  8ec0             MOV ES,AX
1010:ea85  8cd1             MOV CX,SS
1010:ea87  8ed9             MOV DS,CX
1010:ea89  b9ffff           MOV CX,0xffff
1010:ea8c  33c0             XOR AX,AX
1010:ea8e  f2ae             SCASB.REPNE ES:DI
1010:ea90  f7d1             NOT CX
1010:ea92  2bf9             SUB DI,CX
1010:ea94  f3a6             CMPSB.REPE ES:DI,SI
1010:ea96  7405             JZ 0x1010:ea9d
1010:ea98  1bc0             SBB AX,AX
1010:ea9a  1dffff           SBB AX,0xffff
LAB_1010_ea9d:
1010:ea9d  1f               POP DS
1010:ea9e  0bc0             OR AX,AX
1010:eaa0  7506             JNZ 0x1010:eaa8
1010:eaa2  b90200           MOV CX,0x2
1010:eaa5  e92901           JMP 0x1010:ebd1
LAB_1010_eaa8:
1010:eaa8  bb5a7c           MOV BX,0x7c5a
1010:eaab  b81810           MOV AX,0x1018
1010:eaae  1e               PUSH DS
1010:eaaf  8bfb             MOV DI,BX
1010:eab1  8db6fcfe         LEA SI,[BP + 0xfefc]
1010:eab5  8ec0             MOV ES,AX
1010:eab7  8cd1             MOV CX,SS
1010:eab9  8ed9             MOV DS,CX
1010:eabb  b9ffff           MOV CX,0xffff
1010:eabe  33c0             XOR AX,AX
1010:eac0  f2ae             SCASB.REPNE ES:DI
1010:eac2  f7d1             NOT CX
1010:eac4  2bf9             SUB DI,CX
1010:eac6  f3a6             CMPSB.REPE ES:DI,SI
1010:eac8  7405             JZ 0x1010:eacf
1010:eaca  1bc0             SBB AX,AX
1010:eacc  1dffff           SBB AX,0xffff
LAB_1010_eacf:
1010:eacf  1f               POP DS
1010:ead0  0bc0             OR AX,AX
1010:ead2  7506             JNZ 0x1010:eada
1010:ead4  b90400           MOV CX,0x4
1010:ead7  e9f700           JMP 0x1010:ebd1
LAB_1010_eada:
1010:eada  bb607c           MOV BX,0x7c60
1010:eadd  b81810           MOV AX,0x1018
1010:eae0  1e               PUSH DS
1010:eae1  8bfb             MOV DI,BX
1010:eae3  8db6fcfe         LEA SI,[BP + 0xfefc]
1010:eae7  8ec0             MOV ES,AX
1010:eae9  8cd1             MOV CX,SS
1010:eaeb  8ed9             MOV DS,CX
1010:eaed  b9ffff           MOV CX,0xffff
1010:eaf0  33c0             XOR AX,AX
1010:eaf2  f2ae             SCASB.REPNE ES:DI
1010:eaf4  f7d1             NOT CX
1010:eaf6  2bf9             SUB DI,CX
1010:eaf8  f3a6             CMPSB.REPE ES:DI,SI
1010:eafa  7405             JZ 0x1010:eb01
1010:eafc  1bc0             SBB AX,AX
1010:eafe  1dffff           SBB AX,0xffff
LAB_1010_eb01:
1010:eb01  1f               POP DS
1010:eb02  0bc0             OR AX,AX
1010:eb04  7506             JNZ 0x1010:eb0c
1010:eb06  b90800           MOV CX,0x8
1010:eb09  e9c500           JMP 0x1010:ebd1
LAB_1010_eb0c:
1010:eb0c  bb667c           MOV BX,0x7c66
1010:eb0f  b81810           MOV AX,0x1018
1010:eb12  1e               PUSH DS
1010:eb13  8bfb             MOV DI,BX
1010:eb15  8db6fcfe         LEA SI,[BP + 0xfefc]
1010:eb19  8ec0             MOV ES,AX
1010:eb1b  8cd1             MOV CX,SS
1010:eb1d  8ed9             MOV DS,CX
1010:eb1f  b9ffff           MOV CX,0xffff
1010:eb22  33c0             XOR AX,AX
1010:eb24  f2ae             SCASB.REPNE ES:DI
1010:eb26  f7d1             NOT CX
1010:eb28  2bf9             SUB DI,CX
1010:eb2a  f3a6             CMPSB.REPE ES:DI,SI
1010:eb2c  7405             JZ 0x1010:eb33
1010:eb2e  1bc0             SBB AX,AX
1010:eb30  1dffff           SBB AX,0xffff
LAB_1010_eb33:
1010:eb33  1f               POP DS
1010:eb34  0bc0             OR AX,AX
1010:eb36  7506             JNZ 0x1010:eb3e
1010:eb38  b92000           MOV CX,0x20
1010:eb3b  e99300           JMP 0x1010:ebd1
LAB_1010_eb3e:
1010:eb3e  bb6c7c           MOV BX,0x7c6c
1010:eb41  b81810           MOV AX,0x1018
1010:eb44  1e               PUSH DS
1010:eb45  8bfb             MOV DI,BX
1010:eb47  8db6fcfe         LEA SI,[BP + 0xfefc]
1010:eb4b  8ec0             MOV ES,AX
1010:eb4d  8cd1             MOV CX,SS
1010:eb4f  8ed9             MOV DS,CX
1010:eb51  b9ffff           MOV CX,0xffff
1010:eb54  33c0             XOR AX,AX
1010:eb56  f2ae             SCASB.REPNE ES:DI
1010:eb58  f7d1             NOT CX
1010:eb5a  2bf9             SUB DI,CX
1010:eb5c  f3a6             CMPSB.REPE ES:DI,SI
1010:eb5e  7405             JZ 0x1010:eb65
1010:eb60  1bc0             SBB AX,AX
1010:eb62  1dffff           SBB AX,0xffff
LAB_1010_eb65:
1010:eb65  1f               POP DS
1010:eb66  0bc0             OR AX,AX
1010:eb68  7506             JNZ 0x1010:eb70
1010:eb6a  b94000           MOV CX,0x40
1010:eb6d  eb62             JMP 0x1010:ebd1
LAB_1010_eb70:
1010:eb70  bb747c           MOV BX,0x7c74
1010:eb73  b81810           MOV AX,0x1018
1010:eb76  1e               PUSH DS
1010:eb77  8bfb             MOV DI,BX
1010:eb79  8db6fcfe         LEA SI,[BP + 0xfefc]
1010:eb7d  8ec0             MOV ES,AX
1010:eb7f  8cd1             MOV CX,SS
1010:eb81  8ed9             MOV DS,CX
1010:eb83  b9ffff           MOV CX,0xffff
1010:eb86  33c0             XOR AX,AX
1010:eb88  f2ae             SCASB.REPNE ES:DI
1010:eb8a  f7d1             NOT CX
1010:eb8c  2bf9             SUB DI,CX
1010:eb8e  f3a6             CMPSB.REPE ES:DI,SI
1010:eb90  7405             JZ 0x1010:eb97
1010:eb92  1bc0             SBB AX,AX
1010:eb94  1dffff           SBB AX,0xffff
LAB_1010_eb97:
1010:eb97  1f               POP DS
1010:eb98  0bc0             OR AX,AX
1010:eb9a  7506             JNZ 0x1010:eba2
1010:eb9c  b98100           MOV CX,0x81
1010:eb9f  eb30             JMP 0x1010:ebd1
LAB_1010_eba2:
1010:eba2  bb7a7c           MOV BX,0x7c7a
1010:eba5  b81810           MOV AX,0x1018
1010:eba8  1e               PUSH DS
1010:eba9  8bfb             MOV DI,BX
1010:ebab  8db6fcfe         LEA SI,[BP + 0xfefc]
1010:ebaf  8ec0             MOV ES,AX
1010:ebb1  8cd1             MOV CX,SS
1010:ebb3  8ed9             MOV DS,CX
1010:ebb5  b9ffff           MOV CX,0xffff
1010:ebb8  33c0             XOR AX,AX
1010:ebba  f2ae             SCASB.REPNE ES:DI
1010:ebbc  f7d1             NOT CX
1010:ebbe  2bf9             SUB DI,CX
1010:ebc0  f3a6             CMPSB.REPE ES:DI,SI
1010:ebc2  7405             JZ 0x1010:ebc9
1010:ebc4  1bc0             SBB AX,AX
1010:ebc6  1dffff           SBB AX,0xffff
LAB_1010_ebc9:
1010:ebc9  1f               POP DS
1010:ebca  0bc0             OR AX,AX
1010:ebcc  751c             JNZ 0x1010:ebea
1010:ebce  b98200           MOV CX,0x82
LAB_1010_ebd1:
1010:ebd1  0bc9             OR CX,CX
1010:ebd3  746c             JZ 0x1010:ec41
1010:ebd5  8b5e06           MOV BX,word ptr [BP + 0x6]
1010:ebd8  898fba00         MOV word ptr [BX + 0xba],CX
1010:ebdc  81c3c400         ADD BX,0xc4
1010:ebe0  8b76fe           MOV SI,word ptr [BP + -0x2]
1010:ebe3  803800           CMP byte ptr [BX + SI],0x0
1010:ebe6  7408             JZ 0x1010:ebf0
1010:ebe8  eb0e             JMP 0x1010:ebf8
LAB_1010_ebea:
1010:ebea  8b4efc           MOV CX,word ptr [BP + -0x4]
1010:ebed  ebe2             JMP 0x1010:ebd1
LAB_1010_ebf0:
1010:ebf0  8b4e06           MOV CX,word ptr [BP + 0x6]
1010:ebf3  8bfe             MOV DI,SI
1010:ebf5  eb1d             JMP 0x1010:ec14
LAB_1010_ebf8:
1010:ebf8  8bfe             MOV DI,SI
1010:ebfa  8b4e06           MOV CX,word ptr [BP + 0x6]
LAB_1010_ebfd:
1010:ebfd  8bd9             MOV BX,CX
1010:ebff  81c3c400         ADD BX,0xc4
1010:ec03  803920           CMP byte ptr [BX + DI],0x20
1010:ec06  7f0c             JG 0x1010:ec14
1010:ec08  8bd9             MOV BX,CX
1010:ec0a  81c3c400         ADD BX,0xc4
1010:ec0e  47               INC DI
1010:ec0f  803900           CMP byte ptr [BX + DI],0x0
1010:ec12  75e9             JNZ 0x1010:ebfd
LAB_1010_ec14:
1010:ec14  33f6             XOR SI,SI
1010:ec16  8bd9             MOV BX,CX
1010:ec18  81c3c400         ADD BX,0xc4
1010:ec1c  803900           CMP byte ptr [BX + DI],0x0
1010:ec1f  7419             JZ 0x1010:ec3a
LAB_1010_ec21:
1010:ec21  8bd9             MOV BX,CX
1010:ec23  81c3c400         ADD BX,0xc4
1010:ec27  8a01             MOV AL,byte ptr [BX + DI]
1010:ec29  8bd3             MOV DX,BX
1010:ec2b  8bd9             MOV BX,CX
1010:ec2d  8880c400         MOV byte ptr [BX + SI + 0xc4],AL
1010:ec31  46               INC SI
1010:ec32  8bda             MOV BX,DX
1010:ec34  47               INC DI
1010:ec35  803900           CMP byte ptr [BX + DI],0x0
1010:ec38  75e7             JNZ 0x1010:ec21
LAB_1010_ec3a:
1010:ec3a  8bd9             MOV BX,CX
1010:ec3c  c680c40000       MOV byte ptr [BX + SI + 0xc4],0x0
LAB_1010_ec41:
1010:ec41  16               PUSH SS
1010:ec42  1f               POP DS
1010:ec43  5e               POP SI
1010:ec44  5f               POP DI
1010:ec45  c9               LEAVE
1010:ec46  ca0400           RETF 0x4

; ==== vep_ReadSourceLine ====
1010:ec4a  c80c0000         ENTER 0xc,0x0
1010:ec4e  57               PUSH DI
1010:ec4f  56               PUSH SI
1010:ec50  c45e0a           LES BX,[BP + 0xa]
1010:ec53  26ff4704         INC word ptr ES:[BX + 0x4]
1010:ec57  8b7e06           MOV DI,word ptr [BP + 0x6]
1010:ec5a  8bc7             MOV AX,DI
1010:ec5c  8b5608           MOV DX,word ptr [BP + 0x8]
1010:ec5f  05c400           ADD AX,0xc4
1010:ec62  52               PUSH DX
1010:ec63  50               PUSH AX
1010:ec64  66680a000001     PUSH 0x100000a
1010:ec6a  66ff760a         PUSH dword ptr [BP + 0xa]
1010:ec6e  9a74180010       CALLF 0x1000:1874
1010:ec73  8bf0             MOV SI,AX
1010:ec75  8956fe           MOV word ptr [BP + -0x2],DX
1010:ec78  8ec2             MOV ES,DX
1010:ec7a  26c41c           LES BX,ES:[SI]
1010:ec7d  26034702         ADD AX,word ptr ES:[BX + 0x2]
1010:ec81  8ec2             MOV ES,DX
1010:ec83  8bd8             MOV BX,AX
1010:ec85  26f6470806       TEST byte ptr ES:[BX + 0x8],0x6
1010:ec8a  7406             JZ 0x1010:ec92
1010:ec8c  33c0             XOR AX,AX
1010:ec8e  99               CWD
1010:ec8f  eb03             JMP 0x1010:ec94
LAB_1010_ec92:
1010:ec92  8cc2             MOV DX,ES
LAB_1010_ec94:
1010:ec94  0bd0             OR DX,AX
1010:ec96  740c             JZ 0x1010:eca4
1010:ec98  8e5e08           MOV DS,word ptr [BP + 0x8]
1010:ec9b  c785c0000000     MOV word ptr [DI + 0xc0],0x0
1010:eca1  eb0a             JMP 0x1010:ecad
LAB_1010_eca4:
1010:eca4  8e5e08           MOV DS,word ptr [BP + 0x8]
1010:eca7  c785c0000100     MOV word ptr [DI + 0xc0],0x1
LAB_1010_ecad:
1010:ecad  83bdc00000       CMP word ptr [DI + 0xc0],0x0
1010:ecb2  7406             JZ 0x1010:ecba
LAB_1010_ecb4:
1010:ecb4  16               PUSH SS
1010:ecb5  1f               POP DS
1010:ecb6  e9fc00           JMP 0x1010:edb5
LAB_1010_ecba:
1010:ecba  33f6             XOR SI,SI
1010:ecbc  80bdc40000       CMP byte ptr [DI + 0xc4],0x0
1010:ecc1  7412             JZ 0x1010:ecd5
1010:ecc3  8b4e06           MOV CX,word ptr [BP + 0x6]
LAB_1010_ecc6:
1010:ecc6  8bd9             MOV BX,CX
1010:ecc8  81c3c400         ADD BX,0xc4
1010:eccc  46               INC SI
1010:eccd  803800           CMP byte ptr [BX + SI],0x0
1010:ecd0  75f4             JNZ 0x1010:ecc6
1010:ecd2  8b7e06           MOV DI,word ptr [BP + 0x6]
LAB_1010_ecd5:
1010:ecd5  0bf6             OR SI,SI
1010:ecd7  7e0f             JLE 0x1010:ece8
1010:ecd9  8b4e06           MOV CX,word ptr [BP + 0x6]
LAB_1010_ecdc:
1010:ecdc  8bd9             MOV BX,CX
1010:ecde  80b8c30020       CMP byte ptr [BX + SI + 0xc3],0x20
1010:ece3  7c29             JL 0x1010:ed0e
LAB_1010_ece5:
1010:ece5  8b7e06           MOV DI,word ptr [BP + 0x6]
LAB_1010_ece8:
1010:ece8  16               PUSH SS
1010:ece9  1f               POP DS
1010:ecea  8bdf             MOV BX,DI
1010:ecec  8e4608           MOV ES,word ptr [BP + 0x8]
1010:ecef  26c680c40000     MOV byte ptr ES:[BX + SI + 0xc4],0x0
1010:ecf5  06               PUSH ES
1010:ecf6  57               PUSH DI
1010:ecf7  9af6e81010       CALLF 0x1010:e8f6
1010:ecfc  0bc0             OR AX,AX
1010:ecfe  7416             JZ 0x1010:ed16
1010:ed00  8e4608           MOV ES,word ptr [BP + 0x8]
1010:ed03  26c785ba000100   MOV word ptr ES:[DI + 0xba],0x1
1010:ed0a  e9a800           JMP 0x1010:edb5
LAB_1010_ed0e:
1010:ed0e  4e               DEC SI
1010:ed0f  0bf6             OR SI,SI
1010:ed11  7fc9             JG 0x1010:ecdc
1010:ed13  ebd0             JMP 0x1010:ece5
LAB_1010_ed16:
1010:ed16  8976fc           MOV word ptr [BP + -0x4],SI
1010:ed19  8bce             MOV CX,SI
1010:ed1b  8e5e08           MOV DS,word ptr [BP + 0x8]
1010:ed1e  83bdba0001       CMP word ptr [DI + 0xba],0x1
1010:ed23  7506             JNZ 0x1010:ed2b
1010:ed25  c785ba001000     MOV word ptr [DI + 0xba],0x10
LAB_1010_ed2b:
1010:ed2b  33f6             XOR SI,SI
1010:ed2d  0bc9             OR CX,CX
1010:ed2f  7e21             JLE 0x1010:ed52
1010:ed31  8b7efc           MOV DI,word ptr [BP + -0x4]
1010:ed34  8b4e06           MOV CX,word ptr [BP + 0x6]
LAB_1010_ed37:
1010:ed37  8bd9             MOV BX,CX
1010:ed39  81c3c400         ADD BX,0xc4
1010:ed3d  803820           CMP byte ptr [BX + SI],0x20
1010:ed40  7e08             JLE 0x1010:ed4a
LAB_1010_ed42:
1010:ed42  8976fe           MOV word ptr [BP + -0x2],SI
1010:ed45  8b7e06           MOV DI,word ptr [BP + 0x6]
1010:ed48  eb0b             JMP 0x1010:ed55
LAB_1010_ed4a:
1010:ed4a  46               INC SI
1010:ed4b  3bf7             CMP SI,DI
1010:ed4d  7ce8             JL 0x1010:ed37
1010:ed4f  ebf1             JMP 0x1010:ed42
LAB_1010_ed52:
1010:ed52  8976fe           MOV word ptr [BP + -0x2],SI
LAB_1010_ed55:
1010:ed55  33f6             XOR SI,SI
1010:ed57  8b4efe           MOV CX,word ptr [BP + -0x2]
1010:ed5a  8d9dc400         LEA BX,[DI + 0xc4]
1010:ed5e  03d9             ADD BX,CX
1010:ed60  803f00           CMP byte ptr [BX],0x0
1010:ed63  742d             JZ 0x1010:ed92
1010:ed65  8976fc           MOV word ptr [BP + -0x4],SI
1010:ed68  8bf1             MOV SI,CX
1010:ed6a  8b7efc           MOV DI,word ptr [BP + -0x4]
1010:ed6d  8b4e06           MOV CX,word ptr [BP + 0x6]
LAB_1010_ed70:
1010:ed70  8bd9             MOV BX,CX
1010:ed72  81c3c400         ADD BX,0xc4
1010:ed76  8a00             MOV AL,byte ptr [BX + SI]
1010:ed78  8bd3             MOV DX,BX
1010:ed7a  8bd9             MOV BX,CX
1010:ed7c  8881c400         MOV byte ptr [BX + DI + 0xc4],AL
1010:ed80  47               INC DI
1010:ed81  8bda             MOV BX,DX
1010:ed83  46               INC SI
1010:ed84  803800           CMP byte ptr [BX + SI],0x0
1010:ed87  75e7             JNZ 0x1010:ed70
1010:ed89  897efc           MOV word ptr [BP + -0x4],DI
1010:ed8c  8b7e06           MOV DI,word ptr [BP + 0x6]
1010:ed8f  8b76fc           MOV SI,word ptr [BP + -0x4]
LAB_1010_ed92:
1010:ed92  8bdf             MOV BX,DI
1010:ed94  c680c40000       MOV byte ptr [BX + SI + 0xc4],0x0
1010:ed99  80bfc40000       CMP byte ptr [BX + 0xc4],0x0
1010:ed9e  750a             JNZ 0x1010:edaa
1010:eda0  c785ba001000     MOV word ptr [DI + 0xba],0x10
1010:eda6  e90bff           JMP 0x1010:ecb4
LAB_1010_edaa:
1010:edaa  16               PUSH SS
1010:edab  1f               POP DS
1010:edac  ff7608           PUSH word ptr [BP + 0x8]
1010:edaf  57               PUSH DI
1010:edb0  9ad6e91010       CALLF 0x1010:e9d6
LAB_1010_edb5:
1010:edb5  8e4608           MOV ES,word ptr [BP + 0x8]
1010:edb8  2683bdc00001     CMP word ptr ES:[DI + 0xc0],0x1
1010:edbe  1bc0             SBB AX,AX
1010:edc0  f7d8             NEG AX
1010:edc2  5e               POP SI
1010:edc3  5f               POP DI
1010:edc4  c9               LEAVE
1010:edc5  ca0800           RETF 0x8
