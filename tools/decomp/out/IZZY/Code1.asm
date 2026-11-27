
; ==== FUN_1000_0010 ====
1000:0010  55               PUSH BP
1000:0011  8bec             MOV BP,SP
1000:0013  57               PUSH DI
1000:0014  06               PUSH ES
1000:0015  fc               CLD
1000:0016  66bf00000000     MOV EDI,0x0
1000:001c  66b900000000     MOV ECX,0x0
1000:0022  8b7e06           MOV DI,word ptr [BP + 0x6]
1000:0025  8b4608           MOV AX,word ptr [BP + 0x8]
1000:0028  8ec0             MOV ES,AX
1000:002a  8b4e0a           MOV CX,word ptr [BP + 0xa]
1000:002d  d1e9             SHR CX,0x1
1000:002f  b80000           MOV AX,0x0
1000:0032  f3ab             STOSW.REP ES:DI
1000:0034  07               POP ES
1000:0035  5f               POP DI
1000:0036  5d               POP BP
1000:0037  cb               RETF

; ==== audio_MixU8 ====
1000:0038  55               PUSH BP
1000:0039  8bec             MOV BP,SP
1000:003b  56               PUSH SI
1000:003c  57               PUSH DI
1000:003d  06               PUSH ES
1000:003e  1e               PUSH DS
1000:003f  fc               CLD
1000:0040  66be00000000     MOV ESI,0x0
1000:0046  66bf00000000     MOV EDI,0x0
1000:004c  66b900000000     MOV ECX,0x0
1000:0052  8b7606           MOV SI,word ptr [BP + 0x6]
1000:0055  8b4608           MOV AX,word ptr [BP + 0x8]
1000:0058  8ed8             MOV DS,AX
1000:005a  8b7e0a           MOV DI,word ptr [BP + 0xa]
1000:005d  8b460c           MOV AX,word ptr [BP + 0xc]
1000:0060  8ec0             MOV ES,AX
1000:0062  8b4e0e           MOV CX,word ptr [BP + 0xe]
1000:0065  8b5e10           MOV BX,word ptr [BP + 0x10]
1000:0068  83fb01           CMP BX,0x1
1000:006b  0f84e300         JZ 0x1000:0152
1000:006f  83fb02           CMP BX,0x2
1000:0072  0f84c100         JZ 0x1000:0137
1000:0076  83fb03           CMP BX,0x3
1000:0079  0f849f00         JZ 0x1000:011c
1000:007d  83fb04           CMP BX,0x4
1000:0080  0f847d00         JZ 0x1000:0101
1000:0084  83fb05           CMP BX,0x5
1000:0087  0f845b00         JZ 0x1000:00e6
1000:008b  83fb06           CMP BX,0x6
1000:008e  0f843900         JZ 0x1000:00cb
1000:0092  83fb07           CMP BX,0x7
1000:0095  0f841800         JZ 0x1000:00b1
LAB_1000_0099:
1000:0099  ac               LODSB SI
1000:009a  c1e008           SHL AX,0x8
1000:009d  350080           XOR AX,0x8000
1000:00a0  260105           ADD word ptr ES:[DI],AX
1000:00a3  83c702           ADD DI,0x2
1000:00a6  260105           ADD word ptr ES:[DI],AX
1000:00a9  83c702           ADD DI,0x2
1000:00ac  e2eb             LOOP 0x1000:0099
1000:00ae  e9b900           JMP 0x1000:016a
LAB_1000_00b1:
1000:00b1  ac               LODSB SI
1000:00b2  c1e008           SHL AX,0x8
1000:00b5  350080           XOR AX,0x8000
1000:00b8  d1f8             SAR AX,0x1
1000:00ba  260105           ADD word ptr ES:[DI],AX
1000:00bd  83c702           ADD DI,0x2
1000:00c0  260105           ADD word ptr ES:[DI],AX
1000:00c3  83c702           ADD DI,0x2
1000:00c6  e2e9             LOOP 0x1000:00b1
1000:00c8  e99f00           JMP 0x1000:016a
LAB_1000_00cb:
1000:00cb  ac               LODSB SI
1000:00cc  c1e008           SHL AX,0x8
1000:00cf  350080           XOR AX,0x8000
1000:00d2  c1f802           SAR AX,0x2
1000:00d5  260105           ADD word ptr ES:[DI],AX
1000:00d8  83c702           ADD DI,0x2
1000:00db  260105           ADD word ptr ES:[DI],AX
1000:00de  83c702           ADD DI,0x2
1000:00e1  e2e8             LOOP 0x1000:00cb
1000:00e3  e98400           JMP 0x1000:016a
LAB_1000_00e6:
1000:00e6  ac               LODSB SI
1000:00e7  c1e008           SHL AX,0x8
1000:00ea  350080           XOR AX,0x8000
1000:00ed  c1f803           SAR AX,0x3
1000:00f0  260105           ADD word ptr ES:[DI],AX
1000:00f3  83c702           ADD DI,0x2
1000:00f6  260105           ADD word ptr ES:[DI],AX
1000:00f9  83c702           ADD DI,0x2
1000:00fc  e2e8             LOOP 0x1000:00e6
1000:00fe  eb6a             JMP 0x1000:016a
LAB_1000_0101:
1000:0101  ac               LODSB SI
1000:0102  c1e008           SHL AX,0x8
1000:0105  350080           XOR AX,0x8000
1000:0108  c1f804           SAR AX,0x4
1000:010b  260105           ADD word ptr ES:[DI],AX
1000:010e  83c702           ADD DI,0x2
1000:0111  260105           ADD word ptr ES:[DI],AX
1000:0114  83c702           ADD DI,0x2
1000:0117  e2e8             LOOP 0x1000:0101
1000:0119  eb4f             JMP 0x1000:016a
LAB_1000_011c:
1000:011c  ac               LODSB SI
1000:011d  c1e008           SHL AX,0x8
1000:0120  350080           XOR AX,0x8000
1000:0123  c1f805           SAR AX,0x5
1000:0126  260105           ADD word ptr ES:[DI],AX
1000:0129  83c702           ADD DI,0x2
1000:012c  260105           ADD word ptr ES:[DI],AX
1000:012f  83c702           ADD DI,0x2
1000:0132  e2e8             LOOP 0x1000:011c
1000:0134  eb34             JMP 0x1000:016a
LAB_1000_0137:
1000:0137  ac               LODSB SI
1000:0138  c1e008           SHL AX,0x8
1000:013b  350080           XOR AX,0x8000
1000:013e  c1f806           SAR AX,0x6
1000:0141  260105           ADD word ptr ES:[DI],AX
1000:0144  83c702           ADD DI,0x2
1000:0147  260105           ADD word ptr ES:[DI],AX
1000:014a  83c702           ADD DI,0x2
1000:014d  e2e8             LOOP 0x1000:0137
1000:014f  eb19             JMP 0x1000:016a
LAB_1000_0152:
1000:0152  ac               LODSB SI
1000:0153  c1e008           SHL AX,0x8
1000:0156  350080           XOR AX,0x8000
1000:0159  c1f807           SAR AX,0x7
1000:015c  260105           ADD word ptr ES:[DI],AX
1000:015f  83c702           ADD DI,0x2
1000:0162  260105           ADD word ptr ES:[DI],AX
1000:0165  83c702           ADD DI,0x2
1000:0168  e2e8             LOOP 0x1000:0152
LAB_1000_016a:
1000:016a  1f               POP DS
1000:016b  07               POP ES
1000:016c  5f               POP DI
1000:016d  5e               POP SI
1000:016e  5d               POP BP
1000:016f  cb               RETF

; ==== audio_MixS16 ====
1000:0170  55               PUSH BP
1000:0171  8bec             MOV BP,SP
1000:0173  56               PUSH SI
1000:0174  57               PUSH DI
1000:0175  06               PUSH ES
1000:0176  1e               PUSH DS
1000:0177  fc               CLD
1000:0178  66be00000000     MOV ESI,0x0
1000:017e  66bf00000000     MOV EDI,0x0
1000:0184  66b900000000     MOV ECX,0x0
1000:018a  8b7606           MOV SI,word ptr [BP + 0x6]
1000:018d  8b4608           MOV AX,word ptr [BP + 0x8]
1000:0190  8ed8             MOV DS,AX
1000:0192  8b7e0a           MOV DI,word ptr [BP + 0xa]
1000:0195  8b460c           MOV AX,word ptr [BP + 0xc]
1000:0198  8ec0             MOV ES,AX
1000:019a  8b4e0e           MOV CX,word ptr [BP + 0xe]
1000:019d  d1f9             SAR CX,0x1
1000:019f  8b5e10           MOV BX,word ptr [BP + 0x10]
1000:01a2  83fb01           CMP BX,0x1
1000:01a5  0f843301         JZ 0x1000:02dc
1000:01a9  83fb02           CMP BX,0x2
1000:01ac  0f840501         JZ 0x1000:02b5
1000:01b0  83fb03           CMP BX,0x3
1000:01b3  0f84d700         JZ 0x1000:028e
1000:01b7  83fb04           CMP BX,0x4
1000:01ba  0f84a900         JZ 0x1000:0267
1000:01be  83fb05           CMP BX,0x5
1000:01c1  0f847b00         JZ 0x1000:0240
1000:01c5  83fb06           CMP BX,0x6
1000:01c8  0f844d00         JZ 0x1000:0219
1000:01cc  83fb07           CMP BX,0x7
1000:01cf  0f842100         JZ 0x1000:01f4
LAB_1000_01d3:
1000:01d3  ad               LODSW SI
1000:01d4  8bd8             MOV BX,AX
1000:01d6  c1e008           SHL AX,0x8
1000:01d9  350080           XOR AX,0x8000
1000:01dc  260105           ADD word ptr ES:[DI],AX
1000:01df  83c702           ADD DI,0x2
1000:01e2  8bc3             MOV AX,BX
1000:01e4  32c0             XOR AL,AL
1000:01e6  350080           XOR AX,0x8000
1000:01e9  260105           ADD word ptr ES:[DI],AX
1000:01ec  83c702           ADD DI,0x2
1000:01ef  e2e2             LOOP 0x1000:01d3
1000:01f1  e90c01           JMP 0x1000:0300
LAB_1000_01f4:
1000:01f4  ad               LODSW SI
1000:01f5  8bd8             MOV BX,AX
1000:01f7  c1e008           SHL AX,0x8
1000:01fa  350080           XOR AX,0x8000
1000:01fd  d1f8             SAR AX,0x1
1000:01ff  260105           ADD word ptr ES:[DI],AX
1000:0202  83c702           ADD DI,0x2
1000:0205  8bc3             MOV AX,BX
1000:0207  32c0             XOR AL,AL
1000:0209  350080           XOR AX,0x8000
1000:020c  d1f8             SAR AX,0x1
1000:020e  260105           ADD word ptr ES:[DI],AX
1000:0211  83c702           ADD DI,0x2
1000:0214  e2de             LOOP 0x1000:01f4
1000:0216  e9e700           JMP 0x1000:0300
LAB_1000_0219:
1000:0219  ad               LODSW SI
1000:021a  8bd8             MOV BX,AX
1000:021c  c1e008           SHL AX,0x8
1000:021f  350080           XOR AX,0x8000
1000:0222  c1f802           SAR AX,0x2
1000:0225  260105           ADD word ptr ES:[DI],AX
1000:0228  83c702           ADD DI,0x2
1000:022b  8bc3             MOV AX,BX
1000:022d  32c0             XOR AL,AL
1000:022f  350080           XOR AX,0x8000
1000:0232  c1f802           SAR AX,0x2
1000:0235  260105           ADD word ptr ES:[DI],AX
1000:0238  83c702           ADD DI,0x2
1000:023b  e2dc             LOOP 0x1000:0219
1000:023d  e9c000           JMP 0x1000:0300
LAB_1000_0240:
1000:0240  ad               LODSW SI
1000:0241  8bd8             MOV BX,AX
1000:0243  c1e008           SHL AX,0x8
1000:0246  350080           XOR AX,0x8000
1000:0249  c1f803           SAR AX,0x3
1000:024c  260105           ADD word ptr ES:[DI],AX
1000:024f  83c702           ADD DI,0x2
1000:0252  8bc3             MOV AX,BX
1000:0254  32c0             XOR AL,AL
1000:0256  350080           XOR AX,0x8000
1000:0259  c1f803           SAR AX,0x3
1000:025c  260105           ADD word ptr ES:[DI],AX
1000:025f  83c702           ADD DI,0x2
1000:0262  e2dc             LOOP 0x1000:0240
1000:0264  e99900           JMP 0x1000:0300
LAB_1000_0267:
1000:0267  ad               LODSW SI
1000:0268  8bd8             MOV BX,AX
1000:026a  c1e008           SHL AX,0x8
1000:026d  350080           XOR AX,0x8000
1000:0270  c1f804           SAR AX,0x4
1000:0273  260105           ADD word ptr ES:[DI],AX
1000:0276  83c702           ADD DI,0x2
1000:0279  8bc3             MOV AX,BX
1000:027b  32c0             XOR AL,AL
1000:027d  350080           XOR AX,0x8000
1000:0280  c1f804           SAR AX,0x4
1000:0283  260105           ADD word ptr ES:[DI],AX
1000:0286  83c702           ADD DI,0x2
1000:0289  e2dc             LOOP 0x1000:0267
1000:028b  eb73             JMP 0x1000:0300
LAB_1000_028e:
1000:028e  ad               LODSW SI
1000:028f  8bd8             MOV BX,AX
1000:0291  c1e008           SHL AX,0x8
1000:0294  350080           XOR AX,0x8000
1000:0297  c1f805           SAR AX,0x5
1000:029a  260105           ADD word ptr ES:[DI],AX
1000:029d  83c702           ADD DI,0x2
1000:02a0  8bc3             MOV AX,BX
1000:02a2  32c0             XOR AL,AL
1000:02a4  350080           XOR AX,0x8000
1000:02a7  c1f805           SAR AX,0x5
1000:02aa  260105           ADD word ptr ES:[DI],AX
1000:02ad  83c702           ADD DI,0x2
1000:02b0  e2dc             LOOP 0x1000:028e
1000:02b2  eb4c             JMP 0x1000:0300
LAB_1000_02b5:
1000:02b5  ad               LODSW SI
1000:02b6  8bd8             MOV BX,AX
1000:02b8  c1e008           SHL AX,0x8
1000:02bb  350080           XOR AX,0x8000
1000:02be  c1f806           SAR AX,0x6
1000:02c1  260105           ADD word ptr ES:[DI],AX
1000:02c4  83c702           ADD DI,0x2
1000:02c7  8bc3             MOV AX,BX
1000:02c9  32c0             XOR AL,AL
1000:02cb  350080           XOR AX,0x8000
1000:02ce  c1f806           SAR AX,0x6
1000:02d1  260105           ADD word ptr ES:[DI],AX
1000:02d4  83c702           ADD DI,0x2
1000:02d7  e2dc             LOOP 0x1000:02b5
1000:02d9  eb25             JMP 0x1000:0300
LAB_1000_02dc:
1000:02dc  ad               LODSW SI
1000:02dd  8bd8             MOV BX,AX
1000:02df  c1e008           SHL AX,0x8
1000:02e2  350080           XOR AX,0x8000
1000:02e5  c1f807           SAR AX,0x7
1000:02e8  260105           ADD word ptr ES:[DI],AX
1000:02eb  83c702           ADD DI,0x2
1000:02ee  8bc3             MOV AX,BX
1000:02f0  32c0             XOR AL,AL
1000:02f2  350080           XOR AX,0x8000
1000:02f5  c1f807           SAR AX,0x7
1000:02f8  260105           ADD word ptr ES:[DI],AX
1000:02fb  83c702           ADD DI,0x2
1000:02fe  e2dc             LOOP 0x1000:02dc
LAB_1000_0300:
1000:0300  1f               POP DS
1000:0301  07               POP ES
1000:0302  5f               POP DI
1000:0303  5e               POP SI
1000:0304  5d               POP BP
1000:0305  cb               RETF

; ==== FUN_1000_0308 ====
1000:0308  55               PUSH BP
1000:0309  8bec             MOV BP,SP
1000:030b  57               PUSH DI
1000:030c  06               PUSH ES
1000:030d  fc               CLD
1000:030e  66bf00000000     MOV EDI,0x0
1000:0314  66b900000000     MOV ECX,0x0
1000:031a  8b7e06           MOV DI,word ptr [BP + 0x6]
1000:031d  8b4608           MOV AX,word ptr [BP + 0x8]
1000:0320  8ec0             MOV ES,AX
1000:0322  8b4e0a           MOV CX,word ptr [BP + 0xa]
1000:0325  d1e9             SHR CX,0x1
1000:0327  b88080           MOV AX,0x8080
1000:032a  f3ab             STOSW.REP ES:DI
1000:032c  07               POP ES
1000:032d  5f               POP DI
1000:032e  5d               POP BP
1000:032f  cb               RETF

; ==== audio_CopyU8 ====
1000:0330  55               PUSH BP
1000:0331  8bec             MOV BP,SP
1000:0333  56               PUSH SI
1000:0334  57               PUSH DI
1000:0335  06               PUSH ES
1000:0336  1e               PUSH DS
1000:0337  fc               CLD
1000:0338  66be00000000     MOV ESI,0x0
1000:033e  66bf00000000     MOV EDI,0x0
1000:0344  66b900000000     MOV ECX,0x0
1000:034a  8b7606           MOV SI,word ptr [BP + 0x6]
1000:034d  8b4608           MOV AX,word ptr [BP + 0x8]
1000:0350  8ed8             MOV DS,AX
1000:0352  8b7e0a           MOV DI,word ptr [BP + 0xa]
1000:0355  8b460c           MOV AX,word ptr [BP + 0xc]
1000:0358  8ec0             MOV ES,AX
1000:035a  8b4e0e           MOV CX,word ptr [BP + 0xe]
1000:035d  8b5e10           MOV BX,word ptr [BP + 0x10]
1000:0360  83fb01           CMP BX,0x1
1000:0363  0f848100         JZ 0x1000:03e8
1000:0367  83fb02           CMP BX,0x2
1000:036a  0f846d00         JZ 0x1000:03db
1000:036e  83fb03           CMP BX,0x3
1000:0371  0f845900         JZ 0x1000:03ce
1000:0375  83fb04           CMP BX,0x4
1000:0378  0f844500         JZ 0x1000:03c1
1000:037c  83fb05           CMP BX,0x5
1000:037f  0f843100         JZ 0x1000:03b4
1000:0383  83fb06           CMP BX,0x6
1000:0386  0f841d00         JZ 0x1000:03a7
1000:038a  83fb07           CMP BX,0x7
1000:038d  0f840a00         JZ 0x1000:039b
LAB_1000_0391:
1000:0391  ac               LODSB SI
1000:0392  268805           MOV byte ptr ES:[DI],AL
1000:0395  47               INC DI
1000:0396  e2f9             LOOP 0x1000:0391
1000:0398  eb58             JMP 0x1000:03f2
LAB_1000_039b:
1000:039b  ac               LODSB SI
1000:039c  d0e8             SHR AL,0x1
1000:039e  268805           MOV byte ptr ES:[DI],AL
1000:03a1  47               INC DI
1000:03a2  e2f7             LOOP 0x1000:039b
1000:03a4  eb4c             JMP 0x1000:03f2
LAB_1000_03a7:
1000:03a7  ac               LODSB SI
1000:03a8  c0e802           SHR AL,0x2
1000:03ab  268805           MOV byte ptr ES:[DI],AL
1000:03ae  47               INC DI
1000:03af  e2f6             LOOP 0x1000:03a7
1000:03b1  eb3f             JMP 0x1000:03f2
LAB_1000_03b4:
1000:03b4  ac               LODSB SI
1000:03b5  c0e803           SHR AL,0x3
1000:03b8  268805           MOV byte ptr ES:[DI],AL
1000:03bb  47               INC DI
1000:03bc  e2f6             LOOP 0x1000:03b4
1000:03be  eb32             JMP 0x1000:03f2
LAB_1000_03c1:
1000:03c1  ac               LODSB SI
1000:03c2  c0e804           SHR AL,0x4
1000:03c5  268805           MOV byte ptr ES:[DI],AL
1000:03c8  47               INC DI
1000:03c9  e2f6             LOOP 0x1000:03c1
1000:03cb  eb25             JMP 0x1000:03f2
LAB_1000_03ce:
1000:03ce  ac               LODSB SI
1000:03cf  c0e805           SHR AL,0x5
1000:03d2  268805           MOV byte ptr ES:[DI],AL
1000:03d5  47               INC DI
1000:03d6  e2f6             LOOP 0x1000:03ce
1000:03d8  eb18             JMP 0x1000:03f2
LAB_1000_03db:
1000:03db  ac               LODSB SI
1000:03dc  c0e806           SHR AL,0x6
1000:03df  268805           MOV byte ptr ES:[DI],AL
1000:03e2  47               INC DI
1000:03e3  e2f6             LOOP 0x1000:03db
1000:03e5  eb0b             JMP 0x1000:03f2
LAB_1000_03e8:
1000:03e8  ac               LODSB SI
1000:03e9  c0e807           SHR AL,0x7
1000:03ec  268805           MOV byte ptr ES:[DI],AL
1000:03ef  47               INC DI
1000:03f0  e2f6             LOOP 0x1000:03e8
LAB_1000_03f2:
1000:03f2  1f               POP DS
1000:03f3  07               POP ES
1000:03f4  5f               POP DI
1000:03f5  5e               POP SI
1000:03f6  5d               POP BP
1000:03f7  cb               RETF

; ==== audio_Convert16to8 ====
1000:03f8  55               PUSH BP
1000:03f9  8bec             MOV BP,SP
1000:03fb  56               PUSH SI
1000:03fc  57               PUSH DI
1000:03fd  06               PUSH ES
1000:03fe  1e               PUSH DS
1000:03ff  fc               CLD
1000:0400  66be00000000     MOV ESI,0x0
1000:0406  66bf00000000     MOV EDI,0x0
1000:040c  66b900000000     MOV ECX,0x0
1000:0412  8b7606           MOV SI,word ptr [BP + 0x6]
1000:0415  8b4608           MOV AX,word ptr [BP + 0x8]
1000:0418  8ed8             MOV DS,AX
1000:041a  8b7e0a           MOV DI,word ptr [BP + 0xa]
1000:041d  8b460c           MOV AX,word ptr [BP + 0xc]
1000:0420  8ec0             MOV ES,AX
1000:0422  8b4e0e           MOV CX,word ptr [BP + 0xe]
1000:0425  d1f9             SAR CX,0x1
1000:0427  8b5e10           MOV BX,word ptr [BP + 0x10]
1000:042a  83fb01           CMP BX,0x1
1000:042d  0f84d500         JZ 0x1000:0506
1000:0431  83fb02           CMP BX,0x2
1000:0434  0f84b500         JZ 0x1000:04ed
1000:0438  83fb03           CMP BX,0x3
1000:043b  0f849500         JZ 0x1000:04d4
1000:043f  83fb04           CMP BX,0x4
1000:0442  0f847500         JZ 0x1000:04bb
1000:0446  83fb05           CMP BX,0x5
1000:0449  0f845500         JZ 0x1000:04a2
1000:044d  83fb06           CMP BX,0x6
1000:0450  0f843500         JZ 0x1000:0489
1000:0454  83fb07           CMP BX,0x7
1000:0457  0f841600         JZ 0x1000:0471
LAB_1000_045b:
1000:045b  ad               LODSW SI
1000:045c  8bd8             MOV BX,AX
1000:045e  25ff00           AND AX,0xff
1000:0461  c1eb08           SHR BX,0x8
1000:0464  03c3             ADD AX,BX
1000:0466  d1e8             SHR AX,0x1
1000:0468  268805           MOV byte ptr ES:[DI],AL
1000:046b  47               INC DI
1000:046c  e2ed             LOOP 0x1000:045b
1000:046e  e9ab00           JMP 0x1000:051c
LAB_1000_0471:
1000:0471  ad               LODSW SI
1000:0472  8bd8             MOV BX,AX
1000:0474  25ff00           AND AX,0xff
1000:0477  c1eb08           SHR BX,0x8
1000:047a  03c3             ADD AX,BX
1000:047c  d1e8             SHR AX,0x1
1000:047e  d0e8             SHR AL,0x1
1000:0480  268805           MOV byte ptr ES:[DI],AL
1000:0483  47               INC DI
1000:0484  e2eb             LOOP 0x1000:0471
1000:0486  e99300           JMP 0x1000:051c
LAB_1000_0489:
1000:0489  ad               LODSW SI
1000:048a  8bd8             MOV BX,AX
1000:048c  25ff00           AND AX,0xff
1000:048f  c1eb08           SHR BX,0x8
1000:0492  03c3             ADD AX,BX
1000:0494  d1e8             SHR AX,0x1
1000:0496  c0e802           SHR AL,0x2
1000:0499  268805           MOV byte ptr ES:[DI],AL
1000:049c  47               INC DI
1000:049d  e2ea             LOOP 0x1000:0489
1000:049f  eb7b             JMP 0x1000:051c
LAB_1000_04a2:
1000:04a2  ad               LODSW SI
1000:04a3  8bd8             MOV BX,AX
1000:04a5  25ff00           AND AX,0xff
1000:04a8  c1eb08           SHR BX,0x8
1000:04ab  03c3             ADD AX,BX
1000:04ad  d1e8             SHR AX,0x1
1000:04af  c0e803           SHR AL,0x3
1000:04b2  268805           MOV byte ptr ES:[DI],AL
1000:04b5  47               INC DI
1000:04b6  e2ea             LOOP 0x1000:04a2
1000:04b8  eb62             JMP 0x1000:051c
LAB_1000_04bb:
1000:04bb  ad               LODSW SI
1000:04bc  8bd8             MOV BX,AX
1000:04be  25ff00           AND AX,0xff
1000:04c1  c1eb08           SHR BX,0x8
1000:04c4  03c3             ADD AX,BX
1000:04c6  d1e8             SHR AX,0x1
1000:04c8  c0e804           SHR AL,0x4
1000:04cb  268805           MOV byte ptr ES:[DI],AL
1000:04ce  47               INC DI
1000:04cf  e2ea             LOOP 0x1000:04bb
1000:04d1  eb49             JMP 0x1000:051c
LAB_1000_04d4:
1000:04d4  ad               LODSW SI
1000:04d5  8bd8             MOV BX,AX
1000:04d7  25ff00           AND AX,0xff
1000:04da  c1eb08           SHR BX,0x8
1000:04dd  03c3             ADD AX,BX
1000:04df  d1e8             SHR AX,0x1
1000:04e1  c0e805           SHR AL,0x5
1000:04e4  268805           MOV byte ptr ES:[DI],AL
1000:04e7  47               INC DI
1000:04e8  e2ea             LOOP 0x1000:04d4
1000:04ea  eb30             JMP 0x1000:051c
LAB_1000_04ed:
1000:04ed  ad               LODSW SI
1000:04ee  8bd8             MOV BX,AX
1000:04f0  25ff00           AND AX,0xff
1000:04f3  c1eb08           SHR BX,0x8
1000:04f6  03c3             ADD AX,BX
1000:04f8  d1e8             SHR AX,0x1
1000:04fa  c0e806           SHR AL,0x6
1000:04fd  268805           MOV byte ptr ES:[DI],AL
1000:0500  47               INC DI
1000:0501  e2ea             LOOP 0x1000:04ed
1000:0503  eb17             JMP 0x1000:051c
LAB_1000_0506:
1000:0506  ad               LODSW SI
1000:0507  8bd8             MOV BX,AX
1000:0509  25ff00           AND AX,0xff
1000:050c  c1eb08           SHR BX,0x8
1000:050f  03c3             ADD AX,BX
1000:0511  d1e8             SHR AX,0x1
1000:0513  c0e807           SHR AL,0x7
1000:0516  268805           MOV byte ptr ES:[DI],AL
1000:0519  47               INC DI
1000:051a  e2ea             LOOP 0x1000:0506
LAB_1000_051c:
1000:051c  1f               POP DS
1000:051d  07               POP ES
1000:051e  5f               POP DI
1000:051f  5e               POP SI
1000:0520  5d               POP BP
1000:0521  cb               RETF

; ==== _lseek ====
1000:05ea  8cd8             MOV AX,DS
1000:05ec  90               NOP
1000:05ed  45               INC BP
1000:05ee  55               PUSH BP
1000:05ef  8bec             MOV BP,SP
1000:05f1  1e               PUSH DS
1000:05f2  8ed8             MOV DS,AX
1000:05f4  83ec04           SUB SP,0x4
1000:05f7  8b5e06           MOV BX,word ptr [BP + 0x6]
1000:05fa  3b1e100c         CMP BX,word ptr [0xc10]
1000:05fe  7211             JC 0x1000:0611
1000:0600  833ee40d00       CMP word ptr [0xde4],0x0
1000:0605  740a             JZ 0x1000:0611
1000:0607  83fb02           CMP BX,0x2
1000:060a  7705             JA 0x1000:0611
1000:060c  b80009           MOV AX,0x900
1000:060f  eb41             JMP 0x1000:0652
LAB_1000_0611:
1000:0611  833ece0c00       CMP word ptr [0xcce],0x0
1000:0616  747f             JZ 0x1000:0697
1000:0618  f7460a0080       TEST word ptr [BP + 0xa],0x8000
1000:061d  7478             JZ 0x1000:0697
1000:061f  837e0c00         CMP word ptr [BP + 0xc],0x0
1000:0623  742a             JZ 0x1000:064f
1000:0625  33c9             XOR CX,CX
1000:0627  8bd1             MOV DX,CX
1000:0629  b80142           MOV AX,0x4201
1000:062c  2ef70622050100   TEST word ptr CS:[0x522],0x1
1000:0633  7407             JZ 0x1000:063c
1000:0635  9a6000f012       CALLF 0x12f0:0060
1000:063a  eb02             JMP 0x1000:063e
LAB_1000_063c:
1000:063c  cd21             INT 0x21
LAB_1000_063e:
1000:063e  727b             JC 0x1000:06bb
1000:0640  f7460c0200       TEST word ptr [BP + 0xc],0x2
1000:0645  750e             JNZ 0x1000:0655
1000:0647  034608           ADD AX,word ptr [BP + 0x8]
1000:064a  13560a           ADC DX,word ptr [BP + 0xa]
1000:064d  7948             JNS 0x1000:0697
LAB_1000_064f:
1000:064f  b80016           MOV AX,0x1600
LAB_1000_0652:
1000:0652  f9               STC
1000:0653  eb66             JMP 0x1000:06bb
LAB_1000_0655:
1000:0655  8956fc           MOV word ptr [BP + -0x4],DX
1000:0658  8946fa           MOV word ptr [BP + -0x6],AX
1000:065b  8bd1             MOV DX,CX
1000:065d  b80242           MOV AX,0x4202
1000:0660  2ef70622050100   TEST word ptr CS:[0x522],0x1
1000:0667  7407             JZ 0x1000:0670
1000:0669  9a6000f012       CALLF 0x12f0:0060
1000:066e  eb02             JMP 0x1000:0672
LAB_1000_0670:
1000:0670  cd21             INT 0x21
LAB_1000_0672:
1000:0672  034608           ADD AX,word ptr [BP + 0x8]
1000:0675  13560a           ADC DX,word ptr [BP + 0xa]
1000:0678  791d             JNS 0x1000:0697
1000:067a  8b4efc           MOV CX,word ptr [BP + -0x4]
1000:067d  8b56fa           MOV DX,word ptr [BP + -0x6]
1000:0680  b80042           MOV AX,0x4200
1000:0683  2ef70622050100   TEST word ptr CS:[0x522],0x1
1000:068a  7407             JZ 0x1000:0693
1000:068c  9a6000f012       CALLF 0x12f0:0060
1000:0691  eb02             JMP 0x1000:0695
LAB_1000_0693:
1000:0693  cd21             INT 0x21
LAB_1000_0695:
1000:0695  ebb8             JMP 0x1000:064f
LAB_1000_0697:
1000:0697  8b5608           MOV DX,word ptr [BP + 0x8]
1000:069a  8b4e0a           MOV CX,word ptr [BP + 0xa]
1000:069d  8a460c           MOV AL,byte ptr [BP + 0xc]
1000:06a0  b442             MOV AH,0x42
1000:06a2  2ef70622050100   TEST word ptr CS:[0x522],0x1
1000:06a9  7407             JZ 0x1000:06b2
1000:06ab  9a6000f012       CALLF 0x12f0:0060
1000:06b0  eb02             JMP 0x1000:06b4
LAB_1000_06b2:
1000:06b2  cd21             INT 0x21
LAB_1000_06b4:
1000:06b4  7205             JC 0x1000:06bb
1000:06b6  80a7160cfd       AND byte ptr [BX + 0xc16],0xfd
LAB_1000_06bb:
1000:06bb  e9c727           JMP 0x1000:2e85

; ==== lib_crt_1000_3848 ====
1000:06be  e98731           JMP 0x1000:3848

; ==== lib_crt_1000_3848 ====
1000:06c2  e98331           JMP 0x1000:3848

; ==== atof ====
1000:06c6  45               INC BP
1000:06c7  55               PUSH BP
1000:06c8  8bec             MOV BP,SP
1000:06ca  1e               PUSH DS
1000:06cb  57               PUSH DI
1000:06cc  56               PUSH SI
1000:06cd  eb04             JMP 0x1000:06d3
LAB_1000_06d0:
1000:06d0  ff4606           INC word ptr [BP + 0x6]
LAB_1000_06d3:
1000:06d3  c45e06           LES BX,[BP + 0x6]
1000:06d6  268a07           MOV AL,byte ptr ES:[BX]
1000:06d9  98               CBW
1000:06da  8bd8             MOV BX,AX
1000:06dc  f687870a08       TEST byte ptr [BX + 0xa87],0x8
1000:06e1  75ed             JNZ 0x1000:06d0
1000:06e3  33c0             XOR AX,AX
1000:06e5  50               PUSH AX
1000:06e6  50               PUSH AX
1000:06e7  06               PUSH ES
1000:06e8  ff7606           PUSH word ptr [BP + 0x6]
1000:06eb  9a2e380010       CALLF 0x1000:382e
1000:06f0  83c404           ADD SP,0x4
1000:06f3  50               PUSH AX
1000:06f4  ff7608           PUSH word ptr [BP + 0x8]
1000:06f7  ff7606           PUSH word ptr [BP + 0x6]
1000:06fa  9a42480010       CALLF 0x1000:4842
1000:06ff  83c40a           ADD SP,0xa
1000:0702  050800           ADD AX,0x8
1000:0705  bb5029           MOV BX,0x2950
1000:0708  1e               PUSH DS
1000:0709  8bfb             MOV DI,BX
1000:070b  8bf0             MOV SI,AX
1000:070d  1e               PUSH DS
1000:070e  07               POP ES
1000:070f  8eda             MOV DS,DX
1000:0711  a5               MOVSW ES:DI,SI
1000:0712  a5               MOVSW ES:DI,SI
1000:0713  a5               MOVSW ES:DI,SI
1000:0714  a5               MOVSW ES:DI,SI
1000:0715  1f               POP DS
1000:0716  8bc3             MOV AX,BX
1000:0718  8cda             MOV DX,DS
1000:071a  5e               POP SI
1000:071b  5f               POP DI
1000:071c  8d66fe           LEA SP,[BP + -0x2]
1000:071f  1f               POP DS
1000:0720  5d               POP BP
1000:0721  4d               DEC BP
1000:0722  cb               RETF

; ==== FUN_1000_0724 ====
1000:0724  45               INC BP
1000:0725  55               PUSH BP
1000:0726  8bec             MOV BP,SP
1000:0728  1e               PUSH DS
1000:0729  8b4606           MOV AX,word ptr [BP + 0x6]
1000:072c  052000           ADD AX,0x20
1000:072f  8d66fe           LEA SP,[BP + -0x2]
1000:0732  1f               POP DS
1000:0733  5d               POP BP
1000:0734  4d               DEC BP
1000:0735  cb               RETF

; ==== tolower ====
1000:0736  45               INC BP
1000:0737  55               PUSH BP
1000:0738  8bec             MOV BP,SP
1000:073a  1e               PUSH DS
1000:073b  8b5e06           MOV BX,word ptr [BP + 0x6]
1000:073e  f687870a01       TEST byte ptr [BX + 0xa87],0x1
1000:0743  7405             JZ 0x1000:074a
1000:0745  8d4720           LEA AX,[BX + 0x20]
1000:0748  eb02             JMP 0x1000:074c
LAB_1000_074a:
1000:074a  8bc3             MOV AX,BX
LAB_1000_074c:
1000:074c  8d66fe           LEA SP,[BP + -0x2]
1000:074f  1f               POP DS
1000:0750  5d               POP BP
1000:0751  4d               DEC BP
1000:0752  cb               RETF

; ==== FUN_1000_0754 ====
1000:0754  45               INC BP
1000:0755  55               PUSH BP
1000:0756  8bec             MOV BP,SP
1000:0758  1e               PUSH DS
1000:0759  8b4606           MOV AX,word ptr [BP + 0x6]
1000:075c  2d2000           SUB AX,0x20
1000:075f  8d66fe           LEA SP,[BP + -0x2]
1000:0762  1f               POP DS
1000:0763  5d               POP BP
1000:0764  4d               DEC BP
1000:0765  cb               RETF

; ==== FUN_1000_0766 ====
1000:0766  45               INC BP
1000:0767  55               PUSH BP
1000:0768  8bec             MOV BP,SP
1000:076a  1e               PUSH DS
1000:076b  8b5e06           MOV BX,word ptr [BP + 0x6]
1000:076e  f687870a02       TEST byte ptr [BX + 0xa87],0x2
1000:0773  7405             JZ 0x1000:077a
1000:0775  8d47e0           LEA AX,[BX + -0x20]
1000:0778  eb02             JMP 0x1000:077c
LAB_1000_077a:
1000:077a  8bc3             MOV AX,BX
LAB_1000_077c:
1000:077c  8d66fe           LEA SP,[BP + -0x2]
1000:077f  1f               POP DS
1000:0780  5d               POP BP
1000:0781  4d               DEC BP
1000:0782  cb               RETF

; ==== crt_abort ====
1000:0784  8cd8             MOV AX,DS
1000:0786  90               NOP
1000:0787  45               INC BP
1000:0788  55               PUSH BP
1000:0789  8bec             MOV BP,SP
1000:078b  1e               PUSH DS
1000:078c  8ed8             MOV DS,AX
1000:078e  b80000           MOV AX,0x0
1000:0791  50               PUSH AX
1000:0792  1e               PUSH DS
1000:0793  b84e11           MOV AX,0x114e
1000:0796  50               PUSH AX
1000:0797  9a8000f012       CALLF 0x12f0:0080
1000:079c  83ed02           SUB BP,0x2
1000:079f  8be5             MOV SP,BP
1000:07a1  1f               POP DS
1000:07a2  5d               POP BP
1000:07a3  4d               DEC BP
1000:07a4  cb               RETF

; ==== __aFahdiff ====
1000:07a6  55               PUSH BP
1000:07a7  8bec             MOV BP,SP
1000:07a9  53               PUSH BX
1000:07aa  51               PUSH CX
1000:07ab  8b4606           MOV AX,word ptr [BP + 0x6]
1000:07ae  8b5608           MOV DX,word ptr [BP + 0x8]
1000:07b1  8b5e0c           MOV BX,word ptr [BP + 0xc]
1000:07b4  b96800           MOV CX,0x68
1000:07b7  d3ea             SHR DX,CL
1000:07b9  d3eb             SHR BX,CL
1000:07bb  2b460a           SUB AX,word ptr [BP + 0xa]
1000:07be  1bd3             SBB DX,BX
1000:07c0  59               POP CX
1000:07c1  5b               POP BX
1000:07c2  5d               POP BP
1000:07c3  ca0800           RETF 0x8

; ==== sprintf ====
1000:07c6  45               INC BP
1000:07c7  55               PUSH BP
1000:07c8  8bec             MOV BP,SP
1000:07ca  1e               PUSH DS
1000:07cb  83ec04           SUB SP,0x4
1000:07ce  57               PUSH DI
1000:07cf  56               PUSH SI
1000:07d0  c606422842       MOV byte ptr [0x2842],0x42
1000:07d5  8b4606           MOV AX,word ptr [BP + 0x6]
1000:07d8  8b5608           MOV DX,word ptr [BP + 0x8]
1000:07db  a33e28           MOV [0x283e],AX
1000:07de  89164028         MOV word ptr [0x2840],DX
1000:07e2  be3828           MOV SI,0x2838
1000:07e5  8904             MOV word ptr [SI],AX
1000:07e7  895402           MOV word ptr [SI + 0x2],DX
1000:07ea  c7063c28ff7f     MOV word ptr [0x283c],0x7fff
1000:07f0  8d460e           LEA AX,[BP + 0xe]
1000:07f3  16               PUSH SS
1000:07f4  50               PUSH AX
1000:07f5  ff760c           PUSH word ptr [BP + 0xc]
1000:07f8  ff760a           PUSH word ptr [BP + 0xa]
1000:07fb  1e               PUSH DS
1000:07fc  56               PUSH SI
1000:07fd  9ace2f0010       CALLF 0x1000:2fce
1000:0802  83c40c           ADD SP,0xc
1000:0805  8bf8             MOV DI,AX
1000:0807  ff0e3c28         DEC word ptr [0x283c]
1000:080b  780f             JS 0x1000:081c
1000:080d  c41e3828         LES BX,[0x2838]
1000:0811  ff063828         INC word ptr [0x2838]
1000:0815  26c60700         MOV byte ptr ES:[BX],0x0
1000:0819  eb0e             JMP 0x1000:0829
LAB_1000_081c:
1000:081c  1e               PUSH DS
1000:081d  56               PUSH SI
1000:081e  33c0             XOR AX,AX
1000:0820  50               PUSH AX
1000:0821  9ac42e0010       CALLF 0x1000:2ec4
1000:0826  83c406           ADD SP,0x6
LAB_1000_0829:
1000:0829  8bc7             MOV AX,DI
1000:082b  5e               POP SI
1000:082c  5f               POP DI
1000:082d  8d66fe           LEA SP,[BP + -0x2]
1000:0830  1f               POP DS
1000:0831  5d               POP BP
1000:0832  4d               DEC BP
1000:0833  cb               RETF

; ==== _filelength ====
1000:0834  45               INC BP
1000:0835  55               PUSH BP
1000:0836  8bec             MOV BP,SP
1000:0838  1e               PUSH DS
1000:0839  83ec0a           SUB SP,0xa
1000:083c  56               PUSH SI
1000:083d  8b7606           MOV SI,word ptr [BP + 0x6]
1000:0840  0bf6             OR SI,SI
1000:0842  7c13             JL 0x1000:0857
1000:0844  833ee40d00       CMP word ptr [0xde4],0x0
1000:0849  7405             JZ 0x1000:0850
1000:084b  a1140c           MOV AX,[0xc14]
1000:084e  eb03             JMP 0x1000:0853
LAB_1000_0850:
1000:0850  a1100c           MOV AX,[0xc10]
LAB_1000_0853:
1000:0853  3bc6             CMP AX,SI
1000:0855  7f0d             JG 0x1000:0864
LAB_1000_0857:
1000:0857  c706fe0b0900     MOV word ptr [0xbfe],0x9
1000:085d  b8ffff           MOV AX,0xffff
1000:0860  99               CWD
1000:0861  eb62             JMP 0x1000:08c5
LAB_1000_0864:
1000:0864  b80100           MOV AX,0x1
1000:0867  50               PUSH AX
1000:0868  2bc0             SUB AX,AX
1000:086a  50               PUSH AX
1000:086b  50               PUSH AX
1000:086c  56               PUSH SI
1000:086d  9aea050010       CALLF 0x1000:05ea
1000:0872  83c408           ADD SP,0x8
1000:0875  8946f6           MOV word ptr [BP + -0xa],AX
1000:0878  8956f8           MOV word ptr [BP + -0x8],DX
1000:087b  3dffff           CMP AX,0xffff
1000:087e  750c             JNZ 0x1000:088c
1000:0880  3bd0             CMP DX,AX
1000:0882  7508             JNZ 0x1000:088c
1000:0884  8946fa           MOV word ptr [BP + -0x6],AX
1000:0887  8946fc           MOV word ptr [BP + -0x4],AX
1000:088a  eb33             JMP 0x1000:08bf
LAB_1000_088c:
1000:088c  b80200           MOV AX,0x2
1000:088f  50               PUSH AX
1000:0890  2bc0             SUB AX,AX
1000:0892  50               PUSH AX
1000:0893  50               PUSH AX
1000:0894  56               PUSH SI
1000:0895  9aea050010       CALLF 0x1000:05ea
1000:089a  83c408           ADD SP,0x8
1000:089d  8946fa           MOV word ptr [BP + -0x6],AX
1000:08a0  8956fc           MOV word ptr [BP + -0x4],DX
1000:08a3  3b46f6           CMP AX,word ptr [BP + -0xa]
1000:08a6  7505             JNZ 0x1000:08ad
1000:08a8  3b56f8           CMP DX,word ptr [BP + -0x8]
1000:08ab  7412             JZ 0x1000:08bf
LAB_1000_08ad:
1000:08ad  33c0             XOR AX,AX
1000:08af  50               PUSH AX
1000:08b0  ff76f8           PUSH word ptr [BP + -0x8]
1000:08b3  ff76f6           PUSH word ptr [BP + -0xa]
1000:08b6  56               PUSH SI
1000:08b7  9aea050010       CALLF 0x1000:05ea
1000:08bc  83c408           ADD SP,0x8
LAB_1000_08bf:
1000:08bf  8b46fa           MOV AX,word ptr [BP + -0x6]
1000:08c2  8b56fc           MOV DX,word ptr [BP + -0x4]
LAB_1000_08c5:
1000:08c5  5e               POP SI
1000:08c6  8d66fe           LEA SP,[BP + -0x2]
1000:08c9  1f               POP DS
1000:08ca  5d               POP BP
1000:08cb  4d               DEC BP
1000:08cc  cb               RETF

; ==== lib_crt_1000_08ce ====
1000:08ce  55               PUSH BP
1000:08cf  8bec             MOV BP,SP
1000:08d1  57               PUSH DI
1000:08d2  c47e06           LES DI,[BP + 0x6]
1000:08d5  8bdf             MOV BX,DI
1000:08d7  33c0             XOR AX,AX
1000:08d9  b9ffff           MOV CX,0xffff
1000:08dc  f2ae             SCASB.REPNE ES:DI
1000:08de  f7d1             NOT CX
1000:08e0  8a460a           MOV AL,byte ptr [BP + 0xa]
1000:08e3  8bfb             MOV DI,BX
1000:08e5  f2ae             SCASB.REPNE ES:DI
1000:08e7  740d             JZ 0x1000:08f6
1000:08e9  0ac0             OR AL,AL
1000:08eb  7503             JNZ 0x1000:08f0
1000:08ed  47               INC DI
1000:08ee  eb06             JMP 0x1000:08f6
LAB_1000_08f0:
1000:08f0  33c0             XOR AX,AX
1000:08f2  33d2             XOR DX,DX
1000:08f4  eb05             JMP 0x1000:08fb
LAB_1000_08f6:
1000:08f6  8d45ff           LEA AX,[DI + -0x1]
1000:08f9  8cc2             MOV DX,ES
LAB_1000_08fb:
1000:08fb  5f               POP DI
1000:08fc  8be5             MOV SP,BP
1000:08fe  5d               POP BP
1000:08ff  cb               RETF

; ==== lib_crt_1000_0900 ====
1000:0900  55               PUSH BP
1000:0901  8bec             MOV BP,SP
1000:0903  57               PUSH DI
1000:0904  c47e06           LES DI,[BP + 0x6]
1000:0907  33c0             XOR AX,AX
1000:0909  b9ffff           MOV CX,0xffff
1000:090c  f2ae             SCASB.REPNE ES:DI
1000:090e  f7d1             NOT CX
1000:0910  4f               DEC DI
1000:0911  0a460a           OR AL,byte ptr [BP + 0xa]
1000:0914  7508             JNZ 0x1000:091e
1000:0916  263a05           CMP AL,byte ptr ES:[DI]
1000:0919  750e             JNZ 0x1000:0929
1000:091b  4f               DEC DI
1000:091c  eb0b             JMP 0x1000:0929
LAB_1000_091e:
1000:091e  fd               STD
1000:091f  f2ae             SCASB.REPNE ES:DI
1000:0921  7406             JZ 0x1000:0929
1000:0923  33c0             XOR AX,AX
1000:0925  8bd0             MOV DX,AX
1000:0927  eb05             JMP 0x1000:092e
LAB_1000_0929:
1000:0929  8d4501           LEA AX,[DI + 0x1]
1000:092c  8cc2             MOV DX,ES
LAB_1000_092e:
1000:092e  fc               CLD
1000:092f  5f               POP DI
1000:0930  8be5             MOV SP,BP
1000:0932  5d               POP BP
1000:0933  cb               RETF

; ==== _fmemmove ====
1000:0934  55               PUSH BP
1000:0935  8bec             MOV BP,SP
1000:0937  8b4e0e           MOV CX,word ptr [BP + 0xe]
1000:093a  1e               PUSH DS
1000:093b  57               PUSH DI
1000:093c  56               PUSH SI
1000:093d  0bc9             OR CX,CX
1000:093f  7503             JNZ 0x1000:0944
1000:0941  e9af00           JMP 0x1000:09f3
LAB_1000_0944:
1000:0944  c5760a           LDS SI,[BP + 0xa]
1000:0947  c47e06           LES DI,[BP + 0x6]
1000:094a  1e               PUSH DS
1000:094b  56               PUSH SI
1000:094c  06               PUSH ES
1000:094d  57               PUSH DI
1000:094e  9aa6070010       CALLF 0x1000:07a6
1000:0953  8b4e0e           MOV CX,word ptr [BP + 0xe]
1000:0956  0bd2             OR DX,DX
1000:0958  7857             JS 0x1000:09b1
1000:095a  2bc1             SUB AX,CX
1000:095c  83da00           SBB DX,0x0
1000:095f  7350             JNC 0x1000:09b1
1000:0961  49               DEC CX
1000:0962  03f1             ADD SI,CX
1000:0964  7307             JNC 0x1000:096d
1000:0966  8cd8             MOV AX,DS
1000:0968  056c00           ADD AX,0x6c
1000:096b  8ed8             MOV DS,AX
LAB_1000_096d:
1000:096d  03f9             ADD DI,CX
1000:096f  7307             JNC 0x1000:0978
1000:0971  8cc0             MOV AX,ES
1000:0973  056c00           ADD AX,0x6c
1000:0976  8ec0             MOV ES,AX
LAB_1000_0978:
1000:0978  41               INC CX
LAB_1000_0979:
1000:0979  8bc1             MOV AX,CX
1000:097b  48               DEC AX
1000:097c  2bc7             SUB AX,DI
1000:097e  1bdb             SBB BX,BX
1000:0980  23c3             AND AX,BX
1000:0982  03c7             ADD AX,DI
1000:0984  2bc6             SUB AX,SI
1000:0986  1bdb             SBB BX,BX
1000:0988  23c3             AND AX,BX
1000:098a  03c6             ADD AX,SI
1000:098c  40               INC AX
1000:098d  91               XCHG AX,CX
1000:098e  2bc1             SUB AX,CX
1000:0990  fd               STD
1000:0991  f3a4             MOVSB.REP ES:DI,SI
1000:0993  fc               CLD
1000:0994  91               XCHG AX,CX
1000:0995  e35c             JCXZ 0x1000:09f3
1000:0997  83feff           CMP SI,-0x1
1000:099a  7507             JNZ 0x1000:09a3
1000:099c  8cd8             MOV AX,DS
1000:099e  2d6c00           SUB AX,0x6c
1000:09a1  8ed8             MOV DS,AX
LAB_1000_09a3:
1000:09a3  83ffff           CMP DI,-0x1
1000:09a6  75d1             JNZ 0x1000:0979
1000:09a8  8cc0             MOV AX,ES
1000:09aa  2d6c00           SUB AX,0x6c
1000:09ad  8ec0             MOV ES,AX
1000:09af  ebc8             JMP 0x1000:0979
LAB_1000_09b1:
1000:09b1  8bc1             MOV AX,CX
1000:09b3  48               DEC AX
1000:09b4  8bd7             MOV DX,DI
1000:09b6  f7d2             NOT DX
1000:09b8  2bc2             SUB AX,DX
1000:09ba  1bdb             SBB BX,BX
1000:09bc  23c3             AND AX,BX
1000:09be  03c2             ADD AX,DX
1000:09c0  8bd6             MOV DX,SI
1000:09c2  f7d2             NOT DX
1000:09c4  2bc2             SUB AX,DX
1000:09c6  1bdb             SBB BX,BX
1000:09c8  23c3             AND AX,BX
1000:09ca  03c2             ADD AX,DX
1000:09cc  40               INC AX
1000:09cd  91               XCHG AX,CX
1000:09ce  2bc1             SUB AX,CX
1000:09d0  d1e9             SHR CX,0x1
1000:09d2  f3a5             MOVSW.REP ES:DI,SI
1000:09d4  13c9             ADC CX,CX
1000:09d6  f3a4             MOVSB.REP ES:DI,SI
1000:09d8  91               XCHG AX,CX
1000:09d9  e318             JCXZ 0x1000:09f3
1000:09db  0bf6             OR SI,SI
1000:09dd  7507             JNZ 0x1000:09e6
1000:09df  8cd8             MOV AX,DS
1000:09e1  056c00           ADD AX,0x6c
1000:09e4  8ed8             MOV DS,AX
LAB_1000_09e6:
1000:09e6  0bff             OR DI,DI
1000:09e8  75c7             JNZ 0x1000:09b1
1000:09ea  8cc0             MOV AX,ES
1000:09ec  056c00           ADD AX,0x6c
1000:09ef  8ec0             MOV ES,AX
1000:09f1  ebbe             JMP 0x1000:09b1
LAB_1000_09f3:
1000:09f3  8b4606           MOV AX,word ptr [BP + 0x6]
1000:09f6  8b5608           MOV DX,word ptr [BP + 0x8]
1000:09f9  5e               POP SI
1000:09fa  5f               POP DI
1000:09fb  1f               POP DS
1000:09fc  5d               POP BP
1000:09fd  cb               RETF

; ==== __aFldiv ====
1000:09fe  55               PUSH BP
1000:09ff  8bec             MOV BP,SP
1000:0a01  53               PUSH BX
1000:0a02  57               PUSH DI
1000:0a03  56               PUSH SI
1000:0a04  33ff             XOR DI,DI
1000:0a06  8b4608           MOV AX,word ptr [BP + 0x8]
1000:0a09  0bc0             OR AX,AX
1000:0a0b  7d13             JGE 0x1000:0a20
1000:0a0d  83cf03           OR DI,0x3
1000:0a10  8b5606           MOV DX,word ptr [BP + 0x6]
1000:0a13  f7d8             NEG AX
1000:0a15  f7da             NEG DX
1000:0a17  83d800           SBB AX,0x0
1000:0a1a  894608           MOV word ptr [BP + 0x8],AX
1000:0a1d  895606           MOV word ptr [BP + 0x6],DX
LAB_1000_0a20:
1000:0a20  8b460c           MOV AX,word ptr [BP + 0xc]
1000:0a23  0bc0             OR AX,AX
1000:0a25  7d13             JGE 0x1000:0a3a
1000:0a27  83f702           XOR DI,0x2
1000:0a2a  8b560a           MOV DX,word ptr [BP + 0xa]
1000:0a2d  f7d8             NEG AX
1000:0a2f  f7da             NEG DX
1000:0a31  83d800           SBB AX,0x0
1000:0a34  89460c           MOV word ptr [BP + 0xc],AX
1000:0a37  89560a           MOV word ptr [BP + 0xa],DX
LAB_1000_0a3a:
1000:0a3a  0bc0             OR AX,AX
1000:0a3c  751b             JNZ 0x1000:0a59
1000:0a3e  8b4e0a           MOV CX,word ptr [BP + 0xa]
1000:0a41  8b4608           MOV AX,word ptr [BP + 0x8]
1000:0a44  33d2             XOR DX,DX
1000:0a46  f7f1             DIV CX
1000:0a48  8bd8             MOV BX,AX
1000:0a4a  8b4606           MOV AX,word ptr [BP + 0x6]
1000:0a4d  f7f1             DIV CX
1000:0a4f  8bcb             MOV CX,BX
1000:0a51  8bd8             MOV BX,AX
1000:0a53  8bc2             MOV AX,DX
1000:0a55  33d2             XOR DX,DX
1000:0a57  eb49             JMP 0x1000:0aa2
LAB_1000_0a59:
1000:0a59  8bd8             MOV BX,AX
1000:0a5b  8b4e0a           MOV CX,word ptr [BP + 0xa]
1000:0a5e  8b5608           MOV DX,word ptr [BP + 0x8]
1000:0a61  8b4606           MOV AX,word ptr [BP + 0x6]
LAB_1000_0a64:
1000:0a64  d1eb             SHR BX,0x1
1000:0a66  d1d9             RCR CX,0x1
1000:0a68  d1ea             SHR DX,0x1
1000:0a6a  d1d8             RCR AX,0x1
1000:0a6c  0bdb             OR BX,BX
1000:0a6e  75f4             JNZ 0x1000:0a64
1000:0a70  f7f1             DIV CX
1000:0a72  8bf0             MOV SI,AX
1000:0a74  33d2             XOR DX,DX
1000:0a76  52               PUSH DX
1000:0a77  50               PUSH AX
1000:0a78  ff760c           PUSH word ptr [BP + 0xc]
1000:0a7b  ff760a           PUSH word ptr [BP + 0xa]
1000:0a7e  0e               PUSH CS
1000:0a7f  e80c07           CALL 0x1000:118e
1000:0a82  3b5608           CMP DX,word ptr [BP + 0x8]
1000:0a85  7707             JA 0x1000:0a8e
1000:0a87  720c             JC 0x1000:0a95
1000:0a89  3b4606           CMP AX,word ptr [BP + 0x6]
1000:0a8c  7607             JBE 0x1000:0a95
LAB_1000_0a8e:
1000:0a8e  4e               DEC SI
1000:0a8f  2b460a           SUB AX,word ptr [BP + 0xa]
1000:0a92  1b560c           SBB DX,word ptr [BP + 0xc]
LAB_1000_0a95:
1000:0a95  2b4606           SUB AX,word ptr [BP + 0x6]
1000:0a98  1b5608           SBB DX,word ptr [BP + 0x8]
1000:0a9b  83f701           XOR DI,0x1
1000:0a9e  33c9             XOR CX,CX
1000:0aa0  8bde             MOV BX,SI
LAB_1000_0aa2:
1000:0aa2  f7c70100         TEST DI,0x1
1000:0aa6  7407             JZ 0x1000:0aaf
1000:0aa8  f7da             NEG DX
1000:0aaa  f7d8             NEG AX
1000:0aac  83da00           SBB DX,0x0
LAB_1000_0aaf:
1000:0aaf  f7c70200         TEST DI,0x2
1000:0ab3  7407             JZ 0x1000:0abc
1000:0ab5  f7d9             NEG CX
1000:0ab7  f7db             NEG BX
1000:0ab9  83d900           SBB CX,0x0
LAB_1000_0abc:
1000:0abc  89168e0b         MOV word ptr [0xb8e],DX
1000:0ac0  a38c0b           MOV [0xb8c],AX
1000:0ac3  890e8a0b         MOV word ptr [0xb8a],CX
1000:0ac7  891e880b         MOV word ptr [0xb88],BX
1000:0acb  b8880b           MOV AX,0xb88
1000:0ace  8cda             MOV DX,DS
1000:0ad0  5e               POP SI
1000:0ad1  5f               POP DI
1000:0ad2  5b               POP BX
1000:0ad3  8be5             MOV SP,BP
1000:0ad5  5d               POP BP
1000:0ad6  cb               RETF

; ==== srand ====
1000:0ad8  45               INC BP
1000:0ad9  55               PUSH BP
1000:0ada  8bec             MOV BP,SP
1000:0adc  1e               PUSH DS
1000:0add  8b4606           MOV AX,word ptr [BP + 0x6]
1000:0ae0  a3900b           MOV [0xb90],AX
1000:0ae3  c706920b0000     MOV word ptr [0xb92],0x0
1000:0ae9  8d66fe           LEA SP,[BP + -0x2]
1000:0aec  1f               POP DS
1000:0aed  5d               POP BP
1000:0aee  4d               DEC BP
1000:0aef  cb               RETF

; ==== rand ====
1000:0af0  45               INC BP
1000:0af1  55               PUSH BP
1000:0af2  8bec             MOV BP,SP
1000:0af4  1e               PUSH DS
1000:0af5  b8fd43           MOV AX,0x43fd
1000:0af8  ba0300           MOV DX,0x3
1000:0afb  52               PUSH DX
1000:0afc  50               PUSH AX
1000:0afd  ff36920b         PUSH word ptr [0xb92]
1000:0b01  ff36900b         PUSH word ptr [0xb90]
1000:0b05  9a8e110010       CALLF 0x1000:118e
1000:0b0a  05c39e           ADD AX,0x9ec3
1000:0b0d  83d226           ADC DX,0x26
1000:0b10  a3900b           MOV [0xb90],AX
1000:0b13  8916920b         MOV word ptr [0xb92],DX
1000:0b17  8bc2             MOV AX,DX
1000:0b19  80e47f           AND AH,0x7f
1000:0b1c  8d66fe           LEA SP,[BP + -0x2]
1000:0b1f  1f               POP DS
1000:0b20  5d               POP BP
1000:0b21  4d               DEC BP
1000:0b22  cb               RETF

; ==== _mkdir ====
1000:0b24  8cd8             MOV AX,DS
1000:0b26  90               NOP
1000:0b27  45               INC BP
1000:0b28  55               PUSH BP
1000:0b29  8bec             MOV BP,SP
1000:0b2b  1e               PUSH DS
1000:0b2c  8ed8             MOV DS,AX
1000:0b2e  b439             MOV AH,0x39
1000:0b30  eb0c             JMP 0x1000:0b3e

; ==== _chdir ====
1000:0b32  8cd8             MOV AX,DS
1000:0b34  90               NOP
1000:0b35  45               INC BP
1000:0b36  55               PUSH BP
1000:0b37  8bec             MOV BP,SP
1000:0b39  1e               PUSH DS
1000:0b3a  8ed8             MOV DS,AX
1000:0b3c  b43b             MOV AH,0x3b
LAB_1000_0b3e:
1000:0b3e  1e               PUSH DS
1000:0b3f  c55606           LDS DX,[BP + 0x6]
1000:0b42  2ef70622050100   TEST word ptr CS:[0x522],0x1
1000:0b49  7407             JZ 0x1000:0b52
1000:0b4b  9a6000f012       CALLF 0x12f0:0060
1000:0b50  eb02             JMP 0x1000:0b54
LAB_1000_0b52:
1000:0b52  cd21             INT 0x21
LAB_1000_0b54:
1000:0b54  1f               POP DS
1000:0b55  e90e23           JMP 0x1000:2e66

; ==== FUN_1000_0b58 ====
1000:0b58  8cd8             MOV AX,DS
1000:0b5a  90               NOP
1000:0b5b  45               INC BP
1000:0b5c  55               PUSH BP
1000:0b5d  8bec             MOV BP,SP
1000:0b5f  1e               PUSH DS
1000:0b60  8ed8             MOV DS,AX
1000:0b62  b43a             MOV AH,0x3a
1000:0b64  1e               PUSH DS
1000:0b65  c55606           LDS DX,[BP + 0x6]
1000:0b68  2ef70622050100   TEST word ptr CS:[0x522],0x1
1000:0b6f  7407             JZ 0x1000:0b78
1000:0b71  9a6000f012       CALLF 0x12f0:0060
1000:0b76  eb02             JMP 0x1000:0b7a
LAB_1000_0b78:
1000:0b78  cd21             INT 0x21
LAB_1000_0b7a:
1000:0b7a  73d8             JNC 0x1000:0b54
1000:0b7c  83f810           CMP AX,0x10
1000:0b7f  75d3             JNZ 0x1000:0b54
1000:0b81  92               XCHG AX,DX
1000:0b82  93               XCHG AX,BX
LAB_1000_0b83:
1000:0b83  8a07             MOV AL,byte ptr [BX]
1000:0b85  43               INC BX
1000:0b86  3c00             CMP AL,0x0
1000:0b88  740a             JZ 0x1000:0b94
1000:0b8a  3c3f             CMP AL,0x3f
1000:0b8c  7404             JZ 0x1000:0b92
1000:0b8e  3c2a             CMP AL,0x2a
1000:0b90  75f1             JNZ 0x1000:0b83
LAB_1000_0b92:
1000:0b92  b203             MOV DL,0x3
LAB_1000_0b94:
1000:0b94  92               XCHG AX,DX
1000:0b95  f9               STC
1000:0b96  ebbc             JMP 0x1000:0b54

; ==== _getdrive ====
1000:0b98  8cd8             MOV AX,DS
1000:0b9a  90               NOP
1000:0b9b  45               INC BP
1000:0b9c  55               PUSH BP
1000:0b9d  8bec             MOV BP,SP
1000:0b9f  1e               PUSH DS
1000:0ba0  8ed8             MOV DS,AX
1000:0ba2  b419             MOV AH,0x19
1000:0ba4  2ef70622050100   TEST word ptr CS:[0x522],0x1
1000:0bab  7407             JZ 0x1000:0bb4
1000:0bad  9a6000f012       CALLF 0x12f0:0060
1000:0bb2  eb02             JMP 0x1000:0bb6
LAB_1000_0bb4:
1000:0bb4  cd21             INT 0x21
LAB_1000_0bb6:
1000:0bb6  b400             MOV AH,0x0
1000:0bb8  40               INC AX
1000:0bb9  83ed02           SUB BP,0x2
1000:0bbc  8be5             MOV SP,BP
1000:0bbe  1f               POP DS
1000:0bbf  5d               POP BP
1000:0bc0  4d               DEC BP
1000:0bc1  cb               RETF

; ==== _chdrive ====
1000:0bc2  8cd8             MOV AX,DS
1000:0bc4  90               NOP
1000:0bc5  45               INC BP
1000:0bc6  55               PUSH BP
1000:0bc7  8bec             MOV BP,SP
1000:0bc9  1e               PUSH DS
1000:0bca  8ed8             MOV DS,AX
1000:0bcc  8a5606           MOV DL,byte ptr [BP + 0x6]
1000:0bcf  4a               DEC DX
1000:0bd0  b40e             MOV AH,0xe
1000:0bd2  2ef70622050100   TEST word ptr CS:[0x522],0x1
1000:0bd9  7407             JZ 0x1000:0be2
1000:0bdb  9a6000f012       CALLF 0x12f0:0060
1000:0be0  eb02             JMP 0x1000:0be4
LAB_1000_0be2:
1000:0be2  cd21             INT 0x21
LAB_1000_0be4:
1000:0be4  b419             MOV AH,0x19
1000:0be6  2ef70622050100   TEST word ptr CS:[0x522],0x1
1000:0bed  7407             JZ 0x1000:0bf6
1000:0bef  9a6000f012       CALLF 0x12f0:0060
1000:0bf4  eb02             JMP 0x1000:0bf8
LAB_1000_0bf6:
1000:0bf6  cd21             INT 0x21
LAB_1000_0bf8:
1000:0bf8  40               INC AX
1000:0bf9  3a4606           CMP AL,byte ptr [BP + 0x6]
1000:0bfc  b8ffff           MOV AX,0xffff
1000:0bff  7501             JNZ 0x1000:0c02
1000:0c01  40               INC AX
LAB_1000_0c02:
1000:0c02  83ed02           SUB BP,0x2
1000:0c05  8be5             MOV SP,BP
1000:0c07  1f               POP DS
1000:0c08  5d               POP BP
1000:0c09  4d               DEC BP
1000:0c0a  cb               RETF

; ==== _fstat ====
1000:0c0c  45               INC BP
1000:0c0d  55               PUSH BP
1000:0c0e  8bec             MOV BP,SP
LAB_1000_0c10:
1000:0c10  1e               PUSH DS
1000:0c11  83ec22           SUB SP,0x22
1000:0c14  56               PUSH SI
1000:0c15  8b7606           MOV SI,word ptr [BP + 0x6]
1000:0c18  c746ea0044       MOV word ptr [BP + -0x16],0x4400
1000:0c1d  8976ec           MOV word ptr [BP + -0x14],SI
1000:0c20  8d46dc           LEA AX,[BP + -0x24]
1000:0c23  16               PUSH SS
1000:0c24  50               PUSH AX
1000:0c25  8d46ea           LEA AX,[BP + -0x16]
1000:0c28  16               PUSH SS
1000:0c29  50               PUSH AX
1000:0c2a  9a9e380010       CALLF 0x1000:389e
1000:0c2f  83c408           ADD SP,0x8
1000:0c32  837ee800         CMP word ptr [BP + -0x18],0x0
1000:0c36  7406             JZ 0x1000:0c3e
1000:0c38  b8ffff           MOV AX,0xffff
1000:0c3b  e92701           JMP 0x1000:0d65
LAB_1000_0c3e:
1000:0c3e  8a46e2           MOV AL,byte ptr [BP + -0x1e]
1000:0c41  258000           AND AX,0x80
1000:0c44  8946f8           MOV word ptr [BP + -0x8],AX
1000:0c47  8a46e2           MOV AL,byte ptr [BP + -0x1e]
1000:0c4a  253f00           AND AX,0x3f
1000:0c4d  c45e08           LES BX,[BP + 0x8]
1000:0c50  268907           MOV word ptr ES:[BX],AX
1000:0c53  2689470c         MOV word ptr ES:[BX + 0xc],AX
1000:0c57  33c0             XOR AX,AX
1000:0c59  26894704         MOV word ptr ES:[BX + 0x4],AX
1000:0c5d  2689470a         MOV word ptr ES:[BX + 0xa],AX
1000:0c61  26894708         MOV word ptr ES:[BX + 0x8],AX
1000:0c65  26897702         MOV word ptr ES:[BX + 0x2],SI
1000:0c69  26c747060100     MOV word ptr ES:[BX + 0x6],0x1
1000:0c6f  8a8c160c         MOV CL,byte ptr [SI + 0xc16]
1000:0c73  80e110           AND CL,0x10
1000:0c76  80f901           CMP CL,0x1
1000:0c79  1bc9             SBB CX,CX
1000:0c7b  81e19200         AND CX,0x92
1000:0c7f  81c12401         ADD CX,0x124
1000:0c83  26894f04         MOV word ptr ES:[BX + 0x4],CX
1000:0c87  c746ea0057       MOV word ptr [BP + -0x16],0x5700
1000:0c8c  8d4edc           LEA CX,[BP + -0x24]
1000:0c8f  16               PUSH SS
1000:0c90  51               PUSH CX
1000:0c91  8d4eea           LEA CX,[BP + -0x16]
1000:0c94  16               PUSH SS
1000:0c95  51               PUSH CX
1000:0c96  9a9e380010       CALLF 0x1000:389e
1000:0c9b  83c408           ADD SP,0x8
1000:0c9e  8a46e0           MOV AL,byte ptr [BP + -0x20]
1000:0ca1  251f00           AND AX,0x1f
1000:0ca4  03c0             ADD AX,AX
1000:0ca6  50               PUSH AX
1000:0ca7  b105             MOV CL,0x5
1000:0ca9  8b46e0           MOV AX,word ptr [BP + -0x20]
1000:0cac  25e007           AND AX,0x7e0
1000:0caf  d3e8             SHR AX,CL
1000:0cb1  50               PUSH AX
1000:0cb2  b10b             MOV CL,0xb
1000:0cb4  8b46e0           MOV AX,word ptr [BP + -0x20]
1000:0cb7  d3e8             SHR AX,CL
1000:0cb9  50               PUSH AX
1000:0cba  8a46e2           MOV AL,byte ptr [BP + -0x1e]
1000:0cbd  251f00           AND AX,0x1f
1000:0cc0  50               PUSH AX
1000:0cc1  8b46e2           MOV AX,word ptr [BP + -0x1e]
1000:0cc4  25e001           AND AX,0x1e0
1000:0cc7  b105             MOV CL,0x5
1000:0cc9  d3e8             SHR AX,CL
1000:0ccb  50               PUSH AX
1000:0ccc  b109             MOV CL,0x9
1000:0cce  8b46e2           MOV AX,word ptr [BP + -0x1e]
1000:0cd1  d3e8             SHR AX,CL
1000:0cd3  50               PUSH AX
1000:0cd4  9a8a390010       CALLF 0x1000:398a
1000:0cd9  83c40c           ADD SP,0xc
1000:0cdc  c45e08           LES BX,[BP + 0x8]
1000:0cdf  2689471a         MOV word ptr ES:[BX + 0x1a],AX
1000:0ce3  2689571c         MOV word ptr ES:[BX + 0x1c],DX
1000:0ce7  26894716         MOV word ptr ES:[BX + 0x16],AX
1000:0ceb  26895718         MOV word ptr ES:[BX + 0x18],DX
1000:0cef  26894712         MOV word ptr ES:[BX + 0x12],AX
1000:0cf3  26895714         MOV word ptr ES:[BX + 0x14],DX
1000:0cf7  837ef800         CMP word ptr [BP + -0x8],0x0
1000:0cfb  7419             JZ 0x1000:0d16
1000:0cfd  2bc0             SUB AX,AX
1000:0cff  26894710         MOV word ptr ES:[BX + 0x10],AX
1000:0d03  2689470e         MOV word ptr ES:[BX + 0xe],AX
1000:0d07  268937           MOV word ptr ES:[BX],SI
1000:0d0a  2689770c         MOV word ptr ES:[BX + 0xc],SI
1000:0d0e  26804f0520       OR byte ptr ES:[BX + 0x5],0x20
1000:0d13  eb4e             JMP 0x1000:0d63
LAB_1000_0d16:
1000:0d16  b80100           MOV AX,0x1
1000:0d19  50               PUSH AX
1000:0d1a  2bc0             SUB AX,AX
1000:0d1c  50               PUSH AX
1000:0d1d  50               PUSH AX
1000:0d1e  56               PUSH SI
1000:0d1f  9aea050010       CALLF 0x1000:05ea
1000:0d24  83c408           ADD SP,0x8
1000:0d27  8946fa           MOV word ptr [BP + -0x6],AX
1000:0d2a  8956fc           MOV word ptr [BP + -0x4],DX
1000:0d2d  b80200           MOV AX,0x2
1000:0d30  50               PUSH AX
1000:0d31  2bc0             SUB AX,AX
1000:0d33  50               PUSH AX
1000:0d34  50               PUSH AX
1000:0d35  56               PUSH SI
1000:0d36  9aea050010       CALLF 0x1000:05ea
1000:0d3b  83c408           ADD SP,0x8
1000:0d3e  c45e08           LES BX,[BP + 0x8]
1000:0d41  2689470e         MOV word ptr ES:[BX + 0xe],AX
1000:0d45  26895710         MOV word ptr ES:[BX + 0x10],DX
1000:0d49  33c0             XOR AX,AX
1000:0d4b  50               PUSH AX
1000:0d4c  ff76fc           PUSH word ptr [BP + -0x4]
1000:0d4f  ff76fa           PUSH word ptr [BP + -0x6]
1000:0d52  56               PUSH SI
1000:0d53  9aea050010       CALLF 0x1000:05ea
1000:0d58  83c408           ADD SP,0x8
1000:0d5b  c45e08           LES BX,[BP + 0x8]
1000:0d5e  26804f0580       OR byte ptr ES:[BX + 0x5],0x80
LAB_1000_0d63:
1000:0d63  33c0             XOR AX,AX
LAB_1000_0d65:
1000:0d65  5e               POP SI
1000:0d66  8d66fe           LEA SP,[BP + -0x2]
1000:0d69  1f               POP DS
1000:0d6a  5d               POP BP
1000:0d6b  4d               DEC BP
1000:0d6c  cb               RETF

; ==== __dtoxmode ====
1000:0d6e  55               PUSH BP
1000:0d6f  8bec             MOV BP,SP
1000:0d71  83ec06           SUB SP,0x6
1000:0d74  56               PUSH SI
1000:0d75  8a4604           MOV AL,byte ptr [BP + 0x4]
1000:0d78  2ae4             SUB AH,AH
1000:0d7a  8946fe           MOV word ptr [BP + -0x2],AX
1000:0d7d  c45e06           LES BX,[BP + 0x6]
1000:0d80  895efa           MOV word ptr [BP + -0x6],BX
1000:0d83  8c46fc           MOV word ptr [BP + -0x4],ES
1000:0d86  26807f013a       CMP byte ptr ES:[BX + 0x1],0x3a
1000:0d8b  7506             JNZ 0x1000:0d93
1000:0d8d  8d4702           LEA AX,[BX + 0x2]
1000:0d90  8946fa           MOV word ptr [BP + -0x6],AX
LAB_1000_0d93:
1000:0d93  c45efa           LES BX,[BP + -0x6]
1000:0d96  26803f5c         CMP byte ptr ES:[BX],0x5c
1000:0d9a  7406             JZ 0x1000:0da2
1000:0d9c  26803f2f         CMP byte ptr ES:[BX],0x2f
1000:0da0  7507             JNZ 0x1000:0da9
LAB_1000_0da2:
1000:0da2  26807f0100       CMP byte ptr ES:[BX + 0x1],0x0
1000:0da7  740c             JZ 0x1000:0db5
LAB_1000_0da9:
1000:0da9  f646fe10         TEST byte ptr [BP + -0x2],0x10
1000:0dad  7506             JNZ 0x1000:0db5
1000:0daf  26803f00         CMP byte ptr ES:[BX],0x0
1000:0db3  7505             JNZ 0x1000:0dba
LAB_1000_0db5:
1000:0db5  be4040           MOV SI,0x4040
1000:0db8  eb03             JMP 0x1000:0dbd
LAB_1000_0dba:
1000:0dba  be0080           MOV SI,0x8000
LAB_1000_0dbd:
1000:0dbd  8a46fe           MOV AL,byte ptr [BP + -0x2]
1000:0dc0  250100           AND AX,0x1
1000:0dc3  3d0100           CMP AX,0x1
1000:0dc6  1bc0             SBB AX,AX
1000:0dc8  258000           AND AX,0x80
1000:0dcb  80c401           ADD AH,0x1
1000:0dce  0bf0             OR SI,AX
1000:0dd0  b82e00           MOV AX,0x2e
1000:0dd3  50               PUSH AX
1000:0dd4  ff7608           PUSH word ptr [BP + 0x8]
1000:0dd7  ff7606           PUSH word ptr [BP + 0x6]
1000:0dda  9a00090010       CALLF 0x1000:0900
1000:0ddf  83c406           ADD SP,0x6
1000:0de2  8946fa           MOV word ptr [BP + -0x6],AX
1000:0de5  8956fc           MOV word ptr [BP + -0x4],DX
1000:0de8  0bd0             OR DX,AX
1000:0dea  7448             JZ 0x1000:0e34
1000:0dec  b8940b           MOV AX,0xb94
1000:0def  1e               PUSH DS
1000:0df0  50               PUSH AX
1000:0df1  ff76fc           PUSH word ptr [BP + -0x4]
1000:0df4  ff76fa           PUSH word ptr [BP + -0x6]
1000:0df7  9a883a0010       CALLF 0x1000:3a88
1000:0dfc  83c408           ADD SP,0x8
1000:0dff  0bc0             OR AX,AX
1000:0e01  742e             JZ 0x1000:0e31
1000:0e03  b8990b           MOV AX,0xb99
1000:0e06  1e               PUSH DS
1000:0e07  50               PUSH AX
1000:0e08  ff76fc           PUSH word ptr [BP + -0x4]
1000:0e0b  ff76fa           PUSH word ptr [BP + -0x6]
1000:0e0e  9a883a0010       CALLF 0x1000:3a88
1000:0e13  83c408           ADD SP,0x8
1000:0e16  0bc0             OR AX,AX
1000:0e18  7417             JZ 0x1000:0e31
1000:0e1a  b89e0b           MOV AX,0xb9e
1000:0e1d  1e               PUSH DS
1000:0e1e  50               PUSH AX
1000:0e1f  ff76fc           PUSH word ptr [BP + -0x4]
1000:0e22  ff76fa           PUSH word ptr [BP + -0x6]
1000:0e25  9a883a0010       CALLF 0x1000:3a88
1000:0e2a  83c408           ADD SP,0x8
1000:0e2d  0bc0             OR AX,AX
1000:0e2f  7503             JNZ 0x1000:0e34
LAB_1000_0e31:
1000:0e31  83ce40           OR SI,0x40
LAB_1000_0e34:
1000:0e34  b103             MOV CL,0x3
1000:0e36  8bc6             MOV AX,SI
1000:0e38  25c001           AND AX,0x1c0
1000:0e3b  d3e8             SHR AX,CL
1000:0e3d  0bf0             OR SI,AX
1000:0e3f  8bc6             MOV AX,SI
1000:0e41  25c001           AND AX,0x1c0
1000:0e44  b106             MOV CL,0x6
1000:0e46  d3e8             SHR AX,CL
1000:0e48  0bf0             OR SI,AX
1000:0e4a  8bc6             MOV AX,SI
1000:0e4c  5e               POP SI
1000:0e4d  8be5             MOV SP,BP
1000:0e4f  5d               POP BP
1000:0e50  c3               RET

; ==== _stat ====
1000:0e52  45               INC BP
1000:0e53  55               PUSH BP
1000:0e54  8bec             MOV BP,SP
1000:0e56  1e               PUSH DS
1000:0e57  81ec3801         SUB SP,0x138
1000:0e5b  b8a30b           MOV AX,0xba3
1000:0e5e  1e               PUSH DS
1000:0e5f  50               PUSH AX
1000:0e60  ff7608           PUSH word ptr [BP + 0x8]
1000:0e63  ff7606           PUSH word ptr [BP + 0x6]
1000:0e66  9ace3a0010       CALLF 0x1000:3ace
1000:0e6b  83c408           ADD SP,0x8
1000:0e6e  0bd0             OR DX,AX
1000:0e70  740c             JZ 0x1000:0e7e
1000:0e72  c706fe0b0200     MOV word ptr [0xbfe],0x2
LAB_1000_0e78:
1000:0e78  b8ffff           MOV AX,0xffff
1000:0e7b  e97a01           JMP 0x1000:0ff8
LAB_1000_0e7e:
1000:0e7e  c45e06           LES BX,[BP + 0x6]
1000:0e81  26807f013a       CMP byte ptr ES:[BX + 0x1],0x3a
1000:0e86  7538             JNZ 0x1000:0ec0
1000:0e88  26803f00         CMP byte ptr ES:[BX],0x0
1000:0e8c  7410             JZ 0x1000:0e9e
1000:0e8e  26807f0200       CMP byte ptr ES:[BX + 0x2],0x0
1000:0e93  7509             JNZ 0x1000:0e9e
1000:0e95  c706fe0b0200     MOV word ptr [0xbfe],0x2
1000:0e9b  ebdb             JMP 0x1000:0e78
LAB_1000_0e9e:
1000:0e9e  268a07           MOV AL,byte ptr ES:[BX]
1000:0ea1  98               CBW
1000:0ea2  8bd8             MOV BX,AX
1000:0ea4  f687870a01       TEST byte ptr [BX + 0xa87],0x1
1000:0ea9  7405             JZ 0x1000:0eb0
1000:0eab  8d4720           LEA AX,[BX + 0x20]
1000:0eae  eb07             JMP 0x1000:0eb7
LAB_1000_0eb0:
1000:0eb0  8b5e06           MOV BX,word ptr [BP + 0x6]
1000:0eb3  268a07           MOV AL,byte ptr ES:[BX]
1000:0eb6  98               CBW
LAB_1000_0eb7:
1000:0eb7  8986c6fe         MOV word ptr [BP + 0xfec6],AX
1000:0ebb  2d6000           SUB AX,0x60
1000:0ebe  eb05             JMP 0x1000:0ec5
LAB_1000_0ec0:
1000:0ec0  9a980b0010       CALLF 0x1000:0b98
LAB_1000_0ec5:
1000:0ec5  8946d0           MOV word ptr [BP + -0x30],AX
1000:0ec8  8d46d2           LEA AX,[BP + -0x2e]
1000:0ecb  16               PUSH SS
1000:0ecc  50               PUSH AX
1000:0ecd  b81600           MOV AX,0x16
1000:0ed0  50               PUSH AX
1000:0ed1  ff7608           PUSH word ptr [BP + 0x8]
1000:0ed4  ff7606           PUSH word ptr [BP + 0x6]
1000:0ed7  9a7a100010       CALLF 0x1000:107a
1000:0edc  83c40a           ADD SP,0xa
1000:0edf  0bc0             OR AX,AX
1000:0ee1  7475             JZ 0x1000:0f58
1000:0ee3  b8a60b           MOV AX,0xba6
1000:0ee6  1e               PUSH DS
1000:0ee7  50               PUSH AX
1000:0ee8  ff7608           PUSH word ptr [BP + 0x8]
1000:0eeb  ff7606           PUSH word ptr [BP + 0x6]
1000:0eee  9ace3a0010       CALLF 0x1000:3ace
1000:0ef3  83c408           ADD SP,0x8
1000:0ef6  0bd0             OR DX,AX
1000:0ef8  7440             JZ 0x1000:0f3a
1000:0efa  b80401           MOV AX,0x104
1000:0efd  50               PUSH AX
1000:0efe  ff7608           PUSH word ptr [BP + 0x8]
1000:0f01  ff7606           PUSH word ptr [BP + 0x6]
1000:0f04  8d86c8fe         LEA AX,[BP + 0xfec8]
1000:0f08  16               PUSH SS
1000:0f09  50               PUSH AX
1000:0f0a  9a5e3b0010       CALLF 0x1000:3b5e
1000:0f0f  83c40a           ADD SP,0xa
1000:0f12  8946cc           MOV word ptr [BP + -0x34],AX
1000:0f15  8956ce           MOV word ptr [BP + -0x32],DX
1000:0f18  0bd0             OR DX,AX
1000:0f1a  741e             JZ 0x1000:0f3a
1000:0f1c  ff76ce           PUSH word ptr [BP + -0x32]
1000:0f1f  50               PUSH AX
1000:0f20  9a2e380010       CALLF 0x1000:382e
1000:0f25  83c404           ADD SP,0x4
1000:0f28  3d0300           CMP AX,0x3
1000:0f2b  750d             JNZ 0x1000:0f3a
1000:0f2d  ff76d0           PUSH word ptr [BP + -0x30]
1000:0f30  e8cd00           CALL 0x1000:1000
1000:0f33  83c402           ADD SP,0x2
1000:0f36  0bc0             OR AX,AX
1000:0f38  750a             JNZ 0x1000:0f44
LAB_1000_0f3a:
1000:0f3a  c706fe0b0200     MOV word ptr [0xbfe],0x2
1000:0f40  e935ff           JMP 0x1000:0e78
LAB_1000_0f44:
1000:0f44  c646e710         MOV byte ptr [BP + -0x19],0x10
1000:0f48  2bc0             SUB AX,AX
1000:0f4a  8946ee           MOV word ptr [BP + -0x12],AX
1000:0f4d  8946ec           MOV word ptr [BP + -0x14],AX
1000:0f50  c746ea2100       MOV word ptr [BP + -0x16],0x21
1000:0f55  8946e8           MOV word ptr [BP + -0x18],AX
LAB_1000_0f58:
1000:0f58  c45e0a           LES BX,[BP + 0xa]
1000:0f5b  33c0             XOR AX,AX
1000:0f5d  26894702         MOV word ptr ES:[BX + 0x2],AX
1000:0f61  2689470a         MOV word ptr ES:[BX + 0xa],AX
1000:0f65  26894708         MOV word ptr ES:[BX + 0x8],AX
1000:0f69  8b4ed0           MOV CX,word ptr [BP + -0x30]
1000:0f6c  49               DEC CX
1000:0f6d  26890f           MOV word ptr ES:[BX],CX
1000:0f70  26894f0c         MOV word ptr ES:[BX + 0xc],CX
1000:0f74  ff7608           PUSH word ptr [BP + 0x8]
1000:0f77  ff7606           PUSH word ptr [BP + 0x6]
1000:0f7a  8a46e7           MOV AL,byte ptr [BP + -0x19]
1000:0f7d  98               CBW
1000:0f7e  50               PUSH AX
1000:0f7f  e8ecfd           CALL 0x1000:0d6e
1000:0f82  83c406           ADD SP,0x6
1000:0f85  c45e0a           LES BX,[BP + 0xa]
1000:0f88  26894704         MOV word ptr ES:[BX + 0x4],AX
1000:0f8c  26c747060100     MOV word ptr ES:[BX + 0x6],0x1
1000:0f92  8b46ec           MOV AX,word ptr [BP + -0x14]
1000:0f95  8b56ee           MOV DX,word ptr [BP + -0x12]
1000:0f98  2689470e         MOV word ptr ES:[BX + 0xe],AX
1000:0f9c  26895710         MOV word ptr ES:[BX + 0x10],DX
1000:0fa0  8a46e8           MOV AL,byte ptr [BP + -0x18]
1000:0fa3  251f00           AND AX,0x1f
1000:0fa6  03c0             ADD AX,AX
1000:0fa8  50               PUSH AX
1000:0fa9  b105             MOV CL,0x5
1000:0fab  8b46e8           MOV AX,word ptr [BP + -0x18]
1000:0fae  25e007           AND AX,0x7e0
1000:0fb1  d3e8             SHR AX,CL
1000:0fb3  50               PUSH AX
1000:0fb4  b10b             MOV CL,0xb
1000:0fb6  8b46e8           MOV AX,word ptr [BP + -0x18]
1000:0fb9  d3e8             SHR AX,CL
1000:0fbb  50               PUSH AX
1000:0fbc  8a46ea           MOV AL,byte ptr [BP + -0x16]
1000:0fbf  251f00           AND AX,0x1f
1000:0fc2  50               PUSH AX
1000:0fc3  8b46ea           MOV AX,word ptr [BP + -0x16]
1000:0fc6  25e001           AND AX,0x1e0
1000:0fc9  b105             MOV CL,0x5
1000:0fcb  d3e8             SHR AX,CL
1000:0fcd  50               PUSH AX
1000:0fce  b109             MOV CL,0x9
1000:0fd0  8b46ea           MOV AX,word ptr [BP + -0x16]
1000:0fd3  d3e8             SHR AX,CL
1000:0fd5  50               PUSH AX
1000:0fd6  9a8a390010       CALLF 0x1000:398a
1000:0fdb  c45e0a           LES BX,[BP + 0xa]
1000:0fde  2689471a         MOV word ptr ES:[BX + 0x1a],AX
1000:0fe2  2689571c         MOV word ptr ES:[BX + 0x1c],DX
1000:0fe6  26894716         MOV word ptr ES:[BX + 0x16],AX
1000:0fea  26895718         MOV word ptr ES:[BX + 0x18],DX
1000:0fee  26894712         MOV word ptr ES:[BX + 0x12],AX
1000:0ff2  26895714         MOV word ptr ES:[BX + 0x14],DX
1000:0ff6  33c0             XOR AX,AX
LAB_1000_0ff8:
1000:0ff8  8d66fe           LEA SP,[BP + -0x2]
1000:0ffb  1f               POP DS
1000:0ffc  5d               POP BP
1000:0ffd  4d               DEC BP
1000:0ffe  cb               RETF

; ==== _dos_drivevalid ====
1000:1000  55               PUSH BP
1000:1001  8bec             MOV BP,SP
1000:1003  83ec24           SUB SP,0x24
1000:1006  c646f31c         MOV byte ptr [BP + -0xd],0x1c
1000:100a  8a4604           MOV AL,byte ptr [BP + 0x4]
1000:100d  8846f8           MOV byte ptr [BP + -0x8],AL
1000:1010  33c0             XOR AX,AX
1000:1012  8946dc           MOV word ptr [BP + -0x24],AX
1000:1015  8946e2           MOV word ptr [BP + -0x1e],AX
1000:1018  8d46dc           LEA AX,[BP + -0x24]
1000:101b  16               PUSH SS
1000:101c  50               PUSH AX
1000:101d  8d46e4           LEA AX,[BP + -0x1c]
1000:1020  16               PUSH SS
1000:1021  50               PUSH AX
1000:1022  8d46f2           LEA AX,[BP + -0xe]
1000:1025  16               PUSH SS
1000:1026  50               PUSH AX
1000:1027  9a0c390010       CALLF 0x1000:390c
1000:102c  83c40c           ADD SP,0xc
1000:102f  2ae4             SUB AH,AH
1000:1031  3dff00           CMP AX,0xff
1000:1034  7406             JZ 0x1000:103c
1000:1036  b80100           MOV AX,0x1
1000:1039  eb03             JMP 0x1000:103e
LAB_1000_103c:
1000:103c  33c0             XOR AX,AX
LAB_1000_103e:
1000:103e  8be5             MOV SP,BP
1000:1040  5d               POP BP
1000:1041  c3               RET

; ==== _unlink ====
1000:1042  8cd8             MOV AX,DS
1000:1044  90               NOP
1000:1045  45               INC BP
1000:1046  55               PUSH BP
1000:1047  8bec             MOV BP,SP
1000:1049  1e               PUSH DS
1000:104a  8ed8             MOV DS,AX
1000:104c  1e               PUSH DS
1000:104d  c55606           LDS DX,[BP + 0x6]
1000:1050  b441             MOV AH,0x41
1000:1052  2ef70622050100   TEST word ptr CS:[0x522],0x1
1000:1059  7407             JZ 0x1000:1062
1000:105b  9a6000f012       CALLF 0x12f0:0060
1000:1060  eb02             JMP 0x1000:1064
LAB_1000_1062:
1000:1062  cd21             INT 0x21
LAB_1000_1064:
1000:1064  1f               POP DS
1000:1065  e9fe1d           JMP 0x1000:2e66

; ==== FUN_1000_1068 ====
1000:1068  8cd8             MOV AX,DS
1000:106a  90               NOP
1000:106b  45               INC BP
1000:106c  55               PUSH BP
1000:106d  8bec             MOV BP,SP
1000:106f  1e               PUSH DS
1000:1070  8ed8             MOV DS,AX
1000:1072  1e               PUSH DS
1000:1073  b04f             MOV AL,0x4f
1000:1075  c55606           LDS DX,[BP + 0x6]
1000:1078  eb10             JMP 0x1000:108a

; ==== _dos_findfirst ====
1000:107a  8cd8             MOV AX,DS
1000:107c  90               NOP
1000:107d  45               INC BP
1000:107e  55               PUSH BP
1000:107f  8bec             MOV BP,SP
1000:1081  1e               PUSH DS
1000:1082  8ed8             MOV DS,AX
1000:1084  1e               PUSH DS
1000:1085  b04e             MOV AL,0x4e
1000:1087  c5560c           LDS DX,[BP + 0xc]
LAB_1000_108a:
1000:108a  b42f             MOV AH,0x2f
1000:108c  2ef70622050100   TEST word ptr CS:[0x522],0x1
1000:1093  7407             JZ 0x1000:109c
1000:1095  9a6000f012       CALLF 0x12f0:0060
1000:109a  eb02             JMP 0x1000:109e
LAB_1000_109c:
1000:109c  cd21             INT 0x21
LAB_1000_109e:
1000:109e  b41a             MOV AH,0x1a
1000:10a0  2ef70622050100   TEST word ptr CS:[0x522],0x1
1000:10a7  7407             JZ 0x1000:10b0
1000:10a9  9a6000f012       CALLF 0x12f0:0060
1000:10ae  eb02             JMP 0x1000:10b2
LAB_1000_10b0:
1000:10b0  cd21             INT 0x21
LAB_1000_10b2:
1000:10b2  3c4e             CMP AL,0x4e
1000:10b4  7506             JNZ 0x1000:10bc
1000:10b6  c55606           LDS DX,[BP + 0x6]
1000:10b9  8b4e0a           MOV CX,word ptr [BP + 0xa]
LAB_1000_10bc:
1000:10bc  8ae0             MOV AH,AL
1000:10be  2ef70622050100   TEST word ptr CS:[0x522],0x1
1000:10c5  7407             JZ 0x1000:10ce
1000:10c7  9a6000f012       CALLF 0x12f0:0060
1000:10cc  eb02             JMP 0x1000:10d0
LAB_1000_10ce:
1000:10ce  cd21             INT 0x21
LAB_1000_10d0:
1000:10d0  50               PUSH AX
1000:10d1  9f               LAHF
1000:10d2  50               PUSH AX
1000:10d3  8cc2             MOV DX,ES
1000:10d5  8eda             MOV DS,DX
1000:10d7  8bd3             MOV DX,BX
1000:10d9  b41a             MOV AH,0x1a
1000:10db  2ef70622050100   TEST word ptr CS:[0x522],0x1
1000:10e2  7407             JZ 0x1000:10eb
1000:10e4  9a6000f012       CALLF 0x12f0:0060
1000:10e9  eb02             JMP 0x1000:10ed
LAB_1000_10eb:
1000:10eb  cd21             INT 0x21
LAB_1000_10ed:
1000:10ed  58               POP AX
1000:10ee  9e               SAHF
1000:10ef  58               POP AX
1000:10f0  1f               POP DS
1000:10f1  e97f1d           JMP 0x1000:2e73

; ==== __aFlmul ====
1000:118e  55               PUSH BP
1000:118f  8bec             MOV BP,SP
1000:1191  8b4608           MOV AX,word ptr [BP + 0x8]
1000:1194  8b4e0c           MOV CX,word ptr [BP + 0xc]
1000:1197  0bc8             OR CX,AX
1000:1199  8b4e0a           MOV CX,word ptr [BP + 0xa]
1000:119c  7509             JNZ 0x1000:11a7
1000:119e  8b4606           MOV AX,word ptr [BP + 0x6]
1000:11a1  f7e1             MUL CX
1000:11a3  5d               POP BP
1000:11a4  ca0800           RETF 0x8
LAB_1000_11a7:
1000:11a7  53               PUSH BX
1000:11a8  f7e1             MUL CX
1000:11aa  8bd8             MOV BX,AX
1000:11ac  8b4606           MOV AX,word ptr [BP + 0x6]
1000:11af  f7660c           MUL word ptr [BP + 0xc]
1000:11b2  03d8             ADD BX,AX
1000:11b4  8b4606           MOV AX,word ptr [BP + 0x6]
1000:11b7  f7e1             MUL CX
1000:11b9  03d3             ADD DX,BX
1000:11bb  5b               POP BX
1000:11bc  5d               POP BP
1000:11bd  ca0800           RETF 0x8

; ==== __aFuldiv ====
1000:11c0  55               PUSH BP
1000:11c1  8bec             MOV BP,SP
1000:11c3  53               PUSH BX
1000:11c4  56               PUSH SI
1000:11c5  8b460c           MOV AX,word ptr [BP + 0xc]
1000:11c8  0bc0             OR AX,AX
1000:11ca  7515             JNZ 0x1000:11e1
1000:11cc  8b4e0a           MOV CX,word ptr [BP + 0xa]
1000:11cf  8b4608           MOV AX,word ptr [BP + 0x8]
1000:11d2  33d2             XOR DX,DX
1000:11d4  f7f1             DIV CX
1000:11d6  8bd8             MOV BX,AX
1000:11d8  8b4606           MOV AX,word ptr [BP + 0x6]
1000:11db  f7f1             DIV CX
1000:11dd  8bd3             MOV DX,BX
1000:11df  eb38             JMP 0x1000:1219
LAB_1000_11e1:
1000:11e1  8bc8             MOV CX,AX
1000:11e3  8b5e0a           MOV BX,word ptr [BP + 0xa]
1000:11e6  8b5608           MOV DX,word ptr [BP + 0x8]
1000:11e9  8b4606           MOV AX,word ptr [BP + 0x6]
LAB_1000_11ec:
1000:11ec  d1e9             SHR CX,0x1
1000:11ee  d1db             RCR BX,0x1
1000:11f0  d1ea             SHR DX,0x1
1000:11f2  d1d8             RCR AX,0x1
1000:11f4  0bc9             OR CX,CX
1000:11f6  75f4             JNZ 0x1000:11ec
1000:11f8  f7f3             DIV BX
1000:11fa  8bf0             MOV SI,AX
1000:11fc  f7660c           MUL word ptr [BP + 0xc]
1000:11ff  91               XCHG AX,CX
1000:1200  8b460a           MOV AX,word ptr [BP + 0xa]
1000:1203  f7e6             MUL SI
1000:1205  03d1             ADD DX,CX
1000:1207  720c             JC 0x1000:1215
1000:1209  3b5608           CMP DX,word ptr [BP + 0x8]
1000:120c  7707             JA 0x1000:1215
1000:120e  7206             JC 0x1000:1216
1000:1210  3b4606           CMP AX,word ptr [BP + 0x6]
1000:1213  7601             JBE 0x1000:1216
LAB_1000_1215:
1000:1215  4e               DEC SI
LAB_1000_1216:
1000:1216  33d2             XOR DX,DX
1000:1218  96               XCHG AX,SI
LAB_1000_1219:
1000:1219  5e               POP SI
1000:121a  5b               POP BX
1000:121b  5d               POP BP
1000:121c  ca0800           RETF 0x8

; ==== lib_crt_1000_1220 ====
1000:1220  55               PUSH BP
1000:1221  8bec             MOV BP,SP
1000:1223  57               PUSH DI
1000:1224  c47e06           LES DI,[BP + 0x6]
1000:1227  8bdf             MOV BX,DI
1000:1229  33c0             XOR AX,AX
1000:122b  b9ffff           MOV CX,0xffff
1000:122e  f2ae             SCASB.REPNE ES:DI
1000:1230  f7d1             NOT CX
1000:1232  8a460a           MOV AL,byte ptr [BP + 0xa]
1000:1235  8bfb             MOV DI,BX
1000:1237  f2ae             SCASB.REPNE ES:DI
1000:1239  740d             JZ 0x1000:1248
1000:123b  0ac0             OR AL,AL
1000:123d  7503             JNZ 0x1000:1242
1000:123f  47               INC DI
1000:1240  eb06             JMP 0x1000:1248
LAB_1000_1242:
1000:1242  33c0             XOR AX,AX
1000:1244  33d2             XOR DX,DX
1000:1246  eb05             JMP 0x1000:124d
LAB_1000_1248:
1000:1248  8d45ff           LEA AX,[DI + -0x1]
1000:124b  8cc2             MOV DX,ES
LAB_1000_124d:
1000:124d  5f               POP DI
1000:124e  8be5             MOV SP,BP
1000:1250  5d               POP BP
1000:1251  cb               RETF

; ==== _fstricmp ====
1000:1252  55               PUSH BP
1000:1253  8bec             MOV BP,SP
1000:1255  8bd6             MOV DX,SI
1000:1257  1e               PUSH DS
1000:1258  c5760a           LDS SI,[BP + 0xa]
1000:125b  c45e06           LES BX,[BP + 0x6]
1000:125e  b0ff             MOV AL,0xff
LAB_1000_1260:
1000:1260  0ac0             OR AL,AL
1000:1262  742d             JZ 0x1000:1291
1000:1264  ac               LODSB SI
1000:1265  268a27           MOV AH,byte ptr ES:[BX]
1000:1268  43               INC BX
1000:1269  3ae0             CMP AH,AL
1000:126b  74f3             JZ 0x1000:1260
1000:126d  2c41             SUB AL,0x41
1000:126f  3c1a             CMP AL,0x1a
1000:1271  1ac9             SBB CL,CL
1000:1273  80e120           AND CL,0x20
1000:1276  02c1             ADD AL,CL
1000:1278  0441             ADD AL,0x41
1000:127a  86e0             XCHG AL,AH
1000:127c  2c41             SUB AL,0x41
1000:127e  3c1a             CMP AL,0x1a
1000:1280  1ac9             SBB CL,CL
1000:1282  80e120           AND CL,0x20
1000:1285  02c1             ADD AL,CL
1000:1287  0441             ADD AL,0x41
1000:1289  3ac4             CMP AL,AH
1000:128b  74d3             JZ 0x1000:1260
1000:128d  1ac0             SBB AL,AL
1000:128f  1cff             SBB AL,0xff
LAB_1000_1291:
1000:1291  98               CBW
1000:1292  1f               POP DS
1000:1293  8bf2             MOV SI,DX
1000:1295  5d               POP BP
1000:1296  cb               RETF

; ==== _fstrncmp ====
1000:1298  55               PUSH BP
1000:1299  8bec             MOV BP,SP
1000:129b  57               PUSH DI
1000:129c  56               PUSH SI
1000:129d  1e               PUSH DS
1000:129e  8b4e0e           MOV CX,word ptr [BP + 0xe]
1000:12a1  e327             JCXZ 0x1000:12ca
1000:12a3  8bd9             MOV BX,CX
1000:12a5  c47e06           LES DI,[BP + 0x6]
1000:12a8  8bf7             MOV SI,DI
1000:12aa  33c0             XOR AX,AX
1000:12ac  f2ae             SCASB.REPNE ES:DI
1000:12ae  f7d9             NEG CX
1000:12b0  03cb             ADD CX,BX
1000:12b2  8bfe             MOV DI,SI
1000:12b4  c5760a           LDS SI,[BP + 0xa]
1000:12b7  f3a6             CMPSB.REPE ES:DI,SI
1000:12b9  8a44ff           MOV AL,byte ptr [SI + -0x1]
1000:12bc  33c9             XOR CX,CX
1000:12be  263a45ff         CMP AL,byte ptr ES:[DI + -0x1]
1000:12c2  7704             JA 0x1000:12c8
1000:12c4  7404             JZ 0x1000:12ca
1000:12c6  49               DEC CX
1000:12c7  49               DEC CX
LAB_1000_12c8:
1000:12c8  f7d1             NOT CX
LAB_1000_12ca:
1000:12ca  8bc1             MOV AX,CX
1000:12cc  1f               POP DS
1000:12cd  5e               POP SI
1000:12ce  5f               POP DI
1000:12cf  8be5             MOV SP,BP
1000:12d1  5d               POP BP
1000:12d2  cb               RETF

; ==== FUN_1000_12d4 ====
1000:12d4  55               PUSH BP
1000:12d5  8bec             MOV BP,SP
1000:12d7  57               PUSH DI
1000:12d8  56               PUSH SI
1000:12d9  1e               PUSH DS
1000:12da  c47e06           LES DI,[BP + 0x6]
1000:12dd  c5760a           LDS SI,[BP + 0xa]
1000:12e0  8bdf             MOV BX,DI
1000:12e2  8b4e0e           MOV CX,word ptr [BP + 0xe]
1000:12e5  e30c             JCXZ 0x1000:12f3
LAB_1000_12e7:
1000:12e7  ac               LODSB SI
1000:12e8  0ac0             OR AL,AL
1000:12ea  7403             JZ 0x1000:12ef
1000:12ec  aa               STOSB ES:DI
1000:12ed  e2f8             LOOP 0x1000:12e7
LAB_1000_12ef:
1000:12ef  32c0             XOR AL,AL
1000:12f1  f3aa             STOSB.REP ES:DI
LAB_1000_12f3:
1000:12f3  8bc3             MOV AX,BX
1000:12f5  8cc2             MOV DX,ES
1000:12f7  1f               POP DS
1000:12f8  5e               POP SI
1000:12f9  5f               POP DI
1000:12fa  8be5             MOV SP,BP
1000:12fc  5d               POP BP
1000:12fd  cb               RETF

; ==== _fstrrchr ====
1000:12fe  55               PUSH BP
1000:12ff  8bec             MOV BP,SP
1000:1301  57               PUSH DI
1000:1302  c47e06           LES DI,[BP + 0x6]
1000:1305  33c0             XOR AX,AX
1000:1307  b9ffff           MOV CX,0xffff
1000:130a  f2ae             SCASB.REPNE ES:DI
1000:130c  f7d1             NOT CX
1000:130e  4f               DEC DI
1000:130f  0a460a           OR AL,byte ptr [BP + 0xa]
1000:1312  7508             JNZ 0x1000:131c
1000:1314  263a05           CMP AL,byte ptr ES:[DI]
1000:1317  750e             JNZ 0x1000:1327
1000:1319  4f               DEC DI
1000:131a  eb0b             JMP 0x1000:1327
LAB_1000_131c:
1000:131c  fd               STD
1000:131d  f2ae             SCASB.REPNE ES:DI
1000:131f  7406             JZ 0x1000:1327
1000:1321  33c0             XOR AX,AX
1000:1323  8bd0             MOV DX,AX
1000:1325  eb05             JMP 0x1000:132c
LAB_1000_1327:
1000:1327  8d4501           LEA AX,[DI + 0x1]
1000:132a  8cc2             MOV DX,ES
LAB_1000_132c:
1000:132c  fc               CLD
1000:132d  5f               POP DI
1000:132e  8be5             MOV SP,BP
1000:1330  5d               POP BP
1000:1331  cb               RETF

; ==== _fstrnicmp ====
1000:1332  55               PUSH BP
1000:1333  8bec             MOV BP,SP
1000:1335  57               PUSH DI
1000:1336  56               PUSH SI
1000:1337  1e               PUSH DS
1000:1338  c57606           LDS SI,[BP + 0x6]
1000:133b  c47e0a           LES DI,[BP + 0xa]
1000:133e  8b4e0e           MOV CX,word ptr [BP + 0xe]
1000:1341  e33e             JCXZ 0x1000:1381
1000:1343  b741             MOV BH,0x41
1000:1345  b35a             MOV BL,0x5a
1000:1347  b620             MOV DH,0x20
LAB_1000_1349:
1000:1349  8a24             MOV AH,byte ptr [SI]
1000:134b  268a05           MOV AL,byte ptr ES:[DI]
1000:134e  0ae4             OR AH,AH
1000:1350  7420             JZ 0x1000:1372
1000:1352  0ac0             OR AL,AL
1000:1354  741c             JZ 0x1000:1372
1000:1356  46               INC SI
1000:1357  47               INC DI
1000:1358  3ae7             CMP AH,BH
1000:135a  7206             JC 0x1000:1362
1000:135c  3ae3             CMP AH,BL
1000:135e  7702             JA 0x1000:1362
1000:1360  02e6             ADD AH,DH
LAB_1000_1362:
1000:1362  3ac7             CMP AL,BH
1000:1364  7206             JC 0x1000:136c
1000:1366  3ac3             CMP AL,BL
1000:1368  7702             JA 0x1000:136c
1000:136a  02c6             ADD AL,DH
LAB_1000_136c:
1000:136c  3ae0             CMP AH,AL
1000:136e  7508             JNZ 0x1000:1378
1000:1370  e2d7             LOOP 0x1000:1349
LAB_1000_1372:
1000:1372  33c9             XOR CX,CX
1000:1374  3ae0             CMP AH,AL
1000:1376  7409             JZ 0x1000:1381
LAB_1000_1378:
1000:1378  b90000           MOV CX,0x0
1000:137b  7202             JC 0x1000:137f
1000:137d  49               DEC CX
1000:137e  49               DEC CX
LAB_1000_137f:
1000:137f  f7d1             NOT CX
LAB_1000_1381:
1000:1381  8bc1             MOV AX,CX
1000:1383  1f               POP DS
1000:1384  5e               POP SI
1000:1385  5f               POP DI
1000:1386  8be5             MOV SP,BP
1000:1388  5d               POP BP
1000:1389  cb               RETF

; ==== __vec_ctor ====
1000:138a  55               PUSH BP
1000:138b  8bec             MOV BP,SP
1000:138d  57               PUSH DI
1000:138e  56               PUSH SI
1000:138f  8b760a           MOV SI,word ptr [BP + 0xa]
1000:1392  8b7e0e           MOV DI,word ptr [BP + 0xe]
1000:1395  8b460c           MOV AX,word ptr [BP + 0xc]
1000:1398  f7e6             MUL SI
1000:139a  03f8             ADD DI,AX
1000:139c  eb0a             JMP 0x1000:13a8
LAB_1000_139e:
1000:139e  2b7e0c           SUB DI,word ptr [BP + 0xc]
1000:13a1  ff7610           PUSH word ptr [BP + 0x10]
1000:13a4  57               PUSH DI
1000:13a5  ff5e06           CALLF [BP + 0x6]
LAB_1000_13a8:
1000:13a8  4e               DEC SI
1000:13a9  79f3             JNS 0x1000:139e
1000:13ab  5e               POP SI
1000:13ac  5f               POP DI
1000:13ad  8be5             MOV SP,BP
1000:13af  5d               POP BP
1000:13b0  ca0c00           RETF 0xc

; ==== crt_fp_thunk_a ====
1000:13d0  ba6e0d           MOV DX,0xd6e
LAB_1000_13d3:
1000:13d3  e9e432           JMP 0x1000:46ba

; ==== crt_fp_thunk_b ====
1000:13db  ba860d           MOV DX,0xd86
1000:13de  ebf3             JMP 0x1000:13d3

; ==== _ftol ====
1000:13e0  8cd8             MOV AX,DS
1000:13e2  90               NOP
1000:13e3  45               INC BP
1000:13e4  55               PUSH BP
1000:13e5  8bec             MOV BP,SP
1000:13e7  1e               PUSH DS
1000:13e8  8ed8             MOV DS,AX
1000:13ea  83ec0c           SUB SP,0xc
1000:13ed  53               PUSH BX
1000:13ee  51               PUSH CX
1000:13ef  56               PUSH SI
1000:13f0  57               PUSH DI
1000:13f1  9bd97efc         FSTCW word ptr [BP + -0x4]
1000:13f5  90               NOP
1000:13f6  9b               WAIT
1000:13f7  8b46fc           MOV AX,word ptr [BP + -0x4]
1000:13fa  80cc0c           OR AH,0xc
1000:13fd  8946fa           MOV word ptr [BP + -0x6],AX
1000:1400  9b               WAIT
1000:1401  d96efa           FLDCW word ptr [BP + -0x6]
1000:1404  9b               WAIT
1000:1405  df7ef2           FISTP qword ptr [BP + -0xe]
1000:1408  9b               WAIT
1000:1409  d96efc           FLDCW word ptr [BP + -0x4]
1000:140c  8b46f2           MOV AX,word ptr [BP + -0xe]
1000:140f  8b56f4           MOV DX,word ptr [BP + -0xc]
1000:1412  5f               POP DI
1000:1413  5e               POP SI
1000:1414  59               POP CX
1000:1415  5b               POP BX
1000:1416  8d66fe           LEA SP,[BP + -0x2]
1000:1419  1f               POP DS
1000:141a  5d               POP BP
1000:141b  4d               DEC BP
1000:141c  cb               RETF

; ==== ios_ctor ====
1000:1432  55               PUSH BP
1000:1433  8bec             MOV BP,SP
1000:1435  c45e06           LES BX,[BP + 0x6]
1000:1438  26c707181a       MOV word ptr ES:[BX],0x1a18
1000:143d  26c747022010     MOV word ptr ES:[BX + 0x2],0x1020
1000:1443  2bc0             SUB AX,AX
1000:1445  26894706         MOV word ptr ES:[BX + 0x6],AX
1000:1449  26894704         MOV word ptr ES:[BX + 0x4],AX
1000:144d  26c747080400     MOV word ptr ES:[BX + 0x8],0x4
1000:1453  26894716         MOV word ptr ES:[BX + 0x16],AX
1000:1457  26894714         MOV word ptr ES:[BX + 0x14],AX
1000:145b  2689471a         MOV word ptr ES:[BX + 0x1a],AX
1000:145f  26894718         MOV word ptr ES:[BX + 0x18],AX
1000:1463  26c7471c0600     MOV word ptr ES:[BX + 0x1c],0x6
1000:1469  26c6472020       MOV byte ptr ES:[BX + 0x20],0x20
1000:146e  2689470a         MOV word ptr ES:[BX + 0xa],AX
1000:1472  2689470c         MOV word ptr ES:[BX + 0xc],AX
1000:1476  2689471e         MOV word ptr ES:[BX + 0x1e],AX
1000:147a  26894712         MOV word ptr ES:[BX + 0x12],AX
1000:147e  8bc3             MOV AX,BX
1000:1480  8cc2             MOV DX,ES
1000:1482  5d               POP BP
1000:1483  ca0400           RETF 0x4

; ==== ios_ctor_streambuf ====
1000:1486  55               PUSH BP
1000:1487  8bec             MOV BP,SP
1000:1489  c45e06           LES BX,[BP + 0x6]
1000:148c  26c707181a       MOV word ptr ES:[BX],0x1a18
1000:1491  26c747022010     MOV word ptr ES:[BX + 0x2],0x1020
1000:1497  8b460a           MOV AX,word ptr [BP + 0xa]
1000:149a  8b560c           MOV DX,word ptr [BP + 0xc]
1000:149d  26894704         MOV word ptr ES:[BX + 0x4],AX
1000:14a1  26895706         MOV word ptr ES:[BX + 0x6],DX
1000:14a5  0bd0             OR DX,AX
1000:14a7  7405             JZ 0x1000:14ae
1000:14a9  33c0             XOR AX,AX
1000:14ab  eb04             JMP 0x1000:14b1
LAB_1000_14ae:
1000:14ae  b80400           MOV AX,0x4
LAB_1000_14b1:
1000:14b1  26894708         MOV word ptr ES:[BX + 0x8],AX
1000:14b5  2bc0             SUB AX,AX
1000:14b7  26894716         MOV word ptr ES:[BX + 0x16],AX
1000:14bb  26894714         MOV word ptr ES:[BX + 0x14],AX
1000:14bf  2689471a         MOV word ptr ES:[BX + 0x1a],AX
1000:14c3  26894718         MOV word ptr ES:[BX + 0x18],AX
1000:14c7  26c7471c0600     MOV word ptr ES:[BX + 0x1c],0x6
1000:14cd  26c6472020       MOV byte ptr ES:[BX + 0x20],0x20
1000:14d2  2689470a         MOV word ptr ES:[BX + 0xa],AX
1000:14d6  2689470c         MOV word ptr ES:[BX + 0xc],AX
1000:14da  2689471e         MOV word ptr ES:[BX + 0x1e],AX
1000:14de  26894712         MOV word ptr ES:[BX + 0x12],AX
1000:14e2  8bc3             MOV AX,BX
1000:14e4  8cc2             MOV DX,ES
1000:14e6  5d               POP BP
1000:14e7  ca0800           RETF 0x8

; ==== ios_ctor_copy ====
1000:14ea  55               PUSH BP
1000:14eb  8bec             MOV BP,SP
1000:14ed  c45e06           LES BX,[BP + 0x6]
1000:14f0  26c707181a       MOV word ptr ES:[BX],0x1a18
1000:14f5  26c747022010     MOV word ptr ES:[BX + 0x2],0x1020
1000:14fb  2bc0             SUB AX,AX
1000:14fd  26894706         MOV word ptr ES:[BX + 0x6],AX
1000:1501  26894704         MOV word ptr ES:[BX + 0x4],AX
1000:1505  26894712         MOV word ptr ES:[BX + 0x12],AX
1000:1509  ff760c           PUSH word ptr [BP + 0xc]
1000:150c  ff760a           PUSH word ptr [BP + 0xa]
1000:150f  06               PUSH ES
1000:1510  53               PUSH BX
1000:1511  9a02160010       CALLF 0x1000:1602
1000:1516  8b4606           MOV AX,word ptr [BP + 0x6]
1000:1519  8b5608           MOV DX,word ptr [BP + 0x8]
1000:151c  8be5             MOV SP,BP
1000:151e  5d               POP BP
1000:151f  ca0800           RETF 0x8

; ==== ios_dtor ====
1000:1522  55               PUSH BP
1000:1523  8bec             MOV BP,SP
1000:1525  83ec0c           SUB SP,0xc
1000:1528  56               PUSH SI
1000:1529  c45e06           LES BX,[BP + 0x6]
1000:152c  26c707181a       MOV word ptr ES:[BX],0x1a18
1000:1531  26c747022010     MOV word ptr ES:[BX + 0x2],0x1020
1000:1537  26837f1200       CMP word ptr ES:[BX + 0x12],0x0
1000:153c  7438             JZ 0x1000:1576
1000:153e  268b4704         MOV AX,word ptr ES:[BX + 0x4]
1000:1542  268b5706         MOV DX,word ptr ES:[BX + 0x6]
1000:1546  8946fc           MOV word ptr [BP + -0x4],AX
1000:1549  8956fe           MOV word ptr [BP + -0x2],DX
1000:154c  8946f8           MOV word ptr [BP + -0x8],AX
1000:154f  8956fa           MOV word ptr [BP + -0x6],DX
1000:1552  8bda             MOV BX,DX
1000:1554  0bd0             OR DX,AX
1000:1556  741e             JZ 0x1000:1576
1000:1558  8946f4           MOV word ptr [BP + -0xc],AX
1000:155b  895ef6           MOV word ptr [BP + -0xa],BX
1000:155e  8bd0             MOV DX,AX
1000:1560  8bf3             MOV SI,BX
1000:1562  0bd8             OR BX,AX
1000:1564  7410             JZ 0x1000:1576
1000:1566  b80100           MOV AX,0x1
1000:1569  50               PUSH AX
1000:156a  56               PUSH SI
1000:156b  52               PUSH DX
1000:156c  8ec6             MOV ES,SI
1000:156e  8bda             MOV BX,DX
1000:1570  26c41f           LES BX,ES:[BX]
1000:1573  26ff1f           CALLF [BX]
LAB_1000_1576:
1000:1576  c45e06           LES BX,[BP + 0x6]
1000:1579  2bc0             SUB AX,AX
1000:157b  26894706         MOV word ptr ES:[BX + 0x6],AX
1000:157f  26894704         MOV word ptr ES:[BX + 0x4],AX
1000:1583  26c747080400     MOV word ptr ES:[BX + 0x8],0x4
1000:1589  5e               POP SI
1000:158a  8be5             MOV SP,BP
1000:158c  5d               POP BP
1000:158d  ca0400           RETF 0x4

; ==== ios_init ====
1000:1590  55               PUSH BP
1000:1591  8bec             MOV BP,SP
1000:1593  83ec0e           SUB SP,0xe
1000:1596  56               PUSH SI
1000:1597  c45e06           LES BX,[BP + 0x6]
1000:159a  26837f1200       CMP word ptr ES:[BX + 0x12],0x0
1000:159f  7438             JZ 0x1000:15d9
1000:15a1  268b4704         MOV AX,word ptr ES:[BX + 0x4]
1000:15a5  268b5706         MOV DX,word ptr ES:[BX + 0x6]
1000:15a9  8946f6           MOV word ptr [BP + -0xa],AX
1000:15ac  8956f8           MOV word ptr [BP + -0x8],DX
1000:15af  8946fa           MOV word ptr [BP + -0x6],AX
1000:15b2  8956fc           MOV word ptr [BP + -0x4],DX
1000:15b5  8bda             MOV BX,DX
1000:15b7  0bd0             OR DX,AX
1000:15b9  741e             JZ 0x1000:15d9
1000:15bb  8946f2           MOV word ptr [BP + -0xe],AX
1000:15be  895ef4           MOV word ptr [BP + -0xc],BX
1000:15c1  8bd0             MOV DX,AX
1000:15c3  8bf3             MOV SI,BX
1000:15c5  0bd8             OR BX,AX
1000:15c7  7410             JZ 0x1000:15d9
1000:15c9  b80100           MOV AX,0x1
1000:15cc  50               PUSH AX
1000:15cd  56               PUSH SI
1000:15ce  52               PUSH DX
1000:15cf  8ec6             MOV ES,SI
1000:15d1  8bda             MOV BX,DX
1000:15d3  26c41f           LES BX,ES:[BX]
1000:15d6  26ff1f           CALLF [BX]
LAB_1000_15d9:
1000:15d9  8b460a           MOV AX,word ptr [BP + 0xa]
1000:15dc  8b560c           MOV DX,word ptr [BP + 0xc]
1000:15df  c45e06           LES BX,[BP + 0x6]
1000:15e2  26894704         MOV word ptr ES:[BX + 0x4],AX
1000:15e6  26895706         MOV word ptr ES:[BX + 0x6],DX
1000:15ea  0bd0             OR DX,AX
1000:15ec  7408             JZ 0x1000:15f6
1000:15ee  26806708fb       AND byte ptr ES:[BX + 0x8],0xfb
1000:15f3  eb06             JMP 0x1000:15fb
LAB_1000_15f6:
1000:15f6  26804f0804       OR byte ptr ES:[BX + 0x8],0x4
LAB_1000_15fb:
1000:15fb  5e               POP SI
1000:15fc  8be5             MOV SP,BP
1000:15fe  5d               POP BP
1000:15ff  ca0800           RETF 0x8

; ==== ios_assign ====
1000:1602  55               PUSH BP
1000:1603  8bec             MOV BP,SP
1000:1605  83ec0c           SUB SP,0xc
1000:1608  c45e0a           LES BX,[BP + 0xa]
1000:160b  268b4714         MOV AX,word ptr ES:[BX + 0x14]
1000:160f  268b5716         MOV DX,word ptr ES:[BX + 0x16]
1000:1613  c45e06           LES BX,[BP + 0x6]
1000:1616  26894714         MOV word ptr ES:[BX + 0x14],AX
1000:161a  26895716         MOV word ptr ES:[BX + 0x16],DX
1000:161e  c45e0a           LES BX,[BP + 0xa]
1000:1621  268b4718         MOV AX,word ptr ES:[BX + 0x18]
1000:1625  268b571a         MOV DX,word ptr ES:[BX + 0x1a]
1000:1629  c45e06           LES BX,[BP + 0x6]
1000:162c  26894718         MOV word ptr ES:[BX + 0x18],AX
1000:1630  2689571a         MOV word ptr ES:[BX + 0x1a],DX
1000:1634  c45e0a           LES BX,[BP + 0xa]
1000:1637  268a471c         MOV AL,byte ptr ES:[BX + 0x1c]
1000:163b  98               CBW
1000:163c  c45e06           LES BX,[BP + 0x6]
1000:163f  2689471c         MOV word ptr ES:[BX + 0x1c],AX
1000:1643  c45e0a           LES BX,[BP + 0xa]
1000:1646  268a4720         MOV AL,byte ptr ES:[BX + 0x20]
1000:164a  c45e06           LES BX,[BP + 0x6]
1000:164d  26884720         MOV byte ptr ES:[BX + 0x20],AL
1000:1651  c45e0a           LES BX,[BP + 0xa]
1000:1654  268a471e         MOV AL,byte ptr ES:[BX + 0x1e]
1000:1658  98               CBW
1000:1659  c45e06           LES BX,[BP + 0x6]
1000:165c  2689471e         MOV word ptr ES:[BX + 0x1e],AX
1000:1660  c45e0a           LES BX,[BP + 0xa]
1000:1663  268b4708         MOV AX,word ptr ES:[BX + 0x8]
1000:1667  c45e06           LES BX,[BP + 0x6]
1000:166a  26894708         MOV word ptr ES:[BX + 0x8],AX
1000:166e  268b4706         MOV AX,word ptr ES:[BX + 0x6]
1000:1672  260b4704         OR AX,word ptr ES:[BX + 0x4]
1000:1676  7505             JNZ 0x1000:167d
1000:1678  26804f0804       OR byte ptr ES:[BX + 0x8],0x4
LAB_1000_167d:
1000:167d  8bc3             MOV AX,BX
1000:167f  8cc2             MOV DX,ES
1000:1681  8be5             MOV SP,BP
1000:1683  5d               POP BP
1000:1684  ca0800           RETF 0x8

; ==== ios_xalloc ====
1000:1688  55               PUSH BP
1000:1689  8bec             MOV BP,SP
1000:168b  83ec0e           SUB SP,0xe
1000:168e  56               PUSH SI
1000:168f  a1d20b           MOV AX,[0xbd2]
1000:1692  050200           ADD AX,0x2
1000:1695  03c0             ADD AX,AX
1000:1697  03c0             ADD AX,AX
1000:1699  50               PUSH AX
1000:169a  9a76830010       CALLF 0x1000:8376
1000:169f  83c402           ADD SP,0x2
1000:16a2  8946fc           MOV word ptr [BP + -0x4],AX
1000:16a5  8956fe           MOV word ptr [BP + -0x2],DX
1000:16a8  0bd0             OR DX,AX
1000:16aa  7506             JNZ 0x1000:16b2
1000:16ac  b8ffff           MOV AX,0xffff
1000:16af  eb70             JMP 0x1000:1721
LAB_1000_16b2:
1000:16b2  c746fa0000       MOV word ptr [BP + -0x6],0x0
1000:16b7  eb20             JMP 0x1000:16d9
LAB_1000_16ba:
1000:16ba  8b5efa           MOV BX,word ptr [BP + -0x6]
1000:16bd  03db             ADD BX,BX
1000:16bf  03db             ADD BX,BX
1000:16c1  c436ce0b         LES SI,[0xbce]
1000:16c5  268b00           MOV AX,word ptr ES:[BX + SI]
1000:16c8  268b5002         MOV DX,word ptr ES:[BX + SI + 0x2]
1000:16cc  c476fc           LES SI,[BP + -0x4]
1000:16cf  268900           MOV word ptr ES:[BX + SI],AX
1000:16d2  26895002         MOV word ptr ES:[BX + SI + 0x2],DX
1000:16d6  ff46fa           INC word ptr [BP + -0x6]
LAB_1000_16d9:
1000:16d9  a1d20b           MOV AX,[0xbd2]
1000:16dc  3946fa           CMP word ptr [BP + -0x6],AX
1000:16df  7ed9             JLE 0x1000:16ba
1000:16e1  ff06d20b         INC word ptr [0xbd2]
1000:16e5  8b1ed20b         MOV BX,word ptr [0xbd2]
1000:16e9  03db             ADD BX,BX
1000:16eb  03db             ADD BX,BX
1000:16ed  c476fc           LES SI,[BP + -0x4]
1000:16f0  2bc0             SUB AX,AX
1000:16f2  26894002         MOV word ptr ES:[BX + SI + 0x2],AX
1000:16f6  268900           MOV word ptr ES:[BX + SI],AX
1000:16f9  a1d00b           MOV AX,[0xbd0]
1000:16fc  0b06ce0b         OR AX,word ptr [0xbce]
1000:1700  7411             JZ 0x1000:1713
1000:1702  a1ce0b           MOV AX,[0xbce]
1000:1705  8b16d00b         MOV DX,word ptr [0xbd0]
1000:1709  52               PUSH DX
1000:170a  50               PUSH AX
1000:170b  9aa4830010       CALLF 0x1000:83a4
1000:1710  83c404           ADD SP,0x4
LAB_1000_1713:
1000:1713  8b56fe           MOV DX,word ptr [BP + -0x2]
1000:1716  8936ce0b         MOV word ptr [0xbce],SI
1000:171a  8916d00b         MOV word ptr [0xbd0],DX
1000:171e  a1d20b           MOV AX,[0xbd2]
LAB_1000_1721:
1000:1721  5e               POP SI
1000:1722  8be5             MOV SP,BP
1000:1724  5d               POP BP
1000:1725  cb               RETF

; ==== istream_get ====
1000:1736  55               PUSH BP
1000:1737  8bec             MOV BP,SP
1000:1739  83ec06           SUB SP,0x6
1000:173c  57               PUSH DI
1000:173d  56               PUSH SI
1000:173e  b80100           MOV AX,0x1
1000:1741  50               PUSH AX
1000:1742  ff7608           PUSH word ptr [BP + 0x8]
1000:1745  ff7606           PUSH word ptr [BP + 0x6]
1000:1748  9ad6510010       CALLF 0x1000:51d6
1000:174d  0bc0             OR AX,AX
1000:174f  743d             JZ 0x1000:178e
1000:1751  c45e06           LES BX,[BP + 0x6]
1000:1754  26c41f           LES BX,ES:[BX]
1000:1757  268b5f02         MOV BX,word ptr ES:[BX + 0x2]
1000:175b  8e4608           MOV ES,word ptr [BP + 0x8]
1000:175e  035e06           ADD BX,word ptr [BP + 0x6]
1000:1761  26ff7706         PUSH word ptr ES:[BX + 0x6]
1000:1765  26ff7704         PUSH word ptr ES:[BX + 0x4]
1000:1769  8bf3             MOV SI,BX
1000:176b  8cc7             MOV DI,ES
1000:176d  9a744e0010       CALLF 0x1000:4e74
1000:1772  8946fe           MOV word ptr [BP + -0x2],AX
1000:1775  40               INC AX
1000:1776  750a             JNZ 0x1000:1782
1000:1778  8ec7             MOV ES,DI
1000:177a  26804c0801       OR byte ptr ES:[SI + 0x8],0x1
1000:177f  eb08             JMP 0x1000:1789
LAB_1000_1782:
1000:1782  c45e06           LES BX,[BP + 0x6]
1000:1785  26ff4706         INC word ptr ES:[BX + 0x6]
LAB_1000_1789:
1000:1789  8b46fe           MOV AX,word ptr [BP + -0x2]
1000:178c  eb03             JMP 0x1000:1791
LAB_1000_178e:
1000:178e  b8ffff           MOV AX,0xffff
LAB_1000_1791:
1000:1791  5e               POP SI
1000:1792  5f               POP DI
1000:1793  8be5             MOV SP,BP
1000:1795  5d               POP BP
1000:1796  ca0400           RETF 0x4

; ==== istream_get_char ====
1000:179a  55               PUSH BP
1000:179b  8bec             MOV BP,SP
1000:179d  83ec06           SUB SP,0x6
1000:17a0  57               PUSH DI
1000:17a1  56               PUSH SI
1000:17a2  b80100           MOV AX,0x1
1000:17a5  50               PUSH AX
1000:17a6  ff7608           PUSH word ptr [BP + 0x8]
1000:17a9  ff7606           PUSH word ptr [BP + 0x6]
1000:17ac  9ad6510010       CALLF 0x1000:51d6
1000:17b1  0bc0             OR AX,AX
1000:17b3  7441             JZ 0x1000:17f6
1000:17b5  c45e06           LES BX,[BP + 0x6]
1000:17b8  26c41f           LES BX,ES:[BX]
1000:17bb  268b5f02         MOV BX,word ptr ES:[BX + 0x2]
1000:17bf  8e4608           MOV ES,word ptr [BP + 0x8]
1000:17c2  035e06           ADD BX,word ptr [BP + 0x6]
1000:17c5  26ff7706         PUSH word ptr ES:[BX + 0x6]
1000:17c9  26ff7704         PUSH word ptr ES:[BX + 0x4]
1000:17cd  8bf3             MOV SI,BX
1000:17cf  8cc7             MOV DI,ES
1000:17d1  9a744e0010       CALLF 0x1000:4e74
1000:17d6  8946fe           MOV word ptr [BP + -0x2],AX
1000:17d9  40               INC AX
1000:17da  750a             JNZ 0x1000:17e6
1000:17dc  8ec7             MOV ES,DI
1000:17de  26804c0803       OR byte ptr ES:[SI + 0x8],0x3
1000:17e3  eb08             JMP 0x1000:17ed
LAB_1000_17e6:
1000:17e6  c45e06           LES BX,[BP + 0x6]
1000:17e9  26ff4706         INC word ptr ES:[BX + 0x6]
LAB_1000_17ed:
1000:17ed  8a46fe           MOV AL,byte ptr [BP + -0x2]
1000:17f0  c45e0a           LES BX,[BP + 0xa]
1000:17f3  268807           MOV byte ptr ES:[BX],AL
LAB_1000_17f6:
1000:17f6  8b4606           MOV AX,word ptr [BP + 0x6]
1000:17f9  8b5608           MOV DX,word ptr [BP + 0x8]
1000:17fc  5e               POP SI
1000:17fd  5f               POP DI
1000:17fe  8be5             MOV SP,BP
1000:1800  5d               POP BP
1000:1801  ca0800           RETF 0x8

; ==== istream_read ====
1000:1804  55               PUSH BP
1000:1805  8bec             MOV BP,SP
1000:1807  83ec10           SUB SP,0x10
1000:180a  56               PUSH SI
1000:180b  b80100           MOV AX,0x1
1000:180e  50               PUSH AX
1000:180f  ff7608           PUSH word ptr [BP + 0x8]
1000:1812  ff7606           PUSH word ptr [BP + 0x6]
1000:1815  9ad6510010       CALLF 0x1000:51d6
1000:181a  0bc0             OR AX,AX
1000:181c  7448             JZ 0x1000:1866
1000:181e  ff760e           PUSH word ptr [BP + 0xe]
1000:1821  ff760c           PUSH word ptr [BP + 0xc]
1000:1824  ff760a           PUSH word ptr [BP + 0xa]
1000:1827  c45e06           LES BX,[BP + 0x6]
1000:182a  26c41f           LES BX,ES:[BX]
1000:182d  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:1831  c45e06           LES BX,[BP + 0x6]
1000:1834  26ff7006         PUSH word ptr ES:[BX + SI + 0x6]
1000:1838  26ff7004         PUSH word ptr ES:[BX + SI + 0x4]
1000:183c  26c45804         LES BX,ES:[BX + SI + 0x4]
1000:1840  26c41f           LES BX,ES:[BX]
1000:1843  26ff5f18         CALLF [BX + 0x18]
1000:1847  c45e06           LES BX,[BP + 0x6]
1000:184a  26894706         MOV word ptr ES:[BX + 0x6],AX
1000:184e  8b460a           MOV AX,word ptr [BP + 0xa]
1000:1851  26394706         CMP word ptr ES:[BX + 0x6],AX
1000:1855  730f             JNC 0x1000:1866
1000:1857  26c41f           LES BX,ES:[BX]
1000:185a  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:185e  c45e06           LES BX,[BP + 0x6]
1000:1861  2680480803       OR byte ptr ES:[BX + SI + 0x8],0x3
LAB_1000_1866:
1000:1866  8b4606           MOV AX,word ptr [BP + 0x6]
1000:1869  8b5608           MOV DX,word ptr [BP + 0x8]
1000:186c  5e               POP SI
1000:186d  8be5             MOV SP,BP
1000:186f  5d               POP BP
1000:1870  ca0a00           RETF 0xa

; ==== istream_getline ====
1000:1874  55               PUSH BP
1000:1875  8bec             MOV BP,SP
1000:1877  83ec0c           SUB SP,0xc
1000:187a  57               PUSH DI
1000:187b  56               PUSH SI
1000:187c  c746fc0000       MOV word ptr [BP + -0x4],0x0
1000:1881  b80100           MOV AX,0x1
1000:1884  50               PUSH AX
1000:1885  ff7608           PUSH word ptr [BP + 0x8]
1000:1888  ff7606           PUSH word ptr [BP + 0x6]
1000:188b  9ad6510010       CALLF 0x1000:51d6
1000:1890  0bc0             OR AX,AX
1000:1892  7503             JNZ 0x1000:1897
1000:1894  e9c800           JMP 0x1000:195f
LAB_1000_1897:
1000:1897  8b460c           MOV AX,word ptr [BP + 0xc]
1000:189a  ff4e0c           DEC word ptr [BP + 0xc]
1000:189d  0bc0             OR AX,AX
1000:189f  7503             JNZ 0x1000:18a4
1000:18a1  e9b800           JMP 0x1000:195c
LAB_1000_18a4:
1000:18a4  e9a000           JMP 0x1000:1947
LAB_1000_18a8:
1000:18a8  c45e06           LES BX,[BP + 0x6]
1000:18ab  26c41f           LES BX,ES:[BX]
1000:18ae  268b5f02         MOV BX,word ptr ES:[BX + 0x2]
1000:18b2  8e4608           MOV ES,word ptr [BP + 0x8]
1000:18b5  035e06           ADD BX,word ptr [BP + 0x6]
1000:18b8  26ff7706         PUSH word ptr ES:[BX + 0x6]
1000:18bc  26ff7704         PUSH word ptr ES:[BX + 0x4]
1000:18c0  8bf3             MOV SI,BX
1000:18c2  8cc7             MOV DI,ES
1000:18c4  9a224f0010       CALLF 0x1000:4f22
1000:18c9  8946fe           MOV word ptr [BP + -0x2],AX
1000:18cc  40               INC AX
1000:18cd  7515             JNZ 0x1000:18e4
1000:18cf  8ec7             MOV ES,DI
1000:18d1  26804c0801       OR byte ptr ES:[SI + 0x8],0x1
1000:18d6  837efc00         CMP word ptr [BP + -0x4],0x0
1000:18da  7576             JNZ 0x1000:1952
1000:18dc  26804c0802       OR byte ptr ES:[SI + 0x8],0x2
1000:18e1  eb6f             JMP 0x1000:1952
LAB_1000_18e4:
1000:18e4  8a460a           MOV AL,byte ptr [BP + 0xa]
1000:18e7  2ae4             SUB AH,AH
1000:18e9  3b46fe           CMP AX,word ptr [BP + -0x2]
1000:18ec  7528             JNZ 0x1000:1916
1000:18ee  c45e06           LES BX,[BP + 0x6]
1000:18f1  26837f0400       CMP word ptr ES:[BX + 0x4],0x0
1000:18f6  745a             JZ 0x1000:1952
1000:18f8  26ff4706         INC word ptr ES:[BX + 0x6]
1000:18fc  26c41f           LES BX,ES:[BX]
1000:18ff  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:1903  c45e06           LES BX,[BP + 0x6]
1000:1906  26ff7006         PUSH word ptr ES:[BX + SI + 0x6]
1000:190a  26ff7004         PUSH word ptr ES:[BX + SI + 0x4]
1000:190e  9ace4e0010       CALLF 0x1000:4ece
1000:1913  eb3d             JMP 0x1000:1952
LAB_1000_1916:
1000:1916  8b4610           MOV AX,word ptr [BP + 0x10]
1000:1919  0b460e           OR AX,word ptr [BP + 0xe]
1000:191c  740c             JZ 0x1000:192a
1000:191e  8a46fe           MOV AL,byte ptr [BP + -0x2]
1000:1921  c45e0e           LES BX,[BP + 0xe]
1000:1924  8b76fc           MOV SI,word ptr [BP + -0x4]
1000:1927  268800           MOV byte ptr ES:[BX + SI],AL
LAB_1000_192a:
1000:192a  c45e06           LES BX,[BP + 0x6]
1000:192d  26c41f           LES BX,ES:[BX]
1000:1930  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:1934  c45e06           LES BX,[BP + 0x6]
1000:1937  26ff7006         PUSH word ptr ES:[BX + SI + 0x6]
1000:193b  26ff7004         PUSH word ptr ES:[BX + SI + 0x4]
1000:193f  9ace4e0010       CALLF 0x1000:4ece
1000:1944  ff46fc           INC word ptr [BP + -0x4]
LAB_1000_1947:
1000:1947  8b460c           MOV AX,word ptr [BP + 0xc]
1000:194a  3946fc           CMP word ptr [BP + -0x4],AX
1000:194d  7303             JNC 0x1000:1952
1000:194f  e956ff           JMP 0x1000:18a8
LAB_1000_1952:
1000:1952  8b46fc           MOV AX,word ptr [BP + -0x4]
1000:1955  c45e06           LES BX,[BP + 0x6]
1000:1958  26014706         ADD word ptr ES:[BX + 0x6],AX
LAB_1000_195c:
1000:195c  ff460c           INC word ptr [BP + 0xc]
LAB_1000_195f:
1000:195f  8b4610           MOV AX,word ptr [BP + 0x10]
1000:1962  0b460e           OR AX,word ptr [BP + 0xe]
1000:1965  7411             JZ 0x1000:1978
1000:1967  8b460c           MOV AX,word ptr [BP + 0xc]
1000:196a  0bc0             OR AX,AX
1000:196c  740a             JZ 0x1000:1978
1000:196e  c45e0e           LES BX,[BP + 0xe]
1000:1971  8b76fc           MOV SI,word ptr [BP + -0x4]
1000:1974  26c60000         MOV byte ptr ES:[BX + SI],0x0
LAB_1000_1978:
1000:1978  c45e06           LES BX,[BP + 0x6]
1000:197b  26c747040000     MOV word ptr ES:[BX + 0x4],0x0
1000:1981  8bc3             MOV AX,BX
1000:1983  8cc2             MOV DX,ES
1000:1985  5e               POP SI
1000:1986  5f               POP DI
1000:1987  8be5             MOV SP,BP
1000:1989  5d               POP BP
1000:198a  ca0c00           RETF 0xc

; ==== ostream_put ====
1000:198e  55               PUSH BP
1000:198f  8bec             MOV BP,SP
1000:1991  83ec0a           SUB SP,0xa
1000:1994  56               PUSH SI
1000:1995  ff7608           PUSH word ptr [BP + 0x8]
1000:1998  ff7606           PUSH word ptr [BP + 0x6]
1000:199b  9a7e560010       CALLF 0x1000:567e
1000:19a0  0bc0             OR AX,AX
1000:19a2  7503             JNZ 0x1000:19a7
1000:19a4  e99100           JMP 0x1000:1a38
LAB_1000_19a7:
1000:19a7  c45e06           LES BX,[BP + 0x6]
1000:19aa  26c41f           LES BX,ES:[BX]
1000:19ad  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:19b1  c45e06           LES BX,[BP + 0x6]
1000:19b4  26c45804         LES BX,ES:[BX + SI + 0x4]
1000:19b8  268b471a         MOV AX,word ptr ES:[BX + 0x1a]
1000:19bc  26394716         CMP word ptr ES:[BX + 0x16],AX
1000:19c0  721e             JC 0x1000:19e0
1000:19c2  8a460a           MOV AL,byte ptr [BP + 0xa]
1000:19c5  2ae4             SUB AH,AH
1000:19c7  50               PUSH AX
1000:19c8  c45e06           LES BX,[BP + 0x6]
1000:19cb  26ff7006         PUSH word ptr ES:[BX + SI + 0x6]
1000:19cf  26ff7004         PUSH word ptr ES:[BX + SI + 0x4]
1000:19d3  26c45804         LES BX,ES:[BX + SI + 0x4]
1000:19d7  26c41f           LES BX,ES:[BX]
1000:19da  26ff5f1c         CALLF [BX + 0x1c]
1000:19de  eb33             JMP 0x1000:1a13
LAB_1000_19e0:
1000:19e0  8a460a           MOV AL,byte ptr [BP + 0xa]
1000:19e3  c45e06           LES BX,[BP + 0x6]
1000:19e6  26c41f           LES BX,ES:[BX]
1000:19e9  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:19ed  c45e06           LES BX,[BP + 0x6]
1000:19f0  26c45804         LES BX,ES:[BX + SI + 0x4]
1000:19f4  26c45f16         LES BX,ES:[BX + 0x16]
1000:19f8  268807           MOV byte ptr ES:[BX],AL
1000:19fb  c45e06           LES BX,[BP + 0x6]
1000:19fe  26c45804         LES BX,ES:[BX + SI + 0x4]
1000:1a02  268b7716         MOV SI,word ptr ES:[BX + 0x16]
1000:1a06  26ff4716         INC word ptr ES:[BX + 0x16]
1000:1a0a  268e4718         MOV ES,word ptr ES:[BX + 0x18]
1000:1a0e  268a04           MOV AL,byte ptr ES:[SI]
1000:1a11  2ae4             SUB AH,AH
LAB_1000_1a13:
1000:1a13  8946fe           MOV word ptr [BP + -0x2],AX
1000:1a16  3dffff           CMP AX,0xffff
1000:1a19  7512             JNZ 0x1000:1a2d
1000:1a1b  c45e06           LES BX,[BP + 0x6]
1000:1a1e  26c41f           LES BX,ES:[BX]
1000:1a21  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:1a25  c45e06           LES BX,[BP + 0x6]
1000:1a28  2680480806       OR byte ptr ES:[BX + SI + 0x8],0x6
LAB_1000_1a2d:
1000:1a2d  ff7608           PUSH word ptr [BP + 0x8]
1000:1a30  ff7606           PUSH word ptr [BP + 0x6]
1000:1a33  9acc560010       CALLF 0x1000:56cc
LAB_1000_1a38:
1000:1a38  8b4606           MOV AX,word ptr [BP + 0x6]
1000:1a3b  8b5608           MOV DX,word ptr [BP + 0x8]
1000:1a3e  5e               POP SI
1000:1a3f  8be5             MOV SP,BP
1000:1a41  5d               POP BP
1000:1a42  ca0600           RETF 0x6

; ==== ostream_write ====
1000:1a46  55               PUSH BP
1000:1a47  8bec             MOV BP,SP
1000:1a49  83ec12           SUB SP,0x12
1000:1a4c  56               PUSH SI
1000:1a4d  ff7608           PUSH word ptr [BP + 0x8]
1000:1a50  ff7606           PUSH word ptr [BP + 0x6]
1000:1a53  9a7e560010       CALLF 0x1000:567e
1000:1a58  0bc0             OR AX,AX
1000:1a5a  744b             JZ 0x1000:1aa7
1000:1a5c  ff760e           PUSH word ptr [BP + 0xe]
1000:1a5f  ff760c           PUSH word ptr [BP + 0xc]
1000:1a62  ff760a           PUSH word ptr [BP + 0xa]
1000:1a65  c45e06           LES BX,[BP + 0x6]
1000:1a68  26c41f           LES BX,ES:[BX]
1000:1a6b  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:1a6f  c45e06           LES BX,[BP + 0x6]
1000:1a72  26ff7006         PUSH word ptr ES:[BX + SI + 0x6]
1000:1a76  26ff7004         PUSH word ptr ES:[BX + SI + 0x4]
1000:1a7a  26c45804         LES BX,ES:[BX + SI + 0x4]
1000:1a7e  26c41f           LES BX,ES:[BX]
1000:1a81  26ff5f14         CALLF [BX + 0x14]
1000:1a85  3b460a           CMP AX,word ptr [BP + 0xa]
1000:1a88  7412             JZ 0x1000:1a9c
1000:1a8a  c45e06           LES BX,[BP + 0x6]
1000:1a8d  26c41f           LES BX,ES:[BX]
1000:1a90  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:1a94  c45e06           LES BX,[BP + 0x6]
1000:1a97  2680480806       OR byte ptr ES:[BX + SI + 0x8],0x6
LAB_1000_1a9c:
1000:1a9c  ff7608           PUSH word ptr [BP + 0x8]
1000:1a9f  ff7606           PUSH word ptr [BP + 0x6]
1000:1aa2  9acc560010       CALLF 0x1000:56cc
LAB_1000_1aa7:
1000:1aa7  8b4606           MOV AX,word ptr [BP + 0x6]
1000:1aaa  8b5608           MOV DX,word ptr [BP + 0x8]
1000:1aad  5e               POP SI
1000:1aae  8be5             MOV SP,BP
1000:1ab0  5d               POP BP
1000:1ab1  ca0a00           RETF 0xa

; ==== filebuf_ctor ====
1000:1ab4  55               PUSH BP
1000:1ab5  8bec             MOV BP,SP
1000:1ab7  ff7608           PUSH word ptr [BP + 0x8]
1000:1aba  ff7606           PUSH word ptr [BP + 0x6]
1000:1abd  9aca480010       CALLF 0x1000:48ca
1000:1ac2  c45e06           LES BX,[BP + 0x6]
1000:1ac5  26c7071c1a       MOV word ptr ES:[BX],0x1a1c
1000:1aca  26c747022010     MOV word ptr ES:[BX + 0x2],0x1020
1000:1ad0  26c7472c0000     MOV word ptr ES:[BX + 0x2c],0x0
1000:1ad6  26c7472affff     MOV word ptr ES:[BX + 0x2a],0xffff
1000:1adc  8bc3             MOV AX,BX
1000:1ade  8cc2             MOV DX,ES
1000:1ae0  8be5             MOV SP,BP
1000:1ae2  5d               POP BP
1000:1ae3  ca0400           RETF 0x4

; ==== filebuf_ctor_fd ====
1000:1ae6  55               PUSH BP
1000:1ae7  8bec             MOV BP,SP
1000:1ae9  ff7608           PUSH word ptr [BP + 0x8]
1000:1aec  ff7606           PUSH word ptr [BP + 0x6]
1000:1aef  9aca480010       CALLF 0x1000:48ca
1000:1af4  c45e06           LES BX,[BP + 0x6]
1000:1af7  26c7071c1a       MOV word ptr ES:[BX],0x1a1c
1000:1afc  26c747022010     MOV word ptr ES:[BX + 0x2],0x1020
1000:1b02  26c7472c0000     MOV word ptr ES:[BX + 0x2c],0x0
1000:1b08  8b460a           MOV AX,word ptr [BP + 0xa]
1000:1b0b  2689472a         MOV word ptr ES:[BX + 0x2a],AX
1000:1b0f  8bc3             MOV AX,BX
1000:1b11  8cc2             MOV DX,ES
1000:1b13  8be5             MOV SP,BP
1000:1b15  5d               POP BP
1000:1b16  ca0600           RETF 0x6

; ==== filebuf_ctor_fd_buf ====
1000:1b1a  55               PUSH BP
1000:1b1b  8bec             MOV BP,SP
1000:1b1d  ff7608           PUSH word ptr [BP + 0x8]
1000:1b20  ff7606           PUSH word ptr [BP + 0x6]
1000:1b23  9aca480010       CALLF 0x1000:48ca
1000:1b28  c45e06           LES BX,[BP + 0x6]
1000:1b2b  26c7071c1a       MOV word ptr ES:[BX],0x1a1c
1000:1b30  26c747022010     MOV word ptr ES:[BX + 0x2],0x1020
1000:1b36  ff760e           PUSH word ptr [BP + 0xe]
1000:1b39  ff760c           PUSH word ptr [BP + 0xc]
1000:1b3c  ff760a           PUSH word ptr [BP + 0xa]
1000:1b3f  06               PUSH ES
1000:1b40  53               PUSH BX
1000:1b41  9ada1f0010       CALLF 0x1000:1fda
1000:1b46  c45e06           LES BX,[BP + 0x6]
1000:1b49  26c7472c0000     MOV word ptr ES:[BX + 0x2c],0x0
1000:1b4f  8b4610           MOV AX,word ptr [BP + 0x10]
1000:1b52  2689472a         MOV word ptr ES:[BX + 0x2a],AX
1000:1b56  8bc3             MOV AX,BX
1000:1b58  8cc2             MOV DX,ES
1000:1b5a  8be5             MOV SP,BP
1000:1b5c  5d               POP BP
1000:1b5d  ca0c00           RETF 0xc

; ==== filebuf_dtor ====
1000:1b60  55               PUSH BP
1000:1b61  8bec             MOV BP,SP
1000:1b63  c45e06           LES BX,[BP + 0x6]
1000:1b66  26c7071c1a       MOV word ptr ES:[BX],0x1a1c
1000:1b6b  26c747022010     MOV word ptr ES:[BX + 0x2],0x1020
1000:1b71  26837f2c00       CMP word ptr ES:[BX + 0x2c],0x0
1000:1b76  740a             JZ 0x1000:1b82
1000:1b78  06               PUSH ES
1000:1b79  53               PUSH BX
1000:1b7a  9a9a1b0010       CALLF 0x1000:1b9a
1000:1b7f  eb08             JMP 0x1000:1b89
LAB_1000_1b82:
1000:1b82  06               PUSH ES
1000:1b83  53               PUSH BX
1000:1b84  9a421e0010       CALLF 0x1000:1e42
LAB_1000_1b89:
1000:1b89  ff7608           PUSH word ptr [BP + 0x8]
1000:1b8c  ff7606           PUSH word ptr [BP + 0x6]
1000:1b8f  9adc490010       CALLF 0x1000:49dc
1000:1b94  8be5             MOV SP,BP
1000:1b96  5d               POP BP
1000:1b97  ca0400           RETF 0x4

; ==== filebuf_close ====
1000:1b9a  55               PUSH BP
1000:1b9b  8bec             MOV BP,SP
1000:1b9d  83ec06           SUB SP,0x6
1000:1ba0  c45e06           LES BX,[BP + 0x6]
1000:1ba3  26837f2aff       CMP word ptr ES:[BX + 0x2a],-0x1
1000:1ba8  7506             JNZ 0x1000:1bb0
LAB_1000_1baa:
1000:1baa  33c0             XOR AX,AX
1000:1bac  99               CWD
1000:1bad  eb3e             JMP 0x1000:1bed
LAB_1000_1bb0:
1000:1bb0  06               PUSH ES
1000:1bb1  53               PUSH BX
1000:1bb2  26c41f           LES BX,ES:[BX]
1000:1bb5  26ff5f04         CALLF [BX + 0x4]
1000:1bb9  8946fe           MOV word ptr [BP + -0x2],AX
1000:1bbc  c45e06           LES BX,[BP + 0x6]
1000:1bbf  26ff772a         PUSH word ptr ES:[BX + 0x2a]
1000:1bc3  9ac4340010       CALLF 0x1000:34c4
1000:1bc8  83c402           ADD SP,0x2
1000:1bcb  40               INC AX
1000:1bcc  74dc             JZ 0x1000:1baa
1000:1bce  837efeff         CMP word ptr [BP + -0x2],-0x1
1000:1bd2  7506             JNZ 0x1000:1bda
1000:1bd4  b80100           MOV AX,0x1
1000:1bd7  eb03             JMP 0x1000:1bdc
LAB_1000_1bda:
1000:1bda  33c0             XOR AX,AX
LAB_1000_1bdc:
1000:1bdc  0bc0             OR AX,AX
1000:1bde  75ca             JNZ 0x1000:1baa
1000:1be0  c45e06           LES BX,[BP + 0x6]
1000:1be3  26c7472affff     MOV word ptr ES:[BX + 0x2a],0xffff
1000:1be9  8bc3             MOV AX,BX
1000:1beb  8cc2             MOV DX,ES
LAB_1000_1bed:
1000:1bed  8be5             MOV SP,BP
1000:1bef  5d               POP BP
1000:1bf0  ca0400           RETF 0x4

; ==== lib_crt_1000_1bf4 ====
1000:1bf4  55               PUSH BP
1000:1bf5  8bec             MOV BP,SP
1000:1bf7  83ec28           SUB SP,0x28
1000:1bfa  56               PUSH SI
1000:1bfb  ff7608           PUSH word ptr [BP + 0x8]
1000:1bfe  ff7606           PUSH word ptr [BP + 0x6]
1000:1c01  9a144c0010       CALLF 0x1000:4c14
1000:1c06  40               INC AX
1000:1c07  7507             JNZ 0x1000:1c10
LAB_1000_1c09:
1000:1c09  b8ffff           MOV AX,0xffff
1000:1c0c  e9c600           JMP 0x1000:1cd5
LAB_1000_1c10:
1000:1c10  ff7608           PUSH word ptr [BP + 0x8]
1000:1c13  ff7606           PUSH word ptr [BP + 0x6]
1000:1c16  9a421e0010       CALLF 0x1000:1e42
1000:1c1b  40               INC AX
1000:1c1c  74eb             JZ 0x1000:1c09
1000:1c1e  c45e06           LES BX,[BP + 0x6]
1000:1c21  26837f0600       CMP word ptr ES:[BX + 0x6],0x0
1000:1c26  7534             JNZ 0x1000:1c5c
1000:1c28  268b470e         MOV AX,word ptr ES:[BX + 0xe]
1000:1c2c  268b5710         MOV DX,word ptr ES:[BX + 0x10]
1000:1c30  8946da           MOV word ptr [BP + -0x26],AX
1000:1c33  8956dc           MOV word ptr [BP + -0x24],DX
1000:1c36  268b4f0a         MOV CX,word ptr ES:[BX + 0xa]
1000:1c3a  268b770c         MOV SI,word ptr ES:[BX + 0xc]
1000:1c3e  894ede           MOV word ptr [BP + -0x22],CX
1000:1c41  8976e0           MOV word ptr [BP + -0x20],SI
1000:1c44  26894f12         MOV word ptr ES:[BX + 0x12],CX
1000:1c48  26897714         MOV word ptr ES:[BX + 0x14],SI
1000:1c4c  26894f16         MOV word ptr ES:[BX + 0x16],CX
1000:1c50  26897718         MOV word ptr ES:[BX + 0x18],SI
1000:1c54  2689471a         MOV word ptr ES:[BX + 0x1a],AX
1000:1c58  2689571c         MOV word ptr ES:[BX + 0x1c],DX
LAB_1000_1c5c:
1000:1c5c  837e0aff         CMP word ptr [BP + 0xa],-0x1
1000:1c60  7470             JZ 0x1000:1cd2
1000:1c62  26837f0600       CMP word ptr ES:[BX + 0x6],0x0
1000:1c67  754b             JNZ 0x1000:1cb4
1000:1c69  268b471a         MOV AX,word ptr ES:[BX + 0x1a]
1000:1c6d  26394716         CMP word ptr ES:[BX + 0x16],AX
1000:1c71  7305             JNC 0x1000:1c78
1000:1c73  b80100           MOV AX,0x1
1000:1c76  eb02             JMP 0x1000:1c7a
LAB_1000_1c78:
1000:1c78  33c0             XOR AX,AX
LAB_1000_1c7a:
1000:1c7a  8946d8           MOV word ptr [BP + -0x28],AX
1000:1c7d  8946de           MOV word ptr [BP + -0x22],AX
1000:1c80  0bc0             OR AX,AX
1000:1c82  7430             JZ 0x1000:1cb4
1000:1c84  8b460a           MOV AX,word ptr [BP + 0xa]
1000:1c87  8946ee           MOV word ptr [BP + -0x12],AX
1000:1c8a  268b4f1a         MOV CX,word ptr ES:[BX + 0x1a]
1000:1c8e  26394f16         CMP word ptr ES:[BX + 0x16],CX
1000:1c92  720c             JC 0x1000:1ca0
1000:1c94  50               PUSH AX
1000:1c95  06               PUSH ES
1000:1c96  53               PUSH BX
1000:1c97  26c41f           LES BX,ES:[BX]
1000:1c9a  26ff5f1c         CALLF [BX + 0x1c]
1000:1c9e  eb32             JMP 0x1000:1cd2
LAB_1000_1ca0:
1000:1ca0  8a46ee           MOV AL,byte ptr [BP + -0x12]
1000:1ca3  268b7716         MOV SI,word ptr ES:[BX + 0x16]
1000:1ca7  26ff4716         INC word ptr ES:[BX + 0x16]
1000:1cab  268e4718         MOV ES,word ptr ES:[BX + 0x18]
1000:1caf  268804           MOV byte ptr ES:[SI],AL
1000:1cb2  eb1e             JMP 0x1000:1cd2
LAB_1000_1cb4:
1000:1cb4  b80100           MOV AX,0x1
1000:1cb7  50               PUSH AX
1000:1cb8  8d460a           LEA AX,[BP + 0xa]
1000:1cbb  16               PUSH SS
1000:1cbc  50               PUSH AX
1000:1cbd  c45e06           LES BX,[BP + 0x6]
1000:1cc0  26ff772a         PUSH word ptr ES:[BX + 0x2a]
1000:1cc4  9a74360010       CALLF 0x1000:3674
1000:1cc9  83c408           ADD SP,0x8
1000:1ccc  48               DEC AX
1000:1ccd  7403             JZ 0x1000:1cd2
1000:1ccf  e937ff           JMP 0x1000:1c09
LAB_1000_1cd2:
1000:1cd2  b80100           MOV AX,0x1
LAB_1000_1cd5:
1000:1cd5  5e               POP SI
1000:1cd6  8be5             MOV SP,BP
1000:1cd8  5d               POP BP
1000:1cd9  ca0600           RETF 0x6

; ==== lib_crt_1000_1cdc ====
1000:1cdc  55               PUSH BP
1000:1cdd  8bec             MOV BP,SP
1000:1cdf  83ec46           SUB SP,0x46
1000:1ce2  c45e06           LES BX,[BP + 0x6]
1000:1ce5  268b4726         MOV AX,word ptr ES:[BX + 0x26]
1000:1ce9  26394722         CMP word ptr ES:[BX + 0x22],AX
1000:1ced  7207             JC 0x1000:1cf6
1000:1cef  c746fa0000       MOV word ptr [BP + -0x6],0x0
1000:1cf4  eb07             JMP 0x1000:1cfd
LAB_1000_1cf6:
1000:1cf6  262b4722         SUB AX,word ptr ES:[BX + 0x22]
1000:1cfa  8946fa           MOV word ptr [BP + -0x6],AX
LAB_1000_1cfd:
1000:1cfd  837efa00         CMP word ptr [BP + -0x6],0x0
1000:1d01  740d             JZ 0x1000:1d10
LAB_1000_1d03:
1000:1d03  26c45f22         LES BX,ES:[BX + 0x22]
1000:1d07  268a07           MOV AL,byte ptr ES:[BX]
LAB_1000_1d0a:
1000:1d0a  2ae4             SUB AH,AH
1000:1d0c  e9c500           JMP 0x1000:1dd4
LAB_1000_1d10:
1000:1d10  06               PUSH ES
1000:1d11  53               PUSH BX
1000:1d12  9a144c0010       CALLF 0x1000:4c14
1000:1d17  40               INC AX
1000:1d18  7506             JNZ 0x1000:1d20
LAB_1000_1d1a:
1000:1d1a  b8ffff           MOV AX,0xffff
1000:1d1d  e9b400           JMP 0x1000:1dd4
LAB_1000_1d20:
1000:1d20  ff7608           PUSH word ptr [BP + 0x8]
1000:1d23  ff7606           PUSH word ptr [BP + 0x6]
1000:1d26  9a421e0010       CALLF 0x1000:1e42
1000:1d2b  40               INC AX
1000:1d2c  74ec             JZ 0x1000:1d1a
1000:1d2e  c45e06           LES BX,[BP + 0x6]
1000:1d31  26837f0600       CMP word ptr ES:[BX + 0x6],0x0
1000:1d36  741e             JZ 0x1000:1d56
1000:1d38  b80100           MOV AX,0x1
1000:1d3b  50               PUSH AX
1000:1d3c  8d46fc           LEA AX,[BP + -0x4]
1000:1d3f  16               PUSH SS
1000:1d40  50               PUSH AX
1000:1d41  26ff772a         PUSH word ptr ES:[BX + 0x2a]
1000:1d45  9afc340010       CALLF 0x1000:34fc
1000:1d4a  83c408           ADD SP,0x8
1000:1d4d  0bc0             OR AX,AX
1000:1d4f  7ec9             JLE 0x1000:1d1a
1000:1d51  8a46fc           MOV AL,byte ptr [BP + -0x4]
1000:1d54  ebb4             JMP 0x1000:1d0a
LAB_1000_1d56:
1000:1d56  268b470a         MOV AX,word ptr ES:[BX + 0xa]
1000:1d5a  268b4f0e         MOV CX,word ptr ES:[BX + 0xe]
1000:1d5e  8946ee           MOV word ptr [BP + -0x12],AX
1000:1d61  894ef2           MOV word ptr [BP + -0xe],CX
1000:1d64  3bc1             CMP AX,CX
1000:1d66  7308             JNC 0x1000:1d70
1000:1d68  8bc1             MOV AX,CX
1000:1d6a  2b46ee           SUB AX,word ptr [BP + -0x12]
1000:1d6d  eb03             JMP 0x1000:1d72
LAB_1000_1d70:
1000:1d70  33c0             XOR AX,AX
LAB_1000_1d72:
1000:1d72  8946e2           MOV word ptr [BP + -0x1e],AX
1000:1d75  50               PUSH AX
1000:1d76  26ff770c         PUSH word ptr ES:[BX + 0xc]
1000:1d7a  26ff770a         PUSH word ptr ES:[BX + 0xa]
1000:1d7e  26ff772a         PUSH word ptr ES:[BX + 0x2a]
1000:1d82  9afc340010       CALLF 0x1000:34fc
1000:1d87  83c408           ADD SP,0x8
1000:1d8a  8946fe           MOV word ptr [BP + -0x2],AX
1000:1d8d  0bc0             OR AX,AX
1000:1d8f  7e89             JLE 0x1000:1d1a
1000:1d91  c45e06           LES BX,[BP + 0x6]
1000:1d94  268b470a         MOV AX,word ptr ES:[BX + 0xa]
1000:1d98  268b570c         MOV DX,word ptr ES:[BX + 0xc]
1000:1d9c  8bc8             MOV CX,AX
1000:1d9e  0346fe           ADD AX,word ptr [BP + -0x2]
1000:1da1  8946be           MOV word ptr [BP + -0x42],AX
1000:1da4  8956c0           MOV word ptr [BP + -0x40],DX
1000:1da7  894ec2           MOV word ptr [BP + -0x3e],CX
1000:1daa  8956c4           MOV word ptr [BP + -0x3c],DX
1000:1dad  894ec6           MOV word ptr [BP + -0x3a],CX
1000:1db0  8956c8           MOV word ptr [BP + -0x38],DX
1000:1db3  26894f1e         MOV word ptr ES:[BX + 0x1e],CX
1000:1db7  26895720         MOV word ptr ES:[BX + 0x20],DX
1000:1dbb  26894f22         MOV word ptr ES:[BX + 0x22],CX
1000:1dbf  26895724         MOV word ptr ES:[BX + 0x24],DX
1000:1dc3  26894726         MOV word ptr ES:[BX + 0x26],AX
1000:1dc7  26895728         MOV word ptr ES:[BX + 0x28],DX
1000:1dcb  26c74708ffff     MOV word ptr ES:[BX + 0x8],0xffff
1000:1dd1  e92fff           JMP 0x1000:1d03
LAB_1000_1dd4:
1000:1dd4  8be5             MOV SP,BP
1000:1dd6  5d               POP BP
1000:1dd7  ca0400           RETF 0x4

; ==== lib_crt_1000_1dda ====
1000:1dda  55               PUSH BP
1000:1ddb  8bec             MOV BP,SP
1000:1ddd  83ec06           SUB SP,0x6
1000:1de0  8b460c           MOV AX,word ptr [BP + 0xc]
1000:1de3  0bc0             OR AX,AX
1000:1de5  740d             JZ 0x1000:1df4
1000:1de7  48               DEC AX
1000:1de8  7420             JZ 0x1000:1e0a
1000:1dea  48               DEC AX
1000:1deb  7425             JZ 0x1000:1e12
LAB_1000_1ded:
1000:1ded  b8ffff           MOV AX,0xffff
1000:1df0  99               CWD
1000:1df1  eb48             JMP 0x1000:1e3b
LAB_1000_1df4:
1000:1df4  c746fe0000       MOV word ptr [BP + -0x2],0x0
LAB_1000_1df9:
1000:1df9  ff7608           PUSH word ptr [BP + 0x8]
1000:1dfc  ff7606           PUSH word ptr [BP + 0x6]
1000:1dff  9a421e0010       CALLF 0x1000:1e42
1000:1e04  40               INC AX
1000:1e05  7513             JNZ 0x1000:1e1a
1000:1e07  ebe4             JMP 0x1000:1ded
LAB_1000_1e0a:
1000:1e0a  c746fe0100       MOV word ptr [BP + -0x2],0x1
1000:1e0f  ebe8             JMP 0x1000:1df9
LAB_1000_1e12:
1000:1e12  c746fe0200       MOV word ptr [BP + -0x2],0x2
1000:1e17  ebe0             JMP 0x1000:1df9
LAB_1000_1e1a:
1000:1e1a  ff76fe           PUSH word ptr [BP + -0x2]
1000:1e1d  ff7610           PUSH word ptr [BP + 0x10]
1000:1e20  ff760e           PUSH word ptr [BP + 0xe]
1000:1e23  c45e06           LES BX,[BP + 0x6]
1000:1e26  26ff772a         PUSH word ptr ES:[BX + 0x2a]
1000:1e2a  9aea050010       CALLF 0x1000:05ea
1000:1e2f  83c408           ADD SP,0x8
1000:1e32  3dffff           CMP AX,0xffff
1000:1e35  7504             JNZ 0x1000:1e3b
1000:1e37  3bd0             CMP DX,AX
1000:1e39  74b2             JZ 0x1000:1ded
LAB_1000_1e3b:
1000:1e3b  8be5             MOV SP,BP
1000:1e3d  5d               POP BP
1000:1e3e  ca0c00           RETF 0xc

; ==== lib_crt_1000_1e42 ====
1000:1e42  55               PUSH BP
1000:1e43  8bec             MOV BP,SP
1000:1e45  83ec36           SUB SP,0x36
1000:1e48  c45e06           LES BX,[BP + 0x6]
1000:1e4b  26837f2aff       CMP word ptr ES:[BX + 0x2a],-0x1
1000:1e50  7506             JNZ 0x1000:1e58
LAB_1000_1e52:
1000:1e52  b8ffff           MOV AX,0xffff
1000:1e55  e97c01           JMP 0x1000:1fd4
LAB_1000_1e58:
1000:1e58  26837f0600       CMP word ptr ES:[BX + 0x6],0x0
1000:1e5d  7403             JZ 0x1000:1e62
1000:1e5f  e97001           JMP 0x1000:1fd2
LAB_1000_1e62:
1000:1e62  268b4712         MOV AX,word ptr ES:[BX + 0x12]
1000:1e66  268b4f16         MOV CX,word ptr ES:[BX + 0x16]
1000:1e6a  8946e8           MOV word ptr [BP + -0x18],AX
1000:1e6d  3bc1             CMP AX,CX
1000:1e6f  7707             JA 0x1000:1e78
1000:1e71  8bc1             MOV AX,CX
1000:1e73  2b46e8           SUB AX,word ptr [BP + -0x18]
1000:1e76  eb02             JMP 0x1000:1e7a
LAB_1000_1e78:
1000:1e78  33c0             XOR AX,AX
LAB_1000_1e7a:
1000:1e7a  99               CWD
1000:1e7b  8946fc           MOV word ptr [BP + -0x4],AX
1000:1e7e  8956fe           MOV word ptr [BP + -0x2],DX
1000:1e81  0bd0             OR DX,AX
1000:1e83  745b             JZ 0x1000:1ee0
1000:1e85  50               PUSH AX
1000:1e86  26ff7714         PUSH word ptr ES:[BX + 0x14]
1000:1e8a  26ff7712         PUSH word ptr ES:[BX + 0x12]
1000:1e8e  26ff772a         PUSH word ptr ES:[BX + 0x2a]
1000:1e92  9a74360010       CALLF 0x1000:3674
1000:1e97  83c408           ADD SP,0x8
1000:1e9a  99               CWD
1000:1e9b  8946f8           MOV word ptr [BP + -0x8],AX
1000:1e9e  3b46fc           CMP AX,word ptr [BP + -0x4]
1000:1ea1  7505             JNZ 0x1000:1ea8
1000:1ea3  3b56fe           CMP DX,word ptr [BP + -0x2]
1000:1ea6  7438             JZ 0x1000:1ee0
LAB_1000_1ea8:
1000:1ea8  c45e06           LES BX,[BP + 0x6]
1000:1eab  268b471c         MOV AX,word ptr ES:[BX + 0x1c]
1000:1eaf  260b471a         OR AX,word ptr ES:[BX + 0x1a]
1000:1eb3  7407             JZ 0x1000:1ebc
1000:1eb5  8b46f8           MOV AX,word ptr [BP + -0x8]
1000:1eb8  26294716         SUB word ptr ES:[BX + 0x16],AX
LAB_1000_1ebc:
1000:1ebc  8b46fc           MOV AX,word ptr [BP + -0x4]
1000:1ebf  8b4ef8           MOV CX,word ptr [BP + -0x8]
1000:1ec2  2bc1             SUB AX,CX
1000:1ec4  50               PUSH AX
1000:1ec5  268b4712         MOV AX,word ptr ES:[BX + 0x12]
1000:1ec9  268b5714         MOV DX,word ptr ES:[BX + 0x14]
1000:1ecd  8bd8             MOV BX,AX
1000:1ecf  03c1             ADD AX,CX
1000:1ed1  52               PUSH DX
1000:1ed2  50               PUSH AX
1000:1ed3  52               PUSH DX
1000:1ed4  53               PUSH BX
1000:1ed5  9a34090010       CALLF 0x1000:0934
1000:1eda  83c40a           ADD SP,0xa
1000:1edd  e972ff           JMP 0x1000:1e52
LAB_1000_1ee0:
1000:1ee0  c45e06           LES BX,[BP + 0x6]
1000:1ee3  2bc0             SUB AX,AX
1000:1ee5  26894714         MOV word ptr ES:[BX + 0x14],AX
1000:1ee9  26894712         MOV word ptr ES:[BX + 0x12],AX
1000:1eed  26894718         MOV word ptr ES:[BX + 0x18],AX
1000:1ef1  26894716         MOV word ptr ES:[BX + 0x16],AX
1000:1ef5  2689471c         MOV word ptr ES:[BX + 0x1c],AX
1000:1ef9  2689471a         MOV word ptr ES:[BX + 0x1a],AX
1000:1efd  268b4726         MOV AX,word ptr ES:[BX + 0x26]
1000:1f01  26394722         CMP word ptr ES:[BX + 0x22],AX
1000:1f05  7207             JC 0x1000:1f0e
1000:1f07  c746d60000       MOV word ptr [BP + -0x2a],0x0
1000:1f0c  eb07             JMP 0x1000:1f15
LAB_1000_1f0e:
1000:1f0e  262b4722         SUB AX,word ptr ES:[BX + 0x22]
1000:1f12  8946d6           MOV word ptr [BP + -0x2a],AX
LAB_1000_1f15:
1000:1f15  8b46d6           MOV AX,word ptr [BP + -0x2a]
1000:1f18  99               CWD
1000:1f19  8946fc           MOV word ptr [BP + -0x4],AX
1000:1f1c  8956fe           MOV word ptr [BP + -0x2],DX
1000:1f1f  0bd2             OR DX,DX
1000:1f21  7d03             JGE 0x1000:1f26
1000:1f23  e98900           JMP 0x1000:1faf
LAB_1000_1f26:
1000:1f26  7f07             JG 0x1000:1f2f
1000:1f28  0bc0             OR AX,AX
1000:1f2a  7503             JNZ 0x1000:1f2f
1000:1f2c  e98000           JMP 0x1000:1faf
LAB_1000_1f2f:
1000:1f2f  268b5f2a         MOV BX,word ptr ES:[BX + 0x2a]
1000:1f33  f687160c80       TEST byte ptr [BX + 0xc16],0x80
1000:1f38  7447             JZ 0x1000:1f81
1000:1f3a  8b5e06           MOV BX,word ptr [BP + 0x6]
1000:1f3d  268b4722         MOV AX,word ptr ES:[BX + 0x22]
1000:1f41  268b5724         MOV DX,word ptr ES:[BX + 0x24]
1000:1f45  8946f4           MOV word ptr [BP + -0xc],AX
1000:1f48  8956f6           MOV word ptr [BP + -0xa],DX
1000:1f4b  eb15             JMP 0x1000:1f62
LAB_1000_1f4e:
1000:1f4e  c45ef4           LES BX,[BP + -0xc]
1000:1f51  26803f0a         CMP byte ptr ES:[BX],0xa
1000:1f55  7508             JNZ 0x1000:1f5f
1000:1f57  8346fc01         ADD word ptr [BP + -0x4],0x1
1000:1f5b  8356fe00         ADC word ptr [BP + -0x2],0x0
LAB_1000_1f5f:
1000:1f5f  ff46f4           INC word ptr [BP + -0xc]
LAB_1000_1f62:
1000:1f62  8b46f4           MOV AX,word ptr [BP + -0xc]
1000:1f65  c45e06           LES BX,[BP + 0x6]
1000:1f68  26394726         CMP word ptr ES:[BX + 0x26],AX
1000:1f6c  77e0             JA 0x1000:1f4e
1000:1f6e  268b5f2a         MOV BX,word ptr ES:[BX + 0x2a]
1000:1f72  f687160c02       TEST byte ptr [BX + 0xc16],0x2
1000:1f77  7408             JZ 0x1000:1f81
1000:1f79  8346fc01         ADD word ptr [BP + -0x4],0x1
1000:1f7d  8356fe00         ADC word ptr [BP + -0x2],0x0
LAB_1000_1f81:
1000:1f81  b80100           MOV AX,0x1
1000:1f84  50               PUSH AX
1000:1f85  8b46fc           MOV AX,word ptr [BP + -0x4]
1000:1f88  8b56fe           MOV DX,word ptr [BP + -0x2]
1000:1f8b  f7d8             NEG AX
1000:1f8d  83d200           ADC DX,0x0
1000:1f90  f7da             NEG DX
1000:1f92  52               PUSH DX
1000:1f93  50               PUSH AX
1000:1f94  8b5e06           MOV BX,word ptr [BP + 0x6]
1000:1f97  26ff772a         PUSH word ptr ES:[BX + 0x2a]
1000:1f9b  9aea050010       CALLF 0x1000:05ea
1000:1fa0  83c408           ADD SP,0x8
1000:1fa3  3dffff           CMP AX,0xffff
1000:1fa6  7507             JNZ 0x1000:1faf
1000:1fa8  3bd0             CMP DX,AX
1000:1faa  7503             JNZ 0x1000:1faf
1000:1fac  e9a3fe           JMP 0x1000:1e52
LAB_1000_1faf:
1000:1faf  c45e06           LES BX,[BP + 0x6]
1000:1fb2  2bc0             SUB AX,AX
1000:1fb4  26894720         MOV word ptr ES:[BX + 0x20],AX
1000:1fb8  2689471e         MOV word ptr ES:[BX + 0x1e],AX
1000:1fbc  26894724         MOV word ptr ES:[BX + 0x24],AX
1000:1fc0  26894722         MOV word ptr ES:[BX + 0x22],AX
1000:1fc4  26894728         MOV word ptr ES:[BX + 0x28],AX
1000:1fc8  26894726         MOV word ptr ES:[BX + 0x26],AX
1000:1fcc  26c74708ffff     MOV word ptr ES:[BX + 0x8],0xffff
LAB_1000_1fd2:
1000:1fd2  33c0             XOR AX,AX
LAB_1000_1fd4:
1000:1fd4  8be5             MOV SP,BP
1000:1fd6  5d               POP BP
1000:1fd7  ca0400           RETF 0x4

; ==== lib_ios_1000_1fda ====
1000:1fda  55               PUSH BP
1000:1fdb  8bec             MOV BP,SP
1000:1fdd  83ec12           SUB SP,0x12
1000:1fe0  c45e06           LES BX,[BP + 0x6]
1000:1fe3  26837f2aff       CMP word ptr ES:[BX + 0x2a],-0x1
1000:1fe8  7420             JZ 0x1000:200a
1000:1fea  268b470e         MOV AX,word ptr ES:[BX + 0xe]
1000:1fee  268b5710         MOV DX,word ptr ES:[BX + 0x10]
1000:1ff2  8bda             MOV BX,DX
1000:1ff4  8946f6           MOV word ptr [BP + -0xa],AX
1000:1ff7  8956f8           MOV word ptr [BP + -0x8],DX
1000:1ffa  8946fa           MOV word ptr [BP + -0x6],AX
1000:1ffd  8956fc           MOV word ptr [BP + -0x4],DX
1000:2000  0bd8             OR BX,AX
1000:2002  7406             JZ 0x1000:200a
1000:2004  33c0             XOR AX,AX
1000:2006  99               CWD
1000:2007  eb50             JMP 0x1000:2059
LAB_1000_200a:
1000:200a  8b460e           MOV AX,word ptr [BP + 0xe]
1000:200d  0b460c           OR AX,word ptr [BP + 0xc]
1000:2010  741a             JZ 0x1000:202c
1000:2012  837e0a00         CMP word ptr [BP + 0xa],0x0
1000:2016  7f06             JG 0x1000:201e
1000:2018  b80100           MOV AX,0x1
1000:201b  eb03             JMP 0x1000:2020
LAB_1000_201e:
1000:201e  33c0             XOR AX,AX
LAB_1000_2020:
1000:2020  8bc8             MOV CX,AX
1000:2022  8946f0           MOV word ptr [BP + -0x10],AX
1000:2025  8946f2           MOV word ptr [BP + -0xe],AX
1000:2028  0bc8             OR CX,AX
1000:202a  740c             JZ 0x1000:2038
LAB_1000_202c:
1000:202c  8b5e06           MOV BX,word ptr [BP + 0x6]
1000:202f  26c747060100     MOV word ptr ES:[BX + 0x6],0x1
1000:2035  eb1c             JMP 0x1000:2053
LAB_1000_2038:
1000:2038  ff760e           PUSH word ptr [BP + 0xe]
1000:203b  8b460c           MOV AX,word ptr [BP + 0xc]
1000:203e  50               PUSH AX
1000:203f  8b560e           MOV DX,word ptr [BP + 0xe]
1000:2042  03460a           ADD AX,word ptr [BP + 0xa]
1000:2045  52               PUSH DX
1000:2046  50               PUSH AX
1000:2047  33c0             XOR AX,AX
1000:2049  50               PUSH AX
1000:204a  06               PUSH ES
1000:204b  ff7606           PUSH word ptr [BP + 0x6]
1000:204e  9a9e4c0010       CALLF 0x1000:4c9e
LAB_1000_2053:
1000:2053  8b4606           MOV AX,word ptr [BP + 0x6]
1000:2056  8b5608           MOV DX,word ptr [BP + 0x8]
LAB_1000_2059:
1000:2059  8be5             MOV SP,BP
1000:205b  5d               POP BP
1000:205c  ca0a00           RETF 0xa

; ==== lib_ios_1000_2060 ====
1000:2060  55               PUSH BP
1000:2061  8bec             MOV BP,SP
1000:2063  83ec10           SUB SP,0x10
1000:2066  57               PUSH DI
1000:2067  56               PUSH SI
1000:2068  8b760a           MOV SI,word ptr [BP + 0xa]
1000:206b  0bf6             OR SI,SI
1000:206d  7418             JZ 0x1000:2087
1000:206f  c45e06           LES BX,[BP + 0x6]
1000:2072  26c7074c1a       MOV word ptr ES:[BX],0x1a4c
1000:2077  26c747022010     MOV word ptr ES:[BX + 0x2],0x1020
1000:207d  8d4708           LEA AX,[BX + 0x8]
1000:2080  06               PUSH ES
1000:2081  50               PUSH AX
1000:2082  9a32140010       CALLF 0x1000:1432
LAB_1000_2087:
1000:2087  b82e00           MOV AX,0x2e
1000:208a  50               PUSH AX
1000:208b  9a76830010       CALLF 0x1000:8376
1000:2090  83c402           ADD SP,0x2
1000:2093  8946fc           MOV word ptr [BP + -0x4],AX
1000:2096  8956fe           MOV word ptr [BP + -0x2],DX
1000:2099  0bd0             OR DX,AX
1000:209b  740b             JZ 0x1000:20a8
1000:209d  ff76fe           PUSH word ptr [BP + -0x2]
1000:20a0  50               PUSH AX
1000:20a1  9ab41a0010       CALLF 0x1000:1ab4
1000:20a6  eb03             JMP 0x1000:20ab
LAB_1000_20a8:
1000:20a8  33c0             XOR AX,AX
1000:20aa  99               CWD
LAB_1000_20ab:
1000:20ab  8946f8           MOV word ptr [BP + -0x8],AX
1000:20ae  8956fa           MOV word ptr [BP + -0x6],DX
1000:20b1  52               PUSH DX
1000:20b2  50               PUSH AX
1000:20b3  33c0             XOR AX,AX
1000:20b5  50               PUSH AX
1000:20b6  ff7608           PUSH word ptr [BP + 0x8]
1000:20b9  ff7606           PUSH word ptr [BP + 0x6]
1000:20bc  9ab64f0010       CALLF 0x1000:4fb6
1000:20c1  c45e06           LES BX,[BP + 0x6]
1000:20c4  26c41f           LES BX,ES:[BX]
1000:20c7  268b5f02         MOV BX,word ptr ES:[BX + 0x2]
1000:20cb  c47e06           LES DI,[BP + 0x6]
1000:20ce  26c701481a       MOV word ptr ES:[BX + DI],0x1a48
1000:20d3  26c741022010     MOV word ptr ES:[BX + DI + 0x2],0x1020
1000:20d9  03df             ADD BX,DI
1000:20db  8bc7             MOV AX,DI
1000:20dd  26c747120100     MOV word ptr ES:[BX + 0x12],0x1
1000:20e3  8cc2             MOV DX,ES
1000:20e5  5e               POP SI
1000:20e6  5f               POP DI
1000:20e7  8be5             MOV SP,BP
1000:20e9  5d               POP BP
1000:20ea  ca0600           RETF 0x6

; ==== lib_ios_1000_20ee ====
1000:20ee  55               PUSH BP
1000:20ef  8bec             MOV BP,SP
1000:20f1  83ec18           SUB SP,0x18
1000:20f4  57               PUSH DI
1000:20f5  56               PUSH SI
1000:20f6  8b760a           MOV SI,word ptr [BP + 0xa]
1000:20f9  0bf6             OR SI,SI
1000:20fb  7418             JZ 0x1000:2115
1000:20fd  c45e06           LES BX,[BP + 0x6]
1000:2100  26c7074c1a       MOV word ptr ES:[BX],0x1a4c
1000:2105  26c747022010     MOV word ptr ES:[BX + 0x2],0x1020
1000:210b  8d4708           LEA AX,[BX + 0x8]
1000:210e  06               PUSH ES
1000:210f  50               PUSH AX
1000:2110  9a32140010       CALLF 0x1000:1432
LAB_1000_2115:
1000:2115  b82e00           MOV AX,0x2e
1000:2118  50               PUSH AX
1000:2119  9a76830010       CALLF 0x1000:8376
1000:211e  83c402           ADD SP,0x2
1000:2121  8946fc           MOV word ptr [BP + -0x4],AX
1000:2124  8956fe           MOV word ptr [BP + -0x2],DX
1000:2127  0bd0             OR DX,AX
1000:2129  740b             JZ 0x1000:2136
1000:212b  ff76fe           PUSH word ptr [BP + -0x2]
1000:212e  50               PUSH AX
1000:212f  9ab41a0010       CALLF 0x1000:1ab4
1000:2134  eb03             JMP 0x1000:2139
LAB_1000_2136:
1000:2136  33c0             XOR AX,AX
1000:2138  99               CWD
LAB_1000_2139:
1000:2139  8946f8           MOV word ptr [BP + -0x8],AX
1000:213c  8956fa           MOV word ptr [BP + -0x6],DX
1000:213f  52               PUSH DX
1000:2140  50               PUSH AX
1000:2141  33c0             XOR AX,AX
1000:2143  50               PUSH AX
1000:2144  ff7608           PUSH word ptr [BP + 0x8]
1000:2147  ff7606           PUSH word ptr [BP + 0x6]
1000:214a  9ab64f0010       CALLF 0x1000:4fb6
1000:214f  c45e06           LES BX,[BP + 0x6]
1000:2152  26c41f           LES BX,ES:[BX]
1000:2155  268b5f02         MOV BX,word ptr ES:[BX + 0x2]
1000:2159  c47e06           LES DI,[BP + 0x6]
1000:215c  26c701481a       MOV word ptr ES:[BX + DI],0x1a48
1000:2161  26c741022010     MOV word ptr ES:[BX + DI + 0x2],0x1020
1000:2167  03df             ADD BX,DI
1000:2169  26c747120100     MOV word ptr ES:[BX + 0x12],0x1
1000:216f  ff7612           PUSH word ptr [BP + 0x12]
1000:2172  ff7610           PUSH word ptr [BP + 0x10]
1000:2175  8b460e           MOV AX,word ptr [BP + 0xe]
1000:2178  0c01             OR AL,0x1
1000:217a  50               PUSH AX
1000:217b  ff760c           PUSH word ptr [BP + 0xc]
1000:217e  8bdf             MOV BX,DI
1000:2180  26c41f           LES BX,ES:[BX]
1000:2183  268b7f02         MOV DI,word ptr ES:[BX + 0x2]
1000:2187  c45e06           LES BX,[BP + 0x6]
1000:218a  26ff7106         PUSH word ptr ES:[BX + DI + 0x6]
1000:218e  26ff7104         PUSH word ptr ES:[BX + DI + 0x4]
1000:2192  9ada5e0010       CALLF 0x1000:5eda
1000:2197  0bd0             OR DX,AX
1000:2199  7512             JNZ 0x1000:21ad
1000:219b  c45e06           LES BX,[BP + 0x6]
1000:219e  26c41f           LES BX,ES:[BX]
1000:21a1  268b7f02         MOV DI,word ptr ES:[BX + 0x2]
1000:21a5  c45e06           LES BX,[BP + 0x6]
1000:21a8  2680490802       OR byte ptr ES:[BX + DI + 0x8],0x2
LAB_1000_21ad:
1000:21ad  8b4606           MOV AX,word ptr [BP + 0x6]
1000:21b0  8b5608           MOV DX,word ptr [BP + 0x8]
1000:21b3  5e               POP SI
1000:21b4  5f               POP DI
1000:21b5  8be5             MOV SP,BP
1000:21b7  5d               POP BP
1000:21b8  ca0e00           RETF 0xe

; ==== lib_ios_1000_21bc ====
1000:21bc  55               PUSH BP
1000:21bd  8bec             MOV BP,SP
1000:21bf  83ec10           SUB SP,0x10
1000:21c2  57               PUSH DI
1000:21c3  56               PUSH SI
1000:21c4  8b760a           MOV SI,word ptr [BP + 0xa]
1000:21c7  0bf6             OR SI,SI
1000:21c9  7418             JZ 0x1000:21e3
1000:21cb  c45e06           LES BX,[BP + 0x6]
1000:21ce  26c7074c1a       MOV word ptr ES:[BX],0x1a4c
1000:21d3  26c747022010     MOV word ptr ES:[BX + 0x2],0x1020
1000:21d9  8d4708           LEA AX,[BX + 0x8]
1000:21dc  06               PUSH ES
1000:21dd  50               PUSH AX
1000:21de  9a32140010       CALLF 0x1000:1432
LAB_1000_21e3:
1000:21e3  b82e00           MOV AX,0x2e
1000:21e6  50               PUSH AX
1000:21e7  9a76830010       CALLF 0x1000:8376
1000:21ec  83c402           ADD SP,0x2
1000:21ef  8946fc           MOV word ptr [BP + -0x4],AX
1000:21f2  8956fe           MOV word ptr [BP + -0x2],DX
1000:21f5  0bd0             OR DX,AX
1000:21f7  740f             JZ 0x1000:2208
1000:21f9  ff760c           PUSH word ptr [BP + 0xc]
1000:21fc  ff76fe           PUSH word ptr [BP + -0x2]
1000:21ff  50               PUSH AX
1000:2200  9ae61a0010       CALLF 0x1000:1ae6
1000:2205  eb04             JMP 0x1000:220b
LAB_1000_2208:
1000:2208  33c0             XOR AX,AX
1000:220a  99               CWD
LAB_1000_220b:
1000:220b  8946f8           MOV word ptr [BP + -0x8],AX
1000:220e  8956fa           MOV word ptr [BP + -0x6],DX
1000:2211  52               PUSH DX
1000:2212  50               PUSH AX
1000:2213  33c0             XOR AX,AX
1000:2215  50               PUSH AX
1000:2216  ff7608           PUSH word ptr [BP + 0x8]
1000:2219  ff7606           PUSH word ptr [BP + 0x6]
1000:221c  9ab64f0010       CALLF 0x1000:4fb6
1000:2221  c45e06           LES BX,[BP + 0x6]
1000:2224  26c41f           LES BX,ES:[BX]
1000:2227  268b5f02         MOV BX,word ptr ES:[BX + 0x2]
1000:222b  c47e06           LES DI,[BP + 0x6]
1000:222e  26c701481a       MOV word ptr ES:[BX + DI],0x1a48
1000:2233  26c741022010     MOV word ptr ES:[BX + DI + 0x2],0x1020
1000:2239  03df             ADD BX,DI
1000:223b  8bc7             MOV AX,DI
1000:223d  26c747120100     MOV word ptr ES:[BX + 0x12],0x1
1000:2243  8cc2             MOV DX,ES
1000:2245  5e               POP SI
1000:2246  5f               POP DI
1000:2247  8be5             MOV SP,BP
1000:2249  5d               POP BP
1000:224a  ca0800           RETF 0x8

; ==== lib_ios_1000_224e ====
1000:224e  55               PUSH BP
1000:224f  8bec             MOV BP,SP
1000:2251  83ec10           SUB SP,0x10
1000:2254  57               PUSH DI
1000:2255  56               PUSH SI
1000:2256  8b760a           MOV SI,word ptr [BP + 0xa]
1000:2259  0bf6             OR SI,SI
1000:225b  7418             JZ 0x1000:2275
1000:225d  c45e06           LES BX,[BP + 0x6]
1000:2260  26c7074c1a       MOV word ptr ES:[BX],0x1a4c
1000:2265  26c747022010     MOV word ptr ES:[BX + 0x2],0x1020
1000:226b  8d4708           LEA AX,[BX + 0x8]
1000:226e  06               PUSH ES
1000:226f  50               PUSH AX
1000:2270  9a32140010       CALLF 0x1000:1432
LAB_1000_2275:
1000:2275  b82e00           MOV AX,0x2e
1000:2278  50               PUSH AX
1000:2279  9a76830010       CALLF 0x1000:8376
1000:227e  83c402           ADD SP,0x2
1000:2281  8946fc           MOV word ptr [BP + -0x4],AX
1000:2284  8956fe           MOV word ptr [BP + -0x2],DX
1000:2287  0bd0             OR DX,AX
1000:2289  7417             JZ 0x1000:22a2
1000:228b  ff7612           PUSH word ptr [BP + 0x12]
1000:228e  ff7610           PUSH word ptr [BP + 0x10]
1000:2291  ff760e           PUSH word ptr [BP + 0xe]
1000:2294  ff760c           PUSH word ptr [BP + 0xc]
1000:2297  ff76fe           PUSH word ptr [BP + -0x2]
1000:229a  50               PUSH AX
1000:229b  9a1a1b0010       CALLF 0x1000:1b1a
1000:22a0  eb03             JMP 0x1000:22a5
LAB_1000_22a2:
1000:22a2  33c0             XOR AX,AX
1000:22a4  99               CWD
LAB_1000_22a5:
1000:22a5  8946f8           MOV word ptr [BP + -0x8],AX
1000:22a8  8956fa           MOV word ptr [BP + -0x6],DX
1000:22ab  52               PUSH DX
1000:22ac  50               PUSH AX
1000:22ad  33c0             XOR AX,AX
1000:22af  50               PUSH AX
1000:22b0  ff7608           PUSH word ptr [BP + 0x8]
1000:22b3  ff7606           PUSH word ptr [BP + 0x6]
1000:22b6  9ab64f0010       CALLF 0x1000:4fb6
1000:22bb  c45e06           LES BX,[BP + 0x6]
1000:22be  26c41f           LES BX,ES:[BX]
1000:22c1  268b5f02         MOV BX,word ptr ES:[BX + 0x2]
1000:22c5  c47e06           LES DI,[BP + 0x6]
1000:22c8  26c701481a       MOV word ptr ES:[BX + DI],0x1a48
1000:22cd  26c741022010     MOV word ptr ES:[BX + DI + 0x2],0x1020
1000:22d3  03df             ADD BX,DI
1000:22d5  8bc7             MOV AX,DI
1000:22d7  26c747120100     MOV word ptr ES:[BX + 0x12],0x1
1000:22dd  8cc2             MOV DX,ES
1000:22df  5e               POP SI
1000:22e0  5f               POP DI
1000:22e1  8be5             MOV SP,BP
1000:22e3  5d               POP BP
1000:22e4  ca0e00           RETF 0xe

; ==== ifstream_vbase_dtor ====
1000:22e8  55               PUSH BP
1000:22e9  8bec             MOV BP,SP
1000:22eb  56               PUSH SI
1000:22ec  c45e06           LES BX,[BP + 0x6]
1000:22ef  26c45ff8         LES BX,ES:[BX + -0x8]
1000:22f3  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:22f7  c45e06           LES BX,[BP + 0x6]
1000:22fa  26c740f8481a     MOV word ptr ES:[BX + SI + -0x8],0x1a48
1000:2300  26c740fa2010     MOV word ptr ES:[BX + SI + -0x6],0x1020
1000:2306  06               PUSH ES
1000:2307  53               PUSH BX
1000:2308  9ac0500010       CALLF 0x1000:50c0
1000:230d  5e               POP SI
1000:230e  8be5             MOV SP,BP
1000:2310  5d               POP BP
1000:2311  ca0400           RETF 0x4

; ==== lib_crt_1000_2314 ====
1000:2314  55               PUSH BP
1000:2315  8bec             MOV BP,SP
1000:2317  83ec24           SUB SP,0x24
1000:231a  56               PUSH SI
1000:231b  c45e06           LES BX,[BP + 0x6]
1000:231e  26c41f           LES BX,ES:[BX]
1000:2321  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:2325  c45e06           LES BX,[BP + 0x6]
1000:2328  26c45804         LES BX,ES:[BX + SI + 0x4]
1000:232c  26837f2aff       CMP word ptr ES:[BX + 0x2a],-0x1
1000:2331  7555             JNZ 0x1000:2388
1000:2333  c45e06           LES BX,[BP + 0x6]
1000:2336  26c41f           LES BX,ES:[BX]
1000:2339  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:233d  c45e06           LES BX,[BP + 0x6]
1000:2340  268b4004         MOV AX,word ptr ES:[BX + SI + 0x4]
1000:2344  268b5006         MOV DX,word ptr ES:[BX + SI + 0x6]
1000:2348  8946e6           MOV word ptr [BP + -0x1a],AX
1000:234b  8956e8           MOV word ptr [BP + -0x18],DX
1000:234e  8bd8             MOV BX,AX
1000:2350  8ec2             MOV ES,DX
1000:2352  268b0f           MOV CX,word ptr ES:[BX]
1000:2355  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:2359  894eee           MOV word ptr [BP + -0x12],CX
1000:235c  8976f0           MOV word ptr [BP + -0x10],SI
1000:235f  ff760e           PUSH word ptr [BP + 0xe]
1000:2362  ff760c           PUSH word ptr [BP + 0xc]
1000:2365  ff760a           PUSH word ptr [BP + 0xa]
1000:2368  52               PUSH DX
1000:2369  50               PUSH AX
1000:236a  8ec6             MOV ES,SI
1000:236c  8bd9             MOV BX,CX
1000:236e  26ff5f08         CALLF [BX + 0x8]
1000:2372  0bd0             OR DX,AX
1000:2374  7506             JNZ 0x1000:237c
1000:2376  b80100           MOV AX,0x1
1000:2379  eb03             JMP 0x1000:237e
LAB_1000_237c:
1000:237c  33c0             XOR AX,AX
LAB_1000_237e:
1000:237e  8946e4           MOV word ptr [BP + -0x1c],AX
1000:2381  8946ea           MOV word ptr [BP + -0x16],AX
1000:2384  0bc0             OR AX,AX
1000:2386  7418             JZ 0x1000:23a0
LAB_1000_2388:
1000:2388  c45e06           LES BX,[BP + 0x6]
1000:238b  26c41f           LES BX,ES:[BX]
1000:238e  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:2392  c45e06           LES BX,[BP + 0x6]
1000:2395  33c0             XOR AX,AX
1000:2397  2680480802       OR byte ptr ES:[BX + SI + 0x8],0x2
1000:239c  33d2             XOR DX,DX
1000:239e  eb15             JMP 0x1000:23b5
LAB_1000_23a0:
1000:23a0  c45e06           LES BX,[BP + 0x6]
1000:23a3  26c41f           LES BX,ES:[BX]
1000:23a6  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:23aa  c45e06           LES BX,[BP + 0x6]
1000:23ad  268b4004         MOV AX,word ptr ES:[BX + SI + 0x4]
1000:23b1  268b5006         MOV DX,word ptr ES:[BX + SI + 0x6]
LAB_1000_23b5:
1000:23b5  5e               POP SI
1000:23b6  8be5             MOV SP,BP
1000:23b8  5d               POP BP
1000:23b9  ca0a00           RETF 0xa

; ==== lib_crt_1000_23bc ====
1000:23bc  55               PUSH BP
1000:23bd  8bec             MOV BP,SP
1000:23bf  83ec10           SUB SP,0x10
1000:23c2  56               PUSH SI
1000:23c3  ff760a           PUSH word ptr [BP + 0xa]
1000:23c6  c45e06           LES BX,[BP + 0x6]
1000:23c9  26c41f           LES BX,ES:[BX]
1000:23cc  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:23d0  c45e06           LES BX,[BP + 0x6]
1000:23d3  26ff7006         PUSH word ptr ES:[BX + SI + 0x6]
1000:23d7  26ff7004         PUSH word ptr ES:[BX + SI + 0x4]
1000:23db  9a4e5e0010       CALLF 0x1000:5e4e
1000:23e0  0bd0             OR DX,AX
1000:23e2  7512             JNZ 0x1000:23f6
1000:23e4  c45e06           LES BX,[BP + 0x6]
1000:23e7  26c41f           LES BX,ES:[BX]
1000:23ea  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:23ee  c45e06           LES BX,[BP + 0x6]
1000:23f1  2680480802       OR byte ptr ES:[BX + SI + 0x8],0x2
LAB_1000_23f6:
1000:23f6  5e               POP SI
1000:23f7  8be5             MOV SP,BP
1000:23f9  5d               POP BP
1000:23fa  ca0600           RETF 0x6

; ==== lib_ios_1000_23fe ====
1000:23fe  55               PUSH BP
1000:23ff  8bec             MOV BP,SP
1000:2401  83ec20           SUB SP,0x20
1000:2404  56               PUSH SI
1000:2405  c45e06           LES BX,[BP + 0x6]
1000:2408  26c41f           LES BX,ES:[BX]
1000:240b  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:240f  c45e06           LES BX,[BP + 0x6]
1000:2412  26c45804         LES BX,ES:[BX + SI + 0x4]
1000:2416  26837f2aff       CMP word ptr ES:[BX + 0x2a],-0x1
1000:241b  753f             JNZ 0x1000:245c
1000:241d  ff7610           PUSH word ptr [BP + 0x10]
1000:2420  ff760e           PUSH word ptr [BP + 0xe]
1000:2423  8b460c           MOV AX,word ptr [BP + 0xc]
1000:2426  0c01             OR AL,0x1
1000:2428  50               PUSH AX
1000:2429  ff760a           PUSH word ptr [BP + 0xa]
1000:242c  c45e06           LES BX,[BP + 0x6]
1000:242f  26c41f           LES BX,ES:[BX]
1000:2432  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:2436  c45e06           LES BX,[BP + 0x6]
1000:2439  26ff7006         PUSH word ptr ES:[BX + SI + 0x6]
1000:243d  26ff7004         PUSH word ptr ES:[BX + SI + 0x4]
1000:2441  9ada5e0010       CALLF 0x1000:5eda
1000:2446  0bd0             OR DX,AX
1000:2448  7506             JNZ 0x1000:2450
1000:244a  b80100           MOV AX,0x1
1000:244d  eb03             JMP 0x1000:2452
LAB_1000_2450:
1000:2450  33c0             XOR AX,AX
LAB_1000_2452:
1000:2452  8946e4           MOV word ptr [BP + -0x1c],AX
1000:2455  8946e6           MOV word ptr [BP + -0x1a],AX
1000:2458  0bc0             OR AX,AX
1000:245a  7412             JZ 0x1000:246e
LAB_1000_245c:
1000:245c  c45e06           LES BX,[BP + 0x6]
1000:245f  26c41f           LES BX,ES:[BX]
1000:2462  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:2466  c45e06           LES BX,[BP + 0x6]
1000:2469  2680480802       OR byte ptr ES:[BX + SI + 0x8],0x2
LAB_1000_246e:
1000:246e  5e               POP SI
1000:246f  8be5             MOV SP,BP
1000:2471  5d               POP BP
1000:2472  ca0c00           RETF 0xc

; ==== lib_ios_1000_2476 ====
1000:2476  55               PUSH BP
1000:2477  8bec             MOV BP,SP
1000:2479  83ec10           SUB SP,0x10
1000:247c  56               PUSH SI
1000:247d  c45e06           LES BX,[BP + 0x6]
1000:2480  26c41f           LES BX,ES:[BX]
1000:2483  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:2487  c45e06           LES BX,[BP + 0x6]
1000:248a  26ff7006         PUSH word ptr ES:[BX + SI + 0x6]
1000:248e  26ff7004         PUSH word ptr ES:[BX + SI + 0x4]
1000:2492  9a9a1b0010       CALLF 0x1000:1b9a
1000:2497  0bd0             OR DX,AX
1000:2499  7415             JZ 0x1000:24b0
1000:249b  c45e06           LES BX,[BP + 0x6]
1000:249e  26c41f           LES BX,ES:[BX]
1000:24a1  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:24a5  c45e06           LES BX,[BP + 0x6]
1000:24a8  26c740080000     MOV word ptr ES:[BX + SI + 0x8],0x0
1000:24ae  eb12             JMP 0x1000:24c2
LAB_1000_24b0:
1000:24b0  c45e06           LES BX,[BP + 0x6]
1000:24b3  26c41f           LES BX,ES:[BX]
1000:24b6  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:24ba  c45e06           LES BX,[BP + 0x6]
1000:24bd  2680480802       OR byte ptr ES:[BX + SI + 0x8],0x2
LAB_1000_24c2:
1000:24c2  5e               POP SI
1000:24c3  8be5             MOV SP,BP
1000:24c5  5d               POP BP
1000:24c6  ca0400           RETF 0x4

; ==== lib_ios_1000_24ca ====
1000:24ca  55               PUSH BP
1000:24cb  8bec             MOV BP,SP
1000:24cd  83ec10           SUB SP,0x10
1000:24d0  57               PUSH DI
1000:24d1  56               PUSH SI
1000:24d2  8b760a           MOV SI,word ptr [BP + 0xa]
1000:24d5  0bf6             OR SI,SI
1000:24d7  7418             JZ 0x1000:24f1
1000:24d9  c45e06           LES BX,[BP + 0x6]
1000:24dc  26c707541a       MOV word ptr ES:[BX],0x1a54
1000:24e1  26c747022010     MOV word ptr ES:[BX + 0x2],0x1020
1000:24e7  8d4706           LEA AX,[BX + 0x6]
1000:24ea  06               PUSH ES
1000:24eb  50               PUSH AX
1000:24ec  9a32140010       CALLF 0x1000:1432
LAB_1000_24f1:
1000:24f1  b82e00           MOV AX,0x2e
1000:24f4  50               PUSH AX
1000:24f5  9a76830010       CALLF 0x1000:8376
1000:24fa  83c402           ADD SP,0x2
1000:24fd  8946fc           MOV word ptr [BP + -0x4],AX
1000:2500  8956fe           MOV word ptr [BP + -0x2],DX
1000:2503  0bd0             OR DX,AX
1000:2505  740b             JZ 0x1000:2512
1000:2507  ff76fe           PUSH word ptr [BP + -0x2]
1000:250a  50               PUSH AX
1000:250b  9ab41a0010       CALLF 0x1000:1ab4
1000:2510  eb03             JMP 0x1000:2515
LAB_1000_2512:
1000:2512  33c0             XOR AX,AX
1000:2514  99               CWD
LAB_1000_2515:
1000:2515  8946f8           MOV word ptr [BP + -0x8],AX
1000:2518  8956fa           MOV word ptr [BP + -0x6],DX
1000:251b  52               PUSH DX
1000:251c  50               PUSH AX
1000:251d  33c0             XOR AX,AX
1000:251f  50               PUSH AX
1000:2520  ff7608           PUSH word ptr [BP + 0x8]
1000:2523  ff7606           PUSH word ptr [BP + 0x6]
1000:2526  9a4c580010       CALLF 0x1000:584c
1000:252b  c45e06           LES BX,[BP + 0x6]
1000:252e  26c41f           LES BX,ES:[BX]
1000:2531  268b5f02         MOV BX,word ptr ES:[BX + 0x2]
1000:2535  c47e06           LES DI,[BP + 0x6]
1000:2538  26c701501a       MOV word ptr ES:[BX + DI],0x1a50
1000:253d  26c741022010     MOV word ptr ES:[BX + DI + 0x2],0x1020
1000:2543  03df             ADD BX,DI
1000:2545  8bc7             MOV AX,DI
1000:2547  26c747120100     MOV word ptr ES:[BX + 0x12],0x1
1000:254d  8cc2             MOV DX,ES
1000:254f  5e               POP SI
1000:2550  5f               POP DI
1000:2551  8be5             MOV SP,BP
1000:2553  5d               POP BP
1000:2554  ca0600           RETF 0x6

; ==== lib_ios_1000_2558 ====
1000:2558  55               PUSH BP
1000:2559  8bec             MOV BP,SP
1000:255b  83ec18           SUB SP,0x18
1000:255e  57               PUSH DI
1000:255f  56               PUSH SI
1000:2560  8b760a           MOV SI,word ptr [BP + 0xa]
1000:2563  0bf6             OR SI,SI
1000:2565  7418             JZ 0x1000:257f
1000:2567  c45e06           LES BX,[BP + 0x6]
1000:256a  26c707541a       MOV word ptr ES:[BX],0x1a54
1000:256f  26c747022010     MOV word ptr ES:[BX + 0x2],0x1020
1000:2575  8d4706           LEA AX,[BX + 0x6]
1000:2578  06               PUSH ES
1000:2579  50               PUSH AX
1000:257a  9a32140010       CALLF 0x1000:1432
LAB_1000_257f:
1000:257f  b82e00           MOV AX,0x2e
1000:2582  50               PUSH AX
1000:2583  9a76830010       CALLF 0x1000:8376
1000:2588  83c402           ADD SP,0x2
1000:258b  8946fc           MOV word ptr [BP + -0x4],AX
1000:258e  8956fe           MOV word ptr [BP + -0x2],DX
1000:2591  0bd0             OR DX,AX
1000:2593  740b             JZ 0x1000:25a0
1000:2595  ff76fe           PUSH word ptr [BP + -0x2]
1000:2598  50               PUSH AX
1000:2599  9ab41a0010       CALLF 0x1000:1ab4
1000:259e  eb03             JMP 0x1000:25a3
LAB_1000_25a0:
1000:25a0  33c0             XOR AX,AX
1000:25a2  99               CWD
LAB_1000_25a3:
1000:25a3  8946f8           MOV word ptr [BP + -0x8],AX
1000:25a6  8956fa           MOV word ptr [BP + -0x6],DX
1000:25a9  52               PUSH DX
1000:25aa  50               PUSH AX
1000:25ab  33c0             XOR AX,AX
1000:25ad  50               PUSH AX
1000:25ae  ff7608           PUSH word ptr [BP + 0x8]
1000:25b1  ff7606           PUSH word ptr [BP + 0x6]
1000:25b4  9a4c580010       CALLF 0x1000:584c
1000:25b9  c45e06           LES BX,[BP + 0x6]
1000:25bc  26c41f           LES BX,ES:[BX]
1000:25bf  268b5f02         MOV BX,word ptr ES:[BX + 0x2]
1000:25c3  c47e06           LES DI,[BP + 0x6]
1000:25c6  26c701501a       MOV word ptr ES:[BX + DI],0x1a50
1000:25cb  26c741022010     MOV word ptr ES:[BX + DI + 0x2],0x1020
1000:25d1  03df             ADD BX,DI
1000:25d3  26c747120100     MOV word ptr ES:[BX + 0x12],0x1
1000:25d9  ff7612           PUSH word ptr [BP + 0x12]
1000:25dc  ff7610           PUSH word ptr [BP + 0x10]
1000:25df  8b460e           MOV AX,word ptr [BP + 0xe]
1000:25e2  0c02             OR AL,0x2
1000:25e4  50               PUSH AX
1000:25e5  ff760c           PUSH word ptr [BP + 0xc]
1000:25e8  8bdf             MOV BX,DI
1000:25ea  26c41f           LES BX,ES:[BX]
1000:25ed  268b7f02         MOV DI,word ptr ES:[BX + 0x2]
1000:25f1  c45e06           LES BX,[BP + 0x6]
1000:25f4  26ff7106         PUSH word ptr ES:[BX + DI + 0x6]
1000:25f8  26ff7104         PUSH word ptr ES:[BX + DI + 0x4]
1000:25fc  9ada5e0010       CALLF 0x1000:5eda
1000:2601  0bd0             OR DX,AX
1000:2603  7512             JNZ 0x1000:2617
1000:2605  c45e06           LES BX,[BP + 0x6]
1000:2608  26c41f           LES BX,ES:[BX]
1000:260b  268b7f02         MOV DI,word ptr ES:[BX + 0x2]
1000:260f  c45e06           LES BX,[BP + 0x6]
1000:2612  2680490802       OR byte ptr ES:[BX + DI + 0x8],0x2
LAB_1000_2617:
1000:2617  8b4606           MOV AX,word ptr [BP + 0x6]
1000:261a  8b5608           MOV DX,word ptr [BP + 0x8]
1000:261d  5e               POP SI
1000:261e  5f               POP DI
1000:261f  8be5             MOV SP,BP
1000:2621  5d               POP BP
1000:2622  ca0e00           RETF 0xe

; ==== lib_ios_1000_2626 ====
1000:2626  55               PUSH BP
1000:2627  8bec             MOV BP,SP
1000:2629  83ec10           SUB SP,0x10
1000:262c  57               PUSH DI
1000:262d  56               PUSH SI
1000:262e  8b760a           MOV SI,word ptr [BP + 0xa]
1000:2631  0bf6             OR SI,SI
1000:2633  7418             JZ 0x1000:264d
1000:2635  c45e06           LES BX,[BP + 0x6]
1000:2638  26c707541a       MOV word ptr ES:[BX],0x1a54
1000:263d  26c747022010     MOV word ptr ES:[BX + 0x2],0x1020
1000:2643  8d4706           LEA AX,[BX + 0x6]
1000:2646  06               PUSH ES
1000:2647  50               PUSH AX
1000:2648  9a32140010       CALLF 0x1000:1432
LAB_1000_264d:
1000:264d  b82e00           MOV AX,0x2e
1000:2650  50               PUSH AX
1000:2651  9a76830010       CALLF 0x1000:8376
1000:2656  83c402           ADD SP,0x2
1000:2659  8946fc           MOV word ptr [BP + -0x4],AX
1000:265c  8956fe           MOV word ptr [BP + -0x2],DX
1000:265f  0bd0             OR DX,AX
1000:2661  740f             JZ 0x1000:2672
1000:2663  ff760c           PUSH word ptr [BP + 0xc]
1000:2666  ff76fe           PUSH word ptr [BP + -0x2]
1000:2669  50               PUSH AX
1000:266a  9ae61a0010       CALLF 0x1000:1ae6
1000:266f  eb04             JMP 0x1000:2675
LAB_1000_2672:
1000:2672  33c0             XOR AX,AX
1000:2674  99               CWD
LAB_1000_2675:
1000:2675  8946f8           MOV word ptr [BP + -0x8],AX
1000:2678  8956fa           MOV word ptr [BP + -0x6],DX
1000:267b  52               PUSH DX
1000:267c  50               PUSH AX
1000:267d  33c0             XOR AX,AX
1000:267f  50               PUSH AX
1000:2680  ff7608           PUSH word ptr [BP + 0x8]
1000:2683  ff7606           PUSH word ptr [BP + 0x6]
1000:2686  9a4c580010       CALLF 0x1000:584c
1000:268b  c45e06           LES BX,[BP + 0x6]
1000:268e  26c41f           LES BX,ES:[BX]
1000:2691  268b5f02         MOV BX,word ptr ES:[BX + 0x2]
1000:2695  c47e06           LES DI,[BP + 0x6]
1000:2698  26c701501a       MOV word ptr ES:[BX + DI],0x1a50
1000:269d  26c741022010     MOV word ptr ES:[BX + DI + 0x2],0x1020
1000:26a3  03df             ADD BX,DI
1000:26a5  8bc7             MOV AX,DI
1000:26a7  26c747120100     MOV word ptr ES:[BX + 0x12],0x1
1000:26ad  8cc2             MOV DX,ES
1000:26af  5e               POP SI
1000:26b0  5f               POP DI
1000:26b1  8be5             MOV SP,BP
1000:26b3  5d               POP BP
1000:26b4  ca0800           RETF 0x8

; ==== lib_ios_1000_26b8 ====
1000:26b8  55               PUSH BP
1000:26b9  8bec             MOV BP,SP
1000:26bb  83ec10           SUB SP,0x10
1000:26be  57               PUSH DI
1000:26bf  56               PUSH SI
1000:26c0  8b760a           MOV SI,word ptr [BP + 0xa]
1000:26c3  0bf6             OR SI,SI
1000:26c5  7418             JZ 0x1000:26df
1000:26c7  c45e06           LES BX,[BP + 0x6]
1000:26ca  26c707541a       MOV word ptr ES:[BX],0x1a54
1000:26cf  26c747022010     MOV word ptr ES:[BX + 0x2],0x1020
1000:26d5  8d4706           LEA AX,[BX + 0x6]
1000:26d8  06               PUSH ES
1000:26d9  50               PUSH AX
1000:26da  9a32140010       CALLF 0x1000:1432
LAB_1000_26df:
1000:26df  b82e00           MOV AX,0x2e
1000:26e2  50               PUSH AX
1000:26e3  9a76830010       CALLF 0x1000:8376
1000:26e8  83c402           ADD SP,0x2
1000:26eb  8946fc           MOV word ptr [BP + -0x4],AX
1000:26ee  8956fe           MOV word ptr [BP + -0x2],DX
1000:26f1  0bd0             OR DX,AX
1000:26f3  7417             JZ 0x1000:270c
1000:26f5  ff7612           PUSH word ptr [BP + 0x12]
1000:26f8  ff7610           PUSH word ptr [BP + 0x10]
1000:26fb  ff760e           PUSH word ptr [BP + 0xe]
1000:26fe  ff760c           PUSH word ptr [BP + 0xc]
1000:2701  ff76fe           PUSH word ptr [BP + -0x2]
1000:2704  50               PUSH AX
1000:2705  9a1a1b0010       CALLF 0x1000:1b1a
1000:270a  eb03             JMP 0x1000:270f
LAB_1000_270c:
1000:270c  33c0             XOR AX,AX
1000:270e  99               CWD
LAB_1000_270f:
1000:270f  8946f8           MOV word ptr [BP + -0x8],AX
1000:2712  8956fa           MOV word ptr [BP + -0x6],DX
1000:2715  52               PUSH DX
1000:2716  50               PUSH AX
1000:2717  33c0             XOR AX,AX
1000:2719  50               PUSH AX
1000:271a  ff7608           PUSH word ptr [BP + 0x8]
1000:271d  ff7606           PUSH word ptr [BP + 0x6]
1000:2720  9a4c580010       CALLF 0x1000:584c
1000:2725  c45e06           LES BX,[BP + 0x6]
1000:2728  26c41f           LES BX,ES:[BX]
1000:272b  268b5f02         MOV BX,word ptr ES:[BX + 0x2]
1000:272f  c47e06           LES DI,[BP + 0x6]
1000:2732  26c701501a       MOV word ptr ES:[BX + DI],0x1a50
1000:2737  26c741022010     MOV word ptr ES:[BX + DI + 0x2],0x1020
1000:273d  03df             ADD BX,DI
1000:273f  8bc7             MOV AX,DI
1000:2741  26c747120100     MOV word ptr ES:[BX + 0x12],0x1
1000:2747  8cc2             MOV DX,ES
1000:2749  5e               POP SI
1000:274a  5f               POP DI
1000:274b  8be5             MOV SP,BP
1000:274d  5d               POP BP
1000:274e  ca0e00           RETF 0xe

; ==== ofstream_vbase_dtor ====
1000:2752  55               PUSH BP
1000:2753  8bec             MOV BP,SP
1000:2755  56               PUSH SI
1000:2756  c45e06           LES BX,[BP + 0x6]
1000:2759  26c45ffa         LES BX,ES:[BX + -0x6]
1000:275d  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:2761  c45e06           LES BX,[BP + 0x6]
1000:2764  26c740fa501a     MOV word ptr ES:[BX + SI + -0x6],0x1a50
1000:276a  26c740fc2010     MOV word ptr ES:[BX + SI + -0x4],0x1020
1000:2770  06               PUSH ES
1000:2771  53               PUSH BX
1000:2772  9a2c590010       CALLF 0x1000:592c
1000:2777  5e               POP SI
1000:2778  8be5             MOV SP,BP
1000:277a  5d               POP BP
1000:277b  ca0400           RETF 0x4

; ==== lib_crt_1000_277e ====
1000:277e  55               PUSH BP
1000:277f  8bec             MOV BP,SP
1000:2781  83ec24           SUB SP,0x24
1000:2784  56               PUSH SI
1000:2785  c45e06           LES BX,[BP + 0x6]
1000:2788  26c41f           LES BX,ES:[BX]
1000:278b  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:278f  c45e06           LES BX,[BP + 0x6]
1000:2792  26c45804         LES BX,ES:[BX + SI + 0x4]
1000:2796  26837f2aff       CMP word ptr ES:[BX + 0x2a],-0x1
1000:279b  7555             JNZ 0x1000:27f2
1000:279d  c45e06           LES BX,[BP + 0x6]
1000:27a0  26c41f           LES BX,ES:[BX]
1000:27a3  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:27a7  c45e06           LES BX,[BP + 0x6]
1000:27aa  268b4004         MOV AX,word ptr ES:[BX + SI + 0x4]
1000:27ae  268b5006         MOV DX,word ptr ES:[BX + SI + 0x6]
1000:27b2  8946e6           MOV word ptr [BP + -0x1a],AX
1000:27b5  8956e8           MOV word ptr [BP + -0x18],DX
1000:27b8  8bd8             MOV BX,AX
1000:27ba  8ec2             MOV ES,DX
1000:27bc  268b0f           MOV CX,word ptr ES:[BX]
1000:27bf  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:27c3  894eee           MOV word ptr [BP + -0x12],CX
1000:27c6  8976f0           MOV word ptr [BP + -0x10],SI
1000:27c9  ff760e           PUSH word ptr [BP + 0xe]
1000:27cc  ff760c           PUSH word ptr [BP + 0xc]
1000:27cf  ff760a           PUSH word ptr [BP + 0xa]
1000:27d2  52               PUSH DX
1000:27d3  50               PUSH AX
1000:27d4  8ec6             MOV ES,SI
1000:27d6  8bd9             MOV BX,CX
1000:27d8  26ff5f08         CALLF [BX + 0x8]
1000:27dc  0bd0             OR DX,AX
1000:27de  7506             JNZ 0x1000:27e6
1000:27e0  b80100           MOV AX,0x1
1000:27e3  eb03             JMP 0x1000:27e8
LAB_1000_27e6:
1000:27e6  33c0             XOR AX,AX
LAB_1000_27e8:
1000:27e8  8946e4           MOV word ptr [BP + -0x1c],AX
1000:27eb  8946ea           MOV word ptr [BP + -0x16],AX
1000:27ee  0bc0             OR AX,AX
1000:27f0  7418             JZ 0x1000:280a
LAB_1000_27f2:
1000:27f2  c45e06           LES BX,[BP + 0x6]
1000:27f5  26c41f           LES BX,ES:[BX]
1000:27f8  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:27fc  c45e06           LES BX,[BP + 0x6]
1000:27ff  33c0             XOR AX,AX
1000:2801  2680480802       OR byte ptr ES:[BX + SI + 0x8],0x2
1000:2806  33d2             XOR DX,DX
1000:2808  eb15             JMP 0x1000:281f
LAB_1000_280a:
1000:280a  c45e06           LES BX,[BP + 0x6]
1000:280d  26c41f           LES BX,ES:[BX]
1000:2810  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:2814  c45e06           LES BX,[BP + 0x6]
1000:2817  268b4004         MOV AX,word ptr ES:[BX + SI + 0x4]
1000:281b  268b5006         MOV DX,word ptr ES:[BX + SI + 0x6]
LAB_1000_281f:
1000:281f  5e               POP SI
1000:2820  8be5             MOV SP,BP
1000:2822  5d               POP BP
1000:2823  ca0a00           RETF 0xa

; ==== lib_crt_1000_2826 ====
1000:2826  55               PUSH BP
1000:2827  8bec             MOV BP,SP
1000:2829  83ec10           SUB SP,0x10
1000:282c  56               PUSH SI
1000:282d  ff760a           PUSH word ptr [BP + 0xa]
1000:2830  c45e06           LES BX,[BP + 0x6]
1000:2833  26c41f           LES BX,ES:[BX]
1000:2836  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:283a  c45e06           LES BX,[BP + 0x6]
1000:283d  26ff7006         PUSH word ptr ES:[BX + SI + 0x6]
1000:2841  26ff7004         PUSH word ptr ES:[BX + SI + 0x4]
1000:2845  9a4e5e0010       CALLF 0x1000:5e4e
1000:284a  0bd0             OR DX,AX
1000:284c  7512             JNZ 0x1000:2860
1000:284e  c45e06           LES BX,[BP + 0x6]
1000:2851  26c41f           LES BX,ES:[BX]
1000:2854  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:2858  c45e06           LES BX,[BP + 0x6]
1000:285b  2680480802       OR byte ptr ES:[BX + SI + 0x8],0x2
LAB_1000_2860:
1000:2860  5e               POP SI
1000:2861  8be5             MOV SP,BP
1000:2863  5d               POP BP
1000:2864  ca0600           RETF 0x6

; ==== lib_ios_1000_2868 ====
1000:2868  55               PUSH BP
1000:2869  8bec             MOV BP,SP
1000:286b  83ec20           SUB SP,0x20
1000:286e  56               PUSH SI
1000:286f  c45e06           LES BX,[BP + 0x6]
1000:2872  26c41f           LES BX,ES:[BX]
1000:2875  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:2879  c45e06           LES BX,[BP + 0x6]
1000:287c  26c45804         LES BX,ES:[BX + SI + 0x4]
1000:2880  26837f2aff       CMP word ptr ES:[BX + 0x2a],-0x1
1000:2885  753f             JNZ 0x1000:28c6
1000:2887  ff7610           PUSH word ptr [BP + 0x10]
1000:288a  ff760e           PUSH word ptr [BP + 0xe]
1000:288d  8b460c           MOV AX,word ptr [BP + 0xc]
1000:2890  0c02             OR AL,0x2
1000:2892  50               PUSH AX
1000:2893  ff760a           PUSH word ptr [BP + 0xa]
1000:2896  c45e06           LES BX,[BP + 0x6]
1000:2899  26c41f           LES BX,ES:[BX]
1000:289c  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:28a0  c45e06           LES BX,[BP + 0x6]
1000:28a3  26ff7006         PUSH word ptr ES:[BX + SI + 0x6]
1000:28a7  26ff7004         PUSH word ptr ES:[BX + SI + 0x4]
1000:28ab  9ada5e0010       CALLF 0x1000:5eda
1000:28b0  0bd0             OR DX,AX
1000:28b2  7506             JNZ 0x1000:28ba
1000:28b4  b80100           MOV AX,0x1
1000:28b7  eb03             JMP 0x1000:28bc
LAB_1000_28ba:
1000:28ba  33c0             XOR AX,AX
LAB_1000_28bc:
1000:28bc  8946e4           MOV word ptr [BP + -0x1c],AX
1000:28bf  8946e6           MOV word ptr [BP + -0x1a],AX
1000:28c2  0bc0             OR AX,AX
1000:28c4  7412             JZ 0x1000:28d8
LAB_1000_28c6:
1000:28c6  c45e06           LES BX,[BP + 0x6]
1000:28c9  26c41f           LES BX,ES:[BX]
1000:28cc  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:28d0  c45e06           LES BX,[BP + 0x6]
1000:28d3  2680480802       OR byte ptr ES:[BX + SI + 0x8],0x2
LAB_1000_28d8:
1000:28d8  5e               POP SI
1000:28d9  8be5             MOV SP,BP
1000:28db  5d               POP BP
1000:28dc  ca0c00           RETF 0xc

; ==== lib_ios_1000_28e0 ====
1000:28e0  55               PUSH BP
1000:28e1  8bec             MOV BP,SP
1000:28e3  83ec10           SUB SP,0x10
1000:28e6  56               PUSH SI
1000:28e7  c45e06           LES BX,[BP + 0x6]
1000:28ea  26c41f           LES BX,ES:[BX]
1000:28ed  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:28f1  c45e06           LES BX,[BP + 0x6]
1000:28f4  26ff7006         PUSH word ptr ES:[BX + SI + 0x6]
1000:28f8  26ff7004         PUSH word ptr ES:[BX + SI + 0x4]
1000:28fc  9a9a1b0010       CALLF 0x1000:1b9a
1000:2901  0bd0             OR DX,AX
1000:2903  7415             JZ 0x1000:291a
1000:2905  c45e06           LES BX,[BP + 0x6]
1000:2908  26c41f           LES BX,ES:[BX]
1000:290b  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:290f  c45e06           LES BX,[BP + 0x6]
1000:2912  26c740080000     MOV word ptr ES:[BX + SI + 0x8],0x0
1000:2918  eb12             JMP 0x1000:292c
LAB_1000_291a:
1000:291a  c45e06           LES BX,[BP + 0x6]
1000:291d  26c41f           LES BX,ES:[BX]
1000:2920  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:2924  c45e06           LES BX,[BP + 0x6]
1000:2927  2680480802       OR byte ptr ES:[BX + SI + 0x8],0x2
LAB_1000_292c:
1000:292c  5e               POP SI
1000:292d  8be5             MOV SP,BP
1000:292f  5d               POP BP
1000:2930  ca0400           RETF 0x4

; ==== lib_crt_1000_2934 ====
1000:2934  8cd8             MOV AX,DS
1000:2936  90               NOP
1000:2937  45               INC BP
1000:2938  55               PUSH BP
1000:2939  8bec             MOV BP,SP
1000:293b  1e               PUSH DS
1000:293c  8ed8             MOV DS,AX
1000:293e  ff36760a         PUSH word ptr [0xa76]
1000:2942  ff36740a         PUSH word ptr [0xa74]
1000:2946  ff367a0a         PUSH word ptr [0xa7a]
1000:294a  ff36780a         PUSH word ptr [0xa78]
1000:294e  ff367c0a         PUSH word ptr [0xa7c]
1000:2952  9a00000810       CALLF 0x1008:0000
1000:2957  83ed02           SUB BP,0x2
1000:295a  8be5             MOV SP,BP
1000:295c  1f               POP DS
1000:295d  5d               POP BP
1000:295e  4d               DEC BP
1000:295f  cb               RETF

; ==== _dos_getvect ====
1000:2960  8cd8             MOV AX,DS
1000:2962  90               NOP
1000:2963  45               INC BP
1000:2964  55               PUSH BP
1000:2965  8bec             MOV BP,SP
1000:2967  1e               PUSH DS
1000:2968  8ed8             MOV DS,AX
1000:296a  b80035           MOV AX,0x3500
1000:296d  2ef70622050100   TEST word ptr CS:[0x522],0x1
1000:2974  7407             JZ 0x1000:297d
1000:2976  9a6000f012       CALLF 0x12f0:0060
1000:297b  eb02             JMP 0x1000:297f
LAB_1000_297d:
1000:297d  cd21             INT 0x21
LAB_1000_297f:
1000:297f  891ef00b         MOV word ptr [0xbf0],BX
1000:2983  8c06f20b         MOV word ptr [0xbf2],ES
1000:2987  0e               PUSH CS
1000:2988  1f               POP DS
1000:2989  b80025           MOV AX,0x2500
1000:298c  baa62d           MOV DX,0x2da6
1000:298f  2ef70622050100   TEST word ptr CS:[0x522],0x1
1000:2996  7407             JZ 0x1000:299f
1000:2998  9a6000f012       CALLF 0x12f0:0060
1000:299d  eb02             JMP 0x1000:29a1
LAB_1000_299f:
1000:299f  cd21             INT 0x21
LAB_1000_29a1:
1000:29a1  0e               PUSH CS
1000:29a2  e8ef37           CALL 0x1000:6194
1000:29a5  8ed8             MOV DS,AX
1000:29a7  8b0ef60e         MOV CX,word ptr [0xef6]
1000:29ab  e329             JCXZ 0x1000:29d6
1000:29ad  8e06040c         MOV ES,word ptr [0xc04]
1000:29b1  268b362c00       MOV SI,word ptr ES:[0x2c]
1000:29b6  a1f80e           MOV AX,[0xef8]
1000:29b9  8b16fa0e         MOV DX,word ptr [0xefa]
1000:29bd  33db             XOR BX,BX
1000:29bf  ff1ef40e         CALLF [0xef4]
1000:29c3  7303             JNC 0x1000:29c8
1000:29c5  e93e37           JMP 0x1000:6106
LAB_1000_29c8:
1000:29c8  a1fc0e           MOV AX,[0xefc]
1000:29cb  8b16fe0e         MOV DX,word ptr [0xefe]
1000:29cf  bb0300           MOV BX,0x3
1000:29d2  ff1ef40e         CALLF [0xef4]
LAB_1000_29d6:
1000:29d6  8e06040c         MOV ES,word ptr [0xc04]
1000:29da  268b0e2c00       MOV CX,word ptr ES:[0x2c]
1000:29df  e33e             JCXZ 0x1000:2a1f
1000:29e1  8ec1             MOV ES,CX
1000:29e3  33ff             XOR DI,DI
LAB_1000_29e5:
1000:29e5  26803d00         CMP byte ptr ES:[DI],0x0
1000:29e9  7434             JZ 0x1000:2a1f
1000:29eb  b90d00           MOV CX,0xd
1000:29ee  bee20b           MOV SI,0xbe2
1000:29f1  f3a6             CMPSB.REPE ES:DI,SI
1000:29f3  740b             JZ 0x1000:2a00
1000:29f5  b9ff7f           MOV CX,0x7fff
1000:29f8  33c0             XOR AX,AX
1000:29fa  f2ae             SCASB.REPNE ES:DI
1000:29fc  7521             JNZ 0x1000:2a1f
1000:29fe  ebe5             JMP 0x1000:29e5
LAB_1000_2a00:
1000:2a00  06               PUSH ES
1000:2a01  1e               PUSH DS
1000:2a02  07               POP ES
1000:2a03  1f               POP DS
1000:2a04  8bf7             MOV SI,DI
1000:2a06  bf160c           MOV DI,0xc16
1000:2a09  b104             MOV CL,0x4
LAB_1000_2a0b:
1000:2a0b  ac               LODSB SI
1000:2a0c  2c41             SUB AL,0x41
1000:2a0e  720d             JC 0x1000:2a1d
1000:2a10  d2e0             SHL AL,CL
1000:2a12  92               XCHG AX,DX
1000:2a13  ac               LODSB SI
1000:2a14  2c41             SUB AL,0x41
1000:2a16  7205             JC 0x1000:2a1d
1000:2a18  0ac2             OR AL,DL
1000:2a1a  aa               STOSB ES:DI
1000:2a1b  ebee             JMP 0x1000:2a0b
LAB_1000_2a1d:
1000:2a1d  06               PUSH ES
1000:2a1e  1f               POP DS
LAB_1000_2a1f:
1000:2a1f  be080f           MOV SI,0xf08
1000:2a22  bf080f           MOV DI,0xf08
1000:2a25  e8e200           CALL 0x1000:2b0a
1000:2a28  be000f           MOV SI,0xf00
1000:2a2b  bf080f           MOV DI,0xf08
1000:2a2e  e8d900           CALL 0x1000:2b0a
1000:2a31  beee0e           MOV SI,0xeee
1000:2a34  bff20e           MOV DI,0xef2
1000:2a37  e8d000           CALL 0x1000:2b0a
1000:2a3a  83ed02           SUB BP,0x2
1000:2a3d  8be5             MOV SP,BP
1000:2a3f  1f               POP DS
1000:2a40  5d               POP BP
1000:2a41  4d               DEC BP
1000:2a42  cb               RETF

; ==== lib_dos_1000_2a43 ====
1000:2a43  8cd8             MOV AX,DS
1000:2a45  90               NOP
1000:2a46  45               INC BP
1000:2a47  55               PUSH BP
1000:2a48  8bec             MOV BP,SP
1000:2a4a  1e               PUSH DS
1000:2a4b  8ed8             MOV DS,AX
1000:2a4d  33c9             XOR CX,CX
1000:2a4f  eb2f             JMP 0x1000:2a80

; ==== FUN_1000_2a51 ====
1000:2a51  8cd8             MOV AX,DS
1000:2a53  90               NOP
1000:2a54  45               INC BP
1000:2a55  55               PUSH BP
1000:2a56  8bec             MOV BP,SP
1000:2a58  1e               PUSH DS
1000:2a59  8ed8             MOV DS,AX
1000:2a5b  b90100           MOV CX,0x1
1000:2a5e  eb20             JMP 0x1000:2a80

; ==== FUN_1000_2a60 ====
1000:2a60  8cd8             MOV AX,DS
1000:2a62  90               NOP
1000:2a63  45               INC BP
1000:2a64  55               PUSH BP
1000:2a65  8bec             MOV BP,SP
1000:2a67  1e               PUSH DS
1000:2a68  8ed8             MOV DS,AX
1000:2a6a  56               PUSH SI
1000:2a6b  57               PUSH DI
1000:2a6c  b90001           MOV CX,0x100
1000:2a6f  eb0f             JMP 0x1000:2a80

; ==== FUN_1000_2a71 ====
1000:2a71  8cd8             MOV AX,DS
1000:2a73  90               NOP
1000:2a74  45               INC BP
1000:2a75  55               PUSH BP
1000:2a76  8bec             MOV BP,SP
1000:2a78  1e               PUSH DS
1000:2a79  8ed8             MOV DS,AX
1000:2a7b  56               PUSH SI
1000:2a7c  57               PUSH DI
1000:2a7d  b90101           MOV CX,0x101
LAB_1000_2a80:
1000:2a80  882e4f0c         MOV byte ptr [0xc4f],CH
1000:2a84  51               PUSH CX
1000:2a85  0ac9             OR CL,CL
1000:2a87  751c             JNZ 0x1000:2aa5
1000:2a89  be5a28           MOV SI,0x285a
1000:2a8c  bf4629           MOV DI,0x2946
1000:2a8f  e87800           CALL 0x1000:2b0a
1000:2a92  be080f           MOV SI,0xf08
1000:2a95  bf0c0f           MOV DI,0xf0c
1000:2a98  e86f00           CALL 0x1000:2b0a
1000:2a9b  8b7606           MOV SI,word ptr [BP + 0x6]
1000:2a9e  56               PUSH SI
1000:2a9f  e85836           CALL 0x1000:60fa
1000:2aa2  83c402           ADD SP,0x2
LAB_1000_2aa5:
1000:2aa5  be0c0f           MOV SI,0xf0c
1000:2aa8  bf0c0f           MOV DI,0xf0c
1000:2aab  e85c00           CALL 0x1000:2b0a
1000:2aae  be0c0f           MOV SI,0xf0c
1000:2ab1  bf0c0f           MOV DI,0xf0c
1000:2ab4  e85300           CALL 0x1000:2b0a
1000:2ab7  e82700           CALL 0x1000:2ae1
1000:2aba  58               POP AX
1000:2abb  0ae4             OR AH,AH
1000:2abd  7517             JNZ 0x1000:2ad6
1000:2abf  8b4606           MOV AX,word ptr [BP + 0x6]
1000:2ac2  b44c             MOV AH,0x4c
1000:2ac4  2ef70622050100   TEST word ptr CS:[0x522],0x1
1000:2acb  7407             JZ 0x1000:2ad4
1000:2acd  9a6000f012       CALLF 0x12f0:0060
1000:2ad2  eb02             JMP 0x1000:2ad6
LAB_1000_2ad4:
1000:2ad4  cd21             INT 0x21
LAB_1000_2ad6:
1000:2ad6  5f               POP DI
1000:2ad7  5e               POP SI
1000:2ad8  83ed02           SUB BP,0x2
1000:2adb  8be5             MOV SP,BP
1000:2add  1f               POP DS
1000:2ade  5d               POP BP
1000:2adf  4d               DEC BP
1000:2ae0  cb               RETF

; ==== lib_dos_1000_2ae1 ====
1000:2ae1  8b0ef60e         MOV CX,word ptr [0xef6]
1000:2ae5  e307             JCXZ 0x1000:2aee
1000:2ae7  bb0200           MOV BX,0x2
1000:2aea  ff1ef40e         CALLF [0xef4]
LAB_1000_2aee:
1000:2aee  1e               PUSH DS
1000:2aef  c516f00b         LDS DX,[0xbf0]
1000:2af3  b80025           MOV AX,0x2500
1000:2af6  2ef70622050100   TEST word ptr CS:[0x522],0x1
1000:2afd  7407             JZ 0x1000:2b06
1000:2aff  9a6000f012       CALLF 0x12f0:0060
1000:2b04  eb02             JMP 0x1000:2b08
LAB_1000_2b06:
1000:2b06  cd21             INT 0x21
LAB_1000_2b08:
1000:2b08  1f               POP DS
1000:2b09  c3               RET

; ==== lib_crt_1000_2b0a ====
1000:2b0a  3bf7             CMP SI,DI
1000:2b0c  730e             JNC 0x1000:2b1c
1000:2b0e  83ef04           SUB DI,0x4
1000:2b11  8b05             MOV AX,word ptr [DI]
1000:2b13  0b4502           OR AX,word ptr [DI + 0x2]
1000:2b16  74f2             JZ 0x1000:2b0a
1000:2b18  ff1d             CALLF [DI]
1000:2b1a  ebee             JMP 0x1000:2b0a
LAB_1000_2b1c:
1000:2b1c  c3               RET

; ==== lib_crt_1000_2b1e ====
1000:2b1e  8cd8             MOV AX,DS
1000:2b20  90               NOP
1000:2b21  45               INC BP
1000:2b22  55               PUSH BP
1000:2b23  8bec             MOV BP,SP
1000:2b25  1e               PUSH DS
1000:2b26  8ed8             MOV DS,AX
1000:2b28  b8fc00           MOV AX,0xfc
1000:2b2b  50               PUSH AX
1000:2b2c  0e               PUSH CS
1000:2b2d  e8f902           CALL 0x1000:2e29
1000:2b30  b8ff00           MOV AX,0xff
1000:2b33  50               PUSH AX
1000:2b34  0e               PUSH CS
1000:2b35  e8f102           CALL 0x1000:2e29
1000:2b38  83ed02           SUB BP,0x2
1000:2b3b  8be5             MOV SP,BP
1000:2b3d  1f               POP DS
1000:2b3e  5d               POP BP
1000:2b3f  4d               DEC BP
1000:2b40  cb               RETF

; ==== FUN_1000_2cec ====
1000:2cec  8cd8             MOV AX,DS
1000:2cee  90               NOP
1000:2cef  45               INC BP
1000:2cf0  55               PUSH BP
1000:2cf1  8bec             MOV BP,SP
1000:2cf3  1e               PUSH DS
1000:2cf4  8ed8             MOV DS,AX
1000:2cf6  83ec06           SUB SP,0x6
1000:2cf9  1e               PUSH DS
1000:2cfa  9a7800f012       CALLF 0x12f0:0078
1000:2cff  0bc0             OR AX,AX
1000:2d01  7403             JZ 0x1000:2d06
1000:2d03  ba0000           MOV DX,0x0
LAB_1000_2d06:
1000:2d06  8bda             MOV BX,DX
1000:2d08  8ec2             MOV ES,DX
1000:2d0a  8c46fc           MOV word ptr [BP + -0x4],ES
1000:2d0d  8c5ef8           MOV word ptr [BP + -0x8],DS
1000:2d10  33c0             XOR AX,AX
1000:2d12  33f6             XOR SI,SI
1000:2d14  33ff             XOR DI,DI
1000:2d16  b9ffff           MOV CX,0xffff
1000:2d19  0bdb             OR BX,BX
1000:2d1b  740e             JZ 0x1000:2d2b
1000:2d1d  26803e000000     CMP byte ptr ES:[0x0],0x0
1000:2d23  7406             JZ 0x1000:2d2b
LAB_1000_2d25:
1000:2d25  f2ae             SCASB.REPNE ES:DI
1000:2d27  46               INC SI
1000:2d28  ae               SCASB ES:DI
1000:2d29  75fa             JNZ 0x1000:2d25
LAB_1000_2d2b:
1000:2d2b  8bc7             MOV AX,DI
1000:2d2d  40               INC AX
1000:2d2e  24fe             AND AL,0xfe
1000:2d30  46               INC SI
1000:2d31  8bfe             MOV DI,SI
1000:2d33  d1e6             SHL SI,0x1
1000:2d35  d1e6             SHL SI,0x1
1000:2d37  b90900           MOV CX,0x9
1000:2d3a  e82934           CALL 0x1000:6166
1000:2d3d  52               PUSH DX
1000:2d3e  50               PUSH AX
1000:2d3f  8bc6             MOV AX,SI
1000:2d41  e82234           CALL 0x1000:6166
1000:2d44  a3440c           MOV [0xc44],AX
1000:2d47  8916460c         MOV word ptr [0xc46],DX
1000:2d4b  8956fa           MOV word ptr [BP + -0x6],DX
1000:2d4e  06               PUSH ES
1000:2d4f  1f               POP DS
1000:2d50  8bcf             MOV CX,DI
1000:2d52  8bd8             MOV BX,AX
1000:2d54  33f6             XOR SI,SI
1000:2d56  5f               POP DI
1000:2d57  07               POP ES
1000:2d58  49               DEC CX
1000:2d59  e338             JCXZ 0x1000:2d93
LAB_1000_2d5b:
1000:2d5b  8b04             MOV AX,word ptr [SI]
1000:2d5d  1e               PUSH DS
1000:2d5e  8e5ef8           MOV DS,word ptr [BP + -0x8]
1000:2d61  3b06e20b         CMP AX,word ptr [0xbe2]
1000:2d65  1f               POP DS
1000:2d66  7515             JNZ 0x1000:2d7d
1000:2d68  51               PUSH CX
1000:2d69  56               PUSH SI
1000:2d6a  57               PUSH DI
1000:2d6b  06               PUSH ES
1000:2d6c  8e46f8           MOV ES,word ptr [BP + -0x8]
1000:2d6f  bfe20b           MOV DI,0xbe2
1000:2d72  b90600           MOV CX,0x6
1000:2d75  f3a7             CMPSW.REPE ES:DI,SI
1000:2d77  07               POP ES
1000:2d78  5f               POP DI
1000:2d79  5e               POP SI
1000:2d7a  59               POP CX
1000:2d7b  740b             JZ 0x1000:2d88
LAB_1000_2d7d:
1000:2d7d  8e5efa           MOV DS,word ptr [BP + -0x6]
1000:2d80  893f             MOV word ptr [BX],DI
1000:2d82  8c4702           MOV word ptr [BX + 0x2],ES
1000:2d85  83c304           ADD BX,0x4
LAB_1000_2d88:
1000:2d88  8e5efc           MOV DS,word ptr [BP + -0x4]
LAB_1000_2d8b:
1000:2d8b  ac               LODSB SI
1000:2d8c  aa               STOSB ES:DI
1000:2d8d  0ac0             OR AL,AL
1000:2d8f  75fa             JNZ 0x1000:2d8b
1000:2d91  e2c8             LOOP 0x1000:2d5b
LAB_1000_2d93:
1000:2d93  8e5efa           MOV DS,word ptr [BP + -0x6]
1000:2d96  890f             MOV word ptr [BX],CX
1000:2d98  894f02           MOV word ptr [BX + 0x2],CX
1000:2d9b  1f               POP DS
1000:2d9c  83ed02           SUB BP,0x2
1000:2d9f  8be5             MOV SP,BP
1000:2da1  1f               POP DS
1000:2da2  5d               POP BP
1000:2da3  4d               DEC BP
1000:2da4  cb               RETF

; ==== _amsg_exit ====
1000:2db0  50               PUSH AX
1000:2db1  50               PUSH AX
1000:2db2  0e               PUSH CS
1000:2db3  e868fd           CALL 0x1000:2b1e
1000:2db6  0e               PUSH CS
1000:2db7  e86f00           CALL 0x1000:2e29
1000:2dba  0e               PUSH CS
1000:2dbb  e83400           CALL 0x1000:2df2
1000:2dbe  33db             XOR BX,BX
1000:2dc0  0bc0             OR AX,AX
1000:2dc2  741d             JZ 0x1000:2de1
1000:2dc4  8bf8             MOV DI,AX
1000:2dc6  b80900           MOV AX,0x9
1000:2dc9  803d4d           CMP byte ptr [DI],0x4d
1000:2dcc  7503             JNZ 0x1000:2dd1
1000:2dce  b80f00           MOV AX,0xf
LAB_1000_2dd1:
1000:2dd1  03f8             ADD DI,AX
1000:2dd3  57               PUSH DI
1000:2dd4  1e               PUSH DS
1000:2dd5  07               POP ES
1000:2dd6  b00d             MOV AL,0xd
1000:2dd8  b92200           MOV CX,0x22
1000:2ddb  f2ae             SCASB.REPNE ES:DI
1000:2ddd  885dff           MOV byte ptr [DI + -0x1],BL
1000:2de0  58               POP AX
LAB_1000_2de1:
1000:2de1  53               PUSH BX
1000:2de2  1e               PUSH DS
1000:2de3  50               PUSH AX
1000:2de4  9a8000f012       CALLF 0x12f0:0080
1000:2de9  b8ff00           MOV AX,0xff
1000:2dec  50               PUSH AX
1000:2ded  9a0000f012       CALLF 0x12f0:0000

; ==== _NMSG_WRITE ====
1000:2df2  8cd8             MOV AX,DS
1000:2df4  90               NOP
1000:2df5  45               INC BP
1000:2df6  55               PUSH BP
1000:2df7  8bec             MOV BP,SP
1000:2df9  1e               PUSH DS
1000:2dfa  8ed8             MOV DS,AX
1000:2dfc  56               PUSH SI
1000:2dfd  57               PUSH DI
1000:2dfe  1e               PUSH DS
1000:2dff  07               POP ES
1000:2e00  8b5606           MOV DX,word ptr [BP + 0x6]
1000:2e03  be4e11           MOV SI,0x114e
LAB_1000_2e06:
1000:2e06  ad               LODSW SI
1000:2e07  3bc2             CMP AX,DX
1000:2e09  7410             JZ 0x1000:2e1b
1000:2e0b  40               INC AX
1000:2e0c  96               XCHG AX,SI
1000:2e0d  740c             JZ 0x1000:2e1b
1000:2e0f  97               XCHG AX,DI
1000:2e10  33c0             XOR AX,AX
1000:2e12  b9ffff           MOV CX,0xffff
1000:2e15  f2ae             SCASB.REPNE ES:DI
1000:2e17  8bf7             MOV SI,DI
1000:2e19  ebeb             JMP 0x1000:2e06
LAB_1000_2e1b:
1000:2e1b  96               XCHG AX,SI
1000:2e1c  5f               POP DI
1000:2e1d  5e               POP SI
1000:2e1e  83ed02           SUB BP,0x2
1000:2e21  8be5             MOV SP,BP
1000:2e23  1f               POP DS
1000:2e24  5d               POP BP
1000:2e25  4d               DEC BP
1000:2e26  ca0200           RETF 0x2

; ==== lib_crt_1000_2e29 ====
1000:2e29  8cd8             MOV AX,DS
1000:2e2b  90               NOP
1000:2e2c  45               INC BP
1000:2e2d  55               PUSH BP
1000:2e2e  8bec             MOV BP,SP
1000:2e30  1e               PUSH DS
1000:2e31  8ed8             MOV DS,AX
1000:2e33  57               PUSH DI
1000:2e34  833ee40d00       CMP word ptr [0xde4],0x0
1000:2e39  741f             JZ 0x1000:2e5a
1000:2e3b  ff7606           PUSH word ptr [BP + 0x6]
1000:2e3e  0e               PUSH CS
1000:2e3f  e8b0ff           CALL 0x1000:2df2
1000:2e42  0bc0             OR AX,AX
1000:2e44  7414             JZ 0x1000:2e5a
1000:2e46  92               XCHG AX,DX
1000:2e47  8bfa             MOV DI,DX
1000:2e49  33c0             XOR AX,AX
1000:2e4b  b9ffff           MOV CX,0xffff
1000:2e4e  f2ae             SCASB.REPNE ES:DI
1000:2e50  f7d1             NOT CX
1000:2e52  49               DEC CX
1000:2e53  8b1e100c         MOV BX,word ptr [0xc10]
1000:2e57  e8a532           CALL 0x1000:60ff
LAB_1000_2e5a:
1000:2e5a  5f               POP DI
1000:2e5b  83ed02           SUB BP,0x2
1000:2e5e  8be5             MOV SP,BP
1000:2e60  1f               POP DS
1000:2e61  5d               POP BP
1000:2e62  4d               DEC BP
1000:2e63  ca0200           RETF 0x2

; ==== __dosret0 ====
1000:2e66  721f             JC 0x1000:2e87
LAB_1000_2e68:
1000:2e68  33c0             XOR AX,AX
1000:2e6a  83ed02           SUB BP,0x2
1000:2e6d  8be5             MOV SP,BP
1000:2e6f  1f               POP DS
1000:2e70  5d               POP BP
1000:2e71  4d               DEC BP
1000:2e72  cb               RETF

; ==== lib_crt_1000_2e73 ====
1000:2e73  73f3             JNC 0x1000:2e68
1000:2e75  50               PUSH AX
1000:2e76  e82400           CALL 0x1000:2e9d
1000:2e79  58               POP AX
1000:2e7a  32e4             XOR AH,AH
1000:2e7c  83ed02           SUB BP,0x2
1000:2e7f  8be5             MOV SP,BP
1000:2e81  1f               POP DS
1000:2e82  5d               POP BP
1000:2e83  4d               DEC BP
1000:2e84  cb               RETF

; ==== __dosretax ====
1000:2e85  7307             JNC 0x1000:2e8e
LAB_1000_2e87:
1000:2e87  e81300           CALL 0x1000:2e9d
1000:2e8a  b8ffff           MOV AX,0xffff
1000:2e8d  99               CWD
LAB_1000_2e8e:
1000:2e8e  83ed02           SUB BP,0x2
1000:2e91  8be5             MOV SP,BP
1000:2e93  1f               POP DS
1000:2e94  5d               POP BP
1000:2e95  4d               DEC BP
1000:2e96  cb               RETF

; ==== lib_crt_1000_2e97 ====
1000:2e97  32e4             XOR AH,AH
1000:2e99  e80100           CALL 0x1000:2e9d
1000:2e9c  cb               RETF

; ==== __dosmaperr ====
1000:2e9d  a20e0c           MOV [0xc0e],AL
1000:2ea0  0ae4             OR AH,AH
1000:2ea2  751b             JNZ 0x1000:2ebf
1000:2ea4  3c22             CMP AL,0x22
1000:2ea6  730c             JNC 0x1000:2eb4
1000:2ea8  3c20             CMP AL,0x20
1000:2eaa  7204             JC 0x1000:2eb0
1000:2eac  b005             MOV AL,0x5
1000:2eae  eb06             JMP 0x1000:2eb6
LAB_1000_2eb0:
1000:2eb0  3c13             CMP AL,0x13
1000:2eb2  7602             JBE 0x1000:2eb6
LAB_1000_2eb4:
1000:2eb4  b013             MOV AL,0x13
LAB_1000_2eb6:
1000:2eb6  bb580c           MOV BX,0xc58
1000:2eb9  d7               XLAT BX
LAB_1000_2eba:
1000:2eba  98               CBW
1000:2ebb  a3fe0b           MOV [0xbfe],AX
1000:2ebe  c3               RET
LAB_1000_2ebf:
1000:2ebf  8ac4             MOV AL,AH
1000:2ec1  ebf7             JMP 0x1000:2eba

; ==== _flsbuf ====
1000:2ec4  8cd8             MOV AX,DS
1000:2ec6  90               NOP
1000:2ec7  45               INC BP
1000:2ec8  55               PUSH BP
1000:2ec9  8bec             MOV BP,SP
1000:2ecb  1e               PUSH DS
1000:2ecc  8ed8             MOV DS,AX
1000:2ece  56               PUSH SI
1000:2ecf  57               PUSH DI
1000:2ed0  8b7608           MOV SI,word ptr [BP + 0x8]
1000:2ed3  8a440a           MOV AL,byte ptr [SI + 0xa]
1000:2ed6  a882             TEST AL,0x82
1000:2ed8  746b             JZ 0x1000:2f45
1000:2eda  a840             TEST AL,0x40
1000:2edc  7567             JNZ 0x1000:2f45
1000:2ede  c744040000       MOV word ptr [SI + 0x4],0x0
1000:2ee3  a801             TEST AL,0x1
1000:2ee5  740b             JZ 0x1000:2ef2
1000:2ee7  a810             TEST AL,0x10
1000:2ee9  745a             JZ 0x1000:2f45
1000:2eeb  8b4c06           MOV CX,word ptr [SI + 0x6]
1000:2eee  890c             MOV word ptr [SI],CX
1000:2ef0  24fe             AND AL,0xfe
LAB_1000_2ef2:
1000:2ef2  0c02             OR AL,0x2
1000:2ef4  24ef             AND AL,0xef
1000:2ef6  88440a           MOV byte ptr [SI + 0xa],AL
1000:2ef9  8bfe             MOV DI,SI
1000:2efb  81ef0c0f         SUB DI,0xf0c
1000:2eff  81c7fc0f         ADD DI,0xffc
1000:2f03  33db             XOR BX,BX
1000:2f05  8a5c0b           MOV BL,byte ptr [SI + 0xb]
1000:2f08  a808             TEST AL,0x8
1000:2f0a  7552             JNZ 0x1000:2f5e
1000:2f0c  a804             TEST AL,0x4
1000:2f0e  751f             JNZ 0x1000:2f2f
1000:2f10  f60501           TEST byte ptr [DI],0x1
1000:2f13  7549             JNZ 0x1000:2f5e
1000:2f15  833ee40d00       CMP word ptr [0xde4],0x0
1000:2f1a  7432             JZ 0x1000:2f4e
1000:2f1c  81fe180f         CMP SI,0xf18
1000:2f20  7406             JZ 0x1000:2f28
1000:2f22  81fe240f         CMP SI,0xf24
1000:2f26  7526             JNZ 0x1000:2f4e
LAB_1000_2f28:
1000:2f28  f687160c40       TEST byte ptr [BX + 0xc16],0x40
1000:2f2d  741f             JZ 0x1000:2f4e
LAB_1000_2f2f:
1000:2f2f  b90100           MOV CX,0x1
1000:2f32  8d7e06           LEA DI,[BP + 0x6]
1000:2f35  51               PUSH CX
1000:2f36  16               PUSH SS
1000:2f37  57               PUSH DI
1000:2f38  53               PUSH BX
1000:2f39  0e               PUSH CS
1000:2f3a  e83707           CALL 0x1000:3674
1000:2f3d  83c408           ADD SP,0x8
1000:2f40  b90100           MOV CX,0x1
1000:2f43  eb46             JMP 0x1000:2f8b
LAB_1000_2f45:
1000:2f45  b8ffff           MOV AX,0xffff
1000:2f48  804c0a20         OR byte ptr [SI + 0xa],0x20
1000:2f4c  eb65             JMP 0x1000:2fb3
LAB_1000_2f4e:
1000:2f4e  53               PUSH BX
1000:2f4f  1e               PUSH DS
1000:2f50  56               PUSH SI
1000:2f51  e85032           CALL 0x1000:61a4
1000:2f54  83c404           ADD SP,0x4
1000:2f57  5b               POP BX
1000:2f58  f6440a08         TEST byte ptr [SI + 0xa],0x8
1000:2f5c  74d1             JZ 0x1000:2f2f
LAB_1000_2f5e:
1000:2f5e  8b0c             MOV CX,word ptr [SI]
1000:2f60  8b5406           MOV DX,word ptr [SI + 0x6]
1000:2f63  2bca             SUB CX,DX
1000:2f65  42               INC DX
1000:2f66  8914             MOV word ptr [SI],DX
1000:2f68  8b5502           MOV DX,word ptr [DI + 0x2]
1000:2f6b  4a               DEC DX
1000:2f6c  895404           MOV word ptr [SI + 0x4],DX
1000:2f6f  e325             JCXZ 0x1000:2f96
1000:2f71  51               PUSH CX
1000:2f72  51               PUSH CX
1000:2f73  ff7408           PUSH word ptr [SI + 0x8]
1000:2f76  ff7406           PUSH word ptr [SI + 0x6]
1000:2f79  53               PUSH BX
1000:2f7a  0e               PUSH CS
1000:2f7b  e8f606           CALL 0x1000:3674
1000:2f7e  83c408           ADD SP,0x8
1000:2f81  59               POP CX
LAB_1000_2f82:
1000:2f82  c47c06           LES DI,[SI + 0x6]
1000:2f85  8b5606           MOV DX,word ptr [BP + 0x6]
1000:2f88  268815           MOV byte ptr ES:[DI],DL
LAB_1000_2f8b:
1000:2f8b  3bc1             CMP AX,CX
1000:2f8d  75b6             JNZ 0x1000:2f45
1000:2f8f  33c0             XOR AX,AX
1000:2f91  8a4606           MOV AL,byte ptr [BP + 0x6]
1000:2f94  eb1d             JMP 0x1000:2fb3
LAB_1000_2f96:
1000:2f96  33c0             XOR AX,AX
1000:2f98  f687160c20       TEST byte ptr [BX + 0xc16],0x20
1000:2f9d  74e3             JZ 0x1000:2f82
1000:2f9f  b90200           MOV CX,0x2
1000:2fa2  51               PUSH CX
1000:2fa3  50               PUSH AX
1000:2fa4  50               PUSH AX
1000:2fa5  53               PUSH BX
1000:2fa6  0e               PUSH CS
1000:2fa7  e840d6           CALL 0x1000:05ea
1000:2faa  83c408           ADD SP,0x8
1000:2fad  33c0             XOR AX,AX
1000:2faf  8bc8             MOV CX,AX
1000:2fb1  ebcf             JMP 0x1000:2f82
LAB_1000_2fb3:
1000:2fb3  5f               POP DI
1000:2fb4  5e               POP SI
1000:2fb5  83ed02           SUB BP,0x2
1000:2fb8  8be5             MOV SP,BP
1000:2fba  1f               POP DS
1000:2fbb  5d               POP BP
1000:2fbc  4d               DEC BP
1000:2fbd  cb               RETF

; ==== _output ====
1000:2fce  8cd8             MOV AX,DS
1000:2fd0  90               NOP
1000:2fd1  45               INC BP
1000:2fd2  55               PUSH BP
1000:2fd3  8bec             MOV BP,SP
1000:2fd5  1e               PUSH DS
1000:2fd6  8ed8             MOV DS,AX
1000:2fd8  b81402           MOV AX,0x214
1000:2fdb  0e               PUSH CS
1000:2fdc  e84d31           CALL 0x1000:612c
1000:2fdf  56               PUSH SI
1000:2fe0  57               PUSH DI
1000:2fe1  33c0             XOR AX,AX
1000:2fe3  8946f6           MOV word ptr [BP + -0xa],AX
1000:2fe6  8846f9           MOV byte ptr [BP + -0x7],AL
LAB_1000_2fe9:
1000:2fe9  c4760a           LES SI,[BP + 0xa]
1000:2fec  26ac             LODSB ES:SI
1000:2fee  89760a           MOV word ptr [BP + 0xa],SI
1000:2ff1  8846fc           MOV byte ptr [BP + -0x4],AL
1000:2ff4  0ac0             OR AL,AL
1000:2ff6  7406             JZ 0x1000:2ffe
1000:2ff8  837ef600         CMP word ptr [BP + -0xa],0x0
1000:2ffc  7d06             JGE 0x1000:3004
LAB_1000_2ffe:
1000:2ffe  8b46f6           MOV AX,word ptr [BP + -0xa]
1000:3001  e9b504           JMP 0x1000:34b9
LAB_1000_3004:
1000:3004  bb6c0c           MOV BX,0xc6c
1000:3007  2c20             SUB AL,0x20
1000:3009  3c58             CMP AL,0x58
1000:300b  7705             JA 0x1000:3012
1000:300d  d7               XLAT BX
1000:300e  240f             AND AL,0xf
1000:3010  eb02             JMP 0x1000:3014
LAB_1000_3012:
1000:3012  b000             MOV AL,0x0
LAB_1000_3014:
1000:3014  b103             MOV CL,0x3
1000:3016  d2e0             SHL AL,CL
1000:3018  0246f9           ADD AL,byte ptr [BP + -0x7]
1000:301b  d7               XLAT BX
1000:301c  fec1             INC CL
1000:301e  d2e8             SHR AL,CL
1000:3020  8846f9           MOV byte ptr [BP + -0x7],AL
1000:3023  98               CBW
1000:3024  8bd8             MOV BX,AX
1000:3026  d1e3             SHL BX,0x1
switchD:
1000:3028  2effa7be2f       JMP word ptr CS:[BX + 0x2fbe]
caseD_0:
1000:302d  8a56fc           MOV DL,byte ptr [BP + -0x4]
1000:3030  b90100           MOV CX,0x1
1000:3033  e83604           CALL 0x1000:346c
1000:3036  ebb1             JMP 0x1000:2fe9
caseD_1:
1000:3038  33c0             XOR AX,AX
1000:303a  8946ee           MOV word ptr [BP + -0x12],AX
1000:303d  8946f4           MOV word ptr [BP + -0xc],AX
1000:3040  8946ec           MOV word ptr [BP + -0x14],AX
1000:3043  c746fa2000       MOV word ptr [BP + -0x6],0x20
1000:3048  48               DEC AX
1000:3049  8946f2           MOV word ptr [BP + -0xe],AX
1000:304c  eb9b             JMP 0x1000:2fe9
caseD_2:
1000:304e  8a46fc           MOV AL,byte ptr [BP + -0x4]
1000:3051  3c2d             CMP AL,0x2d
1000:3053  7506             JNZ 0x1000:305b
1000:3055  804efa04         OR byte ptr [BP + -0x6],0x4
1000:3059  eb8e             JMP 0x1000:2fe9
LAB_1000_305b:
1000:305b  3c2b             CMP AL,0x2b
1000:305d  7506             JNZ 0x1000:3065
1000:305f  804efa01         OR byte ptr [BP + -0x6],0x1
1000:3063  eb84             JMP 0x1000:2fe9
LAB_1000_3065:
1000:3065  3c20             CMP AL,0x20
1000:3067  7507             JNZ 0x1000:3070
1000:3069  804efa02         OR byte ptr [BP + -0x6],0x2
1000:306d  e979ff           JMP 0x1000:2fe9
LAB_1000_3070:
1000:3070  3c23             CMP AL,0x23
1000:3072  7507             JNZ 0x1000:307b
1000:3074  804efa80         OR byte ptr [BP + -0x6],0x80
1000:3078  e96eff           JMP 0x1000:2fe9
LAB_1000_307b:
1000:307b  804efa08         OR byte ptr [BP + -0x6],0x8
1000:307f  e967ff           JMP 0x1000:2fe9
caseD_3:
1000:3082  8a4efc           MOV CL,byte ptr [BP + -0x4]
1000:3085  80f92a           CMP CL,0x2a
1000:3088  750f             JNZ 0x1000:3099
1000:308a  e85c03           CALL 0x1000:33e9
1000:308d  0bc0             OR AX,AX
1000:308f  7917             JNS 0x1000:30a8
1000:3091  f7d8             NEG AX
1000:3093  804efa04         OR byte ptr [BP + -0x6],0x4
1000:3097  eb0f             JMP 0x1000:30a8
LAB_1000_3099:
1000:3099  80e930           SUB CL,0x30
1000:309c  32ed             XOR CH,CH
1000:309e  8b46f4           MOV AX,word ptr [BP + -0xc]
1000:30a1  bb0a00           MOV BX,0xa
1000:30a4  f7e3             MUL BX
1000:30a6  03c1             ADD AX,CX
LAB_1000_30a8:
1000:30a8  8946f4           MOV word ptr [BP + -0xc],AX
1000:30ab  e93bff           JMP 0x1000:2fe9
caseD_4:
1000:30ae  c746f20000       MOV word ptr [BP + -0xe],0x0
1000:30b3  e933ff           JMP 0x1000:2fe9
caseD_5:
1000:30b6  8a4efc           MOV CL,byte ptr [BP + -0x4]
1000:30b9  80f92a           CMP CL,0x2a
1000:30bc  750c             JNZ 0x1000:30ca
1000:30be  e82803           CALL 0x1000:33e9
1000:30c1  0bc0             OR AX,AX
1000:30c3  7914             JNS 0x1000:30d9
1000:30c5  b8ffff           MOV AX,0xffff
1000:30c8  eb0f             JMP 0x1000:30d9
LAB_1000_30ca:
1000:30ca  80e930           SUB CL,0x30
1000:30cd  32ed             XOR CH,CH
1000:30cf  8b46f2           MOV AX,word ptr [BP + -0xe]
1000:30d2  bb0a00           MOV BX,0xa
1000:30d5  f7e3             MUL BX
1000:30d7  03c1             ADD AX,CX
LAB_1000_30d9:
1000:30d9  8946f2           MOV word ptr [BP + -0xe],AX
1000:30dc  e90aff           JMP 0x1000:2fe9
caseD_6:
1000:30df  8a46fc           MOV AL,byte ptr [BP + -0x4]
1000:30e2  3c6c             CMP AL,0x6c
1000:30e4  7506             JNZ 0x1000:30ec
1000:30e6  804efa10         OR byte ptr [BP + -0x6],0x10
1000:30ea  eb22             JMP 0x1000:310e
LAB_1000_30ec:
1000:30ec  3c46             CMP AL,0x46
1000:30ee  7506             JNZ 0x1000:30f6
1000:30f0  804efa20         OR byte ptr [BP + -0x6],0x20
1000:30f4  eb18             JMP 0x1000:310e
LAB_1000_30f6:
1000:30f6  3c4e             CMP AL,0x4e
1000:30f8  7506             JNZ 0x1000:3100
1000:30fa  804efb10         OR byte ptr [BP + -0x5],0x10
1000:30fe  eb0e             JMP 0x1000:310e
LAB_1000_3100:
1000:3100  3c4c             CMP AL,0x4c
1000:3102  7506             JNZ 0x1000:310a
1000:3104  804efb04         OR byte ptr [BP + -0x5],0x4
1000:3108  eb04             JMP 0x1000:310e
LAB_1000_310a:
1000:310a  804efb08         OR byte ptr [BP + -0x5],0x8
LAB_1000_310e:
1000:310e  e9d8fe           JMP 0x1000:2fe9
caseD_7:
1000:3111  8a46fc           MOV AL,byte ptr [BP + -0x4]
1000:3114  3c64             CMP AL,0x64
1000:3116  7503             JNZ 0x1000:311b
1000:3118  e99401           JMP 0x1000:32af
LAB_1000_311b:
1000:311b  3c69             CMP AL,0x69
1000:311d  7503             JNZ 0x1000:3122
1000:311f  e98d01           JMP 0x1000:32af
LAB_1000_3122:
1000:3122  3c75             CMP AL,0x75
1000:3124  7503             JNZ 0x1000:3129
1000:3126  e98a01           JMP 0x1000:32b3
LAB_1000_3129:
1000:3129  3c58             CMP AL,0x58
1000:312b  7503             JNZ 0x1000:3130
1000:312d  e98901           JMP 0x1000:32b9
LAB_1000_3130:
1000:3130  3c78             CMP AL,0x78
1000:3132  7503             JNZ 0x1000:3137
1000:3134  e98801           JMP 0x1000:32bf
LAB_1000_3137:
1000:3137  3c6f             CMP AL,0x6f
1000:3139  7503             JNZ 0x1000:313e
1000:313b  e9a201           JMP 0x1000:32e0
LAB_1000_313e:
1000:313e  3c63             CMP AL,0x63
1000:3140  741a             JZ 0x1000:315c
1000:3142  3c73             CMP AL,0x73
1000:3144  7427             JZ 0x1000:316d
1000:3146  3c6e             CMP AL,0x6e
1000:3148  7451             JZ 0x1000:319b
1000:314a  3c70             CMP AL,0x70
1000:314c  7460             JZ 0x1000:31ae
1000:314e  3c45             CMP AL,0x45
1000:3150  7407             JZ 0x1000:3159
1000:3152  3c47             CMP AL,0x47
1000:3154  7403             JZ 0x1000:3159
1000:3156  e9bb00           JMP 0x1000:3214
LAB_1000_3159:
1000:3159  e9b500           JMP 0x1000:3211
LAB_1000_315c:
1000:315c  e88a02           CALL 0x1000:33e9
1000:315f  8dbeeafd         LEA DI,[BP + 0xfdea]
1000:3163  16               PUSH SS
1000:3164  07               POP ES
1000:3165  aa               STOSB ES:DI
1000:3166  4f               DEC DI
1000:3167  b90100           MOV CX,0x1
1000:316a  e9f101           JMP 0x1000:335e
LAB_1000_316d:
1000:316d  e89002           CALL 0x1000:3400
1000:3170  0bff             OR DI,DI
1000:3172  7512             JNZ 0x1000:3186
1000:3174  8cc0             MOV AX,ES
1000:3176  0bc0             OR AX,AX
1000:3178  750c             JNZ 0x1000:3186
1000:317a  1e               PUSH DS
1000:317b  07               POP ES
1000:317c  bfc50c           MOV DI,0xcc5
1000:317f  8b0ecb0c         MOV CX,word ptr [0xccb]
1000:3183  e9d801           JMP 0x1000:335e
LAB_1000_3186:
1000:3186  57               PUSH DI
1000:3187  8b4ef2           MOV CX,word ptr [BP + -0xe]
1000:318a  e307             JCXZ 0x1000:3193
1000:318c  32c0             XOR AL,AL
1000:318e  f2ae             SCASB.REPNE ES:DI
1000:3190  7501             JNZ 0x1000:3193
1000:3192  4f               DEC DI
LAB_1000_3193:
1000:3193  59               POP CX
1000:3194  2bf9             SUB DI,CX
1000:3196  87cf             XCHG DI,CX
1000:3198  e9c301           JMP 0x1000:335e
LAB_1000_319b:
1000:319b  e86202           CALL 0x1000:3400
1000:319e  8b46f6           MOV AX,word ptr [BP + -0xa]
1000:31a1  ab               STOSW ES:DI
1000:31a2  f646fa10         TEST byte ptr [BP + -0x6],0x10
1000:31a6  7403             JZ 0x1000:31ab
1000:31a8  33c0             XOR AX,AX
1000:31aa  ab               STOSW ES:DI
LAB_1000_31ab:
1000:31ab  e93bfe           JMP 0x1000:2fe9
LAB_1000_31ae:
1000:31ae  f646fa30         TEST byte ptr [BP + -0x6],0x30
1000:31b2  7505             JNZ 0x1000:31b9
1000:31b4  e83202           CALL 0x1000:33e9
1000:31b7  eb39             JMP 0x1000:31f2
LAB_1000_31b9:
1000:31b9  e83602           CALL 0x1000:33f2
1000:31bc  f646fb18         TEST byte ptr [BP + -0x5],0x18
1000:31c0  7530             JNZ 0x1000:31f2
1000:31c2  c646fd07         MOV byte ptr [BP + -0x3],0x7
1000:31c6  b91000           MOV CX,0x10
1000:31c9  16               PUSH SS
1000:31ca  07               POP ES
1000:31cb  52               PUSH DX
1000:31cc  33d2             XOR DX,DX
1000:31ce  8dbef2fd         LEA DI,[BP + 0xfdf2]
1000:31d2  be0400           MOV SI,0x4
1000:31d5  e8b002           CALL 0x1000:3488
1000:31d8  b91000           MOV CX,0x10
1000:31db  8dbeedfd         LEA DI,[BP + 0xfded]
1000:31df  58               POP AX
1000:31e0  33d2             XOR DX,DX
1000:31e2  be0400           MOV SI,0x4
1000:31e5  e8a002           CALL 0x1000:3488
1000:31e8  c686eefd3a       MOV byte ptr [BP + 0xfdee],0x3a
1000:31ed  b90900           MOV CX,0x9
1000:31f0  eb18             JMP 0x1000:320a
LAB_1000_31f2:
1000:31f2  c646fd07         MOV byte ptr [BP + -0x3],0x7
1000:31f6  b91000           MOV CX,0x10
1000:31f9  16               PUSH SS
1000:31fa  07               POP ES
1000:31fb  33d2             XOR DX,DX
1000:31fd  8dbeedfd         LEA DI,[BP + 0xfded]
1000:3201  be0400           MOV SI,0x4
1000:3204  e88102           CALL 0x1000:3488
1000:3207  b90400           MOV CX,0x4
LAB_1000_320a:
1000:320a  8dbeeafd         LEA DI,[BP + 0xfdea]
1000:320e  e94d01           JMP 0x1000:335e
LAB_1000_3211:
1000:3211  ff46ec           INC word ptr [BP + -0x14]
LAB_1000_3214:
1000:3214  804efa40         OR byte ptr [BP + -0x6],0x40
1000:3218  8a46fc           MOV AL,byte ptr [BP + -0x4]
1000:321b  0c20             OR AL,0x20
1000:321d  98               CBW
1000:321e  8bf0             MOV SI,AX
1000:3220  837ef200         CMP word ptr [BP + -0xe],0x0
1000:3224  7f13             JG 0x1000:3239
1000:3226  7407             JZ 0x1000:322f
1000:3228  c746f20600       MOV word ptr [BP + -0xe],0x6
1000:322d  eb0a             JMP 0x1000:3239
LAB_1000_322f:
1000:322f  83f867           CMP AX,0x67
1000:3232  7505             JNZ 0x1000:3239
1000:3234  c746f20100       MOV word ptr [BP + -0xe],0x1
LAB_1000_3239:
1000:3239  8dbeeafd         LEA DI,[BP + 0xfdea]
1000:323d  ff76ec           PUSH word ptr [BP + -0x14]
1000:3240  ff76f2           PUSH word ptr [BP + -0xe]
1000:3243  56               PUSH SI
1000:3244  16               PUSH SS
1000:3245  57               PUSH DI
1000:3246  ff7610           PUSH word ptr [BP + 0x10]
1000:3249  ff760e           PUSH word ptr [BP + 0xe]
1000:324c  f646fb04         TEST byte ptr [BP + -0x5],0x4
1000:3250  740a             JZ 0x1000:325c
1000:3252  ff1ee40c         CALLF [0xce4]
1000:3256  83460e0a         ADD word ptr [BP + 0xe],0xa
1000:325a  eb08             JMP 0x1000:3264
LAB_1000_325c:
1000:325c  ff1ed00c         CALLF [0xcd0]
1000:3260  83460e08         ADD word ptr [BP + 0xe],0x8
LAB_1000_3264:
1000:3264  83c40e           ADD SP,0xe
1000:3267  f646fa80         TEST byte ptr [BP + -0x6],0x80
1000:326b  740f             JZ 0x1000:327c
1000:326d  837ef200         CMP word ptr [BP + -0xe],0x0
1000:3271  7509             JNZ 0x1000:327c
1000:3273  16               PUSH SS
1000:3274  57               PUSH DI
1000:3275  ff1edc0c         CALLF [0xcdc]
1000:3279  83c404           ADD SP,0x4
LAB_1000_327c:
1000:327c  83fe67           CMP SI,0x67
1000:327f  7510             JNZ 0x1000:3291
1000:3281  f746fa8000       TEST word ptr [BP + -0x6],0x80
1000:3286  7509             JNZ 0x1000:3291
1000:3288  16               PUSH SS
1000:3289  57               PUSH DI
1000:328a  ff1ed80c         CALLF [0xcd8]
1000:328e  83c404           ADD SP,0x4
LAB_1000_3291:
1000:3291  16               PUSH SS
1000:3292  07               POP ES
1000:3293  26803d2d         CMP byte ptr ES:[DI],0x2d
1000:3297  7505             JNZ 0x1000:329e
1000:3299  47               INC DI
1000:329a  804efb01         OR byte ptr [BP + -0x5],0x1
LAB_1000_329e:
1000:329e  b9ffff           MOV CX,0xffff
1000:32a1  57               PUSH DI
1000:32a2  b000             MOV AL,0x0
1000:32a4  f2ae             SCASB.REPNE ES:DI
1000:32a6  4f               DEC DI
1000:32a7  59               POP CX
1000:32a8  2bf9             SUB DI,CX
1000:32aa  87cf             XCHG DI,CX
1000:32ac  e9af00           JMP 0x1000:335e
LAB_1000_32af:
1000:32af  804efa40         OR byte ptr [BP + -0x6],0x40
LAB_1000_32b3:
1000:32b3  c646f80a         MOV byte ptr [BP + -0x8],0xa
1000:32b7  eb35             JMP 0x1000:32ee
LAB_1000_32b9:
1000:32b9  c646fd07         MOV byte ptr [BP + -0x3],0x7
1000:32bd  eb04             JMP 0x1000:32c3
LAB_1000_32bf:
1000:32bf  c646fd27         MOV byte ptr [BP + -0x3],0x27
LAB_1000_32c3:
1000:32c3  f646fa80         TEST byte ptr [BP + -0x6],0x80
1000:32c7  7411             JZ 0x1000:32da
1000:32c9  c746ee0200       MOV word ptr [BP + -0x12],0x2
1000:32ce  c646f030         MOV byte ptr [BP + -0x10],0x30
1000:32d2  b251             MOV DL,0x51
1000:32d4  0256fd           ADD DL,byte ptr [BP + -0x3]
1000:32d7  8856f1           MOV byte ptr [BP + -0xf],DL
LAB_1000_32da:
1000:32da  c646f810         MOV byte ptr [BP + -0x8],0x10
1000:32de  eb0e             JMP 0x1000:32ee
LAB_1000_32e0:
1000:32e0  f646fa80         TEST byte ptr [BP + -0x6],0x80
1000:32e4  7404             JZ 0x1000:32ea
1000:32e6  804efb02         OR byte ptr [BP + -0x5],0x2
LAB_1000_32ea:
1000:32ea  c646f808         MOV byte ptr [BP + -0x8],0x8
LAB_1000_32ee:
1000:32ee  f646fa10         TEST byte ptr [BP + -0x6],0x10
1000:32f2  7405             JZ 0x1000:32f9
1000:32f4  e8fb00           CALL 0x1000:33f2
1000:32f7  eb0e             JMP 0x1000:3307
LAB_1000_32f9:
1000:32f9  e8ed00           CALL 0x1000:33e9
1000:32fc  f646fa40         TEST byte ptr [BP + -0x6],0x40
1000:3300  7403             JZ 0x1000:3305
1000:3302  99               CWD
1000:3303  eb02             JMP 0x1000:3307
LAB_1000_3305:
1000:3305  33d2             XOR DX,DX
LAB_1000_3307:
1000:3307  f646fa40         TEST byte ptr [BP + -0x6],0x40
1000:330b  740f             JZ 0x1000:331c
1000:330d  0bd2             OR DX,DX
1000:330f  7d0b             JGE 0x1000:331c
1000:3311  804efb01         OR byte ptr [BP + -0x5],0x1
1000:3315  f7d8             NEG AX
1000:3317  83d200           ADC DX,0x0
1000:331a  f7da             NEG DX
LAB_1000_331c:
1000:331c  837ef200         CMP word ptr [BP + -0xe],0x0
1000:3320  7d07             JGE 0x1000:3329
1000:3322  c746f20100       MOV word ptr [BP + -0xe],0x1
1000:3327  eb04             JMP 0x1000:332d
LAB_1000_3329:
1000:3329  8066faf7         AND byte ptr [BP + -0x6],0xf7
LAB_1000_332d:
1000:332d  8bd8             MOV BX,AX
1000:332f  0bda             OR BX,DX
1000:3331  7505             JNZ 0x1000:3338
1000:3333  c746ee0000       MOV word ptr [BP + -0x12],0x0
LAB_1000_3338:
1000:3338  8d7ee9           LEA DI,[BP + -0x17]
1000:333b  16               PUSH SS
1000:333c  07               POP ES
1000:333d  8a4ef8           MOV CL,byte ptr [BP + -0x8]
1000:3340  32ed             XOR CH,CH
1000:3342  8b76f2           MOV SI,word ptr [BP + -0xe]
1000:3345  e84001           CALL 0x1000:3488
1000:3348  f646fb02         TEST byte ptr [BP + -0x5],0x2
1000:334c  740e             JZ 0x1000:335c
1000:334e  e306             JCXZ 0x1000:3356
1000:3350  26803d30         CMP byte ptr ES:[DI],0x30
1000:3354  7406             JZ 0x1000:335c
LAB_1000_3356:
1000:3356  4f               DEC DI
1000:3357  26c60530         MOV byte ptr ES:[DI],0x30
1000:335b  41               INC CX
LAB_1000_335c:
1000:335c  eb00             JMP 0x1000:335e
LAB_1000_335e:
1000:335e  f646fa40         TEST byte ptr [BP + -0x6],0x40
1000:3362  7431             JZ 0x1000:3395
1000:3364  f646fb01         TEST byte ptr [BP + -0x5],0x1
1000:3368  740b             JZ 0x1000:3375
1000:336a  c646f02d         MOV byte ptr [BP + -0x10],0x2d
1000:336e  c746ee0100       MOV word ptr [BP + -0x12],0x1
1000:3373  eb20             JMP 0x1000:3395
LAB_1000_3375:
1000:3375  f646fa01         TEST byte ptr [BP + -0x6],0x1
1000:3379  740b             JZ 0x1000:3386
1000:337b  c646f02b         MOV byte ptr [BP + -0x10],0x2b
1000:337f  c746ee0100       MOV word ptr [BP + -0x12],0x1
1000:3384  eb0f             JMP 0x1000:3395
LAB_1000_3386:
1000:3386  f646fa02         TEST byte ptr [BP + -0x6],0x2
1000:338a  7409             JZ 0x1000:3395
1000:338c  c646f020         MOV byte ptr [BP + -0x10],0x20
1000:3390  c746ee0100       MOV word ptr [BP + -0x12],0x1
LAB_1000_3395:
1000:3395  8b46f4           MOV AX,word ptr [BP + -0xc]
1000:3398  2bc1             SUB AX,CX
1000:339a  2b46ee           SUB AX,word ptr [BP + -0x12]
1000:339d  7d02             JGE 0x1000:33a1
1000:339f  33c0             XOR AX,AX
LAB_1000_33a1:
1000:33a1  06               PUSH ES
1000:33a2  57               PUSH DI
1000:33a3  51               PUSH CX
1000:33a4  f646fa0c         TEST byte ptr [BP + -0x6],0xc
1000:33a8  7507             JNZ 0x1000:33b1
1000:33aa  8bc8             MOV CX,AX
1000:33ac  b220             MOV DL,0x20
1000:33ae  e8bb00           CALL 0x1000:346c
LAB_1000_33b1:
1000:33b1  50               PUSH AX
1000:33b2  16               PUSH SS
1000:33b3  07               POP ES
1000:33b4  8d7ef0           LEA DI,[BP + -0x10]
1000:33b7  8b4eee           MOV CX,word ptr [BP + -0x12]
1000:33ba  e89100           CALL 0x1000:344e
1000:33bd  58               POP AX
1000:33be  f646fa08         TEST byte ptr [BP + -0x6],0x8
1000:33c2  740d             JZ 0x1000:33d1
1000:33c4  f646fa04         TEST byte ptr [BP + -0x6],0x4
1000:33c8  7507             JNZ 0x1000:33d1
1000:33ca  8bc8             MOV CX,AX
1000:33cc  b230             MOV DL,0x30
1000:33ce  e89b00           CALL 0x1000:346c
LAB_1000_33d1:
1000:33d1  59               POP CX
1000:33d2  5f               POP DI
1000:33d3  07               POP ES
1000:33d4  50               PUSH AX
1000:33d5  e87600           CALL 0x1000:344e
1000:33d8  58               POP AX
1000:33d9  f646fa04         TEST byte ptr [BP + -0x6],0x4
1000:33dd  7407             JZ 0x1000:33e6
1000:33df  8bc8             MOV CX,AX
1000:33e1  b220             MOV DL,0x20
1000:33e3  e88600           CALL 0x1000:346c
LAB_1000_33e6:
1000:33e6  e900fc           JMP 0x1000:2fe9

; ==== lib_crt_1000_33e9 ====
1000:33e9  c4760e           LES SI,[BP + 0xe]
1000:33ec  26ad             LODSW ES:SI
1000:33ee  89760e           MOV word ptr [BP + 0xe],SI
1000:33f1  c3               RET

; ==== lib_crt_1000_33f2 ====
1000:33f2  c4760e           LES SI,[BP + 0xe]
1000:33f5  26ad             LODSW ES:SI
1000:33f7  8bd0             MOV DX,AX
1000:33f9  26ad             LODSW ES:SI
1000:33fb  92               XCHG AX,DX
1000:33fc  89760e           MOV word ptr [BP + 0xe],SI
1000:33ff  c3               RET

; ==== lib_crt_1000_3400 ====
1000:3400  f646fa20         TEST byte ptr [BP + -0x6],0x20
1000:3404  7408             JZ 0x1000:340e
1000:3406  e8e9ff           CALL 0x1000:33f2
1000:3409  8ec2             MOV ES,DX
1000:340b  8bf8             MOV DI,AX
1000:340d  c3               RET
LAB_1000_340e:
1000:340e  e8d8ff           CALL 0x1000:33e9
1000:3411  8bf8             MOV DI,AX
1000:3413  0bc0             OR AX,AX
1000:3415  7503             JNZ 0x1000:341a
1000:3417  8ec0             MOV ES,AX
1000:3419  c3               RET
LAB_1000_341a:
1000:341a  1e               PUSH DS
1000:341b  07               POP ES
1000:341c  c3               RET

; ==== lib_crt_1000_341d ====
1000:341d  98               CBW
1000:341e  06               PUSH ES
1000:341f  57               PUSH DI
1000:3420  c45e06           LES BX,[BP + 0x6]
1000:3423  26ff4f04         DEC word ptr ES:[BX + 0x4]
1000:3427  7810             JS 0x1000:3439
1000:3429  268b3f           MOV DI,word ptr ES:[BX]
1000:342c  26ff07           INC word ptr ES:[BX]
1000:342f  268e4702         MOV ES,word ptr ES:[BX + 0x2]
1000:3433  aa               STOSB ES:DI
LAB_1000_3434:
1000:3434  33c0             XOR AX,AX
LAB_1000_3436:
1000:3436  5f               POP DI
1000:3437  07               POP ES
1000:3438  c3               RET
LAB_1000_3439:
1000:3439  51               PUSH CX
1000:343a  52               PUSH DX
1000:343b  06               PUSH ES
1000:343c  53               PUSH BX
1000:343d  50               PUSH AX
1000:343e  0e               PUSH CS
1000:343f  e882fa           CALL 0x1000:2ec4
1000:3442  83c406           ADD SP,0x6
1000:3445  5a               POP DX
1000:3446  59               POP CX
1000:3447  83f8ff           CMP AX,-0x1
1000:344a  75e8             JNZ 0x1000:3434
1000:344c  ebe8             JMP 0x1000:3436

; ==== lib_crt_1000_344e ====
1000:344e  e31b             JCXZ 0x1000:346b
1000:3450  8bf7             MOV SI,DI
1000:3452  014ef6           ADD word ptr [BP + -0xa],CX
1000:3455  57               PUSH DI
1000:3456  33ff             XOR DI,DI
LAB_1000_3458:
1000:3458  26ac             LODSB ES:SI
1000:345a  e8c0ff           CALL 0x1000:341d
1000:345d  0bf8             OR DI,AX
1000:345f  e2f7             LOOP 0x1000:3458
1000:3461  0bff             OR DI,DI
1000:3463  5f               POP DI
1000:3464  7405             JZ 0x1000:346b
1000:3466  c746f6ffff       MOV word ptr [BP + -0xa],0xffff
LAB_1000_346b:
1000:346b  c3               RET

; ==== lib_crt_1000_346c ====
1000:346c  e319             JCXZ 0x1000:3487
1000:346e  014ef6           ADD word ptr [BP + -0xa],CX
1000:3471  57               PUSH DI
1000:3472  33ff             XOR DI,DI
LAB_1000_3474:
1000:3474  8ac2             MOV AL,DL
1000:3476  e8a4ff           CALL 0x1000:341d
1000:3479  0bf8             OR DI,AX
1000:347b  e2f7             LOOP 0x1000:3474
1000:347d  0bff             OR DI,DI
1000:347f  5f               POP DI
1000:3480  7405             JZ 0x1000:3487
1000:3482  c746f6ffff       MOV word ptr [BP + -0xa],0xffff
LAB_1000_3487:
1000:3487  c3               RET

; ==== lib_crt_1000_3488 ====
1000:3488  fd               STD
1000:3489  57               PUSH DI
1000:348a  93               XCHG AX,BX
LAB_1000_348b:
1000:348b  0bf6             OR SI,SI
1000:348d  7f0a             JG 0x1000:3499
1000:348f  0bdb             OR BX,BX
1000:3491  7506             JNZ 0x1000:3499
1000:3493  0bd2             OR DX,DX
1000:3495  7502             JNZ 0x1000:3499
1000:3497  eb1a             JMP 0x1000:34b3
LAB_1000_3499:
1000:3499  92               XCHG AX,DX
1000:349a  33d2             XOR DX,DX
1000:349c  f7f1             DIV CX
1000:349e  93               XCHG AX,BX
1000:349f  f7f1             DIV CX
1000:34a1  92               XCHG AX,DX
1000:34a2  87d3             XCHG BX,DX
1000:34a4  0430             ADD AL,0x30
1000:34a6  3c39             CMP AL,0x39
1000:34a8  7603             JBE 0x1000:34ad
1000:34aa  0246fd           ADD AL,byte ptr [BP + -0x3]
LAB_1000_34ad:
1000:34ad  aa               STOSB ES:DI
1000:34ae  8bc2             MOV AX,DX
1000:34b0  4e               DEC SI
1000:34b1  ebd8             JMP 0x1000:348b
LAB_1000_34b3:
1000:34b3  59               POP CX
1000:34b4  2bcf             SUB CX,DI
1000:34b6  47               INC DI
1000:34b7  fc               CLD
1000:34b8  c3               RET

; ==== lib_crt_1000_34b9 ====
1000:34b9  5f               POP DI
1000:34ba  5e               POP SI
1000:34bb  83ed02           SUB BP,0x2
1000:34be  8be5             MOV SP,BP
1000:34c0  1f               POP DS
1000:34c1  5d               POP BP
1000:34c2  4d               DEC BP
1000:34c3  cb               RETF

; ==== _close ====
1000:34c4  8cd8             MOV AX,DS
1000:34c6  90               NOP
1000:34c7  45               INC BP
1000:34c8  55               PUSH BP
1000:34c9  8bec             MOV BP,SP
1000:34cb  1e               PUSH DS
1000:34cc  8ed8             MOV DS,AX
1000:34ce  8b5e06           MOV BX,word ptr [BP + 0x6]
1000:34d1  3b1e100c         CMP BX,word ptr [0xc10]
1000:34d5  7206             JC 0x1000:34dd
1000:34d7  b80009           MOV AX,0x900
1000:34da  f9               STC
1000:34db  eb1b             JMP 0x1000:34f8
LAB_1000_34dd:
1000:34dd  b43e             MOV AH,0x3e
1000:34df  2ef70622050100   TEST word ptr CS:[0x522],0x1
1000:34e6  7407             JZ 0x1000:34ef
1000:34e8  9a6000f012       CALLF 0x12f0:0060
1000:34ed  eb02             JMP 0x1000:34f1
LAB_1000_34ef:
1000:34ef  cd21             INT 0x21
LAB_1000_34f1:
1000:34f1  7205             JC 0x1000:34f8
1000:34f3  c687160c00       MOV byte ptr [BX + 0xc16],0x0
LAB_1000_34f8:
1000:34f8  e96bf9           JMP 0x1000:2e66

; ==== lib_dos_1000_34fc ====
1000:34fc  8cd8             MOV AX,DS
1000:34fe  90               NOP
1000:34ff  45               INC BP
1000:3500  55               PUSH BP
1000:3501  8bec             MOV BP,SP
1000:3503  1e               PUSH DS
1000:3504  8ed8             MOV DS,AX
1000:3506  83ec02           SUB SP,0x2
1000:3509  8b5e06           MOV BX,word ptr [BP + 0x6]
1000:350c  a1100c           MOV AX,[0xc10]
1000:350f  833ee40d00       CMP word ptr [0xde4],0x0
1000:3514  740c             JZ 0x1000:3522
1000:3516  a1140c           MOV AX,[0xc14]
1000:3519  83fb02           CMP BX,0x2
1000:351c  7704             JA 0x1000:3522
1000:351e  8b1e100c         MOV BX,word ptr [0xc10]
LAB_1000_3522:
1000:3522  3bd8             CMP BX,AX
1000:3524  7207             JC 0x1000:352d
1000:3526  f9               STC
1000:3527  b80009           MOV AX,0x900
LAB_1000_352a:
1000:352a  e98200           JMP 0x1000:35af
LAB_1000_352d:
1000:352d  33c0             XOR AX,AX
1000:352f  8b4e0c           MOV CX,word ptr [BP + 0xc]
1000:3532  e3f6             JCXZ 0x1000:352a
1000:3534  f687160c02       TEST byte ptr [BX + 0xc16],0x2
1000:3539  75ef             JNZ 0x1000:352a
1000:353b  8b4e0c           MOV CX,word ptr [BP + 0xc]
1000:353e  3b1e100c         CMP BX,word ptr [0xc10]
1000:3542  1e               PUSH DS
1000:3543  c55608           LDS DX,[BP + 0x8]
1000:3546  7205             JC 0x1000:354d
1000:3548  e8b42b           CALL 0x1000:60ff
1000:354b  eb14             JMP 0x1000:3561
LAB_1000_354d:
1000:354d  b43f             MOV AH,0x3f
1000:354f  2ef70622050100   TEST word ptr CS:[0x522],0x1
1000:3556  7407             JZ 0x1000:355f
1000:3558  9a6000f012       CALLF 0x12f0:0060
1000:355d  eb02             JMP 0x1000:3561
LAB_1000_355f:
1000:355f  cd21             INT 0x21
LAB_1000_3561:
1000:3561  1f               POP DS
1000:3562  7304             JNC 0x1000:3568
1000:3564  b409             MOV AH,0x9
1000:3566  eb47             JMP 0x1000:35af
LAB_1000_3568:
1000:3568  f687160c80       TEST byte ptr [BX + 0xc16],0x80
1000:356d  7440             JZ 0x1000:35af
1000:356f  80a7160cfb       AND byte ptr [BX + 0xc16],0xfb
1000:3574  56               PUSH SI
1000:3575  57               PUSH DI
1000:3576  1e               PUSH DS
1000:3577  07               POP ES
1000:3578  8e5e0a           MOV DS,word ptr [BP + 0xa]
1000:357b  fc               CLD
1000:357c  8bf2             MOV SI,DX
1000:357e  8bfa             MOV DI,DX
1000:3580  8bc8             MOV CX,AX
1000:3582  e327             JCXZ 0x1000:35ab
1000:3584  b40d             MOV AH,0xd
1000:3586  803c0a           CMP byte ptr [SI],0xa
1000:3589  7506             JNZ 0x1000:3591
1000:358b  26808f160c04     OR byte ptr ES:[BX + 0xc16],0x4
LAB_1000_3591:
1000:3591  ac               LODSB SI
1000:3592  3ac4             CMP AL,AH
1000:3594  741c             JZ 0x1000:35b2
1000:3596  3c1a             CMP AL,0x1a
1000:3598  7508             JNZ 0x1000:35a2
1000:359a  26808f160c02     OR byte ptr ES:[BX + 0xc16],0x2
1000:35a0  eb05             JMP 0x1000:35a7
LAB_1000_35a2:
1000:35a2  8805             MOV byte ptr [DI],AL
1000:35a4  47               INC DI
LAB_1000_35a5:
1000:35a5  e2ea             LOOP 0x1000:3591
LAB_1000_35a7:
1000:35a7  8bc7             MOV AX,DI
1000:35a9  2bc2             SUB AX,DX
LAB_1000_35ab:
1000:35ab  06               PUSH ES
1000:35ac  1f               POP DS
LAB_1000_35ad:
1000:35ad  5f               POP DI
1000:35ae  5e               POP SI
LAB_1000_35af:
1000:35af  e9d3f8           JMP 0x1000:2e85
LAB_1000_35b2:
1000:35b2  83f901           CMP CX,0x1
1000:35b5  7407             JZ 0x1000:35be
1000:35b7  803c0a           CMP byte ptr [SI],0xa
1000:35ba  74e9             JZ 0x1000:35a5
1000:35bc  ebe4             JMP 0x1000:35a2
LAB_1000_35be:
1000:35be  06               PUSH ES
1000:35bf  1f               POP DS
1000:35c0  f687160c40       TEST byte ptr [BX + 0xc16],0x40
1000:35c5  7449             JZ 0x1000:3610
1000:35c7  3b1e100c         CMP BX,word ptr [0xc10]
1000:35cb  731b             JNC 0x1000:35e8
1000:35cd  b80044           MOV AX,0x4400
1000:35d0  2ef70622050100   TEST word ptr CS:[0x522],0x1
1000:35d7  7407             JZ 0x1000:35e0
1000:35d9  9a6000f012       CALLF 0x12f0:0060
1000:35de  eb02             JMP 0x1000:35e2
LAB_1000_35e0:
1000:35e0  cd21             INT 0x21
LAB_1000_35e2:
1000:35e2  f7c22000         TEST DX,0x20
1000:35e6  7524             JNZ 0x1000:360c
LAB_1000_35e8:
1000:35e8  1e               PUSH DS
1000:35e9  16               PUSH SS
1000:35ea  1f               POP DS
1000:35eb  8d56fd           LEA DX,[BP + -0x3]
1000:35ee  7205             JC 0x1000:35f5
1000:35f0  e80c2b           CALL 0x1000:60ff
1000:35f3  eb14             JMP 0x1000:3609
LAB_1000_35f5:
1000:35f5  b43f             MOV AH,0x3f
1000:35f7  2ef70622050100   TEST word ptr CS:[0x522],0x1
1000:35fe  7407             JZ 0x1000:3607
1000:3600  9a6000f012       CALLF 0x12f0:0060
1000:3605  eb02             JMP 0x1000:3609
LAB_1000_3607:
1000:3607  cd21             INT 0x21
LAB_1000_3609:
1000:3609  1f               POP DS
LAB_1000_360a:
1000:360a  72a1             JC 0x1000:35ad
LAB_1000_360c:
1000:360c  b00a             MOV AL,0xa
1000:360e  eb50             JMP 0x1000:3660
LAB_1000_3610:
1000:3610  1e               PUSH DS
1000:3611  16               PUSH SS
1000:3612  1f               POP DS
1000:3613  c646fd00         MOV byte ptr [BP + -0x3],0x0
1000:3617  8d56fd           LEA DX,[BP + -0x3]
1000:361a  b43f             MOV AH,0x3f
1000:361c  2ef70622050100   TEST word ptr CS:[0x522],0x1
1000:3623  7407             JZ 0x1000:362c
1000:3625  9a6000f012       CALLF 0x12f0:0060
1000:362a  eb02             JMP 0x1000:362e
LAB_1000_362c:
1000:362c  cd21             INT 0x21
LAB_1000_362e:
1000:362e  1f               POP DS
1000:362f  72d9             JC 0x1000:360a
1000:3631  0bc0             OR AX,AX
1000:3633  7429             JZ 0x1000:365e
1000:3635  837e0c01         CMP word ptr [BP + 0xc],0x1
1000:3639  7431             JZ 0x1000:366c
LAB_1000_363b:
1000:363b  b9ffff           MOV CX,0xffff
1000:363e  8bd1             MOV DX,CX
1000:3640  b80142           MOV AX,0x4201
1000:3643  2ef70622050100   TEST word ptr CS:[0x522],0x1
1000:364a  7407             JZ 0x1000:3653
1000:364c  9a6000f012       CALLF 0x12f0:0060
1000:3651  eb02             JMP 0x1000:3655
LAB_1000_3653:
1000:3653  cd21             INT 0x21
LAB_1000_3655:
1000:3655  b90100           MOV CX,0x1
1000:3658  807efd0a         CMP byte ptr [BP + -0x3],0xa
1000:365c  7408             JZ 0x1000:3666
LAB_1000_365e:
1000:365e  b00d             MOV AL,0xd
LAB_1000_3660:
1000:3660  c55608           LDS DX,[BP + 0x8]
1000:3663  e93cff           JMP 0x1000:35a2
LAB_1000_3666:
1000:3666  c55608           LDS DX,[BP + 0x8]
1000:3669  e939ff           JMP 0x1000:35a5
LAB_1000_366c:
1000:366c  807efd0a         CMP byte ptr [BP + -0x3],0xa
1000:3670  75c9             JNZ 0x1000:363b
1000:3672  eb98             JMP 0x1000:360c

; ==== _write ====
1000:3674  8cd8             MOV AX,DS
1000:3676  90               NOP
1000:3677  45               INC BP
1000:3678  55               PUSH BP
1000:3679  8bec             MOV BP,SP
1000:367b  1e               PUSH DS
1000:367c  8ed8             MOV DS,AX
1000:367e  83ec0a           SUB SP,0xa
1000:3681  8b5e06           MOV BX,word ptr [BP + 0x6]
1000:3684  a1100c           MOV AX,[0xc10]
1000:3687  8946f4           MOV word ptr [BP + -0xc],AX
1000:368a  833ee40d00       CMP word ptr [0xde4],0x0
1000:368f  740f             JZ 0x1000:36a0
1000:3691  a1140c           MOV AX,[0xc14]
1000:3694  83fb02           CMP BX,0x2
1000:3697  7707             JA 0x1000:36a0
1000:3699  8b1e100c         MOV BX,word ptr [0xc10]
1000:369d  895e06           MOV word ptr [BP + 0x6],BX
LAB_1000_36a0:
1000:36a0  3bd8             CMP BX,AX
1000:36a2  7207             JC 0x1000:36ab
1000:36a4  b80009           MOV AX,0x900
1000:36a7  f9               STC
LAB_1000_36a8:
1000:36a8  e9daf7           JMP 0x1000:2e85
LAB_1000_36ab:
1000:36ab  f687160c20       TEST byte ptr [BX + 0xc16],0x20
1000:36b0  741b             JZ 0x1000:36cd
1000:36b2  b80242           MOV AX,0x4202
1000:36b5  33c9             XOR CX,CX
1000:36b7  8bd1             MOV DX,CX
1000:36b9  2ef70622050100   TEST word ptr CS:[0x522],0x1
1000:36c0  7407             JZ 0x1000:36c9
1000:36c2  9a6000f012       CALLF 0x12f0:0060
1000:36c7  eb02             JMP 0x1000:36cb
LAB_1000_36c9:
1000:36c9  cd21             INT 0x21
LAB_1000_36cb:
1000:36cb  72db             JC 0x1000:36a8
LAB_1000_36cd:
1000:36cd  f687160c80       TEST byte ptr [BX + 0xc16],0x80
1000:36d2  747d             JZ 0x1000:3751
1000:36d4  8c5ef8           MOV word ptr [BP + -0x8],DS
1000:36d7  8e460a           MOV ES,word ptr [BP + 0xa]
1000:36da  c55608           LDS DX,[BP + 0x8]
1000:36dd  33c0             XOR AX,AX
1000:36df  8946fc           MOV word ptr [BP + -0x4],AX
1000:36e2  8946fa           MOV word ptr [BP + -0x6],AX
1000:36e5  fc               CLD
1000:36e6  57               PUSH DI
1000:36e7  56               PUSH SI
1000:36e8  8bfa             MOV DI,DX
1000:36ea  8bf2             MOV SI,DX
1000:36ec  8966f6           MOV word ptr [BP + -0xa],SP
1000:36ef  8b4e0c           MOV CX,word ptr [BP + 0xc]
1000:36f2  e33f             JCXZ 0x1000:3733
1000:36f4  b00a             MOV AL,0xa
1000:36f6  f2ae             SCASB.REPNE ES:DI
1000:36f8  7552             JNZ 0x1000:374c
1000:36fa  1e               PUSH DS
1000:36fb  8e5ef8           MOV DS,word ptr [BP + -0x8]
1000:36fe  9a34660010       CALLF 0x1000:6634
1000:3703  3da800           CMP AX,0xa8
1000:3706  764c             JBE 0x1000:3754
1000:3708  1f               POP DS
1000:3709  83ec02           SUB SP,0x2
1000:370c  8bdc             MOV BX,SP
1000:370e  ba0002           MOV DX,0x200
1000:3711  3d2802           CMP AX,0x228
1000:3714  7303             JNC 0x1000:3719
1000:3716  ba8000           MOV DX,0x80
LAB_1000_3719:
1000:3719  2be2             SUB SP,DX
1000:371b  8bd4             MOV DX,SP
1000:371d  8bfa             MOV DI,DX
1000:371f  16               PUSH SS
1000:3720  07               POP ES
1000:3721  8b4e0c           MOV CX,word ptr [BP + 0xc]
LAB_1000_3724:
1000:3724  ac               LODSB SI
1000:3725  3c0a             CMP AL,0xa
1000:3727  740d             JZ 0x1000:3736
LAB_1000_3729:
1000:3729  3bfb             CMP DI,BX
1000:372b  741a             JZ 0x1000:3747
LAB_1000_372d:
1000:372d  aa               STOSB ES:DI
1000:372e  e2f4             LOOP 0x1000:3724
1000:3730  e82800           CALL 0x1000:375b
LAB_1000_3733:
1000:3733  e99400           JMP 0x1000:37ca
LAB_1000_3736:
1000:3736  b00d             MOV AL,0xd
1000:3738  3bfb             CMP DI,BX
1000:373a  7503             JNZ 0x1000:373f
1000:373c  e81c00           CALL 0x1000:375b
LAB_1000_373f:
1000:373f  aa               STOSB ES:DI
1000:3740  b00a             MOV AL,0xa
1000:3742  ff46fa           INC word ptr [BP + -0x6]
1000:3745  ebe2             JMP 0x1000:3729
LAB_1000_3747:
1000:3747  e81100           CALL 0x1000:375b
1000:374a  ebe1             JMP 0x1000:372d
LAB_1000_374c:
1000:374c  5e               POP SI
1000:374d  5f               POP DI
1000:374e  8e5ef8           MOV DS,word ptr [BP + -0x8]
LAB_1000_3751:
1000:3751  e98700           JMP 0x1000:37db
LAB_1000_3754:
1000:3754  b8fcff           MOV AX,0xfffc
1000:3757  0e               PUSH CS
1000:3758  e8d129           CALL 0x1000:612c

; ==== _write_flushlf ====
1000:375b  50               PUSH AX
1000:375c  53               PUSH BX
1000:375d  51               PUSH CX
1000:375e  1e               PUSH DS
1000:375f  06               PUSH ES
1000:3760  1f               POP DS
1000:3761  8bcf             MOV CX,DI
1000:3763  2bca             SUB CX,DX
1000:3765  e32c             JCXZ 0x1000:3793
1000:3767  51               PUSH CX
1000:3768  8b5e06           MOV BX,word ptr [BP + 0x6]
1000:376b  3b5ef4           CMP BX,word ptr [BP + -0xc]
1000:376e  7205             JC 0x1000:3775
1000:3770  e88c29           CALL 0x1000:60ff
1000:3773  eb14             JMP 0x1000:3789
LAB_1000_3775:
1000:3775  b440             MOV AH,0x40
1000:3777  2ef70622050100   TEST word ptr CS:[0x522],0x1
1000:377e  7407             JZ 0x1000:3787
1000:3780  9a6000f012       CALLF 0x12f0:0060
1000:3785  eb02             JMP 0x1000:3789
LAB_1000_3787:
1000:3787  cd21             INT 0x21
LAB_1000_3789:
1000:3789  59               POP CX
1000:378a  720e             JC 0x1000:379a
1000:378c  0146fc           ADD word ptr [BP + -0x4],AX
1000:378f  3bc8             CMP CX,AX
1000:3791  7707             JA 0x1000:379a
LAB_1000_3793:
1000:3793  1f               POP DS
1000:3794  59               POP CX
1000:3795  5b               POP BX
1000:3796  58               POP AX
1000:3797  8bfa             MOV DI,DX
1000:3799  c3               RET
LAB_1000_379a:
1000:379a  9f               LAHF
1000:379b  1f               POP DS
1000:379c  83c408           ADD SP,0x8
1000:379f  837efc00         CMP word ptr [BP + -0x4],0x0
1000:37a3  7525             JNZ 0x1000:37ca
1000:37a5  9e               SAHF
1000:37a6  7304             JNC 0x1000:37ac
1000:37a8  b409             MOV AH,0x9
1000:37aa  eb24             JMP 0x1000:37d0
LAB_1000_37ac:
1000:37ac  8e5ef8           MOV DS,word ptr [BP + -0x8]
1000:37af  f687160c40       TEST byte ptr [BX + 0xc16],0x40
1000:37b4  740e             JZ 0x1000:37c4
1000:37b6  8e5e0a           MOV DS,word ptr [BP + 0xa]
1000:37b9  8b5e08           MOV BX,word ptr [BP + 0x8]
1000:37bc  803f1a           CMP byte ptr [BX],0x1a
1000:37bf  7503             JNZ 0x1000:37c4
1000:37c1  f8               CLC
1000:37c2  eb0c             JMP 0x1000:37d0
LAB_1000_37c4:
1000:37c4  f9               STC
1000:37c5  b8001c           MOV AX,0x1c00
1000:37c8  eb06             JMP 0x1000:37d0
LAB_1000_37ca:
1000:37ca  8b46fc           MOV AX,word ptr [BP + -0x4]
1000:37cd  2b46fa           SUB AX,word ptr [BP + -0x6]
LAB_1000_37d0:
1000:37d0  8b66f6           MOV SP,word ptr [BP + -0xa]
1000:37d3  5e               POP SI
1000:37d4  5f               POP DI
1000:37d5  8e5ef8           MOV DS,word ptr [BP + -0x8]
LAB_1000_37d8:
1000:37d8  e9aaf6           JMP 0x1000:2e85

; ==== _write_raw ====
1000:37db  8b4e0c           MOV CX,word ptr [BP + 0xc]
1000:37de  0bc9             OR CX,CX
1000:37e0  7505             JNZ 0x1000:37e7
1000:37e2  8bc1             MOV AX,CX
1000:37e4  e99ef6           JMP 0x1000:2e85
LAB_1000_37e7:
1000:37e7  1e               PUSH DS
1000:37e8  c55608           LDS DX,[BP + 0x8]
1000:37eb  3b5ef4           CMP BX,word ptr [BP + -0xc]
1000:37ee  7205             JC 0x1000:37f5
1000:37f0  e80c29           CALL 0x1000:60ff
1000:37f3  eb14             JMP 0x1000:3809
LAB_1000_37f5:
1000:37f5  b440             MOV AH,0x40
1000:37f7  2ef70622050100   TEST word ptr CS:[0x522],0x1
1000:37fe  7407             JZ 0x1000:3807
1000:3800  9a6000f012       CALLF 0x12f0:0060
1000:3805  eb02             JMP 0x1000:3809
LAB_1000_3807:
1000:3807  cd21             INT 0x21
LAB_1000_3809:
1000:3809  1e               PUSH DS
1000:380a  07               POP ES
1000:380b  1f               POP DS
1000:380c  7304             JNC 0x1000:3812
1000:380e  b409             MOV AH,0x9
1000:3810  ebc6             JMP 0x1000:37d8
LAB_1000_3812:
1000:3812  0bc0             OR AX,AX
1000:3814  75c2             JNZ 0x1000:37d8
1000:3816  f687160c40       TEST byte ptr [BX + 0xc16],0x40
1000:381b  740b             JZ 0x1000:3828
1000:381d  8bda             MOV BX,DX
1000:381f  26803f1a         CMP byte ptr ES:[BX],0x1a
1000:3823  7503             JNZ 0x1000:3828
1000:3825  f8               CLC
1000:3826  ebb0             JMP 0x1000:37d8
LAB_1000_3828:
1000:3828  f9               STC
1000:3829  b8001c           MOV AX,0x1c00
1000:382c  ebaa             JMP 0x1000:37d8

; ==== _fstrlen ====
1000:382e  55               PUSH BP
1000:382f  8bec             MOV BP,SP
1000:3831  8bd7             MOV DX,DI
1000:3833  c47e06           LES DI,[BP + 0x6]
1000:3836  33c0             XOR AX,AX
1000:3838  b9ffff           MOV CX,0xffff
1000:383b  f2ae             SCASB.REPNE ES:DI
1000:383d  f7d1             NOT CX
1000:383f  7501             JNZ 0x1000:3842
1000:3841  49               DEC CX
LAB_1000_3842:
1000:3842  91               XCHG AX,CX
1000:3843  8bfa             MOV DI,DX
1000:3845  5d               POP BP
1000:3846  cb               RETF

; ==== lib_crt_1000_3848 ====
1000:3848  55               PUSH BP
1000:3849  8bec             MOV BP,SP
1000:384b  57               PUSH DI
1000:384c  56               PUSH SI
1000:384d  1e               PUSH DS
1000:384e  c57606           LDS SI,[BP + 0x6]
1000:3851  33c0             XOR AX,AX
1000:3853  99               CWD
1000:3854  33db             XOR BX,BX
LAB_1000_3856:
1000:3856  ac               LODSB SI
1000:3857  3c20             CMP AL,0x20
1000:3859  74fb             JZ 0x1000:3856
1000:385b  3c09             CMP AL,0x9
1000:385d  74f7             JZ 0x1000:3856
1000:385f  50               PUSH AX
1000:3860  3c2d             CMP AL,0x2d
1000:3862  7404             JZ 0x1000:3868
1000:3864  3c2b             CMP AL,0x2b
1000:3866  7501             JNZ 0x1000:3869
LAB_1000_3868:
1000:3868  ac               LODSB SI
LAB_1000_3869:
1000:3869  3c39             CMP AL,0x39
1000:386b  771f             JA 0x1000:388c
1000:386d  2c30             SUB AL,0x30
1000:386f  721b             JC 0x1000:388c
1000:3871  d1e3             SHL BX,0x1
1000:3873  d1d2             RCL DX,0x1
1000:3875  8bcb             MOV CX,BX
1000:3877  8bfa             MOV DI,DX
1000:3879  d1e3             SHL BX,0x1
1000:387b  d1d2             RCL DX,0x1
1000:387d  d1e3             SHL BX,0x1
1000:387f  d1d2             RCL DX,0x1
1000:3881  03d9             ADD BX,CX
1000:3883  13d7             ADC DX,DI
1000:3885  03d8             ADD BX,AX
1000:3887  83d200           ADC DX,0x0
1000:388a  ebdc             JMP 0x1000:3868
LAB_1000_388c:
1000:388c  58               POP AX
1000:388d  3c2d             CMP AL,0x2d
1000:388f  93               XCHG AX,BX
1000:3890  7507             JNZ 0x1000:3899
1000:3892  f7d8             NEG AX
1000:3894  83d200           ADC DX,0x0
1000:3897  f7da             NEG DX
LAB_1000_3899:
1000:3899  1f               POP DS
1000:389a  5e               POP SI
1000:389b  5f               POP DI
1000:389c  5d               POP BP
1000:389d  cb               RETF

; ==== intdosx ====
1000:389e  8cd8             MOV AX,DS
1000:38a0  90               NOP
1000:38a1  45               INC BP
1000:38a2  55               PUSH BP
1000:38a3  8bec             MOV BP,SP
1000:38a5  1e               PUSH DS
1000:38a6  8ed8             MOV DS,AX
1000:38a8  56               PUSH SI
1000:38a9  57               PUSH DI
1000:38aa  1e               PUSH DS
1000:38ab  c57e06           LDS DI,[BP + 0x6]
1000:38ae  8b05             MOV AX,word ptr [DI]
1000:38b0  8b5d02           MOV BX,word ptr [DI + 0x2]
1000:38b3  8b4d04           MOV CX,word ptr [DI + 0x4]
1000:38b6  8b5506           MOV DX,word ptr [DI + 0x6]
1000:38b9  8b7508           MOV SI,word ptr [DI + 0x8]
1000:38bc  8b7d0a           MOV DI,word ptr [DI + 0xa]
1000:38bf  1f               POP DS
1000:38c0  2ef70622050100   TEST word ptr CS:[0x522],0x1
1000:38c7  7407             JZ 0x1000:38d0
1000:38c9  9a6000f012       CALLF 0x12f0:0060
1000:38ce  eb02             JMP 0x1000:38d2
LAB_1000_38d0:
1000:38d0  cd21             INT 0x21
LAB_1000_38d2:
1000:38d2  1e               PUSH DS
1000:38d3  57               PUSH DI
1000:38d4  c57e0a           LDS DI,[BP + 0xa]
1000:38d7  8905             MOV word ptr [DI],AX
1000:38d9  895d02           MOV word ptr [DI + 0x2],BX
1000:38dc  894d04           MOV word ptr [DI + 0x4],CX
1000:38df  895506           MOV word ptr [DI + 0x6],DX
1000:38e2  897508           MOV word ptr [DI + 0x8],SI
1000:38e5  8f450a           POP word ptr [DI + 0xa]
1000:38e8  7204             JC 0x1000:38ee
1000:38ea  33f6             XOR SI,SI
1000:38ec  eb0e             JMP 0x1000:38fc
LAB_1000_38ee:
1000:38ee  1f               POP DS
1000:38ef  1e               PUSH DS
1000:38f0  0e               PUSH CS
1000:38f1  e8a3f5           CALL 0x1000:2e97
1000:38f4  c57e0a           LDS DI,[BP + 0xa]
1000:38f7  be0100           MOV SI,0x1
1000:38fa  8b05             MOV AX,word ptr [DI]
LAB_1000_38fc:
1000:38fc  89750c           MOV word ptr [DI + 0xc],SI
1000:38ff  1f               POP DS
1000:3900  5f               POP DI
1000:3901  5e               POP SI
1000:3902  83ed02           SUB BP,0x2
1000:3905  8be5             MOV SP,BP
1000:3907  1f               POP DS
1000:3908  5d               POP BP
1000:3909  4d               DEC BP
1000:390a  cb               RETF

; ==== lib_dos_1000_390c ====
1000:390c  8cd8             MOV AX,DS
1000:390e  90               NOP
1000:390f  45               INC BP
1000:3910  55               PUSH BP
1000:3911  8bec             MOV BP,SP
1000:3913  1e               PUSH DS
1000:3914  8ed8             MOV DS,AX
1000:3916  56               PUSH SI
1000:3917  57               PUSH DI
1000:3918  1e               PUSH DS
1000:3919  c57e06           LDS DI,[BP + 0x6]
1000:391c  8b05             MOV AX,word ptr [DI]
1000:391e  8b5d02           MOV BX,word ptr [DI + 0x2]
1000:3921  8b4d04           MOV CX,word ptr [DI + 0x4]
1000:3924  8b5506           MOV DX,word ptr [DI + 0x6]
1000:3927  8b7508           MOV SI,word ptr [DI + 0x8]
1000:392a  ff750a           PUSH word ptr [DI + 0xa]
1000:392d  c57e0e           LDS DI,[BP + 0xe]
1000:3930  8e05             MOV ES,word ptr [DI]
1000:3932  8e5d06           MOV DS,word ptr [DI + 0x6]
1000:3935  5f               POP DI
1000:3936  2ef70622050100   TEST word ptr CS:[0x522],0x1
1000:393d  7407             JZ 0x1000:3946
1000:393f  9a6000f012       CALLF 0x12f0:0060
1000:3944  eb02             JMP 0x1000:3948
LAB_1000_3946:
1000:3946  cd21             INT 0x21
LAB_1000_3948:
1000:3948  57               PUSH DI
1000:3949  1e               PUSH DS
1000:394a  c57e0e           LDS DI,[BP + 0xe]
1000:394d  8c05             MOV word ptr [DI],ES
1000:394f  8f4506           POP word ptr [DI + 0x6]
1000:3952  c57e0a           LDS DI,[BP + 0xa]
1000:3955  8905             MOV word ptr [DI],AX
1000:3957  895d02           MOV word ptr [DI + 0x2],BX
1000:395a  894d04           MOV word ptr [DI + 0x4],CX
1000:395d  895506           MOV word ptr [DI + 0x6],DX
1000:3960  897508           MOV word ptr [DI + 0x8],SI
1000:3963  8f450a           POP word ptr [DI + 0xa]
1000:3966  7204             JC 0x1000:396c
1000:3968  33f6             XOR SI,SI
1000:396a  eb0e             JMP 0x1000:397a
LAB_1000_396c:
1000:396c  1f               POP DS
1000:396d  1e               PUSH DS
1000:396e  0e               PUSH CS
1000:396f  e825f5           CALL 0x1000:2e97
1000:3972  c57e0a           LDS DI,[BP + 0xa]
1000:3975  be0100           MOV SI,0x1
1000:3978  8b05             MOV AX,word ptr [DI]
LAB_1000_397a:
1000:397a  89750c           MOV word ptr [DI + 0xc],SI
1000:397d  1f               POP DS
1000:397e  5f               POP DI
1000:397f  5e               POP SI
1000:3980  83ed02           SUB BP,0x2
1000:3983  8be5             MOV SP,BP
1000:3985  1f               POP DS
1000:3986  5d               POP BP
1000:3987  4d               DEC BP
1000:3988  cb               RETF

; ==== lib_crt_1000_398a ====
1000:398a  45               INC BP
1000:398b  55               PUSH BP
1000:398c  8bec             MOV BP,SP
1000:398e  1e               PUSH DS
1000:398f  83ec1a           SUB SP,0x1a
1000:3992  57               PUSH DI
1000:3993  56               PUSH SI
1000:3994  8b7606           MOV SI,word ptr [BP + 0x6]
1000:3997  8b5e08           MOV BX,word ptr [BP + 0x8]
1000:399a  03db             ADD BX,BX
1000:399c  8bbf040e         MOV DI,word ptr [BX + 0xe04]
1000:39a0  f7c60300         TEST SI,0x3
1000:39a4  7507             JNZ 0x1000:39ad
1000:39a6  837e0802         CMP word ptr [BP + 0x8],0x2
1000:39aa  7e01             JLE 0x1000:39ad
1000:39ac  47               INC DI
LAB_1000_39ad:
1000:39ad  9a76670010       CALLF 0x1000:6776
1000:39b2  b83c00           MOV AX,0x3c
1000:39b5  99               CWD
1000:39b6  52               PUSH DX
1000:39b7  50               PUSH AX
1000:39b8  52               PUSH DX
1000:39b9  50               PUSH AX
1000:39ba  b81800           MOV AX,0x18
1000:39bd  99               CWD
1000:39be  52               PUSH DX
1000:39bf  50               PUSH AX
1000:39c0  8bc6             MOV AX,SI
1000:39c2  b96d01           MOV CX,0x16d
1000:39c5  f7e9             IMUL CX
1000:39c7  8bc8             MOV CX,AX
1000:39c9  8b460a           MOV AX,word ptr [BP + 0xa]
1000:39cc  8bda             MOV BX,DX
1000:39ce  99               CWD
1000:39cf  8946e4           MOV word ptr [BP + -0x1c],AX
1000:39d2  8956e6           MOV word ptr [BP + -0x1a],DX
1000:39d5  8d4403           LEA AX,[SI + 0x3]
1000:39d8  d1f8             SAR AX,0x1
1000:39da  d1f8             SAR AX,0x1
1000:39dc  99               CWD
1000:39dd  0346e4           ADD AX,word ptr [BP + -0x1c]
1000:39e0  1356e6           ADC DX,word ptr [BP + -0x1a]
1000:39e3  03c8             ADD CX,AX
1000:39e5  13da             ADC BX,DX
1000:39e7  8bc7             MOV AX,DI
1000:39e9  99               CWD
1000:39ea  03cf             ADD CX,DI
1000:39ec  13da             ADC BX,DX
1000:39ee  81c1440e         ADD CX,0xe44
1000:39f2  83d300           ADC BX,0x0
1000:39f5  53               PUSH BX
1000:39f6  51               PUSH CX
1000:39f7  9a8e110010       CALLF 0x1000:118e
1000:39fc  8bc8             MOV CX,AX
1000:39fe  8b460c           MOV AX,word ptr [BP + 0xc]
1000:3a01  8bda             MOV BX,DX
1000:3a03  99               CWD
1000:3a04  03c8             ADD CX,AX
1000:3a06  13da             ADC BX,DX
1000:3a08  53               PUSH BX
1000:3a09  51               PUSH CX
1000:3a0a  9a8e110010       CALLF 0x1000:118e
1000:3a0f  8bc8             MOV CX,AX
1000:3a11  8b460e           MOV AX,word ptr [BP + 0xe]
1000:3a14  8bda             MOV BX,DX
1000:3a16  99               CWD
1000:3a17  03c8             ADD CX,AX
1000:3a19  13da             ADC BX,DX
1000:3a1b  53               PUSH BX
1000:3a1c  51               PUSH CX
1000:3a1d  9a8e110010       CALLF 0x1000:118e
1000:3a22  8bc8             MOV CX,AX
1000:3a24  8b4610           MOV AX,word ptr [BP + 0x10]
1000:3a27  8bda             MOV BX,DX
1000:3a29  99               CWD
1000:3a2a  03c8             ADD CX,AX
1000:3a2c  13da             ADC BX,DX
1000:3a2e  030e240e         ADD CX,word ptr [0xe24]
1000:3a32  131e260e         ADC BX,word ptr [0xe26]
1000:3a36  894ee8           MOV word ptr [BP + -0x18],CX
1000:3a39  895eea           MOV word ptr [BP + -0x16],BX
1000:3a3c  8b460a           MOV AX,word ptr [BP + 0xa]
1000:3a3f  03c7             ADD AX,DI
1000:3a41  8946fa           MOV word ptr [BP + -0x6],AX
1000:3a44  8d4450           LEA AX,[SI + 0x50]
1000:3a47  8946f6           MOV word ptr [BP + -0xa],AX
1000:3a4a  8b4608           MOV AX,word ptr [BP + 0x8]
1000:3a4d  48               DEC AX
1000:3a4e  8946f4           MOV word ptr [BP + -0xc],AX
1000:3a51  8b460c           MOV AX,word ptr [BP + 0xc]
1000:3a54  8946f0           MOV word ptr [BP + -0x10],AX
1000:3a57  833e280e00       CMP word ptr [0xe28],0x0
1000:3a5c  741a             JZ 0x1000:3a78
1000:3a5e  8d46ec           LEA AX,[BP + -0x14]
1000:3a61  16               PUSH SS
1000:3a62  50               PUSH AX
1000:3a63  9ae0680010       CALLF 0x1000:68e0
1000:3a68  83c404           ADD SP,0x4
1000:3a6b  0bc0             OR AX,AX
1000:3a6d  7409             JZ 0x1000:3a78
1000:3a6f  816ee8100e       SUB word ptr [BP + -0x18],0xe10
1000:3a74  835eea00         SBB word ptr [BP + -0x16],0x0
LAB_1000_3a78:
1000:3a78  8b46e8           MOV AX,word ptr [BP + -0x18]
1000:3a7b  8b56ea           MOV DX,word ptr [BP + -0x16]
1000:3a7e  5e               POP SI
1000:3a7f  5f               POP DI
1000:3a80  8d66fe           LEA SP,[BP + -0x2]
1000:3a83  1f               POP DS
1000:3a84  5d               POP BP
1000:3a85  4d               DEC BP
1000:3a86  cb               RETF

; ==== lib_crt_1000_3a88 ====
1000:3a88  55               PUSH BP
1000:3a89  8bec             MOV BP,SP
1000:3a8b  8bd6             MOV DX,SI
1000:3a8d  1e               PUSH DS
1000:3a8e  c5760a           LDS SI,[BP + 0xa]
1000:3a91  c45e06           LES BX,[BP + 0x6]
1000:3a94  b0ff             MOV AL,0xff
LAB_1000_3a96:
1000:3a96  0ac0             OR AL,AL
1000:3a98  742d             JZ 0x1000:3ac7
1000:3a9a  ac               LODSB SI
1000:3a9b  268a27           MOV AH,byte ptr ES:[BX]
1000:3a9e  43               INC BX
1000:3a9f  3ae0             CMP AH,AL
1000:3aa1  74f3             JZ 0x1000:3a96
1000:3aa3  2c41             SUB AL,0x41
1000:3aa5  3c1a             CMP AL,0x1a
1000:3aa7  1ac9             SBB CL,CL
1000:3aa9  80e120           AND CL,0x20
1000:3aac  02c1             ADD AL,CL
1000:3aae  0441             ADD AL,0x41
1000:3ab0  86e0             XCHG AL,AH
1000:3ab2  2c41             SUB AL,0x41
1000:3ab4  3c1a             CMP AL,0x1a
1000:3ab6  1ac9             SBB CL,CL
1000:3ab8  80e120           AND CL,0x20
1000:3abb  02c1             ADD AL,CL
1000:3abd  0441             ADD AL,0x41
1000:3abf  3ac4             CMP AL,AH
1000:3ac1  74d3             JZ 0x1000:3a96
1000:3ac3  1ac0             SBB AL,AL
1000:3ac5  1cff             SBB AL,0xff
LAB_1000_3ac7:
1000:3ac7  98               CBW
1000:3ac8  1f               POP DS
1000:3ac9  8bf2             MOV SI,DX
1000:3acb  5d               POP BP
1000:3acc  cb               RETF

; ==== lib_crt_1000_3ace ====
1000:3ace  55               PUSH BP
1000:3acf  8bec             MOV BP,SP
1000:3ad1  83ec20           SUB SP,0x20
1000:3ad4  56               PUSH SI
1000:3ad5  57               PUSH DI
1000:3ad6  1e               PUSH DS
1000:3ad7  c5760a           LDS SI,[BP + 0xa]
1000:3ada  8cd0             MOV AX,SS
1000:3adc  8ec0             MOV ES,AX
1000:3ade  b91000           MOV CX,0x10
1000:3ae1  33c0             XOR AX,AX
1000:3ae3  8d7ee0           LEA DI,[BP + -0x20]
1000:3ae6  f3ab             STOSW.REP ES:DI
LAB_1000_3ae8:
1000:3ae8  ac               LODSB SI
1000:3ae9  0ac0             OR AL,AL
1000:3aeb  7414             JZ 0x1000:3b01
1000:3aed  8bf8             MOV DI,AX
1000:3aef  8bc8             MOV CX,AX
1000:3af1  b001             MOV AL,0x1
1000:3af3  80e107           AND CL,0x7
1000:3af6  d2e0             SHL AL,CL
1000:3af8  b103             MOV CL,0x3
1000:3afa  d3ef             SHR DI,CL
1000:3afc  0843e0           OR byte ptr [BP + DI + -0x20],AL
1000:3aff  ebe7             JMP 0x1000:3ae8
LAB_1000_3b01:
1000:3b01  c57606           LDS SI,[BP + 0x6]
1000:3b04  33d2             XOR DX,DX
LAB_1000_3b06:
1000:3b06  ac               LODSB SI
1000:3b07  25ff00           AND AX,0xff
1000:3b0a  7419             JZ 0x1000:3b25
1000:3b0c  8bf8             MOV DI,AX
1000:3b0e  8bc8             MOV CX,AX
1000:3b10  b001             MOV AL,0x1
1000:3b12  80e107           AND CL,0x7
1000:3b15  d2e0             SHL AL,CL
1000:3b17  b103             MOV CL,0x3
1000:3b19  d3ef             SHR DI,CL
1000:3b1b  2243e0           AND AL,byte ptr [BP + DI + -0x20]
1000:3b1e  74e6             JZ 0x1000:3b06
1000:3b20  8d44ff           LEA AX,[SI + -0x1]
1000:3b23  8cda             MOV DX,DS
LAB_1000_3b25:
1000:3b25  1f               POP DS
1000:3b26  5f               POP DI
1000:3b27  5e               POP SI
1000:3b28  8be5             MOV SP,BP
1000:3b2a  5d               POP BP
1000:3b2b  cb               RETF

; ==== atexit ====
1000:3b2c  55               PUSH BP
1000:3b2d  8bec             MOV BP,SP
1000:3b2f  b8ffff           MOV AX,0xffff
1000:3b32  eb05             JMP 0x1000:3b39
LAB_1000_3b39:
1000:3b39  8bc8             MOV CX,AX
1000:3b3b  99               CWD
1000:3b3c  8b1ef20c         MOV BX,word ptr [0xcf2]
1000:3b40  81fb4629         CMP BX,0x2946
1000:3b44  7414             JZ 0x1000:3b5a
1000:3b46  8306f20c04       ADD word ptr [0xcf2],0x4
1000:3b4b  8b5608           MOV DX,word ptr [BP + 0x8]
1000:3b4e  895702           MOV word ptr [BX + 0x2],DX
1000:3b51  8b4606           MOV AX,word ptr [BP + 0x6]
1000:3b54  8907             MOV word ptr [BX],AX
1000:3b56  e302             JCXZ 0x1000:3b5a
1000:3b58  33c0             XOR AX,AX
LAB_1000_3b5a:
1000:3b5a  8be5             MOV SP,BP
1000:3b5c  5d               POP BP
1000:3b5d  cb               RETF

; ==== lib_crt_1000_3b5e ====
1000:3b5e  45               INC BP
1000:3b5f  55               PUSH BP
1000:3b60  8bec             MOV BP,SP
1000:3b62  1e               PUSH DS
1000:3b63  83ec16           SUB SP,0x16
1000:3b66  8b460c           MOV AX,word ptr [BP + 0xc]
1000:3b69  0b460a           OR AX,word ptr [BP + 0xa]
1000:3b6c  7409             JZ 0x1000:3b77
1000:3b6e  c45e0a           LES BX,[BP + 0xa]
1000:3b71  26803f00         CMP byte ptr ES:[BX],0x0
1000:3b75  7515             JNZ 0x1000:3b8c
LAB_1000_3b77:
1000:3b77  ff760e           PUSH word ptr [BP + 0xe]
1000:3b7a  ff7608           PUSH word ptr [BP + 0x8]
1000:3b7d  ff7606           PUSH word ptr [BP + 0x6]
1000:3b80  9a666a0010       CALLF 0x1000:6a66
1000:3b85  83c406           ADD SP,0x6
1000:3b88  e90f03           JMP 0x1000:3e9a
LAB_1000_3b8c:
1000:3b8c  8b4608           MOV AX,word ptr [BP + 0x8]
1000:3b8f  0b4606           OR AX,word ptr [BP + 0x6]
1000:3b92  752a             JNZ 0x1000:3bbe
1000:3b94  b80401           MOV AX,0x104
1000:3b97  50               PUSH AX
1000:3b98  9ad4990010       CALLF 0x1000:99d4
1000:3b9d  83c402           ADD SP,0x2
1000:3ba0  8946f6           MOV word ptr [BP + -0xa],AX
1000:3ba3  8956f8           MOV word ptr [BP + -0x8],DX
1000:3ba6  0bd0             OR DX,AX
1000:3ba8  750c             JNZ 0x1000:3bb6
1000:3baa  c706fe0b0c00     MOV word ptr [0xbfe],0xc
LAB_1000_3bb0:
1000:3bb0  33c0             XOR AX,AX
1000:3bb2  99               CWD
1000:3bb3  e9e402           JMP 0x1000:3e9a
LAB_1000_3bb6:
1000:3bb6  c7460e0401       MOV word ptr [BP + 0xe],0x104
1000:3bbb  eb1b             JMP 0x1000:3bd8
LAB_1000_3bbe:
1000:3bbe  837e0e04         CMP word ptr [BP + 0xe],0x4
1000:3bc2  7308             JNC 0x1000:3bcc
1000:3bc4  c706fe0b2200     MOV word ptr [0xbfe],0x22
1000:3bca  ebe4             JMP 0x1000:3bb0
LAB_1000_3bcc:
1000:3bcc  8b4606           MOV AX,word ptr [BP + 0x6]
1000:3bcf  8b5608           MOV DX,word ptr [BP + 0x8]
1000:3bd2  8946f6           MOV word ptr [BP + -0xa],AX
1000:3bd5  8956f8           MOV word ptr [BP + -0x8],DX
LAB_1000_3bd8:
1000:3bd8  8b56f8           MOV DX,word ptr [BP + -0x8]
1000:3bdb  8946fa           MOV word ptr [BP + -0x6],AX
1000:3bde  8956fc           MOV word ptr [BP + -0x4],DX
1000:3be1  03460e           ADD AX,word ptr [BP + 0xe]
1000:3be4  48               DEC AX
1000:3be5  8946ee           MOV word ptr [BP + -0x12],AX
1000:3be8  c45e0a           LES BX,[BP + 0xa]
1000:3beb  26807f015c       CMP byte ptr ES:[BX + 0x1],0x5c
1000:3bf0  740a             JZ 0x1000:3bfc
1000:3bf2  26807f012f       CMP byte ptr ES:[BX + 0x1],0x2f
1000:3bf7  7403             JZ 0x1000:3bfc
1000:3bf9  e9ae00           JMP 0x1000:3caa
LAB_1000_3bfc:
1000:3bfc  26803f5c         CMP byte ptr ES:[BX],0x5c
1000:3c00  7409             JZ 0x1000:3c0b
1000:3c02  26803f2f         CMP byte ptr ES:[BX],0x2f
1000:3c06  7403             JZ 0x1000:3c0b
1000:3c08  e99f00           JMP 0x1000:3caa
LAB_1000_3c0b:
1000:3c0b  c746ea0000       MOV word ptr [BP + -0x16],0x0
LAB_1000_3c10:
1000:3c10  c45e0a           LES BX,[BP + 0xa]
1000:3c13  268a07           MOV AL,byte ptr ES:[BX]
1000:3c16  8846ec           MOV byte ptr [BP + -0x14],AL
1000:3c19  0ac0             OR AL,AL
1000:3c1b  7479             JZ 0x1000:3c96
1000:3c1d  c45ef6           LES BX,[BP + -0xa]
1000:3c20  ff460a           INC word ptr [BP + 0xa]
1000:3c23  268807           MOV byte ptr ES:[BX],AL
1000:3c26  395eee           CMP word ptr [BP + -0x12],BX
1000:3c29  7723             JA 0x1000:3c4e
LAB_1000_3c2b:
1000:3c2b  c706fe0b2200     MOV word ptr [0xbfe],0x22
LAB_1000_3c31:
1000:3c31  8b4608           MOV AX,word ptr [BP + 0x8]
1000:3c34  0b4606           OR AX,word ptr [BP + 0x6]
1000:3c37  7403             JZ 0x1000:3c3c
1000:3c39  e974ff           JMP 0x1000:3bb0
LAB_1000_3c3c:
1000:3c3c  ff76fc           PUSH word ptr [BP + -0x4]
1000:3c3f  ff76fa           PUSH word ptr [BP + -0x6]
1000:3c42  9a049a0010       CALLF 0x1000:9a04
1000:3c47  83c404           ADD SP,0x4
1000:3c4a  e963ff           JMP 0x1000:3bb0
LAB_1000_3c4e:
1000:3c4e  807eec5c         CMP byte ptr [BP + -0x14],0x5c
1000:3c52  7406             JZ 0x1000:3c5a
1000:3c54  807eec2f         CMP byte ptr [BP + -0x14],0x2f
1000:3c58  754a             JNZ 0x1000:3ca4
LAB_1000_3c5a:
1000:3c5a  ff46ea           INC word ptr [BP + -0x16]
1000:3c5d  26c6075c         MOV byte ptr ES:[BX],0x5c
1000:3c61  837eea02         CMP word ptr [BP + -0x16],0x2
1000:3c65  7511             JNZ 0x1000:3c78
1000:3c67  c45e0a           LES BX,[BP + 0xa]
1000:3c6a  26803f00         CMP byte ptr ES:[BX],0x0
1000:3c6e  7508             JNZ 0x1000:3c78
1000:3c70  c706fe0b1600     MOV word ptr [0xbfe],0x16
1000:3c76  ebb9             JMP 0x1000:3c31
LAB_1000_3c78:
1000:3c78  837eea03         CMP word ptr [BP + -0x16],0x3
1000:3c7c  7c12             JL 0x1000:3c90
1000:3c7e  c45ef6           LES BX,[BP + -0xa]
1000:3c81  26807fff5c       CMP byte ptr ES:[BX + -0x1],0x5c
1000:3c86  7508             JNZ 0x1000:3c90
1000:3c88  c706fe0b1600     MOV word ptr [0xbfe],0x16
1000:3c8e  eba1             JMP 0x1000:3c31
LAB_1000_3c90:
1000:3c90  837eea04         CMP word ptr [BP + -0x16],0x4
1000:3c94  750e             JNZ 0x1000:3ca4
LAB_1000_3c96:
1000:3c96  c45ef6           LES BX,[BP + -0xa]
1000:3c99  26c6075c         MOV byte ptr ES:[BX],0x5c
1000:3c9d  895ef2           MOV word ptr [BP + -0xe],BX
1000:3ca0  e9d101           JMP 0x1000:3e74
LAB_1000_3ca4:
1000:3ca4  ff46f6           INC word ptr [BP + -0xa]
1000:3ca7  e966ff           JMP 0x1000:3c10
LAB_1000_3caa:
1000:3caa  26807f013a       CMP byte ptr ES:[BX + 0x1],0x3a
1000:3caf  7525             JNZ 0x1000:3cd6
1000:3cb1  268a07           MOV AL,byte ptr ES:[BX]
1000:3cb4  c45ef6           LES BX,[BP + -0xa]
1000:3cb7  268807           MOV byte ptr ES:[BX],AL
1000:3cba  251f00           AND AX,0x1f
1000:3cbd  8946e8           MOV word ptr [BP + -0x18],AX
1000:3cc0  ff46f6           INC word ptr [BP + -0xa]
1000:3cc3  8b5ef6           MOV BX,word ptr [BP + -0xa]
1000:3cc6  26c6073a         MOV byte ptr ES:[BX],0x3a
1000:3cca  8d4701           LEA AX,[BX + 0x1]
1000:3ccd  8946f6           MOV word ptr [BP + -0xa],AX
1000:3cd0  83460a02         ADD word ptr [BP + 0xa],0x2
1000:3cd4  eb05             JMP 0x1000:3cdb
LAB_1000_3cd6:
1000:3cd6  c746e80000       MOV word ptr [BP + -0x18],0x0
LAB_1000_3cdb:
1000:3cdb  c45e0a           LES BX,[BP + 0xa]
1000:3cde  26803f5c         CMP byte ptr ES:[BX],0x5c
1000:3ce2  7406             JZ 0x1000:3cea
1000:3ce4  26803f2f         CMP byte ptr ES:[BX],0x2f
1000:3ce8  7526             JNZ 0x1000:3d10
LAB_1000_3cea:
1000:3cea  837ee800         CMP word ptr [BP + -0x18],0x0
1000:3cee  751a             JNZ 0x1000:3d0a
1000:3cf0  9a980b0010       CALLF 0x1000:0b98
1000:3cf5  0440             ADD AL,0x40
1000:3cf7  c45ef6           LES BX,[BP + -0xa]
1000:3cfa  ff46f6           INC word ptr [BP + -0xa]
1000:3cfd  268807           MOV byte ptr ES:[BX],AL
1000:3d00  8b5ef6           MOV BX,word ptr [BP + -0xa]
1000:3d03  ff46f6           INC word ptr [BP + -0xa]
1000:3d06  26c6073a         MOV byte ptr ES:[BX],0x3a
LAB_1000_3d0a:
1000:3d0a  ff460a           INC word ptr [BP + 0xa]
1000:3d0d  eb66             JMP 0x1000:3d75
LAB_1000_3d10:
1000:3d10  837ee800         CMP word ptr [BP + -0x18],0x0
1000:3d14  7407             JZ 0x1000:3d1d
1000:3d16  268a47fe         MOV AL,byte ptr ES:[BX + -0x2]
1000:3d1a  8846ec           MOV byte ptr [BP + -0x14],AL
LAB_1000_3d1d:
1000:3d1d  ff760e           PUSH word ptr [BP + 0xe]
1000:3d20  ff76fc           PUSH word ptr [BP + -0x4]
1000:3d23  ff76fa           PUSH word ptr [BP + -0x6]
1000:3d26  ff76e8           PUSH word ptr [BP + -0x18]
1000:3d29  9a846a0010       CALLF 0x1000:6a84
1000:3d2e  83c408           ADD SP,0x8
1000:3d31  0bd0             OR DX,AX
1000:3d33  7503             JNZ 0x1000:3d38
1000:3d35  e9f9fe           JMP 0x1000:3c31
LAB_1000_3d38:
1000:3d38  ff76fc           PUSH word ptr [BP + -0x4]
1000:3d3b  ff76fa           PUSH word ptr [BP + -0x6]
1000:3d3e  9a2e380010       CALLF 0x1000:382e
1000:3d43  83c404           ADD SP,0x4
1000:3d46  0346fa           ADD AX,word ptr [BP + -0x6]
1000:3d49  8b56fc           MOV DX,word ptr [BP + -0x4]
1000:3d4c  8946f6           MOV word ptr [BP + -0xa],AX
1000:3d4f  8956f8           MOV word ptr [BP + -0x8],DX
1000:3d52  837ee800         CMP word ptr [BP + -0x18],0x0
1000:3d56  7409             JZ 0x1000:3d61
1000:3d58  8a46ec           MOV AL,byte ptr [BP + -0x14]
1000:3d5b  c45efa           LES BX,[BP + -0x6]
1000:3d5e  268807           MOV byte ptr ES:[BX],AL
LAB_1000_3d61:
1000:3d61  c45ef6           LES BX,[BP + -0xa]
1000:3d64  26807fff5c       CMP byte ptr ES:[BX + -0x1],0x5c
1000:3d69  7407             JZ 0x1000:3d72
1000:3d6b  26807fff2f       CMP byte ptr ES:[BX + -0x1],0x2f
1000:3d70  7503             JNZ 0x1000:3d75
LAB_1000_3d72:
1000:3d72  ff4ef6           DEC word ptr [BP + -0xa]
LAB_1000_3d75:
1000:3d75  c45ef6           LES BX,[BP + -0xa]
1000:3d78  26c6075c         MOV byte ptr ES:[BX],0x5c
1000:3d7c  8b46fa           MOV AX,word ptr [BP + -0x6]
1000:3d7f  050200           ADD AX,0x2
1000:3d82  8946f2           MOV word ptr [BP + -0xe],AX
1000:3d85  e9ec00           JMP 0x1000:3e74
LAB_1000_3d88:
1000:3d88  26803f2e         CMP byte ptr ES:[BX],0x2e
1000:3d8c  755c             JNZ 0x1000:3dea
1000:3d8e  26807f012e       CMP byte ptr ES:[BX + 0x1],0x2e
1000:3d93  7555             JNZ 0x1000:3dea
1000:3d95  26807f025c       CMP byte ptr ES:[BX + 0x2],0x5c
1000:3d9a  740e             JZ 0x1000:3daa
1000:3d9c  26807f022f       CMP byte ptr ES:[BX + 0x2],0x2f
1000:3da1  7407             JZ 0x1000:3daa
1000:3da3  26807f0200       CMP byte ptr ES:[BX + 0x2],0x0
1000:3da8  7540             JNZ 0x1000:3dea
LAB_1000_3daa:
1000:3daa  ff4ef6           DEC word ptr [BP + -0xa]
1000:3dad  c45ef6           LES BX,[BP + -0xa]
1000:3db0  26803f5c         CMP byte ptr ES:[BX],0x5c
1000:3db4  740b             JZ 0x1000:3dc1
1000:3db6  26803f2f         CMP byte ptr ES:[BX],0x2f
1000:3dba  7405             JZ 0x1000:3dc1
1000:3dbc  395ef2           CMP word ptr [BP + -0xe],BX
1000:3dbf  72e9             JC 0x1000:3daa
LAB_1000_3dc1:
1000:3dc1  395ef2           CMP word ptr [BP + -0xe],BX
1000:3dc4  760a             JBE 0x1000:3dd0
1000:3dc6  c706fe0b0d00     MOV word ptr [0xbfe],0xd
1000:3dcc  e962fe           JMP 0x1000:3c31
LAB_1000_3dd0:
1000:3dd0  83460a02         ADD word ptr [BP + 0xa],0x2
1000:3dd4  c45e0a           LES BX,[BP + 0xa]
LAB_1000_3dd7:
1000:3dd7  26803f00         CMP byte ptr ES:[BX],0x0
1000:3ddb  7503             JNZ 0x1000:3de0
1000:3ddd  e99400           JMP 0x1000:3e74
LAB_1000_3de0:
1000:3de0  8d4701           LEA AX,[BX + 0x1]
1000:3de3  89460a           MOV word ptr [BP + 0xa],AX
1000:3de6  e98b00           JMP 0x1000:3e74
LAB_1000_3dea:
1000:3dea  26803f2e         CMP byte ptr ES:[BX],0x2e
1000:3dee  7541             JNZ 0x1000:3e31
1000:3df0  26807f015c       CMP byte ptr ES:[BX + 0x1],0x5c
1000:3df5  740e             JZ 0x1000:3e05
1000:3df7  26807f012f       CMP byte ptr ES:[BX + 0x1],0x2f
1000:3dfc  7407             JZ 0x1000:3e05
1000:3dfe  26807f0100       CMP byte ptr ES:[BX + 0x1],0x0
1000:3e03  752c             JNZ 0x1000:3e31
LAB_1000_3e05:
1000:3e05  ff460a           INC word ptr [BP + 0xa]
1000:3e08  8b5e0a           MOV BX,word ptr [BP + 0xa]
1000:3e0b  ebca             JMP 0x1000:3dd7
LAB_1000_3e0e:
1000:3e0e  26803f2f         CMP byte ptr ES:[BX],0x2f
1000:3e12  7426             JZ 0x1000:3e3a
1000:3e14  26803f00         CMP byte ptr ES:[BX],0x0
1000:3e18  7420             JZ 0x1000:3e3a
1000:3e1a  8b46f6           MOV AX,word ptr [BP + -0xa]
1000:3e1d  3946ee           CMP word ptr [BP + -0x12],AX
1000:3e20  7618             JBE 0x1000:3e3a
1000:3e22  268a07           MOV AL,byte ptr ES:[BX]
1000:3e25  ff46f6           INC word ptr [BP + -0xa]
1000:3e28  c45ef6           LES BX,[BP + -0xa]
1000:3e2b  ff460a           INC word ptr [BP + 0xa]
1000:3e2e  268807           MOV byte ptr ES:[BX],AL
LAB_1000_3e31:
1000:3e31  c45e0a           LES BX,[BP + 0xa]
1000:3e34  26803f5c         CMP byte ptr ES:[BX],0x5c
1000:3e38  75d4             JNZ 0x1000:3e0e
LAB_1000_3e3a:
1000:3e3a  8b46f6           MOV AX,word ptr [BP + -0xa]
1000:3e3d  3946ee           CMP word ptr [BP + -0x12],AX
1000:3e40  7703             JA 0x1000:3e45
1000:3e42  e9e6fd           JMP 0x1000:3c2b
LAB_1000_3e45:
1000:3e45  c45ef6           LES BX,[BP + -0xa]
1000:3e48  26803f5c         CMP byte ptr ES:[BX],0x5c
1000:3e4c  750a             JNZ 0x1000:3e58
1000:3e4e  c706fe0b1600     MOV word ptr [0xbfe],0x16
1000:3e54  e9dafd           JMP 0x1000:3c31
LAB_1000_3e58:
1000:3e58  ff46f6           INC word ptr [BP + -0xa]
1000:3e5b  8b5ef6           MOV BX,word ptr [BP + -0xa]
1000:3e5e  26c6075c         MOV byte ptr ES:[BX],0x5c
1000:3e62  c45e0a           LES BX,[BP + 0xa]
1000:3e65  26803f5c         CMP byte ptr ES:[BX],0x5c
1000:3e69  7406             JZ 0x1000:3e71
1000:3e6b  26803f2f         CMP byte ptr ES:[BX],0x2f
1000:3e6f  7503             JNZ 0x1000:3e74
LAB_1000_3e71:
1000:3e71  ff460a           INC word ptr [BP + 0xa]
LAB_1000_3e74:
1000:3e74  c45e0a           LES BX,[BP + 0xa]
1000:3e77  26803f00         CMP byte ptr ES:[BX],0x0
1000:3e7b  7403             JZ 0x1000:3e80
1000:3e7d  e908ff           JMP 0x1000:3d88
LAB_1000_3e80:
1000:3e80  c45ef6           LES BX,[BP + -0xa]
1000:3e83  26807fff3a       CMP byte ptr ES:[BX + -0x1],0x3a
1000:3e88  7503             JNZ 0x1000:3e8d
1000:3e8a  ff46f6           INC word ptr [BP + -0xa]
LAB_1000_3e8d:
1000:3e8d  8b5ef6           MOV BX,word ptr [BP + -0xa]
1000:3e90  26c60700         MOV byte ptr ES:[BX],0x0
1000:3e94  8b46fa           MOV AX,word ptr [BP + -0x6]
1000:3e97  8b56fc           MOV DX,word ptr [BP + -0x4]
LAB_1000_3e9a:
1000:3e9a  8d66fe           LEA SP,[BP + -0x2]
1000:3e9d  1f               POP DS
1000:3e9e  5d               POP BP
1000:3e9f  4d               DEC BP
1000:3ea0  cb               RETF

; ==== lib_crt_1000_401a ====
1000:401a  8cd8             MOV AX,DS
1000:401c  90               NOP
1000:401d  45               INC BP
1000:401e  55               PUSH BP
1000:401f  8bec             MOV BP,SP
1000:4021  1e               PUSH DS
1000:4022  8ed8             MOV DS,AX
1000:4024  83ec0a           SUB SP,0xa
1000:4027  c45e06           LES BX,[BP + 0x6]
1000:402a  268a07           MOV AL,byte ptr ES:[BX]
1000:402d  98               CBW
1000:402e  8bd8             MOV BX,AX
1000:4030  f687870a01       TEST byte ptr [BX + 0xa87],0x1
1000:4035  7405             JZ 0x1000:403c
1000:4037  8d4720           LEA AX,[BX + 0x20]
1000:403a  eb07             JMP 0x1000:4043
LAB_1000_403c:
1000:403c  8b5e06           MOV BX,word ptr [BP + 0x6]
1000:403f  268a07           MOV AL,byte ptr ES:[BX]
1000:4042  98               CBW
LAB_1000_4043:
1000:4043  3d6500           CMP AX,0x65
1000:4046  7413             JZ 0x1000:405b
LAB_1000_4048:
1000:4048  ff4606           INC word ptr [BP + 0x6]
1000:404b  8b5e06           MOV BX,word ptr [BP + 0x6]
1000:404e  268a07           MOV AL,byte ptr ES:[BX]
1000:4051  98               CBW
1000:4052  8bd8             MOV BX,AX
1000:4054  f687870a04       TEST byte ptr [BX + 0xa87],0x4
1000:4059  75ed             JNZ 0x1000:4048
LAB_1000_405b:
1000:405b  8b5e06           MOV BX,word ptr [BP + 0x6]
1000:405e  268a07           MOV AL,byte ptr ES:[BX]
1000:4061  8846fc           MOV byte ptr [BP + -0x4],AL
1000:4064  26c6072e         MOV byte ptr ES:[BX],0x2e
1000:4068  ff4606           INC word ptr [BP + 0x6]
LAB_1000_406b:
1000:406b  8b5e06           MOV BX,word ptr [BP + 0x6]
1000:406e  268a07           MOV AL,byte ptr ES:[BX]
1000:4071  8846fa           MOV byte ptr [BP + -0x6],AL
1000:4074  8a46fc           MOV AL,byte ptr [BP + -0x4]
1000:4077  268807           MOV byte ptr ES:[BX],AL
1000:407a  8a46fa           MOV AL,byte ptr [BP + -0x6]
1000:407d  8846fc           MOV byte ptr [BP + -0x4],AL
1000:4080  ff4606           INC word ptr [BP + 0x6]
1000:4083  26803f00         CMP byte ptr ES:[BX],0x0
1000:4087  75e2             JNZ 0x1000:406b
1000:4089  8d66fe           LEA SP,[BP + -0x2]
1000:408c  1f               POP DS
1000:408d  5d               POP BP
1000:408e  4d               DEC BP
1000:408f  cb               RETF

; ==== lib_crt_1000_4090 ====
1000:4090  8cd8             MOV AX,DS
1000:4092  90               NOP
1000:4093  45               INC BP
1000:4094  55               PUSH BP
1000:4095  8bec             MOV BP,SP
1000:4097  1e               PUSH DS
1000:4098  8ed8             MOV DS,AX
1000:409a  83ec08           SUB SP,0x8
1000:409d  eb0a             JMP 0x1000:40a9
LAB_1000_40a0:
1000:40a0  26803f2e         CMP byte ptr ES:[BX],0x2e
1000:40a4  740c             JZ 0x1000:40b2
1000:40a6  ff4606           INC word ptr [BP + 0x6]
LAB_1000_40a9:
1000:40a9  c45e06           LES BX,[BP + 0x6]
1000:40ac  26803f00         CMP byte ptr ES:[BX],0x0
1000:40b0  75ee             JNZ 0x1000:40a0
LAB_1000_40b2:
1000:40b2  ff4606           INC word ptr [BP + 0x6]
1000:40b5  26803f00         CMP byte ptr ES:[BX],0x0
1000:40b9  7452             JZ 0x1000:410d
1000:40bb  eb10             JMP 0x1000:40cd
LAB_1000_40be:
1000:40be  26803f65         CMP byte ptr ES:[BX],0x65
1000:40c2  7412             JZ 0x1000:40d6
1000:40c4  26803f45         CMP byte ptr ES:[BX],0x45
1000:40c8  740c             JZ 0x1000:40d6
1000:40ca  ff4606           INC word ptr [BP + 0x6]
LAB_1000_40cd:
1000:40cd  8b5e06           MOV BX,word ptr [BP + 0x6]
1000:40d0  26803f00         CMP byte ptr ES:[BX],0x0
1000:40d4  75e8             JNZ 0x1000:40be
LAB_1000_40d6:
1000:40d6  ff4e06           DEC word ptr [BP + 0x6]
1000:40d9  895efa           MOV word ptr [BP + -0x6],BX
1000:40dc  8c46fc           MOV word ptr [BP + -0x4],ES
1000:40df  eb04             JMP 0x1000:40e5
LAB_1000_40e2:
1000:40e2  ff4e06           DEC word ptr [BP + 0x6]
LAB_1000_40e5:
1000:40e5  8b5e06           MOV BX,word ptr [BP + 0x6]
1000:40e8  26803f30         CMP byte ptr ES:[BX],0x30
1000:40ec  74f4             JZ 0x1000:40e2
1000:40ee  26803f2e         CMP byte ptr ES:[BX],0x2e
1000:40f2  7503             JNZ 0x1000:40f7
1000:40f4  ff4e06           DEC word ptr [BP + 0x6]
LAB_1000_40f7:
1000:40f7  c45efa           LES BX,[BP + -0x6]
1000:40fa  ff46fa           INC word ptr [BP + -0x6]
1000:40fd  268a07           MOV AL,byte ptr ES:[BX]
1000:4100  ff4606           INC word ptr [BP + 0x6]
1000:4103  c45e06           LES BX,[BP + 0x6]
1000:4106  268807           MOV byte ptr ES:[BX],AL
1000:4109  0ac0             OR AL,AL
1000:410b  75ea             JNZ 0x1000:40f7
LAB_1000_410d:
1000:410d  8d66fe           LEA SP,[BP + -0x2]
1000:4110  1f               POP DS
1000:4111  5d               POP BP
1000:4112  4d               DEC BP
1000:4113  cb               RETF

; ==== lib_fp_1000_4114 ====
1000:4114  8cd8             MOV AX,DS
1000:4116  90               NOP
1000:4117  45               INC BP
1000:4118  55               PUSH BP
1000:4119  8bec             MOV BP,SP
1000:411b  1e               PUSH DS
1000:411c  8ed8             MOV DS,AX
1000:411e  83ec02           SUB SP,0x2
1000:4121  c45e06           LES BX,[BP + 0x6]
1000:4124  9b               WAIT
1000:4125  26dd07           FLD double ptr ES:[BX]
1000:4128  9b               WAIT
1000:4129  dc163e11         FCOM double ptr [0x113e]
1000:412d  9b               WAIT
1000:412e  ddd8             FSTP ST0
1000:4130  9bdd7efc         FSTSW word ptr [BP + -0x4]
1000:4134  90               NOP
1000:4135  9b               WAIT
1000:4136  8a66fd           MOV AH,byte ptr [BP + -0x3]
1000:4139  9e               SAHF
1000:413a  7206             JC 0x1000:4142
1000:413c  b80100           MOV AX,0x1
1000:413f  eb03             JMP 0x1000:4144
LAB_1000_4142:
1000:4142  33c0             XOR AX,AX
LAB_1000_4144:
1000:4144  8d66fe           LEA SP,[BP + -0x2]
1000:4147  1f               POP DS
1000:4148  5d               POP BP
1000:4149  4d               DEC BP
1000:414a  cb               RETF

; ==== lib_fp_1000_414c ====
1000:414c  8cd8             MOV AX,DS
1000:414e  90               NOP
1000:414f  45               INC BP
1000:4150  55               PUSH BP
1000:4151  8bec             MOV BP,SP
1000:4153  1e               PUSH DS
1000:4154  8ed8             MOV DS,AX
1000:4156  57               PUSH DI
1000:4157  56               PUSH SI
1000:4158  837e0600         CMP word ptr [BP + 0x6],0x0
1000:415c  741e             JZ 0x1000:417c
1000:415e  ff760e           PUSH word ptr [BP + 0xe]
1000:4161  ff760c           PUSH word ptr [BP + 0xc]
1000:4164  9ac6060010       CALLF 0x1000:06c6
1000:4169  83c404           ADD SP,0x4
1000:416c  1e               PUSH DS
1000:416d  8bf0             MOV SI,AX
1000:416f  8eda             MOV DS,DX
1000:4171  c47e08           LES DI,[BP + 0x8]
1000:4174  a5               MOVSW ES:DI,SI
1000:4175  a5               MOVSW ES:DI,SI
1000:4176  a5               MOVSW ES:DI,SI
1000:4177  a5               MOVSW ES:DI,SI
1000:4178  1f               POP DS
1000:4179  eb20             JMP 0x1000:419b
LAB_1000_417c:
1000:417c  ff760e           PUSH word ptr [BP + 0xe]
1000:417f  ff760c           PUSH word ptr [BP + 0xc]
1000:4182  9ac6060010       CALLF 0x1000:06c6
1000:4187  83c404           ADD SP,0x4
1000:418a  8ec2             MOV ES,DX
1000:418c  8bd8             MOV BX,AX
1000:418e  9b               WAIT
1000:418f  26dd07           FLD double ptr ES:[BX]
1000:4192  c45e08           LES BX,[BP + 0x8]
1000:4195  9b               WAIT
1000:4196  26d91f           FSTP float ptr ES:[BX]
1000:4199  90               NOP
1000:419a  9b               WAIT
LAB_1000_419b:
1000:419b  5e               POP SI
1000:419c  5f               POP DI
1000:419d  8d66fe           LEA SP,[BP + -0x2]
1000:41a0  1f               POP DS
1000:41a1  5d               POP BP
1000:41a2  4d               DEC BP
1000:41a3  cb               RETF

; ==== lib_crt_1000_41a4 ====
1000:41a4  8cd8             MOV AX,DS
1000:41a6  90               NOP
1000:41a7  45               INC BP
1000:41a8  55               PUSH BP
1000:41a9  8bec             MOV BP,SP
1000:41ab  1e               PUSH DS
1000:41ac  8ed8             MOV DS,AX
1000:41ae  83ec0a           SUB SP,0xa
1000:41b1  56               PUSH SI
1000:41b2  803e9e0d00       CMP byte ptr [0xd9e],0x0
1000:41b7  7441             JZ 0x1000:41fa
1000:41b9  a14428           MOV AX,[0x2844]
1000:41bc  8b164628         MOV DX,word ptr [0x2846]
1000:41c0  8946fa           MOV word ptr [BP + -0x6],AX
1000:41c3  8956fc           MOV word ptr [BP + -0x4],DX
1000:41c6  8ec2             MOV ES,DX
1000:41c8  8bd8             MOV BX,AX
1000:41ca  26833f2d         CMP word ptr ES:[BX],0x2d
1000:41ce  7506             JNZ 0x1000:41d6
1000:41d0  b80100           MOV AX,0x1
1000:41d3  eb03             JMP 0x1000:41d8
LAB_1000_41d6:
1000:41d6  33c0             XOR AX,AX
LAB_1000_41d8:
1000:41d8  03460a           ADD AX,word ptr [BP + 0xa]
1000:41db  8b560c           MOV DX,word ptr [BP + 0xc]
1000:41de  8946f6           MOV word ptr [BP + -0xa],AX
1000:41e1  8956f8           MOV word ptr [BP + -0x8],DX
1000:41e4  52               PUSH DX
1000:41e5  50               PUSH AX
1000:41e6  837e0e00         CMP word ptr [BP + 0xe],0x0
1000:41ea  7e06             JLE 0x1000:41f2
1000:41ec  b80100           MOV AX,0x1
1000:41ef  eb03             JMP 0x1000:41f4
LAB_1000_41f2:
1000:41f2  33c0             XOR AX,AX
LAB_1000_41f4:
1000:41f4  50               PUSH AX
1000:41f5  e85e04           CALL 0x1000:4656
1000:41f8  eb5b             JMP 0x1000:4255
LAB_1000_41fa:
1000:41fa  c45e06           LES BX,[BP + 0x6]
1000:41fd  26ff7706         PUSH word ptr ES:[BX + 0x6]
1000:4201  26ff7704         PUSH word ptr ES:[BX + 0x4]
1000:4205  26ff7702         PUSH word ptr ES:[BX + 0x2]
1000:4209  26ff37           PUSH word ptr ES:[BX]
1000:420c  9a7c6e0010       CALLF 0x1000:6e7c
1000:4211  83c408           ADD SP,0x8
1000:4214  8946fa           MOV word ptr [BP + -0x6],AX
1000:4217  8956fc           MOV word ptr [BP + -0x4],DX
1000:421a  52               PUSH DX
1000:421b  50               PUSH AX
1000:421c  8b460e           MOV AX,word ptr [BP + 0xe]
1000:421f  40               INC AX
1000:4220  50               PUSH AX
1000:4221  c45efa           LES BX,[BP + -0x6]
1000:4224  26833f2d         CMP word ptr ES:[BX],0x2d
1000:4228  7506             JNZ 0x1000:4230
1000:422a  b80100           MOV AX,0x1
1000:422d  eb03             JMP 0x1000:4232
LAB_1000_4230:
1000:4230  33c0             XOR AX,AX
LAB_1000_4232:
1000:4232  8946f4           MOV word ptr [BP + -0xc],AX
1000:4235  837e0e00         CMP word ptr [BP + 0xe],0x0
1000:4239  7e05             JLE 0x1000:4240
1000:423b  b80100           MOV AX,0x1
1000:423e  eb02             JMP 0x1000:4242
LAB_1000_4240:
1000:4240  33c0             XOR AX,AX
LAB_1000_4242:
1000:4242  0346f4           ADD AX,word ptr [BP + -0xc]
1000:4245  03460a           ADD AX,word ptr [BP + 0xa]
1000:4248  8b560c           MOV DX,word ptr [BP + 0xc]
1000:424b  52               PUSH DX
1000:424c  50               PUSH AX
1000:424d  9a48660010       CALLF 0x1000:6648
1000:4252  83c40a           ADD SP,0xa
LAB_1000_4255:
1000:4255  8b460a           MOV AX,word ptr [BP + 0xa]
1000:4258  8b560c           MOV DX,word ptr [BP + 0xc]
1000:425b  8946f6           MOV word ptr [BP + -0xa],AX
1000:425e  8956f8           MOV word ptr [BP + -0x8],DX
1000:4261  c45efa           LES BX,[BP + -0x6]
1000:4264  26833f2d         CMP word ptr ES:[BX],0x2d
1000:4268  750c             JNZ 0x1000:4276
1000:426a  8bd8             MOV BX,AX
1000:426c  8ec2             MOV ES,DX
1000:426e  26c6072d         MOV byte ptr ES:[BX],0x2d
1000:4272  40               INC AX
1000:4273  8946f6           MOV word ptr [BP + -0xa],AX
LAB_1000_4276:
1000:4276  837e0e00         CMP word ptr [BP + 0xe],0x0
1000:427a  7e12             JLE 0x1000:428e
1000:427c  c45ef6           LES BX,[BP + -0xa]
1000:427f  268a4701         MOV AL,byte ptr ES:[BX + 0x1]
1000:4283  268807           MOV byte ptr ES:[BX],AL
1000:4286  43               INC BX
1000:4287  895ef6           MOV word ptr [BP + -0xa],BX
1000:428a  26c6072e         MOV byte ptr ES:[BX],0x2e
LAB_1000_428e:
1000:428e  b8a30d           MOV AX,0xda3
1000:4291  1e               PUSH DS
1000:4292  50               PUSH AX
1000:4293  803e9e0d01       CMP byte ptr [0xd9e],0x1
1000:4298  1bc0             SBB AX,AX
1000:429a  f7d8             NEG AX
1000:429c  0346f6           ADD AX,word ptr [BP + -0xa]
1000:429f  8b56f8           MOV DX,word ptr [BP + -0x8]
1000:42a2  03460e           ADD AX,word ptr [BP + 0xe]
1000:42a5  52               PUSH DX
1000:42a6  50               PUSH AX
1000:42a7  9ac66b0010       CALLF 0x1000:6bc6
1000:42ac  83c408           ADD SP,0x8
1000:42af  8946f6           MOV word ptr [BP + -0xa],AX
1000:42b2  8956f8           MOV word ptr [BP + -0x8],DX
1000:42b5  837e1000         CMP word ptr [BP + 0x10],0x0
1000:42b9  7407             JZ 0x1000:42c2
1000:42bb  c45ef6           LES BX,[BP + -0xa]
1000:42be  26c60745         MOV byte ptr ES:[BX],0x45
LAB_1000_42c2:
1000:42c2  ff46f6           INC word ptr [BP + -0xa]
1000:42c5  c45efa           LES BX,[BP + -0x6]
1000:42c8  26c45f06         LES BX,ES:[BX + 0x6]
1000:42cc  26803f30         CMP byte ptr ES:[BX],0x30
1000:42d0  745c             JZ 0x1000:432e
1000:42d2  c45efa           LES BX,[BP + -0x6]
1000:42d5  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:42d9  4e               DEC SI
1000:42da  790d             JNS 0x1000:42e9
1000:42dc  8bc6             MOV AX,SI
1000:42de  f7d8             NEG AX
1000:42e0  8bf0             MOV SI,AX
1000:42e2  c45ef6           LES BX,[BP + -0xa]
1000:42e5  26c6072d         MOV byte ptr ES:[BX],0x2d
LAB_1000_42e9:
1000:42e9  ff46f6           INC word ptr [BP + -0xa]
1000:42ec  83fe64           CMP SI,0x64
1000:42ef  7c15             JL 0x1000:4306
1000:42f1  8bc6             MOV AX,SI
1000:42f3  b96400           MOV CX,0x64
1000:42f6  99               CWD
1000:42f7  f7f9             IDIV CX
1000:42f9  c45ef6           LES BX,[BP + -0xa]
1000:42fc  260007           ADD byte ptr ES:[BX],AL
1000:42ff  8bc6             MOV AX,SI
1000:4301  99               CWD
1000:4302  f7f9             IDIV CX
1000:4304  8bf2             MOV SI,DX
LAB_1000_4306:
1000:4306  ff46f6           INC word ptr [BP + -0xa]
1000:4309  83fe0a           CMP SI,0xa
1000:430c  7c15             JL 0x1000:4323
1000:430e  8bc6             MOV AX,SI
1000:4310  b90a00           MOV CX,0xa
1000:4313  99               CWD
1000:4314  f7f9             IDIV CX
1000:4316  c45ef6           LES BX,[BP + -0xa]
1000:4319  260007           ADD byte ptr ES:[BX],AL
1000:431c  8bc6             MOV AX,SI
1000:431e  99               CWD
1000:431f  f7f9             IDIV CX
1000:4321  8bf2             MOV SI,DX
LAB_1000_4323:
1000:4323  8bc6             MOV AX,SI
1000:4325  ff46f6           INC word ptr [BP + -0xa]
1000:4328  c45ef6           LES BX,[BP + -0xa]
1000:432b  260007           ADD byte ptr ES:[BX],AL
LAB_1000_432e:
1000:432e  8b460a           MOV AX,word ptr [BP + 0xa]
1000:4331  8b560c           MOV DX,word ptr [BP + 0xc]
1000:4334  5e               POP SI
1000:4335  8d66fe           LEA SP,[BP + -0x2]
1000:4338  1f               POP DS
1000:4339  5d               POP BP
1000:433a  4d               DEC BP
1000:433b  cb               RETF

; ==== lib_crt_1000_433c ====
1000:433c  8cd8             MOV AX,DS
1000:433e  90               NOP
1000:433f  45               INC BP
1000:4340  55               PUSH BP
1000:4341  8bec             MOV BP,SP
1000:4343  1e               PUSH DS
1000:4344  8ed8             MOV DS,AX
1000:4346  83ec04           SUB SP,0x4
1000:4349  c6069e0d01       MOV byte ptr [0xd9e],0x1
1000:434e  ff7610           PUSH word ptr [BP + 0x10]
1000:4351  ff760e           PUSH word ptr [BP + 0xe]
1000:4354  ff760c           PUSH word ptr [BP + 0xc]
1000:4357  ff760a           PUSH word ptr [BP + 0xa]
1000:435a  ff7608           PUSH word ptr [BP + 0x8]
1000:435d  ff7606           PUSH word ptr [BP + 0x6]
1000:4360  0e               PUSH CS
1000:4361  e840fe           CALL 0x1000:41a4
1000:4364  c6069e0d00       MOV byte ptr [0xd9e],0x0
1000:4369  8d66fe           LEA SP,[BP + -0x2]
1000:436c  1f               POP DS
1000:436d  5d               POP BP
1000:436e  4d               DEC BP
1000:436f  cb               RETF

; ==== lib_crt_1000_4370 ====
1000:4370  8cd8             MOV AX,DS
1000:4372  90               NOP
1000:4373  45               INC BP
1000:4374  55               PUSH BP
1000:4375  8bec             MOV BP,SP
1000:4377  1e               PUSH DS
1000:4378  8ed8             MOV DS,AX
1000:437a  83ec0e           SUB SP,0xe
1000:437d  56               PUSH SI
1000:437e  803e9e0d00       CMP byte ptr [0xd9e],0x0
1000:4383  7447             JZ 0x1000:43cc
1000:4385  a14428           MOV AX,[0x2844]
1000:4388  8b164628         MOV DX,word ptr [0x2846]
1000:438c  8946fa           MOV word ptr [BP + -0x6],AX
1000:438f  8956fc           MOV word ptr [BP + -0x4],DX
1000:4392  8ec2             MOV ES,DX
1000:4394  8bd8             MOV BX,AX
1000:4396  26833f2d         CMP word ptr ES:[BX],0x2d
1000:439a  7506             JNZ 0x1000:43a2
1000:439c  b80100           MOV AX,0x1
1000:439f  eb03             JMP 0x1000:43a4
LAB_1000_43a2:
1000:43a2  33c0             XOR AX,AX
LAB_1000_43a4:
1000:43a4  03460a           ADD AX,word ptr [BP + 0xa]
1000:43a7  8b560c           MOV DX,word ptr [BP + 0xc]
1000:43aa  8946f6           MOV word ptr [BP + -0xa],AX
1000:43ad  8956f8           MOV word ptr [BP + -0x8],DX
1000:43b0  8b0ea00d         MOV CX,word ptr [0xda0]
1000:43b4  394e0e           CMP word ptr [BP + 0xe],CX
1000:43b7  755d             JNZ 0x1000:4416
1000:43b9  8ec2             MOV ES,DX
1000:43bb  8bd8             MOV BX,AX
1000:43bd  8bf1             MOV SI,CX
1000:43bf  26c60030         MOV byte ptr ES:[BX + SI],0x30
1000:43c3  03d9             ADD BX,CX
1000:43c5  43               INC BX
1000:43c6  26c60700         MOV byte ptr ES:[BX],0x0
1000:43ca  eb4a             JMP 0x1000:4416
LAB_1000_43cc:
1000:43cc  c45e06           LES BX,[BP + 0x6]
1000:43cf  26ff7706         PUSH word ptr ES:[BX + 0x6]
1000:43d3  26ff7704         PUSH word ptr ES:[BX + 0x4]
1000:43d7  26ff7702         PUSH word ptr ES:[BX + 0x2]
1000:43db  26ff37           PUSH word ptr ES:[BX]
1000:43de  9a7c6e0010       CALLF 0x1000:6e7c
1000:43e3  83c408           ADD SP,0x8
1000:43e6  8946fa           MOV word ptr [BP + -0x6],AX
1000:43e9  8956fc           MOV word ptr [BP + -0x4],DX
1000:43ec  52               PUSH DX
1000:43ed  c45efa           LES BX,[BP + -0x6]
1000:43f0  50               PUSH AX
1000:43f1  268b4702         MOV AX,word ptr ES:[BX + 0x2]
1000:43f5  03460e           ADD AX,word ptr [BP + 0xe]
1000:43f8  50               PUSH AX
1000:43f9  26833f2d         CMP word ptr ES:[BX],0x2d
1000:43fd  7505             JNZ 0x1000:4404
1000:43ff  b80100           MOV AX,0x1
1000:4402  eb02             JMP 0x1000:4406
LAB_1000_4404:
1000:4404  33c0             XOR AX,AX
LAB_1000_4406:
1000:4406  03460a           ADD AX,word ptr [BP + 0xa]
1000:4409  8b560c           MOV DX,word ptr [BP + 0xc]
1000:440c  52               PUSH DX
1000:440d  50               PUSH AX
1000:440e  9a48660010       CALLF 0x1000:6648
1000:4413  83c40a           ADD SP,0xa
LAB_1000_4416:
1000:4416  8b460a           MOV AX,word ptr [BP + 0xa]
1000:4419  8b560c           MOV DX,word ptr [BP + 0xc]
1000:441c  8946f6           MOV word ptr [BP + -0xa],AX
1000:441f  8956f8           MOV word ptr [BP + -0x8],DX
1000:4422  c45efa           LES BX,[BP + -0x6]
1000:4425  26833f2d         CMP word ptr ES:[BX],0x2d
1000:4429  750c             JNZ 0x1000:4437
1000:442b  8bd8             MOV BX,AX
1000:442d  8ec2             MOV ES,DX
1000:442f  26c6072d         MOV byte ptr ES:[BX],0x2d
1000:4433  40               INC AX
1000:4434  8946f6           MOV word ptr [BP + -0xa],AX
LAB_1000_4437:
1000:4437  c45efa           LES BX,[BP + -0x6]
1000:443a  26837f0200       CMP word ptr ES:[BX + 0x2],0x0
1000:443f  7f19             JG 0x1000:445a
1000:4441  ff76f8           PUSH word ptr [BP + -0x8]
1000:4444  ff76f6           PUSH word ptr [BP + -0xa]
1000:4447  b80100           MOV AX,0x1
1000:444a  50               PUSH AX
1000:444b  e80802           CALL 0x1000:4656
1000:444e  c45ef6           LES BX,[BP + -0xa]
1000:4451  ff46f6           INC word ptr [BP + -0xa]
1000:4454  26c60730         MOV byte ptr ES:[BX],0x30
1000:4458  eb07             JMP 0x1000:4461
LAB_1000_445a:
1000:445a  268b4702         MOV AX,word ptr ES:[BX + 0x2]
1000:445e  0146f6           ADD word ptr [BP + -0xa],AX
LAB_1000_4461:
1000:4461  837e0e00         CMP word ptr [BP + 0xe],0x0
1000:4465  7e61             JLE 0x1000:44c8
1000:4467  ff76f8           PUSH word ptr [BP + -0x8]
1000:446a  ff76f6           PUSH word ptr [BP + -0xa]
1000:446d  b80100           MOV AX,0x1
1000:4470  50               PUSH AX
1000:4471  e8e201           CALL 0x1000:4656
1000:4474  c45ef6           LES BX,[BP + -0xa]
1000:4477  ff46f6           INC word ptr [BP + -0xa]
1000:447a  26c6072e         MOV byte ptr ES:[BX],0x2e
1000:447e  c45efa           LES BX,[BP + -0x6]
1000:4481  26837f0200       CMP word ptr ES:[BX + 0x2],0x0
1000:4486  7d40             JGE 0x1000:44c8
1000:4488  803e9e0d00       CMP byte ptr [0xd9e],0x0
1000:448d  7409             JZ 0x1000:4498
1000:448f  268b4702         MOV AX,word ptr ES:[BX + 0x2]
1000:4493  f7d8             NEG AX
1000:4495  eb0f             JMP 0x1000:44a6
LAB_1000_4498:
1000:4498  268b4702         MOV AX,word ptr ES:[BX + 0x2]
1000:449c  f7d8             NEG AX
1000:449e  3b460e           CMP AX,word ptr [BP + 0xe]
1000:44a1  7e03             JLE 0x1000:44a6
1000:44a3  8b460e           MOV AX,word ptr [BP + 0xe]
LAB_1000_44a6:
1000:44a6  89460e           MOV word ptr [BP + 0xe],AX
1000:44a9  ff76f8           PUSH word ptr [BP + -0x8]
1000:44ac  ff76f6           PUSH word ptr [BP + -0xa]
1000:44af  50               PUSH AX
1000:44b0  e8a301           CALL 0x1000:4656
1000:44b3  ff760e           PUSH word ptr [BP + 0xe]
1000:44b6  b83000           MOV AX,0x30
1000:44b9  50               PUSH AX
1000:44ba  ff76f8           PUSH word ptr [BP + -0x8]
1000:44bd  ff76f6           PUSH word ptr [BP + -0xa]
1000:44c0  9a026c0010       CALLF 0x1000:6c02
1000:44c5  83c408           ADD SP,0x8
LAB_1000_44c8:
1000:44c8  8b460a           MOV AX,word ptr [BP + 0xa]
1000:44cb  8b560c           MOV DX,word ptr [BP + 0xc]
1000:44ce  5e               POP SI
1000:44cf  8d66fe           LEA SP,[BP + -0x2]
1000:44d2  1f               POP DS
1000:44d3  5d               POP BP
1000:44d4  4d               DEC BP
1000:44d5  cb               RETF

; ==== lib_crt_1000_44d6 ====
1000:44d6  8cd8             MOV AX,DS
1000:44d8  90               NOP
1000:44d9  45               INC BP
1000:44da  55               PUSH BP
1000:44db  8bec             MOV BP,SP
1000:44dd  1e               PUSH DS
1000:44de  8ed8             MOV DS,AX
1000:44e0  83ec04           SUB SP,0x4
1000:44e3  c6069e0d01       MOV byte ptr [0xd9e],0x1
1000:44e8  ff760e           PUSH word ptr [BP + 0xe]
1000:44eb  ff760c           PUSH word ptr [BP + 0xc]
1000:44ee  ff760a           PUSH word ptr [BP + 0xa]
1000:44f1  ff7608           PUSH word ptr [BP + 0x8]
1000:44f4  ff7606           PUSH word ptr [BP + 0x6]
1000:44f7  0e               PUSH CS
1000:44f8  e875fe           CALL 0x1000:4370
1000:44fb  c6069e0d00       MOV byte ptr [0xd9e],0x0
1000:4500  8d66fe           LEA SP,[BP + -0x2]
1000:4503  1f               POP DS
1000:4504  5d               POP BP
1000:4505  4d               DEC BP
1000:4506  cb               RETF

; ==== lib_crt_1000_4508 ====
1000:4508  8cd8             MOV AX,DS
1000:450a  90               NOP
1000:450b  45               INC BP
1000:450c  55               PUSH BP
1000:450d  8bec             MOV BP,SP
1000:450f  1e               PUSH DS
1000:4510  8ed8             MOV DS,AX
1000:4512  83ec0a           SUB SP,0xa
1000:4515  c45e06           LES BX,[BP + 0x6]
1000:4518  26ff7706         PUSH word ptr ES:[BX + 0x6]
1000:451c  26ff7704         PUSH word ptr ES:[BX + 0x4]
1000:4520  26ff7702         PUSH word ptr ES:[BX + 0x2]
1000:4524  26ff37           PUSH word ptr ES:[BX]
1000:4527  9a7c6e0010       CALLF 0x1000:6e7c
1000:452c  83c408           ADD SP,0x8
1000:452f  a34428           MOV [0x2844],AX
1000:4532  89164628         MOV word ptr [0x2846],DX
1000:4536  c41e4428         LES BX,[0x2844]
1000:453a  268b4702         MOV AX,word ptr ES:[BX + 0x2]
1000:453e  48               DEC AX
1000:453f  a3a00d           MOV [0xda0],AX
1000:4542  26833f2d         CMP word ptr ES:[BX],0x2d
1000:4546  7506             JNZ 0x1000:454e
1000:4548  b80100           MOV AX,0x1
1000:454b  eb03             JMP 0x1000:4550
LAB_1000_454e:
1000:454e  33c0             XOR AX,AX
LAB_1000_4550:
1000:4550  03460a           ADD AX,word ptr [BP + 0xa]
1000:4553  8b560c           MOV DX,word ptr [BP + 0xc]
1000:4556  8946fa           MOV word ptr [BP + -0x6],AX
1000:4559  8956fc           MOV word ptr [BP + -0x4],DX
1000:455c  06               PUSH ES
1000:455d  53               PUSH BX
1000:455e  ff760e           PUSH word ptr [BP + 0xe]
1000:4561  52               PUSH DX
1000:4562  50               PUSH AX
1000:4563  9a48660010       CALLF 0x1000:6648
1000:4568  83c40a           ADD SP,0xa
1000:456b  c41e4428         LES BX,[0x2844]
1000:456f  268b4702         MOV AX,word ptr ES:[BX + 0x2]
1000:4573  48               DEC AX
1000:4574  8946f8           MOV word ptr [BP + -0x8],AX
1000:4577  3b06a00d         CMP AX,word ptr [0xda0]
1000:457b  7e05             JLE 0x1000:4582
1000:457d  b001             MOV AL,0x1
1000:457f  eb03             JMP 0x1000:4584
LAB_1000_4582:
1000:4582  32c0             XOR AL,AL
LAB_1000_4584:
1000:4584  a2a20d           MOV [0xda2],AL
1000:4587  8b46f8           MOV AX,word ptr [BP + -0x8]
1000:458a  a3a00d           MOV [0xda0],AX
1000:458d  3dfcff           CMP AX,0xfffc
caseD_9:
1000:4590  7c05             JL 0x1000:4597
1000:4592  3b460e           CMP AX,word ptr [BP + 0xe]
1000:4595  7c1b             JL 0x1000:45b2
LAB_1000_4597:
1000:4597  ff7610           PUSH word ptr [BP + 0x10]
1000:459a  ff760e           PUSH word ptr [BP + 0xe]
1000:459d  ff760c           PUSH word ptr [BP + 0xc]
1000:45a0  ff760a           PUSH word ptr [BP + 0xa]
1000:45a3  ff7608           PUSH word ptr [BP + 0x8]
1000:45a6  ff7606           PUSH word ptr [BP + 0x6]
1000:45a9  0e               PUSH CS
1000:45aa  e88ffd           CALL 0x1000:433c
1000:45ad  83c40c           ADD SP,0xc
1000:45b0  eb2e             JMP 0x1000:45e0
LAB_1000_45b2:
1000:45b2  803ea20d00       CMP byte ptr [0xda2],0x0
1000:45b7  7414             JZ 0x1000:45cd
LAB_1000_45b9:
1000:45b9  c45efa           LES BX,[BP + -0x6]
1000:45bc  ff46fa           INC word ptr [BP + -0x6]
1000:45bf  26803f00         CMP byte ptr ES:[BX],0x0
1000:45c3  75f4             JNZ 0x1000:45b9
1000:45c5  8b5efa           MOV BX,word ptr [BP + -0x6]
1000:45c8  26c647fe00       MOV byte ptr ES:[BX + -0x2],0x0
LAB_1000_45cd:
1000:45cd  ff760e           PUSH word ptr [BP + 0xe]
1000:45d0  ff760c           PUSH word ptr [BP + 0xc]
1000:45d3  ff760a           PUSH word ptr [BP + 0xa]
1000:45d6  ff7608           PUSH word ptr [BP + 0x8]
1000:45d9  ff7606           PUSH word ptr [BP + 0x6]
1000:45dc  0e               PUSH CS
1000:45dd  e8f6fe           CALL 0x1000:44d6
LAB_1000_45e0:
1000:45e0  8d66fe           LEA SP,[BP + -0x2]
1000:45e3  1f               POP DS
1000:45e4  5d               POP BP
1000:45e5  4d               DEC BP
1000:45e6  cb               RETF

; ==== lib_crt_1000_45e8 ====
1000:45e8  8cd8             MOV AX,DS
1000:45ea  90               NOP
1000:45eb  45               INC BP
1000:45ec  55               PUSH BP
1000:45ed  8bec             MOV BP,SP
1000:45ef  1e               PUSH DS
1000:45f0  8ed8             MOV DS,AX
1000:45f2  837e0e65         CMP word ptr [BP + 0xe],0x65
1000:45f6  7406             JZ 0x1000:45fe
1000:45f8  837e0e45         CMP word ptr [BP + 0xe],0x45
1000:45fc  751c             JNZ 0x1000:461a
LAB_1000_45fe:
1000:45fe  ff7612           PUSH word ptr [BP + 0x12]
1000:4601  ff7610           PUSH word ptr [BP + 0x10]
1000:4604  ff760c           PUSH word ptr [BP + 0xc]
1000:4607  ff760a           PUSH word ptr [BP + 0xa]
1000:460a  ff7608           PUSH word ptr [BP + 0x8]
1000:460d  ff7606           PUSH word ptr [BP + 0x6]
1000:4610  0e               PUSH CS
1000:4611  e890fb           CALL 0x1000:41a4
1000:4614  83c40c           ADD SP,0xc
1000:4617  eb35             JMP 0x1000:464e
LAB_1000_461a:
1000:461a  837e0e66         CMP word ptr [BP + 0xe],0x66
1000:461e  7518             JNZ 0x1000:4638
1000:4620  ff7610           PUSH word ptr [BP + 0x10]
1000:4623  ff760c           PUSH word ptr [BP + 0xc]
1000:4626  ff760a           PUSH word ptr [BP + 0xa]
1000:4629  ff7608           PUSH word ptr [BP + 0x8]
1000:462c  ff7606           PUSH word ptr [BP + 0x6]
1000:462f  0e               PUSH CS
1000:4630  e83dfd           CALL 0x1000:4370
1000:4633  83c40a           ADD SP,0xa
1000:4636  eb16             JMP 0x1000:464e
LAB_1000_4638:
1000:4638  ff7612           PUSH word ptr [BP + 0x12]
1000:463b  ff7610           PUSH word ptr [BP + 0x10]
1000:463e  ff760c           PUSH word ptr [BP + 0xc]
1000:4641  ff760a           PUSH word ptr [BP + 0xa]
1000:4644  ff7608           PUSH word ptr [BP + 0x8]
1000:4647  ff7606           PUSH word ptr [BP + 0x6]
1000:464a  0e               PUSH CS
1000:464b  e8bafe           CALL 0x1000:4508
LAB_1000_464e:
1000:464e  8d66fe           LEA SP,[BP + -0x2]
1000:4651  1f               POP DS
1000:4652  5d               POP BP
1000:4653  4d               DEC BP
1000:4654  cb               RETF

; ==== lib_crt_1000_4656 ====
1000:4656  55               PUSH BP
1000:4657  8bec             MOV BP,SP
1000:4659  837e0400         CMP word ptr [BP + 0x4],0x0
1000:465d  7424             JZ 0x1000:4683
1000:465f  ff7608           PUSH word ptr [BP + 0x8]
1000:4662  ff7606           PUSH word ptr [BP + 0x6]
1000:4665  9aac6b0010       CALLF 0x1000:6bac
1000:466a  83c404           ADD SP,0x4
1000:466d  40               INC AX
1000:466e  50               PUSH AX
1000:466f  ff7608           PUSH word ptr [BP + 0x8]
1000:4672  8b4606           MOV AX,word ptr [BP + 0x6]
1000:4675  50               PUSH AX
1000:4676  8b5608           MOV DX,word ptr [BP + 0x8]
1000:4679  034604           ADD AX,word ptr [BP + 0x4]
1000:467c  52               PUSH DX
1000:467d  50               PUSH AX
1000:467e  9a4a6c0010       CALLF 0x1000:6c4a
LAB_1000_4683:
1000:4683  8be5             MOV SP,BP
1000:4685  5d               POP BP
1000:4686  c20600           RET 0x6

; ==== lib_fp_1000_468a ====
1000:468a  8cd8             MOV AX,DS
1000:468c  90               NOP
1000:468d  45               INC BP
1000:468e  55               PUSH BP
1000:468f  8bec             MOV BP,SP
1000:4691  1e               PUSH DS
1000:4692  8ed8             MOV DS,AX
1000:4694  83ec12           SUB SP,0x12
1000:4697  803e980e00       CMP byte ptr [0xe98],0x0
1000:469c  740a             JZ 0x1000:46a8
LAB_1000_469e:
1000:469e  e8b526           CALL 0x1000:6d56
1000:46a1  c606e00d01       MOV byte ptr [0xde0],0x1
1000:46a6  eb71             JMP 0x1000:4719
LAB_1000_46a8:
1000:46a8  9b               WAIT
1000:46a9  d9c9             FXCH
1000:46ab  9b               WAIT
1000:46ac  dd16b00d         FST double ptr [0xdb0]
1000:46b0  9b               WAIT
1000:46b1  d9c9             FXCH
1000:46b3  9b               WAIT
1000:46b4  dd16b80d         FST double ptr [0xdb8]
1000:46b8  ebe4             JMP 0x1000:469e

; ==== lib_fp_1000_46ba ====
1000:46ba  8cd8             MOV AX,DS
1000:46bc  90               NOP
1000:46bd  45               INC BP
1000:46be  55               PUSH BP
1000:46bf  8bec             MOV BP,SP
1000:46c1  1e               PUSH DS
1000:46c2  8ed8             MOV DS,AX
1000:46c4  83ec12           SUB SP,0x12
1000:46c7  803e980e00       CMP byte ptr [0xe98],0x0
1000:46cc  740a             JZ 0x1000:46d8
LAB_1000_46ce:
1000:46ce  e84326           CALL 0x1000:6d14
1000:46d1  c606e00d01       MOV byte ptr [0xde0],0x1
1000:46d6  eb41             JMP 0x1000:4719
LAB_1000_46d8:
1000:46d8  9b               WAIT
1000:46d9  dd16b00d         FST double ptr [0xdb0]
1000:46dd  ebef             JMP 0x1000:46ce

; ==== crt_math_2arg_entry ====
1000:46e6  8cd8             MOV AX,DS
1000:46e8  90               NOP
1000:46e9  45               INC BP
1000:46ea  55               PUSH BP
1000:46eb  8bec             MOV BP,SP
1000:46ed  1e               PUSH DS
1000:46ee  8ed8             MOV DS,AX
1000:46f0  83ec12           SUB SP,0x12
1000:46f3  9b               WAIT
1000:46f4  dd4606           FLD double ptr [BP + 0x6]
1000:46f7  9b               WAIT
1000:46f8  dd460e           FLD double ptr [BP + 0xe]
1000:46fb  e85826           CALL 0x1000:6d56
1000:46fe  eb14             JMP 0x1000:4714

; ==== FUN_1000_4700 ====
1000:4700  8cd8             MOV AX,DS
1000:4702  90               NOP
1000:4703  45               INC BP
1000:4704  55               PUSH BP
1000:4705  8bec             MOV BP,SP
1000:4707  1e               PUSH DS
1000:4708  8ed8             MOV DS,AX
1000:470a  83ec12           SUB SP,0x12
1000:470d  9b               WAIT
1000:470e  dd4606           FLD double ptr [BP + 0x6]
1000:4711  e80026           CALL 0x1000:6d14
LAB_1000_4714:
1000:4714  c606e00d00       MOV byte ptr [0xde0],0x0

; ==== crt_math_exit ====
1000:4719  8a46ef           MOV AL,byte ptr [BP + -0x11]
1000:471c  0ac0             OR AL,AL
1000:471e  7f3b             JG 0x1000:475b
LAB_1000_4720:
1000:4720  9bdbe2           FCLEX
1000:4723  9b               WAIT
1000:4724  dd16f40b         FST double ptr [0xbf4]
1000:4728  9bdd7ef6         FSTSW word ptr [BP + -0xa]
1000:472c  90               NOP
1000:472d  9b               WAIT
1000:472e  f746f60800       TEST word ptr [BP + -0xa],0x8
1000:4733  7522             JNZ 0x1000:4757
1000:4735  3c06             CMP AL,0x6
1000:4737  7426             JZ 0x1000:475f
1000:4739  803ee00d00       CMP byte ptr [0xde0],0x0
1000:473e  750a             JNZ 0x1000:474a
1000:4740  9b               WAIT
1000:4741  dd1ef40b         FSTP double ptr [0xbf4]
1000:4745  b8f40b           MOV AX,0xbf4
1000:4748  8cda             MOV DX,DS
LAB_1000_474a:
1000:474a  9b               WAIT
1000:474b  d96efa           FLDCW word ptr [BP + -0x6]
1000:474e  90               NOP
1000:474f  9b               WAIT
1000:4750  8d66fe           LEA SP,[BP + -0x2]
1000:4753  1f               POP DS
1000:4754  5d               POP BP
1000:4755  4d               DEC BP
1000:4756  cb               RETF
LAB_1000_4757:
1000:4757  b003             MOV AL,0x3
1000:4759  eb04             JMP 0x1000:475f
LAB_1000_475b:
1000:475b  3c06             CMP AL,0x6
1000:475d  74c1             JZ 0x1000:4720
LAB_1000_475f:
1000:475f  98               CBW
1000:4760  a3aa0d           MOV [0xdaa],AX
1000:4763  56               PUSH SI
1000:4764  57               PUSH DI
1000:4765  8b5ef0           MOV BX,word ptr [BP + -0x10]
1000:4768  43               INC BX
1000:4769  891eac0d         MOV word ptr [0xdac],BX
1000:476d  8c1eae0d         MOV word ptr [0xdae],DS
1000:4771  c606df0d00       MOV byte ptr [0xddf],0x0
1000:4776  813f6c6f         CMP word ptr [BX],0x6f6c
1000:477a  750f             JNZ 0x1000:478b
1000:477c  807f0267         CMP byte ptr [BX + 0x2],0x67
1000:4780  7509             JNZ 0x1000:478b
1000:4782  3c02             CMP AL,0x2
1000:4784  7505             JNZ 0x1000:478b
1000:4786  c606df0d01       MOV byte ptr [0xddf],0x1
LAB_1000_478b:
1000:478b  803ee00d00       CMP byte ptr [0xde0],0x0
1000:4790  7518             JNZ 0x1000:47aa
1000:4792  9b               WAIT
1000:4793  dd4606           FLD double ptr [BP + 0x6]
1000:4796  9b               WAIT
1000:4797  dd1eb00d         FSTP double ptr [0xdb0]
1000:479b  807f0c01         CMP byte ptr [BX + 0xc],0x1
1000:479f  7409             JZ 0x1000:47aa
1000:47a1  9b               WAIT
1000:47a2  dd460e           FLD double ptr [BP + 0xe]
1000:47a5  9b               WAIT
1000:47a6  dd1eb80d         FSTP double ptr [0xdb8]
LAB_1000_47aa:
1000:47aa  96               XCHG AX,SI
1000:47ab  bfc80d           MOV DI,0xdc8
1000:47ae  33c9             XOR CX,CX
1000:47b0  8a4805           MOV CL,byte ptr [BX + SI + 0x5]
1000:47b3  03f9             ADD DI,CX
1000:47b5  ff25             JMP word ptr [DI]

; ==== lib_crt_1000_4842 ====
1000:4842  8cd8             MOV AX,DS
1000:4844  90               NOP
1000:4845  45               INC BP
1000:4846  55               PUSH BP
1000:4847  8bec             MOV BP,SP
1000:4849  1e               PUSH DS
1000:484a  8ed8             MOV DS,AX
1000:484c  83ec06           SUB SP,0x6
1000:484f  b85028           MOV AX,0x2850
1000:4852  1e               PUSH DS
1000:4853  50               PUSH AX
1000:4854  8d4efa           LEA CX,[BP + -0x6]
1000:4857  16               PUSH SS
1000:4858  51               PUSH CX
1000:4859  ff7608           PUSH word ptr [BP + 0x8]
1000:485c  ff7606           PUSH word ptr [BP + 0x6]
1000:485f  33d2             XOR DX,DX
1000:4861  52               PUSH DX
1000:4862  e8af25           CALL 0x1000:6e14
1000:4865  8946f8           MOV word ptr [BP + -0x8],AX
1000:4868  8b46fa           MOV AX,word ptr [BP + -0x6]
1000:486b  2b4606           SUB AX,word ptr [BP + 0x6]
1000:486e  a34a28           MOV [0x284a],AX
1000:4871  c70648280000     MOV word ptr [0x2848],0x0
1000:4877  f646f804         TEST byte ptr [BP + -0x8],0x4
1000:487b  7406             JZ 0x1000:4883
1000:487d  c70648280002     MOV word ptr [0x2848],0x200
LAB_1000_4883:
1000:4883  f646f802         TEST byte ptr [BP + -0x8],0x2
1000:4887  7405             JZ 0x1000:488e
1000:4889  800e482801       OR byte ptr [0x2848],0x1
LAB_1000_488e:
1000:488e  f646f801         TEST byte ptr [BP + -0x8],0x1
1000:4892  7405             JZ 0x1000:4899
1000:4894  800e492801       OR byte ptr [0x2849],0x1
LAB_1000_4899:
1000:4899  b84828           MOV AX,0x2848
1000:489c  8cda             MOV DX,DS
1000:489e  8d66fe           LEA SP,[BP + -0x2]
1000:48a1  1f               POP DS
1000:48a2  5d               POP BP
1000:48a3  4d               DEC BP
1000:48a4  cb               RETF

; ==== FUN_1000_48a6 ====
1000:48a6  45               INC BP
1000:48a7  55               PUSH BP
1000:48a8  8bec             MOV BP,SP
1000:48aa  1e               PUSH DS
1000:48ab  06               PUSH ES
1000:48ac  50               PUSH AX
1000:48ad  53               PUSH BX
1000:48ae  51               PUSH CX
1000:48af  52               PUSH DX
1000:48b0  32e4             XOR AH,AH
1000:48b2  83c0e4           ADD AX,-0x1c
1000:48b5  50               PUSH AX
1000:48b6  9a94610010       CALLF 0x1000:6194
1000:48bb  8ed8             MOV DS,AX
1000:48bd  58               POP AX
1000:48be  e8efe4           CALL 0x1000:2db0
1000:48c1  5a               POP DX
1000:48c2  59               POP CX
1000:48c3  5b               POP BX
1000:48c4  58               POP AX
1000:48c5  07               POP ES
1000:48c6  1f               POP DS
1000:48c7  5d               POP BP
1000:48c8  4d               DEC BP
1000:48c9  cb               RETF

; ==== streambuf_ctor ====
1000:48ca  55               PUSH BP
1000:48cb  8bec             MOV BP,SP
1000:48cd  c45e06           LES BX,[BP + 0x6]
1000:48d0  26c707581a       MOV word ptr ES:[BX],0x1a58
1000:48d5  26c747022010     MOV word ptr ES:[BX + 0x2],0x1020
1000:48db  33c0             XOR AX,AX
1000:48dd  26894704         MOV word ptr ES:[BX + 0x4],AX
1000:48e1  26894706         MOV word ptr ES:[BX + 0x6],AX
1000:48e5  26c74708ffff     MOV word ptr ES:[BX + 0x8],0xffff
1000:48eb  2689470c         MOV word ptr ES:[BX + 0xc],AX
1000:48ef  2689470a         MOV word ptr ES:[BX + 0xa],AX
1000:48f3  26894710         MOV word ptr ES:[BX + 0x10],AX
1000:48f7  2689470e         MOV word ptr ES:[BX + 0xe],AX
1000:48fb  26894714         MOV word ptr ES:[BX + 0x14],AX
1000:48ff  26894712         MOV word ptr ES:[BX + 0x12],AX
1000:4903  26894718         MOV word ptr ES:[BX + 0x18],AX
1000:4907  26894716         MOV word ptr ES:[BX + 0x16],AX
1000:490b  2689471c         MOV word ptr ES:[BX + 0x1c],AX
1000:490f  2689471a         MOV word ptr ES:[BX + 0x1a],AX
1000:4913  26894720         MOV word ptr ES:[BX + 0x20],AX
1000:4917  2689471e         MOV word ptr ES:[BX + 0x1e],AX
1000:491b  26894724         MOV word ptr ES:[BX + 0x24],AX
1000:491f  26894722         MOV word ptr ES:[BX + 0x22],AX
1000:4923  26894728         MOV word ptr ES:[BX + 0x28],AX
1000:4927  26894726         MOV word ptr ES:[BX + 0x26],AX
1000:492b  8bc3             MOV AX,BX
1000:492d  8cc2             MOV DX,ES
1000:492f  5d               POP BP
1000:4930  ca0400           RETF 0x4

; ==== lib_ios_1000_4934 ====
1000:4934  55               PUSH BP
1000:4935  8bec             MOV BP,SP
1000:4937  83ec04           SUB SP,0x4
1000:493a  c45e06           LES BX,[BP + 0x6]
1000:493d  26c707581a       MOV word ptr ES:[BX],0x1a58
1000:4942  26c747022010     MOV word ptr ES:[BX + 0x2],0x1020
1000:4948  33c0             XOR AX,AX
1000:494a  26894704         MOV word ptr ES:[BX + 0x4],AX
1000:494e  26894706         MOV word ptr ES:[BX + 0x6],AX
1000:4952  26c74708ffff     MOV word ptr ES:[BX + 0x8],0xffff
1000:4958  8b4e0c           MOV CX,word ptr [BP + 0xc]
1000:495b  8b560e           MOV DX,word ptr [BP + 0xe]
1000:495e  26894f0a         MOV word ptr ES:[BX + 0xa],CX
1000:4962  2689570c         MOV word ptr ES:[BX + 0xc],DX
1000:4966  034e0a           ADD CX,word ptr [BP + 0xa]
1000:4969  26894f0e         MOV word ptr ES:[BX + 0xe],CX
1000:496d  26895710         MOV word ptr ES:[BX + 0x10],DX
1000:4971  2bc9             SUB CX,CX
1000:4973  26894f14         MOV word ptr ES:[BX + 0x14],CX
1000:4977  26894f12         MOV word ptr ES:[BX + 0x12],CX
1000:497b  26894f18         MOV word ptr ES:[BX + 0x18],CX
1000:497f  26894f16         MOV word ptr ES:[BX + 0x16],CX
1000:4983  26894f1c         MOV word ptr ES:[BX + 0x1c],CX
1000:4987  26894f1a         MOV word ptr ES:[BX + 0x1a],CX
1000:498b  26894f20         MOV word ptr ES:[BX + 0x20],CX
1000:498f  26894f1e         MOV word ptr ES:[BX + 0x1e],CX
1000:4993  26894f24         MOV word ptr ES:[BX + 0x24],CX
1000:4997  26894f22         MOV word ptr ES:[BX + 0x22],CX
1000:499b  26894f28         MOV word ptr ES:[BX + 0x28],CX
1000:499f  26894f26         MOV word ptr ES:[BX + 0x26],CX
1000:49a3  8bca             MOV CX,DX
1000:49a5  0b4e0c           OR CX,word ptr [BP + 0xc]
1000:49a8  7412             JZ 0x1000:49bc
1000:49aa  837e0a01         CMP word ptr [BP + 0xa],0x1
1000:49ae  1bc9             SBB CX,CX
1000:49b0  f7d9             NEG CX
1000:49b2  894efe           MOV word ptr [BP + -0x2],CX
1000:49b5  894efc           MOV word ptr [BP + -0x4],CX
1000:49b8  3bc8             CMP CX,AX
1000:49ba  7416             JZ 0x1000:49d2
LAB_1000_49bc:
1000:49bc  26c747060100     MOV word ptr ES:[BX + 0x6],0x1
1000:49c2  2689470c         MOV word ptr ES:[BX + 0xc],AX
1000:49c6  2689470a         MOV word ptr ES:[BX + 0xa],AX
1000:49ca  26894710         MOV word ptr ES:[BX + 0x10],AX
1000:49ce  2689470e         MOV word ptr ES:[BX + 0xe],AX
LAB_1000_49d2:
1000:49d2  8bc3             MOV AX,BX
1000:49d4  8cc2             MOV DX,ES
1000:49d6  8be5             MOV SP,BP
1000:49d8  5d               POP BP
1000:49d9  ca0a00           RETF 0xa

; ==== lib_ios_1000_49dc ====
1000:49dc  55               PUSH BP
1000:49dd  8bec             MOV BP,SP
1000:49df  83ec0c           SUB SP,0xc
1000:49e2  c45e06           LES BX,[BP + 0x6]
1000:49e5  26c707581a       MOV word ptr ES:[BX],0x1a58
1000:49ea  26c747022010     MOV word ptr ES:[BX + 0x2],0x1020
1000:49f0  06               PUSH ES
1000:49f1  53               PUSH BX
1000:49f2  9ad84b0010       CALLF 0x1000:4bd8
1000:49f7  c45e06           LES BX,[BP + 0x6]
1000:49fa  26837f0400       CMP word ptr ES:[BX + 0x4],0x0
1000:49ff  7427             JZ 0x1000:4a28
1000:4a01  268b470a         MOV AX,word ptr ES:[BX + 0xa]
1000:4a05  268b570c         MOV DX,word ptr ES:[BX + 0xc]
1000:4a09  8946fc           MOV word ptr [BP + -0x4],AX
1000:4a0c  8956fe           MOV word ptr [BP + -0x2],DX
1000:4a0f  8946f8           MOV word ptr [BP + -0x8],AX
1000:4a12  8956fa           MOV word ptr [BP + -0x6],DX
1000:4a15  8bda             MOV BX,DX
1000:4a17  0bd0             OR DX,AX
1000:4a19  740d             JZ 0x1000:4a28
1000:4a1b  8946f4           MOV word ptr [BP + -0xc],AX
1000:4a1e  895ef6           MOV word ptr [BP + -0xa],BX
1000:4a21  53               PUSH BX
1000:4a22  50               PUSH AX
1000:4a23  9aa4830010       CALLF 0x1000:83a4
LAB_1000_4a28:
1000:4a28  8be5             MOV SP,BP
1000:4a2a  5d               POP BP
1000:4a2b  ca0400           RETF 0x4

; ==== lib_crt_1000_4a2e ====
1000:4a2e  55               PUSH BP
1000:4a2f  8bec             MOV BP,SP
1000:4a31  83ec04           SUB SP,0x4
1000:4a34  c45e06           LES BX,[BP + 0x6]
1000:4a37  268b470c         MOV AX,word ptr ES:[BX + 0xc]
1000:4a3b  260b470a         OR AX,word ptr ES:[BX + 0xa]
1000:4a3f  754b             JNZ 0x1000:4a8c
1000:4a41  8b460e           MOV AX,word ptr [BP + 0xe]
1000:4a44  0b460c           OR AX,word ptr [BP + 0xc]
1000:4a47  7414             JZ 0x1000:4a5d
1000:4a49  837e0a01         CMP word ptr [BP + 0xa],0x1
1000:4a4d  1bc0             SBB AX,AX
1000:4a4f  f7d8             NEG AX
1000:4a51  8bc8             MOV CX,AX
1000:4a53  8946fe           MOV word ptr [BP + -0x2],AX
1000:4a56  8946fc           MOV word ptr [BP + -0x4],AX
1000:4a59  0bc8             OR CX,AX
1000:4a5b  7409             JZ 0x1000:4a66
LAB_1000_4a5d:
1000:4a5d  26c747060100     MOV word ptr ES:[BX + 0x6],0x1
1000:4a63  eb20             JMP 0x1000:4a85
LAB_1000_4a66:
1000:4a66  8b460c           MOV AX,word ptr [BP + 0xc]
1000:4a69  8b560e           MOV DX,word ptr [BP + 0xe]
1000:4a6c  2689470a         MOV word ptr ES:[BX + 0xa],AX
1000:4a70  2689570c         MOV word ptr ES:[BX + 0xc],DX
1000:4a74  03460a           ADD AX,word ptr [BP + 0xa]
1000:4a77  2689470e         MOV word ptr ES:[BX + 0xe],AX
1000:4a7b  26895710         MOV word ptr ES:[BX + 0x10],DX
1000:4a7f  26c747060000     MOV word ptr ES:[BX + 0x6],0x0
LAB_1000_4a85:
1000:4a85  8bc3             MOV AX,BX
1000:4a87  8cc2             MOV DX,ES
1000:4a89  eb04             JMP 0x1000:4a8f
LAB_1000_4a8c:
1000:4a8c  33c0             XOR AX,AX
1000:4a8e  99               CWD
LAB_1000_4a8f:
1000:4a8f  8be5             MOV SP,BP
1000:4a91  5d               POP BP
1000:4a92  ca0a00           RETF 0xa

; ==== lib_crt_1000_4a96 ====
1000:4a96  55               PUSH BP
1000:4a97  8bec             MOV BP,SP
1000:4a99  83ec08           SUB SP,0x8
1000:4a9c  56               PUSH SI
1000:4a9d  c746fe0000       MOV word ptr [BP + -0x2],0x0
1000:4aa2  eb3e             JMP 0x1000:4ae2
LAB_1000_4aa4:
1000:4aa4  33c0             XOR AX,AX
LAB_1000_4aa6:
1000:4aa6  0bc0             OR AX,AX
1000:4aa8  741a             JZ 0x1000:4ac4
LAB_1000_4aaa:
1000:4aaa  c45e0c           LES BX,[BP + 0xc]
1000:4aad  2ae4             SUB AH,AH
1000:4aaf  268a07           MOV AL,byte ptr ES:[BX]
1000:4ab2  50               PUSH AX
1000:4ab3  c45e06           LES BX,[BP + 0x6]
1000:4ab6  06               PUSH ES
1000:4ab7  53               PUSH BX
1000:4ab8  26c41f           LES BX,ES:[BX]
1000:4abb  26ff5f1c         CALLF [BX + 0x1c]
1000:4abf  40               INC AX
1000:4ac0  751a             JNZ 0x1000:4adc
1000:4ac2  eb42             JMP 0x1000:4b06
LAB_1000_4ac4:
1000:4ac4  c45e0c           LES BX,[BP + 0xc]
1000:4ac7  268a07           MOV AL,byte ptr ES:[BX]
1000:4aca  c45e06           LES BX,[BP + 0x6]
1000:4acd  268b7716         MOV SI,word ptr ES:[BX + 0x16]
1000:4ad1  26ff4716         INC word ptr ES:[BX + 0x16]
1000:4ad5  268e4718         MOV ES,word ptr ES:[BX + 0x18]
1000:4ad9  268804           MOV byte ptr ES:[SI],AL
LAB_1000_4adc:
1000:4adc  ff460c           INC word ptr [BP + 0xc]
1000:4adf  ff46fe           INC word ptr [BP + -0x2]
LAB_1000_4ae2:
1000:4ae2  8b460a           MOV AX,word ptr [BP + 0xa]
1000:4ae5  ff4e0a           DEC word ptr [BP + 0xa]
1000:4ae8  0bc0             OR AX,AX
1000:4aea  741a             JZ 0x1000:4b06
1000:4aec  c45e06           LES BX,[BP + 0x6]
1000:4aef  26837f0600       CMP word ptr ES:[BX + 0x6],0x0
1000:4af4  75b4             JNZ 0x1000:4aaa
1000:4af6  268b471a         MOV AX,word ptr ES:[BX + 0x1a]
1000:4afa  26394716         CMP word ptr ES:[BX + 0x16],AX
1000:4afe  72a4             JC 0x1000:4aa4
1000:4b00  b80100           MOV AX,0x1
1000:4b03  eba1             JMP 0x1000:4aa6
LAB_1000_4b06:
1000:4b06  8b46fe           MOV AX,word ptr [BP + -0x2]
1000:4b09  5e               POP SI
1000:4b0a  8be5             MOV SP,BP
1000:4b0c  5d               POP BP
1000:4b0d  ca0a00           RETF 0xa

; ==== lib_crt_1000_4b10 ====
1000:4b10  55               PUSH BP
1000:4b11  8bec             MOV BP,SP
1000:4b13  83ec26           SUB SP,0x26
1000:4b16  56               PUSH SI
1000:4b17  c746fc0000       MOV word ptr [BP + -0x4],0x0
1000:4b1c  c45e06           LES BX,[BP + 0x6]
1000:4b1f  26837f0600       CMP word ptr ES:[BX + 0x6],0x0
1000:4b24  7503             JNZ 0x1000:4b29
1000:4b26  e99e00           JMP 0x1000:4bc7
LAB_1000_4b29:
1000:4b29  26837f08ff       CMP word ptr ES:[BX + 0x8],-0x1
1000:4b2e  7510             JNZ 0x1000:4b40
LAB_1000_4b30:
1000:4b30  06               PUSH ES
1000:4b31  53               PUSH BX
1000:4b32  26c41f           LES BX,ES:[BX]
1000:4b35  26ff5f20         CALLF [BX + 0x20]
1000:4b39  c45e06           LES BX,[BP + 0x6]
1000:4b3c  26894708         MOV word ptr ES:[BX + 0x8],AX
LAB_1000_4b40:
1000:4b40  8b460a           MOV AX,word ptr [BP + 0xa]
1000:4b43  ff4e0a           DEC word ptr [BP + 0xa]
1000:4b46  0bc0             OR AX,AX
1000:4b48  7503             JNZ 0x1000:4b4d
1000:4b4a  e98000           JMP 0x1000:4bcd
LAB_1000_4b4d:
1000:4b4d  26837f08ff       CMP word ptr ES:[BX + 0x8],-0x1
1000:4b52  7479             JZ 0x1000:4bcd
1000:4b54  268a4708         MOV AL,byte ptr ES:[BX + 0x8]
1000:4b58  c4760c           LES SI,[BP + 0xc]
1000:4b5b  ff460c           INC word ptr [BP + 0xc]
1000:4b5e  268804           MOV byte ptr ES:[SI],AL
1000:4b61  ff46fc           INC word ptr [BP + -0x4]
1000:4b64  8e4608           MOV ES,word ptr [BP + 0x8]
1000:4b67  ebc7             JMP 0x1000:4b30
LAB_1000_4b6a:
1000:4b6a  c45e06           LES BX,[BP + 0x6]
1000:4b6d  06               PUSH ES
1000:4b6e  53               PUSH BX
1000:4b6f  26c41f           LES BX,ES:[BX]
1000:4b72  26ff5f20         CALLF [BX + 0x20]
1000:4b76  40               INC AX
1000:4b77  7454             JZ 0x1000:4bcd
1000:4b79  c45e06           LES BX,[BP + 0x6]
1000:4b7c  268b4726         MOV AX,word ptr ES:[BX + 0x26]
1000:4b80  262b4722         SUB AX,word ptr ES:[BX + 0x22]
1000:4b84  3b460a           CMP AX,word ptr [BP + 0xa]
1000:4b87  7c05             JL 0x1000:4b8e
1000:4b89  8b460a           MOV AX,word ptr [BP + 0xa]
1000:4b8c  eb08             JMP 0x1000:4b96
LAB_1000_4b8e:
1000:4b8e  268b4726         MOV AX,word ptr ES:[BX + 0x26]
1000:4b92  262b4722         SUB AX,word ptr ES:[BX + 0x22]
LAB_1000_4b96:
1000:4b96  8946fe           MOV word ptr [BP + -0x2],AX
1000:4b99  0bc0             OR AX,AX
1000:4b9b  7e2a             JLE 0x1000:4bc7
1000:4b9d  50               PUSH AX
1000:4b9e  26ff7724         PUSH word ptr ES:[BX + 0x24]
1000:4ba2  26ff7722         PUSH word ptr ES:[BX + 0x22]
1000:4ba6  ff760e           PUSH word ptr [BP + 0xe]
1000:4ba9  ff760c           PUSH word ptr [BP + 0xc]
1000:4bac  9ab4690010       CALLF 0x1000:69b4
1000:4bb1  83c40a           ADD SP,0xa
1000:4bb4  8b46fe           MOV AX,word ptr [BP + -0x2]
1000:4bb7  01460c           ADD word ptr [BP + 0xc],AX
1000:4bba  c45e06           LES BX,[BP + 0x6]
1000:4bbd  0146fc           ADD word ptr [BP + -0x4],AX
1000:4bc0  26014722         ADD word ptr ES:[BX + 0x22],AX
1000:4bc4  29460a           SUB word ptr [BP + 0xa],AX
LAB_1000_4bc7:
1000:4bc7  837e0a00         CMP word ptr [BP + 0xa],0x0
1000:4bcb  759d             JNZ 0x1000:4b6a
LAB_1000_4bcd:
1000:4bcd  8b46fc           MOV AX,word ptr [BP + -0x4]
1000:4bd0  5e               POP SI
1000:4bd1  8be5             MOV SP,BP
1000:4bd3  5d               POP BP
1000:4bd4  ca0a00           RETF 0xa

; ==== lib_crt_1000_4bd8 ====
1000:4bd8  55               PUSH BP
1000:4bd9  8bec             MOV BP,SP
1000:4bdb  83ec0a           SUB SP,0xa
1000:4bde  c45e06           LES BX,[BP + 0x6]
1000:4be1  268b4726         MOV AX,word ptr ES:[BX + 0x26]
1000:4be5  26394722         CMP word ptr ES:[BX + 0x22],AX
1000:4be9  721b             JC 0x1000:4c06
1000:4beb  268b4716         MOV AX,word ptr ES:[BX + 0x16]
1000:4bef  26394712         CMP word ptr ES:[BX + 0x12],AX
1000:4bf3  7305             JNC 0x1000:4bfa
1000:4bf5  b80100           MOV AX,0x1
1000:4bf8  eb02             JMP 0x1000:4bfc
LAB_1000_4bfa:
1000:4bfa  33c0             XOR AX,AX
LAB_1000_4bfc:
1000:4bfc  8946f6           MOV word ptr [BP + -0xa],AX
1000:4bff  8946f8           MOV word ptr [BP + -0x8],AX
1000:4c02  0bc0             OR AX,AX
1000:4c04  7406             JZ 0x1000:4c0c
LAB_1000_4c06:
1000:4c06  b8ffff           MOV AX,0xffff
1000:4c09  eb03             JMP 0x1000:4c0e
LAB_1000_4c0c:
1000:4c0c  33c0             XOR AX,AX
LAB_1000_4c0e:
1000:4c0e  8be5             MOV SP,BP
1000:4c10  5d               POP BP
1000:4c11  ca0400           RETF 0x4

; ==== lib_crt_1000_4c14 ====
1000:4c14  55               PUSH BP
1000:4c15  8bec             MOV BP,SP
1000:4c17  83ec08           SUB SP,0x8
1000:4c1a  c45e06           LES BX,[BP + 0x6]
1000:4c1d  26837f0600       CMP word ptr ES:[BX + 0x6],0x0
1000:4c22  7518             JNZ 0x1000:4c3c
1000:4c24  268b470a         MOV AX,word ptr ES:[BX + 0xa]
1000:4c28  268b570c         MOV DX,word ptr ES:[BX + 0xc]
1000:4c2c  8946fc           MOV word ptr [BP + -0x4],AX
1000:4c2f  8956fe           MOV word ptr [BP + -0x2],DX
1000:4c32  8946f8           MOV word ptr [BP + -0x8],AX
1000:4c35  8956fa           MOV word ptr [BP + -0x6],DX
1000:4c38  0bd0             OR DX,AX
1000:4c3a  7404             JZ 0x1000:4c40
LAB_1000_4c3c:
1000:4c3c  33c0             XOR AX,AX
1000:4c3e  eb15             JMP 0x1000:4c55
LAB_1000_4c40:
1000:4c40  06               PUSH ES
1000:4c41  53               PUSH BX
1000:4c42  26c41f           LES BX,ES:[BX]
1000:4c45  26ff5f28         CALLF [BX + 0x28]
1000:4c49  40               INC AX
1000:4c4a  7506             JNZ 0x1000:4c52
1000:4c4c  b8ffff           MOV AX,0xffff
1000:4c4f  eb04             JMP 0x1000:4c55
LAB_1000_4c52:
1000:4c52  b80100           MOV AX,0x1
LAB_1000_4c55:
1000:4c55  8be5             MOV SP,BP
1000:4c57  5d               POP BP
1000:4c58  ca0400           RETF 0x4

; ==== lib_ios_1000_4c5c ====
1000:4c5c  55               PUSH BP
1000:4c5d  8bec             MOV BP,SP
1000:4c5f  83ec04           SUB SP,0x4
1000:4c62  b80002           MOV AX,0x200
1000:4c65  50               PUSH AX
1000:4c66  9a76830010       CALLF 0x1000:8376
1000:4c6b  83c402           ADD SP,0x2
1000:4c6e  8956fe           MOV word ptr [BP + -0x2],DX
1000:4c71  0bd0             OR DX,AX
1000:4c73  7505             JNZ 0x1000:4c7a
1000:4c75  b8ffff           MOV AX,0xffff
1000:4c78  eb1e             JMP 0x1000:4c98
LAB_1000_4c7a:
1000:4c7a  ff76fe           PUSH word ptr [BP + -0x2]
1000:4c7d  50               PUSH AX
1000:4c7e  8b56fe           MOV DX,word ptr [BP + -0x2]
1000:4c81  80c402           ADD AH,0x2
1000:4c84  52               PUSH DX
1000:4c85  50               PUSH AX
1000:4c86  b80100           MOV AX,0x1
1000:4c89  50               PUSH AX
1000:4c8a  ff7608           PUSH word ptr [BP + 0x8]
1000:4c8d  ff7606           PUSH word ptr [BP + 0x6]
1000:4c90  9a9e4c0010       CALLF 0x1000:4c9e
1000:4c95  b80100           MOV AX,0x1
LAB_1000_4c98:
1000:4c98  8be5             MOV SP,BP
1000:4c9a  5d               POP BP
1000:4c9b  ca0400           RETF 0x4

; ==== streambuf_setb ====
1000:4c9e  55               PUSH BP
1000:4c9f  8bec             MOV BP,SP
1000:4ca1  83ec0c           SUB SP,0xc
1000:4ca4  c45e06           LES BX,[BP + 0x6]
1000:4ca7  26837f0400       CMP word ptr ES:[BX + 0x4],0x0
1000:4cac  7427             JZ 0x1000:4cd5
1000:4cae  268b470a         MOV AX,word ptr ES:[BX + 0xa]
1000:4cb2  268b570c         MOV DX,word ptr ES:[BX + 0xc]
1000:4cb6  8946fc           MOV word ptr [BP + -0x4],AX
1000:4cb9  8956fe           MOV word ptr [BP + -0x2],DX
1000:4cbc  8946f8           MOV word ptr [BP + -0x8],AX
1000:4cbf  8956fa           MOV word ptr [BP + -0x6],DX
1000:4cc2  8bda             MOV BX,DX
1000:4cc4  0bd0             OR DX,AX
1000:4cc6  740d             JZ 0x1000:4cd5
1000:4cc8  8946f4           MOV word ptr [BP + -0xc],AX
1000:4ccb  895ef6           MOV word ptr [BP + -0xa],BX
1000:4cce  53               PUSH BX
1000:4ccf  50               PUSH AX
1000:4cd0  9aa4830010       CALLF 0x1000:83a4
LAB_1000_4cd5:
1000:4cd5  8b4610           MOV AX,word ptr [BP + 0x10]
1000:4cd8  8b5612           MOV DX,word ptr [BP + 0x12]
1000:4cdb  c45e06           LES BX,[BP + 0x6]
1000:4cde  2689470a         MOV word ptr ES:[BX + 0xa],AX
1000:4ce2  2689570c         MOV word ptr ES:[BX + 0xc],DX
1000:4ce6  8b460a           MOV AX,word ptr [BP + 0xa]
1000:4ce9  26894704         MOV word ptr ES:[BX + 0x4],AX
1000:4ced  8b460c           MOV AX,word ptr [BP + 0xc]
1000:4cf0  8b560e           MOV DX,word ptr [BP + 0xe]
1000:4cf3  2689470e         MOV word ptr ES:[BX + 0xe],AX
1000:4cf7  26895710         MOV word ptr ES:[BX + 0x10],DX
1000:4cfb  8be5             MOV SP,BP
1000:4cfd  5d               POP BP
1000:4cfe  ca0e00           RETF 0xe

; ==== lib_crt_1000_4d0a ====
1000:4d0a  55               PUSH BP
1000:4d0b  8bec             MOV BP,SP
1000:4d0d  ff760e           PUSH word ptr [BP + 0xe]
1000:4d10  ff760c           PUSH word ptr [BP + 0xc]
1000:4d13  33c0             XOR AX,AX
1000:4d15  50               PUSH AX
1000:4d16  ff760a           PUSH word ptr [BP + 0xa]
1000:4d19  c45e06           LES BX,[BP + 0x6]
1000:4d1c  06               PUSH ES
1000:4d1d  53               PUSH BX
1000:4d1e  26c41f           LES BX,ES:[BX]
1000:4d21  26ff5f0c         CALLF [BX + 0xc]
1000:4d25  8be5             MOV SP,BP
1000:4d27  5d               POP BP
1000:4d28  ca0a00           RETF 0xa

; ==== lib_crt_1000_4d2c ====
1000:4d2c  55               PUSH BP
1000:4d2d  8bec             MOV BP,SP
1000:4d2f  83ec30           SUB SP,0x30
1000:4d32  c45e06           LES BX,[BP + 0x6]
1000:4d35  268b4722         MOV AX,word ptr ES:[BX + 0x22]
1000:4d39  2639471e         CMP word ptr ES:[BX + 0x1e],AX
1000:4d3d  7329             JNC 0x1000:4d68
1000:4d3f  7215             JC 0x1000:4d56
1000:4d41  8a460a           MOV AL,byte ptr [BP + 0xa]
1000:4d44  98               CBW
1000:4d45  50               PUSH AX
1000:4d46  06               PUSH ES
1000:4d47  53               PUSH BX
1000:4d48  26c41f           LES BX,ES:[BX]
1000:4d4b  26ff5f24         CALLF [BX + 0x24]
LAB_1000_4d4f:
1000:4d4f  8946f0           MOV word ptr [BP + -0x10],AX
1000:4d52  e98600           JMP 0x1000:4ddb
LAB_1000_4d56:
1000:4d56  8a460a           MOV AL,byte ptr [BP + 0xa]
1000:4d59  26ff4f22         DEC word ptr ES:[BX + 0x22]
1000:4d5d  26c45f22         LES BX,ES:[BX + 0x22]
1000:4d61  268807           MOV byte ptr ES:[BX],AL
1000:4d64  98               CBW
1000:4d65  ebe8             JMP 0x1000:4d4f
LAB_1000_4d68:
1000:4d68  b8ffff           MOV AX,0xffff
1000:4d6b  99               CWD
1000:4d6c  52               PUSH DX
1000:4d6d  50               PUSH AX
1000:4d6e  b90100           MOV CX,0x1
1000:4d71  51               PUSH CX
1000:4d72  51               PUSH CX
1000:4d73  06               PUSH ES
1000:4d74  53               PUSH BX
1000:4d75  26c41f           LES BX,ES:[BX]
1000:4d78  26ff5f0c         CALLF [BX + 0xc]
1000:4d7c  3dffff           CMP AX,0xffff
1000:4d7f  7504             JNZ 0x1000:4d85
1000:4d81  3bd0             CMP DX,AX
1000:4d83  7456             JZ 0x1000:4ddb
LAB_1000_4d85:
1000:4d85  c45e06           LES BX,[BP + 0x6]
1000:4d88  26837f0600       CMP word ptr ES:[BX + 0x6],0x0
1000:4d8d  7549             JNZ 0x1000:4dd8
1000:4d8f  268b4726         MOV AX,word ptr ES:[BX + 0x26]
1000:4d93  268b5728         MOV DX,word ptr ES:[BX + 0x28]
1000:4d97  8bda             MOV BX,DX
1000:4d99  8946dc           MOV word ptr [BP + -0x24],AX
1000:4d9c  8956de           MOV word ptr [BP + -0x22],DX
1000:4d9f  8946e2           MOV word ptr [BP + -0x1e],AX
1000:4da2  8956e4           MOV word ptr [BP + -0x1c],DX
1000:4da5  0bd8             OR BX,AX
1000:4da7  742f             JZ 0x1000:4dd8
1000:4da9  8b5e06           MOV BX,word ptr [BP + 0x6]
1000:4dac  268b4726         MOV AX,word ptr ES:[BX + 0x26]
1000:4db0  262b4722         SUB AX,word ptr ES:[BX + 0x22]
1000:4db4  48               DEC AX
1000:4db5  50               PUSH AX
1000:4db6  26ff7724         PUSH word ptr ES:[BX + 0x24]
1000:4dba  268b4722         MOV AX,word ptr ES:[BX + 0x22]
1000:4dbe  50               PUSH AX
1000:4dbf  268b5724         MOV DX,word ptr ES:[BX + 0x24]
1000:4dc3  40               INC AX
1000:4dc4  52               PUSH DX
1000:4dc5  50               PUSH AX
1000:4dc6  9a34090010       CALLF 0x1000:0934
1000:4dcb  8a460a           MOV AL,byte ptr [BP + 0xa]
1000:4dce  c45e06           LES BX,[BP + 0x6]
1000:4dd1  26c45f22         LES BX,ES:[BX + 0x22]
1000:4dd5  268807           MOV byte ptr ES:[BX],AL
LAB_1000_4dd8:
1000:4dd8  8b460a           MOV AX,word ptr [BP + 0xa]
LAB_1000_4ddb:
1000:4ddb  8be5             MOV SP,BP
1000:4ddd  5d               POP BP
1000:4dde  ca0600           RETF 0x6

; ==== lib_crt_1000_4de2 ====
1000:4de2  55               PUSH BP
1000:4de3  8bec             MOV BP,SP
1000:4de5  83ec1a           SUB SP,0x1a
caseD_f:
1000:4de8  c45e06           LES BX,[BP + 0x6]
1000:4deb  26837f0600       CMP word ptr ES:[BX + 0x6],0x0
1000:4df0  7426             JZ 0x1000:4e18
1000:4df2  26837f08ff       CMP word ptr ES:[BX + 0x8],-0x1
1000:4df7  7509             JNZ 0x1000:4e02
1000:4df9  06               PUSH ES
1000:4dfa  53               PUSH BX
1000:4dfb  26c41f           LES BX,ES:[BX]
1000:4dfe  26ff5f20         CALLF [BX + 0x20]
LAB_1000_4e02:
1000:4e02  c45e06           LES BX,[BP + 0x6]
1000:4e05  06               PUSH ES
1000:4e06  53               PUSH BX
1000:4e07  26c41f           LES BX,ES:[BX]
1000:4e0a  26ff5f20         CALLF [BX + 0x20]
1000:4e0e  c45e06           LES BX,[BP + 0x6]
1000:4e11  26894708         MOV word ptr ES:[BX + 0x8],AX
1000:4e15  eb56             JMP 0x1000:4e6d
LAB_1000_4e18:
1000:4e18  268b4728         MOV AX,word ptr ES:[BX + 0x28]
1000:4e1c  260b4726         OR AX,word ptr ES:[BX + 0x26]
1000:4e20  741c             JZ 0x1000:4e3e
1000:4e22  268b4726         MOV AX,word ptr ES:[BX + 0x26]
1000:4e26  26394722         CMP word ptr ES:[BX + 0x22],AX
1000:4e2a  7206             JC 0x1000:4e32
1000:4e2c  b80100           MOV AX,0x1
1000:4e2f  eb03             JMP 0x1000:4e34
LAB_1000_4e32:
1000:4e32  33c0             XOR AX,AX
LAB_1000_4e34:
1000:4e34  8946f6           MOV word ptr [BP + -0xa],AX
1000:4e37  8946f8           MOV word ptr [BP + -0x8],AX
1000:4e3a  0bc0             OR AX,AX
1000:4e3c  7409             JZ 0x1000:4e47
LAB_1000_4e3e:
1000:4e3e  06               PUSH ES
1000:4e3f  53               PUSH BX
1000:4e40  26c41f           LES BX,ES:[BX]
1000:4e43  26ff5f20         CALLF [BX + 0x20]
LAB_1000_4e47:
1000:4e47  c45e06           LES BX,[BP + 0x6]
1000:4e4a  26ff4722         INC word ptr ES:[BX + 0x22]
1000:4e4e  268b4726         MOV AX,word ptr ES:[BX + 0x26]
1000:4e52  26394722         CMP word ptr ES:[BX + 0x22],AX
1000:4e56  730c             JNC 0x1000:4e64
1000:4e58  26c45f22         LES BX,ES:[BX + 0x22]
1000:4e5c  2ae4             SUB AH,AH
1000:4e5e  268a07           MOV AL,byte ptr ES:[BX]
1000:4e61  eb0a             JMP 0x1000:4e6d
LAB_1000_4e64:
1000:4e64  06               PUSH ES
1000:4e65  53               PUSH BX
1000:4e66  26c41f           LES BX,ES:[BX]
1000:4e69  26ff5f20         CALLF [BX + 0x20]
LAB_1000_4e6d:
1000:4e6d  8be5             MOV SP,BP
1000:4e6f  5d               POP BP
1000:4e70  ca0400           RETF 0x4

; ==== lib_crt_1000_4e74 ====
1000:4e74  55               PUSH BP
1000:4e75  8bec             MOV BP,SP
1000:4e77  83ec12           SUB SP,0x12
1000:4e7a  c45e06           LES BX,[BP + 0x6]
1000:4e7d  26837f0600       CMP word ptr ES:[BX + 0x6],0x0
1000:4e82  741e             JZ 0x1000:4ea2
1000:4e84  26837f08ff       CMP word ptr ES:[BX + 0x8],-0x1
1000:4e89  750b             JNZ 0x1000:4e96
1000:4e8b  06               PUSH ES
1000:4e8c  53               PUSH BX
1000:4e8d  26c41f           LES BX,ES:[BX]
1000:4e90  26ff5f20         CALLF [BX + 0x20]
1000:4e94  eb32             JMP 0x1000:4ec8
LAB_1000_4e96:
1000:4e96  268b4708         MOV AX,word ptr ES:[BX + 0x8]
1000:4e9a  26c74708ffff     MOV word ptr ES:[BX + 0x8],0xffff
1000:4ea0  eb26             JMP 0x1000:4ec8
LAB_1000_4ea2:
1000:4ea2  268b4726         MOV AX,word ptr ES:[BX + 0x26]
1000:4ea6  26394722         CMP word ptr ES:[BX + 0x22],AX
1000:4eaa  730c             JNC 0x1000:4eb8
1000:4eac  26c45f22         LES BX,ES:[BX + 0x22]
1000:4eb0  2ae4             SUB AH,AH
1000:4eb2  268a07           MOV AL,byte ptr ES:[BX]
1000:4eb5  eb0a             JMP 0x1000:4ec1
LAB_1000_4eb8:
1000:4eb8  06               PUSH ES
1000:4eb9  53               PUSH BX
1000:4eba  26c41f           LES BX,ES:[BX]
1000:4ebd  26ff5f20         CALLF [BX + 0x20]
LAB_1000_4ec1:
1000:4ec1  c45e06           LES BX,[BP + 0x6]
1000:4ec4  26ff4722         INC word ptr ES:[BX + 0x22]
LAB_1000_4ec8:
1000:4ec8  8be5             MOV SP,BP
1000:4eca  5d               POP BP
1000:4ecb  ca0400           RETF 0x4

; ==== lib_crt_1000_4ece ====
1000:4ece  55               PUSH BP
1000:4ecf  8bec             MOV BP,SP
1000:4ed1  83ec18           SUB SP,0x18
1000:4ed4  c45e06           LES BX,[BP + 0x6]
1000:4ed7  26837f0600       CMP word ptr ES:[BX + 0x6],0x0
1000:4edc  741a             JZ 0x1000:4ef8
1000:4ede  26837f08ff       CMP word ptr ES:[BX + 0x8],-0x1
1000:4ee3  750b             JNZ 0x1000:4ef0
1000:4ee5  06               PUSH ES
1000:4ee6  53               PUSH BX
1000:4ee7  26c41f           LES BX,ES:[BX]
1000:4eea  26ff5f20         CALLF [BX + 0x20]
1000:4eee  eb2c             JMP 0x1000:4f1c
LAB_1000_4ef0:
1000:4ef0  26c74708ffff     MOV word ptr ES:[BX + 0x8],0xffff
1000:4ef6  eb24             JMP 0x1000:4f1c
LAB_1000_4ef8:
1000:4ef8  268b4726         MOV AX,word ptr ES:[BX + 0x26]
1000:4efc  26394722         CMP word ptr ES:[BX + 0x22],AX
1000:4f00  7209             JC 0x1000:4f0b
1000:4f02  06               PUSH ES
1000:4f03  53               PUSH BX
1000:4f04  26c41f           LES BX,ES:[BX]
1000:4f07  26ff5f20         CALLF [BX + 0x20]
LAB_1000_4f0b:
1000:4f0b  c45e06           LES BX,[BP + 0x6]
1000:4f0e  268b4726         MOV AX,word ptr ES:[BX + 0x26]
1000:4f12  26394722         CMP word ptr ES:[BX + 0x22],AX
1000:4f16  7304             JNC 0x1000:4f1c
1000:4f18  26ff4722         INC word ptr ES:[BX + 0x22]
LAB_1000_4f1c:
1000:4f1c  8be5             MOV SP,BP
1000:4f1e  5d               POP BP
1000:4f1f  ca0400           RETF 0x4

; ==== lib_crt_1000_4f22 ====
1000:4f22  55               PUSH BP
1000:4f23  8bec             MOV BP,SP
1000:4f25  c45e06           LES BX,[BP + 0x6]
1000:4f28  26837f0600       CMP word ptr ES:[BX + 0x6],0x0
1000:4f2d  741d             JZ 0x1000:4f4c
1000:4f2f  26837f08ff       CMP word ptr ES:[BX + 0x8],-0x1
1000:4f34  7510             JNZ 0x1000:4f46
1000:4f36  06               PUSH ES
1000:4f37  53               PUSH BX
1000:4f38  26c41f           LES BX,ES:[BX]
1000:4f3b  26ff5f20         CALLF [BX + 0x20]
1000:4f3f  c45e06           LES BX,[BP + 0x6]
1000:4f42  26894708         MOV word ptr ES:[BX + 0x8],AX
LAB_1000_4f46:
1000:4f46  268b4708         MOV AX,word ptr ES:[BX + 0x8]
1000:4f4a  eb09             JMP 0x1000:4f55
LAB_1000_4f4c:
1000:4f4c  06               PUSH ES
1000:4f4d  53               PUSH BX
1000:4f4e  26c41f           LES BX,ES:[BX]
1000:4f51  26ff5f20         CALLF [BX + 0x20]
LAB_1000_4f55:
1000:4f55  8be5             MOV SP,BP
1000:4f57  5d               POP BP
1000:4f58  ca0400           RETF 0x4

; ==== lib_ios_1000_4f5c ====
1000:4f5c  55               PUSH BP
1000:4f5d  8bec             MOV BP,SP
1000:4f5f  57               PUSH DI
1000:4f60  56               PUSH SI
1000:4f61  8b760a           MOV SI,word ptr [BP + 0xa]
1000:4f64  0bf6             OR SI,SI
1000:4f66  7418             JZ 0x1000:4f80
1000:4f68  c45e06           LES BX,[BP + 0x6]
1000:4f6b  26c707881a       MOV word ptr ES:[BX],0x1a88
1000:4f70  26c747022010     MOV word ptr ES:[BX + 0x2],0x1020
1000:4f76  8d4708           LEA AX,[BX + 0x8]
1000:4f79  06               PUSH ES
1000:4f7a  50               PUSH AX
1000:4f7b  9a32140010       CALLF 0x1000:1432
LAB_1000_4f80:
1000:4f80  c45e06           LES BX,[BP + 0x6]
1000:4f83  26c41f           LES BX,ES:[BX]
1000:4f86  268b5f02         MOV BX,word ptr ES:[BX + 0x2]
1000:4f8a  c47e06           LES DI,[BP + 0x6]
1000:4f8d  26c701841a       MOV word ptr ES:[BX + DI],0x1a84
1000:4f92  26c741022010     MOV word ptr ES:[BX + DI + 0x2],0x1020
1000:4f98  03df             ADD BX,DI
1000:4f9a  33c0             XOR AX,AX
1000:4f9c  26804f1801       OR byte ptr ES:[BX + 0x18],0x1
1000:4fa1  26894506         MOV word ptr ES:[DI + 0x6],AX
1000:4fa5  26894504         MOV word ptr ES:[DI + 0x4],AX
1000:4fa9  8bc7             MOV AX,DI
1000:4fab  8cc2             MOV DX,ES
1000:4fad  5e               POP SI
1000:4fae  5f               POP DI
1000:4faf  8be5             MOV SP,BP
1000:4fb1  5d               POP BP
1000:4fb2  ca0600           RETF 0x6

; ==== istream_ctor ====
1000:4fb6  55               PUSH BP
1000:4fb7  8bec             MOV BP,SP
1000:4fb9  83ec04           SUB SP,0x4
1000:4fbc  57               PUSH DI
1000:4fbd  56               PUSH SI
1000:4fbe  8b760a           MOV SI,word ptr [BP + 0xa]
1000:4fc1  0bf6             OR SI,SI
1000:4fc3  7418             JZ 0x1000:4fdd
1000:4fc5  c45e06           LES BX,[BP + 0x6]
1000:4fc8  26c707881a       MOV word ptr ES:[BX],0x1a88
1000:4fcd  26c747022010     MOV word ptr ES:[BX + 0x2],0x1020
1000:4fd3  8d4708           LEA AX,[BX + 0x8]
1000:4fd6  06               PUSH ES
1000:4fd7  50               PUSH AX
1000:4fd8  9a32140010       CALLF 0x1000:1432
LAB_1000_4fdd:
1000:4fdd  c45e06           LES BX,[BP + 0x6]
1000:4fe0  26c41f           LES BX,ES:[BX]
1000:4fe3  268b5f02         MOV BX,word ptr ES:[BX + 0x2]
1000:4fe7  c47e06           LES DI,[BP + 0x6]
1000:4fea  26c701841a       MOV word ptr ES:[BX + DI],0x1a84
1000:4fef  26c741022010     MOV word ptr ES:[BX + DI + 0x2],0x1020
1000:4ff5  ff760e           PUSH word ptr [BP + 0xe]
1000:4ff8  ff760c           PUSH word ptr [BP + 0xc]
1000:4ffb  03df             ADD BX,DI
1000:4ffd  06               PUSH ES
1000:4ffe  53               PUSH BX
1000:4fff  895efc           MOV word ptr [BP + -0x4],BX
1000:5002  8c46fe           MOV word ptr [BP + -0x2],ES
1000:5005  9a90150010       CALLF 0x1000:1590
1000:500a  c45efc           LES BX,[BP + -0x4]
1000:500d  33c0             XOR AX,AX
1000:500f  26804f1801       OR byte ptr ES:[BX + 0x18],0x1
1000:5014  c45e06           LES BX,[BP + 0x6]
1000:5017  26894706         MOV word ptr ES:[BX + 0x6],AX
1000:501b  26894704         MOV word ptr ES:[BX + 0x4],AX
1000:501f  8bc3             MOV AX,BX
1000:5021  8cc2             MOV DX,ES
1000:5023  5e               POP SI
1000:5024  5f               POP DI
1000:5025  8be5             MOV SP,BP
1000:5027  5d               POP BP
1000:5028  ca0a00           RETF 0xa

; ==== lib_ios_1000_502c ====
1000:502c  55               PUSH BP
1000:502d  8bec             MOV BP,SP
1000:502f  83ec08           SUB SP,0x8
1000:5032  57               PUSH DI
1000:5033  56               PUSH SI
1000:5034  8b760a           MOV SI,word ptr [BP + 0xa]
1000:5037  0bf6             OR SI,SI
1000:5039  7418             JZ 0x1000:5053
1000:503b  c45e06           LES BX,[BP + 0x6]
1000:503e  26c707881a       MOV word ptr ES:[BX],0x1a88
1000:5043  26c747022010     MOV word ptr ES:[BX + 0x2],0x1020
1000:5049  8d4708           LEA AX,[BX + 0x8]
1000:504c  06               PUSH ES
1000:504d  50               PUSH AX
1000:504e  9a32140010       CALLF 0x1000:1432
LAB_1000_5053:
1000:5053  c45e06           LES BX,[BP + 0x6]
1000:5056  26c41f           LES BX,ES:[BX]
1000:5059  268b5f02         MOV BX,word ptr ES:[BX + 0x2]
1000:505d  c47e06           LES DI,[BP + 0x6]
1000:5060  26c701841a       MOV word ptr ES:[BX + DI],0x1a84
1000:5065  26c741022010     MOV word ptr ES:[BX + DI + 0x2],0x1020
1000:506b  c45e0c           LES BX,[BP + 0xc]
1000:506e  26c41f           LES BX,ES:[BX]
1000:5071  268b7f02         MOV DI,word ptr ES:[BX + 0x2]
1000:5075  c45e0c           LES BX,[BP + 0xc]
1000:5078  26ff7106         PUSH word ptr ES:[BX + DI + 0x6]
1000:507c  26ff7104         PUSH word ptr ES:[BX + DI + 0x4]
1000:5080  c45e06           LES BX,[BP + 0x6]
1000:5083  26c41f           LES BX,ES:[BX]
1000:5086  268b4702         MOV AX,word ptr ES:[BX + 0x2]
1000:508a  034606           ADD AX,word ptr [BP + 0x6]
1000:508d  8b5608           MOV DX,word ptr [BP + 0x8]
1000:5090  52               PUSH DX
1000:5091  50               PUSH AX
1000:5092  9a90150010       CALLF 0x1000:1590
1000:5097  c45e06           LES BX,[BP + 0x6]
1000:509a  26c41f           LES BX,ES:[BX]
1000:509d  268b7f02         MOV DI,word ptr ES:[BX + 0x2]
1000:50a1  c45e06           LES BX,[BP + 0x6]
1000:50a4  33c0             XOR AX,AX
1000:50a6  2680491801       OR byte ptr ES:[BX + DI + 0x18],0x1
1000:50ab  26894706         MOV word ptr ES:[BX + 0x6],AX
1000:50af  26894704         MOV word ptr ES:[BX + 0x4],AX
1000:50b3  8bc3             MOV AX,BX
1000:50b5  8cc2             MOV DX,ES
1000:50b7  5e               POP SI
1000:50b8  5f               POP DI
1000:50b9  8be5             MOV SP,BP
1000:50bb  5d               POP BP
1000:50bc  ca0a00           RETF 0xa

; ==== istream_dtor ====
1000:50c0  55               PUSH BP
1000:50c1  8bec             MOV BP,SP
1000:50c3  56               PUSH SI
1000:50c4  c45e06           LES BX,[BP + 0x6]
1000:50c7  26c45ff8         LES BX,ES:[BX + -0x8]
1000:50cb  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:50cf  c45e06           LES BX,[BP + 0x6]
1000:50d2  26c740f8841a     MOV word ptr ES:[BX + SI + -0x8],0x1a84
1000:50d8  26c740fa2010     MOV word ptr ES:[BX + SI + -0x6],0x1020
1000:50de  5e               POP SI
1000:50df  8be5             MOV SP,BP
1000:50e1  5d               POP BP
1000:50e2  ca0400           RETF 0x4

; ==== lib_ios_1000_50e6 ====
1000:50e6  55               PUSH BP
1000:50e7  8bec             MOV BP,SP
1000:50e9  83ec36           SUB SP,0x36
1000:50ec  57               PUSH DI
1000:50ed  56               PUSH SI
1000:50ee  c45e06           LES BX,[BP + 0x6]
1000:50f1  26c41f           LES BX,ES:[BX]
1000:50f4  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:50f8  c45e06           LES BX,[BP + 0x6]
1000:50fb  2683781200       CMP word ptr ES:[BX + SI + 0x12],0x0
1000:5100  7458             JZ 0x1000:515a
1000:5102  26c41f           LES BX,ES:[BX]
1000:5105  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:5109  c45e06           LES BX,[BP + 0x6]
1000:510c  268b4004         MOV AX,word ptr ES:[BX + SI + 0x4]
1000:5110  268b5006         MOV DX,word ptr ES:[BX + SI + 0x6]
1000:5114  8946f6           MOV word ptr [BP + -0xa],AX
1000:5117  8956f8           MOV word ptr [BP + -0x8],DX
1000:511a  8946fa           MOV word ptr [BP + -0x6],AX
1000:511d  8956fc           MOV word ptr [BP + -0x4],DX
1000:5120  0bd0             OR DX,AX
1000:5122  7436             JZ 0x1000:515a
1000:5124  26c41f           LES BX,ES:[BX]
1000:5127  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:512b  c45e06           LES BX,[BP + 0x6]
1000:512e  268b4004         MOV AX,word ptr ES:[BX + SI + 0x4]
1000:5132  268b5006         MOV DX,word ptr ES:[BX + SI + 0x6]
1000:5136  8946ee           MOV word ptr [BP + -0x12],AX
1000:5139  8956f0           MOV word ptr [BP + -0x10],DX
1000:513c  8946f6           MOV word ptr [BP + -0xa],AX
1000:513f  8956f8           MOV word ptr [BP + -0x8],DX
1000:5142  8bc8             MOV CX,AX
1000:5144  8bda             MOV BX,DX
1000:5146  0bd0             OR DX,AX
1000:5148  7410             JZ 0x1000:515a
1000:514a  b80100           MOV AX,0x1
1000:514d  50               PUSH AX
1000:514e  53               PUSH BX
1000:514f  51               PUSH CX
1000:5150  8ec3             MOV ES,BX
1000:5152  8bf1             MOV SI,CX
1000:5154  26c41c           LES BX,ES:[SI]
1000:5157  26ff1f           CALLF [BX]
LAB_1000_515a:
1000:515a  c45e06           LES BX,[BP + 0x6]
1000:515d  26c41f           LES BX,ES:[BX]
1000:5160  268b5f02         MOV BX,word ptr ES:[BX + 0x2]
1000:5164  8e4608           MOV ES,word ptr [BP + 0x8]
1000:5167  035e06           ADD BX,word ptr [BP + 0x6]
1000:516a  2bc0             SUB AX,AX
1000:516c  26894706         MOV word ptr ES:[BX + 0x6],AX
1000:5170  26894704         MOV word ptr ES:[BX + 0x4],AX
1000:5174  8d46cc           LEA AX,[BP + -0x34]
1000:5177  16               PUSH SS
1000:5178  50               PUSH AX
1000:5179  8bf3             MOV SI,BX
1000:517b  8cc7             MOV DI,ES
1000:517d  9a32140010       CALLF 0x1000:1432
1000:5182  52               PUSH DX
1000:5183  50               PUSH AX
1000:5184  57               PUSH DI
1000:5185  56               PUSH SI
1000:5186  9a02160010       CALLF 0x1000:1602
1000:518b  8d46cc           LEA AX,[BP + -0x34]
1000:518e  16               PUSH SS
1000:518f  50               PUSH AX
1000:5190  9a22150010       CALLF 0x1000:1522
1000:5195  8ec7             MOV ES,DI
1000:5197  26c744120000     MOV word ptr ES:[SI + 0x12],0x0
1000:519d  ff760c           PUSH word ptr [BP + 0xc]
1000:51a0  ff760a           PUSH word ptr [BP + 0xa]
1000:51a3  8b5e06           MOV BX,word ptr [BP + 0x6]
1000:51a6  26c41f           LES BX,ES:[BX]
1000:51a9  268b4702         MOV AX,word ptr ES:[BX + 0x2]
1000:51ad  034606           ADD AX,word ptr [BP + 0x6]
1000:51b0  57               PUSH DI
1000:51b1  50               PUSH AX
1000:51b2  8bf0             MOV SI,AX
1000:51b4  9a90150010       CALLF 0x1000:1590
1000:51b9  8ec7             MOV ES,DI
1000:51bb  26804c1801       OR byte ptr ES:[SI + 0x18],0x1
1000:51c0  8b5e06           MOV BX,word ptr [BP + 0x6]
1000:51c3  26c747060000     MOV word ptr ES:[BX + 0x6],0x0
1000:51c9  8bc3             MOV AX,BX
1000:51cb  8cc2             MOV DX,ES
1000:51cd  5e               POP SI
1000:51ce  5f               POP DI
1000:51cf  8be5             MOV SP,BP
1000:51d1  5d               POP BP
1000:51d2  ca0800           RETF 0x8

; ==== istream_ipfx ====
1000:51d6  55               PUSH BP
1000:51d7  8bec             MOV BP,SP
1000:51d9  83ec22           SUB SP,0x22
1000:51dc  57               PUSH DI
1000:51dd  56               PUSH SI
1000:51de  837e0a00         CMP word ptr [BP + 0xa],0x0
1000:51e2  7409             JZ 0x1000:51ed
1000:51e4  c45e06           LES BX,[BP + 0x6]
1000:51e7  26c747060000     MOV word ptr ES:[BX + 0x6],0x0
LAB_1000_51ed:
1000:51ed  c45e06           LES BX,[BP + 0x6]
1000:51f0  26c41f           LES BX,ES:[BX]
1000:51f3  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:51f7  c45e06           LES BX,[BP + 0x6]
1000:51fa  2683780800       CMP word ptr ES:[BX + SI + 0x8],0x0
1000:51ff  740b             JZ 0x1000:520c
1000:5201  2680480802       OR byte ptr ES:[BX + SI + 0x8],0x2
LAB_1000_5206:
1000:5206  33c0             XOR AX,AX
1000:5208  e9f200           JMP 0x1000:52fd
LAB_1000_520c:
1000:520c  26c41f           LES BX,ES:[BX]
1000:520f  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:5213  c45e06           LES BX,[BP + 0x6]
1000:5216  268b4016         MOV AX,word ptr ES:[BX + SI + 0x16]
1000:521a  260b4014         OR AX,word ptr ES:[BX + SI + 0x14]
1000:521e  7503             JNZ 0x1000:5223
1000:5220  e98a00           JMP 0x1000:52ad
LAB_1000_5223:
1000:5223  837e0a00         CMP word ptr [BP + 0xa],0x0
1000:5227  7457             JZ 0x1000:5280
1000:5229  26c41f           LES BX,ES:[BX]
1000:522c  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:5230  c45e06           LES BX,[BP + 0x6]
1000:5233  26c45804         LES BX,ES:[BX + SI + 0x4]
1000:5237  268b4726         MOV AX,word ptr ES:[BX + 0x26]
1000:523b  26394722         CMP word ptr ES:[BX + 0x22],AX
1000:523f  7207             JC 0x1000:5248
1000:5241  c746f60000       MOV word ptr [BP + -0xa],0x0
1000:5246  eb1c             JMP 0x1000:5264
LAB_1000_5248:
1000:5248  c45e06           LES BX,[BP + 0x6]
1000:524b  26c41f           LES BX,ES:[BX]
1000:524e  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:5252  c45e06           LES BX,[BP + 0x6]
1000:5255  26c45804         LES BX,ES:[BX + SI + 0x4]
1000:5259  268b4726         MOV AX,word ptr ES:[BX + 0x26]
1000:525d  262b4722         SUB AX,word ptr ES:[BX + 0x22]
1000:5261  8946f6           MOV word ptr [BP + -0xa],AX
LAB_1000_5264:
1000:5264  8b46f6           MOV AX,word ptr [BP + -0xa]
1000:5267  39460a           CMP word ptr [BP + 0xa],AX
1000:526a  7e06             JLE 0x1000:5272
1000:526c  b80100           MOV AX,0x1
1000:526f  eb03             JMP 0x1000:5274
LAB_1000_5272:
1000:5272  33c0             XOR AX,AX
LAB_1000_5274:
1000:5274  8bc8             MOV CX,AX
1000:5276  8946fc           MOV word ptr [BP + -0x4],AX
1000:5279  8946f8           MOV word ptr [BP + -0x8],AX
1000:527c  0bc8             OR CX,AX
1000:527e  7408             JZ 0x1000:5288
LAB_1000_5280:
1000:5280  c746fe0100       MOV word ptr [BP + -0x2],0x1
1000:5285  eb06             JMP 0x1000:528d
LAB_1000_5288:
1000:5288  c746fe0000       MOV word ptr [BP + -0x2],0x0
LAB_1000_528d:
1000:528d  837efe00         CMP word ptr [BP + -0x2],0x0
1000:5291  741a             JZ 0x1000:52ad
1000:5293  c45e06           LES BX,[BP + 0x6]
1000:5296  26c41f           LES BX,ES:[BX]
1000:5299  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:529d  c45e06           LES BX,[BP + 0x6]
1000:52a0  26ff7016         PUSH word ptr ES:[BX + SI + 0x16]
1000:52a4  26ff7014         PUSH word ptr ES:[BX + SI + 0x14]
1000:52a8  9ab4570010       CALLF 0x1000:57b4
LAB_1000_52ad:
1000:52ad  837e0a00         CMP word ptr [BP + 0xa],0x0
1000:52b1  7547             JNZ 0x1000:52fa
1000:52b3  c45e06           LES BX,[BP + 0x6]
1000:52b6  26c41f           LES BX,ES:[BX]
1000:52b9  268b5f02         MOV BX,word ptr ES:[BX + 0x2]
1000:52bd  035e06           ADD BX,word ptr [BP + 0x6]
1000:52c0  8e4608           MOV ES,word ptr [BP + 0x8]
1000:52c3  268a4718         MOV AL,byte ptr ES:[BX + 0x18]
1000:52c7  250100           AND AX,0x1
1000:52ca  2bd2             SUB DX,DX
1000:52cc  8946de           MOV word ptr [BP + -0x22],AX
1000:52cf  8956e0           MOV word ptr [BP + -0x20],DX
1000:52d2  8946e2           MOV word ptr [BP + -0x1e],AX
1000:52d5  8956e4           MOV word ptr [BP + -0x1c],DX
1000:52d8  0bd0             OR DX,AX
1000:52da  741e             JZ 0x1000:52fa
1000:52dc  06               PUSH ES
1000:52dd  ff7606           PUSH word ptr [BP + 0x6]
1000:52e0  8bf3             MOV SI,BX
1000:52e2  8cc7             MOV DI,ES
1000:52e4  9a38550010       CALLF 0x1000:5538
1000:52e9  8ec7             MOV ES,DI
1000:52eb  26837c0800       CMP word ptr ES:[SI + 0x8],0x0
1000:52f0  7408             JZ 0x1000:52fa
1000:52f2  26804c0802       OR byte ptr ES:[SI + 0x8],0x2
1000:52f7  e90cff           JMP 0x1000:5206
LAB_1000_52fa:
1000:52fa  b80100           MOV AX,0x1
LAB_1000_52fd:
1000:52fd  5e               POP SI
1000:52fe  5f               POP DI
1000:52ff  8be5             MOV SP,BP
1000:5301  5d               POP BP
1000:5302  ca0600           RETF 0x6

; ==== lib_ios_1000_5306 ====
1000:5306  55               PUSH BP
1000:5307  8bec             MOV BP,SP
1000:5309  83ec0a           SUB SP,0xa
1000:530c  57               PUSH DI
1000:530d  56               PUSH SI
1000:530e  33c0             XOR AX,AX
1000:5310  50               PUSH AX
1000:5311  ff7608           PUSH word ptr [BP + 0x8]
1000:5314  ff7606           PUSH word ptr [BP + 0x6]
1000:5317  9ad6510010       CALLF 0x1000:51d6
1000:531c  0bc0             OR AX,AX
1000:531e  7503             JNZ 0x1000:5323
1000:5320  e9cf00           JMP 0x1000:53f2
LAB_1000_5323:
1000:5323  c45e06           LES BX,[BP + 0x6]
1000:5326  26c41f           LES BX,ES:[BX]
1000:5329  268b5f02         MOV BX,word ptr ES:[BX + 0x2]
1000:532d  035e06           ADD BX,word ptr [BP + 0x6]
1000:5330  8e4608           MOV ES,word ptr [BP + 0x8]
1000:5333  268b471e         MOV AX,word ptr ES:[BX + 0x1e]
1000:5337  48               DEC AX
1000:5338  8946fa           MOV word ptr [BP + -0x6],AX
1000:533b  26c7471e0000     MOV word ptr ES:[BX + 0x1e],0x0
1000:5341  8b460c           MOV AX,word ptr [BP + 0xc]
1000:5344  0b460a           OR AX,word ptr [BP + 0xa]
1000:5347  7509             JNZ 0x1000:5352
1000:5349  26804f0802       OR byte ptr ES:[BX + 0x8],0x2
1000:534e  e9a100           JMP 0x1000:53f2
LAB_1000_5352:
1000:5352  c746fc0000       MOV word ptr [BP + -0x4],0x0
1000:5357  eb34             JMP 0x1000:538d
LAB_1000_535a:
1000:535a  8b5efe           MOV BX,word ptr [BP + -0x2]
1000:535d  f687870a08       TEST byte ptr [BX + 0xa87],0x8
1000:5362  756a             JNZ 0x1000:53ce
1000:5364  8a46fe           MOV AL,byte ptr [BP + -0x2]
1000:5367  c45e0a           LES BX,[BP + 0xa]
1000:536a  8b76fc           MOV SI,word ptr [BP + -0x4]
1000:536d  268800           MOV byte ptr ES:[BX + SI],AL
1000:5370  c45e06           LES BX,[BP + 0x6]
1000:5373  26c41f           LES BX,ES:[BX]
1000:5376  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:537a  c45e06           LES BX,[BP + 0x6]
1000:537d  26ff7006         PUSH word ptr ES:[BX + SI + 0x6]
1000:5381  26ff7004         PUSH word ptr ES:[BX + SI + 0x4]
1000:5385  9ace4e0010       CALLF 0x1000:4ece
1000:538a  ff46fc           INC word ptr [BP + -0x4]
LAB_1000_538d:
1000:538d  8b46fc           MOV AX,word ptr [BP + -0x4]
1000:5390  3946fa           CMP word ptr [BP + -0x6],AX
1000:5393  7639             JBE 0x1000:53ce
1000:5395  c45e06           LES BX,[BP + 0x6]
1000:5398  26c41f           LES BX,ES:[BX]
1000:539b  268b5f02         MOV BX,word ptr ES:[BX + 0x2]
1000:539f  8e4608           MOV ES,word ptr [BP + 0x8]
1000:53a2  035e06           ADD BX,word ptr [BP + 0x6]
1000:53a5  26ff7706         PUSH word ptr ES:[BX + 0x6]
1000:53a9  26ff7704         PUSH word ptr ES:[BX + 0x4]
1000:53ad  8bf3             MOV SI,BX
1000:53af  8cc7             MOV DI,ES
1000:53b1  9a224f0010       CALLF 0x1000:4f22
1000:53b6  8946fe           MOV word ptr [BP + -0x2],AX
1000:53b9  40               INC AX
1000:53ba  759e             JNZ 0x1000:535a
1000:53bc  8ec7             MOV ES,DI
1000:53be  26804c0801       OR byte ptr ES:[SI + 0x8],0x1
1000:53c3  837efc00         CMP word ptr [BP + -0x4],0x0
1000:53c7  7505             JNZ 0x1000:53ce
1000:53c9  26804c0806       OR byte ptr ES:[SI + 0x8],0x6
LAB_1000_53ce:
1000:53ce  837efc00         CMP word ptr [BP + -0x4],0x0
1000:53d2  7514             JNZ 0x1000:53e8
1000:53d4  c45e06           LES BX,[BP + 0x6]
1000:53d7  26c41f           LES BX,ES:[BX]
1000:53da  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:53de  c45e06           LES BX,[BP + 0x6]
1000:53e1  2680480802       OR byte ptr ES:[BX + SI + 0x8],0x2
1000:53e6  eb0a             JMP 0x1000:53f2
LAB_1000_53e8:
1000:53e8  c45e0a           LES BX,[BP + 0xa]
1000:53eb  8b76fc           MOV SI,word ptr [BP + -0x4]
1000:53ee  26c60000         MOV byte ptr ES:[BX + SI],0x0
LAB_1000_53f2:
1000:53f2  8b4606           MOV AX,word ptr [BP + 0x6]
1000:53f5  8b5608           MOV DX,word ptr [BP + 0x8]
1000:53f8  5e               POP SI
1000:53f9  5f               POP DI
1000:53fa  8be5             MOV SP,BP
1000:53fc  5d               POP BP
1000:53fd  ca0800           RETF 0x8

; ==== lib_ios_1000_5400 ====
1000:5400  55               PUSH BP
1000:5401  8bec             MOV BP,SP
1000:5403  56               PUSH SI
1000:5404  b80100           MOV AX,0x1
1000:5407  50               PUSH AX
1000:5408  ff7608           PUSH word ptr [BP + 0x8]
1000:540b  ff7606           PUSH word ptr [BP + 0x6]
1000:540e  9ad6510010       CALLF 0x1000:51d6
1000:5413  0bc0             OR AX,AX
1000:5415  741d             JZ 0x1000:5434
1000:5417  c45e06           LES BX,[BP + 0x6]
1000:541a  26c41f           LES BX,ES:[BX]
1000:541d  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:5421  c45e06           LES BX,[BP + 0x6]
1000:5424  26ff7006         PUSH word ptr ES:[BX + SI + 0x6]
1000:5428  26ff7004         PUSH word ptr ES:[BX + SI + 0x4]
1000:542c  9a224f0010       CALLF 0x1000:4f22
1000:5431  eb04             JMP 0x1000:5437
LAB_1000_5434:
1000:5434  b8ffff           MOV AX,0xffff
LAB_1000_5437:
1000:5437  5e               POP SI
1000:5438  8be5             MOV SP,BP
1000:543a  5d               POP BP
1000:543b  ca0400           RETF 0x4

; ==== lib_crt_1000_543e ====
1000:543e  55               PUSH BP
1000:543f  8bec             MOV BP,SP
1000:5441  83ec16           SUB SP,0x16
1000:5444  56               PUSH SI
1000:5445  c45e06           LES BX,[BP + 0x6]
1000:5448  26c41f           LES BX,ES:[BX]
1000:544b  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:544f  c45e06           LES BX,[BP + 0x6]
1000:5452  2683780800       CMP word ptr ES:[BX + SI + 0x8],0x0
1000:5457  7403             JZ 0x1000:545c
1000:5459  e98500           JMP 0x1000:54e1
LAB_1000_545c:
1000:545c  26c41f           LES BX,ES:[BX]
1000:545f  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:5463  c45e06           LES BX,[BP + 0x6]
1000:5466  26c45804         LES BX,ES:[BX + SI + 0x4]
1000:546a  268b4722         MOV AX,word ptr ES:[BX + 0x22]
1000:546e  2639471e         CMP word ptr ES:[BX + 0x1e],AX
1000:5472  721e             JC 0x1000:5492
1000:5474  8a460a           MOV AL,byte ptr [BP + 0xa]
1000:5477  98               CBW
1000:5478  50               PUSH AX
1000:5479  c45e06           LES BX,[BP + 0x6]
1000:547c  26ff7006         PUSH word ptr ES:[BX + SI + 0x6]
1000:5480  26ff7004         PUSH word ptr ES:[BX + SI + 0x4]
1000:5484  26c45804         LES BX,ES:[BX + SI + 0x4]
1000:5488  26c41f           LES BX,ES:[BX]
1000:548b  26ff5f24         CALLF [BX + 0x24]
1000:548f  eb36             JMP 0x1000:54c7
LAB_1000_5492:
1000:5492  c45e06           LES BX,[BP + 0x6]
1000:5495  26c41f           LES BX,ES:[BX]
1000:5498  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:549c  c45e06           LES BX,[BP + 0x6]
1000:549f  26c45804         LES BX,ES:[BX + SI + 0x4]
1000:54a3  26ff4f22         DEC word ptr ES:[BX + 0x22]
1000:54a7  8a460a           MOV AL,byte ptr [BP + 0xa]
1000:54aa  c45e06           LES BX,[BP + 0x6]
1000:54ad  26c45804         LES BX,ES:[BX + SI + 0x4]
1000:54b1  26c45f22         LES BX,ES:[BX + 0x22]
1000:54b5  268807           MOV byte ptr ES:[BX],AL
1000:54b8  c45e06           LES BX,[BP + 0x6]
1000:54bb  26c45804         LES BX,ES:[BX + SI + 0x4]
1000:54bf  26c45f22         LES BX,ES:[BX + 0x22]
1000:54c3  268a07           MOV AL,byte ptr ES:[BX]
1000:54c6  98               CBW
LAB_1000_54c7:
1000:54c7  8946fa           MOV word ptr [BP + -0x6],AX
1000:54ca  3dffff           CMP AX,0xffff
1000:54cd  7512             JNZ 0x1000:54e1
1000:54cf  c45e06           LES BX,[BP + 0x6]
1000:54d2  26c41f           LES BX,ES:[BX]
1000:54d5  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:54d9  c45e06           LES BX,[BP + 0x6]
1000:54dc  2680480802       OR byte ptr ES:[BX + SI + 0x8],0x2
LAB_1000_54e1:
1000:54e1  8b4606           MOV AX,word ptr [BP + 0x6]
1000:54e4  8b5608           MOV DX,word ptr [BP + 0x8]
1000:54e7  5e               POP SI
1000:54e8  8be5             MOV SP,BP
1000:54ea  5d               POP BP
1000:54eb  ca0600           RETF 0x6

; ==== lib_crt_1000_54ee ====
1000:54ee  55               PUSH BP
1000:54ef  8bec             MOV BP,SP
1000:54f1  83ec06           SUB SP,0x6
1000:54f4  56               PUSH SI
1000:54f5  c45e06           LES BX,[BP + 0x6]
1000:54f8  26c41f           LES BX,ES:[BX]
1000:54fb  268b5f02         MOV BX,word ptr ES:[BX + 0x2]
1000:54ff  8e4608           MOV ES,word ptr [BP + 0x8]
1000:5502  035e06           ADD BX,word ptr [BP + 0x6]
1000:5505  26ff7706         PUSH word ptr ES:[BX + 0x6]
1000:5509  26ff7704         PUSH word ptr ES:[BX + 0x4]
1000:550d  8cc0             MOV AX,ES
1000:550f  26c47704         LES SI,ES:[BX + 0x4]
1000:5513  26c434           LES SI,ES:[SI]
1000:5516  895efa           MOV word ptr [BP + -0x6],BX
1000:5519  8946fc           MOV word ptr [BP + -0x4],AX
1000:551c  26ff5c04         CALLF [SI + 0x4]
1000:5520  8946fe           MOV word ptr [BP + -0x2],AX
1000:5523  40               INC AX
1000:5524  7508             JNZ 0x1000:552e
1000:5526  c45efa           LES BX,[BP + -0x6]
1000:5529  26804f0806       OR byte ptr ES:[BX + 0x8],0x6
LAB_1000_552e:
1000:552e  8b46fe           MOV AX,word ptr [BP + -0x2]
1000:5531  5e               POP SI
1000:5532  8be5             MOV SP,BP
1000:5534  5d               POP BP
1000:5535  ca0400           RETF 0x4

; ==== lib_crt_1000_5538 ====
1000:5538  55               PUSH BP
1000:5539  8bec             MOV BP,SP
1000:553b  83ec02           SUB SP,0x2
1000:553e  56               PUSH SI
1000:553f  c45e06           LES BX,[BP + 0x6]
1000:5542  26c41f           LES BX,ES:[BX]
1000:5545  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:5549  c45e06           LES BX,[BP + 0x6]
1000:554c  26ff7006         PUSH word ptr ES:[BX + SI + 0x6]
1000:5550  26ff7004         PUSH word ptr ES:[BX + SI + 0x4]
1000:5554  9a224f0010       CALLF 0x1000:4f22
LAB_1000_5559:
1000:5559  3dffff           CMP AX,0xffff
1000:555c  7514             JNZ 0x1000:5572
1000:555e  c45e06           LES BX,[BP + 0x6]
1000:5561  26c41f           LES BX,ES:[BX]
1000:5564  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:5568  c45e06           LES BX,[BP + 0x6]
1000:556b  2680480801       OR byte ptr ES:[BX + SI + 0x8],0x1
1000:5570  eb26             JMP 0x1000:5598
LAB_1000_5572:
1000:5572  8bd8             MOV BX,AX
1000:5574  f687870a08       TEST byte ptr [BX + 0xa87],0x8
1000:5579  741d             JZ 0x1000:5598
1000:557b  c45e06           LES BX,[BP + 0x6]
1000:557e  26c41f           LES BX,ES:[BX]
1000:5581  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:5585  c45e06           LES BX,[BP + 0x6]
1000:5588  26ff7006         PUSH word ptr ES:[BX + SI + 0x6]
1000:558c  26ff7004         PUSH word ptr ES:[BX + SI + 0x4]
1000:5590  9ae24d0010       CALLF 0x1000:4de2
1000:5595  ebc2             JMP 0x1000:5559
LAB_1000_5598:
1000:5598  5e               POP SI
1000:5599  8be5             MOV SP,BP
1000:559b  5d               POP BP
1000:559c  ca0400           RETF 0x4

; ==== lib_ios_1000_55a0 ====
1000:55a0  55               PUSH BP
1000:55a1  8bec             MOV BP,SP
1000:55a3  57               PUSH DI
1000:55a4  56               PUSH SI
1000:55a5  8b760a           MOV SI,word ptr [BP + 0xa]
1000:55a8  0bf6             OR SI,SI
1000:55aa  7418             JZ 0x1000:55c4
1000:55ac  c45e06           LES BX,[BP + 0x6]
1000:55af  26c707901a       MOV word ptr ES:[BX],0x1a90
1000:55b4  26c747022010     MOV word ptr ES:[BX + 0x2],0x1020
1000:55ba  8d4708           LEA AX,[BX + 0x8]
1000:55bd  06               PUSH ES
1000:55be  50               PUSH AX
1000:55bf  9a32140010       CALLF 0x1000:1432
LAB_1000_55c4:
1000:55c4  33c0             XOR AX,AX
1000:55c6  50               PUSH AX
1000:55c7  ff7608           PUSH word ptr [BP + 0x8]
1000:55ca  ff7606           PUSH word ptr [BP + 0x6]
1000:55cd  9a5c4f0010       CALLF 0x1000:4f5c
1000:55d2  c45e06           LES BX,[BP + 0x6]
1000:55d5  26c41f           LES BX,ES:[BX]
1000:55d8  268b5f02         MOV BX,word ptr ES:[BX + 0x2]
1000:55dc  c47e06           LES DI,[BP + 0x6]
1000:55df  26c7018c1a       MOV word ptr ES:[BX + DI],0x1a8c
1000:55e4  26c741022010     MOV word ptr ES:[BX + DI + 0x2],0x1020
1000:55ea  8bc7             MOV AX,DI
1000:55ec  8cc2             MOV DX,ES
1000:55ee  5e               POP SI
1000:55ef  5f               POP DI
1000:55f0  8be5             MOV SP,BP
1000:55f2  5d               POP BP
1000:55f3  ca0600           RETF 0x6

; ==== lib_ios_1000_55f6 ====
1000:55f6  55               PUSH BP
1000:55f7  8bec             MOV BP,SP
1000:55f9  57               PUSH DI
1000:55fa  56               PUSH SI
1000:55fb  8b760a           MOV SI,word ptr [BP + 0xa]
1000:55fe  0bf6             OR SI,SI
1000:5600  7418             JZ 0x1000:561a
1000:5602  c45e06           LES BX,[BP + 0x6]
1000:5605  26c707901a       MOV word ptr ES:[BX],0x1a90
1000:560a  26c747022010     MOV word ptr ES:[BX + 0x2],0x1020
1000:5610  8d4708           LEA AX,[BX + 0x8]
1000:5613  06               PUSH ES
1000:5614  50               PUSH AX
1000:5615  9a32140010       CALLF 0x1000:1432
LAB_1000_561a:
1000:561a  ff760e           PUSH word ptr [BP + 0xe]
1000:561d  ff760c           PUSH word ptr [BP + 0xc]
1000:5620  33c0             XOR AX,AX
1000:5622  50               PUSH AX
1000:5623  ff7608           PUSH word ptr [BP + 0x8]
1000:5626  ff7606           PUSH word ptr [BP + 0x6]
1000:5629  9ab64f0010       CALLF 0x1000:4fb6
1000:562e  c45e06           LES BX,[BP + 0x6]
1000:5631  26c41f           LES BX,ES:[BX]
1000:5634  268b5f02         MOV BX,word ptr ES:[BX + 0x2]
1000:5638  c47e06           LES DI,[BP + 0x6]
1000:563b  26c7018c1a       MOV word ptr ES:[BX + DI],0x1a8c
1000:5640  26c741022010     MOV word ptr ES:[BX + DI + 0x2],0x1020
1000:5646  8bc7             MOV AX,DI
1000:5648  8cc2             MOV DX,ES
1000:564a  5e               POP SI
1000:564b  5f               POP DI
1000:564c  8be5             MOV SP,BP
1000:564e  5d               POP BP
1000:564f  ca0a00           RETF 0xa

; ==== lib_ios_1000_5652 ====
1000:5652  55               PUSH BP
1000:5653  8bec             MOV BP,SP
1000:5655  56               PUSH SI
1000:5656  c45e06           LES BX,[BP + 0x6]
1000:5659  26c45ff8         LES BX,ES:[BX + -0x8]
1000:565d  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:5661  c45e06           LES BX,[BP + 0x6]
1000:5664  26c740f88c1a     MOV word ptr ES:[BX + SI + -0x8],0x1a8c
1000:566a  26c740fa2010     MOV word ptr ES:[BX + SI + -0x6],0x1020
1000:5670  06               PUSH ES
1000:5671  53               PUSH BX
1000:5672  9ac0500010       CALLF 0x1000:50c0
1000:5677  5e               POP SI
1000:5678  8be5             MOV SP,BP
1000:567a  5d               POP BP
1000:567b  ca0400           RETF 0x4

; ==== ostream_opfx ====
1000:567e  55               PUSH BP
1000:567f  8bec             MOV BP,SP
1000:5681  56               PUSH SI
1000:5682  c45e06           LES BX,[BP + 0x6]
1000:5685  26c41f           LES BX,ES:[BX]
1000:5688  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:568c  c45e06           LES BX,[BP + 0x6]
1000:568f  2683780800       CMP word ptr ES:[BX + SI + 0x8],0x0
1000:5694  740a             JZ 0x1000:56a0
1000:5696  2680480802       OR byte ptr ES:[BX + SI + 0x8],0x2
1000:569b  33c0             XOR AX,AX
1000:569d  eb25             JMP 0x1000:56c4
LAB_1000_56a0:
1000:56a0  26c41f           LES BX,ES:[BX]
1000:56a3  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:56a7  c45e06           LES BX,[BP + 0x6]
1000:56aa  268b4016         MOV AX,word ptr ES:[BX + SI + 0x16]
1000:56ae  260b4014         OR AX,word ptr ES:[BX + SI + 0x14]
1000:56b2  740d             JZ 0x1000:56c1
1000:56b4  26ff7016         PUSH word ptr ES:[BX + SI + 0x16]
1000:56b8  26ff7014         PUSH word ptr ES:[BX + SI + 0x14]
1000:56bc  9ab4570010       CALLF 0x1000:57b4
LAB_1000_56c1:
1000:56c1  b80100           MOV AX,0x1
LAB_1000_56c4:
1000:56c4  5e               POP SI
1000:56c5  8be5             MOV SP,BP
1000:56c7  5d               POP BP
1000:56c8  ca0400           RETF 0x4

; ==== ostream_osfx ====
1000:56cc  55               PUSH BP
1000:56cd  8bec             MOV BP,SP
1000:56cf  83ec04           SUB SP,0x4
1000:56d2  57               PUSH DI
1000:56d3  56               PUSH SI
1000:56d4  c45e06           LES BX,[BP + 0x6]
1000:56d7  26c41f           LES BX,ES:[BX]
1000:56da  268b5f02         MOV BX,word ptr ES:[BX + 0x2]
1000:56de  035e06           ADD BX,word ptr [BP + 0x6]
1000:56e1  8e4608           MOV ES,word ptr [BP + 0x8]
1000:56e4  26c7471e0000     MOV word ptr ES:[BX + 0x1e],0x0
1000:56ea  26f6471920       TEST byte ptr ES:[BX + 0x19],0x20
1000:56ef  7427             JZ 0x1000:5718
1000:56f1  26ff7706         PUSH word ptr ES:[BX + 0x6]
1000:56f5  26ff7704         PUSH word ptr ES:[BX + 0x4]
1000:56f9  8cc0             MOV AX,ES
1000:56fb  26c47704         LES SI,ES:[BX + 0x4]
1000:56ff  26c434           LES SI,ES:[SI]
1000:5702  895efc           MOV word ptr [BP + -0x4],BX
1000:5705  8946fe           MOV word ptr [BP + -0x2],AX
1000:5708  26ff5c04         CALLF [SI + 0x4]
1000:570c  40               INC AX
1000:570d  7509             JNZ 0x1000:5718
1000:570f  c45efc           LES BX,[BP + -0x4]
1000:5712  26c747080600     MOV word ptr ES:[BX + 0x8],0x6
LAB_1000_5718:
1000:5718  c45e06           LES BX,[BP + 0x6]
1000:571b  26c41f           LES BX,ES:[BX]
1000:571e  268b5f02         MOV BX,word ptr ES:[BX + 0x2]
1000:5722  8e4608           MOV ES,word ptr [BP + 0x8]
1000:5725  035e06           ADD BX,word ptr [BP + 0x6]
1000:5728  26f6471940       TEST byte ptr ES:[BX + 0x19],0x40
1000:572d  743d             JZ 0x1000:576c
1000:572f  b8180f           MOV AX,0xf18
1000:5732  1e               PUSH DS
1000:5733  50               PUSH AX
1000:5734  8bf3             MOV SI,BX
1000:5736  8cc7             MOV DI,ES
1000:5738  9af0610010       CALLF 0x1000:61f0
1000:573d  83c404           ADD SP,0x4
1000:5740  40               INC AX
1000:5741  7507             JNZ 0x1000:574a
1000:5743  8ec7             MOV ES,DI
1000:5745  26804c0802       OR byte ptr ES:[SI + 0x8],0x2
LAB_1000_574a:
1000:574a  b8240f           MOV AX,0xf24
1000:574d  1e               PUSH DS
1000:574e  50               PUSH AX
1000:574f  9af0610010       CALLF 0x1000:61f0
1000:5754  83c404           ADD SP,0x4
1000:5757  40               INC AX
1000:5758  7512             JNZ 0x1000:576c
1000:575a  c45e06           LES BX,[BP + 0x6]
1000:575d  26c41f           LES BX,ES:[BX]
1000:5760  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:5764  c45e06           LES BX,[BP + 0x6]
1000:5767  2680480802       OR byte ptr ES:[BX + SI + 0x8],0x2
LAB_1000_576c:
1000:576c  5e               POP SI
1000:576d  5f               POP DI
1000:576e  8be5             MOV SP,BP
1000:5770  5d               POP BP
1000:5771  ca0400           RETF 0x4

; ==== lib_ios_1000_5774 ====
1000:5774  55               PUSH BP
1000:5775  8bec             MOV BP,SP
1000:5777  ff7608           PUSH word ptr [BP + 0x8]
1000:577a  ff7606           PUSH word ptr [BP + 0x6]
1000:577d  9a7e560010       CALLF 0x1000:567e
1000:5782  0bc0             OR AX,AX
1000:5784  7421             JZ 0x1000:57a7
1000:5786  b8e20d           MOV AX,0xde2
1000:5789  1e               PUSH DS
1000:578a  50               PUSH AX
1000:578b  ff760c           PUSH word ptr [BP + 0xc]
1000:578e  ff760a           PUSH word ptr [BP + 0xa]
1000:5791  ff7608           PUSH word ptr [BP + 0x8]
1000:5794  ff7606           PUSH word ptr [BP + 0x6]
1000:5797  9a0e5b0010       CALLF 0x1000:5b0e
1000:579c  ff7608           PUSH word ptr [BP + 0x8]
1000:579f  ff7606           PUSH word ptr [BP + 0x6]
1000:57a2  9acc560010       CALLF 0x1000:56cc
LAB_1000_57a7:
1000:57a7  8b4606           MOV AX,word ptr [BP + 0x6]
1000:57aa  8b5608           MOV DX,word ptr [BP + 0x8]
1000:57ad  8be5             MOV SP,BP
1000:57af  5d               POP BP
1000:57b0  ca0800           RETF 0x8

; ==== lib_crt_1000_57b4 ====
1000:57b4  55               PUSH BP
1000:57b5  8bec             MOV BP,SP
1000:57b7  83ec04           SUB SP,0x4
1000:57ba  56               PUSH SI
1000:57bb  c45e06           LES BX,[BP + 0x6]
1000:57be  26c41f           LES BX,ES:[BX]
1000:57c1  268b5f02         MOV BX,word ptr ES:[BX + 0x2]
1000:57c5  8e4608           MOV ES,word ptr [BP + 0x8]
1000:57c8  035e06           ADD BX,word ptr [BP + 0x6]
1000:57cb  26ff7706         PUSH word ptr ES:[BX + 0x6]
1000:57cf  26ff7704         PUSH word ptr ES:[BX + 0x4]
1000:57d3  8cc0             MOV AX,ES
1000:57d5  26c47704         LES SI,ES:[BX + 0x4]
1000:57d9  26c434           LES SI,ES:[SI]
1000:57dc  895efc           MOV word ptr [BP + -0x4],BX
1000:57df  8946fe           MOV word ptr [BP + -0x2],AX
1000:57e2  26ff5c04         CALLF [SI + 0x4]
1000:57e6  40               INC AX
1000:57e7  7508             JNZ 0x1000:57f1
1000:57e9  c45efc           LES BX,[BP + -0x4]
1000:57ec  26804f0802       OR byte ptr ES:[BX + 0x8],0x2
LAB_1000_57f1:
1000:57f1  8b4606           MOV AX,word ptr [BP + 0x6]
1000:57f4  8b5608           MOV DX,word ptr [BP + 0x8]
1000:57f7  5e               POP SI
1000:57f8  8be5             MOV SP,BP
1000:57fa  5d               POP BP
1000:57fb  ca0400           RETF 0x4

; ==== lib_ios_1000_57fe ====
1000:57fe  55               PUSH BP
1000:57ff  8bec             MOV BP,SP
1000:5801  57               PUSH DI
1000:5802  56               PUSH SI
1000:5803  8b760a           MOV SI,word ptr [BP + 0xa]
1000:5806  0bf6             OR SI,SI
1000:5808  7418             JZ 0x1000:5822
1000:580a  c45e06           LES BX,[BP + 0x6]
1000:580d  26c707981a       MOV word ptr ES:[BX],0x1a98
1000:5812  26c747022010     MOV word ptr ES:[BX + 0x2],0x1020
1000:5818  8d4706           LEA AX,[BX + 0x6]
1000:581b  06               PUSH ES
1000:581c  50               PUSH AX
1000:581d  9a32140010       CALLF 0x1000:1432
LAB_1000_5822:
1000:5822  c45e06           LES BX,[BP + 0x6]
1000:5825  26c41f           LES BX,ES:[BX]
1000:5828  268b5f02         MOV BX,word ptr ES:[BX + 0x2]
1000:582c  c47e06           LES DI,[BP + 0x6]
1000:582f  26c701941a       MOV word ptr ES:[BX + DI],0x1a94
1000:5834  26c741022010     MOV word ptr ES:[BX + DI + 0x2],0x1020
1000:583a  26c745040000     MOV word ptr ES:[DI + 0x4],0x0
1000:5840  8bc7             MOV AX,DI
1000:5842  8cc2             MOV DX,ES
1000:5844  5e               POP SI
1000:5845  5f               POP DI
1000:5846  8be5             MOV SP,BP
1000:5848  5d               POP BP
1000:5849  ca0600           RETF 0x6

; ==== ostream_ctor ====
1000:584c  55               PUSH BP
1000:584d  8bec             MOV BP,SP
1000:584f  57               PUSH DI
1000:5850  56               PUSH SI
1000:5851  8b760a           MOV SI,word ptr [BP + 0xa]
1000:5854  0bf6             OR SI,SI
1000:5856  7418             JZ 0x1000:5870
1000:5858  c45e06           LES BX,[BP + 0x6]
1000:585b  26c707981a       MOV word ptr ES:[BX],0x1a98
1000:5860  26c747022010     MOV word ptr ES:[BX + 0x2],0x1020
1000:5866  8d4706           LEA AX,[BX + 0x6]
1000:5869  06               PUSH ES
1000:586a  50               PUSH AX
1000:586b  9a32140010       CALLF 0x1000:1432
LAB_1000_5870:
1000:5870  c45e06           LES BX,[BP + 0x6]
1000:5873  26c41f           LES BX,ES:[BX]
1000:5876  268b5f02         MOV BX,word ptr ES:[BX + 0x2]
1000:587a  c47e06           LES DI,[BP + 0x6]
1000:587d  26c701941a       MOV word ptr ES:[BX + DI],0x1a94
1000:5882  26c741022010     MOV word ptr ES:[BX + DI + 0x2],0x1020
1000:5888  ff760e           PUSH word ptr [BP + 0xe]
1000:588b  ff760c           PUSH word ptr [BP + 0xc]
1000:588e  03df             ADD BX,DI
1000:5890  06               PUSH ES
1000:5891  53               PUSH BX
1000:5892  9a90150010       CALLF 0x1000:1590
1000:5897  c45e06           LES BX,[BP + 0x6]
1000:589a  26c747040000     MOV word ptr ES:[BX + 0x4],0x0
1000:58a0  8bc3             MOV AX,BX
1000:58a2  8cc2             MOV DX,ES
1000:58a4  5e               POP SI
1000:58a5  5f               POP DI
1000:58a6  8be5             MOV SP,BP
1000:58a8  5d               POP BP
1000:58a9  ca0a00           RETF 0xa

; ==== lib_ios_1000_58ac ====
1000:58ac  55               PUSH BP
1000:58ad  8bec             MOV BP,SP
1000:58af  83ec08           SUB SP,0x8
1000:58b2  57               PUSH DI
1000:58b3  56               PUSH SI
1000:58b4  8b760a           MOV SI,word ptr [BP + 0xa]
1000:58b7  0bf6             OR SI,SI
1000:58b9  7418             JZ 0x1000:58d3
1000:58bb  c45e06           LES BX,[BP + 0x6]
1000:58be  26c707981a       MOV word ptr ES:[BX],0x1a98
1000:58c3  26c747022010     MOV word ptr ES:[BX + 0x2],0x1020
1000:58c9  8d4706           LEA AX,[BX + 0x6]
1000:58cc  06               PUSH ES
1000:58cd  50               PUSH AX
1000:58ce  9a32140010       CALLF 0x1000:1432
LAB_1000_58d3:
1000:58d3  c45e06           LES BX,[BP + 0x6]
1000:58d6  26c41f           LES BX,ES:[BX]
1000:58d9  268b5f02         MOV BX,word ptr ES:[BX + 0x2]
1000:58dd  c47e06           LES DI,[BP + 0x6]
1000:58e0  26c701941a       MOV word ptr ES:[BX + DI],0x1a94
1000:58e5  26c741022010     MOV word ptr ES:[BX + DI + 0x2],0x1020
1000:58eb  c45e0c           LES BX,[BP + 0xc]
1000:58ee  26c41f           LES BX,ES:[BX]
1000:58f1  268b7f02         MOV DI,word ptr ES:[BX + 0x2]
1000:58f5  c45e0c           LES BX,[BP + 0xc]
1000:58f8  26ff7106         PUSH word ptr ES:[BX + DI + 0x6]
1000:58fc  26ff7104         PUSH word ptr ES:[BX + DI + 0x4]
1000:5900  c45e06           LES BX,[BP + 0x6]
1000:5903  26c41f           LES BX,ES:[BX]
1000:5906  268b4702         MOV AX,word ptr ES:[BX + 0x2]
1000:590a  034606           ADD AX,word ptr [BP + 0x6]
1000:590d  8b5608           MOV DX,word ptr [BP + 0x8]
1000:5910  52               PUSH DX
1000:5911  50               PUSH AX
1000:5912  9a90150010       CALLF 0x1000:1590
1000:5917  c45e06           LES BX,[BP + 0x6]
1000:591a  26c747040000     MOV word ptr ES:[BX + 0x4],0x0
1000:5920  8bc3             MOV AX,BX
1000:5922  8cc2             MOV DX,ES
1000:5924  5e               POP SI
1000:5925  5f               POP DI
1000:5926  8be5             MOV SP,BP
1000:5928  5d               POP BP
1000:5929  ca0a00           RETF 0xa

; ==== ostream_dtor ====
1000:592c  55               PUSH BP
1000:592d  8bec             MOV BP,SP
1000:592f  56               PUSH SI
1000:5930  c45e06           LES BX,[BP + 0x6]
1000:5933  26c45ffa         LES BX,ES:[BX + -0x6]
1000:5937  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:593b  c45e06           LES BX,[BP + 0x6]
1000:593e  26c740fa941a     MOV word ptr ES:[BX + SI + -0x6],0x1a94
1000:5944  26c740fc2010     MOV word ptr ES:[BX + SI + -0x4],0x1020
1000:594a  5e               POP SI
1000:594b  8be5             MOV SP,BP
1000:594d  5d               POP BP
1000:594e  ca0400           RETF 0x4

; ==== lib_ios_1000_5952 ====
1000:5952  55               PUSH BP
1000:5953  8bec             MOV BP,SP
1000:5955  83ec36           SUB SP,0x36
1000:5958  57               PUSH DI
1000:5959  56               PUSH SI
1000:595a  c45e06           LES BX,[BP + 0x6]
1000:595d  26c41f           LES BX,ES:[BX]
1000:5960  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:5964  c45e06           LES BX,[BP + 0x6]
1000:5967  2683781200       CMP word ptr ES:[BX + SI + 0x12],0x0
1000:596c  7458             JZ 0x1000:59c6
1000:596e  26c41f           LES BX,ES:[BX]
1000:5971  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:5975  c45e06           LES BX,[BP + 0x6]
1000:5978  268b4004         MOV AX,word ptr ES:[BX + SI + 0x4]
1000:597c  268b5006         MOV DX,word ptr ES:[BX + SI + 0x6]
1000:5980  8946f6           MOV word ptr [BP + -0xa],AX
1000:5983  8956f8           MOV word ptr [BP + -0x8],DX
1000:5986  8946fa           MOV word ptr [BP + -0x6],AX
1000:5989  8956fc           MOV word ptr [BP + -0x4],DX
1000:598c  0bd0             OR DX,AX
1000:598e  7436             JZ 0x1000:59c6
1000:5990  26c41f           LES BX,ES:[BX]
1000:5993  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:5997  c45e06           LES BX,[BP + 0x6]
1000:599a  268b4004         MOV AX,word ptr ES:[BX + SI + 0x4]
1000:599e  268b5006         MOV DX,word ptr ES:[BX + SI + 0x6]
1000:59a2  8946ee           MOV word ptr [BP + -0x12],AX
1000:59a5  8956f0           MOV word ptr [BP + -0x10],DX
1000:59a8  8946f6           MOV word ptr [BP + -0xa],AX
1000:59ab  8956f8           MOV word ptr [BP + -0x8],DX
1000:59ae  8bc8             MOV CX,AX
1000:59b0  8bda             MOV BX,DX
1000:59b2  0bd0             OR DX,AX
1000:59b4  7410             JZ 0x1000:59c6
1000:59b6  b80100           MOV AX,0x1
1000:59b9  50               PUSH AX
1000:59ba  53               PUSH BX
1000:59bb  51               PUSH CX
1000:59bc  8ec3             MOV ES,BX
1000:59be  8bf1             MOV SI,CX
1000:59c0  26c41c           LES BX,ES:[SI]
1000:59c3  26ff1f           CALLF [BX]
LAB_1000_59c6:
1000:59c6  c45e06           LES BX,[BP + 0x6]
1000:59c9  26c41f           LES BX,ES:[BX]
1000:59cc  268b5f02         MOV BX,word ptr ES:[BX + 0x2]
1000:59d0  8e4608           MOV ES,word ptr [BP + 0x8]
1000:59d3  035e06           ADD BX,word ptr [BP + 0x6]
1000:59d6  2bc0             SUB AX,AX
1000:59d8  26894706         MOV word ptr ES:[BX + 0x6],AX
1000:59dc  26894704         MOV word ptr ES:[BX + 0x4],AX
1000:59e0  8d46cc           LEA AX,[BP + -0x34]
1000:59e3  16               PUSH SS
1000:59e4  50               PUSH AX
1000:59e5  8bf3             MOV SI,BX
1000:59e7  8cc7             MOV DI,ES
1000:59e9  9a32140010       CALLF 0x1000:1432
1000:59ee  52               PUSH DX
1000:59ef  50               PUSH AX
1000:59f0  57               PUSH DI
1000:59f1  56               PUSH SI
1000:59f2  9a02160010       CALLF 0x1000:1602
1000:59f7  8d46cc           LEA AX,[BP + -0x34]
1000:59fa  16               PUSH SS
1000:59fb  50               PUSH AX
1000:59fc  9a22150010       CALLF 0x1000:1522
1000:5a01  8ec7             MOV ES,DI
1000:5a03  26c744120000     MOV word ptr ES:[SI + 0x12],0x0
1000:5a09  ff760c           PUSH word ptr [BP + 0xc]
1000:5a0c  ff760a           PUSH word ptr [BP + 0xa]
1000:5a0f  8b5e06           MOV BX,word ptr [BP + 0x6]
1000:5a12  26c41f           LES BX,ES:[BX]
1000:5a15  268b4702         MOV AX,word ptr ES:[BX + 0x2]
1000:5a19  034606           ADD AX,word ptr [BP + 0x6]
1000:5a1c  57               PUSH DI
1000:5a1d  50               PUSH AX
1000:5a1e  9a90150010       CALLF 0x1000:1590
1000:5a23  8b4606           MOV AX,word ptr [BP + 0x6]
1000:5a26  8bd7             MOV DX,DI
1000:5a28  5e               POP SI
1000:5a29  5f               POP DI
1000:5a2a  8be5             MOV SP,BP
1000:5a2c  5d               POP BP
1000:5a2d  ca0800           RETF 0x8

; ==== lib_ios_1000_5a30 ====
1000:5a30  55               PUSH BP
1000:5a31  8bec             MOV BP,SP
1000:5a33  57               PUSH DI
1000:5a34  56               PUSH SI
1000:5a35  8b760a           MOV SI,word ptr [BP + 0xa]
1000:5a38  0bf6             OR SI,SI
1000:5a3a  7418             JZ 0x1000:5a54
1000:5a3c  c45e06           LES BX,[BP + 0x6]
1000:5a3f  26c707a01a       MOV word ptr ES:[BX],0x1aa0
1000:5a44  26c747022010     MOV word ptr ES:[BX + 0x2],0x1020
1000:5a4a  8d4706           LEA AX,[BX + 0x6]
1000:5a4d  06               PUSH ES
1000:5a4e  50               PUSH AX
1000:5a4f  9a32140010       CALLF 0x1000:1432
LAB_1000_5a54:
1000:5a54  33c0             XOR AX,AX
1000:5a56  50               PUSH AX
1000:5a57  ff7608           PUSH word ptr [BP + 0x8]
1000:5a5a  ff7606           PUSH word ptr [BP + 0x6]
1000:5a5d  9afe570010       CALLF 0x1000:57fe
1000:5a62  c45e06           LES BX,[BP + 0x6]
1000:5a65  26c41f           LES BX,ES:[BX]
1000:5a68  268b5f02         MOV BX,word ptr ES:[BX + 0x2]
1000:5a6c  c47e06           LES DI,[BP + 0x6]
1000:5a6f  26c7019c1a       MOV word ptr ES:[BX + DI],0x1a9c
1000:5a74  26c741022010     MOV word ptr ES:[BX + DI + 0x2],0x1020
1000:5a7a  8bc7             MOV AX,DI
1000:5a7c  8cc2             MOV DX,ES
1000:5a7e  5e               POP SI
1000:5a7f  5f               POP DI
1000:5a80  8be5             MOV SP,BP
1000:5a82  5d               POP BP
1000:5a83  ca0600           RETF 0x6

; ==== lib_ios_1000_5a86 ====
1000:5a86  55               PUSH BP
1000:5a87  8bec             MOV BP,SP
1000:5a89  57               PUSH DI
1000:5a8a  56               PUSH SI
1000:5a8b  8b760a           MOV SI,word ptr [BP + 0xa]
1000:5a8e  0bf6             OR SI,SI
1000:5a90  7418             JZ 0x1000:5aaa
1000:5a92  c45e06           LES BX,[BP + 0x6]
1000:5a95  26c707a01a       MOV word ptr ES:[BX],0x1aa0
1000:5a9a  26c747022010     MOV word ptr ES:[BX + 0x2],0x1020
1000:5aa0  8d4706           LEA AX,[BX + 0x6]
1000:5aa3  06               PUSH ES
1000:5aa4  50               PUSH AX
1000:5aa5  9a32140010       CALLF 0x1000:1432
LAB_1000_5aaa:
1000:5aaa  ff760e           PUSH word ptr [BP + 0xe]
1000:5aad  ff760c           PUSH word ptr [BP + 0xc]
1000:5ab0  33c0             XOR AX,AX
1000:5ab2  50               PUSH AX
1000:5ab3  ff7608           PUSH word ptr [BP + 0x8]
1000:5ab6  ff7606           PUSH word ptr [BP + 0x6]
1000:5ab9  9a4c580010       CALLF 0x1000:584c
1000:5abe  c45e06           LES BX,[BP + 0x6]
1000:5ac1  26c41f           LES BX,ES:[BX]
1000:5ac4  268b5f02         MOV BX,word ptr ES:[BX + 0x2]
1000:5ac8  c47e06           LES DI,[BP + 0x6]
1000:5acb  26c7019c1a       MOV word ptr ES:[BX + DI],0x1a9c
1000:5ad0  26c741022010     MOV word ptr ES:[BX + DI + 0x2],0x1020
1000:5ad6  8bc7             MOV AX,DI
1000:5ad8  8cc2             MOV DX,ES
1000:5ada  5e               POP SI
1000:5adb  5f               POP DI
1000:5adc  8be5             MOV SP,BP
1000:5ade  5d               POP BP
1000:5adf  ca0a00           RETF 0xa

; ==== lib_ios_1000_5ae2 ====
1000:5ae2  55               PUSH BP
1000:5ae3  8bec             MOV BP,SP
1000:5ae5  56               PUSH SI
1000:5ae6  c45e06           LES BX,[BP + 0x6]
1000:5ae9  26c45ffa         LES BX,ES:[BX + -0x6]
1000:5aed  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:5af1  c45e06           LES BX,[BP + 0x6]
1000:5af4  26c740fa9c1a     MOV word ptr ES:[BX + SI + -0x6],0x1a9c
1000:5afa  26c740fc2010     MOV word ptr ES:[BX + SI + -0x4],0x1020
1000:5b00  06               PUSH ES
1000:5b01  53               PUSH BX
1000:5b02  9a2c590010       CALLF 0x1000:592c
1000:5b07  5e               POP SI
1000:5b08  8be5             MOV SP,BP
1000:5b0a  5d               POP BP
1000:5b0b  ca0400           RETF 0x4

; ==== lib_crt_1000_5b0e ====
1000:5b0e  55               PUSH BP
1000:5b0f  8bec             MOV BP,SP
1000:5b11  83ec20           SUB SP,0x20
1000:5b14  56               PUSH SI
1000:5b15  ff7610           PUSH word ptr [BP + 0x10]
1000:5b18  ff760e           PUSH word ptr [BP + 0xe]
1000:5b1b  9a2e380010       CALLF 0x1000:382e
1000:5b20  83c404           ADD SP,0x4
1000:5b23  8946fc           MOV word ptr [BP + -0x4],AX
1000:5b26  ff760c           PUSH word ptr [BP + 0xc]
1000:5b29  ff760a           PUSH word ptr [BP + 0xa]
1000:5b2c  9a2e380010       CALLF 0x1000:382e
1000:5b31  83c404           ADD SP,0x4
1000:5b34  8946fe           MOV word ptr [BP + -0x2],AX
1000:5b37  0346fc           ADD AX,word ptr [BP + -0x4]
1000:5b3a  c45e06           LES BX,[BP + 0x6]
1000:5b3d  26c41f           LES BX,ES:[BX]
1000:5b40  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:5b44  c45e06           LES BX,[BP + 0x6]
1000:5b47  2639401e         CMP word ptr ES:[BX + SI + 0x1e],AX
1000:5b4b  760d             JBE 0x1000:5b5a
1000:5b4d  268b401e         MOV AX,word ptr ES:[BX + SI + 0x1e]
1000:5b51  2b46fe           SUB AX,word ptr [BP + -0x2]
1000:5b54  2b46fc           SUB AX,word ptr [BP + -0x4]
1000:5b57  eb03             JMP 0x1000:5b5c
LAB_1000_5b5a:
1000:5b5a  33c0             XOR AX,AX
LAB_1000_5b5c:
1000:5b5c  8946f8           MOV word ptr [BP + -0x8],AX
1000:5b5f  c746fa0000       MOV word ptr [BP + -0x6],0x0
1000:5b64  26c41f           LES BX,ES:[BX]
1000:5b67  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:5b6b  c45e06           LES BX,[BP + 0x6]
1000:5b6e  26f640180a       TEST byte ptr ES:[BX + SI + 0x18],0xa
1000:5b73  7403             JZ 0x1000:5b78
1000:5b75  e9b200           JMP 0x1000:5c2a
LAB_1000_5b78:
1000:5b78  8b46f8           MOV AX,word ptr [BP + -0x8]
1000:5b7b  8b56fa           MOV DX,word ptr [BP + -0x6]
1000:5b7e  836ef801         SUB word ptr [BP + -0x8],0x1
1000:5b82  835efa00         SBB word ptr [BP + -0x6],0x0
1000:5b86  0bd2             OR DX,DX
1000:5b88  7d03             JGE 0x1000:5b8d
1000:5b8a  e99d00           JMP 0x1000:5c2a
LAB_1000_5b8d:
1000:5b8d  7f07             JG 0x1000:5b96
1000:5b8f  0bc0             OR AX,AX
1000:5b91  7503             JNZ 0x1000:5b96
1000:5b93  e99400           JMP 0x1000:5c2a
LAB_1000_5b96:
1000:5b96  c45e06           LES BX,[BP + 0x6]
1000:5b99  26c41f           LES BX,ES:[BX]
1000:5b9c  268b5f02         MOV BX,word ptr ES:[BX + 0x2]
1000:5ba0  035e06           ADD BX,word ptr [BP + 0x6]
1000:5ba3  8e4608           MOV ES,word ptr [BP + 0x8]
1000:5ba6  268a4720         MOV AL,byte ptr ES:[BX + 0x20]
1000:5baa  2ae4             SUB AH,AH
1000:5bac  8946ea           MOV word ptr [BP + -0x16],AX
1000:5baf  8cc0             MOV AX,ES
1000:5bb1  26c47704         LES SI,ES:[BX + 0x4]
1000:5bb5  268b4c1a         MOV CX,word ptr ES:[SI + 0x1a]
1000:5bb9  26394c16         CMP word ptr ES:[SI + 0x16],CX
1000:5bbd  721b             JC 0x1000:5bda
1000:5bbf  ff76ea           PUSH word ptr [BP + -0x16]
1000:5bc2  8ec0             MOV ES,AX
1000:5bc4  26ff7706         PUSH word ptr ES:[BX + 0x6]
1000:5bc8  26ff7704         PUSH word ptr ES:[BX + 0x4]
1000:5bcc  26c45f04         LES BX,ES:[BX + 0x4]
1000:5bd0  26c41f           LES BX,ES:[BX]
1000:5bd3  26ff5f1c         CALLF [BX + 0x1c]
1000:5bd7  eb34             JMP 0x1000:5c0d
LAB_1000_5bda:
1000:5bda  8a46ea           MOV AL,byte ptr [BP + -0x16]
1000:5bdd  c45e06           LES BX,[BP + 0x6]
1000:5be0  26c41f           LES BX,ES:[BX]
1000:5be3  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:5be7  c45e06           LES BX,[BP + 0x6]
1000:5bea  26c45804         LES BX,ES:[BX + SI + 0x4]
1000:5bee  26c45f16         LES BX,ES:[BX + 0x16]
1000:5bf2  268807           MOV byte ptr ES:[BX],AL
1000:5bf5  c45e06           LES BX,[BP + 0x6]
1000:5bf8  26c45804         LES BX,ES:[BX + SI + 0x4]
1000:5bfc  268b7716         MOV SI,word ptr ES:[BX + 0x16]
1000:5c00  26ff4716         INC word ptr ES:[BX + 0x16]
1000:5c04  268e4718         MOV ES,word ptr ES:[BX + 0x18]
1000:5c08  268a04           MOV AL,byte ptr ES:[SI]
1000:5c0b  2ae4             SUB AH,AH
LAB_1000_5c0d:
1000:5c0d  3dffff           CMP AX,0xffff
1000:5c10  7403             JZ 0x1000:5c15
1000:5c12  e963ff           JMP 0x1000:5b78
LAB_1000_5c15:
1000:5c15  c45e06           LES BX,[BP + 0x6]
1000:5c18  26c41f           LES BX,ES:[BX]
1000:5c1b  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:5c1f  c45e06           LES BX,[BP + 0x6]
1000:5c22  2680480806       OR byte ptr ES:[BX + SI + 0x8],0x6
1000:5c27  e94eff           JMP 0x1000:5b78
LAB_1000_5c2a:
1000:5c2a  837efc00         CMP word ptr [BP + -0x4],0x0
1000:5c2e  7440             JZ 0x1000:5c70
1000:5c30  ff7610           PUSH word ptr [BP + 0x10]
1000:5c33  ff760e           PUSH word ptr [BP + 0xe]
1000:5c36  ff76fc           PUSH word ptr [BP + -0x4]
1000:5c39  c45e06           LES BX,[BP + 0x6]
1000:5c3c  26c41f           LES BX,ES:[BX]
1000:5c3f  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:5c43  c45e06           LES BX,[BP + 0x6]
1000:5c46  26ff7006         PUSH word ptr ES:[BX + SI + 0x6]
1000:5c4a  26ff7004         PUSH word ptr ES:[BX + SI + 0x4]
1000:5c4e  26c45804         LES BX,ES:[BX + SI + 0x4]
1000:5c52  26c41f           LES BX,ES:[BX]
1000:5c55  26ff5f14         CALLF [BX + 0x14]
1000:5c59  3b46fc           CMP AX,word ptr [BP + -0x4]
1000:5c5c  7412             JZ 0x1000:5c70
1000:5c5e  c45e06           LES BX,[BP + 0x6]
1000:5c61  26c41f           LES BX,ES:[BX]
1000:5c64  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:5c68  c45e06           LES BX,[BP + 0x6]
1000:5c6b  2680480806       OR byte ptr ES:[BX + SI + 0x8],0x6
LAB_1000_5c70:
1000:5c70  c45e06           LES BX,[BP + 0x6]
1000:5c73  26c41f           LES BX,ES:[BX]
1000:5c76  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:5c7a  c45e06           LES BX,[BP + 0x6]
1000:5c7d  26f6401808       TEST byte ptr ES:[BX + SI + 0x18],0x8
1000:5c82  7503             JNZ 0x1000:5c87
1000:5c84  e9b100           JMP 0x1000:5d38
LAB_1000_5c87:
1000:5c87  8b46f8           MOV AX,word ptr [BP + -0x8]
1000:5c8a  8b56fa           MOV DX,word ptr [BP + -0x6]
1000:5c8d  836ef801         SUB word ptr [BP + -0x8],0x1
1000:5c91  835efa00         SBB word ptr [BP + -0x6],0x0
1000:5c95  0bd2             OR DX,DX
1000:5c97  7d03             JGE 0x1000:5c9c
1000:5c99  e99c00           JMP 0x1000:5d38
LAB_1000_5c9c:
1000:5c9c  7f07             JG 0x1000:5ca5
1000:5c9e  0bc0             OR AX,AX
1000:5ca0  7503             JNZ 0x1000:5ca5
1000:5ca2  e99300           JMP 0x1000:5d38
LAB_1000_5ca5:
1000:5ca5  c45e06           LES BX,[BP + 0x6]
1000:5ca8  26c41f           LES BX,ES:[BX]
1000:5cab  268b5f02         MOV BX,word ptr ES:[BX + 0x2]
1000:5caf  035e06           ADD BX,word ptr [BP + 0x6]
1000:5cb2  8e4608           MOV ES,word ptr [BP + 0x8]
1000:5cb5  268a4720         MOV AL,byte ptr ES:[BX + 0x20]
1000:5cb9  2ae4             SUB AH,AH
1000:5cbb  8946f0           MOV word ptr [BP + -0x10],AX
1000:5cbe  8cc0             MOV AX,ES
1000:5cc0  26c47704         LES SI,ES:[BX + 0x4]
1000:5cc4  268b4c1a         MOV CX,word ptr ES:[SI + 0x1a]
1000:5cc8  26394c16         CMP word ptr ES:[SI + 0x16],CX
1000:5ccc  721a             JC 0x1000:5ce8
1000:5cce  ff76f0           PUSH word ptr [BP + -0x10]
1000:5cd1  8ec0             MOV ES,AX
1000:5cd3  26ff7706         PUSH word ptr ES:[BX + 0x6]
1000:5cd7  26ff7704         PUSH word ptr ES:[BX + 0x4]
1000:5cdb  26c45f04         LES BX,ES:[BX + 0x4]
1000:5cdf  26c41f           LES BX,ES:[BX]
1000:5ce2  26ff5f1c         CALLF [BX + 0x1c]
1000:5ce6  eb33             JMP 0x1000:5d1b
LAB_1000_5ce8:
1000:5ce8  8a46f0           MOV AL,byte ptr [BP + -0x10]
1000:5ceb  c45e06           LES BX,[BP + 0x6]
1000:5cee  26c41f           LES BX,ES:[BX]
1000:5cf1  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:5cf5  c45e06           LES BX,[BP + 0x6]
1000:5cf8  26c45804         LES BX,ES:[BX + SI + 0x4]
1000:5cfc  26c45f16         LES BX,ES:[BX + 0x16]
1000:5d00  268807           MOV byte ptr ES:[BX],AL
1000:5d03  c45e06           LES BX,[BP + 0x6]
1000:5d06  26c45804         LES BX,ES:[BX + SI + 0x4]
1000:5d0a  268b7716         MOV SI,word ptr ES:[BX + 0x16]
1000:5d0e  26ff4716         INC word ptr ES:[BX + 0x16]
1000:5d12  268e4718         MOV ES,word ptr ES:[BX + 0x18]
1000:5d16  268a04           MOV AL,byte ptr ES:[SI]
1000:5d19  2ae4             SUB AH,AH
LAB_1000_5d1b:
1000:5d1b  3dffff           CMP AX,0xffff
1000:5d1e  7403             JZ 0x1000:5d23
1000:5d20  e964ff           JMP 0x1000:5c87
LAB_1000_5d23:
1000:5d23  c45e06           LES BX,[BP + 0x6]
1000:5d26  26c41f           LES BX,ES:[BX]
1000:5d29  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:5d2d  c45e06           LES BX,[BP + 0x6]
1000:5d30  2680480806       OR byte ptr ES:[BX + SI + 0x8],0x6
1000:5d35  e94fff           JMP 0x1000:5c87
LAB_1000_5d38:
1000:5d38  ff760c           PUSH word ptr [BP + 0xc]
1000:5d3b  ff760a           PUSH word ptr [BP + 0xa]
1000:5d3e  ff76fe           PUSH word ptr [BP + -0x2]
1000:5d41  c45e06           LES BX,[BP + 0x6]
1000:5d44  26c41f           LES BX,ES:[BX]
1000:5d47  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:5d4b  c45e06           LES BX,[BP + 0x6]
1000:5d4e  26ff7006         PUSH word ptr ES:[BX + SI + 0x6]
1000:5d52  26ff7004         PUSH word ptr ES:[BX + SI + 0x4]
1000:5d56  26c45804         LES BX,ES:[BX + SI + 0x4]
1000:5d5a  26c41f           LES BX,ES:[BX]
1000:5d5d  26ff5f14         CALLF [BX + 0x14]
1000:5d61  3b46fe           CMP AX,word ptr [BP + -0x2]
1000:5d64  7412             JZ 0x1000:5d78
1000:5d66  c45e06           LES BX,[BP + 0x6]
1000:5d69  26c41f           LES BX,ES:[BX]
1000:5d6c  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:5d70  c45e06           LES BX,[BP + 0x6]
1000:5d73  2680480806       OR byte ptr ES:[BX + SI + 0x8],0x6
LAB_1000_5d78:
1000:5d78  c45e06           LES BX,[BP + 0x6]
1000:5d7b  26c41f           LES BX,ES:[BX]
1000:5d7e  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:5d82  c45e06           LES BX,[BP + 0x6]
1000:5d85  26f6401802       TEST byte ptr ES:[BX + SI + 0x18],0x2
1000:5d8a  7503             JNZ 0x1000:5d8f
1000:5d8c  e9b100           JMP 0x1000:5e40
LAB_1000_5d8f:
1000:5d8f  8b46f8           MOV AX,word ptr [BP + -0x8]
1000:5d92  8b56fa           MOV DX,word ptr [BP + -0x6]
1000:5d95  836ef801         SUB word ptr [BP + -0x8],0x1
1000:5d99  835efa00         SBB word ptr [BP + -0x6],0x0
1000:5d9d  0bd2             OR DX,DX
1000:5d9f  7d03             JGE 0x1000:5da4
1000:5da1  e99c00           JMP 0x1000:5e40
LAB_1000_5da4:
1000:5da4  7f07             JG 0x1000:5dad
1000:5da6  0bc0             OR AX,AX
1000:5da8  7503             JNZ 0x1000:5dad
1000:5daa  e99300           JMP 0x1000:5e40
LAB_1000_5dad:
1000:5dad  c45e06           LES BX,[BP + 0x6]
1000:5db0  26c41f           LES BX,ES:[BX]
1000:5db3  268b5f02         MOV BX,word ptr ES:[BX + 0x2]
1000:5db7  035e06           ADD BX,word ptr [BP + 0x6]
1000:5dba  8e4608           MOV ES,word ptr [BP + 0x8]
1000:5dbd  268a4720         MOV AL,byte ptr ES:[BX + 0x20]
1000:5dc1  2ae4             SUB AH,AH
1000:5dc3  8946f0           MOV word ptr [BP + -0x10],AX
1000:5dc6  8cc0             MOV AX,ES
1000:5dc8  26c47704         LES SI,ES:[BX + 0x4]
1000:5dcc  268b4c1a         MOV CX,word ptr ES:[SI + 0x1a]
1000:5dd0  26394c16         CMP word ptr ES:[SI + 0x16],CX
1000:5dd4  721a             JC 0x1000:5df0
1000:5dd6  ff76f0           PUSH word ptr [BP + -0x10]
1000:5dd9  8ec0             MOV ES,AX
1000:5ddb  26ff7706         PUSH word ptr ES:[BX + 0x6]
1000:5ddf  26ff7704         PUSH word ptr ES:[BX + 0x4]
1000:5de3  26c45f04         LES BX,ES:[BX + 0x4]
1000:5de7  26c41f           LES BX,ES:[BX]
1000:5dea  26ff5f1c         CALLF [BX + 0x1c]
1000:5dee  eb33             JMP 0x1000:5e23
LAB_1000_5df0:
1000:5df0  8a46f0           MOV AL,byte ptr [BP + -0x10]
1000:5df3  c45e06           LES BX,[BP + 0x6]
1000:5df6  26c41f           LES BX,ES:[BX]
1000:5df9  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:5dfd  c45e06           LES BX,[BP + 0x6]
1000:5e00  26c45804         LES BX,ES:[BX + SI + 0x4]
1000:5e04  26c45f16         LES BX,ES:[BX + 0x16]
1000:5e08  268807           MOV byte ptr ES:[BX],AL
1000:5e0b  c45e06           LES BX,[BP + 0x6]
1000:5e0e  26c45804         LES BX,ES:[BX + SI + 0x4]
1000:5e12  268b7716         MOV SI,word ptr ES:[BX + 0x16]
1000:5e16  26ff4716         INC word ptr ES:[BX + 0x16]
1000:5e1a  268e4718         MOV ES,word ptr ES:[BX + 0x18]
1000:5e1e  268a04           MOV AL,byte ptr ES:[SI]
1000:5e21  2ae4             SUB AH,AH
LAB_1000_5e23:
1000:5e23  3dffff           CMP AX,0xffff
1000:5e26  7403             JZ 0x1000:5e2b
1000:5e28  e964ff           JMP 0x1000:5d8f
LAB_1000_5e2b:
1000:5e2b  c45e06           LES BX,[BP + 0x6]
1000:5e2e  26c41f           LES BX,ES:[BX]
1000:5e31  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1000:5e35  c45e06           LES BX,[BP + 0x6]
1000:5e38  2680480806       OR byte ptr ES:[BX + SI + 0x8],0x6
1000:5e3d  e94fff           JMP 0x1000:5d8f
LAB_1000_5e40:
1000:5e40  8b4606           MOV AX,word ptr [BP + 0x6]
1000:5e43  8b5608           MOV DX,word ptr [BP + 0x8]
1000:5e46  5e               POP SI
1000:5e47  8be5             MOV SP,BP
1000:5e49  5d               POP BP
1000:5e4a  ca0c00           RETF 0xc

; ==== lib_ios_1000_5e4e ====
1000:5e4e  55               PUSH BP
1000:5e4f  8bec             MOV BP,SP
1000:5e51  83ec16           SUB SP,0x16
1000:5e54  c45e06           LES BX,[BP + 0x6]
1000:5e57  26837f2aff       CMP word ptr ES:[BX + 0x2a],-0x1
1000:5e5c  7406             JZ 0x1000:5e64
1000:5e5e  33c0             XOR AX,AX
1000:5e60  99               CWD
1000:5e61  eb70             JMP 0x1000:5ed3
LAB_1000_5e64:
1000:5e64  8b460a           MOV AX,word ptr [BP + 0xa]
1000:5e67  2689472a         MOV word ptr ES:[BX + 0x2a],AX
1000:5e6b  40               INC AX
1000:5e6c  745f             JZ 0x1000:5ecd
1000:5e6e  26837f0601       CMP word ptr ES:[BX + 0x6],0x1
1000:5e73  1bc0             SBB AX,AX
1000:5e75  f7d8             NEG AX
1000:5e77  8bc8             MOV CX,AX
1000:5e79  0bc8             OR CX,AX
1000:5e7b  7450             JZ 0x1000:5ecd
1000:5e7d  268b4710         MOV AX,word ptr ES:[BX + 0x10]
1000:5e81  260b470e         OR AX,word ptr ES:[BX + 0xe]
1000:5e85  7505             JNZ 0x1000:5e8c
1000:5e87  b80100           MOV AX,0x1
1000:5e8a  eb02             JMP 0x1000:5e8e
LAB_1000_5e8c:
1000:5e8c  33c0             XOR AX,AX
LAB_1000_5e8e:
1000:5e8e  8bc8             MOV CX,AX
1000:5e90  0bc8             OR CX,AX
1000:5e92  7439             JZ 0x1000:5ecd
1000:5e94  b80002           MOV AX,0x200
1000:5e97  50               PUSH AX
1000:5e98  9a76830010       CALLF 0x1000:8376
1000:5e9d  83c402           ADD SP,0x2
1000:5ea0  8956f0           MOV word ptr [BP + -0x10],DX
1000:5ea3  0bd0             OR DX,AX
1000:5ea5  750b             JNZ 0x1000:5eb2
1000:5ea7  c45e06           LES BX,[BP + 0x6]
1000:5eaa  26c747060100     MOV word ptr ES:[BX + 0x6],0x1
1000:5eb0  eb1b             JMP 0x1000:5ecd
LAB_1000_5eb2:
1000:5eb2  ff76f0           PUSH word ptr [BP + -0x10]
1000:5eb5  50               PUSH AX
1000:5eb6  8b56f0           MOV DX,word ptr [BP + -0x10]
1000:5eb9  80c402           ADD AH,0x2
1000:5ebc  52               PUSH DX
1000:5ebd  50               PUSH AX
1000:5ebe  b80100           MOV AX,0x1
1000:5ec1  50               PUSH AX
1000:5ec2  ff7608           PUSH word ptr [BP + 0x8]
1000:5ec5  ff7606           PUSH word ptr [BP + 0x6]
1000:5ec8  9a9e4c0010       CALLF 0x1000:4c9e
LAB_1000_5ecd:
1000:5ecd  8b4606           MOV AX,word ptr [BP + 0x6]
1000:5ed0  8b5608           MOV DX,word ptr [BP + 0x8]
LAB_1000_5ed3:
1000:5ed3  8be5             MOV SP,BP
1000:5ed5  5d               POP BP
1000:5ed6  ca0600           RETF 0x6

; ==== filebuf_open ====
1000:5eda  55               PUSH BP
1000:5edb  8bec             MOV BP,SP
1000:5edd  83ec1a           SUB SP,0x1a
1000:5ee0  c45e06           LES BX,[BP + 0x6]
1000:5ee3  26837f2aff       CMP word ptr ES:[BX + 0x2a],-0x1
1000:5ee8  7406             JZ 0x1000:5ef0
LAB_1000_5eea:
1000:5eea  33c0             XOR AX,AX
1000:5eec  99               CWD
1000:5eed  e99801           JMP 0x1000:6088
LAB_1000_5ef0:
1000:5ef0  8a460c           MOV AL,byte ptr [BP + 0xc]
1000:5ef3  258000           AND AX,0x80
1000:5ef6  3d0100           CMP AX,0x1
1000:5ef9  1bc0             SBB AX,AX
1000:5efb  2500c0           AND AX,0xc000
1000:5efe  80c480           ADD AH,0x80
1000:5f01  8946fe           MOV word ptr [BP + -0x2],AX
1000:5f04  f6460c20         TEST byte ptr [BP + 0xc],0x20
1000:5f08  7506             JNZ 0x1000:5f10
1000:5f0a  80cc01           OR AH,0x1
1000:5f0d  8946fe           MOV word ptr [BP + -0x2],AX
LAB_1000_5f10:
1000:5f10  f6460c40         TEST byte ptr [BP + 0xc],0x40
1000:5f14  7404             JZ 0x1000:5f1a
1000:5f16  804eff04         OR byte ptr [BP + -0x1],0x4
LAB_1000_5f1a:
1000:5f1a  f6460c08         TEST byte ptr [BP + 0xc],0x8
1000:5f1e  7408             JZ 0x1000:5f28
1000:5f20  804e0c02         OR byte ptr [BP + 0xc],0x2
1000:5f24  804efe08         OR byte ptr [BP + -0x2],0x8
LAB_1000_5f28:
1000:5f28  f6460c10         TEST byte ptr [BP + 0xc],0x10
1000:5f2c  7408             JZ 0x1000:5f36
1000:5f2e  804e0c02         OR byte ptr [BP + 0xc],0x2
1000:5f32  804eff02         OR byte ptr [BP + -0x1],0x2
LAB_1000_5f36:
1000:5f36  f6460c02         TEST byte ptr [BP + 0xc],0x2
1000:5f3a  7420             JZ 0x1000:5f5c
1000:5f3c  f6460c01         TEST byte ptr [BP + 0xc],0x1
1000:5f40  7406             JZ 0x1000:5f48
1000:5f42  804efe02         OR byte ptr [BP + -0x2],0x2
1000:5f46  eb04             JMP 0x1000:5f4c
LAB_1000_5f48:
1000:5f48  804efe01         OR byte ptr [BP + -0x2],0x1
LAB_1000_5f4c:
1000:5f4c  f6460c0d         TEST byte ptr [BP + 0xc],0xd
1000:5f50  7510             JNZ 0x1000:5f62
1000:5f52  804e0c10         OR byte ptr [BP + 0xc],0x10
1000:5f56  804eff02         OR byte ptr [BP + -0x1],0x2
1000:5f5a  eb06             JMP 0x1000:5f62
LAB_1000_5f5c:
1000:5f5c  f6460c01         TEST byte ptr [BP + 0xc],0x1
1000:5f60  7488             JZ 0x1000:5eea
LAB_1000_5f62:
1000:5f62  803e0c0c01       CMP byte ptr [0xc0c],0x1
1000:5f67  7505             JNZ 0x1000:5f6e
1000:5f69  b84000           MOV AX,0x40
1000:5f6c  eb02             JMP 0x1000:5f70
LAB_1000_5f6e:
1000:5f6e  33c0             XOR AX,AX
LAB_1000_5f70:
1000:5f70  8946fc           MOV word ptr [BP + -0x4],AX
1000:5f73  a1dc0b           MOV AX,[0xbdc]
1000:5f76  0b06da0b         OR AX,word ptr [0xbda]
1000:5f7a  0b06d80b         OR AX,word ptr [0xbd8]
1000:5f7e  0b06d60b         OR AX,word ptr [0xbd6]
1000:5f82  21460a           AND word ptr [BP + 0xa],AX
1000:5f85  7424             JZ 0x1000:5fab
1000:5f87  8b460a           MOV AX,word ptr [BP + 0xa]
1000:5f8a  2d0006           SUB AX,0x600
1000:5f8d  7417             JZ 0x1000:5fa6
1000:5f8f  2d0002           SUB AX,0x200
1000:5f92  743c             JZ 0x1000:5fd0
1000:5f94  2d0002           SUB AX,0x200
1000:5f97  743f             JZ 0x1000:5fd8
1000:5f99  2d0002           SUB AX,0x200
1000:5f9c  7442             JZ 0x1000:5fe0
1000:5f9e  2d0002           SUB AX,0x200
1000:5fa1  7445             JZ 0x1000:5fe8
1000:5fa3  eb06             JMP 0x1000:5fab
LAB_1000_5fa6:
1000:5fa6  c746fc0000       MOV word ptr [BP + -0x4],0x0
LAB_1000_5fab:
1000:5fab  b88001           MOV AX,0x180
1000:5fae  50               PUSH AX
1000:5faf  ff76fc           PUSH word ptr [BP + -0x4]
1000:5fb2  ff76fe           PUSH word ptr [BP + -0x2]
1000:5fb5  ff7610           PUSH word ptr [BP + 0x10]
1000:5fb8  ff760e           PUSH word ptr [BP + 0xe]
1000:5fbb  9a4c630010       CALLF 0x1000:634c
1000:5fc0  83c40a           ADD SP,0xa
1000:5fc3  c45e06           LES BX,[BP + 0x6]
1000:5fc6  2689472a         MOV word ptr ES:[BX + 0x2a],AX
1000:5fca  40               INC AX
1000:5fcb  7523             JNZ 0x1000:5ff0
1000:5fcd  e91aff           JMP 0x1000:5eea
LAB_1000_5fd0:
1000:5fd0  c746fc1000       MOV word ptr [BP + -0x4],0x10
1000:5fd5  ebd4             JMP 0x1000:5fab
LAB_1000_5fd8:
1000:5fd8  c746fc2000       MOV word ptr [BP + -0x4],0x20
1000:5fdd  ebcc             JMP 0x1000:5fab
LAB_1000_5fe0:
1000:5fe0  c746fc3000       MOV word ptr [BP + -0x4],0x30
1000:5fe5  ebc4             JMP 0x1000:5fab
LAB_1000_5fe8:
1000:5fe8  c746fc4000       MOV word ptr [BP + -0x4],0x40
1000:5fed  ebbc             JMP 0x1000:5fab
LAB_1000_5ff0:
1000:5ff0  26c7472c0100     MOV word ptr ES:[BX + 0x2c],0x1
1000:5ff6  26837f0600       CMP word ptr ES:[BX + 0x6],0x0
1000:5ffb  7550             JNZ 0x1000:604d
1000:5ffd  268b4710         MOV AX,word ptr ES:[BX + 0x10]
1000:6001  260b470e         OR AX,word ptr ES:[BX + 0xe]
1000:6005  7505             JNZ 0x1000:600c
1000:6007  b80100           MOV AX,0x1
1000:600a  eb02             JMP 0x1000:600e
LAB_1000_600c:
1000:600c  33c0             XOR AX,AX
LAB_1000_600e:
1000:600e  8bc8             MOV CX,AX
1000:6010  0bc8             OR CX,AX
1000:6012  7439             JZ 0x1000:604d
1000:6014  b80002           MOV AX,0x200
1000:6017  50               PUSH AX
1000:6018  9a76830010       CALLF 0x1000:8376
1000:601d  83c402           ADD SP,0x2
1000:6020  8956ee           MOV word ptr [BP + -0x12],DX
1000:6023  0bd0             OR DX,AX
1000:6025  750b             JNZ 0x1000:6032
1000:6027  c45e06           LES BX,[BP + 0x6]
1000:602a  26c747060100     MOV word ptr ES:[BX + 0x6],0x1
1000:6030  eb1b             JMP 0x1000:604d
LAB_1000_6032:
1000:6032  ff76ee           PUSH word ptr [BP + -0x12]
1000:6035  50               PUSH AX
1000:6036  8b56ee           MOV DX,word ptr [BP + -0x12]
1000:6039  80c402           ADD AH,0x2
1000:603c  52               PUSH DX
1000:603d  50               PUSH AX
1000:603e  b80100           MOV AX,0x1
1000:6041  50               PUSH AX
1000:6042  ff7608           PUSH word ptr [BP + 0x8]
1000:6045  ff7606           PUSH word ptr [BP + 0x6]
1000:6048  9a9e4c0010       CALLF 0x1000:4c9e
LAB_1000_604d:
1000:604d  f6460c04         TEST byte ptr [BP + 0xc],0x4
1000:6051  742f             JZ 0x1000:6082
1000:6053  2bc0             SUB AX,AX
1000:6055  50               PUSH AX
1000:6056  50               PUSH AX
1000:6057  b80200           MOV AX,0x2
1000:605a  50               PUSH AX
1000:605b  ff760c           PUSH word ptr [BP + 0xc]
1000:605e  c45e06           LES BX,[BP + 0x6]
1000:6061  06               PUSH ES
1000:6062  53               PUSH BX
1000:6063  26c41f           LES BX,ES:[BX]
1000:6066  26ff5f0c         CALLF [BX + 0xc]
1000:606a  3dffff           CMP AX,0xffff
1000:606d  7513             JNZ 0x1000:6082
1000:606f  3bd0             CMP DX,AX
1000:6071  750f             JNZ 0x1000:6082
1000:6073  ff7608           PUSH word ptr [BP + 0x8]
1000:6076  ff7606           PUSH word ptr [BP + 0x6]
1000:6079  9a9a1b0010       CALLF 0x1000:1b9a
1000:607e  e969fe           JMP 0x1000:5eea
LAB_1000_6082:
1000:6082  8b4606           MOV AX,word ptr [BP + 0x6]
1000:6085  8b5608           MOV DX,word ptr [BP + 0x8]
LAB_1000_6088:
1000:6088  8be5             MOV SP,BP
1000:608a  5d               POP BP
1000:608b  ca0c00           RETF 0xc

; ==== lib_crt_1000_608e ====
1000:608e  55               PUSH BP
1000:608f  8bec             MOV BP,SP
1000:6091  83ec04           SUB SP,0x4
1000:6094  a1de0b           MOV AX,[0xbde]
1000:6097  39460a           CMP word ptr [BP + 0xa],AX
1000:609a  7420             JZ 0x1000:60bc
1000:609c  a1e00b           MOV AX,[0xbe0]
1000:609f  39460a           CMP word ptr [BP + 0xa],AX
1000:60a2  7406             JZ 0x1000:60aa
1000:60a4  b80100           MOV AX,0x1
1000:60a7  eb03             JMP 0x1000:60ac
LAB_1000_60aa:
1000:60aa  33c0             XOR AX,AX
LAB_1000_60ac:
1000:60ac  8946fe           MOV word ptr [BP + -0x2],AX
1000:60af  8946fc           MOV word ptr [BP + -0x4],AX
1000:60b2  0bc0             OR AX,AX
1000:60b4  7406             JZ 0x1000:60bc
LAB_1000_60b6:
1000:60b6  b8ffff           MOV AX,0xffff
1000:60b9  eb38             JMP 0x1000:60f3
LAB_1000_60bc:
1000:60bc  c45e06           LES BX,[BP + 0x6]
1000:60bf  26837f2aff       CMP word ptr ES:[BX + 0x2a],-0x1
1000:60c4  74f0             JZ 0x1000:60b6
1000:60c6  06               PUSH ES
1000:60c7  53               PUSH BX
1000:60c8  26c41f           LES BX,ES:[BX]
1000:60cb  26ff5f04         CALLF [BX + 0x4]
1000:60cf  40               INC AX
1000:60d0  7506             JNZ 0x1000:60d8
1000:60d2  b80100           MOV AX,0x1
1000:60d5  eb03             JMP 0x1000:60da
LAB_1000_60d8:
1000:60d8  33c0             XOR AX,AX
LAB_1000_60da:
1000:60da  8946fe           MOV word ptr [BP + -0x2],AX
1000:60dd  8946fc           MOV word ptr [BP + -0x4],AX
1000:60e0  0bc0             OR AX,AX
1000:60e2  75d2             JNZ 0x1000:60b6
1000:60e4  ff760a           PUSH word ptr [BP + 0xa]
1000:60e7  c45e06           LES BX,[BP + 0x6]
1000:60ea  26ff772a         PUSH word ptr ES:[BX + 0x2a]
1000:60ee  9af6660010       CALLF 0x1000:66f6
LAB_1000_60f3:
1000:60f3  8be5             MOV SP,BP
1000:60f5  5d               POP BP
1000:60f6  ca0600           RETF 0x6

; ==== lib_crt_1000_60fa ====
1000:60fa  55               PUSH BP
1000:60fb  8bec             MOV BP,SP
1000:60fd  5d               POP BP
1000:60fe  c3               RET

; ==== crt_FatalThunk ====
1000:60ff  b81400           MOV AX,0x14
1000:6102  e9abcc           JMP 0x1000:2db0

; ==== lib_crt_1000_6106 ====
1000:6106  b80200           MOV AX,0x2
1000:6109  e9a4cc           JMP 0x1000:2db0

; ==== lib_crt_1000_612c ====
1000:612c  5b               POP BX
1000:612d  5a               POP DX
1000:612e  40               INC AX
1000:612f  24fe             AND AL,0xfe
1000:6131  2bc4             SUB AX,SP
1000:6133  7319             JNC 0x1000:614e
1000:6135  f7d8             NEG AX
1000:6137  3639060a00       CMP word ptr SS:[0xa],AX
1000:613c  7710             JA 0x1000:614e
1000:613e  3639060c00       CMP word ptr SS:[0xc],AX
1000:6143  7604             JBE 0x1000:6149
1000:6145  36a30c00         MOV SS:[0xc],AX
LAB_1000_6149:
1000:6149  8be0             MOV SP,AX
1000:614b  52               PUSH DX
1000:614c  53               PUSH BX
1000:614d  cb               RETF
LAB_1000_614e:
1000:614e  9a94610010       CALLF 0x1000:6194
1000:6153  8ed8             MOV DS,AX
1000:6155  8b16e60d         MOV DX,word ptr [0xde6]
1000:6159  42               INC DX
1000:615a  7404             JZ 0x1000:6160
1000:615c  ff2ee60d         JMPF [0xde6]
LAB_1000_6160:
1000:6160  b80000           MOV AX,0x0
1000:6163  e94acc           JMP 0x1000:2db0

; ==== FUN_1000_6166 ====
1000:6166  55               PUSH BP
1000:6167  8bec             MOV BP,SP
1000:6169  53               PUSH BX
1000:616a  06               PUSH ES
1000:616b  51               PUSH CX
1000:616c  b90010           MOV CX,0x1000
1000:616f  870e9e0e         XCHG word ptr [0xe9e],CX
1000:6173  51               PUSH CX
1000:6174  50               PUSH AX
1000:6175  9ad4990010       CALLF 0x1000:99d4
1000:617a  5b               POP BX
1000:617b  8f069e0e         POP word ptr [0xe9e]
1000:617f  59               POP CX
1000:6180  8bda             MOV BX,DX
1000:6182  0bd8             OR BX,AX
1000:6184  7404             JZ 0x1000:618a
1000:6186  07               POP ES
1000:6187  5b               POP BX
1000:6188  eb05             JMP 0x1000:618f
LAB_1000_618a:
1000:618a  8bc1             MOV AX,CX
1000:618c  e921cc           JMP 0x1000:2db0
LAB_1000_618f:
1000:618f  8be5             MOV SP,BP
1000:6191  5d               POP BP
1000:6192  c3               RET

; ==== lib_crt_1000_6194 ====
1000:6194  2e803eec6eb8     CMP byte ptr CS:[0x6eec],0xb8
1000:619a  7403             JZ 0x1000:619f
1000:619c  8cd0             MOV AX,SS
1000:619e  cb               RETF
LAB_1000_619f:
1000:619f  2ea1ed6e         MOV AX,CS:[0x6eed]
1000:61a3  cb               RETF

; ==== lib_crt_1000_61a4 ====
1000:61a4  55               PUSH BP
1000:61a5  8bec             MOV BP,SP
1000:61a7  56               PUSH SI
1000:61a8  8b7604           MOV SI,word ptr [BP + 0x4]
1000:61ab  b80002           MOV AX,0x200
1000:61ae  50               PUSH AX
1000:61af  9ad4990010       CALLF 0x1000:99d4
1000:61b4  59               POP CX
1000:61b5  8bde             MOV BX,SI
1000:61b7  81eb0c0f         SUB BX,0xf0c
1000:61bb  81c3fc0f         ADD BX,0xffc
1000:61bf  0bd2             OR DX,DX
1000:61c1  740b             JZ 0x1000:61ce
1000:61c3  804c0a08         OR byte ptr [SI + 0xa],0x8
1000:61c7  c747020002       MOV word ptr [BX + 0x2],0x200
1000:61cc  eb0e             JMP 0x1000:61dc
LAB_1000_61ce:
1000:61ce  804c0a04         OR byte ptr [SI + 0xa],0x4
1000:61d2  c747020100       MOV word ptr [BX + 0x2],0x1
1000:61d7  8cda             MOV DX,DS
1000:61d9  8d4701           LEA AX,[BX + 0x1]
LAB_1000_61dc:
1000:61dc  895402           MOV word ptr [SI + 0x2],DX
1000:61df  8904             MOV word ptr [SI],AX
1000:61e1  895408           MOV word ptr [SI + 0x8],DX
1000:61e4  894406           MOV word ptr [SI + 0x6],AX
1000:61e7  c744040000       MOV word ptr [SI + 0x4],0x0
1000:61ec  5e               POP SI
1000:61ed  5d               POP BP
1000:61ee  c3               RET

; ==== lib_crt_1000_61f0 ====
1000:61f0  45               INC BP
1000:61f1  55               PUSH BP
1000:61f2  8bec             MOV BP,SP
1000:61f4  1e               PUSH DS
1000:61f5  56               PUSH SI
1000:61f6  8b4608           MOV AX,word ptr [BP + 0x8]
1000:61f9  0b4606           OR AX,word ptr [BP + 0x6]
1000:61fc  7508             JNZ 0x1000:6206
1000:61fe  33c0             XOR AX,AX
1000:6200  50               PUSH AX
1000:6201  e8dc00           CALL 0x1000:62e0
1000:6204  eb3e             JMP 0x1000:6244
LAB_1000_6206:
1000:6206  ff7608           PUSH word ptr [BP + 0x8]
1000:6209  ff7606           PUSH word ptr [BP + 0x6]
1000:620c  e83d00           CALL 0x1000:624c
1000:620f  83c404           ADD SP,0x4
1000:6212  0bc0             OR AX,AX
1000:6214  7406             JZ 0x1000:621c
1000:6216  b8ffff           MOV AX,0xffff
1000:6219  eb29             JMP 0x1000:6244
LAB_1000_621c:
1000:621c  8b7606           MOV SI,word ptr [BP + 0x6]
1000:621f  81ee0c0f         SUB SI,0xf0c
1000:6223  81c6fc0f         ADD SI,0xffc
1000:6227  f60440           TEST byte ptr [SI],0x40
1000:622a  7418             JZ 0x1000:6244
1000:622c  c45e06           LES BX,[BP + 0x6]
1000:622f  2ae4             SUB AH,AH
1000:6231  268a470b         MOV AL,byte ptr ES:[BX + 0xb]
1000:6235  50               PUSH AX
1000:6236  9a30710010       CALLF 0x1000:7130
1000:623b  83c402           ADD SP,0x2
1000:623e  3d0100           CMP AX,0x1
1000:6241  f5               CMC
1000:6242  1bc0             SBB AX,AX
LAB_1000_6244:
1000:6244  5e               POP SI
1000:6245  8d66fe           LEA SP,[BP + -0x2]
1000:6248  1f               POP DS
1000:6249  5d               POP BP
1000:624a  4d               DEC BP
1000:624b  cb               RETF

; ==== lib_crt_1000_624c ====
1000:624c  55               PUSH BP
1000:624d  8bec             MOV BP,SP
1000:624f  83ec02           SUB SP,0x2
1000:6252  57               PUSH DI
1000:6253  56               PUSH SI
1000:6254  33ff             XOR DI,DI
1000:6256  8b4604           MOV AX,word ptr [BP + 0x4]
1000:6259  8bd8             MOV BX,AX
1000:625b  8bf0             MOV SI,AX
1000:625d  8a4f0a           MOV CL,byte ptr [BX + 0xa]
1000:6260  8bd1             MOV DX,CX
1000:6262  80e103           AND CL,0x3
1000:6265  80f902           CMP CL,0x2
1000:6268  7549             JNZ 0x1000:62b3
1000:626a  f6c208           TEST DL,0x8
1000:626d  750b             JNZ 0x1000:627a
1000:626f  81eb0c0f         SUB BX,0xf0c
1000:6273  f687fc0f01       TEST byte ptr [BX + 0xffc],0x1
1000:6278  7439             JZ 0x1000:62b3
LAB_1000_627a:
1000:627a  8b04             MOV AX,word ptr [SI]
1000:627c  2b4406           SUB AX,word ptr [SI + 0x6]
1000:627f  8946fe           MOV word ptr [BP + -0x2],AX
1000:6282  0bc0             OR AX,AX
1000:6284  7e2d             JLE 0x1000:62b3
1000:6286  50               PUSH AX
1000:6287  ff7408           PUSH word ptr [SI + 0x8]
1000:628a  ff7406           PUSH word ptr [SI + 0x6]
1000:628d  8a440b           MOV AL,byte ptr [SI + 0xb]
1000:6290  2ae4             SUB AH,AH
1000:6292  50               PUSH AX
1000:6293  9a74360010       CALLF 0x1000:3674
1000:6298  83c408           ADD SP,0x8
1000:629b  3b46fe           CMP AX,word ptr [BP + -0x2]
1000:629e  750c             JNZ 0x1000:62ac
1000:62a0  f6440a80         TEST byte ptr [SI + 0xa],0x80
1000:62a4  740d             JZ 0x1000:62b3
1000:62a6  80640afd         AND byte ptr [SI + 0xa],0xfd
1000:62aa  eb07             JMP 0x1000:62b3
LAB_1000_62ac:
1000:62ac  804c0a20         OR byte ptr [SI + 0xa],0x20
1000:62b0  bfffff           MOV DI,0xffff
LAB_1000_62b3:
1000:62b3  8b4406           MOV AX,word ptr [SI + 0x6]
1000:62b6  8b5408           MOV DX,word ptr [SI + 0x8]
1000:62b9  8904             MOV word ptr [SI],AX
1000:62bb  895402           MOV word ptr [SI + 0x2],DX
1000:62be  c744040000       MOV word ptr [SI + 0x4],0x0
1000:62c3  8bc7             MOV AX,DI
1000:62c5  5e               POP SI
1000:62c6  5f               POP DI
1000:62c7  8be5             MOV SP,BP
1000:62c9  5d               POP BP
1000:62ca  c3               RET

; ==== lib_crt_1000_62cc ====
1000:62cc  45               INC BP
1000:62cd  55               PUSH BP
1000:62ce  8bec             MOV BP,SP
1000:62d0  1e               PUSH DS
1000:62d1  b80100           MOV AX,0x1
1000:62d4  50               PUSH AX
1000:62d5  e80800           CALL 0x1000:62e0
1000:62d8  8d66fe           LEA SP,[BP + -0x2]
1000:62db  1f               POP DS
1000:62dc  5d               POP BP
1000:62dd  4d               DEC BP
1000:62de  cb               RETF

; ==== lib_crt_1000_62e0 ====
1000:62e0  55               PUSH BP
1000:62e1  8bec             MOV BP,SP
1000:62e3  83ec02           SUB SP,0x2
1000:62e6  57               PUSH DI
1000:62e7  56               PUSH SI
1000:62e8  be0c0f           MOV SI,0xf0c
1000:62eb  33ff             XOR DI,DI
1000:62ed  897efe           MOV word ptr [BP + -0x2],DI
1000:62f0  eb21             JMP 0x1000:6313
LAB_1000_62f2:
1000:62f2  837e0400         CMP word ptr [BP + 0x4],0x0
1000:62f6  7518             JNZ 0x1000:6310
1000:62f8  f6440a02         TEST byte ptr [SI + 0xa],0x2
1000:62fc  7412             JZ 0x1000:6310
1000:62fe  1e               PUSH DS
1000:62ff  56               PUSH SI
1000:6300  9af0610010       CALLF 0x1000:61f0
1000:6305  83c404           ADD SP,0x4
1000:6308  40               INC AX
1000:6309  7505             JNZ 0x1000:6310
1000:630b  c746feffff       MOV word ptr [BP + -0x2],0xffff
LAB_1000_6310:
1000:6310  83c60c           ADD SI,0xc
LAB_1000_6313:
1000:6313  3936ea0d         CMP word ptr [0xdea],SI
1000:6317  721d             JC 0x1000:6336
1000:6319  837e0401         CMP word ptr [BP + 0x4],0x1
1000:631d  75d3             JNZ 0x1000:62f2
1000:631f  f6440a83         TEST byte ptr [SI + 0xa],0x83
1000:6323  74cd             JZ 0x1000:62f2
1000:6325  1e               PUSH DS
1000:6326  56               PUSH SI
1000:6327  9af0610010       CALLF 0x1000:61f0
1000:632c  83c404           ADD SP,0x4
1000:632f  40               INC AX
1000:6330  74de             JZ 0x1000:6310
1000:6332  47               INC DI
1000:6333  ebdb             JMP 0x1000:6310
LAB_1000_6336:
1000:6336  837e0401         CMP word ptr [BP + 0x4],0x1
1000:633a  7504             JNZ 0x1000:6340
1000:633c  8bc7             MOV AX,DI
1000:633e  eb03             JMP 0x1000:6343
LAB_1000_6340:
1000:6340  8b46fe           MOV AX,word ptr [BP + -0x2]
LAB_1000_6343:
1000:6343  5e               POP SI
1000:6344  5f               POP DI
1000:6345  8be5             MOV SP,BP
1000:6347  5d               POP BP
1000:6348  c20200           RET 0x2

; ==== lib_dos_1000_634c ====
1000:634c  8cd8             MOV AX,DS
1000:634e  90               NOP
1000:634f  45               INC BP
1000:6350  55               PUSH BP
1000:6351  8bec             MOV BP,SP
1000:6353  1e               PUSH DS
1000:6354  8ed8             MOV DS,AX
1000:6356  83ec04           SUB SP,0x4
1000:6359  8a7e0c           MOV BH,byte ptr [BP + 0xc]
1000:635c  8b460e           MOV AX,word ptr [BP + 0xe]
1000:635f  89460c           MOV word ptr [BP + 0xc],AX
1000:6362  eb0f             JMP 0x1000:6373

; ==== FUN_1000_6364 ====
1000:6364  8cd8             MOV AX,DS
1000:6366  90               NOP
1000:6367  45               INC BP
1000:6368  55               PUSH BP
1000:6369  8bec             MOV BP,SP
1000:636b  1e               PUSH DS
1000:636c  8ed8             MOV DS,AX
1000:636e  83ec04           SUB SP,0x4
1000:6371  32ff             XOR BH,BH
LAB_1000_6373:
1000:6373  887efc           MOV byte ptr [BP + -0x4],BH
1000:6376  8b460a           MOV AX,word ptr [BP + 0xa]
1000:6379  8bc8             MOV CX,AX
1000:637b  c646fa00         MOV byte ptr [BP + -0x6],0x0
1000:637f  a90080           TEST AX,0x8000
1000:6382  7510             JNZ 0x1000:6394
1000:6384  a90040           TEST AX,0x4000
1000:6387  7507             JNZ 0x1000:6390
1000:6389  f6069d0e80       TEST byte ptr [0xe9d],0x80
1000:638e  7504             JNZ 0x1000:6394
LAB_1000_6390:
1000:6390  c646fa80         MOV byte ptr [BP + -0x6],0x80
LAB_1000_6394:
1000:6394  1e               PUSH DS
1000:6395  c55606           LDS DX,[BP + 0x6]
1000:6398  2403             AND AL,0x3
1000:639a  0ac7             OR AL,BH
1000:639c  b43d             MOV AH,0x3d
1000:639e  2ef70622050100   TEST word ptr CS:[0x522],0x1
1000:63a5  7407             JZ 0x1000:63ae
1000:63a7  9a6000f012       CALLF 0x12f0:0060
1000:63ac  eb02             JMP 0x1000:63b0
LAB_1000_63ae:
1000:63ae  cd21             INT 0x21
LAB_1000_63b0:
1000:63b0  1f               POP DS
1000:63b1  7312             JNC 0x1000:63c5
1000:63b3  83f802           CMP AX,0x2
1000:63b6  7509             JNZ 0x1000:63c1
1000:63b8  f7c10001         TEST CX,0x100
1000:63bc  7403             JZ 0x1000:63c1
1000:63be  e94701           JMP 0x1000:6508
LAB_1000_63c1:
1000:63c1  f9               STC
1000:63c2  e9c0ca           JMP 0x1000:2e85
LAB_1000_63c5:
1000:63c5  93               XCHG AX,BX
1000:63c6  8bc1             MOV AX,CX
1000:63c8  250005           AND AX,0x500
1000:63cb  3d0005           CMP AX,0x500
1000:63ce  7519             JNZ 0x1000:63e9
1000:63d0  b43e             MOV AH,0x3e
1000:63d2  2ef70622050100   TEST word ptr CS:[0x522],0x1
1000:63d9  7407             JZ 0x1000:63e2
1000:63db  9a6000f012       CALLF 0x12f0:0060
1000:63e0  eb02             JMP 0x1000:63e4
LAB_1000_63e2:
1000:63e2  cd21             INT 0x21
LAB_1000_63e4:
1000:63e4  b80011           MOV AX,0x1100
1000:63e7  ebd8             JMP 0x1000:63c1
LAB_1000_63e9:
1000:63e9  c646fb01         MOV byte ptr [BP + -0x5],0x1
1000:63ed  b80044           MOV AX,0x4400
1000:63f0  2ef70622050100   TEST word ptr CS:[0x522],0x1
1000:63f7  7407             JZ 0x1000:6400
1000:63f9  9a6000f012       CALLF 0x12f0:0060
1000:63fe  eb02             JMP 0x1000:6402
LAB_1000_6400:
1000:6400  cd21             INT 0x21
LAB_1000_6402:
1000:6402  f6c280           TEST DL,0x80
1000:6405  7404             JZ 0x1000:640b
1000:6407  804efa40         OR byte ptr [BP + -0x6],0x40
LAB_1000_640b:
1000:640b  f646fa40         TEST byte ptr [BP + -0x6],0x40
1000:640f  7403             JZ 0x1000:6414
1000:6411  e9a101           JMP 0x1000:65b5
LAB_1000_6414:
1000:6414  8b460a           MOV AX,word ptr [BP + 0xa]
1000:6417  a90002           TEST AX,0x200
1000:641a  744f             JZ 0x1000:646b
1000:641c  a90300           TEST AX,0x3
1000:641f  7419             JZ 0x1000:643a
1000:6421  33c9             XOR CX,CX
1000:6423  b440             MOV AH,0x40
1000:6425  2ef70622050100   TEST word ptr CS:[0x522],0x1
1000:642c  7407             JZ 0x1000:6435
1000:642e  9a6000f012       CALLF 0x12f0:0060
1000:6433  eb02             JMP 0x1000:6437
LAB_1000_6435:
1000:6435  cd21             INT 0x21
LAB_1000_6437:
1000:6437  e97b01           JMP 0x1000:65b5
LAB_1000_643a:
1000:643a  b43e             MOV AH,0x3e
1000:643c  2ef70622050100   TEST word ptr CS:[0x522],0x1
1000:6443  7407             JZ 0x1000:644c
1000:6445  9a6000f012       CALLF 0x12f0:0060
1000:644a  eb02             JMP 0x1000:644e
LAB_1000_644c:
1000:644c  cd21             INT 0x21
LAB_1000_644e:
1000:644e  1e               PUSH DS
1000:644f  c55606           LDS DX,[BP + 0x6]
1000:6452  b80043           MOV AX,0x4300
1000:6455  2ef70622050100   TEST word ptr CS:[0x522],0x1
1000:645c  7407             JZ 0x1000:6465
1000:645e  9a6000f012       CALLF 0x12f0:0060
1000:6463  eb02             JMP 0x1000:6467
LAB_1000_6465:
1000:6465  cd21             INT 0x21
LAB_1000_6467:
1000:6467  1f               POP DS
1000:6468  e9ba00           JMP 0x1000:6525
LAB_1000_646b:
1000:646b  f646fa80         TEST byte ptr [BP + -0x6],0x80
1000:646f  7503             JNZ 0x1000:6474
1000:6471  e94101           JMP 0x1000:65b5
LAB_1000_6474:
1000:6474  a90200           TEST AX,0x2
1000:6477  7503             JNZ 0x1000:647c
1000:6479  e93901           JMP 0x1000:65b5
LAB_1000_647c:
1000:647c  b9ffff           MOV CX,0xffff
1000:647f  8bd1             MOV DX,CX
1000:6481  b80242           MOV AX,0x4202
1000:6484  2ef70622050100   TEST word ptr CS:[0x522],0x1
1000:648b  7407             JZ 0x1000:6494
1000:648d  9a6000f012       CALLF 0x12f0:0060
1000:6492  eb02             JMP 0x1000:6496
LAB_1000_6494:
1000:6494  cd21             INT 0x21
LAB_1000_6496:
1000:6496  f7d9             NEG CX
1000:6498  1e               PUSH DS
1000:6499  16               PUSH SS
1000:649a  1f               POP DS
1000:649b  8d56fd           LEA DX,[BP + -0x3]
1000:649e  b43f             MOV AH,0x3f
1000:64a0  2ef70622050100   TEST word ptr CS:[0x522],0x1
1000:64a7  7407             JZ 0x1000:64b0
1000:64a9  9a6000f012       CALLF 0x12f0:0060
1000:64ae  eb02             JMP 0x1000:64b2
LAB_1000_64b0:
1000:64b0  cd21             INT 0x21
LAB_1000_64b2:
1000:64b2  1f               POP DS
1000:64b3  0bc0             OR AX,AX
1000:64b5  7435             JZ 0x1000:64ec
1000:64b7  807efd1a         CMP byte ptr [BP + -0x3],0x1a
1000:64bb  752f             JNZ 0x1000:64ec
1000:64bd  f7d9             NEG CX
1000:64bf  8bd1             MOV DX,CX
1000:64c1  b80242           MOV AX,0x4202
1000:64c4  2ef70622050100   TEST word ptr CS:[0x522],0x1
1000:64cb  7407             JZ 0x1000:64d4
1000:64cd  9a6000f012       CALLF 0x12f0:0060
1000:64d2  eb02             JMP 0x1000:64d6
LAB_1000_64d4:
1000:64d4  cd21             INT 0x21
LAB_1000_64d6:
1000:64d6  33c9             XOR CX,CX
1000:64d8  b440             MOV AH,0x40
1000:64da  2ef70622050100   TEST word ptr CS:[0x522],0x1
1000:64e1  7407             JZ 0x1000:64ea
1000:64e3  9a6000f012       CALLF 0x12f0:0060
1000:64e8  eb02             JMP 0x1000:64ec
LAB_1000_64ea:
1000:64ea  cd21             INT 0x21
LAB_1000_64ec:
1000:64ec  33c9             XOR CX,CX
1000:64ee  8bd1             MOV DX,CX
1000:64f0  b80042           MOV AX,0x4200
1000:64f3  2ef70622050100   TEST word ptr CS:[0x522],0x1
1000:64fa  7407             JZ 0x1000:6503
1000:64fc  9a6000f012       CALLF 0x12f0:0060
1000:6501  eb02             JMP 0x1000:6505
LAB_1000_6503:
1000:6503  cd21             INT 0x21
LAB_1000_6505:
1000:6505  e9ad00           JMP 0x1000:65b5
LAB_1000_6508:
1000:6508  c646fb00         MOV byte ptr [BP + -0x5],0x0
1000:650c  8b4e0c           MOV CX,word ptr [BP + 0xc]
1000:650f  e81101           CALL 0x1000:6623
1000:6512  894e0c           MOV word ptr [BP + 0xc],CX
1000:6515  f646fcff         TEST byte ptr [BP + -0x4],0xff
1000:6519  7507             JNZ 0x1000:6522
1000:651b  f7460a0200       TEST word ptr [BP + 0xa],0x2
1000:6520  7503             JNZ 0x1000:6525
LAB_1000_6522:
1000:6522  80e1fe           AND CL,0xfe
LAB_1000_6525:
1000:6525  1e               PUSH DS
1000:6526  c55606           LDS DX,[BP + 0x6]
1000:6529  b43c             MOV AH,0x3c
1000:652b  2ef70622050100   TEST word ptr CS:[0x522],0x1
1000:6532  7407             JZ 0x1000:653b
1000:6534  9a6000f012       CALLF 0x12f0:0060
1000:6539  eb02             JMP 0x1000:653d
LAB_1000_653b:
1000:653b  cd21             INT 0x21
LAB_1000_653d:
1000:653d  1f               POP DS
1000:653e  7303             JNC 0x1000:6543
LAB_1000_6540:
1000:6540  e942c9           JMP 0x1000:2e85
LAB_1000_6543:
1000:6543  93               XCHG AX,BX
1000:6544  f646fcff         TEST byte ptr [BP + -0x4],0xff
1000:6548  7507             JNZ 0x1000:6551
1000:654a  f7460a0200       TEST word ptr [BP + 0xa],0x2
1000:654f  7564             JNZ 0x1000:65b5
LAB_1000_6551:
1000:6551  b43e             MOV AH,0x3e
1000:6553  2ef70622050100   TEST word ptr CS:[0x522],0x1
1000:655a  7407             JZ 0x1000:6563
1000:655c  9a6000f012       CALLF 0x12f0:0060
1000:6561  eb02             JMP 0x1000:6565
LAB_1000_6563:
1000:6563  cd21             INT 0x21
LAB_1000_6565:
1000:6565  8a460a           MOV AL,byte ptr [BP + 0xa]
1000:6568  2403             AND AL,0x3
1000:656a  0a46fc           OR AL,byte ptr [BP + -0x4]
1000:656d  1e               PUSH DS
1000:656e  c55606           LDS DX,[BP + 0x6]
1000:6571  b43d             MOV AH,0x3d
1000:6573  2ef70622050100   TEST word ptr CS:[0x522],0x1
1000:657a  7407             JZ 0x1000:6583
1000:657c  9a6000f012       CALLF 0x12f0:0060
1000:6581  eb02             JMP 0x1000:6585
LAB_1000_6583:
1000:6583  cd21             INT 0x21
LAB_1000_6585:
1000:6585  1f               POP DS
1000:6586  72b8             JC 0x1000:6540
1000:6588  93               XCHG AX,BX
1000:6589  f646fb01         TEST byte ptr [BP + -0x5],0x1
1000:658d  7526             JNZ 0x1000:65b5
1000:658f  f7460c0100       TEST word ptr [BP + 0xc],0x1
1000:6594  741f             JZ 0x1000:65b5
1000:6596  80c901           OR CL,0x1
1000:6599  1e               PUSH DS
1000:659a  c55606           LDS DX,[BP + 0x6]
1000:659d  b80143           MOV AX,0x4301
1000:65a0  2ef70622050100   TEST word ptr CS:[0x522],0x1
1000:65a7  7407             JZ 0x1000:65b0
1000:65a9  9a6000f012       CALLF 0x12f0:0060
1000:65ae  eb02             JMP 0x1000:65b2
LAB_1000_65b0:
1000:65b0  cd21             INT 0x21
LAB_1000_65b2:
1000:65b2  1f               POP DS
1000:65b3  728b             JC 0x1000:6540
LAB_1000_65b5:
1000:65b5  f646fa40         TEST byte ptr [BP + -0x6],0x40
1000:65b9  7564             JNZ 0x1000:661f
1000:65bb  1e               PUSH DS
1000:65bc  c55606           LDS DX,[BP + 0x6]
1000:65bf  b80043           MOV AX,0x4300
1000:65c2  2ef70622050100   TEST word ptr CS:[0x522],0x1
1000:65c9  7407             JZ 0x1000:65d2
1000:65cb  9a6000f012       CALLF 0x12f0:0060
1000:65d0  eb02             JMP 0x1000:65d4
LAB_1000_65d2:
1000:65d2  cd21             INT 0x21
LAB_1000_65d4:
1000:65d4  1f               POP DS
1000:65d5  8bc1             MOV AX,CX
1000:65d7  32c9             XOR CL,CL
1000:65d9  83e001           AND AX,0x1
1000:65dc  7402             JZ 0x1000:65e0
1000:65de  b110             MOV CL,0x10
LAB_1000_65e0:
1000:65e0  f7460a0800       TEST word ptr [BP + 0xa],0x8
1000:65e5  7403             JZ 0x1000:65ea
1000:65e7  80c920           OR CL,0x20
LAB_1000_65ea:
1000:65ea  3b1e100c         CMP BX,word ptr [0xc10]
1000:65ee  721a             JC 0x1000:660a
1000:65f0  b43e             MOV AH,0x3e
1000:65f2  2ef70622050100   TEST word ptr CS:[0x522],0x1
1000:65f9  7407             JZ 0x1000:6602
1000:65fb  9a6000f012       CALLF 0x12f0:0060
1000:6600  eb02             JMP 0x1000:6604
LAB_1000_6602:
1000:6602  cd21             INT 0x21
LAB_1000_6604:
1000:6604  b80018           MOV AX,0x1800
1000:6607  e9b7fd           JMP 0x1000:63c1
LAB_1000_660a:
1000:660a  0a4efa           OR CL,byte ptr [BP + -0x6]
1000:660d  80c901           OR CL,0x1
1000:6610  888f160c         MOV byte ptr [BX + 0xc16],CL
1000:6614  8bc3             MOV AX,BX
1000:6616  83ed02           SUB BP,0x2
1000:6619  8be5             MOV SP,BP
1000:661b  1f               POP DS
1000:661c  5d               POP BP
1000:661d  4d               DEC BP
1000:661e  cb               RETF
LAB_1000_661f:
1000:661f  32c9             XOR CL,CL
1000:6621  ebc7             JMP 0x1000:65ea

; ==== lib_crt_1000_6623 ====
1000:6623  a1000c           MOV AX,[0xc00]
1000:6626  f7d0             NOT AX
1000:6628  23c1             AND AX,CX
1000:662a  33c9             XOR CX,CX
1000:662c  a880             TEST AL,0x80
1000:662e  7503             JNZ 0x1000:6633
1000:6630  80c901           OR CL,0x1
LAB_1000_6633:
1000:6633  c3               RET

; ==== lib_crt_1000_6634 ====
1000:6634  59               POP CX
1000:6635  5a               POP DX
1000:6636  a1720a           MOV AX,[0xa72]
1000:6639  3bc4             CMP AX,SP
1000:663b  7307             JNC 0x1000:6644
1000:663d  2bc4             SUB AX,SP
1000:663f  f7d8             NEG AX
LAB_1000_6641:
1000:6641  52               PUSH DX
1000:6642  51               PUSH CX
1000:6643  cb               RETF
LAB_1000_6644:
1000:6644  33c0             XOR AX,AX
1000:6646  ebf9             JMP 0x1000:6641

; ==== lib_crt_1000_6648 ====
1000:6648  45               INC BP
1000:6649  55               PUSH BP
1000:664a  8bec             MOV BP,SP
1000:664c  1e               PUSH DS
1000:664d  83ec0a           SUB SP,0xa
1000:6650  c45e0c           LES BX,[BP + 0xc]
1000:6653  268b4706         MOV AX,word ptr ES:[BX + 0x6]
1000:6657  268b5708         MOV DX,word ptr ES:[BX + 0x8]
1000:665b  8946f6           MOV word ptr [BP + -0xa],AX
1000:665e  8956f8           MOV word ptr [BP + -0x8],DX
1000:6661  c45e06           LES BX,[BP + 0x6]
1000:6664  26c60730         MOV byte ptr ES:[BX],0x30
1000:6668  8d4701           LEA AX,[BX + 0x1]
1000:666b  8946fa           MOV word ptr [BP + -0x6],AX
1000:666e  8c46fc           MOV word ptr [BP + -0x4],ES
1000:6671  eb2b             JMP 0x1000:669e
LAB_1000_6674:
1000:6674  c45ef6           LES BX,[BP + -0xa]
1000:6677  26803f00         CMP byte ptr ES:[BX],0x0
1000:667b  740d             JZ 0x1000:668a
1000:667d  268a07           MOV AL,byte ptr ES:[BX]
1000:6680  98               CBW
1000:6681  8946f4           MOV word ptr [BP + -0xc],AX
1000:6684  ff46f6           INC word ptr [BP + -0xa]
1000:6687  eb06             JMP 0x1000:668f
LAB_1000_668a:
1000:668a  c746f43000       MOV word ptr [BP + -0xc],0x30
LAB_1000_668f:
1000:668f  8a46f4           MOV AL,byte ptr [BP + -0xc]
1000:6692  c45efa           LES BX,[BP + -0x6]
1000:6695  ff46fa           INC word ptr [BP + -0x6]
1000:6698  268807           MOV byte ptr ES:[BX],AL
1000:669b  ff4e0a           DEC word ptr [BP + 0xa]
LAB_1000_669e:
1000:669e  837e0a00         CMP word ptr [BP + 0xa],0x0
1000:66a2  7fd0             JG 0x1000:6674
1000:66a4  c45efa           LES BX,[BP + -0x6]
1000:66a7  26c60700         MOV byte ptr ES:[BX],0x0
1000:66ab  837e0a00         CMP word ptr [BP + 0xa],0x0
1000:66af  7c1e             JL 0x1000:66cf
1000:66b1  c45ef6           LES BX,[BP + -0xa]
1000:66b4  26803f35         CMP byte ptr ES:[BX],0x35
1000:66b8  7c15             JL 0x1000:66cf
1000:66ba  eb04             JMP 0x1000:66c0
LAB_1000_66bc:
1000:66bc  26c60730         MOV byte ptr ES:[BX],0x30
LAB_1000_66c0:
1000:66c0  ff4efa           DEC word ptr [BP + -0x6]
1000:66c3  c45efa           LES BX,[BP + -0x6]
1000:66c6  26803f39         CMP byte ptr ES:[BX],0x39
1000:66ca  74f0             JZ 0x1000:66bc
1000:66cc  26fe07           INC byte ptr ES:[BX]
LAB_1000_66cf:
1000:66cf  c45e06           LES BX,[BP + 0x6]
1000:66d2  26803f31         CMP byte ptr ES:[BX],0x31
1000:66d6  750a             JNZ 0x1000:66e2
1000:66d8  c45e0c           LES BX,[BP + 0xc]
1000:66db  26ff4702         INC word ptr ES:[BX + 0x2]
1000:66df  eb0d             JMP 0x1000:66ee
LAB_1000_66e2:
1000:66e2  8d4701           LEA AX,[BX + 0x1]
1000:66e5  06               PUSH ES
1000:66e6  50               PUSH AX
1000:66e7  06               PUSH ES
1000:66e8  53               PUSH BX
1000:66e9  9ac66b0010       CALLF 0x1000:6bc6
LAB_1000_66ee:
1000:66ee  8d66fe           LEA SP,[BP + -0x2]
1000:66f1  1f               POP DS
1000:66f2  5d               POP BP
1000:66f3  4d               DEC BP
1000:66f4  cb               RETF

; ==== lib_crt_1000_66f6 ====
1000:66f6  45               INC BP
1000:66f7  55               PUSH BP
1000:66f8  8bec             MOV BP,SP
1000:66fa  1e               PUSH DS
1000:66fb  83ec04           SUB SP,0x4
1000:66fe  56               PUSH SI
1000:66ff  8b7606           MOV SI,word ptr [BP + 0x6]
1000:6702  0bf6             OR SI,SI
1000:6704  7c13             JL 0x1000:6719
1000:6706  833ee40d00       CMP word ptr [0xde4],0x0
1000:670b  7405             JZ 0x1000:6712
1000:670d  a1140c           MOV AX,[0xc14]
1000:6710  eb03             JMP 0x1000:6715
LAB_1000_6712:
1000:6712  a1100c           MOV AX,[0xc10]
LAB_1000_6715:
1000:6715  3bc6             CMP AX,SI
1000:6717  7f0b             JG 0x1000:6724
LAB_1000_6719:
1000:6719  c706fe0b0900     MOV word ptr [0xbfe],0x9
LAB_1000_671f:
1000:671f  b8ffff           MOV AX,0xffff
1000:6722  eb4a             JMP 0x1000:676e
LAB_1000_6724:
1000:6724  f684160c01       TEST byte ptr [SI + 0xc16],0x1
1000:6729  7509             JNZ 0x1000:6734
1000:672b  c706fe0b0900     MOV word ptr [0xbfe],0x9
1000:6731  ebec             JMP 0x1000:671f
LAB_1000_6734:
1000:6734  8a84160c         MOV AL,byte ptr [SI + 0xc16]
1000:6738  258000           AND AX,0x80
1000:673b  8946fc           MOV word ptr [BP + -0x4],AX
1000:673e  817e080080       CMP word ptr [BP + 0x8],0x8000
1000:6743  7507             JNZ 0x1000:674c
1000:6745  80a4160c7f       AND byte ptr [SI + 0xc16],0x7f
1000:674a  eb16             JMP 0x1000:6762
LAB_1000_674c:
1000:674c  817e080040       CMP word ptr [BP + 0x8],0x4000
1000:6751  7507             JNZ 0x1000:675a
1000:6753  808c160c80       OR byte ptr [SI + 0xc16],0x80
1000:6758  eb08             JMP 0x1000:6762
LAB_1000_675a:
1000:675a  c706fe0b1600     MOV word ptr [0xbfe],0x16
1000:6760  ebbd             JMP 0x1000:671f
LAB_1000_6762:
1000:6762  837efc01         CMP word ptr [BP + -0x4],0x1
1000:6766  1bc0             SBB AX,AX
1000:6768  250040           AND AX,0x4000
1000:676b  80c440           ADD AH,0x40
LAB_1000_676e:
1000:676e  5e               POP SI
1000:676f  8d66fe           LEA SP,[BP + -0x2]
1000:6772  1f               POP DS
1000:6773  5d               POP BP
1000:6774  4d               DEC BP
1000:6775  cb               RETF

; ==== lib_crt_1000_6776 ====
1000:6776  45               INC BP
1000:6777  55               PUSH BP
1000:6778  8bec             MOV BP,SP
1000:677a  1e               PUSH DS
1000:677b  833e582800       CMP word ptr [0x2858],0x0
1000:6780  7509             JNZ 0x1000:678b
1000:6782  9a92670010       CALLF 0x1000:6792
1000:6787  ff065828         INC word ptr [0x2858]
LAB_1000_678b:
1000:678b  8d66fe           LEA SP,[BP + -0x2]
1000:678e  1f               POP DS
1000:678f  5d               POP BP
1000:6790  4d               DEC BP
1000:6791  cb               RETF

; ==== lib_crt_1000_6792 ====
1000:6792  45               INC BP
1000:6793  55               PUSH BP
1000:6794  8bec             MOV BP,SP
1000:6796  1e               PUSH DS
1000:6797  83ec04           SUB SP,0x4
1000:679a  56               PUSH SI
1000:679b  33f6             XOR SI,SI
1000:679d  b8200e           MOV AX,0xe20
1000:67a0  1e               PUSH DS
1000:67a1  50               PUSH AX
1000:67a2  9a94700010       CALLF 0x1000:7094
1000:67a7  83c404           ADD SP,0x4
1000:67aa  8946fa           MOV word ptr [BP + -0x6],AX
1000:67ad  8956fc           MOV word ptr [BP + -0x4],DX
1000:67b0  0bd0             OR DX,AX
1000:67b2  7503             JNZ 0x1000:67b7
1000:67b4  e92101           JMP 0x1000:68d8
LAB_1000_67b7:
1000:67b7  c45efa           LES BX,[BP + -0x6]
1000:67ba  26803f00         CMP byte ptr ES:[BX],0x0
1000:67be  7503             JNZ 0x1000:67c3
1000:67c0  e91501           JMP 0x1000:68d8
LAB_1000_67c3:
1000:67c3  b80300           MOV AX,0x3
1000:67c6  50               PUSH AX
1000:67c7  06               PUSH ES
1000:67c8  53               PUSH BX
1000:67c9  ff36340e         PUSH word ptr [0xe34]
1000:67cd  ff36320e         PUSH word ptr [0xe32]
1000:67d1  9a6a700010       CALLF 0x1000:706a
1000:67d6  83c40a           ADD SP,0xa
1000:67d9  8346fa03         ADD word ptr [BP + -0x6],0x3
1000:67dd  c45efa           LES BX,[BP + -0x6]
1000:67e0  26803f2d         CMP byte ptr ES:[BX],0x2d
1000:67e4  7507             JNZ 0x1000:67ed
1000:67e6  46               INC SI
1000:67e7  8d4701           LEA AX,[BX + 0x1]
1000:67ea  8946fa           MOV word ptr [BP + -0x6],AX
LAB_1000_67ed:
1000:67ed  b8100e           MOV AX,0xe10
1000:67f0  99               CWD
1000:67f1  52               PUSH DX
1000:67f2  50               PUSH AX
1000:67f3  06               PUSH ES
1000:67f4  ff76fa           PUSH word ptr [BP + -0x6]
1000:67f7  9ac2060010       CALLF 0x1000:06c2
1000:67fc  83c404           ADD SP,0x4
1000:67ff  52               PUSH DX
1000:6800  50               PUSH AX
1000:6801  9a8e110010       CALLF 0x1000:118e
1000:6806  a3240e           MOV [0xe24],AX
1000:6809  8916260e         MOV word ptr [0xe26],DX
LAB_1000_680d:
1000:680d  c45efa           LES BX,[BP + -0x6]
1000:6810  26803f2b         CMP byte ptr ES:[BX],0x2b
1000:6814  740c             JZ 0x1000:6822
1000:6816  26803f30         CMP byte ptr ES:[BX],0x30
1000:681a  7c0c             JL 0x1000:6828
1000:681c  26803f39         CMP byte ptr ES:[BX],0x39
1000:6820  7f06             JG 0x1000:6828
LAB_1000_6822:
1000:6822  ff46fa           INC word ptr [BP + -0x6]
1000:6825  ebe6             JMP 0x1000:680d
LAB_1000_6828:
1000:6828  26803f3a         CMP byte ptr ES:[BX],0x3a
1000:682c  756a             JNZ 0x1000:6898
1000:682e  b83c00           MOV AX,0x3c
1000:6831  99               CWD
1000:6832  52               PUSH DX
1000:6833  50               PUSH AX
1000:6834  ff46fa           INC word ptr [BP + -0x6]
1000:6837  06               PUSH ES
1000:6838  ff76fa           PUSH word ptr [BP + -0x6]
1000:683b  9ac2060010       CALLF 0x1000:06c2
1000:6840  83c404           ADD SP,0x4
1000:6843  52               PUSH DX
1000:6844  50               PUSH AX
1000:6845  9a8e110010       CALLF 0x1000:118e
1000:684a  0106240e         ADD word ptr [0xe24],AX
1000:684e  1116260e         ADC word ptr [0xe26],DX
1000:6852  eb09             JMP 0x1000:685d
LAB_1000_6854:
1000:6854  26803f39         CMP byte ptr ES:[BX],0x39
1000:6858  7f0c             JG 0x1000:6866
1000:685a  ff46fa           INC word ptr [BP + -0x6]
LAB_1000_685d:
1000:685d  c45efa           LES BX,[BP + -0x6]
1000:6860  26803f30         CMP byte ptr ES:[BX],0x30
1000:6864  7dee             JGE 0x1000:6854
LAB_1000_6866:
1000:6866  26803f3a         CMP byte ptr ES:[BX],0x3a
1000:686a  752c             JNZ 0x1000:6898
1000:686c  ff46fa           INC word ptr [BP + -0x6]
1000:686f  06               PUSH ES
1000:6870  ff76fa           PUSH word ptr [BP + -0x6]
1000:6873  9ac2060010       CALLF 0x1000:06c2
1000:6878  83c404           ADD SP,0x4
1000:687b  0106240e         ADD word ptr [0xe24],AX
1000:687f  1116260e         ADC word ptr [0xe26],DX
1000:6883  eb0a             JMP 0x1000:688f
LAB_1000_6886:
1000:6886  26803f39         CMP byte ptr ES:[BX],0x39
1000:688a  7f0c             JG 0x1000:6898
1000:688c  ff46fa           INC word ptr [BP + -0x6]
LAB_1000_688f:
1000:688f  c45efa           LES BX,[BP + -0x6]
1000:6892  26803f30         CMP byte ptr ES:[BX],0x30
1000:6896  7dee             JGE 0x1000:6886
LAB_1000_6898:
1000:6898  0bf6             OR SI,SI
1000:689a  740d             JZ 0x1000:68a9
1000:689c  f71e240e         NEG word ptr [0xe24]
1000:68a0  8316260e00       ADC word ptr [0xe26],0x0
1000:68a5  f71e260e         NEG word ptr [0xe26]
LAB_1000_68a9:
1000:68a9  c45efa           LES BX,[BP + -0x6]
1000:68ac  268a07           MOV AL,byte ptr ES:[BX]
1000:68af  98               CBW
1000:68b0  a3280e           MOV [0xe28],AX
1000:68b3  0bc0             OR AX,AX
1000:68b5  7419             JZ 0x1000:68d0
1000:68b7  b80300           MOV AX,0x3
1000:68ba  50               PUSH AX
1000:68bb  06               PUSH ES
1000:68bc  53               PUSH BX
1000:68bd  ff36380e         PUSH word ptr [0xe38]
1000:68c1  ff36360e         PUSH word ptr [0xe36]
1000:68c5  9a6a700010       CALLF 0x1000:706a
1000:68ca  83c40a           ADD SP,0xa
1000:68cd  eb09             JMP 0x1000:68d8
LAB_1000_68d0:
1000:68d0  c41e360e         LES BX,[0xe36]
1000:68d4  26c60700         MOV byte ptr ES:[BX],0x0
LAB_1000_68d8:
1000:68d8  5e               POP SI
1000:68d9  8d66fe           LEA SP,[BP + -0x2]
1000:68dc  1f               POP DS
1000:68dd  5d               POP BP
1000:68de  4d               DEC BP
1000:68df  cb               RETF

; ==== lib_crt_1000_68e0 ====
1000:68e0  45               INC BP
1000:68e1  55               PUSH BP
1000:68e2  8bec             MOV BP,SP
1000:68e4  1e               PUSH DS
1000:68e5  83ec04           SUB SP,0x4
1000:68e8  56               PUSH SI
1000:68e9  c45e06           LES BX,[BP + 0x6]
1000:68ec  26837f0a43       CMP word ptr ES:[BX + 0xa],0x43
1000:68f1  7d03             JGE 0x1000:68f6
1000:68f3  e9b300           JMP 0x1000:69a9
LAB_1000_68f6:
1000:68f6  26837f0803       CMP word ptr ES:[BX + 0x8],0x3
1000:68fb  7d03             JGE 0x1000:6900
1000:68fd  e9a900           JMP 0x1000:69a9
LAB_1000_6900:
1000:6900  26837f0809       CMP word ptr ES:[BX + 0x8],0x9
1000:6905  7e03             JLE 0x1000:690a
1000:6907  e99f00           JMP 0x1000:69a9
LAB_1000_690a:
1000:690a  26837f0803       CMP word ptr ES:[BX + 0x8],0x3
1000:690f  7e07             JLE 0x1000:6918
1000:6911  26837f0809       CMP word ptr ES:[BX + 0x8],0x9
1000:6916  7c7c             JL 0x1000:6994
LAB_1000_6918:
1000:6918  268b770a         MOV SI,word ptr ES:[BX + 0xa]
1000:691c  83fe56           CMP SI,0x56
1000:691f  7e17             JLE 0x1000:6938
1000:6921  26837f0803       CMP word ptr ES:[BX + 0x8],0x3
1000:6926  7510             JNZ 0x1000:6938
1000:6928  268b5f08         MOV BX,word ptr ES:[BX + 0x8]
1000:692c  03db             ADD BX,BX
1000:692e  8b87060e         MOV AX,word ptr [BX + 0xe06]
1000:6932  050700           ADD AX,0x7
1000:6935  eb0b             JMP 0x1000:6942
LAB_1000_6938:
1000:6938  268b5f08         MOV BX,word ptr ES:[BX + 0x8]
1000:693c  03db             ADD BX,BX
1000:693e  8b87080e         MOV AX,word ptr [BX + 0xe08]
LAB_1000_6942:
1000:6942  8946fc           MOV word ptr [BP + -0x4],AX
1000:6945  f7c60300         TEST SI,0x3
1000:6949  7503             JNZ 0x1000:694e
1000:694b  ff46fc           INC word ptr [BP + -0x4]
LAB_1000_694e:
1000:694e  b80700           MOV AX,0x7
1000:6951  99               CWD
1000:6952  52               PUSH DX
1000:6953  50               PUSH AX
1000:6954  b96d01           MOV CX,0x16d
1000:6957  8d44ba           LEA AX,[SI + -0x46]
1000:695a  f7e9             IMUL CX
1000:695c  8d4cff           LEA CX,[SI + -0x1]
1000:695f  d1f9             SAR CX,0x1
1000:6961  d1f9             SAR CX,0x1
1000:6963  03c1             ADD AX,CX
1000:6965  0346fc           ADD AX,word ptr [BP + -0x4]
1000:6968  99               CWD
1000:6969  2d0d00           SUB AX,0xd
1000:696c  83da00           SBB DX,0x0
1000:696f  52               PUSH DX
1000:6970  50               PUSH AX
1000:6971  9aa0710010       CALLF 0x1000:71a0
1000:6976  2b46fc           SUB AX,word ptr [BP + -0x4]
1000:6979  f7d8             NEG AX
1000:697b  c45e06           LES BX,[BP + 0x6]
1000:697e  26837f0803       CMP word ptr ES:[BX + 0x8],0x3
1000:6983  7515             JNZ 0x1000:699a
1000:6985  263b470e         CMP AX,word ptr ES:[BX + 0xe]
1000:6989  7c09             JL 0x1000:6994
1000:698b  751c             JNZ 0x1000:69a9
1000:698d  26837f0402       CMP word ptr ES:[BX + 0x4],0x2
1000:6992  7c15             JL 0x1000:69a9
LAB_1000_6994:
1000:6994  b80100           MOV AX,0x1
1000:6997  eb12             JMP 0x1000:69ab
LAB_1000_699a:
1000:699a  2639470e         CMP word ptr ES:[BX + 0xe],AX
1000:699e  7cf4             JL 0x1000:6994
1000:69a0  7507             JNZ 0x1000:69a9
1000:69a2  26837f0401       CMP word ptr ES:[BX + 0x4],0x1
1000:69a7  7ceb             JL 0x1000:6994
LAB_1000_69a9:
1000:69a9  33c0             XOR AX,AX
LAB_1000_69ab:
1000:69ab  5e               POP SI
1000:69ac  8d66fe           LEA SP,[BP + -0x2]
1000:69af  1f               POP DS
1000:69b0  5d               POP BP
1000:69b1  4d               DEC BP
1000:69b2  cb               RETF

; ==== lib_crt_1000_69b4 ====
1000:69b4  55               PUSH BP
1000:69b5  8bec             MOV BP,SP
1000:69b7  8b4e0e           MOV CX,word ptr [BP + 0xe]
1000:69ba  1e               PUSH DS
1000:69bb  57               PUSH DI
1000:69bc  56               PUSH SI
1000:69bd  e348             JCXZ 0x1000:6a07
1000:69bf  c5760a           LDS SI,[BP + 0xa]
1000:69c2  c47e06           LES DI,[BP + 0x6]
LAB_1000_69c5:
1000:69c5  8bc1             MOV AX,CX
1000:69c7  48               DEC AX
1000:69c8  8bd7             MOV DX,DI
1000:69ca  f7d2             NOT DX
1000:69cc  2bc2             SUB AX,DX
1000:69ce  1bdb             SBB BX,BX
1000:69d0  23c3             AND AX,BX
1000:69d2  03c2             ADD AX,DX
1000:69d4  8bd6             MOV DX,SI
1000:69d6  f7d2             NOT DX
1000:69d8  2bc2             SUB AX,DX
1000:69da  1bdb             SBB BX,BX
1000:69dc  23c3             AND AX,BX
1000:69de  03c2             ADD AX,DX
1000:69e0  40               INC AX
1000:69e1  91               XCHG AX,CX
1000:69e2  2bc1             SUB AX,CX
1000:69e4  d1e9             SHR CX,0x1
1000:69e6  f3a5             MOVSW.REP ES:DI,SI
1000:69e8  13c9             ADC CX,CX
1000:69ea  f3a4             MOVSB.REP ES:DI,SI
1000:69ec  91               XCHG AX,CX
1000:69ed  e318             JCXZ 0x1000:6a07
1000:69ef  0bf6             OR SI,SI
1000:69f1  7507             JNZ 0x1000:69fa
1000:69f3  8cd8             MOV AX,DS
1000:69f5  056c00           ADD AX,0x6c
1000:69f8  8ed8             MOV DS,AX
LAB_1000_69fa:
1000:69fa  0bff             OR DI,DI
1000:69fc  75c7             JNZ 0x1000:69c5
1000:69fe  8cc0             MOV AX,ES
1000:6a00  056c00           ADD AX,0x6c
1000:6a03  8ec0             MOV ES,AX
1000:6a05  ebbe             JMP 0x1000:69c5
LAB_1000_6a07:
1000:6a07  8b4606           MOV AX,word ptr [BP + 0x6]
1000:6a0a  8b5608           MOV DX,word ptr [BP + 0x8]
1000:6a0d  5e               POP SI
1000:6a0e  5f               POP DI
1000:6a0f  1f               POP DS
1000:6a10  5d               POP BP
1000:6a11  cb               RETF

; ==== lib_dos_1000_6a18 ====
1000:6a18  8cd8             MOV AX,DS
1000:6a1a  90               NOP
1000:6a1b  45               INC BP
1000:6a1c  55               PUSH BP
1000:6a1d  8bec             MOV BP,SP
1000:6a1f  1e               PUSH DS
1000:6a20  8ed8             MOV DS,AX
1000:6a22  1e               PUSH DS
1000:6a23  9a94610010       CALLF 0x1000:6194
1000:6a28  8ed8             MOV DS,AX
1000:6a2a  a1100c           MOV AX,[0xc10]
1000:6a2d  833ee40d00       CMP word ptr [0xde4],0x0
1000:6a32  1f               POP DS
1000:6a33  7427             JZ 0x1000:6a5c
1000:6a35  8a0f             MOV CL,byte ptr [BX]
1000:6a37  2aed             SUB CH,CH
1000:6a39  43               INC BX
1000:6a3a  8bd3             MOV DX,BX
1000:6a3c  8bd8             MOV BX,AX
1000:6a3e  83fb02           CMP BX,0x2
1000:6a41  7405             JZ 0x1000:6a48
1000:6a43  e8b9f6           CALL 0x1000:60ff
1000:6a46  eb14             JMP 0x1000:6a5c
LAB_1000_6a48:
1000:6a48  b440             MOV AH,0x40
1000:6a4a  2ef70622050100   TEST word ptr CS:[0x522],0x1
1000:6a51  7407             JZ 0x1000:6a5a
1000:6a53  9a6000f012       CALLF 0x12f0:0060
1000:6a58  eb02             JMP 0x1000:6a5c
LAB_1000_6a5a:
1000:6a5a  cd21             INT 0x21
LAB_1000_6a5c:
1000:6a5c  83ed02           SUB BP,0x2
1000:6a5f  8be5             MOV SP,BP
1000:6a61  1f               POP DS
1000:6a62  5d               POP BP
1000:6a63  4d               DEC BP
1000:6a64  cb               RETF

; ==== lib_crt_1000_6a66 ====
1000:6a66  45               INC BP
1000:6a67  55               PUSH BP
1000:6a68  8bec             MOV BP,SP
1000:6a6a  1e               PUSH DS
1000:6a6b  ff760a           PUSH word ptr [BP + 0xa]
1000:6a6e  ff7608           PUSH word ptr [BP + 0x8]
1000:6a71  ff7606           PUSH word ptr [BP + 0x6]
1000:6a74  33c0             XOR AX,AX
1000:6a76  50               PUSH AX
1000:6a77  9a846a0010       CALLF 0x1000:6a84
1000:6a7c  8d66fe           LEA SP,[BP + -0x2]
1000:6a7f  1f               POP DS
1000:6a80  5d               POP BP
1000:6a81  4d               DEC BP
1000:6a82  cb               RETF

; ==== lib_crt_1000_6a84 ====
1000:6a84  45               INC BP
1000:6a85  55               PUSH BP
1000:6a86  8bec             MOV BP,SP
1000:6a88  1e               PUSH DS
1000:6a89  81ec2e01         SUB SP,0x12e
1000:6a8d  56               PUSH SI
1000:6a8e  8b760c           MOV SI,word ptr [BP + 0xc]
1000:6a91  8d86fafe         LEA AX,[BP + 0xfefa]
1000:6a95  8986d2fe         MOV word ptr [BP + 0xfed2],AX
1000:6a99  8c96d4fe         MOV word ptr [BP + 0xfed4],SS
1000:6a9d  837e0600         CMP word ptr [BP + 0x6],0x0
1000:6aa1  7508             JNZ 0x1000:6aab
1000:6aa3  9a980b0010       CALLF 0x1000:0b98
1000:6aa8  894606           MOV word ptr [BP + 0x6],AX
LAB_1000_6aab:
1000:6aab  8a4606           MOV AL,byte ptr [BP + 0x6]
1000:6aae  0440             ADD AL,0x40
1000:6ab0  c49ed2fe         LES BX,[BP + 0xfed2]
1000:6ab4  ff86d2fe         INC word ptr [BP + 0xfed2]
1000:6ab8  268807           MOV byte ptr ES:[BX],AL
1000:6abb  8b9ed2fe         MOV BX,word ptr [BP + 0xfed2]
1000:6abf  ff86d2fe         INC word ptr [BP + 0xfed2]
1000:6ac3  26c6073a         MOV byte ptr ES:[BX],0x3a
1000:6ac7  8b9ed2fe         MOV BX,word ptr [BP + 0xfed2]
1000:6acb  ff86d2fe         INC word ptr [BP + 0xfed2]
1000:6acf  26c6075c         MOV byte ptr ES:[BX],0x5c
1000:6ad3  c686edfe47       MOV byte ptr [BP + 0xfeed],0x47
1000:6ad8  8a4606           MOV AL,byte ptr [BP + 0x6]
1000:6adb  8886f2fe         MOV byte ptr [BP + 0xfef2],AL
1000:6adf  8c86d6fe         MOV word ptr [BP + 0xfed6],ES
1000:6ae3  8c86dcfe         MOV word ptr [BP + 0xfedc],ES
1000:6ae7  8b86d2fe         MOV AX,word ptr [BP + 0xfed2]
1000:6aeb  8986f4fe         MOV word ptr [BP + 0xfef4],AX
1000:6aef  8d86d6fe         LEA AX,[BP + 0xfed6]
1000:6af3  16               PUSH SS
1000:6af4  50               PUSH AX
1000:6af5  8d86defe         LEA AX,[BP + 0xfede]
1000:6af9  16               PUSH SS
1000:6afa  50               PUSH AX
1000:6afb  8d86ecfe         LEA AX,[BP + 0xfeec]
1000:6aff  16               PUSH SS
1000:6b00  50               PUSH AX
1000:6b01  9a0c390010       CALLF 0x1000:390c
1000:6b06  83c40c           ADD SP,0xc
1000:6b09  83beeafe00       CMP word ptr [BP + 0xfeea],0x0
1000:6b0e  7416             JZ 0x1000:6b26
1000:6b10  c706fe0b0d00     MOV word ptr [0xbfe],0xd
1000:6b16  8b86defe         MOV AX,word ptr [BP + 0xfede]
1000:6b1a  a30e0c           MOV [0xc0e],AX
LAB_1000_6b1d:
1000:6b1d  33c0             XOR AX,AX
1000:6b1f  99               CWD
1000:6b20  e98100           JMP 0x1000:6ba4
LAB_1000_6b26:
1000:6b26  8d86fafe         LEA AX,[BP + 0xfefa]
1000:6b2a  16               PUSH SS
1000:6b2b  50               PUSH AX
1000:6b2c  9a2e380010       CALLF 0x1000:382e
1000:6b31  83c404           ADD SP,0x4
1000:6b34  40               INC AX
1000:6b35  8986d0fe         MOV word ptr [BP + 0xfed0],AX
1000:6b39  8b4608           MOV AX,word ptr [BP + 0x8]
1000:6b3c  8b560a           MOV DX,word ptr [BP + 0xa]
1000:6b3f  8986d2fe         MOV word ptr [BP + 0xfed2],AX
1000:6b43  8996d4fe         MOV word ptr [BP + 0xfed4],DX
1000:6b47  0bd0             OR DX,AX
1000:6b49  7535             JNZ 0x1000:6b80
1000:6b4b  39b6d0fe         CMP word ptr [BP + 0xfed0],SI
1000:6b4f  7e04             JLE 0x1000:6b55
1000:6b51  8bb6d0fe         MOV SI,word ptr [BP + 0xfed0]
LAB_1000_6b55:
1000:6b55  56               PUSH SI
1000:6b56  9ad4990010       CALLF 0x1000:99d4
1000:6b5b  83c402           ADD SP,0x2
1000:6b5e  8986d2fe         MOV word ptr [BP + 0xfed2],AX
1000:6b62  8996d4fe         MOV word ptr [BP + 0xfed4],DX
1000:6b66  0bd0             OR DX,AX
1000:6b68  750c             JNZ 0x1000:6b76
1000:6b6a  c706fe0b0c00     MOV word ptr [0xbfe],0xc
1000:6b70  8b96d4fe         MOV DX,word ptr [BP + 0xfed4]
1000:6b74  eb2e             JMP 0x1000:6ba4
LAB_1000_6b76:
1000:6b76  8b96d4fe         MOV DX,word ptr [BP + 0xfed4]
1000:6b7a  894608           MOV word ptr [BP + 0x8],AX
1000:6b7d  89560a           MOV word ptr [BP + 0xa],DX
LAB_1000_6b80:
1000:6b80  39b6d0fe         CMP word ptr [BP + 0xfed0],SI
1000:6b84  7e08             JLE 0x1000:6b8e
1000:6b86  c706fe0b2200     MOV word ptr [0xbfe],0x22
1000:6b8c  eb8f             JMP 0x1000:6b1d
LAB_1000_6b8e:
1000:6b8e  8d86fafe         LEA AX,[BP + 0xfefa]
1000:6b92  16               PUSH SS
1000:6b93  50               PUSH AX
1000:6b94  ffb6d4fe         PUSH word ptr [BP + 0xfed4]
1000:6b98  ffb6d2fe         PUSH word ptr [BP + 0xfed2]
1000:6b9c  9a2e700010       CALLF 0x1000:702e
1000:6ba1  83c408           ADD SP,0x8
LAB_1000_6ba4:
1000:6ba4  5e               POP SI
1000:6ba5  8d66fe           LEA SP,[BP + -0x2]
1000:6ba8  1f               POP DS
1000:6ba9  5d               POP BP
1000:6baa  4d               DEC BP
1000:6bab  cb               RETF

; ==== lib_crt_1000_6bac ====
1000:6bac  55               PUSH BP
1000:6bad  8bec             MOV BP,SP
1000:6baf  8bd7             MOV DX,DI
1000:6bb1  c47e06           LES DI,[BP + 0x6]
1000:6bb4  33c0             XOR AX,AX
1000:6bb6  b9ffff           MOV CX,0xffff
1000:6bb9  f2ae             SCASB.REPNE ES:DI
1000:6bbb  f7d1             NOT CX
1000:6bbd  7501             JNZ 0x1000:6bc0
1000:6bbf  49               DEC CX
LAB_1000_6bc0:
1000:6bc0  91               XCHG AX,CX
1000:6bc1  8bfa             MOV DI,DX
1000:6bc3  5d               POP BP
1000:6bc4  cb               RETF

; ==== lib_crt_1000_6bc6 ====
1000:6bc6  55               PUSH BP
1000:6bc7  8bec             MOV BP,SP
1000:6bc9  8bd7             MOV DX,DI
1000:6bcb  8bde             MOV BX,SI
1000:6bcd  1e               PUSH DS
1000:6bce  c5760a           LDS SI,[BP + 0xa]
1000:6bd1  8bfe             MOV DI,SI
1000:6bd3  8cd8             MOV AX,DS
1000:6bd5  8ec0             MOV ES,AX
1000:6bd7  33c0             XOR AX,AX
1000:6bd9  b9ffff           MOV CX,0xffff
1000:6bdc  f2ae             SCASB.REPNE ES:DI
1000:6bde  f7d1             NOT CX
1000:6be0  c47e06           LES DI,[BP + 0x6]
1000:6be3  8bc7             MOV AX,DI
1000:6be5  7404             JZ 0x1000:6beb
1000:6be7  a5               MOVSW ES:DI,SI
1000:6be8  49               DEC CX
1000:6be9  eb06             JMP 0x1000:6bf1
LAB_1000_6beb:
1000:6beb  a801             TEST AL,0x1
1000:6bed  7402             JZ 0x1000:6bf1
1000:6bef  a4               MOVSB ES:DI,SI
1000:6bf0  49               DEC CX
LAB_1000_6bf1:
1000:6bf1  d1e9             SHR CX,0x1
1000:6bf3  f3a5             MOVSW.REP ES:DI,SI
1000:6bf5  13c9             ADC CX,CX
1000:6bf7  f3a4             MOVSB.REP ES:DI,SI
1000:6bf9  8bf3             MOV SI,BX
1000:6bfb  8bfa             MOV DI,DX
1000:6bfd  1f               POP DS
1000:6bfe  8cc2             MOV DX,ES
1000:6c00  5d               POP BP
1000:6c01  cb               RETF

; ==== lib_crt_1000_6c02 ====
1000:6c02  55               PUSH BP
1000:6c03  8bec             MOV BP,SP
1000:6c05  8b4e0c           MOV CX,word ptr [BP + 0xc]
1000:6c08  e338             JCXZ 0x1000:6c42
1000:6c0a  57               PUSH DI
1000:6c0b  c47e06           LES DI,[BP + 0x6]
1000:6c0e  8bd7             MOV DX,DI
1000:6c10  f7da             NEG DX
1000:6c12  740c             JZ 0x1000:6c20
1000:6c14  2bd1             SUB DX,CX
1000:6c16  1bdb             SBB BX,BX
1000:6c18  23d3             AND DX,BX
1000:6c1a  03d1             ADD DX,CX
1000:6c1c  87d1             XCHG CX,DX
1000:6c1e  2bd1             SUB DX,CX
LAB_1000_6c20:
1000:6c20  8b460a           MOV AX,word ptr [BP + 0xa]
1000:6c23  8ae0             MOV AH,AL
1000:6c25  d1e9             SHR CX,0x1
1000:6c27  f3ab             STOSW.REP ES:DI
1000:6c29  13c9             ADC CX,CX
1000:6c2b  f3aa             STOSB.REP ES:DI
1000:6c2d  87d1             XCHG CX,DX
1000:6c2f  e310             JCXZ 0x1000:6c41
1000:6c31  8cc3             MOV BX,ES
1000:6c33  81c36c00         ADD BX,0x6c
1000:6c37  8ec3             MOV ES,BX
1000:6c39  d1e9             SHR CX,0x1
1000:6c3b  f3ab             STOSW.REP ES:DI
1000:6c3d  13c9             ADC CX,CX
1000:6c3f  f3aa             STOSB.REP ES:DI
LAB_1000_6c41:
1000:6c41  5f               POP DI
LAB_1000_6c42:
1000:6c42  8b4606           MOV AX,word ptr [BP + 0x6]
1000:6c45  8b5608           MOV DX,word ptr [BP + 0x8]
1000:6c48  5d               POP BP
1000:6c49  cb               RETF

; ==== lib_crt_1000_6c4a ====
1000:6c4a  55               PUSH BP
1000:6c4b  8bec             MOV BP,SP
1000:6c4d  8b4e0e           MOV CX,word ptr [BP + 0xe]
1000:6c50  1e               PUSH DS
1000:6c51  57               PUSH DI
1000:6c52  56               PUSH SI
1000:6c53  0bc9             OR CX,CX
1000:6c55  7503             JNZ 0x1000:6c5a
1000:6c57  e9af00           JMP 0x1000:6d09
LAB_1000_6c5a:
1000:6c5a  c5760a           LDS SI,[BP + 0xa]
1000:6c5d  c47e06           LES DI,[BP + 0x6]
1000:6c60  1e               PUSH DS
1000:6c61  56               PUSH SI
1000:6c62  06               PUSH ES
1000:6c63  57               PUSH DI
1000:6c64  9aa6070010       CALLF 0x1000:07a6
1000:6c69  8b4e0e           MOV CX,word ptr [BP + 0xe]
1000:6c6c  0bd2             OR DX,DX
1000:6c6e  7857             JS 0x1000:6cc7
1000:6c70  2bc1             SUB AX,CX
1000:6c72  83da00           SBB DX,0x0
1000:6c75  7350             JNC 0x1000:6cc7
1000:6c77  49               DEC CX
1000:6c78  03f1             ADD SI,CX
1000:6c7a  7307             JNC 0x1000:6c83
1000:6c7c  8cd8             MOV AX,DS
1000:6c7e  056c00           ADD AX,0x6c
1000:6c81  8ed8             MOV DS,AX
LAB_1000_6c83:
1000:6c83  03f9             ADD DI,CX
1000:6c85  7307             JNC 0x1000:6c8e
1000:6c87  8cc0             MOV AX,ES
1000:6c89  056c00           ADD AX,0x6c
1000:6c8c  8ec0             MOV ES,AX
LAB_1000_6c8e:
1000:6c8e  41               INC CX
LAB_1000_6c8f:
1000:6c8f  8bc1             MOV AX,CX
1000:6c91  48               DEC AX
1000:6c92  2bc7             SUB AX,DI
1000:6c94  1bdb             SBB BX,BX
1000:6c96  23c3             AND AX,BX
1000:6c98  03c7             ADD AX,DI
1000:6c9a  2bc6             SUB AX,SI
1000:6c9c  1bdb             SBB BX,BX
1000:6c9e  23c3             AND AX,BX
1000:6ca0  03c6             ADD AX,SI
1000:6ca2  40               INC AX
1000:6ca3  91               XCHG AX,CX
1000:6ca4  2bc1             SUB AX,CX
1000:6ca6  fd               STD
1000:6ca7  f3a4             MOVSB.REP ES:DI,SI
1000:6ca9  fc               CLD
1000:6caa  91               XCHG AX,CX
1000:6cab  e35c             JCXZ 0x1000:6d09
1000:6cad  83feff           CMP SI,-0x1
1000:6cb0  7507             JNZ 0x1000:6cb9
1000:6cb2  8cd8             MOV AX,DS
1000:6cb4  2d6c00           SUB AX,0x6c
1000:6cb7  8ed8             MOV DS,AX
LAB_1000_6cb9:
1000:6cb9  83ffff           CMP DI,-0x1
1000:6cbc  75d1             JNZ 0x1000:6c8f
1000:6cbe  8cc0             MOV AX,ES
1000:6cc0  2d6c00           SUB AX,0x6c
1000:6cc3  8ec0             MOV ES,AX
1000:6cc5  ebc8             JMP 0x1000:6c8f
LAB_1000_6cc7:
1000:6cc7  8bc1             MOV AX,CX
1000:6cc9  48               DEC AX
1000:6cca  8bd7             MOV DX,DI
1000:6ccc  f7d2             NOT DX
1000:6cce  2bc2             SUB AX,DX
1000:6cd0  1bdb             SBB BX,BX
1000:6cd2  23c3             AND AX,BX
1000:6cd4  03c2             ADD AX,DX
1000:6cd6  8bd6             MOV DX,SI
1000:6cd8  f7d2             NOT DX
1000:6cda  2bc2             SUB AX,DX
1000:6cdc  1bdb             SBB BX,BX
1000:6cde  23c3             AND AX,BX
1000:6ce0  03c2             ADD AX,DX
1000:6ce2  40               INC AX
1000:6ce3  91               XCHG AX,CX
1000:6ce4  2bc1             SUB AX,CX
1000:6ce6  d1e9             SHR CX,0x1
1000:6ce8  f3a5             MOVSW.REP ES:DI,SI
1000:6cea  13c9             ADC CX,CX
1000:6cec  f3a4             MOVSB.REP ES:DI,SI
1000:6cee  91               XCHG AX,CX
1000:6cef  e318             JCXZ 0x1000:6d09
1000:6cf1  0bf6             OR SI,SI
1000:6cf3  7507             JNZ 0x1000:6cfc
1000:6cf5  8cd8             MOV AX,DS
1000:6cf7  056c00           ADD AX,0x6c
1000:6cfa  8ed8             MOV DS,AX
LAB_1000_6cfc:
1000:6cfc  0bff             OR DI,DI
1000:6cfe  75c7             JNZ 0x1000:6cc7
1000:6d00  8cc0             MOV AX,ES
1000:6d02  056c00           ADD AX,0x6c
1000:6d05  8ec0             MOV ES,AX
1000:6d07  ebbe             JMP 0x1000:6cc7
LAB_1000_6d09:
1000:6d09  8b4606           MOV AX,word ptr [BP + 0x6]
1000:6d0c  8b5608           MOV DX,word ptr [BP + 0x8]
1000:6d0f  5e               POP SI
1000:6d10  5f               POP DI
1000:6d11  1f               POP DS
1000:6d12  5d               POP BP
1000:6d13  cb               RETF

; ==== lib_fp_1000_6d14 ====
1000:6d14  9bd97efa         FSTCW word ptr [BP + -0x6]
1000:6d18  8a5efa           MOV BL,byte ptr [BP + -0x6]
1000:6d1b  80cb38           OR BL,0x38
1000:6d1e  b713             MOV BH,0x13
1000:6d20  895ef8           MOV word ptr [BP + -0x8],BX
1000:6d23  9b               WAIT
1000:6d24  d96ef8           FLDCW word ptr [BP + -0x8]
1000:6d27  bb4f0e           MOV BX,0xe4f
1000:6d2a  9b               WAIT
1000:6d2b  d9e5             FXAM
1000:6d2d  8956f0           MOV word ptr [BP + -0x10],DX
1000:6d30  9bdd7ef6         FSTSW word ptr [BP + -0xa]
1000:6d34  c646ef00         MOV byte ptr [BP + -0x11],0x0
1000:6d38  90               NOP
1000:6d39  9b               WAIT
1000:6d3a  8a4ef7           MOV CL,byte ptr [BP + -0x9]
1000:6d3d  d0e1             SHL CL,0x1
1000:6d3f  d0f9             SAR CL,0x1
1000:6d41  d0c1             ROL CL,0x1
1000:6d43  8ac1             MOV AL,CL
1000:6d45  240f             AND AL,0xf
1000:6d47  d7               XLAT BX
1000:6d48  98               CBW
1000:6d49  81e10404         AND CX,0x404
1000:6d4d  8bda             MOV BX,DX
1000:6d4f  03d8             ADD BX,AX
1000:6d51  83c310           ADD BX,0x10
1000:6d54  ff27             JMP word ptr [BX]

; ==== lib_fp_1000_6d56 ====
1000:6d56  9bd97efa         FSTCW word ptr [BP + -0x6]
1000:6d5a  8a5efa           MOV BL,byte ptr [BP + -0x6]
1000:6d5d  80cb38           OR BL,0x38
1000:6d60  b713             MOV BH,0x13
1000:6d62  895ef8           MOV word ptr [BP + -0x8],BX
1000:6d65  9b               WAIT
1000:6d66  d96ef8           FLDCW word ptr [BP + -0x8]
1000:6d69  bb4f0e           MOV BX,0xe4f
1000:6d6c  9b               WAIT
1000:6d6d  d9e5             FXAM
1000:6d6f  8956f0           MOV word ptr [BP + -0x10],DX
1000:6d72  9bdd7ef6         FSTSW word ptr [BP + -0xa]
1000:6d76  c646ef00         MOV byte ptr [BP + -0x11],0x0
1000:6d7a  9b               WAIT
1000:6d7b  d9c9             FXCH
1000:6d7d  8a4ef7           MOV CL,byte ptr [BP + -0x9]
1000:6d80  9b               WAIT
1000:6d81  d9e5             FXAM
1000:6d83  9bdd7ef6         FSTSW word ptr [BP + -0xa]
1000:6d87  9b               WAIT
1000:6d88  d9c9             FXCH
1000:6d8a  8a6ef7           MOV CH,byte ptr [BP + -0x9]
1000:6d8d  d0e5             SHL CH,0x1
1000:6d8f  d0fd             SAR CH,0x1
1000:6d91  d0c5             ROL CH,0x1
1000:6d93  8ac5             MOV AL,CH
1000:6d95  240f             AND AL,0xf
1000:6d97  d7               XLAT BX
1000:6d98  8ae0             MOV AH,AL
1000:6d9a  d0e1             SHL CL,0x1
1000:6d9c  d0f9             SAR CL,0x1
1000:6d9e  d0c1             ROL CL,0x1
1000:6da0  8ac1             MOV AL,CL
1000:6da2  240f             AND AL,0xf
1000:6da4  d7               XLAT BX
1000:6da5  d0e4             SHL AH,0x1
1000:6da7  d0e4             SHL AH,0x1
1000:6da9  0ac4             OR AL,AH
1000:6dab  98               CBW
1000:6dac  81e10404         AND CX,0x404
1000:6db0  8bda             MOV BX,DX
1000:6db2  03d8             ADD BX,AX
1000:6db4  83c310           ADD BX,0x10
1000:6db7  ff27             JMP word ptr [BX]

; ==== lib_fp_1000_6e14 ====
1000:6e14  55               PUSH BP
1000:6e15  8bec             MOV BP,SP
1000:6e17  83ec0e           SUB SP,0xe
1000:6e1a  16               PUSH SS
1000:6e1b  8d46f6           LEA AX,[BP + -0xa]
1000:6e1e  50               PUSH AX
1000:6e1f  ff760c           PUSH word ptr [BP + 0xc]
1000:6e22  ff760a           PUSH word ptr [BP + 0xa]
1000:6e25  ff7608           PUSH word ptr [BP + 0x8]
1000:6e28  ff7606           PUSH word ptr [BP + 0x6]
1000:6e2b  ff7604           PUSH word ptr [BP + 0x4]
1000:6e2e  e8a305           CALL 0x1000:73d4
1000:6e31  9bd97ef2         FSTCW word ptr [BP + -0xe]
1000:6e35  9b               WAIT
1000:6e36  db6ef6           FLD extended double ptr [BP + -0xa]
1000:6e39  8b5ef2           MOV BX,word ptr [BP + -0xe]
1000:6e3c  83cb18           OR BX,0x18
1000:6e3f  895ef4           MOV word ptr [BP + -0xc],BX
1000:6e42  9bdbe2           FCLEX
1000:6e45  c45e0e           LES BX,[BP + 0xe]
1000:6e48  9b               WAIT
1000:6e49  d96ef4           FLDCW word ptr [BP + -0xc]
1000:6e4c  9b               WAIT
1000:6e4d  26dd1f           FSTP double ptr ES:[BX]
1000:6e50  9bdd7ef4         FSTSW word ptr [BP + -0xc]
1000:6e54  9bdbe2           FCLEX
1000:6e57  9b               WAIT
1000:6e58  d96ef2           FLDCW word ptr [BP + -0xe]
1000:6e5b  0bc0             OR AX,AX
1000:6e5d  7517             JNZ 0x1000:6e76
1000:6e5f  8b5ef4           MOV BX,word ptr [BP + -0xc]
1000:6e62  33c0             XOR AX,AX
1000:6e64  f7c31800         TEST BX,0x18
1000:6e68  740c             JZ 0x1000:6e76
1000:6e6a  b80200           MOV AX,0x2
1000:6e6d  f7c30800         TEST BX,0x8
1000:6e71  7503             JNZ 0x1000:6e76
1000:6e73  b80100           MOV AX,0x1
LAB_1000_6e76:
1000:6e76  8be5             MOV SP,BP
1000:6e78  5d               POP BP
1000:6e79  c20e00           RET 0xe

; ==== lib_crt_1000_6e7c ====
1000:6e7c  8cd8             MOV AX,DS
1000:6e7e  90               NOP
1000:6e7f  45               INC BP
1000:6e80  55               PUSH BP
1000:6e81  8bec             MOV BP,SP
1000:6e83  1e               PUSH DS
1000:6e84  8ed8             MOV DS,AX
1000:6e86  56               PUSH SI
1000:6e87  57               PUSH DI
1000:6e88  fc               CLD
1000:6e89  8cd8             MOV AX,DS
1000:6e8b  8ec0             MOV ES,AX
1000:6e8d  8d7606           LEA SI,[BP + 0x6]
1000:6e90  bf740e           MOV DI,0xe74
1000:6e93  36a5             MOVSW ES:DI,SS:SI
1000:6e95  36a5             MOVSW ES:DI,SS:SI
1000:6e97  36a5             MOVSW ES:DI,SS:SI
1000:6e99  36a5             MOVSW ES:DI,SS:SI
1000:6e9b  be740e           MOV SI,0xe74
1000:6e9e  55               PUSH BP
1000:6e9f  e8ec03           CALL 0x1000:728e
1000:6ea2  5d               POP BP
1000:6ea3  bf7c0e           MOV DI,0xe7c
1000:6ea6  8bc8             MOV CX,AX
1000:6ea8  ac               LODSB SI
1000:6ea9  98               CBW
1000:6eaa  91               XCHG AX,CX
1000:6eab  f3a4             MOVSB.REP ES:DI,SI
1000:6ead  91               XCHG AX,CX
1000:6eae  aa               STOSB ES:DI
1000:6eaf  bf6a0e           MOV DI,0xe6a
1000:6eb2  32ff             XOR BH,BH
1000:6eb4  891d             MOV word ptr [DI],BX
1000:6eb6  895502           MOV word ptr [DI + 0x2],DX
1000:6eb9  894d04           MOV word ptr [DI + 0x4],CX
1000:6ebc  c745067c0e       MOV word ptr [DI + 0x6],0xe7c
1000:6ec1  8c5d08           MOV word ptr [DI + 0x8],DS
1000:6ec4  8cda             MOV DX,DS
1000:6ec6  8bc7             MOV AX,DI
1000:6ec8  5f               POP DI
1000:6ec9  5e               POP SI
1000:6eca  8d66fe           LEA SP,[BP + -0x2]
1000:6ecd  1f               POP DS
1000:6ece  5d               POP BP
1000:6ecf  4d               DEC BP
1000:6ed0  cb               RETF

; ==== FUN_1000_6ed2 ====
1000:6ed2  8cd8             MOV AX,DS
1000:6ed4  90               NOP
1000:6ed5  45               INC BP
1000:6ed6  55               PUSH BP
1000:6ed7  8bec             MOV BP,SP
1000:6ed9  1e               PUSH DS
1000:6eda  8ed8             MOV DS,AX
1000:6edc  33c0             XOR AX,AX
1000:6ede  8d66fe           LEA SP,[BP + -0x2]
1000:6ee1  1f               POP DS
1000:6ee2  5d               POP BP
1000:6ee3  4d               DEC BP
1000:6ee4  cb               RETF

; ==== lib_crt_1000_6eec ====
1000:6eec  8cd8             MOV AX,DS
1000:6eee  90               NOP
1000:6eef  45               INC BP
1000:6ef0  55               PUSH BP
1000:6ef1  8bec             MOV BP,SP
1000:6ef3  1e               PUSH DS
1000:6ef4  8ed8             MOV DS,AX
1000:6ef6  33c0             XOR AX,AX
1000:6ef8  8d66fe           LEA SP,[BP + -0x2]
1000:6efb  1f               POP DS
1000:6efc  5d               POP BP
1000:6efd  4d               DEC BP
1000:6efe  cb               RETF

; ==== lib_crt_1000_6f00 ====
1000:6f00  55               PUSH BP
1000:6f01  8bec             MOV BP,SP
1000:6f03  9acc620010       CALLF 0x1000:62cc
1000:6f08  a04f0c           MOV AL,[0xc4f]
1000:6f0b  0ac0             OR AL,AL
1000:6f0d  7405             JZ 0x1000:6f14
1000:6f0f  9a78760010       CALLF 0x1000:7678
LAB_1000_6f14:
1000:6f14  5d               POP BP
1000:6f15  cb               RETF

; ==== lib_crt_1000_702e ====
1000:702e  55               PUSH BP
1000:702f  8bec             MOV BP,SP
1000:7031  8bd7             MOV DX,DI
1000:7033  8bde             MOV BX,SI
1000:7035  1e               PUSH DS
1000:7036  c5760a           LDS SI,[BP + 0xa]
1000:7039  8bfe             MOV DI,SI
1000:703b  8cd8             MOV AX,DS
1000:703d  8ec0             MOV ES,AX
1000:703f  33c0             XOR AX,AX
1000:7041  b9ffff           MOV CX,0xffff
1000:7044  f2ae             SCASB.REPNE ES:DI
1000:7046  f7d1             NOT CX
1000:7048  c47e06           LES DI,[BP + 0x6]
1000:704b  8bc7             MOV AX,DI
1000:704d  7404             JZ 0x1000:7053
1000:704f  a5               MOVSW ES:DI,SI
1000:7050  49               DEC CX
1000:7051  eb06             JMP 0x1000:7059
LAB_1000_7053:
1000:7053  a801             TEST AL,0x1
1000:7055  7402             JZ 0x1000:7059
1000:7057  a4               MOVSB ES:DI,SI
1000:7058  49               DEC CX
LAB_1000_7059:
1000:7059  d1e9             SHR CX,0x1
1000:705b  f3a5             MOVSW.REP ES:DI,SI
1000:705d  13c9             ADC CX,CX
1000:705f  f3a4             MOVSB.REP ES:DI,SI
1000:7061  8bf3             MOV SI,BX
1000:7063  8bfa             MOV DI,DX
1000:7065  1f               POP DS
1000:7066  8cc2             MOV DX,ES
1000:7068  5d               POP BP
1000:7069  cb               RETF

; ==== lib_crt_1000_706a ====
1000:706a  55               PUSH BP
1000:706b  8bec             MOV BP,SP
1000:706d  57               PUSH DI
1000:706e  56               PUSH SI
1000:706f  1e               PUSH DS
1000:7070  c47e06           LES DI,[BP + 0x6]
1000:7073  c5760a           LDS SI,[BP + 0xa]
1000:7076  8bdf             MOV BX,DI
1000:7078  8b4e0e           MOV CX,word ptr [BP + 0xe]
1000:707b  e30c             JCXZ 0x1000:7089
LAB_1000_707d:
1000:707d  ac               LODSB SI
1000:707e  0ac0             OR AL,AL
1000:7080  7403             JZ 0x1000:7085
1000:7082  aa               STOSB ES:DI
1000:7083  e2f8             LOOP 0x1000:707d
LAB_1000_7085:
1000:7085  32c0             XOR AL,AL
1000:7087  f3aa             STOSB.REP ES:DI
LAB_1000_7089:
1000:7089  8bc3             MOV AX,BX
1000:708b  8cc2             MOV DX,ES
1000:708d  1f               POP DS
1000:708e  5e               POP SI
1000:708f  5f               POP DI
1000:7090  8be5             MOV SP,BP
1000:7092  5d               POP BP
1000:7093  cb               RETF

; ==== lib_crt_1000_7094 ====
1000:7094  45               INC BP
1000:7095  55               PUSH BP
1000:7096  8bec             MOV BP,SP
1000:7098  1e               PUSH DS
1000:7099  83ec04           SUB SP,0x4
1000:709c  56               PUSH SI
1000:709d  a1440c           MOV AX,[0xc44]
1000:70a0  8b16460c         MOV DX,word ptr [0xc46]
1000:70a4  8946fa           MOV word ptr [BP + -0x6],AX
1000:70a7  8956fc           MOV word ptr [BP + -0x4],DX
1000:70aa  0bd0             OR DX,AX
1000:70ac  7476             JZ 0x1000:7124
1000:70ae  8b4608           MOV AX,word ptr [BP + 0x8]
1000:70b1  0b4606           OR AX,word ptr [BP + 0x6]
1000:70b4  746e             JZ 0x1000:7124
1000:70b6  ff7608           PUSH word ptr [BP + 0x8]
1000:70b9  ff7606           PUSH word ptr [BP + 0x6]
1000:70bc  9a2e380010       CALLF 0x1000:382e
1000:70c1  83c404           ADD SP,0x4
1000:70c4  8bf0             MOV SI,AX
LAB_1000_70c6:
1000:70c6  c45efa           LES BX,[BP + -0x6]
1000:70c9  268b4702         MOV AX,word ptr ES:[BX + 0x2]
1000:70cd  260b07           OR AX,word ptr ES:[BX]
1000:70d0  7452             JZ 0x1000:7124
1000:70d2  26ff7702         PUSH word ptr ES:[BX + 0x2]
1000:70d6  26ff37           PUSH word ptr ES:[BX]
1000:70d9  9a2e380010       CALLF 0x1000:382e
1000:70de  83c404           ADD SP,0x4
1000:70e1  3bc6             CMP AX,SI
1000:70e3  7639             JBE 0x1000:711e
1000:70e5  c45efa           LES BX,[BP + -0x6]
1000:70e8  26c41f           LES BX,ES:[BX]
1000:70eb  2680383d         CMP byte ptr ES:[BX + SI],0x3d
1000:70ef  752d             JNZ 0x1000:711e
1000:70f1  56               PUSH SI
1000:70f2  ff7608           PUSH word ptr [BP + 0x8]
1000:70f5  ff7606           PUSH word ptr [BP + 0x6]
1000:70f8  c45efa           LES BX,[BP + -0x6]
1000:70fb  26ff7702         PUSH word ptr ES:[BX + 0x2]
1000:70ff  26ff37           PUSH word ptr ES:[BX]
1000:7102  9a3c760010       CALLF 0x1000:763c
1000:7107  83c40a           ADD SP,0xa
1000:710a  0bc0             OR AX,AX
1000:710c  7510             JNZ 0x1000:711e
1000:710e  c45efa           LES BX,[BP + -0x6]
1000:7111  268b07           MOV AX,word ptr ES:[BX]
1000:7114  268b5702         MOV DX,word ptr ES:[BX + 0x2]
1000:7118  03c6             ADD AX,SI
1000:711a  40               INC AX
1000:711b  eb0a             JMP 0x1000:7127
LAB_1000_711e:
1000:711e  8346fa04         ADD word ptr [BP + -0x6],0x4
1000:7122  eba2             JMP 0x1000:70c6
LAB_1000_7124:
1000:7124  33c0             XOR AX,AX
1000:7126  99               CWD
LAB_1000_7127:
1000:7127  5e               POP SI
1000:7128  8d66fe           LEA SP,[BP + -0x2]
1000:712b  1f               POP DS
1000:712c  5d               POP BP
1000:712d  4d               DEC BP
1000:712e  cb               RETF

; ==== lib_crt_1000_7130 ====
1000:7130  45               INC BP
1000:7131  55               PUSH BP
1000:7132  8bec             MOV BP,SP
1000:7134  1e               PUSH DS
1000:7135  57               PUSH DI
1000:7136  56               PUSH SI
1000:7137  8b7606           MOV SI,word ptr [BP + 0x6]
1000:713a  0bf6             OR SI,SI
1000:713c  7c06             JL 0x1000:7144
1000:713e  3936140c         CMP word ptr [0xc14],SI
1000:7142  7f0c             JG 0x1000:7150
LAB_1000_7144:
1000:7144  c706fe0b0900     MOV word ptr [0xbfe],0x9
1000:714a  b8ffff           MOV AX,0xffff
1000:714d  eb48             JMP 0x1000:7197
LAB_1000_7150:
1000:7150  833ee40d00       CMP word ptr [0xde4],0x0
1000:7155  740f             JZ 0x1000:7166
1000:7157  3936100c         CMP word ptr [0xc10],SI
1000:715b  7e05             JLE 0x1000:7162
1000:715d  83fe02           CMP SI,0x2
1000:7160  7f04             JG 0x1000:7166
LAB_1000_7162:
1000:7162  33c0             XOR AX,AX
1000:7164  eb31             JMP 0x1000:7197
LAB_1000_7166:
1000:7166  a0080c           MOV AL,[0xc08]
1000:7169  8a26090c         MOV AH,byte ptr [0xc09]
1000:716d  3d1e03           CMP AX,0x31e
1000:7170  7cf0             JL 0x1000:7162
1000:7172  f684160c01       TEST byte ptr [SI + 0xc16],0x1
1000:7177  7413             JZ 0x1000:718c
1000:7179  56               PUSH SI
1000:717a  9ab8760010       CALLF 0x1000:76b8
1000:717f  83c402           ADD SP,0x2
1000:7182  8bf8             MOV DI,AX
1000:7184  0bf8             OR DI,AX
1000:7186  740d             JZ 0x1000:7195
1000:7188  893e0e0c         MOV word ptr [0xc0e],DI
LAB_1000_718c:
1000:718c  c706fe0b0900     MOV word ptr [0xbfe],0x9
1000:7192  bfffff           MOV DI,0xffff
LAB_1000_7195:
1000:7195  8bc7             MOV AX,DI
LAB_1000_7197:
1000:7197  5e               POP SI
1000:7198  5f               POP DI
1000:7199  8d66fe           LEA SP,[BP + -0x2]
1000:719c  1f               POP DS
1000:719d  5d               POP BP
1000:719e  4d               DEC BP
1000:719f  cb               RETF

; ==== lib_crt_1000_71a0 ====
1000:71a0  55               PUSH BP
1000:71a1  8bec             MOV BP,SP
1000:71a3  53               PUSH BX
1000:71a4  57               PUSH DI
1000:71a5  33ff             XOR DI,DI
1000:71a7  8b4608           MOV AX,word ptr [BP + 0x8]
1000:71aa  0bc0             OR AX,AX
1000:71ac  7d11             JGE 0x1000:71bf
1000:71ae  47               INC DI
1000:71af  8b5606           MOV DX,word ptr [BP + 0x6]
1000:71b2  f7d8             NEG AX
1000:71b4  f7da             NEG DX
1000:71b6  83d800           SBB AX,0x0
1000:71b9  894608           MOV word ptr [BP + 0x8],AX
1000:71bc  895606           MOV word ptr [BP + 0x6],DX
LAB_1000_71bf:
1000:71bf  8b460c           MOV AX,word ptr [BP + 0xc]
1000:71c2  0bc0             OR AX,AX
1000:71c4  7d10             JGE 0x1000:71d6
1000:71c6  8b560a           MOV DX,word ptr [BP + 0xa]
1000:71c9  f7d8             NEG AX
1000:71cb  f7da             NEG DX
1000:71cd  83d800           SBB AX,0x0
1000:71d0  89460c           MOV word ptr [BP + 0xc],AX
1000:71d3  89560a           MOV word ptr [BP + 0xa],DX
LAB_1000_71d6:
1000:71d6  0bc0             OR AX,AX
1000:71d8  7518             JNZ 0x1000:71f2
1000:71da  8b4e0a           MOV CX,word ptr [BP + 0xa]
1000:71dd  8b4608           MOV AX,word ptr [BP + 0x8]
1000:71e0  33d2             XOR DX,DX
1000:71e2  f7f1             DIV CX
1000:71e4  8b4606           MOV AX,word ptr [BP + 0x6]
1000:71e7  f7f1             DIV CX
1000:71e9  8bc2             MOV AX,DX
1000:71eb  33d2             XOR DX,DX
1000:71ed  4f               DEC DI
1000:71ee  7943             JNS 0x1000:7233
1000:71f0  eb48             JMP 0x1000:723a
LAB_1000_71f2:
1000:71f2  8bd8             MOV BX,AX
1000:71f4  8b4e0a           MOV CX,word ptr [BP + 0xa]
1000:71f7  8b5608           MOV DX,word ptr [BP + 0x8]
1000:71fa  8b4606           MOV AX,word ptr [BP + 0x6]
LAB_1000_71fd:
1000:71fd  d1eb             SHR BX,0x1
1000:71ff  d1d9             RCR CX,0x1
1000:7201  d1ea             SHR DX,0x1
1000:7203  d1d8             RCR AX,0x1
1000:7205  0bdb             OR BX,BX
1000:7207  75f4             JNZ 0x1000:71fd
1000:7209  f7f1             DIV CX
1000:720b  8bc8             MOV CX,AX
1000:720d  f7660c           MUL word ptr [BP + 0xc]
1000:7210  91               XCHG AX,CX
1000:7211  f7660a           MUL word ptr [BP + 0xa]
1000:7214  03d1             ADD DX,CX
1000:7216  720c             JC 0x1000:7224
1000:7218  3b5608           CMP DX,word ptr [BP + 0x8]
1000:721b  7707             JA 0x1000:7224
1000:721d  720b             JC 0x1000:722a
1000:721f  3b4606           CMP AX,word ptr [BP + 0x6]
1000:7222  7606             JBE 0x1000:722a
LAB_1000_7224:
1000:7224  2b460a           SUB AX,word ptr [BP + 0xa]
1000:7227  1b560c           SBB DX,word ptr [BP + 0xc]
LAB_1000_722a:
1000:722a  2b4606           SUB AX,word ptr [BP + 0x6]
1000:722d  1b5608           SBB DX,word ptr [BP + 0x8]
1000:7230  4f               DEC DI
1000:7231  7907             JNS 0x1000:723a
LAB_1000_7233:
1000:7233  f7da             NEG DX
1000:7235  f7d8             NEG AX
1000:7237  83da00           SBB DX,0x0
LAB_1000_723a:
1000:723a  5f               POP DI
1000:723b  5b               POP BX
1000:723c  5d               POP BP
1000:723d  ca0800           RETF 0x8
LAB_1000_7254:
1000:7254  beac0e           MOV SI,0xeac
1000:7257  c7040130         MOV word ptr [SI],0x3001
1000:725b  33c0             XOR AX,AX
1000:725d  8bd0             MOV DX,AX
1000:725f  40               INC AX
1000:7260  b320             MOV BL,0x20
1000:7262  07               POP ES
1000:7263  c3               RET
LAB_1000_7264:
1000:7264  0bd2             OR DX,DX
1000:7266  750a             JNZ 0x1000:7272
1000:7268  83f9f8           CMP CX,-0x8
1000:726b  7417             JZ 0x1000:7284
1000:726d  80e10f           AND CL,0xf
1000:7270  740d             JZ 0x1000:727f
LAB_1000_7272:
1000:7272  bec40e           MOV SI,0xec4
1000:7275  f6c108           TEST CL,0x8
1000:7278  750d             JNZ 0x1000:7287
1000:727a  bebd0e           MOV SI,0xebd
1000:727d  eb08             JMP 0x1000:7287
LAB_1000_727f:
1000:727f  becb0e           MOV SI,0xecb
1000:7282  eb03             JMP 0x1000:7287
LAB_1000_7284:
1000:7284  bed10e           MOV SI,0xed1
LAB_1000_7287:
1000:7287  ba0100           MOV DX,0x1
1000:728a  07               POP ES
1000:728b  33c0             XOR AX,AX
1000:728d  c3               RET

; ==== lib_fp_1000_728e ====
1000:728e  06               PUSH ES
1000:728f  8cd8             MOV AX,DS
1000:7291  8ec0             MOV ES,AX
1000:7293  fc               CLD
1000:7294  bfa00e           MOV DI,0xea0
1000:7297  57               PUSH DI
1000:7298  b90400           MOV CX,0x4
1000:729b  f3a5             MOVSW.REP ES:DI,SI
1000:729d  5e               POP SI
1000:729e  8b4c06           MOV CX,word ptr [SI + 0x6]
1000:72a1  8064077f         AND byte ptr [SI + 0x7],0x7f
1000:72a5  b320             MOV BL,0x20
1000:72a7  8b04             MOV AX,word ptr [SI]
1000:72a9  0b4402           OR AX,word ptr [SI + 0x2]
1000:72ac  0b4404           OR AX,word ptr [SI + 0x4]
1000:72af  8bd0             MOV DX,AX
1000:72b1  0b4406           OR AX,word ptr [SI + 0x6]
1000:72b4  749e             JZ 0x1000:7254
1000:72b6  0bc9             OR CX,CX
1000:72b8  7902             JNS 0x1000:72bc
1000:72ba  b32d             MOV BL,0x2d
LAB_1000_72bc:
1000:72bc  f7d1             NOT CX
1000:72be  f7c1f07f         TEST CX,0x7ff0
1000:72c2  f7d1             NOT CX
1000:72c4  749e             JZ 0x1000:7264
1000:72c6  53               PUSH BX
1000:72c7  9bd93ed90e       FSTCW word ptr [0xed9]
1000:72cc  90               NOP
1000:72cd  9b               WAIT
1000:72ce  50               PUSH AX
1000:72cf  a0d90e           MOV AL,[0xed9]
1000:72d2  a2db0e           MOV [0xedb],AL
1000:72d5  58               POP AX
1000:72d6  9b               WAIT
1000:72d7  d92edb0e         FLDCW word ptr [0xedb]
1000:72db  9b               WAIT
1000:72dc  dd04             FLD double ptr [SI]
1000:72de  9b               WAIT
1000:72df  d9c0             FLD ST0
1000:72e1  9b               WAIT
1000:72e2  db3c             FSTP extended double ptr [SI]
1000:72e4  90               NOP
1000:72e5  9b               WAIT
1000:72e6  33ff             XOR DI,DI
1000:72e8  bea70e           MOV SI,0xea7
1000:72eb  ac               LODSB SI
1000:72ec  8af8             MOV BH,AL
1000:72ee  ad               LODSW SI
1000:72ef  8bc8             MOV CX,AX
1000:72f1  ba104d           MOV DX,0x4d10
1000:72f4  f7e2             MUL DX
1000:72f6  91               XCHG AX,CX
1000:72f7  b04d             MOV AL,0x4d
1000:72f9  f6e4             MUL AH
1000:72fb  03c8             ADD CX,AX
1000:72fd  13d7             ADC DX,DI
1000:72ff  b09a             MOV AL,0x9a
1000:7301  f6e7             MUL BH
1000:7303  03c8             ADD CX,AX
1000:7305  13fa             ADC DI,DX
1000:7307  81e9f412         SUB CX,0x12f4
1000:730b  81df4313         SBB DI,0x1343
1000:730f  57               PUSH DI
1000:7310  f7df             NEG DI
1000:7312  bea00e           MOV SI,0xea0
1000:7315  e84005           CALL 0x1000:7858
1000:7318  bb4072           MOV BX,0x7240
1000:731b  5f               POP DI
1000:731c  9b               WAIT
1000:731d  2edb2f           FLD extended double ptr CS:[BX]
1000:7320  9b               WAIT
1000:7321  d8d9             FCOMP
1000:7323  9bdd3ed70e       FSTSW word ptr [0xed7]
1000:7328  90               NOP
1000:7329  9b               WAIT
1000:732a  f606d80e41       TEST byte ptr [0xed8],0x41
1000:732f  740b             JZ 0x1000:733c
1000:7331  47               INC DI
1000:7332  bb4a72           MOV BX,0x724a
1000:7335  9b               WAIT
1000:7336  2edb2f           FLD extended double ptr CS:[BX]
1000:7339  9b               WAIT
1000:733a  dec9             FMULP
LAB_1000_733c:
1000:733c  57               PUSH DI
1000:733d  9b               WAIT
1000:733e  db3c             FSTP extended double ptr [SI]
1000:7340  9b               WAIT
1000:7341  d92ed90e         FLDCW word ptr [0xed9]
1000:7345  90               NOP
1000:7346  9b               WAIT
1000:7347  ad               LODSW SI
1000:7348  97               XCHG AX,DI
1000:7349  ad               LODSW SI
1000:734a  95               XCHG AX,BP
1000:734b  ad               LODSW SI
1000:734c  92               XCHG AX,DX
1000:734d  ad               LODSW SI
1000:734e  93               XCHG AX,BX
1000:734f  ad               LODSW SI
1000:7350  91               XCHG AX,CX
1000:7351  81e9fe3f         SUB CX,0x3ffe
1000:7355  f7d9             NEG CX
1000:7357  8bf7             MOV SI,DI
1000:7359  33c0             XOR AX,AX
1000:735b  e30c             JCXZ 0x1000:7369
LAB_1000_735d:
1000:735d  d1eb             SHR BX,0x1
1000:735f  d1da             RCR DX,0x1
1000:7361  d1dd             RCR BP,0x1
1000:7363  d1de             RCR SI,0x1
1000:7365  d0dc             RCR AH,0x1
1000:7367  e2f4             LOOP 0x1000:735d
LAB_1000_7369:
1000:7369  81d69a03         ADC SI,0x39a
1000:736d  13e9             ADC BP,CX
1000:736f  13d1             ADC DX,CX
1000:7371  13d9             ADC BX,CX
1000:7373  bfad0e           MOV DI,0xead
1000:7376  b91000           MOV CX,0x10
LAB_1000_7379:
1000:7379  32c0             XOR AL,AL
1000:737b  51               PUSH CX
1000:737c  53               PUSH BX
1000:737d  52               PUSH DX
1000:737e  55               PUSH BP
1000:737f  56               PUSH SI
1000:7380  50               PUSH AX
1000:7381  d0e4             SHL AH,0x1
1000:7383  d1d6             RCL SI,0x1
1000:7385  d1d5             RCL BP,0x1
1000:7387  d1d2             RCL DX,0x1
1000:7389  d1d3             RCL BX,0x1
1000:738b  d0d0             RCL AL,0x1
1000:738d  d0e4             SHL AH,0x1
1000:738f  d1d6             RCL SI,0x1
1000:7391  d1d5             RCL BP,0x1
1000:7393  d1d2             RCL DX,0x1
1000:7395  d1d3             RCL BX,0x1
1000:7397  d0d0             RCL AL,0x1
1000:7399  59               POP CX
1000:739a  12e5             ADC AH,CH
1000:739c  59               POP CX
1000:739d  13f1             ADC SI,CX
1000:739f  59               POP CX
1000:73a0  13e9             ADC BP,CX
1000:73a2  59               POP CX
1000:73a3  13d1             ADC DX,CX
1000:73a5  59               POP CX
1000:73a6  13d9             ADC BX,CX
1000:73a8  1400             ADC AL,0x0
1000:73aa  d0e4             SHL AH,0x1
1000:73ac  d1d6             RCL SI,0x1
1000:73ae  d1d5             RCL BP,0x1
1000:73b0  d1d2             RCL DX,0x1
1000:73b2  d1d3             RCL BX,0x1
1000:73b4  d0d0             RCL AL,0x1
1000:73b6  59               POP CX
1000:73b7  0430             ADD AL,0x30
1000:73b9  aa               STOSB ES:DI
1000:73ba  e2bd             LOOP 0x1000:7379
1000:73bc  4f               DEC DI
1000:73bd  49               DEC CX
1000:73be  b030             MOV AL,0x30
1000:73c0  fd               STD
1000:73c1  f3ae             SCASB.REPE ES:DI
1000:73c3  fc               CLD
1000:73c4  83c112           ADD CX,0x12
1000:73c7  beac0e           MOV SI,0xeac
1000:73ca  880c             MOV byte ptr [SI],CL
1000:73cc  b80100           MOV AX,0x1
1000:73cf  5a               POP DX
1000:73d0  5b               POP BX
1000:73d1  07               POP ES
1000:73d2  c3               RET

; ==== lib_crt_1000_73d4 ====
1000:73d4  55               PUSH BP
1000:73d5  8bec             MOV BP,SP
1000:73d7  83ec34           SUB SP,0x34
1000:73da  56               PUSH SI
1000:73db  57               PUSH DI
1000:73dc  1e               PUSH DS
1000:73dd  c57606           LDS SI,[BP + 0x6]
1000:73e0  33c0             XOR AX,AX
1000:73e2  8946f2           MOV word ptr [BP + -0xe],AX
1000:73e5  8c5ef0           MOV word ptr [BP + -0x10],DS
1000:73e8  8976ee           MOV word ptr [BP + -0x12],SI
1000:73eb  8946ec           MOV word ptr [BP + -0x14],AX
1000:73ee  8946e8           MOV word ptr [BP + -0x18],AX
1000:73f1  8946ea           MOV word ptr [BP + -0x16],AX
1000:73f4  c746e61900       MOV word ptr [BP + -0x1a],0x19
1000:73f9  16               PUSH SS
1000:73fa  07               POP ES
1000:73fb  8d7ecc           LEA DI,[BP + -0x34]
LAB_1000_73fe:
1000:73fe  ac               LODSB SI
1000:73ff  3c20             CMP AL,0x20
1000:7401  74fb             JZ 0x1000:73fe
1000:7403  3c09             CMP AL,0x9
1000:7405  74f7             JZ 0x1000:73fe
1000:7407  3c0a             CMP AL,0xa
1000:7409  74f3             JZ 0x1000:73fe
1000:740b  3c0d             CMP AL,0xd
1000:740d  74ef             JZ 0x1000:73fe
1000:740f  0ac0             OR AL,AL
1000:7411  7503             JNZ 0x1000:7416
LAB_1000_7413:
1000:7413  e9ef01           JMP 0x1000:7605
LAB_1000_7416:
1000:7416  3c2b             CMP AL,0x2b
1000:7418  7409             JZ 0x1000:7423
1000:741a  3c2d             CMP AL,0x2d
1000:741c  7506             JNZ 0x1000:7424
1000:741e  c746ec0080       MOV word ptr [BP + -0x14],0x8000
LAB_1000_7423:
1000:7423  ac               LODSB SI
LAB_1000_7424:
1000:7424  3c30             CMP AL,0x30
1000:7426  7204             JC 0x1000:742c
1000:7428  3c39             CMP AL,0x39
1000:742a  7610             JBE 0x1000:743c
LAB_1000_742c:
1000:742c  3c2e             CMP AL,0x2e
1000:742e  75e3             JNZ 0x1000:7413
1000:7430  ac               LODSB SI
1000:7431  3c30             CMP AL,0x30
1000:7433  72de             JC 0x1000:7413
1000:7435  3c39             CMP AL,0x39
1000:7437  77da             JA 0x1000:7413
1000:7439  eb15             JMP 0x1000:7450
LAB_1000_743b:
1000:743b  ac               LODSB SI
LAB_1000_743c:
1000:743c  3c30             CMP AL,0x30
1000:743e  74fb             JZ 0x1000:743b
1000:7440  0ac0             OR AL,AL
1000:7442  7507             JNZ 0x1000:744b
LAB_1000_7444:
1000:7444  4e               DEC SI
1000:7445  8976ee           MOV word ptr [BP + -0x12],SI
1000:7448  e9be01           JMP 0x1000:7609
LAB_1000_744b:
1000:744b  3c2e             CMP AL,0x2e
1000:744d  7512             JNZ 0x1000:7461
LAB_1000_744f:
1000:744f  ac               LODSB SI
LAB_1000_7450:
1000:7450  ff4eea           DEC word ptr [BP + -0x16]
1000:7453  3c30             CMP AL,0x30
1000:7455  74f8             JZ 0x1000:744f
1000:7457  ff46ea           INC word ptr [BP + -0x16]
1000:745a  0ac0             OR AL,AL
1000:745c  74e6             JZ 0x1000:7444
1000:745e  eb2b             JMP 0x1000:748b
LAB_1000_7460:
1000:7460  ac               LODSB SI
LAB_1000_7461:
1000:7461  3c30             CMP AL,0x30
1000:7463  7221             JC 0x1000:7486
1000:7465  3c39             CMP AL,0x39
1000:7467  771d             JA 0x1000:7486
1000:7469  2c30             SUB AL,0x30
1000:746b  aa               STOSB ES:DI
1000:746c  ff4ee6           DEC word ptr [BP + -0x1a]
1000:746f  75ef             JNZ 0x1000:7460
LAB_1000_7471:
1000:7471  ac               LODSB SI
1000:7472  ff46ea           INC word ptr [BP + -0x16]
1000:7475  3c30             CMP AL,0x30
1000:7477  7204             JC 0x1000:747d
1000:7479  3c39             CMP AL,0x39
1000:747b  76f4             JBE 0x1000:7471
LAB_1000_747d:
1000:747d  ff4eea           DEC word ptr [BP + -0x16]
1000:7480  3c2e             CMP AL,0x2e
1000:7482  741a             JZ 0x1000:749e
1000:7484  eb21             JMP 0x1000:74a7
LAB_1000_7486:
1000:7486  3c2e             CMP AL,0x2e
1000:7488  751d             JNZ 0x1000:74a7
LAB_1000_748a:
1000:748a  ac               LODSB SI
LAB_1000_748b:
1000:748b  3c30             CMP AL,0x30
1000:748d  7218             JC 0x1000:74a7
1000:748f  3c39             CMP AL,0x39
1000:7491  7714             JA 0x1000:74a7
1000:7493  2c30             SUB AL,0x30
1000:7495  aa               STOSB ES:DI
1000:7496  ff4eea           DEC word ptr [BP + -0x16]
1000:7499  ff4ee6           DEC word ptr [BP + -0x1a]
1000:749c  75ec             JNZ 0x1000:748a
LAB_1000_749e:
1000:749e  ac               LODSB SI
1000:749f  3c30             CMP AL,0x30
1000:74a1  7204             JC 0x1000:74a7
1000:74a3  3c39             CMP AL,0x39
1000:74a5  76f7             JBE 0x1000:749e
LAB_1000_74a7:
1000:74a7  f75ee6           NEG word ptr [BP + -0x1a]
1000:74aa  8346e619         ADD word ptr [BP + -0x1a],0x19
1000:74ae  8d5cff           LEA BX,[SI + -0x1]
1000:74b1  895eee           MOV word ptr [BP + -0x12],BX
1000:74b4  33db             XOR BX,BX
1000:74b6  3c45             CMP AL,0x45
1000:74b8  740e             JZ 0x1000:74c8
1000:74ba  3c65             CMP AL,0x65
1000:74bc  740a             JZ 0x1000:74c8
1000:74be  3c44             CMP AL,0x44
1000:74c0  7406             JZ 0x1000:74c8
1000:74c2  3c64             CMP AL,0x64
1000:74c4  7402             JZ 0x1000:74c8
1000:74c6  eb52             JMP 0x1000:751a
LAB_1000_74c8:
1000:74c8  ac               LODSB SI
1000:74c9  3c2b             CMP AL,0x2b
1000:74cb  7409             JZ 0x1000:74d6
1000:74cd  3c2d             CMP AL,0x2d
1000:74cf  7506             JNZ 0x1000:74d7
1000:74d1  c746e8ffff       MOV word ptr [BP + -0x18],0xffff
LAB_1000_74d6:
1000:74d6  ac               LODSB SI
LAB_1000_74d7:
1000:74d7  3c30             CMP AL,0x30
1000:74d9  723f             JC 0x1000:751a
1000:74db  3c39             CMP AL,0x39
1000:74dd  773b             JA 0x1000:751a
1000:74df  83e830           SUB AX,0x30
1000:74e2  8bd8             MOV BX,AX
LAB_1000_74e4:
1000:74e4  ac               LODSB SI
1000:74e5  3c30             CMP AL,0x30
1000:74e7  7224             JC 0x1000:750d
1000:74e9  3c39             CMP AL,0x39
1000:74eb  7720             JA 0x1000:750d
1000:74ed  2c30             SUB AL,0x30
1000:74ef  81fb6606         CMP BX,0x666
1000:74f3  770c             JA 0x1000:7501
1000:74f5  d1e3             SHL BX,0x1
1000:74f7  03c3             ADD AX,BX
1000:74f9  d1e3             SHL BX,0x1
1000:74fb  d1e3             SHL BX,0x1
1000:74fd  03d8             ADD BX,AX
1000:74ff  79e3             JNS 0x1000:74e4
LAB_1000_7501:
1000:7501  bbff3f           MOV BX,0x3fff
LAB_1000_7504:
1000:7504  ac               LODSB SI
1000:7505  3c30             CMP AL,0x30
1000:7507  7204             JC 0x1000:750d
1000:7509  3c39             CMP AL,0x39
1000:750b  76f7             JBE 0x1000:7504
LAB_1000_750d:
1000:750d  335ee8           XOR BX,word ptr [BP + -0x18]
1000:7510  2b5ee8           SUB BX,word ptr [BP + -0x18]
1000:7513  015eea           ADD word ptr [BP + -0x16],BX
1000:7516  4e               DEC SI
1000:7517  8976ee           MOV word ptr [BP + -0x12],SI
LAB_1000_751a:
1000:751a  837ee600         CMP word ptr [BP + -0x1a],0x0
1000:751e  7503             JNZ 0x1000:7523
1000:7520  e9e600           JMP 0x1000:7609
LAB_1000_7523:
1000:7523  26c60500         MOV byte ptr ES:[DI],0x0
1000:7527  4f               DEC DI
1000:7528  837ee618         CMP word ptr [BP + -0x1a],0x18
1000:752c  7617             JBE 0x1000:7545
1000:752e  268a05           MOV AL,byte ptr ES:[DI]
1000:7531  26c60500         MOV byte ptr ES:[DI],0x0
1000:7535  ff4ee6           DEC word ptr [BP + -0x1a]
1000:7538  ff46ea           INC word ptr [BP + -0x16]
1000:753b  4f               DEC DI
1000:753c  3c05             CMP AL,0x5
1000:753e  7214             JC 0x1000:7554
1000:7540  26fe05           INC byte ptr ES:[DI]
1000:7543  eb15             JMP 0x1000:755a
LAB_1000_7545:
1000:7545  837eea00         CMP word ptr [BP + -0x16],0x0
1000:7549  740f             JZ 0x1000:755a
1000:754b  eb07             JMP 0x1000:7554
LAB_1000_754d:
1000:754d  4f               DEC DI
1000:754e  ff4ee6           DEC word ptr [BP + -0x1a]
1000:7551  ff46ea           INC word ptr [BP + -0x16]
LAB_1000_7554:
1000:7554  26803d00         CMP byte ptr ES:[DI],0x0
1000:7558  74f3             JZ 0x1000:754d
LAB_1000_755a:
1000:755a  16               PUSH SS
1000:755b  8d46cc           LEA AX,[BP + -0x34]
1000:755e  50               PUSH AX
1000:755f  ff76e6           PUSH word ptr [BP + -0x1a]
1000:7562  8d46f4           LEA AX,[BP + -0xc]
1000:7565  50               PUSH AX
1000:7566  e83f08           CALL 0x1000:7da8
1000:7569  8b46ea           MOV AX,word ptr [BP + -0x16]
1000:756c  0bc0             OR AX,AX
1000:756e  741e             JZ 0x1000:758e
1000:7570  3d5014           CMP AX,0x1450
1000:7573  7c03             JL 0x1000:7578
1000:7575  e9a300           JMP 0x1000:761b
LAB_1000_7578:
1000:7578  3db0eb           CMP AX,0xebb0
1000:757b  7f03             JG 0x1000:7580
1000:757d  e99500           JMP 0x1000:7615
LAB_1000_7580:
1000:7580  16               PUSH SS
1000:7581  8d46f4           LEA AX,[BP + -0xc]
1000:7584  50               PUSH AX
1000:7585  ff76ea           PUSH word ptr [BP + -0x16]
1000:7588  ff7604           PUSH word ptr [BP + 0x4]
1000:758b  e8c005           CALL 0x1000:7b4e
LAB_1000_758e:
1000:758e  8b46fc           MOV AX,word ptr [BP + -0x4]
1000:7591  8b5efa           MOV BX,word ptr [BP + -0x6]
1000:7594  8b4ef8           MOV CX,word ptr [BP + -0x8]
1000:7597  8b56f6           MOV DX,word ptr [BP + -0xa]
1000:759a  817ef40080       CMP word ptr [BP + -0xc],0x8000
1000:759f  721c             JC 0x1000:75bd
1000:75a1  7706             JA 0x1000:75a9
1000:75a3  f7c20100         TEST DX,0x1
1000:75a7  7414             JZ 0x1000:75bd
LAB_1000_75a9:
1000:75a9  83c201           ADD DX,0x1
1000:75ac  83d100           ADC CX,0x0
1000:75af  83d300           ADC BX,0x0
1000:75b2  83d000           ADC AX,0x0
1000:75b5  7306             JNC 0x1000:75bd
1000:75b7  80cc80           OR AH,0x80
1000:75ba  ff46fe           INC word ptr [BP + -0x2]
LAB_1000_75bd:
1000:75bd  8b76fe           MOV SI,word ptr [BP + -0x2]
1000:75c0  81feff7f         CMP SI,0x7fff
1000:75c4  7355             JNC 0x1000:761b
1000:75c6  0bf6             OR SI,SI
1000:75c8  750a             JNZ 0x1000:75d4
1000:75ca  8bf0             MOV SI,AX
1000:75cc  0bf3             OR SI,BX
1000:75ce  0bf1             OR SI,CX
1000:75d0  0bf2             OR SI,DX
1000:75d2  7441             JZ 0x1000:7615
LAB_1000_75d4:
1000:75d4  c5760e           LDS SI,[BP + 0xe]
1000:75d7  894406           MOV word ptr [SI + 0x6],AX
1000:75da  895c04           MOV word ptr [SI + 0x4],BX
1000:75dd  894c02           MOV word ptr [SI + 0x2],CX
1000:75e0  8914             MOV word ptr [SI],DX
1000:75e2  8b46fe           MOV AX,word ptr [BP + -0x2]
1000:75e5  0b46ec           OR AX,word ptr [BP + -0x14]
1000:75e8  894408           MOV word ptr [SI + 0x8],AX
LAB_1000_75eb:
1000:75eb  c5760a           LDS SI,[BP + 0xa]
1000:75ee  8b46ee           MOV AX,word ptr [BP + -0x12]
1000:75f1  8904             MOV word ptr [SI],AX
1000:75f3  8b46f0           MOV AX,word ptr [BP + -0x10]
1000:75f6  894402           MOV word ptr [SI + 0x2],AX
1000:75f9  8b46f2           MOV AX,word ptr [BP + -0xe]
1000:75fc  1f               POP DS
1000:75fd  5f               POP DI
1000:75fe  5e               POP SI
1000:75ff  8be5             MOV SP,BP
1000:7601  5d               POP BP
1000:7602  c20e00           RET 0xe
LAB_1000_7605:
1000:7605  834ef204         OR word ptr [BP + -0xe],0x4
LAB_1000_7609:
1000:7609  c47e0e           LES DI,[BP + 0xe]
1000:760c  33c0             XOR AX,AX
1000:760e  b90500           MOV CX,0x5
1000:7611  f3ab             STOSW.REP ES:DI
1000:7613  ebd6             JMP 0x1000:75eb
LAB_1000_7615:
1000:7615  834ef201         OR word ptr [BP + -0xe],0x1
1000:7619  ebee             JMP 0x1000:7609
LAB_1000_761b:
1000:761b  834ef202         OR word ptr [BP + -0xe],0x2
1000:761f  c5760e           LDS SI,[BP + 0xe]
1000:7622  b8ff7f           MOV AX,0x7fff
1000:7625  0b46ec           OR AX,word ptr [BP + -0x14]
1000:7628  894408           MOV word ptr [SI + 0x8],AX
1000:762b  c744060080       MOV word ptr [SI + 0x6],0x8000
1000:7630  33c0             XOR AX,AX
1000:7632  894404           MOV word ptr [SI + 0x4],AX
1000:7635  894402           MOV word ptr [SI + 0x2],AX
1000:7638  8904             MOV word ptr [SI],AX
1000:763a  ebaf             JMP 0x1000:75eb

; ==== lib_crt_1000_763c ====
1000:763c  55               PUSH BP
1000:763d  8bec             MOV BP,SP
1000:763f  57               PUSH DI
1000:7640  56               PUSH SI
1000:7641  1e               PUSH DS
1000:7642  8b4e0e           MOV CX,word ptr [BP + 0xe]
1000:7645  e327             JCXZ 0x1000:766e
1000:7647  8bd9             MOV BX,CX
1000:7649  c47e06           LES DI,[BP + 0x6]
1000:764c  8bf7             MOV SI,DI
1000:764e  33c0             XOR AX,AX
1000:7650  f2ae             SCASB.REPNE ES:DI
1000:7652  f7d9             NEG CX
1000:7654  03cb             ADD CX,BX
1000:7656  8bfe             MOV DI,SI
1000:7658  c5760a           LDS SI,[BP + 0xa]
1000:765b  f3a6             CMPSB.REPE ES:DI,SI
1000:765d  8a44ff           MOV AL,byte ptr [SI + -0x1]
1000:7660  33c9             XOR CX,CX
1000:7662  263a45ff         CMP AL,byte ptr ES:[DI + -0x1]
1000:7666  7704             JA 0x1000:766c
1000:7668  7404             JZ 0x1000:766e
1000:766a  49               DEC CX
1000:766b  49               DEC CX
LAB_1000_766c:
1000:766c  f7d1             NOT CX
LAB_1000_766e:
1000:766e  8bc1             MOV AX,CX
1000:7670  1f               POP DS
1000:7671  5e               POP SI
1000:7672  5f               POP DI
1000:7673  8be5             MOV SP,BP
1000:7675  5d               POP BP
1000:7676  cb               RETF

; ==== lib_crt_1000_7678 ====
1000:7678  45               INC BP
1000:7679  55               PUSH BP
1000:767a  8bec             MOV BP,SP
1000:767c  1e               PUSH DS
1000:767d  57               PUSH DI
1000:767e  56               PUSH SI
1000:767f  33ff             XOR DI,DI
1000:7681  393ee40d         CMP word ptr [0xde4],DI
1000:7685  7405             JZ 0x1000:768c
1000:7687  be300f           MOV SI,0xf30
1000:768a  eb09             JMP 0x1000:7695
LAB_1000_768c:
1000:768c  be0c0f           MOV SI,0xf0c
1000:768f  eb04             JMP 0x1000:7695
LAB_1000_7692:
1000:7692  83c60c           ADD SI,0xc
LAB_1000_7695:
1000:7695  3936ea0d         CMP word ptr [0xdea],SI
1000:7699  7211             JC 0x1000:76ac
1000:769b  1e               PUSH DS
1000:769c  56               PUSH SI
1000:769d  9a627e0010       CALLF 0x1000:7e62
1000:76a2  83c404           ADD SP,0x4
1000:76a5  40               INC AX
1000:76a6  74ea             JZ 0x1000:7692
1000:76a8  47               INC DI
1000:76a9  ebe7             JMP 0x1000:7692
LAB_1000_76ac:
1000:76ac  8bc7             MOV AX,DI
1000:76ae  5e               POP SI
1000:76af  5f               POP DI
1000:76b0  8d66fe           LEA SP,[BP + -0x2]
1000:76b3  1f               POP DS
1000:76b4  5d               POP BP
1000:76b5  4d               DEC BP
1000:76b6  cb               RETF

; ==== lib_dos_1000_76b8 ====
1000:76b8  8cd8             MOV AX,DS
1000:76ba  90               NOP
1000:76bb  45               INC BP
1000:76bc  55               PUSH BP
1000:76bd  8bec             MOV BP,SP
1000:76bf  1e               PUSH DS
1000:76c0  8ed8             MOV DS,AX
1000:76c2  8b5e06           MOV BX,word ptr [BP + 0x6]
1000:76c5  b468             MOV AH,0x68
1000:76c7  2ef70622050100   TEST word ptr CS:[0x522],0x1
1000:76ce  7407             JZ 0x1000:76d7
1000:76d0  9a6000f012       CALLF 0x12f0:0060
1000:76d5  eb02             JMP 0x1000:76d9
LAB_1000_76d7:
1000:76d7  cd21             INT 0x21
LAB_1000_76d9:
1000:76d9  e997b7           JMP 0x1000:2e73

; ==== lib_fp_1000_7858 ====
1000:7858  bb8c76           MOV BX,0x768c
1000:785b  0bff             OR DI,DI
1000:785d  7905             JNS 0x1000:7864
1000:785f  bb4a77           MOV BX,0x774a
1000:7862  f7df             NEG DI
LAB_1000_7864:
1000:7864  57               PUSH DI
LAB_1000_7865:
1000:7865  5f               POP DI
1000:7866  83c346           ADD BX,0x46
1000:7869  0bff             OR DI,DI
1000:786b  7427             JZ 0x1000:7894
1000:786d  8bc7             MOV AX,DI
1000:786f  d1ef             SHR DI,0x1
1000:7871  d1ef             SHR DI,0x1
1000:7873  d1ef             SHR DI,0x1
1000:7875  57               PUSH DI
1000:7876  83e007           AND AX,0x7
1000:7879  74ea             JZ 0x1000:7865
1000:787b  53               PUSH BX
1000:787c  d0e0             SHL AL,0x1
1000:787e  8ae0             MOV AH,AL
1000:7880  d0e0             SHL AL,0x1
1000:7882  d0e0             SHL AL,0x1
1000:7884  02c4             ADD AL,AH
1000:7886  32e4             XOR AH,AH
1000:7888  03d8             ADD BX,AX
1000:788a  9b               WAIT
1000:788b  2edb2f           FLD extended double ptr CS:[BX]
1000:788e  9b               WAIT
1000:788f  dec9             FMULP
1000:7891  5b               POP BX
1000:7892  ebd1             JMP 0x1000:7865
LAB_1000_7894:
1000:7894  c3               RET

; ==== lib_fp_1000_7b4e ====
1000:7b4e  55               PUSH BP
1000:7b4f  8bec             MOV BP,SP
1000:7b51  83ec06           SUB SP,0x6
1000:7b54  56               PUSH SI
1000:7b55  57               PUSH DI
1000:7b56  8b7e06           MOV DI,word ptr [BP + 0x6]
1000:7b59  bb3678           MOV BX,0x7836
1000:7b5c  0bff             OR DI,DI
1000:7b5e  747a             JZ 0x1000:7bda
1000:7b60  7905             JNS 0x1000:7b67
1000:7b62  bb9279           MOV BX,0x7992
1000:7b65  f7df             NEG DI
LAB_1000_7b67:
1000:7b67  c746faec7b       MOV word ptr [BP + -0x6],0x7bec
1000:7b6c  837e0400         CMP word ptr [BP + 0x4],0x0
1000:7b70  7520             JNZ 0x1000:7b92
1000:7b72  c746fae27b       MOV word ptr [BP + -0x6],0x7be2
1000:7b77  9bd97efe         FSTCW word ptr [BP + -0x2]
1000:7b7b  90               NOP
1000:7b7c  9b               WAIT
1000:7b7d  8b46fe           MOV AX,word ptr [BP + -0x2]
1000:7b80  83c838           OR AX,0x38
1000:7b83  8946fc           MOV word ptr [BP + -0x4],AX
1000:7b86  9b               WAIT
1000:7b87  d96efc           FLDCW word ptr [BP + -0x4]
1000:7b8a  c47608           LES SI,[BP + 0x8]
1000:7b8d  9b               WAIT
1000:7b8e  26db6c02         FLD extended double ptr ES:[SI + 0x2]
LAB_1000_7b92:
1000:7b92  57               PUSH DI
LAB_1000_7b93:
1000:7b93  5f               POP DI
1000:7b94  83c354           ADD BX,0x54
1000:7b97  0bff             OR DI,DI
1000:7b99  7423             JZ 0x1000:7bbe
1000:7b9b  8bc7             MOV AX,DI
1000:7b9d  d1ef             SHR DI,0x1
1000:7b9f  d1ef             SHR DI,0x1
1000:7ba1  d1ef             SHR DI,0x1
1000:7ba3  57               PUSH DI
1000:7ba4  83e007           AND AX,0x7
1000:7ba7  74ea             JZ 0x1000:7b93
1000:7ba9  53               PUSH BX
1000:7baa  d0e0             SHL AL,0x1
1000:7bac  d0e0             SHL AL,0x1
1000:7bae  8ae0             MOV AH,AL
1000:7bb0  d0e0             SHL AL,0x1
1000:7bb2  02c4             ADD AL,AH
1000:7bb4  32e4             XOR AH,AH
1000:7bb6  03d8             ADD BX,AX
1000:7bb8  ff66fa           JMP word ptr [BP + -0x6]
LAB_1000_7bbb:
1000:7bbb  5b               POP BX
1000:7bbc  ebd5             JMP 0x1000:7b93
LAB_1000_7bbe:
1000:7bbe  837e0400         CMP word ptr [BP + 0x4],0x0
1000:7bc2  7516             JNZ 0x1000:7bda
1000:7bc4  9bdbe2           FCLEX
1000:7bc7  9b               WAIT
1000:7bc8  d96efe           FLDCW word ptr [BP + -0x2]
1000:7bcb  c47608           LES SI,[BP + 0x8]
1000:7bce  9b               WAIT
1000:7bcf  26db7c02         FSTP extended double ptr ES:[SI + 0x2]
1000:7bd3  26c7040000       MOV word ptr ES:[SI],0x0
1000:7bd8  90               NOP
1000:7bd9  9b               WAIT
LAB_1000_7bda:
1000:7bda  5f               POP DI
1000:7bdb  5e               POP SI
1000:7bdc  8be5             MOV SP,BP
1000:7bde  5d               POP BP
1000:7bdf  c20800           RET 0x8
LAB_1000_7be2:
1000:7be2  9b               WAIT
1000:7be3  2edb6f02         FLD extended double ptr CS:[BX + 0x2]
1000:7be7  9b               WAIT
1000:7be8  dec9             FMULP
1000:7bea  ebcf             JMP 0x1000:7bbb

; ==== lib_crt_1000_7da8 ====
1000:7da8  55               PUSH BP
1000:7da9  8bec             MOV BP,SP
1000:7dab  83ec0c           SUB SP,0xc
1000:7dae  56               PUSH SI
1000:7daf  57               PUSH DI
1000:7db0  8b4606           MOV AX,word ptr [BP + 0x6]
1000:7db3  8946f4           MOV word ptr [BP + -0xc],AX
1000:7db6  c47608           LES SI,[BP + 0x8]
1000:7db9  33c0             XOR AX,AX
1000:7dbb  8bf8             MOV DI,AX
1000:7dbd  8bd8             MOV BX,AX
1000:7dbf  8bc8             MOV CX,AX
1000:7dc1  8bd0             MOV DX,AX
1000:7dc3  268a14           MOV DL,byte ptr ES:[SI]
1000:7dc6  46               INC SI
1000:7dc7  eb3a             JMP 0x1000:7e03
LAB_1000_7dc9:
1000:7dc9  897efe           MOV word ptr [BP + -0x2],DI
1000:7dcc  8946fc           MOV word ptr [BP + -0x4],AX
1000:7dcf  895efa           MOV word ptr [BP + -0x6],BX
1000:7dd2  894ef8           MOV word ptr [BP + -0x8],CX
1000:7dd5  8956f6           MOV word ptr [BP + -0xa],DX
1000:7dd8  e87b00           CALL 0x1000:7e56
1000:7ddb  e87800           CALL 0x1000:7e56
1000:7dde  0356f6           ADD DX,word ptr [BP + -0xa]
1000:7de1  134ef8           ADC CX,word ptr [BP + -0x8]
1000:7de4  135efa           ADC BX,word ptr [BP + -0x6]
1000:7de7  1346fc           ADC AX,word ptr [BP + -0x4]
1000:7dea  137efe           ADC DI,word ptr [BP + -0x2]
1000:7ded  e86600           CALL 0x1000:7e56
1000:7df0  260214           ADD DL,byte ptr ES:[SI]
1000:7df3  46               INC SI
1000:7df4  80d600           ADC DH,0x0
1000:7df7  83d100           ADC CX,0x0
1000:7dfa  83d300           ADC BX,0x0
1000:7dfd  83d000           ADC AX,0x0
1000:7e00  83d700           ADC DI,0x0
LAB_1000_7e03:
1000:7e03  ff4ef4           DEC word ptr [BP + -0xc]
1000:7e06  75c1             JNZ 0x1000:7dc9
1000:7e08  be4e40           MOV SI,0x404e
1000:7e0b  eb0d             JMP 0x1000:7e1a
LAB_1000_7e0d:
1000:7e0d  8bf8             MOV DI,AX
1000:7e0f  8bc3             MOV AX,BX
1000:7e11  8bd9             MOV BX,CX
1000:7e13  8bca             MOV CX,DX
1000:7e15  33d2             XOR DX,DX
1000:7e17  83ee10           SUB SI,0x10
LAB_1000_7e1a:
1000:7e1a  0bff             OR DI,DI
1000:7e1c  74ef             JZ 0x1000:7e0d
1000:7e1e  780f             JS 0x1000:7e2f
LAB_1000_7e20:
1000:7e20  d1e2             SHL DX,0x1
1000:7e22  d1d1             RCL CX,0x1
1000:7e24  d1d3             RCL BX,0x1
1000:7e26  d1d0             RCL AX,0x1
1000:7e28  d1d7             RCL DI,0x1
1000:7e2a  4e               DEC SI
1000:7e2b  0bff             OR DI,DI
1000:7e2d  79f1             JNS 0x1000:7e20
LAB_1000_7e2f:
1000:7e2f  56               PUSH SI
1000:7e30  8b7604           MOV SI,word ptr [BP + 0x4]
1000:7e33  368f440a         POP word ptr SS:[SI + 0xa]
1000:7e37  36897c08         MOV word ptr SS:[SI + 0x8],DI
1000:7e3b  36894406         MOV word ptr SS:[SI + 0x6],AX
1000:7e3f  36895c04         MOV word ptr SS:[SI + 0x4],BX
1000:7e43  36894c02         MOV word ptr SS:[SI + 0x2],CX
1000:7e47  368914           MOV word ptr SS:[SI],DX
1000:7e4a  8bc6             MOV AX,SI
1000:7e4c  8cd2             MOV DX,SS
1000:7e4e  5f               POP DI
1000:7e4f  5e               POP SI
1000:7e50  8be5             MOV SP,BP
1000:7e52  5d               POP BP
1000:7e53  c20800           RET 0x8

; ==== lib_crt_1000_7e56 ====
1000:7e56  d1e2             SHL DX,0x1
1000:7e58  d1d1             RCL CX,0x1
1000:7e5a  d1d3             RCL BX,0x1
1000:7e5c  d1d0             RCL AX,0x1
1000:7e5e  d1d7             RCL DI,0x1
1000:7e60  c3               RET

; ==== lib_crt_1000_7e62 ====
1000:7e62  45               INC BP
1000:7e63  55               PUSH BP
1000:7e64  8bec             MOV BP,SP
1000:7e66  1e               PUSH DS
1000:7e67  83ec14           SUB SP,0x14
1000:7e6a  57               PUSH DI
1000:7e6b  56               PUSH SI
1000:7e6c  bfffff           MOV DI,0xffff
1000:7e6f  8b4606           MOV AX,word ptr [BP + 0x6]
1000:7e72  8bf0             MOV SI,AX
1000:7e74  8bd8             MOV BX,AX
1000:7e76  f6470a40         TEST byte ptr [BX + 0xa],0x40
1000:7e7a  7408             JZ 0x1000:7e84
1000:7e7c  c6470a00         MOV byte ptr [BX + 0xa],0x0
1000:7e80  e9d500           JMP 0x1000:7f58
LAB_1000_7e84:
1000:7e84  f6440a83         TEST byte ptr [SI + 0xa],0x83
1000:7e88  7503             JNZ 0x1000:7e8d
1000:7e8a  e9c700           JMP 0x1000:7f54
LAB_1000_7e8d:
1000:7e8d  1e               PUSH DS
1000:7e8e  56               PUSH SI
1000:7e8f  e8bae3           CALL 0x1000:624c
1000:7e92  83c404           ADD SP,0x4
1000:7e95  8bf8             MOV DI,AX
1000:7e97  8bde             MOV BX,SI
1000:7e99  81eb0c0f         SUB BX,0xf0c
1000:7e9d  8b870010         MOV AX,word ptr [BX + 0x1000]
1000:7ea1  8946fc           MOV word ptr [BP + -0x4],AX
1000:7ea4  1e               PUSH DS
1000:7ea5  56               PUSH SI
1000:7ea6  e8bb00           CALL 0x1000:7f64
1000:7ea9  83c404           ADD SP,0x4
1000:7eac  8a440b           MOV AL,byte ptr [SI + 0xb]
1000:7eaf  2ae4             SUB AH,AH
1000:7eb1  8946ea           MOV word ptr [BP + -0x16],AX
1000:7eb4  3b06100c         CMP AX,word ptr [0xc10]
1000:7eb8  7e18             JLE 0x1000:7ed2
1000:7eba  33c0             XOR AX,AX
1000:7ebc  50               PUSH AX
1000:7ebd  ff76ea           PUSH word ptr [BP + -0x16]
1000:7ec0  9aff600010       CALLF 0x1000:60ff
1000:7ec5  83c404           ADD SP,0x4
1000:7ec8  0bc0             OR AX,AX
1000:7eca  7d18             JGE 0x1000:7ee4
LAB_1000_7ecc:
1000:7ecc  b80100           MOV AX,0x1
1000:7ecf  eb15             JMP 0x1000:7ee6
LAB_1000_7ed2:
1000:7ed2  8a440b           MOV AL,byte ptr [SI + 0xb]
1000:7ed5  2ae4             SUB AH,AH
1000:7ed7  50               PUSH AX
1000:7ed8  9ac4340010       CALLF 0x1000:34c4
1000:7edd  83c402           ADD SP,0x2
1000:7ee0  0bc0             OR AX,AX
1000:7ee2  7ce8             JL 0x1000:7ecc
LAB_1000_7ee4:
1000:7ee4  33c0             XOR AX,AX
LAB_1000_7ee6:
1000:7ee6  8946ec           MOV word ptr [BP + -0x14],AX
1000:7ee9  0bc0             OR AX,AX
1000:7eeb  7564             JNZ 0x1000:7f51
1000:7eed  3946fc           CMP word ptr [BP + -0x4],AX
1000:7ef0  7462             JZ 0x1000:7f54
1000:7ef2  b8ea0e           MOV AX,0xeea
1000:7ef5  1e               PUSH DS
1000:7ef6  50               PUSH AX
1000:7ef7  8d4ef2           LEA CX,[BP + -0xe]
1000:7efa  16               PUSH SS
1000:7efb  51               PUSH CX
1000:7efc  9a2e700010       CALLF 0x1000:702e
1000:7f01  83c408           ADD SP,0x8
1000:7f04  8d46f4           LEA AX,[BP + -0xc]
1000:7f07  8946ee           MOV word ptr [BP + -0x12],AX
1000:7f0a  8c56f0           MOV word ptr [BP + -0x10],SS
1000:7f0d  807ef25c         CMP byte ptr [BP + -0xe],0x5c
1000:7f11  7415             JZ 0x1000:7f28
1000:7f13  b8ec0e           MOV AX,0xeec
1000:7f16  1e               PUSH DS
1000:7f17  50               PUSH AX
1000:7f18  8d46f2           LEA AX,[BP + -0xe]
1000:7f1b  16               PUSH SS
1000:7f1c  50               PUSH AX
1000:7f1d  9a9c7f0010       CALLF 0x1000:7f9c
1000:7f22  83c408           ADD SP,0x8
1000:7f25  eb04             JMP 0x1000:7f2b
LAB_1000_7f28:
1000:7f28  ff4eee           DEC word ptr [BP + -0x12]
LAB_1000_7f2b:
1000:7f2b  b80a00           MOV AX,0xa
1000:7f2e  50               PUSH AX
1000:7f2f  ff76f0           PUSH word ptr [BP + -0x10]
1000:7f32  ff76ee           PUSH word ptr [BP + -0x12]
1000:7f35  ff76fc           PUSH word ptr [BP + -0x4]
1000:7f38  9af07f0010       CALLF 0x1000:7ff0
1000:7f3d  83c408           ADD SP,0x8
1000:7f40  8d46f2           LEA AX,[BP + -0xe]
1000:7f43  16               PUSH SS
1000:7f44  50               PUSH AX
1000:7f45  9a42100010       CALLF 0x1000:1042
1000:7f4a  83c404           ADD SP,0x4
1000:7f4d  0bc0             OR AX,AX
1000:7f4f  7403             JZ 0x1000:7f54
LAB_1000_7f51:
1000:7f51  bfffff           MOV DI,0xffff
LAB_1000_7f54:
1000:7f54  c6440a00         MOV byte ptr [SI + 0xa],0x0
LAB_1000_7f58:
1000:7f58  8bc7             MOV AX,DI
1000:7f5a  5e               POP SI
1000:7f5b  5f               POP DI
1000:7f5c  8d66fe           LEA SP,[BP + -0x2]
1000:7f5f  1f               POP DS
1000:7f60  5d               POP BP
1000:7f61  4d               DEC BP
1000:7f62  cb               RETF

; ==== lib_crt_1000_7f64 ====
1000:7f64  55               PUSH BP
1000:7f65  8bec             MOV BP,SP
1000:7f67  56               PUSH SI
1000:7f68  8b7604           MOV SI,word ptr [BP + 0x4]
1000:7f6b  8a440a           MOV AL,byte ptr [SI + 0xa]
1000:7f6e  a883             TEST AL,0x83
1000:7f70  7426             JZ 0x1000:7f98
1000:7f72  a808             TEST AL,0x8
1000:7f74  7422             JZ 0x1000:7f98
1000:7f76  ff7408           PUSH word ptr [SI + 0x8]
1000:7f79  ff7406           PUSH word ptr [SI + 0x6]
1000:7f7c  9a049a0010       CALLF 0x1000:9a04
1000:7f81  83c404           ADD SP,0x4
1000:7f84  80640af7         AND byte ptr [SI + 0xa],0xf7
1000:7f88  33c0             XOR AX,AX
1000:7f8a  894406           MOV word ptr [SI + 0x6],AX
1000:7f8d  894408           MOV word ptr [SI + 0x8],AX
1000:7f90  8904             MOV word ptr [SI],AX
1000:7f92  894402           MOV word ptr [SI + 0x2],AX
1000:7f95  894404           MOV word ptr [SI + 0x4],AX
LAB_1000_7f98:
1000:7f98  5e               POP SI
1000:7f99  5d               POP BP
1000:7f9a  c3               RET

; ==== lib_crt_1000_7f9c ====
1000:7f9c  55               PUSH BP
1000:7f9d  8bec             MOV BP,SP
1000:7f9f  8bd7             MOV DX,DI
1000:7fa1  8bde             MOV BX,SI
1000:7fa3  1e               PUSH DS
1000:7fa4  c47e06           LES DI,[BP + 0x6]
1000:7fa7  33c0             XOR AX,AX
1000:7fa9  b9ffff           MOV CX,0xffff
1000:7fac  f2ae             SCASB.REPNE ES:DI
1000:7fae  8d75ff           LEA SI,[DI + -0x1]
1000:7fb1  c47e0a           LES DI,[BP + 0xa]
1000:7fb4  b9ffff           MOV CX,0xffff
1000:7fb7  f2ae             SCASB.REPNE ES:DI
1000:7fb9  f7d1             NOT CX
1000:7fbb  7403             JZ 0x1000:7fc0
1000:7fbd  2bf9             SUB DI,CX
1000:7fbf  41               INC CX
LAB_1000_7fc0:
1000:7fc0  2bf9             SUB DI,CX
1000:7fc2  8cc0             MOV AX,ES
1000:7fc4  8ed8             MOV DS,AX
1000:7fc6  8e4608           MOV ES,word ptr [BP + 0x8]
1000:7fc9  87fe             XCHG SI,DI
1000:7fcb  8b4606           MOV AX,word ptr [BP + 0x6]
1000:7fce  0bc9             OR CX,CX
1000:7fd0  7505             JNZ 0x1000:7fd7
1000:7fd2  a5               MOVSW ES:DI,SI
1000:7fd3  49               DEC CX
1000:7fd4  49               DEC CX
1000:7fd5  eb08             JMP 0x1000:7fdf
LAB_1000_7fd7:
1000:7fd7  f7c60100         TEST SI,0x1
1000:7fdb  7402             JZ 0x1000:7fdf
1000:7fdd  a4               MOVSB ES:DI,SI
1000:7fde  49               DEC CX
LAB_1000_7fdf:
1000:7fdf  d1e9             SHR CX,0x1
1000:7fe1  f3a5             MOVSW.REP ES:DI,SI
1000:7fe3  13c9             ADC CX,CX
1000:7fe5  f3a4             MOVSB.REP ES:DI,SI
1000:7fe7  8bf3             MOV SI,BX
1000:7fe9  8bfa             MOV DI,DX
1000:7feb  1f               POP DS
1000:7fec  8cc2             MOV DX,ES
1000:7fee  5d               POP BP
1000:7fef  cb               RETF

; ==== lib_crt_1000_7ff0 ====
1000:7ff0  55               PUSH BP
1000:7ff1  8bec             MOV BP,SP
1000:7ff3  56               PUSH SI
1000:7ff4  57               PUSH DI
1000:7ff5  b301             MOV BL,0x1
1000:7ff7  8b4e0c           MOV CX,word ptr [BP + 0xc]
1000:7ffa  8b4606           MOV AX,word ptr [BP + 0x6]
1000:7ffd  33d2             XOR DX,DX
1000:7fff  83f90a           CMP CX,0xa
1000:8002  7501             JNZ 0x1000:8005
1000:8004  99               CWD
LAB_1000_8005:
1000:8005  1e               PUSH DS
1000:8006  c57e08           LDS DI,[BP + 0x8]
1000:8009  e90d00           JMP 0x1000:8019

; ==== lib_crt_1000_800c ====
1000:800c  8b4e0e           MOV CX,word ptr [BP + 0xe]
1000:800f  8b4606           MOV AX,word ptr [BP + 0x6]
1000:8012  8b5608           MOV DX,word ptr [BP + 0x8]
1000:8015  1e               PUSH DS
1000:8016  c57e0a           LDS DI,[BP + 0xa]
LAB_1000_8019:
1000:8019  57               PUSH DI
1000:801a  1e               PUSH DS
1000:801b  07               POP ES
1000:801c  fc               CLD
1000:801d  93               XCHG AX,BX
1000:801e  0ac0             OR AL,AL
1000:8020  7413             JZ 0x1000:8035
1000:8022  83f90a           CMP CX,0xa
1000:8025  750e             JNZ 0x1000:8035
1000:8027  0bd2             OR DX,DX
1000:8029  790a             JNS 0x1000:8035
1000:802b  b02d             MOV AL,0x2d
1000:802d  aa               STOSB ES:DI
1000:802e  f7db             NEG BX
1000:8030  83d200           ADC DX,0x0
1000:8033  f7da             NEG DX
LAB_1000_8035:
1000:8035  8bf7             MOV SI,DI
LAB_1000_8037:
1000:8037  92               XCHG AX,DX
1000:8038  33d2             XOR DX,DX
1000:803a  0bc0             OR AX,AX
1000:803c  7402             JZ 0x1000:8040
1000:803e  f7f1             DIV CX
LAB_1000_8040:
1000:8040  93               XCHG AX,BX
1000:8041  f7f1             DIV CX
1000:8043  92               XCHG AX,DX
1000:8044  87d3             XCHG BX,DX
1000:8046  0430             ADD AL,0x30
1000:8048  3c39             CMP AL,0x39
1000:804a  7602             JBE 0x1000:804e
1000:804c  0427             ADD AL,0x27
LAB_1000_804e:
1000:804e  aa               STOSB ES:DI
1000:804f  8bc2             MOV AX,DX
1000:8051  0bc3             OR AX,BX
1000:8053  75e2             JNZ 0x1000:8037
1000:8055  8805             MOV byte ptr [DI],AL
LAB_1000_8057:
1000:8057  4f               DEC DI
1000:8058  ac               LODSB SI
1000:8059  8605             XCHG byte ptr [DI],AL
1000:805b  8844ff           MOV byte ptr [SI + -0x1],AL
1000:805e  8d4401           LEA AX,[SI + 0x1]
1000:8061  3bc7             CMP AX,DI
1000:8063  72f2             JC 0x1000:8057
1000:8065  8cda             MOV DX,DS
1000:8067  58               POP AX
1000:8068  1f               POP DS
1000:8069  5f               POP DI
1000:806a  5e               POP SI
1000:806b  8be5             MOV SP,BP
1000:806d  5d               POP BP
1000:806e  cb               RETF

; ==== lib_crt_1000_8070 ====
1000:8070  55               PUSH BP
1000:8071  8bec             MOV BP,SP
1000:8073  56               PUSH SI
1000:8074  57               PUSH DI
1000:8075  b301             MOV BL,0x1
1000:8077  e992ff           JMP 0x1000:800c

; ==== lib_crt_1000_807a ====
1000:807a  45               INC BP
1000:807b  55               PUSH BP
1000:807c  8bec             MOV BP,SP
1000:807e  1e               PUSH DS
1000:807f  b80100           MOV AX,0x1
1000:8082  50               PUSH AX
1000:8083  2bc0             SUB AX,AX
1000:8085  50               PUSH AX
1000:8086  50               PUSH AX
1000:8087  ff7606           PUSH word ptr [BP + 0x6]
1000:808a  9aea050010       CALLF 0x1000:05ea
1000:808f  8d66fe           LEA SP,[BP + -0x2]
1000:8092  1f               POP DS
1000:8093  5d               POP BP
1000:8094  4d               DEC BP
1000:8095  cb               RETF

; ==== lib_crt_1000_8096 ====
1000:8096  55               PUSH BP
1000:8097  8bec             MOV BP,SP
1000:8099  8cd9             MOV CX,DS
1000:809b  c55e06           LDS BX,[BP + 0x6]
1000:809e  8bd3             MOV DX,BX
1000:80a0  eb0b             JMP 0x1000:80ad
LAB_1000_80a2:
1000:80a2  2c41             SUB AL,0x41
1000:80a4  3c1a             CMP AL,0x1a
1000:80a6  7304             JNC 0x1000:80ac
1000:80a8  0461             ADD AL,0x61
1000:80aa  8807             MOV byte ptr [BX],AL
LAB_1000_80ac:
1000:80ac  43               INC BX
LAB_1000_80ad:
1000:80ad  8a07             MOV AL,byte ptr [BX]
1000:80af  0ac0             OR AL,AL
1000:80b1  75ef             JNZ 0x1000:80a2
1000:80b3  92               XCHG AX,DX
1000:80b4  8cda             MOV DX,DS
1000:80b6  8ed9             MOV DS,CX
1000:80b8  5d               POP BP
1000:80b9  cb               RETF

; ==== lib_ios_1000_80ba ====
1000:80ba  55               PUSH BP
1000:80bb  8bec             MOV BP,SP
1000:80bd  ff7608           PUSH word ptr [BP + 0x8]
1000:80c0  ff7606           PUSH word ptr [BP + 0x6]
1000:80c3  9a22150010       CALLF 0x1000:1522
1000:80c8  f6460a01         TEST byte ptr [BP + 0xa],0x1
1000:80cc  740b             JZ 0x1000:80d9
1000:80ce  ff7608           PUSH word ptr [BP + 0x8]
1000:80d1  ff7606           PUSH word ptr [BP + 0x6]
1000:80d4  9aa4830010       CALLF 0x1000:83a4
LAB_1000_80d9:
1000:80d9  8b4606           MOV AX,word ptr [BP + 0x6]
1000:80dc  8b5608           MOV DX,word ptr [BP + 0x8]
1000:80df  8be5             MOV SP,BP
1000:80e1  5d               POP BP
1000:80e2  ca0600           RETF 0x6

; ==== lib_crt_1000_80e6 ====
1000:80e6  55               PUSH BP
1000:80e7  8bec             MOV BP,SP
1000:80e9  ff7608           PUSH word ptr [BP + 0x8]
1000:80ec  ff7606           PUSH word ptr [BP + 0x6]
1000:80ef  9a601b0010       CALLF 0x1000:1b60
1000:80f4  f6460a01         TEST byte ptr [BP + 0xa],0x1
1000:80f8  740b             JZ 0x1000:8105
1000:80fa  ff7608           PUSH word ptr [BP + 0x8]
1000:80fd  ff7606           PUSH word ptr [BP + 0x6]
1000:8100  9aa4830010       CALLF 0x1000:83a4
LAB_1000_8105:
1000:8105  8b4606           MOV AX,word ptr [BP + 0x6]
1000:8108  8b5608           MOV DX,word ptr [BP + 0x8]
1000:810b  8be5             MOV SP,BP
1000:810d  5d               POP BP
1000:810e  ca0600           RETF 0x6

; ==== lib_ios_1000_8112 ====
1000:8112  55               PUSH BP
1000:8113  8bec             MOV BP,SP
1000:8115  83ec04           SUB SP,0x4
1000:8118  ff7608           PUSH word ptr [BP + 0x8]
1000:811b  ff7606           PUSH word ptr [BP + 0x6]
1000:811e  9ae8220010       CALLF 0x1000:22e8
1000:8123  ff7608           PUSH word ptr [BP + 0x8]
1000:8126  ff7606           PUSH word ptr [BP + 0x6]
1000:8129  9a22150010       CALLF 0x1000:1522
1000:812e  f6460a01         TEST byte ptr [BP + 0xa],0x1
1000:8132  7410             JZ 0x1000:8144
1000:8134  8b4606           MOV AX,word ptr [BP + 0x6]
1000:8137  8b5608           MOV DX,word ptr [BP + 0x8]
1000:813a  2d0800           SUB AX,0x8
1000:813d  52               PUSH DX
1000:813e  50               PUSH AX
1000:813f  9aa4830010       CALLF 0x1000:83a4
LAB_1000_8144:
1000:8144  8b4606           MOV AX,word ptr [BP + 0x6]
1000:8147  8b5608           MOV DX,word ptr [BP + 0x8]
1000:814a  2d0800           SUB AX,0x8
1000:814d  8be5             MOV SP,BP
1000:814f  5d               POP BP
1000:8150  ca0600           RETF 0x6

; ==== lib_ios_1000_8154 ====
1000:8154  55               PUSH BP
1000:8155  8bec             MOV BP,SP
1000:8157  83ec04           SUB SP,0x4
1000:815a  ff7608           PUSH word ptr [BP + 0x8]
1000:815d  ff7606           PUSH word ptr [BP + 0x6]
1000:8160  9a52270010       CALLF 0x1000:2752
1000:8165  ff7608           PUSH word ptr [BP + 0x8]
1000:8168  ff7606           PUSH word ptr [BP + 0x6]
1000:816b  9a22150010       CALLF 0x1000:1522
1000:8170  f6460a01         TEST byte ptr [BP + 0xa],0x1
1000:8174  7410             JZ 0x1000:8186
1000:8176  8b4606           MOV AX,word ptr [BP + 0x6]
1000:8179  8b5608           MOV DX,word ptr [BP + 0x8]
1000:817c  2d0600           SUB AX,0x6
1000:817f  52               PUSH DX
1000:8180  50               PUSH AX
1000:8181  9aa4830010       CALLF 0x1000:83a4
LAB_1000_8186:
1000:8186  8b4606           MOV AX,word ptr [BP + 0x6]
1000:8189  8b5608           MOV DX,word ptr [BP + 0x8]
1000:818c  2d0600           SUB AX,0x6
1000:818f  8be5             MOV SP,BP
1000:8191  5d               POP BP
1000:8192  ca0600           RETF 0x6

; ==== lib_crt_1000_8196 ====
1000:8196  55               PUSH BP
1000:8197  8bec             MOV BP,SP
1000:8199  ff7608           PUSH word ptr [BP + 0x8]
1000:819c  ff7606           PUSH word ptr [BP + 0x6]
1000:819f  9adc490010       CALLF 0x1000:49dc
1000:81a4  f6460a01         TEST byte ptr [BP + 0xa],0x1
1000:81a8  740b             JZ 0x1000:81b5
1000:81aa  ff7608           PUSH word ptr [BP + 0x8]
1000:81ad  ff7606           PUSH word ptr [BP + 0x6]
1000:81b0  9aa4830010       CALLF 0x1000:83a4
LAB_1000_81b5:
1000:81b5  8b4606           MOV AX,word ptr [BP + 0x6]
1000:81b8  8b5608           MOV DX,word ptr [BP + 0x8]
1000:81bb  8be5             MOV SP,BP
1000:81bd  5d               POP BP
1000:81be  ca0600           RETF 0x6

; ==== lib_ios_1000_81c2 ====
1000:81c2  55               PUSH BP
1000:81c3  8bec             MOV BP,SP
1000:81c5  83ec04           SUB SP,0x4
1000:81c8  ff7608           PUSH word ptr [BP + 0x8]
1000:81cb  ff7606           PUSH word ptr [BP + 0x6]
1000:81ce  9ac0500010       CALLF 0x1000:50c0
1000:81d3  ff7608           PUSH word ptr [BP + 0x8]
1000:81d6  ff7606           PUSH word ptr [BP + 0x6]
1000:81d9  9a22150010       CALLF 0x1000:1522
1000:81de  f6460a01         TEST byte ptr [BP + 0xa],0x1
1000:81e2  7410             JZ 0x1000:81f4
1000:81e4  8b4606           MOV AX,word ptr [BP + 0x6]
1000:81e7  8b5608           MOV DX,word ptr [BP + 0x8]
1000:81ea  2d0800           SUB AX,0x8
1000:81ed  52               PUSH DX
1000:81ee  50               PUSH AX
1000:81ef  9aa4830010       CALLF 0x1000:83a4
LAB_1000_81f4:
1000:81f4  8b4606           MOV AX,word ptr [BP + 0x6]
1000:81f7  8b5608           MOV DX,word ptr [BP + 0x8]
1000:81fa  2d0800           SUB AX,0x8
1000:81fd  8be5             MOV SP,BP
1000:81ff  5d               POP BP
1000:8200  ca0600           RETF 0x6

; ==== FUN_1000_8204 ====
1000:8204  55               PUSH BP
1000:8205  8bec             MOV BP,SP
1000:8207  83ec04           SUB SP,0x4
1000:820a  ff7608           PUSH word ptr [BP + 0x8]
1000:820d  ff7606           PUSH word ptr [BP + 0x6]
1000:8210  9a52560010       CALLF 0x1000:5652
1000:8215  ff7608           PUSH word ptr [BP + 0x8]
1000:8218  ff7606           PUSH word ptr [BP + 0x6]
1000:821b  9a22150010       CALLF 0x1000:1522
1000:8220  f6460a01         TEST byte ptr [BP + 0xa],0x1
1000:8224  7410             JZ 0x1000:8236
1000:8226  8b4606           MOV AX,word ptr [BP + 0x6]
1000:8229  8b5608           MOV DX,word ptr [BP + 0x8]
1000:822c  2d0800           SUB AX,0x8
1000:822f  52               PUSH DX
1000:8230  50               PUSH AX
1000:8231  9aa4830010       CALLF 0x1000:83a4
LAB_1000_8236:
1000:8236  8b4606           MOV AX,word ptr [BP + 0x6]
1000:8239  8b5608           MOV DX,word ptr [BP + 0x8]
1000:823c  2d0800           SUB AX,0x8
1000:823f  8be5             MOV SP,BP
1000:8241  5d               POP BP
1000:8242  ca0600           RETF 0x6

; ==== lib_ios_1000_8246 ====
1000:8246  55               PUSH BP
1000:8247  8bec             MOV BP,SP
1000:8249  83ec04           SUB SP,0x4
1000:824c  ff7608           PUSH word ptr [BP + 0x8]
1000:824f  ff7606           PUSH word ptr [BP + 0x6]
1000:8252  9a2c590010       CALLF 0x1000:592c
1000:8257  ff7608           PUSH word ptr [BP + 0x8]
1000:825a  ff7606           PUSH word ptr [BP + 0x6]
1000:825d  9a22150010       CALLF 0x1000:1522
1000:8262  f6460a01         TEST byte ptr [BP + 0xa],0x1
1000:8266  7410             JZ 0x1000:8278
1000:8268  8b4606           MOV AX,word ptr [BP + 0x6]
1000:826b  8b5608           MOV DX,word ptr [BP + 0x8]
1000:826e  2d0600           SUB AX,0x6
1000:8271  52               PUSH DX
1000:8272  50               PUSH AX
1000:8273  9aa4830010       CALLF 0x1000:83a4
LAB_1000_8278:
1000:8278  8b4606           MOV AX,word ptr [BP + 0x6]
1000:827b  8b5608           MOV DX,word ptr [BP + 0x8]
1000:827e  2d0600           SUB AX,0x6
1000:8281  8be5             MOV SP,BP
1000:8283  5d               POP BP
1000:8284  ca0600           RETF 0x6

; ==== FUN_1000_8288 ====
1000:8288  55               PUSH BP
1000:8289  8bec             MOV BP,SP
1000:828b  83ec04           SUB SP,0x4
1000:828e  ff7608           PUSH word ptr [BP + 0x8]
1000:8291  ff7606           PUSH word ptr [BP + 0x6]
1000:8294  9ae25a0010       CALLF 0x1000:5ae2
1000:8299  ff7608           PUSH word ptr [BP + 0x8]
1000:829c  ff7606           PUSH word ptr [BP + 0x6]
1000:829f  9a22150010       CALLF 0x1000:1522
1000:82a4  f6460a01         TEST byte ptr [BP + 0xa],0x1
1000:82a8  7410             JZ 0x1000:82ba
1000:82aa  8b4606           MOV AX,word ptr [BP + 0x6]
1000:82ad  8b5608           MOV DX,word ptr [BP + 0x8]
1000:82b0  2d0600           SUB AX,0x6
1000:82b3  52               PUSH DX
1000:82b4  50               PUSH AX
1000:82b5  9aa4830010       CALLF 0x1000:83a4
LAB_1000_82ba:
1000:82ba  8b4606           MOV AX,word ptr [BP + 0x6]
1000:82bd  8b5608           MOV DX,word ptr [BP + 0x8]
1000:82c0  2d0600           SUB AX,0x6
1000:82c3  8be5             MOV SP,BP
1000:82c5  5d               POP BP
1000:82c6  ca0600           RETF 0x6

; ==== lib_crt_1000_82e2 ====
1000:82e2  c8040000         ENTER 0x4,0x0
1000:82e6  57               PUSH DI
1000:82e7  56               PUSH SI
1000:82e8  8b4608           MOV AX,word ptr [BP + 0x8]
1000:82eb  0b4606           OR AX,word ptr [BP + 0x6]
1000:82ee  7508             JNZ 0x1000:82f8
1000:82f0  83460601         ADD word ptr [BP + 0x6],0x1
1000:82f4  83560800         ADC word ptr [BP + 0x8],0x0
LAB_1000_82f8:
1000:82f8  8b760c           MOV SI,word ptr [BP + 0xc]
1000:82fb  8b7e0a           MOV DI,word ptr [BP + 0xa]
LAB_1000_82fe:
1000:82fe  8b460e           MOV AX,word ptr [BP + 0xe]
1000:8301  0bc6             OR AX,SI
1000:8303  7417             JZ 0x1000:831c
1000:8305  ff760e           PUSH word ptr [BP + 0xe]
1000:8308  56               PUSH SI
1000:8309  ff7608           PUSH word ptr [BP + 0x8]
1000:830c  ff7606           PUSH word ptr [BP + 0x6]
1000:830f  57               PUSH DI
1000:8310  9a9e8d0010       CALLF 0x1000:8d9e
1000:8315  8956fe           MOV word ptr [BP + -0x2],DX
1000:8318  0bd0             OR DX,AX
1000:831a  754a             JNZ 0x1000:8366
LAB_1000_831c:
1000:831c  f7c70080         TEST DI,0x8000
1000:8320  741e             JZ 0x1000:8340
1000:8322  a1440a           MOV AX,[0xa44]
1000:8325  0b06420a         OR AX,word ptr [0xa42]
1000:8329  7415             JZ 0x1000:8340
1000:832b  6a01             PUSH 0x1
1000:832d  ff7608           PUSH word ptr [BP + 0x8]
1000:8330  ff7606           PUSH word ptr [BP + 0x6]
1000:8333  ff1e420a         CALLF [0xa42]
1000:8337  83c406           ADD SP,0x6
LAB_1000_833a:
1000:833a  0bc0             OR AX,AX
1000:833c  75c0             JNZ 0x1000:82fe
1000:833e  eb2e             JMP 0x1000:836e
LAB_1000_8340:
1000:8340  a1400a           MOV AX,[0xa40]
1000:8343  0b063e0a         OR AX,word ptr [0xa3e]
1000:8347  740d             JZ 0x1000:8356
1000:8349  ff7606           PUSH word ptr [BP + 0x6]
1000:834c  ff1e3e0a         CALLF [0xa3e]
1000:8350  83c402           ADD SP,0x2
1000:8353  ebe5             JMP 0x1000:833a
LAB_1000_8356:
1000:8356  a1480a           MOV AX,[0xa48]
1000:8359  0b06460a         OR AX,word ptr [0xa46]
1000:835d  740f             JZ 0x1000:836e
1000:835f  ff1e460a         CALLF [0xa46]
1000:8363  eb99             JMP 0x1000:82fe
LAB_1000_8366:
1000:8366  8b56fe           MOV DX,word ptr [BP + -0x2]
1000:8369  5e               POP SI
1000:836a  5f               POP DI
1000:836b  c9               LEAVE
1000:836c  cb               RETF
LAB_1000_836e:
1000:836e  33c0             XOR AX,AX
1000:8370  99               CWD
1000:8371  5e               POP SI
1000:8372  5f               POP DI
1000:8373  c9               LEAVE
1000:8374  cb               RETF

; ==== operator_new ====
1000:8376  c8040000         ENTER 0x4,0x0
1000:837a  a14e0a           MOV AX,[0xa4e]
1000:837d  0b064c0a         OR AX,word ptr [0xa4c]
1000:8381  7409             JZ 0x1000:838c
1000:8383  a14c0a           MOV AX,[0xa4c]
1000:8386  8b164e0a         MOV DX,word ptr [0xa4e]
1000:838a  eb05             JMP 0x1000:8391
LAB_1000_838c:
1000:838c  9a72960010       CALLF 0x1000:9672
LAB_1000_8391:
1000:8391  52               PUSH DX
1000:8392  50               PUSH AX
1000:8393  6a00             PUSH 0x0
1000:8395  6a00             PUSH 0x0
1000:8397  ff7606           PUSH word ptr [BP + 0x6]
1000:839a  9ae2820010       CALLF 0x1000:82e2
1000:839f  83c40a           ADD SP,0xa
1000:83a2  c9               LEAVE
1000:83a3  cb               RETF

; ==== operator_delete ====
1000:83a4  55               PUSH BP
1000:83a5  8bec             MOV BP,SP
1000:83a7  8b4e06           MOV CX,word ptr [BP + 0x6]
1000:83aa  8b4608           MOV AX,word ptr [BP + 0x8]
1000:83ad  0bc1             OR AX,CX
1000:83af  740a             JZ 0x1000:83bb
1000:83b1  8b4608           MOV AX,word ptr [BP + 0x8]
1000:83b4  50               PUSH AX
1000:83b5  51               PUSH CX
1000:83b6  9a1c910010       CALLF 0x1000:911c
LAB_1000_83bb:
1000:83bb  c9               LEAVE
1000:83bc  cb               RETF

; ==== FUN_1000_83be ====
1000:83be  c8040000         ENTER 0x4,0x0
1000:83c2  a13e0a           MOV AX,[0xa3e]
1000:83c5  8b16400a         MOV DX,word ptr [0xa40]
1000:83c9  8bd8             MOV BX,AX
1000:83cb  8956fe           MOV word ptr [BP + -0x2],DX
1000:83ce  8b4606           MOV AX,word ptr [BP + 0x6]
1000:83d1  8b5608           MOV DX,word ptr [BP + 0x8]
1000:83d4  a33e0a           MOV [0xa3e],AX
1000:83d7  8916400a         MOV word ptr [0xa40],DX
1000:83db  8bc3             MOV AX,BX
1000:83dd  8b56fe           MOV DX,word ptr [BP + -0x2]
1000:83e0  c9               LEAVE
1000:83e1  cb               RETF

; ==== lib_shi_1000_83e2 ====
1000:83e2  c8040000         ENTER 0x4,0x0
1000:83e6  c45e06           LES BX,[BP + 0x6]
1000:83e9  26817f14adbe     CMP word ptr ES:[BX + 0x14],0xbead
1000:83ef  7413             JZ 0x1000:8404
1000:83f1  6a00             PUSH 0x0
1000:83f3  6a00             PUSH 0x0
1000:83f5  6a0a             PUSH 0xa
1000:83f7  9a83a00010       CALLF 0x1000:a083
1000:83fc  b8ffff           MOV AX,0xffff
1000:83ff  99               CWD
1000:8400  c9               LEAVE
1000:8401  ca0400           RETF 0x4
LAB_1000_8404:
1000:8404  1e               PUSH DS
1000:8405  8e5e08           MOV DS,word ptr [BP + 0x8]
1000:8408  33db             XOR BX,BX
1000:840a  e81100           CALL 0x1000:841e
1000:840d  8946fc           MOV word ptr [BP + -0x4],AX
1000:8410  8956fe           MOV word ptr [BP + -0x2],DX
1000:8413  1f               POP DS
1000:8414  8b46fc           MOV AX,word ptr [BP + -0x4]
1000:8417  8b56fe           MOV DX,word ptr [BP + -0x2]
1000:841a  c9               LEAVE
1000:841b  ca0400           RETF 0x4

; ==== lib_crt_1000_841e ====
1000:841e  c8120000         ENTER 0x12,0x0
1000:8422  53               PUSH BX
1000:8423  56               PUSH SI
1000:8424  8b471e           MOV AX,word ptr [BX + 0x1e]
1000:8427  8b5720           MOV DX,word ptr [BX + 0x20]
1000:842a  8946fc           MOV word ptr [BP + -0x4],AX
1000:842d  8956fe           MOV word ptr [BP + -0x2],DX
1000:8430  c746fa0000       MOV word ptr [BP + -0x6],0x0
LAB_1000_8435:
1000:8435  8b5efa           MOV BX,word ptr [BP + -0x6]
1000:8438  03db             ADD BX,BX
1000:843a  8b76ec           MOV SI,word ptr [BP + -0x14]
1000:843d  8b00             MOV AX,word ptr [BX + SI]
1000:843f  8946f8           MOV word ptr [BP + -0x8],AX
1000:8442  0bc0             OR AX,AX
1000:8444  7461             JZ 0x1000:84a7
1000:8446  837efa03         CMP word ptr [BP + -0x6],0x3
1000:844a  745b             JZ 0x1000:84a7
1000:844c  c746f40000       MOV word ptr [BP + -0xc],0x0
LAB_1000_8451:
1000:8451  8b5ef8           MOV BX,word ptr [BP + -0x8]
1000:8454  8b4708           MOV AX,word ptr [BX + 0x8]
1000:8457  8946f6           MOV word ptr [BP + -0xa],AX
1000:845a  c45f04           LES BX,[BX + 0x4]
1000:845d  26837f0a00       CMP word ptr ES:[BX + 0xa],0x0
1000:8462  752c             JNZ 0x1000:8490
1000:8464  895ef0           MOV word ptr [BP + -0x10],BX
1000:8467  8c46f2           MOV word ptr [BP + -0xe],ES
1000:846a  1e               PUSH DS
1000:846b  8e5ef2           MOV DS,word ptr [BP + -0xe]
1000:846e  33db             XOR BX,BX
1000:8470  b80100           MOV AX,0x1
1000:8473  e86604           CALL 0x1000:88dc
1000:8476  8946ee           MOV word ptr [BP + -0x12],AX
1000:8479  1f               POP DS
1000:847a  837eee00         CMP word ptr [BP + -0x12],0x0
1000:847e  7445             JZ 0x1000:84c5
1000:8480  8b46f8           MOV AX,word ptr [BP + -0x8]
1000:8483  3946f6           CMP word ptr [BP + -0xa],AX
1000:8486  7514             JNZ 0x1000:849c
1000:8488  c746f60000       MOV word ptr [BP + -0xa],0x0
1000:848d  eb0d             JMP 0x1000:849c
LAB_1000_8490:
1000:8490  837ef400         CMP word ptr [BP + -0xc],0x0
1000:8494  7506             JNZ 0x1000:849c
1000:8496  8b46f8           MOV AX,word ptr [BP + -0x8]
1000:8499  8946f4           MOV word ptr [BP + -0xc],AX
LAB_1000_849c:
1000:849c  8b46f6           MOV AX,word ptr [BP + -0xa]
1000:849f  8946f8           MOV word ptr [BP + -0x8],AX
1000:84a2  3b46f4           CMP AX,word ptr [BP + -0xc]
1000:84a5  75aa             JNZ 0x1000:8451
LAB_1000_84a7:
1000:84a7  ff46fa           INC word ptr [BP + -0x6]
1000:84aa  837efa05         CMP word ptr [BP + -0x6],0x5
1000:84ae  7285             JC 0x1000:8435
1000:84b0  8b5eec           MOV BX,word ptr [BP + -0x14]
1000:84b3  837f2a00         CMP word ptr [BX + 0x2a],0x0
1000:84b7  740c             JZ 0x1000:84c5
1000:84b9  8b472a           MOV AX,word ptr [BX + 0x2a]
1000:84bc  8946ee           MOV word ptr [BP + -0x12],AX
1000:84bf  b8ffff           MOV AX,0xffff
1000:84c2  ff56ee           CALL word ptr [BP + -0x12]
LAB_1000_84c5:
1000:84c5  8b46fc           MOV AX,word ptr [BP + -0x4]
1000:84c8  8b5eec           MOV BX,word ptr [BP + -0x14]
1000:84cb  8b56fe           MOV DX,word ptr [BP + -0x2]
1000:84ce  2b471e           SUB AX,word ptr [BX + 0x1e]
1000:84d1  1b5720           SBB DX,word ptr [BX + 0x20]
1000:84d4  5e               POP SI
1000:84d5  c9               LEAVE
1000:84d6  c3               RET

; ==== lib_shi_1000_84d8 ====
1000:84d8  c8060000         ENTER 0x6,0x0
1000:84dc  2bc0             SUB AX,AX
1000:84de  8946fc           MOV word ptr [BP + -0x4],AX
1000:84e1  8946fa           MOV word ptr [BP + -0x6],AX
1000:84e4  c45e0c           LES BX,[BP + 0xc]
1000:84e7  26817f14adbe     CMP word ptr ES:[BX + 0x14],0xbead
1000:84ed  7411             JZ 0x1000:8500
1000:84ef  50               PUSH AX
1000:84f0  50               PUSH AX
1000:84f1  6a0a             PUSH 0xa
LAB_1000_84f3:
1000:84f3  9a83a00010       CALLF 0x1000:a083
LAB_1000_84f8:
1000:84f8  b8ffff           MOV AX,0xffff
1000:84fb  99               CWD
1000:84fc  c9               LEAVE
1000:84fd  ca0a00           RETF 0xa
LAB_1000_8500:
1000:8500  c706640a0100     MOV word ptr [0xa64],0x1
1000:8506  8b4606           MOV AX,word ptr [BP + 0x6]
1000:8509  48               DEC AX
1000:850a  740a             JZ 0x1000:8516
1000:850c  48               DEC AX
1000:850d  7421             JZ 0x1000:8530
1000:850f  48               DEC AX
1000:8510  48               DEC AX
1000:8511  7415             JZ 0x1000:8528
1000:8513  ebe3             JMP 0x1000:84f8
LAB_1000_8516:
1000:8516  c746fe0100       MOV word ptr [BP + -0x2],0x1
1000:851b  26837f1800       CMP word ptr ES:[BX + 0x18],0x0
1000:8520  7513             JNZ 0x1000:8535
1000:8522  06               PUSH ES
1000:8523  53               PUSH BX
1000:8524  6a04             PUSH 0x4
1000:8526  ebcb             JMP 0x1000:84f3
LAB_1000_8528:
1000:8528  c746fe0000       MOV word ptr [BP + -0x2],0x0
1000:852d  eb06             JMP 0x1000:8535
LAB_1000_8530:
1000:8530  c746fe0200       MOV word ptr [BP + -0x2],0x2
LAB_1000_8535:
1000:8535  1e               PUSH DS
1000:8536  8e5e0e           MOV DS,word ptr [BP + 0xe]
LAB_1000_8539:
1000:8539  8b4608           MOV AX,word ptr [BP + 0x8]
1000:853c  8b560a           MOV DX,word ptr [BP + 0xa]
1000:853f  3956fc           CMP word ptr [BP + -0x4],DX
1000:8542  772c             JA 0x1000:8570
1000:8544  7205             JC 0x1000:854b
1000:8546  3946fa           CMP word ptr [BP + -0x6],AX
1000:8549  7325             JNC 0x1000:8570
LAB_1000_854b:
1000:854b  6a00             PUSH 0x0
1000:854d  ff361a00         PUSH word ptr [0x1a]
1000:8551  33db             XOR BX,BX
1000:8553  8b46fe           MOV AX,word ptr [BP + -0x2]
1000:8556  33d2             XOR DX,DX
1000:8558  e83702           CALL 0x1000:8792
1000:855b  0bd0             OR DX,AX
1000:855d  7411             JZ 0x1000:8570
1000:855f  bb1a00           MOV BX,0x1a
1000:8562  2bd2             SUB DX,DX
1000:8564  8b061a00         MOV AX,word ptr [0x1a]
1000:8568  0146fa           ADD word ptr [BP + -0x6],AX
1000:856b  1156fc           ADC word ptr [BP + -0x4],DX
1000:856e  ebc9             JMP 0x1000:8539
LAB_1000_8570:
1000:8570  1f               POP DS
1000:8571  8b46fa           MOV AX,word ptr [BP + -0x6]
1000:8574  8b56fc           MOV DX,word ptr [BP + -0x4]
1000:8577  c9               LEAVE
1000:8578  ca0a00           RETF 0xa

; ==== lib_shi_1000_857c ====
1000:857c  c80c0000         ENTER 0xc,0x0
1000:8580  53               PUSH BX
1000:8581  57               PUSH DI
1000:8582  56               PUSH SI
1000:8583  8bfb             MOV DI,BX
1000:8585  c746f40000       MOV word ptr [BP + -0xc],0x0
1000:858a  8b453c           MOV AX,word ptr [DI + 0x3c]
1000:858d  0b453a           OR AX,word ptr [DI + 0x3a]
1000:8590  7503             JNZ 0x1000:8595
1000:8592  e9cb00           JMP 0x1000:8660
LAB_1000_8595:
1000:8595  1e               PUSH DS
1000:8596  53               PUSH BX
1000:8597  9afc980010       CALLF 0x1000:98fc
1000:859c  8946fc           MOV word ptr [BP + -0x4],AX
1000:859f  8956fe           MOV word ptr [BP + -0x2],DX
1000:85a2  0bd2             OR DX,DX
1000:85a4  7403             JZ 0x1000:85a9
1000:85a6  e9a700           JMP 0x1000:8650
LAB_1000_85a9:
1000:85a9  3df0ff           CMP AX,0xfff0
1000:85ac  7203             JC 0x1000:85b1
1000:85ae  e99f00           JMP 0x1000:8650
LAB_1000_85b1:
1000:85b1  3d0020           CMP AX,0x2000
1000:85b4  7206             JC 0x1000:85bc
1000:85b6  be0020           MOV SI,0x2000
1000:85b9  eb03             JMP 0x1000:85be
LAB_1000_85bc:
1000:85bc  8bf0             MOV SI,AX
LAB_1000_85be:
1000:85be  1e               PUSH DS
1000:85bf  57               PUSH DI
1000:85c0  8bc6             MOV AX,SI
1000:85c2  2bd2             SUB DX,DX
1000:85c4  0346fc           ADD AX,word ptr [BP + -0x4]
1000:85c7  1356fe           ADC DX,word ptr [BP + -0x2]
1000:85ca  0bd2             OR DX,DX
1000:85cc  7505             JNZ 0x1000:85d3
1000:85ce  3df0ff           CMP AX,0xfff0
1000:85d1  7605             JBE 0x1000:85d8
LAB_1000_85d3:
1000:85d3  33d2             XOR DX,DX
1000:85d5  b8f0ff           MOV AX,0xfff0
LAB_1000_85d8:
1000:85d8  8946f6           MOV word ptr [BP + -0xa],AX
1000:85db  8956f8           MOV word ptr [BP + -0x8],DX
1000:85de  52               PUSH DX
1000:85df  50               PUSH AX
1000:85e0  8b4516           MOV AX,word ptr [DI + 0x16]
1000:85e3  80cc10           OR AH,0x10
1000:85e6  50               PUSH AX
1000:85e7  9abc980010       CALLF 0x1000:98bc
1000:85ec  0bc0             OR AX,AX
1000:85ee  7532             JNZ 0x1000:8622
1000:85f0  d1ee             SHR SI,0x1
1000:85f2  83fe0c           CMP SI,0xc
1000:85f5  73c7             JNC 0x1000:85be
1000:85f7  03f6             ADD SI,SI
1000:85f9  1e               PUSH DS
1000:85fa  57               PUSH DI
1000:85fb  6a02             PUSH 0x2
1000:85fd  9a83a00010       CALLF 0x1000:a083
1000:8602  0bc0             OR AX,AX
1000:8604  7410             JZ 0x1000:8616
1000:8606  1e               PUSH DS
1000:8607  57               PUSH DI
1000:8608  9afc980010       CALLF 0x1000:98fc
1000:860d  8946fc           MOV word ptr [BP + -0x4],AX
1000:8610  8956fe           MOV word ptr [BP + -0x2],DX
1000:8613  eba9             JMP 0x1000:85be
LAB_1000_8616:
1000:8616  837d0a01         CMP word ptr [DI + 0xa],0x1
1000:861a  1bc0             SBB AX,AX
1000:861c  40               INC AX
1000:861d  5e               POP SI
1000:861e  5f               POP DI
1000:861f  c9               LEAVE
1000:8620  c3               RET
LAB_1000_8622:
1000:8622  6a00             PUSH 0x0
1000:8624  6a0c             PUSH 0xc
1000:8626  8b46fc           MOV AX,word ptr [BP + -0x4]
1000:8629  8b56fe           MOV DX,word ptr [BP + -0x2]
1000:862c  2d4200           SUB AX,0x42
1000:862f  83da00           SBB DX,0x0
1000:8632  52               PUSH DX
1000:8633  50               PUSH AX
1000:8634  9ac0110010       CALLF 0x1000:11c0
1000:8639  8bf0             MOV SI,AX
1000:863b  03f0             ADD SI,AX
1000:863d  03f0             ADD SI,AX
1000:863f  c1e602           SHL SI,0x2
1000:8642  03f7             ADD SI,DI
1000:8644  83c642           ADD SI,0x42
1000:8647  8b46fc           MOV AX,word ptr [BP + -0x4]
1000:864a  8b56fe           MOV DX,word ptr [BP + -0x2]
1000:864d  eb21             JMP 0x1000:8670
LAB_1000_8650:
1000:8650  1e               PUSH DS
1000:8651  57               PUSH DI
1000:8652  6a08             PUSH 0x8
1000:8654  9a83a00010       CALLF 0x1000:a083
1000:8659  33c0             XOR AX,AX
1000:865b  5e               POP SI
1000:865c  5f               POP DI
1000:865d  c9               LEAVE
1000:865e  c3               RET
LAB_1000_8660:
1000:8660  8d7536           LEA SI,[DI + 0x36]
1000:8663  1e               PUSH DS
1000:8664  57               PUSH DI
1000:8665  9afc980010       CALLF 0x1000:98fc
1000:866a  8946f6           MOV word ptr [BP + -0xa],AX
1000:866d  8956f8           MOV word ptr [BP + -0x8],DX
LAB_1000_8670:
1000:8670  29451e           SUB word ptr [DI + 0x1e],AX
1000:8673  195520           SBB word ptr [DI + 0x20],DX
1000:8676  0bf6             OR SI,SI
1000:8678  742f             JZ 0x1000:86a9
1000:867a  6a00             PUSH 0x0
1000:867c  6a0c             PUSH 0xc
1000:867e  1e               PUSH DS
1000:867f  57               PUSH DI
1000:8680  9afc980010       CALLF 0x1000:98fc
1000:8685  8946f6           MOV word ptr [BP + -0xa],AX
1000:8688  8956f8           MOV word ptr [BP + -0x8],DX
1000:868b  2d4200           SUB AX,0x42
1000:868e  83da00           SBB DX,0x0
1000:8691  52               PUSH DX
1000:8692  50               PUSH AX
1000:8693  9ac0110010       CALLF 0x1000:11c0
1000:8698  8bc8             MOV CX,AX
1000:869a  03c0             ADD AX,AX
1000:869c  03c1             ADD AX,CX
1000:869e  c1e002           SHL AX,0x2
1000:86a1  03c7             ADD AX,DI
1000:86a3  053600           ADD AX,0x36
1000:86a6  8946f4           MOV word ptr [BP + -0xc],AX
LAB_1000_86a9:
1000:86a9  8b46f6           MOV AX,word ptr [BP + -0xa]
1000:86ac  8b56f8           MOV DX,word ptr [BP + -0x8]
1000:86af  01451e           ADD word ptr [DI + 0x1e],AX
1000:86b2  115520           ADC word ptr [DI + 0x20],DX
1000:86b5  8b4d0a           MOV CX,word ptr [DI + 0xa]
LAB_1000_86b8:
1000:86b8  894c08           MOV word ptr [SI + 0x8],CX
1000:86bb  8bce             MOV CX,SI
1000:86bd  8bde             MOV BX,SI
1000:86bf  83c60c           ADD SI,0xc
1000:86c2  395ef4           CMP word ptr [BP + -0xc],BX
1000:86c5  77f1             JA 0x1000:86b8
1000:86c7  8b5ef2           MOV BX,word ptr [BP + -0xe]
1000:86ca  b80100           MOV AX,0x1
1000:86cd  894f0a           MOV word ptr [BX + 0xa],CX
1000:86d0  5e               POP SI
1000:86d1  5f               POP DI
1000:86d2  c9               LEAVE
1000:86d3  c3               RET

; ==== lib_crt_1000_86d4 ====
1000:86d4  c8060000         ENTER 0x6,0x0
1000:86d8  50               PUSH AX
1000:86d9  57               PUSH DI
1000:86da  56               PUSH SI
1000:86db  8bf3             MOV SI,BX
1000:86dd  837c0a00         CMP word ptr [SI + 0xa],0x0
1000:86e1  7507             JNZ 0x1000:86ea
1000:86e3  e896fe           CALL 0x1000:857c
1000:86e6  0bc0             OR AX,AX
1000:86e8  7446             JZ 0x1000:8730
LAB_1000_86ea:
1000:86ea  8b5c0a           MOV BX,word ptr [SI + 0xa]
1000:86ed  8b4708           MOV AX,word ptr [BX + 0x8]
1000:86f0  89440a           MOV word ptr [SI + 0xa],AX
1000:86f3  8b4ef8           MOV CX,word ptr [BP + -0x8]
1000:86f6  8bf9             MOV DI,CX
1000:86f8  03f9             ADD DI,CX
1000:86fa  03fe             ADD DI,SI
1000:86fc  897efa           MOV word ptr [BP + -0x6],DI
1000:86ff  833d00           CMP word ptr [DI],0x0
1000:8702  7508             JNZ 0x1000:870c
1000:8704  895f0a           MOV word ptr [BX + 0xa],BX
1000:8707  895f08           MOV word ptr [BX + 0x8],BX
1000:870a  eb1d             JMP 0x1000:8729
LAB_1000_870c:
1000:870c  8b05             MOV AX,word ptr [DI]
1000:870e  8946fc           MOV word ptr [BP + -0x4],AX
1000:8711  89470a           MOV word ptr [BX + 0xa],AX
1000:8714  8b7efc           MOV DI,word ptr [BP + -0x4]
1000:8717  8b4508           MOV AX,word ptr [DI + 0x8]
1000:871a  894708           MOV word ptr [BX + 0x8],AX
1000:871d  8b7d08           MOV DI,word ptr [DI + 0x8]
1000:8720  895d0a           MOV word ptr [DI + 0xa],BX
1000:8723  8b7efc           MOV DI,word ptr [BP + -0x4]
1000:8726  895d08           MOV word ptr [DI + 0x8],BX
LAB_1000_8729:
1000:8729  8b7efa           MOV DI,word ptr [BP + -0x6]
1000:872c  8bc3             MOV AX,BX
1000:872e  891d             MOV word ptr [DI],BX
LAB_1000_8730:
1000:8730  5e               POP SI
1000:8731  5f               POP DI
1000:8732  c9               LEAVE
1000:8733  c3               RET

; ==== lib_crt_1000_8734 ====
1000:8734  c8040000         ENTER 0x4,0x0
1000:8738  52               PUSH DX
1000:8739  50               PUSH AX
1000:873a  53               PUSH BX
1000:873b  57               PUSH DI
1000:873c  56               PUSH SI
1000:873d  8bf0             MOV SI,AX
1000:873f  394408           CMP word ptr [SI + 0x8],AX
1000:8742  750a             JNZ 0x1000:874e
1000:8744  8bf2             MOV SI,DX
1000:8746  03f2             ADD SI,DX
1000:8748  c7000000         MOV word ptr [BX + SI],0x0
1000:874c  eb34             JMP 0x1000:8782
LAB_1000_874e:
1000:874e  8bd8             MOV BX,AX
1000:8750  8b770a           MOV SI,word ptr [BX + 0xa]
1000:8753  8b4708           MOV AX,word ptr [BX + 0x8]
1000:8756  894408           MOV word ptr [SI + 0x8],AX
1000:8759  8b7708           MOV SI,word ptr [BX + 0x8]
1000:875c  8b470a           MOV AX,word ptr [BX + 0xa]
1000:875f  89440a           MOV word ptr [SI + 0xa],AX
1000:8762  8b5ef6           MOV BX,word ptr [BP + -0xa]
1000:8765  8b7efa           MOV DI,word ptr [BP + -0x6]
1000:8768  8b46f8           MOV AX,word ptr [BP + -0x8]
1000:876b  8bf7             MOV SI,DI
1000:876d  03f7             ADD SI,DI
1000:876f  03f3             ADD SI,BX
1000:8771  8976fc           MOV word ptr [BP + -0x4],SI
1000:8774  3904             CMP word ptr [SI],AX
1000:8776  750a             JNZ 0x1000:8782
1000:8778  8bf0             MOV SI,AX
1000:877a  8b4408           MOV AX,word ptr [SI + 0x8]
1000:877d  8b76fc           MOV SI,word ptr [BP + -0x4]
1000:8780  8904             MOV word ptr [SI],AX
LAB_1000_8782:
1000:8782  8b76f8           MOV SI,word ptr [BP + -0x8]
1000:8785  8b470a           MOV AX,word ptr [BX + 0xa]
1000:8788  894408           MOV word ptr [SI + 0x8],AX
1000:878b  89770a           MOV word ptr [BX + 0xa],SI
1000:878e  5e               POP SI
1000:878f  5f               POP DI
1000:8790  c9               LEAVE
1000:8791  c3               RET

; ==== shi_AllocPage ====
1000:8792  c8120000         ENTER 0x12,0x0
1000:8796  52               PUSH DX
1000:8797  50               PUSH AX
1000:8798  53               PUSH BX
1000:8799  895ef6           MOV word ptr [BP + -0xa],BX
1000:879c  8c5ef8           MOV word ptr [BP + -0x8],DS
1000:879f  8b4604           MOV AX,word ptr [BP + 0x4]
1000:87a2  8b5606           MOV DX,word ptr [BP + 0x6]
1000:87a5  05ff0f           ADD AX,0xfff
1000:87a8  83d200           ADC DX,0x0
1000:87ab  2500f0           AND AX,0xf000
1000:87ae  03471e           ADD AX,word ptr [BX + 0x1e]
1000:87b1  135720           ADC DX,word ptr [BX + 0x20]
1000:87b4  3b5728           CMP DX,word ptr [BX + 0x28]
1000:87b7  7217             JC 0x1000:87d0
1000:87b9  7705             JA 0x1000:87c0
1000:87bb  3b4726           CMP AX,word ptr [BX + 0x26]
1000:87be  7610             JBE 0x1000:87d0
LAB_1000_87c0:
1000:87c0  1e               PUSH DS
1000:87c1  53               PUSH BX
1000:87c2  6a07             PUSH 0x7
1000:87c4  9a83a00010       CALLF 0x1000:a083
LAB_1000_87c9:
1000:87c9  33c0             XOR AX,AX
1000:87cb  99               CWD
1000:87cc  c9               LEAVE
1000:87cd  c20400           RET 0x4
LAB_1000_87d0:
1000:87d0  8b46ea           MOV AX,word ptr [BP + -0x16]
1000:87d3  e8fefe           CALL 0x1000:86d4
1000:87d6  8946fe           MOV word ptr [BP + -0x2],AX
1000:87d9  8946fa           MOV word ptr [BP + -0x6],AX
1000:87dc  8c5efc           MOV word ptr [BP + -0x4],DS
1000:87df  0bc0             OR AX,AX
1000:87e1  74e6             JZ 0x1000:87c9
1000:87e3  837eea03         CMP word ptr [BP + -0x16],0x3
1000:87e7  7517             JNZ 0x1000:8800
1000:87e9  8a46ec           MOV AL,byte ptr [BP + -0x14]
1000:87ec  250100           AND AX,0x1
1000:87ef  3d0100           CMP AX,0x1
1000:87f2  f5               CMC
1000:87f3  1bc0             SBB AX,AX
1000:87f5  250001           AND AX,0x100
1000:87f8  80cc20           OR AH,0x20
1000:87fb  8946ee           MOV word ptr [BP + -0x12],AX
1000:87fe  eb05             JMP 0x1000:8805
LAB_1000_8800:
1000:8800  c746ee0010       MOV word ptr [BP + -0x12],0x1000
LAB_1000_8805:
1000:8805  ff7606           PUSH word ptr [BP + 0x6]
1000:8808  ff7604           PUSH word ptr [BP + 0x4]
1000:880b  8b5ee8           MOV BX,word ptr [BP + -0x18]
1000:880e  8b4716           MOV AX,word ptr [BX + 0x16]
1000:8811  0b46ee           OR AX,word ptr [BP + -0x12]
1000:8814  50               PUSH AX
1000:8815  9ae2960010       CALLF 0x1000:96e2
1000:881a  8946f0           MOV word ptr [BP + -0x10],AX
1000:881d  8956f2           MOV word ptr [BP + -0xe],DX
1000:8820  0bd0             OR DX,AX
1000:8822  740e             JZ 0x1000:8832
1000:8824  8b5efe           MOV BX,word ptr [BP + -0x2]
1000:8827  8b56f2           MOV DX,word ptr [BP + -0xe]
1000:882a  894704           MOV word ptr [BX + 0x4],AX
1000:882d  895706           MOV word ptr [BX + 0x6],DX
1000:8830  eb0e             JMP 0x1000:8840
LAB_1000_8832:
1000:8832  8b5ee8           MOV BX,word ptr [BP + -0x18]
1000:8835  8b46fe           MOV AX,word ptr [BP + -0x2]
1000:8838  8b56ea           MOV DX,word ptr [BP + -0x16]
1000:883b  e8f6fe           CALL 0x1000:8734
1000:883e  eb89             JMP 0x1000:87c9
LAB_1000_8840:
1000:8840  1e               PUSH DS
1000:8841  8e5ef2           MOV DS,word ptr [BP + -0xe]
1000:8844  8b46ea           MOV AX,word ptr [BP + -0x16]
1000:8847  0dd0ca           OR AX,0xcad0
1000:884a  89060c00         MOV word ptr [0xc],AX
1000:884e  8b46f6           MOV AX,word ptr [BP + -0xa]
1000:8851  8b56f8           MOV DX,word ptr [BP + -0x8]
1000:8854  89060000         MOV word ptr [0x0],AX
1000:8858  89160200         MOV word ptr [0x2],DX
1000:885c  8b46fa           MOV AX,word ptr [BP + -0x6]
1000:885f  8b56fc           MOV DX,word ptr [BP + -0x4]
1000:8862  89060400         MOV word ptr [0x4],AX
1000:8866  89160600         MOV word ptr [0x6],DX
1000:886a  c7060a000000     MOV word ptr [0xa],0x0
1000:8870  ff76f2           PUSH word ptr [BP + -0xe]
1000:8873  ff76f0           PUSH word ptr [BP + -0x10]
1000:8876  9afc980010       CALLF 0x1000:98fc
1000:887b  894604           MOV word ptr [BP + 0x4],AX
1000:887e  895606           MOV word ptr [BP + 0x6],DX
1000:8881  8b46ea           MOV AX,word ptr [BP + -0x16]
1000:8884  48               DEC AX
1000:8885  740f             JZ 0x1000:8896
1000:8887  48               DEC AX
1000:8888  48               DEC AX
1000:8889  741f             JZ 0x1000:88aa
1000:888b  8b4604           MOV AX,word ptr [BP + 0x4]
1000:888e  33db             XOR BX,BX
1000:8890  e88d04           CALL 0x1000:8d20
1000:8893  eb0f             JMP 0x1000:88a4
LAB_1000_8896:
1000:8896  ff76f8           PUSH word ptr [BP + -0x8]
1000:8899  ff76f6           PUSH word ptr [BP + -0xa]
1000:889c  8b4604           MOV AX,word ptr [BP + 0x4]
1000:889f  33db             XOR BX,BX
1000:88a1  e8d602           CALL 0x1000:8b7a
LAB_1000_88a4:
1000:88a4  8946f4           MOV word ptr [BP + -0xc],AX
1000:88a7  eb0b             JMP 0x1000:88b4
LAB_1000_88aa:
1000:88aa  33db             XOR BX,BX
1000:88ac  8b46ec           MOV AX,word ptr [BP + -0x14]
1000:88af  e8ce00           CALL 0x1000:8980
1000:88b2  ebf0             JMP 0x1000:88a4
LAB_1000_88b4:
1000:88b4  1f               POP DS
1000:88b5  8b5efe           MOV BX,word ptr [BP + -0x2]
1000:88b8  8b46f4           MOV AX,word ptr [BP + -0xc]
1000:88bb  8907             MOV word ptr [BX],AX
1000:88bd  c747020080       MOV word ptr [BX + 0x2],0x8000
1000:88c2  8b4604           MOV AX,word ptr [BP + 0x4]
1000:88c5  8b5ee8           MOV BX,word ptr [BP + -0x18]
1000:88c8  8b5606           MOV DX,word ptr [BP + 0x6]
1000:88cb  01471e           ADD word ptr [BX + 0x1e],AX
1000:88ce  115720           ADC word ptr [BX + 0x20],DX
1000:88d1  8b46f0           MOV AX,word ptr [BP + -0x10]
1000:88d4  8b56f2           MOV DX,word ptr [BP + -0xe]
1000:88d7  c9               LEAVE
1000:88d8  c20400           RET 0x4

; ==== lib_crt_1000_88dc ====
1000:88dc  c8100000         ENTER 0x10,0x0
1000:88e0  50               PUSH AX
1000:88e1  53               PUSH BX
1000:88e2  8b07             MOV AX,word ptr [BX]
1000:88e4  8b5702           MOV DX,word ptr [BX + 0x2]
1000:88e7  8946fc           MOV word ptr [BP + -0x4],AX
1000:88ea  8956fe           MOV word ptr [BP + -0x2],DX
1000:88ed  8b4704           MOV AX,word ptr [BX + 0x4]
1000:88f0  8b5706           MOV DX,word ptr [BX + 0x6]
1000:88f3  8946f8           MOV word ptr [BP + -0x8],AX
1000:88f6  8956fa           MOV word ptr [BP + -0x6],DX
1000:88f9  8a470c           MOV AL,byte ptr [BX + 0xc]
1000:88fc  250700           AND AX,0x7
1000:88ff  8946f6           MOV word ptr [BP + -0xa],AX
1000:8902  1e               PUSH DS
1000:8903  53               PUSH BX
1000:8904  9afc980010       CALLF 0x1000:98fc
1000:8909  8946f2           MOV word ptr [BP + -0xe],AX
1000:890c  8956f4           MOV word ptr [BP + -0xc],DX
1000:890f  1e               PUSH DS
1000:8910  8e5efe           MOV DS,word ptr [BP + -0x2]
1000:8913  837eee00         CMP word ptr [BP + -0x12],0x0
1000:8917  7427             JZ 0x1000:8940
1000:8919  c45efc           LES BX,[BP + -0x4]
1000:891c  268b471e         MOV AX,word ptr ES:[BX + 0x1e]
1000:8920  268b5720         MOV DX,word ptr ES:[BX + 0x20]
1000:8924  2b46f2           SUB AX,word ptr [BP + -0xe]
1000:8927  1b56f4           SBB DX,word ptr [BP + -0xc]
1000:892a  263b5724         CMP DX,word ptr ES:[BX + 0x24]
1000:892e  7710             JA 0x1000:8940
1000:8930  7206             JC 0x1000:8938
1000:8932  263b4722         CMP AX,word ptr ES:[BX + 0x22]
1000:8936  7308             JNC 0x1000:8940
LAB_1000_8938:
1000:8938  c746f00000       MOV word ptr [BP + -0x10],0x0
1000:893d  eb22             JMP 0x1000:8961
LAB_1000_8940:
1000:8940  8b46f8           MOV AX,word ptr [BP + -0x8]
1000:8943  33db             XOR BX,BX
1000:8945  8b56f6           MOV DX,word ptr [BP + -0xa]
1000:8948  e8e9fd           CALL 0x1000:8734
1000:894b  8b46f2           MOV AX,word ptr [BP + -0xe]
1000:894e  bb1e00           MOV BX,0x1e
1000:8951  8b56f4           MOV DX,word ptr [BP + -0xc]
1000:8954  29061e00         SUB word ptr [0x1e],AX
1000:8958  19162000         SBB word ptr [0x20],DX
1000:895c  c746f00100       MOV word ptr [BP + -0x10],0x1
LAB_1000_8961:
1000:8961  1f               POP DS
1000:8962  837ef000         CMP word ptr [BP + -0x10],0x0
1000:8966  7414             JZ 0x1000:897c
1000:8968  8b5eec           MOV BX,word ptr [BP + -0x14]
1000:896b  c7470c0000       MOV word ptr [BX + 0xc],0x0
1000:8970  1e               PUSH DS
1000:8971  53               PUSH BX
1000:8972  9a98970010       CALLF 0x1000:9798
1000:8977  b80100           MOV AX,0x1
1000:897a  c9               LEAVE
1000:897b  c3               RET
LAB_1000_897c:
1000:897c  33c0             XOR AX,AX
1000:897e  c9               LEAVE
1000:897f  c3               RET

; ==== lib_crt_1000_8980 ====
1000:8980  55               PUSH BP
1000:8981  8bec             MOV BP,SP
1000:8983  50               PUSH AX
1000:8984  56               PUSH SI
1000:8985  8bf3             MOV SI,BX
1000:8987  c7440a0100       MOV word ptr [SI + 0xa],0x1
1000:898c  c74408608a       MOV word ptr [SI + 0x8],0x8a60
1000:8991  8a46fe           MOV AL,byte ptr [BP + -0x2]
1000:8994  250200           AND AX,0x2
1000:8997  3d0100           CMP AX,0x1
1000:899a  f5               CMC
1000:899b  1ac0             SBB AL,AL
1000:899d  2402             AND AL,0x2
1000:899f  884413           MOV byte ptr [SI + 0x13],AL
1000:89a2  2bc0             SUB AX,AX
1000:89a4  894410           MOV word ptr [SI + 0x10],AX
1000:89a7  89440e           MOV word ptr [SI + 0xe],AX
1000:89aa  5e               POP SI
1000:89ab  c9               LEAVE
1000:89ac  c3               RET

; ==== lib_shi_1000_89ae ====
1000:89ae  c8080000         ENTER 0x8,0x0
1000:89b2  50               PUSH AX
1000:89b3  53               PUSH BX
1000:89b4  57               PUSH DI
1000:89b5  56               PUSH SI
1000:89b6  83460414         ADD word ptr [BP + 0x4],0x14
1000:89ba  83560600         ADC word ptr [BP + 0x6],0x0
1000:89be  bea4a0           MOV SI,0xa0a4
1000:89c1  b90010           MOV CX,0x1000
1000:89c4  83c601           ADD SI,0x1
1000:89c7  83d100           ADC CX,0x0
1000:89ca  8ec1             MOV ES,CX
1000:89cc  268b04           MOV AX,word ptr ES:[SI]
1000:89cf  3d9090           CMP AX,0x9090
1000:89d2  7404             JZ 0x1000:89d8
1000:89d4  8bd8             MOV BX,AX
1000:89d6  eb02             JMP 0x1000:89da
LAB_1000_89d8:
1000:89d8  8cd3             MOV BX,SS
LAB_1000_89da:
1000:89da  be620a           MOV SI,0xa62
1000:89dd  8ec3             MOV ES,BX
1000:89df  268b04           MOV AX,word ptr ES:[SI]
1000:89e2  2bd2             SUB DX,DX
1000:89e4  014604           ADD word ptr [BP + 0x4],AX
1000:89e7  115606           ADC word ptr [BP + 0x6],DX
1000:89ea  8b76f4           MOV SI,word ptr [BP + -0xc]
LAB_1000_89ed:
1000:89ed  ff7606           PUSH word ptr [BP + 0x6]
1000:89f0  ff7604           PUSH word ptr [BP + 0x4]
1000:89f3  8bde             MOV BX,SI
1000:89f5  b80300           MOV AX,0x3
1000:89f8  8b56f6           MOV DX,word ptr [BP + -0xa]
1000:89fb  e894fd           CALL 0x1000:8792
1000:89fe  8bf8             MOV DI,AX
1000:8a00  8956fe           MOV word ptr [BP + -0x2],DX
1000:8a03  0bd0             OR DX,AX
1000:8a05  7543             JNZ 0x1000:8a4a
1000:8a07  8bde             MOV BX,SI
1000:8a09  e812fa           CALL 0x1000:841e
1000:8a0c  8946fc           MOV word ptr [BP + -0x4],AX
1000:8a0f  8956fe           MOV word ptr [BP + -0x2],DX
1000:8a12  8b4604           MOV AX,word ptr [BP + 0x4]
1000:8a15  8b5606           MOV DX,word ptr [BP + 0x6]
1000:8a18  05ff0f           ADD AX,0xfff
1000:8a1b  83d200           ADC DX,0x0
1000:8a1e  2500f0           AND AX,0xf000
1000:8a21  03441e           ADD AX,word ptr [SI + 0x1e]
1000:8a24  135420           ADC DX,word ptr [SI + 0x20]
1000:8a27  3b5428           CMP DX,word ptr [SI + 0x28]
1000:8a2a  772a             JA 0x1000:8a56
1000:8a2c  7205             JC 0x1000:8a33
1000:8a2e  3b4426           CMP AX,word ptr [SI + 0x26]
1000:8a31  7723             JA 0x1000:8a56
LAB_1000_8a33:
1000:8a33  8b46fe           MOV AX,word ptr [BP + -0x2]
1000:8a36  0b46fc           OR AX,word ptr [BP + -0x4]
1000:8a39  75b2             JNZ 0x1000:89ed
1000:8a3b  1e               PUSH DS
1000:8a3c  56               PUSH SI
1000:8a3d  6a02             PUSH 0x2
1000:8a3f  9a83a00010       CALLF 0x1000:a083
1000:8a44  0bc0             OR AX,AX
1000:8a46  75a5             JNZ 0x1000:89ed
1000:8a48  eb0c             JMP 0x1000:8a56
LAB_1000_8a4a:
1000:8a4a  8d4514           LEA AX,[DI + 0x14]
1000:8a4d  8b56fe           MOV DX,word ptr [BP + -0x2]
1000:8a50  5e               POP SI
1000:8a51  5f               POP DI
1000:8a52  c9               LEAVE
1000:8a53  c20400           RET 0x4
LAB_1000_8a56:
1000:8a56  33c0             XOR AX,AX
1000:8a58  99               CWD
1000:8a59  5e               POP SI
1000:8a5a  5f               POP DI
1000:8a5b  c9               LEAVE
1000:8a5c  c20400           RET 0x4

; ==== lib_shi_1000_8a68 ====
1000:8a68  c8100000         ENTER 0x10,0x0
1000:8a6c  52               PUSH DX
1000:8a6d  50               PUSH AX
1000:8a6e  57               PUSH DI
1000:8a6f  56               PUSH SI
1000:8a70  8bfb             MOV DI,BX
1000:8a72  8b7604           MOV SI,word ptr [BP + 0x4]
1000:8a75  8b05             MOV AX,word ptr [DI]
1000:8a77  8b5502           MOV DX,word ptr [DI + 0x2]
1000:8a7a  8946f8           MOV word ptr [BP + -0x8],AX
1000:8a7d  8956fa           MOV word ptr [BP + -0x6],DX
1000:8a80  1e               PUSH DS
1000:8a81  53               PUSH BX
1000:8a82  9afc980010       CALLF 0x1000:98fc
1000:8a87  8946fc           MOV word ptr [BP + -0x4],AX
1000:8a8a  8956fe           MOV word ptr [BP + -0x2],DX
1000:8a8d  8346ec14         ADD word ptr [BP + -0x14],0x14
1000:8a91  8356ee00         ADC word ptr [BP + -0x12],0x0
1000:8a95  c45ef8           LES BX,[BP + -0x8]
1000:8a98  8bc6             MOV AX,SI
1000:8a9a  250100           AND AX,0x1
1000:8a9d  3d0100           CMP AX,0x1
1000:8aa0  f5               CMC
1000:8aa1  1bc0             SBB AX,AX
1000:8aa3  250001           AND AX,0x100
1000:8aa6  260b4716         OR AX,word ptr ES:[BX + 0x16]
1000:8aaa  8bce             MOV CX,SI
1000:8aac  83e104           AND CX,0x4
1000:8aaf  83f901           CMP CX,0x1
1000:8ab2  f5               CMC
1000:8ab3  1bc9             SBB CX,CX
1000:8ab5  81e10004         AND CX,0x400
1000:8ab9  0bc1             OR AX,CX
1000:8abb  8bf0             MOV SI,AX
1000:8abd  8b4608           MOV AX,word ptr [BP + 0x8]
1000:8ac0  0b4606           OR AX,word ptr [BP + 0x6]
1000:8ac3  746f             JZ 0x1000:8b34
1000:8ac5  897604           MOV word ptr [BP + 0x4],SI
1000:8ac8  8b4504           MOV AX,word ptr [DI + 0x4]
1000:8acb  8b5506           MOV DX,word ptr [DI + 0x6]
1000:8ace  8946f4           MOV word ptr [BP + -0xc],AX
1000:8ad1  8956f6           MOV word ptr [BP + -0xa],DX
LAB_1000_8ad4:
1000:8ad4  1e               PUSH DS
1000:8ad5  57               PUSH DI
1000:8ad6  ff76ee           PUSH word ptr [BP + -0x12]
1000:8ad9  ff76ec           PUSH word ptr [BP + -0x14]
1000:8adc  8b4604           MOV AX,word ptr [BP + 0x4]
1000:8adf  80cc20           OR AH,0x20
1000:8ae2  50               PUSH AX
1000:8ae3  9ad2970010       CALLF 0x1000:97d2
1000:8ae8  8bf0             MOV SI,AX
1000:8aea  8956f2           MOV word ptr [BP + -0xe],DX
1000:8aed  0bd0             OR DX,AX
1000:8aef  7511             JNZ 0x1000:8b02
1000:8af1  ff76fa           PUSH word ptr [BP + -0x6]
1000:8af4  ff76f8           PUSH word ptr [BP + -0x8]
1000:8af7  6a02             PUSH 0x2
1000:8af9  9a83a00010       CALLF 0x1000:a083
1000:8afe  0bc0             OR AX,AX
1000:8b00  75d2             JNZ 0x1000:8ad4
LAB_1000_8b02:
1000:8b02  8b46f2           MOV AX,word ptr [BP + -0xe]
1000:8b05  0bc6             OR AX,SI
1000:8b07  741d             JZ 0x1000:8b26
1000:8b09  8b46f2           MOV AX,word ptr [BP + -0xe]
1000:8b0c  c45ef4           LES BX,[BP + -0xc]
1000:8b0f  26897704         MOV word ptr ES:[BX + 0x4],SI
1000:8b13  26894706         MOV word ptr ES:[BX + 0x6],AX
1000:8b17  8d4c14           LEA CX,[SI + 0x14]
1000:8b1a  c45e06           LES BX,[BP + 0x6]
1000:8b1d  26890f           MOV word ptr ES:[BX],CX
1000:8b20  26894702         MOV word ptr ES:[BX + 0x2],AX
1000:8b24  eb29             JMP 0x1000:8b4f
LAB_1000_8b26:
1000:8b26  c45e06           LES BX,[BP + 0x6]
1000:8b29  2bc0             SUB AX,AX
1000:8b2b  26894702         MOV word ptr ES:[BX + 0x2],AX
1000:8b2f  268907           MOV word ptr ES:[BX],AX
1000:8b32  eb3e             JMP 0x1000:8b72
LAB_1000_8b34:
1000:8b34  1e               PUSH DS
1000:8b35  57               PUSH DI
1000:8b36  ff76ee           PUSH word ptr [BP + -0x12]
1000:8b39  ff76ec           PUSH word ptr [BP + -0x14]
1000:8b3c  81ce0020         OR SI,0x2000
1000:8b40  56               PUSH SI
1000:8b41  9abc980010       CALLF 0x1000:98bc
1000:8b46  0bc0             OR AX,AX
1000:8b48  7428             JZ 0x1000:8b72
1000:8b4a  8bf7             MOV SI,DI
1000:8b4c  8c5ef2           MOV word ptr [BP + -0xe],DS
LAB_1000_8b4f:
1000:8b4f  ff76f2           PUSH word ptr [BP + -0xe]
1000:8b52  56               PUSH SI
1000:8b53  9afc980010       CALLF 0x1000:98fc
1000:8b58  2b46fc           SUB AX,word ptr [BP + -0x4]
1000:8b5b  1b56fe           SBB DX,word ptr [BP + -0x2]
1000:8b5e  c45ef8           LES BX,[BP + -0x8]
1000:8b61  2601471e         ADD word ptr ES:[BX + 0x1e],AX
1000:8b65  26115720         ADC word ptr ES:[BX + 0x20],DX
1000:8b69  b80100           MOV AX,0x1
1000:8b6c  5e               POP SI
1000:8b6d  5f               POP DI
1000:8b6e  c9               LEAVE
1000:8b6f  c20600           RET 0x6
LAB_1000_8b72:
1000:8b72  33c0             XOR AX,AX
1000:8b74  5e               POP SI
1000:8b75  5f               POP DI
1000:8b76  c9               LEAVE
1000:8b77  c20600           RET 0x6

; ==== lib_crt_1000_8b7a ====
1000:8b7a  55               PUSH BP
1000:8b7b  8bec             MOV BP,SP
1000:8b7d  50               PUSH AX
1000:8b7e  56               PUSH SI
1000:8b7f  c7470e0000       MOV word ptr [BX + 0xe],0x0
1000:8b84  8d4714           LEA AX,[BX + 0x14]
1000:8b87  894710           MOV word ptr [BX + 0x10],AX
1000:8b8a  c74708f68c       MOV word ptr [BX + 0x8],0x8cf6
1000:8b8f  c47604           LES SI,[BP + 0x4]
1000:8b92  8b56fe           MOV DX,word ptr [BP + -0x2]
1000:8b95  268b4418         MOV AX,word ptr ES:[SI + 0x18]
1000:8b99  e80800           CALL 0x1000:8ba4
1000:8b9c  b80100           MOV AX,0x1
1000:8b9f  5e               POP SI
1000:8ba0  c9               LEAVE
1000:8ba1  c20400           RET 0x4

; ==== lib_crt_1000_8ba4 ====
1000:8ba4  c8040000         ENTER 0x4,0x0
1000:8ba8  50               PUSH AX
1000:8ba9  53               PUSH BX
1000:8baa  57               PUSH DI
1000:8bab  56               PUSH SI
1000:8bac  8bf3             MOV SI,BX
1000:8bae  8bda             MOV BX,DX
1000:8bb0  8b7c10           MOV DI,word ptr [SI + 0x10]
1000:8bb3  897c0e           MOV word ptr [SI + 0xe],DI
1000:8bb6  2bf7             SUB SI,DI
1000:8bb8  03de             ADD BX,SI
1000:8bba  8bc3             MOV AX,BX
1000:8bbc  8bcb             MOV CX,BX
1000:8bbe  2bd2             SUB DX,DX
1000:8bc0  f776fa           DIV word ptr [BP + -0x6]
1000:8bc3  8bc7             MOV AX,DI
1000:8bc5  2bfa             SUB DI,DX
1000:8bc7  8b5ef8           MOV BX,word ptr [BP + -0x8]
1000:8bca  03cf             ADD CX,DI
1000:8bcc  894f10           MOV word ptr [BX + 0x10],CX
1000:8bcf  2b4efa           SUB CX,word ptr [BP + -0x6]
1000:8bd2  3bc8             CMP CX,AX
1000:8bd4  7704             JA 0x1000:8bda
1000:8bd6  8bd8             MOV BX,AX
1000:8bd8  eb11             JMP 0x1000:8beb
LAB_1000_8bda:
1000:8bda  8bd8             MOV BX,AX
1000:8bdc  8b7efa           MOV DI,word ptr [BP + -0x6]
LAB_1000_8bdf:
1000:8bdf  8bc3             MOV AX,BX
1000:8be1  03c7             ADD AX,DI
1000:8be3  8907             MOV word ptr [BX],AX
1000:8be5  8bd8             MOV BX,AX
1000:8be7  3bd9             CMP BX,CX
1000:8be9  72f4             JC 0x1000:8bdf
LAB_1000_8beb:
1000:8beb  c7070000         MOV word ptr [BX],0x0
1000:8bef  5e               POP SI
1000:8bf0  5f               POP DI
1000:8bf1  c9               LEAVE
1000:8bf2  c3               RET

; ==== lib_shi_1000_8bf4 ====
1000:8bf4  c80c0000         ENTER 0xc,0x0
1000:8bf8  53               PUSH BX
1000:8bf9  57               PUSH DI
1000:8bfa  56               PUSH SI
1000:8bfb  8b7702           MOV SI,word ptr [BX + 0x2]
1000:8bfe  8976fe           MOV word ptr [BP + -0x2],SI
1000:8c01  837f0200         CMP word ptr [BX + 0x2],0x0
1000:8c05  7410             JZ 0x1000:8c17
LAB_1000_8c07:
1000:8c07  833c00           CMP word ptr [SI],0x0
1000:8c0a  7403             JZ 0x1000:8c0f
1000:8c0c  e99300           JMP 0x1000:8ca2
LAB_1000_8c0f:
1000:8c0f  8b7408           MOV SI,word ptr [SI + 0x8]
1000:8c12  3b76fe           CMP SI,word ptr [BP + -0x2]
1000:8c15  75f0             JNZ 0x1000:8c07
LAB_1000_8c17:
1000:8c17  8b5ef2           MOV BX,word ptr [BP + -0xe]
1000:8c1a  837f1800         CMP word ptr [BX + 0x18],0x0
1000:8c1e  7510             JNZ 0x1000:8c30
1000:8c20  1e               PUSH DS
1000:8c21  53               PUSH BX
1000:8c22  6a04             PUSH 0x4
1000:8c24  9a83a00010       CALLF 0x1000:a083
LAB_1000_8c29:
1000:8c29  33c0             XOR AX,AX
1000:8c2b  99               CWD
1000:8c2c  5e               POP SI
1000:8c2d  5f               POP DI
1000:8c2e  c9               LEAVE
1000:8c2f  c3               RET
LAB_1000_8c30:
1000:8c30  8b471a           MOV AX,word ptr [BX + 0x1a]
1000:8c33  8946fc           MOV word ptr [BP + -0x4],AX
LAB_1000_8c36:
1000:8c36  8b46fc           MOV AX,word ptr [BP + -0x4]
1000:8c39  2bd2             SUB DX,DX
1000:8c3b  52               PUSH DX
1000:8c3c  50               PUSH AX
1000:8c3d  8b5ef2           MOV BX,word ptr [BP + -0xe]
1000:8c40  8bf8             MOV DI,AX
1000:8c42  b80100           MOV AX,0x1
1000:8c45  897ef8           MOV word ptr [BP + -0x8],DI
1000:8c48  8956fa           MOV word ptr [BP + -0x6],DX
1000:8c4b  e844fb           CALL 0x1000:8792
1000:8c4e  0bd0             OR DX,AX
1000:8c50  7540             JNZ 0x1000:8c92
1000:8c52  8b5ef2           MOV BX,word ptr [BP + -0xe]
1000:8c55  8b471e           MOV AX,word ptr [BX + 0x1e]
1000:8c58  8b5720           MOV DX,word ptr [BX + 0x20]
1000:8c5b  0346f8           ADD AX,word ptr [BP + -0x8]
1000:8c5e  1356fa           ADC DX,word ptr [BP + -0x6]
1000:8c61  3b5728           CMP DX,word ptr [BX + 0x28]
1000:8c64  7207             JC 0x1000:8c6d
1000:8c66  77c1             JA 0x1000:8c29
1000:8c68  3b4726           CMP AX,word ptr [BX + 0x26]
1000:8c6b  77bc             JA 0x1000:8c29
LAB_1000_8c6d:
1000:8c6d  8b4718           MOV AX,word ptr [BX + 0x18]
1000:8c70  051400           ADD AX,0x14
1000:8c73  d16efc           SHR word ptr [BP + -0x4],0x1
1000:8c76  8b4efc           MOV CX,word ptr [BP + -0x4]
1000:8c79  3bc1             CMP AX,CX
1000:8c7b  76b9             JBE 0x1000:8c36
1000:8c7d  03c9             ADD CX,CX
1000:8c7f  894efc           MOV word ptr [BP + -0x4],CX
1000:8c82  1e               PUSH DS
1000:8c83  53               PUSH BX
1000:8c84  6a02             PUSH 0x2
1000:8c86  9a83a00010       CALLF 0x1000:a083
1000:8c8b  0bc0             OR AX,AX
1000:8c8d  749a             JZ 0x1000:8c29
1000:8c8f  eba5             JMP 0x1000:8c36
LAB_1000_8c92:
1000:8c92  8b5ef2           MOV BX,word ptr [BP + -0xe]
1000:8c95  8b7702           MOV SI,word ptr [BX + 0x2]
1000:8c98  8b4408           MOV AX,word ptr [SI + 0x8]
1000:8c9b  8946fe           MOV word ptr [BP + -0x2],AX
1000:8c9e  e966ff           JMP 0x1000:8c07
LAB_1000_8ca2:
1000:8ca2  8b4404           MOV AX,word ptr [SI + 0x4]
1000:8ca5  8b5406           MOV DX,word ptr [SI + 0x6]
1000:8ca8  8946f8           MOV word ptr [BP + -0x8],AX
1000:8cab  8956fa           MOV word ptr [BP + -0x6],DX
1000:8cae  1e               PUSH DS
1000:8caf  bb0e00           MOV BX,0xe
1000:8cb2  8e5efa           MOV DS,word ptr [BP + -0x6]
1000:8cb5  8b07             MOV AX,word ptr [BX]
1000:8cb7  8bc8             MOV CX,AX
1000:8cb9  8946fc           MOV word ptr [BP + -0x4],AX
1000:8cbc  0bc0             OR AX,AX
1000:8cbe  7416             JZ 0x1000:8cd6
1000:8cc0  8bf8             MOV DI,AX
1000:8cc2  8b15             MOV DX,word ptr [DI]
1000:8cc4  8917             MOV word ptr [BX],DX
1000:8cc6  bb0a00           MOV BX,0xa
1000:8cc9  ff060a00         INC word ptr [0xa]
1000:8ccd  8b46fc           MOV AX,word ptr [BP + -0x4]
1000:8cd0  8946f4           MOV word ptr [BP + -0xc],AX
1000:8cd3  8c5ef6           MOV word ptr [BP + -0xa],DS
LAB_1000_8cd6:
1000:8cd6  1f               POP DS
1000:8cd7  837efc00         CMP word ptr [BP + -0x4],0x0
1000:8cdb  7411             JZ 0x1000:8cee
1000:8cdd  8b5ef2           MOV BX,word ptr [BP + -0xe]
1000:8ce0  897702           MOV word ptr [BX + 0x2],SI
1000:8ce3  8b46f4           MOV AX,word ptr [BP + -0xc]
1000:8ce6  8b56f6           MOV DX,word ptr [BP + -0xa]
1000:8ce9  5e               POP SI
1000:8cea  5f               POP DI
1000:8ceb  c9               LEAVE
1000:8cec  c3               RET
LAB_1000_8cee:
1000:8cee  c7040000         MOV word ptr [SI],0x0
1000:8cf2  e91aff           JMP 0x1000:8c0f

; ==== lib_crt_1000_8d20 ====
1000:8d20  57               PUSH DI
1000:8d21  56               PUSH SI
1000:8d22  8bfb             MOV DI,BX
1000:8d24  8d4d14           LEA CX,[DI + 0x14]
1000:8d27  2bd9             SUB BX,CX
1000:8d29  03d8             ADD BX,AX
1000:8d2b  83eb06           SUB BX,0x6
1000:8d2e  80e3fc           AND BL,0xfc
1000:8d31  03d9             ADD BX,CX
1000:8d33  c7070100         MOV word ptr [BX],0x1
1000:8d37  894d0e           MOV word ptr [DI + 0xe],CX
1000:8d3a  895f04           MOV word ptr [BX + 0x4],BX
1000:8d3d  895f02           MOV word ptr [BX + 0x2],BX
1000:8d40  895d10           MOV word ptr [DI + 0x10],BX
1000:8d43  8a450c           MOV AL,byte ptr [DI + 0xc]
1000:8d46  2407             AND AL,0x7
1000:8d48  3c02             CMP AL,0x2
1000:8d4a  7508             JNZ 0x1000:8d54
1000:8d4c  c745120800       MOV word ptr [DI + 0x12],0x8
1000:8d51  eb19             JMP 0x1000:8d6c
LAB_1000_8d54:
1000:8d54  c435             LES SI,[DI]
1000:8d56  268b4418         MOV AX,word ptr ES:[SI + 0x18]
1000:8d5a  050300           ADD AX,0x3
1000:8d5d  2d0800           SUB AX,0x8
1000:8d60  1bd2             SBB DX,DX
1000:8d62  f7d2             NOT DX
1000:8d64  23c2             AND AX,DX
1000:8d66  050800           ADD AX,0x8
1000:8d69  894512           MOV word ptr [DI + 0x12],AX
LAB_1000_8d6c:
1000:8d6c  8bc3             MOV AX,BX
1000:8d6e  8bf3             MOV SI,BX
1000:8d70  2bd9             SUB BX,CX
1000:8d72  895cfe           MOV word ptr [SI + -0x2],BX
1000:8d75  8bf1             MOV SI,CX
1000:8d77  80cb02           OR BL,0x2
1000:8d7a  891c             MOV word ptr [SI],BX
1000:8d7c  8bd8             MOV BX,AX
1000:8d7e  894404           MOV word ptr [SI + 0x4],AX
1000:8d81  8b4702           MOV AX,word ptr [BX + 0x2]
1000:8d84  894402           MOV word ptr [SI + 0x2],AX
1000:8d87  8b7702           MOV SI,word ptr [BX + 0x2]
1000:8d8a  894c04           MOV word ptr [SI + 0x4],CX
1000:8d8d  894f02           MOV word ptr [BX + 0x2],CX
1000:8d90  8bd9             MOV BX,CX
1000:8d92  c745085e91       MOV word ptr [DI + 0x8],0x915e
1000:8d97  8b07             MOV AX,word ptr [BX]
1000:8d99  24fc             AND AL,0xfc
1000:8d9b  5e               POP SI
1000:8d9c  5f               POP DI
1000:8d9d  c3               RET

; ==== lib_shi_1000_8d9e ====
1000:8d9e  c8040000         ENTER 0x4,0x0
1000:8da2  57               PUSH DI
1000:8da3  56               PUSH SI
1000:8da4  c45e0c           LES BX,[BP + 0xc]
1000:8da7  26817f14adbe     CMP word ptr ES:[BX + 0x14],0xbead
1000:8dad  7415             JZ 0x1000:8dc4
1000:8daf  6a00             PUSH 0x0
1000:8db1  6a00             PUSH 0x0
1000:8db3  6a0a             PUSH 0xa
1000:8db5  9a83a00010       CALLF 0x1000:a083
1000:8dba  33c0             XOR AX,AX
1000:8dbc  99               CWD
1000:8dbd  5e               POP SI
1000:8dbe  5f               POP DI
1000:8dbf  c9               LEAVE
1000:8dc0  ca0a00           RETF 0xa
LAB_1000_8dc4:
1000:8dc4  1e               PUSH DS
1000:8dc5  bb1800           MOV BX,0x18
1000:8dc8  8e5e0e           MOV DS,word ptr [BP + 0xe]
1000:8dcb  8b07             MOV AX,word ptr [BX]
1000:8dcd  2bd2             SUB DX,DX
1000:8dcf  39560a           CMP word ptr [BP + 0xa],DX
1000:8dd2  775c             JA 0x1000:8e30
1000:8dd4  7205             JC 0x1000:8ddb
1000:8dd6  394608           CMP word ptr [BP + 0x8],AX
1000:8dd9  7755             JA 0x1000:8e30
LAB_1000_8ddb:
1000:8ddb  39560a           CMP word ptr [BP + 0xa],DX
1000:8dde  7505             JNZ 0x1000:8de5
1000:8de0  395608           CMP word ptr [BP + 0x8],DX
1000:8de3  7433             JZ 0x1000:8e18
LAB_1000_8de5:
1000:8de5  33db             XOR BX,BX
1000:8de7  e80afe           CALL 0x1000:8bf4
1000:8dea  8946fc           MOV word ptr [BP + -0x4],AX
1000:8ded  8956fe           MOV word ptr [BP + -0x2],DX
1000:8df0  0bd0             OR DX,AX
1000:8df2  7474             JZ 0x1000:8e68
1000:8df4  f6460601         TEST byte ptr [BP + 0x6],0x1
1000:8df8  746e             JZ 0x1000:8e68
1000:8dfa  33c0             XOR AX,AX
1000:8dfc  be1800           MOV SI,0x18
1000:8dff  8b0e1800         MOV CX,word ptr [0x18]
1000:8e03  8b5efc           MOV BX,word ptr [BP + -0x4]
1000:8e06  8b56fe           MOV DX,word ptr [BP + -0x2]
1000:8e09  8bfb             MOV DI,BX
1000:8e0b  8ec2             MOV ES,DX
1000:8e0d  d1e9             SHR CX,0x1
1000:8e0f  f3ab             STOSW.REP ES:DI
1000:8e11  7355             JNC 0x1000:8e68
1000:8e13  aa               STOSB ES:DI
1000:8e14  eb52             JMP 0x1000:8e68
LAB_1000_8e18:
1000:8e18  ff760e           PUSH word ptr [BP + 0xe]
1000:8e1b  ff760c           PUSH word ptr [BP + 0xc]
1000:8e1e  6a04             PUSH 0x4
1000:8e20  9a83a00010       CALLF 0x1000:a083
1000:8e25  2bc0             SUB AX,AX
1000:8e27  8946fe           MOV word ptr [BP + -0x2],AX
1000:8e2a  8946fc           MOV word ptr [BP + -0x4],AX
1000:8e2d  eb39             JMP 0x1000:8e68
LAB_1000_8e30:
1000:8e30  bb1c00           MOV BX,0x1c
1000:8e33  8b061c00         MOV AX,word ptr [0x1c]
1000:8e37  39560a           CMP word ptr [BP + 0xa],DX
1000:8e3a  7716             JA 0x1000:8e52
1000:8e3c  7205             JC 0x1000:8e43
1000:8e3e  394608           CMP word ptr [BP + 0x8],AX
1000:8e41  770f             JA 0x1000:8e52
LAB_1000_8e43:
1000:8e43  8b4606           MOV AX,word ptr [BP + 0x6]
1000:8e46  24fd             AND AL,0xfd
1000:8e48  8b5608           MOV DX,word ptr [BP + 0x8]
1000:8e4b  33db             XOR BX,BX
1000:8e4d  e82600           CALL 0x1000:8e76
1000:8e50  eb10             JMP 0x1000:8e62
LAB_1000_8e52:
1000:8e52  ff760a           PUSH word ptr [BP + 0xa]
1000:8e55  ff7608           PUSH word ptr [BP + 0x8]
1000:8e58  8b4606           MOV AX,word ptr [BP + 0x6]
1000:8e5b  24fd             AND AL,0xfd
1000:8e5d  33db             XOR BX,BX
1000:8e5f  e84cfb           CALL 0x1000:89ae
LAB_1000_8e62:
1000:8e62  8946fc           MOV word ptr [BP + -0x4],AX
1000:8e65  8956fe           MOV word ptr [BP + -0x2],DX
LAB_1000_8e68:
1000:8e68  1f               POP DS
1000:8e69  8b46fc           MOV AX,word ptr [BP + -0x4]
1000:8e6c  8b56fe           MOV DX,word ptr [BP + -0x2]
1000:8e6f  5e               POP SI
1000:8e70  5f               POP DI
1000:8e71  c9               LEAVE
1000:8e72  ca0a00           RETF 0xa

; ==== lib_shi_1000_8e76 ====
1000:8e76  c80e0000         ENTER 0xe,0x0
1000:8e7a  52               PUSH DX
1000:8e7b  50               PUSH AX
1000:8e7c  53               PUSH BX
1000:8e7d  57               PUSH DI
1000:8e7e  56               PUSH SI
1000:8e7f  8bf2             MOV SI,DX
1000:8e81  250200           AND AX,0x2
1000:8e84  8946fe           MOV word ptr [BP + -0x2],AX
1000:8e87  8d4c05           LEA CX,[SI + 0x5]
1000:8e8a  80e1fc           AND CL,0xfc
1000:8e8d  83e908           SUB CX,0x8
1000:8e90  1bd2             SBB DX,DX
1000:8e92  f7d2             NOT DX
1000:8e94  23ca             AND CX,DX
1000:8e96  83c108           ADD CX,0x8
1000:8e99  8bf1             MOV SI,CX
1000:8e9b  8bd8             MOV BX,AX
1000:8e9d  03d8             ADD BX,AX
1000:8e9f  035eec           ADD BX,word ptr [BP + -0x14]
1000:8ea2  8b3f             MOV DI,word ptr [BX]
1000:8ea4  0bff             OR DI,DI
1000:8ea6  7412             JZ 0x1000:8eba
1000:8ea8  897efc           MOV word ptr [BP + -0x4],DI
LAB_1000_8eab:
1000:8eab  3935             CMP word ptr [DI],SI
1000:8ead  7203             JC 0x1000:8eb2
1000:8eaf  e99600           JMP 0x1000:8f48
LAB_1000_8eb2:
1000:8eb2  8b7d08           MOV DI,word ptr [DI + 0x8]
1000:8eb5  3b7efc           CMP DI,word ptr [BP + -0x4]
1000:8eb8  75f1             JNZ 0x1000:8eab
LAB_1000_8eba:
1000:8eba  f646ee02         TEST byte ptr [BP + -0x12],0x2
1000:8ebe  7434             JZ 0x1000:8ef4
1000:8ec0  f646ee40         TEST byte ptr [BP + -0x12],0x40
1000:8ec4  752e             JNZ 0x1000:8ef4
1000:8ec6  8b5eec           MOV BX,word ptr [BP + -0x14]
1000:8ec9  837f2a00         CMP word ptr [BX + 0x2a],0x0
1000:8ecd  7425             JZ 0x1000:8ef4
1000:8ecf  8b472a           MOV AX,word ptr [BX + 0x2a]
1000:8ed2  8946fa           MOV word ptr [BP + -0x6],AX
1000:8ed5  8bc6             MOV AX,SI
1000:8ed7  ff56fa           CALL word ptr [BP + -0x6]
1000:8eda  3bc6             CMP AX,SI
1000:8edc  7216             JC 0x1000:8ef4
1000:8ede  804eee40         OR byte ptr [BP + -0x12],0x40
LAB_1000_8ee2:
1000:8ee2  8b5efe           MOV BX,word ptr [BP + -0x2]
1000:8ee5  03db             ADD BX,BX
1000:8ee7  035eec           ADD BX,word ptr [BP + -0x14]
1000:8eea  8b3f             MOV DI,word ptr [BX]
1000:8eec  8b4508           MOV AX,word ptr [DI + 0x8]
1000:8eef  8946fc           MOV word ptr [BP + -0x4],AX
1000:8ef2  ebb7             JMP 0x1000:8eab
LAB_1000_8ef4:
1000:8ef4  f646ee10         TEST byte ptr [BP + -0x12],0x10
1000:8ef8  7514             JNZ 0x1000:8f0e
1000:8efa  8b5eec           MOV BX,word ptr [BP + -0x14]
1000:8efd  6a00             PUSH 0x0
1000:8eff  ff771a           PUSH word ptr [BX + 0x1a]
1000:8f02  8b46fe           MOV AX,word ptr [BP + -0x2]
1000:8f05  33d2             XOR DX,DX
1000:8f07  e888f8           CALL 0x1000:8792
1000:8f0a  0bd0             OR DX,AX
1000:8f0c  75d4             JNZ 0x1000:8ee2
LAB_1000_8f0e:
1000:8f0e  f646ee20         TEST byte ptr [BP + -0x12],0x20
1000:8f12  752c             JNZ 0x1000:8f40
1000:8f14  8d84ff0f         LEA AX,[SI + 0xfff]
1000:8f18  2500f0           AND AX,0xf000
1000:8f1b  8b5eec           MOV BX,word ptr [BP + -0x14]
1000:8f1e  2bd2             SUB DX,DX
1000:8f20  03471e           ADD AX,word ptr [BX + 0x1e]
1000:8f23  135720           ADC DX,word ptr [BX + 0x20]
1000:8f26  3b5728           CMP DX,word ptr [BX + 0x28]
1000:8f29  7715             JA 0x1000:8f40
1000:8f2b  7205             JC 0x1000:8f32
1000:8f2d  3b4726           CMP AX,word ptr [BX + 0x26]
1000:8f30  770e             JA 0x1000:8f40
LAB_1000_8f32:
1000:8f32  6a00             PUSH 0x0
1000:8f34  56               PUSH SI
1000:8f35  8b46ee           MOV AX,word ptr [BP + -0x12]
1000:8f38  e873fa           CALL 0x1000:89ae
1000:8f3b  5e               POP SI
1000:8f3c  5f               POP DI
1000:8f3d  c9               LEAVE
1000:8f3e  c3               RET
LAB_1000_8f40:
1000:8f40  33c0             XOR AX,AX
1000:8f42  99               CWD
1000:8f43  5e               POP SI
1000:8f44  5f               POP DI
1000:8f45  c9               LEAVE
1000:8f46  c3               RET
LAB_1000_8f48:
1000:8f48  8b4504           MOV AX,word ptr [DI + 0x4]
1000:8f4b  8b5506           MOV DX,word ptr [DI + 0x6]
1000:8f4e  8946f6           MOV word ptr [BP + -0xa],AX
1000:8f51  8956f8           MOV word ptr [BP + -0x8],DX
1000:8f54  1e               PUSH DS
1000:8f55  8e5ef8           MOV DS,word ptr [BP + -0x8]
1000:8f58  33db             XOR BX,BX
1000:8f5a  8bc6             MOV AX,SI
1000:8f5c  8b56ee           MOV DX,word ptr [BP + -0x12]
1000:8f5f  e82600           CALL 0x1000:8f88
1000:8f62  8946f2           MOV word ptr [BP + -0xe],AX
1000:8f65  8956f4           MOV word ptr [BP + -0xc],DX
1000:8f68  1f               POP DS
1000:8f69  8b46f4           MOV AX,word ptr [BP + -0xc]
1000:8f6c  0b46f2           OR AX,word ptr [BP + -0xe]
1000:8f6f  7503             JNZ 0x1000:8f74
1000:8f71  e93eff           JMP 0x1000:8eb2
LAB_1000_8f74:
1000:8f74  8b5efe           MOV BX,word ptr [BP + -0x2]
1000:8f77  03db             ADD BX,BX
1000:8f79  035eec           ADD BX,word ptr [BP + -0x14]
1000:8f7c  893f             MOV word ptr [BX],DI
1000:8f7e  8b46f2           MOV AX,word ptr [BP + -0xe]
1000:8f81  8b56f4           MOV DX,word ptr [BP + -0xc]
1000:8f84  5e               POP SI
1000:8f85  5f               POP DI
1000:8f86  c9               LEAVE
1000:8f87  c3               RET

; ==== lib_crt_1000_8f88 ====
1000:8f88  c8080000         ENTER 0x8,0x0
1000:8f8c  52               PUSH DX
1000:8f8d  50               PUSH AX
1000:8f8e  53               PUSH BX
1000:8f8f  57               PUSH DI
1000:8f90  56               PUSH SI
1000:8f91  8bfb             MOV DI,BX
1000:8f93  8b5d0e           MOV BX,word ptr [DI + 0xe]
1000:8f96  895efa           MOV word ptr [BP + -0x6],BX
1000:8f99  c746fc0000       MOV word ptr [BP + -0x4],0x0
LAB_1000_8f9e:
1000:8f9e  8b0f             MOV CX,word ptr [BX]
1000:8fa0  394ef4           CMP word ptr [BP + -0xc],CX
1000:8fa3  7657             JBE 0x1000:8ffc
1000:8fa5  394efc           CMP word ptr [BP + -0x4],CX
1000:8fa8  7303             JNC 0x1000:8fad
1000:8faa  894efc           MOV word ptr [BP + -0x4],CX
LAB_1000_8fad:
1000:8fad  8b5f02           MOV BX,word ptr [BX + 0x2]
1000:8fb0  3b5efa           CMP BX,word ptr [BP + -0x6]
1000:8fb3  75e9             JNZ 0x1000:8f9e
1000:8fb5  f646f602         TEST byte ptr [BP + -0xa],0x2
1000:8fb9  742f             JZ 0x1000:8fea
1000:8fbb  f646f640         TEST byte ptr [BP + -0xa],0x40
1000:8fbf  7529             JNZ 0x1000:8fea
1000:8fc1  c41d             LES BX,[DI]
1000:8fc3  26837f2c00       CMP word ptr ES:[BX + 0x2c],0x0
1000:8fc8  7420             JZ 0x1000:8fea
1000:8fca  268b472c         MOV AX,word ptr ES:[BX + 0x2c]
1000:8fce  8946f8           MOV word ptr [BP + -0x8],AX
1000:8fd1  8bdf             MOV BX,DI
1000:8fd3  8b46f4           MOV AX,word ptr [BP + -0xc]
1000:8fd6  33d2             XOR DX,DX
1000:8fd8  ff56f8           CALL word ptr [BP + -0x8]
1000:8fdb  8946fc           MOV word ptr [BP + -0x4],AX
1000:8fde  3b46f4           CMP AX,word ptr [BP + -0xc]
1000:8fe1  7207             JC 0x1000:8fea
1000:8fe3  8b5d0e           MOV BX,word ptr [DI + 0xe]
1000:8fe6  0bdb             OR BX,BX
1000:8fe8  75b4             JNZ 0x1000:8f9e
LAB_1000_8fea:
1000:8fea  8b46fc           MOV AX,word ptr [BP + -0x4]
1000:8fed  24fc             AND AL,0xfc
1000:8fef  c45d04           LES BX,[DI + 0x4]
1000:8ff2  268907           MOV word ptr ES:[BX],AX
1000:8ff5  33c0             XOR AX,AX
1000:8ff7  99               CWD
1000:8ff8  5e               POP SI
1000:8ff9  5f               POP DI
1000:8ffa  c9               LEAVE
1000:8ffb  c3               RET
LAB_1000_8ffc:
1000:8ffc  80e1fc           AND CL,0xfc
1000:8fff  2b4ef4           SUB CX,word ptr [BP + -0xc]
1000:9002  8b76f2           MOV SI,word ptr [BP + -0xe]
1000:9005  394c12           CMP word ptr [SI + 0x12],CX
1000:9008  7630             JBE 0x1000:903a
1000:900a  8bf3             MOV SI,BX
1000:900c  8bcb             MOV CX,BX
1000:900e  8bfb             MOV DI,BX
1000:9010  8b5c02           MOV BX,word ptr [SI + 0x2]
1000:9013  8b7504           MOV SI,word ptr [DI + 0x4]
1000:9016  895c02           MOV word ptr [SI + 0x2],BX
1000:9019  8b7502           MOV SI,word ptr [DI + 0x2]
1000:901c  8b4504           MOV AX,word ptr [DI + 0x4]
1000:901f  894404           MOV word ptr [SI + 0x4],AX
1000:9022  800d01           OR byte ptr [DI],0x1
1000:9025  8b05             MOV AX,word ptr [DI]
1000:9027  24fc             AND AL,0xfc
1000:9029  03f8             ADD DI,AX
1000:902b  8946f4           MOV word ptr [BP + -0xc],AX
1000:902e  8b05             MOV AX,word ptr [DI]
1000:9030  0c02             OR AL,0x2
1000:9032  8905             MOV word ptr [DI],AX
1000:9034  894efa           MOV word ptr [BP + -0x6],CX
1000:9037  e98400           JMP 0x1000:90be
LAB_1000_903a:
1000:903a  8bf9             MOV DI,CX
1000:903c  f646f606         TEST byte ptr [BP + -0xa],0x6
1000:9040  7454             JZ 0x1000:9096
1000:9042  8bf3             MOV SI,BX
1000:9044  8a04             MOV AL,byte ptr [SI]
1000:9046  250200           AND AX,0x2
1000:9049  0b46f4           OR AX,word ptr [BP + -0xc]
1000:904c  0c01             OR AL,0x1
1000:904e  8904             MOV word ptr [SI],AX
1000:9050  8b4402           MOV AX,word ptr [SI + 0x2]
1000:9053  8b7404           MOV SI,word ptr [SI + 0x4]
1000:9056  894402           MOV word ptr [SI + 0x2],AX
1000:9059  8bf3             MOV SI,BX
1000:905b  8b4404           MOV AX,word ptr [SI + 0x4]
1000:905e  8b7402           MOV SI,word ptr [SI + 0x2]
1000:9061  894404           MOV word ptr [SI + 0x4],AX
1000:9064  895efa           MOV word ptr [BP + -0x6],BX
1000:9067  035ef4           ADD BX,word ptr [BP + -0xc]
1000:906a  8979fe           MOV word ptr [BX + DI + -0x2],DI
1000:906d  8bc7             MOV AX,DI
1000:906f  0c02             OR AL,0x2
1000:9071  8907             MOV word ptr [BX],AX
1000:9073  8b76f2           MOV SI,word ptr [BP + -0xe]
1000:9076  8b4410           MOV AX,word ptr [SI + 0x10]
1000:9079  8946fc           MOV word ptr [BP + -0x4],AX
1000:907c  894704           MOV word ptr [BX + 0x4],AX
1000:907f  8b76fc           MOV SI,word ptr [BP + -0x4]
1000:9082  8b4402           MOV AX,word ptr [SI + 0x2]
1000:9085  894702           MOV word ptr [BX + 0x2],AX
1000:9088  8b7402           MOV SI,word ptr [SI + 0x2]
1000:908b  895c04           MOV word ptr [SI + 0x4],BX
1000:908e  8b76fc           MOV SI,word ptr [BP + -0x4]
1000:9091  895c02           MOV word ptr [SI + 0x2],BX
1000:9094  eb28             JMP 0x1000:90be
LAB_1000_9096:
1000:9096  8bc7             MOV AX,DI
1000:9098  03c3             ADD AX,BX
1000:909a  8bf0             MOV SI,AX
1000:909c  8946fa           MOV word ptr [BP + -0x6],AX
1000:909f  897cfe           MOV word ptr [SI + -0x2],DI
1000:90a2  8bc7             MOV AX,DI
1000:90a4  0c02             OR AL,0x2
1000:90a6  8907             MOV word ptr [BX],AX
1000:90a8  8b5f02           MOV BX,word ptr [BX + 0x2]
1000:90ab  8b76fa           MOV SI,word ptr [BP + -0x6]
1000:90ae  0376f4           ADD SI,word ptr [BP + -0xc]
1000:90b1  800c02           OR byte ptr [SI],0x2
1000:90b4  8b46f4           MOV AX,word ptr [BP + -0xc]
1000:90b7  8b76fa           MOV SI,word ptr [BP + -0x6]
1000:90ba  0c01             OR AL,0x1
1000:90bc  8904             MOV word ptr [SI],AX
LAB_1000_90be:
1000:90be  8b76f2           MOV SI,word ptr [BP + -0xe]
1000:90c1  895c0e           MOV word ptr [SI + 0xe],BX
1000:90c4  f646f601         TEST byte ptr [BP + -0xa],0x1
1000:90c8  7417             JZ 0x1000:90e1
1000:90ca  33c0             XOR AX,AX
1000:90cc  8b76fa           MOV SI,word ptr [BP + -0x6]
1000:90cf  8b4ef4           MOV CX,word ptr [BP + -0xc]
1000:90d2  83e902           SUB CX,0x2
1000:90d5  8d7c02           LEA DI,[SI + 0x2]
1000:90d8  1e               PUSH DS
1000:90d9  07               POP ES
1000:90da  d1e9             SHR CX,0x1
1000:90dc  f3ab             STOSW.REP ES:DI
1000:90de  7301             JNC 0x1000:90e1
1000:90e0  aa               STOSB ES:DI
LAB_1000_90e1:
1000:90e1  f646f602         TEST byte ptr [BP + -0xa],0x2
1000:90e5  7423             JZ 0x1000:910a
1000:90e7  8b4704           MOV AX,word ptr [BX + 0x4]
1000:90ea  394702           CMP word ptr [BX + 0x2],AX
1000:90ed  751b             JNZ 0x1000:910a
1000:90ef  8b5ef2           MOV BX,word ptr [BP + -0xe]
1000:90f2  8b7710           MOV SI,word ptr [BX + 0x10]
1000:90f5  8b7402           MOV SI,word ptr [SI + 0x2]
1000:90f8  8b04             MOV AX,word ptr [SI]
1000:90fa  24fc             AND AL,0xfc
1000:90fc  c47704           LES SI,[BX + 0x4]
1000:90ff  268904           MOV word ptr ES:[SI],AX
1000:9102  c45f04           LES BX,[BX + 0x4]
1000:9105  26804f0380       OR byte ptr ES:[BX + 0x3],0x80
LAB_1000_910a:
1000:910a  8b5ef2           MOV BX,word ptr [BP + -0xe]
1000:910d  ff470a           INC word ptr [BX + 0xa]
1000:9110  8b46fa           MOV AX,word ptr [BP + -0x6]
1000:9113  050200           ADD AX,0x2
1000:9116  8cda             MOV DX,DS
1000:9118  5e               POP SI
1000:9119  5f               POP DI
1000:911a  c9               LEAVE
1000:911b  c3               RET

; ==== shi_free ====
1000:911c  c8060000         ENTER 0x6,0x0
1000:9120  8b4608           MOV AX,word ptr [BP + 0x8]
1000:9123  8bc8             MOV CX,AX
1000:9125  2bdb             SUB BX,BX
1000:9127  8ec0             MOV ES,AX
1000:9129  268b060c00       MOV AX,word ptr ES:[0xc]
1000:912e  24f8             AND AL,0xf8
1000:9130  3dd0ca           CMP AX,0xcad0
1000:9133  740f             JZ 0x1000:9144
1000:9135  53               PUSH BX
1000:9136  53               PUSH BX
1000:9137  6a0e             PUSH 0xe
1000:9139  9a83a00010       CALLF 0x1000:a083
1000:913e  33c0             XOR AX,AX
1000:9140  c9               LEAVE
1000:9141  ca0400           RETF 0x4
LAB_1000_9144:
1000:9144  1e               PUSH DS
1000:9145  bb0800           MOV BX,0x8
1000:9148  8e5e08           MOV DS,word ptr [BP + 0x8]
1000:914b  8b07             MOV AX,word ptr [BX]
1000:914d  8946fa           MOV word ptr [BP + -0x6],AX
1000:9150  8b5e06           MOV BX,word ptr [BP + 0x6]
1000:9153  ff56fa           CALL word ptr [BP + -0x6]
1000:9156  1f               POP DS
1000:9157  b80100           MOV AX,0x1
1000:915a  c9               LEAVE
1000:915b  ca0400           RETF 0x4

; ==== lib_shi_1000_922a ====
1000:922a  c80a0000         ENTER 0xa,0x0
1000:922e  57               PUSH DI
1000:922f  56               PUSH SI
1000:9230  8b460e           MOV AX,word ptr [BP + 0xe]
1000:9233  8bc8             MOV CX,AX
1000:9235  2bdb             SUB BX,BX
1000:9237  8ec0             MOV ES,AX
1000:9239  268b060c00       MOV AX,word ptr ES:[0xc]
1000:923e  24f8             AND AL,0xf8
1000:9240  3dd0ca           CMP AX,0xcad0
1000:9243  7413             JZ 0x1000:9258
1000:9245  53               PUSH BX
1000:9246  53               PUSH BX
1000:9247  6a0e             PUSH 0xe
LAB_1000_9249:
1000:9249  9a83a00010       CALLF 0x1000:a083
LAB_1000_924e:
1000:924e  33c0             XOR AX,AX
1000:9250  99               CWD
1000:9251  5e               POP SI
1000:9252  5f               POP DI
1000:9253  c9               LEAVE
1000:9254  ca0a00           RETF 0xa
LAB_1000_9258:
1000:9258  1e               PUSH DS
1000:9259  33db             XOR BX,BX
1000:925b  8e5e0e           MOV DS,word ptr [BP + 0xe]
1000:925e  8b07             MOV AX,word ptr [BX]
1000:9260  8b5702           MOV DX,word ptr [BX + 0x2]
1000:9263  8946fc           MOV word ptr [BP + -0x4],AX
1000:9266  8956fe           MOV word ptr [BP + -0x2],DX
1000:9269  f6460608         TEST byte ptr [BP + 0x6],0x8
1000:926d  7405             JZ 0x1000:9274
1000:926f  33c0             XOR AX,AX
1000:9271  99               CWD
1000:9272  eb05             JMP 0x1000:9279
LAB_1000_9274:
1000:9274  8d460c           LEA AX,[BP + 0xc]
1000:9277  8cd2             MOV DX,SS
LAB_1000_9279:
1000:9279  8946f6           MOV word ptr [BP + -0xa],AX
1000:927c  8956f8           MOV word ptr [BP + -0x8],DX
1000:927f  52               PUSH DX
1000:9280  50               PUSH AX
1000:9281  ff7606           PUSH word ptr [BP + 0x6]
1000:9284  8b5e0c           MOV BX,word ptr [BP + 0xc]
1000:9287  8b4608           MOV AX,word ptr [BP + 0x8]
1000:928a  8b560a           MOV DX,word ptr [BP + 0xa]
1000:928d  e87e00           CALL 0x1000:930e
1000:9290  8946fa           MOV word ptr [BP + -0x6],AX
1000:9293  1f               POP DS
1000:9294  837efa00         CMP word ptr [BP + -0x6],0x0
1000:9298  750c             JNZ 0x1000:92a6
1000:929a  8b460c           MOV AX,word ptr [BP + 0xc]
1000:929d  8b560e           MOV DX,word ptr [BP + 0xe]
1000:92a0  5e               POP SI
1000:92a1  5f               POP DI
1000:92a2  c9               LEAVE
1000:92a3  ca0a00           RETF 0xa
LAB_1000_92a6:
1000:92a6  f6460608         TEST byte ptr [BP + 0x6],0x8
1000:92aa  754c             JNZ 0x1000:92f8
1000:92ac  ff76fe           PUSH word ptr [BP + -0x2]
1000:92af  ff76fc           PUSH word ptr [BP + -0x4]
1000:92b2  ff760a           PUSH word ptr [BP + 0xa]
1000:92b5  ff7608           PUSH word ptr [BP + 0x8]
1000:92b8  ff7606           PUSH word ptr [BP + 0x6]
1000:92bb  9a9e8d0010       CALLF 0x1000:8d9e
1000:92c0  8946f6           MOV word ptr [BP + -0xa],AX
1000:92c3  8956f8           MOV word ptr [BP + -0x8],DX
1000:92c6  0bd0             OR DX,AX
1000:92c8  7421             JZ 0x1000:92eb
1000:92ca  8b460c           MOV AX,word ptr [BP + 0xc]
1000:92cd  8b560e           MOV DX,word ptr [BP + 0xe]
1000:92d0  8b4efa           MOV CX,word ptr [BP + -0x6]
1000:92d3  1e               PUSH DS
1000:92d4  8bf0             MOV SI,AX
1000:92d6  8eda             MOV DS,DX
1000:92d8  c47ef6           LES DI,[BP + -0xa]
1000:92db  d1e9             SHR CX,0x1
1000:92dd  f3a5             MOVSW.REP ES:DI,SI
1000:92df  13c9             ADC CX,CX
1000:92e1  f3a4             MOVSB.REP ES:DI,SI
1000:92e3  1f               POP DS
1000:92e4  52               PUSH DX
1000:92e5  50               PUSH AX
1000:92e6  9a1c910010       CALLF 0x1000:911c
LAB_1000_92eb:
1000:92eb  8b46f6           MOV AX,word ptr [BP + -0xa]
1000:92ee  8b56f8           MOV DX,word ptr [BP + -0x8]
1000:92f1  5e               POP SI
1000:92f2  5f               POP DI
1000:92f3  c9               LEAVE
1000:92f4  ca0a00           RETF 0xa
LAB_1000_92f8:
1000:92f8  8b460a           MOV AX,word ptr [BP + 0xa]
1000:92fb  0b4608           OR AX,word ptr [BP + 0x8]
1000:92fe  7503             JNZ 0x1000:9303
1000:9300  e94bff           JMP 0x1000:924e
LAB_1000_9303:
1000:9303  ff76fe           PUSH word ptr [BP + -0x2]
1000:9306  ff76fc           PUSH word ptr [BP + -0x4]
1000:9309  6a05             PUSH 0x5
1000:930b  e93bff           JMP 0x1000:9249

; ==== lib_shi_1000_930e ====
1000:930e  c8080000         ENTER 0x8,0x0
1000:9312  52               PUSH DX
1000:9313  50               PUSH AX
1000:9314  53               PUSH BX
1000:9315  57               PUSH DI
1000:9316  56               PUSH SI
1000:9317  8bc2             MOV AX,DX
1000:9319  0b46f4           OR AX,word ptr [BP + -0xc]
1000:931c  7532             JNZ 0x1000:9350
1000:931e  8b7606           MOV SI,word ptr [BP + 0x6]
1000:9321  ff360200         PUSH word ptr [0x2]
1000:9325  ff360000         PUSH word ptr [0x0]
1000:9329  6a04             PUSH 0x4
1000:932b  9a83a00010       CALLF 0x1000:a083
1000:9330  8b4608           MOV AX,word ptr [BP + 0x8]
1000:9333  0bc6             OR AX,SI
1000:9335  740f             JZ 0x1000:9346
1000:9337  8e4608           MOV ES,word ptr [BP + 0x8]
1000:933a  2bc0             SUB AX,AX
1000:933c  26894402         MOV word ptr ES:[SI + 0x2],AX
1000:9340  268904           MOV word ptr ES:[SI],AX
1000:9343  e96401           JMP 0x1000:94aa
LAB_1000_9346:
1000:9346  b80100           MOV AX,0x1
1000:9349  5e               POP SI
1000:934a  5f               POP DI
1000:934b  c9               LEAVE
1000:934c  c20600           RET 0x6
LAB_1000_9350:
1000:9350  8a060c00         MOV AL,byte ptr [0xc]
1000:9354  250700           AND AX,0x7
1000:9357  7429             JZ 0x1000:9382
1000:9359  48               DEC AX
1000:935a  7503             JNZ 0x1000:935f
1000:935c  e9d100           JMP 0x1000:9430
LAB_1000_935f:
1000:935f  48               DEC AX
1000:9360  7420             JZ 0x1000:9382
1000:9362  48               DEC AX
1000:9363  7503             JNZ 0x1000:9368
1000:9365  e9e400           JMP 0x1000:944c
LAB_1000_9368:
1000:9368  8b5e06           MOV BX,word ptr [BP + 0x6]
1000:936b  8b4608           MOV AX,word ptr [BP + 0x8]
1000:936e  0bc3             OR AX,BX
1000:9370  74d4             JZ 0x1000:9346
1000:9372  8e4608           MOV ES,word ptr [BP + 0x8]
1000:9375  2bc0             SUB AX,AX
1000:9377  26894702         MOV word ptr ES:[BX + 0x2],AX
1000:937b  268907           MOV word ptr ES:[BX],AX
1000:937e  e92901           JMP 0x1000:94aa
LAB_1000_9382:
1000:9382  8b76f2           MOV SI,word ptr [BP + -0xe]
1000:9385  83ee02           SUB SI,0x2
1000:9388  8b04             MOV AX,word ptr [SI]
1000:938a  25fc7f           AND AX,0x7ffc
1000:938d  2d0200           SUB AX,0x2
1000:9390  8946fe           MOV word ptr [BP + -0x2],AX
1000:9393  f6440180         TEST byte ptr [SI + 0x1],0x80
1000:9397  7404             JZ 0x1000:939d
1000:9399  836efe04         SUB word ptr [BP + -0x2],0x4
LAB_1000_939d:
1000:939d  8b46fe           MOV AX,word ptr [BP + -0x2]
1000:93a0  2bd2             SUB DX,DX
1000:93a2  3b56f6           CMP DX,word ptr [BP + -0xa]
1000:93a5  7725             JA 0x1000:93cc
1000:93a7  7205             JC 0x1000:93ae
1000:93a9  3b46f4           CMP AX,word ptr [BP + -0xc]
1000:93ac  731e             JNC 0x1000:93cc
LAB_1000_93ae:
1000:93ae  c41e0000         LES BX,[0x0]
1000:93b2  268b471c         MOV AX,word ptr ES:[BX + 0x1c]
1000:93b6  3b56f6           CMP DX,word ptr [BP + -0xa]
1000:93b9  7711             JA 0x1000:93cc
1000:93bb  7205             JC 0x1000:93c2
1000:93bd  3b46f4           CMP AX,word ptr [BP + -0xc]
1000:93c0  730a             JNC 0x1000:93cc
LAB_1000_93c2:
1000:93c2  8b46fe           MOV AX,word ptr [BP + -0x2]
1000:93c5  5e               POP SI
1000:93c6  5f               POP DI
1000:93c7  c9               LEAVE
1000:93c8  c20600           RET 0x6
LAB_1000_93cc:
1000:93cc  8b46f4           MOV AX,word ptr [BP + -0xc]
1000:93cf  8bde             MOV BX,SI
1000:93d1  e8de00           CALL 0x1000:94b2
1000:93d4  0bc0             OR AX,AX
1000:93d6  74ea             JZ 0x1000:93c2
1000:93d8  f6460401         TEST byte ptr [BP + 0x4],0x1
1000:93dc  7503             JNZ 0x1000:93e1
1000:93de  e9c900           JMP 0x1000:94aa
LAB_1000_93e1:
1000:93e1  8b04             MOV AX,word ptr [SI]
1000:93e3  25fc7f           AND AX,0x7ffc
1000:93e6  2d0200           SUB AX,0x2
1000:93e9  8946fc           MOV word ptr [BP + -0x4],AX
1000:93ec  8b46fe           MOV AX,word ptr [BP + -0x2]
1000:93ef  3946f4           CMP word ptr [BP + -0xc],AX
1000:93f2  7620             JBE 0x1000:9414
1000:93f4  33c0             XOR AX,AX
1000:93f6  8b5efe           MOV BX,word ptr [BP + -0x2]
1000:93f9  035ef2           ADD BX,word ptr [BP + -0xe]
1000:93fc  8b4efc           MOV CX,word ptr [BP + -0x4]
1000:93ff  2b4efe           SUB CX,word ptr [BP + -0x2]
LAB_1000_9402:
1000:9402  8bfb             MOV DI,BX
1000:9404  1e               PUSH DS
1000:9405  07               POP ES
1000:9406  d1e9             SHR CX,0x1
1000:9408  f3ab             STOSW.REP ES:DI
1000:940a  7203             JC 0x1000:940f
1000:940c  e99b00           JMP 0x1000:94aa
LAB_1000_940f:
1000:940f  aa               STOSB ES:DI
1000:9410  e99700           JMP 0x1000:94aa
LAB_1000_9414:
1000:9414  8b46fc           MOV AX,word ptr [BP + -0x4]
1000:9417  3946f4           CMP word ptr [BP + -0xc],AX
1000:941a  7203             JC 0x1000:941f
1000:941c  e98b00           JMP 0x1000:94aa
LAB_1000_941f:
1000:941f  33c0             XOR AX,AX
1000:9421  8b5ef4           MOV BX,word ptr [BP + -0xc]
1000:9424  035ef2           ADD BX,word ptr [BP + -0xe]
1000:9427  8b4efc           MOV CX,word ptr [BP + -0x4]
1000:942a  2b4ef4           SUB CX,word ptr [BP + -0xc]
1000:942d  ebd3             JMP 0x1000:9402
LAB_1000_9430:
1000:9430  c41e0000         LES BX,[0x0]
1000:9434  2bd2             SUB DX,DX
1000:9436  268b4718         MOV AX,word ptr ES:[BX + 0x18]
1000:943a  3b56f6           CMP DX,word ptr [BP + -0xa]
1000:943d  776b             JA 0x1000:94aa
1000:943f  726b             JC 0x1000:94ac
1000:9441  3b46f4           CMP AX,word ptr [BP + -0xc]
1000:9444  7364             JNC 0x1000:94aa
1000:9446  5e               POP SI
1000:9447  5f               POP DI
1000:9448  c9               LEAVE
1000:9449  c20600           RET 0x6
LAB_1000_944c:
1000:944c  8b7606           MOV SI,word ptr [BP + 0x6]
1000:944f  8b4608           MOV AX,word ptr [BP + 0x8]
1000:9452  0bc6             OR AX,SI
1000:9454  7434             JZ 0x1000:948a
1000:9456  c41e0000         LES BX,[0x0]
1000:945a  2bd2             SUB DX,DX
1000:945c  268b471c         MOV AX,word ptr ES:[BX + 0x1c]
1000:9460  3b56f6           CMP DX,word ptr [BP + -0xa]
1000:9463  7225             JC 0x1000:948a
1000:9465  7705             JA 0x1000:946c
1000:9467  3b46f4           CMP AX,word ptr [BP + -0xc]
1000:946a  721e             JC 0x1000:948a
LAB_1000_946c:
1000:946c  1e               PUSH DS
1000:946d  ff76f2           PUSH word ptr [BP + -0xe]
1000:9470  9ada950010       CALLF 0x1000:95da
1000:9475  3b56f6           CMP DX,word ptr [BP + -0xa]
1000:9478  7232             JC 0x1000:94ac
1000:947a  7705             JA 0x1000:9481
1000:947c  3b46f4           CMP AX,word ptr [BP + -0xc]
1000:947f  762b             JBE 0x1000:94ac
LAB_1000_9481:
1000:9481  8b46f4           MOV AX,word ptr [BP + -0xc]
1000:9484  5e               POP SI
1000:9485  5f               POP DI
1000:9486  c9               LEAVE
1000:9487  c20600           RET 0x6
LAB_1000_948a:
1000:948a  ff7608           PUSH word ptr [BP + 0x8]
1000:948d  56               PUSH SI
1000:948e  ff7604           PUSH word ptr [BP + 0x4]
1000:9491  33db             XOR BX,BX
1000:9493  8b46f4           MOV AX,word ptr [BP + -0xc]
1000:9496  8b56f6           MOV DX,word ptr [BP + -0xa]
1000:9499  e8ccf5           CALL 0x1000:8a68
1000:949c  0bc0             OR AX,AX
1000:949e  750a             JNZ 0x1000:94aa
1000:94a0  8b4608           MOV AX,word ptr [BP + 0x8]
1000:94a3  0bc6             OR AX,SI
1000:94a5  7503             JNZ 0x1000:94aa
1000:94a7  e99cfe           JMP 0x1000:9346
LAB_1000_94aa:
1000:94aa  33c0             XOR AX,AX
LAB_1000_94ac:
1000:94ac  5e               POP SI
1000:94ad  5f               POP DI
1000:94ae  c9               LEAVE
1000:94af  c20600           RET 0x6

; ==== lib_crt_1000_94b2 ====
1000:94b2  c8060000         ENTER 0x6,0x0
1000:94b6  57               PUSH DI
1000:94b7  56               PUSH SI
1000:94b8  8bfb             MOV DI,BX
1000:94ba  8bc8             MOV CX,AX
1000:94bc  8b05             MOV AX,word ptr [DI]
1000:94be  25fc7f           AND AX,0x7ffc
1000:94c1  8946fa           MOV word ptr [BP + -0x6],AX
1000:94c4  8bd1             MOV DX,CX
1000:94c6  83c205           ADD DX,0x5
1000:94c9  80e2fc           AND DL,0xfc
1000:94cc  83ea08           SUB DX,0x8
1000:94cf  1bf6             SBB SI,SI
1000:94d1  f7d6             NOT SI
1000:94d3  23d6             AND DX,SI
1000:94d5  83c208           ADD DX,0x8
1000:94d8  8bca             MOV CX,DX
1000:94da  3bc8             CMP CX,AX
1000:94dc  7752             JA 0x1000:9530
1000:94de  2bc2             SUB AX,DX
1000:94e0  8946fe           MOV word ptr [BP + -0x2],AX
1000:94e3  3b061200         CMP AX,word ptr [0x12]
1000:94e7  7303             JNC 0x1000:94ec
1000:94e9  e9d000           JMP 0x1000:95bc
LAB_1000_94ec:
1000:94ec  8b5efa           MOV BX,word ptr [BP + -0x6]
1000:94ef  03df             ADD BX,DI
1000:94f1  f60701           TEST byte ptr [BX],0x1
1000:94f4  7526             JNZ 0x1000:951c
1000:94f6  8b07             MOV AX,word ptr [BX]
1000:94f8  24fc             AND AL,0xfc
1000:94fa  0146fe           ADD word ptr [BP + -0x2],AX
1000:94fd  3b1e0e00         CMP BX,word ptr [0xe]
1000:9501  7507             JNZ 0x1000:950a
1000:9503  8b4702           MOV AX,word ptr [BX + 0x2]
1000:9506  89060e00         MOV word ptr [0xe],AX
LAB_1000_950a:
1000:950a  8b7704           MOV SI,word ptr [BX + 0x4]
1000:950d  8b4702           MOV AX,word ptr [BX + 0x2]
1000:9510  894402           MOV word ptr [SI + 0x2],AX
1000:9513  8b7702           MOV SI,word ptr [BX + 0x2]
1000:9516  8b4704           MOV AX,word ptr [BX + 0x4]
1000:9519  894404           MOV word ptr [SI + 0x4],AX
LAB_1000_951c:
1000:951c  c41e0400         LES BX,[0x4]
1000:9520  268b07           MOV AX,word ptr ES:[BX]
1000:9523  3946fe           CMP word ptr [BP + -0x2],AX
1000:9526  7653             JBE 0x1000:957b
1000:9528  8b46fe           MOV AX,word ptr [BP + -0x2]
1000:952b  268907           MOV word ptr ES:[BX],AX
1000:952e  eb4b             JMP 0x1000:957b
LAB_1000_9530:
1000:9530  8bd8             MOV BX,AX
1000:9532  03df             ADD BX,DI
1000:9534  f60701           TEST byte ptr [BX],0x1
1000:9537  7403             JZ 0x1000:953c
1000:9539  e99800           JMP 0x1000:95d4
LAB_1000_953c:
1000:953c  8b07             MOV AX,word ptr [BX]
1000:953e  24fc             AND AL,0xfc
1000:9540  0346fa           ADD AX,word ptr [BP + -0x6]
1000:9543  3bc2             CMP AX,DX
1000:9545  7303             JNC 0x1000:954a
1000:9547  e98a00           JMP 0x1000:95d4
LAB_1000_954a:
1000:954a  3b1e0e00         CMP BX,word ptr [0xe]
1000:954e  7507             JNZ 0x1000:9557
1000:9550  8b4702           MOV AX,word ptr [BX + 0x2]
1000:9553  89060e00         MOV word ptr [0xe],AX
LAB_1000_9557:
1000:9557  8b7704           MOV SI,word ptr [BX + 0x4]
1000:955a  8b4702           MOV AX,word ptr [BX + 0x2]
1000:955d  894402           MOV word ptr [SI + 0x2],AX
1000:9560  8b7702           MOV SI,word ptr [BX + 0x2]
1000:9563  8b4704           MOV AX,word ptr [BX + 0x4]
1000:9566  894404           MOV word ptr [SI + 0x4],AX
1000:9569  8b07             MOV AX,word ptr [BX]
1000:956b  24fc             AND AL,0xfc
1000:956d  0346fa           ADD AX,word ptr [BP + -0x6]
1000:9570  2bc2             SUB AX,DX
1000:9572  8946fe           MOV word ptr [BP + -0x2],AX
1000:9575  3b061200         CMP AX,word ptr [0x12]
1000:9579  7249             JC 0x1000:95c4
LAB_1000_957b:
1000:957b  8b05             MOV AX,word ptr [DI]
1000:957d  250380           AND AX,0x8003
1000:9580  0bc2             OR AX,DX
1000:9582  8905             MOV word ptr [DI],AX
1000:9584  8b46fe           MOV AX,word ptr [BP + -0x2]
1000:9587  8bda             MOV BX,DX
1000:9589  0c02             OR AL,0x2
1000:958b  8901             MOV word ptr [BX + DI],AX
1000:958d  03df             ADD BX,DI
1000:958f  8b061000         MOV AX,word ptr [0x10]
1000:9593  894704           MOV word ptr [BX + 0x4],AX
1000:9596  8b361000         MOV SI,word ptr [0x10]
1000:959a  8b4402           MOV AX,word ptr [SI + 0x2]
1000:959d  894702           MOV word ptr [BX + 0x2],AX
1000:95a0  8b361000         MOV SI,word ptr [0x10]
1000:95a4  8b7402           MOV SI,word ptr [SI + 0x2]
1000:95a7  895c04           MOV word ptr [SI + 0x4],BX
1000:95aa  8b361000         MOV SI,word ptr [0x10]
1000:95ae  895c02           MOV word ptr [SI + 0x2],BX
1000:95b1  8b46fe           MOV AX,word ptr [BP + -0x2]
1000:95b4  03d8             ADD BX,AX
1000:95b6  8947fe           MOV word ptr [BX + -0x2],AX
1000:95b9  8027fd           AND byte ptr [BX],0xfd
LAB_1000_95bc:
1000:95bc  b80100           MOV AX,0x1
1000:95bf  5e               POP SI
1000:95c0  5f               POP DI
1000:95c1  c9               LEAVE
1000:95c2  c3               RET
LAB_1000_95c4:
1000:95c4  8b07             MOV AX,word ptr [BX]
1000:95c6  24fc             AND AL,0xfc
1000:95c8  0105             ADD word ptr [DI],AX
1000:95ca  8b37             MOV SI,word ptr [BX]
1000:95cc  83e6fc           AND SI,0xfffc
1000:95cf  800802           OR byte ptr [BX + SI],0x2
1000:95d2  ebe8             JMP 0x1000:95bc
LAB_1000_95d4:
1000:95d4  33c0             XOR AX,AX
1000:95d6  5e               POP SI
1000:95d7  5f               POP DI
1000:95d8  c9               LEAVE
1000:95d9  c3               RET

; ==== lib_shi_1000_95da ====
1000:95da  c8080000         ENTER 0x8,0x0
1000:95de  8b4608           MOV AX,word ptr [BP + 0x8]
1000:95e1  8bc8             MOV CX,AX
1000:95e3  2bdb             SUB BX,BX
1000:95e5  8ec0             MOV ES,AX
1000:95e7  895ef8           MOV word ptr [BP + -0x8],BX
1000:95ea  268b060c00       MOV AX,word ptr ES:[0xc]
1000:95ef  24f8             AND AL,0xf8
1000:95f1  3dd0ca           CMP AX,0xcad0
1000:95f4  7412             JZ 0x1000:9608
1000:95f6  53               PUSH BX
1000:95f7  53               PUSH BX
1000:95f8  6a0e             PUSH 0xe
1000:95fa  9a83a00010       CALLF 0x1000:a083
LAB_1000_95ff:
1000:95ff  b8ffff           MOV AX,0xffff
1000:9602  99               CWD
1000:9603  c9               LEAVE
1000:9604  ca0400           RETF 0x4
LAB_1000_9608:
1000:9608  8b5ef8           MOV BX,word ptr [BP + -0x8]
1000:960b  268a470c         MOV AL,byte ptr ES:[BX + 0xc]
1000:960f  250700           AND AX,0x7
1000:9612  740c             JZ 0x1000:9620
1000:9614  48               DEC AX
1000:9615  7437             JZ 0x1000:964e
1000:9617  48               DEC AX
1000:9618  7406             JZ 0x1000:9620
1000:961a  48               DEC AX
1000:961b  743f             JZ 0x1000:965c
1000:961d  ebe0             JMP 0x1000:95ff
LAB_1000_9620:
1000:9620  c45e06           LES BX,[BP + 0x6]
1000:9623  268b47fe         MOV AX,word ptr ES:[BX + -0x2]
1000:9627  8bc8             MOV CX,AX
1000:9629  25fc7f           AND AX,0x7ffc
1000:962c  2d0200           SUB AX,0x2
1000:962f  8946fc           MOV word ptr [BP + -0x4],AX
1000:9632  c746fe0000       MOV word ptr [BP + -0x2],0x0
1000:9637  f6c580           TEST CH,0x80
1000:963a  7408             JZ 0x1000:9644
1000:963c  836efc04         SUB word ptr [BP + -0x4],0x4
1000:9640  835efe00         SBB word ptr [BP + -0x2],0x0
LAB_1000_9644:
1000:9644  8b46fc           MOV AX,word ptr [BP + -0x4]
1000:9647  8b56fe           MOV DX,word ptr [BP + -0x2]
1000:964a  c9               LEAVE
1000:964b  ca0400           RETF 0x4
LAB_1000_964e:
1000:964e  26c41f           LES BX,ES:[BX]
1000:9651  2bd2             SUB DX,DX
1000:9653  268b4718         MOV AX,word ptr ES:[BX + 0x18]
1000:9657  c9               LEAVE
1000:9658  ca0400           RETF 0x4
LAB_1000_965c:
1000:965c  8bd1             MOV DX,CX
1000:965e  2bc9             SUB CX,CX
1000:9660  52               PUSH DX
1000:9661  51               PUSH CX
1000:9662  9afc980010       CALLF 0x1000:98fc
1000:9667  2d1400           SUB AX,0x14
1000:966a  83da00           SBB DX,0x0
1000:966d  c9               LEAVE
1000:966e  ca0400           RETF 0x4

; ==== shi_InitDefaultPool ====
1000:9672  9a30a30010       CALLF 0x1000:a330
1000:9677  0bc0             OR AX,AX
1000:9679  7503             JNZ 0x1000:967e
1000:967b  99               CWD
1000:967c  cb               RETF
LAB_1000_967e:
1000:967e  a14e0a           MOV AX,[0xa4e]
1000:9681  0b064c0a         OR AX,word ptr [0xa4c]
1000:9685  754e             JNZ 0x1000:96d5
1000:9687  b80100           MOV AX,0x1
1000:968a  a3640a           MOV [0xa64],AX
1000:968d  a3660a           MOV [0xa66],AX
1000:9690  ff366c0a         PUSH word ptr [0xa6c]
1000:9694  9afe9a0010       CALLF 0x1000:9afe
1000:9699  a34c0a           MOV [0xa4c],AX
1000:969c  89164e0a         MOV word ptr [0xa4e],DX
1000:96a0  8bc2             MOV AX,DX
1000:96a2  0b064c0a         OR AX,word ptr [0xa4c]
1000:96a6  742d             JZ 0x1000:96d5
1000:96a8  833e680a00       CMP word ptr [0xa68],0x0
1000:96ad  740e             JZ 0x1000:96bd
1000:96af  52               PUSH DX
1000:96b0  ff364c0a         PUSH word ptr [0xa4c]
1000:96b4  ff36680a         PUSH word ptr [0xa68]
1000:96b8  9a6c9c0010       CALLF 0x1000:9c6c
LAB_1000_96bd:
1000:96bd  833e6a0aff       CMP word ptr [0xa6a],-0x1
1000:96c2  7411             JZ 0x1000:96d5
1000:96c4  ff364e0a         PUSH word ptr [0xa4e]
1000:96c8  ff364c0a         PUSH word ptr [0xa4c]
1000:96cc  ff366a0a         PUSH word ptr [0xa6a]
1000:96d0  9a169d0010       CALLF 0x1000:9d16
LAB_1000_96d5:
1000:96d5  9a34a30010       CALLF 0x1000:a334
1000:96da  a14c0a           MOV AX,[0xa4c]
1000:96dd  8b164e0a         MOV DX,word ptr [0xa4e]
1000:96e1  cb               RETF

; ==== lib_shi_1000_96e2 ====
1000:96e2  c8080000         ENTER 0x8,0x0
1000:96e6  57               PUSH DI
1000:96e7  56               PUSH SI
1000:96e8  8b5e06           MOV BX,word ptr [BP + 0x6]
1000:96eb  be3200           MOV SI,0x32
1000:96ee  c746fc0100       MOV word ptr [BP + -0x4],0x1
1000:96f3  2bc0             SUB AX,AX
1000:96f5  8946fa           MOV word ptr [BP + -0x6],AX
1000:96f8  8946f8           MOV word ptr [BP + -0x8],AX
1000:96fb  f6c710           TEST BH,0x10
1000:96fe  7413             JZ 0x1000:9713
1000:9700  39460a           CMP word ptr [BP + 0xa],AX
1000:9703  7506             JNZ 0x1000:970b
1000:9705  837e08f0         CMP word ptr [BP + 0x8],-0x10
1000:9709  7608             JBE 0x1000:9713
LAB_1000_970b:
1000:970b  c74608f0ff       MOV word ptr [BP + 0x8],0xfff0
1000:9710  89460a           MOV word ptr [BP + 0xa],AX
LAB_1000_9713:
1000:9713  f6c701           TEST BH,0x1
1000:9716  7403             JZ 0x1000:971b
1000:9718  be7200           MOV SI,0x72
LAB_1000_971b:
1000:971b  f6c301           TEST BL,0x1
1000:971e  7404             JZ 0x1000:9724
1000:9720  81ce0020         OR SI,0x2000
LAB_1000_9724:
1000:9724  8ac3             MOV AL,BL
1000:9726  2404             AND AL,0x4
1000:9728  7412             JZ 0x1000:973c
1000:972a  83e6fd           AND SI,0xfffd
1000:972d  8b4608           MOV AX,word ptr [BP + 0x8]
1000:9730  8b560a           MOV DX,word ptr [BP + 0xa]
1000:9733  e8ec01           CALL 0x1000:9922
1000:9736  8946f8           MOV word ptr [BP + -0x8],AX
1000:9739  8956fa           MOV word ptr [BP + -0x6],DX
LAB_1000_973c:
1000:973c  8b7efc           MOV DI,word ptr [BP + -0x4]
LAB_1000_973f:
1000:973f  56               PUSH SI
1000:9740  ff760a           PUSH word ptr [BP + 0xa]
1000:9743  ff7608           PUSH word ptr [BP + 0x8]
1000:9746  9a1800f012       CALLF 0x12f0:0018
1000:974b  8946fe           MOV word ptr [BP + -0x2],AX
1000:974e  0bc0             OR AX,AX
1000:9750  750a             JNZ 0x1000:975c
1000:9752  83e6cf           AND SI,0xffcf
1000:9755  8bc7             MOV AX,DI
1000:9757  4f               DEC DI
1000:9758  0bc0             OR AX,AX
1000:975a  75e3             JNZ 0x1000:973f
LAB_1000_975c:
1000:975c  8a4606           MOV AL,byte ptr [BP + 0x6]
1000:975f  2404             AND AL,0x4
1000:9761  7417             JZ 0x1000:977a
1000:9763  837efe00         CMP word ptr [BP + -0x2],0x0
1000:9767  7408             JZ 0x1000:9771
1000:9769  ff76fe           PUSH word ptr [BP + -0x2]
1000:976c  9a9000f012       CALLF 0x12f0:0090
LAB_1000_9771:
1000:9771  ff76fa           PUSH word ptr [BP + -0x6]
1000:9774  ff76f8           PUSH word ptr [BP + -0x8]
1000:9777  e81e02           CALL 0x1000:9998
LAB_1000_977a:
1000:977a  837efe00         CMP word ptr [BP + -0x2],0x0
1000:977e  740e             JZ 0x1000:978e
1000:9780  ff76fe           PUSH word ptr [BP + -0x2]
1000:9783  9a2400f012       CALLF 0x12f0:0024
1000:9788  5e               POP SI
1000:9789  5f               POP DI
1000:978a  c9               LEAVE
1000:978b  ca0600           RETF 0x6
LAB_1000_978e:
1000:978e  33c0             XOR AX,AX
1000:9790  99               CWD
1000:9791  5e               POP SI
1000:9792  5f               POP DI
1000:9793  c9               LEAVE
1000:9794  ca0600           RETF 0x6

; ==== lib_crt_1000_9798 ====
1000:9798  c8020000         ENTER 0x2,0x0
1000:979c  ff7608           PUSH word ptr [BP + 0x8]
1000:979f  9a3000f012       CALLF 0x12f0:0030
1000:97a4  8946fe           MOV word ptr [BP + -0x2],AX
1000:97a7  8cd8             MOV AX,DS
1000:97a9  3b4608           CMP AX,word ptr [BP + 0x8]
1000:97ac  7504             JNZ 0x1000:97b2
1000:97ae  33c0             XOR AX,AX
1000:97b0  8ed8             MOV DS,AX
LAB_1000_97b2:
1000:97b2  837efe00         CMP word ptr [BP + -0x2],0x0
1000:97b6  7414             JZ 0x1000:97cc
1000:97b8  ff76fe           PUSH word ptr [BP + -0x2]
1000:97bb  9a2000f012       CALLF 0x12f0:0020
1000:97c0  3d0100           CMP AX,0x1
1000:97c3  1bc0             SBB AX,AX
1000:97c5  f7d8             NEG AX
1000:97c7  c9               LEAVE
1000:97c8  ca0400           RETF 0x4
LAB_1000_97cc:
1000:97cc  33c0             XOR AX,AX
1000:97ce  c9               LEAVE
1000:97cf  ca0400           RETF 0x4

; ==== lib_shi_1000_97d2 ====
1000:97d2  c8100000         ENTER 0x10,0x0
1000:97d6  ff760e           PUSH word ptr [BP + 0xe]
1000:97d9  9a3000f012       CALLF 0x12f0:0030
1000:97de  8946fe           MOV word ptr [BP + -0x2],AX
1000:97e1  c746fa3200       MOV word ptr [BP + -0x6],0x32
1000:97e6  c746f80000       MOV word ptr [BP + -0x8],0x0
1000:97eb  c746f60100       MOV word ptr [BP + -0xa],0x1
1000:97f0  f6460710         TEST byte ptr [BP + 0x7],0x10
1000:97f4  7416             JZ 0x1000:980c
1000:97f6  837e0a00         CMP word ptr [BP + 0xa],0x0
1000:97fa  7506             JNZ 0x1000:9802
1000:97fc  837e08f0         CMP word ptr [BP + 0x8],-0x10
1000:9800  760a             JBE 0x1000:980c
LAB_1000_9802:
1000:9802  c74608f0ff       MOV word ptr [BP + 0x8],0xfff0
1000:9807  c7460a0000       MOV word ptr [BP + 0xa],0x0
LAB_1000_980c:
1000:980c  f6460701         TEST byte ptr [BP + 0x7],0x1
1000:9810  7404             JZ 0x1000:9816
1000:9812  804efa40         OR byte ptr [BP + -0x6],0x40
LAB_1000_9816:
1000:9816  f746060408       TEST word ptr [BP + 0x6],0x804
1000:981b  7404             JZ 0x1000:9821
1000:981d  8066fafd         AND byte ptr [BP + -0x6],0xfd
LAB_1000_9821:
1000:9821  0bc0             OR AX,AX
1000:9823  7503             JNZ 0x1000:9828
1000:9825  e98e00           JMP 0x1000:98b6
LAB_1000_9828:
1000:9828  f6460604         TEST byte ptr [BP + 0x6],0x4
1000:982c  7406             JZ 0x1000:9834
1000:982e  50               PUSH AX
1000:982f  9a9400f012       CALLF 0x12f0:0094
LAB_1000_9834:
1000:9834  837e0a00         CMP word ptr [BP + 0xa],0x0
1000:9838  7506             JNZ 0x1000:9840
1000:983a  837e08f0         CMP word ptr [BP + 0x8],-0x10
1000:983e  7610             JBE 0x1000:9850
LAB_1000_9840:
1000:9840  8cd8             MOV AX,DS
1000:9842  3b460e           CMP AX,word ptr [BP + 0xe]
1000:9845  7504             JNZ 0x1000:984b
1000:9847  33c0             XOR AX,AX
1000:9849  8ed8             MOV DS,AX
LAB_1000_984b:
1000:984b  c746f80100       MOV word ptr [BP + -0x8],0x1
LAB_1000_9850:
1000:9850  ff76fe           PUSH word ptr [BP + -0x2]
1000:9853  ff760a           PUSH word ptr [BP + 0xa]
1000:9856  ff7608           PUSH word ptr [BP + 0x8]
1000:9859  ff76fa           PUSH word ptr [BP + -0x6]
1000:985c  9a1c00f012       CALLF 0x12f0:001c
1000:9861  8946fc           MOV word ptr [BP + -0x4],AX
1000:9864  0bc0             OR AX,AX
1000:9866  750e             JNZ 0x1000:9876
1000:9868  8066facf         AND byte ptr [BP + -0x6],0xcf
1000:986c  8b46f6           MOV AX,word ptr [BP + -0xa]
1000:986f  ff4ef6           DEC word ptr [BP + -0xa]
1000:9872  0bc0             OR AX,AX
1000:9874  75da             JNZ 0x1000:9850
LAB_1000_9876:
1000:9876  837ef800         CMP word ptr [BP + -0x8],0x0
1000:987a  7411             JZ 0x1000:988d
1000:987c  837efc00         CMP word ptr [BP + -0x4],0x0
1000:9880  7408             JZ 0x1000:988a
1000:9882  8b46fe           MOV AX,word ptr [BP + -0x2]
1000:9885  3946fc           CMP word ptr [BP + -0x4],AX
1000:9888  7503             JNZ 0x1000:988d
LAB_1000_988a:
1000:988a  8e5e0e           MOV DS,word ptr [BP + 0xe]
LAB_1000_988d:
1000:988d  837efc00         CMP word ptr [BP + -0x4],0x0
1000:9891  740e             JZ 0x1000:98a1
1000:9893  f6460604         TEST byte ptr [BP + 0x6],0x4
1000:9897  7408             JZ 0x1000:98a1
1000:9899  ff76fc           PUSH word ptr [BP + -0x4]
1000:989c  9a9000f012       CALLF 0x12f0:0090
LAB_1000_98a1:
1000:98a1  837efc00         CMP word ptr [BP + -0x4],0x0
1000:98a5  740d             JZ 0x1000:98b4
1000:98a7  ff76fc           PUSH word ptr [BP + -0x4]
1000:98aa  9a2400f012       CALLF 0x12f0:0024
1000:98af  c9               LEAVE
1000:98b0  ca0a00           RETF 0xa
LAB_1000_98b4:
1000:98b4  33c0             XOR AX,AX
LAB_1000_98b6:
1000:98b6  99               CWD
1000:98b7  c9               LEAVE
1000:98b8  ca0a00           RETF 0xa

; ==== lib_crt_1000_98bc ====
1000:98bc  55               PUSH BP
1000:98bd  8bec             MOV BP,SP
1000:98bf  8b4e06           MOV CX,word ptr [BP + 0x6]
1000:98c2  f6c510           TEST CH,0x10
1000:98c5  750c             JNZ 0x1000:98d3
1000:98c7  837e0a00         CMP word ptr [BP + 0xa],0x0
1000:98cb  7529             JNZ 0x1000:98f6
1000:98cd  837e08f0         CMP word ptr [BP + 0x8],-0x10
1000:98d1  7723             JA 0x1000:98f6
LAB_1000_98d3:
1000:98d3  ff760e           PUSH word ptr [BP + 0xe]
1000:98d6  ff760c           PUSH word ptr [BP + 0xc]
1000:98d9  ff760a           PUSH word ptr [BP + 0xa]
1000:98dc  ff7608           PUSH word ptr [BP + 0x8]
1000:98df  80e5fd           AND CH,0xfd
1000:98e2  80cd08           OR CH,0x8
1000:98e5  51               PUSH CX
1000:98e6  9ad2970010       CALLF 0x1000:97d2
1000:98eb  0bd0             OR DX,AX
1000:98ed  7407             JZ 0x1000:98f6
1000:98ef  b80100           MOV AX,0x1
1000:98f2  c9               LEAVE
1000:98f3  ca0a00           RETF 0xa
LAB_1000_98f6:
1000:98f6  33c0             XOR AX,AX
1000:98f8  c9               LEAVE
1000:98f9  ca0a00           RETF 0xa

; ==== _fmsize ====
1000:98fc  55               PUSH BP
1000:98fd  8bec             MOV BP,SP
1000:98ff  56               PUSH SI
1000:9900  ff7608           PUSH word ptr [BP + 0x8]
1000:9903  9a3000f012       CALLF 0x12f0:0030
1000:9908  8bf0             MOV SI,AX
1000:990a  0bf0             OR SI,AX
1000:990c  740c             JZ 0x1000:991a
1000:990e  56               PUSH SI
1000:990f  9a2c00f012       CALLF 0x12f0:002c
1000:9914  5e               POP SI
1000:9915  c9               LEAVE
1000:9916  ca0400           RETF 0x4
LAB_1000_991a:
1000:991a  33c0             XOR AX,AX
1000:991c  99               CWD
1000:991d  5e               POP SI
1000:991e  c9               LEAVE
1000:991f  ca0400           RETF 0x4

; ==== lib_shi_1000_9922 ====
1000:9922  c80c0000         ENTER 0xc,0x0
1000:9926  52               PUSH DX
1000:9927  50               PUSH AX
1000:9928  56               PUSH SI
1000:9929  2bc0             SUB AX,AX
1000:992b  8946f6           MOV word ptr [BP + -0xa],AX
1000:992e  8946f4           MOV word ptr [BP + -0xc],AX
1000:9931  8946f8           MOV word ptr [BP + -0x8],AX
1000:9934  c746fa0800       MOV word ptr [BP + -0x6],0x8
1000:9939  83fa08           CMP DX,0x8
1000:993c  7750             JA 0x1000:998e
1000:993e  7205             JC 0x1000:9945
1000:9940  3946f0           CMP word ptr [BP + -0x10],AX
1000:9943  7549             JNZ 0x1000:998e
LAB_1000_9945:
1000:9945  ff76fa           PUSH word ptr [BP + -0x6]
1000:9948  ff76f8           PUSH word ptr [BP + -0x8]
1000:994b  9a8800f012       CALLF 0x12f0:0088
1000:9950  8bd0             MOV DX,AX
1000:9952  2bc9             SUB CX,CX
1000:9954  8bf1             MOV SI,CX
1000:9956  8946fe           MOV word ptr [BP + -0x2],AX
1000:9959  0bd1             OR DX,CX
1000:995b  7419             JZ 0x1000:9976
1000:995d  8b46f4           MOV AX,word ptr [BP + -0xc]
1000:9960  8b56f6           MOV DX,word ptr [BP + -0xa]
1000:9963  8e46fe           MOV ES,word ptr [BP + -0x2]
1000:9966  268904           MOV word ptr ES:[SI],AX
1000:9969  26895402         MOV word ptr ES:[SI + 0x2],DX
1000:996d  894ef4           MOV word ptr [BP + -0xc],CX
1000:9970  8c46f6           MOV word ptr [BP + -0xa],ES
1000:9973  ebd0             JMP 0x1000:9945
LAB_1000_9976:
1000:9976  8b46f0           MOV AX,word ptr [BP + -0x10]
1000:9979  8b56f2           MOV DX,word ptr [BP + -0xe]
1000:997c  d16efa           SHR word ptr [BP + -0x6],0x1
1000:997f  d15ef8           RCR word ptr [BP + -0x8],0x1
1000:9982  3956fa           CMP word ptr [BP + -0x6],DX
1000:9985  77be             JA 0x1000:9945
1000:9987  7205             JC 0x1000:998e
1000:9989  3946f8           CMP word ptr [BP + -0x8],AX
1000:998c  73b7             JNC 0x1000:9945
LAB_1000_998e:
1000:998e  8b46f4           MOV AX,word ptr [BP + -0xc]
1000:9991  8b56f6           MOV DX,word ptr [BP + -0xa]
1000:9994  5e               POP SI
1000:9995  c9               LEAVE
1000:9996  c3               RET

; ==== lib_crt_1000_9998 ====
1000:9998  c8080000         ENTER 0x8,0x0
1000:999c  57               PUSH DI
1000:999d  56               PUSH SI
1000:999e  8b4604           MOV AX,word ptr [BP + 0x4]
1000:99a1  8b5606           MOV DX,word ptr [BP + 0x6]
1000:99a4  8bf0             MOV SI,AX
1000:99a6  8956fa           MOV word ptr [BP + -0x6],DX
1000:99a9  0bd0             OR DX,AX
1000:99ab  7421             JZ 0x1000:99ce
LAB_1000_99ad:
1000:99ad  8e46fa           MOV ES,word ptr [BP + -0x6]
1000:99b0  268b04           MOV AX,word ptr ES:[SI]
1000:99b3  268b5402         MOV DX,word ptr ES:[SI + 0x2]
1000:99b7  8bf8             MOV DI,AX
1000:99b9  8956fe           MOV word ptr [BP + -0x2],DX
1000:99bc  06               PUSH ES
1000:99bd  9a8c00f012       CALLF 0x12f0:008c
1000:99c2  8b46fe           MOV AX,word ptr [BP + -0x2]
1000:99c5  8bf7             MOV SI,DI
1000:99c7  8946fa           MOV word ptr [BP + -0x6],AX
1000:99ca  0bc7             OR AX,DI
1000:99cc  75df             JNZ 0x1000:99ad
LAB_1000_99ce:
1000:99ce  5e               POP SI
1000:99cf  5f               POP DI
1000:99d0  c9               LEAVE
1000:99d1  c20400           RET 0x4

; ==== lib_shi_1000_99d4 ====
1000:99d4  55               PUSH BP
1000:99d5  8bec             MOV BP,SP
1000:99d7  a14e0a           MOV AX,[0xa4e]
1000:99da  0b064c0a         OR AX,word ptr [0xa4c]
1000:99de  750e             JNZ 0x1000:99ee
1000:99e0  9a72960010       CALLF 0x1000:9672
1000:99e5  0bd0             OR DX,AX
1000:99e7  7505             JNZ 0x1000:99ee
1000:99e9  33c0             XOR AX,AX
1000:99eb  99               CWD
1000:99ec  c9               LEAVE
1000:99ed  cb               RETF
LAB_1000_99ee:
1000:99ee  ff364e0a         PUSH word ptr [0xa4e]
1000:99f2  ff364c0a         PUSH word ptr [0xa4c]
1000:99f6  6a00             PUSH 0x0
1000:99f8  ff7606           PUSH word ptr [BP + 0x6]
1000:99fb  6a00             PUSH 0x0
1000:99fd  9a9e8d0010       CALLF 0x1000:8d9e
1000:9a02  c9               LEAVE
1000:9a03  cb               RETF

; ==== lib_shi_1000_9a04 ====
1000:9a04  55               PUSH BP
1000:9a05  8bec             MOV BP,SP
1000:9a07  8b4e06           MOV CX,word ptr [BP + 0x6]
1000:9a0a  8b4608           MOV AX,word ptr [BP + 0x8]
1000:9a0d  0bc1             OR AX,CX
1000:9a0f  740a             JZ 0x1000:9a1b
1000:9a11  8b4608           MOV AX,word ptr [BP + 0x8]
1000:9a14  50               PUSH AX
1000:9a15  51               PUSH CX
1000:9a16  9a1c910010       CALLF 0x1000:911c
LAB_1000_9a1b:
1000:9a1b  c9               LEAVE
1000:9a1c  cb               RETF

; ==== lib_shi_1000_9a1e ====
1000:9a1e  55               PUSH BP
1000:9a1f  8bec             MOV BP,SP
1000:9a21  a14e0a           MOV AX,[0xa4e]
1000:9a24  0b064c0a         OR AX,word ptr [0xa4c]
1000:9a28  750e             JNZ 0x1000:9a38
1000:9a2a  9a72960010       CALLF 0x1000:9672
1000:9a2f  0bd0             OR DX,AX
1000:9a31  7505             JNZ 0x1000:9a38
1000:9a33  33c0             XOR AX,AX
1000:9a35  99               CWD
1000:9a36  c9               LEAVE
1000:9a37  cb               RETF
LAB_1000_9a38:
1000:9a38  ff364e0a         PUSH word ptr [0xa4e]
1000:9a3c  ff364c0a         PUSH word ptr [0xa4c]
1000:9a40  6a00             PUSH 0x0
1000:9a42  ff7606           PUSH word ptr [BP + 0x6]
1000:9a45  6a00             PUSH 0x0
1000:9a47  9a9e8d0010       CALLF 0x1000:8d9e
1000:9a4c  c9               LEAVE
1000:9a4d  cb               RETF

; ==== lib_shi_1000_9a4e ====
1000:9a4e  c8040000         ENTER 0x4,0x0
1000:9a52  8b4608           MOV AX,word ptr [BP + 0x8]
1000:9a55  f76606           MUL word ptr [BP + 0x6]
1000:9a58  8946fc           MOV word ptr [BP + -0x4],AX
1000:9a5b  8956fe           MOV word ptr [BP + -0x2],DX
1000:9a5e  8bda             MOV BX,DX
1000:9a60  2bd2             SUB DX,DX
1000:9a62  3bd3             CMP DX,BX
1000:9a64  7406             JZ 0x1000:9a6c
LAB_1000_9a66:
1000:9a66  33c0             XOR AX,AX
1000:9a68  99               CWD
1000:9a69  c9               LEAVE
1000:9a6a  cb               RETF
LAB_1000_9a6c:
1000:9a6c  a14e0a           MOV AX,[0xa4e]
1000:9a6f  0b064c0a         OR AX,word ptr [0xa4c]
1000:9a73  7514             JNZ 0x1000:9a89
1000:9a75  9a72960010       CALLF 0x1000:9672
1000:9a7a  a34c0a           MOV [0xa4c],AX
1000:9a7d  89164e0a         MOV word ptr [0xa4e],DX
1000:9a81  8bc2             MOV AX,DX
1000:9a83  0b064c0a         OR AX,word ptr [0xa4c]
1000:9a87  74dd             JZ 0x1000:9a66
LAB_1000_9a89:
1000:9a89  ff364e0a         PUSH word ptr [0xa4e]
1000:9a8d  ff364c0a         PUSH word ptr [0xa4c]
1000:9a91  ff76fe           PUSH word ptr [BP + -0x2]
1000:9a94  ff76fc           PUSH word ptr [BP + -0x4]
1000:9a97  6a01             PUSH 0x1
1000:9a99  9a9e8d0010       CALLF 0x1000:8d9e
1000:9a9e  c9               LEAVE
1000:9a9f  cb               RETF

; ==== lib_crt_1000_9aa0 ====
1000:9aa0  55               PUSH BP
1000:9aa1  8bec             MOV BP,SP
1000:9aa3  8b4608           MOV AX,word ptr [BP + 0x8]
1000:9aa6  0b4606           OR AX,word ptr [BP + 0x6]
1000:9aa9  750d             JNZ 0x1000:9ab8
1000:9aab  ff760a           PUSH word ptr [BP + 0xa]
1000:9aae  9a1e9a0010       CALLF 0x1000:9a1e
1000:9ab3  8be5             MOV SP,BP
1000:9ab5  c9               LEAVE
1000:9ab6  cb               RETF
LAB_1000_9ab8:
1000:9ab8  8b4e0a           MOV CX,word ptr [BP + 0xa]
1000:9abb  0bc9             OR CX,CX
1000:9abd  7513             JNZ 0x1000:9ad2
1000:9abf  ff7608           PUSH word ptr [BP + 0x8]
1000:9ac2  ff7606           PUSH word ptr [BP + 0x6]
1000:9ac5  9ae49a0010       CALLF 0x1000:9ae4
1000:9aca  8be5             MOV SP,BP
1000:9acc  33c0             XOR AX,AX
1000:9ace  99               CWD
1000:9acf  c9               LEAVE
1000:9ad0  cb               RETF
LAB_1000_9ad2:
1000:9ad2  ff7608           PUSH word ptr [BP + 0x8]
1000:9ad5  ff7606           PUSH word ptr [BP + 0x6]
1000:9ad8  6a00             PUSH 0x0
1000:9ada  51               PUSH CX
1000:9adb  6a00             PUSH 0x0
1000:9add  9a2a920010       CALLF 0x1000:922a
1000:9ae2  c9               LEAVE
1000:9ae3  cb               RETF

; ==== lib_shi_1000_9ae4 ====
1000:9ae4  55               PUSH BP
1000:9ae5  8bec             MOV BP,SP
1000:9ae7  8b4e06           MOV CX,word ptr [BP + 0x6]
1000:9aea  8b4608           MOV AX,word ptr [BP + 0x8]
1000:9aed  0bc1             OR AX,CX
1000:9aef  740a             JZ 0x1000:9afb
1000:9af1  8b4608           MOV AX,word ptr [BP + 0x8]
1000:9af4  50               PUSH AX
1000:9af5  51               PUSH CX
1000:9af6  9a1c910010       CALLF 0x1000:911c
LAB_1000_9afb:
1000:9afb  c9               LEAVE
1000:9afc  cb               RETF

; ==== lib_crt_1000_9afe ====
1000:9afe  55               PUSH BP
1000:9aff  8bec             MOV BP,SP
1000:9b01  6a00             PUSH 0x0
1000:9b03  6a00             PUSH 0x0
1000:9b05  6a00             PUSH 0x0
1000:9b07  6a00             PUSH 0x0
1000:9b09  6a00             PUSH 0x0
1000:9b0b  6a00             PUSH 0x0
1000:9b0d  b80c00           MOV AX,0xc
1000:9b10  8b5606           MOV DX,word ptr [BP + 0x6]
1000:9b13  e80400           CALL 0x1000:9b1a
1000:9b16  c9               LEAVE
1000:9b17  ca0200           RETF 0x2

; ==== lib_shi_1000_9b1a ====
1000:9b1a  c8040000         ENTER 0x4,0x0
1000:9b1e  52               PUSH DX
1000:9b1f  50               PUSH AX
1000:9b20  57               PUSH DI
1000:9b21  56               PUSH SI
1000:9b22  f646fb80         TEST byte ptr [BP + -0x5],0x80
1000:9b26  7419             JZ 0x1000:9b41
1000:9b28  bba4a0           MOV BX,0xa0a4
1000:9b2b  b90010           MOV CX,0x1000
1000:9b2e  83c301           ADD BX,0x1
1000:9b31  83d100           ADC CX,0x0
1000:9b34  8ec1             MOV ES,CX
1000:9b36  26813f9090       CMP word ptr ES:[BX],0x9090
1000:9b3b  7404             JZ 0x1000:9b41
1000:9b3d  804efa01         OR byte ptr [BP + -0x6],0x1
LAB_1000_9b41:
1000:9b41  b8540a           MOV AX,0xa54
1000:9b44  8cd9             MOV CX,DS
1000:9b46  8c5efe           MOV word ptr [BP + -0x2],DS
1000:9b49  0bc8             OR CX,AX
1000:9b4b  7509             JNZ 0x1000:9b56
LAB_1000_9b4d:
1000:9b4d  33c0             XOR AX,AX
1000:9b4f  99               CWD
1000:9b50  5e               POP SI
1000:9b51  5f               POP DI
1000:9b52  c9               LEAVE
1000:9b53  c20c00           RET 0xc
LAB_1000_9b56:
1000:9b56  6a00             PUSH 0x0
1000:9b58  680001           PUSH 0x100
1000:9b5b  8b46fa           MOV AX,word ptr [BP + -0x6]
1000:9b5e  24fb             AND AL,0xfb
1000:9b60  80cc10           OR AH,0x10
1000:9b63  50               PUSH AX
1000:9b64  9ae2960010       CALLF 0x1000:96e2
1000:9b69  8bf0             MOV SI,AX
1000:9b6b  8956fe           MOV word ptr [BP + -0x2],DX
1000:9b6e  0bd0             OR DX,AX
1000:9b70  750f             JNZ 0x1000:9b81
1000:9b72  6a00             PUSH 0x0
1000:9b74  6a00             PUSH 0x0
1000:9b76  6a02             PUSH 0x2
1000:9b78  9a83a00010       CALLF 0x1000:a083
1000:9b7d  0bc0             OR AX,AX
1000:9b7f  75d5             JNZ 0x1000:9b56
LAB_1000_9b81:
1000:9b81  8b46fe           MOV AX,word ptr [BP + -0x2]
1000:9b84  0bc6             OR AX,SI
1000:9b86  74c5             JZ 0x1000:9b4d
1000:9b88  33c0             XOR AX,AX
1000:9b8a  8e46fe           MOV ES,word ptr [BP + -0x2]
1000:9b8d  b90500           MOV CX,0x5
1000:9b90  8bfe             MOV DI,SI
1000:9b92  f3ab             STOSW.REP ES:DI
1000:9b94  8b7ef8           MOV DI,word ptr [BP + -0x8]
1000:9b97  2689440a         MOV word ptr ES:[SI + 0xa],AX
1000:9b9b  2689440e         MOV word ptr ES:[SI + 0xe],AX
1000:9b9f  2689440c         MOV word ptr ES:[SI + 0xc],AX
1000:9ba3  26894412         MOV word ptr ES:[SI + 0x12],AX
1000:9ba7  26894410         MOV word ptr ES:[SI + 0x10],AX
1000:9bab  26c74414adbe     MOV word ptr ES:[SI + 0x14],0xbead
1000:9bb1  8b46fa           MOV AX,word ptr [BP + -0x6]
1000:9bb4  24fd             AND AL,0xfd
1000:9bb6  26894416         MOV word ptr ES:[SI + 0x16],AX
1000:9bba  26c744180000     MOV word ptr ES:[SI + 0x18],0x0
1000:9bc0  26c7441a0020     MOV word ptr ES:[SI + 0x1a],0x2000
1000:9bc6  26c7441c0008     MOV word ptr ES:[SI + 0x1c],0x800
1000:9bcc  06               PUSH ES
1000:9bcd  56               PUSH SI
1000:9bce  9afc980010       CALLF 0x1000:98fc
1000:9bd3  8e46fe           MOV ES,word ptr [BP + -0x2]
1000:9bd6  2689441e         MOV word ptr ES:[SI + 0x1e],AX
1000:9bda  26895420         MOV word ptr ES:[SI + 0x20],DX
1000:9bde  2bc0             SUB AX,AX
1000:9be0  26894424         MOV word ptr ES:[SI + 0x24],AX
1000:9be4  26894422         MOV word ptr ES:[SI + 0x22],AX
1000:9be8  26c74426feff     MOV word ptr ES:[SI + 0x26],0xfffe
1000:9bee  26c74428ffff     MOV word ptr ES:[SI + 0x28],0xffff
1000:9bf4  2689442a         MOV word ptr ES:[SI + 0x2a],AX
1000:9bf8  2689442c         MOV word ptr ES:[SI + 0x2c],AX
1000:9bfc  2689443c         MOV word ptr ES:[SI + 0x3c],AX
1000:9c00  2689443a         MOV word ptr ES:[SI + 0x3a],AX
1000:9c04  b8540a           MOV AX,0xa54
1000:9c07  26894432         MOV word ptr ES:[SI + 0x32],AX
1000:9c0b  8bd8             MOV BX,AX
1000:9c0d  268c5c34         MOV word ptr ES:[SI + 0x34],DS
1000:9c11  8b4704           MOV AX,word ptr [BX + 0x4]
1000:9c14  8b5706           MOV DX,word ptr [BX + 0x6]
1000:9c17  2689442e         MOV word ptr ES:[SI + 0x2e],AX
1000:9c1b  26895430         MOV word ptr ES:[SI + 0x30],DX
1000:9c1f  897704           MOV word ptr [BX + 0x4],SI
1000:9c22  8c4706           MOV word ptr [BX + 0x6],ES
1000:9c25  06               PUSH ES
1000:9c26  56               PUSH SI
1000:9c27  57               PUSH DI
1000:9c28  9a169d0010       CALLF 0x1000:9d16
1000:9c2d  0bc0             OR AX,AX
1000:9c2f  750d             JNZ 0x1000:9c3e
1000:9c31  ff76fe           PUSH word ptr [BP + -0x2]
1000:9c34  56               PUSH SI
1000:9c35  50               PUSH AX
1000:9c36  9ab29d0010       CALLF 0x1000:9db2
1000:9c3b  e90fff           JMP 0x1000:9b4d
LAB_1000_9c3e:
1000:9c3e  8b460e           MOV AX,word ptr [BP + 0xe]
1000:9c41  0b460c           OR AX,word ptr [BP + 0xc]
1000:9c44  741b             JZ 0x1000:9c61
1000:9c46  ff76fe           PUSH word ptr [BP + -0x2]
1000:9c49  56               PUSH SI
1000:9c4a  6a00             PUSH 0x0
1000:9c4c  57               PUSH DI
1000:9c4d  ff760e           PUSH word ptr [BP + 0xe]
1000:9c50  ff760c           PUSH word ptr [BP + 0xc]
1000:9c53  9a8e110010       CALLF 0x1000:118e
1000:9c58  52               PUSH DX
1000:9c59  50               PUSH AX
1000:9c5a  6a01             PUSH 0x1
1000:9c5c  9ad8840010       CALLF 0x1000:84d8
LAB_1000_9c61:
1000:9c61  8bc6             MOV AX,SI
1000:9c63  8b56fe           MOV DX,word ptr [BP + -0x2]
1000:9c66  5e               POP SI
1000:9c67  5f               POP DI
1000:9c68  c9               LEAVE
1000:9c69  c20c00           RET 0xc

; ==== lib_shi_1000_9c6c ====
1000:9c6c  55               PUSH BP
1000:9c6d  8bec             MOV BP,SP
1000:9c6f  57               PUSH DI
1000:9c70  56               PUSH SI
1000:9c71  8b7e08           MOV DI,word ptr [BP + 0x8]
1000:9c74  8e460a           MOV ES,word ptr [BP + 0xa]
1000:9c77  26817d14adbe     CMP word ptr ES:[DI + 0x14],0xbead
1000:9c7d  7413             JZ 0x1000:9c92
1000:9c7f  6a00             PUSH 0x0
1000:9c81  6a00             PUSH 0x0
1000:9c83  6a0a             PUSH 0xa
1000:9c85  9a83a00010       CALLF 0x1000:a083
1000:9c8a  33c0             XOR AX,AX
1000:9c8c  5e               POP SI
1000:9c8d  5f               POP DI
1000:9c8e  c9               LEAVE
1000:9c8f  ca0600           RETF 0x6
LAB_1000_9c92:
1000:9c92  8b7606           MOV SI,word ptr [BP + 0x6]
1000:9c95  8bc6             MOV AX,SI
1000:9c97  e82e00           CALL 0x1000:9cc8
1000:9c9a  8bf0             MOV SI,AX
1000:9c9c  8e460a           MOV ES,word ptr [BP + 0xa]
1000:9c9f  268b4518         MOV AX,word ptr ES:[DI + 0x18]
1000:9ca3  051400           ADD AX,0x14
1000:9ca6  3bc6             CMP AX,SI
1000:9ca8  7604             JBE 0x1000:9cae
1000:9caa  33c9             XOR CX,CX
1000:9cac  eb11             JMP 0x1000:9cbf
LAB_1000_9cae:
1000:9cae  268b4d1a         MOV CX,word ptr ES:[DI + 0x1a]
1000:9cb2  2689751a         MOV word ptr ES:[DI + 0x1a],SI
1000:9cb6  8bc6             MOV AX,SI
1000:9cb8  c1e802           SHR AX,0x2
1000:9cbb  2689451c         MOV word ptr ES:[DI + 0x1c],AX
LAB_1000_9cbf:
1000:9cbf  8bc1             MOV AX,CX
1000:9cc1  5e               POP SI
1000:9cc2  5f               POP DI
1000:9cc3  c9               LEAVE
1000:9cc4  ca0600           RETF 0x6

; ==== lib_crt_1000_9cc8 ====
1000:9cc8  57               PUSH DI
1000:9cc9  56               PUSH SI
1000:9cca  8bf8             MOV DI,AX
1000:9ccc  81ff0020         CMP DI,0x2000
1000:9cd0  7440             JZ 0x1000:9d12
1000:9cd2  83fff0           CMP DI,-0x10
1000:9cd5  7207             JC 0x1000:9cde
LAB_1000_9cd7:
1000:9cd7  b8f0ff           MOV AX,0xfff0
1000:9cda  5e               POP SI
1000:9cdb  5f               POP DI
1000:9cdc  c3               RET
LAB_1000_9cde:
1000:9cde  81ff0010         CMP DI,0x1000
1000:9ce2  7706             JA 0x1000:9cea
1000:9ce4  b80010           MOV AX,0x1000
1000:9ce7  5e               POP SI
1000:9ce8  5f               POP DI
1000:9ce9  c3               RET
LAB_1000_9cea:
1000:9cea  be0020           MOV SI,0x2000
1000:9ced  3bfe             CMP DI,SI
1000:9cef  7617             JBE 0x1000:9d08
LAB_1000_9cf1:
1000:9cf1  03f6             ADD SI,SI
1000:9cf3  74e2             JZ 0x1000:9cd7
1000:9cf5  3bf7             CMP SI,DI
1000:9cf7  72f8             JC 0x1000:9cf1
1000:9cf9  8bc6             MOV AX,SI
1000:9cfb  2df0ff           SUB AX,0xfff0
1000:9cfe  1bc9             SBB CX,CX
1000:9d00  23c1             AND AX,CX
1000:9d02  05f0ff           ADD AX,0xfff0
1000:9d05  5e               POP SI
1000:9d06  5f               POP DI
1000:9d07  c3               RET
LAB_1000_9d08:
1000:9d08  d1ee             SHR SI,0x1
1000:9d0a  3bf7             CMP SI,DI
1000:9d0c  73fa             JNC 0x1000:9d08
1000:9d0e  8bc6             MOV AX,SI
1000:9d10  03c6             ADD AX,SI
LAB_1000_9d12:
1000:9d12  5e               POP SI
1000:9d13  5f               POP DI
1000:9d14  c3               RET

; ==== lib_shi_1000_9d16 ====
1000:9d16  55               PUSH BP
1000:9d17  8bec             MOV BP,SP
1000:9d19  57               PUSH DI
1000:9d1a  56               PUSH SI
1000:9d1b  8b5e06           MOV BX,word ptr [BP + 0x6]
1000:9d1e  0bdb             OR BX,BX
1000:9d20  7408             JZ 0x1000:9d2a
1000:9d22  8d4f01           LEA CX,[BX + 0x1]
1000:9d25  80e1fe           AND CL,0xfe
1000:9d28  eb02             JMP 0x1000:9d2c
LAB_1000_9d2a:
1000:9d2a  33c9             XOR CX,CX
LAB_1000_9d2c:
1000:9d2c  c47608           LES SI,[BP + 0x8]
1000:9d2f  26817c14adbe     CMP word ptr ES:[SI + 0x14],0xbead
1000:9d35  7413             JZ 0x1000:9d4a
1000:9d37  6a00             PUSH 0x0
1000:9d39  6a00             PUSH 0x0
1000:9d3b  6a0a             PUSH 0xa
1000:9d3d  9a83a00010       CALLF 0x1000:a083
1000:9d42  33c0             XOR AX,AX
1000:9d44  5e               POP SI
1000:9d45  5f               POP DI
1000:9d46  c9               LEAVE
1000:9d47  ca0600           RETF 0x6
LAB_1000_9d4a:
1000:9d4a  8bfe             MOV DI,SI
1000:9d4c  3bcb             CMP CX,BX
1000:9d4e  721c             JC 0x1000:9d6c
1000:9d50  268b451a         MOV AX,word ptr ES:[DI + 0x1a]
1000:9d54  2d1400           SUB AX,0x14
1000:9d57  3bc1             CMP AX,CX
1000:9d59  7211             JC 0x1000:9d6c
1000:9d5b  26837d0200       CMP word ptr ES:[DI + 0x2],0x0
1000:9d60  7513             JNZ 0x1000:9d75
1000:9d62  26894d18         MOV word ptr ES:[DI + 0x18],CX
1000:9d66  be0100           MOV SI,0x1
1000:9d69  eb0c             JMP 0x1000:9d77
LAB_1000_9d6c:
1000:9d6c  06               PUSH ES
1000:9d6d  57               PUSH DI
1000:9d6e  6a03             PUSH 0x3
1000:9d70  9a83a00010       CALLF 0x1000:a083
LAB_1000_9d75:
1000:9d75  33f6             XOR SI,SI
LAB_1000_9d77:
1000:9d77  8bc6             MOV AX,SI
1000:9d79  5e               POP SI
1000:9d7a  5f               POP DI
1000:9d7b  c9               LEAVE
1000:9d7c  ca0600           RETF 0x6

; ==== FUN_1000_9d80 ====
1000:9d80  55               PUSH BP
1000:9d81  8bec             MOV BP,SP
1000:9d83  56               PUSH SI
1000:9d84  8b7606           MOV SI,word ptr [BP + 0x6]
1000:9d87  8e4608           MOV ES,word ptr [BP + 0x8]
1000:9d8a  26817c14adbe     CMP word ptr ES:[SI + 0x14],0xbead
1000:9d90  7412             JZ 0x1000:9da4
1000:9d92  6a00             PUSH 0x0
1000:9d94  6a00             PUSH 0x0
1000:9d96  6a0a             PUSH 0xa
1000:9d98  9a83a00010       CALLF 0x1000:a083
1000:9d9d  33c0             XOR AX,AX
1000:9d9f  5e               POP SI
1000:9da0  c9               LEAVE
1000:9da1  ca0400           RETF 0x4
LAB_1000_9da4:
1000:9da4  06               PUSH ES
1000:9da5  56               PUSH SI
1000:9da6  6a00             PUSH 0x0
1000:9da8  9ab29d0010       CALLF 0x1000:9db2
1000:9dad  5e               POP SI
1000:9dae  c9               LEAVE
1000:9daf  ca0400           RETF 0x4

; ==== lib_crt_1000_9db2 ====
1000:9db2  c80c0000         ENTER 0xc,0x0
1000:9db6  56               PUSH SI
1000:9db7  c746fe0100       MOV word ptr [BP + -0x2],0x1
1000:9dbc  8b4608           MOV AX,word ptr [BP + 0x8]
1000:9dbf  8b560a           MOV DX,word ptr [BP + 0xa]
1000:9dc2  a3500a           MOV [0xa50],AX
1000:9dc5  8916520a         MOV word ptr [0xa52],DX
1000:9dc9  52               PUSH DX
1000:9dca  50               PUSH AX
1000:9dcb  9a8ea20010       CALLF 0x1000:a28e
1000:9dd0  c45e08           LES BX,[BP + 0x8]
1000:9dd3  26c747140000     MOV word ptr ES:[BX + 0x14],0x0
1000:9dd9  1e               PUSH DS
1000:9dda  8e5e0a           MOV DS,word ptr [BP + 0xa]
1000:9ddd  c746fc0000       MOV word ptr [BP + -0x4],0x0
LAB_1000_9de2:
1000:9de2  8b5efc           MOV BX,word ptr [BP + -0x4]
1000:9de5  03db             ADD BX,BX
1000:9de7  8b37             MOV SI,word ptr [BX]
1000:9de9  0bf6             OR SI,SI
1000:9deb  7426             JZ 0x1000:9e13
LAB_1000_9ded:
1000:9ded  837efe00         CMP word ptr [BP + -0x2],0x0
1000:9df1  7409             JZ 0x1000:9dfc
1000:9df3  c45c04           LES BX,[SI + 0x4]
1000:9df6  26c7470c0000     MOV word ptr ES:[BX + 0xc],0x0
LAB_1000_9dfc:
1000:9dfc  ff7406           PUSH word ptr [SI + 0x6]
1000:9dff  ff7404           PUSH word ptr [SI + 0x4]
1000:9e02  9a98970010       CALLF 0x1000:9798
1000:9e07  8b7408           MOV SI,word ptr [SI + 0x8]
1000:9e0a  8b5efc           MOV BX,word ptr [BP + -0x4]
1000:9e0d  03db             ADD BX,BX
1000:9e0f  3937             CMP word ptr [BX],SI
1000:9e11  75da             JNZ 0x1000:9ded
LAB_1000_9e13:
1000:9e13  ff46fc           INC word ptr [BP + -0x4]
1000:9e16  837efc05         CMP word ptr [BP + -0x4],0x5
1000:9e1a  72c6             JC 0x1000:9de2
1000:9e1c  1f               POP DS
1000:9e1d  c45e08           LES BX,[BP + 0x8]
1000:9e20  268b4710         MOV AX,word ptr ES:[BX + 0x10]
1000:9e24  268b5712         MOV DX,word ptr ES:[BX + 0x12]
LAB_1000_9e28:
1000:9e28  8946f8           MOV word ptr [BP + -0x8],AX
1000:9e2b  8956fa           MOV word ptr [BP + -0x6],DX
1000:9e2e  8bc2             MOV AX,DX
1000:9e30  0b46f8           OR AX,word ptr [BP + -0x8]
1000:9e33  741f             JZ 0x1000:9e54
1000:9e35  c45ef8           LES BX,[BP + -0x8]
1000:9e38  268b07           MOV AX,word ptr ES:[BX]
1000:9e3b  268b5702         MOV DX,word ptr ES:[BX + 0x2]
1000:9e3f  8946f4           MOV word ptr [BP + -0xc],AX
1000:9e42  8956f6           MOV word ptr [BP + -0xa],DX
1000:9e45  06               PUSH ES
1000:9e46  53               PUSH BX
1000:9e47  9a98970010       CALLF 0x1000:9798
1000:9e4c  8b46f4           MOV AX,word ptr [BP + -0xc]
1000:9e4f  8b56f6           MOV DX,word ptr [BP + -0xa]
1000:9e52  ebd4             JMP 0x1000:9e28
LAB_1000_9e54:
1000:9e54  2bc0             SUB AX,AX
1000:9e56  a3520a           MOV [0xa52],AX
1000:9e59  a3500a           MOV [0xa50],AX
1000:9e5c  ff760a           PUSH word ptr [BP + 0xa]
1000:9e5f  ff7608           PUSH word ptr [BP + 0x8]
1000:9e62  9a98970010       CALLF 0x1000:9798
1000:9e67  b80100           MOV AX,0x1
1000:9e6a  5e               POP SI
1000:9e6b  c9               LEAVE
1000:9e6c  ca0600           RETF 0x6

; ==== lib_crt_1000_a01c ====
1000:a01c  55               PUSH BP
1000:a01d  8bec             MOV BP,SP
1000:a01f  8a4606           MOV AL,byte ptr [BP + 0x6]
1000:a022  250400           AND AX,0x4
1000:a025  3d0100           CMP AX,0x1
1000:a028  1bc9             SBB CX,CX
1000:a02a  81e10082         AND CX,0x8200
1000:a02e  80c518           ADD CH,0x18
1000:a031  0bc0             OR AX,AX
1000:a033  7406             JZ 0x1000:a03b
1000:a035  b80018           MOV AX,0x1800
1000:a038  eb12             JMP 0x1000:a04c
LAB_1000_a03b:
1000:a03b  8a4606           MOV AL,byte ptr [BP + 0x6]
1000:a03e  250200           AND AX,0x2
1000:a041  3d0100           CMP AX,0x1
1000:a044  1bc0             SBB AX,AX
1000:a046  2500fe           AND AX,0xfe00
1000:a049  80c492           ADD AH,0x92
LAB_1000_a04c:
1000:a04c  8bd0             MOV DX,AX
1000:a04e  8b5e0a           MOV BX,word ptr [BP + 0xa]
1000:a051  0bdb             OR BX,BX
1000:a053  7425             JZ 0x1000:a07a
1000:a055  0f02c3           LAR AX,BX
1000:a058  7520             JNZ 0x1000:a07a
1000:a05a  23c1             AND AX,CX
1000:a05c  3bc2             CMP AX,DX
1000:a05e  751a             JNZ 0x1000:a07a
1000:a060  8b4e04           MOV CX,word ptr [BP + 0x4]
1000:a063  e30f             JCXZ 0x1000:a074
1000:a065  0f03c3           LSL AX,BX
1000:a068  8b5e08           MOV BX,word ptr [BP + 0x8]
1000:a06b  49               DEC CX
1000:a06c  03d9             ADD BX,CX
1000:a06e  720a             JC 0x1000:a07a
1000:a070  3bc3             CMP AX,BX
1000:a072  7206             JC 0x1000:a07a
LAB_1000_a074:
1000:a074  33c0             XOR AX,AX
1000:a076  c9               LEAVE
1000:a077  c20800           RET 0x8
LAB_1000_a07a:
1000:a07a  b80100           MOV AX,0x1
1000:a07d  c9               LEAVE
1000:a07e  c20800           RET 0x8

; ==== shi_InvokeErrorHandler ====
1000:a083  2e813ea5a09090   CMP word ptr CS:[0xa0a5],0x9090
1000:a08a  7502             JNZ 0x1000:a08e
1000:a08c  8cd0             MOV AX,SS
LAB_1000_a08e:
1000:a08e  e91300           JMP 0x1000:a0a4

; ==== lib_crt_1000_a0a4 ====
1000:a0a4  8cd8             MOV AX,DS
1000:a0a6  90               NOP
1000:a0a7  c83e0000         ENTER 0x3e,0x0
1000:a0ab  57               PUSH DI
1000:a0ac  1e               PUSH DS
1000:a0ad  8ed8             MOV DS,AX
1000:a0af  8b4608           MOV AX,word ptr [BP + 0x8]
1000:a0b2  8b560a           MOV DX,word ptr [BP + 0xa]
1000:a0b5  8946c4           MOV word ptr [BP + -0x3c],AX
1000:a0b8  8956c6           MOV word ptr [BP + -0x3a],DX
1000:a0bb  8b4606           MOV AX,word ptr [BP + 0x6]
1000:a0be  8946c2           MOV word ptr [BP + -0x3e],AX
1000:a0c1  b8540a           MOV AX,0xa54
1000:a0c4  8bd8             MOV BX,AX
1000:a0c6  8c5efe           MOV word ptr [BP + -0x2],DS
1000:a0c9  8cd9             MOV CX,DS
1000:a0cb  0bc8             OR CX,AX
1000:a0cd  7509             JNZ 0x1000:a0d8
LAB_1000_a0cf:
1000:a0cf  33c0             XOR AX,AX
1000:a0d1  1f               POP DS
1000:a0d2  5f               POP DI
1000:a0d3  c9               LEAVE
1000:a0d4  ca0600           RETF 0x6
LAB_1000_a0d8:
1000:a0d8  895efc           MOV word ptr [BP + -0x4],BX
1000:a0db  a1560a           MOV AX,[0xa56]
1000:a0de  0b06540a         OR AX,word ptr [0xa54]
1000:a0e2  742a             JZ 0x1000:a10e
1000:a0e4  ff36560a         PUSH word ptr [0xa56]
1000:a0e8  ff36540a         PUSH word ptr [0xa54]
1000:a0ec  9aa0a30010       CALLF 0x1000:a3a0
1000:a0f1  0bc0             OR AX,AX
1000:a0f3  7409             JZ 0x1000:a0fe
1000:a0f5  a1540a           MOV AX,[0xa54]
1000:a0f8  8b16560a         MOV DX,word ptr [0xa56]
1000:a0fc  eb13             JMP 0x1000:a111
LAB_1000_a0fe:
1000:a0fe  b89ca1           MOV AX,0xa19c
1000:a101  ba0010           MOV DX,0x1000
1000:a104  a3540a           MOV [0xa54],AX
1000:a107  8916560a         MOV word ptr [0xa56],DX
1000:a10b  eb04             JMP 0x1000:a111
LAB_1000_a10e:
1000:a10e  33c0             XOR AX,AX
1000:a110  99               CWD
LAB_1000_a111:
1000:a111  8bd8             MOV BX,AX
1000:a113  8956fe           MOV word ptr [BP + -0x2],DX
1000:a116  8bc2             MOV AX,DX
1000:a118  0bc3             OR AX,BX
1000:a11a  74b3             JZ 0x1000:a0cf
1000:a11c  895efc           MOV word ptr [BP + -0x4],BX
1000:a11f  1e               PUSH DS
1000:a120  68540a           PUSH 0xa54
1000:a123  33c0             XOR AX,AX
1000:a125  e82000           CALL 0x1000:a148
1000:a128  0bc0             OR AX,AX
1000:a12a  7404             JZ 0x1000:a130
1000:a12c  33ff             XOR DI,DI
1000:a12e  eb0a             JMP 0x1000:a13a
LAB_1000_a130:
1000:a130  8d46c2           LEA AX,[BP + -0x3e]
1000:a133  16               PUSH SS
1000:a134  50               PUSH AX
1000:a135  ff5efc           CALLF [BP + -0x4]
1000:a138  8bf8             MOV DI,AX
LAB_1000_a13a:
1000:a13a  9a86a10010       CALLF 0x1000:a186
1000:a13f  8bc7             MOV AX,DI
1000:a141  1f               POP DS
1000:a142  5f               POP DI
1000:a143  c9               LEAVE
1000:a144  ca0600           RETF 0x6

; ==== lib_crt_1000_a148 ====
1000:a148  c8020000         ENTER 0x2,0x0
1000:a14c  57               PUSH DI
1000:a14d  56               PUSH SI
1000:a14e  8bf0             MOV SI,AX
1000:a150  c45e04           LES BX,[BP + 0x4]
1000:a153  268b7f0c         MOV DI,word ptr ES:[BX + 0xc]
1000:a157  26ff470c         INC word ptr ES:[BX + 0xc]
1000:a15b  2bc7             SUB AX,DI
1000:a15d  40               INC AX
1000:a15e  7510             JNZ 0x1000:a170
1000:a160  682010           PUSH 0x1020
1000:a163  68e419           PUSH 0x19e4
1000:a166  6a00             PUSH 0x0
1000:a168  680080           PUSH -0x8000
1000:a16b  9a36a30010       CALLF 0x1000:a336
LAB_1000_a170:
1000:a170  3bfe             CMP DI,SI
1000:a172  7e0a             JLE 0x1000:a17e
1000:a174  b80100           MOV AX,0x1
1000:a177  5e               POP SI
1000:a178  5f               POP DI
1000:a179  c9               LEAVE
1000:a17a  c20400           RET 0x4
LAB_1000_a17e:
1000:a17e  33c0             XOR AX,AX
1000:a180  5e               POP SI
1000:a181  5f               POP DI
1000:a182  c9               LEAVE
1000:a183  c20400           RET 0x4

; ==== lib_crt_1000_a186 ====
1000:a186  b8540a           MOV AX,0xa54
1000:a189  8cd9             MOV CX,DS
1000:a18b  0bc8             OR CX,AX
1000:a18d  740c             JZ 0x1000:a19b
1000:a18f  ff0e600a         DEC word ptr [0xa60]
1000:a193  7906             JNS 0x1000:a19b
1000:a195  c706600a0000     MOV word ptr [0xa60],0x0
LAB_1000_a19b:
1000:a19b  cb               RETF

; ==== lib_crt_1000_a19c ====
1000:a19c  c8020000         ENTER 0x2,0x0
1000:a1a0  56               PUSH SI
1000:a1a1  c45e06           LES BX,[BP + 0x6]
1000:a1a4  b8540a           MOV AX,0xa54
1000:a1a7  268b0f           MOV CX,word ptr ES:[BX]
1000:a1aa  8cda             MOV DX,DS
1000:a1ac  0bd0             OR DX,AX
1000:a1ae  7508             JNZ 0x1000:a1b8
1000:a1b0  33c0             XOR AX,AX
1000:a1b2  5e               POP SI
1000:a1b3  c9               LEAVE
1000:a1b4  ca0400           RETF 0x4
LAB_1000_a1b8:
1000:a1b8  8bc1             MOV AX,CX
1000:a1ba  3d0f00           CMP AX,0xf
1000:a1bd  7415             JZ 0x1000:a1d4
1000:a1bf  770c             JA 0x1000:a1cd
1000:a1c1  2c02             SUB AL,0x2
1000:a1c3  740f             JZ 0x1000:a1d4
1000:a1c5  fec8             DEC AL
1000:a1c7  7c04             JL 0x1000:a1cd
1000:a1c9  2c0b             SUB AL,0xb
1000:a1cb  7e0d             JLE 0x1000:a1da
LAB_1000_a1cd:
1000:a1cd  33f6             XOR SI,SI
1000:a1cf  b90100           MOV CX,0x1
1000:a1d2  eb08             JMP 0x1000:a1dc
LAB_1000_a1d4:
1000:a1d4  be0100           MOV SI,0x1
1000:a1d7  eb03             JMP 0x1000:a1dc
LAB_1000_a1da:
1000:a1da  33f6             XOR SI,SI
LAB_1000_a1dc:
1000:a1dc  8bc1             MOV AX,CX
1000:a1de  e80f00           CALL 0x1000:a1f0
1000:a1e1  52               PUSH DX
1000:a1e2  50               PUSH AX
1000:a1e3  56               PUSH SI
1000:a1e4  6a00             PUSH 0x0
1000:a1e6  9a36a30010       CALLF 0x1000:a336
1000:a1eb  5e               POP SI
1000:a1ec  c9               LEAVE
1000:a1ed  ca0400           RETF 0x4

; ==== lib_crt_1000_a1f0 ====
1000:a1f0  8bd8             MOV BX,AX
1000:a1f2  83fb02           CMP BX,0x2
1000:a1f5  7507             JNZ 0x1000:a1fe
1000:a1f7  b8709e           MOV AX,0x9e70
1000:a1fa  ba0010           MOV DX,0x1000
1000:a1fd  c3               RET
LAB_1000_a1fe:
1000:a1fe  6bc317           IMUL AX,BX,0x17
1000:a201  05ae9e           ADD AX,0x9eae
1000:a204  ba0010           MOV DX,0x1000
1000:a207  c3               RET

; ==== FUN_1000_a258 ====
1000:a258  55               PUSH BP
1000:a259  8bec             MOV BP,SP
1000:a25b  56               PUSH SI
1000:a25c  8b7606           MOV SI,word ptr [BP + 0x6]
1000:a25f  ff7608           PUSH word ptr [BP + 0x8]
1000:a262  56               PUSH SI
1000:a263  6a00             PUSH 0x0
1000:a265  6a42             PUSH 0x42
1000:a267  680201           PUSH 0x102
1000:a26a  9abca30010       CALLF 0x1000:a3bc
1000:a26f  0bc0             OR AX,AX
1000:a271  7413             JZ 0x1000:a286
1000:a273  8e4608           MOV ES,word ptr [BP + 0x8]
1000:a276  26817c14adbe     CMP word ptr ES:[SI + 0x14],0xbead
1000:a27c  7508             JNZ 0x1000:a286
1000:a27e  b80100           MOV AX,0x1
1000:a281  5e               POP SI
1000:a282  c9               LEAVE
1000:a283  ca0400           RETF 0x4
LAB_1000_a286:
1000:a286  33c0             XOR AX,AX
1000:a288  5e               POP SI
1000:a289  c9               LEAVE
1000:a28a  ca0400           RETF 0x4

; ==== lib_crt_1000_a28e ====
1000:a28e  c80c0000         ENTER 0xc,0x0
1000:a292  57               PUSH DI
1000:a293  56               PUSH SI
1000:a294  8b4e06           MOV CX,word ptr [BP + 0x6]
1000:a297  33c0             XOR AX,AX
1000:a299  99               CWD
1000:a29a  8bf8             MOV DI,AX
1000:a29c  8956fa           MOV word ptr [BP + -0x6],DX
1000:a29f  8bd9             MOV BX,CX
1000:a2a1  8e4608           MOV ES,word ptr [BP + 0x8]
1000:a2a4  268b7732         MOV SI,word ptr ES:[BX + 0x32]
1000:a2a8  268b5734         MOV DX,word ptr ES:[BX + 0x34]
1000:a2ac  8976f4           MOV word ptr [BP + -0xc],SI
1000:a2af  8956f6           MOV word ptr [BP + -0xa],DX
1000:a2b2  8ec2             MOV ES,DX
1000:a2b4  268b4404         MOV AX,word ptr ES:[SI + 0x4]
1000:a2b8  268b5406         MOV DX,word ptr ES:[SI + 0x6]
1000:a2bc  8bd8             MOV BX,AX
1000:a2be  8956fe           MOV word ptr [BP + -0x2],DX
1000:a2c1  0bd0             OR DX,AX
1000:a2c3  7465             JZ 0x1000:a32a
LAB_1000_a2c5:
1000:a2c5  8b46fe           MOV AX,word ptr [BP + -0x2]
1000:a2c8  3bd9             CMP BX,CX
1000:a2ca  7505             JNZ 0x1000:a2d1
1000:a2cc  3b4608           CMP AX,word ptr [BP + 0x8]
1000:a2cf  741f             JZ 0x1000:a2f0
LAB_1000_a2d1:
1000:a2d1  8bfb             MOV DI,BX
1000:a2d3  8946fa           MOV word ptr [BP + -0x6],AX
1000:a2d6  8ec0             MOV ES,AX
1000:a2d8  268b472e         MOV AX,word ptr ES:[BX + 0x2e]
1000:a2dc  268b5730         MOV DX,word ptr ES:[BX + 0x30]
1000:a2e0  8bd8             MOV BX,AX
1000:a2e2  8956fe           MOV word ptr [BP + -0x2],DX
1000:a2e5  0bd0             OR DX,AX
1000:a2e7  75dc             JNZ 0x1000:a2c5
1000:a2e9  5e               POP SI
1000:a2ea  5f               POP DI
1000:a2eb  c9               LEAVE
1000:a2ec  ca0400           RETF 0x4
LAB_1000_a2f0:
1000:a2f0  8b46fa           MOV AX,word ptr [BP + -0x6]
1000:a2f3  0bc7             OR AX,DI
1000:a2f5  741d             JZ 0x1000:a314
1000:a2f7  8e46fe           MOV ES,word ptr [BP + -0x2]
1000:a2fa  268b472e         MOV AX,word ptr ES:[BX + 0x2e]
1000:a2fe  268b5730         MOV DX,word ptr ES:[BX + 0x30]
1000:a302  8e46fa           MOV ES,word ptr [BP + -0x6]
1000:a305  2689452e         MOV word ptr ES:[DI + 0x2e],AX
1000:a309  26895530         MOV word ptr ES:[DI + 0x30],DX
1000:a30d  5e               POP SI
1000:a30e  5f               POP DI
1000:a30f  c9               LEAVE
1000:a310  ca0400           RETF 0x4
LAB_1000_a314:
1000:a314  8e46fe           MOV ES,word ptr [BP + -0x2]
1000:a317  268b472e         MOV AX,word ptr ES:[BX + 0x2e]
1000:a31b  268b5730         MOV DX,word ptr ES:[BX + 0x30]
1000:a31f  c45ef4           LES BX,[BP + -0xc]
1000:a322  26894704         MOV word ptr ES:[BX + 0x4],AX
1000:a326  26895706         MOV word ptr ES:[BX + 0x6],DX
LAB_1000_a32a:
1000:a32a  5e               POP SI
1000:a32b  5f               POP DI
1000:a32c  c9               LEAVE
1000:a32d  ca0400           RETF 0x4

; ==== lib_crt_1000_a330 ====
1000:a330  b80100           MOV AX,0x1
1000:a333  cb               RETF

; ==== lib_crt_1000_a334 ====
1000:a334  cb               RETF

; ==== lib_crt_1000_a336 ====
1000:a336  55               PUSH BP
1000:a337  8bec             MOV BP,SP
1000:a339  57               PUSH DI
1000:a33a  56               PUSH SI
1000:a33b  837e0801         CMP word ptr [BP + 0x8],0x1
1000:a33f  1bf6             SBB SI,SI
1000:a341  83c602           ADD SI,0x2
1000:a344  81ce1021         OR SI,0x2110
1000:a348  6a00             PUSH 0x0
1000:a34a  9a8001f012       CALLF 0x12f0:0180
1000:a34f  8b7e0a           MOV DI,word ptr [BP + 0xa]
LAB_1000_a352:
1000:a352  6a00             PUSH 0x0
1000:a354  ff760c           PUSH word ptr [BP + 0xc]
1000:a357  57               PUSH DI
1000:a358  680010           PUSH 0x1000
1000:a35b  6892a0           PUSH -0x5f6e
1000:a35e  56               PUSH SI
1000:a35f  9aec00f012       CALLF 0x12f0:00ec
1000:a364  48               DEC AX
1000:a365  7431             JZ 0x1000:a398
1000:a367  48               DEC AX
1000:a368  7c0b             JL 0x1000:a375
1000:a36a  7009             JO 0x1000:a375
1000:a36c  48               DEC AX
1000:a36d  7e17             JLE 0x1000:a386
1000:a36f  48               DEC AX
1000:a370  741c             JZ 0x1000:a38e
1000:a372  48               DEC AX
1000:a373  7423             JZ 0x1000:a398
LAB_1000_a375:
1000:a375  f7c60020         TEST SI,0x2000
1000:a379  741d             JZ 0x1000:a398
1000:a37b  81e6efdf         AND SI,0xdfef
1000:a37f  81ce1010         OR SI,0x1010
1000:a383  ebcd             JMP 0x1000:a352
LAB_1000_a386:
1000:a386  9a84070010       CALLF 0x1000:0784
1000:a38b  eb0b             JMP 0x1000:a398
LAB_1000_a38e:
1000:a38e  b80100           MOV AX,0x1
1000:a391  5e               POP SI
1000:a392  5f               POP DI
1000:a393  c9               LEAVE
1000:a394  ca0800           RETF 0x8
LAB_1000_a398:
1000:a398  33c0             XOR AX,AX
1000:a39a  5e               POP SI
1000:a39b  5f               POP DI
1000:a39c  c9               LEAVE
1000:a39d  ca0800           RETF 0x8

; ==== lib_crt_1000_a3a0 ====
1000:a3a0  55               PUSH BP
1000:a3a1  8bec             MOV BP,SP
1000:a3a3  ff7608           PUSH word ptr [BP + 0x8]
1000:a3a6  ff7606           PUSH word ptr [BP + 0x6]
1000:a3a9  6a04             PUSH 0x4
1000:a3ab  6a00             PUSH 0x0
1000:a3ad  e86cfc           CALL 0x1000:a01c
1000:a3b0  3d0100           CMP AX,0x1
1000:a3b3  1bc0             SBB AX,AX
1000:a3b5  f7d8             NEG AX
1000:a3b7  c9               LEAVE
1000:a3b8  ca0400           RETF 0x4

; ==== FUN_1000_a3bc ====
1000:a3bc  55               PUSH BP
1000:a3bd  8bec             MOV BP,SP
1000:a3bf  2ef70681a00200   TEST word ptr CS:[0xa081],0x2
1000:a3c6  7404             JZ 0x1000:a3cc
1000:a3c8  e94300           JMP 0x1000:a40e
LAB_1000_a3cc:
1000:a3cc  ff760e           PUSH word ptr [BP + 0xe]
1000:a3cf  ff760c           PUSH word ptr [BP + 0xc]
1000:a3d2  ff7606           PUSH word ptr [BP + 0x6]
1000:a3d5  6a00             PUSH 0x0
1000:a3d7  e842fc           CALL 0x1000:a01c
1000:a3da  0bc0             OR AX,AX
1000:a3dc  7406             JZ 0x1000:a3e4
LAB_1000_a3de:
1000:a3de  33c0             XOR AX,AX
1000:a3e0  c9               LEAVE
1000:a3e1  ca0a00           RETF 0xa
LAB_1000_a3e4:
1000:a3e4  f6460604         TEST byte ptr [BP + 0x6],0x4
1000:a3e8  7524             JNZ 0x1000:a40e
1000:a3ea  6633db           XOR EBX,EBX
1000:a3ed  8b5e0e           MOV BX,word ptr [BP + 0xe]
1000:a3f0  660f03d3         LSL EDX,EBX
1000:a3f4  75e8             JNZ 0x1000:a3de
1000:a3f6  8b5e0c           MOV BX,word ptr [BP + 0xc]
1000:a3f9  668b4e08         MOV ECX,dword ptr [BP + 0x8]
1000:a3fd  66e324           JCXZ 0x1000:a424
1000:a400  6649             DEC ECX
1000:a402  6603d9           ADD EBX,ECX
1000:a405  72d7             JC 0x1000:a3de
1000:a407  663bd3           CMP EDX,EBX
1000:a40a  72d2             JC 0x1000:a3de
1000:a40c  eb16             JMP 0x1000:a424
LAB_1000_a40e:
1000:a40e  ff760e           PUSH word ptr [BP + 0xe]
1000:a411  ff760c           PUSH word ptr [BP + 0xc]
1000:a414  8b4608           MOV AX,word ptr [BP + 0x8]
1000:a417  8b560a           MOV DX,word ptr [BP + 0xa]
1000:a41a  8b5e06           MOV BX,word ptr [BP + 0x6]
1000:a41d  e88a00           CALL 0x1000:a4aa
1000:a420  0bc0             OR AX,AX
1000:a422  74ba             JZ 0x1000:a3de
LAB_1000_a424:
1000:a424  b80100           MOV AX,0x1
1000:a427  c9               LEAVE
1000:a428  ca0a00           RETF 0xa

; ==== lib_crt_1000_a42c ====
1000:a42c  c8060000         ENTER 0x6,0x0
1000:a430  53               PUSH BX
1000:a431  50               PUSH AX
1000:a432  57               PUSH DI
1000:a433  56               PUSH SI
1000:a434  8b4606           MOV AX,word ptr [BP + 0x6]
1000:a437  0b4604           OR AX,word ptr [BP + 0x4]
1000:a43a  7464             JZ 0x1000:a4a0
LAB_1000_a43c:
1000:a43c  837e0600         CMP word ptr [BP + 0x6],0x0
1000:a440  7406             JZ 0x1000:a448
1000:a442  beffff           MOV SI,0xffff
1000:a445  eb04             JMP 0x1000:a44b
LAB_1000_a448:
1000:a448  8b7604           MOV SI,word ptr [BP + 0x4]
LAB_1000_a44b:
1000:a44b  8b4608           MOV AX,word ptr [BP + 0x8]
1000:a44e  2bd2             SUB DX,DX
1000:a450  03c6             ADD AX,SI
1000:a452  13d2             ADC DX,DX
1000:a454  7402             JZ 0x1000:a458
1000:a456  2bf0             SUB SI,AX
LAB_1000_a458:
1000:a458  2bc0             SUB AX,AX
1000:a45a  297604           SUB word ptr [BP + 0x4],SI
1000:a45d  194606           SBB word ptr [BP + 0x6],AX
1000:a460  ff760a           PUSH word ptr [BP + 0xa]
1000:a463  ff7608           PUSH word ptr [BP + 0x8]
1000:a466  ff76f6           PUSH word ptr [BP + -0xa]
1000:a469  56               PUSH SI
1000:a46a  ff56f8           CALL word ptr [BP + -0x8]
1000:a46d  8bf8             MOV DI,AX
1000:a46f  0bf8             OR DI,AX
1000:a471  751d             JNZ 0x1000:a490
1000:a473  2bc0             SUB AX,AX
1000:a475  2bd2             SUB DX,DX
1000:a477  8bce             MOV CX,SI
1000:a479  014e08           ADD word ptr [BP + 0x8],CX
1000:a47c  13d0             ADC DX,AX
1000:a47e  b96800           MOV CX,0x68
1000:a481  d3e2             SHL DX,CL
1000:a483  01560a           ADD word ptr [BP + 0xa],DX
1000:a486  8b4606           MOV AX,word ptr [BP + 0x6]
1000:a489  0b4604           OR AX,word ptr [BP + 0x4]
1000:a48c  75ae             JNZ 0x1000:a43c
1000:a48e  eb10             JMP 0x1000:a4a0
LAB_1000_a490:
1000:a490  8bc7             MOV AX,DI
1000:a492  2bd2             SUB DX,DX
1000:a494  034604           ADD AX,word ptr [BP + 0x4]
1000:a497  135606           ADC DX,word ptr [BP + 0x6]
1000:a49a  5e               POP SI
1000:a49b  5f               POP DI
1000:a49c  c9               LEAVE
1000:a49d  c20800           RET 0x8
LAB_1000_a4a0:
1000:a4a0  33c0             XOR AX,AX
1000:a4a2  99               CWD
1000:a4a3  5e               POP SI
1000:a4a4  5f               POP DI
1000:a4a5  c9               LEAVE
1000:a4a6  c20800           RET 0x8

; ==== FUN_1000_a4aa ====
1000:a4aa  55               PUSH BP
1000:a4ab  8bec             MOV BP,SP
1000:a4ad  ff7606           PUSH word ptr [BP + 0x6]
1000:a4b0  ff7604           PUSH word ptr [BP + 0x4]
1000:a4b3  52               PUSH DX
1000:a4b4  50               PUSH AX
1000:a4b5  8bc3             MOV AX,BX
1000:a4b7  8d1e1ca0         LEA BX,[0xa01c]
1000:a4bb  e86eff           CALL 0x1000:a42c
1000:a4be  0bd0             OR DX,AX
1000:a4c0  7508             JNZ 0x1000:a4ca
1000:a4c2  b80100           MOV AX,0x1
1000:a4c5  c9               LEAVE
1000:a4c6  c20400           RET 0x4
LAB_1000_a4ca:
1000:a4ca  33c0             XOR AX,AX
1000:a4cc  c9               LEAVE
1000:a4cd  c20400           RET 0x4
