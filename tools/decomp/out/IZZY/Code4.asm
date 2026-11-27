
; ==== vet_NeedsRecompile ====
1018:0000  c8280100         ENTER 0x128,0x0
1018:0004  57               PUSH DI
1018:0005  56               PUSH SI
1018:0006  c746f60100       MOV word ptr [BP + -0xa],0x1
1018:000b  8db6d8fe         LEA SI,[BP + 0xfed8]
1018:000f  1e               PUSH DS
1018:0010  c47e0a           LES DI,[BP + 0xa]
1018:0013  b9ffff           MOV CX,0xffff
1018:0016  33c0             XOR AX,AX
1018:0018  f2ae             SCASB.REPNE ES:DI
1018:001a  f7d1             NOT CX
1018:001c  2bf9             SUB DI,CX
1018:001e  87fe             XCHG SI,DI
1018:0020  1e               PUSH DS
1018:0021  06               PUSH ES
1018:0022  1f               POP DS
1018:0023  07               POP ES
1018:0024  d1e9             SHR CX,0x1
1018:0026  f3a5             MOVSW.REP ES:DI,SI
1018:0028  13c9             ADC CX,CX
1018:002a  f3a4             MOVSB.REP ES:DI,SI
1018:002c  1f               POP DS
1018:002d  8dbed8fe         LEA DI,[BP + 0xfed8]
1018:0031  8cd0             MOV AX,SS
1018:0033  8ec0             MOV ES,AX
1018:0035  b9ffff           MOV CX,0xffff
1018:0038  33c0             XOR AX,AX
1018:003a  f2ae             SCASB.REPNE ES:DI
1018:003c  f7d1             NOT CX
1018:003e  49               DEC CX
1018:003f  894efc           MOV word ptr [BP + -0x4],CX
1018:0042  894efe           MOV word ptr [BP + -0x2],CX
1018:0045  8bf1             MOV SI,CX
1018:0047  8bd9             MOV BX,CX
LAB_1018_0049:
1018:0049  4e               DEC SI
1018:004a  0bf6             OR SI,SI
1018:004c  7e07             JLE 0x1018:0055
1018:004e  80bad8fe2e       CMP byte ptr [BP + SI + 0xfed8],0x2e
1018:0053  75f4             JNZ 0x1018:0049
LAB_1018_0055:
1018:0055  0bf6             OR SI,SI
1018:0057  7e03             JLE 0x1018:005c
1018:0059  46               INC SI
1018:005a  eb0a             JMP 0x1018:0066
LAB_1018_005c:
1018:005c  8bf3             MOV SI,BX
1018:005e  c682d8fe2e       MOV byte ptr [BP + SI + 0xfed8],0x2e
1018:0063  8d7701           LEA SI,[BX + 0x1]
LAB_1018_0066:
1018:0066  33ff             XOR DI,DI
1018:0068  8e060411         MOV ES,word ptr [0x1104]
1018:006c  26803e827c2e     CMP byte ptr ES:[0x7c82],0x2e
1018:0072  7503             JNZ 0x1018:0077
1018:0074  bf0100           MOV DI,0x1
LAB_1018_0077:
1018:0077  b81810           MOV AX,0x1018
1018:007a  8ed8             MOV DS,AX
LAB_1018_007c:
1018:007c  8a85827c         MOV AL,byte ptr [DI + 0x7c82]
1018:0080  8882d8fe         MOV byte ptr [BP + SI + 0xfed8],AL
1018:0084  46               INC SI
1018:0085  47               INC DI
1018:0086  80bd827c00       CMP byte ptr [DI + 0x7c82],0x0
1018:008b  75ef             JNZ 0x1018:007c
1018:008d  16               PUSH SS
1018:008e  1f               POP DS
1018:008f  8d46d8           LEA AX,[BP + -0x28]
1018:0092  16               PUSH SS
1018:0093  50               PUSH AX
1018:0094  8d86d8fe         LEA AX,[BP + 0xfed8]
1018:0098  16               PUSH SS
1018:0099  50               PUSH AX
1018:009a  9a520e0010       CALLF 0x1000:0e52
1018:009f  83c408           ADD SP,0x8
1018:00a2  0bc0             OR AX,AX
1018:00a4  0f858702         JNZ 0x1018:032f
1018:00a8  668b46ee         MOV EAX,dword ptr [BP + -0x12]
1018:00ac  668946f8         MOV dword ptr [BP + -0x8],EAX
1018:00b0  c746f60000       MOV word ptr [BP + -0xa],0x0
1018:00b5  8dbed8fe         LEA DI,[BP + 0xfed8]
1018:00b9  8cd0             MOV AX,SS
1018:00bb  8ec0             MOV ES,AX
1018:00bd  b9ffff           MOV CX,0xffff
1018:00c0  33c0             XOR AX,AX
1018:00c2  f2ae             SCASB.REPNE ES:DI
1018:00c4  f7d1             NOT CX
1018:00c6  49               DEC CX
1018:00c7  894efc           MOV word ptr [BP + -0x4],CX
1018:00ca  894efe           MOV word ptr [BP + -0x2],CX
1018:00cd  8bf1             MOV SI,CX
1018:00cf  8bd9             MOV BX,CX
LAB_1018_00d1:
1018:00d1  4e               DEC SI
1018:00d2  0bf6             OR SI,SI
1018:00d4  7e07             JLE 0x1018:00dd
1018:00d6  80bad8fe2e       CMP byte ptr [BP + SI + 0xfed8],0x2e
1018:00db  75f4             JNZ 0x1018:00d1
LAB_1018_00dd:
1018:00dd  0bf6             OR SI,SI
1018:00df  7e03             JLE 0x1018:00e4
1018:00e1  46               INC SI
1018:00e2  eb0a             JMP 0x1018:00ee
LAB_1018_00e4:
1018:00e4  8bf3             MOV SI,BX
1018:00e6  c682d8fe2e       MOV byte ptr [BP + SI + 0xfed8],0x2e
1018:00eb  8d7701           LEA SI,[BX + 0x1]
LAB_1018_00ee:
1018:00ee  33ff             XOR DI,DI
1018:00f0  8e060411         MOV ES,word ptr [0x1104]
1018:00f4  26803e887c2e     CMP byte ptr ES:[0x7c88],0x2e
1018:00fa  7503             JNZ 0x1018:00ff
1018:00fc  bf0100           MOV DI,0x1
LAB_1018_00ff:
1018:00ff  b81810           MOV AX,0x1018
1018:0102  8ed8             MOV DS,AX
LAB_1018_0104:
1018:0104  8a85887c         MOV AL,byte ptr [DI + 0x7c88]
1018:0108  8882d8fe         MOV byte ptr [BP + SI + 0xfed8],AL
1018:010c  46               INC SI
1018:010d  47               INC DI
1018:010e  80bd887c00       CMP byte ptr [DI + 0x7c88],0x0
1018:0113  75ef             JNZ 0x1018:0104
1018:0115  16               PUSH SS
1018:0116  1f               POP DS
1018:0117  8d46d8           LEA AX,[BP + -0x28]
1018:011a  16               PUSH SS
1018:011b  50               PUSH AX
1018:011c  8d86d8fe         LEA AX,[BP + 0xfed8]
1018:0120  16               PUSH SS
1018:0121  50               PUSH AX
1018:0122  9a520e0010       CALLF 0x1000:0e52
1018:0127  83c408           ADD SP,0x8
1018:012a  0bc0             OR AX,AX
1018:012c  7514             JNZ 0x1018:0142
1018:012e  668b46f8         MOV EAX,dword ptr [BP + -0x8]
1018:0132  663946ee         CMP dword ptr [BP + -0x12],EAX
1018:0136  0f868401         JBE 0x1018:02be
1018:013a  c746f60100       MOV word ptr [BP + -0xa],0x1
1018:013f  e97c01           JMP 0x1018:02be
LAB_1018_0142:
1018:0142  8dbed8fe         LEA DI,[BP + 0xfed8]
1018:0146  8cd0             MOV AX,SS
1018:0148  8ec0             MOV ES,AX
1018:014a  b9ffff           MOV CX,0xffff
1018:014d  33c0             XOR AX,AX
1018:014f  f2ae             SCASB.REPNE ES:DI
1018:0151  f7d1             NOT CX
1018:0153  49               DEC CX
1018:0154  894efc           MOV word ptr [BP + -0x4],CX
1018:0157  894efe           MOV word ptr [BP + -0x2],CX
1018:015a  8bf1             MOV SI,CX
LAB_1018_015c:
1018:015c  4e               DEC SI
1018:015d  0bf6             OR SI,SI
1018:015f  7e07             JLE 0x1018:0168
1018:0161  80bad8fe2e       CMP byte ptr [BP + SI + 0xfed8],0x2e
1018:0166  75f4             JNZ 0x1018:015c
LAB_1018_0168:
1018:0168  0bf6             OR SI,SI
1018:016a  7e08             JLE 0x1018:0174
1018:016c  46               INC SI
1018:016d  8976fe           MOV word ptr [BP + -0x2],SI
1018:0170  8bce             MOV CX,SI
1018:0172  eb0d             JMP 0x1018:0181
LAB_1018_0174:
1018:0174  8b5efc           MOV BX,word ptr [BP + -0x4]
1018:0177  8bf3             MOV SI,BX
1018:0179  c682d8fe2e       MOV byte ptr [BP + SI + 0xfed8],0x2e
1018:017e  8d4f01           LEA CX,[BX + 0x1]
LAB_1018_0181:
1018:0181  33ff             XOR DI,DI
1018:0183  8e060411         MOV ES,word ptr [0x1104]
1018:0187  26803e8e7c2e     CMP byte ptr ES:[0x7c8e],0x2e
1018:018d  7503             JNZ 0x1018:0192
1018:018f  bf0100           MOV DI,0x1
LAB_1018_0192:
1018:0192  894efe           MOV word ptr [BP + -0x2],CX
1018:0195  8bf1             MOV SI,CX
1018:0197  b81810           MOV AX,0x1018
1018:019a  8ed8             MOV DS,AX
LAB_1018_019c:
1018:019c  8a858e7c         MOV AL,byte ptr [DI + 0x7c8e]
1018:01a0  8882d8fe         MOV byte ptr [BP + SI + 0xfed8],AL
1018:01a4  46               INC SI
1018:01a5  47               INC DI
1018:01a6  80bd8e7c00       CMP byte ptr [DI + 0x7c8e],0x0
1018:01ab  75ef             JNZ 0x1018:019c
1018:01ad  16               PUSH SS
1018:01ae  1f               POP DS
1018:01af  8dbed8fe         LEA DI,[BP + 0xfed8]
1018:01b3  8cd0             MOV AX,SS
1018:01b5  8ec0             MOV ES,AX
1018:01b7  b9ffff           MOV CX,0xffff
1018:01ba  33c0             XOR AX,AX
1018:01bc  f2ae             SCASB.REPNE ES:DI
1018:01be  f7d1             NOT CX
1018:01c0  49               DEC CX
1018:01c1  49               DEC CX
1018:01c2  894efc           MOV word ptr [BP + -0x4],CX
1018:01c5  8946fe           MOV word ptr [BP + -0x2],AX
1018:01c8  8bf0             MOV SI,AX
LAB_1018_01ca:
1018:01ca  8d4430           LEA AX,[SI + 0x30]
1018:01cd  8b7efc           MOV DI,word ptr [BP + -0x4]
1018:01d0  8883d8fe         MOV byte ptr [BP + DI + 0xfed8],AL
1018:01d4  8d46d8           LEA AX,[BP + -0x28]
1018:01d7  16               PUSH SS
1018:01d8  50               PUSH AX
1018:01d9  8d86d8fe         LEA AX,[BP + 0xfed8]
1018:01dd  16               PUSH SS
1018:01de  50               PUSH AX
1018:01df  9a520e0010       CALLF 0x1000:0e52
1018:01e4  83c408           ADD SP,0x8
1018:01e7  0bc0             OR AX,AX
1018:01e9  750f             JNZ 0x1018:01fa
1018:01eb  668b46f8         MOV EAX,dword ptr [BP + -0x8]
1018:01ef  663946ee         CMP dword ptr [BP + -0x12],EAX
1018:01f3  7605             JBE 0x1018:01fa
1018:01f5  c746f60100       MOV word ptr [BP + -0xa],0x1
LAB_1018_01fa:
1018:01fa  46               INC SI
1018:01fb  83fe09           CMP SI,0x9
1018:01fe  7eca             JLE 0x1018:01ca
1018:0200  8dbed8fe         LEA DI,[BP + 0xfed8]
1018:0204  8cd0             MOV AX,SS
1018:0206  8ec0             MOV ES,AX
1018:0208  b9ffff           MOV CX,0xffff
1018:020b  33c0             XOR AX,AX
1018:020d  f2ae             SCASB.REPNE ES:DI
1018:020f  f7d1             NOT CX
1018:0211  49               DEC CX
1018:0212  894efc           MOV word ptr [BP + -0x4],CX
1018:0215  894efe           MOV word ptr [BP + -0x2],CX
1018:0218  8bf1             MOV SI,CX
LAB_1018_021a:
1018:021a  4e               DEC SI
1018:021b  0bf6             OR SI,SI
1018:021d  7e07             JLE 0x1018:0226
1018:021f  80bad8fe2e       CMP byte ptr [BP + SI + 0xfed8],0x2e
1018:0224  75f4             JNZ 0x1018:021a
LAB_1018_0226:
1018:0226  0bf6             OR SI,SI
1018:0228  7e08             JLE 0x1018:0232
1018:022a  46               INC SI
1018:022b  8976fe           MOV word ptr [BP + -0x2],SI
1018:022e  8bce             MOV CX,SI
1018:0230  eb0d             JMP 0x1018:023f
LAB_1018_0232:
1018:0232  8b5efc           MOV BX,word ptr [BP + -0x4]
1018:0235  8bf3             MOV SI,BX
1018:0237  c682d8fe2e       MOV byte ptr [BP + SI + 0xfed8],0x2e
1018:023c  8d4f01           LEA CX,[BX + 0x1]
LAB_1018_023f:
1018:023f  33ff             XOR DI,DI
1018:0241  8e060411         MOV ES,word ptr [0x1104]
1018:0245  26803e947c2e     CMP byte ptr ES:[0x7c94],0x2e
1018:024b  7503             JNZ 0x1018:0250
1018:024d  bf0100           MOV DI,0x1
LAB_1018_0250:
1018:0250  894efe           MOV word ptr [BP + -0x2],CX
1018:0253  8bf1             MOV SI,CX
1018:0255  b81810           MOV AX,0x1018
1018:0258  8ed8             MOV DS,AX
LAB_1018_025a:
1018:025a  8a85947c         MOV AL,byte ptr [DI + 0x7c94]
1018:025e  8882d8fe         MOV byte ptr [BP + SI + 0xfed8],AL
1018:0262  46               INC SI
1018:0263  47               INC DI
1018:0264  80bd947c00       CMP byte ptr [DI + 0x7c94],0x0
1018:0269  75ef             JNZ 0x1018:025a
1018:026b  16               PUSH SS
1018:026c  1f               POP DS
1018:026d  8dbed8fe         LEA DI,[BP + 0xfed8]
1018:0271  8cd0             MOV AX,SS
1018:0273  8ec0             MOV ES,AX
1018:0275  b9ffff           MOV CX,0xffff
1018:0278  33c0             XOR AX,AX
1018:027a  f2ae             SCASB.REPNE ES:DI
1018:027c  f7d1             NOT CX
1018:027e  49               DEC CX
1018:027f  49               DEC CX
1018:0280  894efc           MOV word ptr [BP + -0x4],CX
1018:0283  8946fe           MOV word ptr [BP + -0x2],AX
1018:0286  8bf0             MOV SI,AX
LAB_1018_0288:
1018:0288  8d4430           LEA AX,[SI + 0x30]
1018:028b  8b7efc           MOV DI,word ptr [BP + -0x4]
1018:028e  8883d8fe         MOV byte ptr [BP + DI + 0xfed8],AL
1018:0292  8d46d8           LEA AX,[BP + -0x28]
1018:0295  16               PUSH SS
1018:0296  50               PUSH AX
1018:0297  8d86d8fe         LEA AX,[BP + 0xfed8]
1018:029b  16               PUSH SS
1018:029c  50               PUSH AX
1018:029d  9a520e0010       CALLF 0x1000:0e52
1018:02a2  83c408           ADD SP,0x8
1018:02a5  0bc0             OR AX,AX
1018:02a7  750f             JNZ 0x1018:02b8
1018:02a9  668b46f8         MOV EAX,dword ptr [BP + -0x8]
1018:02ad  663946ee         CMP dword ptr [BP + -0x12],EAX
1018:02b1  7605             JBE 0x1018:02b8
1018:02b3  c746f60100       MOV word ptr [BP + -0xa],0x1
LAB_1018_02b8:
1018:02b8  46               INC SI
1018:02b9  83fe09           CMP SI,0x9
1018:02bc  7eca             JLE 0x1018:0288
LAB_1018_02be:
1018:02be  837ef600         CMP word ptr [BP + -0xa],0x0
1018:02c2  746b             JZ 0x1018:032f
1018:02c4  8dbed8fe         LEA DI,[BP + 0xfed8]
1018:02c8  8cd0             MOV AX,SS
1018:02ca  8ec0             MOV ES,AX
1018:02cc  b9ffff           MOV CX,0xffff
1018:02cf  33c0             XOR AX,AX
1018:02d1  f2ae             SCASB.REPNE ES:DI
1018:02d3  f7d1             NOT CX
1018:02d5  49               DEC CX
1018:02d6  894efc           MOV word ptr [BP + -0x4],CX
1018:02d9  894efe           MOV word ptr [BP + -0x2],CX
1018:02dc  8bf1             MOV SI,CX
1018:02de  8bd9             MOV BX,CX
1018:02e0  b81810           MOV AX,0x1018
1018:02e3  8ed8             MOV DS,AX
LAB_1018_02e5:
1018:02e5  4e               DEC SI
1018:02e6  0bf6             OR SI,SI
1018:02e8  7e07             JLE 0x1018:02f1
1018:02ea  80bad8fe2e       CMP byte ptr [BP + SI + 0xfed8],0x2e
1018:02ef  75f4             JNZ 0x1018:02e5
LAB_1018_02f1:
1018:02f1  0bf6             OR SI,SI
1018:02f3  7e03             JLE 0x1018:02f8
1018:02f5  46               INC SI
1018:02f6  eb0a             JMP 0x1018:0302
LAB_1018_02f8:
1018:02f8  8bf3             MOV SI,BX
1018:02fa  c682d8fe2e       MOV byte ptr [BP + SI + 0xfed8],0x2e
1018:02ff  8d7701           LEA SI,[BX + 0x1]
LAB_1018_0302:
1018:0302  33ff             XOR DI,DI
1018:0304  803e827c2e       CMP byte ptr [0x7c82],0x2e
1018:0309  7503             JNZ 0x1018:030e
1018:030b  bf0100           MOV DI,0x1
LAB_1018_030e:
1018:030e  8a85827c         MOV AL,byte ptr [DI + 0x7c82]
1018:0312  8882d8fe         MOV byte ptr [BP + SI + 0xfed8],AL
1018:0316  46               INC SI
1018:0317  47               INC DI
1018:0318  80bd827c00       CMP byte ptr [DI + 0x7c82],0x0
1018:031d  75ef             JNZ 0x1018:030e
1018:031f  16               PUSH SS
1018:0320  1f               POP DS
1018:0321  8d86d8fe         LEA AX,[BP + 0xfed8]
1018:0325  16               PUSH SS
1018:0326  50               PUSH AX
1018:0327  9a42100010       CALLF 0x1000:1042
1018:032c  83c404           ADD SP,0x4
LAB_1018_032f:
1018:032f  8b46f6           MOV AX,word ptr [BP + -0xa]
1018:0332  5e               POP SI
1018:0333  5f               POP DI
1018:0334  c9               LEAVE
1018:0335  ca0800           RETF 0x8

; ==== vep_ParseNodeHeader ====
1018:0338  c85c0000         ENTER 0x5c,0x0
1018:033c  57               PUSH DI
1018:033d  56               PUSH SI
1018:033e  8b7606           MOV SI,word ptr [BP + 0x6]
1018:0341  8bc6             MOV AX,SI
1018:0343  8b5608           MOV DX,word ptr [BP + 0x8]
1018:0346  050800           ADD AX,0x8
1018:0349  52               PUSH DX
1018:034a  50               PUSH AX
1018:034b  9a1c731010       CALLF 0x1010:731c
1018:0350  8946f4           MOV word ptr [BP + -0xc],AX
1018:0353  8956f6           MOV word ptr [BP + -0xa],DX
1018:0356  8bc2             MOV AX,DX
1018:0358  0b46f4           OR AX,word ptr [BP + -0xc]
1018:035b  7445             JZ 0x1018:03a2
1018:035d  8b7e0c           MOV DI,word ptr [BP + 0xc]
LAB_1018_0360:
1018:0360  ff760e           PUSH word ptr [BP + 0xe]
1018:0363  57               PUSH DI
1018:0364  66ff76f4         PUSH dword ptr [BP + -0xc]
1018:0368  8bc6             MOV AX,SI
1018:036a  8b5608           MOV DX,word ptr [BP + 0x8]
1018:036d  050800           ADD AX,0x8
1018:0370  52               PUSH DX
1018:0371  50               PUSH AX
1018:0372  9a58771010       CALLF 0x1010:7758
1018:0377  050400           ADD AX,0x4
1018:037a  52               PUSH DX
1018:037b  50               PUSH AX
1018:037c  9a22b01010       CALLF 0x1010:b022
1018:0381  0bc0             OR AX,AX
1018:0383  0f85cf00         JNZ 0x1018:0456
1018:0387  8d46f4           LEA AX,[BP + -0xc]
1018:038a  16               PUSH SS
1018:038b  50               PUSH AX
1018:038c  8bce             MOV CX,SI
1018:038e  8b5608           MOV DX,word ptr [BP + 0x8]
1018:0391  83c108           ADD CX,0x8
1018:0394  52               PUSH DX
1018:0395  51               PUSH CX
1018:0396  9a7a731010       CALLF 0x1010:737a
1018:039b  66837ef400       CMP dword ptr [BP + -0xc],0x0
1018:03a0  75be             JNZ 0x1018:0360
LAB_1018_03a2:
1018:03a2  837e0a00         CMP word ptr [BP + 0xa],0x0
1018:03a6  0f84be01         JZ 0x1018:0568
1018:03aa  6a6a             PUSH 0x6a
1018:03ac  9a76830010       CALLF 0x1000:8376
1018:03b1  83c402           ADD SP,0x2
1018:03b4  8bf8             MOV DI,AX
1018:03b6  8956fa           MOV word ptr [BP + -0x6],DX
1018:03b9  0bd0             OR DX,AX
1018:03bb  0f84f500         JZ 0x1018:04b4
1018:03bf  8e46fa           MOV ES,word ptr [BP + -0x6]
1018:03c2  26c705122d       MOV word ptr ES:[DI],0x2d12
1018:03c7  26c745021010     MOV word ptr ES:[DI + 0x2],0x1010
1018:03cd  050400           ADD AX,0x4
1018:03d0  06               PUSH ES
1018:03d1  50               PUSH AX
1018:03d2  9aeeaa1010       CALLF 0x1010:aaee
1018:03d7  8bc7             MOV AX,DI
1018:03d9  8b56fa           MOV DX,word ptr [BP + -0x6]
1018:03dc  051000           ADD AX,0x10
1018:03df  52               PUSH DX
1018:03e0  50               PUSH AX
1018:03e1  9aeeaa1010       CALLF 0x1010:aaee
1018:03e6  8bc7             MOV AX,DI
1018:03e8  8b56fa           MOV DX,word ptr [BP + -0x6]
1018:03eb  051c00           ADD AX,0x1c
1018:03ee  52               PUSH DX
1018:03ef  50               PUSH AX
1018:03f0  9aeeaa1010       CALLF 0x1010:aaee
1018:03f5  8bc7             MOV AX,DI
1018:03f7  8b56fa           MOV DX,word ptr [BP + -0x6]
1018:03fa  052800           ADD AX,0x28
1018:03fd  52               PUSH DX
1018:03fe  50               PUSH AX
1018:03ff  9aeeaa1010       CALLF 0x1010:aaee
1018:0404  8bc7             MOV AX,DI
1018:0406  8b56fa           MOV DX,word ptr [BP + -0x6]
1018:0409  053400           ADD AX,0x34
1018:040c  52               PUSH DX
1018:040d  50               PUSH AX
1018:040e  9aeeaa1010       CALLF 0x1010:aaee
1018:0413  8bc7             MOV AX,DI
1018:0415  8b56fa           MOV DX,word ptr [BP + -0x6]
1018:0418  054000           ADD AX,0x40
1018:041b  52               PUSH DX
1018:041c  50               PUSH AX
1018:041d  9aeeaa1010       CALLF 0x1010:aaee
1018:0422  8bc7             MOV AX,DI
1018:0424  8b56fa           MOV DX,word ptr [BP + -0x6]
1018:0427  054c00           ADD AX,0x4c
1018:042a  52               PUSH DX
1018:042b  50               PUSH AX
1018:042c  9aeeaa1010       CALLF 0x1010:aaee
1018:0431  8bc7             MOV AX,DI
1018:0433  8b56fa           MOV DX,word ptr [BP + -0x6]
1018:0436  055800           ADD AX,0x58
1018:0439  52               PUSH DX
1018:043a  50               PUSH AX
1018:043b  9aeeaa1010       CALLF 0x1010:aaee
1018:0440  8e46fa           MOV ES,word ptr [BP + -0x6]
1018:0443  26c705a282       MOV word ptr ES:[DI],0x82a2
1018:0448  26c745021810     MOV word ptr ES:[DI + 0x2],0x1018
1018:044e  8c46fe           MOV word ptr [BP + -0x2],ES
1018:0451  897efc           MOV word ptr [BP + -0x4],DI
1018:0454  eb66             JMP 0x1018:04bc
LAB_1018_0456:
1018:0456  8e4608           MOV ES,word ptr [BP + 0x8]
1018:0459  2683bcbc0000     CMP word ptr ES:[SI + 0xbc],0x0
1018:045f  0f840501         JZ 0x1018:0568
1018:0463  ff760e           PUSH word ptr [BP + 0xe]
1018:0466  57               PUSH DI
1018:0467  681810           PUSH 0x1018
1018:046a  689a7c           PUSH 0x7c9a
1018:046d  8d46a4           LEA AX,[BP + -0x5c]
1018:0470  16               PUSH SS
1018:0471  50               PUSH AX
1018:0472  9ac6070010       CALLF 0x1000:07c6
1018:0477  83c40c           ADD SP,0xc
1018:047a  8e4608           MOV ES,word ptr [BP + 0x8]
1018:047d  662683bcb20000   CMP dword ptr ES:[SI + 0xb2],0x0
1018:0484  7421             JZ 0x1018:04a7
1018:0486  662683bcb60000   CMP dword ptr ES:[SI + 0xb6],0x0
1018:048d  7418             JZ 0x1018:04a7
1018:048f  6626ffb4b600     PUSH dword ptr ES:[SI + 0xb6]
1018:0495  6a00             PUSH 0x0
1018:0497  8d46a4           LEA AX,[BP + -0x5c]
1018:049a  16               PUSH SS
1018:049b  50               PUSH AX
1018:049c  6626ffb4b200     PUSH dword ptr ES:[SI + 0xb2]
1018:04a2  9ac6aa1010       CALLF 0x1010:aac6
LAB_1018_04a7:
1018:04a7  ff06280a         INC word ptr [0xa28]
1018:04ab  33c0             XOR AX,AX
1018:04ad  99               CWD
1018:04ae  5e               POP SI
1018:04af  5f               POP DI
1018:04b0  c9               LEAVE
1018:04b1  ca0a00           RETF 0xa
LAB_1018_04b4:
1018:04b4  33c0             XOR AX,AX
1018:04b6  99               CWD
1018:04b7  8bf8             MOV DI,AX
1018:04b9  8956fe           MOV word ptr [BP + -0x2],DX
LAB_1018_04bc:
1018:04bc  8b46fe           MOV AX,word ptr [BP + -0x2]
1018:04bf  0bc7             OR AX,DI
1018:04c1  0f84a300         JZ 0x1018:0568
1018:04c5  66ff760c         PUSH dword ptr [BP + 0xc]
1018:04c9  8bc7             MOV AX,DI
1018:04cb  8b56fe           MOV DX,word ptr [BP + -0x2]
1018:04ce  050400           ADD AX,0x4
1018:04d1  52               PUSH DX
1018:04d2  50               PUSH AX
1018:04d3  9a94b21010       CALLF 0x1010:b294
1018:04d8  8bc7             MOV AX,DI
1018:04da  8b56fe           MOV DX,word ptr [BP + -0x2]
1018:04dd  051000           ADD AX,0x10
1018:04e0  52               PUSH DX
1018:04e1  50               PUSH AX
1018:04e2  9a8caf1010       CALLF 0x1010:af8c
1018:04e7  8bc7             MOV AX,DI
1018:04e9  8b56fe           MOV DX,word ptr [BP + -0x2]
1018:04ec  051c00           ADD AX,0x1c
1018:04ef  52               PUSH DX
1018:04f0  50               PUSH AX
1018:04f1  9a8caf1010       CALLF 0x1010:af8c
1018:04f6  8bc7             MOV AX,DI
1018:04f8  8b56fe           MOV DX,word ptr [BP + -0x2]
1018:04fb  052800           ADD AX,0x28
1018:04fe  52               PUSH DX
1018:04ff  50               PUSH AX
1018:0500  9a8caf1010       CALLF 0x1010:af8c
1018:0505  8bc7             MOV AX,DI
1018:0507  8b56fe           MOV DX,word ptr [BP + -0x2]
1018:050a  053400           ADD AX,0x34
1018:050d  52               PUSH DX
1018:050e  50               PUSH AX
1018:050f  9a8caf1010       CALLF 0x1010:af8c
1018:0514  8bc7             MOV AX,DI
1018:0516  8b56fe           MOV DX,word ptr [BP + -0x2]
1018:0519  054000           ADD AX,0x40
1018:051c  52               PUSH DX
1018:051d  50               PUSH AX
1018:051e  9a8caf1010       CALLF 0x1010:af8c
1018:0523  8bc7             MOV AX,DI
1018:0525  8b56fe           MOV DX,word ptr [BP + -0x2]
1018:0528  054c00           ADD AX,0x4c
1018:052b  52               PUSH DX
1018:052c  50               PUSH AX
1018:052d  9a8caf1010       CALLF 0x1010:af8c
1018:0532  8bc7             MOV AX,DI
1018:0534  8b56fe           MOV DX,word ptr [BP + -0x2]
1018:0537  055800           ADD AX,0x58
1018:053a  52               PUSH DX
1018:053b  50               PUSH AX
1018:053c  9a8caf1010       CALLF 0x1010:af8c
1018:0541  33c0             XOR AX,AX
1018:0543  8e46fe           MOV ES,word ptr [BP + -0x2]
1018:0546  26894566         MOV word ptr ES:[DI + 0x66],AX
1018:054a  26894568         MOV word ptr ES:[DI + 0x68],AX
1018:054e  26894564         MOV word ptr ES:[DI + 0x64],AX
1018:0552  06               PUSH ES
1018:0553  57               PUSH DI
1018:0554  668b4606         MOV EAX,dword ptr [BP + 0x6]
1018:0558  050800           ADD AX,0x8
1018:055b  6650             PUSH EAX
1018:055d  9a6c761010       CALLF 0x1010:766c
1018:0562  8946f4           MOV word ptr [BP + -0xc],AX
1018:0565  8956f6           MOV word ptr [BP + -0xa],DX
LAB_1018_0568:
1018:0568  8b46f4           MOV AX,word ptr [BP + -0xc]
1018:056b  8b56f6           MOV DX,word ptr [BP + -0xa]
1018:056e  5e               POP SI
1018:056f  5f               POP DI
1018:0570  c9               LEAVE
1018:0571  ca0a00           RETF 0xa

; ==== vep_ReadSourceFile ====
1018:0574  c8320000         ENTER 0x32,0x0
1018:0578  57               PUSH DI
1018:0579  56               PUSH SI
1018:057a  66c746f800000000 MOV dword ptr [BP + -0x8],0x0
1018:0582  66ff760a         PUSH dword ptr [BP + 0xa]
1018:0586  6a01             PUSH 0x1
1018:0588  ff36d80b         PUSH word ptr [0xbd8]
1018:058c  6a01             PUSH 0x1
1018:058e  8d46ce           LEA AX,[BP + -0x32]
1018:0591  16               PUSH SS
1018:0592  50               PUSH AX
1018:0593  9aee200010       CALLF 0x1000:20ee
1018:0598  33f6             XOR SI,SI
1018:059a  c45ece           LES BX,[BP + -0x32]
1018:059d  268b7f02         MOV DI,word ptr ES:[BX + 0x2]
1018:05a1  c45bd2           LES BX,[BP + DI + -0x2e]
1018:05a4  26837f2aff       CMP word ptr ES:[BX + 0x2a],-0x1
1018:05a9  0f843202         JZ 0x1018:07df
1018:05ad  8b7e06           MOV DI,word ptr [BP + 0x6]
1018:05b0  8976fe           MOV word ptr [BP + -0x2],SI
1018:05b3  8d46ce           LEA AX,[BP + -0x32]
1018:05b6  16               PUSH SS
1018:05b7  50               PUSH AX
1018:05b8  ff7608           PUSH word ptr [BP + 0x8]
1018:05bb  57               PUSH DI
1018:05bc  9a4aec1010       CALLF 0x1010:ec4a
1018:05c1  0bc0             OR AX,AX
1018:05c3  0f841502         JZ 0x1018:07dc
LAB_1018_05c7:
1018:05c7  8e5e08           MOV DS,word ptr [BP + 0x8]
1018:05ca  80bdc40000       CMP byte ptr [DI + 0xc4],0x0
1018:05cf  750b             JNZ 0x1018:05dc
1018:05d1  c746fe0100       MOV word ptr [BP + -0x2],0x1
1018:05d6  16               PUSH SS
1018:05d7  1f               POP DS
1018:05d8  e9ed01           JMP 0x1018:07c8
LAB_1018_05dc:
1018:05dc  8b85ba00         MOV AX,word ptr [DI + 0xba]
1018:05e0  48               DEC AX
1018:05e1  7423             JZ 0x1018:0606
1018:05e3  2d0f00           SUB AX,0xf
1018:05e6  745e             JZ 0x1018:0646
1018:05e8  2d1000           SUB AX,0x10
1018:05eb  0f840101         JZ 0x1018:06f0
1018:05ef  2d2000           SUB AX,0x20
1018:05f2  0f848a01         JZ 0x1018:0780
1018:05f6  2d4000           SUB AX,0x40
1018:05f9  0f849f01         JZ 0x1018:079c
1018:05fd  8b76f8           MOV SI,word ptr [BP + -0x8]
1018:0600  16               PUSH SS
1018:0601  1f               POP DS
1018:0602  e9bb01           JMP 0x1018:07c0
LAB_1018_0606:
1018:0606  16               PUSH SS
1018:0607  1f               POP DS
1018:0608  8bc7             MOV AX,DI
1018:060a  8b5608           MOV DX,word ptr [BP + 0x8]
1018:060d  05c400           ADD AX,0xc4
1018:0610  52               PUSH DX
1018:0611  50               PUSH AX
1018:0612  6a00             PUSH 0x0
1018:0614  52               PUSH DX
1018:0615  57               PUSH DI
1018:0616  9a38031810       CALLF 0x1018:0338
1018:061b  8946fc           MOV word ptr [BP + -0x4],AX
1018:061e  8956fe           MOV word ptr [BP + -0x2],DX
1018:0621  0bd0             OR DX,AX
1018:0623  741b             JZ 0x1018:0640
1018:0625  ff76fe           PUSH word ptr [BP + -0x2]
1018:0628  50               PUSH AX
1018:0629  8bc7             MOV AX,DI
1018:062b  8b5608           MOV DX,word ptr [BP + 0x8]
1018:062e  050800           ADD AX,0x8
1018:0631  52               PUSH DX
1018:0632  50               PUSH AX
1018:0633  9a58771010       CALLF 0x1010:7758
LAB_1018_0638:
1018:0638  8bf0             MOV SI,AX
1018:063a  8956fa           MOV word ptr [BP + -0x6],DX
1018:063d  e98001           JMP 0x1018:07c0
LAB_1018_0640:
1018:0640  33c0             XOR AX,AX
1018:0642  99               CWD
1018:0643  ebf3             JMP 0x1018:0638
LAB_1018_0646:
1018:0646  16               PUSH SS
1018:0647  1f               POP DS
1018:0648  8b76f8           MOV SI,word ptr [BP + -0x8]
1018:064b  8b46fa           MOV AX,word ptr [BP + -0x6]
1018:064e  0bc6             OR AX,SI
1018:0650  0f846c01         JZ 0x1018:07c0
1018:0654  8bc6             MOV AX,SI
1018:0656  8b56fa           MOV DX,word ptr [BP + -0x6]
1018:0659  053400           ADD AX,0x34
1018:065c  52               PUSH DX
1018:065d  50               PUSH AX
1018:065e  9a78af1010       CALLF 0x1010:af78
1018:0663  0bc0             OR AX,AX
1018:0665  756c             JNZ 0x1018:06d3
1018:0667  3946fe           CMP word ptr [BP + -0x2],AX
1018:066a  7408             JZ 0x1018:0674
1018:066c  681810           PUSH 0x1018
1018:066f  68ae7c           PUSH 0x7cae
1018:0672  eb50             JMP 0x1018:06c4
LAB_1018_0674:
1018:0674  8bc6             MOV AX,SI
1018:0676  8b56fa           MOV DX,word ptr [BP + -0x6]
1018:0679  053400           ADD AX,0x34
1018:067c  52               PUSH DX
1018:067d  50               PUSH AX
1018:067e  9a6aaf1010       CALLF 0x1010:af6a
1018:0683  8946fc           MOV word ptr [BP + -0x4],AX
1018:0686  0bc0             OR AX,AX
1018:0688  7e49             JLE 0x1018:06d3
1018:068a  48               DEC AX
1018:068b  50               PUSH AX
1018:068c  8bc6             MOV AX,SI
1018:068e  8b56fa           MOV DX,word ptr [BP + -0x6]
1018:0691  053400           ADD AX,0x34
1018:0694  52               PUSH DX
1018:0695  50               PUSH AX
1018:0696  9a20af1010       CALLF 0x1010:af20
1018:069b  8846ff           MOV byte ptr [BP + -0x1],AL
1018:069e  3c20             CMP AL,0x20
1018:06a0  7431             JZ 0x1018:06d3
1018:06a2  3c2d             CMP AL,0x2d
1018:06a4  742d             JZ 0x1018:06d3
1018:06a6  3c2e             CMP AL,0x2e
1018:06a8  7414             JZ 0x1018:06be
1018:06aa  3c3a             CMP AL,0x3a
1018:06ac  7410             JZ 0x1018:06be
1018:06ae  3c21             CMP AL,0x21
1018:06b0  740c             JZ 0x1018:06be
1018:06b2  3c3f             CMP AL,0x3f
1018:06b4  7408             JZ 0x1018:06be
1018:06b6  680810           PUSH 0x1008
1018:06b9  689ac8           PUSH -0x3766
1018:06bc  eb06             JMP 0x1018:06c4
LAB_1018_06be:
1018:06be  681810           PUSH 0x1018
1018:06c1  68b47c           PUSH 0x7cb4
LAB_1018_06c4:
1018:06c4  8bc6             MOV AX,SI
1018:06c6  8b56fa           MOV DX,word ptr [BP + -0x6]
1018:06c9  053400           ADD AX,0x34
1018:06cc  52               PUSH DX
1018:06cd  50               PUSH AX
1018:06ce  9a92b41010       CALLF 0x1010:b492
LAB_1018_06d3:
1018:06d3  8bc7             MOV AX,DI
1018:06d5  8b5608           MOV DX,word ptr [BP + 0x8]
1018:06d8  05c400           ADD AX,0xc4
1018:06db  52               PUSH DX
1018:06dc  50               PUSH AX
1018:06dd  8bc6             MOV AX,SI
1018:06df  8b56fa           MOV DX,word ptr [BP + -0x6]
1018:06e2  053400           ADD AX,0x34
1018:06e5  52               PUSH DX
1018:06e6  50               PUSH AX
1018:06e7  9a92b41010       CALLF 0x1010:b492
1018:06ec  e9d100           JMP 0x1018:07c0
LAB_1018_06f0:
1018:06f0  16               PUSH SS
1018:06f1  1f               POP DS
1018:06f2  8b76f8           MOV SI,word ptr [BP + -0x8]
1018:06f5  8b46fa           MOV AX,word ptr [BP + -0x6]
1018:06f8  0bc6             OR AX,SI
1018:06fa  0f84c200         JZ 0x1018:07c0
1018:06fe  8bc6             MOV AX,SI
1018:0700  8b56fa           MOV DX,word ptr [BP + -0x6]
1018:0703  054000           ADD AX,0x40
1018:0706  52               PUSH DX
1018:0707  50               PUSH AX
1018:0708  9a78af1010       CALLF 0x1010:af78
1018:070d  0bc0             OR AX,AX
1018:070f  7515             JNZ 0x1018:0726
1018:0711  680810           PUSH 0x1008
1018:0714  6896c8           PUSH -0x376a
1018:0717  8bc6             MOV AX,SI
1018:0719  8b56fa           MOV DX,word ptr [BP + -0x6]
1018:071c  054000           ADD AX,0x40
1018:071f  52               PUSH DX
1018:0720  50               PUSH AX
1018:0721  9a92b41010       CALLF 0x1010:b492
LAB_1018_0726:
1018:0726  33c9             XOR CX,CX
1018:0728  8e5e08           MOV DS,word ptr [BP + 0x8]
1018:072b  894efe           MOV word ptr [BP + -0x2],CX
1018:072e  388dc400         CMP byte ptr [DI + 0xc4],CL
1018:0732  7504             JNZ 0x1018:0738
1018:0734  8bf1             MOV SI,CX
1018:0736  eb0f             JMP 0x1018:0747
LAB_1018_0738:
1018:0738  894efe           MOV word ptr [BP + -0x2],CX
1018:073b  8bf1             MOV SI,CX
LAB_1018_073d:
1018:073d  8d9dc400         LEA BX,[DI + 0xc4]
1018:0741  46               INC SI
1018:0742  803800           CMP byte ptr [BX + SI],0x0
1018:0745  75f6             JNZ 0x1018:073d
LAB_1018_0747:
1018:0747  0bf6             OR SI,SI
1018:0749  7e0e             JLE 0x1018:0759
LAB_1018_074b:
1018:074b  8bdf             MOV BX,DI
1018:074d  80b8c30020       CMP byte ptr [BX + SI + 0xc3],0x20
1018:0752  7f05             JG 0x1018:0759
1018:0754  4e               DEC SI
1018:0755  0bf6             OR SI,SI
1018:0757  7ff2             JG 0x1018:074b
LAB_1018_0759:
1018:0759  16               PUSH SS
1018:075a  1f               POP DS
1018:075b  8bdf             MOV BX,DI
1018:075d  8e4608           MOV ES,word ptr [BP + 0x8]
1018:0760  26c680c40000     MOV byte ptr ES:[BX + SI + 0xc4],0x0
1018:0766  8d87c400         LEA AX,[BX + 0xc4]
1018:076a  06               PUSH ES
1018:076b  50               PUSH AX
1018:076c  668b46f8         MOV EAX,dword ptr [BP + -0x8]
1018:0770  054000           ADD AX,0x40
1018:0773  6650             PUSH EAX
1018:0775  9a92b41010       CALLF 0x1010:b492
1018:077a  8b76f8           MOV SI,word ptr [BP + -0x8]
1018:077d  eb41             JMP 0x1018:07c0
LAB_1018_0780:
1018:0780  16               PUSH SS
1018:0781  1f               POP DS
1018:0782  8b76f8           MOV SI,word ptr [BP + -0x8]
1018:0785  8b46fa           MOV AX,word ptr [BP + -0x6]
1018:0788  0bc6             OR AX,SI
1018:078a  7434             JZ 0x1018:07c0
1018:078c  8d46ce           LEA AX,[BP + -0x32]
1018:078f  16               PUSH SS
1018:0790  50               PUSH AX
1018:0791  8bc6             MOV AX,SI
1018:0793  8b56fa           MOV DX,word ptr [BP + -0x6]
1018:0796  054c00           ADD AX,0x4c
1018:0799  eb1a             JMP 0x1018:07b5
LAB_1018_079c:
1018:079c  16               PUSH SS
1018:079d  1f               POP DS
1018:079e  8b76f8           MOV SI,word ptr [BP + -0x8]
1018:07a1  8b46fa           MOV AX,word ptr [BP + -0x6]
1018:07a4  0bc6             OR AX,SI
1018:07a6  7418             JZ 0x1018:07c0
1018:07a8  8d46ce           LEA AX,[BP + -0x32]
1018:07ab  16               PUSH SS
1018:07ac  50               PUSH AX
1018:07ad  8bc6             MOV AX,SI
1018:07af  8b56fa           MOV DX,word ptr [BP + -0x6]
1018:07b2  053400           ADD AX,0x34
LAB_1018_07b5:
1018:07b5  52               PUSH DX
1018:07b6  50               PUSH AX
1018:07b7  ff7608           PUSH word ptr [BP + 0x8]
1018:07ba  57               PUSH DI
1018:07bb  9a2e0e1810       CALLF 0x1018:0e2e
LAB_1018_07c0:
1018:07c0  c746fe0000       MOV word ptr [BP + -0x2],0x0
1018:07c5  8976f8           MOV word ptr [BP + -0x8],SI
LAB_1018_07c8:
1018:07c8  8d46ce           LEA AX,[BP + -0x32]
1018:07cb  16               PUSH SS
1018:07cc  50               PUSH AX
1018:07cd  ff7608           PUSH word ptr [BP + 0x8]
1018:07d0  57               PUSH DI
1018:07d1  9a4aec1010       CALLF 0x1010:ec4a
1018:07d6  0bc0             OR AX,AX
1018:07d8  0f85ebfd         JNZ 0x1018:05c7
LAB_1018_07dc:
1018:07dc  be0100           MOV SI,0x1
LAB_1018_07df:
1018:07df  8d46d6           LEA AX,[BP + -0x2a]
1018:07e2  16               PUSH SS
1018:07e3  50               PUSH AX
1018:07e4  9ae8220010       CALLF 0x1000:22e8
1018:07e9  8d46d6           LEA AX,[BP + -0x2a]
1018:07ec  16               PUSH SS
1018:07ed  50               PUSH AX
1018:07ee  9a22150010       CALLF 0x1000:1522
1018:07f3  8bc6             MOV AX,SI
1018:07f5  5e               POP SI
1018:07f6  5f               POP DI
1018:07f7  c9               LEAVE
1018:07f8  ca0800           RETF 0x8

; ==== vep_CompileFile ====
1018:07fc  c8320000         ENTER 0x32,0x0
1018:0800  57               PUSH DI
1018:0801  56               PUSH SI
1018:0802  8b7606           MOV SI,word ptr [BP + 0x6]
1018:0805  66c746f800000000 MOV dword ptr [BP + -0x8],0x0
1018:080d  66ff760a         PUSH dword ptr [BP + 0xa]
1018:0811  6a01             PUSH 0x1
1018:0813  ff36d80b         PUSH word ptr [0xbd8]
1018:0817  6a01             PUSH 0x1
1018:0819  8d46ce           LEA AX,[BP + -0x32]
1018:081c  16               PUSH SS
1018:081d  50               PUSH AX
1018:081e  9aee200010       CALLF 0x1000:20ee
1018:0823  8e4608           MOV ES,word ptr [BP + 0x8]
1018:0826  26c784ba001000   MOV word ptr ES:[SI + 0xba],0x10
1018:082d  33ff             XOR DI,DI
1018:082f  897efe           MOV word ptr [BP + -0x2],DI
1018:0832  c45ece           LES BX,[BP + -0x32]
1018:0835  268b5f02         MOV BX,word ptr ES:[BX + 0x2]
1018:0839  8d46d2           LEA AX,[BP + -0x2e]
1018:083c  03d8             ADD BX,AX
1018:083e  36c41f           LES BX,SS:[BX]
1018:0841  26837f2aff       CMP word ptr ES:[BX + 0x2a],-0x1
1018:0846  7506             JNZ 0x1018:084e
1018:0848  8b76fe           MOV SI,word ptr [BP + -0x2]
1018:084b  e9c305           JMP 0x1018:0e11
LAB_1018_084e:
1018:084e  8d46ce           LEA AX,[BP + -0x32]
1018:0851  16               PUSH SS
1018:0852  50               PUSH AX
1018:0853  ff7608           PUSH word ptr [BP + 0x8]
1018:0856  56               PUSH SI
1018:0857  9a4aec1010       CALLF 0x1010:ec4a
1018:085c  0bc0             OR AX,AX
1018:085e  0f84ac05         JZ 0x1018:0e0e
LAB_1018_0862:
1018:0862  8e5e08           MOV DS,word ptr [BP + 0x8]
1018:0865  80bcc40000       CMP byte ptr [SI + 0xc4],0x0
1018:086a  7508             JNZ 0x1018:0874
1018:086c  bf0100           MOV DI,0x1
1018:086f  16               PUSH SS
1018:0870  1f               POP DS
1018:0871  e98205           JMP 0x1018:0df6
LAB_1018_0874:
1018:0874  8b84ba00         MOV AX,word ptr [SI + 0xba]
1018:0878  3d1000           CMP AX,0x10
1018:087b  0f84ad02         JZ 0x1018:0b2c
1018:087f  7f19             JG 0x1018:089a
1018:0881  48               DEC AX
1018:0882  7438             JZ 0x1018:08bc
1018:0884  48               DEC AX
1018:0885  747d             JZ 0x1018:0904
1018:0887  48               DEC AX
1018:0888  48               DEC AX
1018:0889  0f843301         JZ 0x1018:09c0
1018:088d  2d0400           SUB AX,0x4
1018:0890  0f84e201         JZ 0x1018:0a76
LAB_1018_0894:
1018:0894  16               PUSH SS
1018:0895  1f               POP DS
1018:0896  e95b05           JMP 0x1018:0df4
LAB_1018_089a:
1018:089a  2d2000           SUB AX,0x20
1018:089d  0f843103         JZ 0x1018:0bd2
1018:08a1  2d2000           SUB AX,0x20
1018:08a4  0f84b003         JZ 0x1018:0c58
1018:08a8  2d4000           SUB AX,0x40
1018:08ab  0f84d303         JZ 0x1018:0c82
1018:08af  48               DEC AX
1018:08b0  0f84ec03         JZ 0x1018:0ca0
1018:08b4  48               DEC AX
1018:08b5  0f849304         JZ 0x1018:0d4c
1018:08b9  ebd9             JMP 0x1018:0894
LAB_1018_08bc:
1018:08bc  16               PUSH SS
1018:08bd  1f               POP DS
1018:08be  8bc6             MOV AX,SI
1018:08c0  8b5608           MOV DX,word ptr [BP + 0x8]
1018:08c3  05c400           ADD AX,0xc4
1018:08c6  52               PUSH DX
1018:08c7  50               PUSH AX
1018:08c8  6a01             PUSH 0x1
1018:08ca  52               PUSH DX
1018:08cb  56               PUSH SI
1018:08cc  9a38031810       CALLF 0x1018:0338
1018:08d1  8946fc           MOV word ptr [BP + -0x4],AX
1018:08d4  8956fe           MOV word ptr [BP + -0x2],DX
1018:08d7  0bd0             OR DX,AX
1018:08d9  741d             JZ 0x1018:08f8
1018:08db  ff76fe           PUSH word ptr [BP + -0x2]
1018:08de  50               PUSH AX
1018:08df  8bc6             MOV AX,SI
1018:08e1  8b5608           MOV DX,word ptr [BP + 0x8]
1018:08e4  050800           ADD AX,0x8
1018:08e7  52               PUSH DX
1018:08e8  50               PUSH AX
1018:08e9  9a58771010       CALLF 0x1010:7758
1018:08ee  8946f8           MOV word ptr [BP + -0x8],AX
1018:08f1  8956fa           MOV word ptr [BP + -0x6],DX
1018:08f4  e9fd04           JMP 0x1018:0df4
LAB_1018_08f8:
1018:08f8  66c746f800000000 MOV dword ptr [BP + -0x8],0x0
1018:0900  e9f104           JMP 0x1018:0df4
LAB_1018_0904:
1018:0904  16               PUSH SS
1018:0905  1f               POP DS
1018:0906  8b7ef8           MOV DI,word ptr [BP + -0x8]
1018:0909  8b46fa           MOV AX,word ptr [BP + -0x6]
1018:090c  0bc7             OR AX,DI
1018:090e  0f84e204         JZ 0x1018:0df4
1018:0912  8bc7             MOV AX,DI
1018:0914  8b56fa           MOV DX,word ptr [BP + -0x6]
1018:0917  051000           ADD AX,0x10
1018:091a  52               PUSH DX
1018:091b  50               PUSH AX
1018:091c  9a78af1010       CALLF 0x1010:af78
1018:0921  0bc0             OR AX,AX
1018:0923  7515             JNZ 0x1018:093a
1018:0925  680810           PUSH 0x1008
1018:0928  6896c8           PUSH -0x376a
1018:092b  8bc7             MOV AX,DI
1018:092d  8b56fa           MOV DX,word ptr [BP + -0x6]
1018:0930  051000           ADD AX,0x10
1018:0933  52               PUSH DX
1018:0934  50               PUSH AX
1018:0935  9a92b41010       CALLF 0x1010:b492
LAB_1018_093a:
1018:093a  8bc6             MOV AX,SI
1018:093c  8b5608           MOV DX,word ptr [BP + 0x8]
1018:093f  05c400           ADD AX,0xc4
1018:0942  8eda             MOV DS,DX
1018:0944  8ec2             MOV ES,DX
1018:0946  8bd8             MOV BX,AX
1018:0948  26803f00         CMP byte ptr ES:[BX],0x0
1018:094c  7506             JNZ 0x1018:0954
1018:094e  8b7e06           MOV DI,word ptr [BP + 0x6]
1018:0951  eb1f             JMP 0x1018:0972
LAB_1018_0954:
1018:0954  8946fc           MOV word ptr [BP + -0x4],AX
1018:0957  8bf0             MOV SI,AX
1018:0959  8b7e06           MOV DI,word ptr [BP + 0x6]
LAB_1018_095c:
1018:095c  8a04             MOV AL,byte ptr [SI]
1018:095e  98               CBW
1018:095f  8bd8             MOV BX,AX
1018:0961  36f687870a02     TEST byte ptr SS:[BX + 0xa87],0x2
1018:0967  7403             JZ 0x1018:096c
1018:0969  802c20           SUB byte ptr [SI],0x20
LAB_1018_096c:
1018:096c  46               INC SI
1018:096d  803c00           CMP byte ptr [SI],0x0
1018:0970  75ea             JNZ 0x1018:095c
LAB_1018_0972:
1018:0972  33f6             XOR SI,SI
1018:0974  8e5e08           MOV DS,word ptr [BP + 0x8]
1018:0977  80bdc40000       CMP byte ptr [DI + 0xc4],0x0
1018:097c  740a             JZ 0x1018:0988
LAB_1018_097e:
1018:097e  8d9dc400         LEA BX,[DI + 0xc4]
1018:0982  46               INC SI
1018:0983  803800           CMP byte ptr [BX + SI],0x0
1018:0986  75f6             JNZ 0x1018:097e
LAB_1018_0988:
1018:0988  0bf6             OR SI,SI
1018:098a  7e0e             JLE 0x1018:099a
LAB_1018_098c:
1018:098c  8bdf             MOV BX,DI
1018:098e  80b8c30020       CMP byte ptr [BX + SI + 0xc3],0x20
1018:0993  7f05             JG 0x1018:099a
1018:0995  4e               DEC SI
1018:0996  0bf6             OR SI,SI
1018:0998  7ff2             JG 0x1018:098c
LAB_1018_099a:
1018:099a  16               PUSH SS
1018:099b  1f               POP DS
1018:099c  8bdf             MOV BX,DI
1018:099e  8e4608           MOV ES,word ptr [BP + 0x8]
1018:09a1  26c680c40000     MOV byte ptr ES:[BX + SI + 0xc4],0x0
1018:09a7  8d87c400         LEA AX,[BX + 0xc4]
1018:09ab  06               PUSH ES
1018:09ac  50               PUSH AX
1018:09ad  8b46f8           MOV AX,word ptr [BP + -0x8]
1018:09b0  8b56fa           MOV DX,word ptr [BP + -0x6]
1018:09b3  051000           ADD AX,0x10
LAB_1018_09b6:
1018:09b6  52               PUSH DX
1018:09b7  50               PUSH AX
1018:09b8  9a92b41010       CALLF 0x1010:b492
1018:09bd  e93404           JMP 0x1018:0df4
LAB_1018_09c0:
1018:09c0  16               PUSH SS
1018:09c1  1f               POP DS
1018:09c2  8b7ef8           MOV DI,word ptr [BP + -0x8]
1018:09c5  8b46fa           MOV AX,word ptr [BP + -0x6]
1018:09c8  0bc7             OR AX,DI
1018:09ca  0f842604         JZ 0x1018:0df4
1018:09ce  8bc7             MOV AX,DI
1018:09d0  8b56fa           MOV DX,word ptr [BP + -0x6]
1018:09d3  051c00           ADD AX,0x1c
1018:09d6  52               PUSH DX
1018:09d7  50               PUSH AX
1018:09d8  9a78af1010       CALLF 0x1010:af78
1018:09dd  0bc0             OR AX,AX
1018:09df  7515             JNZ 0x1018:09f6
1018:09e1  680810           PUSH 0x1008
1018:09e4  6896c8           PUSH -0x376a
1018:09e7  8bc7             MOV AX,DI
1018:09e9  8b56fa           MOV DX,word ptr [BP + -0x6]
1018:09ec  051c00           ADD AX,0x1c
1018:09ef  52               PUSH DX
1018:09f0  50               PUSH AX
1018:09f1  9a92b41010       CALLF 0x1010:b492
LAB_1018_09f6:
1018:09f6  8bc6             MOV AX,SI
1018:09f8  8b5608           MOV DX,word ptr [BP + 0x8]
1018:09fb  05c400           ADD AX,0xc4
1018:09fe  8eda             MOV DS,DX
1018:0a00  8ec2             MOV ES,DX
1018:0a02  8bd8             MOV BX,AX
1018:0a04  26803f00         CMP byte ptr ES:[BX],0x0
1018:0a08  7506             JNZ 0x1018:0a10
1018:0a0a  8b7e06           MOV DI,word ptr [BP + 0x6]
1018:0a0d  eb1f             JMP 0x1018:0a2e
LAB_1018_0a10:
1018:0a10  8946fc           MOV word ptr [BP + -0x4],AX
1018:0a13  8bf0             MOV SI,AX
1018:0a15  8b7e06           MOV DI,word ptr [BP + 0x6]
LAB_1018_0a18:
1018:0a18  8a04             MOV AL,byte ptr [SI]
1018:0a1a  98               CBW
1018:0a1b  8bd8             MOV BX,AX
1018:0a1d  36f687870a02     TEST byte ptr SS:[BX + 0xa87],0x2
1018:0a23  7403             JZ 0x1018:0a28
1018:0a25  802c20           SUB byte ptr [SI],0x20
LAB_1018_0a28:
1018:0a28  46               INC SI
1018:0a29  803c00           CMP byte ptr [SI],0x0
1018:0a2c  75ea             JNZ 0x1018:0a18
LAB_1018_0a2e:
1018:0a2e  33f6             XOR SI,SI
1018:0a30  8e5e08           MOV DS,word ptr [BP + 0x8]
1018:0a33  80bdc40000       CMP byte ptr [DI + 0xc4],0x0
1018:0a38  740a             JZ 0x1018:0a44
LAB_1018_0a3a:
1018:0a3a  8d9dc400         LEA BX,[DI + 0xc4]
1018:0a3e  46               INC SI
1018:0a3f  803800           CMP byte ptr [BX + SI],0x0
1018:0a42  75f6             JNZ 0x1018:0a3a
LAB_1018_0a44:
1018:0a44  0bf6             OR SI,SI
1018:0a46  7e0e             JLE 0x1018:0a56
LAB_1018_0a48:
1018:0a48  8bdf             MOV BX,DI
1018:0a4a  80b8c30020       CMP byte ptr [BX + SI + 0xc3],0x20
1018:0a4f  7f05             JG 0x1018:0a56
1018:0a51  4e               DEC SI
1018:0a52  0bf6             OR SI,SI
1018:0a54  7ff2             JG 0x1018:0a48
LAB_1018_0a56:
1018:0a56  16               PUSH SS
1018:0a57  1f               POP DS
1018:0a58  8bdf             MOV BX,DI
1018:0a5a  8e4608           MOV ES,word ptr [BP + 0x8]
1018:0a5d  26c680c40000     MOV byte ptr ES:[BX + SI + 0xc4],0x0
1018:0a63  8d87c400         LEA AX,[BX + 0xc4]
1018:0a67  06               PUSH ES
1018:0a68  50               PUSH AX
1018:0a69  8b46f8           MOV AX,word ptr [BP + -0x8]
1018:0a6c  8b56fa           MOV DX,word ptr [BP + -0x6]
1018:0a6f  051c00           ADD AX,0x1c
1018:0a72  e941ff           JMP 0x1018:09b6
LAB_1018_0a76:
1018:0a76  16               PUSH SS
1018:0a77  1f               POP DS
1018:0a78  8b7ef8           MOV DI,word ptr [BP + -0x8]
1018:0a7b  8b46fa           MOV AX,word ptr [BP + -0x6]
1018:0a7e  0bc7             OR AX,DI
1018:0a80  0f847003         JZ 0x1018:0df4
1018:0a84  8bc7             MOV AX,DI
1018:0a86  8b56fa           MOV DX,word ptr [BP + -0x6]
1018:0a89  052800           ADD AX,0x28
1018:0a8c  52               PUSH DX
1018:0a8d  50               PUSH AX
1018:0a8e  9a78af1010       CALLF 0x1010:af78
1018:0a93  0bc0             OR AX,AX
1018:0a95  7515             JNZ 0x1018:0aac
1018:0a97  680810           PUSH 0x1008
1018:0a9a  6896c8           PUSH -0x376a
1018:0a9d  8bc7             MOV AX,DI
1018:0a9f  8b56fa           MOV DX,word ptr [BP + -0x6]
1018:0aa2  052800           ADD AX,0x28
1018:0aa5  52               PUSH DX
1018:0aa6  50               PUSH AX
1018:0aa7  9a92b41010       CALLF 0x1010:b492
LAB_1018_0aac:
1018:0aac  8bc6             MOV AX,SI
1018:0aae  8b5608           MOV DX,word ptr [BP + 0x8]
1018:0ab1  05c400           ADD AX,0xc4
1018:0ab4  8eda             MOV DS,DX
1018:0ab6  8ec2             MOV ES,DX
1018:0ab8  8bd8             MOV BX,AX
1018:0aba  26803f00         CMP byte ptr ES:[BX],0x0
1018:0abe  7506             JNZ 0x1018:0ac6
1018:0ac0  8b7e06           MOV DI,word ptr [BP + 0x6]
1018:0ac3  eb1f             JMP 0x1018:0ae4
LAB_1018_0ac6:
1018:0ac6  8946fc           MOV word ptr [BP + -0x4],AX
1018:0ac9  8bf0             MOV SI,AX
1018:0acb  8b7e06           MOV DI,word ptr [BP + 0x6]
LAB_1018_0ace:
1018:0ace  8a04             MOV AL,byte ptr [SI]
1018:0ad0  98               CBW
1018:0ad1  8bd8             MOV BX,AX
1018:0ad3  36f687870a02     TEST byte ptr SS:[BX + 0xa87],0x2
1018:0ad9  7403             JZ 0x1018:0ade
1018:0adb  802c20           SUB byte ptr [SI],0x20
LAB_1018_0ade:
1018:0ade  46               INC SI
1018:0adf  803c00           CMP byte ptr [SI],0x0
1018:0ae2  75ea             JNZ 0x1018:0ace
LAB_1018_0ae4:
1018:0ae4  33f6             XOR SI,SI
1018:0ae6  8e5e08           MOV DS,word ptr [BP + 0x8]
1018:0ae9  80bdc40000       CMP byte ptr [DI + 0xc4],0x0
1018:0aee  740a             JZ 0x1018:0afa
LAB_1018_0af0:
1018:0af0  8d9dc400         LEA BX,[DI + 0xc4]
1018:0af4  46               INC SI
1018:0af5  803800           CMP byte ptr [BX + SI],0x0
1018:0af8  75f6             JNZ 0x1018:0af0
LAB_1018_0afa:
1018:0afa  0bf6             OR SI,SI
1018:0afc  7e0e             JLE 0x1018:0b0c
LAB_1018_0afe:
1018:0afe  8bdf             MOV BX,DI
1018:0b00  80b8c30020       CMP byte ptr [BX + SI + 0xc3],0x20
1018:0b05  7f05             JG 0x1018:0b0c
1018:0b07  4e               DEC SI
1018:0b08  0bf6             OR SI,SI
1018:0b0a  7ff2             JG 0x1018:0afe
LAB_1018_0b0c:
1018:0b0c  16               PUSH SS
1018:0b0d  1f               POP DS
1018:0b0e  8bdf             MOV BX,DI
1018:0b10  8e4608           MOV ES,word ptr [BP + 0x8]
1018:0b13  26c680c40000     MOV byte ptr ES:[BX + SI + 0xc4],0x0
1018:0b19  8d87c400         LEA AX,[BX + 0xc4]
1018:0b1d  06               PUSH ES
1018:0b1e  50               PUSH AX
1018:0b1f  8b46f8           MOV AX,word ptr [BP + -0x8]
1018:0b22  8b56fa           MOV DX,word ptr [BP + -0x6]
1018:0b25  052800           ADD AX,0x28
1018:0b28  e98bfe           JMP 0x1018:09b6
LAB_1018_0b2c:
1018:0b2c  897efe           MOV word ptr [BP + -0x2],DI
1018:0b2f  16               PUSH SS
1018:0b30  1f               POP DS
1018:0b31  8bf7             MOV SI,DI
1018:0b33  8b7ef8           MOV DI,word ptr [BP + -0x8]
1018:0b36  8b46fa           MOV AX,word ptr [BP + -0x6]
1018:0b39  0bc7             OR AX,DI
1018:0b3b  0f84b502         JZ 0x1018:0df4
1018:0b3f  8bc7             MOV AX,DI
1018:0b41  8b56fa           MOV DX,word ptr [BP + -0x6]
1018:0b44  053400           ADD AX,0x34
1018:0b47  52               PUSH DX
1018:0b48  50               PUSH AX
1018:0b49  9a78af1010       CALLF 0x1010:af78
1018:0b4e  0bc0             OR AX,AX
1018:0b50  756b             JNZ 0x1018:0bbd
1018:0b52  0bf6             OR SI,SI
1018:0b54  7408             JZ 0x1018:0b5e
1018:0b56  681810           PUSH 0x1018
1018:0b59  68ae7c           PUSH 0x7cae
1018:0b5c  eb50             JMP 0x1018:0bae
LAB_1018_0b5e:
1018:0b5e  8bc7             MOV AX,DI
1018:0b60  8b56fa           MOV DX,word ptr [BP + -0x6]
1018:0b63  053400           ADD AX,0x34
1018:0b66  52               PUSH DX
1018:0b67  50               PUSH AX
1018:0b68  9a6aaf1010       CALLF 0x1010:af6a
1018:0b6d  8946fc           MOV word ptr [BP + -0x4],AX
1018:0b70  0bc0             OR AX,AX
1018:0b72  7e49             JLE 0x1018:0bbd
1018:0b74  48               DEC AX
1018:0b75  50               PUSH AX
1018:0b76  8bc7             MOV AX,DI
1018:0b78  8b56fa           MOV DX,word ptr [BP + -0x6]
1018:0b7b  053400           ADD AX,0x34
1018:0b7e  52               PUSH DX
1018:0b7f  50               PUSH AX
1018:0b80  9a20af1010       CALLF 0x1010:af20
1018:0b85  8846ff           MOV byte ptr [BP + -0x1],AL
1018:0b88  3c20             CMP AL,0x20
1018:0b8a  7431             JZ 0x1018:0bbd
1018:0b8c  3c2d             CMP AL,0x2d
1018:0b8e  742d             JZ 0x1018:0bbd
1018:0b90  3c2e             CMP AL,0x2e
1018:0b92  7414             JZ 0x1018:0ba8
1018:0b94  3c3a             CMP AL,0x3a
1018:0b96  7410             JZ 0x1018:0ba8
1018:0b98  3c21             CMP AL,0x21
1018:0b9a  740c             JZ 0x1018:0ba8
1018:0b9c  3c3f             CMP AL,0x3f
1018:0b9e  7408             JZ 0x1018:0ba8
1018:0ba0  680810           PUSH 0x1008
1018:0ba3  689ac8           PUSH -0x3766
1018:0ba6  eb06             JMP 0x1018:0bae
LAB_1018_0ba8:
1018:0ba8  681810           PUSH 0x1018
1018:0bab  68b47c           PUSH 0x7cb4
LAB_1018_0bae:
1018:0bae  8bc7             MOV AX,DI
1018:0bb0  8b56fa           MOV DX,word ptr [BP + -0x6]
1018:0bb3  053400           ADD AX,0x34
1018:0bb6  52               PUSH DX
1018:0bb7  50               PUSH AX
1018:0bb8  9a92b41010       CALLF 0x1010:b492
LAB_1018_0bbd:
1018:0bbd  668b4606         MOV EAX,dword ptr [BP + 0x6]
1018:0bc1  05c400           ADD AX,0xc4
1018:0bc4  6650             PUSH EAX
1018:0bc6  8bc7             MOV AX,DI
1018:0bc8  8b56fa           MOV DX,word ptr [BP + -0x6]
1018:0bcb  053400           ADD AX,0x34
1018:0bce  e9e5fd           JMP 0x1018:09b6
LAB_1018_0bd2:
1018:0bd2  16               PUSH SS
1018:0bd3  1f               POP DS
1018:0bd4  8b7ef8           MOV DI,word ptr [BP + -0x8]
1018:0bd7  8b46fa           MOV AX,word ptr [BP + -0x6]
1018:0bda  0bc7             OR AX,DI
1018:0bdc  0f841402         JZ 0x1018:0df4
1018:0be0  8bc7             MOV AX,DI
1018:0be2  8b56fa           MOV DX,word ptr [BP + -0x6]
1018:0be5  054000           ADD AX,0x40
1018:0be8  52               PUSH DX
1018:0be9  50               PUSH AX
1018:0bea  9a78af1010       CALLF 0x1010:af78
1018:0bef  0bc0             OR AX,AX
1018:0bf1  7515             JNZ 0x1018:0c08
1018:0bf3  680810           PUSH 0x1008
1018:0bf6  6896c8           PUSH -0x376a
1018:0bf9  8bc7             MOV AX,DI
1018:0bfb  8b56fa           MOV DX,word ptr [BP + -0x6]
1018:0bfe  054000           ADD AX,0x40
1018:0c01  52               PUSH DX
1018:0c02  50               PUSH AX
1018:0c03  9a92b41010       CALLF 0x1010:b492
LAB_1018_0c08:
1018:0c08  33f6             XOR SI,SI
1018:0c0a  8e5e08           MOV DS,word ptr [BP + 0x8]
1018:0c0d  8b5e06           MOV BX,word ptr [BP + 0x6]
1018:0c10  80bfc40000       CMP byte ptr [BX + 0xc4],0x0
1018:0c15  743d             JZ 0x1018:0c54
1018:0c17  8bfb             MOV DI,BX
LAB_1018_0c19:
1018:0c19  8d9dc400         LEA BX,[DI + 0xc4]
1018:0c1d  46               INC SI
1018:0c1e  803800           CMP byte ptr [BX + SI],0x0
1018:0c21  75f6             JNZ 0x1018:0c19
LAB_1018_0c23:
1018:0c23  0bf6             OR SI,SI
1018:0c25  7e0e             JLE 0x1018:0c35
LAB_1018_0c27:
1018:0c27  8bdf             MOV BX,DI
1018:0c29  80b8c30020       CMP byte ptr [BX + SI + 0xc3],0x20
1018:0c2e  7f05             JG 0x1018:0c35
1018:0c30  4e               DEC SI
1018:0c31  0bf6             OR SI,SI
1018:0c33  7ff2             JG 0x1018:0c27
LAB_1018_0c35:
1018:0c35  16               PUSH SS
1018:0c36  1f               POP DS
1018:0c37  8bdf             MOV BX,DI
1018:0c39  8e4608           MOV ES,word ptr [BP + 0x8]
1018:0c3c  26c680c40000     MOV byte ptr ES:[BX + SI + 0xc4],0x0
1018:0c42  8d87c400         LEA AX,[BX + 0xc4]
1018:0c46  06               PUSH ES
1018:0c47  50               PUSH AX
1018:0c48  8b46f8           MOV AX,word ptr [BP + -0x8]
1018:0c4b  8b56fa           MOV DX,word ptr [BP + -0x6]
1018:0c4e  054000           ADD AX,0x40
1018:0c51  e962fd           JMP 0x1018:09b6
LAB_1018_0c54:
1018:0c54  8bfb             MOV DI,BX
1018:0c56  ebcb             JMP 0x1018:0c23
LAB_1018_0c58:
1018:0c58  16               PUSH SS
1018:0c59  1f               POP DS
1018:0c5a  8b7ef8           MOV DI,word ptr [BP + -0x8]
1018:0c5d  8b46fa           MOV AX,word ptr [BP + -0x6]
1018:0c60  0bc7             OR AX,DI
1018:0c62  0f848e01         JZ 0x1018:0df4
1018:0c66  8d46ce           LEA AX,[BP + -0x32]
1018:0c69  16               PUSH SS
1018:0c6a  50               PUSH AX
1018:0c6b  8bc7             MOV AX,DI
1018:0c6d  8b56fa           MOV DX,word ptr [BP + -0x6]
1018:0c70  054c00           ADD AX,0x4c
LAB_1018_0c73:
1018:0c73  52               PUSH DX
1018:0c74  50               PUSH AX
1018:0c75  ff7608           PUSH word ptr [BP + 0x8]
1018:0c78  56               PUSH SI
1018:0c79  9a2e0e1810       CALLF 0x1018:0e2e
1018:0c7e  e97301           JMP 0x1018:0df4
LAB_1018_0c82:
1018:0c82  16               PUSH SS
1018:0c83  1f               POP DS
1018:0c84  8b7ef8           MOV DI,word ptr [BP + -0x8]
1018:0c87  8b46fa           MOV AX,word ptr [BP + -0x6]
1018:0c8a  0bc7             OR AX,DI
1018:0c8c  0f846401         JZ 0x1018:0df4
1018:0c90  8d46ce           LEA AX,[BP + -0x32]
1018:0c93  16               PUSH SS
1018:0c94  50               PUSH AX
1018:0c95  8bc7             MOV AX,DI
1018:0c97  8b56fa           MOV DX,word ptr [BP + -0x6]
1018:0c9a  053400           ADD AX,0x34
1018:0c9d  ebd4             JMP 0x1018:0c73
LAB_1018_0ca0:
1018:0ca0  16               PUSH SS
1018:0ca1  1f               POP DS
1018:0ca2  8b7ef8           MOV DI,word ptr [BP + -0x8]
1018:0ca5  8b46fa           MOV AX,word ptr [BP + -0x6]
1018:0ca8  0bc7             OR AX,DI
1018:0caa  0f844601         JZ 0x1018:0df4
1018:0cae  8bc7             MOV AX,DI
1018:0cb0  8b56fa           MOV DX,word ptr [BP + -0x6]
1018:0cb3  055800           ADD AX,0x58
1018:0cb6  52               PUSH DX
1018:0cb7  50               PUSH AX
1018:0cb8  9a78af1010       CALLF 0x1010:af78
1018:0cbd  0bc0             OR AX,AX
1018:0cbf  747e             JZ 0x1018:0d3f
1018:0cc1  8bc6             MOV AX,SI
1018:0cc3  8b5608           MOV DX,word ptr [BP + 0x8]
1018:0cc6  05c400           ADD AX,0xc4
1018:0cc9  8eda             MOV DS,DX
1018:0ccb  8ec2             MOV ES,DX
1018:0ccd  8bd8             MOV BX,AX
1018:0ccf  26803f00         CMP byte ptr ES:[BX],0x0
1018:0cd3  7505             JNZ 0x1018:0cda
1018:0cd5  8b7e06           MOV DI,word ptr [BP + 0x6]
1018:0cd8  eb1e             JMP 0x1018:0cf8
LAB_1018_0cda:
1018:0cda  8946fc           MOV word ptr [BP + -0x4],AX
1018:0cdd  8bf0             MOV SI,AX
1018:0cdf  8b7e06           MOV DI,word ptr [BP + 0x6]
LAB_1018_0ce2:
1018:0ce2  8a04             MOV AL,byte ptr [SI]
1018:0ce4  98               CBW
1018:0ce5  8bd8             MOV BX,AX
1018:0ce7  36f687870a02     TEST byte ptr SS:[BX + 0xa87],0x2
1018:0ced  7403             JZ 0x1018:0cf2
1018:0cef  802c20           SUB byte ptr [SI],0x20
LAB_1018_0cf2:
1018:0cf2  46               INC SI
1018:0cf3  803c00           CMP byte ptr [SI],0x0
1018:0cf6  75ea             JNZ 0x1018:0ce2
LAB_1018_0cf8:
1018:0cf8  33f6             XOR SI,SI
1018:0cfa  8e5e08           MOV DS,word ptr [BP + 0x8]
1018:0cfd  80bdc40000       CMP byte ptr [DI + 0xc4],0x0
1018:0d02  740a             JZ 0x1018:0d0e
LAB_1018_0d04:
1018:0d04  8d9dc400         LEA BX,[DI + 0xc4]
1018:0d08  46               INC SI
1018:0d09  803800           CMP byte ptr [BX + SI],0x0
1018:0d0c  75f6             JNZ 0x1018:0d04
LAB_1018_0d0e:
1018:0d0e  0bf6             OR SI,SI
1018:0d10  7e0e             JLE 0x1018:0d20
LAB_1018_0d12:
1018:0d12  8bdf             MOV BX,DI
1018:0d14  80b8c30020       CMP byte ptr [BX + SI + 0xc3],0x20
1018:0d19  7f05             JG 0x1018:0d20
1018:0d1b  4e               DEC SI
1018:0d1c  0bf6             OR SI,SI
1018:0d1e  7ff2             JG 0x1018:0d12
LAB_1018_0d20:
1018:0d20  16               PUSH SS
1018:0d21  1f               POP DS
1018:0d22  c45e06           LES BX,[BP + 0x6]
1018:0d25  26c680c40000     MOV byte ptr ES:[BX + SI + 0xc4],0x0
1018:0d2b  8d87c400         LEA AX,[BX + 0xc4]
1018:0d2f  06               PUSH ES
1018:0d30  50               PUSH AX
1018:0d31  668b46f8         MOV EAX,dword ptr [BP + -0x8]
1018:0d35  055800           ADD AX,0x58
1018:0d38  6650             PUSH EAX
1018:0d3a  9a92b41010       CALLF 0x1010:b492
LAB_1018_0d3f:
1018:0d3f  c45ef8           LES BX,[BP + -0x8]
1018:0d42  26c747660100     MOV word ptr ES:[BX + 0x66],0x1
1018:0d48  e9a900           JMP 0x1018:0df4
LAB_1018_0d4c:
1018:0d4c  16               PUSH SS
1018:0d4d  1f               POP DS
1018:0d4e  8b7ef8           MOV DI,word ptr [BP + -0x8]
1018:0d51  8b46fa           MOV AX,word ptr [BP + -0x6]
1018:0d54  0bc7             OR AX,DI
1018:0d56  0f849a00         JZ 0x1018:0df4
1018:0d5a  8bc7             MOV AX,DI
1018:0d5c  8b56fa           MOV DX,word ptr [BP + -0x6]
1018:0d5f  055800           ADD AX,0x58
1018:0d62  52               PUSH DX
1018:0d63  50               PUSH AX
1018:0d64  9a78af1010       CALLF 0x1010:af78
1018:0d69  0bc0             OR AX,AX
1018:0d6b  747e             JZ 0x1018:0deb
1018:0d6d  8bc6             MOV AX,SI
1018:0d6f  8b5608           MOV DX,word ptr [BP + 0x8]
1018:0d72  05c400           ADD AX,0xc4
1018:0d75  8eda             MOV DS,DX
1018:0d77  8ec2             MOV ES,DX
1018:0d79  8bd8             MOV BX,AX
1018:0d7b  26803f00         CMP byte ptr ES:[BX],0x0
1018:0d7f  7505             JNZ 0x1018:0d86
1018:0d81  8b7e06           MOV DI,word ptr [BP + 0x6]
1018:0d84  eb1e             JMP 0x1018:0da4
LAB_1018_0d86:
1018:0d86  8946fc           MOV word ptr [BP + -0x4],AX
1018:0d89  8bf0             MOV SI,AX
1018:0d8b  8b7e06           MOV DI,word ptr [BP + 0x6]
LAB_1018_0d8e:
1018:0d8e  8a04             MOV AL,byte ptr [SI]
1018:0d90  98               CBW
1018:0d91  8bd8             MOV BX,AX
1018:0d93  36f687870a02     TEST byte ptr SS:[BX + 0xa87],0x2
1018:0d99  7403             JZ 0x1018:0d9e
1018:0d9b  802c20           SUB byte ptr [SI],0x20
LAB_1018_0d9e:
1018:0d9e  46               INC SI
1018:0d9f  803c00           CMP byte ptr [SI],0x0
1018:0da2  75ea             JNZ 0x1018:0d8e
LAB_1018_0da4:
1018:0da4  33f6             XOR SI,SI
1018:0da6  8e5e08           MOV DS,word ptr [BP + 0x8]
1018:0da9  80bdc40000       CMP byte ptr [DI + 0xc4],0x0
1018:0dae  740a             JZ 0x1018:0dba
LAB_1018_0db0:
1018:0db0  8d9dc400         LEA BX,[DI + 0xc4]
1018:0db4  46               INC SI
1018:0db5  803800           CMP byte ptr [BX + SI],0x0
1018:0db8  75f6             JNZ 0x1018:0db0
LAB_1018_0dba:
1018:0dba  0bf6             OR SI,SI
1018:0dbc  7e0e             JLE 0x1018:0dcc
LAB_1018_0dbe:
1018:0dbe  8bdf             MOV BX,DI
1018:0dc0  80b8c30020       CMP byte ptr [BX + SI + 0xc3],0x20
1018:0dc5  7f05             JG 0x1018:0dcc
1018:0dc7  4e               DEC SI
1018:0dc8  0bf6             OR SI,SI
1018:0dca  7ff2             JG 0x1018:0dbe
LAB_1018_0dcc:
1018:0dcc  16               PUSH SS
1018:0dcd  1f               POP DS
1018:0dce  c45e06           LES BX,[BP + 0x6]
1018:0dd1  26c680c40000     MOV byte ptr ES:[BX + SI + 0xc4],0x0
1018:0dd7  8d87c400         LEA AX,[BX + 0xc4]
1018:0ddb  06               PUSH ES
1018:0ddc  50               PUSH AX
1018:0ddd  668b46f8         MOV EAX,dword ptr [BP + -0x8]
1018:0de1  055800           ADD AX,0x58
1018:0de4  6650             PUSH EAX
1018:0de6  9a92b41010       CALLF 0x1010:b492
LAB_1018_0deb:
1018:0deb  c45ef8           LES BX,[BP + -0x8]
1018:0dee  26c747680100     MOV word ptr ES:[BX + 0x68],0x1
LAB_1018_0df4:
1018:0df4  33ff             XOR DI,DI
LAB_1018_0df6:
1018:0df6  8d46ce           LEA AX,[BP + -0x32]
1018:0df9  16               PUSH SS
1018:0dfa  50               PUSH AX
1018:0dfb  66ff7606         PUSH dword ptr [BP + 0x6]
1018:0dff  9a4aec1010       CALLF 0x1010:ec4a
1018:0e04  0bc0             OR AX,AX
1018:0e06  7406             JZ 0x1018:0e0e
1018:0e08  8b7606           MOV SI,word ptr [BP + 0x6]
1018:0e0b  e954fa           JMP 0x1018:0862
LAB_1018_0e0e:
1018:0e0e  be0100           MOV SI,0x1
LAB_1018_0e11:
1018:0e11  8d46d6           LEA AX,[BP + -0x2a]
1018:0e14  16               PUSH SS
1018:0e15  50               PUSH AX
1018:0e16  9ae8220010       CALLF 0x1000:22e8
1018:0e1b  8d46d6           LEA AX,[BP + -0x2a]
1018:0e1e  16               PUSH SS
1018:0e1f  50               PUSH AX
1018:0e20  9a22150010       CALLF 0x1000:1522
1018:0e25  8bc6             MOV AX,SI
1018:0e27  5e               POP SI
1018:0e28  5f               POP DI
1018:0e29  c9               LEAVE
1018:0e2a  ca0800           RETF 0x8

; ==== vep_ReadChar ====
1018:0e2e  c8080000         ENTER 0x8,0x0
1018:0e32  57               PUSH DI
1018:0e33  56               PUSH SI
1018:0e34  8e5e08           MOV DS,word ptr [BP + 0x8]
1018:0e37  33c0             XOR AX,AX
1018:0e39  8946f8           MOV word ptr [BP + -0x8],AX
1018:0e3c  8946fa           MOV word ptr [BP + -0x6],AX
1018:0e3f  8946fc           MOV word ptr [BP + -0x4],AX
1018:0e42  8b4e06           MOV CX,word ptr [BP + 0x6]
1018:0e45  8cda             MOV DX,DS
1018:0e47  81c1c400         ADD CX,0xc4
1018:0e4b  8bf9             MOV DI,CX
1018:0e4d  8ec2             MOV ES,DX
1018:0e4f  b9ffff           MOV CX,0xffff
1018:0e52  f2ae             SCASB.REPNE ES:DI
1018:0e54  f7d1             NOT CX
1018:0e56  49               DEC CX
1018:0e57  894efe           MOV word ptr [BP + -0x2],CX
1018:0e5a  0bc9             OR CX,CX
1018:0e5c  7f48             JG 0x1018:0ea6
1018:0e5e  8b7e06           MOV DI,word ptr [BP + 0x6]
LAB_1018_0e61:
1018:0e61  8d9dc400         LEA BX,[DI + 0xc4]
1018:0e65  8b76fc           MOV SI,word ptr [BP + -0x4]
1018:0e68  80387b           CMP byte ptr [BX + SI],0x7b
1018:0e6b  7553             JNZ 0x1018:0ec0
1018:0e6d  16               PUSH SS
1018:0e6e  1f               POP DS
1018:0e6f  8bc7             MOV AX,DI
1018:0e71  8b5608           MOV DX,word ptr [BP + 0x8]
1018:0e74  03c6             ADD AX,SI
1018:0e76  05c500           ADD AX,0xc5
1018:0e79  52               PUSH DX
1018:0e7a  50               PUSH AX
1018:0e7b  66ff760a         PUSH dword ptr [BP + 0xa]
1018:0e7f  9a92b41010       CALLF 0x1010:b492
1018:0e84  c746fa0100       MOV word ptr [BP + -0x6],0x1
LAB_1018_0e89:
1018:0e89  33f6             XOR SI,SI
1018:0e8b  8b7e0e           MOV DI,word ptr [BP + 0xe]
LAB_1018_0e8e:
1018:0e8e  ff7610           PUSH word ptr [BP + 0x10]
1018:0e91  57               PUSH DI
1018:0e92  9a36170010       CALLF 0x1000:1736
1018:0e97  8846ff           MOV byte ptr [BP + -0x1],AL
1018:0e9a  3c7b             CMP AL,0x7b
1018:0e9c  7526             JNZ 0x1018:0ec4
1018:0e9e  c746fa0100       MOV word ptr [BP + -0x6],0x1
1018:0ea3  eb5a             JMP 0x1018:0eff
LAB_1018_0ea6:
1018:0ea6  8b5efc           MOV BX,word ptr [BP + -0x4]
1018:0ea9  8b7e06           MOV DI,word ptr [BP + 0x6]
LAB_1018_0eac:
1018:0eac  8db5c400         LEA SI,[DI + 0xc4]
1018:0eb0  80387b           CMP byte ptr [BX + SI],0x7b
1018:0eb3  7405             JZ 0x1018:0eba
1018:0eb5  43               INC BX
1018:0eb6  3bd9             CMP BX,CX
1018:0eb8  7cf2             JL 0x1018:0eac
LAB_1018_0eba:
1018:0eba  895efc           MOV word ptr [BP + -0x4],BX
1018:0ebd  eba2             JMP 0x1018:0e61
LAB_1018_0ec0:
1018:0ec0  16               PUSH SS
1018:0ec1  1f               POP DS
1018:0ec2  ebc5             JMP 0x1018:0e89
LAB_1018_0ec4:
1018:0ec4  807eff7d         CMP byte ptr [BP + -0x1],0x7d
1018:0ec8  7440             JZ 0x1018:0f0a
1018:0eca  837efa00         CMP word ptr [BP + -0x6],0x0
1018:0ece  741e             JZ 0x1018:0eee
1018:0ed0  807eff0a         CMP byte ptr [BP + -0x1],0xa
1018:0ed4  750a             JNZ 0x1018:0ee0
1018:0ed6  c45e06           LES BX,[BP + 0x6]
1018:0ed9  26c680c4000d     MOV byte ptr ES:[BX + SI + 0xc4],0xd
1018:0edf  46               INC SI
LAB_1018_0ee0:
1018:0ee0  c45e06           LES BX,[BP + 0x6]
1018:0ee3  8a46ff           MOV AL,byte ptr [BP + -0x1]
1018:0ee6  268880c400       MOV byte ptr ES:[BX + SI + 0xc4],AL
1018:0eeb  46               INC SI
1018:0eec  eb11             JMP 0x1018:0eff
LAB_1018_0eee:
1018:0eee  8e4610           MOV ES,word ptr [BP + 0x10]
1018:0ef1  26c41d           LES BX,ES:[DI]
1018:0ef4  8b4610           MOV AX,word ptr [BP + 0x10]
1018:0ef7  268b5f02         MOV BX,word ptr ES:[BX + 0x2]
1018:0efb  8ec0             MOV ES,AX
1018:0efd  03df             ADD BX,DI
LAB_1018_0eff:
1018:0eff  81fefe00         CMP SI,0xfe
1018:0f03  7c89             JL 0x1018:0e8e
1018:0f05  8976fc           MOV word ptr [BP + -0x4],SI
1018:0f08  eb08             JMP 0x1018:0f12
LAB_1018_0f0a:
1018:0f0a  8976fc           MOV word ptr [BP + -0x4],SI
1018:0f0d  c746f80100       MOV word ptr [BP + -0x8],0x1
LAB_1018_0f12:
1018:0f12  0bf6             OR SI,SI
1018:0f14  7418             JZ 0x1018:0f2e
1018:0f16  c45e06           LES BX,[BP + 0x6]
1018:0f19  26c680c40000     MOV byte ptr ES:[BX + SI + 0xc4],0x0
1018:0f1f  8d87c400         LEA AX,[BX + 0xc4]
1018:0f23  06               PUSH ES
1018:0f24  50               PUSH AX
1018:0f25  66ff760a         PUSH dword ptr [BP + 0xa]
1018:0f29  9a92b41010       CALLF 0x1010:b492
LAB_1018_0f2e:
1018:0f2e  837ef800         CMP word ptr [BP + -0x8],0x0
1018:0f32  0f8453ff         JZ 0x1018:0e89
1018:0f36  5e               POP SI
1018:0f37  5f               POP DI
1018:0f38  c9               LEAVE
1018:0f39  ca0c00           RETF 0xc

; ==== ini_ReadValueA ====
1018:0f3c  55               PUSH BP
1018:0f3d  8bec             MOV BP,SP
1018:0f3f  57               PUSH DI
1018:0f40  8b5e0e           MOV BX,word ptr [BP + 0xe]
1018:0f43  8b4610           MOV AX,word ptr [BP + 0x10]
1018:0f46  0bc3             OR AX,BX
1018:0f48  7424             JZ 0x1018:0f6e
1018:0f4a  668b4e0a         MOV ECX,dword ptr [BP + 0xa]
1018:0f4e  660bc9           OR ECX,ECX
1018:0f51  741b             JZ 0x1018:0f6e
1018:0f53  c57e06           LDS DI,[BP + 0x6]
1018:0f56  8b4610           MOV AX,word ptr [BP + 0x10]
1018:0f59  899d9200         MOV word ptr [DI + 0x92],BX
1018:0f5d  89859400         MOV word ptr [DI + 0x94],AX
1018:0f61  8b460c           MOV AX,word ptr [BP + 0xc]
1018:0f64  898d9600         MOV word ptr [DI + 0x96],CX
1018:0f68  89859800         MOV word ptr [DI + 0x98],AX
1018:0f6c  eb12             JMP 0x1018:0f80
LAB_1018_0f6e:
1018:0f6e  c45e06           LES BX,[BP + 0x6]
1018:0f71  662bc0           SUB EAX,EAX
1018:0f74  662689879200     MOV dword ptr ES:[BX + 0x92],EAX
1018:0f7a  662689879600     MOV dword ptr ES:[BX + 0x96],EAX
LAB_1018_0f80:
1018:0f80  16               PUSH SS
1018:0f81  1f               POP DS
1018:0f82  5f               POP DI
1018:0f83  c9               LEAVE
1018:0f84  ca0c00           RETF 0xc

; ==== ini_ReadValueB ====
1018:0f88  55               PUSH BP
1018:0f89  8bec             MOV BP,SP
1018:0f8b  57               PUSH DI
1018:0f8c  8b5e0e           MOV BX,word ptr [BP + 0xe]
1018:0f8f  8b4610           MOV AX,word ptr [BP + 0x10]
1018:0f92  0bc3             OR AX,BX
1018:0f94  7424             JZ 0x1018:0fba
1018:0f96  668b4e0a         MOV ECX,dword ptr [BP + 0xa]
1018:0f9a  660bc9           OR ECX,ECX
1018:0f9d  741b             JZ 0x1018:0fba
1018:0f9f  c57e06           LDS DI,[BP + 0x6]
1018:0fa2  8b4610           MOV AX,word ptr [BP + 0x10]
1018:0fa5  899d9a00         MOV word ptr [DI + 0x9a],BX
1018:0fa9  89859c00         MOV word ptr [DI + 0x9c],AX
1018:0fad  8b460c           MOV AX,word ptr [BP + 0xc]
1018:0fb0  898d9e00         MOV word ptr [DI + 0x9e],CX
1018:0fb4  8985a000         MOV word ptr [DI + 0xa0],AX
1018:0fb8  eb12             JMP 0x1018:0fcc
LAB_1018_0fba:
1018:0fba  c45e06           LES BX,[BP + 0x6]
1018:0fbd  662bc0           SUB EAX,EAX
1018:0fc0  662689879a00     MOV dword ptr ES:[BX + 0x9a],EAX
1018:0fc6  662689879e00     MOV dword ptr ES:[BX + 0x9e],EAX
LAB_1018_0fcc:
1018:0fcc  16               PUSH SS
1018:0fcd  1f               POP DS
1018:0fce  5f               POP DI
1018:0fcf  c9               LEAVE
1018:0fd0  ca0c00           RETF 0xc

; ==== ini_ReadValueC ====
1018:0fd4  55               PUSH BP
1018:0fd5  8bec             MOV BP,SP
1018:0fd7  57               PUSH DI
1018:0fd8  8b5e0e           MOV BX,word ptr [BP + 0xe]
1018:0fdb  8b4610           MOV AX,word ptr [BP + 0x10]
1018:0fde  0bc3             OR AX,BX
1018:0fe0  7424             JZ 0x1018:1006
1018:0fe2  668b4e0a         MOV ECX,dword ptr [BP + 0xa]
1018:0fe6  660bc9           OR ECX,ECX
1018:0fe9  741b             JZ 0x1018:1006
1018:0feb  c57e06           LDS DI,[BP + 0x6]
1018:0fee  8b4610           MOV AX,word ptr [BP + 0x10]
1018:0ff1  899da200         MOV word ptr [DI + 0xa2],BX
1018:0ff5  8985a400         MOV word ptr [DI + 0xa4],AX
1018:0ff9  8b460c           MOV AX,word ptr [BP + 0xc]
1018:0ffc  898da600         MOV word ptr [DI + 0xa6],CX
1018:1000  8985a800         MOV word ptr [DI + 0xa8],AX
1018:1004  eb12             JMP 0x1018:1018
LAB_1018_1006:
1018:1006  c45e06           LES BX,[BP + 0x6]
1018:1009  662bc0           SUB EAX,EAX
1018:100c  66268987a200     MOV dword ptr ES:[BX + 0xa2],EAX
1018:1012  66268987a600     MOV dword ptr ES:[BX + 0xa6],EAX
LAB_1018_1018:
1018:1018  16               PUSH SS
1018:1019  1f               POP DS
1018:101a  5f               POP DI
1018:101b  c9               LEAVE
1018:101c  ca0c00           RETF 0xc

; ==== ini_ReadValueD ====
1018:1020  55               PUSH BP
1018:1021  8bec             MOV BP,SP
1018:1023  57               PUSH DI
1018:1024  8b5e0e           MOV BX,word ptr [BP + 0xe]
1018:1027  8b4610           MOV AX,word ptr [BP + 0x10]
1018:102a  0bc3             OR AX,BX
1018:102c  7424             JZ 0x1018:1052
1018:102e  668b4e0a         MOV ECX,dword ptr [BP + 0xa]
1018:1032  660bc9           OR ECX,ECX
1018:1035  741b             JZ 0x1018:1052
1018:1037  c57e06           LDS DI,[BP + 0x6]
1018:103a  8b4610           MOV AX,word ptr [BP + 0x10]
1018:103d  899daa00         MOV word ptr [DI + 0xaa],BX
1018:1041  8985ac00         MOV word ptr [DI + 0xac],AX
1018:1045  8b460c           MOV AX,word ptr [BP + 0xc]
1018:1048  898dae00         MOV word ptr [DI + 0xae],CX
1018:104c  8985b000         MOV word ptr [DI + 0xb0],AX
1018:1050  eb12             JMP 0x1018:1064
LAB_1018_1052:
1018:1052  c45e06           LES BX,[BP + 0x6]
1018:1055  662bc0           SUB EAX,EAX
1018:1058  66268987aa00     MOV dword ptr ES:[BX + 0xaa],EAX
1018:105e  66268987ae00     MOV dword ptr ES:[BX + 0xae],EAX
LAB_1018_1064:
1018:1064  16               PUSH SS
1018:1065  1f               POP DS
1018:1066  5f               POP DI
1018:1067  c9               LEAVE
1018:1068  ca0c00           RETF 0xc

; ==== ini_ReadValueE ====
1018:106c  55               PUSH BP
1018:106d  8bec             MOV BP,SP
1018:106f  57               PUSH DI
1018:1070  8b5e0e           MOV BX,word ptr [BP + 0xe]
1018:1073  8b4610           MOV AX,word ptr [BP + 0x10]
1018:1076  0bc3             OR AX,BX
1018:1078  7424             JZ 0x1018:109e
1018:107a  668b4e0a         MOV ECX,dword ptr [BP + 0xa]
1018:107e  660bc9           OR ECX,ECX
1018:1081  741b             JZ 0x1018:109e
1018:1083  c57e06           LDS DI,[BP + 0x6]
1018:1086  8b4610           MOV AX,word ptr [BP + 0x10]
1018:1089  899db200         MOV word ptr [DI + 0xb2],BX
1018:108d  8985b400         MOV word ptr [DI + 0xb4],AX
1018:1091  8b460c           MOV AX,word ptr [BP + 0xc]
1018:1094  898db600         MOV word ptr [DI + 0xb6],CX
1018:1098  8985b800         MOV word ptr [DI + 0xb8],AX
1018:109c  eb12             JMP 0x1018:10b0
LAB_1018_109e:
1018:109e  c45e06           LES BX,[BP + 0x6]
1018:10a1  662bc0           SUB EAX,EAX
1018:10a4  66268987b200     MOV dword ptr ES:[BX + 0xb2],EAX
1018:10aa  66268987b600     MOV dword ptr ES:[BX + 0xb6],EAX
LAB_1018_10b0:
1018:10b0  16               PUSH SS
1018:10b1  1f               POP DS
1018:10b2  5f               POP DI
1018:10b3  c9               LEAVE
1018:10b4  ca0c00           RETF 0xc

; ==== vet_RegisterBuiltin ====
1018:10b8  c8040000         ENTER 0x4,0x0
1018:10bc  57               PUSH DI
1018:10bd  56               PUSH SI
1018:10be  f606982501       TEST byte ptr [0x2598],0x1
1018:10c3  751e             JNZ 0x1018:10e3
1018:10c5  800e982501       OR byte ptr [0x2598],0x1
1018:10ca  682810           PUSH 0x1028
1018:10cd  685800           PUSH 0x58
1018:10d0  9aeeaa1010       CALLF 0x1010:aaee
1018:10d5  681810           PUSH 0x1018
1018:10d8  68ac79           PUSH 0x79ac
1018:10db  9a2c3b0010       CALLF 0x1000:3b2c
1018:10e0  83c404           ADD SP,0x4
LAB_1018_10e3:
1018:10e3  8b7606           MOV SI,word ptr [BP + 0x6]
1018:10e6  66ff7612         PUSH dword ptr [BP + 0x12]
1018:10ea  682810           PUSH 0x1028
1018:10ed  685800           PUSH 0x58
1018:10f0  9a94b21010       CALLF 0x1010:b294
1018:10f5  8e4608           MOV ES,word ptr [BP + 0x8]
1018:10f8  662683bcde0200   CMP dword ptr ES:[SI + 0x2de],0x0
1018:10ff  7456             JZ 0x1018:1157
1018:1101  c746fe0000       MOV word ptr [BP + -0x2],0x0
1018:1106  268bbce202       MOV DI,word ptr ES:[SI + 0x2e2]
1018:110b  4f               DEC DI
1018:110c  7849             JS 0x1018:1157
LAB_1018_110e:
1018:110e  8b46fe           MOV AX,word ptr [BP + -0x2]
1018:1111  03c7             ADD AX,DI
1018:1113  d1f8             SAR AX,0x1
1018:1115  8946fc           MOV word ptr [BP + -0x4],AX
1018:1118  682810           PUSH 0x1028
1018:111b  685800           PUSH 0x58
1018:111e  c1e002           SHL AX,0x2
1018:1121  c45e06           LES BX,[BP + 0x6]
1018:1124  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:1129  03d8             ADD BX,AX
1018:112b  26c41f           LES BX,ES:[BX]
1018:112e  6626ff37         PUSH dword ptr ES:[BX]
1018:1132  9a18b11010       CALLF 0x1010:b118
1018:1137  8bf0             MOV SI,AX
1018:1139  0bf0             OR SI,AX
1018:113b  747d             JZ 0x1018:11ba
1018:113d  0bf6             OR SI,SI
1018:113f  7e07             JLE 0x1018:1148
1018:1141  8b7efc           MOV DI,word ptr [BP + -0x4]
1018:1144  4f               DEC DI
1018:1145  eb08             JMP 0x1018:114f
LAB_1018_1148:
1018:1148  8b46fc           MOV AX,word ptr [BP + -0x4]
1018:114b  40               INC AX
1018:114c  8946fe           MOV word ptr [BP + -0x2],AX
LAB_1018_114f:
1018:114f  397efe           CMP word ptr [BP + -0x2],DI
1018:1152  7eba             JLE 0x1018:110e
1018:1154  8b7606           MOV SI,word ptr [BP + 0x6]
LAB_1018_1157:
1018:1157  8e4608           MOV ES,word ptr [BP + 0x8]
1018:115a  268b84e202       MOV AX,word ptr ES:[SI + 0x2e2]
1018:115f  40               INC AX
1018:1160  8946fc           MOV word ptr [BP + -0x4],AX
1018:1163  33db             XOR BX,BX
LAB_1018_1165:
1018:1165  0bdb             OR BX,BX
1018:1167  0f848b00         JZ 0x1018:11f6
1018:116b  8b5e0e           MOV BX,word ptr [BP + 0xe]
1018:116e  8b4610           MOV AX,word ptr [BP + 0x10]
1018:1171  0bc3             OR AX,BX
1018:1173  744d             JZ 0x1018:11c2
1018:1175  668b4e0a         MOV ECX,dword ptr [BP + 0xa]
1018:1179  660bc9           OR ECX,ECX
1018:117c  7444             JZ 0x1018:11c2
1018:117e  8b46fc           MOV AX,word ptr [BP + -0x4]
1018:1181  c1e002           SHL AX,0x2
1018:1184  8e4608           MOV ES,word ptr [BP + 0x8]
1018:1187  26c4bcde02       LES DI,ES:[SI + 0x2de]
1018:118c  03f8             ADD DI,AX
1018:118e  26c43d           LES DI,ES:[DI]
1018:1191  8b4610           MOV AX,word ptr [BP + 0x10]
1018:1194  26895d18         MOV word ptr ES:[DI + 0x18],BX
1018:1198  2689451a         MOV word ptr ES:[DI + 0x1a],AX
1018:119c  8e4608           MOV ES,word ptr [BP + 0x8]
1018:119f  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:11a4  8b7efc           MOV DI,word ptr [BP + -0x4]
1018:11a7  c1e702           SHL DI,0x2
1018:11aa  26c419           LES BX,ES:[BX + DI]
1018:11ad  8b460c           MOV AX,word ptr [BP + 0xc]
1018:11b0  26894f1c         MOV word ptr ES:[BX + 0x1c],CX
1018:11b4  2689471e         MOV word ptr ES:[BX + 0x1e],AX
1018:11b8  eb41             JMP 0x1018:11fb
LAB_1018_11ba:
1018:11ba  bb0100           MOV BX,0x1
1018:11bd  8b7606           MOV SI,word ptr [BP + 0x6]
1018:11c0  eba3             JMP 0x1018:1165
LAB_1018_11c2:
1018:11c2  8e4608           MOV ES,word ptr [BP + 0x8]
1018:11c5  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:11ca  8b7efc           MOV DI,word ptr [BP + -0x4]
1018:11cd  c1e702           SHL DI,0x2
1018:11d0  26c419           LES BX,ES:[BX + DI]
1018:11d3  662bc0           SUB EAX,EAX
1018:11d6  6626894718       MOV dword ptr ES:[BX + 0x18],EAX
1018:11db  8e4608           MOV ES,word ptr [BP + 0x8]
1018:11de  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:11e3  8b7efc           MOV DI,word ptr [BP + -0x4]
1018:11e6  c1e702           SHL DI,0x2
1018:11e9  26c419           LES BX,ES:[BX + DI]
1018:11ec  2689471e         MOV word ptr ES:[BX + 0x1e],AX
1018:11f0  2689471c         MOV word ptr ES:[BX + 0x1c],AX
1018:11f4  eb05             JMP 0x1018:11fb
LAB_1018_11f6:
1018:11f6  c746fcffff       MOV word ptr [BP + -0x4],0xffff
LAB_1018_11fb:
1018:11fb  8b46fc           MOV AX,word ptr [BP + -0x4]
1018:11fe  5e               POP SI
1018:11ff  5f               POP DI
1018:1200  c9               LEAVE
1018:1201  ca1000           RETF 0x10

; ==== vet_VM_ctor ====
1018:1204  c8060000         ENTER 0x6,0x0
1018:1208  57               PUSH DI
1018:1209  56               PUSH SI
1018:120a  8b7606           MOV SI,word ptr [BP + 0x6]
1018:120d  8e4608           MOV ES,word ptr [BP + 0x8]
1018:1210  26c704122d       MOV word ptr ES:[SI],0x2d12
1018:1215  26c744021010     MOV word ptr ES:[SI + 0x2],0x1010
1018:121b  8d4408           LEA AX,[SI + 0x8]
1018:121e  06               PUSH ES
1018:121f  50               PUSH AX
1018:1220  9aca721010       CALLF 0x1010:72ca
1018:1225  8bc6             MOV AX,SI
1018:1227  8b5608           MOV DX,word ptr [BP + 0x8]
1018:122a  051000           ADD AX,0x10
1018:122d  52               PUSH DX
1018:122e  50               PUSH AX
1018:122f  9aca721010       CALLF 0x1010:72ca
1018:1234  8bc6             MOV AX,SI
1018:1236  8b5608           MOV DX,word ptr [BP + 0x8]
1018:1239  051800           ADD AX,0x18
1018:123c  52               PUSH DX
1018:123d  50               PUSH AX
1018:123e  9aeeaa1010       CALLF 0x1010:aaee
1018:1243  8bc6             MOV AX,SI
1018:1245  8b5608           MOV DX,word ptr [BP + 0x8]
1018:1248  052400           ADD AX,0x24
1018:124b  52               PUSH DX
1018:124c  50               PUSH AX
1018:124d  9aeeaa1010       CALLF 0x1010:aaee
1018:1252  8bc6             MOV AX,SI
1018:1254  8b5608           MOV DX,word ptr [BP + 0x8]
1018:1257  053000           ADD AX,0x30
1018:125a  52               PUSH DX
1018:125b  50               PUSH AX
1018:125c  9aeeaa1010       CALLF 0x1010:aaee
1018:1261  8bc6             MOV AX,SI
1018:1263  8b5608           MOV DX,word ptr [BP + 0x8]
1018:1266  053c00           ADD AX,0x3c
1018:1269  52               PUSH DX
1018:126a  50               PUSH AX
1018:126b  9aeeaa1010       CALLF 0x1010:aaee
1018:1270  8bc6             MOV AX,SI
1018:1272  8b5608           MOV DX,word ptr [BP + 0x8]
1018:1275  054800           ADD AX,0x48
1018:1278  52               PUSH DX
1018:1279  50               PUSH AX
1018:127a  9aeeaa1010       CALLF 0x1010:aaee
1018:127f  8bc6             MOV AX,SI
1018:1281  8b5608           MOV DX,word ptr [BP + 0x8]
1018:1284  055400           ADD AX,0x54
1018:1287  52               PUSH DX
1018:1288  50               PUSH AX
1018:1289  9aeeaa1010       CALLF 0x1010:aaee
1018:128e  8bc6             MOV AX,SI
1018:1290  8b5608           MOV DX,word ptr [BP + 0x8]
1018:1293  056000           ADD AX,0x60
1018:1296  52               PUSH DX
1018:1297  50               PUSH AX
1018:1298  9aeeaa1010       CALLF 0x1010:aaee
1018:129d  8bc6             MOV AX,SI
1018:129f  8b5608           MOV DX,word ptr [BP + 0x8]
1018:12a2  056c00           ADD AX,0x6c
1018:12a5  52               PUSH DX
1018:12a6  50               PUSH AX
1018:12a7  9aeeaa1010       CALLF 0x1010:aaee
1018:12ac  8bc6             MOV AX,SI
1018:12ae  8b5608           MOV DX,word ptr [BP + 0x8]
1018:12b1  058200           ADD AX,0x82
1018:12b4  52               PUSH DX
1018:12b5  50               PUSH AX
1018:12b6  9aeeaa1010       CALLF 0x1010:aaee
1018:12bb  8bc6             MOV AX,SI
1018:12bd  8b5608           MOV DX,word ptr [BP + 0x8]
1018:12c0  05de01           ADD AX,0x1de
1018:12c3  52               PUSH DX
1018:12c4  50               PUSH AX
1018:12c5  9aeeaa1010       CALLF 0x1010:aaee
1018:12ca  bf1000           MOV DI,0x10
1018:12cd  8bc6             MOV AX,SI
1018:12cf  8b5608           MOV DX,word ptr [BP + 0x8]
1018:12d2  05f001           ADD AX,0x1f0
1018:12d5  8956fe           MOV word ptr [BP + -0x2],DX
1018:12d8  897efa           MOV word ptr [BP + -0x6],DI
1018:12db  8bf8             MOV DI,AX
1018:12dd  8b76fa           MOV SI,word ptr [BP + -0x6]
LAB_1018_12e0:
1018:12e0  ff76fe           PUSH word ptr [BP + -0x2]
1018:12e3  57               PUSH DI
1018:12e4  9aeeaa1010       CALLF 0x1010:aaee
1018:12e9  83c70c           ADD DI,0xc
1018:12ec  4e               DEC SI
1018:12ed  75f1             JNZ 0x1018:12e0
1018:12ef  8b7606           MOV SI,word ptr [BP + 0x6]
1018:12f2  8bc6             MOV AX,SI
1018:12f4  8b5608           MOV DX,word ptr [BP + 0x8]
1018:12f7  050803           ADD AX,0x308
1018:12fa  52               PUSH DX
1018:12fb  50               PUSH AX
1018:12fc  9af8d11010       CALLF 0x1010:d1f8
1018:1301  8bc6             MOV AX,SI
1018:1303  8b5608           MOV DX,word ptr [BP + 0x8]
1018:1306  051603           ADD AX,0x316
1018:1309  52               PUSH DX
1018:130a  50               PUSH AX
1018:130b  9af8d11010       CALLF 0x1010:d1f8
1018:1310  8e4608           MOV ES,word ptr [BP + 0x8]
1018:1313  26c704a682       MOV word ptr ES:[SI],0x82a6
1018:1318  26c744021810     MOV word ptr ES:[SI + 0x2],0x1018
1018:131e  668b460a         MOV EAX,dword ptr [BP + 0xa]
1018:1322  662689842403     MOV dword ptr ES:[SI + 0x324],EAX
1018:1328  680810           PUSH 0x1008
1018:132b  689a39           PUSH 0x399a
1018:132e  8d4418           LEA AX,[SI + 0x18]
1018:1331  06               PUSH ES
1018:1332  50               PUSH AX
1018:1333  9a94b21010       CALLF 0x1010:b294
1018:1338  680810           PUSH 0x1008
1018:133b  680436           PUSH 0x3604
1018:133e  8bc6             MOV AX,SI
1018:1340  8b5608           MOV DX,word ptr [BP + 0x8]
1018:1343  052400           ADD AX,0x24
1018:1346  52               PUSH DX
1018:1347  50               PUSH AX
1018:1348  9a94b21010       CALLF 0x1010:b294
1018:134d  680810           PUSH 0x1008
1018:1350  680436           PUSH 0x3604
1018:1353  8bc6             MOV AX,SI
1018:1355  8b5608           MOV DX,word ptr [BP + 0x8]
1018:1358  053000           ADD AX,0x30
1018:135b  52               PUSH DX
1018:135c  50               PUSH AX
1018:135d  9a94b21010       CALLF 0x1010:b294
1018:1362  680810           PUSH 0x1008
1018:1365  680436           PUSH 0x3604
1018:1368  8bc6             MOV AX,SI
1018:136a  8b5608           MOV DX,word ptr [BP + 0x8]
1018:136d  053c00           ADD AX,0x3c
1018:1370  52               PUSH DX
1018:1371  50               PUSH AX
1018:1372  9a94b21010       CALLF 0x1010:b294
1018:1377  680810           PUSH 0x1008
1018:137a  680436           PUSH 0x3604
1018:137d  8bc6             MOV AX,SI
1018:137f  8b5608           MOV DX,word ptr [BP + 0x8]
1018:1382  054800           ADD AX,0x48
1018:1385  52               PUSH DX
1018:1386  50               PUSH AX
1018:1387  9a94b21010       CALLF 0x1010:b294
1018:138c  680810           PUSH 0x1008
1018:138f  680436           PUSH 0x3604
1018:1392  8bc6             MOV AX,SI
1018:1394  8b5608           MOV DX,word ptr [BP + 0x8]
1018:1397  055400           ADD AX,0x54
1018:139a  52               PUSH DX
1018:139b  50               PUSH AX
1018:139c  9a94b21010       CALLF 0x1010:b294
1018:13a1  680810           PUSH 0x1008
1018:13a4  680436           PUSH 0x3604
1018:13a7  8bc6             MOV AX,SI
1018:13a9  8b5608           MOV DX,word ptr [BP + 0x8]
1018:13ac  056000           ADD AX,0x60
1018:13af  52               PUSH DX
1018:13b0  50               PUSH AX
1018:13b1  9a94b21010       CALLF 0x1010:b294
1018:13b6  680810           PUSH 0x1008
1018:13b9  680436           PUSH 0x3604
1018:13bc  8bc6             MOV AX,SI
1018:13be  8b5608           MOV DX,word ptr [BP + 0x8]
1018:13c1  056c00           ADD AX,0x6c
1018:13c4  52               PUSH DX
1018:13c5  50               PUSH AX
1018:13c6  9a94b21010       CALLF 0x1010:b294
1018:13cb  33c0             XOR AX,AX
1018:13cd  8e4608           MOV ES,word ptr [BP + 0x8]
1018:13d0  26894478         MOV word ptr ES:[SI + 0x78],AX
1018:13d4  2689447a         MOV word ptr ES:[SI + 0x7a],AX
1018:13d8  6626c7440400000000 MOV dword ptr ES:[SI + 0x4],0x0
1018:13e1  268984ba00       MOV word ptr ES:[SI + 0xba],AX
1018:13e6  268984bc00       MOV word ptr ES:[SI + 0xbc],AX
1018:13eb  268984be00       MOV word ptr ES:[SI + 0xbe],AX
1018:13f0  268984c000       MOV word ptr ES:[SI + 0xc0],AX
1018:13f5  268984c200       MOV word ptr ES:[SI + 0xc2],AX
1018:13fa  268984da02       MOV word ptr ES:[SI + 0x2da],AX
1018:13ff  268984dc02       MOV word ptr ES:[SI + 0x2dc],AX
1018:1404  268984c601       MOV word ptr ES:[SI + 0x1c6],AX
1018:1409  268984c801       MOV word ptr ES:[SI + 0x1c8],AX
1018:140e  268984ca01       MOV word ptr ES:[SI + 0x1ca],AX
1018:1413  268984cc01       MOV word ptr ES:[SI + 0x1cc],AX
1018:1418  268984ce01       MOV word ptr ES:[SI + 0x1ce],AX
1018:141d  268984d001       MOV word ptr ES:[SI + 0x1d0],AX
1018:1422  268984d201       MOV word ptr ES:[SI + 0x1d2],AX
1018:1427  268984d401       MOV word ptr ES:[SI + 0x1d4],AX
1018:142c  268984d601       MOV word ptr ES:[SI + 0x1d6],AX
1018:1431  268984d801       MOV word ptr ES:[SI + 0x1d8],AX
1018:1436  268984da01       MOV word ptr ES:[SI + 0x1da],AX
1018:143b  268984dc01       MOV word ptr ES:[SI + 0x1dc],AX
1018:1440  681810           PUSH 0x1018
1018:1443  68b87c           PUSH 0x7cb8
1018:1446  8d8cde01         LEA CX,[SI + 0x1de]
1018:144a  06               PUSH ES
1018:144b  51               PUSH CX
1018:144c  9a94b21010       CALLF 0x1010:b294
1018:1451  6633c0           XOR EAX,EAX
1018:1454  8e4608           MOV ES,word ptr [BP + 0x8]
1018:1457  268984ea01       MOV word ptr ES:[SI + 0x1ea],AX
1018:145c  268984ec01       MOV word ptr ES:[SI + 0x1ec],AX
1018:1461  268984ee01       MOV word ptr ES:[SI + 0x1ee],AX
1018:1466  26c784d8020100   MOV word ptr ES:[SI + 0x2d8],0x1
1018:146d  268984d002       MOV word ptr ES:[SI + 0x2d0],AX
1018:1472  662bc9           SUB ECX,ECX
1018:1475  6626898c9a00     MOV dword ptr ES:[SI + 0x9a],ECX
1018:147b  6626898c9e00     MOV dword ptr ES:[SI + 0x9e],ECX
1018:1481  6626898ca200     MOV dword ptr ES:[SI + 0xa2],ECX
1018:1487  6626898ca600     MOV dword ptr ES:[SI + 0xa6],ECX
1018:148d  6626898cb200     MOV dword ptr ES:[SI + 0xb2],ECX
1018:1493  6626898cb600     MOV dword ptr ES:[SI + 0xb6],ECX
1018:1499  6626898cde02     MOV dword ptr ES:[SI + 0x2de],ECX
1018:149f  268984e202       MOV word ptr ES:[SI + 0x2e2],AX
1018:14a4  268984e602       MOV word ptr ES:[SI + 0x2e6],AX
1018:14a9  268984e402       MOV word ptr ES:[SI + 0x2e4],AX
1018:14ae  8d9ce802         LEA BX,[SI + 0x2e8]
1018:14b2  66b908000000     MOV ECX,0x8
1018:14b8  8bfb             MOV DI,BX
1018:14ba  f366ab           STOSD.REP ES:DI
1018:14bd  8e4608           MOV ES,word ptr [BP + 0x8]
1018:14c0  b91000           MOV CX,0x10
1018:14c3  8dbcb002         LEA DI,[SI + 0x2b0]
1018:14c7  f3ab             STOSW.REP ES:DI
1018:14c9  8d4408           LEA AX,[SI + 0x8]
1018:14cc  06               PUSH ES
1018:14cd  50               PUSH AX
1018:14ce  9a1c731010       CALLF 0x1010:731c
1018:14d3  8e4608           MOV ES,word ptr [BP + 0x8]
1018:14d6  26894404         MOV word ptr ES:[SI + 0x4],AX
1018:14da  26895406         MOV word ptr ES:[SI + 0x6],DX
1018:14de  52               PUSH DX
1018:14df  26ff7404         PUSH word ptr ES:[SI + 0x4]
1018:14e3  6a01             PUSH 0x1
1018:14e5  06               PUSH ES
1018:14e6  56               PUSH SI
1018:14e7  9ae4db1010       CALLF 0x1010:dbe4
1018:14ec  8e4608           MOV ES,word ptr [BP + 0x8]
1018:14ef  26ffb4e402       PUSH word ptr ES:[SI + 0x2e4]
1018:14f4  06               PUSH ES
1018:14f5  56               PUSH SI
1018:14f6  9a44461810       CALLF 0x1018:4644
1018:14fb  8e4608           MOV ES,word ptr [BP + 0x8]
1018:14fe  26c784d6020100   MOV word ptr ES:[SI + 0x2d6],0x1
1018:1505  06               PUSH ES
1018:1506  56               PUSH SI
1018:1507  9a3c591810       CALLF 0x1018:593c
1018:150c  33c0             XOR AX,AX
1018:150e  8bde             MOV BX,SI
1018:1510  8b5608           MOV DX,word ptr [BP + 0x8]
1018:1513  81c3e802         ADD BX,0x2e8
1018:1517  b90100           MOV CX,0x1
1018:151a  8bfb             MOV DI,BX
1018:151c  8ec2             MOV ES,DX
1018:151e  f3ab             STOSW.REP ES:DI
1018:1520  268984dc01       MOV word ptr ES:[SI + 0x1dc],AX
1018:1525  268984ec01       MOV word ptr ES:[SI + 0x1ec],AX
1018:152a  2689849000       MOV word ptr ES:[SI + 0x90],AX
1018:152f  2689848e00       MOV word ptr ES:[SI + 0x8e],AX
1018:1534  268984d402       MOV word ptr ES:[SI + 0x2d4],AX
1018:1539  268984d202       MOV word ptr ES:[SI + 0x2d2],AX
1018:153e  b80100           MOV AX,0x1
1018:1541  268984d602       MOV word ptr ES:[SI + 0x2d6],AX
1018:1546  268984d802       MOV word ptr ES:[SI + 0x2d8],AX
1018:154b  9a1c02f012       CALLF 0x12f0:021c
1018:1550  50               PUSH AX
1018:1551  9ad80a0010       CALLF 0x1000:0ad8
1018:1556  83c402           ADD SP,0x2
1018:1559  8bc6             MOV AX,SI
1018:155b  8b5608           MOV DX,word ptr [BP + 0x8]
1018:155e  5e               POP SI
1018:155f  5f               POP DI
1018:1560  c9               LEAVE
1018:1561  ca0800           RETF 0x8

; ==== vet_Reset ====
1018:1564  c8140000         ENTER 0x14,0x0
1018:1568  57               PUSH DI
1018:1569  56               PUSH SI
1018:156a  8b7606           MOV SI,word ptr [BP + 0x6]
1018:156d  8e4608           MOV ES,word ptr [BP + 0x8]
1018:1570  26c704a682       MOV word ptr ES:[SI],0x82a6
1018:1575  26c744021810     MOV word ptr ES:[SI + 0x2],0x1018
1018:157b  06               PUSH ES
1018:157c  56               PUSH SI
1018:157d  9a92221810       CALLF 0x1018:2292
1018:1582  8bc6             MOV AX,SI
1018:1584  8b5608           MOV DX,word ptr [BP + 0x8]
1018:1587  051000           ADD AX,0x10
1018:158a  52               PUSH DX
1018:158b  50               PUSH AX
1018:158c  9a1c731010       CALLF 0x1010:731c
1018:1591  8bf8             MOV DI,AX
1018:1593  8956fe           MOV word ptr [BP + -0x2],DX
1018:1596  0bd0             OR DX,AX
1018:1598  7454             JZ 0x1018:15ee
LAB_1018_159a:
1018:159a  8b46fe           MOV AX,word ptr [BP + -0x2]
1018:159d  897ef8           MOV word ptr [BP + -0x8],DI
1018:15a0  8946fa           MOV word ptr [BP + -0x6],AX
1018:15a3  8d4ef8           LEA CX,[BP + -0x8]
1018:15a6  16               PUSH SS
1018:15a7  51               PUSH CX
1018:15a8  8bd6             MOV DX,SI
1018:15aa  8b5e08           MOV BX,word ptr [BP + 0x8]
1018:15ad  83c210           ADD DX,0x10
1018:15b0  53               PUSH BX
1018:15b1  52               PUSH DX
1018:15b2  8956f4           MOV word ptr [BP + -0xc],DX
1018:15b5  895ef6           MOV word ptr [BP + -0xa],BX
1018:15b8  9a7a731010       CALLF 0x1010:737a
1018:15bd  ff76fe           PUSH word ptr [BP + -0x2]
1018:15c0  57               PUSH DI
1018:15c1  66ff76f4         PUSH dword ptr [BP + -0xc]
1018:15c5  9a58771010       CALLF 0x1010:7758
1018:15ca  ff76fe           PUSH word ptr [BP + -0x2]
1018:15cd  57               PUSH DI
1018:15ce  66ff76f4         PUSH dword ptr [BP + -0xc]
1018:15d2  9a92771010       CALLF 0x1010:7792
1018:15d7  8e4608           MOV ES,word ptr [BP + 0x8]
1018:15da  26ff8cd201       DEC word ptr ES:[SI + 0x1d2]
1018:15df  8b46f8           MOV AX,word ptr [BP + -0x8]
1018:15e2  8b56fa           MOV DX,word ptr [BP + -0x6]
1018:15e5  8bf8             MOV DI,AX
1018:15e7  8956fe           MOV word ptr [BP + -0x2],DX
1018:15ea  0bd0             OR DX,AX
1018:15ec  75ac             JNZ 0x1018:159a
LAB_1018_15ee:
1018:15ee  33c0             XOR AX,AX
1018:15f0  8e4608           MOV ES,word ptr [BP + 0x8]
1018:15f3  268984ee01       MOV word ptr ES:[SI + 0x1ee],AX
1018:15f8  268984ec01       MOV word ptr ES:[SI + 0x1ec],AX
1018:15fd  8d4408           LEA AX,[SI + 0x8]
1018:1600  06               PUSH ES
1018:1601  50               PUSH AX
1018:1602  9a1c731010       CALLF 0x1010:731c
1018:1607  0bd0             OR DX,AX
1018:1609  7422             JZ 0x1018:162d
LAB_1018_160b:
1018:160b  8bc6             MOV AX,SI
1018:160d  8b5608           MOV DX,word ptr [BP + 0x8]
1018:1610  050800           ADD AX,0x8
1018:1613  52               PUSH DX
1018:1614  50               PUSH AX
1018:1615  8946f0           MOV word ptr [BP + -0x10],AX
1018:1618  8956f2           MOV word ptr [BP + -0xe],DX
1018:161b  9a78771010       CALLF 0x1010:7778
1018:1620  66ff76f0         PUSH dword ptr [BP + -0x10]
1018:1624  9a1c731010       CALLF 0x1010:731c
1018:1629  0bd0             OR DX,AX
1018:162b  75de             JNZ 0x1018:160b
LAB_1018_162d:
1018:162d  8bc6             MOV AX,SI
1018:162f  8b5608           MOV DX,word ptr [BP + 0x8]
1018:1632  051000           ADD AX,0x10
1018:1635  52               PUSH DX
1018:1636  50               PUSH AX
1018:1637  9a1c731010       CALLF 0x1010:731c
1018:163c  0bd0             OR DX,AX
1018:163e  7422             JZ 0x1018:1662
LAB_1018_1640:
1018:1640  8bc6             MOV AX,SI
1018:1642  8b5608           MOV DX,word ptr [BP + 0x8]
1018:1645  051000           ADD AX,0x10
1018:1648  52               PUSH DX
1018:1649  50               PUSH AX
1018:164a  8946ec           MOV word ptr [BP + -0x14],AX
1018:164d  8956ee           MOV word ptr [BP + -0x12],DX
1018:1650  9a78771010       CALLF 0x1010:7778
1018:1655  66ff76ec         PUSH dword ptr [BP + -0x14]
1018:1659  9a1c731010       CALLF 0x1010:731c
1018:165e  0bd0             OR DX,AX
1018:1660  75de             JNZ 0x1018:1640
LAB_1018_1662:
1018:1662  8bc6             MOV AX,SI
1018:1664  8b5608           MOV DX,word ptr [BP + 0x8]
1018:1667  051603           ADD AX,0x316
1018:166a  52               PUSH DX
1018:166b  50               PUSH AX
1018:166c  9a26d21010       CALLF 0x1010:d226
1018:1671  8bc6             MOV AX,SI
1018:1673  8b5608           MOV DX,word ptr [BP + 0x8]
1018:1676  050803           ADD AX,0x308
1018:1679  52               PUSH DX
1018:167a  50               PUSH AX
1018:167b  9a26d21010       CALLF 0x1010:d226
1018:1680  8bc6             MOV AX,SI
1018:1682  8b5608           MOV DX,word ptr [BP + 0x8]
1018:1685  05f001           ADD AX,0x1f0
1018:1688  52               PUSH DX
1018:1689  50               PUSH AX
1018:168a  666810000c00     PUSH 0xc0010
1018:1690  681010           PUSH 0x1010
1018:1693  6884b6           PUSH -0x497c
1018:1696  9a8a130010       CALLF 0x1000:138a
1018:169b  8bc6             MOV AX,SI
1018:169d  8b5608           MOV DX,word ptr [BP + 0x8]
1018:16a0  05de01           ADD AX,0x1de
1018:16a3  52               PUSH DX
1018:16a4  50               PUSH AX
1018:16a5  9a84b61010       CALLF 0x1010:b684
1018:16aa  8bc6             MOV AX,SI
1018:16ac  8b5608           MOV DX,word ptr [BP + 0x8]
1018:16af  058200           ADD AX,0x82
1018:16b2  52               PUSH DX
1018:16b3  50               PUSH AX
1018:16b4  9a84b61010       CALLF 0x1010:b684
1018:16b9  8bc6             MOV AX,SI
1018:16bb  8b5608           MOV DX,word ptr [BP + 0x8]
1018:16be  056c00           ADD AX,0x6c
1018:16c1  52               PUSH DX
1018:16c2  50               PUSH AX
1018:16c3  9a84b61010       CALLF 0x1010:b684
1018:16c8  8bc6             MOV AX,SI
1018:16ca  8b5608           MOV DX,word ptr [BP + 0x8]
1018:16cd  056000           ADD AX,0x60
1018:16d0  52               PUSH DX
1018:16d1  50               PUSH AX
1018:16d2  9a84b61010       CALLF 0x1010:b684
1018:16d7  8bc6             MOV AX,SI
1018:16d9  8b5608           MOV DX,word ptr [BP + 0x8]
1018:16dc  055400           ADD AX,0x54
1018:16df  52               PUSH DX
1018:16e0  50               PUSH AX
1018:16e1  9a84b61010       CALLF 0x1010:b684
1018:16e6  8bc6             MOV AX,SI
1018:16e8  8b5608           MOV DX,word ptr [BP + 0x8]
1018:16eb  054800           ADD AX,0x48
1018:16ee  52               PUSH DX
1018:16ef  50               PUSH AX
1018:16f0  9a84b61010       CALLF 0x1010:b684
1018:16f5  8bc6             MOV AX,SI
1018:16f7  8b5608           MOV DX,word ptr [BP + 0x8]
1018:16fa  053c00           ADD AX,0x3c
1018:16fd  52               PUSH DX
1018:16fe  50               PUSH AX
1018:16ff  9a84b61010       CALLF 0x1010:b684
1018:1704  8bc6             MOV AX,SI
1018:1706  8b5608           MOV DX,word ptr [BP + 0x8]
1018:1709  053000           ADD AX,0x30
1018:170c  52               PUSH DX
1018:170d  50               PUSH AX
1018:170e  9a84b61010       CALLF 0x1010:b684
1018:1713  8bc6             MOV AX,SI
1018:1715  8b5608           MOV DX,word ptr [BP + 0x8]
1018:1718  052400           ADD AX,0x24
1018:171b  52               PUSH DX
1018:171c  50               PUSH AX
1018:171d  9a84b61010       CALLF 0x1010:b684
1018:1722  8bc6             MOV AX,SI
1018:1724  8b5608           MOV DX,word ptr [BP + 0x8]
1018:1727  051800           ADD AX,0x18
1018:172a  52               PUSH DX
1018:172b  50               PUSH AX
1018:172c  9a84b61010       CALLF 0x1010:b684
1018:1731  8bc6             MOV AX,SI
1018:1733  8b5608           MOV DX,word ptr [BP + 0x8]
1018:1736  051000           ADD AX,0x10
1018:1739  52               PUSH DX
1018:173a  50               PUSH AX
1018:173b  9ae4721010       CALLF 0x1010:72e4
1018:1740  8bc6             MOV AX,SI
1018:1742  8b5608           MOV DX,word ptr [BP + 0x8]
1018:1745  050800           ADD AX,0x8
1018:1748  52               PUSH DX
1018:1749  50               PUSH AX
1018:174a  9ae4721010       CALLF 0x1010:72e4
1018:174f  8e4608           MOV ES,word ptr [BP + 0x8]
1018:1752  26c704122d       MOV word ptr ES:[SI],0x2d12
1018:1757  26c744021010     MOV word ptr ES:[SI + 0x2],0x1010
1018:175d  5e               POP SI
1018:175e  5f               POP DI
1018:175f  c9               LEAVE
1018:1760  ca0400           RETF 0x4

; ==== vet_Start ====
1018:1764  c8080000         ENTER 0x8,0x0
1018:1768  57               PUSH DI
1018:1769  56               PUSH SI
1018:176a  f606992501       TEST byte ptr [0x2599],0x1
1018:176f  751e             JNZ 0x1018:178f
1018:1771  800e992501       OR byte ptr [0x2599],0x1
1018:1776  682810           PUSH 0x1028
1018:1779  686400           PUSH 0x64
1018:177c  9aeeaa1010       CALLF 0x1010:aaee
1018:1781  681810           PUSH 0x1018
1018:1784  68a079           PUSH 0x79a0
1018:1787  9a2c3b0010       CALLF 0x1000:3b2c
1018:178c  83c404           ADD SP,0x4
LAB_1018_178f:
1018:178f  f606992502       TEST byte ptr [0x2599],0x2
1018:1794  751e             JNZ 0x1018:17b4
1018:1796  800e992502       OR byte ptr [0x2599],0x2
1018:179b  682810           PUSH 0x1028
1018:179e  687000           PUSH 0x70
1018:17a1  9aeeaa1010       CALLF 0x1010:aaee
1018:17a6  681810           PUSH 0x1018
1018:17a9  689479           PUSH 0x7994
1018:17ac  9a2c3b0010       CALLF 0x1000:3b2c
1018:17b1  83c404           ADD SP,0x4
LAB_1018_17b4:
1018:17b4  f606992504       TEST byte ptr [0x2599],0x4
1018:17b9  751e             JNZ 0x1018:17d9
1018:17bb  800e992504       OR byte ptr [0x2599],0x4
1018:17c0  682810           PUSH 0x1028
1018:17c3  687c00           PUSH 0x7c
1018:17c6  9aeeaa1010       CALLF 0x1010:aaee
1018:17cb  681810           PUSH 0x1018
1018:17ce  688879           PUSH 0x7988
1018:17d1  9a2c3b0010       CALLF 0x1000:3b2c
1018:17d6  83c404           ADD SP,0x4
LAB_1018_17d9:
1018:17d9  8b7606           MOV SI,word ptr [BP + 0x6]
1018:17dc  8bc6             MOV AX,SI
1018:17de  8b5608           MOV DX,word ptr [BP + 0x8]
1018:17e1  050800           ADD AX,0x8
1018:17e4  52               PUSH DX
1018:17e5  50               PUSH AX
1018:17e6  9a1c731010       CALLF 0x1010:731c
1018:17eb  8e4608           MOV ES,word ptr [BP + 0x8]
1018:17ee  26894404         MOV word ptr ES:[SI + 0x4],AX
1018:17f2  26895406         MOV word ptr ES:[SI + 0x6],DX
1018:17f6  52               PUSH DX
1018:17f7  26ff7404         PUSH word ptr ES:[SI + 0x4]
1018:17fb  6a01             PUSH 0x1
1018:17fd  06               PUSH ES
1018:17fe  56               PUSH SI
1018:17ff  9ae4db1010       CALLF 0x1010:dbe4
1018:1804  8e4608           MOV ES,word ptr [BP + 0x8]
1018:1807  26ffb4e402       PUSH word ptr ES:[SI + 0x2e4]
1018:180c  06               PUSH ES
1018:180d  56               PUSH SI
1018:180e  9a44461810       CALLF 0x1018:4644
1018:1813  8e4608           MOV ES,word ptr [BP + 0x8]
1018:1816  26c784d6020100   MOV word ptr ES:[SI + 0x2d6],0x1
1018:181d  06               PUSH ES
1018:181e  56               PUSH SI
1018:181f  9a3c591810       CALLF 0x1018:593c
1018:1824  33c0             XOR AX,AX
1018:1826  8e4608           MOV ES,word ptr [BP + 0x8]
1018:1829  b90100           MOV CX,0x1
1018:182c  8dbce802         LEA DI,[SI + 0x2e8]
1018:1830  f3ab             STOSW.REP ES:DI
1018:1832  268984dc01       MOV word ptr ES:[SI + 0x1dc],AX
1018:1837  268984ec01       MOV word ptr ES:[SI + 0x1ec],AX
1018:183c  2689849000       MOV word ptr ES:[SI + 0x90],AX
1018:1841  2689848e00       MOV word ptr ES:[SI + 0x8e],AX
1018:1846  268984d402       MOV word ptr ES:[SI + 0x2d4],AX
1018:184b  268984d202       MOV word ptr ES:[SI + 0x2d2],AX
1018:1850  b80100           MOV AX,0x1
1018:1853  268984d602       MOV word ptr ES:[SI + 0x2d6],AX
1018:1858  268984d802       MOV word ptr ES:[SI + 0x2d8],AX
1018:185d  9a1c02f012       CALLF 0x12f0:021c
1018:1862  50               PUSH AX
1018:1863  9ad80a0010       CALLF 0x1000:0ad8
1018:1868  83c402           ADD SP,0x2
1018:186b  8bc6             MOV AX,SI
1018:186d  8b5608           MOV DX,word ptr [BP + 0x8]
1018:1870  050800           ADD AX,0x8
1018:1873  52               PUSH DX
1018:1874  50               PUSH AX
1018:1875  9a1c731010       CALLF 0x1010:731c
1018:187a  8e4608           MOV ES,word ptr [BP + 0x8]
1018:187d  26894404         MOV word ptr ES:[SI + 0x4],AX
1018:1881  26895406         MOV word ptr ES:[SI + 0x6],DX
1018:1885  8bc2             MOV AX,DX
1018:1887  260b4404         OR AX,word ptr ES:[SI + 0x4]
1018:188b  7509             JNZ 0x1018:1896
1018:188d  33c0             XOR AX,AX
1018:188f  5e               POP SI
1018:1890  5f               POP DI
1018:1891  c9               LEAVE
1018:1892  ca0400           RETF 0x4
LAB_1018_1896:
1018:1896  8e4608           MOV ES,word ptr [BP + 0x8]
1018:1899  6626ff7404       PUSH dword ptr ES:[SI + 0x4]
1018:189e  6a00             PUSH 0x0
1018:18a0  06               PUSH ES
1018:18a1  56               PUSH SI
1018:18a2  9ae4db1010       CALLF 0x1010:dbe4
1018:18a7  8bc6             MOV AX,SI
1018:18a9  8b5608           MOV DX,word ptr [BP + 0x8]
1018:18ac  051800           ADD AX,0x18
1018:18af  52               PUSH DX
1018:18b0  50               PUSH AX
1018:18b1  6a01             PUSH 0x1
1018:18b3  52               PUSH DX
1018:18b4  56               PUSH SI
1018:18b5  9abedd1010       CALLF 0x1010:ddbe
1018:18ba  c746fc0000       MOV word ptr [BP + -0x4],0x0
1018:18bf  8bc6             MOV AX,SI
1018:18c1  8b5608           MOV DX,word ptr [BP + 0x8]
1018:18c4  053000           ADD AX,0x30
1018:18c7  52               PUSH DX
1018:18c8  50               PUSH AX
1018:18c9  9a6aaf1010       CALLF 0x1010:af6a
1018:18ce  8bf8             MOV DI,AX
1018:18d0  8946fe           MOV word ptr [BP + -0x2],AX
LAB_1018_18d3:
1018:18d3  8bc6             MOV AX,SI
1018:18d5  8b5608           MOV DX,word ptr [BP + 0x8]
1018:18d8  053000           ADD AX,0x30
1018:18db  52               PUSH DX
1018:18dc  50               PUSH AX
1018:18dd  8d46fc           LEA AX,[BP + -0x4]
1018:18e0  16               PUSH SS
1018:18e1  50               PUSH AX
1018:18e2  682810           PUSH 0x1028
1018:18e5  687000           PUSH 0x70
1018:18e8  682810           PUSH 0x1028
1018:18eb  686400           PUSH 0x64
1018:18ee  682810           PUSH 0x1028
1018:18f1  687c00           PUSH 0x7c
1018:18f4  52               PUSH DX
1018:18f5  56               PUSH SI
1018:18f6  9ac2e51010       CALLF 0x1010:e5c2
1018:18fb  682810           PUSH 0x1028
1018:18fe  687000           PUSH 0x70
1018:1901  ff7608           PUSH word ptr [BP + 0x8]
1018:1904  56               PUSH SI
1018:1905  9ae4191810       CALLF 0x1018:19e4
1018:190a  682810           PUSH 0x1028
1018:190d  686400           PUSH 0x64
1018:1910  ff7608           PUSH word ptr [BP + 0x8]
1018:1913  56               PUSH SI
1018:1914  9ae4191810       CALLF 0x1018:19e4
1018:1919  397efc           CMP word ptr [BP + -0x4],DI
1018:191c  7cb5             JL 0x1018:18d3
1018:191e  c746fc0000       MOV word ptr [BP + -0x4],0x0
1018:1923  8bc6             MOV AX,SI
1018:1925  8b5608           MOV DX,word ptr [BP + 0x8]
1018:1928  053c00           ADD AX,0x3c
1018:192b  52               PUSH DX
1018:192c  50               PUSH AX
1018:192d  9a6aaf1010       CALLF 0x1010:af6a
1018:1932  8bf8             MOV DI,AX
1018:1934  8946fe           MOV word ptr [BP + -0x2],AX
LAB_1018_1937:
1018:1937  8bc6             MOV AX,SI
1018:1939  8b5608           MOV DX,word ptr [BP + 0x8]
1018:193c  053c00           ADD AX,0x3c
1018:193f  52               PUSH DX
1018:1940  50               PUSH AX
1018:1941  8d46fc           LEA AX,[BP + -0x4]
1018:1944  16               PUSH SS
1018:1945  50               PUSH AX
1018:1946  682810           PUSH 0x1028
1018:1949  687000           PUSH 0x70
1018:194c  682810           PUSH 0x1028
1018:194f  686400           PUSH 0x64
1018:1952  682810           PUSH 0x1028
1018:1955  687c00           PUSH 0x7c
1018:1958  52               PUSH DX
1018:1959  56               PUSH SI
1018:195a  9ac2e51010       CALLF 0x1010:e5c2
1018:195f  682810           PUSH 0x1028
1018:1962  687000           PUSH 0x70
1018:1965  ff7608           PUSH word ptr [BP + 0x8]
1018:1968  56               PUSH SI
1018:1969  9ae4191810       CALLF 0x1018:19e4
1018:196e  682810           PUSH 0x1028
1018:1971  686400           PUSH 0x64
1018:1974  ff7608           PUSH word ptr [BP + 0x8]
1018:1977  56               PUSH SI
1018:1978  9ae4191810       CALLF 0x1018:19e4
1018:197d  397efc           CMP word ptr [BP + -0x4],DI
1018:1980  7cb5             JL 0x1018:1937
1018:1982  8bc6             MOV AX,SI
1018:1984  8b5608           MOV DX,word ptr [BP + 0x8]
1018:1987  050400           ADD AX,0x4
1018:198a  52               PUSH DX
1018:198b  50               PUSH AX
1018:198c  8d4c08           LEA CX,[SI + 0x8]
1018:198f  52               PUSH DX
1018:1990  51               PUSH CX
1018:1991  8946f8           MOV word ptr [BP + -0x8],AX
1018:1994  8956fa           MOV word ptr [BP + -0x6],DX
1018:1997  9a7a731010       CALLF 0x1010:737a
1018:199c  c45ef8           LES BX,[BP + -0x8]
1018:199f  6626833f00       CMP dword ptr ES:[BX],0x0
1018:19a4  0f85eefe         JNZ 0x1018:1896
1018:19a8  8bc6             MOV AX,SI
1018:19aa  8b5608           MOV DX,word ptr [BP + 0x8]
1018:19ad  050800           ADD AX,0x8
1018:19b0  52               PUSH DX
1018:19b1  50               PUSH AX
1018:19b2  9a1c731010       CALLF 0x1010:731c
1018:19b7  8e4608           MOV ES,word ptr [BP + 0x8]
1018:19ba  26894404         MOV word ptr ES:[SI + 0x4],AX
1018:19be  26895406         MOV word ptr ES:[SI + 0x6],DX
1018:19c2  8bc2             MOV AX,DX
1018:19c4  260b4404         OR AX,word ptr ES:[SI + 0x4]
1018:19c8  7411             JZ 0x1018:19db
1018:19ca  8e4608           MOV ES,word ptr [BP + 0x8]
1018:19cd  6626ff7404       PUSH dword ptr ES:[SI + 0x4]
1018:19d2  6a00             PUSH 0x0
1018:19d4  06               PUSH ES
1018:19d5  56               PUSH SI
1018:19d6  9ae4db1010       CALLF 0x1010:dbe4
LAB_1018_19db:
1018:19db  b80100           MOV AX,0x1
1018:19de  5e               POP SI
1018:19df  5f               POP DI
1018:19e0  c9               LEAVE
1018:19e1  ca0400           RETF 0x4

; ==== vet_InitRuntimeNames ====
1018:19e4  c8280000         ENTER 0x28,0x0
1018:19e8  57               PUSH DI
1018:19e9  56               PUSH SI
1018:19ea  f6069a2501       TEST byte ptr [0x259a],0x1
1018:19ef  751e             JNZ 0x1018:1a0f
1018:19f1  800e9a2501       OR byte ptr [0x259a],0x1
1018:19f6  682810           PUSH 0x1028
1018:19f9  688800           PUSH 0x88
1018:19fc  9aeeaa1010       CALLF 0x1010:aaee
1018:1a01  681810           PUSH 0x1018
1018:1a04  687c79           PUSH 0x797c
1018:1a07  9a2c3b0010       CALLF 0x1000:3b2c
1018:1a0c  83c404           ADD SP,0x4
LAB_1018_1a0f:
1018:1a0f  33f6             XOR SI,SI
LAB_1018_1a11:
1018:1a11  c746fa0100       MOV word ptr [BP + -0x6],0x1
1018:1a16  8b7e0a           MOV DI,word ptr [BP + 0xa]
1018:1a19  eb0f             JMP 0x1018:1a2a
LAB_1018_1a1c:
1018:1a1c  8a46ff           MOV AL,byte ptr [BP + -0x1]
1018:1a1f  98               CBW
1018:1a20  8bd8             MOV BX,AX
1018:1a22  f687870a07       TEST byte ptr [BX + 0xa87],0x7
1018:1a27  7512             JNZ 0x1018:1a3b
1018:1a29  46               INC SI
LAB_1018_1a2a:
1018:1a2a  56               PUSH SI
1018:1a2b  ff760c           PUSH word ptr [BP + 0xc]
1018:1a2e  57               PUSH DI
1018:1a2f  9a20af1010       CALLF 0x1010:af20
1018:1a34  8846ff           MOV byte ptr [BP + -0x1],AL
1018:1a37  0ac0             OR AL,AL
1018:1a39  75e1             JNZ 0x1018:1a1c
LAB_1018_1a3b:
1018:1a3b  8976fc           MOV word ptr [BP + -0x4],SI
1018:1a3e  33ff             XOR DI,DI
1018:1a40  807eff00         CMP byte ptr [BP + -0x1],0x0
1018:1a44  7447             JZ 0x1018:1a8d
LAB_1018_1a46:
1018:1a46  8a46ff           MOV AL,byte ptr [BP + -0x1]
1018:1a49  98               CBW
1018:1a4a  8bd8             MOV BX,AX
1018:1a4c  8a87870a         MOV AL,byte ptr [BX + 0xa87]
1018:1a50  8846d8           MOV byte ptr [BP + -0x28],AL
1018:1a53  a807             TEST AL,0x7
1018:1a55  750a             JNZ 0x1018:1a61
1018:1a57  80fb2e           CMP BL,0x2e
1018:1a5a  7405             JZ 0x1018:1a61
1018:1a5c  80fb5f           CMP BL,0x5f
1018:1a5f  7529             JNZ 0x1018:1a8a
LAB_1018_1a61:
1018:1a61  f646d804         TEST byte ptr [BP + -0x28],0x4
1018:1a65  7505             JNZ 0x1018:1a6c
1018:1a67  c746fa0000       MOV word ptr [BP + -0x6],0x0
LAB_1018_1a6c:
1018:1a6c  83ff1f           CMP DI,0x1f
1018:1a6f  7d07             JGE 0x1018:1a78
1018:1a71  8a46ff           MOV AL,byte ptr [BP + -0x1]
1018:1a74  8843da           MOV byte ptr [BP + DI + -0x26],AL
1018:1a77  47               INC DI
LAB_1018_1a78:
1018:1a78  46               INC SI
1018:1a79  56               PUSH SI
1018:1a7a  66ff760a         PUSH dword ptr [BP + 0xa]
1018:1a7e  9a20af1010       CALLF 0x1010:af20
1018:1a83  8846ff           MOV byte ptr [BP + -0x1],AL
1018:1a86  0ac0             OR AL,AL
1018:1a88  75bc             JNZ 0x1018:1a46
LAB_1018_1a8a:
1018:1a8a  8976fc           MOV word ptr [BP + -0x4],SI
LAB_1018_1a8d:
1018:1a8d  0bff             OR DI,DI
1018:1a8f  742b             JZ 0x1018:1abc
1018:1a91  837efa00         CMP word ptr [BP + -0x6],0x0
1018:1a95  7525             JNZ 0x1018:1abc
1018:1a97  c643da00         MOV byte ptr [BP + DI + -0x26],0x0
1018:1a9b  8d46da           LEA AX,[BP + -0x26]
1018:1a9e  16               PUSH SS
1018:1a9f  50               PUSH AX
1018:1aa0  682810           PUSH 0x1028
1018:1aa3  688800           PUSH 0x88
1018:1aa6  9a94b21010       CALLF 0x1010:b294
1018:1aab  682810           PUSH 0x1028
1018:1aae  688800           PUSH 0x88
1018:1ab1  6a01             PUSH 0x1
1018:1ab3  66ff7606         PUSH dword ptr [BP + 0x6]
1018:1ab7  9abedd1010       CALLF 0x1010:ddbe
LAB_1018_1abc:
1018:1abc  807eff00         CMP byte ptr [BP + -0x1],0x0
1018:1ac0  7406             JZ 0x1018:1ac8
1018:1ac2  8b76fc           MOV SI,word ptr [BP + -0x4]
1018:1ac5  e949ff           JMP 0x1018:1a11
LAB_1018_1ac8:
1018:1ac8  b80100           MOV AX,0x1
1018:1acb  5e               POP SI
1018:1acc  5f               POP DI
1018:1acd  c9               LEAVE
1018:1ace  ca0800           RETF 0x8

; ==== vep_Compile ====
1018:1ad2  c8260100         ENTER 0x126,0x0
1018:1ad6  57               PUSH DI
1018:1ad7  56               PUSH SI
1018:1ad8  8b7606           MOV SI,word ptr [BP + 0x6]
1018:1adb  8e4608           MOV ES,word ptr [BP + 0x8]
1018:1ade  662683bcde0200   CMP dword ptr ES:[SI + 0x2de],0x0
1018:1ae5  7414             JZ 0x1018:1afb
1018:1ae7  06               PUSH ES
1018:1ae8  56               PUSH SI
1018:1ae9  9a92221810       CALLF 0x1018:2292
1018:1aee  8e4608           MOV ES,word ptr [BP + 0x8]
1018:1af1  6626c784de0200000000 MOV dword ptr ES:[SI + 0x2de],0x0
LAB_1018_1afb:
1018:1afb  8e4608           MOV ES,word ptr [BP + 0x8]
1018:1afe  268b84d201       MOV AX,word ptr ES:[SI + 0x1d2]
1018:1b03  268984e202       MOV word ptr ES:[SI + 0x2e2],AX
1018:1b08  c1e002           SHL AX,0x2
1018:1b0b  50               PUSH AX
1018:1b0c  9a76830010       CALLF 0x1000:8376
1018:1b11  83c402           ADD SP,0x2
1018:1b14  8e4608           MOV ES,word ptr [BP + 0x8]
1018:1b17  268984de02       MOV word ptr ES:[SI + 0x2de],AX
1018:1b1c  268994e002       MOV word ptr ES:[SI + 0x2e0],DX
1018:1b21  33c0             XOR AX,AX
1018:1b23  268b9cde02       MOV BX,word ptr ES:[SI + 0x2de]
1018:1b28  268b8ce202       MOV CX,word ptr ES:[SI + 0x2e2]
1018:1b2d  c1e102           SHL CX,0x2
1018:1b30  8bfb             MOV DI,BX
1018:1b32  8ec2             MOV ES,DX
1018:1b34  d1e9             SHR CX,0x1
1018:1b36  f3ab             STOSW.REP ES:DI
1018:1b38  7301             JNC 0x1018:1b3b
1018:1b3a  aa               STOSB ES:DI
LAB_1018_1b3b:
1018:1b3b  8bce             MOV CX,SI
1018:1b3d  8b5608           MOV DX,word ptr [BP + 0x8]
1018:1b40  83c110           ADD CX,0x10
1018:1b43  52               PUSH DX
1018:1b44  51               PUSH CX
1018:1b45  898ee6fe         MOV word ptr [BP + 0xfee6],CX
1018:1b49  8996e8fe         MOV word ptr [BP + 0xfee8],DX
1018:1b4d  9a1c731010       CALLF 0x1010:731c
1018:1b52  8946ea           MOV word ptr [BP + -0x16],AX
1018:1b55  8956ec           MOV word ptr [BP + -0x14],DX
1018:1b58  52               PUSH DX
1018:1b59  50               PUSH AX
1018:1b5a  66ffb6e6fe       PUSH dword ptr [BP + 0xfee6]
1018:1b5f  9a58771010       CALLF 0x1010:7758
1018:1b64  8946fc           MOV word ptr [BP + -0x4],AX
1018:1b67  8956fe           MOV word ptr [BP + -0x2],DX
1018:1b6a  c746f20000       MOV word ptr [BP + -0xe],0x0
1018:1b6f  66837eea00       CMP dword ptr [BP + -0x16],0x0
1018:1b74  0f84f701         JZ 0x1018:1d6f
LAB_1018_1b78:
1018:1b78  8b46f2           MOV AX,word ptr [BP + -0xe]
1018:1b7b  c45e06           LES BX,[BP + 0x6]
1018:1b7e  263987e202       CMP word ptr ES:[BX + 0x2e2],AX
1018:1b83  0f8ee501         JLE 0x1018:1d6c
1018:1b87  6a24             PUSH 0x24
1018:1b89  9a76830010       CALLF 0x1000:8376
1018:1b8e  83c402           ADD SP,0x2
1018:1b91  c45e06           LES BX,[BP + 0x6]
1018:1b94  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:1b99  8b76f2           MOV SI,word ptr [BP + -0xe]
1018:1b9c  c1e602           SHL SI,0x2
1018:1b9f  268900           MOV word ptr ES:[BX + SI],AX
1018:1ba2  26895002         MOV word ptr ES:[BX + SI + 0x2],DX
1018:1ba6  6633c0           XOR EAX,EAX
1018:1ba9  c45e06           LES BX,[BP + 0x6]
1018:1bac  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:1bb1  8b76f2           MOV SI,word ptr [BP + -0xe]
1018:1bb4  c1e602           SHL SI,0x2
1018:1bb7  268b38           MOV DI,word ptr ES:[BX + SI]
1018:1bba  268b5002         MOV DX,word ptr ES:[BX + SI + 0x2]
1018:1bbe  66b909000000     MOV ECX,0x9
1018:1bc4  8ec2             MOV ES,DX
1018:1bc6  f366ab           STOSD.REP ES:DI
1018:1bc9  6a0c             PUSH 0xc
1018:1bcb  9a76830010       CALLF 0x1000:8376
1018:1bd0  83c402           ADD SP,0x2
1018:1bd3  8946f8           MOV word ptr [BP + -0x8],AX
1018:1bd6  8956fa           MOV word ptr [BP + -0x6],DX
1018:1bd9  0bd0             OR DX,AX
1018:1bdb  742d             JZ 0x1018:1c0a
1018:1bdd  668b46fc         MOV EAX,dword ptr [BP + -0x4]
1018:1be1  050400           ADD AX,0x4
1018:1be4  6650             PUSH EAX
1018:1be6  66ff76f8         PUSH dword ptr [BP + -0x8]
1018:1bea  9afcad1010       CALLF 0x1010:adfc
1018:1bef  c45e06           LES BX,[BP + 0x6]
1018:1bf2  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:1bf7  8b76f2           MOV SI,word ptr [BP + -0xe]
1018:1bfa  c1e602           SHL SI,0x2
1018:1bfd  26c418           LES BX,ES:[BX + SI]
1018:1c00  268907           MOV word ptr ES:[BX],AX
1018:1c03  26895702         MOV word ptr ES:[BX + 0x2],DX
1018:1c07  eb1a             JMP 0x1018:1c23
LAB_1018_1c0a:
1018:1c0a  c45e06           LES BX,[BP + 0x6]
1018:1c0d  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:1c12  8b76f2           MOV SI,word ptr [BP + -0xe]
1018:1c15  c1e602           SHL SI,0x2
1018:1c18  26c418           LES BX,ES:[BX + SI]
1018:1c1b  6626c70700000000 MOV dword ptr ES:[BX],0x0
LAB_1018_1c23:
1018:1c23  c45efc           LES BX,[BP + -0x4]
1018:1c26  268b4710         MOV AX,word ptr ES:[BX + 0x10]
1018:1c2a  c45e06           LES BX,[BP + 0x6]
1018:1c2d  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:1c32  8b76f2           MOV SI,word ptr [BP + -0xe]
1018:1c35  c1e602           SHL SI,0x2
1018:1c38  26c418           LES BX,ES:[BX + SI]
1018:1c3b  26894706         MOV word ptr ES:[BX + 0x6],AX
1018:1c3f  c45efc           LES BX,[BP + -0x4]
1018:1c42  268b4712         MOV AX,word ptr ES:[BX + 0x12]
1018:1c46  c45e06           LES BX,[BP + 0x6]
1018:1c49  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:1c4e  8b76f2           MOV SI,word ptr [BP + -0xe]
1018:1c51  c1e602           SHL SI,0x2
1018:1c54  26c418           LES BX,ES:[BX + SI]
1018:1c57  26894708         MOV word ptr ES:[BX + 0x8],AX
1018:1c5b  c45efc           LES BX,[BP + -0x4]
1018:1c5e  268b4714         MOV AX,word ptr ES:[BX + 0x14]
1018:1c62  c45e06           LES BX,[BP + 0x6]
1018:1c65  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:1c6a  8b76f2           MOV SI,word ptr [BP + -0xe]
1018:1c6d  c1e602           SHL SI,0x2
1018:1c70  26c418           LES BX,ES:[BX + SI]
1018:1c73  2689470a         MOV word ptr ES:[BX + 0xa],AX
1018:1c77  c45e06           LES BX,[BP + 0x6]
1018:1c7a  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:1c7f  8b76f2           MOV SI,word ptr [BP + -0xe]
1018:1c82  c1e602           SHL SI,0x2
1018:1c85  26c418           LES BX,ES:[BX + SI]
1018:1c88  26c747040200     MOV word ptr ES:[BX + 0x4],0x2
1018:1c8e  c45e06           LES BX,[BP + 0x6]
1018:1c91  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:1c96  8b76f2           MOV SI,word ptr [BP + -0xe]
1018:1c99  c1e602           SHL SI,0x2
1018:1c9c  26c418           LES BX,ES:[BX + SI]
1018:1c9f  662bc0           SUB EAX,EAX
1018:1ca2  662689470c       MOV dword ptr ES:[BX + 0xc],EAX
1018:1ca7  c45e06           LES BX,[BP + 0x6]
1018:1caa  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:1caf  8b76f2           MOV SI,word ptr [BP + -0xe]
1018:1cb2  c1e602           SHL SI,0x2
1018:1cb5  26c418           LES BX,ES:[BX + SI]
1018:1cb8  26894722         MOV word ptr ES:[BX + 0x22],AX
1018:1cbc  26894720         MOV word ptr ES:[BX + 0x20],AX
1018:1cc0  c45e06           LES BX,[BP + 0x6]
1018:1cc3  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:1cc8  8b76f2           MOV SI,word ptr [BP + -0xe]
1018:1ccb  c1e602           SHL SI,0x2
1018:1cce  26c418           LES BX,ES:[BX + SI]
1018:1cd1  2639470a         CMP word ptr ES:[BX + 0xa],AX
1018:1cd5  7e70             JLE 0x1018:1d47
1018:1cd7  c45e06           LES BX,[BP + 0x6]
1018:1cda  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:1cdf  8b76f2           MOV SI,word ptr [BP + -0xe]
1018:1ce2  c1e602           SHL SI,0x2
1018:1ce5  26c418           LES BX,ES:[BX + SI]
1018:1ce8  268b470a         MOV AX,word ptr ES:[BX + 0xa]
1018:1cec  03c0             ADD AX,AX
1018:1cee  50               PUSH AX
1018:1cef  8bf3             MOV SI,BX
1018:1cf1  8cc7             MOV DI,ES
1018:1cf3  9a76830010       CALLF 0x1000:8376
1018:1cf8  83c402           ADD SP,0x2
1018:1cfb  8ec7             MOV ES,DI
1018:1cfd  26894420         MOV word ptr ES:[SI + 0x20],AX
1018:1d01  26895422         MOV word ptr ES:[SI + 0x22],DX
1018:1d05  c45e06           LES BX,[BP + 0x6]
1018:1d08  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:1d0d  8b76f2           MOV SI,word ptr [BP + -0xe]
1018:1d10  c1e602           SHL SI,0x2
1018:1d13  26c418           LES BX,ES:[BX + SI]
1018:1d16  66268b4720       MOV EAX,dword ptr ES:[BX + 0x20]
1018:1d1b  8cc1             MOV CX,ES
1018:1d1d  c476fc           LES SI,[BP + -0x4]
1018:1d20  668986e2fe       MOV dword ptr [BP + 0xfee2],EAX
1018:1d25  268b4416         MOV AX,word ptr ES:[SI + 0x16]
1018:1d29  268b5418         MOV DX,word ptr ES:[SI + 0x18]
1018:1d2d  8ec1             MOV ES,CX
1018:1d2f  268b4f0a         MOV CX,word ptr ES:[BX + 0xa]
1018:1d33  03c9             ADD CX,CX
1018:1d35  1e               PUSH DS
1018:1d36  8bf0             MOV SI,AX
1018:1d38  8eda             MOV DS,DX
1018:1d3a  c4bee2fe         LES DI,[BP + 0xfee2]
1018:1d3e  d1e9             SHR CX,0x1
1018:1d40  f3a5             MOVSW.REP ES:DI,SI
1018:1d42  13c9             ADC CX,CX
1018:1d44  f3a4             MOVSB.REP ES:DI,SI
1018:1d46  1f               POP DS
LAB_1018_1d47:
1018:1d47  8d46ea           LEA AX,[BP + -0x16]
1018:1d4a  16               PUSH SS
1018:1d4b  50               PUSH AX
1018:1d4c  668b4e06         MOV ECX,dword ptr [BP + 0x6]
1018:1d50  83c110           ADD CX,0x10
1018:1d53  6651             PUSH ECX
1018:1d55  9a7a731010       CALLF 0x1010:737a
1018:1d5a  8946fc           MOV word ptr [BP + -0x4],AX
1018:1d5d  8956fe           MOV word ptr [BP + -0x2],DX
1018:1d60  ff46f2           INC word ptr [BP + -0xe]
1018:1d63  66837eea00       CMP dword ptr [BP + -0x16],0x0
1018:1d68  0f850cfe         JNZ 0x1018:1b78
LAB_1018_1d6c:
1018:1d6c  8b7606           MOV SI,word ptr [BP + 0x6]
LAB_1018_1d6f:
1018:1d6f  8bc6             MOV AX,SI
1018:1d71  8b5608           MOV DX,word ptr [BP + 0x8]
1018:1d74  050800           ADD AX,0x8
1018:1d77  52               PUSH DX
1018:1d78  50               PUSH AX
1018:1d79  8986defe         MOV word ptr [BP + 0xfede],AX
1018:1d7d  8996e0fe         MOV word ptr [BP + 0xfee0],DX
1018:1d81  9a1c731010       CALLF 0x1010:731c
1018:1d86  8946ea           MOV word ptr [BP + -0x16],AX
1018:1d89  8956ec           MOV word ptr [BP + -0x14],DX
1018:1d8c  52               PUSH DX
1018:1d8d  50               PUSH AX
1018:1d8e  66ffb6defe       PUSH dword ptr [BP + 0xfede]
1018:1d93  9a58771010       CALLF 0x1010:7758
1018:1d98  8946f4           MOV word ptr [BP + -0xc],AX
1018:1d9b  8956f6           MOV word ptr [BP + -0xa],DX
1018:1d9e  6633c0           XOR EAX,EAX
1018:1da1  668946f0         MOV dword ptr [BP + -0x10],EAX
1018:1da5  8946ee           MOV word ptr [BP + -0x12],AX
1018:1da8  66837eea00       CMP dword ptr [BP + -0x16],0x0
1018:1dad  0f84d804         JZ 0x1018:2289
LAB_1018_1db1:
1018:1db1  668b46ea         MOV EAX,dword ptr [BP + -0x16]
1018:1db5  8e4608           MOV ES,word ptr [BP + 0x8]
1018:1db8  6626894404       MOV dword ptr ES:[SI + 0x4],EAX
1018:1dbd  6650             PUSH EAX
1018:1dbf  6a00             PUSH 0x0
1018:1dc1  06               PUSH ES
1018:1dc2  56               PUSH SI
1018:1dc3  9ae4db1010       CALLF 0x1010:dbe4
1018:1dc8  8e4608           MOV ES,word ptr [BP + 0x8]
1018:1dcb  662683bcde0200   CMP dword ptr ES:[SI + 0x2de],0x0
1018:1dd2  7464             JZ 0x1018:1e38
1018:1dd4  33ff             XOR DI,DI
1018:1dd6  268b8ce202       MOV CX,word ptr ES:[SI + 0x2e2]
1018:1ddb  49               DEC CX
1018:1ddc  785a             JS 0x1018:1e38
1018:1dde  894efc           MOV word ptr [BP + -0x4],CX
LAB_1018_1de1:
1018:1de1  897efe           MOV word ptr [BP + -0x2],DI
1018:1de4  8b46fc           MOV AX,word ptr [BP + -0x4]
1018:1de7  03c7             ADD AX,DI
1018:1de9  d1f8             SAR AX,0x1
1018:1deb  8946f2           MOV word ptr [BP + -0xe],AX
1018:1dee  668b46f4         MOV EAX,dword ptr [BP + -0xc]
1018:1df2  050400           ADD AX,0x4
1018:1df5  6650             PUSH EAX
1018:1df7  8b46f2           MOV AX,word ptr [BP + -0xe]
1018:1dfa  c1e002           SHL AX,0x2
1018:1dfd  c45e06           LES BX,[BP + 0x6]
1018:1e00  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:1e05  03d8             ADD BX,AX
1018:1e07  26c41f           LES BX,ES:[BX]
1018:1e0a  6626ff37         PUSH dword ptr ES:[BX]
1018:1e0e  9a18b11010       CALLF 0x1010:b118
1018:1e13  8bf8             MOV DI,AX
1018:1e15  0bf8             OR DI,AX
1018:1e17  0f840f02         JZ 0x1018:202a
1018:1e1b  0bff             OR DI,DI
1018:1e1d  7e0d             JLE 0x1018:1e2c
1018:1e1f  8b46f2           MOV AX,word ptr [BP + -0xe]
1018:1e22  48               DEC AX
1018:1e23  8946fc           MOV word ptr [BP + -0x4],AX
1018:1e26  8b7efe           MOV DI,word ptr [BP + -0x2]
1018:1e29  eb05             JMP 0x1018:1e30
LAB_1018_1e2c:
1018:1e2c  8b7ef2           MOV DI,word ptr [BP + -0xe]
1018:1e2f  47               INC DI
LAB_1018_1e30:
1018:1e30  397efc           CMP word ptr [BP + -0x4],DI
1018:1e33  7dac             JGE 0x1018:1de1
1018:1e35  8b7606           MOV SI,word ptr [BP + 0x6]
LAB_1018_1e38:
1018:1e38  8e4608           MOV ES,word ptr [BP + 0x8]
1018:1e3b  268b84e202       MOV AX,word ptr ES:[SI + 0x2e2]
1018:1e40  40               INC AX
1018:1e41  8946f2           MOV word ptr [BP + -0xe],AX
1018:1e44  33db             XOR BX,BX
LAB_1018_1e46:
1018:1e46  0bdb             OR BX,BX
1018:1e48  7552             JNZ 0x1018:1e9c
1018:1e4a  668b46f4         MOV EAX,dword ptr [BP + -0xc]
1018:1e4e  050400           ADD AX,0x4
1018:1e51  6650             PUSH EAX
1018:1e53  9a58af1010       CALLF 0x1010:af58
1018:1e58  52               PUSH DX
1018:1e59  50               PUSH AX
1018:1e5a  681810           PUSH 0x1018
1018:1e5d  68be7c           PUSH 0x7cbe
1018:1e60  8d86eafe         LEA AX,[BP + 0xfeea]
1018:1e64  16               PUSH SS
1018:1e65  50               PUSH AX
1018:1e66  9ac6070010       CALLF 0x1000:07c6
1018:1e6b  83c40c           ADD SP,0xc
1018:1e6e  8e4608           MOV ES,word ptr [BP + 0x8]
1018:1e71  662683bcb20000   CMP dword ptr ES:[SI + 0xb2],0x0
1018:1e78  7422             JZ 0x1018:1e9c
1018:1e7a  662683bcb60000   CMP dword ptr ES:[SI + 0xb6],0x0
1018:1e81  7419             JZ 0x1018:1e9c
1018:1e83  6626ffb4b600     PUSH dword ptr ES:[SI + 0xb6]
1018:1e89  6a0b             PUSH 0xb
1018:1e8b  8d86eafe         LEA AX,[BP + 0xfeea]
1018:1e8f  16               PUSH SS
1018:1e90  50               PUSH AX
1018:1e91  6626ffb4b200     PUSH dword ptr ES:[SI + 0xb2]
1018:1e97  9ac6aa1010       CALLF 0x1010:aac6
LAB_1018_1e9c:
1018:1e9c  8b46f2           MOV AX,word ptr [BP + -0xe]
1018:1e9f  8e4608           MOV ES,word ptr [BP + 0x8]
1018:1ea2  263984e202       CMP word ptr ES:[SI + 0x2e2],AX
1018:1ea7  7f55             JG 0x1018:1efe
1018:1ea9  668b46f4         MOV EAX,dword ptr [BP + -0xc]
1018:1ead  050400           ADD AX,0x4
1018:1eb0  6650             PUSH EAX
1018:1eb2  9a58af1010       CALLF 0x1010:af58
1018:1eb7  52               PUSH DX
1018:1eb8  50               PUSH AX
1018:1eb9  ff76f2           PUSH word ptr [BP + -0xe]
1018:1ebc  681810           PUSH 0x1018
1018:1ebf  68327d           PUSH 0x7d32
1018:1ec2  8d86eafe         LEA AX,[BP + 0xfeea]
1018:1ec6  16               PUSH SS
1018:1ec7  50               PUSH AX
1018:1ec8  9ac6070010       CALLF 0x1000:07c6
1018:1ecd  83c40e           ADD SP,0xe
1018:1ed0  8e4608           MOV ES,word ptr [BP + 0x8]
1018:1ed3  662683bcb20000   CMP dword ptr ES:[SI + 0xb2],0x0
1018:1eda  7422             JZ 0x1018:1efe
1018:1edc  662683bcb60000   CMP dword ptr ES:[SI + 0xb6],0x0
1018:1ee3  7419             JZ 0x1018:1efe
1018:1ee5  6626ffb4b600     PUSH dword ptr ES:[SI + 0xb6]
1018:1eeb  6a0c             PUSH 0xc
1018:1eed  8d86eafe         LEA AX,[BP + 0xfeea]
1018:1ef1  16               PUSH SS
1018:1ef2  50               PUSH AX
1018:1ef3  6626ffb4b200     PUSH dword ptr ES:[SI + 0xb2]
1018:1ef9  9ac6aa1010       CALLF 0x1010:aac6
LAB_1018_1efe:
1018:1efe  8e4608           MOV ES,word ptr [BP + 0x8]
1018:1f01  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:1f06  8b7ef2           MOV DI,word ptr [BP + -0xe]
1018:1f09  c1e702           SHL DI,0x2
1018:1f0c  26c419           LES BX,ES:[BX + DI]
1018:1f0f  899edafe         MOV word ptr [BP + 0xfeda],BX
1018:1f13  8c86dcfe         MOV word ptr [BP + 0xfedc],ES
1018:1f17  26837f0401       CMP word ptr ES:[BX + 0x4],0x1
1018:1f1c  7566             JNZ 0x1018:1f84
1018:1f1e  6626837f0c00     CMP dword ptr ES:[BX + 0xc],0x0
1018:1f24  745e             JZ 0x1018:1f84
1018:1f26  668b46f4         MOV EAX,dword ptr [BP + -0xc]
1018:1f2a  050400           ADD AX,0x4
1018:1f2d  6650             PUSH EAX
1018:1f2f  9a58af1010       CALLF 0x1010:af58
1018:1f34  52               PUSH DX
1018:1f35  50               PUSH AX
1018:1f36  681810           PUSH 0x1018
1018:1f39  689a7d           PUSH 0x7d9a
1018:1f3c  8d86eafe         LEA AX,[BP + 0xfeea]
1018:1f40  16               PUSH SS
1018:1f41  50               PUSH AX
1018:1f42  9ac6070010       CALLF 0x1000:07c6
1018:1f47  83c40c           ADD SP,0xc
1018:1f4a  8e4608           MOV ES,word ptr [BP + 0x8]
1018:1f4d  662683bcb20000   CMP dword ptr ES:[SI + 0xb2],0x0
1018:1f54  7422             JZ 0x1018:1f78
1018:1f56  662683bcb60000   CMP dword ptr ES:[SI + 0xb6],0x0
1018:1f5d  7419             JZ 0x1018:1f78
1018:1f5f  6626ffb4b600     PUSH dword ptr ES:[SI + 0xb6]
1018:1f65  6a0d             PUSH 0xd
1018:1f67  8d86eafe         LEA AX,[BP + 0xfeea]
1018:1f6b  16               PUSH SS
1018:1f6c  50               PUSH AX
1018:1f6d  6626ffb4b200     PUSH dword ptr ES:[SI + 0xb2]
1018:1f73  9ac6aa1010       CALLF 0x1010:aac6
LAB_1018_1f78:
1018:1f78  ff76f2           PUSH word ptr [BP + -0xe]
1018:1f7b  ff7608           PUSH word ptr [BP + 0x8]
1018:1f7e  56               PUSH SI
1018:1f7f  9a54241810       CALLF 0x1018:2454
LAB_1018_1f84:
1018:1f84  8e4608           MOV ES,word ptr [BP + 0x8]
1018:1f87  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:1f8c  8b7ef2           MOV DI,word ptr [BP + -0xe]
1018:1f8f  c1e702           SHL DI,0x2
1018:1f92  26c419           LES BX,ES:[BX + DI]
1018:1f95  26c747040100     MOV word ptr ES:[BX + 0x4],0x1
1018:1f9b  6a1c             PUSH 0x1c
1018:1f9d  9a76830010       CALLF 0x1000:8376
1018:1fa2  83c402           ADD SP,0x2
1018:1fa5  8e4608           MOV ES,word ptr [BP + 0x8]
1018:1fa8  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:1fad  8b7ef2           MOV DI,word ptr [BP + -0xe]
1018:1fb0  c1e702           SHL DI,0x2
1018:1fb3  26c419           LES BX,ES:[BX + DI]
1018:1fb6  2689470c         MOV word ptr ES:[BX + 0xc],AX
1018:1fba  2689570e         MOV word ptr ES:[BX + 0xe],DX
1018:1fbe  8e4608           MOV ES,word ptr [BP + 0x8]
1018:1fc1  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:1fc6  8b7ef2           MOV DI,word ptr [BP + -0xe]
1018:1fc9  c1e702           SHL DI,0x2
1018:1fcc  26c419           LES BX,ES:[BX + DI]
1018:1fcf  268b7f0c         MOV DI,word ptr ES:[BX + 0xc]
1018:1fd3  268b570e         MOV DX,word ptr ES:[BX + 0xe]
1018:1fd7  6633c0           XOR EAX,EAX
1018:1fda  66b907000000     MOV ECX,0x7
1018:1fe0  8ec2             MOV ES,DX
1018:1fe2  f366ab           STOSD.REP ES:DI
1018:1fe5  6a0c             PUSH 0xc
1018:1fe7  9a76830010       CALLF 0x1000:8376
1018:1fec  83c402           ADD SP,0x2
1018:1fef  8946f8           MOV word ptr [BP + -0x8],AX
1018:1ff2  8956fa           MOV word ptr [BP + -0x6],DX
1018:1ff5  0bd0             OR DX,AX
1018:1ff7  743b             JZ 0x1018:2034
1018:1ff9  668b46f4         MOV EAX,dword ptr [BP + -0xc]
1018:1ffd  051000           ADD AX,0x10
1018:2000  6650             PUSH EAX
1018:2002  66ff76f8         PUSH dword ptr [BP + -0x8]
1018:2006  9afcad1010       CALLF 0x1010:adfc
1018:200b  8e4608           MOV ES,word ptr [BP + 0x8]
1018:200e  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:2013  8b7ef2           MOV DI,word ptr [BP + -0xe]
1018:2016  c1e702           SHL DI,0x2
1018:2019  26c419           LES BX,ES:[BX + DI]
1018:201c  26c45f0c         LES BX,ES:[BX + 0xc]
1018:2020  268907           MOV word ptr ES:[BX],AX
1018:2023  26895702         MOV word ptr ES:[BX + 0x2],DX
1018:2027  eb28             JMP 0x1018:2051
LAB_1018_202a:
1018:202a  bb0100           MOV BX,0x1
1018:202d  8b7606           MOV SI,word ptr [BP + 0x6]
1018:2030  e913fe           JMP 0x1018:1e46
LAB_1018_2034:
1018:2034  8e4608           MOV ES,word ptr [BP + 0x8]
1018:2037  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:203c  8b7ef2           MOV DI,word ptr [BP + -0xe]
1018:203f  c1e702           SHL DI,0x2
1018:2042  26c419           LES BX,ES:[BX + DI]
1018:2045  26c45f0c         LES BX,ES:[BX + 0xc]
1018:2049  6626c70700000000 MOV dword ptr ES:[BX],0x0
LAB_1018_2051:
1018:2051  668b46f4         MOV EAX,dword ptr [BP + -0xc]
1018:2055  051c00           ADD AX,0x1c
1018:2058  6650             PUSH EAX
1018:205a  ff7608           PUSH word ptr [BP + 0x8]
1018:205d  56               PUSH SI
1018:205e  9a20261810       CALLF 0x1018:2620
1018:2063  8e4608           MOV ES,word ptr [BP + 0x8]
1018:2066  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:206b  8b7ef2           MOV DI,word ptr [BP + -0xe]
1018:206e  c1e702           SHL DI,0x2
1018:2071  26c419           LES BX,ES:[BX + DI]
1018:2074  26c45f0c         LES BX,ES:[BX + 0xc]
1018:2078  26894704         MOV word ptr ES:[BX + 0x4],AX
1018:207c  26895706         MOV word ptr ES:[BX + 0x6],DX
1018:2080  668b46f4         MOV EAX,dword ptr [BP + -0xc]
1018:2084  052800           ADD AX,0x28
1018:2087  6650             PUSH EAX
1018:2089  ff7608           PUSH word ptr [BP + 0x8]
1018:208c  56               PUSH SI
1018:208d  9a20261810       CALLF 0x1018:2620
1018:2092  8e4608           MOV ES,word ptr [BP + 0x8]
1018:2095  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:209a  8b7ef2           MOV DI,word ptr [BP + -0xe]
1018:209d  c1e702           SHL DI,0x2
1018:20a0  26c419           LES BX,ES:[BX + DI]
1018:20a3  26c45f0c         LES BX,ES:[BX + 0xc]
1018:20a7  26894708         MOV word ptr ES:[BX + 0x8],AX
1018:20ab  2689570a         MOV word ptr ES:[BX + 0xa],DX
1018:20af  837e0a00         CMP word ptr [BP + 0xa],0x0
1018:20b3  0f84a900         JZ 0x1018:2160
1018:20b7  6a0c             PUSH 0xc
1018:20b9  9a76830010       CALLF 0x1000:8376
1018:20be  83c402           ADD SP,0x2
1018:20c1  8946f8           MOV word ptr [BP + -0x8],AX
1018:20c4  8956fa           MOV word ptr [BP + -0x6],DX
1018:20c7  0bd0             OR DX,AX
1018:20c9  7431             JZ 0x1018:20fc
1018:20cb  668b46f4         MOV EAX,dword ptr [BP + -0xc]
1018:20cf  053400           ADD AX,0x34
1018:20d2  6650             PUSH EAX
1018:20d4  66ff76f8         PUSH dword ptr [BP + -0x8]
1018:20d8  9afcad1010       CALLF 0x1010:adfc
LAB_1018_20dd:
1018:20dd  8e4608           MOV ES,word ptr [BP + 0x8]
1018:20e0  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:20e5  8b7ef2           MOV DI,word ptr [BP + -0xe]
1018:20e8  c1e702           SHL DI,0x2
1018:20eb  26c419           LES BX,ES:[BX + DI]
1018:20ee  26c45f0c         LES BX,ES:[BX + 0xc]
1018:20f2  2689470c         MOV word ptr ES:[BX + 0xc],AX
1018:20f6  2689570e         MOV word ptr ES:[BX + 0xe],DX
1018:20fa  eb1e             JMP 0x1018:211a
LAB_1018_20fc:
1018:20fc  8e4608           MOV ES,word ptr [BP + 0x8]
1018:20ff  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:2104  8b7ef2           MOV DI,word ptr [BP + -0xe]
1018:2107  c1e702           SHL DI,0x2
1018:210a  26c419           LES BX,ES:[BX + DI]
1018:210d  26c45f0c         LES BX,ES:[BX + 0xc]
1018:2111  6626c7470c00000000 MOV dword ptr ES:[BX + 0xc],0x0
LAB_1018_211a:
1018:211a  6a0c             PUSH 0xc
1018:211c  9a76830010       CALLF 0x1000:8376
1018:2121  83c402           ADD SP,0x2
1018:2124  8946f8           MOV word ptr [BP + -0x8],AX
1018:2127  8956fa           MOV word ptr [BP + -0x6],DX
1018:212a  0bd0             OR DX,AX
1018:212c  7458             JZ 0x1018:2186
1018:212e  668b46f4         MOV EAX,dword ptr [BP + -0xc]
1018:2132  055800           ADD AX,0x58
1018:2135  6650             PUSH EAX
1018:2137  66ff76f8         PUSH dword ptr [BP + -0x8]
1018:213b  9afcad1010       CALLF 0x1010:adfc
1018:2140  8e4608           MOV ES,word ptr [BP + 0x8]
1018:2143  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:2148  8b7ef2           MOV DI,word ptr [BP + -0xe]
1018:214b  c1e702           SHL DI,0x2
1018:214e  26c419           LES BX,ES:[BX + DI]
1018:2151  26c45f0c         LES BX,ES:[BX + 0xc]
1018:2155  26894710         MOV word ptr ES:[BX + 0x10],AX
1018:2159  26895712         MOV word ptr ES:[BX + 0x12],DX
1018:215d  eb45             JMP 0x1018:21a4
LAB_1018_2160:
1018:2160  6a0c             PUSH 0xc
1018:2162  9a76830010       CALLF 0x1000:8376
1018:2167  83c402           ADD SP,0x2
1018:216a  8946f8           MOV word ptr [BP + -0x8],AX
1018:216d  8956fa           MOV word ptr [BP + -0x6],DX
1018:2170  0bd0             OR DX,AX
1018:2172  7488             JZ 0x1018:20fc
1018:2174  680810           PUSH 0x1008
1018:2177  680436           PUSH 0x3604
1018:217a  ff76fa           PUSH word ptr [BP + -0x6]
1018:217d  50               PUSH AX
1018:217e  9a9eab1010       CALLF 0x1010:ab9e
1018:2183  e957ff           JMP 0x1018:20dd
LAB_1018_2186:
1018:2186  8e4608           MOV ES,word ptr [BP + 0x8]
1018:2189  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:218e  8b7ef2           MOV DI,word ptr [BP + -0xe]
1018:2191  c1e702           SHL DI,0x2
1018:2194  26c419           LES BX,ES:[BX + DI]
1018:2197  26c45f0c         LES BX,ES:[BX + 0xc]
1018:219b  6626c7471000000000 MOV dword ptr ES:[BX + 0x10],0x0
LAB_1018_21a4:
1018:21a4  c45ef4           LES BX,[BP + -0xc]
1018:21a7  26837f6400       CMP word ptr ES:[BX + 0x64],0x0
1018:21ac  741a             JZ 0x1018:21c8
1018:21ae  8e4608           MOV ES,word ptr [BP + 0x8]
1018:21b1  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:21b6  8b7ef2           MOV DI,word ptr [BP + -0xe]
1018:21b9  c1e702           SHL DI,0x2
1018:21bc  26c419           LES BX,ES:[BX + DI]
1018:21bf  26c45f0c         LES BX,ES:[BX + 0xc]
1018:21c3  26804f1401       OR byte ptr ES:[BX + 0x14],0x1
LAB_1018_21c8:
1018:21c8  c45ef4           LES BX,[BP + -0xc]
1018:21cb  26837f6600       CMP word ptr ES:[BX + 0x66],0x0
1018:21d0  741a             JZ 0x1018:21ec
1018:21d2  8e4608           MOV ES,word ptr [BP + 0x8]
1018:21d5  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:21da  8b7ef2           MOV DI,word ptr [BP + -0xe]
1018:21dd  c1e702           SHL DI,0x2
1018:21e0  26c419           LES BX,ES:[BX + DI]
1018:21e3  26c45f0c         LES BX,ES:[BX + 0xc]
1018:21e7  26804f1402       OR byte ptr ES:[BX + 0x14],0x2
LAB_1018_21ec:
1018:21ec  c45ef4           LES BX,[BP + -0xc]
1018:21ef  26837f6800       CMP word ptr ES:[BX + 0x68],0x0
1018:21f4  741a             JZ 0x1018:2210
1018:21f6  8e4608           MOV ES,word ptr [BP + 0x8]
1018:21f9  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:21fe  8b7ef2           MOV DI,word ptr [BP + -0xe]
1018:2201  c1e702           SHL DI,0x2
1018:2204  26c419           LES BX,ES:[BX + DI]
1018:2207  26c45f0c         LES BX,ES:[BX + 0xc]
1018:220b  26804f1404       OR byte ptr ES:[BX + 0x14],0x4
LAB_1018_2210:
1018:2210  837eee00         CMP word ptr [BP + -0x12],0x0
1018:2214  743a             JZ 0x1018:2250
1018:2216  8e4608           MOV ES,word ptr [BP + 0x8]
1018:2219  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:221e  8b7ef2           MOV DI,word ptr [BP + -0xe]
1018:2221  c1e702           SHL DI,0x2
1018:2224  26c419           LES BX,ES:[BX + DI]
1018:2227  26c45f0c         LES BX,ES:[BX + 0xc]
1018:222b  8b46f0           MOV AX,word ptr [BP + -0x10]
1018:222e  2689471a         MOV word ptr ES:[BX + 0x1a],AX
1018:2232  8bf8             MOV DI,AX
1018:2234  c1e702           SHL DI,0x2
1018:2237  8e4608           MOV ES,word ptr [BP + 0x8]
1018:223a  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:223f  26c419           LES BX,ES:[BX + DI]
1018:2242  26c45f0c         LES BX,ES:[BX + 0xc]
1018:2246  8b46f2           MOV AX,word ptr [BP + -0xe]
1018:2249  26894718         MOV word ptr ES:[BX + 0x18],AX
1018:224d  eb0c             JMP 0x1018:225b
LAB_1018_2250:
1018:2250  8b46f2           MOV AX,word ptr [BP + -0xe]
1018:2253  8e4608           MOV ES,word ptr [BP + 0x8]
1018:2256  268984e402       MOV word ptr ES:[SI + 0x2e4],AX
LAB_1018_225b:
1018:225b  c746ee0100       MOV word ptr [BP + -0x12],0x1
1018:2260  8b46f2           MOV AX,word ptr [BP + -0xe]
1018:2263  8946f0           MOV word ptr [BP + -0x10],AX
1018:2266  8d46ea           LEA AX,[BP + -0x16]
1018:2269  16               PUSH SS
1018:226a  50               PUSH AX
1018:226b  8bce             MOV CX,SI
1018:226d  8b5608           MOV DX,word ptr [BP + 0x8]
1018:2270  83c108           ADD CX,0x8
1018:2273  52               PUSH DX
1018:2274  51               PUSH CX
1018:2275  9a7a731010       CALLF 0x1010:737a
1018:227a  8946f4           MOV word ptr [BP + -0xc],AX
1018:227d  8956f6           MOV word ptr [BP + -0xa],DX
1018:2280  66837eea00       CMP dword ptr [BP + -0x16],0x0
1018:2285  0f8528fb         JNZ 0x1018:1db1
LAB_1018_2289:
1018:2289  b80100           MOV AX,0x1
1018:228c  5e               POP SI
1018:228d  5f               POP DI
1018:228e  c9               LEAVE
1018:228f  ca0600           RETF 0x6

; ==== vet_FreeNodes ====
1018:2292  c80a0000         ENTER 0xa,0x0
1018:2296  57               PUSH DI
1018:2297  56               PUSH SI
1018:2298  c47e06           LES DI,[BP + 0x6]
1018:229b  c746fa0000       MOV word ptr [BP + -0x6],0x0
1018:22a0  662683bdde0200   CMP dword ptr ES:[DI + 0x2de],0x0
1018:22a7  0f84a301         JZ 0x1018:244e
1018:22ab  2683bde20200     CMP word ptr ES:[DI + 0x2e2],0x0
1018:22b1  0f8e7e01         JLE 0x1018:2433
1018:22b5  33f6             XOR SI,SI
LAB_1018_22b7:
1018:22b7  26c49dde02       LES BX,ES:[DI + 0x2de]
1018:22bc  66268b00         MOV EAX,dword ptr ES:[BX + SI]
1018:22c0  668946f6         MOV dword ptr [BP + -0xa],EAX
1018:22c4  660bc0           OR EAX,EAX
1018:22c7  0f845301         JZ 0x1018:241e
1018:22cb  c45ef6           LES BX,[BP + -0xa]
1018:22ce  26837f0401       CMP word ptr ES:[BX + 0x4],0x1
1018:22d3  0f85e800         JNZ 0x1018:23bf
1018:22d7  6626837f0c00     CMP dword ptr ES:[BX + 0xc],0x0
1018:22dd  0f84de00         JZ 0x1018:23bf
1018:22e1  26c45f0c         LES BX,ES:[BX + 0xc]
1018:22e5  66268b07         MOV EAX,dword ptr ES:[BX]
1018:22e9  668946fc         MOV dword ptr [BP + -0x4],EAX
1018:22ed  660bc0           OR EAX,EAX
1018:22f0  740d             JZ 0x1018:22ff
1018:22f2  6a01             PUSH 0x1
1018:22f4  c45efc           LES BX,[BP + -0x4]
1018:22f7  06               PUSH ES
1018:22f8  50               PUSH AX
1018:22f9  26c41f           LES BX,ES:[BX]
1018:22fc  26ff1f           CALLF [BX]
LAB_1018_22ff:
1018:22ff  8e4608           MOV ES,word ptr [BP + 0x8]
1018:2302  26c49dde02       LES BX,ES:[DI + 0x2de]
1018:2307  26c418           LES BX,ES:[BX + SI]
1018:230a  26c45f0c         LES BX,ES:[BX + 0xc]
1018:230e  66268b4704       MOV EAX,dword ptr ES:[BX + 0x4]
1018:2313  668946fc         MOV dword ptr [BP + -0x4],EAX
1018:2317  660bc0           OR EAX,EAX
1018:231a  740d             JZ 0x1018:2329
1018:231c  6a01             PUSH 0x1
1018:231e  c45efc           LES BX,[BP + -0x4]
1018:2321  06               PUSH ES
1018:2322  50               PUSH AX
1018:2323  26c41f           LES BX,ES:[BX]
1018:2326  26ff1f           CALLF [BX]
LAB_1018_2329:
1018:2329  8e4608           MOV ES,word ptr [BP + 0x8]
1018:232c  26c49dde02       LES BX,ES:[DI + 0x2de]
1018:2331  26c418           LES BX,ES:[BX + SI]
1018:2334  26c45f0c         LES BX,ES:[BX + 0xc]
1018:2338  66268b4708       MOV EAX,dword ptr ES:[BX + 0x8]
1018:233d  668946fc         MOV dword ptr [BP + -0x4],EAX
1018:2341  660bc0           OR EAX,EAX
1018:2344  740d             JZ 0x1018:2353
1018:2346  6a01             PUSH 0x1
1018:2348  c45efc           LES BX,[BP + -0x4]
1018:234b  06               PUSH ES
1018:234c  50               PUSH AX
1018:234d  26c41f           LES BX,ES:[BX]
1018:2350  26ff1f           CALLF [BX]
LAB_1018_2353:
1018:2353  8e4608           MOV ES,word ptr [BP + 0x8]
1018:2356  26c49dde02       LES BX,ES:[DI + 0x2de]
1018:235b  26c418           LES BX,ES:[BX + SI]
1018:235e  26c45f0c         LES BX,ES:[BX + 0xc]
1018:2362  66268b470c       MOV EAX,dword ptr ES:[BX + 0xc]
1018:2367  668946fc         MOV dword ptr [BP + -0x4],EAX
1018:236b  660bc0           OR EAX,EAX
1018:236e  740d             JZ 0x1018:237d
1018:2370  6a01             PUSH 0x1
1018:2372  c45efc           LES BX,[BP + -0x4]
1018:2375  06               PUSH ES
1018:2376  50               PUSH AX
1018:2377  26c41f           LES BX,ES:[BX]
1018:237a  26ff1f           CALLF [BX]
LAB_1018_237d:
1018:237d  8e4608           MOV ES,word ptr [BP + 0x8]
1018:2380  26c49dde02       LES BX,ES:[DI + 0x2de]
1018:2385  26c418           LES BX,ES:[BX + SI]
1018:2388  26c45f0c         LES BX,ES:[BX + 0xc]
1018:238c  66268b4710       MOV EAX,dword ptr ES:[BX + 0x10]
1018:2391  668946fc         MOV dword ptr [BP + -0x4],EAX
1018:2395  660bc0           OR EAX,EAX
1018:2398  740d             JZ 0x1018:23a7
1018:239a  6a01             PUSH 0x1
1018:239c  c45efc           LES BX,[BP + -0x4]
1018:239f  06               PUSH ES
1018:23a0  50               PUSH AX
1018:23a1  26c41f           LES BX,ES:[BX]
1018:23a4  26ff1f           CALLF [BX]
LAB_1018_23a7:
1018:23a7  8e4608           MOV ES,word ptr [BP + 0x8]
1018:23aa  26c49dde02       LES BX,ES:[DI + 0x2de]
1018:23af  26c418           LES BX,ES:[BX + SI]
1018:23b2  6626ff770c       PUSH dword ptr ES:[BX + 0xc]
1018:23b7  9aa4830010       CALLF 0x1000:83a4
1018:23bc  83c404           ADD SP,0x4
LAB_1018_23bf:
1018:23bf  8e4608           MOV ES,word ptr [BP + 0x8]
1018:23c2  26c49dde02       LES BX,ES:[DI + 0x2de]
1018:23c7  26c418           LES BX,ES:[BX + SI]
1018:23ca  895ef6           MOV word ptr [BP + -0xa],BX
1018:23cd  8c46f8           MOV word ptr [BP + -0x8],ES
1018:23d0  6626837f2000     CMP dword ptr ES:[BX + 0x20],0x0
1018:23d6  740d             JZ 0x1018:23e5
1018:23d8  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1018:23dd  9aa4830010       CALLF 0x1000:83a4
1018:23e2  83c404           ADD SP,0x4
LAB_1018_23e5:
1018:23e5  8e4608           MOV ES,word ptr [BP + 0x8]
1018:23e8  26c49dde02       LES BX,ES:[DI + 0x2de]
1018:23ed  26c418           LES BX,ES:[BX + SI]
1018:23f0  66268b07         MOV EAX,dword ptr ES:[BX]
1018:23f4  668946fc         MOV dword ptr [BP + -0x4],EAX
1018:23f8  660bc0           OR EAX,EAX
1018:23fb  740d             JZ 0x1018:240a
1018:23fd  6a01             PUSH 0x1
1018:23ff  c45efc           LES BX,[BP + -0x4]
1018:2402  06               PUSH ES
1018:2403  50               PUSH AX
1018:2404  26c41f           LES BX,ES:[BX]
1018:2407  26ff1f           CALLF [BX]
LAB_1018_240a:
1018:240a  8e4608           MOV ES,word ptr [BP + 0x8]
1018:240d  26c49dde02       LES BX,ES:[DI + 0x2de]
1018:2412  6626ff30         PUSH dword ptr ES:[BX + SI]
1018:2416  9aa4830010       CALLF 0x1000:83a4
1018:241b  83c404           ADD SP,0x4
LAB_1018_241e:
1018:241e  83c604           ADD SI,0x4
1018:2421  ff46fa           INC word ptr [BP + -0x6]
1018:2424  8b46fa           MOV AX,word ptr [BP + -0x6]
1018:2427  8e4608           MOV ES,word ptr [BP + 0x8]
1018:242a  263985e202       CMP word ptr ES:[DI + 0x2e2],AX
1018:242f  0f8f84fe         JG 0x1018:22b7
LAB_1018_2433:
1018:2433  6626ffb5de02     PUSH dword ptr ES:[DI + 0x2de]
1018:2439  9aa4830010       CALLF 0x1000:83a4
1018:243e  83c404           ADD SP,0x4
1018:2441  8e4608           MOV ES,word ptr [BP + 0x8]
1018:2444  6626c785de0200000000 MOV dword ptr ES:[DI + 0x2de],0x0
LAB_1018_244e:
1018:244e  5e               POP SI
1018:244f  5f               POP DI
1018:2450  c9               LEAVE
1018:2451  ca0400           RETF 0x4

; ==== vep_FreeCompilerState ====
1018:2454  c80a0000         ENTER 0xa,0x0
1018:2458  57               PUSH DI
1018:2459  56               PUSH SI
1018:245a  8b7606           MOV SI,word ptr [BP + 0x6]
1018:245d  8e4608           MOV ES,word ptr [BP + 0x8]
1018:2460  662683bcde0200   CMP dword ptr ES:[SI + 0x2de],0x0
1018:2467  0f84ae01         JZ 0x1018:2619
1018:246b  8b7e0a           MOV DI,word ptr [BP + 0xa]
1018:246e  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:2473  8bc7             MOV AX,DI
1018:2475  c1e002           SHL AX,0x2
1018:2478  8946f6           MOV word ptr [BP + -0xa],AX
1018:247b  03d8             ADD BX,AX
1018:247d  26c41f           LES BX,ES:[BX]
1018:2480  66268b470c       MOV EAX,dword ptr ES:[BX + 0xc]
1018:2485  668946f8         MOV dword ptr [BP + -0x8],EAX
1018:2489  660bc0           OR EAX,EAX
1018:248c  0f848901         JZ 0x1018:2619
1018:2490  c45ef8           LES BX,[BP + -0x8]
1018:2493  66268b07         MOV EAX,dword ptr ES:[BX]
1018:2497  668946fc         MOV dword ptr [BP + -0x4],EAX
1018:249b  660bc0           OR EAX,EAX
1018:249e  740d             JZ 0x1018:24ad
1018:24a0  6a01             PUSH 0x1
1018:24a2  c45efc           LES BX,[BP + -0x4]
1018:24a5  06               PUSH ES
1018:24a6  50               PUSH AX
1018:24a7  26c41f           LES BX,ES:[BX]
1018:24aa  26ff1f           CALLF [BX]
LAB_1018_24ad:
1018:24ad  8e4608           MOV ES,word ptr [BP + 0x8]
1018:24b0  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:24b5  035ef6           ADD BX,word ptr [BP + -0xa]
1018:24b8  26c41f           LES BX,ES:[BX]
1018:24bb  26c45f0c         LES BX,ES:[BX + 0xc]
1018:24bf  6626c70700000000 MOV dword ptr ES:[BX],0x0
1018:24c7  8e4608           MOV ES,word ptr [BP + 0x8]
1018:24ca  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:24cf  035ef6           ADD BX,word ptr [BP + -0xa]
1018:24d2  26c41f           LES BX,ES:[BX]
1018:24d5  26c45f0c         LES BX,ES:[BX + 0xc]
1018:24d9  66268b4704       MOV EAX,dword ptr ES:[BX + 0x4]
1018:24de  668946fc         MOV dword ptr [BP + -0x4],EAX
1018:24e2  660bc0           OR EAX,EAX
1018:24e5  740d             JZ 0x1018:24f4
1018:24e7  6a01             PUSH 0x1
1018:24e9  c45efc           LES BX,[BP + -0x4]
1018:24ec  06               PUSH ES
1018:24ed  50               PUSH AX
1018:24ee  26c41f           LES BX,ES:[BX]
1018:24f1  26ff1f           CALLF [BX]
LAB_1018_24f4:
1018:24f4  8e4608           MOV ES,word ptr [BP + 0x8]
1018:24f7  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:24fc  035ef6           ADD BX,word ptr [BP + -0xa]
1018:24ff  26c41f           LES BX,ES:[BX]
1018:2502  26c45f0c         LES BX,ES:[BX + 0xc]
1018:2506  6626c7470400000000 MOV dword ptr ES:[BX + 0x4],0x0
1018:250f  8e4608           MOV ES,word ptr [BP + 0x8]
1018:2512  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:2517  035ef6           ADD BX,word ptr [BP + -0xa]
1018:251a  26c41f           LES BX,ES:[BX]
1018:251d  26c45f0c         LES BX,ES:[BX + 0xc]
1018:2521  66268b4708       MOV EAX,dword ptr ES:[BX + 0x8]
1018:2526  668946fc         MOV dword ptr [BP + -0x4],EAX
1018:252a  660bc0           OR EAX,EAX
1018:252d  740d             JZ 0x1018:253c
1018:252f  6a01             PUSH 0x1
1018:2531  c45efc           LES BX,[BP + -0x4]
1018:2534  06               PUSH ES
1018:2535  50               PUSH AX
1018:2536  26c41f           LES BX,ES:[BX]
1018:2539  26ff1f           CALLF [BX]
LAB_1018_253c:
1018:253c  8e4608           MOV ES,word ptr [BP + 0x8]
1018:253f  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:2544  035ef6           ADD BX,word ptr [BP + -0xa]
1018:2547  26c41f           LES BX,ES:[BX]
1018:254a  26c45f0c         LES BX,ES:[BX + 0xc]
1018:254e  6626c7470800000000 MOV dword ptr ES:[BX + 0x8],0x0
1018:2557  8e4608           MOV ES,word ptr [BP + 0x8]
1018:255a  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:255f  035ef6           ADD BX,word ptr [BP + -0xa]
1018:2562  26c41f           LES BX,ES:[BX]
1018:2565  26c45f0c         LES BX,ES:[BX + 0xc]
1018:2569  66268b470c       MOV EAX,dword ptr ES:[BX + 0xc]
1018:256e  668946fc         MOV dword ptr [BP + -0x4],EAX
1018:2572  660bc0           OR EAX,EAX
1018:2575  740d             JZ 0x1018:2584
1018:2577  6a01             PUSH 0x1
1018:2579  c45efc           LES BX,[BP + -0x4]
1018:257c  06               PUSH ES
1018:257d  50               PUSH AX
1018:257e  26c41f           LES BX,ES:[BX]
1018:2581  26ff1f           CALLF [BX]
LAB_1018_2584:
1018:2584  8e4608           MOV ES,word ptr [BP + 0x8]
1018:2587  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:258c  035ef6           ADD BX,word ptr [BP + -0xa]
1018:258f  26c41f           LES BX,ES:[BX]
1018:2592  26c45f0c         LES BX,ES:[BX + 0xc]
1018:2596  6626c7470c00000000 MOV dword ptr ES:[BX + 0xc],0x0
1018:259f  8e4608           MOV ES,word ptr [BP + 0x8]
1018:25a2  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:25a7  035ef6           ADD BX,word ptr [BP + -0xa]
1018:25aa  26c41f           LES BX,ES:[BX]
1018:25ad  26c45f0c         LES BX,ES:[BX + 0xc]
1018:25b1  66268b4710       MOV EAX,dword ptr ES:[BX + 0x10]
1018:25b6  668946fc         MOV dword ptr [BP + -0x4],EAX
1018:25ba  660bc0           OR EAX,EAX
1018:25bd  740d             JZ 0x1018:25cc
1018:25bf  6a01             PUSH 0x1
1018:25c1  c45efc           LES BX,[BP + -0x4]
1018:25c4  06               PUSH ES
1018:25c5  50               PUSH AX
1018:25c6  26c41f           LES BX,ES:[BX]
1018:25c9  26ff1f           CALLF [BX]
LAB_1018_25cc:
1018:25cc  8e4608           MOV ES,word ptr [BP + 0x8]
1018:25cf  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:25d4  035ef6           ADD BX,word ptr [BP + -0xa]
1018:25d7  26c41f           LES BX,ES:[BX]
1018:25da  26c45f0c         LES BX,ES:[BX + 0xc]
1018:25de  6626c7471000000000 MOV dword ptr ES:[BX + 0x10],0x0
1018:25e7  8e4608           MOV ES,word ptr [BP + 0x8]
1018:25ea  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:25ef  035ef6           ADD BX,word ptr [BP + -0xa]
1018:25f2  26c41f           LES BX,ES:[BX]
1018:25f5  6626ff770c       PUSH dword ptr ES:[BX + 0xc]
1018:25fa  9aa4830010       CALLF 0x1000:83a4
1018:25ff  83c404           ADD SP,0x4
1018:2602  8e4608           MOV ES,word ptr [BP + 0x8]
1018:2605  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:260a  035ef6           ADD BX,word ptr [BP + -0xa]
1018:260d  26c41f           LES BX,ES:[BX]
1018:2610  6626c7470c00000000 MOV dword ptr ES:[BX + 0xc],0x0
LAB_1018_2619:
1018:2619  5e               POP SI
1018:261a  5f               POP DI
1018:261b  c9               LEAVE
1018:261c  ca0600           RETF 0x6

; ==== vep_CompileNode ====
1018:2620  c81a0100         ENTER 0x11a,0x0
1018:2624  57               PUSH DI
1018:2625  56               PUSH SI
1018:2626  c746f40000       MOV word ptr [BP + -0xc],0x0
1018:262b  66ff760a         PUSH dword ptr [BP + 0xa]
1018:262f  9a6aaf1010       CALLF 0x1010:af6a
1018:2634  8946f2           MOV word ptr [BP + -0xe],AX
1018:2637  f6069b2501       TEST byte ptr [0x259b],0x1
1018:263c  751e             JNZ 0x1018:265c
1018:263e  800e9b2501       OR byte ptr [0x259b],0x1
1018:2643  682810           PUSH 0x1028
1018:2646  689400           PUSH 0x94
1018:2649  9aeeaa1010       CALLF 0x1010:aaee
1018:264e  681810           PUSH 0x1018
1018:2651  687079           PUSH 0x7970
1018:2654  9a2c3b0010       CALLF 0x1000:3b2c
1018:2659  83c404           ADD SP,0x4
LAB_1018_265c:
1018:265c  f6069b2502       TEST byte ptr [0x259b],0x2
1018:2661  751e             JNZ 0x1018:2681
1018:2663  800e9b2502       OR byte ptr [0x259b],0x2
1018:2668  682810           PUSH 0x1028
1018:266b  68a000           PUSH 0xa0
1018:266e  9aeeaa1010       CALLF 0x1010:aaee
1018:2673  681810           PUSH 0x1018
1018:2676  686479           PUSH 0x7964
1018:2679  9a2c3b0010       CALLF 0x1000:3b2c
1018:267e  83c404           ADD SP,0x4
LAB_1018_2681:
1018:2681  f6069b2504       TEST byte ptr [0x259b],0x4
1018:2686  751e             JNZ 0x1018:26a6
1018:2688  800e9b2504       OR byte ptr [0x259b],0x4
1018:268d  682810           PUSH 0x1028
1018:2690  68ac00           PUSH 0xac
1018:2693  9aeeaa1010       CALLF 0x1010:aaee
1018:2698  681810           PUSH 0x1018
1018:269b  685879           PUSH 0x7958
1018:269e  9a2c3b0010       CALLF 0x1000:3b2c
1018:26a3  83c404           ADD SP,0x4
LAB_1018_26a6:
1018:26a6  f6069b2508       TEST byte ptr [0x259b],0x8
1018:26ab  751e             JNZ 0x1018:26cb
1018:26ad  800e9b2508       OR byte ptr [0x259b],0x8
1018:26b2  682810           PUSH 0x1028
1018:26b5  68b800           PUSH 0xb8
1018:26b8  9aeeaa1010       CALLF 0x1010:aaee
1018:26bd  681810           PUSH 0x1018
1018:26c0  684c79           PUSH 0x794c
1018:26c3  9a2c3b0010       CALLF 0x1000:3b2c
1018:26c8  83c404           ADD SP,0x4
LAB_1018_26cb:
1018:26cb  6a0e             PUSH 0xe
1018:26cd  9a76830010       CALLF 0x1000:8376
1018:26d2  83c402           ADD SP,0x2
1018:26d5  8946fc           MOV word ptr [BP + -0x4],AX
1018:26d8  8956fe           MOV word ptr [BP + -0x2],DX
1018:26db  0bd0             OR DX,AX
1018:26dd  740b             JZ 0x1018:26ea
1018:26df  ff76fe           PUSH word ptr [BP + -0x2]
1018:26e2  50               PUSH AX
1018:26e3  9af8d11010       CALLF 0x1010:d1f8
1018:26e8  eb03             JMP 0x1018:26ed
LAB_1018_26ea:
1018:26ea  33c0             XOR AX,AX
1018:26ec  99               CWD
LAB_1018_26ed:
1018:26ed  8bf8             MOV DI,AX
1018:26ef  8956fa           MOV word ptr [BP + -0x6],DX
1018:26f2  837ef200         CMP word ptr [BP + -0xe],0x0
1018:26f6  0f84c301         JZ 0x1018:28bd
1018:26fa  b8ac00           MOV AX,0xac
1018:26fd  b92810           MOV CX,0x1028
1018:2700  8986eefe         MOV word ptr [BP + 0xfeee],AX
1018:2704  898ef0fe         MOV word ptr [BP + 0xfef0],CX
1018:2708  b8a000           MOV AX,0xa0
1018:270b  b92810           MOV CX,0x1028
1018:270e  8986eafe         MOV word ptr [BP + 0xfeea],AX
1018:2712  898eecfe         MOV word ptr [BP + 0xfeec],CX
1018:2716  b8b800           MOV AX,0xb8
1018:2719  b92810           MOV CX,0x1028
1018:271c  8986e6fe         MOV word ptr [BP + 0xfee6],AX
1018:2720  898ee8fe         MOV word ptr [BP + 0xfee8],CX
1018:2724  8b7606           MOV SI,word ptr [BP + 0x6]
LAB_1018_2727:
1018:2727  66ff760a         PUSH dword ptr [BP + 0xa]
1018:272b  8d46f4           LEA AX,[BP + -0xc]
1018:272e  16               PUSH SS
1018:272f  50               PUSH AX
1018:2730  66ffb6eefe       PUSH dword ptr [BP + 0xfeee]
1018:2735  66ffb6eafe       PUSH dword ptr [BP + 0xfeea]
1018:273a  66ffb6e6fe       PUSH dword ptr [BP + 0xfee6]
1018:273f  ff7608           PUSH word ptr [BP + 0x8]
1018:2742  56               PUSH SI
1018:2743  9ac2e51010       CALLF 0x1010:e5c2
1018:2748  8946fe           MOV word ptr [BP + -0x2],AX
1018:274b  0bc0             OR AX,AX
1018:274d  0f845601         JZ 0x1018:28a7
1018:2751  688100           PUSH 0x81
1018:2754  ff76fa           PUSH word ptr [BP + -0x6]
1018:2757  57               PUSH DI
1018:2758  9a32d41010       CALLF 0x1010:d432
1018:275d  ff76fe           PUSH word ptr [BP + -0x2]
1018:2760  ff76fa           PUSH word ptr [BP + -0x6]
1018:2763  57               PUSH DI
1018:2764  9a6ed31010       CALLF 0x1010:d36e
1018:2769  ff76fa           PUSH word ptr [BP + -0x6]
1018:276c  57               PUSH DI
1018:276d  66ffb6eefe       PUSH dword ptr [BP + 0xfeee]
1018:2772  688200           PUSH 0x82
1018:2775  ff7608           PUSH word ptr [BP + 0x8]
1018:2778  56               PUSH SI
1018:2779  9ac8281810       CALLF 0x1018:28c8
1018:277e  ff76fa           PUSH word ptr [BP + -0x6]
1018:2781  57               PUSH DI
1018:2782  66ffb6eafe       PUSH dword ptr [BP + 0xfeea]
1018:2787  688500           PUSH 0x85
1018:278a  ff7608           PUSH word ptr [BP + 0x8]
1018:278d  56               PUSH SI
1018:278e  9ac8281810       CALLF 0x1018:28c8
1018:2793  66ffb6e6fe       PUSH dword ptr [BP + 0xfee6]
1018:2798  9a6aaf1010       CALLF 0x1010:af6a
1018:279d  0bc0             OR AX,AX
1018:279f  0f840401         JZ 0x1018:28a7
1018:27a3  688600           PUSH 0x86
1018:27a6  ff76fa           PUSH word ptr [BP + -0x6]
1018:27a9  57               PUSH DI
1018:27aa  9a32d41010       CALLF 0x1010:d432
1018:27af  8e4608           MOV ES,word ptr [BP + 0x8]
1018:27b2  662683bcde0200   CMP dword ptr ES:[SI + 0x2de],0x0
1018:27b9  745f             JZ 0x1018:281a
1018:27bb  c746fe0000       MOV word ptr [BP + -0x2],0x0
1018:27c0  268b8ce202       MOV CX,word ptr ES:[SI + 0x2e2]
1018:27c5  49               DEC CX
1018:27c6  7852             JS 0x1018:281a
1018:27c8  897ef8           MOV word ptr [BP + -0x8],DI
1018:27cb  894efc           MOV word ptr [BP + -0x4],CX
1018:27ce  8bf9             MOV DI,CX
LAB_1018_27d0:
1018:27d0  8b46fe           MOV AX,word ptr [BP + -0x2]
1018:27d3  03c7             ADD AX,DI
1018:27d5  d1f8             SAR AX,0x1
1018:27d7  8946f6           MOV word ptr [BP + -0xa],AX
1018:27da  66ffb6e6fe       PUSH dword ptr [BP + 0xfee6]
1018:27df  c1e002           SHL AX,0x2
1018:27e2  c45e06           LES BX,[BP + 0x6]
1018:27e5  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:27ea  03d8             ADD BX,AX
1018:27ec  26c41f           LES BX,ES:[BX]
1018:27ef  6626ff37         PUSH dword ptr ES:[BX]
1018:27f3  9a18b11010       CALLF 0x1010:b118
1018:27f8  8bf0             MOV SI,AX
1018:27fa  0bf0             OR SI,AX
1018:27fc  743c             JZ 0x1018:283a
1018:27fe  0bf6             OR SI,SI
1018:2800  7e06             JLE 0x1018:2808
1018:2802  8b7ef6           MOV DI,word ptr [BP + -0xa]
1018:2805  4f               DEC DI
1018:2806  eb07             JMP 0x1018:280f
LAB_1018_2808:
1018:2808  8b46f6           MOV AX,word ptr [BP + -0xa]
1018:280b  40               INC AX
1018:280c  8946fe           MOV word ptr [BP + -0x2],AX
LAB_1018_280f:
1018:280f  397efe           CMP word ptr [BP + -0x2],DI
1018:2812  7ebc             JLE 0x1018:27d0
1018:2814  8b7606           MOV SI,word ptr [BP + 0x6]
1018:2817  8b7ef8           MOV DI,word ptr [BP + -0x8]
LAB_1018_281a:
1018:281a  8e4608           MOV ES,word ptr [BP + 0x8]
1018:281d  268b84e202       MOV AX,word ptr ES:[SI + 0x2e2]
1018:2822  40               INC AX
1018:2823  8946f6           MOV word ptr [BP + -0xa],AX
1018:2826  33c9             XOR CX,CX
LAB_1018_2828:
1018:2828  0bc9             OR CX,CX
1018:282a  741a             JZ 0x1018:2846
1018:282c  ff76f6           PUSH word ptr [BP + -0xa]
1018:282f  ff76fa           PUSH word ptr [BP + -0x6]
1018:2832  57               PUSH DI
1018:2833  9a6ed31010       CALLF 0x1010:d36e
1018:2838  eb6d             JMP 0x1018:28a7
LAB_1018_283a:
1018:283a  b90100           MOV CX,0x1
1018:283d  8b7606           MOV SI,word ptr [BP + 0x6]
1018:2840  8b7ef8           MOV DI,word ptr [BP + -0x8]
1018:2843  ebe3             JMP 0x1018:2828
LAB_1018_2846:
1018:2846  8e4608           MOV ES,word ptr [BP + 0x8]
1018:2849  268b84e202       MOV AX,word ptr ES:[SI + 0x2e2]
1018:284e  40               INC AX
1018:284f  50               PUSH AX
1018:2850  ff76fa           PUSH word ptr [BP + -0x6]
1018:2853  57               PUSH DI
1018:2854  9a6ed31010       CALLF 0x1010:d36e
1018:2859  66ffb6e6fe       PUSH dword ptr [BP + 0xfee6]
1018:285e  9a58af1010       CALLF 0x1010:af58
1018:2863  52               PUSH DX
1018:2864  50               PUSH AX
1018:2865  681810           PUSH 0x1018
1018:2868  68147e           PUSH 0x7e14
1018:286b  8d86f2fe         LEA AX,[BP + 0xfef2]
1018:286f  16               PUSH SS
1018:2870  50               PUSH AX
1018:2871  9ac6070010       CALLF 0x1000:07c6
1018:2876  83c40c           ADD SP,0xc
1018:2879  8e4608           MOV ES,word ptr [BP + 0x8]
1018:287c  662683bcb20000   CMP dword ptr ES:[SI + 0xb2],0x0
1018:2883  7422             JZ 0x1018:28a7
1018:2885  662683bcb60000   CMP dword ptr ES:[SI + 0xb6],0x0
1018:288c  7419             JZ 0x1018:28a7
1018:288e  6626ffb4b600     PUSH dword ptr ES:[SI + 0xb6]
1018:2894  6a04             PUSH 0x4
1018:2896  8d86f2fe         LEA AX,[BP + 0xfef2]
1018:289a  16               PUSH SS
1018:289b  50               PUSH AX
1018:289c  6626ffb4b200     PUSH dword ptr ES:[SI + 0xb2]
1018:28a2  9ac6aa1010       CALLF 0x1010:aac6
LAB_1018_28a7:
1018:28a7  688800           PUSH 0x88
1018:28aa  ff76fa           PUSH word ptr [BP + -0x6]
1018:28ad  57               PUSH DI
1018:28ae  9a32d41010       CALLF 0x1010:d432
1018:28b3  8b46f4           MOV AX,word ptr [BP + -0xc]
1018:28b6  3946f2           CMP word ptr [BP + -0xe],AX
1018:28b9  0f8f6afe         JG 0x1018:2727
LAB_1018_28bd:
1018:28bd  8bc7             MOV AX,DI
1018:28bf  8b56fa           MOV DX,word ptr [BP + -0x6]
1018:28c2  5e               POP SI
1018:28c3  5f               POP DI
1018:28c4  c9               LEAVE
1018:28c5  ca0800           RETF 0x8

; ==== vep_CompileStatement ====
1018:28c8  c8140000         ENTER 0x14,0x0
1018:28cc  57               PUSH DI
1018:28cd  56               PUSH SI
1018:28ce  f6069c2501       TEST byte ptr [0x259c],0x1
1018:28d3  751e             JNZ 0x1018:28f3
1018:28d5  800e9c2501       OR byte ptr [0x259c],0x1
1018:28da  682810           PUSH 0x1028
1018:28dd  68c400           PUSH 0xc4
1018:28e0  9aeeaa1010       CALLF 0x1010:aaee
1018:28e5  681810           PUSH 0x1018
1018:28e8  684079           PUSH 0x7940
1018:28eb  9a2c3b0010       CALLF 0x1000:3b2c
1018:28f0  83c404           ADD SP,0x4
LAB_1018_28f3:
1018:28f3  66ff760c         PUSH dword ptr [BP + 0xc]
1018:28f7  9a6aaf1010       CALLF 0x1010:af6a
1018:28fc  0bc0             OR AX,AX
1018:28fe  0f841e02         JZ 0x1018:2b20
1018:2902  807e0a00         CMP byte ptr [BP + 0xa],0x0
1018:2906  740d             JZ 0x1018:2915
1018:2908  8a460a           MOV AL,byte ptr [BP + 0xa]
1018:290b  50               PUSH AX
1018:290c  66ff7610         PUSH dword ptr [BP + 0x10]
1018:2910  9a32d41010       CALLF 0x1010:d432
LAB_1018_2915:
1018:2915  c746f80000       MOV word ptr [BP + -0x8],0x0
1018:291a  b8c400           MOV AX,0xc4
1018:291d  b92810           MOV CX,0x1028
1018:2920  8946ec           MOV word ptr [BP + -0x14],AX
1018:2923  894eee           MOV word ptr [BP + -0x12],CX
1018:2926  8b4606           MOV AX,word ptr [BP + 0x6]
1018:2929  05de02           ADD AX,0x2de
LAB_1018_292c:
1018:292c  33f6             XOR SI,SI
1018:292e  c646fb00         MOV byte ptr [BP + -0x5],0x0
1018:2932  8976fc           MOV word ptr [BP + -0x4],SI
1018:2935  eb11             JMP 0x1018:2948
LAB_1018_2938:
1018:2938  8a46ff           MOV AL,byte ptr [BP + -0x1]
1018:293b  98               CBW
1018:293c  8bd8             MOV BX,AX
1018:293e  f687870a08       TEST byte ptr [BX + 0xa87],0x8
1018:2943  7416             JZ 0x1018:295b
1018:2945  ff46f8           INC word ptr [BP + -0x8]
LAB_1018_2948:
1018:2948  ff76f8           PUSH word ptr [BP + -0x8]
1018:294b  66ff760c         PUSH dword ptr [BP + 0xc]
1018:294f  9a20af1010       CALLF 0x1010:af20
1018:2954  8846ff           MOV byte ptr [BP + -0x1],AL
1018:2957  0ac0             OR AL,AL
1018:2959  75dd             JNZ 0x1018:2938
LAB_1018_295b:
1018:295b  807eff28         CMP byte ptr [BP + -0x1],0x28
1018:295f  7417             JZ 0x1018:2978
1018:2961  807eff29         CMP byte ptr [BP + -0x1],0x29
1018:2965  7411             JZ 0x1018:2978
1018:2967  807eff5b         CMP byte ptr [BP + -0x1],0x5b
1018:296b  740b             JZ 0x1018:2978
1018:296d  807eff5d         CMP byte ptr [BP + -0x1],0x5d
1018:2971  7405             JZ 0x1018:2978
1018:2973  33d2             XOR DX,DX
1018:2975  eb04             JMP 0x1018:297b
LAB_1018_2978:
1018:2978  ba0100           MOV DX,0x1
LAB_1018_297b:
1018:297b  0bd2             OR DX,DX
1018:297d  740c             JZ 0x1018:298b
1018:297f  8a46ff           MOV AL,byte ptr [BP + -0x1]
1018:2982  8846fb           MOV byte ptr [BP + -0x5],AL
1018:2985  ff46f8           INC word ptr [BP + -0x8]
1018:2988  be0100           MOV SI,0x1
LAB_1018_298b:
1018:298b  0bf6             OR SI,SI
1018:298d  7431             JZ 0x1018:29c0
1018:298f  8b7e10           MOV DI,word ptr [BP + 0x10]
1018:2992  688900           PUSH 0x89
1018:2995  ff7612           PUSH word ptr [BP + 0x12]
1018:2998  57               PUSH DI
1018:2999  9a32d41010       CALLF 0x1010:d432
1018:299e  8a46fb           MOV AL,byte ptr [BP + -0x5]
1018:29a1  0c80             OR AL,0x80
1018:29a3  8846ff           MOV byte ptr [BP + -0x1],AL
1018:29a6  50               PUSH AX
1018:29a7  ff7612           PUSH word ptr [BP + 0x12]
1018:29aa  57               PUSH DI
1018:29ab  9a32d41010       CALLF 0x1010:d432
LAB_1018_29b0:
1018:29b0  8a46ff           MOV AL,byte ptr [BP + -0x1]
1018:29b3  50               PUSH AX
1018:29b4  ff7612           PUSH word ptr [BP + 0x12]
1018:29b7  57               PUSH DI
1018:29b8  9a32d41010       CALLF 0x1010:d432
1018:29bd  e95001           JMP 0x1018:2b10
LAB_1018_29c0:
1018:29c0  8b7e10           MOV DI,word ptr [BP + 0x10]
1018:29c3  66ff760c         PUSH dword ptr [BP + 0xc]
1018:29c7  8d46f8           LEA AX,[BP + -0x8]
1018:29ca  16               PUSH SS
1018:29cb  50               PUSH AX
1018:29cc  8d46fb           LEA AX,[BP + -0x5]
1018:29cf  16               PUSH SS
1018:29d0  50               PUSH AX
1018:29d1  8d46f4           LEA AX,[BP + -0xc]
1018:29d4  16               PUSH SS
1018:29d5  50               PUSH AX
1018:29d6  8d46f2           LEA AX,[BP + -0xe]
1018:29d9  16               PUSH SS
1018:29da  50               PUSH AX
1018:29db  8d46f0           LEA AX,[BP + -0x10]
1018:29de  16               PUSH SS
1018:29df  50               PUSH AX
1018:29e0  66ff7606         PUSH dword ptr [BP + 0x6]
1018:29e4  9a2ee31010       CALLF 0x1010:e32e
1018:29e9  0bc0             OR AX,AX
1018:29eb  743f             JZ 0x1018:2a2c
1018:29ed  688700           PUSH 0x87
1018:29f0  ff7612           PUSH word ptr [BP + 0x12]
1018:29f3  57               PUSH DI
1018:29f4  9a32d41010       CALLF 0x1010:d432
1018:29f9  8a46fb           MOV AL,byte ptr [BP + -0x5]
1018:29fc  0c80             OR AL,0x80
1018:29fe  50               PUSH AX
1018:29ff  ff7612           PUSH word ptr [BP + 0x12]
1018:2a02  57               PUSH DI
1018:2a03  9a32d41010       CALLF 0x1010:d432
1018:2a08  c646ff80         MOV byte ptr [BP + -0x1],0x80
1018:2a0c  837ef200         CMP word ptr [BP + -0xe],0x0
1018:2a10  7404             JZ 0x1018:2a16
1018:2a12  c646ff81         MOV byte ptr [BP + -0x1],0x81
LAB_1018_2a16:
1018:2a16  837ef400         CMP word ptr [BP + -0xc],0x0
1018:2a1a  7404             JZ 0x1018:2a20
1018:2a1c  804eff04         OR byte ptr [BP + -0x1],0x4
LAB_1018_2a20:
1018:2a20  837ef000         CMP word ptr [BP + -0x10],0x0
1018:2a24  748a             JZ 0x1018:29b0
1018:2a26  804eff02         OR byte ptr [BP + -0x1],0x2
1018:2a2a  eb84             JMP 0x1018:29b0
LAB_1018_2a2c:
1018:2a2c  66ff760c         PUSH dword ptr [BP + 0xc]
1018:2a30  8d46f8           LEA AX,[BP + -0x8]
1018:2a33  16               PUSH SS
1018:2a34  50               PUSH AX
1018:2a35  66ff76ec         PUSH dword ptr [BP + -0x14]
1018:2a39  66ff7606         PUSH dword ptr [BP + 0x6]
1018:2a3d  9a68e21010       CALLF 0x1010:e268
1018:2a42  0bc0             OR AX,AX
1018:2a44  0f849200         JZ 0x1018:2ada
1018:2a48  8b5e06           MOV BX,word ptr [BP + 0x6]
1018:2a4b  8e4608           MOV ES,word ptr [BP + 0x8]
1018:2a4e  662683bfde0200   CMP dword ptr ES:[BX + 0x2de],0x0
1018:2a55  7458             JZ 0x1018:2aaf
1018:2a57  c746fe0000       MOV word ptr [BP + -0x2],0x0
1018:2a5c  268b8fe202       MOV CX,word ptr ES:[BX + 0x2e2]
1018:2a61  49               DEC CX
1018:2a62  784b             JS 0x1018:2aaf
1018:2a64  894efc           MOV word ptr [BP + -0x4],CX
1018:2a67  8bf9             MOV DI,CX
LAB_1018_2a69:
1018:2a69  8b46fe           MOV AX,word ptr [BP + -0x2]
1018:2a6c  03c7             ADD AX,DI
1018:2a6e  d1f8             SAR AX,0x1
1018:2a70  8946f6           MOV word ptr [BP + -0xa],AX
1018:2a73  66ff76ec         PUSH dword ptr [BP + -0x14]
1018:2a77  c1e002           SHL AX,0x2
1018:2a7a  c45e06           LES BX,[BP + 0x6]
1018:2a7d  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:2a82  03d8             ADD BX,AX
1018:2a84  26c41f           LES BX,ES:[BX]
1018:2a87  6626ff37         PUSH dword ptr ES:[BX]
1018:2a8b  9a18b11010       CALLF 0x1010:b118
1018:2a90  8bf0             MOV SI,AX
1018:2a92  0bf0             OR SI,AX
1018:2a94  743c             JZ 0x1018:2ad2
1018:2a96  0bf6             OR SI,SI
1018:2a98  7e06             JLE 0x1018:2aa0
1018:2a9a  8b7ef6           MOV DI,word ptr [BP + -0xa]
1018:2a9d  4f               DEC DI
1018:2a9e  eb07             JMP 0x1018:2aa7
LAB_1018_2aa0:
1018:2aa0  8b46f6           MOV AX,word ptr [BP + -0xa]
1018:2aa3  40               INC AX
1018:2aa4  8946fe           MOV word ptr [BP + -0x2],AX
LAB_1018_2aa7:
1018:2aa7  397efe           CMP word ptr [BP + -0x2],DI
1018:2aaa  7ebd             JLE 0x1018:2a69
1018:2aac  8b7e10           MOV DI,word ptr [BP + 0x10]
LAB_1018_2aaf:
1018:2aaf  c45e06           LES BX,[BP + 0x6]
1018:2ab2  268b87e202       MOV AX,word ptr ES:[BX + 0x2e2]
1018:2ab7  40               INC AX
1018:2ab8  8946f6           MOV word ptr [BP + -0xa],AX
1018:2abb  33db             XOR BX,BX
LAB_1018_2abd:
1018:2abd  0bdb             OR BX,BX
1018:2abf  744f             JZ 0x1018:2b10
1018:2ac1  688300           PUSH 0x83
1018:2ac4  ff7612           PUSH word ptr [BP + 0x12]
1018:2ac7  57               PUSH DI
1018:2ac8  9a32d41010       CALLF 0x1010:d432
1018:2acd  ff76f6           PUSH word ptr [BP + -0xa]
1018:2ad0  eb35             JMP 0x1018:2b07
LAB_1018_2ad2:
1018:2ad2  bb0100           MOV BX,0x1
1018:2ad5  8b7e10           MOV DI,word ptr [BP + 0x10]
1018:2ad8  ebe3             JMP 0x1018:2abd
LAB_1018_2ada:
1018:2ada  66ff76ec         PUSH dword ptr [BP + -0x14]
1018:2ade  9a6aaf1010       CALLF 0x1010:af6a
1018:2ae3  0bc0             OR AX,AX
1018:2ae5  7429             JZ 0x1018:2b10
1018:2ae7  688400           PUSH 0x84
1018:2aea  ff7612           PUSH word ptr [BP + 0x12]
1018:2aed  57               PUSH DI
1018:2aee  9a32d41010       CALLF 0x1010:d432
1018:2af3  66ff76ec         PUSH dword ptr [BP + -0x14]
1018:2af7  9a58af1010       CALLF 0x1010:af58
1018:2afc  52               PUSH DX
1018:2afd  50               PUSH AX
1018:2afe  9abe060010       CALLF 0x1000:06be
1018:2b03  83c404           ADD SP,0x4
1018:2b06  50               PUSH AX
LAB_1018_2b07:
1018:2b07  ff7612           PUSH word ptr [BP + 0x12]
1018:2b0a  57               PUSH DI
1018:2b0b  9a6ed31010       CALLF 0x1010:d36e
LAB_1018_2b10:
1018:2b10  66ff760c         PUSH dword ptr [BP + 0xc]
1018:2b14  9a6aaf1010       CALLF 0x1010:af6a
1018:2b19  3b46f8           CMP AX,word ptr [BP + -0x8]
1018:2b1c  0f8f0cfe         JG 0x1018:292c
LAB_1018_2b20:
1018:2b20  5e               POP SI
1018:2b21  5f               POP DI
1018:2b22  c9               LEAVE
1018:2b23  ca0e00           RETF 0xe

; ==== vet_FindNode ====
1018:2b26  c8080000         ENTER 0x8,0x0
1018:2b2a  57               PUSH DI
1018:2b2b  56               PUSH SI
1018:2b2c  c45e06           LES BX,[BP + 0x6]
1018:2b2f  662683bfde0200   CMP dword ptr ES:[BX + 0x2de],0x0
1018:2b36  0f848a00         JZ 0x1018:2bc4
1018:2b3a  c746fe0000       MOV word ptr [BP + -0x2],0x0
1018:2b3f  268b8fe202       MOV CX,word ptr ES:[BX + 0x2e2]
1018:2b44  49               DEC CX
1018:2b45  787d             JS 0x1018:2bc4
1018:2b47  894efc           MOV word ptr [BP + -0x4],CX
1018:2b4a  8b760a           MOV SI,word ptr [BP + 0xa]
LAB_1018_2b4d:
1018:2b4d  8b46fe           MOV AX,word ptr [BP + -0x2]
1018:2b50  0346fc           ADD AX,word ptr [BP + -0x4]
1018:2b53  d1f8             SAR AX,0x1
1018:2b55  8e460c           MOV ES,word ptr [BP + 0xc]
1018:2b58  268904           MOV word ptr ES:[SI],AX
1018:2b5b  66ff760e         PUSH dword ptr [BP + 0xe]
1018:2b5f  8e460c           MOV ES,word ptr [BP + 0xc]
1018:2b62  8cc0             MOV AX,ES
1018:2b64  c45e06           LES BX,[BP + 0x6]
1018:2b67  50               PUSH AX
1018:2b68  8d87de02         LEA AX,[BX + 0x2de]
1018:2b6c  8946f8           MOV word ptr [BP + -0x8],AX
1018:2b6f  58               POP AX
1018:2b70  8b5ef8           MOV BX,word ptr [BP + -0x8]
1018:2b73  268b0f           MOV CX,word ptr ES:[BX]
1018:2b76  268b5702         MOV DX,word ptr ES:[BX + 0x2]
1018:2b7a  8ec0             MOV ES,AX
1018:2b7c  268b1c           MOV BX,word ptr ES:[SI]
1018:2b7f  c1e302           SHL BX,0x2
1018:2b82  8ec2             MOV ES,DX
1018:2b84  03d9             ADD BX,CX
1018:2b86  26c41f           LES BX,ES:[BX]
1018:2b89  6626ff37         PUSH dword ptr ES:[BX]
1018:2b8d  9a18b11010       CALLF 0x1010:b118
1018:2b92  8bf8             MOV DI,AX
1018:2b94  0bf8             OR DI,AX
1018:2b96  7422             JZ 0x1018:2bba
1018:2b98  8e460c           MOV ES,word ptr [BP + 0xc]
1018:2b9b  0bff             OR DI,DI
1018:2b9d  7e09             JLE 0x1018:2ba8
1018:2b9f  268b04           MOV AX,word ptr ES:[SI]
1018:2ba2  48               DEC AX
1018:2ba3  8946fc           MOV word ptr [BP + -0x4],AX
1018:2ba6  eb07             JMP 0x1018:2baf
LAB_1018_2ba8:
1018:2ba8  268b04           MOV AX,word ptr ES:[SI]
1018:2bab  40               INC AX
1018:2bac  8946fe           MOV word ptr [BP + -0x2],AX
LAB_1018_2baf:
1018:2baf  8b46fc           MOV AX,word ptr [BP + -0x4]
1018:2bb2  3946fe           CMP word ptr [BP + -0x2],AX
1018:2bb5  7e96             JLE 0x1018:2b4d
1018:2bb7  eb0b             JMP 0x1018:2bc4
LAB_1018_2bba:
1018:2bba  b80100           MOV AX,0x1
1018:2bbd  5e               POP SI
1018:2bbe  5f               POP DI
1018:2bbf  c9               LEAVE
1018:2bc0  ca0c00           RETF 0xc
LAB_1018_2bc4:
1018:2bc4  c45e06           LES BX,[BP + 0x6]
1018:2bc7  268b87e202       MOV AX,word ptr ES:[BX + 0x2e2]
1018:2bcc  40               INC AX
1018:2bcd  c45e0a           LES BX,[BP + 0xa]
1018:2bd0  268907           MOV word ptr ES:[BX],AX
1018:2bd3  33c0             XOR AX,AX
1018:2bd5  5e               POP SI
1018:2bd6  5f               POP DI
1018:2bd7  c9               LEAVE
1018:2bd8  ca0c00           RETF 0xc

; ==== vet_WriteCompiled ====
1018:2bdc  c8080000         ENTER 0x8,0x0
1018:2be0  57               PUSH DI
1018:2be1  56               PUSH SI
1018:2be2  8b760a           MOV SI,word ptr [BP + 0xa]
1018:2be5  8b7e06           MOV DI,word ptr [BP + 0x6]
1018:2be8  c746fc0000       MOV word ptr [BP + -0x4],0x0
1018:2bed  8bc7             MOV AX,DI
1018:2bef  8b5608           MOV DX,word ptr [BP + 0x8]
1018:2bf2  05c401           ADD AX,0x1c4
1018:2bf5  52               PUSH DX
1018:2bf6  50               PUSH AX
1018:2bf7  6a02             PUSH 0x2
1018:2bf9  ff760c           PUSH word ptr [BP + 0xc]
1018:2bfc  56               PUSH SI
1018:2bfd  9a461a0010       CALLF 0x1000:1a46
1018:2c02  8bc7             MOV AX,DI
1018:2c04  8b5608           MOV DX,word ptr [BP + 0x8]
1018:2c07  05e202           ADD AX,0x2e2
1018:2c0a  52               PUSH DX
1018:2c0b  50               PUSH AX
1018:2c0c  6a02             PUSH 0x2
1018:2c0e  ff760c           PUSH word ptr [BP + 0xc]
1018:2c11  56               PUSH SI
1018:2c12  9a461a0010       CALLF 0x1000:1a46
1018:2c17  8bc7             MOV AX,DI
1018:2c19  8b5608           MOV DX,word ptr [BP + 0x8]
1018:2c1c  05e402           ADD AX,0x2e4
1018:2c1f  52               PUSH DX
1018:2c20  50               PUSH AX
1018:2c21  6a02             PUSH 0x2
1018:2c23  ff760c           PUSH word ptr [BP + 0xc]
1018:2c26  56               PUSH SI
1018:2c27  9a461a0010       CALLF 0x1000:1a46
1018:2c2c  8e4608           MOV ES,word ptr [BP + 0x8]
1018:2c2f  662683bdde0200   CMP dword ptr ES:[DI + 0x2de],0x0
1018:2c36  0f841502         JZ 0x1018:2e4f
1018:2c3a  2683bde20200     CMP word ptr ES:[DI + 0x2e2],0x0
1018:2c40  0f8e0b02         JLE 0x1018:2e4f
1018:2c44  33d2             XOR DX,DX
1018:2c46  8bf2             MOV SI,DX
LAB_1018_2c48:
1018:2c48  26c49dde02       LES BX,ES:[DI + 0x2de]
1018:2c4d  66268b00         MOV EAX,dword ptr ES:[BX + SI]
1018:2c51  668946f8         MOV dword ptr [BP + -0x8],EAX
1018:2c55  660bc0           OR EAX,EAX
1018:2c58  0f84de01         JZ 0x1018:2e3a
1018:2c5c  66ff760a         PUSH dword ptr [BP + 0xa]
1018:2c60  6a01             PUSH 0x1
1018:2c62  c45ef8           LES BX,[BP + -0x8]
1018:2c65  6626ff37         PUSH dword ptr ES:[BX]
1018:2c69  9ac2b61010       CALLF 0x1010:b6c2
1018:2c6e  8e4608           MOV ES,word ptr [BP + 0x8]
1018:2c71  26c49dde02       LES BX,ES:[DI + 0x2de]
1018:2c76  66268b00         MOV EAX,dword ptr ES:[BX + SI]
1018:2c7a  050600           ADD AX,0x6
1018:2c7d  6650             PUSH EAX
1018:2c7f  6a02             PUSH 0x2
1018:2c81  66ff760a         PUSH dword ptr [BP + 0xa]
1018:2c85  9a461a0010       CALLF 0x1000:1a46
1018:2c8a  8e4608           MOV ES,word ptr [BP + 0x8]
1018:2c8d  26c49dde02       LES BX,ES:[DI + 0x2de]
1018:2c92  66268b00         MOV EAX,dword ptr ES:[BX + SI]
1018:2c96  050800           ADD AX,0x8
1018:2c99  6650             PUSH EAX
1018:2c9b  6a02             PUSH 0x2
1018:2c9d  66ff760a         PUSH dword ptr [BP + 0xa]
1018:2ca1  9a461a0010       CALLF 0x1000:1a46
1018:2ca6  8e4608           MOV ES,word ptr [BP + 0x8]
1018:2ca9  26c49dde02       LES BX,ES:[DI + 0x2de]
1018:2cae  66268b00         MOV EAX,dword ptr ES:[BX + SI]
1018:2cb2  050a00           ADD AX,0xa
1018:2cb5  6650             PUSH EAX
1018:2cb7  6a02             PUSH 0x2
1018:2cb9  66ff760a         PUSH dword ptr [BP + 0xa]
1018:2cbd  9a461a0010       CALLF 0x1000:1a46
1018:2cc2  8e4608           MOV ES,word ptr [BP + 0x8]
1018:2cc5  26c49dde02       LES BX,ES:[DI + 0x2de]
1018:2cca  66268b00         MOV EAX,dword ptr ES:[BX + SI]
1018:2cce  050400           ADD AX,0x4
1018:2cd1  6650             PUSH EAX
1018:2cd3  6a02             PUSH 0x2
1018:2cd5  66ff760a         PUSH dword ptr [BP + 0xa]
1018:2cd9  9a461a0010       CALLF 0x1000:1a46
1018:2cde  8e4608           MOV ES,word ptr [BP + 0x8]
1018:2ce1  26c49dde02       LES BX,ES:[DI + 0x2de]
1018:2ce6  26c418           LES BX,ES:[BX + SI]
1018:2ce9  895ef8           MOV word ptr [BP + -0x8],BX
1018:2cec  8c46fa           MOV word ptr [BP + -0x6],ES
1018:2cef  26837f0a00       CMP word ptr ES:[BX + 0xa],0x0
1018:2cf4  7e15             JLE 0x1018:2d0b
1018:2cf6  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1018:2cfb  268b470a         MOV AX,word ptr ES:[BX + 0xa]
1018:2cff  03c0             ADD AX,AX
1018:2d01  50               PUSH AX
1018:2d02  66ff760a         PUSH dword ptr [BP + 0xa]
1018:2d06  9a461a0010       CALLF 0x1000:1a46
LAB_1018_2d0b:
1018:2d0b  8e4608           MOV ES,word ptr [BP + 0x8]
1018:2d0e  26c49dde02       LES BX,ES:[DI + 0x2de]
1018:2d13  26c418           LES BX,ES:[BX + SI]
1018:2d16  895ef8           MOV word ptr [BP + -0x8],BX
1018:2d19  8c46fa           MOV word ptr [BP + -0x6],ES
1018:2d1c  26837f0401       CMP word ptr ES:[BX + 0x4],0x1
1018:2d21  0f851501         JNZ 0x1018:2e3a
1018:2d25  6626837f0c00     CMP dword ptr ES:[BX + 0xc],0x0
1018:2d2b  0f840b01         JZ 0x1018:2e3a
1018:2d2f  66ff760a         PUSH dword ptr [BP + 0xa]
1018:2d33  6a01             PUSH 0x1
1018:2d35  26c45f0c         LES BX,ES:[BX + 0xc]
1018:2d39  6626ff37         PUSH dword ptr ES:[BX]
1018:2d3d  9ac2b61010       CALLF 0x1010:b6c2
1018:2d42  66ff760a         PUSH dword ptr [BP + 0xa]
1018:2d46  8e4608           MOV ES,word ptr [BP + 0x8]
1018:2d49  26c49dde02       LES BX,ES:[DI + 0x2de]
1018:2d4e  26c418           LES BX,ES:[BX + SI]
1018:2d51  26c45f0c         LES BX,ES:[BX + 0xc]
1018:2d55  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1018:2d5a  9a08d91010       CALLF 0x1010:d908
1018:2d5f  66ff760a         PUSH dword ptr [BP + 0xa]
1018:2d63  8e4608           MOV ES,word ptr [BP + 0x8]
1018:2d66  26c49dde02       LES BX,ES:[DI + 0x2de]
1018:2d6b  26c418           LES BX,ES:[BX + SI]
1018:2d6e  26c45f0c         LES BX,ES:[BX + 0xc]
1018:2d72  6626ff7708       PUSH dword ptr ES:[BX + 0x8]
1018:2d77  9a08d91010       CALLF 0x1010:d908
1018:2d7c  66ff760a         PUSH dword ptr [BP + 0xa]
1018:2d80  6a01             PUSH 0x1
1018:2d82  8e4608           MOV ES,word ptr [BP + 0x8]
1018:2d85  26c49dde02       LES BX,ES:[DI + 0x2de]
1018:2d8a  26c418           LES BX,ES:[BX + SI]
1018:2d8d  26c45f0c         LES BX,ES:[BX + 0xc]
1018:2d91  6626ff770c       PUSH dword ptr ES:[BX + 0xc]
1018:2d96  9ac2b61010       CALLF 0x1010:b6c2
1018:2d9b  66ff760a         PUSH dword ptr [BP + 0xa]
1018:2d9f  6a01             PUSH 0x1
1018:2da1  8e4608           MOV ES,word ptr [BP + 0x8]
1018:2da4  26c49dde02       LES BX,ES:[DI + 0x2de]
1018:2da9  26c418           LES BX,ES:[BX + SI]
1018:2dac  26c45f0c         LES BX,ES:[BX + 0xc]
1018:2db0  6626ff7710       PUSH dword ptr ES:[BX + 0x10]
1018:2db5  9ac2b61010       CALLF 0x1010:b6c2
1018:2dba  8e4608           MOV ES,word ptr [BP + 0x8]
1018:2dbd  26c49dde02       LES BX,ES:[DI + 0x2de]
1018:2dc2  26c418           LES BX,ES:[BX + SI]
1018:2dc5  66268b470c       MOV EAX,dword ptr ES:[BX + 0xc]
1018:2dca  051400           ADD AX,0x14
1018:2dcd  6650             PUSH EAX
1018:2dcf  6a02             PUSH 0x2
1018:2dd1  66ff760a         PUSH dword ptr [BP + 0xa]
1018:2dd5  9a461a0010       CALLF 0x1000:1a46
1018:2dda  8e4608           MOV ES,word ptr [BP + 0x8]
1018:2ddd  26c49dde02       LES BX,ES:[DI + 0x2de]
1018:2de2  26c418           LES BX,ES:[BX + SI]
1018:2de5  66268b470c       MOV EAX,dword ptr ES:[BX + 0xc]
1018:2dea  051600           ADD AX,0x16
1018:2ded  6650             PUSH EAX
1018:2def  6a02             PUSH 0x2
1018:2df1  66ff760a         PUSH dword ptr [BP + 0xa]
1018:2df5  9a461a0010       CALLF 0x1000:1a46
1018:2dfa  8e4608           MOV ES,word ptr [BP + 0x8]
1018:2dfd  26c49dde02       LES BX,ES:[DI + 0x2de]
1018:2e02  26c418           LES BX,ES:[BX + SI]
1018:2e05  66268b470c       MOV EAX,dword ptr ES:[BX + 0xc]
1018:2e0a  051a00           ADD AX,0x1a
1018:2e0d  6650             PUSH EAX
1018:2e0f  6a02             PUSH 0x2
1018:2e11  66ff760a         PUSH dword ptr [BP + 0xa]
1018:2e15  9a461a0010       CALLF 0x1000:1a46
1018:2e1a  8e4608           MOV ES,word ptr [BP + 0x8]
1018:2e1d  26c49dde02       LES BX,ES:[DI + 0x2de]
1018:2e22  26c418           LES BX,ES:[BX + SI]
1018:2e25  66268b470c       MOV EAX,dword ptr ES:[BX + 0xc]
1018:2e2a  051800           ADD AX,0x18
1018:2e2d  6650             PUSH EAX
1018:2e2f  6a02             PUSH 0x2
1018:2e31  66ff760a         PUSH dword ptr [BP + 0xa]
1018:2e35  9a461a0010       CALLF 0x1000:1a46
LAB_1018_2e3a:
1018:2e3a  83c604           ADD SI,0x4
1018:2e3d  ff46fc           INC word ptr [BP + -0x4]
1018:2e40  8b46fc           MOV AX,word ptr [BP + -0x4]
1018:2e43  8e4608           MOV ES,word ptr [BP + 0x8]
1018:2e46  263985e202       CMP word ptr ES:[DI + 0x2e2],AX
1018:2e4b  0f8ff9fd         JG 0x1018:2c48
LAB_1018_2e4f:
1018:2e4f  b80100           MOV AX,0x1
1018:2e52  5e               POP SI
1018:2e53  5f               POP DI
1018:2e54  c9               LEAVE
1018:2e55  ca0800           RETF 0x8

; ==== vet_ReadCompiled ====
1018:2e58  c8140000         ENTER 0x14,0x0
1018:2e5c  57               PUSH DI
1018:2e5d  56               PUSH SI
1018:2e5e  8b7606           MOV SI,word ptr [BP + 0x6]
1018:2e61  33c0             XOR AX,AX
1018:2e63  8946f6           MOV word ptr [BP + -0xa],AX
1018:2e66  8946f8           MOV word ptr [BP + -0x8],AX
1018:2e69  8e4608           MOV ES,word ptr [BP + 0x8]
1018:2e6c  26c784c4010400   MOV word ptr ES:[SI + 0x1c4],0x4
1018:2e73  8d84c401         LEA AX,[SI + 0x1c4]
1018:2e77  06               PUSH ES
1018:2e78  50               PUSH AX
1018:2e79  6a02             PUSH 0x2
1018:2e7b  66ff760a         PUSH dword ptr [BP + 0xa]
1018:2e7f  9a04180010       CALLF 0x1000:1804
1018:2e84  8bc6             MOV AX,SI
1018:2e86  8b5608           MOV DX,word ptr [BP + 0x8]
1018:2e89  05e202           ADD AX,0x2e2
1018:2e8c  52               PUSH DX
1018:2e8d  50               PUSH AX
1018:2e8e  6a02             PUSH 0x2
1018:2e90  66ff760a         PUSH dword ptr [BP + 0xa]
1018:2e94  8946f0           MOV word ptr [BP + -0x10],AX
1018:2e97  8956f2           MOV word ptr [BP + -0xe],DX
1018:2e9a  9a04180010       CALLF 0x1000:1804
1018:2e9f  c45ef0           LES BX,[BP + -0x10]
1018:2ea2  26833f00         CMP word ptr ES:[BX],0x0
1018:2ea6  0f844605         JZ 0x1018:33f0
1018:2eaa  8d46f4           LEA AX,[BP + -0xc]
1018:2ead  16               PUSH SS
1018:2eae  50               PUSH AX
1018:2eaf  6a02             PUSH 0x2
1018:2eb1  66ff760a         PUSH dword ptr [BP + 0xa]
1018:2eb5  9a04180010       CALLF 0x1000:1804
1018:2eba  8b46f4           MOV AX,word ptr [BP + -0xc]
1018:2ebd  8e4608           MOV ES,word ptr [BP + 0x8]
1018:2ec0  268984e402       MOV word ptr ES:[SI + 0x2e4],AX
1018:2ec5  268b84e202       MOV AX,word ptr ES:[SI + 0x2e2]
1018:2eca  c1e002           SHL AX,0x2
1018:2ecd  50               PUSH AX
1018:2ece  9a76830010       CALLF 0x1000:8376
1018:2ed3  83c402           ADD SP,0x2
1018:2ed6  8e4608           MOV ES,word ptr [BP + 0x8]
1018:2ed9  268984de02       MOV word ptr ES:[SI + 0x2de],AX
1018:2ede  268994e002       MOV word ptr ES:[SI + 0x2e0],DX
1018:2ee3  8bc2             MOV AX,DX
1018:2ee5  260b84de02       OR AX,word ptr ES:[SI + 0x2de]
1018:2eea  0f840205         JZ 0x1018:33f0
1018:2eee  33c0             XOR AX,AX
1018:2ef0  8e4608           MOV ES,word ptr [BP + 0x8]
1018:2ef3  268b9cde02       MOV BX,word ptr ES:[SI + 0x2de]
1018:2ef8  268b94e002       MOV DX,word ptr ES:[SI + 0x2e0]
1018:2efd  268b8ce202       MOV CX,word ptr ES:[SI + 0x2e2]
1018:2f02  c1e102           SHL CX,0x2
1018:2f05  8bfb             MOV DI,BX
1018:2f07  8ec2             MOV ES,DX
1018:2f09  d1e9             SHR CX,0x1
1018:2f0b  f3ab             STOSW.REP ES:DI
1018:2f0d  7301             JNC 0x1018:2f10
1018:2f0f  aa               STOSB ES:DI
LAB_1018_2f10:
1018:2f10  8e4608           MOV ES,word ptr [BP + 0x8]
1018:2f13  263984e202       CMP word ptr ES:[SI + 0x2e2],AX
1018:2f18  0f8ecf04         JLE 0x1018:33eb
1018:2f1c  33d2             XOR DX,DX
1018:2f1e  8956fe           MOV word ptr [BP + -0x2],DX
1018:2f21  8bf2             MOV SI,DX
LAB_1018_2f23:
1018:2f23  6a24             PUSH 0x24
1018:2f25  9a76830010       CALLF 0x1000:8376
1018:2f2a  83c402           ADD SP,0x2
1018:2f2d  c45e06           LES BX,[BP + 0x6]
1018:2f30  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:2f35  268900           MOV word ptr ES:[BX + SI],AX
1018:2f38  26895002         MOV word ptr ES:[BX + SI + 0x2],DX
1018:2f3c  c45e06           LES BX,[BP + 0x6]
1018:2f3f  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:2f44  6626833800       CMP dword ptr ES:[BX + SI],0x0
1018:2f49  0f84a304         JZ 0x1018:33f0
1018:2f4d  6633c0           XOR EAX,EAX
1018:2f50  c45e06           LES BX,[BP + 0x6]
1018:2f53  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:2f58  268b38           MOV DI,word ptr ES:[BX + SI]
1018:2f5b  268b5002         MOV DX,word ptr ES:[BX + SI + 0x2]
1018:2f5f  66b909000000     MOV ECX,0x9
1018:2f65  8ec2             MOV ES,DX
1018:2f67  f366ab           STOSD.REP ES:DI
1018:2f6a  6a0c             PUSH 0xc
1018:2f6c  9a76830010       CALLF 0x1000:8376
1018:2f71  83c402           ADD SP,0x2
1018:2f74  8946fa           MOV word ptr [BP + -0x6],AX
1018:2f77  8956fc           MOV word ptr [BP + -0x4],DX
1018:2f7a  0bd0             OR DX,AX
1018:2f7c  7424             JZ 0x1018:2fa2
1018:2f7e  680810           PUSH 0x1008
1018:2f81  680436           PUSH 0x3604
1018:2f84  ff76fc           PUSH word ptr [BP + -0x4]
1018:2f87  50               PUSH AX
1018:2f88  9a9eab1010       CALLF 0x1010:ab9e
1018:2f8d  c45e06           LES BX,[BP + 0x6]
1018:2f90  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:2f95  26c418           LES BX,ES:[BX + SI]
1018:2f98  268907           MOV word ptr ES:[BX],AX
1018:2f9b  26895702         MOV word ptr ES:[BX + 0x2],DX
1018:2f9f  eb14             JMP 0x1018:2fb5
LAB_1018_2fa2:
1018:2fa2  c45e06           LES BX,[BP + 0x6]
1018:2fa5  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:2faa  26c418           LES BX,ES:[BX + SI]
1018:2fad  6626c70700000000 MOV dword ptr ES:[BX],0x0
LAB_1018_2fb5:
1018:2fb5  66ff760a         PUSH dword ptr [BP + 0xa]
1018:2fb9  c45e06           LES BX,[BP + 0x6]
1018:2fbc  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:2fc1  26c418           LES BX,ES:[BX + SI]
1018:2fc4  6626ff37         PUSH dword ptr ES:[BX]
1018:2fc8  9a1eb71010       CALLF 0x1010:b71e
1018:2fcd  c45e06           LES BX,[BP + 0x6]
1018:2fd0  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:2fd5  66268b00         MOV EAX,dword ptr ES:[BX + SI]
1018:2fd9  050600           ADD AX,0x6
1018:2fdc  6650             PUSH EAX
1018:2fde  6a02             PUSH 0x2
1018:2fe0  66ff760a         PUSH dword ptr [BP + 0xa]
1018:2fe4  9a04180010       CALLF 0x1000:1804
1018:2fe9  c45e06           LES BX,[BP + 0x6]
1018:2fec  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:2ff1  66268b00         MOV EAX,dword ptr ES:[BX + SI]
1018:2ff5  050800           ADD AX,0x8
1018:2ff8  6650             PUSH EAX
1018:2ffa  6a02             PUSH 0x2
1018:2ffc  66ff760a         PUSH dword ptr [BP + 0xa]
1018:3000  9a04180010       CALLF 0x1000:1804
1018:3005  c45e06           LES BX,[BP + 0x6]
1018:3008  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:300d  66268b00         MOV EAX,dword ptr ES:[BX + SI]
1018:3011  050a00           ADD AX,0xa
1018:3014  6650             PUSH EAX
1018:3016  6a02             PUSH 0x2
1018:3018  66ff760a         PUSH dword ptr [BP + 0xa]
1018:301c  9a04180010       CALLF 0x1000:1804
1018:3021  c45e06           LES BX,[BP + 0x6]
1018:3024  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:3029  66268b00         MOV EAX,dword ptr ES:[BX + SI]
1018:302d  050400           ADD AX,0x4
1018:3030  6650             PUSH EAX
1018:3032  6a02             PUSH 0x2
1018:3034  66ff760a         PUSH dword ptr [BP + 0xa]
1018:3038  9a04180010       CALLF 0x1000:1804
1018:303d  c45e06           LES BX,[BP + 0x6]
1018:3040  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:3045  26c418           LES BX,ES:[BX + SI]
1018:3048  6626837f2000     CMP dword ptr ES:[BX + 0x20],0x0
1018:304e  742c             JZ 0x1018:307c
1018:3050  c45e06           LES BX,[BP + 0x6]
1018:3053  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:3058  26c418           LES BX,ES:[BX + SI]
1018:305b  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1018:3060  9aa4830010       CALLF 0x1000:83a4
1018:3065  83c404           ADD SP,0x4
1018:3068  c45e06           LES BX,[BP + 0x6]
1018:306b  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:3070  26c418           LES BX,ES:[BX + SI]
1018:3073  6626c7472000000000 MOV dword ptr ES:[BX + 0x20],0x0
LAB_1018_307c:
1018:307c  c45e06           LES BX,[BP + 0x6]
1018:307f  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:3084  26c418           LES BX,ES:[BX + SI]
1018:3087  26837f0a00       CMP word ptr ES:[BX + 0xa],0x0
1018:308c  7e4b             JLE 0x1018:30d9
1018:308e  c45e06           LES BX,[BP + 0x6]
1018:3091  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:3096  26c418           LES BX,ES:[BX + SI]
1018:3099  268b470a         MOV AX,word ptr ES:[BX + 0xa]
1018:309d  03c0             ADD AX,AX
1018:309f  50               PUSH AX
1018:30a0  895eec           MOV word ptr [BP + -0x14],BX
1018:30a3  8c46ee           MOV word ptr [BP + -0x12],ES
1018:30a6  9a76830010       CALLF 0x1000:8376
1018:30ab  83c402           ADD SP,0x2
1018:30ae  c45eec           LES BX,[BP + -0x14]
1018:30b1  26894720         MOV word ptr ES:[BX + 0x20],AX
1018:30b5  26895722         MOV word ptr ES:[BX + 0x22],DX
1018:30b9  c45e06           LES BX,[BP + 0x6]
1018:30bc  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:30c1  26c418           LES BX,ES:[BX + SI]
1018:30c4  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1018:30c9  268b470a         MOV AX,word ptr ES:[BX + 0xa]
1018:30cd  03c0             ADD AX,AX
1018:30cf  50               PUSH AX
1018:30d0  66ff760a         PUSH dword ptr [BP + 0xa]
1018:30d4  9a04180010       CALLF 0x1000:1804
LAB_1018_30d9:
1018:30d9  c45e06           LES BX,[BP + 0x6]
1018:30dc  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:30e1  26c418           LES BX,ES:[BX + SI]
1018:30e4  26837f0401       CMP word ptr ES:[BX + 0x4],0x1
1018:30e9  0f85e902         JNZ 0x1018:33d6
1018:30ed  6a1c             PUSH 0x1c
1018:30ef  9a76830010       CALLF 0x1000:8376
1018:30f4  83c402           ADD SP,0x2
1018:30f7  c45e06           LES BX,[BP + 0x6]
1018:30fa  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:30ff  26c418           LES BX,ES:[BX + SI]
1018:3102  2689470c         MOV word ptr ES:[BX + 0xc],AX
1018:3106  2689570e         MOV word ptr ES:[BX + 0xe],DX
1018:310a  c45e06           LES BX,[BP + 0x6]
1018:310d  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:3112  26c418           LES BX,ES:[BX + SI]
1018:3115  6626837f0c00     CMP dword ptr ES:[BX + 0xc],0x0
1018:311b  0f84d102         JZ 0x1018:33f0
1018:311f  6633c0           XOR EAX,EAX
1018:3122  c45e06           LES BX,[BP + 0x6]
1018:3125  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:312a  26c418           LES BX,ES:[BX + SI]
1018:312d  268b7f0c         MOV DI,word ptr ES:[BX + 0xc]
1018:3131  268b570e         MOV DX,word ptr ES:[BX + 0xe]
1018:3135  66b907000000     MOV ECX,0x7
1018:313b  8ec2             MOV ES,DX
1018:313d  f366ab           STOSD.REP ES:DI
1018:3140  6a0c             PUSH 0xc
1018:3142  9a76830010       CALLF 0x1000:8376
1018:3147  83c402           ADD SP,0x2
1018:314a  8946fa           MOV word ptr [BP + -0x6],AX
1018:314d  8956fc           MOV word ptr [BP + -0x4],DX
1018:3150  0bd0             OR DX,AX
1018:3152  7422             JZ 0x1018:3176
1018:3154  ff76fc           PUSH word ptr [BP + -0x4]
1018:3157  50               PUSH AX
1018:3158  9aeeaa1010       CALLF 0x1010:aaee
1018:315d  c45e06           LES BX,[BP + 0x6]
1018:3160  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:3165  26c418           LES BX,ES:[BX + SI]
1018:3168  26c45f0c         LES BX,ES:[BX + 0xc]
1018:316c  268907           MOV word ptr ES:[BX],AX
1018:316f  26895702         MOV word ptr ES:[BX + 0x2],DX
1018:3173  eb18             JMP 0x1018:318d
LAB_1018_3176:
1018:3176  c45e06           LES BX,[BP + 0x6]
1018:3179  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:317e  26c418           LES BX,ES:[BX + SI]
1018:3181  26c45f0c         LES BX,ES:[BX + 0xc]
1018:3185  6626c70700000000 MOV dword ptr ES:[BX],0x0
LAB_1018_318d:
1018:318d  6a0e             PUSH 0xe
1018:318f  9a76830010       CALLF 0x1000:8376
1018:3194  83c402           ADD SP,0x2
1018:3197  8946fa           MOV word ptr [BP + -0x6],AX
1018:319a  8956fc           MOV word ptr [BP + -0x4],DX
1018:319d  0bd0             OR DX,AX
1018:319f  7423             JZ 0x1018:31c4
1018:31a1  ff76fc           PUSH word ptr [BP + -0x4]
1018:31a4  50               PUSH AX
1018:31a5  9af8d11010       CALLF 0x1010:d1f8
1018:31aa  c45e06           LES BX,[BP + 0x6]
1018:31ad  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:31b2  26c418           LES BX,ES:[BX + SI]
1018:31b5  26c45f0c         LES BX,ES:[BX + 0xc]
1018:31b9  26894704         MOV word ptr ES:[BX + 0x4],AX
1018:31bd  26895706         MOV word ptr ES:[BX + 0x6],DX
1018:31c1  eb19             JMP 0x1018:31dc
LAB_1018_31c4:
1018:31c4  c45e06           LES BX,[BP + 0x6]
1018:31c7  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:31cc  26c418           LES BX,ES:[BX + SI]
1018:31cf  26c45f0c         LES BX,ES:[BX + 0xc]
1018:31d3  6626c7470400000000 MOV dword ptr ES:[BX + 0x4],0x0
LAB_1018_31dc:
1018:31dc  6a0e             PUSH 0xe
1018:31de  9a76830010       CALLF 0x1000:8376
1018:31e3  83c402           ADD SP,0x2
1018:31e6  8946fa           MOV word ptr [BP + -0x6],AX
1018:31e9  8956fc           MOV word ptr [BP + -0x4],DX
1018:31ec  0bd0             OR DX,AX
1018:31ee  7422             JZ 0x1018:3212
1018:31f0  ff76fc           PUSH word ptr [BP + -0x4]
1018:31f3  50               PUSH AX
1018:31f4  9af8d11010       CALLF 0x1010:d1f8
1018:31f9  c45e06           LES BX,[BP + 0x6]
1018:31fc  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:3201  26c418           LES BX,ES:[BX + SI]
1018:3204  26c45f0c         LES BX,ES:[BX + 0xc]
1018:3208  26894708         MOV word ptr ES:[BX + 0x8],AX
1018:320c  2689570a         MOV word ptr ES:[BX + 0xa],DX
1018:3210  eb18             JMP 0x1018:322a
LAB_1018_3212:
1018:3212  c45e06           LES BX,[BP + 0x6]
1018:3215  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:321a  26c418           LES BX,ES:[BX + SI]
1018:321d  26c45f0c         LES BX,ES:[BX + 0xc]
1018:3221  6626c7470800000000 MOV dword ptr ES:[BX + 0x8],0x0
LAB_1018_322a:
1018:322a  6a0c             PUSH 0xc
1018:322c  9a76830010       CALLF 0x1000:8376
1018:3231  83c402           ADD SP,0x2
1018:3234  8946fa           MOV word ptr [BP + -0x6],AX
1018:3237  8956fc           MOV word ptr [BP + -0x4],DX
1018:323a  0bd0             OR DX,AX
1018:323c  7422             JZ 0x1018:3260
1018:323e  ff76fc           PUSH word ptr [BP + -0x4]
1018:3241  50               PUSH AX
1018:3242  9aeeaa1010       CALLF 0x1010:aaee
1018:3247  c45e06           LES BX,[BP + 0x6]
1018:324a  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:324f  26c418           LES BX,ES:[BX + SI]
1018:3252  26c45f0c         LES BX,ES:[BX + 0xc]
1018:3256  2689470c         MOV word ptr ES:[BX + 0xc],AX
1018:325a  2689570e         MOV word ptr ES:[BX + 0xe],DX
1018:325e  eb18             JMP 0x1018:3278
LAB_1018_3260:
1018:3260  c45e06           LES BX,[BP + 0x6]
1018:3263  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:3268  26c418           LES BX,ES:[BX + SI]
1018:326b  26c45f0c         LES BX,ES:[BX + 0xc]
1018:326f  6626c7470c00000000 MOV dword ptr ES:[BX + 0xc],0x0
LAB_1018_3278:
1018:3278  6a0c             PUSH 0xc
1018:327a  9a76830010       CALLF 0x1000:8376
1018:327f  83c402           ADD SP,0x2
1018:3282  8946fa           MOV word ptr [BP + -0x6],AX
1018:3285  8956fc           MOV word ptr [BP + -0x4],DX
1018:3288  0bd0             OR DX,AX
1018:328a  7422             JZ 0x1018:32ae
1018:328c  ff76fc           PUSH word ptr [BP + -0x4]
1018:328f  50               PUSH AX
1018:3290  9aeeaa1010       CALLF 0x1010:aaee
1018:3295  c45e06           LES BX,[BP + 0x6]
1018:3298  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:329d  26c418           LES BX,ES:[BX + SI]
1018:32a0  26c45f0c         LES BX,ES:[BX + 0xc]
1018:32a4  26894710         MOV word ptr ES:[BX + 0x10],AX
1018:32a8  26895712         MOV word ptr ES:[BX + 0x12],DX
1018:32ac  eb18             JMP 0x1018:32c6
LAB_1018_32ae:
1018:32ae  c45e06           LES BX,[BP + 0x6]
1018:32b1  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:32b6  26c418           LES BX,ES:[BX + SI]
1018:32b9  26c45f0c         LES BX,ES:[BX + 0xc]
1018:32bd  6626c7471000000000 MOV dword ptr ES:[BX + 0x10],0x0
LAB_1018_32c6:
1018:32c6  66ff760a         PUSH dword ptr [BP + 0xa]
1018:32ca  c45e06           LES BX,[BP + 0x6]
1018:32cd  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:32d2  26c418           LES BX,ES:[BX + SI]
1018:32d5  26c45f0c         LES BX,ES:[BX + 0xc]
1018:32d9  6626ff37         PUSH dword ptr ES:[BX]
1018:32dd  9a1eb71010       CALLF 0x1010:b71e
1018:32e2  66ff760a         PUSH dword ptr [BP + 0xa]
1018:32e6  c45e06           LES BX,[BP + 0x6]
1018:32e9  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:32ee  26c418           LES BX,ES:[BX + SI]
1018:32f1  26c45f0c         LES BX,ES:[BX + 0xc]
1018:32f5  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1018:32fa  9a5ad91010       CALLF 0x1010:d95a
1018:32ff  66ff760a         PUSH dword ptr [BP + 0xa]
1018:3303  c45e06           LES BX,[BP + 0x6]
1018:3306  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:330b  26c418           LES BX,ES:[BX + SI]
1018:330e  26c45f0c         LES BX,ES:[BX + 0xc]
1018:3312  6626ff7708       PUSH dword ptr ES:[BX + 0x8]
1018:3317  9a5ad91010       CALLF 0x1010:d95a
1018:331c  66ff760a         PUSH dword ptr [BP + 0xa]
1018:3320  c45e06           LES BX,[BP + 0x6]
1018:3323  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:3328  26c418           LES BX,ES:[BX + SI]
1018:332b  26c45f0c         LES BX,ES:[BX + 0xc]
1018:332f  6626ff770c       PUSH dword ptr ES:[BX + 0xc]
1018:3334  9a1eb71010       CALLF 0x1010:b71e
1018:3339  66ff760a         PUSH dword ptr [BP + 0xa]
1018:333d  c45e06           LES BX,[BP + 0x6]
1018:3340  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:3345  26c418           LES BX,ES:[BX + SI]
1018:3348  26c45f0c         LES BX,ES:[BX + 0xc]
1018:334c  6626ff7710       PUSH dword ptr ES:[BX + 0x10]
1018:3351  9a1eb71010       CALLF 0x1010:b71e
1018:3356  c45e06           LES BX,[BP + 0x6]
1018:3359  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:335e  26c418           LES BX,ES:[BX + SI]
1018:3361  66268b470c       MOV EAX,dword ptr ES:[BX + 0xc]
1018:3366  051400           ADD AX,0x14
1018:3369  6650             PUSH EAX
1018:336b  6a02             PUSH 0x2
1018:336d  66ff760a         PUSH dword ptr [BP + 0xa]
1018:3371  9a04180010       CALLF 0x1000:1804
1018:3376  c45e06           LES BX,[BP + 0x6]
1018:3379  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:337e  26c418           LES BX,ES:[BX + SI]
1018:3381  66268b470c       MOV EAX,dword ptr ES:[BX + 0xc]
1018:3386  051600           ADD AX,0x16
1018:3389  6650             PUSH EAX
1018:338b  6a02             PUSH 0x2
1018:338d  66ff760a         PUSH dword ptr [BP + 0xa]
1018:3391  9a04180010       CALLF 0x1000:1804
1018:3396  c45e06           LES BX,[BP + 0x6]
1018:3399  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:339e  26c418           LES BX,ES:[BX + SI]
1018:33a1  66268b470c       MOV EAX,dword ptr ES:[BX + 0xc]
1018:33a6  051a00           ADD AX,0x1a
1018:33a9  6650             PUSH EAX
1018:33ab  6a02             PUSH 0x2
1018:33ad  66ff760a         PUSH dword ptr [BP + 0xa]
1018:33b1  9a04180010       CALLF 0x1000:1804
1018:33b6  c45e06           LES BX,[BP + 0x6]
1018:33b9  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:33be  26c418           LES BX,ES:[BX + SI]
1018:33c1  66268b470c       MOV EAX,dword ptr ES:[BX + 0xc]
1018:33c6  051800           ADD AX,0x18
1018:33c9  6650             PUSH EAX
1018:33cb  6a02             PUSH 0x2
1018:33cd  66ff760a         PUSH dword ptr [BP + 0xa]
1018:33d1  9a04180010       CALLF 0x1000:1804
LAB_1018_33d6:
1018:33d6  83c604           ADD SI,0x4
1018:33d9  ff46f8           INC word ptr [BP + -0x8]
1018:33dc  8b46f8           MOV AX,word ptr [BP + -0x8]
1018:33df  c45e06           LES BX,[BP + 0x6]
1018:33e2  263987e202       CMP word ptr ES:[BX + 0x2e2],AX
1018:33e7  0f8f38fb         JG 0x1018:2f23
LAB_1018_33eb:
1018:33eb  c746f60100       MOV word ptr [BP + -0xa],0x1
LAB_1018_33f0:
1018:33f0  8b46f6           MOV AX,word ptr [BP + -0xa]
1018:33f3  5e               POP SI
1018:33f4  5f               POP DI
1018:33f5  c9               LEAVE
1018:33f6  ca0800           RETF 0x8

; ==== FUN_1018_33fa ====
1018:33fa  c8060000         ENTER 0x6,0x0
1018:33fe  57               PUSH DI
1018:33ff  56               PUSH SI
1018:3400  8b7e0c           MOV DI,word ptr [BP + 0xc]
1018:3403  33f6             XOR SI,SI
1018:3405  8976fa           MOV word ptr [BP + -0x6],SI
1018:3408  8e460e           MOV ES,word ptr [BP + 0xe]
1018:340b  268935           MOV word ptr ES:[DI],SI
1018:340e  ff7610           PUSH word ptr [BP + 0x10]
1018:3411  06               PUSH ES
1018:3412  57               PUSH DI
1018:3413  8d46fa           LEA AX,[BP + -0x6]
1018:3416  16               PUSH SS
1018:3417  50               PUSH AX
1018:3418  66ff7608         PUSH dword ptr [BP + 0x8]
1018:341c  ff7606           PUSH word ptr [BP + 0x6]
1018:341f  9aca391810       CALLF 0x1018:39ca
1018:3424  0bc0             OR AX,AX
1018:3426  7437             JZ 0x1018:345f
1018:3428  3976fa           CMP word ptr [BP + -0x6],SI
1018:342b  7e2f             JLE 0x1018:345c
1018:342d  8b46fa           MOV AX,word ptr [BP + -0x6]
1018:3430  8946fe           MOV word ptr [BP + -0x2],AX
1018:3433  9af00a0010       CALLF 0x1000:0af0
1018:3438  8946fc           MOV word ptr [BP + -0x4],AX
1018:343b  8b4efe           MOV CX,word ptr [BP + -0x2]
1018:343e  41               INC CX
1018:343f  99               CWD
1018:3440  f7f9             IDIV CX
1018:3442  8e460e           MOV ES,word ptr [BP + 0xe]
1018:3445  260115           ADD word ptr ES:[DI],DX
1018:3448  8b76fa           MOV SI,word ptr [BP + -0x6]
1018:344b  9af00a0010       CALLF 0x1000:0af0
1018:3450  8d4c01           LEA CX,[SI + 0x1]
1018:3453  99               CWD
1018:3454  f7f9             IDIV CX
1018:3456  8e460e           MOV ES,word ptr [BP + 0xe]
1018:3459  262915           SUB word ptr ES:[DI],DX
LAB_1018_345c:
1018:345c  be0100           MOV SI,0x1
LAB_1018_345f:
1018:345f  8bc6             MOV AX,SI
1018:3461  5e               POP SI
1018:3462  5f               POP DI
1018:3463  c9               LEAVE
1018:3464  ca0c00           RETF 0xc

; ==== vet_SkipBalanced ====
1018:3468  c8060000         ENTER 0x6,0x0
1018:346c  57               PUSH DI
1018:346d  56               PUSH SI
1018:346e  8b760e           MOV SI,word ptr [BP + 0xe]
1018:3471  bf0100           MOV DI,0x1
LAB_1018_3474:
1018:3474  ff7610           PUSH word ptr [BP + 0x10]
1018:3477  56               PUSH SI
1018:3478  9a74d81010       CALLF 0x1010:d874
1018:347d  8946fe           MOV word ptr [BP + -0x2],AX
1018:3480  8d46fd           LEA AX,[BP + -0x3]
1018:3483  16               PUSH SS
1018:3484  50               PUSH AX
1018:3485  ff7610           PUSH word ptr [BP + 0x10]
1018:3488  56               PUSH SI
1018:3489  9a08d71010       CALLF 0x1010:d708
1018:348e  8946fa           MOV word ptr [BP + -0x6],AX
1018:3491  0bc0             OR AX,AX
1018:3493  747a             JZ 0x1018:350f
1018:3495  8a46fd           MOV AL,byte ptr [BP + -0x3]
1018:3498  2ae4             SUB AH,AH
1018:349a  2d8100           SUB AX,0x81
1018:349d  3d0800           CMP AX,0x8
1018:34a0  771a             JA 0x1018:34bc
1018:34a2  03c0             ADD AX,AX
1018:34a4  93               XCHG AX,BX
switchD:
1018:34a5  2effa7aa34       JMP word ptr CS:[BX + 0x34aa]
caseD_88:
1018:34bc  ff76fe           PUSH word ptr [BP + -0x2]
1018:34bf  ff7610           PUSH word ptr [BP + 0x10]
1018:34c2  56               PUSH SI
1018:34c3  9abcd81010       CALLF 0x1010:d8bc
1018:34c8  c746fa0000       MOV word ptr [BP + -0x6],0x0
1018:34cd  eb40             JMP 0x1018:350f
caseD_81:
1018:34d0  6a02             PUSH 0x2
1018:34d2  ff7610           PUSH word ptr [BP + 0x10]
1018:34d5  56               PUSH SI
1018:34d6  9a90d81010       CALLF 0x1010:d890
1018:34db  eb32             JMP 0x1018:350f
caseD_89:
1018:34de  8d46fd           LEA AX,[BP + -0x3]
1018:34e1  16               PUSH SS
1018:34e2  50               PUSH AX
1018:34e3  ff7610           PUSH word ptr [BP + 0x10]
1018:34e6  56               PUSH SI
1018:34e7  9a08d71010       CALLF 0x1010:d708
1018:34ec  6a01             PUSH 0x1
1018:34ee  ff7610           PUSH word ptr [BP + 0x10]
1018:34f1  56               PUSH SI
1018:34f2  9a90d81010       CALLF 0x1010:d890
1018:34f7  8a460c           MOV AL,byte ptr [BP + 0xc]
1018:34fa  8066fd7f         AND byte ptr [BP + -0x3],0x7f
1018:34fe  3846fd           CMP byte ptr [BP + -0x3],AL
1018:3501  7503             JNZ 0x1018:3506
1018:3503  47               INC DI
1018:3504  eb09             JMP 0x1018:350f
LAB_1018_3506:
1018:3506  8a460a           MOV AL,byte ptr [BP + 0xa]
1018:3509  3846fd           CMP byte ptr [BP + -0x3],AL
1018:350c  7501             JNZ 0x1018:350f
1018:350e  4f               DEC DI
caseD_82:
1018:350f  837efa00         CMP word ptr [BP + -0x6],0x0
1018:3513  7406             JZ 0x1018:351b
1018:3515  0bff             OR DI,DI
1018:3517  0f8f59ff         JG 0x1018:3474
LAB_1018_351b:
1018:351b  8b46fe           MOV AX,word ptr [BP + -0x2]
1018:351e  5e               POP SI
1018:351f  5f               POP DI
1018:3520  c9               LEAVE
1018:3521  ca0c00           RETF 0xc

; ==== vet_EvalVariableRef ====
1018:3524  c8140000         ENTER 0x14,0x0
1018:3528  57               PUSH DI
1018:3529  56               PUSH SI
1018:352a  8b760e           MOV SI,word ptr [BP + 0xe]
1018:352d  8b7e0a           MOV DI,word ptr [BP + 0xa]
1018:3530  8e460c           MOV ES,word ptr [BP + 0xc]
1018:3533  26c7050000       MOV word ptr ES:[DI],0x0
1018:3538  8d46f5           LEA AX,[BP + -0xb]
1018:353b  16               PUSH SS
1018:353c  50               PUSH AX
1018:353d  ff7610           PUSH word ptr [BP + 0x10]
1018:3540  56               PUSH SI
1018:3541  9a08d71010       CALLF 0x1010:d708
1018:3546  8946fc           MOV word ptr [BP + -0x4],AX
1018:3549  0bc0             OR AX,AX
1018:354b  0f845703         JZ 0x1018:38a6
1018:354f  8a46f5           MOV AL,byte ptr [BP + -0xb]
1018:3552  2ae4             SUB AH,AH
1018:3554  2d8300           SUB AX,0x83
1018:3557  740d             JZ 0x1018:3566
1018:3559  48               DEC AX
1018:355a  0f843803         JZ 0x1018:3896
1018:355e  c746fc0000       MOV word ptr [BP + -0x4],0x0
1018:3563  e94003           JMP 0x1018:38a6
LAB_1018_3566:
1018:3566  8d46f2           LEA AX,[BP + -0xe]
1018:3569  16               PUSH SS
1018:356a  50               PUSH AX
1018:356b  ff7610           PUSH word ptr [BP + 0x10]
1018:356e  56               PUSH SI
1018:356f  9ac4d71010       CALLF 0x1010:d7c4
1018:3574  8946fc           MOV word ptr [BP + -0x4],AX
1018:3577  0bc0             OR AX,AX
1018:3579  0f842903         JZ 0x1018:38a6
1018:357d  ff7610           PUSH word ptr [BP + 0x10]
1018:3580  56               PUSH SI
1018:3581  9a74d81010       CALLF 0x1010:d874
1018:3586  8946f8           MOV word ptr [BP + -0x8],AX
1018:3589  33ff             XOR DI,DI
1018:358b  897ef6           MOV word ptr [BP + -0xa],DI
1018:358e  897ef0           MOV word ptr [BP + -0x10],DI
1018:3591  ff7610           PUSH word ptr [BP + 0x10]
1018:3594  56               PUSH SI
1018:3595  9a74d81010       CALLF 0x1010:d874
1018:359a  8946fa           MOV word ptr [BP + -0x6],AX
1018:359d  8d46ff           LEA AX,[BP + -0x1]
1018:35a0  16               PUSH SS
1018:35a1  50               PUSH AX
1018:35a2  ff7610           PUSH word ptr [BP + 0x10]
1018:35a5  56               PUSH SI
1018:35a6  9a08d71010       CALLF 0x1010:d708
1018:35ab  0bc0             OR AX,AX
1018:35ad  742e             JZ 0x1018:35dd
1018:35af  807eff89         CMP byte ptr [BP + -0x1],0x89
1018:35b3  7528             JNZ 0x1018:35dd
1018:35b5  8d46ff           LEA AX,[BP + -0x1]
1018:35b8  16               PUSH SS
1018:35b9  50               PUSH AX
1018:35ba  ff7610           PUSH word ptr [BP + 0x10]
1018:35bd  56               PUSH SI
1018:35be  9a08d71010       CALLF 0x1010:d708
1018:35c3  8a46ff           MOV AL,byte ptr [BP + -0x1]
1018:35c6  247f             AND AL,0x7f
1018:35c8  3c5b             CMP AL,0x5b
1018:35ca  7511             JNZ 0x1018:35dd
1018:35cc  8d46fe           LEA AX,[BP + -0x2]
1018:35cf  16               PUSH SS
1018:35d0  50               PUSH AX
1018:35d1  ff7610           PUSH word ptr [BP + 0x10]
1018:35d4  56               PUSH SI
1018:35d5  9a08d71010       CALLF 0x1010:d708
1018:35da  bf0100           MOV DI,0x1
LAB_1018_35dd:
1018:35dd  0bff             OR DI,DI
1018:35df  7511             JNZ 0x1018:35f2
1018:35e1  ff76fa           PUSH word ptr [BP + -0x6]
1018:35e4  ff7610           PUSH word ptr [BP + 0x10]
1018:35e7  56               PUSH SI
1018:35e8  9abcd81010       CALLF 0x1010:d8bc
1018:35ed  897efc           MOV word ptr [BP + -0x4],DI
1018:35f0  eb0c             JMP 0x1018:35fe
LAB_1018_35f2:
1018:35f2  ff7610           PUSH word ptr [BP + 0x10]
1018:35f5  56               PUSH SI
1018:35f6  9a74d81010       CALLF 0x1010:d874
1018:35fb  8946fc           MOV word ptr [BP + -0x4],AX
LAB_1018_35fe:
1018:35fe  8b7ef6           MOV DI,word ptr [BP + -0xa]
1018:3601  837efc00         CMP word ptr [BP + -0x4],0x0
1018:3605  7e45             JLE 0x1018:364c
1018:3607  bf0100           MOV DI,0x1
1018:360a  ff7610           PUSH word ptr [BP + 0x10]
1018:360d  56               PUSH SI
1018:360e  66685d005b00     PUSH 0x5b005d
1018:3614  66ff7606         PUSH dword ptr [BP + 0x6]
1018:3618  9a68341810       CALLF 0x1018:3468
1018:361d  8946fe           MOV word ptr [BP + -0x2],AX
1018:3620  ff7610           PUSH word ptr [BP + 0x10]
1018:3623  56               PUSH SI
1018:3624  9a74d81010       CALLF 0x1010:d874
1018:3629  8946f8           MOV word ptr [BP + -0x8],AX
1018:362c  8b46fc           MOV AX,word ptr [BP + -0x4]
1018:362f  3946fe           CMP word ptr [BP + -0x2],AX
1018:3632  7e18             JLE 0x1018:364c
1018:3634  ff7610           PUSH word ptr [BP + 0x10]
1018:3637  56               PUSH SI
1018:3638  50               PUSH AX
1018:3639  ff76fe           PUSH word ptr [BP + -0x2]
1018:363c  6a00             PUSH 0x0
1018:363e  8d46f0           LEA AX,[BP + -0x10]
1018:3641  16               PUSH SS
1018:3642  50               PUSH AX
1018:3643  66ff7606         PUSH dword ptr [BP + 0x6]
1018:3647  9a623e1810       CALLF 0x1018:3e62
LAB_1018_364c:
1018:364c  ff76f8           PUSH word ptr [BP + -0x8]
1018:364f  ff7610           PUSH word ptr [BP + 0x10]
1018:3652  56               PUSH SI
1018:3653  9abcd81010       CALLF 0x1010:d8bc
1018:3658  0bff             OR DI,DI
1018:365a  746e             JZ 0x1018:36ca
1018:365c  8b76f0           MOV SI,word ptr [BP + -0x10]
1018:365f  8b7ef2           MOV DI,word ptr [BP + -0xe]
1018:3662  33c0             XOR AX,AX
1018:3664  8946fa           MOV word ptr [BP + -0x6],AX
1018:3667  8946fe           MOV word ptr [BP + -0x2],AX
1018:366a  c45e0a           LES BX,[BP + 0xa]
1018:366d  268907           MOV word ptr ES:[BX],AX
1018:3670  57               PUSH DI
1018:3671  06               PUSH ES
1018:3672  53               PUSH BX
1018:3673  8d4efa           LEA CX,[BP + -0x6]
1018:3676  16               PUSH SS
1018:3677  51               PUSH CX
1018:3678  56               PUSH SI
1018:3679  66ff7606         PUSH dword ptr [BP + 0x6]
1018:367d  9aca391810       CALLF 0x1018:39ca
1018:3682  0bc0             OR AX,AX
1018:3684  743e             JZ 0x1018:36c4
1018:3686  837efa00         CMP word ptr [BP + -0x6],0x0
1018:368a  7e2f             JLE 0x1018:36bb
1018:368c  8b46fa           MOV AX,word ptr [BP + -0x6]
1018:368f  8946fe           MOV word ptr [BP + -0x2],AX
1018:3692  9af00a0010       CALLF 0x1000:0af0
1018:3697  8946fc           MOV word ptr [BP + -0x4],AX
1018:369a  8b4efe           MOV CX,word ptr [BP + -0x2]
1018:369d  41               INC CX
1018:369e  99               CWD
1018:369f  f7f9             IDIV CX
1018:36a1  c45e0a           LES BX,[BP + 0xa]
1018:36a4  260117           ADD word ptr ES:[BX],DX
1018:36a7  8b76fa           MOV SI,word ptr [BP + -0x6]
1018:36aa  9af00a0010       CALLF 0x1000:0af0
1018:36af  8d4c01           LEA CX,[SI + 0x1]
1018:36b2  99               CWD
1018:36b3  f7f9             IDIV CX
1018:36b5  c45e0a           LES BX,[BP + 0xa]
1018:36b8  262917           SUB word ptr ES:[BX],DX
LAB_1018_36bb:
1018:36bb  ba0100           MOV DX,0x1
LAB_1018_36be:
1018:36be  8956fc           MOV word ptr [BP + -0x4],DX
1018:36c1  e9e201           JMP 0x1018:38a6
LAB_1018_36c4:
1018:36c4  8b56fe           MOV DX,word ptr [BP + -0x2]
1018:36c7  ebf5             JMP 0x1018:36be
LAB_1018_36ca:
1018:36ca  66ff760e         PUSH dword ptr [BP + 0xe]
1018:36ce  9a74d81010       CALLF 0x1010:d874
1018:36d3  8946f8           MOV word ptr [BP + -0x8],AX
1018:36d6  33f6             XOR SI,SI
1018:36d8  8976f6           MOV word ptr [BP + -0xa],SI
1018:36db  8976ee           MOV word ptr [BP + -0x12],SI
1018:36de  66ff760e         PUSH dword ptr [BP + 0xe]
1018:36e2  9a74d81010       CALLF 0x1010:d874
1018:36e7  8946fa           MOV word ptr [BP + -0x6],AX
1018:36ea  8d46ff           LEA AX,[BP + -0x1]
1018:36ed  16               PUSH SS
1018:36ee  50               PUSH AX
1018:36ef  66ff760e         PUSH dword ptr [BP + 0xe]
1018:36f3  9a08d71010       CALLF 0x1010:d708
1018:36f8  0bc0             OR AX,AX
1018:36fa  742e             JZ 0x1018:372a
1018:36fc  807eff89         CMP byte ptr [BP + -0x1],0x89
1018:3700  7528             JNZ 0x1018:372a
1018:3702  8d46ff           LEA AX,[BP + -0x1]
1018:3705  16               PUSH SS
1018:3706  50               PUSH AX
1018:3707  66ff760e         PUSH dword ptr [BP + 0xe]
1018:370b  9a08d71010       CALLF 0x1010:d708
1018:3710  8a46ff           MOV AL,byte ptr [BP + -0x1]
1018:3713  247f             AND AL,0x7f
1018:3715  3c28             CMP AL,0x28
1018:3717  7511             JNZ 0x1018:372a
1018:3719  8d46fe           LEA AX,[BP + -0x2]
1018:371c  16               PUSH SS
1018:371d  50               PUSH AX
1018:371e  66ff760e         PUSH dword ptr [BP + 0xe]
1018:3722  9a08d71010       CALLF 0x1010:d708
1018:3727  be0100           MOV SI,0x1
LAB_1018_372a:
1018:372a  0bf6             OR SI,SI
1018:372c  7512             JNZ 0x1018:3740
1018:372e  ff76fa           PUSH word ptr [BP + -0x6]
1018:3731  66ff760e         PUSH dword ptr [BP + 0xe]
1018:3735  9abcd81010       CALLF 0x1010:d8bc
1018:373a  8976fc           MOV word ptr [BP + -0x4],SI
1018:373d  eb0d             JMP 0x1018:374c
LAB_1018_3740:
1018:3740  66ff760e         PUSH dword ptr [BP + 0xe]
1018:3744  9a74d81010       CALLF 0x1010:d874
1018:3749  8946fc           MOV word ptr [BP + -0x4],AX
LAB_1018_374c:
1018:374c  8b7e06           MOV DI,word ptr [BP + 0x6]
1018:374f  8b76f6           MOV SI,word ptr [BP + -0xa]
1018:3752  837efc00         CMP word ptr [BP + -0x4],0x0
1018:3756  7e45             JLE 0x1018:379d
1018:3758  be0100           MOV SI,0x1
1018:375b  66ff760e         PUSH dword ptr [BP + 0xe]
1018:375f  666829002800     PUSH 0x280029
1018:3765  ff7608           PUSH word ptr [BP + 0x8]
1018:3768  57               PUSH DI
1018:3769  9a68341810       CALLF 0x1018:3468
1018:376e  8946fe           MOV word ptr [BP + -0x2],AX
1018:3771  66ff760e         PUSH dword ptr [BP + 0xe]
1018:3775  9a74d81010       CALLF 0x1010:d874
1018:377a  8946f8           MOV word ptr [BP + -0x8],AX
1018:377d  8b46fc           MOV AX,word ptr [BP + -0x4]
1018:3780  3946fe           CMP word ptr [BP + -0x2],AX
1018:3783  7e18             JLE 0x1018:379d
1018:3785  66ff760e         PUSH dword ptr [BP + 0xe]
1018:3789  50               PUSH AX
1018:378a  ff76fe           PUSH word ptr [BP + -0x2]
1018:378d  6a00             PUSH 0x0
1018:378f  8d46ee           LEA AX,[BP + -0x12]
1018:3792  16               PUSH SS
1018:3793  50               PUSH AX
1018:3794  ff7608           PUSH word ptr [BP + 0x8]
1018:3797  57               PUSH DI
1018:3798  9a623e1810       CALLF 0x1018:3e62
LAB_1018_379d:
1018:379d  ff76f8           PUSH word ptr [BP + -0x8]
1018:37a0  66ff760e         PUSH dword ptr [BP + 0xe]
1018:37a4  9abcd81010       CALLF 0x1010:d8bc
1018:37a9  8976fc           MOV word ptr [BP + -0x4],SI
1018:37ac  0bf6             OR SI,SI
1018:37ae  0f848400         JZ 0x1018:3836
1018:37b2  8b46ee           MOV AX,word ptr [BP + -0x12]
1018:37b5  8946fe           MOV word ptr [BP + -0x2],AX
1018:37b8  8b76f2           MOV SI,word ptr [BP + -0xe]
1018:37bb  c746fa0000       MOV word ptr [BP + -0x6],0x0
1018:37c0  8e4608           MOV ES,word ptr [BP + 0x8]
1018:37c3  662683bdde0200   CMP dword ptr ES:[DI + 0x2de],0x0
1018:37ca  745e             JZ 0x1018:382a
1018:37cc  0bf6             OR SI,SI
1018:37ce  7c5a             JL 0x1018:382a
1018:37d0  2639b5e202       CMP word ptr ES:[DI + 0x2e2],SI
1018:37d5  7e53             JLE 0x1018:382a
1018:37d7  26c49dde02       LES BX,ES:[DI + 0x2de]
1018:37dc  8bc6             MOV AX,SI
1018:37de  c1e002           SHL AX,0x2
1018:37e1  8946ec           MOV word ptr [BP + -0x14],AX
1018:37e4  03d8             ADD BX,AX
1018:37e6  26c41f           LES BX,ES:[BX]
1018:37e9  6626837f1800     CMP dword ptr ES:[BX + 0x18],0x0
1018:37ef  7439             JZ 0x1018:382a
1018:37f1  8e4608           MOV ES,word ptr [BP + 0x8]
1018:37f4  26c49dde02       LES BX,ES:[DI + 0x2de]
1018:37f9  035eec           ADD BX,word ptr [BP + -0x14]
1018:37fc  26c41f           LES BX,ES:[BX]
1018:37ff  6626837f1c00     CMP dword ptr ES:[BX + 0x1c],0x0
1018:3805  7423             JZ 0x1018:382a
1018:3807  8e4608           MOV ES,word ptr [BP + 0x8]
1018:380a  26c49dde02       LES BX,ES:[DI + 0x2de]
1018:380f  035eec           ADD BX,word ptr [BP + -0x14]
1018:3812  26c41f           LES BX,ES:[BX]
1018:3815  6626ff771c       PUSH dword ptr ES:[BX + 0x1c]
1018:381a  ff76fe           PUSH word ptr [BP + -0x2]
1018:381d  6626ff7718       PUSH dword ptr ES:[BX + 0x18]
1018:3822  9adcaa1010       CALLF 0x1010:aadc
1018:3827  8946fa           MOV word ptr [BP + -0x6],AX
LAB_1018_382a:
1018:382a  8b46fa           MOV AX,word ptr [BP + -0x6]
1018:382d  c45e0a           LES BX,[BP + 0xa]
1018:3830  268907           MOV word ptr ES:[BX],AX
1018:3833  eb71             JMP 0x1018:38a6
LAB_1018_3836:
1018:3836  8b7ef2           MOV DI,word ptr [BP + -0xe]
1018:3839  33f6             XOR SI,SI
1018:383b  8976fa           MOV word ptr [BP + -0x6],SI
1018:383e  c45e0a           LES BX,[BP + 0xa]
1018:3841  268937           MOV word ptr ES:[BX],SI
1018:3844  57               PUSH DI
1018:3845  06               PUSH ES
1018:3846  53               PUSH BX
1018:3847  8d46fa           LEA AX,[BP + -0x6]
1018:384a  16               PUSH SS
1018:384b  50               PUSH AX
1018:384c  56               PUSH SI
1018:384d  66ff7606         PUSH dword ptr [BP + 0x6]
1018:3851  9aca391810       CALLF 0x1018:39ca
1018:3856  0bc0             OR AX,AX
1018:3858  7437             JZ 0x1018:3891
1018:385a  3976fa           CMP word ptr [BP + -0x6],SI
1018:385d  7e2f             JLE 0x1018:388e
1018:385f  8b46fa           MOV AX,word ptr [BP + -0x6]
1018:3862  8946fe           MOV word ptr [BP + -0x2],AX
1018:3865  9af00a0010       CALLF 0x1000:0af0
1018:386a  8946fc           MOV word ptr [BP + -0x4],AX
1018:386d  8b4efe           MOV CX,word ptr [BP + -0x2]
1018:3870  41               INC CX
1018:3871  99               CWD
1018:3872  f7f9             IDIV CX
1018:3874  c45e0a           LES BX,[BP + 0xa]
1018:3877  260117           ADD word ptr ES:[BX],DX
1018:387a  8b76fa           MOV SI,word ptr [BP + -0x6]
1018:387d  9af00a0010       CALLF 0x1000:0af0
1018:3882  8d4c01           LEA CX,[SI + 0x1]
1018:3885  99               CWD
1018:3886  f7f9             IDIV CX
1018:3888  c45e0a           LES BX,[BP + 0xa]
1018:388b  262917           SUB word ptr ES:[BX],DX
LAB_1018_388e:
1018:388e  be0100           MOV SI,0x1
LAB_1018_3891:
1018:3891  8976fc           MOV word ptr [BP + -0x4],SI
1018:3894  eb10             JMP 0x1018:38a6
LAB_1018_3896:
1018:3896  ff760c           PUSH word ptr [BP + 0xc]
1018:3899  57               PUSH DI
1018:389a  ff7610           PUSH word ptr [BP + 0x10]
1018:389d  56               PUSH SI
1018:389e  9a6cd71010       CALLF 0x1010:d76c
1018:38a3  8946fc           MOV word ptr [BP + -0x4],AX
LAB_1018_38a6:
1018:38a6  8b46fc           MOV AX,word ptr [BP + -0x4]
1018:38a9  5e               POP SI
1018:38aa  5f               POP DI
1018:38ab  c9               LEAVE
1018:38ac  ca0c00           RETF 0xc

; ==== vet_EnsureArray ====
1018:38b0  c8100000         ENTER 0x10,0x0
1018:38b4  57               PUSH DI
1018:38b5  56               PUSH SI
1018:38b6  c45e06           LES BX,[BP + 0x6]
1018:38b9  662683bfde0200   CMP dword ptr ES:[BX + 0x2de],0x0
1018:38c0  0f84ff00         JZ 0x1018:39c3
1018:38c4  837e0c00         CMP word ptr [BP + 0xc],0x0
1018:38c8  0f8cf700         JL 0x1018:39c3
1018:38cc  8b460c           MOV AX,word ptr [BP + 0xc]
1018:38cf  263987e202       CMP word ptr ES:[BX + 0x2e2],AX
1018:38d4  0f8eeb00         JLE 0x1018:39c3
1018:38d8  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:38dd  8bf0             MOV SI,AX
1018:38df  c1e602           SHL SI,0x2
1018:38e2  8976f4           MOV word ptr [BP + -0xc],SI
1018:38e5  26c418           LES BX,ES:[BX + SI]
1018:38e8  268b470a         MOV AX,word ptr ES:[BX + 0xa]
1018:38ec  8946fe           MOV word ptr [BP + -0x2],AX
1018:38ef  8b5e0a           MOV BX,word ptr [BP + 0xa]
1018:38f2  03db             ADD BX,BX
1018:38f4  895ef8           MOV word ptr [BP + -0x8],BX
1018:38f7  81fb0020         CMP BX,0x2000
1018:38fb  7e05             JLE 0x1018:3902
1018:38fd  c746f80020       MOV word ptr [BP + -0x8],0x2000
LAB_1018_3902:
1018:3902  3946f8           CMP word ptr [BP + -0x8],AX
1018:3905  0f8eba00         JLE 0x1018:39c3
1018:3909  8b46f8           MOV AX,word ptr [BP + -0x8]
1018:390c  051f00           ADD AX,0x1f
1018:390f  24e0             AND AL,0xe0
1018:3911  8946f6           MOV word ptr [BP + -0xa],AX
1018:3914  03c0             ADD AX,AX
1018:3916  50               PUSH AX
1018:3917  9a76830010       CALLF 0x1000:8376
1018:391c  83c402           ADD SP,0x2
1018:391f  8946fa           MOV word ptr [BP + -0x6],AX
1018:3922  8956fc           MOV word ptr [BP + -0x4],DX
1018:3925  837efe00         CMP word ptr [BP + -0x2],0x0
1018:3929  7e2c             JLE 0x1018:3957
1018:392b  c45e06           LES BX,[BP + 0x6]
1018:392e  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:3933  8b76f4           MOV SI,word ptr [BP + -0xc]
1018:3936  26c418           LES BX,ES:[BX + SI]
1018:3939  268b4720         MOV AX,word ptr ES:[BX + 0x20]
1018:393d  268b5722         MOV DX,word ptr ES:[BX + 0x22]
1018:3941  8b4efe           MOV CX,word ptr [BP + -0x2]
1018:3944  03c9             ADD CX,CX
1018:3946  1e               PUSH DS
1018:3947  8bf0             MOV SI,AX
1018:3949  8eda             MOV DS,DX
1018:394b  c47efa           LES DI,[BP + -0x6]
1018:394e  d1e9             SHR CX,0x1
1018:3950  f3a5             MOVSW.REP ES:DI,SI
1018:3952  13c9             ADC CX,CX
1018:3954  f3a4             MOVSB.REP ES:DI,SI
1018:3956  1f               POP DS
LAB_1018_3957:
1018:3957  8b5efe           MOV BX,word ptr [BP + -0x2]
1018:395a  8b4ef6           MOV CX,word ptr [BP + -0xa]
1018:395d  2bcb             SUB CX,BX
1018:395f  03db             ADD BX,BX
1018:3961  c476fa           LES SI,[BP + -0x6]
1018:3964  33c0             XOR AX,AX
1018:3966  03c9             ADD CX,CX
1018:3968  8d38             LEA DI,[BX + SI]
1018:396a  d1e9             SHR CX,0x1
1018:396c  f3ab             STOSW.REP ES:DI
1018:396e  7301             JNC 0x1018:3971
1018:3970  aa               STOSB ES:DI
LAB_1018_3971:
1018:3971  c45e06           LES BX,[BP + 0x6]
1018:3974  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:3979  8b76f4           MOV SI,word ptr [BP + -0xc]
1018:397c  26c418           LES BX,ES:[BX + SI]
1018:397f  268b4720         MOV AX,word ptr ES:[BX + 0x20]
1018:3983  268b5722         MOV DX,word ptr ES:[BX + 0x22]
1018:3987  8956f2           MOV word ptr [BP + -0xe],DX
1018:398a  0bd0             OR DX,AX
1018:398c  740c             JZ 0x1018:399a
1018:398e  ff76f2           PUSH word ptr [BP + -0xe]
1018:3991  50               PUSH AX
1018:3992  9aa4830010       CALLF 0x1000:83a4
1018:3997  83c404           ADD SP,0x4
LAB_1018_399a:
1018:399a  668b46fa         MOV EAX,dword ptr [BP + -0x6]
1018:399e  c45e06           LES BX,[BP + 0x6]
1018:39a1  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:39a6  8b76f4           MOV SI,word ptr [BP + -0xc]
1018:39a9  26c418           LES BX,ES:[BX + SI]
1018:39ac  6626894720       MOV dword ptr ES:[BX + 0x20],EAX
1018:39b1  8b46f6           MOV AX,word ptr [BP + -0xa]
1018:39b4  c45e06           LES BX,[BP + 0x6]
1018:39b7  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:39bc  26c418           LES BX,ES:[BX + SI]
1018:39bf  2689470a         MOV word ptr ES:[BX + 0xa],AX
LAB_1018_39c3:
1018:39c3  5e               POP SI
1018:39c4  5f               POP DI
1018:39c5  c9               LEAVE
1018:39c6  ca0800           RETF 0x8

; ==== vet_GetVariable ====
1018:39ca  c8020000         ENTER 0x2,0x0
1018:39ce  57               PUSH DI
1018:39cf  56               PUSH SI
1018:39d0  c55e06           LDS BX,[BP + 0x6]
1018:39d3  33c9             XOR CX,CX
1018:39d5  6683bfde0200     CMP dword ptr [BX + 0x2de],0x0
1018:39db  0f84a100         JZ 0x1018:3a80
1018:39df  8b7e14           MOV DI,word ptr [BP + 0x14]
1018:39e2  0bff             OR DI,DI
1018:39e4  0f8c9800         JL 0x1018:3a80
1018:39e8  39bfe202         CMP word ptr [BX + 0x2e2],DI
1018:39ec  0f8e9000         JLE 0x1018:3a80
1018:39f0  394e0a           CMP word ptr [BP + 0xa],CX
1018:39f3  7e5d             JLE 0x1018:3a52
1018:39f5  8b4e0a           MOV CX,word ptr [BP + 0xa]
1018:39f8  49               DEC CX
1018:39f9  03c9             ADD CX,CX
1018:39fb  c4b7de02         LES SI,[BX + 0x2de]
1018:39ff  8bc7             MOV AX,DI
1018:3a01  c1e002           SHL AX,0x2
1018:3a04  8946fe           MOV word ptr [BP + -0x2],AX
1018:3a07  03f0             ADD SI,AX
1018:3a09  26c434           LES SI,ES:[SI]
1018:3a0c  26394c0a         CMP word ptr ES:[SI + 0xa],CX
1018:3a10  7e30             JLE 0x1018:3a42
1018:3a12  03c9             ADD CX,CX
1018:3a14  c4b7de02         LES SI,[BX + 0x2de]
1018:3a18  03f0             ADD SI,AX
1018:3a1a  26c434           LES SI,ES:[SI]
1018:3a1d  26c47420         LES SI,ES:[SI + 0x20]
1018:3a21  03f1             ADD SI,CX
1018:3a23  268b04           MOV AX,word ptr ES:[SI]
1018:3a26  c47610           LES SI,[BP + 0x10]
1018:3a29  268904           MOV word ptr ES:[SI],AX
1018:3a2c  c4b7de02         LES SI,[BX + 0x2de]
1018:3a30  0376fe           ADD SI,word ptr [BP + -0x2]
1018:3a33  26c434           LES SI,ES:[SI]
1018:3a36  26c47420         LES SI,ES:[SI + 0x20]
1018:3a3a  03f1             ADD SI,CX
1018:3a3c  268b4402         MOV AX,word ptr ES:[SI + 0x2]
1018:3a40  eb35             JMP 0x1018:3a77
LAB_1018_3a42:
1018:3a42  33c0             XOR AX,AX
1018:3a44  c45e10           LES BX,[BP + 0x10]
1018:3a47  268907           MOV word ptr ES:[BX],AX
1018:3a4a  c45e0c           LES BX,[BP + 0xc]
1018:3a4d  268907           MOV word ptr ES:[BX],AX
1018:3a50  eb2b             JMP 0x1018:3a7d
LAB_1018_3a52:
1018:3a52  c4b7de02         LES SI,[BX + 0x2de]
1018:3a56  8bc7             MOV AX,DI
1018:3a58  c1e002           SHL AX,0x2
1018:3a5b  03f0             ADD SI,AX
1018:3a5d  26c434           LES SI,ES:[SI]
1018:3a60  268b4c06         MOV CX,word ptr ES:[SI + 0x6]
1018:3a64  c47610           LES SI,[BP + 0x10]
1018:3a67  26890c           MOV word ptr ES:[SI],CX
1018:3a6a  c4b7de02         LES SI,[BX + 0x2de]
1018:3a6e  03f0             ADD SI,AX
1018:3a70  26c434           LES SI,ES:[SI]
1018:3a73  268b4408         MOV AX,word ptr ES:[SI + 0x8]
LAB_1018_3a77:
1018:3a77  c4760c           LES SI,[BP + 0xc]
1018:3a7a  268904           MOV word ptr ES:[SI],AX
LAB_1018_3a7d:
1018:3a7d  b90100           MOV CX,0x1
LAB_1018_3a80:
1018:3a80  8bc1             MOV AX,CX
1018:3a82  16               PUSH SS
1018:3a83  1f               POP DS
1018:3a84  5e               POP SI
1018:3a85  5f               POP DI
1018:3a86  c9               LEAVE
1018:3a87  ca1000           RETF 0x10

; ==== vet_StoreVariable ====
1018:3a8a  c8060000         ENTER 0x6,0x0
1018:3a8e  57               PUSH DI
1018:3a8f  56               PUSH SI
1018:3a90  c47606           LES SI,[BP + 0x6]
1018:3a93  33c9             XOR CX,CX
1018:3a95  662683bcde0200   CMP dword ptr ES:[SI + 0x2de],0x0
1018:3a9c  0f843e01         JZ 0x1018:3bde
1018:3aa0  8b7e14           MOV DI,word ptr [BP + 0x14]
1018:3aa3  0bff             OR DI,DI
1018:3aa5  0f8c3501         JL 0x1018:3bde
1018:3aa9  2639bce202       CMP word ptr ES:[SI + 0x2e2],DI
1018:3aae  0f8e2c01         JLE 0x1018:3bde
1018:3ab2  394e0a           CMP word ptr [BP + 0xa],CX
1018:3ab5  0f8eaf00         JLE 0x1018:3b68
1018:3ab9  817e0a0020       CMP word ptr [BP + 0xa],0x2000
1018:3abe  0f8da600         JGE 0x1018:3b68
1018:3ac2  57               PUSH DI
1018:3ac3  ff760a           PUSH word ptr [BP + 0xa]
1018:3ac6  06               PUSH ES
1018:3ac7  56               PUSH SI
1018:3ac8  9ab0381810       CALLF 0x1018:38b0
1018:3acd  c45e10           LES BX,[BP + 0x10]
1018:3ad0  268b07           MOV AX,word ptr ES:[BX]
1018:3ad3  8946fa           MOV word ptr [BP + -0x6],AX
1018:3ad6  8e4608           MOV ES,word ptr [BP + 0x8]
1018:3ad9  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:3ade  8bcf             MOV CX,DI
1018:3ae0  c1e102           SHL CX,0x2
1018:3ae3  894efc           MOV word ptr [BP + -0x4],CX
1018:3ae6  03d9             ADD BX,CX
1018:3ae8  26c41f           LES BX,ES:[BX]
1018:3aeb  26c45f20         LES BX,ES:[BX + 0x20]
1018:3aef  8b4e0a           MOV CX,word ptr [BP + 0xa]
1018:3af2  49               DEC CX
1018:3af3  03c9             ADD CX,CX
1018:3af5  894efe           MOV word ptr [BP + -0x2],CX
1018:3af8  03c9             ADD CX,CX
1018:3afa  03d9             ADD BX,CX
1018:3afc  263907           CMP word ptr ES:[BX],AX
1018:3aff  7527             JNZ 0x1018:3b28
1018:3b01  c45e0c           LES BX,[BP + 0xc]
1018:3b04  268b07           MOV AX,word ptr ES:[BX]
1018:3b07  8e4608           MOV ES,word ptr [BP + 0x8]
1018:3b0a  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:3b0f  035efc           ADD BX,word ptr [BP + -0x4]
1018:3b12  26c41f           LES BX,ES:[BX]
1018:3b15  26c45f20         LES BX,ES:[BX + 0x20]
1018:3b19  8b4efe           MOV CX,word ptr [BP + -0x2]
1018:3b1c  03c9             ADD CX,CX
1018:3b1e  03d9             ADD BX,CX
1018:3b20  26394702         CMP word ptr ES:[BX + 0x2],AX
1018:3b24  0f84b300         JZ 0x1018:3bdb
LAB_1018_3b28:
1018:3b28  8b46fa           MOV AX,word ptr [BP + -0x6]
1018:3b2b  8e4608           MOV ES,word ptr [BP + 0x8]
1018:3b2e  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:3b33  035efc           ADD BX,word ptr [BP + -0x4]
1018:3b36  26c41f           LES BX,ES:[BX]
1018:3b39  26c45f20         LES BX,ES:[BX + 0x20]
1018:3b3d  8b4efe           MOV CX,word ptr [BP + -0x2]
1018:3b40  03c9             ADD CX,CX
1018:3b42  03d9             ADD BX,CX
1018:3b44  268907           MOV word ptr ES:[BX],AX
1018:3b47  c45e0c           LES BX,[BP + 0xc]
1018:3b4a  268b07           MOV AX,word ptr ES:[BX]
1018:3b4d  8e4608           MOV ES,word ptr [BP + 0x8]
1018:3b50  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:3b55  035efc           ADD BX,word ptr [BP + -0x4]
1018:3b58  26c41f           LES BX,ES:[BX]
1018:3b5b  26c45f20         LES BX,ES:[BX + 0x20]
1018:3b5f  03d9             ADD BX,CX
1018:3b61  26894702         MOV word ptr ES:[BX + 0x2],AX
1018:3b65  eb6a             JMP 0x1018:3bd1
LAB_1018_3b68:
1018:3b68  c45e10           LES BX,[BP + 0x10]
1018:3b6b  268b07           MOV AX,word ptr ES:[BX]
1018:3b6e  8946fa           MOV word ptr [BP + -0x6],AX
1018:3b71  8e4608           MOV ES,word ptr [BP + 0x8]
1018:3b74  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:3b79  8bcf             MOV CX,DI
1018:3b7b  c1e102           SHL CX,0x2
1018:3b7e  894efc           MOV word ptr [BP + -0x4],CX
1018:3b81  03d9             ADD BX,CX
1018:3b83  26c41f           LES BX,ES:[BX]
1018:3b86  26394706         CMP word ptr ES:[BX + 0x6],AX
1018:3b8a  7519             JNZ 0x1018:3ba5
1018:3b8c  c45e0c           LES BX,[BP + 0xc]
1018:3b8f  268b07           MOV AX,word ptr ES:[BX]
1018:3b92  8e4608           MOV ES,word ptr [BP + 0x8]
1018:3b95  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:3b9a  03d9             ADD BX,CX
1018:3b9c  26c41f           LES BX,ES:[BX]
1018:3b9f  26394708         CMP word ptr ES:[BX + 0x8],AX
1018:3ba3  7436             JZ 0x1018:3bdb
LAB_1018_3ba5:
1018:3ba5  8b46fa           MOV AX,word ptr [BP + -0x6]
1018:3ba8  8e4608           MOV ES,word ptr [BP + 0x8]
1018:3bab  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:3bb0  03d9             ADD BX,CX
1018:3bb2  26c41f           LES BX,ES:[BX]
1018:3bb5  26894706         MOV word ptr ES:[BX + 0x6],AX
1018:3bb9  c45e0c           LES BX,[BP + 0xc]
1018:3bbc  268b07           MOV AX,word ptr ES:[BX]
1018:3bbf  8e4608           MOV ES,word ptr [BP + 0x8]
1018:3bc2  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:3bc7  035efc           ADD BX,word ptr [BP + -0x4]
1018:3bca  26c41f           LES BX,ES:[BX]
1018:3bcd  26894708         MOV word ptr ES:[BX + 0x8],AX
LAB_1018_3bd1:
1018:3bd1  8e4608           MOV ES,word ptr [BP + 0x8]
1018:3bd4  26c784d6020100   MOV word ptr ES:[SI + 0x2d6],0x1
LAB_1018_3bdb:
1018:3bdb  b90100           MOV CX,0x1
LAB_1018_3bde:
1018:3bde  8bc1             MOV AX,CX
1018:3be0  5e               POP SI
1018:3be1  5f               POP DI
1018:3be2  c9               LEAVE
1018:3be3  ca1000           RETF 0x10

; ==== vepfn_MedalHelper ====
1018:3be6  c8080000         ENTER 0x8,0x0
1018:3bea  57               PUSH DI
1018:3beb  56               PUSH SI
1018:3bec  f6069d2501       TEST byte ptr [0x259d],0x1
1018:3bf1  751e             JNZ 0x1018:3c11
1018:3bf3  800e9d2501       OR byte ptr [0x259d],0x1
1018:3bf8  682810           PUSH 0x1028
1018:3bfb  68d000           PUSH 0xd0
1018:3bfe  9aeeaa1010       CALLF 0x1010:aaee
1018:3c03  681810           PUSH 0x1018
1018:3c06  683479           PUSH 0x7934
1018:3c09  9a2c3b0010       CALLF 0x1000:3b2c
1018:3c0e  83c404           ADD SP,0x4
LAB_1018_3c11:
1018:3c11  66ff760e         PUSH dword ptr [BP + 0xe]
1018:3c15  682810           PUSH 0x1028
1018:3c18  68d000           PUSH 0xd0
1018:3c1b  9a94b21010       CALLF 0x1010:b294
1018:3c20  c45e06           LES BX,[BP + 0x6]
1018:3c23  662683bfde0200   CMP dword ptr ES:[BX + 0x2de],0x0
1018:3c2a  0f848800         JZ 0x1018:3cb6
1018:3c2e  c746fe0000       MOV word ptr [BP + -0x2],0x0
1018:3c33  268b9fe202       MOV BX,word ptr ES:[BX + 0x2e2]
1018:3c38  4b               DEC BX
1018:3c39  787b             JS 0x1018:3cb6
1018:3c3b  895efc           MOV word ptr [BP + -0x4],BX
1018:3c3e  8b760a           MOV SI,word ptr [BP + 0xa]
LAB_1018_3c41:
1018:3c41  8b46fc           MOV AX,word ptr [BP + -0x4]
1018:3c44  0346fe           ADD AX,word ptr [BP + -0x2]
1018:3c47  d1f8             SAR AX,0x1
1018:3c49  8e460c           MOV ES,word ptr [BP + 0xc]
1018:3c4c  268904           MOV word ptr ES:[SI],AX
1018:3c4f  682810           PUSH 0x1028
1018:3c52  68d000           PUSH 0xd0
1018:3c55  8e460c           MOV ES,word ptr [BP + 0xc]
1018:3c58  8cc0             MOV AX,ES
1018:3c5a  c45e06           LES BX,[BP + 0x6]
1018:3c5d  50               PUSH AX
1018:3c5e  8d87de02         LEA AX,[BX + 0x2de]
1018:3c62  8946f8           MOV word ptr [BP + -0x8],AX
1018:3c65  58               POP AX
1018:3c66  8b5ef8           MOV BX,word ptr [BP + -0x8]
1018:3c69  268b0f           MOV CX,word ptr ES:[BX]
1018:3c6c  268b5702         MOV DX,word ptr ES:[BX + 0x2]
1018:3c70  8ec0             MOV ES,AX
1018:3c72  268b1c           MOV BX,word ptr ES:[SI]
1018:3c75  c1e302           SHL BX,0x2
1018:3c78  8ec2             MOV ES,DX
1018:3c7a  03d9             ADD BX,CX
1018:3c7c  26c41f           LES BX,ES:[BX]
1018:3c7f  6626ff37         PUSH dword ptr ES:[BX]
1018:3c83  9a18b11010       CALLF 0x1010:b118
1018:3c88  8bf8             MOV DI,AX
1018:3c8a  0bf8             OR DI,AX
1018:3c8c  7422             JZ 0x1018:3cb0
1018:3c8e  8e460c           MOV ES,word ptr [BP + 0xc]
1018:3c91  0bff             OR DI,DI
1018:3c93  7e09             JLE 0x1018:3c9e
1018:3c95  268b04           MOV AX,word ptr ES:[SI]
1018:3c98  48               DEC AX
1018:3c99  8946fc           MOV word ptr [BP + -0x4],AX
1018:3c9c  eb07             JMP 0x1018:3ca5
LAB_1018_3c9e:
1018:3c9e  268b04           MOV AX,word ptr ES:[SI]
1018:3ca1  40               INC AX
1018:3ca2  8946fe           MOV word ptr [BP + -0x2],AX
LAB_1018_3ca5:
1018:3ca5  8b46fe           MOV AX,word ptr [BP + -0x2]
1018:3ca8  3946fc           CMP word ptr [BP + -0x4],AX
1018:3cab  7d94             JGE 0x1018:3c41
1018:3cad  eb07             JMP 0x1018:3cb6
LAB_1018_3cb0:
1018:3cb0  bb0100           MOV BX,0x1
1018:3cb3  eb12             JMP 0x1018:3cc7
LAB_1018_3cb6:
1018:3cb6  c45e06           LES BX,[BP + 0x6]
1018:3cb9  268b87e202       MOV AX,word ptr ES:[BX + 0x2e2]
1018:3cbe  40               INC AX
1018:3cbf  c45e0a           LES BX,[BP + 0xa]
1018:3cc2  268907           MOV word ptr ES:[BX],AX
1018:3cc5  33db             XOR BX,BX
LAB_1018_3cc7:
1018:3cc7  8bc3             MOV AX,BX
1018:3cc9  5e               POP SI
1018:3cca  5f               POP DI
1018:3ccb  c9               LEAVE
1018:3ccc  ca0c00           RETF 0xc

; ==== vet_ReadOperator ====
1018:3cd0  c8040000         ENTER 0x4,0x0
1018:3cd4  57               PUSH DI
1018:3cd5  56               PUSH SI
1018:3cd6  8b761a           MOV SI,word ptr [BP + 0x1a]
1018:3cd9  8b7e0a           MOV DI,word ptr [BP + 0xa]
1018:3cdc  8e461c           MOV ES,word ptr [BP + 0x1c]
1018:3cdf  33c0             XOR AX,AX
1018:3ce1  268804           MOV byte ptr ES:[SI],AL
1018:3ce4  c45e12           LES BX,[BP + 0x12]
1018:3ce7  268907           MOV word ptr ES:[BX],AX
1018:3cea  c45e16           LES BX,[BP + 0x16]
1018:3ced  268907           MOV word ptr ES:[BX],AX
1018:3cf0  c45e0e           LES BX,[BP + 0xe]
1018:3cf3  268907           MOV word ptr ES:[BX],AX
1018:3cf6  8e460c           MOV ES,word ptr [BP + 0xc]
1018:3cf9  268905           MOV word ptr ES:[DI],AX
1018:3cfc  8d4eff           LEA CX,[BP + -0x1]
1018:3cff  16               PUSH SS
1018:3d00  51               PUSH CX
1018:3d01  66ff761e         PUSH dword ptr [BP + 0x1e]
1018:3d05  9a08d71010       CALLF 0x1010:d708
1018:3d0a  8946fc           MOV word ptr [BP + -0x4],AX
1018:3d0d  0bc0             OR AX,AX
1018:3d0f  0f844301         JZ 0x1018:3e56
1018:3d13  807eff87         CMP byte ptr [BP + -0x1],0x87
1018:3d17  7505             JNZ 0x1018:3d1e
1018:3d19  b80100           MOV AX,0x1
1018:3d1c  eb02             JMP 0x1018:3d20
LAB_1018_3d1e:
1018:3d1e  33c0             XOR AX,AX
LAB_1018_3d20:
1018:3d20  8946fc           MOV word ptr [BP + -0x4],AX
1018:3d23  0bc0             OR AX,AX
1018:3d25  0f842d01         JZ 0x1018:3e56
1018:3d29  8d46ff           LEA AX,[BP + -0x1]
1018:3d2c  16               PUSH SS
1018:3d2d  50               PUSH AX
1018:3d2e  66ff761e         PUSH dword ptr [BP + 0x1e]
1018:3d32  9a08d71010       CALLF 0x1010:d708
1018:3d37  8946fc           MOV word ptr [BP + -0x4],AX
1018:3d3a  0bc0             OR AX,AX
1018:3d3c  0f841601         JZ 0x1018:3e56
1018:3d40  8a46ff           MOV AL,byte ptr [BP + -0x1]
1018:3d43  247f             AND AL,0x7f
1018:3d45  8e461c           MOV ES,word ptr [BP + 0x1c]
1018:3d48  268804           MOV byte ptr ES:[SI],AL
1018:3d4b  8d46ff           LEA AX,[BP + -0x1]
1018:3d4e  16               PUSH SS
1018:3d4f  50               PUSH AX
1018:3d50  66ff761e         PUSH dword ptr [BP + 0x1e]
1018:3d54  9a08d71010       CALLF 0x1010:d708
1018:3d59  0bc0             OR AX,AX
1018:3d5b  746b             JZ 0x1018:3dc8
1018:3d5d  8e461c           MOV ES,word ptr [BP + 0x1c]
1018:3d60  f646ff01         TEST byte ptr [BP + -0x1],0x1
1018:3d64  7407             JZ 0x1018:3d6d
1018:3d66  c55e12           LDS BX,[BP + 0x12]
1018:3d69  c7070100         MOV word ptr [BX],0x1
LAB_1018_3d6d:
1018:3d6d  f646ff04         TEST byte ptr [BP + -0x1],0x4
1018:3d71  7407             JZ 0x1018:3d7a
1018:3d73  c55e16           LDS BX,[BP + 0x16]
1018:3d76  c7070100         MOV word ptr [BX],0x1
LAB_1018_3d7a:
1018:3d7a  f646ff02         TEST byte ptr [BP + -0x1],0x2
1018:3d7e  7407             JZ 0x1018:3d87
1018:3d80  c55e0e           LDS BX,[BP + 0xe]
1018:3d83  c7070100         MOV word ptr [BX],0x1
LAB_1018_3d87:
1018:3d87  c55e12           LDS BX,[BP + 0x12]
1018:3d8a  833f00           CMP word ptr [BX],0x0
1018:3d8d  740a             JZ 0x1018:3d99
1018:3d8f  26803c00         CMP byte ptr ES:[SI],0x0
1018:3d93  7504             JNZ 0x1018:3d99
1018:3d95  26c6043d         MOV byte ptr ES:[SI],0x3d
LAB_1018_3d99:
1018:3d99  c55e06           LDS BX,[BP + 0x6]
1018:3d9c  83bfbe0000       CMP word ptr [BX + 0xbe],0x0
1018:3da1  0f848d00         JZ 0x1018:3e32
1018:3da5  268a04           MOV AL,byte ptr ES:[SI]
1018:3da8  2ae4             SUB AH,AH
1018:3daa  3d7c00           CMP AX,0x7c
1018:3dad  7479             JZ 0x1018:3e28
1018:3daf  0f87a300         JA 0x1018:3e56
1018:3db3  3c2d             CMP AL,0x2d
1018:3db5  7449             JZ 0x1018:3e00
1018:3db7  7f15             JG 0x1018:3dce
1018:3db9  2c26             SUB AL,0x26
1018:3dbb  7425             JZ 0x1018:3de2
1018:3dbd  2c04             SUB AL,0x4
1018:3dbf  742b             JZ 0x1018:3dec
1018:3dc1  fec8             DEC AL
1018:3dc3  743b             JZ 0x1018:3e00
1018:3dc5  e98e00           JMP 0x1018:3e56
LAB_1018_3dc8:
1018:3dc8  8e461c           MOV ES,word ptr [BP + 0x1c]
1018:3dcb  ebba             JMP 0x1018:3d87
LAB_1018_3dce:
1018:3dce  2c2f             SUB AL,0x2f
1018:3dd0  741a             JZ 0x1018:3dec
1018:3dd2  2c0d             SUB AL,0xd
1018:3dd4  743e             JZ 0x1018:3e14
1018:3dd6  fec8             DEC AL
1018:3dd8  7444             JZ 0x1018:3e1e
1018:3dda  fec8             DEC AL
1018:3ddc  7436             JZ 0x1018:3e14
1018:3dde  eb76             JMP 0x1018:3e56
LAB_1018_3de2:
1018:3de2  8e460c           MOV ES,word ptr [BP + 0xc]
1018:3de5  26c7050400       MOV word ptr ES:[DI],0x4
1018:3dea  eb6a             JMP 0x1018:3e56
LAB_1018_3dec:
1018:3dec  c45e12           LES BX,[BP + 0x12]
1018:3def  26833f00         CMP word ptr ES:[BX],0x0
1018:3df3  7559             JNZ 0x1018:3e4e
1018:3df5  8e460c           MOV ES,word ptr [BP + 0xc]
1018:3df8  26c7050c00       MOV word ptr ES:[DI],0xc
1018:3dfd  eb57             JMP 0x1018:3e56
LAB_1018_3e00:
1018:3e00  c45e12           LES BX,[BP + 0x12]
1018:3e03  26833f00         CMP word ptr ES:[BX],0x0
1018:3e07  7545             JNZ 0x1018:3e4e
1018:3e09  8e460c           MOV ES,word ptr [BP + 0xc]
1018:3e0c  26c7050b00       MOV word ptr ES:[DI],0xb
1018:3e11  eb43             JMP 0x1018:3e56
LAB_1018_3e14:
1018:3e14  8e460c           MOV ES,word ptr [BP + 0xc]
1018:3e17  26c7050900       MOV word ptr ES:[DI],0x9
1018:3e1c  eb38             JMP 0x1018:3e56
LAB_1018_3e1e:
1018:3e1e  8e460c           MOV ES,word ptr [BP + 0xc]
1018:3e21  26c7050800       MOV word ptr ES:[DI],0x8
1018:3e26  eb2e             JMP 0x1018:3e56
LAB_1018_3e28:
1018:3e28  8e460c           MOV ES,word ptr [BP + 0xc]
1018:3e2b  26c7050300       MOV word ptr ES:[DI],0x3
1018:3e30  eb24             JMP 0x1018:3e56
LAB_1018_3e32:
1018:3e32  26803c00         CMP byte ptr ES:[SI],0x0
1018:3e36  741e             JZ 0x1018:3e56
1018:3e38  26803c26         CMP byte ptr ES:[SI],0x26
1018:3e3c  7410             JZ 0x1018:3e4e
1018:3e3e  26803c7c         CMP byte ptr ES:[SI],0x7c
1018:3e42  740a             JZ 0x1018:3e4e
1018:3e44  8e460c           MOV ES,word ptr [BP + 0xc]
1018:3e47  26c7050200       MOV word ptr ES:[DI],0x2
1018:3e4c  eb08             JMP 0x1018:3e56
LAB_1018_3e4e:
1018:3e4e  8e460c           MOV ES,word ptr [BP + 0xc]
1018:3e51  26c7050100       MOV word ptr ES:[DI],0x1
LAB_1018_3e56:
1018:3e56  8b46fc           MOV AX,word ptr [BP + -0x4]
1018:3e59  16               PUSH SS
1018:3e5a  1f               POP DS
1018:3e5b  5e               POP SI
1018:3e5c  5f               POP DI
1018:3e5d  c9               LEAVE
1018:3e5e  ca1c00           RETF 0x1c

; ==== vet_EvalExpression ====
1018:3e62  c8160000         ENTER 0x16,0x0
1018:3e66  57               PUSH DI
1018:3e67  56               PUSH SI
1018:3e68  8b7e14           MOV DI,word ptr [BP + 0x14]
1018:3e6b  ff7616           PUSH word ptr [BP + 0x16]
1018:3e6e  57               PUSH DI
1018:3e6f  9a82d81010       CALLF 0x1010:d882
1018:3e74  8946f4           MOV word ptr [BP + -0xc],AX
1018:3e77  ff7610           PUSH word ptr [BP + 0x10]
1018:3e7a  ff7616           PUSH word ptr [BP + 0x16]
1018:3e7d  57               PUSH DI
1018:3e7e  9aecd81010       CALLF 0x1010:d8ec
1018:3e83  ff7612           PUSH word ptr [BP + 0x12]
1018:3e86  ff7616           PUSH word ptr [BP + 0x16]
1018:3e89  57               PUSH DI
1018:3e8a  9abcd81010       CALLF 0x1010:d8bc
1018:3e8f  33f6             XOR SI,SI
1018:3e91  ff7616           PUSH word ptr [BP + 0x16]
1018:3e94  57               PUSH DI
1018:3e95  9a74d81010       CALLF 0x1010:d874
1018:3e9a  8946fa           MOV word ptr [BP + -0x6],AX
1018:3e9d  8d46ff           LEA AX,[BP + -0x1]
1018:3ea0  16               PUSH SS
1018:3ea1  50               PUSH AX
1018:3ea2  ff7616           PUSH word ptr [BP + 0x16]
1018:3ea5  57               PUSH DI
1018:3ea6  9a08d71010       CALLF 0x1010:d708
1018:3eab  0bc0             OR AX,AX
1018:3ead  742e             JZ 0x1018:3edd
1018:3eaf  807eff89         CMP byte ptr [BP + -0x1],0x89
1018:3eb3  7528             JNZ 0x1018:3edd
1018:3eb5  8d46ff           LEA AX,[BP + -0x1]
1018:3eb8  16               PUSH SS
1018:3eb9  50               PUSH AX
1018:3eba  ff7616           PUSH word ptr [BP + 0x16]
1018:3ebd  57               PUSH DI
1018:3ebe  9a08d71010       CALLF 0x1010:d708
1018:3ec3  8a46ff           MOV AL,byte ptr [BP + -0x1]
1018:3ec6  247f             AND AL,0x7f
1018:3ec8  3c28             CMP AL,0x28
1018:3eca  7511             JNZ 0x1018:3edd
1018:3ecc  8d46fe           LEA AX,[BP + -0x2]
1018:3ecf  16               PUSH SS
1018:3ed0  50               PUSH AX
1018:3ed1  ff7616           PUSH word ptr [BP + 0x16]
1018:3ed4  57               PUSH DI
1018:3ed5  9a08d71010       CALLF 0x1010:d708
1018:3eda  be0100           MOV SI,0x1
LAB_1018_3edd:
1018:3edd  0bf6             OR SI,SI
1018:3edf  7511             JNZ 0x1018:3ef2
1018:3ee1  ff76fa           PUSH word ptr [BP + -0x6]
1018:3ee4  ff7616           PUSH word ptr [BP + 0x16]
1018:3ee7  57               PUSH DI
1018:3ee8  9abcd81010       CALLF 0x1010:d8bc
1018:3eed  8976fc           MOV word ptr [BP + -0x4],SI
1018:3ef0  eb0c             JMP 0x1018:3efe
LAB_1018_3ef2:
1018:3ef2  ff7616           PUSH word ptr [BP + 0x16]
1018:3ef5  57               PUSH DI
1018:3ef6  9a74d81010       CALLF 0x1010:d874
1018:3efb  8946fc           MOV word ptr [BP + -0x4],AX
LAB_1018_3efe:
1018:3efe  837efc00         CMP word ptr [BP + -0x4],0x0
1018:3f02  7e58             JLE 0x1018:3f5c
1018:3f04  8b7606           MOV SI,word ptr [BP + 0x6]
1018:3f07  ff7616           PUSH word ptr [BP + 0x16]
1018:3f0a  57               PUSH DI
1018:3f0b  666829002800     PUSH 0x280029
1018:3f11  ff7608           PUSH word ptr [BP + 0x8]
1018:3f14  56               PUSH SI
1018:3f15  9a68341810       CALLF 0x1018:3468
1018:3f1a  8946fe           MOV word ptr [BP + -0x2],AX
1018:3f1d  ff7616           PUSH word ptr [BP + 0x16]
1018:3f20  57               PUSH DI
1018:3f21  9a74d81010       CALLF 0x1010:d874
1018:3f26  8946f6           MOV word ptr [BP + -0xa],AX
1018:3f29  8b46fc           MOV AX,word ptr [BP + -0x4]
1018:3f2c  3946fe           CMP word ptr [BP + -0x2],AX
1018:3f2f  7e1a             JLE 0x1018:3f4b
1018:3f31  ff7616           PUSH word ptr [BP + 0x16]
1018:3f34  57               PUSH DI
1018:3f35  50               PUSH AX
1018:3f36  ff76fe           PUSH word ptr [BP + -0x2]
1018:3f39  6a00             PUSH 0x0
1018:3f3b  66ff760a         PUSH dword ptr [BP + 0xa]
1018:3f3f  ff7608           PUSH word ptr [BP + 0x8]
1018:3f42  56               PUSH SI
1018:3f43  9a623e1810       CALLF 0x1018:3e62
1018:3f48  8946fa           MOV word ptr [BP + -0x6],AX
LAB_1018_3f4b:
1018:3f4b  ff76f6           PUSH word ptr [BP + -0xa]
1018:3f4e  ff7616           PUSH word ptr [BP + 0x16]
1018:3f51  57               PUSH DI
1018:3f52  9abcd81010       CALLF 0x1010:d8bc
1018:3f57  8b760a           MOV SI,word ptr [BP + 0xa]
1018:3f5a  eb17             JMP 0x1018:3f73
LAB_1018_3f5c:
1018:3f5c  8b760a           MOV SI,word ptr [BP + 0xa]
1018:3f5f  ff7616           PUSH word ptr [BP + 0x16]
1018:3f62  57               PUSH DI
1018:3f63  ff760c           PUSH word ptr [BP + 0xc]
1018:3f66  56               PUSH SI
1018:3f67  66ff7606         PUSH dword ptr [BP + 0x6]
1018:3f6b  9a24351810       CALLF 0x1018:3524
1018:3f70  8946fa           MOV word ptr [BP + -0x6],AX
LAB_1018_3f73:
1018:3f73  ff7616           PUSH word ptr [BP + 0x16]
1018:3f76  57               PUSH DI
1018:3f77  9a74d81010       CALLF 0x1010:d874
1018:3f7c  8946f6           MOV word ptr [BP + -0xa],AX
1018:3f7f  837efa00         CMP word ptr [BP + -0x6],0x0
1018:3f83  0f844301         JZ 0x1018:40ca
LAB_1018_3f87:
1018:3f87  66ff7614         PUSH dword ptr [BP + 0x14]
1018:3f8b  8d46f9           LEA AX,[BP + -0x7]
1018:3f8e  16               PUSH SS
1018:3f8f  50               PUSH AX
1018:3f90  8d46ea           LEA AX,[BP + -0x16]
1018:3f93  16               PUSH SS
1018:3f94  50               PUSH AX
1018:3f95  8d46f0           LEA AX,[BP + -0x10]
1018:3f98  16               PUSH SS
1018:3f99  50               PUSH AX
1018:3f9a  8d46ec           LEA AX,[BP + -0x14]
1018:3f9d  16               PUSH SS
1018:3f9e  50               PUSH AX
1018:3f9f  8d46ee           LEA AX,[BP + -0x12]
1018:3fa2  16               PUSH SS
1018:3fa3  50               PUSH AX
1018:3fa4  66ff7606         PUSH dword ptr [BP + 0x6]
1018:3fa8  9ad03c1810       CALLF 0x1018:3cd0
1018:3fad  8bf8             MOV DI,AX
1018:3faf  0bf8             OR DI,AX
1018:3fb1  743d             JZ 0x1018:3ff0
1018:3fb3  8b460e           MOV AX,word ptr [BP + 0xe]
1018:3fb6  3946ee           CMP word ptr [BP + -0x12],AX
1018:3fb9  7e33             JLE 0x1018:3fee
1018:3fbb  66ff7614         PUSH dword ptr [BP + 0x14]
1018:3fbf  66ff7614         PUSH dword ptr [BP + 0x14]
1018:3fc3  9a74d81010       CALLF 0x1010:d874
1018:3fc8  50               PUSH AX
1018:3fc9  ff7610           PUSH word ptr [BP + 0x10]
1018:3fcc  ff76ee           PUSH word ptr [BP + -0x12]
1018:3fcf  8d46f2           LEA AX,[BP + -0xe]
1018:3fd2  16               PUSH SS
1018:3fd3  50               PUSH AX
1018:3fd4  66ff7606         PUSH dword ptr [BP + 0x6]
1018:3fd8  9a623e1810       CALLF 0x1018:3e62
1018:3fdd  8bf8             MOV DI,AX
1018:3fdf  66ff7614         PUSH dword ptr [BP + 0x14]
1018:3fe3  9a74d81010       CALLF 0x1010:d874
1018:3fe8  8946f6           MOV word ptr [BP + -0xa],AX
1018:3feb  eb03             JMP 0x1018:3ff0
LAB_1018_3fee:
1018:3fee  33ff             XOR DI,DI
LAB_1018_3ff0:
1018:3ff0  8e460c           MOV ES,word ptr [BP + 0xc]
1018:3ff3  0bff             OR DI,DI
1018:3ff5  0f84c800         JZ 0x1018:40c1
1018:3ff9  837eec00         CMP word ptr [BP + -0x14],0x0
1018:3ffd  7403             JZ 0x1018:4002
1018:3fff  f75ef2           NEG word ptr [BP + -0xe]
LAB_1018_4002:
1018:4002  8a46f9           MOV AL,byte ptr [BP + -0x7]
1018:4005  2ae4             SUB AH,AH
1018:4007  3d7c00           CMP AX,0x7c
1018:400a  0f84a200         JZ 0x1018:40b0
1018:400e  7716             JA 0x1018:4026
1018:4010  3c2d             CMP AL,0x2d
1018:4012  745e             JZ 0x1018:4072
1018:4014  7f24             JG 0x1018:403a
1018:4016  2c21             SUB AL,0x21
1018:4018  7432             JZ 0x1018:404c
1018:401a  2c05             SUB AL,0x5
1018:401c  7438             JZ 0x1018:4056
1018:401e  2c04             SUB AL,0x4
1018:4020  743c             JZ 0x1018:405e
1018:4022  fec8             DEC AL
1018:4024  7444             JZ 0x1018:406a
LAB_1018_4026:
1018:4026  837ef000         CMP word ptr [BP + -0x10],0x0
1018:402a  0f849300         JZ 0x1018:40c1
LAB_1018_402e:
1018:402e  8b46f2           MOV AX,word ptr [BP + -0xe]
1018:4031  263904           CMP word ptr ES:[SI],AX
1018:4034  7569             JNZ 0x1018:409f
1018:4036  e98300           JMP 0x1018:40bc
LAB_1018_403a:
1018:403a  2c2f             SUB AL,0x2f
1018:403c  743c             JZ 0x1018:407a
1018:403e  2c0d             SUB AL,0xd
1018:4040  744a             JZ 0x1018:408c
1018:4042  fec8             DEC AL
1018:4044  74e8             JZ 0x1018:402e
1018:4046  fec8             DEC AL
1018:4048  745c             JZ 0x1018:40a6
1018:404a  ebda             JMP 0x1018:4026
LAB_1018_404c:
1018:404c  8b46f2           MOV AX,word ptr [BP + -0xe]
1018:404f  263904           CMP word ptr ES:[SI],AX
1018:4052  744b             JZ 0x1018:409f
1018:4054  eb66             JMP 0x1018:40bc
LAB_1018_4056:
1018:4056  26833c64         CMP word ptr ES:[SI],0x64
1018:405a  7c43             JL 0x1018:409f
1018:405c  eb58             JMP 0x1018:40b6
LAB_1018_405e:
1018:405e  8b46f2           MOV AX,word ptr [BP + -0xe]
1018:4061  26f72c           IMUL word ptr ES:[SI]
LAB_1018_4064:
1018:4064  268904           MOV word ptr ES:[SI],AX
1018:4067  eb58             JMP 0x1018:40c1
LAB_1018_406a:
1018:406a  8b46f2           MOV AX,word ptr [BP + -0xe]
1018:406d  260104           ADD word ptr ES:[SI],AX
1018:4070  eb4f             JMP 0x1018:40c1
LAB_1018_4072:
1018:4072  8b46f2           MOV AX,word ptr [BP + -0xe]
1018:4075  262904           SUB word ptr ES:[SI],AX
1018:4078  eb47             JMP 0x1018:40c1
LAB_1018_407a:
1018:407a  837ef200         CMP word ptr [BP + -0xe],0x0
1018:407e  7441             JZ 0x1018:40c1
1018:4080  8b4ef2           MOV CX,word ptr [BP + -0xe]
1018:4083  268b04           MOV AX,word ptr ES:[SI]
1018:4086  99               CWD
1018:4087  f7f9             IDIV CX
1018:4089  ebd9             JMP 0x1018:4064
LAB_1018_408c:
1018:408c  8b46f2           MOV AX,word ptr [BP + -0xe]
1018:408f  263904           CMP word ptr ES:[SI],AX
1018:4092  7c28             JL 0x1018:40bc
LAB_1018_4094:
1018:4094  837ef000         CMP word ptr [BP + -0x10],0x0
1018:4098  7405             JZ 0x1018:409f
1018:409a  263904           CMP word ptr ES:[SI],AX
1018:409d  741d             JZ 0x1018:40bc
LAB_1018_409f:
1018:409f  26c7040000       MOV word ptr ES:[SI],0x0
1018:40a4  eb1b             JMP 0x1018:40c1
LAB_1018_40a6:
1018:40a6  8b46f2           MOV AX,word ptr [BP + -0xe]
1018:40a9  263904           CMP word ptr ES:[SI],AX
1018:40ac  7f0e             JG 0x1018:40bc
1018:40ae  ebe4             JMP 0x1018:4094
LAB_1018_40b0:
1018:40b0  26833c64         CMP word ptr ES:[SI],0x64
1018:40b4  7d06             JGE 0x1018:40bc
LAB_1018_40b6:
1018:40b6  837ef264         CMP word ptr [BP + -0xe],0x64
1018:40ba  7ce3             JL 0x1018:409f
LAB_1018_40bc:
1018:40bc  26c7046400       MOV word ptr ES:[SI],0x64
LAB_1018_40c1:
1018:40c1  0bff             OR DI,DI
1018:40c3  0f85c0fe         JNZ 0x1018:3f87
1018:40c7  8b7e14           MOV DI,word ptr [BP + 0x14]
LAB_1018_40ca:
1018:40ca  ff76f4           PUSH word ptr [BP + -0xc]
1018:40cd  ff7616           PUSH word ptr [BP + 0x16]
1018:40d0  57               PUSH DI
1018:40d1  9aecd81010       CALLF 0x1010:d8ec
1018:40d6  ff76f6           PUSH word ptr [BP + -0xa]
1018:40d9  ff7616           PUSH word ptr [BP + 0x16]
1018:40dc  57               PUSH DI
1018:40dd  9abcd81010       CALLF 0x1010:d8bc
1018:40e2  8b46fa           MOV AX,word ptr [BP + -0x6]
1018:40e5  5e               POP SI
1018:40e6  5f               POP DI
1018:40e7  c9               LEAVE
1018:40e8  ca1200           RETF 0x12

; ==== vet_ExecStatement ====
1018:40ec  c8220000         ENTER 0x22,0x0
1018:40f0  57               PUSH DI
1018:40f1  56               PUSH SI
1018:40f2  f6069e2501       TEST byte ptr [0x259e],0x1
1018:40f7  751e             JNZ 0x1018:4117
1018:40f9  800e9e2501       OR byte ptr [0x259e],0x1
1018:40fe  682810           PUSH 0x1028
1018:4101  68dc00           PUSH 0xdc
1018:4104  9aeeaa1010       CALLF 0x1010:aaee
1018:4109  681810           PUSH 0x1018
1018:410c  682879           PUSH 0x7928
1018:410f  9a2c3b0010       CALLF 0x1000:3b2c
1018:4114  83c404           ADD SP,0x4
LAB_1018_4117:
1018:4117  8b7e0a           MOV DI,word ptr [BP + 0xa]
1018:411a  ff760c           PUSH word ptr [BP + 0xc]
1018:411d  57               PUSH DI
1018:411e  9a74d81010       CALLF 0x1010:d874
1018:4123  8946f4           MOV word ptr [BP + -0xc],AX
1018:4126  33c0             XOR AX,AX
1018:4128  8946ee           MOV word ptr [BP + -0x12],AX
1018:412b  8946f0           MOV word ptr [BP + -0x10],AX
1018:412e  8d4efc           LEA CX,[BP + -0x4]
1018:4131  16               PUSH SS
1018:4132  51               PUSH CX
1018:4133  ff760c           PUSH word ptr [BP + 0xc]
1018:4136  57               PUSH DI
1018:4137  9a08d71010       CALLF 0x1010:d708
1018:413c  8bf0             MOV SI,AX
1018:413e  0bf0             OR SI,AX
1018:4140  7408             JZ 0x1018:414a
1018:4142  807efc83         CMP byte ptr [BP + -0x4],0x83
1018:4146  7402             JZ 0x1018:414a
1018:4148  33f6             XOR SI,SI
LAB_1018_414a:
1018:414a  0bf6             OR SI,SI
1018:414c  7410             JZ 0x1018:415e
1018:414e  8d46ec           LEA AX,[BP + -0x14]
1018:4151  16               PUSH SS
1018:4152  50               PUSH AX
1018:4153  ff760c           PUSH word ptr [BP + 0xc]
1018:4156  57               PUSH DI
1018:4157  9ac4d71010       CALLF 0x1010:d7c4
1018:415c  8bf0             MOV SI,AX
LAB_1018_415e:
1018:415e  0bf6             OR SI,SI
1018:4160  0f840201         JZ 0x1018:4266
1018:4164  ff760c           PUSH word ptr [BP + 0xc]
1018:4167  57               PUSH DI
1018:4168  9a74d81010       CALLF 0x1010:d874
1018:416d  8946f6           MOV word ptr [BP + -0xa],AX
1018:4170  33f6             XOR SI,SI
1018:4172  8976e6           MOV word ptr [BP + -0x1a],SI
1018:4175  8976ea           MOV word ptr [BP + -0x16],SI
1018:4178  ff760c           PUSH word ptr [BP + 0xc]
1018:417b  57               PUSH DI
1018:417c  9a74d81010       CALLF 0x1010:d874
1018:4181  8946f8           MOV word ptr [BP + -0x8],AX
1018:4184  8d46ff           LEA AX,[BP + -0x1]
1018:4187  16               PUSH SS
1018:4188  50               PUSH AX
1018:4189  ff760c           PUSH word ptr [BP + 0xc]
1018:418c  57               PUSH DI
1018:418d  9a08d71010       CALLF 0x1010:d708
1018:4192  0bc0             OR AX,AX
1018:4194  742e             JZ 0x1018:41c4
1018:4196  807eff89         CMP byte ptr [BP + -0x1],0x89
1018:419a  7528             JNZ 0x1018:41c4
1018:419c  8d46ff           LEA AX,[BP + -0x1]
1018:419f  16               PUSH SS
1018:41a0  50               PUSH AX
1018:41a1  ff760c           PUSH word ptr [BP + 0xc]
1018:41a4  57               PUSH DI
1018:41a5  9a08d71010       CALLF 0x1010:d708
1018:41aa  8a46ff           MOV AL,byte ptr [BP + -0x1]
1018:41ad  247f             AND AL,0x7f
1018:41af  3c5b             CMP AL,0x5b
1018:41b1  7511             JNZ 0x1018:41c4
1018:41b3  8d46fe           LEA AX,[BP + -0x2]
1018:41b6  16               PUSH SS
1018:41b7  50               PUSH AX
1018:41b8  ff760c           PUSH word ptr [BP + 0xc]
1018:41bb  57               PUSH DI
1018:41bc  9a08d71010       CALLF 0x1010:d708
1018:41c1  be0100           MOV SI,0x1
LAB_1018_41c4:
1018:41c4  0bf6             OR SI,SI
1018:41c6  7512             JNZ 0x1018:41da
1018:41c8  ff76f8           PUSH word ptr [BP + -0x8]
1018:41cb  ff760c           PUSH word ptr [BP + 0xc]
1018:41ce  57               PUSH DI
1018:41cf  9abcd81010       CALLF 0x1010:d8bc
1018:41d4  8976fa           MOV word ptr [BP + -0x6],SI
1018:41d7  eb0d             JMP 0x1018:41e6
LAB_1018_41da:
1018:41da  ff760c           PUSH word ptr [BP + 0xc]
1018:41dd  57               PUSH DI
1018:41de  9a74d81010       CALLF 0x1010:d874
1018:41e3  8946fa           MOV word ptr [BP + -0x6],AX
LAB_1018_41e6:
1018:41e6  837efa00         CMP word ptr [BP + -0x6],0x0
1018:41ea  7e47             JLE 0x1018:4233
1018:41ec  c746e60100       MOV word ptr [BP + -0x1a],0x1
1018:41f1  ff760c           PUSH word ptr [BP + 0xc]
1018:41f4  57               PUSH DI
1018:41f5  66685d005b00     PUSH 0x5b005d
1018:41fb  66ff7606         PUSH dword ptr [BP + 0x6]
1018:41ff  9a68341810       CALLF 0x1018:3468
1018:4204  8946fe           MOV word ptr [BP + -0x2],AX
1018:4207  ff760c           PUSH word ptr [BP + 0xc]
1018:420a  57               PUSH DI
1018:420b  9a74d81010       CALLF 0x1010:d874
1018:4210  8946f6           MOV word ptr [BP + -0xa],AX
1018:4213  8b46fa           MOV AX,word ptr [BP + -0x6]
1018:4216  3946fe           CMP word ptr [BP + -0x2],AX
1018:4219  7e18             JLE 0x1018:4233
1018:421b  ff760c           PUSH word ptr [BP + 0xc]
1018:421e  57               PUSH DI
1018:421f  50               PUSH AX
1018:4220  ff76fe           PUSH word ptr [BP + -0x2]
1018:4223  6a00             PUSH 0x0
1018:4225  8d46ea           LEA AX,[BP + -0x16]
1018:4228  16               PUSH SS
1018:4229  50               PUSH AX
1018:422a  66ff7606         PUSH dword ptr [BP + 0x6]
1018:422e  9a623e1810       CALLF 0x1018:3e62
LAB_1018_4233:
1018:4233  ff76f6           PUSH word ptr [BP + -0xa]
1018:4236  ff760c           PUSH word ptr [BP + 0xc]
1018:4239  57               PUSH DI
1018:423a  9abcd81010       CALLF 0x1010:d8bc
1018:423f  ff76ec           PUSH word ptr [BP + -0x14]
1018:4242  8d46ee           LEA AX,[BP + -0x12]
1018:4245  16               PUSH SS
1018:4246  50               PUSH AX
1018:4247  8d4ef0           LEA CX,[BP + -0x10]
1018:424a  16               PUSH SS
1018:424b  51               PUSH CX
1018:424c  ff76ea           PUSH word ptr [BP + -0x16]
1018:424f  66ff7606         PUSH dword ptr [BP + 0x6]
1018:4253  9aca391810       CALLF 0x1018:39ca
1018:4258  8bf0             MOV SI,AX
1018:425a  8b46ee           MOV AX,word ptr [BP + -0x12]
1018:425d  8946fa           MOV word ptr [BP + -0x6],AX
1018:4260  8b46f0           MOV AX,word ptr [BP + -0x10]
1018:4263  8946fe           MOV word ptr [BP + -0x2],AX
LAB_1018_4266:
1018:4266  0bf6             OR SI,SI
1018:4268  0f843c02         JZ 0x1018:44a8
1018:426c  33f6             XOR SI,SI
1018:426e  ff760c           PUSH word ptr [BP + 0xc]
1018:4271  57               PUSH DI
1018:4272  8d46fd           LEA AX,[BP + -0x3]
1018:4275  16               PUSH SS
1018:4276  50               PUSH AX
1018:4277  8d46e8           LEA AX,[BP + -0x18]
1018:427a  16               PUSH SS
1018:427b  50               PUSH AX
1018:427c  8d46e4           LEA AX,[BP + -0x1c]
1018:427f  16               PUSH SS
1018:4280  50               PUSH AX
1018:4281  8d46e2           LEA AX,[BP + -0x1e]
1018:4284  16               PUSH SS
1018:4285  50               PUSH AX
1018:4286  8d46e0           LEA AX,[BP + -0x20]
1018:4289  16               PUSH SS
1018:428a  50               PUSH AX
1018:428b  66ff7606         PUSH dword ptr [BP + 0x6]
1018:428f  9ad03c1810       CALLF 0x1018:3cd0
1018:4294  0bc0             OR AX,AX
1018:4296  7536             JNZ 0x1018:42ce
1018:4298  ff76f4           PUSH word ptr [BP + -0xc]
1018:429b  ff760c           PUSH word ptr [BP + 0xc]
1018:429e  57               PUSH DI
1018:429f  9abcd81010       CALLF 0x1010:d8bc
1018:42a4  ff760c           PUSH word ptr [BP + 0xc]
1018:42a7  57               PUSH DI
1018:42a8  ff760c           PUSH word ptr [BP + 0xc]
1018:42ab  57               PUSH DI
1018:42ac  9a74d81010       CALLF 0x1010:d874
1018:42b1  50               PUSH AX
1018:42b2  ff760c           PUSH word ptr [BP + 0xc]
1018:42b5  57               PUSH DI
1018:42b6  9a82d81010       CALLF 0x1010:d882
1018:42bb  50               PUSH AX
1018:42bc  56               PUSH SI
1018:42bd  8d46f2           LEA AX,[BP + -0xe]
1018:42c0  16               PUSH SS
1018:42c1  50               PUSH AX
1018:42c2  66ff7606         PUSH dword ptr [BP + 0x6]
1018:42c6  9a623e1810       CALLF 0x1018:3e62
1018:42cb  e9da01           JMP 0x1018:44a8
LAB_1018_42ce:
1018:42ce  0b76e8           OR SI,word ptr [BP + -0x18]
1018:42d1  ff760c           PUSH word ptr [BP + 0xc]
1018:42d4  57               PUSH DI
1018:42d5  ff760c           PUSH word ptr [BP + 0xc]
1018:42d8  57               PUSH DI
1018:42d9  9a74d81010       CALLF 0x1010:d874
1018:42de  50               PUSH AX
1018:42df  ff760c           PUSH word ptr [BP + 0xc]
1018:42e2  57               PUSH DI
1018:42e3  9a82d81010       CALLF 0x1010:d882
1018:42e8  50               PUSH AX
1018:42e9  6a00             PUSH 0x0
1018:42eb  8d46f2           LEA AX,[BP + -0xe]
1018:42ee  16               PUSH SS
1018:42ef  50               PUSH AX
1018:42f0  66ff7606         PUSH dword ptr [BP + 0x6]
1018:42f4  9a623e1810       CALLF 0x1018:3e62
1018:42f9  0bc0             OR AX,AX
1018:42fb  0f84c900         JZ 0x1018:43c8
1018:42ff  837ee200         CMP word ptr [BP + -0x1e],0x0
1018:4303  7403             JZ 0x1018:4308
1018:4305  f75ef2           NEG word ptr [BP + -0xe]
LAB_1018_4308:
1018:4308  8a46fd           MOV AL,byte ptr [BP + -0x3]
1018:430b  2ae4             SUB AH,AH
1018:430d  3d3d00           CMP AX,0x3d
1018:4310  7422             JZ 0x1018:4334
1018:4312  0f87b200         JA 0x1018:43c8
1018:4316  3c2b             CMP AL,0x2b
1018:4318  7456             JZ 0x1018:4370
1018:431a  7f0c             JG 0x1018:4328
1018:431c  0ac0             OR AL,AL
1018:431e  7414             JZ 0x1018:4334
1018:4320  2c2a             SUB AL,0x2a
1018:4322  7432             JZ 0x1018:4356
1018:4324  e9a100           JMP 0x1018:43c8
LAB_1018_4328:
1018:4328  2c2d             SUB AL,0x2d
1018:432a  745e             JZ 0x1018:438a
1018:432c  2c02             SUB AL,0x2
1018:432e  7474             JZ 0x1018:43a4
1018:4330  e99500           JMP 0x1018:43c8
LAB_1018_4334:
1018:4334  837ee400         CMP word ptr [BP + -0x1c],0x0
1018:4338  7508             JNZ 0x1018:4342
1018:433a  837ee800         CMP word ptr [BP + -0x18],0x0
1018:433e  0f848600         JZ 0x1018:43c8
LAB_1018_4342:
1018:4342  0bf6             OR SI,SI
1018:4344  740a             JZ 0x1018:4350
1018:4346  8b46f2           MOV AX,word ptr [BP + -0xe]
LAB_1018_4349:
1018:4349  8946f0           MOV word ptr [BP + -0x10],AX
1018:434c  eb7a             JMP 0x1018:43c8
LAB_1018_4350:
1018:4350  8b46f2           MOV AX,word ptr [BP + -0xe]
1018:4353  eb70             JMP 0x1018:43c5
LAB_1018_4356:
1018:4356  837ef201         CMP word ptr [BP + -0xe],0x1
1018:435a  746c             JZ 0x1018:43c8
1018:435c  0bf6             OR SI,SI
1018:435e  7408             JZ 0x1018:4368
1018:4360  8b46f2           MOV AX,word ptr [BP + -0xe]
1018:4363  f76ef0           IMUL word ptr [BP + -0x10]
1018:4366  ebe1             JMP 0x1018:4349
LAB_1018_4368:
1018:4368  8b46f2           MOV AX,word ptr [BP + -0xe]
1018:436b  f76eee           IMUL word ptr [BP + -0x12]
1018:436e  eb55             JMP 0x1018:43c5
LAB_1018_4370:
1018:4370  837ef200         CMP word ptr [BP + -0xe],0x0
1018:4374  7452             JZ 0x1018:43c8
1018:4376  0bf6             OR SI,SI
1018:4378  7408             JZ 0x1018:4382
1018:437a  8b46f2           MOV AX,word ptr [BP + -0xe]
1018:437d  0146f0           ADD word ptr [BP + -0x10],AX
1018:4380  eb46             JMP 0x1018:43c8
LAB_1018_4382:
1018:4382  8b46f2           MOV AX,word ptr [BP + -0xe]
1018:4385  0146ee           ADD word ptr [BP + -0x12],AX
1018:4388  eb3e             JMP 0x1018:43c8
LAB_1018_438a:
1018:438a  837ef200         CMP word ptr [BP + -0xe],0x0
1018:438e  7438             JZ 0x1018:43c8
1018:4390  0bf6             OR SI,SI
1018:4392  7408             JZ 0x1018:439c
1018:4394  8b46f2           MOV AX,word ptr [BP + -0xe]
1018:4397  2946f0           SUB word ptr [BP + -0x10],AX
1018:439a  eb2c             JMP 0x1018:43c8
LAB_1018_439c:
1018:439c  8b46f2           MOV AX,word ptr [BP + -0xe]
1018:439f  2946ee           SUB word ptr [BP + -0x12],AX
1018:43a2  eb24             JMP 0x1018:43c8
LAB_1018_43a4:
1018:43a4  837ef200         CMP word ptr [BP + -0xe],0x0
1018:43a8  741e             JZ 0x1018:43c8
1018:43aa  837ef201         CMP word ptr [BP + -0xe],0x1
1018:43ae  7418             JZ 0x1018:43c8
1018:43b0  0bf6             OR SI,SI
1018:43b2  740a             JZ 0x1018:43be
1018:43b4  8b46f0           MOV AX,word ptr [BP + -0x10]
1018:43b7  99               CWD
1018:43b8  f77ef2           IDIV word ptr [BP + -0xe]
1018:43bb  eb8c             JMP 0x1018:4349
LAB_1018_43be:
1018:43be  8b46ee           MOV AX,word ptr [BP + -0x12]
1018:43c1  99               CWD
1018:43c2  f77ef2           IDIV word ptr [BP + -0xe]
LAB_1018_43c5:
1018:43c5  8946ee           MOV word ptr [BP + -0x12],AX
LAB_1018_43c8:
1018:43c8  ff760c           PUSH word ptr [BP + 0xc]
1018:43cb  57               PUSH DI
1018:43cc  8d46fd           LEA AX,[BP + -0x3]
1018:43cf  16               PUSH SS
1018:43d0  50               PUSH AX
1018:43d1  8d46e8           LEA AX,[BP + -0x18]
1018:43d4  16               PUSH SS
1018:43d5  50               PUSH AX
1018:43d6  8d46e4           LEA AX,[BP + -0x1c]
1018:43d9  16               PUSH SS
1018:43da  50               PUSH AX
1018:43db  8d46e2           LEA AX,[BP + -0x1e]
1018:43de  16               PUSH SS
1018:43df  50               PUSH AX
1018:43e0  8d46e0           LEA AX,[BP + -0x20]
1018:43e3  16               PUSH SS
1018:43e4  50               PUSH AX
1018:43e5  66ff7606         PUSH dword ptr [BP + 0x6]
1018:43e9  9ad03c1810       CALLF 0x1018:3cd0
1018:43ee  0bc0             OR AX,AX
1018:43f0  0f85dafe         JNZ 0x1018:42ce
1018:43f4  8b46ee           MOV AX,word ptr [BP + -0x12]
1018:43f7  3946fa           CMP word ptr [BP + -0x6],AX
1018:43fa  750a             JNZ 0x1018:4406
1018:43fc  8b46f0           MOV AX,word ptr [BP + -0x10]
1018:43ff  3946fe           CMP word ptr [BP + -0x2],AX
1018:4402  0f84a200         JZ 0x1018:44a8
LAB_1018_4406:
1018:4406  8b7e06           MOV DI,word ptr [BP + 0x6]
1018:4409  ff76ec           PUSH word ptr [BP + -0x14]
1018:440c  8d46ee           LEA AX,[BP + -0x12]
1018:440f  16               PUSH SS
1018:4410  50               PUSH AX
1018:4411  8d46f0           LEA AX,[BP + -0x10]
1018:4414  16               PUSH SS
1018:4415  50               PUSH AX
1018:4416  ff76ea           PUSH word ptr [BP + -0x16]
1018:4419  ff7608           PUSH word ptr [BP + 0x8]
1018:441c  57               PUSH DI
1018:441d  9a8a3a1810       CALLF 0x1018:3a8a
1018:4422  8e4608           MOV ES,word ptr [BP + 0x8]
1018:4425  26c49dde02       LES BX,ES:[DI + 0x2de]
1018:442a  8b76ec           MOV SI,word ptr [BP + -0x14]
1018:442d  c1e602           SHL SI,0x2
1018:4430  26c418           LES BX,ES:[BX + SI]
1018:4433  6626837f1000     CMP dword ptr ES:[BX + 0x10],0x0
1018:4439  746d             JZ 0x1018:44a8
1018:443b  8b76ec           MOV SI,word ptr [BP + -0x14]
1018:443e  c746fe0000       MOV word ptr [BP + -0x2],0x0
1018:4443  8e4608           MOV ES,word ptr [BP + 0x8]
1018:4446  662683bdde0200   CMP dword ptr ES:[DI + 0x2de],0x0
1018:444d  7459             JZ 0x1018:44a8
1018:444f  0bf6             OR SI,SI
1018:4451  7c55             JL 0x1018:44a8
1018:4453  2639b5e202       CMP word ptr ES:[DI + 0x2e2],SI
1018:4458  7e4e             JLE 0x1018:44a8
1018:445a  26c49dde02       LES BX,ES:[DI + 0x2de]
1018:445f  8bc6             MOV AX,SI
1018:4461  c1e002           SHL AX,0x2
1018:4464  8946de           MOV word ptr [BP + -0x22],AX
1018:4467  03d8             ADD BX,AX
1018:4469  26c41f           LES BX,ES:[BX]
1018:446c  6626837f1000     CMP dword ptr ES:[BX + 0x10],0x0
1018:4472  7434             JZ 0x1018:44a8
1018:4474  8e4608           MOV ES,word ptr [BP + 0x8]
1018:4477  26c49dde02       LES BX,ES:[DI + 0x2de]
1018:447c  035ede           ADD BX,word ptr [BP + -0x22]
1018:447f  26c41f           LES BX,ES:[BX]
1018:4482  6626837f1400     CMP dword ptr ES:[BX + 0x14],0x0
1018:4488  741e             JZ 0x1018:44a8
1018:448a  8e4608           MOV ES,word ptr [BP + 0x8]
1018:448d  26c49dde02       LES BX,ES:[DI + 0x2de]
1018:4492  035ede           ADD BX,word ptr [BP + -0x22]
1018:4495  26c41f           LES BX,ES:[BX]
1018:4498  6626ff7714       PUSH dword ptr ES:[BX + 0x14]
1018:449d  56               PUSH SI
1018:449e  6626ff7710       PUSH dword ptr ES:[BX + 0x10]
1018:44a3  9adcaa1010       CALLF 0x1010:aadc
LAB_1018_44a8:
1018:44a8  b80100           MOV AX,0x1
1018:44ab  5e               POP SI
1018:44ac  5f               POP DI
1018:44ad  c9               LEAVE
1018:44ae  ca0800           RETF 0x8

; ==== vet_SplitStatement ====
1018:44b2  c8160000         ENTER 0x16,0x0
1018:44b6  56               PUSH SI
1018:44b7  8b7616           MOV SI,word ptr [BP + 0x16]
1018:44ba  6633c0           XOR EAX,EAX
1018:44bd  8946ee           MOV word ptr [BP + -0x12],AX
1018:44c0  668946f8         MOV dword ptr [BP + -0x8],EAX
1018:44c4  8946fc           MOV word ptr [BP + -0x4],AX
1018:44c7  8946f4           MOV word ptr [BP + -0xc],AX
1018:44ca  662bc9           SUB ECX,ECX
1018:44cd  66894eea         MOV dword ptr [BP + -0x16],ECX
1018:44d1  66894ef0         MOV dword ptr [BP + -0x10],ECX
1018:44d5  66ff760e         PUSH dword ptr [BP + 0xe]
1018:44d9  9aded61010       CALLF 0x1010:d6de
1018:44de  66ff7612         PUSH dword ptr [BP + 0x12]
1018:44e2  9aded61010       CALLF 0x1010:d6de
1018:44e7  c45e0a           LES BX,[BP + 0xa]
1018:44ea  26c7070000       MOV word ptr ES:[BX],0x0
LAB_1018_44ef:
1018:44ef  8d46ff           LEA AX,[BP + -0x1]
1018:44f2  16               PUSH SS
1018:44f3  50               PUSH AX
1018:44f4  ff7618           PUSH word ptr [BP + 0x18]
1018:44f7  56               PUSH SI
1018:44f8  9a08d71010       CALLF 0x1010:d708
1018:44fd  8946f6           MOV word ptr [BP + -0xa],AX
1018:4500  0bc0             OR AX,AX
1018:4502  0f840d01         JZ 0x1018:4613
1018:4506  8a46ff           MOV AL,byte ptr [BP + -0x1]
1018:4509  2ae4             SUB AH,AH
1018:450b  2d8100           SUB AX,0x81
1018:450e  3d0800           CMP AX,0x8
1018:4511  0f87fe00         JA 0x1018:4613
1018:4515  03c0             ADD AX,AX
1018:4517  93               XCHG AX,BX
switchD:
1018:4518  2effa71e45       JMP word ptr CS:[BX + 0x451e]
caseD_81:
1018:4530  8d46ee           LEA AX,[BP + -0x12]
1018:4533  16               PUSH SS
1018:4534  50               PUSH AX
1018:4535  ff7618           PUSH word ptr [BP + 0x18]
1018:4538  56               PUSH SI
1018:4539  9a1cd81010       CALLF 0x1010:d81c
LAB_1018_453e:
1018:453e  8946f6           MOV word ptr [BP + -0xa],AX
1018:4541  e9cf00           JMP 0x1018:4613
caseD_82:
1018:4544  837efc00         CMP word ptr [BP + -0x4],0x0
1018:4548  740f             JZ 0x1018:4559
1018:454a  ff7618           PUSH word ptr [BP + 0x18]
1018:454d  56               PUSH SI
1018:454e  9a74d81010       CALLF 0x1010:d874
1018:4553  2b46fc           SUB AX,word ptr [BP + -0x4]
1018:4556  8946f4           MOV word ptr [BP + -0xc],AX
LAB_1018_4559:
1018:4559  837efa00         CMP word ptr [BP + -0x6],0x0
1018:455d  0f85b200         JNZ 0x1018:4613
1018:4561  ff7618           PUSH word ptr [BP + 0x18]
1018:4564  56               PUSH SI
1018:4565  9a74d81010       CALLF 0x1010:d874
1018:456a  8946fa           MOV word ptr [BP + -0x6],AX
1018:456d  ff7618           PUSH word ptr [BP + 0x18]
1018:4570  56               PUSH SI
1018:4571  9af2d61010       CALLF 0x1010:d6f2
1018:4576  8946ea           MOV word ptr [BP + -0x16],AX
1018:4579  8956ec           MOV word ptr [BP + -0x14],DX
1018:457c  e99400           JMP 0x1018:4613
caseD_83:
1018:4580  6a02             PUSH 0x2
1018:4582  ff7618           PUSH word ptr [BP + 0x18]
1018:4585  56               PUSH SI
1018:4586  9a90d81010       CALLF 0x1010:d890
1018:458b  e98500           JMP 0x1018:4613
caseD_85:
1018:458e  837efa00         CMP word ptr [BP + -0x6],0x0
1018:4592  740f             JZ 0x1018:45a3
1018:4594  ff7618           PUSH word ptr [BP + 0x18]
1018:4597  56               PUSH SI
1018:4598  9a74d81010       CALLF 0x1010:d874
1018:459d  2b46fa           SUB AX,word ptr [BP + -0x6]
1018:45a0  8946f8           MOV word ptr [BP + -0x8],AX
LAB_1018_45a3:
1018:45a3  837efc00         CMP word ptr [BP + -0x4],0x0
1018:45a7  756a             JNZ 0x1018:4613
1018:45a9  ff7618           PUSH word ptr [BP + 0x18]
1018:45ac  56               PUSH SI
1018:45ad  9a74d81010       CALLF 0x1010:d874
1018:45b2  8946fc           MOV word ptr [BP + -0x4],AX
1018:45b5  ff7618           PUSH word ptr [BP + 0x18]
1018:45b8  56               PUSH SI
1018:45b9  9af2d61010       CALLF 0x1010:d6f2
1018:45be  8946f0           MOV word ptr [BP + -0x10],AX
1018:45c1  8956f2           MOV word ptr [BP + -0xe],DX
1018:45c4  eb4d             JMP 0x1018:4613
caseD_86:
1018:45c6  66ff760a         PUSH dword ptr [BP + 0xa]
1018:45ca  ff7618           PUSH word ptr [BP + 0x18]
1018:45cd  56               PUSH SI
1018:45ce  9ac4d71010       CALLF 0x1010:d7c4
1018:45d3  e968ff           JMP 0x1018:453e
caseD_88:
1018:45d6  837efa00         CMP word ptr [BP + -0x6],0x0
1018:45da  7416             JZ 0x1018:45f2
1018:45dc  837ef800         CMP word ptr [BP + -0x8],0x0
1018:45e0  7510             JNZ 0x1018:45f2
1018:45e2  ff7618           PUSH word ptr [BP + 0x18]
1018:45e5  56               PUSH SI
1018:45e6  9a74d81010       CALLF 0x1010:d874
1018:45eb  2b46fa           SUB AX,word ptr [BP + -0x6]
1018:45ee  48               DEC AX
1018:45ef  8946f8           MOV word ptr [BP + -0x8],AX
LAB_1018_45f2:
1018:45f2  837efc00         CMP word ptr [BP + -0x4],0x0
1018:45f6  7416             JZ 0x1018:460e
1018:45f8  837ef400         CMP word ptr [BP + -0xc],0x0
1018:45fc  7510             JNZ 0x1018:460e
1018:45fe  ff7618           PUSH word ptr [BP + 0x18]
1018:4601  56               PUSH SI
1018:4602  9a74d81010       CALLF 0x1010:d874
1018:4607  2b46fc           SUB AX,word ptr [BP + -0x4]
1018:460a  48               DEC AX
1018:460b  8946f4           MOV word ptr [BP + -0xc],AX
LAB_1018_460e:
1018:460e  c746f60000       MOV word ptr [BP + -0xa],0x0
default:
1018:4613  837ef600         CMP word ptr [BP + -0xa],0x0
1018:4617  0f85d4fe         JNZ 0x1018:44ef
1018:461b  66ff76ea         PUSH dword ptr [BP + -0x16]
1018:461f  ff76f8           PUSH word ptr [BP + -0x8]
1018:4622  66ff7612         PUSH dword ptr [BP + 0x12]
1018:4626  9af2d51010       CALLF 0x1010:d5f2
1018:462b  66ff76f0         PUSH dword ptr [BP + -0x10]
1018:462f  ff76f4           PUSH word ptr [BP + -0xc]
1018:4632  66ff760e         PUSH dword ptr [BP + 0xe]
1018:4636  9af2d51010       CALLF 0x1010:d5f2
1018:463b  8b46ee           MOV AX,word ptr [BP + -0x12]
1018:463e  5e               POP SI
1018:463f  c9               LEAVE
1018:4640  ca1400           RETF 0x14

; ==== vet_EnterNode ====
1018:4644  c8980000         ENTER 0x98,0x0
1018:4648  57               PUSH DI
1018:4649  56               PUSH SI
1018:464a  8b7606           MOV SI,word ptr [BP + 0x6]
1018:464d  33ff             XOR DI,DI
1018:464f  8e4608           MOV ES,word ptr [BP + 0x8]
1018:4652  662683bcde0200   CMP dword ptr ES:[SI + 0x2de],0x0
1018:4659  0f84bd01         JZ 0x1018:481a
1018:465d  8b460a           MOV AX,word ptr [BP + 0xa]
1018:4660  263984e202       CMP word ptr ES:[SI + 0x2e2],AX
1018:4665  0f8e6f01         JLE 0x1018:47d8
1018:4669  3bc7             CMP AX,DI
1018:466b  0f8c6901         JL 0x1018:47d8
1018:466f  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:4674  c1e002           SHL AX,0x2
1018:4677  898668ff         MOV word ptr [BP + 0xff68],AX
1018:467b  03d8             ADD BX,AX
1018:467d  26c41f           LES BX,ES:[BX]
1018:4680  26837f0401       CMP word ptr ES:[BX + 0x4],0x1
1018:4685  0f852101         JNZ 0x1018:47aa
1018:4689  8e4608           MOV ES,word ptr [BP + 0x8]
1018:468c  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:4691  8bf8             MOV DI,AX
1018:4693  26c419           LES BX,ES:[BX + DI]
1018:4696  6626ff37         PUSH dword ptr ES:[BX]
1018:469a  8bc6             MOV AX,SI
1018:469c  8b5608           MOV DX,word ptr [BP + 0x8]
1018:469f  051800           ADD AX,0x18
1018:46a2  52               PUSH DX
1018:46a3  50               PUSH AX
1018:46a4  9a9ab11010       CALLF 0x1010:b19a
1018:46a9  8e4608           MOV ES,word ptr [BP + 0x8]
1018:46ac  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:46b1  26c419           LES BX,ES:[BX + DI]
1018:46b4  26c45f0c         LES BX,ES:[BX + 0xc]
1018:46b8  6626ff37         PUSH dword ptr ES:[BX]
1018:46bc  8bc6             MOV AX,SI
1018:46be  8b5608           MOV DX,word ptr [BP + 0x8]
1018:46c1  052400           ADD AX,0x24
1018:46c4  52               PUSH DX
1018:46c5  50               PUSH AX
1018:46c6  9a9ab11010       CALLF 0x1010:b19a
1018:46cb  8e4608           MOV ES,word ptr [BP + 0x8]
1018:46ce  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:46d3  26c419           LES BX,ES:[BX + DI]
1018:46d6  26c45f0c         LES BX,ES:[BX + 0xc]
1018:46da  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1018:46df  8bc6             MOV AX,SI
1018:46e1  8b5608           MOV DX,word ptr [BP + 0x8]
1018:46e4  050803           ADD AX,0x308
1018:46e7  52               PUSH DX
1018:46e8  50               PUSH AX
1018:46e9  9af4d41010       CALLF 0x1010:d4f4
1018:46ee  8e4608           MOV ES,word ptr [BP + 0x8]
1018:46f1  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:46f6  26c419           LES BX,ES:[BX + DI]
1018:46f9  26c45f0c         LES BX,ES:[BX + 0xc]
1018:46fd  6626ff7708       PUSH dword ptr ES:[BX + 0x8]
1018:4702  8bc6             MOV AX,SI
1018:4704  8b5608           MOV DX,word ptr [BP + 0x8]
1018:4707  051603           ADD AX,0x316
1018:470a  52               PUSH DX
1018:470b  50               PUSH AX
1018:470c  9af4d41010       CALLF 0x1010:d4f4
1018:4711  8e4608           MOV ES,word ptr [BP + 0x8]
1018:4714  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:4719  26c419           LES BX,ES:[BX + DI]
1018:471c  26c45f0c         LES BX,ES:[BX + 0xc]
1018:4720  6626ff770c       PUSH dword ptr ES:[BX + 0xc]
1018:4725  8bc6             MOV AX,SI
1018:4727  8b5608           MOV DX,word ptr [BP + 0x8]
1018:472a  054800           ADD AX,0x48
1018:472d  52               PUSH DX
1018:472e  50               PUSH AX
1018:472f  9a9ab11010       CALLF 0x1010:b19a
1018:4734  8e4608           MOV ES,word ptr [BP + 0x8]
1018:4737  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:473c  26c419           LES BX,ES:[BX + DI]
1018:473f  26c45f0c         LES BX,ES:[BX + 0xc]
1018:4743  6626ff7710       PUSH dword ptr ES:[BX + 0x10]
1018:4748  8bc6             MOV AX,SI
1018:474a  8b5608           MOV DX,word ptr [BP + 0x8]
1018:474d  056c00           ADD AX,0x6c
1018:4750  52               PUSH DX
1018:4751  50               PUSH AX
1018:4752  9a9ab11010       CALLF 0x1010:b19a
1018:4757  8e4608           MOV ES,word ptr [BP + 0x8]
1018:475a  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:475f  26c419           LES BX,ES:[BX + DI]
1018:4762  26c45f0c         LES BX,ES:[BX + 0xc]
1018:4766  268a4714         MOV AL,byte ptr ES:[BX + 0x14]
1018:476a  250200           AND AX,0x2
1018:476d  8e4608           MOV ES,word ptr [BP + 0x8]
1018:4770  26894478         MOV word ptr ES:[SI + 0x78],AX
1018:4774  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:4779  26c419           LES BX,ES:[BX + DI]
1018:477c  26c45f0c         LES BX,ES:[BX + 0xc]
1018:4780  268a4714         MOV AL,byte ptr ES:[BX + 0x14]
1018:4784  250400           AND AX,0x4
1018:4787  8e4608           MOV ES,word ptr [BP + 0x8]
1018:478a  2689447a         MOV word ptr ES:[SI + 0x7a],AX
1018:478e  26c784ea010000   MOV word ptr ES:[SI + 0x1ea],0x0
1018:4795  26c784d8020100   MOV word ptr ES:[SI + 0x2d8],0x1
1018:479c  8b460a           MOV AX,word ptr [BP + 0xa]
1018:479f  268984e602       MOV word ptr ES:[SI + 0x2e6],AX
1018:47a4  bf0100           MOV DI,0x1
1018:47a7  eb71             JMP 0x1018:481a
LAB_1018_47aa:
1018:47aa  8e4608           MOV ES,word ptr [BP + 0x8]
1018:47ad  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:47b2  03d8             ADD BX,AX
1018:47b4  26c41f           LES BX,ES:[BX]
1018:47b7  6626ff37         PUSH dword ptr ES:[BX]
1018:47bb  9a58af1010       CALLF 0x1010:af58
1018:47c0  52               PUSH DX
1018:47c1  50               PUSH AX
1018:47c2  681810           PUSH 0x1018
1018:47c5  68567e           PUSH 0x7e56
1018:47c8  8d866aff         LEA AX,[BP + 0xff6a]
1018:47cc  16               PUSH SS
1018:47cd  50               PUSH AX
1018:47ce  9ac6070010       CALLF 0x1000:07c6
1018:47d3  83c40c           ADD SP,0xc
1018:47d6  eb14             JMP 0x1018:47ec
LAB_1018_47d8:
1018:47d8  681810           PUSH 0x1018
1018:47db  687a7e           PUSH 0x7e7a
1018:47de  8d866aff         LEA AX,[BP + 0xff6a]
1018:47e2  16               PUSH SS
1018:47e3  50               PUSH AX
1018:47e4  9ac6070010       CALLF 0x1000:07c6
1018:47e9  83c408           ADD SP,0x8
LAB_1018_47ec:
1018:47ec  8e4608           MOV ES,word ptr [BP + 0x8]
1018:47ef  662683bcb20000   CMP dword ptr ES:[SI + 0xb2],0x0
1018:47f6  7422             JZ 0x1018:481a
1018:47f8  662683bcb60000   CMP dword ptr ES:[SI + 0xb6],0x0
1018:47ff  7419             JZ 0x1018:481a
1018:4801  6626ffb4b600     PUSH dword ptr ES:[SI + 0xb6]
1018:4807  6a05             PUSH 0x5
1018:4809  8d866aff         LEA AX,[BP + 0xff6a]
1018:480d  16               PUSH SS
1018:480e  50               PUSH AX
1018:480f  6626ffb4b200     PUSH dword ptr ES:[SI + 0xb2]
1018:4815  9ac6aa1010       CALLF 0x1010:aac6
LAB_1018_481a:
1018:481a  8bc7             MOV AX,DI
1018:481c  5e               POP SI
1018:481d  5f               POP DI
1018:481e  c9               LEAVE
1018:481f  ca0600           RETF 0x6

; ==== vet_RunSetBlock ====
1018:4822  c8120000         ENTER 0x12,0x0
1018:4826  57               PUSH DI
1018:4827  56               PUSH SI
1018:4828  8b7e06           MOV DI,word ptr [BP + 0x6]
1018:482b  c746f60100       MOV word ptr [BP + -0xa],0x1
1018:4830  6a00             PUSH 0x0
1018:4832  8bc7             MOV AX,DI
1018:4834  8b5608           MOV DX,word ptr [BP + 0x8]
1018:4837  050803           ADD AX,0x308
1018:483a  52               PUSH DX
1018:483b  50               PUSH AX
1018:483c  9abcd81010       CALLF 0x1010:d8bc
1018:4841  b80000           MOV AX,0x0
1018:4844  b92810           MOV CX,0x1028
1018:4847  8946f2           MOV word ptr [BP + -0xe],AX
1018:484a  894ef4           MOV word ptr [BP + -0xc],CX
1018:484d  b80e00           MOV AX,0xe
1018:4850  b92810           MOV CX,0x1028
1018:4853  8946ee           MOV word ptr [BP + -0x12],AX
1018:4856  894ef0           MOV word ptr [BP + -0x10],CX
LAB_1018_4859:
1018:4859  8bc7             MOV AX,DI
1018:485b  8b5608           MOV DX,word ptr [BP + 0x8]
1018:485e  050803           ADD AX,0x308
1018:4861  52               PUSH DX
1018:4862  50               PUSH AX
1018:4863  66ff76f2         PUSH dword ptr [BP + -0xe]
1018:4867  66ff76ee         PUSH dword ptr [BP + -0x12]
1018:486b  8d46fa           LEA AX,[BP + -0x6]
1018:486e  16               PUSH SS
1018:486f  50               PUSH AX
1018:4870  52               PUSH DX
1018:4871  57               PUSH DI
1018:4872  9ab2441810       CALLF 0x1018:44b2
1018:4877  8bf0             MOV SI,AX
1018:4879  83fe01           CMP SI,0x1
1018:487c  7514             JNZ 0x1018:4892
LAB_1018_487e:
1018:487e  66ff76ee         PUSH dword ptr [BP + -0x12]
1018:4882  ff7608           PUSH word ptr [BP + 0x8]
1018:4885  57               PUSH DI
1018:4886  9aec401810       CALLF 0x1018:40ec
1018:488b  8946f6           MOV word ptr [BP + -0xa],AX
1018:488e  e91501           JMP 0x1018:49a6
LAB_1018_4892:
1018:4892  83fe05           CMP SI,0x5
1018:4895  7533             JNZ 0x1018:48ca
1018:4897  66ff76f2         PUSH dword ptr [BP + -0xe]
1018:489b  66ff76f2         PUSH dword ptr [BP + -0xe]
1018:489f  9a74d81010       CALLF 0x1010:d874
1018:48a4  50               PUSH AX
1018:48a5  66ff76f2         PUSH dword ptr [BP + -0xe]
1018:48a9  9a82d81010       CALLF 0x1010:d882
1018:48ae  50               PUSH AX
1018:48af  6a00             PUSH 0x0
1018:48b1  8d46fe           LEA AX,[BP + -0x2]
1018:48b4  16               PUSH SS
1018:48b5  50               PUSH AX
1018:48b6  ff7608           PUSH word ptr [BP + 0x8]
1018:48b9  57               PUSH DI
1018:48ba  9a623e1810       CALLF 0x1018:3e62
1018:48bf  837efe64         CMP word ptr [BP + -0x2],0x64
1018:48c3  0f8cdf00         JL 0x1018:49a6
1018:48c7  ebb5             JMP 0x1018:487e
LAB_1018_48ca:
1018:48ca  81fe0001         CMP SI,0x100
1018:48ce  0f859a00         JNZ 0x1018:496c
1018:48d2  6aff             PUSH -0x1
1018:48d4  ff7608           PUSH word ptr [BP + 0x8]
1018:48d7  57               PUSH DI
1018:48d8  9a42dd1010       CALLF 0x1010:dd42
1018:48dd  c746fc0000       MOV word ptr [BP + -0x4],0x0
1018:48e2  8e4608           MOV ES,word ptr [BP + 0x8]
1018:48e5  2683bde20200     CMP word ptr ES:[DI + 0x2e2],0x0
1018:48eb  7e39             JLE 0x1018:4926
1018:48ed  8976f8           MOV word ptr [BP + -0x8],SI
1018:48f0  33d2             XOR DX,DX
1018:48f2  8956fe           MOV word ptr [BP + -0x2],DX
1018:48f5  8bf2             MOV SI,DX
1018:48f7  8b4efc           MOV CX,word ptr [BP + -0x4]
1018:48fa  8e5e08           MOV DS,word ptr [BP + 0x8]
LAB_1018_48fd:
1018:48fd  c49dde02         LES BX,[DI + 0x2de]
1018:4901  26c418           LES BX,ES:[BX + SI]
1018:4904  26c747060000     MOV word ptr ES:[BX + 0x6],0x0
1018:490a  c49dde02         LES BX,[DI + 0x2de]
1018:490e  26c418           LES BX,ES:[BX + SI]
1018:4911  83c604           ADD SI,0x4
1018:4914  26c747080000     MOV word ptr ES:[BX + 0x8],0x0
1018:491a  41               INC CX
1018:491b  398de202         CMP word ptr [DI + 0x2e2],CX
1018:491f  7fdc             JG 0x1018:48fd
1018:4921  8b76f8           MOV SI,word ptr [BP + -0x8]
1018:4924  16               PUSH SS
1018:4925  1f               POP DS
LAB_1018_4926:
1018:4926  681810           PUSH 0x1018
1018:4929  683280           PUSH -0x7fce
1018:492c  6a64             PUSH 0x64
1018:492e  33c0             XOR AX,AX
1018:4930  8e4608           MOV ES,word ptr [BP + 0x8]
1018:4933  268985ee01       MOV word ptr ES:[DI + 0x1ee],AX
1018:4938  50               PUSH AX
1018:4939  50               PUSH AX
1018:493a  06               PUSH ES
1018:493b  57               PUSH DI
1018:493c  9a905b1810       CALLF 0x1018:5b90
1018:4941  680810           PUSH 0x1008
1018:4944  68a85f           PUSH 0x5fa8
1018:4947  666a00           PUSH 0x0
1018:494a  6a00             PUSH 0x0
1018:494c  ff7608           PUSH word ptr [BP + 0x8]
1018:494f  57               PUSH DI
1018:4950  9a905b1810       CALLF 0x1018:5b90
1018:4955  681810           PUSH 0x1018
1018:4958  683880           PUSH -0x7fc8
1018:495b  666a00           PUSH 0x0
1018:495e  6a00             PUSH 0x0
1018:4960  ff7608           PUSH word ptr [BP + 0x8]
1018:4963  57               PUSH DI
1018:4964  9a905b1810       CALLF 0x1018:5b90
1018:4969  eb3b             JMP 0x1018:49a6
LAB_1018_496c:
1018:496c  8e5e08           MOV DS,word ptr [BP + 0x8]
1018:496f  0bf6             OR SI,SI
1018:4971  7410             JZ 0x1018:4983
1018:4973  6683bdb20000     CMP dword ptr [DI + 0xb2],0x0
1018:4979  7408             JZ 0x1018:4983
1018:497b  6683bdb60000     CMP dword ptr [DI + 0xb6],0x0
1018:4981  7505             JNZ 0x1018:4988
LAB_1018_4983:
1018:4983  16               PUSH SS
1018:4984  1f               POP DS
1018:4985  eb1f             JMP 0x1018:49a6
LAB_1018_4988:
1018:4988  16               PUSH SS
1018:4989  1f               POP DS
1018:498a  8e4608           MOV ES,word ptr [BP + 0x8]
1018:498d  6626ffb5b600     PUSH dword ptr ES:[DI + 0xb6]
1018:4993  6a02             PUSH 0x2
1018:4995  681810           PUSH 0x1018
1018:4998  68b27e           PUSH 0x7eb2
1018:499b  6626ffb5b200     PUSH dword ptr ES:[DI + 0xb2]
1018:49a1  9ac6aa1010       CALLF 0x1010:aac6
LAB_1018_49a6:
1018:49a6  0bf6             OR SI,SI
1018:49a8  0f85adfe         JNZ 0x1018:4859
1018:49ac  8e4608           MOV ES,word ptr [BP + 0x8]
1018:49af  26c785ec010100   MOV word ptr ES:[DI + 0x1ec],0x1
1018:49b6  8b46f6           MOV AX,word ptr [BP + -0xa]
1018:49b9  5e               POP SI
1018:49ba  5f               POP DI
1018:49bb  c9               LEAVE
1018:49bc  ca0400           RETF 0x4

; ==== vet_FormatDescription ====
1018:49c0  c80c0200         ENTER 0x20c,0x0
1018:49c4  57               PUSH DI
1018:49c5  56               PUSH SI
1018:49c6  b80810           MOV AX,0x1008
1018:49c9  1e               PUSH DS
1018:49ca  8d7ef0           LEA DI,[BP + -0x10]
1018:49cd  be0436           MOV SI,0x3604
1018:49d0  16               PUSH SS
1018:49d1  07               POP ES
1018:49d2  8ed8             MOV DS,AX
1018:49d4  a4               MOVSB ES:DI,SI
1018:49d5  1f               POP DS
1018:49d6  6633c0           XOR EAX,EAX
1018:49d9  b90100           MOV CX,0x1
1018:49dc  8d7ef1           LEA DI,[BP + -0xf]
1018:49df  f3ab             STOSW.REP ES:DI
1018:49e1  aa               STOSB ES:DI
1018:49e2  ba0810           MOV DX,0x1008
1018:49e5  1e               PUSH DS
1018:49e6  8dbe74ff         LEA DI,[BP + 0xff74]
1018:49ea  be0436           MOV SI,0x3604
1018:49ed  8eda             MOV DS,DX
1018:49ef  a4               MOVSB ES:DI,SI
1018:49f0  1f               POP DS
1018:49f1  66b91e000000     MOV ECX,0x1e
1018:49f7  8dbe75ff         LEA DI,[BP + 0xff75]
1018:49fb  f366ab           STOSD.REP ES:DI
1018:49fe  ab               STOSW ES:DI
1018:49ff  aa               STOSB ES:DI
1018:4a00  1e               PUSH DS
1018:4a01  8dbef4fe         LEA DI,[BP + 0xfef4]
1018:4a05  be0436           MOV SI,0x3604
1018:4a08  8eda             MOV DS,DX
1018:4a0a  a4               MOVSB ES:DI,SI
1018:4a0b  1f               POP DS
1018:4a0c  b93f00           MOV CX,0x3f
1018:4a0f  8dbef5fe         LEA DI,[BP + 0xfef5]
1018:4a13  f3ab             STOSW.REP ES:DI
1018:4a15  aa               STOSB ES:DI
1018:4a16  1e               PUSH DS
1018:4a17  8dbe74fe         LEA DI,[BP + 0xfe74]
1018:4a1b  be0436           MOV SI,0x3604
1018:4a1e  8eda             MOV DS,DX
1018:4a20  a4               MOVSB ES:DI,SI
1018:4a21  1f               POP DS
1018:4a22  b93f00           MOV CX,0x3f
1018:4a25  8dbe75fe         LEA DI,[BP + 0xfe75]
1018:4a29  f3ab             STOSW.REP ES:DI
1018:4a2b  aa               STOSB ES:DI
1018:4a2c  1e               PUSH DS
1018:4a2d  8dbef4fd         LEA DI,[BP + 0xfdf4]
1018:4a31  be0436           MOV SI,0x3604
1018:4a34  8eda             MOV DS,DX
1018:4a36  a4               MOVSB ES:DI,SI
1018:4a37  1f               POP DS
1018:4a38  b93f00           MOV CX,0x3f
1018:4a3b  8dbef5fd         LEA DI,[BP + 0xfdf5]
1018:4a3f  f3ab             STOSW.REP ES:DI
1018:4a41  aa               STOSB ES:DI
1018:4a42  66ff7610         PUSH dword ptr [BP + 0x10]
1018:4a46  9a8caf1010       CALLF 0x1010:af8c
1018:4a4b  8b460a           MOV AX,word ptr [BP + 0xa]
1018:4a4e  8946f8           MOV word ptr [BP + -0x8],AX
1018:4a51  c746f60100       MOV word ptr [BP + -0xa],0x1
LAB_1018_4a56:
1018:4a56  8b7ef8           MOV DI,word ptr [BP + -0x8]
LAB_1018_4a59:
1018:4a59  8bf7             MOV SI,DI
1018:4a5b  897ef4           MOV word ptr [BP + -0xc],DI
1018:4a5e  47               INC DI
1018:4a5f  56               PUSH SI
1018:4a60  66ff760c         PUSH dword ptr [BP + 0xc]
1018:4a64  9a20af1010       CALLF 0x1010:af20
1018:4a69  8846ff           MOV byte ptr [BP + -0x1],AL
1018:4a6c  0ac0             OR AL,AL
1018:4a6e  740a             JZ 0x1018:4a7a
1018:4a70  98               CBW
1018:4a71  8bd8             MOV BX,AX
1018:4a73  f687870a07       TEST byte ptr [BX + 0xa87],0x7
1018:4a78  74df             JZ 0x1018:4a59
LAB_1018_4a7a:
1018:4a7a  897ef8           MOV word ptr [BP + -0x8],DI
1018:4a7d  807eff00         CMP byte ptr [BP + -0x1],0x0
1018:4a81  0f842702         JZ 0x1018:4cac
1018:4a85  33f6             XOR SI,SI
1018:4a87  8976fa           MOV word ptr [BP + -0x6],SI
1018:4a8a  807eff00         CMP byte ptr [BP + -0x1],0x0
1018:4a8e  743b             JZ 0x1018:4acb
LAB_1018_4a90:
1018:4a90  83fe7b           CMP SI,0x7b
1018:4a93  7d19             JGE 0x1018:4aae
1018:4a95  8a46ff           MOV AL,byte ptr [BP + -0x1]
1018:4a98  98               CBW
1018:4a99  8bd8             MOV BX,AX
1018:4a9b  f687870a02       TEST byte ptr [BX + 0xa87],0x2
1018:4aa0  7404             JZ 0x1018:4aa6
1018:4aa2  2c20             SUB AL,0x20
1018:4aa4  eb03             JMP 0x1018:4aa9
LAB_1018_4aa6:
1018:4aa6  8a46ff           MOV AL,byte ptr [BP + -0x1]
LAB_1018_4aa9:
1018:4aa9  888274ff         MOV byte ptr [BP + SI + 0xff74],AL
1018:4aad  46               INC SI
LAB_1018_4aae:
1018:4aae  57               PUSH DI
1018:4aaf  47               INC DI
1018:4ab0  66ff760c         PUSH dword ptr [BP + 0xc]
1018:4ab4  9a20af1010       CALLF 0x1010:af20
1018:4ab9  8846ff           MOV byte ptr [BP + -0x1],AL
1018:4abc  0ac0             OR AL,AL
1018:4abe  7408             JZ 0x1018:4ac8
1018:4ac0  3c20             CMP AL,0x20
1018:4ac2  7e04             JLE 0x1018:4ac8
1018:4ac4  3c2e             CMP AL,0x2e
1018:4ac6  75c8             JNZ 0x1018:4a90
LAB_1018_4ac8:
1018:4ac8  8976fa           MOV word ptr [BP + -0x6],SI
LAB_1018_4acb:
1018:4acb  8b76fa           MOV SI,word ptr [BP + -0x6]
1018:4ace  c68274ff00       MOV byte ptr [BP + SI + 0xff74],0x0
1018:4ad3  c746fc0000       MOV word ptr [BP + -0x4],0x0
1018:4ad8  897ef8           MOV word ptr [BP + -0x8],DI
1018:4adb  807eff2e         CMP byte ptr [BP + -0x1],0x2e
1018:4adf  7515             JNZ 0x1018:4af6
1018:4ae1  57               PUSH DI
1018:4ae2  47               INC DI
1018:4ae3  66ff760c         PUSH dword ptr [BP + 0xc]
1018:4ae7  9a20af1010       CALLF 0x1010:af20
1018:4aec  8846ff           MOV byte ptr [BP + -0x1],AL
1018:4aef  0ac0             OR AL,AL
1018:4af1  7549             JNZ 0x1018:4b3c
1018:4af3  897ef8           MOV word ptr [BP + -0x8],DI
LAB_1018_4af6:
1018:4af6  8b7efc           MOV DI,word ptr [BP + -0x4]
LAB_1018_4af9:
1018:4af9  c643f000         MOV byte ptr [BP + DI + -0x10],0x0
1018:4afd  837efa00         CMP word ptr [BP + -0x6],0x0
1018:4b01  0f849f01         JZ 0x1018:4ca4
1018:4b05  0bff             OR DI,DI
1018:4b07  0f849901         JZ 0x1018:4ca4
1018:4b0b  bbfe7e           MOV BX,0x7efe
1018:4b0e  b81810           MOV AX,0x1018
1018:4b11  8bfb             MOV DI,BX
1018:4b13  8d76f0           LEA SI,[BP + -0x10]
1018:4b16  8ec0             MOV ES,AX
1018:4b18  b9ffff           MOV CX,0xffff
1018:4b1b  33c0             XOR AX,AX
1018:4b1d  f2ae             SCASB.REPNE ES:DI
1018:4b1f  f7d1             NOT CX
1018:4b21  2bf9             SUB DI,CX
1018:4b23  f3a6             CMPSB.REPE ES:DI,SI
1018:4b25  7405             JZ 0x1018:4b2c
1018:4b27  1bc0             SBB AX,AX
1018:4b29  1dffff           SBB AX,0xffff
LAB_1018_4b2c:
1018:4b2c  0bc0             OR AX,AX
1018:4b2e  0f858600         JNZ 0x1018:4bb8
1018:4b32  80bef4fe00       CMP byte ptr [BP + 0xfef4],0x0
1018:4b37  7449             JZ 0x1018:4b82
1018:4b39  e9a800           JMP 0x1018:4be4
LAB_1018_4b3c:
1018:4b3c  897ef8           MOV word ptr [BP + -0x8],DI
1018:4b3f  8b7efc           MOV DI,word ptr [BP + -0x4]
1018:4b42  8b76f8           MOV SI,word ptr [BP + -0x8]
LAB_1018_4b45:
1018:4b45  807eff20         CMP byte ptr [BP + -0x1],0x20
1018:4b49  7e30             JLE 0x1018:4b7b
1018:4b4b  83ff03           CMP DI,0x3
1018:4b4e  7d19             JGE 0x1018:4b69
1018:4b50  8a46ff           MOV AL,byte ptr [BP + -0x1]
1018:4b53  98               CBW
1018:4b54  8bd8             MOV BX,AX
1018:4b56  f687870a02       TEST byte ptr [BX + 0xa87],0x2
1018:4b5b  7405             JZ 0x1018:4b62
1018:4b5d  2c20             SUB AL,0x20
1018:4b5f  eb04             JMP 0x1018:4b65
LAB_1018_4b62:
1018:4b62  8a46ff           MOV AL,byte ptr [BP + -0x1]
LAB_1018_4b65:
1018:4b65  8843f0           MOV byte ptr [BP + DI + -0x10],AL
1018:4b68  47               INC DI
LAB_1018_4b69:
1018:4b69  56               PUSH SI
1018:4b6a  46               INC SI
1018:4b6b  66ff760c         PUSH dword ptr [BP + 0xc]
1018:4b6f  9a20af1010       CALLF 0x1010:af20
1018:4b74  8846ff           MOV byte ptr [BP + -0x1],AL
1018:4b77  0ac0             OR AL,AL
1018:4b79  75ca             JNZ 0x1018:4b45
LAB_1018_4b7b:
1018:4b7b  8976f8           MOV word ptr [BP + -0x8],SI
1018:4b7e  e978ff           JMP 0x1018:4af9
LAB_1018_4b82:
1018:4b82  8dbe74ff         LEA DI,[BP + 0xff74]
1018:4b86  8db6f4fe         LEA SI,[BP + 0xfef4]
1018:4b8a  8cd1             MOV CX,SS
1018:4b8c  8ec1             MOV ES,CX
1018:4b8e  1e               PUSH DS
1018:4b8f  b9ffff           MOV CX,0xffff
1018:4b92  f2ae             SCASB.REPNE ES:DI
1018:4b94  f7d1             NOT CX
1018:4b96  2bf9             SUB DI,CX
1018:4b98  87fe             XCHG SI,DI
1018:4b9a  1e               PUSH DS
1018:4b9b  06               PUSH ES
1018:4b9c  1f               POP DS
1018:4b9d  07               POP ES
1018:4b9e  d1e9             SHR CX,0x1
1018:4ba0  f3a5             MOVSW.REP ES:DI,SI
1018:4ba2  13c9             ADC CX,CX
1018:4ba4  f3a4             MOVSB.REP ES:DI,SI
1018:4ba6  1f               POP DS
1018:4ba7  bb027f           MOV BX,0x7f02
1018:4baa  b81810           MOV AX,0x1018
1018:4bad  8bc8             MOV CX,AX
1018:4baf  8bfb             MOV DI,BX
1018:4bb1  8db6f4fe         LEA SI,[BP + 0xfef4]
1018:4bb5  e9c700           JMP 0x1018:4c7f
LAB_1018_4bb8:
1018:4bb8  bb087f           MOV BX,0x7f08
1018:4bbb  b81810           MOV AX,0x1018
1018:4bbe  8bfb             MOV DI,BX
1018:4bc0  8d76f0           LEA SI,[BP + -0x10]
1018:4bc3  8ec0             MOV ES,AX
1018:4bc5  b9ffff           MOV CX,0xffff
1018:4bc8  33c0             XOR AX,AX
1018:4bca  f2ae             SCASB.REPNE ES:DI
1018:4bcc  f7d1             NOT CX
1018:4bce  2bf9             SUB DI,CX
1018:4bd0  f3a6             CMPSB.REPE ES:DI,SI
1018:4bd2  7405             JZ 0x1018:4bd9
1018:4bd4  1bc0             SBB AX,AX
1018:4bd6  1dffff           SBB AX,0xffff
LAB_1018_4bd9:
1018:4bd9  0bc0             OR AX,AX
1018:4bdb  7543             JNZ 0x1018:4c20
1018:4bdd  80be74fe00       CMP byte ptr [BP + 0xfe74],0x0
1018:4be2  7406             JZ 0x1018:4bea
LAB_1018_4be4:
1018:4be4  8946f6           MOV word ptr [BP + -0xa],AX
1018:4be7  e9ba00           JMP 0x1018:4ca4
LAB_1018_4bea:
1018:4bea  8dbe74ff         LEA DI,[BP + 0xff74]
1018:4bee  8db674fe         LEA SI,[BP + 0xfe74]
1018:4bf2  8cd1             MOV CX,SS
1018:4bf4  8ec1             MOV ES,CX
1018:4bf6  1e               PUSH DS
1018:4bf7  b9ffff           MOV CX,0xffff
1018:4bfa  f2ae             SCASB.REPNE ES:DI
1018:4bfc  f7d1             NOT CX
1018:4bfe  2bf9             SUB DI,CX
1018:4c00  87fe             XCHG SI,DI
1018:4c02  1e               PUSH DS
1018:4c03  06               PUSH ES
1018:4c04  1f               POP DS
1018:4c05  07               POP ES
1018:4c06  d1e9             SHR CX,0x1
1018:4c08  f3a5             MOVSW.REP ES:DI,SI
1018:4c0a  13c9             ADC CX,CX
1018:4c0c  f3a4             MOVSB.REP ES:DI,SI
1018:4c0e  1f               POP DS
1018:4c0f  bb0c7f           MOV BX,0x7f0c
1018:4c12  b81810           MOV AX,0x1018
1018:4c15  8bc8             MOV CX,AX
1018:4c17  8bfb             MOV DI,BX
1018:4c19  8db674fe         LEA SI,[BP + 0xfe74]
1018:4c1d  eb60             JMP 0x1018:4c7f
LAB_1018_4c20:
1018:4c20  bb127f           MOV BX,0x7f12
1018:4c23  b81810           MOV AX,0x1018
1018:4c26  8bfb             MOV DI,BX
1018:4c28  8d76f0           LEA SI,[BP + -0x10]
1018:4c2b  8ec0             MOV ES,AX
1018:4c2d  b9ffff           MOV CX,0xffff
1018:4c30  33c0             XOR AX,AX
1018:4c32  f2ae             SCASB.REPNE ES:DI
1018:4c34  f7d1             NOT CX
1018:4c36  2bf9             SUB DI,CX
1018:4c38  f3a6             CMPSB.REPE ES:DI,SI
1018:4c3a  7405             JZ 0x1018:4c41
1018:4c3c  1bc0             SBB AX,AX
1018:4c3e  1dffff           SBB AX,0xffff
LAB_1018_4c41:
1018:4c41  0bc0             OR AX,AX
1018:4c43  755f             JNZ 0x1018:4ca4
1018:4c45  80bef4fd00       CMP byte ptr [BP + 0xfdf4],0x0
1018:4c4a  7598             JNZ 0x1018:4be4
1018:4c4c  8dbe74ff         LEA DI,[BP + 0xff74]
1018:4c50  8db6f4fd         LEA SI,[BP + 0xfdf4]
1018:4c54  8cd1             MOV CX,SS
1018:4c56  8ec1             MOV ES,CX
1018:4c58  1e               PUSH DS
1018:4c59  b9ffff           MOV CX,0xffff
1018:4c5c  f2ae             SCASB.REPNE ES:DI
1018:4c5e  f7d1             NOT CX
1018:4c60  2bf9             SUB DI,CX
1018:4c62  87fe             XCHG SI,DI
1018:4c64  1e               PUSH DS
1018:4c65  06               PUSH ES
1018:4c66  1f               POP DS
1018:4c67  07               POP ES
1018:4c68  d1e9             SHR CX,0x1
1018:4c6a  f3a5             MOVSW.REP ES:DI,SI
1018:4c6c  13c9             ADC CX,CX
1018:4c6e  f3a4             MOVSB.REP ES:DI,SI
1018:4c70  1f               POP DS
1018:4c71  bb167f           MOV BX,0x7f16
1018:4c74  b81810           MOV AX,0x1018
1018:4c77  8bc8             MOV CX,AX
1018:4c79  8bfb             MOV DI,BX
1018:4c7b  8db6f4fd         LEA SI,[BP + 0xfdf4]
LAB_1018_4c7f:
1018:4c7f  8ec1             MOV ES,CX
1018:4c81  1e               PUSH DS
1018:4c82  b9ffff           MOV CX,0xffff
1018:4c85  33c0             XOR AX,AX
1018:4c87  f2ae             SCASB.REPNE ES:DI
1018:4c89  f7d1             NOT CX
1018:4c8b  2bf9             SUB DI,CX
1018:4c8d  51               PUSH CX
1018:4c8e  87fe             XCHG SI,DI
1018:4c90  1e               PUSH DS
1018:4c91  06               PUSH ES
1018:4c92  1f               POP DS
1018:4c93  07               POP ES
1018:4c94  b9ffff           MOV CX,0xffff
1018:4c97  f2ae             SCASB.REPNE ES:DI
1018:4c99  4f               DEC DI
1018:4c9a  59               POP CX
1018:4c9b  d1e9             SHR CX,0x1
1018:4c9d  f3a5             MOVSW.REP ES:DI,SI
1018:4c9f  13c9             ADC CX,CX
1018:4ca1  f3a4             MOVSB.REP ES:DI,SI
1018:4ca3  1f               POP DS
LAB_1018_4ca4:
1018:4ca4  837ef600         CMP word ptr [BP + -0xa],0x0
1018:4ca8  0f85aafd         JNZ 0x1018:4a56
LAB_1018_4cac:
1018:4cac  33c0             XOR AX,AX
1018:4cae  a32c0a           MOV [0xa2c],AX
1018:4cb1  a32a0a           MOV [0xa2a],AX
1018:4cb4  a32e0a           MOV [0xa2e],AX
1018:4cb7  8b7610           MOV SI,word ptr [BP + 0x10]
1018:4cba  3886f4fe         CMP byte ptr [BP + 0xfef4],AL
1018:4cbe  7432             JZ 0x1018:4cf2
1018:4cc0  ff7612           PUSH word ptr [BP + 0x12]
1018:4cc3  56               PUSH SI
1018:4cc4  9a78af1010       CALLF 0x1010:af78
1018:4cc9  0bc0             OR AX,AX
1018:4ccb  750b             JNZ 0x1018:4cd8
1018:4ccd  6a0a             PUSH 0xa
1018:4ccf  ff7612           PUSH word ptr [BP + 0x12]
1018:4cd2  56               PUSH SI
1018:4cd3  9a98b51010       CALLF 0x1010:b598
LAB_1018_4cd8:
1018:4cd8  8d86f4fe         LEA AX,[BP + 0xfef4]
1018:4cdc  16               PUSH SS
1018:4cdd  50               PUSH AX
1018:4cde  ff7612           PUSH word ptr [BP + 0x12]
1018:4ce1  56               PUSH SI
1018:4ce2  9a92b41010       CALLF 0x1010:b492
1018:4ce7  c7062a0a0100     MOV word ptr [0xa2a],0x1
1018:4ced  800e2e0a01       OR byte ptr [0xa2e],0x1
LAB_1018_4cf2:
1018:4cf2  80be74fe00       CMP byte ptr [BP + 0xfe74],0x0
1018:4cf7  7432             JZ 0x1018:4d2b
1018:4cf9  ff7612           PUSH word ptr [BP + 0x12]
1018:4cfc  56               PUSH SI
1018:4cfd  9a78af1010       CALLF 0x1010:af78
1018:4d02  0bc0             OR AX,AX
1018:4d04  750b             JNZ 0x1018:4d11
1018:4d06  6a0a             PUSH 0xa
1018:4d08  ff7612           PUSH word ptr [BP + 0x12]
1018:4d0b  56               PUSH SI
1018:4d0c  9a98b51010       CALLF 0x1010:b598
LAB_1018_4d11:
1018:4d11  8d8674fe         LEA AX,[BP + 0xfe74]
1018:4d15  16               PUSH SS
1018:4d16  50               PUSH AX
1018:4d17  ff7612           PUSH word ptr [BP + 0x12]
1018:4d1a  56               PUSH SI
1018:4d1b  9a92b41010       CALLF 0x1010:b492
1018:4d20  c7062c0a0100     MOV word ptr [0xa2c],0x1
1018:4d26  800e2e0a02       OR byte ptr [0xa2e],0x2
LAB_1018_4d2b:
1018:4d2b  80bef4fd00       CMP byte ptr [BP + 0xfdf4],0x0
1018:4d30  742c             JZ 0x1018:4d5e
1018:4d32  ff7612           PUSH word ptr [BP + 0x12]
1018:4d35  56               PUSH SI
1018:4d36  9a78af1010       CALLF 0x1010:af78
1018:4d3b  0bc0             OR AX,AX
1018:4d3d  750b             JNZ 0x1018:4d4a
1018:4d3f  6a0a             PUSH 0xa
1018:4d41  ff7612           PUSH word ptr [BP + 0x12]
1018:4d44  56               PUSH SI
1018:4d45  9a98b51010       CALLF 0x1010:b598
LAB_1018_4d4a:
1018:4d4a  8d86f4fd         LEA AX,[BP + 0xfdf4]
1018:4d4e  16               PUSH SS
1018:4d4f  50               PUSH AX
1018:4d50  ff7612           PUSH word ptr [BP + 0x12]
1018:4d53  56               PUSH SI
1018:4d54  9a92b41010       CALLF 0x1010:b492
1018:4d59  800e2e0a04       OR byte ptr [0xa2e],0x4
LAB_1018_4d5e:
1018:4d5e  ff7612           PUSH word ptr [BP + 0x12]
1018:4d61  56               PUSH SI
1018:4d62  9a78af1010       CALLF 0x1010:af78
1018:4d67  0bc0             OR AX,AX
1018:4d69  7505             JNZ 0x1018:4d70
1018:4d6b  8b5ef4           MOV BX,word ptr [BP + -0xc]
1018:4d6e  eb02             JMP 0x1018:4d72
LAB_1018_4d70:
1018:4d70  33db             XOR BX,BX
LAB_1018_4d72:
1018:4d72  8bc3             MOV AX,BX
1018:4d74  5e               POP SI
1018:4d75  5f               POP DI
1018:4d76  c9               LEAVE
1018:4d77  ca0e00           RETF 0xe

; ==== vet_Step ====
1018:4d7a  c8440000         ENTER 0x44,0x0
1018:4d7e  57               PUSH DI
1018:4d7f  56               PUSH SI
1018:4d80  f606a82501       TEST byte ptr [0x25a8],0x1
1018:4d85  751e             JNZ 0x1018:4da5
1018:4d87  800ea82501       OR byte ptr [0x25a8],0x1
1018:4d8c  682810           PUSH 0x1028
1018:4d8f  68e800           PUSH 0xe8
1018:4d92  9aeeaa1010       CALLF 0x1010:aaee
1018:4d97  681810           PUSH 0x1018
1018:4d9a  681c79           PUSH 0x791c
1018:4d9d  9a2c3b0010       CALLF 0x1000:3b2c
1018:4da2  83c404           ADD SP,0x4
LAB_1018_4da5:
1018:4da5  c47606           LES SI,[BP + 0x6]
1018:4da8  c746f00100       MOV word ptr [BP + -0x10],0x1
1018:4dad  668b460e         MOV EAX,dword ptr [BP + 0xe]
1018:4db1  8b5610           MOV DX,word ptr [BP + 0x10]
1018:4db4  66263984d202     CMP dword ptr ES:[SI + 0x2d2],EAX
1018:4dba  761c             JBE 0x1018:4dd8
1018:4dbc  268984d202       MOV word ptr ES:[SI + 0x2d2],AX
1018:4dc1  268994d402       MOV word ptr ES:[SI + 0x2d4],DX
1018:4dc6  8b7e0c           MOV DI,word ptr [BP + 0xc]
LAB_1018_4dc9:
1018:4dc9  662683bcde0200   CMP dword ptr ES:[SI + 0x2de],0x0
1018:4dd0  0f858c00         JNZ 0x1018:4e60
1018:4dd4  e99701           JMP 0x1018:4f6e
LAB_1018_4dd8:
1018:4dd8  8b7e0c           MOV DI,word ptr [BP + 0xc]
1018:4ddb  0bff             OR DI,DI
1018:4ddd  7405             JZ 0x1018:4de4
1018:4ddf  897ef8           MOV word ptr [BP + -0x8],DI
1018:4de2  eb05             JMP 0x1018:4de9
LAB_1018_4de4:
1018:4de4  c746f80600       MOV word ptr [BP + -0x8],0x6
LAB_1018_4de9:
1018:4de9  c746fa0000       MOV word ptr [BP + -0x6],0x0
1018:4dee  262b84d202       SUB AX,word ptr ES:[SI + 0x2d2]
1018:4df3  261b94d402       SBB DX,word ptr ES:[SI + 0x2d4]
1018:4df8  8946fc           MOV word ptr [BP + -0x4],AX
1018:4dfb  8956fe           MOV word ptr [BP + -0x2],DX
1018:4dfe  3b56fa           CMP DX,word ptr [BP + -0x6]
1018:4e01  72c6             JC 0x1018:4dc9
1018:4e03  7705             JA 0x1018:4e0a
1018:4e05  3b46f8           CMP AX,word ptr [BP + -0x8]
1018:4e08  72bf             JC 0x1018:4dc9
LAB_1018_4e0a:
1018:4e0a  66ff76f8         PUSH dword ptr [BP + -0x8]
1018:4e0e  66ff76f8         PUSH dword ptr [BP + -0x8]
1018:4e12  52               PUSH DX
1018:4e13  50               PUSH AX
1018:4e14  6658             POP EAX
1018:4e16  6659             POP ECX
1018:4e18  6633d2           XOR EDX,EDX
1018:4e1b  66f7f1           DIV ECX
1018:4e1e  668946fc         MOV dword ptr [BP + -0x4],EAX
1018:4e22  6659             POP ECX
1018:4e24  66f7e1           MUL ECX
1018:4e27  66260184d202     ADD dword ptr ES:[SI + 0x2d2],EAX
1018:4e2d  681810           PUSH 0x1018
1018:4e30  683880           PUSH -0x7fc8
1018:4e33  6a00             PUSH 0x0
1018:4e35  ff7608           PUSH word ptr [BP + 0x8]
1018:4e38  56               PUSH SI
1018:4e39  9a145e1810       CALLF 0x1018:5e14
1018:4e3e  0346fc           ADD AX,word ptr [BP + -0x4]
1018:4e41  8e4608           MOV ES,word ptr [BP + 0x8]
1018:4e44  268984d801       MOV word ptr ES:[SI + 0x1d8],AX
1018:4e49  681810           PUSH 0x1018
1018:4e4c  683880           PUSH -0x7fc8
1018:4e4f  50               PUSH AX
1018:4e50  666a00           PUSH 0x0
1018:4e53  06               PUSH ES
1018:4e54  56               PUSH SI
1018:4e55  9a905b1810       CALLF 0x1018:5b90
1018:4e5a  8e4608           MOV ES,word ptr [BP + 0x8]
1018:4e5d  e969ff           JMP 0x1018:4dc9
LAB_1018_4e60:
1018:4e60  2bc9             SUB CX,CX
1018:4e62  8b460e           MOV AX,word ptr [BP + 0xe]
1018:4e65  8b5610           MOV DX,word ptr [BP + 0x10]
1018:4e68  2b06a025         SUB AX,word ptr [0x25a0]
1018:4e6c  1b16a225         SBB DX,word ptr [0x25a2]
1018:4e70  3bd1             CMP DX,CX
1018:4e72  0f82e800         JC 0x1018:4f5e
1018:4e76  7706             JA 0x1018:4e7e
1018:4e78  3bc7             CMP AX,DI
1018:4e7a  0f82e000         JC 0x1018:4f5e
LAB_1018_4e7e:
1018:4e7e  668b460e         MOV EAX,dword ptr [BP + 0xe]
1018:4e82  66a3a025         MOV [0x25a0],EAX
LAB_1018_4e86:
1018:4e86  26398cdc01       CMP word ptr ES:[SI + 0x1dc],CX
1018:4e8b  7509             JNZ 0x1018:4e96
1018:4e8d  26398cec01       CMP word ptr ES:[SI + 0x1ec],CX
1018:4e92  0f84f000         JZ 0x1018:4f86
LAB_1018_4e96:
1018:4e96  26398cdc02       CMP word ptr ES:[SI + 0x2dc],CX
1018:4e9b  0f85e700         JNZ 0x1018:4f86
1018:4e9f  390e340a         CMP word ptr [0xa34],CX
1018:4ea3  0f841b02         JZ 0x1018:50c2
1018:4ea7  26398cda01       CMP word ptr ES:[SI + 0x1da],CX
1018:4eac  7433             JZ 0x1018:4ee1
1018:4eae  668b460e         MOV EAX,dword ptr [BP + 0xe]
1018:4eb2  662b06a425       SUB EAX,dword ptr [0x25a4]
1018:4eb7  663df4010000     CMP EAX,0x1f4
1018:4ebd  0f820102         JC 0x1018:50c2
1018:4ec1  390e2c0a         CMP word ptr [0xa2c],CX
1018:4ec5  740a             JZ 0x1018:4ed1
1018:4ec7  26f684da0104     TEST byte ptr ES:[SI + 0x1da],0x4
1018:4ecd  0f85f101         JNZ 0x1018:50c2
LAB_1018_4ed1:
1018:4ed1  390e2a0a         CMP word ptr [0xa2a],CX
1018:4ed5  740a             JZ 0x1018:4ee1
1018:4ed7  26f684da0108     TEST byte ptr ES:[SI + 0x1da],0x8
1018:4edd  0f85e101         JNZ 0x1018:50c2
LAB_1018_4ee1:
1018:4ee1  26398c8e00       CMP word ptr ES:[SI + 0x8e],CX
1018:4ee6  0f848e00         JZ 0x1018:4f78
1018:4eea  8bc6             MOV AX,SI
1018:4eec  8b5608           MOV DX,word ptr [BP + 0x8]
1018:4eef  058200           ADD AX,0x82
1018:4ef2  52               PUSH DX
1018:4ef3  50               PUSH AX
1018:4ef4  9a58af1010       CALLF 0x1010:af58
1018:4ef9  8bf8             MOV DI,AX
1018:4efb  8956fe           MOV word ptr [BP + -0x2],DX
1018:4efe  8e4608           MOV ES,word ptr [BP + 0x8]
1018:4f01  662683bca20000   CMP dword ptr ES:[SI + 0xa2],0x0
1018:4f08  741e             JZ 0x1018:4f28
1018:4f0a  662683bca60000   CMP dword ptr ES:[SI + 0xa6],0x0
1018:4f11  7415             JZ 0x1018:4f28
1018:4f13  6626ffb4a600     PUSH dword ptr ES:[SI + 0xa6]
1018:4f19  6a00             PUSH 0x0
1018:4f1b  52               PUSH DX
1018:4f1c  57               PUSH DI
1018:4f1d  6626ffb4a200     PUSH dword ptr ES:[SI + 0xa2]
1018:4f23  9ac6aa1010       CALLF 0x1010:aac6
LAB_1018_4f28:
1018:4f28  8e4608           MOV ES,word ptr [BP + 0x8]
1018:4f2b  26808cda0101     OR byte ptr ES:[SI + 0x1da],0x1
1018:4f31  8d848200         LEA AX,[SI + 0x82]
1018:4f35  06               PUSH ES
1018:4f36  50               PUSH AX
1018:4f37  8d4424           LEA AX,[SI + 0x24]
1018:4f3a  06               PUSH ES
1018:4f3b  50               PUSH AX
1018:4f3c  26ffb48e00       PUSH word ptr ES:[SI + 0x8e]
1018:4f41  06               PUSH ES
1018:4f42  56               PUSH SI
1018:4f43  9ac0491810       CALLF 0x1018:49c0
1018:4f48  8e4608           MOV ES,word ptr [BP + 0x8]
1018:4f4b  2689848e00       MOV word ptr ES:[SI + 0x8e],AX
1018:4f50  668b460e         MOV EAX,dword ptr [BP + 0xe]
1018:4f54  66a3a425         MOV [0x25a4],EAX
1018:4f58  8e4608           MOV ES,word ptr [BP + 0x8]
1018:4f5b  e96401           JMP 0x1018:50c2
LAB_1018_4f5e:
1018:4f5e  26398cd602       CMP word ptr ES:[SI + 0x2d6],CX
1018:4f63  0f851fff         JNZ 0x1018:4e86
1018:4f67  394e0a           CMP word ptr [BP + 0xa],CX
1018:4f6a  0f8518ff         JNZ 0x1018:4e86
LAB_1018_4f6e:
1018:4f6e  b80100           MOV AX,0x1
1018:4f71  5e               POP SI
1018:4f72  5f               POP DI
1018:4f73  c9               LEAVE
1018:4f74  ca0c00           RETF 0xc
LAB_1018_4f78:
1018:4f78  2680a4da01fe     AND byte ptr ES:[SI + 0x1da],0xfe
1018:4f7e  890e340a         MOV word ptr [0xa34],CX
1018:4f82  e93d01           JMP 0x1018:50c2
LAB_1018_4f86:
1018:4f86  2683bcec0101     CMP word ptr ES:[SI + 0x1ec],0x1
1018:4f8c  1bc0             SBB AX,AX
1018:4f8e  f7d8             NEG AX
1018:4f90  a3360a           MOV [0xa36],AX
1018:4f93  8b7efa           MOV DI,word ptr [BP + -0x6]
1018:4f96  26398cdc02       CMP word ptr ES:[SI + 0x2dc],CX
1018:4f9b  7575             JNZ 0x1018:5012
1018:4f9d  894ef8           MOV word ptr [BP + -0x8],CX
1018:4fa0  8bc6             MOV AX,SI
1018:4fa2  8b5608           MOV DX,word ptr [BP + 0x8]
1018:4fa5  052400           ADD AX,0x24
1018:4fa8  52               PUSH DX
1018:4fa9  50               PUSH AX
1018:4faa  9a6aaf1010       CALLF 0x1010:af6a
1018:4faf  0bc0             OR AX,AX
1018:4fb1  7e05             JLE 0x1018:4fb8
1018:4fb3  bf0100           MOV DI,0x1
1018:4fb6  eb02             JMP 0x1018:4fba
LAB_1018_4fb8:
1018:4fb8  33ff             XOR DI,DI
LAB_1018_4fba:
1018:4fba  0bff             OR DI,DI
1018:4fbc  7509             JNZ 0x1018:4fc7
1018:4fbe  8e4608           MOV ES,word ptr [BP + 0x8]
1018:4fc1  26397c78         CMP word ptr ES:[SI + 0x78],DI
1018:4fc5  743f             JZ 0x1018:5006
LAB_1018_4fc7:
1018:4fc7  8bc6             MOV AX,SI
1018:4fc9  8b5608           MOV DX,word ptr [BP + 0x8]
1018:4fcc  056c00           ADD AX,0x6c
1018:4fcf  52               PUSH DX
1018:4fd0  50               PUSH AX
1018:4fd1  9a58af1010       CALLF 0x1010:af58
1018:4fd6  8946fc           MOV word ptr [BP + -0x4],AX
1018:4fd9  8956fe           MOV word ptr [BP + -0x2],DX
1018:4fdc  8e4608           MOV ES,word ptr [BP + 0x8]
1018:4fdf  662683bc920000   CMP dword ptr ES:[SI + 0x92],0x0
1018:4fe6  741e             JZ 0x1018:5006
1018:4fe8  662683bc960000   CMP dword ptr ES:[SI + 0x96],0x0
1018:4fef  7415             JZ 0x1018:5006
1018:4ff1  6626ffb49600     PUSH dword ptr ES:[SI + 0x96]
1018:4ff7  52               PUSH DX
1018:4ff8  ff76fc           PUSH word ptr [BP + -0x4]
1018:4ffb  6626ffb49200     PUSH dword ptr ES:[SI + 0x92]
1018:5001  9ab4aa1010       CALLF 0x1010:aab4
LAB_1018_5006:
1018:5006  ff7608           PUSH word ptr [BP + 0x8]
1018:5009  56               PUSH SI
1018:500a  9a22481810       CALLF 0x1018:4822
1018:500f  8e4608           MOV ES,word ptr [BP + 0x8]
LAB_1018_5012:
1018:5012  26837c7a00       CMP word ptr ES:[SI + 0x7a],0x0
1018:5017  7507             JNZ 0x1018:5020
1018:5019  26837c7800       CMP word ptr ES:[SI + 0x78],0x0
1018:501e  742f             JZ 0x1018:504f
LAB_1018_5020:
1018:5020  681810           PUSH 0x1018
1018:5023  681c7f           PUSH 0x7f1c
1018:5026  8bc6             MOV AX,SI
1018:5028  8b5608           MOV DX,word ptr [BP + 0x8]
1018:502b  056c00           ADD AX,0x6c
1018:502e  52               PUSH DX
1018:502f  50               PUSH AX
1018:5030  9a58af1010       CALLF 0x1010:af58
1018:5035  52               PUSH DX
1018:5036  50               PUSH AX
1018:5037  9a52120010       CALLF 0x1000:1252
1018:503c  83c408           ADD SP,0x8
1018:503f  0bc0             OR AX,AX
1018:5041  0f858b01         JNZ 0x1018:51d0
LAB_1018_5045:
1018:5045  8e4608           MOV ES,word ptr [BP + 0x8]
LAB_1018_5048:
1018:5048  26c784da020000   MOV word ptr ES:[SI + 0x2da],0x0
LAB_1018_504f:
1018:504f  2683bcda0200     CMP word ptr ES:[SI + 0x2da],0x0
1018:5055  7543             JNZ 0x1018:509a
1018:5057  0bff             OR DI,DI
1018:5059  743f             JZ 0x1018:509a
1018:505b  833e360a00       CMP word ptr [0xa36],0x0
1018:5060  7438             JZ 0x1018:509a
1018:5062  8bc6             MOV AX,SI
1018:5064  8b5608           MOV DX,word ptr [BP + 0x8]
1018:5067  058200           ADD AX,0x82
1018:506a  52               PUSH DX
1018:506b  50               PUSH AX
1018:506c  8d4c24           LEA CX,[SI + 0x24]
1018:506f  52               PUSH DX
1018:5070  51               PUSH CX
1018:5071  6a00             PUSH 0x0
1018:5073  52               PUSH DX
1018:5074  56               PUSH SI
1018:5075  8946ce           MOV word ptr [BP + -0x32],AX
1018:5078  8956d0           MOV word ptr [BP + -0x30],DX
1018:507b  9ac0491810       CALLF 0x1018:49c0
1018:5080  8e4608           MOV ES,word ptr [BP + 0x8]
1018:5083  2689848e00       MOV word ptr ES:[SI + 0x8e],AX
1018:5088  66ff76ce         PUSH dword ptr [BP + -0x32]
1018:508c  9a78af1010       CALLF 0x1010:af78
1018:5091  0bc0             OR AX,AX
1018:5093  0f848b01         JZ 0x1018:5222
1018:5097  8e4608           MOV ES,word ptr [BP + 0x8]
LAB_1018_509a:
1018:509a  26c7848e000000   MOV word ptr ES:[SI + 0x8e],0x0
LAB_1018_50a1:
1018:50a1  2683bcda0200     CMP word ptr ES:[SI + 0x2da],0x0
1018:50a7  7506             JNZ 0x1018:50af
1018:50a9  837ef800         CMP word ptr [BP + -0x8],0x0
1018:50ad  7507             JNZ 0x1018:50b6
LAB_1018_50af:
1018:50af  26837c7800       CMP word ptr ES:[SI + 0x78],0x0
1018:50b4  7406             JZ 0x1018:50bc
LAB_1018_50b6:
1018:50b6  26808cda0101     OR byte ptr ES:[SI + 0x1da],0x1
LAB_1018_50bc:
1018:50bc  c706360a0000     MOV word ptr [0xa36],0x0
LAB_1018_50c2:
1018:50c2  6633c0           XOR EAX,EAX
1018:50c5  668946f4         MOV dword ptr [BP + -0xc],EAX
1018:50c9  8946f8           MOV word ptr [BP + -0x8],AX
1018:50cc  268984dc02       MOV word ptr ES:[SI + 0x2dc],AX
1018:50d1  263984dc01       CMP word ptr ES:[SI + 0x1dc],AX
1018:50d6  7c19             JL 0x1018:50f1
1018:50d8  8bc6             MOV AX,SI
1018:50da  8b5608           MOV DX,word ptr [BP + 0x8]
1018:50dd  051603           ADD AX,0x316
1018:50e0  52               PUSH DX
1018:50e1  50               PUSH AX
1018:50e2  9a82d81010       CALLF 0x1010:d882
1018:50e7  8e4608           MOV ES,word ptr [BP + 0x8]
1018:50ea  263984dc01       CMP word ptr ES:[SI + 0x1dc],AX
1018:50ef  7e0a             JLE 0x1018:50fb
LAB_1018_50f1:
1018:50f1  8e4608           MOV ES,word ptr [BP + 0x8]
1018:50f4  26c784dc010000   MOV word ptr ES:[SI + 0x1dc],0x0
LAB_1018_50fb:
1018:50fb  8e4608           MOV ES,word ptr [BP + 0x8]
1018:50fe  26ffb4dc01       PUSH word ptr ES:[SI + 0x1dc]
1018:5103  8d841603         LEA AX,[SI + 0x316]
1018:5107  06               PUSH ES
1018:5108  50               PUSH AX
1018:5109  9abcd81010       CALLF 0x1010:d8bc
1018:510e  33c0             XOR AX,AX
1018:5110  8e4608           MOV ES,word ptr [BP + 0x8]
1018:5113  268984dc01       MOV word ptr ES:[SI + 0x1dc],AX
1018:5118  8946fa           MOV word ptr [BP + -0x6],AX
1018:511b  b80000           MOV AX,0x0
1018:511e  b92810           MOV CX,0x1028
1018:5121  8946ca           MOV word ptr [BP + -0x36],AX
1018:5124  894ecc           MOV word ptr [BP + -0x34],CX
1018:5127  b80e00           MOV AX,0xe
1018:512a  b92810           MOV CX,0x1028
1018:512d  8946c6           MOV word ptr [BP + -0x3a],AX
1018:5130  894ec8           MOV word ptr [BP + -0x38],CX
1018:5133  b8e800           MOV AX,0xe8
1018:5136  b92810           MOV CX,0x1028
1018:5139  8946c2           MOV word ptr [BP + -0x3e],AX
1018:513c  894ec4           MOV word ptr [BP + -0x3c],CX
1018:513f  b8847f           MOV AX,0x7f84
1018:5142  b91810           MOV CX,0x1018
1018:5145  8946be           MOV word ptr [BP + -0x42],AX
1018:5148  894ec0           MOV word ptr [BP + -0x40],CX
LAB_1018_514b:
1018:514b  ff46fa           INC word ptr [BP + -0x6]
1018:514e  8bc6             MOV AX,SI
1018:5150  8b5608           MOV DX,word ptr [BP + 0x8]
1018:5153  051603           ADD AX,0x316
1018:5156  52               PUSH DX
1018:5157  50               PUSH AX
1018:5158  66ff76ca         PUSH dword ptr [BP + -0x36]
1018:515c  66ff76c6         PUSH dword ptr [BP + -0x3a]
1018:5160  8d46f2           LEA AX,[BP + -0xe]
1018:5163  16               PUSH SS
1018:5164  50               PUSH AX
1018:5165  52               PUSH DX
1018:5166  56               PUSH SI
1018:5167  9ab2441810       CALLF 0x1018:44b2
1018:516c  8bf8             MOV DI,AX
1018:516e  3d2f00           CMP AX,0x2f
1018:5171  0f848705         JZ 0x1018:56fc
1018:5175  0f8fa901         JG 0x1018:5322
1018:5179  3d2700           CMP AX,0x27
1018:517c  0f84cc04         JZ 0x1018:564c
1018:5180  771c             JA 0x1018:519e
1018:5182  3c12             CMP AL,0x12
1018:5184  0f848604         JZ 0x1018:560e
1018:5188  0f8f8001         JG 0x1018:530c
1018:518c  fec8             DEC AL
1018:518e  0f840604         JZ 0x1018:5598
1018:5192  2c04             SUB AL,0x4
1018:5194  0f84d003         JZ 0x1018:5568
1018:5198  2c08             SUB AL,0x8
1018:519a  0f840e04         JZ 0x1018:55ac
LAB_1018_519e:
1018:519e  8e4608           MOV ES,word ptr [BP + 0x8]
1018:51a1  81ff0001         CMP DI,0x100
1018:51a5  0f85c101         JNZ 0x1018:536a
1018:51a9  662683bcb20000   CMP dword ptr ES:[SI + 0xb2],0x0
1018:51b0  0f84d606         JZ 0x1018:588a
1018:51b4  662683bcb60000   CMP dword ptr ES:[SI + 0xb6],0x0
1018:51bb  0f84cb06         JZ 0x1018:588a
1018:51bf  6626ffb4b600     PUSH dword ptr ES:[SI + 0xb6]
1018:51c5  6a02             PUSH 0x2
1018:51c7  681810           PUSH 0x1018
1018:51ca  68227f           PUSH 0x7f22
1018:51cd  e98903           JMP 0x1018:5559
LAB_1018_51d0:
1018:51d0  8bc6             MOV AX,SI
1018:51d2  8b5608           MOV DX,word ptr [BP + 0x8]
1018:51d5  056c00           ADD AX,0x6c
1018:51d8  52               PUSH DX
1018:51d9  50               PUSH AX
1018:51da  9a58af1010       CALLF 0x1010:af58
1018:51df  8946fc           MOV word ptr [BP + -0x4],AX
1018:51e2  8956fe           MOV word ptr [BP + -0x2],DX
1018:51e5  8e4608           MOV ES,word ptr [BP + 0x8]
1018:51e8  662683bc9a0000   CMP dword ptr ES:[SI + 0x9a],0x0
1018:51ef  0f8452fe         JZ 0x1018:5045
1018:51f3  662683bc9e0000   CMP dword ptr ES:[SI + 0x9e],0x0
1018:51fa  0f844afe         JZ 0x1018:5048
1018:51fe  6626ffb49e00     PUSH dword ptr ES:[SI + 0x9e]
1018:5204  52               PUSH DX
1018:5205  ff76fc           PUSH word ptr [BP + -0x4]
1018:5208  6626ffb49a00     PUSH dword ptr ES:[SI + 0x9a]
1018:520e  9ab4aa1010       CALLF 0x1010:aab4
1018:5213  8e4608           MOV ES,word ptr [BP + 0x8]
1018:5216  268984da02       MOV word ptr ES:[SI + 0x2da],AX
1018:521b  8e4608           MOV ES,word ptr [BP + 0x8]
1018:521e  e92efe           JMP 0x1018:504f
LAB_1018_5222:
1018:5222  833e2e0a04       CMP word ptr [0xa2e],0x4
1018:5227  7553             JNZ 0x1018:527c
1018:5229  8bc6             MOV AX,SI
1018:522b  8b5608           MOV DX,word ptr [BP + 0x8]
1018:522e  058200           ADD AX,0x82
1018:5231  52               PUSH DX
1018:5232  50               PUSH AX
1018:5233  9a58af1010       CALLF 0x1010:af58
1018:5238  8946fc           MOV word ptr [BP + -0x4],AX
1018:523b  8956fe           MOV word ptr [BP + -0x2],DX
1018:523e  8e4608           MOV ES,word ptr [BP + 0x8]
1018:5241  662683bcaa0000   CMP dword ptr ES:[SI + 0xaa],0x0
1018:5248  742a             JZ 0x1018:5274
1018:524a  662683bcae0000   CMP dword ptr ES:[SI + 0xae],0x0
1018:5251  7421             JZ 0x1018:5274
1018:5253  6626ffb4ae00     PUSH dword ptr ES:[SI + 0xae]
1018:5259  6a01             PUSH 0x1
1018:525b  52               PUSH DX
1018:525c  ff76fc           PUSH word ptr [BP + -0x4]
1018:525f  6626ffb4aa00     PUSH dword ptr ES:[SI + 0xaa]
1018:5265  9ac6aa1010       CALLF 0x1010:aac6
1018:526a  8946f0           MOV word ptr [BP + -0x10],AX
LAB_1018_526d:
1018:526d  8e4608           MOV ES,word ptr [BP + 0x8]
1018:5270  e92efe           JMP 0x1018:50a1
LAB_1018_5274:
1018:5274  c746f00000       MOV word ptr [BP + -0x10],0x0
1018:5279  ebf2             JMP 0x1018:526d
LAB_1018_527c:
1018:527c  8bc6             MOV AX,SI
1018:527e  8b5608           MOV DX,word ptr [BP + 0x8]
1018:5281  058200           ADD AX,0x82
1018:5284  52               PUSH DX
1018:5285  50               PUSH AX
1018:5286  9a58af1010       CALLF 0x1010:af58
1018:528b  8946fc           MOV word ptr [BP + -0x4],AX
1018:528e  8956fe           MOV word ptr [BP + -0x2],DX
1018:5291  8e4608           MOV ES,word ptr [BP + 0x8]
1018:5294  662683bca20000   CMP dword ptr ES:[SI + 0xa2],0x0
1018:529b  7425             JZ 0x1018:52c2
1018:529d  662683bca60000   CMP dword ptr ES:[SI + 0xa6],0x0
1018:52a4  741c             JZ 0x1018:52c2
1018:52a6  6626ffb4a600     PUSH dword ptr ES:[SI + 0xa6]
1018:52ac  6a01             PUSH 0x1
1018:52ae  52               PUSH DX
1018:52af  ff76fc           PUSH word ptr [BP + -0x4]
1018:52b2  6626ffb4a200     PUSH dword ptr ES:[SI + 0xa2]
1018:52b8  9ac6aa1010       CALLF 0x1010:aac6
1018:52bd  8bf8             MOV DI,AX
1018:52bf  eb03             JMP 0x1018:52c4
LAB_1018_52c2:
1018:52c2  33ff             XOR DI,DI
LAB_1018_52c4:
1018:52c4  897ef0           MOV word ptr [BP + -0x10],DI
1018:52c7  0bff             OR DI,DI
1018:52c9  7405             JZ 0x1018:52d0
1018:52cb  c746f80100       MOV word ptr [BP + -0x8],0x1
LAB_1018_52d0:
1018:52d0  8e4608           MOV ES,word ptr [BP + 0x8]
1018:52d3  2683bc8e0000     CMP word ptr ES:[SI + 0x8e],0x0
1018:52d9  7427             JZ 0x1018:5302
1018:52db  8d848200         LEA AX,[SI + 0x82]
1018:52df  06               PUSH ES
1018:52e0  50               PUSH AX
1018:52e1  8d4424           LEA AX,[SI + 0x24]
1018:52e4  06               PUSH ES
1018:52e5  50               PUSH AX
1018:52e6  26ffb48e00       PUSH word ptr ES:[SI + 0x8e]
1018:52eb  06               PUSH ES
1018:52ec  56               PUSH SI
1018:52ed  9ac0491810       CALLF 0x1018:49c0
1018:52f2  8e4608           MOV ES,word ptr [BP + 0x8]
1018:52f5  2689848e00       MOV word ptr ES:[SI + 0x8e],AX
1018:52fa  668b460e         MOV EAX,dword ptr [BP + 0xe]
1018:52fe  66a3a425         MOV [0x25a4],EAX
LAB_1018_5302:
1018:5302  c706340a0100     MOV word ptr [0xa34],0x1
1018:5308  e962ff           JMP 0x1018:526d
LAB_1018_530c:
1018:530c  2c17             SUB AL,0x17
1018:530e  0f84cc02         JZ 0x1018:55de
1018:5312  2c08             SUB AL,0x8
1018:5314  0f840203         JZ 0x1018:561a
1018:5318  2c03             SUB AL,0x3
1018:531a  0f845e03         JZ 0x1018:567c
1018:531e  e97dfe           JMP 0x1018:519e
LAB_1018_5322:
1018:5322  3d8500           CMP AX,0x85
1018:5325  0f84fb04         JZ 0x1018:5824
1018:5329  7f1f             JG 0x1018:534a
1018:532b  2d4000           SUB AX,0x40
1018:532e  0f842e04         JZ 0x1018:5760
1018:5332  2d0500           SUB AX,0x5
1018:5335  0f84f703         JZ 0x1018:5730
1018:5339  2d0800           SUB AX,0x8
1018:533c  0f84b204         JZ 0x1018:57f2
1018:5340  2d3300           SUB AX,0x33
1018:5343  0f843b05         JZ 0x1018:5882
1018:5347  e954fe           JMP 0x1018:519e
LAB_1018_534a:
1018:534a  2d8d00           SUB AX,0x8d
1018:534d  0f840305         JZ 0x1018:5854
1018:5351  2d0300           SUB AX,0x3
1018:5354  0f842a05         JZ 0x1018:5882
1018:5358  2d0500           SUB AX,0x5
1018:535b  0f84c504         JZ 0x1018:5824
1018:535f  2d0800           SUB AX,0x8
1018:5362  0f84ee04         JZ 0x1018:5854
1018:5366  e935fe           JMP 0x1018:519e
LAB_1018_536a:
1018:536a  0bff             OR DI,DI
1018:536c  0f841a05         JZ 0x1018:588a
1018:5370  8bc7             MOV AX,DI
1018:5372  2410             AND AL,0x10
1018:5374  7418             JZ 0x1018:538e
1018:5376  f7c70200         TEST DI,0x2
1018:537a  7512             JNZ 0x1018:538e
1018:537c  681810           PUSH 0x1018
1018:537f  685a7f           PUSH 0x7f5a
LAB_1018_5382:
1018:5382  66ff76c2         PUSH dword ptr [BP + -0x3e]
1018:5386  9a94b21010       CALLF 0x1010:b294
1018:538b  e93701           JMP 0x1018:54c5
LAB_1018_538e:
1018:538e  8bc7             MOV AX,DI
1018:5390  250400           AND AX,0x4
1018:5393  8946bc           MOV word ptr [BP + -0x44],AX
1018:5396  0bc0             OR AX,AX
1018:5398  7414             JZ 0x1018:53ae
1018:539a  f7c70800         TEST DI,0x8
1018:539e  740e             JZ 0x1018:53ae
1018:53a0  f7c70100         TEST DI,0x1
1018:53a4  7508             JNZ 0x1018:53ae
1018:53a6  681810           PUSH 0x1018
1018:53a9  68687f           PUSH 0x7f68
1018:53ac  ebd4             JMP 0x1018:5382
LAB_1018_53ae:
1018:53ae  0bc0             OR AX,AX
1018:53b0  740e             JZ 0x1018:53c0
1018:53b2  f7c70100         TEST DI,0x1
1018:53b6  7508             JNZ 0x1018:53c0
1018:53b8  681810           PUSH 0x1018
1018:53bb  68787f           PUSH 0x7f78
1018:53be  ebc2             JMP 0x1018:5382
LAB_1018_53c0:
1018:53c0  680810           PUSH 0x1008
1018:53c3  68c8c6           PUSH -0x3938
1018:53c6  66ff76c2         PUSH dword ptr [BP + -0x3e]
1018:53ca  9a94b21010       CALLF 0x1010:b294
1018:53cf  837ebc00         CMP word ptr [BP + -0x44],0x0
1018:53d3  740f             JZ 0x1018:53e4
1018:53d5  681810           PUSH 0x1018
1018:53d8  68707b           PUSH 0x7b70
1018:53db  66ff76c2         PUSH dword ptr [BP + -0x3e]
1018:53df  9a92b41010       CALLF 0x1010:b492
LAB_1018_53e4:
1018:53e4  f7c70800         TEST DI,0x8
1018:53e8  740f             JZ 0x1018:53f9
1018:53ea  681810           PUSH 0x1018
1018:53ed  688e7b           PUSH 0x7b8e
1018:53f0  66ff76c2         PUSH dword ptr [BP + -0x3e]
1018:53f4  9a92b41010       CALLF 0x1010:b492
LAB_1018_53f9:
1018:53f9  f7c70100         TEST DI,0x1
1018:53fd  7436             JZ 0x1018:5435
1018:53ff  66ff76be         PUSH dword ptr [BP + -0x42]
1018:5403  66ff76c2         PUSH dword ptr [BP + -0x3e]
1018:5407  9a92b41010       CALLF 0x1010:b492
1018:540c  66ff76c6         PUSH dword ptr [BP + -0x3a]
1018:5410  9a82d81010       CALLF 0x1010:d882
1018:5415  0bc0             OR AX,AX
1018:5417  741c             JZ 0x1018:5435
1018:5419  681810           PUSH 0x1018
1018:541c  68987f           PUSH 0x7f98
1018:541f  66ff76c2         PUSH dword ptr [BP + -0x3e]
1018:5423  9a92b41010       CALLF 0x1010:b492
1018:5428  66ff76be         PUSH dword ptr [BP + -0x42]
1018:542c  66ff76c2         PUSH dword ptr [BP + -0x3e]
1018:5430  9a92b41010       CALLF 0x1010:b492
LAB_1018_5435:
1018:5435  8bc7             MOV AX,DI
1018:5437  2410             AND AL,0x10
1018:5439  740f             JZ 0x1018:544a
1018:543b  681810           PUSH 0x1018
1018:543e  689c7b           PUSH 0x7b9c
1018:5441  66ff76c2         PUSH dword ptr [BP + -0x3e]
1018:5445  9a92b41010       CALLF 0x1010:b492
LAB_1018_544a:
1018:544a  f7c72000         TEST DI,0x20
1018:544e  740f             JZ 0x1018:545f
1018:5450  681810           PUSH 0x1018
1018:5453  68a27b           PUSH 0x7ba2
1018:5456  66ff76c2         PUSH dword ptr [BP + -0x3e]
1018:545a  9a92b41010       CALLF 0x1010:b492
LAB_1018_545f:
1018:545f  f7c74000         TEST DI,0x40
1018:5463  740f             JZ 0x1018:5474
1018:5465  681810           PUSH 0x1018
1018:5468  68aa7b           PUSH 0x7baa
1018:546b  66ff76c2         PUSH dword ptr [BP + -0x3e]
1018:546f  9a92b41010       CALLF 0x1010:b492
LAB_1018_5474:
1018:5474  f7c70200         TEST DI,0x2
1018:5478  7427             JZ 0x1018:54a1
1018:547a  8b46f2           MOV AX,word ptr [BP + -0xe]
1018:547d  c1e002           SHL AX,0x2
1018:5480  8e4608           MOV ES,word ptr [BP + 0x8]
1018:5483  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:5488  03d8             ADD BX,AX
1018:548a  26c41f           LES BX,ES:[BX]
1018:548d  6626ff37         PUSH dword ptr ES:[BX]
1018:5491  9a58af1010       CALLF 0x1010:af58
1018:5496  52               PUSH DX
1018:5497  50               PUSH AX
1018:5498  66ff76c2         PUSH dword ptr [BP + -0x3e]
1018:549c  9a92b41010       CALLF 0x1010:b492
LAB_1018_54a1:
1018:54a1  f7c78000         TEST DI,0x80
1018:54a5  740f             JZ 0x1018:54b6
1018:54a7  681810           PUSH 0x1018
1018:54aa  68e27b           PUSH 0x7be2
1018:54ad  66ff76c2         PUSH dword ptr [BP + -0x3e]
1018:54b1  9a92b41010       CALLF 0x1010:b492
LAB_1018_54b6:
1018:54b6  681810           PUSH 0x1018
1018:54b9  68a07f           PUSH 0x7fa0
1018:54bc  66ff76c2         PUSH dword ptr [BP + -0x3e]
1018:54c0  9a92b41010       CALLF 0x1010:b492
LAB_1018_54c5:
1018:54c5  681810           PUSH 0x1018
1018:54c8  68a47f           PUSH 0x7fa4
1018:54cb  66ff76c2         PUSH dword ptr [BP + -0x3e]
1018:54cf  9a92b41010       CALLF 0x1010:b492
1018:54d4  6a0a             PUSH 0xa
1018:54d6  8d46d2           LEA AX,[BP + -0x2e]
1018:54d9  16               PUSH SS
1018:54da  50               PUSH AX
1018:54db  ff76fa           PUSH word ptr [BP + -0x6]
1018:54de  9af07f0010       CALLF 0x1000:7ff0
1018:54e3  83c408           ADD SP,0x8
1018:54e6  8d46d2           LEA AX,[BP + -0x2e]
1018:54e9  16               PUSH SS
1018:54ea  50               PUSH AX
1018:54eb  66ff76c2         PUSH dword ptr [BP + -0x3e]
1018:54ef  9a92b41010       CALLF 0x1010:b492
1018:54f4  681810           PUSH 0x1018
1018:54f7  68b27f           PUSH 0x7fb2
1018:54fa  66ff76c2         PUSH dword ptr [BP + -0x3e]
1018:54fe  9a92b41010       CALLF 0x1010:b492
1018:5503  8bc6             MOV AX,SI
1018:5505  8b5608           MOV DX,word ptr [BP + 0x8]
1018:5508  051800           ADD AX,0x18
1018:550b  52               PUSH DX
1018:550c  50               PUSH AX
1018:550d  66ff76c2         PUSH dword ptr [BP + -0x3e]
1018:5511  9a98b31010       CALLF 0x1010:b398
1018:5516  681810           PUSH 0x1018
1018:5519  68bc7f           PUSH 0x7fbc
1018:551c  66ff76c2         PUSH dword ptr [BP + -0x3e]
1018:5520  9a92b41010       CALLF 0x1010:b492
1018:5525  66ff76c2         PUSH dword ptr [BP + -0x3e]
1018:5529  9a58af1010       CALLF 0x1010:af58
1018:552e  8946fc           MOV word ptr [BP + -0x4],AX
1018:5531  8956fe           MOV word ptr [BP + -0x2],DX
1018:5534  8e4608           MOV ES,word ptr [BP + 0x8]
1018:5537  662683bcb20000   CMP dword ptr ES:[SI + 0xb2],0x0
1018:553e  0f844803         JZ 0x1018:588a
1018:5542  662683bcb60000   CMP dword ptr ES:[SI + 0xb6],0x0
1018:5549  0f843d03         JZ 0x1018:588a
1018:554d  6626ffb4b600     PUSH dword ptr ES:[SI + 0xb6]
1018:5553  6a02             PUSH 0x2
1018:5555  52               PUSH DX
1018:5556  ff76fc           PUSH word ptr [BP + -0x4]
LAB_1018_5559:
1018:5559  6626ffb4b200     PUSH dword ptr ES:[SI + 0xb2]
1018:555f  9ac6aa1010       CALLF 0x1010:aac6
1018:5564  e92303           JMP 0x1018:588a
LAB_1018_5568:
1018:5568  66ff76ca         PUSH dword ptr [BP + -0x36]
1018:556c  66ff76ca         PUSH dword ptr [BP + -0x36]
1018:5570  9a74d81010       CALLF 0x1010:d874
1018:5575  50               PUSH AX
1018:5576  66ff76ca         PUSH dword ptr [BP + -0x36]
1018:557a  9a82d81010       CALLF 0x1010:d882
1018:557f  50               PUSH AX
1018:5580  6a00             PUSH 0x0
1018:5582  8d46fe           LEA AX,[BP + -0x2]
1018:5585  16               PUSH SS
1018:5586  50               PUSH AX
1018:5587  ff7608           PUSH word ptr [BP + 0x8]
1018:558a  56               PUSH SI
1018:558b  9a623e1810       CALLF 0x1018:3e62
1018:5590  837efe64         CMP word ptr [BP + -0x2],0x64
1018:5594  0f8cf202         JL 0x1018:588a
LAB_1018_5598:
1018:5598  66ff76c6         PUSH dword ptr [BP + -0x3a]
1018:559c  ff7608           PUSH word ptr [BP + 0x8]
1018:559f  56               PUSH SI
1018:55a0  9aec401810       CALLF 0x1018:40ec
1018:55a5  8946f0           MOV word ptr [BP + -0x10],AX
1018:55a8  e9df02           JMP 0x1018:588a
LAB_1018_55ac:
1018:55ac  66ff76ca         PUSH dword ptr [BP + -0x36]
1018:55b0  66ff76ca         PUSH dword ptr [BP + -0x36]
1018:55b4  9a74d81010       CALLF 0x1010:d874
1018:55b9  50               PUSH AX
1018:55ba  66ff76ca         PUSH dword ptr [BP + -0x36]
1018:55be  9a82d81010       CALLF 0x1010:d882
1018:55c3  50               PUSH AX
1018:55c4  6a00             PUSH 0x0
1018:55c6  8d46fe           LEA AX,[BP + -0x2]
1018:55c9  16               PUSH SS
1018:55ca  50               PUSH AX
1018:55cb  ff7608           PUSH word ptr [BP + 0x8]
1018:55ce  56               PUSH SI
1018:55cf  9a623e1810       CALLF 0x1018:3e62
1018:55d4  837efe64         CMP word ptr [BP + -0x2],0x64
1018:55d8  0f8dae02         JGE 0x1018:588a
1018:55dc  ebba             JMP 0x1018:5598
LAB_1018_55de:
1018:55de  66ff76ca         PUSH dword ptr [BP + -0x36]
1018:55e2  66ff76ca         PUSH dword ptr [BP + -0x36]
1018:55e6  9a74d81010       CALLF 0x1010:d874
1018:55eb  50               PUSH AX
1018:55ec  66ff76ca         PUSH dword ptr [BP + -0x36]
1018:55f0  9a82d81010       CALLF 0x1010:d882
1018:55f5  50               PUSH AX
1018:55f6  6a00             PUSH 0x0
1018:55f8  8d46fe           LEA AX,[BP + -0x2]
1018:55fb  16               PUSH SS
1018:55fc  50               PUSH AX
1018:55fd  ff7608           PUSH word ptr [BP + 0x8]
1018:5600  56               PUSH SI
1018:5601  9a623e1810       CALLF 0x1018:3e62
1018:5606  837efe64         CMP word ptr [BP + -0x2],0x64
1018:560a  0f8c7c02         JL 0x1018:588a
LAB_1018_560e:
1018:560e  b80100           MOV AX,0x1
1018:5611  8946f8           MOV word ptr [BP + -0x8],AX
1018:5614  8946f4           MOV word ptr [BP + -0xc],AX
1018:5617  e97002           JMP 0x1018:588a
LAB_1018_561a:
1018:561a  66ff76ca         PUSH dword ptr [BP + -0x36]
1018:561e  66ff76ca         PUSH dword ptr [BP + -0x36]
1018:5622  9a74d81010       CALLF 0x1010:d874
1018:5627  50               PUSH AX
1018:5628  66ff76ca         PUSH dword ptr [BP + -0x36]
1018:562c  9a82d81010       CALLF 0x1010:d882
1018:5631  50               PUSH AX
1018:5632  6a00             PUSH 0x0
1018:5634  8d46fe           LEA AX,[BP + -0x2]
1018:5637  16               PUSH SS
1018:5638  50               PUSH AX
1018:5639  ff7608           PUSH word ptr [BP + 0x8]
1018:563c  56               PUSH SI
1018:563d  9a623e1810       CALLF 0x1018:3e62
1018:5642  837efe64         CMP word ptr [BP + -0x2],0x64
1018:5646  0f8d4002         JGE 0x1018:588a
1018:564a  ebc2             JMP 0x1018:560e
LAB_1018_564c:
1018:564c  66ff76ca         PUSH dword ptr [BP + -0x36]
1018:5650  66ff76ca         PUSH dword ptr [BP + -0x36]
1018:5654  9a74d81010       CALLF 0x1010:d874
1018:5659  50               PUSH AX
1018:565a  66ff76ca         PUSH dword ptr [BP + -0x36]
1018:565e  9a82d81010       CALLF 0x1010:d882
1018:5663  50               PUSH AX
1018:5664  6a00             PUSH 0x0
1018:5666  8d46fe           LEA AX,[BP + -0x2]
1018:5669  16               PUSH SS
1018:566a  50               PUSH AX
1018:566b  ff7608           PUSH word ptr [BP + 0x8]
1018:566e  56               PUSH SI
1018:566f  9a623e1810       CALLF 0x1018:3e62
1018:5674  837efe64         CMP word ptr [BP + -0x2],0x64
1018:5678  0f8c0e02         JL 0x1018:588a
LAB_1018_567c:
1018:567c  8e4608           MOV ES,word ptr [BP + 0x8]
1018:567f  268b84e602       MOV AX,word ptr ES:[SI + 0x2e6]
1018:5684  8946fe           MOV word ptr [BP + -0x2],AX
1018:5687  8d841603         LEA AX,[SI + 0x316]
1018:568b  06               PUSH ES
1018:568c  50               PUSH AX
1018:568d  9a74d81010       CALLF 0x1010:d874
1018:5692  8946fc           MOV word ptr [BP + -0x4],AX
1018:5695  8e4608           MOV ES,word ptr [BP + 0x8]
1018:5698  2683bcee0110     CMP word ptr ES:[SI + 0x1ee],0x10
1018:569e  7c35             JL 0x1018:56d5
1018:56a0  662683bcb20000   CMP dword ptr ES:[SI + 0xb2],0x0
1018:56a7  7425             JZ 0x1018:56ce
1018:56a9  662683bcb60000   CMP dword ptr ES:[SI + 0xb6],0x0
1018:56b0  741c             JZ 0x1018:56ce
1018:56b2  6626ffb4b600     PUSH dword ptr ES:[SI + 0xb6]
1018:56b8  6a03             PUSH 0x3
1018:56ba  681810           PUSH 0x1018
1018:56bd  68ce7f           PUSH 0x7fce
1018:56c0  6626ffb4b200     PUSH dword ptr ES:[SI + 0xb2]
1018:56c6  9ac6aa1010       CALLF 0x1010:aac6
1018:56cb  8e4608           MOV ES,word ptr [BP + 0x8]
LAB_1018_56ce:
1018:56ce  26c784ee010000   MOV word ptr ES:[SI + 0x1ee],0x0
LAB_1018_56d5:
1018:56d5  8b46fc           MOV AX,word ptr [BP + -0x4]
1018:56d8  268b9cee01       MOV BX,word ptr ES:[SI + 0x1ee]
1018:56dd  03db             ADD BX,BX
1018:56df  268980b002       MOV word ptr ES:[BX + SI + 0x2b0],AX
1018:56e4  268b9cee01       MOV BX,word ptr ES:[SI + 0x1ee]
1018:56e9  03db             ADD BX,BX
1018:56eb  8b46fe           MOV AX,word ptr [BP + -0x2]
1018:56ee  268980e802       MOV word ptr ES:[BX + SI + 0x2e8],AX
1018:56f3  26ff84ee01       INC word ptr ES:[SI + 0x1ee]
1018:56f8  e913ff           JMP 0x1018:560e
LAB_1018_56fc:
1018:56fc  66ff76ca         PUSH dword ptr [BP + -0x36]
1018:5700  66ff76ca         PUSH dword ptr [BP + -0x36]
1018:5704  9a74d81010       CALLF 0x1010:d874
1018:5709  50               PUSH AX
1018:570a  66ff76ca         PUSH dword ptr [BP + -0x36]
1018:570e  9a82d81010       CALLF 0x1010:d882
1018:5713  50               PUSH AX
1018:5714  6a00             PUSH 0x0
1018:5716  8d46fe           LEA AX,[BP + -0x2]
1018:5719  16               PUSH SS
1018:571a  50               PUSH AX
1018:571b  ff7608           PUSH word ptr [BP + 0x8]
1018:571e  56               PUSH SI
1018:571f  9a623e1810       CALLF 0x1018:3e62
1018:5724  837efe64         CMP word ptr [BP + -0x2],0x64
1018:5728  0f8d5e01         JGE 0x1018:588a
1018:572c  e94dff           JMP 0x1018:567c
LAB_1018_5730:
1018:5730  66ff76ca         PUSH dword ptr [BP + -0x36]
1018:5734  66ff76ca         PUSH dword ptr [BP + -0x36]
1018:5738  9a74d81010       CALLF 0x1010:d874
1018:573d  50               PUSH AX
1018:573e  66ff76ca         PUSH dword ptr [BP + -0x36]
1018:5742  9a82d81010       CALLF 0x1010:d882
1018:5747  50               PUSH AX
1018:5748  6a00             PUSH 0x0
1018:574a  8d46fe           LEA AX,[BP + -0x2]
1018:574d  16               PUSH SS
1018:574e  50               PUSH AX
1018:574f  ff7608           PUSH word ptr [BP + 0x8]
1018:5752  56               PUSH SI
1018:5753  9a623e1810       CALLF 0x1018:3e62
1018:5758  837efe64         CMP word ptr [BP + -0x2],0x64
1018:575c  0f8c2a01         JL 0x1018:588a
LAB_1018_5760:
1018:5760  8e4608           MOV ES,word ptr [BP + 0x8]
1018:5763  2683bcee0100     CMP word ptr ES:[SI + 0x1ee],0x0
1018:5769  7f35             JG 0x1018:57a0
1018:576b  662683bcb20000   CMP dword ptr ES:[SI + 0xb2],0x0
1018:5772  7425             JZ 0x1018:5799
1018:5774  662683bcb60000   CMP dword ptr ES:[SI + 0xb6],0x0
1018:577b  741c             JZ 0x1018:5799
1018:577d  6626ffb4b600     PUSH dword ptr ES:[SI + 0xb6]
1018:5783  6a03             PUSH 0x3
1018:5785  681810           PUSH 0x1018
1018:5788  680080           PUSH -0x8000
1018:578b  6626ffb4b200     PUSH dword ptr ES:[SI + 0xb2]
1018:5791  9ac6aa1010       CALLF 0x1010:aac6
1018:5796  8e4608           MOV ES,word ptr [BP + 0x8]
LAB_1018_5799:
1018:5799  26c784ee011000   MOV word ptr ES:[SI + 0x1ee],0x10
LAB_1018_57a0:
1018:57a0  26ff8cee01       DEC word ptr ES:[SI + 0x1ee]
1018:57a5  268b9cee01       MOV BX,word ptr ES:[SI + 0x1ee]
1018:57aa  03db             ADD BX,BX
1018:57ac  268b80e802       MOV AX,word ptr ES:[BX + SI + 0x2e8]
1018:57b1  8946f2           MOV word ptr [BP + -0xe],AX
1018:57b4  268b9cee01       MOV BX,word ptr ES:[SI + 0x1ee]
1018:57b9  03db             ADD BX,BX
1018:57bb  268b80b002       MOV AX,word ptr ES:[BX + SI + 0x2b0]
1018:57c0  268984dc01       MOV word ptr ES:[SI + 0x1dc],AX
1018:57c5  268b9cee01       MOV BX,word ptr ES:[SI + 0x1ee]
1018:57ca  03db             ADD BX,BX
1018:57cc  26c780b0020000   MOV word ptr ES:[BX + SI + 0x2b0],0x0
1018:57d3  268b9cee01       MOV BX,word ptr ES:[SI + 0x1ee]
1018:57d8  03db             ADD BX,BX
1018:57da  b80100           MOV AX,0x1
1018:57dd  26c780e8020000   MOV word ptr ES:[BX + SI + 0x2e8],0x0
1018:57e4  8946f8           MOV word ptr [BP + -0x8],AX
1018:57e7  8946f4           MOV word ptr [BP + -0xc],AX
1018:57ea  268984dc02       MOV word ptr ES:[SI + 0x2dc],AX
1018:57ef  e99800           JMP 0x1018:588a
LAB_1018_57f2:
1018:57f2  66ff76ca         PUSH dword ptr [BP + -0x36]
1018:57f6  66ff76ca         PUSH dword ptr [BP + -0x36]
1018:57fa  9a74d81010       CALLF 0x1010:d874
1018:57ff  50               PUSH AX
1018:5800  66ff76ca         PUSH dword ptr [BP + -0x36]
1018:5804  9a82d81010       CALLF 0x1010:d882
1018:5809  50               PUSH AX
1018:580a  6a00             PUSH 0x0
1018:580c  8d46fe           LEA AX,[BP + -0x2]
1018:580f  16               PUSH SS
1018:5810  50               PUSH AX
1018:5811  ff7608           PUSH word ptr [BP + 0x8]
1018:5814  56               PUSH SI
1018:5815  9a623e1810       CALLF 0x1018:3e62
1018:581a  837efe64         CMP word ptr [BP + -0x2],0x64
1018:581e  7d6a             JGE 0x1018:588a
1018:5820  e93dff           JMP 0x1018:5760
LAB_1018_5824:
1018:5824  66ff76ca         PUSH dword ptr [BP + -0x36]
1018:5828  66ff76ca         PUSH dword ptr [BP + -0x36]
1018:582c  9a74d81010       CALLF 0x1010:d874
1018:5831  50               PUSH AX
1018:5832  66ff76ca         PUSH dword ptr [BP + -0x36]
1018:5836  9a82d81010       CALLF 0x1010:d882
1018:583b  50               PUSH AX
1018:583c  6a00             PUSH 0x0
1018:583e  8d46fe           LEA AX,[BP + -0x2]
1018:5841  16               PUSH SS
1018:5842  50               PUSH AX
1018:5843  ff7608           PUSH word ptr [BP + 0x8]
1018:5846  56               PUSH SI
1018:5847  9a623e1810       CALLF 0x1018:3e62
1018:584c  837efe64         CMP word ptr [BP + -0x2],0x64
1018:5850  7c38             JL 0x1018:588a
1018:5852  eb2e             JMP 0x1018:5882
LAB_1018_5854:
1018:5854  66ff76ca         PUSH dword ptr [BP + -0x36]
1018:5858  66ff76ca         PUSH dword ptr [BP + -0x36]
1018:585c  9a74d81010       CALLF 0x1010:d874
1018:5861  50               PUSH AX
1018:5862  66ff76ca         PUSH dword ptr [BP + -0x36]
1018:5866  9a82d81010       CALLF 0x1010:d882
1018:586b  50               PUSH AX
1018:586c  6a00             PUSH 0x0
1018:586e  8d46fe           LEA AX,[BP + -0x2]
1018:5871  16               PUSH SS
1018:5872  50               PUSH AX
1018:5873  ff7608           PUSH word ptr [BP + 0x8]
1018:5876  56               PUSH SI
1018:5877  9a623e1810       CALLF 0x1018:3e62
1018:587c  837efe64         CMP word ptr [BP + -0x2],0x64
1018:5880  7d08             JGE 0x1018:588a
LAB_1018_5882:
1018:5882  66c746f601000100 MOV dword ptr [BP + -0xa],0x10001
LAB_1018_588a:
1018:588a  0bff             OR DI,DI
1018:588c  7408             JZ 0x1018:5896
1018:588e  837ef800         CMP word ptr [BP + -0x8],0x0
1018:5892  0f84b5f8         JZ 0x1018:514b
LAB_1018_5896:
1018:5896  837ef400         CMP word ptr [BP + -0xc],0x0
1018:589a  743c             JZ 0x1018:58d8
1018:589c  8e4608           MOV ES,word ptr [BP + 0x8]
1018:589f  26c784d0020000   MOV word ptr ES:[SI + 0x2d0],0x0
1018:58a6  ff76f2           PUSH word ptr [BP + -0xe]
1018:58a9  06               PUSH ES
1018:58aa  56               PUSH SI
1018:58ab  9a44461810       CALLF 0x1018:4644
1018:58b0  8e4608           MOV ES,word ptr [BP + 0x8]
1018:58b3  2683bcdc0200     CMP word ptr ES:[SI + 0x2dc],0x0
1018:58b9  7509             JNZ 0x1018:58c4
1018:58bb  26c784ec010000   MOV word ptr ES:[SI + 0x1ec],0x0
1018:58c2  eb07             JMP 0x1018:58cb
LAB_1018_58c4:
1018:58c4  26c784d8020000   MOV word ptr ES:[SI + 0x2d8],0x0
LAB_1018_58cb:
1018:58cb  26c784d6020100   MOV word ptr ES:[SI + 0x2d6],0x1
1018:58d2  8b7ef0           MOV DI,word ptr [BP + -0x10]
1018:58d5  eb5c             JMP 0x1018:5933
LAB_1018_58d8:
1018:58d8  8e4608           MOV ES,word ptr [BP + 0x8]
1018:58db  837ef600         CMP word ptr [BP + -0xa],0x0
1018:58df  7411             JZ 0x1018:58f2
1018:58e1  bf0100           MOV DI,0x1
1018:58e4  2689bcd002       MOV word ptr ES:[SI + 0x2d0],DI
1018:58e9  26c784d6020000   MOV word ptr ES:[SI + 0x2d6],0x0
1018:58f0  eb41             JMP 0x1018:5933
LAB_1018_58f2:
1018:58f2  26c784d0020000   MOV word ptr ES:[SI + 0x2d0],0x0
1018:58f9  26c4bcde02       LES DI,ES:[SI + 0x2de]
1018:58fe  8cc0             MOV AX,ES
1018:5900  8e4608           MOV ES,word ptr [BP + 0x8]
1018:5903  268b9ce602       MOV BX,word ptr ES:[SI + 0x2e6]
1018:5908  c1e302           SHL BX,0x2
1018:590b  8cc1             MOV CX,ES
1018:590d  8ec0             MOV ES,AX
1018:590f  26c419           LES BX,ES:[BX + DI]
1018:5912  26c45f0c         LES BX,ES:[BX + 0xc]
1018:5916  26ff7718         PUSH word ptr ES:[BX + 0x18]
1018:591a  51               PUSH CX
1018:591b  56               PUSH SI
1018:591c  9a44461810       CALLF 0x1018:4644
1018:5921  8e4608           MOV ES,word ptr [BP + 0x8]
1018:5924  26c784ec010000   MOV word ptr ES:[SI + 0x1ec],0x0
1018:592b  bf0100           MOV DI,0x1
1018:592e  2689bcd602       MOV word ptr ES:[SI + 0x2d6],DI
LAB_1018_5933:
1018:5933  8bc7             MOV AX,DI
1018:5935  5e               POP SI
1018:5936  5f               POP DI
1018:5937  c9               LEAVE
1018:5938  ca0c00           RETF 0xc

; ==== vet_InitGlobals ====
1018:593c  c8100000         ENTER 0x10,0x0
1018:5940  57               PUSH DI
1018:5941  56               PUSH SI
1018:5942  8b7606           MOV SI,word ptr [BP + 0x6]
1018:5945  8bc6             MOV AX,SI
1018:5947  8b5608           MOV DX,word ptr [BP + 0x8]
1018:594a  051000           ADD AX,0x10
1018:594d  52               PUSH DX
1018:594e  50               PUSH AX
1018:594f  9a1c731010       CALLF 0x1010:731c
1018:5954  8bf8             MOV DI,AX
1018:5956  8956fe           MOV word ptr [BP + -0x2],DX
1018:5959  0bd0             OR DX,AX
1018:595b  7454             JZ 0x1018:59b1
LAB_1018_595d:
1018:595d  8b46fe           MOV AX,word ptr [BP + -0x2]
1018:5960  897ef8           MOV word ptr [BP + -0x8],DI
1018:5963  8946fa           MOV word ptr [BP + -0x6],AX
1018:5966  8d4ef8           LEA CX,[BP + -0x8]
1018:5969  16               PUSH SS
1018:596a  51               PUSH CX
1018:596b  8bd6             MOV DX,SI
1018:596d  8b5e08           MOV BX,word ptr [BP + 0x8]
1018:5970  83c210           ADD DX,0x10
1018:5973  53               PUSH BX
1018:5974  52               PUSH DX
1018:5975  8956f4           MOV word ptr [BP + -0xc],DX
1018:5978  895ef6           MOV word ptr [BP + -0xa],BX
1018:597b  9a7a731010       CALLF 0x1010:737a
1018:5980  ff76fe           PUSH word ptr [BP + -0x2]
1018:5983  57               PUSH DI
1018:5984  66ff76f4         PUSH dword ptr [BP + -0xc]
1018:5988  9a58771010       CALLF 0x1010:7758
1018:598d  ff76fe           PUSH word ptr [BP + -0x2]
1018:5990  57               PUSH DI
1018:5991  66ff76f4         PUSH dword ptr [BP + -0xc]
1018:5995  9a92771010       CALLF 0x1010:7792
1018:599a  8e4608           MOV ES,word ptr [BP + 0x8]
1018:599d  26ff8cd201       DEC word ptr ES:[SI + 0x1d2]
1018:59a2  8b46f8           MOV AX,word ptr [BP + -0x8]
1018:59a5  8b56fa           MOV DX,word ptr [BP + -0x6]
1018:59a8  8bf8             MOV DI,AX
1018:59aa  8956fe           MOV word ptr [BP + -0x2],DX
1018:59ad  0bd0             OR DX,AX
1018:59af  75ac             JNZ 0x1018:595d
LAB_1018_59b1:
1018:59b1  33c9             XOR CX,CX
1018:59b3  8e4608           MOV ES,word ptr [BP + 0x8]
1018:59b6  26398ce202       CMP word ptr ES:[SI + 0x2e2],CX
1018:59bb  7e2b             JLE 0x1018:59e8
1018:59bd  33db             XOR BX,BX
1018:59bf  8e5e08           MOV DS,word ptr [BP + 0x8]
LAB_1018_59c2:
1018:59c2  c4bcde02         LES DI,[SI + 0x2de]
1018:59c6  26c439           LES DI,ES:[BX + DI]
1018:59c9  26c745060000     MOV word ptr ES:[DI + 0x6],0x0
1018:59cf  c4bcde02         LES DI,[SI + 0x2de]
1018:59d3  26c439           LES DI,ES:[BX + DI]
1018:59d6  83c304           ADD BX,0x4
1018:59d9  26c745080000     MOV word ptr ES:[DI + 0x8],0x0
1018:59df  41               INC CX
1018:59e0  398ce202         CMP word ptr [SI + 0x2e2],CX
1018:59e4  7fdc             JG 0x1018:59c2
1018:59e6  16               PUSH SS
1018:59e7  1f               POP DS
LAB_1018_59e8:
1018:59e8  8e4608           MOV ES,word ptr [BP + 0x8]
1018:59eb  26c784ee010000   MOV word ptr ES:[SI + 0x1ee],0x0
1018:59f2  f606a92501       TEST byte ptr [0x25a9],0x1
1018:59f7  751e             JNZ 0x1018:5a17
1018:59f9  800ea92501       OR byte ptr [0x25a9],0x1
1018:59fe  682810           PUSH 0x1028
1018:5a01  68f400           PUSH 0xf4
1018:5a04  9aeeaa1010       CALLF 0x1010:aaee
1018:5a09  681810           PUSH 0x1018
1018:5a0c  681079           PUSH 0x7910
1018:5a0f  9a2c3b0010       CALLF 0x1000:3b2c
1018:5a14  83c404           ADD SP,0x4
LAB_1018_5a17:
1018:5a17  681810           PUSH 0x1018
1018:5a1a  683280           PUSH -0x7fce
1018:5a1d  b8f400           MOV AX,0xf4
1018:5a20  b92810           MOV CX,0x1028
1018:5a23  8946f0           MOV word ptr [BP + -0x10],AX
1018:5a26  894ef2           MOV word ptr [BP + -0xe],CX
1018:5a29  51               PUSH CX
1018:5a2a  50               PUSH AX
1018:5a2b  9a94b21010       CALLF 0x1010:b294
1018:5a30  66ff76f0         PUSH dword ptr [BP + -0x10]
1018:5a34  8d46fe           LEA AX,[BP + -0x2]
1018:5a37  16               PUSH SS
1018:5a38  50               PUSH AX
1018:5a39  ff7608           PUSH word ptr [BP + 0x8]
1018:5a3c  56               PUSH SI
1018:5a3d  9a262b1810       CALLF 0x1018:2b26
1018:5a42  8946f8           MOV word ptr [BP + -0x8],AX
1018:5a45  0bc0             OR AX,AX
1018:5a47  7421             JZ 0x1018:5a6a
1018:5a49  c746fc6400       MOV word ptr [BP + -0x4],0x64
1018:5a4e  ff76fe           PUSH word ptr [BP + -0x2]
1018:5a51  8d46fc           LEA AX,[BP + -0x4]
1018:5a54  16               PUSH SS
1018:5a55  50               PUSH AX
1018:5a56  8d46fa           LEA AX,[BP + -0x6]
1018:5a59  16               PUSH SS
1018:5a5a  50               PUSH AX
1018:5a5b  33c9             XOR CX,CX
1018:5a5d  894efa           MOV word ptr [BP + -0x6],CX
1018:5a60  51               PUSH CX
1018:5a61  ff7608           PUSH word ptr [BP + 0x8]
1018:5a64  56               PUSH SI
1018:5a65  9a8a3a1810       CALLF 0x1018:3a8a
LAB_1018_5a6a:
1018:5a6a  f606a92501       TEST byte ptr [0x25a9],0x1
1018:5a6f  751c             JNZ 0x1018:5a8d
1018:5a71  800ea92501       OR byte ptr [0x25a9],0x1
1018:5a76  66ff76f0         PUSH dword ptr [BP + -0x10]
1018:5a7a  9aeeaa1010       CALLF 0x1010:aaee
1018:5a7f  681810           PUSH 0x1018
1018:5a82  681079           PUSH 0x7910
1018:5a85  9a2c3b0010       CALLF 0x1000:3b2c
1018:5a8a  83c404           ADD SP,0x4
LAB_1018_5a8d:
1018:5a8d  680810           PUSH 0x1008
1018:5a90  68a85f           PUSH 0x5fa8
1018:5a93  66ff76f0         PUSH dword ptr [BP + -0x10]
1018:5a97  9a94b21010       CALLF 0x1010:b294
1018:5a9c  66ff76f0         PUSH dword ptr [BP + -0x10]
1018:5aa0  8d46fe           LEA AX,[BP + -0x2]
1018:5aa3  16               PUSH SS
1018:5aa4  50               PUSH AX
1018:5aa5  ff7608           PUSH word ptr [BP + 0x8]
1018:5aa8  56               PUSH SI
1018:5aa9  9a262b1810       CALLF 0x1018:2b26
1018:5aae  8946f8           MOV word ptr [BP + -0x8],AX
1018:5ab1  0bc0             OR AX,AX
1018:5ab3  741f             JZ 0x1018:5ad4
1018:5ab5  ff76fe           PUSH word ptr [BP + -0x2]
1018:5ab8  8d46fc           LEA AX,[BP + -0x4]
1018:5abb  16               PUSH SS
1018:5abc  50               PUSH AX
1018:5abd  8d4efa           LEA CX,[BP + -0x6]
1018:5ac0  16               PUSH SS
1018:5ac1  51               PUSH CX
1018:5ac2  33d2             XOR DX,DX
1018:5ac4  8956fa           MOV word ptr [BP + -0x6],DX
1018:5ac7  8956fc           MOV word ptr [BP + -0x4],DX
1018:5aca  52               PUSH DX
1018:5acb  ff7608           PUSH word ptr [BP + 0x8]
1018:5ace  56               PUSH SI
1018:5acf  9a8a3a1810       CALLF 0x1018:3a8a
LAB_1018_5ad4:
1018:5ad4  f606a92501       TEST byte ptr [0x25a9],0x1
1018:5ad9  751c             JNZ 0x1018:5af7
1018:5adb  800ea92501       OR byte ptr [0x25a9],0x1
1018:5ae0  66ff76f0         PUSH dword ptr [BP + -0x10]
1018:5ae4  9aeeaa1010       CALLF 0x1010:aaee
1018:5ae9  681810           PUSH 0x1018
1018:5aec  681079           PUSH 0x7910
1018:5aef  9a2c3b0010       CALLF 0x1000:3b2c
1018:5af4  83c404           ADD SP,0x4
LAB_1018_5af7:
1018:5af7  681810           PUSH 0x1018
1018:5afa  683880           PUSH -0x7fc8
1018:5afd  66ff76f0         PUSH dword ptr [BP + -0x10]
1018:5b01  9a94b21010       CALLF 0x1010:b294
1018:5b06  66ff76f0         PUSH dword ptr [BP + -0x10]
1018:5b0a  8d46fe           LEA AX,[BP + -0x2]
1018:5b0d  16               PUSH SS
1018:5b0e  50               PUSH AX
1018:5b0f  ff7608           PUSH word ptr [BP + 0x8]
1018:5b12  56               PUSH SI
1018:5b13  9a262b1810       CALLF 0x1018:2b26
1018:5b18  8946f8           MOV word ptr [BP + -0x8],AX
1018:5b1b  0bc0             OR AX,AX
1018:5b1d  741f             JZ 0x1018:5b3e
1018:5b1f  ff76fe           PUSH word ptr [BP + -0x2]
1018:5b22  8d46fc           LEA AX,[BP + -0x4]
1018:5b25  16               PUSH SS
1018:5b26  50               PUSH AX
1018:5b27  8d4efa           LEA CX,[BP + -0x6]
1018:5b2a  16               PUSH SS
1018:5b2b  51               PUSH CX
1018:5b2c  33d2             XOR DX,DX
1018:5b2e  8956fa           MOV word ptr [BP + -0x6],DX
1018:5b31  8956fc           MOV word ptr [BP + -0x4],DX
1018:5b34  52               PUSH DX
1018:5b35  ff7608           PUSH word ptr [BP + 0x8]
1018:5b38  56               PUSH SI
1018:5b39  9a8a3a1810       CALLF 0x1018:3a8a
LAB_1018_5b3e:
1018:5b3e  5e               POP SI
1018:5b3f  5f               POP DI
1018:5b40  c9               LEAVE
1018:5b41  ca0400           RETF 0x4

; ==== vet_StoreVariableThunk ====
1018:5b44  55               PUSH BP
1018:5b45  8bec             MOV BP,SP
1018:5b47  ff7610           PUSH word ptr [BP + 0x10]
1018:5b4a  8d460e           LEA AX,[BP + 0xe]
1018:5b4d  16               PUSH SS
1018:5b4e  50               PUSH AX
1018:5b4f  8d460c           LEA AX,[BP + 0xc]
1018:5b52  16               PUSH SS
1018:5b53  50               PUSH AX
1018:5b54  66ff7608         PUSH dword ptr [BP + 0x8]
1018:5b58  ff7606           PUSH word ptr [BP + 0x6]
1018:5b5b  9a8a3a1810       CALLF 0x1018:3a8a
1018:5b60  c9               LEAVE
1018:5b61  ca0c00           RETF 0xc

; ==== vepfn_NextCompetitionHelper ====
1018:5b64  c8040000         ENTER 0x4,0x0
1018:5b68  8b460a           MOV AX,word ptr [BP + 0xa]
1018:5b6b  8946fe           MOV word ptr [BP + -0x2],AX
1018:5b6e  8b460c           MOV AX,word ptr [BP + 0xc]
1018:5b71  8946fc           MOV word ptr [BP + -0x4],AX
1018:5b74  ff760e           PUSH word ptr [BP + 0xe]
1018:5b77  8d46fc           LEA AX,[BP + -0x4]
1018:5b7a  16               PUSH SS
1018:5b7b  50               PUSH AX
1018:5b7c  8d46fe           LEA AX,[BP + -0x2]
1018:5b7f  16               PUSH SS
1018:5b80  50               PUSH AX
1018:5b81  6a00             PUSH 0x0
1018:5b83  66ff7606         PUSH dword ptr [BP + 0x6]
1018:5b87  9a8a3a1810       CALLF 0x1018:3a8a
1018:5b8c  c9               LEAVE
1018:5b8d  ca0a00           RETF 0xa

; ==== vet_SetNamedVariable ====
1018:5b90  c8060000         ENTER 0x6,0x0
1018:5b94  57               PUSH DI
1018:5b95  56               PUSH SI
1018:5b96  f606a92501       TEST byte ptr [0x25a9],0x1
1018:5b9b  751e             JNZ 0x1018:5bbb
1018:5b9d  800ea92501       OR byte ptr [0x25a9],0x1
1018:5ba2  682810           PUSH 0x1028
1018:5ba5  68f400           PUSH 0xf4
1018:5ba8  9aeeaa1010       CALLF 0x1010:aaee
1018:5bad  681810           PUSH 0x1018
1018:5bb0  681079           PUSH 0x7910
1018:5bb3  9a2c3b0010       CALLF 0x1000:3b2c
1018:5bb8  83c404           ADD SP,0x4
LAB_1018_5bbb:
1018:5bbb  66ff7610         PUSH dword ptr [BP + 0x10]
1018:5bbf  682810           PUSH 0x1028
1018:5bc2  68f400           PUSH 0xf4
1018:5bc5  9a94b21010       CALLF 0x1010:b294
1018:5bca  c45e06           LES BX,[BP + 0x6]
1018:5bcd  662683bfde0200   CMP dword ptr ES:[BX + 0x2de],0x0
1018:5bd4  745a             JZ 0x1018:5c30
1018:5bd6  c746fe0000       MOV word ptr [BP + -0x2],0x0
1018:5bdb  268bbfe202       MOV DI,word ptr ES:[BX + 0x2e2]
1018:5be0  4f               DEC DI
1018:5be1  784d             JS 0x1018:5c30
LAB_1018_5be3:
1018:5be3  8b46fe           MOV AX,word ptr [BP + -0x2]
1018:5be6  03c7             ADD AX,DI
1018:5be8  d1f8             SAR AX,0x1
1018:5bea  8946fc           MOV word ptr [BP + -0x4],AX
1018:5bed  682810           PUSH 0x1028
1018:5bf0  68f400           PUSH 0xf4
1018:5bf3  c1e002           SHL AX,0x2
1018:5bf6  c45e06           LES BX,[BP + 0x6]
1018:5bf9  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:5bfe  03d8             ADD BX,AX
1018:5c00  26c41f           LES BX,ES:[BX]
1018:5c03  6626ff37         PUSH dword ptr ES:[BX]
1018:5c07  9a18b11010       CALLF 0x1010:b118
1018:5c0c  8bf0             MOV SI,AX
1018:5c0e  0bf0             OR SI,AX
1018:5c10  7418             JZ 0x1018:5c2a
1018:5c12  0bf6             OR SI,SI
1018:5c14  7e06             JLE 0x1018:5c1c
1018:5c16  8b7efc           MOV DI,word ptr [BP + -0x4]
1018:5c19  4f               DEC DI
1018:5c1a  eb07             JMP 0x1018:5c23
LAB_1018_5c1c:
1018:5c1c  8b46fc           MOV AX,word ptr [BP + -0x4]
1018:5c1f  40               INC AX
1018:5c20  8946fe           MOV word ptr [BP + -0x2],AX
LAB_1018_5c23:
1018:5c23  397efe           CMP word ptr [BP + -0x2],DI
1018:5c26  7ebb             JLE 0x1018:5be3
1018:5c28  eb06             JMP 0x1018:5c30
LAB_1018_5c2a:
1018:5c2a  be0100           MOV SI,0x1
1018:5c2d  eb0f             JMP 0x1018:5c3e
LAB_1018_5c30:
1018:5c30  c45e06           LES BX,[BP + 0x6]
1018:5c33  268b87e202       MOV AX,word ptr ES:[BX + 0x2e2]
1018:5c38  40               INC AX
1018:5c39  8946fc           MOV word ptr [BP + -0x4],AX
1018:5c3c  33f6             XOR SI,SI
LAB_1018_5c3e:
1018:5c3e  0bf6             OR SI,SI
1018:5c40  7425             JZ 0x1018:5c67
1018:5c42  8b460c           MOV AX,word ptr [BP + 0xc]
1018:5c45  8946fe           MOV word ptr [BP + -0x2],AX
1018:5c48  8b460e           MOV AX,word ptr [BP + 0xe]
1018:5c4b  8946fa           MOV word ptr [BP + -0x6],AX
1018:5c4e  ff76fc           PUSH word ptr [BP + -0x4]
1018:5c51  8d46fa           LEA AX,[BP + -0x6]
1018:5c54  16               PUSH SS
1018:5c55  50               PUSH AX
1018:5c56  8d46fe           LEA AX,[BP + -0x2]
1018:5c59  16               PUSH SS
1018:5c5a  50               PUSH AX
1018:5c5b  66ff7608         PUSH dword ptr [BP + 0x8]
1018:5c5f  ff7606           PUSH word ptr [BP + 0x6]
1018:5c62  9a8a3a1810       CALLF 0x1018:3a8a
LAB_1018_5c67:
1018:5c67  8bc6             MOV AX,SI
1018:5c69  5e               POP SI
1018:5c6a  5f               POP DI
1018:5c6b  c9               LEAVE
1018:5c6c  ca0e00           RETF 0xe

; ==== vet_FindVariable ====
1018:5c70  c8060000         ENTER 0x6,0x0
1018:5c74  57               PUSH DI
1018:5c75  56               PUSH SI
1018:5c76  f606a92501       TEST byte ptr [0x25a9],0x1
1018:5c7b  751e             JNZ 0x1018:5c9b
1018:5c7d  800ea92501       OR byte ptr [0x25a9],0x1
1018:5c82  682810           PUSH 0x1028
1018:5c85  68f400           PUSH 0xf4
1018:5c88  9aeeaa1010       CALLF 0x1010:aaee
1018:5c8d  681810           PUSH 0x1018
1018:5c90  681079           PUSH 0x7910
1018:5c93  9a2c3b0010       CALLF 0x1000:3b2c
1018:5c98  83c404           ADD SP,0x4
LAB_1018_5c9b:
1018:5c9b  66ff760e         PUSH dword ptr [BP + 0xe]
1018:5c9f  682810           PUSH 0x1028
1018:5ca2  68f400           PUSH 0xf4
1018:5ca5  9a94b21010       CALLF 0x1010:b294
1018:5caa  c45e06           LES BX,[BP + 0x6]
1018:5cad  662683bfde0200   CMP dword ptr ES:[BX + 0x2de],0x0
1018:5cb4  745a             JZ 0x1018:5d10
1018:5cb6  c746fe0000       MOV word ptr [BP + -0x2],0x0
1018:5cbb  268bbfe202       MOV DI,word ptr ES:[BX + 0x2e2]
1018:5cc0  4f               DEC DI
1018:5cc1  784d             JS 0x1018:5d10
LAB_1018_5cc3:
1018:5cc3  8b46fe           MOV AX,word ptr [BP + -0x2]
1018:5cc6  03c7             ADD AX,DI
1018:5cc8  d1f8             SAR AX,0x1
1018:5cca  8946fc           MOV word ptr [BP + -0x4],AX
1018:5ccd  682810           PUSH 0x1028
1018:5cd0  68f400           PUSH 0xf4
1018:5cd3  c1e002           SHL AX,0x2
1018:5cd6  c45e06           LES BX,[BP + 0x6]
1018:5cd9  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:5cde  03d8             ADD BX,AX
1018:5ce0  26c41f           LES BX,ES:[BX]
1018:5ce3  6626ff37         PUSH dword ptr ES:[BX]
1018:5ce7  9a18b11010       CALLF 0x1010:b118
1018:5cec  8bf0             MOV SI,AX
1018:5cee  0bf0             OR SI,AX
1018:5cf0  7418             JZ 0x1018:5d0a
1018:5cf2  0bf6             OR SI,SI
1018:5cf4  7e06             JLE 0x1018:5cfc
1018:5cf6  8b7efc           MOV DI,word ptr [BP + -0x4]
1018:5cf9  4f               DEC DI
1018:5cfa  eb07             JMP 0x1018:5d03
LAB_1018_5cfc:
1018:5cfc  8b46fc           MOV AX,word ptr [BP + -0x4]
1018:5cff  40               INC AX
1018:5d00  8946fe           MOV word ptr [BP + -0x2],AX
LAB_1018_5d03:
1018:5d03  397efe           CMP word ptr [BP + -0x2],DI
1018:5d06  7ebb             JLE 0x1018:5cc3
1018:5d08  eb06             JMP 0x1018:5d10
LAB_1018_5d0a:
1018:5d0a  be0100           MOV SI,0x1
1018:5d0d  eb0f             JMP 0x1018:5d1e
LAB_1018_5d10:
1018:5d10  c45e06           LES BX,[BP + 0x6]
1018:5d13  268b87e202       MOV AX,word ptr ES:[BX + 0x2e2]
1018:5d18  40               INC AX
1018:5d19  8946fc           MOV word ptr [BP + -0x4],AX
1018:5d1c  33f6             XOR SI,SI
LAB_1018_5d1e:
1018:5d1e  0bf6             OR SI,SI
1018:5d20  7424             JZ 0x1018:5d46
1018:5d22  8b460a           MOV AX,word ptr [BP + 0xa]
1018:5d25  8946fe           MOV word ptr [BP + -0x2],AX
1018:5d28  8b460c           MOV AX,word ptr [BP + 0xc]
1018:5d2b  8946fa           MOV word ptr [BP + -0x6],AX
1018:5d2e  ff76fc           PUSH word ptr [BP + -0x4]
1018:5d31  8d46fa           LEA AX,[BP + -0x6]
1018:5d34  16               PUSH SS
1018:5d35  50               PUSH AX
1018:5d36  8d46fe           LEA AX,[BP + -0x2]
1018:5d39  16               PUSH SS
1018:5d3a  50               PUSH AX
1018:5d3b  6a00             PUSH 0x0
1018:5d3d  66ff7606         PUSH dword ptr [BP + 0x6]
1018:5d41  9a8a3a1810       CALLF 0x1018:3a8a
LAB_1018_5d46:
1018:5d46  8bc6             MOV AX,SI
1018:5d48  5e               POP SI
1018:5d49  5f               POP DI
1018:5d4a  c9               LEAVE
1018:5d4b  ca0c00           RETF 0xc

; ==== vet_RandomPickA ====
1018:5d4e  c80a0000         ENTER 0xa,0x0
1018:5d52  56               PUSH SI
1018:5d53  6633c0           XOR EAX,EAX
1018:5d56  668946f6         MOV dword ptr [BP + -0xa],EAX
1018:5d5a  8946fa           MOV word ptr [BP + -0x6],AX
1018:5d5d  ff760c           PUSH word ptr [BP + 0xc]
1018:5d60  8d4efa           LEA CX,[BP + -0x6]
1018:5d63  16               PUSH SS
1018:5d64  51               PUSH CX
1018:5d65  8d4ef8           LEA CX,[BP + -0x8]
1018:5d68  16               PUSH SS
1018:5d69  51               PUSH CX
1018:5d6a  66ff7608         PUSH dword ptr [BP + 0x8]
1018:5d6e  ff7606           PUSH word ptr [BP + 0x6]
1018:5d71  9aca391810       CALLF 0x1018:39ca
1018:5d76  0bc0             OR AX,AX
1018:5d78  742f             JZ 0x1018:5da9
1018:5d7a  837ef800         CMP word ptr [BP + -0x8],0x0
1018:5d7e  7e29             JLE 0x1018:5da9
1018:5d80  8b46f8           MOV AX,word ptr [BP + -0x8]
1018:5d83  8946fe           MOV word ptr [BP + -0x2],AX
1018:5d86  9af00a0010       CALLF 0x1000:0af0
1018:5d8b  8946fc           MOV word ptr [BP + -0x4],AX
1018:5d8e  8b4efe           MOV CX,word ptr [BP + -0x2]
1018:5d91  41               INC CX
1018:5d92  99               CWD
1018:5d93  f7f9             IDIV CX
1018:5d95  0156fa           ADD word ptr [BP + -0x6],DX
1018:5d98  8b76f8           MOV SI,word ptr [BP + -0x8]
1018:5d9b  9af00a0010       CALLF 0x1000:0af0
1018:5da0  8d4c01           LEA CX,[SI + 0x1]
1018:5da3  99               CWD
1018:5da4  f7f9             IDIV CX
1018:5da6  2956fa           SUB word ptr [BP + -0x6],DX
LAB_1018_5da9:
1018:5da9  8b46fa           MOV AX,word ptr [BP + -0x6]
1018:5dac  5e               POP SI
1018:5dad  c9               LEAVE
1018:5dae  ca0800           RETF 0x8

; ==== vet_RandomPickB ====
1018:5db2  c80a0000         ENTER 0xa,0x0
1018:5db6  56               PUSH SI
1018:5db7  ff760a           PUSH word ptr [BP + 0xa]
1018:5dba  8d46f8           LEA AX,[BP + -0x8]
1018:5dbd  16               PUSH SS
1018:5dbe  50               PUSH AX
1018:5dbf  8d4efa           LEA CX,[BP + -0x6]
1018:5dc2  16               PUSH SS
1018:5dc3  51               PUSH CX
1018:5dc4  33d2             XOR DX,DX
1018:5dc6  8956fa           MOV word ptr [BP + -0x6],DX
1018:5dc9  8956f6           MOV word ptr [BP + -0xa],DX
1018:5dcc  8956f8           MOV word ptr [BP + -0x8],DX
1018:5dcf  52               PUSH DX
1018:5dd0  66ff7606         PUSH dword ptr [BP + 0x6]
1018:5dd4  9aca391810       CALLF 0x1018:39ca
1018:5dd9  0bc0             OR AX,AX
1018:5ddb  742f             JZ 0x1018:5e0c
1018:5ddd  837efa00         CMP word ptr [BP + -0x6],0x0
1018:5de1  7e29             JLE 0x1018:5e0c
1018:5de3  8b46fa           MOV AX,word ptr [BP + -0x6]
1018:5de6  8946fe           MOV word ptr [BP + -0x2],AX
1018:5de9  9af00a0010       CALLF 0x1000:0af0
1018:5dee  8946fc           MOV word ptr [BP + -0x4],AX
1018:5df1  8b4efe           MOV CX,word ptr [BP + -0x2]
1018:5df4  41               INC CX
1018:5df5  99               CWD
1018:5df6  f7f9             IDIV CX
1018:5df8  0156f8           ADD word ptr [BP + -0x8],DX
1018:5dfb  8b76fa           MOV SI,word ptr [BP + -0x6]
1018:5dfe  9af00a0010       CALLF 0x1000:0af0
1018:5e03  8d4c01           LEA CX,[SI + 0x1]
1018:5e06  99               CWD
1018:5e07  f7f9             IDIV CX
1018:5e09  2956f8           SUB word ptr [BP + -0x8],DX
LAB_1018_5e0c:
1018:5e0c  8b46f8           MOV AX,word ptr [BP + -0x8]
1018:5e0f  5e               POP SI
1018:5e10  c9               LEAVE
1018:5e11  ca0600           RETF 0x6

; ==== vet_RandomString ====
1018:5e14  c80c0000         ENTER 0xc,0x0
1018:5e18  57               PUSH DI
1018:5e19  56               PUSH SI
1018:5e1a  f606aa2501       TEST byte ptr [0x25aa],0x1
1018:5e1f  751e             JNZ 0x1018:5e3f
1018:5e21  800eaa2501       OR byte ptr [0x25aa],0x1
1018:5e26  682810           PUSH 0x1028
1018:5e29  680001           PUSH 0x100
1018:5e2c  9aeeaa1010       CALLF 0x1010:aaee
1018:5e31  681810           PUSH 0x1018
1018:5e34  680479           PUSH 0x7904
1018:5e37  9a2c3b0010       CALLF 0x1000:3b2c
1018:5e3c  83c404           ADD SP,0x4
LAB_1018_5e3f:
1018:5e3f  66ff760c         PUSH dword ptr [BP + 0xc]
1018:5e43  682810           PUSH 0x1028
1018:5e46  680001           PUSH 0x100
1018:5e49  9a94b21010       CALLF 0x1010:b294
1018:5e4e  c45e06           LES BX,[BP + 0x6]
1018:5e51  662683bfde0200   CMP dword ptr ES:[BX + 0x2de],0x0
1018:5e58  7454             JZ 0x1018:5eae
1018:5e5a  c746fe0000       MOV word ptr [BP + -0x2],0x0
1018:5e5f  268bbfe202       MOV DI,word ptr ES:[BX + 0x2e2]
1018:5e64  4f               DEC DI
1018:5e65  7847             JS 0x1018:5eae
LAB_1018_5e67:
1018:5e67  8b46fe           MOV AX,word ptr [BP + -0x2]
1018:5e6a  03c7             ADD AX,DI
1018:5e6c  d1f8             SAR AX,0x1
1018:5e6e  8946f8           MOV word ptr [BP + -0x8],AX
1018:5e71  682810           PUSH 0x1028
1018:5e74  680001           PUSH 0x100
1018:5e77  c1e002           SHL AX,0x2
1018:5e7a  c45e06           LES BX,[BP + 0x6]
1018:5e7d  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:5e82  03d8             ADD BX,AX
1018:5e84  26c41f           LES BX,ES:[BX]
1018:5e87  6626ff37         PUSH dword ptr ES:[BX]
1018:5e8b  9a18b11010       CALLF 0x1010:b118
1018:5e90  8bf0             MOV SI,AX
1018:5e92  0bf0             OR SI,AX
1018:5e94  0f848800         JZ 0x1018:5f20
1018:5e98  0bf6             OR SI,SI
1018:5e9a  7e06             JLE 0x1018:5ea2
1018:5e9c  8b7ef8           MOV DI,word ptr [BP + -0x8]
1018:5e9f  4f               DEC DI
1018:5ea0  eb07             JMP 0x1018:5ea9
LAB_1018_5ea2:
1018:5ea2  8b46f8           MOV AX,word ptr [BP + -0x8]
1018:5ea5  40               INC AX
1018:5ea6  8946fe           MOV word ptr [BP + -0x2],AX
LAB_1018_5ea9:
1018:5ea9  397efe           CMP word ptr [BP + -0x2],DI
1018:5eac  7eb9             JLE 0x1018:5e67
LAB_1018_5eae:
1018:5eae  c45e06           LES BX,[BP + 0x6]
1018:5eb1  268b87e202       MOV AX,word ptr ES:[BX + 0x2e2]
1018:5eb6  40               INC AX
1018:5eb7  8946f8           MOV word ptr [BP + -0x8],AX
1018:5eba  33db             XOR BX,BX
LAB_1018_5ebc:
1018:5ebc  0bdb             OR BX,BX
1018:5ebe  7466             JZ 0x1018:5f26
1018:5ec0  33c0             XOR AX,AX
1018:5ec2  8946fa           MOV word ptr [BP + -0x6],AX
1018:5ec5  8946f4           MOV word ptr [BP + -0xc],AX
1018:5ec8  8946f6           MOV word ptr [BP + -0xa],AX
1018:5ecb  ff76f8           PUSH word ptr [BP + -0x8]
1018:5ece  8d4ef6           LEA CX,[BP + -0xa]
1018:5ed1  16               PUSH SS
1018:5ed2  51               PUSH CX
1018:5ed3  8d4efa           LEA CX,[BP + -0x6]
1018:5ed6  16               PUSH SS
1018:5ed7  51               PUSH CX
1018:5ed8  66ff7608         PUSH dword ptr [BP + 0x8]
1018:5edc  ff7606           PUSH word ptr [BP + 0x6]
1018:5edf  9aca391810       CALLF 0x1018:39ca
1018:5ee4  0bc0             OR AX,AX
1018:5ee6  742f             JZ 0x1018:5f17
1018:5ee8  837efa00         CMP word ptr [BP + -0x6],0x0
1018:5eec  7e29             JLE 0x1018:5f17
1018:5eee  8b46fa           MOV AX,word ptr [BP + -0x6]
1018:5ef1  8946fe           MOV word ptr [BP + -0x2],AX
1018:5ef4  9af00a0010       CALLF 0x1000:0af0
1018:5ef9  8946fc           MOV word ptr [BP + -0x4],AX
1018:5efc  8b4efe           MOV CX,word ptr [BP + -0x2]
1018:5eff  41               INC CX
1018:5f00  99               CWD
1018:5f01  f7f9             IDIV CX
1018:5f03  0156f6           ADD word ptr [BP + -0xa],DX
1018:5f06  8b76fa           MOV SI,word ptr [BP + -0x6]
1018:5f09  9af00a0010       CALLF 0x1000:0af0
1018:5f0e  8d4c01           LEA CX,[SI + 0x1]
1018:5f11  99               CWD
1018:5f12  f7f9             IDIV CX
1018:5f14  2956f6           SUB word ptr [BP + -0xa],DX
LAB_1018_5f17:
1018:5f17  8b46f6           MOV AX,word ptr [BP + -0xa]
1018:5f1a  5e               POP SI
1018:5f1b  5f               POP DI
1018:5f1c  c9               LEAVE
1018:5f1d  ca0a00           RETF 0xa
LAB_1018_5f20:
1018:5f20  bb0100           MOV BX,0x1
1018:5f23  eb97             JMP 0x1018:5ebc
LAB_1018_5f26:
1018:5f26  33c0             XOR AX,AX
1018:5f28  5e               POP SI
1018:5f29  5f               POP DI
1018:5f2a  c9               LEAVE
1018:5f2b  ca0a00           RETF 0xa

; ==== vet_NewGame ====
1018:5f2e  c8020000         ENTER 0x2,0x0
1018:5f32  57               PUSH DI
1018:5f33  56               PUSH SI
1018:5f34  8b7606           MOV SI,word ptr [BP + 0x6]
1018:5f37  8bc6             MOV AX,SI
1018:5f39  8b5608           MOV DX,word ptr [BP + 0x8]
1018:5f3c  050800           ADD AX,0x8
1018:5f3f  52               PUSH DX
1018:5f40  50               PUSH AX
1018:5f41  9a1c731010       CALLF 0x1010:731c
1018:5f46  8e4608           MOV ES,word ptr [BP + 0x8]
1018:5f49  26894404         MOV word ptr ES:[SI + 0x4],AX
1018:5f4d  26895406         MOV word ptr ES:[SI + 0x6],DX
1018:5f51  52               PUSH DX
1018:5f52  26ff7404         PUSH word ptr ES:[SI + 0x4]
1018:5f56  6a01             PUSH 0x1
1018:5f58  06               PUSH ES
1018:5f59  56               PUSH SI
1018:5f5a  9ae4db1010       CALLF 0x1010:dbe4
1018:5f5f  8e4608           MOV ES,word ptr [BP + 0x8]
1018:5f62  26ffb4e402       PUSH word ptr ES:[SI + 0x2e4]
1018:5f67  06               PUSH ES
1018:5f68  56               PUSH SI
1018:5f69  9a44461810       CALLF 0x1018:4644
1018:5f6e  8e4608           MOV ES,word ptr [BP + 0x8]
1018:5f71  26c784d6020100   MOV word ptr ES:[SI + 0x2d6],0x1
1018:5f78  6aff             PUSH -0x1
1018:5f7a  ff7608           PUSH word ptr [BP + 0x8]
1018:5f7d  56               PUSH SI
1018:5f7e  9a42dd1010       CALLF 0x1010:dd42
1018:5f83  c746fe0000       MOV word ptr [BP + -0x2],0x0
1018:5f88  8e4608           MOV ES,word ptr [BP + 0x8]
1018:5f8b  2683bce20200     CMP word ptr ES:[SI + 0x2e2],0x0
1018:5f91  7e2e             JLE 0x1018:5fc1
1018:5f93  33db             XOR BX,BX
1018:5f95  8b4efe           MOV CX,word ptr [BP + -0x2]
1018:5f98  8e5e08           MOV DS,word ptr [BP + 0x8]
LAB_1018_5f9b:
1018:5f9b  c4bcde02         LES DI,[SI + 0x2de]
1018:5f9f  26c439           LES DI,ES:[BX + DI]
1018:5fa2  26c745060000     MOV word ptr ES:[DI + 0x6],0x0
1018:5fa8  c4bcde02         LES DI,[SI + 0x2de]
1018:5fac  26c439           LES DI,ES:[BX + DI]
1018:5faf  83c304           ADD BX,0x4
1018:5fb2  26c745080000     MOV word ptr ES:[DI + 0x8],0x0
1018:5fb8  41               INC CX
1018:5fb9  398ce202         CMP word ptr [SI + 0x2e2],CX
1018:5fbd  7fdc             JG 0x1018:5f9b
1018:5fbf  16               PUSH SS
1018:5fc0  1f               POP DS
LAB_1018_5fc1:
1018:5fc1  681810           PUSH 0x1018
1018:5fc4  683280           PUSH -0x7fce
1018:5fc7  6a64             PUSH 0x64
1018:5fc9  33c0             XOR AX,AX
1018:5fcb  8e4608           MOV ES,word ptr [BP + 0x8]
1018:5fce  268984ee01       MOV word ptr ES:[SI + 0x1ee],AX
1018:5fd3  50               PUSH AX
1018:5fd4  50               PUSH AX
1018:5fd5  06               PUSH ES
1018:5fd6  56               PUSH SI
1018:5fd7  9a905b1810       CALLF 0x1018:5b90
1018:5fdc  680810           PUSH 0x1008
1018:5fdf  68a85f           PUSH 0x5fa8
1018:5fe2  666a00           PUSH 0x0
1018:5fe5  6a00             PUSH 0x0
1018:5fe7  ff7608           PUSH word ptr [BP + 0x8]
1018:5fea  56               PUSH SI
1018:5feb  9a905b1810       CALLF 0x1018:5b90
1018:5ff0  681810           PUSH 0x1018
1018:5ff3  683880           PUSH -0x7fc8
1018:5ff6  666a00           PUSH 0x0
1018:5ff9  6a00             PUSH 0x0
1018:5ffb  ff7608           PUSH word ptr [BP + 0x8]
1018:5ffe  56               PUSH SI
1018:5fff  9a905b1810       CALLF 0x1018:5b90
1018:6004  33c0             XOR AX,AX
1018:6006  8e4608           MOV ES,word ptr [BP + 0x8]
1018:6009  b90100           MOV CX,0x1
1018:600c  8dbce802         LEA DI,[SI + 0x2e8]
1018:6010  f3ab             STOSW.REP ES:DI
1018:6012  268984dc01       MOV word ptr ES:[SI + 0x1dc],AX
1018:6017  268984ec01       MOV word ptr ES:[SI + 0x1ec],AX
1018:601c  2689849000       MOV word ptr ES:[SI + 0x90],AX
1018:6021  2689848e00       MOV word ptr ES:[SI + 0x8e],AX
1018:6026  268984d402       MOV word ptr ES:[SI + 0x2d4],AX
1018:602b  268984d202       MOV word ptr ES:[SI + 0x2d2],AX
1018:6030  b80100           MOV AX,0x1
1018:6033  268984d602       MOV word ptr ES:[SI + 0x2d6],AX
1018:6038  268984d802       MOV word ptr ES:[SI + 0x2d8],AX
1018:603d  9a1c02f012       CALLF 0x12f0:021c
1018:6042  50               PUSH AX
1018:6043  9ad80a0010       CALLF 0x1000:0ad8
1018:6048  83c402           ADD SP,0x2
1018:604b  5e               POP SI
1018:604c  5f               POP DI
1018:604d  c9               LEAVE
1018:604e  ca0400           RETF 0x4

; ==== vet_SetBusyFlags ====
1018:6052  55               PUSH BP
1018:6053  8bec             MOV BP,SP
1018:6055  837e0a00         CMP word ptr [BP + 0xa],0x0
1018:6059  740d             JZ 0x1018:6068
1018:605b  c45e06           LES BX,[BP + 0x6]
1018:605e  268b8fda01       MOV CX,word ptr ES:[BX + 0x1da]
1018:6063  0b4e0c           OR CX,word ptr [BP + 0xc]
1018:6066  eb0f             JMP 0x1018:6077
LAB_1018_6068:
1018:6068  c45e06           LES BX,[BP + 0x6]
1018:606b  8b460c           MOV AX,word ptr [BP + 0xc]
1018:606e  268b8fda01       MOV CX,word ptr ES:[BX + 0x1da]
1018:6073  f7d0             NOT AX
1018:6075  23c8             AND CX,AX
LAB_1018_6077:
1018:6077  8bc1             MOV AX,CX
1018:6079  26898fda01       MOV word ptr ES:[BX + 0x1da],CX
1018:607e  c9               LEAVE
1018:607f  ca0800           RETF 0x8

; ==== vet_GetBusyFlags ====
1018:6082  55               PUSH BP
1018:6083  8bec             MOV BP,SP
1018:6085  c45e06           LES BX,[BP + 0x6]
1018:6088  268b87da01       MOV AX,word ptr ES:[BX + 0x1da]
1018:608d  c9               LEAVE
1018:608e  ca0400           RETF 0x4

; ==== vet_Restart ====
1018:6092  55               PUSH BP
1018:6093  8bec             MOV BP,SP
1018:6095  57               PUSH DI
1018:6096  56               PUSH SI
1018:6097  8b7606           MOV SI,word ptr [BP + 0x6]
1018:609a  8e4608           MOV ES,word ptr [BP + 0x8]
1018:609d  26ffb4e402       PUSH word ptr ES:[SI + 0x2e4]
1018:60a2  06               PUSH ES
1018:60a3  56               PUSH SI
1018:60a4  8cc7             MOV DI,ES
1018:60a6  9a44461810       CALLF 0x1018:4644
1018:60ab  8ec7             MOV ES,DI
1018:60ad  33c0             XOR AX,AX
1018:60af  268984ec01       MOV word ptr ES:[SI + 0x1ec],AX
1018:60b4  268984dc01       MOV word ptr ES:[SI + 0x1dc],AX
1018:60b9  26c784d6020100   MOV word ptr ES:[SI + 0x2d6],0x1
1018:60c0  5e               POP SI
1018:60c1  5f               POP DI
1018:60c2  c9               LEAVE
1018:60c3  ca0400           RETF 0x4

; ==== vet_JumpToNode ====
1018:60c6  c8060000         ENTER 0x6,0x0
1018:60ca  57               PUSH DI
1018:60cb  56               PUSH SI
1018:60cc  c47606           LES SI,[BP + 0x6]
1018:60cf  662683bcde0200   CMP dword ptr ES:[SI + 0x2de],0x0
1018:60d6  746c             JZ 0x1018:6144
1018:60d8  c746fe0000       MOV word ptr [BP + -0x2],0x0
1018:60dd  268b9ce202       MOV BX,word ptr ES:[SI + 0x2e2]
1018:60e2  4b               DEC BX
1018:60e3  785f             JS 0x1018:6144
1018:60e5  895efc           MOV word ptr [BP + -0x4],BX
LAB_1018_60e8:
1018:60e8  8b46fc           MOV AX,word ptr [BP + -0x4]
1018:60eb  0346fe           ADD AX,word ptr [BP + -0x2]
1018:60ee  d1f8             SAR AX,0x1
1018:60f0  8946fa           MOV word ptr [BP + -0x6],AX
1018:60f3  8bc6             MOV AX,SI
1018:60f5  8b5608           MOV DX,word ptr [BP + 0x8]
1018:60f8  051800           ADD AX,0x18
1018:60fb  52               PUSH DX
1018:60fc  50               PUSH AX
1018:60fd  8b46fa           MOV AX,word ptr [BP + -0x6]
1018:6100  c1e002           SHL AX,0x2
1018:6103  8ec2             MOV ES,DX
1018:6105  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:610a  03d8             ADD BX,AX
1018:610c  26c41f           LES BX,ES:[BX]
1018:610f  6626ff37         PUSH dword ptr ES:[BX]
1018:6113  9a18b11010       CALLF 0x1010:b118
1018:6118  8bf8             MOV DI,AX
1018:611a  0bf8             OR DI,AX
1018:611c  7420             JZ 0x1018:613e
1018:611e  0bff             OR DI,DI
1018:6120  7e0a             JLE 0x1018:612c
1018:6122  8b46fa           MOV AX,word ptr [BP + -0x6]
1018:6125  48               DEC AX
1018:6126  8946fc           MOV word ptr [BP + -0x4],AX
1018:6129  eb08             JMP 0x1018:6133
LAB_1018_612c:
1018:612c  8b46fa           MOV AX,word ptr [BP + -0x6]
1018:612f  40               INC AX
1018:6130  8946fe           MOV word ptr [BP + -0x2],AX
LAB_1018_6133:
1018:6133  8b46fe           MOV AX,word ptr [BP + -0x2]
1018:6136  3946fc           CMP word ptr [BP + -0x4],AX
1018:6139  7dad             JGE 0x1018:60e8
1018:613b  eb07             JMP 0x1018:6144
LAB_1018_613e:
1018:613e  bf0100           MOV DI,0x1
1018:6141  eb0f             JMP 0x1018:6152
LAB_1018_6144:
1018:6144  8e4608           MOV ES,word ptr [BP + 0x8]
1018:6147  268b84e202       MOV AX,word ptr ES:[SI + 0x2e2]
1018:614c  40               INC AX
1018:614d  8946fa           MOV word ptr [BP + -0x6],AX
1018:6150  33ff             XOR DI,DI
LAB_1018_6152:
1018:6152  0bff             OR DI,DI
1018:6154  7437             JZ 0x1018:618d
1018:6156  8bc6             MOV AX,SI
1018:6158  8b5608           MOV DX,word ptr [BP + 0x8]
1018:615b  051800           ADD AX,0x18
1018:615e  52               PUSH DX
1018:615f  50               PUSH AX
1018:6160  8d84de01         LEA AX,[SI + 0x1de]
1018:6164  52               PUSH DX
1018:6165  50               PUSH AX
1018:6166  9a9ab11010       CALLF 0x1010:b19a
1018:616b  ff76fa           PUSH word ptr [BP + -0x6]
1018:616e  ff7608           PUSH word ptr [BP + 0x8]
1018:6171  56               PUSH SI
1018:6172  9a44461810       CALLF 0x1018:4644
1018:6177  33c0             XOR AX,AX
1018:6179  8e4608           MOV ES,word ptr [BP + 0x8]
1018:617c  268984ec01       MOV word ptr ES:[SI + 0x1ec],AX
1018:6181  268984dc01       MOV word ptr ES:[SI + 0x1dc],AX
1018:6186  26c784d6020100   MOV word ptr ES:[SI + 0x2d6],0x1
LAB_1018_618d:
1018:618d  8bc7             MOV AX,DI
1018:618f  5e               POP SI
1018:6190  5f               POP DI
1018:6191  c9               LEAVE
1018:6192  ca0400           RETF 0x4

; ==== vet_LoadOrCompile ====
1018:6196  c8920100         ENTER 0x192,0x0
1018:619a  57               PUSH DI
1018:619b  56               PUSH SI
1018:619c  8db67efe         LEA SI,[BP + 0xfe7e]
1018:61a0  1e               PUSH DS
1018:61a1  c47e0c           LES DI,[BP + 0xc]
1018:61a4  b9ffff           MOV CX,0xffff
1018:61a7  33c0             XOR AX,AX
1018:61a9  f2ae             SCASB.REPNE ES:DI
1018:61ab  f7d1             NOT CX
1018:61ad  2bf9             SUB DI,CX
1018:61af  87fe             XCHG SI,DI
1018:61b1  1e               PUSH DS
1018:61b2  06               PUSH ES
1018:61b3  1f               POP DS
1018:61b4  07               POP ES
1018:61b5  d1e9             SHR CX,0x1
1018:61b7  f3a5             MOVSW.REP ES:DI,SI
1018:61b9  13c9             ADC CX,CX
1018:61bb  f3a4             MOVSB.REP ES:DI,SI
1018:61bd  1f               POP DS
1018:61be  8d867efe         LEA AX,[BP + 0xfe7e]
1018:61c2  16               PUSH SS
1018:61c3  50               PUSH AX
1018:61c4  66ff7606         PUSH dword ptr [BP + 0x6]
1018:61c8  9a00001810       CALLF 0x1018:0000
1018:61cd  0bc0             OR AX,AX
1018:61cf  7409             JZ 0x1018:61da
1018:61d1  33ff             XOR DI,DI
1018:61d3  8b7606           MOV SI,word ptr [BP + 0x6]
1018:61d6  e9e500           JMP 0x1018:62be
LAB_1018_61da:
1018:61da  8dbe7efe         LEA DI,[BP + 0xfe7e]
1018:61de  8cd0             MOV AX,SS
1018:61e0  8ec0             MOV ES,AX
1018:61e2  b9ffff           MOV CX,0xffff
1018:61e5  33c0             XOR AX,AX
1018:61e7  f2ae             SCASB.REPNE ES:DI
1018:61e9  f7d1             NOT CX
1018:61eb  49               DEC CX
1018:61ec  894efc           MOV word ptr [BP + -0x4],CX
1018:61ef  894efe           MOV word ptr [BP + -0x2],CX
1018:61f2  8bf1             MOV SI,CX
LAB_1018_61f4:
1018:61f4  4e               DEC SI
1018:61f5  0bf6             OR SI,SI
1018:61f7  7e07             JLE 0x1018:6200
1018:61f9  80ba7efe2e       CMP byte ptr [BP + SI + 0xfe7e],0x2e
1018:61fe  75f4             JNZ 0x1018:61f4
LAB_1018_6200:
1018:6200  0bf6             OR SI,SI
1018:6202  7e08             JLE 0x1018:620c
1018:6204  46               INC SI
1018:6205  8976fe           MOV word ptr [BP + -0x2],SI
1018:6208  8bce             MOV CX,SI
1018:620a  eb0d             JMP 0x1018:6219
LAB_1018_620c:
1018:620c  8b5efc           MOV BX,word ptr [BP + -0x4]
1018:620f  8bf3             MOV SI,BX
1018:6211  c6827efe2e       MOV byte ptr [BP + SI + 0xfe7e],0x2e
1018:6216  8d4f01           LEA CX,[BX + 0x1]
LAB_1018_6219:
1018:6219  33ff             XOR DI,DI
1018:621b  8e060411         MOV ES,word ptr [0x1104]
1018:621f  26803e827c2e     CMP byte ptr ES:[0x7c82],0x2e
1018:6225  7503             JNZ 0x1018:622a
1018:6227  bf0100           MOV DI,0x1
LAB_1018_622a:
1018:622a  894efe           MOV word ptr [BP + -0x2],CX
1018:622d  8bf1             MOV SI,CX
1018:622f  b81810           MOV AX,0x1018
1018:6232  8ed8             MOV DS,AX
LAB_1018_6234:
1018:6234  8a85827c         MOV AL,byte ptr [DI + 0x7c82]
1018:6238  88827efe         MOV byte ptr [BP + SI + 0xfe7e],AL
1018:623c  46               INC SI
1018:623d  47               INC DI
1018:623e  80bd827c00       CMP byte ptr [DI + 0x7c82],0x0
1018:6243  75ef             JNZ 0x1018:6234
1018:6245  16               PUSH SS
1018:6246  1f               POP DS
1018:6247  c746fe0000       MOV word ptr [BP + -0x2],0x0
1018:624c  6a01             PUSH 0x1
1018:624e  8d46ce           LEA AX,[BP + -0x32]
1018:6251  16               PUSH SS
1018:6252  50               PUSH AX
1018:6253  9a60200010       CALLF 0x1000:2060
1018:6258  8d867efe         LEA AX,[BP + 0xfe7e]
1018:625c  16               PUSH SS
1018:625d  50               PUSH AX
1018:625e  68a100           PUSH 0xa1
1018:6261  ff36d80b         PUSH word ptr [0xbd8]
1018:6265  8d46ce           LEA AX,[BP + -0x32]
1018:6268  16               PUSH SS
1018:6269  50               PUSH AX
1018:626a  9afe230010       CALLF 0x1000:23fe
1018:626f  8b7606           MOV SI,word ptr [BP + 0x6]
1018:6272  c45ece           LES BX,[BP + -0x32]
1018:6275  268b7f02         MOV DI,word ptr ES:[BX + 0x2]
1018:6279  c45bd2           LES BX,[BP + DI + -0x2e]
1018:627c  26837f2aff       CMP word ptr ES:[BX + 0x2a],-0x1
1018:6281  7424             JZ 0x1018:62a7
1018:6283  8e4608           MOV ES,word ptr [BP + 0x8]
1018:6286  662683bcde0200   CMP dword ptr ES:[SI + 0x2de],0x0
1018:628d  7407             JZ 0x1018:6296
1018:628f  06               PUSH ES
1018:6290  56               PUSH SI
1018:6291  9a92221810       CALLF 0x1018:2292
LAB_1018_6296:
1018:6296  8d46ce           LEA AX,[BP + -0x32]
1018:6299  16               PUSH SS
1018:629a  50               PUSH AX
1018:629b  ff7608           PUSH word ptr [BP + 0x8]
1018:629e  56               PUSH SI
1018:629f  9a582e1810       CALLF 0x1018:2e58
1018:62a4  8946fe           MOV word ptr [BP + -0x2],AX
LAB_1018_62a7:
1018:62a7  8d46d6           LEA AX,[BP + -0x2a]
1018:62aa  16               PUSH SS
1018:62ab  50               PUSH AX
1018:62ac  9ae8220010       CALLF 0x1000:22e8
1018:62b1  8d46d6           LEA AX,[BP + -0x2a]
1018:62b4  16               PUSH SS
1018:62b5  50               PUSH AX
1018:62b6  9a22150010       CALLF 0x1000:1522
1018:62bb  8b7efe           MOV DI,word ptr [BP + -0x2]
LAB_1018_62be:
1018:62be  0bff             OR DI,DI
1018:62c0  0f858105         JNZ 0x1018:6845
1018:62c4  897ef8           MOV word ptr [BP + -0x8],DI
1018:62c7  b80100           MOV AX,0x1
1018:62ca  8e4608           MOV ES,word ptr [BP + 0x8]
1018:62cd  268984d602       MOV word ptr ES:[SI + 0x2d6],AX
1018:62d2  268984d802       MOV word ptr ES:[SI + 0x2d8],AX
1018:62d7  8d4408           LEA AX,[SI + 0x8]
1018:62da  06               PUSH ES
1018:62db  50               PUSH AX
1018:62dc  9a1c731010       CALLF 0x1010:731c
1018:62e1  0bd0             OR DX,AX
1018:62e3  7425             JZ 0x1018:630a
LAB_1018_62e5:
1018:62e5  8bc6             MOV AX,SI
1018:62e7  8b5608           MOV DX,word ptr [BP + 0x8]
1018:62ea  050800           ADD AX,0x8
1018:62ed  52               PUSH DX
1018:62ee  50               PUSH AX
1018:62ef  89867afe         MOV word ptr [BP + 0xfe7a],AX
1018:62f3  89967cfe         MOV word ptr [BP + 0xfe7c],DX
1018:62f7  9a78771010       CALLF 0x1010:7778
1018:62fc  66ffb67afe       PUSH dword ptr [BP + 0xfe7a]
1018:6301  9a1c731010       CALLF 0x1010:731c
1018:6306  0bd0             OR DX,AX
1018:6308  75db             JNZ 0x1018:62e5
LAB_1018_630a:
1018:630a  8bc6             MOV AX,SI
1018:630c  8b5608           MOV DX,word ptr [BP + 0x8]
1018:630f  051000           ADD AX,0x10
1018:6312  52               PUSH DX
1018:6313  50               PUSH AX
1018:6314  9a1c731010       CALLF 0x1010:731c
1018:6319  0bd0             OR DX,AX
1018:631b  7425             JZ 0x1018:6342
LAB_1018_631d:
1018:631d  8bc6             MOV AX,SI
1018:631f  8b5608           MOV DX,word ptr [BP + 0x8]
1018:6322  051000           ADD AX,0x10
1018:6325  52               PUSH DX
1018:6326  50               PUSH AX
1018:6327  898676fe         MOV word ptr [BP + 0xfe76],AX
1018:632b  899678fe         MOV word ptr [BP + 0xfe78],DX
1018:632f  9a78771010       CALLF 0x1010:7778
1018:6334  66ffb676fe       PUSH dword ptr [BP + 0xfe76]
1018:6339  9a1c731010       CALLF 0x1010:731c
1018:633e  0bd0             OR DX,AX
1018:6340  75db             JNZ 0x1018:631d
LAB_1018_6342:
1018:6342  8e4608           MOV ES,word ptr [BP + 0x8]
1018:6345  6626c7447e00000000 MOV dword ptr ES:[SI + 0x7e],0x0
1018:634e  8dbe7efe         LEA DI,[BP + 0xfe7e]
1018:6352  8cd0             MOV AX,SS
1018:6354  8ec0             MOV ES,AX
1018:6356  b9ffff           MOV CX,0xffff
1018:6359  33c0             XOR AX,AX
1018:635b  f2ae             SCASB.REPNE ES:DI
1018:635d  f7d1             NOT CX
1018:635f  49               DEC CX
1018:6360  894efc           MOV word ptr [BP + -0x4],CX
1018:6363  894efe           MOV word ptr [BP + -0x2],CX
1018:6366  8bf1             MOV SI,CX
LAB_1018_6368:
1018:6368  4e               DEC SI
1018:6369  0bf6             OR SI,SI
1018:636b  7e07             JLE 0x1018:6374
1018:636d  80ba7efe2e       CMP byte ptr [BP + SI + 0xfe7e],0x2e
1018:6372  75f4             JNZ 0x1018:6368
LAB_1018_6374:
1018:6374  0bf6             OR SI,SI
1018:6376  7e04             JLE 0x1018:637c
1018:6378  46               INC SI
1018:6379  eb0e             JMP 0x1018:6389
LAB_1018_637c:
1018:637c  8b5efc           MOV BX,word ptr [BP + -0x4]
1018:637f  8bf3             MOV SI,BX
1018:6381  c6827efe2e       MOV byte ptr [BP + SI + 0xfe7e],0x2e
1018:6386  8d7701           LEA SI,[BX + 0x1]
LAB_1018_6389:
1018:6389  33ff             XOR DI,DI
1018:638b  8e060411         MOV ES,word ptr [0x1104]
1018:638f  26803e887c2e     CMP byte ptr ES:[0x7c88],0x2e
1018:6395  7503             JNZ 0x1018:639a
1018:6397  bf0100           MOV DI,0x1
LAB_1018_639a:
1018:639a  b81810           MOV AX,0x1018
1018:639d  8ed8             MOV DS,AX
LAB_1018_639f:
1018:639f  8a85887c         MOV AL,byte ptr [DI + 0x7c88]
1018:63a3  88827efe         MOV byte ptr [BP + SI + 0xfe7e],AL
1018:63a7  46               INC SI
1018:63a8  47               INC DI
1018:63a9  80bd887c00       CMP byte ptr [DI + 0x7c88],0x0
1018:63ae  75ef             JNZ 0x1018:639f
1018:63b0  16               PUSH SS
1018:63b1  1f               POP DS
1018:63b2  8d867efe         LEA AX,[BP + 0xfe7e]
1018:63b6  16               PUSH SS
1018:63b7  50               PUSH AX
1018:63b8  6a00             PUSH 0x0
1018:63ba  9a5800f012       CALLF 0x12f0:0058
1018:63bf  8bf8             MOV DI,AX
1018:63c1  83ffff           CMP DI,-0x1
1018:63c4  0f84e800         JZ 0x1018:64b0
1018:63c8  8b7606           MOV SI,word ptr [BP + 0x6]
1018:63cb  50               PUSH AX
1018:63cc  9a5400f012       CALLF 0x12f0:0054
1018:63d1  8e4608           MOV ES,word ptr [BP + 0x8]
1018:63d4  662683bcb20000   CMP dword ptr ES:[SI + 0xb2],0x0
1018:63db  7422             JZ 0x1018:63ff
1018:63dd  662683bcb60000   CMP dword ptr ES:[SI + 0xb6],0x0
1018:63e4  7419             JZ 0x1018:63ff
1018:63e6  6626ffb4b600     PUSH dword ptr ES:[SI + 0xb6]
1018:63ec  6a00             PUSH 0x0
1018:63ee  681810           PUSH 0x1018
1018:63f1  683e80           PUSH -0x7fc2
1018:63f4  6626ffb4b200     PUSH dword ptr ES:[SI + 0xb2]
1018:63fa  9ac6aa1010       CALLF 0x1010:aac6
LAB_1018_63ff:
1018:63ff  8e4608           MOV ES,word ptr [BP + 0x8]
1018:6402  26c784c4010400   MOV word ptr ES:[SI + 0x1c4],0x4
1018:6409  6626c784bc0001000000 MOV dword ptr ES:[SI + 0xbc],0x1
1018:6413  8d867efe         LEA AX,[BP + 0xfe7e]
1018:6417  16               PUSH SS
1018:6418  50               PUSH AX
1018:6419  06               PUSH ES
1018:641a  56               PUSH SI
1018:641b  9afc071810       CALLF 0x1018:07fc
1018:6420  8bf8             MOV DI,AX
LAB_1018_6422:
1018:6422  8e4608           MOV ES,word ptr [BP + 0x8]
1018:6425  0bff             OR DI,DI
1018:6427  0f847903         JZ 0x1018:67a4
1018:642b  662683bcb20000   CMP dword ptr ES:[SI + 0xb2],0x0
1018:6432  7422             JZ 0x1018:6456
1018:6434  662683bcb60000   CMP dword ptr ES:[SI + 0xb6],0x0
1018:643b  7419             JZ 0x1018:6456
1018:643d  6626ffb4b600     PUSH dword ptr ES:[SI + 0xb6]
1018:6443  6a00             PUSH 0x0
1018:6445  681810           PUSH 0x1018
1018:6448  68de80           PUSH -0x7f22
1018:644b  6626ffb4b200     PUSH dword ptr ES:[SI + 0xb2]
1018:6451  9ac6aa1010       CALLF 0x1010:aac6
LAB_1018_6456:
1018:6456  ff7608           PUSH word ptr [BP + 0x8]
1018:6459  56               PUSH SI
1018:645a  9a64171810       CALLF 0x1018:1764
1018:645f  8bf8             MOV DI,AX
1018:6461  0bf8             OR DI,AX
1018:6463  0f841303         JZ 0x1018:677a
1018:6467  66ff7608         PUSH dword ptr [BP + 0x8]
1018:646b  56               PUSH SI
1018:646c  9ad21a1810       CALLF 0x1018:1ad2
1018:6471  8946f8           MOV word ptr [BP + -0x8],AX
1018:6474  0bc0             OR AX,AX
1018:6476  0f847402         JZ 0x1018:66ee
1018:647a  8dbe7efe         LEA DI,[BP + 0xfe7e]
1018:647e  8cd0             MOV AX,SS
1018:6480  8ec0             MOV ES,AX
1018:6482  b9ffff           MOV CX,0xffff
1018:6485  33c0             XOR AX,AX
1018:6487  f2ae             SCASB.REPNE ES:DI
1018:6489  f7d1             NOT CX
1018:648b  49               DEC CX
1018:648c  894efc           MOV word ptr [BP + -0x4],CX
1018:648f  894efe           MOV word ptr [BP + -0x2],CX
1018:6492  8bf1             MOV SI,CX
1018:6494  b81810           MOV AX,0x1018
1018:6497  8ed8             MOV DS,AX
LAB_1018_6499:
1018:6499  4e               DEC SI
1018:649a  0bf6             OR SI,SI
1018:649c  7e07             JLE 0x1018:64a5
1018:649e  80ba7efe2e       CMP byte ptr [BP + SI + 0xfe7e],0x2e
1018:64a3  75f4             JNZ 0x1018:6499
LAB_1018_64a5:
1018:64a5  0bf6             OR SI,SI
1018:64a7  0f8e4902         JLE 0x1018:66f4
1018:64ab  46               INC SI
1018:64ac  e95202           JMP 0x1018:6701
LAB_1018_64b0:
1018:64b0  c47606           LES SI,[BP + 0x6]
1018:64b3  662683bcb20000   CMP dword ptr ES:[SI + 0xb2],0x0
1018:64ba  7422             JZ 0x1018:64de
1018:64bc  662683bcb60000   CMP dword ptr ES:[SI + 0xb6],0x0
1018:64c3  7419             JZ 0x1018:64de
1018:64c5  6626ffb4b600     PUSH dword ptr ES:[SI + 0xb6]
1018:64cb  6a00             PUSH 0x0
1018:64cd  681810           PUSH 0x1018
1018:64d0  686480           PUSH -0x7f9c
1018:64d3  6626ffb4b200     PUSH dword ptr ES:[SI + 0xb2]
1018:64d9  9ac6aa1010       CALLF 0x1010:aac6
LAB_1018_64de:
1018:64de  8dbe7efe         LEA DI,[BP + 0xfe7e]
1018:64e2  8cd0             MOV AX,SS
1018:64e4  8ec0             MOV ES,AX
1018:64e6  b9ffff           MOV CX,0xffff
1018:64e9  33c0             XOR AX,AX
1018:64eb  f2ae             SCASB.REPNE ES:DI
1018:64ed  f7d1             NOT CX
1018:64ef  49               DEC CX
1018:64f0  894efc           MOV word ptr [BP + -0x4],CX
1018:64f3  894efe           MOV word ptr [BP + -0x2],CX
1018:64f6  8bf1             MOV SI,CX
LAB_1018_64f8:
1018:64f8  4e               DEC SI
1018:64f9  0bf6             OR SI,SI
1018:64fb  7e07             JLE 0x1018:6504
1018:64fd  80ba7efe2e       CMP byte ptr [BP + SI + 0xfe7e],0x2e
1018:6502  75f4             JNZ 0x1018:64f8
LAB_1018_6504:
1018:6504  0bf6             OR SI,SI
1018:6506  7e04             JLE 0x1018:650c
1018:6508  46               INC SI
1018:6509  eb0e             JMP 0x1018:6519
LAB_1018_650c:
1018:650c  8b5efc           MOV BX,word ptr [BP + -0x4]
1018:650f  8bf3             MOV SI,BX
1018:6511  c6827efe2e       MOV byte ptr [BP + SI + 0xfe7e],0x2e
1018:6516  8d7701           LEA SI,[BX + 0x1]
LAB_1018_6519:
1018:6519  33ff             XOR DI,DI
1018:651b  8e060411         MOV ES,word ptr [0x1104]
1018:651f  26803e8e7c2e     CMP byte ptr ES:[0x7c8e],0x2e
1018:6525  7503             JNZ 0x1018:652a
1018:6527  bf0100           MOV DI,0x1
LAB_1018_652a:
1018:652a  b81810           MOV AX,0x1018
1018:652d  8ed8             MOV DS,AX
LAB_1018_652f:
1018:652f  8a858e7c         MOV AL,byte ptr [DI + 0x7c8e]
1018:6533  88827efe         MOV byte ptr [BP + SI + 0xfe7e],AL
1018:6537  46               INC SI
1018:6538  47               INC DI
1018:6539  80bd8e7c00       CMP byte ptr [DI + 0x7c8e],0x0
1018:653e  75ef             JNZ 0x1018:652f
1018:6540  16               PUSH SS
1018:6541  1f               POP DS
1018:6542  8b7606           MOV SI,word ptr [BP + 0x6]
1018:6545  8e4608           MOV ES,word ptr [BP + 0x8]
1018:6548  26c784c4010500   MOV word ptr ES:[SI + 0x1c4],0x5
1018:654f  b80100           MOV AX,0x1
1018:6552  268984bc00       MOV word ptr ES:[SI + 0xbc],AX
1018:6557  268984be00       MOV word ptr ES:[SI + 0xbe],AX
1018:655c  8dbe7efe         LEA DI,[BP + 0xfe7e]
1018:6560  8cd0             MOV AX,SS
1018:6562  8ec0             MOV ES,AX
1018:6564  b9ffff           MOV CX,0xffff
1018:6567  33c0             XOR AX,AX
1018:6569  f2ae             SCASB.REPNE ES:DI
1018:656b  f7d1             NOT CX
1018:656d  49               DEC CX
1018:656e  49               DEC CX
1018:656f  894efa           MOV word ptr [BP + -0x6],CX
1018:6572  a3280a           MOV [0xa28],AX
1018:6575  8946fc           MOV word ptr [BP + -0x4],AX
1018:6578  8bf8             MOV DI,AX
LAB_1018_657a:
1018:657a  8d4530           LEA AX,[DI + 0x30]
1018:657d  8b76fa           MOV SI,word ptr [BP + -0x6]
1018:6580  88827efe         MOV byte ptr [BP + SI + 0xfe7e],AL
1018:6584  8d867efe         LEA AX,[BP + 0xfe7e]
1018:6588  16               PUSH SS
1018:6589  50               PUSH AX
1018:658a  6a00             PUSH 0x0
1018:658c  9a5800f012       CALLF 0x12f0:0058
1018:6591  8946fe           MOV word ptr [BP + -0x2],AX
1018:6594  40               INC AX
1018:6595  7420             JZ 0x1018:65b7
1018:6597  ff76fe           PUSH word ptr [BP + -0x2]
1018:659a  9a5400f012       CALLF 0x12f0:0054
1018:659f  8d867efe         LEA AX,[BP + 0xfe7e]
1018:65a3  16               PUSH SS
1018:65a4  50               PUSH AX
1018:65a5  66ff7606         PUSH dword ptr [BP + 0x6]
1018:65a9  9afc071810       CALLF 0x1018:07fc
1018:65ae  0bc0             OR AX,AX
1018:65b0  7405             JZ 0x1018:65b7
1018:65b2  c746f80100       MOV word ptr [BP + -0x8],0x1
LAB_1018_65b7:
1018:65b7  47               INC DI
1018:65b8  83ff09           CMP DI,0x9
1018:65bb  7ebd             JLE 0x1018:657a
1018:65bd  833e280a00       CMP word ptr [0xa28],0x0
1018:65c2  742d             JZ 0x1018:65f1
1018:65c4  ff36280a         PUSH word ptr [0xa28]
1018:65c8  681810           PUSH 0x1018
1018:65cb  688880           PUSH -0x7f78
1018:65ce  8d867eff         LEA AX,[BP + 0xff7e]
1018:65d2  16               PUSH SS
1018:65d3  50               PUSH AX
1018:65d4  9ac6070010       CALLF 0x1000:07c6
1018:65d9  83c40a           ADD SP,0xa
1018:65dc  6a00             PUSH 0x0
1018:65de  8d867eff         LEA AX,[BP + 0xff7e]
1018:65e2  16               PUSH SS
1018:65e3  50               PUSH AX
1018:65e4  681810           PUSH 0x1018
1018:65e7  68b080           PUSH -0x7f50
1018:65ea  6a00             PUSH 0x0
1018:65ec  9aec00f012       CALLF 0x12f0:00ec
LAB_1018_65f1:
1018:65f1  8b7606           MOV SI,word ptr [BP + 0x6]
1018:65f4  8e4608           MOV ES,word ptr [BP + 0x8]
1018:65f7  662683bcb20000   CMP dword ptr ES:[SI + 0xb2],0x0
1018:65fe  7422             JZ 0x1018:6622
1018:6600  662683bcb60000   CMP dword ptr ES:[SI + 0xb6],0x0
1018:6607  7419             JZ 0x1018:6622
1018:6609  6626ffb4b600     PUSH dword ptr ES:[SI + 0xb6]
1018:660f  6a00             PUSH 0x0
1018:6611  681810           PUSH 0x1018
1018:6614  68be80           PUSH -0x7f42
1018:6617  6626ffb4b200     PUSH dword ptr ES:[SI + 0xb2]
1018:661d  9ac6aa1010       CALLF 0x1010:aac6
LAB_1018_6622:
1018:6622  8dbe7efe         LEA DI,[BP + 0xfe7e]
1018:6626  8cd0             MOV AX,SS
1018:6628  8ec0             MOV ES,AX
1018:662a  b9ffff           MOV CX,0xffff
1018:662d  33c0             XOR AX,AX
1018:662f  f2ae             SCASB.REPNE ES:DI
1018:6631  f7d1             NOT CX
1018:6633  49               DEC CX
1018:6634  894efc           MOV word ptr [BP + -0x4],CX
1018:6637  894efe           MOV word ptr [BP + -0x2],CX
1018:663a  8bf1             MOV SI,CX
LAB_1018_663c:
1018:663c  4e               DEC SI
1018:663d  0bf6             OR SI,SI
1018:663f  7e07             JLE 0x1018:6648
1018:6641  80ba7efe2e       CMP byte ptr [BP + SI + 0xfe7e],0x2e
1018:6646  75f4             JNZ 0x1018:663c
LAB_1018_6648:
1018:6648  0bf6             OR SI,SI
1018:664a  7e04             JLE 0x1018:6650
1018:664c  46               INC SI
1018:664d  eb0e             JMP 0x1018:665d
LAB_1018_6650:
1018:6650  8b5efc           MOV BX,word ptr [BP + -0x4]
1018:6653  8bf3             MOV SI,BX
1018:6655  c6827efe2e       MOV byte ptr [BP + SI + 0xfe7e],0x2e
1018:665a  8d7701           LEA SI,[BX + 0x1]
LAB_1018_665d:
1018:665d  33ff             XOR DI,DI
1018:665f  8e060411         MOV ES,word ptr [0x1104]
1018:6663  26803e947c2e     CMP byte ptr ES:[0x7c94],0x2e
1018:6669  7503             JNZ 0x1018:666e
1018:666b  bf0100           MOV DI,0x1
LAB_1018_666e:
1018:666e  b81810           MOV AX,0x1018
1018:6671  8ed8             MOV DS,AX
LAB_1018_6673:
1018:6673  8a85947c         MOV AL,byte ptr [DI + 0x7c94]
1018:6677  88827efe         MOV byte ptr [BP + SI + 0xfe7e],AL
1018:667b  46               INC SI
1018:667c  47               INC DI
1018:667d  80bd947c00       CMP byte ptr [DI + 0x7c94],0x0
1018:6682  75ef             JNZ 0x1018:6673
1018:6684  16               PUSH SS
1018:6685  1f               POP DS
1018:6686  8b7606           MOV SI,word ptr [BP + 0x6]
1018:6689  8e4608           MOV ES,word ptr [BP + 0x8]
1018:668c  26c784bc000000   MOV word ptr ES:[SI + 0xbc],0x0
1018:6693  8dbe7efe         LEA DI,[BP + 0xfe7e]
1018:6697  8cd0             MOV AX,SS
1018:6699  8ec0             MOV ES,AX
1018:669b  b9ffff           MOV CX,0xffff
1018:669e  33c0             XOR AX,AX
1018:66a0  f2ae             SCASB.REPNE ES:DI
1018:66a2  f7d1             NOT CX
1018:66a4  49               DEC CX
1018:66a5  49               DEC CX
1018:66a6  894efa           MOV word ptr [BP + -0x6],CX
1018:66a9  8946fc           MOV word ptr [BP + -0x4],AX
1018:66ac  8bf8             MOV DI,AX
LAB_1018_66ae:
1018:66ae  8d4530           LEA AX,[DI + 0x30]
1018:66b1  8b5efa           MOV BX,word ptr [BP + -0x6]
1018:66b4  8d8e7efe         LEA CX,[BP + 0xfe7e]
1018:66b8  03d9             ADD BX,CX
1018:66ba  8807             MOV byte ptr [BX],AL
1018:66bc  16               PUSH SS
1018:66bd  51               PUSH CX
1018:66be  6a00             PUSH 0x0
1018:66c0  9a5800f012       CALLF 0x12f0:0058
1018:66c5  8946fe           MOV word ptr [BP + -0x2],AX
1018:66c8  40               INC AX
1018:66c9  7417             JZ 0x1018:66e2
1018:66cb  ff76fe           PUSH word ptr [BP + -0x2]
1018:66ce  9a5400f012       CALLF 0x12f0:0054
1018:66d3  8d867efe         LEA AX,[BP + 0xfe7e]
1018:66d7  16               PUSH SS
1018:66d8  50               PUSH AX
1018:66d9  ff7608           PUSH word ptr [BP + 0x8]
1018:66dc  56               PUSH SI
1018:66dd  9a74051810       CALLF 0x1018:0574
LAB_1018_66e2:
1018:66e2  47               INC DI
1018:66e3  83ff09           CMP DI,0x9
1018:66e6  7ec6             JLE 0x1018:66ae
1018:66e8  8b7ef8           MOV DI,word ptr [BP + -0x8]
1018:66eb  e934fd           JMP 0x1018:6422
LAB_1018_66ee:
1018:66ee  8bf8             MOV DI,AX
1018:66f0  e98700           JMP 0x1018:677a
LAB_1018_66f4:
1018:66f4  8b5efc           MOV BX,word ptr [BP + -0x4]
1018:66f7  8bf3             MOV SI,BX
1018:66f9  c6827efe2e       MOV byte ptr [BP + SI + 0xfe7e],0x2e
1018:66fe  8d7701           LEA SI,[BX + 0x1]
LAB_1018_6701:
1018:6701  33ff             XOR DI,DI
1018:6703  803e827c2e       CMP byte ptr [0x7c82],0x2e
1018:6708  7503             JNZ 0x1018:670d
1018:670a  bf0100           MOV DI,0x1
LAB_1018_670d:
1018:670d  8a85827c         MOV AL,byte ptr [DI + 0x7c82]
1018:6711  88827efe         MOV byte ptr [BP + SI + 0xfe7e],AL
1018:6715  46               INC SI
1018:6716  47               INC DI
1018:6717  80bd827c00       CMP byte ptr [DI + 0x7c82],0x0
1018:671c  75ef             JNZ 0x1018:670d
1018:671e  16               PUSH SS
1018:671f  1f               POP DS
1018:6720  c746fe0000       MOV word ptr [BP + -0x2],0x0
1018:6725  8d867efe         LEA AX,[BP + 0xfe7e]
1018:6729  16               PUSH SS
1018:672a  50               PUSH AX
1018:672b  688200           PUSH 0x82
1018:672e  ff36d80b         PUSH word ptr [0xbd8]
1018:6732  6a01             PUSH 0x1
1018:6734  8d46d0           LEA AX,[BP + -0x30]
1018:6737  16               PUSH SS
1018:6738  50               PUSH AX
1018:6739  9a58250010       CALLF 0x1000:2558
1018:673e  8b7606           MOV SI,word ptr [BP + 0x6]
1018:6741  c45ed0           LES BX,[BP + -0x30]
1018:6744  268b7f02         MOV DI,word ptr ES:[BX + 0x2]
1018:6748  c45bd4           LES BX,[BP + DI + -0x2c]
1018:674b  26837f2aff       CMP word ptr ES:[BX + 0x2a],-0x1
1018:6750  7411             JZ 0x1018:6763
1018:6752  8d46d0           LEA AX,[BP + -0x30]
1018:6755  16               PUSH SS
1018:6756  50               PUSH AX
1018:6757  ff7608           PUSH word ptr [BP + 0x8]
1018:675a  56               PUSH SI
1018:675b  9adc2b1810       CALLF 0x1018:2bdc
1018:6760  8946fe           MOV word ptr [BP + -0x2],AX
LAB_1018_6763:
1018:6763  8d46d6           LEA AX,[BP + -0x2a]
1018:6766  16               PUSH SS
1018:6767  50               PUSH AX
1018:6768  9a52270010       CALLF 0x1000:2752
1018:676d  8d46d6           LEA AX,[BP + -0x2a]
1018:6770  16               PUSH SS
1018:6771  50               PUSH AX
1018:6772  9a22150010       CALLF 0x1000:1522
1018:6777  8b7efe           MOV DI,word ptr [BP + -0x2]
LAB_1018_677a:
1018:677a  0bff             OR DI,DI
1018:677c  7551             JNZ 0x1018:67cf
1018:677e  8e4608           MOV ES,word ptr [BP + 0x8]
1018:6781  662683bcb20000   CMP dword ptr ES:[SI + 0xb2],0x0
1018:6788  7445             JZ 0x1018:67cf
1018:678a  662683bcb60000   CMP dword ptr ES:[SI + 0xb6],0x0
1018:6791  743c             JZ 0x1018:67cf
1018:6793  6626ffb4b600     PUSH dword ptr ES:[SI + 0xb6]
1018:6799  6a01             PUSH 0x1
1018:679b  681810           PUSH 0x1018
1018:679e  68fc80           PUSH -0x7f04
1018:67a1  eb21             JMP 0x1018:67c4
LAB_1018_67a4:
1018:67a4  662683bcb20000   CMP dword ptr ES:[SI + 0xb2],0x0
1018:67ab  7422             JZ 0x1018:67cf
1018:67ad  662683bcb60000   CMP dword ptr ES:[SI + 0xb6],0x0
1018:67b4  7419             JZ 0x1018:67cf
1018:67b6  6626ffb4b600     PUSH dword ptr ES:[SI + 0xb6]
1018:67bc  6a01             PUSH 0x1
1018:67be  681810           PUSH 0x1018
1018:67c1  681881           PUSH -0x7ee8
LAB_1018_67c4:
1018:67c4  6626ffb4b200     PUSH dword ptr ES:[SI + 0xb2]
1018:67ca  9ac6aa1010       CALLF 0x1010:aac6
LAB_1018_67cf:
1018:67cf  8bc6             MOV AX,SI
1018:67d1  8b5608           MOV DX,word ptr [BP + 0x8]
1018:67d4  050800           ADD AX,0x8
1018:67d7  52               PUSH DX
1018:67d8  50               PUSH AX
1018:67d9  9a1c731010       CALLF 0x1010:731c
1018:67de  0bd0             OR DX,AX
1018:67e0  7428             JZ 0x1018:680a
1018:67e2  897ef8           MOV word ptr [BP + -0x8],DI
LAB_1018_67e5:
1018:67e5  8bc6             MOV AX,SI
1018:67e7  8b5608           MOV DX,word ptr [BP + 0x8]
1018:67ea  050800           ADD AX,0x8
1018:67ed  52               PUSH DX
1018:67ee  50               PUSH AX
1018:67ef  898672fe         MOV word ptr [BP + 0xfe72],AX
1018:67f3  899674fe         MOV word ptr [BP + 0xfe74],DX
1018:67f7  9a78771010       CALLF 0x1010:7778
1018:67fc  66ffb672fe       PUSH dword ptr [BP + 0xfe72]
1018:6801  9a1c731010       CALLF 0x1010:731c
1018:6806  0bd0             OR DX,AX
1018:6808  75db             JNZ 0x1018:67e5
LAB_1018_680a:
1018:680a  8bc6             MOV AX,SI
1018:680c  8b5608           MOV DX,word ptr [BP + 0x8]
1018:680f  051000           ADD AX,0x10
1018:6812  52               PUSH DX
1018:6813  50               PUSH AX
1018:6814  9a1c731010       CALLF 0x1010:731c
1018:6819  0bd0             OR DX,AX
1018:681b  7428             JZ 0x1018:6845
1018:681d  897ef8           MOV word ptr [BP + -0x8],DI
LAB_1018_6820:
1018:6820  8bc6             MOV AX,SI
1018:6822  8b5608           MOV DX,word ptr [BP + 0x8]
1018:6825  051000           ADD AX,0x10
1018:6828  52               PUSH DX
1018:6829  50               PUSH AX
1018:682a  89866efe         MOV word ptr [BP + 0xfe6e],AX
1018:682e  899670fe         MOV word ptr [BP + 0xfe70],DX
1018:6832  9a78771010       CALLF 0x1010:7778
1018:6837  66ffb66efe       PUSH dword ptr [BP + 0xfe6e]
1018:683c  9a1c731010       CALLF 0x1010:731c
1018:6841  0bd0             OR DX,AX
1018:6843  75db             JNZ 0x1018:6820
LAB_1018_6845:
1018:6845  8e4608           MOV ES,word ptr [BP + 0x8]
1018:6848  2683bcc40104     CMP word ptr ES:[SI + 0x1c4],0x4
1018:684e  7e06             JLE 0x1018:6856
1018:6850  b80100           MOV AX,0x1
1018:6853  eb03             JMP 0x1018:6858
LAB_1018_6856:
1018:6856  33c0             XOR AX,AX
LAB_1018_6858:
1018:6858  268984be00       MOV word ptr ES:[SI + 0xbe],AX
1018:685d  8bc7             MOV AX,DI
1018:685f  5e               POP SI
1018:6860  5f               POP DI
1018:6861  c9               LEAVE
1018:6862  ca0a00           RETF 0xa

; ==== take_CompileVepExpr ====
1018:6866  c8040000         ENTER 0x4,0x0
1018:686a  c746fe0000       MOV word ptr [BP + -0x2],0x0
1018:686f  f606ab2501       TEST byte ptr [0x25ab],0x1
1018:6874  7523             JNZ 0x1018:6899
1018:6876  800eab2501       OR byte ptr [0x25ab],0x1
1018:687b  666a00           PUSH 0x0
1018:687e  6a20             PUSH 0x20
1018:6880  682810           PUSH 0x1028
1018:6883  680c01           PUSH 0x10c
1018:6886  9ac4ac1010       CALLF 0x1010:acc4
1018:688b  681810           PUSH 0x1018
1018:688e  68f878           PUSH 0x78f8
1018:6891  9a2c3b0010       CALLF 0x1000:3b2c
1018:6896  83c404           ADD SP,0x4
LAB_1018_6899:
1018:6899  f606ab2502       TEST byte ptr [0x25ab],0x2
1018:689e  7523             JNZ 0x1018:68c3
1018:68a0  800eab2502       OR byte ptr [0x25ab],0x2
1018:68a5  666a00           PUSH 0x0
1018:68a8  6a20             PUSH 0x20
1018:68aa  682810           PUSH 0x1028
1018:68ad  681801           PUSH 0x118
1018:68b0  9ac4ac1010       CALLF 0x1010:acc4
1018:68b5  681810           PUSH 0x1018
1018:68b8  68ec78           PUSH 0x78ec
1018:68bb  9a2c3b0010       CALLF 0x1000:3b2c
1018:68c0  83c404           ADD SP,0x4
LAB_1018_68c3:
1018:68c3  f606ab2504       TEST byte ptr [0x25ab],0x4
1018:68c8  751e             JNZ 0x1018:68e8
1018:68ca  800eab2504       OR byte ptr [0x25ab],0x4
1018:68cf  682810           PUSH 0x1028
1018:68d2  682401           PUSH 0x124
1018:68d5  9aeeaa1010       CALLF 0x1010:aaee
1018:68da  681810           PUSH 0x1018
1018:68dd  68e078           PUSH 0x78e0
1018:68e0  9a2c3b0010       CALLF 0x1000:3b2c
1018:68e5  83c404           ADD SP,0x4
LAB_1018_68e8:
1018:68e8  f606ab2508       TEST byte ptr [0x25ab],0x8
1018:68ed  751e             JNZ 0x1018:690d
1018:68ef  800eab2508       OR byte ptr [0x25ab],0x8
1018:68f4  682810           PUSH 0x1028
1018:68f7  683001           PUSH 0x130
1018:68fa  9aeeaa1010       CALLF 0x1010:aaee
1018:68ff  681810           PUSH 0x1018
1018:6902  68d478           PUSH 0x78d4
1018:6905  9a2c3b0010       CALLF 0x1000:3b2c
1018:690a  83c404           ADD SP,0x4
LAB_1018_690d:
1018:690d  f606ab2510       TEST byte ptr [0x25ab],0x10
1018:6912  751e             JNZ 0x1018:6932
1018:6914  800eab2510       OR byte ptr [0x25ab],0x10
1018:6919  682810           PUSH 0x1028
1018:691c  683c01           PUSH 0x13c
1018:691f  9af8d11010       CALLF 0x1010:d1f8
1018:6924  681810           PUSH 0x1018
1018:6927  68c878           PUSH 0x78c8
1018:692a  9a2c3b0010       CALLF 0x1000:3b2c
1018:692f  83c404           ADD SP,0x4
LAB_1018_6932:
1018:6932  66ff760a         PUSH dword ptr [BP + 0xa]
1018:6936  682810           PUSH 0x1028
1018:6939  680c01           PUSH 0x10c
1018:693c  9a94b21010       CALLF 0x1010:b294
1018:6941  682810           PUSH 0x1028
1018:6944  680c01           PUSH 0x10c
1018:6947  8d46fe           LEA AX,[BP + -0x2]
1018:694a  16               PUSH SS
1018:694b  50               PUSH AX
1018:694c  682810           PUSH 0x1028
1018:694f  682401           PUSH 0x124
1018:6952  682810           PUSH 0x1028
1018:6955  681801           PUSH 0x118
1018:6958  682810           PUSH 0x1028
1018:695b  683001           PUSH 0x130
1018:695e  66ff7606         PUSH dword ptr [BP + 0x6]
1018:6962  9ac2e51010       CALLF 0x1010:e5c2
1018:6967  682810           PUSH 0x1028
1018:696a  683c01           PUSH 0x13c
1018:696d  9aded61010       CALLF 0x1010:d6de
1018:6972  682810           PUSH 0x1028
1018:6975  683c01           PUSH 0x13c
1018:6978  682810           PUSH 0x1028
1018:697b  681801           PUSH 0x118
1018:697e  6a00             PUSH 0x0
1018:6980  66ff7606         PUSH dword ptr [BP + 0x6]
1018:6984  9ac8281810       CALLF 0x1018:28c8
1018:6989  682810           PUSH 0x1028
1018:698c  683c01           PUSH 0x13c
1018:698f  682810           PUSH 0x1028
1018:6992  683c01           PUSH 0x13c
1018:6995  9a74d81010       CALLF 0x1010:d874
1018:699a  50               PUSH AX
1018:699b  682810           PUSH 0x1028
1018:699e  683c01           PUSH 0x13c
1018:69a1  9a82d81010       CALLF 0x1010:d882
1018:69a6  50               PUSH AX
1018:69a7  6a00             PUSH 0x0
1018:69a9  8d46fc           LEA AX,[BP + -0x4]
1018:69ac  16               PUSH SS
1018:69ad  50               PUSH AX
1018:69ae  66ff7606         PUSH dword ptr [BP + 0x6]
1018:69b2  9a623e1810       CALLF 0x1018:3e62
1018:69b7  8b46fc           MOV AX,word ptr [BP + -0x4]
1018:69ba  c9               LEAVE
1018:69bb  ca0800           RETF 0x8

; ==== vet_SaveGame ====
1018:69be  c8120000         ENTER 0x12,0x0
1018:69c2  57               PUSH DI
1018:69c3  56               PUSH SI
1018:69c4  8b760a           MOV SI,word ptr [BP + 0xa]
1018:69c7  c746fe0000       MOV word ptr [BP + -0x2],0x0
1018:69cc  8e460c           MOV ES,word ptr [BP + 0xc]
1018:69cf  26c41c           LES BX,ES:[SI]
1018:69d2  268b7f02         MOV DI,word ptr ES:[BX + 0x2]
1018:69d6  8bde             MOV BX,SI
1018:69d8  8e460c           MOV ES,word ptr [BP + 0xc]
1018:69db  26c45904         LES BX,ES:[BX + DI + 0x4]
1018:69df  26837f2aff       CMP word ptr ES:[BX + 0x2a],-0x1
1018:69e4  0f848f02         JZ 0x1018:6c77
1018:69e8  681810           PUSH 0x1018
1018:69eb  b83281           MOV AX,0x8132
1018:69ee  50               PUSH AX
1018:69ef  ba1810           MOV DX,0x1018
1018:69f2  8bf8             MOV DI,AX
1018:69f4  8ec2             MOV ES,DX
1018:69f6  b9ffff           MOV CX,0xffff
1018:69f9  33c0             XOR AX,AX
1018:69fb  f2ae             SCASB.REPNE ES:DI
1018:69fd  f7d1             NOT CX
1018:69ff  49               DEC CX
1018:6a00  51               PUSH CX
1018:6a01  ff760c           PUSH word ptr [BP + 0xc]
1018:6a04  56               PUSH SI
1018:6a05  9a461a0010       CALLF 0x1000:1a46
1018:6a0a  668b4606         MOV EAX,dword ptr [BP + 0x6]
1018:6a0e  05c401           ADD AX,0x1c4
1018:6a11  6650             PUSH EAX
1018:6a13  6a02             PUSH 0x2
1018:6a15  ff760c           PUSH word ptr [BP + 0xc]
1018:6a18  56               PUSH SI
1018:6a19  9a461a0010       CALLF 0x1000:1a46
1018:6a1e  c746fa0000       MOV word ptr [BP + -0x6],0x0
1018:6a23  baf61f           MOV DX,0x1ff6
1018:6a26  bf9620           MOV DI,0x2096
1018:6a29  8956fc           MOV word ptr [BP + -0x4],DX
1018:6a2c  8bf2             MOV SI,DX
LAB_1018_6a2e:
1018:6a2e  8b05             MOV AX,word ptr [DI]
1018:6a30  8946fe           MOV word ptr [BP + -0x2],AX
1018:6a33  8846ef           MOV byte ptr [BP + -0x11],AL
1018:6a36  8d46ef           LEA AX,[BP + -0x11]
1018:6a39  16               PUSH SS
1018:6a3a  50               PUSH AX
1018:6a3b  6a01             PUSH 0x1
1018:6a3d  66ff760a         PUSH dword ptr [BP + 0xa]
1018:6a41  9a461a0010       CALLF 0x1000:1a46
1018:6a46  1e               PUSH DS
1018:6a47  56               PUSH SI
1018:6a48  ff76fe           PUSH word ptr [BP + -0x2]
1018:6a4b  66ff760a         PUSH dword ptr [BP + 0xa]
1018:6a4f  9a461a0010       CALLF 0x1000:1a46
1018:6a54  83c620           ADD SI,0x20
1018:6a57  83c702           ADD DI,0x2
1018:6a5a  81ff9e20         CMP DI,0x209e
1018:6a5e  76ce             JBE 0x1018:6a2e
1018:6a60  8b7e0a           MOV DI,word ptr [BP + 0xa]
1018:6a63  8b7606           MOV SI,word ptr [BP + 0x6]
1018:6a66  8bc6             MOV AX,SI
1018:6a68  8b5608           MOV DX,word ptr [BP + 0x8]
1018:6a6b  05d201           ADD AX,0x1d2
1018:6a6e  52               PUSH DX
1018:6a6f  50               PUSH AX
1018:6a70  6a02             PUSH 0x2
1018:6a72  ff760c           PUSH word ptr [BP + 0xc]
1018:6a75  57               PUSH DI
1018:6a76  9a461a0010       CALLF 0x1000:1a46
1018:6a7b  8bc6             MOV AX,SI
1018:6a7d  8b5608           MOV DX,word ptr [BP + 0x8]
1018:6a80  05d401           ADD AX,0x1d4
1018:6a83  52               PUSH DX
1018:6a84  50               PUSH AX
1018:6a85  6a02             PUSH 0x2
1018:6a87  ff760c           PUSH word ptr [BP + 0xc]
1018:6a8a  57               PUSH DI
1018:6a8b  9a461a0010       CALLF 0x1000:1a46
1018:6a90  8bc6             MOV AX,SI
1018:6a92  8b5608           MOV DX,word ptr [BP + 0x8]
1018:6a95  05d601           ADD AX,0x1d6
1018:6a98  52               PUSH DX
1018:6a99  50               PUSH AX
1018:6a9a  6a02             PUSH 0x2
1018:6a9c  ff760c           PUSH word ptr [BP + 0xc]
1018:6a9f  57               PUSH DI
1018:6aa0  9a461a0010       CALLF 0x1000:1a46
1018:6aa5  8bc6             MOV AX,SI
1018:6aa7  8b5608           MOV DX,word ptr [BP + 0x8]
1018:6aaa  05d801           ADD AX,0x1d8
1018:6aad  52               PUSH DX
1018:6aae  50               PUSH AX
1018:6aaf  6a02             PUSH 0x2
1018:6ab1  ff760c           PUSH word ptr [BP + 0xc]
1018:6ab4  57               PUSH DI
1018:6ab5  9a461a0010       CALLF 0x1000:1a46
1018:6aba  8bc6             MOV AX,SI
1018:6abc  8b5608           MOV DX,word ptr [BP + 0x8]
1018:6abf  05dc01           ADD AX,0x1dc
1018:6ac2  52               PUSH DX
1018:6ac3  50               PUSH AX
1018:6ac4  6a02             PUSH 0x2
1018:6ac6  ff760c           PUSH word ptr [BP + 0xc]
1018:6ac9  57               PUSH DI
1018:6aca  9a461a0010       CALLF 0x1000:1a46
1018:6acf  ff760c           PUSH word ptr [BP + 0xc]
1018:6ad2  57               PUSH DI
1018:6ad3  6a01             PUSH 0x1
1018:6ad5  8bc6             MOV AX,SI
1018:6ad7  8b5608           MOV DX,word ptr [BP + 0x8]
1018:6ada  05de01           ADD AX,0x1de
1018:6add  52               PUSH DX
1018:6ade  50               PUSH AX
1018:6adf  9ac2b61010       CALLF 0x1010:b6c2
1018:6ae4  8bc6             MOV AX,SI
1018:6ae6  8b5608           MOV DX,word ptr [BP + 0x8]
1018:6ae9  05ea01           ADD AX,0x1ea
1018:6aec  52               PUSH DX
1018:6aed  50               PUSH AX
1018:6aee  6a02             PUSH 0x2
1018:6af0  ff760c           PUSH word ptr [BP + 0xc]
1018:6af3  57               PUSH DI
1018:6af4  9a461a0010       CALLF 0x1000:1a46
1018:6af9  8bc6             MOV AX,SI
1018:6afb  8b5608           MOV DX,word ptr [BP + 0x8]
1018:6afe  05ec01           ADD AX,0x1ec
1018:6b01  52               PUSH DX
1018:6b02  50               PUSH AX
1018:6b03  6a02             PUSH 0x2
1018:6b05  ff760c           PUSH word ptr [BP + 0xc]
1018:6b08  57               PUSH DI
1018:6b09  9a461a0010       CALLF 0x1000:1a46
1018:6b0e  8bc6             MOV AX,SI
1018:6b10  8b5608           MOV DX,word ptr [BP + 0x8]
1018:6b13  05ee01           ADD AX,0x1ee
1018:6b16  52               PUSH DX
1018:6b17  50               PUSH AX
1018:6b18  6a02             PUSH 0x2
1018:6b1a  ff760c           PUSH word ptr [BP + 0xc]
1018:6b1d  57               PUSH DI
1018:6b1e  9a461a0010       CALLF 0x1000:1a46
1018:6b23  662bc0           SUB EAX,EAX
1018:6b26  668946f8         MOV dword ptr [BP + -0x8],EAX
1018:6b2a  8d8ce802         LEA CX,[SI + 0x2e8]
1018:6b2e  8b5608           MOV DX,word ptr [BP + 0x8]
1018:6b31  8956fe           MOV word ptr [BP + -0x2],DX
1018:6b34  c746f01000       MOV word ptr [BP + -0x10],0x10
1018:6b39  8946f2           MOV word ptr [BP + -0xe],AX
1018:6b3c  c746f61000       MOV word ptr [BP + -0xa],0x10
1018:6b41  8946f4           MOV word ptr [BP + -0xc],AX
1018:6b44  f75ef6           NEG word ptr [BP + -0xa]
1018:6b47  f75ef6           NEG word ptr [BP + -0xa]
1018:6b4a  8356f4ff         ADC word ptr [BP + -0xc],-0x1
1018:6b4e  894efc           MOV word ptr [BP + -0x4],CX
1018:6b51  8bf1             MOV SI,CX
LAB_1018_6b53:
1018:6b53  ff76fe           PUSH word ptr [BP + -0x2]
1018:6b56  56               PUSH SI
1018:6b57  6a02             PUSH 0x2
1018:6b59  ff760c           PUSH word ptr [BP + 0xc]
1018:6b5c  57               PUSH DI
1018:6b5d  9a461a0010       CALLF 0x1000:1a46
1018:6b62  8d44c8           LEA AX,[SI + -0x38]
1018:6b65  ff76fe           PUSH word ptr [BP + -0x2]
1018:6b68  50               PUSH AX
1018:6b69  6a02             PUSH 0x2
1018:6b6b  ff760c           PUSH word ptr [BP + 0xc]
1018:6b6e  57               PUSH DI
1018:6b6f  9a461a0010       CALLF 0x1000:1a46
1018:6b74  83c602           ADD SI,0x2
1018:6b77  ff4ef6           DEC word ptr [BP + -0xa]
1018:6b7a  75d7             JNZ 0x1018:6b53
1018:6b7c  ff4ef4           DEC word ptr [BP + -0xc]
1018:6b7f  79d2             JNS 0x1018:6b53
1018:6b81  8b7606           MOV SI,word ptr [BP + 0x6]
1018:6b84  ff760c           PUSH word ptr [BP + 0xc]
1018:6b87  57               PUSH DI
1018:6b88  6a01             PUSH 0x1
1018:6b8a  8bc6             MOV AX,SI
1018:6b8c  8b5608           MOV DX,word ptr [BP + 0x8]
1018:6b8f  051800           ADD AX,0x18
1018:6b92  52               PUSH DX
1018:6b93  50               PUSH AX
1018:6b94  9ac2b61010       CALLF 0x1010:b6c2
1018:6b99  ff760c           PUSH word ptr [BP + 0xc]
1018:6b9c  57               PUSH DI
1018:6b9d  6a01             PUSH 0x1
1018:6b9f  8bc6             MOV AX,SI
1018:6ba1  8b5608           MOV DX,word ptr [BP + 0x8]
1018:6ba4  052400           ADD AX,0x24
1018:6ba7  52               PUSH DX
1018:6ba8  50               PUSH AX
1018:6ba9  9ac2b61010       CALLF 0x1010:b6c2
1018:6bae  ff760c           PUSH word ptr [BP + 0xc]
1018:6bb1  57               PUSH DI
1018:6bb2  8bc6             MOV AX,SI
1018:6bb4  8b5608           MOV DX,word ptr [BP + 0x8]
1018:6bb7  050803           ADD AX,0x308
1018:6bba  52               PUSH DX
1018:6bbb  50               PUSH AX
1018:6bbc  9a08d91010       CALLF 0x1010:d908
1018:6bc1  ff760c           PUSH word ptr [BP + 0xc]
1018:6bc4  57               PUSH DI
1018:6bc5  8bc6             MOV AX,SI
1018:6bc7  8b5608           MOV DX,word ptr [BP + 0x8]
1018:6bca  051603           ADD AX,0x316
1018:6bcd  52               PUSH DX
1018:6bce  50               PUSH AX
1018:6bcf  9a08d91010       CALLF 0x1010:d908
1018:6bd4  ff760c           PUSH word ptr [BP + 0xc]
1018:6bd7  57               PUSH DI
1018:6bd8  6a01             PUSH 0x1
1018:6bda  8bc6             MOV AX,SI
1018:6bdc  8b5608           MOV DX,word ptr [BP + 0x8]
1018:6bdf  054800           ADD AX,0x48
1018:6be2  52               PUSH DX
1018:6be3  50               PUSH AX
1018:6be4  9ac2b61010       CALLF 0x1010:b6c2
1018:6be9  ff760c           PUSH word ptr [BP + 0xc]
1018:6bec  57               PUSH DI
1018:6bed  6a01             PUSH 0x1
1018:6bef  8bc6             MOV AX,SI
1018:6bf1  8b5608           MOV DX,word ptr [BP + 0x8]
1018:6bf4  055400           ADD AX,0x54
1018:6bf7  52               PUSH DX
1018:6bf8  50               PUSH AX
1018:6bf9  9ac2b61010       CALLF 0x1010:b6c2
1018:6bfe  ff760c           PUSH word ptr [BP + 0xc]
1018:6c01  57               PUSH DI
1018:6c02  6a01             PUSH 0x1
1018:6c04  8bc6             MOV AX,SI
1018:6c06  8b5608           MOV DX,word ptr [BP + 0x8]
1018:6c09  056000           ADD AX,0x60
1018:6c0c  52               PUSH DX
1018:6c0d  50               PUSH AX
1018:6c0e  9ac2b61010       CALLF 0x1010:b6c2
1018:6c13  ff760c           PUSH word ptr [BP + 0xc]
1018:6c16  57               PUSH DI
1018:6c17  6a01             PUSH 0x1
1018:6c19  8bc6             MOV AX,SI
1018:6c1b  8b5608           MOV DX,word ptr [BP + 0x8]
1018:6c1e  056c00           ADD AX,0x6c
1018:6c21  52               PUSH DX
1018:6c22  50               PUSH AX
1018:6c23  9ac2b61010       CALLF 0x1010:b6c2
1018:6c28  8bc6             MOV AX,SI
1018:6c2a  8b5608           MOV DX,word ptr [BP + 0x8]
1018:6c2d  057800           ADD AX,0x78
1018:6c30  52               PUSH DX
1018:6c31  50               PUSH AX
1018:6c32  6a02             PUSH 0x2
1018:6c34  ff760c           PUSH word ptr [BP + 0xc]
1018:6c37  57               PUSH DI
1018:6c38  9a461a0010       CALLF 0x1000:1a46
1018:6c3d  8bc6             MOV AX,SI
1018:6c3f  8b5608           MOV DX,word ptr [BP + 0x8]
1018:6c42  057a00           ADD AX,0x7a
1018:6c45  52               PUSH DX
1018:6c46  50               PUSH AX
1018:6c47  6a02             PUSH 0x2
1018:6c49  ff760c           PUSH word ptr [BP + 0xc]
1018:6c4c  57               PUSH DI
1018:6c4d  9a461a0010       CALLF 0x1000:1a46
1018:6c52  8bc6             MOV AX,SI
1018:6c54  8b5608           MOV DX,word ptr [BP + 0x8]
1018:6c57  05e602           ADD AX,0x2e6
1018:6c5a  52               PUSH DX
1018:6c5b  50               PUSH AX
1018:6c5c  6a02             PUSH 0x2
1018:6c5e  ff760c           PUSH word ptr [BP + 0xc]
1018:6c61  57               PUSH DI
1018:6c62  9a461a0010       CALLF 0x1000:1a46
1018:6c67  ff760c           PUSH word ptr [BP + 0xc]
1018:6c6a  57               PUSH DI
1018:6c6b  ff7608           PUSH word ptr [BP + 0x8]
1018:6c6e  56               PUSH SI
1018:6c6f  9a806c1810       CALLF 0x1018:6c80
1018:6c74  8946fe           MOV word ptr [BP + -0x2],AX
LAB_1018_6c77:
1018:6c77  8b46fe           MOV AX,word ptr [BP + -0x2]
1018:6c7a  5e               POP SI
1018:6c7b  5f               POP DI
1018:6c7c  c9               LEAVE
1018:6c7d  ca0800           RETF 0x8

; ==== vet_SaveVariables ====
1018:6c80  c80a0000         ENTER 0xa,0x0
1018:6c84  57               PUSH DI
1018:6c85  56               PUSH SI
1018:6c86  8b760a           MOV SI,word ptr [BP + 0xa]
1018:6c89  8b7e06           MOV DI,word ptr [BP + 0x6]
1018:6c8c  66c746fa00000000 MOV dword ptr [BP + -0x6],0x0
1018:6c94  8bc7             MOV AX,DI
1018:6c96  8b5608           MOV DX,word ptr [BP + 0x8]
1018:6c99  05e202           ADD AX,0x2e2
1018:6c9c  52               PUSH DX
1018:6c9d  50               PUSH AX
1018:6c9e  6a02             PUSH 0x2
1018:6ca0  ff760c           PUSH word ptr [BP + 0xc]
1018:6ca3  56               PUSH SI
1018:6ca4  9a461a0010       CALLF 0x1000:1a46
1018:6ca9  8bc7             MOV AX,DI
1018:6cab  8b5608           MOV DX,word ptr [BP + 0x8]
1018:6cae  05e402           ADD AX,0x2e4
1018:6cb1  52               PUSH DX
1018:6cb2  50               PUSH AX
1018:6cb3  6a02             PUSH 0x2
1018:6cb5  ff760c           PUSH word ptr [BP + 0xc]
1018:6cb8  56               PUSH SI
1018:6cb9  9a461a0010       CALLF 0x1000:1a46
1018:6cbe  8e4608           MOV ES,word ptr [BP + 0x8]
1018:6cc1  662683bdde0200   CMP dword ptr ES:[DI + 0x2de],0x0
1018:6cc8  0f846e01         JZ 0x1018:6e3a
1018:6ccc  8e5e08           MOV DS,word ptr [BP + 0x8]
1018:6ccf  83bde20200       CMP word ptr [DI + 0x2e2],0x0
1018:6cd4  7e40             JLE 0x1018:6d16
1018:6cd6  33d2             XOR DX,DX
1018:6cd8  8956fe           MOV word ptr [BP + -0x2],DX
1018:6cdb  8bf2             MOV SI,DX
1018:6cdd  8b4efc           MOV CX,word ptr [BP + -0x4]
LAB_1018_6ce0:
1018:6ce0  c49dde02         LES BX,[DI + 0x2de]
1018:6ce4  66268b00         MOV EAX,dword ptr ES:[BX + SI]
1018:6ce8  668946f6         MOV dword ptr [BP + -0xa],EAX
1018:6cec  660bc0           OR EAX,EAX
1018:6cef  741b             JZ 0x1018:6d0c
1018:6cf1  c45ef6           LES BX,[BP + -0xa]
1018:6cf4  26837f0600       CMP word ptr ES:[BX + 0x6],0x0
1018:6cf9  750e             JNZ 0x1018:6d09
1018:6cfb  26837f0800       CMP word ptr ES:[BX + 0x8],0x0
1018:6d00  7507             JNZ 0x1018:6d09
1018:6d02  26837f0a00       CMP word ptr ES:[BX + 0xa],0x0
1018:6d07  7403             JZ 0x1018:6d0c
LAB_1018_6d09:
1018:6d09  ff46fa           INC word ptr [BP + -0x6]
LAB_1018_6d0c:
1018:6d0c  83c604           ADD SI,0x4
1018:6d0f  41               INC CX
1018:6d10  398de202         CMP word ptr [DI + 0x2e2],CX
1018:6d14  7fca             JG 0x1018:6ce0
LAB_1018_6d16:
1018:6d16  16               PUSH SS
1018:6d17  1f               POP DS
1018:6d18  c746fc0000       MOV word ptr [BP + -0x4],0x0
1018:6d1d  8d46fa           LEA AX,[BP + -0x6]
1018:6d20  16               PUSH SS
1018:6d21  50               PUSH AX
1018:6d22  6a02             PUSH 0x2
1018:6d24  66ff760a         PUSH dword ptr [BP + 0xa]
1018:6d28  9a461a0010       CALLF 0x1000:1a46
1018:6d2d  8e5e08           MOV DS,word ptr [BP + 0x8]
1018:6d30  83bde20200       CMP word ptr [DI + 0x2e2],0x0
1018:6d35  0f8ef300         JLE 0x1018:6e2c
1018:6d39  33f6             XOR SI,SI
LAB_1018_6d3b:
1018:6d3b  c49dde02         LES BX,[DI + 0x2de]
1018:6d3f  66268b00         MOV EAX,dword ptr ES:[BX + SI]
1018:6d43  668946f6         MOV dword ptr [BP + -0xa],EAX
1018:6d47  660bc0           OR EAX,EAX
1018:6d4a  0f84e200         JZ 0x1018:6e30
1018:6d4e  c45ef6           LES BX,[BP + -0xa]
1018:6d51  26837f0600       CMP word ptr ES:[BX + 0x6],0x0
1018:6d56  7510             JNZ 0x1018:6d68
1018:6d58  26837f0800       CMP word ptr ES:[BX + 0x8],0x0
1018:6d5d  7509             JNZ 0x1018:6d68
1018:6d5f  26837f0a00       CMP word ptr ES:[BX + 0xa],0x0
1018:6d64  0f84c800         JZ 0x1018:6e30
LAB_1018_6d68:
1018:6d68  16               PUSH SS
1018:6d69  1f               POP DS
1018:6d6a  66ff760a         PUSH dword ptr [BP + 0xa]
1018:6d6e  6a01             PUSH 0x1
1018:6d70  6626ff37         PUSH dword ptr ES:[BX]
1018:6d74  9ac2b61010       CALLF 0x1010:b6c2
1018:6d79  8e4608           MOV ES,word ptr [BP + 0x8]
1018:6d7c  26c49dde02       LES BX,ES:[DI + 0x2de]
1018:6d81  66268b00         MOV EAX,dword ptr ES:[BX + SI]
1018:6d85  050600           ADD AX,0x6
1018:6d88  6650             PUSH EAX
1018:6d8a  6a02             PUSH 0x2
1018:6d8c  66ff760a         PUSH dword ptr [BP + 0xa]
1018:6d90  9a461a0010       CALLF 0x1000:1a46
1018:6d95  8e4608           MOV ES,word ptr [BP + 0x8]
1018:6d98  26c49dde02       LES BX,ES:[DI + 0x2de]
1018:6d9d  66268b00         MOV EAX,dword ptr ES:[BX + SI]
1018:6da1  050800           ADD AX,0x8
1018:6da4  6650             PUSH EAX
1018:6da6  6a02             PUSH 0x2
1018:6da8  66ff760a         PUSH dword ptr [BP + 0xa]
1018:6dac  9a461a0010       CALLF 0x1000:1a46
1018:6db1  8e4608           MOV ES,word ptr [BP + 0x8]
1018:6db4  26c49dde02       LES BX,ES:[DI + 0x2de]
1018:6db9  66268b00         MOV EAX,dword ptr ES:[BX + SI]
1018:6dbd  050a00           ADD AX,0xa
1018:6dc0  6650             PUSH EAX
1018:6dc2  6a02             PUSH 0x2
1018:6dc4  66ff760a         PUSH dword ptr [BP + 0xa]
1018:6dc8  9a461a0010       CALLF 0x1000:1a46
1018:6dcd  8e4608           MOV ES,word ptr [BP + 0x8]
1018:6dd0  26c49dde02       LES BX,ES:[DI + 0x2de]
1018:6dd5  66268b00         MOV EAX,dword ptr ES:[BX + SI]
1018:6dd9  050400           ADD AX,0x4
1018:6ddc  6650             PUSH EAX
1018:6dde  6a02             PUSH 0x2
1018:6de0  66ff760a         PUSH dword ptr [BP + 0xa]
1018:6de4  9a461a0010       CALLF 0x1000:1a46
1018:6de9  8e4608           MOV ES,word ptr [BP + 0x8]
1018:6dec  26c49dde02       LES BX,ES:[DI + 0x2de]
1018:6df1  26c418           LES BX,ES:[BX + SI]
1018:6df4  895ef6           MOV word ptr [BP + -0xa],BX
1018:6df7  8c46f8           MOV word ptr [BP + -0x8],ES
1018:6dfa  26837f0a00       CMP word ptr ES:[BX + 0xa],0x0
1018:6dff  7e15             JLE 0x1018:6e16
1018:6e01  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1018:6e06  268b470a         MOV AX,word ptr ES:[BX + 0xa]
1018:6e0a  03c0             ADD AX,AX
1018:6e0c  50               PUSH AX
1018:6e0d  66ff760a         PUSH dword ptr [BP + 0xa]
1018:6e11  9a461a0010       CALLF 0x1000:1a46
LAB_1018_6e16:
1018:6e16  83c604           ADD SI,0x4
1018:6e19  ff46fc           INC word ptr [BP + -0x4]
1018:6e1c  8b46fc           MOV AX,word ptr [BP + -0x4]
1018:6e1f  8e4608           MOV ES,word ptr [BP + 0x8]
1018:6e22  263985e202       CMP word ptr ES:[DI + 0x2e2],AX
1018:6e27  7f0b             JG 0x1018:6e34
1018:6e29  eb0f             JMP 0x1018:6e3a
LAB_1018_6e2c:
1018:6e2c  16               PUSH SS
1018:6e2d  1f               POP DS
1018:6e2e  eb0a             JMP 0x1018:6e3a
LAB_1018_6e30:
1018:6e30  16               PUSH SS
1018:6e31  1f               POP DS
1018:6e32  ebe2             JMP 0x1018:6e16
LAB_1018_6e34:
1018:6e34  8e5e08           MOV DS,word ptr [BP + 0x8]
1018:6e37  e901ff           JMP 0x1018:6d3b
LAB_1018_6e3a:
1018:6e3a  b80100           MOV AX,0x1
1018:6e3d  5e               POP SI
1018:6e3e  5f               POP DI
1018:6e3f  c9               LEAVE
1018:6e40  ca0800           RETF 0x8

; ==== vet_LoadState ====
1018:6e44  c8280000         ENTER 0x28,0x0
1018:6e48  57               PUSH DI
1018:6e49  56               PUSH SI
1018:6e4a  c746fa0000       MOV word ptr [BP + -0x6],0x0
1018:6e4f  b81810           MOV AX,0x1018
1018:6e52  1e               PUSH DS
1018:6e53  8d7ee0           LEA DI,[BP + -0x20]
1018:6e56  be4081           MOV SI,0x8140
1018:6e59  16               PUSH SS
1018:6e5a  07               POP ES
1018:6e5b  8ed8             MOV DS,AX
1018:6e5d  66b903000000     MOV ECX,0x3
1018:6e63  f366a5           MOVSD.REP ES:DI,SI
1018:6e66  a5               MOVSW ES:DI,SI
1018:6e67  a4               MOVSB ES:DI,SI
1018:6e68  1f               POP DS
1018:6e69  c45e0a           LES BX,[BP + 0xa]
1018:6e6c  26c41f           LES BX,ES:[BX]
1018:6e6f  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1018:6e73  c45e0a           LES BX,[BP + 0xa]
1018:6e76  26c45804         LES BX,ES:[BX + SI + 0x4]
1018:6e7a  26837f2aff       CMP word ptr ES:[BX + 0x2a],-0x1
1018:6e7f  0f840606         JZ 0x1018:7489
1018:6e83  8d46e0           LEA AX,[BP + -0x20]
1018:6e86  16               PUSH SS
1018:6e87  50               PUSH AX
1018:6e88  b83281           MOV AX,0x8132
1018:6e8b  ba1810           MOV DX,0x1018
1018:6e8e  8bd8             MOV BX,AX
1018:6e90  8bf8             MOV DI,AX
1018:6e92  8ec2             MOV ES,DX
1018:6e94  b9ffff           MOV CX,0xffff
1018:6e97  33c0             XOR AX,AX
1018:6e99  f2ae             SCASB.REPNE ES:DI
1018:6e9b  f7d1             NOT CX
1018:6e9d  49               DEC CX
1018:6e9e  51               PUSH CX
1018:6e9f  66ff760a         PUSH dword ptr [BP + 0xa]
1018:6ea3  8bf2             MOV SI,DX
1018:6ea5  8bfb             MOV DI,BX
1018:6ea7  9a04180010       CALLF 0x1000:1804
1018:6eac  8bce             MOV CX,SI
1018:6eae  8d76e0           LEA SI,[BP + -0x20]
1018:6eb1  8ec1             MOV ES,CX
1018:6eb3  b9ffff           MOV CX,0xffff
1018:6eb6  33c0             XOR AX,AX
1018:6eb8  f2ae             SCASB.REPNE ES:DI
1018:6eba  f7d1             NOT CX
1018:6ebc  2bf9             SUB DI,CX
1018:6ebe  f3a6             CMPSB.REPE ES:DI,SI
1018:6ec0  7405             JZ 0x1018:6ec7
1018:6ec2  1bc0             SBB AX,AX
1018:6ec4  1dffff           SBB AX,0xffff
LAB_1018_6ec7:
1018:6ec7  0bc0             OR AX,AX
1018:6ec9  741f             JZ 0x1018:6eea
1018:6ecb  6a00             PUSH 0x0
1018:6ecd  681810           PUSH 0x1018
1018:6ed0  685081           PUSH -0x7eb0
LAB_1018_6ed3:
1018:6ed3  680810           PUSH 0x1008
1018:6ed6  680636           PUSH 0x3606
1018:6ed9  680020           PUSH 0x2000
1018:6edc  9aec00f012       CALLF 0x12f0:00ec
1018:6ee1  33c0             XOR AX,AX
1018:6ee3  5e               POP SI
1018:6ee4  5f               POP DI
1018:6ee5  c9               LEAVE
1018:6ee6  ca0800           RETF 0x8
LAB_1018_6eea:
1018:6eea  8b7e06           MOV DI,word ptr [BP + 0x6]
1018:6eed  8bc7             MOV AX,DI
1018:6eef  8b5608           MOV DX,word ptr [BP + 0x8]
1018:6ef2  05c401           ADD AX,0x1c4
1018:6ef5  52               PUSH DX
1018:6ef6  50               PUSH AX
1018:6ef7  6a02             PUSH 0x2
1018:6ef9  66ff760a         PUSH dword ptr [BP + 0xa]
1018:6efd  8946dc           MOV word ptr [BP + -0x24],AX
1018:6f00  8956de           MOV word ptr [BP + -0x22],DX
1018:6f03  9a04180010       CALLF 0x1000:1804
1018:6f08  c45edc           LES BX,[BP + -0x24]
1018:6f0b  26833f04         CMP word ptr ES:[BX],0x4
1018:6f0f  7d4d             JGE 0x1018:6f5e
1018:6f11  6a00             PUSH 0x0
1018:6f13  681810           PUSH 0x1018
1018:6f16  685081           PUSH -0x7eb0
1018:6f19  680810           PUSH 0x1008
1018:6f1c  680636           PUSH 0x3606
1018:6f1f  680020           PUSH 0x2000
1018:6f22  9aec00f012       CALLF 0x12f0:00ec
1018:6f27  8e4608           MOV ES,word ptr [BP + 0x8]
1018:6f2a  662683bdb20000   CMP dword ptr ES:[DI + 0xb2],0x0
1018:6f31  7422             JZ 0x1018:6f55
1018:6f33  662683bdb60000   CMP dword ptr ES:[DI + 0xb6],0x0
1018:6f3a  7419             JZ 0x1018:6f55
1018:6f3c  6626ffb5b600     PUSH dword ptr ES:[DI + 0xb6]
1018:6f42  6a14             PUSH 0x14
1018:6f44  681810           PUSH 0x1018
1018:6f47  686c81           PUSH -0x7e94
1018:6f4a  6626ffb5b200     PUSH dword ptr ES:[DI + 0xb2]
1018:6f50  9ac6aa1010       CALLF 0x1010:aac6
LAB_1018_6f55:
1018:6f55  c746fa0000       MOV word ptr [BP + -0x6],0x0
1018:6f5a  e92c05           JMP 0x1018:7489
LAB_1018_6f5e:
1018:6f5e  33f6             XOR SI,SI
1018:6f60  c746fe9620       MOV word ptr [BP + -0x2],0x2096
LAB_1018_6f65:
1018:6f65  8d46ef           LEA AX,[BP + -0x11]
1018:6f68  16               PUSH SS
1018:6f69  50               PUSH AX
1018:6f6a  6a01             PUSH 0x1
1018:6f6c  66ff760a         PUSH dword ptr [BP + 0xa]
1018:6f70  9a04180010       CALLF 0x1000:1804
1018:6f75  8a46ef           MOV AL,byte ptr [BP + -0x11]
1018:6f78  2ae4             SUB AH,AH
1018:6f7a  8bf8             MOV DI,AX
1018:6f7c  83ff1f           CMP DI,0x1f
1018:6f7f  0f8f3703         JG 0x1018:72ba
1018:6f83  8b5efe           MOV BX,word ptr [BP + -0x2]
1018:6f86  8bc6             MOV AX,SI
1018:6f88  893f             MOV word ptr [BX],DI
1018:6f8a  05f61f           ADD AX,0x1ff6
1018:6f8d  1e               PUSH DS
1018:6f8e  50               PUSH AX
1018:6f8f  57               PUSH DI
1018:6f90  66ff760a         PUSH dword ptr [BP + 0xa]
1018:6f94  9a04180010       CALLF 0x1000:1804
1018:6f99  03fe             ADD DI,SI
1018:6f9b  83c620           ADD SI,0x20
1018:6f9e  c685f61f00       MOV byte ptr [DI + 0x1ff6],0x0
1018:6fa3  8346fe02         ADD word ptr [BP + -0x2],0x2
1018:6fa7  817efe9e20       CMP word ptr [BP + -0x2],0x209e
1018:6fac  76b7             JBE 0x1018:6f65
1018:6fae  c746fe0000       MOV word ptr [BP + -0x2],0x0
1018:6fb3  8b7e06           MOV DI,word ptr [BP + 0x6]
1018:6fb6  8e4608           MOV ES,word ptr [BP + 0x8]
1018:6fb9  2683bde20200     CMP word ptr ES:[DI + 0x2e2],0x0
1018:6fbf  7e7e             JLE 0x1018:703f
1018:6fc1  33f6             XOR SI,SI
LAB_1018_6fc3:
1018:6fc3  26c49dde02       LES BX,ES:[DI + 0x2de]
1018:6fc8  26c418           LES BX,ES:[BX + SI]
1018:6fcb  26c747060000     MOV word ptr ES:[BX + 0x6],0x0
1018:6fd1  8e4608           MOV ES,word ptr [BP + 0x8]
1018:6fd4  26c49dde02       LES BX,ES:[DI + 0x2de]
1018:6fd9  26c418           LES BX,ES:[BX + SI]
1018:6fdc  26c747080000     MOV word ptr ES:[BX + 0x8],0x0
1018:6fe2  8e4608           MOV ES,word ptr [BP + 0x8]
1018:6fe5  26c49dde02       LES BX,ES:[DI + 0x2de]
1018:6fea  26c418           LES BX,ES:[BX + SI]
1018:6fed  26c7470a0000     MOV word ptr ES:[BX + 0xa],0x0
1018:6ff3  8e4608           MOV ES,word ptr [BP + 0x8]
1018:6ff6  26c49dde02       LES BX,ES:[DI + 0x2de]
1018:6ffb  26c418           LES BX,ES:[BX + SI]
1018:6ffe  66268b4720       MOV EAX,dword ptr ES:[BX + 0x20]
1018:7003  668946d8         MOV dword ptr [BP + -0x28],EAX
1018:7007  660bc0           OR EAX,EAX
1018:700a  7420             JZ 0x1018:702c
1018:700c  ff76da           PUSH word ptr [BP + -0x26]
1018:700f  50               PUSH AX
1018:7010  9aa4830010       CALLF 0x1000:83a4
1018:7015  83c404           ADD SP,0x4
1018:7018  8e4608           MOV ES,word ptr [BP + 0x8]
1018:701b  26c49dde02       LES BX,ES:[DI + 0x2de]
1018:7020  26c418           LES BX,ES:[BX + SI]
1018:7023  6626c7472000000000 MOV dword ptr ES:[BX + 0x20],0x0
LAB_1018_702c:
1018:702c  83c604           ADD SI,0x4
1018:702f  ff46fe           INC word ptr [BP + -0x2]
1018:7032  8b46fe           MOV AX,word ptr [BP + -0x2]
1018:7035  8e4608           MOV ES,word ptr [BP + 0x8]
1018:7038  263985e202       CMP word ptr ES:[DI + 0x2e2],AX
1018:703d  7f84             JG 0x1018:6fc3
LAB_1018_703f:
1018:703f  8b760a           MOV SI,word ptr [BP + 0xa]
1018:7042  8d85d201         LEA AX,[DI + 0x1d2]
1018:7046  06               PUSH ES
1018:7047  50               PUSH AX
1018:7048  6a02             PUSH 0x2
1018:704a  ff760c           PUSH word ptr [BP + 0xc]
1018:704d  56               PUSH SI
1018:704e  9a04180010       CALLF 0x1000:1804
1018:7053  8bc7             MOV AX,DI
1018:7055  8b5608           MOV DX,word ptr [BP + 0x8]
1018:7058  05d401           ADD AX,0x1d4
1018:705b  52               PUSH DX
1018:705c  50               PUSH AX
1018:705d  6a02             PUSH 0x2
1018:705f  ff760c           PUSH word ptr [BP + 0xc]
1018:7062  56               PUSH SI
1018:7063  9a04180010       CALLF 0x1000:1804
1018:7068  8bc7             MOV AX,DI
1018:706a  8b5608           MOV DX,word ptr [BP + 0x8]
1018:706d  05d601           ADD AX,0x1d6
1018:7070  52               PUSH DX
1018:7071  50               PUSH AX
1018:7072  6a02             PUSH 0x2
1018:7074  ff760c           PUSH word ptr [BP + 0xc]
1018:7077  56               PUSH SI
1018:7078  9a04180010       CALLF 0x1000:1804
1018:707d  8bc7             MOV AX,DI
1018:707f  8b5608           MOV DX,word ptr [BP + 0x8]
1018:7082  05d801           ADD AX,0x1d8
1018:7085  52               PUSH DX
1018:7086  50               PUSH AX
1018:7087  6a02             PUSH 0x2
1018:7089  ff760c           PUSH word ptr [BP + 0xc]
1018:708c  56               PUSH SI
1018:708d  9a04180010       CALLF 0x1000:1804
1018:7092  8bc7             MOV AX,DI
1018:7094  8b5608           MOV DX,word ptr [BP + 0x8]
1018:7097  05dc01           ADD AX,0x1dc
1018:709a  52               PUSH DX
1018:709b  50               PUSH AX
1018:709c  6a02             PUSH 0x2
1018:709e  ff760c           PUSH word ptr [BP + 0xc]
1018:70a1  56               PUSH SI
1018:70a2  9a04180010       CALLF 0x1000:1804
1018:70a7  ff760c           PUSH word ptr [BP + 0xc]
1018:70aa  56               PUSH SI
1018:70ab  8bc7             MOV AX,DI
1018:70ad  8b5608           MOV DX,word ptr [BP + 0x8]
1018:70b0  05de01           ADD AX,0x1de
1018:70b3  52               PUSH DX
1018:70b4  50               PUSH AX
1018:70b5  9a1eb71010       CALLF 0x1010:b71e
1018:70ba  8bc7             MOV AX,DI
1018:70bc  8b5608           MOV DX,word ptr [BP + 0x8]
1018:70bf  05ea01           ADD AX,0x1ea
1018:70c2  52               PUSH DX
1018:70c3  50               PUSH AX
1018:70c4  6a02             PUSH 0x2
1018:70c6  ff760c           PUSH word ptr [BP + 0xc]
1018:70c9  56               PUSH SI
1018:70ca  9a04180010       CALLF 0x1000:1804
1018:70cf  8bc7             MOV AX,DI
1018:70d1  8b5608           MOV DX,word ptr [BP + 0x8]
1018:70d4  05ec01           ADD AX,0x1ec
1018:70d7  52               PUSH DX
1018:70d8  50               PUSH AX
1018:70d9  6a02             PUSH 0x2
1018:70db  ff760c           PUSH word ptr [BP + 0xc]
1018:70de  56               PUSH SI
1018:70df  9a04180010       CALLF 0x1000:1804
1018:70e4  8bc7             MOV AX,DI
1018:70e6  8b5608           MOV DX,word ptr [BP + 0x8]
1018:70e9  05ee01           ADD AX,0x1ee
1018:70ec  52               PUSH DX
1018:70ed  50               PUSH AX
1018:70ee  6a02             PUSH 0x2
1018:70f0  ff760c           PUSH word ptr [BP + 0xc]
1018:70f3  56               PUSH SI
1018:70f4  9a04180010       CALLF 0x1000:1804
1018:70f9  662bc0           SUB EAX,EAX
1018:70fc  668946f8         MOV dword ptr [BP + -0x8],EAX
1018:7100  8d8de802         LEA CX,[DI + 0x2e8]
1018:7104  8b5608           MOV DX,word ptr [BP + 0x8]
1018:7107  8956fe           MOV word ptr [BP + -0x2],DX
1018:710a  c746f01000       MOV word ptr [BP + -0x10],0x10
1018:710f  8946f2           MOV word ptr [BP + -0xe],AX
1018:7112  c746f61000       MOV word ptr [BP + -0xa],0x10
1018:7117  8946f4           MOV word ptr [BP + -0xc],AX
1018:711a  f75ef6           NEG word ptr [BP + -0xa]
1018:711d  f75ef6           NEG word ptr [BP + -0xa]
1018:7120  8356f4ff         ADC word ptr [BP + -0xc],-0x1
1018:7124  894efc           MOV word ptr [BP + -0x4],CX
1018:7127  8bf1             MOV SI,CX
1018:7129  8b7e0a           MOV DI,word ptr [BP + 0xa]
LAB_1018_712c:
1018:712c  ff76fe           PUSH word ptr [BP + -0x2]
1018:712f  56               PUSH SI
1018:7130  6a02             PUSH 0x2
1018:7132  ff760c           PUSH word ptr [BP + 0xc]
1018:7135  57               PUSH DI
1018:7136  9a04180010       CALLF 0x1000:1804
1018:713b  8d44c8           LEA AX,[SI + -0x38]
1018:713e  ff76fe           PUSH word ptr [BP + -0x2]
1018:7141  50               PUSH AX
1018:7142  6a02             PUSH 0x2
1018:7144  ff760c           PUSH word ptr [BP + 0xc]
1018:7147  57               PUSH DI
1018:7148  9a04180010       CALLF 0x1000:1804
1018:714d  83c602           ADD SI,0x2
1018:7150  ff4ef6           DEC word ptr [BP + -0xa]
1018:7153  75d7             JNZ 0x1018:712c
1018:7155  ff4ef4           DEC word ptr [BP + -0xc]
1018:7158  79d2             JNS 0x1018:712c
1018:715a  8b7e06           MOV DI,word ptr [BP + 0x6]
1018:715d  66ff760a         PUSH dword ptr [BP + 0xa]
1018:7161  8bc7             MOV AX,DI
1018:7163  8b5608           MOV DX,word ptr [BP + 0x8]
1018:7166  051800           ADD AX,0x18
1018:7169  52               PUSH DX
1018:716a  50               PUSH AX
1018:716b  9a1eb71010       CALLF 0x1010:b71e
1018:7170  66ff760a         PUSH dword ptr [BP + 0xa]
1018:7174  8bc7             MOV AX,DI
1018:7176  8b5608           MOV DX,word ptr [BP + 0x8]
1018:7179  052400           ADD AX,0x24
1018:717c  52               PUSH DX
1018:717d  50               PUSH AX
1018:717e  9a1eb71010       CALLF 0x1010:b71e
1018:7183  66ff760a         PUSH dword ptr [BP + 0xa]
1018:7187  8bc7             MOV AX,DI
1018:7189  8b5608           MOV DX,word ptr [BP + 0x8]
1018:718c  050803           ADD AX,0x308
1018:718f  52               PUSH DX
1018:7190  50               PUSH AX
1018:7191  9a5ad91010       CALLF 0x1010:d95a
1018:7196  66ff760a         PUSH dword ptr [BP + 0xa]
1018:719a  8bc7             MOV AX,DI
1018:719c  8b5608           MOV DX,word ptr [BP + 0x8]
1018:719f  051603           ADD AX,0x316
1018:71a2  52               PUSH DX
1018:71a3  50               PUSH AX
1018:71a4  9a5ad91010       CALLF 0x1010:d95a
1018:71a9  66ff760a         PUSH dword ptr [BP + 0xa]
1018:71ad  8bc7             MOV AX,DI
1018:71af  8b5608           MOV DX,word ptr [BP + 0x8]
1018:71b2  054800           ADD AX,0x48
1018:71b5  52               PUSH DX
1018:71b6  50               PUSH AX
1018:71b7  9a1eb71010       CALLF 0x1010:b71e
1018:71bc  66ff760a         PUSH dword ptr [BP + 0xa]
1018:71c0  8bc7             MOV AX,DI
1018:71c2  8b5608           MOV DX,word ptr [BP + 0x8]
1018:71c5  055400           ADD AX,0x54
1018:71c8  52               PUSH DX
1018:71c9  50               PUSH AX
1018:71ca  9a1eb71010       CALLF 0x1010:b71e
1018:71cf  66ff760a         PUSH dword ptr [BP + 0xa]
1018:71d3  8bc7             MOV AX,DI
1018:71d5  8b5608           MOV DX,word ptr [BP + 0x8]
1018:71d8  056000           ADD AX,0x60
1018:71db  52               PUSH DX
1018:71dc  50               PUSH AX
1018:71dd  9a1eb71010       CALLF 0x1010:b71e
1018:71e2  66ff760a         PUSH dword ptr [BP + 0xa]
1018:71e6  8bc7             MOV AX,DI
1018:71e8  8b5608           MOV DX,word ptr [BP + 0x8]
1018:71eb  056c00           ADD AX,0x6c
1018:71ee  52               PUSH DX
1018:71ef  50               PUSH AX
1018:71f0  9a1eb71010       CALLF 0x1010:b71e
1018:71f5  8bc7             MOV AX,DI
1018:71f7  8b5608           MOV DX,word ptr [BP + 0x8]
1018:71fa  057800           ADD AX,0x78
1018:71fd  52               PUSH DX
1018:71fe  50               PUSH AX
1018:71ff  6a02             PUSH 0x2
1018:7201  66ff760a         PUSH dword ptr [BP + 0xa]
1018:7205  9a04180010       CALLF 0x1000:1804
1018:720a  8bc7             MOV AX,DI
1018:720c  8b5608           MOV DX,word ptr [BP + 0x8]
1018:720f  057a00           ADD AX,0x7a
1018:7212  52               PUSH DX
1018:7213  50               PUSH AX
1018:7214  6a02             PUSH 0x2
1018:7216  66ff760a         PUSH dword ptr [BP + 0xa]
1018:721a  9a04180010       CALLF 0x1000:1804
1018:721f  8bc7             MOV AX,DI
1018:7221  8b5608           MOV DX,word ptr [BP + 0x8]
1018:7224  05e602           ADD AX,0x2e6
1018:7227  52               PUSH DX
1018:7228  50               PUSH AX
1018:7229  6a02             PUSH 0x2
1018:722b  66ff760a         PUSH dword ptr [BP + 0xa]
1018:722f  9a04180010       CALLF 0x1000:1804
1018:7234  66ff760a         PUSH dword ptr [BP + 0xa]
1018:7238  ff7608           PUSH word ptr [BP + 0x8]
1018:723b  57               PUSH DI
1018:723c  9a92741810       CALLF 0x1018:7492
1018:7241  8946fa           MOV word ptr [BP + -0x6],AX
1018:7244  681810           PUSH 0x1018
1018:7247  68b881           PUSH -0x7e48
1018:724a  8bc7             MOV AX,DI
1018:724c  8b5608           MOV DX,word ptr [BP + 0x8]
1018:724f  051800           ADD AX,0x18
1018:7252  52               PUSH DX
1018:7253  50               PUSH AX
1018:7254  9a94b21010       CALLF 0x1010:b294
1018:7259  8e4608           MOV ES,word ptr [BP + 0x8]
1018:725c  662683bdde0200   CMP dword ptr ES:[DI + 0x2de],0x0
1018:7263  7470             JZ 0x1018:72d5
1018:7265  c746fe0000       MOV word ptr [BP + -0x2],0x0
1018:726a  268b9de202       MOV BX,word ptr ES:[DI + 0x2e2]
1018:726f  4b               DEC BX
1018:7270  7863             JS 0x1018:72d5
1018:7272  895efc           MOV word ptr [BP + -0x4],BX
LAB_1018_7275:
1018:7275  8b46fc           MOV AX,word ptr [BP + -0x4]
1018:7278  0346fe           ADD AX,word ptr [BP + -0x2]
1018:727b  d1f8             SAR AX,0x1
1018:727d  8946f8           MOV word ptr [BP + -0x8],AX
1018:7280  8bc7             MOV AX,DI
1018:7282  8b5608           MOV DX,word ptr [BP + 0x8]
1018:7285  051800           ADD AX,0x18
1018:7288  52               PUSH DX
1018:7289  50               PUSH AX
1018:728a  8b46f8           MOV AX,word ptr [BP + -0x8]
1018:728d  c1e002           SHL AX,0x2
1018:7290  8ec2             MOV ES,DX
1018:7292  26c49dde02       LES BX,ES:[DI + 0x2de]
1018:7297  03d8             ADD BX,AX
1018:7299  26c41f           LES BX,ES:[BX]
1018:729c  6626ff37         PUSH dword ptr ES:[BX]
1018:72a0  9a18b11010       CALLF 0x1010:b118
1018:72a5  8bf0             MOV SI,AX
1018:72a7  0bf0             OR SI,AX
1018:72a9  0f84fd00         JZ 0x1018:73aa
1018:72ad  0bf6             OR SI,SI
1018:72af  7e15             JLE 0x1018:72c6
1018:72b1  8b46f8           MOV AX,word ptr [BP + -0x8]
1018:72b4  48               DEC AX
1018:72b5  8946fc           MOV word ptr [BP + -0x4],AX
1018:72b8  eb13             JMP 0x1018:72cd
LAB_1018_72ba:
1018:72ba  6a00             PUSH 0x0
1018:72bc  681810           PUSH 0x1018
1018:72bf  689e81           PUSH -0x7e62
1018:72c2  e90efc           JMP 0x1018:6ed3
LAB_1018_72c6:
1018:72c6  8b46f8           MOV AX,word ptr [BP + -0x8]
1018:72c9  40               INC AX
1018:72ca  8946fe           MOV word ptr [BP + -0x2],AX
LAB_1018_72cd:
1018:72cd  8b46fe           MOV AX,word ptr [BP + -0x2]
1018:72d0  3946fc           CMP word ptr [BP + -0x4],AX
1018:72d3  7da0             JGE 0x1018:7275
LAB_1018_72d5:
1018:72d5  8e4608           MOV ES,word ptr [BP + 0x8]
1018:72d8  268b85e202       MOV AX,word ptr ES:[DI + 0x2e2]
1018:72dd  40               INC AX
1018:72de  8946f8           MOV word ptr [BP + -0x8],AX
1018:72e1  c746f60000       MOV word ptr [BP + -0xa],0x0
LAB_1018_72e6:
1018:72e6  837ef600         CMP word ptr [BP + -0xa],0x0
1018:72ea  7437             JZ 0x1018:7323
1018:72ec  8bc7             MOV AX,DI
1018:72ee  8b5608           MOV DX,word ptr [BP + 0x8]
1018:72f1  051800           ADD AX,0x18
1018:72f4  52               PUSH DX
1018:72f5  50               PUSH AX
1018:72f6  8d85de01         LEA AX,[DI + 0x1de]
1018:72fa  52               PUSH DX
1018:72fb  50               PUSH AX
1018:72fc  9a9ab11010       CALLF 0x1010:b19a
1018:7301  ff76f8           PUSH word ptr [BP + -0x8]
1018:7304  ff7608           PUSH word ptr [BP + 0x8]
1018:7307  57               PUSH DI
1018:7308  9a44461810       CALLF 0x1018:4644
1018:730d  33c0             XOR AX,AX
1018:730f  8e4608           MOV ES,word ptr [BP + 0x8]
1018:7312  268985ec01       MOV word ptr ES:[DI + 0x1ec],AX
1018:7317  268985dc01       MOV word ptr ES:[DI + 0x1dc],AX
1018:731c  26c785d6020100   MOV word ptr ES:[DI + 0x2d6],0x1
LAB_1018_7323:
1018:7323  8e4608           MOV ES,word ptr [BP + 0x8]
1018:7326  26c785ee010000   MOV word ptr ES:[DI + 0x1ee],0x0
1018:732d  26837d7a00       CMP word ptr ES:[DI + 0x7a],0x0
1018:7332  750c             JNZ 0x1018:7340
1018:7334  8e4608           MOV ES,word ptr [BP + 0x8]
1018:7337  26837d7800       CMP word ptr ES:[DI + 0x78],0x0
1018:733c  0f844901         JZ 0x1018:7489
LAB_1018_7340:
1018:7340  681810           PUSH 0x1018
1018:7343  681c7f           PUSH 0x7f1c
1018:7346  8bc7             MOV AX,DI
1018:7348  8b5608           MOV DX,word ptr [BP + 0x8]
1018:734b  056c00           ADD AX,0x6c
1018:734e  52               PUSH DX
1018:734f  50               PUSH AX
1018:7350  9a58af1010       CALLF 0x1010:af58
1018:7355  52               PUSH DX
1018:7356  50               PUSH AX
1018:7357  9a52120010       CALLF 0x1000:1252
1018:735c  83c408           ADD SP,0x8
1018:735f  0bc0             OR AX,AX
1018:7361  754f             JNZ 0x1018:73b2
1018:7363  8e4608           MOV ES,word ptr [BP + 0x8]
1018:7366  268985da02       MOV word ptr ES:[DI + 0x2da],AX
1018:736b  8d858200         LEA AX,[DI + 0x82]
1018:736f  06               PUSH ES
1018:7370  50               PUSH AX
1018:7371  9a58af1010       CALLF 0x1010:af58
1018:7376  8946fc           MOV word ptr [BP + -0x4],AX
1018:7379  8956fe           MOV word ptr [BP + -0x2],DX
1018:737c  8e4608           MOV ES,word ptr [BP + 0x8]
1018:737f  662683bdaa0000   CMP dword ptr ES:[DI + 0xaa],0x0
1018:7386  0f84d300         JZ 0x1018:745d
1018:738a  662683bdae0000   CMP dword ptr ES:[DI + 0xae],0x0
1018:7391  0f84c800         JZ 0x1018:745d
1018:7395  6626ffb5ae00     PUSH dword ptr ES:[DI + 0xae]
1018:739b  6a01             PUSH 0x1
1018:739d  52               PUSH DX
1018:739e  ff76fc           PUSH word ptr [BP + -0x4]
1018:73a1  6626ffb5aa00     PUSH dword ptr ES:[DI + 0xaa]
1018:73a7  e9ae00           JMP 0x1018:7458
LAB_1018_73aa:
1018:73aa  c746f60100       MOV word ptr [BP + -0xa],0x1
1018:73af  e934ff           JMP 0x1018:72e6
LAB_1018_73b2:
1018:73b2  8bc7             MOV AX,DI
1018:73b4  8b5608           MOV DX,word ptr [BP + 0x8]
1018:73b7  056c00           ADD AX,0x6c
1018:73ba  52               PUSH DX
1018:73bb  50               PUSH AX
1018:73bc  9a58af1010       CALLF 0x1010:af58
1018:73c1  8946fc           MOV word ptr [BP + -0x4],AX
1018:73c4  8956fe           MOV word ptr [BP + -0x2],DX
1018:73c7  8e4608           MOV ES,word ptr [BP + 0x8]
1018:73ca  662683bd9a0000   CMP dword ptr ES:[DI + 0x9a],0x0
1018:73d1  7429             JZ 0x1018:73fc
1018:73d3  662683bd9e0000   CMP dword ptr ES:[DI + 0x9e],0x0
1018:73da  7420             JZ 0x1018:73fc
1018:73dc  6626ffb59e00     PUSH dword ptr ES:[DI + 0x9e]
1018:73e2  52               PUSH DX
1018:73e3  ff76fc           PUSH word ptr [BP + -0x4]
1018:73e6  6626ffb59a00     PUSH dword ptr ES:[DI + 0x9a]
1018:73ec  9ab4aa1010       CALLF 0x1010:aab4
1018:73f1  8e4608           MOV ES,word ptr [BP + 0x8]
1018:73f4  268985da02       MOV word ptr ES:[DI + 0x2da],AX
1018:73f9  eb08             JMP 0x1018:7403
LAB_1018_73fc:
1018:73fc  26c785da020000   MOV word ptr ES:[DI + 0x2da],0x0
LAB_1018_7403:
1018:7403  8e4608           MOV ES,word ptr [BP + 0x8]
1018:7406  2683bdda0200     CMP word ptr ES:[DI + 0x2da],0x0
1018:740c  754f             JNZ 0x1018:745d
1018:740e  8d4524           LEA AX,[DI + 0x24]
1018:7411  06               PUSH ES
1018:7412  50               PUSH AX
1018:7413  9a6aaf1010       CALLF 0x1010:af6a
1018:7418  0bc0             OR AX,AX
1018:741a  7441             JZ 0x1018:745d
1018:741c  8bc7             MOV AX,DI
1018:741e  8b5608           MOV DX,word ptr [BP + 0x8]
1018:7421  052400           ADD AX,0x24
1018:7424  52               PUSH DX
1018:7425  50               PUSH AX
1018:7426  9a58af1010       CALLF 0x1010:af58
1018:742b  8946fc           MOV word ptr [BP + -0x4],AX
1018:742e  8956fe           MOV word ptr [BP + -0x2],DX
1018:7431  8e4608           MOV ES,word ptr [BP + 0x8]
1018:7434  662683bda20000   CMP dword ptr ES:[DI + 0xa2],0x0
1018:743b  7420             JZ 0x1018:745d
1018:743d  662683bda60000   CMP dword ptr ES:[DI + 0xa6],0x0
1018:7444  7417             JZ 0x1018:745d
1018:7446  6626ffb5a600     PUSH dword ptr ES:[DI + 0xa6]
1018:744c  6a01             PUSH 0x1
1018:744e  52               PUSH DX
1018:744f  ff76fc           PUSH word ptr [BP + -0x4]
1018:7452  6626ffb5a200     PUSH dword ptr ES:[DI + 0xa2]
LAB_1018_7458:
1018:7458  9ac6aa1010       CALLF 0x1010:aac6
LAB_1018_745d:
1018:745d  8e4608           MOV ES,word ptr [BP + 0x8]
1018:7460  2683bdda0200     CMP word ptr ES:[DI + 0x2da],0x0
1018:7466  750e             JNZ 0x1018:7476
1018:7468  8d4524           LEA AX,[DI + 0x24]
1018:746b  06               PUSH ES
1018:746c  50               PUSH AX
1018:746d  9a6aaf1010       CALLF 0x1010:af6a
1018:7472  0bc0             OR AX,AX
1018:7474  750a             JNZ 0x1018:7480
LAB_1018_7476:
1018:7476  8e4608           MOV ES,word ptr [BP + 0x8]
1018:7479  26837d7800       CMP word ptr ES:[DI + 0x78],0x0
1018:747e  7409             JZ 0x1018:7489
LAB_1018_7480:
1018:7480  8e4608           MOV ES,word ptr [BP + 0x8]
1018:7483  26808dda0101     OR byte ptr ES:[DI + 0x1da],0x1
LAB_1018_7489:
1018:7489  8b46fa           MOV AX,word ptr [BP + -0x6]
1018:748c  5e               POP SI
1018:748d  5f               POP DI
1018:748e  c9               LEAVE
1018:748f  ca0800           RETF 0x8

; ==== vet_LoadGame ====
1018:7492  c8400100         ENTER 0x140,0x0
1018:7496  57               PUSH DI
1018:7497  56               PUSH SI
1018:7498  33ff             XOR DI,DI
1018:749a  897efa           MOV word ptr [BP + -0x6],DI
1018:749d  897ef0           MOV word ptr [BP + -0x10],DI
1018:74a0  897ef8           MOV word ptr [BP + -0x8],DI
1018:74a3  f606ac2501       TEST byte ptr [0x25ac],0x1
1018:74a8  751e             JNZ 0x1018:74c8
1018:74aa  800eac2501       OR byte ptr [0x25ac],0x1
1018:74af  682810           PUSH 0x1028
1018:74b2  684a01           PUSH 0x14a
1018:74b5  9aeeaa1010       CALLF 0x1010:aaee
1018:74ba  681810           PUSH 0x1018
1018:74bd  68bc78           PUSH 0x78bc
1018:74c0  9a2c3b0010       CALLF 0x1000:3b2c
1018:74c5  83c404           ADD SP,0x4
LAB_1018_74c8:
1018:74c8  8b7606           MOV SI,word ptr [BP + 0x6]
1018:74cb  8d46f6           LEA AX,[BP + -0xa]
1018:74ce  16               PUSH SS
1018:74cf  50               PUSH AX
1018:74d0  6a02             PUSH 0x2
1018:74d2  66ff760a         PUSH dword ptr [BP + 0xa]
1018:74d6  9a04180010       CALLF 0x1000:1804
1018:74db  8e4608           MOV ES,word ptr [BP + 0x8]
1018:74de  662683bcde0200   CMP dword ptr ES:[SI + 0x2de],0x0
1018:74e5  7533             JNZ 0x1018:751a
1018:74e7  662683bcb20000   CMP dword ptr ES:[SI + 0xb2],0x0
1018:74ee  0f84c103         JZ 0x1018:78b3
1018:74f2  662683bcb60000   CMP dword ptr ES:[SI + 0xb6],0x0
1018:74f9  0f84b603         JZ 0x1018:78b3
1018:74fd  6626ffb4b600     PUSH dword ptr ES:[SI + 0xb6]
1018:7503  6a15             PUSH 0x15
1018:7505  681810           PUSH 0x1018
1018:7508  68c281           PUSH -0x7e3e
LAB_1018_750b:
1018:750b  6626ffb4b200     PUSH dword ptr ES:[SI + 0xb2]
1018:7511  9ac6aa1010       CALLF 0x1010:aac6
1018:7516  e99a03           JMP 0x1018:78b3
LAB_1018_751a:
1018:751a  397ef6           CMP word ptr [BP + -0xa],DI
1018:751d  7527             JNZ 0x1018:7546
1018:751f  662683bcb20000   CMP dword ptr ES:[SI + 0xb2],0x0
1018:7526  0f848903         JZ 0x1018:78b3
1018:752a  662683bcb60000   CMP dword ptr ES:[SI + 0xb6],0x0
1018:7531  0f847e03         JZ 0x1018:78b3
1018:7535  6626ffb4b600     PUSH dword ptr ES:[SI + 0xb6]
1018:753b  6a16             PUSH 0x16
1018:753d  681810           PUSH 0x1018
1018:7540  68f281           PUSH -0x7e0e
1018:7543  ebc6             JMP 0x1018:750b
LAB_1018_7546:
1018:7546  8b46f6           MOV AX,word ptr [BP + -0xa]
1018:7549  263984e202       CMP word ptr ES:[SI + 0x2e2],AX
1018:754e  7d2b             JGE 0x1018:757b
1018:7550  662683bcb20000   CMP dword ptr ES:[SI + 0xb2],0x0
1018:7557  7422             JZ 0x1018:757b
1018:7559  662683bcb60000   CMP dword ptr ES:[SI + 0xb6],0x0
1018:7560  7419             JZ 0x1018:757b
1018:7562  6626ffb4b600     PUSH dword ptr ES:[SI + 0xb6]
1018:7568  6a17             PUSH 0x17
1018:756a  681810           PUSH 0x1018
1018:756d  682882           PUSH -0x7dd8
1018:7570  6626ffb4b200     PUSH dword ptr ES:[SI + 0xb2]
1018:7576  9ac6aa1010       CALLF 0x1010:aac6
LAB_1018_757b:
1018:757b  8b7e0a           MOV DI,word ptr [BP + 0xa]
1018:757e  8d46f4           LEA AX,[BP + -0xc]
1018:7581  16               PUSH SS
1018:7582  50               PUSH AX
1018:7583  6a02             PUSH 0x2
1018:7585  ff760c           PUSH word ptr [BP + 0xc]
1018:7588  57               PUSH DI
1018:7589  9a04180010       CALLF 0x1000:1804
1018:758e  8d46f8           LEA AX,[BP + -0x8]
1018:7591  16               PUSH SS
1018:7592  50               PUSH AX
1018:7593  6a02             PUSH 0x2
1018:7595  ff760c           PUSH word ptr [BP + 0xc]
1018:7598  57               PUSH DI
1018:7599  9a04180010       CALLF 0x1000:1804
1018:759e  837ef800         CMP word ptr [BP + -0x8],0x0
1018:75a2  0f8e0a03         JLE 0x1018:78b0
1018:75a6  c746f20000       MOV word ptr [BP + -0xe],0x0
1018:75ab  b84a01           MOV AX,0x14a
1018:75ae  b92810           MOV CX,0x1028
1018:75b1  8986c8fe         MOV word ptr [BP + 0xfec8],AX
1018:75b5  898ecafe         MOV word ptr [BP + 0xfeca],CX
LAB_1018_75b9:
1018:75b9  66ff760a         PUSH dword ptr [BP + 0xa]
1018:75bd  66ffb6c8fe       PUSH dword ptr [BP + 0xfec8]
1018:75c2  9a1eb71010       CALLF 0x1010:b71e
1018:75c7  8b46f0           MOV AX,word ptr [BP + -0x10]
1018:75ca  8e4608           MOV ES,word ptr [BP + 0x8]
1018:75cd  263984e202       CMP word ptr ES:[SI + 0x2e2],AX
1018:75d2  7e28             JLE 0x1018:75fc
1018:75d4  66ffb6c8fe       PUSH dword ptr [BP + 0xfec8]
1018:75d9  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:75de  8b7ef2           MOV DI,word ptr [BP + -0xe]
1018:75e1  26c419           LES BX,ES:[BX + DI]
1018:75e4  6626ff37         PUSH dword ptr ES:[BX]
1018:75e8  9a9caf1010       CALLF 0x1010:af9c
1018:75ed  0bc0             OR AX,AX
1018:75ef  740b             JZ 0x1018:75fc
1018:75f1  b90100           MOV CX,0x1
1018:75f4  8b46f0           MOV AX,word ptr [BP + -0x10]
1018:75f7  8946fa           MOV word ptr [BP + -0x6],AX
1018:75fa  eb75             JMP 0x1018:7671
LAB_1018_75fc:
1018:75fc  8e4608           MOV ES,word ptr [BP + 0x8]
1018:75ff  662683bcde0200   CMP dword ptr ES:[SI + 0x2de],0x0
1018:7606  745b             JZ 0x1018:7663
1018:7608  c746fe0000       MOV word ptr [BP + -0x2],0x0
1018:760d  268b8ce202       MOV CX,word ptr ES:[SI + 0x2e2]
1018:7612  49               DEC CX
1018:7613  784e             JS 0x1018:7663
1018:7615  894efc           MOV word ptr [BP + -0x4],CX
1018:7618  8bf9             MOV DI,CX
LAB_1018_761a:
1018:761a  8b46fe           MOV AX,word ptr [BP + -0x2]
1018:761d  03c7             ADD AX,DI
1018:761f  d1f8             SAR AX,0x1
1018:7621  8946fa           MOV word ptr [BP + -0x6],AX
1018:7624  66ffb6c8fe       PUSH dword ptr [BP + 0xfec8]
1018:7629  c1e002           SHL AX,0x2
1018:762c  c45e06           LES BX,[BP + 0x6]
1018:762f  26c49fde02       LES BX,ES:[BX + 0x2de]
1018:7634  03d8             ADD BX,AX
1018:7636  26c41f           LES BX,ES:[BX]
1018:7639  6626ff37         PUSH dword ptr ES:[BX]
1018:763d  9a18b11010       CALLF 0x1010:b118
1018:7642  8bf0             MOV SI,AX
1018:7644  0bf0             OR SI,AX
1018:7646  0f848801         JZ 0x1018:77d2
1018:764a  0bf6             OR SI,SI
1018:764c  7e06             JLE 0x1018:7654
1018:764e  8b7efa           MOV DI,word ptr [BP + -0x6]
1018:7651  4f               DEC DI
1018:7652  eb07             JMP 0x1018:765b
LAB_1018_7654:
1018:7654  8b46fa           MOV AX,word ptr [BP + -0x6]
1018:7657  40               INC AX
1018:7658  8946fe           MOV word ptr [BP + -0x2],AX
LAB_1018_765b:
1018:765b  397efe           CMP word ptr [BP + -0x2],DI
1018:765e  7eba             JLE 0x1018:761a
1018:7660  8b7606           MOV SI,word ptr [BP + 0x6]
LAB_1018_7663:
1018:7663  8e4608           MOV ES,word ptr [BP + 0x8]
1018:7666  268b84e202       MOV AX,word ptr ES:[SI + 0x2e2]
1018:766b  40               INC AX
1018:766c  8946fa           MOV word ptr [BP + -0x6],AX
1018:766f  33c9             XOR CX,CX
LAB_1018_7671:
1018:7671  0bc9             OR CX,CX
1018:7673  0f846501         JZ 0x1018:77dc
1018:7677  8b7e0a           MOV DI,word ptr [BP + 0xa]
1018:767a  8b46fa           MOV AX,word ptr [BP + -0x6]
1018:767d  c1e002           SHL AX,0x2
1018:7680  8e4608           MOV ES,word ptr [BP + 0x8]
1018:7683  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:7688  03d8             ADD BX,AX
1018:768a  66268b07         MOV EAX,dword ptr ES:[BX]
1018:768e  050600           ADD AX,0x6
1018:7691  6650             PUSH EAX
1018:7693  6a02             PUSH 0x2
1018:7695  ff760c           PUSH word ptr [BP + 0xc]
1018:7698  57               PUSH DI
1018:7699  9a04180010       CALLF 0x1000:1804
1018:769e  8b46fa           MOV AX,word ptr [BP + -0x6]
1018:76a1  c1e002           SHL AX,0x2
1018:76a4  8e4608           MOV ES,word ptr [BP + 0x8]
1018:76a7  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:76ac  03d8             ADD BX,AX
1018:76ae  66268b07         MOV EAX,dword ptr ES:[BX]
1018:76b2  050800           ADD AX,0x8
1018:76b5  6650             PUSH EAX
1018:76b7  6a02             PUSH 0x2
1018:76b9  ff760c           PUSH word ptr [BP + 0xc]
1018:76bc  57               PUSH DI
1018:76bd  9a04180010       CALLF 0x1000:1804
1018:76c2  8b46fa           MOV AX,word ptr [BP + -0x6]
1018:76c5  c1e002           SHL AX,0x2
1018:76c8  8e4608           MOV ES,word ptr [BP + 0x8]
1018:76cb  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:76d0  03d8             ADD BX,AX
1018:76d2  66268b07         MOV EAX,dword ptr ES:[BX]
1018:76d6  050a00           ADD AX,0xa
1018:76d9  6650             PUSH EAX
1018:76db  6a02             PUSH 0x2
1018:76dd  ff760c           PUSH word ptr [BP + 0xc]
1018:76e0  57               PUSH DI
1018:76e1  9a04180010       CALLF 0x1000:1804
1018:76e6  8b46fa           MOV AX,word ptr [BP + -0x6]
1018:76e9  c1e002           SHL AX,0x2
1018:76ec  8e4608           MOV ES,word ptr [BP + 0x8]
1018:76ef  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:76f4  03d8             ADD BX,AX
1018:76f6  66268b07         MOV EAX,dword ptr ES:[BX]
1018:76fa  050400           ADD AX,0x4
1018:76fd  6650             PUSH EAX
1018:76ff  6a02             PUSH 0x2
1018:7701  ff760c           PUSH word ptr [BP + 0xc]
1018:7704  57               PUSH DI
1018:7705  9a04180010       CALLF 0x1000:1804
1018:770a  8b46fa           MOV AX,word ptr [BP + -0x6]
1018:770d  c1e002           SHL AX,0x2
1018:7710  8e4608           MOV ES,word ptr [BP + 0x8]
1018:7713  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:7718  03d8             ADD BX,AX
1018:771a  26c41f           LES BX,ES:[BX]
1018:771d  66268b4720       MOV EAX,dword ptr ES:[BX + 0x20]
1018:7722  668986c4fe       MOV dword ptr [BP + 0xfec4],EAX
1018:7727  660bc0           OR EAX,EAX
1018:772a  7429             JZ 0x1018:7755
1018:772c  ffb6c6fe         PUSH word ptr [BP + 0xfec6]
1018:7730  50               PUSH AX
1018:7731  9aa4830010       CALLF 0x1000:83a4
1018:7736  83c404           ADD SP,0x4
1018:7739  8b46fa           MOV AX,word ptr [BP + -0x6]
1018:773c  c1e002           SHL AX,0x2
1018:773f  8e4608           MOV ES,word ptr [BP + 0x8]
1018:7742  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:7747  03d8             ADD BX,AX
1018:7749  26c41f           LES BX,ES:[BX]
1018:774c  6626c7472000000000 MOV dword ptr ES:[BX + 0x20],0x0
LAB_1018_7755:
1018:7755  8b46fa           MOV AX,word ptr [BP + -0x6]
1018:7758  c1e002           SHL AX,0x2
1018:775b  8e4608           MOV ES,word ptr [BP + 0x8]
1018:775e  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:7763  03d8             ADD BX,AX
1018:7765  26c41f           LES BX,ES:[BX]
1018:7768  26837f0a00       CMP word ptr ES:[BX + 0xa],0x0
1018:776d  0f8e2901         JLE 0x1018:789a
1018:7771  8b46fa           MOV AX,word ptr [BP + -0x6]
1018:7774  c1e002           SHL AX,0x2
1018:7777  8e4608           MOV ES,word ptr [BP + 0x8]
1018:777a  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:777f  03d8             ADD BX,AX
1018:7781  26c41f           LES BX,ES:[BX]
1018:7784  268b470a         MOV AX,word ptr ES:[BX + 0xa]
1018:7788  03c0             ADD AX,AX
1018:778a  50               PUSH AX
1018:778b  899ec0fe         MOV word ptr [BP + 0xfec0],BX
1018:778f  8c86c2fe         MOV word ptr [BP + 0xfec2],ES
1018:7793  9a76830010       CALLF 0x1000:8376
1018:7798  83c402           ADD SP,0x2
1018:779b  c49ec0fe         LES BX,[BP + 0xfec0]
1018:779f  26894720         MOV word ptr ES:[BX + 0x20],AX
1018:77a3  26895722         MOV word ptr ES:[BX + 0x22],DX
1018:77a7  8b46fa           MOV AX,word ptr [BP + -0x6]
1018:77aa  c1e002           SHL AX,0x2
1018:77ad  8e4608           MOV ES,word ptr [BP + 0x8]
1018:77b0  26c49cde02       LES BX,ES:[SI + 0x2de]
1018:77b5  03d8             ADD BX,AX
1018:77b7  26c41f           LES BX,ES:[BX]
1018:77ba  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1018:77bf  268b470a         MOV AX,word ptr ES:[BX + 0xa]
1018:77c3  03c0             ADD AX,AX
1018:77c5  50               PUSH AX
1018:77c6  ff760c           PUSH word ptr [BP + 0xc]
1018:77c9  57               PUSH DI
1018:77ca  9a04180010       CALLF 0x1000:1804
1018:77cf  e9c800           JMP 0x1018:789a
LAB_1018_77d2:
1018:77d2  b90100           MOV CX,0x1
1018:77d5  8b7606           MOV SI,word ptr [BP + 0x6]
1018:77d8  e996fe           JMP 0x1018:7671
LAB_1018_77dc:
1018:77dc  8b7e0a           MOV DI,word ptr [BP + 0xa]
1018:77df  66ffb6c8fe       PUSH dword ptr [BP + 0xfec8]
1018:77e4  9a58af1010       CALLF 0x1010:af58
1018:77e9  52               PUSH DX
1018:77ea  50               PUSH AX
1018:77eb  681810           PUSH 0x1018
1018:77ee  687082           PUSH -0x7d90
1018:77f1  8d86ccfe         LEA AX,[BP + 0xfecc]
1018:77f5  16               PUSH SS
1018:77f6  50               PUSH AX
1018:77f7  9ac6070010       CALLF 0x1000:07c6
1018:77fc  83c40c           ADD SP,0xc
1018:77ff  8e4608           MOV ES,word ptr [BP + 0x8]
1018:7802  662683bcb20000   CMP dword ptr ES:[SI + 0xb2],0x0
1018:7809  7422             JZ 0x1018:782d
1018:780b  662683bcb60000   CMP dword ptr ES:[SI + 0xb6],0x0
1018:7812  7419             JZ 0x1018:782d
1018:7814  6626ffb4b600     PUSH dword ptr ES:[SI + 0xb6]
1018:781a  6a19             PUSH 0x19
1018:781c  8d86ccfe         LEA AX,[BP + 0xfecc]
1018:7820  16               PUSH SS
1018:7821  50               PUSH AX
1018:7822  6626ffb4b200     PUSH dword ptr ES:[SI + 0xb2]
1018:7828  9ac6aa1010       CALLF 0x1010:aac6
LAB_1018_782d:
1018:782d  8d46d2           LEA AX,[BP + -0x2e]
1018:7830  16               PUSH SS
1018:7831  50               PUSH AX
1018:7832  6a02             PUSH 0x2
1018:7834  ff760c           PUSH word ptr [BP + 0xc]
1018:7837  57               PUSH DI
1018:7838  9a04180010       CALLF 0x1000:1804
1018:783d  8d46d4           LEA AX,[BP + -0x2c]
1018:7840  16               PUSH SS
1018:7841  50               PUSH AX
1018:7842  6a02             PUSH 0x2
1018:7844  ff760c           PUSH word ptr [BP + 0xc]
1018:7847  57               PUSH DI
1018:7848  9a04180010       CALLF 0x1000:1804
1018:784d  8d46d6           LEA AX,[BP + -0x2a]
1018:7850  16               PUSH SS
1018:7851  50               PUSH AX
1018:7852  6a02             PUSH 0x2
1018:7854  ff760c           PUSH word ptr [BP + 0xc]
1018:7857  57               PUSH DI
1018:7858  9a04180010       CALLF 0x1000:1804
1018:785d  8d46d0           LEA AX,[BP + -0x30]
1018:7860  16               PUSH SS
1018:7861  50               PUSH AX
1018:7862  6a02             PUSH 0x2
1018:7864  ff760c           PUSH word ptr [BP + 0xc]
1018:7867  57               PUSH DI
1018:7868  9a04180010       CALLF 0x1000:1804
1018:786d  837ed600         CMP word ptr [BP + -0x2a],0x0
1018:7871  7e27             JLE 0x1018:789a
1018:7873  33d2             XOR DX,DX
1018:7875  3956d6           CMP word ptr [BP + -0x2a],DX
1018:7878  7e20             JLE 0x1018:789a
1018:787a  8956fe           MOV word ptr [BP + -0x2],DX
1018:787d  8bfa             MOV DI,DX
1018:787f  8b760a           MOV SI,word ptr [BP + 0xa]
LAB_1018_7882:
1018:7882  660fbf46d2       MOVSX EAX,word ptr [BP + -0x2e]
1018:7887  6650             PUSH EAX
1018:7889  6a02             PUSH 0x2
1018:788b  ff760c           PUSH word ptr [BP + 0xc]
1018:788e  56               PUSH SI
1018:788f  9a04180010       CALLF 0x1000:1804
1018:7894  47               INC DI
1018:7895  3b7ed6           CMP DI,word ptr [BP + -0x2a]
1018:7898  7ce8             JL 0x1018:7882
LAB_1018_789a:
1018:789a  8346f204         ADD word ptr [BP + -0xe],0x4
1018:789e  8b46f8           MOV AX,word ptr [BP + -0x8]
1018:78a1  ff46f0           INC word ptr [BP + -0x10]
1018:78a4  3946f0           CMP word ptr [BP + -0x10],AX
1018:78a7  7d07             JGE 0x1018:78b0
1018:78a9  8b7606           MOV SI,word ptr [BP + 0x6]
1018:78ac  e90afd           JMP 0x1018:75b9
LAB_1018_78b0:
1018:78b0  bf0100           MOV DI,0x1
LAB_1018_78b3:
1018:78b3  8bc7             MOV AX,DI
1018:78b5  5e               POP SI
1018:78b6  5f               POP DI
1018:78b7  c9               LEAVE
1018:78b8  ca0800           RETF 0x8

; ==== FUN_1018_7a26 ====
1018:7a26  55               PUSH BP
1018:7a27  8bec             MOV BP,SP
1018:7a29  56               PUSH SI
1018:7a2a  8b7606           MOV SI,word ptr [BP + 0x6]
1018:7a2d  8e4608           MOV ES,word ptr [BP + 0x8]
1018:7a30  26c704a282       MOV word ptr ES:[SI],0x82a2
1018:7a35  26c744021810     MOV word ptr ES:[SI + 0x2],0x1018
1018:7a3b  8bc6             MOV AX,SI
1018:7a3d  8b5608           MOV DX,word ptr [BP + 0x8]
1018:7a40  055800           ADD AX,0x58
1018:7a43  52               PUSH DX
1018:7a44  50               PUSH AX
1018:7a45  9a84b61010       CALLF 0x1010:b684
1018:7a4a  8bc6             MOV AX,SI
1018:7a4c  8b5608           MOV DX,word ptr [BP + 0x8]
1018:7a4f  054c00           ADD AX,0x4c
1018:7a52  52               PUSH DX
1018:7a53  50               PUSH AX
1018:7a54  9a84b61010       CALLF 0x1010:b684
1018:7a59  8bc6             MOV AX,SI
1018:7a5b  8b5608           MOV DX,word ptr [BP + 0x8]
1018:7a5e  054000           ADD AX,0x40
1018:7a61  52               PUSH DX
1018:7a62  50               PUSH AX
1018:7a63  9a84b61010       CALLF 0x1010:b684
1018:7a68  8bc6             MOV AX,SI
1018:7a6a  8b5608           MOV DX,word ptr [BP + 0x8]
1018:7a6d  053400           ADD AX,0x34
1018:7a70  52               PUSH DX
1018:7a71  50               PUSH AX
1018:7a72  9a84b61010       CALLF 0x1010:b684
1018:7a77  8bc6             MOV AX,SI
1018:7a79  8b5608           MOV DX,word ptr [BP + 0x8]
1018:7a7c  052800           ADD AX,0x28
1018:7a7f  52               PUSH DX
1018:7a80  50               PUSH AX
1018:7a81  9a84b61010       CALLF 0x1010:b684
1018:7a86  8bc6             MOV AX,SI
1018:7a88  8b5608           MOV DX,word ptr [BP + 0x8]
1018:7a8b  051c00           ADD AX,0x1c
1018:7a8e  52               PUSH DX
1018:7a8f  50               PUSH AX
1018:7a90  9a84b61010       CALLF 0x1010:b684
1018:7a95  8bc6             MOV AX,SI
1018:7a97  8b5608           MOV DX,word ptr [BP + 0x8]
1018:7a9a  051000           ADD AX,0x10
1018:7a9d  52               PUSH DX
1018:7a9e  50               PUSH AX
1018:7a9f  9a84b61010       CALLF 0x1010:b684
1018:7aa4  8bc6             MOV AX,SI
1018:7aa6  8b5608           MOV DX,word ptr [BP + 0x8]
1018:7aa9  050400           ADD AX,0x4
1018:7aac  52               PUSH DX
1018:7aad  50               PUSH AX
1018:7aae  9a84b61010       CALLF 0x1010:b684
1018:7ab3  8e4608           MOV ES,word ptr [BP + 0x8]
1018:7ab6  26c704122d       MOV word ptr ES:[SI],0x2d12
1018:7abb  26c744021010     MOV word ptr ES:[SI + 0x2],0x1010
1018:7ac1  f6460a01         TEST byte ptr [BP + 0xa],0x1
1018:7ac5  740c             JZ 0x1018:7ad3
1018:7ac7  ff7608           PUSH word ptr [BP + 0x8]
1018:7aca  56               PUSH SI
1018:7acb  9aa4830010       CALLF 0x1000:83a4
1018:7ad0  83c404           ADD SP,0x4
LAB_1018_7ad3:
1018:7ad3  8bc6             MOV AX,SI
1018:7ad5  8b5608           MOV DX,word ptr [BP + 0x8]
1018:7ad8  5e               POP SI
1018:7ad9  c9               LEAVE
1018:7ada  ca0600           RETF 0x6

; ==== FUN_1018_7ade ====
1018:7ade  55               PUSH BP
1018:7adf  8bec             MOV BP,SP
1018:7ae1  56               PUSH SI
1018:7ae2  8b7606           MOV SI,word ptr [BP + 0x6]
1018:7ae5  8e4608           MOV ES,word ptr [BP + 0x8]
1018:7ae8  26c7049e82       MOV word ptr ES:[SI],0x829e
1018:7aed  26c744021810     MOV word ptr ES:[SI + 0x2],0x1018
1018:7af3  8bc6             MOV AX,SI
1018:7af5  8b5608           MOV DX,word ptr [BP + 0x8]
1018:7af8  050400           ADD AX,0x4
1018:7afb  52               PUSH DX
1018:7afc  50               PUSH AX
1018:7afd  9a84b61010       CALLF 0x1010:b684
1018:7b02  8e4608           MOV ES,word ptr [BP + 0x8]
1018:7b05  26c704122d       MOV word ptr ES:[SI],0x2d12
1018:7b0a  26c744021010     MOV word ptr ES:[SI + 0x2],0x1010
1018:7b10  f6460a01         TEST byte ptr [BP + 0xa],0x1
1018:7b14  740c             JZ 0x1018:7b22
1018:7b16  ff7608           PUSH word ptr [BP + 0x8]
1018:7b19  56               PUSH SI
1018:7b1a  9aa4830010       CALLF 0x1000:83a4
1018:7b1f  83c404           ADD SP,0x4
LAB_1018_7b22:
1018:7b22  8bc6             MOV AX,SI
1018:7b24  8b5608           MOV DX,word ptr [BP + 0x8]
1018:7b27  5e               POP SI
1018:7b28  c9               LEAVE
1018:7b29  ca0600           RETF 0x6

; ==== VetVM_DeletingDtor ====
1018:7b2c  55               PUSH BP
1018:7b2d  8bec             MOV BP,SP
1018:7b2f  56               PUSH SI
1018:7b30  8b7606           MOV SI,word ptr [BP + 0x6]
1018:7b33  ff7608           PUSH word ptr [BP + 0x8]
1018:7b36  56               PUSH SI
1018:7b37  9a64151810       CALLF 0x1018:1564
1018:7b3c  f6460a01         TEST byte ptr [BP + 0xa],0x1
1018:7b40  740c             JZ 0x1018:7b4e
1018:7b42  ff7608           PUSH word ptr [BP + 0x8]
1018:7b45  56               PUSH SI
1018:7b46  9aa4830010       CALLF 0x1000:83a4
1018:7b4b  83c404           ADD SP,0x4
LAB_1018_7b4e:
1018:7b4e  8bc6             MOV AX,SI
1018:7b50  8b5608           MOV DX,word ptr [BP + 0x8]
1018:7b53  5e               POP SI
1018:7b54  c9               LEAVE
1018:7b55  ca0600           RETF 0x6

; ==== anim_LoadCelPack ====
1018:82aa  c8fe0000         ENTER 0xfe,0x0
1018:82ae  57               PUSH DI
1018:82af  56               PUSH SI
1018:82b0  8b760a           MOV SI,word ptr [BP + 0xa]
1018:82b3  83fe01           CMP SI,0x1
1018:82b6  0f8cac06         JL 0x1018:8966
1018:82ba  83fe68           CMP SI,0x68
1018:82bd  0f8da506         JGE 0x1018:8966
1018:82c1  8b7e06           MOV DI,word ptr [BP + 0x6]
1018:82c4  66c746f400000000 MOV dword ptr [BP + -0xc],0x0
1018:82cc  8bdf             MOV BX,DI
1018:82ce  8e4608           MOV ES,word ptr [BP + 0x8]
1018:82d1  8bc6             MOV AX,SI
1018:82d3  03c6             ADD AX,SI
1018:82d5  898652ff         MOV word ptr [BP + 0xff52],AX
1018:82d9  03d8             ADD BX,AX
1018:82db  81ebf864         SUB BX,0x64f8
1018:82df  899e54ff         MOV word ptr [BP + 0xff54],BX
1018:82e3  8c8656ff         MOV word ptr [BP + 0xff56],ES
1018:82e7  26833f00         CMP word ptr ES:[BX],0x0
1018:82eb  742a             JZ 0x1018:8317
1018:82ed  26ff37           PUSH word ptr ES:[BX]
1018:82f0  9a2800f012       CALLF 0x12f0:0028
1018:82f5  83fe20           CMP SI,0x20
1018:82f8  7d1d             JGE 0x1018:8317
1018:82fa  6a02             PUSH 0x2
1018:82fc  c49e54ff         LES BX,[BP + 0xff54]
1018:8300  26ff37           PUSH word ptr ES:[BX]
1018:8303  6aff             PUSH -0x1
1018:8305  8e4608           MOV ES,word ptr [BP + 0x8]
1018:8308  26c49d2804       LES BX,ES:[DI + 0x428]
1018:830d  6626ff770c       PUSH dword ptr ES:[BX + 0xc]
1018:8312  9ae0611010       CALLF 0x1010:61e0
LAB_1018_8317:
1018:8317  8bdf             MOV BX,DI
1018:8319  8e4608           MOV ES,word ptr [BP + 0x8]
1018:831c  039e52ff         ADD BX,word ptr [BP + 0xff52]
1018:8320  2683bf182a00     CMP word ptr ES:[BX + 0x2a18],0x0
1018:8326  7416             JZ 0x1018:833e
1018:8328  8bdf             MOV BX,DI
1018:832a  039e52ff         ADD BX,word ptr [BP + 0xff52]
1018:832e  26ffb7182a       PUSH word ptr ES:[BX + 0x2a18]
1018:8333  9a2400f012       CALLF 0x12f0:0024
1018:8338  8946f4           MOV word ptr [BP + -0xc],AX
1018:833b  8956f6           MOV word ptr [BP + -0xa],DX
LAB_1018_833e:
1018:833e  8e5e08           MOV DS,word ptr [BP + 0x8]
1018:8341  8bdf             MOV BX,DI
1018:8343  039e52ff         ADD BX,word ptr [BP + 0xff52]
1018:8347  8b87182a         MOV AX,word ptr [BX + 0x2a18]
1018:834b  8bdf             MOV BX,DI
1018:834d  039e52ff         ADD BX,word ptr [BP + 0xff52]
1018:8351  8987089b         MOV word ptr [BX + 0x9b08],AX
1018:8355  c787182a0000     MOV word ptr [BX + 0x2a18],0x0
1018:835b  8bc3             MOV AX,BX
1018:835d  8bdf             MOV BX,DI
1018:835f  8bce             MOV CX,SI
1018:8361  c1e102           SHL CX,0x2
1018:8364  898e50ff         MOV word ptr [BP + 0xff50],CX
1018:8368  03d9             ADD BX,CX
1018:836a  668b4ef4         MOV ECX,dword ptr [BP + -0xc]
1018:836e  66898fd89b       MOV dword ptr [BX + 0x9bd8],ECX
1018:8373  662bc9           SUB ECX,ECX
1018:8376  66898f084d       MOV dword ptr [BX + 0x4d08],ECX
1018:837b  66898fc849       MOV dword ptr [BX + 0x49c8],ECX
1018:8380  66898f684b       MOV dword ptr [BX + 0x4b68],ECX
1018:8385  8bd8             MOV BX,AX
1018:8387  898f5854         MOV word ptr [BX + 0x5458],CX
1018:838b  8d9d5854         LEA BX,[DI + 0x5458]
1018:838f  039e52ff         ADD BX,word ptr [BP + 0xff52]
1018:8393  8b0f             MOV CX,word ptr [BX]
1018:8395  8bd8             MOV BX,AX
1018:8397  898f8853         MOV word ptr [BX + 0x5388],CX
1018:839b  8d9d8853         LEA BX,[DI + 0x5388]
1018:839f  039e52ff         ADD BX,word ptr [BP + 0xff52]
1018:83a3  8b0f             MOV CX,word ptr [BX]
1018:83a5  8bd8             MOV BX,AX
1018:83a7  898fb852         MOV word ptr [BX + 0x52b8],CX
1018:83ab  c787f8960000     MOV word ptr [BX + 0x96f8],0x0
1018:83b1  8d9df896         LEA BX,[DI + 0x96f8]
1018:83b5  039e52ff         ADD BX,word ptr [BP + 0xff52]
1018:83b9  8b0f             MOV CX,word ptr [BX]
1018:83bb  8bd8             MOV BX,AX
1018:83bd  898f2896         MOV word ptr [BX + 0x9628],CX
1018:83c1  8d9d2896         LEA BX,[DI + 0x9628]
1018:83c5  039e52ff         ADD BX,word ptr [BP + 0xff52]
1018:83c9  8b0f             MOV CX,word ptr [BX]
1018:83cb  8bd8             MOV BX,AX
1018:83cd  898f5895         MOV word ptr [BX + 0x9558],CX
1018:83d1  8bdf             MOV BX,DI
1018:83d3  039e52ff         ADD BX,word ptr [BP + 0xff52]
1018:83d7  81eba86a         SUB BX,0x6aa8
1018:83db  899e4cff         MOV word ptr [BP + 0xff4c],BX
1018:83df  8c9e4eff         MOV word ptr [BP + 0xff4e],DS
1018:83e3  8b0f             MOV CX,word ptr [BX]
1018:83e5  8bd8             MOV BX,AX
1018:83e7  898f8894         MOV word ptr [BX + 0x9488],CX
1018:83eb  c787389a0000     MOV word ptr [BX + 0x9a38],0x0
1018:83f1  8bdf             MOV BX,DI
1018:83f3  039e52ff         ADD BX,word ptr [BP + 0xff52]
1018:83f7  8b8fa84e         MOV CX,word ptr [BX + 0x4ea8]
1018:83fb  80e1f2           AND CL,0xf2
1018:83fe  8d97a84e         LEA DX,[BX + 0x4ea8]
1018:8402  8bd8             MOV BX,AX
1018:8404  898fa84e         MOV word ptr [BX + 0x4ea8],CX
1018:8408  8bda             MOV BX,DX
1018:840a  8b0f             MOV CX,word ptr [BX]
1018:840c  8bd8             MOV BX,AX
1018:840e  80c902           OR CL,0x2
1018:8411  898fa84e         MOV word ptr [BX + 0x4ea8],CX
1018:8415  66837ef400       CMP dword ptr [BP + -0xc],0x0
1018:841a  750c             JNZ 0x1018:8428
LAB_1018_841c:
1018:841c  b80100           MOV AX,0x1
LAB_1018_841f:
1018:841f  16               PUSH SS
1018:8420  1f               POP DS
1018:8421  5e               POP SI
1018:8422  5f               POP DI
1018:8423  c9               LEAVE
1018:8424  ca0600           RETF 0x6
LAB_1018_8428:
1018:8428  16               PUSH SS
1018:8429  1f               POP DS
1018:842a  6a04             PUSH 0x4
1018:842c  681810           PUSH 0x1018
1018:842f  685caf           PUSH -0x50a4
1018:8432  66ff76f4         PUSH dword ptr [BP + -0xc]
1018:8436  9a98120010       CALLF 0x1000:1298
1018:843b  83c40a           ADD SP,0xa
1018:843e  0bc0             OR AX,AX
1018:8440  743a             JZ 0x1018:847c
1018:8442  833e740200       CMP word ptr [0x274],0x0
1018:8447  742a             JZ 0x1018:8473
1018:8449  56               PUSH SI
1018:844a  681810           PUSH 0x1018
1018:844d  6862af           PUSH -0x509e
LAB_1018_8450:
1018:8450  8d8658ff         LEA AX,[BP + 0xff58]
1018:8454  16               PUSH SS
1018:8455  50               PUSH AX
1018:8456  9ac6070010       CALLF 0x1000:07c6
1018:845b  83c40a           ADD SP,0xa
1018:845e  6a00             PUSH 0x0
1018:8460  8d8658ff         LEA AX,[BP + 0xff58]
1018:8464  16               PUSH SS
1018:8465  50               PUSH AX
1018:8466  681810           PUSH 0x1018
1018:8469  6886af           PUSH -0x507a
1018:846c  6a30             PUSH 0x30
1018:846e  9aec00f012       CALLF 0x12f0:00ec
LAB_1018_8473:
1018:8473  b8ffff           MOV AX,0xffff
1018:8476  5e               POP SI
1018:8477  5f               POP DI
1018:8478  c9               LEAVE
1018:8479  ca0600           RETF 0x6
LAB_1018_847c:
1018:847c  8346f404         ADD word ptr [BP + -0xc],0x4
1018:8480  1bc0             SBB AX,AX
1018:8482  256c00           AND AX,0x6c
1018:8485  0146f6           ADD word ptr [BP + -0xa],AX
1018:8488  c45ef4           LES BX,[BP + -0xc]
1018:848b  66268b07         MOV EAX,dword ptr ES:[BX]
1018:848f  668946e4         MOV dword ptr [BP + -0x1c],EAX
1018:8493  8bc3             MOV AX,BX
1018:8495  8cc2             MOV DX,ES
1018:8497  051400           ADD AX,0x14
1018:849a  1bc9             SBB CX,CX
1018:849c  81e16c00         AND CX,0x6c
1018:84a0  03d1             ADD DX,CX
1018:84a2  8bd8             MOV BX,AX
1018:84a4  8ec2             MOV ES,DX
1018:84a6  66268b07         MOV EAX,dword ptr ES:[BX]
1018:84aa  668946e0         MOV dword ptr [BP + -0x20],EAX
1018:84ae  8cc1             MOV CX,ES
1018:84b0  8e4608           MOV ES,word ptr [BP + 0x8]
1018:84b3  8bd3             MOV DX,BX
1018:84b5  8bdf             MOV BX,DI
1018:84b7  039e52ff         ADD BX,word ptr [BP + 0xff52]
1018:84bb  268987e892       MOV word ptr ES:[BX + 0x92e8],AX
1018:84c0  899648ff         MOV word ptr [BP + 0xff48],DX
1018:84c4  898e4aff         MOV word ptr [BP + 0xff4a],CX
1018:84c8  8bc2             MOV AX,DX
1018:84ca  8bd1             MOV DX,CX
1018:84cc  050400           ADD AX,0x4
1018:84cf  1bc9             SBB CX,CX
1018:84d1  81e16c00         AND CX,0x6c
1018:84d5  03d1             ADD DX,CX
1018:84d7  8cc1             MOV CX,ES
1018:84d9  8ec2             MOV ES,DX
1018:84db  8bd3             MOV DX,BX
1018:84dd  8bd8             MOV BX,AX
1018:84df  899644ff         MOV word ptr [BP + 0xff44],DX
1018:84e3  898e46ff         MOV word ptr [BP + 0xff46],CX
1018:84e7  66268b07         MOV EAX,dword ptr ES:[BX]
1018:84eb  668946fc         MOV dword ptr [BP + -0x4],EAX
1018:84ef  8cc1             MOV CX,ES
1018:84f1  899e40ff         MOV word ptr [BP + 0xff40],BX
1018:84f5  8c8642ff         MOV word ptr [BP + 0xff42],ES
1018:84f9  c49e44ff         LES BX,[BP + 0xff44]
1018:84fd  2689874891       MOV word ptr ES:[BX + 0x9148],AX
1018:8502  8b8640ff         MOV AX,word ptr [BP + 0xff40]
1018:8506  8b9642ff         MOV DX,word ptr [BP + 0xff42]
1018:850a  050400           ADD AX,0x4
1018:850d  1bc9             SBB CX,CX
1018:850f  81e16c00         AND CX,0x6c
1018:8513  03d1             ADD DX,CX
1018:8515  8bd8             MOV BX,AX
1018:8517  8ec2             MOV ES,DX
1018:8519  66268b07         MOV EAX,dword ptr ES:[BX]
1018:851d  668946d8         MOV dword ptr [BP + -0x28],EAX
1018:8521  8cc1             MOV CX,ES
1018:8523  899e3cff         MOV word ptr [BP + 0xff3c],BX
1018:8527  8c863eff         MOV word ptr [BP + 0xff3e],ES
1018:852b  c49e44ff         LES BX,[BP + 0xff44]
1018:852f  2689871892       MOV word ptr ES:[BX + 0x9218],AX
1018:8534  8b863cff         MOV AX,word ptr [BP + 0xff3c]
1018:8538  8b963eff         MOV DX,word ptr [BP + 0xff3e]
1018:853c  050400           ADD AX,0x4
1018:853f  1bc9             SBB CX,CX
1018:8541  81e16c00         AND CX,0x6c
1018:8545  03d1             ADD DX,CX
1018:8547  8bd8             MOV BX,AX
1018:8549  8ec2             MOV ES,DX
1018:854b  66268b07         MOV EAX,dword ptr ES:[BX]
1018:854f  668946dc         MOV dword ptr [BP + -0x24],EAX
1018:8553  66898638ff       MOV dword ptr [BP + 0xff38],EAX
1018:8558  8bc3             MOV AX,BX
1018:855a  8cc2             MOV DX,ES
1018:855c  050400           ADD AX,0x4
1018:855f  1bc9             SBB CX,CX
1018:8561  81e16c00         AND CX,0x6c
1018:8565  03d1             ADD DX,CX
1018:8567  8946e8           MOV word ptr [BP + -0x18],AX
1018:856a  8956ea           MOV word ptr [BP + -0x16],DX
1018:856d  8b8638ff         MOV AX,word ptr [BP + 0xff38]
1018:8571  c49e44ff         LES BX,[BP + 0xff44]
1018:8575  268987b893       MOV word ptr ES:[BX + 0x93b8],AX
1018:857a  66ff76d8         PUSH dword ptr [BP + -0x28]
1018:857e  668b46dc         MOV EAX,dword ptr [BP + -0x24]
1018:8582  66f766fc         MUL dword ptr [BP + -0x4]
1018:8586  668946f0         MOV dword ptr [BP + -0x10],EAX
1018:858a  8b56f2           MOV DX,word ptr [BP + -0xe]
1018:858d  52               PUSH DX
1018:858e  50               PUSH AX
1018:858f  898634ff         MOV word ptr [BP + 0xff34],AX
1018:8593  899636ff         MOV word ptr [BP + 0xff36],DX
1018:8597  6658             POP EAX
1018:8599  6659             POP ECX
1018:859b  66f7e1           MUL ECX
1018:859e  668946ec         MOV dword ptr [BP + -0x14],EAX
1018:85a2  668b46e0         MOV EAX,dword ptr [BP + -0x20]
1018:85a6  668946f8         MOV dword ptr [BP + -0x8],EAX
1018:85aa  f68634ff01       TEST byte ptr [BP + 0xff34],0x1
1018:85af  7404             JZ 0x1018:85b5
1018:85b1  66ff46f0         INC dword ptr [BP + -0x10]
LAB_1018_85b5:
1018:85b5  f646ec01         TEST byte ptr [BP + -0x14],0x1
1018:85b9  7404             JZ 0x1018:85bf
1018:85bb  66ff46ec         INC dword ptr [BP + -0x14]
LAB_1018_85bf:
1018:85bf  f646f801         TEST byte ptr [BP + -0x8],0x1
1018:85c3  7404             JZ 0x1018:85c9
1018:85c5  66ff46f8         INC dword ptr [BP + -0x8]
LAB_1018_85c9:
1018:85c9  668b46e8         MOV EAX,dword ptr [BP + -0x18]
1018:85cd  8bdf             MOV BX,DI
1018:85cf  039e50ff         ADD BX,word ptr [BP + 0xff50]
1018:85d3  8e4608           MOV ES,word ptr [BP + 0x8]
1018:85d6  66268987789d     MOV dword ptr ES:[BX + 0x9d78],EAX
1018:85dc  668b46f0         MOV EAX,dword ptr [BP + -0x10]
1018:85e0  6603c0           ADD EAX,EAX
1018:85e3  66898630ff       MOV dword ptr [BP + 0xff30],EAX
1018:85e8  8b9632ff         MOV DX,word ptr [BP + 0xff32]
1018:85ec  0346e8           ADD AX,word ptr [BP + -0x18]
1018:85ef  83d200           ADC DX,0x0
1018:85f2  b96800           MOV CX,0x68
1018:85f5  d3e2             SHL DX,CL
1018:85f7  0356ea           ADD DX,word ptr [BP + -0x16]
1018:85fa  268987189f       MOV word ptr ES:[BX + 0x9f18],AX
1018:85ff  2689971a9f       MOV word ptr ES:[BX + 0x9f1a],DX
1018:8604  89862cff         MOV word ptr [BP + 0xff2c],AX
1018:8608  89962eff         MOV word ptr [BP + 0xff2e],DX
1018:860c  8b8630ff         MOV AX,word ptr [BP + 0xff30]
1018:8610  8b9632ff         MOV DX,word ptr [BP + 0xff32]
1018:8614  03862cff         ADD AX,word ptr [BP + 0xff2c]
1018:8618  83d200           ADC DX,0x0
1018:861b  d3e2             SHL DX,CL
1018:861d  03962eff         ADD DX,word ptr [BP + 0xff2e]
1018:8621  268987b8a0       MOV word ptr ES:[BX + 0xa0b8],AX
1018:8626  268997baa0       MOV word ptr ES:[BX + 0xa0ba],DX
1018:862b  898628ff         MOV word ptr [BP + 0xff28],AX
1018:862f  89962aff         MOV word ptr [BP + 0xff2a],DX
1018:8633  8b46ec           MOV AX,word ptr [BP + -0x14]
1018:8636  8b56ee           MOV DX,word ptr [BP + -0x12]
1018:8639  03c0             ADD AX,AX
1018:863b  13d2             ADC DX,DX
1018:863d  038628ff         ADD AX,word ptr [BP + 0xff28]
1018:8641  83d200           ADC DX,0x0
1018:8644  d3e2             SHL DX,CL
1018:8646  03962aff         ADD DX,word ptr [BP + 0xff2a]
1018:864a  26898758a2       MOV word ptr ES:[BX + 0xa258],AX
1018:864f  2689975aa2       MOV word ptr ES:[BX + 0xa25a],DX
1018:8654  898624ff         MOV word ptr [BP + 0xff24],AX
1018:8658  899626ff         MOV word ptr [BP + 0xff26],DX
1018:865c  668b46f8         MOV EAX,dword ptr [BP + -0x8]
1018:8660  6603c0           ADD EAX,EAX
1018:8663  66898620ff       MOV dword ptr [BP + 0xff20],EAX
1018:8668  8b9622ff         MOV DX,word ptr [BP + 0xff22]
1018:866c  038624ff         ADD AX,word ptr [BP + 0xff24]
1018:8670  83d200           ADC DX,0x0
1018:8673  d3e2             SHL DX,CL
1018:8675  039626ff         ADD DX,word ptr [BP + 0xff26]
1018:8679  268987f8a3       MOV word ptr ES:[BX + 0xa3f8],AX
1018:867e  268997faa3       MOV word ptr ES:[BX + 0xa3fa],DX
1018:8683  89861cff         MOV word ptr [BP + 0xff1c],AX
1018:8687  89961eff         MOV word ptr [BP + 0xff1e],DX
1018:868b  8b8620ff         MOV AX,word ptr [BP + 0xff20]
1018:868f  8b9622ff         MOV DX,word ptr [BP + 0xff22]
1018:8693  03861cff         ADD AX,word ptr [BP + 0xff1c]
1018:8697  83d200           ADC DX,0x0
1018:869a  d3e2             SHL DX,CL
1018:869c  03961eff         ADD DX,word ptr [BP + 0xff1e]
1018:86a0  26898798a5       MOV word ptr ES:[BX + 0xa598],AX
1018:86a5  2689979aa5       MOV word ptr ES:[BX + 0xa59a],DX
1018:86aa  898618ff         MOV word ptr [BP + 0xff18],AX
1018:86ae  89961aff         MOV word ptr [BP + 0xff1a],DX
1018:86b2  8b8620ff         MOV AX,word ptr [BP + 0xff20]
1018:86b6  8b9622ff         MOV DX,word ptr [BP + 0xff22]
1018:86ba  038618ff         ADD AX,word ptr [BP + 0xff18]
1018:86be  83d200           ADC DX,0x0
1018:86c1  d3e2             SHL DX,CL
1018:86c3  03961aff         ADD DX,word ptr [BP + 0xff1a]
1018:86c7  26898738a7       MOV word ptr ES:[BX + 0xa738],AX
1018:86cc  2689973aa7       MOV word ptr ES:[BX + 0xa73a],DX
1018:86d1  898614ff         MOV word ptr [BP + 0xff14],AX
1018:86d5  899616ff         MOV word ptr [BP + 0xff16],DX
1018:86d9  8b8620ff         MOV AX,word ptr [BP + 0xff20]
1018:86dd  8b9622ff         MOV DX,word ptr [BP + 0xff22]
1018:86e1  038614ff         ADD AX,word ptr [BP + 0xff14]
1018:86e5  83d200           ADC DX,0x0
1018:86e8  d3e2             SHL DX,CL
1018:86ea  039616ff         ADD DX,word ptr [BP + 0xff16]
1018:86ee  268987d8a8       MOV word ptr ES:[BX + 0xa8d8],AX
1018:86f3  268997daa8       MOV word ptr ES:[BX + 0xa8da],DX
1018:86f8  898610ff         MOV word ptr [BP + 0xff10],AX
1018:86fc  899612ff         MOV word ptr [BP + 0xff12],DX
1018:8700  8b8620ff         MOV AX,word ptr [BP + 0xff20]
1018:8704  8b9622ff         MOV DX,word ptr [BP + 0xff22]
1018:8708  038610ff         ADD AX,word ptr [BP + 0xff10]
1018:870c  83d200           ADC DX,0x0
1018:870f  d3e2             SHL DX,CL
1018:8711  039612ff         ADD DX,word ptr [BP + 0xff12]
1018:8715  26898778aa       MOV word ptr ES:[BX + 0xaa78],AX
1018:871a  2689977aaa       MOV word ptr ES:[BX + 0xaa7a],DX
1018:871f  8bc8             MOV CX,AX
1018:8721  8bda             MOV BX,DX
1018:8723  8b46e0           MOV AX,word ptr [BP + -0x20]
1018:8726  8b56e2           MOV DX,word ptr [BP + -0x1e]
1018:8729  03c0             ADD AX,AX
1018:872b  13d2             ADC DX,DX
1018:872d  03c0             ADD AX,AX
1018:872f  13d2             ADC DX,DX
1018:8731  898e0cff         MOV word ptr [BP + 0xff0c],CX
1018:8735  899e0eff         MOV word ptr [BP + 0xff0e],BX
1018:8739  03c1             ADD AX,CX
1018:873b  83d200           ADC DX,0x0
1018:873e  b96800           MOV CX,0x68
1018:8741  d3e2             SHL DX,CL
1018:8743  03d3             ADD DX,BX
1018:8745  2b46f4           SUB AX,word ptr [BP + -0xc]
1018:8748  1b56f6           SBB DX,word ptr [BP + -0xa]
1018:874b  8946fc           MOV word ptr [BP + -0x4],AX
1018:874e  8956fe           MOV word ptr [BP + -0x2],DX
1018:8751  0bd2             OR DX,DX
1018:8753  0f8cfb01         JL 0x1018:8952
1018:8757  668b46e4         MOV EAX,dword ptr [BP + -0x1c]
1018:875b  663946fc         CMP dword ptr [BP + -0x4],EAX
1018:875f  0f8def01         JGE 0x1018:8952
1018:8763  8b4ee0           MOV CX,word ptr [BP + -0x20]
1018:8766  33c0             XOR AX,AX
1018:8768  8946fe           MOV word ptr [BP + -0x2],AX
1018:876b  8946f0           MOV word ptr [BP + -0x10],AX
1018:876e  8946f2           MOV word ptr [BP + -0xe],AX
1018:8771  8946fa           MOV word ptr [BP + -0x6],AX
1018:8774  3bc8             CMP CX,AX
1018:8776  0f8ec700         JLE 0x1018:8841
1018:877a  894ef4           MOV word ptr [BP + -0xc],CX
1018:877d  8bc6             MOV AX,SI
1018:877f  c1e002           SHL AX,0x2
1018:8782  8bdf             MOV BX,DI
1018:8784  8e4608           MOV ES,word ptr [BP + 0x8]
1018:8787  81eb8855         SUB BX,0x5588
1018:878b  03d8             ADD BX,AX
1018:878d  66268b0f         MOV ECX,dword ptr ES:[BX]
1018:8791  66898e08ff       MOV dword ptr [BP + 0xff08],ECX
1018:8796  8d9dd89b         LEA BX,[DI + 0x9bd8]
1018:879a  03d8             ADD BX,AX
1018:879c  66268b07         MOV EAX,dword ptr ES:[BX]
1018:87a0  66898604ff       MOV dword ptr [BP + 0xff04],EAX
LAB_1018_87a5:
1018:87a5  8b46fa           MOV AX,word ptr [BP + -0x6]
1018:87a8  99               CWD
1018:87a9  03c0             ADD AX,AX
1018:87ab  13d2             ADC DX,DX
1018:87ad  03c0             ADD AX,AX
1018:87af  13d2             ADC DX,DX
1018:87b1  038608ff         ADD AX,word ptr [BP + 0xff08]
1018:87b5  83d200           ADC DX,0x0
1018:87b8  b96800           MOV CX,0x68
1018:87bb  d3e2             SHL DX,CL
1018:87bd  03960aff         ADD DX,word ptr [BP + 0xff0a]
1018:87c1  8bd8             MOV BX,AX
1018:87c3  8ec2             MOV ES,DX
1018:87c5  66268b07         MOV EAX,dword ptr ES:[BX]
1018:87c9  268b5702         MOV DX,word ptr ES:[BX + 0x2]
1018:87cd  668946fc         MOV dword ptr [BP + -0x4],EAX
1018:87d1  83fa00           CMP DX,0x0
1018:87d4  0f8c8000         JL 0x1018:8858
1018:87d8  668b46e4         MOV EAX,dword ptr [BP + -0x1c]
1018:87dc  663946fc         CMP dword ptr [BP + -0x4],EAX
1018:87e0  7d76             JGE 0x1018:8858
1018:87e2  66837efc00       CMP dword ptr [BP + -0x4],0x0
1018:87e7  744b             JZ 0x1018:8834
1018:87e9  8b46fc           MOV AX,word ptr [BP + -0x4]
1018:87ec  8b56fe           MOV DX,word ptr [BP + -0x2]
1018:87ef  038604ff         ADD AX,word ptr [BP + 0xff04]
1018:87f3  83d200           ADC DX,0x0
1018:87f6  d3e2             SHL DX,CL
1018:87f8  039606ff         ADD DX,word ptr [BP + 0xff06]
1018:87fc  8946f6           MOV word ptr [BP + -0xa],AX
1018:87ff  8956f8           MOV word ptr [BP + -0x8],DX
1018:8802  8ec2             MOV ES,DX
1018:8804  8bd8             MOV BX,AX
1018:8806  6626833f28       CMP dword ptr ES:[BX],0x28
1018:880b  7405             JZ 0x1018:8812
1018:880d  ff46f2           INC word ptr [BP + -0xe]
1018:8810  eb22             JMP 0x1018:8834
LAB_1018_8812:
1018:8812  66268b4708       MOV EAX,dword ptr ES:[BX + 0x8]
1018:8817  268b570a         MOV DX,word ptr ES:[BX + 0xa]
1018:881b  668946fc         MOV dword ptr [BP + -0x4],EAX
1018:881f  6626837f0400     CMP dword ptr ES:[BX + 0x4],0x0
1018:8825  7e0a             JLE 0x1018:8831
1018:8827  0bd2             OR DX,DX
1018:8829  7f09             JG 0x1018:8834
1018:882b  7c04             JL 0x1018:8831
1018:882d  0bc0             OR AX,AX
1018:882f  7503             JNZ 0x1018:8834
LAB_1018_8831:
1018:8831  ff46f0           INC word ptr [BP + -0x10]
LAB_1018_8834:
1018:8834  8b46f4           MOV AX,word ptr [BP + -0xc]
1018:8837  ff46fa           INC word ptr [BP + -0x6]
1018:883a  3946fa           CMP word ptr [BP + -0x6],AX
1018:883d  0f8c64ff         JL 0x1018:87a5
LAB_1018_8841:
1018:8841  8b7ef2           MOV DI,word ptr [BP + -0xe]
1018:8844  833e740200       CMP word ptr [0x274],0x0
1018:8849  746f             JZ 0x1018:88ba
1018:884b  8b4ef0           MOV CX,word ptr [BP + -0x10]
1018:884e  0bff             OR DI,DI
1018:8850  751a             JNZ 0x1018:886c
1018:8852  0bc9             OR CX,CX
1018:8854  7516             JNZ 0x1018:886c
1018:8856  eb62             JMP 0x1018:88ba
LAB_1018_8858:
1018:8858  833e740200       CMP word ptr [0x274],0x0
1018:885d  0f8412fc         JZ 0x1018:8473
1018:8861  56               PUSH SI
1018:8862  681810           PUSH 0x1018
1018:8865  68baaf           PUSH -0x5046
1018:8868  e9e5fb           JMP 0x1018:8450
LAB_1018_886c:
1018:886c  0bff             OR DI,DI
1018:886e  740c             JZ 0x1018:887c
1018:8870  57               PUSH DI
1018:8871  ff760a           PUSH word ptr [BP + 0xa]
1018:8874  681810           PUSH 0x1018
1018:8877  68e2af           PUSH -0x501e
1018:887a  eb1b             JMP 0x1018:8897
LAB_1018_887c:
1018:887c  0bc9             OR CX,CX
1018:887e  740c             JZ 0x1018:888c
1018:8880  51               PUSH CX
1018:8881  ff760a           PUSH word ptr [BP + 0xa]
1018:8884  681810           PUSH 0x1018
1018:8887  6816b0           PUSH -0x4fea
1018:888a  eb0b             JMP 0x1018:8897
LAB_1018_888c:
1018:888c  6a00             PUSH 0x0
1018:888e  ff760a           PUSH word ptr [BP + 0xa]
1018:8891  681810           PUSH 0x1018
1018:8894  6834b0           PUSH -0x4fcc
LAB_1018_8897:
1018:8897  8d8658ff         LEA AX,[BP + 0xff58]
1018:889b  16               PUSH SS
1018:889c  50               PUSH AX
1018:889d  9ac6070010       CALLF 0x1000:07c6
1018:88a2  83c40c           ADD SP,0xc
1018:88a5  6a00             PUSH 0x0
1018:88a7  8d8658ff         LEA AX,[BP + 0xff58]
1018:88ab  16               PUSH SS
1018:88ac  50               PUSH AX
1018:88ad  681810           PUSH 0x1018
1018:88b0  6886af           PUSH -0x507a
1018:88b3  6a30             PUSH 0x30
1018:88b5  9aec00f012       CALLF 0x12f0:00ec
LAB_1018_88ba:
1018:88ba  0bff             OR DI,DI
1018:88bc  7406             JZ 0x1018:88c4
1018:88be  b8ffff           MOV AX,0xffff
1018:88c1  e95bfb           JMP 0x1018:841f
LAB_1018_88c4:
1018:88c4  c57e06           LDS DI,[BP + 0x6]
1018:88c7  8bdf             MOV BX,DI
1018:88c9  039e52ff         ADD BX,word ptr [BP + 0xff52]
1018:88cd  c78728960000     MOV word ptr [BX + 0x9628],0x0
1018:88d3  668b85d004       MOV EAX,dword ptr [DI + 0x4d0]
1018:88d8  8bdf             MOV BX,DI
1018:88da  039e50ff         ADD BX,word ptr [BP + 0xff50]
1018:88de  6689879898       MOV dword ptr [BX + 0x9898],EAX
1018:88e3  8d9d8894         LEA BX,[DI + 0x9488]
1018:88e7  039e52ff         ADD BX,word ptr [BP + 0xff52]
1018:88eb  8b07             MOV AX,word ptr [BX]
1018:88ed  898602ff         MOV word ptr [BP + 0xff02],AX
1018:88f1  0bc0             OR AX,AX
1018:88f3  7c10             JL 0x1018:8905
1018:88f5  8d9d4891         LEA BX,[DI + 0x9148]
1018:88f9  039e52ff         ADD BX,word ptr [BP + 0xff52]
1018:88fd  8b07             MOV AX,word ptr [BX]
1018:88ff  398602ff         CMP word ptr [BP + 0xff02],AX
1018:8903  7e0c             JLE 0x1018:8911
LAB_1018_8905:
1018:8905  8bdf             MOV BX,DI
1018:8907  039e52ff         ADD BX,word ptr [BP + 0xff52]
1018:890b  c78788940000     MOV word ptr [BX + 0x9488],0x0
LAB_1018_8911:
1018:8911  8b9e4cff         MOV BX,word ptr [BP + 0xff4c]
1018:8915  833f00           CMP word ptr [BX],0x0
1018:8918  7c12             JL 0x1018:892c
1018:891a  8d9d1892         LEA BX,[DI + 0x9218]
1018:891e  039e52ff         ADD BX,word ptr [BP + 0xff52]
1018:8922  8b07             MOV AX,word ptr [BX]
1018:8924  8b9e4cff         MOV BX,word ptr [BP + 0xff4c]
1018:8928  3907             CMP word ptr [BX],AX
1018:892a  7e0c             JLE 0x1018:8938
LAB_1018_892c:
1018:892c  8bdf             MOV BX,DI
1018:892e  039e52ff         ADD BX,word ptr [BP + 0xff52]
1018:8932  c78758950000     MOV word ptr [BX + 0x9558],0x0
LAB_1018_8938:
1018:8938  8bdf             MOV BX,DI
1018:893a  039e52ff         ADD BX,word ptr [BP + 0xff52]
1018:893e  8b87a84e         MOV AX,word ptr [BX + 0x4ea8]
1018:8942  0c04             OR AL,0x4
1018:8944  8bdf             MOV BX,DI
1018:8946  039e52ff         ADD BX,word ptr [BP + 0xff52]
1018:894a  8987a84e         MOV word ptr [BX + 0x4ea8],AX
1018:894e  e9cbfa           JMP 0x1018:841c
LAB_1018_8952:
1018:8952  833e740200       CMP word ptr [0x274],0x0
1018:8957  0f8418fb         JZ 0x1018:8473
1018:895b  56               PUSH SI
1018:895c  681810           PUSH 0x1018
1018:895f  6890af           PUSH -0x5070
1018:8962  e9ebfa           JMP 0x1018:8450
LAB_1018_8966:
1018:8966  33c0             XOR AX,AX
1018:8968  5e               POP SI
1018:8969  5f               POP DI
1018:896a  c9               LEAVE
1018:896b  ca0600           RETF 0x6

; ==== anim_LoadPendingPack ====
1018:896e  c8040000         ENTER 0x4,0x0
1018:8972  57               PUSH DI
1018:8973  56               PUSH SI
1018:8974  8b7e0a           MOV DI,word ptr [BP + 0xa]
1018:8977  83ff01           CMP DI,0x1
1018:897a  0f8c1001         JL 0x1018:8a8e
1018:897e  83ff68           CMP DI,0x68
1018:8981  0f8d0901         JGE 0x1018:8a8e
1018:8985  c45e06           LES BX,[BP + 0x6]
1018:8988  8bf3             MOV SI,BX
1018:898a  8bc7             MOV AX,DI
1018:898c  03c7             ADD AX,DI
1018:898e  8946fe           MOV word ptr [BP + -0x2],AX
1018:8991  03f0             ADD SI,AX
1018:8993  26f684a84e04     TEST byte ptr ES:[SI + 0x4ea8],0x4
1018:8999  7509             JNZ 0x1018:89a4
1018:899b  b8ffff           MOV AX,0xffff
1018:899e  5e               POP SI
1018:899f  5f               POP DI
1018:89a0  c9               LEAVE
1018:89a1  ca0600           RETF 0x6
LAB_1018_89a4:
1018:89a4  8db7b82b         LEA SI,[BX + 0x2bb8]
1018:89a8  03f0             ADD SI,AX
1018:89aa  268b04           MOV AX,word ptr ES:[SI]
1018:89ad  8bf3             MOV SI,BX
1018:89af  0376fe           ADD SI,word ptr [BP + -0x2]
1018:89b2  2689848894       MOV word ptr ES:[SI + 0x9488],AX
1018:89b7  8bc6             MOV AX,SI
1018:89b9  8db7882c         LEA SI,[BX + 0x2c88]
1018:89bd  0376fe           ADD SI,word ptr [BP + -0x2]
1018:89c0  268b0c           MOV CX,word ptr ES:[SI]
1018:89c3  8bf0             MOV SI,AX
1018:89c5  49               DEC CX
1018:89c6  26898c5895       MOV word ptr ES:[SI + 0x9558],CX
1018:89cb  8bf3             MOV SI,BX
1018:89cd  0376fe           ADD SI,word ptr [BP + -0x2]
1018:89d0  2683bc889400     CMP word ptr ES:[SI + 0x9488],0x0
1018:89d6  7c16             JL 0x1018:89ee
1018:89d8  8bf3             MOV SI,BX
1018:89da  0376fe           ADD SI,word ptr [BP + -0x2]
1018:89dd  268b848894       MOV AX,word ptr ES:[SI + 0x9488]
1018:89e2  8db74891         LEA SI,[BX + 0x9148]
1018:89e6  0376fe           ADD SI,word ptr [BP + -0x2]
1018:89e9  263b04           CMP AX,word ptr ES:[SI]
1018:89ec  7c0c             JL 0x1018:89fa
LAB_1018_89ee:
1018:89ee  8bf3             MOV SI,BX
1018:89f0  0376fe           ADD SI,word ptr [BP + -0x2]
1018:89f3  26c78488940000   MOV word ptr ES:[SI + 0x9488],0x0
LAB_1018_89fa:
1018:89fa  8db75895         LEA SI,[BX + 0x9558]
1018:89fe  0376fe           ADD SI,word ptr [BP + -0x2]
1018:8a01  268b04           MOV AX,word ptr ES:[SI]
1018:8a04  8946fc           MOV word ptr [BP + -0x4],AX
1018:8a07  0bc0             OR AX,AX
1018:8a09  7c0f             JL 0x1018:8a1a
1018:8a0b  8db71892         LEA SI,[BX + 0x9218]
1018:8a0f  0376fe           ADD SI,word ptr [BP + -0x2]
1018:8a12  268b04           MOV AX,word ptr ES:[SI]
1018:8a15  3946fc           CMP word ptr [BP + -0x4],AX
1018:8a18  7c0c             JL 0x1018:8a26
LAB_1018_8a1a:
1018:8a1a  8bf3             MOV SI,BX
1018:8a1c  0376fe           ADD SI,word ptr [BP + -0x2]
1018:8a1f  26c78458950000   MOV word ptr ES:[SI + 0x9558],0x0
LAB_1018_8a26:
1018:8a26  8bf3             MOV SI,BX
1018:8a28  0376fe           ADD SI,word ptr [BP + -0x2]
1018:8a2b  268b8ca84e       MOV CX,word ptr ES:[SI + 0x4ea8]
1018:8a30  8bf3             MOV SI,BX
1018:8a32  0376fe           ADD SI,word ptr [BP + -0x2]
1018:8a35  2683bc889400     CMP word ptr ES:[SI + 0x9488],0x0
1018:8a3b  7e0f             JLE 0x1018:8a4c
1018:8a3d  8bf3             MOV SI,BX
1018:8a3f  0376fe           ADD SI,word ptr [BP + -0x2]
1018:8a42  268b84a84e       MOV AX,word ptr ES:[SI + 0x4ea8]
1018:8a47  0c08             OR AL,0x8
1018:8a49  eb0d             JMP 0x1018:8a58
LAB_1018_8a4c:
1018:8a4c  8bf3             MOV SI,BX
1018:8a4e  0376fe           ADD SI,word ptr [BP + -0x2]
1018:8a51  268b84a84e       MOV AX,word ptr ES:[SI + 0x4ea8]
1018:8a56  24f7             AND AL,0xf7
LAB_1018_8a58:
1018:8a58  8bf3             MOV SI,BX
1018:8a5a  0376fe           ADD SI,word ptr [BP + -0x2]
1018:8a5d  268984a84e       MOV word ptr ES:[SI + 0x4ea8],AX
1018:8a62  8bf3             MOV SI,BX
1018:8a64  0376fe           ADD SI,word ptr [BP + -0x2]
1018:8a67  26398ca84e       CMP word ptr ES:[SI + 0x4ea8],CX
1018:8a6c  7416             JZ 0x1018:8a84
1018:8a6e  8bf3             MOV SI,BX
1018:8a70  0376fe           ADD SI,word ptr [BP + -0x2]
1018:8a73  268b84a84e       MOV AX,word ptr ES:[SI + 0x4ea8]
1018:8a78  0c02             OR AL,0x2
1018:8a7a  8bf3             MOV SI,BX
1018:8a7c  0376fe           ADD SI,word ptr [BP + -0x2]
1018:8a7f  268984a84e       MOV word ptr ES:[SI + 0x4ea8],AX
LAB_1018_8a84:
1018:8a84  b80100           MOV AX,0x1
1018:8a87  5e               POP SI
1018:8a88  5f               POP DI
1018:8a89  c9               LEAVE
1018:8a8a  ca0600           RETF 0x6
LAB_1018_8a8e:
1018:8a8e  33c0             XOR AX,AX
1018:8a90  5e               POP SI
1018:8a91  5f               POP DI
1018:8a92  c9               LEAVE
1018:8a93  ca0600           RETF 0x6

; ==== stage_UploadBackground ====
1018:8a96  c8140000         ENTER 0x14,0x0
1018:8a9a  57               PUSH DI
1018:8a9b  56               PUSH SI
1018:8a9c  8b7606           MOV SI,word ptr [BP + 0x6]
1018:8a9f  662bc0           SUB EAX,EAX
1018:8aa2  668946fc         MOV dword ptr [BP + -0x4],EAX
1018:8aa6  8e4608           MOV ES,word ptr [BP + 0x8]
1018:8aa9  263984f848       CMP word ptr ES:[SI + 0x48f8],AX
1018:8aae  7425             JZ 0x1018:8ad5
1018:8ab0  26ffb4f848       PUSH word ptr ES:[SI + 0x48f8]
1018:8ab5  9a2800f012       CALLF 0x12f0:0028
1018:8aba  6a01             PUSH 0x1
1018:8abc  8e4608           MOV ES,word ptr [BP + 0x8]
1018:8abf  26ffb4f848       PUSH word ptr ES:[SI + 0x48f8]
1018:8ac4  6aff             PUSH -0x1
1018:8ac6  26c49c2804       LES BX,ES:[SI + 0x428]
1018:8acb  6626ff770c       PUSH dword ptr ES:[BX + 0xc]
1018:8ad0  9ae0611010       CALLF 0x1010:61e0
LAB_1018_8ad5:
1018:8ad5  8e4608           MOV ES,word ptr [BP + 0x8]
1018:8ad8  2683bc202900     CMP word ptr ES:[SI + 0x2920],0x0
1018:8ade  7410             JZ 0x1018:8af0
1018:8ae0  26ffb42029       PUSH word ptr ES:[SI + 0x2920]
1018:8ae5  9a2400f012       CALLF 0x12f0:0024
1018:8aea  8946fc           MOV word ptr [BP + -0x4],AX
1018:8aed  8956fe           MOV word ptr [BP + -0x2],DX
LAB_1018_8af0:
1018:8af0  8e4608           MOV ES,word ptr [BP + 0x8]
1018:8af3  268b842029       MOV AX,word ptr ES:[SI + 0x2920]
1018:8af8  268984f848       MOV word ptr ES:[SI + 0x48f8],AX
1018:8afd  26c78420290000   MOV word ptr ES:[SI + 0x2920],0x0
1018:8b04  668b46fc         MOV EAX,dword ptr [BP + -0x4]
1018:8b08  66268984c849     MOV dword ptr ES:[SI + 0x49c8],EAX
1018:8b0e  662bc0           SUB EAX,EAX
1018:8b11  66268984684b     MOV dword ptr ES:[SI + 0x4b68],EAX
1018:8b17  a3380a           MOV [0xa38],AX
1018:8b1a  26c78418518002   MOV word ptr ES:[SI + 0x5118],0x280
1018:8b21  26c784e851e001   MOV word ptr ES:[SI + 0x51e8],0x1e0
1018:8b28  662683bcc84900   CMP dword ptr ES:[SI + 0x49c8],0x0
1018:8b2f  0f84b700         JZ 0x1018:8bea
1018:8b33  8e4608           MOV ES,word ptr [BP + 0x8]
1018:8b36  268b84c849       MOV AX,word ptr ES:[SI + 0x49c8]
1018:8b3b  268b94ca49       MOV DX,word ptr ES:[SI + 0x49ca]
1018:8b40  8bd8             MOV BX,AX
1018:8b42  8ec2             MOV ES,DX
1018:8b44  268b470a         MOV AX,word ptr ES:[BX + 0xa]
1018:8b48  268b570c         MOV DX,word ptr ES:[BX + 0xc]
1018:8b4c  8cc7             MOV DI,ES
1018:8b4e  03c3             ADD AX,BX
1018:8b50  83d200           ADC DX,0x0
1018:8b53  b96800           MOV CX,0x68
1018:8b56  d3e2             SHL DX,CL
1018:8b58  03d7             ADD DX,DI
1018:8b5a  8946f8           MOV word ptr [BP + -0x8],AX
1018:8b5d  8956fa           MOV word ptr [BP + -0x6],DX
1018:8b60  8bc3             MOV AX,BX
1018:8b62  8cc2             MOV DX,ES
1018:8b64  050e00           ADD AX,0xe
1018:8b67  1bc9             SBB CX,CX
1018:8b69  81e16c00         AND CX,0x6c
1018:8b6d  03d1             ADD DX,CX
1018:8b6f  8bd8             MOV BX,AX
1018:8b71  8ec2             MOV ES,DX
1018:8b73  268b4704         MOV AX,word ptr ES:[BX + 0x4]
1018:8b77  268b5706         MOV DX,word ptr ES:[BX + 0x6]
1018:8b7b  8946f4           MOV word ptr [BP + -0xc],AX
1018:8b7e  268b4f08         MOV CX,word ptr ES:[BX + 0x8]
1018:8b82  268b7f0a         MOV DI,word ptr ES:[BX + 0xa]
1018:8b86  894efc           MOV word ptr [BP + -0x4],CX
1018:8b89  0bd2             OR DX,DX
1018:8b8b  7c4d             JL 0x1018:8bda
1018:8b8d  7f04             JG 0x1018:8b93
1018:8b8f  0bc0             OR AX,AX
1018:8b91  7447             JZ 0x1018:8bda
LAB_1018_8b93:
1018:8b93  0bff             OR DI,DI
1018:8b95  7c43             JL 0x1018:8bda
1018:8b97  7f04             JG 0x1018:8b9d
1018:8b99  0bc9             OR CX,CX
1018:8b9b  743d             JZ 0x1018:8bda
LAB_1018_8b9d:
1018:8b9d  668b46f8         MOV EAX,dword ptr [BP + -0x8]
1018:8ba1  8e4608           MOV ES,word ptr [BP + 0x8]
1018:8ba4  66268984684b     MOV dword ptr ES:[SI + 0x4b68],EAX
1018:8baa  8b46f4           MOV AX,word ptr [BP + -0xc]
1018:8bad  2689841851       MOV word ptr ES:[SI + 0x5118],AX
1018:8bb2  8b46fc           MOV AX,word ptr [BP + -0x4]
1018:8bb5  268984e851       MOV word ptr ES:[SI + 0x51e8],AX
1018:8bba  26c784f8040100   MOV word ptr ES:[SI + 0x4f8],0x1
1018:8bc1  26808ca84ea0     OR byte ptr ES:[SI + 0x4ea8],0xa0
1018:8bc7  2683bcee0400     CMP word ptr ES:[SI + 0x4ee],0x0
1018:8bcd  7525             JNZ 0x1018:8bf4
1018:8bcf  8e4608           MOV ES,word ptr [BP + 0x8]
1018:8bd2  26808ca84e02     OR byte ptr ES:[SI + 0x4ea8],0x2
1018:8bd8  eb1a             JMP 0x1018:8bf4
LAB_1018_8bda:
1018:8bda  8e4608           MOV ES,word ptr [BP + 0x8]
1018:8bdd  6626c784c84900000000 MOV dword ptr ES:[SI + 0x49c8],0x0
1018:8be7  eb04             JMP 0x1018:8bed
LAB_1018_8bea:
1018:8bea  8e4608           MOV ES,word ptr [BP + 0x8]
LAB_1018_8bed:
1018:8bed  26c784ee040100   MOV word ptr ES:[SI + 0x4ee],0x1
LAB_1018_8bf4:
1018:8bf4  8bc6             MOV AX,SI
1018:8bf6  8b5608           MOV DX,word ptr [BP + 0x8]
1018:8bf9  05a875           ADD AX,0x75a8
1018:8bfc  52               PUSH DX
1018:8bfd  50               PUSH AX
1018:8bfe  666a00           PUSH 0x0
1018:8c01  8ec2             MOV ES,DX
1018:8c03  26ffb41851       PUSH word ptr ES:[SI + 0x5118]
1018:8c08  26ffb4e851       PUSH word ptr ES:[SI + 0x51e8]
1018:8c0d  9a4401f012       CALLF 0x12f0:0144
1018:8c12  8bc6             MOV AX,SI
1018:8c14  8b5608           MOV DX,word ptr [BP + 0x8]
1018:8c17  05e878           ADD AX,0x78e8
1018:8c1a  52               PUSH DX
1018:8c1b  50               PUSH AX
1018:8c1c  666a00           PUSH 0x0
1018:8c1f  8ec2             MOV ES,DX
1018:8c21  26ffb41851       PUSH word ptr ES:[SI + 0x5118]
1018:8c26  26ffb4e851       PUSH word ptr ES:[SI + 0x51e8]
1018:8c2b  9a4401f012       CALLF 0x12f0:0144
1018:8c30  b80100           MOV AX,0x1
1018:8c33  5e               POP SI
1018:8c34  5f               POP DI
1018:8c35  c9               LEAVE
1018:8c36  ca0400           RETF 0x4

; ==== stage_LoadBackground ====
1018:8c3a  c82a0000         ENTER 0x2a,0x0
1018:8c3e  57               PUSH DI
1018:8c3f  56               PUSH SI
1018:8c40  8b760a           MOV SI,word ptr [BP + 0xa]
1018:8c43  83fe01           CMP SI,0x1
1018:8c46  0f8c2005         JL 0x1018:916a
1018:8c4a  83fe68           CMP SI,0x68
1018:8c4d  0f8d1905         JGE 0x1018:916a
1018:8c51  8b7e06           MOV DI,word ptr [BP + 0x6]
1018:8c54  66c746fc00000000 MOV dword ptr [BP + -0x4],0x0
1018:8c5c  8bdf             MOV BX,DI
1018:8c5e  8e4608           MOV ES,word ptr [BP + 0x8]
1018:8c61  8bc6             MOV AX,SI
1018:8c63  03c6             ADD AX,SI
1018:8c65  8946ec           MOV word ptr [BP + -0x14],AX
1018:8c68  03d8             ADD BX,AX
1018:8c6a  2683bff84800     CMP word ptr ES:[BX + 0x48f8],0x0
1018:8c70  7433             JZ 0x1018:8ca5
1018:8c72  8bdf             MOV BX,DI
1018:8c74  03d8             ADD BX,AX
1018:8c76  26ffb7f848       PUSH word ptr ES:[BX + 0x48f8]
1018:8c7b  9a2800f012       CALLF 0x12f0:0028
1018:8c80  83fe20           CMP SI,0x20
1018:8c83  7d20             JGE 0x1018:8ca5
1018:8c85  6a01             PUSH 0x1
1018:8c87  8bdf             MOV BX,DI
1018:8c89  8e4608           MOV ES,word ptr [BP + 0x8]
1018:8c8c  035eec           ADD BX,word ptr [BP + -0x14]
1018:8c8f  26ffb7f848       PUSH word ptr ES:[BX + 0x48f8]
1018:8c94  6aff             PUSH -0x1
1018:8c96  26c49d2804       LES BX,ES:[DI + 0x428]
1018:8c9b  6626ff770c       PUSH dword ptr ES:[BX + 0xc]
1018:8ca0  9ae0611010       CALLF 0x1010:61e0
LAB_1018_8ca5:
1018:8ca5  8bdf             MOV BX,DI
1018:8ca7  8e4608           MOV ES,word ptr [BP + 0x8]
1018:8caa  035eec           ADD BX,word ptr [BP + -0x14]
1018:8cad  2683bf282e00     CMP word ptr ES:[BX + 0x2e28],0x0
1018:8cb3  7415             JZ 0x1018:8cca
1018:8cb5  8bdf             MOV BX,DI
1018:8cb7  035eec           ADD BX,word ptr [BP + -0x14]
1018:8cba  26ffb7282e       PUSH word ptr ES:[BX + 0x2e28]
1018:8cbf  9a2400f012       CALLF 0x12f0:0024
1018:8cc4  8946fc           MOV word ptr [BP + -0x4],AX
1018:8cc7  8956fe           MOV word ptr [BP + -0x2],DX
LAB_1018_8cca:
1018:8cca  8bdf             MOV BX,DI
1018:8ccc  035eec           ADD BX,word ptr [BP + -0x14]
1018:8ccf  8e4608           MOV ES,word ptr [BP + 0x8]
1018:8cd2  268b87282e       MOV AX,word ptr ES:[BX + 0x2e28]
1018:8cd7  8bdf             MOV BX,DI
1018:8cd9  035eec           ADD BX,word ptr [BP + -0x14]
1018:8cdc  268987f848       MOV word ptr ES:[BX + 0x48f8],AX
1018:8ce1  26c787282e0000   MOV word ptr ES:[BX + 0x2e28],0x0
1018:8ce8  8cc0             MOV AX,ES
1018:8cea  8e4608           MOV ES,word ptr [BP + 0x8]
1018:8ced  8bcb             MOV CX,BX
1018:8cef  8bdf             MOV BX,DI
1018:8cf1  8bd6             MOV DX,SI
1018:8cf3  c1e202           SHL DX,0x2
1018:8cf6  8956ea           MOV word ptr [BP + -0x16],DX
1018:8cf9  03da             ADD BX,DX
1018:8cfb  894ee6           MOV word ptr [BP + -0x1a],CX
1018:8cfe  8946e8           MOV word ptr [BP + -0x18],AX
1018:8d01  668b46fc         MOV EAX,dword ptr [BP + -0x4]
1018:8d05  8b56fe           MOV DX,word ptr [BP + -0x2]
1018:8d08  66268987c849     MOV dword ptr ES:[BX + 0x49c8],EAX
1018:8d0e  662bc9           SUB ECX,ECX
1018:8d11  6626898f684b     MOV dword ptr ES:[BX + 0x4b68],ECX
1018:8d17  6626898f084d     MOV dword ptr ES:[BX + 0x4d08],ECX
1018:8d1d  8bdf             MOV BX,DI
1018:8d1f  035eec           ADD BX,word ptr [BP + -0x14]
1018:8d22  8e4608           MOV ES,word ptr [BP + 0x8]
1018:8d25  268b8fa84e       MOV CX,word ptr ES:[BX + 0x4ea8]
1018:8d2a  80c920           OR CL,0x20
1018:8d2d  c45ee6           LES BX,[BP + -0x1a]
1018:8d30  0bd0             OR DX,AX
1018:8d32  26898fa84e       MOV word ptr ES:[BX + 0x4ea8],CX
1018:8d37  0f84af03         JZ 0x1018:90ea
1018:8d3b  8bdf             MOV BX,DI
1018:8d3d  8e4608           MOV ES,word ptr [BP + 0x8]
1018:8d40  035eea           ADD BX,word ptr [BP + -0x16]
1018:8d43  6626c787084d00000000 MOV dword ptr ES:[BX + 0x4d08],0x0
1018:8d4d  668b46fc         MOV EAX,dword ptr [BP + -0x4]
1018:8d51  8b56fe           MOV DX,word ptr [BP + -0x2]
1018:8d54  668946f4         MOV dword ptr [BP + -0xc],EAX
1018:8d58  8ec2             MOV ES,DX
1018:8d5a  8bd8             MOV BX,AX
1018:8d5c  26813f424d       CMP word ptr ES:[BX],0x4d42
1018:8d61  7521             JNZ 0x1018:8d84
1018:8d63  050e00           ADD AX,0xe
1018:8d66  1bc9             SBB CX,CX
1018:8d68  81e16c00         AND CX,0x6c
1018:8d6c  03d1             ADD DX,CX
1018:8d6e  8946f8           MOV word ptr [BP + -0x8],AX
1018:8d71  8956fa           MOV word ptr [BP + -0x6],DX
1018:8d74  66268b470a       MOV EAX,dword ptr ES:[BX + 0xa]
1018:8d79  668946ee         MOV dword ptr [BP + -0x12],EAX
1018:8d7d  c746f20100       MOV word ptr [BP + -0xe],0x1
1018:8d82  eb55             JMP 0x1018:8dd9
LAB_1018_8d84:
1018:8d84  8bc3             MOV AX,BX
1018:8d86  8946f8           MOV word ptr [BP + -0x8],AX
1018:8d89  8c46fa           MOV word ptr [BP + -0x6],ES
1018:8d8c  6626833f28       CMP dword ptr ES:[BX],0x28
1018:8d91  7505             JNZ 0x1018:8d98
1018:8d93  b80100           MOV AX,0x1
1018:8d96  eb02             JMP 0x1018:8d9a
LAB_1018_8d98:
1018:8d98  33c0             XOR AX,AX
LAB_1018_8d9a:
1018:8d9a  8946f2           MOV word ptr [BP + -0xe],AX
1018:8d9d  0bc0             OR AX,AX
1018:8d9f  7438             JZ 0x1018:8dd9
1018:8da1  c45ef8           LES BX,[BP + -0x8]
1018:8da4  66268b4720       MOV EAX,dword ptr ES:[BX + 0x20]
1018:8da9  668946fc         MOV dword ptr [BP + -0x4],EAX
1018:8dad  660bc0           OR EAX,EAX
1018:8db0  740d             JZ 0x1018:8dbf
1018:8db2  837efe00         CMP word ptr [BP + -0x2],0x0
1018:8db6  7c0f             JL 0x1018:8dc7
1018:8db8  7f05             JG 0x1018:8dbf
1018:8dba  3d0001           CMP AX,0x100
1018:8dbd  7608             JBE 0x1018:8dc7
LAB_1018_8dbf:
1018:8dbf  66c746fc00010000 MOV dword ptr [BP + -0x4],0x100
LAB_1018_8dc7:
1018:8dc7  668b46fc         MOV EAX,dword ptr [BP + -0x4]
1018:8dcb  66050a000000     ADD EAX,0xa
1018:8dd1  66c1e002         SHL EAX,0x2
1018:8dd5  668946ee         MOV dword ptr [BP + -0x12],EAX
LAB_1018_8dd9:
1018:8dd9  837ef200         CMP word ptr [BP + -0xe],0x0
1018:8ddd  7474             JZ 0x1018:8e53
1018:8ddf  c45ef8           LES BX,[BP + -0x8]
1018:8de2  66268b4708       MOV EAX,dword ptr ES:[BX + 0x8]
1018:8de7  668946fc         MOV dword ptr [BP + -0x4],EAX
1018:8deb  268b4704         MOV AX,word ptr ES:[BX + 0x4]
1018:8def  8bdf             MOV BX,DI
1018:8df1  035eec           ADD BX,word ptr [BP + -0x14]
1018:8df4  8e4608           MOV ES,word ptr [BP + 0x8]
1018:8df7  2689871851       MOV word ptr ES:[BX + 0x5118],AX
1018:8dfc  8b46fc           MOV AX,word ptr [BP + -0x4]
1018:8dff  268987e851       MOV word ptr ES:[BX + 0x51e8],AX
1018:8e04  26c78788530000   MOV word ptr ES:[BX + 0x5388],0x0
1018:8e0b  8bc3             MOV AX,BX
1018:8e0d  8bdf             MOV BX,DI
1018:8e0f  8cc1             MOV CX,ES
1018:8e11  8e4608           MOV ES,word ptr [BP + 0x8]
1018:8e14  81c38853         ADD BX,0x5388
1018:8e18  035eec           ADD BX,word ptr [BP + -0x14]
1018:8e1b  268b17           MOV DX,word ptr ES:[BX]
1018:8e1e  8bd8             MOV BX,AX
1018:8e20  8ec1             MOV ES,CX
1018:8e22  268997b852       MOV word ptr ES:[BX + 0x52b8],DX
1018:8e27  8bdf             MOV BX,DI
1018:8e29  8e4608           MOV ES,word ptr [BP + 0x8]
1018:8e2c  81c31851         ADD BX,0x5118
1018:8e30  035eec           ADD BX,word ptr [BP + -0x14]
1018:8e33  26833f00         CMP word ptr ES:[BX],0x0
1018:8e37  7e15             JLE 0x1018:8e4e
1018:8e39  8d9de851         LEA BX,[DI + 0x51e8]
1018:8e3d  035eec           ADD BX,word ptr [BP + -0x14]
1018:8e40  26833f00         CMP word ptr ES:[BX],0x0
1018:8e44  7e08             JLE 0x1018:8e4e
1018:8e46  c746f20100       MOV word ptr [BP + -0xe],0x1
1018:8e4b  eb06             JMP 0x1018:8e53
LAB_1018_8e4e:
1018:8e4e  c746f20000       MOV word ptr [BP + -0xe],0x0
LAB_1018_8e53:
1018:8e53  837ef200         CMP word ptr [BP + -0xe],0x0
1018:8e57  0f848902         JZ 0x1018:90e4
1018:8e5b  8b46ee           MOV AX,word ptr [BP + -0x12]
1018:8e5e  8b56f0           MOV DX,word ptr [BP + -0x10]
1018:8e61  0346f4           ADD AX,word ptr [BP + -0xc]
1018:8e64  83d200           ADC DX,0x0
1018:8e67  b96800           MOV CX,0x68
1018:8e6a  d3e2             SHL DX,CL
1018:8e6c  0356f6           ADD DX,word ptr [BP + -0xa]
1018:8e6f  8bdf             MOV BX,DI
1018:8e71  035eea           ADD BX,word ptr [BP + -0x16]
1018:8e74  8e4608           MOV ES,word ptr [BP + 0x8]
1018:8e77  268987684b       MOV word ptr ES:[BX + 0x4b68],AX
1018:8e7c  2689976a4b       MOV word ptr ES:[BX + 0x4b6a],DX
1018:8e81  8bdf             MOV BX,DI
1018:8e83  035eec           ADD BX,word ptr [BP + -0x14]
1018:8e86  8e4608           MOV ES,word ptr [BP + 0x8]
1018:8e89  268b87a84e       MOV AX,word ptr ES:[BX + 0x4ea8]
1018:8e8e  0c09             OR AL,0x9
1018:8e90  8bdf             MOV BX,DI
1018:8e92  035eec           ADD BX,word ptr [BP + -0x14]
1018:8e95  268987a84e       MOV word ptr ES:[BX + 0x4ea8],AX
1018:8e9a  8bdf             MOV BX,DI
1018:8e9c  8e4608           MOV ES,word ptr [BP + 0x8]
1018:8e9f  81c3784f         ADD BX,0x4f78
1018:8ea3  035eea           ADD BX,word ptr [BP + -0x16]
1018:8ea6  6626833f00       CMP dword ptr ES:[BX],0x0
1018:8eab  740f             JZ 0x1018:8ebc
1018:8ead  8bdf             MOV BX,DI
1018:8eaf  035eec           ADD BX,word ptr [BP + -0x14]
1018:8eb2  268b87a84e       MOV AX,word ptr ES:[BX + 0x4ea8]
1018:8eb7  0c40             OR AL,0x40
1018:8eb9  eb0d             JMP 0x1018:8ec8
LAB_1018_8ebc:
1018:8ebc  8bdf             MOV BX,DI
1018:8ebe  035eec           ADD BX,word ptr [BP + -0x14]
1018:8ec1  268b87a84e       MOV AX,word ptr ES:[BX + 0x4ea8]
1018:8ec6  24bf             AND AL,0xbf
LAB_1018_8ec8:
1018:8ec8  8bdf             MOV BX,DI
1018:8eca  035eec           ADD BX,word ptr [BP + -0x14]
1018:8ecd  268987a84e       MOV word ptr ES:[BX + 0x4ea8],AX
1018:8ed2  8e4608           MOV ES,word ptr [BP + 0x8]
1018:8ed5  2639b51205       CMP word ptr ES:[DI + 0x512],SI
1018:8eda  0f850602         JNZ 0x1018:90e4
1018:8ede  56               PUSH SI
1018:8edf  06               PUSH ES
1018:8ee0  57               PUSH DI
1018:8ee1  9a2aab1810       CALLF 0x1018:ab2a
1018:8ee6  8e4608           MOV ES,word ptr [BP + 0x8]
1018:8ee9  26c785f4040100   MOV word ptr ES:[DI + 0x4f4],0x1
1018:8ef0  8d9d1851         LEA BX,[DI + 0x5118]
1018:8ef4  035eec           ADD BX,word ptr [BP + -0x14]
1018:8ef7  268b07           MOV AX,word ptr ES:[BX]
1018:8efa  99               CWD
1018:8efb  8946f4           MOV word ptr [BP + -0xc],AX
1018:8efe  8956f6           MOV word ptr [BP + -0xa],DX
1018:8f01  8bdf             MOV BX,DI
1018:8f03  8e4608           MOV ES,word ptr [BP + 0x8]
1018:8f06  81c3e851         ADD BX,0x51e8
1018:8f0a  035eec           ADD BX,word ptr [BP + -0x14]
1018:8f0d  8bc8             MOV CX,AX
1018:8f0f  268b07           MOV AX,word ptr ES:[BX]
1018:8f12  8bda             MOV BX,DX
1018:8f14  99               CWD
1018:8f15  52               PUSH DX
1018:8f16  50               PUSH AX
1018:8f17  666800800700     PUSH 0x78000
1018:8f1d  894ee2           MOV word ptr [BP + -0x1e],CX
1018:8f20  895ee4           MOV word ptr [BP + -0x1c],BX
1018:8f23  6658             POP EAX
1018:8f25  6659             POP ECX
1018:8f27  6699             CDQ
1018:8f29  66f7f9           IDIV ECX
1018:8f2c  668946f8         MOV dword ptr [BP + -0x8],EAX
1018:8f30  668946de         MOV dword ptr [BP + -0x22],EAX
1018:8f34  66b800000a00     MOV EAX,0xa0000
1018:8f3a  6699             CDQ
1018:8f3c  66f77ee2         IDIV dword ptr [BP + -0x1e]
1018:8f40  668946fc         MOV dword ptr [BP + -0x4],EAX
1018:8f44  8b56fe           MOV DX,word ptr [BP + -0x2]
1018:8f47  663946de         CMP dword ptr [BP + -0x22],EAX
1018:8f4b  7d0b             JGE 0x1018:8f58
1018:8f4d  668b46f8         MOV EAX,dword ptr [BP + -0x8]
1018:8f51  8b56fa           MOV DX,word ptr [BP + -0x6]
1018:8f54  668946fc         MOV dword ptr [BP + -0x4],EAX
LAB_1018_8f58:
1018:8f58  8e4608           MOV ES,word ptr [BP + 0x8]
1018:8f5b  0bd2             OR DX,DX
1018:8f5d  7c0f             JL 0x1018:8f6e
1018:8f5f  7f05             JG 0x1018:8f66
1018:8f61  3d0008           CMP AX,0x800
1018:8f64  7608             JBE 0x1018:8f6e
LAB_1018_8f66:
1018:8f66  66c746fc00080000 MOV dword ptr [BP + -0x4],0x800
LAB_1018_8f6e:
1018:8f6e  666a02           PUSH 0x2
1018:8f71  668b4ef4         MOV ECX,dword ptr [BP + -0xc]
1018:8f75  668b46fc         MOV EAX,dword ptr [BP + -0x4]
1018:8f79  66f7e9           IMUL ECX
1018:8f7c  668bd0           MOV EDX,EAX
1018:8f7f  66c1ea10         SHR EDX,0x10
1018:8f83  33c9             XOR CX,CX
1018:8f85  bb0a00           MOV BX,0xa
1018:8f88  2bc8             SUB CX,AX
1018:8f8a  1bda             SBB BX,DX
1018:8f8c  53               PUSH BX
1018:8f8d  51               PUSH CX
1018:8f8e  6658             POP EAX
1018:8f90  6659             POP ECX
1018:8f92  6699             CDQ
1018:8f94  66f7f9           IDIV ECX
1018:8f97  8bdf             MOV BX,DI
1018:8f99  035eea           ADD BX,word ptr [BP + -0x16]
1018:8f9c  662689872855     MOV dword ptr ES:[BX + 0x5528],EAX
1018:8fa2  8bc3             MOV AX,BX
1018:8fa4  8bdf             MOV BX,DI
1018:8fa6  035eea           ADD BX,word ptr [BP + -0x16]
1018:8fa9  268b8f2855       MOV CX,word ptr ES:[BX + 0x5528]
1018:8fae  268b972a55       MOV DX,word ptr ES:[BX + 0x552a]
1018:8fb3  50               PUSH AX
1018:8fb4  8d872855         LEA AX,[BX + 0x5528]
1018:8fb8  8946dc           MOV word ptr [BP + -0x24],AX
1018:8fbb  58               POP AX
1018:8fbc  8bd8             MOV BX,AX
1018:8fbe  26898f6865       MOV word ptr ES:[BX + 0x6568],CX
1018:8fc3  2689976a65       MOV word ptr ES:[BX + 0x656a],DX
1018:8fc8  6626c787c85600000000 MOV dword ptr ES:[BX + 0x56c8],0x0
1018:8fd2  8bdf             MOV BX,DI
1018:8fd4  035eea           ADD BX,word ptr [BP + -0x16]
1018:8fd7  268b8fc856       MOV CX,word ptr ES:[BX + 0x56c8]
1018:8fdc  268b97ca56       MOV DX,word ptr ES:[BX + 0x56ca]
1018:8fe1  50               PUSH AX
1018:8fe2  8d87c856         LEA AX,[BX + 0x56c8]
1018:8fe6  8946da           MOV word ptr [BP + -0x26],AX
1018:8fe9  58               POP AX
1018:8fea  8bd8             MOV BX,AX
1018:8fec  26898f0867       MOV word ptr ES:[BX + 0x6708],CX
1018:8ff1  2689970a67       MOV word ptr ES:[BX + 0x670a],DX
1018:8ff6  8b5edc           MOV BX,word ptr [BP + -0x24]
1018:8ff9  9b               WAIT
1018:8ffa  26db07           FILD dword ptr ES:[BX]
1018:8ffd  8bdf             MOV BX,DI
1018:8fff  8bce             MOV CX,SI
1018:9001  c1e103           SHL CX,0x3
1018:9004  03d9             ADD BX,CX
1018:9006  9b               WAIT
1018:9007  26dd9fa85b       FSTP double ptr ES:[BX + 0x5ba8]
1018:900c  90               NOP
1018:900d  9b               WAIT
1018:900e  8bcb             MOV CX,BX
1018:9010  8b5eda           MOV BX,word ptr [BP + -0x26]
1018:9013  9b               WAIT
1018:9014  26db07           FILD dword ptr ES:[BX]
1018:9017  8bd9             MOV BX,CX
1018:9019  9b               WAIT
1018:901a  26dd9fe85e       FSTP double ptr ES:[BX + 0x5ee8]
1018:901f  90               NOP
1018:9020  9b               WAIT
1018:9021  8bd8             MOV BX,AX
1018:9023  668b46fc         MOV EAX,dword ptr [BP + -0x4]
1018:9027  662689876858     MOV dword ptr ES:[BX + 0x5868],EAX
1018:902d  8bc3             MOV AX,BX
1018:902f  8bdf             MOV BX,DI
1018:9031  035eea           ADD BX,word ptr [BP + -0x16]
1018:9034  8946d8           MOV word ptr [BP + -0x28],AX
1018:9037  268b876858       MOV AX,word ptr ES:[BX + 0x5868]
1018:903c  268b976a58       MOV DX,word ptr ES:[BX + 0x586a]
1018:9041  50               PUSH AX
1018:9042  8d876858         LEA AX,[BX + 0x5868]
1018:9046  8946d6           MOV word ptr [BP + -0x2a],AX
1018:9049  58               POP AX
1018:904a  8b5ed8           MOV BX,word ptr [BP + -0x28]
1018:904d  268987e86b       MOV word ptr ES:[BX + 0x6be8],AX
1018:9052  268997ea6b       MOV word ptr ES:[BX + 0x6bea],DX
1018:9057  8b5ed6           MOV BX,word ptr [BP + -0x2a]
1018:905a  9b               WAIT
1018:905b  26db07           FILD dword ptr ES:[BX]
1018:905e  9b               WAIT
1018:905f  dc360611         FDIV double ptr [0x1106]
1018:9063  8bd9             MOV BX,CX
1018:9065  9b               WAIT
1018:9066  26dd9f2862       FSTP double ptr ES:[BX + 0x6228]
1018:906b  90               NOP
1018:906c  9b               WAIT
1018:906d  8bdf             MOV BX,DI
1018:906f  035eec           ADD BX,word ptr [BP + -0x14]
1018:9072  26c7875854ff7c   MOV word ptr ES:[BX + 0x5458],0x7cff
1018:9079  8bc3             MOV AX,BX
1018:907b  8bdf             MOV BX,DI
1018:907d  035eec           ADD BX,word ptr [BP + -0x14]
1018:9080  268b8fa84e       MOV CX,word ptr ES:[BX + 0x4ea8]
1018:9085  8bd8             MOV BX,AX
1018:9087  80e5cf           AND CH,0xcf
1018:908a  26898fa84e       MOV word ptr ES:[BX + 0x4ea8],CX
LAB_1018_908f:
1018:908f  837ef200         CMP word ptr [BP + -0xe],0x0
1018:9093  752a             JNZ 0x1018:90bf
1018:9095  8bdf             MOV BX,DI
1018:9097  035eea           ADD BX,word ptr [BP + -0x16]
1018:909a  662bc0           SUB EAX,EAX
1018:909d  66268987c849     MOV dword ptr ES:[BX + 0x49c8],EAX
1018:90a3  66268987684b     MOV dword ptr ES:[BX + 0x4b68],EAX
1018:90a9  8bdf             MOV BX,DI
1018:90ab  035eec           ADD BX,word ptr [BP + -0x14]
1018:90ae  268b87a84e       MOV AX,word ptr ES:[BX + 0x4ea8]
1018:90b3  24f6             AND AL,0xf6
1018:90b5  8bdf             MOV BX,DI
1018:90b7  035eec           ADD BX,word ptr [BP + -0x14]
1018:90ba  268987a84e       MOV word ptr ES:[BX + 0x4ea8],AX
LAB_1018_90bf:
1018:90bf  c746fe0100       MOV word ptr [BP + -0x2],0x1
LAB_1018_90c4:
1018:90c4  8bdf             MOV BX,DI
1018:90c6  035eec           ADD BX,word ptr [BP + -0x14]
1018:90c9  268b87a84e       MOV AX,word ptr ES:[BX + 0x4ea8]
1018:90ce  0c02             OR AL,0x2
1018:90d0  8bdf             MOV BX,DI
1018:90d2  035eec           ADD BX,word ptr [BP + -0x14]
1018:90d5  268987a84e       MOV word ptr ES:[BX + 0x4ea8],AX
1018:90da  8b46fe           MOV AX,word ptr [BP + -0x2]
1018:90dd  5e               POP SI
1018:90de  5f               POP DI
1018:90df  c9               LEAVE
1018:90e0  ca0600           RETF 0x6
LAB_1018_90e4:
1018:90e4  8e4608           MOV ES,word ptr [BP + 0x8]
1018:90e7  eba6             JMP 0x1018:908f
LAB_1018_90ea:
1018:90ea  8e4608           MOV ES,word ptr [BP + 0x8]
1018:90ed  0bf6             OR SI,SI
1018:90ef  7541             JNZ 0x1018:9132
1018:90f1  8bdf             MOV BX,DI
1018:90f3  035eec           ADD BX,word ptr [BP + -0x14]
1018:90f6  268b87a84e       MOV AX,word ptr ES:[BX + 0x4ea8]
1018:90fb  0c01             OR AL,0x1
1018:90fd  8bdf             MOV BX,DI
1018:90ff  035eec           ADD BX,word ptr [BP + -0x14]
1018:9102  268987a84e       MOV word ptr ES:[BX + 0x4ea8],AX
1018:9107  662bc0           SUB EAX,EAX
1018:910a  662689850867     MOV dword ptr ES:[DI + 0x6708],EAX
1018:9110  662689856865     MOV dword ptr ES:[DI + 0x6568],EAX
1018:9116  26c78518518002   MOV word ptr ES:[DI + 0x5118],0x280
1018:911d  26c785e851e001   MOV word ptr ES:[DI + 0x51e8],0x1e0
1018:9124  b80100           MOV AX,0x1
1018:9127  268985ee04       MOV word ptr ES:[DI + 0x4ee],AX
1018:912c  8946fe           MOV word ptr [BP + -0x2],AX
1018:912f  eb93             JMP 0x1018:90c4
LAB_1018_9132:
1018:9132  8bdf             MOV BX,DI
1018:9134  035eec           ADD BX,word ptr [BP + -0x14]
1018:9137  268b87a84e       MOV AX,word ptr ES:[BX + 0x4ea8]
1018:913c  24fe             AND AL,0xfe
1018:913e  8bdf             MOV BX,DI
1018:9140  035eec           ADD BX,word ptr [BP + -0x14]
1018:9143  268987a84e       MOV word ptr ES:[BX + 0x4ea8],AX
1018:9148  8bc7             MOV AX,DI
1018:914a  8b5608           MOV DX,word ptr [BP + 0x8]
1018:914d  8bce             MOV CX,SI
1018:914f  c1e103           SHL CX,0x3
1018:9152  03c1             ADD AX,CX
1018:9154  05a875           ADD AX,0x75a8
1018:9157  52               PUSH DX
1018:9158  50               PUSH AX
1018:9159  9a4801f012       CALLF 0x12f0:0148
1018:915e  c746feffff       MOV word ptr [BP + -0x2],0xffff
1018:9163  8e4608           MOV ES,word ptr [BP + 0x8]
1018:9166  e95bff           JMP 0x1018:90c4
LAB_1018_916a:
1018:916a  33c0             XOR AX,AX
1018:916c  5e               POP SI
1018:916d  5f               POP DI
1018:916e  c9               LEAVE
1018:916f  ca0600           RETF 0x6

; ==== anim_SetCel ====
1018:9172  c8100000         ENTER 0x10,0x0
1018:9176  57               PUSH DI
1018:9177  56               PUSH SI
1018:9178  837e1201         CMP word ptr [BP + 0x12],0x1
1018:917c  0f8c1803         JL 0x1018:9498
1018:9180  837e1268         CMP word ptr [BP + 0x12],0x68
1018:9184  0f8d1003         JGE 0x1018:9498
1018:9188  8b460a           MOV AX,word ptr [BP + 0xa]
1018:918b  8b560c           MOV DX,word ptr [BP + 0xc]
1018:918e  8b5e12           MOV BX,word ptr [BP + 0x12]
1018:9191  c1e302           SHL BX,0x2
1018:9194  895ef2           MOV word ptr [BP + -0xe],BX
1018:9197  035e06           ADD BX,word ptr [BP + 0x6]
1018:919a  8e4608           MOV ES,word ptr [BP + 0x8]
1018:919d  268987084d       MOV word ptr ES:[BX + 0x4d08],AX
1018:91a2  2689970a4d       MOV word ptr ES:[BX + 0x4d0a],DX
1018:91a7  668b4e0e         MOV ECX,dword ptr [BP + 0xe]
1018:91ab  6626898fc849     MOV dword ptr ES:[BX + 0x49c8],ECX
1018:91b1  6626c787684b00000000 MOV dword ptr ES:[BX + 0x4b68],0x0
1018:91bb  8b7612           MOV SI,word ptr [BP + 0x12]
1018:91be  03f6             ADD SI,SI
1018:91c0  8976f0           MOV word ptr [BP + -0x10],SI
1018:91c3  c45e06           LES BX,[BP + 0x6]
1018:91c6  268b88a84e       MOV CX,word ptr ES:[BX + SI + 0x4ea8]
1018:91cb  80c920           OR CL,0x20
1018:91ce  03f3             ADD SI,BX
1018:91d0  0bd0             OR DX,AX
1018:91d2  26898ca84e       MOV word ptr ES:[SI + 0x4ea8],CX
1018:91d7  0f843d01         JZ 0x1018:9318
1018:91db  668b460a         MOV EAX,dword ptr [BP + 0xa]
1018:91df  8b560c           MOV DX,word ptr [BP + 0xc]
1018:91e2  668946f8         MOV dword ptr [BP + -0x8],EAX
1018:91e6  8bd8             MOV BX,AX
1018:91e8  8ec2             MOV ES,DX
1018:91ea  268b4708         MOV AX,word ptr ES:[BX + 0x8]
1018:91ee  8946f4           MOV word ptr [BP + -0xc],AX
1018:91f1  268b4704         MOV AX,word ptr ES:[BX + 0x4]
1018:91f5  8b5ef0           MOV BX,word ptr [BP + -0x10]
1018:91f8  035e06           ADD BX,word ptr [BP + 0x6]
1018:91fb  8e4608           MOV ES,word ptr [BP + 0x8]
1018:91fe  2689871851       MOV word ptr ES:[BX + 0x5118],AX
1018:9203  8b46f4           MOV AX,word ptr [BP + -0xc]
1018:9206  268987e851       MOV word ptr ES:[BX + 0x51e8],AX
1018:920b  8bcb             MOV CX,BX
1018:920d  c45e06           LES BX,[BP + 0x6]
1018:9210  8b76f0           MOV SI,word ptr [BP + -0x10]
1018:9213  268b90a84e       MOV DX,word ptr ES:[BX + SI + 0x4ea8]
1018:9218  8bf9             MOV DI,CX
1018:921a  80ca01           OR DL,0x1
1018:921d  268995a84e       MOV word ptr ES:[DI + 0x4ea8],DX
1018:9222  268b80a84e       MOV AX,word ptr ES:[BX + SI + 0x4ea8]
1018:9227  249f             AND AL,0x9f
1018:9229  268985a84e       MOV word ptr ES:[DI + 0x4ea8],AX
1018:922e  81c3c897         ADD BX,0x97c8
1018:9232  26f60004         TEST byte ptr ES:[BX + SI],0x4
1018:9236  7478             JZ 0x1018:92b0
1018:9238  8b5ef2           MOV BX,word ptr [BP + -0xe]
1018:923b  8e4608           MOV ES,word ptr [BP + 0x8]
1018:923e  035e06           ADD BX,word ptr [BP + 0x6]
1018:9241  662bc0           SUB EAX,EAX
1018:9244  66268987c849     MOV dword ptr ES:[BX + 0x49c8],EAX
1018:924a  66268987784f     MOV dword ptr ES:[BX + 0x4f78],EAX
1018:9250  668b46f8         MOV EAX,dword ptr [BP + -0x8]
1018:9254  8b56fa           MOV DX,word ptr [BP + -0x6]
1018:9257  051000           ADD AX,0x10
1018:925a  668946fc         MOV dword ptr [BP + -0x4],EAX
1018:925e  bb1810           MOV BX,0x1018
1018:9261  b90300           MOV CX,0x3
1018:9264  1e               PUSH DS
1018:9265  bf64b0           MOV DI,0xb064
1018:9268  8bf0             MOV SI,AX
1018:926a  8ec3             MOV ES,BX
1018:926c  8eda             MOV DS,DX
1018:926e  d1e9             SHR CX,0x1
1018:9270  1bc0             SBB AX,AX
1018:9272  3bc9             CMP CX,CX
1018:9274  f3a7             CMPSW.REPE ES:DI,SI
1018:9276  7504             JNZ 0x1018:927c
1018:9278  2bc8             SUB CX,AX
1018:927a  f3a6             CMPSB.REPE ES:DI,SI
LAB_1018_927c:
1018:927c  1f               POP DS
1018:927d  0f859100         JNZ 0x1018:9312
1018:9281  8b46fc           MOV AX,word ptr [BP + -0x4]
1018:9284  8b56fe           MOV DX,word ptr [BP + -0x2]
1018:9287  050300           ADD AX,0x3
1018:928a  1bc9             SBB CX,CX
1018:928c  81e16c00         AND CX,0x6c
1018:9290  03d1             ADD DX,CX
1018:9292  8bd8             MOV BX,AX
1018:9294  8ec2             MOV ES,DX
1018:9296  268a07           MOV AL,byte ptr ES:[BX]
1018:9299  98               CBW
1018:929a  99               CWD
1018:929b  8b5ef2           MOV BX,word ptr [BP + -0xe]
1018:929e  035e06           ADD BX,word ptr [BP + 0x6]
1018:92a1  8e4608           MOV ES,word ptr [BP + 0x8]
1018:92a4  268987784f       MOV word ptr ES:[BX + 0x4f78],AX
1018:92a9  2689977a4f       MOV word ptr ES:[BX + 0x4f7a],DX
1018:92ae  eb4e             JMP 0x1018:92fe
LAB_1018_92b0:
1018:92b0  668b460a         MOV EAX,dword ptr [BP + 0xa]
1018:92b4  8b560c           MOV DX,word ptr [BP + 0xc]
1018:92b7  8b5ef2           MOV BX,word ptr [BP + -0xe]
1018:92ba  035e06           ADD BX,word ptr [BP + 0x6]
1018:92bd  8e4608           MOV ES,word ptr [BP + 0x8]
1018:92c0  66268987c849     MOV dword ptr ES:[BX + 0x49c8],EAX
1018:92c6  052800           ADD AX,0x28
1018:92c9  1bc9             SBB CX,CX
1018:92cb  81e16c00         AND CX,0x6c
1018:92cf  03d1             ADD DX,CX
1018:92d1  268987684b       MOV word ptr ES:[BX + 0x4b68],AX
1018:92d6  2689976a4b       MOV word ptr ES:[BX + 0x4b6a],DX
1018:92db  8cc0             MOV AX,ES
1018:92dd  c476f8           LES SI,[BP + -0x8]
1018:92e0  66268b4c10       MOV ECX,dword ptr ES:[SI + 0x10]
1018:92e5  8ec0             MOV ES,AX
1018:92e7  6626898f784f     MOV dword ptr ES:[BX + 0x4f78],ECX
1018:92ed  c45e06           LES BX,[BP + 0x6]
1018:92f0  81c3784f         ADD BX,0x4f78
1018:92f4  8b76f2           MOV SI,word ptr [BP + -0xe]
1018:92f7  6626833800       CMP dword ptr ES:[BX + SI],0x0
1018:92fc  7414             JZ 0x1018:9312
LAB_1018_92fe:
1018:92fe  c45e06           LES BX,[BP + 0x6]
1018:9301  8b76f0           MOV SI,word ptr [BP + -0x10]
1018:9304  268b80a84e       MOV AX,word ptr ES:[BX + SI + 0x4ea8]
1018:9309  0c40             OR AL,0x40
LAB_1018_930b:
1018:930b  03f3             ADD SI,BX
1018:930d  268984a84e       MOV word ptr ES:[SI + 0x4ea8],AX
LAB_1018_9312:
1018:9312  be0100           MOV SI,0x1
1018:9315  e96401           JMP 0x1018:947c
LAB_1018_9318:
1018:9318  66837e0e00       CMP dword ptr [BP + 0xe],0x0
1018:931d  0f84ef00         JZ 0x1018:9410
1018:9321  8b5ef2           MOV BX,word ptr [BP + -0xe]
1018:9324  8e4608           MOV ES,word ptr [BP + 0x8]
1018:9327  035e06           ADD BX,word ptr [BP + 0x6]
1018:932a  6626c787084d00000000 MOV dword ptr ES:[BX + 0x4d08],0x0
1018:9334  668b460e         MOV EAX,dword ptr [BP + 0xe]
1018:9338  8b5610           MOV DX,word ptr [BP + 0x10]
1018:933b  668946f8         MOV dword ptr [BP + -0x8],EAX
1018:933f  050e00           ADD AX,0xe
1018:9342  1bc9             SBB CX,CX
1018:9344  81e16c00         AND CX,0x6c
1018:9348  03d1             ADD DX,CX
1018:934a  8bd8             MOV BX,AX
1018:934c  8ec2             MOV ES,DX
1018:934e  268b4f08         MOV CX,word ptr ES:[BX + 0x8]
1018:9352  894ef4           MOV word ptr [BP + -0xc],CX
1018:9355  268b4704         MOV AX,word ptr ES:[BX + 0x4]
1018:9359  8b5ef0           MOV BX,word ptr [BP + -0x10]
1018:935c  035e06           ADD BX,word ptr [BP + 0x6]
1018:935f  8e4608           MOV ES,word ptr [BP + 0x8]
1018:9362  2689871851       MOV word ptr ES:[BX + 0x5118],AX
1018:9367  8b46f4           MOV AX,word ptr [BP + -0xc]
1018:936a  268987e851       MOV word ptr ES:[BX + 0x51e8],AX
1018:936f  26c78788530000   MOV word ptr ES:[BX + 0x5388],0x0
1018:9376  8cc0             MOV AX,ES
1018:9378  8bcb             MOV CX,BX
1018:937a  c45e06           LES BX,[BP + 0x6]
1018:937d  81c38853         ADD BX,0x5388
1018:9381  8b76f0           MOV SI,word ptr [BP + -0x10]
1018:9384  268b10           MOV DX,word ptr ES:[BX + SI]
1018:9387  8bd9             MOV BX,CX
1018:9389  8ec0             MOV ES,AX
1018:938b  268997b852       MOV word ptr ES:[BX + 0x52b8],DX
1018:9390  c45e06           LES BX,[BP + 0x6]
1018:9393  81c31851         ADD BX,0x5118
1018:9397  26833800         CMP word ptr ES:[BX + SI],0x0
1018:939b  7e4d             JLE 0x1018:93ea
1018:939d  8b5e06           MOV BX,word ptr [BP + 0x6]
1018:93a0  81c3e851         ADD BX,0x51e8
1018:93a4  8b76f0           MOV SI,word ptr [BP + -0x10]
1018:93a7  26833800         CMP word ptr ES:[BX + SI],0x0
1018:93ab  7e3d             JLE 0x1018:93ea
1018:93ad  c45ef8           LES BX,[BP + -0x8]
1018:93b0  268b470a         MOV AX,word ptr ES:[BX + 0xa]
1018:93b4  268b570c         MOV DX,word ptr ES:[BX + 0xc]
1018:93b8  8cc6             MOV SI,ES
1018:93ba  03c3             ADD AX,BX
1018:93bc  83d200           ADC DX,0x0
1018:93bf  b96800           MOV CX,0x68
1018:93c2  d3e2             SHL DX,CL
1018:93c4  03d6             ADD DX,SI
1018:93c6  8b5ef2           MOV BX,word ptr [BP + -0xe]
1018:93c9  035e06           ADD BX,word ptr [BP + 0x6]
1018:93cc  8e4608           MOV ES,word ptr [BP + 0x8]
1018:93cf  268987684b       MOV word ptr ES:[BX + 0x4b68],AX
1018:93d4  2689976a4b       MOV word ptr ES:[BX + 0x4b6a],DX
1018:93d9  c45e06           LES BX,[BP + 0x6]
1018:93dc  8b76f0           MOV SI,word ptr [BP + -0x10]
1018:93df  268b80a84e       MOV AX,word ptr ES:[BX + SI + 0x4ea8]
1018:93e4  0c09             OR AL,0x9
1018:93e6  e922ff           JMP 0x1018:930b
LAB_1018_93ea:
1018:93ea  8b5ef2           MOV BX,word ptr [BP + -0xe]
1018:93ed  035e06           ADD BX,word ptr [BP + 0x6]
1018:93f0  662bc0           SUB EAX,EAX
1018:93f3  66268987c849     MOV dword ptr ES:[BX + 0x49c8],EAX
1018:93f9  66268987684b     MOV dword ptr ES:[BX + 0x4b68],EAX
1018:93ff  c45e06           LES BX,[BP + 0x6]
1018:9402  8b76f0           MOV SI,word ptr [BP + -0x10]
1018:9405  268b80a84e       MOV AX,word ptr ES:[BX + SI + 0x4ea8]
1018:940a  24f6             AND AL,0xf6
1018:940c  e9fcfe           JMP 0x1018:930b
LAB_1018_9410:
1018:9410  837e1200         CMP word ptr [BP + 0x12],0x0
1018:9414  753c             JNZ 0x1018:9452
1018:9416  c45e06           LES BX,[BP + 0x6]
1018:9419  8b76f0           MOV SI,word ptr [BP + -0x10]
1018:941c  268b80a84e       MOV AX,word ptr ES:[BX + SI + 0x4ea8]
1018:9421  0c01             OR AL,0x1
1018:9423  03f3             ADD SI,BX
1018:9425  268984a84e       MOV word ptr ES:[SI + 0x4ea8],AX
1018:942a  662bc0           SUB EAX,EAX
1018:942d  662689870867     MOV dword ptr ES:[BX + 0x6708],EAX
1018:9433  662689876865     MOV dword ptr ES:[BX + 0x6568],EAX
1018:9439  26c78718518002   MOV word ptr ES:[BX + 0x5118],0x280
1018:9440  26c787e851e001   MOV word ptr ES:[BX + 0x51e8],0x1e0
1018:9447  be0100           MOV SI,0x1
1018:944a  2689b7ee04       MOV word ptr ES:[BX + 0x4ee],SI
1018:944f  eb2b             JMP 0x1018:947c
LAB_1018_9452:
1018:9452  c45e06           LES BX,[BP + 0x6]
1018:9455  8b76f0           MOV SI,word ptr [BP + -0x10]
1018:9458  268b80a84e       MOV AX,word ptr ES:[BX + SI + 0x4ea8]
1018:945d  24fe             AND AL,0xfe
1018:945f  03f3             ADD SI,BX
1018:9461  268984a84e       MOV word ptr ES:[SI + 0x4ea8],AX
1018:9466  8b4612           MOV AX,word ptr [BP + 0x12]
1018:9469  c1e003           SHL AX,0x3
1018:946c  03d8             ADD BX,AX
1018:946e  81c3a875         ADD BX,0x75a8
1018:9472  06               PUSH ES
1018:9473  53               PUSH BX
1018:9474  9a4801f012       CALLF 0x12f0:0148
1018:9479  beffff           MOV SI,0xffff
LAB_1018_947c:
1018:947c  c45e06           LES BX,[BP + 0x6]
1018:947f  8b7ef0           MOV DI,word ptr [BP + -0x10]
1018:9482  268b81a84e       MOV AX,word ptr ES:[BX + DI + 0x4ea8]
1018:9487  03fb             ADD DI,BX
1018:9489  0c02             OR AL,0x2
1018:948b  268985a84e       MOV word ptr ES:[DI + 0x4ea8],AX
1018:9490  8bc6             MOV AX,SI
1018:9492  5e               POP SI
1018:9493  5f               POP DI
1018:9494  c9               LEAVE
1018:9495  ca0e00           RETF 0xe
LAB_1018_9498:
1018:9498  33c0             XOR AX,AX
1018:949a  5e               POP SI
1018:949b  5f               POP DI
1018:949c  c9               LEAVE
1018:949d  ca0e00           RETF 0xe

; ==== anim_UpdateBounds ====
1018:94a0  c8060000         ENTER 0x6,0x0
1018:94a4  57               PUSH DI
1018:94a5  56               PUSH SI
1018:94a6  8b7e0a           MOV DI,word ptr [BP + 0xa]
1018:94a9  c45e06           LES BX,[BP + 0x6]
1018:94ac  8bc7             MOV AX,DI
1018:94ae  c1e002           SHL AX,0x2
1018:94b1  8db72855         LEA SI,[BX + 0x5528]
1018:94b5  03f0             ADD SI,AX
1018:94b7  66268b0c         MOV ECX,dword ptr ES:[SI]
1018:94bb  8bf3             MOV SI,BX
1018:94bd  03f0             ADD SI,AX
1018:94bf  6626898ce885     MOV dword ptr ES:[SI + 0x85e8],ECX
1018:94c5  8bce             MOV CX,SI
1018:94c7  8db7c856         LEA SI,[BX + 0x56c8]
1018:94cb  03f0             ADD SI,AX
1018:94cd  8946fe           MOV word ptr [BP + -0x2],AX
1018:94d0  66268b04         MOV EAX,dword ptr ES:[SI]
1018:94d4  8bf1             MOV SI,CX
1018:94d6  662689848887     MOV dword ptr ES:[SI + 0x8788],EAX
1018:94dc  8bc7             MOV AX,DI
1018:94de  03c7             ADD AX,DI
1018:94e0  8db75854         LEA SI,[BX + 0x5458]
1018:94e4  03f0             ADD SI,AX
1018:94e6  268b14           MOV DX,word ptr ES:[SI]
1018:94e9  8bf3             MOV SI,BX
1018:94eb  03f0             ADD SI,AX
1018:94ed  2689942889       MOV word ptr ES:[SI + 0x8928],DX
1018:94f2  8bd6             MOV DX,SI
1018:94f4  8db7c83c         LEA SI,[BX + 0x3cc8]
1018:94f8  0376fe           ADD SI,word ptr [BP + -0x2]
1018:94fb  8946fc           MOV word ptr [BP + -0x4],AX
1018:94fe  8956fa           MOV word ptr [BP + -0x6],DX
1018:9501  66268b04         MOV EAX,dword ptr ES:[SI]
1018:9505  8bf1             MOV SI,CX
1018:9507  66268984f889     MOV dword ptr ES:[SI + 0x89f8],EAX
1018:950d  8db7683e         LEA SI,[BX + 0x3e68]
1018:9511  0376fe           ADD SI,word ptr [BP + -0x2]
1018:9514  66268b04         MOV EAX,dword ptr ES:[SI]
1018:9518  8bf1             MOV SI,CX
1018:951a  66268984988b     MOV dword ptr ES:[SI + 0x8b98],EAX
1018:9520  8db70840         LEA SI,[BX + 0x4008]
1018:9524  0376fc           ADD SI,word ptr [BP + -0x4]
1018:9527  268b04           MOV AX,word ptr ES:[SI]
1018:952a  8b76fa           MOV SI,word ptr [BP + -0x6]
1018:952d  268984388d       MOV word ptr ES:[SI + 0x8d38],AX
1018:9532  268b87d004       MOV AX,word ptr ES:[BX + 0x4d0]
1018:9537  8bf1             MOV SI,CX
1018:9539  268b97d204       MOV DX,word ptr ES:[BX + 0x4d2]
1018:953e  2689849898       MOV word ptr ES:[SI + 0x9898],AX
1018:9543  2689949a98       MOV word ptr ES:[SI + 0x989a],DX
1018:9548  8db79898         LEA SI,[BX + 0x9898]
1018:954c  0376fe           ADD SI,word ptr [BP + -0x2]
1018:954f  66268b04         MOV EAX,dword ptr ES:[SI]
1018:9553  8bf1             MOV SI,CX
1018:9555  66268984088e     MOV dword ptr ES:[SI + 0x8e08],EAX
1018:955b  8db7d840         LEA SI,[BX + 0x40d8]
1018:955f  0376fe           ADD SI,word ptr [BP + -0x2]
1018:9562  66268b04         MOV EAX,dword ptr ES:[SI]
1018:9566  8bf1             MOV SI,CX
1018:9568  66268984a88f     MOV dword ptr ES:[SI + 0x8fa8],EAX
1018:956e  8b76fc           MOV SI,word ptr [BP + -0x4]
1018:9571  268b80a84e       MOV AX,word ptr ES:[BX + SI + 0x4ea8]
1018:9576  8b76fa           MOV SI,word ptr [BP + -0x6]
1018:9579  80e40f           AND AH,0xf
1018:957c  268984a84e       MOV word ptr ES:[SI + 0x4ea8],AX
1018:9581  8b76fc           MOV SI,word ptr [BP + -0x4]
1018:9584  268b88a84e       MOV CX,word ptr ES:[BX + SI + 0x4ea8]
1018:9589  8bc6             MOV AX,SI
1018:958b  8db77842         LEA SI,[BX + 0x4278]
1018:958f  03f0             ADD SI,AX
1018:9591  260b0c           OR CX,word ptr ES:[SI]
1018:9594  8b76fa           MOV SI,word ptr [BP + -0x6]
1018:9597  80cd40           OR CH,0x40
1018:959a  26898ca84e       MOV word ptr ES:[SI + 0x4ea8],CX
1018:959f  8db7f889         LEA SI,[BX + 0x89f8]
1018:95a3  0376fe           ADD SI,word ptr [BP + -0x2]
1018:95a6  66268b04         MOV EAX,dword ptr ES:[SI]
1018:95aa  8db7e885         LEA SI,[BX + 0x85e8]
1018:95ae  0376fe           ADD SI,word ptr [BP + -0x2]
1018:95b1  66263b04         CMP EAX,dword ptr ES:[SI]
1018:95b5  7533             JNZ 0x1018:95ea
1018:95b7  8bc7             MOV AX,DI
1018:95b9  c1e002           SHL AX,0x2
1018:95bc  8db7988b         LEA SI,[BX + 0x8b98]
1018:95c0  03f0             ADD SI,AX
1018:95c2  66268b0c         MOV ECX,dword ptr ES:[SI]
1018:95c6  8db78887         LEA SI,[BX + 0x8788]
1018:95ca  03f0             ADD SI,AX
1018:95cc  66263b0c         CMP ECX,dword ptr ES:[SI]
1018:95d0  7518             JNZ 0x1018:95ea
1018:95d2  8bc7             MOV AX,DI
1018:95d4  03c7             ADD AX,DI
1018:95d6  8db7388d         LEA SI,[BX + 0x8d38]
1018:95da  03f0             ADD SI,AX
1018:95dc  268b0c           MOV CX,word ptr ES:[SI]
1018:95df  8db72889         LEA SI,[BX + 0x8928]
1018:95e3  03f0             ADD SI,AX
1018:95e5  263b0c           CMP CX,word ptr ES:[SI]
1018:95e8  7419             JZ 0x1018:9603
LAB_1018_95ea:
1018:95ea  8bf3             MOV SI,BX
1018:95ec  8bc7             MOV AX,DI
1018:95ee  03c7             ADD AX,DI
1018:95f0  03f0             ADD SI,AX
1018:95f2  268b8ca84e       MOV CX,word ptr ES:[SI + 0x4ea8]
1018:95f7  80cd80           OR CH,0x80
1018:95fa  8bf3             MOV SI,BX
1018:95fc  03f0             ADD SI,AX
1018:95fe  26898ca84e       MOV word ptr ES:[SI + 0x4ea8],CX
LAB_1018_9603:
1018:9603  b80100           MOV AX,0x1
1018:9606  5e               POP SI
1018:9607  5f               POP DI
1018:9608  c9               LEAVE
1018:9609  ca0600           RETF 0x6

; ==== stage_UpdatePaletteFade ====
1018:960c  55               PUSH BP
1018:960d  8bec             MOV BP,SP
1018:960f  57               PUSH DI
1018:9610  56               PUSH SI
1018:9611  c45e06           LES BX,[BP + 0x6]
1018:9614  9b               WAIT
1018:9615  26db872429       FILD dword ptr ES:[BX + 0x2924]
1018:961a  9b               WAIT
1018:961b  26dd9f6c04       FSTP double ptr ES:[BX + 0x46c]
1018:9620  9b               WAIT
1018:9621  26db872829       FILD dword ptr ES:[BX + 0x2928]
1018:9626  9b               WAIT
1018:9627  26dd9f7404       FSTP double ptr ES:[BX + 0x474]
1018:962c  9b               WAIT
1018:962d  26db872c29       FILD dword ptr ES:[BX + 0x292c]
1018:9632  9b               WAIT
1018:9633  26dd9f7c04       FSTP double ptr ES:[BX + 0x47c]
1018:9638  9b               WAIT
1018:9639  26db873029       FILD dword ptr ES:[BX + 0x2930]
1018:963e  9b               WAIT
1018:963f  26dd9f8404       FSTP double ptr ES:[BX + 0x484]
1018:9644  9b               WAIT
1018:9645  26db873429       FILD dword ptr ES:[BX + 0x2934]
1018:964a  9b               WAIT
1018:964b  26dd9f8c04       FSTP double ptr ES:[BX + 0x48c]
1018:9650  9b               WAIT
1018:9651  26db873829       FILD dword ptr ES:[BX + 0x2938]
1018:9656  9b               WAIT
1018:9657  26dd9f9404       FSTP double ptr ES:[BX + 0x494]
1018:965c  9b               WAIT
1018:965d  26db873c29       FILD dword ptr ES:[BX + 0x293c]
1018:9662  9b               WAIT
1018:9663  26dd9f9c04       FSTP double ptr ES:[BX + 0x49c]
1018:9668  9b               WAIT
1018:9669  26db874029       FILD dword ptr ES:[BX + 0x2940]
1018:966e  9b               WAIT
1018:966f  26dd9fa404       FSTP double ptr ES:[BX + 0x4a4]
1018:9674  9b               WAIT
1018:9675  26db874429       FILD dword ptr ES:[BX + 0x2944]
1018:967a  9b               WAIT
1018:967b  26dd9fbc04       FSTP double ptr ES:[BX + 0x4bc]
1018:9680  90               NOP
1018:9681  9b               WAIT
1018:9682  81c3bc04         ADD BX,0x4bc
1018:9686  9b               WAIT
1018:9687  26dd07           FLD double ptr ES:[BX]
1018:968a  9b               WAIT
1018:968b  dc160e11         FCOM double ptr [0x110e]
1018:968f  9b               WAIT
1018:9690  ddd8             FSTP ST0
1018:9692  9bdfe0           FSTSW AX
1018:9695  9e               SAHF
1018:9696  7314             JNC 0x1018:96ac
1018:9698  8b4606           MOV AX,word ptr [BP + 0x6]
1018:969b  8b5608           MOV DX,word ptr [BP + 0x8]
1018:969e  05bc04           ADD AX,0x4bc
1018:96a1  8bf8             MOV DI,AX
1018:96a3  be0e11           MOV SI,0x110e
1018:96a6  8ec2             MOV ES,DX
1018:96a8  66a5             MOVSD ES:DI,SI
1018:96aa  66a5             MOVSD ES:DI,SI
LAB_1018_96ac:
1018:96ac  c45e06           LES BX,[BP + 0x6]
1018:96af  8db78404         LEA SI,[BX + 0x484]
1018:96b3  9b               WAIT
1018:96b4  26dd04           FLD double ptr ES:[SI]
1018:96b7  8db77c04         LEA SI,[BX + 0x47c]
1018:96bb  9b               WAIT
1018:96bc  26dc24           FSUB double ptr ES:[SI]
1018:96bf  8db7bc04         LEA SI,[BX + 0x4bc]
1018:96c3  9b               WAIT
1018:96c4  26dc0c           FMUL double ptr ES:[SI]
1018:96c7  8dbf9c04         LEA DI,[BX + 0x49c]
1018:96cb  9b               WAIT
1018:96cc  26dd05           FLD double ptr ES:[DI]
1018:96cf  8dbf9404         LEA DI,[BX + 0x494]
1018:96d3  9b               WAIT
1018:96d4  26dc25           FSUB double ptr ES:[DI]
1018:96d7  9b               WAIT
1018:96d8  def9             FDIVP
1018:96da  9b               WAIT
1018:96db  26dd9fac04       FSTP double ptr ES:[BX + 0x4ac]
1018:96e0  90               NOP
1018:96e1  9b               WAIT
1018:96e2  81c3ac04         ADD BX,0x4ac
1018:96e6  9b               WAIT
1018:96e7  26dd07           FLD double ptr ES:[BX]
1018:96ea  9b               WAIT
1018:96eb  26dd04           FLD double ptr ES:[SI]
1018:96ee  9b               WAIT
1018:96ef  d8d1             FCOM
1018:96f1  9b               WAIT
1018:96f2  ddd8             FSTP ST0
1018:96f4  9b               WAIT
1018:96f5  ddd8             FSTP ST0
1018:96f7  9bdfe0           FSTSW AX
1018:96fa  9e               SAHF
1018:96fb  7313             JNC 0x1018:9710
1018:96fd  c45e06           LES BX,[BP + 0x6]
1018:9700  8db7bc04         LEA SI,[BX + 0x4bc]
1018:9704  9b               WAIT
1018:9705  26dd04           FLD double ptr ES:[SI]
1018:9708  9b               WAIT
1018:9709  26dd9fac04       FSTP double ptr ES:[BX + 0x4ac]
1018:970e  90               NOP
1018:970f  9b               WAIT
LAB_1018_9710:
1018:9710  c45e06           LES BX,[BP + 0x6]
1018:9713  81c3ac04         ADD BX,0x4ac
1018:9717  9b               WAIT
1018:9718  26dd07           FLD double ptr ES:[BX]
1018:971b  9b               WAIT
1018:971c  dc160e11         FCOM double ptr [0x110e]
1018:9720  9b               WAIT
1018:9721  ddd8             FSTP ST0
1018:9723  9bdfe0           FSTSW AX
1018:9726  9e               SAHF
1018:9727  7311             JNC 0x1018:973a
1018:9729  8b4606           MOV AX,word ptr [BP + 0x6]
1018:972c  8cc2             MOV DX,ES
1018:972e  05ac04           ADD AX,0x4ac
1018:9731  8bf8             MOV DI,AX
1018:9733  be0e11           MOV SI,0x110e
1018:9736  66a5             MOVSD ES:DI,SI
1018:9738  66a5             MOVSD ES:DI,SI
LAB_1018_973a:
1018:973a  8b5e06           MOV BX,word ptr [BP + 0x6]
1018:973d  8db7ac04         LEA SI,[BX + 0x4ac]
1018:9741  9b               WAIT
1018:9742  26dd04           FLD double ptr ES:[SI]
1018:9745  8db7bc04         LEA SI,[BX + 0x4bc]
1018:9749  9b               WAIT
1018:974a  26dc14           FCOM double ptr ES:[SI]
1018:974d  9b               WAIT
1018:974e  ddd8             FSTP ST0
1018:9750  9bdfe0           FSTSW AX
1018:9753  9e               SAHF
1018:9754  7406             JZ 0x1018:975c
1018:9756  b80100           MOV AX,0x1
1018:9759  eb03             JMP 0x1018:975e
LAB_1018_975c:
1018:975c  33c0             XOR AX,AX
LAB_1018_975e:
1018:975e  268987ce04       MOV word ptr ES:[BX + 0x4ce],AX
1018:9763  0bc0             OR AX,AX
1018:9765  7437             JZ 0x1018:979e
1018:9767  c45e06           LES BX,[BP + 0x6]
1018:976a  8db7bc04         LEA SI,[BX + 0x4bc]
1018:976e  9b               WAIT
1018:976f  26dd04           FLD double ptr ES:[SI]
1018:9772  9ad0130010       CALLF 0x1000:13d0
1018:9777  c45e06           LES BX,[BP + 0x6]
1018:977a  9b               WAIT
1018:977b  26dd9fc404       FSTP double ptr ES:[BX + 0x4c4]
1018:9780  90               NOP
1018:9781  9b               WAIT
1018:9782  8db7ac04         LEA SI,[BX + 0x4ac]
1018:9786  9b               WAIT
1018:9787  26dd04           FLD double ptr ES:[SI]
1018:978a  9ad0130010       CALLF 0x1000:13d0
1018:978f  c45e06           LES BX,[BP + 0x6]
1018:9792  9b               WAIT
1018:9793  26dd9fb404       FSTP double ptr ES:[BX + 0x4b4]
1018:9798  90               NOP
1018:9799  9b               WAIT
1018:979a  e9dc00           JMP 0x1018:9879
LAB_1018_979e:
1018:979e  c45e06           LES BX,[BP + 0x6]
1018:97a1  8db7ac04         LEA SI,[BX + 0x4ac]
1018:97a5  9b               WAIT
1018:97a6  26dd04           FLD double ptr ES:[SI]
1018:97a9  9ad0130010       CALLF 0x1000:13d0
1018:97ae  c45e06           LES BX,[BP + 0x6]
1018:97b1  9b               WAIT
1018:97b2  26dd9fb404       FSTP double ptr ES:[BX + 0x4b4]
1018:97b7  90               NOP
1018:97b8  9b               WAIT
1018:97b9  1e               PUSH DS
1018:97ba  8dbfc404         LEA DI,[BX + 0x4c4]
1018:97be  8db7b404         LEA SI,[BX + 0x4b4]
1018:97c2  06               PUSH ES
1018:97c3  1f               POP DS
1018:97c4  66a5             MOVSD ES:DI,SI
1018:97c6  66a5             MOVSD ES:DI,SI
1018:97c8  1f               POP DS
1018:97c9  c45e06           LES BX,[BP + 0x6]
1018:97cc  81c37c04         ADD BX,0x47c
1018:97d0  9b               WAIT
1018:97d1  26dd07           FLD double ptr ES:[BX]
1018:97d4  9b               WAIT
1018:97d5  dc161611         FCOM double ptr [0x1116]
1018:97d9  9b               WAIT
1018:97da  ddd8             FSTP ST0
1018:97dc  9bdfe0           FSTSW AX
1018:97df  9e               SAHF
1018:97e0  0f859200         JNZ 0x1018:9876
1018:97e4  8b5e06           MOV BX,word ptr [BP + 0x6]
1018:97e7  8db76c04         LEA SI,[BX + 0x46c]
1018:97eb  9b               WAIT
1018:97ec  26dd04           FLD double ptr ES:[SI]
1018:97ef  81c38404         ADD BX,0x484
1018:97f3  9b               WAIT
1018:97f4  26dc17           FCOM double ptr ES:[BX]
1018:97f7  9b               WAIT
1018:97f8  ddd8             FSTP ST0
1018:97fa  9bdfe0           FSTSW AX
1018:97fd  9e               SAHF
1018:97fe  7576             JNZ 0x1018:9876
1018:9800  8b5e06           MOV BX,word ptr [BP + 0x6]
1018:9803  81c38c04         ADD BX,0x48c
1018:9807  9b               WAIT
1018:9808  26dd07           FLD double ptr ES:[BX]
1018:980b  9b               WAIT
1018:980c  dc161611         FCOM double ptr [0x1116]
1018:9810  9b               WAIT
1018:9811  ddd8             FSTP ST0
1018:9813  9bdfe0           FSTSW AX
1018:9816  9e               SAHF
1018:9817  755d             JNZ 0x1018:9876
1018:9819  8b5e06           MOV BX,word ptr [BP + 0x6]
1018:981c  81c39404         ADD BX,0x494
1018:9820  9b               WAIT
1018:9821  26dd07           FLD double ptr ES:[BX]
1018:9824  9b               WAIT
1018:9825  dc161611         FCOM double ptr [0x1116]
1018:9829  9b               WAIT
1018:982a  ddd8             FSTP ST0
1018:982c  9bdfe0           FSTSW AX
1018:982f  9e               SAHF
1018:9830  7544             JNZ 0x1018:9876
1018:9832  8b5e06           MOV BX,word ptr [BP + 0x6]
1018:9835  8db76c04         LEA SI,[BX + 0x46c]
1018:9839  9b               WAIT
1018:983a  26dd04           FLD double ptr ES:[SI]
1018:983d  81c39c04         ADD BX,0x49c
1018:9841  9b               WAIT
1018:9842  26dc17           FCOM double ptr ES:[BX]
1018:9845  9b               WAIT
1018:9846  ddd8             FSTP ST0
1018:9848  9bdfe0           FSTSW AX
1018:984b  9e               SAHF
1018:984c  7528             JNZ 0x1018:9876
1018:984e  8b5e06           MOV BX,word ptr [BP + 0x6]
1018:9851  8db77404         LEA SI,[BX + 0x474]
1018:9855  9b               WAIT
1018:9856  26dd04           FLD double ptr ES:[SI]
1018:9859  81c3a404         ADD BX,0x4a4
1018:985d  9b               WAIT
1018:985e  26dc17           FCOM double ptr ES:[BX]
1018:9861  9b               WAIT
1018:9862  ddd8             FSTP ST0
1018:9864  9bdfe0           FSTSW AX
1018:9867  9e               SAHF
1018:9868  750c             JNZ 0x1018:9876
1018:986a  8b5e06           MOV BX,word ptr [BP + 0x6]
1018:986d  26c787cc040100   MOV word ptr ES:[BX + 0x4cc],0x1
1018:9874  eb0a             JMP 0x1018:9880
LAB_1018_9876:
1018:9876  8b5e06           MOV BX,word ptr [BP + 0x6]
LAB_1018_9879:
1018:9879  26c787cc040000   MOV word ptr ES:[BX + 0x4cc],0x0
LAB_1018_9880:
1018:9880  b80100           MOV AX,0x1
1018:9883  5e               POP SI
1018:9884  5f               POP DI
1018:9885  c9               LEAVE
1018:9886  ca0400           RETF 0x4

; ==== anim_SavePrevBounds ====
1018:988a  c80c0000         ENTER 0xc,0x0
1018:988e  57               PUSH DI
1018:988f  56               PUSH SI
1018:9890  c47e06           LES DI,[BP + 0x6]
1018:9893  8b5e0a           MOV BX,word ptr [BP + 0xa]
1018:9896  8bc3             MOV AX,BX
1018:9898  c1e002           SHL AX,0x2
1018:989b  8db51844         LEA SI,[DI + 0x4418]
1018:989f  03f0             ADD SI,AX
1018:98a1  66268b0c         MOV ECX,dword ptr ES:[SI]
1018:98a5  8bf7             MOV SI,DI
1018:98a7  03f0             ADD SI,AX
1018:98a9  6626898c286f     MOV dword ptr ES:[SI + 0x6f28],ECX
1018:98af  8bf7             MOV SI,DI
1018:98b1  03f0             ADD SI,AX
1018:98b3  662683bc286f00   CMP dword ptr ES:[SI + 0x6f28],0x0
1018:98ba  7512             JNZ 0x1018:98ce
1018:98bc  8bf7             MOV SI,DI
1018:98be  8bc3             MOV AX,BX
1018:98c0  03c3             ADD AX,BX
1018:98c2  03f0             ADD SI,AX
1018:98c4  26c78438730000   MOV word ptr ES:[SI + 0x7338],0x0
1018:98cb  eb5e             JMP 0x1018:992b
LAB_1018_98ce:
1018:98ce  8bc3             MOV AX,BX
1018:98d0  03c3             ADD AX,BX
1018:98d2  8db5b845         LEA SI,[DI + 0x45b8]
1018:98d6  03f0             ADD SI,AX
1018:98d8  268b0c           MOV CX,word ptr ES:[SI]
1018:98db  8bf7             MOV SI,DI
1018:98dd  03f0             ADD SI,AX
1018:98df  26898cc870       MOV word ptr ES:[SI + 0x70c8],CX
1018:98e4  8bce             MOV CX,SI
1018:98e6  8db58846         LEA SI,[DI + 0x4688]
1018:98ea  03f0             ADD SI,AX
1018:98ec  268b14           MOV DX,word ptr ES:[SI]
1018:98ef  8bf1             MOV SI,CX
1018:98f1  2689949871       MOV word ptr ES:[SI + 0x7198],DX
1018:98f6  8db55847         LEA SI,[DI + 0x4758]
1018:98fa  03f0             ADD SI,AX
1018:98fc  268b14           MOV DX,word ptr ES:[SI]
1018:98ff  8bf1             MOV SI,CX
1018:9901  2689946872       MOV word ptr ES:[SI + 0x7268],DX
1018:9906  8db52848         LEA SI,[DI + 0x4828]
1018:990a  03f0             ADD SI,AX
1018:990c  268b14           MOV DX,word ptr ES:[SI]
1018:990f  8bf1             MOV SI,CX
1018:9911  80ca01           OR DL,0x1
1018:9914  2689943873       MOV word ptr ES:[SI + 0x7338],DX
1018:9919  8db5a84e         LEA SI,[DI + 0x4ea8]
1018:991d  03f0             ADD SI,AX
1018:991f  268b04           MOV AX,word ptr ES:[SI]
1018:9922  8bf1             MOV SI,CX
1018:9924  0c09             OR AL,0x9
1018:9926  268984a84e       MOV word ptr ES:[SI + 0x4ea8],AX
LAB_1018_992b:
1018:992b  8bc3             MOV AX,BX
1018:992d  03c3             ADD AX,BX
1018:992f  8db5a84e         LEA SI,[DI + 0x4ea8]
1018:9933  03f0             ADD SI,AX
1018:9935  268b0c           MOV CX,word ptr ES:[SI]
1018:9938  80c902           OR CL,0x2
1018:993b  8bf7             MOV SI,DI
1018:993d  03f0             ADD SI,AX
1018:993f  26898ca84e       MOV word ptr ES:[SI + 0x4ea8],CX
1018:9944  c746f80000       MOV word ptr [BP + -0x8],0x0
1018:9949  c746f60200       MOV word ptr [BP + -0xa],0x2
1018:994e  c746f40100       MOV word ptr [BP + -0xc],0x1
1018:9953  8bf7             MOV SI,DI
1018:9955  8bc3             MOV AX,BX
1018:9957  c1e002           SHL AX,0x2
1018:995a  03f0             ADD SI,AX
1018:995c  662683bc286f00   CMP dword ptr ES:[SI + 0x6f28],0x0
1018:9963  7513             JNZ 0x1018:9978
1018:9965  8bf7             MOV SI,DI
1018:9967  8bc3             MOV AX,BX
1018:9969  03c3             ADD AX,BX
1018:996b  03f0             ADD SI,AX
1018:996d  26c78408740000   MOV word ptr ES:[SI + 0x7408],0x0
1018:9974  16               PUSH SS
1018:9975  1f               POP DS
1018:9976  eb54             JMP 0x1018:99cc
LAB_1018_9978:
1018:9978  8bf7             MOV SI,DI
1018:997a  8bc3             MOV AX,BX
1018:997c  c1e002           SHL AX,0x2
1018:997f  03f0             ADD SI,AX
1018:9981  268b84286f       MOV AX,word ptr ES:[SI + 0x6f28]
1018:9986  268b942a6f       MOV DX,word ptr ES:[SI + 0x6f2a]
1018:998b  8946fa           MOV word ptr [BP + -0x6],AX
1018:998e  8eda             MOV DS,DX
1018:9990  8b76f6           MOV SI,word ptr [BP + -0xa]
LAB_1018_9993:
1018:9993  8b5efa           MOV BX,word ptr [BP + -0x6]
1018:9996  ff46fa           INC word ptr [BP + -0x6]
1018:9999  8a1f             MOV BL,byte ptr [BX]
1018:999b  2aff             SUB BH,BH
1018:999d  0bdb             OR BX,BX
1018:999f  740f             JZ 0x1018:99b0
1018:99a1  8b46f4           MOV AX,word ptr [BP + -0xc]
1018:99a4  03c6             ADD AX,SI
1018:99a6  8976f4           MOV word ptr [BP + -0xc],SI
1018:99a9  8bf0             MOV SI,AX
1018:99ab  f7eb             IMUL BX
1018:99ad  0146f8           ADD word ptr [BP + -0x8],AX
LAB_1018_99b0:
1018:99b0  0bdb             OR BX,BX
1018:99b2  75df             JNZ 0x1018:9993
1018:99b4  16               PUSH SS
1018:99b5  1f               POP DS
1018:99b6  8b7e06           MOV DI,word ptr [BP + 0x6]
1018:99b9  8b5e0a           MOV BX,word ptr [BP + 0xa]
1018:99bc  8bf7             MOV SI,DI
1018:99be  8bc3             MOV AX,BX
1018:99c0  03c3             ADD AX,BX
1018:99c2  03f0             ADD SI,AX
1018:99c4  8b46f8           MOV AX,word ptr [BP + -0x8]
1018:99c7  2689840874       MOV word ptr ES:[SI + 0x7408],AX
LAB_1018_99cc:
1018:99cc  8bc3             MOV AX,BX
1018:99ce  03c3             ADD AX,BX
1018:99d0  8db50874         LEA SI,[DI + 0x7408]
1018:99d4  03f0             ADD SI,AX
1018:99d6  268b0c           MOV CX,word ptr ES:[SI]
1018:99d9  8bf7             MOV SI,DI
1018:99db  03f0             ADD SI,AX
1018:99dd  b80100           MOV AX,0x1
1018:99e0  26898c0874       MOV word ptr ES:[SI + 0x7408],CX
1018:99e5  5e               POP SI
1018:99e6  5f               POP DI
1018:99e7  c9               LEAVE
1018:99e8  ca0600           RETF 0x6

; ==== anim_TickSlot ====
1018:99ec  c81c0000         ENTER 0x1c,0x0
1018:99f0  57               PUSH DI
1018:99f1  56               PUSH SI
1018:99f2  8b7e0a           MOV DI,word ptr [BP + 0xa]
1018:99f5  c47606           LES SI,[BP + 0x6]
1018:99f8  33c0             XOR AX,AX
1018:99fa  8946f4           MOV word ptr [BP + -0xc],AX
1018:99fd  8946f8           MOV word ptr [BP + -0x8],AX
1018:9a00  8bcf             MOV CX,DI
1018:9a02  03cf             ADD CX,DI
1018:9a04  894eec           MOV word ptr [BP + -0x14],CX
1018:9a07  8d9c8839         LEA BX,[SI + 0x3988]
1018:9a0b  03d9             ADD BX,CX
1018:9a0d  263907           CMP word ptr ES:[BX],AX
1018:9a10  746d             JZ 0x1018:9a7f
1018:9a12  8bde             MOV BX,SI
1018:9a14  03d9             ADD BX,CX
1018:9a16  268b87a84e       MOV AX,word ptr ES:[BX + 0x4ea8]
1018:9a1b  8bc8             MOV CX,AX
1018:9a1d  8d97a84e         LEA DX,[BX + 0x4ea8]
1018:9a21  8d9c583a         LEA BX,[SI + 0x3a58]
1018:9a25  035eec           ADD BX,word ptr [BP + -0x14]
1018:9a28  262307           AND AX,word ptr ES:[BX]
1018:9a2b  8bde             MOV BX,SI
1018:9a2d  035eec           ADD BX,word ptr [BP + -0x14]
1018:9a30  268987a84e       MOV word ptr ES:[BX + 0x4ea8],AX
1018:9a35  8bc3             MOV AX,BX
1018:9a37  8bda             MOV BX,DX
1018:9a39  268b17           MOV DX,word ptr ES:[BX]
1018:9a3c  895eea           MOV word ptr [BP + -0x16],BX
1018:9a3f  8d9c283b         LEA BX,[SI + 0x3b28]
1018:9a43  035eec           ADD BX,word ptr [BP + -0x14]
1018:9a46  260b17           OR DX,word ptr ES:[BX]
1018:9a49  8bd8             MOV BX,AX
1018:9a4b  268997a84e       MOV word ptr ES:[BX + 0x4ea8],DX
1018:9a50  33d2             XOR DX,DX
1018:9a52  268997583a       MOV word ptr ES:[BX + 0x3a58],DX
1018:9a57  268997283b       MOV word ptr ES:[BX + 0x3b28],DX
1018:9a5c  8b5eea           MOV BX,word ptr [BP + -0x16]
1018:9a5f  26390f           CMP word ptr ES:[BX],CX
1018:9a62  7406             JZ 0x1018:9a6a
1018:9a64  b80100           MOV AX,0x1
1018:9a67  eb04             JMP 0x1018:9a6d
LAB_1018_9a6a:
1018:9a6a  b8ffff           MOV AX,0xffff
LAB_1018_9a6d:
1018:9a6d  48               DEC AX
1018:9a6e  7505             JNZ 0x1018:9a75
1018:9a70  c746f40100       MOV word ptr [BP + -0xc],0x1
LAB_1018_9a75:
1018:9a75  8bde             MOV BX,SI
1018:9a77  035eec           ADD BX,word ptr [BP + -0x14]
1018:9a7a  2689978839       MOV word ptr ES:[BX + 0x3988],DX
LAB_1018_9a7f:
1018:9a7f  8d9c4829         LEA BX,[SI + 0x2948]
1018:9a83  035eec           ADD BX,word ptr [BP + -0x14]
1018:9a86  26833f00         CMP word ptr ES:[BX],0x0
1018:9a8a  741c             JZ 0x1018:9aa8
1018:9a8c  57               PUSH DI
1018:9a8d  ff7608           PUSH word ptr [BP + 0x8]
1018:9a90  56               PUSH SI
1018:9a91  9aaa821810       CALLF 0x1018:82aa
1018:9a96  8bde             MOV BX,SI
1018:9a98  035eec           ADD BX,word ptr [BP + -0x14]
1018:9a9b  8e4608           MOV ES,word ptr [BP + 0x8]
1018:9a9e  26c78748290000   MOV word ptr ES:[BX + 0x2948],0x0
1018:9aa5  8e4608           MOV ES,word ptr [BP + 0x8]
LAB_1018_9aa8:
1018:9aa8  8d9ce82a         LEA BX,[SI + 0x2ae8]
1018:9aac  035eec           ADD BX,word ptr [BP + -0x14]
1018:9aaf  26833f00         CMP word ptr ES:[BX],0x0
1018:9ab3  741c             JZ 0x1018:9ad1
1018:9ab5  57               PUSH DI
1018:9ab6  ff7608           PUSH word ptr [BP + 0x8]
1018:9ab9  56               PUSH SI
1018:9aba  9a6e891810       CALLF 0x1018:896e
1018:9abf  8bde             MOV BX,SI
1018:9ac1  035eec           ADD BX,word ptr [BP + -0x14]
1018:9ac4  8e4608           MOV ES,word ptr [BP + 0x8]
1018:9ac7  26c787e82a0000   MOV word ptr ES:[BX + 0x2ae8],0x0
1018:9ace  8e4608           MOV ES,word ptr [BP + 0x8]
LAB_1018_9ad1:
1018:9ad1  8d9c582d         LEA BX,[SI + 0x2d58]
1018:9ad5  035eec           ADD BX,word ptr [BP + -0x14]
1018:9ad8  26833f00         CMP word ptr ES:[BX],0x0
1018:9adc  7421             JZ 0x1018:9aff
1018:9ade  57               PUSH DI
1018:9adf  ff7608           PUSH word ptr [BP + 0x8]
1018:9ae2  56               PUSH SI
1018:9ae3  9a3a8c1810       CALLF 0x1018:8c3a
1018:9ae8  48               DEC AX
1018:9ae9  7505             JNZ 0x1018:9af0
1018:9aeb  c746f40100       MOV word ptr [BP + -0xc],0x1
LAB_1018_9af0:
1018:9af0  8e4608           MOV ES,word ptr [BP + 0x8]
1018:9af3  8bde             MOV BX,SI
1018:9af5  035eec           ADD BX,word ptr [BP + -0x14]
1018:9af8  26c787582d0000   MOV word ptr ES:[BX + 0x2d58],0x0
LAB_1018_9aff:
1018:9aff  8d9cf82e         LEA BX,[SI + 0x2ef8]
1018:9b03  035eec           ADD BX,word ptr [BP + -0x14]
1018:9b06  26833f00         CMP word ptr ES:[BX],0x0
1018:9b0a  0f84d700         JZ 0x1018:9be5
1018:9b0e  8bde             MOV BX,SI
1018:9b10  8bc7             MOV AX,DI
1018:9b12  c1e002           SHL AX,0x2
1018:9b15  03d8             ADD BX,AX
1018:9b17  8946e8           MOV word ptr [BP + -0x18],AX
1018:9b1a  66268b8fc82f     MOV ECX,dword ptr ES:[BX + 0x2fc8]
1018:9b20  8d9c2855         LEA BX,[SI + 0x5528]
1018:9b24  03d8             ADD BX,AX
1018:9b26  66263b0f         CMP ECX,dword ptr ES:[BX]
1018:9b2a  751e             JNZ 0x1018:9b4a
1018:9b2c  8d9c6831         LEA BX,[SI + 0x3168]
1018:9b30  03d8             ADD BX,AX
1018:9b32  66268b07         MOV EAX,dword ptr ES:[BX]
1018:9b36  8d9cc856         LEA BX,[SI + 0x56c8]
1018:9b3a  035ee8           ADD BX,word ptr [BP + -0x18]
1018:9b3d  66263b07         CMP EAX,dword ptr ES:[BX]
1018:9b41  7507             JNZ 0x1018:9b4a
1018:9b43  b9ffff           MOV CX,0xffff
1018:9b46  e98800           JMP 0x1018:9bd1
LAB_1018_9b4a:
1018:9b4a  8bde             MOV BX,SI
1018:9b4c  035ee8           ADD BX,word ptr [BP + -0x18]
1018:9b4f  66268b87c82f     MOV EAX,dword ptr ES:[BX + 0x2fc8]
1018:9b55  8d8fc82f         LEA CX,[BX + 0x2fc8]
1018:9b59  8bde             MOV BX,SI
1018:9b5b  035ee8           ADD BX,word ptr [BP + -0x18]
1018:9b5e  662689872855     MOV dword ptr ES:[BX + 0x5528],EAX
1018:9b64  8bc3             MOV AX,BX
1018:9b66  8bde             MOV BX,SI
1018:9b68  035ee8           ADD BX,word ptr [BP + -0x18]
1018:9b6b  8946e6           MOV word ptr [BP + -0x1a],AX
1018:9b6e  268b876831       MOV AX,word ptr ES:[BX + 0x3168]
1018:9b73  268b976a31       MOV DX,word ptr ES:[BX + 0x316a]
1018:9b78  50               PUSH AX
1018:9b79  8d876831         LEA AX,[BX + 0x3168]
1018:9b7d  8946e4           MOV word ptr [BP + -0x1c],AX
1018:9b80  58               POP AX
1018:9b81  8b5ee6           MOV BX,word ptr [BP + -0x1a]
1018:9b84  268987c856       MOV word ptr ES:[BX + 0x56c8],AX
1018:9b89  268997ca56       MOV word ptr ES:[BX + 0x56ca],DX
1018:9b8e  8bd9             MOV BX,CX
1018:9b90  9b               WAIT
1018:9b91  26db07           FILD dword ptr ES:[BX]
1018:9b94  8bde             MOV BX,SI
1018:9b96  8bc7             MOV AX,DI
1018:9b98  c1e003           SHL AX,0x3
1018:9b9b  03d8             ADD BX,AX
1018:9b9d  9b               WAIT
1018:9b9e  26dd9fa85b       FSTP double ptr ES:[BX + 0x5ba8]
1018:9ba3  90               NOP
1018:9ba4  9b               WAIT
1018:9ba5  8bc3             MOV AX,BX
1018:9ba7  8b5ee4           MOV BX,word ptr [BP + -0x1c]
1018:9baa  9b               WAIT
1018:9bab  26db07           FILD dword ptr ES:[BX]
1018:9bae  8bd8             MOV BX,AX
1018:9bb0  9b               WAIT
1018:9bb1  26dd9fe85e       FSTP double ptr ES:[BX + 0x5ee8]
1018:9bb6  90               NOP
1018:9bb7  9b               WAIT
1018:9bb8  8d9ca84e         LEA BX,[SI + 0x4ea8]
1018:9bbc  035eec           ADD BX,word ptr [BP + -0x14]
1018:9bbf  268b07           MOV AX,word ptr ES:[BX]
1018:9bc2  0c02             OR AL,0x2
1018:9bc4  8bde             MOV BX,SI
1018:9bc6  035eec           ADD BX,word ptr [BP + -0x14]
1018:9bc9  b90100           MOV CX,0x1
1018:9bcc  268987a84e       MOV word ptr ES:[BX + 0x4ea8],AX
LAB_1018_9bd1:
1018:9bd1  49               DEC CX
1018:9bd2  7505             JNZ 0x1018:9bd9
1018:9bd4  c746f80100       MOV word ptr [BP + -0x8],0x1
LAB_1018_9bd9:
1018:9bd9  8bde             MOV BX,SI
1018:9bdb  035eec           ADD BX,word ptr [BP + -0x14]
1018:9bde  26c787f82e0000   MOV word ptr ES:[BX + 0x2ef8],0x0
LAB_1018_9be5:
1018:9be5  8d9c7835         LEA BX,[SI + 0x3578]
1018:9be9  035eec           ADD BX,word ptr [BP + -0x14]
1018:9bec  26833f00         CMP word ptr ES:[BX],0x0
1018:9bf0  0f848400         JZ 0x1018:9c78
1018:9bf4  8d9c4836         LEA BX,[SI + 0x3648]
1018:9bf8  035eec           ADD BX,word ptr [BP + -0x14]
1018:9bfb  268b07           MOV AX,word ptr ES:[BX]
1018:9bfe  8d9cb852         LEA BX,[SI + 0x52b8]
1018:9c02  035eec           ADD BX,word ptr [BP + -0x14]
1018:9c05  263b07           CMP AX,word ptr ES:[BX]
1018:9c08  751c             JNZ 0x1018:9c26
1018:9c0a  8d9c1837         LEA BX,[SI + 0x3718]
1018:9c0e  035eec           ADD BX,word ptr [BP + -0x14]
1018:9c11  268b07           MOV AX,word ptr ES:[BX]
1018:9c14  8d9c8853         LEA BX,[SI + 0x5388]
1018:9c18  035eec           ADD BX,word ptr [BP + -0x14]
1018:9c1b  263b07           CMP AX,word ptr ES:[BX]
1018:9c1e  7506             JNZ 0x1018:9c26
1018:9c20  b9ffff           MOV CX,0xffff
1018:9c23  eb3f             JMP 0x1018:9c64
LAB_1018_9c26:
1018:9c26  8d9c4836         LEA BX,[SI + 0x3648]
1018:9c2a  035eec           ADD BX,word ptr [BP + -0x14]
1018:9c2d  268b07           MOV AX,word ptr ES:[BX]
1018:9c30  8bde             MOV BX,SI
1018:9c32  035eec           ADD BX,word ptr [BP + -0x14]
1018:9c35  268987b852       MOV word ptr ES:[BX + 0x52b8],AX
1018:9c3a  8bc3             MOV AX,BX
1018:9c3c  8d9c1837         LEA BX,[SI + 0x3718]
1018:9c40  035eec           ADD BX,word ptr [BP + -0x14]
1018:9c43  268b0f           MOV CX,word ptr ES:[BX]
1018:9c46  8bd8             MOV BX,AX
1018:9c48  26898f8853       MOV word ptr ES:[BX + 0x5388],CX
1018:9c4d  8d9ca84e         LEA BX,[SI + 0x4ea8]
1018:9c51  035eec           ADD BX,word ptr [BP + -0x14]
1018:9c54  268b0f           MOV CX,word ptr ES:[BX]
1018:9c57  8bd8             MOV BX,AX
1018:9c59  80c902           OR CL,0x2
1018:9c5c  26898fa84e       MOV word ptr ES:[BX + 0x4ea8],CX
1018:9c61  b90100           MOV CX,0x1
LAB_1018_9c64:
1018:9c64  49               DEC CX
1018:9c65  7505             JNZ 0x1018:9c6c
1018:9c67  c746f40100       MOV word ptr [BP + -0xc],0x1
LAB_1018_9c6c:
1018:9c6c  8bde             MOV BX,SI
1018:9c6e  035eec           ADD BX,word ptr [BP + -0x14]
1018:9c71  26c78778350000   MOV word ptr ES:[BX + 0x3578],0x0
LAB_1018_9c78:
1018:9c78  8d9ce837         LEA BX,[SI + 0x37e8]
1018:9c7c  035eec           ADD BX,word ptr [BP + -0x14]
1018:9c7f  26833f00         CMP word ptr ES:[BX],0x0
1018:9c83  745c             JZ 0x1018:9ce1
1018:9c85  8d9cb838         LEA BX,[SI + 0x38b8]
1018:9c89  035eec           ADD BX,word ptr [BP + -0x14]
1018:9c8c  268b07           MOV AX,word ptr ES:[BX]
1018:9c8f  8d9c5854         LEA BX,[SI + 0x5458]
1018:9c93  035eec           ADD BX,word ptr [BP + -0x14]
1018:9c96  263b07           CMP AX,word ptr ES:[BX]
1018:9c99  7505             JNZ 0x1018:9ca0
1018:9c9b  b9ffff           MOV CX,0xffff
1018:9c9e  eb2d             JMP 0x1018:9ccd
LAB_1018_9ca0:
1018:9ca0  8d9cb838         LEA BX,[SI + 0x38b8]
1018:9ca4  035eec           ADD BX,word ptr [BP + -0x14]
1018:9ca7  268b07           MOV AX,word ptr ES:[BX]
1018:9caa  8bde             MOV BX,SI
1018:9cac  035eec           ADD BX,word ptr [BP + -0x14]
1018:9caf  2689875854       MOV word ptr ES:[BX + 0x5458],AX
1018:9cb4  8bc3             MOV AX,BX
1018:9cb6  8d9ca84e         LEA BX,[SI + 0x4ea8]
1018:9cba  035eec           ADD BX,word ptr [BP + -0x14]
1018:9cbd  268b0f           MOV CX,word ptr ES:[BX]
1018:9cc0  8bd8             MOV BX,AX
1018:9cc2  80c902           OR CL,0x2
1018:9cc5  26898fa84e       MOV word ptr ES:[BX + 0x4ea8],CX
1018:9cca  b90100           MOV CX,0x1
LAB_1018_9ccd:
1018:9ccd  49               DEC CX
1018:9cce  7505             JNZ 0x1018:9cd5
1018:9cd0  c746f40100       MOV word ptr [BP + -0xc],0x1
LAB_1018_9cd5:
1018:9cd5  8bde             MOV BX,SI
1018:9cd7  035eec           ADD BX,word ptr [BP + -0x14]
1018:9cda  26c787e8370000   MOV word ptr ES:[BX + 0x37e8],0x0
LAB_1018_9ce1:
1018:9ce1  8d9c0833         LEA BX,[SI + 0x3308]
1018:9ce5  035eec           ADD BX,word ptr [BP + -0x14]
1018:9ce8  26833f00         CMP word ptr ES:[BX],0x0
1018:9cec  0f848700         JZ 0x1018:9d77
1018:9cf0  8bc7             MOV AX,DI
1018:9cf2  c1e002           SHL AX,0x2
1018:9cf5  8946e8           MOV word ptr [BP + -0x18],AX
1018:9cf8  8d9cd833         LEA BX,[SI + 0x33d8]
1018:9cfc  03d8             ADD BX,AX
1018:9cfe  66268b0f         MOV ECX,dword ptr ES:[BX]
1018:9d02  8bde             MOV BX,SI
1018:9d04  03d8             ADD BX,AX
1018:9d06  66263b8f6858     CMP ECX,dword ptr ES:[BX + 0x5868]
1018:9d0c  7506             JNZ 0x1018:9d14
1018:9d0e  b9ffff           MOV CX,0xffff
1018:9d11  eb50             JMP 0x1018:9d63
LAB_1018_9d14:
1018:9d14  8d9cd833         LEA BX,[SI + 0x33d8]
1018:9d18  03d8             ADD BX,AX
1018:9d1a  66268b07         MOV EAX,dword ptr ES:[BX]
1018:9d1e  8bde             MOV BX,SI
1018:9d20  035ee8           ADD BX,word ptr [BP + -0x18]
1018:9d23  662689876858     MOV dword ptr ES:[BX + 0x5868],EAX
1018:9d29  8bde             MOV BX,SI
1018:9d2b  035ee8           ADD BX,word ptr [BP + -0x18]
1018:9d2e  9b               WAIT
1018:9d2f  26db876858       FILD dword ptr ES:[BX + 0x5868]
1018:9d34  9b               WAIT
1018:9d35  dc360611         FDIV double ptr [0x1106]
1018:9d39  8bde             MOV BX,SI
1018:9d3b  8bc7             MOV AX,DI
1018:9d3d  c1e003           SHL AX,0x3
1018:9d40  03d8             ADD BX,AX
1018:9d42  9b               WAIT
1018:9d43  26dd9f2862       FSTP double ptr ES:[BX + 0x6228]
1018:9d48  90               NOP
1018:9d49  9b               WAIT
1018:9d4a  8d9ca84e         LEA BX,[SI + 0x4ea8]
1018:9d4e  035eec           ADD BX,word ptr [BP + -0x14]
1018:9d51  268b07           MOV AX,word ptr ES:[BX]
1018:9d54  0c02             OR AL,0x2
1018:9d56  8bde             MOV BX,SI
1018:9d58  035eec           ADD BX,word ptr [BP + -0x14]
1018:9d5b  b90100           MOV CX,0x1
1018:9d5e  268987a84e       MOV word ptr ES:[BX + 0x4ea8],AX
LAB_1018_9d63:
1018:9d63  49               DEC CX
1018:9d64  7505             JNZ 0x1018:9d6b
1018:9d66  c746f80100       MOV word ptr [BP + -0x8],0x1
LAB_1018_9d6b:
1018:9d6b  8bde             MOV BX,SI
1018:9d6d  035eec           ADD BX,word ptr [BP + -0x14]
1018:9d70  26c78708330000   MOV word ptr ES:[BX + 0x3308],0x0
LAB_1018_9d77:
1018:9d77  8d9cf83b         LEA BX,[SI + 0x3bf8]
1018:9d7b  035eec           ADD BX,word ptr [BP + -0x14]
1018:9d7e  26833f00         CMP word ptr ES:[BX],0x0
1018:9d82  741c             JZ 0x1018:9da0
1018:9d84  57               PUSH DI
1018:9d85  ff7608           PUSH word ptr [BP + 0x8]
1018:9d88  56               PUSH SI
1018:9d89  9aa0941810       CALLF 0x1018:94a0
1018:9d8e  8bde             MOV BX,SI
1018:9d90  035eec           ADD BX,word ptr [BP + -0x14]
1018:9d93  8e4608           MOV ES,word ptr [BP + 0x8]
1018:9d96  26c787f83b0000   MOV word ptr ES:[BX + 0x3bf8],0x0
1018:9d9d  8e4608           MOV ES,word ptr [BP + 0x8]
LAB_1018_9da0:
1018:9da0  8d9c4843         LEA BX,[SI + 0x4348]
1018:9da4  035eec           ADD BX,word ptr [BP + -0x14]
1018:9da7  26833f00         CMP word ptr ES:[BX],0x0
1018:9dab  7425             JZ 0x1018:9dd2
1018:9dad  57               PUSH DI
1018:9dae  ff7608           PUSH word ptr [BP + 0x8]
1018:9db1  56               PUSH SI
1018:9db2  9a8a981810       CALLF 0x1018:988a
1018:9db7  48               DEC AX
1018:9db8  7505             JNZ 0x1018:9dbf
1018:9dba  c746f40100       MOV word ptr [BP + -0xc],0x1
LAB_1018_9dbf:
1018:9dbf  8bde             MOV BX,SI
1018:9dc1  035eec           ADD BX,word ptr [BP + -0x14]
1018:9dc4  8e4608           MOV ES,word ptr [BP + 0x8]
1018:9dc7  26c78748430000   MOV word ptr ES:[BX + 0x4348],0x0
1018:9dce  e9c000           JMP 0x1018:9e91
LAB_1018_9dd2:
1018:9dd2  8bc7             MOV AX,DI
1018:9dd4  c1e002           SHL AX,0x2
1018:9dd7  8946e8           MOV word ptr [BP + -0x18],AX
1018:9dda  8d9c286f         LEA BX,[SI + 0x6f28]
1018:9dde  03d8             ADD BX,AX
1018:9de0  6626833f00       CMP dword ptr ES:[BX],0x0
1018:9de5  7505             JNZ 0x1018:9dec
1018:9de7  16               PUSH SS
1018:9de8  1f               POP DS
1018:9de9  e9a500           JMP 0x1018:9e91
LAB_1018_9dec:
1018:9dec  c746eeffff       MOV word ptr [BP + -0x12],0xffff
1018:9df1  c746f60000       MOV word ptr [BP + -0xa],0x0
1018:9df6  c746f20200       MOV word ptr [BP + -0xe],0x2
1018:9dfb  c746f00100       MOV word ptr [BP + -0x10],0x1
1018:9e00  8d9c286f         LEA BX,[SI + 0x6f28]
1018:9e04  035ee8           ADD BX,word ptr [BP + -0x18]
1018:9e07  6626833f00       CMP dword ptr ES:[BX],0x0
1018:9e0c  7506             JNZ 0x1018:9e14
1018:9e0e  33c9             XOR CX,CX
1018:9e10  16               PUSH SS
1018:9e11  1f               POP DS
1018:9e12  eb3c             JMP 0x1018:9e50
LAB_1018_9e14:
1018:9e14  8d9c286f         LEA BX,[SI + 0x6f28]
1018:9e18  035ee8           ADD BX,word ptr [BP + -0x18]
1018:9e1b  268b07           MOV AX,word ptr ES:[BX]
1018:9e1e  268b5702         MOV DX,word ptr ES:[BX + 0x2]
1018:9e22  8946fa           MOV word ptr [BP + -0x6],AX
1018:9e25  8eda             MOV DS,DX
1018:9e27  8b76f2           MOV SI,word ptr [BP + -0xe]
LAB_1018_9e2a:
1018:9e2a  8b5efa           MOV BX,word ptr [BP + -0x6]
1018:9e2d  ff46fa           INC word ptr [BP + -0x6]
1018:9e30  8a1f             MOV BL,byte ptr [BX]
1018:9e32  2aff             SUB BH,BH
1018:9e34  0bdb             OR BX,BX
1018:9e36  740f             JZ 0x1018:9e47
1018:9e38  8b46f0           MOV AX,word ptr [BP + -0x10]
1018:9e3b  03c6             ADD AX,SI
1018:9e3d  8976f0           MOV word ptr [BP + -0x10],SI
1018:9e40  8bf0             MOV SI,AX
1018:9e42  f7eb             IMUL BX
1018:9e44  0146f6           ADD word ptr [BP + -0xa],AX
LAB_1018_9e47:
1018:9e47  0bdb             OR BX,BX
1018:9e49  75df             JNZ 0x1018:9e2a
1018:9e4b  16               PUSH SS
1018:9e4c  1f               POP DS
1018:9e4d  8b4ef6           MOV CX,word ptr [BP + -0xa]
LAB_1018_9e50:
1018:9e50  8b5eee           MOV BX,word ptr [BP + -0x12]
1018:9e53  8b7606           MOV SI,word ptr [BP + 0x6]
1018:9e56  81c60874         ADD SI,0x7408
1018:9e5a  0376ec           ADD SI,word ptr [BP + -0x14]
1018:9e5d  26390c           CMP word ptr ES:[SI],CX
1018:9e60  7427             JZ 0x1018:9e89
1018:9e62  8b5e06           MOV BX,word ptr [BP + 0x6]
1018:9e65  035eec           ADD BX,word ptr [BP + -0x14]
1018:9e68  26898f0874       MOV word ptr ES:[BX + 0x7408],CX
1018:9e6d  8bc3             MOV AX,BX
1018:9e6f  8b5e06           MOV BX,word ptr [BP + 0x6]
1018:9e72  81c3a84e         ADD BX,0x4ea8
1018:9e76  8b76ec           MOV SI,word ptr [BP + -0x14]
1018:9e79  268b08           MOV CX,word ptr ES:[BX + SI]
1018:9e7c  8bd8             MOV BX,AX
1018:9e7e  80c902           OR CL,0x2
1018:9e81  26898fa84e       MOV word ptr ES:[BX + 0x4ea8],CX
1018:9e86  bb0100           MOV BX,0x1
LAB_1018_9e89:
1018:9e89  4b               DEC BX
1018:9e8a  7505             JNZ 0x1018:9e91
1018:9e8c  c746f40100       MOV word ptr [BP + -0xc],0x1
LAB_1018_9e91:
1018:9e91  8b7ef4           MOV DI,word ptr [BP + -0xc]
1018:9e94  837ef800         CMP word ptr [BP + -0x8],0x0
1018:9e98  740f             JZ 0x1018:9ea9
1018:9e9a  66ff7608         PUSH dword ptr [BP + 0x8]
1018:9e9e  ff7606           PUSH word ptr [BP + 0x6]
1018:9ea1  9a64eb1810       CALLF 0x1018:eb64
1018:9ea6  bf0100           MOV DI,0x1
LAB_1018_9ea9:
1018:9ea9  0bff             OR DI,DI
1018:9eab  740c             JZ 0x1018:9eb9
1018:9ead  66ff7608         PUSH dword ptr [BP + 0x8]
1018:9eb1  ff7606           PUSH word ptr [BP + 0x6]
1018:9eb4  9a50c31810       CALLF 0x1018:c350
LAB_1018_9eb9:
1018:9eb9  b80100           MOV AX,0x1
1018:9ebc  5e               POP SI
1018:9ebd  5f               POP DI
1018:9ebe  c9               LEAVE
1018:9ebf  ca0600           RETF 0x6

; ==== anim_TickAllSlots ====
1018:9ec2  55               PUSH BP
1018:9ec3  8bec             MOV BP,SP
1018:9ec5  57               PUSH DI
1018:9ec6  56               PUSH SI
1018:9ec7  c47e06           LES DI,[BP + 0x6]
1018:9eca  2683bd040500     CMP word ptr ES:[DI + 0x504],0x0
1018:9ed0  7508             JNZ 0x1018:9eda
1018:9ed2  33c0             XOR AX,AX
1018:9ed4  5e               POP SI
1018:9ed5  5f               POP DI
1018:9ed6  c9               LEAVE
1018:9ed7  ca0400           RETF 0x4
LAB_1018_9eda:
1018:9eda  2683bd1e2900     CMP word ptr ES:[DI + 0x291e],0x0
1018:9ee0  741c             JZ 0x1018:9efe
1018:9ee2  06               PUSH ES
1018:9ee3  57               PUSH DI
1018:9ee4  9a968a1810       CALLF 0x1018:8a96
1018:9ee9  6a00             PUSH 0x0
1018:9eeb  ff7608           PUSH word ptr [BP + 0x8]
1018:9eee  57               PUSH DI
1018:9eef  9a50c31810       CALLF 0x1018:c350
1018:9ef4  8e4608           MOV ES,word ptr [BP + 0x8]
1018:9ef7  26c7851e290000   MOV word ptr ES:[DI + 0x291e],0x0
LAB_1018_9efe:
1018:9efe  8e4608           MOV ES,word ptr [BP + 0x8]
1018:9f01  2683bd222900     CMP word ptr ES:[DI + 0x2922],0x0
1018:9f07  7411             JZ 0x1018:9f1a
1018:9f09  06               PUSH ES
1018:9f0a  57               PUSH DI
1018:9f0b  9a0c961810       CALLF 0x1018:960c
1018:9f10  8e4608           MOV ES,word ptr [BP + 0x8]
1018:9f13  26c78522290000   MOV word ptr ES:[DI + 0x2922],0x0
LAB_1018_9f1a:
1018:9f1a  33f6             XOR SI,SI
LAB_1018_9f1c:
1018:9f1c  83fe65           CMP SI,0x65
1018:9f1f  740a             JZ 0x1018:9f2b
1018:9f21  56               PUSH SI
1018:9f22  ff7608           PUSH word ptr [BP + 0x8]
1018:9f25  57               PUSH DI
1018:9f26  9aec991810       CALLF 0x1018:99ec
LAB_1018_9f2b:
1018:9f2b  46               INC SI
1018:9f2c  83fe68           CMP SI,0x68
1018:9f2f  7ceb             JL 0x1018:9f1c
1018:9f31  b80100           MOV AX,0x1
1018:9f34  5e               POP SI
1018:9f35  5f               POP DI
1018:9f36  c9               LEAVE
1018:9f37  ca0400           RETF 0x4

; ==== stage_PaletteChanged ====
1018:9f3a  c84c0000         ENTER 0x4c,0x0
1018:9f3e  57               PUSH DI
1018:9f3f  56               PUSH SI
1018:9f40  c746fef600       MOV word ptr [BP + -0x2],0xf6
1018:9f45  b90100           MOV CX,0x1
1018:9f48  8b4606           MOV AX,word ptr [BP + 0x6]
1018:9f4b  8b5608           MOV DX,word ptr [BP + 0x8]
1018:9f4e  052007           ADD AX,0x720
1018:9f51  8bd8             MOV BX,AX
1018:9f53  8eda             MOV DS,DX
LAB_1018_9f55:
1018:9f55  8b07             MOV AX,word ptr [BX]
1018:9f57  39870012         CMP word ptr [BX + 0x1200],AX
1018:9f5b  752f             JNZ 0x1018:9f8c
1018:9f5d  8b870014         MOV AX,word ptr [BX + 0x1400]
1018:9f61  39870002         CMP word ptr [BX + 0x200],AX
1018:9f65  7525             JNZ 0x1018:9f8c
1018:9f67  8b870016         MOV AX,word ptr [BX + 0x1600]
1018:9f6b  39870004         CMP word ptr [BX + 0x400],AX
1018:9f6f  751b             JNZ 0x1018:9f8c
1018:9f71  83c302           ADD BX,0x2
1018:9f74  41               INC CX
1018:9f75  81f9f600         CMP CX,0xf6
1018:9f79  7cda             JL 0x1018:9f55
1018:9f7b  16               PUSH SS
1018:9f7c  1f               POP DS
1018:9f7d  33d2             XOR DX,DX
LAB_1018_9f7f:
1018:9f7f  0bd2             OR DX,DX
1018:9f81  7511             JNZ 0x1018:9f94
1018:9f83  b8ffff           MOV AX,0xffff
1018:9f86  5e               POP SI
1018:9f87  5f               POP DI
1018:9f88  c9               LEAVE
1018:9f89  ca0800           RETF 0x8
LAB_1018_9f8c:
1018:9f8c  16               PUSH SS
1018:9f8d  1f               POP DS
1018:9f8e  ba0100           MOV DX,0x1
1018:9f91  ebec             JMP 0x1018:9f7f
LAB_1018_9f94:
1018:9f94  b90100           MOV CX,0x1
1018:9f97  8b5e06           MOV BX,word ptr [BP + 0x6]
1018:9f9a  8bc3             MOV AX,BX
1018:9f9c  8b5608           MOV DX,word ptr [BP + 0x8]
1018:9f9f  050200           ADD AX,0x2
1018:9fa2  051e07           ADD AX,0x71e
1018:9fa5  8bf8             MOV DI,AX
1018:9fa7  8ec2             MOV ES,DX
LAB_1018_9fa9:
1018:9fa9  66260fbf05       MOVSX EAX,word ptr ES:[DI]
1018:9fae  668946e8         MOV dword ptr [BP + -0x18],EAX
1018:9fb2  66260fbf850002   MOVSX EAX,word ptr ES:[DI + 0x200]
1018:9fb9  668946e4         MOV dword ptr [BP + -0x1c],EAX
1018:9fbd  66260fbf850004   MOVSX EAX,word ptr ES:[DI + 0x400]
1018:9fc4  668946e0         MOV dword ptr [BP + -0x20],EAX
1018:9fc8  c746dc0000       MOV word ptr [BP + -0x24],0x0
1018:9fcd  668b4606         MOV EAX,dword ptr [BP + 0x6]
1018:9fd1  03c1             ADD AX,CX
1018:9fd3  051e1f           ADD AX,0x1f1e
1018:9fd6  668946d2         MOV dword ptr [BP + -0x2e],EAX
1018:9fda  894ed6           MOV word ptr [BP + -0x2a],CX
1018:9fdd  8b76dc           MOV SI,word ptr [BP + -0x24]
LAB_1018_9fe0:
1018:9fe0  666a0c           PUSH 0xc
1018:9fe3  66ff76e8         PUSH dword ptr [BP + -0x18]
1018:9fe7  b80b00           MOV AX,0xb
1018:9fea  2bc6             SUB AX,SI
1018:9fec  99               CWD
1018:9fed  52               PUSH DX
1018:9fee  50               PUSH AX
1018:9fef  8946ca           MOV word ptr [BP + -0x36],AX
1018:9ff2  8956cc           MOV word ptr [BP + -0x34],DX
1018:9ff5  6658             POP EAX
1018:9ff7  6659             POP ECX
1018:9ff9  66f7e9           IMUL ECX
1018:9ffc  6659             POP ECX
1018:9ffe  6699             CDQ
1018:a000  66f7f9           IDIV ECX
1018:a003  668bd0           MOV EDX,EAX
1018:a006  66c1ea10         SHR EDX,0x10
1018:a00a  8946f0           MOV word ptr [BP + -0x10],AX
1018:a00d  666a0c           PUSH 0xc
1018:a010  8946c8           MOV word ptr [BP + -0x38],AX
1018:a013  668b46ca         MOV EAX,dword ptr [BP + -0x36]
1018:a017  66f76ee4         IMUL dword ptr [BP + -0x1c]
1018:a01b  6659             POP ECX
1018:a01d  6699             CDQ
1018:a01f  66f7f9           IDIV ECX
1018:a022  668bd0           MOV EDX,EAX
1018:a025  66c1ea10         SHR EDX,0x10
1018:a029  8946ee           MOV word ptr [BP + -0x12],AX
1018:a02c  666a0c           PUSH 0xc
1018:a02f  8946c6           MOV word ptr [BP + -0x3a],AX
1018:a032  668b46ca         MOV EAX,dword ptr [BP + -0x36]
1018:a036  66f76ee0         IMUL dword ptr [BP + -0x20]
1018:a03a  6659             POP ECX
1018:a03c  6699             CDQ
1018:a03e  66f7f9           IDIV ECX
1018:a041  668bd0           MOV EDX,EAX
1018:a044  66c1ea10         SHR EDX,0x10
1018:a048  8946ec           MOV word ptr [BP + -0x14],AX
1018:a04b  8b4ed6           MOV CX,word ptr [BP + -0x2a]
1018:a04e  894ede           MOV word ptr [BP + -0x22],CX
1018:a051  8bc8             MOV CX,AX
1018:a053  8b46c6           MOV AX,word ptr [BP + -0x3a]
1018:a056  262b850002       SUB AX,word ptr ES:[DI + 0x200]
1018:a05b  99               CWD
1018:a05c  52               PUSH DX
1018:a05d  50               PUSH AX
1018:a05e  52               PUSH DX
1018:a05f  50               PUSH AX
1018:a060  894ec4           MOV word ptr [BP + -0x3c],CX
1018:a063  6658             POP EAX
1018:a065  6659             POP ECX
1018:a067  66f7e9           IMUL ECX
1018:a06a  668bd0           MOV EDX,EAX
1018:a06d  66c1ea10         SHR EDX,0x10
1018:a071  8bc8             MOV CX,AX
1018:a073  8b46c8           MOV AX,word ptr [BP + -0x38]
1018:a076  262b05           SUB AX,word ptr ES:[DI]
1018:a079  8bda             MOV BX,DX
1018:a07b  99               CWD
1018:a07c  52               PUSH DX
1018:a07d  50               PUSH AX
1018:a07e  52               PUSH DX
1018:a07f  50               PUSH AX
1018:a080  894ec0           MOV word ptr [BP + -0x40],CX
1018:a083  895ec2           MOV word ptr [BP + -0x3e],BX
1018:a086  6658             POP EAX
1018:a088  6659             POP ECX
1018:a08a  66f7e9           IMUL ECX
1018:a08d  668bd0           MOV EDX,EAX
1018:a090  66c1ea10         SHR EDX,0x10
1018:a094  8bc8             MOV CX,AX
1018:a096  8b46c4           MOV AX,word ptr [BP + -0x3c]
1018:a099  262b850004       SUB AX,word ptr ES:[DI + 0x400]
1018:a09e  8bda             MOV BX,DX
1018:a0a0  99               CWD
1018:a0a1  52               PUSH DX
1018:a0a2  50               PUSH AX
1018:a0a3  52               PUSH DX
1018:a0a4  50               PUSH AX
1018:a0a5  894ebc           MOV word ptr [BP + -0x44],CX
1018:a0a8  895ebe           MOV word ptr [BP + -0x42],BX
1018:a0ab  6658             POP EAX
1018:a0ad  6659             POP ECX
1018:a0af  66f7e9           IMUL ECX
1018:a0b2  668bd0           MOV EDX,EAX
1018:a0b5  66c1ea10         SHR EDX,0x10
1018:a0b9  8b4ec0           MOV CX,word ptr [BP + -0x40]
1018:a0bc  8b5ec2           MOV BX,word ptr [BP + -0x3e]
1018:a0bf  03c9             ADD CX,CX
1018:a0c1  13db             ADC BX,BX
1018:a0c3  034ebc           ADD CX,word ptr [BP + -0x44]
1018:a0c6  135ebe           ADC BX,word ptr [BP + -0x42]
1018:a0c9  03c9             ADD CX,CX
1018:a0cb  13db             ADC BX,BX
1018:a0cd  03c1             ADD AX,CX
1018:a0cf  13d3             ADC DX,BX
1018:a0d1  8946f2           MOV word ptr [BP + -0xe],AX
1018:a0d4  8956f4           MOV word ptr [BP + -0xc],DX
1018:a0d7  c746f60100       MOV word ptr [BP + -0xa],0x1
1018:a0dc  897ed8           MOV word ptr [BP + -0x28],DI
1018:a0df  8976dc           MOV word ptr [BP + -0x24],SI
1018:a0e2  8b4606           MOV AX,word ptr [BP + 0x6]
1018:a0e5  8b5608           MOV DX,word ptr [BP + 0x8]
1018:a0e8  052009           ADD AX,0x920
1018:a0eb  8956fe           MOV word ptr [BP + -0x2],DX
1018:a0ee  8c46da           MOV word ptr [BP + -0x26],ES
1018:a0f1  8946fc           MOV word ptr [BP + -0x4],AX
1018:a0f4  c476fc           LES SI,[BP + -0x4]
1018:a0f7  8b7ef6           MOV DI,word ptr [BP + -0xa]
LAB_1018_a0fa:
1018:a0fa  8b46f0           MOV AX,word ptr [BP + -0x10]
1018:a0fd  8d9c00fe         LEA BX,[SI + 0xfe00]
1018:a101  262b07           SUB AX,word ptr ES:[BX]
1018:a104  99               CWD
1018:a105  52               PUSH DX
1018:a106  50               PUSH AX
1018:a107  52               PUSH DX
1018:a108  50               PUSH AX
1018:a109  6658             POP EAX
1018:a10b  6659             POP ECX
1018:a10d  66f7e9           IMUL ECX
1018:a110  668bd0           MOV EDX,EAX
1018:a113  66c1ea10         SHR EDX,0x10
1018:a117  8bc8             MOV CX,AX
1018:a119  8b46ee           MOV AX,word ptr [BP + -0x12]
1018:a11c  262b04           SUB AX,word ptr ES:[SI]
1018:a11f  8bda             MOV BX,DX
1018:a121  99               CWD
1018:a122  52               PUSH DX
1018:a123  50               PUSH AX
1018:a124  52               PUSH DX
1018:a125  50               PUSH AX
1018:a126  894eb8           MOV word ptr [BP + -0x48],CX
1018:a129  895eba           MOV word ptr [BP + -0x46],BX
1018:a12c  6658             POP EAX
1018:a12e  6659             POP ECX
1018:a130  66f7e9           IMUL ECX
1018:a133  668bd0           MOV EDX,EAX
1018:a136  66c1ea10         SHR EDX,0x10
1018:a13a  8bc8             MOV CX,AX
1018:a13c  8b46ec           MOV AX,word ptr [BP + -0x14]
1018:a13f  262b840002       SUB AX,word ptr ES:[SI + 0x200]
1018:a144  8bda             MOV BX,DX
1018:a146  99               CWD
1018:a147  52               PUSH DX
1018:a148  50               PUSH AX
1018:a149  52               PUSH DX
1018:a14a  50               PUSH AX
1018:a14b  894eb4           MOV word ptr [BP + -0x4c],CX
1018:a14e  895eb6           MOV word ptr [BP + -0x4a],BX
1018:a151  6658             POP EAX
1018:a153  6659             POP ECX
1018:a155  66f7e9           IMUL ECX
1018:a158  668bd0           MOV EDX,EAX
1018:a15b  66c1ea10         SHR EDX,0x10
1018:a15f  8b4eb4           MOV CX,word ptr [BP + -0x4c]
1018:a162  8b5eb6           MOV BX,word ptr [BP + -0x4a]
1018:a165  03c9             ADD CX,CX
1018:a167  13db             ADC BX,BX
1018:a169  034eb8           ADD CX,word ptr [BP + -0x48]
1018:a16c  135eba           ADC BX,word ptr [BP + -0x46]
1018:a16f  03c9             ADD CX,CX
1018:a171  13db             ADC BX,BX
1018:a173  03c1             ADD AX,CX
1018:a175  13d3             ADC DX,BX
1018:a177  3b56f4           CMP DX,word ptr [BP + -0xc]
1018:a17a  7f10             JG 0x1018:a18c
1018:a17c  7c05             JL 0x1018:a183
1018:a17e  3b46f2           CMP AX,word ptr [BP + -0xe]
1018:a181  7309             JNC 0x1018:a18c
LAB_1018_a183:
1018:a183  8946f2           MOV word ptr [BP + -0xe],AX
1018:a186  8956f4           MOV word ptr [BP + -0xc],DX
1018:a189  897ede           MOV word ptr [BP + -0x22],DI
LAB_1018_a18c:
1018:a18c  83c602           ADD SI,0x2
1018:a18f  47               INC DI
1018:a190  81fff500         CMP DI,0xf5
1018:a194  0f8e62ff         JLE 0x1018:a0fa
1018:a198  8a46de           MOV AL,byte ptr [BP + -0x22]
1018:a19b  c45ed2           LES BX,[BP + -0x2e]
1018:a19e  8046d301         ADD byte ptr [BP + -0x2d],0x1
1018:a1a2  268807           MOV byte ptr ES:[BX],AL
1018:a1a5  8b76dc           MOV SI,word ptr [BP + -0x24]
1018:a1a8  46               INC SI
1018:a1a9  83fe0a           CMP SI,0xa
1018:a1ac  7c32             JL 0x1018:a1e0
1018:a1ae  c476d8           LES SI,[BP + -0x28]
1018:a1b1  268b04           MOV AX,word ptr ES:[SI]
1018:a1b4  2689840012       MOV word ptr ES:[SI + 0x1200],AX
1018:a1b9  268b840002       MOV AX,word ptr ES:[SI + 0x200]
1018:a1be  2689840014       MOV word ptr ES:[SI + 0x1400],AX
1018:a1c3  268b840004       MOV AX,word ptr ES:[SI + 0x400]
1018:a1c8  2689840016       MOV word ptr ES:[SI + 0x1600],AX
1018:a1cd  83c602           ADD SI,0x2
1018:a1d0  8b4ed6           MOV CX,word ptr [BP + -0x2a]
1018:a1d3  8976d8           MOV word ptr [BP + -0x28],SI
1018:a1d6  41               INC CX
1018:a1d7  81f9f500         CMP CX,0xf5
1018:a1db  7e09             JLE 0x1018:a1e6
1018:a1dd  eb0d             JMP 0x1018:a1ec
LAB_1018_a1e0:
1018:a1e0  c47ed8           LES DI,[BP + -0x28]
1018:a1e3  e9fafd           JMP 0x1018:9fe0
LAB_1018_a1e6:
1018:a1e6  8bfe             MOV DI,SI
1018:a1e8  e9befd           JMP 0x1018:9fa9
LAB_1018_a1ec:
1018:a1ec  b80100           MOV AX,0x1
1018:a1ef  5e               POP SI
1018:a1f0  5f               POP DI
1018:a1f1  c9               LEAVE
1018:a1f2  ca0800           RETF 0x8

; ==== stage_BuildRemapTables ====
1018:a1f6  c80a0000         ENTER 0xa,0x0
1018:a1fa  57               PUSH DI
1018:a1fb  56               PUSH SI
1018:a1fc  8b7e06           MOV DI,word ptr [BP + 0x6]
1018:a1ff  8d851e15         LEA AX,[DI + 0x151e]
1018:a203  8b4e08           MOV CX,word ptr [BP + 0x8]
1018:a206  8bf0             MOV SI,AX
1018:a208  8ed9             MOV DS,CX
1018:a20a  b90001           MOV CX,0x100
LAB_1018_a20d:
1018:a20d  32c0             XOR AL,AL
1018:a20f  8804             MOV byte ptr [SI],AL
1018:a211  884401           MOV byte ptr [SI + 0x1],AL
1018:a214  884402           MOV byte ptr [SI + 0x2],AL
1018:a217  83c604           ADD SI,0x4
1018:a21a  49               DEC CX
1018:a21b  75f0             JNZ 0x1018:a20d
1018:a21d  16               PUSH SS
1018:a21e  1f               POP DS
1018:a21f  8e4608           MOV ES,word ptr [BP + 0x8]
1018:a222  26ffb53004       PUSH word ptr ES:[DI + 0x430]
1018:a227  6668f5000100     PUSH 0x100f5
1018:a22d  8d852215         LEA AX,[DI + 0x1522]
1018:a231  06               PUSH ES
1018:a232  50               PUSH AX
1018:a233  9ae400f012       CALLF 0x12f0:00e4
1018:a238  8bc7             MOV AX,DI
1018:a23a  8b5608           MOV DX,word ptr [BP + 0x8]
1018:a23d  051e07           ADD AX,0x71e
1018:a240  8bf0             MOV SI,AX
1018:a242  8956fa           MOV word ptr [BP + -0x6],DX
1018:a245  8d851e15         LEA AX,[DI + 0x151e]
1018:a249  8946fc           MOV word ptr [BP + -0x4],AX
1018:a24c  8956fe           MOV word ptr [BP + -0x2],DX
1018:a24f  c746f60001       MOV word ptr [BP + -0xa],0x100
1018:a254  8976f8           MOV word ptr [BP + -0x8],SI
1018:a257  c576fc           LDS SI,[BP + -0x4]
1018:a25a  c47ef8           LES DI,[BP + -0x8]
1018:a25d  8b4ef6           MOV CX,word ptr [BP + -0xa]
LAB_1018_a260:
1018:a260  8a04             MOV AL,byte ptr [SI]
1018:a262  8d9c0ceb         LEA BX,[SI + 0xeb0c]
1018:a266  8807             MOV byte ptr [BX],AL
1018:a268  8a4401           MOV AL,byte ptr [SI + 0x1]
1018:a26b  8d9c0beb         LEA BX,[SI + 0xeb0b]
1018:a26f  8807             MOV byte ptr [BX],AL
1018:a271  8a4402           MOV AL,byte ptr [SI + 0x2]
1018:a274  8d9c0aeb         LEA BX,[SI + 0xeb0a]
1018:a278  8807             MOV byte ptr [BX],AL
1018:a27a  c6440300         MOV byte ptr [SI + 0x3],0x0
1018:a27e  8a04             MOV AL,byte ptr [SI]
1018:a280  2ae4             SUB AH,AH
1018:a282  268905           MOV word ptr ES:[DI],AX
1018:a285  8a4401           MOV AL,byte ptr [SI + 0x1]
1018:a288  2689850002       MOV word ptr ES:[DI + 0x200],AX
1018:a28d  8a4402           MOV AL,byte ptr [SI + 0x2]
1018:a290  2689850004       MOV word ptr ES:[DI + 0x400],AX
1018:a295  83c702           ADD DI,0x2
1018:a298  83c604           ADD SI,0x4
1018:a29b  49               DEC CX
1018:a29c  75c2             JNZ 0x1018:a260
1018:a29e  16               PUSH SS
1018:a29f  1f               POP DS
1018:a2a0  b80100           MOV AX,0x1
1018:a2a3  5e               POP SI
1018:a2a4  5f               POP DI
1018:a2a5  c9               LEAVE
1018:a2a6  ca0400           RETF 0x4

; ==== stage_UpdateWaitOrFade ====
1018:a2aa  55               PUSH BP
1018:a2ab  8bec             MOV BP,SP
1018:a2ad  56               PUSH SI
1018:a2ae  8e4608           MOV ES,word ptr [BP + 0x8]
1018:a2b1  8b5e06           MOV BX,word ptr [BP + 0x6]
1018:a2b4  2683bf040500     CMP word ptr ES:[BX + 0x504],0x0
1018:a2ba  7508             JNZ 0x1018:a2c4
1018:a2bc  33c0             XOR AX,AX
1018:a2be  5e               POP SI
1018:a2bf  c9               LEAVE
1018:a2c0  ca0400           RETF 0x4
LAB_1018_a2c4:
1018:a2c4  beffff           MOV SI,0xffff
1018:a2c7  2683bfe80400     CMP word ptr ES:[BX + 0x4e8],0x0
1018:a2cd  7508             JNZ 0x1018:a2d7
1018:a2cf  2683bfea0400     CMP word ptr ES:[BX + 0x4ea],0x0
1018:a2d5  7443             JZ 0x1018:a31a
LAB_1018_a2d7:
1018:a2d7  66268b87e004     MOV EAX,dword ptr ES:[BX + 0x4e0]
1018:a2dd  66263987d004     CMP dword ptr ES:[BX + 0x4d0],EAX
1018:a2e3  7435             JZ 0x1018:a31a
1018:a2e5  66268b87d004     MOV EAX,dword ptr ES:[BX + 0x4d0]
1018:a2eb  66268987e004     MOV dword ptr ES:[BX + 0x4e0],EAX
1018:a2f1  2683bfe80400     CMP word ptr ES:[BX + 0x4e8],0x0
1018:a2f7  740b             JZ 0x1018:a304
1018:a2f9  66ff7606         PUSH dword ptr [BP + 0x6]
1018:a2fd  9a22a31810       CALLF 0x1018:a322
1018:a302  eb14             JMP 0x1018:a318
LAB_1018_a304:
1018:a304  8b5e06           MOV BX,word ptr [BP + 0x6]
1018:a307  2683bfea0400     CMP word ptr ES:[BX + 0x4ea],0x0
1018:a30d  740b             JZ 0x1018:a31a
1018:a30f  ff7608           PUSH word ptr [BP + 0x8]
1018:a312  53               PUSH BX
1018:a313  9a5ca51810       CALLF 0x1018:a55c
LAB_1018_a318:
1018:a318  8bf0             MOV SI,AX
LAB_1018_a31a:
1018:a31a  8bc6             MOV AX,SI
1018:a31c  5e               POP SI
1018:a31d  c9               LEAVE
1018:a31e  ca0400           RETF 0x4

; ==== stage_UpdateWait ====
1018:a322  c82a0000         ENTER 0x2a,0x0
1018:a326  57               PUSH DI
1018:a327  56               PUSH SI
1018:a328  c47606           LES SI,[BP + 0x6]
1018:a32b  2683bc040500     CMP word ptr ES:[SI + 0x504],0x0
1018:a331  7509             JNZ 0x1018:a33c
1018:a333  33c0             XOR AX,AX
1018:a335  5e               POP SI
1018:a336  5f               POP DI
1018:a337  c9               LEAVE
1018:a338  ca0400           RETF 0x4
LAB_1018_a33c:
1018:a33c  2683bce80400     CMP word ptr ES:[SI + 0x4e8],0x0
1018:a342  750a             JNZ 0x1018:a34e
1018:a344  b8ffff           MOV AX,0xffff
1018:a347  5e               POP SI
1018:a348  5f               POP DI
1018:a349  c9               LEAVE
1018:a34a  ca0400           RETF 0x4
LAB_1018_a34e:
1018:a34e  c746fef600       MOV word ptr [BP + -0x2],0xf6
1018:a353  66268b84d004     MOV EAX,dword ptr ES:[SI + 0x4d0]
1018:a359  66262b84dc04     SUB EAX,dword ptr ES:[SI + 0x4dc]
1018:a35f  668946e8         MOV dword ptr [BP + -0x18],EAX
1018:a363  8b56ea           MOV DX,word ptr [BP + -0x16]
1018:a366  66268b8ce404     MOV ECX,dword ptr ES:[SI + 0x4e4]
1018:a36c  268b9ce604       MOV BX,word ptr ES:[SI + 0x4e6]
1018:a371  66894ee4         MOV dword ptr [BP + -0x1c],ECX
1018:a375  3bd3             CMP DX,BX
1018:a377  7227             JC 0x1018:a3a0
1018:a379  7704             JA 0x1018:a37f
1018:a37b  3bc1             CMP AX,CX
1018:a37d  7221             JC 0x1018:a3a0
LAB_1018_a37f:
1018:a37f  6a01             PUSH 0x1
1018:a381  06               PUSH ES
1018:a382  56               PUSH SI
1018:a383  9a2ca71810       CALLF 0x1018:a72c
1018:a388  8e4608           MOV ES,word ptr [BP + 0x8]
1018:a38b  26c784e8040000   MOV word ptr ES:[SI + 0x4e8],0x0
1018:a392  26c784f2040100   MOV word ptr ES:[SI + 0x4f2],0x1
1018:a399  8e4608           MOV ES,word ptr [BP + 0x8]
1018:a39c  e9ad01           JMP 0x1018:a54c
LAB_1018_a3a0:
1018:a3a0  8bc1             MOV AX,CX
1018:a3a2  8bd3             MOV DX,BX
1018:a3a4  2b46e8           SUB AX,word ptr [BP + -0x18]
1018:a3a7  1b56ea           SBB DX,word ptr [BP + -0x16]
1018:a3aa  8946f0           MOV word ptr [BP + -0x10],AX
1018:a3ad  8956f2           MOV word ptr [BP + -0xe],DX
1018:a3b0  8d84220d         LEA AX,[SI + 0xd22]
1018:a3b4  8bc8             MOV CX,AX
1018:a3b6  8c46fe           MOV word ptr [BP + -0x2],ES
1018:a3b9  8d842009         LEA AX,[SI + 0x920]
1018:a3bd  8bf8             MOV DI,AX
1018:a3bf  8c46ee           MOV word ptr [BP + -0x12],ES
1018:a3c2  c746e2f500       MOV word ptr [BP + -0x1e],0xf5
1018:a3c7  8bf1             MOV SI,CX
LAB_1018_a3c9:
1018:a3c9  66ff76e4         PUSH dword ptr [BP + -0x1c]
1018:a3cd  66ff76f0         PUSH dword ptr [BP + -0x10]
1018:a3d1  8e46fe           MOV ES,word ptr [BP + -0x2]
1018:a3d4  268a840104       MOV AL,byte ptr ES:[SI + 0x401]
1018:a3d9  2ae4             SUB AH,AH
1018:a3db  6a00             PUSH 0x0
1018:a3dd  50               PUSH AX
1018:a3de  6658             POP EAX
1018:a3e0  6659             POP ECX
1018:a3e2  66f7e1           MUL ECX
1018:a3e5  66ff76e8         PUSH dword ptr [BP + -0x18]
1018:a3e9  668bd0           MOV EDX,EAX
1018:a3ec  66c1ea10         SHR EDX,0x10
1018:a3f0  8e46ee           MOV ES,word ptr [BP + -0x12]
1018:a3f3  8bc8             MOV CX,AX
1018:a3f5  268b05           MOV AX,word ptr ES:[DI]
1018:a3f8  8bda             MOV BX,DX
1018:a3fa  99               CWD
1018:a3fb  52               PUSH DX
1018:a3fc  50               PUSH AX
1018:a3fd  894ede           MOV word ptr [BP + -0x22],CX
1018:a400  895ee0           MOV word ptr [BP + -0x20],BX
1018:a403  6658             POP EAX
1018:a405  6659             POP ECX
1018:a407  66f7e1           MUL ECX
1018:a40a  660346de         ADD EAX,dword ptr [BP + -0x22]
1018:a40e  6659             POP ECX
1018:a410  6633d2           XOR EDX,EDX
1018:a413  66f7f1           DIV ECX
1018:a416  668bd0           MOV EDX,EAX
1018:a419  66c1ea10         SHR EDX,0x10
1018:a41d  8946f8           MOV word ptr [BP + -0x8],AX
1018:a420  66ff76e4         PUSH dword ptr [BP + -0x1c]
1018:a424  66ff76f0         PUSH dword ptr [BP + -0x10]
1018:a428  8e46fe           MOV ES,word ptr [BP + -0x2]
1018:a42b  268a840204       MOV AL,byte ptr ES:[SI + 0x402]
1018:a430  2ae4             SUB AH,AH
1018:a432  6a00             PUSH 0x0
1018:a434  50               PUSH AX
1018:a435  6658             POP EAX
1018:a437  6659             POP ECX
1018:a439  66f7e1           MUL ECX
1018:a43c  66ff76e8         PUSH dword ptr [BP + -0x18]
1018:a440  668bd0           MOV EDX,EAX
1018:a443  66c1ea10         SHR EDX,0x10
1018:a447  8e46ee           MOV ES,word ptr [BP + -0x12]
1018:a44a  8bc8             MOV CX,AX
1018:a44c  268b850002       MOV AX,word ptr ES:[DI + 0x200]
1018:a451  8bda             MOV BX,DX
1018:a453  99               CWD
1018:a454  52               PUSH DX
1018:a455  50               PUSH AX
1018:a456  894eda           MOV word ptr [BP + -0x26],CX
1018:a459  895edc           MOV word ptr [BP + -0x24],BX
1018:a45c  6658             POP EAX
1018:a45e  6659             POP ECX
1018:a460  66f7e1           MUL ECX
1018:a463  660346da         ADD EAX,dword ptr [BP + -0x26]
1018:a467  6659             POP ECX
1018:a469  6633d2           XOR EDX,EDX
1018:a46c  66f7f1           DIV ECX
1018:a46f  668bd0           MOV EDX,EAX
1018:a472  66c1ea10         SHR EDX,0x10
1018:a476  8946f4           MOV word ptr [BP + -0xc],AX
1018:a479  66ff76e4         PUSH dword ptr [BP + -0x1c]
1018:a47d  66ff76f0         PUSH dword ptr [BP + -0x10]
1018:a481  8e46fe           MOV ES,word ptr [BP + -0x2]
1018:a484  268a840004       MOV AL,byte ptr ES:[SI + 0x400]
1018:a489  2ae4             SUB AH,AH
1018:a48b  6a00             PUSH 0x0
1018:a48d  50               PUSH AX
1018:a48e  6658             POP EAX
1018:a490  6659             POP ECX
1018:a492  66f7e1           MUL ECX
1018:a495  66ff76e8         PUSH dword ptr [BP + -0x18]
1018:a499  668bd0           MOV EDX,EAX
1018:a49c  66c1ea10         SHR EDX,0x10
1018:a4a0  8e46ee           MOV ES,word ptr [BP + -0x12]
1018:a4a3  8d9d00fe         LEA BX,[DI + 0xfe00]
1018:a4a7  8bc8             MOV CX,AX
1018:a4a9  268b07           MOV AX,word ptr ES:[BX]
1018:a4ac  8bda             MOV BX,DX
1018:a4ae  99               CWD
1018:a4af  52               PUSH DX
1018:a4b0  50               PUSH AX
1018:a4b1  894ed6           MOV word ptr [BP + -0x2a],CX
1018:a4b4  895ed8           MOV word ptr [BP + -0x28],BX
1018:a4b7  6658             POP EAX
1018:a4b9  6659             POP ECX
1018:a4bb  66f7e1           MUL ECX
1018:a4be  660346d6         ADD EAX,dword ptr [BP + -0x2a]
1018:a4c2  6659             POP ECX
1018:a4c4  6633d2           XOR EDX,EDX
1018:a4c7  66f7f1           DIV ECX
1018:a4ca  668bd0           MOV EDX,EAX
1018:a4cd  66c1ea10         SHR EDX,0x10
1018:a4d1  8e46fe           MOV ES,word ptr [BP + -0x2]
1018:a4d4  268804           MOV byte ptr ES:[SI],AL
1018:a4d7  8e46fe           MOV ES,word ptr [BP + -0x2]
1018:a4da  2688840008       MOV byte ptr ES:[SI + 0x800],AL
1018:a4df  8e46fe           MOV ES,word ptr [BP + -0x2]
1018:a4e2  8d9c0cf3         LEA BX,[SI + 0xf30c]
1018:a4e6  268807           MOV byte ptr ES:[BX],AL
1018:a4e9  8a46f8           MOV AL,byte ptr [BP + -0x8]
1018:a4ec  8e46fe           MOV ES,word ptr [BP + -0x2]
1018:a4ef  26884401         MOV byte ptr ES:[SI + 0x1],AL
1018:a4f3  8e46fe           MOV ES,word ptr [BP + -0x2]
1018:a4f6  2688840108       MOV byte ptr ES:[SI + 0x801],AL
1018:a4fb  8e46fe           MOV ES,word ptr [BP + -0x2]
1018:a4fe  8d9c0bf3         LEA BX,[SI + 0xf30b]
1018:a502  268807           MOV byte ptr ES:[BX],AL
1018:a505  8a46f4           MOV AL,byte ptr [BP + -0xc]
1018:a508  8e46fe           MOV ES,word ptr [BP + -0x2]
1018:a50b  26884402         MOV byte ptr ES:[SI + 0x2],AL
1018:a50f  8e46fe           MOV ES,word ptr [BP + -0x2]
1018:a512  2688840208       MOV byte ptr ES:[SI + 0x802],AL
1018:a517  8e46fe           MOV ES,word ptr [BP + -0x2]
1018:a51a  8d9c0af3         LEA BX,[SI + 0xf30a]
1018:a51e  83c604           ADD SI,0x4
1018:a521  268807           MOV byte ptr ES:[BX],AL
1018:a524  83c702           ADD DI,0x2
1018:a527  ff4ee2           DEC word ptr [BP + -0x1e]
1018:a52a  0f859bfe         JNZ 0x1018:a3c9
1018:a52e  c47606           LES SI,[BP + 0x6]
1018:a531  26c784f6040100   MOV word ptr ES:[SI + 0x4f6],0x1
1018:a538  268b84ec04       MOV AX,word ptr ES:[SI + 0x4ec]
1018:a53d  268984fa04       MOV word ptr ES:[SI + 0x4fa],AX
1018:a542  6626c784fc0401000100 MOV dword ptr ES:[SI + 0x4fc],0x10001
LAB_1018_a54c:
1018:a54c  26c784ee040000   MOV word ptr ES:[SI + 0x4ee],0x0
1018:a553  b80100           MOV AX,0x1
1018:a556  5e               POP SI
1018:a557  5f               POP DI
1018:a558  c9               LEAVE
1018:a559  ca0400           RETF 0x4

; ==== stage_UpdateFade ====
1018:a55c  c8220000         ENTER 0x22,0x0
1018:a560  57               PUSH DI
1018:a561  56               PUSH SI
1018:a562  c47606           LES SI,[BP + 0x6]
1018:a565  2683bc040500     CMP word ptr ES:[SI + 0x504],0x0
1018:a56b  7509             JNZ 0x1018:a576
1018:a56d  33c0             XOR AX,AX
1018:a56f  5e               POP SI
1018:a570  5f               POP DI
1018:a571  c9               LEAVE
1018:a572  ca0400           RETF 0x4
LAB_1018_a576:
1018:a576  2683bcea0400     CMP word ptr ES:[SI + 0x4ea],0x0
1018:a57c  750a             JNZ 0x1018:a588
1018:a57e  b8ffff           MOV AX,0xffff
1018:a581  5e               POP SI
1018:a582  5f               POP DI
1018:a583  c9               LEAVE
1018:a584  ca0400           RETF 0x4
LAB_1018_a588:
1018:a588  66268b84d004     MOV EAX,dword ptr ES:[SI + 0x4d0]
1018:a58e  66262b84dc04     SUB EAX,dword ptr ES:[SI + 0x4dc]
1018:a594  668946f8         MOV dword ptr [BP + -0x8],EAX
1018:a598  8b56fa           MOV DX,word ptr [BP + -0x6]
1018:a59b  66268b8ce404     MOV ECX,dword ptr ES:[SI + 0x4e4]
1018:a5a1  268b9ce604       MOV BX,word ptr ES:[SI + 0x4e6]
1018:a5a6  66894eec         MOV dword ptr [BP + -0x14],ECX
1018:a5aa  3bd3             CMP DX,BX
1018:a5ac  7226             JC 0x1018:a5d4
1018:a5ae  7704             JA 0x1018:a5b4
1018:a5b0  3bc1             CMP AX,CX
1018:a5b2  7220             JC 0x1018:a5d4
LAB_1018_a5b4:
1018:a5b4  6a01             PUSH 0x1
1018:a5b6  06               PUSH ES
1018:a5b7  56               PUSH SI
1018:a5b8  9adaa71810       CALLF 0x1018:a7da
1018:a5bd  8e4608           MOV ES,word ptr [BP + 0x8]
1018:a5c0  26c784ea040000   MOV word ptr ES:[SI + 0x4ea],0x0
1018:a5c7  26c784ee040100   MOV word ptr ES:[SI + 0x4ee],0x1
1018:a5ce  8e4608           MOV ES,word ptr [BP + 0x8]
1018:a5d1  e94701           JMP 0x1018:a71b
LAB_1018_a5d4:
1018:a5d4  8bc1             MOV AX,CX
1018:a5d6  8bd3             MOV DX,BX
1018:a5d8  2b46f8           SUB AX,word ptr [BP + -0x8]
1018:a5db  1b56fa           SBB DX,word ptr [BP + -0x6]
1018:a5de  8946f0           MOV word ptr [BP + -0x10],AX
1018:a5e1  8956f2           MOV word ptr [BP + -0xe],DX
1018:a5e4  268b9cda04       MOV BX,word ptr ES:[SI + 0x4da]
1018:a5e9  03db             ADD BX,BX
1018:a5eb  66260fbf801e07   MOVSX EAX,word ptr ES:[BX + SI + 0x71e]
1018:a5f2  8bfb             MOV DI,BX
1018:a5f4  66f766f8         MUL dword ptr [BP + -0x8]
1018:a5f8  668946e8         MOV dword ptr [BP + -0x18],EAX
1018:a5fc  8bcf             MOV CX,DI
1018:a5fe  03fe             ADD DI,SI
1018:a600  66260fbf851e09   MOVSX EAX,word ptr ES:[DI + 0x91e]
1018:a607  8bf9             MOV DI,CX
1018:a609  66f766f8         MUL dword ptr [BP + -0x8]
1018:a60d  668946e4         MOV dword ptr [BP + -0x1c],EAX
1018:a611  03fe             ADD DI,SI
1018:a613  66260fbf851e0b   MOVSX EAX,word ptr ES:[DI + 0xb1e]
1018:a61a  66f766f8         MUL dword ptr [BP + -0x8]
1018:a61e  668946e0         MOV dword ptr [BP + -0x20],EAX
1018:a622  8d842211         LEA AX,[SI + 0x1122]
1018:a626  c746def500       MOV word ptr [BP + -0x22],0xf5
1018:a62b  8bf0             MOV SI,AX
1018:a62d  8b7ede           MOV DI,word ptr [BP + -0x22]
LAB_1018_a630:
1018:a630  66ff76ec         PUSH dword ptr [BP + -0x14]
1018:a634  66ff76f0         PUSH dword ptr [BP + -0x10]
1018:a638  8d9c01fc         LEA BX,[SI + 0xfc01]
1018:a63c  2ae4             SUB AH,AH
1018:a63e  268a07           MOV AL,byte ptr ES:[BX]
1018:a641  6a00             PUSH 0x0
1018:a643  50               PUSH AX
1018:a644  6658             POP EAX
1018:a646  6659             POP ECX
1018:a648  66f7e1           MUL ECX
1018:a64b  660346e4         ADD EAX,dword ptr [BP + -0x1c]
1018:a64f  6659             POP ECX
1018:a651  6633d2           XOR EDX,EDX
1018:a654  66f7f1           DIV ECX
1018:a657  668bd0           MOV EDX,EAX
1018:a65a  66c1ea10         SHR EDX,0x10
1018:a65e  8946f8           MOV word ptr [BP + -0x8],AX
1018:a661  66ff76ec         PUSH dword ptr [BP + -0x14]
1018:a665  66ff76f0         PUSH dword ptr [BP + -0x10]
1018:a669  8d9c02fc         LEA BX,[SI + 0xfc02]
1018:a66d  2ae4             SUB AH,AH
1018:a66f  268a07           MOV AL,byte ptr ES:[BX]
1018:a672  6a00             PUSH 0x0
1018:a674  50               PUSH AX
1018:a675  6658             POP EAX
1018:a677  6659             POP ECX
1018:a679  66f7e1           MUL ECX
1018:a67c  660346e0         ADD EAX,dword ptr [BP + -0x20]
1018:a680  6659             POP ECX
1018:a682  6633d2           XOR EDX,EDX
1018:a685  66f7f1           DIV ECX
1018:a688  668bd0           MOV EDX,EAX
1018:a68b  66c1ea10         SHR EDX,0x10
1018:a68f  8946f4           MOV word ptr [BP + -0xc],AX
1018:a692  66ff76ec         PUSH dword ptr [BP + -0x14]
1018:a696  66ff76f0         PUSH dword ptr [BP + -0x10]
1018:a69a  8d9c00fc         LEA BX,[SI + 0xfc00]
1018:a69e  2ae4             SUB AH,AH
1018:a6a0  268a07           MOV AL,byte ptr ES:[BX]
1018:a6a3  6a00             PUSH 0x0
1018:a6a5  50               PUSH AX
1018:a6a6  6658             POP EAX
1018:a6a8  6659             POP ECX
1018:a6aa  66f7e1           MUL ECX
1018:a6ad  660346e8         ADD EAX,dword ptr [BP + -0x18]
1018:a6b1  6659             POP ECX
1018:a6b3  6633d2           XOR EDX,EDX
1018:a6b6  66f7f1           DIV ECX
1018:a6b9  668bd0           MOV EDX,EAX
1018:a6bc  66c1ea10         SHR EDX,0x10
1018:a6c0  268804           MOV byte ptr ES:[SI],AL
1018:a6c3  2688840004       MOV byte ptr ES:[SI + 0x400],AL
1018:a6c8  8d9c0cef         LEA BX,[SI + 0xef0c]
1018:a6cc  268807           MOV byte ptr ES:[BX],AL
1018:a6cf  8a46f8           MOV AL,byte ptr [BP + -0x8]
1018:a6d2  26884401         MOV byte ptr ES:[SI + 0x1],AL
1018:a6d6  2688840104       MOV byte ptr ES:[SI + 0x401],AL
1018:a6db  8d9c0bef         LEA BX,[SI + 0xef0b]
1018:a6df  268807           MOV byte ptr ES:[BX],AL
1018:a6e2  8a46f4           MOV AL,byte ptr [BP + -0xc]
1018:a6e5  26884402         MOV byte ptr ES:[SI + 0x2],AL
1018:a6e9  2688840204       MOV byte ptr ES:[SI + 0x402],AL
1018:a6ee  8d9c0aef         LEA BX,[SI + 0xef0a]
1018:a6f2  83c604           ADD SI,0x4
1018:a6f5  268807           MOV byte ptr ES:[BX],AL
1018:a6f8  4f               DEC DI
1018:a6f9  0f8533ff         JNZ 0x1018:a630
1018:a6fd  c47606           LES SI,[BP + 0x6]
1018:a700  26c784f6040100   MOV word ptr ES:[SI + 0x4f6],0x1
1018:a707  268b84ec04       MOV AX,word ptr ES:[SI + 0x4ec]
1018:a70c  268984fa04       MOV word ptr ES:[SI + 0x4fa],AX
1018:a711  6626c784fc0401000100 MOV dword ptr ES:[SI + 0x4fc],0x10001
LAB_1018_a71b:
1018:a71b  26c784f2040000   MOV word ptr ES:[SI + 0x4f2],0x0
1018:a722  b80100           MOV AX,0x1
1018:a725  5e               POP SI
1018:a726  5f               POP DI
1018:a727  c9               LEAVE
1018:a728  ca0400           RETF 0x4

; ==== stage_ResetPaletteWork ====
1018:a72c  c8080000         ENTER 0x8,0x0
1018:a730  57               PUSH DI
1018:a731  56               PUSH SI
1018:a732  8b5e06           MOV BX,word ptr [BP + 0x6]
1018:a735  8e4608           MOV ES,word ptr [BP + 0x8]
1018:a738  2683bf040500     CMP word ptr ES:[BX + 0x504],0x0
1018:a73e  750a             JNZ 0x1018:a74a
1018:a740  33c0             XOR AX,AX
1018:a742  16               PUSH SS
1018:a743  1f               POP DS
1018:a744  5e               POP SI
1018:a745  5f               POP DI
1018:a746  c9               LEAVE
1018:a747  ca0600           RETF 0x6
LAB_1018_a74a:
1018:a74a  8bc3             MOV AX,BX
1018:a74c  8cc2             MOV DX,ES
1018:a74e  05220d           ADD AX,0xd22
1018:a751  8bc8             MOV CX,AX
1018:a753  8eda             MOV DS,DX
1018:a755  8d872007         LEA AX,[BX + 0x720]
1018:a759  8bf8             MOV DI,AX
1018:a75b  c746faf500       MOV word ptr [BP + -0x6],0xf5
1018:a760  8bf1             MOV SI,CX
1018:a762  8b4efa           MOV CX,word ptr [BP + -0x6]
LAB_1018_a765:
1018:a765  268a05           MOV AL,byte ptr ES:[DI]
1018:a768  8804             MOV byte ptr [SI],AL
1018:a76a  88840008         MOV byte ptr [SI + 0x800],AL
1018:a76e  8d9c0cf3         LEA BX,[SI + 0xf30c]
1018:a772  8807             MOV byte ptr [BX],AL
1018:a774  268a850002       MOV AL,byte ptr ES:[DI + 0x200]
1018:a779  884401           MOV byte ptr [SI + 0x1],AL
1018:a77c  88840108         MOV byte ptr [SI + 0x801],AL
1018:a780  8d9c0bf3         LEA BX,[SI + 0xf30b]
1018:a784  8807             MOV byte ptr [BX],AL
1018:a786  268a850004       MOV AL,byte ptr ES:[DI + 0x400]
1018:a78b  884402           MOV byte ptr [SI + 0x2],AL
1018:a78e  88840208         MOV byte ptr [SI + 0x802],AL
1018:a792  8d9c0af3         LEA BX,[SI + 0xf30a]
1018:a796  83c604           ADD SI,0x4
1018:a799  8807             MOV byte ptr [BX],AL
1018:a79b  83c702           ADD DI,0x2
1018:a79e  49               DEC CX
1018:a79f  75c4             JNZ 0x1018:a765
1018:a7a1  16               PUSH SS
1018:a7a2  1f               POP DS
1018:a7a3  8e4608           MOV ES,word ptr [BP + 0x8]
1018:a7a6  837e0a00         CMP word ptr [BP + 0xa],0x0
1018:a7aa  7425             JZ 0x1018:a7d1
1018:a7ac  8b5e06           MOV BX,word ptr [BP + 0x6]
1018:a7af  26c787f6040100   MOV word ptr ES:[BX + 0x4f6],0x1
1018:a7b6  268b87ec04       MOV AX,word ptr ES:[BX + 0x4ec]
1018:a7bb  268987fa04       MOV word ptr ES:[BX + 0x4fa],AX
1018:a7c0  66b801000100     MOV EAX,0x10001
1018:a7c6  66268987fc04     MOV dword ptr ES:[BX + 0x4fc],EAX
1018:a7cc  268987f204       MOV word ptr ES:[BX + 0x4f2],AX
LAB_1018_a7d1:
1018:a7d1  b80100           MOV AX,0x1
1018:a7d4  5e               POP SI
1018:a7d5  5f               POP DI
1018:a7d6  c9               LEAVE
1018:a7d7  ca0600           RETF 0x6

; ==== stage_ApplyFadeToPalette ====
1018:a7da  c8060000         ENTER 0x6,0x0
1018:a7de  57               PUSH DI
1018:a7df  56               PUSH SI
1018:a7e0  c47e06           LES DI,[BP + 0x6]
1018:a7e3  2683bd040500     CMP word ptr ES:[DI + 0x504],0x0
1018:a7e9  750b             JNZ 0x1018:a7f6
1018:a7eb  33c0             XOR AX,AX
1018:a7ed  16               PUSH SS
1018:a7ee  1f               POP DS
1018:a7ef  5e               POP SI
1018:a7f0  5f               POP DI
1018:a7f1  c9               LEAVE
1018:a7f2  ca0600           RETF 0x6
LAB_1018_a7f6:
1018:a7f6  268b9dda04       MOV BX,word ptr ES:[DI + 0x4da]
1018:a7fb  03db             ADD BX,BX
1018:a7fd  268a811e07       MOV AL,byte ptr ES:[BX + DI + 0x71e]
1018:a802  8846ff           MOV byte ptr [BP + -0x1],AL
1018:a805  268a811e09       MOV AL,byte ptr ES:[BX + DI + 0x91e]
1018:a80a  8846fe           MOV byte ptr [BP + -0x2],AL
1018:a80d  268a811e0b       MOV AL,byte ptr ES:[BX + DI + 0xb1e]
1018:a812  8846fd           MOV byte ptr [BP + -0x3],AL
1018:a815  8d852211         LEA AX,[DI + 0x1122]
1018:a819  8cc1             MOV CX,ES
1018:a81b  8bf0             MOV SI,AX
1018:a81d  8ed9             MOV DS,CX
1018:a81f  b9f500           MOV CX,0xf5
LAB_1018_a822:
1018:a822  8a46ff           MOV AL,byte ptr [BP + -0x1]
1018:a825  8804             MOV byte ptr [SI],AL
1018:a827  88840004         MOV byte ptr [SI + 0x400],AL
1018:a82b  8d9c0cef         LEA BX,[SI + 0xef0c]
1018:a82f  8807             MOV byte ptr [BX],AL
1018:a831  8a46fe           MOV AL,byte ptr [BP + -0x2]
1018:a834  884401           MOV byte ptr [SI + 0x1],AL
1018:a837  88840104         MOV byte ptr [SI + 0x401],AL
1018:a83b  8d9c0bef         LEA BX,[SI + 0xef0b]
1018:a83f  8807             MOV byte ptr [BX],AL
1018:a841  8a46fd           MOV AL,byte ptr [BP + -0x3]
1018:a844  884402           MOV byte ptr [SI + 0x2],AL
1018:a847  88840204         MOV byte ptr [SI + 0x402],AL
1018:a84b  8d9c0aef         LEA BX,[SI + 0xef0a]
1018:a84f  83c604           ADD SI,0x4
1018:a852  8807             MOV byte ptr [BX],AL
1018:a854  49               DEC CX
1018:a855  75cb             JNZ 0x1018:a822
1018:a857  16               PUSH SS
1018:a858  1f               POP DS
1018:a859  837e0a00         CMP word ptr [BP + 0xa],0x0
1018:a85d  7422             JZ 0x1018:a881
1018:a85f  26c785f6040100   MOV word ptr ES:[DI + 0x4f6],0x1
1018:a866  268b85ec04       MOV AX,word ptr ES:[DI + 0x4ec]
1018:a86b  268985fa04       MOV word ptr ES:[DI + 0x4fa],AX
1018:a870  6626c785fc0401000100 MOV dword ptr ES:[DI + 0x4fc],0x10001
1018:a87a  26c785f2040000   MOV word ptr ES:[DI + 0x4f2],0x0
LAB_1018_a881:
1018:a881  b80100           MOV AX,0x1
1018:a884  5e               POP SI
1018:a885  5f               POP DI
1018:a886  c9               LEAVE
1018:a887  ca0600           RETF 0x6

; ==== stage_ColorDistance ====
1018:a88a  c8080000         ENTER 0x8,0x0
1018:a88e  57               PUSH DI
1018:a88f  56               PUSH SI
1018:a890  8b7e10           MOV DI,word ptr [BP + 0x10]
1018:a893  c47606           LES SI,[BP + 0x6]
1018:a896  8b460c           MOV AX,word ptr [BP + 0xc]
1018:a899  8d9c1e09         LEA BX,[SI + 0x91e]
1018:a89d  03ff             ADD DI,DI
1018:a89f  262b01           SUB AX,word ptr ES:[BX + DI]
1018:a8a2  99               CWD
1018:a8a3  52               PUSH DX
1018:a8a4  50               PUSH AX
1018:a8a5  52               PUSH DX
1018:a8a6  50               PUSH AX
1018:a8a7  8976fc           MOV word ptr [BP + -0x4],SI
1018:a8aa  8c46fe           MOV word ptr [BP + -0x2],ES
1018:a8ad  6658             POP EAX
1018:a8af  6659             POP ECX
1018:a8b1  66f7e9           IMUL ECX
1018:a8b4  668bd0           MOV EDX,EAX
1018:a8b7  66c1ea10         SHR EDX,0x10
1018:a8bb  8bc8             MOV CX,AX
1018:a8bd  8b460e           MOV AX,word ptr [BP + 0xe]
1018:a8c0  c45efc           LES BX,[BP + -0x4]
1018:a8c3  81c31e07         ADD BX,0x71e
1018:a8c7  262b01           SUB AX,word ptr ES:[BX + DI]
1018:a8ca  8bda             MOV BX,DX
1018:a8cc  99               CWD
1018:a8cd  52               PUSH DX
1018:a8ce  50               PUSH AX
1018:a8cf  52               PUSH DX
1018:a8d0  50               PUSH AX
1018:a8d1  894ef8           MOV word ptr [BP + -0x8],CX
1018:a8d4  895efa           MOV word ptr [BP + -0x6],BX
1018:a8d7  6658             POP EAX
1018:a8d9  6659             POP ECX
1018:a8db  66f7e9           IMUL ECX
1018:a8de  668bd0           MOV EDX,EAX
1018:a8e1  66c1ea10         SHR EDX,0x10
1018:a8e5  8bc8             MOV CX,AX
1018:a8e7  8b460a           MOV AX,word ptr [BP + 0xa]
1018:a8ea  c45efc           LES BX,[BP + -0x4]
1018:a8ed  81c31e0b         ADD BX,0xb1e
1018:a8f1  262b01           SUB AX,word ptr ES:[BX + DI]
1018:a8f4  8bda             MOV BX,DX
1018:a8f6  99               CWD
1018:a8f7  52               PUSH DX
1018:a8f8  50               PUSH AX
1018:a8f9  52               PUSH DX
1018:a8fa  50               PUSH AX
1018:a8fb  8bf1             MOV SI,CX
1018:a8fd  8bfb             MOV DI,BX
1018:a8ff  6658             POP EAX
1018:a901  6659             POP ECX
1018:a903  66f7e9           IMUL ECX
1018:a906  668bd0           MOV EDX,EAX
1018:a909  66c1ea10         SHR EDX,0x10
1018:a90d  8b4ef8           MOV CX,word ptr [BP + -0x8]
1018:a910  8b5efa           MOV BX,word ptr [BP + -0x6]
1018:a913  03c9             ADD CX,CX
1018:a915  13db             ADC BX,BX
1018:a917  03f1             ADD SI,CX
1018:a919  13fb             ADC DI,BX
1018:a91b  03f6             ADD SI,SI
1018:a91d  13ff             ADC DI,DI
1018:a91f  03c6             ADD AX,SI
1018:a921  13d7             ADC DX,DI
1018:a923  5e               POP SI
1018:a924  5f               POP DI
1018:a925  c9               LEAVE
1018:a926  ca0c00           RETF 0xc

; ==== stage_UpdateEffects ====
1018:a92a  c81a0400         ENTER 0x41a,0x0
1018:a92e  57               PUSH DI
1018:a92f  56               PUSH SI
1018:a930  c47606           LES SI,[BP + 0x6]
1018:a933  8b7e0a           MOV DI,word ptr [BP + 0xa]
1018:a936  8bc7             MOV AX,DI
1018:a938  c1e002           SHL AX,0x2
1018:a93b  8d9cc849         LEA BX,[SI + 0x49c8]
1018:a93f  03d8             ADD BX,AX
1018:a941  6626833f00       CMP dword ptr ES:[BX],0x0
1018:a946  750a             JNZ 0x1018:a952
LAB_1018_a948:
1018:a948  b8ffff           MOV AX,0xffff
1018:a94b  5e               POP SI
1018:a94c  5f               POP DI
1018:a94d  c9               LEAVE
1018:a94e  ca0600           RETF 0x6
LAB_1018_a952:
1018:a952  8bc7             MOV AX,DI
1018:a954  03c7             ADD AX,DI
1018:a956  8d9c1851         LEA BX,[SI + 0x5118]
1018:a95a  03d8             ADD BX,AX
1018:a95c  268b0f           MOV CX,word ptr ES:[BX]
1018:a95f  894ef0           MOV word ptr [BP + -0x10],CX
1018:a962  8d9ce851         LEA BX,[SI + 0x51e8]
1018:a966  03d8             ADD BX,AX
1018:a968  268b07           MOV AX,word ptr ES:[BX]
1018:a96b  8946f2           MOV word ptr [BP + -0xe],AX
1018:a96e  8bc7             MOV AX,DI
1018:a970  c1e002           SHL AX,0x2
1018:a973  8d9cc849         LEA BX,[SI + 0x49c8]
1018:a977  03d8             ADD BX,AX
1018:a979  66268b07         MOV EAX,dword ptr ES:[BX]
1018:a97d  268b5702         MOV DX,word ptr ES:[BX + 0x2]
1018:a981  668946f8         MOV dword ptr [BP + -0x8],EAX
1018:a985  050e00           ADD AX,0xe
1018:a988  1bc9             SBB CX,CX
1018:a98a  81e16c00         AND CX,0x6c
1018:a98e  03d1             ADD DX,CX
1018:a990  8946f4           MOV word ptr [BP + -0xc],AX
1018:a993  8956f6           MOV word ptr [BP + -0xa],DX
1018:a996  8946fc           MOV word ptr [BP + -0x4],AX
1018:a999  8956fe           MOV word ptr [BP + -0x2],DX
1018:a99c  8946e8           MOV word ptr [BP + -0x18],AX
1018:a99f  8956ea           MOV word ptr [BP + -0x16],DX
1018:a9a2  8946ec           MOV word ptr [BP + -0x14],AX
1018:a9a5  8956ee           MOV word ptr [BP + -0x12],DX
1018:a9a8  833e3a0a00       CMP word ptr [0xa3a],0x0
1018:a9ad  7499             JZ 0x1018:a948
1018:a9af  ff0e3a0a         DEC word ptr [0xa3a]
1018:a9b3  c746faffff       MOV word ptr [BP + -0x6],0xffff
1018:a9b8  c746e60000       MOV word ptr [BP + -0x1a],0x0
1018:a9bd  8b4ef0           MOV CX,word ptr [BP + -0x10]
1018:a9c0  c45efc           LES BX,[BP + -0x4]
1018:a9c3  6626833f0c       CMP dword ptr ES:[BX],0xc
1018:a9c8  757e             JNZ 0x1018:aa48
1018:a9ca  268b5f06         MOV BX,word ptr ES:[BX + 0x6]
1018:a9ce  8bf0             MOV SI,AX
1018:a9d0  26394c04         CMP word ptr ES:[SI + 0x4],CX
1018:a9d4  0f85f900         JNZ 0x1018:aad1
1018:a9d8  3b5ef2           CMP BX,word ptr [BP + -0xe]
1018:a9db  0f85f200         JNZ 0x1018:aad1
1018:a9df  8bd8             MOV BX,AX
1018:a9e1  268b770a         MOV SI,word ptr ES:[BX + 0xa]
1018:a9e5  83fe18           CMP SI,0x18
1018:a9e8  0f8de500         JGE 0x1018:aad1
1018:a9ec  bb0100           MOV BX,0x1
1018:a9ef  8bce             MOV CX,SI
1018:a9f1  d3e3             SHL BX,CL
1018:a9f3  c746f00100       MOV word ptr [BP + -0x10],0x1
1018:a9f8  83fb01           CMP BX,0x1
1018:a9fb  0f8ecd00         JLE 0x1018:aacc
1018:a9ff  051100           ADD AX,0x11
1018:aa02  8bc8             MOV CX,AX
1018:aa04  8956fc           MOV word ptr [BP + -0x4],DX
1018:aa07  8d86e6fb         LEA AX,[BP + 0xfbe6]
1018:aa0b  8946fe           MOV word ptr [BP + -0x2],AX
1018:aa0e  8d47ff           LEA AX,[BX + -0x1]
1018:aa11  8946f8           MOV word ptr [BP + -0x8],AX
1018:aa14  0146e6           ADD word ptr [BP + -0x1a],AX
1018:aa17  8b76fe           MOV SI,word ptr [BP + -0x2]
1018:aa1a  894efa           MOV word ptr [BP + -0x6],CX
1018:aa1d  895ef2           MOV word ptr [BP + -0xe],BX
1018:aa20  c47efa           LES DI,[BP + -0x6]
1018:aa23  8bc8             MOV CX,AX
LAB_1018_aa25:
1018:aa25  268a05           MOV AL,byte ptr ES:[DI]
1018:aa28  8804             MOV byte ptr [SI],AL
1018:aa2a  8d5dff           LEA BX,[DI + -0x1]
1018:aa2d  268a07           MOV AL,byte ptr ES:[BX]
1018:aa30  884401           MOV byte ptr [SI + 0x1],AL
1018:aa33  8d5dfe           LEA BX,[DI + -0x2]
1018:aa36  268a07           MOV AL,byte ptr ES:[BX]
1018:aa39  884402           MOV byte ptr [SI + 0x2],AL
1018:aa3c  83c604           ADD SI,0x4
1018:aa3f  83c703           ADD DI,0x3
1018:aa42  49               DEC CX
1018:aa43  75e0             JNZ 0x1018:aa25
1018:aa45  e98400           JMP 0x1018:aacc
LAB_1018_aa48:
1018:aa48  c45eec           LES BX,[BP + -0x14]
1018:aa4b  8bf3             MOV SI,BX
1018:aa4d  268b5f08         MOV BX,word ptr ES:[BX + 0x8]
1018:aa51  26394c04         CMP word ptr ES:[SI + 0x4],CX
1018:aa55  757a             JNZ 0x1018:aad1
1018:aa57  3b5ef2           CMP BX,word ptr [BP + -0xe]
1018:aa5a  7575             JNZ 0x1018:aad1
1018:aa5c  8bde             MOV BX,SI
1018:aa5e  268b5f20         MOV BX,word ptr ES:[BX + 0x20]
1018:aa62  0bdb             OR BX,BX
1018:aa64  7510             JNZ 0x1018:aa76
1018:aa66  268b740e         MOV SI,word ptr ES:[SI + 0xe]
1018:aa6a  83fe18           CMP SI,0x18
1018:aa6d  7d07             JGE 0x1018:aa76
1018:aa6f  bb0100           MOV BX,0x1
1018:aa72  8bce             MOV CX,SI
1018:aa74  d3e3             SHL BX,CL
LAB_1018_aa76:
1018:aa76  81fb0001         CMP BX,0x100
1018:aa7a  7f55             JG 0x1018:aad1
1018:aa7c  c746f00100       MOV word ptr [BP + -0x10],0x1
1018:aa81  83fb01           CMP BX,0x1
1018:aa84  7e46             JLE 0x1018:aacc
1018:aa86  8b46e8           MOV AX,word ptr [BP + -0x18]
1018:aa89  8b56ea           MOV DX,word ptr [BP + -0x16]
1018:aa8c  052e00           ADD AX,0x2e
1018:aa8f  8bc8             MOV CX,AX
1018:aa91  8956fe           MOV word ptr [BP + -0x2],DX
1018:aa94  8db6e6fb         LEA SI,[BP + 0xfbe6]
1018:aa98  8d47ff           LEA AX,[BX + -0x1]
1018:aa9b  8946fa           MOV word ptr [BP + -0x6],AX
1018:aa9e  0146e6           ADD word ptr [BP + -0x1a],AX
1018:aaa1  894efc           MOV word ptr [BP + -0x4],CX
1018:aaa4  895ef2           MOV word ptr [BP + -0xe],BX
1018:aaa7  c47efc           LES DI,[BP + -0x4]
1018:aaaa  8bc8             MOV CX,AX
LAB_1018_aaac:
1018:aaac  268a05           MOV AL,byte ptr ES:[DI]
1018:aaaf  8804             MOV byte ptr [SI],AL
1018:aab1  8d5dff           LEA BX,[DI + -0x1]
1018:aab4  268a07           MOV AL,byte ptr ES:[BX]
1018:aab7  884401           MOV byte ptr [SI + 0x1],AL
1018:aaba  8d5dfe           LEA BX,[DI + -0x2]
1018:aabd  268a07           MOV AL,byte ptr ES:[BX]
1018:aac0  884402           MOV byte ptr [SI + 0x2],AL
1018:aac3  83c604           ADD SI,0x4
1018:aac6  83c704           ADD DI,0x4
1018:aac9  49               DEC CX
1018:aaca  75e0             JNZ 0x1018:aaac
LAB_1018_aacc:
1018:aacc  c746fa0100       MOV word ptr [BP + -0x6],0x1
LAB_1018_aad1:
1018:aad1  837efa01         CMP word ptr [BP + -0x6],0x1
1018:aad5  754a             JNZ 0x1018:ab21
1018:aad7  837ee600         CMP word ptr [BP + -0x1a],0x0
1018:aadb  7e44             JLE 0x1018:ab21
1018:aadd  817ee6f500       CMP word ptr [BP + -0x1a],0xf5
1018:aae2  7f06             JG 0x1018:aaea
1018:aae4  8b76e6           MOV SI,word ptr [BP + -0x1a]
1018:aae7  eb04             JMP 0x1018:aaed
LAB_1018_aaea:
1018:aaea  bef500           MOV SI,0xf5
LAB_1018_aaed:
1018:aaed  8d86e6fb         LEA AX,[BP + 0xfbe6]
1018:aaf1  16               PUSH SS
1018:aaf2  50               PUSH AX
1018:aaf3  6a01             PUSH 0x1
1018:aaf5  56               PUSH SI
1018:aaf6  66ff7606         PUSH dword ptr [BP + 0x6]
1018:aafa  9a68460810       CALLF 0x1008:4668
1018:aaff  0bc0             OR AX,AX
1018:ab01  741e             JZ 0x1018:ab21
1018:ab03  8d86e6fb         LEA AX,[BP + 0xfbe6]
1018:ab07  16               PUSH SS
1018:ab08  50               PUSH AX
1018:ab09  6a01             PUSH 0x1
1018:ab0b  56               PUSH SI
1018:ab0c  66ff7606         PUSH dword ptr [BP + 0x6]
1018:ab10  9a80470810       CALLF 0x1008:4780
1018:ab15  6a01             PUSH 0x1
1018:ab17  56               PUSH SI
1018:ab18  66ff7606         PUSH dword ptr [BP + 0x6]
1018:ab1c  9a3a9f1810       CALLF 0x1018:9f3a
LAB_1018_ab21:
1018:ab21  8b46fa           MOV AX,word ptr [BP + -0x6]
1018:ab24  5e               POP SI
1018:ab25  5f               POP DI
1018:ab26  c9               LEAVE
1018:ab27  ca0600           RETF 0x6

; ==== stage_DecodeBackground ====
1018:ab2a  c83c0100         ENTER 0x13c,0x0
1018:ab2e  57               PUSH DI
1018:ab2f  56               PUSH SI
1018:ab30  8b7606           MOV SI,word ptr [BP + 0x6]
1018:ab33  8b7e0a           MOV DI,word ptr [BP + 0xa]
1018:ab36  8bc7             MOV AX,DI
1018:ab38  c1e002           SHL AX,0x2
1018:ab3b  8986d4fe         MOV word ptr [BP + 0xfed4],AX
1018:ab3f  8bde             MOV BX,SI
1018:ab41  8e4608           MOV ES,word ptr [BP + 0x8]
1018:ab44  81c3c849         ADD BX,0x49c8
1018:ab48  03d8             ADD BX,AX
1018:ab4a  6626833f00       CMP dword ptr ES:[BX],0x0
1018:ab4f  7509             JNZ 0x1018:ab5a
1018:ab51  b8ffff           MOV AX,0xffff
1018:ab54  5e               POP SI
1018:ab55  5f               POP DI
1018:ab56  c9               LEAVE
1018:ab57  ca0600           RETF 0x6
LAB_1018_ab5a:
1018:ab5a  8d9cc849         LEA BX,[SI + 0x49c8]
1018:ab5e  039ed4fe         ADD BX,word ptr [BP + 0xfed4]
1018:ab62  66268b07         MOV EAX,dword ptr ES:[BX]
1018:ab66  268b5702         MOV DX,word ptr ES:[BX + 0x2]
1018:ab6a  668946f4         MOV dword ptr [BP + -0xc],EAX
1018:ab6e  050e00           ADD AX,0xe
1018:ab71  1bc9             SBB CX,CX
1018:ab73  81e16c00         AND CX,0x6c
1018:ab77  03d1             ADD DX,CX
1018:ab79  8946e4           MOV word ptr [BP + -0x1c],AX
1018:ab7c  8956e6           MOV word ptr [BP + -0x1a],DX
1018:ab7f  8946fc           MOV word ptr [BP + -0x4],AX
1018:ab82  8956fe           MOV word ptr [BP + -0x2],DX
1018:ab85  8946e0           MOV word ptr [BP + -0x20],AX
1018:ab88  8956e2           MOV word ptr [BP + -0x1e],DX
1018:ab8b  8946f8           MOV word ptr [BP + -0x8],AX
1018:ab8e  8956fa           MOV word ptr [BP + -0x6],DX
1018:ab91  c746f0ffff       MOV word ptr [BP + -0x10],0xffff
1018:ab96  8ec2             MOV ES,DX
1018:ab98  8bd8             MOV BX,AX
1018:ab9a  6626833f0c       CMP dword ptr ES:[BX],0xc
1018:ab9f  0f858301         JNZ 0x1018:ad26
1018:aba3  268b470a         MOV AX,word ptr ES:[BX + 0xa]
1018:aba7  8946dc           MOV word ptr [BP + -0x24],AX
1018:abaa  3d1800           CMP AX,0x18
1018:abad  0f8d0403         JGE 0x1018:aeb5
1018:abb1  8a4edc           MOV CL,byte ptr [BP + -0x24]
1018:abb4  b80100           MOV AX,0x1
1018:abb7  d3e0             SHL AX,CL
1018:abb9  8946d6           MOV word ptr [BP + -0x2a],AX
1018:abbc  c746dc0000       MOV word ptr [BP + -0x24],0x0
1018:abc1  0bc0             OR AX,AX
1018:abc3  0f8ee902         JLE 0x1018:aeb0
1018:abc7  8bc6             MOV AX,SI
1018:abc9  8b5608           MOV DX,word ptr [BP + 0x8]
1018:abcc  051e07           ADD AX,0x71e
1018:abcf  8946d8           MOV word ptr [BP + -0x28],AX
1018:abd2  8956da           MOV word ptr [BP + -0x26],DX
1018:abd5  8d470e           LEA AX,[BX + 0xe]
1018:abd8  8946e0           MOV word ptr [BP + -0x20],AX
1018:abdb  8d842009         LEA AX,[SI + 0x920]
1018:abdf  8b7ee0           MOV DI,word ptr [BP + -0x20]
1018:abe2  8b4edc           MOV CX,word ptr [BP + -0x24]
LAB_1018_abe5:
1018:abe5  8e46e2           MOV ES,word ptr [BP + -0x1e]
1018:abe8  268a05           MOV AL,byte ptr ES:[DI]
1018:abeb  2ae4             SUB AH,AH
1018:abed  8946ec           MOV word ptr [BP + -0x14],AX
1018:abf0  8d5dff           LEA BX,[DI + -0x1]
1018:abf3  268a07           MOV AL,byte ptr ES:[BX]
1018:abf6  8946ea           MOV word ptr [BP + -0x16],AX
1018:abf9  8d5dfe           LEA BX,[DI + -0x2]
1018:abfc  268a07           MOV AL,byte ptr ES:[BX]
1018:abff  8946e8           MOV word ptr [BP + -0x18],AX
1018:ac02  66c746eeffffff7f MOV dword ptr [BP + -0x12],0x7fffffff
1018:ac0a  894ede           MOV word ptr [BP + -0x22],CX
1018:ac0d  c746f60100       MOV word ptr [BP + -0xa],0x1
1018:ac12  668b4606         MOV EAX,dword ptr [BP + 0x6]
1018:ac16  8b5608           MOV DX,word ptr [BP + 0x8]
1018:ac19  052009           ADD AX,0x920
1018:ac1c  668946fc         MOV dword ptr [BP + -0x4],EAX
1018:ac20  894edc           MOV word ptr [BP + -0x24],CX
1018:ac23  897ee0           MOV word ptr [BP + -0x20],DI
1018:ac26  8bf0             MOV SI,AX
1018:ac28  8b7ef6           MOV DI,word ptr [BP + -0xa]
1018:ac2b  8ec2             MOV ES,DX
LAB_1018_ac2d:
1018:ac2d  8b46ec           MOV AX,word ptr [BP + -0x14]
1018:ac30  8d9c00fe         LEA BX,[SI + 0xfe00]
1018:ac34  262b07           SUB AX,word ptr ES:[BX]
1018:ac37  99               CWD
1018:ac38  52               PUSH DX
1018:ac39  50               PUSH AX
1018:ac3a  52               PUSH DX
1018:ac3b  50               PUSH AX
1018:ac3c  6658             POP EAX
1018:ac3e  6659             POP ECX
1018:ac40  66f7e9           IMUL ECX
1018:ac43  668bd0           MOV EDX,EAX
1018:ac46  66c1ea10         SHR EDX,0x10
1018:ac4a  8bc8             MOV CX,AX
1018:ac4c  8b46ea           MOV AX,word ptr [BP + -0x16]
1018:ac4f  262b04           SUB AX,word ptr ES:[SI]
1018:ac52  8bda             MOV BX,DX
1018:ac54  99               CWD
1018:ac55  52               PUSH DX
1018:ac56  50               PUSH AX
1018:ac57  52               PUSH DX
1018:ac58  50               PUSH AX
1018:ac59  898ed0fe         MOV word ptr [BP + 0xfed0],CX
1018:ac5d  899ed2fe         MOV word ptr [BP + 0xfed2],BX
1018:ac61  6658             POP EAX
1018:ac63  6659             POP ECX
1018:ac65  66f7e9           IMUL ECX
1018:ac68  668bd0           MOV EDX,EAX
1018:ac6b  66c1ea10         SHR EDX,0x10
1018:ac6f  8bc8             MOV CX,AX
1018:ac71  8b46e8           MOV AX,word ptr [BP + -0x18]
1018:ac74  262b840002       SUB AX,word ptr ES:[SI + 0x200]
1018:ac79  8bda             MOV BX,DX
1018:ac7b  99               CWD
1018:ac7c  52               PUSH DX
1018:ac7d  50               PUSH AX
1018:ac7e  52               PUSH DX
1018:ac7f  50               PUSH AX
1018:ac80  898eccfe         MOV word ptr [BP + 0xfecc],CX
1018:ac84  899ecefe         MOV word ptr [BP + 0xfece],BX
1018:ac88  6658             POP EAX
1018:ac8a  6659             POP ECX
1018:ac8c  66f7e9           IMUL ECX
1018:ac8f  668bd0           MOV EDX,EAX
1018:ac92  66c1ea10         SHR EDX,0x10
1018:ac96  8b8eccfe         MOV CX,word ptr [BP + 0xfecc]
1018:ac9a  8b9ecefe         MOV BX,word ptr [BP + 0xfece]
1018:ac9e  03c9             ADD CX,CX
1018:aca0  13db             ADC BX,BX
1018:aca2  038ed0fe         ADD CX,word ptr [BP + 0xfed0]
1018:aca6  139ed2fe         ADC BX,word ptr [BP + 0xfed2]
1018:acaa  03c9             ADD CX,CX
1018:acac  13db             ADC BX,BX
1018:acae  03c1             ADD AX,CX
1018:acb0  13d3             ADC DX,BX
1018:acb2  8946f2           MOV word ptr [BP + -0xe],AX
1018:acb5  8956f4           MOV word ptr [BP + -0xc],DX
1018:acb8  8946f8           MOV word ptr [BP + -0x8],AX
1018:acbb  8956fa           MOV word ptr [BP + -0x6],DX
1018:acbe  3b56f0           CMP DX,word ptr [BP + -0x10]
1018:acc1  7f12             JG 0x1018:acd5
1018:acc3  7c05             JL 0x1018:acca
1018:acc5  3b46ee           CMP AX,word ptr [BP + -0x12]
1018:acc8  730b             JNC 0x1018:acd5
LAB_1018_acca:
1018:acca  668b46f8         MOV EAX,dword ptr [BP + -0x8]
1018:acce  668946ee         MOV dword ptr [BP + -0x12],EAX
1018:acd2  897ede           MOV word ptr [BP + -0x22],DI
LAB_1018_acd5:
1018:acd5  83c602           ADD SI,0x2
1018:acd8  47               INC DI
1018:acd9  81fff500         CMP DI,0xf5
1018:acdd  0f8e4cff         JLE 0x1018:ac2d
1018:ace1  8b4edc           MOV CX,word ptr [BP + -0x24]
1018:ace4  8a46de           MOV AL,byte ptr [BP + -0x22]
1018:ace7  8bf1             MOV SI,CX
1018:ace9  8882d6fe         MOV byte ptr [BP + SI + 0xfed6],AL
1018:aced  c476d8           LES SI,[BP + -0x28]
1018:acf0  c57ee0           LDS DI,[BP + -0x20]
1018:acf3  268a04           MOV AL,byte ptr ES:[SI]
1018:acf6  8805             MOV byte ptr [DI],AL
1018:acf8  268a840002       MOV AL,byte ptr ES:[SI + 0x200]
1018:acfd  8d5dff           LEA BX,[DI + -0x1]
1018:ad00  8807             MOV byte ptr [BX],AL
1018:ad02  268a840004       MOV AL,byte ptr ES:[SI + 0x400]
1018:ad07  8d5dfe           LEA BX,[DI + -0x2]
1018:ad0a  83c602           ADD SI,0x2
1018:ad0d  8807             MOV byte ptr [BX],AL
1018:ad0f  83c703           ADD DI,0x3
1018:ad12  8976d8           MOV word ptr [BP + -0x28],SI
1018:ad15  41               INC CX
1018:ad16  3b4ed6           CMP CX,word ptr [BP + -0x2a]
1018:ad19  7c05             JL 0x1018:ad20
LAB_1018_ad1b:
1018:ad1b  16               PUSH SS
1018:ad1c  1f               POP DS
1018:ad1d  e99001           JMP 0x1018:aeb0
LAB_1018_ad20:
1018:ad20  16               PUSH SS
1018:ad21  1f               POP DS
1018:ad22  e9c0fe           JMP 0x1018:abe5
LAB_1018_ad26:
1018:ad26  c45ef8           LES BX,[BP + -0x8]
1018:ad29  268b5f20         MOV BX,word ptr ES:[BX + 0x20]
1018:ad2d  0bdb             OR BX,BX
1018:ad2f  7513             JNZ 0x1018:ad44
1018:ad31  8b76f8           MOV SI,word ptr [BP + -0x8]
1018:ad34  268b740e         MOV SI,word ptr ES:[SI + 0xe]
1018:ad38  83fe18           CMP SI,0x18
1018:ad3b  7d07             JGE 0x1018:ad44
1018:ad3d  bb0100           MOV BX,0x1
1018:ad40  8bce             MOV CX,SI
1018:ad42  d3e3             SHL BX,CL
LAB_1018_ad44:
1018:ad44  81fb0001         CMP BX,0x100
1018:ad48  0f8f6901         JG 0x1018:aeb5
1018:ad4c  33c9             XOR CX,CX
1018:ad4e  0bdb             OR BX,BX
1018:ad50  0f8e5c01         JLE 0x1018:aeb0
1018:ad54  895ed6           MOV word ptr [BP + -0x2a],BX
1018:ad57  668b4606         MOV EAX,dword ptr [BP + 0x6]
1018:ad5b  051e07           ADD AX,0x71e
1018:ad5e  668946d8         MOV dword ptr [BP + -0x28],EAX
1018:ad62  668b46e0         MOV EAX,dword ptr [BP + -0x20]
1018:ad66  052a00           ADD AX,0x2a
1018:ad69  668946e4         MOV dword ptr [BP + -0x1c],EAX
1018:ad6d  8b4606           MOV AX,word ptr [BP + 0x6]
1018:ad70  052009           ADD AX,0x920
1018:ad73  8b7ee4           MOV DI,word ptr [BP + -0x1c]
LAB_1018_ad76:
1018:ad76  8e46e6           MOV ES,word ptr [BP + -0x1a]
1018:ad79  268a05           MOV AL,byte ptr ES:[DI]
1018:ad7c  2ae4             SUB AH,AH
1018:ad7e  8946ec           MOV word ptr [BP + -0x14],AX
1018:ad81  8d5dff           LEA BX,[DI + -0x1]
1018:ad84  268a07           MOV AL,byte ptr ES:[BX]
1018:ad87  8946ea           MOV word ptr [BP + -0x16],AX
1018:ad8a  8d5dfe           LEA BX,[DI + -0x2]
1018:ad8d  268a07           MOV AL,byte ptr ES:[BX]
1018:ad90  8946e8           MOV word ptr [BP + -0x18],AX
1018:ad93  66c746eeffffff7f MOV dword ptr [BP + -0x12],0x7fffffff
1018:ad9b  894ede           MOV word ptr [BP + -0x22],CX
1018:ad9e  be0100           MOV SI,0x1
1018:ada1  668b4606         MOV EAX,dword ptr [BP + 0x6]
1018:ada5  052009           ADD AX,0x920
1018:ada8  668946fc         MOV dword ptr [BP + -0x4],EAX
1018:adac  894edc           MOV word ptr [BP + -0x24],CX
1018:adaf  897ee4           MOV word ptr [BP + -0x1c],DI
1018:adb2  8976f6           MOV word ptr [BP + -0xa],SI
1018:adb5  c476fc           LES SI,[BP + -0x4]
1018:adb8  8b7ef6           MOV DI,word ptr [BP + -0xa]
LAB_1018_adbb:
1018:adbb  8b46ec           MOV AX,word ptr [BP + -0x14]
1018:adbe  8d9c00fe         LEA BX,[SI + 0xfe00]
1018:adc2  262b07           SUB AX,word ptr ES:[BX]
1018:adc5  99               CWD
1018:adc6  52               PUSH DX
1018:adc7  50               PUSH AX
1018:adc8  52               PUSH DX
1018:adc9  50               PUSH AX
1018:adca  6658             POP EAX
1018:adcc  6659             POP ECX
1018:adce  66f7e9           IMUL ECX
1018:add1  668bd0           MOV EDX,EAX
1018:add4  66c1ea10         SHR EDX,0x10
1018:add8  8bc8             MOV CX,AX
1018:adda  8b46ea           MOV AX,word ptr [BP + -0x16]
1018:addd  262b04           SUB AX,word ptr ES:[SI]
1018:ade0  8bda             MOV BX,DX
1018:ade2  99               CWD
1018:ade3  52               PUSH DX
1018:ade4  50               PUSH AX
1018:ade5  52               PUSH DX
1018:ade6  50               PUSH AX
1018:ade7  898ec8fe         MOV word ptr [BP + 0xfec8],CX
1018:adeb  899ecafe         MOV word ptr [BP + 0xfeca],BX
1018:adef  6658             POP EAX
1018:adf1  6659             POP ECX
1018:adf3  66f7e9           IMUL ECX
1018:adf6  668bd0           MOV EDX,EAX
1018:adf9  66c1ea10         SHR EDX,0x10
1018:adfd  8bc8             MOV CX,AX
1018:adff  8b46e8           MOV AX,word ptr [BP + -0x18]
1018:ae02  262b840002       SUB AX,word ptr ES:[SI + 0x200]
1018:ae07  8bda             MOV BX,DX
1018:ae09  99               CWD
1018:ae0a  52               PUSH DX
1018:ae0b  50               PUSH AX
1018:ae0c  52               PUSH DX
1018:ae0d  50               PUSH AX
1018:ae0e  898ec4fe         MOV word ptr [BP + 0xfec4],CX
1018:ae12  899ec6fe         MOV word ptr [BP + 0xfec6],BX
1018:ae16  6658             POP EAX
1018:ae18  6659             POP ECX
1018:ae1a  66f7e9           IMUL ECX
1018:ae1d  668bd0           MOV EDX,EAX
1018:ae20  66c1ea10         SHR EDX,0x10
1018:ae24  8b8ec4fe         MOV CX,word ptr [BP + 0xfec4]
1018:ae28  8b9ec6fe         MOV BX,word ptr [BP + 0xfec6]
1018:ae2c  03c9             ADD CX,CX
1018:ae2e  13db             ADC BX,BX
1018:ae30  038ec8fe         ADD CX,word ptr [BP + 0xfec8]
1018:ae34  139ecafe         ADC BX,word ptr [BP + 0xfeca]
1018:ae38  03c9             ADD CX,CX
1018:ae3a  13db             ADC BX,BX
1018:ae3c  03c1             ADD AX,CX
1018:ae3e  13d3             ADC DX,BX
1018:ae40  8946f2           MOV word ptr [BP + -0xe],AX
1018:ae43  8956f4           MOV word ptr [BP + -0xc],DX
1018:ae46  8946f8           MOV word ptr [BP + -0x8],AX
1018:ae49  8956fa           MOV word ptr [BP + -0x6],DX
1018:ae4c  3b56f0           CMP DX,word ptr [BP + -0x10]
1018:ae4f  7f12             JG 0x1018:ae63
1018:ae51  7c05             JL 0x1018:ae58
1018:ae53  3b46ee           CMP AX,word ptr [BP + -0x12]
1018:ae56  730b             JNC 0x1018:ae63
LAB_1018_ae58:
1018:ae58  668b46f8         MOV EAX,dword ptr [BP + -0x8]
1018:ae5c  668946ee         MOV dword ptr [BP + -0x12],EAX
1018:ae60  897ede           MOV word ptr [BP + -0x22],DI
LAB_1018_ae63:
1018:ae63  83c602           ADD SI,0x2
1018:ae66  47               INC DI
1018:ae67  81fff500         CMP DI,0xf5
1018:ae6b  0f8e4cff         JLE 0x1018:adbb
1018:ae6f  8b4edc           MOV CX,word ptr [BP + -0x24]
1018:ae72  8a46de           MOV AL,byte ptr [BP + -0x22]
1018:ae75  8bf1             MOV SI,CX
1018:ae77  8882d6fe         MOV byte ptr [BP + SI + 0xfed6],AL
1018:ae7b  c476d8           LES SI,[BP + -0x28]
1018:ae7e  c57ee4           LDS DI,[BP + -0x1c]
1018:ae81  268a04           MOV AL,byte ptr ES:[SI]
1018:ae84  8805             MOV byte ptr [DI],AL
1018:ae86  268a840002       MOV AL,byte ptr ES:[SI + 0x200]
1018:ae8b  8d5dff           LEA BX,[DI + -0x1]
1018:ae8e  8807             MOV byte ptr [BX],AL
1018:ae90  268a840004       MOV AL,byte ptr ES:[SI + 0x400]
1018:ae95  8d5dfe           LEA BX,[DI + -0x2]
1018:ae98  83c602           ADD SI,0x2
1018:ae9b  8807             MOV byte ptr [BX],AL
1018:ae9d  83c704           ADD DI,0x4
1018:aea0  8976d8           MOV word ptr [BP + -0x28],SI
1018:aea3  41               INC CX
1018:aea4  3b4ed6           CMP CX,word ptr [BP + -0x2a]
1018:aea7  0f8d70fe         JGE 0x1018:ad1b
1018:aeab  16               PUSH SS
1018:aeac  1f               POP DS
1018:aead  e9c6fe           JMP 0x1018:ad76
LAB_1018_aeb0:
1018:aeb0  c746f00100       MOV word ptr [BP + -0x10],0x1
LAB_1018_aeb5:
1018:aeb5  c45e06           LES BX,[BP + 0x6]
1018:aeb8  81c3684b         ADD BX,0x4b68
1018:aebc  8bb6d4fe         MOV SI,word ptr [BP + 0xfed4]
1018:aec0  66268b00         MOV EAX,dword ptr ES:[BX + SI]
1018:aec4  668946fc         MOV dword ptr [BP + -0x4],EAX
1018:aec8  8b5e06           MOV BX,word ptr [BP + 0x6]
1018:aecb  81c31851         ADD BX,0x5118
1018:aecf  8b760a           MOV SI,word ptr [BP + 0xa]
1018:aed2  03f6             ADD SI,SI
1018:aed4  268b00           MOV AX,word ptr ES:[BX + SI]
1018:aed7  99               CWD
1018:aed8  8bc8             MOV CX,AX
1018:aeda  8bda             MOV BX,DX
1018:aedc  050300           ADD AX,0x3
1018:aedf  83d200           ADC DX,0x0
1018:aee2  24fc             AND AL,0xfc
1018:aee4  2bc1             SUB AX,CX
1018:aee6  1bd3             SBB DX,BX
1018:aee8  8946f8           MOV word ptr [BP + -0x8],AX
1018:aeeb  8956fa           MOV word ptr [BP + -0x6],DX
1018:aeee  894ef4           MOV word ptr [BP + -0xc],CX
1018:aef1  8b5e06           MOV BX,word ptr [BP + 0x6]
1018:aef4  81c3e851         ADD BX,0x51e8
1018:aef8  03de             ADD BX,SI
1018:aefa  268b1f           MOV BX,word ptr ES:[BX]
1018:aefd  c746ec0000       MOV word ptr [BP + -0x14],0x0
1018:af02  0bdb             OR BX,BX
1018:af04  7e4c             JLE 0x1018:af52
1018:af06  895ef2           MOV word ptr [BP + -0xe],BX
1018:af09  895eee           MOV word ptr [BP + -0x12],BX
LAB_1018_af0c:
1018:af0c  c746f60000       MOV word ptr [BP + -0xa],0x0
1018:af11  837ef400         CMP word ptr [BP + -0xc],0x0
1018:af15  7e23             JLE 0x1018:af3a
1018:af17  8b76f4           MOV SI,word ptr [BP + -0xc]
LAB_1018_af1a:
1018:af1a  c45efc           LES BX,[BP + -0x4]
1018:af1d  2ae4             SUB AH,AH
1018:af1f  268a07           MOV AL,byte ptr ES:[BX]
1018:af22  8bf8             MOV DI,AX
1018:af24  8a83d6fe         MOV AL,byte ptr [BP + DI + 0xfed6]
1018:af28  268807           MOV byte ptr ES:[BX],AL
1018:af2b  8346fc01         ADD word ptr [BP + -0x4],0x1
1018:af2f  1bc0             SBB AX,AX
1018:af31  256c00           AND AX,0x6c
1018:af34  0146fe           ADD word ptr [BP + -0x2],AX
1018:af37  4e               DEC SI
1018:af38  75e0             JNZ 0x1018:af1a
LAB_1018_af3a:
1018:af3a  2bc0             SUB AX,AX
1018:af3c  8b4ef8           MOV CX,word ptr [BP + -0x8]
1018:af3f  014efc           ADD word ptr [BP + -0x4],CX
1018:af42  1346fa           ADC AX,word ptr [BP + -0x6]
1018:af45  b96800           MOV CX,0x68
1018:af48  d3e0             SHL AX,CL
1018:af4a  0146fe           ADD word ptr [BP + -0x2],AX
1018:af4d  ff4ef2           DEC word ptr [BP + -0xe]
1018:af50  75ba             JNZ 0x1018:af0c
LAB_1018_af52:
1018:af52  8b46f0           MOV AX,word ptr [BP + -0x10]
1018:af55  5e               POP SI
1018:af56  5f               POP DI
1018:af57  c9               LEAVE
1018:af58  ca0600           RETF 0x6

; ==== stage_CopyPalette ====
1018:b06a  c8060000         ENTER 0x6,0x0
1018:b06e  57               PUSH DI
1018:b06f  56               PUSH SI
1018:b070  8b7606           MOV SI,word ptr [BP + 0x6]
1018:b073  a13c0a           MOV AX,[0xa3c]
1018:b076  8e4608           MOV ES,word ptr [BP + 0x8]
1018:b079  263984d804       CMP word ptr ES:[SI + 0x4d8],AX
1018:b07e  741c             JZ 0x1018:b09c
1018:b080  268b84d804       MOV AX,word ptr ES:[SI + 0x4d8]
1018:b085  a33c0a           MOV [0xa3c],AX
1018:b088  268a84d804       MOV AL,byte ptr ES:[SI + 0x4d8]
1018:b08d  8846ff           MOV byte ptr [BP + -0x1],AL
1018:b090  b94001           MOV CX,0x140
1018:b093  bfb625           MOV DI,0x25b6
1018:b096  1e               PUSH DS
1018:b097  07               POP ES
1018:b098  8ae0             MOV AH,AL
1018:b09a  f3ab             STOSW.REP ES:DI
LAB_1018_b09c:
1018:b09c  8e4608           MOV ES,word ptr [BP + 0x8]
1018:b09f  66268b845204     MOV EAX,dword ptr ES:[SI + 0x452]
1018:b0a5  668946fc         MOV dword ptr [BP + -0x4],EAX
1018:b0a9  bfe001           MOV DI,0x1e0
1018:b0ac  8bf7             MOV SI,DI
LAB_1018_b0ae:
1018:b0ae  66ff76fc         PUSH dword ptr [BP + -0x4]
1018:b0b2  1e               PUSH DS
1018:b0b3  68b625           PUSH 0x25b6
1018:b0b6  666880020000     PUSH 0x280
1018:b0bc  9a9800f012       CALLF 0x12f0:0098
1018:b0c1  8146fc8002       ADD word ptr [BP + -0x4],0x280
1018:b0c6  1bc0             SBB AX,AX
1018:b0c8  256c00           AND AX,0x6c
1018:b0cb  0146fe           ADD word ptr [BP + -0x2],AX
1018:b0ce  4e               DEC SI
1018:b0cf  75dd             JNZ 0x1018:b0ae
1018:b0d1  b80100           MOV AX,0x1
1018:b0d4  5e               POP SI
1018:b0d5  5f               POP DI
1018:b0d6  c9               LEAVE
1018:b0d7  ca0400           RETF 0x4

; ==== stage_CopyRectToScreen ====
1018:b0da  c8200000         ENTER 0x20,0x0
1018:b0de  57               PUSH DI
1018:b0df  56               PUSH SI
1018:b0e0  8b7606           MOV SI,word ptr [BP + 0x6]
1018:b0e3  8b5e0a           MOV BX,word ptr [BP + 0xa]
1018:b0e6  8e4608           MOV ES,word ptr [BP + 0x8]
1018:b0e9  66268b845604     MOV EAX,dword ptr ES:[SI + 0x456]
1018:b0ef  668946e2         MOV dword ptr [BP + -0x1e],EAX
1018:b0f3  66c746fc80020000 MOV dword ptr [BP + -0x4],0x280
1018:b0fb  66c746f8e0010000 MOV dword ptr [BP + -0x8],0x1e0
1018:b103  8e460c           MOV ES,word ptr [BP + 0xc]
1018:b106  268b07           MOV AX,word ptr ES:[BX]
1018:b109  99               CWD
1018:b10a  8946f2           MOV word ptr [BP + -0xe],AX
1018:b10d  8956f4           MOV word ptr [BP + -0xc],DX
1018:b110  0bd2             OR DX,DX
1018:b112  7d08             JGE 0x1018:b11c
1018:b114  66c746f200000000 MOV dword ptr [BP + -0xe],0x0
LAB_1018_b11c:
1018:b11c  268b4704         MOV AX,word ptr ES:[BX + 0x4]
1018:b120  99               CWD
1018:b121  8946ee           MOV word ptr [BP + -0x12],AX
1018:b124  8956f0           MOV word ptr [BP + -0x10],DX
1018:b127  0bd2             OR DX,DX
1018:b129  7c0f             JL 0x1018:b13a
1018:b12b  7f05             JG 0x1018:b132
1018:b12d  3d8002           CMP AX,0x280
1018:b130  7608             JBE 0x1018:b13a
LAB_1018_b132:
1018:b132  66c746ee80020000 MOV dword ptr [BP + -0x12],0x280
LAB_1018_b13a:
1018:b13a  268b4706         MOV AX,word ptr ES:[BX + 0x6]
1018:b13e  99               CWD
1018:b13f  b9e001           MOV CX,0x1e0
1018:b142  33ff             XOR DI,DI
1018:b144  2bc8             SUB CX,AX
1018:b146  1bfa             SBB DI,DX
1018:b148  894eea           MOV word ptr [BP + -0x16],CX
1018:b14b  897eec           MOV word ptr [BP + -0x14],DI
1018:b14e  0bff             OR DI,DI
1018:b150  7d08             JGE 0x1018:b15a
1018:b152  66c746ea00000000 MOV dword ptr [BP + -0x16],0x0
LAB_1018_b15a:
1018:b15a  268b4702         MOV AX,word ptr ES:[BX + 0x2]
1018:b15e  99               CWD
1018:b15f  b9e001           MOV CX,0x1e0
1018:b162  33ff             XOR DI,DI
1018:b164  2bc8             SUB CX,AX
1018:b166  1bfa             SBB DI,DX
1018:b168  894ee6           MOV word ptr [BP + -0x1a],CX
1018:b16b  897ee8           MOV word ptr [BP + -0x18],DI
1018:b16e  0bff             OR DI,DI
1018:b170  7c10             JL 0x1018:b182
1018:b172  7f06             JG 0x1018:b17a
1018:b174  81f9e001         CMP CX,0x1e0
1018:b178  7608             JBE 0x1018:b182
LAB_1018_b17a:
1018:b17a  66c746e6e0010000 MOV dword ptr [BP + -0x1a],0x1e0
LAB_1018_b182:
1018:b182  668b46f2         MOV EAX,dword ptr [BP + -0xe]
1018:b186  663946ee         CMP dword ptr [BP + -0x12],EAX
1018:b18a  0f8ede00         JLE 0x1018:b26c
1018:b18e  668b46ea         MOV EAX,dword ptr [BP + -0x16]
1018:b192  8b56ec           MOV DX,word ptr [BP + -0x14]
1018:b195  663946e6         CMP dword ptr [BP + -0x1a],EAX
1018:b199  0f8ecf00         JLE 0x1018:b26c
1018:b19d  52               PUSH DX
1018:b19e  50               PUSH AX
1018:b19f  668b46e2         MOV EAX,dword ptr [BP + -0x1e]
1018:b1a3  6659             POP ECX
1018:b1a5  66f7e9           IMUL ECX
1018:b1a8  668bd0           MOV EDX,EAX
1018:b1ab  66c1ea10         SHR EDX,0x10
1018:b1af  8e4608           MOV ES,word ptr [BP + 0x8]
1018:b1b2  2603845204       ADD AX,word ptr ES:[SI + 0x452]
1018:b1b7  83d200           ADC DX,0x0
1018:b1ba  b96800           MOV CX,0x68
1018:b1bd  d3e2             SHL DX,CL
1018:b1bf  2603945404       ADD DX,word ptr ES:[SI + 0x454]
1018:b1c4  8bc8             MOV CX,AX
1018:b1c6  8bda             MOV BX,DX
1018:b1c8  8b46f2           MOV AX,word ptr [BP + -0xe]
1018:b1cb  8b56f4           MOV DX,word ptr [BP + -0xc]
1018:b1ce  03c1             ADD AX,CX
1018:b1d0  83d200           ADC DX,0x0
1018:b1d3  b96800           MOV CX,0x68
1018:b1d6  d3e2             SHL DX,CL
1018:b1d8  03d3             ADD DX,BX
1018:b1da  8946fc           MOV word ptr [BP + -0x4],AX
1018:b1dd  8956fe           MOV word ptr [BP + -0x2],DX
1018:b1e0  668b46e2         MOV EAX,dword ptr [BP + -0x1e]
1018:b1e4  662b46ee         SUB EAX,dword ptr [BP + -0x12]
1018:b1e8  660346f2         ADD EAX,dword ptr [BP + -0xe]
1018:b1ec  668946f8         MOV dword ptr [BP + -0x8],EAX
1018:b1f0  8b46ee           MOV AX,word ptr [BP + -0x12]
1018:b1f3  2b46f2           SUB AX,word ptr [BP + -0xe]
1018:b1f6  8946f6           MOV word ptr [BP + -0xa],AX
1018:b1f9  8b46e6           MOV AX,word ptr [BP + -0x1a]
1018:b1fc  2b46ea           SUB AX,word ptr [BP + -0x16]
1018:b1ff  8946e0           MOV word ptr [BP + -0x20],AX
1018:b202  a13c0a           MOV AX,[0xa3c]
1018:b205  263984d804       CMP word ptr ES:[SI + 0x4d8],AX
1018:b20a  7419             JZ 0x1018:b225
1018:b20c  268b84d804       MOV AX,word ptr ES:[SI + 0x4d8]
1018:b211  a33c0a           MOV [0xa3c],AX
1018:b214  268a84d804       MOV AL,byte ptr ES:[SI + 0x4d8]
1018:b219  b94001           MOV CX,0x140
1018:b21c  bfb625           MOV DI,0x25b6
1018:b21f  1e               PUSH DS
1018:b220  07               POP ES
1018:b221  8ae0             MOV AH,AL
1018:b223  f3ab             STOSW.REP ES:DI
LAB_1018_b225:
1018:b225  660fbf46f6       MOVSX EAX,word ptr [BP + -0xa]
1018:b22a  660146f8         ADD dword ptr [BP + -0x8],EAX
1018:b22e  837ee000         CMP word ptr [BP + -0x20],0x0
1018:b232  7e2e             JLE 0x1018:b262
1018:b234  8b76e0           MOV SI,word ptr [BP + -0x20]
1018:b237  8bf8             MOV DI,AX
LAB_1018_b239:
1018:b239  66ff76fc         PUSH dword ptr [BP + -0x4]
1018:b23d  1e               PUSH DS
1018:b23e  68b625           PUSH 0x25b6
1018:b241  660fbfc7         MOVSX EAX,DI
1018:b245  6650             PUSH EAX
1018:b247  9a9800f012       CALLF 0x12f0:0098
1018:b24c  2bc0             SUB AX,AX
1018:b24e  8b4ef8           MOV CX,word ptr [BP + -0x8]
1018:b251  014efc           ADD word ptr [BP + -0x4],CX
1018:b254  1346fa           ADC AX,word ptr [BP + -0x6]
1018:b257  b96800           MOV CX,0x68
1018:b25a  d3e0             SHL AX,CL
1018:b25c  0146fe           ADD word ptr [BP + -0x2],AX
1018:b25f  4e               DEC SI
1018:b260  75d7             JNZ 0x1018:b239
LAB_1018_b262:
1018:b262  b80100           MOV AX,0x1
1018:b265  5e               POP SI
1018:b266  5f               POP DI
1018:b267  c9               LEAVE
1018:b268  ca0800           RETF 0x8
LAB_1018_b26c:
1018:b26c  b8ffff           MOV AX,0xffff
1018:b26f  5e               POP SI
1018:b270  5f               POP DI
1018:b271  c9               LEAVE
1018:b272  ca0800           RETF 0x8

; ==== blit_RawOpaque ====
1018:b276  c8260000         ENTER 0x26,0x0
1018:b27a  57               PUSH DI
1018:b27b  56               PUSH SI
1018:b27c  c47e06           LES DI,[BP + 0x6]
1018:b27f  8b5e0e           MOV BX,word ptr [BP + 0xe]
1018:b282  8bc3             MOV AX,BX
1018:b284  c1e002           SHL AX,0x2
1018:b287  8946de           MOV word ptr [BP + -0x22],AX
1018:b28a  8db5684b         LEA SI,[DI + 0x4b68]
1018:b28e  03f0             ADD SI,AX
1018:b290  6626833c00       CMP dword ptr ES:[SI],0x0
1018:b295  0f84ad05         JZ 0x1018:b846
1018:b299  8db5e86b         LEA SI,[DI + 0x6be8]
1018:b29d  0376de           ADD SI,word ptr [BP + -0x22]
1018:b2a0  6626833c00       CMP dword ptr ES:[SI],0x0
1018:b2a5  0f8e9d05         JLE 0x1018:b846
1018:b2a9  c746fe8002       MOV word ptr [BP + -0x2],0x280
1018:b2ae  c746fce001       MOV word ptr [BP + -0x4],0x1e0
1018:b2b3  66268b855604     MOV EAX,dword ptr ES:[DI + 0x456]
1018:b2b9  668946ee         MOV dword ptr [BP + -0x12],EAX
1018:b2bd  8b4e0a           MOV CX,word ptr [BP + 0xa]
1018:b2c0  8bd9             MOV BX,CX
1018:b2c2  8e460c           MOV ES,word ptr [BP + 0xc]
1018:b2c5  268b1f           MOV BX,word ptr ES:[BX]
1018:b2c8  0bdb             OR BX,BX
1018:b2ca  7d02             JGE 0x1018:b2ce
1018:b2cc  33db             XOR BX,BX
LAB_1018_b2ce:
1018:b2ce  8bf1             MOV SI,CX
1018:b2d0  268b4404         MOV AX,word ptr ES:[SI + 0x4]
1018:b2d4  8946fe           MOV word ptr [BP + -0x2],AX
1018:b2d7  3d8002           CMP AX,0x280
1018:b2da  7e05             JLE 0x1018:b2e1
1018:b2dc  c746fe8002       MOV word ptr [BP + -0x2],0x280
LAB_1018_b2e1:
1018:b2e1  268b4402         MOV AX,word ptr ES:[SI + 0x2]
1018:b2e5  8946fc           MOV word ptr [BP + -0x4],AX
1018:b2e8  0bc0             OR AX,AX
1018:b2ea  7d05             JGE 0x1018:b2f1
1018:b2ec  c746fc0000       MOV word ptr [BP + -0x4],0x0
LAB_1018_b2f1:
1018:b2f1  268b4406         MOV AX,word ptr ES:[SI + 0x6]
1018:b2f5  8946fa           MOV word ptr [BP + -0x6],AX
1018:b2f8  3de001           CMP AX,0x1e0
1018:b2fb  7f05             JG 0x1018:b302
1018:b2fd  8bc8             MOV CX,AX
1018:b2ff  eb04             JMP 0x1018:b305
LAB_1018_b302:
1018:b302  b9e001           MOV CX,0x1e0
LAB_1018_b305:
1018:b305  8bf7             MOV SI,DI
1018:b307  8e4608           MOV ES,word ptr [BP + 0x8]
1018:b30a  8b460e           MOV AX,word ptr [BP + 0xe]
1018:b30d  c1e003           SHL AX,0x3
1018:b310  03f0             ADD SI,AX
1018:b312  8976da           MOV word ptr [BP + -0x26],SI
1018:b315  8c46dc           MOV word ptr [BP + -0x24],ES
1018:b318  268b84a875       MOV AX,word ptr ES:[SI + 0x75a8]
1018:b31d  8946e0           MOV word ptr [BP + -0x20],AX
1018:b320  8946e2           MOV word ptr [BP + -0x1e],AX
1018:b323  3bc3             CMP AX,BX
1018:b325  7d03             JGE 0x1018:b32a
1018:b327  895ee2           MOV word ptr [BP + -0x1e],BX
LAB_1018_b32a:
1018:b32a  c45eda           LES BX,[BP + -0x26]
1018:b32d  268b87ac75       MOV AX,word ptr ES:[BX + 0x75ac]
1018:b332  8946e6           MOV word ptr [BP + -0x1a],AX
1018:b335  3b46fe           CMP AX,word ptr [BP + -0x2]
1018:b338  7e06             JLE 0x1018:b340
1018:b33a  8b46fe           MOV AX,word ptr [BP + -0x2]
1018:b33d  8946e6           MOV word ptr [BP + -0x1a],AX
LAB_1018_b340:
1018:b340  b8e001           MOV AX,0x1e0
1018:b343  262b87ae75       SUB AX,word ptr ES:[BX + 0x75ae]
1018:b348  8946f6           MOV word ptr [BP + -0xa],AX
1018:b34b  8bf0             MOV SI,AX
1018:b34d  bae001           MOV DX,0x1e0
1018:b350  2bd1             SUB DX,CX
1018:b352  3bc2             CMP AX,DX
1018:b354  7d07             JGE 0x1018:b35d
1018:b356  b8e001           MOV AX,0x1e0
1018:b359  2bc1             SUB AX,CX
1018:b35b  8bf0             MOV SI,AX
LAB_1018_b35d:
1018:b35d  b8e001           MOV AX,0x1e0
1018:b360  262b87aa75       SUB AX,word ptr ES:[BX + 0x75aa]
1018:b365  8946fe           MOV word ptr [BP + -0x2],AX
1018:b368  8946e4           MOV word ptr [BP + -0x1c],AX
1018:b36b  b9e001           MOV CX,0x1e0
1018:b36e  2b4efc           SUB CX,word ptr [BP + -0x4]
1018:b371  3bc1             CMP AX,CX
1018:b373  7e09             JLE 0x1018:b37e
1018:b375  b8e001           MOV AX,0x1e0
1018:b378  2b46fc           SUB AX,word ptr [BP + -0x4]
1018:b37b  8946e4           MOV word ptr [BP + -0x1c],AX
LAB_1018_b37e:
1018:b37e  8b46e2           MOV AX,word ptr [BP + -0x1e]
1018:b381  3946e6           CMP word ptr [BP + -0x1a],AX
1018:b384  0f8ebe04         JLE 0x1018:b846
1018:b388  3976e4           CMP word ptr [BP + -0x1c],SI
1018:b38b  0f8eb704         JLE 0x1018:b846
1018:b38f  c746fc0100       MOV word ptr [BP + -0x4],0x1
1018:b394  660fbfc6         MOVSX EAX,SI
1018:b398  6650             PUSH EAX
1018:b39a  668b46ee         MOV EAX,dword ptr [BP + -0x12]
1018:b39e  6659             POP ECX
1018:b3a0  66f7e9           IMUL ECX
1018:b3a3  668bd0           MOV EDX,EAX
1018:b3a6  66c1ea10         SHR EDX,0x10
1018:b3aa  8bc8             MOV CX,AX
1018:b3ac  8b46e2           MOV AX,word ptr [BP + -0x1e]
1018:b3af  8bda             MOV BX,DX
1018:b3b1  99               CWD
1018:b3b2  03c1             ADD AX,CX
1018:b3b4  13d3             ADC DX,BX
1018:b3b6  8e4608           MOV ES,word ptr [BP + 0x8]
1018:b3b9  2603855204       ADD AX,word ptr ES:[DI + 0x452]
1018:b3be  83d200           ADC DX,0x0
1018:b3c1  b96800           MOV CX,0x68
1018:b3c4  d3e2             SHL DX,CL
1018:b3c6  2603955404       ADD DX,word ptr ES:[DI + 0x454]
1018:b3cb  8946f2           MOV word ptr [BP + -0xe],AX
1018:b3ce  8956f4           MOV word ptr [BP + -0xc],DX
1018:b3d1  8b460e           MOV AX,word ptr [BP + 0xe]
1018:b3d4  03c0             ADD AX,AX
1018:b3d6  8d9da84e         LEA BX,[DI + 0x4ea8]
1018:b3da  03d8             ADD BX,AX
1018:b3dc  26f60720         TEST byte ptr ES:[BX],0x20
1018:b3e0  7405             JZ 0x1018:b3e7
1018:b3e2  c746fc0000       MOV word ptr [BP + -0x4],0x0
LAB_1018_b3e7:
1018:b3e7  837efc00         CMP word ptr [BP + -0x4],0x0
1018:b3eb  7450             JZ 0x1018:b43d
1018:b3ed  66ff76ee         PUSH dword ptr [BP + -0x12]
1018:b3f1  8b46e4           MOV AX,word ptr [BP + -0x1c]
1018:b3f4  2bc6             SUB AX,SI
1018:b3f6  48               DEC AX
1018:b3f7  99               CWD
1018:b3f8  52               PUSH DX
1018:b3f9  50               PUSH AX
1018:b3fa  6658             POP EAX
1018:b3fc  6659             POP ECX
1018:b3fe  66f7e9           IMUL ECX
1018:b401  668bd0           MOV EDX,EAX
1018:b404  66c1ea10         SHR EDX,0x10
1018:b408  2bdb             SUB BX,BX
1018:b40a  8bc8             MOV CX,AX
1018:b40c  014ef2           ADD word ptr [BP + -0xe],CX
1018:b40f  13da             ADC BX,DX
1018:b411  b96800           MOV CX,0x68
1018:b414  d3e3             SHL BX,CL
1018:b416  015ef4           ADD word ptr [BP + -0xc],BX
1018:b419  f75eee           NEG word ptr [BP + -0x12]
1018:b41c  8356f000         ADC word ptr [BP + -0x10],0x0
1018:b420  f75ef0           NEG word ptr [BP + -0x10]
1018:b423  8b46fe           MOV AX,word ptr [BP + -0x2]
1018:b426  2b46e4           SUB AX,word ptr [BP + -0x1c]
1018:b429  8946e8           MOV word ptr [BP + -0x18],AX
1018:b42c  8b46fe           MOV AX,word ptr [BP + -0x2]
1018:b42f  2bc6             SUB AX,SI
1018:b431  0346f6           ADD AX,word ptr [BP + -0xa]
1018:b434  8946e4           MOV word ptr [BP + -0x1c],AX
1018:b437  8b76f6           MOV SI,word ptr [BP + -0xa]
1018:b43a  0376e8           ADD SI,word ptr [BP + -0x18]
LAB_1018_b43d:
1018:b43d  8bdf             MOV BX,DI
1018:b43f  8e4608           MOV ES,word ptr [BP + 0x8]
1018:b442  81c3684b         ADD BX,0x4b68
1018:b446  035ede           ADD BX,word ptr [BP + -0x22]
1018:b449  66268b07         MOV EAX,dword ptr ES:[BX]
1018:b44d  668946fc         MOV dword ptr [BP + -0x4],EAX
1018:b451  32c0             XOR AL,AL
1018:b453  8846fa           MOV byte ptr [BP + -0x6],AL
1018:b456  8846fb           MOV byte ptr [BP + -0x5],AL
1018:b459  8846ec           MOV byte ptr [BP + -0x14],AL
1018:b45c  8846ed           MOV byte ptr [BP + -0x13],AL
1018:b45f  8b46f6           MOV AX,word ptr [BP + -0xa]
1018:b462  8946e8           MOV word ptr [BP + -0x18],AX
1018:b465  3bc6             CMP AX,SI
1018:b467  0f8daf00         JGE 0x1018:b51a
1018:b46b  8bf8             MOV DI,AX
1018:b46d  8976f8           MOV word ptr [BP + -0x8],SI
LAB_1018_b470:
1018:b470  807eec00         CMP byte ptr [BP + -0x14],0x0
1018:b474  7408             JZ 0x1018:b47e
1018:b476  fe4eec           DEC byte ptr [BP + -0x14]
LAB_1018_b479:
1018:b479  47               INC DI
1018:b47a  e99400           JMP 0x1018:b511
LAB_1018_b47e:
1018:b47e  c45efc           LES BX,[BP + -0x4]
1018:b481  8346fc01         ADD word ptr [BP + -0x4],0x1
1018:b485  7305             JNC 0x1018:b48c
1018:b487  8146fe6c00       ADD word ptr [BP + -0x2],0x6c
LAB_1018_b48c:
1018:b48c  268a07           MOV AL,byte ptr ES:[BX]
1018:b48f  8846fa           MOV byte ptr [BP + -0x6],AL
1018:b492  c45efc           LES BX,[BP + -0x4]
1018:b495  8346fc01         ADD word ptr [BP + -0x4],0x1
1018:b499  7305             JNC 0x1018:b4a0
1018:b49b  8146fe6c00       ADD word ptr [BP + -0x2],0x6c
LAB_1018_b4a0:
1018:b4a0  268a07           MOV AL,byte ptr ES:[BX]
1018:b4a3  8846ed           MOV byte ptr [BP + -0x13],AL
1018:b4a6  807efa00         CMP byte ptr [BP + -0x6],0x0
1018:b4aa  7565             JNZ 0x1018:b511
1018:b4ac  0ac0             OR AL,AL
1018:b4ae  74c9             JZ 0x1018:b479
1018:b4b0  3c01             CMP AL,0x1
1018:b4b2  0f844701         JZ 0x1018:b5fd
1018:b4b6  3c02             CMP AL,0x2
1018:b4b8  752c             JNZ 0x1018:b4e6
1018:b4ba  8346fc01         ADD word ptr [BP + -0x4],0x1
1018:b4be  1bc0             SBB AX,AX
1018:b4c0  256c00           AND AX,0x6c
1018:b4c3  0146fe           ADD word ptr [BP + -0x2],AX
1018:b4c6  c45efc           LES BX,[BP + -0x4]
1018:b4c9  268a07           MOV AL,byte ptr ES:[BX]
1018:b4cc  8846ec           MOV byte ptr [BP + -0x14],AL
1018:b4cf  8bc3             MOV AX,BX
1018:b4d1  8cc2             MOV DX,ES
1018:b4d3  050100           ADD AX,0x1
1018:b4d6  1bc9             SBB CX,CX
1018:b4d8  81e16c00         AND CX,0x6c
1018:b4dc  03d1             ADD DX,CX
1018:b4de  8946fc           MOV word ptr [BP + -0x4],AX
1018:b4e1  8956fe           MOV word ptr [BP + -0x2],DX
1018:b4e4  eb2b             JMP 0x1018:b511
LAB_1018_b4e6:
1018:b4e6  8a46ed           MOV AL,byte ptr [BP + -0x13]
1018:b4e9  2ae4             SUB AH,AH
1018:b4eb  2bd2             SUB DX,DX
1018:b4ed  2bdb             SUB BX,BX
1018:b4ef  8bc8             MOV CX,AX
1018:b4f1  014efc           ADD word ptr [BP + -0x4],CX
1018:b4f4  13da             ADC BX,DX
1018:b4f6  b96800           MOV CX,0x68
1018:b4f9  d3e3             SHL BX,CL
1018:b4fb  015efe           ADD word ptr [BP + -0x2],BX
1018:b4fe  8b46fc           MOV AX,word ptr [BP + -0x4]
1018:b501  a801             TEST AL,0x1
1018:b503  740c             JZ 0x1018:b511
1018:b505  8346fc01         ADD word ptr [BP + -0x4],0x1
1018:b509  1bc0             SBB AX,AX
1018:b50b  256c00           AND AX,0x6c
1018:b50e  0146fe           ADD word ptr [BP + -0x2],AX
LAB_1018_b511:
1018:b511  3bf7             CMP SI,DI
1018:b513  0f8f59ff         JG 0x1018:b470
1018:b517  897ee8           MOV word ptr [BP + -0x18],DI
LAB_1018_b51a:
1018:b51a  8b46e8           MOV AX,word ptr [BP + -0x18]
1018:b51d  3946e4           CMP word ptr [BP + -0x1c],AX
1018:b520  0f8ed900         JLE 0x1018:b5fd
LAB_1018_b524:
1018:b524  807eec00         CMP byte ptr [BP + -0x14],0x0
1018:b528  0f85ae00         JNZ 0x1018:b5da
1018:b52c  668b46f2         MOV EAX,dword ptr [BP + -0xe]
1018:b530  668946f6         MOV dword ptr [BP + -0xa],EAX
1018:b534  8b76e0           MOV SI,word ptr [BP + -0x20]
LAB_1018_b537:
1018:b537  3976e2           CMP word ptr [BP + -0x1e],SI
1018:b53a  0f8efc00         JLE 0x1018:b63a
1018:b53e  807efa00         CMP byte ptr [BP + -0x6],0x0
1018:b542  0f85d200         JNZ 0x1018:b618
LAB_1018_b546:
1018:b546  f646fc01         TEST byte ptr [BP + -0x4],0x1
1018:b54a  740c             JZ 0x1018:b558
1018:b54c  8346fc01         ADD word ptr [BP + -0x4],0x1
1018:b550  1bc0             SBB AX,AX
1018:b552  256c00           AND AX,0x6c
1018:b555  0146fe           ADD word ptr [BP + -0x2],AX
LAB_1018_b558:
1018:b558  c45efc           LES BX,[BP + -0x4]
1018:b55b  8346fc01         ADD word ptr [BP + -0x4],0x1
1018:b55f  7305             JNC 0x1018:b566
1018:b561  8146fe6c00       ADD word ptr [BP + -0x2],0x6c
LAB_1018_b566:
1018:b566  268a07           MOV AL,byte ptr ES:[BX]
1018:b569  8846fa           MOV byte ptr [BP + -0x6],AL
1018:b56c  c45efc           LES BX,[BP + -0x4]
1018:b56f  8346fc01         ADD word ptr [BP + -0x4],0x1
1018:b573  7305             JNC 0x1018:b57a
1018:b575  8146fe6c00       ADD word ptr [BP + -0x2],0x6c
LAB_1018_b57a:
1018:b57a  268a07           MOV AL,byte ptr ES:[BX]
1018:b57d  8846ed           MOV byte ptr [BP + -0x13],AL
1018:b580  807efa00         CMP byte ptr [BP + -0x6],0x0
1018:b584  7408             JZ 0x1018:b58e
1018:b586  c646fb01         MOV byte ptr [BP + -0x5],0x1
1018:b58a  e98300           JMP 0x1018:b610
LAB_1018_b58e:
1018:b58e  807eed00         CMP byte ptr [BP + -0x13],0x0
1018:b592  0f84a802         JZ 0x1018:b83e
1018:b596  807eed01         CMP byte ptr [BP + -0x13],0x1
1018:b59a  7461             JZ 0x1018:b5fd
1018:b59c  807eed02         CMP byte ptr [BP + -0x13],0x2
1018:b5a0  7564             JNZ 0x1018:b606
1018:b5a2  c646fb03         MOV byte ptr [BP + -0x5],0x3
1018:b5a6  c646ed00         MOV byte ptr [BP + -0x13],0x0
1018:b5aa  8346fc01         ADD word ptr [BP + -0x4],0x1
1018:b5ae  1bc0             SBB AX,AX
1018:b5b0  256c00           AND AX,0x6c
1018:b5b3  0146fe           ADD word ptr [BP + -0x2],AX
1018:b5b6  c45efc           LES BX,[BP + -0x4]
1018:b5b9  268a07           MOV AL,byte ptr ES:[BX]
1018:b5bc  8846ec           MOV byte ptr [BP + -0x14],AL
1018:b5bf  8bc3             MOV AX,BX
1018:b5c1  8cc2             MOV DX,ES
1018:b5c3  050100           ADD AX,0x1
1018:b5c6  1bc9             SBB CX,CX
1018:b5c8  81e16c00         AND CX,0x6c
1018:b5cc  03d1             ADD DX,CX
1018:b5ce  8946fc           MOV word ptr [BP + -0x4],AX
1018:b5d1  8956fe           MOV word ptr [BP + -0x2],DX
1018:b5d4  807eec00         CMP byte ptr [BP + -0x14],0x0
1018:b5d8  7436             JZ 0x1018:b610
LAB_1018_b5da:
1018:b5da  fe4eec           DEC byte ptr [BP + -0x14]
LAB_1018_b5dd:
1018:b5dd  2bc0             SUB AX,AX
1018:b5df  8b4eee           MOV CX,word ptr [BP + -0x12]
1018:b5e2  014ef2           ADD word ptr [BP + -0xe],CX
1018:b5e5  1346f0           ADC AX,word ptr [BP + -0x10]
1018:b5e8  b96800           MOV CX,0x68
1018:b5eb  d3e0             SHL AX,CL
1018:b5ed  0146f4           ADD word ptr [BP + -0xc],AX
1018:b5f0  8b46e4           MOV AX,word ptr [BP + -0x1c]
1018:b5f3  ff46e8           INC word ptr [BP + -0x18]
1018:b5f6  3946e8           CMP word ptr [BP + -0x18],AX
1018:b5f9  0f8c27ff         JL 0x1018:b524
LAB_1018_b5fd:
1018:b5fd  b80100           MOV AX,0x1
1018:b600  5e               POP SI
1018:b601  5f               POP DI
1018:b602  c9               LEAVE
1018:b603  ca0a00           RETF 0xa
LAB_1018_b606:
1018:b606  c646fb02         MOV byte ptr [BP + -0x5],0x2
1018:b60a  8a46ed           MOV AL,byte ptr [BP + -0x13]
1018:b60d  8846fa           MOV byte ptr [BP + -0x6],AL
LAB_1018_b610:
1018:b610  807efa00         CMP byte ptr [BP + -0x6],0x0
1018:b614  0f842eff         JZ 0x1018:b546
LAB_1018_b618:
1018:b618  807efb02         CMP byte ptr [BP + -0x5],0x2
1018:b61c  7514             JNZ 0x1018:b632
1018:b61e  c45efc           LES BX,[BP + -0x4]
1018:b621  8346fc01         ADD word ptr [BP + -0x4],0x1
1018:b625  7305             JNC 0x1018:b62c
1018:b627  8146fe6c00       ADD word ptr [BP + -0x2],0x6c
LAB_1018_b62c:
1018:b62c  268a07           MOV AL,byte ptr ES:[BX]
1018:b62f  8846ed           MOV byte ptr [BP + -0x13],AL
LAB_1018_b632:
1018:b632  fe4efa           DEC byte ptr [BP + -0x6]
1018:b635  46               INC SI
1018:b636  e9fefe           JMP 0x1018:b537
LAB_1018_b63a:
1018:b63a  3976e6           CMP word ptr [BP + -0x1a],SI
1018:b63d  0f8e2501         JLE 0x1018:b766
LAB_1018_b641:
1018:b641  807efa00         CMP byte ptr [BP + -0x6],0x0
1018:b645  0f85ab00         JNZ 0x1018:b6f4
LAB_1018_b649:
1018:b649  f646fc01         TEST byte ptr [BP + -0x4],0x1
1018:b64d  740c             JZ 0x1018:b65b
1018:b64f  8346fc01         ADD word ptr [BP + -0x4],0x1
1018:b653  1bc0             SBB AX,AX
1018:b655  256c00           AND AX,0x6c
1018:b658  0146fe           ADD word ptr [BP + -0x2],AX
LAB_1018_b65b:
1018:b65b  c45efc           LES BX,[BP + -0x4]
1018:b65e  8346fc01         ADD word ptr [BP + -0x4],0x1
1018:b662  7305             JNC 0x1018:b669
1018:b664  8146fe6c00       ADD word ptr [BP + -0x2],0x6c
LAB_1018_b669:
1018:b669  268a07           MOV AL,byte ptr ES:[BX]
1018:b66c  8846fa           MOV byte ptr [BP + -0x6],AL
1018:b66f  c45efc           LES BX,[BP + -0x4]
1018:b672  8346fc01         ADD word ptr [BP + -0x4],0x1
1018:b676  7305             JNC 0x1018:b67d
1018:b678  8146fe6c00       ADD word ptr [BP + -0x2],0x6c
LAB_1018_b67d:
1018:b67d  268a07           MOV AL,byte ptr ES:[BX]
1018:b680  8846ed           MOV byte ptr [BP + -0x13],AL
1018:b683  807efa00         CMP byte ptr [BP + -0x6],0x0
1018:b687  7407             JZ 0x1018:b690
1018:b689  c646fb01         MOV byte ptr [BP + -0x5],0x1
1018:b68d  eb5d             JMP 0x1018:b6ec
LAB_1018_b690:
1018:b690  807eed00         CMP byte ptr [BP + -0x13],0x0
1018:b694  0f84a601         JZ 0x1018:b83e
1018:b698  807eed01         CMP byte ptr [BP + -0x13],0x1
1018:b69c  0f845dff         JZ 0x1018:b5fd
1018:b6a0  807eed02         CMP byte ptr [BP + -0x13],0x2
1018:b6a4  753c             JNZ 0x1018:b6e2
1018:b6a6  c646fb03         MOV byte ptr [BP + -0x5],0x3
1018:b6aa  c646ed00         MOV byte ptr [BP + -0x13],0x0
1018:b6ae  8346fc01         ADD word ptr [BP + -0x4],0x1
1018:b6b2  1bc0             SBB AX,AX
1018:b6b4  256c00           AND AX,0x6c
1018:b6b7  0146fe           ADD word ptr [BP + -0x2],AX
1018:b6ba  c45efc           LES BX,[BP + -0x4]
1018:b6bd  268a07           MOV AL,byte ptr ES:[BX]
1018:b6c0  8846ec           MOV byte ptr [BP + -0x14],AL
1018:b6c3  8bc3             MOV AX,BX
1018:b6c5  8cc2             MOV DX,ES
1018:b6c7  050100           ADD AX,0x1
1018:b6ca  1bc9             SBB CX,CX
1018:b6cc  81e16c00         AND CX,0x6c
1018:b6d0  03d1             ADD DX,CX
1018:b6d2  8946fc           MOV word ptr [BP + -0x4],AX
1018:b6d5  8956fe           MOV word ptr [BP + -0x2],DX
1018:b6d8  807eec00         CMP byte ptr [BP + -0x14],0x0
1018:b6dc  740e             JZ 0x1018:b6ec
1018:b6de  e9f9fe           JMP 0x1018:b5da
LAB_1018_b6e2:
1018:b6e2  c646fb02         MOV byte ptr [BP + -0x5],0x2
1018:b6e6  8a46ed           MOV AL,byte ptr [BP + -0x13]
1018:b6e9  8846fa           MOV byte ptr [BP + -0x6],AL
LAB_1018_b6ec:
1018:b6ec  807efa00         CMP byte ptr [BP + -0x6],0x0
1018:b6f0  0f8455ff         JZ 0x1018:b649
LAB_1018_b6f4:
1018:b6f4  807efb02         CMP byte ptr [BP + -0x5],0x2
1018:b6f8  7514             JNZ 0x1018:b70e
1018:b6fa  c45efc           LES BX,[BP + -0x4]
1018:b6fd  8346fc01         ADD word ptr [BP + -0x4],0x1
1018:b701  7305             JNC 0x1018:b708
1018:b703  8146fe6c00       ADD word ptr [BP + -0x2],0x6c
LAB_1018_b708:
1018:b708  268a07           MOV AL,byte ptr ES:[BX]
1018:b70b  8846ed           MOV byte ptr [BP + -0x13],AL
LAB_1018_b70e:
1018:b70e  fe4efa           DEC byte ptr [BP + -0x6]
1018:b711  807eed00         CMP byte ptr [BP + -0x13],0x0
1018:b715  743b             JZ 0x1018:b752
1018:b717  807eedf6         CMP byte ptr [BP + -0x13],0xf6
1018:b71b  721f             JC 0x1018:b73c
1018:b71d  c45ef6           LES BX,[BP + -0xa]
1018:b720  2ae4             SUB AH,AH
1018:b722  268a07           MOV AL,byte ptr ES:[BX]
1018:b725  8bf8             MOV DI,AX
1018:b727  8a7eed           MOV BH,byte ptr [BP + -0x13]
1018:b72a  2adb             SUB BL,BL
1018:b72c  8e4608           MOV ES,word ptr [BP + 0x8]
1018:b72f  035e06           ADD BX,word ptr [BP + 0x6]
1018:b732  81c31e29         ADD BX,0x291e
1018:b736  268a01           MOV AL,byte ptr ES:[BX + DI]
1018:b739  8846ed           MOV byte ptr [BP + -0x13],AL
LAB_1018_b73c:
1018:b73c  8a46ed           MOV AL,byte ptr [BP + -0x13]
1018:b73f  c45ef6           LES BX,[BP + -0xa]
1018:b742  8346f601         ADD word ptr [BP + -0xa],0x1
1018:b746  7305             JNC 0x1018:b74d
1018:b748  8146f86c00       ADD word ptr [BP + -0x8],0x6c
LAB_1018_b74d:
1018:b74d  268807           MOV byte ptr ES:[BX],AL
1018:b750  eb0c             JMP 0x1018:b75e
LAB_1018_b752:
1018:b752  8346f601         ADD word ptr [BP + -0xa],0x1
1018:b756  1bc0             SBB AX,AX
1018:b758  256c00           AND AX,0x6c
1018:b75b  0146f8           ADD word ptr [BP + -0x8],AX
LAB_1018_b75e:
1018:b75e  46               INC SI
1018:b75f  3b76e6           CMP SI,word ptr [BP + -0x1a]
1018:b762  0f8cdbfe         JL 0x1018:b641
LAB_1018_b766:
1018:b766  807efb02         CMP byte ptr [BP + -0x5],0x2
1018:b76a  752f             JNZ 0x1018:b79b
1018:b76c  8a46fa           MOV AL,byte ptr [BP + -0x6]
1018:b76f  2ae4             SUB AH,AH
1018:b771  2bd2             SUB DX,DX
1018:b773  2bdb             SUB BX,BX
1018:b775  8bc8             MOV CX,AX
1018:b777  014efc           ADD word ptr [BP + -0x4],CX
1018:b77a  13da             ADC BX,DX
1018:b77c  b96800           MOV CX,0x68
1018:b77f  d3e3             SHL BX,CL
1018:b781  015efe           ADD word ptr [BP + -0x2],BX
1018:b784  8b46fc           MOV AX,word ptr [BP + -0x4]
1018:b787  a801             TEST AL,0x1
1018:b789  740c             JZ 0x1018:b797
1018:b78b  8346fc01         ADD word ptr [BP + -0x4],0x1
1018:b78f  1bc0             SBB AX,AX
1018:b791  256c00           AND AX,0x6c
1018:b794  0146fe           ADD word ptr [BP + -0x2],AX
LAB_1018_b797:
1018:b797  c646fb00         MOV byte ptr [BP + -0x5],0x0
LAB_1018_b79b:
1018:b79b  c45efc           LES BX,[BP + -0x4]
1018:b79e  8346fc01         ADD word ptr [BP + -0x4],0x1
1018:b7a2  7305             JNC 0x1018:b7a9
1018:b7a4  8146fe6c00       ADD word ptr [BP + -0x2],0x6c
LAB_1018_b7a9:
1018:b7a9  268a07           MOV AL,byte ptr ES:[BX]
1018:b7ac  8846fa           MOV byte ptr [BP + -0x6],AL
1018:b7af  c45efc           LES BX,[BP + -0x4]
1018:b7b2  8346fc01         ADD word ptr [BP + -0x4],0x1
1018:b7b6  7305             JNC 0x1018:b7bd
1018:b7b8  8146fe6c00       ADD word ptr [BP + -0x2],0x6c
LAB_1018_b7bd:
1018:b7bd  268a07           MOV AL,byte ptr ES:[BX]
1018:b7c0  8846ed           MOV byte ptr [BP + -0x13],AL
1018:b7c3  807efa00         CMP byte ptr [BP + -0x6],0x0
1018:b7c7  759d             JNZ 0x1018:b766
1018:b7c9  0ac0             OR AL,AL
1018:b7cb  0f840efe         JZ 0x1018:b5dd
1018:b7cf  3c01             CMP AL,0x1
1018:b7d1  0f8428fe         JZ 0x1018:b5fd
1018:b7d5  3c02             CMP AL,0x2
1018:b7d7  7535             JNZ 0x1018:b80e
1018:b7d9  8346fc01         ADD word ptr [BP + -0x4],0x1
1018:b7dd  1bc0             SBB AX,AX
1018:b7df  256c00           AND AX,0x6c
1018:b7e2  0146fe           ADD word ptr [BP + -0x2],AX
1018:b7e5  c45efc           LES BX,[BP + -0x4]
1018:b7e8  268a07           MOV AL,byte ptr ES:[BX]
1018:b7eb  8846ec           MOV byte ptr [BP + -0x14],AL
1018:b7ee  8bc3             MOV AX,BX
1018:b7f0  8cc2             MOV DX,ES
1018:b7f2  050100           ADD AX,0x1
1018:b7f5  1bc9             SBB CX,CX
1018:b7f7  81e16c00         AND CX,0x6c
1018:b7fb  03d1             ADD DX,CX
1018:b7fd  8946fc           MOV word ptr [BP + -0x4],AX
1018:b800  8956fe           MOV word ptr [BP + -0x2],DX
1018:b803  807eec00         CMP byte ptr [BP + -0x14],0x0
1018:b807  0f845bff         JZ 0x1018:b766
1018:b80b  e9ccfd           JMP 0x1018:b5da
LAB_1018_b80e:
1018:b80e  8a46ed           MOV AL,byte ptr [BP + -0x13]
1018:b811  2ae4             SUB AH,AH
1018:b813  2bd2             SUB DX,DX
1018:b815  2bdb             SUB BX,BX
1018:b817  8bc8             MOV CX,AX
1018:b819  014efc           ADD word ptr [BP + -0x4],CX
1018:b81c  13da             ADC BX,DX
1018:b81e  b96800           MOV CX,0x68
1018:b821  d3e3             SHL BX,CL
1018:b823  015efe           ADD word ptr [BP + -0x2],BX
1018:b826  8b46fc           MOV AX,word ptr [BP + -0x4]
1018:b829  a801             TEST AL,0x1
1018:b82b  0f8437ff         JZ 0x1018:b766
1018:b82f  8346fc01         ADD word ptr [BP + -0x4],0x1
1018:b833  1bc0             SBB AX,AX
1018:b835  256c00           AND AX,0x6c
1018:b838  0146fe           ADD word ptr [BP + -0x2],AX
1018:b83b  e928ff           JMP 0x1018:b766
LAB_1018_b83e:
1018:b83e  c646fb00         MOV byte ptr [BP + -0x5],0x0
1018:b842  e998fd           JMP 0x1018:b5dd
LAB_1018_b846:
1018:b846  b8ffff           MOV AX,0xffff
1018:b849  5e               POP SI
1018:b84a  5f               POP DI
1018:b84b  c9               LEAVE
1018:b84c  ca0a00           RETF 0xa

; ==== blit_RawTransparent ====
1018:b850  c86a0000         ENTER 0x6a,0x0
1018:b854  57               PUSH DI
1018:b855  56               PUSH SI
1018:b856  c47e06           LES DI,[BP + 0x6]
1018:b859  8b5e0e           MOV BX,word ptr [BP + 0xe]
1018:b85c  8bc3             MOV AX,BX
1018:b85e  c1e002           SHL AX,0x2
1018:b861  8946a0           MOV word ptr [BP + -0x60],AX
1018:b864  8db5c849         LEA SI,[DI + 0x49c8]
1018:b868  03f0             ADD SI,AX
1018:b86a  6626833c00       CMP dword ptr ES:[SI],0x0
1018:b86f  0f84e303         JZ 0x1018:bc56
1018:b873  8db5e86b         LEA SI,[DI + 0x6be8]
1018:b877  0376a0           ADD SI,word ptr [BP + -0x60]
1018:b87a  6626833c00       CMP dword ptr ES:[SI],0x0
1018:b87f  0f8ed303         JLE 0x1018:bc56
1018:b883  8db5e86b         LEA SI,[DI + 0x6be8]
1018:b887  0376a0           ADD SI,word ptr [BP + -0x60]
1018:b88a  66268b04         MOV EAX,dword ptr ES:[SI]
1018:b88e  668946ba         MOV dword ptr [BP + -0x46],EAX
1018:b892  8db5486a         LEA SI,[DI + 0x6a48]
1018:b896  0376a0           ADD SI,word ptr [BP + -0x60]
1018:b899  66268b04         MOV EAX,dword ptr ES:[SI]
1018:b89d  668946b6         MOV dword ptr [BP + -0x4a],EAX
1018:b8a1  8db5a868         LEA SI,[DI + 0x68a8]
1018:b8a5  0376a0           ADD SI,word ptr [BP + -0x60]
1018:b8a8  6689469c         MOV dword ptr [BP + -0x64],EAX
1018:b8ac  66268b04         MOV EAX,dword ptr ES:[SI]
1018:b8b0  668946b2         MOV dword ptr [BP + -0x4e],EAX
1018:b8b4  66c1f80a         SAR EAX,0xa
1018:b8b8  668946e2         MOV dword ptr [BP + -0x1e],EAX
1018:b8bc  668b469c         MOV EAX,dword ptr [BP + -0x64]
1018:b8c0  66c1f80a         SAR EAX,0xa
1018:b8c4  668946be         MOV dword ptr [BP + -0x42],EAX
1018:b8c8  8bc3             MOV AX,BX
1018:b8ca  03c3             ADD AX,BX
1018:b8cc  8db51851         LEA SI,[DI + 0x5118]
1018:b8d0  03f0             ADD SI,AX
1018:b8d2  268b0c           MOV CX,word ptr ES:[SI]
1018:b8d5  894ea4           MOV word ptr [BP + -0x5c],CX
1018:b8d8  8db5e851         LEA SI,[DI + 0x51e8]
1018:b8dc  03f0             ADD SI,AX
1018:b8de  268b14           MOV DX,word ptr ES:[SI]
1018:b8e1  8956a2           MOV word ptr [BP + -0x5e],DX
1018:b8e4  c4760a           LES SI,[BP + 0xa]
1018:b8e7  89469a           MOV word ptr [BP + -0x66],AX
1018:b8ea  268b04           MOV AX,word ptr ES:[SI]
1018:b8ed  8bf2             MOV SI,DX
1018:b8ef  99               CWD
1018:b8f0  8946f8           MOV word ptr [BP + -0x8],AX
1018:b8f3  8956fa           MOV word ptr [BP + -0x6],DX
1018:b8f6  8bc6             MOV AX,SI
1018:b8f8  8b760a           MOV SI,word ptr [BP + 0xa]
1018:b8fb  8bd0             MOV DX,AX
1018:b8fd  268b4404         MOV AX,word ptr ES:[SI + 0x4]
1018:b901  8bf2             MOV SI,DX
1018:b903  99               CWD
1018:b904  8946ce           MOV word ptr [BP + -0x32],AX
1018:b907  8956d0           MOV word ptr [BP + -0x30],DX
1018:b90a  8bc6             MOV AX,SI
1018:b90c  8b760a           MOV SI,word ptr [BP + 0xa]
1018:b90f  8bd0             MOV DX,AX
1018:b911  268b4402         MOV AX,word ptr ES:[SI + 0x2]
1018:b915  8bf2             MOV SI,DX
1018:b917  99               CWD
1018:b918  8946f4           MOV word ptr [BP + -0xc],AX
1018:b91b  8956f6           MOV word ptr [BP + -0xa],DX
1018:b91e  8bc6             MOV AX,SI
1018:b920  8b760a           MOV SI,word ptr [BP + 0xa]
1018:b923  8bd0             MOV DX,AX
1018:b925  268b4406         MOV AX,word ptr ES:[SI + 0x6]
1018:b929  8bf2             MOV SI,DX
1018:b92b  99               CWD
1018:b92c  8946ca           MOV word ptr [BP + -0x36],AX
1018:b92f  8956cc           MOV word ptr [BP + -0x34],DX
1018:b932  8e4608           MOV ES,word ptr [BP + 0x8]
1018:b935  66268b855604     MOV EAX,dword ptr ES:[DI + 0x456]
1018:b93b  668946c6         MOV dword ptr [BP + -0x3a],EAX
1018:b93f  8bc1             MOV AX,CX
1018:b941  050300           ADD AX,0x3
1018:b944  24fc             AND AL,0xfc
1018:b946  99               CWD
1018:b947  8946fc           MOV word ptr [BP + -0x4],AX
1018:b94a  8956fe           MOV word ptr [BP + -0x2],DX
1018:b94d  8bc6             MOV AX,SI
1018:b94f  99               CWD
1018:b950  8976f0           MOV word ptr [BP + -0x10],SI
1018:b953  8956f2           MOV word ptr [BP + -0xe],DX
1018:b956  8db5684b         LEA SI,[DI + 0x4b68]
1018:b95a  0376a0           ADD SI,word ptr [BP + -0x60]
1018:b95d  66268b04         MOV EAX,dword ptr ES:[SI]
1018:b961  668946c2         MOV dword ptr [BP + -0x3e],EAX
1018:b965  8db5a84e         LEA SI,[DI + 0x4ea8]
1018:b969  03769a           ADD SI,word ptr [BP + -0x66]
1018:b96c  26f60420         TEST byte ptr ES:[SI],0x20
1018:b970  7432             JZ 0x1018:b9a4
1018:b972  668b46f0         MOV EAX,dword ptr [BP + -0x10]
1018:b976  6648             DEC EAX
1018:b978  66f76efc         IMUL dword ptr [BP + -0x4]
1018:b97c  668bd0           MOV EDX,EAX
1018:b97f  66c1ea10         SHR EDX,0x10
1018:b983  2bdb             SUB BX,BX
1018:b985  8bc8             MOV CX,AX
1018:b987  014ec2           ADD word ptr [BP + -0x3e],CX
1018:b98a  13da             ADC BX,DX
1018:b98c  b96800           MOV CX,0x68
1018:b98f  d3e3             SHL BX,CL
1018:b991  015ec4           ADD word ptr [BP + -0x3c],BX
1018:b994  8b46fc           MOV AX,word ptr [BP + -0x4]
1018:b997  8b56fe           MOV DX,word ptr [BP + -0x2]
1018:b99a  f7d8             NEG AX
1018:b99c  83d200           ADC DX,0x0
1018:b99f  f7da             NEG DX
1018:b9a1  eb07             JMP 0x1018:b9aa
LAB_1018_b9a4:
1018:b9a4  8b46fc           MOV AX,word ptr [BP + -0x4]
1018:b9a7  8b56fe           MOV DX,word ptr [BP + -0x2]
LAB_1018_b9aa:
1018:b9aa  8946aa           MOV word ptr [BP + -0x56],AX
1018:b9ad  8956ac           MOV word ptr [BP + -0x54],DX
1018:b9b0  668b46e2         MOV EAX,dword ptr [BP + -0x1e]
1018:b9b4  668946ae         MOV dword ptr [BP + -0x52],EAX
1018:b9b8  663b46f8         CMP EAX,dword ptr [BP + -0x8]
1018:b9bc  7d08             JGE 0x1018:b9c6
1018:b9be  668b46f8         MOV EAX,dword ptr [BP + -0x8]
1018:b9c2  668946ae         MOV dword ptr [BP + -0x52],EAX
LAB_1018_b9c6:
1018:b9c6  668b46be         MOV EAX,dword ptr [BP + -0x42]
1018:b9ca  668946fc         MOV dword ptr [BP + -0x4],EAX
1018:b9ce  663b46f4         CMP EAX,dword ptr [BP + -0xc]
1018:b9d2  7d08             JGE 0x1018:b9dc
1018:b9d4  668b46f4         MOV EAX,dword ptr [BP + -0xc]
1018:b9d8  668946fc         MOV dword ptr [BP + -0x4],EAX
LAB_1018_b9dc:
1018:b9dc  668b46ae         MOV EAX,dword ptr [BP + -0x52]
1018:b9e0  663946ce         CMP dword ptr [BP + -0x32],EAX
1018:b9e4  0f8e6e02         JLE 0x1018:bc56
1018:b9e8  668b46fc         MOV EAX,dword ptr [BP + -0x4]
1018:b9ec  663946ca         CMP dword ptr [BP + -0x36],EAX
1018:b9f0  0f8e6202         JLE 0x1018:bc56
1018:b9f4  e94a02           JMP 0x1018:bc41
LAB_1018_b9f8:
1018:b9f8  668b46fc         MOV EAX,dword ptr [BP + -0x4]
1018:b9fc  663946ca         CMP dword ptr [BP + -0x36],EAX
1018:ba00  0f8e4902         JLE 0x1018:bc4d
1018:ba04  668b46c2         MOV EAX,dword ptr [BP + -0x3e]
1018:ba08  668946de         MOV dword ptr [BP + -0x22],EAX
1018:ba0c  668b46ba         MOV EAX,dword ptr [BP + -0x46]
1018:ba10  660146b6         ADD dword ptr [BP + -0x4a],EAX
1018:ba14  668b46b6         MOV EAX,dword ptr [BP + -0x4a]
1018:ba18  66c1f80a         SAR EAX,0xa
1018:ba1c  668946be         MOV dword ptr [BP + -0x42],EAX
1018:ba20  8b56c0           MOV DX,word ptr [BP + -0x40]
1018:ba23  663b46fc         CMP EAX,dword ptr [BP + -0x4]
1018:ba27  0f8e0302         JLE 0x1018:bc2e
1018:ba2b  3956cc           CMP word ptr [BP + -0x34],DX
1018:ba2e  7f0f             JG 0x1018:ba3f
1018:ba30  7c05             JL 0x1018:ba37
1018:ba32  3946ca           CMP word ptr [BP + -0x36],AX
1018:ba35  7308             JNC 0x1018:ba3f
LAB_1018_ba37:
1018:ba37  668b46ca         MOV EAX,dword ptr [BP + -0x36]
1018:ba3b  668946be         MOV dword ptr [BP + -0x42],EAX
LAB_1018_ba3f:
1018:ba3f  b8df01           MOV AX,0x1df
1018:ba42  99               CWD
1018:ba43  2b46fc           SUB AX,word ptr [BP + -0x4]
1018:ba46  1b56fe           SBB DX,word ptr [BP + -0x2]
1018:ba49  8946d6           MOV word ptr [BP + -0x2a],AX
1018:ba4c  8956d8           MOV word ptr [BP + -0x28],DX
1018:ba4f  66b9df010000     MOV ECX,0x1df
1018:ba55  662b4ebe         SUB ECX,dword ptr [BP + -0x42]
1018:ba59  66894ee6         MOV dword ptr [BP + -0x1a],ECX
1018:ba5d  66ff76c6         PUSH dword ptr [BP + -0x3a]
1018:ba61  52               PUSH DX
1018:ba62  50               PUSH AX
1018:ba63  6658             POP EAX
1018:ba65  6659             POP ECX
1018:ba67  66f7e9           IMUL ECX
1018:ba6a  668bd0           MOV EDX,EAX
1018:ba6d  66c1ea10         SHR EDX,0x10
1018:ba71  c45e06           LES BX,[BP + 0x6]
1018:ba74  2603875204       ADD AX,word ptr ES:[BX + 0x452]
1018:ba79  83d200           ADC DX,0x0
1018:ba7c  b96800           MOV CX,0x68
1018:ba7f  d3e2             SHL DX,CL
1018:ba81  2603975404       ADD DX,word ptr ES:[BX + 0x454]
1018:ba86  8946d2           MOV word ptr [BP + -0x2e],AX
1018:ba89  8956d4           MOV word ptr [BP + -0x2c],DX
1018:ba8c  668b46ae         MOV EAX,dword ptr [BP + -0x52]
1018:ba90  668946ec         MOV dword ptr [BP + -0x14],EAX
1018:ba94  668b46b2         MOV EAX,dword ptr [BP + -0x4e]
1018:ba98  668946da         MOV dword ptr [BP + -0x26],EAX
1018:ba9c  c746a60000       MOV word ptr [BP + -0x5a],0x0
LAB_1018_baa1:
1018:baa1  8b46a6           MOV AX,word ptr [BP + -0x5a]
1018:baa4  ff46a6           INC word ptr [BP + -0x5a]
1018:baa7  3b46a4           CMP AX,word ptr [BP + -0x5c]
1018:baaa  0f8d7801         JGE 0x1018:bc26
1018:baae  c45ede           LES BX,[BP + -0x22]
1018:bab1  8346de01         ADD word ptr [BP + -0x22],0x1
1018:bab5  7305             JNC 0x1018:babc
1018:bab7  8146e06c00       ADD word ptr [BP + -0x20],0x6c
LAB_1018_babc:
1018:babc  268a07           MOV AL,byte ptr ES:[BX]
1018:babf  8846eb           MOV byte ptr [BP + -0x15],AL
1018:bac2  668b46ba         MOV EAX,dword ptr [BP + -0x46]
1018:bac6  660146da         ADD dword ptr [BP + -0x26],EAX
1018:baca  668b46da         MOV EAX,dword ptr [BP + -0x26]
1018:bace  66c1f80a         SAR EAX,0xa
1018:bad2  668946e2         MOV dword ptr [BP + -0x1e],EAX
1018:bad6  8b56e4           MOV DX,word ptr [BP + -0x1c]
1018:bad9  663b46ec         CMP EAX,dword ptr [BP + -0x14]
1018:badd  7ec2             JLE 0x1018:baa1
1018:badf  807eeb00         CMP byte ptr [BP + -0x15],0x0
1018:bae3  0f842f01         JZ 0x1018:bc16
1018:bae7  3956d0           CMP word ptr [BP + -0x30],DX
1018:baea  7f0f             JG 0x1018:bafb
1018:baec  7c05             JL 0x1018:baf3
1018:baee  3946ce           CMP word ptr [BP + -0x32],AX
1018:baf1  7308             JNC 0x1018:bafb
LAB_1018_baf3:
1018:baf3  668b46ce         MOV EAX,dword ptr [BP + -0x32]
1018:baf7  668946e2         MOV dword ptr [BP + -0x1e],EAX
LAB_1018_bafb:
1018:bafb  668b46d6         MOV EAX,dword ptr [BP + -0x2a]
1018:baff  668946f0         MOV dword ptr [BP + -0x10],EAX
1018:bb03  8b46ec           MOV AX,word ptr [BP + -0x14]
1018:bb06  8b56ee           MOV DX,word ptr [BP + -0x12]
1018:bb09  0346d2           ADD AX,word ptr [BP + -0x2e]
1018:bb0c  83d200           ADC DX,0x0
1018:bb0f  b96800           MOV CX,0x68
1018:bb12  d3e2             SHL DX,CL
1018:bb14  0356d4           ADD DX,word ptr [BP + -0x2c]
1018:bb17  8946f4           MOV word ptr [BP + -0xc],AX
1018:bb1a  8956f6           MOV word ptr [BP + -0xa],DX
1018:bb1d  807eebf6         CMP byte ptr [BP + -0x15],0xf6
1018:bb21  0f82af00         JC 0x1018:bbd4
1018:bb25  8a46eb           MOV AL,byte ptr [BP + -0x15]
1018:bb28  2ae4             SUB AH,AH
1018:bb2a  2df600           SUB AX,0xf6
1018:bb2d  8946a8           MOV word ptr [BP + -0x58],AX
1018:bb30  8ae0             MOV AH,AL
1018:bb32  2ac0             SUB AL,AL
1018:bb34  034606           ADD AX,word ptr [BP + 0x6]
1018:bb37  8b5608           MOV DX,word ptr [BP + 0x8]
1018:bb3a  051e1f           ADD AX,0x1f1e
1018:bb3d  894696           MOV word ptr [BP + -0x6a],AX
1018:bb40  895698           MOV word ptr [BP + -0x68],DX
LAB_1018_bb43:
1018:bb43  668b46f0         MOV EAX,dword ptr [BP + -0x10]
1018:bb47  66ff4ef0         DEC dword ptr [BP + -0x10]
1018:bb4b  663b46e6         CMP EAX,dword ptr [BP + -0x1a]
1018:bb4f  0f8ec300         JLE 0x1018:bc16
1018:bb53  668b46f4         MOV EAX,dword ptr [BP + -0xc]
1018:bb57  668946fc         MOV dword ptr [BP + -0x4],EAX
1018:bb5b  668b46ec         MOV EAX,dword ptr [BP + -0x14]
1018:bb5f  668946f8         MOV dword ptr [BP + -0x8],EAX
LAB_1018_bb63:
1018:bb63  668b46f8         MOV EAX,dword ptr [BP + -0x8]
1018:bb67  66ff46f8         INC dword ptr [BP + -0x8]
1018:bb6b  663b46e2         CMP EAX,dword ptr [BP + -0x1e]
1018:bb6f  7d25             JGE 0x1018:bb96
1018:bb71  c45efc           LES BX,[BP + -0x4]
1018:bb74  268a1f           MOV BL,byte ptr ES:[BX]
1018:bb77  2aff             SUB BH,BH
1018:bb79  035e96           ADD BX,word ptr [BP + -0x6a]
1018:bb7c  8e4698           MOV ES,word ptr [BP + -0x68]
1018:bb7f  268a07           MOV AL,byte ptr ES:[BX]
1018:bb82  c45efc           LES BX,[BP + -0x4]
1018:bb85  268807           MOV byte ptr ES:[BX],AL
1018:bb88  8346fc01         ADD word ptr [BP + -0x4],0x1
1018:bb8c  1bc0             SBB AX,AX
1018:bb8e  256c00           AND AX,0x6c
1018:bb91  0146fe           ADD word ptr [BP + -0x2],AX
1018:bb94  ebcd             JMP 0x1018:bb63
LAB_1018_bb96:
1018:bb96  8b46c6           MOV AX,word ptr [BP + -0x3a]
1018:bb99  8b56c8           MOV DX,word ptr [BP + -0x38]
1018:bb9c  f7d8             NEG AX
1018:bb9e  83d200           ADC DX,0x0
1018:bba1  f7da             NEG DX
1018:bba3  2bdb             SUB BX,BX
1018:bba5  8bc8             MOV CX,AX
1018:bba7  014ef4           ADD word ptr [BP + -0xc],CX
1018:bbaa  13da             ADC BX,DX
1018:bbac  b96800           MOV CX,0x68
1018:bbaf  d3e3             SHL BX,CL
1018:bbb1  015ef6           ADD word ptr [BP + -0xa],BX
1018:bbb4  eb8d             JMP 0x1018:bb43
LAB_1018_bbb6:
1018:bbb6  8b46c6           MOV AX,word ptr [BP + -0x3a]
1018:bbb9  8b56c8           MOV DX,word ptr [BP + -0x38]
1018:bbbc  f7d8             NEG AX
1018:bbbe  83d200           ADC DX,0x0
1018:bbc1  f7da             NEG DX
1018:bbc3  2bdb             SUB BX,BX
1018:bbc5  8bc8             MOV CX,AX
1018:bbc7  014ef4           ADD word ptr [BP + -0xc],CX
1018:bbca  13da             ADC BX,DX
1018:bbcc  b96800           MOV CX,0x68
1018:bbcf  d3e3             SHL BX,CL
1018:bbd1  015ef6           ADD word ptr [BP + -0xa],BX
LAB_1018_bbd4:
1018:bbd4  668b46f0         MOV EAX,dword ptr [BP + -0x10]
1018:bbd8  66ff4ef0         DEC dword ptr [BP + -0x10]
1018:bbdc  663b46e6         CMP EAX,dword ptr [BP + -0x1a]
1018:bbe0  7e34             JLE 0x1018:bc16
1018:bbe2  668b46f4         MOV EAX,dword ptr [BP + -0xc]
1018:bbe6  668946fc         MOV dword ptr [BP + -0x4],EAX
1018:bbea  668b46ec         MOV EAX,dword ptr [BP + -0x14]
1018:bbee  668946f8         MOV dword ptr [BP + -0x8],EAX
LAB_1018_bbf2:
1018:bbf2  668b46f8         MOV EAX,dword ptr [BP + -0x8]
1018:bbf6  66ff46f8         INC dword ptr [BP + -0x8]
1018:bbfa  663b46e2         CMP EAX,dword ptr [BP + -0x1e]
1018:bbfe  7db6             JGE 0x1018:bbb6
1018:bc00  8a46eb           MOV AL,byte ptr [BP + -0x15]
1018:bc03  c45efc           LES BX,[BP + -0x4]
1018:bc06  8346fc01         ADD word ptr [BP + -0x4],0x1
1018:bc0a  7305             JNC 0x1018:bc11
1018:bc0c  8146fe6c00       ADD word ptr [BP + -0x2],0x6c
LAB_1018_bc11:
1018:bc11  268807           MOV byte ptr ES:[BX],AL
1018:bc14  ebdc             JMP 0x1018:bbf2
LAB_1018_bc16:
1018:bc16  668b46e2         MOV EAX,dword ptr [BP + -0x1e]
1018:bc1a  668946ec         MOV dword ptr [BP + -0x14],EAX
1018:bc1e  663b46ce         CMP EAX,dword ptr [BP + -0x32]
1018:bc22  0f8c7bfe         JL 0x1018:baa1
LAB_1018_bc26:
1018:bc26  668b46be         MOV EAX,dword ptr [BP + -0x42]
1018:bc2a  668946fc         MOV dword ptr [BP + -0x4],EAX
LAB_1018_bc2e:
1018:bc2e  2bc0             SUB AX,AX
1018:bc30  8b4eaa           MOV CX,word ptr [BP + -0x56]
1018:bc33  014ec2           ADD word ptr [BP + -0x3e],CX
1018:bc36  1346ac           ADC AX,word ptr [BP + -0x54]
1018:bc39  b96800           MOV CX,0x68
1018:bc3c  d3e0             SHL AX,CL
1018:bc3e  0146c4           ADD word ptr [BP + -0x3c],AX
LAB_1018_bc41:
1018:bc41  8b46a2           MOV AX,word ptr [BP + -0x5e]
1018:bc44  ff4ea2           DEC word ptr [BP + -0x5e]
1018:bc47  0bc0             OR AX,AX
1018:bc49  0f8fabfd         JG 0x1018:b9f8
LAB_1018_bc4d:
1018:bc4d  b80100           MOV AX,0x1
1018:bc50  5e               POP SI
1018:bc51  5f               POP DI
1018:bc52  c9               LEAVE
1018:bc53  ca0a00           RETF 0xa
LAB_1018_bc56:
1018:bc56  b8ffff           MOV AX,0xffff
1018:bc59  5e               POP SI
1018:bc5a  5f               POP DI
1018:bc5b  c9               LEAVE
1018:bc5c  ca0a00           RETF 0xa

; ==== blit_Copy ====
1018:bc60  c8500000         ENTER 0x50,0x0
1018:bc64  57               PUSH DI
1018:bc65  56               PUSH SI
1018:bc66  8b7606           MOV SI,word ptr [BP + 0x6]
1018:bc69  8b7e0e           MOV DI,word ptr [BP + 0xe]
1018:bc6c  8bc7             MOV AX,DI
1018:bc6e  c1e002           SHL AX,0x2
1018:bc71  8bde             MOV BX,SI
1018:bc73  8e4608           MOV ES,word ptr [BP + 0x8]
1018:bc76  81c3684b         ADD BX,0x4b68
1018:bc7a  03d8             ADD BX,AX
1018:bc7c  66268b07         MOV EAX,dword ptr ES:[BX]
1018:bc80  668946c4         MOV dword ptr [BP + -0x3c],EAX
1018:bc84  660bc0           OR EAX,EAX
1018:bc87  0f84d502         JZ 0x1018:bf60
1018:bc8b  8b4e0a           MOV CX,word ptr [BP + 0xa]
1018:bc8e  8bd9             MOV BX,CX
1018:bc90  8e460c           MOV ES,word ptr [BP + 0xc]
1018:bc93  268b07           MOV AX,word ptr ES:[BX]
1018:bc96  99               CWD
1018:bc97  8946f8           MOV word ptr [BP + -0x8],AX
1018:bc9a  8956fa           MOV word ptr [BP + -0x6],DX
1018:bc9d  8bc8             MOV CX,AX
1018:bc9f  268b4704         MOV AX,word ptr ES:[BX + 0x4]
1018:bca3  894ebc           MOV word ptr [BP + -0x44],CX
1018:bca6  8956be           MOV word ptr [BP + -0x42],DX
1018:bca9  99               CWD
1018:bcaa  8946f4           MOV word ptr [BP + -0xc],AX
1018:bcad  8956f6           MOV word ptr [BP + -0xa],DX
1018:bcb0  66260fbf4702     MOVSX EAX,word ptr ES:[BX + 0x2]
1018:bcb6  668946ec         MOV dword ptr [BP + -0x14],EAX
1018:bcba  66260fbf4706     MOVSX EAX,word ptr ES:[BX + 0x6]
1018:bcc0  668946fc         MOV dword ptr [BP + -0x4],EAX
1018:bcc4  66c746f0e0010000 MOV dword ptr [BP + -0x10],0x1e0
1018:bccc  8e4608           MOV ES,word ptr [BP + 0x8]
1018:bccf  66268b845604     MOV EAX,dword ptr ES:[SI + 0x456]
1018:bcd5  668946d8         MOV dword ptr [BP + -0x28],EAX
1018:bcd9  8bc7             MOV AX,DI
1018:bcdb  03c7             ADD AX,DI
1018:bcdd  8d9c1851         LEA BX,[SI + 0x5118]
1018:bce1  03d8             ADD BX,AX
1018:bce3  8bc8             MOV CX,AX
1018:bce5  66260fbf07       MOVSX EAX,word ptr ES:[BX]
1018:bcea  660503000000     ADD EAX,0x3
1018:bcf0  24fc             AND AL,0xfc
1018:bcf2  668946e0         MOV dword ptr [BP + -0x20],EAX
1018:bcf6  8d9ce851         LEA BX,[SI + 0x51e8]
1018:bcfa  03d9             ADD BX,CX
1018:bcfc  66260fbf07       MOVSX EAX,word ptr ES:[BX]
1018:bd01  668946c8         MOV dword ptr [BP + -0x38],EAX
1018:bd05  662bc0           SUB EAX,EAX
1018:bd08  668946cc         MOV dword ptr [BP + -0x34],EAX
1018:bd0c  668946d0         MOV dword ptr [BP + -0x30],EAX
1018:bd10  8bde             MOV BX,SI
1018:bd12  8bc7             MOV AX,DI
1018:bd14  c1e003           SHL AX,0x3
1018:bd17  03d8             ADD BX,AX
1018:bd19  895ec0           MOV word ptr [BP + -0x40],BX
1018:bd1c  8c46c2           MOV word ptr [BP + -0x3e],ES
1018:bd1f  268b87a875       MOV AX,word ptr ES:[BX + 0x75a8]
1018:bd24  99               CWD
1018:bd25  8946e8           MOV word ptr [BP + -0x18],AX
1018:bd28  8956ea           MOV word ptr [BP + -0x16],DX
1018:bd2b  3b56be           CMP DX,word ptr [BP + -0x42]
1018:bd2e  7f1b             JG 0x1018:bd4b
1018:bd30  7c05             JL 0x1018:bd37
1018:bd32  3b46bc           CMP AX,word ptr [BP + -0x44]
1018:bd35  7314             JNC 0x1018:bd4b
LAB_1018_bd37:
1018:bd37  668b46f8         MOV EAX,dword ptr [BP + -0x8]
1018:bd3b  662b46e8         SUB EAX,dword ptr [BP + -0x18]
1018:bd3f  668946cc         MOV dword ptr [BP + -0x34],EAX
1018:bd43  668b46f8         MOV EAX,dword ptr [BP + -0x8]
1018:bd47  668946e8         MOV dword ptr [BP + -0x18],EAX
LAB_1018_bd4b:
1018:bd4b  8e46c2           MOV ES,word ptr [BP + -0x3e]
1018:bd4e  268b87ac75       MOV AX,word ptr ES:[BX + 0x75ac]
1018:bd53  99               CWD
1018:bd54  8946d4           MOV word ptr [BP + -0x2c],AX
1018:bd57  8956d6           MOV word ptr [BP + -0x2a],DX
1018:bd5a  3b56f6           CMP DX,word ptr [BP + -0xa]
1018:bd5d  7c0f             JL 0x1018:bd6e
1018:bd5f  7f05             JG 0x1018:bd66
1018:bd61  3b46f4           CMP AX,word ptr [BP + -0xc]
1018:bd64  7608             JBE 0x1018:bd6e
LAB_1018_bd66:
1018:bd66  668b46f4         MOV EAX,dword ptr [BP + -0xc]
1018:bd6a  668946d4         MOV dword ptr [BP + -0x2c],EAX
LAB_1018_bd6e:
1018:bd6e  268b87ae75       MOV AX,word ptr ES:[BX + 0x75ae]
1018:bd73  99               CWD
1018:bd74  b9e001           MOV CX,0x1e0
1018:bd77  33db             XOR BX,BX
1018:bd79  2bc8             SUB CX,AX
1018:bd7b  1bda             SBB BX,DX
1018:bd7d  894ef0           MOV word ptr [BP + -0x10],CX
1018:bd80  895ef2           MOV word ptr [BP + -0xe],BX
1018:bd83  66b8e0010000     MOV EAX,0x1e0
1018:bd89  662b46fc         SUB EAX,dword ptr [BP + -0x4]
1018:bd8d  668946b8         MOV dword ptr [BP + -0x48],EAX
1018:bd91  8b56ba           MOV DX,word ptr [BP + -0x46]
1018:bd94  3bda             CMP BX,DX
1018:bd96  7f18             JG 0x1018:bdb0
1018:bd98  7c04             JL 0x1018:bd9e
1018:bd9a  3bc8             CMP CX,AX
1018:bd9c  7312             JNC 0x1018:bdb0
LAB_1018_bd9e:
1018:bd9e  2bc1             SUB AX,CX
1018:bda0  1bd3             SBB DX,BX
1018:bda2  8946d0           MOV word ptr [BP + -0x30],AX
1018:bda5  8956d2           MOV word ptr [BP + -0x2e],DX
1018:bda8  668b46b8         MOV EAX,dword ptr [BP + -0x48]
1018:bdac  668946f0         MOV dword ptr [BP + -0x10],EAX
LAB_1018_bdb0:
1018:bdb0  8b5ec0           MOV BX,word ptr [BP + -0x40]
1018:bdb3  268b87aa75       MOV AX,word ptr ES:[BX + 0x75aa]
1018:bdb8  99               CWD
1018:bdb9  b9e001           MOV CX,0x1e0
1018:bdbc  33db             XOR BX,BX
1018:bdbe  2bc8             SUB CX,AX
1018:bdc0  1bda             SBB BX,DX
1018:bdc2  894edc           MOV word ptr [BP + -0x24],CX
1018:bdc5  895ede           MOV word ptr [BP + -0x22],BX
1018:bdc8  b8e001           MOV AX,0x1e0
1018:bdcb  99               CWD
1018:bdcc  2b46ec           SUB AX,word ptr [BP + -0x14]
1018:bdcf  1b56ee           SBB DX,word ptr [BP + -0x12]
1018:bdd2  3bda             CMP BX,DX
1018:bdd4  7c14             JL 0x1018:bdea
1018:bdd6  7f04             JG 0x1018:bddc
1018:bdd8  3bc8             CMP CX,AX
1018:bdda  760e             JBE 0x1018:bdea
LAB_1018_bddc:
1018:bddc  66b8e0010000     MOV EAX,0x1e0
1018:bde2  662b46ec         SUB EAX,dword ptr [BP + -0x14]
1018:bde6  668946dc         MOV dword ptr [BP + -0x24],EAX
LAB_1018_bdea:
1018:bdea  668b46e8         MOV EAX,dword ptr [BP + -0x18]
1018:bdee  663946d4         CMP dword ptr [BP + -0x2c],EAX
1018:bdf2  0f8e6a01         JLE 0x1018:bf60
1018:bdf6  668b46f0         MOV EAX,dword ptr [BP + -0x10]
1018:bdfa  663946dc         CMP dword ptr [BP + -0x24],EAX
1018:bdfe  0f8e5e01         JLE 0x1018:bf60
1018:be02  8b46d4           MOV AX,word ptr [BP + -0x2c]
1018:be05  8b56d6           MOV DX,word ptr [BP + -0x2a]
1018:be08  2b46e8           SUB AX,word ptr [BP + -0x18]
1018:be0b  1b56ea           SBB DX,word ptr [BP + -0x16]
1018:be0e  8946e4           MOV word ptr [BP + -0x1c],AX
1018:be11  8956e6           MOV word ptr [BP + -0x1a],DX
1018:be14  8bc8             MOV CX,AX
1018:be16  8946ec           MOV word ptr [BP + -0x14],AX
1018:be19  8b46dc           MOV AX,word ptr [BP + -0x24]
1018:be1c  2b46f0           SUB AX,word ptr [BP + -0x10]
1018:be1f  8946ee           MOV word ptr [BP + -0x12],AX
1018:be22  894eb4           MOV word ptr [BP + -0x4c],CX
1018:be25  8956b6           MOV word ptr [BP + -0x4a],DX
1018:be28  668b46d8         MOV EAX,dword ptr [BP + -0x28]
1018:be2c  66f76ef0         IMUL dword ptr [BP + -0x10]
1018:be30  668bd0           MOV EDX,EAX
1018:be33  66c1ea10         SHR EDX,0x10
1018:be37  8e4608           MOV ES,word ptr [BP + 0x8]
1018:be3a  2603845204       ADD AX,word ptr ES:[SI + 0x452]
1018:be3f  83d200           ADC DX,0x0
1018:be42  b96800           MOV CX,0x68
1018:be45  d3e2             SHL DX,CL
1018:be47  2603945404       ADD DX,word ptr ES:[SI + 0x454]
1018:be4c  8bc8             MOV CX,AX
1018:be4e  8bda             MOV BX,DX
1018:be50  8b46e8           MOV AX,word ptr [BP + -0x18]
1018:be53  8b56ea           MOV DX,word ptr [BP + -0x16]
1018:be56  03c1             ADD AX,CX
1018:be58  83d200           ADC DX,0x0
1018:be5b  b96800           MOV CX,0x68
1018:be5e  d3e2             SHL DX,CL
1018:be60  03d3             ADD DX,BX
1018:be62  8946f8           MOV word ptr [BP + -0x8],AX
1018:be65  8956fa           MOV word ptr [BP + -0x6],DX
1018:be68  668b46d8         MOV EAX,dword ptr [BP + -0x28]
1018:be6c  662b46b4         SUB EAX,dword ptr [BP + -0x4c]
1018:be70  668946f4         MOV dword ptr [BP + -0xc],EAX
1018:be74  668b46c4         MOV EAX,dword ptr [BP + -0x3c]
1018:be78  668946fc         MOV dword ptr [BP + -0x4],EAX
1018:be7c  8bc7             MOV AX,DI
1018:be7e  03c7             ADD AX,DI
1018:be80  8d9ca84e         LEA BX,[SI + 0x4ea8]
1018:be84  03d8             ADD BX,AX
1018:be86  26f60720         TEST byte ptr ES:[BX],0x20
1018:be8a  7432             JZ 0x1018:bebe
1018:be8c  668b46e0         MOV EAX,dword ptr [BP + -0x20]
1018:be90  66f76ed0         IMUL dword ptr [BP + -0x30]
1018:be94  660346cc         ADD EAX,dword ptr [BP + -0x34]
1018:be98  668bd0           MOV EDX,EAX
1018:be9b  66c1ea10         SHR EDX,0x10
1018:be9f  2bdb             SUB BX,BX
1018:bea1  8bc8             MOV CX,AX
1018:bea3  014efc           ADD word ptr [BP + -0x4],CX
1018:bea6  13da             ADC BX,DX
1018:bea8  b96800           MOV CX,0x68
1018:beab  d3e3             SHL BX,CL
1018:bead  015efe           ADD word ptr [BP + -0x2],BX
1018:beb0  8b46e0           MOV AX,word ptr [BP + -0x20]
1018:beb3  8b56e2           MOV DX,word ptr [BP + -0x1e]
1018:beb6  2b46e4           SUB AX,word ptr [BP + -0x1c]
1018:beb9  1b56e6           SBB DX,word ptr [BP + -0x1a]
1018:bebc  eb3d             JMP 0x1018:befb
LAB_1018_bebe:
1018:bebe  668b46c8         MOV EAX,dword ptr [BP + -0x38]
1018:bec2  662b46d0         SUB EAX,dword ptr [BP + -0x30]
1018:bec6  6648             DEC EAX
1018:bec8  66f76ee0         IMUL dword ptr [BP + -0x20]
1018:becc  660346cc         ADD EAX,dword ptr [BP + -0x34]
1018:bed0  668bd0           MOV EDX,EAX
1018:bed3  66c1ea10         SHR EDX,0x10
1018:bed7  2bdb             SUB BX,BX
1018:bed9  8bc8             MOV CX,AX
1018:bedb  014efc           ADD word ptr [BP + -0x4],CX
1018:bede  13da             ADC BX,DX
1018:bee0  b96800           MOV CX,0x68
1018:bee3  d3e3             SHL BX,CL
1018:bee5  015efe           ADD word ptr [BP + -0x2],BX
1018:bee8  8b46e0           MOV AX,word ptr [BP + -0x20]
1018:beeb  8b56e2           MOV DX,word ptr [BP + -0x1e]
1018:beee  0346e4           ADD AX,word ptr [BP + -0x1c]
1018:bef1  1356e6           ADC DX,word ptr [BP + -0x1a]
1018:bef4  f7d8             NEG AX
1018:bef6  83d200           ADC DX,0x0
1018:bef9  f7da             NEG DX
LAB_1018_befb:
1018:befb  8946f0           MOV word ptr [BP + -0x10],AX
1018:befe  8956f2           MOV word ptr [BP + -0xe],DX
1018:bf01  8b46ec           MOV AX,word ptr [BP + -0x14]
1018:bf04  99               CWD
1018:bf05  0146f4           ADD word ptr [BP + -0xc],AX
1018:bf08  1156f6           ADC word ptr [BP + -0xa],DX
1018:bf0b  0146f0           ADD word ptr [BP + -0x10],AX
1018:bf0e  1156f2           ADC word ptr [BP + -0xe],DX
1018:bf11  8b76ee           MOV SI,word ptr [BP + -0x12]
1018:bf14  8bf8             MOV DI,AX
1018:bf16  eb38             JMP 0x1018:bf50
LAB_1018_bf18:
1018:bf18  66ff76f8         PUSH dword ptr [BP + -0x8]
1018:bf1c  66ff76fc         PUSH dword ptr [BP + -0x4]
1018:bf20  8bc7             MOV AX,DI
1018:bf22  99               CWD
1018:bf23  52               PUSH DX
1018:bf24  57               PUSH DI
1018:bf25  9a9800f012       CALLF 0x12f0:0098
1018:bf2a  2bc0             SUB AX,AX
1018:bf2c  8b4ef4           MOV CX,word ptr [BP + -0xc]
1018:bf2f  014ef8           ADD word ptr [BP + -0x8],CX
1018:bf32  1346f6           ADC AX,word ptr [BP + -0xa]
1018:bf35  b96800           MOV CX,0x68
1018:bf38  d3e0             SHL AX,CL
1018:bf3a  0146fa           ADD word ptr [BP + -0x6],AX
1018:bf3d  2bc0             SUB AX,AX
1018:bf3f  8b4ef0           MOV CX,word ptr [BP + -0x10]
1018:bf42  014efc           ADD word ptr [BP + -0x4],CX
1018:bf45  1346f2           ADC AX,word ptr [BP + -0xe]
1018:bf48  b96800           MOV CX,0x68
1018:bf4b  d3e0             SHL AX,CL
1018:bf4d  0146fe           ADD word ptr [BP + -0x2],AX
LAB_1018_bf50:
1018:bf50  8bc6             MOV AX,SI
1018:bf52  4e               DEC SI
1018:bf53  0bc0             OR AX,AX
1018:bf55  75c1             JNZ 0x1018:bf18
1018:bf57  b80100           MOV AX,0x1
1018:bf5a  5e               POP SI
1018:bf5b  5f               POP DI
1018:bf5c  c9               LEAVE
1018:bf5d  ca0a00           RETF 0xa
LAB_1018_bf60:
1018:bf60  b8ffff           MOV AX,0xffff
1018:bf63  5e               POP SI
1018:bf64  5f               POP DI
1018:bf65  c9               LEAVE
1018:bf66  ca0a00           RETF 0xa

; ==== stage_BlitCel ====
1018:bf6a  c84e0000         ENTER 0x4e,0x0
1018:bf6e  57               PUSH DI
1018:bf6f  56               PUSH SI
1018:bf70  c47e06           LES DI,[BP + 0x6]
1018:bf73  8b760e           MOV SI,word ptr [BP + 0xe]
1018:bf76  8bc6             MOV AX,SI
1018:bf78  c1e002           SHL AX,0x2
1018:bf7b  8946c4           MOV word ptr [BP + -0x3c],AX
1018:bf7e  8d9d684b         LEA BX,[DI + 0x4b68]
1018:bf82  03d8             ADD BX,AX
1018:bf84  6626833f00       CMP dword ptr ES:[BX],0x0
1018:bf89  0f84b903         JZ 0x1018:c346
1018:bf8d  8d9de86b         LEA BX,[DI + 0x6be8]
1018:bf91  035ec4           ADD BX,word ptr [BP + -0x3c]
1018:bf94  6626833f00       CMP dword ptr ES:[BX],0x0
1018:bf99  0f8ea903         JLE 0x1018:c346
1018:bf9d  8bfe             MOV DI,SI
1018:bf9f  03fe             ADD DI,SI
1018:bfa1  897ec2           MOV word ptr [BP + -0x3e],DI
1018:bfa4  8b5e06           MOV BX,word ptr [BP + 0x6]
1018:bfa7  81c3a84e         ADD BX,0x4ea8
1018:bfab  26f60140         TEST byte ptr ES:[BX + DI],0x40
1018:bfaf  7427             JZ 0x1018:bfd8
1018:bfb1  8b5e06           MOV BX,word ptr [BP + 0x6]
1018:bfb4  81c3784f         ADD BX,0x4f78
1018:bfb8  8b7ec4           MOV DI,word ptr [BP + -0x3c]
1018:bfbb  6626833901       CMP dword ptr ES:[BX + DI],0x1
1018:bfc0  0f858203         JNZ 0x1018:c346
1018:bfc4  56               PUSH SI
1018:bfc5  66ff760a         PUSH dword ptr [BP + 0xa]
1018:bfc9  06               PUSH ES
1018:bfca  ff7606           PUSH word ptr [BP + 0x6]
1018:bfcd  9a76b21810       CALLF 0x1018:b276
1018:bfd2  5e               POP SI
1018:bfd3  5f               POP DI
1018:bfd4  c9               LEAVE
1018:bfd5  ca0a00           RETF 0xa
LAB_1018_bfd8:
1018:bfd8  8b7e06           MOV DI,word ptr [BP + 0x6]
1018:bfdb  8d9de86b         LEA BX,[DI + 0x6be8]
1018:bfdf  8b76c4           MOV SI,word ptr [BP + -0x3c]
1018:bfe2  6626813800040000 CMP dword ptr ES:[BX + SI],0x400
1018:bfea  7414             JZ 0x1018:c000
1018:bfec  66ff760c         PUSH dword ptr [BP + 0xc]
1018:bff0  ff760a           PUSH word ptr [BP + 0xa]
1018:bff3  06               PUSH ES
1018:bff4  57               PUSH DI
1018:bff5  9a50b81810       CALLF 0x1018:b850
1018:bffa  5e               POP SI
1018:bffb  5f               POP DI
1018:bffc  c9               LEAVE
1018:bffd  ca0a00           RETF 0xa
LAB_1018_c000:
1018:c000  8d9da84e         LEA BX,[DI + 0x4ea8]
1018:c004  8b76c2           MOV SI,word ptr [BP + -0x3e]
1018:c007  26f60080         TEST byte ptr ES:[BX + SI],0x80
1018:c00b  7415             JZ 0x1018:c022
1018:c00d  66ff760c         PUSH dword ptr [BP + 0xc]
1018:c011  ff760a           PUSH word ptr [BP + 0xa]
1018:c014  06               PUSH ES
1018:c015  57               PUSH DI
1018:c016  9a60bc1810       CALLF 0x1018:bc60
1018:c01b  5e               POP SI
1018:c01c  5f               POP DI
1018:c01d  c9               LEAVE
1018:c01e  ca0a00           RETF 0xa
LAB_1018_c022:
1018:c022  8b5e0a           MOV BX,word ptr [BP + 0xa]
1018:c025  8e460c           MOV ES,word ptr [BP + 0xc]
1018:c028  268b07           MOV AX,word ptr ES:[BX]
1018:c02b  99               CWD
1018:c02c  8946f8           MOV word ptr [BP + -0x8],AX
1018:c02f  8956fa           MOV word ptr [BP + -0x6],DX
1018:c032  8bc8             MOV CX,AX
1018:c034  268b4704         MOV AX,word ptr ES:[BX + 0x4]
1018:c038  8bf2             MOV SI,DX
1018:c03a  99               CWD
1018:c03b  8946f4           MOV word ptr [BP + -0xc],AX
1018:c03e  8956f6           MOV word ptr [BP + -0xa],DX
1018:c041  66260fbf4702     MOVSX EAX,word ptr ES:[BX + 0x2]
1018:c047  668946e6         MOV dword ptr [BP + -0x1a],EAX
1018:c04b  66260fbf4706     MOVSX EAX,word ptr ES:[BX + 0x6]
1018:c051  668946fc         MOV dword ptr [BP + -0x4],EAX
1018:c055  66c746f0e0010000 MOV dword ptr [BP + -0x10],0x1e0
1018:c05d  8e4608           MOV ES,word ptr [BP + 0x8]
1018:c060  66268b855604     MOV EAX,dword ptr ES:[DI + 0x456]
1018:c066  668946da         MOV dword ptr [BP + -0x26],EAX
1018:c06a  8d9d1851         LEA BX,[DI + 0x5118]
1018:c06e  8bc6             MOV AX,SI
1018:c070  8b76c2           MOV SI,word ptr [BP + -0x3e]
1018:c073  8bd0             MOV DX,AX
1018:c075  268b00           MOV AX,word ptr ES:[BX + SI]
1018:c078  8bda             MOV BX,DX
1018:c07a  99               CWD
1018:c07b  050300           ADD AX,0x3
1018:c07e  83d200           ADC DX,0x0
1018:c081  24fc             AND AL,0xfc
1018:c083  8946e2           MOV word ptr [BP + -0x1e],AX
1018:c086  8956e4           MOV word ptr [BP + -0x1c],DX
1018:c089  8bc3             MOV AX,BX
1018:c08b  8d9de851         LEA BX,[DI + 0x51e8]
1018:c08f  8bd0             MOV DX,AX
1018:c091  268b00           MOV AX,word ptr ES:[BX + SI]
1018:c094  8bda             MOV BX,DX
1018:c096  99               CWD
1018:c097  8946ca           MOV word ptr [BP + -0x36],AX
1018:c09a  8956cc           MOV word ptr [BP + -0x34],DX
1018:c09d  662bc0           SUB EAX,EAX
1018:c0a0  668946ce         MOV dword ptr [BP + -0x32],EAX
1018:c0a4  668946d2         MOV dword ptr [BP + -0x2e],EAX
1018:c0a8  8bf7             MOV SI,DI
1018:c0aa  8b460e           MOV AX,word ptr [BP + 0xe]
1018:c0ad  c1e003           SHL AX,0x3
1018:c0b0  03f0             ADD SI,AX
1018:c0b2  8976be           MOV word ptr [BP + -0x42],SI
1018:c0b5  8c46c0           MOV word ptr [BP + -0x40],ES
1018:c0b8  268b84a875       MOV AX,word ptr ES:[SI + 0x75a8]
1018:c0bd  99               CWD
1018:c0be  8946ea           MOV word ptr [BP + -0x16],AX
1018:c0c1  8956ec           MOV word ptr [BP + -0x14],DX
1018:c0c4  3bd3             CMP DX,BX
1018:c0c6  7f1c             JG 0x1018:c0e4
1018:c0c8  7c04             JL 0x1018:c0ce
1018:c0ca  3bc1             CMP AX,CX
1018:c0cc  7316             JNC 0x1018:c0e4
LAB_1018_c0ce:
1018:c0ce  8bc1             MOV AX,CX
1018:c0d0  8bd3             MOV DX,BX
1018:c0d2  2b46ea           SUB AX,word ptr [BP + -0x16]
1018:c0d5  1b56ec           SBB DX,word ptr [BP + -0x14]
1018:c0d8  8946ce           MOV word ptr [BP + -0x32],AX
1018:c0db  8956d0           MOV word ptr [BP + -0x30],DX
1018:c0de  894eea           MOV word ptr [BP + -0x16],CX
1018:c0e1  895eec           MOV word ptr [BP + -0x14],BX
LAB_1018_c0e4:
1018:c0e4  c45ebe           LES BX,[BP + -0x42]
1018:c0e7  268b87ac75       MOV AX,word ptr ES:[BX + 0x75ac]
1018:c0ec  99               CWD
1018:c0ed  8946d6           MOV word ptr [BP + -0x2a],AX
1018:c0f0  8956d8           MOV word ptr [BP + -0x28],DX
1018:c0f3  3b56f6           CMP DX,word ptr [BP + -0xa]
1018:c0f6  7c0f             JL 0x1018:c107
1018:c0f8  7f05             JG 0x1018:c0ff
1018:c0fa  3b46f4           CMP AX,word ptr [BP + -0xc]
1018:c0fd  7608             JBE 0x1018:c107
LAB_1018_c0ff:
1018:c0ff  668b46f4         MOV EAX,dword ptr [BP + -0xc]
1018:c103  668946d6         MOV dword ptr [BP + -0x2a],EAX
LAB_1018_c107:
1018:c107  268b87ae75       MOV AX,word ptr ES:[BX + 0x75ae]
1018:c10c  99               CWD
1018:c10d  b9e001           MOV CX,0x1e0
1018:c110  33db             XOR BX,BX
1018:c112  2bc8             SUB CX,AX
1018:c114  1bda             SBB BX,DX
1018:c116  894eee           MOV word ptr [BP + -0x12],CX
1018:c119  895ef0           MOV word ptr [BP + -0x10],BX
1018:c11c  66b8e0010000     MOV EAX,0x1e0
1018:c122  662b46fc         SUB EAX,dword ptr [BP + -0x4]
1018:c126  668946ba         MOV dword ptr [BP + -0x46],EAX
1018:c12a  8b56bc           MOV DX,word ptr [BP + -0x44]
1018:c12d  3bda             CMP BX,DX
1018:c12f  7f18             JG 0x1018:c149
1018:c131  7c04             JL 0x1018:c137
1018:c133  3bc8             CMP CX,AX
1018:c135  7312             JNC 0x1018:c149
LAB_1018_c137:
1018:c137  2bc1             SUB AX,CX
1018:c139  1bd3             SBB DX,BX
1018:c13b  8946d2           MOV word ptr [BP + -0x2e],AX
1018:c13e  8956d4           MOV word ptr [BP + -0x2c],DX
1018:c141  668b46ba         MOV EAX,dword ptr [BP + -0x46]
1018:c145  668946ee         MOV dword ptr [BP + -0x12],EAX
LAB_1018_c149:
1018:c149  8bde             MOV BX,SI
1018:c14b  268b87aa75       MOV AX,word ptr ES:[BX + 0x75aa]
1018:c150  99               CWD
1018:c151  b9e001           MOV CX,0x1e0
1018:c154  33db             XOR BX,BX
1018:c156  2bc8             SUB CX,AX
1018:c158  1bda             SBB BX,DX
1018:c15a  894ede           MOV word ptr [BP + -0x22],CX
1018:c15d  895ee0           MOV word ptr [BP + -0x20],BX
1018:c160  b8e001           MOV AX,0x1e0
1018:c163  99               CWD
1018:c164  2b46e6           SUB AX,word ptr [BP + -0x1a]
1018:c167  1b56e8           SBB DX,word ptr [BP + -0x18]
1018:c16a  3bda             CMP BX,DX
1018:c16c  7c14             JL 0x1018:c182
1018:c16e  7f04             JG 0x1018:c174
1018:c170  3bc8             CMP CX,AX
1018:c172  760e             JBE 0x1018:c182
LAB_1018_c174:
1018:c174  66b8e0010000     MOV EAX,0x1e0
1018:c17a  662b46e6         SUB EAX,dword ptr [BP + -0x1a]
1018:c17e  668946de         MOV dword ptr [BP + -0x22],EAX
LAB_1018_c182:
1018:c182  668b46ea         MOV EAX,dword ptr [BP + -0x16]
1018:c186  663946d6         CMP dword ptr [BP + -0x2a],EAX
1018:c18a  0f8eb801         JLE 0x1018:c346
1018:c18e  668b46ee         MOV EAX,dword ptr [BP + -0x12]
1018:c192  663946de         CMP dword ptr [BP + -0x22],EAX
1018:c196  0f8eac01         JLE 0x1018:c346
1018:c19a  8b46d6           MOV AX,word ptr [BP + -0x2a]
1018:c19d  8b56d8           MOV DX,word ptr [BP + -0x28]
1018:c1a0  2b46ea           SUB AX,word ptr [BP + -0x16]
1018:c1a3  1b56ec           SBB DX,word ptr [BP + -0x14]
1018:c1a6  8946e6           MOV word ptr [BP + -0x1a],AX
1018:c1a9  8956e8           MOV word ptr [BP + -0x18],DX
1018:c1ac  8946c8           MOV word ptr [BP + -0x38],AX
1018:c1af  8b76de           MOV SI,word ptr [BP + -0x22]
1018:c1b2  2b76ee           SUB SI,word ptr [BP + -0x12]
1018:c1b5  8946b6           MOV word ptr [BP + -0x4a],AX
1018:c1b8  8956b8           MOV word ptr [BP + -0x48],DX
1018:c1bb  668b46da         MOV EAX,dword ptr [BP + -0x26]
1018:c1bf  66f76eee         IMUL dword ptr [BP + -0x12]
1018:c1c3  668bd0           MOV EDX,EAX
1018:c1c6  66c1ea10         SHR EDX,0x10
1018:c1ca  8e4608           MOV ES,word ptr [BP + 0x8]
1018:c1cd  2603855204       ADD AX,word ptr ES:[DI + 0x452]
1018:c1d2  83d200           ADC DX,0x0
1018:c1d5  b96800           MOV CX,0x68
1018:c1d8  d3e2             SHL DX,CL
1018:c1da  2603955404       ADD DX,word ptr ES:[DI + 0x454]
1018:c1df  8bc8             MOV CX,AX
1018:c1e1  8bda             MOV BX,DX
1018:c1e3  8b46ea           MOV AX,word ptr [BP + -0x16]
1018:c1e6  8b56ec           MOV DX,word ptr [BP + -0x14]
1018:c1e9  03c1             ADD AX,CX
1018:c1eb  83d200           ADC DX,0x0
1018:c1ee  b96800           MOV CX,0x68
1018:c1f1  d3e2             SHL DX,CL
1018:c1f3  03d3             ADD DX,BX
1018:c1f5  8946f6           MOV word ptr [BP + -0xa],AX
1018:c1f8  8956f8           MOV word ptr [BP + -0x8],DX
1018:c1fb  668b46da         MOV EAX,dword ptr [BP + -0x26]
1018:c1ff  662b46b6         SUB EAX,dword ptr [BP + -0x4a]
1018:c203  668946f2         MOV dword ptr [BP + -0xe],EAX
1018:c207  8d9d684b         LEA BX,[DI + 0x4b68]
1018:c20b  035ec4           ADD BX,word ptr [BP + -0x3c]
1018:c20e  66268b07         MOV EAX,dword ptr ES:[BX]
1018:c212  668946fa         MOV dword ptr [BP + -0x6],EAX
1018:c216  8d9da84e         LEA BX,[DI + 0x4ea8]
1018:c21a  035ec2           ADD BX,word ptr [BP + -0x3e]
1018:c21d  26f60720         TEST byte ptr ES:[BX],0x20
1018:c221  7433             JZ 0x1018:c256
1018:c223  668b46e2         MOV EAX,dword ptr [BP + -0x1e]
1018:c227  66f76ed2         IMUL dword ptr [BP + -0x2e]
1018:c22b  660346ce         ADD EAX,dword ptr [BP + -0x32]
1018:c22f  668bd0           MOV EDX,EAX
1018:c232  66c1ea10         SHR EDX,0x10
1018:c236  2bdb             SUB BX,BX
1018:c238  8bc8             MOV CX,AX
1018:c23a  014efa           ADD word ptr [BP + -0x6],CX
1018:c23d  13da             ADC BX,DX
1018:c23f  b96800           MOV CX,0x68
1018:c242  d3e3             SHL BX,CL
1018:c244  015efc           ADD word ptr [BP + -0x4],BX
1018:c247  8b46e2           MOV AX,word ptr [BP + -0x1e]
1018:c24a  8b56e4           MOV DX,word ptr [BP + -0x1c]
1018:c24d  2b46e6           SUB AX,word ptr [BP + -0x1a]
1018:c250  1b56e8           SBB DX,word ptr [BP + -0x18]
1018:c253  eb3e             JMP 0x1018:c293
LAB_1018_c256:
1018:c256  668b46ca         MOV EAX,dword ptr [BP + -0x36]
1018:c25a  662b46d2         SUB EAX,dword ptr [BP + -0x2e]
1018:c25e  6648             DEC EAX
1018:c260  66f76ee2         IMUL dword ptr [BP + -0x1e]
1018:c264  660346ce         ADD EAX,dword ptr [BP + -0x32]
1018:c268  668bd0           MOV EDX,EAX
1018:c26b  66c1ea10         SHR EDX,0x10
1018:c26f  2bdb             SUB BX,BX
1018:c271  8bc8             MOV CX,AX
1018:c273  014efa           ADD word ptr [BP + -0x6],CX
1018:c276  13da             ADC BX,DX
1018:c278  b96800           MOV CX,0x68
1018:c27b  d3e3             SHL BX,CL
1018:c27d  015efc           ADD word ptr [BP + -0x4],BX
1018:c280  8b46e2           MOV AX,word ptr [BP + -0x1e]
1018:c283  8b56e4           MOV DX,word ptr [BP + -0x1c]
1018:c286  0346e6           ADD AX,word ptr [BP + -0x1a]
1018:c289  1356e8           ADC DX,word ptr [BP + -0x18]
1018:c28c  f7d8             NEG AX
1018:c28e  83d200           ADC DX,0x0
1018:c291  f7da             NEG DX
LAB_1018_c293:
1018:c293  8946ee           MOV word ptr [BP + -0x12],AX
1018:c296  8956f0           MOV word ptr [BP + -0x10],DX
1018:c299  0bf6             OR SI,SI
1018:c29b  0f8e9d00         JLE 0x1018:c33c
1018:c29f  8976ea           MOV word ptr [BP + -0x16],SI
LAB_1018_c2a2:
1018:c2a2  837ec800         CMP word ptr [BP + -0x38],0x0
1018:c2a6  7e67             JLE 0x1018:c30f
1018:c2a8  8b76c8           MOV SI,word ptr [BP + -0x38]
1018:c2ab  8b7e06           MOV DI,word ptr [BP + 0x6]
LAB_1018_c2ae:
1018:c2ae  c45efa           LES BX,[BP + -0x6]
1018:c2b1  8346fa01         ADD word ptr [BP + -0x6],0x1
1018:c2b5  7305             JNC 0x1018:c2bc
1018:c2b7  8146fc6c00       ADD word ptr [BP + -0x4],0x6c
LAB_1018_c2bc:
1018:c2bc  268a07           MOV AL,byte ptr ES:[BX]
1018:c2bf  8846ff           MOV byte ptr [BP + -0x1],AL
1018:c2c2  0ac0             OR AL,AL
1018:c2c4  743a             JZ 0x1018:c300
1018:c2c6  3cf6             CMP AL,0xf6
1018:c2c8  7220             JC 0x1018:c2ea
1018:c2ca  c45ef6           LES BX,[BP + -0xa]
1018:c2cd  2ae4             SUB AH,AH
1018:c2cf  268a07           MOV AL,byte ptr ES:[BX]
1018:c2d2  8a7eff           MOV BH,byte ptr [BP + -0x1]
1018:c2d5  2adb             SUB BL,BL
1018:c2d7  8b4e08           MOV CX,word ptr [BP + 0x8]
1018:c2da  8ec1             MOV ES,CX
1018:c2dc  03df             ADD BX,DI
1018:c2de  81c31e29         ADD BX,0x291e
1018:c2e2  03d8             ADD BX,AX
1018:c2e4  268a07           MOV AL,byte ptr ES:[BX]
1018:c2e7  8846ff           MOV byte ptr [BP + -0x1],AL
LAB_1018_c2ea:
1018:c2ea  8a46ff           MOV AL,byte ptr [BP + -0x1]
1018:c2ed  c45ef6           LES BX,[BP + -0xa]
1018:c2f0  8346f601         ADD word ptr [BP + -0xa],0x1
1018:c2f4  7305             JNC 0x1018:c2fb
1018:c2f6  8146f86c00       ADD word ptr [BP + -0x8],0x6c
LAB_1018_c2fb:
1018:c2fb  268807           MOV byte ptr ES:[BX],AL
1018:c2fe  eb0c             JMP 0x1018:c30c
LAB_1018_c300:
1018:c300  8346f601         ADD word ptr [BP + -0xa],0x1
1018:c304  1bc0             SBB AX,AX
1018:c306  256c00           AND AX,0x6c
1018:c309  0146f8           ADD word ptr [BP + -0x8],AX
LAB_1018_c30c:
1018:c30c  4e               DEC SI
1018:c30d  759f             JNZ 0x1018:c2ae
LAB_1018_c30f:
1018:c30f  2bc0             SUB AX,AX
1018:c311  8b4ef2           MOV CX,word ptr [BP + -0xe]
1018:c314  014ef6           ADD word ptr [BP + -0xa],CX
1018:c317  1346f4           ADC AX,word ptr [BP + -0xc]
1018:c31a  b96800           MOV CX,0x68
1018:c31d  d3e0             SHL AX,CL
1018:c31f  0146f8           ADD word ptr [BP + -0x8],AX
1018:c322  2bc0             SUB AX,AX
1018:c324  8b4eee           MOV CX,word ptr [BP + -0x12]
1018:c327  014efa           ADD word ptr [BP + -0x6],CX
1018:c32a  1346f0           ADC AX,word ptr [BP + -0x10]
1018:c32d  b96800           MOV CX,0x68
1018:c330  d3e0             SHL AX,CL
1018:c332  0146fc           ADD word ptr [BP + -0x4],AX
1018:c335  ff4eea           DEC word ptr [BP + -0x16]
1018:c338  0f8566ff         JNZ 0x1018:c2a2
LAB_1018_c33c:
1018:c33c  b80100           MOV AX,0x1
1018:c33f  5e               POP SI
1018:c340  5f               POP DI
1018:c341  c9               LEAVE
1018:c342  ca0a00           RETF 0xa
LAB_1018_c346:
1018:c346  b8ffff           MOV AX,0xffff
1018:c349  5e               POP SI
1018:c34a  5f               POP DI
1018:c34b  c9               LEAVE
1018:c34c  ca0a00           RETF 0xa

; ==== stage_InvalidateSlot ====
1018:c350  c83e0000         ENTER 0x3e,0x0
1018:c354  57               PUSH DI
1018:c355  56               PUSH SI
1018:c356  c47e06           LES DI,[BP + 0x6]
1018:c359  8b760a           MOV SI,word ptr [BP + 0xa]
1018:c35c  8bc6             MOV AX,SI
1018:c35e  03c6             ADD AX,SI
1018:c360  8946ea           MOV word ptr [BP + -0x16],AX
1018:c363  8d9d8853         LEA BX,[DI + 0x5388]
1018:c367  03d8             ADD BX,AX
1018:c369  66260fbf07       MOVSX EAX,word ptr ES:[BX]
1018:c36e  668946fc         MOV dword ptr [BP + -0x4],EAX
1018:c372  8bdf             MOV BX,DI
1018:c374  035eea           ADD BX,word ptr [BP + -0x16]
1018:c377  26f687a94e10     TEST byte ptr ES:[BX + 0x4ea9],0x10
1018:c37d  741d             JZ 0x1018:c39c
1018:c37f  8bdf             MOV BX,DI
1018:c381  035eea           ADD BX,word ptr [BP + -0x16]
1018:c384  26f687a94e20     TEST byte ptr ES:[BX + 0x4ea9],0x20
1018:c38a  7410             JZ 0x1018:c39c
1018:c38c  8d9d5854         LEA BX,[DI + 0x5458]
1018:c390  035eea           ADD BX,word ptr [BP + -0x16]
1018:c393  66260fbf07       MOVSX EAX,word ptr ES:[BX]
1018:c398  660146fc         ADD dword ptr [BP + -0x4],EAX
LAB_1018_c39c:
1018:c39c  8bc6             MOV AX,SI
1018:c39e  c1e002           SHL AX,0x2
1018:c3a1  8d9d6865         LEA BX,[DI + 0x6568]
1018:c3a5  03d8             ADD BX,AX
1018:c3a7  8bcb             MOV CX,BX
1018:c3a9  8bdf             MOV BX,DI
1018:c3ab  897ede           MOV word ptr [BP + -0x22],DI
1018:c3ae  8c46e0           MOV word ptr [BP + -0x20],ES
1018:c3b1  81c3e86b         ADD BX,0x6be8
1018:c3b5  03d8             ADD BX,AX
1018:c3b7  6626ff37         PUSH dword ptr ES:[BX]
1018:c3bb  50               PUSH AX
1018:c3bc  268b07           MOV AX,word ptr ES:[BX]
1018:c3bf  8946da           MOV word ptr [BP + -0x26],AX
1018:c3c2  268b4702         MOV AX,word ptr ES:[BX + 0x2]
1018:c3c6  8946dc           MOV word ptr [BP + -0x24],AX
1018:c3c9  58               POP AX
1018:c3ca  8d9db852         LEA BX,[DI + 0x52b8]
1018:c3ce  035eea           ADD BX,word ptr [BP + -0x16]
1018:c3d1  8946d8           MOV word ptr [BP + -0x28],AX
1018:c3d4  66260fbf07       MOVSX EAX,word ptr ES:[BX]
1018:c3d9  6650             PUSH EAX
1018:c3db  894ed4           MOV word ptr [BP + -0x2c],CX
1018:c3de  8c46d6           MOV word ptr [BP + -0x2a],ES
1018:c3e1  6658             POP EAX
1018:c3e3  6659             POP ECX
1018:c3e5  66f7e9           IMUL ECX
1018:c3e8  c45ed4           LES BX,[BP + -0x2c]
1018:c3eb  668946d0         MOV dword ptr [BP + -0x30],EAX
1018:c3ef  66268b07         MOV EAX,dword ptr ES:[BX]
1018:c3f3  662b46d0         SUB EAX,dword ptr [BP + -0x30]
1018:c3f7  668946f4         MOV dword ptr [BP + -0xc],EAX
1018:c3fb  668946cc         MOV dword ptr [BP + -0x34],EAX
1018:c3ff  668b46da         MOV EAX,dword ptr [BP + -0x26]
1018:c403  66f76efc         IMUL dword ptr [BP + -0x4]
1018:c407  c45ede           LES BX,[BP + -0x22]
1018:c40a  81c30867         ADD BX,0x6708
1018:c40e  035ed8           ADD BX,word ptr [BP + -0x28]
1018:c411  668946c8         MOV dword ptr [BP + -0x38],EAX
1018:c415  66268b07         MOV EAX,dword ptr ES:[BX]
1018:c419  662b46c8         SUB EAX,dword ptr [BP + -0x38]
1018:c41d  668946f8         MOV dword ptr [BP + -0x8],EAX
1018:c421  66ff76da         PUSH dword ptr [BP + -0x26]
1018:c425  668bd0           MOV EDX,EAX
1018:c428  66c1ea10         SHR EDX,0x10
1018:c42c  8b5ede           MOV BX,word ptr [BP + -0x22]
1018:c42f  81c31851         ADD BX,0x5118
1018:c433  035eea           ADD BX,word ptr [BP + -0x16]
1018:c436  8bc8             MOV CX,AX
1018:c438  268b07           MOV AX,word ptr ES:[BX]
1018:c43b  8bda             MOV BX,DX
1018:c43d  99               CWD
1018:c43e  52               PUSH DX
1018:c43f  50               PUSH AX
1018:c440  894ec4           MOV word ptr [BP + -0x3c],CX
1018:c443  895ec6           MOV word ptr [BP + -0x3a],BX
1018:c446  6658             POP EAX
1018:c448  6659             POP ECX
1018:c44a  66f7e9           IMUL ECX
1018:c44d  660346cc         ADD EAX,dword ptr [BP + -0x34]
1018:c451  6605ff030000     ADD EAX,0x3ff
1018:c457  668946f0         MOV dword ptr [BP + -0x10],EAX
1018:c45b  c45ede           LES BX,[BP + -0x22]
1018:c45e  81c3e851         ADD BX,0x51e8
1018:c462  035eea           ADD BX,word ptr [BP + -0x16]
1018:c465  66260fbf07       MOVSX EAX,word ptr ES:[BX]
1018:c46a  66f76eda         IMUL dword ptr [BP + -0x26]
1018:c46e  660346c4         ADD EAX,dword ptr [BP + -0x3c]
1018:c472  6605ff030000     ADD EAX,0x3ff
1018:c478  668946ec         MOV dword ptr [BP + -0x14],EAX
1018:c47c  668b46cc         MOV EAX,dword ptr [BP + -0x34]
1018:c480  c45ede           LES BX,[BP + -0x22]
1018:c483  035ed8           ADD BX,word ptr [BP + -0x28]
1018:c486  66268987a868     MOV dword ptr ES:[BX + 0x68a8],EAX
1018:c48c  668b46f8         MOV EAX,dword ptr [BP + -0x8]
1018:c490  66268987486a     MOV dword ptr ES:[BX + 0x6a48],EAX
1018:c496  8b4ede           MOV CX,word ptr [BP + -0x22]
1018:c499  8b5ee0           MOV BX,word ptr [BP + -0x20]
1018:c49c  8bc6             MOV AX,SI
1018:c49e  c1e003           SHL AX,0x3
1018:c4a1  03c8             ADD CX,AX
1018:c4a3  894ee6           MOV word ptr [BP + -0x1a],CX
1018:c4a6  895ee8           MOV word ptr [BP + -0x18],BX
1018:c4a9  81c1a875         ADD CX,0x75a8
1018:c4ad  53               PUSH BX
1018:c4ae  51               PUSH CX
1018:c4af  8b46f4           MOV AX,word ptr [BP + -0xc]
1018:c4b2  8b56f6           MOV DX,word ptr [BP + -0xa]
1018:c4b5  8ac4             MOV AL,AH
1018:c4b7  8ae2             MOV AH,DL
1018:c4b9  8ad6             MOV DL,DH
1018:c4bb  02f6             ADD DH,DH
1018:c4bd  1af6             SBB DH,DH
1018:c4bf  d1fa             SAR DX,0x1
1018:c4c1  d1d8             RCR AX,0x1
1018:c4c3  d1fa             SAR DX,0x1
1018:c4c5  d1d8             RCR AX,0x1
1018:c4c7  8946e4           MOV word ptr [BP + -0x1c],AX
1018:c4ca  50               PUSH AX
1018:c4cb  8b46f8           MOV AX,word ptr [BP + -0x8]
1018:c4ce  8b56fa           MOV DX,word ptr [BP + -0x6]
1018:c4d1  8ac4             MOV AL,AH
1018:c4d3  8ae2             MOV AH,DL
1018:c4d5  8ad6             MOV DL,DH
1018:c4d7  02f6             ADD DH,DH
1018:c4d9  1af6             SBB DH,DH
1018:c4db  d1fa             SAR DX,0x1
1018:c4dd  d1d8             RCR AX,0x1
1018:c4df  d1fa             SAR DX,0x1
1018:c4e1  d1d8             RCR AX,0x1
1018:c4e3  8946e2           MOV word ptr [BP + -0x1e],AX
1018:c4e6  50               PUSH AX
1018:c4e7  668b46f0         MOV EAX,dword ptr [BP + -0x10]
1018:c4eb  66c1f80a         SAR EAX,0xa
1018:c4ef  668bd0           MOV EDX,EAX
1018:c4f2  66c1ea10         SHR EDX,0x10
1018:c4f6  50               PUSH AX
1018:c4f7  668b46ec         MOV EAX,dword ptr [BP + -0x14]
1018:c4fb  66c1f80a         SAR EAX,0xa
1018:c4ff  668bd0           MOV EDX,EAX
1018:c502  66c1ea10         SHR EDX,0x10
1018:c506  50               PUSH AX
1018:c507  9a4401f012       CALLF 0x12f0:0144
1018:c50c  0bf6             OR SI,SI
1018:c50e  7e68             JLE 0x1018:c578
1018:c510  8e4608           MOV ES,word ptr [BP + 0x8]
1018:c513  8bdf             MOV BX,DI
1018:c515  035eea           ADD BX,word ptr [BP + -0x16]
1018:c518  26f687a94e10     TEST byte ptr ES:[BX + 0x4ea9],0x10
1018:c51e  741e             JZ 0x1018:c53e
1018:c520  8bc6             MOV AX,SI
1018:c522  c1e002           SHL AX,0x2
1018:c525  8d9dc856         LEA BX,[DI + 0x56c8]
1018:c529  03d8             ADD BX,AX
1018:c52b  268b0f           MOV CX,word ptr ES:[BX]
1018:c52e  268b5702         MOV DX,word ptr ES:[BX + 0x2]
1018:c532  8bdf             MOV BX,DI
1018:c534  03d8             ADD BX,AX
1018:c536  26898f085a       MOV word ptr ES:[BX + 0x5a08],CX
1018:c53b  eb1a             JMP 0x1018:c557
LAB_1018_c53e:
1018:c53e  8d9d5854         LEA BX,[DI + 0x5458]
1018:c542  035eea           ADD BX,word ptr [BP + -0x16]
1018:c545  268b07           MOV AX,word ptr ES:[BX]
1018:c548  99               CWD
1018:c549  8bdf             MOV BX,DI
1018:c54b  8bce             MOV CX,SI
1018:c54d  c1e102           SHL CX,0x2
1018:c550  03d9             ADD BX,CX
1018:c552  268987085a       MOV word ptr ES:[BX + 0x5a08],AX
LAB_1018_c557:
1018:c557  2689970a5a       MOV word ptr ES:[BX + 0x5a0a],DX
1018:c55c  56               PUSH SI
1018:c55d  8bc6             MOV AX,SI
1018:c55f  c1e002           SHL AX,0x2
1018:c562  8bdf             MOV BX,DI
1018:c564  8e4608           MOV ES,word ptr [BP + 0x8]
1018:c567  81c3085a         ADD BX,0x5a08
1018:c56b  03d8             ADD BX,AX
1018:c56d  6626ff37         PUSH dword ptr ES:[BX]
1018:c571  06               PUSH ES
1018:c572  57               PUSH DI
1018:c573  9aa6c71810       CALLF 0x1018:c7a6
LAB_1018_c578:
1018:c578  8e4608           MOV ES,word ptr [BP + 0x8]
1018:c57b  8d9d3873         LEA BX,[DI + 0x7338]
1018:c57f  035eea           ADD BX,word ptr [BP + -0x16]
1018:c582  268a07           MOV AL,byte ptr ES:[BX]
1018:c585  250100           AND AX,0x1
1018:c588  8946c2           MOV word ptr [BP + -0x3e],AX
1018:c58b  0bc0             OR AX,AX
1018:c58d  0f84fb01         JZ 0x1018:c78c
1018:c591  8bc6             MOV AX,SI
1018:c593  c1e002           SHL AX,0x2
1018:c596  8d9d286f         LEA BX,[DI + 0x6f28]
1018:c59a  03d8             ADD BX,AX
1018:c59c  6626833f00       CMP dword ptr ES:[BX],0x0
1018:c5a1  0f84e701         JZ 0x1018:c78c
1018:c5a5  8d9d9871         LEA BX,[DI + 0x7198]
1018:c5a9  035eea           ADD BX,word ptr [BP + -0x16]
1018:c5ac  268b07           MOV AX,word ptr ES:[BX]
1018:c5af  0346e4           ADD AX,word ptr [BP + -0x1c]
1018:c5b2  8946ec           MOV word ptr [BP + -0x14],AX
1018:c5b5  8d9d6872         LEA BX,[DI + 0x7268]
1018:c5b9  035eea           ADD BX,word ptr [BP + -0x16]
1018:c5bc  268b07           MOV AX,word ptr ES:[BX]
1018:c5bf  0346e2           ADD AX,word ptr [BP + -0x1e]
1018:c5c2  8946ee           MOV word ptr [BP + -0x12],AX
1018:c5c5  c746fe0000       MOV word ptr [BP + -0x2],0x0
1018:c5ca  837ec200         CMP word ptr [BP + -0x3e],0x0
1018:c5ce  0f84bc00         JZ 0x1018:c68e
1018:c5d2  8bc6             MOV AX,SI
1018:c5d4  c1e002           SHL AX,0x2
1018:c5d7  8d9d286f         LEA BX,[DI + 0x6f28]
1018:c5db  03d8             ADD BX,AX
1018:c5dd  6626833f00       CMP dword ptr ES:[BX],0x0
1018:c5e2  0f84a800         JZ 0x1018:c68e
1018:c5e6  8d9dc870         LEA BX,[DI + 0x70c8]
1018:c5ea  035eea           ADD BX,word ptr [BP + -0x16]
1018:c5ed  8bc6             MOV AX,SI
1018:c5ef  268b0f           MOV CX,word ptr ES:[BX]
1018:c5f2  c1e002           SHL AX,0x2
1018:c5f5  8d9d286f         LEA BX,[DI + 0x6f28]
1018:c5f9  03d8             ADD BX,AX
1018:c5fb  268b07           MOV AX,word ptr ES:[BX]
1018:c5fe  268b5702         MOV DX,word ptr ES:[BX + 0x2]
1018:c602  8956f2           MOV word ptr [BP + -0xe],DX
1018:c605  33db             XOR BX,BX
1018:c607  895ef8           MOV word ptr [BP + -0x8],BX
1018:c60a  895efe           MOV word ptr [BP + -0x2],BX
1018:c60d  0bd0             OR DX,AX
1018:c60f  7413             JZ 0x1018:c624
1018:c611  8b56f2           MOV DX,word ptr [BP + -0xe]
1018:c614  8946fa           MOV word ptr [BP + -0x6],AX
1018:c617  8956fc           MOV word ptr [BP + -0x4],DX
1018:c61a  83f901           CMP CX,0x1
1018:c61d  750b             JNZ 0x1018:c62a
1018:c61f  b8ee00           MOV AX,0xee
1018:c622  eb09             JMP 0x1018:c62d
LAB_1018_c624:
1018:c624  8b56f8           MOV DX,word ptr [BP + -0x8]
1018:c627  eb62             JMP 0x1018:c68b
LAB_1018_c62a:
1018:c62a  b8b001           MOV AX,0x1b0
LAB_1018_c62d:
1018:c62d  8cd2             MOV DX,SS
1018:c62f  8946f4           MOV word ptr [BP + -0xc],AX
1018:c632  8eda             MOV DS,DX
1018:c634  8b4efe           MOV CX,word ptr [BP + -0x2]
1018:c637  8b7efa           MOV DI,word ptr [BP + -0x6]
1018:c63a  8c56f6           MOV word ptr [BP + -0xa],SS
1018:c63d  8e46fc           MOV ES,word ptr [BP + -0x4]
LAB_1018_c640:
1018:c640  8bdf             MOV BX,DI
1018:c642  47               INC DI
1018:c643  268a1f           MOV BL,byte ptr ES:[BX]
1018:c646  2aff             SUB BH,BH
1018:c648  83fb20           CMP BX,0x20
1018:c64b  7c19             JL 0x1018:c666
1018:c64d  83fb7f           CMP BX,0x7f
1018:c650  7d14             JGE 0x1018:c666
1018:c652  8bf3             MOV SI,BX
1018:c654  03f3             ADD SI,BX
1018:c656  0376f4           ADD SI,word ptr [BP + -0xc]
1018:c659  83ee40           SUB SI,0x40
1018:c65c  8b4402           MOV AX,word ptr [SI + 0x2]
1018:c65f  2b04             SUB AX,word ptr [SI]
1018:c661  03c8             ADD CX,AX
1018:c663  eb10             JMP 0x1018:c675
LAB_1018_c666:
1018:c666  83fb0a           CMP BX,0xa
1018:c669  750a             JNZ 0x1018:c675
1018:c66b  394ef8           CMP word ptr [BP + -0x8],CX
1018:c66e  7d03             JGE 0x1018:c673
1018:c670  894ef8           MOV word ptr [BP + -0x8],CX
LAB_1018_c673:
1018:c673  33c9             XOR CX,CX
LAB_1018_c675:
1018:c675  0bdb             OR BX,BX
1018:c677  75c7             JNZ 0x1018:c640
1018:c679  8b56f8           MOV DX,word ptr [BP + -0x8]
1018:c67c  8e4608           MOV ES,word ptr [BP + 0x8]
1018:c67f  3bca             CMP CX,DX
1018:c681  7e02             JLE 0x1018:c685
1018:c683  8bd1             MOV DX,CX
LAB_1018_c685:
1018:c685  8b7e06           MOV DI,word ptr [BP + 0x6]
1018:c688  8b760a           MOV SI,word ptr [BP + 0xa]
LAB_1018_c68b:
1018:c68b  8956fe           MOV word ptr [BP + -0x2],DX
LAB_1018_c68e:
1018:c68e  8b46fe           MOV AX,word ptr [BP + -0x2]
1018:c691  8946f8           MOV word ptr [BP + -0x8],AX
1018:c694  33c0             XOR AX,AX
1018:c696  8946f6           MOV word ptr [BP + -0xa],AX
1018:c699  8946fc           MOV word ptr [BP + -0x4],AX
1018:c69c  c746fe0100       MOV word ptr [BP + -0x2],0x1
1018:c6a1  3946c2           CMP word ptr [BP + -0x3e],AX
1018:c6a4  743c             JZ 0x1018:c6e2
1018:c6a6  8bc6             MOV AX,SI
1018:c6a8  c1e002           SHL AX,0x2
1018:c6ab  8d9d286f         LEA BX,[DI + 0x6f28]
1018:c6af  03d8             ADD BX,AX
1018:c6b1  6626833f00       CMP dword ptr ES:[BX],0x0
1018:c6b6  742a             JZ 0x1018:c6e2
1018:c6b8  8bc6             MOV AX,SI
1018:c6ba  c1e002           SHL AX,0x2
1018:c6bd  8d9d286f         LEA BX,[DI + 0x6f28]
1018:c6c1  03d8             ADD BX,AX
1018:c6c3  26c50f           LDS CX,ES:[BX]
1018:c6c6  8b5efe           MOV BX,word ptr [BP + -0x2]
1018:c6c9  8bf9             MOV DI,CX
LAB_1018_c6cb:
1018:c6cb  8bf7             MOV SI,DI
1018:c6cd  47               INC DI
1018:c6ce  8a0c             MOV CL,byte ptr [SI]
1018:c6d0  2aed             SUB CH,CH
1018:c6d2  83f920           CMP CX,0x20
1018:c6d5  7c0f             JL 0x1018:c6e6
1018:c6d7  83f97f           CMP CX,0x7f
1018:c6da  7d0a             JGE 0x1018:c6e6
1018:c6dc  895ef6           MOV word ptr [BP + -0xa],BX
1018:c6df  eb0b             JMP 0x1018:c6ec
LAB_1018_c6e2:
1018:c6e2  16               PUSH SS
1018:c6e3  1f               POP DS
1018:c6e4  eb30             JMP 0x1018:c716
LAB_1018_c6e6:
1018:c6e6  83f90a           CMP CX,0xa
1018:c6e9  7501             JNZ 0x1018:c6ec
1018:c6eb  43               INC BX
LAB_1018_c6ec:
1018:c6ec  0bc9             OR CX,CX
1018:c6ee  75db             JNZ 0x1018:c6cb
1018:c6f0  16               PUSH SS
1018:c6f1  1f               POP DS
1018:c6f2  8b5e06           MOV BX,word ptr [BP + 0x6]
1018:c6f5  81c3c870         ADD BX,0x70c8
1018:c6f9  8b76ea           MOV SI,word ptr [BP + -0x16]
1018:c6fc  26833801         CMP word ptr ES:[BX + SI],0x1
1018:c700  750a             JNZ 0x1018:c70c
1018:c702  8b46f6           MOV AX,word ptr [BP + -0xa]
1018:c705  f72eec00         IMUL word ptr [0xec]
1018:c709  eb08             JMP 0x1018:c713
LAB_1018_c70c:
1018:c70c  8b46f6           MOV AX,word ptr [BP + -0xa]
1018:c70f  f72eae01         IMUL word ptr [0x1ae]
LAB_1018_c713:
1018:c713  8946fc           MOV word ptr [BP + -0x4],AX
LAB_1018_c716:
1018:c716  8b46fc           MOV AX,word ptr [BP + -0x4]
1018:c719  8946fe           MOV word ptr [BP + -0x2],AX
1018:c71c  8b5e06           MOV BX,word ptr [BP + 0x6]
1018:c71f  81c33873         ADD BX,0x7338
1018:c723  8b76ea           MOV SI,word ptr [BP + -0x16]
1018:c726  26f60008         TEST byte ptr ES:[BX + SI],0x8
1018:c72a  7408             JZ 0x1018:c734
1018:c72c  8b76ec           MOV SI,word ptr [BP + -0x14]
1018:c72f  2b76f8           SUB SI,word ptr [BP + -0x8]
1018:c732  eb1d             JMP 0x1018:c751
LAB_1018_c734:
1018:c734  8b76ec           MOV SI,word ptr [BP + -0x14]
1018:c737  8b5e06           MOV BX,word ptr [BP + 0x6]
1018:c73a  81c33873         ADD BX,0x7338
1018:c73e  8b7eea           MOV DI,word ptr [BP + -0x16]
1018:c741  26f60102         TEST byte ptr ES:[BX + DI],0x2
1018:c745  740a             JZ 0x1018:c751
1018:c747  8b46f8           MOV AX,word ptr [BP + -0x8]
1018:c74a  99               CWD
1018:c74b  2bc2             SUB AX,DX
1018:c74d  d1f8             SAR AX,0x1
1018:c74f  2bf0             SUB SI,AX
LAB_1018_c751:
1018:c751  8b5e06           MOV BX,word ptr [BP + 0x6]
1018:c754  81c33873         ADD BX,0x7338
1018:c758  8b7eea           MOV DI,word ptr [BP + -0x16]
1018:c75b  26f60104         TEST byte ptr ES:[BX + DI],0x4
1018:c75f  740b             JZ 0x1018:c76c
1018:c761  8b46fe           MOV AX,word ptr [BP + -0x2]
1018:c764  99               CWD
1018:c765  2bc2             SUB AX,DX
1018:c767  d1f8             SAR AX,0x1
1018:c769  2946ee           SUB word ptr [BP + -0x12],AX
LAB_1018_c76c:
1018:c76c  668b46e6         MOV EAX,dword ptr [BP + -0x1a]
1018:c770  05287c           ADD AX,0x7c28
1018:c773  6650             PUSH EAX
1018:c775  56               PUSH SI
1018:c776  ff76ee           PUSH word ptr [BP + -0x12]
1018:c779  0376f8           ADD SI,word ptr [BP + -0x8]
1018:c77c  56               PUSH SI
1018:c77d  8b46fe           MOV AX,word ptr [BP + -0x2]
1018:c780  0346ee           ADD AX,word ptr [BP + -0x12]
1018:c783  50               PUSH AX
1018:c784  9a4401f012       CALLF 0x12f0:0144
1018:c789  eb11             JMP 0x1018:c79c
LAB_1018_c78c:
1018:c78c  16               PUSH SS
1018:c78d  1f               POP DS
1018:c78e  668b46e6         MOV EAX,dword ptr [BP + -0x1a]
1018:c792  05287c           ADD AX,0x7c28
1018:c795  6650             PUSH EAX
1018:c797  9a4801f012       CALLF 0x12f0:0148
LAB_1018_c79c:
1018:c79c  b80100           MOV AX,0x1
1018:c79f  5e               POP SI
1018:c7a0  5f               POP DI
1018:c7a1  c9               LEAVE
1018:c7a2  ca0600           RETF 0x6

; ==== stage_SetSlotDrawOrder ====
1018:c7a6  c8100000         ENTER 0x10,0x0
1018:c7aa  57               PUSH DI
1018:c7ab  56               PUSH SI
1018:c7ac  8e4608           MOV ES,word ptr [BP + 0x8]
1018:c7af  8b5e06           MOV BX,word ptr [BP + 0x6]
1018:c7b2  2683bf040500     CMP word ptr ES:[BX + 0x504],0x0
1018:c7b8  750a             JNZ 0x1018:c7c4
1018:c7ba  33c0             XOR AX,AX
1018:c7bc  16               PUSH SS
1018:c7bd  1f               POP DS
1018:c7be  5e               POP SI
1018:c7bf  5f               POP DI
1018:c7c0  c9               LEAVE
1018:c7c1  ca0a00           RETF 0xa
LAB_1018_c7c4:
1018:c7c4  8b7e0e           MOV DI,word ptr [BP + 0xe]
1018:c7c7  0bff             OR DI,DI
1018:c7c9  0f8c1501         JL 0x1018:c8e2
1018:c7cd  83ff68           CMP DI,0x68
1018:c7d0  0f8d0e01         JGE 0x1018:c8e2
1018:c7d4  33f6             XOR SI,SI
1018:c7d6  8976f8           MOV word ptr [BP + -0x8],SI
1018:c7d9  8bcb             MOV CX,BX
1018:c7db  2639bfd874       CMP word ptr ES:[BX + 0x74d8],DI
1018:c7e0  7504             JNZ 0x1018:c7e6
1018:c7e2  8bce             MOV CX,SI
1018:c7e4  eb15             JMP 0x1018:c7fb
LAB_1018_c7e6:
1018:c7e6  8bc1             MOV AX,CX
1018:c7e8  05d874           ADD AX,0x74d8
1018:c7eb  8cc2             MOV DX,ES
1018:c7ed  8eda             MOV DS,DX
1018:c7ef  8bd8             MOV BX,AX
1018:c7f1  8bce             MOV CX,SI
LAB_1018_c7f3:
1018:c7f3  41               INC CX
1018:c7f4  83c302           ADD BX,0x2
1018:c7f7  393f             CMP word ptr [BX],DI
1018:c7f9  75f8             JNZ 0x1018:c7f3
LAB_1018_c7fb:
1018:c7fb  8b7e06           MOV DI,word ptr [BP + 0x6]
1018:c7fe  83f967           CMP CX,0x67
1018:c801  7d54             JGE 0x1018:c857
1018:c803  8bc1             MOV AX,CX
1018:c805  03c1             ADD AX,CX
1018:c807  03c7             ADD AX,DI
1018:c809  05da74           ADD AX,0x74da
1018:c80c  8cc2             MOV DX,ES
1018:c80e  8bd8             MOV BX,AX
1018:c810  8eda             MOV DS,DX
LAB_1018_c812:
1018:c812  8b37             MOV SI,word ptr [BX]
1018:c814  c1e602           SHL SI,0x2
1018:c817  03f7             ADD SI,DI
1018:c819  66268b84886d     MOV EAX,dword ptr ES:[SI + 0x6d88]
1018:c81f  668946f4         MOV dword ptr [BP + -0xc],EAX
1018:c823  663b460a         CMP EAX,dword ptr [BP + 0xa]
1018:c827  7c13             JL 0x1018:c83c
1018:c829  668b460a         MOV EAX,dword ptr [BP + 0xa]
1018:c82d  663946f4         CMP dword ptr [BP + -0xc],EAX
1018:c831  7524             JNZ 0x1018:c857
1018:c833  8b07             MOV AX,word ptr [BX]
1018:c835  8d77fe           LEA SI,[BX + -0x2]
1018:c838  3904             CMP word ptr [SI],AX
1018:c83a  7e1b             JLE 0x1018:c857
LAB_1018_c83c:
1018:c83c  8b07             MOV AX,word ptr [BX]
1018:c83e  8d77fe           LEA SI,[BX + -0x2]
1018:c841  41               INC CX
1018:c842  8904             MOV word ptr [SI],AX
1018:c844  83c302           ADD BX,0x2
1018:c847  8b460e           MOV AX,word ptr [BP + 0xe]
1018:c84a  8947fe           MOV word ptr [BX + -0x2],AX
1018:c84d  c746f80100       MOV word ptr [BP + -0x8],0x1
1018:c852  83f967           CMP CX,0x67
1018:c855  7cbb             JL 0x1018:c812
LAB_1018_c857:
1018:c857  0bc9             OR CX,CX
1018:c859  7e4e             JLE 0x1018:c8a9
1018:c85b  8bc1             MOV AX,CX
1018:c85d  03c1             ADD AX,CX
1018:c85f  03c7             ADD AX,DI
1018:c861  05d674           ADD AX,0x74d6
1018:c864  8cc2             MOV DX,ES
1018:c866  8bd8             MOV BX,AX
1018:c868  8eda             MOV DS,DX
LAB_1018_c86a:
1018:c86a  8b37             MOV SI,word ptr [BX]
1018:c86c  c1e602           SHL SI,0x2
1018:c86f  03f7             ADD SI,DI
1018:c871  66268b84886d     MOV EAX,dword ptr ES:[SI + 0x6d88]
1018:c877  668946f0         MOV dword ptr [BP + -0x10],EAX
1018:c87b  663b460a         CMP EAX,dword ptr [BP + 0xa]
1018:c87f  7f11             JG 0x1018:c892
1018:c881  668b460a         MOV EAX,dword ptr [BP + 0xa]
1018:c885  663946f0         CMP dword ptr [BP + -0x10],EAX
1018:c889  751e             JNZ 0x1018:c8a9
1018:c88b  8b07             MOV AX,word ptr [BX]
1018:c88d  394702           CMP word ptr [BX + 0x2],AX
1018:c890  7d17             JGE 0x1018:c8a9
LAB_1018_c892:
1018:c892  8b07             MOV AX,word ptr [BX]
1018:c894  894702           MOV word ptr [BX + 0x2],AX
1018:c897  49               DEC CX
1018:c898  8b460e           MOV AX,word ptr [BP + 0xe]
1018:c89b  8907             MOV word ptr [BX],AX
1018:c89d  83eb02           SUB BX,0x2
1018:c8a0  c746f80100       MOV word ptr [BP + -0x8],0x1
1018:c8a5  0bc9             OR CX,CX
1018:c8a7  7fc1             JG 0x1018:c86a
LAB_1018_c8a9:
1018:c8a9  16               PUSH SS
1018:c8aa  1f               POP DS
1018:c8ab  8b760e           MOV SI,word ptr [BP + 0xe]
1018:c8ae  c1e602           SHL SI,0x2
1018:c8b1  8bdf             MOV BX,DI
1018:c8b3  668b460a         MOV EAX,dword ptr [BP + 0xa]
1018:c8b7  66268980886d     MOV dword ptr ES:[BX + SI + 0x6d88],EAX
1018:c8bd  837ef800         CMP word ptr [BP + -0x8],0x0
1018:c8c1  7415             JZ 0x1018:c8d8
1018:c8c3  81c3a84e         ADD BX,0x4ea8
1018:c8c7  8b760e           MOV SI,word ptr [BP + 0xe]
1018:c8ca  03f6             ADD SI,SI
1018:c8cc  268b00           MOV AX,word ptr ES:[BX + SI]
1018:c8cf  8bdf             MOV BX,DI
1018:c8d1  0c02             OR AL,0x2
1018:c8d3  268980a84e       MOV word ptr ES:[BX + SI + 0x4ea8],AX
LAB_1018_c8d8:
1018:c8d8  b80100           MOV AX,0x1
1018:c8db  5e               POP SI
1018:c8dc  5f               POP DI
1018:c8dd  c9               LEAVE
1018:c8de  ca0a00           RETF 0xa
LAB_1018_c8e2:
1018:c8e2  16               PUSH SS
1018:c8e3  1f               POP DS
1018:c8e4  33c0             XOR AX,AX
1018:c8e6  5e               POP SI
1018:c8e7  5f               POP DI
1018:c8e8  c9               LEAVE
1018:c8e9  ca0a00           RETF 0xa

; ==== sprite_DrawRawVariant ====
1018:c8ec  c84a0000         ENTER 0x4a,0x0
1018:c8f0  57               PUSH DI
1018:c8f1  56               PUSH SI
1018:c8f2  c47e06           LES DI,[BP + 0x6]
1018:c8f5  8b5e0e           MOV BX,word ptr [BP + 0xe]
1018:c8f8  8bf7             MOV SI,DI
1018:c8fa  8bc3             MOV AX,BX
1018:c8fc  c1e002           SHL AX,0x2
1018:c8ff  03f0             ADD SI,AX
1018:c901  8946c2           MOV word ptr [BP + -0x3e],AX
1018:c904  662683bc084d00   CMP dword ptr ES:[SI + 0x4d08],0x0
1018:c90b  750b             JNZ 0x1018:c918
LAB_1018_c90d:
1018:c90d  b8ffff           MOV AX,0xffff
1018:c910  16               PUSH SS
1018:c911  1f               POP DS
1018:c912  5e               POP SI
1018:c913  5f               POP DI
1018:c914  c9               LEAVE
1018:c915  ca0a00           RETF 0xa
LAB_1018_c918:
1018:c918  8db5e86b         LEA SI,[DI + 0x6be8]
1018:c91c  0376c2           ADD SI,word ptr [BP + -0x3e]
1018:c91f  6626833c00       CMP dword ptr ES:[SI],0x0
1018:c924  7ee7             JLE 0x1018:c90d
1018:c926  8db5e86b         LEA SI,[DI + 0x6be8]
1018:c92a  0376c2           ADD SI,word ptr [BP + -0x3e]
1018:c92d  66268b04         MOV EAX,dword ptr ES:[SI]
1018:c931  268b5402         MOV DX,word ptr ES:[SI + 0x2]
1018:c935  668946f4         MOV dword ptr [BP + -0xc],EAX
1018:c939  83fa00           CMP DX,0x0
1018:c93c  7d07             JGE 0x1018:c945
1018:c93e  662bc0           SUB EAX,EAX
1018:c941  668946f4         MOV dword ptr [BP + -0xc],EAX
LAB_1018_c945:
1018:c945  837ef600         CMP word ptr [BP + -0xa],0x0
1018:c949  7c0f             JL 0x1018:c95a
1018:c94b  7f05             JG 0x1018:c952
1018:c94d  3dff0f           CMP AX,0xfff
1018:c950  7608             JBE 0x1018:c95a
LAB_1018_c952:
1018:c952  66c746f4ff0f0000 MOV dword ptr [BP + -0xc],0xfff
LAB_1018_c95a:
1018:c95a  668b46f4         MOV EAX,dword ptr [BP + -0xc]
1018:c95e  8b56f6           MOV DX,word ptr [BP + -0xa]
1018:c961  662639850e05     CMP dword ptr ES:[DI + 0x50e],EAX
1018:c967  743c             JZ 0x1018:c9a5
1018:c969  8946fc           MOV word ptr [BP + -0x4],AX
1018:c96c  8956fe           MOV word ptr [BP + -0x2],DX
1018:c96f  2689850e05       MOV word ptr ES:[DI + 0x50e],AX
1018:c974  2689951005       MOV word ptr ES:[DI + 0x510],DX
1018:c979  8d851e05         LEA AX,[DI + 0x51e]
1018:c97d  8cc2             MOV DX,ES
1018:c97f  8eda             MOV DS,DX
1018:c981  c746f28000       MOV word ptr [BP + -0xe],0x80
1018:c986  8946f8           MOV word ptr [BP + -0x8],AX
1018:c989  8bf0             MOV SI,AX
1018:c98b  8b4ef2           MOV CX,word ptr [BP + -0xe]
LAB_1018_c98e:
1018:c98e  668b46fc         MOV EAX,dword ptr [BP + -0x4]
1018:c992  668904           MOV dword ptr [SI],EAX
1018:c995  66268b850e05     MOV EAX,dword ptr ES:[DI + 0x50e]
1018:c99b  660146fc         ADD dword ptr [BP + -0x4],EAX
1018:c99f  83c604           ADD SI,0x4
1018:c9a2  49               DEC CX
1018:c9a3  75e9             JNZ 0x1018:c98e
LAB_1018_c9a5:
1018:c9a5  16               PUSH SS
1018:c9a6  1f               POP DS
1018:c9a7  8bdf             MOV BX,DI
1018:c9a9  8e4608           MOV ES,word ptr [BP + 0x8]
1018:c9ac  81c3486a         ADD BX,0x6a48
1018:c9b0  8b76c2           MOV SI,word ptr [BP + -0x3e]
1018:c9b3  66268b00         MOV EAX,dword ptr ES:[BX + SI]
1018:c9b7  668946e0         MOV dword ptr [BP + -0x20],EAX
1018:c9bb  8d9da868         LEA BX,[DI + 0x68a8]
1018:c9bf  668946be         MOV dword ptr [BP + -0x42],EAX
1018:c9c3  66268b00         MOV EAX,dword ptr ES:[BX + SI]
1018:c9c7  268b5002         MOV DX,word ptr ES:[BX + SI + 0x2]
1018:c9cb  668946dc         MOV dword ptr [BP + -0x24],EAX
1018:c9cf  8bc8             MOV CX,AX
1018:c9d1  8bda             MOV BX,DX
1018:c9d3  8b46be           MOV AX,word ptr [BP + -0x42]
1018:c9d6  8b56c0           MOV DX,word ptr [BP + -0x40]
1018:c9d9  8ac4             MOV AL,AH
1018:c9db  8ae2             MOV AH,DL
1018:c9dd  8ad6             MOV DL,DH
1018:c9df  02f6             ADD DH,DH
1018:c9e1  1af6             SBB DH,DH
1018:c9e3  d1fa             SAR DX,0x1
1018:c9e5  d1d8             RCR AX,0x1
1018:c9e7  d1fa             SAR DX,0x1
1018:c9e9  d1d8             RCR AX,0x1
1018:c9eb  8946ca           MOV word ptr [BP + -0x36],AX
1018:c9ee  8b760e           MOV SI,word ptr [BP + 0xe]
1018:c9f1  03f6             ADD SI,SI
1018:c9f3  8bc3             MOV AX,BX
1018:c9f5  8d9de851         LEA BX,[DI + 0x51e8]
1018:c9f9  268b10           MOV DX,word ptr ES:[BX + SI]
1018:c9fc  8956c6           MOV word ptr [BP + -0x3a],DX
1018:c9ff  66268b955604     MOV EDX,dword ptr ES:[DI + 0x456]
1018:ca05  668956e8         MOV dword ptr [BP + -0x18],EDX
1018:ca09  8b760a           MOV SI,word ptr [BP + 0xa]
1018:ca0c  8e460c           MOV ES,word ptr [BP + 0xc]
1018:ca0f  268b14           MOV DX,word ptr ES:[SI]
1018:ca12  8956fc           MOV word ptr [BP + -0x4],DX
1018:ca15  268b5c04         MOV BX,word ptr ES:[SI + 0x4]
1018:ca19  895ece           MOV word ptr [BP + -0x32],BX
1018:ca1c  268b5c02         MOV BX,word ptr ES:[SI + 0x2]
1018:ca20  895efe           MOV word ptr [BP + -0x2],BX
1018:ca23  268b5c06         MOV BX,word ptr ES:[SI + 0x6]
1018:ca27  895ec4           MOV word ptr [BP + -0x3c],BX
1018:ca2a  8bdf             MOV BX,DI
1018:ca2c  8e4608           MOV ES,word ptr [BP + 0x8]
1018:ca2f  8b76c2           MOV SI,word ptr [BP + -0x3e]
1018:ca32  894eba           MOV word ptr [BP + -0x46],CX
1018:ca35  8946bc           MOV word ptr [BP + -0x44],AX
1018:ca38  8bca             MOV CX,DX
1018:ca3a  268b80084d       MOV AX,word ptr ES:[BX + SI + 0x4d08]
1018:ca3f  268b900a4d       MOV DX,word ptr ES:[BX + SI + 0x4d0a]
1018:ca44  052800           ADD AX,0x28
1018:ca47  1bdf             SBB BX,DI
1018:ca49  81e36c00         AND BX,0x6c
1018:ca4d  03d3             ADD DX,BX
1018:ca4f  8946f0           MOV word ptr [BP + -0x10],AX
1018:ca52  8956f2           MOV word ptr [BP + -0xe],DX
1018:ca55  8b46ba           MOV AX,word ptr [BP + -0x46]
1018:ca58  8b56bc           MOV DX,word ptr [BP + -0x44]
1018:ca5b  8ac4             MOV AL,AH
1018:ca5d  8ae2             MOV AH,DL
1018:ca5f  8ad6             MOV DL,DH
1018:ca61  02f6             ADD DH,DH
1018:ca63  1af6             SBB DH,DH
1018:ca65  d1fa             SAR DX,0x1
1018:ca67  d1d8             RCR AX,0x1
1018:ca69  d1fa             SAR DX,0x1
1018:ca6b  d1d8             RCR AX,0x1
1018:ca6d  8946c8           MOV word ptr [BP + -0x38],AX
1018:ca70  3bc1             CMP AX,CX
1018:ca72  7d05             JGE 0x1018:ca79
1018:ca74  8bc1             MOV AX,CX
1018:ca76  894ec8           MOV word ptr [BP + -0x38],CX
LAB_1018_ca79:
1018:ca79  8b5eca           MOV BX,word ptr [BP + -0x36]
1018:ca7c  3b5efe           CMP BX,word ptr [BP + -0x2]
1018:ca7f  7d03             JGE 0x1018:ca84
1018:ca81  8b5efe           MOV BX,word ptr [BP + -0x2]
LAB_1018_ca84:
1018:ca84  3946ce           CMP word ptr [BP + -0x32],AX
1018:ca87  0f8e1305         JLE 0x1018:cf9e
1018:ca8b  395ec4           CMP word ptr [BP + -0x3c],BX
1018:ca8e  0f8e0c05         JLE 0x1018:cf9e
1018:ca92  895efc           MOV word ptr [BP + -0x4],BX
1018:ca95  c746d00000       MOV word ptr [BP + -0x30],0x0
LAB_1018_ca9a:
1018:ca9a  8b46c6           MOV AX,word ptr [BP + -0x3a]
1018:ca9d  ff4ec6           DEC word ptr [BP + -0x3a]
1018:caa0  0bc0             OR AX,AX
1018:caa2  0f8eee04         JLE 0x1018:cf94
1018:caa6  8b5ec4           MOV BX,word ptr [BP + -0x3c]
1018:caa9  395efc           CMP word ptr [BP + -0x4],BX
1018:caac  0f8de404         JGE 0x1018:cf94
1018:cab0  c47e06           LES DI,[BP + 0x6]
1018:cab3  66268b851e05     MOV EAX,dword ptr ES:[DI + 0x51e]
1018:cab9  660146e0         ADD dword ptr [BP + -0x20],EAX
1018:cabd  8b46e0           MOV AX,word ptr [BP + -0x20]
1018:cac0  8b56e2           MOV DX,word ptr [BP + -0x1e]
1018:cac3  8ac4             MOV AL,AH
1018:cac5  8ae2             MOV AH,DL
1018:cac7  8ad6             MOV DL,DH
1018:cac9  02f6             ADD DH,DH
1018:cacb  1af6             SBB DH,DH
1018:cacd  d1fa             SAR DX,0x1
1018:cacf  d1d8             RCR AX,0x1
1018:cad1  d1fa             SAR DX,0x1
1018:cad3  d1d8             RCR AX,0x1
1018:cad5  8bf0             MOV SI,AX
1018:cad7  3b76fc           CMP SI,word ptr [BP + -0x4]
1018:cada  0f8e8a04         JLE 0x1018:cf68
1018:cade  3bd8             CMP BX,AX
1018:cae0  7d02             JGE 0x1018:cae4
1018:cae2  8bf3             MOV SI,BX
LAB_1018_cae4:
1018:cae4  b8df01           MOV AX,0x1df
1018:cae7  2b46fc           SUB AX,word ptr [BP + -0x4]
1018:caea  8946cc           MOV word ptr [BP + -0x34],AX
1018:caed  b9df01           MOV CX,0x1df
1018:caf0  2bce             SUB CX,SI
1018:caf2  894ed2           MOV word ptr [BP + -0x2e],CX
1018:caf5  66ff76e8         PUSH dword ptr [BP + -0x18]
1018:caf9  99               CWD
1018:cafa  52               PUSH DX
1018:cafb  50               PUSH AX
1018:cafc  6658             POP EAX
1018:cafe  6659             POP ECX
1018:cb00  66f7e9           IMUL ECX
1018:cb03  668bd0           MOV EDX,EAX
1018:cb06  66c1ea10         SHR EDX,0x10
1018:cb0a  c45e06           LES BX,[BP + 0x6]
1018:cb0d  2603875204       ADD AX,word ptr ES:[BX + 0x452]
1018:cb12  83d200           ADC DX,0x0
1018:cb15  b96800           MOV CX,0x68
1018:cb18  d3e2             SHL DX,CL
1018:cb1a  2603975404       ADD DX,word ptr ES:[BX + 0x454]
1018:cb1f  8946e4           MOV word ptr [BP + -0x1c],AX
1018:cb22  8956e6           MOV word ptr [BP + -0x1a],DX
1018:cb25  8b46c8           MOV AX,word ptr [BP + -0x38]
1018:cb28  8946d6           MOV word ptr [BP + -0x2a],AX
1018:cb2b  668b46dc         MOV EAX,dword ptr [BP + -0x24]
1018:cb2f  668946ec         MOV dword ptr [BP + -0x14],EAX
1018:cb33  8b46d2           MOV AX,word ptr [BP + -0x2e]
1018:cb36  40               INC AX
1018:cb37  3b46cc           CMP AX,word ptr [BP + -0x34]
1018:cb3a  0f8cd601         JL 0x1018:cd14
1018:cb3e  8976ca           MOV word ptr [BP + -0x36],SI
1018:cb41  8b46d6           MOV AX,word ptr [BP + -0x2a]
1018:cb44  99               CWD
1018:cb45  0346e4           ADD AX,word ptr [BP + -0x1c]
1018:cb48  83d200           ADC DX,0x0
1018:cb4b  d3e2             SHL DX,CL
1018:cb4d  0356e6           ADD DX,word ptr [BP + -0x1a]
1018:cb50  8946fc           MOV word ptr [BP + -0x4],AX
1018:cb53  8956fe           MOV word ptr [BP + -0x2],DX
1018:cb56  8b7ed6           MOV DI,word ptr [BP + -0x2a]
LAB_1018_cb59:
1018:cb59  c746fa0000       MOV word ptr [BP + -0x6],0x0
1018:cb5e  c45ef0           LES BX,[BP + -0x10]
1018:cb61  8346f001         ADD word ptr [BP + -0x10],0x1
1018:cb65  7305             JNC 0x1018:cb6c
1018:cb67  8146f26c00       ADD word ptr [BP + -0xe],0x6c
LAB_1018_cb6c:
1018:cb6c  268a07           MOV AL,byte ptr ES:[BX]
1018:cb6f  8846f5           MOV byte ptr [BP + -0xb],AL
1018:cb72  837ed000         CMP word ptr [BP + -0x30],0x0
1018:cb76  7406             JZ 0x1018:cb7e
1018:cb78  ff4ed0           DEC word ptr [BP + -0x30]
1018:cb7b  eb38             JMP 0x1018:cbb5
LAB_1018_cb7e:
1018:cb7e  807ef580         CMP byte ptr [BP + -0xb],0x80
1018:cb82  730a             JNC 0x1018:cb8e
1018:cb84  8a46f5           MOV AL,byte ptr [BP + -0xb]
1018:cb87  2ae4             SUB AH,AH
1018:cb89  8946d0           MOV word ptr [BP + -0x30],AX
1018:cb8c  eb13             JMP 0x1018:cba1
LAB_1018_cb8e:
1018:cb8e  807ef5ff         CMP byte ptr [BP + -0xb],0xff
1018:cb92  0f84b003         JZ 0x1018:cf46
1018:cb96  8a46f5           MOV AL,byte ptr [BP + -0xb]
1018:cb99  2ae4             SUB AH,AH
1018:cb9b  2d7f00           SUB AX,0x7f
1018:cb9e  8946fa           MOV word ptr [BP + -0x6],AX
LAB_1018_cba1:
1018:cba1  c45ef0           LES BX,[BP + -0x10]
1018:cba4  8346f001         ADD word ptr [BP + -0x10],0x1
1018:cba8  7305             JNC 0x1018:cbaf
1018:cbaa  8146f26c00       ADD word ptr [BP + -0xe],0x6c
LAB_1018_cbaf:
1018:cbaf  268a07           MOV AL,byte ptr ES:[BX]
1018:cbb2  8846f5           MOV byte ptr [BP + -0xb],AL
LAB_1018_cbb5:
1018:cbb5  c45e06           LES BX,[BP + 0x6]
1018:cbb8  81c31e05         ADD BX,0x51e
1018:cbbc  8b46fa           MOV AX,word ptr [BP + -0x6]
1018:cbbf  c1e002           SHL AX,0x2
1018:cbc2  03d8             ADD BX,AX
1018:cbc4  66268b07         MOV EAX,dword ptr ES:[BX]
1018:cbc8  660146ec         ADD dword ptr [BP + -0x14],EAX
1018:cbcc  8b46ec           MOV AX,word ptr [BP + -0x14]
1018:cbcf  8b56ee           MOV DX,word ptr [BP + -0x12]
1018:cbd2  8ac4             MOV AL,AH
1018:cbd4  8ae2             MOV AH,DL
1018:cbd6  8ad6             MOV DL,DH
1018:cbd8  02f6             ADD DH,DH
1018:cbda  1af6             SBB DH,DH
1018:cbdc  d1fa             SAR DX,0x1
1018:cbde  d1d8             RCR AX,0x1
1018:cbe0  d1fa             SAR DX,0x1
1018:cbe2  d1d8             RCR AX,0x1
1018:cbe4  8bf0             MOV SI,AX
1018:cbe6  3bf7             CMP SI,DI
1018:cbe8  0f8e6dff         JLE 0x1018:cb59
1018:cbec  807ef500         CMP byte ptr [BP + -0xb],0x0
1018:cbf0  0f849a00         JZ 0x1018:cc8e
1018:cbf4  3946ce           CMP word ptr [BP + -0x32],AX
1018:cbf7  7d03             JGE 0x1018:cbfc
1018:cbf9  8b76ce           MOV SI,word ptr [BP + -0x32]
LAB_1018_cbfc:
1018:cbfc  807ef5f6         CMP byte ptr [BP + -0xb],0xf6
1018:cc00  725e             JC 0x1018:cc60
1018:cc02  8a4ef5           MOV CL,byte ptr [BP + -0xb]
1018:cc05  2aed             SUB CH,CH
1018:cc07  81e9f600         SUB CX,0xf6
1018:cc0b  3bfe             CMP DI,SI
1018:cc0d  0f8d9500         JGE 0x1018:cca6
1018:cc11  8ae1             MOV AH,CL
1018:cc13  2ac0             SUB AL,AL
1018:cc15  034606           ADD AX,word ptr [BP + 0x6]
1018:cc18  051e1f           ADD AX,0x1f1e
1018:cc1b  8946b6           MOV word ptr [BP + -0x4a],AX
1018:cc1e  8c46b8           MOV word ptr [BP + -0x48],ES
1018:cc21  8bc6             MOV AX,SI
1018:cc23  2bc7             SUB AX,DI
1018:cc25  8946fa           MOV word ptr [BP + -0x6],AX
1018:cc28  03f8             ADD DI,AX
1018:cc2a  894eda           MOV word ptr [BP + -0x26],CX
1018:cc2d  897ed6           MOV word ptr [BP + -0x2a],DI
1018:cc30  8976d8           MOV word ptr [BP + -0x28],SI
1018:cc33  8bf0             MOV SI,AX
LAB_1018_cc35:
1018:cc35  c45efc           LES BX,[BP + -0x4]
1018:cc38  268a1f           MOV BL,byte ptr ES:[BX]
1018:cc3b  2aff             SUB BH,BH
1018:cc3d  035eb6           ADD BX,word ptr [BP + -0x4a]
1018:cc40  8e46b8           MOV ES,word ptr [BP + -0x48]
1018:cc43  268a07           MOV AL,byte ptr ES:[BX]
1018:cc46  c45efc           LES BX,[BP + -0x4]
1018:cc49  268807           MOV byte ptr ES:[BX],AL
1018:cc4c  8346fc01         ADD word ptr [BP + -0x4],0x1
1018:cc50  1bc0             SBB AX,AX
1018:cc52  256c00           AND AX,0x6c
1018:cc55  0146fe           ADD word ptr [BP + -0x2],AX
1018:cc58  4e               DEC SI
1018:cc59  75da             JNZ 0x1018:cc35
LAB_1018_cc5b:
1018:cc5b  8b7ed6           MOV DI,word ptr [BP + -0x2a]
1018:cc5e  eb46             JMP 0x1018:cca6
LAB_1018_cc60:
1018:cc60  3bfe             CMP DI,SI
1018:cc62  7d42             JGE 0x1018:cca6
1018:cc64  8bd6             MOV DX,SI
1018:cc66  2bd7             SUB DX,DI
1018:cc68  03fa             ADD DI,DX
1018:cc6a  8956fa           MOV word ptr [BP + -0x6],DX
1018:cc6d  8976d8           MOV word ptr [BP + -0x28],SI
1018:cc70  897ed6           MOV word ptr [BP + -0x2a],DI
1018:cc73  8bf2             MOV SI,DX
LAB_1018_cc75:
1018:cc75  8a46f5           MOV AL,byte ptr [BP + -0xb]
1018:cc78  c45efc           LES BX,[BP + -0x4]
1018:cc7b  8346fc01         ADD word ptr [BP + -0x4],0x1
1018:cc7f  7305             JNC 0x1018:cc86
1018:cc81  8146fe6c00       ADD word ptr [BP + -0x2],0x6c
LAB_1018_cc86:
1018:cc86  268807           MOV byte ptr ES:[BX],AL
1018:cc89  4e               DEC SI
1018:cc8a  75e9             JNZ 0x1018:cc75
1018:cc8c  ebcd             JMP 0x1018:cc5b
LAB_1018_cc8e:
1018:cc8e  2bc7             SUB AX,DI
1018:cc90  99               CWD
1018:cc91  8bde             MOV BX,SI
1018:cc93  2bf6             SUB SI,SI
1018:cc95  8bc8             MOV CX,AX
1018:cc97  014efc           ADD word ptr [BP + -0x4],CX
1018:cc9a  13f2             ADC SI,DX
1018:cc9c  b96800           MOV CX,0x68
1018:cc9f  d3e6             SHL SI,CL
1018:cca1  0176fe           ADD word ptr [BP + -0x2],SI
1018:cca4  8bfb             MOV DI,BX
LAB_1018_cca6:
1018:cca6  397ece           CMP word ptr [BP + -0x32],DI
1018:cca9  0f8facfe         JG 0x1018:cb59
1018:ccad  8b76d0           MOV SI,word ptr [BP + -0x30]
1018:ccb0  0bf6             OR SI,SI
1018:ccb2  7419             JZ 0x1018:cccd
1018:ccb4  8bc6             MOV AX,SI
1018:ccb6  99               CWD
1018:ccb7  2bdb             SUB BX,BX
1018:ccb9  8bce             MOV CX,SI
1018:ccbb  014ef0           ADD word ptr [BP + -0x10],CX
1018:ccbe  13da             ADC BX,DX
1018:ccc0  b96800           MOV CX,0x68
1018:ccc3  d3e3             SHL BX,CL
1018:ccc5  015ef2           ADD word ptr [BP + -0xe],BX
1018:ccc8  33f6             XOR SI,SI
1018:ccca  8976d0           MOV word ptr [BP + -0x30],SI
LAB_1018_cccd:
1018:cccd  c45ef0           LES BX,[BP + -0x10]
1018:ccd0  8346f001         ADD word ptr [BP + -0x10],0x1
1018:ccd4  7305             JNC 0x1018:ccdb
1018:ccd6  8146f26c00       ADD word ptr [BP + -0xe],0x6c
LAB_1018_ccdb:
1018:ccdb  268a07           MOV AL,byte ptr ES:[BX]
1018:ccde  8846f5           MOV byte ptr [BP + -0xb],AL
1018:cce1  a880             TEST AL,0x80
1018:cce3  7415             JZ 0x1018:ccfa
1018:cce5  3cff             CMP AL,0xff
1018:cce7  0f845b02         JZ 0x1018:cf46
1018:cceb  8346f001         ADD word ptr [BP + -0x10],0x1
1018:ccef  1bc0             SBB AX,AX
1018:ccf1  256c00           AND AX,0x6c
1018:ccf4  0146f2           ADD word ptr [BP + -0xe],AX
1018:ccf7  ebd4             JMP 0x1018:cccd
LAB_1018_ccfa:
1018:ccfa  8a46f5           MOV AL,byte ptr [BP + -0xb]
1018:ccfd  2ae4             SUB AH,AH
1018:ccff  40               INC AX
1018:cd00  99               CWD
1018:cd01  2bdb             SUB BX,BX
1018:cd03  8bc8             MOV CX,AX
1018:cd05  014ef0           ADD word ptr [BP + -0x10],CX
1018:cd08  13da             ADC BX,DX
1018:cd0a  b96800           MOV CX,0x68
1018:cd0d  d3e3             SHL BX,CL
1018:cd0f  015ef2           ADD word ptr [BP + -0xe],BX
1018:cd12  ebb9             JMP 0x1018:cccd
LAB_1018_cd14:
1018:cd14  8976ca           MOV word ptr [BP + -0x36],SI
LAB_1018_cd17:
1018:cd17  33ff             XOR DI,DI
1018:cd19  c45ef0           LES BX,[BP + -0x10]
1018:cd1c  8346f001         ADD word ptr [BP + -0x10],0x1
1018:cd20  7305             JNC 0x1018:cd27
1018:cd22  8146f26c00       ADD word ptr [BP + -0xe],0x6c
LAB_1018_cd27:
1018:cd27  268a07           MOV AL,byte ptr ES:[BX]
1018:cd2a  8846f5           MOV byte ptr [BP + -0xb],AL
1018:cd2d  397ed0           CMP word ptr [BP + -0x30],DI
1018:cd30  740a             JZ 0x1018:cd3c
1018:cd32  ff4ed0           DEC word ptr [BP + -0x30]
LAB_1018_cd35:
1018:cd35  897efa           MOV word ptr [BP + -0x6],DI
1018:cd38  8bf7             MOV SI,DI
1018:cd3a  eb4a             JMP 0x1018:cd86
LAB_1018_cd3c:
1018:cd3c  807ef580         CMP byte ptr [BP + -0xb],0x80
1018:cd40  731e             JNC 0x1018:cd60
1018:cd42  8a46f5           MOV AL,byte ptr [BP + -0xb]
1018:cd45  2ae4             SUB AH,AH
1018:cd47  8946d0           MOV word ptr [BP + -0x30],AX
1018:cd4a  c45ef0           LES BX,[BP + -0x10]
1018:cd4d  8346f001         ADD word ptr [BP + -0x10],0x1
1018:cd51  7305             JNC 0x1018:cd58
1018:cd53  8146f26c00       ADD word ptr [BP + -0xe],0x6c
LAB_1018_cd58:
1018:cd58  268a07           MOV AL,byte ptr ES:[BX]
1018:cd5b  8846f5           MOV byte ptr [BP + -0xb],AL
1018:cd5e  ebd5             JMP 0x1018:cd35
LAB_1018_cd60:
1018:cd60  807ef5ff         CMP byte ptr [BP + -0xb],0xff
1018:cd64  0f84de01         JZ 0x1018:cf46
1018:cd68  8a46f5           MOV AL,byte ptr [BP + -0xb]
1018:cd6b  2ae4             SUB AH,AH
1018:cd6d  8bf0             MOV SI,AX
1018:cd6f  83ee7f           SUB SI,0x7f
1018:cd72  c45ef0           LES BX,[BP + -0x10]
1018:cd75  8346f001         ADD word ptr [BP + -0x10],0x1
1018:cd79  7305             JNC 0x1018:cd80
1018:cd7b  8146f26c00       ADD word ptr [BP + -0xe],0x6c
LAB_1018_cd80:
1018:cd80  268a07           MOV AL,byte ptr ES:[BX]
1018:cd83  8846f5           MOV byte ptr [BP + -0xb],AL
LAB_1018_cd86:
1018:cd86  c45e06           LES BX,[BP + 0x6]
1018:cd89  81c31e05         ADD BX,0x51e
1018:cd8d  c1e602           SHL SI,0x2
1018:cd90  66268b00         MOV EAX,dword ptr ES:[BX + SI]
1018:cd94  660146ec         ADD dword ptr [BP + -0x14],EAX
1018:cd98  8b46ec           MOV AX,word ptr [BP + -0x14]
1018:cd9b  8b56ee           MOV DX,word ptr [BP + -0x12]
1018:cd9e  8ac4             MOV AL,AH
1018:cda0  8ae2             MOV AH,DL
1018:cda2  8ad6             MOV DL,DH
1018:cda4  02f6             ADD DH,DH
1018:cda6  1af6             SBB DH,DH
1018:cda8  d1fa             SAR DX,0x1
1018:cdaa  d1d8             RCR AX,0x1
1018:cdac  d1fa             SAR DX,0x1
1018:cdae  d1d8             RCR AX,0x1
1018:cdb0  8946d8           MOV word ptr [BP + -0x28],AX
1018:cdb3  3b46d6           CMP AX,word ptr [BP + -0x2a]
1018:cdb6  0f8e5dff         JLE 0x1018:cd17
1018:cdba  807ef500         CMP byte ptr [BP + -0xb],0x0
1018:cdbe  0f841201         JZ 0x1018:ced4
1018:cdc2  3946ce           CMP word ptr [BP + -0x32],AX
1018:cdc5  7d06             JGE 0x1018:cdcd
1018:cdc7  8b46ce           MOV AX,word ptr [BP + -0x32]
1018:cdca  8946d8           MOV word ptr [BP + -0x28],AX
LAB_1018_cdcd:
1018:cdcd  8b46cc           MOV AX,word ptr [BP + -0x34]
1018:cdd0  8946d4           MOV word ptr [BP + -0x2c],AX
1018:cdd3  8b46d6           MOV AX,word ptr [BP + -0x2a]
1018:cdd6  99               CWD
1018:cdd7  0346e4           ADD AX,word ptr [BP + -0x1c]
1018:cdda  83d200           ADC DX,0x0
1018:cddd  b96800           MOV CX,0x68
1018:cde0  d3e2             SHL DX,CL
1018:cde2  0356e6           ADD DX,word ptr [BP + -0x1a]
1018:cde5  8946f6           MOV word ptr [BP + -0xa],AX
1018:cde8  8956f8           MOV word ptr [BP + -0x8],DX
1018:cdeb  807ef5f6         CMP byte ptr [BP + -0xb],0xf6
1018:cdef  0f82c000         JC 0x1018:ceb3
1018:cdf3  8a46f5           MOV AL,byte ptr [BP + -0xb]
1018:cdf6  2ae4             SUB AH,AH
1018:cdf8  2df600           SUB AX,0xf6
1018:cdfb  8946da           MOV word ptr [BP + -0x26],AX
1018:cdfe  8ae0             MOV AH,AL
1018:ce00  2ac0             SUB AL,AL
1018:ce02  034606           ADD AX,word ptr [BP + 0x6]
1018:ce05  051e1f           ADD AX,0x1f1e
1018:ce08  8946b6           MOV word ptr [BP + -0x4a],AX
1018:ce0b  8c46b8           MOV word ptr [BP + -0x48],ES
LAB_1018_ce0e:
1018:ce0e  8b46d4           MOV AX,word ptr [BP + -0x2c]
1018:ce11  ff4ed4           DEC word ptr [BP + -0x2c]
1018:ce14  3b46d2           CMP AX,word ptr [BP + -0x2e]
1018:ce17  0f8eb900         JLE 0x1018:ced4
1018:ce1b  668b46f6         MOV EAX,dword ptr [BP + -0xa]
1018:ce1f  668946fc         MOV dword ptr [BP + -0x4],EAX
1018:ce23  8b7ed6           MOV DI,word ptr [BP + -0x2a]
1018:ce26  897efa           MOV word ptr [BP + -0x6],DI
1018:ce29  8bf7             MOV SI,DI
1018:ce2b  eb24             JMP 0x1018:ce51
LAB_1018_ce2e:
1018:ce2e  c45efc           LES BX,[BP + -0x4]
1018:ce31  268a1f           MOV BL,byte ptr ES:[BX]
1018:ce34  2aff             SUB BH,BH
1018:ce36  035eb6           ADD BX,word ptr [BP + -0x4a]
1018:ce39  8e46b8           MOV ES,word ptr [BP + -0x48]
1018:ce3c  268a07           MOV AL,byte ptr ES:[BX]
1018:ce3f  c45efc           LES BX,[BP + -0x4]
1018:ce42  268807           MOV byte ptr ES:[BX],AL
1018:ce45  8346fc01         ADD word ptr [BP + -0x4],0x1
1018:ce49  1bc0             SBB AX,AX
1018:ce4b  256c00           AND AX,0x6c
1018:ce4e  0146fe           ADD word ptr [BP + -0x2],AX
LAB_1018_ce51:
1018:ce51  8bc6             MOV AX,SI
1018:ce53  46               INC SI
1018:ce54  3b46d8           CMP AX,word ptr [BP + -0x28]
1018:ce57  7cd5             JL 0x1018:ce2e
1018:ce59  8b46e8           MOV AX,word ptr [BP + -0x18]
1018:ce5c  8b56ea           MOV DX,word ptr [BP + -0x16]
1018:ce5f  f7d8             NEG AX
1018:ce61  83d200           ADC DX,0x0
1018:ce64  f7da             NEG DX
1018:ce66  2bdb             SUB BX,BX
1018:ce68  8bc8             MOV CX,AX
1018:ce6a  014ef6           ADD word ptr [BP + -0xa],CX
1018:ce6d  13da             ADC BX,DX
1018:ce6f  b96800           MOV CX,0x68
1018:ce72  d3e3             SHL BX,CL
1018:ce74  015ef8           ADD word ptr [BP + -0x8],BX
1018:ce77  eb95             JMP 0x1018:ce0e
LAB_1018_ce7a:
1018:ce7a  8a46f5           MOV AL,byte ptr [BP + -0xb]
1018:ce7d  c45efc           LES BX,[BP + -0x4]
1018:ce80  8346fc01         ADD word ptr [BP + -0x4],0x1
1018:ce84  7305             JNC 0x1018:ce8b
1018:ce86  8146fe6c00       ADD word ptr [BP + -0x2],0x6c
LAB_1018_ce8b:
1018:ce8b  268807           MOV byte ptr ES:[BX],AL
LAB_1018_ce8e:
1018:ce8e  8bc6             MOV AX,SI
1018:ce90  46               INC SI
1018:ce91  3bc7             CMP AX,DI
1018:ce93  7ce5             JL 0x1018:ce7a
1018:ce95  8b46e8           MOV AX,word ptr [BP + -0x18]
1018:ce98  8b56ea           MOV DX,word ptr [BP + -0x16]
1018:ce9b  f7d8             NEG AX
1018:ce9d  83d200           ADC DX,0x0
1018:cea0  f7da             NEG DX
1018:cea2  2bdb             SUB BX,BX
1018:cea4  8bc8             MOV CX,AX
1018:cea6  014ef6           ADD word ptr [BP + -0xa],CX
1018:cea9  13da             ADC BX,DX
1018:ceab  b96800           MOV CX,0x68
1018:ceae  d3e3             SHL BX,CL
1018:ceb0  015ef8           ADD word ptr [BP + -0x8],BX
LAB_1018_ceb3:
1018:ceb3  8b46d4           MOV AX,word ptr [BP + -0x2c]
1018:ceb6  ff4ed4           DEC word ptr [BP + -0x2c]
1018:ceb9  3b46d2           CMP AX,word ptr [BP + -0x2e]
1018:cebc  7e16             JLE 0x1018:ced4
1018:cebe  668b46f6         MOV EAX,dword ptr [BP + -0xa]
1018:cec2  668946fc         MOV dword ptr [BP + -0x4],EAX
1018:cec6  8b46d6           MOV AX,word ptr [BP + -0x2a]
1018:cec9  8946fa           MOV word ptr [BP + -0x6],AX
1018:cecc  8bf0             MOV SI,AX
1018:cece  8b7ed8           MOV DI,word ptr [BP + -0x28]
1018:ced1  ebbb             JMP 0x1018:ce8e
LAB_1018_ced4:
1018:ced4  8b46d8           MOV AX,word ptr [BP + -0x28]
1018:ced7  8946d6           MOV word ptr [BP + -0x2a],AX
1018:ceda  3b46ce           CMP AX,word ptr [BP + -0x32]
1018:cedd  0f8c36fe         JL 0x1018:cd17
1018:cee1  8b76d0           MOV SI,word ptr [BP + -0x30]
1018:cee4  0bf6             OR SI,SI
1018:cee6  7419             JZ 0x1018:cf01
1018:cee8  8bc6             MOV AX,SI
1018:ceea  99               CWD
1018:ceeb  2bdb             SUB BX,BX
1018:ceed  8bce             MOV CX,SI
1018:ceef  014ef0           ADD word ptr [BP + -0x10],CX
1018:cef2  13da             ADC BX,DX
1018:cef4  b96800           MOV CX,0x68
1018:cef7  d3e3             SHL BX,CL
1018:cef9  015ef2           ADD word ptr [BP + -0xe],BX
1018:cefc  33f6             XOR SI,SI
1018:cefe  8976d0           MOV word ptr [BP + -0x30],SI
LAB_1018_cf01:
1018:cf01  c45ef0           LES BX,[BP + -0x10]
1018:cf04  8346f001         ADD word ptr [BP + -0x10],0x1
1018:cf08  7305             JNC 0x1018:cf0f
1018:cf0a  8146f26c00       ADD word ptr [BP + -0xe],0x6c
LAB_1018_cf0f:
1018:cf0f  268a07           MOV AL,byte ptr ES:[BX]
1018:cf12  8846f5           MOV byte ptr [BP + -0xb],AL
1018:cf15  a880             TEST AL,0x80
1018:cf17  7413             JZ 0x1018:cf2c
1018:cf19  3cff             CMP AL,0xff
1018:cf1b  7429             JZ 0x1018:cf46
1018:cf1d  8346f001         ADD word ptr [BP + -0x10],0x1
1018:cf21  1bc0             SBB AX,AX
1018:cf23  256c00           AND AX,0x6c
1018:cf26  0146f2           ADD word ptr [BP + -0xe],AX
1018:cf29  ebd6             JMP 0x1018:cf01
LAB_1018_cf2c:
1018:cf2c  8a46f5           MOV AL,byte ptr [BP + -0xb]
1018:cf2f  2ae4             SUB AH,AH
1018:cf31  40               INC AX
1018:cf32  99               CWD
1018:cf33  2bdb             SUB BX,BX
1018:cf35  8bc8             MOV CX,AX
1018:cf37  014ef0           ADD word ptr [BP + -0x10],CX
1018:cf3a  13da             ADC BX,DX
1018:cf3c  b96800           MOV CX,0x68
1018:cf3f  d3e3             SHL BX,CL
1018:cf41  015ef2           ADD word ptr [BP + -0xe],BX
1018:cf44  ebbb             JMP 0x1018:cf01
LAB_1018_cf46:
1018:cf46  8b46ca           MOV AX,word ptr [BP + -0x36]
1018:cf49  8946fc           MOV word ptr [BP + -0x4],AX
1018:cf4c  e94bfb           JMP 0x1018:ca9a
LAB_1018_cf50:
1018:cf50  8a46f5           MOV AL,byte ptr [BP + -0xb]
1018:cf53  2ae4             SUB AH,AH
1018:cf55  40               INC AX
1018:cf56  99               CWD
1018:cf57  2bdb             SUB BX,BX
1018:cf59  8bc8             MOV CX,AX
1018:cf5b  014ef0           ADD word ptr [BP + -0x10],CX
1018:cf5e  13da             ADC BX,DX
1018:cf60  b96800           MOV CX,0x68
1018:cf63  d3e3             SHL BX,CL
1018:cf65  015ef2           ADD word ptr [BP + -0xe],BX
LAB_1018_cf68:
1018:cf68  c45ef0           LES BX,[BP + -0x10]
1018:cf6b  8346f001         ADD word ptr [BP + -0x10],0x1
1018:cf6f  7305             JNC 0x1018:cf76
1018:cf71  8146f26c00       ADD word ptr [BP + -0xe],0x6c
LAB_1018_cf76:
1018:cf76  268a07           MOV AL,byte ptr ES:[BX]
1018:cf79  8846f5           MOV byte ptr [BP + -0xb],AL
1018:cf7c  a880             TEST AL,0x80
1018:cf7e  74d0             JZ 0x1018:cf50
1018:cf80  3cff             CMP AL,0xff
1018:cf82  0f8414fb         JZ 0x1018:ca9a
1018:cf86  8346f001         ADD word ptr [BP + -0x10],0x1
1018:cf8a  1bc0             SBB AX,AX
1018:cf8c  256c00           AND AX,0x6c
1018:cf8f  0146f2           ADD word ptr [BP + -0xe],AX
1018:cf92  ebd4             JMP 0x1018:cf68
LAB_1018_cf94:
1018:cf94  b80100           MOV AX,0x1
1018:cf97  5e               POP SI
1018:cf98  5f               POP DI
1018:cf99  c9               LEAVE
1018:cf9a  ca0a00           RETF 0xa
LAB_1018_cf9e:
1018:cf9e  b8ffff           MOV AX,0xffff
1018:cfa1  5e               POP SI
1018:cfa2  5f               POP DI
1018:cfa3  c9               LEAVE
1018:cfa4  ca0a00           RETF 0xa

; ==== sprite_DrawMMP1 ====
1018:cfa8  c8400000         ENTER 0x40,0x0
1018:cfac  57               PUSH DI
1018:cfad  56               PUSH SI
1018:cfae  c47e06           LES DI,[BP + 0x6]
1018:cfb1  8b760e           MOV SI,word ptr [BP + 0xe]
1018:cfb4  8bdf             MOV BX,DI
1018:cfb6  8bc6             MOV AX,SI
1018:cfb8  c1e002           SHL AX,0x2
1018:cfbb  03d8             ADD BX,AX
1018:cfbd  8946cc           MOV word ptr [BP + -0x34],AX
1018:cfc0  662683bf084d00   CMP dword ptr ES:[BX + 0x4d08],0x0
1018:cfc7  750b             JNZ 0x1018:cfd4
LAB_1018_cfc9:
1018:cfc9  b8ffff           MOV AX,0xffff
1018:cfcc  16               PUSH SS
1018:cfcd  1f               POP DS
1018:cfce  5e               POP SI
1018:cfcf  5f               POP DI
1018:cfd0  c9               LEAVE
1018:cfd1  ca0a00           RETF 0xa
LAB_1018_cfd4:
1018:cfd4  8d9de86b         LEA BX,[DI + 0x6be8]
1018:cfd8  035ecc           ADD BX,word ptr [BP + -0x34]
1018:cfdb  6626833f00       CMP dword ptr ES:[BX],0x0
1018:cfe0  7ee7             JLE 0x1018:cfc9
1018:cfe2  8d9de86b         LEA BX,[DI + 0x6be8]
1018:cfe6  035ecc           ADD BX,word ptr [BP + -0x34]
1018:cfe9  66268b07         MOV EAX,dword ptr ES:[BX]
1018:cfed  268b5702         MOV DX,word ptr ES:[BX + 0x2]
1018:cff1  668946f4         MOV dword ptr [BP + -0xc],EAX
1018:cff5  83fa00           CMP DX,0x0
1018:cff8  7d07             JGE 0x1018:d001
1018:cffa  662bc0           SUB EAX,EAX
1018:cffd  668946f4         MOV dword ptr [BP + -0xc],EAX
LAB_1018_d001:
1018:d001  837ef600         CMP word ptr [BP + -0xa],0x0
1018:d005  7c0f             JL 0x1018:d016
1018:d007  7f05             JG 0x1018:d00e
1018:d009  3dff0f           CMP AX,0xfff
1018:d00c  7608             JBE 0x1018:d016
LAB_1018_d00e:
1018:d00e  66c746f4ff0f0000 MOV dword ptr [BP + -0xc],0xfff
LAB_1018_d016:
1018:d016  668b46f4         MOV EAX,dword ptr [BP + -0xc]
1018:d01a  8b56f6           MOV DX,word ptr [BP + -0xa]
1018:d01d  662639850e05     CMP dword ptr ES:[DI + 0x50e],EAX
1018:d023  743f             JZ 0x1018:d064
1018:d025  8946fc           MOV word ptr [BP + -0x4],AX
1018:d028  8956fe           MOV word ptr [BP + -0x2],DX
1018:d02b  2689850e05       MOV word ptr ES:[DI + 0x50e],AX
1018:d030  2689951005       MOV word ptr ES:[DI + 0x510],DX
1018:d035  8d851e05         LEA AX,[DI + 0x51e]
1018:d039  8cc2             MOV DX,ES
1018:d03b  8eda             MOV DS,DX
1018:d03d  c746f28000       MOV word ptr [BP + -0xe],0x80
1018:d042  8946f8           MOV word ptr [BP + -0x8],AX
1018:d045  8bf0             MOV SI,AX
1018:d047  8b4ef2           MOV CX,word ptr [BP + -0xe]
LAB_1018_d04a:
1018:d04a  668b46fc         MOV EAX,dword ptr [BP + -0x4]
1018:d04e  668904           MOV dword ptr [SI],EAX
1018:d051  66268b850e05     MOV EAX,dword ptr ES:[DI + 0x50e]
1018:d057  660146fc         ADD dword ptr [BP + -0x4],EAX
1018:d05b  83c604           ADD SI,0x4
1018:d05e  49               DEC CX
1018:d05f  75e9             JNZ 0x1018:d04a
1018:d061  8b760e           MOV SI,word ptr [BP + 0xe]
LAB_1018_d064:
1018:d064  16               PUSH SS
1018:d065  1f               POP DS
1018:d066  8bdf             MOV BX,DI
1018:d068  8e4608           MOV ES,word ptr [BP + 0x8]
1018:d06b  81c3486a         ADD BX,0x6a48
1018:d06f  035ecc           ADD BX,word ptr [BP + -0x34]
1018:d072  66268b07         MOV EAX,dword ptr ES:[BX]
1018:d076  668946e2         MOV dword ptr [BP + -0x1e],EAX
1018:d07a  8d9da868         LEA BX,[DI + 0x68a8]
1018:d07e  035ecc           ADD BX,word ptr [BP + -0x34]
1018:d081  668946c8         MOV dword ptr [BP + -0x38],EAX
1018:d085  66268b07         MOV EAX,dword ptr ES:[BX]
1018:d089  268b5702         MOV DX,word ptr ES:[BX + 0x2]
1018:d08d  668946de         MOV dword ptr [BP + -0x22],EAX
1018:d091  8bc8             MOV CX,AX
1018:d093  8bda             MOV BX,DX
1018:d095  8b46c8           MOV AX,word ptr [BP + -0x38]
1018:d098  8b56ca           MOV DX,word ptr [BP + -0x36]
1018:d09b  8ac4             MOV AL,AH
1018:d09d  8ae2             MOV AH,DL
1018:d09f  8ad6             MOV DL,DH
1018:d0a1  02f6             ADD DH,DH
1018:d0a3  1af6             SBB DH,DH
1018:d0a5  d1fa             SAR DX,0x1
1018:d0a7  d1d8             RCR AX,0x1
1018:d0a9  d1fa             SAR DX,0x1
1018:d0ab  d1d8             RCR AX,0x1
1018:d0ad  8946d8           MOV word ptr [BP + -0x28],AX
1018:d0b0  8bc6             MOV AX,SI
1018:d0b2  03c6             ADD AX,SI
1018:d0b4  8bd3             MOV DX,BX
1018:d0b6  8d9de851         LEA BX,[DI + 0x51e8]
1018:d0ba  03d8             ADD BX,AX
1018:d0bc  268b07           MOV AX,word ptr ES:[BX]
1018:d0bf  8946d0           MOV word ptr [BP + -0x30],AX
1018:d0c2  894ec4           MOV word ptr [BP + -0x3c],CX
1018:d0c5  8956c6           MOV word ptr [BP + -0x3a],DX
1018:d0c8  66268b855604     MOV EAX,dword ptr ES:[DI + 0x456]
1018:d0ce  668946ea         MOV dword ptr [BP + -0x16],EAX
1018:d0d2  8b5ecc           MOV BX,word ptr [BP + -0x34]
1018:d0d5  268b81084d       MOV AX,word ptr ES:[BX + DI + 0x4d08]
1018:d0da  268b910a4d       MOV DX,word ptr ES:[BX + DI + 0x4d0a]
1018:d0df  052800           ADD AX,0x28
1018:d0e2  1bc9             SBB CX,CX
1018:d0e4  81e16c00         AND CX,0x6c
1018:d0e8  03d1             ADD DX,CX
1018:d0ea  8946fa           MOV word ptr [BP + -0x6],AX
1018:d0ed  8956fc           MOV word ptr [BP + -0x4],DX
1018:d0f0  c45e0a           LES BX,[BP + 0xa]
1018:d0f3  268b07           MOV AX,word ptr ES:[BX]
1018:d0f6  8946f8           MOV word ptr [BP + -0x8],AX
1018:d0f9  268b4f04         MOV CX,word ptr ES:[BX + 0x4]
1018:d0fd  894ed4           MOV word ptr [BP + -0x2c],CX
1018:d100  268b4f02         MOV CX,word ptr ES:[BX + 0x2]
1018:d104  894efe           MOV word ptr [BP + -0x2],CX
1018:d107  268b4f06         MOV CX,word ptr ES:[BX + 0x6]
1018:d10b  894ece           MOV word ptr [BP + -0x32],CX
1018:d10e  8bc8             MOV CX,AX
1018:d110  8b46c4           MOV AX,word ptr [BP + -0x3c]
1018:d113  8b56c6           MOV DX,word ptr [BP + -0x3a]
1018:d116  8ac4             MOV AL,AH
1018:d118  8ae2             MOV AH,DL
1018:d11a  8ad6             MOV DL,DH
1018:d11c  02f6             ADD DH,DH
1018:d11e  1af6             SBB DH,DH
1018:d120  d1fa             SAR DX,0x1
1018:d122  d1d8             RCR AX,0x1
1018:d124  d1fa             SAR DX,0x1
1018:d126  d1d8             RCR AX,0x1
1018:d128  8946d2           MOV word ptr [BP + -0x2e],AX
1018:d12b  3bc1             CMP AX,CX
1018:d12d  7d05             JGE 0x1018:d134
1018:d12f  8bc1             MOV AX,CX
1018:d131  8946d2           MOV word ptr [BP + -0x2e],AX
LAB_1018_d134:
1018:d134  8b76d8           MOV SI,word ptr [BP + -0x28]
1018:d137  3b76fe           CMP SI,word ptr [BP + -0x2]
1018:d13a  7d03             JGE 0x1018:d13f
1018:d13c  8b76fe           MOV SI,word ptr [BP + -0x2]
LAB_1018_d13f:
1018:d13f  3946d4           CMP word ptr [BP + -0x2c],AX
1018:d142  0f8ee002         JLE 0x1018:d426
1018:d146  3976ce           CMP word ptr [BP + -0x32],SI
1018:d149  0f8ed902         JLE 0x1018:d426
1018:d14d  66ff76ea         PUSH dword ptr [BP + -0x16]
1018:d151  b8e001           MOV AX,0x1e0
1018:d154  2bc6             SUB AX,SI
1018:d156  99               CWD
1018:d157  52               PUSH DX
1018:d158  50               PUSH AX
1018:d159  6658             POP EAX
1018:d15b  6659             POP ECX
1018:d15d  66f7e9           IMUL ECX
1018:d160  668bd0           MOV EDX,EAX
1018:d163  66c1ea10         SHR EDX,0x10
1018:d167  8bc8             MOV CX,AX
1018:d169  8b46d2           MOV AX,word ptr [BP + -0x2e]
1018:d16c  8bda             MOV BX,DX
1018:d16e  99               CWD
1018:d16f  03c1             ADD AX,CX
1018:d171  13d3             ADC DX,BX
1018:d173  8e4608           MOV ES,word ptr [BP + 0x8]
1018:d176  2603855204       ADD AX,word ptr ES:[DI + 0x452]
1018:d17b  83d200           ADC DX,0x0
1018:d17e  b96800           MOV CX,0x68
1018:d181  d3e2             SHL DX,CL
1018:d183  2603955404       ADD DX,word ptr ES:[DI + 0x454]
1018:d188  8946e6           MOV word ptr [BP + -0x1a],AX
1018:d18b  8956e8           MOV word ptr [BP + -0x18],DX
1018:d18e  c746d60000       MOV word ptr [BP + -0x2a],0x0
1018:d193  8976f6           MOV word ptr [BP + -0xa],SI
LAB_1018_d196:
1018:d196  8b46d0           MOV AX,word ptr [BP + -0x30]
1018:d199  ff4ed0           DEC word ptr [BP + -0x30]
1018:d19c  0bc0             OR AX,AX
1018:d19e  0f8e7a02         JLE 0x1018:d41c
1018:d1a2  8b5ece           MOV BX,word ptr [BP + -0x32]
1018:d1a5  395ef6           CMP word ptr [BP + -0xa],BX
1018:d1a8  0f8d7002         JGE 0x1018:d41c
1018:d1ac  c47e06           LES DI,[BP + 0x6]
1018:d1af  66268b851e05     MOV EAX,dword ptr ES:[DI + 0x51e]
1018:d1b5  660146e2         ADD dword ptr [BP + -0x1e],EAX
1018:d1b9  8b46e2           MOV AX,word ptr [BP + -0x1e]
1018:d1bc  8b56e4           MOV DX,word ptr [BP + -0x1c]
1018:d1bf  8ac4             MOV AL,AH
1018:d1c1  8ae2             MOV AH,DL
1018:d1c3  8ad6             MOV DL,DH
1018:d1c5  02f6             ADD DH,DH
1018:d1c7  1af6             SBB DH,DH
1018:d1c9  d1fa             SAR DX,0x1
1018:d1cb  d1d8             RCR AX,0x1
1018:d1cd  d1fa             SAR DX,0x1
1018:d1cf  d1d8             RCR AX,0x1
1018:d1d1  8bf0             MOV SI,AX
1018:d1d3  3b76f6           CMP SI,word ptr [BP + -0xa]
1018:d1d6  0f8e1602         JLE 0x1018:d3f0
1018:d1da  3bd8             CMP BX,AX
1018:d1dc  7d02             JGE 0x1018:d1e0
1018:d1de  8bf3             MOV SI,BX
LAB_1018_d1e0:
1018:d1e0  8b46ea           MOV AX,word ptr [BP + -0x16]
1018:d1e3  8b56ec           MOV DX,word ptr [BP + -0x14]
1018:d1e6  f7d8             NEG AX
1018:d1e8  83d200           ADC DX,0x0
1018:d1eb  f7da             NEG DX
1018:d1ed  2bdb             SUB BX,BX
1018:d1ef  8bc8             MOV CX,AX
1018:d1f1  014ee6           ADD word ptr [BP + -0x1a],CX
1018:d1f4  13da             ADC BX,DX
1018:d1f6  b96800           MOV CX,0x68
1018:d1f9  d3e3             SHL BX,CL
1018:d1fb  015ee8           ADD word ptr [BP + -0x18],BX
1018:d1fe  668b46e6         MOV EAX,dword ptr [BP + -0x1a]
1018:d202  668946f2         MOV dword ptr [BP + -0xe],EAX
1018:d206  8b46d2           MOV AX,word ptr [BP + -0x2e]
1018:d209  8946da           MOV word ptr [BP + -0x26],AX
1018:d20c  668b46de         MOV EAX,dword ptr [BP + -0x22]
1018:d210  668946ee         MOV dword ptr [BP + -0x12],EAX
1018:d214  8976d8           MOV word ptr [BP + -0x28],SI
1018:d217  8b7eda           MOV DI,word ptr [BP + -0x26]
LAB_1018_d21a:
1018:d21a  c746fe0000       MOV word ptr [BP + -0x2],0x0
1018:d21f  c45efa           LES BX,[BP + -0x6]
1018:d222  8346fa01         ADD word ptr [BP + -0x6],0x1
1018:d226  7305             JNC 0x1018:d22d
1018:d228  8146fc6c00       ADD word ptr [BP + -0x4],0x6c
LAB_1018_d22d:
1018:d22d  268a07           MOV AL,byte ptr ES:[BX]
1018:d230  8846f9           MOV byte ptr [BP + -0x7],AL
1018:d233  837ed600         CMP word ptr [BP + -0x2a],0x0
1018:d237  7405             JZ 0x1018:d23e
1018:d239  ff4ed6           DEC word ptr [BP + -0x2a]
1018:d23c  eb37             JMP 0x1018:d275
LAB_1018_d23e:
1018:d23e  807ef980         CMP byte ptr [BP + -0x7],0x80
1018:d242  730a             JNC 0x1018:d24e
1018:d244  8a46f9           MOV AL,byte ptr [BP + -0x7]
1018:d247  2ae4             SUB AH,AH
1018:d249  8946d6           MOV word ptr [BP + -0x2a],AX
1018:d24c  eb13             JMP 0x1018:d261
LAB_1018_d24e:
1018:d24e  807ef9ff         CMP byte ptr [BP + -0x7],0xff
1018:d252  0f847801         JZ 0x1018:d3ce
1018:d256  8a46f9           MOV AL,byte ptr [BP + -0x7]
1018:d259  2ae4             SUB AH,AH
1018:d25b  2d7f00           SUB AX,0x7f
1018:d25e  8946fe           MOV word ptr [BP + -0x2],AX
LAB_1018_d261:
1018:d261  c45efa           LES BX,[BP + -0x6]
1018:d264  8346fa01         ADD word ptr [BP + -0x6],0x1
1018:d268  7305             JNC 0x1018:d26f
1018:d26a  8146fc6c00       ADD word ptr [BP + -0x4],0x6c
LAB_1018_d26f:
1018:d26f  268a07           MOV AL,byte ptr ES:[BX]
1018:d272  8846f9           MOV byte ptr [BP + -0x7],AL
LAB_1018_d275:
1018:d275  c45e06           LES BX,[BP + 0x6]
1018:d278  81c31e05         ADD BX,0x51e
1018:d27c  8b46fe           MOV AX,word ptr [BP + -0x2]
1018:d27f  c1e002           SHL AX,0x2
1018:d282  03d8             ADD BX,AX
1018:d284  66268b07         MOV EAX,dword ptr ES:[BX]
1018:d288  660146ee         ADD dword ptr [BP + -0x12],EAX
1018:d28c  8b46ee           MOV AX,word ptr [BP + -0x12]
1018:d28f  8b56f0           MOV DX,word ptr [BP + -0x10]
1018:d292  8ac4             MOV AL,AH
1018:d294  8ae2             MOV AH,DL
1018:d296  8ad6             MOV DL,DH
1018:d298  02f6             ADD DH,DH
1018:d29a  1af6             SBB DH,DH
1018:d29c  d1fa             SAR DX,0x1
1018:d29e  d1d8             RCR AX,0x1
1018:d2a0  d1fa             SAR DX,0x1
1018:d2a2  d1d8             RCR AX,0x1
1018:d2a4  8bf0             MOV SI,AX
1018:d2a6  3bf7             CMP SI,DI
1018:d2a8  0f8e6eff         JLE 0x1018:d21a
1018:d2ac  807ef900         CMP byte ptr [BP + -0x7],0x0
1018:d2b0  0f849600         JZ 0x1018:d34a
1018:d2b4  3946d4           CMP word ptr [BP + -0x2c],AX
1018:d2b7  7d03             JGE 0x1018:d2bc
1018:d2b9  8b76d4           MOV SI,word ptr [BP + -0x2c]
LAB_1018_d2bc:
1018:d2bc  807ef9f6         CMP byte ptr [BP + -0x7],0xf6
1018:d2c0  725c             JC 0x1018:d31e
1018:d2c2  8a4ef9           MOV CL,byte ptr [BP + -0x7]
1018:d2c5  2aed             SUB CH,CH
1018:d2c7  81e9f600         SUB CX,0xf6
1018:d2cb  3bfe             CMP DI,SI
1018:d2cd  0f8d9100         JGE 0x1018:d362
1018:d2d1  8ae1             MOV AH,CL
1018:d2d3  2ac0             SUB AL,AL
1018:d2d5  034606           ADD AX,word ptr [BP + 0x6]
1018:d2d8  051e1f           ADD AX,0x1f1e
1018:d2db  8946c0           MOV word ptr [BP + -0x40],AX
1018:d2de  8c46c2           MOV word ptr [BP + -0x3e],ES
1018:d2e1  8bc6             MOV AX,SI
1018:d2e3  2bc7             SUB AX,DI
1018:d2e5  8946fe           MOV word ptr [BP + -0x2],AX
1018:d2e8  03f8             ADD DI,AX
1018:d2ea  894ef6           MOV word ptr [BP + -0xa],CX
1018:d2ed  897eda           MOV word ptr [BP + -0x26],DI
1018:d2f0  8bf0             MOV SI,AX
LAB_1018_d2f2:
1018:d2f2  c45ef2           LES BX,[BP + -0xe]
1018:d2f5  268a1f           MOV BL,byte ptr ES:[BX]
1018:d2f8  2aff             SUB BH,BH
1018:d2fa  035ec0           ADD BX,word ptr [BP + -0x40]
1018:d2fd  8e46c2           MOV ES,word ptr [BP + -0x3e]
1018:d300  268a07           MOV AL,byte ptr ES:[BX]
1018:d303  c45ef2           LES BX,[BP + -0xe]
1018:d306  268807           MOV byte ptr ES:[BX],AL
1018:d309  8346f201         ADD word ptr [BP + -0xe],0x1
1018:d30d  1bc0             SBB AX,AX
1018:d30f  256c00           AND AX,0x6c
1018:d312  0146f4           ADD word ptr [BP + -0xc],AX
1018:d315  4e               DEC SI
1018:d316  75da             JNZ 0x1018:d2f2
LAB_1018_d318:
1018:d318  8b7eda           MOV DI,word ptr [BP + -0x26]
1018:d31b  eb45             JMP 0x1018:d362
LAB_1018_d31e:
1018:d31e  3bfe             CMP DI,SI
1018:d320  7d40             JGE 0x1018:d362
1018:d322  8bd6             MOV DX,SI
1018:d324  2bd7             SUB DX,DI
1018:d326  03fa             ADD DI,DX
1018:d328  8956fe           MOV word ptr [BP + -0x2],DX
1018:d32b  897eda           MOV word ptr [BP + -0x26],DI
1018:d32e  8bf2             MOV SI,DX
LAB_1018_d330:
1018:d330  8a46f9           MOV AL,byte ptr [BP + -0x7]
1018:d333  c45ef2           LES BX,[BP + -0xe]
1018:d336  8346f201         ADD word ptr [BP + -0xe],0x1
1018:d33a  7305             JNC 0x1018:d341
1018:d33c  8146f46c00       ADD word ptr [BP + -0xc],0x6c
LAB_1018_d341:
1018:d341  268807           MOV byte ptr ES:[BX],AL
1018:d344  4e               DEC SI
1018:d345  75e9             JNZ 0x1018:d330
1018:d347  ebcf             JMP 0x1018:d318
LAB_1018_d34a:
1018:d34a  2bc7             SUB AX,DI
1018:d34c  99               CWD
1018:d34d  8bde             MOV BX,SI
1018:d34f  2bf6             SUB SI,SI
1018:d351  8bc8             MOV CX,AX
1018:d353  014ef2           ADD word ptr [BP + -0xe],CX
1018:d356  13f2             ADC SI,DX
1018:d358  b96800           MOV CX,0x68
1018:d35b  d3e6             SHL SI,CL
1018:d35d  0176f4           ADD word ptr [BP + -0xc],SI
1018:d360  8bfb             MOV DI,BX
LAB_1018_d362:
1018:d362  397ed4           CMP word ptr [BP + -0x2c],DI
1018:d365  0f8fb1fe         JG 0x1018:d21a
1018:d369  8b76d6           MOV SI,word ptr [BP + -0x2a]
1018:d36c  0bf6             OR SI,SI
1018:d36e  7419             JZ 0x1018:d389
1018:d370  8bc6             MOV AX,SI
1018:d372  99               CWD
1018:d373  2bdb             SUB BX,BX
1018:d375  8bce             MOV CX,SI
1018:d377  014efa           ADD word ptr [BP + -0x6],CX
1018:d37a  13da             ADC BX,DX
1018:d37c  b96800           MOV CX,0x68
1018:d37f  d3e3             SHL BX,CL
1018:d381  015efc           ADD word ptr [BP + -0x4],BX
1018:d384  33f6             XOR SI,SI
1018:d386  8976d6           MOV word ptr [BP + -0x2a],SI
LAB_1018_d389:
1018:d389  c45efa           LES BX,[BP + -0x6]
1018:d38c  8346fa01         ADD word ptr [BP + -0x6],0x1
1018:d390  7305             JNC 0x1018:d397
1018:d392  8146fc6c00       ADD word ptr [BP + -0x4],0x6c
LAB_1018_d397:
1018:d397  268a07           MOV AL,byte ptr ES:[BX]
1018:d39a  8846f9           MOV byte ptr [BP + -0x7],AL
1018:d39d  a880             TEST AL,0x80
1018:d39f  7413             JZ 0x1018:d3b4
1018:d3a1  3cff             CMP AL,0xff
1018:d3a3  7429             JZ 0x1018:d3ce
1018:d3a5  8346fa01         ADD word ptr [BP + -0x6],0x1
1018:d3a9  1bc0             SBB AX,AX
1018:d3ab  256c00           AND AX,0x6c
1018:d3ae  0146fc           ADD word ptr [BP + -0x4],AX
1018:d3b1  ebd6             JMP 0x1018:d389
LAB_1018_d3b4:
1018:d3b4  8a46f9           MOV AL,byte ptr [BP + -0x7]
1018:d3b7  2ae4             SUB AH,AH
1018:d3b9  40               INC AX
1018:d3ba  99               CWD
1018:d3bb  2bdb             SUB BX,BX
1018:d3bd  8bc8             MOV CX,AX
1018:d3bf  014efa           ADD word ptr [BP + -0x6],CX
1018:d3c2  13da             ADC BX,DX
1018:d3c4  b96800           MOV CX,0x68
1018:d3c7  d3e3             SHL BX,CL
1018:d3c9  015efc           ADD word ptr [BP + -0x4],BX
1018:d3cc  ebbb             JMP 0x1018:d389
LAB_1018_d3ce:
1018:d3ce  8b46d8           MOV AX,word ptr [BP + -0x28]
1018:d3d1  8946f6           MOV word ptr [BP + -0xa],AX
1018:d3d4  e9bffd           JMP 0x1018:d196
LAB_1018_d3d8:
1018:d3d8  8a46f9           MOV AL,byte ptr [BP + -0x7]
1018:d3db  2ae4             SUB AH,AH
1018:d3dd  40               INC AX
1018:d3de  99               CWD
1018:d3df  2bdb             SUB BX,BX
1018:d3e1  8bc8             MOV CX,AX
1018:d3e3  014efa           ADD word ptr [BP + -0x6],CX
1018:d3e6  13da             ADC BX,DX
1018:d3e8  b96800           MOV CX,0x68
1018:d3eb  d3e3             SHL BX,CL
1018:d3ed  015efc           ADD word ptr [BP + -0x4],BX
LAB_1018_d3f0:
1018:d3f0  c45efa           LES BX,[BP + -0x6]
1018:d3f3  8346fa01         ADD word ptr [BP + -0x6],0x1
1018:d3f7  7305             JNC 0x1018:d3fe
1018:d3f9  8146fc6c00       ADD word ptr [BP + -0x4],0x6c
LAB_1018_d3fe:
1018:d3fe  268a07           MOV AL,byte ptr ES:[BX]
1018:d401  8846f9           MOV byte ptr [BP + -0x7],AL
1018:d404  a880             TEST AL,0x80
1018:d406  74d0             JZ 0x1018:d3d8
1018:d408  3cff             CMP AL,0xff
1018:d40a  0f8488fd         JZ 0x1018:d196
1018:d40e  8346fa01         ADD word ptr [BP + -0x6],0x1
1018:d412  1bc0             SBB AX,AX
1018:d414  256c00           AND AX,0x6c
1018:d417  0146fc           ADD word ptr [BP + -0x4],AX
1018:d41a  ebd4             JMP 0x1018:d3f0
LAB_1018_d41c:
1018:d41c  b80100           MOV AX,0x1
1018:d41f  5e               POP SI
1018:d420  5f               POP DI
1018:d421  c9               LEAVE
1018:d422  ca0a00           RETF 0xa
LAB_1018_d426:
1018:d426  b8ffff           MOV AX,0xffff
1018:d429  5e               POP SI
1018:d42a  5f               POP DI
1018:d42b  c9               LEAVE
1018:d42c  ca0a00           RETF 0xa

; ==== sprite_DrawMMP1Variant ====
1018:d430  c82e0000         ENTER 0x2e,0x0
1018:d434  57               PUSH DI
1018:d435  56               PUSH SI
1018:d436  c47e06           LES DI,[BP + 0x6]
1018:d439  8b5e0e           MOV BX,word ptr [BP + 0xe]
1018:d43c  8bc3             MOV AX,BX
1018:d43e  c1e002           SHL AX,0x2
1018:d441  8946d6           MOV word ptr [BP + -0x2a],AX
1018:d444  8db5084d         LEA SI,[DI + 0x4d08]
1018:d448  03f0             ADD SI,AX
1018:d44a  6626833c00       CMP dword ptr ES:[SI],0x0
1018:d44f  0f848d03         JZ 0x1018:d7e0
1018:d453  8db5e86b         LEA SI,[DI + 0x6be8]
1018:d457  0376d6           ADD SI,word ptr [BP + -0x2a]
1018:d45a  6626833c00       CMP dword ptr ES:[SI],0x0
1018:d45f  0f8e7d03         JLE 0x1018:d7e0
1018:d463  8d9de86b         LEA BX,[DI + 0x6be8]
1018:d467  8b76d6           MOV SI,word ptr [BP + -0x2a]
1018:d46a  6626813800040000 CMP dword ptr ES:[BX + SI],0x400
1018:d472  7d14             JGE 0x1018:d488
1018:d474  66ff760c         PUSH dword ptr [BP + 0xc]
1018:d478  ff760a           PUSH word ptr [BP + 0xa]
1018:d47b  06               PUSH ES
1018:d47c  57               PUSH DI
1018:d47d  9aa8cf1810       CALLF 0x1018:cfa8
1018:d482  5e               POP SI
1018:d483  5f               POP DI
1018:d484  c9               LEAVE
1018:d485  ca0a00           RETF 0xa
LAB_1018_d488:
1018:d488  6626813800040000 CMP dword ptr ES:[BX + SI],0x400
1018:d490  7e14             JLE 0x1018:d4a6
1018:d492  66ff760c         PUSH dword ptr [BP + 0xc]
1018:d496  ff760a           PUSH word ptr [BP + 0xa]
1018:d499  06               PUSH ES
1018:d49a  57               PUSH DI
1018:d49b  9aecc81810       CALLF 0x1018:c8ec
1018:d4a0  5e               POP SI
1018:d4a1  5f               POP DI
1018:d4a2  c9               LEAVE
1018:d4a3  ca0a00           RETF 0xa
LAB_1018_d4a6:
1018:d4a6  8d9d486a         LEA BX,[DI + 0x6a48]
1018:d4aa  268b00           MOV AX,word ptr ES:[BX + SI]
1018:d4ad  268b5002         MOV DX,word ptr ES:[BX + SI + 0x2]
1018:d4b1  8ac4             MOV AL,AH
1018:d4b3  8ae2             MOV AH,DL
1018:d4b5  8ad6             MOV DL,DH
1018:d4b7  02f6             ADD DH,DH
1018:d4b9  1af6             SBB DH,DH
1018:d4bb  d1fa             SAR DX,0x1
1018:d4bd  d1d8             RCR AX,0x1
1018:d4bf  d1fa             SAR DX,0x1
1018:d4c1  d1d8             RCR AX,0x1
1018:d4c3  8946e2           MOV word ptr [BP + -0x1e],AX
1018:d4c6  66268b855604     MOV EAX,dword ptr ES:[DI + 0x456]
1018:d4cc  668946ea         MOV dword ptr [BP + -0x16],EAX
1018:d4d0  c45e0a           LES BX,[BP + 0xa]
1018:d4d3  268b07           MOV AX,word ptr ES:[BX]
1018:d4d6  8946fc           MOV word ptr [BP + -0x4],AX
1018:d4d9  268b4f04         MOV CX,word ptr ES:[BX + 0x4]
1018:d4dd  894ede           MOV word ptr [BP + -0x22],CX
1018:d4e0  268b4f02         MOV CX,word ptr ES:[BX + 0x2]
1018:d4e4  894efe           MOV word ptr [BP + -0x2],CX
1018:d4e7  268b7706         MOV SI,word ptr ES:[BX + 0x6]
1018:d4eb  8bdf             MOV BX,DI
1018:d4ed  8e4608           MOV ES,word ptr [BP + 0x8]
1018:d4f0  81c3084d         ADD BX,0x4d08
1018:d4f4  035ed6           ADD BX,word ptr [BP + -0x2a]
1018:d4f7  8bc8             MOV CX,AX
1018:d4f9  268b07           MOV AX,word ptr ES:[BX]
1018:d4fc  268b5702         MOV DX,word ptr ES:[BX + 0x2]
1018:d500  052800           ADD AX,0x28
1018:d503  1bdb             SBB BX,BX
1018:d505  81e36c00         AND BX,0x6c
1018:d509  03d3             ADD DX,BX
1018:d50b  8946f2           MOV word ptr [BP + -0xe],AX
1018:d50e  8956f4           MOV word ptr [BP + -0xc],DX
1018:d511  8d9da868         LEA BX,[DI + 0x68a8]
1018:d515  035ed6           ADD BX,word ptr [BP + -0x2a]
1018:d518  268b07           MOV AX,word ptr ES:[BX]
1018:d51b  268b5702         MOV DX,word ptr ES:[BX + 0x2]
1018:d51f  8ac4             MOV AL,AH
1018:d521  8ae2             MOV AH,DL
1018:d523  8ad6             MOV DL,DH
1018:d525  02f6             ADD DH,DH
1018:d527  1af6             SBB DH,DH
1018:d529  d1fa             SAR DX,0x1
1018:d52b  d1d8             RCR AX,0x1
1018:d52d  d1fa             SAR DX,0x1
1018:d52f  d1d8             RCR AX,0x1
1018:d531  8946d8           MOV word ptr [BP + -0x28],AX
1018:d534  8946e0           MOV word ptr [BP + -0x20],AX
1018:d537  3bc1             CMP AX,CX
1018:d539  7d03             JGE 0x1018:d53e
1018:d53b  894ee0           MOV word ptr [BP + -0x20],CX
LAB_1018_d53e:
1018:d53e  8b4ee2           MOV CX,word ptr [BP + -0x1e]
1018:d541  3b4efe           CMP CX,word ptr [BP + -0x2]
1018:d544  7d03             JGE 0x1018:d549
1018:d546  8b4efe           MOV CX,word ptr [BP + -0x2]
LAB_1018_d549:
1018:d549  8b460e           MOV AX,word ptr [BP + 0xe]
1018:d54c  03c0             ADD AX,AX
1018:d54e  8d9de851         LEA BX,[DI + 0x51e8]
1018:d552  03d8             ADD BX,AX
1018:d554  268b07           MOV AX,word ptr ES:[BX]
1018:d557  0346e2           ADD AX,word ptr [BP + -0x1e]
1018:d55a  8946dc           MOV word ptr [BP + -0x24],AX
1018:d55d  3bc6             CMP AX,SI
1018:d55f  7e03             JLE 0x1018:d564
1018:d561  8976dc           MOV word ptr [BP + -0x24],SI
LAB_1018_d564:
1018:d564  8b46e0           MOV AX,word ptr [BP + -0x20]
1018:d567  3946de           CMP word ptr [BP + -0x22],AX
1018:d56a  0f8e7202         JLE 0x1018:d7e0
1018:d56e  3bf1             CMP SI,CX
1018:d570  0f8e6c02         JLE 0x1018:d7e0
1018:d574  894efa           MOV word ptr [BP + -0x6],CX
1018:d577  8bf1             MOV SI,CX
1018:d579  eb46             JMP 0x1018:d5c1
LAB_1018_d57c:
1018:d57c  8a46fd           MOV AL,byte ptr [BP + -0x3]
1018:d57f  2ae4             SUB AH,AH
1018:d581  40               INC AX
1018:d582  99               CWD
1018:d583  2bdb             SUB BX,BX
1018:d585  8bc8             MOV CX,AX
1018:d587  014ef2           ADD word ptr [BP + -0xe],CX
1018:d58a  13da             ADC BX,DX
1018:d58c  b96800           MOV CX,0x68
1018:d58f  d3e3             SHL BX,CL
1018:d591  015ef4           ADD word ptr [BP + -0xc],BX
LAB_1018_d594:
1018:d594  c45ef2           LES BX,[BP + -0xe]
1018:d597  8346f201         ADD word ptr [BP + -0xe],0x1
1018:d59b  7305             JNC 0x1018:d5a2
1018:d59d  8146f46c00       ADD word ptr [BP + -0xc],0x6c
LAB_1018_d5a2:
1018:d5a2  268a07           MOV AL,byte ptr ES:[BX]
1018:d5a5  8846fd           MOV byte ptr [BP + -0x3],AL
1018:d5a8  a880             TEST AL,0x80
1018:d5aa  74d0             JZ 0x1018:d57c
1018:d5ac  3cff             CMP AL,0xff
1018:d5ae  740e             JZ 0x1018:d5be
1018:d5b0  8346f201         ADD word ptr [BP + -0xe],0x1
1018:d5b4  1bc0             SBB AX,AX
1018:d5b6  256c00           AND AX,0x6c
1018:d5b9  0146f4           ADD word ptr [BP + -0xc],AX
1018:d5bc  ebd6             JMP 0x1018:d594
LAB_1018_d5be:
1018:d5be  ff46e2           INC word ptr [BP + -0x1e]
LAB_1018_d5c1:
1018:d5c1  3976e2           CMP word ptr [BP + -0x1e],SI
1018:d5c4  7cce             JL 0x1018:d594
1018:d5c6  66ff76ea         PUSH dword ptr [BP + -0x16]
1018:d5ca  b8e001           MOV AX,0x1e0
1018:d5cd  2b46fa           SUB AX,word ptr [BP + -0x6]
1018:d5d0  99               CWD
1018:d5d1  52               PUSH DX
1018:d5d2  50               PUSH AX
1018:d5d3  6658             POP EAX
1018:d5d5  6659             POP ECX
1018:d5d7  66f7e9           IMUL ECX
1018:d5da  668bd0           MOV EDX,EAX
1018:d5dd  66c1ea10         SHR EDX,0x10
1018:d5e1  8bc8             MOV CX,AX
1018:d5e3  8b46e0           MOV AX,word ptr [BP + -0x20]
1018:d5e6  8bda             MOV BX,DX
1018:d5e8  99               CWD
1018:d5e9  03c1             ADD AX,CX
1018:d5eb  13d3             ADC DX,BX
1018:d5ed  c45e06           LES BX,[BP + 0x6]
1018:d5f0  2603875204       ADD AX,word ptr ES:[BX + 0x452]
1018:d5f5  83d200           ADC DX,0x0
1018:d5f8  b96800           MOV CX,0x68
1018:d5fb  d3e2             SHL DX,CL
1018:d5fd  2603975404       ADD DX,word ptr ES:[BX + 0x454]
1018:d602  8946ee           MOV word ptr [BP + -0x12],AX
1018:d605  8956f0           MOV word ptr [BP + -0x10],DX
1018:d608  c746e40000       MOV word ptr [BP + -0x1c],0x0
1018:d60d  8b76dc           MOV SI,word ptr [BP + -0x24]
1018:d610  8b7ee2           MOV DI,word ptr [BP + -0x1e]
1018:d613  3bf7             CMP SI,DI
1018:d615  0f8ebe01         JLE 0x1018:d7d7
1018:d619  8bc6             MOV AX,SI
1018:d61b  2bc7             SUB AX,DI
1018:d61d  8946da           MOV word ptr [BP + -0x26],AX
LAB_1018_d620:
1018:d620  8b46ea           MOV AX,word ptr [BP + -0x16]
1018:d623  8b56ec           MOV DX,word ptr [BP + -0x14]
1018:d626  f7d8             NEG AX
1018:d628  83d200           ADC DX,0x0
1018:d62b  f7da             NEG DX
1018:d62d  2bdb             SUB BX,BX
1018:d62f  8bc8             MOV CX,AX
1018:d631  014eee           ADD word ptr [BP + -0x12],CX
1018:d634  13da             ADC BX,DX
1018:d636  b96800           MOV CX,0x68
1018:d639  d3e3             SHL BX,CL
1018:d63b  015ef0           ADD word ptr [BP + -0x10],BX
1018:d63e  668b46ee         MOV EAX,dword ptr [BP + -0x12]
1018:d642  668946f6         MOV dword ptr [BP + -0xa],EAX
1018:d646  8b7ee0           MOV DI,word ptr [BP + -0x20]
1018:d649  8b46d8           MOV AX,word ptr [BP + -0x28]
1018:d64c  8946e8           MOV word ptr [BP + -0x18],AX
1018:d64f  8bf0             MOV SI,AX
LAB_1018_d651:
1018:d651  c45ef2           LES BX,[BP + -0xe]
1018:d654  8346f201         ADD word ptr [BP + -0xe],0x1
1018:d658  7305             JNC 0x1018:d65f
1018:d65a  8146f46c00       ADD word ptr [BP + -0xc],0x6c
LAB_1018_d65f:
1018:d65f  268a07           MOV AL,byte ptr ES:[BX]
1018:d662  8846fd           MOV byte ptr [BP + -0x3],AL
1018:d665  837ee400         CMP word ptr [BP + -0x1c],0x0
1018:d669  7405             JZ 0x1018:d670
1018:d66b  ff4ee4           DEC word ptr [BP + -0x1c]
1018:d66e  eb36             JMP 0x1018:d6a6
LAB_1018_d670:
1018:d670  807efd80         CMP byte ptr [BP + -0x3],0x80
1018:d674  730a             JNC 0x1018:d680
1018:d676  8a46fd           MOV AL,byte ptr [BP + -0x3]
1018:d679  2ae4             SUB AH,AH
1018:d67b  8946e4           MOV word ptr [BP + -0x1c],AX
1018:d67e  eb12             JMP 0x1018:d692
LAB_1018_d680:
1018:d680  807efdff         CMP byte ptr [BP + -0x3],0xff
1018:d684  0f844801         JZ 0x1018:d7d0
1018:d688  8a46fd           MOV AL,byte ptr [BP + -0x3]
1018:d68b  2ae4             SUB AH,AH
1018:d68d  2d7f00           SUB AX,0x7f
1018:d690  03f0             ADD SI,AX
LAB_1018_d692:
1018:d692  c45ef2           LES BX,[BP + -0xe]
1018:d695  8346f201         ADD word ptr [BP + -0xe],0x1
1018:d699  7305             JNC 0x1018:d6a0
1018:d69b  8146f46c00       ADD word ptr [BP + -0xc],0x6c
LAB_1018_d6a0:
1018:d6a0  268a07           MOV AL,byte ptr ES:[BX]
1018:d6a3  8846fd           MOV byte ptr [BP + -0x3],AL
LAB_1018_d6a6:
1018:d6a6  46               INC SI
1018:d6a7  3bf7             CMP SI,DI
1018:d6a9  7ea6             JLE 0x1018:d651
1018:d6ab  807efd00         CMP byte ptr [BP + -0x3],0x0
1018:d6af  0f849900         JZ 0x1018:d74c
1018:d6b3  3976de           CMP word ptr [BP + -0x22],SI
1018:d6b6  7d03             JGE 0x1018:d6bb
1018:d6b8  8b76de           MOV SI,word ptr [BP + -0x22]
LAB_1018_d6bb:
1018:d6bb  807efdf6         CMP byte ptr [BP + -0x3],0xf6
1018:d6bf  725f             JC 0x1018:d720
1018:d6c1  8a4efd           MOV CL,byte ptr [BP + -0x3]
1018:d6c4  2aed             SUB CH,CH
1018:d6c6  81e9f600         SUB CX,0xf6
1018:d6ca  3bfe             CMP DI,SI
1018:d6cc  0f8d9400         JGE 0x1018:d764
1018:d6d0  8ae1             MOV AH,CL
1018:d6d2  2ac0             SUB AL,AL
1018:d6d4  034606           ADD AX,word ptr [BP + 0x6]
1018:d6d7  8b5608           MOV DX,word ptr [BP + 0x8]
1018:d6da  051e1f           ADD AX,0x1f1e
1018:d6dd  8946d2           MOV word ptr [BP + -0x2e],AX
1018:d6e0  8956d4           MOV word ptr [BP + -0x2c],DX
1018:d6e3  8bc6             MOV AX,SI
1018:d6e5  2bc7             SUB AX,DI
1018:d6e7  03f8             ADD DI,AX
1018:d6e9  8976e8           MOV word ptr [BP + -0x18],SI
1018:d6ec  897ee6           MOV word ptr [BP + -0x1a],DI
1018:d6ef  8bf0             MOV SI,AX
LAB_1018_d6f1:
1018:d6f1  c45ef6           LES BX,[BP + -0xa]
1018:d6f4  268a1f           MOV BL,byte ptr ES:[BX]
1018:d6f7  2aff             SUB BH,BH
1018:d6f9  035ed2           ADD BX,word ptr [BP + -0x2e]
1018:d6fc  8e46d4           MOV ES,word ptr [BP + -0x2c]
1018:d6ff  268a07           MOV AL,byte ptr ES:[BX]
1018:d702  c45ef6           LES BX,[BP + -0xa]
1018:d705  268807           MOV byte ptr ES:[BX],AL
1018:d708  8346f601         ADD word ptr [BP + -0xa],0x1
1018:d70c  1bc0             SBB AX,AX
1018:d70e  256c00           AND AX,0x6c
1018:d711  0146f8           ADD word ptr [BP + -0x8],AX
1018:d714  4e               DEC SI
1018:d715  75da             JNZ 0x1018:d6f1
LAB_1018_d717:
1018:d717  8b7ee6           MOV DI,word ptr [BP + -0x1a]
1018:d71a  8b76e8           MOV SI,word ptr [BP + -0x18]
1018:d71d  eb45             JMP 0x1018:d764
LAB_1018_d720:
1018:d720  3bfe             CMP DI,SI
1018:d722  7d40             JGE 0x1018:d764
1018:d724  8bd6             MOV DX,SI
1018:d726  2bd7             SUB DX,DI
1018:d728  03fa             ADD DI,DX
1018:d72a  8976e8           MOV word ptr [BP + -0x18],SI
1018:d72d  897ee6           MOV word ptr [BP + -0x1a],DI
1018:d730  8bf2             MOV SI,DX
LAB_1018_d732:
1018:d732  8a46fd           MOV AL,byte ptr [BP + -0x3]
1018:d735  c45ef6           LES BX,[BP + -0xa]
1018:d738  8346f601         ADD word ptr [BP + -0xa],0x1
1018:d73c  7305             JNC 0x1018:d743
1018:d73e  8146f86c00       ADD word ptr [BP + -0x8],0x6c
LAB_1018_d743:
1018:d743  268807           MOV byte ptr ES:[BX],AL
1018:d746  4e               DEC SI
1018:d747  75e9             JNZ 0x1018:d732
1018:d749  ebcc             JMP 0x1018:d717
LAB_1018_d74c:
1018:d74c  8bc6             MOV AX,SI
1018:d74e  2bc7             SUB AX,DI
1018:d750  99               CWD
1018:d751  2bdb             SUB BX,BX
1018:d753  8bc8             MOV CX,AX
1018:d755  014ef6           ADD word ptr [BP + -0xa],CX
1018:d758  13da             ADC BX,DX
1018:d75a  b96800           MOV CX,0x68
1018:d75d  d3e3             SHL BX,CL
1018:d75f  015ef8           ADD word ptr [BP + -0x8],BX
1018:d762  8bfe             MOV DI,SI
LAB_1018_d764:
1018:d764  397ede           CMP word ptr [BP + -0x22],DI
1018:d767  0f8fe6fe         JG 0x1018:d651
1018:d76b  8b76e4           MOV SI,word ptr [BP + -0x1c]
1018:d76e  0bf6             OR SI,SI
1018:d770  7419             JZ 0x1018:d78b
1018:d772  8bc6             MOV AX,SI
1018:d774  99               CWD
1018:d775  2bdb             SUB BX,BX
1018:d777  8bce             MOV CX,SI
1018:d779  014ef2           ADD word ptr [BP + -0xe],CX
1018:d77c  13da             ADC BX,DX
1018:d77e  b96800           MOV CX,0x68
1018:d781  d3e3             SHL BX,CL
1018:d783  015ef4           ADD word ptr [BP + -0xc],BX
1018:d786  33f6             XOR SI,SI
1018:d788  8976e4           MOV word ptr [BP + -0x1c],SI
LAB_1018_d78b:
1018:d78b  c45ef2           LES BX,[BP + -0xe]
1018:d78e  8346f201         ADD word ptr [BP + -0xe],0x1
1018:d792  7305             JNC 0x1018:d799
1018:d794  8146f46c00       ADD word ptr [BP + -0xc],0x6c
LAB_1018_d799:
1018:d799  268a07           MOV AL,byte ptr ES:[BX]
1018:d79c  8846fd           MOV byte ptr [BP + -0x3],AL
1018:d79f  a880             TEST AL,0x80
1018:d7a1  7413             JZ 0x1018:d7b6
1018:d7a3  3cff             CMP AL,0xff
1018:d7a5  7429             JZ 0x1018:d7d0
1018:d7a7  8346f201         ADD word ptr [BP + -0xe],0x1
1018:d7ab  1bc0             SBB AX,AX
1018:d7ad  256c00           AND AX,0x6c
1018:d7b0  0146f4           ADD word ptr [BP + -0xc],AX
1018:d7b3  ebd6             JMP 0x1018:d78b
LAB_1018_d7b6:
1018:d7b6  8a46fd           MOV AL,byte ptr [BP + -0x3]
1018:d7b9  2ae4             SUB AH,AH
1018:d7bb  40               INC AX
1018:d7bc  99               CWD
1018:d7bd  2bdb             SUB BX,BX
1018:d7bf  8bc8             MOV CX,AX
1018:d7c1  014ef2           ADD word ptr [BP + -0xe],CX
1018:d7c4  13da             ADC BX,DX
1018:d7c6  b96800           MOV CX,0x68
1018:d7c9  d3e3             SHL BX,CL
1018:d7cb  015ef4           ADD word ptr [BP + -0xc],BX
1018:d7ce  ebbb             JMP 0x1018:d78b
LAB_1018_d7d0:
1018:d7d0  ff4eda           DEC word ptr [BP + -0x26]
1018:d7d3  0f8549fe         JNZ 0x1018:d620
LAB_1018_d7d7:
1018:d7d7  b80100           MOV AX,0x1
1018:d7da  5e               POP SI
1018:d7db  5f               POP DI
1018:d7dc  c9               LEAVE
1018:d7dd  ca0a00           RETF 0xa
LAB_1018_d7e0:
1018:d7e0  b8ffff           MOV AX,0xffff
1018:d7e3  5e               POP SI
1018:d7e4  5f               POP DI
1018:d7e5  c9               LEAVE
1018:d7e6  ca0a00           RETF 0xa

; ==== sprite_DrawDispatchB ====
1018:d7ea  c8480000         ENTER 0x48,0x0
1018:d7ee  57               PUSH DI
1018:d7ef  56               PUSH SI
1018:d7f0  c47e06           LES DI,[BP + 0x6]
1018:d7f3  8b760e           MOV SI,word ptr [BP + 0xe]
1018:d7f6  8bdf             MOV BX,DI
1018:d7f8  8bc6             MOV AX,SI
1018:d7fa  c1e002           SHL AX,0x2
1018:d7fd  03d8             ADD BX,AX
1018:d7ff  8946c4           MOV word ptr [BP + -0x3c],AX
1018:d802  662683bf084d00   CMP dword ptr ES:[BX + 0x4d08],0x0
1018:d809  0f84a305         JZ 0x1018:ddb0
1018:d80d  8d9de86b         LEA BX,[DI + 0x6be8]
1018:d811  035ec4           ADD BX,word ptr [BP + -0x3c]
1018:d814  6626833f00       CMP dword ptr ES:[BX],0x0
1018:d819  0f8e9305         JLE 0x1018:ddb0
1018:d81d  8bfe             MOV DI,SI
1018:d81f  03fe             ADD DI,SI
1018:d821  8b5e06           MOV BX,word ptr [BP + 0x6]
1018:d824  81c3a84e         ADD BX,0x4ea8
1018:d828  26f60140         TEST byte ptr ES:[BX + DI],0x40
1018:d82c  7428             JZ 0x1018:d856
1018:d82e  8b5e06           MOV BX,word ptr [BP + 0x6]
1018:d831  81c3784f         ADD BX,0x4f78
1018:d835  8b7ec4           MOV DI,word ptr [BP + -0x3c]
1018:d838  6626833931       CMP dword ptr ES:[BX + DI],0x31
1018:d83d  0f856f05         JNZ 0x1018:ddb0
1018:d841  56               PUSH SI
1018:d842  66ff760a         PUSH dword ptr [BP + 0xa]
1018:d846  06               PUSH ES
1018:d847  ff7606           PUSH word ptr [BP + 0x6]
1018:d84a  9aecc81810       CALLF 0x1018:c8ec
1018:d84f  5e               POP SI
1018:d850  5f               POP DI
1018:d851  c9               LEAVE
1018:d852  ca0a00           RETF 0xa
LAB_1018_d856:
1018:d856  8b7e06           MOV DI,word ptr [BP + 0x6]
1018:d859  8d9de86b         LEA BX,[DI + 0x6be8]
1018:d85d  035ec4           ADD BX,word ptr [BP + -0x3c]
1018:d860  66268b07         MOV EAX,dword ptr ES:[BX]
1018:d864  268b5702         MOV DX,word ptr ES:[BX + 0x2]
1018:d868  668946f4         MOV dword ptr [BP + -0xc],EAX
1018:d86c  83fa00           CMP DX,0x0
1018:d86f  7d07             JGE 0x1018:d878
1018:d871  662bc0           SUB EAX,EAX
1018:d874  668946f4         MOV dword ptr [BP + -0xc],EAX
LAB_1018_d878:
1018:d878  837ef600         CMP word ptr [BP + -0xa],0x0
1018:d87c  7c0f             JL 0x1018:d88d
1018:d87e  7f05             JG 0x1018:d885
1018:d880  3dff0f           CMP AX,0xfff
1018:d883  7608             JBE 0x1018:d88d
LAB_1018_d885:
1018:d885  66c746f4ff0f0000 MOV dword ptr [BP + -0xc],0xfff
LAB_1018_d88d:
1018:d88d  668b46f4         MOV EAX,dword ptr [BP + -0xc]
1018:d891  8b56f6           MOV DX,word ptr [BP + -0xa]
1018:d894  662639850e05     CMP dword ptr ES:[DI + 0x50e],EAX
1018:d89a  743c             JZ 0x1018:d8d8
1018:d89c  8946fc           MOV word ptr [BP + -0x4],AX
1018:d89f  8956fe           MOV word ptr [BP + -0x2],DX
1018:d8a2  2689850e05       MOV word ptr ES:[DI + 0x50e],AX
1018:d8a7  2689951005       MOV word ptr ES:[DI + 0x510],DX
1018:d8ac  8d851e05         LEA AX,[DI + 0x51e]
1018:d8b0  8cc2             MOV DX,ES
1018:d8b2  8eda             MOV DS,DX
1018:d8b4  c746f28000       MOV word ptr [BP + -0xe],0x80
1018:d8b9  8946f8           MOV word ptr [BP + -0x8],AX
1018:d8bc  8bf0             MOV SI,AX
1018:d8be  8b4ef2           MOV CX,word ptr [BP + -0xe]
LAB_1018_d8c1:
1018:d8c1  668b46fc         MOV EAX,dword ptr [BP + -0x4]
1018:d8c5  668904           MOV dword ptr [SI],EAX
1018:d8c8  66268b850e05     MOV EAX,dword ptr ES:[DI + 0x50e]
1018:d8ce  660146fc         ADD dword ptr [BP + -0x4],EAX
1018:d8d2  83c604           ADD SI,0x4
1018:d8d5  49               DEC CX
1018:d8d6  75e9             JNZ 0x1018:d8c1
LAB_1018_d8d8:
1018:d8d8  16               PUSH SS
1018:d8d9  1f               POP DS
1018:d8da  8bdf             MOV BX,DI
1018:d8dc  8e4608           MOV ES,word ptr [BP + 0x8]
1018:d8df  81c3486a         ADD BX,0x6a48
1018:d8e3  8b76c4           MOV SI,word ptr [BP + -0x3c]
1018:d8e6  66268b00         MOV EAX,dword ptr ES:[BX + SI]
1018:d8ea  668946e4         MOV dword ptr [BP + -0x1c],EAX
1018:d8ee  8d9da868         LEA BX,[DI + 0x68a8]
1018:d8f2  668946c0         MOV dword ptr [BP + -0x40],EAX
1018:d8f6  66268b00         MOV EAX,dword ptr ES:[BX + SI]
1018:d8fa  268b5002         MOV DX,word ptr ES:[BX + SI + 0x2]
1018:d8fe  668946dc         MOV dword ptr [BP + -0x24],EAX
1018:d902  8bc8             MOV CX,AX
1018:d904  8bda             MOV BX,DX
1018:d906  8b46c0           MOV AX,word ptr [BP + -0x40]
1018:d909  8b56c2           MOV DX,word ptr [BP + -0x3e]
1018:d90c  8ac4             MOV AL,AH
1018:d90e  8ae2             MOV AH,DL
1018:d910  8ad6             MOV DL,DH
1018:d912  02f6             ADD DH,DH
1018:d914  1af6             SBB DH,DH
1018:d916  d1fa             SAR DX,0x1
1018:d918  d1d8             RCR AX,0x1
1018:d91a  d1fa             SAR DX,0x1
1018:d91c  d1d8             RCR AX,0x1
1018:d91e  8946cc           MOV word ptr [BP + -0x34],AX
1018:d921  8b760e           MOV SI,word ptr [BP + 0xe]
1018:d924  03f6             ADD SI,SI
1018:d926  8bc3             MOV AX,BX
1018:d928  8d9de851         LEA BX,[DI + 0x51e8]
1018:d92c  268b10           MOV DX,word ptr ES:[BX + SI]
1018:d92f  8956c8           MOV word ptr [BP + -0x38],DX
1018:d932  66268b955604     MOV EDX,dword ptr ES:[DI + 0x456]
1018:d938  668956ec         MOV dword ptr [BP + -0x14],EDX
1018:d93c  8b760a           MOV SI,word ptr [BP + 0xa]
1018:d93f  8e460c           MOV ES,word ptr [BP + 0xc]
1018:d942  268b14           MOV DX,word ptr ES:[SI]
1018:d945  8956fc           MOV word ptr [BP + -0x4],DX
1018:d948  268b5c04         MOV BX,word ptr ES:[SI + 0x4]
1018:d94c  895ed0           MOV word ptr [BP + -0x30],BX
1018:d94f  268b5c02         MOV BX,word ptr ES:[SI + 0x2]
1018:d953  895efe           MOV word ptr [BP + -0x2],BX
1018:d956  268b5c06         MOV BX,word ptr ES:[SI + 0x6]
1018:d95a  895ec6           MOV word ptr [BP + -0x3a],BX
1018:d95d  8bdf             MOV BX,DI
1018:d95f  8e4608           MOV ES,word ptr [BP + 0x8]
1018:d962  8b76c4           MOV SI,word ptr [BP + -0x3c]
1018:d965  894ebc           MOV word ptr [BP + -0x44],CX
1018:d968  8946be           MOV word ptr [BP + -0x42],AX
1018:d96b  8bca             MOV CX,DX
1018:d96d  268b80084d       MOV AX,word ptr ES:[BX + SI + 0x4d08]
1018:d972  268b900a4d       MOV DX,word ptr ES:[BX + SI + 0x4d0a]
1018:d977  052800           ADD AX,0x28
1018:d97a  1bdf             SBB BX,DI
1018:d97c  81e36c00         AND BX,0x6c
1018:d980  03d3             ADD DX,BX
1018:d982  8946f0           MOV word ptr [BP + -0x10],AX
1018:d985  8956f2           MOV word ptr [BP + -0xe],DX
1018:d988  8b46bc           MOV AX,word ptr [BP + -0x44]
1018:d98b  8b56be           MOV DX,word ptr [BP + -0x42]
1018:d98e  8ac4             MOV AL,AH
1018:d990  8ae2             MOV AH,DL
1018:d992  8ad6             MOV DL,DH
1018:d994  02f6             ADD DH,DH
1018:d996  1af6             SBB DH,DH
1018:d998  d1fa             SAR DX,0x1
1018:d99a  d1d8             RCR AX,0x1
1018:d99c  d1fa             SAR DX,0x1
1018:d99e  d1d8             RCR AX,0x1
1018:d9a0  8946ca           MOV word ptr [BP + -0x36],AX
1018:d9a3  3bc1             CMP AX,CX
1018:d9a5  7d05             JGE 0x1018:d9ac
1018:d9a7  8bc1             MOV AX,CX
1018:d9a9  894eca           MOV word ptr [BP + -0x36],CX
LAB_1018_d9ac:
1018:d9ac  8b5ecc           MOV BX,word ptr [BP + -0x34]
1018:d9af  3b5efe           CMP BX,word ptr [BP + -0x2]
1018:d9b2  7d03             JGE 0x1018:d9b7
1018:d9b4  8b5efe           MOV BX,word ptr [BP + -0x2]
LAB_1018_d9b7:
1018:d9b7  3946d0           CMP word ptr [BP + -0x30],AX
1018:d9ba  0f8ef203         JLE 0x1018:ddb0
1018:d9be  395ec6           CMP word ptr [BP + -0x3a],BX
1018:d9c1  0f8eeb03         JLE 0x1018:ddb0
1018:d9c5  895efc           MOV word ptr [BP + -0x4],BX
LAB_1018_d9c8:
1018:d9c8  8b46c8           MOV AX,word ptr [BP + -0x38]
1018:d9cb  ff4ec8           DEC word ptr [BP + -0x38]
1018:d9ce  0bc0             OR AX,AX
1018:d9d0  0f8ed203         JLE 0x1018:dda6
1018:d9d4  8b5ec6           MOV BX,word ptr [BP + -0x3a]
1018:d9d7  395efc           CMP word ptr [BP + -0x4],BX
1018:d9da  0f8dc803         JGE 0x1018:dda6
1018:d9de  c47606           LES SI,[BP + 0x6]
1018:d9e1  66268b841e05     MOV EAX,dword ptr ES:[SI + 0x51e]
1018:d9e7  660146e4         ADD dword ptr [BP + -0x1c],EAX
1018:d9eb  8b46e4           MOV AX,word ptr [BP + -0x1c]
1018:d9ee  8b56e6           MOV DX,word ptr [BP + -0x1a]
1018:d9f1  8ac4             MOV AL,AH
1018:d9f3  8ae2             MOV AH,DL
1018:d9f5  8ad6             MOV DL,DH
1018:d9f7  02f6             ADD DH,DH
1018:d9f9  1af6             SBB DH,DH
1018:d9fb  d1fa             SAR DX,0x1
1018:d9fd  d1d8             RCR AX,0x1
1018:d9ff  d1fa             SAR DX,0x1
1018:da01  d1d8             RCR AX,0x1
1018:da03  8bf8             MOV DI,AX
1018:da05  3b7efc           CMP DI,word ptr [BP + -0x4]
1018:da08  0f8e8203         JLE 0x1018:dd8e
1018:da0c  3bd8             CMP BX,AX
1018:da0e  7d02             JGE 0x1018:da12
1018:da10  8bfb             MOV DI,BX
LAB_1018_da12:
1018:da12  b8df01           MOV AX,0x1df
1018:da15  2b46fc           SUB AX,word ptr [BP + -0x4]
1018:da18  8946ce           MOV word ptr [BP + -0x32],AX
1018:da1b  b9df01           MOV CX,0x1df
1018:da1e  2bcf             SUB CX,DI
1018:da20  894ed2           MOV word ptr [BP + -0x2e],CX
1018:da23  66ff76ec         PUSH dword ptr [BP + -0x14]
1018:da27  99               CWD
1018:da28  52               PUSH DX
1018:da29  50               PUSH AX
1018:da2a  6658             POP EAX
1018:da2c  6659             POP ECX
1018:da2e  66f7e9           IMUL ECX
1018:da31  668bd0           MOV EDX,EAX
1018:da34  66c1ea10         SHR EDX,0x10
1018:da38  c45e06           LES BX,[BP + 0x6]
1018:da3b  2603875204       ADD AX,word ptr ES:[BX + 0x452]
1018:da40  83d200           ADC DX,0x0
1018:da43  b96800           MOV CX,0x68
1018:da46  d3e2             SHL DX,CL
1018:da48  2603975404       ADD DX,word ptr ES:[BX + 0x454]
1018:da4d  8946e0           MOV word ptr [BP + -0x20],AX
1018:da50  8956e2           MOV word ptr [BP + -0x1e],DX
1018:da53  8b46ca           MOV AX,word ptr [BP + -0x36]
1018:da56  8946d6           MOV word ptr [BP + -0x2a],AX
1018:da59  668b46dc         MOV EAX,dword ptr [BP + -0x24]
1018:da5d  668946e8         MOV dword ptr [BP + -0x18],EAX
1018:da61  8b46d2           MOV AX,word ptr [BP + -0x2e]
1018:da64  40               INC AX
1018:da65  3b46ce           CMP AX,word ptr [BP + -0x32]
1018:da68  0f8c6c01         JL 0x1018:dbd8
1018:da6c  897ecc           MOV word ptr [BP + -0x34],DI
1018:da6f  8b46d6           MOV AX,word ptr [BP + -0x2a]
1018:da72  99               CWD
1018:da73  0346e0           ADD AX,word ptr [BP + -0x20]
1018:da76  83d200           ADC DX,0x0
1018:da79  d3e2             SHL DX,CL
1018:da7b  0356e2           ADD DX,word ptr [BP + -0x1e]
1018:da7e  8946fc           MOV word ptr [BP + -0x4],AX
1018:da81  8956fe           MOV word ptr [BP + -0x2],DX
1018:da84  8b7ed6           MOV DI,word ptr [BP + -0x2a]
LAB_1018_da87:
1018:da87  c746fa0000       MOV word ptr [BP + -0x6],0x0
1018:da8c  c45ef0           LES BX,[BP + -0x10]
1018:da8f  8346f001         ADD word ptr [BP + -0x10],0x1
1018:da93  7305             JNC 0x1018:da9a
1018:da95  8146f26c00       ADD word ptr [BP + -0xe],0x6c
LAB_1018_da9a:
1018:da9a  268a07           MOV AL,byte ptr ES:[BX]
1018:da9d  8846f5           MOV byte ptr [BP + -0xb],AL
1018:daa0  3c80             CMP AL,0x80
1018:daa2  7224             JC 0x1018:dac8
1018:daa4  3cff             CMP AL,0xff
1018:daa6  0f84db02         JZ 0x1018:dd85
1018:daaa  2ae4             SUB AH,AH
1018:daac  2d7f00           SUB AX,0x7f
1018:daaf  8946fa           MOV word ptr [BP + -0x6],AX
1018:dab2  c45ef0           LES BX,[BP + -0x10]
1018:dab5  8346f001         ADD word ptr [BP + -0x10],0x1
1018:dab9  7305             JNC 0x1018:dac0
1018:dabb  8146f26c00       ADD word ptr [BP + -0xe],0x6c
LAB_1018_dac0:
1018:dac0  268a07           MOV AL,byte ptr ES:[BX]
1018:dac3  247f             AND AL,0x7f
1018:dac5  8846f5           MOV byte ptr [BP + -0xb],AL
LAB_1018_dac8:
1018:dac8  c45e06           LES BX,[BP + 0x6]
1018:dacb  81c31e05         ADD BX,0x51e
1018:dacf  8b46fa           MOV AX,word ptr [BP + -0x6]
1018:dad2  c1e002           SHL AX,0x2
1018:dad5  03d8             ADD BX,AX
1018:dad7  66268b07         MOV EAX,dword ptr ES:[BX]
1018:dadb  660146e8         ADD dword ptr [BP + -0x18],EAX
1018:dadf  8b46e8           MOV AX,word ptr [BP + -0x18]
1018:dae2  8b56ea           MOV DX,word ptr [BP + -0x16]
1018:dae5  8ac4             MOV AL,AH
1018:dae7  8ae2             MOV AH,DL
1018:dae9  8ad6             MOV DL,DH
1018:daeb  02f6             ADD DH,DH
1018:daed  1af6             SBB DH,DH
1018:daef  d1fa             SAR DX,0x1
1018:daf1  d1d8             RCR AX,0x1
1018:daf3  d1fa             SAR DX,0x1
1018:daf5  d1d8             RCR AX,0x1
1018:daf7  8bf0             MOV SI,AX
1018:daf9  3bf7             CMP SI,DI
1018:dafb  7e8a             JLE 0x1018:da87
1018:dafd  807ef500         CMP byte ptr [BP + -0xb],0x0
1018:db01  0f849b00         JZ 0x1018:dba0
1018:db05  3946d0           CMP word ptr [BP + -0x30],AX
1018:db08  7d03             JGE 0x1018:db0d
1018:db0a  8b76d0           MOV SI,word ptr [BP + -0x30]
LAB_1018_db0d:
1018:db0d  807ef5f6         CMP byte ptr [BP + -0xb],0xf6
1018:db11  725f             JC 0x1018:db72
1018:db13  8a4ef5           MOV CL,byte ptr [BP + -0xb]
1018:db16  2aed             SUB CH,CH
1018:db18  81e9f600         SUB CX,0xf6
1018:db1c  3bfe             CMP DI,SI
1018:db1e  0f8d9600         JGE 0x1018:dbb8
1018:db22  8ae1             MOV AH,CL
1018:db24  2ac0             SUB AL,AL
1018:db26  034606           ADD AX,word ptr [BP + 0x6]
1018:db29  051e1f           ADD AX,0x1f1e
1018:db2c  8946b8           MOV word ptr [BP + -0x48],AX
1018:db2f  8c46ba           MOV word ptr [BP + -0x46],ES
1018:db32  8bc6             MOV AX,SI
1018:db34  2bc7             SUB AX,DI
1018:db36  8946fa           MOV word ptr [BP + -0x6],AX
1018:db39  03f8             ADD DI,AX
1018:db3b  894eda           MOV word ptr [BP + -0x26],CX
1018:db3e  8976d8           MOV word ptr [BP + -0x28],SI
1018:db41  897ed6           MOV word ptr [BP + -0x2a],DI
1018:db44  8bf0             MOV SI,AX
LAB_1018_db46:
1018:db46  c45efc           LES BX,[BP + -0x4]
1018:db49  268a1f           MOV BL,byte ptr ES:[BX]
1018:db4c  2aff             SUB BH,BH
1018:db4e  035eb8           ADD BX,word ptr [BP + -0x48]
1018:db51  8e46ba           MOV ES,word ptr [BP + -0x46]
1018:db54  268a07           MOV AL,byte ptr ES:[BX]
1018:db57  c45efc           LES BX,[BP + -0x4]
1018:db5a  268807           MOV byte ptr ES:[BX],AL
1018:db5d  8346fc01         ADD word ptr [BP + -0x4],0x1
1018:db61  1bc0             SBB AX,AX
1018:db63  256c00           AND AX,0x6c
1018:db66  0146fe           ADD word ptr [BP + -0x2],AX
1018:db69  4e               DEC SI
1018:db6a  75da             JNZ 0x1018:db46
LAB_1018_db6c:
1018:db6c  8b7ed6           MOV DI,word ptr [BP + -0x2a]
1018:db6f  eb47             JMP 0x1018:dbb8
LAB_1018_db72:
1018:db72  3bfe             CMP DI,SI
1018:db74  7d42             JGE 0x1018:dbb8
1018:db76  8bd6             MOV DX,SI
1018:db78  2bd7             SUB DX,DI
1018:db7a  03fa             ADD DI,DX
1018:db7c  8956fa           MOV word ptr [BP + -0x6],DX
1018:db7f  8976d8           MOV word ptr [BP + -0x28],SI
1018:db82  897ed6           MOV word ptr [BP + -0x2a],DI
1018:db85  8bf2             MOV SI,DX
LAB_1018_db87:
1018:db87  8a46f5           MOV AL,byte ptr [BP + -0xb]
1018:db8a  c45efc           LES BX,[BP + -0x4]
1018:db8d  8346fc01         ADD word ptr [BP + -0x4],0x1
1018:db91  7305             JNC 0x1018:db98
1018:db93  8146fe6c00       ADD word ptr [BP + -0x2],0x6c
LAB_1018_db98:
1018:db98  268807           MOV byte ptr ES:[BX],AL
1018:db9b  4e               DEC SI
1018:db9c  75e9             JNZ 0x1018:db87
1018:db9e  ebcc             JMP 0x1018:db6c
LAB_1018_dba0:
1018:dba0  2bc7             SUB AX,DI
1018:dba2  99               CWD
1018:dba3  8bde             MOV BX,SI
1018:dba5  2bf6             SUB SI,SI
1018:dba7  8bc8             MOV CX,AX
1018:dba9  014efc           ADD word ptr [BP + -0x4],CX
1018:dbac  13f2             ADC SI,DX
1018:dbae  b96800           MOV CX,0x68
1018:dbb1  d3e6             SHL SI,CL
1018:dbb3  0176fe           ADD word ptr [BP + -0x2],SI
1018:dbb6  8bfb             MOV DI,BX
LAB_1018_dbb8:
1018:dbb8  397ed0           CMP word ptr [BP + -0x30],DI
1018:dbbb  0f8fc8fe         JG 0x1018:da87
LAB_1018_dbbf:
1018:dbbf  c45ef0           LES BX,[BP + -0x10]
1018:dbc2  8346f001         ADD word ptr [BP + -0x10],0x1
1018:dbc6  7305             JNC 0x1018:dbcd
1018:dbc8  8146f26c00       ADD word ptr [BP + -0xe],0x6c
LAB_1018_dbcd:
1018:dbcd  26803fff         CMP byte ptr ES:[BX],0xff
1018:dbd1  0f84b001         JZ 0x1018:dd85
1018:dbd5  ebe8             JMP 0x1018:dbbf
LAB_1018_dbd8:
1018:dbd8  897ecc           MOV word ptr [BP + -0x34],DI
LAB_1018_dbdb:
1018:dbdb  33f6             XOR SI,SI
1018:dbdd  c45ef0           LES BX,[BP + -0x10]
1018:dbe0  8346f001         ADD word ptr [BP + -0x10],0x1
1018:dbe4  7305             JNC 0x1018:dbeb
1018:dbe6  8146f26c00       ADD word ptr [BP + -0xe],0x6c
LAB_1018_dbeb:
1018:dbeb  268a07           MOV AL,byte ptr ES:[BX]
1018:dbee  8846f5           MOV byte ptr [BP + -0xb],AL
1018:dbf1  3c80             CMP AL,0x80
1018:dbf3  7223             JC 0x1018:dc18
1018:dbf5  3cff             CMP AL,0xff
1018:dbf7  0f848a01         JZ 0x1018:dd85
1018:dbfb  2ae4             SUB AH,AH
1018:dbfd  8bf0             MOV SI,AX
1018:dbff  83ee7f           SUB SI,0x7f
1018:dc02  c45ef0           LES BX,[BP + -0x10]
1018:dc05  8346f001         ADD word ptr [BP + -0x10],0x1
1018:dc09  7305             JNC 0x1018:dc10
1018:dc0b  8146f26c00       ADD word ptr [BP + -0xe],0x6c
LAB_1018_dc10:
1018:dc10  268a07           MOV AL,byte ptr ES:[BX]
1018:dc13  247f             AND AL,0x7f
1018:dc15  8846f5           MOV byte ptr [BP + -0xb],AL
LAB_1018_dc18:
1018:dc18  c45e06           LES BX,[BP + 0x6]
1018:dc1b  81c31e05         ADD BX,0x51e
1018:dc1f  c1e602           SHL SI,0x2
1018:dc22  66268b00         MOV EAX,dword ptr ES:[BX + SI]
1018:dc26  660146e8         ADD dword ptr [BP + -0x18],EAX
1018:dc2a  8b46e8           MOV AX,word ptr [BP + -0x18]
1018:dc2d  8b56ea           MOV DX,word ptr [BP + -0x16]
1018:dc30  8ac4             MOV AL,AH
1018:dc32  8ae2             MOV AH,DL
1018:dc34  8ad6             MOV DL,DH
1018:dc36  02f6             ADD DH,DH
1018:dc38  1af6             SBB DH,DH
1018:dc3a  d1fa             SAR DX,0x1
1018:dc3c  d1d8             RCR AX,0x1
1018:dc3e  d1fa             SAR DX,0x1
1018:dc40  d1d8             RCR AX,0x1
1018:dc42  8946d8           MOV word ptr [BP + -0x28],AX
1018:dc45  3b46d6           CMP AX,word ptr [BP + -0x2a]
1018:dc48  7e91             JLE 0x1018:dbdb
1018:dc4a  807ef500         CMP byte ptr [BP + -0xb],0x0
1018:dc4e  0f841201         JZ 0x1018:dd64
1018:dc52  3946d0           CMP word ptr [BP + -0x30],AX
1018:dc55  7d06             JGE 0x1018:dc5d
1018:dc57  8b46d0           MOV AX,word ptr [BP + -0x30]
1018:dc5a  8946d8           MOV word ptr [BP + -0x28],AX
LAB_1018_dc5d:
1018:dc5d  8b46ce           MOV AX,word ptr [BP + -0x32]
1018:dc60  8946d4           MOV word ptr [BP + -0x2c],AX
1018:dc63  8b46d6           MOV AX,word ptr [BP + -0x2a]
1018:dc66  99               CWD
1018:dc67  0346e0           ADD AX,word ptr [BP + -0x20]
1018:dc6a  83d200           ADC DX,0x0
1018:dc6d  b96800           MOV CX,0x68
1018:dc70  d3e2             SHL DX,CL
1018:dc72  0356e2           ADD DX,word ptr [BP + -0x1e]
1018:dc75  8946f6           MOV word ptr [BP + -0xa],AX
1018:dc78  8956f8           MOV word ptr [BP + -0x8],DX
1018:dc7b  807ef5f6         CMP byte ptr [BP + -0xb],0xf6
1018:dc7f  0f82c000         JC 0x1018:dd43
1018:dc83  8a46f5           MOV AL,byte ptr [BP + -0xb]
1018:dc86  2ae4             SUB AH,AH
1018:dc88  2df600           SUB AX,0xf6
1018:dc8b  8946da           MOV word ptr [BP + -0x26],AX
1018:dc8e  8ae0             MOV AH,AL
1018:dc90  2ac0             SUB AL,AL
1018:dc92  034606           ADD AX,word ptr [BP + 0x6]
1018:dc95  051e1f           ADD AX,0x1f1e
1018:dc98  8946b8           MOV word ptr [BP + -0x48],AX
1018:dc9b  8c46ba           MOV word ptr [BP + -0x46],ES
LAB_1018_dc9e:
1018:dc9e  8b46d4           MOV AX,word ptr [BP + -0x2c]
1018:dca1  ff4ed4           DEC word ptr [BP + -0x2c]
1018:dca4  3b46d2           CMP AX,word ptr [BP + -0x2e]
1018:dca7  0f8eb900         JLE 0x1018:dd64
1018:dcab  668b46f6         MOV EAX,dword ptr [BP + -0xa]
1018:dcaf  668946fc         MOV dword ptr [BP + -0x4],EAX
1018:dcb3  8b7ed6           MOV DI,word ptr [BP + -0x2a]
1018:dcb6  897efa           MOV word ptr [BP + -0x6],DI
1018:dcb9  8bf7             MOV SI,DI
1018:dcbb  eb24             JMP 0x1018:dce1
LAB_1018_dcbe:
1018:dcbe  c45efc           LES BX,[BP + -0x4]
1018:dcc1  268a1f           MOV BL,byte ptr ES:[BX]
1018:dcc4  2aff             SUB BH,BH
1018:dcc6  035eb8           ADD BX,word ptr [BP + -0x48]
1018:dcc9  8e46ba           MOV ES,word ptr [BP + -0x46]
1018:dccc  268a07           MOV AL,byte ptr ES:[BX]
1018:dccf  c45efc           LES BX,[BP + -0x4]
1018:dcd2  268807           MOV byte ptr ES:[BX],AL
1018:dcd5  8346fc01         ADD word ptr [BP + -0x4],0x1
1018:dcd9  1bc0             SBB AX,AX
1018:dcdb  256c00           AND AX,0x6c
1018:dcde  0146fe           ADD word ptr [BP + -0x2],AX
LAB_1018_dce1:
1018:dce1  8bc6             MOV AX,SI
1018:dce3  46               INC SI
1018:dce4  3b46d8           CMP AX,word ptr [BP + -0x28]
1018:dce7  7cd5             JL 0x1018:dcbe
1018:dce9  8b46ec           MOV AX,word ptr [BP + -0x14]
1018:dcec  8b56ee           MOV DX,word ptr [BP + -0x12]
1018:dcef  f7d8             NEG AX
1018:dcf1  83d200           ADC DX,0x0
1018:dcf4  f7da             NEG DX
1018:dcf6  2bdb             SUB BX,BX
1018:dcf8  8bc8             MOV CX,AX
1018:dcfa  014ef6           ADD word ptr [BP + -0xa],CX
1018:dcfd  13da             ADC BX,DX
1018:dcff  b96800           MOV CX,0x68
1018:dd02  d3e3             SHL BX,CL
1018:dd04  015ef8           ADD word ptr [BP + -0x8],BX
1018:dd07  eb95             JMP 0x1018:dc9e
LAB_1018_dd0a:
1018:dd0a  8a46f5           MOV AL,byte ptr [BP + -0xb]
1018:dd0d  c45efc           LES BX,[BP + -0x4]
1018:dd10  8346fc01         ADD word ptr [BP + -0x4],0x1
1018:dd14  7305             JNC 0x1018:dd1b
1018:dd16  8146fe6c00       ADD word ptr [BP + -0x2],0x6c
LAB_1018_dd1b:
1018:dd1b  268807           MOV byte ptr ES:[BX],AL
LAB_1018_dd1e:
1018:dd1e  8bc6             MOV AX,SI
1018:dd20  46               INC SI
1018:dd21  3bc7             CMP AX,DI
1018:dd23  7ce5             JL 0x1018:dd0a
1018:dd25  8b46ec           MOV AX,word ptr [BP + -0x14]
1018:dd28  8b56ee           MOV DX,word ptr [BP + -0x12]
1018:dd2b  f7d8             NEG AX
1018:dd2d  83d200           ADC DX,0x0
1018:dd30  f7da             NEG DX
1018:dd32  2bdb             SUB BX,BX
1018:dd34  8bc8             MOV CX,AX
1018:dd36  014ef6           ADD word ptr [BP + -0xa],CX
1018:dd39  13da             ADC BX,DX
1018:dd3b  b96800           MOV CX,0x68
1018:dd3e  d3e3             SHL BX,CL
1018:dd40  015ef8           ADD word ptr [BP + -0x8],BX
LAB_1018_dd43:
1018:dd43  8b46d4           MOV AX,word ptr [BP + -0x2c]
1018:dd46  ff4ed4           DEC word ptr [BP + -0x2c]
1018:dd49  3b46d2           CMP AX,word ptr [BP + -0x2e]
1018:dd4c  7e16             JLE 0x1018:dd64
1018:dd4e  668b46f6         MOV EAX,dword ptr [BP + -0xa]
1018:dd52  668946fc         MOV dword ptr [BP + -0x4],EAX
1018:dd56  8b46d6           MOV AX,word ptr [BP + -0x2a]
1018:dd59  8946fa           MOV word ptr [BP + -0x6],AX
1018:dd5c  8bf0             MOV SI,AX
1018:dd5e  8b7ed8           MOV DI,word ptr [BP + -0x28]
1018:dd61  ebbb             JMP 0x1018:dd1e
LAB_1018_dd64:
1018:dd64  8b46d8           MOV AX,word ptr [BP + -0x28]
1018:dd67  8946d6           MOV word ptr [BP + -0x2a],AX
1018:dd6a  3b46d0           CMP AX,word ptr [BP + -0x30]
1018:dd6d  0f8c6afe         JL 0x1018:dbdb
LAB_1018_dd71:
1018:dd71  c45ef0           LES BX,[BP + -0x10]
1018:dd74  8346f001         ADD word ptr [BP + -0x10],0x1
1018:dd78  7305             JNC 0x1018:dd7f
1018:dd7a  8146f26c00       ADD word ptr [BP + -0xe],0x6c
LAB_1018_dd7f:
1018:dd7f  26803fff         CMP byte ptr ES:[BX],0xff
1018:dd83  75ec             JNZ 0x1018:dd71
LAB_1018_dd85:
1018:dd85  8b46cc           MOV AX,word ptr [BP + -0x34]
1018:dd88  8946fc           MOV word ptr [BP + -0x4],AX
1018:dd8b  e93afc           JMP 0x1018:d9c8
LAB_1018_dd8e:
1018:dd8e  c45ef0           LES BX,[BP + -0x10]
1018:dd91  8346f001         ADD word ptr [BP + -0x10],0x1
1018:dd95  7305             JNC 0x1018:dd9c
1018:dd97  8146f26c00       ADD word ptr [BP + -0xe],0x6c
LAB_1018_dd9c:
1018:dd9c  26803fff         CMP byte ptr ES:[BX],0xff
1018:dda0  0f8424fc         JZ 0x1018:d9c8
1018:dda4  ebe8             JMP 0x1018:dd8e
LAB_1018_dda6:
1018:dda6  b80100           MOV AX,0x1
1018:dda9  5e               POP SI
1018:ddaa  5f               POP DI
1018:ddab  c9               LEAVE
1018:ddac  ca0a00           RETF 0xa
LAB_1018_ddb0:
1018:ddb0  b8ffff           MOV AX,0xffff
1018:ddb3  5e               POP SI
1018:ddb4  5f               POP DI
1018:ddb5  c9               LEAVE
1018:ddb6  ca0a00           RETF 0xa

; ==== sprite_DrawDispatch ====
1018:ddba  c83c0000         ENTER 0x3c,0x0
1018:ddbe  57               PUSH DI
1018:ddbf  56               PUSH SI
1018:ddc0  c47e06           LES DI,[BP + 0x6]
1018:ddc3  8b760e           MOV SI,word ptr [BP + 0xe]
1018:ddc6  8bdf             MOV BX,DI
1018:ddc8  8bc6             MOV AX,SI
1018:ddca  c1e002           SHL AX,0x2
1018:ddcd  03d8             ADD BX,AX
1018:ddcf  8946d0           MOV word ptr [BP + -0x30],AX
1018:ddd2  662683bf084d00   CMP dword ptr ES:[BX + 0x4d08],0x0
1018:ddd9  0f84f103         JZ 0x1018:e1ce
1018:dddd  8d9de86b         LEA BX,[DI + 0x6be8]
1018:dde1  035ed0           ADD BX,word ptr [BP + -0x30]
1018:dde4  6626833f00       CMP dword ptr ES:[BX],0x0
1018:dde9  0f8ee103         JLE 0x1018:e1ce
1018:dded  8bfe             MOV DI,SI
1018:ddef  03fe             ADD DI,SI
1018:ddf1  8b5e06           MOV BX,word ptr [BP + 0x6]
1018:ddf4  81c3a84e         ADD BX,0x4ea8
1018:ddf8  26f60140         TEST byte ptr ES:[BX + DI],0x40
1018:ddfc  7428             JZ 0x1018:de26
1018:ddfe  8b5e06           MOV BX,word ptr [BP + 0x6]
1018:de01  81c3784f         ADD BX,0x4f78
1018:de05  8b7ed0           MOV DI,word ptr [BP + -0x30]
1018:de08  6626833931       CMP dword ptr ES:[BX + DI],0x31
1018:de0d  0f85bd03         JNZ 0x1018:e1ce
1018:de11  56               PUSH SI
1018:de12  66ff760a         PUSH dword ptr [BP + 0xa]
1018:de16  06               PUSH ES
1018:de17  ff7606           PUSH word ptr [BP + 0x6]
1018:de1a  9aa8cf1810       CALLF 0x1018:cfa8
1018:de1f  5e               POP SI
1018:de20  5f               POP DI
1018:de21  c9               LEAVE
1018:de22  ca0a00           RETF 0xa
LAB_1018_de26:
1018:de26  8b7e06           MOV DI,word ptr [BP + 0x6]
1018:de29  8d9de86b         LEA BX,[DI + 0x6be8]
1018:de2d  035ed0           ADD BX,word ptr [BP + -0x30]
1018:de30  66268b07         MOV EAX,dword ptr ES:[BX]
1018:de34  268b5702         MOV DX,word ptr ES:[BX + 0x2]
1018:de38  668946f4         MOV dword ptr [BP + -0xc],EAX
1018:de3c  83fa00           CMP DX,0x0
1018:de3f  7d07             JGE 0x1018:de48
1018:de41  662bc0           SUB EAX,EAX
1018:de44  668946f4         MOV dword ptr [BP + -0xc],EAX
LAB_1018_de48:
1018:de48  837ef600         CMP word ptr [BP + -0xa],0x0
1018:de4c  7c0f             JL 0x1018:de5d
1018:de4e  7f05             JG 0x1018:de55
1018:de50  3dff0f           CMP AX,0xfff
1018:de53  7608             JBE 0x1018:de5d
LAB_1018_de55:
1018:de55  66c746f4ff0f0000 MOV dword ptr [BP + -0xc],0xfff
LAB_1018_de5d:
1018:de5d  668b46f4         MOV EAX,dword ptr [BP + -0xc]
1018:de61  8b56f6           MOV DX,word ptr [BP + -0xa]
1018:de64  662639850e05     CMP dword ptr ES:[DI + 0x50e],EAX
1018:de6a  743f             JZ 0x1018:deab
1018:de6c  8946fc           MOV word ptr [BP + -0x4],AX
1018:de6f  8956fe           MOV word ptr [BP + -0x2],DX
1018:de72  2689850e05       MOV word ptr ES:[DI + 0x50e],AX
1018:de77  2689951005       MOV word ptr ES:[DI + 0x510],DX
1018:de7c  8d851e05         LEA AX,[DI + 0x51e]
1018:de80  8cc2             MOV DX,ES
1018:de82  8eda             MOV DS,DX
1018:de84  c746f28000       MOV word ptr [BP + -0xe],0x80
1018:de89  8946f8           MOV word ptr [BP + -0x8],AX
1018:de8c  8bf0             MOV SI,AX
1018:de8e  8b4ef2           MOV CX,word ptr [BP + -0xe]
LAB_1018_de91:
1018:de91  668b46fc         MOV EAX,dword ptr [BP + -0x4]
1018:de95  668904           MOV dword ptr [SI],EAX
1018:de98  66268b850e05     MOV EAX,dword ptr ES:[DI + 0x50e]
1018:de9e  660146fc         ADD dword ptr [BP + -0x4],EAX
1018:dea2  83c604           ADD SI,0x4
1018:dea5  49               DEC CX
1018:dea6  75e9             JNZ 0x1018:de91
1018:dea8  8b760e           MOV SI,word ptr [BP + 0xe]
LAB_1018_deab:
1018:deab  16               PUSH SS
1018:deac  1f               POP DS
1018:dead  8bdf             MOV BX,DI
1018:deaf  8e4608           MOV ES,word ptr [BP + 0x8]
1018:deb2  81c3486a         ADD BX,0x6a48
1018:deb6  035ed0           ADD BX,word ptr [BP + -0x30]
1018:deb9  66268b07         MOV EAX,dword ptr ES:[BX]
1018:debd  668946e4         MOV dword ptr [BP + -0x1c],EAX
1018:dec1  8d9da868         LEA BX,[DI + 0x68a8]
1018:dec5  035ed0           ADD BX,word ptr [BP + -0x30]
1018:dec8  668946cc         MOV dword ptr [BP + -0x34],EAX
1018:decc  66268b07         MOV EAX,dword ptr ES:[BX]
1018:ded0  268b5702         MOV DX,word ptr ES:[BX + 0x2]
1018:ded4  668946e0         MOV dword ptr [BP + -0x20],EAX
1018:ded8  8bc8             MOV CX,AX
1018:deda  8bda             MOV BX,DX
1018:dedc  8b46cc           MOV AX,word ptr [BP + -0x34]
1018:dedf  8b56ce           MOV DX,word ptr [BP + -0x32]
1018:dee2  8ac4             MOV AL,AH
1018:dee4  8ae2             MOV AH,DL
1018:dee6  8ad6             MOV DL,DH
1018:dee8  02f6             ADD DH,DH
1018:deea  1af6             SBB DH,DH
1018:deec  d1fa             SAR DX,0x1
1018:deee  d1d8             RCR AX,0x1
1018:def0  d1fa             SAR DX,0x1
1018:def2  d1d8             RCR AX,0x1
1018:def4  8946da           MOV word ptr [BP + -0x26],AX
1018:def7  8bc6             MOV AX,SI
1018:def9  03c6             ADD AX,SI
1018:defb  8bd3             MOV DX,BX
1018:defd  8d9de851         LEA BX,[DI + 0x51e8]
1018:df01  03d8             ADD BX,AX
1018:df03  268b07           MOV AX,word ptr ES:[BX]
1018:df06  8946d4           MOV word ptr [BP + -0x2c],AX
1018:df09  894ec8           MOV word ptr [BP + -0x38],CX
1018:df0c  8956ca           MOV word ptr [BP + -0x36],DX
1018:df0f  66268b855604     MOV EAX,dword ptr ES:[DI + 0x456]
1018:df15  668946ec         MOV dword ptr [BP + -0x14],EAX
1018:df19  8b5ed0           MOV BX,word ptr [BP + -0x30]
1018:df1c  268b81084d       MOV AX,word ptr ES:[BX + DI + 0x4d08]
1018:df21  268b910a4d       MOV DX,word ptr ES:[BX + DI + 0x4d0a]
1018:df26  052800           ADD AX,0x28
1018:df29  1bc9             SBB CX,CX
1018:df2b  81e16c00         AND CX,0x6c
1018:df2f  03d1             ADD DX,CX
1018:df31  8946f4           MOV word ptr [BP + -0xc],AX
1018:df34  8956f6           MOV word ptr [BP + -0xa],DX
1018:df37  c45e0a           LES BX,[BP + 0xa]
1018:df3a  268b07           MOV AX,word ptr ES:[BX]
1018:df3d  8946fc           MOV word ptr [BP + -0x4],AX
1018:df40  268b4f04         MOV CX,word ptr ES:[BX + 0x4]
1018:df44  894ed8           MOV word ptr [BP + -0x28],CX
1018:df47  268b4f02         MOV CX,word ptr ES:[BX + 0x2]
1018:df4b  894efe           MOV word ptr [BP + -0x2],CX
1018:df4e  268b4f06         MOV CX,word ptr ES:[BX + 0x6]
1018:df52  894ed2           MOV word ptr [BP + -0x2e],CX
1018:df55  8bc8             MOV CX,AX
1018:df57  8b46c8           MOV AX,word ptr [BP + -0x38]
1018:df5a  8b56ca           MOV DX,word ptr [BP + -0x36]
1018:df5d  8ac4             MOV AL,AH
1018:df5f  8ae2             MOV AH,DL
1018:df61  8ad6             MOV DL,DH
1018:df63  02f6             ADD DH,DH
1018:df65  1af6             SBB DH,DH
1018:df67  d1fa             SAR DX,0x1
1018:df69  d1d8             RCR AX,0x1
1018:df6b  d1fa             SAR DX,0x1
1018:df6d  d1d8             RCR AX,0x1
1018:df6f  8946d6           MOV word ptr [BP + -0x2a],AX
1018:df72  3bc1             CMP AX,CX
1018:df74  7d05             JGE 0x1018:df7b
1018:df76  8bc1             MOV AX,CX
1018:df78  894ed6           MOV word ptr [BP + -0x2a],CX
LAB_1018_df7b:
1018:df7b  8b76da           MOV SI,word ptr [BP + -0x26]
1018:df7e  3b76fe           CMP SI,word ptr [BP + -0x2]
1018:df81  7d03             JGE 0x1018:df86
1018:df83  8b76fe           MOV SI,word ptr [BP + -0x2]
LAB_1018_df86:
1018:df86  3946d8           CMP word ptr [BP + -0x28],AX
1018:df89  0f8e4102         JLE 0x1018:e1ce
1018:df8d  3976d2           CMP word ptr [BP + -0x2e],SI
1018:df90  0f8e3a02         JLE 0x1018:e1ce
1018:df94  66ff76ec         PUSH dword ptr [BP + -0x14]
1018:df98  b8e001           MOV AX,0x1e0
1018:df9b  2bc6             SUB AX,SI
1018:df9d  99               CWD
1018:df9e  52               PUSH DX
1018:df9f  50               PUSH AX
1018:dfa0  6658             POP EAX
1018:dfa2  6659             POP ECX
1018:dfa4  66f7e9           IMUL ECX
1018:dfa7  668bd0           MOV EDX,EAX
1018:dfaa  66c1ea10         SHR EDX,0x10
1018:dfae  8bc8             MOV CX,AX
1018:dfb0  8b46d6           MOV AX,word ptr [BP + -0x2a]
1018:dfb3  8bda             MOV BX,DX
1018:dfb5  99               CWD
1018:dfb6  03c1             ADD AX,CX
1018:dfb8  13d3             ADC DX,BX
1018:dfba  8e4608           MOV ES,word ptr [BP + 0x8]
1018:dfbd  2603855204       ADD AX,word ptr ES:[DI + 0x452]
1018:dfc2  83d200           ADC DX,0x0
1018:dfc5  b96800           MOV CX,0x68
1018:dfc8  d3e2             SHL DX,CL
1018:dfca  2603955404       ADD DX,word ptr ES:[DI + 0x454]
1018:dfcf  8946e8           MOV word ptr [BP + -0x18],AX
1018:dfd2  8956ea           MOV word ptr [BP + -0x16],DX
1018:dfd5  8976fc           MOV word ptr [BP + -0x4],SI
LAB_1018_dfd8:
1018:dfd8  8b46d4           MOV AX,word ptr [BP + -0x2c]
1018:dfdb  ff4ed4           DEC word ptr [BP + -0x2c]
1018:dfde  0bc0             OR AX,AX
1018:dfe0  0f8ee001         JLE 0x1018:e1c4
1018:dfe4  8b5ed2           MOV BX,word ptr [BP + -0x2e]
1018:dfe7  395efc           CMP word ptr [BP + -0x4],BX
1018:dfea  0f8dd601         JGE 0x1018:e1c4
1018:dfee  c47606           LES SI,[BP + 0x6]
1018:dff1  66268b841e05     MOV EAX,dword ptr ES:[SI + 0x51e]
1018:dff7  660146e4         ADD dword ptr [BP + -0x1c],EAX
1018:dffb  8b46e4           MOV AX,word ptr [BP + -0x1c]
1018:dffe  8b56e6           MOV DX,word ptr [BP + -0x1a]
1018:e001  8ac4             MOV AL,AH
1018:e003  8ae2             MOV AH,DL
1018:e005  8ad6             MOV DL,DH
1018:e007  02f6             ADD DH,DH
1018:e009  1af6             SBB DH,DH
1018:e00b  d1fa             SAR DX,0x1
1018:e00d  d1d8             RCR AX,0x1
1018:e00f  d1fa             SAR DX,0x1
1018:e011  d1d8             RCR AX,0x1
1018:e013  8bf8             MOV DI,AX
1018:e015  3b7efc           CMP DI,word ptr [BP + -0x4]
1018:e018  0f8e9001         JLE 0x1018:e1ac
1018:e01c  3bd8             CMP BX,AX
1018:e01e  7d02             JGE 0x1018:e022
1018:e020  8bfb             MOV DI,BX
LAB_1018_e022:
1018:e022  8b46ec           MOV AX,word ptr [BP + -0x14]
1018:e025  8b56ee           MOV DX,word ptr [BP + -0x12]
1018:e028  f7d8             NEG AX
1018:e02a  83d200           ADC DX,0x0
1018:e02d  f7da             NEG DX
1018:e02f  2bdb             SUB BX,BX
1018:e031  8bc8             MOV CX,AX
1018:e033  014ee8           ADD word ptr [BP + -0x18],CX
1018:e036  13da             ADC BX,DX
1018:e038  b96800           MOV CX,0x68
1018:e03b  d3e3             SHL BX,CL
1018:e03d  015eea           ADD word ptr [BP + -0x16],BX
1018:e040  668b46e8         MOV EAX,dword ptr [BP + -0x18]
1018:e044  668946f8         MOV dword ptr [BP + -0x8],EAX
1018:e048  8b46d6           MOV AX,word ptr [BP + -0x2a]
1018:e04b  8946dc           MOV word ptr [BP + -0x24],AX
1018:e04e  668b46e0         MOV EAX,dword ptr [BP + -0x20]
1018:e052  668946f0         MOV dword ptr [BP + -0x10],EAX
1018:e056  897eda           MOV word ptr [BP + -0x26],DI
1018:e059  8b7edc           MOV DI,word ptr [BP + -0x24]
LAB_1018_e05c:
1018:e05c  c746fc0000       MOV word ptr [BP + -0x4],0x0
1018:e061  c45ef4           LES BX,[BP + -0xc]
1018:e064  8346f401         ADD word ptr [BP + -0xc],0x1
1018:e068  7305             JNC 0x1018:e06f
1018:e06a  8146f66c00       ADD word ptr [BP + -0xa],0x6c
LAB_1018_e06f:
1018:e06f  268a07           MOV AL,byte ptr ES:[BX]
1018:e072  8846ff           MOV byte ptr [BP + -0x1],AL
1018:e075  3c80             CMP AL,0x80
1018:e077  7224             JC 0x1018:e09d
1018:e079  3cff             CMP AL,0xff
1018:e07b  0f842401         JZ 0x1018:e1a3
1018:e07f  2ae4             SUB AH,AH
1018:e081  2d7f00           SUB AX,0x7f
1018:e084  8946fc           MOV word ptr [BP + -0x4],AX
1018:e087  c45ef4           LES BX,[BP + -0xc]
1018:e08a  8346f401         ADD word ptr [BP + -0xc],0x1
1018:e08e  7305             JNC 0x1018:e095
1018:e090  8146f66c00       ADD word ptr [BP + -0xa],0x6c
LAB_1018_e095:
1018:e095  268a07           MOV AL,byte ptr ES:[BX]
1018:e098  247f             AND AL,0x7f
1018:e09a  8846ff           MOV byte ptr [BP + -0x1],AL
LAB_1018_e09d:
1018:e09d  c45e06           LES BX,[BP + 0x6]
1018:e0a0  81c31e05         ADD BX,0x51e
1018:e0a4  8b46fc           MOV AX,word ptr [BP + -0x4]
1018:e0a7  c1e002           SHL AX,0x2
1018:e0aa  03d8             ADD BX,AX
1018:e0ac  66268b07         MOV EAX,dword ptr ES:[BX]
1018:e0b0  660146f0         ADD dword ptr [BP + -0x10],EAX
1018:e0b4  8b46f0           MOV AX,word ptr [BP + -0x10]
1018:e0b7  8b56f2           MOV DX,word ptr [BP + -0xe]
1018:e0ba  8ac4             MOV AL,AH
1018:e0bc  8ae2             MOV AH,DL
1018:e0be  8ad6             MOV DL,DH
1018:e0c0  02f6             ADD DH,DH
1018:e0c2  1af6             SBB DH,DH
1018:e0c4  d1fa             SAR DX,0x1
1018:e0c6  d1d8             RCR AX,0x1
1018:e0c8  d1fa             SAR DX,0x1
1018:e0ca  d1d8             RCR AX,0x1
1018:e0cc  8bf0             MOV SI,AX
1018:e0ce  3bf7             CMP SI,DI
1018:e0d0  7e8a             JLE 0x1018:e05c
1018:e0d2  807eff00         CMP byte ptr [BP + -0x1],0x0
1018:e0d6  0f849600         JZ 0x1018:e170
1018:e0da  3946d8           CMP word ptr [BP + -0x28],AX
1018:e0dd  7d03             JGE 0x1018:e0e2
1018:e0df  8b76d8           MOV SI,word ptr [BP + -0x28]
LAB_1018_e0e2:
1018:e0e2  807efff6         CMP byte ptr [BP + -0x1],0xf6
1018:e0e6  725c             JC 0x1018:e144
1018:e0e8  8a4eff           MOV CL,byte ptr [BP + -0x1]
1018:e0eb  2aed             SUB CH,CH
1018:e0ed  81e9f600         SUB CX,0xf6
1018:e0f1  3bfe             CMP DI,SI
1018:e0f3  0f8d9100         JGE 0x1018:e188
1018:e0f7  8ae1             MOV AH,CL
1018:e0f9  2ac0             SUB AL,AL
1018:e0fb  034606           ADD AX,word ptr [BP + 0x6]
1018:e0fe  051e1f           ADD AX,0x1f1e
1018:e101  8946c4           MOV word ptr [BP + -0x3c],AX
1018:e104  8c46c6           MOV word ptr [BP + -0x3a],ES
1018:e107  8bc6             MOV AX,SI
1018:e109  2bc7             SUB AX,DI
1018:e10b  8946fe           MOV word ptr [BP + -0x2],AX
1018:e10e  03f8             ADD DI,AX
1018:e110  894efc           MOV word ptr [BP + -0x4],CX
1018:e113  897edc           MOV word ptr [BP + -0x24],DI
1018:e116  8bf0             MOV SI,AX
LAB_1018_e118:
1018:e118  c45ef8           LES BX,[BP + -0x8]
1018:e11b  268a1f           MOV BL,byte ptr ES:[BX]
1018:e11e  2aff             SUB BH,BH
1018:e120  035ec4           ADD BX,word ptr [BP + -0x3c]
1018:e123  8e46c6           MOV ES,word ptr [BP + -0x3a]
1018:e126  268a07           MOV AL,byte ptr ES:[BX]
1018:e129  c45ef8           LES BX,[BP + -0x8]
1018:e12c  268807           MOV byte ptr ES:[BX],AL
1018:e12f  8346f801         ADD word ptr [BP + -0x8],0x1
1018:e133  1bc0             SBB AX,AX
1018:e135  256c00           AND AX,0x6c
1018:e138  0146fa           ADD word ptr [BP + -0x6],AX
1018:e13b  4e               DEC SI
1018:e13c  75da             JNZ 0x1018:e118
LAB_1018_e13e:
1018:e13e  8b7edc           MOV DI,word ptr [BP + -0x24]
1018:e141  eb45             JMP 0x1018:e188
LAB_1018_e144:
1018:e144  3bfe             CMP DI,SI
1018:e146  7d40             JGE 0x1018:e188
1018:e148  8bd6             MOV DX,SI
1018:e14a  2bd7             SUB DX,DI
1018:e14c  03fa             ADD DI,DX
1018:e14e  8956fc           MOV word ptr [BP + -0x4],DX
1018:e151  897edc           MOV word ptr [BP + -0x24],DI
1018:e154  8bf2             MOV SI,DX
LAB_1018_e156:
1018:e156  8a46ff           MOV AL,byte ptr [BP + -0x1]
1018:e159  c45ef8           LES BX,[BP + -0x8]
1018:e15c  8346f801         ADD word ptr [BP + -0x8],0x1
1018:e160  7305             JNC 0x1018:e167
1018:e162  8146fa6c00       ADD word ptr [BP + -0x6],0x6c
LAB_1018_e167:
1018:e167  268807           MOV byte ptr ES:[BX],AL
1018:e16a  4e               DEC SI
1018:e16b  75e9             JNZ 0x1018:e156
1018:e16d  ebcf             JMP 0x1018:e13e
LAB_1018_e170:
1018:e170  2bc7             SUB AX,DI
1018:e172  99               CWD
1018:e173  8bde             MOV BX,SI
1018:e175  2bf6             SUB SI,SI
1018:e177  8bc8             MOV CX,AX
1018:e179  014ef8           ADD word ptr [BP + -0x8],CX
1018:e17c  13f2             ADC SI,DX
1018:e17e  b96800           MOV CX,0x68
1018:e181  d3e6             SHL SI,CL
1018:e183  0176fa           ADD word ptr [BP + -0x6],SI
1018:e186  8bfb             MOV DI,BX
LAB_1018_e188:
1018:e188  397ed8           CMP word ptr [BP + -0x28],DI
1018:e18b  0f8fcdfe         JG 0x1018:e05c
LAB_1018_e18f:
1018:e18f  c45ef4           LES BX,[BP + -0xc]
1018:e192  8346f401         ADD word ptr [BP + -0xc],0x1
1018:e196  7305             JNC 0x1018:e19d
1018:e198  8146f66c00       ADD word ptr [BP + -0xa],0x6c
LAB_1018_e19d:
1018:e19d  26803fff         CMP byte ptr ES:[BX],0xff
1018:e1a1  75ec             JNZ 0x1018:e18f
LAB_1018_e1a3:
1018:e1a3  8b46da           MOV AX,word ptr [BP + -0x26]
1018:e1a6  8946fc           MOV word ptr [BP + -0x4],AX
1018:e1a9  e92cfe           JMP 0x1018:dfd8
LAB_1018_e1ac:
1018:e1ac  c45ef4           LES BX,[BP + -0xc]
1018:e1af  8346f401         ADD word ptr [BP + -0xc],0x1
1018:e1b3  7305             JNC 0x1018:e1ba
1018:e1b5  8146f66c00       ADD word ptr [BP + -0xa],0x6c
LAB_1018_e1ba:
1018:e1ba  26803fff         CMP byte ptr ES:[BX],0xff
1018:e1be  0f8416fe         JZ 0x1018:dfd8
1018:e1c2  ebe8             JMP 0x1018:e1ac
LAB_1018_e1c4:
1018:e1c4  b80100           MOV AX,0x1
1018:e1c7  5e               POP SI
1018:e1c8  5f               POP DI
1018:e1c9  c9               LEAVE
1018:e1ca  ca0a00           RETF 0xa
LAB_1018_e1ce:
1018:e1ce  b8ffff           MOV AX,0xffff
1018:e1d1  5e               POP SI
1018:e1d2  5f               POP DI
1018:e1d3  c9               LEAVE
1018:e1d4  ca0a00           RETF 0xa

; ==== sprite_DrawDispatchC ====
1018:e1d8  c82a0000         ENTER 0x2a,0x0
1018:e1dc  57               PUSH DI
1018:e1dd  56               PUSH SI
1018:e1de  c45e06           LES BX,[BP + 0x6]
1018:e1e1  8b760e           MOV SI,word ptr [BP + 0xe]
1018:e1e4  8bc6             MOV AX,SI
1018:e1e6  c1e002           SHL AX,0x2
1018:e1e9  8946da           MOV word ptr [BP + -0x26],AX
1018:e1ec  8dbf084d         LEA DI,[BX + 0x4d08]
1018:e1f0  03f8             ADD DI,AX
1018:e1f2  6626833d00       CMP dword ptr ES:[DI],0x0
1018:e1f7  0f844f03         JZ 0x1018:e54a
1018:e1fb  8dbfe86b         LEA DI,[BX + 0x6be8]
1018:e1ff  037eda           ADD DI,word ptr [BP + -0x26]
1018:e202  6626833d00       CMP dword ptr ES:[DI],0x0
1018:e207  0f8e3f03         JLE 0x1018:e54a
1018:e20b  81c3e86b         ADD BX,0x6be8
1018:e20f  8b76da           MOV SI,word ptr [BP + -0x26]
1018:e212  6626813800040000 CMP dword ptr ES:[BX + SI],0x400
1018:e21a  7d16             JGE 0x1018:e232
1018:e21c  66ff760c         PUSH dword ptr [BP + 0xc]
1018:e220  ff760a           PUSH word ptr [BP + 0xa]
1018:e223  06               PUSH ES
1018:e224  ff7606           PUSH word ptr [BP + 0x6]
1018:e227  9abadd1810       CALLF 0x1018:ddba
1018:e22c  5e               POP SI
1018:e22d  5f               POP DI
1018:e22e  c9               LEAVE
1018:e22f  ca0a00           RETF 0xa
LAB_1018_e232:
1018:e232  8b5e06           MOV BX,word ptr [BP + 0x6]
1018:e235  81c3e86b         ADD BX,0x6be8
1018:e239  6626813800040000 CMP dword ptr ES:[BX + SI],0x400
1018:e241  7e17             JLE 0x1018:e25a
1018:e243  66ff760c         PUSH dword ptr [BP + 0xc]
1018:e247  ff760a           PUSH word ptr [BP + 0xa]
1018:e24a  06               PUSH ES
1018:e24b  ff7606           PUSH word ptr [BP + 0x6]
1018:e24e  9aead71810       CALLF 0x1018:d7ea
1018:e253  5e               POP SI
1018:e254  5f               POP DI
1018:e255  c9               LEAVE
1018:e256  ca0a00           RETF 0xa
LAB_1018_e25a:
1018:e25a  8b5e06           MOV BX,word ptr [BP + 0x6]
1018:e25d  81c3a84e         ADD BX,0x4ea8
1018:e261  8b760e           MOV SI,word ptr [BP + 0xe]
1018:e264  03f6             ADD SI,SI
1018:e266  26f60040         TEST byte ptr ES:[BX + SI],0x40
1018:e26a  742a             JZ 0x1018:e296
1018:e26c  8b5e06           MOV BX,word ptr [BP + 0x6]
1018:e26f  81c3784f         ADD BX,0x4f78
1018:e273  8b76da           MOV SI,word ptr [BP + -0x26]
1018:e276  6626833831       CMP dword ptr ES:[BX + SI],0x31
1018:e27b  0f85cb02         JNZ 0x1018:e54a
1018:e27f  66ff760c         PUSH dword ptr [BP + 0xc]
1018:e283  ff760a           PUSH word ptr [BP + 0xa]
1018:e286  06               PUSH ES
1018:e287  ff7606           PUSH word ptr [BP + 0x6]
1018:e28a  9a30d41810       CALLF 0x1018:d430
1018:e28f  5e               POP SI
1018:e290  5f               POP DI
1018:e291  c9               LEAVE
1018:e292  ca0a00           RETF 0xa
LAB_1018_e296:
1018:e296  8b760e           MOV SI,word ptr [BP + 0xe]
1018:e299  8b5e06           MOV BX,word ptr [BP + 0x6]
1018:e29c  81c3486a         ADD BX,0x6a48
1018:e2a0  8b7eda           MOV DI,word ptr [BP + -0x26]
1018:e2a3  268b01           MOV AX,word ptr ES:[BX + DI]
1018:e2a6  268b5102         MOV DX,word ptr ES:[BX + DI + 0x2]
1018:e2aa  8ac4             MOV AL,AH
1018:e2ac  8ae2             MOV AH,DL
1018:e2ae  8ad6             MOV DL,DH
1018:e2b0  02f6             ADD DH,DH
1018:e2b2  1af6             SBB DH,DH
1018:e2b4  d1fa             SAR DX,0x1
1018:e2b6  d1d8             RCR AX,0x1
1018:e2b8  d1fa             SAR DX,0x1
1018:e2ba  d1d8             RCR AX,0x1
1018:e2bc  8946e6           MOV word ptr [BP + -0x1a],AX
1018:e2bf  8b5e06           MOV BX,word ptr [BP + 0x6]
1018:e2c2  66268b875604     MOV EAX,dword ptr ES:[BX + 0x456]
1018:e2c8  668946ec         MOV dword ptr [BP + -0x14],EAX
1018:e2cc  c45e0a           LES BX,[BP + 0xa]
1018:e2cf  268b07           MOV AX,word ptr ES:[BX]
1018:e2d2  8946fc           MOV word ptr [BP + -0x4],AX
1018:e2d5  268b4f04         MOV CX,word ptr ES:[BX + 0x4]
1018:e2d9  894ee2           MOV word ptr [BP + -0x1e],CX
1018:e2dc  268b4f02         MOV CX,word ptr ES:[BX + 0x2]
1018:e2e0  894efe           MOV word ptr [BP + -0x2],CX
1018:e2e3  268b7f06         MOV DI,word ptr ES:[BX + 0x6]
1018:e2e7  c45e06           LES BX,[BP + 0x6]
1018:e2ea  81c3084d         ADD BX,0x4d08
1018:e2ee  035eda           ADD BX,word ptr [BP + -0x26]
1018:e2f1  8bc8             MOV CX,AX
1018:e2f3  268b07           MOV AX,word ptr ES:[BX]
1018:e2f6  268b5702         MOV DX,word ptr ES:[BX + 0x2]
1018:e2fa  052800           ADD AX,0x28
1018:e2fd  1bdb             SBB BX,BX
1018:e2ff  81e36c00         AND BX,0x6c
1018:e303  03d3             ADD DX,BX
1018:e305  8946f4           MOV word ptr [BP + -0xc],AX
1018:e308  8956f6           MOV word ptr [BP + -0xa],DX
1018:e30b  8b5e06           MOV BX,word ptr [BP + 0x6]
1018:e30e  81c3a868         ADD BX,0x68a8
1018:e312  035eda           ADD BX,word ptr [BP + -0x26]
1018:e315  268b07           MOV AX,word ptr ES:[BX]
1018:e318  268b5702         MOV DX,word ptr ES:[BX + 0x2]
1018:e31c  8ac4             MOV AL,AH
1018:e31e  8ae2             MOV AH,DL
1018:e320  8ad6             MOV DL,DH
1018:e322  02f6             ADD DH,DH
1018:e324  1af6             SBB DH,DH
1018:e326  d1fa             SAR DX,0x1
1018:e328  d1d8             RCR AX,0x1
1018:e32a  d1fa             SAR DX,0x1
1018:e32c  d1d8             RCR AX,0x1
1018:e32e  8946dc           MOV word ptr [BP + -0x24],AX
1018:e331  8946e4           MOV word ptr [BP + -0x1c],AX
1018:e334  3bc1             CMP AX,CX
1018:e336  7d03             JGE 0x1018:e33b
1018:e338  894ee4           MOV word ptr [BP + -0x1c],CX
LAB_1018_e33b:
1018:e33b  8b4ee6           MOV CX,word ptr [BP + -0x1a]
1018:e33e  3b4efe           CMP CX,word ptr [BP + -0x2]
1018:e341  7d03             JGE 0x1018:e346
1018:e343  8b4efe           MOV CX,word ptr [BP + -0x2]
LAB_1018_e346:
1018:e346  8bc6             MOV AX,SI
1018:e348  03c6             ADD AX,SI
1018:e34a  8b5e06           MOV BX,word ptr [BP + 0x6]
1018:e34d  81c3e851         ADD BX,0x51e8
1018:e351  03d8             ADD BX,AX
1018:e353  268b07           MOV AX,word ptr ES:[BX]
1018:e356  0346e6           ADD AX,word ptr [BP + -0x1a]
1018:e359  8946e0           MOV word ptr [BP + -0x20],AX
1018:e35c  3bc7             CMP AX,DI
1018:e35e  7e03             JLE 0x1018:e363
1018:e360  897ee0           MOV word ptr [BP + -0x20],DI
LAB_1018_e363:
1018:e363  8b46e4           MOV AX,word ptr [BP + -0x1c]
1018:e366  3946e2           CMP word ptr [BP + -0x1e],AX
1018:e369  0f8edd01         JLE 0x1018:e54a
1018:e36d  3bf9             CMP DI,CX
1018:e36f  0f8ed701         JLE 0x1018:e54a
1018:e373  894efc           MOV word ptr [BP + -0x4],CX
1018:e376  8bf1             MOV SI,CX
1018:e378  eb17             JMP 0x1018:e391
LAB_1018_e37a:
1018:e37a  c45ef4           LES BX,[BP + -0xc]
1018:e37d  8346f401         ADD word ptr [BP + -0xc],0x1
1018:e381  7305             JNC 0x1018:e388
1018:e383  8146f66c00       ADD word ptr [BP + -0xa],0x6c
LAB_1018_e388:
1018:e388  26803fff         CMP byte ptr ES:[BX],0xff
1018:e38c  75ec             JNZ 0x1018:e37a
1018:e38e  ff46e6           INC word ptr [BP + -0x1a]
LAB_1018_e391:
1018:e391  3976e6           CMP word ptr [BP + -0x1a],SI
1018:e394  7ce4             JL 0x1018:e37a
1018:e396  66ff76ec         PUSH dword ptr [BP + -0x14]
1018:e39a  b8e001           MOV AX,0x1e0
1018:e39d  2b46fc           SUB AX,word ptr [BP + -0x4]
1018:e3a0  99               CWD
1018:e3a1  52               PUSH DX
1018:e3a2  50               PUSH AX
1018:e3a3  6658             POP EAX
1018:e3a5  6659             POP ECX
1018:e3a7  66f7e9           IMUL ECX
1018:e3aa  668bd0           MOV EDX,EAX
1018:e3ad  66c1ea10         SHR EDX,0x10
1018:e3b1  8bc8             MOV CX,AX
1018:e3b3  8b46e4           MOV AX,word ptr [BP + -0x1c]
1018:e3b6  8bda             MOV BX,DX
1018:e3b8  99               CWD
1018:e3b9  03c1             ADD AX,CX
1018:e3bb  13d3             ADC DX,BX
1018:e3bd  c45e06           LES BX,[BP + 0x6]
1018:e3c0  2603875204       ADD AX,word ptr ES:[BX + 0x452]
1018:e3c5  83d200           ADC DX,0x0
1018:e3c8  b96800           MOV CX,0x68
1018:e3cb  d3e2             SHL DX,CL
1018:e3cd  2603975404       ADD DX,word ptr ES:[BX + 0x454]
1018:e3d2  8946f0           MOV word ptr [BP + -0x10],AX
1018:e3d5  8956f2           MOV word ptr [BP + -0xe],DX
1018:e3d8  8b7ee0           MOV DI,word ptr [BP + -0x20]
1018:e3db  8b76e6           MOV SI,word ptr [BP + -0x1a]
1018:e3de  3bfe             CMP DI,SI
1018:e3e0  0f8e5c01         JLE 0x1018:e540
1018:e3e4  8bc7             MOV AX,DI
1018:e3e6  2bc6             SUB AX,SI
1018:e3e8  8946de           MOV word ptr [BP + -0x22],AX
LAB_1018_e3eb:
1018:e3eb  8b46ec           MOV AX,word ptr [BP + -0x14]
1018:e3ee  8b56ee           MOV DX,word ptr [BP + -0x12]
1018:e3f1  f7d8             NEG AX
1018:e3f3  83d200           ADC DX,0x0
1018:e3f6  f7da             NEG DX
1018:e3f8  2bdb             SUB BX,BX
1018:e3fa  8bc8             MOV CX,AX
1018:e3fc  014ef0           ADD word ptr [BP + -0x10],CX
1018:e3ff  13da             ADC BX,DX
1018:e401  b96800           MOV CX,0x68
1018:e404  d3e3             SHL BX,CL
1018:e406  015ef2           ADD word ptr [BP + -0xe],BX
1018:e409  668b46f0         MOV EAX,dword ptr [BP + -0x10]
1018:e40d  668946f8         MOV dword ptr [BP + -0x8],EAX
1018:e411  8b46e4           MOV AX,word ptr [BP + -0x1c]
1018:e414  8946e8           MOV word ptr [BP + -0x18],AX
1018:e417  8b46dc           MOV AX,word ptr [BP + -0x24]
1018:e41a  8946ea           MOV word ptr [BP + -0x16],AX
1018:e41d  8bf0             MOV SI,AX
1018:e41f  8b7ee8           MOV DI,word ptr [BP + -0x18]
LAB_1018_e422:
1018:e422  c45ef4           LES BX,[BP + -0xc]
1018:e425  8346f401         ADD word ptr [BP + -0xc],0x1
1018:e429  7305             JNC 0x1018:e430
1018:e42b  8146f66c00       ADD word ptr [BP + -0xa],0x6c
LAB_1018_e430:
1018:e430  268a07           MOV AL,byte ptr ES:[BX]
1018:e433  8846ff           MOV byte ptr [BP + -0x1],AL
1018:e436  3c80             CMP AL,0x80
1018:e438  7223             JC 0x1018:e45d
1018:e43a  3cff             CMP AL,0xff
1018:e43c  0f84f900         JZ 0x1018:e539
1018:e440  2ae4             SUB AH,AH
1018:e442  2d7f00           SUB AX,0x7f
1018:e445  03f0             ADD SI,AX
1018:e447  c45ef4           LES BX,[BP + -0xc]
1018:e44a  8346f401         ADD word ptr [BP + -0xc],0x1
1018:e44e  7305             JNC 0x1018:e455
1018:e450  8146f66c00       ADD word ptr [BP + -0xa],0x6c
LAB_1018_e455:
1018:e455  268a07           MOV AL,byte ptr ES:[BX]
1018:e458  247f             AND AL,0x7f
1018:e45a  8846ff           MOV byte ptr [BP + -0x1],AL
LAB_1018_e45d:
1018:e45d  46               INC SI
1018:e45e  3bf7             CMP SI,DI
1018:e460  7ec0             JLE 0x1018:e422
1018:e462  807eff00         CMP byte ptr [BP + -0x1],0x0
1018:e466  0f849c00         JZ 0x1018:e506
1018:e46a  3976e2           CMP word ptr [BP + -0x1e],SI
1018:e46d  7d03             JGE 0x1018:e472
1018:e46f  8b76e2           MOV SI,word ptr [BP + -0x1e]
LAB_1018_e472:
1018:e472  807efff6         CMP byte ptr [BP + -0x1],0xf6
1018:e476  7262             JC 0x1018:e4da
1018:e478  8a4eff           MOV CL,byte ptr [BP + -0x1]
1018:e47b  2aed             SUB CH,CH
1018:e47d  81e9f600         SUB CX,0xf6
1018:e481  3bfe             CMP DI,SI
1018:e483  0f8d9700         JGE 0x1018:e51e
1018:e487  8ae1             MOV AH,CL
1018:e489  2ac0             SUB AL,AL
1018:e48b  034606           ADD AX,word ptr [BP + 0x6]
1018:e48e  8b5608           MOV DX,word ptr [BP + 0x8]
1018:e491  051e1f           ADD AX,0x1f1e
1018:e494  8946d6           MOV word ptr [BP + -0x2a],AX
1018:e497  8956d8           MOV word ptr [BP + -0x28],DX
1018:e49a  8bc6             MOV AX,SI
1018:e49c  2bc7             SUB AX,DI
1018:e49e  8946fe           MOV word ptr [BP + -0x2],AX
1018:e4a1  03f8             ADD DI,AX
1018:e4a3  8976ea           MOV word ptr [BP + -0x16],SI
1018:e4a6  897ee8           MOV word ptr [BP + -0x18],DI
1018:e4a9  8bf0             MOV SI,AX
LAB_1018_e4ab:
1018:e4ab  c45ef8           LES BX,[BP + -0x8]
1018:e4ae  268a1f           MOV BL,byte ptr ES:[BX]
1018:e4b1  2aff             SUB BH,BH
1018:e4b3  035ed6           ADD BX,word ptr [BP + -0x2a]
1018:e4b6  8e46d8           MOV ES,word ptr [BP + -0x28]
1018:e4b9  268a07           MOV AL,byte ptr ES:[BX]
1018:e4bc  c45ef8           LES BX,[BP + -0x8]
1018:e4bf  268807           MOV byte ptr ES:[BX],AL
1018:e4c2  8346f801         ADD word ptr [BP + -0x8],0x1
1018:e4c6  1bc0             SBB AX,AX
1018:e4c8  256c00           AND AX,0x6c
1018:e4cb  0146fa           ADD word ptr [BP + -0x6],AX
1018:e4ce  4e               DEC SI
1018:e4cf  75da             JNZ 0x1018:e4ab
LAB_1018_e4d1:
1018:e4d1  8b7ee8           MOV DI,word ptr [BP + -0x18]
1018:e4d4  8b76ea           MOV SI,word ptr [BP + -0x16]
1018:e4d7  eb45             JMP 0x1018:e51e
LAB_1018_e4da:
1018:e4da  3bfe             CMP DI,SI
1018:e4dc  7d40             JGE 0x1018:e51e
1018:e4de  8bd6             MOV DX,SI
1018:e4e0  2bd7             SUB DX,DI
1018:e4e2  03fa             ADD DI,DX
1018:e4e4  8976ea           MOV word ptr [BP + -0x16],SI
1018:e4e7  897ee8           MOV word ptr [BP + -0x18],DI
1018:e4ea  8bf2             MOV SI,DX
LAB_1018_e4ec:
1018:e4ec  8a46ff           MOV AL,byte ptr [BP + -0x1]
1018:e4ef  c45ef8           LES BX,[BP + -0x8]
1018:e4f2  8346f801         ADD word ptr [BP + -0x8],0x1
1018:e4f6  7305             JNC 0x1018:e4fd
1018:e4f8  8146fa6c00       ADD word ptr [BP + -0x6],0x6c
LAB_1018_e4fd:
1018:e4fd  268807           MOV byte ptr ES:[BX],AL
1018:e500  4e               DEC SI
1018:e501  75e9             JNZ 0x1018:e4ec
1018:e503  ebcc             JMP 0x1018:e4d1
LAB_1018_e506:
1018:e506  8bc6             MOV AX,SI
1018:e508  2bc7             SUB AX,DI
1018:e50a  99               CWD
1018:e50b  2bdb             SUB BX,BX
1018:e50d  8bc8             MOV CX,AX
1018:e50f  014ef8           ADD word ptr [BP + -0x8],CX
1018:e512  13da             ADC BX,DX
1018:e514  b96800           MOV CX,0x68
1018:e517  d3e3             SHL BX,CL
1018:e519  015efa           ADD word ptr [BP + -0x6],BX
1018:e51c  8bfe             MOV DI,SI
LAB_1018_e51e:
1018:e51e  397ee2           CMP word ptr [BP + -0x1e],DI
1018:e521  0f8ffdfe         JG 0x1018:e422
LAB_1018_e525:
1018:e525  c45ef4           LES BX,[BP + -0xc]
1018:e528  8346f401         ADD word ptr [BP + -0xc],0x1
1018:e52c  7305             JNC 0x1018:e533
1018:e52e  8146f66c00       ADD word ptr [BP + -0xa],0x6c
LAB_1018_e533:
1018:e533  26803fff         CMP byte ptr ES:[BX],0xff
1018:e537  75ec             JNZ 0x1018:e525
LAB_1018_e539:
1018:e539  ff4ede           DEC word ptr [BP + -0x22]
1018:e53c  0f85abfe         JNZ 0x1018:e3eb
LAB_1018_e540:
1018:e540  b80100           MOV AX,0x1
1018:e543  5e               POP SI
1018:e544  5f               POP DI
1018:e545  c9               LEAVE
1018:e546  ca0a00           RETF 0xa
LAB_1018_e54a:
1018:e54a  b8ffff           MOV AX,0xffff
1018:e54d  5e               POP SI
1018:e54e  5f               POP DI
1018:e54f  c9               LEAVE
1018:e550  ca0a00           RETF 0xa

; ==== FUN_1018_e554 ====
1018:e554  c80a0000         ENTER 0xa,0x0
1018:e558  57               PUSH DI
1018:e559  56               PUSH SI
1018:e55a  8b5e0c           MOV BX,word ptr [BP + 0xc]
1018:e55d  33c9             XOR CX,CX
1018:e55f  894efe           MOV word ptr [BP + -0x2],CX
1018:e562  8b460e           MOV AX,word ptr [BP + 0xe]
1018:e565  0bc3             OR AX,BX
1018:e567  7413             JZ 0x1018:e57c
1018:e569  8b460e           MOV AX,word ptr [BP + 0xe]
1018:e56c  895efa           MOV word ptr [BP + -0x6],BX
1018:e56f  8ec0             MOV ES,AX
1018:e571  837e0a01         CMP word ptr [BP + 0xa],0x1
1018:e575  750d             JNZ 0x1018:e584
1018:e577  b8ee00           MOV AX,0xee
1018:e57a  eb0b             JMP 0x1018:e587
LAB_1018_e57c:
1018:e57c  8b56fe           MOV DX,word ptr [BP + -0x2]
1018:e57f  16               PUSH SS
1018:e580  1f               POP DS
1018:e581  eb51             JMP 0x1018:e5d4
LAB_1018_e584:
1018:e584  b8b001           MOV AX,0x1b0
LAB_1018_e587:
1018:e587  8cd2             MOV DX,SS
1018:e589  8946f6           MOV word ptr [BP + -0xa],AX
1018:e58c  8eda             MOV DS,DX
1018:e58e  8b7efa           MOV DI,word ptr [BP + -0x6]
LAB_1018_e591:
1018:e591  8bdf             MOV BX,DI
1018:e593  47               INC DI
1018:e594  268a1f           MOV BL,byte ptr ES:[BX]
1018:e597  2aff             SUB BH,BH
1018:e599  83fb20           CMP BX,0x20
1018:e59c  7c18             JL 0x1018:e5b6
1018:e59e  83fb7f           CMP BX,0x7f
1018:e5a1  7d13             JGE 0x1018:e5b6
1018:e5a3  8bf3             MOV SI,BX
1018:e5a5  03f3             ADD SI,BX
1018:e5a7  0376f6           ADD SI,word ptr [BP + -0xa]
1018:e5aa  83ee40           SUB SI,0x40
1018:e5ad  8b4402           MOV AX,word ptr [SI + 0x2]
1018:e5b0  2b04             SUB AX,word ptr [SI]
1018:e5b2  03c8             ADD CX,AX
1018:e5b4  eb0f             JMP 0x1018:e5c5
LAB_1018_e5b6:
1018:e5b6  83fb0a           CMP BX,0xa
1018:e5b9  750a             JNZ 0x1018:e5c5
1018:e5bb  394efe           CMP word ptr [BP + -0x2],CX
1018:e5be  7d03             JGE 0x1018:e5c3
1018:e5c0  894efe           MOV word ptr [BP + -0x2],CX
LAB_1018_e5c3:
1018:e5c3  33c9             XOR CX,CX
LAB_1018_e5c5:
1018:e5c5  0bdb             OR BX,BX
1018:e5c7  75c8             JNZ 0x1018:e591
1018:e5c9  16               PUSH SS
1018:e5ca  1f               POP DS
1018:e5cb  8b56fe           MOV DX,word ptr [BP + -0x2]
1018:e5ce  3bd1             CMP DX,CX
1018:e5d0  7d02             JGE 0x1018:e5d4
1018:e5d2  8bd1             MOV DX,CX
LAB_1018_e5d4:
1018:e5d4  8bc2             MOV AX,DX
1018:e5d6  5e               POP SI
1018:e5d7  5f               POP DI
1018:e5d8  c9               LEAVE
1018:e5d9  ca0a00           RETF 0xa

; ==== stage_DrawSlotClipped ====
1018:e5dc  c8360000         ENTER 0x36,0x0
1018:e5e0  57               PUSH DI
1018:e5e1  56               PUSH SI
1018:e5e2  c47606           LES SI,[BP + 0x6]
1018:e5e5  8d9c286f         LEA BX,[SI + 0x6f28]
1018:e5e9  8b7e0e           MOV DI,word ptr [BP + 0xe]
1018:e5ec  c1e702           SHL DI,0x2
1018:e5ef  6626833900       CMP dword ptr ES:[BX + DI],0x0
1018:e5f4  750a             JNZ 0x1018:e600
LAB_1018_e5f6:
1018:e5f6  b8ffff           MOV AX,0xffff
1018:e5f9  5e               POP SI
1018:e5fa  5f               POP DI
1018:e5fb  c9               LEAVE
1018:e5fc  ca0a00           RETF 0xa
LAB_1018_e600:
1018:e600  8d9cc870         LEA BX,[SI + 0x70c8]
1018:e604  8b7e0e           MOV DI,word ptr [BP + 0xe]
1018:e607  03ff             ADD DI,DI
1018:e609  897ecc           MOV word ptr [BP + -0x34],DI
1018:e60c  26833901         CMP word ptr ES:[BX + DI],0x1
1018:e610  7512             JNZ 0x1018:e624
1018:e612  b96600           MOV CX,0x66
1018:e615  c746f4ee00       MOV word ptr [BP + -0xc],0xee
1018:e61a  8c5ef6           MOV word ptr [BP + -0xa],DS
1018:e61d  8b1eec00         MOV BX,word ptr [0xec]
1018:e621  eb10             JMP 0x1018:e633
LAB_1018_e624:
1018:e624  b96700           MOV CX,0x67
1018:e627  c746f4b001       MOV word ptr [BP + -0xc],0x1b0
1018:e62c  8c5ef6           MOV word ptr [BP + -0xa],DS
1018:e62f  8b1eae01         MOV BX,word ptr [0x1ae]
LAB_1018_e633:
1018:e633  8bc1             MOV AX,CX
1018:e635  c1e002           SHL AX,0x2
1018:e638  8dbcc849         LEA DI,[SI + 0x49c8]
1018:e63c  03f8             ADD DI,AX
1018:e63e  6626833d00       CMP dword ptr ES:[DI],0x0
1018:e643  74b1             JZ 0x1018:e5f6
1018:e645  895eec           MOV word ptr [BP + -0x14],BX
1018:e648  8b5e0e           MOV BX,word ptr [BP + 0xe]
1018:e64b  8bfe             MOV DI,SI
1018:e64d  8bc3             MOV AX,BX
1018:e64f  c1e003           SHL AX,0x3
1018:e652  03f8             ADD DI,AX
1018:e654  268b85287c       MOV AX,word ptr ES:[DI + 0x7c28]
1018:e659  8946e6           MOV word ptr [BP + -0x1a],AX
1018:e65c  262b852c7c       SUB AX,word ptr ES:[DI + 0x7c2c]
1018:e661  f7d8             NEG AX
1018:e663  8946e8           MOV word ptr [BP + -0x18],AX
1018:e666  268b852a7c       MOV AX,word ptr ES:[DI + 0x7c2a]
1018:e66b  8946f2           MOV word ptr [BP + -0xe],AX
1018:e66e  8bc3             MOV AX,BX
1018:e670  c1e002           SHL AX,0x2
1018:e673  8dbc286f         LEA DI,[SI + 0x6f28]
1018:e677  03f8             ADD DI,AX
1018:e679  66268b05         MOV EAX,dword ptr ES:[DI]
1018:e67d  668946ee         MOV dword ptr [BP + -0x12],EAX
1018:e681  894eea           MOV word ptr [BP + -0x16],CX
LAB_1018_e684:
1018:e684  8b46e6           MOV AX,word ptr [BP + -0x1a]
1018:e687  8946f8           MOV word ptr [BP + -0x8],AX
1018:e68a  8dbc3873         LEA DI,[SI + 0x7338]
1018:e68e  037ecc           ADD DI,word ptr [BP + -0x34]
1018:e691  268a05           MOV AL,byte ptr ES:[DI]
1018:e694  2408             AND AL,0x8
1018:e696  750d             JNZ 0x1018:e6a5
1018:e698  8dbc3873         LEA DI,[SI + 0x7338]
1018:e69c  037ecc           ADD DI,word ptr [BP + -0x34]
1018:e69f  26f60502         TEST byte ptr ES:[DI],0x2
1018:e6a3  746f             JZ 0x1018:e714
LAB_1018_e6a5:
1018:e6a5  668b46ee         MOV EAX,dword ptr [BP + -0x12]
1018:e6a9  8b56f0           MOV DX,word ptr [BP + -0x10]
1018:e6ac  668946fc         MOV dword ptr [BP + -0x4],EAX
1018:e6b0  c746fa0000       MOV word ptr [BP + -0x6],0x0
1018:e6b5  8bf8             MOV DI,AX
1018:e6b7  8b4ef4           MOV CX,word ptr [BP + -0xc]
1018:e6ba  8e5ef6           MOV DS,word ptr [BP + -0xa]
1018:e6bd  8ec2             MOV ES,DX
LAB_1018_e6bf:
1018:e6bf  8bdf             MOV BX,DI
1018:e6c1  47               INC DI
1018:e6c2  268a1f           MOV BL,byte ptr ES:[BX]
1018:e6c5  2aff             SUB BH,BH
1018:e6c7  83fb20           CMP BX,0x20
1018:e6ca  7c16             JL 0x1018:e6e2
1018:e6cc  83fb7f           CMP BX,0x7f
1018:e6cf  7d11             JGE 0x1018:e6e2
1018:e6d1  8bf3             MOV SI,BX
1018:e6d3  03f3             ADD SI,BX
1018:e6d5  03f1             ADD SI,CX
1018:e6d7  83ee40           SUB SI,0x40
1018:e6da  8b4402           MOV AX,word ptr [SI + 0x2]
1018:e6dd  2b04             SUB AX,word ptr [SI]
1018:e6df  0146fa           ADD word ptr [BP + -0x6],AX
LAB_1018_e6e2:
1018:e6e2  0bdb             OR BX,BX
1018:e6e4  7405             JZ 0x1018:e6eb
1018:e6e6  83fb0a           CMP BX,0xa
1018:e6e9  75d4             JNZ 0x1018:e6bf
LAB_1018_e6eb:
1018:e6eb  16               PUSH SS
1018:e6ec  1f               POP DS
1018:e6ed  c45e06           LES BX,[BP + 0x6]
1018:e6f0  81c33873         ADD BX,0x7338
1018:e6f4  8b76cc           MOV SI,word ptr [BP + -0x34]
1018:e6f7  268a00           MOV AL,byte ptr ES:[BX + SI]
1018:e6fa  2408             AND AL,0x8
1018:e6fc  7408             JZ 0x1018:e706
1018:e6fe  8b46e8           MOV AX,word ptr [BP + -0x18]
1018:e701  2b46fa           SUB AX,word ptr [BP + -0x6]
1018:e704  eb0b             JMP 0x1018:e711
LAB_1018_e706:
1018:e706  8b46e8           MOV AX,word ptr [BP + -0x18]
1018:e709  2b46fa           SUB AX,word ptr [BP + -0x6]
1018:e70c  99               CWD
1018:e70d  2bc2             SUB AX,DX
1018:e70f  d1f8             SAR AX,0x1
LAB_1018_e711:
1018:e711  0146f8           ADD word ptr [BP + -0x8],AX
LAB_1018_e714:
1018:e714  8b7ef8           MOV DI,word ptr [BP + -0x8]
LAB_1018_e717:
1018:e717  c45eee           LES BX,[BP + -0x12]
1018:e71a  ff46ee           INC word ptr [BP + -0x12]
1018:e71d  268a07           MOV AL,byte ptr ES:[BX]
1018:e720  2ae4             SUB AH,AH
1018:e722  8bf0             MOV SI,AX
1018:e724  83fe20           CMP SI,0x20
1018:e727  0f8ca500         JL 0x1018:e7d0
1018:e72b  83fe7f           CMP SI,0x7f
1018:e72e  0f8d9e00         JGE 0x1018:e7d0
1018:e732  8bd8             MOV BX,AX
1018:e734  03d8             ADD BX,AX
1018:e736  035ef4           ADD BX,word ptr [BP + -0xc]
1018:e739  8e46f6           MOV ES,word ptr [BP + -0xa]
1018:e73c  268b47c0         MOV AX,word ptr ES:[BX + -0x40]
1018:e740  83c3c0           ADD BX,-0x40
1018:e743  8946fc           MOV word ptr [BP + -0x4],AX
1018:e746  262b4702         SUB AX,word ptr ES:[BX + 0x2]
1018:e74a  f7d8             NEG AX
1018:e74c  8946fe           MOV word ptr [BP + -0x2],AX
1018:e74f  8d4ece           LEA CX,[BP + -0x32]
1018:e752  16               PUSH SS
1018:e753  51               PUSH CX
1018:e754  57               PUSH DI
1018:e755  ff76f2           PUSH word ptr [BP + -0xe]
1018:e758  03c7             ADD AX,DI
1018:e75a  50               PUSH AX
1018:e75b  8b46ec           MOV AX,word ptr [BP + -0x14]
1018:e75e  0346f2           ADD AX,word ptr [BP + -0xe]
1018:e761  50               PUSH AX
1018:e762  8946ca           MOV word ptr [BP + -0x36],AX
1018:e765  9a4401f012       CALLF 0x12f0:0144
1018:e76a  8d46de           LEA AX,[BP + -0x22]
1018:e76d  16               PUSH SS
1018:e76e  50               PUSH AX
1018:e76f  8bc7             MOV AX,DI
1018:e771  2b46fc           SUB AX,word ptr [BP + -0x4]
1018:e774  50               PUSH AX
1018:e775  ff76f2           PUSH word ptr [BP + -0xe]
1018:e778  8b46fe           MOV AX,word ptr [BP + -0x2]
1018:e77b  03c7             ADD AX,DI
1018:e77d  50               PUSH AX
1018:e77e  ff76ca           PUSH word ptr [BP + -0x36]
1018:e781  9a4401f012       CALLF 0x12f0:0144
1018:e786  8d46d6           LEA AX,[BP + -0x2a]
1018:e789  16               PUSH SS
1018:e78a  50               PUSH AX
1018:e78b  8d46ce           LEA AX,[BP + -0x32]
1018:e78e  16               PUSH SS
1018:e78f  50               PUSH AX
1018:e790  66ff760a         PUSH dword ptr [BP + 0xa]
1018:e794  9a5801f012       CALLF 0x12f0:0158
1018:e799  0bc0             OR AX,AX
1018:e79b  742c             JZ 0x1018:e7c9
1018:e79d  8b46ea           MOV AX,word ptr [BP + -0x16]
1018:e7a0  c1e003           SHL AX,0x3
1018:e7a3  034606           ADD AX,word ptr [BP + 0x6]
1018:e7a6  8b5608           MOV DX,word ptr [BP + 0x8]
1018:e7a9  05a875           ADD AX,0x75a8
1018:e7ac  52               PUSH DX
1018:e7ad  50               PUSH AX
1018:e7ae  8d46de           LEA AX,[BP + -0x22]
1018:e7b1  16               PUSH SS
1018:e7b2  50               PUSH AX
1018:e7b3  9a4c01f012       CALLF 0x12f0:014c
1018:e7b8  ff76ea           PUSH word ptr [BP + -0x16]
1018:e7bb  8d46d6           LEA AX,[BP + -0x2a]
1018:e7be  16               PUSH SS
1018:e7bf  50               PUSH AX
1018:e7c0  66ff7606         PUSH dword ptr [BP + 0x6]
1018:e7c4  9a6abf1810       CALLF 0x1018:bf6a
LAB_1018_e7c9:
1018:e7c9  8b46fe           MOV AX,word ptr [BP + -0x2]
1018:e7cc  03c7             ADD AX,DI
1018:e7ce  8bf8             MOV DI,AX
LAB_1018_e7d0:
1018:e7d0  0bf6             OR SI,SI
1018:e7d2  7407             JZ 0x1018:e7db
1018:e7d4  83fe0a           CMP SI,0xa
1018:e7d7  0f853cff         JNZ 0x1018:e717
LAB_1018_e7db:
1018:e7db  8b46ec           MOV AX,word ptr [BP + -0x14]
1018:e7de  0146f2           ADD word ptr [BP + -0xe],AX
1018:e7e1  0bf6             OR SI,SI
1018:e7e3  7407             JZ 0x1018:e7ec
1018:e7e5  c47606           LES SI,[BP + 0x6]
1018:e7e8  e999fe           JMP 0x1018:e684
LAB_1018_e7ec:
1018:e7ec  b80100           MOV AX,0x1
1018:e7ef  5e               POP SI
1018:e7f0  5f               POP DI
1018:e7f1  c9               LEAVE
1018:e7f2  ca0a00           RETF 0xa

; ==== stage_DrawSlot ====
1018:e7f6  c8100000         ENTER 0x10,0x0
1018:e7fa  57               PUSH DI
1018:e7fb  56               PUSH SI
1018:e7fc  c47606           LES SI,[BP + 0x6]
1018:e7ff  2683bc040500     CMP word ptr ES:[SI + 0x504],0x0
1018:e805  7509             JNZ 0x1018:e810
1018:e807  33c0             XOR AX,AX
1018:e809  5e               POP SI
1018:e80a  5f               POP DI
1018:e80b  c9               LEAVE
1018:e80c  ca0600           RETF 0x6
LAB_1018_e810:
1018:e810  8b7e0a           MOV DI,word ptr [BP + 0xa]
1018:e813  c746feffff       MOV word ptr [BP + -0x2],0xffff
1018:e818  8bde             MOV BX,SI
1018:e81a  8bc7             MOV AX,DI
1018:e81c  03c7             ADD AX,DI
1018:e81e  8946f4           MOV word ptr [BP + -0xc],AX
1018:e821  03d8             ADD BX,AX
1018:e823  26f687a84e10     TEST byte ptr ES:[BX + 0x4ea8],0x10
1018:e829  0f84fd00         JZ 0x1018:e92a
1018:e82d  8bde             MOV BX,SI
1018:e82f  03d8             ADD BX,AX
1018:e831  26f687a84e01     TEST byte ptr ES:[BX + 0x4ea8],0x1
1018:e837  0f84d600         JZ 0x1018:e911
1018:e83b  8bde             MOV BX,SI
1018:e83d  03d8             ADD BX,AX
1018:e83f  26f687a84e08     TEST byte ptr ES:[BX + 0x4ea8],0x8
1018:e845  0f84c800         JZ 0x1018:e911
1018:e849  8d46f6           LEA AX,[BP + -0xa]
1018:e84c  16               PUSH SS
1018:e84d  50               PUSH AX
1018:e84e  8bc6             MOV AX,SI
1018:e850  8bcf             MOV CX,DI
1018:e852  c1e103           SHL CX,0x3
1018:e855  03c1             ADD AX,CX
1018:e857  8946f0           MOV word ptr [BP + -0x10],AX
1018:e85a  8c46f2           MOV word ptr [BP + -0xe],ES
1018:e85d  2d587d           SUB AX,0x7d58
1018:e860  06               PUSH ES
1018:e861  50               PUSH AX
1018:e862  8b46f0           MOV AX,word ptr [BP + -0x10]
1018:e865  05a875           ADD AX,0x75a8
1018:e868  06               PUSH ES
1018:e869  50               PUSH AX
1018:e86a  9a5801f012       CALLF 0x12f0:0158
1018:e86f  0bc0             OR AX,AX
1018:e871  7447             JZ 0x1018:e8ba
1018:e873  8e4608           MOV ES,word ptr [BP + 0x8]
1018:e876  8bc7             MOV AX,DI
1018:e878  c1e002           SHL AX,0x2
1018:e87b  8d9cc849         LEA BX,[SI + 0x49c8]
1018:e87f  03d8             ADD BX,AX
1018:e881  6626833f00       CMP dword ptr ES:[BX],0x0
1018:e886  7410             JZ 0x1018:e898
1018:e888  57               PUSH DI
1018:e889  8d46f6           LEA AX,[BP + -0xa]
1018:e88c  16               PUSH SS
1018:e88d  50               PUSH AX
1018:e88e  06               PUSH ES
1018:e88f  56               PUSH SI
1018:e890  9a6abf1810       CALLF 0x1018:bf6a
1018:e895  eb20             JMP 0x1018:e8b7
LAB_1018_e898:
1018:e898  8bc7             MOV AX,DI
1018:e89a  c1e002           SHL AX,0x2
1018:e89d  8d9c084d         LEA BX,[SI + 0x4d08]
1018:e8a1  03d8             ADD BX,AX
1018:e8a3  6626833f00       CMP dword ptr ES:[BX],0x0
1018:e8a8  7410             JZ 0x1018:e8ba
1018:e8aa  57               PUSH DI
1018:e8ab  8d46f6           LEA AX,[BP + -0xa]
1018:e8ae  16               PUSH SS
1018:e8af  50               PUSH AX
1018:e8b0  06               PUSH ES
1018:e8b1  56               PUSH SI
1018:e8b2  9ad8e11810       CALLF 0x1018:e1d8
LAB_1018_e8b7:
1018:e8b7  8946fe           MOV word ptr [BP + -0x2],AX
LAB_1018_e8ba:
1018:e8ba  8bde             MOV BX,SI
1018:e8bc  8e4608           MOV ES,word ptr [BP + 0x8]
1018:e8bf  81c33873         ADD BX,0x7338
1018:e8c3  035ef4           ADD BX,word ptr [BP + -0xc]
1018:e8c6  26f60701         TEST byte ptr ES:[BX],0x1
1018:e8ca  7445             JZ 0x1018:e911
1018:e8cc  8bc7             MOV AX,DI
1018:e8ce  c1e002           SHL AX,0x2
1018:e8d1  8d9c286f         LEA BX,[SI + 0x6f28]
1018:e8d5  03d8             ADD BX,AX
1018:e8d7  6626833f00       CMP dword ptr ES:[BX],0x0
1018:e8dc  7433             JZ 0x1018:e911
1018:e8de  8d46f6           LEA AX,[BP + -0xa]
1018:e8e1  16               PUSH SS
1018:e8e2  50               PUSH AX
1018:e8e3  8b46f0           MOV AX,word ptr [BP + -0x10]
1018:e8e6  8b56f2           MOV DX,word ptr [BP + -0xe]
1018:e8e9  2d587d           SUB AX,0x7d58
1018:e8ec  52               PUSH DX
1018:e8ed  50               PUSH AX
1018:e8ee  8b46f0           MOV AX,word ptr [BP + -0x10]
1018:e8f1  05287c           ADD AX,0x7c28
1018:e8f4  52               PUSH DX
1018:e8f5  50               PUSH AX
1018:e8f6  9a5801f012       CALLF 0x12f0:0158
1018:e8fb  0bc0             OR AX,AX
1018:e8fd  7412             JZ 0x1018:e911
1018:e8ff  57               PUSH DI
1018:e900  8d46f6           LEA AX,[BP + -0xa]
1018:e903  16               PUSH SS
1018:e904  50               PUSH AX
1018:e905  ff7608           PUSH word ptr [BP + 0x8]
1018:e908  56               PUSH SI
1018:e909  9adce51810       CALLF 0x1018:e5dc
1018:e90e  8946fe           MOV word ptr [BP + -0x2],AX
LAB_1018_e911:
1018:e911  8bde             MOV BX,SI
1018:e913  035ef4           ADD BX,word ptr [BP + -0xc]
1018:e916  8e4608           MOV ES,word ptr [BP + 0x8]
1018:e919  268b87a84e       MOV AX,word ptr ES:[BX + 0x4ea8]
1018:e91e  24ef             AND AL,0xef
1018:e920  8bde             MOV BX,SI
1018:e922  035ef4           ADD BX,word ptr [BP + -0xc]
1018:e925  268987a84e       MOV word ptr ES:[BX + 0x4ea8],AX
LAB_1018_e92a:
1018:e92a  8b46fe           MOV AX,word ptr [BP + -0x2]
1018:e92d  5e               POP SI
1018:e92e  5f               POP DI
1018:e92f  c9               LEAVE
1018:e930  ca0600           RETF 0x6

; ==== stage_PresentToWindow ====
1018:e934  c8100000         ENTER 0x10,0x0
1018:e938  56               PUSH SI
1018:e939  8e4608           MOV ES,word ptr [BP + 0x8]
1018:e93c  8b5e06           MOV BX,word ptr [BP + 0x6]
1018:e93f  2683bf040500     CMP word ptr ES:[BX + 0x504],0x0
1018:e945  0f841502         JZ 0x1018:eb5e
1018:e949  2683bf060500     CMP word ptr ES:[BX + 0x506],0x0
1018:e94f  751b             JNZ 0x1018:e96c
1018:e951  66b801000100     MOV EAX,0x10001
1018:e957  2689870805       MOV word ptr ES:[BX + 0x508],AX
1018:e95c  268987fc04       MOV word ptr ES:[BX + 0x4fc],AX
1018:e961  66268987f404     MOV dword ptr ES:[BX + 0x4f4],EAX
1018:e967  2689870605       MOV word ptr ES:[BX + 0x506],AX
LAB_1018_e96c:
1018:e96c  8b5e06           MOV BX,word ptr [BP + 0x6]
1018:e96f  2683bf080500     CMP word ptr ES:[BX + 0x508],0x0
1018:e975  743d             JZ 0x1018:e9b4
1018:e977  8e4608           MOV ES,word ptr [BP + 0x8]
1018:e97a  26c78708050000   MOV word ptr ES:[BX + 0x508],0x0
1018:e981  8d46f8           LEA AX,[BP + -0x8]
1018:e984  16               PUSH SS
1018:e985  50               PUSH AX
1018:e986  8d874004         LEA AX,[BX + 0x440]
1018:e98a  06               PUSH ES
1018:e98b  50               PUSH AX
1018:e98c  8bf0             MOV SI,AX
1018:e98e  9a4c01f012       CALLF 0x12f0:014c
1018:e993  c45e06           LES BX,[BP + 0x6]
1018:e996  26ffb73404       PUSH word ptr ES:[BX + 0x434]
1018:e99b  26ff34           PUSH word ptr ES:[SI]
1018:e99e  26ffb74204       PUSH word ptr ES:[BX + 0x442]
1018:e9a3  26ffb74404       PUSH word ptr ES:[BX + 0x444]
1018:e9a8  26ffb74604       PUSH word ptr ES:[BX + 0x446]
1018:e9ad  9adc00f012       CALLF 0x12f0:00dc
1018:e9b2  eb14             JMP 0x1018:e9c8
LAB_1018_e9b4:
1018:e9b4  8d46f8           LEA AX,[BP + -0x8]
1018:e9b7  16               PUSH SS
1018:e9b8  50               PUSH AX
1018:e9b9  8bc3             MOV AX,BX
1018:e9bb  8b5608           MOV DX,word ptr [BP + 0x8]
1018:e9be  053804           ADD AX,0x438
1018:e9c1  52               PUSH DX
1018:e9c2  50               PUSH AX
1018:e9c3  9a4c01f012       CALLF 0x12f0:014c
LAB_1018_e9c8:
1018:e9c8  8d46f8           LEA AX,[BP + -0x8]
1018:e9cb  16               PUSH SS
1018:e9cc  50               PUSH AX
1018:e9cd  c45e06           LES BX,[BP + 0x6]
1018:e9d0  26ffb76404       PUSH word ptr ES:[BX + 0x464]
1018:e9d5  26ffb76604       PUSH word ptr ES:[BX + 0x466]
1018:e9da  9a5401f012       CALLF 0x12f0:0154
1018:e9df  c45e06           LES BX,[BP + 0x6]
1018:e9e2  6626ffb73404     PUSH dword ptr ES:[BX + 0x434]
1018:e9e8  666a05           PUSH 0x5
1018:e9eb  9ab000f012       CALLF 0x12f0:00b0
1018:e9f0  c45e06           LES BX,[BP + 0x6]
1018:e9f3  26c49f2804       LES BX,ES:[BX + 0x428]
1018:e9f8  26c45f14         LES BX,ES:[BX + 0x14]
1018:e9fc  895ef4           MOV word ptr [BP + -0xc],BX
1018:e9ff  8c46f6           MOV word ptr [BP + -0xa],ES
1018:ea02  26837f2600       CMP word ptr ES:[BX + 0x26],0x0
1018:ea07  7435             JZ 0x1018:ea3e
1018:ea09  c45e06           LES BX,[BP + 0x6]
1018:ea0c  26ffb73404       PUSH word ptr ES:[BX + 0x434]
1018:ea11  c45ef4           LES BX,[BP + -0xc]
1018:ea14  26ff7728         PUSH word ptr ES:[BX + 0x28]
1018:ea18  26ff772a         PUSH word ptr ES:[BX + 0x2a]
1018:ea1c  26ff772c         PUSH word ptr ES:[BX + 0x2c]
1018:ea20  26ff772e         PUSH word ptr ES:[BX + 0x2e]
1018:ea24  9adc00f012       CALLF 0x12f0:00dc
1018:ea29  c45e06           LES BX,[BP + 0x6]
1018:ea2c  26ffb73604       PUSH word ptr ES:[BX + 0x436]
1018:ea31  6626ffb73404     PUSH dword ptr ES:[BX + 0x434]
1018:ea37  6a04             PUSH 0x4
1018:ea39  9ab000f012       CALLF 0x12f0:00b0
LAB_1018_ea3e:
1018:ea3e  c45e06           LES BX,[BP + 0x6]
1018:ea41  26ffb73604       PUSH word ptr ES:[BX + 0x436]
1018:ea46  26ffb76404       PUSH word ptr ES:[BX + 0x464]
1018:ea4b  26ffb76604       PUSH word ptr ES:[BX + 0x466]
1018:ea50  9ad400f012       CALLF 0x12f0:00d4
1018:ea55  c45e06           LES BX,[BP + 0x6]
1018:ea58  26ffb72e04       PUSH word ptr ES:[BX + 0x42e]
1018:ea5d  26ffb73604       PUSH word ptr ES:[BX + 0x436]
1018:ea62  9aac00f012       CALLF 0x12f0:00ac
1018:ea67  be0c00           MOV SI,0xc
1018:ea6a  c45e06           LES BX,[BP + 0x6]
1018:ea6d  2683bff40400     CMP word ptr ES:[BX + 0x4f4],0x0
1018:ea73  7403             JZ 0x1018:ea78
1018:ea75  be0800           MOV SI,0x8
LAB_1018_ea78:
1018:ea78  2683bff60400     CMP word ptr ES:[BX + 0x4f6],0x0
1018:ea7e  7403             JZ 0x1018:ea83
1018:ea80  83e6f7           AND SI,0xfff7
LAB_1018_ea83:
1018:ea83  2683bffc0400     CMP word ptr ES:[BX + 0x4fc],0x0
1018:ea89  7436             JZ 0x1018:eac1
1018:ea8b  83e6f7           AND SI,0xfff7
1018:ea8e  26ffb73004       PUSH word ptr ES:[BX + 0x430]
1018:ea93  6668f5000100     PUSH 0x100f5
1018:ea99  8d872215         LEA AX,[BX + 0x1522]
1018:ea9d  06               PUSH ES
1018:ea9e  50               PUSH AX
1018:ea9f  8946f0           MOV word ptr [BP + -0x10],AX
1018:eaa2  8c46f2           MOV word ptr [BP + -0xe],ES
1018:eaa5  9ae800f012       CALLF 0x12f0:00e8
1018:eaaa  c45e06           LES BX,[BP + 0x6]
1018:eaad  26ffb73204       PUSH word ptr ES:[BX + 0x432]
1018:eab2  6668f5000100     PUSH 0x100f5
1018:eab8  66ff76f0         PUSH dword ptr [BP + -0x10]
1018:eabc  9ae401f012       CALLF 0x12f0:01e4
LAB_1018_eac1:
1018:eac1  c45e06           LES BX,[BP + 0x6]
1018:eac4  26ffb73204       PUSH word ptr ES:[BX + 0x432]
1018:eac9  26ffb72e04       PUSH word ptr ES:[BX + 0x42e]
1018:eace  26ffb76404       PUSH word ptr ES:[BX + 0x464]
1018:ead3  26ffb76604       PUSH word ptr ES:[BX + 0x466]
1018:ead8  6668e0018002     PUSH 0x28001e0
1018:eade  06               PUSH ES
1018:eadf  53               PUSH BX
1018:eae0  6626ffb75204     PUSH dword ptr ES:[BX + 0x452]
1018:eae6  666a00           PUSH 0x0
1018:eae9  6668e0018002     PUSH 0x28001e0
1018:eaef  56               PUSH SI
1018:eaf0  9adc01f012       CALLF 0x12f0:01dc
1018:eaf5  c45e06           LES BX,[BP + 0x6]
1018:eaf8  2683bff60400     CMP word ptr ES:[BX + 0x4f6],0x0
1018:eafe  7520             JNZ 0x1018:eb20
1018:eb00  2683bff40400     CMP word ptr ES:[BX + 0x4f4],0x0
1018:eb06  7518             JNZ 0x1018:eb20
1018:eb08  2683bffc0400     CMP word ptr ES:[BX + 0x4fc],0x0
1018:eb0e  7510             JNZ 0x1018:eb20
1018:eb10  2683bffa0400     CMP word ptr ES:[BX + 0x4fa],0x0
1018:eb16  7508             JNZ 0x1018:eb20
1018:eb18  2683bffe0400     CMP word ptr ES:[BX + 0x4fe],0x0
1018:eb1e  742f             JZ 0x1018:eb4f
LAB_1018_eb20:
1018:eb20  26ffb73204       PUSH word ptr ES:[BX + 0x432]
1018:eb25  26ffb72e04       PUSH word ptr ES:[BX + 0x42e]
1018:eb2a  6a00             PUSH 0x0
1018:eb2c  9ae801f012       CALLF 0x12f0:01e8
1018:eb31  33c0             XOR AX,AX
1018:eb33  c45e06           LES BX,[BP + 0x6]
1018:eb36  268987f404       MOV word ptr ES:[BX + 0x4f4],AX
1018:eb3b  268987f604       MOV word ptr ES:[BX + 0x4f6],AX
1018:eb40  268987fe04       MOV word ptr ES:[BX + 0x4fe],AX
1018:eb45  268987fa04       MOV word ptr ES:[BX + 0x4fa],AX
1018:eb4a  268987fc04       MOV word ptr ES:[BX + 0x4fc],AX
LAB_1018_eb4f:
1018:eb4f  c45e06           LES BX,[BP + 0x6]
1018:eb52  26ffb72e04       PUSH word ptr ES:[BX + 0x42e]
1018:eb57  6a00             PUSH 0x0
1018:eb59  9aac00f012       CALLF 0x12f0:00ac
LAB_1018_eb5e:
1018:eb5e  5e               POP SI
1018:eb5f  c9               LEAVE
1018:eb60  ca0400           RETF 0x4

; ==== anim_ApplyScale ====
1018:eb64  c8580000         ENTER 0x58,0x0
1018:eb68  57               PUSH DI
1018:eb69  56               PUSH SI
1018:eb6a  c45e06           LES BX,[BP + 0x6]
1018:eb6d  2683bf040500     CMP word ptr ES:[BX + 0x504],0x0
1018:eb73  7509             JNZ 0x1018:eb7e
1018:eb75  33c0             XOR AX,AX
1018:eb77  5e               POP SI
1018:eb78  5f               POP DI
1018:eb79  c9               LEAVE
1018:eb7a  ca0600           RETF 0x6
LAB_1018_eb7e:
1018:eb7e  81c3a84e         ADD BX,0x4ea8
1018:eb82  8b760a           MOV SI,word ptr [BP + 0xa]
1018:eb85  03f6             ADD SI,SI
1018:eb87  26f6400110       TEST byte ptr ES:[BX + SI + 0x1],0x10
1018:eb8c  7560             JNZ 0x1018:ebee
1018:eb8e  8b5e06           MOV BX,word ptr [BP + 0x6]
1018:eb91  81c32855         ADD BX,0x5528
1018:eb95  8b760a           MOV SI,word ptr [BP + 0xa]
1018:eb98  c1e602           SHL SI,0x2
1018:eb9b  66268b00         MOV EAX,dword ptr ES:[BX + SI]
1018:eb9f  66c1e00a         SHL EAX,0xa
1018:eba3  8bce             MOV CX,SI
1018:eba5  037606           ADD SI,word ptr [BP + 0x6]
1018:eba8  662689846865     MOV dword ptr ES:[SI + 0x6568],EAX
1018:ebae  8cc0             MOV AX,ES
1018:ebb0  c45e06           LES BX,[BP + 0x6]
1018:ebb3  81c3c856         ADD BX,0x56c8
1018:ebb7  8bf9             MOV DI,CX
1018:ebb9  8976b4           MOV word ptr [BP + -0x4c],SI
1018:ebbc  8946b6           MOV word ptr [BP + -0x4a],AX
1018:ebbf  66268b01         MOV EAX,dword ptr ES:[BX + DI]
1018:ebc3  66c1e00a         SHL EAX,0xa
1018:ebc7  c45eb4           LES BX,[BP + -0x4c]
1018:ebca  662689870867     MOV dword ptr ES:[BX + 0x6708],EAX
1018:ebd0  c45e06           LES BX,[BP + 0x6]
1018:ebd3  81c36858         ADD BX,0x5868
1018:ebd7  268b01           MOV AX,word ptr ES:[BX + DI]
1018:ebda  268b5102         MOV DX,word ptr ES:[BX + DI + 0x2]
1018:ebde  c45eb4           LES BX,[BP + -0x4c]
LAB_1018_ebe1:
1018:ebe1  268987e86b       MOV word ptr ES:[BX + 0x6be8],AX
1018:ebe6  268997ea6b       MOV word ptr ES:[BX + 0x6bea],DX
1018:ebeb  e95c02           JMP 0x1018:ee4a
LAB_1018_ebee:
1018:ebee  8b5e06           MOV BX,word ptr [BP + 0x6]
1018:ebf1  2683bfcc0400     CMP word ptr ES:[BX + 0x4cc],0x0
1018:ebf7  7469             JZ 0x1018:ec62
1018:ebf9  81c32855         ADD BX,0x5528
1018:ebfd  8b760a           MOV SI,word ptr [BP + 0xa]
1018:ec00  c1e602           SHL SI,0x2
1018:ec03  66268b00         MOV EAX,dword ptr ES:[BX + SI]
1018:ec07  66c1e00a         SHL EAX,0xa
1018:ec0b  8bce             MOV CX,SI
1018:ec0d  037606           ADD SI,word ptr [BP + 0x6]
1018:ec10  662689846865     MOV dword ptr ES:[SI + 0x6568],EAX
1018:ec16  8cc0             MOV AX,ES
1018:ec18  c45e06           LES BX,[BP + 0x6]
1018:ec1b  81c3c856         ADD BX,0x56c8
1018:ec1f  8bf9             MOV DI,CX
1018:ec21  8976b0           MOV word ptr [BP + -0x50],SI
1018:ec24  8946b2           MOV word ptr [BP + -0x4e],AX
1018:ec27  66268b01         MOV EAX,dword ptr ES:[BX + DI]
1018:ec2b  66c1e00a         SHL EAX,0xa
1018:ec2f  c45eb0           LES BX,[BP + -0x50]
1018:ec32  662689870867     MOV dword ptr ES:[BX + 0x6708],EAX
1018:ec38  268b970a67       MOV DX,word ptr ES:[BX + 0x670a]
1018:ec3d  c45e06           LES BX,[BP + 0x6]
1018:ec40  81c32862         ADD BX,0x6228
1018:ec44  8b760a           MOV SI,word ptr [BP + 0xa]
1018:ec47  c1e603           SHL SI,0x3
1018:ec4a  9b               WAIT
1018:ec4b  26dd00           FLD double ptr ES:[BX + SI]
1018:ec4e  8b5e06           MOV BX,word ptr [BP + 0x6]
1018:ec51  9b               WAIT
1018:ec52  26dc8fbc04       FMUL double ptr ES:[BX + 0x4bc]
1018:ec57  9ae0130010       CALLF 0x1000:13e0
1018:ec5c  c45eb0           LES BX,[BP + -0x50]
1018:ec5f  e97fff           JMP 0x1018:ebe1
LAB_1018_ec62:
1018:ec62  8bc3             MOV AX,BX
1018:ec64  8cc2             MOV DX,ES
1018:ec66  05a85b           ADD AX,0x5ba8
1018:ec69  8b4e0a           MOV CX,word ptr [BP + 0xa]
1018:ec6c  c1e103           SHL CX,0x3
1018:ec6f  03c1             ADD AX,CX
1018:ec71  1e               PUSH DS
1018:ec72  8d7ec8           LEA DI,[BP + -0x38]
1018:ec75  8bf0             MOV SI,AX
1018:ec77  16               PUSH SS
1018:ec78  07               POP ES
1018:ec79  8eda             MOV DS,DX
1018:ec7b  66a5             MOVSD ES:DI,SI
1018:ec7d  66a5             MOVSD ES:DI,SI
1018:ec7f  1f               POP DS
1018:ec80  8b4606           MOV AX,word ptr [BP + 0x6]
1018:ec83  05e85e           ADD AX,0x5ee8
1018:ec86  03c1             ADD AX,CX
1018:ec88  1e               PUSH DS
1018:ec89  8d7ec0           LEA DI,[BP + -0x40]
1018:ec8c  8bf0             MOV SI,AX
1018:ec8e  8eda             MOV DS,DX
1018:ec90  66a5             MOVSD ES:DI,SI
1018:ec92  66a5             MOVSD ES:DI,SI
1018:ec94  1f               POP DS
1018:ec95  8b4606           MOV AX,word ptr [BP + 0x6]
1018:ec98  052862           ADD AX,0x6228
1018:ec9b  03c1             ADD AX,CX
1018:ec9d  1e               PUSH DS
1018:ec9e  8d7ee8           LEA DI,[BP + -0x18]
1018:eca1  8bf0             MOV SI,AX
1018:eca3  8eda             MOV DS,DX
1018:eca5  66a5             MOVSD ES:DI,SI
1018:eca7  66a5             MOVSD ES:DI,SI
1018:eca9  1f               POP DS
1018:ecaa  c45e06           LES BX,[BP + 0x6]
1018:ecad  9b               WAIT
1018:ecae  26dd876c04       FLD double ptr ES:[BX + 0x46c]
1018:ecb3  9b               WAIT
1018:ecb4  dc7ec8           FDIVR double ptr [BP + -0x38]
1018:ecb7  9b               WAIT
1018:ecb8  dd5ee0           FSTP double ptr [BP + -0x20]
1018:ecbb  9b               WAIT
1018:ecbc  26dd877404       FLD double ptr ES:[BX + 0x474]
1018:ecc1  9b               WAIT
1018:ecc2  dc7ec0           FDIVR double ptr [BP + -0x40]
1018:ecc5  9b               WAIT
1018:ecc6  dd5ef8           FSTP double ptr [BP + -0x8]
1018:ecc9  9b               WAIT
1018:ecca  d9e8             FLD1
1018:eccc  9b               WAIT
1018:eccd  dc66e0           FSUB double ptr [BP + -0x20]
1018:ecd0  9b               WAIT
1018:ecd1  dd5eb8           FSTP double ptr [BP + -0x48]
1018:ecd4  9b               WAIT
1018:ecd5  d9e8             FLD1
1018:ecd7  9b               WAIT
1018:ecd8  dc66f8           FSUB double ptr [BP + -0x8]
1018:ecdb  9b               WAIT
1018:ecdc  dd5ef0           FSTP double ptr [BP + -0x10]
1018:ecdf  90               NOP
1018:ece0  9b               WAIT
1018:ece1  2683bfce0400     CMP word ptr ES:[BX + 0x4ce],0x0
1018:ece7  744f             JZ 0x1018:ed38
1018:ece9  9b               WAIT
1018:ecea  26dd87ac04       FLD double ptr ES:[BX + 0x4ac]
1018:ecef  9b               WAIT
1018:ecf0  dc4ef8           FMUL double ptr [BP + -0x8]
1018:ecf3  9b               WAIT
1018:ecf4  26dd87bc04       FLD double ptr ES:[BX + 0x4bc]
1018:ecf9  9b               WAIT
1018:ecfa  dc4ef0           FMUL double ptr [BP + -0x10]
1018:ecfd  9b               WAIT
1018:ecfe  dec1             FADDP
1018:ed00  9ad0130010       CALLF 0x1000:13d0
1018:ed05  9b               WAIT
1018:ed06  dd5ed8           FSTP double ptr [BP + -0x28]
1018:ed09  90               NOP
1018:ed0a  9b               WAIT
1018:ed0b  c45e06           LES BX,[BP + 0x6]
1018:ed0e  9b               WAIT
1018:ed0f  26dd87b404       FLD double ptr ES:[BX + 0x4b4]
1018:ed14  9b               WAIT
1018:ed15  dd56a8           FST double ptr [BP + -0x58]
1018:ed18  9b               WAIT
1018:ed19  dc6ed8           FSUBR double ptr [BP + -0x28]
1018:ed1c  9b               WAIT
1018:ed1d  26dd87c404       FLD double ptr ES:[BX + 0x4c4]
1018:ed22  9b               WAIT
1018:ed23  dc66a8           FSUB double ptr [BP + -0x58]
1018:ed26  9b               WAIT
1018:ed27  def9             FDIVP
1018:ed29  9b               WAIT
1018:ed2a  dd5ef0           FSTP double ptr [BP + -0x10]
1018:ed2d  9b               WAIT
1018:ed2e  d9e8             FLD1
1018:ed30  9b               WAIT
1018:ed31  dc66f0           FSUB double ptr [BP + -0x10]
1018:ed34  9b               WAIT
1018:ed35  dd5ef8           FSTP double ptr [BP + -0x8]
LAB_1018_ed38:
1018:ed38  9b               WAIT
1018:ed39  26dd877c04       FLD double ptr ES:[BX + 0x47c]
1018:ed3e  9b               WAIT
1018:ed3f  dc4ef0           FMUL double ptr [BP + -0x10]
1018:ed42  9b               WAIT
1018:ed43  26dd879404       FLD double ptr ES:[BX + 0x494]
1018:ed48  9b               WAIT
1018:ed49  dc4ef8           FMUL double ptr [BP + -0x8]
1018:ed4c  9b               WAIT
1018:ed4d  dec1             FADDP
1018:ed4f  9b               WAIT
1018:ed50  dd5ed8           FSTP double ptr [BP + -0x28]
1018:ed53  9b               WAIT
1018:ed54  26dd878404       FLD double ptr ES:[BX + 0x484]
1018:ed59  9b               WAIT
1018:ed5a  dc4ef0           FMUL double ptr [BP + -0x10]
1018:ed5d  9b               WAIT
1018:ed5e  26dd879c04       FLD double ptr ES:[BX + 0x49c]
1018:ed63  9b               WAIT
1018:ed64  dc4ef8           FMUL double ptr [BP + -0x8]
1018:ed67  9b               WAIT
1018:ed68  dec1             FADDP
1018:ed6a  9b               WAIT
1018:ed6b  dd5ed0           FSTP double ptr [BP + -0x30]
1018:ed6e  9b               WAIT
1018:ed6f  dd46b8           FLD double ptr [BP + -0x48]
1018:ed72  9b               WAIT
1018:ed73  dc4ed8           FMUL double ptr [BP + -0x28]
1018:ed76  9b               WAIT
1018:ed77  dd46e0           FLD double ptr [BP + -0x20]
1018:ed7a  9b               WAIT
1018:ed7b  dc4ed0           FMUL double ptr [BP + -0x30]
1018:ed7e  9b               WAIT
1018:ed7f  dec1             FADDP
1018:ed81  9b               WAIT
1018:ed82  dd5ec8           FSTP double ptr [BP + -0x38]
1018:ed85  9b               WAIT
1018:ed86  26dd878c04       FLD double ptr ES:[BX + 0x48c]
1018:ed8b  9b               WAIT
1018:ed8c  dc4ef0           FMUL double ptr [BP + -0x10]
1018:ed8f  9b               WAIT
1018:ed90  26dd87a404       FLD double ptr ES:[BX + 0x4a4]
1018:ed95  9b               WAIT
1018:ed96  dc4ef8           FMUL double ptr [BP + -0x8]
1018:ed99  9b               WAIT
1018:ed9a  dec1             FADDP
1018:ed9c  9b               WAIT
1018:ed9d  dd5ec0           FSTP double ptr [BP + -0x40]
1018:eda0  9b               WAIT
1018:eda1  26dd87ac04       FLD double ptr ES:[BX + 0x4ac]
1018:eda6  9b               WAIT
1018:eda7  dc4ef0           FMUL double ptr [BP + -0x10]
1018:edaa  9b               WAIT
1018:edab  26dd87bc04       FLD double ptr ES:[BX + 0x4bc]
1018:edb0  9b               WAIT
1018:edb1  dc4ef8           FMUL double ptr [BP + -0x8]
1018:edb4  9b               WAIT
1018:edb5  dec1             FADDP
1018:edb7  9b               WAIT
1018:edb8  dc4ee8           FMUL double ptr [BP + -0x18]
1018:edbb  9b               WAIT
1018:edbc  dd5ee8           FSTP double ptr [BP + -0x18]
1018:edbf  9b               WAIT
1018:edc0  d9ee             FLDZ
1018:edc2  9b               WAIT
1018:edc3  dc56e8           FCOM double ptr [BP + -0x18]
1018:edc6  9b               WAIT
1018:edc7  ddd8             FSTP ST0
1018:edc9  9bdfe0           FSTSW AX
1018:edcc  9e               SAHF
1018:edcd  760e             JBE 0x1018:eddd
1018:edcf  8d7ee8           LEA DI,[BP + -0x18]
1018:edd2  be2611           MOV SI,0x1126
1018:edd5  8cd0             MOV AX,SS
1018:edd7  8ec0             MOV ES,AX
1018:edd9  66a5             MOVSD ES:DI,SI
1018:eddb  66a5             MOVSD ES:DI,SI
LAB_1018_eddd:
1018:eddd  9b               WAIT
1018:edde  dd062e11         FLD double ptr [0x112e]
1018:ede2  9b               WAIT
1018:ede3  dc56e8           FCOM double ptr [BP + -0x18]
1018:ede6  9b               WAIT
1018:ede7  ddd8             FSTP ST0
1018:ede9  9bdfe0           FSTSW AX
1018:edec  9e               SAHF
1018:eded  730e             JNC 0x1018:edfd
1018:edef  8d7ee8           LEA DI,[BP + -0x18]
1018:edf2  be2e11           MOV SI,0x112e
1018:edf5  8cd0             MOV AX,SS
1018:edf7  8ec0             MOV ES,AX
1018:edf9  66a5             MOVSD ES:DI,SI
1018:edfb  66a5             MOVSD ES:DI,SI
LAB_1018_edfd:
1018:edfd  9b               WAIT
1018:edfe  dd46c8           FLD double ptr [BP + -0x38]
1018:ee01  9ae0130010       CALLF 0x1000:13e0
1018:ee06  8b5e0a           MOV BX,word ptr [BP + 0xa]
1018:ee09  c1e302           SHL BX,0x2
1018:ee0c  035e06           ADD BX,word ptr [BP + 0x6]
1018:ee0f  8e4608           MOV ES,word ptr [BP + 0x8]
1018:ee12  2689876865       MOV word ptr ES:[BX + 0x6568],AX
1018:ee17  2689976a65       MOV word ptr ES:[BX + 0x656a],DX
1018:ee1c  9b               WAIT
1018:ee1d  dd46c0           FLD double ptr [BP + -0x40]
1018:ee20  8bf3             MOV SI,BX
1018:ee22  8cc7             MOV DI,ES
1018:ee24  9ae0130010       CALLF 0x1000:13e0
1018:ee29  8ec7             MOV ES,DI
1018:ee2b  2689840867       MOV word ptr ES:[SI + 0x6708],AX
1018:ee30  2689940a67       MOV word ptr ES:[SI + 0x670a],DX
1018:ee35  9b               WAIT
1018:ee36  dd46e8           FLD double ptr [BP + -0x18]
1018:ee39  9ae0130010       CALLF 0x1000:13e0
1018:ee3e  8ec7             MOV ES,DI
1018:ee40  268984e86b       MOV word ptr ES:[SI + 0x6be8],AX
1018:ee45  268994ea6b       MOV word ptr ES:[SI + 0x6bea],DX
LAB_1018_ee4a:
1018:ee4a  b80100           MOV AX,0x1
1018:ee4d  5e               POP SI
1018:ee4e  5f               POP DI
1018:ee4f  c9               LEAVE
1018:ee50  ca0600           RETF 0x6
